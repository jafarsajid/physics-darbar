"use client";

import { useState, useTransition } from "react";
import { CalendarPlus, Copy, Loader2, RefreshCw, Smartphone } from "lucide-react";
import { useToast } from "@/components/ui/Toast";
import { makeFeed } from "./actions";

const L = {
  bn: {
    title: "ফোনের ক্যালেন্ডারে দেখাও", make: "লিংক বানাও", google: "Google Calendar", apple: "iPhone ক্যালেন্ডার",
    copy: "লিংক কপি", copied: "কপি হয়েছে", reset: "নতুন লিংক (পুরনোটা বন্ধ)", resetQ: "পুরনো লিংক কাজ করা বন্ধ করবে। নতুন বানাবে?",
    note: "রুটিন ক্লাস আর তারিখের কাজ ফোনের নিজের অ্যালার্মেও বাজবে। Google মাঝে মাঝে কয়েক ঘণ্টা দেরিতে আপডেট করে। লিংকটা কাউকে দিও না।",
  },
  en: {
    title: "Show in phone calendar", make: "Make link", google: "Google Calendar", apple: "iPhone Calendar",
    copy: "Copy link", copied: "Copied", reset: "New link (old one stops)", resetQ: "The old link will stop working. Make a new one?",
    note: "Routine classes and dated tasks ring with your phone's own alarms too. Google can lag a few hours. Keep the link private.",
  },
};

export default function FeedLink({ lang, token: t0 }: { lang: "bn" | "en"; token: string | null }) {
  const s = L[lang];
  const toast = useToast();
  const [token, setToken] = useState(t0);
  const [pending, start] = useTransition();
  const host = "physics-darbar.vercel.app";
  const https = token ? `https://${host}/api/ics/${token}` : "";
  const webcal = https.replace(/^https:/, "webcal:");
  const make = (reset: boolean) => start(async () => { const r = await makeFeed(reset); if (r.ok) setToken(r.token); });

  return (
    <section className="card p-4">
      <div className="mb-2 flex items-center gap-2">
        <Smartphone size={18} className="text-accent" />
        <h2 className="t-section flex-1">{s.title}</h2>
      </div>
      {!token ? (
        <button type="button" className="btn" disabled={pending} onClick={() => make(false)}>
          {pending ? <Loader2 size={16} className="spin" /> : <CalendarPlus size={16} />}{s.make}
        </button>
      ) : (
        <div className="space-y-2">
          <div className="flex flex-wrap gap-2">
            <a className="btn-ghost" href={`https://calendar.google.com/calendar/r?cid=${encodeURIComponent(webcal)}`} target="_blank" rel="noreferrer">
              <CalendarPlus size={16} />{s.google}</a>
            <a className="btn-ghost" href={webcal}><CalendarPlus size={16} />{s.apple}</a>
            <button type="button" className="btn-ghost" onClick={() => { navigator.clipboard?.writeText(https).then(() => toast(s.copied)).catch(() => {}); }}>
              <Copy size={16} />{s.copy}</button>
          </div>
          <button type="button" className="text-xs text-muted hover:text-danger" disabled={pending}
            onClick={() => { if (confirm(s.resetQ)) make(true); }}><RefreshCw size={12} className="mr-1 inline" />{s.reset}</button>
        </div>
      )}
      <p className="mt-2 text-xs text-muted">{s.note}</p>
    </section>
  );
}
