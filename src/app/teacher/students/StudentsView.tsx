"use client";

import { useMemo, useState, useTransition } from "react";
import Link from "next/link";
import {
  Archive, ChevronDown, ClipboardPaste, FolderPlus, Layers, MessageCircle, MoreHorizontal, Search,
  UserPlus, Users, Copy, Check, X, KeyRound, Power, Trash2, Plus, Hourglass, PowerOff, BookOpen,
  FolderOpen, ChevronRight, CalendarClock, BarChart3, Settings2,
} from "lucide-react";
import { useRouter } from "next/navigation";
import { setProgramCookie, withP } from "@/lib/program-cookie";
import Menu, { MenuDivider, MenuItem } from "@/components/ui/Menu";
import SlideOver from "@/components/ui/SlideOver";
import ChipSelect from "@/components/ui/ChipSelect";
import { EmptyState, PageHeader } from "@/components/ui/basics";
import { useToast } from "@/components/ui/Toast";
import NewProgramWizard, { type ExistingProgram, type WizardExam } from "@/components/shell/NewProgramWizard";
import { USERNAME_PATTERN } from "@/lib/config";
import { num, translator, type Lang } from "@/lib/i18n/dict";
import {
  addToBatch, createBatch, createStudents, deleteStudent, enrollStudent, removeFromBatch,
  resetPassword, setActive, setProgramArchived, unenroll, type Credential,
} from "./actions";

export type SProgram = { id: string; label: string; suffix: string; subjects: { id: string; name: string }[] };
export type SBatch = { id: string; name: string; program_id: string | null; is_private: boolean; schedule: string | null; count: number; subject_ids: string[] };
export type SStudent = {
  id: string; full_name: string; username: string; is_active: boolean; must_change_password: boolean;
  batch_ids: string[]; enrollments: { program_id: string; label: string; subject_ids: string[]; subjects: string[] }[];
};
type Panel = null | "one" | "many" | "batch" | { student: string };

/** "Rafi Ahmed" + "h28" → "rafi_h28". Bangla names give "" (mentor types one). */
function suggestUsername(name: string, sfx: string) {
  const first = name.trim().split(/\s+/)[0]?.toLowerCase().replace(/[^a-z0-9]/g, "") ?? "";
  return first ? `${first}_${sfx}` : "";
}

function credText(list: Credential[]) {
  return list.map((c) => `${c.name}\nUsername: ${c.username}\nPassword: ${c.password}\nhttps://physics-darbar.vercel.app`).join("\n\n");
}

export default function StudentsView({
  lang, title, countLabel, activeProgram, programs, batches, allBatches, students, wizard, programRows, showArchive, hasAnyProgram,
}: {
  lang: Lang; title: string; countLabel: string; activeProgram: SProgram | null; programs: SProgram[];
  batches: SBatch[]; allBatches: SBatch[]; students: SStudent[];
  wizard: { exams: WizardExam[]; existing: ExistingProgram[] };
  programRows: { id: string; label: string; archived: boolean; count: number }[];
  showArchive: boolean; hasAnyProgram: boolean;
}) {
  const t = translator(lang);
  const toast = useToast();
  const [pending, start] = useTransition();
  const [panel, setPanel] = useState<Panel>(null);
  const [wizardOpen, setWizardOpen] = useState(false);
  const [tab, setTab] = useState<string>("all");
  const [q, setQ] = useState("");
  const router = useRouter();

  const batchName = (id: string) => allBatches.find((b) => b.id === id)?.name;
  const visible = useMemo(() => {
    const needle = q.trim().toLowerCase();
    return students.filter((s) =>
      (tab === "all" || s.batch_ids.includes(tab)) &&
      (!needle || s.full_name.toLowerCase().includes(needle) || s.username.includes(needle)));
  }, [students, tab, q]);

  const openStudent = panel && typeof panel === "object" ? students.find((s) => s.id === panel.student) ?? null : null;

  const addMenu = (
    <Menu label={t("s2.add")} panelClassName="w-60"
      trigger={<span className="btn"><Plus size={18} />{t("s2.add")}<ChevronDown size={16} /></span>}>
      {(close) => (
        <>
          <MenuItem icon={<FolderPlus size={16} />} onClick={() => { close(); setWizardOpen(true); }}>{t("s2.addProgram")}</MenuItem>
          <MenuItem icon={<Layers size={16} />} onClick={() => { close(); setPanel("batch"); }}>{t("s2.addBatch")}</MenuItem>
          <MenuDivider />
          <MenuItem icon={<UserPlus size={16} />} onClick={() => { close(); setPanel("one"); }}>{t("s2.addOne")}</MenuItem>
          <MenuItem icon={<ClipboardPaste size={16} />} onClick={() => { close(); setPanel("many"); }}>{t("s2.addMany")}</MenuItem>
        </>
      )}
    </Menu>
  );

  const pageMenu = activeProgram && (
    <Menu label={t("s2.more")} panelClassName="w-64" trigger={<span className="icon-btn"><MoreHorizontal size={20} /></span>}>
      {(close) => (
        <>
          <MenuItem icon={<Archive size={16} />} onClick={() => {
            close();
            start(async () => { await setProgramArchived(activeProgram.id, true); toast(t("s2.saved")); });
          }}>{t("s2.archiveProgram")}</MenuItem>
          <MenuItem as="a" href="/teacher/students?archived=1" icon={<Layers size={16} />}>{t("s2.archiveTitle")}</MenuItem>
        </>
      )}
    </Menu>
  );

  return (
    <div>
      <PageHeader title={<>{title} <span className="text-muted">({countLabel})</span></>} action={<>{pageMenu}{addMenu}</>} />

      {showArchive && (
        <section className="card mb-6 p-4">
          <div className="mb-3 flex items-start justify-between gap-3">
            <h2 className="t-section">{t("s2.archiveTitle")}</h2>
            <Link href="/teacher/students" className="icon-btn" aria-label={t("shell.close")} title={t("shell.close")}><X size={18} /></Link>
          </div>
          <ul className="divide-y divide-border">
            {programRows.map((p) => (
              <li key={p.id} className={`flex items-center gap-3 py-2.5 ${p.archived ? "text-muted" : ""}`}>
                <span className="flex-1">{p.label} <span className="t-small text-muted">· {num(p.count, lang)} {t("s2.studentsCount")}</span></span>
                <button type="button" className="btn-ghost btn-sm" disabled={pending}
                  onClick={() => start(async () => { await setProgramArchived(p.id, !p.archived); toast(t("s2.saved")); })}>
                  {p.archived ? t("prog.unarchive") : t("prog.archive")}
                </button>
              </li>
            ))}
          </ul>
        </section>
      )}

      {!hasAnyProgram ? (
        <EmptyState icon={<FolderPlus size={26} />} title={t("s2.noProgram")} body={t("s2.noProgramBody")}
          action={<button type="button" className="btn" onClick={() => setWizardOpen(true)}><Plus size={18} />{t("s2.addProgram")}</button>} />
      ) : (
        <>
          {/* Batch tabs + search */}
          <div className="mb-4 flex flex-col gap-3 lg:flex-row lg:items-center">
            <div className="no-scrollbar -mx-4 flex gap-2 overflow-x-auto px-4 lg:mx-0 lg:flex-1 lg:px-0">
              <button type="button" className="chip" data-active={tab === "all"} onClick={() => setTab("all")}>
                {t("s2.everyone")} <span className="text-muted">{num(students.length, lang)}</span>
              </button>
              {batches.map((b) => (
                <button key={b.id} type="button" className="chip" data-active={tab === b.id} onClick={() => setTab(b.id)}>
                  {b.name} <span className="text-muted">{num(b.count, lang)}</span>
                </button>
              ))}
              <button type="button" className="chip text-muted" onClick={() => setPanel("batch")}><Plus size={14} />{t("s2.addBatch")}</button>
            </div>
            <label className="relative lg:w-72">
              <Search size={16} className="pointer-events-none absolute left-3 top-1/2 -translate-y-1/2 text-muted" />
              <input className="input pl-9" placeholder={t("s2.search")} value={q} onChange={(e) => setQ(e.target.value)} />
            </label>
          </div>

          {!activeProgram && programRows.filter((p) => !p.archived).length > 0 && tab === "all" && !q && (
            <div className="mb-4 grid gap-2 sm:grid-cols-2 lg:grid-cols-3">
              {programRows.filter((p) => !p.archived).map((p) => (
                <button key={p.id} type="button" onClick={() => { setProgramCookie(p.id); router.push(`/teacher/students?p=${p.id}`); }}
                  className="card card-hover flex items-center gap-3 p-3 text-left">
                  <span className="flex h-10 w-10 flex-none items-center justify-center rounded-xl bg-accent-soft text-accent"><FolderOpen size={18} /></span>
                  <span className="min-w-0 flex-1">
                    <span className="block truncate font-semibold">{p.label}</span>
                    <span className="t-small text-muted"><Users size={12} className="mr-1 inline" />{num(p.count, lang)} · <Layers size={12} className="mx-1 inline" />{num(allBatches.filter((b) => b.program_id === p.id).length, lang)}</span>
                  </span>
                  <ChevronRight size={18} className="text-muted" />
                </button>
              ))}
            </div>
          )}

          {tab !== "all" && (() => {
            const b = allBatches.find((x) => x.id === tab);
            if (!b) return null;
            const prog = programs.find((p) => p.id === b.program_id);
            const subj = (prog?.subjects ?? []).filter((x) => b.subject_ids.includes(x.id)).map((x) => x.name);
            return (
              <div className="card mb-4 flex flex-wrap items-center gap-3 p-4">
                <span className="flex h-10 w-10 flex-none items-center justify-center rounded-xl bg-accent-soft text-accent"><Layers size={18} /></span>
                <div className="min-w-0 flex-1">
                  <div className="font-semibold">{b.name}</div>
                  <div className="t-small flex flex-wrap gap-x-3 text-muted">
                    <span><Users size={12} className="mr-1 inline" />{num(b.count, lang)}</span>
                    {subj.length > 0 && <span><BookOpen size={12} className="mr-1 inline" />{subj.join(", ")}</span>}
                    {b.schedule && <span><CalendarClock size={12} className="mr-1 inline" />{b.schedule}</span>}
                  </div>
                </div>
                <Link href={`/teacher/reports?batch=${b.id}`} className="btn-ghost btn-sm"><BarChart3 size={15} />{t("nav.report")}</Link>
              </div>
            );
          })()}

          {students.length === 0 ? (
            <EmptyState icon={<Users size={26} />} title={t("s2.noneInProgram")}
              action={<>
                <button type="button" className="btn" onClick={() => setPanel("one")}><UserPlus size={18} />{t("s2.firstStudent")}</button>
                <button type="button" className="btn-ghost" onClick={() => setPanel("many")}><ClipboardPaste size={18} />{t("s2.pasteList")}</button>
              </>} />
          ) : visible.length === 0 ? (
            <p className="card p-6 text-center text-sm text-muted">{t("s2.noMatch")}</p>
          ) : (
            <ul className="card divide-y divide-border overflow-hidden">
              {visible.map((s) => {
                const scoped = activeProgram ? s.enrollments.filter((e) => e.program_id === activeProgram.id) : s.enrollments;
                const bNames = s.batch_ids.map(batchName).filter(Boolean).join(", ");
                return (
                  <li key={s.id} className="flex items-center hover:bg-surface-2">
                    <Link href={`/teacher/students/${s.id}`}
                      className={`flex min-w-0 flex-1 items-center gap-3 py-3 pl-4 text-left ${s.is_active ? "" : "opacity-55"}`}>
                      <span className={`flex h-10 w-10 flex-none items-center justify-center rounded-full text-sm font-semibold ${s.must_change_password ? "border border-dashed border-border text-muted" : "bg-accent-soft text-accent"}`}>
                        {s.full_name.trim()[0]?.toUpperCase()}
                      </span>
                      <span className="min-w-0 flex-1">
                        <span className="block truncate font-medium">{s.full_name}</span>
                        <span className="t-small flex min-w-0 items-center gap-3 text-muted">
                          <span className="num truncate">@{s.username}</span>
                          {bNames && <span className="inline-flex min-w-0 items-center gap-1"><Layers size={13} className="flex-none" /><span className="truncate">{bNames}</span></span>}
                          {scoped.length > 0 && <span className="hidden min-w-0 items-center gap-1 sm:inline-flex"><BookOpen size={13} className="flex-none" /><span className="truncate">{scoped.flatMap((e) => e.subjects).join(", ")}</span></span>}
                        </span>
                      </span>
                      {s.must_change_password && (
                        <span title={t("s2.firstLogin")} className="inline-flex items-center gap-1 rounded-full border border-border px-2 text-xs leading-6 text-muted">
                          <Hourglass size={12} /><span className="hidden sm:inline">{t("s2.firstLogin")}</span>
                        </span>
                      )}
                      {!s.is_active && (
                        <span title={t("s2.inactive")} className="inline-flex items-center gap-1 rounded-full border border-border px-2 text-xs leading-6 text-muted">
                          <PowerOff size={12} /><span className="hidden sm:inline">{t("s2.inactive")}</span>
                        </span>
                      )}
                    </Link>
                    <button type="button" className="icon-btn mx-2 flex-none" aria-label={t("s2.more")} title={t("s2.more")}
                      onClick={() => setPanel({ student: s.id })}><MoreHorizontal size={18} /></button>
                  </li>
                );
              })}
            </ul>
          )}
        </>
      )}

      <NewProgramWizard open={wizardOpen} onClose={() => setWizardOpen(false)} lang={lang} exams={wizard.exams} existing={wizard.existing} />

      <AddOnePanel open={panel === "one"} onClose={() => setPanel(null)} lang={lang}
        programs={programs} activeProgram={activeProgram} batches={allBatches} defaultBatch={tab !== "all" ? tab : null} />
      <AddManyPanel open={panel === "many"} onClose={() => setPanel(null)} lang={lang}
        programs={programs} activeProgram={activeProgram} batches={allBatches} defaultBatch={tab !== "all" ? tab : null} />
      <BatchPanel open={panel === "batch"} onClose={() => setPanel(null)} lang={lang} programs={programs} activeProgram={activeProgram} />
      {openStudent && (
        <ProfilePanel student={openStudent} onClose={() => setPanel(null)} lang={lang} programs={programs} batches={allBatches} />
      )}
    </div>
  );
}

// ───────────────────────── shared pieces

function ProgramPicker({ lang, programs, activeProgram, value, onChange }: {
  lang: Lang; programs: SProgram[]; activeProgram: SProgram | null; value: string; onChange: (v: string) => void;
}) {
  const t = translator(lang);
  if (activeProgram) {
    return (
      <div>
        <span className="label">{t("s2.program")}</span>
        <div className="chip" data-active="true">{activeProgram.label}</div>
      </div>
    );
  }
  return (
    <div>
      <span className="label">{t("s2.program")}</span>
      <p className="t-small mb-2 text-muted">{t("s2.needProgram")}</p>
      <ChipSelect value={value || null} onChange={(v) => onChange(v as string)}
        options={programs.map((p) => ({ value: p.id, label: p.label }))} />
    </div>
  );
}

function SubjectAndBatch({ lang, program, batches, subjects, setSubjects, batch, setBatch }: {
  lang: Lang; program: SProgram | undefined; batches: SBatch[];
  subjects: string[]; setSubjects: (v: string[]) => void; batch: string; setBatch: (v: string) => void;
}) {
  const t = translator(lang);
  if (!program) return null;
  const mine = batches.filter((b) => b.program_id === program.id);
  return (
    <>
      <div>
        <span className="label">{t("s2.subjects")}</span>
        {program.subjects.length === 0
          ? <p className="text-sm text-warn">{t("prog.noSyllabus")}</p>
          : <ChipSelect multiple value={subjects} onChange={(v) => setSubjects(v as string[])}
              options={program.subjects.map((s) => ({ value: s.id, label: s.name }))} />}
      </div>
      {mine.length > 0 && (
        <div>
          <span className="label">{t("s2.batch")} {t("common.optional")}</span>
          <ChipSelect value={batch || "none"} onChange={(v) => setBatch(v === "none" ? "" : (v as string))}
            options={[{ value: "none", label: t("s2.noBatchChip") }, ...mine.map((b) => ({ value: b.id, label: b.name }))]} />
        </div>
      )}
    </>
  );
}

function CredentialCard({ list, lang }: { list: Credential[]; lang: Lang }) {
  const t = translator(lang);
  const [copied, setCopied] = useState(false);
  const text = credText(list);
  return (
    <div className="space-y-3 rounded-[var(--radius-card)] border border-ok/60 bg-ok/5 p-4">
      <div className="space-y-3">
        {list.map((c) => (
          <div key={c.username} className="space-y-0.5">
            <div className="font-semibold">{c.name}</div>
            <div className="num text-sm">Username: <b>{c.username}</b></div>
            <div className="num text-sm">Password: <b>{c.password}</b></div>
          </div>
        ))}
      </div>
      <div className="flex flex-wrap gap-2">
        <button type="button" className="btn-ghost btn-sm"
          onClick={() => { navigator.clipboard.writeText(text); setCopied(true); setTimeout(() => setCopied(false), 2000); }}>
          {copied ? <Check size={15} className="text-ok" /> : <Copy size={15} />}{copied ? t("s2.copied") : t("s2.copy")}
        </button>
        <a className="btn-ghost btn-sm" target="_blank" rel="noreferrer" href={`https://wa.me/?text=${encodeURIComponent(text)}`}>
          <MessageCircle size={15} />{t("s2.whatsapp")}
        </a>
      </div>
      <p className="t-small text-muted">{t("s2.pwOnce")}</p>
    </div>
  );
}

function usePanelProgram(activeProgram: SProgram | null, programs: SProgram[]) {
  const [pid, setPid] = useState(activeProgram?.id ?? "");
  const id = activeProgram?.id ?? pid;
  const program = programs.find((p) => p.id === id);
  return { id, program, setPid };
}

// ───────────────────────── add one

function AddOnePanel({ open, onClose, lang, programs, activeProgram, batches, defaultBatch }: {
  open: boolean; onClose: () => void; lang: Lang; programs: SProgram[]; activeProgram: SProgram | null;
  batches: SBatch[]; defaultBatch: string | null;
}) {
  const t = translator(lang);
  const toast = useToast();
  const { id: programId, program, setPid } = usePanelProgram(activeProgram, programs);
  const [name, setName] = useState("");
  const [username, setUsername] = useState("");
  const [touchedUser, setTouchedUser] = useState(false);
  const [subjects, setSubjects] = useState<string[] | null>(null);
  const [batch, setBatch] = useState<string | null>(null);
  const [created, setCreated] = useState<Credential[] | null>(null);
  const [error, setError] = useState<string | null>(null);
  const [pending, start] = useTransition();

  const bat = batch ?? defaultBatch ?? "";
  // Nothing pre-ticked: each student takes his own subjects. Inside a batch, that batch's subjects are the default.
  const subj = subjects ?? batches.find((b) => b.id === bat)?.subject_ids ?? [];
  const user = touchedUser ? username : suggestUsername(name, program?.suffix ?? "");
  const userOk = USERNAME_PATTERN.test(user);

  function reset() { setName(""); setUsername(""); setTouchedUser(false); setCreated(null); setError(null); }
  function close() { onClose(); setTimeout(() => { reset(); setSubjects(null); setBatch(null); }, 250); }

  function submit() {
    if (!program || !name.trim() || !userOk || subj.length === 0) return;
    setError(null);
    const fd = new FormData();
    fd.set("program_id", programId);
    subj.forEach((s) => fd.append("subject_id", s));
    if (bat) fd.set("batch_id", bat);
    fd.set("lines", `${name.trim()}, ${user}`);
    start(async () => {
      const r = await createStudents(undefined, fd);
      if (r?.error) setError(r.error);
      else if (r?.failed?.length) setError(r.failed.join("\n"));
      else if (r?.created?.length) { setCreated(r.created); toast(t("s2.createdOne")); }
    });
  }

  return (
    <SlideOver open={open} onClose={close} title={t("s2.addOne")} description={program?.label} closeLabel={t("shell.close")}
      footer={created
        ? <><button type="button" className="btn-quiet" onClick={close}>{t("shell.close")}</button><button type="button" className="btn" onClick={reset}><UserPlus size={17} />{t("s2.another")}</button></>
        : <><button type="button" className="btn-quiet" onClick={close}>{t("common.cancel")}</button>
            <button type="button" className="btn" disabled={pending || !program || !name.trim() || !userOk || subj.length === 0} onClick={submit}>{t("s2.createBtn")}</button></>}>
      {created ? (
        <div className="space-y-3"><p className="t-section">{t("s2.loginInfo")}</p><CredentialCard list={created} lang={lang} /></div>
      ) : (
        <form className="space-y-5" onSubmit={(e) => { e.preventDefault(); submit(); }}>
          <ProgramPicker lang={lang} programs={programs} activeProgram={activeProgram} value={programId} onChange={(v) => { setPid(v); setSubjects(null); setBatch(null); }} />
          <div>
            <label className="label" htmlFor="s2-name">{t("s2.name")}</label>
            <input id="s2-name" data-autofocus className="input" value={name} placeholder={t("s2.namePh")} onChange={(e) => setName(e.target.value)} />
          </div>
          <div>
            <label className="label" htmlFor="s2-user">{t("s2.username")}</label>
            <input id="s2-user" className="input num" value={user} aria-invalid={!!user && !userOk}
              onChange={(e) => { setTouchedUser(true); setUsername(e.target.value.toLowerCase().trim()); }} />
            <p className={user && !userOk ? "field-error" : "t-small mt-1 text-muted"}>{user && !userOk ? t("st.err.badUser") : t("s2.usernameHelp")}</p>
          </div>
          <SubjectAndBatch lang={lang} program={program} batches={batches} subjects={subj} setSubjects={setSubjects} batch={bat} setBatch={setBatch} />
          {error && <p className="field-error whitespace-pre-line">{error}</p>}
          <button type="submit" hidden />
        </form>
      )}
    </SlideOver>
  );
}

// ───────────────────────── add many (paste)

function AddManyPanel({ open, onClose, lang, programs, activeProgram, batches, defaultBatch }: {
  open: boolean; onClose: () => void; lang: Lang; programs: SProgram[]; activeProgram: SProgram | null;
  batches: SBatch[]; defaultBatch: string | null;
}) {
  const t = translator(lang);
  const toast = useToast();
  const { id: programId, program, setPid } = usePanelProgram(activeProgram, programs);
  const [text, setText] = useState("");
  const [subjects, setSubjects] = useState<string[] | null>(null);
  const [batch, setBatch] = useState<string | null>(null);
  const [result, setResult] = useState<{ created: Credential[]; failed: string[] } | null>(null);
  const [error, setError] = useState<string | null>(null);
  const [pending, start] = useTransition();

  const bat = batch ?? defaultBatch ?? "";
  // Nothing pre-ticked: each student takes his own subjects. Inside a batch, that batch's subjects are the default.
  const subj = subjects ?? batches.find((b) => b.id === bat)?.subject_ids ?? [];

  const rows = useMemo(() => {
    const lines = text.split("\n").map((l) => l.trim()).filter(Boolean);
    const seen = new Map<string, number>();
    const parsed = lines.map((l) => {
      const [n, u] = l.split(/\t|,/).map((x) => x?.trim() ?? "");
      const username = (u || suggestUsername(n, program?.suffix ?? "")).toLowerCase();
      seen.set(username, (seen.get(username) ?? 0) + 1);
      return { name: n, username };
    });
    return parsed.map((r) => ({
      ...r,
      problem: !r.name ? t("st.err.noName")
        : !r.username ? t("s2.bulkNoUser")
        : !USERNAME_PATTERN.test(r.username) ? t("st.err.badUser")
        : (seen.get(r.username) ?? 0) > 1 ? t("s2.bulkDup") : null,
    }));
  }, [text, program, t]);
  const good = rows.filter((r) => !r.problem);

  function close() { onClose(); setTimeout(() => { setText(""); setResult(null); setError(null); setSubjects(null); setBatch(null); }, 250); }
  function submit() {
    if (!program || good.length === 0 || subj.length === 0) return;
    const fd = new FormData();
    fd.set("program_id", programId);
    subj.forEach((s) => fd.append("subject_id", s));
    if (bat) fd.set("batch_id", bat);
    fd.set("lines", good.map((r) => `${r.name}, ${r.username}`).join("\n"));
    setError(null);
    start(async () => {
      const r = await createStudents(undefined, fd);
      if (r?.error) { setError(r.error); return; }
      setResult({ created: r?.created ?? [], failed: r?.failed ?? [] });
      if (r?.created?.length) toast(`${num(r.created.length, lang)} ${t("st.created")}`);
    });
  }

  return (
    <SlideOver open={open} onClose={close} size="lg" title={t("s2.addMany")} description={program?.label} closeLabel={t("shell.close")}
      footer={result
        ? <button type="button" className="btn" onClick={close}>{t("shell.close")}</button>
        : <><button type="button" className="btn-quiet" onClick={close}>{t("common.cancel")}</button>
            <button type="button" className="btn" disabled={pending || !program || good.length === 0 || subj.length === 0} onClick={submit}>
              {t("s2.bulkCreate")} ({num(good.length, lang)})
            </button></>}>
      {result ? (
        <div className="space-y-4">
          {result.created.length > 0 && <CredentialCard list={result.created} lang={lang} />}
          {result.failed.length > 0 && (
            <div><p className="label">{t("s2.failed")}</p>
              <ul className="space-y-1 text-sm text-danger">{result.failed.map((f) => <li key={f}>✗ {f}</li>)}</ul></div>
          )}
        </div>
      ) : (
        <div className="space-y-5">
          <ProgramPicker lang={lang} programs={programs} activeProgram={activeProgram} value={programId} onChange={(v) => { setPid(v); setSubjects(null); setBatch(null); }} />
          <div>
            <p className="t-small mb-2 text-muted">{t("s2.bulkHelp")}</p>
            <textarea data-autofocus rows={6} className="input num text-sm" value={text} onChange={(e) => setText(e.target.value)}
              placeholder={"Rafi Ahmed, rafi_h28\nTania Islam\tTania_h28"} />
          </div>
          {rows.length > 0 && (
            <div>
              <p className="label">{t("s2.bulkPreview")} · {num(good.length, lang)}/{num(rows.length, lang)}</p>
              <div className="overflow-hidden rounded-[var(--radius-control)] border border-border">
                <table className="w-full text-sm">
                  <tbody className="divide-y divide-border">
                    {rows.map((r, i) => (
                      <tr key={i} className={r.problem ? "bg-danger/10" : ""}>
                        <td className="px-3 py-2">{r.name || "—"}</td>
                        <td className="num px-3 py-2">{r.username || "—"}</td>
                        <td className={`px-3 py-2 text-right text-xs ${r.problem ? "text-danger" : "text-ok"}`}>{r.problem ?? `✓ ${t("s2.bulkOk")}`}</td>
                      </tr>
                    ))}
                  </tbody>
                </table>
              </div>
            </div>
          )}
          <SubjectAndBatch lang={lang} program={program} batches={batches} subjects={subj} setSubjects={setSubjects} batch={bat} setBatch={setBatch} />
          {error && <p className="field-error">{error}</p>}
        </div>
      )}
    </SlideOver>
  );
}

// ───────────────────────── new batch

function BatchPanel({ open, onClose, lang, programs, activeProgram }: {
  open: boolean; onClose: () => void; lang: Lang; programs: SProgram[]; activeProgram: SProgram | null;
}) {
  const t = translator(lang);
  const toast = useToast();
  const { id: programId, program, setPid } = usePanelProgram(activeProgram, programs);
  const [name, setName] = useState("");
  const [schedule, setSchedule] = useState("");
  const [priv, setPriv] = useState(false);
  const [subjects, setSubjects] = useState<string[] | null>(null);
  const [error, setError] = useState<string | null>(null);
  const [pending, start] = useTransition();
  const subj = subjects ?? [];

  function close() { onClose(); setTimeout(() => { setName(""); setSchedule(""); setPriv(false); setSubjects(null); setError(null); }, 250); }
  function submit() {
    if (!program || !name.trim() || subj.length === 0) return;
    const fd = new FormData();
    fd.set("program_id", programId); fd.set("name", name.trim()); fd.set("schedule", schedule);
    if (priv) fd.set("is_private", "on");
    subj.forEach((s) => fd.append("subject_id", s));
    start(async () => {
      const r = await createBatch(undefined, fd);
      if (r?.error) setError(r.error); else { toast(t("s2.batchCreated")); close(); }
    });
  }

  return (
    <SlideOver open={open} onClose={close} title={t("s2.addBatch")} description={program?.label} closeLabel={t("shell.close")}
      footer={<><button type="button" className="btn-quiet" onClick={close}>{t("common.cancel")}</button>
        <button type="button" className="btn" disabled={pending || !program || !name.trim() || subj.length === 0} onClick={submit}>{t("s2.createBtn")}</button></>}>
      <form className="space-y-5" onSubmit={(e) => { e.preventDefault(); submit(); }}>
        <ProgramPicker lang={lang} programs={programs} activeProgram={activeProgram} value={programId} onChange={(v) => { setPid(v); setSubjects(null); }} />
        <div>
          <label className="label" htmlFor="b-name">{t("s2.batchName")}</label>
          <input id="b-name" data-autofocus className="input" value={name} placeholder={t("s2.batchNamePh")} onChange={(e) => setName(e.target.value)} />
        </div>
        <div>
          <label className="label" htmlFor="b-sch">{t("s2.schedule")}</label>
          <input id="b-sch" className="input" value={schedule} placeholder={t("s2.schedulePh")} onChange={(e) => setSchedule(e.target.value)} />
        </div>
        {program && (
          <div>
            <span className="label">{t("s2.subjects")}</span>
            <ChipSelect multiple value={subj} onChange={(v) => setSubjects(v as string[])} options={program.subjects.map((s) => ({ value: s.id, label: s.name }))} />
          </div>
        )}
        <label className="flex min-h-[44px] cursor-pointer items-center gap-3">
          <input type="checkbox" className="h-5 w-5 accent-[var(--accent)]" checked={priv} onChange={(e) => setPriv(e.target.checked)} />
          <span>{t("s2.private")}</span>
        </label>
        {error && <p className="field-error">{error}</p>}
        <button type="submit" hidden />
      </form>
    </SlideOver>
  );
}

// ───────────────────────── student profile

/** "Manage" button on the student profile page: opens the same panel as the list's ⋯. */
export function ManageStudent({ student, lang, programs, batches, label }: {
  student: SStudent; lang: Lang; programs: SProgram[]; batches: SBatch[]; label: string;
}) {
  const [open, setOpen] = useState(false);
  return (
    <>
      <button type="button" className="btn-ghost" onClick={() => setOpen(true)}><Settings2 size={17} />{label}</button>
      {open && <ProfilePanel student={student} onClose={() => setOpen(false)} lang={lang} programs={programs} batches={batches} />}
    </>
  );
}

function ProfilePanel({ student, onClose, lang, programs, batches }: {
  student: SStudent; onClose: () => void; lang: Lang; programs: SProgram[]; batches: SBatch[];
}) {
  const t = translator(lang);
  const toast = useToast();
  const [pending, start] = useTransition();
  const [cred, setCred] = useState<Credential | null>(null);
  const [adding, setAdding] = useState(false);
  const [newProgram, setNewProgram] = useState("");
  const [newSubjects, setNewSubjects] = useState<string[]>([]);
  const [confirmDel, setConfirmDel] = useState<string | null>(null);
  const router = useRouter();

  const enrolledIds = student.enrollments.map((e) => e.program_id);
  const myBatches = batches.filter((b) => student.batch_ids.includes(b.id));
  const joinable = batches.filter((b) => !student.batch_ids.includes(b.id) && b.program_id && enrolledIds.includes(b.program_id));
  const candidate = programs.find((p) => p.id === newProgram);
  const run = (fn: () => Promise<unknown>, msg = t("s2.saved")) => start(async () => { await fn(); toast(msg); });

  return (
    <SlideOver open onClose={onClose} title={student.full_name} closeLabel={t("shell.close")}
      description={<span><span className="num">@{student.username}</span>{student.must_change_password && ` · ${t("s2.firstLogin")}`}{!student.is_active && ` · ${t("s2.inactive")}`}</span>}>
      <div className="space-y-6">
        {cred && <CredentialCard list={[cred]} lang={lang} />}

        <section className="space-y-2">
          <h3 className="label">{t("s2.programs")}</h3>
          {student.enrollments.map((e) => (
            <div key={e.program_id} className="flex items-start gap-2 rounded-[var(--radius-control)] border border-border p-3">
              <div className="min-w-0 flex-1">
                <div className="font-medium">{e.label}</div>
                <div className="t-small text-muted">{e.subjects.join(", ")}</div>
              </div>
              <button type="button" className="icon-btn -m-2" aria-label={t("common.remove")} title={t("common.remove")} disabled={pending}
                onClick={() => run(() => unenroll(student.id, e.program_id))}><X size={16} /></button>
            </div>
          ))}
          {!adding ? (
            <button type="button" className="btn-quiet btn-sm" onClick={() => setAdding(true)}><Plus size={15} />{t("s2.addToProgram")}</button>
          ) : (
            <div className="space-y-3 rounded-[var(--radius-control)] bg-surface-2 p-3">
              <ChipSelect value={newProgram || null} onChange={(v) => { setNewProgram(v as string); setNewSubjects([]); }}
                options={programs.filter((p) => !enrolledIds.includes(p.id)).map((p) => ({ value: p.id, label: p.label }))} />
              {candidate && (
                <ChipSelect multiple value={newSubjects} onChange={(v) => setNewSubjects(v as string[])}
                  options={candidate.subjects.map((s) => ({ value: s.id, label: s.name }))} />
              )}
              <div className="flex gap-2">
                <button type="button" className="btn btn-sm" disabled={pending || !candidate || newSubjects.length === 0}
                  onClick={() => run(async () => { await enrollStudent(student.id, newProgram, newSubjects); setAdding(false); setNewProgram(""); })}>
                  {t("common.save")}
                </button>
                <button type="button" className="btn-quiet btn-sm" onClick={() => setAdding(false)}>{t("common.cancel")}</button>
              </div>
            </div>
          )}
        </section>

        <section className="space-y-2">
          <h3 className="label">{t("s2.batches")}</h3>
          <div className="flex flex-wrap gap-2">
            {myBatches.map((b) => (
              <span key={b.id} className="chip" data-active="true">
                {b.name}
                <button type="button" aria-label={t("st.removeBatch")} disabled={pending}
                  onClick={() => run(() => removeFromBatch(student.id, b.id))}><X size={14} /></button>
              </span>
            ))}
            {joinable.map((b) => (
              <button key={b.id} type="button" className="chip text-muted" disabled={pending}
                onClick={() => run(() => addToBatch(student.id, b.id))}><Plus size={14} />{b.name}</button>
            ))}
          </div>
        </section>

        <section className="space-y-1 border-t border-border pt-4">
          <button type="button" className="btn-quiet w-full justify-start" disabled={pending}
            onClick={() => start(async () => {
              const r = await resetPassword(student.id);
              if ("password" in r) { setCred(r); toast(t("s2.pwReset")); } else toast(r.error, { tone: "danger" });
            })}><KeyRound size={17} />{t("s2.resetPw")}</button>
          <button type="button" className="btn-quiet w-full justify-start" disabled={pending}
            onClick={() => run(() => setActive(student.id, !student.is_active))}>
            <Power size={17} />{student.is_active ? t("s2.deactivate") : t("s2.activate")}
          </button>
          {confirmDel === null ? (
            <button type="button" className="btn-quiet w-full justify-start !text-danger" onClick={() => setConfirmDel("")}>
              <Trash2 size={17} />{t("s2.delete")}
            </button>
          ) : (
            <div className="space-y-2 rounded-[var(--radius-control)] border border-danger/50 bg-danger/5 p-3">
              <p className="text-sm">{t("s2.deleteHelp")} <b className="num">{student.username}</b></p>
              <input className="input num" value={confirmDel} onChange={(e) => setConfirmDel(e.target.value)} />
              <div className="flex gap-2">
                <button type="button" className="btn-danger btn-sm" disabled={pending || confirmDel !== student.username}
                  onClick={() => start(async () => { await deleteStudent(student.id); toast(t("s2.deleted")); onClose(); router.push(withP("/teacher/students")); })}>
                  <Trash2 size={15} />{t("s2.delete")}
                </button>
                <button type="button" className="btn-quiet btn-sm" onClick={() => setConfirmDel(null)}>{t("common.cancel")}</button>
              </div>
            </div>
          )}
        </section>
      </div>
    </SlideOver>
  );
}
