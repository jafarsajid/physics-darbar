import { notFound } from "next/navigation";
import { requireStudent } from "@/lib/auth";
import { getT } from "@/lib/i18n/server";
import { getNote, getSiblings, getTopic } from "@/lib/topics";
import TopicView from "@/components/TopicView";
import { chapterFiles } from "@/lib/files";
import { createAdminClient } from "@/lib/supabase/admin";
import { practiceCounts, progressFor } from "@/lib/practice";

export default async function StudentTopic({ params }: { params: Promise<{ topicId: string }> }) {
  const me = await requireStudent();
  const { topicId } = await params;
  const { lang, t } = await getT();
  const topic = await getTopic(topicId);
  if (!topic) notFound();
  // RLS only returns notes for subjects this student takes
  const [{ note, isFallback }, siblings, files, counts, prog, { count: due }] = await Promise.all([
    getNote(topicId, lang), getSiblings(topic.chapter.id),
    chapterFiles([topic.chapter.id]).then((m) => m.get(topic.chapter.id) ?? []),
    practiceCounts([topicId]), progressFor(me.id, [topicId]),
    createAdminClient().from("mistake_cards").select("item_id", { count: "exact", head: true })
      .eq("student_id", me.id).eq("topic_id", topicId).eq("retired", false).lte("due_at", new Date().toISOString()),
  ]);
  const p = prog.get(topicId);
  const practice = (counts.get(topicId) ?? 0) > 0 ? {
    href: `/student/practice/run?topic=${topicId}`, reviewHref: "/student/practice/run?review=1",
    mastery: p?.mastery ?? 0, n: p?.n ?? 0, due: due ?? 0,
    labels: { practise: t("nav.sPractice"), mastery: t("practice.mastery"), review: t("practice.review"), formulas: t("study.formulas") },
  } : null;
  return (
    <TopicView topic={topic} note={note} isFallback={isFallback} siblings={siblings} base="/student/study" lang={lang} files={files}
      practice={practice}
      labels={{ noNote: t("study.noNote"), otherLang: t("study.otherLang"), back: t("study.back") }} />
  );
}
