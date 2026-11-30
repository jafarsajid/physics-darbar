import Link from "next/link";
import { createClient } from "@/lib/supabase/server";
import { getT } from "@/lib/i18n/server";
import { pick } from "@/lib/i18n/dict";
import { getFilterData } from "@/lib/programs";
import ContextFilter, { type FilterValue } from "@/components/ContextFilter";
import { chapterFiles } from "@/lib/files";
import ChapterFiles from "./ChapterFiles";

export default async function StudyHome({ searchParams }: { searchParams: Promise<FilterValue> }) {
  const value = await searchParams;
  const { lang, t } = await getT();
  const data = await getFilterData(lang);
  const subject = value.subject ? data.syllabus.find((s) => s.id === value.subject) : undefined;
  const chapters = subject ? subject.chapters.filter((c) => !value.chapter || c.id === value.chapter) : [];

  const supabase = await createClient();
  const topicIds = chapters.flatMap((c) => c.topics.map((tp) => tp.id));
  const { data: notes } = topicIds.length
    ? await supabase.from("topic_notes").select("topic_id, lang").in("topic_id", topicIds)
    : { data: [] as { topic_id: string; lang: string }[] };
  const files = await chapterFiles(chapters.map((c) => c.id));
  const has = (id: string) => (notes ?? []).filter((n) => n.topic_id === id).map((n) => (n.lang === "bn" ? "বাং" : "EN"));

  return (
    <div className="space-y-6">
      <div>
        <h1 className="text-2xl font-semibold">{t("study.title")}</h1>
      </div>
      <ContextFilter data={data} value={value} basePath="/teacher/study" lang={lang} />
      {!subject ? (
        <p className="card p-4 text-sm text-muted">{t("filter.pick")}</p>
      ) : chapters.map((c) => (
        <section key={c.id} className="card p-4">
          <h2 className="font-semibold">{c.number}. {pick(c, "name", lang)}</h2>
          <div className="mt-2"><ChapterFiles chapterId={c.id} files={files.get(c.id) ?? []} lang={lang} /></div>
          <ol className="mt-2 space-y-1 pl-5 text-sm">
            {c.topics.map((tp) => (
              <li key={tp.id} className="list-decimal">
                <Link href={`/teacher/study/${tp.id}`} className="hover:text-accent">{pick(tp, "name", lang)}</Link>
                {has(tp.id).length > 0 && <span className="ml-2 rounded bg-surface-2 px-1.5 text-xs text-ok">✓ {has(tp.id).join(" · ")}</span>}
              </li>
            ))}
          </ol>
        </section>
      ))}
    </div>
  );
}
