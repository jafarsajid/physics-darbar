import "server-only";
import { createClient } from "@/lib/supabase/server";
import { pick, type Lang } from "@/lib/i18n/dict";

export type TopicLite = { id: string; position: number; name_bn: string; name_en: string };
export type ChapterLite = { id: string; number: number; name_bn: string; name_en: string; topics: TopicLite[] };
export type SubjectLite = {
  id: string; code: string; name_bn: string; name_en: string; position: number; discipline: string;
  chapters: ChapterLite[];
};

/** Full syllabus tree, sorted. */
export async function getSyllabus(): Promise<SubjectLite[]> {
  const supabase = await createClient();
  const { data } = await supabase
    .from("subjects")
    .select("id, code, name_bn, name_en, position, discipline, chapters(id, number, name_bn, name_en, topics(id, position, name_bn, name_en))")
    .eq("is_active", true)
    .order("position");
  const subjects = (data ?? []) as SubjectLite[];
  for (const s of subjects) {
    s.chapters.sort((a, b) => a.number - b.number);
    for (const c of s.chapters) c.topics.sort((a, b) => a.position - b.position);
  }
  return subjects;
}

/** Same tree with names in one language — for dropdowns in client components. */
export function syllabusOptions(subjects: SubjectLite[], lang: Lang) {
  return subjects.map((s) => ({
    id: s.id,
    name: pick(s, "name", lang),
    chapters: s.chapters.map((c) => ({
      id: c.id, number: c.number, name: pick(c, "name", lang),
      topics: c.topics.map((tp) => ({ id: tp.id, name: pick(tp, "name", lang) })),
    })),
  }));
}
