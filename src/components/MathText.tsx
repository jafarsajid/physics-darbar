import katex from "katex";

function escapeHtml(s: string) {
  return s.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;");
}

function tex(src: string, display: boolean) {
  try {
    return katex.renderToString(src, { displayMode: display, throwOnError: false, strict: "ignore" });
  } catch {
    return `<code>${escapeHtml(src)}</code>`;
  }
}

/** Renders plain text with $inline$ and $$display$$ math. Safe: non-math text is escaped. */
export function renderMath(text: string) {
  const parts: string[] = [];
  const re = /\$\$([\s\S]+?)\$\$|\$([^$\n]+?)\$/g;
  let last = 0;
  let m: RegExpExecArray | null;
  while ((m = re.exec(text))) {
    parts.push(escapeHtml(text.slice(last, m.index)).replace(/\n/g, "<br/>"));
    parts.push(m[1] !== undefined ? tex(m[1], true) : tex(m[2], false));
    last = m.index + m[0].length;
  }
  parts.push(escapeHtml(text.slice(last)).replace(/\n/g, "<br/>"));
  return parts.join("");
}

export default function MathText({ text, className }: { text: string | null | undefined; className?: string }) {
  if (!text) return null;
  return <div className={className} dangerouslySetInnerHTML={{ __html: renderMath(text) }} />;
}
