import "server-only";
import { createClient } from "@/lib/supabase/server";

export type TopicFull = {
  id: string; name_bn: string; name_en: string; position: number;
  chapter: { id: string; number: number; name_bn: string; name_en: string;
    subject: { id: string; name_bn: string; name_en: string } };
};

export async function getTopic(topicId: string) {
  const supabase = await createClient();
  const { data } = await supabase
    .from("topics")
    .select("id, name_bn, name_en, position, chapter:chapters(id, number, name_bn, name_en, subject:subjects(id, name_bn, name_en))")
    .eq("id", topicId).single();
  return data as unknown as TopicFull | null;
}

/** Note in the wanted language, falling back to the other one. */
export async function getNote(topicId: string, lang: "bn" | "en") {
  const supabase = await createClient();
  const { data } = await supabase.from("topic_notes").select("lang, body, is_published").eq("topic_id", topicId);
  const exact = data?.find((n) => n.lang === lang);
  const other = data?.find((n) => n.lang !== lang);
  return { note: exact ?? other ?? null, isFallback: !exact && !!other, all: data ?? [] };
}

/** Siblings for previous / next navigation. */
export async function getSiblings(chapterId: string) {
  const supabase = await createClient();
  const { data } = await supabase.from("topics").select("id, position, name_bn, name_en").eq("chapter_id", chapterId).order("position");
  return data ?? [];
}
