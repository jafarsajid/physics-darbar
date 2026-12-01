/** Number formats for generated questions: hand-calculable values only (CSCA has no calculator). */
import { hooks } from "./expr";

const EPS = 1e-9, MAX_ABS = 10000, TINY = 1e-12;
export type Fmt = { ok: true; plain: string; latex: string; simple: boolean; fmt: string } | { ok: false };

const near = (x: number) => Math.abs(x - Math.round(x)) < EPS * Math.max(1, Math.abs(x)) && !(Math.round(x) === 0 && Math.abs(x) >= TINY);
const clean = (x: number) => Math.round(x) || 0;
const js = (v: number) => String(v);

function decimal(x: number, places: number): [string, string] | null {
  const f = 10 ** places;
  if (!near(x * f) || Math.abs(x) > MAX_ABS) return null;
  const s = js(clean(x * f) / f);
  return [s, s];
}
/** Rounded value for measured/real-world answers ("≈"): always succeeds for finite x. */
function rounded(x: number, places: number): [string, string] | null {
  if (Math.abs(x) > MAX_ABS * 1000) return null;
  const s = js(Math.round(x * 10 ** places) / 10 ** places || 0);
  return [s, s];
}
/** 3 significant figures; ×10ⁿ for very large/small values. */
function sig3(x: number): [string, string] | null {
  if (!Number.isFinite(x)) return null;
  if (x === 0) return ["0", "0"];
  const n = Math.floor(Math.log10(Math.abs(x)) + 1e-12);
  if (n >= -2 && n <= 4) { const v = Number(x.toPrecision(3)); const t = js(v); return [t, t]; }
  const m = Number((x / 10 ** n).toPrecision(3));
  return [`${js(m)}e${n}`, `${js(m)}\\times10^{${n}}`];
}
function toFraction(x: number, maxq = 12): [number, number] | null {
  for (let q = 1; q <= maxq; q++) if (near(x * q)) { const p = clean(x * q); return Math.abs(p) > MAX_ABS ? null : [p, q]; }
  return null;
}
function fracLatex(p: number, q: number, inner?: string) {
  const sign = p < 0 ? "-" : "", ap = Math.abs(p);
  const num = inner ? (ap === 1 ? inner : `${ap}${inner}`) : String(ap);
  return q === 1 ? `${sign}${num}` : `${sign}\\frac{${num}}{${q}}`;
}
function frac(x: number): [string, string] | null {
  const f = toFraction(x, 12);
  if (!f) return null;
  const [p, q] = f;
  return [q === 1 ? String(p) : `${p}/${q}`, fracLatex(p, q)];
}
const SURD = [2, 3, 5, 6, 7, 10];
function surd(x: number): [string, string] | null {
  if (x === 0) return ["0", "0"];
  const s = x < 0 ? -1 : 1, y = Math.abs(x);
  const r = toFraction(y, 12);
  if (r) { const p = s * r[0]; return [r[1] === 1 ? String(p) : `${p}/${r[1]}`, fracLatex(p, r[1])]; }
  for (let c = 1; c <= 6; c++) for (const b of SURD) {
    const a = (y * c) / Math.sqrt(b);
    if (near(a) && Math.round(a) >= 1 && Math.round(a) <= 20) {
      let ai = Math.round(a), ci = c;
      const g = gcd(ai, ci); ai /= g; ci /= g;
      const body = `${ai === 1 ? "" : ai}\\sqrt{${b}}`;
      const latex = (s < 0 ? "-" : "") + (ci === 1 ? body : `\\frac{${body}}{${ci}}`);
      const plain = (s < 0 ? "-" : "") + `${ai === 1 ? "" : ai}sqrt${b}` + (ci === 1 ? "" : `/${ci}`);
      return [plain, latex];
    }
  }
  return null;
}
function gcd(a: number, b: number): number { while (b) [a, b] = [b, a % b]; return a; }
function piFmt(x: number): [string, string] | null {
  if (x === 0) return ["0", "0"];
  const f = toFraction(x / Math.PI, 12);
  if (!f || f[0] === 0) return null;
  const [p, q] = f;
  return [`${p === 1 ? "" : p === -1 ? "-" : p}pi${q === 1 ? "" : "/" + q}`, fracLatex(p, q, "\\pi")];
}
const EXACT_BASES = Array.from({ length: 98 }, (_, i) => i + 2).filter((n) => ![4, 9, 25, 49].some((d) => n % d === 0));
function exact(x: number): [string, string] | null {
  if (x === 0) return ["0", "0"];
  const s = x < 0 ? -1 : 1, y = Math.abs(x);
  const r = toFraction(y, 400);
  if (r) return [r[1] === 1 ? String(s * r[0]) : `${s * r[0]}/${r[1]}`, fracLatex(s * r[0], r[1])];
  for (const b of EXACT_BASES) {
    const f = toFraction(y / Math.sqrt(b), 60);
    if (f && f[0] >= 1 && f[0] <= 60) {
      const body = `${f[0] === 1 ? "" : f[0]}\\sqrt{${b}}`;
      return [(s < 0 ? "-" : "") + `${f[0] === 1 ? "" : f[0]}sqrt${b}` + (f[1] === 1 ? "" : `/${f[1]}`),
        (s < 0 ? "-" : "") + (f[1] === 1 ? body : `\\frac{${body}}{${f[1]}}`)];
    }
  }
  const k = toFraction(x / Math.PI, 360);
  if (k && k[0] !== 0) return [`${k[0] === 1 ? "" : k[0] === -1 ? "-" : k[0]}pi${k[1] === 1 ? "" : "/" + k[1]}`, fracLatex(k[0], k[1], "\\pi")];
  return null;
}
function sci(x: number): [string, string] | null {
  if (x === 0) return ["0", "0"];
  if (!Number.isFinite(x)) return null;
  const n = Math.floor(Math.log10(Math.abs(x)) + 1e-12);
  const m = Math.round((x / 10 ** n) * 10) / 10;
  if (Math.abs(m * 10 ** n - x) > 1e-9 * Math.abs(x) || Math.abs(m) >= 10) return null;
  const ms = js(m);
  if (n === 0) return [ms, ms];
  if (n > 0 && n <= 3 && near(x)) return [String(clean(x)), String(clean(x))];
  return [`${ms}e${n}`, `${ms}\\times10^{${n}}`];
}

export function formatNumber(x: number, fmt = "auto"): Fmt {
  if (typeof x !== "number" || !Number.isFinite(x)) return { ok: false };
  let r: [string, string] | null = null, simple = false;
  switch (fmt) {
    case "int": if (near(x) && Math.abs(x) <= MAX_ABS) { r = [String(clean(x)), String(clean(x))]; simple = true; } break;
    case "dec1": r = decimal(x, 1); simple = true; break;
    case "dec2": r = decimal(x, 2); simple = true; break;
    case "r0": r = rounded(x, 0); simple = true; break;
    case "r1": r = rounded(x, 1); simple = true; break;
    case "r2": r = rounded(x, 2); simple = true; break;
    case "sig3": r = sig3(x); simple = !!r && !r[1].includes("10^"); break;
    case "frac": r = frac(x); simple = !!r && !r[0].includes("/"); break;
    case "surd": r = surd(x); simple = !!r && /^-?\d+$/.test(r[0]); break;
    case "pi": r = piFmt(x); simple = !!r && r[0] === "0"; break;
    case "sci": r = sci(x); simple = !!r && !r[1].includes("10^"); break;
    case "exact": r = exact(x); simple = !!r && /^-?\d+$/.test(r[0]); break;
    case "deg": if (near(x) && Math.abs(x) <= 3600) { const v = String(clean(x)); r = [v, `${v}^{\\circ}`]; } break;
    case "auto":
      for (const f of ["int", "dec1", "dec2", "frac", "surd", "pi", "sci"]) { const o = formatNumber(x, f); if (o.ok) return { ...o, fmt: "auto" }; }
      return { ok: false };
  }
  if (!r) return { ok: false };
  return { ok: true, plain: r[0], latex: r[1], simple, fmt };
}
hooks.nice = (x, fmt) => formatNumber(x, fmt).ok;

export function displayOf(f: Extract<Fmt, { ok: true }>, inMath: boolean) {
  if (inMath) return f.latex;
  if (f.fmt === "deg") return f.plain.replace(/^-/, "−") + "°";
  return f.simple ? f.plain.replace(/^-/, "−") : `$${f.latex}$`;
}
function mathMag(c: number) {
  const f = formatNumber(Math.abs(c), "frac");
  if (f.ok) return f.latex;
  const g = formatNumber(Math.abs(c), "auto");
  return g.ok ? g.latex : js(Math.abs(c));
}
export function poly(coeffs: number[], v = "x") {
  const n = coeffs.length - 1;
  let out = "";
  coeffs.forEach((c, i) => {
    if (Math.abs(c) < EPS) return;
    const pw = n - i, mag = mathMag(c);
    const sign = c < 0 ? "-" : out ? "+" : "";
    const coef = pw > 0 && Math.abs(Math.abs(c) - 1) < EPS ? "" : mag;
    out += sign + coef + (pw === 0 ? "" : pw === 1 ? v : `${v}^{${pw}}`);
  });
  return out || "0";
}
export const signed = (c: number) => (c < 0 ? "- " : "+ ") + mathMag(c);
