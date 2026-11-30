"use client";

import Link from "next/link";
import { useEffect, useMemo, useRef, useState, useTransition } from "react";
import { ArrowLeft, Check, ChevronLeft, ChevronRight, Flag, Timer, X } from "lucide-react";
import { finishMock, startMock, type Reveal, type ShownQ } from "../actions";
import Widget from "@/components/widgets/registry";

type Conf = "sure" | "unsure" | "guess";
const mmss = (s: number) => `${Math.floor(Math.max(0, s) / 60)}:${String(Math.max(0, Math.floor(s)) % 60).padStart(2, "0")}`;

/** Timed mock exam: answer in any order, submit (or time runs out), then a full review. */
export default function MockRunner({ subjectId, title, count, minutes, text, lang }: {
  subjectId: string; title: string; count: number; minutes: number; text: Record<string, string>; lang: "bn" | "en";
}) {
  const [qs, setQs] = useState<ShownQ[] | null>(null);
  const [idx, setIdx] = useState(0);
  const [chosen, setChosen] = useState<Record<number, number>>({});
  const [conf, setConf] = useState<Record<number, Conf>>({});
  const [flag, setFlag] = useState<Record<number, boolean>>({});
  const [result, setResult] = useState<Reveal[] | null>(null);
  const [startedAt, setStartedAt] = useState(0);
  const [now, setNow] = useState(0);
  const spent = useRef<Record<number, number>>({});
  const shown = useRef(0);
  const [pending, start] = useTransition();

  const begin = () => start(async () => {
    const list = await startMock(subjectId, count);
    setQs(list); setStartedAt(Date.now()); shown.current = Date.now();
  });
  const left = qs && !result ? minutes * 60 - (now - startedAt) / 1000 : 0;
  useEffect(() => {
    if (!qs || result) return;
    const id = setInterval(() => setNow(Date.now()), 1000);
    return () => clearInterval(id);
  }, [qs, result]);

  const go = (k: number) => {
    spent.current[idx] = (spent.current[idx] ?? 0) + Date.now() - shown.current;
    shown.current = Date.now();
    setIdx(k);
  };
  const submit = () => {
    if (!qs) return;
    spent.current[idx] = (spent.current[idx] ?? 0) + Date.now() - shown.current;
    start(async () => {
      const r = await finishMock(qs.map((q, i) => ({ itemId: q.itemId, seed: q.seed, chosen: chosen[i] ?? null, timeMs: Math.round(spent.current[i] ?? 0), confidence: conf[i] ?? null })));
      setResult(r);
    });
  };
  useEffect(() => { if (qs && !result && left <= 0 && startedAt) submit(); });  

  const score = useMemo(() => (result ? result.filter((r) => r.isCorrect).length : 0), [result]);
  const back = <Link href="/student/practice" className="btn-ghost btn-sm" aria-label={text["nav.sPractice"]}><ArrowLeft size={16} /></Link>;

  if (!qs) {
    return (
      <div className="mx-auto max-w-md space-y-4">
        <div className="flex items-center gap-2">{back}<h1 className="font-semibold">{text["practice.mock"]} · {title}</h1></div>
        <div className="card space-y-3 p-6 text-center">
          <div className="text-3xl font-semibold tabular-nums">{count}</div>
          <div className="flex items-center justify-center gap-1 text-muted"><Timer size={15} />{minutes} min</div>
          <button type="button" className="btn w-full" disabled={pending} onClick={begin}>{pending ? "…" : text["practice.start"]}</button>
        </div>
      </div>
    );
  }
  if (!qs.length) return <p className="card p-4 text-sm text-muted">–</p>;

  if (result) {
    const mins = Math.round((Object.values(spent.current).reduce((a, b) => a + b, 0) / 60000) * 10) / 10;
    return (
      <div className="mx-auto max-w-2xl space-y-4">
        <div className="flex items-center gap-2">{back}<h1 className="font-semibold">{text["practice.mock"]} · {title}</h1></div>
        <div className="card flex items-center justify-around p-4 text-center">
          <div><div className="text-3xl font-semibold tabular-nums">{score}/{qs.length}</div><div className="text-xs text-muted">{text["practice.score"]}</div></div>
          <div><div className="text-3xl font-semibold tabular-nums">{Math.round((100 * score) / qs.length)}</div><div className="text-xs text-muted">/100</div></div>
          <div><div className="text-3xl font-semibold tabular-nums">{mins}</div><div className="text-xs text-muted">min</div></div>
        </div>
        <h2 className="font-semibold">{text["practice.wrongOnes"]}</h2>
        {qs.map((q, i) => result[i].isCorrect ? null : (
          <details key={i} className="card p-4">
            <summary className="flex cursor-pointer items-start gap-2">
              <X size={16} className="mt-1 flex-none text-red-500" />
              <span className="flex-1" dangerouslySetInnerHTML={{ __html: q.stemHtml }} />
            </summary>
            <div className="mt-3 space-y-2 text-sm">
              {q.optionsHtml.map((o, k) => (
                <div key={k} className={`rounded-lg border p-2 ${k === result[i].correct ? "border-emerald-600" : k === chosen[i] ? "border-red-500" : "border-border opacity-70"}`}>
                  <span dangerouslySetInnerHTML={{ __html: o }} />
                  {k === chosen[i] && k !== result[i].correct && result[i].whyHtml[k] && <div className="mt-1 text-xs text-red-500" dangerouslySetInnerHTML={{ __html: result[i].whyHtml[k]! }} />}
                </div>
              ))}
              <div className="rounded-lg bg-surface-2 p-3"><div className="mb-1 text-xs text-muted">{text["practice.solution"]}</div><div dangerouslySetInnerHTML={{ __html: result[i].solutionHtml }} /></div>
              {result[i].visual && <Widget name={result[i].visual!.widget} params={result[i].visual!.params} caption={result[i].visual!.captionHtml} lang={lang} />}
            </div>
          </details>
        ))}
        {score === qs.length && <p className="card flex items-center gap-2 p-4"><Check className="text-emerald-600" /> 100%</p>}
      </div>
    );
  }

  const q = qs[idx];
  return (
    <div className="mx-auto max-w-2xl space-y-3">
      <div className="flex items-center gap-2">
        {back}
        <h1 className="min-w-0 flex-1 truncate font-semibold">{text["practice.mock"]} · {title}</h1>
        <span className={`flex items-center gap-1 rounded-full border px-2 text-sm tabular-nums ${left < 300 ? "border-red-500 text-red-500" : "border-border text-muted"}`}><Timer size={13} />{mmss(left)}</span>
      </div>
      <div className="flex flex-wrap gap-1">
        {qs.map((_, k) => (
          <button key={k} type="button" onClick={() => go(k)}
            className={`h-7 w-7 rounded-md text-xs tabular-nums ${k === idx ? "bg-accent text-accent-text" : chosen[k] !== undefined ? "bg-accent-soft text-accent" : "bg-surface-2 text-muted"} ${flag[k] ? "ring-2 ring-amber-500" : ""}`}>{k + 1}</button>
        ))}
      </div>
      <div className="card space-y-4 p-4">
        <div className="flex items-start gap-2">
          <span className="mt-0.5 text-sm font-semibold tabular-nums text-muted">{idx + 1}.</span>
          <div className="flex-1 leading-relaxed" dangerouslySetInnerHTML={{ __html: q.stemHtml }} />
          <button type="button" aria-label="flag" onClick={() => setFlag({ ...flag, [idx]: !flag[idx] })} className={`icon-btn !h-8 !w-8 ${flag[idx] ? "!text-amber-500" : ""}`}><Flag size={15} /></button>
        </div>
        <div className="space-y-2">
          {q.optionsHtml.map((o, k) => (
            <button key={k} type="button" onClick={() => setChosen({ ...chosen, [idx]: k })}
              className={`flex w-full items-start gap-3 rounded-xl border p-3 text-left ${chosen[idx] === k ? "border-accent bg-accent-soft" : "border-border hover:border-accent"}`}>
              <span className="grid h-6 w-6 shrink-0 place-items-center rounded-full border border-current text-xs">{"ABCD"[k]}</span>
              <span className="flex-1" dangerouslySetInnerHTML={{ __html: o }} />
            </button>
          ))}
        </div>
        <div className="flex flex-wrap items-center gap-2">
          {(["sure", "unsure", "guess"] as Conf[]).map((c) => (
            <button key={c} type="button" onClick={() => setConf({ ...conf, [idx]: c })}
              className={`rounded-full border px-3 py-1 text-xs ${conf[idx] === c ? "border-accent bg-accent text-accent-text" : "border-border text-muted"}`}>{text[`practice.${c}`]}</button>
          ))}
        </div>
      </div>
      <div className="flex items-center gap-2">
        <button type="button" className="btn-ghost btn-sm" disabled={idx === 0} onClick={() => go(idx - 1)}><ChevronLeft size={16} />{text["practice.prev"]}</button>
        <span className="flex-1" />
        {idx < qs.length - 1 && <button type="button" className="btn-ghost btn-sm" onClick={() => go(idx + 1)}>{text["practice.next"]}<ChevronRight size={16} /></button>}
        <button type="button" className="btn btn-sm" disabled={pending} onClick={submit}>{pending ? "…" : text["practice.submit"]}</button>
      </div>
    </div>
  );
}
