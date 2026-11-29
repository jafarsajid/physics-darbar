import Link from "next/link";
import { notFound } from "next/navigation";
import { createClient } from "@/lib/supabase/server";
import MathText from "@/components/MathText";
import { AssignForm, RemoveQuestion, DeleteAssignment } from "./ui";

const KEY_BN: Record<string, string> = { a: "ক", b: "খ", c: "গ", d: "ঘ" };

function fmt(ts: string | null) {
  if (!ts) return "—";
  return new Date(ts).toLocaleString("bn-BD", { timeZone: "Asia/Dhaka", dateStyle: "medium", timeStyle: "short" });
}

export default async function QuizDetail({ params, searchParams }: {
  params: Promise<{ id: string }>; searchParams: Promise<{ short?: string }>;
}) {
  const { id } = await params;
  const { short } = await searchParams;
  const supabase = await createClient();

  const [{ data: quiz }, { data: qq }, { data: assignments }, { data: batches }, { data: students }, { data: attempts }] =
    await Promise.all([
      supabase.from("quizzes").select("*").eq("id", id).single(),
      supabase.from("quiz_questions")
        .select("position, questions(id, body, options, standard, novelty, question_keys(correct))")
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
            {questions.length}টা প্রশ্ন{quiz.time_limit_sec ? ` · ${Math.round(quiz.time_limit_sec / 60)} মিনিট` : " · সময়সীমা নেই"}
          </p>
        </div>
        <Link href="/teacher/quizzes" className="btn-ghost text-sm">← সব কুইজ</Link>
      </div>
      {short && <p className="card border-warn p-3 text-sm text-warn">প্রশ্ন কম পড়েছে: {short}। যা ছিল তা দিয়েই বানানো হয়েছে।</p>}

      <section className="grid gap-4 lg:grid-cols-2">
        <AssignForm quizId={id} batches={batches ?? []} students={students ?? []} />

        <div className="card space-y-3 p-4">
          <h2 className="font-semibold">কাকে দেওয়া হয়েছে</h2>
          {(assignments ?? []).length === 0 && <p className="text-sm text-muted">এখনো কাউকে দেওয়া হয়নি।</p>}
          {(assignments ?? []).map((a) => {
            const b = Array.isArray(a.batches) ? a.batches[0] : a.batches;
            const s = Array.isArray(a.profiles) ? a.profiles[0] : a.profiles;
            return (
              <div key={a.id} className="flex items-center justify-between text-sm">
                <div>
                  <div className="font-medium">{b?.name ?? s?.full_name}</div>
                  <div className="text-xs text-muted">খুলবে {fmt(a.opens_at)} · শেষ {fmt(a.due_at)} · {a.max_attempts} বার</div>
                </div>
                <DeleteAssignment id={a.id} quizId={id} />
              </div>
            );
          })}
        </div>
      </section>

      <section className="space-y-2">
        <h2 className="text-lg font-semibold">ফলাফল</h2>
        {(attempts ?? []).length === 0 && <p className="text-sm text-muted">এখনো কেউ জমা দেয়নি।</p>}
        {(attempts ?? []).length > 0 && (
          <div className="card divide-y divide-border">
            {(attempts ?? []).map((t) => {
              const p = Array.isArray(t.profiles) ? t.profiles[0] : t.profiles;
              const mins = t.submitted_at ? Math.round((+new Date(t.submitted_at) - +new Date(t.started_at)) / 60000) : 0;
              return (
                <div key={t.id} className="flex items-center justify-between p-3 text-sm">
                  <span>{p?.full_name} <span className="text-xs text-muted">@{p?.username}</span></span>
                  <span><b>{t.score}</b>/{t.max_score} <span className="text-xs text-muted">· {mins} মি.</span></span>
                </div>
              );
            })}
          </div>
        )}
      </section>

      <section className="space-y-3">
        <h2 className="text-lg font-semibold">প্রশ্নসমূহ</h2>
        {questions.map((q, i) => {
          const k = Array.isArray(q!.question_keys) ? q!.question_keys[0] : q!.question_keys;
          const correct = (k?.correct as string[] | undefined)?.[0];
          return (
            <div key={q!.id} className="card space-y-2 p-4">
              <div className="flex items-start justify-between gap-3">
                <div className="flex gap-2"><span className="text-muted">{i + 1}.</span><MathText text={q!.body} className="font-medium" /></div>
                <RemoveQuestion quizId={id} questionId={q!.id} />
              </div>
              <div className="grid gap-1 text-sm sm:grid-cols-2">
                {(q!.options as { key: string; text: string }[]).map((o) => (
                  <div key={o.key} className={`flex gap-2 ${o.key === correct ? "text-ok" : ""}`}>
                    <span className="text-muted">{KEY_BN[o.key]}.</span><MathText text={o.text} />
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
