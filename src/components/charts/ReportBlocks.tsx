import Link from "next/link";
import { ChevronRight, FileText, Users } from "lucide-react";
import MathText from "@/components/MathText";
import { fmtDate, num, translator, type Lang } from "@/lib/i18n/dict";
import { pct } from "@/lib/fmt";
import type { Mistake, QuestionStat, TopicRow } from "@/lib/reports";
import { PracticeButton } from "@/app/teacher/reports/ui";

const tone = (a: number) => (a < 0.5 ? "text-danger" : a < 0.7 ? "text-warn" : "text-ok");
const bar = (a: number) => (a < 0.5 ? "bg-danger" : a < 0.7 ? "bg-warn" : "bg-ok");

/** Weakest topics (or chapters), always shown — thin data is labelled, never hidden behind "all good". */
export function WeakAreas({ rows, lang, target }: {
  rows: TopicRow[]; lang: Lang; target: { kind: "batch" | "program" | "student"; id: string } | null;
}) {
  const t = translator(lang);
  if (!rows.length) return <p className="text-sm text-muted">{t("rp.noData")}</p>;
  return (
    <ul className="space-y-3">
      {rows.slice(0, 8).map((r) => (
        <li key={r.id} className="space-y-1.5">
          <div className="flex items-center gap-2">
            <div className="min-w-0 flex-1">
              <p className="truncate font-medium">{r.name}</p>
              <p className="t-small flex flex-wrap gap-x-2 text-muted">
                {r.kind === "topic" && <span>{r.chapter}</span>}
                <span className={tone(r.acc)}>{pct(r.acc * 100, lang)}</span>
                <span className="num">{num(r.c, lang)}/{num(r.n, lang)}</span>
                {r.few && <span className="rounded-full border border-border px-1.5 text-[11px]">{t("rp.few")}</span>}
                {r.weakStudents > 0 && <span><Users size={12} className="mr-0.5 inline" />{num(r.weakStudents, lang)}{t("rp.weakStudentsN")}</span>}
              </p>
            </div>
            {target && r.kind === "topic" && r.acc < 0.7 && <PracticeButton lang={lang} topicId={r.id} target={target} />}
          </div>
          <div className="h-1.5 overflow-hidden rounded-full bg-surface-2"><div className={`h-full ${bar(r.acc)}`} style={{ width: `${Math.max(4, r.acc * 100)}%` }} /></div>
        </li>
      ))}
    </ul>
  );
}

/** Hardest questions with the wrong option most people picked — shows the misconception, not just the score. */
export function HardQuestions({ rows, lang }: { rows: QuestionStat[]; lang: Lang }) {
  const t = translator(lang);
  const list = rows.filter((q) => q.acc < 1).slice(0, 8);
  if (!list.length) return <p className="text-sm text-muted">{rows.length ? t("rp.allRight") : t("rp.noData")}</p>;
  return (
    <ol className="divide-y divide-border">
      {list.map((q) => (
        <li key={q.id} className="space-y-1.5 py-3 first:pt-0">
          <div className="flex gap-3">
            <span className={`num w-12 flex-none text-right font-semibold ${tone(q.acc)}`}>{pct(q.acc * 100, lang)}</span>
            <div className="min-w-0 flex-1 space-y-1 text-sm">
              <MathText text={q.body} className="line-clamp-3" />
              <p className="t-small flex flex-wrap gap-x-3 text-muted">
                <span className="num">{num(q.c, lang)}/{num(q.n, lang)}</span>
                {q.chapter && <span>{q.chapter}</span>}
              </p>
              {q.topWrong && (
                <div className="t-small"><span className="text-danger">✗ {t("rp.mostWrong")}:</span> <MathText text={q.topWrong.text} className="inline [&>*]:inline" /> <span className="num text-muted">({num(q.topWrong.count, lang)})</span></div>
              )}
              {q.correct && <div className="t-small"><span className="text-ok">✓</span> <MathText text={q.correct} className="inline [&>*]:inline" /></div>}
            </div>
          </div>
        </li>
      ))}
    </ol>
  );
}

/** One student's wrong answers: what they picked vs the right one. */
export function MistakesList({ rows, lang }: { rows: Mistake[]; lang: Lang }) {
  const t = translator(lang);
  if (!rows.length) return <p className="text-sm text-muted">{t("rp.noMistakes")}</p>;
  return (
    <ul className="divide-y divide-border">
      {rows.slice(0, 15).map((m, i) => (
        <li key={`${m.qid}-${i}`} className="space-y-1 py-3 text-sm first:pt-0">
          <MathText text={m.body} className="line-clamp-3" />
          <div className="t-small"><span className="text-danger">✗</span> {m.chosen ? <MathText text={m.chosen} className="inline [&>*]:inline" /> : t("rp.skipped")}</div>
          {m.correct && <div className="t-small"><span className="text-ok">✓</span> <MathText text={m.correct} className="inline [&>*]:inline" /></div>}
          <p className="t-small text-muted">{m.chapter} · {fmtDate(m.at, lang)}</p>
        </li>
      ))}
    </ul>
  );
}

/** Latest exams in scope; each opens its full result (per question and per student). */
export function RecentExams({ rows, lang }: { rows: { id: string; title: string; n: number; avg: number; last: string }[]; lang: Lang }) {
  const t = translator(lang);
  if (!rows.length) return <p className="text-sm text-muted">{t("rp.noData")}</p>;
  return (
    <ul className="divide-y divide-border">
      {rows.map((e) => (
        <li key={e.id}>
          <Link href={`/teacher/quizzes/${e.id}?tab=results`} className="flex items-center gap-3 py-2.5 hover:text-accent">
            <FileText size={16} className="flex-none text-muted" />
            <span className="min-w-0 flex-1">
              <span className="block truncate font-medium">{e.title}</span>
              <span className="t-small text-muted">{fmtDate(e.last, lang)} · <Users size={12} className="mr-0.5 inline" />{num(e.n, lang)}</span>
            </span>
            <span className={`num font-semibold ${tone(e.avg / 100)}`}>{pct(e.avg, lang)}</span>
            <ChevronRight size={16} className="text-muted" />
          </Link>
        </li>
      ))}
    </ul>
  );
}
