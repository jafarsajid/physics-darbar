"use client";

import { useMemo, useState, useTransition } from "react";
import { Bell, CalendarDays, Eye, Loader2, Megaphone, MoreHorizontal, Pin, PinOff, Search, Send, Trash2, Users } from "lucide-react";
import { Meta } from "@/components/ui/basics";
import Menu, { MenuItem } from "@/components/ui/Menu";
import { EmptyState } from "@/components/ui/basics";
import { useToast } from "@/components/ui/Toast";
import { fmtDate, num, translator, type Lang } from "@/lib/i18n/dict";
import { deleteAnnouncement, postAnnouncement, setPinned } from "./actions";

export type ANotice = {
  id: string; title: string; body: string | null; pinned: boolean; created_at: string;
  push_sent: number; target: string; seen: number; total: number;
};
type Target = { kind: "all" | "program" | "batch" | "student"; id: string | null };

/** Composer on top (like a social post box), earlier notices below with seen counts (UX_SPEC §3.12). */
export default function Announcements({ lang, notices, batches, students, program }: {
  lang: Lang; notices: ANotice[]; batches: { id: string; name: string }[];
  students: { id: string; name: string; username: string }[]; program: { id: string; label: string } | null;
}) {
  const t = translator(lang);
  const toast = useToast();
  const [pending, start] = useTransition();
  const [text, setText] = useState("");
  const [pinned, setPin] = useState(false);
  const def: Target = program ? { kind: "program", id: program.id } : { kind: "all", id: null };
  const [target, setTarget] = useState<Target>(def);
  const [q, setQ] = useState("");

  const found = useMemo(() => {
    const n = q.trim().toLowerCase();
    return n ? students.filter((s) => s.name.toLowerCase().includes(n) || s.username.includes(n)).slice(0, 6) : [];
  }, [q, students]);
  const chosenStudent = target.kind === "student" ? students.find((s) => s.id === target.id) : null;
  const is = (k: Target["kind"], id: string | null) => target.kind === k && target.id === id;

  function send() {
    if (!text.trim()) return;
    start(async () => {
      const r = await postAnnouncement({ text, target, pinned });
      if (!r.ok) { toast(r.error, { tone: "danger" }); return; }
      toast(`${num(r.people, lang)}${lang === "bn" ? " " : ""}${t("an.sent")} · ${num(r.phones, lang)} ${t("an.phones")}`);
      setText(""); setPin(false); setTarget(def); setQ("");
    });
  }

  return (
    <div className="space-y-6">
      <section className="card p-4">
        <textarea rows={3} value={text} onChange={(e) => setText(e.target.value)} placeholder={t("an.ph")}
          onKeyDown={(e) => { if ((e.ctrlKey || e.metaKey) && e.key === "Enter") { e.preventDefault(); send(); } }}
          className="block w-full resize-y bg-transparent text-[15px] outline-none" />
        <div className="mt-3 space-y-3 border-t border-border pt-3">
          <div className="flex flex-wrap items-center gap-2">
            <span className="t-small text-muted">{t("an.to")}</span>
            {program
              ? <button type="button" className="chip" data-active={is("program", program.id)} onClick={() => setTarget({ kind: "program", id: program.id })}>{program.label}</button>
              : <button type="button" className="chip" data-active={is("all", null)} onClick={() => setTarget({ kind: "all", id: null })}>{t("an.everyone")}</button>}
            {batches.map((b) => (
              <button key={b.id} type="button" className="chip" data-active={is("batch", b.id)} onClick={() => setTarget({ kind: "batch", id: b.id })}>{b.name}</button>
            ))}
            {chosenStudent
              ? <button type="button" className="chip" data-active="true" onClick={() => setTarget(def)}>{chosenStudent.name} ✕</button>
              : (
                <label className="relative">
                  <Search size={14} className="pointer-events-none absolute left-2.5 top-1/2 -translate-y-1/2 text-muted" />
                  <input className="chip w-40 bg-transparent pl-7 outline-none" placeholder={t("an.student")} value={q} onChange={(e) => setQ(e.target.value)} />
                  {found.length > 0 && (
                    <ul className="absolute left-0 z-30 mt-1 w-64 rounded-[var(--radius-control)] border border-border bg-surface p-1 shadow-[var(--shadow)]">
                      {found.map((s) => (
                        <li key={s.id}><button type="button" className="flex min-h-[40px] w-full items-center rounded-lg px-2.5 text-left text-sm hover:bg-surface-2"
                          onClick={() => { setTarget({ kind: "student", id: s.id }); setQ(""); }}>{s.name} <span className="ml-1 text-muted">@{s.username}</span></button></li>
                      ))}
                    </ul>
                  )}
                </label>
              )}
          </div>
          <div className="flex items-center gap-2">
            <button type="button" className="chip" aria-pressed={pinned} onClick={() => setPin(!pinned)}><Pin size={14} />{t("an.pin")}</button>
            <span className="flex-1" />
            <button type="button" className="btn" disabled={pending || !text.trim()} onClick={send}>
              {pending ? <Loader2 size={17} className="spin" /> : <Send size={17} />}{t("an.post")}
            </button>
          </div>
        </div>
      </section>

      {notices.length === 0 ? (
        <EmptyState icon={<Megaphone size={26} />} title={t("an.none")} body={t("an.noneBody")} />
      ) : (
        <ul className="space-y-3">
          {notices.map((n) => (
            <li key={n.id} className={`card anim-fade p-4 ${n.pinned ? "border-accent/60" : ""}`}>
              <div className="flex gap-3">
                <div className="min-w-0 flex-1">
                  <div className="flex items-start gap-2">
                    {n.pinned && <Pin size={15} className="mt-1 flex-none text-accent" />}
                    <p className="font-semibold">{n.title}</p>
                  </div>
                  {n.body && <p className="mt-1 whitespace-pre-line text-sm text-muted">{n.body}</p>}
                  <div className="t-small mt-2 flex flex-wrap items-center gap-x-3 gap-y-1 text-muted">
                    <Meta icon={Users}>{n.target}</Meta>
                    <Meta icon={CalendarDays}>{fmtDate(n.created_at, lang)}</Meta>
                    <Meta icon={Eye} label={t("an.seen")} tone={n.total > 0 && n.seen >= n.total ? "ok" : "muted"}>{num(n.seen, lang)}/{num(n.total, lang)}</Meta>
                    {n.push_sent > 0 && <Meta icon={Bell} label={t("an.phones")}>{num(n.push_sent, lang)}</Meta>}
                  </div>
                </div>
                <Menu label="more" panelClassName="w-44" trigger={<span className="icon-btn -mr-2 -mt-2"><MoreHorizontal size={18} /></span>}>
                  {(close) => (
                    <>
                      <MenuItem icon={n.pinned ? <PinOff size={16} /> : <Pin size={16} />}
                        onClick={() => { close(); start(() => setPinned(n.id, !n.pinned)); }}>{n.pinned ? t("an.unpin") : t("an.pin")}</MenuItem>
                      <MenuItem danger icon={<Trash2 size={16} />} onClick={() => {
                        close();
                        if (confirm(t("an.confirmDelete"))) start(async () => { await deleteAnnouncement(n.id); toast(t("an.deleted")); });
                      }}>{t("an.delete")}</MenuItem>
                    </>
                  )}
                </Menu>
              </div>
            </li>
          ))}
        </ul>
      )}
    </div>
  );
}
