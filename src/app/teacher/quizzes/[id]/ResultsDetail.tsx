import MathText from "@/components/MathText";
import { createClient } from "@/lib/supabase/server";
import { num, translator, type Lang } from "@/lib/i18n/dict";
import { pct } from "@/lib/fmt";

type Q = { id: string; body: string; format: string; options: { key: string; text: string }[]; correct: string | null; marks: number; part: string | null };
type At = { id: string; name: string };

/**
 * One exam's result in depth: every question (how many got it, which wrong option pulled them),
 * and a student × question grid. MCQ is marked automatically; CQ parts show the marks given.
 */
export default async function ResultsDetail({ questions, attempts, lang }: { questions: Q[]; attempts: At[]; lang: Lang }) {
  const t = translator(lang);
  if (!attempts.length || !questions.length) return null;
  const supabase = await createClient();
  const { data } = await supabase.from("answers").select("attempt_id, question_id, chosen, is_correct, marks_awarded")
    .in("attempt_id", attempts.map((a) => a.id));
  const cell = new Map((data ?? []).map((a) => [`${a.attempt_id}:${a.question_id}`, a]));

  const stats = questions.map((q) => {
    const rows = attempts.map((a) => cell.get(`${a.id}:${q.id}`)).filter(Boolean);
    const right = rows.filter((r) => r!.is_correct).length;
    const picks = new Map<string, number>();
    rows.forEach((r) => { const k = r!.chosen?.[0]; if (k) picks.set(k, (picks.get(k) ?? 0) + 1); });
    const marks = q.format === "cq" ? rows.reduce((s, r) => s + Number(r!.marks_awarded ?? 0), 0) : 0;
    return { q, n: rows.length, right, picks, marks, acc: rows.length ? (q.format === "cq" ? marks / (rows.length * q.marks) : right / rows.length) : null };
  });
  const tone = (a: number | null) => (a === null ? "text-muted" : a < 0.5 ? "text-danger" : a < 0.7 ? "text-warn" : "text-ok");

  return (
    <div className="mt-6 space-y-6">
      {/* Question by question */}
      <section className="card p-4">
        <h2 className="t-section mb-3">{t("rp.perQuestion")}</h2>
        <ol className="divide-y divide-border">
          {stats.map(({ q, n, picks, acc, marks }, i) => (
            <li key={q.id} className="space-y-2 py-3 first:pt-0">
              <div className="flex gap-3">
                <span className="num w-7 flex-none text-sm text-muted">{q.part ? `${q.part}.` : `${num(i + 1, lang)}.`}</span>
                <MathText text={q.body} className="min-w-0 flex-1 text-sm line-clamp-3" />
                <span className={`num w-12 flex-none text-right font-semibold ${tone(acc)}`}>{acc === null ? "—" : pct(acc * 100, lang)}</span>
              </div>
              {q.format !== "cq" && n > 0 && (
                <div className="ml-10 grid grid-cols-2 gap-1.5 sm:grid-cols-4">
                  {q.options.map((o) => {
                    const c = picks.get(o.key) ?? 0;
                    const ok = o.key === q.correct;
                    return (
                      <div key={o.key} className={`relative overflow-hidden rounded-md border px-2 py-1 text-xs ${ok ? "border-ok/60" : "border-border"}`} title={o.text}>
                        <div className={`absolute inset-y-0 left-0 ${ok ? "bg-ok/20" : "bg-danger/15"}`} style={{ width: `${(c / n) * 100}%` }} />
                        <span className="relative flex items-center gap-1">
                          <b>{o.key.toUpperCase()}</b><MathText text={o.text} className="min-w-0 flex-1 truncate [&>*]:inline" /><span className="num">{num(c, lang)}</span>{ok && "✓"}
                        </span>
                      </div>
                    );
                  })}
                </div>
              )}
              {q.format === "cq" && n > 0 && <p className="t-small ml-10 text-muted">{t("cq.total")} {num(marks, lang)}/{num(n * q.marks, lang)}</p>}
            </li>
          ))}
        </ol>
      </section>

      {/* Student × question */}
      <section className="card p-4">
        <h2 className="t-section mb-3">{t("rp.grid")}</h2>
        <div className="overflow-x-auto">
          <table className="text-xs">
            <thead>
              <tr>
                <th className="sticky left-0 bg-surface pr-3 text-left font-medium text-muted" />
                {questions.map((q, i) => <th key={q.id} className="num min-w-[28px] px-0.5 pb-1 text-center font-medium text-muted">{q.part ?? num(i + 1, lang)}</th>)}
              </tr>
            </thead>
            <tbody>
              {attempts.map((a) => (
                <tr key={a.id}>
                  <td className="sticky left-0 max-w-[10rem] truncate bg-surface py-0.5 pr-3 text-sm">{a.name}</td>
                  {questions.map((q) => {
                    const c = cell.get(`${a.id}:${q.id}`);
                    const v = !c ? null : q.format === "cq" ? (c.marks_awarded === null ? null : Number(c.marks_awarded) / q.marks) : c.is_correct ? 1 : c.chosen ? 0 : -1;
                    const cls = v === null ? "bg-surface-2" : v === -1 ? "bg-surface-2 text-muted" : v >= 1 ? "bg-ok/70 text-white" : v > 0 ? "bg-warn/70" : "bg-danger/70 text-white";
                    const label = v === null ? "" : v === -1 ? "–" : q.format === "cq" ? num(Number(c!.marks_awarded), lang) : v ? "✓" : "✗";
                    return <td key={q.id} className="p-0.5"><div className={`flex h-7 items-center justify-center rounded ${cls}`}>{label}</div></td>;
                  })}
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      </section>
    </div>
  );
}
