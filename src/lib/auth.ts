import "server-only";
import { redirect } from "next/navigation";
import { createClient } from "@/lib/supabase/server";

export type Profile = {
  id: string;
  role: "teacher" | "student";
  username: string;
  full_name: string;
  medium: "bn" | "en";
  is_active: boolean;
  must_change_password: boolean;
};

export async function getProfile(): Promise<Profile | null> {
  const supabase = await createClient();
  const { data: { user } } = await supabase.auth.getUser();
  if (!user) return null;
  const { data } = await supabase
    .from("profiles")
    .select("id, role, username, full_name, medium, is_active, must_change_password")
    .eq("id", user.id)
    .single();
  return (data as Profile) ?? null;
}

async function requireProfile(): Promise<Profile> {
  const profile = await getProfile();
  if (!profile || !profile.is_active) redirect("/login");
  if (profile.must_change_password) redirect("/change-password");
  return profile;
}

export async function requireTeacher() {
  const p = await requireProfile();
  if (p.role !== "teacher") redirect("/student");
  return p;
}

export async function requireStudent() {
  const p = await requireProfile();
  if (p.role !== "student") redirect("/teacher");
  return p;
}
