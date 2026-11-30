/**
 * Safe expression evaluator for question templates (no eval).
 * Grammar: numbers, names, + − × ÷, ^ (right-assoc power), unary − and !, comparisons
 * (< > <= >= == !=, approximate), && ||, function calls, parentheses.
 * Trig works in DEGREES; inverse trig snaps the 3-4-5 angles (0.6/0.8 → 37°/53°).
 */
export type Env = Record<string, number>;

const approx = (a: number, b: number) => Math.abs(a - b) <= 1e-9 * Math.max(1, Math.abs(a), Math.abs(b));
export const isIntish = (x: number) => Number.isFinite(x) && Math.abs(x - Math.round(x)) < 1e-9 * Math.max(1, Math.abs(x));

const SIN_TABLE: Record<number, number> = { 0: 0, 30: 0.5, 90: 1, 150: 0.5, 180: 0, 210: -0.5, 270: -1, 330: -0.5, 37: 0.6, 53: 0.8, 127: 0.8, 143: 0.6, 217: -0.6, 233: -0.8, 307: -0.8, 323: -0.6 };
function sind(d: number) {
  const r = ((d % 360) + 360) % 360;
  if (isIntish(r) && Math.round(r) in SIN_TABLE) return SIN_TABLE[Math.round(r)];
  return Math.sin((d * Math.PI) / 180);
}
const cosd = (d: number) => sind(d + 90);
const tand = (d: number) => { const c = cosd(d); return Math.abs(c) < 1e-12 ? NaN : sind(d) / c; };
const roundIf = (r: number) => (Math.abs(r - Math.round(r)) < 1e-9 ? Math.round(r) : r);
const deg = (r: number) => (r * 180) / Math.PI;
function asind(x: number) {
  if (Math.abs(Math.abs(x) - 0.6) < 1e-12) return Math.sign(x) * 37;
  if (Math.abs(Math.abs(x) - 0.8) < 1e-12) return Math.sign(x) * 53;
  return roundIf(deg(Math.asin(x)));
}
function acosd(x: number) {
  for (const [v, a] of [[0.8, 37], [0.6, 53], [-0.8, 143], [-0.6, 127]]) if (Math.abs(x - v) < 1e-12) return a;
  return roundIf(deg(Math.acos(x)));
}
function atand(x: number) {
  for (const [v, a] of [[0.75, 37], [4 / 3, 53], [-0.75, -37], [-4 / 3, -53]]) if (Math.abs(x - v) < 1e-12) return a;
  return roundIf(deg(Math.atan(x)));
}
function fact(n: number) {
  if (n < 0 || !isIntish(n) || n > 170) return NaN;
  let r = 1;
  for (let i = 2; i <= Math.round(n); i++) r *= i;
  return r;
}
const gcd = (a: number, b: number): number => { a = Math.round(Math.abs(a)); b = Math.round(Math.abs(b)); while (b) [a, b] = [b, a % b]; return a; };
const jsRound = (x: number, n = 0) => { const f = 10 ** n; return Math.floor(x * f + (x >= 0 ? 1e-9 : -1e-9) + 0.5) / f; };

// `nice` is filled in by format.ts (avoids a circular import)
export const hooks: { nice: (x: number, fmt: string) => boolean } = { nice: () => true };

const FUNCS: Record<string, (...a: number[]) => number> = {
  sqrt: (x) => (x >= 0 ? Math.sqrt(x) : NaN), abs: Math.abs, min: Math.min, max: Math.max,
  round: jsRound, floor: (x) => Math.floor(x + 1e-9), ceil: (x) => Math.ceil(x - 1e-9),
  sin: sind, cos: cosd, tan: tand, asin: asind, acos: acosd, atan: atand,
  ln: Math.log, lg: Math.log10, log: (b, x) => Math.log(x) / Math.log(b), exp: Math.exp,
  gcd, lcm: (a, b) => { const g = gcd(a, b); return g ? Math.abs(Math.round(a) * Math.round(b)) / g : 0; },
  isInt: (x) => (isIntish(x) ? 1 : 0),
  isSquare: (x) => (isIntish(x) && x >= 0 && Math.round(Math.sqrt(Math.round(x))) ** 2 === Math.round(x) ? 1 : 0),
  sign: Math.sign, mod: (a, b) => ((a % b) + b) % b, fact,
  nCr: (n, r) => (r < 0 || r > n ? 0 : Math.round(fact(n) / (fact(r) * fact(n - r)))),
  nPr: (n, r) => (r < 0 || r > n ? 0 : Math.round(fact(n) / fact(n - r))),
};

type Tok = { t: "num"; v: number } | { t: "name"; v: string } | { t: "str"; v: string } | { t: "op"; v: string };

function lex(src: string): Tok[] {
  const out: Tok[] = [];
  let i = 0;
  while (i < src.length) {
    const c = src[i];
    if (/\s/.test(c)) { i++; continue; }
    const num = /^(\d+\.?\d*|\.\d+)(e[+-]?\d+)?/i.exec(src.slice(i));
    if (num) { out.push({ t: "num", v: parseFloat(num[0]) }); i += num[0].length; continue; }
    const name = /^[A-Za-z_]\w*/.exec(src.slice(i));
    if (name) { out.push({ t: "name", v: name[0] }); i += name[0].length; continue; }
    if (c === "'" || c === '"') { const j = src.indexOf(c, i + 1); out.push({ t: "str", v: src.slice(i + 1, j) }); i = j + 1; continue; }
    const two = src.slice(i, i + 2);
    if (["<=", ">=", "==", "!=", "&&", "||", "**"].includes(two)) { out.push({ t: "op", v: two === "**" ? "^" : two }); i += 2; continue; }
    if ("+-*/^()<>!,".includes(c)) { out.push({ t: "op", v: c }); i++; continue; }
    throw new Error(`bad char ${c}`);
  }
  return out;
}

type Node = (env: Env) => number;

function parse(src: string): Node {
  const toks = lex(src);
  let p = 0;
  const peek = () => toks[p];
  const isOp = (v: string) => peek()?.t === "op" && peek()!.v === v;
  const eat = (v: string) => { if (!isOp(v)) throw new Error(`expected ${v}`); p++; };

  function primary(): Node | string {
    const tk = toks[p++];
    if (!tk) throw new Error("end");
    if (tk.t === "num") { const v = tk.v; return () => v; }
    if (tk.t === "str") return tk.v;
    if (tk.t === "op" && tk.v === "(") { const n = or(); eat(")"); return n; }
    if (tk.t === "name") {
      if (isOp("(")) {
        p++;
        const args: (Node | string)[] = [];
        if (!isOp(")")) { args.push(orOrStr()); while (isOp(",")) { p++; args.push(orOrStr()); } }
        eat(")");
        const name = tk.v;
        if (name === "nice") {
          const [x, f] = args;
          return (env) => (hooks.nice((x as Node)(env), typeof f === "string" ? f : "auto") ? 1 : 0);
        }
        const fn = FUNCS[name];
        if (!fn) throw new Error(`unknown function ${name}`);
        return (env) => fn(...args.map((a) => (typeof a === "string" ? NaN : a(env))));
      }
      const name = tk.v;
      return (env) => {
        if (name in env) return env[name];
        if (name === "pi") return Math.PI;
        if (name === "e_num") return Math.E;
        throw new Error(`unknown name ${name}`);
      };
    }
    throw new Error(`unexpected ${tk.v}`);
  }
  const orOrStr = () => (peek()?.t === "str" ? (toks[p++] as { v: string }).v : or());
  const asNode = (n: Node | string): Node => (typeof n === "string" ? () => NaN : n);

  function unary(): Node {
    if (isOp("-")) { p++; const n = unary(); return (e) => -n(e); }
    if (isOp("+")) { p++; return unary(); }
    if (isOp("!")) { p++; const n = unary(); return (e) => (n(e) ? 0 : 1); }
    return power();
  }
  function power(): Node {
    const base = asNode(primary());
    if (isOp("^")) { p++; const ex = unary(); return (e) => { const r = Math.pow(base(e), ex(e)); return Number.isFinite(r) ? r : NaN; }; }
    return base;
  }
  function mul(): Node {
    let n = unary();
    while (isOp("*") || isOp("/")) {
      const op = String(toks[p++].v), l = n, r = unary();
      n = op === "*" ? (e) => l(e) * r(e) : (e) => { const d = r(e); return d === 0 ? NaN : l(e) / d; };
    }
    return n;
  }
  function add(): Node {
    let n = mul();
    while (isOp("+") || isOp("-")) {
      const op = String(toks[p++].v), l = n, r = mul();
      n = op === "+" ? (e) => l(e) + r(e) : (e) => l(e) - r(e);
    }
    return n;
  }
  function cmp(): Node {
    const first = add();
    const chain: [string, Node][] = [];
    while (["<", ">", "<=", ">=", "==", "!="].some(isOp)) chain.push([String(toks[p++].v), add()]);
    if (!chain.length) return first;
    return (e) => {
      let left = first(e);
      for (const [op, rn] of chain) {
        const right = rn(e);
        const ok = op === "<" ? left < right && !approx(left, right)
          : op === ">" ? left > right && !approx(left, right)
          : op === "<=" ? left < right || approx(left, right)
          : op === ">=" ? left > right || approx(left, right)
          : op === "==" ? approx(left, right) : !approx(left, right);
        if (!ok) return 0;
        left = right;
      }
      return 1;
    };
  }
  function and(): Node {
    let n = cmp();
    while (isOp("&&")) { p++; const l = n, r = cmp(); n = (e) => (l(e) && r(e) ? 1 : 0); }
    return n;
  }
  function or(): Node {
    let n = and();
    while (isOp("||")) { p++; const l = n, r = and(); n = (e) => (l(e) || r(e) ? 1 : 0); }
    return n;
  }
  const root = or();
  if (p !== toks.length) throw new Error("trailing input");
  return root;
}

const cache = new Map<string, Node>();
export function evaluate(src: unknown, env: Env): number {
  const s = String(src);
  let node = cache.get(s);
  try {
    if (!node) { node = parse(s); cache.set(s, node); }
    const v = node(env);
    return typeof v === "number" ? v : NaN;
  } catch {
    return NaN;
  }
}
