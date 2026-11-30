"use client";

import { withP } from "@/lib/program-cookie";
import { useEffect, useMemo, useRef, useState } from "react";
import { useRouter } from "next/navigation";
import { Search, CornerDownLeft } from "lucide-react";
import { ICONS, type IconName } from "./icons";

export type PaletteItem = { href: string; label: string; icon: IconName; group: string; keywords?: string };

/**
 * Ctrl+K / ⌘K: jump anywhere by typing. v1 covers pages and quick actions;
 * students, topics and quizzes join the list as those pages are rebuilt.
 */
export default function CommandPalette({ items, open, setOpen, placeholder, empty }: {
  items: PaletteItem[]; open: boolean; setOpen: (v: boolean) => void; placeholder: string; empty: string;
}) {
  const router = useRouter();
  const [q, setQ] = useState("");
  const [idx, setIdx] = useState(0);
  const inputRef = useRef<HTMLInputElement>(null);

  useEffect(() => {
    const onKey = (e: KeyboardEvent) => {
      if ((e.ctrlKey || e.metaKey) && e.key.toLowerCase() === "k") { e.preventDefault(); setOpen(!open); }
    };
    window.addEventListener("keydown", onKey);
    return () => window.removeEventListener("keydown", onKey);
  }, [open, setOpen]);

  useEffect(() => {
    if (open) { setQ(""); setIdx(0); requestAnimationFrame(() => inputRef.current?.focus()); }
  }, [open]);

  const results = useMemo(() => {
    const needle = q.trim().toLowerCase();
    if (!needle) return items;
    return items.filter((it) => `${it.label} ${it.keywords ?? ""} ${it.href}`.toLowerCase().includes(needle));
  }, [q, items]);

  if (!open) return null;

  const go = (it: PaletteItem | undefined) => { if (!it) return; setOpen(false); router.push(withP(it.href)); };
  const groups = [...new Set(results.map((r) => r.group))];

  return (
    <div className="fixed inset-0 z-[65] flex items-start justify-center px-3 pt-[12vh]">
      <div className="anim-fade absolute inset-0 bg-[var(--overlay)]" onClick={() => setOpen(false)} aria-hidden />
      <div role="dialog" aria-modal="true" className="anim-pop relative w-full max-w-lg overflow-hidden rounded-[var(--radius-card)] border border-border bg-surface shadow-[var(--shadow)]">
        <div className="flex items-center gap-3 border-b border-border px-4">
          <Search size={18} className="text-muted" />
          <input ref={inputRef} value={q} placeholder={placeholder}
            onChange={(e) => { setQ(e.target.value); setIdx(0); }}
            onKeyDown={(e) => {
              if (e.key === "ArrowDown") { e.preventDefault(); setIdx((i) => Math.min(i + 1, results.length - 1)); }
              if (e.key === "ArrowUp") { e.preventDefault(); setIdx((i) => Math.max(i - 1, 0)); }
              if (e.key === "Enter") { e.preventDefault(); go(results[idx]); }
              if (e.key === "Escape") setOpen(false);
            }}
            className="h-14 flex-1 bg-transparent text-[15px] outline-none" />
          <kbd className="rounded border border-border px-1.5 text-[11px] text-muted">Esc</kbd>
        </div>
        <div className="max-h-[50vh] overflow-y-auto p-1.5">
          {results.length === 0 && <p className="px-3 py-6 text-center text-sm text-muted">{empty}</p>}
          {groups.map((g) => (
            <div key={g}>
              <div className="px-2.5 pb-1 pt-2 text-xs font-medium text-muted">{g}</div>
              {results.filter((r) => r.group === g).map((it) => {
                const i = results.indexOf(it);
                const Icon = ICONS[it.icon];
                return (
                  <button key={it.href + it.label} type="button" onMouseEnter={() => setIdx(i)} onClick={() => go(it)}
                    className={`flex min-h-[44px] w-full items-center gap-3 rounded-lg px-2.5 text-left text-sm ${i === idx ? "bg-accent-soft" : ""}`}>
                    <Icon size={17} className="text-muted" />
                    <span className="flex-1">{it.label}</span>
                    {i === idx && <CornerDownLeft size={14} className="text-muted" />}
                  </button>
                );
              })}
            </div>
          ))}
        </div>
      </div>
    </div>
  );
}
