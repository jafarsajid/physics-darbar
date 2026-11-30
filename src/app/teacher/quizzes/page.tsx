import Link from "next/link";
import { CircleHelp, ClipboardList, Dumbbell, FileText, Plus, Send, Target, Timer } from "lucide-react";
import { createClient } from "@/lib/supabase/server";
import { getT } from "@/lib/i18n/server";
import { getActiveProgram } from "@/lib/programs";
import { num, type Key } from "@/lib/i18n/dict";
import { EmptyState, Meta, PageHeader } from "@/components/ui/basics";

const ICON = { practice: Dumbbell, quiz: FileText, exam: Target } as const;

export default async function QuizzesPage({ searchParams }: { searchParams: Promise<{ kind?: string }> }) {
  const { kind } = await searchParams;
  const supabase = await createClient();
  const [{ lang, t }, active, { data }] = await Promise.all([
    getT(),
    getActiveProgram(),
    supabase.from("quizzes").select("id, title, kind, time_limit_sec, created_at, recipe, quiz_questions(count), assignments(count)")
      .order("created_at", { ascending: false }).limit(200),
  ]);

  // Inside a program, show that program's quizzes (older ones without a program show everywhere).
  const all = (data ?? []).filter((q) => {
    const pid = (q.recipe as { program_id?: string } | null)?.program_id;
    return !active || !pid || pid === active.id;
  });
  const list = all.filter((q) => !kind || q.kind === kind);
  const kinds = ["practice", "quiz", "exam"] as const;

  return (
    <div>
      <PageHeader title={t("qb.title")}
        action={<Link href="/teacher/quizzes/new" className="btn"><Plus size={18} />{t("qb.new")}</Link>} />

      {all.length === 0 ? (
        <EmptyState icon={<ClipboardList size={26} />} title={t("qb.none")} body={t("qb.noneBody")}
          action={{ href: "/teacher/quizzes/new", label: t("qb.first") }} />
      ) : (
        <>
          <div className="no-scrollbar -mx-4 mb-4 flex gap-2 overflow-x-auto px-4 md:mx-0 md:px-0">
            <Link href="/teacher/quizzes" className="chip" data-active={!kind}>{t("qb.all")} <span className="text-muted">{num(all.length, lang)}</span></Link>
            {kinds.map((k) => (
              <Link key={k} href={`/teacher/quizzes?kind=${k}`} className="chip" data-active={kind === k}>
                {t(`kind.${k}` as Key)} <span className="text-muted">{num(all.filter((q) => q.kind === k).length, lang)}</span>
              </Link>
            ))}
          </div>
          <ul className="grid gap-3 sm:grid-cols-2 lg:grid-cols-3">
            {list.map((q) => {
              const nq = (q.quiz_questions as { count: number }[])?.[0]?.count ?? 0;
              const na = (q.assignments as { count: number }[])?.[0]?.count ?? 0;
              const Icon = ICON[q.kind as keyof typeof ICON] ?? FileText;
              return (
                <li key={q.id}>
                  <Link href={`/teacher/quizzes/${q.id}`} className="card card-hover flex h-full flex-col gap-3 p-4">
                    <div className="flex items-center gap-2 text-sm text-muted">
                      <Icon size={16} className="text-accent" />{t(`kind.${q.kind}` as Key)}
                    </div>
                    <div className="font-semibold leading-snug">{q.title}</div>
                    <div className="mt-auto flex items-center gap-4 text-sm">
                      <Meta icon={CircleHelp} label={t("qb.tabQuestions")}>{num(nq, lang)}</Meta>
                      {q.time_limit_sec ? <Meta icon={Timer} label={t("qb.time")}>{num(Math.round(q.time_limit_sec / 60), lang)} {t("sh.min")}</Meta> : null}
                      <Meta icon={Send} label={t("qb.tabGiven")} tone={na ? "accent" : "muted"}>{na ? num(na, lang) : "—"}</Meta>
                    </div>
                  </Link>
                </li>
              );
            })}
          </ul>
        </>
      )}
    </div>
  );
}
