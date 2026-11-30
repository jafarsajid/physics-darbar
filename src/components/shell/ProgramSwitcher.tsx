"use client";

import { useState, useTransition } from "react";
import Link from "next/link";
import { usePathname, useRouter, useSearchParams } from "next/navigation";
import { Archive, Check, ChevronDown, Layers, Loader2, Plus } from "lucide-react";
import Menu, { MenuDivider, MenuLabel } from "@/components/ui/Menu";
import { setProgramCookie } from "@/lib/program-cookie";
import { num, translator, type Key, type Lang } from "@/lib/i18n/dict";
import NewProgramWizard, { type WizardExam, type ExistingProgram } from "./NewProgramWizard";

export type SwitcherProgram = { id: string; label: string; short: string; category: string; count: number };

export const CATEGORY_DOT: Record<string, string> = {
  academic: "var(--subj-physics)", admission: "var(--subj-math)", scholarship: "var(--subj-ict)",
};
const CATS = ["academic", "admission", "scholarship"] as const;

/**
 * "🟢 HSC-28 · বাংলা ▾" — the room the mentor is in. Picking one makes every
 * page (syllabus, questions, quizzes, reports) open inside that program.
 */
export default function ProgramSwitcher({ programs, activeId, lang, exams, existing, compact = false }: {
  programs: SwitcherProgram[]; activeId: string | null; lang: Lang;
  exams: WizardExam[]; existing: ExistingProgram[]; compact?: boolean;
}) {
  const t = translator(lang);
  const router = useRouter();
  const [pending, start] = useTransition();
  const [wizard, setWizard] = useState(false);
  const pathname = usePathname();
  const sp = useSearchParams();
  // This tab's program (?p=) wins; otherwise the remembered default.
  const urlP = sp.get("p");
  const currentId = urlP ? (urlP === "all" ? null : urlP) : activeId;
  const active = programs.find((p) => p.id === currentId) ?? null;

  const choose = (id: string | null, close: () => void) => {
    close();
    setProgramCookie(id); // new tabs open with this
    // Only this tab changes; other open tabs keep their own program.
    start(() => router.push(`${pathname}?p=${id ?? "all"}`));
  };

  const trigger = compact ? (
    <span className="flex h-11 min-w-0 items-center gap-2 rounded-[var(--radius-control)] px-2 text-left">
      {active ? <span className="subj-dot" style={{ background: CATEGORY_DOT[active.category] }} /> : <Layers size={16} className="text-muted" />}
      <span className="truncate font-semibold">{active ? active.short : t("ps.all")}</span>
      {pending ? <Loader2 size={15} className="spin text-muted" /> : <ChevronDown size={16} className="flex-none text-muted" />}
    </span>
  ) : (
    <span className="flex min-h-[48px] w-full items-center gap-2.5 rounded-[var(--radius-control)] border border-border bg-surface-2 px-3 text-left transition-colors hover:border-muted">
      {active ? <span className="subj-dot" style={{ background: CATEGORY_DOT[active.category] }} /> : <Layers size={16} className="text-muted" />}
      <span className="min-w-0 flex-1">
        <span className="block truncate text-sm font-semibold">{active ? active.label : t("ps.all")}</span>
        {active && <span className="block text-xs text-muted">{num(active.count, lang)} {t("ps.studentsN")}</span>}
      </span>
      {pending ? <Loader2 size={16} className="spin text-muted" /> : <ChevronDown size={16} className="flex-none text-muted" />}
    </span>
  );

  return (
    <>
      <Menu label={t("ps.choose")} align="left" className={compact ? "max-w-[60vw]" : ""} panelClassName={compact ? "w-72" : "w-full min-w-[15rem]"} trigger={trigger}>
        {(close) => (
          <div className="max-h-[70vh] overflow-y-auto">
            <Row selected={!active} onClick={() => choose(null, close)} icon={<Layers size={15} className="text-muted" />} label={t("ps.all")} />
            {programs.length === 0 && <p className="px-2.5 py-3 text-sm text-muted">{t("ps.empty")}</p>}
            {CATS.map((c) => {
              const list = programs.filter((p) => p.category === c);
              if (!list.length) return null;
              return (
                <div key={c}>
                  <MenuLabel>{t(`cat.${c}` as Key)}</MenuLabel>
                  {list.map((p) => (
                    <Row key={p.id} selected={p.id === currentId} onClick={() => choose(p.id, close)}
                      icon={<span className="subj-dot" style={{ background: CATEGORY_DOT[p.category] }} />}
                      label={p.label} count={num(p.count, lang)} />
                  ))}
                </div>
              );
            })}
            <MenuDivider />
            <button type="button" onClick={() => { close(); setWizard(true); }}
              className="flex min-h-[40px] w-full items-center gap-2.5 rounded-lg px-2.5 text-sm font-semibold text-accent hover:bg-surface-2">
              <Plus size={16} />{t("ps.new")}
            </button>
            <Link href="/teacher/students?archived=1" onClick={close}
              className="flex min-h-[40px] w-full items-center gap-2.5 rounded-lg px-2.5 text-sm text-muted hover:bg-surface-2">
              <Archive size={16} />{t("ps.archive")}
            </Link>
          </div>
        )}
      </Menu>
      <NewProgramWizard open={wizard} onClose={() => setWizard(false)} lang={lang} exams={exams} existing={existing} />
    </>
  );
}

function Row({ selected, onClick, icon, label, count }: {
  selected: boolean; onClick: () => void; icon: React.ReactNode; label: string; count?: string;
}) {
  return (
    <button type="button" role="menuitemradio" aria-checked={selected} onClick={onClick}
      className={`flex min-h-[40px] w-full items-center gap-2.5 rounded-lg px-2.5 text-left text-sm hover:bg-surface-2 ${selected ? "font-semibold" : ""}`}>
      <span className="flex w-4 justify-center">{icon}</span>
      <span className="flex-1 truncate">{label}</span>
      {count !== undefined && <span className="text-xs text-muted">{count}</span>}
      {selected && <Check size={15} className="text-accent" />}
    </button>
  );
}
