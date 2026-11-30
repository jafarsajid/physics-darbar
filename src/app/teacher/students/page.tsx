import { num, pick } from "@/lib/i18n/dict";
import { catalogForClient, programLabel, subjectsForExam } from "@/lib/programs";
import StudentsView from "./StudentsView";
import { loadStudentsData } from "./data";

export default async function StudentsPage({ searchParams }: { searchParams: Promise<{ archived?: string }> }) {
  const { archived } = await searchParams;
  const { lang, t, catalog, active, programs, allBatches, allStudents, enrollments } = await loadStudentsData();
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
    count: new Set(enrollments.filter((e) => e.program_id === p.id).map((e) => e.student_id)).size,
  }));

  const title = `${t("st.title")}${activeProgram ? ` · ${activeProgram.label}` : ""}`;
  return (
    <StudentsView lang={lang} title={title} countLabel={num(scopedStudents.length, lang)}
      activeProgram={activeProgram} programs={programs} batches={scopedBatches} allBatches={allBatches}
      students={scopedStudents} wizard={wizard} programRows={programRows} showArchive={archived === "1"}
      hasAnyProgram={client.programs.length > 0} />
  );
}
