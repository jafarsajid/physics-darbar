"use server";

import { revalidatePath } from "next/cache";
import { randomUUID } from "crypto";
import { z } from "zod";
import { requireTeacher } from "@/lib/auth";
import { createClient } from "@/lib/supabase/server";
import { removeFiles, uploadImage } from "@/lib/files";

/**
 * CQ (সৃজনশীল): one stem with any number of parts (ক, খ, গ …). Each part is a
 * question row (format 'cq', same stem_id, part = position label) and the mentor's
 * model answer sits in question_keys.correct as text. Parts stay together in the quiz.
 */

const touch = (quizId: string) => {
  revalidatePath(`/teacher/quizzes/${quizId}`);
  revalidatePath("/teacher/quizzes");
  revalidatePath("/teacher/questions");
};

const Cq = z.object({
  stemId: z.string().uuid().nullable(),
  chapter_id: z.string().uuid(),
  topic_id: z.string().uuid().nullable().optional(),
  lang: z.enum(["bn", "en"]),
  standard: z.enum(["board", "admission", "csca"]),
  stem: z.string().trim(),
  image: z.object({ data: z.string().min(1), type: z.string() }).nullable(),
  removeImage: z.boolean(),
  parts: z.array(z.object({
    id: z.string().uuid().nullable(),
    label: z.string().min(1).max(4),
    body: z.string().trim().min(1),
    marks: z.number().min(0).max(1000),
    answer: z.string().trim(),
  })).min(1).max(40),
  source: z.string().max(80).optional().default(""),
  ai: z.string().max(120).optional(),
});
export type CqInput = z.input<typeof Cq>;

/** Keep each stem's parts next to each other, in part order, keeping the blocks' order. */
async function regroup(supabase: Awaited<ReturnType<typeof createClient>>, quizId: string) {
  const { data } = await supabase.from("quiz_questions")
    .select("question_id, position, questions(stem_id, part, created_at)").eq("quiz_id", quizId).order("position");
  type R = { question_id: string; questions: { stem_id: string | null } | { stem_id: string | null }[] | null };
  const rows = (data ?? []) as R[];
  const order: string[] = [];
  const groups = new Map<string, string[]>();
  for (const r of rows) {
    const q = Array.isArray(r.questions) ? r.questions[0] : r.questions;
    const key = q?.stem_id ?? r.question_id;
    if (!groups.has(key)) { groups.set(key, []); order.push(key); }
    groups.get(key)!.push(r.question_id);
  }
  const flat = order.flatMap((k) => groups.get(k)!);
  const before = rows.map((r) => r.question_id);
  await Promise.all(flat.map((question_id, position) =>
    before[position] === question_id ? null
      : supabase.from("quiz_questions").update({ position }).eq("quiz_id", quizId).eq("question_id", question_id)));
}

export async function saveCq(quizId: string, raw: CqInput): Promise<{ ok: true; stemId: string } | { error: string }> {
  await requireTeacher();
  const p = Cq.safeParse(raw);
  if (!p.success) return { error: "invalid" };
  const v = p.data;
  if (!v.stem && !v.image && !(v.stemId && !v.removeImage)) return { error: "stem" };
  const supabase = await createClient();

  // ── stem
  let stemId = v.stemId;
  let oldImage: string | null = null;
  if (stemId) {
    const { data } = await supabase.from("stems").select("image_path").eq("id", stemId).single();
    oldImage = data?.image_path ?? null;
  }
  let image_path: string | null = oldImage;
  if (v.image) {
    image_path = await uploadImage("question-images", `stems/${randomUUID()}.jpg`, v.image.data, v.image.type);
  } else if (v.removeImage) image_path = null;

  if (stemId) {
    await supabase.from("stems").update({ body: v.stem, image_path, chapter_id: v.chapter_id, lang: v.lang }).eq("id", stemId);
    if (oldImage && oldImage !== image_path) await removeFiles("question-images", [oldImage]);
  } else {
    const { data, error } = await supabase.from("stems").insert({ body: v.stem, image_path, chapter_id: v.chapter_id, lang: v.lang }).select("id").single();
    if (error || !data) return { error: error?.message ?? "error" };
    stemId = data.id as string;
  }

  // ── parts: update kept, insert new, drop removed (from this quiz and the bank)
  const { data: existing } = await supabase.from("questions").select("id").eq("stem_id", stemId);
  const keep = new Set(v.parts.map((x) => x.id).filter(Boolean) as string[]);
  const gone = (existing ?? []).map((x) => x.id as string).filter((id) => !keep.has(id));
  if (gone.length) await supabase.from("questions").delete().in("id", gone);

  const { data: inQuiz } = await supabase.from("quiz_questions").select("question_id, position").eq("quiz_id", quizId);
  const have = new Set((inQuiz ?? []).map((r) => r.question_id));
  let pos = Math.max(-1, ...(inQuiz ?? []).map((r) => r.position)) + 1;

  for (const part of v.parts) {
    const row = {
      stem_id: stemId, part: part.label, format: "cq" as const, body: part.body, marks: part.marks,
      chapter_id: v.chapter_id, ...(v.topic_id !== undefined ? { topic_id: v.topic_id } : {}), lang: v.lang, standard: v.standard, review_status: "approved" as const, options: null,
      ...(v.source ? { source_exam: v.source } : {}),
      ...(v.ai ? { ai_generated: true, source_note: `AI · ${v.ai}` } : {}),
    };
    let id = part.id;
    if (id) {
      await supabase.from("questions").update(row).eq("id", id);
      await supabase.from("question_keys").upsert({ question_id: id, correct: part.answer, explanation: null });
    } else {
      const { data, error } = await supabase.from("questions").insert(row).select("id").single();
      if (error || !data) return { error: error?.message ?? "error" };
      id = data.id as string;
      await supabase.from("question_keys").insert({ question_id: id, correct: part.answer, explanation: null });
    }
    if (!have.has(id)) await supabase.from("quiz_questions").insert({ quiz_id: quizId, question_id: id, position: pos++ });
  }
  await regroup(supabase, quizId);
  touch(quizId);
  return { ok: true, stemId };
}

/** Take a whole CQ out of this quiz (it stays in the bank). */
export async function removeCqFromQuiz(quizId: string, stemId: string) {
  await requireTeacher();
  const supabase = await createClient();
  const { data } = await supabase.from("questions").select("id").eq("stem_id", stemId);
  const ids = (data ?? []).map((x) => x.id as string);
  if (ids.length) await supabase.from("quiz_questions").delete().eq("quiz_id", quizId).in("question_id", ids);
  touch(quizId);
  return { ids };
}

/** Put a CQ (all its parts) back, e.g. after undo. */
export async function addCqToQuiz(quizId: string, stemId: string) {
  await requireTeacher();
  const supabase = await createClient();
  const [{ data: parts }, { data: inQuiz }] = await Promise.all([
    supabase.from("questions").select("id, part").eq("stem_id", stemId).order("created_at"),
    supabase.from("quiz_questions").select("question_id, position").eq("quiz_id", quizId),
  ]);
  const have = new Set((inQuiz ?? []).map((r) => r.question_id));
  let pos = Math.max(-1, ...(inQuiz ?? []).map((r) => r.position)) + 1;
  const fresh = (parts ?? []).filter((x) => !have.has(x.id));
  if (fresh.length) await supabase.from("quiz_questions").insert(fresh.map((x) => ({ quiz_id: quizId, question_id: x.id, position: pos++ })));
  touch(quizId);
}
