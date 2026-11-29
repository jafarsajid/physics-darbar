import "server-only";
import { cookies } from "next/headers";
import { translator, type Lang } from "./dict";

export const LANG_COOKIE = "pd-lang";

/** Language: explicit choice (cookie) → Bangla by default. Students get their medium at login. */
export async function getLang(): Promise<Lang> {
  const c = (await cookies()).get(LANG_COOKIE)?.value;
  return c === "en" ? "en" : "bn";
}

export async function getT() {
  const lang = await getLang();
  return { lang, t: translator(lang) };
}
