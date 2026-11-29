"use server";

import { revalidatePath } from "next/cache";
import { requireTeacher } from "@/lib/auth";
import { createClient } from "@/lib/supabase/server";

export type NoteState = { error?: string; ok?: boolean } | undefined;

export async function saveNote(_: NoteState, formData: FormData): Promise<NoteState> {
  await requireTeacher();
  const topic_id = String(formData.get("topic_id"));
  const lang = String(formData.get("lang")) === "en" ? "en" : "bn";
  const body = String(formData.get("body") ?? "");
  const is_published = formData.get("is_published") === "on";
  const supabase = await createClient();
  const { error } = body.trim()
    ? await supabase.from("topic_notes").upsert(
        { topic_id, lang, body, is_published, updated_at: new Date().toISOString() },
        { onConflict: "topic_id,lang" })
    : await supabase.from("topic_notes").delete().eq("topic_id", topic_id).eq("lang", lang);
  if (error) return { error: error.message };
  revalidatePath(`/teacher/study/${topic_id}`);
  return { ok: true };
}
