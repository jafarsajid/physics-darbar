"use server";

import { redirect } from "next/navigation";
import { revalidatePath } from "next/cache";
import { randomUUID } from "crypto";
import { removeFiles, signedUrls, uploadImage } from "@/lib/files";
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
  if (!a || !a.quiz_id) return { error: "s.err.notFound" } as const;
  if (new Date(a.opens_at) > new Date()) return { error: "s.err.notOpen" } as const;
  if (a.due_at && new Date(a.due_at) < new Date()) return { error: "s.err.closed" } as const;

  const admin = createAdminClient();
  const { data: mine } = await admin.from("attempts")
    .select("id, submitted_at, started_at").eq("assignment_id", a.id).eq("student_id", me.id)
    .order("started_at", { ascending: false });
  const open = (mine ?? []).find((t) => !t.submitted_at);
  if (open) return { attemptId: open.id, startedAt: open.started_at, quizId: a.quiz_id } as const;
  if ((mine ?? []).length >= a.max_attempts) return { error: "s.err.max", done: mine![0].id } as const;

  const { data: created } = await admin.from("attempts")
    .insert({ quiz_id: a.quiz_id, assignment_id: a.id, student_id: me.id })
    .select("id, started_at").single();
  return { attemptId: created!.id, startedAt: created!.started_at, quizId: a.quiz_id } as const;
}

// ───────────────────────── CQ exams: photos of the answer script

const UPLOAD_GRACE_MS = 20 * 60_000; // time to photograph and upload after the clock stops

async function ownOpenAttempt(attemptId: string) {
  const me = await requireStudent();
  const admin = createAdminClient();
  const { data: attempt } = await admin.from("attempts")
    .select("id, quiz_id, student_id, started_at, submitted_at, quizzes(time_limit_sec)").eq("id", attemptId).single();
  if (!attempt || attempt.student_id !== me.id || attempt.submitted_at) throw new Error("not allowed");
  const quiz = Array.isArray(attempt.quizzes) ? attempt.quizzes[0] : attempt.quizzes;
  const limit = quiz?.time_limit_sec ? quiz.time_limit_sec * 1000 : null;
  const elapsed = Date.now() - new Date(attempt.started_at).getTime();
  return { admin, attempt, me, limit, elapsed };
}

/** One page of the answer script (already shrunk in the browser). */
export async function uploadScriptPage(attemptId: string, data: string) {
  const { admin, attempt, limit, elapsed } = await ownOpenAttempt(attemptId);
  if (limit !== null && elapsed > limit + UPLOAD_GRACE_MS) return { error: "late" } as const;
  const { count } = await admin.from("attempt_pages").select("id", { count: "exact", head: true }).eq("attempt_id", attempt.id);
  if ((count ?? 0) >= 40) return { error: "many" } as const;
  const path = `${attempt.id}/${randomUUID()}.jpg`;
  try { await uploadImage("answer-scripts", path, data, "image/jpeg"); } catch { return { error: "upload" } as const; }
  const { data: last } = await admin.from("attempt_pages").select("position").eq("attempt_id", attempt.id)
    .order("position", { ascending: false }).limit(1);
  const { data: row } = await admin.from("attempt_pages")
    .insert({ attempt_id: attempt.id, path, position: (last?.[0]?.position ?? -1) + 1 }).select("id").single();
  const urls = await signedUrls("answer-scripts", [path]);
  return { id: row!.id as string, url: urls.get(path) ?? "" } as const;
}

export async function deleteScriptPage(attemptId: string, pageId: string) {
  const { admin, attempt } = await ownOpenAttempt(attemptId);
  const { data: page } = await admin.from("attempt_pages").select("id, path").eq("id", pageId).eq("attempt_id", attempt.id).single();
  if (!page) return;
  await admin.from("attempt_pages").delete().eq("id", page.id);
  await removeFiles("answer-scripts", [page.path]);
}

/** Submit an exam with CQ (and maybe MCQ). MCQs are marked now; CQ waits for the mentor. */
export async function submitExam(attemptId: string, mcq: { questionId: string; chosen: string | null; timeMs: number }[]) {
  const { admin, attempt, limit, elapsed } = await ownOpenAttempt(attemptId);
  const lateMcq = limit !== null && elapsed > limit + GRACE_MS;
  const keyed = await getKeyedQuestions(attempt.quiz_id);
  const given = new Map(mcq.map((a) => [a.questionId, a]));
  let score = 0, max = 0, hasCq = false;
  const rows = [...keyed.values()].map((q) => {
    if (q.format === "cq") {
      hasCq = true; max += q.marks;
      return { attempt_id: attempt.id, question_id: q.id, chosen: null, is_correct: null, time_ms: null, marks_awarded: null };
    }
    max += 1;
    const a = given.get(q.id);
    const chosen = lateMcq ? null : a?.chosen ?? null;
    const ok = chosen !== null && q.correct.includes(chosen);
    if (ok) score++;
    return {
      attempt_id: attempt.id, question_id: q.id, chosen: chosen === null ? null : [chosen], is_correct: ok,
      time_ms: Math.max(0, Math.min(a?.timeMs ?? 0, 3_600_000)), marks_awarded: ok ? 1 : 0,
    };
  });
  await admin.from("answers").upsert(rows);
  await admin.from("attempts").update({
    submitted_at: new Date().toISOString(), score, max_score: max, needs_grading: hasCq,
  }).eq("id", attempt.id);
  revalidatePath("/teacher/grade");
  redirect(`/student/attempt/${attempt.id}`);
}
