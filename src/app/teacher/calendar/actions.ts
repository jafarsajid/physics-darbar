"use server";

import { revalidatePath } from "next/cache";
import { z } from "zod";
import { requireTeacher } from "@/lib/auth";
import { createClient } from "@/lib/supabase/server";
import { dhakaLocalToUtc } from "@/lib/announce";
import { nextRoutineRemind, TODO_LEAD_MIN } from "@/lib/reminders";

const Ymd = z.string().regex(/^\d{4}-\d{2}-\d{2}$/);
const Hm = z.string().regex(/^\d{2}:\d{2}$/);
const Id = z.string().uuid();

function refresh() {
  revalidatePath("/teacher");
  revalidatePath("/teacher/calendar");
}
/** Timed to-dos buzz 30 min before; date-only ones are in the 8 am summary. Past moments never buzz. */
const remindAt = (date: string | null, time: string | null) => {
  const at = date && time ? dhakaLocalToUtc(`${date}T${time.slice(0, 5)}`) : null;
  if (!at) return null;
  const r = new Date(Math.max(at.getTime() - TODO_LEAD_MIN * 60_000, Date.now()));
  return at.getTime() > Date.now() ? r.toISOString() : null;
};

const Add = z.object({ text: z.string().trim().min(1).max(500), date: Ymd.nullable(), time: Hm.nullable() });
export async function addTodo(raw: z.input<typeof Add>) {
  await requireTeacher();
  const p = Add.safeParse(raw);
  if (!p.success) return { ok: false as const, error: "INVALID" };
  const { text, date, time } = p.data;
  const supabase = await createClient();
  const { data, error } = await supabase.from("mentor_todos")
    .insert({ text, due_date: date, due_time: date ? time : null, remind_at: remindAt(date, date ? time : null) })
    .select("id, text, due_date, due_time, done_at, created_at").single();
  if (error) return { ok: false as const, error: error.message };
  refresh();
  return { ok: true as const, todo: data };
}

export async function updateTodo(id: string, raw: z.input<typeof Add>) {
  await requireTeacher();
  const p = Add.safeParse(raw);
  if (!Id.safeParse(id).success || !p.success) return { ok: false as const };
  const { text, date, time } = p.data;
  const supabase = await createClient();
  await supabase.from("mentor_todos").update({
    text, due_date: date, due_time: date ? time : null, remind_at: remindAt(date, date ? time : null), reminded_at: null,
  }).eq("id", id);
  refresh();
  return { ok: true as const };
}

/** Tick = done (hidden at once, kept 7 days so Undo and "done this week" work). */
export async function setTodoDone(id: string, done: boolean) {
  await requireTeacher();
  if (!Id.safeParse(id).success) return;
  const supabase = await createClient();
  await supabase.from("mentor_todos").update({ done_at: done ? new Date().toISOString() : null }).eq("id", id);
  if (done) await supabase.from("mentor_todos").delete().lt("done_at", new Date(Date.now() - 7 * 86400_000).toISOString());
  refresh();
}

export async function deleteTodo(id: string) {
  await requireTeacher();
  if (!Id.safeParse(id).success) return;
  const supabase = await createClient();
  await supabase.from("mentor_todos").delete().eq("id", id);
  refresh();
}

const Rt = z.object({
  title: z.string().trim().min(1).max(200),
  days: z.array(z.number().int().min(0).max(6)).min(1),
  time: Hm.nullable(),
  remind: z.number().int().min(0).max(1440),
  studentId: Id.nullable(),
  batchId: Id.nullable(),
});
export async function saveRoutine(id: string | null, raw: z.input<typeof Rt>) {
  await requireTeacher();
  const p = Rt.safeParse(raw);
  if (!p.success) return { ok: false as const, error: "INVALID" };
  const r = p.data;
  const row = {
    title: r.title, days: [...new Set(r.days)].sort(), at_time: r.time, remind_min: r.time ? r.remind : 0,
    student_id: r.studentId, batch_id: r.batchId,
    next_remind_at: nextRoutineRemind(r.days, r.time, r.time ? r.remind : 0)?.toISOString() ?? null,
  };
  const supabase = await createClient();
  const { error } = id && Id.safeParse(id).success
    ? await supabase.from("mentor_routines").update(row).eq("id", id)
    : await supabase.from("mentor_routines").insert(row);
  if (error) return { ok: false as const, error: error.message };
  refresh();
  return { ok: true as const };
}

export async function setRoutineActive(id: string, active: boolean) {
  await requireTeacher();
  if (!Id.safeParse(id).success) return;
  const supabase = await createClient();
  const { data: r } = await supabase.from("mentor_routines").select("days, at_time, remind_min").eq("id", id).single();
  const next = active && r ? nextRoutineRemind(r.days, r.at_time, r.remind_min) : null;
  await supabase.from("mentor_routines").update({ active, next_remind_at: next?.toISOString() ?? null }).eq("id", id);
  refresh();
}

export async function deleteRoutine(id: string) {
  await requireTeacher();
  if (!Id.safeParse(id).success) return;
  const supabase = await createClient();
  await supabase.from("mentor_routines").delete().eq("id", id);
  refresh();
}

const Day = z.object({ skipped: z.boolean(), done: z.boolean(), note: z.string().trim().max(1000).nullable() });
/** One date of a routine: skip it ("no class today"), mark it held, note what was taught. */
export async function setRoutineDay(routineId: string, date: string, raw: z.input<typeof Day>) {
  await requireTeacher();
  const p = Day.safeParse(raw);
  if (!Id.safeParse(routineId).success || !Ymd.safeParse(date).success || !p.success) return { ok: false as const };
  const supabase = await createClient();
  const { skipped, done, note } = p.data;
  const { error } = !skipped && !done && !note
    ? await supabase.from("mentor_routine_days").delete().eq("routine_id", routineId).eq("on_date", date)
    : await supabase.from("mentor_routine_days").upsert({ routine_id: routineId, on_date: date, skipped, done, note: note || null });
  if (error) return { ok: false as const };
  refresh();
  return { ok: true as const };
}

/** Make (or, with `reset`, replace) the secret phone-calendar link. Replacing kills the old link. */
export async function makeFeed(reset = false) {
  const me = await requireTeacher();
  const supabase = await createClient();
  if (reset) await supabase.from("mentor_feeds").delete().eq("owner_id", me.id);
  const { data: have } = await supabase.from("mentor_feeds").select("token").maybeSingle();
  if (have) return { ok: true as const, token: have.token as string };
  const { data, error } = await supabase.from("mentor_feeds").insert({}).select("token").single();
  if (error || !data) return { ok: false as const };
  revalidatePath("/teacher/calendar");
  return { ok: true as const, token: data.token as string };
}
