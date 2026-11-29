import { getSyllabus } from "@/lib/syllabus";
import { getT } from "@/lib/i18n/server";
import { pick } from "@/lib/i18n/dict";

export default async function SyllabusPage() {
  const [subjects, { lang, t }] = await Promise.all([getSyllabus(), getT()]);
  const other = lang === "bn" ? "en" : "bn";

  return (
    <div className="space-y-6">
      <div>
        <h1 className="text-2xl font-semibold">{t("sy.title")}</h1>
        <p className="text-sm text-muted">{t("sy.sub")}</p>
      </div>
      {subjects.map((s) => (
        <section key={s.id} className="space-y-3">
          <h2 className="text-lg font-semibold">{pick(s, "name", lang)}</h2>
          {s.chapters.map((c) => (
            <details key={c.id} className="card p-4">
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
      ))}
    </div>
  );
}
