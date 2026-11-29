"use server";

import { redirect } from "next/navigation";
import { createClient } from "@/lib/supabase/server";
import { usernameToEmail } from "@/lib/config";

export type FormState = { error?: string } | undefined;

export async function login(_: FormState, formData: FormData): Promise<FormState> {
  const username = String(formData.get("username") ?? "");
  const password = String(formData.get("password") ?? "");
  if (!username || !password) return { error: "username আর পাসওয়ার্ড দুটোই লিখুন।" };

  const supabase = await createClient();
  const { data, error } = await supabase.auth.signInWithPassword({
    email: usernameToEmail(username),
    password,
  });
  if (error || !data.user) return { error: "username বা পাসওয়ার্ড ভুল।" };

  const { data: profile } = await supabase
    .from("profiles")
    .select("role, is_active, must_change_password")
    .eq("id", data.user.id)
    .single();

  if (!profile?.is_active) {
    await supabase.auth.signOut();
    return { error: "এই অ্যাকাউন্টটি এখন নিষ্ক্রিয়। শিক্ষকের সাথে যোগাযোগ করুন।" };
  }
  if (profile.must_change_password) redirect("/change-password");
  redirect(profile.role === "teacher" ? "/teacher" : "/student");
}
