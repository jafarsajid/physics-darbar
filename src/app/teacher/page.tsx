import Link from "next/link";
import { BookOpenCheck, CircleHelp, ClipboardList, Megaphone, Plus, Sparkles, Users } from "lucide-react";
import { createClient } from "@/lib/supabase/server";
import { getT } from "@/lib/i18n/server";
import { getProfile } from "@/lib/auth";
import { locale, num, type Key } from "@/lib/i18n/dict";
import { PageHeader } from "@/components/ui/basics";

function greetingKey(): Key {
  const h = Number(new Date().toLocaleString("en-GB", { timeZone: "Asia/Dhaka", hour: "2-digit", hour12: false }));
  if (h < 12) return "today.morning";
  if (h < 15) return "today.noon";
  if (h < 18) return "today.afternoon";
  return "today.evening";
}

export default async function TeacherToday() {
  const supabase = await createClient();
  const [{ lang, t }, me, students, batches, questions, topics] = await Promise.all([
    getT(),
    getProfile(),
    supabase.from("profiles").select("id", { count: "exact", head: true }).eq("role", "student").eq("is_active", true),
    supabase.from("batches").select("id", { count: "exact", head: true }).eq("is_active", true),
    supabase.from("questions").select("id", { count: "exact", head: true }),
    supabase.from("topics").select("id", { count: "exact", head: true }),
  ]);

  const firstName = me?.full_name.trim().split(/\s+/)[0] ?? "";
  const today = new Date().toLocaleDateString(locale(lang), { timeZone: "Asia/Dhaka", weekday: "long", day: "numeric", month: "long" });

  const stats = [
    { label: t("dash.activeStudents"), value: students.count ?? 0, href: "/teacher/students", icon: Users },
    { label: t("dash.batches"), value: batches.count ?? 0, href: "/teacher/students", icon: Users },
    { label: t("dash.questions"), value: questions.count ?? 0, href: "/teacher/questions", icon: CircleHelp },
    { label: t("dash.topics"), value: topics.count ?? 0, href: "/teacher/syllabus", icon: BookOpenCheck },
  ];
  const quick = [
    { href: "/teacher/quizzes", label: t("today.addQuiz"), icon: ClipboardList },
    { href: "/teacher/students", label: t("today.addStudent"), icon: Users },
    { href: "/teacher/announcements", label: t("today.addAnnouncement"), icon: Megaphone },
    { href: "/teacher/ai", label: t("today.aiQuestions"), icon: Sparkles },
  ];

  return (
    <div className="space-y-6">
      <PageHeader title={`${t(greetingKey())}, ${firstName}`} description={today} />

      <div className="grid grid-cols-2 gap-3 lg:grid-cols-4">
        {stats.map((s) => (
          <Link key={s.label} href={s.href} className="card card-hover flex flex-col gap-2 p-4">
            <s.icon size={18} className="text-muted" />
            <div className="num text-3xl font-semibold">{num(s.value, lang)}</div>
            <div className="text-sm text-muted">{s.label}</div>
          </Link>
        ))}
      </div>

      <section className="space-y-2">
        <h2 className="t-small font-medium text-muted">{t("today.quick")}</h2>
        <div className="flex flex-wrap gap-2">
          {quick.map((q) => (
            <Link key={q.href} href={q.href} className="btn-ghost">
              <Plus size={16} className="text-accent" /><q.icon size={16} className="text-muted" />{q.label}
            </Link>
          ))}
        </div>
      </section>

      <p className="card p-4 text-sm text-muted">{t("dash.later")}</p>
    </div>
  );
}
