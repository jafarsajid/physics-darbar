"use client";

import { useActionState, useState } from "react";
import { translator, type Lang } from "@/lib/i18n/dict";
import { saveNote } from "../actions";

export default function NoteEditor({ topicId, notes, lang }: {
  topicId: string; notes: { lang: string; body: string; is_published: boolean }[]; lang: Lang;
}) {
  const t = translator(lang);
  const [state, action, pending] = useActionState(saveNote, undefined);
  const [noteLang, setNoteLang] = useState<Lang>(lang);
  const current = notes.find((n) => n.lang === noteLang);
  return (
    <details className="card mx-auto max-w-3xl p-4">
      <summary className="cursor-pointer font-semibold">✎ {t("study.edit")}</summary>
      <form action={action} className="mt-3 space-y-3" key={noteLang}>
        <input type="hidden" name="topic_id" value={topicId} />
        <input type="hidden" name="lang" value={noteLang} />
        <div className="flex gap-2">
          {(["bn", "en"] as const).map((l) => (
            <button key={l} type="button" onClick={() => setNoteLang(l)}
              className={`rounded-lg border px-3 py-1 text-sm ${noteLang === l ? "border-accent bg-accent text-accent-text" : "border-border"}`}>
              {l === "bn" ? "বাংলা" : "English"}
            </button>
          ))}
        </div>
        <p className="text-xs text-muted">{t("study.editHelp")}</p>
        <textarea name="body" rows={18} className="input font-mono text-sm" defaultValue={current?.body ?? ""} />
        <label className="flex items-center gap-2 text-sm">
          <input type="checkbox" name="is_published" defaultChecked={current?.is_published ?? true} /> {t("study.publish")}
        </label>
        {state?.error && <p className="text-sm text-danger">{state.error}</p>}
        {state?.ok && <p className="text-sm text-ok">{t("study.saved")}</p>}
        <button className="btn" disabled={pending}>{pending ? t("common.saving") : t("common.save")}</button>
      </form>
    </details>
  );
}
