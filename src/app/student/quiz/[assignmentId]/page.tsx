import Link from "next/link";
import { redirect } from "next/navigation";
import { createAdminClient } from "@/lib/supabase/admin";
import { getKeyedQuestions, getQuizQuestions } from "@/lib/quiz";
import { renderMath } from "@/components/MathText";
import { getT } from "@/lib/i18n/server";
import { DICT, OPTION_LABEL, type Key } from "@/lib/i18n/dict";
import { startAttempt } from "../actions";
import QuizRunner, { type Feedback } from "./QuizRunner";
import ExamRunner from "./ExamRunner";
import { signedUrls } from "@/lib/files";
import { toBlocks } from "@/lib/blocks";

export default async function TakeQuiz({ params }: { params: Promise<{ assignmentId: string }> }) {
  const { assignmentId } = await params;
  const { lang, t } = await getT();
  const r = await startAttempt(assignmentId);
  if ("error" in r) {
    if ("done" in r && r.done) redirect(`/student/attempt/${r.done}`);
    return (
      <div className="card space-y-3 p-6">
        <p>{t(r.error as Key)}</p>
        <Link href="/student/tasks" className="btn-ghost text-sm">{t("s.backTasks")}</Link>
      </div>
    );
  }

  const admin = createAdminClient();
  const { data: quiz } = await admin.from("quizzes")
    .select("title, time_limit_sec, shuffle, kind").eq("id", r.quizId).single();
  const questions = await getQuizQuestions(r.quizId, r.attemptId, quiz?.shuffle ?? true);
  const practice = quiz?.kind === "practice";
  const endsAt = quiz?.time_limit_sec ? new Date(r.startedAt).getTime() + quiz.time_limit_sec * 1000 : null;

  // Exam with CQ: whole paper on one page, answers on paper, photos uploaded
  if (questions.some((q) => q.format === "cq")) {
    const [{ data: pages }, stemUrls] = await Promise.all([
      admin.from("attempt_pages").select("id, path").eq("attempt_id", r.attemptId).order("position"),
      signedUrls("question-images", questions.map((q) => q.stems?.image_path)),
    ]);
    const pageUrls = await signedUrls("answer-scripts", (pages ?? []).map((p) => p.path));
    const blocks = toBlocks(questions).map((b) => b.kind === "cq"
      ? {
          kind: "cq" as const, key: b.key,
          stemHtml: b.stem?.body ? renderMath(b.stem.body) : "",
          image: b.stem?.image_path ? stemUrls.get(b.stem.image_path) ?? null : null,
          parts: b.parts.map((p) => ({ id: p.id, label: p.part ?? "", html: renderMath(p.body), marks: p.marks })),
        }
      : {
          kind: "mcq" as const, key: b.key, id: b.q.id, html: renderMath(b.q.body),
          options: b.q.options.map((o) => ({ key: o.key, label: OPTION_LABEL[b.q.lang ?? "bn"][o.key] ?? o.key, html: renderMath(o.text) })),
        });
    return (
      <ExamRunner title={quiz?.title ?? ""} attemptId={r.attemptId} blocks={blocks} endsAt={endsAt} lang={lang}
        pages={(pages ?? []).map((p) => ({ id: p.id, url: pageUrls.get(p.path) ?? "" }))} />
    );
  }

  // Practice: answers already checked before a reload come back with their feedback
  const checked: Record<string, Feedback> = {};
  if (practice) {
    const { data: done } = await admin.from("answers").select("question_id, chosen, is_correct").eq("attempt_id", r.attemptId);
    if (done?.length) {
      const keyed = await getKeyedQuestions(r.quizId);
      for (const d of done) {
        const k = keyed.get(d.question_id);
        if (!k) continue;
        checked[d.question_id] = {
          chosen: (d.chosen as string[] | null)?.[0] ?? "",
          correct: k.correct, isCorrect: !!d.is_correct,
          explanationHtml: k.explanation ? renderMath(k.explanation) : null,
        };
      }
    }
  }

  // Pre-render math on the server; the client only shows HTML (no keys are sent).
  const prepared = questions.map((q) => ({
    id: q.id,
    html: renderMath(q.body),
    options: q.options.map((o) => ({ key: o.key, label: OPTION_LABEL[q.lang ?? "bn"][o.key] ?? o.key, html: renderMath(o.text) })),
  }));

  return (
    <QuizRunner title={quiz?.title ?? ""} attemptId={r.attemptId} questions={prepared} endsAt={endsAt}
      practice={practice} initialChecked={checked} text={DICT[lang]} />
  );
}
