import Link from "next/link";
import { getSyllabus, syllabusOptions } from "@/lib/syllabus";
import { getT } from "@/lib/i18n/server";
import QuestionForm from "../QuestionForm";

export default async function NewQuestion({ searchParams }: { searchParams: Promise<{ chapter?: string; saved?: string }> }) {
  const sp = await searchParams;
  const [subjects, { lang, t }] = await Promise.all([getSyllabus(), getT()]);
  return (
    <div className="space-y-4">
      <div className="flex items-center justify-between">
        <h1 className="text-2xl font-semibold">{t("q.newTitle")}</h1>
        <Link href="/teacher/questions" className="btn-ghost text-sm">{t("common.back")}</Link>
      </div>
      {sp.saved && <p className="text-sm text-ok">{t("q.saved")}</p>}
      <QuestionForm subjects={syllabusOptions(subjects, lang)} init={{ chapter_id: sp.chapter }} lang={lang} />
    </div>
  );
}
