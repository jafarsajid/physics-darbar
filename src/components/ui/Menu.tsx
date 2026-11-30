"use client";

import { useEffect, useRef, useState } from "react";

/**
 * Small dropdown (⋯ menus, profile menu). Closes on outside click, Esc, or
 * after an item is chosen. `align` decides which edge it sticks to.
 */
export default function Menu({
  trigger, children, align = "right", label, className = "", panelClassName = "w-60",
}: {
  trigger: React.ReactNode; children: React.ReactNode | ((close: () => void) => React.ReactNode);
  align?: "left" | "right"; label: string; className?: string; panelClassName?: string;
}) {
  const [open, setOpen] = useState(false);
  const ref = useRef<HTMLDivElement>(null);

  useEffect(() => {
    if (!open) return;
    const onDown = (e: MouseEvent) => { if (!ref.current?.contains(e.target as Node)) setOpen(false); };
    const onKey = (e: KeyboardEvent) => { if (e.key === "Escape") setOpen(false); };
    document.addEventListener("mousedown", onDown);
    document.addEventListener("keydown", onKey);
    return () => { document.removeEventListener("mousedown", onDown); document.removeEventListener("keydown", onKey); };
  }, [open]);

  const close = () => setOpen(false);
  return (
    <div ref={ref} className={`relative ${className}`}>
      <button type="button" aria-label={label} aria-haspopup="menu" aria-expanded={open}
        onClick={() => setOpen((o) => !o)} className="w-full">
        {trigger}
      </button>
      {open && (
        <div role="menu"
          className={`anim-pop absolute z-50 mt-2 overflow-hidden rounded-[var(--radius-card)] border border-border bg-surface p-1.5 shadow-[var(--shadow)] ${align === "right" ? "right-0" : "left-0"} ${panelClassName}`}>
          {typeof children === "function" ? children(close) : children}
        </div>
      )}
    </div>
  );
}

export function MenuItem({ icon, children, onClick, href, danger, as = "button" }: {
  icon?: React.ReactNode; children: React.ReactNode; onClick?: () => void; href?: string; danger?: boolean;
  as?: "button" | "a" | "submit";
}) {
  const cls = `flex min-h-[40px] w-full items-center gap-2.5 rounded-lg px-2.5 text-left text-sm hover:bg-surface-2 ${danger ? "text-danger" : ""}`;
  const inner = <>{icon && <span className="text-muted">{icon}</span>}<span className="flex-1">{children}</span></>;
  if (as === "a" && href) return <a role="menuitem" href={href} className={cls}>{inner}</a>;
  return <button role="menuitem" type={as === "submit" ? "submit" : "button"} onClick={onClick} className={cls}>{inner}</button>;
}

export function MenuDivider() {
  return <div className="my-1 h-px bg-border" />;
}

export function MenuLabel({ children }: { children: React.ReactNode }) {
  return <div className="px-2.5 pb-1 pt-2 text-xs font-medium uppercase tracking-wide text-muted">{children}</div>;
}
