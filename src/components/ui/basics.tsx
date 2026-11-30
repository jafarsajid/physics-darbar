// Server-safe building blocks (no hooks): page header, empty state, skeletons, progress.
import Link from "next/link";

export function PageHeader({ title, description, action, children }: {
  title: React.ReactNode; description?: React.ReactNode; action?: React.ReactNode; children?: React.ReactNode;
}) {
  return (
    <header className="mb-5 flex flex-col gap-3 sm:flex-row sm:items-start">
      <div className="min-w-0 flex-1">
        <h1 className="t-page">{title}</h1>
        {description && <p className="mt-0.5 text-sm text-muted">{description}</p>}
        {children}
      </div>
      {action && <div className="flex flex-none gap-2">{action}</div>}
    </header>
  );
}

export function EmptyState({ icon, title, body, action }: {
  icon?: React.ReactNode; title: React.ReactNode; body?: React.ReactNode;
  action?: { href: string; label: React.ReactNode } | React.ReactNode;
}) {
  const isLink = !!action && typeof action === "object" && "href" in (action as object);
  const a = action as { href: string; label: React.ReactNode };
  return (
    <div className="card flex flex-col items-center gap-3 px-6 py-12 text-center">
      {icon && <div className="flex h-14 w-14 items-center justify-center rounded-full bg-accent-soft text-accent">{icon}</div>}
      <p className="t-section">{title}</p>
      {body && <p className="max-w-sm text-sm text-muted">{body}</p>}
      {action && (isLink ? <Link href={a.href} className="btn mt-1">{a.label}</Link> : <div className="mt-1 flex flex-wrap justify-center gap-2">{action as React.ReactNode}</div>)}
    </div>
  );
}

export function Skeleton({ className = "" }: { className?: string }) {
  return <div className={`skeleton ${className}`} aria-hidden />;
}

/** Generic page placeholder shown the instant a link is clicked (loading.tsx). */
export function PageSkeleton({ variant = "list" }: { variant?: "list" | "cards" }) {
  return (
    <div role="status" aria-busy="true" className="space-y-5">
      <div className="flex items-center gap-3">
        <div className="flex-1 space-y-2">
          <Skeleton className="h-7 w-48" />
          <Skeleton className="h-4 w-72 max-w-full" />
        </div>
        <Skeleton className="hidden h-11 w-32 sm:block" />
      </div>
      <div className="flex gap-2">
        {["w-16", "w-24", "w-20"].map((w) => <Skeleton key={w} className={`h-9 rounded-full ${w}`} />)}
      </div>
      {variant === "cards" ? (
        <div className="grid gap-3 sm:grid-cols-2 lg:grid-cols-3">
          {Array.from({ length: 6 }, (_, i) => <Skeleton key={i} className="h-28 rounded-[var(--radius-card)]" />)}
        </div>
      ) : (
        <div className="card divide-y divide-border">
          {Array.from({ length: 6 }, (_, i) => (
            <div key={i} className="flex items-center gap-3 p-4">
              <Skeleton className="h-9 w-9 rounded-full" />
              <div className="flex-1 space-y-2">
                <Skeleton className="h-4 w-1/3" />
                <Skeleton className="h-3 w-1/2" />
              </div>
              <Skeleton className="hidden h-3 w-20 sm:block" />
            </div>
          ))}
        </div>
      )}
    </div>
  );
}

export function ProgressBar({ value, tone = "accent", className = "" }: {
  value: number; tone?: "accent" | "ok" | "warn" | "danger"; className?: string;
}) {
  const v = Math.max(0, Math.min(100, value));
  return (
    <div className={`h-2 w-full overflow-hidden rounded-full bg-surface-2 ${className}`} role="progressbar" aria-valuenow={Math.round(v)} aria-valuemin={0} aria-valuemax={100}>
      <div className="h-full rounded-full transition-[width] duration-500" style={{ width: `${v}%`, background: `var(--${tone})` }} />
    </div>
  );
}

export function ProgressRing({ value, size = 64, stroke = 6, label }: {
  value: number; size?: number; stroke?: number; label?: React.ReactNode;
}) {
  const v = Math.max(0, Math.min(100, value));
  const r = (size - stroke) / 2;
  const c = 2 * Math.PI * r;
  return (
    <div className="relative inline-flex items-center justify-center" style={{ width: size, height: size }}>
      <svg width={size} height={size} className="-rotate-90" aria-hidden>
        <circle cx={size / 2} cy={size / 2} r={r} fill="none" stroke="var(--surface-2)" strokeWidth={stroke} />
        <circle cx={size / 2} cy={size / 2} r={r} fill="none" stroke="var(--accent)" strokeWidth={stroke}
          strokeDasharray={c} strokeDashoffset={c * (1 - v / 100)} strokeLinecap="round" className="transition-[stroke-dashoffset] duration-500" />
      </svg>
      <span className="absolute text-sm font-semibold">{label ?? `${Math.round(v)}%`}</span>
    </div>
  );
}

/** Icon + short value for metadata rows ("⏱ ৩০ মি", "👁 ৭/১২"). The label is for screen readers and hover. */
export function Meta({ icon: Icon, label, children, tone = "muted", className = "" }: {
  icon: React.ComponentType<{ size?: number; className?: string }>; label?: string; children: React.ReactNode;
  tone?: "muted" | "warn" | "danger" | "ok" | "accent"; className?: string;
}) {
  const color = { muted: "text-muted", warn: "text-warn", danger: "text-danger", ok: "text-ok", accent: "text-accent" }[tone];
  return (
    <span className={`inline-flex items-center gap-1 whitespace-nowrap ${color} ${className}`} title={label} aria-label={label}>
      <Icon size={14} className="flex-none" /><span>{children}</span>
    </span>
  );
}
