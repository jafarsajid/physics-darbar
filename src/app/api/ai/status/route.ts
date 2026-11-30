import { NextResponse } from "next/server";
import { unstable_cache } from "next/cache";
import { gemini, geminiConfigured } from "@/lib/ai/gemini";

// Public health check: says only whether the AI answers and which model. No key, no data.
// Cached for 10 minutes so it can't be used to burn the free quota.
const probe = unstable_cache(async () => {
  if (!geminiConfigured()) return { configured: false, ok: false };
  const r = await gemini({ system: "Reply with the single word OK.", parts: [{ text: "ping" }], json: false, timeoutMs: 30_000 });
  return r.ok ? { configured: true, ok: true, model: r.model } : { configured: true, ok: false, error: r.error.slice(0, 200), code: r.code ?? null };
}, ["ai-status-v1"], { revalidate: 600 });

export async function GET() {
  return NextResponse.json({ ...(await probe()), checked: new Date().toISOString() });
}
