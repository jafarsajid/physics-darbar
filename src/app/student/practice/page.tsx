import Link from "next/link";
import { Brain, Gauge, PieChart, RotateCcw, Trophy, Play, Timer } from "lucide-react";
import { requireStudent } from "@/lib/auth";
import { createClient } from "@/lib/supabase/server";
import { createAdminClient } from "@/lib/supabase/admin";
import { getT } from "@/lib/i18n/server";
import { pick } from "@/lib/i18n/dict";
import { getSyllabus } from "@/lib/syllabus";
import { practiceCounts, progressFor, summary, topicWeights } from "@/lib/practice";

const STATUS_COLOR = { new: "bg-border", practising: "bg-amber-500", mastered: "bg-emerald-600" } as const;

export default async function PracticeHome({ searchParams }: { searchParams: Promise<{ subject?: string }> }) {
  const me = await requireStudent();
  const { subject: chosen } = await searchParams;
  const { lang, t } = await getT();
  const supabase = await createClient();
  const [{ data: enr }, { data: bs }, syllabus] = await Promise.all([
    supabase.from("enrollments").select("subject_id").eq("student_id", me.id),
    supabase.from("batch_subjects").select("subject_id"),
    getSyllabus(),
  ]);
  const mine = new Set([...(enr ?? []), ...(bs ?? [])].map((x) => x.subject_id));
  const subjects = syllabus.filter((s) => mine.has(s.id));
  const subject = subjects.find((s) => s.id === chosen) ?? subjects[0];
  if (!subject) return <p className="card p-4 text-sm text-muted">{t("study.noSubjects")}</p>;

  const topicIds = subject.chapters.flatMap((c) => c.topics.map((tp) => tp.id));
  const now = new Date().toISOString();
  const [counts, prog, weights, { count: due }, { count: today }] = await Promise.all([
    practiceCounts(topicIds),
    progressFor(me.id, topicIds),
    topicWeights(topicIds),
    createAdminClient().from("mistake_cards").select("item_id", { count: "exact", head: true })
      .eq("student_id", me.id).eq("retired", false).lte("due_at", now),
    createAdminClient().from("practice_attempts").select("id", { count: "exact", head: true })
      .eq("student_id", me.id).gte("created_at", new Date(new Date().setHours(0, 0, 0, 0)).toISOString()),
  ]);
  const sum = summary(topicIds.filter((id) => (counts.get(id) ?? 0) > 0), prog, weights);
  const tiles = [
    { icon: Gauge, label: t("practice.readiness"), value: `${sum.readiness}` , sub: "/100" },
    { icon: PieChart, label: t("practice.coverage"), value: `${sum.coverage}%`, sub: "" },
    { icon: Trophy, label: t("practice.mastered"), value: `${sum.mastered}`, sub: `/${topicIds.length}` },
    { icon: Brain, label: t("practice.today"), value: `${today ?? 0}`, sub: "" },
  ];

  return (
    <div className="space-y-4">
      <div className="flex items-center justify-between gap-2">
        <h1 className="text-2xl font-semibold">{t("nav.sPractice")}</h1>
        <Link href="/student/memorize" className="btn-ghost btn-sm"><Brain size={15} className="text-accent" />{t("practice.memorize")}</Link>
      </div>
      <div className="flex gap-2 overflow-x-auto pb-1">
        {subjects.map((s) => (
          <Link key={s.id} href={`/student/practice?subject=${s.id}`}
            className={`whitespace-nowrap rounded-full border px-3 py-1 text-sm ${s.id === subject.id ? "border-accent bg-accent text-accent-text" : "border-border"}`}>
            {pick(s, "name", lang)}
          </Link>
        ))}
      </div>

      <div className="grid grid-cols-2 gap-2 sm:grid-cols-4">
        {tiles.map(({ icon: I, label, value, sub }) => (
          <div key={label} className="card p-3">
            <div className="flex items-center gap-1.5 text-xs text-muted"><I size={14} />{label}</div>
            <div className="mt-1 text-2xl font-semibold tabular-nums">{value}<span className="text-sm font-normal text-muted">{sub}</span></div>
          </div>
        ))}
      </div>

      <Link href={`/student/practice/mock?subject=${subject.id}`} className="card flex items-center justify-between p-3 hover:border-accent">
        <span className="flex items-center gap-2 font-medium"><Timer size={16} className="text-accent" />{t("practice.mock")}</span>
        <span className="text-sm text-muted">{subject.code.startsWith("csca") ? "48 · 60 min" : ""}</span>
      </Link>

      {(due ?? 0) > 0 && (
        <Link href="/student/practice/run?review=1" className="card flex items-center justify-between p-3 hover:border-accent">
          <span className="flex items-center gap-2 font-medium"><RotateCcw size={16} className="text-accent" />{t("practice.review")}</span>
          <span className="rounded-full bg-accent px-2 text-sm text-accent-text">{due}</span>
        </Link>
      )}

      {subject.chapters.map((c) => {
        const tps = c.topics.filter((tp) => (counts.get(tp.id) ?? 0) > 0);
        if (!tps.length) return null;
        const chSum = summary(tps.map((x) => x.id), prog, weights);
        return (
          <details key={c.id} className="card p-4" open={subject.chapters.length <= 2}>
            <summary className="flex cursor-pointer items-center justify-between gap-2 font-medium">
              <span>{c.number}. {pick(c, "name", lang)}</span>
              <span className="text-xs tabular-nums text-muted">{chSum.readiness}/100</span>
            </summary>
            <ul className="mt-3 space-y-2">
              {tps.map((tp) => {
                const p = prog.get(tp.id);
                const m = p?.mastery ?? 0;
                return (
                  <li key={tp.id} className="flex items-center gap-3">
                    <div className="min-w-0 flex-1">
                      <div className="truncate text-sm">{pick(tp, "name", lang)}</div>
                      <div className="mt-1 h-1.5 overflow-hidden rounded-full bg-surface-2">
                        <div className={`h-full rounded-full ${STATUS_COLOR[p?.status ?? "new"]}`} style={{ width: `${Math.max(m, 2)}%` }} />
                      </div>
                    </div>
                    <span className="w-10 text-right text-xs tabular-nums text-muted">{p?.n ? m : "–"}</span>
                    <Link href={`/student/practice/run?topic=${tp.id}`} aria-label={t("practice.start")}
                      className="grid h-8 w-8 place-items-center rounded-full bg-accent text-accent-text"><Play size={14} /></Link>
                  </li>
                );
              })}
            </ul>
          </details>
        );
      })}
    </div>
  );
}
