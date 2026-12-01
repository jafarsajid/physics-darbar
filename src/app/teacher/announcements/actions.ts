"use server";

import { revalidatePath } from "next/cache";
import { z } from "zod";
import { requireTeacher } from "@/lib/auth";
import { createClient } from "@/lib/supabase/server";
import { dhakaLocalToUtc, nextWeekly, publishAnnouncement, splitText, targetCols } from "@/lib/announce";

const Target = z.object({ kind: z.enum(["all", "program", "batch", "student"]), id: z.string().uuid().nullable() });
const Post = z.object({
  text: z.string().trim().min(1).max(4000),
  target: Target,
  pinned: z.boolean(),
  mode: z.enum(["now", "once", "weekly"]).default("now"),
  at: z.string().optional(),                                   // once: "YYYY-MM-DDTHH:mm" Dhaka
  days: z.array(z.number().int().min(0).max(6)).optional(),    // weekly
  time: z.string().regex(/^\d{2}:\d{2}$/).optional(),          // weekly: "HH:mm" Dhaka
});

export async function postAnnouncement(raw: z.input<typeof Post>) {
  await requireTeacher();
  const p = Post.safeParse(raw);
  if (!p.success) return { ok: false as const, error: "INVALID" };
  const { text, target, pinned, mode } = p.data;
  if (target.kind !== "all" && !target.id) return { ok: false as const, error: "TARGET" };
  const { title, body } = splitText(text);

  if (mode === "now") {
    const r = await publishAnnouncement({ title, body, pinned, ...targetCols(target) });
    revalidatePath("/teacher/announcements");
    return r.ok ? { ok: true as const, mode, people: r.people, phones: r.phones } : r;
  }

  let row: Record<string, unknown>;
  if (mode === "once") {
    const at = p.data.at ? dhakaLocalToUtc(p.data.at) : null;
    if (!at || at.getTime() < Date.now() - 60_000) return { ok: false as const, error: "TIME" };
    row = { kind: "once", send_at: at.toISOString(), next_run_at: at.toISOString() };
  } else {
    const days = [...new Set(p.data.days ?? [])].sort();
    const next = p.data.time ? nextWeekly(days, p.data.time) : null;
    if (!next) return { ok: false as const, error: "DAYS" };
    row = { kind: "weekly", days, at_time: p.data.time, next_run_at: next.toISOString() };
  }
  const supabase = await createClient();
  const { error } = await supabase.from("announcement_schedules").insert({ ...row, title, body, pinned, ...targetCols(target) });
  if (error) return { ok: false as const, error: error.message };
  revalidatePath("/teacher/announcements");
  return { ok: true as const, mode, people: 0, phones: 0 };
}

export async function setScheduleActive(id: string, active: boolean) {
  await requireTeacher();
  const supabase = await createClient();
  const { data: s } = await supabase.from("announcement_schedules").select("kind, days, at_time, send_at").eq("id", id).single();
  if (!s) return;
  const next = !active ? null
    : s.kind === "weekly" ? nextWeekly(s.days ?? [], s.at_time)
    : new Date(s.send_at) > new Date() ? new Date(s.send_at) : null;
  await supabase.from("announcement_schedules").update({ active: active && !!next, next_run_at: next?.toISOString() ?? null }).eq("id", id);
  revalidatePath("/teacher/announcements");
}

export async function deleteSchedule(id: string) {
  await requireTeacher();
  const supabase = await createClient();
  await supabase.from("announcement_schedules").delete().eq("id", id);
  revalidatePath("/teacher/announcements");
}

export async function setPinned(id: string, pinned: boolean) {
  await requireTeacher();
  const supabase = await createClient();
  await supabase.from("announcements").update({ pinned }).eq("id", id);
  revalidatePath("/teacher/announcements");
}

export async function deleteAnnouncement(id: string) {
  await requireTeacher();
  const supabase = await createClient();
  await supabase.from("announcements").delete().eq("id", id);
  revalidatePath("/teacher/announcements");
}
