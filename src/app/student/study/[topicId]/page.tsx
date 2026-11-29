import { notFound } from "next/navigation";
import { getT } from "@/lib/i18n/server";
import { getNote, getSiblings, getTopic } from "@/lib/topics";
import TopicView from "@/components/TopicView";

export default async function StudentTopic({ params }: { params: Promise<{ topicId: string }> }) {
  const { topicId } = await params;
  const { lang, t } = await getT();
  const topic = await getTopic(topicId);
  if (!topic) notFound();
  // RLS only returns notes for subjects this student takes
  const [{ note, isFallback }, siblings] = await Promise.all([getNote(topicId, lang), getSiblings(topic.chapter.id)]);
  return (
    <TopicView topic={topic} note={note} isFallback={isFallback} siblings={siblings} base="/student/study" lang={lang}
      labels={{ noNote: t("study.noNote"), otherLang: t("study.otherLang"), back: t("study.back") }} />
  );
}
