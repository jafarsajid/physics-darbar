"use client";

import { useState } from "react";
import { Arrow, COLORS, EnergyBars, L, PlayBar, Readouts, Slider, Svg, fmt, num, str, useClock, type WProps } from "./kit";

const G = 10;

/** Simple harmonic motion: a mass on a spring, or a pendulum. */
export function Shm({ p, lang }: WProps) {
  const system = str(p.system, "spring");
  const [A, setA] = useState(num(p.A, 0.2));
  const [k, setK] = useState(num(p.k, 20));
  const [m, setM] = useState(num(p.m, 0.5));
  const [Lp, setLp] = useState(num(p.L, 1));
  const clock = useClock(true, Infinity);
  const t = clock.t;
  const w = system === "pendulum" ? Math.sqrt(G / Lp) : Math.sqrt(k / m);
  const T = (2 * Math.PI) / w;
  const x = A * Math.cos(w * t), v = -A * w * Math.sin(w * t);
  const W = 320, H = 210;
  let scene: React.ReactNode;
  let ke = 0, pe = 0, E = 1;
  if (system === "pendulum") {
    const th = x / Lp; // small-angle: arc / length
    const px = 160 + 150 * Math.sin(th) * 1.0, py = 20 + 150 * Math.cos(th);
    E = 0.5 * m * (A * w) ** 2; ke = 0.5 * m * v * v; pe = E - ke;
    scene = (<g>
      <line x1={110} y1={20} x2={210} y2={20} stroke="var(--muted)" strokeWidth="3" />
      <line x1={160} y1={20} x2={px} y2={py} stroke="var(--text)" strokeWidth="1.5" />
      <circle cx={px} cy={py} r="11" fill="var(--accent)" />
      <Arrow x1={px} y1={py} x2={px + v * 25} y2={py} color={COLORS.velocity} label="v" />
    </g>);
  } else {
    const cx = 160 + (x / Math.max(A, 0.01)) * 70;
    E = 0.5 * k * A * A; ke = 0.5 * m * v * v; pe = 0.5 * k * x * x;
    const coils = Array.from({ length: 13 }, (_, i) => `${20 + ((cx - 40) * i) / 12},${110 + (i === 0 || i === 12 ? 0 : i % 2 ? -12 : 12)}`).join(" ");
    scene = (<g>
      <line x1={18} y1={70} x2={18} y2={140} stroke="var(--muted)" strokeWidth="4" />
      <line x1={18} y1={135} x2={W - 10} y2={135} stroke="var(--muted)" strokeWidth="2" />
      <polyline points={coils} fill="none" stroke="var(--text)" strokeWidth="1.5" />
      <rect x={cx - 20} y={92} width="40" height="40" rx="4" fill="var(--accent)" />
      <line x1={160} y1={60} x2={160} y2={150} stroke="var(--muted)" strokeDasharray="3 3" />
      <text x={163} y={160} fontSize="10" fill="var(--muted)">x = 0</text>
      <Arrow x1={cx} y1={78} x2={cx + v * 40} y2={78} color={COLORS.velocity} label="v" />
    </g>);
  }
  return (
    <div className="space-y-3">
      <div className="grid gap-3 sm:grid-cols-[3fr_2fr]">
        <Svg W={W} H={H}>{scene}</Svg>
        <div className="space-y-2">
          <EnergyBars ke={ke} pe={pe} total={E} lang={lang} />
          <Readouts items={[["T", `${fmt(T, 2)} s`], ["x", `${fmt(x, 2)} m`], ["v", `${fmt(v, 2)} m/s`], ["vₘₐₓ = Aω", `${fmt(A * w, 2)} m/s`]]} />
        </div>
      </div>
      <PlayBar clock={clock} lang={lang} />
      <p className="text-xs text-muted">{system === "pendulum" ? "T = 2π√(L/g)" : "T = 2π√(m/k)"} — {L(lang, "বিস্তার বদলালে পর্যায়কাল বদলায় না।", "the period does not depend on the amplitude.")}</p>
      <div className="grid gap-2 sm:grid-cols-3">
        <Slider label="A" value={A} min={0.05} max={0.5} step={0.05} unit=" m" onChange={setA} />
        {system === "pendulum"
          ? <Slider label="L" value={Lp} min={0.25} max={4} step={0.25} unit=" m" onChange={setLp} />
          : <><Slider label="k" value={k} min={5} max={100} step={5} unit=" N/m" onChange={setK} /><Slider label="m" value={m} min={0.1} max={2} step={0.1} unit=" kg" onChange={setM} /></>}
      </div>
    </div>
  );
}

/** Travelling wave: the shape moves at v = fλ while each particle only oscillates. */
export function Wave({ p, lang }: WProps) {
  const type = str(p.type, "transverse");
  const [f, setF] = useState(num(p.f, 1));
  const [lam, setLam] = useState(num(p.lambda, 2));
  const A = num(p.A, 1);
  const clock = useClock(true, Infinity);
  const t = clock.t * 0.5;
  const W = 320, H = 170, span = 6;
  const sx = (x: number) => 10 + (x / span) * (W - 20);
  const k = (2 * Math.PI) / lam, w = 2 * Math.PI * f;
  const disp = (x: number) => A * Math.sin(k * x - w * t);
  const tracked = 2;
  return (
    <div className="space-y-3">
      <Svg W={W} H={H}>
        <line x1={0} y1={85} x2={W} y2={85} stroke="var(--border)" />
        {type === "transverse" ? (
          <>
            <polyline points={Array.from({ length: 121 }, (_, i) => { const x = (span * i) / 120; return `${sx(x)},${85 - disp(x) * 45}`; }).join(" ")} fill="none" stroke="var(--accent)" strokeWidth="2.5" />
            {Array.from({ length: 25 }, (_, i) => { const x = (span * i) / 24; return <circle key={i} cx={sx(x)} cy={85 - disp(x) * 45} r={Math.abs(x - tracked) < 0.01 ? 7 : 3} fill={Math.abs(x - tracked) < 0.01 ? "var(--warn)" : "var(--text)"} />; })}
          </>
        ) : (
          Array.from({ length: 41 }, (_, i) => { const x0 = (span * i) / 40; const x = x0 + disp(x0) * 0.12; return <line key={i} x1={sx(x)} y1={45} x2={sx(x)} y2={125} stroke={i === 13 ? "var(--warn)" : "var(--accent)"} strokeWidth={i === 13 ? 3 : 1.5} />; })
        )}
        <line x1={sx(0.5)} y1={155} x2={sx(0.5 + lam)} y2={155} stroke="var(--muted)" />
        <text x={sx(0.5 + lam / 2)} y={151} fontSize="10" fill="var(--muted)" textAnchor="middle">λ = {fmt(lam, 1)} m</text>
      </Svg>
      <PlayBar clock={clock} lang={lang} />
      <Readouts items={[["v = fλ", `${fmt(f * lam, 2)} m/s`], ["T = 1/f", `${fmt(1 / f, 2)} s`], [L(lang, "ধরন", "Type"), type === "transverse" ? L(lang, "অনুপ্রস্থ", "transverse") : L(lang, "অনুদৈর্ঘ্য", "longitudinal")]]} />
      <p className="text-xs text-muted">{L(lang, "কমলা কণাটা শুধু নিজের জায়গায় দোলে; তরঙ্গের আকৃতি সামনে এগোয়।", "The orange particle only oscillates in place; the wave shape travels.")}</p>
      <div className="grid gap-2 sm:grid-cols-2">
        <Slider label="f" value={f} min={0.25} max={3} step={0.25} unit=" Hz" onChange={setF} />
        <Slider label="λ" value={lam} min={0.5} max={4} step={0.25} unit=" m" onChange={setLam} />
      </div>
    </div>
  );
}
