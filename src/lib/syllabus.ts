import "server-only";
import { loadSyllabusRows } from "@/lib/static-data";
import { pick, type Lang } from "@/lib/i18n/dict";

export type TopicLite = { id: string; position: number; name_bn: string; name_en: string };
export type ChapterLite = { id: string; number: number; name_bn: string; name_en: string; topics: TopicLite[] };
export type SubjectLite = {
  id: string; code: string; name_bn: string; name_en: string; position: number; discipline: string;
  chapters: ChapterLite[];
};

/** Full syllabus tree, sorted. Served from the shared server cache (see static-data.ts). */
export async function getSyllabus(): Promise<SubjectLite[]> {
  // Copy before sorting: the cached rows are shared between requests.
  const subjects = structuredClone(await loadSyllabusRows()) as SubjectLite[];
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
