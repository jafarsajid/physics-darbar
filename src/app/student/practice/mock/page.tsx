import { requireStudent } from "@/lib/auth";
import { getT } from "@/lib/i18n/server";
import { pick } from "@/lib/i18n/dict";
import { getSyllabus } from "@/lib/syllabus";
import MockRunner from "./MockRunner";

export const maxDuration = 120;

export default async function MockPage({ searchParams }: { searchParams: Promise<{ subject?: string; n?: string; min?: string }> }) {
  await requireStudent();
  const { subject: sid, n, min } = await searchParams;
  const { lang, t } = await getT();
  const subject = (await getSyllabus()).find((s) => s.id === sid);
  const csca = subject?.code.startsWith("csca");
  // CSCA: 48 questions in 60 minutes per subject (75 s each)
  const count = Number(n) || (csca ? 48 : 30);
  const minutes = Number(min) || (csca ? 60 : Math.round((count * 75) / 60));
  const keys = ["practice.mock", "practice.start", "practice.next", "practice.prev", "practice.submit", "practice.score", "practice.solution",
    "practice.sure", "practice.unsure", "practice.guess", "practice.byTopic", "practice.wrongOnes", "practice.timeUp", "nav.sPractice"] as const;
  const text = Object.fromEntries(keys.map((k) => [k, t(k)])) as Record<string, string>;
  return <MockRunner subjectId={sid ?? ""} title={subject ? pick(subject, "name", lang) : ""} count={count} minutes={minutes} text={text} lang={lang} />;
}
