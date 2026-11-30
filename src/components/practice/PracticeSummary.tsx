import { Gauge, PieChart, RotateCcw, Target, Zap, ShieldAlert } from "lucide-react";
import { createAdminClient } from "@/lib/supabase/admin";
import { getSyllabus } from "@/lib/syllabus";
import { pick, type Lang } from "@/lib/i18n/dict";
import { TARGET_MS, practiceCounts, progressFor, summary, topicWeights } from "@/lib/practice";

/** Mentor view of a student's self-practice: readiness, coverage, weakest topics, habits. */
export default async function PracticeSummary({ studentId, subjectIds, lang, t }: {
  studentId: string; subjectIds: string[]; lang: Lang; t: (k: string) => string;
}) {
  const syllabus = (await getSyllabus()).filter((s) => subjectIds.includes(s.id));
  const admin = createAdminClient();
  const allTopics = syllabus.flatMap((s) => s.chapters.flatMap((c) => c.topics.map((tp) => ({ ...tp, subject: s.id }))));
  const [counts, weights, prog, { data: recent }, { count: due }] = await Promise.all([
    practiceCounts(allTopics.map((x) => x.id)),
    topicWeights(allTopics.map((x) => x.id)),
    progressFor(studentId, allTopics.map((x) => x.id)),
    admin.from("practice_attempts").select("is_correct, time_ms, confidence").eq("student_id", studentId)
      .order("created_at", { ascending: false }).limit(200),
    admin.from("mistake_cards").select("item_id", { count: "exact", head: true }).eq("student_id", studentId)
      .eq("retired", false).lte("due_at", new Date().toISOString()),
  ]);
  const r = recent ?? [];
  if (!r.length) return <p className="card p-4 text-sm text-muted">{t("practice.none")}</p>;
  const careless = r.filter((a) => !a.is_correct && a.time_ms < 0.4 * TARGET_MS).length;
  const overconf = r.filter((a) => !a.is_correct && a.confidence === "sure").length;
  const lucky = r.filter((a) => a.is_correct && a.confidence === "guess").length;

  return (
    <div className="space-y-3">
      {syllabus.map((s) => {
        const ids = allTopics.filter((x) => x.subject === s.id && (counts.get(x.id) ?? 0) > 0).map((x) => x.id);
        if (!ids.length) return null;
        const sum = summary(ids, prog, weights);
        const weak = ids.map((id) => ({ id, p: prog.get(id)! })).filter((x) => x.p.n > 0 && x.p.mastery < 60)
          .sort((a, b) => a.p.mastery - b.p.mastery).slice(0, 5);
        return (
          <div key={s.id} className="card p-4">
            <div className="flex flex-wrap items-center gap-x-4 gap-y-1">
              <span className="flex-1 font-medium">{pick(s, "name", lang)}</span>
              <span className="flex items-center gap-1 text-sm"><Gauge size={14} className="text-accent" /><b className="tabular-nums">{sum.readiness}</b>/100</span>
              <span className="flex items-center gap-1 text-sm"><PieChart size={14} className="text-accent" /><b className="tabular-nums">{sum.coverage}%</b></span>
            </div>
            {weak.length > 0 && (
              <ul className="mt-3 space-y-1.5">
                {weak.map(({ id, p }) => {
                  const tp = allTopics.find((x) => x.id === id)!;
                  return (
                    <li key={id} className="flex items-center gap-2 text-sm">
                      <Target size={14} className="text-danger" />
                      <span className="flex-1 truncate">{pick(tp, "name", lang)}</span>
                      <span className="tabular-nums text-muted">{p.accuracy}% · {p.n}</span>
                    </li>
                  );
                })}
              </ul>
            )}
          </div>
        );
      })}
      <div className="grid grid-cols-2 gap-2 sm:grid-cols-4">
        {[
          { I: RotateCcw, l: t("practice.review"), v: due ?? 0 },
          { I: Zap, l: t("practice.careless"), v: careless },
          { I: ShieldAlert, l: t("practice.overconf"), v: overconf },
          { I: Target, l: t("practice.lucky"), v: lucky },
        ].map(({ I, l, v }) => (
          <div key={l} className="card p-3">
            <div className="flex items-center gap-1.5 text-xs text-muted"><I size={14} />{l}</div>
            <div className="mt-1 text-xl font-semibold tabular-nums">{v}</div>
          </div>
        ))}
      </div>
    </div>
  );
}
