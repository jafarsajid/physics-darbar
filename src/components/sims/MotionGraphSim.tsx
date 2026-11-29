"use client";

import { useState } from "react";

/** Uniform acceleration: see x–t and v–t change as you move u and a. */
export default function MotionGraphSim({ lang }: { lang: "bn" | "en" }) {
  const bn = lang === "bn";
  const [u, setU] = useState(5);
  const [a, setA] = useState(2);
  const tMax = 10;
  const xs = (t: number) => u * t + 0.5 * a * t * t;
  const vs = (t: number) => u + a * t;

  const W = 260, H = 170, pad = 26;
  const pts = (f: (t: number) => number) => {
    const vals = Array.from({ length: 41 }, (_, i) => f((tMax * i) / 40));
    const lo = Math.min(0, ...vals), hi = Math.max(1, ...vals);
    return {
      lo, hi,
      line: vals.map((v, i) => `${(pad + ((W - 2 * pad) * i) / 40).toFixed(1)},${(H - pad - ((v - lo) / (hi - lo)) * (H - 2 * pad)).toFixed(1)}`).join(" "),
      zeroY: H - pad - ((0 - lo) / (hi - lo)) * (H - 2 * pad),
    };
  };
  const gx = pts(xs), gv = pts(vs);

  const Graph = ({ g, title, color }: { g: ReturnType<typeof pts>; title: string; color: string }) => (
    <div>
      <div className="mb-1 text-xs text-muted">{title}</div>
      <svg viewBox={`0 0 ${W} ${H}`} className="w-full rounded-lg bg-surface-2">
        <line x1={pad} y1={g.zeroY} x2={W - pad} y2={g.zeroY} stroke="var(--muted)" />
        <line x1={pad} y1={pad / 2} x2={pad} y2={H - pad} stroke="var(--muted)" />
        <polyline points={g.line} fill="none" stroke={color} strokeWidth="2.5" />
        <text x={W - pad} y={H - 8} fontSize="10" fill="var(--muted)" textAnchor="end">t (s)</text>
      </svg>
    </div>
  );

  return (
    <div className="card my-4 space-y-3 p-4">
      <div className="text-sm font-semibold">{bn ? "📈 গতির লেখচিত্র" : "📈 Motion graphs"}</div>
      <div className="grid gap-3 sm:grid-cols-2">
        <Graph g={gx} title={bn ? "সরণ–সময় (x–t)" : "Displacement–time (x–t)"} color="var(--accent)" />
        <Graph g={gv} title={bn ? "বেগ–সময় (v–t)" : "Velocity–time (v–t)"} color="var(--ok)" />
      </div>
      <div className="grid gap-3 sm:grid-cols-2">
        <label className="text-sm">{bn ? "আদিবেগ" : "Initial velocity"} u = <b>{u} m/s</b>
          <input type="range" min={-10} max={20} value={u} onChange={(e) => setU(+e.target.value)} className="w-full" /></label>
        <label className="text-sm">{bn ? "ত্বরণ" : "Acceleration"} a = <b>{a} m/s²</b>
          <input type="range" min={-4} max={4} step={0.5} value={a} onChange={(e) => setA(+e.target.value)} className="w-full" /></label>
      </div>
      <p className="text-xs text-muted">
        {bn
          ? `a = 0 হলে x–t সরলরেখা, v–t অনুভূমিক। a ≠ 0 হলে x–t বাঁকা (পরাবৃত্ত), আর v–t-এর ঢাল = a। ${tMax} s পরে: x = ${xs(tMax).toFixed(1)} m, v = ${vs(tMax).toFixed(1)} m/s।`
          : `With a = 0, x–t is a straight line and v–t is flat. With a ≠ 0, x–t curves (a parabola) and the slope of v–t is a. After ${tMax} s: x = ${xs(tMax).toFixed(1)} m, v = ${vs(tMax).toFixed(1)} m/s.`}
      </p>
    </div>
  );
}
