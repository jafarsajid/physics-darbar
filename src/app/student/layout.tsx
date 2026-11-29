import Shell, { type NavItem } from "@/components/Shell";
import { requireStudent } from "@/lib/auth";

export const dynamic = "force-dynamic";

const NAV: NavItem[] = [
  { href: "/student", label: "আমার পাতা" },
  { href: "/student/tasks", label: "কাজ ও এক্সাম", soon: true },
  { href: "/student/roadmap", label: "রোডম্যাপ", soon: true },
  { href: "/student/practice", label: "নিজে প্র্যাকটিস", soon: true },
  { href: "/student/report", label: "আমার রিপোর্ট", soon: true },
  { href: "/student/calendar", label: "ক্যালেন্ডার", soon: true },
];

export default async function StudentLayout({ children }: { children: React.ReactNode }) {
  const me = await requireStudent();
  return <Shell title="শিক্ষার্থী" user={me.full_name} nav={NAV}>{children}</Shell>;
}
