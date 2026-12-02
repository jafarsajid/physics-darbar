import { NextResponse, type NextRequest } from "next/server";
import { createAdminClient } from "@/lib/supabase/admin";
import { nextWeekly, publishAnnouncement } from "@/lib/announce";
import { sendMentorReminders } from "@/lib/reminders";

export const dynamic = "force-dynamic";
export const maxDuration = 60;

/**
 * Called every minute by pg_cron (only when something is due). Sends due
 * scheduled announcements. Each row is claimed by moving next_run_at first,
 * so an overlapping call can never send the same reminder twice.
 */
export async function POST(req: NextRequest) {
  const admin = createAdminClient();
  const { data: sec } = await admin.from("app_secrets").select("value").eq("key", "cron_secret").single();
  if (!sec?.value || req.headers.get("x-cron-secret") !== sec.value) return NextResponse.json({ ok: false }, { status: 401 });

  const now = new Date();
  const { data: due } = await admin.from("announcement_schedules").select("*")
    .eq("active", true).lte("next_run_at", now.toISOString()).order("next_run_at").limit(20);

  let sent = 0;
  for (const s of due ?? []) {
    const next = s.kind === "weekly" ? nextWeekly(s.days ?? [], s.at_time, now) : null;
    const { data: claimed } = await admin.from("announcement_schedules")
      .update({ next_run_at: next?.toISOString() ?? null, active: s.kind === "weekly" && !!next, runs: s.runs + 1, last_run_at: now.toISOString() })
      .eq("id", s.id).eq("next_run_at", s.next_run_at).select("id");
    if (!claimed?.length) continue;
    // a "once" message that is hours late (site was down) is still worth sending; a weekly one older than 3 h is skipped
    if (s.kind === "weekly" && now.getTime() - new Date(s.next_run_at).getTime() > 3 * 3600_000) continue;
    const r = await publishAnnouncement({
      title: s.title, body: s.body, pinned: s.pinned,
      target_program_id: s.target_program_id, target_batch_id: s.target_batch_id, target_student_id: s.target_student_id,
    });
    if (r.ok) sent++;
  }
  const reminders = await sendMentorReminders(now);
  return NextResponse.json({ ok: true, due: due?.length ?? 0, sent, reminders });
}
