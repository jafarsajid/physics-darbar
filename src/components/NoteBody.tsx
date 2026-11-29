import { renderMath } from "@/components/MathText";
import ProjectileSim from "@/components/sims/ProjectileSim";
import MotionGraphSim from "@/components/sims/MotionGraphSim";

// Simulations that can be dropped into a note with  ::sim[name]
const SIMS: Record<string, (p: { lang: "bn" | "en" }) => React.ReactElement> = {
  projectile: ProjectileSim,
  "motion-graph": MotionGraphSim,
};
export const SIM_NAMES = Object.keys(SIMS);

function inline(text: string) {
  // math first (escapes HTML), then **bold**
  return renderMath(text).replace(/\*\*(.+?)\*\*/g, "<strong>$1</strong>");
}

type Block =
  | { k: "h"; level: number; text: string }
  | { k: "p"; text: string }
  | { k: "ul"; items: string[] }
  | { k: "ol"; items: string[] }
  | { k: "callout"; text: string }
  | { k: "sim"; name: string }
  | { k: "math"; text: string };

function parse(src: string): Block[] {
  const lines = src.replace(/\r/g, "").split("\n");
  const out: Block[] = [];
  let i = 0;
  while (i < lines.length) {
    const line = lines[i];
    const tline = line.trim();
    if (!tline) { i++; continue; }
    let m: RegExpMatchArray | null;
    if ((m = tline.match(/^::sim\[([\w-]+)\]$/))) { out.push({ k: "sim", name: m[1] }); i++; continue; }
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
    while (i < lines.length && lines[i].trim() && !/^(#{1,4}\s|[-*]\s|\d+[.)]\s|>|::sim|\$\$)/.test(lines[i].trim())) buf.push(lines[i++].trim());
    out.push({ k: "p", text: buf.join("\n") });
  }
  return out;
}

/** Renders a topic note: markdown subset + KaTeX + embedded simulations. */
export default function NoteBody({ body, lang }: { body: string; lang: "bn" | "en" }) {
  return (
    <div className="space-y-3 leading-relaxed">
      {parse(body).map((b, idx) => {
        switch (b.k) {
          case "h": {
            const cls = b.level <= 2 ? "mt-6 text-xl font-semibold" : "mt-4 text-lg font-semibold";
            return <h3 key={idx} className={cls} dangerouslySetInnerHTML={{ __html: inline(b.text) }} />;
          }
          case "p": return <p key={idx} dangerouslySetInnerHTML={{ __html: inline(b.text) }} />;
          case "math": return <div key={idx} className="overflow-x-auto" dangerouslySetInnerHTML={{ __html: renderMath(b.text) }} />;
          case "ul": return <ul key={idx} className="list-disc space-y-1 pl-6">{b.items.map((x, j) => <li key={j} dangerouslySetInnerHTML={{ __html: inline(x) }} />)}</ul>;
          case "ol": return <ol key={idx} className="list-decimal space-y-1 pl-6">{b.items.map((x, j) => <li key={j} dangerouslySetInnerHTML={{ __html: inline(x) }} />)}</ol>;
          case "callout": return <div key={idx} className="rounded-lg border-l-4 border-accent bg-surface-2 p-3" dangerouslySetInnerHTML={{ __html: inline(b.text) }} />;
          case "sim": {
            const Sim = SIMS[b.name];
            return Sim ? <Sim key={idx} lang={lang} /> : null;
          }
        }
      })}
    </div>
  );
}
