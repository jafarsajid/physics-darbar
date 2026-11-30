"use client";

import { withP } from "@/lib/program-cookie";
import { useState, useTransition } from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import { ArrowLeft, Check, ChevronDown, Images, ListChecks, Loader2, MessageSquare, Save, Send, ZoomIn, ZoomOut } from "lucide-react";
import { useToast } from "@/components/ui/Toast";
import { num, translator, type Lang } from "@/lib/i18n/dict";
import { gradeAttempt } from "../actions";

type Part = { id: string; label: string; html: string; max: number; answerHtml: string; marks: number | null; feedback: string };
type Blk = { key: string; stemHtml: string; image: string | null; parts: Part[] };

/** Script on the left, marks on the right (tabs on a phone). Tap a number to give marks. */
export default function Grader({ lang, attemptId, student, title, graded, pages, blocks, mcq, nextId }: {
  lang: Lang; attemptId: string; student: string; title: string; graded: boolean; pages: string[];
  blocks: Blk[]; mcq: { right: number; total: number }; nextId: string | null;
}) {
  const t = translator(lang);
  const toast = useToast();
  const router = useRouter();
  const [pending, start] = useTransition();
  const [tab, setTab] = useState<"script" | "marks">("script");
  const [zoom, setZoom] = useState(false);
  const [marks, setMarks] = useState<Record<string, number | null>>(
    Object.fromEntries(blocks.flatMap((b) => b.parts.map((p) => [p.id, p.marks]))));
  const [notes, setNotes] = useState<Record<string, string>>(
    Object.fromEntries(blocks.flatMap((b) => b.parts.map((p) => [p.id, p.feedback]))));
  const [raw, setRaw] = useState<Record<string, string>>({});
  const [noteOpen, setNoteOpen] = useState<Record<string, boolean>>({});
  const [showAns, setShowAns] = useState<Record<string, boolean>>({});

  const parts = blocks.flatMap((b) => b.parts);
  const cqMax = parts.reduce((n, p) => n + p.max, 0);
  const cqGot = parts.reduce((n, p) => n + (marks[p.id] ?? 0), 0);
  const left = parts.filter((p) => marks[p.id] === null || marks[p.id] === undefined).length;

  function save(publish: boolean) {
    if (publish && left > 0 && !confirm(`${num(left, lang)}${t("gr.leftConfirm")}`)) return;
    start(async () => {
      const r = await gradeAttempt(attemptId, parts.map((p) => ({ questionId: p.id, marks: marks[p.id] ?? (publish ? 0 : null), feedback: notes[p.id] || null })), publish);
      if ("error" in r) { toast(r.error ?? "error", { tone: "danger" }); return; }
      toast(publish ? t("gr.published") : t("gr.saved"));
      if (publish && nextId) router.push(withP(`/teacher/grade/${nextId}`));
      else router.refresh();
    });
  }

  const script = (
    <div className="space-y-3">
      {pages.length === 0 ? <p className="card p-6 text-center text-muted">{t("gr.noPages")}</p> : pages.map((src, i) => (
        <figure key={i} className="card overflow-auto p-1">
          {/* eslint-disable-next-line @next/next/no-img-element */}
          <img src={src} alt={`${t("ex.page")} ${i + 1}`} onClick={() => setZoom(!zoom)}
            className={`${zoom ? "w-[200%] max-w-none cursor-zoom-out" : "w-full cursor-zoom-in"} rounded`} />
          <figcaption className="num t-small px-2 py-1 text-muted">{t("ex.page")} {num(i + 1, lang)}</figcaption>
        </figure>
      ))}
    </div>
  );

  const marking = (
    <div className="space-y-4">
      {blocks.map((b, bi) => (
        <section key={b.key} className="card space-y-3 p-4">
          <div className="flex items-center gap-2">
            <span className="num flex h-7 w-7 items-center justify-center rounded-full bg-accent-soft text-sm font-semibold text-accent">{num(bi + 1, lang)}</span>
            <span className="num t-small text-muted">{num(b.parts.reduce((n, p) => n + (marks[p.id] ?? 0), 0), lang)}/{num(b.parts.reduce((n, p) => n + p.max, 0), lang)}</span>
          </div>
          {b.stemHtml && <details className="t-small text-muted"><summary className="cursor-pointer">{t("cq.stem")}</summary><div className="mt-1" dangerouslySetInnerHTML={{ __html: b.stemHtml }} /></details>}
          {b.parts.map((p) => {
            const m = marks[p.id];
            const steps = Array.from({ length: Math.floor(p.max) + 1 }, (_, i) => i);
            return (
              <div key={p.id} className="space-y-2 border-t border-border pt-3 first:border-0 first:pt-0">
                <div className="flex gap-2 text-sm">
                  <span className="font-semibold text-accent">{p.label}.</span>
                  <div className="min-w-0 flex-1" dangerouslySetInnerHTML={{ __html: p.html }} />
                </div>
                {p.answerHtml && (
                  <button type="button" className="btn-quiet btn-sm -ml-2" onClick={() => setShowAns({ ...showAns, [p.id]: !showAns[p.id] })}>
                    <ChevronDown size={14} className={showAns[p.id] ? "rotate-180" : ""} />{t("cq.answer")}
                  </button>
                )}
                {showAns[p.id] && <div className="rounded-[var(--radius-control)] bg-surface-2 p-2 text-sm" dangerouslySetInnerHTML={{ __html: p.answerHtml }} />}
                <div className="flex flex-wrap items-center gap-1.5">
                  {steps.map((s) => (
                    <button key={s} type="button" aria-pressed={m === s} onClick={() => { setMarks({ ...marks, [p.id]: s }); setRaw({ ...raw, [p.id]: "" }); }}
                      className={`num h-10 min-w-10 rounded-[var(--radius-control)] border px-2 text-sm font-medium ${m === s ? "border-accent bg-accent text-accent-text" : "border-border hover:bg-surface-2"}`}>
                      {num(s, lang)}
                    </button>
                  ))}
                  <input type="number" min={0} max={p.max} step="0.5" inputMode="decimal" aria-label={t("cq.marks")}
                    className={`input num !min-h-[40px] w-16 !py-1 text-center ${m !== null && m !== undefined && !Number.isInteger(m) ? "!border-accent" : ""}`}
                    placeholder={lang === "bn" ? "০.৫" : "0.5"}
                    value={raw[p.id] || (m !== null && m !== undefined && !Number.isInteger(m) ? String(m) : "")}
                    onChange={(e) => {
                      const v = e.target.value;
                      setRaw({ ...raw, [p.id]: v });
                      if (v !== "" && !Number.isNaN(Number(v))) setMarks({ ...marks, [p.id]: Math.min(p.max, Math.max(0, Number(v))) });
                    }} />
                  <span className="t-small text-muted">/ {num(p.max, lang)}</span>
                  <button type="button" className={`icon-btn ${notes[p.id] ? "!text-accent" : ""}`} aria-label={t("gr.note")} title={t("gr.note")}
                    onClick={() => setNoteOpen({ ...noteOpen, [p.id]: !noteOpen[p.id] })}><MessageSquare size={16} /></button>
                </div>
                {(noteOpen[p.id] || notes[p.id]) && (
                  <input className="input text-sm" placeholder={t("gr.notePh")} value={notes[p.id] ?? ""}
                    onChange={(e) => setNotes({ ...notes, [p.id]: e.target.value })} />
                )}
              </div>
            );
          })}
        </section>
      ))}
      {mcq.total > 0 && (
        <p className="card t-small flex items-center gap-2 p-3 text-muted"><ListChecks size={16} />{t("cq.mcq")} <b className="num text-text">{num(mcq.right, lang)}/{num(mcq.total, lang)}</b> · {t("gr.auto")}</p>
      )}
    </div>
  );

  return (
    <div className="pb-24">
      <div className="mb-4 flex items-center gap-2">
        <Link href="/teacher/grade" className="icon-btn" aria-label={t("common.back")}><ArrowLeft size={18} /></Link>
        <div className="min-w-0 flex-1">
          <h1 className="t-page truncate">{student}</h1>
          <p className="t-small truncate text-muted">{title}{graded && <> · <span className="text-ok"><Check size={13} className="inline" /> {t("gr.isPublished")}</span></>}</p>
        </div>
        <button type="button" className="icon-btn hidden lg:inline-flex" aria-label="zoom" onClick={() => setZoom(!zoom)}>{zoom ? <ZoomOut size={18} /> : <ZoomIn size={18} />}</button>
      </div>

      {/* Phone: switch between the script and the marks */}
      <div role="tablist" className="mb-3 grid grid-cols-2 rounded-[var(--radius-control)] bg-surface-2 p-1 lg:hidden">
        {([["script", t("gr.script"), Images], ["marks", t("gr.marks"), ListChecks]] as const).map(([k, label, Icon]) => (
          <button key={k} type="button" role="tab" aria-selected={tab === k} onClick={() => setTab(k)}
            className={`flex min-h-[40px] items-center justify-center gap-1.5 rounded-[calc(var(--radius-control)-4px)] text-sm ${tab === k ? "bg-surface font-semibold shadow-sm" : "text-muted"}`}>
            <Icon size={16} />{label}
          </button>
        ))}
      </div>

      <div className="grid gap-5 lg:grid-cols-2">
        <div className={`${tab === "script" ? "" : "hidden"} lg:sticky lg:top-20 lg:block lg:max-h-[calc(100dvh-7rem)] lg:overflow-y-auto`}>{script}</div>
        <div className={`${tab === "marks" ? "" : "hidden"} lg:block`}>{marking}</div>
      </div>

      <div className="fixed inset-x-0 bottom-[calc(56px+env(safe-area-inset-bottom))] z-20 border-t border-border bg-bg/95 px-4 py-3 backdrop-blur md:bottom-0 md:left-[var(--sidebar-w)]">
        <div className="mx-auto flex max-w-6xl items-center gap-2">
          <div className="min-w-0 flex-1">
            <div className="num text-lg font-bold">{num(cqGot + mcq.right, lang)}<span className="text-muted">/{num(cqMax + mcq.total, lang)}</span></div>
            {left > 0 && <div className="t-small text-warn">{num(left, lang)} {t("gr.left")}</div>}
          </div>
          <button type="button" className="btn-ghost" disabled={pending} onClick={() => save(false)} title={t("gr.saveDraft")}>
            <Save size={17} /><span className="hidden sm:inline">{t("gr.saveDraft")}</span>
          </button>
          <button type="button" className="btn" disabled={pending} onClick={() => save(true)}>
            {pending ? <Loader2 size={17} className="spin" /> : <Send size={17} />}{graded ? t("gr.update") : nextId ? t("gr.publishNext") : t("gr.publish")}
          </button>
        </div>
      </div>
    </div>
  );
}
