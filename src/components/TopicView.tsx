import Link from "next/link";
import { ArrowLeft, ArrowRight, Download, Play, RotateCcw } from "lucide-react";
import NoteBody, { noteSections } from "@/components/NoteBody";
import { pick, type Lang } from "@/lib/i18n/dict";
import type { TopicFull } from "@/lib/topics";

/** Read-only topic page shared by the mentor's study area and the student portal. */
export default function TopicView({ topic, note, isFallback, siblings, base, lang, labels, files = [], practice = null }: {
  topic: TopicFull; note: { body: string; lang: string } | null; isFallback: boolean;
  siblings: { id: string; name_bn: string; name_en: string }[]; base: string; lang: Lang;
  labels: { noNote: string; otherLang: string; back: string };
  files?: { id: string; title: string; url: string }[];
  /** Student only: practise this topic right here. */
  practice?: { href: string; mastery: number; n: number; due: number; reviewHref: string; labels: { practise: string; mastery: string; review: string; formulas: string } } | null;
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
      {practice && <PracticeBar p={practice} />}
      {files.length > 0 && (
        <div className="mt-3 flex flex-wrap gap-2">
          {files.map((f) => (
            <a key={f.id} href={f.url} download className="btn-ghost btn-sm" title={practice?.labels.formulas}><Download size={15} className="text-accent" />{f.title}</a>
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

      {practice && note && (
        <Link href={practice.href} className="card card-hover mt-8 flex items-center gap-3 p-4">
          <span className="grid h-10 w-10 flex-none place-items-center rounded-full bg-accent text-accent-text"><Play size={18} /></span>
          <span className="flex-1 font-medium">{practice.labels.practise}</span>
          <span className="num text-sm text-muted">{practice.n ? `${practice.mastery}/100` : ""}</span>
        </Link>
      )}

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

function PracticeBar({ p }: { p: NonNullable<Parameters<typeof TopicView>[0]["practice"]> }) {
  const color = p.n === 0 ? "bg-border" : p.mastery >= 80 ? "bg-emerald-600" : "bg-amber-500";
  return (
    <div className="mt-3 flex items-center gap-3">
      <div className="min-w-0 flex-1" title={p.labels.mastery}>
        <div className="h-1.5 overflow-hidden rounded-full bg-surface-2">
          <div className={`h-full rounded-full ${color}`} style={{ width: `${Math.max(p.mastery, 2)}%` }} />
        </div>
      </div>
      <span className="num w-12 text-right text-xs text-muted">{p.n ? `${p.mastery}/100` : "–"}</span>
      {p.due > 0 && (
        <Link href={p.reviewHref} className="btn-ghost btn-sm" title={p.labels.review}><RotateCcw size={14} className="text-accent" /><span className="num">{p.due}</span></Link>
      )}
      <Link href={p.href} className="btn btn-sm"><Play size={14} />{p.labels.practise}</Link>
    </div>
  );
}
