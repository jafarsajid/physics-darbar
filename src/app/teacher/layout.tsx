import Shell, { type NavItem } from "@/components/Shell";
import { requireTeacher } from "@/lib/auth";
import { getT } from "@/lib/i18n/server";

export const dynamic = "force-dynamic";

export default async function TeacherLayout({ children }: { children: React.ReactNode }) {
  const me = await requireTeacher();
  const { lang, t } = await getT();
  const nav: NavItem[] = [
    { href: "/teacher", label: t("nav.dashboard") },
    { href: "/teacher/students", label: t("nav.students") },
    { href: "/teacher/syllabus", label: t("nav.syllabus") },
    { href: "/teacher/study", label: t("nav.study") },
    { href: "/teacher/questions", label: t("nav.questions") },
    { href: "/teacher/quizzes", label: t("nav.quizzes") },
    { href: "/teacher/reports", label: t("nav.reports"), soon: true },
    { href: "/teacher/calendar", label: t("nav.calendar"), soon: true },
    { href: "/teacher/announcements", label: t("nav.announcements"), soon: true },
    { href: "/teacher/ai", label: t("nav.ai"), soon: true },
  ];
  return (
    <Shell title={t("role.teacher")} user={me.full_name} nav={nav} lang={lang}
      labels={{ logout: t("common.logout"), theme: t("common.theme"), soon: t("common.soon"), app: t("app.name") }}>
      {children}
    </Shell>
  );
}
