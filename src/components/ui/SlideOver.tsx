"use client";

import { X } from "lucide-react";
import { useDismiss } from "./useDismiss";

/**
 * Panel from the right on desktop, bottom sheet on phones.
 * Forms live in here — never always-open on the page (UX_SPEC §1.3).
 */
export default function SlideOver({
  open, onClose, title, description, footer, children, size = "md", closeLabel = "Close",
}: {
  open: boolean; onClose: () => void; title: React.ReactNode; description?: React.ReactNode;
  footer?: React.ReactNode; children: React.ReactNode; size?: "md" | "lg" | "xl"; closeLabel?: string;
}) {
  const ref = useDismiss(open, onClose);
  if (!open) return null;
  const width = { md: "md:max-w-md", lg: "md:max-w-2xl", xl: "md:max-w-5xl" }[size];
  return (
    <div className="fixed inset-0 z-[60]">
      <div className="anim-fade absolute inset-0 bg-[var(--overlay)]" onClick={onClose} aria-hidden />
      <div ref={ref} role="dialog" aria-modal="true" tabIndex={-1}
        className={`anim-up md:anim-right absolute inset-x-0 bottom-0 flex max-h-[92dvh] flex-col rounded-t-[18px] border border-border bg-surface shadow-[var(--shadow)] outline-none
          md:inset-y-0 md:left-auto md:right-0 md:max-h-none md:w-full md:rounded-none md:border-y-0 md:border-r-0 ${width}`}>
        <div className="mx-auto mt-2 h-1 w-10 rounded-full bg-border md:hidden" aria-hidden />
        <header className="flex items-start gap-3 border-b border-border px-5 py-4">
          <div className="min-w-0 flex-1">
            <h2 className="t-section">{title}</h2>
            {description && <p className="t-small mt-0.5 text-muted">{description}</p>}
          </div>
          <button type="button" className="icon-btn -mr-2 -mt-1" onClick={onClose} aria-label={closeLabel} title={closeLabel} data-skip-focus>
            <X size={20} />
          </button>
        </header>
        <div className="flex-1 overflow-y-auto px-5 py-4">{children}</div>
        {footer && <footer className="safe-bottom flex flex-wrap justify-end gap-2 border-t border-border px-5 py-3">{footer}</footer>}
      </div>
    </div>
  );
}
