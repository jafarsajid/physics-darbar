"use client";

import { useEffect, useRef, useState } from "react";

const G = 9.8;

/** Projectile motion: drag the sliders, watch the path, compare θ with 90°−θ. */
export default function ProjectileSim({ lang }: { lang: "bn" | "en" }) {
  const bn = lang === "bn";
  const [u, setU] = useState(20);
  const [deg, setDeg] = useState(30);
  const [compare, setCompare] = useState(true);
  const [t, setT] = useState(0);
  const [playing, setPlaying] = useState(false);
  const raf = useRef<number | null>(null);

  const th = (deg * Math.PI) / 180;
  const T = (2 * u * Math.sin(th)) / G;
  const H = (u * u * Math.sin(th) ** 2) / (2 * G);
  const R = (u * u * Math.sin(2 * th)) / G;
  const th2 = ((90 - deg) * Math.PI) / 180;
  const T2 = (2 * u * Math.sin(th2)) / G;
  const H2 = (u * u * Math.sin(th2) ** 2) / (2 * G);

  // Scale: fit the larger of the two paths
  const maxR = (u * u) / G;                    // range at 45°, the widest possible
  const maxH = Math.max(H, compare ? H2 : 0, 1);
  const W = 560, Hpx = 260, pad = 28;
  const sx = (W - 2 * pad) / Math.max(maxR, 1);
  const sy = (Hpx - 2 * pad) / Math.max(maxH, maxR / 2.5);
  const s = Math.min(sx, sy);
  const X = (x: number) => pad + x * s;
  const Y = (y: number) => Hpx - pad - y * s;

  const path = (angle: number, tot: number) => {
    const pts: string[] = [];
    for (let i = 0; i <= 60; i++) {
      const tt = (tot * i) / 60;
      pts.push(`${X(u * Math.cos(angle) * tt).toFixed(1)},${Y(u * Math.sin(angle) * tt - 0.5 * G * tt * tt).toFixed(1)}`);
    }
    return pts.join(" ");
  };

  useEffect(() => {
    if (!playing) return;
    const start = performance.now() - t * 1000;
    const tick = (now: number) => {
      const el = (now - start) / 1000;
      const end = Math.max(T, compare ? T2 : 0);
      if (el >= end) { setT(end); setPlaying(false); return; }
      setT(el);
      raf.current = requestAnimationFrame(tick);
    };
    raf.current = requestAnimationFrame(tick);
    return () => { if (raf.current) cancelAnimationFrame(raf.current); };
  }, [playing]); // eslint-disable-line react-hooks/exhaustive-deps

  const ball = (angle: number, tot: number) => {
    const tt = Math.min(t, tot);
    return { cx: X(u * Math.cos(angle) * tt), cy: Y(Math.max(0, u * Math.sin(angle) * tt - 0.5 * G * tt * tt)) };
  };
  const b1 = ball(th, T), b2 = ball(th2, T2);

  return (
    <div className="card my-4 space-y-3 p-4">
      <div className="text-sm font-semibold">{bn ? "🎯 প্রক্ষেপণ সিমুলেশন" : "🎯 Projectile simulation"}</div>
      <svg viewBox={`0 0 ${W} ${Hpx}`} className="w-full rounded-lg bg-surface-2">
        <line x1={pad} y1={Y(0)} x2={W - pad / 2} y2={Y(0)} stroke="var(--muted)" strokeWidth="1" />
        <polyline points={path(th, T)} fill="none" stroke="var(--accent)" strokeWidth="2.5" />
        {compare && deg !== 45 && <polyline points={path(th2, T2)} fill="none" stroke="var(--warn)" strokeWidth="2" strokeDasharray="6 4" />}
        <circle {...b1} r="6" fill="var(--accent)" />
        {compare && deg !== 45 && <circle {...b2} r="5" fill="var(--warn)" />}
        <line x1={X(R)} y1={Y(0) - 6} x2={X(R)} y2={Y(0) + 6} stroke="var(--ok)" strokeWidth="2" />
        <text x={X(R)} y={Y(0) + 18} fontSize="11" fill="var(--ok)" textAnchor="middle">R</text>
      </svg>

      <div className="grid gap-3 sm:grid-cols-2">
        <label className="text-sm">
          {bn ? "আদিবেগ" : "Initial speed"} u = <b>{u} m/s</b>
          <input type="range" min={5} max={50} value={u} onChange={(e) => { setU(+e.target.value); setT(0); }} className="w-full" />
        </label>
        <label className="text-sm">
          {bn ? "নিক্ষেপ কোণ" : "Launch angle"} θ = <b>{deg}°</b>
          <input type="range" min={5} max={85} value={deg} onChange={(e) => { setDeg(+e.target.value); setT(0); }} className="w-full" />
        </label>
      </div>

      <div className="flex flex-wrap items-center gap-3 text-sm">
        <button className="btn py-1" onClick={() => { setT(0); setPlaying(true); }}>{bn ? "▶ ছোড়ো" : "▶ Launch"}</button>
        <label className="flex items-center gap-2">
          <input type="checkbox" checked={compare} onChange={(e) => setCompare(e.target.checked)} />
          {bn ? `তুলনা: ${90 - deg}° (হলুদ)` : `Compare with ${90 - deg}° (yellow)`}
        </label>
      </div>

      <div className="grid grid-cols-3 gap-2 text-center text-sm">
        <div className="rounded-lg bg-surface-2 p-2"><div className="text-xs text-muted">{bn ? "উড্ডয়নকাল T" : "Time of flight T"}</div><b>{T.toFixed(2)} s</b></div>
        <div className="rounded-lg bg-surface-2 p-2"><div className="text-xs text-muted">{bn ? "সর্বোচ্চ উচ্চতা H" : "Max height H"}</div><b>{H.toFixed(2)} m</b></div>
        <div className="rounded-lg bg-surface-2 p-2"><div className="text-xs text-muted">{bn ? "পাল্লা R" : "Range R"}</div><b>{R.toFixed(2)} m</b></div>
      </div>
      {compare && deg !== 45 && (
        <p className="text-xs text-muted">
          {bn
            ? `লক্ষ করো: ${deg}° আর ${90 - deg}° — দুই কোণেই পাল্লা ${R.toFixed(2)} m, কিন্তু উচ্চতা ${H.toFixed(1)} m বনাম ${H2.toFixed(1)} m।`
            : `Notice: ${deg}° and ${90 - deg}° give the same range ${R.toFixed(2)} m, but heights ${H.toFixed(1)} m vs ${H2.toFixed(1)} m.`}
        </p>
      )}
    </div>
  );
}
