"use client";

import { useRouter } from "next/navigation";
import { useTransition } from "react";
import { deleteQuestion } from "./actions";

export function DeleteButton({ id }: { id: string }) {
  const [pending, start] = useTransition();
  return (
    <button className="btn-ghost text-xs text-danger" disabled={pending}
      onClick={() => { if (confirm("প্রশ্নটা মুছে ফেলবেন?")) start(() => deleteQuestion(id)); }}>
      মুছুন
    </button>
  );
}

type S = { id: string; name_bn: string; chapters: { id: string; number: number; name_bn: string }[] };

export function ChapterFilter({ subjects, value }: { subjects: S[]; value: string }) {
  const router = useRouter();
  return (
    <select className="input max-w-md" value={value}
      onChange={(e) => router.push(`/teacher/questions${e.target.value ? `?chapter=${e.target.value}` : ""}`)}>
      <option value="">সব অধ্যায়</option>
      {subjects.map((s) => (
        <optgroup key={s.id} label={s.name_bn}>
          {s.chapters.map((c) => <option key={c.id} value={c.id}>{c.number}. {c.name_bn}</option>)}
        </optgroup>
      ))}
    </select>
  );
}
