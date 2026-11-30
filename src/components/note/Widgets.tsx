"use client";

import { useState } from "react";
import { Check, ChevronDown, Eye, X } from "lucide-react";

const L = (lang: "bn" | "en", bn: string, en: string) => (lang === "bn" ? bn : en);

/** Hidden part (solution / answer) that opens on tap. */
export function Reveal({ label, lang, children }: { label?: string; lang: "bn" | "en"; children?: React.ReactNode }) {
  const [open, setOpen] = useState(false);
  return (
    <div>
      <button type="button" onClick={() => setOpen(!open)} aria-expanded={open}
        className="btn-quiet btn-sm -ml-2 !text-accent">
        {open ? <ChevronDown size={15} className="rotate-180" /> : <Eye size={15} />}{label ?? L(lang, "সমাধান দেখো", "Show solution")}
      </button>
      {open && <div className="anim-fade mt-2 space-y-3 rounded-[var(--radius-control)] bg-surface-2 p-3">{children}</div>}
    </div>
  );
}

/** One quick question inside the note: tap an option, see right/wrong and why. */
export function QuickCheck({ q, options, explain, lang, label }: {
  q: React.ReactNode; options: { node: React.ReactNode; ok: boolean }[]; explain: React.ReactNode; lang: "bn" | "en"; label: string;
}) {
  const [picked, setPicked] = useState<number | null>(null);
  const done = picked !== null;
  return (
    <div className="card space-y-3 border-accent/40 p-4">
      <div className="t-small font-semibold text-accent">{label}</div>
      <div className="space-y-2">{q}</div>
      <div className="grid gap-2 sm:grid-cols-2">
        {options.map((o, i) => {
          const state = !done ? "" : o.ok ? "border-ok bg-ok/10" : picked === i ? "border-danger bg-danger/10" : "opacity-60";
          return (
            <button key={i} type="button" disabled={done} onClick={() => setPicked(i)}
              className={`flex items-center gap-2 rounded-[var(--radius-control)] border border-border p-2.5 text-left text-sm ${!done ? "hover:bg-surface-2" : ""} ${state}`}>
              <span className="flex-1">{o.node}</span>
              {done && o.ok && <Check size={16} className="text-ok" />}
              {done && picked === i && !o.ok && <X size={16} className="text-danger" />}
            </button>
          );
        })}
      </div>
      {done && (
        <div className="anim-fade space-y-1 text-sm">
          <b className={options[picked!].ok ? "text-ok" : "text-danger"}>{options[picked!].ok ? L(lang, "ঠিক!", "Right!") : L(lang, "হয়নি", "Not quite")}</b>
          {explain && <div className="space-y-2 text-muted">{explain}</div>}
          <button type="button" className="btn-quiet btn-sm -ml-2" onClick={() => setPicked(null)}>{L(lang, "আবার", "Again")}</button>
        </div>
      )}
    </div>
  );
}

/** A board/admission-style CQ: stem + parts, each answer hidden until tapped. */
export function CqBlock({ title, stem, parts, lang }: {
  title: string; stem: React.ReactNode; parts: { label: string; node: React.ReactNode; answer: React.ReactNode }[]; lang: "bn" | "en";
}) {
  const [open, setOpen] = useState<Set<number>>(new Set());
  const withAns = parts.map((p, i) => (p.answer ? i : -1)).filter((i) => i >= 0);
  const all = withAns.length > 0 && withAns.every((i) => open.has(i));
  return (
    <div className="card space-y-3 p-4">
      <div className="flex items-center gap-2">
        <span className="t-small flex-1 font-semibold text-accent">{title}</span>
        {withAns.length > 0 && (
          <button type="button" className="btn-quiet btn-sm" onClick={() => setOpen(all ? new Set() : new Set(withAns))}>
            <Eye size={15} />{all ? L(lang, "উত্তর লুকাও", "Hide answers") : L(lang, "সব উত্তর", "All answers")}
          </button>
        )}
      </div>
      <div className="space-y-3 leading-relaxed">{stem}</div>
      <ol className="space-y-2">
        {parts.map((p, i) => (
          <li key={i} className="space-y-1.5">
            <div className="flex gap-2">
              <span className="font-semibold text-accent">{p.label}.</span>
              <div className="min-w-0 flex-1">{p.node}</div>
              {p.answer && (
                <button type="button" aria-label={L(lang, "উত্তর", "Answer")} title={L(lang, "উত্তর", "Answer")}
                  className={`icon-btn !h-8 !w-8 flex-none ${open.has(i) ? "!text-accent" : ""}`}
                  onClick={() => { const n = new Set(open); if (n.has(i)) n.delete(i); else n.add(i); setOpen(n); }}>
                  <Eye size={15} />
                </button>
              )}
            </div>
            {open.has(i) && <div className="anim-fade ml-6 space-y-2 rounded-[var(--radius-control)] bg-surface-2 p-3 text-sm">{p.answer}</div>}
          </li>
        ))}
      </ol>
    </div>
  );
}
