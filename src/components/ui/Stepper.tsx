"use client";

import { Loader2 } from "lucide-react";

/**
 * Step-by-step wizard frame: dots on top, ONE question per step, live preview
 * and "next" at the bottom (UX_SPEC §1.4).
 */
export function StepDots({ total, current }: { total: number; current: number }) {
  return (
    <div className="flex items-center gap-1" aria-hidden>
      {Array.from({ length: total }, (_, i) => (
        <span key={i} className="flex items-center gap-1">
          <span className={`h-2.5 w-2.5 rounded-full border transition-colors ${i <= current ? "border-accent bg-accent" : "border-border"}`} />
          {i < total - 1 && <span className={`h-px w-5 sm:w-8 ${i < current ? "bg-accent" : "bg-border"}`} />}
        </span>
      ))}
    </div>
  );
}

export default function Stepper({
  total, current, stepLabel, question, children, preview, previewLabel,
  onBack, onNext, backLabel, nextLabel, canNext = true, pending = false,
}: {
  total: number; current: number; stepLabel: string; question: React.ReactNode; children: React.ReactNode;
  preview?: React.ReactNode; previewLabel?: string;
  onBack?: () => void; onNext: () => void; backLabel: string; nextLabel: string;
  canNext?: boolean; pending?: boolean;
}) {
  return (
    <div className="flex flex-col gap-4">
      <div className="flex flex-wrap items-center justify-between gap-2">
        {question
          ? <p className="t-small text-muted">{stepLabel} · <span className="text-text">{question}</span></p>
          : <p className="t-section">{stepLabel}</p>}
        <StepDots total={total} current={current} />
      </div>
      <div key={current} className="anim-fade min-h-[160px]">{children}</div>
      <div className="flex flex-col gap-3 border-t border-border pt-3 sm:flex-row sm:items-center">
        <div className="min-w-0 flex-1 text-sm">
          {previewLabel && <span className="text-muted">{previewLabel}: </span>}
          <span className="font-medium">{preview ?? "—"}</span>
        </div>
        <div className="flex gap-2">
          {onBack && current > 0 && (
            <button type="button" className="btn-quiet" onClick={onBack} disabled={pending}>{backLabel}</button>
          )}
          <button type="button" className="btn flex-1 sm:flex-none" onClick={onNext} disabled={!canNext || pending}>
            {pending && <Loader2 size={16} className="spin" />}{nextLabel}
          </button>
        </div>
      </div>
    </div>
  );
}
