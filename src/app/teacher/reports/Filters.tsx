"use client";

import { useRouter } from "next/navigation";

type Opt = { id: string; label: string };

/** Program type → program → batch → student, as dropdowns in one row (wraps on phones). */
export default function ReportFilters({ lang, cat, cats, program, programs, batch, batches, students, base }: {
  lang: "bn" | "en";
  cat: string | null; cats: Opt[];
  program: string | null; programs: (Opt & { cat: string })[];
  batch: string | null; batches: Opt[];
  students: Opt[];
  base: Record<string, string | undefined>;   // other params to keep (days, subject)
}) {
  const router = useRouter();
  const bn = lang === "bn";
  const go = (patch: Record<string, string | null | undefined>) => {
    const p = new URLSearchParams();
    const next = { ...base, cat: cat ?? undefined, p: program ?? "all", batch: batch ?? undefined, ...patch };
    Object.entries(next).forEach(([k, v]) => { if (v) p.set(k, v); });
    router.push(`/teacher/reports?${p}`);
  };
  const shownPrograms = programs.filter((p) => !cat || p.cat === cat);
  const sel = "input !h-10 !min-h-0 !w-full !py-0 text-sm";
  return (
    <div className="mb-5 grid grid-cols-2 gap-2 md:grid-cols-4">
      <select className={sel} aria-label={bn ? "ধরন" : "Type"} value={cat ?? ""} onChange={(e) => go({ cat: e.target.value || undefined, p: "all", batch: undefined })}>
          <option value="">{bn ? "সব ধরন" : "All types"}</option>
        {cats.map((c) => <option key={c.id} value={c.id}>{c.label}</option>)}
      </select>
      <select className={sel} aria-label={bn ? "প্রোগ্রাম" : "Program"} value={program ?? ""}
        onChange={(e) => go({ p: e.target.value || "all", batch: undefined })}>
        <option value="">{bn ? "সব প্রোগ্রাম" : "All programs"}</option>
        {shownPrograms.map((p) => <option key={p.id} value={p.id}>{p.label}</option>)}
      </select>
      <select className={sel} aria-label={bn ? "ব্যাচ" : "Batch"} value={batch ?? ""} onChange={(e) => go({ batch: e.target.value || undefined })}>
        <option value="">{bn ? "সব ব্যাচ" : "All batches"}</option>
        {batches.map((b) => <option key={b.id} value={b.id}>{b.label}</option>)}
      </select>
      <select className={sel} aria-label={bn ? "শিক্ষার্থী" : "Student"} value="" onChange={(e) => e.target.value && router.push(`/teacher/reports/${e.target.value}`)}>
        <option value="">{bn ? `শিক্ষার্থী (${students.length})` : `Student (${students.length})`}</option>
        {students.map((s) => <option key={s.id} value={s.id}>{s.label}</option>)}
      </select>
    </div>
  );
}
