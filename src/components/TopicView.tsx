import Link from "next/link";
import { ArrowLeft, ArrowRight, FileDown } from "lucide-react";
import NoteBody, { noteSections } from "@/components/NoteBody";
import { pick, type Lang } from "@/lib/i18n/dict";
import type { TopicFull } from "@/lib/topics";

/** Read-only topic page shared by the mentor's study area and the student portal. */
export default function TopicView({ topic, note, isFallback, siblings, base, lang, labels, files = [] }: {
  topic: TopicFull; note: { body: string; lang: string } | null; isFallback: boolean;
  siblings: { id: string; name_bn: string; name_en: string }[]; base: string; lang: Lang;
  labels: { noNote: string; otherLang: string; back: string };
  files?: { id: string; title: string; url: string }[];
}) {
  const i = siblings.findIndex((s) => s.id === topic.id);
  const prev = siblings[i - 1], next = siblings[i + 1];
  const noteLang = (note?.lang === "en" ? "en" : "bn") as Lang;
  const sections = note ? noteSections(note.body) : [];
  return (
    <article className="mx-auto max-w-3xl">
      <div className="t-small mb-1 text-muted">
        {pick(topic.chapter.subject, "name", lang)} · {topic.chapter.number}. {pick(topic.chapter, "name", lang)}
        <span className="num"> · {i + 1}/{siblings.length}</span>
      </div>
      <h1 className="t-page">{pick(topic, "name", lang)}</h1>
      {files.length > 0 && (
        <div className="mt-3 flex flex-wrap gap-2">
          {files.map((f) => (
            <a key={f.id} href={f.url} target="_blank" rel="noreferrer" className="btn-ghost btn-sm"><FileDown size={15} className="text-accent" />{f.title}</a>
          ))}
        </div>
      )}
      {isFallback && <p className="t-small mt-2 text-warn">{labels.otherLang}</p>}

      {sections.length > 1 && (
        <nav className="no-scrollbar sticky top-14 z-10 -mx-4 mt-4 flex gap-1.5 overflow-x-auto border-b border-border bg-[color-mix(in_srgb,var(--bg)_92%,transparent)] px-4 py-2 backdrop-blur md:top-16">
          {sections.map((s) => (
            <a key={s.id} href={`#${s.id}`} className="chip whitespace-nowrap text-xs">{s.title}</a>
          ))}
        </nav>
      )}

      <div className="mt-5">
        {note ? <NoteBody body={note.body} lang={noteLang} /> : <p className="card p-4 text-sm text-muted">{labels.noNote}</p>}
      </div>

      <nav className="mt-8 grid grid-cols-2 gap-2 border-t border-border pt-4 text-sm">
        {prev ? (
          <Link href={`${base}/${prev.id}`} className="card card-hover flex items-center gap-2 p-3"><ArrowLeft size={16} className="flex-none text-muted" /><span className="line-clamp-2">{pick(prev, "name", lang)}</span></Link>
        ) : <span />}
        {next ? (
          <Link href={`${base}/${next.id}`} className="card card-hover flex items-center justify-end gap-2 p-3 text-right"><span className="line-clamp-2">{pick(next, "name", lang)}</span><ArrowRight size={16} className="flex-none text-accent" /></Link>
        ) : <span />}
      </nav>
    </article>
  );
}
