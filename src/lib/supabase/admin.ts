import "server-only";
import { createClient } from "@supabase/supabase-js";
import { SUPABASE_URL, SUPABASE_SECRET_KEY } from "@/lib/env";

/**
 * Service-role client. Bypasses RLS — use ONLY in server code after checking
 * that the caller is the teacher (see requireTeacher in lib/auth.ts).
 */
export function createAdminClient() {
  return createClient(
    SUPABASE_URL,
    SUPABASE_SECRET_KEY,
    { auth: { autoRefreshToken: false, persistSession: false } },
  );
}
