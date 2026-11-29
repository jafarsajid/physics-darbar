import Link from "next/link";
import { createClient } from "@/lib/supabase/server";
import { getSyllabus, syllabusOptions } from "@/lib/syllabus";
import { getT } from "@/lib/i18n/server";
import type { Key } from "@/lib/i18n/dict";
import RecipeForm from "./RecipeForm";

export default async function QuizzesPage() {
  const supabase = await createClient();
  const [subjects, { lang, t }, { data: quizzes }] = await Promise.all([
    getSyllabus(),
    getT(),
    supabase.from("quizzes").select("id, title, kind, time_limit_sec, created_at, quiz_questions(count), assignments(count)")
      .order("created_at", { ascending: false }).limit(50),
  ]);

  return (
    <div className="space-y-6">
      <h1 className="text-2xl font-semibold">{t("qz.title")}</h1>
      <RecipeForm subjects={syllabusOptions(subjects, lang)} lang={lang} />

      <section className="space-y-2">
        <h2 className="text-lg font-semibold">{t("qz.previous")}</h2>
        {(quizzes ?? []).length === 0 && <p className="text-sm text-muted">{t("qz.none")}</p>}
        <div className="card divide-y divide-border">
          {(quizzes ?? []).map((q) => {
            const nq = (q.quiz_questions as { count: number }[])?.[0]?.count ?? 0;
            const na = (q.assignments as { count: number }[])?.[0]?.count ?? 0;
            return (
              <Link key={q.id} href={`/teacher/quizzes/${q.id}`} className="flex items-center justify-between p-4 hover:bg-surface-2">
                <div>
                  <div className="font-medium">{q.title}</div>
                  <div className="text-xs text-muted">
                    {t(`kind.${q.kind}` as Key)} · {nq}{t("common.questionsN")}
                    {q.time_limit_sec ? ` · ${Math.round(q.time_limit_sec / 60)} ${t("common.minutes")}` : ""} · {na}{t("qz.assignedN")}
                  </div>
                </div>
                <span className="text-muted">→</span>
              </Link>
            );
          })}
        </div>
      </section>
    </div>
  );
}
