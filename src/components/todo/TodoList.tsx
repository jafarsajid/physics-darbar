"use client";

import { useMemo, useRef, useState, useTransition } from "react";
import Link from "next/link";
import { ArrowRight, CalendarDays, Check, ChevronDown, ChevronUp, ListTodo, MoreHorizontal, Pencil, Plus, Trash2, X } from "lucide-react";
import Menu, { MenuItem } from "@/components/ui/Menu";
import { useToast } from "@/components/ui/Toast";
import { addTodo, deleteTodo, setTodoDone, updateTodo } from "@/app/teacher/calendar/actions";
import type { AutoTask } from "@/lib/auto-tasks";
import { bucketOf, dhakaToday, hm12, parseQuick, sortTodos, type Bucket, type Todo } from "@/lib/todos";

type Lang = "bn" | "en";
const L = {
  bn: {
    title: "করণীয়", ph: "নতুন কাজ… (যেমন: কাল ৫টায় রাফির কুইজ)", add: "যোগ করো", all: "সব দেখো", less: "কম দেখাও",
    empty: "কোনো কাজ বাকি নেই 🎉", done: "শেষ হয়েছে", undo: "ফিরিয়ে আনো", edit: "বদলাও", del: "মুছে ফেলো",
    date: "তারিখ", time: "সময়", save: "সেভ", cancel: "বাতিল", open: "ক্যালেন্ডারে খোলো", deleted: "মুছে ফেলা হয়েছে",
    b: { late: "সময় পার", today: "আজ", soon: "সামনে", later: "পরে", nodate: "তারিখ ছাড়া" } as Record<Bucket, string>,
    tmr: "কাল", hint: "লেখার সময় আজ/কাল/পরশু, শনিবার, ৫টায়, রাত ৮টা লিখলে তারিখ-সময় নিজে বসে যাবে",
  },
  en: {
    title: "To-do", ph: "New task… (e.g. tomorrow 5pm Rafi's quiz)", add: "Add", all: "Show all", less: "Show less",
    empty: "Nothing pending 🎉", done: "Done", undo: "Undo", edit: "Edit", del: "Delete",
    date: "Date", time: "Time", save: "Save", cancel: "Cancel", open: "Open calendar", deleted: "Deleted",
    b: { late: "Overdue", today: "Today", soon: "Soon", later: "Later", nodate: "No date" } as Record<Bucket, string>,
    tmr: "Tomorrow", hint: "Type today/tomorrow, a weekday, 5pm or 17:30 and the date & time fill in by themselves",
  },
};
const TONE: Record<Bucket, string> = {
  late: "text-danger", today: "text-warn", soon: "text-accent", later: "text-muted", nodate: "text-muted",
};
const BN = "০১২৩৪৫৬৭৮৯";
const d = (s: string, lang: Lang) => (lang === "bn" ? s.replace(/\d/g, (c) => BN[+c]) : s);

function whenLabel(t: Todo, today: string, lang: Lang) {
  if (!t.due_date) return "";
  const tm = hm12(t.due_time, lang);
  const tomorrow = new Date(new Date(today + "T00:00:00Z").getTime() + 86400_000).toISOString().slice(0, 10);
  const day = t.due_date === today ? L[lang].b.today : t.due_date === tomorrow ? L[lang].tmr
    : new Date(t.due_date + "T00:00:00Z").toLocaleDateString(lang === "bn" ? "bn-BD" : "en-GB", { timeZone: "UTC", weekday: "short", day: "numeric", month: "short" });
  return tm ? `${day}, ${tm}` : day;
}

/**
 * The mentor's to-do, like a phone home-screen widget. `compact` (dashboard) shows the
 * `limit` most urgent and expands in place; full mode (calendar page) shows everything.
 */
export default function TodoList({ lang, initial, compact = false, limit = 5, defaultDate = null, auto = [] }: {
  lang: Lang; initial: Todo[]; compact?: boolean; limit?: number; defaultDate?: string | null; auto?: AutoTask[];
}) {
  const s = L[lang];
  const toast = useToast();
  const [items, setItems] = useState<Todo[]>(initial);
  const [text, setText] = useState("");
  const [showWhen, setShowWhen] = useState(false);
  const [date, setDate] = useState<string>(defaultDate ?? "");
  const [time, setTime] = useState("");
  const [open, setOpen] = useState(!compact);
  const [editing, setEditing] = useState<string | null>(null);
  const [, start] = useTransition();
  const input = useRef<HTMLInputElement>(null);

  const today = dhakaToday();
  const nowHM = new Date(Date.now() + 6 * 3600_000).toISOString().slice(11, 16);
  const sorted = useMemo(() => sortTodos(items.filter((x) => !x.done_at), today), [items, today]);
  const shown = open ? sorted : sorted.slice(0, limit);
  const late = sorted.filter((x) => bucketOf(x, today, nowHM) === "late").length;

  const submit = () => {
    if (!text.trim()) return;
    const q = parseQuick(text, today);
    const due = date || q.date;
    const at = date ? time || null : q.time;
    const temp: Todo = { id: `tmp-${Date.now()}`, text: q.text, due_date: due || null, due_time: due ? at || null : null, done_at: null, created_at: new Date().toISOString() };
    setItems((xs) => [temp, ...xs]);
    setText(""); setDate(defaultDate ?? ""); setTime(""); setShowWhen(false);
    start(async () => {
      const r = await addTodo({ text: temp.text, date: temp.due_date, time: temp.due_time?.slice(0, 5) ?? null });
      if (r.ok) setItems((xs) => xs.map((x) => (x.id === temp.id ? r.todo as Todo : x)));
      else { setItems((xs) => xs.filter((x) => x.id !== temp.id)); toast(r.error, { tone: "danger" }); }
    });
    input.current?.focus();
  };

  const tick = (t: Todo) => {
    if (t.id.startsWith("tmp-")) return;
    setItems((xs) => xs.map((x) => (x.id === t.id ? { ...x, done_at: new Date().toISOString() } : x)));
    start(() => setTodoDone(t.id, true));
    toast(`${s.done}: ${t.text}`, {
      undoLabel: s.undo,
      undo: () => {
        setItems((xs) => xs.map((x) => (x.id === t.id ? { ...x, done_at: null } : x)));
        start(() => setTodoDone(t.id, false));
      },
    });
  };
  const remove = (t: Todo) => {
    setItems((xs) => xs.filter((x) => x.id !== t.id));
    start(() => deleteTodo(t.id));
    toast(s.deleted, { tone: "info" });
  };

  return (
    <section className="card p-4">
      <div className="mb-3 flex items-center gap-2">
        <ListTodo size={18} className="text-accent" />
        <h2 className="t-section flex-1">{s.title}
          {sorted.length > 0 && <span className="ml-2 text-sm font-normal text-muted">{d(String(sorted.length), lang)}</span>}
          {late > 0 && <span className="ml-2 rounded-full bg-danger/15 px-2 py-0.5 text-xs font-medium text-danger">{d(String(late), lang)} {s.b.late}</span>}
        </h2>
        {compact && <Link href="/teacher/calendar" className="text-sm text-muted hover:text-accent">{s.open}</Link>}
      </div>

      <form onSubmit={(e) => { e.preventDefault(); submit(); }} className="space-y-2">
        <div className="flex gap-2">
          <input ref={input} className="input min-w-0 flex-1" value={text} maxLength={500}
            onChange={(e) => setText(e.target.value)} placeholder={s.ph} aria-label={s.ph} />
          <button type="button" className="btn-ghost px-3" aria-pressed={showWhen} aria-label={s.date} title={s.date}
            onClick={() => setShowWhen((v) => !v)}><CalendarDays size={16} /></button>
          <button type="submit" className="btn px-3" aria-label={s.add} disabled={!text.trim()}><Plus size={18} /></button>
        </div>
        {showWhen && (
          <div className="flex flex-wrap items-center gap-2 text-sm">
            <input type="date" className="input w-auto" value={date} onChange={(e) => setDate(e.target.value)} aria-label={s.date} />
            <input type="time" className="input w-auto" value={time} onChange={(e) => setTime(e.target.value)} aria-label={s.time} disabled={!date} />
            {date && <button type="button" className="text-muted hover:text-text" onClick={() => { setDate(""); setTime(""); }} aria-label={s.cancel}><X size={16} /></button>}
          </div>
        )}
        {!compact && <p className="text-xs text-muted">{s.hint}</p>}
      </form>

      {auto.length > 0 && (
        <ul className="mt-3 space-y-1">
          {auto.map((a) => (
            <li key={a.key}>
              <Link href={a.href} className="flex items-center gap-3 rounded-lg bg-surface-2 px-3 py-2 text-sm hover:text-accent">
                <span className={`h-2 w-2 flex-none rounded-full ${a.tone === "danger" ? "bg-danger" : a.tone === "warn" ? "bg-warn" : "bg-muted"}`} />
                <span className="min-w-0 flex-1 break-words">{a.text}</span>
                <ArrowRight size={14} className="flex-none text-muted" />
              </Link>
            </li>
          ))}
        </ul>
      )}

      {sorted.length === 0 ? (auto.length > 0 ? null :
        <p className="py-4 text-center text-sm text-muted">{s.empty}</p>
      ) : (
        <ul className="mt-3 divide-y divide-border">
          {shown.map((t) => {
            const b = bucketOf(t, today, nowHM);
            return editing === t.id ? (
              <EditRow key={t.id} t={t} lang={lang} onCancel={() => setEditing(null)} onSave={(n) => {
                setItems((xs) => xs.map((x) => (x.id === t.id ? { ...x, ...n } : x)));
                setEditing(null);
                start(async () => { await updateTodo(t.id, { text: n.text, date: n.due_date, time: n.due_time }); });
              }} />
            ) : (
              <li key={t.id} className="flex items-start gap-3 py-2.5">
                <button type="button" onClick={() => tick(t)} aria-label={s.done}
                  className="group mt-0.5 flex h-5 w-5 flex-none items-center justify-center rounded-full border-2 border-border hover:border-accent">
                  <Check size={12} className="text-accent opacity-0 group-hover:opacity-100" />
                </button>
                <div className="min-w-0 flex-1">
                  <p className="break-words text-sm">{t.text}</p>
                  {t.due_date && <p className={`mt-0.5 text-xs ${TONE[b]}`}>{b === "late" ? `${s.b.late} · ` : ""}{whenLabel(t, today, lang)}</p>}
                </div>
                <Menu label={s.edit} panelClassName="w-44" trigger={<span className="flex h-7 w-7 items-center justify-center rounded-lg text-muted hover:bg-surface-2"><MoreHorizontal size={16} /></span>}>
                    <MenuItem icon={<Pencil size={15} />} onClick={() => setEditing(t.id)}>{s.edit}</MenuItem>
                    <MenuItem icon={<Trash2 size={15} />} danger onClick={() => remove(t)}>{s.del}</MenuItem>
                  </Menu>
              </li>
            );
          })}
        </ul>
      )}

      {compact && sorted.length > limit && (
        <button type="button" onClick={() => setOpen((o) => !o)}
          className="mt-2 flex w-full items-center justify-center gap-1 rounded-lg py-2 text-sm text-muted hover:bg-surface-2 hover:text-text">
          {open ? <><ChevronUp size={16} />{s.less}</> : <><ChevronDown size={16} />{s.all} ({d(String(sorted.length), lang)})</>}
        </button>
      )}
    </section>
  );
}

function EditRow({ t, lang, onSave, onCancel }: {
  t: Todo; lang: Lang; onCancel: () => void;
  onSave: (n: { text: string; due_date: string | null; due_time: string | null }) => void;
}) {
  const s = L[lang];
  const [text, setText] = useState(t.text);
  const [date, setDate] = useState(t.due_date ?? "");
  const [time, setTime] = useState(t.due_time?.slice(0, 5) ?? "");
  return (
    <li className="space-y-2 py-2.5">
      <input className="input w-full" value={text} maxLength={500} autoFocus onChange={(e) => setText(e.target.value)} aria-label={s.title} />
      <div className="flex flex-wrap items-center gap-2">
        <input type="date" className="input w-auto" value={date} onChange={(e) => setDate(e.target.value)} aria-label={s.date} />
        <input type="time" className="input w-auto" value={time} disabled={!date} onChange={(e) => setTime(e.target.value)} aria-label={s.time} />
        <div className="ml-auto flex gap-2">
          <button type="button" className="btn-ghost" onClick={onCancel}>{s.cancel}</button>
          <button type="button" className="btn" disabled={!text.trim()}
            onClick={() => onSave({ text: text.trim(), due_date: date || null, due_time: date && time ? time : null })}>{s.save}</button>
        </div>
      </div>
    </li>
  );
}
