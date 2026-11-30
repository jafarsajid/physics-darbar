"use client";

import { X } from "lucide-react";
import { useDismiss } from "./useDismiss";

/** Floating box in the middle (bottom sheet on phones). Used for wizards like "new program". */
export default function Modal({
  open, onClose, title, children, footer, closeLabel = "Close", wide = false,
}: {
  open: boolean; onClose: () => void; title?: React.ReactNode; children: React.ReactNode;
  footer?: React.ReactNode; closeLabel?: string; wide?: boolean;
}) {
  const ref = useDismiss(open, onClose);
  if (!open) return null;
  return (
    <div className="fixed inset-0 z-[60] flex items-end justify-center sm:items-center sm:p-6">
      <div className="anim-fade absolute inset-0 bg-[var(--overlay)]" onClick={onClose} aria-hidden />
      <div ref={ref} role="dialog" aria-modal="true" tabIndex={-1}
        className={`anim-up sm:anim-pop relative flex max-h-[92dvh] w-full flex-col rounded-t-[18px] border border-border bg-surface shadow-[var(--shadow)] outline-none sm:rounded-[var(--radius-card)] ${wide ? "sm:max-w-3xl" : "sm:max-w-xl"}`}>
        {title !== undefined && (
          <header className="flex items-center gap-3 px-5 pb-2 pt-4">
            <h2 className="t-section min-w-0 flex-1">{title}</h2>
            <button type="button" className="icon-btn -mr-2" onClick={onClose} aria-label={closeLabel} title={closeLabel} data-skip-focus>
              <X size={20} />
            </button>
          </header>
        )}
        <div className="flex-1 overflow-y-auto px-5 py-3">{children}</div>
        {footer && <footer className="safe-bottom border-t border-border px-5 py-3">{footer}</footer>}
      </div>
    </div>
  );
}
