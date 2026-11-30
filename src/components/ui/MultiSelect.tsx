"use client";

import { useEffect, useMemo, useRef, useState } from "react";
import { Check, Plus, Search, X } from "lucide-react";

export type MSOption = { value: string; label: string; hint?: string };

/**
 * Dropdown with search where you tick several items; chosen ones show above
 * as chips you can remove with ✕ (e.g. chapters of a quiz).
 */
export default function MultiSelect({ options, value, onChange, addLabel, searchPlaceholder, emptyLabel }: {
  options: MSOption[]; value: string[]; onChange: (v: string[]) => void;
  addLabel: string; searchPlaceholder: string; emptyLabel?: string;
}) {
  const [open, setOpen] = useState(false);
  const [q, setQ] = useState("");
  const ref = useRef<HTMLDivElement>(null);
  const inputRef = useRef<HTMLInputElement>(null);

  useEffect(() => {
    if (!open) return;
    requestAnimationFrame(() => inputRef.current?.focus());
    const onDown = (e: MouseEvent) => { if (!ref.current?.contains(e.target as Node)) setOpen(false); };
    const onKey = (e: KeyboardEvent) => { if (e.key === "Escape") setOpen(false); };
    document.addEventListener("mousedown", onDown);
    document.addEventListener("keydown", onKey);
    return () => { document.removeEventListener("mousedown", onDown); document.removeEventListener("keydown", onKey); };
  }, [open]);

  const shown = useMemo(() => {
    const n = q.trim().toLowerCase();
    return n ? options.filter((o) => `${o.label} ${o.hint ?? ""}`.toLowerCase().includes(n)) : options;
  }, [q, options]);
  const toggle = (v: string) => onChange(value.includes(v) ? value.filter((x) => x !== v) : [...value, v]);
  const label = (v: string) => options.find((o) => o.value === v)?.label ?? v;

  return (
    <div ref={ref} className="relative">
      <div className="flex flex-wrap gap-2">
        {value.map((v) => (
          <span key={v} className="chip anim-pop" data-active="true">
            {label(v)}
            <button type="button" aria-label="remove" className="-mr-1 rounded-full p-0.5 text-muted hover:text-text" onClick={() => toggle(v)}><X size={14} /></button>
          </span>
        ))}
        <button type="button" className="chip border-dashed text-muted" aria-expanded={open} onClick={() => setOpen((o) => !o)}>
          <Plus size={14} />{addLabel}
        </button>
      </div>
      {open && (
        <div className="anim-pop absolute left-0 z-40 mt-2 w-full max-w-md overflow-hidden rounded-[var(--radius-card)] border border-border bg-surface shadow-[var(--shadow)]">
          <div className="flex items-center gap-2 border-b border-border px-3">
            <Search size={16} className="text-muted" />
            <input ref={inputRef} value={q} onChange={(e) => setQ(e.target.value)} placeholder={searchPlaceholder}
              className="h-11 flex-1 bg-transparent text-sm outline-none" />
          </div>
          <ul className="max-h-72 overflow-y-auto p-1.5" role="listbox" aria-multiselectable>
            {shown.length === 0 && <li className="px-3 py-4 text-center text-sm text-muted">{emptyLabel ?? "—"}</li>}
            {shown.map((o) => {
              const on = value.includes(o.value);
              return (
                <li key={o.value}>
                  <button type="button" role="option" aria-selected={on} onClick={() => toggle(o.value)}
                    className={`flex min-h-[42px] w-full items-center gap-3 rounded-lg px-2.5 text-left text-sm hover:bg-surface-2 ${on ? "font-medium" : ""}`}>
                    <span className={`flex h-5 w-5 flex-none items-center justify-center rounded-md border ${on ? "border-accent bg-accent text-accent-text" : "border-border"}`}>
                      {on && <Check size={13} strokeWidth={3} />}
                    </span>
                    <span className="flex-1">{o.label}</span>
                    {o.hint && <span className="text-xs text-muted">{o.hint}</span>}
                  </button>
                </li>
              );
            })}
          </ul>
        </div>
      )}
    </div>
  );
}
