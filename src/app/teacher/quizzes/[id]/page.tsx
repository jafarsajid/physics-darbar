import Link from "next/link";
import { notFound } from "next/navigation";
import { createClient } from "@/lib/supabase/server";
import { getT } from "@/lib/i18n/server";
import { OPTION_LABEL, fmtDate, type Lang } from "@/lib/i18n/dict";
import MathText from "@/components/MathText";
import { AssignForm, RemoveQuestion, DeleteAssignment } from "./ui";

export default async function QuizDetail({ params, searchParams }: {
  params: Promise<{ id: string }>; searchParams: Promise<{ short?: string }>;
}) {
  const { id } = await params;
  const { short } = await searchParams;
  const supabase = await createClient();
  const { lang, t } = await getT();

  const [{ data: quiz }, { data: qq }, { data: assignments }, { data: batches }, { data: students }, { data: attempts }] =
    await Promise.all([
      supabase.from("quizzes").select("*").eq("id", id).single(),
      supabase.from("quiz_questions")
        .select("position, questions(id, body, options, lang, standard, novelty, question_keys(correct))")
        .eq("quiz_id", id).order("position"),
      supabase.from("assignments")
        .select("id, opens_at, due_at, max_attempts, batches(name), profiles(full_name)")
        .eq("quiz_id", id).order("created_at", { ascending: false }),
      supabase.from("batches").select("id, name").eq("is_active", true).order("name"),
      supabase.from("profiles").select("id, full_name").eq("role", "student").eq("is_active", true).order("full_name"),
      supabase.from("attempts")
        .select("id, score, max_score, submitted_at, started_at, profiles(full_name, username)")
        .eq("quiz_id", id).not("submitted_at", "is", null).order("score", { ascending: false }),
    ]);
  if (!quiz) notFound();

  const questions = (qq ?? []).map((r) => (Array.isArray(r.questions) ? r.questions[0] : r.questions)).filter(Boolean);

  return (
    <div className="space-y-6">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <div>
          <h1 className="text-2xl font-semibold">{quiz.title}</h1>
          <p className="text-sm text-muted">
            {questions.length}{t("common.questionsN")} · {quiz.time_limit_sec ? `${Math.round(quiz.time_limit_sec / 60)} ${t("common.minutes")}` : t("qz.noLimit")}
          </p>
        </div>
        <Link href="/teacher/quizzes" className="btn-ghost text-sm">{t("qz.all")}</Link>
      </div>
      {short && <p className="card border-warn p-3 text-sm text-warn">{t("qz.short")}: {short}. {t("qz.shortTail")}</p>}

      <section className="grid gap-4 lg:grid-cols-2">
        <AssignForm quizId={id} batches={batches ?? []} students={students ?? []} lang={lang} />

        <div className="card space-y-3 p-4">
          <h2 className="font-semibold">{t("qz.given")}</h2>
          {(assignments ?? []).length === 0 && <p className="text-sm text-muted">{t("qz.notGiven")}</p>}
          {(assignments ?? []).map((a) => {
            const b = Array.isArray(a.batches) ? a.batches[0] : a.batches;
            const s = Array.isArray(a.profiles) ? a.profiles[0] : a.profiles;
            return (
              <div key={a.id} className="flex items-center justify-between text-sm">
                <div>
                  <div className="font-medium">{b?.name ?? s?.full_name}</div>
                  <div className="text-xs text-muted">
                    {t("qz.opensAt")} {fmtDate(a.opens_at, lang)} · {t("qz.dueAt")} {fmtDate(a.due_at, lang)} · {a.max_attempts} {t("qz.times")}
                  </div>
                </div>
                <DeleteAssignment id={a.id} quizId={id} lang={lang} />
              </div>
            );
          })}
        </div>
      </section>

      <section className="space-y-2">
        <h2 className="text-lg font-semibold">{t("qz.results")}</h2>
        {(attempts ?? []).length === 0 && <p className="text-sm text-muted">{t("qz.noResults")}</p>}
        {(attempts ?? []).length > 0 && (
          <div className="card divide-y divide-border">
            {(attempts ?? []).map((a) => {
              const p = Array.isArray(a.profiles) ? a.profiles[0] : a.profiles;
              const mins = a.submitted_at ? Math.round((+new Date(a.submitted_at) - +new Date(a.started_at)) / 60000) : 0;
              return (
                <div key={a.id} className="flex items-center justify-between p-3 text-sm">
                  <span>{p?.full_name} <span className="text-xs text-muted">@{p?.username}</span></span>
                  <span><b>{a.score}</b>/{a.max_score} <span className="text-xs text-muted">· {mins} {t("common.min")}</span></span>
                </div>
              );
            })}
          </div>
        )}
      </section>

      <section className="space-y-3">
        <h2 className="text-lg font-semibold">{t("qz.questions")}</h2>
        {questions.map((q, i) => {
          const k = Array.isArray(q!.question_keys) ? q!.question_keys[0] : q!.question_keys;
          const correct = (k?.correct as string[] | undefined)?.[0];
          const L = OPTION_LABEL[(q!.lang as Lang) ?? "bn"];
          return (
            <div key={q!.id} className="card space-y-2 p-4">
              <div className="flex items-start justify-between gap-3">
                <div className="flex gap-2"><span className="text-muted">{i + 1}.</span><MathText text={q!.body} className="font-medium" /></div>
                <RemoveQuestion quizId={id} questionId={q!.id} label={t("common.remove")} />
              </div>
              <div className="grid gap-1 text-sm sm:grid-cols-2">
                {(q!.options as { key: string; text: string }[]).map((o) => (
                  <div key={o.key} className={`flex gap-2 ${o.key === correct ? "text-ok" : ""}`}>
                    <span className="text-muted">{L[o.key]}.</span><MathText text={o.text} />
                  </div>
                ))}
              </div>
            </div>
          );
        })}
      </section>
    </div>
  );
}
