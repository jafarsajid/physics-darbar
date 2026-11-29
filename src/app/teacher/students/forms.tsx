"use client";

import { useActionState, useMemo, useState, useTransition } from "react";
import { translator, type Key, type Lang } from "@/lib/i18n/dict";
import type { ClientCatalog } from "@/lib/programs";
import {
  addToBatch, createBatch, createProgram, createStudents, enrollStudent, removeFromBatch,
  deleteStudent, resetPassword, setActive, setProgramArchived, unenroll, type Credential,
} from "./actions";

type B = { id: string; name: string; program_id: string | null };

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

/** Program dropdown + the subjects of that program's exam as checkboxes. */
function ProgramAndSubjects({ catalog, lang, programId, setProgramId }: {
  catalog: ClientCatalog; lang: Lang; programId: string; setProgramId: (v: string) => void;
}) {
  const t = translator(lang);
  const program = catalog.programs.find((p) => p.id === programId);
  return (
    <>
      <div>
        <label className="label">{t("prog.choose")}</label>
        <select name="program_id" className="input" value={programId} onChange={(e) => setProgramId(e.target.value)} required>
          <option value="">{t("common.choose")}</option>
          {catalog.programs.map((p) => <option key={p.id} value={p.id}>{p.label}</option>)}
        </select>
      </div>
      {program && (
        <div>
          <span className="label">{t("prog.subjects")}</span>
          {program.subjects.length === 0 ? (
            <p className="text-sm text-warn">{t("prog.noSyllabus")}</p>
          ) : (
            <div className="flex flex-wrap gap-2">
              {program.subjects.map((s) => (
                <label key={s.id} className="flex items-center gap-2 rounded-lg border border-border px-3 py-1.5 text-sm has-[:checked]:border-accent has-[:checked]:bg-surface-2">
                  <input type="checkbox" name="subject_id" value={s.id} /> {s.name}
                </label>
              ))}
            </div>
          )}
        </div>
      )}
    </>
  );
}

export function ProgramForm({ catalog, lang }: { catalog: ClientCatalog; lang: Lang }) {
  const t = translator(lang);
  const [state, action, pending] = useActionState(createProgram, undefined);
  const year = new Date().getFullYear();
  const years = [year, year + 1, year + 2, year + 3];
  return (
    <form action={action} className="card space-y-3 p-4">
      <h2 className="font-semibold">{t("prog.new")}</h2>
      <div>
        <label className="label">{t("prog.exam")}</label>
        <select name="exam_code" className="input" required defaultValue="">
          <option value="" disabled>{t("common.choose")}</option>
          {(["academic", "admission", "scholarship"] as const).map((cat) => (
            <optgroup key={cat} label={t(`cat.${cat}` as Key)}>
              {catalog.exams.filter((e) => e.category === cat).map((e) => <option key={e.code} value={e.code}>{e.name}</option>)}
            </optgroup>
          ))}
        </select>
      </div>
      <div className="grid grid-cols-2 gap-3">
        <div>
          <label className="label">{t("prog.session")}</label>
          <select name="session_year" className="input" defaultValue={year + 1}>
            {years.map((y) => <option key={y} value={y}>{y}</option>)}
          </select>
        </div>
        <div>
          <label className="label">{t("prog.version")}</label>
          <select name="medium" className="input"><option value="bn">{t("common.bangla")}</option><option value="en">{t("common.english")}</option></select>
        </div>
      </div>
      {state?.error && <p className="text-sm text-danger">{state.error}</p>}
      {state?.ok && <p className="text-sm text-ok">{t("prog.created")}</p>}
      <button className="btn" disabled={pending}>{t("prog.create")}</button>
    </form>
  );
}

export function CreateBatchForm({ catalog, lang }: { catalog: ClientCatalog; lang: Lang }) {
  const t = translator(lang);
  const [state, action, pending] = useActionState(createBatch, undefined);
  const [programId, setProgramId] = useState("");
  return (
    <form action={action} className="card space-y-3 p-4">
      <h2 className="font-semibold">{t("st.newBatch")}</h2>
      <ProgramAndSubjects catalog={catalog} lang={lang} programId={programId} setProgramId={setProgramId} />
      <div>
        <label className="label">{t("st.batchName")}</label>
        <input name="name" className="input" placeholder={lang === "bn" ? "সন্ধ্যা ব্যাচ" : "Evening batch"} required />
      </div>
      <div>
        <label className="label">{t("st.schedule")}</label>
        <input name="schedule" className="input" placeholder={lang === "bn" ? "শনি, মঙ্গল · সন্ধ্যা ৭টা" : "Sat, Tue · 7 pm"} />
      </div>
      <label className="flex items-center gap-2 text-sm"><input type="checkbox" name="is_private" /> {t("st.private")}</label>
      {state?.error && <p className="text-sm text-danger">{state.error}</p>}
      {state?.ok && <p className="text-sm text-ok">{t("st.batchCreated")}</p>}
      <button className="btn" disabled={pending}>{t("st.createBatch")}</button>
    </form>
  );
}

export function CreateStudentsForm({ catalog, batches, lang }: { catalog: ClientCatalog; batches: B[]; lang: Lang }) {
  const t = translator(lang);
  const [state, action, pending] = useActionState(createStudents, undefined);
  const [programId, setProgramId] = useState("");
  const programBatches = useMemo(() => batches.filter((b) => b.program_id === programId), [batches, programId]);
  return (
    <form action={action} className="card space-y-3 p-4">
      <h2 className="font-semibold">{t("st.new")}</h2>
      <ProgramAndSubjects catalog={catalog} lang={lang} programId={programId} setProgramId={setProgramId} />
      {programId && (
        <div>
          <label className="label">{t("st.batchOpt")}</label>
          <select name="batch_id" className="input">
            <option value="">{t("common.none")}</option>
            {programBatches.map((b) => <option key={b.id} value={b.id}>{b.name}</option>)}
          </select>
        </div>
      )}
      <div>
        <label className="label">{t("st.lines")}</label>
        <textarea name="lines" rows={4} className="input font-mono text-sm"
          placeholder={lang === "bn" ? "রাফি আহমেদ, rafi\nতানিয়া ইসলাম, tania" : "Rafi Ahmed, rafi\nTania Islam, tania"} required />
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

export function ArchiveProgram({ id, archived, lang }: { id: string; archived: boolean; lang: Lang }) {
  const t = translator(lang);
  const [pending, start] = useTransition();
  return (
    <button className="text-xs text-muted hover:text-accent" disabled={pending}
      onClick={() => start(() => setProgramArchived(id, !archived))}>
      {archived ? t("prog.unarchive") : t("prog.archive")}
    </button>
  );
}

type Enrollment = { program_id: string; label: string; subjects: string[] };

export function StudentRow({ student, batches, memberOf, enrollments, catalog, lang }: {
  student: { id: string; full_name: string; username: string; medium: string; is_active: boolean; must_change_password: boolean };
  batches: B[]; memberOf: string[]; enrollments: Enrollment[]; catalog: ClientCatalog; lang: Lang;
}) {
  const t = translator(lang);
  const [pending, start] = useTransition();
  const [cred, setCred] = useState<Credential | null>(null);
  const [adding, setAdding] = useState(false);
  const [newProgram, setNewProgram] = useState("");
  const [newSubjects, setNewSubjects] = useState<string[]>([]);
  const mine = batches.filter((b) => memberOf.includes(b.id));
  const enrolledIds = enrollments.map((e) => e.program_id);
  const joinable = batches.filter((b) => !memberOf.includes(b.id) && b.program_id && enrolledIds.includes(b.program_id));
  const candidate = catalog.programs.find((p) => p.id === newProgram);

  return (
    <div className={`space-y-2 p-4 ${student.is_active ? "" : "opacity-50"}`}>
      <div className="flex flex-wrap items-center justify-between gap-2">
        <div>
          <div className="font-medium">{student.full_name}</div>
          <div className="text-xs text-muted">
            @{student.username}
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
          <button className="btn-ghost text-xs text-danger" disabled={pending}
            onClick={() => {
              if (confirm(`${student.full_name} (@${student.username})\n\n${t("st.confirmDelete")}`)) start(() => deleteStudent(student.id));
            }}>{t("common.delete")}</button>
        </div>
      </div>

      {/* Programs + subjects */}
      <div className="flex flex-wrap items-center gap-2 text-xs">
        {enrollments.map((e) => (
          <span key={e.program_id} className="rounded-full border border-accent px-2 py-1">
            {e.label} · {e.subjects.join(", ")}
            <button className="ml-1 text-muted" disabled={pending} onClick={() => start(() => unenroll(student.id, e.program_id))}>×</button>
          </span>
        ))}
        <button className="text-muted hover:text-accent" onClick={() => setAdding(!adding)}>+ {t("prog.choose")}</button>
      </div>
      {adding && (
        <div className="flex flex-wrap items-center gap-2 rounded-lg bg-surface-2 p-2 text-xs">
          <select className="input max-w-56 py-1 text-xs" value={newProgram} onChange={(e) => { setNewProgram(e.target.value); setNewSubjects([]); }}>
            <option value="">{t("common.choose")}</option>
            {catalog.programs.filter((p) => !enrolledIds.includes(p.id)).map((p) => <option key={p.id} value={p.id}>{p.label}</option>)}
          </select>
          {candidate?.subjects.map((s) => (
            <label key={s.id} className="flex items-center gap-1">
              <input type="checkbox" checked={newSubjects.includes(s.id)}
                onChange={(e) => setNewSubjects(e.target.checked ? [...newSubjects, s.id] : newSubjects.filter((x) => x !== s.id))} />
              {s.name}
            </label>
          ))}
          {candidate && newSubjects.length > 0 && (
            <button className="btn py-1 text-xs" disabled={pending}
              onClick={() => start(async () => { await enrollStudent(student.id, newProgram, newSubjects); setAdding(false); setNewProgram(""); })}>
              {t("common.save")}
            </button>
          )}
        </div>
      )}

      {/* Batches */}
      <div className="flex flex-wrap items-center gap-2 text-xs">
        {mine.map((b) => (
          <span key={b.id} className="rounded-full bg-surface-2 px-2 py-1">
            {b.name}
            <button className="ml-1 text-muted" title={t("st.removeBatch")} disabled={pending}
              onClick={() => start(() => removeFromBatch(student.id, b.id))}>×</button>
          </span>
        ))}
        {joinable.length > 0 && (
          <select className="rounded-full border border-border bg-transparent px-2 py-1" defaultValue="" disabled={pending}
            onChange={(e) => { const v = e.target.value; if (v) start(() => addToBatch(student.id, v)); }}>
            <option value="">{t("st.addBatch")}</option>
            {joinable.map((b) => <option key={b.id} value={b.id}>{b.name}</option>)}
          </select>
        )}
      </div>
      {cred && <CopyBox list={[cred]} lang={lang} />}
    </div>
  );
}
