"use client";

import { useState } from "react";
import { Arrow, COLORS, L, Readouts, Slider, Svg, fmt, num, rad, str, type WProps } from "./kit";

/** Electric field lines of one or two point charges (traced numerically). */
export function FieldLines({ p, lang }: WProps) {
  const [q1, setQ1] = useState(num(p.q1, 1));
  const [q2, setQ2] = useState(num(p.q2, -1));
  const two = q2 !== 0;
  const W = 320, H = 220;
  const charges = two ? [{ x: 110, y: 110, q: q1 }, { x: 210, y: 110, q: q2 }] : [{ x: 160, y: 110, q: q1 }];
  const E = (x: number, y: number) => {
    let ex = 0, ey = 0;
    for (const c of charges) { const dx = x - c.x, dy = y - c.y, r2 = dx * dx + dy * dy + 1, r3 = r2 * Math.sqrt(r2); ex += (c.q * dx) / r3; ey += (c.q * dy) / r3; }
    return [ex, ey];
  };
  const lines: string[] = [];
  for (const c of charges) {
    if (c.q === 0) continue;
    const n = Math.round(8 * Math.min(3, Math.abs(c.q)));
    for (let k = 0; k < n; k++) {
      const a = (2 * Math.PI * k) / n;
      let x = c.x + 9 * Math.cos(a), y = c.y + 9 * Math.sin(a);
      const pts = [`${x.toFixed(1)},${y.toFixed(1)}`];
      const dir = c.q > 0 ? 1 : -1;
      for (let s = 0; s < 260; s++) {
        const [ex, ey] = E(x, y); const m = Math.hypot(ex, ey) || 1;
        x += (dir * 3 * ex) / m; y += (dir * 3 * ey) / m;
        if (x < 0 || x > W || y < 0 || y > H) break;
        if (charges.some((o) => o !== c && Math.hypot(x - o.x, y - o.y) < 8)) break;
        pts.push(`${x.toFixed(1)},${y.toFixed(1)}`);
      }
      lines.push(pts.join(" "));
    }
  }
  return (
    <div className="space-y-3">
      <Svg W={W} H={H}>
        {lines.map((l, i) => <polyline key={i} points={l} fill="none" stroke="var(--accent)" strokeWidth="1.2" opacity="0.8" />)}
        {charges.map((c, i) => <g key={i}><circle cx={c.x} cy={c.y} r="10" fill={c.q > 0 ? COLORS.force : c.q < 0 ? COLORS.field : "var(--muted)"} /><text x={c.x} y={c.y + 4} fontSize="12" fill="#fff" textAnchor="middle" fontWeight="700">{c.q > 0 ? "+" : c.q < 0 ? "−" : "0"}</text></g>)}
      </Svg>
      <p className="text-xs text-muted">{L(lang, "রেখা + থেকে বের হয়ে − এ ঢোকে; রেখা যত ঘন, ক্ষেত্র তত শক্তিশালী।", "Lines leave + and end on −; the denser the lines, the stronger the field.")}</p>
      <div className="grid gap-2 sm:grid-cols-2">
        <Slider label="q₁" value={q1} min={-3} max={3} onChange={setQ1} />
        <Slider label="q₂" value={q2} min={-3} max={3} onChange={setQ2} />
      </div>
    </div>
  );
}

/** A cell (EMF E, internal resistance r) driving two resistors in series or in parallel. */
export function Circuit({ p, lang }: WProps) {
  const mode = str(p.mode, "series");
  const [E, setE] = useState(num(p.E, 12));
  const [r, setR] = useState(num(p.r, 0));
  const [R1, setR1] = useState(num(p.R1, 6));
  const [R2, setR2] = useState(num(p.R2, 3));
  const Rext = mode === "parallel" ? (R1 * R2) / (R1 + R2) : R1 + R2;
  const I = E / (Rext + r), U = I * Rext;
  const I1 = mode === "parallel" ? U / R1 : I, I2 = mode === "parallel" ? U / R2 : I;
  const U1 = I1 * R1, U2 = I2 * R2;
  const W = 320, H = 200;
  const res = (x: number, y: number, label: string, vertical = false) => (
    <g>
      <rect x={vertical ? x - 9 : x - 26} y={vertical ? y - 26 : y - 9} width={vertical ? 18 : 52} height={vertical ? 52 : 18} fill="var(--surface)" stroke="var(--accent)" strokeWidth="2" rx="2" />
      <text x={vertical ? x + 14 : x} y={vertical ? y + 4 : y - 14} fontSize="11" fill="var(--text)" textAnchor={vertical ? "start" : "middle"}>{label}</text>
    </g>
  );
  return (
    <div className="space-y-3">
      <Svg W={W} H={H}>
        <g stroke="var(--muted)" strokeWidth="2" fill="none">
          {mode === "parallel"
            ? <><polyline points="40,100 40,30 230,30" /><polyline points="40,120 40,170 230,170" /><line x1={150} y1={30} x2={150} y2={170} /><line x1={230} y1={30} x2={230} y2={170} /></>
            : <polyline points="40,100 40,30 280,30 280,170 40,170 40,120" />}
        </g>
        {/* cell */}
        <line x1={28} y1={100} x2={52} y2={100} stroke="var(--text)" strokeWidth="3" />
        <line x1={33} y1={120} x2={47} y2={120} stroke="var(--text)" strokeWidth="3" />
        <text x={58} y={115} fontSize="10" fill="var(--muted)">E = {fmt(E)} V{r ? `, r = ${fmt(r)} Ω` : ""}</text>
        {mode === "parallel"
          ? <g>{res(150, 100, `R₁ = ${fmt(R1)} Ω`, true)}{res(230, 100, `R₂ = ${fmt(R2)} Ω`, true)}</g>
          : <g>{res(160, 30, `R₁ = ${fmt(R1)} Ω`)}{res(280, 100, `R₂`, true)}</g>}
        <Arrow x1={70} y1={30} x2={100} y2={30} color={COLORS.velocity} label="I" />
      </Svg>
      <Readouts items={[
        [L(lang, "মোট রোধ", "Total R"), `${fmt(Rext + r, 2)} Ω`], ["I", `${fmt(I, 2)} A`],
        ["I₁", `${fmt(I1, 2)} A`], ["I₂", `${fmt(I2, 2)} A`], ["U₁", `${fmt(U1, 2)} V`], ["U₂", `${fmt(U2, 2)} V`],
        ...(r ? [[L(lang, "প্রান্তিক ভোল্টেজ", "Terminal U"), `${fmt(U, 2)} V`] as [string, string]] : []),
        ["P", `${fmt(E * I, 2)} W`],
      ]} />
      <p className="text-xs text-muted">{mode === "parallel" ? L(lang, "সমান্তরালে: ভোল্টেজ একই, প্রবাহ ভাগ হয় (ছোট রোধে বেশি)।", "Parallel: same voltage, the current splits (more through the smaller R).") : L(lang, "শ্রেণিতে: প্রবাহ একই, ভোল্টেজ ভাগ হয় (বড় রোধে বেশি)।", "Series: same current, the voltage splits (more across the bigger R).")}</p>
      <div className="grid gap-2 sm:grid-cols-4">
        <Slider label="E" value={E} min={1} max={24} unit=" V" onChange={setE} />
        <Slider label="r" value={r} min={0} max={4} step={0.5} unit=" Ω" onChange={setR} />
        <Slider label="R₁" value={R1} min={1} max={30} unit=" Ω" onChange={setR1} />
        <Slider label="R₂" value={R2} min={1} max={30} unit=" Ω" onChange={setR2} />
      </div>
    </div>
  );
}

/** Light at a boundary: reflection, refraction (Snell), and total internal reflection. */
export function Rays({ p, lang }: WProps) {
  const [n1, setN1] = useState(num(p.n1, 1));
  const [n2, setN2] = useState(num(p.n2, 1.5));
  const [i, setI] = useState(num(p.angle, 40));
  const mirror = str(p.mode, "refract") === "reflect";
  const W = 320, H = 240, cx = 160, cy = 120, Lr = 100;
  const s = (n1 / n2) * Math.sin(rad(i));
  const tir = !mirror && s > 1;
  const rAng = tir ? null : (Math.asin(Math.min(1, s)) * 180) / Math.PI;
  const crit = n1 > n2 ? (Math.asin(n2 / n1) * 180) / Math.PI : null;
  const ix = cx - Lr * Math.sin(rad(i)), iy = cy - Lr * Math.cos(rad(i));
  return (
    <div className="space-y-3">
      <Svg W={W} H={H}>
        {mirror ? <line x1={20} y1={cy} x2={W - 20} y2={cy} stroke="var(--text)" strokeWidth="4" /> : <rect x={0} y={cy} width={W} height={H - cy} fill="var(--subj-math)" opacity={0.12 + 0.1 * Math.min(2, n2 - 1)} />}
        <line x1={cx} y1={10} x2={cx} y2={H - 10} stroke="var(--muted)" strokeDasharray="4 4" />
        <text x={cx + 4} y={20} fontSize="10" fill="var(--muted)">{L(lang, "অভিলম্ব", "normal")}</text>
        {!mirror && <><text x={8} y={cy - 6} fontSize="10" fill="var(--muted)">n₁ = {fmt(n1)}</text><text x={8} y={cy + 16} fontSize="10" fill="var(--muted)">n₂ = {fmt(n2)}</text></>}
        <Arrow x1={ix} y1={iy} x2={cx} y2={cy} color="var(--warn)" />
        <Arrow x1={cx} y1={cy} x2={cx + Lr * Math.sin(rad(i))} y2={cy - Lr * Math.cos(rad(i))} color="var(--warn)" width={mirror || tir ? 2.5 : 1} />
        {!mirror && !tir && rAng !== null && <Arrow x1={cx} y1={cy} x2={cx + Lr * Math.sin(rad(rAng))} y2={cy + Lr * Math.cos(rad(rAng))} color="var(--warn)" />}
        <text x={cx - 30} y={cy - 40} fontSize="11" fill="var(--text)">i = {fmt(i, 0)}°</text>
        {!mirror && !tir && rAng !== null && <text x={cx + 8} y={cy + 50} fontSize="11" fill="var(--text)">r = {fmt(rAng, 1)}°</text>}
        {tir && <text x={cx + 10} y={cy + 40} fontSize="12" fill="var(--danger)">{L(lang, "পূর্ণ অভ্যন্তরীণ প্রতিফলন", "Total internal reflection")}</text>}
      </Svg>
      <Readouts items={mirror ? [["i = r", `${fmt(i, 0)}°`], [L(lang, "রশ্মিদ্বয়ের কোণ", "Angle between rays"), `${fmt(2 * i, 0)}°`]]
        : [["n₁ sin i", fmt(n1 * Math.sin(rad(i)), 3)], ["r", rAng === null ? "—" : `${fmt(rAng, 1)}°`], [L(lang, "সংকট কোণ", "Critical angle"), crit === null ? L(lang, "নেই (ঘন মাধ্যমে যাচ্ছে)", "none (into denser)") : `${fmt(crit, 1)}°`]]} />
      <div className="grid gap-2 sm:grid-cols-3">
        <Slider label="i" value={i} min={0} max={89} unit="°" onChange={setI} />
        {!mirror && <><Slider label="n₁" value={n1} min={1} max={2.5} step={0.05} onChange={setN1} /><Slider label="n₂" value={n2} min={1} max={2.5} step={0.05} onChange={setN2} /></>}
      </div>
    </div>
  );
}

/** Decay curve: N = N₀(½)^(t/T). */
export function Decay({ p, lang }: WProps) {
  const [T, setT] = useState(num(p.T, 4));
  const N0 = num(p.N0, 80);
  const tMax = Math.max(4 * T, num(p.tmax, 4 * T));
  const W = 320, H = 190, pad = 30;
  const sx = (t: number) => pad + (t / tMax) * (W - 2 * pad), sy = (n: number) => H - pad - (n / N0) * (H - 2 * pad);
  const pts = Array.from({ length: 101 }, (_, k) => { const t = (tMax * k) / 100; return `${sx(t)},${sy(N0 * 0.5 ** (t / T))}`; }).join(" ");
  return (
    <div className="space-y-3">
      <Svg W={W} H={H}>
        <line x1={pad} y1={H - pad} x2={W - pad / 2} y2={H - pad} stroke="var(--muted)" /><line x1={pad} y1={pad / 2} x2={pad} y2={H - pad} stroke="var(--muted)" />
        <polyline points={pts} fill="none" stroke="var(--accent)" strokeWidth="2.5" />
        {[1, 2, 3].map((k) => <g key={k}><line x1={sx(k * T)} y1={sy(N0 / 2 ** k)} x2={sx(k * T)} y2={H - pad} stroke="var(--muted)" strokeDasharray="3 3" /><circle cx={sx(k * T)} cy={sy(N0 / 2 ** k)} r="4" fill="var(--warn)" /><text x={sx(k * T) + 4} y={sy(N0 / 2 ** k) - 6} fontSize="10" fill="var(--text)">{fmt(N0 / 2 ** k, 1)}</text></g>)}
        <text x={W - pad} y={H - 10} fontSize="10" fill="var(--muted)" textAnchor="end">t</text>
      </Svg>
      <p className="text-xs text-muted">{L(lang, "প্রতি অর্ধায়ুতে বাকি অংশ অর্ধেক হয় — সরলরেখায় কমে না।", "Each half-life halves what is left — it never falls in a straight line.")}</p>
      <Slider label={L(lang, "অর্ধায়ু T", "Half-life T")} value={T} min={1} max={10} onChange={setT} />
    </div>
  );
}
