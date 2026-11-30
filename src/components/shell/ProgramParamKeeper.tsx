"use client";

import { useEffect } from "react";
import { useRouter } from "next/navigation";

/**
 * Keeps this tab's program (?p=) while moving around the mentor area, so one tab can stay on
 * HSC-28 and another on CSCA-27. Links that already say which program they want are left alone.
 */
export default function ProgramParamKeeper() {
  const router = useRouter();
  useEffect(() => {
    const onClick = (e: MouseEvent) => {
      if (e.defaultPrevented || e.button !== 0 || e.metaKey || e.ctrlKey || e.shiftKey || e.altKey) return;
      const a = (e.target as Element | null)?.closest?.("a");
      if (!a || a.target === "_blank" || a.hasAttribute("download")) return;
      const p = new URLSearchParams(window.location.search).get("p");
      if (!p) return;
      const url = new URL(a.href, window.location.href);
      if (url.origin !== window.location.origin || !url.pathname.startsWith("/teacher") || url.searchParams.has("p")) return;
      url.searchParams.set("p", p);
      e.preventDefault();
      e.stopPropagation();
      router.push(url.pathname + url.search + url.hash);
    };
    document.addEventListener("click", onClick, true);
    return () => document.removeEventListener("click", onClick, true);
  }, [router]);
  return null;
}
