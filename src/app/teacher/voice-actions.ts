"use server";

import { requireTeacher } from "@/lib/auth";
import { gemini, geminiConfigured } from "@/lib/ai/gemini";

/** Speech → text for the mentor's AI boxes. Bangla, English or mixed; math said aloud stays readable. */
export async function transcribe(wavBase64: string): Promise<{ ok: true; text: string } | { ok: false; error: string }> {
  await requireTeacher();
  if (!geminiConfigured()) return { ok: false, error: "AI_NOT_CONFIGURED" };
  if (!wavBase64 || wavBase64.length > 4_200_000) return { ok: false, error: "FILE" };
  const res = await gemini({
    json: false,
    timeoutMs: 60_000,
    system: [
      "Transcribe the speech exactly as spoken. It is a Bangladeshi physics mentor giving instructions, in Bangla, English or a mix.",
      "Write Bangla in Bangla script and English words in English. Keep numbers as digits.",
      "Do not answer, summarise, translate or add anything. Return only the transcript.",
    ].join("\n"),
    parts: [{ text: "Transcribe this audio." }, { inlineData: { mimeType: "audio/wav", data: wavBase64 } }],
  });
  if (!res.ok) return { ok: false, error: res.code === 429 ? "QUOTA" : res.error === "timeout" ? "TIMEOUT" : res.error };
  return { ok: true, text: res.text.trim() };
}
