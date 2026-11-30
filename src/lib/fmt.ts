import { num, type Lang } from "@/lib/i18n/dict";

/** 63.4 → "৬৩%" (bn) / "63%" (en); null → "—". Usable on server and client. */
export const pct = (v: number | null | undefined, lang: Lang) => (v === null || v === undefined ? "—" : `${num(Math.round(v), lang)}%`);
