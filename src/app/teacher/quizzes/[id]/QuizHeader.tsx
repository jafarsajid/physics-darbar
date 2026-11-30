"use client";

import { withP } from "@/lib/program-cookie";
import { useMemo, useState, useTransition } from "react";
import { useRouter } from "next/navigation";
import { ArrowLeft, BookOpen, Check, CircleHelp, MoreHorizontal, Pencil, Search, Send, Timer, Trash2, X } from "lucide-react";
import { Meta } from "@/components/ui/basics";
import Link from "next/link";
import Menu, { MenuItem } from "@/components/ui/Menu";
import SlideOver from "@/components/ui/SlideOver";
import ChipSelect from "@/components/ui/ChipSelect";
import { useToast } from "@/components/ui/Toast";
import { num, translator, type Key, type Lang } from "@/lib/i18n/dict";
import { assignQuizTo, deleteAssignment, deleteQuiz, updateQuiz } from "../actions";

type Kind = "practice" | "quiz" | "exam";

export default function QuizHeader({ lang, quiz, kindLabel, context, chapters, count, batches, students }: {
  lang: Lang; quiz: { id: string; title: string; kind: Kind; minutes: number | null };
  kindLabel: string; context: string; chapters: string[]; count: number;
  batches: { id: string; name: string }[]; students: { id: string; name: string; username: string }[];
}) {
  const t = translator(lang);
  const router = useRouter();
  const toast = useToast();
  const [pending, start] = useTransition();
  const [assignOpen, setAssignOpen] = useState(false);
  const [editOpen, setEditOpen] = useState(false);

  return (
    <header className="mb-4 space-y-3">
      <Link href="/teacher/quizzes" className="t-small inline-flex items-center gap-1 text-muted hover:text-text"><ArrowLeft size={14} />{t("qb.title")}</Link>
      <div className="flex flex-col gap-3 sm:flex-row sm:items-start">
        <div className="min-w-0 flex-1">
          <h1 className="t-page">{quiz.title}</h1>
          <p className="mt-1 flex flex-wrap items-center gap-x-4 gap-y-1 text-sm">
            <span className="font-medium text-accent">{kindLabel}</span>
            <Meta icon={CircleHelp} label={t("qb.tabQuestions")}>{num(count, lang)}</Meta>
            <Meta icon={Timer} label={t("qb.time")}>{quiz.minutes ? `${num(quiz.minutes, lang)} ${t("sh.min")}` : t("qb.noTime")}</Meta>
            {context && <Meta icon={BookOpen}>{context}</Meta>}
          </p>
          {chapters.length > 0 && (
            <div className="mt-2 flex flex-wrap gap-1.5">{chapters.map((c) => <span key={c} className="chip !min-h-[28px] !py-0 text-xs">{c}</span>)}</div>
          )}
        </div>
        <div className="flex flex-none gap-2">
          <Menu label={t("s2.more")} panelClassName="w-56" trigger={<span className="icon-btn"><MoreHorizontal size={20} /></span>}>
            {(close) => (
              <>
                <MenuItem icon={<Pencil size={16} />} onClick={() => { close(); setEditOpen(true); }}>{t("qb.edit")}</MenuItem>
                <MenuItem danger icon={<Trash2 size={16} />} onClick={() => {
                  close();
                  if (confirm(t("qb.confirmDelete"))) start(async () => { await deleteQuiz(quiz.id); router.push(withP("/teacher/quizzes")); });
                }}>{t("qb.delete")}</MenuItem>
              </>
            )}
          </Menu>
          <button type="button" className="btn flex-1 sm:flex-none" disabled={pending}
            onClick={() => (count === 0 ? toast(t("qb.needQuestions"), { tone: "warn" }) : setAssignOpen(true))}>
            <Send size={17} />{t("qb.assign")}
          </button>
        </div>
      </div>
      <AssignPanel open={assignOpen} onClose={() => setAssignOpen(false)} lang={lang} quizId={quiz.id} kind={quiz.kind}
        batches={batches} students={students} />
      <EditPanel open={editOpen} onClose={() => setEditOpen(false)} lang={lang} quiz={quiz} />
    </header>
  );
}

function AssignPanel({ open, onClose, lang, quizId, kind, batches, students }: {
  open: boolean; onClose: () => void; lang: Lang; quizId: string; kind: Kind;
  batches: { id: string; name: string }[]; students: { id: string; name: string; username: string }[];
}) {
  const t = translator(lang);
  const toast = useToast();
  const [pending, start] = useTransition();
  const [batchIds, setBatchIds] = useState<string[]>([]);
  const [studentIds, setStudentIds] = useState<string[]>([]);
  const [q, setQ] = useState("");
  const [when, setWhen] = useState<"now" | "later">("now");
  const [opensAt, setOpensAt] = useState("");
  const [dueAt, setDueAt] = useState("");
  const [attempts, setAttempts] = useState(kind === "practice" ? "10" : "1");
  const [instructions, setInstructions] = useState("");

  const found = useMemo(() => {
    const n = q.trim().toLowerCase();
    return n ? students.filter((s) => s.name.toLowerCase().includes(n) || s.username.includes(n)).slice(0, 8) : [];
  }, [q, students]);
  const can = batchIds.length + studentIds.length > 0 && (when === "now" || opensAt) && Number(attempts) >= 1;

  function submit() {
    start(async () => {
      const r = await assignQuizTo(quizId, {
        batchIds, studentIds, opensAt: when === "later" ? opensAt : null, dueAt: dueAt || null,
        attempts: Math.max(1, Math.floor(Number(attempts))), instructions: instructions || null,
      });
      if ("error" in r && r.error) { toast(r.error, { tone: "danger" }); return; }
      toast(`${num((r as { people: number }).people, lang)}${lang === "bn" ? " " : ""}${t("qb.assignedToast")}`);
      onClose();
      setBatchIds([]); setStudentIds([]); setQ(""); setDueAt(""); setOpensAt(""); setWhen("now"); setInstructions("");
    });
  }

  return (
    <SlideOver open={open} onClose={onClose} title={t("qb.assign")} closeLabel={t("shell.close")}
      footer={<><button type="button" className="btn-quiet" onClick={onClose}>{t("common.cancel")}</button>
        <button type="button" className="btn" disabled={!can || pending} onClick={submit}><Send size={17} />{t("qb.assign")}</button></>}>
      <div className="space-y-6">
        <section className="space-y-3">
          <h3 className="t-section">{t("qb.whom")}</h3>
          {batches.length > 0 && (
            <div>
              <span className="label">{t("qb.batches")}</span>
              <ChipSelect multiple value={batchIds} onChange={(v) => setBatchIds(v as string[])}
                options={batches.map((b) => ({ value: b.id, label: b.name }))} />
            </div>
          )}
          <div>
            <span className="label">{t("qb.students")}</span>
            {studentIds.length > 0 && (
              <div className="mb-2 flex flex-wrap gap-2">
                {studentIds.map((id) => (
                  <span key={id} className="chip" data-active="true">
                    {students.find((s) => s.id === id)?.name}
                    <button type="button" aria-label="remove" onClick={() => setStudentIds(studentIds.filter((x) => x !== id))}><X size={14} /></button>
                  </span>
                ))}
              </div>
            )}
            <label className="relative block">
              <Search size={16} className="pointer-events-none absolute left-3 top-1/2 -translate-y-1/2 text-muted" />
              <input className="input pl-9" placeholder={t("qb.searchStudent")} value={q} onChange={(e) => setQ(e.target.value)} />
            </label>
            {found.length > 0 && (
              <ul className="mt-1 rounded-[var(--radius-control)] border border-border p-1">
                {found.map((s) => {
                  const on = studentIds.includes(s.id);
                  return (
                    <li key={s.id}>
                      <button type="button" className="flex min-h-[40px] w-full items-center gap-2 rounded-lg px-2.5 text-left text-sm hover:bg-surface-2"
                        onClick={() => setStudentIds(on ? studentIds.filter((x) => x !== s.id) : [...studentIds, s.id])}>
                        <span className="flex-1">{s.name} <span className="text-muted">@{s.username}</span></span>
                        {on && <Check size={15} className="text-accent" />}
                      </button>
                    </li>
                  );
                })}
              </ul>
            )}
          </div>
        </section>

        <section className="space-y-3">
          <h3 className="t-section">{t("qb.when")}</h3>
          <ChipSelect value={when} onChange={(v) => setWhen(v as "now" | "later")}
            options={[{ value: "now", label: t("qb.now") }, { value: "later", label: t("qb.later") }]} />
          {when === "later" && <input type="datetime-local" className="input" value={opensAt} onChange={(e) => setOpensAt(e.target.value)} />}
          <div>
            <label className="label" htmlFor="as-due">{t("qb.due")}</label>
            <input id="as-due" type="datetime-local" className="input" value={dueAt} onChange={(e) => setDueAt(e.target.value)} />
          </div>
          <div className="max-w-[12rem]">
            <label className="label" htmlFor="as-att">{t("qb.attempts")}</label>
            <input id="as-att" type="number" min={1} inputMode="numeric" className="input num" value={attempts} onChange={(e) => setAttempts(e.target.value)} />
          </div>
          <div>
            <label className="label" htmlFor="as-ins">{t("qb.instructions")}</label>
            <input id="as-ins" className="input" value={instructions} onChange={(e) => setInstructions(e.target.value)} />
          </div>
        </section>
      </div>
    </SlideOver>
  );
}

function EditPanel({ open, onClose, lang, quiz }: {
  open: boolean; onClose: () => void; lang: Lang; quiz: { id: string; title: string; kind: Kind; minutes: number | null };
}) {
  const t = translator(lang);
  const toast = useToast();
  const [pending, start] = useTransition();
  const [title, setTitle] = useState(quiz.title);
  const [kind, setKind] = useState<Kind>(quiz.kind);
  const [minutes, setMinutes] = useState(quiz.minutes ? String(quiz.minutes) : "");
  return (
    <SlideOver open={open} onClose={onClose} title={t("qb.edit")} closeLabel={t("shell.close")}
      footer={<><button type="button" className="btn-quiet" onClick={onClose}>{t("common.cancel")}</button>
        <button type="button" className="btn" disabled={pending || !title.trim()} onClick={() => start(async () => {
          await updateQuiz(quiz.id, { title, kind, minutes: minutes ? Number(minutes) : null });
          toast(t("qb.saved")); onClose();
        })}>{t("common.save")}</button></>}>
      <div className="space-y-5">
        <ChipSelect value={kind} onChange={(v) => setKind(v as Kind)}
          options={(["practice", "quiz", "exam"] as const).map((k) => ({ value: k, label: t(`kind.${k}` as Key) }))} />
        <div><label className="label" htmlFor="ed-t">{t("qb.name")}</label>
          <input id="ed-t" className="input" value={title} onChange={(e) => setTitle(e.target.value)} /></div>
        {kind !== "practice" && (
          <div><label className="label" htmlFor="ed-m">{t("qb.time")} ({t("qb.minutes")})</label>
            <input id="ed-m" type="number" min={0} className="input num" value={minutes} placeholder={t("qb.noTime")} onChange={(e) => setMinutes(e.target.value)} /></div>
        )}
      </div>
    </SlideOver>
  );
}

export function CancelAssignment({ id, quizId, lang }: { id: string; quizId: string; lang: Lang }) {
  const t = translator(lang);
  const toast = useToast();
  const [pending, start] = useTransition();
  return (
    <button type="button" className="btn-quiet btn-sm" disabled={pending}
      onClick={() => { if (confirm(t("qz.confirmCancel"))) start(async () => { await deleteAssignment(id, quizId); toast(t("qb.saved")); }); }}>
      {t("qb.cancel")}
    </button>
  );
}
