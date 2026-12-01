import { createClient } from "@/lib/supabase/server";
import { getT } from "@/lib/i18n/server";
import { num } from "@/lib/i18n/dict";
import { getActiveProgram, getCatalog, programLabel } from "@/lib/programs";
import { PageHeader } from "@/components/ui/basics";
import Announcements, { type ANotice, type ASchedule } from "./Announcements";

export default async function AnnouncementsPage() {
  const supabase = await createClient();
  const [{ lang, t }, catalog, active, { data: list }, { data: reads }, { data: batches }, { data: students }, { data: enr }, { data: members }, { data: subs }, { data: sched }] =
    await Promise.all([
      getT(), getCatalog(), getActiveProgram(),
      supabase.from("announcements").select("id, title, body, pinned, created_at, push_sent, target_program_id, target_batch_id, target_student_id")
        .order("pinned", { ascending: false }).order("created_at", { ascending: false }).limit(100),
      supabase.from("announcement_reads").select("announcement_id"),
      supabase.from("batches").select("id, name, program_id").eq("is_active", true).order("name"),
      supabase.from("profiles").select("id, full_name, username").eq("role", "student").eq("is_active", true).order("full_name"),
      supabase.from("enrollments").select("student_id, program_id"),
      supabase.from("batch_members").select("student_id, batch_id"),
      supabase.from("push_subscriptions").select("user_id"),
      supabase.from("announcement_schedules").select("id, kind, title, body, active, days, at_time, next_run_at, last_run_at, runs, target_program_id, target_batch_id, target_student_id")
        .order("active", { ascending: false }).order("next_run_at", { ascending: true }).limit(100),
    ]);

  const seen = new Map<string, number>();
  (reads ?? []).forEach((r) => seen.set(r.announcement_id, (seen.get(r.announcement_id) ?? 0) + 1));
  const inProgram = (pid: string) => new Set((enr ?? []).filter((e) => e.program_id === pid).map((e) => e.student_id)).size;
  const inBatch = (bid: string) => (members ?? []).filter((m) => m.batch_id === bid).length;
  const pLabel = (pid: string) => { const p = catalog.programs.find((x) => x.id === pid); return p ? programLabel(p, catalog.exams, lang) : "—"; };

  const notices: ANotice[] = (list ?? [])
    .filter((a) => !active || !a.target_program_id || a.target_program_id === active.id
      || (a.target_batch_id && (batches ?? []).find((b) => b.id === a.target_batch_id)?.program_id === active.id))
    .map((a) => {
      const target = a.target_student_id ? (students ?? []).find((s) => s.id === a.target_student_id)?.full_name ?? "—"
        : a.target_batch_id ? (batches ?? []).find((b) => b.id === a.target_batch_id)?.name ?? "—"
        : a.target_program_id ? pLabel(a.target_program_id) : t("an.everyone");
      const total = a.target_student_id ? 1 : a.target_batch_id ? inBatch(a.target_batch_id)
        : a.target_program_id ? inProgram(a.target_program_id) : (students ?? []).length;
      return { id: a.id, title: a.title, body: a.body, pinned: a.pinned, created_at: a.created_at, push_sent: a.push_sent, target, seen: seen.get(a.id) ?? 0, total };
    });

  const targetName = (a: { target_program_id: string | null; target_batch_id: string | null; target_student_id: string | null }) =>
    a.target_student_id ? (students ?? []).find((s) => s.id === a.target_student_id)?.full_name ?? "—"
    : a.target_batch_id ? (batches ?? []).find((b) => b.id === a.target_batch_id)?.name ?? "—"
    : a.target_program_id ? pLabel(a.target_program_id) : t("an.everyone");
  const inActive = (a: { target_program_id: string | null; target_batch_id: string | null }) => !active || !a.target_program_id || a.target_program_id === active.id
    || (!!a.target_batch_id && (batches ?? []).find((b) => b.id === a.target_batch_id)?.program_id === active.id);
  const schedules: ASchedule[] = (sched ?? []).filter(inActive).map((s) => ({
    id: s.id, kind: s.kind, title: s.title, body: s.body, target: targetName(s), active: s.active,
    days: s.days ?? [], time: s.at_time ? String(s.at_time).slice(0, 5) : null, next: s.next_run_at, last: s.last_run_at, runs: s.runs,
  }));

  const programBatches = (batches ?? []).filter((b) => !active || b.program_id === active.id).map((b) => ({ id: b.id, name: b.name }));
  const programStudents = (students ?? []).filter((s) => !active || (enr ?? []).some((e) => e.student_id === s.id && e.program_id === active.id))
    .map((s) => ({ id: s.id, name: s.full_name, username: s.username }));
  const pushOn = new Set((subs ?? []).map((s) => s.user_id)).size;

  return (
    <div className="mx-auto max-w-3xl">
      <PageHeader title={t("an.title")} description={`${num(pushOn, lang)} ${t("an.pushOn")}`} />
      <Announcements lang={lang} notices={notices} schedules={schedules} batches={programBatches} students={programStudents}
        program={active ? { id: active.id, label: programLabel(active, catalog.exams, lang) } : null} />
    </div>
  );
}
