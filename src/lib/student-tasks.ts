import "server-only";
import { createClient } from "@/lib/supabase/server";

export type TaskKind = "practice" | "quiz" | "exam";
export type Task = {
  id: string; title: string; instructions: string | null; kind: TaskKind;
  opens_at: string; due_at: string | null; max_attempts: number;
  questions: number; minutes: number | null;
  attemptsUsed: number; best: { id: string; score: number; max: number; pending: boolean } | null;
  status: "todo" | "upcoming" | "done" | "missed";
  dueInMs: number | null;
};

/** Everything assigned to the signed-in student (RLS decides what's visible), with status. */
export async function getMyTasks(studentId: string): Promise<Task[]> {
  const supabase = await createClient();
  const [{ data: assignments }, { data: attempts }] = await Promise.all([
    supabase.from("assignments")
      .select("id, title, instructions, opens_at, due_at, max_attempts, quiz_id, quizzes(kind, time_limit_sec, quiz_questions(count))")
      .eq("kind", "quiz").order("opens_at", { ascending: false }).limit(200),
    supabase.from("attempts").select("id, assignment_id, score, max_score, submitted_at, needs_grading, graded_at").eq("student_id", studentId),
  ]);
  const now = Date.now();
  return (assignments ?? []).map((a) => {
    const q = (Array.isArray(a.quizzes) ? a.quizzes[0] : a.quizzes) as { kind: TaskKind; time_limit_sec: number | null; quiz_questions: { count: number }[] } | null;
    const mine = (attempts ?? []).filter((x) => x.assignment_id === a.id && x.submitted_at);
    const bestRow = [...mine].sort((x, y) => Number(y.score) - Number(x.score))[0];
    const opens = new Date(a.opens_at).getTime();
    const due = a.due_at ? new Date(a.due_at).getTime() : null;
    const notOpen = opens > now;
    const closed = due !== null && due < now;
    const canTake = !notOpen && !closed && mine.length < a.max_attempts;
    const status: Task["status"] = notOpen ? "upcoming" : canTake && mine.length === 0 ? "todo" : mine.length > 0 ? "done" : canTake ? "todo" : "missed";
    return {
      id: a.id, title: a.title, instructions: a.instructions, kind: q?.kind ?? "quiz",
      opens_at: a.opens_at, due_at: a.due_at, max_attempts: a.max_attempts,
      questions: q?.quiz_questions?.[0]?.count ?? 0, minutes: q?.time_limit_sec ? Math.round(q.time_limit_sec / 60) : null,
      attemptsUsed: mine.length,
      best: bestRow ? { id: bestRow.id, score: Number(bestRow.score), max: Number(bestRow.max_score), pending: !!bestRow.needs_grading && !bestRow.graded_at } : null,
      status, dueInMs: due !== null ? due - now : null,
    };
  });
}

/** To-do first, the ones due soonest on top; no deadline last. */
export function sortTodo(tasks: Task[]) {
  return tasks.filter((t) => t.status === "todo")
    .sort((a, b) => (a.dueInMs ?? Infinity) - (b.dueInMs ?? Infinity));
}
