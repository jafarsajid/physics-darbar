"use client";

import { useCallback, useEffect, useRef, useState, useTransition } from "react";
import { Camera, Check, Images, Loader2, RotateCcw, Send, Timer, X } from "lucide-react";
import { num, translator, type Lang } from "@/lib/i18n/dict";
import { shrinkImage } from "@/lib/client/shrink";
import { deleteScriptPage, submitExam, uploadScriptPage } from "../actions";

type CqBlock = { kind: "cq"; key: string; stemHtml: string; image: string | null; parts: { id: string; label: string; html: string; marks: number }[] };
type McqBlock = { kind: "mcq"; key: string; id: string; html: string; options: { key: string; label: string; html: string }[] };
type Page = { local: string; id?: string; url?: string; preview: string; state: "up" | "ok" | "err"; data?: string };

const UPLOAD_GRACE_MS = 20 * 60_000;
const mmss = (ms: number) => {
  const s = Math.max(0, Math.floor(ms / 1000));
  const h = Math.floor(s / 3600);
  const m = Math.floor((s % 3600) / 60);
  return `${h ? `${h}:` : ""}${String(m).padStart(2, "0")}:${String(s % 60).padStart(2, "0")}`;
};

/** Paper-style exam: read everything on one page, write on paper, photograph the pages, submit. */
export default function ExamRunner({ title, attemptId, blocks, endsAt, pages: initialPages, lang }: {
  title: string; attemptId: string; blocks: (CqBlock | McqBlock)[]; endsAt: number | null;
  pages: { id: string; url: string }[]; lang: Lang;
}) {
  const t = translator(lang);
  const storeKey = `pd-exam-${attemptId}`;
  const [pages, setPages] = useState<Page[]>(initialPages.map((p) => ({ local: p.id, id: p.id, url: p.url, preview: p.url, state: "ok" })));
  const [chosen, setChosen] = useState<Record<string, string>>({});
  const [now, setNow] = useState(Date.now());
  const [view, setView] = useState<string | null>(null);
  const [pending, start] = useTransition();
  const submitted = useRef(false);
  const queue = useRef(Promise.resolve());

  const mcqs = blocks.filter((b): b is McqBlock => b.kind === "mcq");
  const cqs = blocks.filter((b): b is CqBlock => b.kind === "cq");
  const total = cqs.reduce((n, b) => n + b.parts.reduce((m, p) => m + p.marks, 0), 0) + mcqs.length;
  const timeUp = endsAt !== null && now >= endsAt;
  const uploadEnds = endsAt !== null ? endsAt + UPLOAD_GRACE_MS : null;
  const uploading = pages.some((p) => p.state === "up");

  useEffect(() => {
    try { const s = JSON.parse(localStorage.getItem(storeKey) ?? "null"); if (s) setChosen(s); } catch {}
  }, [storeKey]);
  useEffect(() => {
    if (!endsAt) return;
    const id = setInterval(() => setNow(Date.now()), 1000);
    return () => clearInterval(id);
  }, [endsAt]);

  const submit = useCallback(() => {
    if (submitted.current) return;
    submitted.current = true;
    start(async () => {
      try { localStorage.removeItem(storeKey); } catch {}
      await submitExam(attemptId, mcqs.map((q) => ({ questionId: q.id, chosen: chosen[q.id] ?? null, timeMs: 0 })));
    });
  }, [attemptId, chosen, mcqs, storeKey]);

  // Upload window over: hand in whatever is there
  useEffect(() => { if (uploadEnds && now >= uploadEnds && !uploading) submit(); }, [now, uploadEnds, uploading, submit]);

  function pick(qid: string, key: string) {
    if (timeUp) return;
    const next = { ...chosen, [qid]: key };
    setChosen(next);
    try { localStorage.setItem(storeKey, JSON.stringify(next)); } catch {}
  }

  const upload = (local: string, data: string) => {
    queue.current = queue.current.then(async () => {
      try {
        const r = await uploadScriptPage(attemptId, data);
        if ("error" in r) throw new Error(r.error);
        setPages((ps) => ps.map((p) => (p.local === local ? { ...p, id: r.id, url: r.url, state: "ok", data: undefined } : p)));
      } catch {
        setPages((ps) => ps.map((p) => (p.local === local ? { ...p, state: "err" } : p)));
      }
    });
  };

  async function addFiles(list: FileList | null) {
    const files = Array.from(list ?? []).filter((f) => f.type.startsWith("image/"));
    for (const f of files) {
      const r = await shrinkImage(f, 2000, 0.8);
      const local = `${Date.now()}-${Math.random()}`;
      setPages((ps) => [...ps, { local, preview: r.preview, state: "up", data: r.data }]);
      upload(local, r.data);
    }
  }

  function retry(p: Page) {
    if (!p.data) return;
    setPages((ps) => ps.map((x) => (x.local === p.local ? { ...x, state: "up" } : x)));
    upload(p.local, p.data);
  }

  function removePage(p: Page) {
    setPages((ps) => ps.filter((x) => x.local !== p.local));
    if (p.id) deleteScriptPage(attemptId, p.id);
  }

  function trySubmit() {
    const done = pages.filter((p) => p.state === "ok").length;
    const missing = mcqs.length - Object.keys(chosen).length;
    const warn = [cqs.length && done === 0 ? t("ex.noPages") : "", missing > 0 ? `${num(missing, lang)}${t("s.unanswered")}` : ""].filter(Boolean).join("\n");
    if (!warn || confirm(warn)) submit();
  }

  let qn = 0;
  return (
    <div className="mx-auto max-w-2xl space-y-4 pb-28">
      <div className="sticky top-14 z-10 -mx-4 md:top-16 flex items-center gap-3 border-b border-border bg-bg/95 px-4 py-2 backdrop-blur">
        <div className="min-w-0 flex-1">
          <h1 className="truncate font-semibold">{title}</h1>
          <p className="t-small text-muted">{t("cq.total")} <span className="num">{num(total, lang)}</span></p>
        </div>
        {endsAt !== null && (
          <div className={`num flex items-center gap-1.5 rounded-lg px-3 py-1 font-mono ${timeUp ? "bg-warn/20 text-warn" : endsAt - now < 5 * 60_000 ? "bg-danger text-white" : "bg-surface-2"}`}>
            <Timer size={16} />{timeUp ? mmss((uploadEnds ?? now) - now) : mmss(endsAt - now)}
          </div>
        )}
      </div>

      {timeUp && (
        <div role="alert" className="card border-warn/60 p-3 text-sm">
          <b>{t("ex.timeUp")}</b> {t("ex.uploadNow")}
        </div>
      )}

      {cqs.map((b) => {
        qn++;
        return (
          <section key={b.key} className="card space-y-3 p-4">
            <div className="flex items-center gap-2">
              <span className="num flex h-7 w-7 items-center justify-center rounded-full bg-accent-soft text-sm font-semibold text-accent">{num(qn, lang)}</span>
              <span className="t-small text-muted"><span className="num">{num(b.parts.reduce((m, p) => m + p.marks, 0), lang)}</span> {t("cq.marksUnit")}</span>
            </div>
            {b.stemHtml && <div className="leading-relaxed" dangerouslySetInnerHTML={{ __html: b.stemHtml }} />}
            {b.image && (
              <button type="button" onClick={() => setView(b.image)} className="block">
                {/* eslint-disable-next-line @next/next/no-img-element */}
                <img src={b.image} alt="" className="max-h-72 rounded-lg border border-border" />
              </button>
            )}
            <ol className="space-y-2">
              {b.parts.map((p) => (
                <li key={p.id} className="flex gap-2">
                  <span className="font-semibold text-accent">{p.label}.</span>
                  <div className="min-w-0 flex-1" dangerouslySetInnerHTML={{ __html: p.html }} />
                  <span className="num flex-none text-sm text-muted">{num(p.marks, lang)}</span>
                </li>
              ))}
            </ol>
          </section>
        );
      })}

      {mcqs.length > 0 && (
        <section className="space-y-3">
          {cqs.length > 0 && <h2 className="t-section">{t("cq.mcq")}</h2>}
          {mcqs.map((q) => {
            qn++;
            return (
              <div key={q.key} className="card space-y-3 p-4">
                <div className="flex gap-2 font-medium"><span className="text-muted">{num(qn, lang)}.</span><div dangerouslySetInnerHTML={{ __html: q.html }} /></div>
                <div className="grid gap-2 sm:grid-cols-2">
                  {q.options.map((o) => (
                    <button key={o.key} type="button" disabled={timeUp} onClick={() => pick(q.id, o.key)}
                      className={`flex gap-2 rounded-lg border p-2.5 text-left text-sm ${chosen[q.id] === o.key ? "border-accent bg-accent-soft" : "border-border hover:bg-surface-2"}`}>
                      <span className="text-muted">{o.label}.</span><span dangerouslySetInnerHTML={{ __html: o.html }} />
                    </button>
                  ))}
                </div>
              </div>
            );
          })}
        </section>
      )}

      {cqs.length > 0 && (
        <section className="card space-y-3 p-4">
          <div>
            <h2 className="font-semibold">{t("ex.script")}</h2>
            <p className="t-small text-muted">{t("ex.scriptHint")}</p>
          </div>
          <div className="grid grid-cols-2 gap-2">
            <label className="btn cursor-pointer">
              <Camera size={18} />{t("ex.camera")}
              <input type="file" hidden accept="image/*" capture="environment" onChange={(e) => { addFiles(e.target.files); e.target.value = ""; }} />
            </label>
            <label className="btn-ghost cursor-pointer">
              <Images size={18} />{t("ex.gallery")}
              <input type="file" hidden accept="image/*" multiple onChange={(e) => { addFiles(e.target.files); e.target.value = ""; }} />
            </label>
          </div>
          {pages.length > 0 && (
            <ol className="grid grid-cols-3 gap-2 sm:grid-cols-4">
              {pages.map((p, i) => (
                <li key={p.local} className="relative">
                  <button type="button" onClick={() => setView(p.url ?? p.preview)} className="block w-full">
                    {/* eslint-disable-next-line @next/next/no-img-element */}
                    <img src={p.preview} alt={`${t("ex.page")} ${i + 1}`} className={`aspect-[3/4] w-full rounded-lg border object-cover ${p.state === "err" ? "border-danger" : "border-border"}`} />
                  </button>
                  <span className="num absolute bottom-1 left-1 rounded bg-black/60 px-1.5 text-xs text-white">{num(i + 1, lang)}</span>
                  <span className="absolute bottom-1 right-1 flex h-6 w-6 items-center justify-center rounded-full bg-black/60 text-white">
                    {p.state === "up" ? <Loader2 size={14} className="spin" /> : p.state === "ok" ? <Check size={14} /> :
                      <button type="button" aria-label={t("ex.retry")} onClick={() => retry(p)}><RotateCcw size={14} /></button>}
                  </span>
                  {p.state !== "up" && (
                    <button type="button" aria-label={t("common.remove")} onClick={() => removePage(p)}
                      className="absolute -right-1.5 -top-1.5 flex h-6 w-6 items-center justify-center rounded-full bg-text text-bg"><X size={13} /></button>
                  )}
                </li>
              ))}
            </ol>
          )}
        </section>
      )}

      <div className="fixed inset-x-0 bottom-[calc(56px+env(safe-area-inset-bottom))] z-20 border-t md:bottom-0 md:left-[var(--sidebar-w)] border-border bg-bg/95 px-4 py-3 backdrop-blur">
        <div className="mx-auto flex max-w-2xl items-center gap-3">
          <span className="t-small flex-1 text-muted">
            {cqs.length > 0 && <>{t("ex.pages")} <b className="num text-text">{num(pages.filter((p) => p.state === "ok").length, lang)}</b></>}
            {uploading && <> · {t("ex.uploading")}</>}
          </span>
          <button type="button" className="btn" disabled={pending || uploading} onClick={trySubmit}>
            {pending ? <Loader2 size={17} className="spin" /> : <Send size={17} />}{pending ? t("s.submitting") : t("s.submit")}
          </button>
        </div>
      </div>

      {view && (
        <div role="dialog" aria-modal="true" className="fixed inset-0 z-50 flex items-center justify-center bg-black/90 p-2" onClick={() => setView(null)}>
          {/* eslint-disable-next-line @next/next/no-img-element */}
          <img src={view} alt="" className="max-h-full max-w-full object-contain" />
          <button type="button" aria-label={t("shell.close")} className="absolute right-3 top-3 flex h-10 w-10 items-center justify-center rounded-full bg-white/15 text-white"><X size={20} /></button>
        </div>
      )}
    </div>
  );
}
