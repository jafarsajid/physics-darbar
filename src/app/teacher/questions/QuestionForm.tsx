"use client";

import { useActionState, useMemo, useState } from "react";
import MathText from "@/components/MathText";
import { OPTION_LABEL, translator, type Lang } from "@/lib/i18n/dict";
import { saveQuestion } from "./actions";

export type TopicOpt = { id: string; name: string };
export type ChapterOpt = { id: string; number: number; name: string; topics: TopicOpt[] };
export type SubjectOpt = { id: string; name: string; chapters: ChapterOpt[] };

export type QuestionInit = {
  id?: string; body?: string; chapter_id?: string; topic_id?: string | null;
  options?: { key: string; text: string }[]; correct?: string; explanation?: string | null;
  standard?: string; novelty?: string; difficulty?: number; lang?: string;
  source_exam?: string | null; source_board?: string | null; source_year?: number | null;
};

const KEYS = ["a", "b", "c", "d"];

export default function QuestionForm({ subjects, init, lang }: { subjects: SubjectOpt[]; init: QuestionInit; lang: Lang }) {
  const t = translator(lang);
  const [state, action, pending] = useActionState(saveQuestion, undefined);
  const [chapterId, setChapterId] = useState(init.chapter_id ?? "");
  const [body, setBody] = useState(init.body ?? "");
  const [explanation, setExplanation] = useState(init.explanation ?? "");
  const [qLang, setQLang] = useState(init.lang ?? lang);
  const [opts, setOpts] = useState<Record<string, string>>(
    Object.fromEntries(KEYS.map((k) => [k, init.options?.find((o) => o.key === k)?.text ?? ""])),
  );
  const [correct, setCorrect] = useState(init.correct ?? "");
  const L = OPTION_LABEL[qLang === "en" ? "en" : "bn"];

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
            <label className="label">{t("q.chapter")}</label>
            <select name="chapter_id" className="input" value={chapterId} onChange={(e) => setChapterId(e.target.value)} required>
              <option value="">{t("common.choose")}</option>
              {subjects.map((s) => (
                <optgroup key={s.id} label={s.name}>
                  {s.chapters.map((c) => <option key={c.id} value={c.id}>{c.number}. {c.name}</option>)}
                </optgroup>
              ))}
            </select>
          </div>
          <div className="col-span-2">
            <label className="label">{t("q.topic")}</label>
            <select name="topic_id" className="input" defaultValue={init.topic_id ?? ""} key={chapterId}>
              <option value="">{t("common.optional")}</option>
              {topics.map((tp) => <option key={tp.id} value={tp.id}>{tp.name}</option>)}
            </select>
          </div>
        </div>

        <div>
          <label className="label">{t("q.body")}</label>
          <textarea name="body" rows={4} className="input" value={body} onChange={(e) => setBody(e.target.value)} required />
        </div>

        <div className="space-y-2">
          <span className="label">{t("q.options")}</span>
          {KEYS.map((k) => (
            <div key={k} className="flex items-center gap-2">
              <input type="radio" name="correct" value={k} checked={correct === k} onChange={() => setCorrect(k)}
                     className="h-4 w-4 accent-[var(--ok)]" required aria-label={L[k]} />
              <span className="w-5 text-muted">{L[k]}</span>
              <input name={`opt_${k}`} className="input" value={opts[k]}
                     onChange={(e) => setOpts({ ...opts, [k]: e.target.value })} required />
            </div>
          ))}
        </div>

        <div>
          <label className="label">{t("q.explanation")}</label>
          <textarea name="explanation" rows={4} className="input" value={explanation}
                    onChange={(e) => setExplanation(e.target.value)} />
        </div>

        <div className="grid grid-cols-2 gap-3 sm:grid-cols-4">
          <div>
            <label className="label">{t("q.standard")}</label>
            <select name="standard" className="input" defaultValue={init.standard ?? "board"}>
              <option value="board">{t("std.board")}</option><option value="admission">{t("std.admission")}</option><option value="csca">{t("std.csca")}</option>
            </select>
          </div>
          <div>
            <label className="label">{t("q.novelty")}</label>
            <select name="novelty" className="input" defaultValue={init.novelty ?? "standard"}>
              <option value="standard">standard</option><option value="twisted">twisted</option><option value="novel">novel</option>
            </select>
          </div>
          <div>
            <label className="label">{t("q.difficulty")}</label>
            <select name="difficulty" className="input" defaultValue={String(init.difficulty ?? 3)}>
              {[1, 2, 3, 4, 5].map((d) => <option key={d} value={d}>{d}</option>)}
            </select>
          </div>
          <div>
            <label className="label">{t("common.language")}</label>
            <select name="lang" className="input" value={qLang} onChange={(e) => setQLang(e.target.value as Lang)}>
              <option value="bn">{t("common.bangla")}</option><option value="en">{t("common.english")}</option>
            </select>
          </div>
        </div>

        <details className="text-sm">
          <summary className="cursor-pointer text-muted">{t("q.source")}</summary>
          <div className="mt-2 grid grid-cols-3 gap-3">
            <input name="source_exam" className="input" placeholder="HSC / BUET" defaultValue={init.source_exam ?? ""} />
            <input name="source_board" className="input" placeholder={lang === "bn" ? "ঢাকা বোর্ড" : "Dhaka Board"} defaultValue={init.source_board ?? ""} />
            <input name="source_year" className="input" placeholder="2024" inputMode="numeric" defaultValue={init.source_year ?? ""} />
          </div>
        </details>

        {state?.error && <p className="text-sm text-danger">{state.error}</p>}
        <div className="flex flex-wrap gap-2">
          <button className="btn" disabled={pending}>{pending ? t("common.saving") : t("common.save")}</button>
          {!init.id && <button className="btn-ghost" name="again" value="1" disabled={pending}>{t("q.saveAgain")}</button>}
        </div>
      </div>

      {/* Live preview — what the student will see */}
      <div className="card h-fit space-y-3 p-4 lg:sticky lg:top-6">
        <div className="text-xs text-muted">{t("q.preview")}</div>
        <MathText text={body || "…"} className="font-medium" />
        <div className="space-y-2">
          {KEYS.map((k) => (
            <div key={k} className={`flex gap-2 rounded-lg border p-2 text-sm ${correct === k ? "border-ok" : "border-border"}`}>
              <span className="text-muted">{L[k]}.</span><MathText text={opts[k] || "…"} />
            </div>
          ))}
        </div>
        {explanation && (
          <div className="rounded-lg bg-surface-2 p-3 text-sm">
            <div className="mb-1 text-xs text-muted">{t("q.explainLabel")}</div>
            <MathText text={explanation} />
          </div>
        )}
      </div>
    </form>
  );
}
