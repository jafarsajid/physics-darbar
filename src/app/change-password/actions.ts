"use server";

import { redirect } from "next/navigation";
import { createClient } from "@/lib/supabase/server";
import { createAdminClient } from "@/lib/supabase/admin";

export type FormState = { error?: string } | undefined;

export async function changePassword(_: FormState, formData: FormData): Promise<FormState> {
  const password = String(formData.get("password") ?? "");
  const confirm = String(formData.get("confirm") ?? "");
  if (password.length < 6) return { error: "পাসওয়ার্ড অন্তত ৬ অক্ষরের হতে হবে।" };
  if (password !== confirm) return { error: "দুইবার একই পাসওয়ার্ড লিখুন।" };

  const supabase = await createClient();
  const { data: { user } } = await supabase.auth.getUser();
  if (!user) redirect("/login");

  const { error } = await supabase.auth.updateUser({ password });
  if (error) return { error: "পাসওয়ার্ড বদলানো যায়নি, আবার চেষ্টা করুন।" };

  // Students can't write their own profile under RLS, so clear the flag server-side.
  await createAdminClient().from("profiles").update({ must_change_password: false }).eq("id", user.id);

  const { data: profile } = await supabase.from("profiles").select("role").eq("id", user.id).single();
  redirect(profile?.role === "teacher" ? "/teacher" : "/student");
}
