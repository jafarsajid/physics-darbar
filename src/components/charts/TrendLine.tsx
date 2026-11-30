"use client";

import { useState } from "react";
import { num, type Lang } from "@/lib/i18n/dict";

/**
 * One-series line over time (0–100 %). 2px line, 8px markers, recessive grid,
 * crosshair + tooltip on hover/tap. Title names the series, so no legend box.
 */
export default function TrendLine({ points, height = 180, empty, lang }: {
  points: { label: string; value: number; sub?: string }[]; height?: number; empty: string; lang: Lang;
}) {
  const fmt = (v: number) => `${num(Math.round(v), lang)}%`;
  const [hover, setHover] = useState<number | null>(null);
  if (points.length === 0) return <p className="py-10 text-center text-sm text-muted">{empty}</p>;
  const W = 600, H = height, P = { l: 34, r: 12, t: 12, b: 24 };
  const iw = W - P.l - P.r, ih = H - P.t - P.b;
  const x = (i: number) => P.l + (points.length === 1 ? iw / 2 : (i / (points.length - 1)) * iw);
  const y = (v: number) => P.t + ih - (Math.max(0, Math.min(100, v)) / 100) * ih;
  const d = points.map((p, i) => `${i ? "L" : "M"}${x(i).toFixed(1)},${y(p.value).toFixed(1)}`).join(" ");
  const h = hover !== null ? points[hover] : null;

  return (
    <div className="relative">
      <svg viewBox={`0 0 ${W} ${H}`} className="w-full touch-none select-none" role="img"
        onMouseLeave={() => setHover(null)}
        onPointerMove={(e) => {
          const r = (e.currentTarget as SVGSVGElement).getBoundingClientRect();
          const px = ((e.clientX - r.left) / r.width) * W;
          let best = 0; points.forEach((_, i) => { if (Math.abs(x(i) - px) < Math.abs(x(best) - px)) best = i; });
          setHover(best);
        }}>
        {[0, 50, 100].map((g) => (
          <g key={g}>
            <line x1={P.l} x2={W - P.r} y1={y(g)} y2={y(g)} stroke="var(--border)" strokeWidth={1} strokeDasharray={g === 0 ? undefined : "3 4"} />
            <text x={P.l - 6} y={y(g) + 4} textAnchor="end" fontSize="11" fill="var(--muted)">{fmt(g)}</text>
          </g>
        ))}
        <path d={d} fill="none" stroke="var(--accent)" strokeWidth={2} strokeLinejoin="round" strokeLinecap="round" />
        {points.map((p, i) => (
          <circle key={i} cx={x(i)} cy={y(p.value)} r={hover === i ? 5.5 : 4} fill="var(--accent)" stroke="var(--surface)" strokeWidth={2} />
        ))}
        {points.length > 1 && [0, points.length - 1].map((i) => (
          <text key={i} x={x(i)} y={H - 6} textAnchor={i ? "end" : "start"} fontSize="11" fill="var(--muted)">{points[i].label}</text>
        ))}
        {h && <line x1={x(hover!)} x2={x(hover!)} y1={P.t} y2={P.t + ih} stroke="var(--muted)" strokeWidth={1} opacity={0.5} />}
      </svg>
      {h && (
        <div className="pointer-events-none absolute top-1 rounded-lg border border-border bg-surface px-2.5 py-1.5 text-xs shadow-[var(--shadow)]"
          style={{ left: `clamp(0px, calc(${(x(hover!) / W) * 100}% - 60px), calc(100% - 130px))` }}>
          <div className="font-semibold">{fmt(h.value)}</div>
          <div className="text-muted">{h.label}{h.sub ? ` · ${h.sub}` : ""}</div>
        </div>
      )}
    </div>
  );
}
