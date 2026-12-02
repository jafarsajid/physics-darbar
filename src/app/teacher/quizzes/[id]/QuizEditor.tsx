"use client";

import { useMemo, useOptimistic, useState, useTransition } from "react";
import { ArrowDown, ArrowUp, BookOpen, Check, ChevronDown, FileText, Loader2, Paperclip, Pencil, PenLine, Plus, Search, Shuffle, Sparkles, X } from "lucide-react";
import MathText from "@/components/MathText";
import SlideOver from "@/components/ui/SlideOver";
import ChipSelect from "@/components/ui/ChipSelect";
import { EmptyState } from "@/components/ui/basics";
import { useToast } from "@/components/ui/Toast";
import { OPTION_LABEL, num, translator, type Key, type Lang } from "@/lib/i18n/dict";
import { addFromEngine, addQuestions, addRandom, removeQuizQuestion, reorderQuiz, writeQuestion } from "../actions";
import { generateForQuiz, saveAiQuestions, type AiDraft } from "../ai-actions";
import { addCqToQuiz, removeCqFromQuiz, saveCq } from "../cq-actions";
import { generateCqForQuiz, type CqAiDraft } from "../cq-ai-actions";
import { partLabel } from "@/lib/fmt";
import { toBlocks, type Block } from "@/lib/blocks";
import CqForm, { type CqDraft } from "./CqForm";
import VoiceButton from "@/components/ui/VoiceButton";

export type EQuestion = {
  id: string; body: string; options: { key: string; text: string }[]; lang: "bn" | "en"; chapter_id: string | null;
  topic_id?: string | null; engine?: boolean;
  standard: string; draft: boolean; source: string; correct: string | null; explanation: string | null;
  format: "mcq" | "cq"; stem_id: string | null; part: string | null; marks: number; answer: string | null;
  stems: { id: string; body: string; image_path: string | null; image_url: string | null } | null;
};
type Chapter = { id: string; label: string };
type Tab = "cq" | "bank" | "ai" | "write";

const STD_KEY: Record<string, Key> = { board: "std.board", admission: "std.admission", csca: "std.csca" };

export default function QuizEditor({ lang, quizId, kind, items, bank, chapters, qLang, standard, context, topics = [] }: {
  lang: Lang; quizId: string; kind: string; items: EQuestion[]; bank: EQuestion[]; chapters: Chapter[];
  qLang: "bn" | "en"; standard: string; context: string[]; topics?: { id: string; label: string }[];
}) {
  const t = translator(lang);
  const toast = useToast();
  const [, start] = useTransition();
  const [mobileAdd, setMobileAdd] = useState(false);

  // Instant feedback while the server saves
  const [list, setList] = useOptimistic(items);
  const inQuiz = useMemo(() => new Set(list.map((q) => q.id)), [list]);

  const blocks = useMemo(() => toBlocks(list), [list]);
  const [editing, setEditing] = useState<CqDraft | null>(null);
  const flat = (bs: Block<EQuestion>[]) => bs.flatMap((b) => (b.kind === "cq" ? b.parts : [b.q]));
  const move = (i: number, dir: -1 | 1) => {
    const j = i + dir;
    if (j < 0 || j >= blocks.length) return;
    const next = [...blocks];
    [next[i], next[j]] = [next[j], next[i]];
    const nl = flat(next);
    start(async () => { setList(nl); await reorderQuiz(quizId, nl.map((q) => q.id)); });
  };
  const removeCq = (stemId: string) => {
    start(async () => {
      setList(list.filter((x) => x.stem_id !== stemId));
      await removeCqFromQuiz(quizId, stemId);
      toast(t("qb.removed"), { undoLabel: t("shell.undo"), undo: () => start(async () => { await addCqToQuiz(quizId, stemId); }) });
    });
  };
  const edit = (b: Extract<Block<EQuestion>, { kind: "cq" }>) => setEditing({
    stemId: b.key, chapter_id: b.parts[0].chapter_id ?? chapters[0]?.id ?? "", stem: b.stem?.body ?? "",
    imageUrl: b.parts[0].stems?.image_url ?? null, standard: b.parts[0].standard,
    parts: b.parts.map((p) => ({ id: p.id, body: p.body, marks: String(p.marks), answer: p.answer ?? "" })),
  });
  const remove = (q: EQuestion) => {
    start(async () => {
      setList(list.filter((x) => x.id !== q.id));
      await removeQuizQuestion(quizId, q.id);
      toast(t("qb.removed"), { undoLabel: t("shell.undo"), undo: () => start(async () => { await addQuestions(quizId, [q.id]); }) });
    });
  };
  const add = (q: EQuestion) => {
    start(async () => {
      setList([...list, { ...q, draft: false }]);
      await addQuestions(quizId, [q.id], q.draft);
    });
  };

  const panel = (
    <AddPanel lang={lang} quizId={quizId} exam={kind === "exam"} bank={bank} inQuiz={inQuiz} onAdd={add} onRemove={remove}
      chapters={chapters} qLang={qLang} standard={standard} context={context} topics={topics} />
  );

  return (
    <div className="grid gap-6 lg:grid-cols-[minmax(0,1fr)_420px]">
      {/* The quiz itself */}
      <section className="min-w-0 space-y-3">
        {list.length === 0 ? (
          <EmptyState icon={<Plus size={26} />} title={t("qb.emptyQuiz")}
            action={<button type="button" className="btn lg:hidden" onClick={() => setMobileAdd(true)}><Plus size={18} />{t("qb.addQuestions")}</button>} />
        ) : (
          <>
            {kind === "exam" && <ExamSummary blocks={blocks} lang={lang} />}
            <ol className="space-y-3">
              {blocks.map((b, i) => b.kind === "cq"
                ? <CqCard key={b.key} b={b} n={i + 1} lang={lang} first={i === 0} last={i === blocks.length - 1}
                    onUp={() => move(i, -1)} onDown={() => move(i, 1)} onRemove={() => removeCq(b.key)} onEdit={() => edit(b)} />
                : <QuestionCard key={b.key} q={b.q} n={i + 1} lang={lang} first={i === 0} last={i === blocks.length - 1}
                    onUp={() => move(i, -1)} onDown={() => move(i, 1)} onRemove={() => remove(b.q)} />)}
            </ol>
          </>
        )}
      </section>

      {/* Desktop: panel stays beside the list */}
      <aside className="hidden lg:block">
        <div className="card sticky top-20 flex max-h-[calc(100dvh-6rem)] flex-col overflow-hidden">{panel}</div>
      </aside>

      {/* Phone: floating button opens the same panel as a sheet */}
      {list.length > 0 && (
        <button type="button" onClick={() => setMobileAdd(true)}
          className="btn fixed bottom-20 right-4 z-20 rounded-full shadow-[var(--shadow)] lg:hidden">
          <Plus size={18} />{t("qb.addQuestions")}
        </button>
      )}
      <SlideOver open={!!editing} onClose={() => setEditing(null)} title={t("cq.edit")} size="lg" closeLabel={t("shell.close")}>
        {editing && (
          <div className="-mx-5 -my-4">
            <CqForm key={editing.stemId} lang={lang} quizId={quizId} chapters={chapters} qLang={qLang} standard={standard}
              initial={editing} onDone={() => setEditing(null)} />
          </div>
        )}
      </SlideOver>
      <div className="lg:hidden">
        <SlideOver open={mobileAdd} onClose={() => setMobileAdd(false)} title={t("qb.addQuestions")} size="lg" closeLabel={t("shell.close")}>
          <div className="-mx-5 -my-4 flex min-h-[60dvh] flex-col">{panel}</div>
        </SlideOver>
      </div>
    </div>
  );
}

function ExamSummary({ blocks, lang }: { blocks: Block<EQuestion>[]; lang: Lang }) {
  const t = translator(lang);
  const cq = blocks.filter((b) => b.kind === "cq").length;
  const mcq = blocks.length - cq;
  const marks = blocks.reduce((n, b) => n + (b.kind === "cq" ? b.parts.reduce((m, p) => m + p.marks, 0) : 1), 0);
  return (
    <p className="t-small mb-3 flex flex-wrap gap-x-4 text-muted">
      {cq > 0 && <span>{t("cq.cq")} <b className="num text-text">{num(cq, lang)}</b></span>}
      {mcq > 0 && <span>{t("cq.mcq")} <b className="num text-text">{num(mcq, lang)}</b></span>}
      <span>{t("cq.total")} <b className="num text-text">{num(marks, lang)}</b></span>
    </p>
  );
}

function CqCard({ b, n, lang, first, last, onUp, onDown, onRemove, onEdit }: {
  b: Extract<Block<EQuestion>, { kind: "cq" }>; n: number; lang: Lang; first: boolean; last: boolean;
  onUp: () => void; onDown: () => void; onRemove: () => void; onEdit: () => void;
}) {
  const t = translator(lang);
  const [open, setOpen] = useState(false);
  const total = b.parts.reduce((m, p) => m + p.marks, 0);
  const img = b.parts[0].stems?.image_url;
  return (
    <li className="card anim-fade p-4">
      <div className="flex gap-3">
        <span className="num flex h-7 w-7 flex-none items-center justify-center rounded-full bg-accent-soft text-xs text-accent">{num(n, lang)}</span>
        <div className="min-w-0 flex-1 space-y-3">
          <div className="flex flex-wrap items-center gap-2 text-xs text-muted">
            <span className="rounded-full bg-accent-soft px-2 leading-6 text-accent"><FileText size={12} className="mr-1 inline" />{t("cq.cq")}</span>
            <span className="num">{num(total, lang)} {t("cq.marksUnit")}</span>
          </div>
          {b.stem?.body && <MathText text={b.stem.body} className="leading-relaxed" />}
          {/* eslint-disable-next-line @next/next/no-img-element */}
          {img && <img src={img} alt="" className="max-h-64 rounded-lg border border-border" />}
          <ol className="space-y-1.5">
            {b.parts.map((p) => (
              <li key={p.id} className="flex gap-2 text-sm">
                <span className="font-semibold text-accent">{p.part}.</span>
                <MathText text={p.body} className="min-w-0 flex-1" />
                <span className="num flex-none text-xs text-muted">{num(p.marks, lang)}</span>
              </li>
            ))}
          </ol>
          {b.parts.some((p) => p.answer) && (
            <button type="button" className="btn-quiet btn-sm -ml-2" onClick={() => setOpen(!open)} aria-expanded={open}>
              <ChevronDown size={15} className={open ? "rotate-180" : ""} />{t("cq.answers")}
            </button>
          )}
          {open && (
            <div className="space-y-2 rounded-[var(--radius-control)] bg-surface-2 p-3 text-sm">
              {b.parts.filter((p) => p.answer).map((p) => (
                <div key={p.id} className="flex gap-2"><span className="font-semibold text-ok">{p.part}.</span><MathText text={p.answer!} className="min-w-0 flex-1" /></div>
              ))}
            </div>
          )}
        </div>
        <div className="-mr-2 -mt-2 flex flex-none flex-col">
          <button type="button" className="icon-btn" aria-label={t("common.edit")} title={t("common.edit")} onClick={onEdit}><Pencil size={16} /></button>
          <button type="button" className="icon-btn" aria-label={t("qb.up")} title={t("qb.up")} disabled={first} onClick={onUp}><ArrowUp size={17} /></button>
          <button type="button" className="icon-btn" aria-label={t("qb.down")} title={t("qb.down")} disabled={last} onClick={onDown}><ArrowDown size={17} /></button>
          <button type="button" className="icon-btn hover:!text-danger" aria-label={t("common.remove")} title={t("common.remove")} onClick={onRemove}><X size={17} /></button>
        </div>
      </div>
    </li>
  );
}

function QuestionCard({ q, n, lang, first, last, onUp, onDown, onRemove }: {
  q: EQuestion; n: number; lang: Lang; first: boolean; last: boolean; onUp: () => void; onDown: () => void; onRemove: () => void;
}) {
  const t = translator(lang);
  const L = OPTION_LABEL[q.lang];
  return (
    <li className="card anim-fade p-4">
      <div className="flex gap-3">
        <span className="num flex h-7 w-7 flex-none items-center justify-center rounded-full bg-surface-2 text-xs">{num(n, lang)}</span>
        <div className="min-w-0 flex-1 space-y-2">
          <MathText text={q.body} className="font-medium leading-relaxed" />
          <div className="grid gap-x-4 gap-y-1 text-sm sm:grid-cols-2">
            {q.options.map((o) => (
              <div key={o.key} className={`flex gap-2 ${o.key === q.correct ? "font-medium text-ok" : "text-muted"}`}>
                <span>{L[o.key]}.</span><MathText text={o.text} />{o.key === q.correct && <Check size={14} className="mt-1 flex-none" />}
              </div>
            ))}
          </div>
          <div className="flex flex-wrap items-center gap-2 text-xs text-muted">
            <span className="rounded-full bg-surface-2 px-2 leading-6">{t(STD_KEY[q.standard] ?? "std.board")}</span>
            {q.source && <span>{q.source}</span>}
          </div>
        </div>
        <div className="-mr-2 -mt-2 flex flex-none flex-col">
          <button type="button" className="icon-btn" aria-label={t("qb.up")} title={t("qb.up")} disabled={first} onClick={onUp}><ArrowUp size={17} /></button>
          <button type="button" className="icon-btn" aria-label={t("qb.down")} title={t("qb.down")} disabled={last} onClick={onDown}><ArrowDown size={17} /></button>
          <button type="button" className="icon-btn hover:!text-danger" aria-label={t("common.remove")} title={t("common.remove")} onClick={onRemove}><X size={17} /></button>
        </div>
      </div>
    </li>
  );
}

// ───────────────────────── add panel

function AddPanel({ lang, quizId, exam, bank, inQuiz, onAdd, onRemove, chapters, qLang, standard, context, topics }: {
  lang: Lang; quizId: string; exam: boolean; bank: EQuestion[]; inQuiz: Set<string>; onAdd: (q: EQuestion) => void; onRemove: (q: EQuestion) => void;
  chapters: Chapter[]; qLang: "bn" | "en"; standard: string; context: string[]; topics: { id: string; label: string }[];
}) {
  const t = translator(lang);
  const [tab, setTab] = useState<Tab>(exam ? "cq" : "ai");
  const tabs: { key: Tab; label: string; icon: typeof BookOpen }[] = [
    ...(exam ? [{ key: "cq" as Tab, label: t("cq.cq"), icon: FileText }] : []),
    { key: "ai", label: t("qb.ai"), icon: Sparkles },
    { key: "bank", label: t("qb.bank"), icon: BookOpen },
    { key: "write", label: exam ? t("cq.writeMcq") : t("qb.write"), icon: PenLine },
  ];
  return (
    <>
      <div role="tablist" className="flex border-b border-border">
        {tabs.map((tb) => (
          <button key={tb.key} type="button" role="tab" aria-selected={tab === tb.key} onClick={() => setTab(tb.key)}
            className={`-mb-px flex min-h-[48px] flex-1 items-center justify-center gap-2 border-b-2 text-sm ${tab === tb.key ? "border-accent font-semibold" : "border-transparent text-muted hover:text-text"}`}>
            <tb.icon size={16} />{tb.label}
          </button>
        ))}
      </div>
      <div className="min-h-0 flex-1 overflow-y-auto">
        {tab === "cq" && <CqForm lang={lang} quizId={quizId} chapters={chapters} qLang={qLang} standard={standard} />}
        {tab === "bank" && <BankTab lang={lang} quizId={quizId} bank={bank} inQuiz={inQuiz} onAdd={onAdd} onRemove={onRemove} topics={topics} />}
        {tab === "ai" && <AiTab lang={lang} quizId={quizId} context={context} qLang={qLang} exam={exam} chapters={chapters} standard={standard} />}
        {tab === "write" && <WriteTab lang={lang} quizId={quizId} chapters={chapters} qLang={qLang} standard={standard} />}
      </div>
    </>
  );
}

function BankTab({ lang, quizId, bank, inQuiz, onAdd, onRemove, topics }: {
  lang: Lang; quizId: string; bank: EQuestion[]; inQuiz: Set<string>; onAdd: (q: EQuestion) => void; onRemove: (q: EQuestion) => void;
  topics: { id: string; label: string }[];
}) {
  const t = translator(lang);
  const toast = useToast();
  const [pending, start] = useTransition();
  const [q, setQ] = useState("");
  const [std, setStd] = useState("all");
  const [n, setN] = useState("");
  const [en, setEn] = useState("");
  const [tsel, setTsel] = useState<Set<string>>(new Set());
  const stds = [...new Set(bank.map((b) => b.standard))];

  const shown = useMemo(() => {
    const needle = q.trim().toLowerCase();
    return bank.filter((b) => (std === "all" || b.standard === std) && (!tsel.size || (b.topic_id && tsel.has(b.topic_id)))
      && (!needle || b.body.toLowerCase().includes(needle))).slice(0, 200);
  }, [bank, q, std, tsel]);
  const picked = tsel.size ? [...tsel] : null;

  return (
    <div className="space-y-3 p-4">
      {topics.length > 0 && (
        <div className="flex max-h-40 flex-wrap gap-1.5 overflow-y-auto">
          {topics.map((tp) => (
            <button key={tp.id} type="button" className="chip text-xs" data-active={tsel.has(tp.id)}
              onClick={() => { const s = new Set(tsel); if (s.has(tp.id)) s.delete(tp.id); else s.add(tp.id); setTsel(s); }}>{tp.label}</button>
          ))}
        </div>
      )}

      {/* Fresh questions from the question engine — new numbers every time */}
      <form className="flex items-center gap-2 rounded-[var(--radius-control)] border border-accent/50 bg-accent-soft p-2" onSubmit={(e) => {
        e.preventDefault();
        const count = Math.floor(Number(en));
        if (!count) return;
        start(async () => {
          const r = await addFromEngine(quizId, count, picked);
          toast(`${num(r.added, lang)}${t("qb.randomAdded")}${r.added < count ? ` · ${t("qb.randomShort")}` : ""}`, { tone: r.added < count ? "warn" : "ok" });
          setEn("");
        });
      }}>
        <Sparkles size={16} className="ml-1 flex-none text-accent" />
        <span className="text-sm">{t("qb.engine")}</span>
        <input type="number" min={1} inputMode="numeric" className="input num !min-h-[36px] w-20 !py-1" value={en} onChange={(e) => setEn(e.target.value)} />
        <span className="flex-1 text-sm">{t("qb.engineTail")}</span>
        <button type="submit" className="btn btn-sm" disabled={pending || !Number(en)}><Plus size={15} /></button>
      </form>

      {bank.length === 0 && <p className="text-sm text-muted">{t("qb.bankEmpty")}</p>}
      {/* Add N at random — any number */}
      <form className="flex items-center gap-2 rounded-[var(--radius-control)] bg-surface-2 p-2" onSubmit={(e) => {
        e.preventDefault();
        const count = Math.floor(Number(n));
        if (!count) return;
        start(async () => {
          const r = await addRandom(quizId, count, std === "all" ? null : std, picked);
          toast(`${num(r.added, lang)}${t("qb.randomAdded")}${r.added < count ? ` · ${t("qb.randomShort")}` : ""}`, { tone: r.added < count ? "warn" : "ok" });
          setN("");
        });
      }}>
        <Shuffle size={16} className="ml-1 flex-none text-muted" />
        <span className="text-sm">{t("qb.random")}</span>
        <input type="number" min={1} inputMode="numeric" className="input num !min-h-[36px] w-20 !py-1" value={n} onChange={(e) => setN(e.target.value)} />
        <span className="flex-1 text-sm">{t("qb.randomTail")}</span>
        <button type="submit" className="btn btn-sm" disabled={pending || !Number(n)}><Plus size={15} /></button>
      </form>

      <label className="relative block">
        <Search size={16} className="pointer-events-none absolute left-3 top-1/2 -translate-y-1/2 text-muted" />
        <input className="input pl-9" placeholder={t("qb.searchBank")} value={q} onChange={(e) => setQ(e.target.value)} />
      </label>
      {stds.length > 1 && (
        <ChipSelect value={std} onChange={(v) => setStd(v as string)}
          options={[{ value: "all", label: t("qb.allStd") }, ...stds.map((s) => ({ value: s, label: t(STD_KEY[s] ?? "std.board") }))]} />
      )}

      <ul className="space-y-2">
        {shown.map((b) => {
          const added = inQuiz.has(b.id);
          return (
            <li key={b.id} className={`rounded-[var(--radius-control)] border p-3 text-sm ${added ? "border-accent bg-accent-soft" : "border-border"}`}>
              <MathText text={b.body} className="line-clamp-3" />
              <div className="mt-2 flex flex-wrap items-center gap-2">
                <span className="rounded-full bg-surface-2 px-2 text-xs leading-6 text-muted">{t(STD_KEY[b.standard] ?? "std.board")}</span>
                {b.draft && !added && <span className="rounded-full border border-warn/60 px-2 text-xs leading-6 text-warn">{t("qb.draft")}</span>}
                {b.source && <span className="text-xs text-muted">{b.source}</span>}
                {b.engine && <span className="rounded-full border border-accent/50 px-2 text-xs leading-6 text-accent">{t("qb.engineTag")}</span>}
                <span className="flex-1" />
                {added ? (
                  <button type="button" className="btn-quiet btn-sm !text-accent" onClick={() => onRemove(b)}><Check size={15} />{t("qb.added")}</button>
                ) : (
                  <button type="button" className="btn-ghost btn-sm" onClick={() => onAdd(b)}><Plus size={15} />{b.draft ? t("qb.approveAdd") : t("qb.add")}</button>
                )}
              </div>
            </li>
          );
        })}
      </ul>
    </div>
  );
}

function AiTab({ lang, quizId, context, qLang, exam, chapters, standard }: {
  lang: Lang; quizId: string; context: string[]; qLang: "bn" | "en"; exam: boolean; chapters: Chapter[]; standard: string;
}) {
  const t = translator(lang);
  const [mode, setMode] = useState<"cq" | "mcq">(exam ? "cq" : "mcq");
  const [cqResult, setCqResult] = useState<{ drafts: CqAiDraft[]; model: string } | null>(null);
  const toast = useToast();
  const [prompt, setPrompt] = useState("");
  const [files, setFiles] = useState<{ name: string; type: string; data: string; size: number; preview?: string }[]>([]);
  const [busy, startGen] = useTransition();
  const [saving, startSave] = useTransition();
  const [error, setError] = useState<string | null>(null);
  const [result, setResult] = useState<{ drafts: AiDraft[]; model: string } | null>(null);
  const [picked, setPicked] = useState<Set<number>>(new Set());
  const [open, setOpen] = useState<number | null>(null);
  const [dragging, setDragging] = useState(false);

  const errText = (e: string) => {
    const k = `ai.err.${e}` as Key;
    return t(k) !== k ? t(k) : `${t("ai.err.other")}: ${e}`;
  };

  /** Screenshots are shrunk in the browser (max 1600px, JPEG) so many fit in one request. */
  async function prepare(f: File) {
    if (f.type === "application/pdf") {
      const data = await new Promise<string>((res) => { const r = new FileReader(); r.onload = () => res(String(r.result).split(",")[1] ?? ""); r.readAsDataURL(f); });
      return { name: f.name, type: f.type, data, size: data.length };
    }
    const bmp = await createImageBitmap(f);
    const scale = Math.min(1, 1600 / Math.max(bmp.width, bmp.height));
    const c = document.createElement("canvas");
    c.width = Math.round(bmp.width * scale); c.height = Math.round(bmp.height * scale);
    const ctx = c.getContext("2d")!;
    ctx.fillStyle = "#fff"; ctx.fillRect(0, 0, c.width, c.height);
    ctx.drawImage(bmp, 0, 0, c.width, c.height);
    const url = c.toDataURL("image/jpeg", 0.85);
    const data = url.split(",")[1] ?? "";
    return { name: f.name || "screenshot.jpg", type: "image/jpeg", data, size: data.length, preview: url };
  }

  async function addFiles(list: FileList | File[] | null) {
    const incoming = Array.from(list ?? []).filter((f) => /^image\//.test(f.type) || f.type === "application/pdf");
    if (!incoming.length) return;
    const room = 8 - files.length;
    const ready = await Promise.all(incoming.slice(0, room).map(prepare));
    const next = [...files, ...ready];
    if (next.reduce((n, f) => n + f.size, 0) > 4_200_000) { toast(t("ai.fileTooBig"), { tone: "warn" }); return; }
    setFiles(next);
  }

  function generate() {
    setError(null);
    if (mode === "cq") {
      startGen(async () => {
        const r = await generateCqForQuiz(quizId, prompt, files.map(({ name, type, data }) => ({ name, type, data })));
        if (!r.ok) { setError(errText(r.error)); return; }
        setCqResult({ drafts: r.drafts, model: r.model });
      });
      return;
    }
    startGen(async () => {
      const r = await generateForQuiz(quizId, prompt, files.map(({ name, type, data }) => ({ name, type, data })));
      if (!r.ok) { setError(errText(r.error)); return; }
      if (r.bank) {
        toast(lang === "bn" ? `ব্যাংক থেকে ${num(r.bank.added, lang)}টা প্রশ্ন যোগ হয়েছে${r.bank.added < r.bank.wanted ? ` (চাওয়া ছিল ${num(r.bank.wanted, lang)}টা)` : ""}`
          : `${r.bank.added} questions added from the bank${r.bank.added < r.bank.wanted ? ` (asked ${r.bank.wanted})` : ""}`, { tone: r.bank.added ? "ok" : "warn" });
        return;
      }
      setResult({ drafts: r.drafts, model: r.model });
      // Pre-tick everything except questions the checks flagged
      setPicked(new Set(r.drafts.map((d, i) => (d.flags.length ? -1 : i)).filter((i) => i >= 0)));
    });
  }

  function save() {
    if (!result) return;
    const chosen = result.drafts.filter((_, i) => picked.has(i));
    if (!chosen.length) return;
    startSave(async () => {
      const r = await saveAiQuestions(quizId, chosen.map((d) => ({ body: d.body, options: d.options, correct: d.correct, explanation: d.explanation, standard: d.standard, chapter_id: d.chapter_id, topic_id: d.topic_id, difficulty: d.difficulty, flags: d.flags, source: d.source })), result.model);
      if (!r.ok) { toast(r.error, { tone: "danger" }); return; }
      toast(`${num(r.added, lang)}${t("ai.added")}`);
      const left = result.drafts.filter((_, i) => !picked.has(i));
      setResult(left.length ? { ...result, drafts: left } : null);
      setPicked(new Set());
    });
  }

  const L = OPTION_LABEL[qLang];
  const shownResult = mode === "cq" ? cqResult : result;
  return (
    <div className="space-y-3 p-4">
      {exam && (
        <div role="tablist" className="grid grid-cols-2 rounded-[var(--radius-control)] bg-surface-2 p-1">
          {(["cq", "mcq"] as const).map((m) => (
            <button key={m} type="button" role="tab" aria-selected={mode === m} onClick={() => setMode(m)}
              className={`flex min-h-[36px] items-center justify-center gap-1.5 rounded-[calc(var(--radius-control)-4px)] text-sm ${mode === m ? "bg-surface font-semibold shadow-sm" : "text-muted"}`}>
              {m === "cq" ? <FileText size={15} /> : <Check size={15} />}{t(m === "cq" ? "cq.cq" : "cq.mcq")}
            </button>
          ))}
        </div>
      )}
      <div className="flex flex-wrap gap-1.5">
        {context.map((c) => <span key={c} className="chip !min-h-[28px] !py-0 text-xs" data-active="true">{c}</span>)}
      </div>
      <div className={`rounded-[var(--radius-control)] border transition-colors ${dragging ? "border-accent bg-accent-soft" : "border-border bg-surface-2"}`}
        onDragOver={(e) => { e.preventDefault(); setDragging(true); }} onDragLeave={() => setDragging(false)}
        onDrop={(e) => { e.preventDefault(); setDragging(false); addFiles(e.dataTransfer.files); }}>
        <textarea rows={4} className="block w-full resize-y bg-transparent px-3 py-2.5 outline-none" placeholder={t(mode === "cq" ? "cq.aiPh" : "qb.aiPh")} value={prompt}
          onChange={(e) => setPrompt(e.target.value)}
          onPaste={(e) => { const imgs = Array.from(e.clipboardData.files); if (imgs.length) { e.preventDefault(); addFiles(imgs); } }}
          onKeyDown={(e) => { if ((e.ctrlKey || e.metaKey) && e.key === "Enter") { e.preventDefault(); generate(); } }} />
        {files.length > 0 && (
          <div className="flex flex-wrap gap-2 px-3 pb-3">
            {files.map((f, i) => (
              <div key={i} className="relative">
                {f.preview
                  // eslint-disable-next-line @next/next/no-img-element
                  ? <img src={f.preview} alt={f.name} className="h-16 w-16 rounded-lg border border-border object-cover" />
                  : <div className="flex h-16 w-16 items-center justify-center rounded-lg border border-border text-xs text-muted">PDF</div>}
                <button type="button" aria-label="remove" onClick={() => setFiles(files.filter((_, j) => j !== i))}
                  className="absolute -right-1.5 -top-1.5 flex h-5 w-5 items-center justify-center rounded-full bg-text text-bg"><X size={12} /></button>
              </div>
            ))}
          </div>
        )}
      </div>
      {files.length === 0 && mode !== "cq" && !prompt && (
        <div className="flex flex-wrap gap-2">
          <button type="button" className="chip text-xs" onClick={() => setPrompt(lang === "bn" ? "ব্যাংক থেকে ২০টা MCQ" : "20 MCQs from the bank")}>{lang === "bn" ? "ব্যাংক থেকে ২০টা MCQ" : "20 MCQs from the bank"}</button>
          <button type="button" className="chip text-xs" onClick={() => setPrompt(lang === "bn" ? "নতুন সংখ্যায় ১০টা MCQ" : "10 fresh-number MCQs from the engine")}>{lang === "bn" ? "নতুন সংখ্যায় ১০টা" : "10 fresh-number"}</button>
        </div>
      )}
      {files.length > 0 && (
        <div className="flex flex-wrap gap-2">
          <button type="button" className="chip text-xs" onClick={() => setPrompt(t(mode === "cq" ? "cq.qExtract" : "ai.qExtract"))}>{t(mode === "cq" ? "cq.qExtract" : "ai.qExtract")}</button>
          <button type="button" className="chip text-xs" onClick={() => setPrompt(t(mode === "cq" ? "cq.qLike" : "ai.qLike"))}>{t(mode === "cq" ? "cq.qLike" : "ai.qLike")}</button>
        </div>
      )}
      <div className="flex items-center gap-2">
        <label className="btn-ghost btn-sm cursor-pointer" title={t("ai.fileHint")}>
          <Paperclip size={15} />{t("qb.attach")}
          <input type="file" hidden multiple accept="image/*,application/pdf"
            onChange={(e) => { addFiles(e.target.files); e.target.value = ""; }} />
        </label>
        <VoiceButton lang={lang} onText={(x) => setPrompt((p) => (p.trim() ? `${p.trim()} ${x}` : x))} />
        <span className="flex-1" />
        <button type="button" className="btn btn-sm" disabled={busy || (!prompt.trim() && files.length === 0)} onClick={generate}>
          {busy ? <Loader2 size={15} className="spin" /> : <Sparkles size={15} />}{shownResult ? t("ai.again") : t("qb.aiGo")}
        </button>
      </div>

      {busy && (
        <div role="status" className="space-y-2 rounded-[var(--radius-control)] bg-surface-2 p-3 text-sm text-muted">
          <div className="flex items-center gap-2"><Loader2 size={15} className="spin text-accent" />{t("ai.working")}</div>
          <div className="skeleton h-3 w-4/5" /><div className="skeleton h-3 w-3/5" />
        </div>
      )}
      {error && <p className="field-error">{error}</p>}

      {mode === "cq" && cqResult && !busy && (
        <CqDrafts lang={lang} quizId={quizId} qLang={qLang} chapters={chapters} standard={standard}
          drafts={cqResult.drafts} model={cqResult.model}
          onLeft={(left) => setCqResult(left.length ? { ...cqResult, drafts: left } : null)} />
      )}

      {mode === "mcq" && result && !busy && (
        <div className="space-y-2 pt-1">
          <div className="flex items-center gap-2">
            <span className="t-section flex-1">{t("ai.results")} · {num(result.drafts.length, lang)}</span>
            <button type="button" className="btn-quiet btn-sm" onClick={() => setPicked(picked.size === result.drafts.length ? new Set() : new Set(result.drafts.map((_, i) => i)))}>
              {picked.size === result.drafts.length ? t("ai.selectNone") : t("ai.selectAll")}
            </button>
          </div>
          <ul className="space-y-2">
            {result.drafts.map((d, i) => {
              const on = picked.has(i);
              return (
                <li key={i} className={`rounded-[var(--radius-control)] border p-3 text-sm ${on ? "border-accent bg-accent-soft" : "border-border"}`}>
                  <div className="flex gap-3">
                    <button type="button" aria-pressed={on} aria-label="pick" onClick={() => { const n = new Set(picked); if (on) n.delete(i); else n.add(i); setPicked(n); }}
                      className={`mt-0.5 flex h-6 w-6 flex-none items-center justify-center rounded-md border ${on ? "border-accent bg-accent text-accent-text" : "border-border"}`}>
                      {on && <Check size={14} strokeWidth={3} />}
                    </button>
                    <div className="min-w-0 flex-1 space-y-1.5">
                      <MathText text={d.body} />
                      <div className="grid gap-x-3 gap-y-0.5 sm:grid-cols-2">
                        {d.options.map((o, j) => {
                          const k = "abcd"[j];
                          return <div key={j} className={`flex gap-1.5 ${k === d.correct ? "font-medium text-ok" : "text-muted"}`}><span>{L[k]}.</span><MathText text={o} /></div>;
                        })}
                      </div>
                      <div className="flex flex-wrap items-center gap-1.5 text-xs">
                        <span className="rounded-full bg-surface-2 px-2 leading-6 text-muted">{t(STD_KEY[d.standard] ?? "std.board")}</span>
                        {d.source && <span className="rounded-full border border-accent/50 px-2 leading-6 text-accent">{d.source}</span>}
                        {d.check === "match" && <span className="rounded-full bg-ok/15 px-2 leading-6 text-ok">✓ {t("ai.calcOk")}</span>}
                        {d.flags.includes("CALC_MISMATCH") && <span className="rounded-full bg-danger/15 px-2 leading-6 text-danger">⚠ {t("ai.calcBad")}</span>}
                        {d.flags.includes("DUP_OPTIONS") && <span className="rounded-full bg-warn/15 px-2 leading-6 text-warn">⚠ {t("ai.dupOptions")}</span>}
                        {d.flags.includes("BAD_KEY") && <span className="rounded-full bg-warn/15 px-2 leading-6 text-warn">⚠ {t("ai.badKey")}</span>}
                        {d.explanation && (
                          <button type="button" className="text-accent hover:underline" onClick={() => setOpen(open === i ? null : i)}>{t("ai.explain")}</button>
                        )}
                      </div>
                      {open === i && d.explanation && <MathText text={d.explanation} className="rounded-[var(--radius-control)] bg-surface-2 p-2 text-muted" />}
                    </div>
                  </div>
                </li>
              );
            })}
          </ul>
          <div className="sticky bottom-0 -mx-4 border-t border-border bg-surface px-4 py-3">
            <button type="button" className="btn w-full" disabled={saving || picked.size === 0} onClick={save}>
              {saving ? <Loader2 size={16} className="spin" /> : <Plus size={16} />}{t("ai.addPicked")} ({num(picked.size, lang)})
            </button>
            <p className="t-small mt-1 text-center text-muted">{t("ai.model")}: {result.model}</p>
          </div>
        </div>
      )}
    </div>
  );
}

function CqDrafts({ lang, quizId, qLang, chapters, standard, drafts, model, onLeft }: {
  lang: Lang; quizId: string; qLang: "bn" | "en"; chapters: Chapter[]; standard: string;
  drafts: CqAiDraft[]; model: string; onLeft: (left: CqAiDraft[]) => void;
}) {
  const t = translator(lang);
  const toast = useToast();
  const [saving, start] = useTransition();
  const [picked, setPicked] = useState<Set<number>>(new Set(drafts.map((d, i) => (d.flags.length ? -1 : i)).filter((i) => i >= 0)));
  const [open, setOpen] = useState<number | null>(null);
  const [editing, setEditing] = useState<number | null>(null);

  const toDraft = (d: CqAiDraft): CqDraft => ({
    stemId: null, chapter_id: d.chapter_id, stem: d.stem, imageUrl: null, standard: d.standard, source: d.source, ai: model,
    parts: d.parts.map((p) => ({ id: null, body: p.body, marks: String(p.marks), answer: p.answer })),
  });

  function addPicked() {
    const list = drafts.filter((_, i) => picked.has(i));
    if (!list.length) return;
    start(async () => {
      let n = 0;
      for (const d of list) {
        const r = await saveCq(quizId, {
          stemId: null, chapter_id: d.chapter_id, topic_id: d.topic_id, lang: qLang, standard: d.standard, stem: d.stem, image: null, removeImage: true,
          parts: d.parts.map((p, i) => ({ id: null, label: partLabel(i, qLang), body: p.body, marks: p.marks, answer: p.answer })),
          source: d.source, ai: model,
        });
        if ("error" in r) { toast(r.error, { tone: "danger" }); break; }
        n++;
      }
      if (n) toast(`${num(n, lang)} ${t("cq.aiAdded")}`);
      const left = drafts.filter((_, i) => !picked.has(i));
      setPicked(new Set());
      onLeft(left);
    });
  }

  return (
    <div className="space-y-2 pt-1">
      <div className="flex items-center gap-2">
        <span className="t-section flex-1">{t("ai.results")} · {num(drafts.length, lang)}</span>
        <button type="button" className="btn-quiet btn-sm" onClick={() => setPicked(picked.size === drafts.length ? new Set() : new Set(drafts.map((_, i) => i)))}>
          {picked.size === drafts.length ? t("ai.selectNone") : t("ai.selectAll")}
        </button>
      </div>
      <ul className="space-y-2">
        {drafts.map((d, i) => {
          const on = picked.has(i);
          const total = d.parts.reduce((m, p) => m + p.marks, 0);
          return (
            <li key={i} className={`rounded-[var(--radius-control)] border p-3 text-sm ${on ? "border-accent bg-accent-soft" : "border-border"}`}>
              <div className="flex gap-3">
                <button type="button" aria-pressed={on} aria-label="pick" onClick={() => { const n = new Set(picked); if (on) n.delete(i); else n.add(i); setPicked(n); }}
                  className={`mt-0.5 flex h-6 w-6 flex-none items-center justify-center rounded-md border ${on ? "border-accent bg-accent text-accent-text" : "border-border"}`}>
                  {on && <Check size={14} strokeWidth={3} />}
                </button>
                <div className="min-w-0 flex-1 space-y-2">
                  {d.stem && <MathText text={d.stem} className="leading-relaxed" />}
                  <ol className="space-y-1">
                    {d.parts.map((p, j) => (
                      <li key={j} className="flex gap-1.5">
                        <span className="font-semibold text-accent">{partLabel(j, qLang)}.</span>
                        <MathText text={p.body} className="min-w-0 flex-1" />
                        <span className="num flex-none text-xs text-muted">{num(p.marks, lang)}</span>
                      </li>
                    ))}
                  </ol>
                  <div className="flex flex-wrap items-center gap-1.5 text-xs">
                    <span className="num rounded-full bg-surface-2 px-2 leading-6 text-muted">{num(total, lang)} {t("cq.marksUnit")}</span>
                    {d.source && <span className="rounded-full border border-accent/50 px-2 leading-6 text-accent">{d.source}</span>}
                    {d.parts.some((p) => p.check === "match") && !d.flags.includes("CALC_MISMATCH") && <span className="rounded-full bg-ok/15 px-2 leading-6 text-ok">✓ {t("ai.calcOk")}</span>}
                    {d.flags.includes("CALC_MISMATCH") && <span className="rounded-full bg-danger/15 px-2 leading-6 text-danger">⚠ {t("ai.calcBad")}</span>}
                    {d.figure && <span className="rounded-full bg-warn/15 px-2 leading-6 text-warn">⚠ {t("cq.needFigure")}</span>}
                    <button type="button" className="text-accent hover:underline" onClick={() => setOpen(open === i ? null : i)}>{t("cq.answers")}</button>
                    <button type="button" className="inline-flex items-center gap-1 text-accent hover:underline" onClick={() => setEditing(i)}><Pencil size={12} />{t("common.edit")}</button>
                  </div>
                  {open === i && (
                    <div className="space-y-1.5 rounded-[var(--radius-control)] bg-surface-2 p-2">
                      {d.parts.map((p, j) => p.answer && (
                        <div key={j} className="flex gap-1.5">
                          <span className={`font-semibold ${p.check === "mismatch" ? "text-danger" : "text-ok"}`}>{partLabel(j, qLang)}.</span>
                          <MathText text={p.answer} className="min-w-0 flex-1 text-muted" />
                        </div>
                      ))}
                    </div>
                  )}
                </div>
              </div>
            </li>
          );
        })}
      </ul>
      <div className="sticky bottom-0 -mx-4 border-t border-border bg-surface px-4 py-3">
        <button type="button" className="btn w-full" disabled={saving || picked.size === 0} onClick={addPicked}>
          {saving ? <Loader2 size={16} className="spin" /> : <Plus size={16} />}{t("ai.addPicked")} ({num(picked.size, lang)})
        </button>
        <p className="t-small mt-1 text-center text-muted">{t("ai.model")}: {model}</p>
      </div>

      <SlideOver open={editing !== null} onClose={() => setEditing(null)} title={t("cq.edit")} size="lg" closeLabel={t("shell.close")}>
        {editing !== null && drafts[editing] && (
          <div className="-mx-5 -my-4">
            <CqForm key={editing} lang={lang} quizId={quizId} chapters={chapters} qLang={qLang} standard={standard}
              initial={toDraft(drafts[editing])}
              onDone={() => {
                const i = editing;
                setEditing(null);
                setPicked(new Set());
                onLeft(drafts.filter((_, j) => j !== i));
              }} />
          </div>
        )}
      </SlideOver>
    </div>
  );
}

function WriteTab({ lang, quizId, chapters, qLang, standard }: {
  lang: Lang; quizId: string; chapters: Chapter[]; qLang: "bn" | "en"; standard: string;
}) {
  const t = translator(lang);
  const toast = useToast();
  const [pending, start] = useTransition();
  const L = OPTION_LABEL[qLang];
  const [chapter, setChapter] = useState(chapters[0]?.id ?? "");
  const [body, setBody] = useState("");
  const [opts, setOpts] = useState(["", "", "", ""]);
  const [correct, setCorrect] = useState<"a" | "b" | "c" | "d" | null>(null);
  const [explanation, setExplanation] = useState("");
  const [std, setStd] = useState(standard);
  const keys = ["a", "b", "c", "d"] as const;
  const ok = chapter && body.trim() && opts.every((o) => o.trim()) && correct;

  function save() {
    if (!ok) { toast(t("qb.wNeed"), { tone: "warn" }); return; }
    start(async () => {
      const r = await writeQuestion(quizId, {
        chapter_id: chapter, body, options: opts, correct: correct!, explanation: explanation || null,
        standard: std as "board", lang: qLang,
      });
      if ("error" in r) { toast(r.error ?? "error", { tone: "danger" }); return; }
      toast(t("qb.wSaved"));
      setBody(""); setOpts(["", "", "", ""]); setCorrect(null); setExplanation("");
    });
  }

  return (
    <form className="space-y-4 p-4" onSubmit={(e) => { e.preventDefault(); save(); }}
      onKeyDown={(e) => { if ((e.ctrlKey || e.metaKey) && e.key === "Enter") { e.preventDefault(); save(); } }}>
      {chapters.length > 1 && (
        <div>
          <label className="label" htmlFor="w-ch">{t("qb.wChapter")}</label>
          <select id="w-ch" className="input" value={chapter} onChange={(e) => setChapter(e.target.value)}>
            {chapters.map((c) => <option key={c.id} value={c.id}>{c.label}</option>)}
          </select>
        </div>
      )}
      <div>
        <label className="label" htmlFor="w-body">{t("qb.wBody")}</label>
        <textarea id="w-body" rows={3} className="input" value={body} onChange={(e) => setBody(e.target.value)} />
        {body.includes("$") && <MathText text={body} className="mt-2 rounded-[var(--radius-control)] bg-surface-2 p-2 text-sm" />}
      </div>
      <div>
        <span className="label">{t("qb.wOptions")}</span>
        <div className="space-y-2">
          {keys.map((k, i) => (
            <div key={k} className="flex items-center gap-2">
              <span className="w-5 text-center text-sm text-muted">{L[k]}</span>
              <input className="input" value={opts[i]} onChange={(e) => setOpts(opts.map((o, j) => (j === i ? e.target.value : o)))} />
              <button type="button" aria-label="correct" aria-pressed={correct === k} onClick={() => setCorrect(k)}
                className={`flex h-11 w-11 flex-none items-center justify-center rounded-[var(--radius-control)] border ${correct === k ? "border-ok bg-ok/15 text-ok" : "border-border text-muted hover:border-muted"}`}>
                <Check size={18} strokeWidth={correct === k ? 3 : 2} />
              </button>
            </div>
          ))}
        </div>
      </div>
      <div>
        <label className="label" htmlFor="w-ex">{t("qb.wExplain")}</label>
        <textarea id="w-ex" rows={2} className="input" value={explanation} onChange={(e) => setExplanation(e.target.value)} />
      </div>
      <div>
        <span className="label">{t("qb.wStd")}</span>
        <ChipSelect value={std} onChange={(v) => setStd(v as string)}
          options={(["board", "admission", "csca"] as const).map((s) => ({ value: s, label: t(STD_KEY[s]) }))} />
      </div>
      <button type="submit" className="btn w-full" disabled={pending}><Plus size={17} />{t("qb.wSave")}</button>
      <p className="t-small text-center text-muted">Ctrl + Enter</p>
    </form>
  );
}
