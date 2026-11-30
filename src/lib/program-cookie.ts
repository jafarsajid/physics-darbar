/** Which program ("room") the mentor is working in. "all" or missing = every program. */
export const PROGRAM_COOKIE = "pd-program";
export const ALL_PROGRAMS = "all";

export function setProgramCookie(id: string | null) {
  document.cookie = `${PROGRAM_COOKIE}=${id ?? ALL_PROGRAMS}; path=/; max-age=31536000; samesite=lax`;
}

/** Add this tab's program (?p=) to a mentor-area link, so navigating doesn't lose it. Client only. */
export function withP(href: string) {
  if (typeof window === "undefined") return href;
  const p = new URLSearchParams(window.location.search).get("p");
  if (!p || !href.startsWith("/teacher")) return href;
  const url = new URL(href, window.location.origin);
  if (!url.searchParams.has("p")) url.searchParams.set("p", p);
  return url.pathname + url.search + url.hash;
}
