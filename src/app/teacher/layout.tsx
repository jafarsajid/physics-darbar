import Shell, { type NavItem } from "@/components/Shell";
import { requireTeacher } from "@/lib/auth";

export const dynamic = "force-dynamic";

const NAV: NavItem[] = [
  { href: "/teacher", label: "ড্যাশবোর্ড" },
  { href: "/teacher/students", label: "শিক্ষার্থী ও ব্যাচ" },
  { href: "/teacher/syllabus", label: "সিলেবাস ম্যাপ" },
  { href: "/teacher/questions", label: "প্রশ্ন ব্যাংক", soon: true },
  { href: "/teacher/quizzes", label: "কুইজ ও এক্সাম", soon: true },
  { href: "/teacher/reports", label: "দুর্বলতার রিপোর্ট", soon: true },
  { href: "/teacher/calendar", label: "ক্যালেন্ডার", soon: true },
  { href: "/teacher/announcements", label: "এনাউন্সমেন্ট", soon: true },
  { href: "/teacher/ai", label: "AI সেটিংস", soon: true },
];

export default async function TeacherLayout({ children }: { children: React.ReactNode }) {
  const me = await requireTeacher();
  return <Shell title="শিক্ষক" user={me.full_name} nav={NAV}>{children}</Shell>;
}
