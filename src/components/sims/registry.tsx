"use client";

import ProjectileSim from "./ProjectileSim";
import MotionGraphSim from "./MotionGraphSim";
import VectorAddSim from "./VectorAddSim";
import RiverBoatSim from "./RiverBoatSim";

type SimProps = { lang: "bn" | "en"; init?: Record<string, string> };
/** Live simulations a note can open with  ::sim[name]{key=value} Title */
export const SIMS: Record<string, (p: SimProps) => React.ReactElement> = {
  projectile: ProjectileSim,
  "motion-graph": MotionGraphSim,
  "vec-add": VectorAddSim,
  river: RiverBoatSim,
};
