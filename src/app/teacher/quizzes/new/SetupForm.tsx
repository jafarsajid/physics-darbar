"use client";

import { useMemo, useState, useTransition } from "react";
import { useRouter } from "next/navigation";
import { Dumbbell, FileText, Target, Loader2 } from "lucide-react";
import ChoiceCard, { ChoiceGrid } from "@/components/ui/ChoiceCard";
import ChipSelect from "@/components/ui/ChipSelect";
import MultiSelect from "@/components/ui/MultiSelect";
import { useToast } from "@/components/ui/Toast";
import { num, translator, type Key, type Lang } from "@/lib/i18n/dict";
import { createQuizDraft } from "../actions";

type Exam = {
  code: string; category: string; name: string; standard: string;
  subjects: { id: string; name: string; chapters: { id: string; number: number; name: string }[] }[];
};
type Kind = "practice" | "quiz" | "exam";

const KINDS: { kind: Kind; icon: typeof Dumbbell; desc: Key }[] = [
  { kind: "practice", icon: Dumbbell, desc: "qb.practiceDesc" },
  { kind: "quiz", icon: FileText, desc: "qb.quizDesc" },
  { kind: "exam", icon: Target, desc: "qb.examDesc" },
];

/** One short screen: kind → (category → exam, only without an active program) → subject → chapters → time → title. */
export default function SetupForm({ lang, program, exams }: {
  lang: Lang; program: { id: string; exam_code: string; medium: "bn" | "en"; label: string } | null; exams: Exam[];
}) {
  const t = translator(lang);
  const router = useRouter();
  const toast = useToast();
  const [pending, start] = useTransition();

  const [kind, setKind] = useState<Kind | null>("quiz");
  const [cat, setCat] = useState("");
  const [examCode, setExamCode] = useState(program?.exam_code ?? "");
  const [subjectId, setSubjectId] = useState("");
  const [chapters, setChapters] = useState<string[]>([]);
  const [minutes, setMinutes] = useState("");
  const [title, setTitle] = useState("");
  const [titleTouched, setTitleTouched] = useState(false);
  const [qLang, setQLang] = useState<"bn" | "en">(program?.medium ?? lang);

  const exam = exams.find((e) => e.code === examCode);
  const subject = exam?.subjects.find((s) => s.id === subjectId);
  const chapterOpts = useMemo(() => (subject?.chapters ?? []).map((c) => ({
    value: c.id, label: `${num(c.number, lang)}. ${c.name}`,
  })), [subject, lang]);

  const autoTitle = useMemo(() => {
    const names = chapters.map((id) => subject?.chapters.find((c) => c.id === id)?.name).filter(Boolean);
    const head = names.length > 2 ? `${names.slice(0, 2).join(", ")} +${num(names.length - 2, lang)}` : names.join(" ও ");
    return [head, kind && t(`kind.${kind}` as Key)].filter(Boolean).join(" · ");
  }, [chapters, subject, kind, lang, t]);
  const finalTitle = titleTouched ? title : autoTitle;

  const ready = kind && exam && subject && chapters.length > 0 && finalTitle.trim();
  const [tried, setTried] = useState(false);
  const missing = [
    !kind && t("qb.kindQ"),
    !exam && t("qb.exam"),
    !subject && t("qb.subject"),
    chapters.length === 0 && t("qb.chapters"),
    !finalTitle.trim() && t("qb.name"),
  ].filter(Boolean) as string[];

  function submit() {
    setTried(true);
    if (!ready) return;
    start(async () => {
      const r = await createQuizDraft({
        kind: kind!, title: finalTitle.trim(),
        minutes: minutes.trim() ? Number(minutes) : null,
        chapters, subject_id: subject!.id, program_id: program?.id ?? null, exam_code: exam!.code,
        lang: examCode === "csca" ? "en" : qLang,
        standard: (["board", "admission", "csca"].includes(exam!.standard) ? exam!.standard : "board") as "board",
      });
      if ("error" in r) { toast(r.error, { tone: "danger" }); return; }
      router.push(`/teacher/quizzes/${r.id}`);
    });
  }

  const cats = [...new Set(exams.map((e) => e.category))];

  return (
    <form className="space-y-7" onSubmit={(e) => { e.preventDefault(); submit(); }}>
      <section className="space-y-3">
        <h2 className="t-section">{t("qb.kindQ")}</h2>
        <ChoiceGrid>
          {KINDS.map((k) => (
            <ChoiceCard key={k.kind} icon={<k.icon size={22} />} title={t(`kind.${k.kind}` as Key)} description={t(k.desc)}
              selected={kind === k.kind} onClick={() => setKind(k.kind)} />
          ))}
        </ChoiceGrid>
      </section>

      <section className="card space-y-5 p-5">
        {!program && (
          <div className="grid gap-4 sm:grid-cols-2">
            <div>
              <label className="label" htmlFor="qb-cat">{t("qb.category")}</label>
              <select id="qb-cat" className="input" value={cat} onChange={(e) => { setCat(e.target.value); setExamCode(""); setSubjectId(""); setChapters([]); }}>
                <option value="">{t("qb.choose")}</option>
                {cats.map((c) => <option key={c} value={c}>{t(`cat.${c}` as Key)}</option>)}
              </select>
            </div>
            <div>
              <label className="label" htmlFor="qb-exam">{t("qb.exam")}</label>
              <select id="qb-exam" className="input" value={examCode} disabled={!cat}
                onChange={(e) => { setExamCode(e.target.value); setSubjectId(""); setChapters([]); }}>
                <option value="">{t("qb.choose")}</option>
                {exams.filter((e) => e.category === cat).map((e) => <option key={e.code} value={e.code}>{e.name}</option>)}
              </select>
            </div>
          </div>
        )}

        <div>
          <label className="label" htmlFor="qb-subj">{t("qb.subject")}</label>
          <select id="qb-subj" className="input" value={subjectId} disabled={!exam}
            onChange={(e) => { setSubjectId(e.target.value); setChapters([]); }}>
            <option value="">{exam && exam.subjects.length === 0 ? t("prog.noSyllabus") : t("qb.choose")}</option>
            {exam?.subjects.map((s) => <option key={s.id} value={s.id}>{s.name}</option>)}
          </select>
        </div>

        {subject && (
          <div>
            <span className="label">{t("qb.chapters")}</span>
            <MultiSelect options={chapterOpts} value={chapters} onChange={setChapters}
              addLabel={t("qb.addChapter")} searchPlaceholder={t("qb.searchChapter")} />
          </div>
        )}

        <div className="grid gap-4 sm:grid-cols-2">
          {kind !== "practice" && (
            <div>
              <label className="label" htmlFor="qb-min">{t("qb.time")}</label>
              <div className="relative">
                <input id="qb-min" type="number" inputMode="numeric" min={0} className="input num pr-20" value={minutes}
                  onChange={(e) => setMinutes(e.target.value)} placeholder="—" />
                <span className="pointer-events-none absolute right-3 top-1/2 -translate-y-1/2 text-sm text-muted">{t("qb.minutes")}</span>
              </div>
              <p className="t-small mt-1 text-muted">{t("qb.timeHelp")}</p>
            </div>
          )}
          {!program && examCode && examCode !== "csca" && (
            <div>
              <span className="label">{t("qb.lang")}</span>
              <ChipSelect value={qLang} onChange={(v) => setQLang(v as "bn" | "en")}
                options={[{ value: "bn", label: t("common.bangla") }, { value: "en", label: t("common.english") }]} />
            </div>
          )}
        </div>

        <div>
          <label className="label" htmlFor="qb-title">{t("qb.name")}</label>
          <input id="qb-title" className="input" value={finalTitle}
            onChange={(e) => { setTitleTouched(true); setTitle(e.target.value); }} />
          <p className="t-small mt-1 text-muted">{t("qb.nameHelp")}</p>
        </div>
      </section>

      <div className="flex flex-col items-stretch gap-2 sm:items-end">
        {tried && missing.length > 0 && <p className="field-error">{t("qb.missing")}: {missing.join(", ")}</p>}
        <button type="submit" className="btn w-full sm:w-auto" disabled={pending}>
          {pending && <Loader2 size={17} className="spin" />}{t("qb.next")}
        </button>
      </div>
    </form>
  );
}
