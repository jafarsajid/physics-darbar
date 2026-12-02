import "server-only";
import { createAdminClient } from "@/lib/supabase/admin";
import { nextWeekly } from "@/lib/announce";
import { sendPush } from "@/lib/push";
import { addDays, dhakaToday, hm12, weekday } from "@/lib/todos";

/** How long before a timed to-do the phone buzzes. Date-only to-dos come in the 8 am summary instead. */
export const TODO_LEAD_MIN = 30;

/** Next reminder moment for a weekly routine: (next class after now + lead) − lead. */
export function nextRoutineRemind(days: number[], atTime: string | null, remindMin: number, after = new Date()): Date | null {
  if (!atTime || remindMin <= 0 || !days.length) return null;
  const occ = nextWeekly(days, atTime.slice(0, 5), new Date(after.getTime() + remindMin * 60_000));
  return occ ? new Date(occ.getTime() - remindMin * 60_000) : null;
}

const BN = "০১২৩৪৫৬৭৮৯";
const bnNum = (n: number | string) => String(n).replace(/\d/g, (c) => BN[+c]);
const lead = (m: number, lang: "bn" | "en") =>
  m >= 1440 ? (lang === "bn" ? "কাল" : "tomorrow")
  : m >= 60 && m % 60 === 0 ? (lang === "bn" ? `${bnNum(m / 60)} ঘণ্টা পরে` : `in ${m / 60} h`)
  : (lang === "bn" ? `${bnNum(m)} মিনিট পরে` : `in ${m} min`);

/** Sends due to-do and routine reminders to the owning mentor's phones. Claim first, then send. */
export async function sendMentorReminders(now = new Date()) {
  const admin = createAdminClient();
  let sent = 0;

  const { data: todos } = await admin.from("mentor_todos").select("id, owner_id, text, due_date, due_time, remind_at")
    .is("done_at", null).is("reminded_at", null).lte("remind_at", now.toISOString()).limit(50);
  for (const t of todos ?? []) {
    const { data: claimed } = await admin.from("mentor_todos").update({ reminded_at: now.toISOString() })
      .eq("id", t.id).is("reminded_at", null).select("id");
    if (!claimed?.length) continue;
    if (now.getTime() - new Date(t.remind_at).getTime() > 6 * 3600_000) continue;   // site was down for hours: stay quiet
    const when = t.due_time ? t.due_time.slice(0, 5) : null;
    sent += await sendPush([t.owner_id], {
      bn: { title: `⏰ ${t.text}`, body: when ? `${hm12(when, "bn")}-এ` : "আজকের কাজ" },
      en: { title: `⏰ ${t.text}`, body: when ? `At ${hm12(when, "en")}` : "Due today" },
      url: "/teacher", tag: `todo-${t.id}`, snooze: `/api/remind/snooze?id=${t.id}`,
    });
  }

  const { data: rs } = await admin.from("mentor_routines")
    .select("id, owner_id, title, days, at_time, remind_min, starts_on, next_remind_at, student:profiles!mentor_routines_student_id_fkey(full_name), batch:batches(name)")
    .eq("active", true).lte("next_remind_at", now.toISOString()).limit(50);
  for (const r of rs ?? []) {
    const next = nextRoutineRemind(r.days, r.at_time, r.remind_min, now);
    const { data: claimed } = await admin.from("mentor_routines").update({ next_remind_at: next?.toISOString() ?? null })
      .eq("id", r.id).eq("next_remind_at", r.next_remind_at).select("id");
    if (!claimed?.length) continue;
    const occ = new Date(new Date(r.next_remind_at).getTime() + r.remind_min * 60_000);
    if (occ.getTime() < now.getTime()) continue;                                       // class already started: too late
    const occDay = dhakaToday(occ);
    if (occDay < r.starts_on) continue;
    const { data: day } = await admin.from("mentor_routine_days").select("skipped").eq("routine_id", r.id).eq("on_date", occDay).maybeSingle();
    if (day?.skipped) continue;
    const one = <T,>(x: T | T[] | null): T | null => (Array.isArray(x) ? x[0] ?? null : x);
    const who = one(r.student as { full_name: string } | { full_name: string }[] | null)?.full_name
      ?? one(r.batch as { name: string } | { name: string }[] | null)?.name;
    const at = r.at_time.slice(0, 5);
    sent += await sendPush([r.owner_id], {
      bn: { title: `📚 ${r.title}`, body: `${lead(r.remind_min, "bn")} · ${hm12(at, "bn")}${who ? ` · ${who}` : ""}` },
      en: { title: `📚 ${r.title}`, body: `${lead(r.remind_min, "en")} · ${hm12(at, "en")}${who ? ` · ${who}` : ""}` },
      url: "/teacher/calendar", tag: `routine-${r.id}`,
    });
  }
  return sent;
}

/** 8 am: one notification per mentor with today's classes, due/late tasks and papers to grade. */
export async function sendMorningDigest(now = new Date()) {
  const admin = createAdminClient();
  const today = dhakaToday(now);
  const wd = weekday(today);
  const { data: mentors } = await admin.from("profiles").select("id").eq("role", "teacher").eq("is_active", true);
  const [{ count: toGrade }] = await Promise.all([
    admin.from("attempts").select("id", { count: "exact", head: true })
      .eq("needs_grading", true).is("graded_at", null).not("submitted_at", "is", null),
  ]);
  let sent = 0;
  for (const m of mentors ?? []) {
    const [{ data: rs }, { data: skips }, { data: todos }] = await Promise.all([
      admin.from("mentor_routines").select("id, title, at_time, days, starts_on").eq("owner_id", m.id).eq("active", true).lte("starts_on", today),
      admin.from("mentor_routine_days").select("routine_id").eq("on_date", today).eq("skipped", true),
      admin.from("mentor_todos").select("due_date").eq("owner_id", m.id).is("done_at", null).lte("due_date", addDays(today, 0)),
    ]);
    const skipped = new Set((skips ?? []).map((s) => s.routine_id));
    const classes = (rs ?? []).filter((r) => r.days.includes(wd) && !skipped.has(r.id))
      .sort((a, b) => (a.at_time ?? "99").localeCompare(b.at_time ?? "99"));
    const dueToday = (todos ?? []).filter((t) => t.due_date === today).length;
    const late = (todos ?? []).filter((t) => t.due_date! < today).length;
    if (!classes.length && !dueToday && !late && !toGrade) continue;

    const part = (lang: "bn" | "en") => {
      const n = (x: number) => (lang === "bn" ? bnNum(x) : String(x));
      const bits: string[] = [];
      if (classes.length) bits.push(lang === "bn" ? `${n(classes.length)}টা ক্লাস` : `${n(classes.length)} class${classes.length > 1 ? "es" : ""}`);
      if (dueToday) bits.push(lang === "bn" ? `${n(dueToday)}টা কাজ` : `${n(dueToday)} task${dueToday > 1 ? "s" : ""}`);
      if (late) bits.push(lang === "bn" ? `${n(late)}টা পুরনো কাজ বাকি` : `${n(late)} overdue`);
      if (toGrade) bits.push(lang === "bn" ? `${n(toGrade)}টা খাতা দেখা বাকি` : `${n(toGrade)} to grade`);
      const first = classes.slice(0, 3).map((c) => `${c.title}${c.at_time ? ` ${hm12(c.at_time.slice(0, 5), lang)}` : ""}`).join(", ");
      return { title: (lang === "bn" ? "☀️ আজ: " : "☀️ Today: ") + bits.join(" · "), body: first || (lang === "bn" ? "করণীয় তালিকা দেখো" : "Open your to-do") };
    };
    sent += await sendPush([m.id], { bn: part("bn"), en: part("en"), url: "/teacher", tag: `digest-${today}` });
  }
  return sent;
}
