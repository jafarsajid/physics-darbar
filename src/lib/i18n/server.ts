import "server-only";
import { cookies } from "next/headers";
import { translator, type Lang } from "./dict";

export const LANG_COOKIE = "pd-lng"; // renamed when English became the default, so old choices reset

/** Language: explicit choice (cookie) → English by default, for mentor and students alike. */
export async function getLang(): Promise<Lang> {
  const c = (await cookies()).get(LANG_COOKIE)?.value;
  return c === "bn" ? "bn" : "en";
}

export async function getT() {
  const lang = await getLang();
  return { lang, t: translator(lang) };
}
