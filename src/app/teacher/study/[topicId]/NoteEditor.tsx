"use client";

import { useActionState, useState, useTransition } from "react";
import { Eye, Loader2, Paperclip, PenLine, Sparkles, X } from "lucide-react";
import NoteBody from "@/components/NoteBody";
import { useToast } from "@/components/ui/Toast";
import { translator, type Key, type Lang } from "@/lib/i18n/dict";
import { shrinkImage } from "@/lib/client/shrink";
import { draftNoteWithAi, saveNote } from "../actions";
import VoiceButton from "@/components/ui/VoiceButton";

type File64 = { type: string; data: string; preview?: string; name: string };

export default function NoteEditor({ topicId, notes, lang }: {
  topicId: string; notes: { lang: string; body: string; is_published: boolean }[]; lang: Lang;
}) {
  const t = translator(lang);
  const toast = useToast();
  const [state, action, pending] = useActionState(saveNote, undefined);
  const [noteLang, setNoteLang] = useState<Lang>(lang);
  const current = notes.find((n) => n.lang === noteLang);
  const [body, setBody] = useState(current?.body ?? "");
  const [published, setPublished] = useState(current?.is_published ?? true);
  const [preview, setPreview] = useState(false);
  const [ask, setAsk] = useState("");
  const [files, setFiles] = useState<File64[]>([]);
  const [busy, startAi] = useTransition();

  const switchLang = (l: Lang) => {
    const n = notes.find((x) => x.lang === l);
    setNoteLang(l); setBody(n?.body ?? ""); setPublished(n?.is_published ?? true); setPreview(false);
  };

  async function addFiles(list: FileList | File[] | null) {
    const fs = Array.from(list ?? []).filter((f) => f.type.startsWith("image/") || f.type === "application/pdf").slice(0, 8 - files.length);
    const ready = await Promise.all(fs.map(async (f): Promise<File64> => {
      if (f.type === "application/pdf") {
        const data = await new Promise<string>((res) => { const r = new FileReader(); r.onload = () => res(String(r.result).split(",")[1] ?? ""); r.readAsDataURL(f); });
        return { type: f.type, data, name: f.name };
      }
      const r = await shrinkImage(f, 1600, 0.85);
      return { type: r.type, data: r.data, preview: r.preview, name: f.name };
    }));
    setFiles([...files, ...ready]);
  }

  function draft() {
    if (body.trim() && !confirm(t("nd.replace"))) return;
    startAi(async () => {
      const r = await draftNoteWithAi(topicId, noteLang, ask, files.map(({ type, data }) => ({ type, data })));
      if (!r.ok) {
        const k = `ai.err.${r.error}` as Key;
        toast(t(k) !== k ? t(k) : `${t("ai.err.other")}: ${r.error}`, { tone: "danger" });
        return;
      }
      setBody(r.body); setPublished(false); setPreview(true);
      toast(t("nd.ready"));
    });
  }

  return (
    <details className="card mx-auto max-w-3xl p-4" open={!current}>
      <summary className="flex cursor-pointer items-center gap-2 font-semibold"><PenLine size={17} className="text-accent" />{t("study.edit")}</summary>
      <div className="mt-4 space-y-4">
        <div className="flex gap-2">
          {(["bn", "en"] as const).map((l) => (
            <button key={l} type="button" onClick={() => switchLang(l)} className="chip text-sm" data-active={noteLang === l}>
              {l === "bn" ? "বাংলা" : "English"}
            </button>
          ))}
        </div>

        {/* AI draft */}
        <div className="space-y-2 rounded-[var(--radius-control)] border border-accent/40 bg-accent-soft p-3"
          onDragOver={(e) => e.preventDefault()} onDrop={(e) => { e.preventDefault(); addFiles(e.dataTransfer.files); }}>
          <div className="flex items-center gap-2 text-sm font-semibold"><Sparkles size={16} className="text-accent" />{t("nd.title")}</div>
          <textarea rows={2} className="input text-sm" placeholder={t("nd.ph")} value={ask} onChange={(e) => setAsk(e.target.value)}
            onPaste={(e) => { const f = Array.from(e.clipboardData.files); if (f.length) { e.preventDefault(); addFiles(f); } }} />
          {files.length > 0 && (
            <div className="flex flex-wrap gap-2">
              {files.map((f, i) => (
                <div key={i} className="relative">
                  {/* eslint-disable-next-line @next/next/no-img-element */}
                  {f.preview ? <img src={f.preview} alt={f.name} className="h-14 w-14 rounded-lg border border-border object-cover" />
                    : <div className="flex h-14 w-14 items-center justify-center rounded-lg border border-border text-xs text-muted">PDF</div>}
                  <button type="button" aria-label={t("common.remove")} onClick={() => setFiles(files.filter((_, j) => j !== i))}
                    className="absolute -right-1.5 -top-1.5 flex h-5 w-5 items-center justify-center rounded-full bg-text text-bg"><X size={12} /></button>
                </div>
              ))}
            </div>
          )}
          <div className="flex items-center gap-2">
            <label className="btn-quiet btn-sm cursor-pointer" title={t("ai.fileHint")}>
              <Paperclip size={15} />{t("qb.attach")}
              <input type="file" hidden multiple accept="image/*,application/pdf" onChange={(e) => { addFiles(e.target.files); e.target.value = ""; }} />
            </label>
            <VoiceButton lang={lang} onText={(x) => setAsk((p) => (p.trim() ? `${p.trim()} ${x}` : x))} />
            <span className="flex-1" />
            <button type="button" className="btn btn-sm" disabled={busy} onClick={draft}>
              {busy ? <Loader2 size={15} className="spin" /> : <Sparkles size={15} />}{busy ? t("nd.working") : t("nd.go")}
            </button>
          </div>
        </div>

        {/* Editor / preview */}
        <form action={action} className="space-y-3">
          <input type="hidden" name="topic_id" value={topicId} />
          <input type="hidden" name="lang" value={noteLang} />
          <input type="hidden" name="body" value={body} />
          <div className="flex items-center gap-2">
            <button type="button" className="chip text-sm" data-active={!preview} onClick={() => setPreview(false)}><PenLine size={14} />{t("nd.write")}</button>
            <button type="button" className="chip text-sm" data-active={preview} onClick={() => setPreview(true)}><Eye size={14} />{t("nd.preview")}</button>
            <span className="t-small ml-auto text-muted">{t("study.editHelp")}</span>
          </div>
          {preview
            ? <div className="rounded-[var(--radius-control)] border border-border p-4">{body.trim() ? <NoteBody body={body} lang={noteLang} /> : <p className="text-sm text-muted">—</p>}</div>
            : <textarea rows={22} className="input font-mono text-sm leading-6" value={body} onChange={(e) => setBody(e.target.value)} />}
          <label className="flex items-center gap-2 text-sm">
            <input type="checkbox" name="is_published" checked={published} onChange={(e) => setPublished(e.target.checked)} /> {t("study.publish")}
          </label>
          {state?.error && <p className="text-sm text-danger">{state.error}</p>}
          {state?.ok && <p className="text-sm text-ok">{t("study.saved")}</p>}
          <button className="btn" disabled={pending}>{pending ? t("common.saving") : t("common.save")}</button>
        </form>
      </div>
    </details>
  );
}
