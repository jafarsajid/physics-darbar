import Link from "next/link";
import { ArrowRight, Bell, PartyPopper, Inbox, CircleCheck, Pin } from "lucide-react";
import { requireStudent } from "@/lib/auth";
import { createClient } from "@/lib/supabase/server";
import { getT } from "@/lib/i18n/server";
import { fmtDate, num } from "@/lib/i18n/dict";
import { getVapid } from "@/lib/push";
import { getMyTasks, sortTodo } from "@/lib/student-tasks";
import PushPrompt from "@/components/push/PushPrompt";
import TaskCard from "@/components/student/TaskCard";

/** Student home (UX_SPEC §4.2): what's pending comes first, then what's coming, then the mentor's notices. */
export default async function StudentHome() {
  const me = await requireStudent();
  const { lang, t } = await getT();
  const supabase = await createClient();
  const [tasks, { data: notices }, { data: reads }, vapid] = await Promise.all([
    getMyTasks(me.id),
    supabase.from("announcements").select("id, title, body, pinned, created_at")
      .order("pinned", { ascending: false }).order("created_at", { ascending: false }).limit(3),
    supabase.from("announcement_reads").select("announcement_id"),
    getVapid(),
  ]);
  const todo = sortTodo(tasks);
  const upcoming = tasks.filter((x) => x.status === "upcoming").sort((a, b) => +new Date(a.opens_at) - +new Date(b.opens_at)).slice(0, 3);
  const read = new Set((reads ?? []).map((r) => r.announcement_id));
  const firstName = me.full_name.trim().split(/\s+/)[0];

  return (
    <div className="mx-auto max-w-2xl space-y-6">
      <h1 className="t-page">{t("sh.hi")} {firstName} 👋</h1>
      <PushPrompt lang={lang} vapidKey={vapid.publicKey} compact />

      <section className="space-y-3">
        <div className="flex items-center justify-between">
          <h2 className="t-section">{t("sh.pending")} {todo.length > 0 && <span className="num ml-1 rounded-full bg-accent px-2 text-sm text-accent-text">{num(todo.length, lang)}</span>}</h2>
          <Link href="/student/tasks" className="t-small inline-flex items-center gap-1 text-muted hover:text-text">{t("sh.allTasks")}<ArrowRight size={14} /></Link>
        </div>
        {todo.length === 0 ? (
          <div className="card flex items-center gap-3 p-4">
            {tasks.length === 0 ? <Inbox size={22} className="flex-none text-muted" />
              : tasks.some((x) => x.status === "done") ? <PartyPopper size={22} className="flex-none text-accent" />
              : <CircleCheck size={22} className="flex-none text-muted" />}
            <p className="font-semibold">{t(tasks.length === 0 ? "sh.noneYet" : tasks.some((x) => x.status === "done") ? "sh.allDone" : "sh.nothingDue")}</p>
          </div>
        ) : (
          <div className="space-y-3">
            {todo.slice(0, 5).map((task, i) => <TaskCard key={task.id} task={task} lang={lang} big={i === 0} />)}
          </div>
        )}
      </section>

      {upcoming.length > 0 && (
        <section className="space-y-3">
          <h2 className="t-section">{t("sh.upcoming")}</h2>
          {upcoming.map((task) => <TaskCard key={task.id} task={task} lang={lang} />)}
        </section>
      )}

      {(notices ?? []).length > 0 && (
        <section className="space-y-3">
          <div className="flex items-center justify-between">
            <h2 className="t-section">{t("sh.notices")}</h2>
            <Link href="/student/notices" className="t-small inline-flex items-center gap-1 text-muted hover:text-text">{t("sh.allNotices")}<ArrowRight size={14} /></Link>
          </div>
          {(notices ?? []).map((a) => (
            <Link key={a.id} href="/student/notices" className={`card card-hover block p-4 ${a.pinned ? "border-accent/60" : ""}`}>
              <div className="flex items-start gap-2">
                {a.pinned ? <Pin size={15} className="mt-1 flex-none text-accent" /> : <Bell size={15} className="mt-1 flex-none text-muted" />}
                <p className="flex-1 font-medium">{a.title}</p>
                {!read.has(a.id) && <span className="mt-1.5 h-2 w-2 flex-none rounded-full bg-danger" />}
              </div>
              {a.body && <p className="mt-1 line-clamp-2 pl-6 text-sm text-muted">{a.body}</p>}
              <p className="t-small mt-1 pl-6 text-muted">{fmtDate(a.created_at, lang)}</p>
            </Link>
          ))}
        </section>
      )}
    </div>
  );
}
