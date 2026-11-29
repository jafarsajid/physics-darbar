"use server";

import { redirect } from "next/navigation";
import { revalidatePath } from "next/cache";
import { z } from "zod";
import { requireTeacher } from "@/lib/auth";
import { createClient } from "@/lib/supabase/server";

export type QState = { error?: string } | undefined;

const KEYS = ["a", "b", "c", "d"] as const;

const schema = z.object({
  body: z.string().trim().min(1, "প্রশ্ন লিখুন"),
  chapter_id: z.string().uuid("অধ্যায় বেছে নিন"),
  topic_id: z.string().uuid().nullable(),
  correct: z.enum(KEYS, { message: "সঠিক উত্তর বেছে নিন" }),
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
  const id = orNull(formData.get("id"));
  const options = KEYS.map((k) => ({ key: k, text: String(formData.get(`opt_${k}`) ?? "").trim() }));
  if (options.some((o) => !o.text)) return { error: "চারটা অপশনই লিখুন।" };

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
  if (!parsed.success) return { error: parsed.error.issues[0]?.message ?? "তথ্য ঠিক নেই" };
  const { correct, explanation, ...q } = parsed.data;

  const supabase = await createClient();
  const row = { ...q, format: "mcq" as const, options, review_status: "approved" as const };

  let questionId = id;
  if (id) {
    const { error } = await supabase.from("questions").update(row).eq("id", id);
    if (error) return { error: error.message };
  } else {
    const { data, error } = await supabase.from("questions").insert(row).select("id").single();
    if (error || !data) return { error: error?.message ?? "সেভ হয়নি" };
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
