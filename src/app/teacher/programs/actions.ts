"use server";

import { cookies } from "next/headers";
import { revalidatePath } from "next/cache";
import { z } from "zod";
import { requireTeacher } from "@/lib/auth";
import { createAdminClient } from "@/lib/supabase/admin";
import { PROGRAM_COOKIE } from "@/lib/program-cookie";

const Input = z.object({
  exam_code: z.string().min(1).max(32),
  session_year: z.number().int().min(2020).max(2100),
  medium: z.enum(["bn", "en"]),
});

export type CreateProgramResult = { ok: true; id: string; existed: boolean } | { ok: false };

/** Stepper "new program": creates it (or finds the existing one) and makes it the active program. */
export async function createProgramQuick(raw: z.input<typeof Input>): Promise<CreateProgramResult> {
  await requireTeacher();
  const parsed = Input.safeParse(raw);
  if (!parsed.success) return { ok: false };
  const v = parsed.data;
  if (v.exam_code === "csca") v.medium = "en"; // CSCA is English only

  const admin = createAdminClient();
  const { data: existing } = await admin.from("programs").select("id")
    .eq("exam_code", v.exam_code).eq("session_year", v.session_year).eq("medium", v.medium).maybeSingle();

  let id = existing?.id as string | undefined;
  if (!id) {
    const { data, error } = await admin.from("programs").insert(v).select("id").single();
    if (error || !data) return { ok: false };
    id = data.id as string;
  }

  (await cookies()).set(PROGRAM_COOKIE, id, { path: "/", maxAge: 60 * 60 * 24 * 365, sameSite: "lax" });
  revalidatePath("/teacher", "layout");
  return { ok: true, id, existed: !!existing };
}
