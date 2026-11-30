import Link from "next/link";
import { notFound } from "next/navigation";
import { createClient } from "@/lib/supabase/server";
import { getT } from "@/lib/i18n/server";
import { fmtDate, num, pick, type Key } from "@/lib/i18n/dict";
import { getCatalog, programLabel } from "@/lib/programs";
import { getSyllabus } from "@/lib/syllabus";
import { EmptyState } from "@/components/ui/basics";
import { BarChart3, ListChecks, Send } from "lucide-react";
import QuizEditor, { type EQuestion } from "./QuizEditor";
import QuizHeader, { CancelAssignment } from "./QuizHeader";

// AI generation runs as a server action from this page and can take a while
export const maxDuration = 120;

type Recipe = { chapters?: string[]; subject_id?: string; program_id?: string | null; lang?: "bn" | "en"; standard?: string };
type Row = {
  id: string; body: string; options: { key: string; text: string }[]; lang: "bn" | "en"; chapter_id: string | null;
  standard: string; review_status: string; source_exam: string | null; source_year: number | null;
  question_keys: { correct: string[]; explanation: string | null } | { correct: string[]; explanation: string | null }[] | null;
};
const QSEL = "id, body, options, lang, chapter_id, standard, review_status, source_exam, source_year, question_keys(correct, explanation)";

function toQ(r: Row): EQuestion {
  const k = Array.isArray(r.question_keys) ? r.question_keys[0] : r.question_keys;
  return {
    id: r.id, body: r.body, options: r.options ?? [], lang: r.lang, chapter_id: r.chapter_id, standard: r.standard,
    draft: r.review_status !== "approved", source: [r.source_exam, r.source_year].filter(Boolean).join(" "),
    correct: k?.correct?.[0] ?? null, explanation: k?.explanation ?? null,
  };
}

export default async function QuizPage({ params, searchParams }: {
  params: Promise<{ id: string }>; searchParams: Promise<{ tab?: string }>;
}) {
  const { id } = await params;
  const { tab = "questions" } = await searchParams;
  const supabase = await createClient();
  const [{ lang, t }, { data: quiz }] = await Promise.all([getT(), supabase.from("quizzes").select("*").eq("id", id).single()]);
  if (!quiz) notFound();
  const recipe = (quiz.recipe ?? {}) as Recipe;
  const chapterIds = recipe.chapters ?? [];
  const qLang = recipe.lang ?? "bn";

  const [catalog, syllabus, { data: qq }, { data: bank }, { data: assignments }, { data: batches }, { data: students }, { data: enr }, { data: attempts }] =
    await Promise.all([
      getCatalog(),
      getSyllabus(),
      supabase.from("quiz_questions").select(`position, questions(${QSEL})`).eq("quiz_id", id).order("position"),
      chapterIds.length
        ? supabase.from("questions").select(QSEL).in("chapter_id", chapterIds).eq("lang", qLang).eq("format", "mcq")
            .order("created_at", { ascending: false }).limit(600)
        : Promise.resolve({ data: [] as Row[] }),
      supabase.from("assignments").select("id, opens_at, due_at, max_attempts, batches(name), profiles(full_name)")
        .eq("quiz_id", id).order("created_at", { ascending: false }),
      supabase.from("batches").select("id, name, program_id").eq("is_active", true).order("name"),
      supabase.from("profiles").select("id, full_name, username").eq("role", "student").eq("is_active", true).order("full_name"),
      recipe.program_id ? supabase.from("enrollments").select("student_id").eq("program_id", recipe.program_id) : Promise.resolve({ data: null }),
      supabase.from("attempts").select("id, score, max_score, submitted_at, started_at, profiles(full_name, username)")
        .eq("quiz_id", id).not("submitted_at", "is", null).order("score", { ascending: false }),
    ]);

  const items = (qq ?? []).map((r) => (Array.isArray(r.questions) ? r.questions[0] : r.questions) as Row | null).filter(Boolean).map((r) => toQ(r!));

  const chapters = syllabus.flatMap((s) => s.chapters.map((c) => ({ ...c, subject: pick(s, "name", lang) })))
    .filter((c) => chapterIds.includes(c.id))
    .map((c) => ({ id: c.id, label: `${num(c.number, lang)}. ${pick(c, "name", lang)}`, subject: c.subject }));
  const program = recipe.program_id ? catalog.programs.find((p) => p.id === recipe.program_id) : null;
  const context = [program && programLabel(program, catalog.exams, lang), chapters[0]?.subject].filter(Boolean).join(" · ");

  // Assign targets: the program's batches and students when the quiz belongs to a program.
  const inProgram = new Set((enr ?? []).map((e) => e.student_id));
  const targetBatches = (batches ?? []).filter((b) => !recipe.program_id || b.program_id === recipe.program_id).map((b) => ({ id: b.id, name: b.name }));
  const targetStudents = (students ?? []).filter((s) => !enr || inProgram.has(s.id)).map((s) => ({ id: s.id, name: s.full_name, username: s.username }));

  const nAssign = (assignments ?? []).length;
  const nResults = (attempts ?? []).length;
  const tabs = [
    { key: "questions", label: t("qb.tabQuestions"), n: items.length, icon: ListChecks },
    { key: "given", label: t("qb.tabGiven"), n: nAssign, icon: Send },
    { key: "results", label: t("qb.tabResults"), n: nResults, icon: BarChart3 },
  ];

  return (
    <div>
      <QuizHeader lang={lang} quiz={{ id, title: quiz.title, kind: quiz.kind, minutes: quiz.time_limit_sec ? Math.round(quiz.time_limit_sec / 60) : null }}
        kindLabel={t(`kind.${quiz.kind}` as Key)} context={context} chapters={chapters.map((c) => c.label)}
        count={items.length} batches={targetBatches} students={targetStudents} />

      <nav className="no-scrollbar -mx-4 mb-5 flex gap-1 overflow-x-auto border-b border-border px-4 md:mx-0 md:px-0">
        {tabs.map((tb) => (
          <Link key={tb.key} href={`/teacher/quizzes/${id}${tb.key === "questions" ? "" : `?tab=${tb.key}`}`} scroll={false}
            className={`-mb-px inline-flex items-center gap-1.5 whitespace-nowrap border-b-2 px-3 py-2.5 text-sm ${tab === tb.key ? "border-accent font-semibold text-text" : "border-transparent text-muted hover:text-text"}`}>
            <tb.icon size={16} />{tb.label}
            {tb.n > 0 && <span className="num ml-1.5 rounded-full bg-surface-2 px-1.5 text-xs text-muted">{num(tb.n, lang)}</span>}
          </Link>
        ))}
      </nav>

      {tab === "questions" && (
        <QuizEditor lang={lang} quizId={id} items={items} bank={(bank ?? []).map((r) => toQ(r as Row))}
          chapters={chapters} qLang={qLang} standard={recipe.standard ?? "board"} context={[context, ...chapters.map((c) => c.label)].filter(Boolean)} />
      )}

      {tab === "given" && (nAssign === 0 ? (
        <EmptyState icon={<Send size={24} />} title={t("qb.givenNone")} />
      ) : (
        <ul className="card divide-y divide-border">
          {(assignments ?? []).map((a) => {
            const b = Array.isArray(a.batches) ? a.batches[0] : a.batches;
            const s = Array.isArray(a.profiles) ? a.profiles[0] : a.profiles;
            return (
              <li key={a.id} className="flex items-center gap-3 px-4 py-3">
                <div className="min-w-0 flex-1">
                  <div className="font-medium">{b?.name ?? s?.full_name}</div>
                  <div className="t-small text-muted">
                    {t("qb.opens")} {fmtDate(a.opens_at, lang)} · {t("qb.dueShort")} {fmtDate(a.due_at, lang)} · {num(a.max_attempts, lang)} {t("qb.times")}
                  </div>
                </div>
                <CancelAssignment id={a.id} quizId={id} lang={lang} />
              </li>
            );
          })}
        </ul>
      ))}

      {tab === "results" && (nResults === 0 ? (
        <EmptyState icon={<BarChart3 size={24} />} title={t("qb.resultsNone")} />
      ) : (
        <ul className="card divide-y divide-border">
          {(attempts ?? []).map((a) => {
            const p = Array.isArray(a.profiles) ? a.profiles[0] : a.profiles;
            const mins = a.submitted_at ? Math.round((+new Date(a.submitted_at) - +new Date(a.started_at)) / 60000) : 0;
            const pct = a.max_score ? Math.round((Number(a.score) / Number(a.max_score)) * 100) : 0;
            return (
              <li key={a.id} className="flex items-center gap-3 px-4 py-3">
                <span className="min-w-0 flex-1">{p?.full_name} <span className="t-small text-muted">@{p?.username}</span></span>
                <span className="num">{num(a.score ?? 0, lang)}/{num(a.max_score ?? 0, lang)}</span>
                <span className={`num w-12 text-right text-sm ${pct >= 80 ? "text-ok" : pct >= 50 ? "text-warn" : "text-danger"}`}>{num(pct, lang)}%</span>
                <span className="t-small w-14 text-right text-muted">{num(mins, lang)} {t("common.min")}</span>
              </li>
            );
          })}
        </ul>
      ))}
    </div>
  );
}
