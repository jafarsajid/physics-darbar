import { num, type Lang } from "@/lib/i18n/dict";

// Horizontal accuracy bars (thin, rounded data-end, value as text, colour never the only signal).
export default function AccBars({ items, fmtPct, minN, fewLabel, lang }: {
  items: { id: string; label: string; c: number; n: number }[]; fmtPct: (v: number) => string; minN: number; fewLabel: string; lang: Lang;
}) {
  return (
    <ul className="space-y-3">
      {items.map((it) => {
        const a = it.n ? it.c / it.n : 0;
        const tone = a < 0.5 ? "var(--danger)" : a < 0.7 ? "var(--warn)" : "var(--ok)";
        return (
          <li key={it.id} title={`${it.c}/${it.n}`}>
            <div className="mb-1 flex items-baseline gap-2 text-sm">
              <span className="min-w-0 flex-1 truncate">{it.label}</span>
              <span className="num font-semibold">{fmtPct(a * 100)}</span>
              <span className="t-small w-16 text-right text-muted">{num(it.c, lang)}/{num(it.n, lang)}{it.n < minN ? ` · ${fewLabel}` : ""}</span>
            </div>
            <div className="h-2 overflow-hidden rounded-full bg-surface-2">
              <div className="h-full rounded-full" style={{ width: `${Math.max(2, a * 100)}%`, background: tone, opacity: it.n < minN ? 0.55 : 1 }} />
            </div>
          </li>
        );
      })}
    </ul>
  );
}
