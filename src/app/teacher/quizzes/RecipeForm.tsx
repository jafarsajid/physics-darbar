"use client";

import { useActionState } from "react";
import { createQuizFromRecipe } from "./actions";

type S = { id: string; name_bn: string; chapters: { id: string; number: number; name_bn: string }[] };

export default function RecipeForm({ subjects }: { subjects: S[] }) {
  const [state, action, pending] = useActionState(createQuizFromRecipe, undefined);
  return (
    <form action={action} className="card space-y-4 p-4">
      <h2 className="font-semibold">নতুন কুইজ · রেসিপি দিয়ে</h2>
      <div className="grid gap-3 sm:grid-cols-4">
        <div className="sm:col-span-2">
          <label className="label">শিরোনাম</label>
          <input name="title" className="input" placeholder="গতিবিদ্যা · সাপ্তাহিক কুইজ ১" required />
        </div>
        <div>
          <label className="label">ধরন</label>
          <select name="kind" className="input">
            <option value="quiz">কুইজ</option><option value="exam">এক্সাম</option><option value="practice">প্র্যাকটিস</option>
          </select>
        </div>
        <div>
          <label className="label">সময় (মিনিট, ০ = সীমা নেই)</label>
          <input name="minutes" type="number" min={0} className="input" defaultValue={10} />
        </div>
      </div>

      <div>
        <label className="label">অধ্যায় (একাধিক বেছে নেওয়া যায় — Ctrl/লম্বা চাপ)</label>
        <select name="chapter_id" multiple className="input h-40" required>
          {subjects.map((s) => (
            <optgroup key={s.id} label={s.name_bn}>
              {s.chapters.map((c) => <option key={c.id} value={c.id}>{c.number}. {c.name_bn}</option>)}
            </optgroup>
          ))}
        </select>
      </div>

      <div className="grid grid-cols-2 gap-3 sm:grid-cols-4">
        <div><label className="label">বোর্ড মানের</label><input name="n_board" type="number" min={0} className="input" defaultValue={7} /></div>
        <div><label className="label">ভর্তি মানের</label><input name="n_admission" type="number" min={0} className="input" defaultValue={3} /></div>
        <div><label className="label">CSCA মানের</label><input name="n_csca" type="number" min={0} className="input" defaultValue={0} /></div>
        <div>
          <label className="label">ভাষা</label>
          <select name="lang" className="input"><option value="bn">বাংলা</option><option value="en">English</option></select>
        </div>
      </div>

      {state?.error && <p className="text-sm text-danger">{state.error}</p>}
      <button className="btn" disabled={pending}>{pending ? "বানানো হচ্ছে…" : "কুইজ বানান"}</button>
    </form>
  );
}
