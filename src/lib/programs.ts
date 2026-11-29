import "server-only";
import { createClient } from "@/lib/supabase/server";
import { pick, type Lang } from "@/lib/i18n/dict";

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

export async function getCatalog() {
  const supabase = await createClient();
  const [{ data: exams }, { data: programs }, { data: subjects }] = await Promise.all([
    supabase.from("exams").select("*").eq("is_active", true).order("position"),
    supabase.from("programs").select("*").order("session_year").order("exam_code"),
    supabase.from("subjects").select("id, code, name_bn, name_en, exam, position").eq("is_active", true).order("position"),
  ]);
  return {
    exams: (exams ?? []) as Exam[],
    programs: (programs ?? []) as Program[],
    subjects: (subjects ?? []) as SubjectRow[],
  };
}

/** "HSC-28 · বাংলা" — short year so it reads like batch names people already use. */
export function programLabel(p: Program, exams: Exam[], lang: Lang) {
  const exam = exams.find((e) => e.code === p.exam_code);
  const short = String(p.session_year).slice(-2);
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
