"use server";

import { revalidatePath } from "next/cache";
import { requireTeacher } from "@/lib/auth";
import { createAdminClient } from "@/lib/supabase/admin";
import { getT } from "@/lib/i18n/server";
import type { Key } from "@/lib/i18n/dict";
import {
  USERNAME_PATTERN, generateTempPassword, normalizeUsername, usernameToEmail,
} from "@/lib/config";

export type Credential = { name: string; username: string; password: string };
export type CreateState = { error?: string; created?: Credential[]; failed?: string[] } | undefined;
export type SimpleState = { error?: string; ok?: boolean } | undefined;

type Admin = ReturnType<typeof createAdminClient>;

const TRACK_OF: Record<string, string> = { academic: "hsc", admission: "admission", scholarship: "csca" };

async function loadProgram(admin: Admin, programId: string) {
  const { data } = await admin.from("programs")
    .select("id, medium, exam_code, exams(category)").eq("id", programId).single();
  if (!data) return null;
  const exam = Array.isArray(data.exams) ? data.exams[0] : data.exams;
  return { id: data.id as string, medium: data.medium as "bn" | "en", category: (exam?.category as string) ?? "academic" };
}

// ───────────────────────── programs

export async function createProgram(_: SimpleState, formData: FormData): Promise<SimpleState> {
  await requireTeacher();
  const { t } = await getT();
  const exam_code = String(formData.get("exam_code") ?? "");
  const session_year = Number(formData.get("session_year"));
  const medium = String(formData.get("medium")) === "en" ? "en" : "bn";
  if (!exam_code || !session_year) return { error: t("prog.err.program") };
  const { error } = await createAdminClient().from("programs").insert({ exam_code, session_year, medium });
  if (error) return { error: error.code === "23505" ? t("prog.exists") : error.message };
  revalidatePath("/teacher", "layout");
  return { ok: true };
}

export async function setProgramArchived(programId: string, archived: boolean) {
  await requireTeacher();
  await createAdminClient().from("programs").update({ is_archived: archived }).eq("id", programId);
  revalidatePath("/teacher", "layout");
}

// ───────────────────────── batches

export async function createBatch(_: SimpleState, formData: FormData): Promise<SimpleState> {
  await requireTeacher();
  const { t } = await getT();
  const name = String(formData.get("name") ?? "").trim();
  const programId = String(formData.get("program_id") ?? "");
  const subjectIds = formData.getAll("subject_id").map(String).filter(Boolean);
  if (!programId) return { error: t("prog.err.program") };
  if (!name) return { error: t("st.err.batchName") };
  if (subjectIds.length === 0) return { error: t("prog.err.subjects") };

  const admin = createAdminClient();
  const program = await loadProgram(admin, programId);
  if (!program) return { error: t("prog.err.program") };

  const { data: batch, error } = await admin.from("batches").insert({
    name,
    program_id: programId,
    track: TRACK_OF[program.category] ?? "hsc",
    medium: program.medium,
    is_private: formData.get("is_private") === "on",
    schedule: String(formData.get("schedule") ?? "") || null,
  }).select("id").single();
  if (error || !batch) return { error: error?.message ?? "error" };
  await admin.from("batch_subjects").insert(subjectIds.map((subject_id) => ({ batch_id: batch.id, subject_id })));
  revalidatePath("/teacher", "layout");
  return { ok: true };
}

// ───────────────────────── students

async function createOne(
  admin: Admin, name: string, rawUsername: string, medium: "bn" | "en",
  programId: string, subjectIds: string[], batchId: string | null, t: (k: Key) => string,
): Promise<Credential | string> {
  const username = normalizeUsername(rawUsername);
  if (!name) return `${rawUsername}: ${t("st.err.noName")}`;
  if (!USERNAME_PATTERN.test(username)) return `${rawUsername}: ${t("st.err.badUser")}`;

  const password = generateTempPassword();
  const { data, error } = await admin.auth.admin.createUser({
    email: usernameToEmail(username), password, email_confirm: true,
  });
  if (error || !data.user) {
    return `${username}: ${error?.message?.includes("already") ? t("st.err.taken") : error?.message}`;
  }
  const id = data.user.id;
  const { error: pErr } = await admin.from("profiles").insert({
    id, role: "student", username, full_name: name, medium, must_change_password: true,
  });
  if (pErr) {
    await admin.auth.admin.deleteUser(id);
    return `${username}: ${pErr.message}`;
  }
  await admin.from("enrollments").insert(subjectIds.map((subject_id) => ({ student_id: id, program_id: programId, subject_id })));
  if (batchId) await admin.from("batch_members").insert({ batch_id: batchId, student_id: id });
  return { name, username, password };
}

/** One student per line: "name, username". The program sets the version (medium). */
export async function createStudents(_: CreateState, formData: FormData): Promise<CreateState> {
  await requireTeacher();
  const { t } = await getT();
  const programId = String(formData.get("program_id") ?? "");
  const subjectIds = formData.getAll("subject_id").map(String).filter(Boolean);
  const batchId = String(formData.get("batch_id") ?? "") || null;
  const lines = String(formData.get("lines") ?? "").split("\n").map((l) => l.trim()).filter(Boolean);
  if (!programId) return { error: t("prog.err.program") };
  if (subjectIds.length === 0) return { error: t("prog.err.subjects") };
  if (lines.length === 0) return { error: t("st.err.none") };
  if (lines.length > 100) return { error: t("st.err.max") };

  const admin = createAdminClient();
  const program = await loadProgram(admin, programId);
  if (!program) return { error: t("prog.err.program") };

  const created: Credential[] = [];
  const failed: string[] = [];
  for (const line of lines) {
    const [name, username] = line.split(/[,\t]/).map((s) => s?.trim() ?? "");
    const r = await createOne(admin, name, username ?? "", program.medium, programId, subjectIds, batchId, t);
    if (typeof r === "string") failed.push(r); else created.push(r);
  }
  revalidatePath("/teacher", "layout");
  return { created, failed };
}

/** Add an existing student to another program (e.g. HSC student also preparing for engineering admission). */
export async function enrollStudent(studentId: string, programId: string, subjectIds: string[]) {
  await requireTeacher();
  if (!programId || subjectIds.length === 0) return;
  await createAdminClient().from("enrollments")
    .upsert(subjectIds.map((subject_id) => ({ student_id: studentId, program_id: programId, subject_id })));
  revalidatePath("/teacher", "layout");
}

export async function unenroll(studentId: string, programId: string) {
  await requireTeacher();
  await createAdminClient().from("enrollments").delete().eq("student_id", studentId).eq("program_id", programId);
  revalidatePath("/teacher", "layout");
}

export async function resetPassword(studentId: string): Promise<Credential | { error: string }> {
  await requireTeacher();
  const admin = createAdminClient();
  const password = generateTempPassword();
  const { error } = await admin.auth.admin.updateUserById(studentId, { password });
  if (error) return { error: error.message };
  const { data } = await admin.from("profiles")
    .update({ must_change_password: true }).eq("id", studentId)
    .select("full_name, username").single();
  return { name: data?.full_name ?? "", username: data?.username ?? "", password };
}

export async function setActive(studentId: string, active: boolean) {
  await requireTeacher();
  await createAdminClient().from("profiles").update({ is_active: active }).eq("id", studentId);
  revalidatePath("/teacher", "layout");
}

export async function addToBatch(studentId: string, batchId: string) {
  await requireTeacher();
  await createAdminClient().from("batch_members").upsert({ batch_id: batchId, student_id: studentId });
  revalidatePath("/teacher", "layout");
}

export async function removeFromBatch(studentId: string, batchId: string) {
  await requireTeacher();
  await createAdminClient().from("batch_members").delete().eq("batch_id", batchId).eq("student_id", studentId);
  revalidatePath("/teacher", "layout");
}

/** Permanently removes a student: login, profile, enrolments, attempts and answers. Cannot be undone. */
export async function deleteStudent(studentId: string) {
  await requireTeacher();
  const admin = createAdminClient();
  const { data: p } = await admin.from("profiles").select("role").eq("id", studentId).single();
  if (p?.role !== "student") return;              // never delete the mentor account from here
  await admin.auth.admin.deleteUser(studentId);   // profile and everything linked cascade from this
  revalidatePath("/teacher", "layout");
}
