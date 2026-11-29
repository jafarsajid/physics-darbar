import { getT } from "@/lib/i18n/server";
import { pick } from "@/lib/i18n/dict";
import { getFilterData } from "@/lib/programs";
import ContextFilter, { type FilterValue } from "@/components/ContextFilter";

export default async function SyllabusPage({ searchParams }: { searchParams: Promise<FilterValue> }) {
  const value = await searchParams;
  const { lang, t } = await getT();
  const data = await getFilterData(lang);
  const other = lang === "bn" ? "en" : "bn";

  const subject = value.subject ? data.syllabus.find((s) => s.id === value.subject) : undefined;
  const chapters = subject ? subject.chapters.filter((c) => !value.chapter || c.id === value.chapter) : [];

  return (
    <div className="space-y-6">
      <div>
        <h1 className="text-2xl font-semibold">{t("sy.title")}</h1>
        <p className="text-sm text-muted">{t("sy.sub")}</p>
      </div>

      <ContextFilter data={data} value={value} basePath="/teacher/syllabus" lang={lang} />

      {!subject ? (
        <p className="card p-4 text-sm text-muted">{t("filter.pick")}</p>
      ) : (
        <section className="space-y-3">
          <h2 className="text-lg font-semibold">{pick(subject, "name", lang)}</h2>
          {chapters.map((c) => (
            <details key={c.id} className="card p-4" open={!!value.chapter}>
              <summary className="cursor-pointer">
                <span className="font-medium">{c.number}. {pick(c, "name", lang)}</span>
                <span className="ml-2 text-xs text-muted">{pick(c, "name", other)} · {c.topics.length} {t("sy.topicsN")}</span>
              </summary>
              <ol className="mt-3 space-y-1 pl-5 text-sm">
                {c.topics.map((tp) => (
                  <li key={tp.id} className="list-decimal">
                    {pick(tp, "name", lang)} <span className="text-xs text-muted">· {pick(tp, "name", other)}</span>
                  </li>
                ))}
              </ol>
            </details>
          ))}
        </section>
      )}
    </div>
  );
}
