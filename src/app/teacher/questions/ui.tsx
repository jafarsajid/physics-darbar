"use client";

import { withP } from "@/lib/program-cookie";
import { useRouter } from "next/navigation";
import { useTransition } from "react";
import { translator, type Lang } from "@/lib/i18n/dict";
import { approveQuestions, deleteQuestion } from "./actions";

export function DeleteButton({ id, lang }: { id: string; lang: Lang }) {
  const t = translator(lang);
  const [pending, start] = useTransition();
  return (
    <button className="btn-ghost text-xs text-danger" disabled={pending}
      onClick={() => { if (confirm(t("q.confirmDelete"))) start(() => deleteQuestion(id)); }}>
      {t("common.delete")}
    </button>
  );
}

export function ApproveButton({ ids, label }: { ids: string[]; label: string }) {
  const [pending, start] = useTransition();
  return (
    <button className="btn-ghost text-xs text-ok" disabled={pending} onClick={() => start(() => approveQuestions(ids))}>
      ✓ {label}
    </button>
  );
}

type S = { id: string; name: string; chapters: { id: string; number: number; name: string }[] };

export function ChapterFilter({ subjects, value, allLabel }: { subjects: S[]; value: string; allLabel: string }) {
  const router = useRouter();
  return (
    <select className="input max-w-md" value={value}
      onChange={(e) => router.push(withP(`/teacher/questions${e.target.value ? `?chapter=${e.target.value}` : ""}`))}>
      <option value="">{allLabel}</option>
      {subjects.map((s) => (
        <optgroup key={s.id} label={s.name}>
          {s.chapters.map((c) => <option key={c.id} value={c.id}>{c.number}. {c.name}</option>)}
        </optgroup>
      ))}
    </select>
  );
}
