"use client";

import { useCallback, useEffect, useRef, useState, useTransition } from "react";
import { checkAnswer, submitAttempt } from "../actions";

export type Feedback = { chosen: string; correct: string[]; isCorrect: boolean; explanationHtml: string | null };

type Q = { id: string; html: string; options: { key: string; html: string }[] };
const KEY_BN: Record<string, string> = { a: "ক", b: "খ", c: "গ", d: "ঘ" };

function mmss(ms: number) {
  const s = Math.max(0, Math.floor(ms / 1000));
  return `${String(Math.floor(s / 60)).padStart(2, "0")}:${String(s % 60).padStart(2, "0")}`;
}

export default function QuizRunner({ title, attemptId, questions, endsAt, practice = false, initialChecked = {} }: {
  title: string; attemptId: string; questions: Q[]; endsAt: number | null;
  practice?: boolean; initialChecked?: Record<string, Feedback>;
}) {
  const [checked, setChecked] = useState<Record<string, Feedback>>(initialChecked);
  const [checking, startCheck] = useTransition();
  const storeKey = `pd-attempt-${attemptId}`;
  const [idx, setIdx] = useState(0);
  const [chosen, setChosen] = useState<Record<string, string>>(
    Object.fromEntries(Object.entries(initialChecked).map(([k, v]) => [k, v.chosen])),
  );
  const timeSpent = useRef<Record<string, number>>({});
  const shownAt = useRef(Date.now());
  const [now, setNow] = useState(Date.now());
  const [pending, start] = useTransition();
  const submitted = useRef(false);

  // Restore answers if the page reloads or the network drops mid-exam
  useEffect(() => {
    try {
      const saved = JSON.parse(localStorage.getItem(storeKey) ?? "null");
      if (saved) { setChosen(saved.chosen ?? {}); timeSpent.current = saved.time ?? {}; }
    } catch {}
  }, [storeKey]);

  const persist = useCallback((c: Record<string, string>) => {
    try { localStorage.setItem(storeKey, JSON.stringify({ chosen: c, time: timeSpent.current })); } catch {}
  }, [storeKey]);

  const recordTime = useCallback(() => {
    const q = questions[idx];
    if (!q) return;
    timeSpent.current[q.id] = (timeSpent.current[q.id] ?? 0) + (Date.now() - shownAt.current);
    shownAt.current = Date.now();
  }, [idx, questions]);

  const submit = useCallback(() => {
    if (submitted.current) return;
    submitted.current = true;
    recordTime();
    const answers = questions.map((q) => ({
      questionId: q.id, chosen: chosen[q.id] ?? null, timeMs: Math.round(timeSpent.current[q.id] ?? 0),
    }));
    start(async () => {
      try { localStorage.removeItem(storeKey); } catch {}
      await submitAttempt({ attemptId, answers });
    });
  }, [attemptId, chosen, questions, recordTime, storeKey]);

  useEffect(() => {
    if (!endsAt) return;
    const t = setInterval(() => setNow(Date.now()), 1000);
    return () => clearInterval(t);
  }, [endsAt]);

  useEffect(() => {
    if (endsAt && now >= endsAt) submit();
  }, [now, endsAt, submit]);

  function go(to: number) { recordTime(); setIdx(Math.max(0, Math.min(questions.length - 1, to))); }
  function pick(key: string) {
    const q = questions[idx];
    if (checked[q.id] || checking) return;           // practice answers are final once checked
    const next = { ...chosen, [q.id]: key };
    setChosen(next); persist(next);
    if (practice) {
      recordTime();
      const t = Math.round(timeSpent.current[q.id] ?? 0);
      startCheck(async () => {
        const fb = await checkAnswer(attemptId, q.id, key, t);
        setChecked((c) => ({ ...c, [q.id]: fb }));
      });
    }
  }

  if (questions.length === 0) return <p className="card p-6">এই কুইজে কোনো প্রশ্ন নেই।</p>;
  const q = questions[idx];
  const answered = Object.keys(chosen).length;
  const left = endsAt ? endsAt - now : null;

  return (
    <div className="mx-auto max-w-2xl space-y-4">
      <div className="flex items-center justify-between gap-3">
        <div>
          <h1 className="font-semibold">{title}</h1>
          <p className="text-xs text-muted">{answered}/{questions.length} উত্তর দেওয়া হয়েছে</p>
        </div>
        {left !== null && (
          <div className={`rounded-lg px-3 py-1 font-mono text-lg ${left < 60_000 ? "bg-danger text-white" : "bg-surface-2"}`}>
            {mmss(left)}
          </div>
        )}
      </div>

      <div className="flex flex-wrap gap-1">
        {questions.map((qq, i) => (
          <button key={qq.id} onClick={() => go(i)}
            className={`h-8 w-8 rounded text-sm ${i === idx ? "bg-accent text-accent-text" : chosen[qq.id] ? "bg-surface-2 text-ok" : "bg-surface-2 text-muted"}`}>
            {i + 1}
          </button>
        ))}
      </div>

      <div className="card space-y-4 p-5">
        <div className="flex gap-2 font-medium">
          <span className="text-muted">{idx + 1}.</span>
          <div dangerouslySetInnerHTML={{ __html: q.html }} />
        </div>
        <div className="space-y-2">
          {q.options.map((o) => {
            const fb = checked[q.id];
            const style = fb
              ? fb.correct.includes(o.key) ? "border-ok bg-surface-2"
                : fb.chosen === o.key ? "border-danger" : "border-border opacity-70"
              : chosen[q.id] === o.key ? "border-accent bg-surface-2" : "border-border hover:bg-surface-2";
            return (
              <button key={o.key} onClick={() => pick(o.key)} disabled={!!fb}
                className={`flex w-full gap-3 rounded-lg border p-3 text-left ${style}`}>
                <span className="text-muted">{KEY_BN[o.key]}.</span>
                <span dangerouslySetInnerHTML={{ __html: o.html }} />
                {fb?.correct.includes(o.key) && <span className="ml-auto text-ok">✓</span>}
                {fb && fb.chosen === o.key && !fb.isCorrect && <span className="ml-auto text-danger">✗</span>}
              </button>
            );
          })}
        </div>
        {practice && checking && !checked[q.id] && <p className="text-sm text-muted">মিলিয়ে দেখা হচ্ছে…</p>}
        {checked[q.id] && (
          <div className={`rounded-lg p-3 text-sm ${checked[q.id].isCorrect ? "bg-surface-2" : "border border-danger"}`}>
            <div className="mb-1 font-semibold">{checked[q.id].isCorrect ? "✅ সঠিক!" : "❌ ভুল হয়েছে"}</div>
            {checked[q.id].explanationHtml && <div dangerouslySetInnerHTML={{ __html: checked[q.id].explanationHtml! }} />}
          </div>
        )}
      </div>

      <div className="flex items-center justify-between">
        <button className="btn-ghost" onClick={() => go(idx - 1)} disabled={idx === 0}>← আগের</button>
        {idx < questions.length - 1 ? (
          <button className="btn-ghost" onClick={() => go(idx + 1)}>পরের →</button>
        ) : (
          <button className="btn" disabled={pending}
            onClick={() => {
              const missing = questions.length - answered;
              if (missing === 0 || confirm(`${missing}টা প্রশ্নের উত্তর দেননি। তবুও জমা দেবেন?`)) submit();
            }}>
            {pending ? "জমা হচ্ছে…" : "জমা দিন"}
          </button>
        )}
      </div>
    </div>
  );
}
