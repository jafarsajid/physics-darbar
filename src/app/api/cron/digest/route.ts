import { NextResponse, type NextRequest } from "next/server";
import { createAdminClient } from "@/lib/supabase/admin";
import { sendMorningDigest } from "@/lib/reminders";

export const dynamic = "force-dynamic";
export const maxDuration = 60;

/** Called by pg_cron at 08:00 Dhaka: one "today" summary per mentor. */
export async function POST(req: NextRequest) {
  const admin = createAdminClient();
  const { data: sec } = await admin.from("app_secrets").select("value").eq("key", "cron_secret").single();
  if (!sec?.value || req.headers.get("x-cron-secret") !== sec.value) return NextResponse.json({ ok: false }, { status: 401 });
  const sent = await sendMorningDigest();
  return NextResponse.json({ ok: true, sent });
}
