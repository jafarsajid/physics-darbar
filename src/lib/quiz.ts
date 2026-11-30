import "server-only";
import { createAdminClient } from "@/lib/supabase/admin";

export type Option = { key: string; text: string };
export type Stem = { id: string; body: string; image_path: string | null };
export type PublicQuestion = {
  id: string; body: string; image_path: string | null; options: Option[]; lang: "bn" | "en";
  format: "mcq" | "cq"; stem_id: string | null; part: string | null; marks: number; stems?: Stem | null;
};
export type KeyedQuestion = PublicQuestion & { correct: string[]; answer: string | null; explanation: string | null; type_id: string | null };

const QCOLS = "id, body, image_path, options, lang, format, stem_id, part, marks, stems(id, body, image_path)";
const one = <T,>(x: T | T[] | null | undefined) => (Array.isArray(x) ? x[0] : x) ?? null;

/** CQ parts stay together under their stem, in the mentor's order; MCQs may be shuffled. */
function arrange<T extends PublicQuestion>(list: T[], seed: string, shuffle: boolean): T[] {
  const cq = list.filter((q) => q.format === "cq");
  const mcq = list.filter((q) => q.format !== "cq");
  return [...cq, ...(shuffle ? seededShuffle(mcq, seed) : mcq)];
}

function seededShuffle<T>(arr: T[], seed: string): T[] {
  let h = 2166136261;
  for (const ch of seed) h = Math.imul(h ^ ch.charCodeAt(0), 16777619);
  const out = [...arr];
  for (let i = out.length - 1; i > 0; i--) {
    h = Math.imul(h ^ (h >>> 15), 2246822507) >>> 0;
    const j = h % (i + 1);
    [out[i], out[j]] = [out[j], out[i]];
  }
  return out;
}

/** Questions of a quiz in the order a given attempt should see them. Keys are stripped. */
export async function getQuizQuestions(quizId: string, seed: string, shuffle: boolean): Promise<PublicQuestion[]> {
  const admin = createAdminClient();
  const { data } = await admin
    .from("quiz_questions")
    .select(`position, questions(${QCOLS})`)
    .eq("quiz_id", quizId)
    .order("position");
  const list = (data ?? [])
    .map((r) => one(r.questions) as PublicQuestion | null)
    .filter(Boolean)
    .map((q) => ({ ...q!, marks: Number(q!.marks ?? 1), options: q!.options ?? [], stems: one(q!.stems) }));
  return arrange(list, seed, shuffle);
}

/** Same, with answer keys — only for grading and post-submit review. */
export async function getKeyedQuestions(quizId: string): Promise<Map<string, KeyedQuestion>> {
  const admin = createAdminClient();
  const { data } = await admin
    .from("quiz_questions")
    .select(`position, questions(${QCOLS}, type_id, question_keys(correct, explanation))`)
    .eq("quiz_id", quizId)
    .order("position");
  const map = new Map<string, KeyedQuestion>();
  for (const r of data ?? []) {
    const q = (Array.isArray(r.questions) ? r.questions[0] : r.questions) as unknown as
      | (PublicQuestion & { type_id: string | null; question_keys: { correct: unknown; explanation: string | null } | { correct: unknown; explanation: string | null }[] })
      | null;
    if (!q) continue;
    const k = one(q.question_keys);
    const isCq = q.format === "cq";
    map.set(q.id, {
      id: q.id, body: q.body, image_path: q.image_path, options: q.options ?? [], lang: q.lang, type_id: q.type_id,
      format: q.format, stem_id: q.stem_id, part: q.part, marks: Number(q.marks ?? 1), stems: one(q.stems),
      correct: isCq ? [] : ((k?.correct as string[]) ?? []),
      answer: isCq ? (typeof k?.correct === "string" ? k.correct : Array.isArray(k?.correct) ? String((k!.correct as unknown[])[0] ?? "") : null) : null,
      explanation: k?.explanation ?? null,
    });
  }
  return map;
}
