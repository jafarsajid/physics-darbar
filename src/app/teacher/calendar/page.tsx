import { createClient } from "@/lib/supabase/server";
import { getT } from "@/lib/i18n/server";
import { requireTeacher } from "@/lib/auth";
import { PageHeader } from "@/components/ui/basics";
import TodoList from "@/components/todo/TodoList";
import { addDays, dhakaToday, type Routine, type RoutineDay, type Todo } from "@/lib/todos";
import CalendarView from "./CalendarView";
import { autoTasks } from "@/lib/auto-tasks";
import FeedLink from "./FeedLink";

export default async function CalendarPage() {
  await requireTeacher();
  const supabase = await createClient();
  const { lang, t } = await getT();
  const today = dhakaToday();
  const [todos, routines, days, students, batches, auto, feed] = await Promise.all([
    supabase.from("mentor_todos").select("id, text, due_date, due_time, done_at, created_at")
      .is("done_at", null).order("created_at", { ascending: false }).limit(500),
    supabase.from("mentor_routines")
      .select("id, title, days, at_time, remind_min, student_id, batch_id, active, starts_on, student:profiles!mentor_routines_student_id_fkey(full_name), batch:batches(name)")
      .order("created_at"),
    supabase.from("mentor_routine_days").select("routine_id, on_date, skipped, done, note")
      .gte("on_date", addDays(today, -120)).lte("on_date", addDays(today, 120)),
    supabase.from("profiles").select("id, full_name").eq("role", "student").eq("is_active", true).order("full_name"),
    supabase.from("batches").select("id, name").eq("is_active", true).order("name"),
    autoTasks(lang),
    supabase.from("mentor_feeds").select("token").maybeSingle(),
  ]);

  const one = <T,>(x: T | T[] | null): T | null => (Array.isArray(x) ? x[0] ?? null : x);
  const rs: Routine[] = (routines.data ?? []).map((r) => ({
    id: r.id, title: r.title, days: r.days, at_time: r.at_time?.slice(0, 5) ?? null, remind_min: r.remind_min,
    student_id: r.student_id, batch_id: r.batch_id, active: r.active, starts_on: r.starts_on,
    who: one(r.student as { full_name: string } | { full_name: string }[] | null)?.full_name
      ?? one(r.batch as { name: string } | { name: string }[] | null)?.name ?? null,
  }));
  const open = (todos.data ?? []) as Todo[];

  return (
    <div className="space-y-5">
      <PageHeader title={t("nav.calendar")}
        description={lang === "bn" ? "রুটিন ক্লাস, তারিখের কাজ আর করণীয় এক জায়গায়" : "Routine classes, dated tasks and your to-do in one place"} />
      <div className="grid gap-5 lg:grid-cols-[minmax(0,1fr)_380px]">
        <CalendarView lang={lang} today={today} todos={open} routines={rs} days={(days.data ?? []) as RoutineDay[]}
          students={(students.data ?? []).map((s) => ({ id: s.id, name: s.full_name }))}
          batches={batches.data ?? []} />
        <div className="space-y-5 lg:sticky lg:top-4 lg:self-start">
          <TodoList lang={lang} initial={open} auto={auto} />
          <FeedLink lang={lang} token={feed.data?.token ?? null} />
        </div>
      </div>
    </div>
  );
}
