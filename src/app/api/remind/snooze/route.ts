import { NextResponse, type NextRequest } from "next/server";
import { createClient } from "@/lib/supabase/server";

export const dynamic = "force-dynamic";

/** "Remind in 1 h" button on a to-do notification (called by the service worker with the mentor's cookies). */
export async function POST(req: NextRequest) {
  const id = req.nextUrl.searchParams.get("id") ?? "";
  if (!/^[0-9a-f-]{36}$/i.test(id)) return NextResponse.json({ ok: false }, { status: 400 });
  const supabase = await createClient();
  const { data: auth } = await supabase.auth.getClaims();
  if (!auth?.claims?.sub) return NextResponse.json({ ok: false }, { status: 401 });
  // RLS limits this to the signed-in mentor's own rows
  const { error } = await supabase.from("mentor_todos")
    .update({ remind_at: new Date(Date.now() + 3600_000).toISOString(), reminded_at: null }).eq("id", id).is("done_at", null);
  return NextResponse.json({ ok: !error });
}
