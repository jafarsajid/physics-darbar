"use server";

import { requireStudent } from "@/lib/auth";
import { createAdminClient } from "@/lib/supabase/admin";
import { BOX_DAYS, TARGET_MS, buildFor, mockQuestions, pickNext, type PracticeQ } from "@/lib/practice";
import { getSyllabus } from "@/lib/syllabus";
import { newSeed } from "@/lib/qgen/build";
import { renderMath } from "@/components/MathText";

export type ShownQ = { itemId: string; seed: number; level: number; topicId: string | null; stemHtml: string; optionsHtml: string[] };
export type Reveal = { correct: number; isCorrect: boolean; whyHtml: (string | null)[]; solutionHtml: string; conceptHtml: string | null;
  visual: { widget: string; params: Record<string, unknown>; captionHtml: string } | null };

const md = (s: string) => renderMath(s).replace(/\*\*(.+?)\*\*/g, "<b>$1</b>");
const show = (q: PracticeQ): ShownQ => ({
  itemId: q.itemId, seed: q.seed, level: q.level, topicId: q.topicId,
  stemHtml: md(q.stem), optionsHtml: q.options.map(md),
});

/** Next question for a topic, or the next due card from the mistake notebook. */
export async function nextQuestion(mode: { topicId: string } | { review: true }): Promise<ShownQ | null> {
  const me = await requireStudent();
  if ("topicId" in mode) {
    const q = await pickNext(me.id, mode.topicId);
    return q && show(q);
  }
  const admin = createAdminClient();
  const { data: cards } = await admin.from("mistake_cards").select("item_id, last_seed")
    .eq("student_id", me.id).eq("retired", false).lte("due_at", new Date().toISOString())
    .order("due_at").limit(5);
  for (const c of cards ?? []) {
    // a static bank question repeats as is; an engine item comes back with new numbers
    let seed = newSeed();
    if (c.item_id.startsWith("q:")) seed = 0;
    const q = await buildFor(c.item_id, seed);
    if (q && q.correct >= 0) return show(q);
    await admin.from("mistake_cards").update({ retired: true }).eq("student_id", me.id).eq("item_id", c.item_id);
  }
  return null;
}

export async function answerQuestion(a: {
  itemId: string; seed: number; chosen: number | null; timeMs: number;
  confidence: "sure" | "unsure" | "guess" | null; review: boolean; mock?: boolean;
}): Promise<Reveal> {
  const me = await requireStudent();
  const q = await buildFor(a.itemId, a.seed);
  if (!q) throw new Error("question not found");
  const isCorrect = a.chosen === q.correct;
  const timeMs = Math.max(0, Math.min(a.timeMs, 30 * 60_000));
  const admin = createAdminClient();
  await admin.from("practice_attempts").insert({
    student_id: me.id, topic_id: q.topicId, item_id: a.itemId, seed: a.seed, level: q.level,
    chosen: a.chosen, is_correct: isCorrect, time_ms: timeMs, confidence: a.confidence, from_review: a.review, ...(a.mock ? { is_mock: true } : {}),
  });

  // mistake notebook: wrong, a lucky guess, or very slow → into box 1; correct review → next box
  const { data: card } = await admin.from("mistake_cards").select("box, retired")
    .eq("student_id", me.id).eq("item_id", a.itemId).maybeSingle();
  const shaky = !isCorrect || a.confidence === "guess" || timeMs > 2 * TARGET_MS;
  let box: number | null = null;
  if (shaky) box = 1;
  else if (card && !card.retired && a.review) box = card.box + 1;
  if (box !== null) {
    const retired = box >= BOX_DAYS.length;
    await admin.from("mistake_cards").upsert({
      student_id: me.id, item_id: a.itemId, topic_id: q.topicId, box: Math.min(box, BOX_DAYS.length - 1),
      due_at: new Date(Date.now() + (BOX_DAYS[Math.min(box, BOX_DAYS.length - 1)] ?? 1) * 86_400_000).toISOString(),
      retired, last_seed: a.seed, updated_at: new Date().toISOString(),
    });
  }

  return {
    correct: q.correct, isCorrect,
    whyHtml: q.why.map((w) => (w ? md(w) : null)),
    solutionHtml: md(q.solution.join("\n")),
    conceptHtml: q.concept.length ? md(q.concept.join(" ")) : null,
    visual: q.visual ? { widget: q.visual.widget, params: q.visual.params, captionHtml: q.visual.caption ? md(q.visual.caption) : "" } : null,
  };
}

/** Mock exam for one subject: questions spread by exam weight (no answers sent until the end). */
export async function startMock(subjectId: string, n = 48): Promise<ShownQ[]> {
  await requireStudent();
  const subject = (await getSyllabus()).find((x) => x.id === subjectId);
  if (!subject) return [];
  const ids = subject.chapters.flatMap((c) => c.topics.map((t) => t.id));
  return (await mockQuestions(ids, Math.max(5, Math.min(100, n)))).map(show);
}

export type MockAnswer = { itemId: string; seed: number; chosen: number | null; timeMs: number; confidence: "sure" | "unsure" | "guess" | null };

/** Marks a finished mock: every answer is recorded like practice (mistakes go to the notebook). */
export async function finishMock(answers: MockAnswer[]) {
  const out: Reveal[] = [];
  for (const a of answers.slice(0, 100)) out.push(await answerQuestion({ ...a, review: false, mock: true }));
  return out;
}
