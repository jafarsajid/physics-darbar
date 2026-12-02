import { createAdminClient } from "@/lib/supabase/admin";
import { addDays, dhakaToday, weekday } from "@/lib/todos";

export const dynamic = "force-dynamic";

const BYDAY = ["SU", "MO", "TU", "WE", "TH", "FR", "SA"];
const esc = (s: string) => s.replace(/\\/g, "\\\\").replace(/;/g, "\;").replace(/,/g, "\\,").replace(/\r?\n/g, "\\n");
/** RFC 5545: lines over 75 octets continue on the next line after a space. */
function fold(line: string) {
  const bytes = new TextEncoder().encode(line);
  if (bytes.length <= 75) return line;
  const out: string[] = [];
  let cur = "", len = 0;
  for (const ch of line) {
    const l = new TextEncoder().encode(ch).length;
    if (len + l > (out.length ? 74 : 75)) { out.push(cur); cur = ""; len = 0; }
    cur += ch; len += l;
  }
  out.push(cur);
  return out.join("\r\n ");
}
/** Dhaka date + "HH:mm" → UTC stamp 20261205T110000Z */
const utc = (ymd: string, hm: string) => {
  const d = new Date(Date.UTC(+ymd.slice(0, 4), +ymd.slice(5, 7) - 1, +ymd.slice(8, 10), +hm.slice(0, 2), +hm.slice(3, 5)) - 6 * 3600_000);
  return d.toISOString().replace(/[-:]/g, "").slice(0, 15) + "Z";
};
const dateVal = (ymd: string) => ymd.replace(/-/g, "");

/** Read-only calendar feed for the mentor's phone calendar. The long random token in the URL is the key. */
export async function GET(_req: Request, { params }: { params: Promise<{ token: string }> }) {
  const { token } = await params;
  if (!/^[0-9a-f]{64}$/.test(token)) return new Response("not found", { status: 404 });
  const admin = createAdminClient();
  const { data: feed } = await admin.from("mentor_feeds").select("owner_id").eq("token", token).maybeSingle();
  if (!feed) return new Response("not found", { status: 404 });

  const today = dhakaToday();
  const [{ data: rs }, { data: todos }, { data: me }] = await Promise.all([
    admin.from("mentor_routines").select("id, title, days, at_time, remind_min, starts_on, created_at, student:profiles!mentor_routines_student_id_fkey(full_name), batch:batches(name)")
      .eq("owner_id", feed.owner_id).eq("active", true),
    admin.from("mentor_todos").select("id, text, due_date, due_time, created_at")
      .eq("owner_id", feed.owner_id).is("done_at", null).not("due_date", "is", null).gte("due_date", addDays(today, -30)),
    admin.from("profiles").select("medium").eq("id", feed.owner_id).single(),
  ]);
  const ids = (rs ?? []).map((r) => r.id);
  const { data: skips } = ids.length
    ? await admin.from("mentor_routine_days").select("routine_id, on_date").in("routine_id", ids).eq("skipped", true)
    : { data: [] as { routine_id: string; on_date: string }[] };
  const bn = me?.medium !== "en";
  const stamp = new Date().toISOString().replace(/[-:]/g, "").slice(0, 15) + "Z";
  const L: string[] = ["BEGIN:VCALENDAR", "VERSION:2.0", "PRODID:-//Physics Darbar//Mentor//EN", "CALSCALE:GREGORIAN", "METHOD:PUBLISH",
    `X-WR-CALNAME:${bn ? "ফিজিক্স দরবার" : "Physics Darbar"}`, "X-WR-TIMEZONE:Asia/Dhaka", "REFRESH-INTERVAL;VALUE=DURATION:PT1H", "X-PUBLISHED-TTL:PT1H"];
  const one = <T,>(x: T | T[] | null): T | null => (Array.isArray(x) ? x[0] ?? null : x);

  for (const r of rs ?? []) {
    let first = r.starts_on as string;                                  // first class day on/after starts_on
    for (let i = 0; i < 7 && !r.days.includes(weekday(first)); i++) first = addDays(first, 1);
    const who = one(r.student as { full_name: string } | { full_name: string }[] | null)?.full_name
      ?? one(r.batch as { name: string } | { name: string }[] | null)?.name;
    L.push("BEGIN:VEVENT", `UID:routine-${r.id}@physics-darbar`, `DTSTAMP:${stamp}`, `SUMMARY:${esc(r.title)}`);
    if (who) L.push(`DESCRIPTION:${esc(who)}`);
    const rule = `RRULE:FREQ=WEEKLY;BYDAY=${[...r.days].sort().map((d: number) => BYDAY[d]).join(",")}`;
    const ex = (skips ?? []).filter((s) => s.routine_id === r.id);
    if (r.at_time) {
      const t = r.at_time.slice(0, 5);
      L.push(`DTSTART:${utc(first, t)}`, "DURATION:PT1H", rule);
      for (const s of ex) L.push(`EXDATE:${utc(s.on_date, t)}`);
      if (r.remind_min > 0) L.push("BEGIN:VALARM", "ACTION:DISPLAY", `DESCRIPTION:${esc(r.title)}`, `TRIGGER:-PT${r.remind_min}M`, "END:VALARM");
    } else {
      L.push(`DTSTART;VALUE=DATE:${dateVal(first)}`, rule);
      for (const s of ex) L.push(`EXDATE;VALUE=DATE:${dateVal(s.on_date)}`);
    }
    L.push("END:VEVENT");
  }
  for (const t of todos ?? []) {
    L.push("BEGIN:VEVENT", `UID:todo-${t.id}@physics-darbar`, `DTSTAMP:${stamp}`, `SUMMARY:${esc("✓ " + t.text)}`);
    if (t.due_time) {
      L.push(`DTSTART:${utc(t.due_date!, t.due_time.slice(0, 5))}`, "DURATION:PT30M",
        "BEGIN:VALARM", "ACTION:DISPLAY", `DESCRIPTION:${esc(t.text)}`, "TRIGGER:-PT30M", "END:VALARM");
    } else {
      L.push(`DTSTART;VALUE=DATE:${dateVal(t.due_date!)}`, `DTEND;VALUE=DATE:${dateVal(addDays(t.due_date!, 1))}`);
    }
    L.push("END:VEVENT");
  }
  L.push("END:VCALENDAR");
  return new Response(L.map(fold).join("\r\n") + "\r\n", {
    headers: { "content-type": "text/calendar; charset=utf-8", "cache-control": "no-store", "content-disposition": 'inline; filename="physics-darbar.ics"' },
  });
}
