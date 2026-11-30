"use client";

import { withP } from "@/lib/program-cookie";
import { useRouter } from "next/navigation";
import { translator, type Key, type Lang } from "@/lib/i18n/dict";

export type FilterData = {
  exams: { code: string; category: string; name: string;
    subjects: { id: string; name: string; chapters: { id: string; number: number; name: string }[] }[] }[];
};
export type FilterValue = { cat?: string; exam?: string; subject?: string; chapter?: string };

const CATS = ["academic", "admission", "scholarship"] as const;

/** Category → exam → subject → chapter. Each choice narrows the next; the URL holds the state. */
export default function ContextFilter({ data, value, basePath, lang, withChapter = true }: {
  data: FilterData; value: FilterValue; basePath: string; lang: Lang; withChapter?: boolean;
}) {
  const t = translator(lang);
  const router = useRouter();
  const go = (v: FilterValue) => {
    const q = new URLSearchParams();
    Object.entries(v).forEach(([k, x]) => { if (x) q.set(k, x); });
    router.push(withP(`${basePath}${q.size ? `?${q}` : ""}`));
  };

  const exams = data.exams.filter((e) => !value.cat || e.category === value.cat);
  const exam = data.exams.find((e) => e.code === value.exam);
  const subject = exam?.subjects.find((s) => s.id === value.subject);

  return (
    <div className="space-y-3">
      <div className="flex flex-wrap gap-2">
        {CATS.map((c) => (
          <button key={c} type="button" onClick={() => go({ cat: value.cat === c ? undefined : c })}
            className={`rounded-full border px-3 py-1 text-sm ${value.cat === c ? "border-accent bg-accent text-accent-text" : "border-border hover:bg-surface-2"}`}>
            {t(`cat.${c}` as Key)}
          </button>
        ))}
      </div>
      <div className="grid gap-2 sm:grid-cols-3">
        <select className="input" value={value.exam ?? ""}
          onChange={(e) => {
            const ex = data.exams.find((x) => x.code === e.target.value);
            go({ cat: ex?.category ?? value.cat, exam: e.target.value || undefined });
          }}>
          <option value="">{t("filter.chooseExam")}</option>
          {exams.map((e) => <option key={e.code} value={e.code}>{e.name}</option>)}
        </select>
        <select className="input" value={value.subject ?? ""} disabled={!exam}
          onChange={(e) => go({ cat: value.cat, exam: value.exam, subject: e.target.value || undefined })}>
          <option value="">{exam && exam.subjects.length === 0 ? t("prog.noSyllabus") : t("filter.chooseSubject")}</option>
          {exam?.subjects.map((s) => <option key={s.id} value={s.id}>{s.name}</option>)}
        </select>
        {withChapter && (
          <select className="input" value={value.chapter ?? ""} disabled={!subject}
            onChange={(e) => go({ ...value, chapter: e.target.value || undefined })}>
            <option value="">{t("filter.allChapters")}</option>
            {subject?.chapters.map((c) => <option key={c.id} value={c.id}>{c.number}. {c.name}</option>)}
          </select>
        )}
      </div>
    </div>
  );
}
