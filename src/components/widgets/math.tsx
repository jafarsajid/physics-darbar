"use client";

import { useId, useMemo, useState } from "react";
import { evaluate } from "@/lib/qgen/expr";
import { Arrow, Axes, COLORS, L, Readouts, Slider, Svg, fmt, num, rad, scale, str, type WProps } from "./kit";

const SPECIAL: Record<number, [string, string]> = { 0: ["0", "1"], 30: ["1/2", "√3/2"], 45: ["√2/2", "√2/2"], 60: ["√3/2", "1/2"], 90: ["1", "0"], 37: ["3/5", "4/5"], 53: ["4/5", "3/5"] };
function piText(d: number) {
  const r = d / 180;
  for (const q of [1, 2, 3, 4, 6, 12]) { const p = r * q; if (Math.abs(p - Math.round(p)) < 1e-9) { const n = Math.round(p); return n === 0 ? "0" : `${n === 1 ? "" : n === -1 ? "−" : n}π${q === 1 ? "" : "/" + q}`; } }
  return `${fmt(rad(d), 2)}`;
}

/** Unit circle: the point (cos α, sin α), quadrant signs and the reference angle. */
export function UnitCircle({ p, lang }: WProps) {
  const [ang, setAng] = useState(num(p.angle, 30));
  const units = str(p.units, "deg");
  const W = 300, H = 260, cx = 150, cy = 130, R = 100;
  const c = Math.cos(rad(ang)), s = Math.sin(rad(ang));
  const px = cx + R * c, py = cy - R * s;
  const a = ((ang % 360) + 360) % 360;
  const q = a === 0 || a === 90 || a === 180 || a === 270 ? 0 : a < 90 ? 1 : a < 180 ? 2 : a < 270 ? 3 : 4;
  const ref = q === 1 ? a : q === 2 ? 180 - a : q === 3 ? a - 180 : q === 4 ? 360 - a : a % 90;
  const exact = SPECIAL[Math.round(ref)];
  const sign = (v: number) => (v > 1e-9 ? "+" : v < -1e-9 ? "−" : "");
  return (
    <div className="space-y-3">
      <Svg W={W} H={H}>
        <line x1={20} y1={cy} x2={W - 20} y2={cy} stroke="var(--muted)" />
        <line x1={cx} y1={15} x2={cx} y2={H - 15} stroke="var(--muted)" />
        <circle cx={cx} cy={cy} r={R} fill="none" stroke="var(--border)" strokeWidth="2" />
        {["II", "I", "III", "IV"].map((t, i) => <text key={t} x={cx + (i % 2 ? 60 : -70)} y={cy + (i < 2 ? -60 : 70)} fontSize="11" fill="var(--muted)">{t} {["S", "A", "T", "C"][i]}</text>)}
        <path d={`M ${cx + 22} ${cy} A 22 22 0 ${a > 180 ? 1 : 0} 0 ${cx + 22 * c} ${cy - 22 * s}`} fill="none" stroke="var(--warn)" />
        <line x1={cx} y1={cy} x2={px} y2={py} stroke="var(--accent)" strokeWidth="2.5" />
        <line x1={px} y1={py} x2={px} y2={cy} stroke={COLORS.velocity} strokeWidth="2.5" />
        <line x1={cx} y1={cy} x2={px} y2={cy} stroke={COLORS.field} strokeWidth="2.5" />
        <circle cx={px} cy={py} r="5" fill="var(--text)" />
        <text x={px + (c >= 0 ? 6 : -6)} y={py - 8} fontSize="10" fill="var(--text)" textAnchor={c >= 0 ? "start" : "end"}>(cos α, sin α)</text>
      </Svg>
      <Readouts items={[
        ["α", units === "rad" ? `${piText(ang)} (${fmt(ang, 0)}°)` : `${fmt(ang, 0)}°`],
        [L(lang, "চতুর্ভাগ", "Quadrant"), q ? ["I", "II", "III", "IV"][q - 1] : L(lang, "অক্ষের উপর", "on an axis")],
        ["sin α", exact ? `${sign(s)}${exact[0]}` : fmt(s, 3)], ["cos α", exact ? `${sign(c)}${exact[1]}` : fmt(c, 3)],
        ["tan α", Math.abs(c) < 1e-9 ? "∞" : fmt(s / c, 3)], [L(lang, "সূক্ষ্ম কোণ", "Reference"), `${fmt(ref, 0)}°`],
      ]} />
      <Slider label="α" value={ang} min={-360} max={360} step={1} unit="°" onChange={setAng} />
      <div className="flex flex-wrap gap-1.5">{[30, 45, 60, 120, 135, 150, 210, 240, 300, 330].map((d) => <button key={d} type="button" className="chip text-xs" data-active={ang === d} onClick={() => setAng(d)}>{units === "rad" ? piText(d) : `${d}°`}</button>)}</div>
    </div>
  );
}

/** Right triangle with its sides and the three ratios. */
export function RightTriangle({ p, lang }: WProps) {
  const [ang, setAng] = useState(num(p.angle, 37));
  const [hyp, setHyp] = useState(num(p.hyp, 5));
  const show = str(p.show, "ratios");
  // textbook 3-4-5 angles: sin 37° = 0.6, sin 53° = 0.8
  const sn = ang === 37 ? 0.6 : ang === 53 ? 0.8 : Math.sin(rad(ang)), cs = ang === 37 ? 0.8 : ang === 53 ? 0.6 : Math.cos(rad(ang));
  const opp = hyp * sn, adj = hyp * cs;
  const W = 300, H = 210, k = 220 / Math.max(adj, opp, 1) * 0.8;
  const ax = 40, ay = 180, bx = ax + adj * k, cy = ay - opp * k;
  const exact = SPECIAL[Math.round(ang)];
  return (
    <div className="space-y-3">
      <Svg W={W} H={H}>
        <polygon points={`${ax},${ay} ${bx},${ay} ${bx},${cy}`} fill="var(--accent-soft)" stroke="var(--accent)" strokeWidth="2" />
        <rect x={bx - 10} y={ay - 10} width="10" height="10" fill="none" stroke="var(--muted)" />
        <text x={(ax + bx) / 2} y={ay + 16} fontSize="11" fill={COLORS.field} textAnchor="middle">{L(lang, "সন্নিহিত", "adj")} {fmt(adj, 2)}</text>
        <text x={bx + 6} y={(ay + cy) / 2} fontSize="11" fill={COLORS.velocity}>{L(lang, "বিপরীত", "opp")} {fmt(opp, 2)}</text>
        <text x={(ax + bx) / 2 - 20} y={(ay + cy) / 2 - 8} fontSize="11" fill="var(--accent)" textAnchor="end">{L(lang, "অতিভুজ", "hyp")} {fmt(hyp, 2)}</text>
        <text x={ax + 22} y={ay - 6} fontSize="11" fill="var(--warn)">θ = {fmt(ang, 0)}°</text>
      </Svg>
      <Readouts items={show === "pythagoras"
        ? [["opp² + adj²", fmt(opp * opp + adj * adj, 2)], ["hyp²", fmt(hyp * hyp, 2)]]
        : [["sin θ = opp/hyp", exact ? exact[0] : fmt(opp / hyp, 3)], ["cos θ = adj/hyp", exact ? exact[1] : fmt(adj / hyp, 3)], ["tan θ = opp/adj", fmt(opp / adj, 3)]]} />
      <div className="grid gap-2 sm:grid-cols-2">
        <Slider label="θ" value={ang} min={5} max={85} unit="°" onChange={setAng} />
        <Slider label={L(lang, "অতিভুজ", "hyp")} value={hyp} min={1} max={20} onChange={setHyp} />
      </div>
    </div>
  );
}

/** y = A·sin(ωx + φ) + k (or cos): amplitude, period, shift and range. */
export function TrigGraph({ p, lang }: WProps) {
  const fn = str(p.fn, "sin");
  const [A, setA] = useState(num(p.A, 1));
  const [w, setW] = useState(num(p.w, 1));
  const [phi, setPhi] = useState(num(p.phi, 0));
  const [k, setK] = useState(num(p.k, 0));
  const f = (x: number) => A * (fn === "cos" ? Math.cos(w * x + phi) : Math.sin(w * x + phi)) + k;
  const W = 320, H = 200, x0 = -2 * Math.PI, x1 = 2 * Math.PI;
  const yr = Math.max(Math.abs(A) + Math.abs(k), 1.5) * 1.15;
  const s = scale(x0, x1, -yr, yr, W, H, 22);
  const base = (x: number) => (fn === "cos" ? Math.cos(x) : Math.sin(x));
  const line = (g: (x: number) => number) => Array.from({ length: 241 }, (_, i) => { const x = x0 + ((x1 - x0) * i) / 240; return `${s.sx(x)},${s.sy(g(x))}`; }).join(" ");
  return (
    <div className="space-y-3">
      <Svg W={W} H={H}>
        <Axes s={s} x0={0} y0={0} xLabel="x" yLabel="y" />
        {[-2, -1, 1, 2].map((m) => <text key={m} x={s.sx(m * Math.PI)} y={s.sy(0) + 12} fontSize="9" fill="var(--muted)" textAnchor="middle">{m === 1 ? "π" : m === -1 ? "−π" : `${m}π`}</text>)}
        <polyline points={line(base)} fill="none" stroke="var(--muted)" strokeDasharray="3 3" />
        <polyline points={line(f)} fill="none" stroke="var(--accent)" strokeWidth="2.5" />
      </Svg>
      <Readouts items={[[L(lang, "পর্যায়", "Period"), `2π/${fmt(Math.abs(w), 2)} = ${fmt((2 * Math.PI) / Math.abs(w), 2)}`], ["max", fmt(k + Math.abs(A), 2)], ["min", fmt(k - Math.abs(A), 2)], [L(lang, "সরণ", "Shift"), `${fmt(-phi / w, 2)}`]]} />
      <div className="grid gap-2 sm:grid-cols-4">
        <Slider label="A" value={A} min={-3} max={3} step={0.5} onChange={setA} />
        <Slider label="ω" value={w} min={0.5} max={4} step={0.5} onChange={setW} />
        <Slider label="φ" value={phi} min={-3.14} max={3.14} step={0.26} onChange={setPhi} />
        <Slider label="k" value={k} min={-3} max={3} step={0.5} onChange={setK} />
      </div>
    </div>
  );
}

/** Graph of f(x) (and g(x)) with roots marked and the part above / below the x-axis shaded. */
export function FunctionPlotter({ p, lang }: WProps) {
  const src = str(p.fn, "x^2");
  const src2 = typeof p.fn2 === "string" ? p.fn2 : null;
  const [a, setA] = useState(num(p.a, 1));
  const [kk, setK] = useState(num(p.k, 1));
  const usesA = /\ba\b/.test(src), usesK = /\bk\b/.test(src);
  const x0 = num(p.xmin, -5), x1 = num(p.xmax, 5);
  const env = (x: number) => ({ x, a, b: num(p.b, 0), c: num(p.c, 0), k: kk });
  const F = useMemo(() => (x: number) => evaluate(src, env(x)), [src, a, kk]); // eslint-disable-line react-hooks/exhaustive-deps
  const F2 = useMemo(() => (src2 ? (x: number) => evaluate(src2, env(x)) : null), [src2, a, kk]); // eslint-disable-line react-hooks/exhaustive-deps
  const N = 300;
  const xs = Array.from({ length: N + 1 }, (_, i) => x0 + ((x1 - x0) * i) / N);
  const ys = xs.map(F);
  const finite = ys.filter(Number.isFinite);
  const y0 = typeof p.ymin === "number" ? p.ymin : Math.min(-1, ...finite);
  const y1 = typeof p.ymax === "number" ? p.ymax : Math.max(1, ...finite);
  const W = 320, H = 220;
  const s = scale(x0, x1, y0, y1, W, H, 22);
  const clampY = (y: number) => Math.max(y0 - (y1 - y0), Math.min(y1 + (y1 - y0), y));
  const segs: string[][] = [[]];
  xs.forEach((x, i) => { const y = ys[i]; if (Number.isFinite(y)) segs[segs.length - 1].push(`${s.sx(x)},${s.sy(clampY(y))}`); else if (segs[segs.length - 1].length) segs.push([]); });
  const roots: number[] = [];
  for (let i = 0; i < N; i++) {
    const ya = ys[i], yb = ys[i + 1];
    if (!Number.isFinite(ya) || !Number.isFinite(yb)) continue;
    if (ya === 0) roots.push(xs[i]);
    else if (ya * yb < 0) { let lo = xs[i], hi = xs[i + 1]; for (let j = 0; j < 40; j++) { const mid = (lo + hi) / 2; if (F(lo) * F(mid) <= 0) hi = mid; else lo = mid; } roots.push((lo + hi) / 2); }
  }
  const shade = str(p.shade, "none");
  return (
    <div className="space-y-3">
      <Svg W={W} H={H}>
        <Axes s={s} x0={0} y0={0} xLabel="x" yLabel="y" />
        {shade !== "none" && xs.map((x, i) => { const y = ys[i]; if (!Number.isFinite(y) || (shade === "below0" ? y >= 0 : y <= 0)) return null; return <line key={i} x1={s.sx(x)} y1={s.sy(0)} x2={s.sx(x)} y2={s.sy(clampY(y))} stroke="var(--accent)" opacity="0.18" />; })}
        {segs.filter((g) => g.length > 1).map((g, i) => <polyline key={i} points={g.join(" ")} fill="none" stroke="var(--accent)" strokeWidth="2.5" />)}
        {F2 && <polyline points={xs.map((x) => `${s.sx(x)},${s.sy(clampY(F2(x)))}`).join(" ")} fill="none" stroke={COLORS.orange} strokeWidth="2.5" />}
        {p.mark_roots !== false && roots.map((r, i) => <circle key={i} cx={s.sx(r)} cy={s.sy(0)} r="4.5" fill="var(--warn)" />)}
        {typeof p.tangent_at === "number" && (() => { const t0 = p.tangent_at as number, h = 1e-4, m = (F(t0 + h) - F(t0 - h)) / (2 * h), y0t = F(t0); return <g><line x1={s.sx(x0)} y1={s.sy(clampY(y0t + m * (x0 - t0)))} x2={s.sx(x1)} y2={s.sy(clampY(y0t + m * (x1 - t0)))} stroke={COLORS.orange} strokeWidth="2" /><circle cx={s.sx(t0)} cy={s.sy(y0t)} r="5" fill={COLORS.orange} /><text x={s.sx(t0) + 6} y={s.sy(y0t) - 8} fontSize="11" fill={COLORS.orange}>{L(lang, "ঢাল", "slope")} = {fmt(m, 2)}</text></g>; })()}
      </Svg>
      <Readouts items={[["f(x)", src.replace(/\*/g, "·")], [L(lang, "মূল", "Roots"), roots.length ? roots.slice(0, 6).map((r) => fmt(r, 2)).join(", ") : "–"]]} />
      {(usesA || usesK) && <div className="grid gap-2 sm:grid-cols-2">
        {usesA && <Slider label="a" value={a} min={-5} max={5} step={0.5} onChange={setA} />}
        {usesK && <Slider label="k" value={kk} min={-5} max={5} step={0.5} onChange={setK} />}
      </div>}
    </div>
  );
}

/** Number line with intervals like "(-inf,2]U[3,inf)" and marked points. */
export function NumberLine({ p, lang }: WProps) {
  const lo = num(p.min, -5), hi = num(p.max, 5);
  const parts = str(p.intervals, "").split(/U|∪/).map((x) => x.trim()).filter(Boolean).map((t) => {
    const m = t.match(/^([[(])\s*([^,]+)\s*,\s*([^\])]+)\s*([\])])$/);
    if (!m) return null;
    const v = (s: string) => (/^-?inf/.test(s.trim()) ? (s.trim().startsWith("-") ? -Infinity : Infinity) : Number(s));
    return { a: v(m[2]), b: v(m[3]), ac: m[1] === "[", bc: m[4] === "]" };
  }).filter(Boolean) as { a: number; b: number; ac: boolean; bc: boolean }[];
  const W = 320, H = 80, sx = (x: number) => 20 + ((Math.max(lo, Math.min(hi, x)) - lo) / (hi - lo)) * (W - 40);
  const ticks = Array.from({ length: Math.min(21, hi - lo + 1) }, (_, i) => lo + Math.round((i * (hi - lo)) / Math.min(20, hi - lo)));
  const points = (Array.isArray(p.points) ? p.points : []) as number[];
  return (
    <div className="space-y-2">
      <Svg W={W} H={H}>
        <line x1={10} y1={45} x2={W - 10} y2={45} stroke="var(--muted)" />
        {ticks.map((t) => <g key={t}><line x1={sx(t)} y1={41} x2={sx(t)} y2={49} stroke="var(--muted)" /><text x={sx(t)} y={64} fontSize="9" fill="var(--muted)" textAnchor="middle">{t}</text></g>)}
        {parts.map((q, i) => (
          <g key={i}>
            <line x1={sx(q.a)} y1={45} x2={sx(q.b)} y2={45} stroke="var(--accent)" strokeWidth="5" strokeLinecap="round" />
            {Number.isFinite(q.a) && <circle cx={sx(q.a)} cy={45} r="5" fill={q.ac ? "var(--accent)" : "var(--surface-2)"} stroke="var(--accent)" strokeWidth="2" />}
            {Number.isFinite(q.b) && <circle cx={sx(q.b)} cy={45} r="5" fill={q.bc ? "var(--accent)" : "var(--surface-2)"} stroke="var(--accent)" strokeWidth="2" />}
            {!Number.isFinite(q.b) && <Arrow x1={W - 40} y1={45} x2={W - 12} y2={45} color="var(--accent)" />}
            {!Number.isFinite(q.a) && <Arrow x1={40} y1={45} x2={12} y2={45} color="var(--accent)" />}
          </g>
        ))}
        {points.map((x, i) => <circle key={`p${i}`} cx={sx(x)} cy={45} r="4" fill="var(--warn)" />)}
      </Svg>
      <p className="text-xs text-muted">{L(lang, "ভরাট বিন্দু = অন্তর্ভুক্ত [ ], ফাঁকা বিন্দু = বাদ ( )", "Filled dot = included [ ], open dot = excluded ( )")}</p>
    </div>
  );
}

/** Two vectors on a grid: sum, difference, or components. */
export function Vector2D({ p, lang }: WProps) {
  const op = str(p.op, "add");
  const [ax, setAx] = useState(num(p.ax, 3));
  const [ay, setAy] = useState(num(p.ay, 4));
  const [bx, setBx] = useState(num(p.bx, 2));
  const [by, setBy] = useState(num(p.by, -1));
  const rx = op === "sub" ? ax - bx : ax + bx, ry = op === "sub" ? ay - by : ay + by;
  const span = Math.max(6, ...[ax, ay, bx, by, rx, ry].map(Math.abs)) + 1;
  const W = 300, H = 300;
  const s = scale(-span, span, -span, span, W, H, 16);
  const o = { x: s.sx(0), y: s.sy(0) };
  return (
    <div className="space-y-3">
      <Svg W={W} H={H}>
        {Array.from({ length: 2 * span + 1 }, (_, i) => i - span).map((g) => <g key={g} stroke="var(--border)" strokeWidth="0.5"><line x1={s.sx(g)} y1={s.sy(-span)} x2={s.sx(g)} y2={s.sy(span)} /><line x1={s.sx(-span)} y1={s.sy(g)} x2={s.sx(span)} y2={s.sy(g)} /></g>)}
        <Axes s={s} x0={0} y0={0} xLabel="x" yLabel="y" />
        <Arrow x1={o.x} y1={o.y} x2={s.sx(ax)} y2={s.sy(ay)} color="var(--accent)" label="A" />
        {op === "components" ? (
          <>
            <Arrow x1={o.x} y1={o.y} x2={s.sx(ax)} y2={o.y} color={COLORS.field} label="Aₓ" dashed />
            <Arrow x1={s.sx(ax)} y1={o.y} x2={s.sx(ax)} y2={s.sy(ay)} color={COLORS.velocity} label="Aᵧ" dashed />
          </>
        ) : (
          <>
            <Arrow x1={s.sx(ax)} y1={s.sy(ay)} x2={s.sx(ax + (op === "sub" ? -bx : bx))} y2={s.sy(ay + (op === "sub" ? -by : by))} color="var(--subj-math)" label={op === "sub" ? "−B" : "B"} />
            <Arrow x1={o.x} y1={o.y} x2={s.sx(rx)} y2={s.sy(ry)} color={COLORS.orange} label={op === "sub" ? "A−B" : "A+B"} />
          </>
        )}
      </Svg>
      <Readouts items={op === "components"
        ? [["Aₓ", fmt(ax)], ["Aᵧ", fmt(ay)], ["|A|", fmt(Math.hypot(ax, ay), 2)], ["θ", `${fmt((Math.atan2(ay, ax) * 180) / Math.PI, 1)}°`]]
        : [[op === "sub" ? "A − B" : "A + B", `(${fmt(rx)}, ${fmt(ry)})`], [L(lang, "মান", "Size"), fmt(Math.hypot(rx, ry), 2)], ["A·B", fmt(ax * bx + ay * by)]]} />
      <div className="grid grid-cols-2 gap-2 sm:grid-cols-4">
        <Slider label="Aₓ" value={ax} min={-6} max={6} onChange={setAx} />
        <Slider label="Aᵧ" value={ay} min={-6} max={6} onChange={setAy} />
        {op !== "components" && <><Slider label="Bₓ" value={bx} min={-6} max={6} onChange={setBx} /><Slider label="Bᵧ" value={by} min={-6} max={6} onChange={setBy} /></>}
      </div>
    </div>
  );
}

/** Two sets A, B inside U: shade A∩B, A∪B, A−B or the complement of A. */
export function Venn({ p, lang }: WProps) {
  const [op, setOp] = useState(str(p.op, "and"));
  const id = useId().replace(/[^a-zA-Z0-9]/g, "");
  const W = 300, H = 180;
  const ops: [string, string][] = [["and", "A ∩ B"], ["or", "A ∪ B"], ["minus", "A − B"], ["notA", "Aᶜ"]];
  const fillA = <circle cx={120} cy={90} r={60} fill="var(--accent)" opacity="0.45" />;
  const fillB = <circle cx={180} cy={90} r={60} fill="var(--accent)" opacity="0.45" />;
  return (
    <div className="space-y-3">
      <Svg W={W} H={H}>
        <defs>
          <clipPath id={`vennA${id}`}><circle cx={120} cy={90} r={60} /></clipPath>
          <mask id={`vennNoB${id}`}><rect width={W} height={H} fill="#fff" /><circle cx={180} cy={90} r={60} fill="#000" /></mask>
          <mask id={`vennNoA${id}`}><rect width={W} height={H} fill="#fff" /><circle cx={120} cy={90} r={60} fill="#000" /></mask>
        </defs>
        <rect x={10} y={10} width={W - 20} height={H - 20} fill="none" stroke="var(--muted)" />
        {op === "and" && <g clipPath={`url(#vennA${id})`}>{fillB}</g>}
        {op === "or" && <g>{fillA}<g mask={`url(#vennNoA${id})`}>{fillB}</g></g>}
        {op === "minus" && <g mask={`url(#vennNoB${id})`}>{fillA}</g>}
        {op === "notA" && <rect x={10} y={10} width={W - 20} height={H - 20} fill="var(--accent)" opacity="0.45" mask={`url(#vennNoA${id})`} />}
        <circle cx={120} cy={90} r={60} fill="none" stroke="var(--text)" strokeWidth="2" />
        <circle cx={180} cy={90} r={60} fill="none" stroke="var(--text)" strokeWidth="2" />
        <text x={84} y={60} fontSize="13" fill="var(--text)">A</text><text x={208} y={60} fontSize="13" fill="var(--text)">B</text><text x={18} y={26} fontSize="11" fill="var(--muted)">U</text>
      </Svg>
      <div className="flex flex-wrap gap-1.5">{ops.map(([k, l]) => <button key={k} type="button" className="chip text-xs" data-active={op === k} onClick={() => setOp(k)}>{l}</button>)}</div>
      <p className="text-xs text-muted">{L(lang, "∩ = দুটোতেই, ∪ = যেকোনোটায়, A − B = A তে কিন্তু B তে নয়।", "∩ = in both, ∪ = in either, A − B = in A but not in B.")}</p>
    </div>
  );
}

/** Conics: ellipse x²/a² + y²/b² = 1, hyperbola x²/a² − y²/b² = 1, parabola y² = 4ax — with foci. */
export function Conic({ p, lang }: WProps) {
  const type = str(p.type, "ellipse");
  const [a, setA] = useState(num(p.a, 5));
  const [b, setB] = useState(num(p.b, 3));
  const W = 300, H = 240, span = 10;
  const s = scale(-span, span, -span * 0.8, span * 0.8, W, H, 16);
  const pts: string[] = [], pts2: string[] = [];
  let c = 0, e = 0, extra: [string, string][] = [];
  if (type === "ellipse") {
    c = Math.sqrt(Math.abs(a * a - b * b)); e = c / Math.max(a, b);
    for (let k = 0; k <= 120; k++) { const t = (2 * Math.PI * k) / 120; pts.push(`${s.sx(a * Math.cos(t))},${s.sy(b * Math.sin(t))}`); }
    extra = [["c² = a² − b²", fmt(c * c, 2)], ["e = c/a", fmt(e, 3)]];
  } else if (type === "hyperbola") {
    c = Math.sqrt(a * a + b * b); e = c / a;
    for (let k = -60; k <= 60; k++) { const t = k / 25; pts.push(`${s.sx(a * Math.cosh(t))},${s.sy(b * Math.sinh(t))}`); pts2.push(`${s.sx(-a * Math.cosh(t))},${s.sy(b * Math.sinh(t))}`); }
    extra = [["c² = a² + b²", fmt(c * c, 2)], ["e = c/a", fmt(e, 3)], [L(lang, "অসীমতট", "Asymptotes"), `y = ±${fmt(b / a, 2)}x`]];
  } else {
    c = a / 4;
    for (let k = -60; k <= 60; k++) { const y = (k / 60) * span * 0.8; pts.push(`${s.sx((y * y) / a)},${s.sy(y)}`); }
    extra = [["y² = " + fmt(a) + "x", ""], [L(lang, "ফোকাস", "Focus"), `(${fmt(a / 4, 2)}, 0)`], [L(lang, "দিকাক্ষ", "Directrix"), `x = ${fmt(-a / 4, 2)}`]];
  }
  const foci = type === "parabola" ? [[c, 0]] : type === "ellipse" && b > a ? [[0, c], [0, -c]] : [[c, 0], [-c, 0]];
  return (
    <div className="space-y-3">
      <Svg W={W} H={H}>
        <Axes s={s} x0={0} y0={0} xLabel="x" yLabel="y" />
        {type === "hyperbola" && [1, -1].map((m) => <line key={m} x1={s.sx(-span)} y1={s.sy((m * b * -span) / a)} x2={s.sx(span)} y2={s.sy((m * b * span) / a)} stroke="var(--muted)" strokeDasharray="4 4" />)}
        {type === "parabola" && <line x1={s.sx(-a / 4)} y1={s.sy(-span)} x2={s.sx(-a / 4)} y2={s.sy(span)} stroke="var(--muted)" strokeDasharray="4 4" />}
        <polyline points={pts.join(" ")} fill="none" stroke="var(--accent)" strokeWidth="2.5" />
        {pts2.length > 0 && <polyline points={pts2.join(" ")} fill="none" stroke="var(--accent)" strokeWidth="2.5" />}
        {foci.map(([fx, fy], i) => <circle key={i} cx={s.sx(fx)} cy={s.sy(fy)} r="4.5" fill="var(--warn)" />)}
      </Svg>
      <Readouts items={extra} />
      <div className="grid gap-2 sm:grid-cols-2">
        <Slider label={type === "parabola" ? "4a" : "a"} value={a} min={1} max={9} step={0.5} onChange={setA} />
        {type !== "parabola" && <Slider label="b" value={b} min={1} max={9} step={0.5} onChange={setB} />}
      </div>
    </div>
  );
}

/** Terms of an arithmetic or geometric sequence as bars, with the running sum. */
export function SequenceBars({ p, lang }: WProps) {
  const kind = str(p.kind, "arithmetic");
  const [a1, setA1] = useState(num(p.a1, 2));
  const [d, setD] = useState(num(p.d, kind === "geometric" ? 2 : 3));
  const [n, setN] = useState(num(p.n, 8));
  const terms = Array.from({ length: n }, (_, k) => (kind === "geometric" ? a1 * d ** k : a1 + k * d));
  const S = terms.reduce((x, y) => x + y, 0);
  const big = Math.max(1, ...terms.map(Math.abs));
  const W = 320, H = 170, bw = (W - 30) / n;
  return (
    <div className="space-y-3">
      <Svg W={W} H={H}>
        <line x1={15} y1={H / 2 + 50} x2={W - 10} y2={H / 2 + 50} stroke="var(--muted)" />
        {terms.map((t, k) => { const h = (Math.abs(t) / big) * 110; return <g key={k}><rect x={18 + k * bw} y={t >= 0 ? H / 2 + 50 - h : H / 2 + 50} width={bw - 4} height={h} fill="var(--accent)" opacity="0.8" /><text x={18 + k * bw + (bw - 4) / 2} y={H - 4} fontSize="9" fill="var(--muted)" textAnchor="middle">{fmt(t, 1)}</text></g>; })}
      </Svg>
      <Readouts items={[[kind === "geometric" ? "aₙ = a₁qⁿ⁻¹" : "aₙ = a₁ + (n−1)d", fmt(terms[n - 1], 2)], ["Sₙ", fmt(S, 2)]]} />
      <div className="grid gap-2 sm:grid-cols-3">
        <Slider label="a₁" value={a1} min={-5} max={10} onChange={setA1} />
        <Slider label={kind === "geometric" ? "q" : "d"} value={d} min={kind === "geometric" ? -3 : -5} max={kind === "geometric" ? 3 : 8} step={kind === "geometric" ? 0.5 : 1} onChange={setD} />
        <Slider label="n" value={n} min={3} max={12} onChange={setN} />
      </div>
      <p className="text-xs text-muted">{kind === "geometric" ? L(lang, "প্রতি ধাপে একই সংখ্যা দিয়ে গুণ।", "Each step multiplies by the same q.") : L(lang, "প্রতি ধাপে একই সংখ্যা যোগ।", "Each step adds the same d.")}</p>
    </div>
  );
}
