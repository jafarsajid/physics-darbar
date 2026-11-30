"use server";

import { revalidatePath } from "next/cache";
import { z } from "zod";
import { requireTeacher } from "@/lib/auth";
import { createClient } from "@/lib/supabase/server";
import { sendPush } from "@/lib/push";
import { buildItem, newSeed, type Item } from "@/lib/qgen/build";
import { CONSTANTS } from "@/lib/qgen/constants";

/**
 * Quiz builder (UX_SPEC §3.9, revised 30 Nov):
 * setup (kind, subject, chapters, time) → empty quiz → add questions from the
 * bank, AI or by hand, as many as wanted → assign. No fixed counts or "recipes".
 */

const KINDS = ["practice", "quiz", "exam"] as const;
const STANDARDS = ["board", "admission", "csca"] as const;

function shuffle<T>(a: T[]) {
  const b = [...a];
  for (let i = b.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [b[i], b[j]] = [b[j], b[i]];
  }
  return b;
}

const touch = (quizId: string) => {
  revalidatePath(`/teacher/quizzes/${quizId}`);
  revalidatePath("/teacher/quizzes");
};

// ───────────────────────── quiz

const Setup = z.object({
  kind: z.enum(KINDS),
  title: z.string().trim().min(1).max(200),
  minutes: z.number().min(0).max(1000).nullable(),
  chapters: z.array(z.string().uuid()).min(1),
  subject_id: z.string().uuid(),
  program_id: z.string().uuid().nullable(),
  exam_code: z.string().min(1),
  lang: z.enum(["bn", "en"]),
  standard: z.enum(STANDARDS),
});

export async function createQuizDraft(raw: z.input<typeof Setup>): Promise<{ id: string } | { error: string }> {
  await requireTeacher();
  const p = Setup.safeParse(raw);
  if (!p.success) return { error: "invalid" };
  const v = p.data;
  const supabase = await createClient();
  const { data, error } = await supabase.from("quizzes").insert({
    title: v.title, kind: v.kind,
    time_limit_sec: v.kind !== "practice" && v.minutes ? Math.round(v.minutes * 60) : null,
    show_review: true,
    recipe: { chapters: v.chapters, subject_id: v.subject_id, program_id: v.program_id, exam_code: v.exam_code, lang: v.lang, standard: v.standard },
  }).select("id").single();
  if (error || !data) return { error: error?.message ?? "error" };
  revalidatePath("/teacher/quizzes");
  return { id: data.id };
}

export async function updateQuiz(quizId: string, raw: { title: string; kind: string; minutes: number | null }) {
  await requireTeacher();
  const p = z.object({ title: z.string().trim().min(1).max(200), kind: z.enum(KINDS), minutes: z.number().min(0).max(1000).nullable() }).safeParse(raw);
  if (!p.success) return { error: "invalid" };
  const supabase = await createClient();
  await supabase.from("quizzes").update({
    title: p.data.title, kind: p.data.kind,
    time_limit_sec: p.data.kind !== "practice" && p.data.minutes ? Math.round(p.data.minutes * 60) : null,
  }).eq("id", quizId);
  touch(quizId);
  return { ok: true };
}

export async function deleteQuiz(quizId: string) {
  await requireTeacher();
  const supabase = await createClient();
  await supabase.from("quizzes").delete().eq("id", quizId);
  revalidatePath("/teacher/quizzes");
}

// ───────────────────────── questions in a quiz

async function nextPosition(supabase: Awaited<ReturnType<typeof createClient>>, quizId: string) {
  const { data } = await supabase.from("quiz_questions").select("position").eq("quiz_id", quizId)
    .order("position", { ascending: false }).limit(1);
  return (data?.[0]?.position ?? -1) + 1;
}

/** Add bank questions. Drafts are approved on the way in only when `approve` is set (the mentor said so). */
export async function addQuestions(quizId: string, ids: string[], approve = false) {
  await requireTeacher();
  if (ids.length === 0) return { added: 0 };
  const supabase = await createClient();
  if (approve) await supabase.from("questions").update({ review_status: "approved" }).in("id", ids);
  const { data: existing } = await supabase.from("quiz_questions").select("question_id").eq("quiz_id", quizId);
  const have = new Set((existing ?? []).map((r) => r.question_id));
  const fresh = ids.filter((id) => !have.has(id));
  let pos = await nextPosition(supabase, quizId);
  if (fresh.length) {
    await supabase.from("quiz_questions").insert(fresh.map((question_id) => ({ quiz_id: quizId, question_id, position: pos++ })));
  }
  touch(quizId);
  if (approve) revalidatePath("/teacher/questions");
  return { added: fresh.length };
}

/** "Add N at random" from approved questions of the quiz's chapters that aren't in it yet. Any N. */
export async function addRandom(quizId: string, n: number, standard: string | null, topicIds: string[] | null = null) {
  await requireTeacher();
  const count = Math.max(0, Math.floor(n));
  if (!count) return { added: 0, available: 0 };
  const supabase = await createClient();
  const { data: quiz } = await supabase.from("quizzes").select("recipe").eq("id", quizId).single();
  const r = (quiz?.recipe ?? {}) as { chapters?: string[]; lang?: string };
  if (!r.chapters?.length) return { added: 0, available: 0 };
  let query = supabase.from("questions").select("id").in("chapter_id", r.chapters)
    .eq("lang", r.lang ?? "bn").eq("format", "mcq").eq("review_status", "approved");
  if (standard && (STANDARDS as readonly string[]).includes(standard)) query = query.eq("standard", standard);
  if (topicIds?.length) query = query.in("topic_id", topicIds);
  const [{ data: pool }, { data: existing }] = await Promise.all([
    query, supabase.from("quiz_questions").select("question_id").eq("quiz_id", quizId),
  ]);
  const have = new Set((existing ?? []).map((x) => x.question_id));
  const candidates = shuffle((pool ?? []).map((x) => x.id).filter((id) => !have.has(id)));
  const picked = candidates.slice(0, count);
  let pos = await nextPosition(supabase, quizId);
  if (picked.length) {
    await supabase.from("quiz_questions").insert(picked.map((question_id) => ({ quiz_id: quizId, question_id, position: pos++ })));
  }
  touch(quizId);
  return { added: picked.length, available: candidates.length };
}

export async function removeQuizQuestion(quizId: string, questionId: string) {
  await requireTeacher();
  const supabase = await createClient();
  await supabase.from("quiz_questions").delete().eq("quiz_id", quizId).eq("question_id", questionId);
  touch(quizId);
}

/** Save the whole order at once (after moving a question up or down). */
export async function reorderQuiz(quizId: string, orderedIds: string[]) {
  await requireTeacher();
  const supabase = await createClient();
  await Promise.all(orderedIds.map((question_id, position) =>
    supabase.from("quiz_questions").update({ position }).eq("quiz_id", quizId).eq("question_id", question_id)));
  touch(quizId);
}

const NewMcq = z.object({
  chapter_id: z.string().uuid(),
  body: z.string().trim().min(1),
  options: z.array(z.string().trim().min(1)).length(4),
  correct: z.enum(["a", "b", "c", "d"]),
  explanation: z.string().trim().nullable(),
  standard: z.enum(STANDARDS),
  lang: z.enum(["bn", "en"]),
});

/** Write an MCQ by hand inside the quiz: it is saved to the bank and added to this quiz. */
export async function writeQuestion(quizId: string, raw: z.input<typeof NewMcq>) {
  await requireTeacher();
  const p = NewMcq.safeParse(raw);
  if (!p.success) return { error: "invalid" };
  const v = p.data;
  const supabase = await createClient();
  const { data, error } = await supabase.from("questions").insert({
    chapter_id: v.chapter_id, body: v.body, format: "mcq", lang: v.lang, standard: v.standard,
    options: (["a", "b", "c", "d"] as const).map((key, i) => ({ key, text: v.options[i] })),
    review_status: "approved",
  }).select("id").single();
  if (error || !data) return { error: error?.message ?? "error" };
  await supabase.from("question_keys").insert({ question_id: data.id, correct: [v.correct], explanation: v.explanation || null });
  const pos = await nextPosition(supabase, quizId);
  await supabase.from("quiz_questions").insert({ quiz_id: quizId, question_id: data.id, position: pos });
  touch(quizId);
  revalidatePath("/teacher/questions");
  return { id: data.id };
}

// ───────────────────────── assign

const Assign = z.object({
  batchIds: z.array(z.string().uuid()),
  studentIds: z.array(z.string().uuid()),
  opensAt: z.string().nullable(),   // "YYYY-MM-DDTHH:mm" Dhaka time, null = now
  dueAt: z.string().nullable(),
  attempts: z.number().int().min(1).max(1000),
  instructions: z.string().trim().nullable(),
});

export async function assignQuizTo(quizId: string, raw: z.input<typeof Assign>) {
  await requireTeacher();
  const p = Assign.safeParse(raw);
  if (!p.success) return { error: "invalid" };
  const v = p.data;
  if (v.batchIds.length + v.studentIds.length === 0) return { error: "target" };

  const supabase = await createClient();
  const { data: quiz } = await supabase.from("quizzes").select("title, kind").eq("id", quizId).single();
  if (!quiz) return { error: "quiz" };
  const toTs = (s: string | null) => (s ? new Date(`${s}:00+06:00`).toISOString() : null);
  const opens = toTs(v.opensAt) ?? new Date().toISOString();
  const due = toTs(v.dueAt);

  const targets = [
    ...v.batchIds.map((id) => ({ target_batch_id: id, target_student_id: null })),
    ...v.studentIds.map((id) => ({ target_batch_id: null, target_student_id: id })),
  ];
  const { data: rows, error } = await supabase.from("assignments").insert(targets.map((tg) => ({
    kind: "quiz", quiz_id: quizId, title: quiz.title, instructions: v.instructions || null,
    opens_at: opens, due_at: due, max_attempts: v.attempts, ...tg,
  }))).select("id, target_batch_id, target_student_id");
  if (error || !rows) return { error: error?.message ?? "error" };

  // Calendar entries
  await supabase.from("events").insert(rows.map((a) => ({
    title: quiz.title, kind: quiz.kind === "exam" ? "exam" : "deadline", starts_at: due ?? opens,
    batch_id: a.target_batch_id, student_id: a.target_student_id, assignment_id: a.id,
  })));

  // Who it reaches
  let reached = [...v.studentIds];
  if (v.batchIds.length) {
    const { data: m } = await supabase.from("batch_members").select("student_id").in("batch_id", v.batchIds);
    reached = [...new Set([...(m ?? []).map((x) => x.student_id as string), ...v.studentIds])];
  }
  const people = reached.length;

  // Phone notification (only if it opens now; later ones would need a scheduler)
  if (!v.opensAt) {
    const kindBn = quiz.kind === "exam" ? "এক্সাম" : quiz.kind === "practice" ? "প্র্যাকটিস" : "কুইজ";
    const kindEn = quiz.kind === "exam" ? "exam" : quiz.kind === "practice" ? "practice" : "quiz";
    await sendPush(reached, {
      bn: { title: `📝 নতুন ${kindBn}`, body: quiz.title }, en: { title: `📝 New ${kindEn}`, body: quiz.title },
      url: "/student/tasks", tag: `quiz-${quizId}`,
    });
  }
  touch(quizId);
  return { ok: true, people };
}

export async function deleteAssignment(id: string, quizId: string) {
  await requireTeacher();
  const supabase = await createClient();
  await supabase.from("assignments").delete().eq("id", id);
  touch(quizId);
}

/**
 * Fresh questions from the question engine: each one is built with new numbers, saved to the bank
 * (tagged "engine:<item>") and added to this quiz. Spread evenly over the chosen topics.
 */
export async function addFromEngine(quizId: string, n: number, topicIds: string[] | null) {
  await requireTeacher();
  const count = Math.max(0, Math.min(100, Math.floor(n)));
  if (!count) return { added: 0, available: 0 };
  const supabase = await createClient();
  const { data: quiz } = await supabase.from("quizzes").select("recipe").eq("id", quizId).single();
  const r = (quiz?.recipe ?? {}) as { chapters?: string[]; lang?: string };
  if (!r.chapters?.length) return { added: 0, available: 0 };
  let tq = supabase.from("topics").select("id, chapter_id").in("chapter_id", r.chapters);
  if (topicIds?.length) tq = tq.in("id", topicIds);
  const { data: tps } = await tq;
  const chapterOf = new Map((tps ?? []).map((t) => [t.id as string, t.chapter_id as string]));
  if (!chapterOf.size) return { added: 0, available: 0 };
  const { data: items } = await supabase.from("qgen_items").select("id, topic_id, level, standard, data")
    .in("topic_id", [...chapterOf.keys()]).eq("active", true).eq("lang", r.lang ?? "bn");
  const pool = shuffle(items ?? []);
  if (!pool.length) return { added: 0, available: 0 };
  // round-robin over topics so one big topic does not take every slot
  const byTopic = new Map<string, typeof pool>();
  for (const it of pool) byTopic.set(it.topic_id, [...(byTopic.get(it.topic_id) ?? []), it]);
  const order: typeof pool = [];
  for (let k = 0; order.length < count * 2 && k < 500; k++) for (const list of byTopic.values()) if (list.length) order.push(list[k % list.length]);
  let pos = await nextPosition(supabase, quizId);
  let added = 0;
  for (const it of order) {
    if (added >= count) break;
    const b = buildItem(it.data as Item, newSeed(), CONSTANTS);
    if (!b) continue;
    const keys = "abcd";
    const why = b.why.map((w, i) => (w && i !== b.correct ? `- **${keys[i].toUpperCase()}:** ${w}` : null)).filter(Boolean);
    const explanation = [b.solution.join("\n"), why.length ? why.join("\n") : "", b.concept.join(" ")].filter(Boolean).join("\n\n");
    const { data: q } = await supabase.from("questions").insert({
      body: b.stem, format: "mcq", lang: r.lang ?? "bn", chapter_id: chapterOf.get(it.topic_id), topic_id: it.topic_id,
      standard: it.standard, difficulty: Math.min(5, (it.level ?? 1) + 1), options: b.options.map((t, i) => ({ key: keys[i], text: t })),
      source_note: `engine:${it.id}`, review_status: "approved",
    }).select("id").single();
    if (!q) continue;
    await supabase.from("question_keys").insert({ question_id: q.id, correct: [keys[b.correct]], explanation });
    await supabase.from("quiz_questions").insert({ quiz_id: quizId, question_id: q.id, position: pos++ });
    added++;
  }
  touch(quizId);
  return { added, available: pool.length };
}
