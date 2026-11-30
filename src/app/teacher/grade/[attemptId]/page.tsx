import { notFound } from "next/navigation";
import { requireTeacher } from "@/lib/auth";
import { createAdminClient } from "@/lib/supabase/admin";
import { getKeyedQuestions } from "@/lib/quiz";
import { getT } from "@/lib/i18n/server";
import { signedUrls } from "@/lib/files";
import { toBlocks } from "@/lib/blocks";
import { renderMath } from "@/components/MathText";
import Grader from "./Grader";

export default async function GradePage({ params }: { params: Promise<{ attemptId: string }> }) {
  const { attemptId } = await params;
  await requireTeacher();
  const { lang } = await getT();
  const admin = createAdminClient();
  const { data: attempt } = await admin.from("attempts")
    .select("id, quiz_id, submitted_at, graded_at, profiles(full_name, username), quizzes(title)").eq("id", attemptId).single();
  if (!attempt || !attempt.submitted_at) notFound();

  const [keyed, { data: answers }, { data: pages }, { data: next }] = await Promise.all([
    getKeyedQuestions(attempt.quiz_id),
    admin.from("answers").select("question_id, is_correct, marks_awarded, feedback").eq("attempt_id", attemptId),
    admin.from("attempt_pages").select("id, path").eq("attempt_id", attemptId).order("position"),
    admin.from("attempts").select("id").eq("needs_grading", true).is("graded_at", null).not("submitted_at", "is", null)
      .neq("id", attemptId).order("submitted_at").limit(1),
  ]);
  const list = [...keyed.values()];
  const [pageUrls, stemUrls] = await Promise.all([
    signedUrls("answer-scripts", (pages ?? []).map((p) => p.path), 3 * 3600),
    signedUrls("question-images", list.map((q) => q.stems?.image_path)),
  ]);
  const byQ = new Map((answers ?? []).map((a) => [a.question_id, a]));
  const blocks = toBlocks(list).filter((b) => b.kind === "cq").map((b) => b.kind === "cq" ? {
    key: b.key,
    stemHtml: b.stem?.body ? renderMath(b.stem.body) : "",
    image: b.stem?.image_path ? stemUrls.get(b.stem.image_path) ?? null : null,
    parts: b.parts.map((p) => {
      const a = byQ.get(p.id);
      return {
        id: p.id, label: p.part ?? "", html: renderMath(p.body), max: p.marks,
        answerHtml: p.answer ? renderMath(p.answer) : "",
        marks: a?.marks_awarded === null || a?.marks_awarded === undefined ? null : Number(a.marks_awarded),
        feedback: a?.feedback ?? "",
      };
    }),
  } : null).filter(Boolean) as Parameters<typeof Grader>[0]["blocks"];
  const mcq = list.filter((q) => q.format !== "cq");
  const mcqRight = mcq.filter((q) => byQ.get(q.id)?.is_correct).length;
  const p = Array.isArray(attempt.profiles) ? attempt.profiles[0] : attempt.profiles;
  const quiz = Array.isArray(attempt.quizzes) ? attempt.quizzes[0] : attempt.quizzes;

  return (
    <Grader lang={lang} attemptId={attemptId} student={`${p?.full_name ?? ""}`} title={quiz?.title ?? ""}
      graded={!!attempt.graded_at} pages={(pages ?? []).map((x) => pageUrls.get(x.path) ?? "")}
      blocks={blocks} mcq={{ right: mcqRight, total: mcq.length }} nextId={next?.[0]?.id ?? null} />
  );
}
