import Link from "next/link";
import { ArrowRight, CalendarClock, CircleHelp, Dumbbell, FileText, Hourglass, Target, Timer, Trophy } from "lucide-react";
import { Meta } from "@/components/ui/basics";
import { fmtDate, num, translator, type Key, type Lang } from "@/lib/i18n/dict";
import type { Task } from "@/lib/student-tasks";

const ICON = { practice: Dumbbell, quiz: FileText, exam: Target } as const;

function dueText(task: Task, lang: Lang) {
  const t = translator(lang);
  if (task.status === "upcoming") return { text: `${t("sh.opens")} ${fmtDate(task.opens_at, lang)}`, urgent: false };
  if (task.dueInMs === null) return { text: t("sh.noDeadline"), urgent: false };
  const ms = task.dueInMs;
  if (ms > 0 && ms < 60 * 60 * 1000) return { text: `${num(Math.max(1, Math.round(ms / 60000)), lang)} ${t("sh.minutes")} ${t("sh.left")}`, urgent: true };
  if (ms > 0 && ms < 24 * 60 * 60 * 1000) return { text: `${num(Math.round(ms / 3600000), lang)} ${t("sh.hours")} ${t("sh.left")}`, urgent: true };
  return { text: lang === "bn" ? `${fmtDate(task.due_at, lang)} ${t("sh.until")}` : `${t("sh.until")} ${fmtDate(task.due_at, lang)}`, urgent: false };
}

/** One assignment as the student sees it: kind, title, size, deadline, one clear button. */
export default function TaskCard({ task, lang, big = false }: { task: Task; lang: Lang; big?: boolean }) {
  const t = translator(lang);
  const Icon = ICON[task.kind] ?? FileText;
  const due = dueText(task, lang);
  const canTake = task.status === "todo" || (task.status === "done" && task.attemptsUsed < task.max_attempts && (task.dueInMs ?? 1) > 0);

  return (
    <div className={`card flex flex-col gap-3 p-4 sm:flex-row sm:items-center ${due.urgent && task.status === "todo" ? "border-warn/60" : ""}`}>
      <div className="flex min-w-0 flex-1 gap-3">
        <span className={`flex h-10 w-10 flex-none items-center justify-center rounded-xl ${task.status === "todo" ? "bg-accent-soft text-accent" : "bg-surface-2 text-muted"}`}>
          <Icon size={19} />
        </span>
        <div className="min-w-0">
          <p className="t-small text-muted">{t(`kind.${task.kind}` as Key)}</p>
          <p className={`${big ? "text-[17px]" : ""} font-semibold leading-snug`}>{task.title}</p>
          <p className="t-small mt-1 flex flex-wrap gap-x-3 gap-y-1">
            {task.questions > 0 && <Meta icon={CircleHelp} label={t("qb.tabQuestions")}>{num(task.questions, lang)}</Meta>}
            {task.minutes && <Meta icon={Timer} label={t("qb.time")}>{num(task.minutes, lang)} {t("sh.min")}</Meta>}
            <Meta icon={due.urgent && task.status === "todo" ? Hourglass : CalendarClock} tone={due.urgent && task.status === "todo" ? "warn" : "muted"}
              className={due.urgent && task.status === "todo" ? "font-medium" : ""}>{due.text}</Meta>
          </p>
          {task.instructions && <p className="t-small mt-1 text-muted">{task.instructions}</p>}
        </div>
      </div>
      <div className="flex items-center gap-2 sm:flex-none">
        {task.best && (
          <Link href={`/student/attempt/${task.best.id}`} className="btn-quiet btn-sm">
            {task.best.pending
              ? <><Hourglass size={15} className="text-warn" /><span>{t("ex.waitingShort")}</span></>
              : <><Trophy size={15} className="text-accent" /><span className="num">{num(task.best.score, lang)}/{num(task.best.max, lang)}</span></>}
          </Link>
        )}
        {task.status === "missed" && <span className="t-small text-danger">{t("sh.missed")}</span>}
        {canTake && (
          <Link href={`/student/quiz/${task.id}`} className={`${task.status === "todo" ? "btn" : "btn-ghost"} flex-1 sm:flex-none`}>
            {task.status === "todo" ? t("sh.start") : t("sh.continue")}<ArrowRight size={17} />
          </Link>
        )}
      </div>
    </div>
  );
}
