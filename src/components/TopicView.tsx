import Link from "next/link";
import NoteBody from "@/components/NoteBody";
import { pick, type Lang } from "@/lib/i18n/dict";
import type { TopicFull } from "@/lib/topics";

/** Read-only topic page shared by the mentor's study area and the student portal. */
export default function TopicView({ topic, note, isFallback, siblings, base, lang, labels }: {
  topic: TopicFull; note: { body: string; lang: string } | null; isFallback: boolean;
  siblings: { id: string; name_bn: string; name_en: string }[]; base: string; lang: Lang;
  labels: { noNote: string; otherLang: string; back: string };
}) {
  const i = siblings.findIndex((s) => s.id === topic.id);
  const prev = siblings[i - 1], next = siblings[i + 1];
  const noteLang = (note?.lang === "en" ? "en" : "bn") as Lang;
  return (
    <article className="mx-auto max-w-3xl space-y-4">
      <div className="text-sm text-muted">
        {pick(topic.chapter.subject, "name", lang)} · {topic.chapter.number}. {pick(topic.chapter, "name", lang)}
      </div>
      <h1 className="text-2xl font-semibold">{pick(topic, "name", lang)}</h1>
      {isFallback && <p className="text-xs text-warn">{labels.otherLang}</p>}
      {note ? <NoteBody body={note.body} lang={noteLang} /> : <p className="card p-4 text-sm text-muted">{labels.noNote}</p>}
      <nav className="flex flex-wrap items-center justify-between gap-2 border-t border-border pt-4 text-sm">
        {prev ? <Link href={`${base}/${prev.id}`} className="btn-ghost">← {pick(prev, "name", lang)}</Link> : <span />}
        {next ? <Link href={`${base}/${next.id}`} className="btn-ghost">{pick(next, "name", lang)} →</Link> : <span />}
      </nav>
    </article>
  );
}
