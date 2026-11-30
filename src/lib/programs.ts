import "server-only";
import { cache } from "react";
import { createClient } from "@/lib/supabase/server";
import { loadExamsAndSubjects } from "@/lib/static-data";
import { num, pick, type Lang } from "@/lib/i18n/dict";

export type Category = "academic" | "admission" | "scholarship";
export type Exam = {
  code: string; category: Category; name_bn: string; name_en: string;
  syllabus_exam: string; question_standard: string; position: number;
};
export type Program = {
  id: string; exam_code: string; session_year: number; medium: "bn" | "en"; is_archived: boolean;
};
export type SubjectRow = { id: string; code: string; name_bn: string; name_en: string; exam: string; position: number };

export const CATEGORIES: Category[] = ["academic", "admission", "scholarship"];

/** Exams + subjects come from the shared cache; programs are live (they change and RLS filters them). */
export const getCatalog = cache(async () => {
  const supabase = await createClient();
  const [{ exams, subjects }, { data: programs }] = await Promise.all([
    loadExamsAndSubjects(),
    supabase.from("programs").select("*").order("session_year").order("exam_code"),
  ]);
  return {
    exams: exams as Exam[],
    programs: (programs ?? []) as Program[],
    subjects: subjects as SubjectRow[],
  };
});

/** "HSC-28 · বাংলা" — short year so it reads like batch names people already use. */
export function programLabel(p: Program, exams: Exam[], lang: Lang) {
  const exam = exams.find((e) => e.code === p.exam_code);
  const short = num(String(p.session_year).slice(-2), lang);
  const version = p.medium === "bn" ? (lang === "bn" ? "বাংলা" : "Bangla") : (lang === "bn" ? "ইংরেজি" : "English");
  return `${exam ? pick(exam, "name", lang) : p.exam_code}-${short} · ${version}`;
}

/** Subjects whose chapters belong to this exam's syllabus (admission tests reuse the HSC syllabus). */
export function subjectsForExam(examCode: string, exams: Exam[], subjects: SubjectRow[]) {
  const exam = exams.find((e) => e.code === examCode);
  if (!exam) return [];
  return subjects.filter((s) => s.exam === exam.syllabus_exam);
}

/** Serializable shape for client components. */
export function catalogForClient(cat: Awaited<ReturnType<typeof getCatalog>>, lang: Lang) {
  return {
    exams: cat.exams.map((e) => ({ code: e.code, category: e.category, name: pick(e, "name", lang) })),
    programs: cat.programs.filter((p) => !p.is_archived).map((p) => ({
      id: p.id, exam_code: p.exam_code, label: programLabel(p, cat.exams, lang),
      subjects: subjectsForExam(p.exam_code, cat.exams, cat.subjects).map((s) => ({ id: s.id, name: pick(s, "name", lang) })),
    })),
  };
}
export type ClientCatalog = ReturnType<typeof catalogForClient>;

/** Data for the category → exam → subject → chapter filter (admission exams reuse HSC chapters). */
export async function getFilterData(lang: Lang) {
  const { getSyllabus } = await import("@/lib/syllabus");
  const [cat, syllabus] = await Promise.all([getCatalog(), getSyllabus()]);
  return {
    exams: cat.exams.map((e) => ({
      code: e.code, category: e.category, name: pick(e, "name", lang), question_standard: e.question_standard,
      subjects: syllabus
        .filter((s) => cat.subjects.find((x) => x.id === s.id)?.exam === e.syllabus_exam)
        .map((s) => ({
          id: s.id, name: pick(s, "name", lang),
          chapters: s.chapters.map((c) => ({ id: c.id, number: c.number, name: pick(c, "name", lang) })),
        })),
    })),
    syllabus,
  };
}

/**
 * The program picked in the sidebar switcher (cookie), checked against the
 * programs this user can actually see. null = "all programs".
 */
export async function getActiveProgram() {
  const { cookies, headers } = await import("next/headers");
  const { PROGRAM_COOKIE } = await import("@/lib/program-cookie");
  // The page's own choice (?p= in this tab's URL) first, then the remembered default.
  const id = (await headers()).get("x-pd-program") ?? (await cookies()).get(PROGRAM_COOKIE)?.value;
  const cat = await getCatalog();
  return cat.programs.find((p) => p.id === id && !p.is_archived) ?? null;
}

/** Short name without the version, e.g. "HSC-28". */
export function programShort(p: Program, exams: Exam[], lang: Lang) {
  const exam = exams.find((e) => e.code === p.exam_code);
  return `${exam ? pick(exam, "name", lang) : p.exam_code}-${num(String(p.session_year).slice(-2), lang)}`;
}
