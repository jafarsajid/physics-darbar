"use server";

import { z } from "zod";
import { requireTeacher } from "@/lib/auth";
import { createClient } from "@/lib/supabase/server";
import { gemini, geminiConfigured, type GeminiPart } from "@/lib/ai/gemini";
import { checkAnswer, type CheckResult } from "@/lib/ai/check";

/**
 * AI for CQ (সৃজনশীল): same box as MCQ — the mentor writes what he wants
 * ("২টা সিকিউ, ৭টা করে প্রশ্ন", "ছবির সিকিউগুলো তুলে নাও", "এই ধাঁচে নতুন")
 * and may paste screenshots. Nothing is saved until he ticks and adds.
 */

export type CqAiDraft = {
  stem: string;
  parts: { body: string; marks: number; answer: string; check: CheckResult }[];
  standard: "board" | "admission" | "csca";
  chapter_id: string;
  topic_id: string | null;
  source: string;
  figure: boolean;              // the stem needs a picture the AI can't draw
  flags: string[];
};

const STANDARD_TEXT = {
  board: "HSC board creative question (সৃজনশীল প্রশ্ন) level",
  admission: "engineering/university admission level (harder, multi-step)",
  csca: "CSCA (China Scholarship Council Assessment) level",
} as const;

const Out = z.object({
  cqs: z.array(z.object({
    stem: z.string().default(""),
    parts: z.array(z.object({
      body: z.string().min(1),
      marks: z.coerce.number().optional(),
      answer: z.string().optional().default(""),
      calc: z.string().nullable().optional(),
      final: z.string().nullable().optional(),
    }).passthrough()).min(1).max(40),
    standard: z.string().optional(),
    chapter: z.coerce.number().optional(),
    topic: z.union([z.string(), z.number()]).nullable().optional(),
    source: z.string().nullable().optional(),
    figure: z.boolean().optional(),
  }).passthrough()).max(40),
});

type Recipe = { chapters?: string[]; lang?: "bn" | "en"; standard?: string; subject_id?: string };

export async function generateCqForQuiz(quizId: string, instruction: string, files: { name: string; type: string; data: string }[] = []):
  Promise<{ ok: true; drafts: CqAiDraft[]; model: string } | { ok: false; error: string }> {
  await requireTeacher();
  if (!geminiConfigured()) return { ok: false, error: "AI_NOT_CONFIGURED" };
  const text = instruction.trim() || (files.length ? "Extract the creative questions (stem + all parts) from the attached images." : "");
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
    // The mentor's own CQ stems as style examples (no student data)
    supabase.from("stems").select("body").in("chapter_id", chapterIds).eq("lang", lang).limit(4),
    r.subject_id ? supabase.from("subjects").select("name_bn, name_en").eq("id", r.subject_id).single() : Promise.resolve({ data: null }),
  ]);
  const ch = (chapters ?? []).sort((a, b) => a.number - b.number);
  const name = (x: { name_bn: string; name_en: string } | null) => (x ? (lang === "bn" ? x.name_bn : x.name_en) || x.name_en : "");

  const context = [
    `Subject: ${name(subject)}`,
    `Chapters (use the index number in "chapter"):`,
    ...ch.map((c, i) => `  ${i + 1}. ${name(c)} — topics: ${(c.topics ?? []).sort((a, b) => a.position - b.position).map((tp, j) => `${i + 1}.${j + 1} ${name(tp)}`).join("; ")}`),
    `Default level: ${STANDARD_TEXT[std]}`,
    examples?.length ? `Stems the mentor wrote before (style only):\n${examples.map((e, i) => `${i + 1}) ${e.body}`).join("\n")}` : "",
  ].filter(Boolean).join("\n");

  const system = [
    `You write creative questions (CQ, সৃজনশীল প্রশ্ন) in physics/maths for a Bangladeshi mentor's students.`,
    `A CQ is one stem (উদ্দীপক: a short real-life situation, data, a described figure or graph) followed by parts that all use that stem and get harder step by step.`,
    `Write everything in ${lang === "bn" ? "Bangla (standard NCTB HSC textbook Bangla; SI units and symbols in Latin)" : "English"}.`,
    `Follow the mentor's instruction exactly: how many CQs, how many parts each (it can be 4, 5, 7, 10, 12 …), the marks, style and level.`,
    `If he says nothing about it: 1 CQ in the HSC board pattern with 4 parts — knowledge 1 mark, comprehension 2, application 3, higher-order 4.`,
    `Each part is a question only (no letter label; the app adds ক, খ, গ …). Do not repeat the stem inside a part.`,
    `"answer": the model answer the mentor will mark against: definition for knowledge parts; key points for comprehension; full worked solution with formula, substitution and result for numerical parts; a reasoned decision with numbers for higher-order parts. Keep it compact.`,
    `Math goes inside $...$ (KaTeX), e.g. $v = u + at$, $30^\\circ$.`,
    `For a numerical part also give "calc": a plain arithmetic expression for the final number (numbers and + - * / ^ ( ) sqrt sin cos tan in degrees, pi; no units, no variables) and "final": the final number as written in the answer. Otherwise both null.`,
    `If the stem needs a diagram or graph that text cannot carry, describe what it shows in one bracketed line and set "figure": true.`,
    `Attached images may be screenshots of CQs. If the mentor asks to take/copy/extract them, transcribe each stem and every part faithfully (keep the original numbers and part order), then write the answers yourself. If he asks for questions "like these", write new CQs of the same type with different numbers and situations.`,
    `Never claim a question is from a real board or university paper and never write a board name or year, except "source" for a transcribed CQ whose board/year is printed in the image (e.g. "ঢাকা বোর্ড ২০২৩"); otherwise null.`,
    `"standard" is one of "board", "admission", "csca". "topic": the topic number from the context the CQ is mainly about, like "1.2".`,
    `Return only JSON: {"cqs":[{"stem":"","parts":[{"body":"","marks":1,"answer":"","calc":null,"final":null}],"standard":"board","chapter":1,"topic":"1.2","source":null,"figure":false}]}`,
  ].join("\n");

  const parts: GeminiPart[] = [
    { text: `CONTEXT\n${context}\n\nMENTOR'S INSTRUCTION\n${text}` },
    ...files.map((f) => ({ inlineData: { mimeType: f.type, data: f.data } })),
  ];
  const res = await gemini({ system, parts });
  if (!res.ok) return { ok: false, error: res.code === 429 ? "QUOTA" : res.error === "timeout" ? "TIMEOUT" : res.error };

  let parsed: z.infer<typeof Out>;
  try {
    parsed = Out.parse(JSON.parse(res.text.replace(/^```(?:json)?\s*|\s*```$/g, "")));
  } catch {
    return { ok: false, error: "BAD_JSON" };
  }

  const drafts: CqAiDraft[] = parsed.cqs.map((c) => {
    const tparts = String(c.topic ?? "").split(".").map((x) => Number(x));
    const idx = tparts.length === 2 && tparts[0] ? tparts[0] - 1 : Math.round(Number(c.chapter ?? 1)) - 1;
    const chTopics = [...(ch[idx]?.topics ?? [])].sort((a, b) => a.position - b.position);
    const topic_id = tparts.length === 2 ? chTopics[tparts[1] - 1]?.id ?? null : null;
    const ps = c.parts.map((p) => {
      const check: CheckResult = p.calc && p.final ? checkAnswer(p.calc, p.final) : "unchecked";
      return { body: p.body.trim(), marks: Math.max(0, Number(p.marks ?? 1)) || 1, answer: (p.answer ?? "").trim(), check };
    });
    const flags: string[] = [];
    if (ps.some((p) => p.check === "mismatch")) flags.push("CALC_MISMATCH");
    if (c.figure) flags.push("FIGURE");
    return {
      stem: c.stem.trim(), parts: ps,
      standard: (["board", "admission", "csca"].includes(String(c.standard)) ? c.standard : std) as CqAiDraft["standard"],
      chapter_id: ch[idx]?.id ?? ch[0]?.id ?? chapterIds[0], topic_id,
      source: (c.source ?? "").trim().slice(0, 80), figure: !!c.figure, flags,
    };
  }).filter((d) => (d.stem || d.parts.length) && d.chapter_id);

  return { ok: true, drafts, model: res.model };
}
