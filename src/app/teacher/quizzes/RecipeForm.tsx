"use client";

import { useActionState } from "react";
import { translator, type Lang } from "@/lib/i18n/dict";
import { createQuizFromRecipe } from "./actions";

type S = { id: string; name: string; chapters: { id: string; number: number; name: string }[] };

export default function RecipeForm({ subjects, lang }: { subjects: S[]; lang: Lang }) {
  const t = translator(lang);
  const [state, action, pending] = useActionState(createQuizFromRecipe, undefined);
  return (
    <form action={action} className="card space-y-4 p-4">
      <h2 className="font-semibold">{t("qz.new")}</h2>
      <div className="grid gap-3 sm:grid-cols-4">
        <div className="sm:col-span-2">
          <label className="label">{t("qz.name")}</label>
          <input name="title" className="input" placeholder={t("qz.namePh")} required />
        </div>
        <div>
          <label className="label">{t("qz.kind")}</label>
          <select name="kind" className="input">
            <option value="quiz">{t("kind.quiz")}</option><option value="exam">{t("kind.exam")}</option><option value="practice">{t("kind.practice")}</option>
          </select>
        </div>
        <div>
          <label className="label">{t("qz.minutes")}</label>
          <input name="minutes" type="number" min={0} className="input" defaultValue={10} />
        </div>
      </div>

      <div>
        <label className="label">{t("qz.chapters")}</label>
        <select name="chapter_id" multiple className="input h-40" required>
          {subjects.map((s) => (
            <optgroup key={s.id} label={s.name}>
              {s.chapters.map((c) => <option key={c.id} value={c.id}>{c.number}. {c.name}</option>)}
            </optgroup>
          ))}
        </select>
      </div>

      <div className="grid grid-cols-2 gap-3 sm:grid-cols-4">
        <div><label className="label">{t("qz.nBoard")}</label><input name="n_board" type="number" min={0} className="input" defaultValue={7} /></div>
        <div><label className="label">{t("qz.nAdmission")}</label><input name="n_admission" type="number" min={0} className="input" defaultValue={3} /></div>
        <div><label className="label">{t("qz.nCsca")}</label><input name="n_csca" type="number" min={0} className="input" defaultValue={0} /></div>
        <div>
          <label className="label">{t("common.language")}</label>
          <select name="lang" className="input" defaultValue={lang}>
            <option value="bn">{t("common.bangla")}</option><option value="en">{t("common.english")}</option>
          </select>
        </div>
      </div>

      {state?.error && <p className="text-sm text-danger">{state.error}</p>}
      <button className="btn" disabled={pending}>{pending ? t("qz.building") : t("qz.build")}</button>
    </form>
  );
}
