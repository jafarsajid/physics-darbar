import Link from "next/link";
import { requireStudent } from "@/lib/auth";
import { getT } from "@/lib/i18n/server";
import { buildReport } from "@/lib/reports";
import { PageHeader } from "@/components/ui/basics";
import StudentReportView from "@/components/charts/StudentReportView";

/** "আমি" tab: the student's own report (same picture the mentor sees, without the mentor's buttons). */
export default async function Me({ searchParams }: { searchParams: Promise<{ subject?: string }> }) {
  const me = await requireStudent();
  const { subject } = await searchParams;
  const { lang, t } = await getT();
  const r = await buildReport({ programId: null, batchId: null, studentId: me.id, subjectId: subject ?? null, days: null, lang });
  return (
    <div className="mx-auto max-w-3xl">
      <PageHeader title={t("me.title")} />
      {r.subjects.length > 1 && (
        <div className="no-scrollbar -mx-4 mb-5 flex gap-2 overflow-x-auto px-4 md:mx-0 md:px-0">
          {r.subjects.map((s) => <Link key={s.id} href={`/student/me?subject=${s.id}`} className="chip" data-active={r.subjectId === s.id}>{s.name}</Link>)}
        </div>
      )}
      <StudentReportView r={r} lang={lang} studentId={me.id} mentor={false} />
    </div>
  );
}
