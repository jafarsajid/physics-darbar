"use server";

import { revalidatePath } from "next/cache";
import { z } from "zod";
import { requireTeacher } from "@/lib/auth";
import { createClient } from "@/lib/supabase/server";
import { gemini, geminiConfigured, type GeminiPart } from "@/lib/ai/gemini";
import { checkAnswer, type CheckResult } from "@/lib/ai/check";
import { addFromEngine, addRandom } from "./actions";

export type AiDraft = {
  body: string;
  options: string[];          // 4 texts, order a b c d
  correct: "a" | "b" | "c" | "d";
  explanation: string;
  standard: "board" | "admission" | "csca";
  chapter_id: string;
  topic_id: string | null;     // AI picks the topic, so reports can find weak topics
  difficulty: number;
  check: CheckResult;          // code re-check of the arithmetic
  flags: string[];             // automatic warnings
  source: string;              // only when visible in an attached image, e.g. "ঢাকা বোর্ড ২০২৩"
};

const STANDARD_TEXT = {
  board: { bn: "HSC বোর্ড পরীক্ষার মান", en: "HSC board exam level" },
  admission: { bn: "ইঞ্জিনিয়ারিং/ভার্সিটি ভর্তি পরীক্ষার মান (বোর্ডের চেয়ে কঠিন, বহু ধাপের হিসাব)", en: "engineering/university admission level (harder than board, multi-step)" },
  csca: { bn: "CSCA (China Scholarship Council Assessment) মান", en: "CSCA (China Scholarship Council Assessment) level" },
} as const;

const Out = z.object({
  questions: z.array(z.object({
    body: z.string().min(1),
    options: z.array(z.string()).min(4),
    correct: z.string(),
    explanation: z.string().optional().default(""),
    standard: z.string().optional(),
    chapter: z.coerce.number().optional(),
    topic: z.union([z.string(), z.number()]).nullable().optional(),
    difficulty: z.coerce.number().optional(),
    calc: z.string().nullable().optional(),
    source: z.string().nullable().optional(),
  }).passthrough()).max(120),
});

type Recipe = { chapters?: string[]; lang?: "bn" | "en"; standard?: string; subject_id?: string };

/**
 * The mentor writes what he wants in plain words ("৪০টা MCQ, ২০টা বোর্ডের মতো…");
 * the quiz's program, subject, chapters, topics and language are added as context.
 * Nothing is saved yet: the mentor ticks what to keep.
 */
export async function generateForQuiz(quizId: string, instruction: string, files: { name: string; type: string; data: string }[] = []):
  Promise<{ ok: true; drafts: AiDraft[]; model: string; bank?: { added: number; wanted: number } } | { ok: false; error: string }> {
  await requireTeacher();
  // "ব্যাংক থেকে ২০টা MCQ, ভেক্টরের ডট গুণন" → straight from the bank / engine, no AI call
  const plan = files.length ? null : await bankPlan(quizId, instruction);
  if (plan?.explicit) return runBankPlan(quizId, plan);
  if (!geminiConfigured()) return plan ? runBankPlan(quizId, plan) : { ok: false, error: "AI_NOT_CONFIGURED" };
  // Only screenshots and no words → take the questions out of them
  const text = instruction.trim() || (files.length ? "Extract the questions from the attached images." : "");
  if (!text) return { ok: false, error: "EMPTY" };
  const total = files.reduce((n, f) => n + f.data.length, 0);
  if (files.length > 8 || total > 4_300_000 || files.some((f) => !/^(image\/(png|jpeg|webp)|application\/pdf)$/.test(f.type))) {
    return { ok: false, error: "FILE" };
  }

  const supabase = await createClient();
  const { data: quiz } = await supabase.from("quizzes").select("title, kind, recipe").eq("id", quizId).single();
  if (!quiz) return { ok: false, error: "QUIZ" };
  const r = (quiz.recipe ?? {}) as Recipe;
  const lang = r.lang ?? "bn";
  const std = (r.standard ?? "board") as keyof typeof STANDARD_TEXT;
  const chapterIds = r.chapters ?? [];

  const [{ data: chapters }, { data: examples }, { data: subject }] = await Promise.all([
    supabase.from("chapters").select("id, number, name_bn, name_en, topics(id, position, name_bn, name_en)").in("id", chapterIds),
    // Style examples from the mentor's own approved bank (no student data involved)
    supabase.from("questions").select("body, options, standard").in("chapter_id", chapterIds).eq("lang", lang)
      .eq("review_status", "approved").eq("ai_generated", false).limit(8),
    r.subject_id ? supabase.from("subjects").select("name_bn, name_en").eq("id", r.subject_id).single() : Promise.resolve({ data: null }),
  ]);
  const ch = (chapters ?? []).sort((a, b) => a.number - b.number);
  const name = (x: { name_bn: string; name_en: string } | null) => (x ? (lang === "bn" ? x.name_bn : x.name_en) || x.name_en : "");

  const context = [
    `Subject: ${name(subject)}`,
    `Chapters (use the index number in "chapter"):`,
    ...ch.map((c, i) => `  ${i + 1}. ${name(c)} — topics: ${(c.topics ?? []).sort((a, b) => a.position - b.position).map((tp, j) => `${i + 1}.${j + 1} ${name(tp)}`).join("; ")}`),
    `Default level: ${STANDARD_TEXT[std][lang]}`,
    `Quiz kind: ${quiz.kind}`,
    examples?.length ? `Examples of the mentor's own style:\n${examples.map((e, i) => `${i + 1}) ${e.body}`).join("\n")}` : "",
  ].filter(Boolean).join("\n");

  const system = [
    `You write multiple-choice physics/maths questions for a Bangladeshi mentor's students (HSC board, engineering/university admission, CSCA).`,
    `Write every question, option and explanation in ${lang === "bn" ? "Bangla (standard textbook Bangla as used in NCTB HSC books; keep SI units and symbols in Latin)" : "English"}.`,
    `Follow the mentor's instruction exactly: number of questions, mix of levels, style, examples. If he gives no number, write 10.`,
    `Math goes inside $...$ (KaTeX), e.g. $v = u + at$, $30^\\circ$, $9.8\\,\\text{m s}^{-2}$.`,
    `Exactly 4 options, one correct. Distractors must be plausible (typical mistakes: wrong formula, missing factor 2, degree/radian, unit slip).`,
    `Never claim a question is from a real board or university exam paper, never write a board name or year. These are original "board-style" questions.`,
    `For a numerical answer, give "calc": a plain arithmetic expression that evaluates to the correct option's number, using + - * / ^ ( ) sqrt sin cos tan (degrees) pi, numbers only, no units, no variables. Otherwise "calc": null.`,
    `Attached images/PDFs may be screenshots of questions, a type list or notes. If the mentor asks to take/copy/extract the questions from them, transcribe each question and its options faithfully (fix only obvious scan errors, keep the original numbers), work out the correct answer yourself and write the explanation. If he asks for questions "like these", write new ones of the same type with different numbers and contexts.`,
    `"source": only for a transcribed question whose exam/board/year is printed in the image (e.g. "ঢাকা বোর্ড ২০২৩", "BUET 2022"); otherwise null. Never guess a source.`,
    `"standard" is one of "board", "admission", "csca". "difficulty" is 1–5. "topic" is the topic number from the context it tests most, like "1.2".`,
    `Return only JSON: {"questions":[{"body":"","options":["","","",""],"correct":"a|b|c|d","explanation":"","standard":"","chapter":1,"topic":"1.2","difficulty":3,"calc":null,"source":null}]}`,
  ].join("\n");

  const parts: GeminiPart[] = [
    { text: `CONTEXT\n${context}\n\nMENTOR'S INSTRUCTION\n${text}` },
    ...files.map((f) => ({ inlineData: { mimeType: f.type, data: f.data } })),
  ];

  const res = await gemini({ system, parts });
  if (!res.ok) {
    if (plan) return runBankPlan(quizId, plan);          // AI busy or out of free quota → the bank still answers
    return { ok: false, error: res.code === 429 ? "QUOTA" : res.error === "timeout" ? "TIMEOUT" : res.error };
  }

  let parsed: z.infer<typeof Out>;
  try {
    const raw = res.text.replace(/^```(?:json)?\s*|\s*```$/g, "");
    parsed = Out.parse(JSON.parse(raw));
  } catch {
    return { ok: false, error: "BAD_JSON" };
  }

  const drafts: AiDraft[] = parsed.questions.map((q) => {
    const options = q.options.slice(0, 4).map((o) => String(o).trim());
    const key = (String(q.correct).trim().toLowerCase()[0] ?? "a") as AiDraft["correct"];
    const correct = (["a", "b", "c", "d"].includes(key) ? key : "a") as AiDraft["correct"];
    const flags: string[] = [];
    if (new Set(options.map((o) => o.toLowerCase())).size < 4) flags.push("DUP_OPTIONS");
    if (!["a", "b", "c", "d"].includes(key)) flags.push("BAD_KEY");
    const check = checkAnswer(q.calc ?? null, options["abcd".indexOf(correct)] ?? "");
    if (check === "mismatch") flags.push("CALC_MISMATCH");
    const tparts = String(q.topic ?? "").split(".").map((x) => Number(x));
    const idx = tparts.length === 2 && tparts[0] ? tparts[0] - 1 : Math.round(Number(q.chapter ?? 1)) - 1;
    const chTopics = [...(ch[idx]?.topics ?? [])].sort((a, b) => a.position - b.position);
    const topic_id = tparts.length === 2 ? chTopics[tparts[1] - 1]?.id ?? null : null;
    const standard = (["board", "admission", "csca"].includes(String(q.standard)) ? q.standard : std) as AiDraft["standard"];
    return {
      body: q.body.trim(), options, correct, explanation: (q.explanation ?? "").trim(), standard,
      chapter_id: ch[idx]?.id ?? ch[0]?.id ?? chapterIds[0], topic_id, difficulty: Math.min(5, Math.max(1, Math.round(Number(q.difficulty ?? 3)))),
      check, flags, source: (q.source ?? "").trim().slice(0, 80),
    };
  }).filter((d) => d.body && d.options.length === 4 && d.chapter_id);

  return { ok: true, drafts, model: res.model };
}

const Save = z.array(z.object({
  body: z.string().trim().min(1), options: z.array(z.string().trim().min(1)).length(4),
  correct: z.enum(["a", "b", "c", "d"]), explanation: z.string(), standard: z.enum(["board", "admission", "csca"]),
  chapter_id: z.string().uuid(), topic_id: z.string().uuid().nullable().optional(), difficulty: z.number().int().min(1).max(5), flags: z.array(z.string()),
  source: z.string().max(80).optional().default(""),
})).min(1).max(120);

/** Ticked drafts → question bank (approved: the mentor reviewed them) → appended to the quiz. */
export async function saveAiQuestions(quizId: string, drafts: z.input<typeof Save>, model: string) {
  await requireTeacher();
  const p = Save.safeParse(drafts);
  if (!p.success) return { ok: false as const, error: "INVALID" };
  const supabase = await createClient();
  const { data: quiz } = await supabase.from("quizzes").select("recipe").eq("id", quizId).single();
  const lang = ((quiz?.recipe ?? {}) as Recipe).lang ?? "bn";

  const { data: rows, error } = await supabase.from("questions").insert(p.data.map((d) => ({
    body: d.body, format: "mcq", lang, chapter_id: d.chapter_id, topic_id: d.topic_id ?? null, standard: d.standard, difficulty: d.difficulty,
    options: (["a", "b", "c", "d"] as const).map((key, i) => ({ key, text: d.options[i] })),
    ai_generated: true, ai_flags: d.flags.length ? d.flags : null, source_note: `AI · ${model}`,
    source_exam: d.source || null,
    review_status: "approved",
  }))).select("id");
  if (error || !rows) return { ok: false as const, error: error?.message ?? "error" };

  await supabase.from("question_keys").insert(rows.map((r, i) => ({
    question_id: r.id, correct: [p.data[i].correct], explanation: p.data[i].explanation || null,
  })));
  const { data: last } = await supabase.from("quiz_questions").select("position").eq("quiz_id", quizId)
    .order("position", { ascending: false }).limit(1);
  let pos = (last?.[0]?.position ?? -1) + 1;
  await supabase.from("quiz_questions").insert(rows.map((r) => ({ quiz_id: quizId, question_id: r.id, position: pos++ })));

  revalidatePath(`/teacher/quizzes/${quizId}`);
  revalidatePath("/teacher/questions");
  return { ok: true as const, added: rows.length };
}

type Part = { n: number; standard: string | null; topicIds: string[] | null };
type Plan = { explicit: boolean; engine: boolean; parts: Part[] };

const BN_D = "০১২৩৪৫৬৭৮৯";
const latin = (s: string) => s.replace(/[০-৯]/g, (c) => String(BN_D.indexOf(c)));
const STD_WORDS: [RegExp, string][] = [
  [/csca/i, "csca"], [/(ভর্তি|এডমিশন|admission|engineering|ইঞ্জিনিয়ারিং|varsity|ভার্সিটি|বুয়েট|buet)/i, "admission"], [/(বোর্ড|board)/i, "board"],
];

/**
 * Reads counts like "২০টা MCQ", "৭টা বোর্ড + ৩টা ভর্তি", topic names of the quiz's chapters, and
 * "ব্যাংক থেকে"/"bank" (explicit) or "নতুন সংখ্যা"/"engine" (fresh numbers). null = not a bank-style request.
 */
async function bankPlan(quizId: string, instruction: string): Promise<Plan | null> {
  const text = latin(instruction).trim();
  if (!text || text.length > 300) return null;
  const explicitBank = /(ব্যাংক|bank)/i.test(text);
  const engine = /(ইঞ্জিন|engine|নতুন সংখ্যা|fresh)/i.test(text);
  const supabase = await createClient();
  const { data: quiz } = await supabase.from("quizzes").select("recipe").eq("id", quizId).single();
  const chapterIds = ((quiz?.recipe ?? {}) as Recipe).chapters ?? [];
  if (!chapterIds.length) return null;
  const { data: topics } = await supabase.from("topics").select("id, name_bn, name_en").in("chapter_id", chapterIds);
  const low = text.toLowerCase();
  const segs = text.split(/\s*[+,।;]\s*|\s+(?:এবং|আর|and)\s+/i).filter(Boolean);
  const parts: Part[] = [];
  let carryTopics: string[] | null = null;
  for (const seg of segs) {
    const m = seg.match(/(\d{1,3})\s*(?:টা|টি|ta|ti|x)?/i);
    const segLow = seg.toLowerCase();
    const tIds = (topics ?? []).filter((tp) => [tp.name_bn, tp.name_en].some((nm) => nm && nm.trim().length >= 3 && segLow.includes(nm.trim().toLowerCase()))).map((tp) => tp.id);
    if (!m) { if (tIds.length) carryTopics = tIds; continue; }
    const std = STD_WORDS.find(([re]) => re.test(seg))?.[1] ?? null;
    parts.push({ n: Math.min(100, Number(m[1])), standard: std, topicIds: tIds.length ? tIds : null });
  }
  if (!parts.length || parts.some((p) => !p.n)) return null;
  // a topic named anywhere (e.g. at the end) applies to parts that named none
  const anyTopics = carryTopics ?? (topics ?? []).filter((tp) => [tp.name_bn, tp.name_en].some((nm) => nm && nm.trim().length >= 3 && low.includes(nm.trim().toLowerCase()))).map((tp) => tp.id);
  for (const p of parts) if (!p.topicIds && anyTopics.length) p.topicIds = anyTopics;
  return { explicit: explicitBank || engine, engine, parts };
}

async function runBankPlan(quizId: string, plan: Plan) {
  let added = 0, wanted = 0;
  for (const p of plan.parts) {
    wanted += p.n;
    let got = 0;
    if (!plan.engine) got = (await addRandom(quizId, p.n, p.standard, p.topicIds)).added;
    // not enough stored questions (or fresh numbers asked) → the question engine fills the rest
    if (got < p.n) got += (await addFromEngine(quizId, p.n - got, p.topicIds)).added;
    added += got;
  }
  return { ok: true as const, drafts: [] as AiDraft[], model: "bank", bank: { added, wanted } };
}
