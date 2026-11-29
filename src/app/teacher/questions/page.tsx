import Link from "next/link";
import { createClient } from "@/lib/supabase/server";
import { getSyllabus } from "@/lib/syllabus";
import MathText from "@/components/MathText";
import { DeleteButton, ChapterFilter } from "./ui";

const STD: Record<string, string> = { board: "বোর্ড", admission: "ভর্তি", csca: "CSCA" };
const KEY_BN: Record<string, string> = { a: "ক", b: "খ", c: "গ", d: "ঘ" };

export default async function QuestionBank({ searchParams }: { searchParams: Promise<{ chapter?: string }> }) {
  const { chapter } = await searchParams;
  const supabase = await createClient();
  const subjects = await getSyllabus();

  let query = supabase
    .from("questions")
    .select("id, body, options, standard, novelty, difficulty, lang, source_exam, source_year, ai_generated, review_status, topics(name_bn), question_keys(correct)")
    .order("created_at", { ascending: false })
    .limit(100);
  if (chapter) query = query.eq("chapter_id", chapter);
  const { data: questions } = await query;

  return (
    <div className="space-y-4">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <h1 className="text-2xl font-semibold">প্রশ্ন ব্যাংক</h1>
        <Link href={`/teacher/questions/new${chapter ? `?chapter=${chapter}` : ""}`} className="btn">+ নতুন MCQ</Link>
      </div>

      <ChapterFilter subjects={subjects.map((s) => ({ id: s.id, name_bn: s.name_bn, chapters: s.chapters.map((c) => ({ id: c.id, number: c.number, name_bn: c.name_bn })) }))} value={chapter ?? ""} />

      {(questions ?? []).length === 0 && <p className="card p-4 text-sm text-muted">এই অংশে এখনো কোনো প্রশ্ন নেই।</p>}

      <div className="space-y-3">
        {(questions ?? []).map((q) => {
          const key = Array.isArray(q.question_keys) ? q.question_keys[0] : q.question_keys;
          const correct = (key?.correct as string[] | undefined)?.[0];
          const topic = Array.isArray(q.topics) ? q.topics[0] : q.topics;
          return (
            <div key={q.id} className="card space-y-2 p-4">
              <div className="flex flex-wrap gap-2 text-xs text-muted">
                <span className="rounded bg-surface-2 px-2 py-0.5">{STD[q.standard]}</span>
                <span className="rounded bg-surface-2 px-2 py-0.5">{q.novelty}</span>
                <span className="rounded bg-surface-2 px-2 py-0.5">কঠিনতা {q.difficulty}</span>
                {topic?.name_bn && <span>{topic.name_bn}</span>}
                {q.source_exam && <span>· {q.source_exam} {q.source_year}</span>}
                {q.ai_generated && <span className="text-warn">· AI</span>}
                {q.review_status === "draft" && <span className="text-warn">· রিভিউ বাকি</span>}
              </div>
              <MathText text={q.body} className="font-medium" />
              <div className="grid gap-1 text-sm sm:grid-cols-2">
                {(q.options as { key: string; text: string }[] | null)?.map((o) => (
                  <div key={o.key} className={`flex gap-2 ${o.key === correct ? "text-ok" : ""}`}>
                    <span className="text-muted">{KEY_BN[o.key]}.</span><MathText text={o.text} />
                  </div>
                ))}
              </div>
              <div className="flex gap-2 pt-1">
                <Link href={`/teacher/questions/${q.id}`} className="btn-ghost text-xs">সম্পাদনা</Link>
                <DeleteButton id={q.id} />
              </div>
            </div>
          );
        })}
      </div>
    </div>
  );
}
