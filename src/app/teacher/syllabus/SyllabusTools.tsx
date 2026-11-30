"use client";

import { useState, useTransition } from "react";
import { useRouter } from "next/navigation";
import { BookPlus, GraduationCap, ListTree, Loader2, Pencil, Plus } from "lucide-react";
import SlideOver from "@/components/ui/SlideOver";
import ChipSelect from "@/components/ui/ChipSelect";
import Menu, { MenuItem } from "@/components/ui/Menu";
import { useToast } from "@/components/ui/Toast";
import { translator, type Key, type Lang } from "@/lib/i18n/dict";
import { withP } from "@/lib/program-cookie";
import { createExam, createSubject, saveChapters, saveTopics } from "./actions";

type Named = { name_bn: string; name_en: string };
const toText = (list: Named[]) => list.map((x) => (x.name_en && x.name_en !== x.name_bn ? `${x.name_bn} | ${x.name_en}` : x.name_bn)).join("\n");
const DISCIPLINES = ["physics", "chemistry", "math", "biology", "ict", "other"] as const;

/** "+" menu on the syllabus page: new class/exam, new subject. */
export function AddMenu({ lang, exams, examCode }: { lang: Lang; exams: { code: string; name: string }[]; examCode?: string }) {
  const t = translator(lang);
  const router = useRouter();
  const toast = useToast();
  const [pending, start] = useTransition();
  const [panel, setPanel] = useState<null | "exam" | "subject">(null);
  const [bn, setBn] = useState(""); const [en, setEn] = useState("");
  const [cat, setCat] = useState("academic");
  const [exam, setExam] = useState(examCode ?? "");
  const [disc, setDisc] = useState("physics");
  const reset = () => { setBn(""); setEn(""); setPanel(null); };

  function save() {
    start(async () => {
      if (panel === "exam") {
        const r = await createExam({ name_bn: bn, name_en: en, category: cat });
        if ("error" in r) { toast(t("syl.failed"), { tone: "danger" }); return; }
        toast(t("syl.saved")); reset();
        router.push(withP(`/teacher/syllabus?cat=${cat}&exam=${r.code}`));
      } else {
        const r = await createSubject({ exam_code: exam, name_bn: bn, name_en: en, discipline: disc });
        if ("error" in r) { toast(t("syl.failed"), { tone: "danger" }); return; }
        toast(t("syl.saved")); reset();
        router.push(withP(`/teacher/syllabus?exam=${exam}&subject=${r.id}`));
      }
    });
  }

  return (
    <>
      <Menu label={t("syl.add")} panelClassName="w-56" trigger={<span className="btn"><Plus size={18} />{t("syl.add")}</span>}>
        {(close) => (
          <>
            <MenuItem icon={<GraduationCap size={16} />} onClick={() => { close(); setPanel("exam"); }}>{t("syl.newExam")}</MenuItem>
            <MenuItem icon={<BookPlus size={16} />} onClick={() => { close(); setExam(examCode ?? exams[0]?.code ?? ""); setPanel("subject"); }}>{t("syl.newSubject")}</MenuItem>
          </>
        )}
      </Menu>
      <SlideOver open={!!panel} onClose={reset} title={panel === "exam" ? t("syl.newExam") : t("syl.newSubject")} closeLabel={t("shell.close")}
        footer={<><button type="button" className="btn-quiet" onClick={reset}>{t("common.cancel")}</button>
          <button type="button" className="btn" disabled={pending || !bn.trim() || (panel === "subject" && !exam)} onClick={save}>
            {pending ? <Loader2 size={16} className="spin" /> : <Plus size={16} />}{t("common.save")}</button></>}>
        <div className="space-y-4">
          {panel === "exam" && (
            <ChipSelect value={cat} onChange={(v) => setCat(v as string)}
              options={(["academic", "admission", "scholarship"] as const).map((c) => ({ value: c, label: t(`cat.${c}` as Key) }))} />
          )}
          {panel === "subject" && (
            <ChipSelect value={exam || null} onChange={(v) => setExam(v as string)} options={exams.map((e) => ({ value: e.code, label: e.name }))} />
          )}
          <div>
            <label className="label" htmlFor="syl-bn">{t("syl.nameBn")}</label>
            <input id="syl-bn" className="input" value={bn} placeholder={panel === "exam" ? t("syl.examPh") : t("syl.subjectPh")} onChange={(e) => setBn(e.target.value)} />
          </div>
          <div>
            <label className="label" htmlFor="syl-en">{t("syl.nameEn")}</label>
            <input id="syl-en" className="input" value={en} onChange={(e) => setEn(e.target.value)} />
          </div>
          {panel === "subject" && (
            <ChipSelect value={disc} onChange={(v) => setDisc(v as string)} options={DISCIPLINES.map((d) => ({ value: d, label: t(`disc.${d}` as Key) }))} />
          )}
        </div>
      </SlideOver>
    </>
  );
}

/** Edit a list (chapters of a subject, or topics of a chapter) as plain lines. */
export function ListEditor({ lang, kind, id, items, title }: { lang: Lang; kind: "chapters" | "topics"; id: string; items: Named[]; title: string }) {
  const t = translator(lang);
  const router = useRouter();
  const toast = useToast();
  const [open, setOpen] = useState(false);
  const [text, setText] = useState(toText(items));
  const [pending, start] = useTransition();
  const count = text.split("\n").filter((l) => l.trim()).length;
  function save() {
    start(async () => {
      const r = kind === "chapters" ? await saveChapters(id, text) : await saveTopics(id, text);
      if ("error" in r) { toast(t("syl.failed"), { tone: "danger" }); return; }
      toast(r.kept ? `${t("syl.saved")} · ${r.kept} ${t("syl.kept")}` : t("syl.saved"));
      setOpen(false);
      router.refresh();
    });
  }
  return (
    <>
      <button type="button" className={kind === "chapters" ? "btn-ghost btn-sm" : "icon-btn !h-8 !w-8"} title={t(kind === "chapters" ? "syl.editChapters" : "syl.editTopics")}
        aria-label={t(kind === "chapters" ? "syl.editChapters" : "syl.editTopics")}
        onClick={(e) => { e.preventDefault(); setText(toText(items)); setOpen(true); }}>
        {kind === "chapters" ? <><ListTree size={15} />{t("syl.editChapters")}</> : <Pencil size={14} />}
      </button>
      <SlideOver open={open} onClose={() => setOpen(false)} title={title} description={t("syl.linesHint")} size="lg" closeLabel={t("shell.close")}
        footer={<><span className="t-small mr-auto text-muted">{count}</span>
          <button type="button" className="btn-quiet" onClick={() => setOpen(false)}>{t("common.cancel")}</button>
          <button type="button" className="btn" disabled={pending} onClick={save}>{pending ? <Loader2 size={16} className="spin" /> : null}{t("common.save")}</button></>}>
        <textarea className="input min-h-[60dvh] font-mono text-sm leading-7" value={text} onChange={(e) => setText(e.target.value)}
          placeholder={kind === "chapters" ? "ভৌত রাশি ও পরিমাপ | Physical quantities\nগতি | Motion" : "বেগ ও দ্রুতি | Velocity and speed"} />
      </SlideOver>
    </>
  );
}
