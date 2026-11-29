"use client";

import { useActionState, useTransition } from "react";
import { assignQuiz, deleteAssignment, removeQuizQuestion } from "../actions";

export function AssignForm({ quizId, batches, students }: {
  quizId: string; batches: { id: string; name: string }[]; students: { id: string; full_name: string }[];
}) {
  const [state, action, pending] = useActionState(assignQuiz, undefined);
  return (
    <form action={action} className="card space-y-3 p-4">
      <h2 className="font-semibold">অ্যাসাইন করুন</h2>
      <input type="hidden" name="quiz_id" value={quizId} />
      <div>
        <label className="label">কাকে</label>
        <select name="target" className="input" required defaultValue="">
          <option value="" disabled>— বেছে নিন —</option>
          <optgroup label="ব্যাচ">{batches.map((b) => <option key={b.id} value={`b:${b.id}`}>{b.name}</option>)}</optgroup>
          <optgroup label="একজন শিক্ষার্থী">{students.map((s) => <option key={s.id} value={`s:${s.id}`}>{s.full_name}</option>)}</optgroup>
        </select>
      </div>
      <div className="grid grid-cols-2 gap-3">
        <div><label className="label">কখন খুলবে (খালি = এখনই)</label><input name="opens_at" type="datetime-local" className="input" /></div>
        <div><label className="label">শেষ সময়</label><input name="due_at" type="datetime-local" className="input" /></div>
      </div>
      <div className="grid grid-cols-2 gap-3">
        <div><label className="label">কতবার দেওয়া যাবে</label><input name="max_attempts" type="number" min={1} defaultValue={1} className="input" /></div>
      </div>
      <div><label className="label">নির্দেশনা (ঐচ্ছিক)</label><input name="instructions" className="input" /></div>
      {state?.error && <p className="text-sm text-danger">{state.error}</p>}
      {state?.ok && <p className="text-sm text-ok">অ্যাসাইন হয়েছে, ক্যালেন্ডারেও উঠেছে ✓</p>}
      <button className="btn" disabled={pending}>অ্যাসাইন করুন</button>
    </form>
  );
}

export function RemoveQuestion({ quizId, questionId }: { quizId: string; questionId: string }) {
  const [pending, start] = useTransition();
  return (
    <button className="text-xs text-muted hover:text-danger" disabled={pending}
      onClick={() => start(() => removeQuizQuestion(quizId, questionId))}>সরান</button>
  );
}

export function DeleteAssignment({ id, quizId }: { id: string; quizId: string }) {
  const [pending, start] = useTransition();
  return (
    <button className="text-xs text-muted hover:text-danger" disabled={pending}
      onClick={() => { if (confirm("এই অ্যাসাইনমেন্ট বাতিল করবেন?")) start(() => deleteAssignment(id, quizId)); }}>বাতিল</button>
  );
}
