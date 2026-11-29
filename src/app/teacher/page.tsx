import Link from "next/link";
import { createClient } from "@/lib/supabase/server";
import { getT } from "@/lib/i18n/server";

export default async function TeacherDashboard() {
  const supabase = await createClient();
  const { t } = await getT();
  const [students, batches, questions, topics] = await Promise.all([
    supabase.from("profiles").select("id", { count: "exact", head: true }).eq("role", "student").eq("is_active", true),
    supabase.from("batches").select("id", { count: "exact", head: true }).eq("is_active", true),
    supabase.from("questions").select("id", { count: "exact", head: true }),
    supabase.from("topics").select("id", { count: "exact", head: true }),
  ]);

  const stats = [
    { label: t("dash.activeStudents"), value: students.count ?? 0, href: "/teacher/students" },
    { label: t("dash.batches"), value: batches.count ?? 0, href: "/teacher/students" },
    { label: t("dash.questions"), value: questions.count ?? 0, href: "/teacher/questions" },
    { label: t("dash.topics"), value: topics.count ?? 0, href: "/teacher/syllabus" },
  ];

  return (
    <div className="space-y-6">
      <h1 className="text-2xl font-semibold">{t("nav.dashboard")}</h1>
      <div className="grid grid-cols-2 gap-3 lg:grid-cols-4">
        {stats.map((s) => (
          <Link key={s.label} href={s.href} className="card p-4 hover:border-accent">
            <div className="text-3xl font-bold">{s.value}</div>
            <div className="text-sm text-muted">{s.label}</div>
          </Link>
        ))}
      </div>
      <div className="card p-4 text-sm text-muted">
        {t("dash.later")}
      </div>
    </div>
  );
}
