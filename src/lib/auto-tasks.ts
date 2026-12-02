import "server-only";
import { createClient } from "@/lib/supabase/server";
import { hm12 } from "@/lib/todos";

export type AutoTask = { key: string; text: string; href: string; tone: "danger" | "warn" | "muted" };

const BN = "০১২৩৪৫৬৭৮৯";
const n = (x: number, lang: "bn" | "en") => (lang === "bn" ? String(x).replace(/\d/g, (c) => BN[+c]) : String(x));

/** Things the site itself knows are waiting on the mentor — shown on top of the to-do, never typed by hand. */
export async function autoTasks(lang: "bn" | "en"): Promise<AutoTask[]> {
  const supabase = await createClient();
  const now = Date.now();
  const weekAgo = new Date(now - 7 * 86400_000).toISOString();
  const [grade, sched, students, practiced, submitted] = await Promise.all([
    supabase.from("attempts").select("id", { count: "exact", head: true })
      .eq("needs_grading", true).is("graded_at", null).not("submitted_at", "is", null),
    supabase.from("announcement_schedules").select("id, title, next_run_at").eq("active", true)
      .gte("next_run_at", new Date(now).toISOString()).lte("next_run_at", new Date(now + 24 * 3600_000).toISOString())
      .order("next_run_at").limit(3),
    supabase.from("profiles").select("id").eq("role", "student").eq("is_active", true).lt("created_at", weekAgo),
    supabase.from("practice_attempts").select("student_id").gte("created_at", weekAgo).limit(5000),
    supabase.from("attempts").select("student_id").gte("submitted_at", weekAgo).limit(5000),
  ]);
  const out: AutoTask[] = [];
  const g = grade.count ?? 0;
  if (g) out.push({ key: "grade", href: "/teacher/grade", tone: "warn",
    text: lang === "bn" ? `${n(g, lang)}টা খাতা দেখা বাকি` : `${g} paper${g > 1 ? "s" : ""} to grade` });
  for (const s of sched.data ?? []) {
    const at = new Date(new Date(s.next_run_at).getTime() + 6 * 3600_000).toISOString().slice(11, 16);
    out.push({ key: `a-${s.id}`, href: "/teacher/announcements", tone: "muted",
      text: lang === "bn" ? `${hm12(at, lang)}-এ ঘোষণা যাবে: ${s.title}` : `Notice goes at ${hm12(at, lang)}: ${s.title}` });
  }
  const active = new Set([...(practiced.data ?? []), ...(submitted.data ?? [])].map((r) => r.student_id));
  const idle = (students.data ?? []).filter((s) => !active.has(s.id)).length;
  if (idle) out.push({ key: "idle", href: "/teacher/reports", tone: "muted",
    text: lang === "bn" ? `${n(idle, lang)} জন শিক্ষার্থী ৭ দিন কিছু করেনি` : `${idle} student${idle > 1 ? "s" : ""} inactive for 7 days` });
  return out;
}
