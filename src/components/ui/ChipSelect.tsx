"use client";

import { Check } from "lucide-react";

type Opt<V extends string> = { value: V; label: React.ReactNode; dot?: string; disabled?: boolean };

/** Small choices (year, subject, standard). Single or multiple. */
export default function ChipSelect<V extends string>({
  options, value, onChange, multiple = false, ariaLabel,
}: {
  options: Opt<V>[]; ariaLabel?: string; multiple?: boolean;
  value: V | V[] | null; onChange: (v: V | V[]) => void;
}) {
  const selected = (v: V) => (Array.isArray(value) ? value.includes(v) : value === v);
  const toggle = (v: V) => {
    if (!multiple) return onChange(v);
    const cur = Array.isArray(value) ? value : [];
    onChange(cur.includes(v) ? cur.filter((x) => x !== v) : [...cur, v]);
  };
  return (
    <div className="flex flex-wrap gap-2" role="group" aria-label={ariaLabel}>
      {options.map((o) => (
        <button key={o.value} type="button" className="chip" aria-pressed={selected(o.value)} disabled={o.disabled}
          onClick={() => toggle(o.value)}>
          {multiple && selected(o.value) && <Check size={14} className="text-accent" />}
          {o.dot && <span className="subj-dot" style={{ background: o.dot }} />}
          {o.label}
        </button>
      ))}
    </div>
  );
}
