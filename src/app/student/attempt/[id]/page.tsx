import Link from "next/link";
import { notFound } from "next/navigation";
import { requireStudent } from "@/lib/auth";
import { createAdminClient } from "@/lib/supabase/admin";
import { getKeyedQuestions } from "@/lib/quiz";
import { getT } from "@/lib/i18n/server";
import { OPTION_LABEL } from "@/lib/i18n/dict";
import MathText from "@/components/MathText";

export default async function AttemptReview({ params }: { params: Promise<{ id: string }> }) {
  const { id } = await params;
  const me = await requireStudent();
  const { t } = await getT();
  const admin = createAdminClient();

  const { data: attempt } = await admin.from("attempts")
    .select("id, quiz_id, student_id, score, max_score, submitted_at, quizzes(title, show_review)")
    .eq("id", id).single();
  if (!attempt || attempt.student_id !== me.id || !attempt.submitted_at) notFound();
  const quiz = Array.isArray(attempt.quizzes) ? attempt.quizzes[0] : attempt.quizzes;

  const [keyed, { data: answers }] = await Promise.all([
    getKeyedQuestions(attempt.quiz_id),
    admin.from("answers").select("question_id, chosen, is_correct").eq("attempt_id", id),
  ]);
  const byQ = new Map((answers ?? []).map((a) => [a.question_id, a]));
  const pct = attempt.max_score ? Math.round((100 * Number(attempt.score)) / Number(attempt.max_score)) : 0;

  // Wrong answers first — that's where the learning is
  const list = [...keyed.values()].sort((a, b) =>
    Number(byQ.get(a.id)?.is_correct ?? false) - Number(byQ.get(b.id)?.is_correct ?? false));

  return (
    <div className="mx-auto max-w-2xl space-y-4">
      <div className="card p-5 text-center">
        <div className="text-sm text-muted">{quiz?.title}</div>
        <div className="text-4xl font-bold">{attempt.score}/{attempt.max_score}</div>
        <div className={pct >= 80 ? "text-ok" : pct >= 50 ? "text-warn" : "text-danger"}>{pct}%</div>
      </div>

      {quiz?.show_review === false ? (
        <p className="card p-4 text-sm text-muted">{t("s.reviewLater")}</p>
      ) : list.map((q, i) => {
        const a = byQ.get(q.id);
        const mine = (a?.chosen as string[] | null)?.[0] ?? null;
        const L = OPTION_LABEL[q.lang ?? "bn"];
        return (
          <div key={q.id} className={`card space-y-3 p-4 ${a?.is_correct ? "" : "border-danger"}`}>
            <div className="flex gap-2 font-medium">
              <span>{a?.is_correct ? "✅" : mine ? "❌" : "⚪"}</span>
              <span className="text-muted">{i + 1}.</span>
              <MathText text={q.body} />
            </div>
            <div className="space-y-1 text-sm">
              {q.options.map((o) => {
                const isRight = q.correct.includes(o.key);
                const isMine = mine === o.key;
                return (
                  <div key={o.key} className={`flex gap-2 rounded p-2 ${isRight ? "bg-surface-2 text-ok" : isMine ? "text-danger" : ""}`}>
                    <span className="text-muted">{L[o.key]}.</span><MathText text={o.text} />
                    {isMine && <span className="ml-auto text-xs">{t("s.yourAnswer")}</span>}
                  </div>
                );
              })}
            </div>
            {q.explanation && (
              <div className="rounded-lg bg-surface-2 p-3 text-sm">
                <div className="mb-1 text-xs text-muted">{t("s.explanation")}</div>
                <MathText text={q.explanation} />
              </div>
            )}
          </div>
        );
      })}
      <Link href="/student/tasks" className="btn-ghost">{t("s.backTasks")}</Link>
    </div>
  );
}
