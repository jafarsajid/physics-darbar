"use client";

import { useActionState, useTransition } from "react";
import { translator, type Lang } from "@/lib/i18n/dict";
import { assignQuiz, deleteAssignment, removeQuizQuestion } from "../actions";

export function AssignForm({ quizId, batches, students, lang }: {
  quizId: string; batches: { id: string; name: string }[]; students: { id: string; full_name: string }[]; lang: Lang;
}) {
  const t = translator(lang);
  const [state, action, pending] = useActionState(assignQuiz, undefined);
  return (
    <form action={action} className="card space-y-3 p-4">
      <h2 className="font-semibold">{t("qz.assign")}</h2>
      <input type="hidden" name="quiz_id" value={quizId} />
      <div>
        <label className="label">{t("qz.whom")}</label>
        <select name="target" className="input" required defaultValue="">
          <option value="" disabled>{t("common.choose")}</option>
          <optgroup label={t("st.batches")}>{batches.map((b) => <option key={b.id} value={`b:${b.id}`}>{b.name}</option>)}</optgroup>
          <optgroup label={t("qz.oneStudent")}>{students.map((s) => <option key={s.id} value={`s:${s.id}`}>{s.full_name}</option>)}</optgroup>
        </select>
      </div>
      <div className="grid grid-cols-2 gap-3">
        <div><label className="label">{t("qz.opens")}</label><input name="opens_at" type="datetime-local" className="input" /></div>
        <div><label className="label">{t("qz.due")}</label><input name="due_at" type="datetime-local" className="input" /></div>
      </div>
      <div className="grid grid-cols-2 gap-3">
        <div><label className="label">{t("qz.maxAttempts")}</label><input name="max_attempts" type="number" min={1} defaultValue={1} className="input" /></div>
      </div>
      <div><label className="label">{t("qz.instructions")}</label><input name="instructions" className="input" /></div>
      {state?.error && <p className="text-sm text-danger">{state.error}</p>}
      {state?.ok && <p className="text-sm text-ok">{t("qz.assigned")}</p>}
      <button className="btn" disabled={pending}>{t("qz.assign")}</button>
    </form>
  );
}

export function RemoveQuestion({ quizId, questionId, label }: { quizId: string; questionId: string; label: string }) {
  const [pending, start] = useTransition();
  return (
    <button className="text-xs text-muted hover:text-danger" disabled={pending}
      onClick={() => start(() => removeQuizQuestion(quizId, questionId))}>{label}</button>
  );
}

export function DeleteAssignment({ id, quizId, lang }: { id: string; quizId: string; lang: Lang }) {
  const t = translator(lang);
  const [pending, start] = useTransition();
  return (
    <button className="text-xs text-muted hover:text-danger" disabled={pending}
      onClick={() => { if (confirm(t("qz.confirmCancel"))) start(() => deleteAssignment(id, quizId)); }}>{t("common.cancel")}</button>
  );
}
