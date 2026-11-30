"use client";

import { Check } from "lucide-react";

/** Big pick-one card: icon + title + one line. Use inside a role="radiogroup". */
export default function ChoiceCard({
  icon, title, description, selected, onClick, disabled,
}: {
  icon?: React.ReactNode; title: React.ReactNode; description?: React.ReactNode;
  selected: boolean; onClick: () => void; disabled?: boolean;
}) {
  return (
    <button type="button" role="radio" aria-checked={selected} onClick={onClick} disabled={disabled}
      className={`relative flex min-h-[88px] w-full flex-col items-start gap-1 rounded-[var(--radius-card)] border p-4 text-left transition-colors disabled:opacity-50
        ${selected ? "border-accent bg-accent-soft" : "border-border bg-surface-2/40 hover:border-muted"}`}>
      {selected && (
        <span className="absolute right-3 top-3 flex h-5 w-5 items-center justify-center rounded-full bg-accent text-accent-text">
          <Check size={13} strokeWidth={3} />
        </span>
      )}
      {icon && <span className="text-accent">{icon}</span>}
      <span className="font-semibold">{title}</span>
      {description && <span className="t-small text-muted">{description}</span>}
    </button>
  );
}

export function ChoiceGrid({ children, cols = 3 }: { children: React.ReactNode; cols?: 2 | 3 }) {
  return (
    <div role="radiogroup" className={`grid gap-3 ${cols === 3 ? "sm:grid-cols-3" : "sm:grid-cols-2"}`}>{children}</div>
  );
}
