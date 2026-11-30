"use client";

import { createContext, useCallback, useContext, useEffect, useRef, useState } from "react";
import { CheckCircle2, AlertTriangle, XCircle, Info, X } from "lucide-react";

type Tone = "ok" | "warn" | "danger" | "info";
type ToastItem = { id: number; message: string; tone: Tone; undo?: () => void; undoLabel?: string };
type ToastFn = (message: string, opts?: { tone?: Tone; undo?: () => void; undoLabel?: string; ms?: number }) => void;

const Ctx = createContext<ToastFn>(() => {});

/** `const toast = useToast(); toast("সেভ হয়েছে")` — top-right, 3 s, optional undo. */
export function useToast() {
  return useContext(Ctx);
}

const ICON = { ok: CheckCircle2, warn: AlertTriangle, danger: XCircle, info: Info };
const COLOR = { ok: "text-ok", warn: "text-warn", danger: "text-danger", info: "text-accent" };

export function ToastProvider({ children }: { children: React.ReactNode }) {
  const [items, setItems] = useState<ToastItem[]>([]);
  const seq = useRef(0);
  const timers = useRef(new Map<number, ReturnType<typeof setTimeout>>());

  const dismiss = useCallback((id: number) => {
    setItems((xs) => xs.filter((x) => x.id !== id));
    const tm = timers.current.get(id);
    if (tm) clearTimeout(tm);
    timers.current.delete(id);
  }, []);

  const toast = useCallback<ToastFn>((message, opts = {}) => {
    const id = ++seq.current;
    setItems((xs) => [...xs.slice(-2), { id, message, tone: opts.tone ?? "ok", undo: opts.undo, undoLabel: opts.undoLabel }]);
    timers.current.set(id, setTimeout(() => dismiss(id), opts.ms ?? (opts.undo ? 5000 : 3000)));
  }, [dismiss]);

  useEffect(() => {
    const map = timers.current;
    return () => map.forEach(clearTimeout);
  }, []);

  return (
    <Ctx.Provider value={toast}>
      {children}
      <div aria-live="polite" className="pointer-events-none fixed inset-x-3 top-3 z-[80] flex flex-col items-end gap-2 sm:left-auto sm:right-4 sm:top-4">
        {items.map((it) => {
          const Icon = ICON[it.tone];
          return (
            <div key={it.id} role="status"
              className="anim-pop pointer-events-auto flex w-full max-w-sm items-center gap-3 rounded-[var(--radius-card)] border border-border bg-surface px-4 py-3 shadow-[var(--shadow)]">
              <Icon size={18} className={`flex-none ${COLOR[it.tone]}`} />
              <span className="flex-1 text-sm">{it.message}</span>
              {it.undo && (
                <button type="button" className="text-sm font-semibold text-accent hover:underline"
                  onClick={() => { it.undo?.(); dismiss(it.id); }}>
                  {it.undoLabel ?? "Undo"}
                </button>
              )}
              <button type="button" aria-label="close" className="text-muted hover:text-text" onClick={() => dismiss(it.id)}>
                <X size={16} />
              </button>
            </div>
          );
        })}
      </div>
    </Ctx.Provider>
  );
}
