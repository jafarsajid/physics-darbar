"use server";

import { revalidatePath } from "next/cache";
import { z } from "zod";
import { requireTeacher } from "@/lib/auth";
import { createAdminClient } from "@/lib/supabase/admin";
import { getKeyedQuestions } from "@/lib/quiz";
import { sendPush } from "@/lib/push";

const Marks = z.array(z.object({
  questionId: z.string().uuid(),
  marks: z.number().min(0).nullable(),
  feedback: z.string().trim().max(2000).nullable(),
}));

/** Save the mentor's marks for each CQ part. With `publish` the student sees the result (and gets a notification the first time). */
export async function gradeAttempt(attemptId: string, raw: z.input<typeof Marks>, publish: boolean) {
  await requireTeacher();
  const p = Marks.safeParse(raw);
  if (!p.success) return { error: "invalid" };
  const admin = createAdminClient();
  const { data: attempt } = await admin.from("attempts")
    .select("id, quiz_id, student_id, graded_at, quizzes(title)").eq("id", attemptId).single();
  if (!attempt) return { error: "not found" };

  const keyed = await getKeyedQuestions(attempt.quiz_id);
  const rows = p.data.filter((m) => keyed.get(m.questionId)?.format === "cq").map((m) => {
    const max = keyed.get(m.questionId)!.marks;
    const given = m.marks === null ? null : Math.min(max, Math.max(0, m.marks));
    return { attempt_id: attemptId, question_id: m.questionId, marks_awarded: given, feedback: m.feedback || null,
      is_correct: given === null ? null : given >= max };
  });
  for (const r of rows) {
    await admin.from("answers").upsert(r, { onConflict: "attempt_id,question_id" });
  }

  if (publish) {
    const { data: all } = await admin.from("answers").select("question_id, is_correct, marks_awarded").eq("attempt_id", attemptId);
    let score = 0, max = 0;
    for (const q of keyed.values()) {
      const a = (all ?? []).find((x) => x.question_id === q.id);
      if (q.format === "cq") { max += q.marks; score += Number(a?.marks_awarded ?? 0); }
      else { max += 1; score += a?.is_correct ? 1 : 0; }
    }
    await admin.from("attempts").update({ score, max_score: max, graded_at: new Date().toISOString() }).eq("id", attemptId);
    if (!attempt.graded_at) {
      const quiz = Array.isArray(attempt.quizzes) ? attempt.quizzes[0] : attempt.quizzes;
      await sendPush([attempt.student_id], {
        bn: { title: "✅ খাতা দেখা হয়েছে", body: `${quiz?.title ?? ""} · ${score}/${max}` },
        en: { title: "✅ Script marked", body: `${quiz?.title ?? ""} · ${score}/${max}` },
        url: `/student/attempt/${attemptId}`, tag: `graded-${attemptId}`,
      });
    }
  }
  revalidatePath("/teacher/grade");
  revalidatePath(`/teacher/grade/${attemptId}`);
  revalidatePath(`/teacher/quizzes/${attempt.quiz_id}`);
  revalidatePath("/teacher", "layout");
  return { ok: true };
}
