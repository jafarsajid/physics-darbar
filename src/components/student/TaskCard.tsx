import Link from "next/link";
import { ArrowRight, Clock, Dumbbell, FileText, Target } from "lucide-react";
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
  const meta = [
    task.questions ? `${num(task.questions, lang)}${t("sh.questions")}` : null,
    task.minutes ? `${num(task.minutes, lang)} ${t("sh.min")}` : null,
  ].filter(Boolean).join(" · ");
  const canTake = task.status === "todo" || (task.status === "done" && task.attemptsUsed < task.max_attempts && (task.dueInMs ?? 1) > 0);

  return (
    <div className={`card flex flex-col gap-3 p-4 sm:flex-row sm:items-center ${due.urgent && task.status === "todo" ? "border-warn/60" : ""}`}>
      <div className="flex min-w-0 flex-1 gap-3">
        <span className={`flex h-10 w-10 flex-none items-center justify-center rounded-xl ${task.status === "todo" ? "bg-accent-soft text-accent" : "bg-surface-2 text-muted"}`}>
          <Icon size={19} />
        </span>
        <div className="min-w-0">
          <p className="t-small text-muted">{t(`kind.${task.kind}` as Key)}{meta && ` · ${meta}`}</p>
          <p className={`${big ? "text-[17px]" : ""} font-semibold leading-snug`}>{task.title}</p>
          <p className={`t-small mt-0.5 inline-flex items-center gap-1 ${due.urgent && task.status === "todo" ? "font-medium text-warn" : "text-muted"}`}>
            <Clock size={13} />{due.text}
          </p>
          {task.instructions && <p className="t-small mt-1 text-muted">{task.instructions}</p>}
        </div>
      </div>
      <div className="flex items-center gap-2 sm:flex-none">
        {task.best && (
          <Link href={`/student/attempt/${task.best.id}`} className="btn-quiet btn-sm">
            <span className="num">{num(task.best.score, lang)}/{num(task.best.max, lang)}</span> · {t("sh.seeResult")}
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
