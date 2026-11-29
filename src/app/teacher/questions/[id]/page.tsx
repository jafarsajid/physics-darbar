import Link from "next/link";
import { notFound } from "next/navigation";
import { createClient } from "@/lib/supabase/server";
import { getSyllabus, syllabusOptions } from "@/lib/syllabus";
import { getT } from "@/lib/i18n/server";
import QuestionForm from "../QuestionForm";

export default async function EditQuestion({ params }: { params: Promise<{ id: string }> }) {
  const { id } = await params;
  const supabase = await createClient();
  const [{ data: q }, subjects, { lang, t }] = await Promise.all([
    supabase.from("questions").select("*, question_keys(correct, explanation)").eq("id", id).single(),
    getSyllabus(),
    getT(),
  ]);
  if (!q) notFound();
  const key = Array.isArray(q.question_keys) ? q.question_keys[0] : q.question_keys;

  return (
    <div className="space-y-4">
      <div className="flex items-center justify-between">
        <h1 className="text-2xl font-semibold">{t("q.editTitle")}</h1>
        <Link href={`/teacher/questions?chapter=${q.chapter_id ?? ""}`} className="btn-ghost text-sm">{t("common.back")}</Link>
      </div>
      <QuestionForm subjects={syllabusOptions(subjects, lang)} lang={lang}
        init={{ ...q, correct: key?.correct?.[0], explanation: key?.explanation }} />
    </div>
  );
}
