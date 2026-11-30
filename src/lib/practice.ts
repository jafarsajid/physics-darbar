import "server-only";
import { createAdminClient } from "@/lib/supabase/admin";
import { buildItem, newSeed, type Built, type Item } from "@/lib/qgen/build";
import { CONSTANTS } from "@/lib/qgen/constants";

/**
 * Self-practice: questions come from two sources —
 *  · engine items (qgen_items): a template/theory/pool, rebuilt from (id, seed) → fresh numbers each time
 *  · the static bank (questions): id "q:<uuid>", the same question every time
 */
export const TARGET_MS = 75_000; // CSCA pace: 60 min ÷ 48 questions
const LEVEL_FACTOR: Record<number, number> = { 1: 0.55, 2: 0.75, 3: 0.9, 4: 1 };
export const BOX_DAYS = [0, 1, 3, 7, 14, 30];

/** Bank rows that are frozen copies of engine items (kept for quizzes, skipped in practice). */
export const isSnapshot = (note: string | null) => !!note && (note.startsWith("csca-prep") || note.startsWith("engine:"));

export type PracticeQ = Built & { itemId: string; seed: number; level: number; topicId: string | null };

export async function buildFor(itemId: string, seed: number): Promise<PracticeQ | null> {
  const admin = createAdminClient();
  if (itemId.startsWith("q:")) {
    const { data: q } = await admin.from("questions")
      .select("id, body, options, difficulty, topic_id, question_keys(correct, explanation)").eq("id", itemId.slice(2)).single();
    if (!q || !Array.isArray(q.options)) return null;
    const key = Array.isArray(q.question_keys) ? q.question_keys[0] : q.question_keys;
    const opts = q.options as { key: string; text: string }[];
    const correctKey = (key?.correct as string[] | undefined)?.[0];
    return {
      itemId, seed, level: Math.min(4, Math.max(1, Math.ceil((q.difficulty ?? 3) / 1.25))), topicId: q.topic_id,
      stem: q.body, options: opts.map((o) => o.text), correct: opts.findIndex((o) => o.key === correctKey),
      why: opts.map(() => null), solution: key?.explanation ? [key.explanation] : [], concept: [],
    };
  }
  const { data: row } = await admin.from("qgen_items").select("id, topic_id, level, data").eq("id", itemId).single();
  if (!row) return null;
  const built = buildItem(row.data as Item, seed, CONSTANTS);
  return built && { ...built, itemId, seed, level: row.level, topicId: row.topic_id };
}

/** Item ids available for a topic (engine items first; bank MCQs too). */
export async function topicPool(topicId: string) {
  const admin = createAdminClient();
  const [{ data: items }, { data: qs }] = await Promise.all([
    admin.from("qgen_items").select("id").eq("topic_id", topicId).eq("active", true),
    admin.from("questions").select("id, source_note").eq("topic_id", topicId).eq("format", "mcq").eq("review_status", "approved"),
  ]);
  // engine snapshots stay out of practice: the engine itself makes fresher versions of them
  const bank = (qs ?? []).filter((q) => !isSnapshot(q.source_note));
  return [...(items ?? []).map((i) => i.id), ...bank.map((q) => `q:${q.id}`)];
}

export async function pickNext(studentId: string, topicId: string) {
  const admin = createAdminClient();
  const [pool, { data: recent }] = await Promise.all([
    topicPool(topicId),
    admin.from("practice_attempts").select("item_id").eq("student_id", studentId).eq("topic_id", topicId)
      .order("created_at", { ascending: false }).limit(60),
  ]);
  if (!pool.length) return null;
  // least recently used first, random among the never-seen / oldest
  const lastSeen = new Map<string, number>();
  (recent ?? []).forEach((r, i) => { if (!lastSeen.has(r.item_id)) lastSeen.set(r.item_id, i); });
  const fresh = pool.filter((id) => !lastSeen.has(id));
  const candidates = fresh.length ? fresh : [...pool].sort((a, b) => (lastSeen.get(b) ?? 0) - (lastSeen.get(a) ?? 0)).slice(0, Math.max(1, Math.ceil(pool.length / 3)));
  for (let tries = 0; tries < 5; tries++) {
    const id = candidates[Math.floor(Math.random() * candidates.length)];
    const q = await buildFor(id, newSeed());
    if (q && q.correct >= 0) return q;
  }
  return null;
}

type Att = { topic_id: string | null; is_correct: boolean; time_ms: number; confidence: string | null; level: number; created_at: string };

/** Mastery 0–100: recent, harder, faster, confident correct answers count more; fades if not practised. */
export function mastery(atts: Att[]) {
  const list = [...atts].sort((a, b) => b.created_at.localeCompare(a.created_at)).slice(0, 40);
  if (!list.length) return { mastery: 0, n: 0, accuracy: 0 };
  let num = 0, den = 0;
  list.forEach((a, i) => {
    const w = 0.9 ** i;
    const pace = a.time_ms / TARGET_MS;
    const credit = a.is_correct
      ? (LEVEL_FACTOR[a.level] ?? 0.55) * (pace <= 1 ? 1 : pace <= 2 ? 0.85 : 0.7) * (a.confidence === "guess" ? 0.5 : 1)
      : 0;
    num += w * credit; den += w;
  });
  const days = (Date.now() - new Date(list[0].created_at).getTime()) / 86_400_000;
  const m = (100 * num) / den * Math.min(1, list.length / 5) * Math.max(0.7, 1 - 0.01 * days);
  return { mastery: Math.round(m), n: atts.length, accuracy: Math.round((100 * list.filter((a) => a.is_correct).length) / list.length) };
}

export type TopicProgress = { mastery: number; n: number; accuracy: number; status: "new" | "practising" | "mastered" };

export async function progressFor(studentId: string, topicIds: string[]) {
  const admin = createAdminClient();
  const out = new Map<string, TopicProgress>();
  if (!topicIds.length) return out;
  const { data } = await admin.from("practice_attempts")
    .select("topic_id, is_correct, time_ms, confidence, level, created_at")
    .eq("student_id", studentId).in("topic_id", topicIds).order("created_at", { ascending: false }).limit(5000);
  const by = new Map<string, Att[]>();
  for (const a of (data ?? []) as Att[]) if (a.topic_id) by.set(a.topic_id, [...(by.get(a.topic_id) ?? []), a]);
  for (const id of topicIds) {
    const m = mastery(by.get(id) ?? []);
    out.set(id, { ...m, status: m.n === 0 ? "new" : m.mastery >= 80 ? "mastered" : "practising" });
  }
  return out;
}

/**
 * Readiness = mastery averaged with each topic's exam weight (untouched topics count as 0), so it reads
 * as a projected score; coverage = weighted share of topics started. Weight 0 topics (foundations) are left out.
 */
export function summary(topicIds: string[], prog: Map<string, TopicProgress>, weights?: Map<string, number>) {
  const w = (id: string) => (weights ? weights.get(id) ?? 1 : 1);
  const ids = topicIds.filter((id) => w(id) > 0);
  const total = ids.reduce((s, id) => s + w(id), 0);
  if (!ids.length || !total) return { readiness: 0, coverage: 0, mastered: 0 };
  return {
    readiness: Math.round(ids.reduce((s, id) => s + w(id) * (prog.get(id)?.mastery ?? 0), 0) / total),
    coverage: Math.round((100 * ids.reduce((s, id) => s + (prog.get(id)?.n ? w(id) : 0), 0)) / total),
    mastered: topicIds.filter((id) => prog.get(id)?.status === "mastered").length,
  };
}

/** Exam weight per topic (default 1). */
export async function topicWeights(topicIds: string[]) {
  const out = new Map<string, number>();
  if (!topicIds.length) return out;
  const { data } = await createAdminClient().from("topics").select("id, weight").in("id", topicIds);
  for (const r of data ?? []) out.set(r.id, Number(r.weight ?? 1));
  return out;
}

/** A mock exam: n questions spread over topics in proportion to their exam weight. */
export async function mockQuestions(topicIds: string[], n: number) {
  const [counts, weights] = await Promise.all([practiceCounts(topicIds), topicWeights(topicIds)]);
  const pool = topicIds.filter((id) => (counts.get(id) ?? 0) > 0 && (weights.get(id) ?? 1) > 0);
  if (!pool.length) return [];
  const total = pool.reduce((s, id) => s + (weights.get(id) ?? 1), 0);
  // largest-remainder rounding so the counts add up to n
  const raw = pool.map((id) => ({ id, x: (n * (weights.get(id) ?? 1)) / total }));
  const plan = raw.map((r) => ({ id: r.id, k: Math.floor(r.x), rem: r.x - Math.floor(r.x) }));
  let left = n - plan.reduce((s, r) => s + r.k, 0);
  for (const r of [...plan].sort((a, b) => b.rem - a.rem)) { if (left <= 0) break; r.k++; left--; }
  const out: PracticeQ[] = [];
  for (const r of plan) {
    if (!r.k) continue;
    const items = (await topicPool(r.id)).sort(() => Math.random() - 0.5);
    for (let j = 0; j < r.k && items.length; j++) {
      const q = await buildFor(items[j % items.length], newSeed());
      if (q && q.correct >= 0) out.push(q);
    }
  }
  return out.sort(() => Math.random() - 0.5);
}

/** Number of practisable items per topic. */
export async function practiceCounts(topicIds: string[]) {
  const out = new Map<string, number>();
  if (!topicIds.length) return out;
  const { data } = await createAdminClient().rpc("practice_counts", { p_topics: topicIds });
  for (const r of (data ?? []) as { topic_id: string; n: number }[]) out.set(r.topic_id, Number(r.n));
  return out;
}
