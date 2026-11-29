"use server";

import { redirect } from "next/navigation";
import { createAdminClient } from "@/lib/supabase/admin";
import { createClient } from "@/lib/supabase/server";
import { USERNAME_PATTERN, normalizeUsername, usernameToEmail } from "@/lib/config";

export type FormState = { error?: string } | undefined;

export async function teacherExists() {
  const admin = createAdminClient();
  const { count } = await admin
    .from("profiles")
    .select("id", { count: "exact", head: true })
    .eq("role", "teacher");
  return (count ?? 0) > 0;
}

/** One-time: creates the teacher account. Disabled once a teacher exists. */
export async function createTeacher(_: FormState, formData: FormData): Promise<FormState> {
  if (await teacherExists()) return { error: "শিক্ষক অ্যাকাউন্ট আগেই তৈরি হয়েছে।" };

  const setupCode = String(formData.get("setup_code") ?? "");
  if (!process.env.SETUP_CODE || setupCode !== process.env.SETUP_CODE) {
    return { error: "সেটআপ কোড মেলেনি।" };
  }

  const username = normalizeUsername(String(formData.get("username") ?? ""));
  const fullName = String(formData.get("full_name") ?? "").trim();
  const password = String(formData.get("password") ?? "");
  if (!USERNAME_PATTERN.test(username)) return { error: "username: ৩–৩২ অক্ষর, ছোট হাতের ইংরেজি/সংখ্যা/._-" };
  if (password.length < 8) return { error: "পাসওয়ার্ড অন্তত ৮ অক্ষরের হতে হবে।" };
  if (!fullName) return { error: "নাম লিখুন।" };

  const admin = createAdminClient();
  const { data, error } = await admin.auth.admin.createUser({
    email: usernameToEmail(username),
    password,
    email_confirm: true,
  });
  if (error || !data.user) return { error: `অ্যাকাউন্ট তৈরি হয়নি: ${error?.message}` };

  const { error: pErr } = await admin.from("profiles").insert({
    id: data.user.id,
    role: "teacher",
    username,
    full_name: fullName,
    must_change_password: false,
  });
  if (pErr) {
    await admin.auth.admin.deleteUser(data.user.id);
    return { error: `প্রোফাইল তৈরি হয়নি: ${pErr.message}` };
  }

  const supabase = await createClient();
  await supabase.auth.signInWithPassword({ email: usernameToEmail(username), password });
  redirect("/teacher");
}
