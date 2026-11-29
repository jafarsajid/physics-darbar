import { createClient } from "@/lib/supabase/server";
import { getT } from "@/lib/i18n/server";
import type { Key } from "@/lib/i18n/dict";
import { CreateStudentsForm, CreateBatchForm, StudentRow } from "./forms";

export default async function StudentsPage() {
  const supabase = await createClient();
  const { lang, t } = await getT();
  const [{ data: batches }, { data: students }, { data: members }] = await Promise.all([
    supabase.from("batches").select("id, name, track, medium, is_private, schedule, is_active").order("created_at"),
    supabase.from("profiles").select("id, full_name, username, medium, is_active, must_change_password")
      .eq("role", "student").order("full_name"),
    supabase.from("batch_members").select("batch_id, student_id"),
  ]);

  const batchList = batches ?? [];
  const lite = batchList.map((b) => ({ id: b.id, name: b.name }));
  const byStudent = new Map<string, string[]>();
  (members ?? []).forEach((m) => byStudent.set(m.student_id, [...(byStudent.get(m.student_id) ?? []), m.batch_id]));

  return (
    <div className="space-y-8">
      <h1 className="text-2xl font-semibold">{t("st.title")}</h1>

      <section className="grid gap-4 lg:grid-cols-2">
        <CreateStudentsForm batches={lite} lang={lang} />
        <CreateBatchForm lang={lang} />
      </section>

      <section className="space-y-3">
        <h2 className="text-lg font-semibold">{t("st.batches")}</h2>
        {batchList.length === 0 && <p className="text-sm text-muted">{t("st.noBatch")}</p>}
        <div className="grid gap-3 sm:grid-cols-2 lg:grid-cols-3">
          {batchList.map((b) => (
            <div key={b.id} className="card p-4">
              <div className="font-semibold">{b.name}</div>
              <div className="text-sm text-muted">
                {t(`track.${b.track}` as Key)} · {b.medium === "bn" ? t("common.bangla") : t("common.english")}
                {b.is_private && ` · ${t("st.privateTag")}`}
              </div>
              {b.schedule && <div className="mt-1 text-sm">{b.schedule}</div>}
              <div className="mt-2 text-sm text-muted">
                {(members ?? []).filter((m) => m.batch_id === b.id).length} {t("common.people")}
              </div>
            </div>
          ))}
        </div>
      </section>

      <section className="space-y-3">
        <h2 className="text-lg font-semibold">{t("st.students")} ({students?.length ?? 0})</h2>
        <div className="card divide-y divide-border">
          {(students ?? []).length === 0 && <p className="p-4 text-sm text-muted">{t("st.noStudent")}</p>}
          {(students ?? []).map((s) => (
            <StudentRow key={s.id} student={s} batches={lite} memberOf={byStudent.get(s.id) ?? []} lang={lang} />
          ))}
        </div>
      </section>
    </div>
  );
}
