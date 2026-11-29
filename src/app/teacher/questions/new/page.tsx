import Link from "next/link";
import { getSyllabus } from "@/lib/syllabus";
import QuestionForm from "../QuestionForm";

export default async function NewQuestion({ searchParams }: { searchParams: Promise<{ chapter?: string; saved?: string }> }) {
  const sp = await searchParams;
  const subjects = await getSyllabus();
  return (
    <div className="space-y-4">
      <div className="flex items-center justify-between">
        <h1 className="text-2xl font-semibold">নতুন MCQ</h1>
        <Link href="/teacher/questions" className="btn-ghost text-sm">← প্রশ্ন ব্যাংক</Link>
      </div>
      {sp.saved && <p className="text-sm text-ok">আগের প্রশ্নটা সেভ হয়েছে ✓</p>}
      <QuestionForm subjects={subjects} init={{ chapter_id: sp.chapter }} />
    </div>
  );
}
