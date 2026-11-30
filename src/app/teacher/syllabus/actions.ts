"use server";

import { revalidatePath, revalidateTag } from "next/cache";
import { randomUUID } from "crypto";
import { z } from "zod";
import { requireTeacher } from "@/lib/auth";
import { createAdminClient } from "@/lib/supabase/admin";
import { STATIC_TAG } from "@/lib/static-data";

/**
 * The mentor manages the syllabus himself: classes/exams (e.g. Class 7), their subjects,
 * chapters and topics. Content can come later; quizzes, AI questions and chapter PDFs
 * work as soon as the chapters exist.
 */

const done = () => {
  revalidateTag(STATIC_TAG);
  revalidatePath("/teacher", "layout");
  revalidatePath("/student", "layout");
};
const slug = (s: string) => s.toLowerCase().replace(/[^a-z0-9]+/g, "_").replace(/^_|_$/g, "").slice(0, 20);

export async function createExam(raw: { name_bn: string; name_en: string; category: string }) {
  await requireTeacher();
  const p = z.object({ name_bn: z.string().trim().min(1).max(60), name_en: z.string().trim().max(60), category: z.enum(["academic", "admission", "scholarship"]) }).safeParse(raw);
  if (!p.success) return { error: "invalid" };
  const admin = createAdminClient();
  const code = `${slug(p.data.name_en) || "exam"}_${randomUUID().slice(0, 4)}`;
  const { count } = await admin.from("exams").select("code", { count: "exact", head: true });
  const { error } = await admin.from("exams").insert({
    code, name_bn: p.data.name_bn, name_en: p.data.name_en || p.data.name_bn, category: p.data.category,
    position: (count ?? 0) + 1, is_active: true, syllabus_exam: code,
    question_standard: p.data.category === "admission" ? "admission" : p.data.category === "scholarship" ? "csca" : "board",
  });
  if (error) return { error: error.message };
  done();
  return { ok: true, code };
}

export async function createSubject(raw: { exam_code: string; name_bn: string; name_en: string; discipline: string }) {
  await requireTeacher();
  const p = z.object({ exam_code: z.string().min(1), name_bn: z.string().trim().min(1).max(80), name_en: z.string().trim().max(80), discipline: z.string().min(1).max(30) }).safeParse(raw);
  if (!p.success) return { error: "invalid" };
  const admin = createAdminClient();
  const { data: exam } = await admin.from("exams").select("syllabus_exam").eq("code", p.data.exam_code).single();
  if (!exam) return { error: "exam" };
  const { count } = await admin.from("subjects").select("id", { count: "exact", head: true });
  const { data, error } = await admin.from("subjects").insert({
    code: `${exam.syllabus_exam}_${slug(p.data.name_en) || "sub"}_${randomUUID().slice(0, 4)}`,
    exam: exam.syllabus_exam, name_bn: p.data.name_bn, name_en: p.data.name_en || p.data.name_bn,
    position: 100 + (count ?? 0), discipline: p.data.discipline, discipline_bn: p.data.name_bn,
  }).select("id").single();
  if (error || !data) return { error: error?.message ?? "error" };
  done();
  return { ok: true, id: data.id as string };
}

export async function renameSubject(id: string, name_bn: string, name_en: string) {
  await requireTeacher();
  if (!name_bn.trim()) return { error: "invalid" };
  await createAdminClient().from("subjects").update({ name_bn: name_bn.trim(), name_en: name_en.trim() || name_bn.trim() }).eq("id", id);
  done();
  return { ok: true };
}

/** One line per item, "বাংলা নাম | English name" (English optional). Order = numbering. */
function lines(text: string) {
  return text.split("\n").map((l) => l.trim()).filter(Boolean).map((l) => {
    const [bn, en] = l.replace(/^\d+[.)]\s*/, "").split("|").map((x) => x.trim());
    return { bn, en: en || bn };
  }).filter((x) => x.bn);
}

/** Replace the chapter list. Chapters that already have topics are never deleted, only renamed. */
export async function saveChapters(subjectId: string, text: string) {
  await requireTeacher();
  const list = lines(text);
  if (list.length > 60) return { error: "many" };
  const admin = createAdminClient();
  const { data: have } = await admin.from("chapters").select("id, number, topics(count)").eq("subject_id", subjectId).order("number");
  const existing = have ?? [];
  // Shift numbers out of the way first (unique subject_id + number)
  for (const c of existing) await admin.from("chapters").update({ number: 1000 + c.number }).eq("id", c.id);
  let kept = 0;
  for (let i = 0; i < list.length; i++) {
    const row = { number: i + 1, name_bn: list[i].bn, name_en: list[i].en };
    if (existing[i]) await admin.from("chapters").update(row).eq("id", existing[i].id);
    else await admin.from("chapters").insert({ subject_id: subjectId, ...row });
  }
  const extra = existing.slice(list.length);
  let n = list.length;
  for (const c of extra) {
    const topics = (c.topics as unknown as { count: number }[])?.[0]?.count ?? 0;
    if (topics > 0) { await admin.from("chapters").update({ number: ++n }).eq("id", c.id); kept++; }
    else await admin.from("chapters").delete().eq("id", c.id);
  }
  done();
  return { ok: true, kept };
}

/** Replace a chapter's topic list. Topics with notes are kept (renamed or moved to the end), never deleted. */
export async function saveTopics(chapterId: string, text: string) {
  await requireTeacher();
  const list = lines(text);
  if (list.length > 60) return { error: "many" };
  const admin = createAdminClient();
  const { data: have } = await admin.from("topics").select("id, position, topic_notes(count)").eq("chapter_id", chapterId).order("position");
  const existing = have ?? [];
  for (let i = 0; i < list.length; i++) {
    const row = { position: i + 1, name_bn: list[i].bn, name_en: list[i].en };
    if (existing[i]) await admin.from("topics").update(row).eq("id", existing[i].id);
    else await admin.from("topics").insert({ chapter_id: chapterId, ...row });
  }
  let n = list.length, kept = 0;
  for (const tp of existing.slice(list.length)) {
    const notes = (tp.topic_notes as unknown as { count: number }[])?.[0]?.count ?? 0;
    if (notes > 0) { await admin.from("topics").update({ position: ++n }).eq("id", tp.id); kept++; }
    else await admin.from("topics").delete().eq("id", tp.id);
  }
  done();
  return { ok: true, kept };
}
