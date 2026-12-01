import { num, type Lang } from "@/lib/i18n/dict";

export type Slice = { id: string; label: string; value: number; color: string; sub?: string };

/**
 * Small donut + legend. Thin ring, a surface-coloured gap between slices,
 * every slice named with its count in the legend (colour is never the only signal).
 */
export default function Donut({ slices, center, centerSub, lang, empty }: {
  slices: Slice[]; center?: React.ReactNode; centerSub?: string; lang: Lang; empty: string;
}) {
  const total = slices.reduce((s, x) => s + x.value, 0);
  if (!total) return <p className="text-sm text-muted">{empty}</p>;
  const R = 42, C = 2 * Math.PI * R;
  const gap = slices.filter((s) => s.value > 0).length > 1 ? 2.5 : 0;
  let off = 0;
  return (
    <div className="flex flex-wrap items-center gap-5">
      <svg viewBox="0 0 100 100" className="h-32 w-32 flex-none -rotate-90" role="img" aria-label={slices.map((s) => `${s.label} ${s.value}`).join(", ")}>
        <circle cx="50" cy="50" r={R} fill="none" stroke="var(--surface-2)" strokeWidth="11" />
        {slices.map((s) => {
          if (!s.value) return null;
          const len = (s.value / total) * C;
          const el = (
            <circle key={s.id} cx="50" cy="50" r={R} fill="none" stroke={s.color} strokeWidth="11"
              strokeDasharray={`${Math.max(0.5, len - gap)} ${C}`} strokeDashoffset={-off}>
              <title>{`${s.label}: ${s.value} (${Math.round((s.value / total) * 100)}%)`}</title>
            </circle>
          );
          off += len;
          return el;
        })}
        <g className="rotate-90" style={{ transformOrigin: "50px 50px" }}>
          <text x="50" y={centerSub ? 49 : 54} textAnchor="middle" className="num fill-[var(--text)] text-[17px] font-semibold">{center ?? num(total, lang)}</text>
          {centerSub && <text x="50" y="63" textAnchor="middle" className="fill-[var(--muted)] text-[8px]">{centerSub}</text>}
        </g>
      </svg>
      <ul className="min-w-0 flex-1 space-y-1.5 text-sm">
        {slices.map((s) => (
          <li key={s.id} className="flex items-start gap-2">
            <span className="mt-1.5 h-2.5 w-2.5 flex-none rounded-full" style={{ background: s.color }} />
            <span className="min-w-0 flex-1 leading-tight">{s.label}{s.sub && <span className="t-small block text-muted">{s.sub}</span>}</span>
            <span className="num font-semibold">{num(s.value, lang)}</span>
            <span className="t-small w-10 text-right text-muted">{num(Math.round((s.value / total) * 100), lang)}%</span>
          </li>
        ))}
      </ul>
    </div>
  );
}
