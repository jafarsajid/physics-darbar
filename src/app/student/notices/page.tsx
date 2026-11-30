import { Bell, Pin } from "lucide-react";
import { requireStudent } from "@/lib/auth";
import { createClient } from "@/lib/supabase/server";
import { getT } from "@/lib/i18n/server";
import { fmtDate } from "@/lib/i18n/dict";
import { getVapid } from "@/lib/push";
import { EmptyState, PageHeader } from "@/components/ui/basics";
import PushPrompt from "@/components/push/PushPrompt";

export default async function NoticesPage() {
  const me = await requireStudent();
  const supabase = await createClient();
  const [{ lang, t }, { data: list }, { data: reads }, vapid] = await Promise.all([
    getT(),
    supabase.from("announcements").select("id, title, body, pinned, created_at")
      .order("pinned", { ascending: false }).order("created_at", { ascending: false }).limit(100),
    supabase.from("announcement_reads").select("announcement_id").eq("student_id", me.id),
    getVapid(),
  ]);
  const read = new Set((reads ?? []).map((r) => r.announcement_id));
  const unread = (list ?? []).filter((a) => !read.has(a.id));
  // Opening this page marks everything as read (the 🔔 badge clears)
  if (unread.length) {
    await supabase.from("announcement_reads").upsert(unread.map((a) => ({ announcement_id: a.id, student_id: me.id })),
      { onConflict: "announcement_id,student_id", ignoreDuplicates: true });
  }

  return (
    <div className="mx-auto max-w-2xl space-y-4">
      <PageHeader title={t("nt.title")} />
      <PushPrompt lang={lang} vapidKey={vapid.publicKey} />
      {(list ?? []).length === 0 ? (
        <EmptyState icon={<Bell size={26} />} title={t("nt.none")} />
      ) : (
        <ul className="space-y-3">
          {(list ?? []).map((a) => (
            <li key={a.id} className={`card p-4 ${a.pinned ? "border-accent/60" : ""}`}>
              <div className="flex items-start gap-2">
                {a.pinned && <Pin size={15} className="mt-1 flex-none text-accent" />}
                <p className="flex-1 font-semibold">{a.title}</p>
                {!read.has(a.id) && <span className="rounded-full bg-accent px-2 text-xs leading-5 text-accent-text">{t("nt.new")}</span>}
              </div>
              {a.body && <p className="mt-1 whitespace-pre-line text-sm text-muted">{a.body}</p>}
              <p className="t-small mt-2 text-muted">{fmtDate(a.created_at, lang)}</p>
            </li>
          ))}
        </ul>
      )}
    </div>
  );
}
