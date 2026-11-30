import { requireStudent } from "@/lib/auth";
import { getT } from "@/lib/i18n/server";
import { pick } from "@/lib/i18n/dict";
import { getTopic } from "@/lib/topics";
import PracticeRunner from "./PracticeRunner";

export default async function PracticeRun({ searchParams }: { searchParams: Promise<{ topic?: string; review?: string }> }) {
  await requireStudent();
  const { topic, review } = await searchParams;
  const { lang, t } = await getT();
  const tp = topic ? await getTopic(topic) : null;
  const keys = ["practice.sure", "practice.unsure", "practice.guess", "practice.check", "practice.next", "practice.solution",
    "practice.done", "practice.empty", "practice.review", "practice.whyWrong", "practice.score", "nav.sPractice"] as const;
  const text = Object.fromEntries(keys.map((k) => [k, t(k)])) as Record<(typeof keys)[number], string>;
  return (
    <PracticeRunner
      mode={review || !topic ? { review: true } : { topicId: topic }}
      title={tp ? pick(tp, "name", lang) : t("practice.review")}
      text={text}
      lang={lang}
    />
  );
}
