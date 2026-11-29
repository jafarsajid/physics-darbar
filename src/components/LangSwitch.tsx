"use client";

import { useRouter } from "next/navigation";
import type { Lang } from "@/lib/i18n/dict";

export default function LangSwitch({ lang, className = "" }: { lang: Lang; className?: string }) {
  const router = useRouter();
  function set(next: Lang) {
    document.cookie = `pd-lang=${next}; path=/; max-age=31536000; samesite=lax`;
    document.documentElement.lang = next;
    router.refresh();
  }
  return (
    <div className={`inline-flex overflow-hidden rounded-lg border border-border text-sm ${className}`}>
      {(["bn", "en"] as const).map((l) => (
        <button key={l} type="button" onClick={() => set(l)}
          className={`px-3 py-1.5 ${lang === l ? "bg-accent text-accent-text" : "hover:bg-surface-2"}`}>
          {l === "bn" ? "বাংলা" : "EN"}
        </button>
      ))}
    </div>
  );
}
