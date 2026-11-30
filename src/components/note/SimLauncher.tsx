"use client";

import { useState } from "react";
import { Play, Sparkles } from "lucide-react";
import SlideOver from "@/components/ui/SlideOver";
import { SIMS } from "@/components/sims/registry";

/** A small card in the note; ▶ opens the live simulation beside it (bottom sheet on phones). */
export default function SimLauncher({ name, init, title, lang }: { name: string; init: Record<string, string>; title: string; lang: "bn" | "en" }) {
  const [open, setOpen] = useState(false);
  const Sim = SIMS[name];
  if (!Sim) return null;
  const label = title || (lang === "bn" ? "লাইভ সিমুলেশন" : "Live simulation");
  return (
    <>
      <button type="button" onClick={() => setOpen(true)}
        className="card card-hover group flex w-full items-center gap-3 p-3 text-left">
        <span className="flex h-11 w-11 flex-none items-center justify-center rounded-full bg-accent text-accent-text transition-transform group-hover:scale-105">
          <Play size={20} fill="currentColor" />
        </span>
        <span className="min-w-0 flex-1">
          <span className="t-small flex items-center gap-1 text-accent"><Sparkles size={13} />{lang === "bn" ? "সিমুলেশন" : "Simulation"}</span>
          <span className="block font-semibold">{label}</span>
        </span>
      </button>
      <SlideOver open={open} onClose={() => setOpen(false)} title={label} size="lg" closeLabel={lang === "bn" ? "বন্ধ" : "Close"}>
        <Sim lang={lang} init={init} />
      </SlideOver>
    </>
  );
}
