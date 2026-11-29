"use server";

import { redirect } from "next/navigation";
import { revalidatePath } from "next/cache";
import { z } from "zod";
import { requireTeacher } from "@/lib/auth";
import type { Key } from "@/lib/i18n/dict";
import { createClient } from "@/lib/supabase/server";
import { getT } from "@/lib/i18n/server";

export type QState = { error?: string } | undefined;

const KEYS = ["a", "b", "c", "d"] as const;

const schema = z.object({
  body: z.string().trim().min(1, "q.err.body"),
  chapter_id: z.string().uuid("q.err.chapter"),
  topic_id: z.string().uuid().nullable(),
  correct: z.enum(KEYS, { message: "q.err.correct" }),
  explanation: z.string().trim().nullable(),
  standard: z.enum(["board", "admission", "csca"]),
  novelty: z.enum(["standard", "twisted", "novel"]),
  difficulty: z.coerce.number().int().min(1).max(5),
  lang: z.enum(["bn", "en"]),
  source_exam: z.string().trim().nullable(),
  source_board: z.string().trim().nullable(),
  source_year: z.coerce.number().int().min(1990).max(2100).nullable(),
});

function orNull(v: FormDataEntryValue | null) {
  const s = v == null ? "" : String(v).trim();
  return s === "" ? null : s;
}

export async function saveQuestion(_: QState, formData: FormData): Promise<QState> {
  await requireTeacher();
  const { t } = await getT();
  const id = orNull(formData.get("id"));
  const options = KEYS.map((k) => ({ key: k, text: String(formData.get(`opt_${k}`) ?? "").trim() }));
  if (options.some((o) => !o.text)) return { error: t("q.err.options") };

  const parsed = schema.safeParse({
    body: formData.get("body"),
    chapter_id: formData.get("chapter_id"),
    topic_id: orNull(formData.get("topic_id")),
    correct: formData.get("correct"),
    explanation: orNull(formData.get("explanation")),
    standard: formData.get("standard"),
    novelty: formData.get("novelty"),
    difficulty: formData.get("difficulty"),
    lang: formData.get("lang"),
    source_exam: orNull(formData.get("source_exam")),
    source_board: orNull(formData.get("source_board")),
    source_year: orNull(formData.get("source_year")),
  });
  if (!parsed.success) {
    const m = parsed.error.issues[0]?.message ?? "";
    return { error: m.startsWith("q.err.") ? t(m as Key) : m };
  }
  const { correct, explanation, ...q } = parsed.data;

  const supabase = await createClient();
  const row = { ...q, format: "mcq" as const, options, review_status: "approved" as const };

  let questionId = id;
  if (id) {
    const { error } = await supabase.from("questions").update(row).eq("id", id);
    if (error) return { error: error.message };
  } else {
    const { data, error } = await supabase.from("questions").insert(row).select("id").single();
    if (error || !data) return { error: error?.message ?? "save failed" };
    questionId = data.id;
  }
  const { error: kErr } = await supabase.from("question_keys")
    .upsert({ question_id: questionId, correct: [correct], explanation });
  if (kErr) return { error: kErr.message };

  revalidatePath("/teacher/questions");
  if (formData.get("again") === "1") redirect(`/teacher/questions/new?chapter=${q.chapter_id}&saved=1`);
  redirect(`/teacher/questions?chapter=${q.chapter_id}`);
}

export async function deleteQuestion(id: string) {
  await requireTeacher();
  const supabase = await createClient();
  await supabase.from("questions").delete().eq("id", id);
  revalidatePath("/teacher/questions");
}

/** Approve AI-drafted questions so they can be used in quizzes. */
export async function approveQuestions(ids: string[]) {
  await requireTeacher();
  if (ids.length === 0) return;
  const supabase = await createClient();
  await supabase.from("questions").update({ review_status: "approved" }).in("id", ids);
  revalidatePath("/teacher/questions");
}
