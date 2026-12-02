import Link from "next/link";
import { BookOpenCheck, BarChart3, NotebookPen, CircleHelp, Clock3, Send, TrendingDown, TriangleAlert, Trophy, Users } from "lucide-react";
import { createClient } from "@/lib/supabase/server";
import { getT } from "@/lib/i18n/server";
import { num, type Lang } from "@/lib/i18n/dict";
import { CATEGORIES, getActiveProgram, getCatalog, programLabel } from "@/lib/programs";
import { buildReport, MIN_N } from "@/lib/reports";
import { EmptyState, Meta, PageHeader } from "@/components/ui/basics";
import Heatmap from "@/components/charts/Heatmap";
import TrendLine from "@/components/charts/TrendLine";
import { StudentTable } from "./ui";
import ReportFilters from "./Filters";
import Donut from "@/components/charts/Donut";
import AccBars from "@/components/charts/AccBars";
import { HardQuestions, RecentExams, WeakAreas } from "@/components/charts/ReportBlocks";
import { pct } from "@/lib/fmt";

type SP = { batch?: string; days?: string; subject?: string; cat?: string };

function Tile({ icon: Icon, label, value, sub, tone }: { icon: typeof Users; label: string; value: React.ReactNode; sub?: React.ReactNode; tone?: string }) {
  return (
    <div className="card p-4">
      <div className="t-small flex items-center gap-1.5 text-muted"><Icon size={15} />{label}</div>
      <div className={`num mt-1 text-2xl font-semibold ${tone ?? ""}`}>{value}</div>
      {sub && <div className="t-small mt-0.5 text-muted">{sub}</div>}
    </div>
  );
}

const weekLabel = (iso: string, lang: Lang) =>
  new Date(`${iso}T00:00:00+06:00`).toLocaleDateString(lang === "bn" ? "bn-BD" : "en-GB", { day: "numeric", month: "short", timeZone: "Asia/Dhaka" });

export default async function ReportsPage({ searchParams }: { searchParams: Promise<SP> }) {
  const sp = await searchParams;
  const days = sp.days === "7" ? 7 : sp.days === "all" ? null : 30;
  const supabase = await createClient();
  const [{ lang, t }, active, catalog, { data: batches }] = await Promise.all([
    getT(), getActiveProgram(), getCatalog(),
    supabase.from("batches").select("id, name, program_id").eq("is_active", true).order("name"),
  ]);
  const bn = lang === "bn";
  const catOf = (examCode: string) => catalog.exams.find((e) => e.code === examCode)?.category ?? "academic";
  const cat = active ? catOf(active.exam_code) : CATEGORIES.includes(sp.cat as never) ? sp.cat! : null;
  const livePrograms = catalog.programs.filter((p) => !p.is_archived);
  const catPrograms = cat ? livePrograms.filter((p) => catOf(p.exam_code) === cat).map((p) => p.id) : null;
  const myBatches = (batches ?? []).filter((b) => active ? b.program_id === active.id : !catPrograms || catPrograms.includes(b.program_id));
  const batchId = myBatches.some((b) => b.id === sp.batch) ? sp.batch! : null;
  const r = await buildReport({ programId: active?.id ?? null, programIds: catPrograms, batchId, studentId: null, subjectId: sp.subject ?? null, days, lang });
  const fp = (v: number) => pct(v, lang);

  const q = (patch: Partial<SP>) => {
    const p = new URLSearchParams();
    const next = { cat: active ? undefined : cat ?? undefined, batch: batchId ?? undefined, days: sp.days, subject: r.subjectId ?? undefined, ...patch };
    Object.entries(next).forEach(([k, v]) => { if (v) p.set(k, v); });
    return `/teacher/reports${p.size ? `?${p}` : ""}`;
  };
  const target = batchId ? { kind: "batch" as const, id: batchId } : active ? { kind: "program" as const, id: active.id } : null;

  // Who needs a nudge: missed work, piling up, falling scores, gone quiet
  const weekAgo = Date.now() - 7 * 864e5;
  const attention = r.students.map((s) => ({
    s,
    reasons: [
      s.avgPct !== null && s.avgPct < 50 && { icon: TrendingDown, text: `${t("rp.kAvg")} ${pct(s.avgPct, lang)}`, tone: "danger" as const },
      s.missed > 0 && { icon: TriangleAlert, text: `${num(s.missed, lang)}${t("rp.missedN")}`, tone: "danger" as const },
      s.pending >= 2 && { icon: Clock3, text: `${num(s.pending, lang)}${t("rp.pendingN")}`, tone: "warn" as const },
      s.trend !== null && s.trend <= -10 && { icon: TrendingDown, text: t("rp.falling"), tone: "danger" as const },
      s.assigned > 0 && (!s.lastActive || +new Date(s.lastActive) < weekAgo) && { icon: Clock3, text: t("rp.inactive"), tone: "warn" as const },
    ].filter(Boolean) as { icon: typeof Users; text: string; tone: "danger" | "warn" }[],
  })).filter((x) => x.reasons.length).sort((a, b) => b.reasons.length - a.reasons.length).slice(0, 8);

  return (
    <div>
      <PageHeader title={`${t("rp.title")}${active ? ` · ${programLabel(active, catalog.exams, lang)}` : ""}`} />

      <ReportFilters lang={lang} cat={cat}
        cats={CATEGORIES.map((c) => ({ id: c, label: bn ? { academic: "একাডেমিক", admission: "ইঞ্জিনিয়ারিং/ভর্তি", scholarship: "স্কলারশিপ" }[c] : { academic: "Academic", admission: "Engineering / admission", scholarship: "Scholarship" }[c] }))}
        program={active?.id ?? null} programs={livePrograms.map((p) => ({ id: p.id, label: programLabel(p, catalog.exams, lang), cat: catOf(p.exam_code) }))}
        batch={batchId} batches={myBatches.map((b) => ({ id: b.id, label: b.name }))}
        students={[...r.students].sort((a, b) => a.name.localeCompare(b.name)).map((s) => ({ id: s.id, label: s.name }))}
        base={{ days: sp.days, subject: undefined }} />

      {/* Period + subject, one row */}
      <div className="no-scrollbar -mx-4 mb-5 flex items-center gap-2 overflow-x-auto px-4 md:mx-0 md:px-0">
        {([["7", t("rp.d7")], [undefined, t("rp.d30")], ["all", t("rp.all")]] as const).map(([v, l]) => (
          <Link key={l} href={q({ days: v })} className="chip" data-active={(sp.days ?? undefined) === v}>{l}</Link>
        ))}
        {r.subjects.length > 1 && <span className="mx-1 h-6 w-px flex-none bg-border" />}
        {r.subjects.length > 1 && r.subjects.map((s) => <Link key={s.id} href={q({ subject: s.id })} className="chip" data-active={r.subjectId === s.id}>{s.name}</Link>)}
      </div>

      {r.kpi.answered === 0 && r.kpi.pending + r.kpi.missed === 0 ? (
        <EmptyState icon={<BarChart3 size={26} />} title={t("rp.none")} />
      ) : (
        <div className="space-y-5">
          <div className="grid grid-cols-2 gap-3 lg:grid-cols-4">
            <Tile icon={Users} label={t("rp.kActive")} value={`${num(r.kpi.active, lang)}/${num(r.kpi.students, lang)}`} />
            <Tile icon={Trophy} label={t("rp.kAvg")} value={pct(r.kpi.avgPct, lang)}
              tone={r.kpi.avgPct == null ? "" : r.kpi.avgPct < 50 ? "text-danger" : r.kpi.avgPct < 70 ? "text-warn" : "text-ok"} />
            <Tile icon={Send} label={t("rp.kCompletion")} value={r.kpi.completion == null ? "—" : pct(r.kpi.completion * 100, lang)}
              sub={r.kpi.missed ? <span className="text-danger">{num(r.kpi.missed, lang)}{t("rp.missedN")}</span> : undefined} />
            <Tile icon={CircleHelp} label={t("rp.kAnswers")} value={num(r.kpi.answered, lang)} sub={r.kpi.accuracy == null ? undefined : `✓ ${fp(r.kpi.accuracy * 100)}`} />
          </div>

          <div className="grid gap-5 md:grid-cols-2 xl:grid-cols-3">
            <section className="card p-4">
              <h2 className="t-section mb-3">{bn ? "নম্বরের বণ্টন" : "Score spread"}</h2>
              <Donut lang={lang} empty={t("rp.noData")} centerSub={bn ? "জন" : "students"} slices={(() => {
                const sc = r.students.map((s) => s.avgPct ?? (s.practiceAcc != null ? s.practiceAcc * 100 : null)).filter((x): x is number => x != null);
                const band = (lo: number, hi: number) => sc.filter((x) => x >= lo && x < hi).length;
                return [
                  { id: "a", label: bn ? "৮০%+ ভালো" : "80%+ strong", value: band(80, 1000), color: "var(--ok)" },
                  { id: "b", label: bn ? "৬০–৭৯% মোটামুটি" : "60–79% fair", value: band(60, 80), color: "var(--accent)" },
                  { id: "c", label: bn ? "৪০–৫৯% দুর্বল" : "40–59% weak", value: band(40, 60), color: "var(--warn)" },
                  { id: "d", label: bn ? "৪০%-এর নিচে" : "Below 40%", value: band(-1, 40), color: "var(--danger)" },
                  { id: "e", label: bn ? "কিছুই দেয়নি" : "No work yet", value: r.students.length - sc.length, color: "var(--border)" },
                ];
              })()} />
            </section>
            <section className="card p-4">
              <h2 className="t-section mb-3">{bn ? "কোথায় কাজ করছে" : "Where the work happens"}</h2>
              <Donut lang={lang} empty={t("rp.noData")} centerSub={t("rp.answers")} slices={[
                { id: "q", label: bn ? "কুইজ ও এক্সাম" : "Quizzes & exams", sub: r.sources.quiz.n ? `✓ ${fp((r.sources.quiz.c / r.sources.quiz.n) * 100)}` : undefined, value: r.sources.quiz.n, color: "var(--accent)" },
                { id: "p", label: bn ? "প্র্যাকটিস" : "Practice", sub: r.sources.practice.n ? `✓ ${fp((r.sources.practice.c / r.sources.practice.n) * 100)}` : undefined, value: r.sources.practice.n, color: "var(--muted)" },
                { id: "m", label: bn ? "মক টেস্ট" : "Mock tests", sub: r.sources.mock.n ? `✓ ${fp((r.sources.mock.c / r.sources.mock.n) * 100)}` : undefined, value: r.sources.mock.n, color: "var(--warn)" },
              ]} />
            </section>
            <section className="card p-4">
              <h2 className="t-section mb-3">{t("rp.mistakes")}</h2>
              <Donut lang={lang} empty={t("rp.noMistakes")} centerSub={bn ? "ভুল" : "wrong"} slices={[
                { id: "c", label: t("rp.concept"), value: r.mistakes.concept, color: "var(--danger)" },
                { id: "r", label: `${t("rp.rushed")} (<15s)`, value: r.mistakes.rushed, color: "var(--warn)" },
              ]} />
              {r.students.some((s) => s.openMistakes > 0) && (
                <p className="t-small mt-3 flex items-center gap-1.5 text-muted"><NotebookPen size={14} />
                  {bn ? "ভুলের খাতায় খোলা: " : "Open in mistake notebooks: "}{num(r.students.reduce((x, s) => x + s.openMistakes, 0), lang)}</p>
              )}
            </section>
          </div>

          {r.chapterBars.length > 0 && (
            <section className="card p-4">
              <h2 className="t-section mb-3 flex items-center gap-2"><BookOpenCheck size={17} />{bn ? "অধ্যায়ভিত্তিক সঠিক উত্তরের হার" : "Accuracy by chapter"}</h2>
              <AccBars items={r.chapterBars.map((c) => ({ id: c.id, label: c.label, c: c.c, n: c.n }))} fmtPct={fp} minN={MIN_N} fewLabel={t("rp.few")} lang={lang} />
            </section>
          )}

          <div className="grid gap-5 lg:grid-cols-2">
            <section className="card p-4">
              <h2 className="t-section mb-3">{t("rp.attention")}</h2>
              {attention.length === 0 ? <p className="text-sm text-muted">{t("rp.allGood")}</p> : (
                <ul className="divide-y divide-border">
                  {attention.map(({ s, reasons }) => (
                    <li key={s.id} className="flex flex-wrap items-center gap-x-3 gap-y-1 py-2.5">
                      <Link href={`/teacher/reports/${s.id}`} className="min-w-[7rem] flex-1 font-medium hover:text-accent">{s.name}</Link>
                      {reasons.map((x, i) => <Meta key={i} icon={x.icon} tone={x.tone} className="t-small">{x.text}</Meta>)}
                    </li>
                  ))}
                </ul>
              )}
            </section>

            <section className="card p-4">
              <h2 className="t-section mb-3">{r.topics[0]?.kind === "chapter" ? t("rp.weakChapters") : t("rp.weakTopics")}</h2>
              <WeakAreas rows={r.topics} lang={lang} target={target} />
            </section>
          </div>

          <div className="grid gap-5 lg:grid-cols-2">
            <section className="card p-4">
              <h2 className="t-section mb-2">{t("rp.hardQuestions")}</h2>
              <HardQuestions rows={r.questions} lang={lang} />
            </section>
            <section className="card p-4">
              <h2 className="t-section mb-2">{t("rp.recentExams")}</h2>
              <RecentExams rows={r.exams} lang={lang} />
            </section>
          </div>

          {r.chapters.length > 0 && r.students.length > 0 && (
            <section className="card p-4">
              <h2 className="t-section mb-3">{t("rp.heat")}</h2>
              <Heatmap rows={r.students.filter((s) => s.answered > 0).map((s) => ({ id: s.id, name: s.name }))} cols={r.chapters} cells={r.heat}
                minN={MIN_N} lang={lang} hrefBase="/teacher/reports/" labels={{ answers: t("rp.answers"), few: t("rp.few") }} />
            </section>
          )}

          <section className="card p-4">
            <h2 className="t-section mb-2">{r.weeks.length >= 3 ? t("rp.trend") : t("rp.byExam")}</h2>
            <TrendLine points={r.weeks.length >= 3
              ? r.weeks.map((w) => ({ label: weekLabel(w.week, lang), value: w.acc * 100, sub: `${num(w.n, lang)} ${t("rp.answers")}` }))
              : [...r.exams].reverse().map((e) => ({ label: e.title.length > 14 ? `${e.title.slice(0, 13)}…` : e.title, value: e.avg, sub: `${num(e.n, lang)}` }))}
              empty={t("rp.noData")} lang={lang} />
          </section>

          <section className="card p-2 sm:p-4">
            <h2 className="t-section mb-2 px-2 sm:px-0">{t("rp.students")}</h2>
            <StudentTable lang={lang} rows={r.students} />
          </section>
        </div>
      )}
    </div>
  );
}
