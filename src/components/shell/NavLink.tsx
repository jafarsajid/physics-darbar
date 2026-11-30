"use client";

import Link, { useLinkStatus } from "next/link";
import { Loader2 } from "lucide-react";
import { ICONS, type IconName } from "./icons";

/** Shows a spinner on the link itself the moment it's clicked, until the next page is ready. */
function Pending({ fallback }: { fallback: React.ReactNode }) {
  const { pending } = useLinkStatus();
  return pending ? <Loader2 size={18} className="spin text-accent" /> : <>{fallback}</>;
}

function PendingBar() {
  const { pending } = useLinkStatus();
  return pending ? <span className="nav-progress" aria-hidden /> : null;
}

export function SideLink({ href, label, icon, active, soon, soonLabel, onNavigate, count = 0 }: {
  href: string; label: string; icon: IconName; active: boolean; soon?: boolean; soonLabel: string; onNavigate?: () => void; count?: number;
}) {
  const Icon = ICONS[icon];
  return (
    <Link href={href} onClick={onNavigate} aria-current={active ? "page" : undefined}
      className={`group flex min-h-[42px] items-center gap-3 rounded-[var(--radius-control)] px-3 text-[15px] transition-colors
        ${active ? "bg-accent-soft font-semibold text-text" : "text-muted hover:bg-surface-2 hover:text-text"}`}>
      <span className={active ? "text-accent" : ""}><Pending fallback={<Icon size={18} />} /></span>
      <span className="flex-1 truncate">{label}</span>
      {count > 0 && <span className="num rounded-full bg-accent px-1.5 text-[11px] font-semibold leading-5 text-accent-text">{count > 99 ? "99+" : count}</span>}
      {soon && <span className="rounded-full border border-border px-1.5 text-[11px] leading-5 text-muted">{soonLabel}</span>}
      <PendingBar />
    </Link>
  );
}

export function TabLink({ href, label, icon, active }: { href: string; label: string; icon: IconName; active: boolean }) {
  const Icon = ICONS[icon];
  return (
    <Link href={href} aria-current={active ? "page" : undefined}
      className={`flex min-h-[56px] flex-1 flex-col items-center justify-center gap-0.5 text-[11px] ${active ? "font-semibold text-accent" : "text-muted"}`}>
      <Pending fallback={<Icon size={21} strokeWidth={active ? 2.4 : 2} />} />
      <span className="max-w-full truncate px-1">{label}</span>
      <PendingBar />
    </Link>
  );
}
