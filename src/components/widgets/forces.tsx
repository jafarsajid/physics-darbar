"use client";

import { useState } from "react";
import { Arrow, Axes, COLORS, L, PlayBar, Readouts, Slider, Svg, fmt, num, rad, scale, str, useClock, type WProps } from "./kit";

const G = 10;
type F = { name: string; fx: number; fy: number; color: string };

function solve(scene: string, q: { m: number; m2: number; mu: number; angle: number; F: number; a: number }) {
  const { m, m2, mu, angle: th, F: Fp, a: ap } = q;
  const W = m * G;
  const forces: F[] = [{ name: "mg", fx: 0, fy: -W, color: COLORS.force }];
  const notes: string[] = [];
  let a = 0;
  const s = Math.sin(rad(th)), c = Math.cos(rad(th));
  switch (scene) {
    case "hanging": case "lift": {
      const up = m * (G + ap);
      forces.push({ name: scene === "lift" ? "N" : "T", fx: 0, fy: up, color: COLORS.field });
      a = ap;
      notes.push(`${scene === "lift" ? "N" : "T"} = m(g + a) = ${fmt(m)}×(${G} + ${fmt(ap)}) = ${fmt(up)} N`);
      break;
    }
    case "incline": {
      const along = W * s, perp = W * c, fmax = mu * perp, slides = along > fmax + 1e-9, f = slides ? fmax : along;
      forces.push({ name: "N", fx: -perp * s, fy: perp * c, color: COLORS.field });
      if (f > 0) forces.push({ name: "f", fx: f * c, fy: f * s, color: COLORS.magenta });
      a = slides ? (along - fmax) / m : 0;
      notes.push(`mg sin θ = ${fmt(along)} N, N = mg cos θ = ${fmt(perp)} N`);
      notes.push(slides ? `a = (mg sin θ − μN)/m = ${fmt(a)} m/s²` : `at rest: f = mg sin θ = ${fmt(along)} N`);
      break;
    }
    case "box-pull": {
      const Fx = Fp * c, Fy = Fp * s, N = Math.max(0, W - Fy), fmax = mu * N, moves = Fx > fmax + 1e-9, f = moves ? fmax : Fx;
      forces.push({ name: "F", fx: Fx, fy: Fy, color: COLORS.main }, { name: "N", fx: 0, fy: N, color: COLORS.field });
      if (f > 0) forces.push({ name: "f", fx: -f, fy: 0, color: COLORS.magenta });
      a = moves ? (Fx - fmax) / m : 0;
      notes.push(`N = mg − F sin θ = ${fmt(N)} N`);
      notes.push(moves ? `a = (F cos θ − μN)/m = ${fmt(a)} m/s²` : "static friction balances F cos θ");
      break;
    }
    case "pulley": {
      const fr = mu * W;
      a = Math.max(0, (m2 * G - fr) / (m + m2));
      const T = m2 * (G - a);
      forces.push({ name: "N", fx: 0, fy: W, color: COLORS.field }, { name: "T", fx: T, fy: 0, color: COLORS.velocity });
      if (fr > 0) forces.push({ name: "f", fx: -Math.min(fr, T), fy: 0, color: COLORS.magenta });
      notes.push(`a = (m₂g − μmg)/(m + m₂) = ${fmt(a)} m/s²`, `T = m₂(g − a) = ${fmt(T)} N`);
      break;
    }
    case "two-blocks": {
      a = Fp / (m + m2);
      forces.push({ name: "N", fx: 0, fy: W, color: COLORS.field }, { name: "F", fx: Fp, fy: 0, color: COLORS.main }, { name: "P", fx: -m2 * a, fy: 0, color: COLORS.velocity });
      notes.push(`a = F/(m + m₂) = ${fmt(a)} m/s²; P = m₂a = ${fmt(m2 * a)} N`);
      break;
    }
    default: // book-on-table
      forces.push({ name: "N", fx: 0, fy: W, color: COLORS.field });
      notes.push(`N = mg = ${fmt(W)} N`);
  }
  return { forces, notes, a };
}

/** Free-body diagrams for common scenes; arrows drawn to scale. */
export function ForceDiagram({ p }: WProps) {
  const scene = str(p.scene, "book-on-table");
  const show = str(p.show, "forces");
  const [m, setM] = useState(num(p.m, 2));
  const [angle, setAngle] = useState(num(p.angle, 30));
  const [mu, setMu] = useState(num(p.mu, 0));
  const [Fp, setF] = useState(num(p.F, 20));
  const [ap, setA] = useState(num(p.a, 0));
  const m2 = num(p.m2, 3);
  const { forces, notes, a } = solve(scene, { m, m2, mu, angle, F: Fp, a: ap });
  const W = 320, H = 240, cx = 150, cy = 120;
  const big = Math.max(...forces.map((f) => Math.hypot(f.fx, f.fy)), 1);
  const k = 80 / big;
  const tilt = scene === "incline" ? -angle : 0;
  const net = forces.reduce((acc, f) => ({ x: acc.x + f.fx, y: acc.y + f.fy }), { x: 0, y: 0 });
  return (
    <div className="space-y-3">
      <Svg W={W} H={H}>
        {scene === "incline" && (() => { const tn = Math.tan(rad(angle)), base = cy + 18 + 130 * tn; return <polygon points={`20,${base} 300,${base - 280 * tn} 300,${base}`} fill="var(--border)" opacity="0.6" />; })()}
        {(scene === "book-on-table" || scene === "box-pull" || scene === "pulley" || scene === "two-blocks") && <line x1={10} y1={cy + 18} x2={W - 10} y2={cy + 18} stroke="var(--muted)" strokeWidth="3" />}
        {scene === "hanging" && <line x1={cx} y1={8} x2={cx} y2={cy - 18} stroke="var(--muted)" strokeWidth="2" />}
        {scene === "lift" && <rect x={cx - 50} y={cy - 70} width="100" height="90" fill="none" stroke="var(--muted)" strokeDasharray="5 4" />}
        <rect x={cx - 18} y={cy - 18} width="36" height="36" rx="4" fill="var(--accent)" opacity="0.85" transform={`rotate(${tilt} ${cx} ${cy})`} />
        {scene === "two-blocks" && <rect x={cx + 18} y={cy - 14} width="30" height="32" rx="4" fill="var(--subj-math)" opacity="0.7" />}
        {scene === "pulley" && (<g><circle cx={W - 40} cy={cy + 18} r="10" fill="none" stroke="var(--muted)" /><line x1={cx + 18} y1={cy} x2={W - 40} y2={cy + 8} stroke="var(--muted)" /><rect x={W - 52} y={cy + 50} width="24" height="28" fill="var(--subj-math)" opacity="0.7" /></g>)}
        {(show === "resultant" ? [{ name: "ΣF", fx: net.x, fy: net.y, color: "var(--text)" }] : forces).map((f, i) => (
          <Arrow key={i} x1={cx} y1={cy} x2={cx + f.fx * k} y2={cy - f.fy * k} color={f.color} label={f.name} />
        ))}
        {show === "components" && scene === "incline" && (
          <g>
            <Arrow x1={cx} y1={cy} x2={cx - m * G * Math.sin(rad(angle)) * Math.cos(rad(angle)) * k} y2={cy + m * G * Math.sin(rad(angle)) * Math.sin(rad(angle)) * k} color={COLORS.force} label="mg sinθ" dashed width={1.5} />
            <Arrow x1={cx} y1={cy} x2={cx + m * G * Math.cos(rad(angle)) * Math.sin(rad(angle)) * k} y2={cy + m * G * Math.cos(rad(angle)) * Math.cos(rad(angle)) * k} color={COLORS.force} label="mg cosθ" dashed width={1.5} />
          </g>
        )}
      </Svg>
      <Readouts items={[...forces.map((f) => [f.name, `${fmt(Math.hypot(f.fx, f.fy), 1)} N`] as [string, string]), ["a", `${fmt(a, 2)} m/s²`]]} />
      <ul className="space-y-0.5 text-xs text-muted">{notes.map((n, i) => <li key={i}>{n}</li>)}</ul>
      <div className="grid gap-2 sm:grid-cols-3">
        <Slider label="m" value={m} min={0.5} max={10} step={0.5} unit=" kg" onChange={setM} />
        {(scene === "incline" || scene === "box-pull") && <Slider label="θ" value={angle} min={0} max={60} unit="°" onChange={setAngle} />}
        {(scene === "incline" || scene === "box-pull" || scene === "pulley") && <Slider label="μ" value={mu} min={0} max={1} step={0.05} onChange={setMu} />}
        {(scene === "box-pull" || scene === "two-blocks") && <Slider label="F" value={Fp} min={0} max={60} unit=" N" onChange={setF} />}
        {(scene === "lift" || scene === "hanging") && <Slider label="a (↑ +)" value={ap} min={-8} max={8} step={0.5} unit=" m/s²" onChange={setA} />}
      </div>
    </div>
  );
}

/** Two carts collide (elastic / sticky) or push apart (explosion); momentum bars before and after. */
export function Collision({ p, lang }: WProps) {
  const type = str(p.type, "inelastic");
  const [m1, setM1] = useState(num(p.m1, 2));
  const [v1, setV1] = useState(num(p.v1, 4));
  const [m2, setM2] = useState(num(p.m2, 2));
  const v2 = num(p.v2, 0);
  let a1 = 0, a2 = 0;
  if (type === "elastic") { a1 = ((m1 - m2) * v1 + 2 * m2 * v2) / (m1 + m2); a2 = ((m2 - m1) * v2 + 2 * m1 * v1) / (m1 + m2); }
  else if (type === "explosion") { a1 = -Math.abs(v1); a2 = (m1 * Math.abs(v1)) / m2; }
  else { a1 = a2 = (m1 * v1 + m2 * v2) / (m1 + m2); }
  const clock = useClock(false, 4);
  const t = clock.t;
  const W = 320, H = 120;
  const meet = type === "explosion" ? 0 : 1.5;
  const x1 = type === "explosion" ? 150 + a1 * t * 14 - 22 : t < meet ? 60 + v1 * t * 14 : 60 + v1 * meet * 14 + a1 * (t - meet) * 14;
  const x2c = type === "explosion" ? 150 + a2 * t * 14 + 22 : t < meet ? 60 + v1 * meet * 14 + 44 + v2 * (t - meet) * 14 : 60 + v1 * meet * 14 + 44 + a2 * (t - meet) * 14;
  const KEb = 0.5 * m1 * v1 * v1 + 0.5 * m2 * v2 * v2, KEa = 0.5 * m1 * a1 * a1 + 0.5 * m2 * a2 * a2;
  const after = t >= meet;
  return (
    <div className="space-y-3">
      <Svg W={W} H={H}>
        <line x1={0} y1={90} x2={W} y2={90} stroke="var(--muted)" strokeWidth="2" />
        <rect x={Math.min(Math.max(x1 - 20, -40), W)} y={58} width={40} height={30} rx="4" fill="var(--accent)" />
        <rect x={Math.min(Math.max(x2c - 20, -40), W)} y={58} width={40} height={30} rx="4" fill="var(--subj-math)" />
        <text x={Math.max(x1 - 14, 0)} y={52} fontSize="10" fill="var(--text)">{fmt(m1)} kg</text>
        <text x={Math.max(x2c - 14, 0)} y={52} fontSize="10" fill="var(--text)">{fmt(m2)} kg</text>
      </Svg>
      <PlayBar clock={clock} lang={lang} />
      <MomentumBars rows={[
        [L(lang, "আগে", "before"), type === "explosion" ? 0 : m1 * v1, type === "explosion" ? 0 : m2 * v2],
        [L(lang, "পরে", "after"), m1 * a1, m2 * a2],
      ]} />
      <Readouts items={[
        [L(lang, "আগে p", "p before"), `${fmt(m1 * (type === "explosion" ? 0 : v1) + m2 * (type === "explosion" ? 0 : v2), 1)} kg·m/s`],
        [L(lang, "পরে p", "p after"), `${fmt(m1 * a1 + m2 * a2, 1)} kg·m/s`],
        ["v₁′", `${fmt(a1, 2)} m/s`], ["v₂′", `${fmt(a2, 2)} m/s`],
        [L(lang, "KE আগে → পরে", "KE before → after"), `${fmt(type === "explosion" ? 0 : KEb, 1)} → ${fmt(KEa, 1)} J`],
      ]} />
      {after && <p className="text-xs text-muted">{type === "inelastic" ? L(lang, "একসাথে লেগে যায়: ভরবেগ সংরক্ষিত, গতিশক্তি কমে।", "They stick: momentum kept, kinetic energy lost.") : type === "elastic" ? L(lang, "স্থিতিস্থাপক: ভরবেগ আর গতিশক্তি দুটোই সংরক্ষিত।", "Elastic: both momentum and kinetic energy kept.") : L(lang, "বিস্ফোরণ: শুরুতে মোট ভরবেগ 0, পরেও 0।", "Explosion: total momentum 0 before and after.")}</p>}
      <div className="grid gap-2 sm:grid-cols-3">
        <Slider label="m₁" value={m1} min={0.5} max={10} step={0.5} unit=" kg" onChange={(v) => { setM1(v); clock.reset(); }} />
        <Slider label={type === "explosion" ? "|v₁′|" : "v₁"} value={v1} min={0} max={10} step={0.5} unit=" m/s" onChange={(v) => { setV1(v); clock.reset(); }} />
        <Slider label="m₂" value={m2} min={0.5} max={10} step={0.5} unit=" kg" onChange={(v) => { setM2(v); clock.reset(); }} />
      </div>
    </div>
  );
}

/** Force–time graph: impulse = area, Δv = impulse / m. */
export function ForceTime({ p, lang }: WProps) {
  const shape = str(p.shape, "constant");
  const [F, setF] = useState(num(p.F, 10));
  const [t, setT] = useState(num(p.t, 2));
  const m = num(p.m, 2), u = num(p.u, 0);
  const area = shape === "constant" ? F * t : shape === "triangle" ? 0.5 * F * t : 0.75 * F * t;
  const pts = shape === "constant" ? [[0, 0], [0, F], [t, F], [t, 0]] : shape === "triangle" ? [[0, 0], [t / 2, F], [t, 0]] : [[0, 0], [t / 4, F], [(3 * t) / 4, F], [t, 0]];
  const W = 300, H = 190;
  const s = scale(0, t * 1.15, 0, F * 1.2, W, H);
  return (
    <div className="space-y-3">
      <Svg W={W} H={H}>
        <Axes s={s} x0={0} y0={0} xLabel="t (s)" yLabel="F (N)" />
        <polygon points={pts.map(([x, y]) => `${s.sx(x)},${s.sy(y)}`).join(" ")} fill="var(--accent)" opacity="0.25" stroke="var(--accent)" strokeWidth="2.5" />
        <text x={s.sx(t / 2)} y={s.sy(F / 3)} fontSize="12" fill="var(--text)" textAnchor="middle">{L(lang, "ক্ষেত্রফল", "area")} = {fmt(area, 1)} N·s</text>
      </Svg>
      <Readouts items={[[L(lang, "ঘাত", "Impulse"), `${fmt(area, 1)} N·s`], ["Δv = J/m", `${fmt(area / m, 2)} m/s`], ["v", `${fmt(u + area / m, 2)} m/s`]]} />
      <div className="grid gap-2 sm:grid-cols-2">
        <Slider label="F" value={F} min={1} max={50} unit=" N" onChange={setF} />
        <Slider label="t" value={t} min={0.5} max={10} step={0.5} unit=" s" onChange={setT} />
      </div>
    </div>
  );
}

/** Uniform circular motion: velocity along the tangent, acceleration/force to the centre. */
export function CircularMotion({ p, lang }: WProps) {
  const [r, setR] = useState(num(p.r, 1));
  const [v, setV] = useState(num(p.v, 4));
  const m = num(p.m, 1);
  const show = str(p.show, "vectors");
  const clock = useClock(true, Infinity);
  const w = v / r, th = w * clock.t * 0.6;
  const W = 300, H = 240, cx = 150, cy = 120, R = 85;
  const px = cx + R * Math.cos(th), py = cy - R * Math.sin(th);
  const ac = (v * v) / r;
  return (
    <div className="space-y-3">
      <Svg W={W} H={H}>
        <circle cx={cx} cy={cy} r={R} fill="none" stroke="var(--muted)" strokeDasharray="4 4" />
        <circle cx={cx} cy={cy} r="3" fill="var(--muted)" />
        <line x1={cx} y1={cy} x2={px} y2={py} stroke="var(--border)" />
        <circle cx={px} cy={py} r="8" fill="var(--accent)" />
        <Arrow x1={px} y1={py} x2={px - Math.sin(th) * 50} y2={py - Math.cos(th) * 50} color={COLORS.cyan} label="v" />
        <Arrow x1={px} y1={py} x2={px + (cx - px) * 0.5} y2={py + (cy - py) * 0.5} color={COLORS.magenta} label={show === "forces" ? "F" : "a"} />
      </Svg>
      <PlayBar clock={clock} lang={lang} />
      <Readouts items={[["a = v²/r", `${fmt(ac, 2)} m/s²`], ["F = mv²/r", `${fmt(m * ac, 2)} N`], ["ω = v/r", `${fmt(w, 2)} rad/s`], ["T = 2πr/v", `${fmt((2 * Math.PI * r) / v, 2)} s`]]} />
      <p className="text-xs text-muted">{L(lang, "গতি সমান, কিন্তু দিক বদলায় — তাই কেন্দ্রমুখী ত্বরণ আছে।", "Constant speed, changing direction — so there is a centripetal acceleration.")}</p>
      <div className="grid gap-2 sm:grid-cols-2">
        <Slider label="r" value={r} min={0.5} max={10} step={0.5} unit=" m" onChange={setR} />
        <Slider label="v" value={v} min={1} max={20} unit=" m/s" onChange={setV} />
      </div>
    </div>
  );
}

/** Gravity: the pull between two masses (F ∝ m₁m₂/dⁿ), or two circular orbits (T² ∝ r³). */
export function Orbit({ p, lang }: WProps) {
  const mode = str(p.mode, "force");
  const [d, setD] = useState(num(p.d, 2));
  const [m1, setM1] = useState(num(p.m1, 1));
  const [m2, setM2] = useState(num(p.m2, 1));
  const pw = num(p.power, 2);
  const [r1, setR1] = useState(num(p.r1, 1));
  const [r2, setR2] = useState(num(p.r2, 4));
  const clock = useClock(mode === "orbits", Infinity);
  const W = 320, H = 220;
  if (mode === "orbits") {
    const big = Math.max(r1, r2), k = 95 / big, cx = 160, cy = 110;
    const T1 = r1 ** 1.5, T2 = r2 ** 1.5;
    const a1 = (2 * Math.PI * clock.t) / (T1 * 2), a2 = (2 * Math.PI * clock.t) / (T2 * 2);
    return (
      <div className="space-y-3">
        <Svg W={W} H={H}>
          <circle cx={cx} cy={cy} r="12" fill="var(--warn)" />
          {[[r1, a1, "var(--accent)"], [r2, a2, "var(--subj-math)"]].map(([r, a, c], i) => (
            <g key={i}><circle cx={cx} cy={cy} r={(r as number) * k} fill="none" stroke="var(--muted)" strokeDasharray="3 4" />
              <circle cx={cx + (r as number) * k * Math.cos(a as number)} cy={cy - (r as number) * k * Math.sin(a as number)} r="6" fill={c as string} /></g>
          ))}
        </Svg>
        <PlayBar clock={clock} lang={lang} />
        <Readouts items={[["r₂/r₁", fmt(r2 / r1, 2)], ["T₂/T₁ = (r₂/r₁)^1.5", fmt(T2 / T1, 2)], ["v₂/v₁ = √(r₁/r₂)", fmt(Math.sqrt(r1 / r2), 2)], ["g₂/g₁ = (r₁/r₂)²", fmt((r1 / r2) ** 2, 3)]]} />
        <div className="grid gap-2 sm:grid-cols-2">
          <Slider label="r₁" value={r1} min={1} max={9} step={0.5} onChange={setR1} />
          <Slider label="r₂" value={r2} min={1} max={9} step={0.5} onChange={setR2} />
        </div>
      </div>
    );
  }
  const F = (m1 * m2) / d ** pw, F0 = 1 / 2 ** pw;
  const gap = 30 + d * 25, cx = 160;
  const len = Math.min(70, 25 * (F / F0) ** 0.5);
  return (
    <div className="space-y-3">
      <Svg W={W} H={H}>
        <circle cx={cx - gap / 2} cy={110} r={8 + m1 * 3} fill="var(--accent)" />
        <circle cx={cx + gap / 2} cy={110} r={8 + m2 * 3} fill="var(--subj-math)" />
        <Arrow x1={cx - gap / 2} y1={110} x2={cx - gap / 2 + len} y2={110} color={COLORS.force} label="F" />
        <Arrow x1={cx + gap / 2} y1={110} x2={cx + gap / 2 - len} y2={110} color={COLORS.force} />
        <text x={cx} y={190} fontSize="11" fill="var(--muted)" textAnchor="middle">d = {fmt(d, 1)}</text>
      </Svg>
      <Readouts items={[[L(lang, "বল (আদি বলের তুলনায়)", "Force (× starting force)"), `${fmt(F / ((num(p.m1, 1) * num(p.m2, 1)) / num(p.d, 2) ** pw), 3)} ×`], ["F ∝ m₁m₂/d²", ""]]} />
      <div className="grid gap-2 sm:grid-cols-3">
        <Slider label="m₁" value={m1} min={1} max={5} onChange={setM1} />
        <Slider label="m₂" value={m2} min={1} max={5} onChange={setM2} />
        <Slider label="d" value={d} min={1} max={8} step={0.5} onChange={setD} />
      </div>
    </div>
  );
}

/** Momentum of each cart as coloured bar pieces; the total is the same before and after. */
function MomentumBars({ rows }: { rows: [string, number, number][] }) {
  const big = Math.max(1, ...rows.flatMap(([, a, b]) => [Math.abs(a) + Math.abs(b)]));
  const W = 320, k = 120 / big, mid = 170;
  return (
    <svg viewBox={`0 0 ${W} ${rows.length * 26 + 6}`} className="w-full">
      <line x1={mid} y1={0} x2={mid} y2={rows.length * 26 + 6} stroke="var(--muted)" />
      {rows.map(([label, p1, p2], i) => {
        const y = 6 + i * 26;
        const x1 = p1 >= 0 ? mid : mid + p1 * k, w1 = Math.abs(p1) * k;
        const start2 = p2 >= 0 ? (p1 >= 0 ? mid + w1 : mid) : (p1 < 0 ? mid - w1 + p2 * k : mid + p2 * k);
        return (
          <g key={i}>
            <text x={4} y={y + 13} fontSize="10" fill="var(--muted)">{label}</text>
            <rect x={x1} y={y} width={w1} height="16" fill="var(--accent)" />
            <rect x={start2} y={y} width={Math.abs(p2) * k} height="16" fill="var(--subj-math)" />
            <text x={W - 4} y={y + 13} fontSize="10" fill="var(--text)" textAnchor="end">Σp = {fmt(p1 + p2, 1)}</text>
          </g>
        );
      })}
    </svg>
  );
}
