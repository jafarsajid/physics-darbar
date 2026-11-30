"use client";

import { useEffect, useRef, useState } from "react";
import { Pause, Play, RotateCcw } from "lucide-react";
import { RiverSvg, fmt, riverBoat, toDeg } from "@/components/figs/geom";

/** River crossing: set current u, boat speed v, heading θ; press play to watch the drift. */
export default function RiverBoatSim({ lang, init = {} }: { lang: "bn" | "en"; init?: Record<string, string> }) {
  const bn = lang === "bn";
  const [u, setU] = useState(Number(init.u ?? 3));
  const [v, setV] = useState(Number(init.v ?? 5));
  const [th, setTh] = useState(Number(init.theta ?? 90));
  const d = Number(init.d ?? 100);
  const [p, setP] = useState(0);
  const [playing, setPlaying] = useState(false);
  const raf = useRef<number | null>(null);
  const r = riverBoat(u, v, th, d);

  useEffect(() => {
    if (!playing) return;
    const dur = 4000;
    const start = performance.now() - p * dur;
    const tick = (now: number) => {
      const f = Math.min(1, (now - start) / dur);
      setP(f);
      if (f >= 1) { setPlaying(false); return; }
      raf.current = requestAnimationFrame(tick);
    };
    raf.current = requestAnimationFrame(tick);
    return () => { if (raf.current) cancelAnimationFrame(raf.current); };
  }, [playing]); // eslint-disable-line react-hooks/exhaustive-deps

  const change = (set: (x: number) => void) => (x: number) => { set(x); setP(0); setPlaying(false); };
  // Heading that lands straight opposite: v cosθ = −u  (only possible when v > u)
  const straight = v > u ? Math.round(toDeg(Math.acos(-u / v))) : null;
  const slider = (label: string, val: number, set: (x: number) => void, min: number, max: number, unit: string) => (
    <label className="text-sm">
      {label} = <b className="num">{val}{unit}</b>
      <input type="range" min={min} max={max} value={val} onChange={(e) => change(set)(+e.target.value)} className="w-full accent-[var(--accent)]" />
    </label>
  );
  return (
    <div className="space-y-4">
      <div className="rounded-xl bg-surface-2 p-2"><RiverSvg u={u} v={v} theta={th} d={d} values={false} progress={p} /></div>
      <div className="flex items-center gap-2">
        <button type="button" className="btn" onClick={() => { if (p >= 1) setP(0); setPlaying(!playing); }}>
          {playing ? <Pause size={17} /> : <Play size={17} />}{playing ? (bn ? "থামাও" : "Pause") : (bn ? "চালাও" : "Play")}
        </button>
        <button type="button" className="icon-btn" aria-label="reset" onClick={() => { setP(0); setPlaying(false); }}><RotateCcw size={17} /></button>
        <span className="flex-1" />
        <button type="button" className="chip text-xs" data-active={th === 90} onClick={() => change(setTh)(90)}>{bn ? "সবচেয়ে কম সময়" : "Least time"} · 90°</button>
        {straight !== null && <button type="button" className="chip text-xs" data-active={th === straight} onClick={() => change(setTh)(straight)}>{bn ? "ঠিক বিপরীতে" : "Straight across"} · {straight}°</button>}
      </div>
      <div className="grid gap-3 sm:grid-cols-3">
        {slider(bn ? "স্রোত u" : "Current u", u, setU, 0, 10, " m/s")}
        {slider(bn ? "নৌকা v" : "Boat v", v, setV, 1, 10, " m/s")}
        {slider("θ", th, setTh, 10, 170, "°")}
      </div>
      <div className="grid grid-cols-3 gap-2 text-center">
        <div className="rounded-lg bg-surface-2 p-2"><div className="t-small text-muted">{bn ? "সময় t" : "Time t"}</div><b className="num">{fmt(r.t, 1)} s</b></div>
        <div className="rounded-lg bg-surface-2 p-2"><div className="t-small text-muted">{bn ? "ভাটিতে সরণ x" : "Drift x"}</div><b className="num">{fmt(r.drift, 1)} m</b></div>
        <div className="rounded-lg bg-surface-2 p-2"><div className="t-small text-muted">{bn ? "লব্ধি বেগ" : "Resultant"}</div><b className="num">{fmt(r.speed, 2)} m/s</b></div>
      </div>
      <p className="t-small text-muted">{bn ? `নদীর প্রস্থ d = ${d} m · θ = স্রোতের দিকের সাথে নৌকার মুখের কোণ` : `Width d = ${d} m · θ = angle of the boat's heading with the current`}</p>
    </div>
  );
}
