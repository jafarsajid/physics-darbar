import { getT } from "@/lib/i18n/server";
import { pick } from "@/lib/i18n/dict";
import { getFilterData } from "@/lib/programs";
import ContextFilter, { type FilterValue } from "@/components/ContextFilter";
import { PageHeader } from "@/components/ui/basics";
import { AddMenu, ListEditor } from "./SyllabusTools";

/** The syllabus map, editable: classes/exams, subjects, chapters, topics. */
export default async function SyllabusPage({ searchParams }: { searchParams: Promise<FilterValue> }) {
  const value = await searchParams;
  const { lang, t } = await getT();
  const data = await getFilterData(lang);
  const other = lang === "bn" ? "en" : "bn";

  const subject = value.subject ? data.syllabus.find((s) => s.id === value.subject) : undefined;
  const chapters = subject ? subject.chapters.filter((c) => !value.chapter || c.id === value.chapter) : [];

  return (
    <div className="space-y-6">
      <PageHeader title={t("sy.title")} action={<AddMenu lang={lang} exams={data.exams.map((e) => ({ code: e.code, name: e.name }))} examCode={value.exam} />} />

      <ContextFilter data={data} value={value} basePath="/teacher/syllabus" lang={lang} />

      {!subject ? (
        <p className="card p-4 text-sm text-muted">{t("filter.pick")}</p>
      ) : (
        <section className="space-y-3">
          <div className="flex items-center gap-2">
            <h2 className="flex-1 text-lg font-semibold">{pick(subject, "name", lang)}</h2>
            <ListEditor lang={lang} kind="chapters" id={subject.id} title={pick(subject, "name", lang)}
              items={subject.chapters.map((c) => ({ name_bn: c.name_bn, name_en: c.name_en }))} />
          </div>
          {chapters.length === 0 && <p className="card p-4 text-sm text-muted">{t("syl.noChapters")}</p>}
          {chapters.map((c) => (
            <details key={c.id} className="card p-4" open={!!value.chapter}>
              <summary className="flex cursor-pointer items-center gap-2">
                <span className="min-w-0 flex-1">
                  <span className="font-medium">{c.number}. {pick(c, "name", lang)}</span>
                  <span className="ml-2 text-xs text-muted">{pick(c, "name", other)} · {c.topics.length} {t("sy.topicsN")}</span>
                </span>
                <ListEditor lang={lang} kind="topics" id={c.id} title={`${c.number}. ${pick(c, "name", lang)}`}
                  items={c.topics.map((tp) => ({ name_bn: tp.name_bn, name_en: tp.name_en }))} />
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
