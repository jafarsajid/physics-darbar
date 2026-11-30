import {
  Home, Users, BookOpenCheck, CircleHelp, ClipboardList, BarChart3, CalendarDays, Megaphone,
  Sparkles, BookOpen, Settings, PenLine, ListTodo, UserRound, MoreHorizontal, Plus, ClipboardCheck,
  type LucideIcon,
} from "lucide-react";

/** Icons are named by string so server layouts can pass nav items to client components. */
export const ICONS = {
  today: Home, home: Home, students: Users, syllabus: BookOpenCheck, questions: CircleHelp,
  quizzes: ClipboardList, reports: BarChart3, calendar: CalendarDays, announcements: Megaphone,
  ai: Sparkles, study: BookOpen, settings: Settings, practice: PenLine, tasks: ListTodo,
  me: UserRound, more: MoreHorizontal, plus: Plus, grade: ClipboardCheck,
} satisfies Record<string, LucideIcon>;

export type IconName = keyof typeof ICONS;
