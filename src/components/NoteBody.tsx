import { AlertTriangle, FlaskConical, Lightbulb, Shapes, Sigma } from "lucide-react";
import { renderMath } from "@/components/MathText";
import { FIGS, parseParams } from "@/components/figs";
import SimLauncher from "@/components/note/SimLauncher";
import Widget from "@/components/widgets/registry";
import { CqBlock, QuickCheck, Reveal } from "@/components/note/Widgets";

/**
 * Topic notes: a small markdown dialect + KaTeX, with figures, simulations and study blocks.
 *
 *   ## Section                       → section (gets a chip in the top nav)
 *   ::fig[vec-add]{A=3 B=4 theta=60} caption     → figure drawn to scale from the numbers
 *   ::sim[river]{u=3 v=5} title                    → ▶ card that opens the live simulation
 *   ::w[projectile] {"v0":20,"angle":45} || caption → interactive figure inline (see widgets/registry)
 *   :::type টাইপ ১: …  /  :::tip  /  :::mistake  /  :::formula   … :::   → coloured box
 *   :::example title  (problem) --- (solution) :::                       → solution hidden
 *   :::check  question / - [x] right / - [ ] wrong / > why  :::          → tap-to-check question
 *   :::cq title  stem / ক) part / => answer lines …  :::                 → CQ with hidden answers
 */

export const SIM_NAMES = ["projectile", "motion-graph", "vec-add", "river"];

type Lang = "bn" | "en";
type Block =
  | { k: "h"; level: number; text: string }
  | { k: "p"; text: string }
  | { k: "ul"; items: string[] }
  | { k: "ol"; items: string[] }
  | { k: "callout"; text: string }
  | { k: "math"; text: string }
  | { k: "sim"; name: string; params: Record<string, string>; title: string }
  | { k: "fig"; name: string; params: Record<string, string>; caption: string }
  | { k: "w"; name: string; params: Record<string, unknown>; caption: string }
  | { k: "box"; kind: string; title: string; body: Block[] }
  | { k: "example"; title: string; problem: Block[]; solution: Block[] }
  | { k: "check"; q: Block[]; options: { text: string; ok: boolean }[]; explain: Block[] }
  | { k: "cq"; title: string; stem: Block[]; parts: { label: string; text: string; answer: Block[] }[] };

const PART = /^(ক|খ|গ|ঘ|ঙ|চ|ছ|জ|ঝ|ঞ|ট|ঠ|[a-l])\)\s+(.*)$/;

function inline(text: string) {
  return renderMath(text).replace(/\*\*(.+?)\*\*/g, "<strong>$1</strong>");
}

function container(kind: string, title: string, lines: string[]): Block {
  if (kind === "example") {
    const cut = lines.findIndex((l) => l.trim() === "---");
    return { k: "example", title, problem: parse(lines.slice(0, cut < 0 ? lines.length : cut).join("\n")), solution: cut < 0 ? [] : parse(lines.slice(cut + 1).join("\n")) };
  }
  if (kind === "check" || kind === "mcq") {
    const q: string[] = [], ex: string[] = [], options: { text: string; ok: boolean }[] = [];
    for (const l of lines) {
      const t = l.trim();
      const m = t.match(/^[-*]\s+\[( |x|X)\]\s+(.*)$/);
      if (m) options.push({ ok: m[1].toLowerCase() === "x", text: m[2] });
      else if (t.startsWith(">")) ex.push(t.replace(/^>\s?/, ""));
      else q.push(l);
    }
    return { k: "check", q: parse(q.join("\n")), options, explain: parse(ex.join("\n")) };
  }
  if (kind === "cq") {
    const stem: string[] = [];
    const parts: { label: string; text: string; answer: string[] }[] = [];
    for (const l of lines) {
      const t = l.trim();
      const m = t.match(PART);
      if (m) parts.push({ label: m[1], text: m[2], answer: [] });
      else if (parts.length && t.startsWith("=>")) parts[parts.length - 1].answer.push(t.replace(/^=>\s?/, ""));
      else if (parts.length && parts[parts.length - 1].answer.length) parts[parts.length - 1].answer.push(l);
      else stem.push(l);
    }
    return { k: "cq", title, stem: parse(stem.join("\n")), parts: parts.map((p) => ({ label: p.label, text: p.text, answer: parse(p.answer.join("\n")) })) };
  }
  return { k: "box", kind, title, body: parse(lines.join("\n")) };
}

function parse(src: string): Block[] {
  const lines = src.replace(/\r/g, "").split("\n");
  const out: Block[] = [];
  let i = 0;
  while (i < lines.length) {
    const tline = lines[i].trim();
    if (!tline) { i++; continue; }
    let m: RegExpMatchArray | null;
    if ((m = tline.match(/^:::(\w+)\s*(.*)$/))) {
      const kind = m[1], title = m[2].trim();
      const body: string[] = [];
      let depth = 1;
      i++;
      while (i < lines.length) {
        const t = lines[i].trim();
        if (/^:::\w/.test(t)) depth++;
        else if (t === ":::") { depth--; if (depth === 0) break; }
        body.push(lines[i]);
        i++;
      }
      i++;
      out.push(container(kind, title, body));
      continue;
    }
    if ((m = tline.match(/^::w\[([\w-]+)\]\s*(\{.*?\})\s*(?:\|\|\s*(.*))?$/))) {
      let params: Record<string, unknown> = {};
      try { params = JSON.parse(m[2]); } catch { /* bad params: draw with defaults */ }
      out.push({ k: "w", name: m[1], params, caption: m[3] ?? "" }); i++; continue;
    }
    if ((m = tline.match(/^::sim\[([\w-]+)\](?:\{([^}]*)\})?\s*(.*)$/))) { out.push({ k: "sim", name: m[1], params: parseParams(m[2]), title: m[3] }); i++; continue; }
    if ((m = tline.match(/^::fig\[([\w-]+)\](?:\{([^}]*)\})?\s*(.*)$/))) { out.push({ k: "fig", name: m[1], params: parseParams(m[2]), caption: m[3] }); i++; continue; }
    if ((m = tline.match(/^(#{1,4})\s+(.*)$/))) { out.push({ k: "h", level: m[1].length, text: m[2] }); i++; continue; }
    if (tline.startsWith("$$")) {
      const buf = [tline];
      if (!(tline.length > 2 && tline.endsWith("$$") && tline !== "$$")) {
        i++;
        while (i < lines.length && !lines[i].trim().endsWith("$$")) buf.push(lines[i++]);
        if (i < lines.length) buf.push(lines[i]);
      }
      out.push({ k: "math", text: buf.join("\n") }); i++; continue;
    }
    if (tline.startsWith(">")) {
      const buf: string[] = [];
      while (i < lines.length && lines[i].trim().startsWith(">")) buf.push(lines[i++].trim().replace(/^>\s?/, ""));
      out.push({ k: "callout", text: buf.join("\n") }); continue;
    }
    if (/^[-*]\s+/.test(tline)) {
      const items: string[] = [];
      while (i < lines.length && /^[-*]\s+/.test(lines[i].trim())) items.push(lines[i++].trim().replace(/^[-*]\s+/, ""));
      out.push({ k: "ul", items }); continue;
    }
    if (/^\d+[.)]\s+/.test(tline)) {
      const items: string[] = [];
      while (i < lines.length && /^\d+[.)]\s+/.test(lines[i].trim())) items.push(lines[i++].trim().replace(/^\d+[.)]\s+/, ""));
      out.push({ k: "ol", items }); continue;
    }
    const buf: string[] = [];
    while (i < lines.length && lines[i].trim() && !/^(#{1,4}\s|[-*]\s|\d+[.)]\s|>|::|\$\$)/.test(lines[i].trim())) buf.push(lines[i++].trim());
    out.push({ k: "p", text: buf.join("\n") });
  }
  return out;
}

/** The `## ` headings of a note, in order — for the section chips. */
export function noteSections(body: string) {
  return body.replace(/\r/g, "").split("\n").filter((l) => /^##\s+/.test(l.trim())).map((l, i) => ({ id: `sec-${i + 1}`, title: l.trim().replace(/^##\s+/, "") }));
}

const BOX: Record<string, { icon: typeof Lightbulb; cls: string; bn: string; en: string }> = {
  type: { icon: Shapes, cls: "border-accent/50", bn: "টাইপ", en: "Type" },
  tip: { icon: Lightbulb, cls: "border-ok/50", bn: "টিপস", en: "Tip" },
  mistake: { icon: AlertTriangle, cls: "border-warn/60", bn: "সাধারণ ভুল", en: "Common mistake" },
  formula: { icon: Sigma, cls: "border-accent/50 bg-accent-soft", bn: "সূত্র", en: "Formula" },
};

function Blocks({ blocks, lang, counter }: { blocks: Block[]; lang: Lang; counter: { h2: number } }) {
  return (
    <>
      {blocks.map((b, idx) => {
        switch (b.k) {
          case "h": {
            if (b.level <= 2) {
              counter.h2++;
              return <h2 key={idx} id={`sec-${counter.h2}`} className="t-section scroll-mt-32 border-t border-border pt-6 text-xl first:border-0 first:pt-0" dangerouslySetInnerHTML={{ __html: inline(b.text) }} />;
            }
            return <h3 key={idx} className="mt-2 text-lg font-semibold" dangerouslySetInnerHTML={{ __html: inline(b.text) }} />;
          }
          case "p": return <p key={idx} dangerouslySetInnerHTML={{ __html: inline(b.text) }} />;
          case "math": return <div key={idx} className="overflow-x-auto py-1" dangerouslySetInnerHTML={{ __html: renderMath(b.text) }} />;
          case "ul": return <ul key={idx} className="list-disc space-y-1 pl-6">{b.items.map((x, j) => <li key={j} dangerouslySetInnerHTML={{ __html: inline(x) }} />)}</ul>;
          case "ol": return <ol key={idx} className="list-decimal space-y-1 pl-6">{b.items.map((x, j) => <li key={j} dangerouslySetInnerHTML={{ __html: inline(x) }} />)}</ol>;
          case "callout": return <div key={idx} className="rounded-[var(--radius-control)] border-l-4 border-accent bg-surface-2 p-3" dangerouslySetInnerHTML={{ __html: inline(b.text) }} />;
          case "fig": {
            const F = FIGS[b.name];
            return F ? (
              <figure key={idx} className="rounded-xl border border-border bg-surface-2 p-3">
                {F(b.params)}
                {b.caption && <figcaption className="t-small mt-1 text-center text-muted" dangerouslySetInnerHTML={{ __html: inline(b.caption) }} />}
              </figure>
            ) : null;
          }
          case "w": return <Widget key={idx} name={b.name} params={b.params} caption={b.caption ? inline(b.caption) : undefined} lang={lang} />;
          case "sim": return <SimLauncher key={idx} name={b.name} init={b.params} title={b.title} lang={lang} />;
          case "box": {
            const s = BOX[b.kind] ?? BOX.tip;
            return (
              <section key={idx} className={`card space-y-3 border-l-4 p-4 ${s.cls}`}>
                <div className="flex items-center gap-2 font-semibold"><s.icon size={17} className="flex-none text-accent" /><span dangerouslySetInnerHTML={{ __html: inline(b.title || (lang === "bn" ? s.bn : s.en)) }} /></div>
                <Blocks blocks={b.body} lang={lang} counter={counter} />
              </section>
            );
          }
          case "example":
            return (
              <section key={idx} className="card space-y-3 p-4">
                <div className="flex items-center gap-2 font-semibold"><FlaskConical size={17} className="flex-none text-accent" /><span dangerouslySetInnerHTML={{ __html: inline(b.title || (lang === "bn" ? "উদাহরণ" : "Example")) }} /></div>
                <Blocks blocks={b.problem} lang={lang} counter={counter} />
                {b.solution.length > 0 && <Reveal lang={lang}><Blocks blocks={b.solution} lang={lang} counter={counter} /></Reveal>}
              </section>
            );
          case "check":
            return (
              <QuickCheck key={idx} lang={lang} label={lang === "bn" ? "নিজে যাচাই করো" : "Check yourself"}
                q={<Blocks blocks={b.q} lang={lang} counter={counter} />}
                options={b.options.map((o) => ({ node: <span dangerouslySetInnerHTML={{ __html: inline(o.text) }} />, ok: o.ok }))}
                explain={b.explain.length ? <Blocks blocks={b.explain} lang={lang} counter={counter} /> : null} />
            );
          case "cq":
            return (
              <CqBlock key={idx} lang={lang} title={b.title || (lang === "bn" ? "সৃজনশীল প্রশ্ন" : "Creative question")}
                stem={<Blocks blocks={b.stem} lang={lang} counter={counter} />}
                parts={b.parts.map((p) => ({ label: p.label, node: <span dangerouslySetInnerHTML={{ __html: inline(p.text) }} />, answer: p.answer.length ? <Blocks blocks={p.answer} lang={lang} counter={counter} /> : null }))} />
            );
        }
      })}
    </>
  );
}

/** Renders a topic note. Server component; the interactive bits are small client widgets. */
export default function NoteBody({ body, lang }: { body: string; lang: Lang }) {
  return (
    <div className="note space-y-4 leading-relaxed">
      <Blocks blocks={parse(body)} lang={lang} counter={{ h2: 0 }} />
    </div>
  );
}
