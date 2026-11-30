import Link from "next/link";
import { notFound } from "next/navigation";
import { requireStudent } from "@/lib/auth";
import { createAdminClient } from "@/lib/supabase/admin";
import { getKeyedQuestions } from "@/lib/quiz";
import { getT } from "@/lib/i18n/server";
import { OPTION_LABEL } from "@/lib/i18n/dict";
import MathText from "@/components/MathText";
import { CheckCircle2, Hourglass, MessageSquare } from "lucide-react";
import { num } from "@/lib/i18n/dict";
import { signedUrls } from "@/lib/files";
import { toBlocks } from "@/lib/blocks";

export default async function AttemptReview({ params }: { params: Promise<{ id: string }> }) {
  const { id } = await params;
  const me = await requireStudent();
  const { lang, t } = await getT();
  const admin = createAdminClient();

  const { data: attempt } = await admin.from("attempts")
    .select("id, quiz_id, student_id, score, max_score, submitted_at, needs_grading, graded_at, quizzes(title, show_review)")
    .eq("id", id).single();
  if (!attempt || attempt.student_id !== me.id || !attempt.submitted_at) notFound();
  const quiz = Array.isArray(attempt.quizzes) ? attempt.quizzes[0] : attempt.quizzes;

  const [keyed, { data: answers }, { data: pages }] = await Promise.all([
    getKeyedQuestions(attempt.quiz_id),
    admin.from("answers").select("question_id, chosen, is_correct, marks_awarded, feedback").eq("attempt_id", id),
    admin.from("attempt_pages").select("id, path").eq("attempt_id", id).order("position"),
  ]);
  const waiting = attempt.needs_grading && !attempt.graded_at;
  const pageUrls = await signedUrls("answer-scripts", (pages ?? []).map((p) => p.path));
  const cqBlocks = toBlocks([...keyed.values()]).filter((b) => b.kind === "cq");
  const byQ = new Map((answers ?? []).map((a) => [a.question_id, a]));
  const pct = attempt.max_score ? Math.round((100 * Number(attempt.score)) / Number(attempt.max_score)) : 0;

  // Wrong answers first — that's where the learning is
  const list = [...keyed.values()].filter((q) => q.format !== "cq").sort((a, b) =>
    Number(byQ.get(a.id)?.is_correct ?? false) - Number(byQ.get(b.id)?.is_correct ?? false));

  return (
    <div className="mx-auto max-w-2xl space-y-4">
      {waiting ? (
        <div className="card space-y-2 p-5 text-center">
          <div className="text-sm text-muted">{quiz?.title}</div>
          <div className="flex items-center justify-center gap-2 text-lg font-semibold text-ok"><CheckCircle2 size={22} />{t("ex.submitted")}</div>
          <p className="flex items-center justify-center gap-1.5 text-sm text-warn"><Hourglass size={15} />{t("ex.waiting")}</p>
          {list.length > 0 && <p className="t-small text-muted">{t("cq.mcq")} <span className="num">{num(Number(attempt.score), lang)}/{num(list.length, lang)}</span></p>}
        </div>
      ) : (
        <div className="card p-5 text-center">
          <div className="text-sm text-muted">{quiz?.title}</div>
          <div className="num text-4xl font-bold">{num(Number(attempt.score), lang)}/{num(Number(attempt.max_score), lang)}</div>
          <div className={pct >= 80 ? "text-ok" : pct >= 50 ? "text-warn" : "text-danger"}>{num(pct, lang)}%</div>
        </div>
      )}

      {!waiting && cqBlocks.map((b, bi) => b.kind === "cq" && (
        <section key={b.key} className="card space-y-3 p-4">
          <div className="flex items-center gap-2">
            <span className="num flex h-7 w-7 items-center justify-center rounded-full bg-accent-soft text-sm font-semibold text-accent">{num(bi + 1, lang)}</span>
            <span className="num t-small text-muted">{num(b.parts.reduce((n, p) => n + Number(byQ.get(p.id)?.marks_awarded ?? 0), 0), lang)}/{num(b.parts.reduce((n, p) => n + p.marks, 0), lang)}</span>
          </div>
          {b.stem?.body && <MathText text={b.stem.body} className="text-sm leading-relaxed text-muted" />}
          {b.parts.map((p) => {
            const a = byQ.get(p.id);
            const got = Number(a?.marks_awarded ?? 0);
            return (
              <div key={p.id} className="space-y-1.5 border-t border-border pt-2.5">
                <div className="flex gap-2 text-sm">
                  <span className="font-semibold text-accent">{p.part}.</span>
                  <MathText text={p.body} className="min-w-0 flex-1" />
                  <span className={`num flex-none font-semibold ${got >= p.marks ? "text-ok" : got > 0 ? "text-warn" : "text-danger"}`}>{num(got, lang)}/{num(p.marks, lang)}</span>
                </div>
                {a?.feedback && <p className="flex gap-1.5 rounded-[var(--radius-control)] bg-accent-soft p-2 text-sm"><MessageSquare size={15} className="mt-0.5 flex-none text-accent" />{a.feedback}</p>}
                {quiz?.show_review !== false && p.answer && (
                  <details className="text-sm"><summary className="cursor-pointer text-muted">{t("cq.answer")}</summary>
                    <MathText text={p.answer} className="mt-1 rounded-[var(--radius-control)] bg-surface-2 p-2" /></details>
                )}
              </div>
            );
          })}
        </section>
      ))}

      {(pages ?? []).length > 0 && (
        <details className="card p-4" open={waiting}>
          <summary className="cursor-pointer font-medium">{t("ex.myScript")} · <span className="num">{num(pages!.length, lang)}</span></summary>
          <div className="mt-3 grid grid-cols-3 gap-2 sm:grid-cols-4">
            {pages!.map((pg, i) => (
              <a key={pg.id} href={pageUrls.get(pg.path)} target="_blank" rel="noreferrer">
                {/* eslint-disable-next-line @next/next/no-img-element */}
                <img src={pageUrls.get(pg.path)} alt={`${t("ex.page")} ${i + 1}`} className="aspect-[3/4] w-full rounded-lg border border-border object-cover" />
              </a>
            ))}
          </div>
        </details>
      )}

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
