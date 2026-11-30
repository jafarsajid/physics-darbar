import { ComponentsSvg, RainSvg, RiverSvg, VecAddSvg } from "./geom";

type Params = Record<string, string>;
const n = (p: Params, k: string, d: number) => (p[k] !== undefined && !Number.isNaN(Number(p[k])) ? Number(p[k]) : d);
const flag = (p: Params, k: string) => p[k] !== undefined && p[k] !== "0" && p[k] !== "false";

/** Figures a note can draw with  ::fig[name]{key=value …} caption  — always to scale, from the numbers. */
export const FIGS: Record<string, (p: Params) => React.ReactElement> = {
  "vec-add": (p) => <VecAddSvg A={n(p, "A", 3)} B={n(p, "B", 4)} theta={n(p, "theta", 60)} mode={(p.mode as "tri" | "para" | "sub") ?? "para"} values={!flag(p, "novalues")} />,
  "vec-comp": (p) => <ComponentsSvg F={n(p, "F", 10)} theta={n(p, "theta", 30)} values={!flag(p, "novalues")} />,
  rain: (p) => <RainSvg r={n(p, "r", 6)} w={n(p, "w", 8)} values={!flag(p, "novalues")} />,
  river: (p) => <RiverSvg u={n(p, "u", 3)} v={n(p, "v", 5)} theta={n(p, "theta", 90)} d={n(p, "d", 100)} values={!flag(p, "novalues")} />,
};
export const FIG_NAMES = Object.keys(FIGS);

export function parseParams(s: string | undefined): Params {
  const out: Params = {};
  for (const m of (s ?? "").matchAll(/(\w+)\s*=\s*("[^"]*"|[^\s}]+)/g)) out[m[1]] = m[2].replace(/^"|"$/g, "");
  return out;
}
