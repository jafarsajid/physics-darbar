"use client";

import { useMemo, useOptimistic, useState, useTransition } from "react";
import { ArrowDown, ArrowUp, BookOpen, Check, Paperclip, PenLine, Plus, Search, Shuffle, Sparkles, X } from "lucide-react";
import MathText from "@/components/MathText";
import SlideOver from "@/components/ui/SlideOver";
import ChipSelect from "@/components/ui/ChipSelect";
import { EmptyState } from "@/components/ui/basics";
import { useToast } from "@/components/ui/Toast";
import { OPTION_LABEL, num, translator, type Key, type Lang } from "@/lib/i18n/dict";
import { addQuestions, addRandom, removeQuizQuestion, reorderQuiz, writeQuestion } from "../actions";

export type EQuestion = {
  id: string; body: string; options: { key: string; text: string }[]; lang: "bn" | "en"; chapter_id: string | null;
  standard: string; draft: boolean; source: string; correct: string | null; explanation: string | null;
};
type Chapter = { id: string; label: string };
type Tab = "bank" | "ai" | "write";

const STD_KEY: Record<string, Key> = { board: "std.board", admission: "std.admission", csca: "std.csca" };

export default function QuizEditor({ lang, quizId, items, bank, chapters, qLang, standard, context }: {
  lang: Lang; quizId: string; items: EQuestion[]; bank: EQuestion[]; chapters: Chapter[];
  qLang: "bn" | "en"; standard: string; context: string[];
}) {
  const t = translator(lang);
  const toast = useToast();
  const [, start] = useTransition();
  const [mobileAdd, setMobileAdd] = useState(false);

  // Instant feedback while the server saves
  const [list, setList] = useOptimistic(items);
  const inQuiz = useMemo(() => new Set(list.map((q) => q.id)), [list]);

  const move = (i: number, dir: -1 | 1) => {
    const j = i + dir;
    if (j < 0 || j >= list.length) return;
    const next = [...list];
    [next[i], next[j]] = [next[j], next[i]];
    start(async () => { setList(next); await reorderQuiz(quizId, next.map((q) => q.id)); });
  };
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
    <AddPanel lang={lang} quizId={quizId} bank={bank} inQuiz={inQuiz} onAdd={add} onRemove={remove}
      chapters={chapters} qLang={qLang} standard={standard} context={context} />
  );

  return (
    <div className="grid gap-6 lg:grid-cols-[minmax(0,1fr)_420px]">
      {/* The quiz itself */}
      <section className="min-w-0 space-y-3">
        {list.length === 0 ? (
          <EmptyState icon={<Plus size={26} />} title={t("qb.emptyQuiz")} body={t("qb.emptyQuizBody")}
            action={<button type="button" className="btn lg:hidden" onClick={() => setMobileAdd(true)}><Plus size={18} />{t("qb.addQuestions")}</button>} />
        ) : (
          <ol className="space-y-3">
            {list.map((q, i) => <QuestionCard key={q.id} q={q} n={i + 1} lang={lang} first={i === 0} last={i === list.length - 1}
              onUp={() => move(i, -1)} onDown={() => move(i, 1)} onRemove={() => remove(q)} />)}
          </ol>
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
      <div className="lg:hidden">
        <SlideOver open={mobileAdd} onClose={() => setMobileAdd(false)} title={t("qb.addQuestions")} size="lg" closeLabel={t("shell.close")}>
          <div className="-mx-5 -my-4 flex min-h-[60dvh] flex-col">{panel}</div>
        </SlideOver>
      </div>
    </div>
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
          <button type="button" className="icon-btn" aria-label={t("qb.up")} disabled={first} onClick={onUp}><ArrowUp size={17} /></button>
          <button type="button" className="icon-btn" aria-label={t("qb.down")} disabled={last} onClick={onDown}><ArrowDown size={17} /></button>
          <button type="button" className="icon-btn hover:!text-danger" aria-label={t("common.remove")} onClick={onRemove}><X size={17} /></button>
        </div>
      </div>
    </li>
  );
}

// ───────────────────────── add panel

function AddPanel({ lang, quizId, bank, inQuiz, onAdd, onRemove, chapters, qLang, standard, context }: {
  lang: Lang; quizId: string; bank: EQuestion[]; inQuiz: Set<string>; onAdd: (q: EQuestion) => void; onRemove: (q: EQuestion) => void;
  chapters: Chapter[]; qLang: "bn" | "en"; standard: string; context: string[];
}) {
  const t = translator(lang);
  const [tab, setTab] = useState<Tab>("bank");
  const tabs: { key: Tab; label: string; icon: typeof BookOpen }[] = [
    { key: "bank", label: t("qb.bank"), icon: BookOpen },
    { key: "ai", label: t("qb.ai"), icon: Sparkles },
    { key: "write", label: t("qb.write"), icon: PenLine },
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
        {tab === "bank" && <BankTab lang={lang} quizId={quizId} bank={bank} inQuiz={inQuiz} onAdd={onAdd} onRemove={onRemove} />}
        {tab === "ai" && <AiTab lang={lang} context={context} />}
        {tab === "write" && <WriteTab lang={lang} quizId={quizId} chapters={chapters} qLang={qLang} standard={standard} />}
      </div>
    </>
  );
}

function BankTab({ lang, quizId, bank, inQuiz, onAdd, onRemove }: {
  lang: Lang; quizId: string; bank: EQuestion[]; inQuiz: Set<string>; onAdd: (q: EQuestion) => void; onRemove: (q: EQuestion) => void;
}) {
  const t = translator(lang);
  const toast = useToast();
  const [pending, start] = useTransition();
  const [q, setQ] = useState("");
  const [std, setStd] = useState("all");
  const [n, setN] = useState("");
  const stds = [...new Set(bank.map((b) => b.standard))];

  const shown = useMemo(() => {
    const needle = q.trim().toLowerCase();
    return bank.filter((b) => (std === "all" || b.standard === std) && (!needle || b.body.toLowerCase().includes(needle)));
  }, [bank, q, std]);

  if (bank.length === 0) return <p className="p-5 text-sm text-muted">{t("qb.bankEmpty")}</p>;

  return (
    <div className="space-y-3 p-4">
      {/* Add N at random — any number */}
      <form className="flex items-center gap-2 rounded-[var(--radius-control)] bg-surface-2 p-2" onSubmit={(e) => {
        e.preventDefault();
        const count = Math.floor(Number(n));
        if (!count) return;
        start(async () => {
          const r = await addRandom(quizId, count, std === "all" ? null : std);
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

function AiTab({ lang, context }: { lang: Lang; context: string[] }) {
  const t = translator(lang);
  return (
    <div className="space-y-3 p-4">
      <div className="flex flex-wrap gap-1.5">
        {context.map((c) => <span key={c} className="chip !min-h-[28px] !py-0 text-xs" data-active="true">{c}</span>)}
      </div>
      <textarea rows={5} className="input" placeholder={t("qb.aiPh")} />
      <div className="flex items-center gap-2">
        <button type="button" className="btn-ghost btn-sm" disabled><Paperclip size={15} />{t("qb.attach")}</button>
        <span className="flex-1" />
        <button type="button" className="btn btn-sm" disabled><Sparkles size={15} />{t("qb.aiGo")}</button>
      </div>
      <p className="rounded-[var(--radius-control)] border border-dashed border-border p-3 text-sm text-muted">{t("qb.aiSoon")}</p>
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
