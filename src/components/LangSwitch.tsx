"use client";

import { useTransition } from "react";
import { useRouter } from "next/navigation";
import type { Lang } from "@/lib/i18n/dict";

/** EN | বাংলা segmented switch (English is the default). */
export default function LangSwitch({ lang, className = "" }: { lang: Lang; className?: string }) {
  const router = useRouter();
  const [pending, start] = useTransition();
  function set(next: Lang) {
    if (next === lang) return;
    document.cookie = `pd-lng=${next}; path=/; max-age=31536000; samesite=lax`;
    document.documentElement.lang = next;
    start(() => router.refresh());
  }
  return (
    <div className={`inline-flex h-9 overflow-hidden rounded-[var(--radius-control)] border border-border text-sm ${pending ? "opacity-60" : ""} ${className}`}>
      {(["en", "bn"] as const).map((l) => (
        <button key={l} type="button" onClick={() => set(l)} aria-pressed={lang === l}
          className={`px-3 ${lang === l ? "bg-accent-soft font-semibold text-text" : "text-muted hover:bg-surface-2"}`}>
          {l === "bn" ? "বাংলা" : "EN"}
        </button>
      ))}
    </div>
  );
}
