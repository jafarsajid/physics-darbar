/** Group a flat, ordered question list into blocks: a CQ stem with its parts, or a single MCQ. */
export type StemLike = { id: string; body: string; image_path: string | null };
type QLike = { id: string; format: "mcq" | "cq" | string; stem_id: string | null; stems?: StemLike | null };
export type Block<T extends QLike> =
  | { kind: "cq"; key: string; stem: StemLike | null; parts: T[] }
  | { kind: "mcq"; key: string; q: T };

export function toBlocks<T extends QLike>(list: T[]): Block<T>[] {
  const out: Block<T>[] = [];
  const byStem = new Map<string, Extract<Block<T>, { kind: "cq" }>>();
  for (const q of list) {
    if (q.format === "cq" && q.stem_id) {
      const b = byStem.get(q.stem_id);
      if (b) { b.parts.push(q); continue; }
      const nb = { kind: "cq" as const, key: q.stem_id, stem: q.stems ?? null, parts: [q] };
      byStem.set(q.stem_id, nb); out.push(nb);
    } else out.push({ kind: "mcq", key: q.id, q });
  }
  return out;
}
