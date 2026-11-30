import { cookies } from "next/headers";
import AppShell, { type NavSection, type TabItem } from "@/components/shell/AppShell";
import { requireStudent } from "@/lib/auth";
import { getT } from "@/lib/i18n/server";
import { shellLabels } from "@/lib/shell-labels";
import { createClient } from "@/lib/supabase/server";
import SWRegister from "@/components/push/SWRegister";

export default async function StudentLayout({ children }: { children: React.ReactNode }) {
  const supabase = await createClient();
  const [me, { lang, t }, { data: visible }, { data: reads }] = await Promise.all([
    requireStudent(), getT(),
    supabase.from("announcements").select("id").order("created_at", { ascending: false }).limit(100),
    supabase.from("announcement_reads").select("announcement_id"),
  ]);
  const readSet = new Set((reads ?? []).map((r) => r.announcement_id));
  const unread = (visible ?? []).filter((a) => !readSet.has(a.id)).length;

  // UX_SPEC §4.1 — the same five places on phone (bottom tabs) and desktop (sidebar).
  const tabs = [
    { href: "/student", label: t("nav.sHome"), icon: "home", exact: true },
    { href: "/student/study", label: t("nav.sRead"), icon: "study" },
    { href: "/student/practice", label: t("nav.sPractice"), icon: "practice", soon: true },
    { href: "/student/tasks", label: t("nav.sTasks"), icon: "tasks" },
    { href: "/student/me", label: t("nav.sMe"), icon: "me" },
  ] as const;
  const sections: NavSection[] = [{ items: [...tabs] }];

  return (
    <AppShell navCollapsed={(await cookies()).get("pd-nav")?.value === "1"} variant="student" lang={lang} user={{ name: me.full_name, username: me.username }}
      sections={sections} tabs={[...tabs] as TabItem[]} labels={shellLabels(t)} bellCount={unread}>
      <SWRegister />
      {children}
    </AppShell>
  );
}
