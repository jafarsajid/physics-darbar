"use server";

import { redirect } from "next/navigation";
import { requireStudent } from "@/lib/auth";
import { createClient } from "@/lib/supabase/server";
import { createAdminClient } from "@/lib/supabase/admin";
import { getKeyedQuestions } from "@/lib/quiz";
import { renderMath } from "@/components/MathText";

const GRACE_MS = 60_000; // network slack after the timer runs out

export type SubmitPayload = {
  attemptId: string;
  answers: { questionId: string; chosen: string | null; timeMs: number }[];
};

/** Grades on the server. The browser never receives the answer keys before this. */
export async function submitAttempt(payload: SubmitPayload) {
  const me = await requireStudent();
  const admin = createAdminClient();

  const { data: attempt } = await admin.from("attempts")
    .select("id, quiz_id, student_id, started_at, submitted_at, quizzes(time_limit_sec)")
    .eq("id", payload.attemptId).single();
  if (!attempt || attempt.student_id !== me.id) throw new Error("not allowed");
  if (attempt.submitted_at) redirect(`/student/attempt/${attempt.id}`);

  const quiz = Array.isArray(attempt.quizzes) ? attempt.quizzes[0] : attempt.quizzes;
  const limit = quiz?.time_limit_sec ? quiz.time_limit_sec * 1000 + GRACE_MS : null;
  const late = limit !== null && Date.now() - new Date(attempt.started_at).getTime() > limit;

  const keyed = await getKeyedQuestions(attempt.quiz_id);
  const given = new Map(payload.answers.map((a) => [a.questionId, a]));
  // In practice mode some answers were already checked one by one — those are final.
  const { data: locked } = await admin.from("answers").select("question_id, chosen, time_ms").eq("attempt_id", attempt.id);
  const lockedMap = new Map((locked ?? []).map((l) => [l.question_id, l]));
  let score = 0;
  const rows = [...keyed.values()].map((q) => {
    const l = lockedMap.get(q.id);
    const a = l
      ? { chosen: (l.chosen as string[] | null)?.[0] ?? null, timeMs: l.time_ms ?? 0 }
      : given.get(q.id);
    const chosen = late && !l ? null : a?.chosen ?? null;
    const ok = chosen !== null && q.correct.includes(chosen);
    if (ok) score++;
    return {
      attempt_id: attempt.id, question_id: q.id,
      chosen: chosen === null ? null : [chosen], is_correct: ok,
      time_ms: Math.max(0, Math.min(a?.timeMs ?? 0, 60 * 60 * 1000)),
    };
  });

  await admin.from("answers").upsert(rows);
  await admin.from("attempts").update({
    submitted_at: new Date().toISOString(), score, max_score: keyed.size,
  }).eq("id", attempt.id);

  redirect(`/student/attempt/${attempt.id}`);
}

/**
 * Practice mode: check one answer immediately. The answer is locked once checked,
 * so a student can't peek at the key and then change their choice.
 */
export async function checkAnswer(attemptId: string, questionId: string, chosen: string, timeMs: number) {
  const me = await requireStudent();
  const admin = createAdminClient();
  const { data: attempt } = await admin.from("attempts")
    .select("id, quiz_id, student_id, submitted_at, quizzes(kind)").eq("id", attemptId).single();
  const quiz = attempt && (Array.isArray(attempt.quizzes) ? attempt.quizzes[0] : attempt.quizzes);
  if (!attempt || attempt.student_id !== me.id || attempt.submitted_at || quiz?.kind !== "practice") {
    throw new Error("not allowed");
  }
  const keyed = await getKeyedQuestions(attempt.quiz_id);
  const q = keyed.get(questionId);
  if (!q) throw new Error("not in quiz");

  const { data: existing } = await admin.from("answers").select("chosen")
    .eq("attempt_id", attemptId).eq("question_id", questionId).maybeSingle();
  const finalChoice = (existing?.chosen as string[] | null)?.[0] ?? chosen;
  if (!existing) {
    await admin.from("answers").insert({
      attempt_id: attemptId, question_id: questionId, chosen: [chosen],
      is_correct: q.correct.includes(chosen), time_ms: Math.max(0, Math.min(timeMs, 3_600_000)),
    });
  }
  return {
    chosen: finalChoice,
    correct: q.correct,
    isCorrect: q.correct.includes(finalChoice),
    explanationHtml: q.explanation ? renderMath(q.explanation) : null,
  };
}

/** Opens (or resumes) an attempt for an assignment the student can see. */
export async function startAttempt(assignmentId: string) {
  const me = await requireStudent();
  const supabase = await createClient();
  // RLS: this only returns the assignment if it targets this student or one of their batches
  const { data: a } = await supabase.from("assignments")
    .select("id, quiz_id, opens_at, due_at, max_attempts").eq("id", assignmentId).single();
  if (!a || !a.quiz_id) return { error: "এই কাজটা পাওয়া যায়নি।" } as const;
  if (new Date(a.opens_at) > new Date()) return { error: "এটা এখনো খোলেনি।" } as const;
  if (a.due_at && new Date(a.due_at) < new Date()) return { error: "সময় শেষ হয়ে গেছে।" } as const;

  const admin = createAdminClient();
  const { data: mine } = await admin.from("attempts")
    .select("id, submitted_at, started_at").eq("assignment_id", a.id).eq("student_id", me.id)
    .order("started_at", { ascending: false });
  const open = (mine ?? []).find((t) => !t.submitted_at);
  if (open) return { attemptId: open.id, startedAt: open.started_at, quizId: a.quiz_id } as const;
  if ((mine ?? []).length >= a.max_attempts) return { error: "সর্বোচ্চ সংখ্যকবার দেওয়া হয়ে গেছে।", done: mine![0].id } as const;

  const { data: created } = await admin.from("attempts")
    .insert({ quiz_id: a.quiz_id, assignment_id: a.id, student_id: me.id })
    .select("id, started_at").single();
  return { attemptId: created!.id, startedAt: created!.started_at, quizId: a.quiz_id } as const;
}
