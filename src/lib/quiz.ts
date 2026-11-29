import "server-only";
import { createAdminClient } from "@/lib/supabase/admin";

export type Option = { key: string; text: string };
export type PublicQuestion = { id: string; body: string; image_path: string | null; options: Option[]; lang: "bn" | "en" };
export type KeyedQuestion = PublicQuestion & { correct: string[]; explanation: string | null; type_id: string | null };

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
    .select("position, questions(id, body, image_path, options, lang)")
    .eq("quiz_id", quizId)
    .order("position");
  const list = (data ?? [])
    .map((r) => (Array.isArray(r.questions) ? r.questions[0] : r.questions))
    .filter(Boolean) as PublicQuestion[];
  return shuffle ? seededShuffle(list, seed) : list;
}

/** Same, with answer keys — only for grading and post-submit review. */
export async function getKeyedQuestions(quizId: string): Promise<Map<string, KeyedQuestion>> {
  const admin = createAdminClient();
  const { data } = await admin
    .from("quiz_questions")
    .select("questions(id, body, image_path, options, lang, type_id, question_keys(correct, explanation))")
    .eq("quiz_id", quizId);
  const map = new Map<string, KeyedQuestion>();
  for (const r of data ?? []) {
    const q = (Array.isArray(r.questions) ? r.questions[0] : r.questions) as
      | (PublicQuestion & { type_id: string | null; question_keys: { correct: string[]; explanation: string | null } | { correct: string[]; explanation: string | null }[] })
      | null;
    if (!q) continue;
    const k = Array.isArray(q.question_keys) ? q.question_keys[0] : q.question_keys;
    map.set(q.id, {
      id: q.id, body: q.body, image_path: q.image_path, options: q.options, lang: q.lang, type_id: q.type_id,
      correct: k?.correct ?? [], explanation: k?.explanation ?? null,
    });
  }
  return map;
}
