"use client";

import { useActionState, useMemo, useState } from "react";
import MathText from "@/components/MathText";
import { saveQuestion } from "./actions";

type Topic = { id: string; name_bn: string };
type Chapter = { id: string; number: number; name_bn: string; topics: Topic[] };
type Subject = { id: string; name_bn: string; chapters: Chapter[] };

export type QuestionInit = {
  id?: string; body?: string; chapter_id?: string; topic_id?: string | null;
  options?: { key: string; text: string }[]; correct?: string; explanation?: string | null;
  standard?: string; novelty?: string; difficulty?: number; lang?: string;
  source_exam?: string | null; source_board?: string | null; source_year?: number | null;
};

const KEYS = ["a", "b", "c", "d"];
const KEY_BN: Record<string, string> = { a: "ক", b: "খ", c: "গ", d: "ঘ" };

export default function QuestionForm({ subjects, init }: { subjects: Subject[]; init: QuestionInit }) {
  const [state, action, pending] = useActionState(saveQuestion, undefined);
  const [chapterId, setChapterId] = useState(init.chapter_id ?? "");
  const [body, setBody] = useState(init.body ?? "");
  const [explanation, setExplanation] = useState(init.explanation ?? "");
  const [opts, setOpts] = useState<Record<string, string>>(
    Object.fromEntries(KEYS.map((k) => [k, init.options?.find((o) => o.key === k)?.text ?? ""])),
  );
  const [correct, setCorrect] = useState(init.correct ?? "");

  const topics = useMemo(
    () => subjects.flatMap((s) => s.chapters).find((c) => c.id === chapterId)?.topics ?? [],
    [subjects, chapterId],
  );

  return (
    <form action={action} className="grid gap-6 lg:grid-cols-2">
      {init.id && <input type="hidden" name="id" value={init.id} />}

      <div className="space-y-4">
        <div className="grid grid-cols-2 gap-3">
          <div className="col-span-2">
            <label className="label">অধ্যায়</label>
            <select name="chapter_id" className="input" value={chapterId} onChange={(e) => setChapterId(e.target.value)} required>
              <option value="">— বেছে নিন —</option>
              {subjects.map((s) => (
                <optgroup key={s.id} label={s.name_bn}>
                  {s.chapters.map((c) => <option key={c.id} value={c.id}>{c.number}. {c.name_bn}</option>)}
                </optgroup>
              ))}
            </select>
          </div>
          <div className="col-span-2">
            <label className="label">টপিক</label>
            <select name="topic_id" className="input" defaultValue={init.topic_id ?? ""} key={chapterId}>
              <option value="">— (ঐচ্ছিক) —</option>
              {topics.map((t) => <option key={t.id} value={t.id}>{t.name_bn}</option>)}
            </select>
          </div>
        </div>

        <div>
          <label className="label">প্রশ্ন · সমীকরণ লিখুন $...$ এর ভেতরে, যেমন {"$v = u + at$"}</label>
          <textarea name="body" rows={4} className="input" value={body} onChange={(e) => setBody(e.target.value)} required />
        </div>

        <div className="space-y-2">
          <span className="label">অপশন · সঠিকটায় টিক দিন</span>
          {KEYS.map((k) => (
            <div key={k} className="flex items-center gap-2">
              <input type="radio" name="correct" value={k} checked={correct === k} onChange={() => setCorrect(k)}
                     className="h-4 w-4 accent-[var(--ok)]" required aria-label={`সঠিক: ${KEY_BN[k]}`} />
              <span className="w-5 text-muted">{KEY_BN[k]}</span>
              <input name={`opt_${k}`} className="input" value={opts[k]}
                     onChange={(e) => setOpts({ ...opts, [k]: e.target.value })} required />
            </div>
          ))}
        </div>

        <div>
          <label className="label">ব্যাখ্যা (ভুল করলে শিক্ষার্থী দেখবে)</label>
          <textarea name="explanation" rows={4} className="input" value={explanation}
                    onChange={(e) => setExplanation(e.target.value)} />
        </div>

        <div className="grid grid-cols-2 gap-3 sm:grid-cols-4">
          <div>
            <label className="label">মান</label>
            <select name="standard" className="input" defaultValue={init.standard ?? "board"}>
              <option value="board">বোর্ড</option><option value="admission">ভর্তি</option><option value="csca">CSCA</option>
            </select>
          </div>
          <div>
            <label className="label">নতুনত্ব</label>
            <select name="novelty" className="input" defaultValue={init.novelty ?? "standard"}>
              <option value="standard">standard</option><option value="twisted">twisted</option><option value="novel">novel</option>
            </select>
          </div>
          <div>
            <label className="label">কঠিনতা</label>
            <select name="difficulty" className="input" defaultValue={String(init.difficulty ?? 3)}>
              {[1, 2, 3, 4, 5].map((d) => <option key={d} value={d}>{d}</option>)}
            </select>
          </div>
          <div>
            <label className="label">ভাষা</label>
            <select name="lang" className="input" defaultValue={init.lang ?? "bn"}>
              <option value="bn">বাংলা</option><option value="en">English</option>
            </select>
          </div>
        </div>

        <details className="text-sm">
          <summary className="cursor-pointer text-muted">উৎস (বিগত প্রশ্ন হলে)</summary>
          <div className="mt-2 grid grid-cols-3 gap-3">
            <input name="source_exam" className="input" placeholder="HSC / BUET" defaultValue={init.source_exam ?? ""} />
            <input name="source_board" className="input" placeholder="ঢাকা বোর্ড" defaultValue={init.source_board ?? ""} />
            <input name="source_year" className="input" placeholder="2024" inputMode="numeric" defaultValue={init.source_year ?? ""} />
          </div>
        </details>

        {state?.error && <p className="text-sm text-danger">{state.error}</p>}
        <div className="flex flex-wrap gap-2">
          <button className="btn" disabled={pending}>{pending ? "সেভ হচ্ছে…" : "সেভ করুন"}</button>
          {!init.id && (
            <button className="btn-ghost" name="again" value="1" disabled={pending}>সেভ করে আরেকটা</button>
          )}
        </div>
      </div>

      {/* Live preview — what the student will see */}
      <div className="card h-fit space-y-3 p-4 lg:sticky lg:top-6">
        <div className="text-xs text-muted">প্রিভিউ · শিক্ষার্থী যেমন দেখবে</div>
        <MathText text={body || "…"} className="font-medium" />
        <div className="space-y-2">
          {KEYS.map((k) => (
            <div key={k} className={`flex gap-2 rounded-lg border p-2 text-sm ${correct === k ? "border-ok" : "border-border"}`}>
              <span className="text-muted">{KEY_BN[k]}.</span><MathText text={opts[k] || "…"} />
            </div>
          ))}
        </div>
        {explanation && (
          <div className="rounded-lg bg-surface-2 p-3 text-sm">
            <div className="mb-1 text-xs text-muted">ব্যাখ্যা</div>
            <MathText text={explanation} />
          </div>
        )}
      </div>
    </form>
  );
}
