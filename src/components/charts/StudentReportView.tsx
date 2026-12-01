import { CircleHelp, Send, Trophy, TriangleAlert, Zap, Brain, CalendarClock, Dumbbell, NotebookPen } from "lucide-react";
import { fmtDate, num, translator, type Key, type Lang } from "@/lib/i18n/dict";
import { MIN_N, type Report } from "@/lib/reports";
import TrendLine from "./TrendLine";
import AccBars from "./AccBars";
import { MistakesList, WeakAreas } from "./ReportBlocks";
import { pct } from "@/lib/fmt";

function Tile({ icon: Icon, label, value, tone }: { icon: typeof Trophy; label: string; value: React.ReactNode; tone?: string }) {
  return (
    <div className="card p-4">
      <div className="t-small flex items-center gap-1.5 text-muted"><Icon size={15} />{label}</div>
      <div className={`num mt-1 text-2xl font-semibold ${tone ?? ""}`}>{value}</div>
    </div>
  );
}

/** One student's report. Mentor sees "give practice" buttons; the student sees the same picture without them. */
export default function StudentReportView({ r, lang, studentId, mentor }: { r: Report; lang: Lang; studentId: string; mentor: boolean }) {
  const t = translator(lang);
  const s = r.students[0];
  const fp = (v: number) => pct(v, lang);
  const series = r.attemptsSeries.map((a) => ({ label: fmtDate(a.at, lang).split(",")[0], value: a.pct }));
  const levels = (["board", "admission", "csca"] as const).filter((k) => r.standards[k]?.n)
    .map((k) => ({ id: k, label: t(`std.${k}` as Key), ...r.standards[k] }));
  const wrong = r.mistakes.rushed + r.mistakes.concept;

  return (
    <div className="space-y-5">
      <div className="grid grid-cols-2 gap-3 lg:grid-cols-3">
        <Tile icon={Trophy} label={t("rp.kAvg")} value={pct(s?.avgPct, lang)}
          tone={s?.avgPct == null ? "" : s.avgPct < 50 ? "text-danger" : s.avgPct < 70 ? "text-warn" : "text-ok"} />
        <Tile icon={Send} label={t("rp.kCompletion")} value={`${num(s?.submitted ?? 0, lang)}/${num(s?.assigned ?? 0, lang)}`} />
        <Tile icon={TriangleAlert} label={t("rp.missedN").trim()} value={num(s?.missed ?? 0, lang)} tone={s?.missed ? "text-danger" : ""} />
        <Tile icon={CircleHelp} label={t("rp.kAnswers")} value={num(s?.answered ?? 0, lang)} />
        <Tile icon={Dumbbell} label={lang === "bn" ? "প্র্যাকটিস ও মক" : "Practice & mock"}
          value={s?.practice ? <>{num(s.practice, lang)}<span className="t-small ml-1.5 font-normal text-muted">✓{pct((s.practiceAcc ?? 0) * 100, lang)}</span></> : "—"} />
        <Tile icon={NotebookPen} label={lang === "bn" ? "ভুলের খাতায় খোলা" : "Open in mistake notebook"} value={num(s?.openMistakes ?? 0, lang)}
          tone={(s?.openMistakes ?? 0) > 10 ? "text-warn" : ""} />
      </div>

      <section className="card p-4">
        <h2 className="t-section mb-2">{t("rp.scoreTrend")}</h2>
        <TrendLine points={series} empty={t("rp.noData")} lang={lang} />
      </section>

      <div className="grid gap-5 lg:grid-cols-2">
        <section className="card p-4">
          <h2 className="t-section mb-3">{t("rp.byChapter")}</h2>
          {r.chapterBars.length ? <AccBars items={r.chapterBars} fmtPct={fp} minN={MIN_N} fewLabel={t("rp.few")} lang={lang} /> : <p className="text-sm text-muted">{t("rp.noData")}</p>}
        </section>
        <section className="card p-4">
          <h2 className="t-section mb-3">{r.topics[0]?.kind === "chapter" ? t("rp.weakChapters") : t("rp.weakTopics")}</h2>
          <WeakAreas rows={r.topics} lang={lang} target={mentor ? { kind: "student", id: studentId } : null} />
        </section>
      </div>

      <div className="grid gap-5 lg:grid-cols-2">
        <section className="card p-4">
          <h2 className="t-section mb-3">{t("rp.levels")}</h2>
          {levels.length ? <AccBars items={levels} fmtPct={fp} minN={MIN_N} fewLabel={t("rp.few")} lang={lang} /> : <p className="text-sm text-muted">{t("rp.noData")}</p>}
        </section>
        <section className="card p-4">
          <h2 className="t-section mb-3">{t("rp.mistakes")}</h2>
          {wrong === 0 ? <p className="text-sm text-muted">{t("rp.noData")}</p> : (
            <>
              <div className="flex h-3 overflow-hidden rounded-full bg-surface-2" style={{ gap: 2 }}>
                <div style={{ width: `${(r.mistakes.rushed / wrong) * 100}%`, background: "var(--warn)" }} />
                <div style={{ width: `${(r.mistakes.concept / wrong) * 100}%`, background: "var(--danger)" }} />
              </div>
              <div className="mt-3 grid grid-cols-2 gap-3 text-sm">
                <div><p className="flex items-center gap-1.5"><Zap size={15} className="text-warn" />{t("rp.rushed")}</p>
                  <p className="num text-xl font-semibold">{num(r.mistakes.rushed, lang)}</p><p className="t-small text-muted">{t("rp.rushedHint")}</p></div>
                <div><p className="flex items-center gap-1.5"><Brain size={15} className="text-danger" />{t("rp.concept")}</p>
                  <p className="num text-xl font-semibold">{num(r.mistakes.concept, lang)}</p></div>
              </div>
            </>
          )}
        </section>
      </div>
      {mentor && (
        <section className="card p-4">
          <h2 className="t-section mb-2">{t("rp.mistakeList")}</h2>
          <MistakesList rows={r.mistakesList} lang={lang} />
        </section>
      )}
      {s?.lastActive && <p className="t-small flex items-center gap-1.5 text-muted"><CalendarClock size={14} />{t("rp.cLast")}: {fmtDate(s.lastActive, lang)}</p>}
    </div>
  );
}
