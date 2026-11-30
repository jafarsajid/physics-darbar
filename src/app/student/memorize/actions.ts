"use server";

import { requireStudent } from "@/lib/auth";
import { createClient } from "@/lib/supabase/server";

export async function markCard(itemId: string, known: boolean) {
  const me = await requireStudent();
  const supabase = await createClient();
  await supabase.from("memorize_marks").upsert({ student_id: me.id, item_id: itemId, known, updated_at: new Date().toISOString() });
}
