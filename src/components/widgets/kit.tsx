"use client";

import { useEffect, useRef, useState } from "react";
import { Pause, Play, RotateCcw } from "lucide-react";

/** Shared pieces for the interactive figures (widgets) used in notes and question solutions. */
export type WProps = { p: Record<string, unknown>; lang: "bn" | "en"; still?: boolean };

export const num = (v: unknown, d: number) => {
  const n = typeof v === "number" ? v : typeof v === "string" && v.trim() !== "" ? Number(v) : NaN;
  return Number.isFinite(n) ? n : d;
};
export const str = (v: unknown, d: string) => (typeof v === "string" && v ? v : d);
export const L = (lang: "bn" | "en", bn: string, en: string) => (lang === "bn" ? bn : en);
export const fmt = (x: number, d = 2) => {
  if (!Number.isFinite(x)) return "–";
  const r = Math.round(x * 10 ** d) / 10 ** d;
  return (Object.is(r, -0) ? 0 : r).toString().replace("-", "−");
};
export const rad = (deg: number) => (deg * Math.PI) / 180;

/** A running clock in seconds; `playing` starts/stops it, reset() goes back to 0. */
export function useClock(initial = false, maxT = Infinity) {
  const [t, setT] = useState(0);
  const [playing, setPlaying] = useState(initial);
  const raf = useRef<number | null>(null);
  useEffect(() => {
    if (!playing) return;
    let last = performance.now();
    const tick = (now: number) => {
      const dt = Math.min(0.05, (now - last) / 1000);
      last = now;
      setT((x) => {
        const n = x + dt;
        if (n >= maxT) { setPlaying(false); return maxT; }
        return n;
      });
      raf.current = requestAnimationFrame(tick);
    };
    raf.current = requestAnimationFrame(tick);
    return () => { if (raf.current) cancelAnimationFrame(raf.current); };
  }, [playing, maxT]);
  return { t, playing, setPlaying, reset: () => { setT(0); }, setT };
}

export function PlayBar({ clock, lang, extra }: { clock: ReturnType<typeof useClock>; lang: "bn" | "en"; extra?: React.ReactNode }) {
  return (
    <div className="flex flex-wrap items-center gap-2">
      <button type="button" className="btn btn-sm" onClick={() => clock.setPlaying(!clock.playing)}>
        {clock.playing ? <Pause size={15} /> : <Play size={15} />}{clock.playing ? L(lang, "থামাও", "Pause") : L(lang, "চালাও", "Play")}
      </button>
      <button type="button" className="icon-btn !h-8 !w-8" aria-label="reset" onClick={() => { clock.setPlaying(false); clock.reset(); }}><RotateCcw size={15} /></button>
      <span className="num text-xs text-muted">t = {fmt(clock.t, 1)} s</span>
      {extra}
    </div>
  );
}

export function Slider({ label, value, min, max, step = 1, unit = "", onChange }: {
  label: React.ReactNode; value: number; min: number; max: number; step?: number; unit?: string; onChange: (v: number) => void;
}) {
  return (
    <label className="block text-xs">
      <span className="text-muted">{label}</span> = <b className="num text-text">{fmt(value, 2)}{unit}</b>
      <input type="range" min={min} max={max} step={step} value={value} onChange={(e) => onChange(+e.target.value)} className="w-full accent-[var(--accent)]" />
    </label>
  );
}

export function Readouts({ items }: { items: [React.ReactNode, React.ReactNode][] }) {
  return (
    <div className="flex flex-wrap gap-1.5">
      {items.map(([k, v], i) => (
        <span key={i} className="rounded-md bg-surface-2 px-2 py-1 text-xs"><span className="text-muted">{k}</span> <b className="num">{v}</b></span>
      ))}
    </div>
  );
}

/** Linear map helpers for an SVG plot area. */
export function scale(x0: number, x1: number, y0: number, y1: number, W: number, H: number, pad = 28) {
  const sx = (x: number) => pad + ((x - x0) / (x1 - x0 || 1)) * (W - 2 * pad);
  const sy = (y: number) => H - pad - ((y - y0) / (y1 - y0 || 1)) * (H - 2 * pad);
  return { sx, sy, pad, W, H };
}

export function Axes({ s, xLabel, yLabel, x0, y0 }: { s: ReturnType<typeof scale>; xLabel?: string; yLabel?: string; x0: number; y0: number }) {
  const zy = Math.min(Math.max(s.sy(0), s.pad / 2), s.H - s.pad);
  const zx = Math.min(Math.max(s.sx(0), s.pad), s.W - s.pad);
  return (
    <g fontSize="10" fill="var(--muted)">
      <line x1={s.pad} y1={zy} x2={s.W - s.pad / 2} y2={zy} stroke="var(--muted)" strokeWidth="1" />
      <line x1={zx} y1={s.pad / 2} x2={zx} y2={s.H - s.pad} stroke="var(--muted)" strokeWidth="1" />
      {xLabel && <text x={s.W - s.pad / 2} y={zy - 4} textAnchor="end">{xLabel}</text>}
      {yLabel && <text x={zx + 4} y={s.pad / 2 + 8}>{yLabel}</text>}
      <text x={s.sx(x0) - 2} y={s.sy(y0) + 12} textAnchor="end" opacity="0.7">0</text>
    </g>
  );
}

export function Arrow({ x1, y1, x2, y2, color = "var(--accent)", label, width = 2.5, dashed = false }: {
  x1: number; y1: number; x2: number; y2: number; color?: string; label?: string; width?: number; dashed?: boolean;
}) {
  const dx = x2 - x1, dy = y2 - y1, len = Math.hypot(dx, dy);
  if (len < 0.5) return null;
  const ux = dx / len, uy = dy / len, h = Math.min(9, len * 0.45);
  const bx = x2 - ux * h, by = y2 - uy * h;
  return (
    <g>
      <line x1={x1} y1={y1} x2={bx} y2={by} stroke={color} strokeWidth={width} strokeDasharray={dashed ? "4 3" : undefined} />
      <polygon points={`${x2},${y2} ${bx - uy * h * 0.5},${by + ux * h * 0.5} ${bx + uy * h * 0.5},${by - ux * h * 0.5}`} fill={color} />
      {label && <text x={x2 + ux * 6 + (Math.abs(uy) > 0.7 ? 6 : 0)} y={y2 + uy * 6 + (Math.abs(ux) > 0.7 ? -6 : 4)} fontSize="11" fill={color} fontWeight="600">{label}</text>}
    </g>
  );
}

export function Svg({ W, H, children }: { W: number; H: number; children: React.ReactNode }) {
  return <svg viewBox={`0 0 ${W} ${H}`} className="w-full rounded-lg bg-surface-2" style={{ maxHeight: 340 }}>{children}</svg>;
}

/** Energy bars (KE / PE / lost) beside a scene. */
export function EnergyBars({ ke, pe, lost = 0, total, lang }: { ke: number; pe: number; lost?: number; total: number; lang: "bn" | "en" }) {
  const T = total || 1;
  const bar = (v: number, color: string, label: string) => (
    <div className="flex items-center gap-2 text-xs">
      <span className="w-8 text-muted">{label}</span>
      <div className="h-2.5 flex-1 overflow-hidden rounded-full bg-surface-2"><div className="h-full rounded-full" style={{ width: `${Math.max(0, Math.min(100, (100 * v) / T))}%`, background: color }} /></div>
      <span className="num w-14 text-right">{fmt(v, 1)} J</span>
    </div>
  );
  return (
    <div className="space-y-1">
      {bar(ke, "var(--accent)", "KE")}
      {bar(pe, "var(--subj-math)", "PE")}
      {lost > 0.01 && bar(lost, "var(--danger)", L(lang, "ক্ষয়", "lost"))}
    </div>
  );
}

export const COLORS = { force: "var(--danger)", field: "var(--subj-math)", velocity: "var(--ok)", accel: "var(--warn)", main: "var(--accent)",
  orange: "#f0913a", cyan: "#3cc4dc", magenta: "#d46ad8" };
