"use server";

import { revalidatePath } from "next/cache";
import { randomUUID } from "crypto";
import { requireTeacher } from "@/lib/auth";
import { createAdminClient } from "@/lib/supabase/admin";
import { removeFiles } from "@/lib/files";

const OK_TYPES = ["application/pdf", "image/jpeg", "image/png", "image/webp"];

/** Step 1: a one-time upload link, so big PDFs go straight to storage (not through the server). */
export async function prepareChapterUpload(chapterId: string, type: string) {
  await requireTeacher();
  if (!OK_TYPES.includes(type)) return { error: "type" } as const;
  const ext = type === "application/pdf" ? "pdf" : type.split("/")[1];
  const path = `chapters/${chapterId}/${randomUUID()}.${ext}`;
  const { data, error } = await createAdminClient().storage.from("study-files").createSignedUploadUrl(path);
  if (error || !data) return { error: error?.message ?? "error" } as const;
  return { path, url: data.signedUrl } as const;
}

/** Step 2: record it on the chapter. */
export async function addChapterFile(chapterId: string, title: string, path: string, size: number) {
  await requireTeacher();
  if (!path.startsWith(`chapters/${chapterId}/`)) return { error: "path" };
  const admin = createAdminClient();
  const { count } = await admin.from("chapter_files").select("id", { count: "exact", head: true }).eq("chapter_id", chapterId);
  await admin.from("chapter_files").insert({ chapter_id: chapterId, title: title.trim().slice(0, 120) || "PDF", path, size_bytes: size, position: count ?? 0 });
  revalidatePath("/teacher/study", "layout");
  revalidatePath("/student/study", "layout");
  return { ok: true };
}

export async function deleteChapterFile(id: string) {
  await requireTeacher();
  const admin = createAdminClient();
  const { data } = await admin.from("chapter_files").select("path").eq("id", id).single();
  await admin.from("chapter_files").delete().eq("id", id);
  if (data?.path) await removeFiles("study-files", [data.path]);
  revalidatePath("/teacher/study", "layout");
  revalidatePath("/student/study", "layout");
}

export async function renameChapterFile(id: string, title: string) {
  await requireTeacher();
  await createAdminClient().from("chapter_files").update({ title: title.trim().slice(0, 120) }).eq("id", id);
  revalidatePath("/teacher/study", "layout");
  revalidatePath("/student/study", "layout");
}
