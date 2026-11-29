"use server";

import { cookies } from "next/headers";
import { redirect } from "next/navigation";
import { createClient } from "@/lib/supabase/server";
import { usernameToEmail } from "@/lib/config";
import { translator, type Lang } from "@/lib/i18n/dict";
import { LANG_COOKIE } from "@/lib/i18n/server";

export type FormState = { error?: string } | undefined;

export async function login(_: FormState, formData: FormData): Promise<FormState> {
  const lang: Lang = formData.get("lang") === "en" ? "en" : "bn";
  const t = translator(lang);
  const mode = formData.get("mode") === "mentor" ? "mentor" : "student";
  const username = String(formData.get("username") ?? "");
  const password = String(formData.get("password") ?? "");
  if (!username || !password) return { error: t("login.err.empty") };

  const supabase = await createClient();
  const { data, error } = await supabase.auth.signInWithPassword({ email: usernameToEmail(username), password });
  if (error || !data.user) return { error: t("login.err.wrong") };

  const { data: profile } = await supabase
    .from("profiles").select("role, is_active, must_change_password, medium").eq("id", data.user.id).single();

  if (!profile?.is_active) {
    await supabase.auth.signOut();
    return { error: t("login.err.inactive") };
  }
  if (mode === "mentor" && profile.role !== "teacher") {
    await supabase.auth.signOut();
    return { error: t("login.err.notTeacher") };
  }

  // Students see the site in their own medium by default (they can still switch).
  if (profile.role === "student") {
    (await cookies()).set(LANG_COOKIE, profile.medium, { path: "/", maxAge: 31536000, sameSite: "lax" });
  }

  if (profile.must_change_password) redirect("/change-password");
  redirect(profile.role === "teacher" ? "/teacher" : "/student");
}
