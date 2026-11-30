"use client";

import Link from "next/link";
import { useState } from "react";
import { num, type Lang } from "@/lib/i18n/dict";

export type HeatCell = { c: number; n: number } | undefined;

/** Diverging fill: red (0 %) → neutral gray (60 %) → green (100 %). The % is printed in every cell. */
export function heatColor(a: number) {
  if (a < 0.6) return `color-mix(in oklab, var(--danger) ${Math.round(((0.6 - a) / 0.6) * 70 + 8)}%, var(--surface-2))`;
  return `color-mix(in oklab, var(--ok) ${Math.round(((a - 0.6) / 0.4) * 70 + 8)}%, var(--surface-2))`;
}

/** Rows = students, columns = chapters. Tap a row to open that student's report. */
export default function Heatmap({ rows, cols, cells, minN, lang, hrefBase, labels }: {
  rows: { id: string; name: string }[]; cols: { id: string; label: string; short: string }[];
  cells: Record<string, Record<string, { c: number; n: number }>>; minN: number;
  lang: Lang; hrefBase: string; labels: { answers: string; few: string };
}) {
  const fmtPct = (v: number) => `${num(Math.round(v), lang)}%`;
  const hrefFor = (id: string) => `${hrefBase}${id}`;
  const [tip, setTip] = useState<{ r: string; c: string } | null>(null);
  return (
    <div className="overflow-x-auto">
      <table className="w-full border-separate" style={{ borderSpacing: 2 }}>
        <thead>
          <tr>
            <th className="sticky left-0 z-10 bg-surface" />
            {cols.map((c) => (
              <th key={c.id} title={c.label} className="min-w-[44px] px-1 pb-1 text-center text-xs font-medium text-muted">{num(c.short, lang)}</th>
            ))}
          </tr>
        </thead>
        <tbody>
          {rows.map((r) => (
            <tr key={r.id}>
              <th className="sticky left-0 z-10 max-w-[9rem] truncate bg-surface pr-2 text-left text-sm font-normal">
                <Link href={hrefFor(r.id)} className="hover:text-accent">{r.name}</Link>
              </th>
              {cols.map((c) => {
                const v = cells[r.id]?.[c.id];
                const a = v && v.n ? v.c / v.n : null;
                const open = tip?.r === r.id && tip?.c === c.id;
                return (
                  <td key={c.id} className="relative p-0">
                    <button type="button" onMouseEnter={() => setTip({ r: r.id, c: c.id })} onMouseLeave={() => setTip(null)}
                      onClick={() => setTip(open ? null : { r: r.id, c: c.id })}
                      className={`flex h-10 w-full min-w-[44px] items-center justify-center rounded-md text-xs font-medium ${a === null ? "text-muted" : "text-text"} ${v && v.n < minN ? "opacity-60" : ""}`}
                      style={{ background: a === null ? "var(--surface-2)" : heatColor(a) }}
                      aria-label={`${r.name} · ${c.label}: ${a === null ? "—" : fmtPct(a * 100)}`}>
                      {a === null ? "·" : fmtPct(a * 100)}
                    </button>
                    {open && v && (
                      <div className="pointer-events-none absolute bottom-full left-1/2 z-20 mb-1 w-max max-w-[14rem] -translate-x-1/2 rounded-lg border border-border bg-surface px-2.5 py-1.5 text-xs shadow-[var(--shadow)]">
                        <div className="font-semibold">{r.name}</div>
                        <div className="text-muted">{c.label}</div>
                        <div>{fmtPct((v.c / v.n) * 100)} · {num(v.c, lang)}/{num(v.n, lang)} {labels.answers}{v.n < minN ? ` · ${labels.few}` : ""}</div>
                      </div>
                    )}
                  </td>
                );
              })}
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  );
}
