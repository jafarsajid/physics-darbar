"use client";

import { useRef, useState, useTransition } from "react";
import { ImagePlus, Loader2, Plus, Trash2, X } from "lucide-react";
import MathText from "@/components/MathText";
import ChipSelect from "@/components/ui/ChipSelect";
import { useToast } from "@/components/ui/Toast";
import { num, translator, type Key, type Lang } from "@/lib/i18n/dict";
import { partLabel } from "@/lib/fmt";
import { shrinkImage } from "@/lib/client/shrink";
import { saveCq } from "../cq-actions";

export type CqDraft = {
  stemId: string | null; chapter_id: string; stem: string; imageUrl: string | null; standard: string;
  source?: string; ai?: string;
  parts: { id: string | null; body: string; marks: string; answer: string }[];
};
type Chapter = { id: string; label: string };

const STD_KEY: Record<string, Key> = { board: "std.board", admission: "std.admission", csca: "std.csca" };
const blankPart = () => ({ id: null, body: "", marks: "", answer: "" });

/** One stem (text and/or picture) and as many parts as wanted: ক, খ, গ … with marks and the model answer. */
export default function CqForm({ lang, quizId, chapters, qLang, standard, initial, onDone }: {
  lang: Lang; quizId: string; chapters: Chapter[]; qLang: "bn" | "en"; standard: string;
  initial?: CqDraft | null; onDone?: () => void;
}) {
  const t = translator(lang);
  const toast = useToast();
  const [pending, start] = useTransition();
  const [chapter, setChapter] = useState(initial?.chapter_id ?? chapters[0]?.id ?? "");
  const [stem, setStem] = useState(initial?.stem ?? "");
  const [std, setStd] = useState(initial?.standard ?? standard);
  const [img, setImg] = useState<{ data: string; type: string; preview: string } | null>(null);
  const [oldImg, setOldImg] = useState<string | null>(initial?.imageUrl ?? null);
  const [parts, setParts] = useState(initial?.parts?.length ? initial.parts : [blankPart()]);
  const [tried, setTried] = useState(false);
  const lastBody = useRef<HTMLTextAreaElement | null>(null);

  const total = parts.reduce((n, p) => n + (Number(p.marks) || 0), 0);
  const partsOk = parts.every((p) => p.body.trim() && p.marks.trim() !== "" && Number(p.marks) >= 0);
  const ok = chapter && (stem.trim() || img || oldImg) && partsOk;

  async function takeImage(files: FileList | File[] | null) {
    const f = Array.from(files ?? []).find((x) => x.type.startsWith("image/"));
    if (!f) return;
    const r = await shrinkImage(f, 1600, 0.85);
    setImg(r);
  }

  const setPart = (i: number, patch: Partial<(typeof parts)[number]>) => setParts(parts.map((p, j) => (j === i ? { ...p, ...patch } : p)));
  const addPart = () => {
    setParts([...parts, blankPart()]);
    setTimeout(() => lastBody.current?.focus(), 30);
  };

  function save() {
    setTried(true);
    if (!ok) { toast(t("cq.need"), { tone: "warn" }); return; }
    start(async () => {
      const r = await saveCq(quizId, {
        stemId: initial?.stemId ?? null, chapter_id: chapter, lang: qLang, standard: std as "board",
        stem, image: img ? { data: img.data, type: img.type } : null, removeImage: !img && !oldImg,
        parts: parts.map((p, i) => ({ id: p.id, label: partLabel(i, qLang), body: p.body, marks: Number(p.marks), answer: p.answer })),
        source: initial?.source ?? "", ai: initial?.ai,
      });
      if ("error" in r) { toast(r.error === "stem" ? t("cq.need") : r.error, { tone: "danger" }); return; }
      toast(initial?.stemId ? t("cq.updated") : t("cq.saved"));
      if (!initial?.stemId && !initial?.ai) { setStem(""); setImg(null); setOldImg(null); setParts([blankPart()]); setTried(false); }
      onDone?.();
    });
  }

  const shownImg = img?.preview ?? oldImg;

  return (
    <form className="space-y-4 p-4" onSubmit={(e) => { e.preventDefault(); save(); }}
      onKeyDown={(e) => { if ((e.ctrlKey || e.metaKey) && e.key === "Enter") { e.preventDefault(); save(); } }}>
      {chapters.length > 1 && (
        <select aria-label={t("qb.wChapter")} className="input" value={chapter} onChange={(e) => setChapter(e.target.value)}>
          {chapters.map((c) => <option key={c.id} value={c.id}>{c.label}</option>)}
        </select>
      )}

      {/* Stem */}
      <div>
        <label className="label" htmlFor="cq-stem">{t("cq.stem")}</label>
        <div className={`rounded-[var(--radius-control)] border bg-surface-2 ${tried && !stem.trim() && !shownImg ? "border-danger" : "border-border"}`}
          onDragOver={(e) => e.preventDefault()} onDrop={(e) => { e.preventDefault(); takeImage(e.dataTransfer.files); }}>
          <textarea id="cq-stem" rows={4} className="block w-full resize-y bg-transparent px-3 py-2.5 outline-none" value={stem}
            placeholder={t("cq.stemPh")} onChange={(e) => setStem(e.target.value)}
            onPaste={(e) => { const f = Array.from(e.clipboardData.files); if (f.length) { e.preventDefault(); takeImage(f); } }} />
          <div className="flex items-center gap-2 px-3 pb-2">
            {shownImg ? (
              <div className="relative">
                {/* eslint-disable-next-line @next/next/no-img-element */}
                <img src={shownImg} alt="" className="max-h-40 rounded-lg border border-border" />
                <button type="button" aria-label={t("common.remove")} onClick={() => { setImg(null); setOldImg(null); }}
                  className="absolute -right-2 -top-2 flex h-6 w-6 items-center justify-center rounded-full bg-text text-bg"><X size={13} /></button>
              </div>
            ) : (
              <label className="btn-quiet btn-sm cursor-pointer" title={t("cq.imageHint")}>
                <ImagePlus size={16} />{t("cq.image")}
                <input type="file" hidden accept="image/*" onChange={(e) => { takeImage(e.target.files); e.target.value = ""; }} />
              </label>
            )}
          </div>
        </div>
        {stem.includes("$") && <MathText text={stem} className="mt-2 rounded-[var(--radius-control)] bg-surface-2 p-2 text-sm" />}
      </div>

      {/* Parts */}
      <ol className="space-y-3">
        {parts.map((p, i) => (
          <li key={i} className="rounded-[var(--radius-control)] border border-border p-3">
            <div className="flex items-start gap-2">
              <span className="mt-2 flex h-7 w-7 flex-none items-center justify-center rounded-full bg-accent-soft text-sm font-semibold text-accent">{partLabel(i, qLang)}</span>
              <textarea ref={i === parts.length - 1 ? lastBody : undefined} rows={2} aria-label={`${partLabel(i, qLang)} ${t("cq.question")}`}
                className={`input flex-1 ${tried && !p.body.trim() ? "!border-danger" : ""}`} placeholder={t("cq.question")}
                value={p.body} onChange={(e) => setPart(i, { body: e.target.value })} />
              <input type="number" min={0} step="any" inputMode="decimal" aria-label={t("cq.marks")} placeholder={t("cq.marksShort")}
                className={`input num w-16 text-center ${tried && p.marks.trim() === "" ? "!border-danger" : ""}`}
                value={p.marks} onChange={(e) => setPart(i, { marks: e.target.value })} />
              {parts.length > 1 && (
                <button type="button" className="icon-btn hover:!text-danger" aria-label={t("common.remove")} title={t("common.remove")}
                  onClick={() => setParts(parts.filter((_, j) => j !== i))}><Trash2 size={16} /></button>
              )}
            </div>
            <textarea rows={2} className="input mt-2 text-sm" placeholder={t("cq.answerPh")} aria-label={t("cq.answer")}
              value={p.answer} onChange={(e) => setPart(i, { answer: e.target.value })} />
            {p.body.includes("$") && <MathText text={p.body} className="mt-2 text-sm text-muted" />}
          </li>
        ))}
      </ol>

      <div className="flex items-center gap-3">
        <button type="button" className="btn-ghost btn-sm" onClick={addPart}><Plus size={16} />{t("cq.addPart")}</button>
        <span className="flex-1" />
        <span className="t-small text-muted">{t("cq.total")} <b className="num text-text">{num(total, lang)}</b></span>
      </div>

      <ChipSelect value={std} onChange={(v) => setStd(v as string)}
        options={(["board", "admission", "csca"] as const).map((s) => ({ value: s, label: t(STD_KEY[s]) }))} />

      <button type="submit" className="btn w-full" disabled={pending}>
        {pending ? <Loader2 size={17} className="spin" /> : <Plus size={17} />}{initial?.stemId ? t("cq.update") : t("cq.save")}
      </button>
      <p className="t-small text-center text-muted">Ctrl + Enter</p>
    </form>
  );
}
