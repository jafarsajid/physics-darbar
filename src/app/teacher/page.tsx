import Link from "next/link";
import { CircleHelp, ClipboardCheck, ClipboardList, Megaphone, Plus, Users, UsersRound } from "lucide-react";
import { createClient } from "@/lib/supabase/server";
import { getT } from "@/lib/i18n/server";
import { getProfile } from "@/lib/auth";
import { locale, num, type Key } from "@/lib/i18n/dict";
import { PageHeader } from "@/components/ui/basics";
import TodoList from "@/components/todo/TodoList";
import PushPrompt from "@/components/push/PushPrompt";
import { getVapid } from "@/lib/push";
import { autoTasks } from "@/lib/auto-tasks";
import type { Todo } from "@/lib/todos";

function greetingKey(): Key {
  const h = Number(new Date().toLocaleString("en-GB", { timeZone: "Asia/Dhaka", hour: "2-digit", hour12: false }));
  if (h < 12) return "today.morning";
  if (h < 15) return "today.noon";
  if (h < 18) return "today.afternoon";
  return "today.evening";
}

export default async function TeacherToday() {
  const supabase = await createClient();
  const { lang: lang0 } = await getT();
  const [{ lang, t }, me, students, batches, questions, toGrade, todos, vapid, auto] = await Promise.all([
    getT(),
    getProfile(),
    supabase.from("profiles").select("id", { count: "exact", head: true }).eq("role", "student").eq("is_active", true),
    supabase.from("batches").select("id", { count: "exact", head: true }).eq("is_active", true),
    supabase.from("questions").select("id", { count: "exact", head: true }),
    supabase.from("attempts").select("id", { count: "exact", head: true })
      .eq("needs_grading", true).is("graded_at", null).not("submitted_at", "is", null),
    supabase.from("mentor_todos").select("id, text, due_date, due_time, done_at, created_at")
      .is("done_at", null).order("created_at", { ascending: false }).limit(200),
    getVapid(),
    autoTasks(lang0),
  ]);

  const firstName = me?.full_name.trim().split(/\s+/)[0] ?? "";
  const today = new Date().toLocaleDateString(locale(lang), { timeZone: "Asia/Dhaka", weekday: "long", day: "numeric", month: "long" });

  const stats = [
    { label: t("dash.activeStudents"), value: students.count ?? 0, href: "/teacher/students", icon: Users },
    { label: t("dash.batches"), value: batches.count ?? 0, href: "/teacher/students", icon: UsersRound },
    { label: t("dash.questions"), value: questions.count ?? 0, href: "/teacher/questions", icon: CircleHelp },
    { label: t("gr.title"), value: toGrade.count ?? 0, href: "/teacher/grade", icon: ClipboardCheck },
  ];
  const quick = [
    { href: "/teacher/quizzes", label: t("today.addQuiz"), icon: ClipboardList },
    { href: "/teacher/students", label: t("today.addStudent"), icon: Users },
    { href: "/teacher/announcements", label: t("today.addAnnouncement"), icon: Megaphone },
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

      <PushPrompt lang={lang} vapidKey={vapid.publicKey} compact
        title={lang === "bn" ? "ক্লাস আর করণীয়ের রিমাইন্ডার ফোনে পাও" : "Get class & to-do reminders on this phone"} />
      <TodoList lang={lang} initial={(todos.data ?? []) as Todo[]} compact auto={auto} />

      <section>
        <div className="flex flex-wrap gap-2">
          {quick.map((q) => (
            <Link key={q.href} href={q.href} className="btn-ghost">
              <Plus size={16} className="text-accent" /><q.icon size={16} className="text-muted" />{q.label}
            </Link>
          ))}
        </div>
      </section>
    </div>
  );
}
