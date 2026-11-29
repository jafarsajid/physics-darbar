"use server";

import { redirect } from "next/navigation";
import { createClient } from "@/lib/supabase/server";
import { createAdminClient } from "@/lib/supabase/admin";
import { getT } from "@/lib/i18n/server";

export type FormState = { error?: string } | undefined;

export async function changePassword(_: FormState, formData: FormData): Promise<FormState> {
  const { t } = await getT();
  const password = String(formData.get("password") ?? "");
  const confirm = String(formData.get("confirm") ?? "");
  if (password.length < 6) return { error: t("pw.err.short") };
  if (password !== confirm) return { error: t("pw.err.mismatch") };

  const supabase = await createClient();
  const { data: { user } } = await supabase.auth.getUser();
  if (!user) redirect("/");

  const { error } = await supabase.auth.updateUser({ password });
  if (error) return { error: t("pw.err.fail") };

  // Students can't write their own profile under RLS, so clear the flag server-side.
  await createAdminClient().from("profiles").update({ must_change_password: false }).eq("id", user.id);

  const { data: profile } = await supabase.from("profiles").select("role").eq("id", user.id).single();
  redirect(profile?.role === "teacher" ? "/teacher" : "/student");
}
