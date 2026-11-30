import { createClient } from "@/lib/supabase/server";
import { getT } from "@/lib/i18n/server";
import { num, pick } from "@/lib/i18n/dict";
import { catalogForClient, getActiveProgram, getCatalog, programLabel, subjectsForExam } from "@/lib/programs";
import StudentsView, { type SBatch, type SStudent, type SProgram } from "./StudentsView";

/** Latin suffix for suggested usernames: HSC-28 → "h28", CSCA-27 → "c27". */
function suffix(examCode: string, year: number) {
  return `${examCode[0]}${String(year).slice(-2)}`;
}

export default async function StudentsPage({ searchParams }: { searchParams: Promise<{ archived?: string }> }) {
  const { archived } = await searchParams;
  const supabase = await createClient();
  const [{ lang, t }, catalog, active, { data: batches }, { data: students }, { data: members }, { data: enrollments }, { data: batchSubjects }] =
    await Promise.all([
      getT(),
      getCatalog(),
      getActiveProgram(),
      supabase.from("batches").select("id, name, program_id, is_private, schedule, is_active").order("created_at"),
      supabase.from("profiles").select("id, full_name, username, is_active, must_change_password")
        .eq("role", "student").order("full_name"),
      supabase.from("batch_members").select("batch_id, student_id"),
      supabase.from("enrollments").select("student_id, program_id, subject_id"),
      supabase.from("batch_subjects").select("batch_id, subject_id"),
    ]);

  const subjName = (id: string) => pick(catalog.subjects.find((s) => s.id === id), "name", lang);
  const labelOf = (pid: string) => {
    const p = catalog.programs.find((x) => x.id === pid);
    return p ? programLabel(p, catalog.exams, lang) : "?";
  };

  const programs: SProgram[] = catalog.programs.filter((p) => !p.is_archived).map((p) => ({
    id: p.id,
    label: programLabel(p, catalog.exams, lang),
    suffix: suffix(p.exam_code, p.session_year),
    subjects: subjectsForExam(p.exam_code, catalog.exams, catalog.subjects).map((s) => ({ id: s.id, name: pick(s, "name", lang) })),
  }));

  const allBatches: SBatch[] = (batches ?? []).filter((b) => b.is_active !== false).map((b) => ({
    id: b.id, name: b.name, program_id: b.program_id, is_private: b.is_private, schedule: b.schedule,
    count: (members ?? []).filter((m) => m.batch_id === b.id).length,
    subject_ids: (batchSubjects ?? []).filter((x) => x.batch_id === b.id).map((x) => x.subject_id),
  }));

  const allStudents: SStudent[] = (students ?? []).map((s) => {
    const mine = (enrollments ?? []).filter((e) => e.student_id === s.id);
    const byProgram = new Map<string, string[]>();
    mine.forEach((e) => byProgram.set(e.program_id, [...(byProgram.get(e.program_id) ?? []), e.subject_id]));
    return {
      id: s.id, full_name: s.full_name, username: s.username,
      is_active: s.is_active, must_change_password: s.must_change_password,
      batch_ids: (members ?? []).filter((m) => m.student_id === s.id).map((m) => m.batch_id),
      enrollments: [...byProgram.entries()].map(([program_id, ids]) => ({
        program_id, label: labelOf(program_id), subject_ids: ids, subjects: ids.map(subjName),
      })),
    };
  });

  // Scope to the program picked in the sidebar ("room"); "all programs" shows everyone.
  const scopedStudents = active ? allStudents.filter((s) => s.enrollments.some((e) => e.program_id === active.id)) : allStudents;
  const scopedBatches = active ? allBatches.filter((b) => b.program_id === active.id) : allBatches;
  const activeProgram = active ? programs.find((p) => p.id === active.id) ?? null : null;

  const client = catalogForClient(catalog, lang);
  const wizard = {
    exams: catalog.exams.map((e) => ({
      code: e.code, category: e.category, name: pick(e, "name", lang),
      subjects: subjectsForExam(e.code, catalog.exams, catalog.subjects).map((s) => pick(s, "name", lang)),
    })),
    existing: catalog.programs.map((p) => ({ id: p.id, exam_code: p.exam_code, session_year: p.session_year, medium: p.medium })),
  };
  const programRows = catalog.programs.map((p) => ({
    id: p.id, label: programLabel(p, catalog.exams, lang), archived: p.is_archived,
    count: new Set((enrollments ?? []).filter((e) => e.program_id === p.id).map((e) => e.student_id)).size,
  }));

  const title = `${t("st.title")}${activeProgram ? ` · ${activeProgram.label}` : ""}`;
  return (
    <StudentsView lang={lang} title={title} countLabel={num(scopedStudents.length, lang)}
      activeProgram={activeProgram} programs={programs} batches={scopedBatches} allBatches={allBatches}
      students={scopedStudents} wizard={wizard} programRows={programRows} showArchive={archived === "1"}
      hasAnyProgram={client.programs.length > 0} />
  );
}
