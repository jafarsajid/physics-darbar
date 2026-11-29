import Link from "next/link";
import { requireStudent } from "@/lib/auth";
import { createClient } from "@/lib/supabase/server";
import { getT } from "@/lib/i18n/server";
import { fmtDate } from "@/lib/i18n/dict";

export default async function Tasks() {
  const me = await requireStudent();
  const { lang, t } = await getT();
  const supabase = await createClient();
  const [{ data: assignments }, { data: attempts }] = await Promise.all([
    supabase.from("assignments").select("id, title, instructions, opens_at, due_at, max_attempts, kind")
      .eq("kind", "quiz").order("opens_at", { ascending: false }),
    supabase.from("attempts").select("id, assignment_id, score, max_score, submitted_at").eq("student_id", me.id),
  ]);

  const now = Date.now();
  const rows = (assignments ?? []).map((a) => {
    const mine = (attempts ?? []).filter((x) => x.assignment_id === a.id && x.submitted_at);
    const best = [...mine].sort((x, y) => Number(y.score) - Number(x.score))[0];
    const notOpen = new Date(a.opens_at).getTime() > now;
    const closed = a.due_at ? new Date(a.due_at).getTime() < now : false;
    const canTake = !notOpen && !closed && mine.length < a.max_attempts;
    return { a, best, notOpen, closed, canTake };
  });
  const todo = rows.filter((r) => r.canTake);
  const rest = rows.filter((r) => !r.canTake);

  const Row = ({ r }: { r: (typeof rows)[number] }) => (
    <div className="flex flex-wrap items-center justify-between gap-3 p-4">
      <div>
        <div className="font-medium">{r.a.title}</div>
        <div className="text-xs text-muted">
          {r.notOpen ? `${t("s.opensAt")} ${fmtDate(r.a.opens_at, lang)}` : r.a.due_at ? `${t("s.dueAt")} ${fmtDate(r.a.due_at, lang)}` : t("s.noDue")}
          {r.a.instructions && ` · ${r.a.instructions}`}
        </div>
      </div>
      <div className="flex items-center gap-2">
        {r.best && (
          <Link href={`/student/attempt/${r.best.id}`} className="text-sm">
            <b>{r.best.score}</b>/{r.best.max_score} · {t("s.seeExplain")}
          </Link>
        )}
        {r.canTake && <Link href={`/student/quiz/${r.a.id}`} className="btn text-sm">{r.best ? t("s.again") : t("s.start")}</Link>}
        {!r.canTake && !r.best && r.closed && <span className="text-xs text-danger">{t("s.missed")}</span>}
      </div>
    </div>
  );

  return (
    <div className="space-y-6">
      <h1 className="text-2xl font-semibold">{t("s.tasks")}</h1>
      <section className="space-y-2">
        <h2 className="font-semibold">{t("s.now")}</h2>
        <div className="card divide-y divide-border">
          {todo.length === 0 ? <p className="p-4 text-sm text-muted">{t("s.noneNow")}</p> : todo.map((r) => <Row key={r.a.id} r={r} />)}
        </div>
      </section>
      {rest.length > 0 && (
        <section className="space-y-2">
          <h2 className="font-semibold">{t("s.pastUpcoming")}</h2>
          <div className="card divide-y divide-border">{rest.map((r) => <Row key={r.a.id} r={r} />)}</div>
        </section>
      )}
    </div>
  );
}
