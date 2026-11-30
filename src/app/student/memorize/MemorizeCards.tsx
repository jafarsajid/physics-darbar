"use client";

import { useState } from "react";
import { Check, RotateCcw, Star } from "lucide-react";
import { markCard } from "./actions";

export type Group = { id: string; title: string; whyHtml: string; items: { id: string; star: boolean; qHtml: string; aHtml: string; noteHtml: string }[] };

export default function MemorizeCards({ groups, known: init, text }: { groups: Group[]; known: Record<string, boolean>; text: Record<string, string> }) {
  const [known, setKnown] = useState(init);
  const [open, setOpen] = useState<Record<string, boolean>>({});
  const [g, setG] = useState(groups[0].id);
  const group = groups.find((x) => x.id === g)!;
  const done = (gr: Group) => gr.items.filter((i) => known[i.id]).length;
  const mark = (id: string, k: boolean) => { setKnown((s) => ({ ...s, [id]: k })); markCard(id, k); };

  return (
    <div className="space-y-3">
      <div className="flex gap-2 overflow-x-auto pb-1">
        {groups.map((gr) => (
          <button key={gr.id} type="button" onClick={() => setG(gr.id)}
            className={`whitespace-nowrap rounded-full border px-3 py-1 text-sm ${gr.id === g ? "border-accent bg-accent text-accent-text" : "border-border"}`}>
            {gr.title} <span className="tabular-nums opacity-70">{done(gr)}/{gr.items.length}</span>
          </button>
        ))}
      </div>
      {group.whyHtml && <p className="text-sm text-muted" dangerouslySetInnerHTML={{ __html: group.whyHtml }} />}
      <div className="grid gap-2 sm:grid-cols-2">
        {group.items.map((i) => (
          <div key={i.id} className={`card p-3 ${known[i.id] ? "border-emerald-600/50" : ""}`}>
            <button type="button" className="flex w-full items-center gap-2 text-left" onClick={() => setOpen((s) => ({ ...s, [i.id]: !s[i.id] }))}>
              {i.star && <Star size={13} className="shrink-0 fill-amber-400 text-amber-400" />}
              <span className="flex-1" dangerouslySetInnerHTML={{ __html: i.qHtml }} />
              {open[i.id] ? <span className="font-medium text-accent" dangerouslySetInnerHTML={{ __html: i.aHtml }} /> : <span className="text-muted">?</span>}
            </button>
            {open[i.id] && (
              <div className="mt-2 space-y-2">
                {i.noteHtml && <p className="text-xs text-muted" dangerouslySetInnerHTML={{ __html: i.noteHtml }} />}
                <div className="flex gap-2">
                  <button type="button" className="btn-ghost btn-sm" onClick={() => mark(i.id, false)}><RotateCcw size={14} />{text.again}</button>
                  <button type="button" className="btn-ghost btn-sm" onClick={() => mark(i.id, true)}><Check size={14} className="text-emerald-600" />{text.gotIt}</button>
                </div>
              </div>
            )}
          </div>
        ))}
      </div>
    </div>
  );
}
