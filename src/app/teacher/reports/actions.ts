"use server";

import { revalidatePath } from "next/cache";
import { z } from "zod";
import { requireTeacher } from "@/lib/auth";
import { createClient } from "@/lib/supabase/server";
import { resolveStudents, sendPush } from "@/lib/push";

function shuffle<T>(a: T[]) {
  const b = [...a];
  for (let i = b.length - 1; i > 0; i--) { const j = Math.floor(Math.random() * (i + 1)); [b[i], b[j]] = [b[j], b[i]]; }
  return b;
}

const In = z.object({
  topicId: z.string().uuid(),
  target: z.object({ kind: z.enum(["student", "batch", "program"]), id: z.string().uuid() }),
  n: z.number().int().min(1).max(200),
});

/**
 * "Give practice" from a weak topic: a practice set of N approved questions from
 * that topic (topped up from the same chapter), assigned at once, phones notified.
 */
export async function giveTopicPractice(raw: z.input<typeof In>) {
  await requireTeacher();
  const p = In.safeParse(raw);
  if (!p.success) return { ok: false as const, error: "INVALID" };
  const { topicId, target, n } = p.data;
  const supabase = await createClient();

  const { data: topic } = await supabase.from("topics").select("id, name_bn, name_en, chapter_id").eq("id", topicId).single();
  if (!topic) return { ok: false as const, error: "INVALID" };

  // Question language follows the target's version
  let lang: "bn" | "en" = "bn";
  if (target.kind === "student") {
    const { data } = await supabase.from("profiles").select("medium").eq("id", target.id).single();
    lang = (data?.medium as "bn" | "en") ?? "bn";
  } else if (target.kind === "batch") {
    const { data } = await supabase.from("batches").select("medium").eq("id", target.id).single();
    lang = (data?.medium as "bn" | "en") ?? "bn";
  } else {
    const { data } = await supabase.from("programs").select("medium").eq("id", target.id).single();
    lang = (data?.medium as "bn" | "en") ?? "bn";
  }

  const base = supabase.from("questions").select("id, topic_id").eq("chapter_id", topic.chapter_id)
    .eq("lang", lang).eq("format", "mcq").eq("review_status", "approved");
  const { data: pool } = await base;
  const onTopic = shuffle((pool ?? []).filter((q) => q.topic_id === topicId).map((q) => q.id));
  const rest = shuffle((pool ?? []).filter((q) => q.topic_id !== topicId).map((q) => q.id));
  const picked = [...onTopic, ...rest].slice(0, n);
  if (picked.length === 0) return { ok: false as const, error: "NO_QUESTIONS" };

  const name = lang === "bn" ? topic.name_bn : topic.name_en || topic.name_bn;
  const title = lang === "bn" ? `${name} · প্র্যাকটিস` : `${name} · Practice`;
  const { data: quiz, error } = await supabase.from("quizzes").insert({
    title, kind: "practice", show_review: true,
    recipe: { chapters: [topic.chapter_id], lang, standard: "board", from_topic: topicId, program_id: target.kind === "program" ? target.id : null },
  }).select("id").single();
  if (error || !quiz) return { ok: false as const, error: error?.message ?? "error" };
  await supabase.from("quiz_questions").insert(picked.map((question_id, position) => ({ quiz_id: quiz.id, question_id, position })));

  const targetCols = target.kind === "student" ? { target_student_id: target.id, target_batch_id: null }
    : target.kind === "batch" ? { target_batch_id: target.id, target_student_id: null } : null;
  const students = await resolveStudents({
    studentId: target.kind === "student" ? target.id : null, batchId: target.kind === "batch" ? target.id : null,
    programId: target.kind === "program" ? target.id : null,
  });
  // A whole program has no single assignment target: assign to each student
  const rows = targetCols ? [targetCols] : students.map((id) => ({ target_student_id: id, target_batch_id: null }));
  await supabase.from("assignments").insert(rows.map((r) => ({
    kind: "quiz", quiz_id: quiz.id, title, opens_at: new Date().toISOString(), due_at: null, max_attempts: 10, ...r,
  })));
  await sendPush(students, {
    bn: { title: "🏋 নতুন প্র্যাকটিস", body: title }, en: { title: "🏋 New practice", body: title },
    url: "/student/tasks", tag: `quiz-${quiz.id}`,
  });

  revalidatePath("/teacher/reports", "layout");
  revalidatePath("/teacher/quizzes");
  return { ok: true as const, quizId: quiz.id, questions: picked.length, onTopic: Math.min(onTopic.length, n), people: students.length };
}
