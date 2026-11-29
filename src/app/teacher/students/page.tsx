import Link from "next/link";
import { createClient } from "@/lib/supabase/server";
import { getT } from "@/lib/i18n/server";
import { pick } from "@/lib/i18n/dict";
import { catalogForClient, getCatalog, programLabel } from "@/lib/programs";
import { ArchiveProgram, CreateBatchForm, CreateStudentsForm, ProgramForm, StudentRow } from "./forms";

export default async function StudentsPage({ searchParams }: { searchParams: Promise<{ program?: string }> }) {
  const { program: filter } = await searchParams;
  const supabase = await createClient();
  const [{ lang, t }, catalog, { data: batches }, { data: students }, { data: members }, { data: enrollments }, { data: batchSubjects }] =
    await Promise.all([
      getT(),
      getCatalog(),
      supabase.from("batches").select("id, name, program_id, is_private, schedule, is_active").order("created_at"),
      supabase.from("profiles").select("id, full_name, username, medium, is_active, must_change_password")
        .eq("role", "student").order("full_name"),
      supabase.from("batch_members").select("batch_id, student_id"),
      supabase.from("enrollments").select("student_id, program_id, subject_id"),
      supabase.from("batch_subjects").select("batch_id, subject_id"),
    ]);

  const client = catalogForClient(catalog, lang);
  const subjName = (id: string) => pick(catalog.subjects.find((s) => s.id === id), "name", lang);
  const programs = catalog.programs;
  const batchList = (batches ?? []).filter((b) => !filter || b.program_id === filter);
  const enrolledIn = (sid: string) => (enrollments ?? []).filter((e) => e.student_id === sid);
  const studentList = (students ?? []).filter((s) => !filter || enrolledIn(s.id).some((e) => e.program_id === filter));
  const memberOf = (sid: string) => (members ?? []).filter((m) => m.student_id === sid).map((m) => m.batch_id);

  const studentEnrollments = (sid: string) => {
    const byProgram = new Map<string, string[]>();
    enrolledIn(sid).forEach((e) => byProgram.set(e.program_id, [...(byProgram.get(e.program_id) ?? []), subjName(e.subject_id)]));
    return [...byProgram.entries()].map(([program_id, subjects]) => {
      const p = programs.find((x) => x.id === program_id);
      return { program_id, label: p ? programLabel(p, catalog.exams, lang) : "?", subjects };
    });
  };

  const chip = (href: string, label: string, active: boolean) => (
    <Link key={href} href={href}
      className={`whitespace-nowrap rounded-full border px-3 py-1 text-sm ${active ? "border-accent bg-accent text-accent-text" : "border-border hover:bg-surface-2"}`}>
      {label}
    </Link>
  );

  return (
    <div className="space-y-6">
      <h1 className="text-2xl font-semibold">{t("st.title")}</h1>

      {/* Program filter */}
      <div className="flex gap-2 overflow-x-auto pb-1">
        {chip("/teacher/students", t("prog.all"), !filter)}
        {programs.filter((p) => !p.is_archived).map((p) => chip(`/teacher/students?program=${p.id}`, programLabel(p, catalog.exams, lang), filter === p.id))}
      </div>

      {programs.length === 0 ? (
        <div className="grid gap-4 lg:grid-cols-2">
          <div className="card p-4 text-sm text-muted">{t("prog.none")}</div>
          <ProgramForm catalog={client} lang={lang} />
        </div>
      ) : (
        <section className="grid gap-4 lg:grid-cols-3">
          <CreateStudentsForm catalog={client} batches={batches ?? []} lang={lang} />
          <CreateBatchForm catalog={client} lang={lang} />
          <ProgramForm catalog={client} lang={lang} />
        </section>
      )}

      {/* Programs overview */}
      {programs.length > 0 && (
        <section className="space-y-2">
          <h2 className="text-lg font-semibold">{t("prog.title")}</h2>
          <div className="grid gap-3 sm:grid-cols-2 lg:grid-cols-3">
            {programs.filter((p) => !filter || p.id === filter).map((p) => {
              const nStudents = new Set((enrollments ?? []).filter((e) => e.program_id === p.id).map((e) => e.student_id)).size;
              const nBatches = (batches ?? []).filter((b) => b.program_id === p.id).length;
              return (
                <div key={p.id} className={`card flex items-center justify-between p-4 ${p.is_archived ? "opacity-50" : ""}`}>
                  <div>
                    <div className="font-semibold">{programLabel(p, catalog.exams, lang)}</div>
                    <div className="text-xs text-muted">
                      {nStudents}{t("prog.studentsN")} · {nBatches}{t("prog.batchesN")}{p.is_archived && ` · ${t("prog.archived")}`}
                    </div>
                  </div>
                  <ArchiveProgram id={p.id} archived={p.is_archived} lang={lang} />
                </div>
              );
            })}
          </div>
        </section>
      )}

      <section className="space-y-2">
        <h2 className="text-lg font-semibold">{t("st.batches")}</h2>
        {batchList.length === 0 && <p className="text-sm text-muted">{filter ? t("prog.noBatchFor") : t("st.noBatch")}</p>}
        <div className="grid gap-3 sm:grid-cols-2 lg:grid-cols-3">
          {batchList.map((b) => {
            const p = programs.find((x) => x.id === b.program_id);
            const subs = (batchSubjects ?? []).filter((x) => x.batch_id === b.id).map((x) => subjName(x.subject_id));
            return (
              <div key={b.id} className="card p-4">
                <div className="font-semibold">{b.name}</div>
                <div className="text-sm text-muted">
                  {p ? programLabel(p, catalog.exams, lang) : "—"}{b.is_private && ` · ${t("st.privateTag")}`}
                </div>
                {subs.length > 0 && <div className="mt-1 text-sm">{subs.join(", ")}</div>}
                {b.schedule && <div className="mt-1 text-sm text-muted">{b.schedule}</div>}
                <div className="mt-2 text-xs text-muted">
                  {(members ?? []).filter((m) => m.batch_id === b.id).length} {t("common.people")}
                </div>
              </div>
            );
          })}
        </div>
      </section>

      <section className="space-y-2">
        <h2 className="text-lg font-semibold">{t("st.students")} ({studentList.length})</h2>
        <div className="card divide-y divide-border">
          {studentList.length === 0 && <p className="p-4 text-sm text-muted">{t("st.noStudent")}</p>}
          {studentList.map((s) => (
            <StudentRow key={s.id} student={s} batches={batches ?? []} memberOf={memberOf(s.id)}
              enrollments={studentEnrollments(s.id)} catalog={client} lang={lang} />
          ))}
        </div>
      </section>
    </div>
  );
}
