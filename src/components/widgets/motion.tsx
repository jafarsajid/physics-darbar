"use client";

import { useState } from "react";
import { Arrow, Axes, COLORS, EnergyBars, L, PlayBar, Readouts, Slider, Svg, fmt, num, rad, scale, str, useClock, type WProps } from "./kit";

const G = 10;

/** x–t / v–t / a–t graphs for uniform acceleration, with a moving time marker. */
export function MotionGraph({ p, lang }: WProps) {
  const [u, setU] = useState(num(p.u, 2));
  const [a, setA] = useState(num(p.a, 2));
  const tEnd = Math.max(1, num(p.t_end, 6));
  const mode = str(p.mode, "both");
  const clock = useClock(false, tEnd);
  const t = clock.t;
  const graphs = mode === "both" ? ["x-t", "v-t"] : [mode];
  const f = (g: string, x: number) => (g === "x-t" ? u * x + 0.5 * a * x * x : g === "v-t" ? u + a * x : a);
  const W = 300, H = 180;
  return (
    <div className="space-y-3">
      <div className={`grid gap-3 ${graphs.length > 1 ? "sm:grid-cols-2" : ""}`}>
        {graphs.map((g) => {
          const vals = Array.from({ length: 61 }, (_, i) => f(g, (tEnd * i) / 60));
          const lo = Math.min(0, ...vals), hi = Math.max(0.5, ...vals);
          const s = scale(0, tEnd, lo, hi + (hi - lo) * 0.08, W, H);
          const pts = vals.map((v, i) => `${s.sx((tEnd * i) / 60)},${s.sy(v)}`).join(" ");
          const area = g === "v-t" ? `${s.sx(0)},${s.sy(0)} ${vals.map((v, i) => (tEnd * i) / 60 <= t ? `${s.sx((tEnd * i) / 60)},${s.sy(v)}` : "").filter(Boolean).join(" ")} ${s.sx(t)},${s.sy(f(g, t))} ${s.sx(t)},${s.sy(0)}` : "";
          return (
            <div key={g}>
              <div className="mb-1 text-xs text-muted">{g === "x-t" ? L(lang, "সরণ–সময়", "Displacement–time") : g === "v-t" ? L(lang, "বেগ–সময় (ক্ষেত্রফল = সরণ)", "Velocity–time (area = displacement)") : L(lang, "ত্বরণ–সময়", "Acceleration–time")}</div>
              <Svg W={W} H={H}>
                <Axes s={s} x0={0} y0={0} xLabel="t (s)" yLabel={g === "x-t" ? "x (m)" : g === "v-t" ? "v (m/s)" : "a (m/s²)"} />
                {g === "v-t" && t > 0 && <polygon points={area} fill="var(--accent)" opacity="0.2" />}
                <polyline points={pts} fill="none" stroke={g === "x-t" ? COLORS.main : g === "v-t" ? COLORS.velocity : COLORS.accel} strokeWidth="2.5" />
                <circle cx={s.sx(t)} cy={s.sy(f(g, t))} r="5" fill="var(--text)" />
              </Svg>
            </div>
          );
        })}
      </div>
      <PlayBar clock={clock} lang={lang} />
      <Readouts items={[["x", `${fmt(f("x-t", t), 1)} m`], ["v", `${fmt(f("v-t", t), 1)} m/s`], ["a", `${fmt(a, 1)} m/s²`]]} />
      <div className="grid gap-2 sm:grid-cols-2">
        <Slider label="u" value={u} min={-10} max={20} step={0.5} unit=" m/s" onChange={(v) => { setU(v); clock.reset(); }} />
        <Slider label="a" value={a} min={-5} max={5} step={0.5} unit=" m/s²" onChange={(v) => { setA(v); clock.reset(); }} />
      </div>
    </div>
  );
}

/** Vertical motion under gravity: thrown up at v0 from height h0 (up = +). */
export function FreeFall({ p, lang }: WProps) {
  const [v0, setV0] = useState(num(p.v0, 0));
  const [h0, setH0] = useState(num(p.h0, 20));
  const g = num(p.g, G);
  const tHit = (v0 + Math.sqrt(v0 * v0 + 2 * g * Math.max(0, h0))) / g || 0;
  const clock = useClock(false, Math.max(0.1, tHit));
  const t = clock.t;
  const y = h0 + v0 * t - 0.5 * g * t * t, v = v0 - g * t;
  const top = h0 + (v0 > 0 ? (v0 * v0) / (2 * g) : 0);
  const W = 300, H = 230;
  const s = scale(0, 1, 0, Math.max(top, 1) * 1.1, W, H, 24);
  const m = 1, E = m * g * top;
  return (
    <div className="space-y-3">
      <div className="grid gap-3 sm:grid-cols-[1fr_1fr]">
        <Svg W={W} H={H}>
          <line x1={20} y1={s.sy(0)} x2={W - 20} y2={s.sy(0)} stroke="var(--muted)" strokeWidth="2" />
          <line x1={W / 2 - 40} y1={s.sy(top)} x2={W / 2 + 40} y2={s.sy(top)} stroke="var(--muted)" strokeDasharray="3 3" />
          <text x={W / 2 + 44} y={s.sy(top) + 4} fontSize="10" fill="var(--muted)">{L(lang, "সর্বোচ্চ", "top")} {fmt(top, 1)} m</text>
          <circle cx={W / 2} cy={s.sy(Math.max(0, y))} r="9" fill="var(--accent)" />
          <Arrow x1={W / 2 + 16} y1={s.sy(Math.max(0, y))} x2={W / 2 + 16} y2={s.sy(Math.max(0, y)) - v * 3} color={COLORS.velocity} label="v" />
        </Svg>
        <div className="space-y-2">
          <Readouts items={[["h", `${fmt(Math.max(0, y), 1)} m`], ["v", `${fmt(v, 1)} m/s`], [L(lang, "মাটিতে", "lands"), `${fmt(tHit, 2)} s`]]} />
          <EnergyBars ke={0.5 * m * v * v} pe={m * g * Math.max(0, y)} total={E || 1} lang={lang} />
          <p className="text-xs text-muted">{L(lang, "১ kg বস্তু ধরে শক্তি দেখানো হয়েছে।", "Energy shown for a 1 kg body.")}</p>
        </div>
      </div>
      <PlayBar clock={clock} lang={lang} />
      <div className="grid gap-2 sm:grid-cols-2">
        <Slider label={L(lang, "আদিবেগ (উপরে +)", "v₀ (up +)")} value={v0} min={-20} max={30} unit=" m/s" onChange={(x) => { setV0(x); clock.reset(); }} />
        <Slider label={L(lang, "উচ্চতা", "Height")} value={h0} min={0} max={80} unit=" m" onChange={(x) => { setH0(x); clock.reset(); }} />
      </div>
    </div>
  );
}

/** Projectile from height h0 with speed v0 at an angle; trace + velocity components. */
export function Projectile({ p, lang }: WProps) {
  const [v0, setV0] = useState(num(p.v0, 20));
  const [ang, setAng] = useState(num(p.angle, 45));
  const [h0, setH0] = useState(num(p.h0, 0));
  const ux = v0 * Math.cos(rad(ang)), uy = v0 * Math.sin(rad(ang));
  const T = (uy + Math.sqrt(uy * uy + 2 * G * h0)) / G || 0;
  const R = ux * T, Hm = h0 + (uy > 0 ? (uy * uy) / (2 * G) : 0);
  const clock = useClock(false, Math.max(0.1, T));
  const t = clock.t;
  const x = ux * t, y = h0 + uy * t - 0.5 * G * t * t, vy = uy - G * t;
  const W = 320, H = 210;
  const span = Math.max(R, Hm, 5) * 1.1;
  const s = scale(0, span, 0, span * (H - 56) / (W - 56), W, H);
  const path = Array.from({ length: 61 }, (_, i) => { const tt = (T * i) / 60; return `${s.sx(ux * tt)},${s.sy(h0 + uy * tt - 0.5 * G * tt * tt)}`; }).join(" ");
  return (
    <div className="space-y-3">
      <Svg W={W} H={H}>
        <Axes s={s} x0={0} y0={0} xLabel="x (m)" yLabel="y (m)" />
        {h0 > 0 && <rect x={s.sx(0) - 14} y={s.sy(h0)} width="14" height={s.sy(0) - s.sy(h0)} fill="var(--border)" />}
        <polyline points={path} fill="none" stroke="var(--muted)" strokeDasharray="4 4" />
        <circle cx={s.sx(x)} cy={s.sy(Math.max(0, y))} r="7" fill="var(--accent)" />
        <Arrow x1={s.sx(x)} y1={s.sy(Math.max(0, y))} x2={s.sx(x) + ux * 2.2} y2={s.sy(Math.max(0, y))} color={COLORS.orange} label="vₓ" />
        <Arrow x1={s.sx(x)} y1={s.sy(Math.max(0, y))} x2={s.sx(x)} y2={s.sy(Math.max(0, y)) - vy * 2.2} color={COLORS.velocity} label="vᵧ" />
      </Svg>
      <PlayBar clock={clock} lang={lang} />
      <Readouts items={[[L(lang, "সময়", "Time"), `${fmt(T, 2)} s`], [L(lang, "পাল্লা", "Range"), `${fmt(R, 1)} m`], [L(lang, "সর্বোচ্চ উচ্চতা", "Max height"), `${fmt(Hm, 1)} m`], ["vₓ", `${fmt(ux, 1)} m/s`], ["vᵧ", `${fmt(vy, 1)} m/s`]]} />
      <div className="grid gap-2 sm:grid-cols-3">
        <Slider label="v₀" value={v0} min={1} max={40} unit=" m/s" onChange={(v) => { setV0(v); clock.reset(); }} />
        <Slider label="θ" value={ang} min={-30} max={90} unit="°" onChange={(v) => { setAng(v); clock.reset(); }} />
        <Slider label="h₀" value={h0} min={0} max={60} unit=" m" onChange={(v) => { setH0(v); clock.reset(); }} />
      </div>
    </div>
  );
}

/** A body on a bowl, a ramp or a drop: watch PE turn into KE (and friction losses). */
export function EnergyRamp({ p, lang }: WProps) {
  const track = str(p.track, "bowl");
  const [h, setH] = useState(num(p.h, 5));
  const [mu, setMu] = useState(num(p.mu, 0));
  const m = num(p.m, 1);
  const ang = num(p.angle, 30);
  const clock = useClock(false, track === "bowl" ? 30 : 6);
  const t = clock.t;
  const E = m * G * h;
  let y = 0, lost = 0, xFrac = 0;
  if (track === "bowl") {
    // amplitude decays a little each swing when there is friction
    const period = 2.2;
    const amp = Math.exp(-mu * 3 * (t / period));
    const phase = Math.cos((2 * Math.PI * t) / period);
    xFrac = phase * amp; y = h * xFrac * xFrac;
    lost = E - m * G * h * amp * amp;
  } else if (track === "ramp") {
    const L0 = h / Math.sin(rad(ang));
    const a = Math.max(0, G * (Math.sin(rad(ang)) - mu * Math.cos(rad(ang))));
    const s = Math.min(L0, 0.5 * a * t * t);
    y = h - s * Math.sin(rad(ang));
    lost = mu * m * G * Math.cos(rad(ang)) * s;
    xFrac = s / L0;
  } else {
    y = Math.max(0, h - 0.5 * G * t * t);
    xFrac = 1 - y / h;
  }
  const ke = Math.max(0, E - m * G * y - lost);
  const W = 300, H = 200;
  const sx = (fx: number) => 30 + ((fx + 1) / 2) * (W - 60);
  const sy = (yy: number) => H - 25 - (yy / Math.max(h, 0.1)) * (H - 50);
  let trackPath = "", bx = 0, by = 0;
  if (track === "bowl") {
    trackPath = Array.from({ length: 41 }, (_, i) => { const fx = -1 + i / 20; return `${sx(fx)},${sy(h * fx * fx)}`; }).join(" ");
    bx = sx(xFrac); by = sy(y);
  } else if (track === "ramp") {
    trackPath = `${sx(-1)},${sy(h)} ${sx(0.4)},${sy(0)} ${sx(1)},${sy(0)}`;
    bx = sx(-1 + 1.4 * xFrac); by = sy(y);
  } else {
    trackPath = `${sx(-0.2)},${sy(0)} ${sx(0.6)},${sy(0)}`;
    bx = sx(0.2); by = sy(y);
  }
  return (
    <div className="space-y-3">
      <div className="grid gap-3 sm:grid-cols-[3fr_2fr]">
        <Svg W={W} H={H}>
          <polyline points={trackPath} fill="none" stroke="var(--muted)" strokeWidth="3" />
          <circle cx={bx} cy={by - 8} r="8" fill="var(--accent)" />
          <text x={W - 8} y={14} fontSize="10" fill="var(--muted)" textAnchor="end">h = {fmt(h, 1)} m</text>
        </Svg>
        <div className="space-y-2">
          <EnergyBars ke={ke} pe={m * G * y} lost={lost} total={E} lang={lang} />
          <Readouts items={[[L(lang, "মোট", "Total"), `${fmt(E, 1)} J`], ["v", `${fmt(Math.sqrt((2 * ke) / m), 1)} m/s`]]} />
        </div>
      </div>
      <PlayBar clock={clock} lang={lang} />
      <div className="grid gap-2 sm:grid-cols-2">
        <Slider label="h" value={h} min={1} max={20} unit=" m" onChange={(v) => { setH(v); clock.reset(); }} />
        {track !== "drop" && <Slider label="μ" value={mu} min={0} max={0.5} step={0.05} onChange={(v) => { setMu(v); clock.reset(); }} />}
      </div>
    </div>
  );
}
