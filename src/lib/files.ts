import "server-only";
import { createAdminClient } from "@/lib/supabase/admin";

export type Bucket = "answer-scripts" | "question-images" | "study-files";

/** Short-lived links for private files. Files are only ever reached through the server. */
export async function signedUrls(bucket: Bucket, paths: (string | null | undefined)[], seconds = 3600, download = false) {
  const list = [...new Set(paths.filter(Boolean) as string[])];
  const out = new Map<string, string>();
  if (!list.length) return out;
  const { data } = await createAdminClient().storage.from(bucket).createSignedUrls(list, seconds, download ? { download: true } : undefined);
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

/** The mentor's files for these chapters, with short-lived download links. */
export async function chapterFiles(chapterIds: string[]) {
  const out = new Map<string, { id: string; title: string; url: string; size: number | null }[]>();
  if (!chapterIds.length) return out;
  const { data } = await createAdminClient().from("chapter_files").select("id, chapter_id, title, path, size_bytes")
    .in("chapter_id", chapterIds).order("position").order("created_at");
  // download links: the PDF saves straight to the device instead of opening a viewer
  const urls = await signedUrls("study-files", (data ?? []).map((f) => f.path), 6 * 3600, true);
  for (const f of data ?? []) {
    if (!out.has(f.chapter_id)) out.set(f.chapter_id, []);
    out.get(f.chapter_id)!.push({ id: f.id, title: f.title, url: urls.get(f.path) ?? "", size: f.size_bytes });
  }
  return out;
}
