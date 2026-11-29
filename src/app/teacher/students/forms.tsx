"use client";

import { useActionState, useState, useTransition } from "react";
import { translator, type Lang } from "@/lib/i18n/dict";
import {
  addToBatch, createBatch, createStudents, removeFromBatch, resetPassword, setActive,
  type Credential,
} from "./actions";

type B = { id: string; name: string };

function credentialsText(list: Credential[]) {
  return list.map((c) => `${c.name}\nUsername: ${c.username}\nPassword: ${c.password}`).join("\n\n");
}

function CopyBox({ list, lang }: { list: Credential[]; lang: Lang }) {
  const t = translator(lang);
  const text = credentialsText(list);
  const [copied, setCopied] = useState(false);
  return (
    <div className="space-y-2 rounded-lg border border-ok p-3">
      <div className="flex items-center justify-between">
        <span className="text-sm font-semibold text-ok">{list.length} {t("st.created")}</span>
        <button type="button" className="btn-ghost text-xs"
          onClick={() => { navigator.clipboard.writeText(text); setCopied(true); }}>
          {copied ? t("st.copied") : t("st.copyAll")}
        </button>
      </div>
      <pre className="max-h-60 overflow-auto whitespace-pre-wrap text-xs">{text}</pre>
      <p className="text-xs text-muted">{t("st.copyNote")}</p>
    </div>
  );
}

export function CreateStudentsForm({ batches, lang }: { batches: B[]; lang: Lang }) {
  const t = translator(lang);
  const [state, action, pending] = useActionState(createStudents, undefined);
  return (
    <form action={action} className="card space-y-3 p-4">
      <h2 className="font-semibold">{t("st.new")}</h2>
      <div>
        <label className="label">{t("st.lines")}</label>
        <textarea name="lines" rows={5} className="input font-mono text-sm"
          placeholder={lang === "bn" ? "রাফি আহমেদ, rafi\nতানিয়া ইসলাম, tania" : "Rafi Ahmed, rafi\nTania Islam, tania"} required />
      </div>
      <div className="grid grid-cols-2 gap-3">
        <div>
          <label className="label">{t("common.medium")}</label>
          <select name="medium" className="input"><option value="bn">{t("common.bangla")}</option><option value="en">{t("common.english")}</option></select>
        </div>
        <div>
          <label className="label">{t("st.batchOpt")}</label>
          <select name="batch_id" className="input">
            <option value="">{t("common.none")}</option>
            {batches.map((b) => <option key={b.id} value={b.id}>{b.name}</option>)}
          </select>
        </div>
      </div>
      {state?.error && <p className="text-sm text-danger">{state.error}</p>}
      {state?.failed && state.failed.length > 0 && (
        <ul className="text-sm text-danger">{state.failed.map((f) => <li key={f}>✗ {f}</li>)}</ul>
      )}
      {state?.created && state.created.length > 0 && <CopyBox list={state.created} lang={lang} />}
      <button className="btn" disabled={pending}>{pending ? t("st.creating") : t("st.create")}</button>
    </form>
  );
}

export function CreateBatchForm({ lang }: { lang: Lang }) {
  const t = translator(lang);
  const [state, action, pending] = useActionState(createBatch, undefined);
  return (
    <form action={action} className="card space-y-3 p-4">
      <h2 className="font-semibold">{t("st.newBatch")}</h2>
      <div>
        <label className="label">{t("st.batchName")}</label>
        <input name="name" className="input" placeholder={lang === "bn" ? "HSC-27 সন্ধ্যা ব্যাচ" : "HSC-27 evening batch"} required />
      </div>
      <div className="grid grid-cols-2 gap-3">
        <div>
          <label className="label">{t("st.track")}</label>
          <select name="track" className="input">
            <option value="hsc">{t("track.hsc")}</option><option value="admission">{t("track.admission")}</option><option value="csca">{t("track.csca")}</option>
          </select>
        </div>
        <div>
          <label className="label">{t("common.medium")}</label>
          <select name="medium" className="input"><option value="bn">{t("common.bangla")}</option><option value="en">{t("common.english")}</option></select>
        </div>
      </div>
      <div>
        <label className="label">{t("st.schedule")}</label>
        <input name="schedule" className="input" placeholder={lang === "bn" ? "শনি, মঙ্গল · সন্ধ্যা ৭টা" : "Sat, Tue · 7 pm"} />
      </div>
      <label className="flex items-center gap-2 text-sm">
        <input type="checkbox" name="is_private" /> {t("st.private")}
      </label>
      {state?.error && <p className="text-sm text-danger">{state.error}</p>}
      {state?.ok && <p className="text-sm text-ok">{t("st.batchCreated")}</p>}
      <button className="btn" disabled={pending}>{t("st.createBatch")}</button>
    </form>
  );
}

export function StudentRow({ student, batches, memberOf, lang }: {
  student: { id: string; full_name: string; username: string; medium: string; is_active: boolean; must_change_password: boolean };
  batches: B[]; memberOf: string[]; lang: Lang;
}) {
  const t = translator(lang);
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
            @{student.username} · {student.medium === "bn" ? t("common.bangla") : t("common.english")}
            {student.must_change_password && ` · ${t("st.notLoggedIn")}`}
            {!student.is_active && ` · ${t("st.inactive")}`}
          </div>
        </div>
        <div className="flex flex-wrap gap-2">
          <button className="btn-ghost text-xs" disabled={pending}
            onClick={() => start(async () => {
              const r = await resetPassword(student.id);
              if ("password" in r) setCred(r); else alert(r.error);
            })}>{t("st.reset")}</button>
          <button className="btn-ghost text-xs" disabled={pending}
            onClick={() => start(() => setActive(student.id, !student.is_active))}>
            {student.is_active ? t("st.deactivate") : t("st.activate")}
          </button>
        </div>
      </div>
      <div className="flex flex-wrap items-center gap-2 text-xs">
        {names.map((b) => (
          <span key={b.id} className="rounded-full bg-surface-2 px-2 py-1">
            {b.name}
            <button className="ml-1 text-muted" title={t("st.removeBatch")} disabled={pending}
              onClick={() => start(() => removeFromBatch(student.id, b.id))}>×</button>
          </span>
        ))}
        {others.length > 0 && (
          <select className="rounded-full border border-border bg-transparent px-2 py-1" defaultValue="" disabled={pending}
            onChange={(e) => { const v = e.target.value; if (v) start(() => addToBatch(student.id, v)); }}>
            <option value="">{t("st.addBatch")}</option>
            {others.map((b) => <option key={b.id} value={b.id}>{b.name}</option>)}
          </select>
        )}
      </div>
      {cred && <CopyBox list={[cred]} lang={lang} />}
    </div>
  );
}
