"use client";

import { useMemo, useState, useTransition } from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import { GraduationCap, Landmark, Globe2, PartyPopper, Languages } from "lucide-react";
import Modal from "@/components/ui/Modal";
import Stepper from "@/components/ui/Stepper";
import ChoiceCard, { ChoiceGrid } from "@/components/ui/ChoiceCard";
import ChipSelect from "@/components/ui/ChipSelect";
import { useToast } from "@/components/ui/Toast";
import { setProgramCookie } from "@/lib/program-cookie";
import { createProgramQuick } from "@/app/teacher/programs/actions";
import { num, translator, type Key, type Lang } from "@/lib/i18n/dict";

export type WizardExam = { code: string; category: string; name: string; subjects: string[] };
export type ExistingProgram = { id: string; exam_code: string; session_year: number; medium: "bn" | "en" };

const CATS = [
  { code: "academic", icon: GraduationCap, desc: "np.academicDesc" },
  { code: "admission", icon: Landmark, desc: "np.admissionDesc" },
  { code: "scholarship", icon: Globe2, desc: "np.scholarshipDesc" },
] as const;

/** UX_SPEC §3.2 — type → exam → year → version → subjects, one question per step. */
export default function NewProgramWizard({ open, onClose, lang, exams, existing }: {
  open: boolean; onClose: () => void; lang: Lang; exams: WizardExam[]; existing: ExistingProgram[];
}) {
  const t = translator(lang);
  const router = useRouter();
  const toast = useToast();
  const [pending, start] = useTransition();
  const [step, setStep] = useState(0);
  const [cat, setCat] = useState<string | null>(null);
  const [examCode, setExamCode] = useState<string | null>(null);
  const [year, setYear] = useState<number | null>(null);
  const [medium, setMedium] = useState<"bn" | "en" | null>(null);
  const [done, setDone] = useState<string | null>(null);
  const [error, setError] = useState(false);

  const exam = exams.find((e) => e.code === examCode);
  const isCsca = examCode === "csca";
  const effMedium = isCsca ? "en" : medium;
  const now = new Date().getFullYear();
  const years = [now, now + 1, now + 2, now + 3];

  // Steps: 0 type · 1 exam · 2 year · 3 version (skipped for CSCA) · 4 subjects
  const order = isCsca ? [0, 1, 2, 4] : [0, 1, 2, 3, 4];
  const pos = order.indexOf(step);

  const dup = useMemo(() => existing.find((p) => p.exam_code === examCode && p.session_year === year && p.medium === effMedium),
    [existing, examCode, year, effMedium]);

  const preview = [
    exam && year ? `${exam.name}-${num(String(year).slice(-2), lang)}` : exam?.name,
    effMedium && (effMedium === "bn" ? t("common.bangla") : t("common.english")),
    step === 4 && exam?.subjects.length ? exam.subjects.join(", ") : null,
  ].filter(Boolean).join(" · ");

  function reset() {
    setStep(0); setCat(null); setExamCode(null); setYear(null); setMedium(null); setDone(null); setError(false);
  }
  function close() { onClose(); setTimeout(reset, 250); }

  const canNext = [!!cat, !!examCode, !!year, !!effMedium, !dup][step] ?? false;
  const next = () => {
    if (step < 4) { setStep(order[pos + 1]); return; }
    setError(false);
    start(async () => {
      const r = await createProgramQuick({ exam_code: examCode!, session_year: year!, medium: effMedium! });
      if (!r.ok) { setError(true); return; }
      toast(t("np.created"));
      setDone(r.id);
      router.refresh();
    });
  };

  const openExisting = (id: string) => { setProgramCookie(id); close(); router.refresh(); };

  const questions = [t("np.q1"), t("np.q2"), t("np.q3"), t("np.q4"), t("np.q5")];

  return (
    <Modal open={open} onClose={close} title={t("np.title")} closeLabel={t("shell.close")} wide>
      {done ? (
        <div className="flex flex-col items-center gap-3 py-8 text-center">
          <div className="flex h-14 w-14 items-center justify-center rounded-full bg-accent-soft text-accent"><PartyPopper size={26} /></div>
          <p className="t-section">{t("np.created")}</p>
          <p className="text-muted">{preview}</p>
          <Link href="/teacher/students" onClick={close} className="btn mt-2">{t("np.firstStudent")}</Link>
        </div>
      ) : (
        <Stepper total={order.length} current={pos} stepLabel={`${t("np.step")} ${num(pos + 1, lang)}/${num(order.length, lang)}`}
          question={questions[step]} preview={preview || "—"} previewLabel={t("np.preview")}
          onBack={() => setStep(order[pos - 1])} onNext={next} backLabel={t("np.back")}
          nextLabel={step === 4 ? t("np.create") : t("np.next")} canNext={canNext} pending={pending}>
          {step === 0 && (
            <ChoiceGrid>
              {CATS.map((c) => (
                <ChoiceCard key={c.code} icon={<c.icon size={22} />} title={t(`cat.${c.code}` as Key)} description={t(c.desc)}
                  selected={cat === c.code}
                  onClick={() => { setCat(c.code); setExamCode(null); setStep(1); }} />
              ))}
            </ChoiceGrid>
          )}
          {step === 1 && (
            <ChoiceGrid cols={2}>
              {exams.filter((e) => e.category === cat).map((e) => (
                <ChoiceCard key={e.code} title={e.name} selected={examCode === e.code}
                  description={e.subjects.length ? e.subjects.join(", ") : t("np.noSyllabus")}
                  onClick={() => { setExamCode(e.code); setStep(2); }} />
              ))}
            </ChoiceGrid>
          )}
          {step === 2 && (
            <ChipSelect ariaLabel={questions[2]} value={year ? String(year) : null}
              options={years.map((y) => ({ value: String(y), label: num(y, lang) }))}
              onChange={(v) => { setYear(Number(v)); setStep(isCsca ? 4 : 3); }} />
          )}
          {step === 3 && (
            <ChoiceGrid cols={2}>
              <ChoiceCard icon={<Languages size={22} />} title={t("common.bangla")} selected={medium === "bn"}
                onClick={() => { setMedium("bn"); setStep(4); }} />
              <ChoiceCard icon={<Languages size={22} />} title={t("common.english")} selected={medium === "en"}
                onClick={() => { setMedium("en"); setStep(4); }} />
            </ChoiceGrid>
          )}
          {step === 4 && (
            <div className="space-y-3">
              {isCsca && <p className="text-sm text-muted">{t("np.csca")}</p>}
              {exam?.subjects.length ? (
                <ul className="flex flex-wrap gap-2">
                  {exam.subjects.map((s) => <li key={s} className="chip" data-active="true">{s}</li>)}
                </ul>
              ) : <p className="text-sm text-muted">{t("np.noSyllabus")}</p>}
              <p className="text-sm text-muted">{t("np.subjectsAuto")}</p>
              {dup && (
                <div className="flex flex-wrap items-center gap-3 rounded-[var(--radius-control)] border border-warn/50 bg-warn/10 p-3 text-sm">
                  <span className="flex-1">{t("np.exists")}</span>
                  <button type="button" className="btn-ghost btn-sm" onClick={() => openExisting(dup.id)}>{t("np.open")}</button>
                </div>
              )}
              {error && <p className="field-error">{t("np.error")}</p>}
            </div>
          )}
        </Stepper>
      )}
    </Modal>
  );
}
