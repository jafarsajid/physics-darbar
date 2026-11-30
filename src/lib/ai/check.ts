/**
 * Re-check AI arithmetic with code. The model gives a plain expression for the
 * correct answer (e.g. "(20^2*sin(30)^2)/(2*9.8)"); we evaluate it safely and
 * compare with the number in the option it marked correct.
 * Only numbers, + - * / ^ ( ), a few functions and constants are allowed.
 */
const FUNCS: Record<string, (x: number) => number> = {
  sqrt: Math.sqrt, abs: Math.abs, ln: Math.log, log: Math.log10, exp: Math.exp,
  // Physics questions give angles in degrees
  sin: (d) => Math.sin((d * Math.PI) / 180), cos: (d) => Math.cos((d * Math.PI) / 180), tan: (d) => Math.tan((d * Math.PI) / 180),
};
const CONSTS: Record<string, number> = { pi: Math.PI, e: Math.E };

export function evaluate(expr: string): number | null {
  const src = expr.replace(/×/g, "*").replace(/÷/g, "/").replace(/\s+/g, "").toLowerCase();
  if (!src || src.length > 300 || /[^0-9a-z.+\-*/^()]/.test(src)) return null;
  let i = 0;
  const peek = () => src[i];
  function primary(): number {
    if (peek() === "(") { i++; const v = sum(); if (peek() !== ")") throw 0; i++; return v; }
    if (peek() === "-") { i++; return -factor(); }
    if (peek() === "+") { i++; return factor(); }
    const m = /^(\d+\.?\d*(?:e[+-]?\d+)?|\.\d+)/.exec(src.slice(i));
    if (m) { i += m[0].length; return parseFloat(m[0]); }
    const w = /^[a-z]+/.exec(src.slice(i));
    if (w) {
      i += w[0].length;
      if (w[0] in CONSTS) return CONSTS[w[0]];
      const f = FUNCS[w[0]];
      if (!f || peek() !== "(") throw 0;
      i++; const v = sum(); if (peek() !== ")") throw 0; i++;
      return f(v);
    }
    throw 0;
  }
  function factor(): number {
    const b = primary();
    if (peek() === "^") { i++; return Math.pow(b, factor()); }
    return b;
  }
  function product(): number {
    let v = factor();
    while (peek() === "*" || peek() === "/") { const op = src[i++]; const r = factor(); v = op === "*" ? v * r : v / r; }
    return v;
  }
  function sum(): number {
    let v = product();
    while (peek() === "+" || peek() === "-") { const op = src[i++]; const r = product(); v = op === "+" ? v + r : v - r; }
    return v;
  }
  try {
    const v = sum();
    return i === src.length && Number.isFinite(v) ? v : null;
  } catch { return null; }
}

const BN = "০১২৩৪৫৬৭৮৯";
/** First number in an option's text ("২.৫৫ m", "$2.55\\,m$", "1.2 × 10^3"). */
export function firstNumber(text: string): number | null {
  const t = text.replace(/[০-৯]/g, (d) => String(BN.indexOf(d))).replace(/\\times|×/g, "*").replace(/[{}$\\]/g, " ");
  const sci = /(-?\d+(?:\.\d+)?)\s*\*\s*10\s*\^\s*\(?\s*(-?\d+)/.exec(t);
  if (sci) return parseFloat(sci[1]) * Math.pow(10, parseInt(sci[2], 10));
  const m = /-?\d+(?:\.\d+)?/.exec(t);
  return m ? parseFloat(m[0]) : null;
}

export type CheckResult = "match" | "mismatch" | "unchecked";

export function checkAnswer(expr: string | null | undefined, correctText: string): CheckResult {
  if (!expr) return "unchecked";
  const v = evaluate(expr);
  const n = firstNumber(correctText);
  if (v === null || n === null) return "unchecked";
  const tol = Math.max(Math.abs(v), Math.abs(n)) * 0.03 + 1e-9;
  return Math.abs(v - n) <= tol ? "match" : "mismatch";
}
