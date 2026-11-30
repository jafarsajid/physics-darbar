"use client";

import { useEffect, useState } from "react";
import type { WProps } from "./kit";
import { EnergyRamp, FreeFall, MotionGraph, Projectile } from "./motion";
import { CircularMotion, Collision, ForceDiagram, ForceTime, Orbit } from "./forces";
import { Shm, Wave } from "./waves";
import { Circuit, Decay, FieldLines, Rays } from "./em";
import { Conic, FunctionPlotter, NumberLine, RightTriangle, SequenceBars, TrigGraph, UnitCircle, Vector2D, Venn } from "./math";

/** Interactive figures, by name. Notes use  ::w[name]{json params} caption ; questions carry {widget, params, caption}. */
export const WIDGETS: Record<string, (p: WProps) => React.ReactElement> = {
  "motion-graph": MotionGraph, "free-fall": FreeFall, projectile: Projectile, "energy-ramp": EnergyRamp,
  "force-diagram": ForceDiagram, collision: Collision, "force-time": ForceTime, "circular-motion": CircularMotion, orbit: Orbit,
  shm: Shm, wave: Wave,
  "unit-circle": UnitCircle, "right-triangle": RightTriangle, "trig-graph": TrigGraph, "function-plotter": FunctionPlotter,
  "number-line": NumberLine, "vector-2d": Vector2D,
  "field-lines": FieldLines, circuit: Circuit, rays: Rays, decay: Decay, venn: Venn, conic: Conic, "sequence-bars": SequenceBars,
};

export default function Widget({ name, params, caption, lang }: { name: string; params: Record<string, unknown>; caption?: string; lang: "bn" | "en" }) {
  const W = WIDGETS[name];
  // drawn after mount: floating-point maths can differ by a hair between server and browser
  const [ready, setReady] = useState(false);
  useEffect(() => setReady(true), []);
  if (!W) return null;
  return (
    <figure className="card my-4 space-y-3 p-3 sm:p-4">
      {ready ? <W p={params} lang={lang} /> : <div className="h-48 animate-pulse rounded-lg bg-surface-2" />}
      {caption && <figcaption className="text-sm leading-relaxed text-muted" dangerouslySetInnerHTML={{ __html: caption }} />}
    </figure>
  );
}
