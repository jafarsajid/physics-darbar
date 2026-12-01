"use client";

import { useMemo, useState, useTransition } from "react";
import { Ban, Bell, CheckCircle2, ChevronLeft, ChevronRight, Clock, MoreHorizontal, NotebookPen, Pause, Pencil, Play, Plus, Repeat, Trash2, Undo2, Users } from "lucide-react";
import Menu, { MenuItem } from "@/components/ui/Menu";
import Modal from "@/components/ui/Modal";
import { useToast } from "@/components/ui/Toast";
import { addDays, bucketOf, hm12, routinesOn, weekday, type Routine, type RoutineDay, type Todo } from "@/lib/todos";
import { deleteRoutine, saveRoutine, setRoutineActive, setRoutineDay } from "./actions";

type Lang = "bn" | "en";
const DAY = { bn: ["রবি", "সোম", "মঙ্গল", "বুধ", "বৃহ", "শুক্র", "শনি"], en: ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"] };
const ORDER = [6, 0, 1, 2, 3, 4, 5]; // Bangladesh week starts on Saturday
const L = {
  bn: {
    today: "আজ", routines: "রুটিন ক্লাস", newR: "নতুন রুটিন", none: "এই দিনে কিছু নেই", noR: "এখনো কোনো রুটিন নেই। যেমন: শনি-সোম-বুধ ৫টায় রাফি।",
    title: "নাম", titlePh: "যেমন: রাফির ফিজিক্স ক্লাস", days: "কোন কোন দিন", time: "সময় (ঐচ্ছিক)", remind: "কত আগে মনে করাবে",
    who: "কার সাথে (ঐচ্ছিক)", nobody: "কেউ না / ব্যক্তিগত", student: "শিক্ষার্থী", batch: "ব্যাচ", save: "সেভ", cancel: "বাতিল",
    edit: "বদলাও", pause: "বন্ধ রাখো", resume: "আবার চালু", del: "মুছে ফেলো", paused: "বন্ধ",
    skip: "আজ হবে না", unskip: "ফিরিয়ে আনো", held: "ক্লাস হয়েছে", note: "কী পড়ালাম", notePh: "যেমন: ভেক্টর — ডট গুণন, ৫টা অংক",
    skipped: "বাদ", done: "হয়েছে", saved: "সেভ হয়েছে", tasks: "কাজ", rem: { 0: "মনে করাবে না", 15: "১৫ মিনিট আগে", 30: "৩০ মিনিট আগে", 60: "১ ঘণ্টা আগে", 120: "২ ঘণ্টা আগে", 1440: "আগের দিন" } as Record<number, string>,
    pushSoon: "ফোনে রিমাইন্ডার চালু হবে টাইমার বসানোর পর।",
  },
  en: {
    today: "Today", routines: "Routine classes", newR: "New routine", none: "Nothing on this day", noR: "No routines yet. E.g. Sat-Mon-Wed 5 pm with Rafi.",
    title: "Title", titlePh: "e.g. Rafi's physics class", days: "Which days", time: "Time (optional)", remind: "Remind me",
    who: "With (optional)", nobody: "Nobody / personal", student: "Student", batch: "Batch", save: "Save", cancel: "Cancel",
    edit: "Edit", pause: "Pause", resume: "Resume", del: "Delete", paused: "Paused",
    skip: "Not happening", unskip: "Restore", held: "Class held", note: "What I taught", notePh: "e.g. Vectors — dot product, 5 problems",
    skipped: "Skipped", done: "Held", saved: "Saved", tasks: "Tasks", rem: { 0: "No reminder", 15: "15 min before", 30: "30 min before", 60: "1 hour before", 120: "2 hours before", 1440: "Day before" } as Record<number, string>,
    pushSoon: "Phone reminders start once the timer is set up.",
  },
};
const BN = "০১২৩৪৫৬৭৮৯";
const n = (x: number | string, lang: Lang) => (lang === "bn" ? String(x).replace(/\d/g, (c) => BN[+c]) : String(x));
const ymd = (y: number, m: number, d: number) => new Date(Date.UTC(y, m, d)).toISOString().slice(0, 10);

export default function CalendarView({ lang, today, todos, routines, days, students, batches }: {
  lang: Lang; today: string; todos: Todo[]; routines: Routine[]; days: RoutineDay[];
  students: { id: string; name: string }[]; batches: { id: string; name: string }[];
}) {
  const s = L[lang];
  const toast = useToast();
  const [, start] = useTransition();
  const [month, setMonth] = useState(() => today.slice(0, 7)); // YYYY-MM
  const [sel, setSel] = useState(today);
  const [form, setForm] = useState<Routine | "new" | null>(null);
  const [noteFor, setNoteFor] = useState<{ r: Routine; date: string; note: string } | null>(null);

  const dayMap = useMemo(() => new Map(days.map((d) => [`${d.routine_id}|${d.on_date}`, d])), [days]);
  const todoByDate = useMemo(() => {
    const m = new Map<string, Todo[]>();
    for (const t of todos) if (t.due_date) m.set(t.due_date, [...(m.get(t.due_date) ?? []), t]);
    return m;
  }, [todos]);

  const [y, mo] = month.split("-").map(Number);
  const first = ymd(y, mo - 1, 1);
  const lead = ORDER.indexOf(weekday(first));
  const count = new Date(Date.UTC(y, mo, 0)).getUTCDate();
  const cells = Array.from({ length: Math.ceil((lead + count) / 7) * 7 }, (_, i) => addDays(first, i - lead));
  const shift = (k: number) => {
    const d = new Date(Date.UTC(y, mo - 1 + k, 1));
    setMonth(d.toISOString().slice(0, 7));
  };
  const monthName = new Date(first + "T00:00:00Z").toLocaleDateString(lang === "bn" ? "bn-BD" : "en-GB", { timeZone: "UTC", month: "long", year: "numeric" });

  const selRoutines = routinesOn(routines, sel);
  const selTodos = todoByDate.get(sel) ?? [];
  const setDay = (r: Routine, date: string, v: { skipped: boolean; done: boolean; note: string | null }) =>
    start(async () => { const x = await setRoutineDay(r.id, date, v); if (x.ok) toast(s.saved); });

  return (
    <div className="space-y-5">
      <section className="card p-3 sm:p-4">
        <div className="mb-3 flex items-center gap-2">
          <button type="button" className="icon-btn" onClick={() => shift(-1)} aria-label="prev"><ChevronLeft size={18} /></button>
          <h2 className="t-section flex-1 text-center">{monthName}</h2>
          <button type="button" className="icon-btn" onClick={() => shift(1)} aria-label="next"><ChevronRight size={18} /></button>
          <button type="button" className="chip" onClick={() => { setMonth(today.slice(0, 7)); setSel(today); }}>{s.today}</button>
        </div>
        <div className="grid grid-cols-7 gap-1 text-center text-xs text-muted">
          {ORDER.map((w) => <div key={w} className="py-1">{DAY[lang][w]}</div>)}
        </div>
        <div className="grid grid-cols-7 gap-1">
          {cells.map((c) => {
            const inMonth = c.slice(0, 7) === month;
            const rs = routinesOn(routines, c).filter((r) => !dayMap.get(`${r.id}|${c}`)?.skipped);
            const ts = todoByDate.get(c) ?? [];
            const late = ts.some((t) => bucketOf(t, today) === "late");
            return (
              <button key={c} type="button" onClick={() => setSel(c)} aria-pressed={sel === c}
                className={`flex min-h-[52px] flex-col items-center gap-1 rounded-lg border p-1 text-sm transition sm:min-h-[64px]
                  ${sel === c ? "border-accent bg-accent-soft" : "border-transparent hover:bg-surface-2"}
                  ${inMonth ? "" : "opacity-40"}`}>
                <span className={`flex h-6 w-6 items-center justify-center rounded-full ${c === today ? "bg-accent font-semibold text-accent-text" : ""}`}>
                  {n(Number(c.slice(8)), lang)}
                </span>
                <span className="flex flex-wrap justify-center gap-0.5">
                  {rs.slice(0, 3).map((r) => <span key={r.id} className="h-1.5 w-3 rounded-full bg-accent" />)}
                  {ts.slice(0, 3).map((t) => <span key={t.id} className={`h-1.5 w-1.5 rounded-full ring-1 ring-offset-0 ${late ? "bg-danger ring-danger" : "bg-transparent ring-warn"}`} />)}
                </span>
              </button>
            );
          })}
        </div>
        <div className="mt-2 flex gap-4 text-xs text-muted">
          <span className="flex items-center gap-1"><span className="h-1.5 w-3 rounded-full bg-accent" />{s.routines}</span>
          <span className="flex items-center gap-1"><span className="h-1.5 w-1.5 rounded-full ring-1 ring-warn" />{s.tasks}</span>
        </div>
      </section>

      <section className="card p-4">
        <h2 className="t-section mb-3">
          {new Date(sel + "T00:00:00Z").toLocaleDateString(lang === "bn" ? "bn-BD" : "en-GB", { timeZone: "UTC", weekday: "long", day: "numeric", month: "long" })}
        </h2>
        {selRoutines.length + selTodos.length === 0 && <p className="text-sm text-muted">{s.none}</p>}
        <ul className="space-y-2">
          {selRoutines.map((r) => {
            const d = dayMap.get(`${r.id}|${sel}`);
            return (
              <li key={r.id} className={`rounded-lg border border-border p-3 ${d?.skipped ? "opacity-60" : ""}`}>
                <div className="flex items-start gap-3">
                  <Repeat size={16} className="mt-0.5 flex-none text-accent" />
                  <div className="min-w-0 flex-1">
                    <p className={`text-sm font-medium ${d?.skipped ? "line-through" : ""}`}>{r.title}</p>
                    <p className="mt-0.5 flex flex-wrap gap-x-3 text-xs text-muted">
                      {r.at_time && <span className="flex items-center gap-1"><Clock size={12} />{hm12(r.at_time, lang)}</span>}
                      {r.who && <span className="flex items-center gap-1"><Users size={12} />{r.who}</span>}
                      {d?.skipped && <span className="text-danger">{s.skipped}</span>}
                      {d?.done && <span className="text-ok">{s.done} ✓</span>}
                    </p>
                    {d?.note && <p className="mt-1 whitespace-pre-wrap text-xs">{d.note}</p>}
                  </div>
                </div>
                <div className="mt-2 flex flex-wrap gap-2">
                  {d?.skipped ? (
                    <button type="button" className="chip" onClick={() => setDay(r, sel, { skipped: false, done: false, note: d?.note ?? null })}><Undo2 size={14} />{s.unskip}</button>
                  ) : (
                    <>
                      <button type="button" className="chip" data-active={!!d?.done}
                        onClick={() => setDay(r, sel, { skipped: false, done: !d?.done, note: d?.note ?? null })}><CheckCircle2 size={14} />{s.held}</button>
                      <button type="button" className="chip" onClick={() => setNoteFor({ r, date: sel, note: d?.note ?? "" })}><NotebookPen size={14} />{s.note}</button>
                      <button type="button" className="chip" onClick={() => setDay(r, sel, { skipped: true, done: false, note: d?.note ?? null })}><Ban size={14} />{s.skip}</button>
                    </>
                  )}
                </div>
              </li>
            );
          })}
          {selTodos.map((t) => (
            <li key={t.id} className="flex items-start gap-3 rounded-lg border border-border p-3">
              <span className={`mt-1.5 h-2 w-2 flex-none rounded-full ${bucketOf(t, today) === "late" ? "bg-danger" : "bg-warn"}`} />
              <div className="min-w-0 flex-1">
                <p className="break-words text-sm">{t.text}</p>
                {t.due_time && <p className="text-xs text-muted">{hm12(t.due_time.slice(0, 5), lang)}</p>}
              </div>
            </li>
          ))}
        </ul>
      </section>

      <section className="card p-4">
        <div className="mb-3 flex items-center gap-2">
          <Repeat size={18} className="text-accent" />
          <h2 className="t-section flex-1">{s.routines}</h2>
          <button type="button" className="btn" onClick={() => setForm("new")}><Plus size={16} />{s.newR}</button>
        </div>
        {routines.length === 0 ? <p className="text-sm text-muted">{s.noR}</p> : (
          <ul className="divide-y divide-border">
            {routines.map((r) => (
              <li key={r.id} className={`flex items-center gap-3 py-2.5 ${r.active ? "" : "opacity-60"}`}>
                <div className="min-w-0 flex-1">
                  <p className="text-sm font-medium">{r.title}{!r.active && <span className="ml-2 text-xs text-muted">({s.paused})</span>}</p>
                  <p className="text-xs text-muted">
                    {ORDER.filter((w) => r.days.includes(w)).map((w) => DAY[lang][w]).join(", ")}
                    {r.at_time ? ` · ${hm12(r.at_time, lang)}` : ""}{r.who ? ` · ${r.who}` : ""}
                    {r.at_time && r.remind_min > 0 ? <> · <Bell size={11} className="inline" /> {s.rem[r.remind_min] ?? ""}</> : null}
                  </p>
                </div>
                <Menu label={s.edit} panelClassName="w-48" trigger={<span className="flex h-8 w-8 items-center justify-center rounded-lg text-muted hover:bg-surface-2"><MoreHorizontal size={16} /></span>}>
                  <MenuItem icon={<Pencil size={15} />} onClick={() => setForm(r)}>{s.edit}</MenuItem>
                  <MenuItem icon={r.active ? <Pause size={15} /> : <Play size={15} />} onClick={() => start(() => setRoutineActive(r.id, !r.active))}>{r.active ? s.pause : s.resume}</MenuItem>
                  <MenuItem icon={<Trash2 size={15} />} danger onClick={() => { if (confirm(`${s.del}: ${r.title}?`)) start(() => deleteRoutine(r.id)); }}>{s.del}</MenuItem>
                </Menu>
              </li>
            ))}
          </ul>
        )}
      </section>

      {form && <RoutineForm lang={lang} init={form === "new" ? null : form} students={students} batches={batches}
        preDay={weekday(sel)} onClose={() => setForm(null)} />}

      <Modal open={!!noteFor} onClose={() => setNoteFor(null)} title={noteFor ? `${s.note} — ${noteFor.r.title}` : ""} closeLabel={s.cancel}
        footer={<div className="flex justify-end gap-2">
          <button type="button" className="btn-ghost" onClick={() => setNoteFor(null)}>{s.cancel}</button>
          <button type="button" className="btn" onClick={() => {
            if (!noteFor) return;
            setDay(noteFor.r, noteFor.date, { skipped: false, done: true, note: noteFor.note.trim() || null });
            setNoteFor(null);
          }}>{s.save}</button>
        </div>}>
        {noteFor && <textarea className="input min-h-[120px] w-full" value={noteFor.note} placeholder={s.notePh} maxLength={1000} autoFocus
          onChange={(e) => setNoteFor({ ...noteFor, note: e.target.value })} />}
      </Modal>
    </div>
  );
}

function RoutineForm({ lang, init, students, batches, preDay, onClose }: {
  lang: Lang; init: Routine | null; students: { id: string; name: string }[]; batches: { id: string; name: string }[];
  preDay: number; onClose: () => void;
}) {
  const s = L[lang];
  const toast = useToast();
  const [pending, start] = useTransition();
  const [title, setTitle] = useState(init?.title ?? "");
  const [days, setDays] = useState<number[]>(init?.days ?? [preDay]);
  const [time, setTime] = useState(init?.at_time ?? "17:00");
  const [remind, setRemind] = useState(init?.remind_min ?? 60);
  const [who, setWho] = useState(init?.student_id ? `s:${init.student_id}` : init?.batch_id ? `b:${init.batch_id}` : "");

  const save = () => start(async () => {
    const r = await saveRoutine(init?.id ?? null, {
      title: title.trim(), days, time: time || null, remind,
      studentId: who.startsWith("s:") ? who.slice(2) : null, batchId: who.startsWith("b:") ? who.slice(2) : null,
    });
    if (r.ok) { toast(s.saved); onClose(); } else toast(r.error, { tone: "danger" });
  });

  return (
    <Modal open onClose={onClose} title={init ? s.edit : s.newR} closeLabel={s.cancel}
      footer={<div className="flex justify-end gap-2">
        <button type="button" className="btn-ghost" onClick={onClose}>{s.cancel}</button>
        <button type="button" className="btn" disabled={pending || !title.trim() || days.length === 0} onClick={save}>{s.save}</button>
      </div>}>
      <div className="space-y-4">
        <label className="block"><span className="label">{s.title}</span>
          <input className="input w-full" value={title} maxLength={200} placeholder={s.titlePh} onChange={(e) => setTitle(e.target.value)} autoFocus />
        </label>
        <div><span className="label">{s.days}</span>
          <div className="flex flex-wrap gap-2">
            {ORDER.map((w) => (
              <button key={w} type="button" className="chip" aria-pressed={days.includes(w)}
                onClick={() => setDays((ds) => (ds.includes(w) ? ds.filter((x) => x !== w) : [...ds, w]))}>{DAY[lang][w]}</button>
            ))}
          </div>
        </div>
        <div className="grid gap-3 sm:grid-cols-2">
          <label className="block"><span className="label">{s.time}</span>
            <input type="time" className="input w-full" value={time} onChange={(e) => setTime(e.target.value)} />
          </label>
          <label className="block"><span className="label">{s.remind}</span>
            <select className="input w-full" value={remind} disabled={!time} onChange={(e) => setRemind(Number(e.target.value))}>
              {[0, 15, 30, 60, 120, 1440].map((m) => <option key={m} value={m}>{s.rem[m]}</option>)}
            </select>
          </label>
        </div>
        <label className="block"><span className="label">{s.who}</span>
          <select className="input w-full" value={who} onChange={(e) => setWho(e.target.value)}>
            <option value="">{s.nobody}</option>
            {batches.length > 0 && <optgroup label={s.batch}>{batches.map((b) => <option key={b.id} value={`b:${b.id}`}>{b.name}</option>)}</optgroup>}
            {students.length > 0 && <optgroup label={s.student}>{students.map((x) => <option key={x.id} value={`s:${x.id}`}>{x.name}</option>)}</optgroup>}
          </select>
        </label>
        <p className="text-xs text-muted">{s.pushSoon}</p>
      </div>
    </Modal>
  );
}
