import "server-only";
import { createAdminClient } from "@/lib/supabase/admin";

export type Bucket = "answer-scripts" | "question-images";

/** Short-lived links for private files. Files are only ever reached through the server. */
export async function signedUrls(bucket: Bucket, paths: (string | null | undefined)[], seconds = 3600) {
  const list = [...new Set(paths.filter(Boolean) as string[])];
  const out = new Map<string, string>();
  if (!list.length) return out;
  const { data } = await createAdminClient().storage.from(bucket).createSignedUrls(list, seconds);
  for (const r of data ?? []) if (r.path && r.signedUrl) out.set(r.path, r.signedUrl);
  return out;
}

/** Upload a base64 image (already shrunk in the browser). Returns the stored path. */
export async function uploadImage(bucket: Bucket, path: string, base64: string, type = "image/jpeg") {
  if (!/^image\/(jpeg|png|webp)$/.test(type)) throw new Error("type");
  const bytes = Buffer.from(base64, "base64");
  if (bytes.length > 4 * 1024 * 1024) throw new Error("size");
  const { error } = await createAdminClient().storage.from(bucket).upload(path, bytes, { contentType: type, upsert: false });
  if (error) throw new Error(error.message);
  return path;
}

export async function removeFiles(bucket: Bucket, paths: string[]) {
  if (paths.length) await createAdminClient().storage.from(bucket).remove(paths);
}
