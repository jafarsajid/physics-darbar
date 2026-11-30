import { ClipboardList } from "lucide-react";
import { requireStudent } from "@/lib/auth";
import { getT } from "@/lib/i18n/server";
import { getMyTasks, sortTodo } from "@/lib/student-tasks";
import { EmptyState, PageHeader } from "@/components/ui/basics";
import TaskCard from "@/components/student/TaskCard";

export default async function Tasks() {
  const me = await requireStudent();
  const [{ lang, t }, tasks] = await Promise.all([getT(), getMyTasks(me.id)]);
  const todo = sortTodo(tasks);
  const upcoming = tasks.filter((x) => x.status === "upcoming");
  const past = tasks.filter((x) => x.status === "done" || x.status === "missed");

  return (
    <div className="mx-auto max-w-2xl space-y-6">
      <PageHeader title={t("s.tasks")} />
      {tasks.length === 0 && <EmptyState icon={<ClipboardList size={26} />} title={t("sh.allDone")} body={t("sh.allDoneBody")} />}
      {todo.length > 0 && (
        <section className="space-y-3"><h2 className="t-section">{t("sh.pending")}</h2>{todo.map((x) => <TaskCard key={x.id} task={x} lang={lang} />)}</section>
      )}
      {upcoming.length > 0 && (
        <section className="space-y-3"><h2 className="t-section">{t("sh.upcoming")}</h2>{upcoming.map((x) => <TaskCard key={x.id} task={x} lang={lang} />)}</section>
      )}
      {past.length > 0 && (
        <section className="space-y-3"><h2 className="t-section">{t("sh.recent")}</h2>{past.map((x) => <TaskCard key={x.id} task={x} lang={lang} />)}</section>
      )}
    </div>
  );
}
