"use client";

import { useActionState, useState, useTransition } from "react";
import {
  addToBatch, createBatch, createStudents, removeFromBatch, resetPassword, setActive,
  type Credential,
} from "./actions";

type B = { id: string; name: string };

function credentialsText(list: Credential[]) {
  return list.map((c) => `${c.name}\nUsername: ${c.username}\nPassword: ${c.password}`).join("\n\n");
}

function CopyBox({ list }: { list: Credential[] }) {
  const text = credentialsText(list);
  const [copied, setCopied] = useState(false);
  return (
    <div className="space-y-2 rounded-lg border border-ok p-3">
      <div className="flex items-center justify-between">
        <span className="text-sm font-semibold text-ok">{list.length} জনের অ্যাকাউন্ট তৈরি হয়েছে</span>
        <button type="button" className="btn-ghost text-xs"
          onClick={() => { navigator.clipboard.writeText(text); setCopied(true); }}>
          {copied ? "কপি হয়েছে ✓" : "সব কপি করুন"}
        </button>
      </div>
      <pre className="max-h-60 overflow-auto whitespace-pre-wrap text-xs">{text}</pre>
      <p className="text-xs text-muted">এই পাসওয়ার্ড আর দেখানো হবে না। এখনই WhatsApp-এ পাঠিয়ে দিন। প্রথম লগইনে শিক্ষার্থী নিজে বদলাবে।</p>
    </div>
  );
}

export function CreateStudentsForm({ batches }: { batches: B[] }) {
  const [state, action, pending] = useActionState(createStudents, undefined);
  return (
    <form action={action} className="card space-y-3 p-4">
      <h2 className="font-semibold">নতুন শিক্ষার্থী (একজন বা অনেকজন)</h2>
      <div>
        <label className="label">প্রতি লাইনে একজন: নাম, username</label>
        <textarea name="lines" rows={5} className="input font-mono text-sm"
          placeholder={"রাফি আহমেদ, rafi\nতানিয়া ইসলাম, tania"} required />
      </div>
      <div className="grid grid-cols-2 gap-3">
        <div>
          <label className="label">মাধ্যম</label>
          <select name="medium" className="input"><option value="bn">বাংলা</option><option value="en">English</option></select>
        </div>
        <div>
          <label className="label">ব্যাচ (ঐচ্ছিক)</label>
          <select name="batch_id" className="input">
            <option value="">— নেই —</option>
            {batches.map((b) => <option key={b.id} value={b.id}>{b.name}</option>)}
          </select>
        </div>
      </div>
      {state?.error && <p className="text-sm text-danger">{state.error}</p>}
      {state?.failed && state.failed.length > 0 && (
        <ul className="text-sm text-danger">{state.failed.map((f) => <li key={f}>✗ {f}</li>)}</ul>
      )}
      {state?.created && state.created.length > 0 && <CopyBox list={state.created} />}
      <button className="btn" disabled={pending}>{pending ? "তৈরি হচ্ছে…" : "অ্যাকাউন্ট তৈরি করুন"}</button>
    </form>
  );
}

export function CreateBatchForm() {
  const [state, action, pending] = useActionState(createBatch, undefined);
  return (
    <form action={action} className="card space-y-3 p-4">
      <h2 className="font-semibold">নতুন ব্যাচ</h2>
      <div>
        <label className="label">নাম</label>
        <input name="name" className="input" placeholder="HSC-27 সন্ধ্যা ব্যাচ" required />
      </div>
      <div className="grid grid-cols-2 gap-3">
        <div>
          <label className="label">ট্র্যাক</label>
          <select name="track" className="input">
            <option value="hsc">HSC</option><option value="admission">ভর্তি</option><option value="csca">CSCA</option>
          </select>
        </div>
        <div>
          <label className="label">মাধ্যম</label>
          <select name="medium" className="input"><option value="bn">বাংলা</option><option value="en">English</option></select>
        </div>
      </div>
      <div>
        <label className="label">সময়সূচি (ঐচ্ছিক)</label>
        <input name="schedule" className="input" placeholder="শনি, মঙ্গল · সন্ধ্যা ৭টা" />
      </div>
      <label className="flex items-center gap-2 text-sm">
        <input type="checkbox" name="is_private" /> প্রাইভেট টিউশন (একজনের ব্যাচ)
      </label>
      {state?.error && <p className="text-sm text-danger">{state.error}</p>}
      {state?.ok && <p className="text-sm text-ok">ব্যাচ তৈরি হয়েছে ✓</p>}
      <button className="btn" disabled={pending}>ব্যাচ তৈরি করুন</button>
    </form>
  );
}

export function StudentRow({ student, batches, memberOf }: {
  student: { id: string; full_name: string; username: string; medium: string; is_active: boolean; must_change_password: boolean };
  batches: B[]; memberOf: string[];
}) {
  const [pending, start] = useTransition();
  const [cred, setCred] = useState<Credential | null>(null);
  const names = batches.filter((b) => memberOf.includes(b.id));
  const others = batches.filter((b) => !memberOf.includes(b.id));

  return (
    <div className={`space-y-2 p-4 ${student.is_active ? "" : "opacity-50"}`}>
      <div className="flex flex-wrap items-center justify-between gap-2">
        <div>
          <div className="font-medium">{student.full_name}</div>
          <div className="text-xs text-muted">
            @{student.username} · {student.medium === "bn" ? "বাংলা" : "English"}
            {student.must_change_password && " · এখনো প্রথম লগইন হয়নি"}
            {!student.is_active && " · নিষ্ক্রিয়"}
          </div>
        </div>
        <div className="flex flex-wrap gap-2">
          <button className="btn-ghost text-xs" disabled={pending}
            onClick={() => start(async () => {
              const r = await resetPassword(student.id);
              if ("password" in r) setCred(r); else alert(r.error);
            })}>পাসওয়ার্ড রিসেট</button>
          <button className="btn-ghost text-xs" disabled={pending}
            onClick={() => start(() => setActive(student.id, !student.is_active))}>
            {student.is_active ? "নিষ্ক্রিয় করুন" : "সক্রিয় করুন"}
          </button>
        </div>
      </div>
      <div className="flex flex-wrap items-center gap-2 text-xs">
        {names.map((b) => (
          <span key={b.id} className="rounded-full bg-surface-2 px-2 py-1">
            {b.name}
            <button className="ml-1 text-muted" title="ব্যাচ থেকে সরান" disabled={pending}
              onClick={() => start(() => removeFromBatch(student.id, b.id))}>×</button>
          </span>
        ))}
        {others.length > 0 && (
          <select className="rounded-full border border-border bg-transparent px-2 py-1" defaultValue=""
            disabled={pending}
            onChange={(e) => { const v = e.target.value; if (v) start(() => addToBatch(student.id, v)); }}>
            <option value="">+ ব্যাচে যোগ</option>
            {others.map((b) => <option key={b.id} value={b.id}>{b.name}</option>)}
          </select>
        )}
      </div>
      {cred && <CopyBox list={[cred]} />}
    </div>
  );
}
