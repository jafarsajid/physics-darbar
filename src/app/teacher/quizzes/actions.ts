"use server";

import { redirect } from "next/navigation";
import { revalidatePath } from "next/cache";
import { requireTeacher } from "@/lib/auth";
import { createClient } from "@/lib/supabase/server";
import { getT } from "@/lib/i18n/server";

export type QuizState = { error?: string } | undefined;

function shuffle<T>(a: T[]) {
  const b = [...a];
  for (let i = b.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [b[i], b[j]] = [b[j], b[i]];
  }
  return b;
}

/**
 * Builds a quiz from a recipe: chapter(s) + how many questions of each standard.
 * Example: 7 board + 3 admission from "Kinematics".
 */
export async function createQuizFromRecipe(_: QuizState, formData: FormData): Promise<QuizState> {
  await requireTeacher();
  const { t } = await getT();
  const title = String(formData.get("title") ?? "").trim();
  const kind = String(formData.get("kind") ?? "quiz");
  const minutes = Number(formData.get("minutes") ?? 0);
  const lang = String(formData.get("lang") ?? "bn");
  const chapterIds = formData.getAll("chapter_id").map(String).filter(Boolean);
  const counts = {
    board: Number(formData.get("n_board") ?? 0),
    admission: Number(formData.get("n_admission") ?? 0),
    csca: Number(formData.get("n_csca") ?? 0),
  };
  if (!title) return { error: t("qz.err.title") };
  if (chapterIds.length === 0) return { error: t("qz.err.chapter") };
  const total = counts.board + counts.admission + counts.csca;
  if (total < 1 || total > 200) return { error: t("qz.err.count") };

  const supabase = await createClient();
  const picked: string[] = [];
  const short: string[] = [];
  for (const [std, n] of Object.entries(counts)) {
    if (n <= 0) continue;
    const { data } = await supabase.from("questions").select("id")
      .in("chapter_id", chapterIds).eq("standard", std).eq("lang", lang)
      .eq("format", "mcq").eq("review_status", "approved");
    const pool = shuffle((data ?? []).map((r) => r.id));
    picked.push(...pool.slice(0, n));
    if (pool.length < n) short.push(`${std}: ${t("qz.asked")} ${n}, ${t("qz.have")} ${pool.length}`);
  }
  if (picked.length === 0) {
    return { error: `${t("qz.err.empty")} (${short.join(", ")})` };
  }

  const { data: quiz, error } = await supabase.from("quizzes").insert({
    title, kind, time_limit_sec: minutes > 0 ? Math.round(minutes * 60) : null,
    recipe: { chapters: chapterIds, lang, ...counts, shortfall: short },
  }).select("id").single();
  if (error || !quiz) return { error: error?.message ?? "error" };

  await supabase.from("quiz_questions").insert(
    shuffle(picked).map((question_id, position) => ({ quiz_id: quiz.id, question_id, position })),
  );
  revalidatePath("/teacher/quizzes");
  redirect(`/teacher/quizzes/${quiz.id}${short.length ? `?short=${encodeURIComponent(short.join(", "))}` : ""}`);
}

export async function removeQuizQuestion(quizId: string, questionId: string) {
  await requireTeacher();
  const supabase = await createClient();
  await supabase.from("quiz_questions").delete().eq("quiz_id", quizId).eq("question_id", questionId);
  revalidatePath(`/teacher/quizzes/${quizId}`);
}

export type AssignState = { error?: string; ok?: boolean } | undefined;

export async function assignQuiz(_: AssignState, formData: FormData): Promise<AssignState> {
  await requireTeacher();
  const { t } = await getT();
  const quizId = String(formData.get("quiz_id"));
  const target = String(formData.get("target") ?? "");        // "b:<id>" or "s:<id>"
  const [kind, targetId] = target.split(":");
  if (!targetId || (kind !== "b" && kind !== "s")) return { error: t("qz.err.target") };

  const supabase = await createClient();
  const { data: quiz } = await supabase.from("quizzes").select("title, kind").eq("id", quizId).single();
  if (!quiz) return { error: "quiz not found" };

  const opens = String(formData.get("opens_at") ?? "");
  const due = String(formData.get("due_at") ?? "");
  // Inputs are local Dhaka time (datetime-local, no zone) → store as +06:00
  const toTs = (v: string) => (v ? new Date(`${v}:00+06:00`).toISOString() : null);

  const { data: a, error } = await supabase.from("assignments").insert({
    kind: "quiz",
    quiz_id: quizId,
    title: quiz.title,
    instructions: String(formData.get("instructions") ?? "") || null,
    target_batch_id: kind === "b" ? targetId : null,
    target_student_id: kind === "s" ? targetId : null,
    opens_at: toTs(opens) ?? new Date().toISOString(),
    due_at: toTs(due),
    max_attempts: Math.max(1, Number(formData.get("max_attempts") ?? 1)),
  }).select("id, opens_at, due_at").single();
  if (error || !a) return { error: error?.message ?? "error" };

  // Show it on the calendar
  await supabase.from("events").insert({
    title: quiz.title,
    kind: quiz.kind === "exam" ? "exam" : "deadline",
    starts_at: a.due_at ?? a.opens_at,
    batch_id: kind === "b" ? targetId : null,
    student_id: kind === "s" ? targetId : null,
    assignment_id: a.id,
  });

  revalidatePath(`/teacher/quizzes/${quizId}`);
  return { ok: true };
}

export async function deleteAssignment(id: string, quizId: string) {
  await requireTeacher();
  const supabase = await createClient();
  await supabase.from("assignments").delete().eq("id", id);
  revalidatePath(`/teacher/quizzes/${quizId}`);
}
