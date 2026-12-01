import Link from "next/link";
import { notFound } from "next/navigation";
import { ArrowLeft, BookOpen, CheckCircle2, CircleSlash, ClipboardCheck, Clock, Hourglass, Layers, PowerOff } from "lucide-react";
import { createClient } from "@/lib/supabase/server";
import { buildReport } from "@/lib/reports";
import { fmtDate, num, type Key } from "@/lib/i18n/dict";
import { pct } from "@/lib/fmt";
import StudentReportView from "@/components/charts/StudentReportView";
import { ManageStudent } from "../StudentsView";
import { loadStudentsData } from "../data";
import PracticeSummary from "@/components/practice/PracticeSummary";

type Row = { key: string; title: string; kind: string; when: string; state: "done" | "marking" | "missed" | "open"; score?: string; pctv?: number; href?: string };

/** One student: who, what they study, everything they did or missed, and how they're doing. */
export default async function StudentProfile({ params, searchParams }: {
  params: Promise<{ id: string }>; searchParams: Promise<{ days?: string }>;
}) {
  const { id } = await params;
  const sp = await searchParams;
  const { lang, t, programs, allBatches, allStudents } = await loadStudentsData();
  const s = allStudents.find((x) => x.id === id);
  if (!s) notFound();

  const supabase = await createClient();
  const days = sp.days === "7" ? 7 : sp.days === "30" ? 30 : null;
  const [{ data: attempts }, { data: assigns }, r] = await Promise.all([
    supabase.from("attempts").select("id, assignment_id, score, max_score, submitted_at, started_at, needs_grading, graded_at, quizzes(title, kind)")
      .eq("student_id", id).order("started_at", { ascending: false }).limit(200),
    supabase.from("assignments").select("id, title, due_at, opens_at, target_student_id, target_batch_id, quizzes(kind)")
      .eq("kind", "quiz").or(`target_student_id.eq.${id}${s.batch_ids.length ? `,target_batch_id.in.(${s.batch_ids.join(",")})` : ""}`)
      .order("opens_at", { ascending: false }).limit(200),
    buildReport({ programId: null, batchId: null, studentId: id, subjectId: null, days, lang }),
  ]);

  const one = <T,>(x: T | T[] | null) => (Array.isArray(x) ? x[0] : x);
  const tried = new Set((attempts ?? []).filter((a) => a.submitted_at).map((a) => a.assignment_id));
  const rows: Row[] = [
    ...(attempts ?? []).filter((a) => a.submitted_at).map((a): Row => {
      const q = one(a.quizzes);
      const marking = a.needs_grading && !a.graded_at;
      const p = Number(a.max_score) ? (100 * Number(a.score)) / Number(a.max_score) : 0;
      return {
        key: a.id, title: q?.title ?? "", kind: q?.kind ?? "quiz", when: a.submitted_at!,
        state: marking ? "marking" : "done", score: `${num(Number(a.score ?? 0), lang)}/${num(Number(a.max_score ?? 0), lang)}`, pctv: p,
        href: a.needs_grading ? `/teacher/grade/${a.id}` : undefined,
      };
    }),
    ...(assigns ?? []).filter((a) => !tried.has(a.id)).map((a): Row => {
      const over = a.due_at && new Date(a.due_at) < new Date();
      return { key: a.id, title: a.title, kind: one(a.quizzes)?.kind ?? "quiz", when: a.due_at ?? a.opens_at, state: over ? "missed" : "open" };
    }),
  ].sort((x, y) => +new Date(y.when) - +new Date(x.when));

  const done = rows.filter((x) => x.state === "done");
  const avg = done.length ? done.reduce((n, x) => n + (x.pctv ?? 0), 0) / done.length : null;
  const missed = rows.filter((x) => x.state === "missed").length;
  const batches = allBatches.filter((b) => s.batch_ids.includes(b.id));
  const STATE = {
    done: { icon: CheckCircle2, cls: "text-ok", label: "" },
    marking: { icon: Hourglass, cls: "text-warn", label: t("gr.pending") },
    missed: { icon: CircleSlash, cls: "text-danger", label: t("sh.missed") },
    open: { icon: Clock, cls: "text-muted", label: t("sp.open") },
  } as const;

  return (
    <div className="space-y-6">
      <Link href="/teacher/students" className="t-small inline-flex items-center gap-1 text-muted hover:text-text"><ArrowLeft size={14} />{t("st.title")}</Link>

      {/* Who */}
      <header className="flex flex-wrap items-start gap-4">
        <span className="flex h-14 w-14 flex-none items-center justify-center rounded-full bg-accent-soft text-xl font-semibold text-accent">{s.full_name.trim()[0]?.toUpperCase()}</span>
        <div className="min-w-0 flex-1">
          <h1 className="t-page">{s.full_name}</h1>
          <div className="t-small mt-1 flex flex-wrap items-center gap-x-3 gap-y-1 text-muted">
            <span className="num">@{s.username}</span>
            {s.must_change_password && <span className="inline-flex items-center gap-1"><Hourglass size={13} />{t("s2.firstLogin")}</span>}
            {!s.is_active && <span className="inline-flex items-center gap-1 text-danger"><PowerOff size={13} />{t("s2.inactive")}</span>}
          </div>
          <div className="mt-2 flex flex-wrap gap-1.5">
            {s.enrollments.map((e) => (
              <span key={e.program_id} className="chip chip-wrap !min-h-[30px] text-xs" title={e.subjects.join(", ")}><BookOpen size={13} />{e.label} · {e.subjects.join(", ")}</span>
            ))}
            {batches.map((b) => <span key={b.id} className="chip chip-wrap !min-h-[30px] text-xs"><Layers size={13} />{b.name}</span>)}
          </div>
        </div>
        <ManageStudent student={s} lang={lang} programs={programs} batches={allBatches} label={t("sp.manage")} />
      </header>

      {/* At a glance */}
      <div className="grid grid-cols-3 gap-3">
        <div className="card p-3"><div className="t-small text-muted">{t("sp.done")}</div><div className="num text-2xl font-semibold">{num(done.length, lang)}</div></div>
        <div className="card p-3"><div className="t-small text-muted">{t("sp.avg")}</div><div className="num text-2xl font-semibold">{pct(avg, lang)}</div></div>
        <div className="card p-3"><div className="t-small text-muted">{t("sh.missed")}</div><div className={`num text-2xl font-semibold ${missed ? "text-danger" : ""}`}>{num(missed, lang)}</div></div>
      </div>

      {/* History */}
      <section>
        <h2 className="t-section mb-2">{t("sp.history")}</h2>
        {rows.length === 0 ? <p className="card p-4 text-sm text-muted">{t("sh.noneYet")}</p> : (
          <ul className="card divide-y divide-border">
            {rows.map((x) => {
              const st = STATE[x.state];
              const inner = (
                <>
                  <st.icon size={18} className={`flex-none ${st.cls}`} />
                  <span className="min-w-0 flex-1">
                    <span className="block truncate font-medium">{x.title}</span>
                    <span className="t-small text-muted">{t(`kind.${x.kind}` as Key)} · {fmtDate(x.when, lang)}{st.label && <> · <span className={st.cls}>{st.label}</span></>}</span>
                  </span>
                  {x.score && x.state === "done" && <span className="num font-semibold">{x.score}</span>}
                  {x.href && <ClipboardCheck size={16} className="text-accent" />}
                </>
              );
              return (
                <li key={x.key}>
                  {x.href
                    ? <Link href={x.href} className="flex items-center gap-3 px-4 py-3 hover:bg-surface-2">{inner}</Link>
                    : <div className="flex items-center gap-3 px-4 py-3">{inner}</div>}
                </li>
              );
            })}
          </ul>
        )}
      </section>

      {/* Self-practice: readiness, coverage, weak topics, habits */}
      <section>
        <h2 className="t-section mb-3">{t("practice.self")}</h2>
        <PracticeSummary studentId={id} lang={lang} t={(k) => t(k as Key)}
          subjectIds={[...new Set([...s.enrollments.flatMap((e) => e.subject_ids), ...batches.flatMap((b) => b.subject_ids)])]} />
      </section>

      {/* How they're doing */}
      <section>
        <div className="mb-3 flex flex-wrap items-center gap-2">
          <h2 className="t-section flex-1">{t("nav.report")}</h2>
          {([["7", t("rp.d7")], ["30", t("rp.d30")], [undefined, t("rp.all")]] as const).map(([v, l]) => (
            <Link key={l} href={`/teacher/students/${id}${v ? `?days=${v}` : ""}`} className="chip text-xs" data-active={sp.days === v}>{l}</Link>
          ))}
        </div>
        <StudentReportView r={r} lang={lang} studentId={id} mentor />
      </section>
    </div>
  );
}
