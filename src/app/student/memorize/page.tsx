import { requireStudent } from "@/lib/auth";
import { createClient } from "@/lib/supabase/server";
import { getT } from "@/lib/i18n/server";
import { getSyllabus } from "@/lib/syllabus";
import { renderMath } from "@/components/MathText";
import MemorizeCards, { type Group } from "./MemorizeCards";

type Raw = { id: string; q: string; a: string; star?: boolean; note?: string };

export default async function Memorize() {
  const me = await requireStudent();
  const { t } = await getT();
  const supabase = await createClient();
  const [{ data: enr }, { data: bs }, syllabus, { data: groups }, { data: marks }] = await Promise.all([
    supabase.from("enrollments").select("subject_id").eq("student_id", me.id),
    supabase.from("batch_subjects").select("subject_id"),
    getSyllabus(),
    supabase.from("memorize_groups").select("id, exam, title, why, items").order("position"),
    supabase.from("memorize_marks").select("item_id, known").eq("student_id", me.id),
  ]);
  const mine = new Set([...(enr ?? []), ...(bs ?? [])].map((x) => x.subject_id));
  const exams = new Set(syllabus.filter((s) => mine.has(s.id)).map((s) => (s.code.startsWith("csca") ? "csca" : "hsc")));
  const known = Object.fromEntries((marks ?? []).map((m) => [m.item_id, m.known]));
  const list: Group[] = (groups ?? []).filter((g) => exams.has(g.exam)).map((g) => ({
    id: g.id, title: g.title, whyHtml: g.why ? renderMath(g.why) : "",
    items: (g.items as Raw[]).map((i) => ({
      id: i.id, star: !!i.star, qHtml: renderMath(i.q), aHtml: renderMath(i.a), noteHtml: i.note ? renderMath(i.note) : "",
    })),
  }));
  return (
    <div className="space-y-4">
      <h1 className="text-2xl font-semibold">{t("practice.memorize")}</h1>
      {list.length === 0
        ? <p className="card p-4 text-sm text-muted">{t("practice.empty")}</p>
        : <MemorizeCards groups={list} known={known} text={{ again: t("practice.again"), gotIt: t("practice.gotIt"), all: t("practice.all") }} />}
    </div>
  );
}
