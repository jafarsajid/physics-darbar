import Link from "next/link";
import { requireStudent } from "@/lib/auth";
import { createClient } from "@/lib/supabase/server";

function fmt(ts: string | null) {
  if (!ts) return null;
  return new Date(ts).toLocaleString("bn-BD", { timeZone: "Asia/Dhaka", dateStyle: "medium", timeStyle: "short" });
}

export default async function Tasks() {
  const me = await requireStudent();
  const supabase = await createClient();
  const [{ data: assignments }, { data: attempts }] = await Promise.all([
    supabase.from("assignments").select("id, title, instructions, opens_at, due_at, max_attempts, kind")
      .eq("kind", "quiz").order("opens_at", { ascending: false }),
    supabase.from("attempts").select("id, assignment_id, score, max_score, submitted_at").eq("student_id", me.id),
  ]);

  const now = Date.now();
  const rows = (assignments ?? []).map((a) => {
    const mine = (attempts ?? []).filter((t) => t.assignment_id === a.id && t.submitted_at);
    const best = mine.sort((x, y) => Number(y.score) - Number(x.score))[0];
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
          {r.notOpen ? `খুলবে ${fmt(r.a.opens_at)}` : r.a.due_at ? `শেষ সময় ${fmt(r.a.due_at)}` : "সময়সীমা নেই"}
          {r.a.instructions && ` · ${r.a.instructions}`}
        </div>
      </div>
      <div className="flex items-center gap-2">
        {r.best && (
          <Link href={`/student/attempt/${r.best.id}`} className="text-sm">
            <b>{r.best.score}</b>/{r.best.max_score} · ব্যাখ্যা দেখুন
          </Link>
        )}
        {r.canTake && <Link href={`/student/quiz/${r.a.id}`} className="btn text-sm">{r.best ? "আবার দিন" : "শুরু করুন"}</Link>}
        {!r.canTake && !r.best && r.closed && <span className="text-xs text-danger">দেওয়া হয়নি</span>}
      </div>
    </div>
  );

  return (
    <div className="space-y-6">
      <h1 className="text-2xl font-semibold">কাজ ও এক্সাম</h1>
      <section className="space-y-2">
        <h2 className="font-semibold">এখন দেওয়ার মতো</h2>
        <div className="card divide-y divide-border">
          {todo.length === 0 ? <p className="p-4 text-sm text-muted">এই মুহূর্তে কোনো কাজ বাকি নেই 🎉</p> : todo.map((r) => <Row key={r.a.id} r={r} />)}
        </div>
      </section>
      {rest.length > 0 && (
        <section className="space-y-2">
          <h2 className="font-semibold">আগের ও আসন্ন</h2>
          <div className="card divide-y divide-border">{rest.map((r) => <Row key={r.a.id} r={r} />)}</div>
        </section>
      )}
    </div>
  );
}
