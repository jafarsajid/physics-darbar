import { num, type Lang } from "@/lib/i18n/dict";

/** 63.4 → "৬৩%" (bn) / "63%" (en); null → "—". Usable on server and client. */
export const pct = (v: number | null | undefined, lang: Lang) => (v === null || v === undefined ? "—" : `${num(Math.round(v), lang)}%`);

const PART_BN = ["ক", "খ", "গ", "ঘ", "ঙ", "চ", "ছ", "জ", "ঝ", "ঞ", "ট", "ঠ", "ড", "ঢ", "ণ", "ত", "থ", "দ", "ধ", "ন"];
/** CQ part label by position: ক, খ, গ … (bn) / a, b, c … (en). Any number of parts. */
export const partLabel = (i: number, lang: Lang) =>
  lang === "bn" ? (PART_BN[i] ?? `${num(i + 1, lang)}`) : i < 26 ? String.fromCharCode(97 + i) : String(i + 1);
