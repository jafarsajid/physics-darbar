/**
 * Shared drawing helpers for figures (server) and simulations (client).
 * Physics coordinates: x right, y up. The caller maps them to SVG pixels.
 * Colours come from theme tokens so figures read in light and dark mode.
 */

export const C = {
  a: "var(--accent)",      // first vector
  b: "var(--ok)",          // second vector
  r: "var(--danger)",      // resultant
  m: "var(--muted)",       // guides
  t: "var(--text)",
  w: "color-mix(in srgb, var(--accent) 12%, transparent)",
};

export type Pt = [number, number];
export const deg = (d: number) => (d * Math.PI) / 180;
export const toDeg = (r: number) => (r * 180) / Math.PI;
export const fmt = (v: number, d = 2) => {
  const s = Math.abs(v) >= 100 ? v.toFixed(0) : v.toFixed(d);
  return s.replace(/\.?0+$/, "") || "0";
};

/** Fit physics points into a box; returns a mapper and the viewBox. */
export function frame(points: Pt[], width = 420, height = 260, pad = 34) {
  const xs = points.map((p) => p[0]), ys = points.map((p) => p[1]);
  const minX = Math.min(...xs), maxX = Math.max(...xs), minY = Math.min(...ys), maxY = Math.max(...ys);
  const s = Math.min((width - 2 * pad) / Math.max(maxX - minX, 1e-6), (height - 2 * pad) / Math.max(maxY - minY, 1e-6));
  const w = (maxX - minX) * s + 2 * pad, h = (maxY - minY) * s + 2 * pad;
  const P = (p: Pt): Pt => [pad + (p[0] - minX) * s, h - pad - (p[1] - minY) * s];
  return { P, s, w, h };
}

const markerId = (color: string) => `pd-ar-${color.replace(/[^a-z]/gi, "")}`;
/** An arrow from a to b (pixels) with an optional label near its middle. */
export function Arrow({ a, b, color, label, dashed = false, width = 2.6, labelSide = 1 }: {
  a: Pt; b: Pt; color: string; label?: string; dashed?: boolean; width?: number; labelSide?: 1 | -1;
}) {
  const id = markerId(color);
  const dx = b[0] - a[0], dy = b[1] - a[1];
  const len = Math.hypot(dx, dy) || 1;
  const nx = (-dy / len) * 14 * labelSide, ny = (dx / len) * 14 * labelSide;
  return (
    <g>
      <defs>
        <marker id={id} viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto-start-reverse">
          <path d="M0,0 L10,5 L0,10 z" fill={color} />
        </marker>
      </defs>
      <line x1={a[0]} y1={a[1]} x2={b[0]} y2={b[1]} stroke={color} strokeWidth={width} markerEnd={`url(#${id})`}
        strokeDasharray={dashed ? "6 5" : undefined} strokeLinecap="round" />
      {label && (
        <text x={(a[0] + b[0]) / 2 + nx} y={(a[1] + b[1]) / 2 + ny + 4} fill={color} fontSize="14" fontWeight="700"
          fontStyle="italic" textAnchor="middle">{label}</text>
      )}
    </g>
  );
}

/** Angle arc at centre c (pixels) from direction d1 to d2 (radians, physics sense), with label. */
export function Arc({ c, r = 26, from, to, label, color = C.m }: { c: Pt; r?: number; from: number; to: number; label?: string; color?: string }) {
  const p = (t: number): Pt => [c[0] + r * Math.cos(t), c[1] - r * Math.sin(t)];
  const [x1, y1] = p(from), [x2, y2] = p(to);
  const large = Math.abs(to - from) > Math.PI ? 1 : 0;
  const sweep = to > from ? 0 : 1;
  const mid = (from + to) / 2;
  const [lx, ly] = [c[0] + (r + 13) * Math.cos(mid), c[1] - (r + 13) * Math.sin(mid)];
  return (
    <g>
      <path d={`M${x1},${y1} A${r},${r} 0 ${large} ${sweep} ${x2},${y2}`} fill="none" stroke={color} strokeWidth="1.5" />
      {label && <text x={lx} y={ly + 4} fill={color} fontSize="13" textAnchor="middle">{label}</text>}
    </g>
  );
}

export function Values({ children }: { children: React.ReactNode }) {
  return <p className="num mt-1 text-center text-xs text-muted">{children}</p>;
}

// ───────────────────────── vector addition

export type VecAddOpts = { A: number; B: number; theta: number; mode?: "tri" | "para" | "sub"; values?: boolean };

/** A + B with angle θ between them: triangle (head-to-tail), parallelogram, or A − B. */
export function VecAddSvg({ A, B, theta, mode = "para", values = true }: VecAddOpts) {
  const th = deg(theta);
  const sign = mode === "sub" ? -1 : 1;
  const bx = sign * B * Math.cos(th), by = sign * B * Math.sin(th);
  const Rx = A + bx, Ry = by;
  const R = Math.hypot(Rx, Ry);
  const alpha = Math.atan2(Ry, Rx);
  const pts: Pt[] = [[0, 0], [A, 0], [Rx, Ry], [B * Math.cos(th), B * Math.sin(th)], [bx, by]];
  const { P, w, h } = frame(pts);
  const O = P([0, 0]), Ah = P([A, 0]), Rh = P([Rx, Ry]);
  const Bfrom0 = P([B * Math.cos(th), B * Math.sin(th)]);
  const negB = P([bx, by]);
  return (
    <>
    <svg viewBox={`0 0 ${w} ${h}`} className="mx-auto block w-full" style={{ maxWidth: w }} role="img">
      {mode === "para" && <>
        <Arrow a={O} b={Bfrom0} color={C.b} label="B" labelSide={-1} />
        <Arrow a={Bfrom0} b={Rh} color={C.a} dashed width={1.6} />
        <Arrow a={Ah} b={Rh} color={C.b} dashed width={1.6} />
        <Arc c={O} from={0} to={th} r={34} label="θ" />
      </>}
      {mode === "tri" && <>
        <Arrow a={Ah} b={Rh} color={C.b} label="B" labelSide={-1} />
        <line x1={Ah[0]} y1={Ah[1]} x2={Ah[0] + 46} y2={Ah[1]} stroke={C.m} strokeDasharray="3 4" />
        <Arc c={Ah} from={0} to={th} r={24} label="θ" />
      </>}
      {mode === "sub" && <>
        <Arrow a={O} b={Bfrom0} color={C.b} label="B" labelSide={-1} width={1.8} />
        <Arrow a={Ah} b={Rh} color={C.b} label="−B" labelSide={-1} dashed />
      </>}
      <Arrow a={O} b={Ah} color={C.a} label="A" />
      <Arrow a={O} b={Rh} color={C.r} label={mode === "sub" ? "A−B" : "R"} labelSide={-1} />
      {mode !== "sub" && Math.abs(alpha) > 0.05 && <Arc c={O} from={0} to={alpha} r={52} label="α" color={C.r} />}
    </svg>
    {values && <Values>{`A=${fmt(A)}, B=${fmt(B)}, θ=${fmt(theta)}° → ${mode === "sub" ? "|A−B|" : "R"}=${fmt(R)}, α=${fmt(toDeg(alpha), 1)}°`}</Values>}
    </>
  );
}

export function vecAdd(A: number, B: number, thetaDeg: number) {
  const th = deg(thetaDeg);
  const R = Math.sqrt(A * A + B * B + 2 * A * B * Math.cos(th));
  const alpha = toDeg(Math.atan2(B * Math.sin(th), A + B * Math.cos(th)));
  return { R, alpha };
}

// ───────────────────────── components

export function ComponentsSvg({ F, theta, values = true }: { F: number; theta: number; values?: boolean }) {
  const th = deg(theta);
  const fx = F * Math.cos(th), fy = F * Math.sin(th);
  const { P, w, h } = frame([[0, 0], [fx, fy], [fx, 0], [0, fy], [F * 0.15, 0]]);
  const O = P([0, 0]), H = P([fx, fy]), X = P([fx, 0]), Y = P([0, fy]);
  return (
    <>
    <svg viewBox={`0 0 ${w} ${h}`} className="mx-auto block w-full" style={{ maxWidth: w }} role="img">
      <line x1={X[0]} y1={X[1]} x2={H[0]} y2={H[1]} stroke={C.m} strokeDasharray="4 4" />
      <line x1={Y[0]} y1={Y[1]} x2={H[0]} y2={H[1]} stroke={C.m} strokeDasharray="4 4" />
      <Arrow a={O} b={X} color={C.b} label="F cosθ" />
      <Arrow a={O} b={Y} color={C.b} label="F sinθ" labelSide={-1} />
      <Arrow a={O} b={H} color={C.a} label="F" labelSide={-1} />
      <Arc c={O} from={0} to={th} r={30} label="θ" />
    </svg>
    {values && <Values>{`F=${fmt(F)}, θ=${fmt(theta)}° → Fx=${fmt(fx)}, Fy=${fmt(fy)}`}</Values>}
    </>
  );
}

// ───────────────────────── river and boat

/**
 * River flows along +x with speed u. Boat speed v (relative to water) at angle θ with the
 * current (θ = 90° straight across). Width d.
 */
export function riverBoat(u: number, v: number, thetaDeg: number, d: number) {
  const th = deg(thetaDeg);
  const vy = v * Math.sin(th), vx = u + v * Math.cos(th);
  const t = vy > 1e-9 ? d / vy : Infinity;
  return { vx, vy, t, drift: vx * t, speed: Math.hypot(vx, vy), heading: toDeg(Math.atan2(vy, vx)) };
}

export function RiverSvg({ u, v, theta, d, values = true, progress }: { u: number; v: number; theta: number; d: number; values?: boolean; progress?: number }) {
  const r = riverBoat(u, v, theta, d);
  const W = 460, bank = 34;
  const drift = Number.isFinite(r.drift) ? r.drift : d * 3;
  const s = Math.min((W - 120) / (Math.abs(drift) + d * 0.5), 170 / d);
  const H = d * s + 2 * bank;
  const top = bank, bottom = H - bank;
  const x0 = drift < 0 ? W - 60 : 60;
  const X = (x: number) => x0 + x * s;
  const Y = (y: number) => bottom - y * s;
  const land = X(drift);
  const vec = 96 / Math.max(u, v, r.speed);
  const S: Pt = [X(0), bottom];
  const end = (vx: number, vy: number): Pt => [S[0] + vx * vec, S[1] - vy * vec];
  const boat: Pt | null = progress === undefined ? null : [X(drift * progress), Y(d * progress)];
  return (
    <>
    <svg viewBox={`0 0 ${W} ${H}`} className="mx-auto block w-full" style={{ maxWidth: W }} role="img">
      <rect x="0" y={top} width={W} height={bottom - top} fill={C.w} />
      <line x1="0" y1={top} x2={W} y2={top} stroke={C.m} strokeWidth="2" />
      <line x1="0" y1={bottom} x2={W} y2={bottom} stroke={C.m} strokeWidth="2" />
      {[0.3, 0.7].map((f) => (
        <Arrow key={f} a={[W / 2 - 17, top + (bottom - top) * f]} b={[W / 2 + 17, top + (bottom - top) * f]} color={C.m} width={1.2} />
      ))}
      {Number.isFinite(r.drift) && <line x1={S[0]} y1={S[1]} x2={land} y2={top} stroke={C.r} strokeDasharray="5 5" strokeWidth="1.6" />}
      <line x1={S[0]} y1={bottom} x2={S[0]} y2={top} stroke={C.m} strokeDasharray="2 5" />
      <text x={S[0] - 8} y={(top + bottom) / 2 + 4} fontSize="13" fill={C.m} textAnchor="end" fontStyle="italic">d</text>
      <Arrow a={S} b={end(v * Math.cos(deg(theta)), v * Math.sin(deg(theta)))} color={C.a} label="v" />
      <Arrow a={S} b={end(u, 0)} color={C.b} label="u" labelSide={-1} />
      <Arrow a={S} b={end(r.vx, r.vy)} color={C.r} label="R" labelSide={-1} />
      <Arc c={S} from={0} to={deg(theta)} r={22} label="θ" />
      {Number.isFinite(r.drift) && Math.abs(r.drift) > d * 0.02 && <>
        <line x1={S[0]} y1={top - 12} x2={land} y2={top - 12} stroke={C.r} strokeWidth="1.2" />
        <text x={(S[0] + land) / 2} y={top - 17} fontSize="13" fill={C.r} textAnchor="middle" fontStyle="italic">x</text>
      </>}
      {boat && (
        <g transform={`translate(${boat[0]},${boat[1]}) rotate(${-theta})`}>
          <path d="M-13,-5 L9,-5 L15,0 L9,5 L-13,5 Z" fill={C.a} stroke="var(--bg)" strokeWidth="1" />
        </g>
      )}
    </svg>
    {values && <Values>{Number.isFinite(r.t) ? `u=${fmt(u)}, v=${fmt(v)}, θ=${fmt(theta)}°, d=${fmt(d)} → t=${fmt(r.t)} s, x=${fmt(r.drift)} m` : "—"}</Values>}
    </>
  );
}

// ───────────────────────── rain and umbrella (relative velocity)

/** Rain falls straight down at r; a person walks right at w. Rain relative to the person = r − w. */
export function RainSvg({ r, w, values = true }: { r: number; w: number; values?: boolean }) {
  const rel = Math.hypot(r, w);
  const ang = toDeg(Math.atan2(w, r));                 // from the vertical, tilt the umbrella forward by this
  const { P, w: W, h: H } = frame([[0, 0], [w, 0], [0, -r], [-w, -r], [w * 0.3, r * 0.25]], 380, 240);
  const O = P([0, 0]);
  return (
    <>
    <svg viewBox={`0 0 ${W} ${H}`} className="mx-auto block w-full" style={{ maxWidth: W }} role="img">
      <Arrow a={O} b={P([0, -r])} color={C.b} label="vᵣ" labelSide={-1} />
      <Arrow a={O} b={P([w, 0])} color={C.a} label="vₘ" />
      <Arrow a={O} b={P([-w, 0])} color={C.a} label="−vₘ" dashed width={1.6} labelSide={-1} />
      <Arrow a={P([-w, 0])} b={P([-w, -r])} color={C.b} dashed width={1.4} />
      <Arrow a={O} b={P([-w, -r])} color={C.r} label="vᵣₘ" labelSide={1} />
      <Arc c={O} from={-Math.PI / 2} to={-Math.PI / 2 - deg(ang)} r={36} label="α" color={C.r} />
    </svg>
    {values && <Values>{`vᵣ=${fmt(r)}, vₘ=${fmt(w)} → vᵣₘ=${fmt(rel)}, α=${fmt(ang, 1)}°`}</Values>}
    </>
  );
}
