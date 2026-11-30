"use client";

import { useState, useTransition } from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import { GraduationCap, Landmark, Globe2, PartyPopper, Languages } from "lucide-react";
import Modal from "@/components/ui/Modal";
import Stepper from "@/components/ui/Stepper";
import ChoiceCard, { ChoiceGrid } from "@/components/ui/ChoiceCard";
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

/**
 * Program = exam + session + version (UX_SPEC §3.2, revised 30 Nov).
 * Subjects are NOT part of a program: they are picked per student.
 * Programs that already exist are marked "exists" where they're chosen and open on tap.
 */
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
  const last = isCsca ? 2 : 3;   // 0 type · 1 exam · 2 session · 3 version (not for CSCA)

  const find = (y: number | null, m: "bn" | "en" | null) =>
    existing.find((p) => p.exam_code === examCode && p.session_year === y && p.medium === m);

  const preview = [
    exam && (year ? `${exam.name}-${num(String(year).slice(-2), lang)}` : exam.name),
    effMedium && (effMedium === "bn" ? t("common.bangla") : t("common.english")),
  ].filter(Boolean).join(" · ");

  function reset() { setStep(0); setCat(null); setExamCode(null); setYear(null); setMedium(null); setDone(null); setError(false); }
  function close() { onClose(); setTimeout(reset, 250); }
  function openExisting(id: string) { setProgramCookie(id); close(); router.push(`${window.location.pathname}?p=${id}`); }

  const canNext = [!!cat, !!examCode, !!year, !!effMedium][step] ?? false;
  function next() {
    if (step < last) { setStep(step + 1); return; }
    const dup = find(year, effMedium);
    if (dup) { openExisting(dup.id); return; }
    setError(false);
    start(async () => {
      const r = await createProgramQuick({ exam_code: examCode!, session_year: year!, medium: effMedium! });
      if (!r.ok) { setError(true); return; }
      toast(t("np.created"));
      setDone(r.id);
      setProgramCookie(r.id);
      router.push(`${window.location.pathname}?p=${r.id}`);
    });
  }

  const questions = [t("np.q1"), t("np.q2"), t("np.q3"), t("np.q4")];
  const existsBadge = <span className="ml-1 rounded-full bg-surface-2 px-1.5 text-[11px] text-muted">{t("np.existsShort")}</span>;

  return (
    <Modal open={open} onClose={close} title={t("np.title")} closeLabel={t("shell.close")} wide>
      {done ? (
        <div className="flex flex-col items-center gap-3 py-8 text-center">
          <div className="flex h-14 w-14 items-center justify-center rounded-full bg-accent-soft text-accent"><PartyPopper size={26} /></div>
          <p className="t-section">{preview}</p>
          <Link href="/teacher/students" onClick={close} className="btn mt-2">{t("np.firstStudent")}</Link>
        </div>
      ) : (
        <Stepper total={last + 1} current={step} stepLabel={questions[step]} question=""
          preview={preview || "—"} onBack={() => setStep(step - 1)} onNext={next} backLabel={t("np.back")}
          nextLabel={step === last ? (find(year, effMedium) ? t("np.open") : t("np.create")) : t("np.next")}
          canNext={canNext} pending={pending}>
          {step === 0 && (
            <ChoiceGrid>
              {CATS.map((c) => (
                <ChoiceCard key={c.code} icon={<c.icon size={22} />} title={t(`cat.${c.code}` as Key)} description={t(c.desc)}
                  selected={cat === c.code} onClick={() => { setCat(c.code); setExamCode(null); setStep(1); }} />
              ))}
            </ChoiceGrid>
          )}
          {step === 1 && (
            <ChoiceGrid cols={2}>
              {exams.filter((e) => e.category === cat).map((e) => (
                <ChoiceCard key={e.code} title={e.name} selected={examCode === e.code}
                  onClick={() => { setExamCode(e.code); setYear(null); setMedium(null); setStep(2); }} />
              ))}
            </ChoiceGrid>
          )}
          {step === 2 && (
            <div className="flex flex-wrap gap-2" role="radiogroup">
              {years.map((y) => {
                const has = isCsca && find(y, "en");
                return (
                  <button key={y} type="button" role="radio" aria-checked={year === y} className="chip" data-active={year === y}
                    onClick={() => { setYear(y); if (!isCsca) setStep(3); }}>
                    {num(y, lang)}{has && existsBadge}
                  </button>
                );
              })}
            </div>
          )}
          {step === 3 && (
            <ChoiceGrid cols={2}>
              {(["bn", "en"] as const).map((m) => (
                <ChoiceCard key={m} icon={<Languages size={22} />} selected={medium === m} onClick={() => setMedium(m)}
                  title={<>{m === "bn" ? t("common.bangla") : t("common.english")}{find(year, m) && existsBadge}</>} />
              ))}
            </ChoiceGrid>
          )}
          {error && <p className="field-error mt-3">{t("np.error")}</p>}
        </Stepper>
      )}
    </Modal>
  );
}
