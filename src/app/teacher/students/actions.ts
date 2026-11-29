"use server";

import { revalidatePath } from "next/cache";
import { requireTeacher } from "@/lib/auth";
import { createAdminClient } from "@/lib/supabase/admin";
import {
  USERNAME_PATTERN, generateTempPassword, normalizeUsername, usernameToEmail,
} from "@/lib/config";

export type Credential = { name: string; username: string; password: string };
export type CreateState = { error?: string; created?: Credential[]; failed?: string[] } | undefined;

async function createOne(
  admin: ReturnType<typeof createAdminClient>,
  name: string, rawUsername: string, medium: "bn" | "en", batchId: string | null,
): Promise<Credential | string> {
  const username = normalizeUsername(rawUsername);
  if (!name) return `${rawUsername}: নাম নেই`;
  if (!USERNAME_PATTERN.test(username)) return `${rawUsername}: username ঠিক নয় (৩–৩২, a-z 0-9 . _ -)`;

  const password = generateTempPassword();
  const { data, error } = await admin.auth.admin.createUser({
    email: usernameToEmail(username), password, email_confirm: true,
  });
  if (error || !data.user) {
    return `${username}: ${error?.message?.includes("already") ? "এই username আগে থেকেই আছে" : error?.message}`;
  }
  const { error: pErr } = await admin.from("profiles").insert({
    id: data.user.id, role: "student", username, full_name: name, medium, must_change_password: true,
  });
  if (pErr) {
    await admin.auth.admin.deleteUser(data.user.id);
    return `${username}: ${pErr.message}`;
  }
  if (batchId) await admin.from("batch_members").insert({ batch_id: batchId, student_id: data.user.id });
  return { name, username, password };
}

/**
 * Accepts one student per line: "নাম, username". Single or bulk — same path.
 */
export async function createStudents(_: CreateState, formData: FormData): Promise<CreateState> {
  await requireTeacher();
  const medium = (String(formData.get("medium")) === "en" ? "en" : "bn") as "bn" | "en";
  const batchId = String(formData.get("batch_id") ?? "") || null;
  const lines = String(formData.get("lines") ?? "")
    .split("\n").map((l) => l.trim()).filter(Boolean);
  if (lines.length === 0) return { error: "অন্তত একজন শিক্ষার্থীর নাম আর username দিন।" };
  if (lines.length > 100) return { error: "একবারে সর্বোচ্চ ১০০ জন।" };

  const admin = createAdminClient();
  const created: Credential[] = [];
  const failed: string[] = [];
  for (const line of lines) {
    const [name, username] = line.split(/[,\t]/).map((s) => s?.trim() ?? "");
    const r = await createOne(admin, name, username ?? "", medium, batchId);
    if (typeof r === "string") failed.push(r); else created.push(r);
  }
  revalidatePath("/teacher/students");
  return { created, failed };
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
  revalidatePath("/teacher/students");
}

export type BatchState = { error?: string; ok?: boolean } | undefined;

export async function createBatch(_: BatchState, formData: FormData): Promise<BatchState> {
  await requireTeacher();
  const name = String(formData.get("name") ?? "").trim();
  if (!name) return { error: "ব্যাচের নাম দিন।" };
  const { error } = await createAdminClient().from("batches").insert({
    name,
    track: String(formData.get("track") ?? "hsc"),
    medium: String(formData.get("medium") ?? "bn"),
    is_private: formData.get("is_private") === "on",
    schedule: String(formData.get("schedule") ?? "") || null,
  });
  if (error) return { error: error.message };
  revalidatePath("/teacher/students");
  return { ok: true };
}

export async function addToBatch(studentId: string, batchId: string) {
  await requireTeacher();
  await createAdminClient().from("batch_members").upsert({ batch_id: batchId, student_id: studentId });
  revalidatePath("/teacher/students");
}

export async function removeFromBatch(studentId: string, batchId: string) {
  await requireTeacher();
  await createAdminClient().from("batch_members").delete().eq("batch_id", batchId).eq("student_id", studentId);
  revalidatePath("/teacher/students");
}
