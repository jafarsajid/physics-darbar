"use client";

import { useEffect, useRef } from "react";

/**
 * Shared behaviour for panels and dialogs: Esc closes, page behind doesn't
 * scroll, focus moves into the panel and comes back to the opener on close.
 */
export function useDismiss(open: boolean, onClose: () => void) {
  const ref = useRef<HTMLDivElement>(null);
  const closeRef = useRef(onClose);
  useEffect(() => { closeRef.current = onClose; });

  useEffect(() => {
    if (!open) return;
    const opener = document.activeElement as HTMLElement | null;
    const onKey = (e: KeyboardEvent) => {
      if (e.key === "Escape") { e.stopPropagation(); closeRef.current(); }
    };
    document.addEventListener("keydown", onKey);
    const prev = document.body.style.overflow;
    document.body.style.overflow = "hidden";
    const id = requestAnimationFrame(() => {
      const el = ref.current?.querySelector<HTMLElement>("[data-autofocus], input, select, textarea, button:not([data-skip-focus])");
      (el ?? ref.current)?.focus();
    });
    return () => {
      cancelAnimationFrame(id);
      document.removeEventListener("keydown", onKey);
      document.body.style.overflow = prev;
      opener?.focus?.();
    };
  }, [open]);

  return ref;
}
