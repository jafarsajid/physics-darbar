// Mentor to-do + calendar helpers. Client-safe (no server imports).

export type Todo = { id: string; text: string; due_date: string | null; due_time: string | null; done_at: string | null; created_at: string };
export type Routine = {
  id: string; title: string; days: number[]; at_time: string | null; remind_min: number;
  student_id: string | null; batch_id: string | null; who: string | null; active: boolean; starts_on: string;
};
export type RoutineDay = { routine_id: string; on_date: string; skipped: boolean; done: boolean; note: string | null };
export type Bucket = "late" | "today" | "soon" | "later" | "nodate";

/** Today's date in Dhaka as YYYY-MM-DD. */
export function dhakaToday(now = new Date()) {
  return new Date(now.getTime() + 6 * 3600_000).toISOString().slice(0, 10);
}
export function addDays(ymd: string, n: number) {
  const d = new Date(ymd + "T00:00:00Z");
  d.setUTCDate(d.getUTCDate() + n);
  return d.toISOString().slice(0, 10);
}
export const weekday = (ymd: string) => new Date(ymd + "T00:00:00Z").getUTCDay();

export function bucketOf(t: Pick<Todo, "due_date" | "due_time">, today: string, nowHM = ""): Bucket {
  if (!t.due_date) return "nodate";
  if (t.due_date < today) return "late";
  if (t.due_date === today) return t.due_time && nowHM && t.due_time.slice(0, 5) < nowHM ? "late" : "today";
  return t.due_date <= addDays(today, 3) ? "soon" : "later";
}
const ORDER: Record<Bucket, number> = { late: 0, today: 1, soon: 2, later: 3, nodate: 4 };
/** Most urgent first: overdue → today → next 3 days → later → no date (newest first). */
export function sortTodos<T extends Todo>(xs: T[], today: string): T[] {
  return [...xs].sort((a, b) => {
    const d = ORDER[bucketOf(a, today)] - ORDER[bucketOf(b, today)];
    if (d) return d;
    const k = `${a.due_date ?? ""}${a.due_time ?? "99"}`.localeCompare(`${b.due_date ?? ""}${b.due_time ?? "99"}`);
    return k || b.created_at.localeCompare(a.created_at);
  });
}

const BN = "০১২৩৪৫৬৭৮৯";
const toLatin = (s: string) => s.replace(/[০-৯]/g, (c) => String(BN.indexOf(c)));
const WD: [RegExp, number][] = [
  [/^(রবি|রবিবার|sun|sunday)$/i, 0], [/^(সোম|সোমবার|mon|monday)$/i, 1], [/^(মঙ্গল|মঙ্গলবার|tue|tuesday)$/i, 2],
  [/^(বুধ|বুধবার|wed|wednesday)$/i, 3], [/^(বৃহস্পতি|বৃহস্পতিবার|বৃহ|thu|thursday)$/i, 4],
  [/^(শুক্র|শুক্রবার|fri|friday)$/i, 5], [/^(শনি|শনিবার|sat|saturday)$/i, 6],
];

/**
 * Quick-add: pulls a date/time out of the typed line so "কাল ৫টায় রাফির কুইজ" becomes
 * text "রাফির কুইজ", tomorrow, 17:00. Understands আজ/কাল/পরশু, today/tomorrow, weekday names,
 * "5pm", "17:30", "৫টায়" (1–7 → pm, a tutor's evening; bare "৫টা" only after সকাল/রাত…), "সকাল ৯টা", "রাত ৮টা".
 */
export function parseQuick(input: string, today = dhakaToday()): { text: string; date: string | null; time: string | null } {
  let date: string | null = null, time: string | null = null;
  let part: "am" | "pm" | null = null;
  const keep: string[] = [];
  let prevPart = false;
  const partAt: number[] = [];   // সকাল/রাত words stay in the text unless a time goes with them
  for (const raw of input.trim().split(/\s+/)) {
    const wasPart = prevPart; prevPart = false;
    const w = toLatin(raw).replace(/[,.]$/, "");
    const lw = w.toLowerCase();
    let m: RegExpMatchArray | null;
    if (!date && /^(আজ|আজকে|today)$/i.test(lw)) { date = today; continue; }
    if (!date && /^(কাল|কালকে|আগামীকাল|tomorrow|tmr)$/i.test(lw)) { date = addDays(today, 1); continue; }
    if (!date && /^(পরশু|পরশুদিন)$/.test(lw)) { date = addDays(today, 2); continue; }
    const wd = !date ? WD.find(([re]) => re.test(lw)) : undefined;
    if (wd) { const diff = (wd[1] - weekday(today) + 7) % 7 || 7; date = addDays(today, diff); continue; }
    if (/^(সকাল|সকালে|ভোর|ভোরে)$/.test(lw)) { part = "am"; prevPart = true; partAt.push(keep.length); keep.push(raw); continue; }
    if (/^(দুপুর|দুপুরে|বিকাল|বিকালে|বিকেল|বিকেলে|সন্ধ্যা|সন্ধ্যায়|রাত|রাতে)$/.test(lw)) { part = "pm"; prevPart = true; partAt.push(keep.length); keep.push(raw); continue; }
    // "৫টায়" is a time; bare "২টা" is usually a count ("২টা ক্লাস") unless সকাল/রাত… came right before.
    if (!time && (m = lw.match(/^(\d{1,2})(?::(\d{2}))?\s*(am|pm|টা|টায়|টার|টে)$/)) && (!/^(টা|টার|টে)$/.test(m[3]) || wasPart)) {
      let h = +m[1]; const min = m[2] ? +m[2] : 0;
      if (h > 23 || min > 59) { keep.push(raw); continue; }
      const suf = m[3];
      if (suf === "pm" && h < 12) h += 12;
      else if (suf === "am" && h === 12) h = 0;
      else if (suf !== "am" && suf !== "pm" && h >= 1 && h <= 7) h += 12;
      time = `${String(h).padStart(2, "0")}:${String(min).padStart(2, "0")}`; continue;
    }
    if (!time && (m = lw.match(/^([01]?\d|2[0-3]):([0-5]\d)$/))) { time = `${m[1].padStart(2, "0")}:${m[2]}`; continue; }
    keep.push(raw);
  }
  if (time && part) {
    const h = +time.slice(0, 2);
    if (part === "am" && h >= 12 && h < 20) time = `${String(h - 12).padStart(2, "0")}${time.slice(2)}`;
    if (part === "pm" && h < 12) time = `${String(h + 12).padStart(2, "0")}${time.slice(2)}`;
  }
  if (time && !date) date = today;
  const text = keep.filter((_, i) => !(time && partAt.includes(i))).join(" ").trim();
  return text ? { text, date, time } : { text: input.trim(), date: null, time: null };
}

/** Routines that fall on a date (active, started, weekday matches). */
export function routinesOn(rs: Routine[], ymd: string) {
  const wd = weekday(ymd);
  return rs.filter((r) => r.active && r.starts_on <= ymd && r.days.includes(wd))
    .sort((a, b) => (a.at_time ?? "99").localeCompare(b.at_time ?? "99"));
}

export function hm12(t: string | null, lang: "bn" | "en") {
  if (!t) return "";
  const [h, m] = t.split(":").map(Number);
  const s = `${((h + 11) % 12) + 1}:${String(m).padStart(2, "0")} ${h < 12 ? "am" : "pm"}`;
  return lang === "bn" ? s.replace(/\d/g, (d) => BN[+d]) : s;
}
