import { getT } from "@/lib/i18n/server";
import { getActiveProgram, getCatalog, getFilterData, programLabel } from "@/lib/programs";
import { PageHeader } from "@/components/ui/basics";
import SetupForm from "./SetupForm";

export default async function NewQuizPage() {
  const { lang, t } = await getT();
  const [filter, active, catalog] = await Promise.all([getFilterData(lang), getActiveProgram(), getCatalog()]);
  const program = active ? {
    id: active.id, exam_code: active.exam_code, medium: active.medium,
    label: programLabel(active, catalog.exams, lang),
  } : null;
  return (
    <div className="mx-auto max-w-3xl">
      <PageHeader title={t("qb.newTitle")} description={program?.label} />
      <SetupForm lang={lang} program={program}
        exams={filter.exams.map((e) => ({ code: e.code, category: e.category, name: e.name, standard: e.question_standard, subjects: e.subjects }))} />
    </div>
  );
}
