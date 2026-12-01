"use client";

import { useMemo, useState, useTransition } from "react";
import Link from "next/link";
import { ArrowDown, ArrowUp, Dumbbell, Loader2, Minus, TrendingDown, TrendingUp } from "lucide-react";
import { useToast } from "@/components/ui/Toast";
import { fmtDate, num, translator, type Lang } from "@/lib/i18n/dict";
import type { StudentRow } from "@/lib/reports";
import { giveTopicPractice } from "./actions";
import { pct } from "@/lib/fmt";


/** "Give practice": number field (any count, default 20) + button. */
export function PracticeButton({ lang, topicId, target }: {
  lang: Lang; topicId: string; target: { kind: "student" | "batch" | "program"; id: string };
}) {
  const t = translator(lang);
  const toast = useToast();
  const [n, setN] = useState("20");
  const [pending, start] = useTransition();
  return (
    <div className="flex items-center gap-1.5">
      <input type="number" min={1} inputMode="numeric" value={n} onChange={(e) => setN(e.target.value)} aria-label={t("rp.practiceN")}
        className="input num !min-h-[36px] w-16 !py-1 text-center" />
      <button type="button" className="btn-ghost btn-sm" disabled={pending || !Number(n)}
        onClick={() => start(async () => {
          const r = await giveTopicPractice({ topicId, target, n: Math.max(1, Math.floor(Number(n))) });
          if (!r.ok) { toast(r.error === "NO_QUESTIONS" ? t("rp.noQuestions") : r.error, { tone: "warn" }); return; }
          toast(`${t("rp.practiceSent")} · ${num(r.questions, lang)}${t("rp.practiceN")}`);
        })}>
        {pending ? <Loader2 size={15} className="spin" /> : <Dumbbell size={15} />}{t("rp.givePractice")}
      </button>
    </div>
  );
}

export function Trend({ v, lang }: { v: number | null; lang: Lang }) {
  if (v === null) return <span className="text-muted">—</span>;
  if (Math.abs(v) < 3) return <span className="inline-flex items-center gap-0.5 text-muted"><Minus size={14} /></span>;
  return v > 0
    ? <span className="inline-flex items-center gap-0.5 text-ok"><TrendingUp size={15} />{num(Math.round(v), lang)}</span>
    : <span className="inline-flex items-center gap-0.5 text-danger"><TrendingDown size={15} />{num(Math.round(-v), lang)}</span>;
}

type Key = "name" | "done" | "avg" | "practice" | "trend" | "last";

/** Students table, weakest first by default; click a header to sort. */
export function StudentTable({ lang, rows }: { lang: Lang; rows: StudentRow[] }) {
  const t = translator(lang);
  const [key, setKey] = useState<Key>("avg");
  const [asc, setAsc] = useState(true);
  const sorted = useMemo(() => {
    const v = (r: StudentRow) => ({
      name: r.name, done: r.assigned ? r.submitted / r.assigned : -1, avg: r.avgPct ?? -1, practice: r.practice, trend: r.trend ?? 0,
      last: r.lastActive ? +new Date(r.lastActive) : 0,
    })[key];
    return [...rows].sort((a, b) => { const x = v(a), y = v(b); const c = typeof x === "string" ? x.localeCompare(String(y)) : Number(x) - Number(y); return asc ? c : -c; });
  }, [rows, key, asc]);
  const H = ({ k, children, className = "" }: { k: Key; children: React.ReactNode; className?: string }) => (
    <th className={`px-3 py-2 font-medium ${className}`}>
      <button type="button" className="inline-flex items-center gap-1 hover:text-text" onClick={() => { if (key === k) setAsc(!asc); else { setKey(k); setAsc(k === "name"); } }}>
        {children}{key === k && (asc ? <ArrowUp size={12} /> : <ArrowDown size={12} />)}
      </button>
    </th>
  );
  return (
    <div className="overflow-x-auto">
      <table className="w-full text-sm">
        <thead className="text-left text-xs text-muted">
          <tr className="border-b border-border">
            <H k="name">{t("rp.cName")}</H><H k="done">{t("rp.cDone")}</H><H k="avg">{t("rp.cAvg")}</H>
            <H k="practice">{lang === "bn" ? "প্র্যাকটিস" : "Practice"}</H><H k="trend">{t("rp.cTrend")}</H><H k="last" className="hidden sm:table-cell">{t("rp.cLast")}</H>
            <th className="hidden px-3 py-2 font-medium md:table-cell">{t("rp.cWeak")}</th>
          </tr>
        </thead>
        <tbody className="divide-y divide-border">
          {sorted.map((r) => (
            <tr key={r.id} className="hover:bg-surface-2">
              <td className="px-3 py-2.5"><Link href={`/teacher/reports/${r.id}`} className="font-medium hover:text-accent">{r.name}</Link></td>
              <td className="num px-3 py-2.5">
                {num(r.submitted, lang)}/{num(r.assigned, lang)}
                {r.missed > 0 && <span className="ml-1.5 text-danger">−{num(r.missed, lang)}</span>}
              </td>
              <td className={`num px-3 py-2.5 font-semibold ${r.avgPct === null ? "" : r.avgPct < 50 ? "text-danger" : r.avgPct < 70 ? "text-warn" : "text-ok"}`}>{pct(r.avgPct, lang)}</td>
              <td className="num px-3 py-2.5">
                {r.practice ? <>{num(r.practice, lang)}<span className="t-small ml-1 text-muted">✓{pct((r.practiceAcc ?? 0) * 100, lang)}</span></> : <span className="text-muted">—</span>}
              </td>
              <td className="px-3 py-2.5"><Trend v={r.trend} lang={lang} /></td>
              <td className="t-small hidden px-3 py-2.5 text-muted sm:table-cell">{r.lastActive ? fmtDate(r.lastActive, lang) : t("rp.never")}</td>
              <td className="t-small hidden px-3 py-2.5 text-muted md:table-cell">{r.weakest ? `${r.weakest.label} · ${pct(r.weakest.acc * 100, lang)}` : "—"}</td>
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  );
}
