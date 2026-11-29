import Link from "next/link";
import { requireStudent } from "@/lib/auth";
import { createClient } from "@/lib/supabase/server";
import { getT } from "@/lib/i18n/server";
import { pick } from "@/lib/i18n/dict";
import { getSyllabus } from "@/lib/syllabus";

/** Only the subjects this student takes (enrolments + batch subjects). */
export default async function StudentStudy({ searchParams }: { searchParams: Promise<{ subject?: string }> }) {
  const me = await requireStudent();
  const { subject: chosen } = await searchParams;
  const { lang, t } = await getT();
  const supabase = await createClient();
  const [{ data: enr }, { data: bs }, syllabus] = await Promise.all([
    supabase.from("enrollments").select("subject_id").eq("student_id", me.id),
    supabase.from("batch_subjects").select("subject_id"),
    getSyllabus(),
  ]);
  const mine = new Set([...(enr ?? []), ...(bs ?? [])].map((x) => x.subject_id));
  const subjects = syllabus.filter((s) => mine.has(s.id));
  const subject = subjects.find((s) => s.id === chosen) ?? subjects[0];

  if (subjects.length === 0) return <p className="card p-4 text-sm text-muted">{t("study.noSubjects")}</p>;

  return (
    <div className="space-y-4">
      <h1 className="text-2xl font-semibold">{t("nav.learn")}</h1>
      <div className="flex gap-2 overflow-x-auto pb-1">
        {subjects.map((s) => (
          <Link key={s.id} href={`/student/study?subject=${s.id}`}
            className={`whitespace-nowrap rounded-full border px-3 py-1 text-sm ${s.id === subject?.id ? "border-accent bg-accent text-accent-text" : "border-border"}`}>
            {pick(s, "name", lang)}
          </Link>
        ))}
      </div>
      {subject?.chapters.map((c) => (
        <details key={c.id} className="card p-4">
          <summary className="cursor-pointer font-medium">{c.number}. {pick(c, "name", lang)}</summary>
          <ol className="mt-2 space-y-1 pl-5 text-sm">
            {c.topics.map((tp) => (
              <li key={tp.id} className="list-decimal">
                <Link href={`/student/study/${tp.id}`} className="hover:text-accent">{pick(tp, "name", lang)}</Link>
              </li>
            ))}
          </ol>
        </details>
      ))}
    </div>
  );
}
