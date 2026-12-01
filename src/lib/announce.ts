import "server-only";
import { createAdminClient } from "@/lib/supabase/admin";
import { resolveStudents, sendPush } from "@/lib/push";

export type ATarget = { kind: "all" | "program" | "batch" | "student"; id: string | null };

export const targetCols = (t: ATarget) => ({
  target_program_id: t.kind === "program" ? t.id : null,
  target_batch_id: t.kind === "batch" ? t.id : null,
  target_student_id: t.kind === "student" ? t.id : null,
});

/** First line = title (what the phone shows), the rest = body. */
export function splitText(text: string) {
  const [first, ...rest] = text.split("\n");
  return { title: first.trim().slice(0, 140) || text.slice(0, 140), body: rest.join("\n").trim() || null };
}

/** Post a notice and push it to the target students' phones. Used by "send now" and by the scheduler. */
export async function publishAnnouncement(a: {
  title: string; body: string | null; pinned: boolean;
  target_program_id: string | null; target_batch_id: string | null; target_student_id: string | null;
}) {
  const admin = createAdminClient();
  const { data: row, error } = await admin.from("announcements").insert(a).select("id").single();
  if (error || !row) return { ok: false as const, error: error?.message ?? "error" };
  const students = await resolveStudents({ programId: a.target_program_id, batchId: a.target_batch_id, studentId: a.target_student_id });
  const short = (a.body ?? "").replace(/\s+/g, " ").slice(0, 160);
  const sent = await sendPush(students, {
    bn: { title: `📣 ${a.title}`, body: short || "মেন্টরের নতুন নোটিশ" },
    en: { title: `📣 ${a.title}`, body: short || "New notice from your mentor" },
    url: "/student/notices", tag: `notice-${row.id}`,
  });
  if (sent) await admin.from("announcements").update({ push_sent: sent }).eq("id", row.id);
  return { ok: true as const, id: row.id as string, people: students.length, phones: sent };
}

/** Bangladesh has no daylight saving: local = UTC + 6 h. */
const DHAKA = 6 * 3600_000;

/** Next moment (UTC) after `after` that falls on one of `days` (0 = Sun) at hh:mm Dhaka time. */
export function nextWeekly(days: number[], atTime: string, after = new Date()): Date | null {
  if (!days.length) return null;
  const [hh, mm] = atTime.split(":").map(Number);
  const local = new Date(after.getTime() + DHAKA);           // shifted clock; read with getUTC*
  for (let i = 0; i <= 7; i++) {
    const d = new Date(Date.UTC(local.getUTCFullYear(), local.getUTCMonth(), local.getUTCDate() + i, hh, mm));
    if (!days.includes(d.getUTCDay())) continue;
    const utc = new Date(d.getTime() - DHAKA);
    if (utc.getTime() > after.getTime()) return utc;
  }
  return null;
}

/** "2026-12-05T19:30" typed in Dhaka time → UTC Date. */
export function dhakaLocalToUtc(s: string): Date | null {
  const m = /^(\d{4})-(\d{2})-(\d{2})T(\d{2}):(\d{2})$/.exec(s);
  if (!m) return null;
  return new Date(Date.UTC(+m[1], +m[2] - 1, +m[3], +m[4], +m[5]) - DHAKA);
}
