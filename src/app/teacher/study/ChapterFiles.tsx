"use client";

import { useState, useTransition } from "react";
import { FileDown, Loader2, Paperclip, Trash2 } from "lucide-react";
import { useToast } from "@/components/ui/Toast";
import { translator, type Lang } from "@/lib/i18n/dict";
import { addChapterFile, deleteChapterFile, prepareChapterUpload } from "./files-actions";

/** The mentor's PDFs for one chapter: attach, open, remove. */
export default function ChapterFiles({ chapterId, files, lang }: { chapterId: string; files: { id: string; title: string; url: string }[]; lang: Lang }) {
  const t = translator(lang);
  const toast = useToast();
  const [busy, setBusy] = useState(false);
  const [, start] = useTransition();

  async function upload(list: FileList | null) {
    const fs = Array.from(list ?? []);
    if (!fs.length) return;
    setBusy(true);
    try {
      for (const f of fs) {
        if (f.size > 50 * 1024 * 1024) { toast(t("cf.tooBig"), { tone: "warn" }); continue; }
        const r = await prepareChapterUpload(chapterId, f.type);
        if ("error" in r) { toast(t("cf.badType"), { tone: "danger" }); continue; }
        const res = await fetch(r.url, { method: "PUT", body: f, headers: { "Content-Type": f.type, "x-upsert": "false" } });
        if (!res.ok) { toast(t("cf.failed"), { tone: "danger" }); continue; }
        await addChapterFile(chapterId, f.name.replace(/\.[^.]+$/, ""), r.path, f.size);
      }
      toast(t("cf.added"));
    } finally { setBusy(false); }
  }

  return (
    <div className="flex flex-wrap items-center gap-2">
      {files.map((f) => (
        <span key={f.id} className="inline-flex items-center rounded-[var(--radius-control)] border border-border">
          <a href={f.url} target="_blank" rel="noreferrer" className="inline-flex items-center gap-1.5 px-2.5 py-1.5 text-sm hover:text-accent">
            <FileDown size={15} className="text-accent" />{f.title}
          </a>
          <button type="button" className="icon-btn !h-8 !w-8 hover:!text-danger" aria-label={t("common.delete")} title={t("common.delete")}
            onClick={() => { if (confirm(`${f.title} · ${t("common.delete")}?`)) start(async () => { await deleteChapterFile(f.id); }); }}>
            <Trash2 size={14} />
          </button>
        </span>
      ))}
      <label className="btn-quiet btn-sm cursor-pointer" title={t("cf.attach")}>
        {busy ? <Loader2 size={15} className="spin" /> : <Paperclip size={15} />}{t("cf.attach")}
        <input type="file" hidden multiple accept="application/pdf,image/*" disabled={busy} onChange={(e) => { upload(e.target.files); e.target.value = ""; }} />
      </label>
    </div>
  );
}
