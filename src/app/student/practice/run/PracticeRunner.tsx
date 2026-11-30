"use client";

import Link from "next/link";
import { useCallback, useEffect, useRef, useState, useTransition } from "react";
import { ArrowLeft, Check, ChevronRight, CircleHelp, Timer, X } from "lucide-react";
import { answerQuestion, nextQuestion, type Reveal, type ShownQ } from "../actions";
import Widget from "@/components/widgets/registry";

type Conf = "sure" | "unsure" | "guess";
type Text = Record<string, string>;

const TARGET = 75; // seconds per question
const fmt = (s: number) => `${Math.floor(s / 60)}:${String(s % 60).padStart(2, "0")}`;

export default function PracticeRunner({ mode, title, text, lang }: { mode: { topicId: string } | { review: true }; title: string; text: Text; lang: "bn" | "en" }) {
  const review = "review" in mode;
  const [q, setQ] = useState<ShownQ | null>(null);
  const [loading, setLoading] = useState(true);
  const [chosen, setChosen] = useState<number | null>(null);
  const [conf, setConf] = useState<Conf | null>(null);
  const [reveal, setReveal] = useState<Reveal | null>(null);
  const [score, setScore] = useState({ right: 0, total: 0 });
  const [sec, setSec] = useState(0);
  const shownAt = useRef(Date.now());
  const [pending, start] = useTransition();

  const load = useCallback(() => {
    setLoading(true); setChosen(null); setConf(null); setReveal(null);
    start(async () => {
      const next = await nextQuestion(mode);
      setQ(next); setLoading(false); shownAt.current = Date.now(); setSec(0);
    });
  // eslint-disable-next-line react-hooks/exhaustive-deps
  }, []);
  useEffect(() => { load(); }, [load]);
  useEffect(() => {
    if (reveal || !q) return;
    const id = setInterval(() => setSec(Math.floor((Date.now() - shownAt.current) / 1000)), 1000);
    return () => clearInterval(id);
  }, [q, reveal]);

  const check = () => {
    if (!q || chosen === null) return;
    const timeMs = Date.now() - shownAt.current;
    start(async () => {
      const r = await answerQuestion({ itemId: q.itemId, seed: q.seed, chosen, timeMs, confidence: conf, review });
      setReveal(r);
      setScore((s) => ({ right: s.right + (r.isCorrect ? 1 : 0), total: s.total + 1 }));
    });
  };

  const back = (
    <Link href="/student/practice" className="btn-ghost btn-sm" aria-label={text["nav.sPractice"]}><ArrowLeft size={16} /></Link>
  );

  if (!loading && !q) {
    return (
      <div className="space-y-4">
        <div className="flex items-center gap-2">{back}<h1 className="text-lg font-semibold">{title}</h1></div>
        <div className="card p-6 text-center">
          <Check className="mx-auto text-emerald-600" />
          <p className="mt-2 text-sm text-muted">{review ? text["practice.done"] : text["practice.empty"]}</p>
          {score.total > 0 && <p className="mt-1 font-medium tabular-nums">{score.right}/{score.total}</p>}
        </div>
      </div>
    );
  }

  return (
    <div className="mx-auto max-w-2xl space-y-3">
      <div className="flex items-center gap-2">
        {back}
        <h1 className="min-w-0 flex-1 truncate font-semibold">{title}</h1>
        <span className="text-sm tabular-nums text-muted">{score.right}/{score.total}</span>
        <span className={`flex items-center gap-1 rounded-full border px-2 text-sm tabular-nums ${sec > TARGET && !reveal ? "border-amber-500 text-amber-600" : "border-border text-muted"}`}>
          <Timer size={13} />{fmt(sec)}
        </span>
      </div>

      {!q ? (
        <div className="card h-48 animate-pulse" />
      ) : (
        <div className="card space-y-4 p-4">
          <div className="flex items-start gap-2">
            <span className="mt-0.5 rounded bg-surface-2 px-1.5 text-[11px] text-muted">L{q.level}</span>
            <div className="prose-q flex-1 leading-relaxed" dangerouslySetInnerHTML={{ __html: q.stemHtml }} />
          </div>

          <div className="space-y-2">
            {q.optionsHtml.map((o, i) => {
              const isAns = reveal?.correct === i, isMine = chosen === i;
              const cls = reveal
                ? isAns ? "border-emerald-600 bg-emerald-50 dark:bg-emerald-950/40"
                  : isMine ? "border-red-500 bg-red-50 dark:bg-red-950/40" : "border-border opacity-70"
                : isMine ? "border-accent bg-accent-soft" : "border-border hover:border-accent";
              return (
                <div key={i}>
                  <button type="button" disabled={!!reveal} onClick={() => setChosen(i)}
                    className={`flex w-full items-start gap-3 rounded-xl border p-3 text-left ${cls}`}>
                    <span className="grid h-6 w-6 shrink-0 place-items-center rounded-full border border-current text-xs">{"ABCD"[i]}</span>
                    <span className="flex-1" dangerouslySetInnerHTML={{ __html: o }} />
                    {reveal && isAns && <Check size={18} className="text-emerald-600" />}
                    {reveal && isMine && !isAns && <X size={18} className="text-red-500" />}
                  </button>
                  {reveal && isMine && !isAns && reveal.whyHtml[i] && (
                    <div className="mt-1 flex gap-1.5 px-3 text-sm text-red-600 dark:text-red-400">
                      <CircleHelp size={15} className="mt-0.5 shrink-0" /><span dangerouslySetInnerHTML={{ __html: reveal.whyHtml[i]! }} />
                    </div>
                  )}
                </div>
              );
            })}
          </div>

          {!reveal ? (
            <div className="flex flex-wrap items-center gap-2">
              {(["sure", "unsure", "guess"] as Conf[]).map((c) => (
                <button key={c} type="button" onClick={() => setConf(c)}
                  className={`rounded-full border px-3 py-1 text-sm ${conf === c ? "border-accent bg-accent text-accent-text" : "border-border text-muted"}`}>
                  {text[`practice.${c}`]}
                </button>
              ))}
              <button type="button" className="btn ml-auto" disabled={chosen === null || pending} onClick={check}>{text["practice.check"]}</button>
            </div>
          ) : (
            <>
              <div className="rounded-xl bg-surface-2 p-3 text-sm leading-relaxed">
                <div className="mb-1 text-xs font-medium text-muted">{text["practice.solution"]}</div>
                <div dangerouslySetInnerHTML={{ __html: reveal.solutionHtml }} />
                {reveal.conceptHtml && <div className="mt-2 border-t border-border pt-2 text-muted" dangerouslySetInnerHTML={{ __html: reveal.conceptHtml }} />}
              </div>
              {reveal.visual && <Widget name={reveal.visual.widget} params={reveal.visual.params} caption={reveal.visual.captionHtml} lang={lang} />}
              <button type="button" className="btn w-full" disabled={pending} onClick={load}>
                {text["practice.next"]}<ChevronRight size={16} />
              </button>
            </>
          )}
        </div>
      )}
    </div>
  );
}
