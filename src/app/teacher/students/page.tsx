import { createClient } from "@/lib/supabase/server";
import { CreateStudentsForm, CreateBatchForm, StudentRow } from "./forms";

const TRACK: Record<string, string> = { hsc: "HSC", admission: "ভর্তি", csca: "CSCA" };

export default async function StudentsPage() {
  const supabase = await createClient();
  const [{ data: batches }, { data: students }, { data: members }] = await Promise.all([
    supabase.from("batches").select("id, name, track, medium, is_private, schedule, is_active").order("created_at"),
    supabase.from("profiles").select("id, full_name, username, medium, is_active, must_change_password")
      .eq("role", "student").order("full_name"),
    supabase.from("batch_members").select("batch_id, student_id"),
  ]);

  const batchList = batches ?? [];
  const byStudent = new Map<string, string[]>();
  (members ?? []).forEach((m) => byStudent.set(m.student_id, [...(byStudent.get(m.student_id) ?? []), m.batch_id]));

  return (
    <div className="space-y-8">
      <h1 className="text-2xl font-semibold">শিক্ষার্থী ও ব্যাচ</h1>

      <section className="grid gap-4 lg:grid-cols-2">
        <CreateStudentsForm batches={batchList.map((b) => ({ id: b.id, name: b.name }))} />
        <CreateBatchForm />
      </section>

      <section className="space-y-3">
        <h2 className="text-lg font-semibold">ব্যাচ</h2>
        {batchList.length === 0 && <p className="text-sm text-muted">এখনো কোনো ব্যাচ নেই।</p>}
        <div className="grid gap-3 sm:grid-cols-2 lg:grid-cols-3">
          {batchList.map((b) => (
            <div key={b.id} className="card p-4">
              <div className="font-semibold">{b.name}</div>
              <div className="text-sm text-muted">
                {TRACK[b.track]} · {b.medium === "bn" ? "বাংলা" : "English"}{b.is_private && " · প্রাইভেট"}
              </div>
              {b.schedule && <div className="mt-1 text-sm">{b.schedule}</div>}
              <div className="mt-2 text-sm text-muted">
                {(members ?? []).filter((m) => m.batch_id === b.id).length} জন
              </div>
            </div>
          ))}
        </div>
      </section>

      <section className="space-y-3">
        <h2 className="text-lg font-semibold">শিক্ষার্থী ({students?.length ?? 0})</h2>
        <div className="card divide-y divide-border">
          {(students ?? []).length === 0 && <p className="p-4 text-sm text-muted">এখনো কোনো শিক্ষার্থী নেই।</p>}
          {(students ?? []).map((s) => (
            <StudentRow key={s.id} student={s}
              batches={batchList.map((b) => ({ id: b.id, name: b.name }))}
              memberOf={byStudent.get(s.id) ?? []} />
          ))}
        </div>
      </section>
    </div>
  );
}
