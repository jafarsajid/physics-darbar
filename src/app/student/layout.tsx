import Shell, { type NavItem } from "@/components/Shell";
import { requireStudent } from "@/lib/auth";
import { getT } from "@/lib/i18n/server";

export const dynamic = "force-dynamic";

export default async function StudentLayout({ children }: { children: React.ReactNode }) {
  const me = await requireStudent();
  const { lang, t } = await getT();
  const nav: NavItem[] = [
    { href: "/student", label: t("nav.home") },
    { href: "/student/tasks", label: t("nav.tasks") },
    { href: "/student/study", label: t("nav.learn") },
    { href: "/student/roadmap", label: t("nav.roadmap"), soon: true },
    { href: "/student/practice", label: t("nav.practice"), soon: true },
    { href: "/student/report", label: t("nav.myReport"), soon: true },
    { href: "/student/calendar", label: t("nav.calendar"), soon: true },
  ];
  return (
    <Shell title={t("role.student")} user={me.full_name} nav={nav} lang={lang}
      labels={{ logout: t("common.logout"), theme: t("common.theme"), soon: t("common.soon"), app: t("app.name") }}>
      {children}
    </Shell>
  );
}
