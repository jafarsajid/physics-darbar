/** Which program ("room") the mentor is working in. "all" or missing = every program. */
export const PROGRAM_COOKIE = "pd-program";
export const ALL_PROGRAMS = "all";

export function setProgramCookie(id: string | null) {
  document.cookie = `${PROGRAM_COOKIE}=${id ?? ALL_PROGRAMS}; path=/; max-age=31536000; samesite=lax`;
}
