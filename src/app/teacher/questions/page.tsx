import Link from "next/link";
import { createClient } from "@/lib/supabase/server";
import { getSyllabus, syllabusOptions } from "@/lib/syllabus";
import { getT } from "@/lib/i18n/server";
import { OPTION_LABEL, pick, type Key, type Lang } from "@/lib/i18n/dict";
import MathText from "@/components/MathText";
import { ApproveButton, DeleteButton, ChapterFilter } from "./ui";

export default async function QuestionBank({ searchParams }: { searchParams: Promise<{ chapter?: string }> }) {
  const { chapter } = await searchParams;
  const supabase = await createClient();
  const [subjects, { lang, t }] = await Promise.all([getSyllabus(), getT()]);

  let query = supabase
    .from("questions")
    .select("id, body, options, standard, novelty, difficulty, lang, source_exam, source_year, ai_generated, review_status, topics(name_bn, name_en), question_keys(correct)")
    .order("created_at", { ascending: false })
    .limit(100);
  if (chapter) query = query.eq("chapter_id", chapter);
  const { data: questions } = await query;
  const drafts = (questions ?? []).filter((q) => q.review_status === "draft").map((q) => q.id);

  return (
    <div className="space-y-4">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <h1 className="text-2xl font-semibold">{t("q.title")}</h1>
        <Link href={`/teacher/questions/new${chapter ? `?chapter=${chapter}` : ""}`} className="btn">{t("q.new")}</Link>
      </div>

      <div className="flex flex-wrap items-center gap-3">
        <ChapterFilter subjects={syllabusOptions(subjects, lang)} value={chapter ?? ""} allLabel={t("q.allChapters")} />
        {drafts.length > 0 && <ApproveButton ids={drafts} label={`${t("q.approve")} (${drafts.length})`} />}
      </div>

      {(questions ?? []).length === 0 && <p className="card p-4 text-sm text-muted">{t("q.empty")}</p>}

      <div className="space-y-3">
        {(questions ?? []).map((q) => {
          const key = Array.isArray(q.question_keys) ? q.question_keys[0] : q.question_keys;
          const correct = (key?.correct as string[] | undefined)?.[0];
          const topic = Array.isArray(q.topics) ? q.topics[0] : q.topics;
          const L = OPTION_LABEL[(q.lang as Lang) ?? "bn"];
          return (
            <div key={q.id} className={`card space-y-2 p-4 ${q.review_status === "draft" ? "border-warn" : ""}`}>
              <div className="flex flex-wrap gap-2 text-xs text-muted">
                <span className="rounded bg-surface-2 px-2 py-0.5">{t(`std.${q.standard}` as Key)}</span>
                <span className="rounded bg-surface-2 px-2 py-0.5">{q.novelty}</span>
                <span className="rounded bg-surface-2 px-2 py-0.5">{t("q.difficulty")} {q.difficulty}</span>
                <span className="rounded bg-surface-2 px-2 py-0.5">{q.lang === "en" ? "EN" : "বাং"}</span>
                {topic && <span>{pick(topic, "name", lang)}</span>}
                {q.source_exam && <span>· {q.source_exam} {q.source_year}</span>}
                {q.ai_generated && <span className="text-warn">· {t("q.ai")}</span>}
                {q.review_status === "draft" && <span className="text-warn">· {t("q.needsReview")}</span>}
              </div>
              <MathText text={q.body} className="font-medium" />
              <div className="grid gap-1 text-sm sm:grid-cols-2">
                {(q.options as { key: string; text: string }[] | null)?.map((o) => (
                  <div key={o.key} className={`flex gap-2 ${o.key === correct ? "text-ok" : ""}`}>
                    <span className="text-muted">{L[o.key]}.</span><MathText text={o.text} />
                  </div>
                ))}
              </div>
              <div className="flex gap-2 pt-1">
                {q.review_status === "draft" && <ApproveButton ids={[q.id]} label={t("q.approve")} />}
                <Link href={`/teacher/questions/${q.id}`} className="btn-ghost text-xs">{t("common.edit")}</Link>
                <DeleteButton id={q.id} lang={lang} />
              </div>
            </div>
          );
        })}
      </div>
    </div>
  );
}
