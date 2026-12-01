/**
 * Builds one MCQ from a stored item (parametric template, theory item or statement pool) and a seed.
 * Same item + same seed → same question, so the server can re-check an answer from (item, seed) alone.
 */
import { evaluate, type Env } from "./expr";
import { displayOf, formatNumber, poly, signed } from "./format";

export type Variant = {
  stems: string[]; answer?: string; answer_text?: string; format?: string; unit?: string; positive?: boolean;
  constraints?: string[]; distractors?: { expr?: string; text?: string; why?: string }[]; solution?: string[];
};
export type TemplateItem = {
  kind: "template"; id: string; visual?: { widget: string; params?: Record<string, unknown>; caption?: string }; vars: Record<string, { set?: number[]; int?: [number, number]; dec?: [number, number]; step?: number; nonzero?: boolean }>;
  derived?: Record<string, string>; constraints?: string[]; variants: Variant[]; contexts?: Record<string, string | number>[]; concept?: string[];
};
export type TheoryItem = { kind: "theory"; id: string; stems: string[]; options: string[]; answer: number; why_wrong?: Record<string, string>; explanation?: string[]; visual?: { widget: string; params?: Record<string, unknown>; caption?: string } };
export type PoolItem = { kind: "statement_pool"; id: string; visual?: { widget: string; params?: Record<string, unknown>; caption?: string }; stems: { pick_true: string[]; pick_false?: string[] }; true: { text: string; why: string }[]; false: { text: string; why: string }[] };
export type Item = TemplateItem | TheoryItem | PoolItem;

export type Visual = { widget: string; params: Record<string, unknown>; caption: string };
export type Built = { stem: string; options: string[]; correct: number; why: (string | null)[]; solution: string[]; concept: string[]; visual?: Visual | null };

/** Placeholders → plain numbers, for widget parameters ("{u}" → 4, "{=2*u}" → 8). */
function renderPlain(s: string, values: Env, words: Record<string, string>) {
  return s.replace(/\{(=?)([^{}|]+)(?:\|\w+)?\}/g, (m0, eq, body) => {
    if (eq) { const v = evaluate(body, values); return Number.isFinite(v) ? String(Math.round(v * 1e9) / 1e9) : m0; }
    if (body in words) return words[body];
    if (body in values) return String(Math.round(values[body] * 1e9) / 1e9);
    return m0;
  });
}
function resolveParams(v: unknown, values: Env, words: Record<string, string>): unknown {
  if (typeof v === "string") {
    const s = renderPlain(v, values, words);
    return /^-?\d+(\.\d+)?(e-?\d+)?$/i.test(s.trim()) ? Number(s) : s;
  }
  if (Array.isArray(v)) return v.map((x) => resolveParams(x, values, words));
  if (v && typeof v === "object") return Object.fromEntries(Object.entries(v).map(([k, x]) => [k, resolveParams(x, values, words)]));
  return v;
}

// ── seeded RNG (mulberry32 + FNV-1a sub-seeds)
export function hash(s: string) {
  let h = 0x811c9dc5;
  for (let i = 0; i < s.length; i++) { h ^= s.charCodeAt(i); h = Math.imul(h, 0x01000193); }
  return h >>> 0;
}
export function rng(seed: number) {
  let a = seed >>> 0;
  const next = () => {
    a = (a + 0x6d2b79f5) >>> 0;
    let t = a;
    t = Math.imul(t ^ (t >>> 15), t | 1);
    t ^= t + Math.imul(t ^ (t >>> 7), t | 61);
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
  };
  const int = (n: number) => Math.floor(next() * n);
  const pick = <T,>(arr: T[]) => arr[int(arr.length)];
  const shuffle = <T,>(arr: T[]) => { const b = [...arr]; for (let i = b.length - 1; i > 0; i--) { const j = int(i + 1); [b[i], b[j]] = [b[j], b[i]]; } return b; };
  const sample = <T,>(arr: T[], k: number) => shuffle(arr).slice(0, k);
  return { next, int, pick, shuffle, sample };
}
export const newSeed = () => Math.floor(Math.random() * 2 ** 31);

// ── placeholders: {name}, {name|fmt}, {=expr|fmt}, {poly(a,b,c)}, {signed(c)}, context words
class NotNice extends Error {}

function splitArgs(s: string) {
  const out: string[] = [];
  let depth = 0, cur = "";
  for (const ch of s) {
    if (ch === "(") depth++;
    if (ch === ")") depth--;
    if (ch === "," && depth === 0) { out.push(cur.trim()); cur = ""; } else cur += ch;
  }
  if (cur.trim()) out.push(cur.trim());
  return out;
}

export function render(s: string, values: Env, words: Record<string, string> = {}, formats: Record<string, string> = {}) {
  let out = "", inMath = false, i = 0;
  while (i < s.length) {
    const ch = s[i];
    if (ch === "\\" && s[i + 1] === "$") { out += "\\$"; i += 2; continue; }
    if (ch === "$") {
      if (s[i + 1] === "$") { out += "$$"; i += 2; } else { out += "$"; i += 1; }
      inMath = !inMath; continue;
    }
    if (ch !== "{" || (i > 0 && s[i - 1] === "\\")) { out += ch; i++; continue; }
    const j = s.indexOf("}", i + 1);
    const body = j < 0 ? "" : s.slice(i + 1, j);
    if (j < 0 || body.includes("{")) { out += ch; i++; continue; }
    let rep: string | null = null;
    if (body.startsWith("=")) {
      const bar = body.lastIndexOf("|");
      const [ex, fmt] = bar > 0 && /^\|\w+$/.test(body.slice(bar)) ? [body.slice(1, bar), body.slice(bar + 1)] : [body.slice(1), "auto"];
      const f = formatNumber(evaluate(ex, values), fmt);
      if (!f.ok) throw new NotNice();
      rep = displayOf(f, inMath);
    } else if (/^(poly|signed)\(.*\)$/.test(body)) {
      const fn = body.startsWith("poly") ? "poly" : "signed";
      const nums = splitArgs(body.slice(fn.length + 1, -1)).map((a) => evaluate(a, values));
      if (nums.some((n) => !formatNumber(Math.abs(n), "auto").ok)) throw new NotNice();
      const latex = fn === "poly" ? poly(nums) : signed(nums[0]);
      rep = inMath ? latex : `$${latex}$`;
    } else {
      const m = /^([A-Za-z_]\w*)(?:\|(\w+))?$/.exec(body);
      const guarded = /(\\[A-Za-z]+|[\^_}])$/.test(s.slice(0, i));
      if (m && !guarded && (m[1] in values || m[1] in words)) {
        if (m[1] in words && !m[2]) rep = words[m[1]];
        else {
          const f = formatNumber(values[m[1]], m[2] || formats[m[1]] || "auto");
          if (!f.ok) throw new NotNice();
          rep = displayOf(f, inMath);
        }
      }
    }
    if (rep === null) { out += ch; i++; continue; }
    out += rep; i = j + 1;
  }
  // "a 800 kg car" → "an 800 kg car"
  return out.replace(/\b([Aa]) (\$?)(\d[\d.]*)/g, (m0, a, dollar, num) => {
    const int = num.split(".")[0];
    const an = int.startsWith("8") || (/^1[18]/.test(int) && int.length % 3 === 2);
    return an ? `${a}n ${dollar}${num}` : m0;
  });
}

function domain(spec: TemplateItem["vars"][string]): number[] {
  if (Array.isArray(spec.set)) return spec.set;
  const range = spec.int ?? spec.dec;
  if (!range) return [];
  const step = spec.step ?? (spec.int ? 1 : 0.5);
  const out: number[] = [];
  for (let v = range[0]; v <= range[1] + 1e-9 && out.length < 2000; v += step) {
    const r = Math.round(v * 1e9) / 1e9;
    if (!(spec.nonzero && r === 0)) out.push(r);
  }
  return out;
}

export const GENERIC_WHY = "A common slip value — recheck each step.";
type Opt = { display: string; why: string | null };

function numericOptions(v: Variant, env: Env, words: Record<string, string>, formats: Record<string, string>, ans: number): { correct: Opt; wrong: Opt[] } | null {
  const fmt = v.format || "auto", unit = v.unit ? " " + v.unit : "";
  const af = formatNumber(ans, fmt);
  if (!af.ok || (af.plain === "0" && ans !== 0)) return null;   // rounded away to nothing
  const seen = new Set([af.plain]);
  const wrong: Opt[] = [];
  const add = (x: number, why: string) => {
    if (wrong.length >= 3 || !Number.isFinite(x) || (v.positive && x < 0)) return;
    const f = formatNumber(x, fmt);
    if (!f.ok || seen.has(f.plain) || (f.plain === "0" && x !== 0)) return;
    seen.add(f.plain);
    wrong.push({ display: displayOf(f, false) + unit, why });
  };
  for (const d of v.distractors ?? []) if (d.expr) add(evaluate(d.expr, env), d.why ? render(d.why, env, words, formats) : "");
  const step = ({ dec1: 0.1, dec2: 0.01, r1: 0.1, r2: 0.01, pi: Math.PI, sci: ans * 9, sig3: ans * 0.1, deg: 10 } as Record<string, number>)[fmt] ?? 1;
  for (const x of [ans * 2, ans / 2, ans + step, ans - step, ans * 3, -ans]) add(x, GENERIC_WHY);
  if (wrong.length < 3) return null;
  return { correct: { display: displayOf(af, false) + unit, why: null }, wrong };
}
function textOptions(v: Variant, env: Env, words: Record<string, string>, formats: Record<string, string>) {
  const unit = v.unit ? " " + v.unit : "";
  const ans = render(v.answer_text!, env, words, formats).trim();
  const norm = (s: string) => s.replace(/\s+/g, "");
  const seen = new Set([norm(ans)]);
  const wrong: Opt[] = [];
  for (const d of v.distractors ?? []) {
    if (wrong.length >= 3 || typeof d.text !== "string") continue;
    const t = render(d.text, env, words, formats).trim();
    if (seen.has(norm(t))) continue;
    seen.add(norm(t));
    wrong.push({ display: t + unit, why: d.why ? render(d.why, env, words, formats) : "" });
  }
  return wrong.length < 3 ? null : { correct: { display: ans + unit, why: null }, wrong };
}

function finish(r: ReturnType<typeof rng>, correct: Opt, wrong: Opt[], solution: string[], concept: string[], stem: string): Built {
  const all = [correct, ...wrong.slice(0, 3)];
  const order = r.shuffle([0, 1, 2, 3]);
  return {
    stem, options: order.map((k) => all[k].display), correct: order.indexOf(0),
    why: order.map((k) => all[k].why), solution, concept,
  };
}

export function buildItem(item: Item, seed: number, constants: Env = {}): Built | null {
  const r = rng(hash(`${item.id}:${seed}`));
  if (item.kind === "theory") {
    const stem = r.pick(item.stems);
    const wrongIdx = r.sample(item.options.map((_, i) => i).filter((i) => i !== item.answer), 3);
    const ww = item.why_wrong ?? {};
    const built = finish(r, { display: item.options[item.answer], why: null },
      wrongIdx.map((i) => ({ display: item.options[i], why: ww[String(i)] ?? "" })),
      item.explanation ?? [], [], stem);
    if (item.visual?.widget) built.visual = { widget: item.visual.widget, params: item.visual.params ?? {}, caption: item.visual.caption ?? "" };
    return built;
  }
  if (item.kind === "statement_pool") {
    const pickFalse = !!item.stems.pick_false?.length && item.true.length >= 3 && r.next() < 0.4;
    const [one, three] = pickFalse ? [item.false, item.true] : [item.true, item.false];
    if (three.length < 3 || !one.length) return null;
    const right = r.pick(one), others = r.sample(three, 3);
    const stem = r.pick(pickFalse ? item.stems.pick_false! : item.stems.pick_true);
    const tag = (s: { text: string; why: string }, truth: boolean) => `${truth ? "True" : "False"}: ${s.why}`;
    const built = finish(r, { display: right.text, why: null }, others.map((o) => ({ display: o.text, why: tag(o, pickFalse) })),
      [tag(right, !pickFalse)], [], stem);
    if (item.visual?.widget) built.visual = { widget: item.visual.widget, params: item.visual.params ?? {}, caption: item.visual.caption ?? "" };
    return built;
  }
  const variant = r.pick(item.variants);
  const stem = r.pick(variant.stems);
  // a context may carry numbers too (e.g. {"name": "CO₂", "M": 44}): numbers become values, text stays words
  const ctx = (item.contexts?.length ? r.pick(item.contexts) : {}) as Record<string, string | number>;
  const words: Record<string, string> = {}, ctxNums: Env = {};
  for (const [k, v] of Object.entries(ctx)) { if (typeof v === "number") ctxNums[k] = v; else words[k] = v; }
  const formats: Record<string, string> = {};
  if (typeof variant.answer === "string" && /^[A-Za-z_]\w*$/.test(variant.answer.trim())) formats[variant.answer.trim()] = variant.format || "auto";
  const constraints = [...(item.constraints ?? []), ...(variant.constraints ?? [])];
  const names = Object.keys(item.vars ?? {});
  const doms = Object.fromEntries(names.map((n) => [n, domain(item.vars[n])]));
  if (names.some((n) => !doms[n].length)) return null;
  for (let k = 0; k < 400; k++) {
    const env: Env = { ...constants, ...ctxNums };
    for (const n of names) env[n] = r.pick(doms[n]);
    let ok = true;
    for (const [n, ex] of Object.entries(item.derived ?? {})) {
      const v = evaluate(ex, env);
      if (!Number.isFinite(v)) { ok = false; break; }
      env[n] = v;
    }
    if (!ok || constraints.some((c) => !evaluate(c, env))) continue;
    try {
      const text = render(stem, env, words, formats);
      let opt;
      if (typeof variant.answer_text === "string") opt = textOptions(variant, env, words, formats);
      else {
        const ans = evaluate(variant.answer, env);
        if (!Number.isFinite(ans) || (variant.positive && ans < 0)) continue;
        opt = numericOptions(variant, env, words, formats, ans);
      }
      if (!opt) continue;
      const solution = (variant.solution ?? []).map((l) => render(l, env, words, formats));
      const concept = (item.concept ?? []).map((l) => render(l, env, words, formats));
      const built = finish(r, opt.correct, opt.wrong, solution, concept, text);
      if (item.visual?.widget) {
        built.visual = {
          widget: item.visual.widget,
          params: resolveParams(item.visual.params ?? {}, env, words) as Record<string, unknown>,
          caption: item.visual.caption ? render(item.visual.caption, env, words, formats) : "",
        };
      }
      return built;
    } catch (e) {
      if (e instanceof NotNice) continue;
      throw e;
    }
  }
  return null;
}
