import Link from "next/link";
import { createClient } from "@/lib/supabase/server";

export default async function TeacherDashboard() {
  const supabase = await createClient();
  const [students, batches, questions, topics] = await Promise.all([
    supabase.from("profiles").select("id", { count: "exact", head: true }).eq("role", "student").eq("is_active", true),
    supabase.from("batches").select("id", { count: "exact", head: true }).eq("is_active", true),
    supabase.from("questions").select("id", { count: "exact", head: true }),
    supabase.from("topics").select("id", { count: "exact", head: true }),
  ]);

  const stats = [
    { label: "সক্রিয় শিক্ষার্থী", value: students.count ?? 0, href: "/teacher/students" },
    { label: "ব্যাচ", value: batches.count ?? 0, href: "/teacher/students" },
    { label: "প্রশ্ন ব্যাংকে প্রশ্ন", value: questions.count ?? 0, href: "/teacher/questions" },
    { label: "সিলেবাসের টপিক", value: topics.count ?? 0, href: "/teacher/syllabus" },
  ];

  return (
    <div className="space-y-6">
      <h1 className="text-2xl font-semibold">ড্যাশবোর্ড</h1>
      <div className="grid grid-cols-2 gap-3 lg:grid-cols-4">
        {stats.map((s) => (
          <Link key={s.label} href={s.href} className="card p-4 hover:border-accent">
            <div className="text-3xl font-bold">{s.value}</div>
            <div className="text-sm text-muted">{s.label}</div>
          </Link>
        ))}
      </div>
      <div className="card p-4 text-sm text-muted">
        দুর্বলতার সতর্কবার্তা, আসন্ন এক্সাম আর আজকের ক্লাস এখানে দেখাবে — কুইজ চালু হলে।
      </div>
    </div>
  );
}
