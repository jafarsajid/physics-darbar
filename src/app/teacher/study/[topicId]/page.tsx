import { notFound } from "next/navigation";
import { getT } from "@/lib/i18n/server";
import { getNote, getSiblings, getTopic } from "@/lib/topics";
import TopicView from "@/components/TopicView";
import { chapterFiles } from "@/lib/files";
import NoteEditor from "./NoteEditor";

// AI note drafts run as a server action from this page
export const maxDuration = 120;

export default async function MentorTopic({ params }: { params: Promise<{ topicId: string }> }) {
  const { topicId } = await params;
  const { lang, t } = await getT();
  const topic = await getTopic(topicId);
  if (!topic) notFound();
  const [{ note, isFallback, all }, siblings] = await Promise.all([getNote(topicId, lang), getSiblings(topic.chapter.id)]);
  const files = (await chapterFiles([topic.chapter.id])).get(topic.chapter.id) ?? [];
  return (
    <div className="space-y-6">
      <TopicView topic={topic} note={note} isFallback={isFallback} siblings={siblings} base="/teacher/study" lang={lang} files={files}
        labels={{ noNote: t("study.noNote"), otherLang: t("study.otherLang"), back: t("study.back") }} />
      <NoteEditor topicId={topicId} notes={all} lang={lang} />
    </div>
  );
}
