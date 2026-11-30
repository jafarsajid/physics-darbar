"use client";

import { useState } from "react";
import { VecAddSvg, fmt, vecAdd } from "@/components/figs/geom";

/** Live resultant: drag A, B and θ; switch triangle / parallelogram / A − B. */
export default function VectorAddSim({ lang, init = {} }: { lang: "bn" | "en"; init?: Record<string, string> }) {
  const bn = lang === "bn";
  const [A, setA] = useState(Number(init.A ?? 3));
  const [B, setB] = useState(Number(init.B ?? 4));
  const [th, setTh] = useState(Number(init.theta ?? 60));
  const [mode, setMode] = useState<"tri" | "para" | "sub">((init.mode as "tri") ?? "para");
  const plus = vecAdd(A, B, th);
  const minus = vecAdd(A, B, 180 - th);
  const r = mode === "sub" ? { R: minus.R, alpha: -minus.alpha } : plus;
  const slider = (label: string, v: number, set: (x: number) => void, min: number, max: number, unit = "") => (
    <label className="text-sm">
      {label} = <b className="num">{v}{unit}</b>
      <input type="range" min={min} max={max} value={v} onChange={(e) => set(+e.target.value)} className="w-full accent-[var(--accent)]" />
    </label>
  );
  const presets = [0, 60, 90, 120, 180];
  return (
    <div className="space-y-4">
      <div className="rounded-xl bg-surface-2 p-2"><VecAddSvg A={A} B={B} theta={th} mode={mode} values={false} /></div>
      <div role="tablist" className="grid grid-cols-3 rounded-[var(--radius-control)] bg-surface-2 p-1 text-sm">
        {([["tri", bn ? "ত্রিভুজ" : "Triangle"], ["para", bn ? "সামান্তরিক" : "Parallelogram"], ["sub", "A − B"]] as const).map(([k, l]) => (
          <button key={k} type="button" role="tab" aria-selected={mode === k} onClick={() => setMode(k)}
            className={`min-h-[36px] rounded-[calc(var(--radius-control)-4px)] ${mode === k ? "bg-surface font-semibold shadow-sm" : "text-muted"}`}>{l}</button>
        ))}
      </div>
      <div className="grid gap-3 sm:grid-cols-3">
        {slider("A", A, setA, 1, 10)}
        {slider("B", B, setB, 1, 10)}
        {slider("θ", th, setTh, 0, 180, "°")}
      </div>
      <div className="flex flex-wrap gap-1.5">
        {presets.map((p) => <button key={p} type="button" onClick={() => setTh(p)} className="chip text-xs" data-active={th === p}>{p}°</button>)}
      </div>
      <div className="grid grid-cols-2 gap-2 text-center">
        <div className="rounded-lg bg-surface-2 p-2"><div className="t-small text-muted">{mode === "sub" ? "|A − B|" : bn ? "লব্ধি R" : "Resultant R"}</div><b className="num text-lg">{fmt(r.R)}</b></div>
        <div className="rounded-lg bg-surface-2 p-2"><div className="t-small text-muted">{bn ? "A-এর সাথে কোণ α" : "Angle with A, α"}</div><b className="num text-lg">{fmt(r.alpha, 1)}°</b></div>
      </div>
      <p className="t-small text-muted">
        {bn
          ? `R সর্বোচ্চ ${A + B} (θ = 0°), সর্বনিম্ন ${Math.abs(A - B)} (θ = 180°)।`
          : `R is largest, ${A + B}, at θ = 0° and smallest, ${Math.abs(A - B)}, at θ = 180°.`}
      </p>
    </div>
  );
}
