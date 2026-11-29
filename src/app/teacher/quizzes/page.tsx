import Link from "next/link";
import { createClient } from "@/lib/supabase/server";
import { getSyllabus } from "@/lib/syllabus";
import RecipeForm from "./RecipeForm";

const KIND: Record<string, string> = { quiz: "কুইজ", exam: "এক্সাম", practice: "প্র্যাকটিস" };

export default async function QuizzesPage() {
  const supabase = await createClient();
  const [subjects, { data: quizzes }] = await Promise.all([
    getSyllabus(),
    supabase.from("quizzes").select("id, title, kind, time_limit_sec, created_at, quiz_questions(count), assignments(count)")
      .order("created_at", { ascending: false }).limit(50),
  ]);

  return (
    <div className="space-y-6">
      <h1 className="text-2xl font-semibold">কুইজ ও এক্সাম</h1>
      <RecipeForm subjects={subjects.map((s) => ({
        id: s.id, name_bn: s.name_bn,
        chapters: s.chapters.map((c) => ({ id: c.id, number: c.number, name_bn: c.name_bn })),
      }))} />

      <section className="space-y-2">
        <h2 className="text-lg font-semibold">আগের কুইজ</h2>
        {(quizzes ?? []).length === 0 && <p className="text-sm text-muted">এখনো কোনো কুইজ নেই।</p>}
        <div className="card divide-y divide-border">
          {(quizzes ?? []).map((q) => {
            const nq = (q.quiz_questions as { count: number }[])?.[0]?.count ?? 0;
            const na = (q.assignments as { count: number }[])?.[0]?.count ?? 0;
            return (
              <Link key={q.id} href={`/teacher/quizzes/${q.id}`} className="flex items-center justify-between p-4 hover:bg-surface-2">
                <div>
                  <div className="font-medium">{q.title}</div>
                  <div className="text-xs text-muted">
                    {KIND[q.kind]} · {nq}টা প্রশ্ন{q.time_limit_sec ? ` · ${Math.round(q.time_limit_sec / 60)} মিনিট` : ""} · {na} বার অ্যাসাইন
                  </div>
                </div>
                <span className="text-muted">→</span>
              </Link>
            );
          })}
        </div>
      </section>
    </div>
  );
}
