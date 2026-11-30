import { NextResponse } from "next/server";

// Public health check: is the key set, is it valid, which Flash/Pro models it can use.
// Lists models only (fast, no generation quota used). Never returns the key.
export const revalidate = 600;

export async function GET() {
  const key = process.env.GEMINI_API_KEY;
  if (!key) return NextResponse.json({ configured: false });
  try {
    const res = await fetch("https://generativelanguage.googleapis.com/v1beta/models?pageSize=200", {
      headers: { "x-goog-api-key": key }, signal: AbortSignal.timeout(10_000), next: { revalidate: 600 },
    });
    const data = await res.json().catch(() => null);
    if (!res.ok) return NextResponse.json({ configured: true, valid: false, status: res.status, error: String(data?.error?.message ?? "").slice(0, 160) });
    const models = ((data?.models ?? []) as { name: string; supportedGenerationMethods?: string[] }[])
      .filter((m) => m.supportedGenerationMethods?.includes("generateContent") && /gemini-.*(flash|pro)/.test(m.name) && !/(image|tts|live|audio|embed)/.test(m.name))
      .map((m) => m.name.replace("models/", ""));
    return NextResponse.json({ configured: true, valid: true, models });
  } catch (e) {
    return NextResponse.json({ configured: true, valid: null, error: e instanceof Error ? e.message : "error" });
  }
}
