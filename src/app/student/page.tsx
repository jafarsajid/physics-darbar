import { requireStudent } from "@/lib/auth";
import { createClient } from "@/lib/supabase/server";
import { getT } from "@/lib/i18n/server";
import { getVapid } from "@/lib/push";
import PushPrompt from "@/components/push/PushPrompt";

export default async function StudentHome() {
  const me = await requireStudent();
  const { lang, t } = await getT();
  const supabase = await createClient();
  const [{ data: batches }, { data: announcements }, vapid] = await Promise.all([
    supabase.from("batches").select("id, name, schedule"),
    supabase.from("announcements").select("id, title, body, created_at").order("created_at", { ascending: false }).limit(5),
    getVapid(),
  ]);

  return (
    <div className="space-y-6">
      <h1 className="text-2xl font-semibold">{t("s.welcome")}, {me.full_name}</h1>
      <PushPrompt lang={lang} vapidKey={vapid.publicKey} compact />

      <section className="grid gap-3 sm:grid-cols-2">
        {(batches ?? []).map((b) => (
          <div key={b.id} className="card p-4">
            <div className="font-semibold">{b.name}</div>
            {b.schedule && <div className="text-sm text-muted">{b.schedule}</div>}
          </div>
        ))}
      </section>

      <section className="space-y-2">
        <h2 className="text-lg font-semibold">{t("s.announcements")}</h2>
        {(announcements ?? []).length === 0 && <p className="text-sm text-muted">{t("s.nothingNew")}</p>}
        {(announcements ?? []).map((a) => (
          <div key={a.id} className="card p-4">
            <div className="font-medium">{a.title}</div>
            {a.body && <p className="mt-1 text-sm text-muted">{a.body}</p>}
          </div>
        ))}
      </section>
    </div>
  );
}
