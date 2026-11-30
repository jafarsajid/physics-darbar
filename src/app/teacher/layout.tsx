import { cookies } from "next/headers";
import AppShell, { type NavSection, type TabItem } from "@/components/shell/AppShell";
import ProgramSwitcher, { type SwitcherProgram } from "@/components/shell/ProgramSwitcher";
import type { PaletteItem } from "@/components/shell/CommandPalette";
import { requireTeacher } from "@/lib/auth";
import { getT } from "@/lib/i18n/server";
import { pick } from "@/lib/i18n/dict";
import { createClient } from "@/lib/supabase/server";
import { getActiveProgram, getCatalog, programLabel, programShort, subjectsForExam } from "@/lib/programs";
import { shellLabels } from "@/lib/shell-labels";
import SWRegister from "@/components/push/SWRegister";
import ProgramParamKeeper from "@/components/shell/ProgramParamKeeper";

export default async function TeacherLayout({ children }: { children: React.ReactNode }) {
  // All in parallel: one auth check (cached), catalog (exams/subjects cached on the server), counts.
  const supabase = await createClient();
  const [me, { lang, t }, catalog, active, { data: enr }, { count: toGrade }] = await Promise.all([
    requireTeacher(),
    getT(),
    getCatalog(),
    getActiveProgram(),
    supabase.from("enrollments").select("program_id, student_id"),
    supabase.from("attempts").select("id", { count: "exact", head: true })
      .eq("needs_grading", true).is("graded_at", null).not("submitted_at", "is", null),
  ]);

  const counts = new Map<string, Set<string>>();
  (enr ?? []).forEach((e) => {
    if (!counts.has(e.program_id)) counts.set(e.program_id, new Set());
    counts.get(e.program_id)!.add(e.student_id);
  });

  const programs: SwitcherProgram[] = catalog.programs.filter((p) => !p.is_archived).map((p) => ({
    id: p.id,
    label: programLabel(p, catalog.exams, lang),
    short: programShort(p, catalog.exams, lang),
    category: catalog.exams.find((e) => e.code === p.exam_code)?.category ?? "academic",
    count: counts.get(p.id)?.size ?? 0,
  }));
  const wizardExams = catalog.exams.map((e) => ({
    code: e.code, category: e.category, name: pick(e, "name", lang),
    subjects: subjectsForExam(e.code, catalog.exams, catalog.subjects).map((s) => pick(s, "name", lang)),
  }));
  const existing = catalog.programs.map((p) => ({ id: p.id, exam_code: p.exam_code, session_year: p.session_year, medium: p.medium }));
  const switcherProps = { programs, activeId: active?.id ?? null, lang, exams: wizardExams, existing };

  const sections: NavSection[] = [
    {
      items: [
        { href: "/teacher", label: t("nav.today"), icon: "today", exact: true },
        { href: "/teacher/students", label: t("nav.students"), icon: "students" },
        { href: "/teacher/syllabus", label: t("nav.syllabusProgress"), icon: "syllabus" },
        { href: "/teacher/questions", label: t("nav.questions"), icon: "questions" },
        { href: "/teacher/quizzes", label: t("nav.qeps"), icon: "quizzes" },
        { href: "/teacher/grade", label: t("gr.title"), icon: "grade", count: toGrade ?? 0 },
        { href: "/teacher/reports", label: t("nav.report"), icon: "reports" },
        { href: "/teacher/calendar", label: t("nav.calendar"), icon: "calendar", soon: true },
        { href: "/teacher/announcements", label: t("nav.announcements"), icon: "announcements" },
      ],
    },
    {
      title: t("nav.content"),
      items: [
        { href: "/teacher/ai", label: t("nav.aiStudio"), icon: "ai", soon: true },
        { href: "/teacher/study", label: t("nav.study"), icon: "study" },
        { href: "/teacher/settings", label: t("nav.settings"), icon: "settings", soon: true },
      ],
    },
  ];
  const tabs: TabItem[] = [
    { href: "/teacher", label: t("nav.today"), icon: "today", exact: true },
    { href: "/teacher/students", label: t("nav.studentsShort"), icon: "students" },
    { href: "/teacher/quizzes", label: t("nav.quizShort"), icon: "quizzes" },
    { href: "/teacher/reports", label: t("nav.report"), icon: "reports" },
    { more: true, label: t("nav.more") },
  ];
  const pages = t("shell.goPages");
  const actions = t("shell.goActions");
  const palette: PaletteItem[] = [
    ...sections.flatMap((s) => s.items.map((it) => ({ href: it.href, label: it.label, icon: it.icon, group: pages }))),
    { href: "/teacher/questions/new", label: `+ ${t("nav.questions")}`, icon: "plus", group: actions, keywords: "new question mcq প্রশ্ন" },
    { href: "/teacher/quizzes", label: `+ ${t("today.addQuiz")}`, icon: "plus", group: actions, keywords: "new quiz exam কুইজ এক্সাম" },
    { href: "/teacher/students", label: `+ ${t("today.addStudent")}`, icon: "plus", group: actions, keywords: "add student শিক্ষার্থী" },
    { href: "/teacher/announcements", label: `+ ${t("today.addAnnouncement")}`, icon: "plus", group: actions, keywords: "notice announcement নোটিশ" },
    { href: "/change-password", label: t("shell.changePassword"), icon: "settings", group: actions, keywords: "password" },
  ];

  return (
    <AppShell navCollapsed={(await cookies()).get("pd-nav")?.value === "1"} variant="mentor" lang={lang} user={{ name: me.full_name, username: me.username }}
      sections={sections} tabs={tabs} palette={palette} labels={shellLabels(t)}
      switcher={<ProgramSwitcher {...switcherProps} />}
      mobileSwitcher={<ProgramSwitcher {...switcherProps} compact />}>
      <SWRegister />
      <ProgramParamKeeper />
      {children}
    </AppShell>
  );
}
