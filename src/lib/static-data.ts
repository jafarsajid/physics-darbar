import "server-only";
import { cache } from "react";
import { unstable_cache } from "next/cache";
import { createAdminClient } from "@/lib/supabase/admin";
import { createClient } from "@/lib/supabase/server";
import { SUPABASE_SECRET_KEY } from "@/lib/env";

/**
 * Data that almost never changes (syllabus tree, exam catalogue, subjects).
 * Every signed-in user may read all of it (RLS: auth.uid() is not null), so one
 * shared copy is cached on the server for an hour instead of being fetched on
 * every click. A migration that changes the syllabus shows up within the hour,
 * or immediately after `revalidateTag(STATIC_TAG)`.
 */
export const STATIC_TAG = "static-data";
const TTL = 60 * 60;

type Reader = Awaited<ReturnType<typeof createClient>> | ReturnType<typeof createAdminClient>;

async function readSyllabus(db: Reader) {
  const { data } = await db
    .from("subjects")
    .select("id, code, name_bn, name_en, position, discipline, chapters(id, number, name_bn, name_en, topics(id, position, name_bn, name_en))")
    .eq("is_active", true)
    .order("position");
  return data ?? [];
}

async function readExamsAndSubjects(db: Reader) {
  const [{ data: exams }, { data: subjects }] = await Promise.all([
    db.from("exams").select("*").eq("is_active", true).order("position"),
    db.from("subjects").select("id, code, name_bn, name_en, exam, position").eq("is_active", true).order("position"),
  ]);
  return { exams: exams ?? [], subjects: subjects ?? [] };
}

const cachedSyllabus = unstable_cache(() => readSyllabus(createAdminClient()), ["syllabus-v5"], {
  revalidate: TTL, tags: [STATIC_TAG],
});
const cachedExamsAndSubjects = unstable_cache(() => readExamsAndSubjects(createAdminClient()), ["exams-subjects-v5"], {
  revalidate: TTL, tags: [STATIC_TAG],
});

// Without the service key (e.g. a local dev setup) fall back to a live, per-user read.
const canCache = SUPABASE_SECRET_KEY.length > 0;

export const loadSyllabusRows = cache(async () =>
  canCache ? cachedSyllabus() : readSyllabus(await createClient()));

export const loadExamsAndSubjects = cache(async () =>
  canCache ? cachedExamsAndSubjects() : readExamsAndSubjects(await createClient()));
