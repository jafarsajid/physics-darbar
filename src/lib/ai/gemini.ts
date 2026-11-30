import "server-only";

/**
 * Minimal Gemini client (REST, no SDK). Model names change often, so we try a
 * list of current Flash models and remember the first one that answers.
 * Override with GEMINI_MODEL in Vercel if needed.
 *
 * Privacy rule: only syllabus text, question drafts and the mentor's own
 * instructions are sent here. Never student names, usernames or results
 * (the free tier may use inputs to improve Google's products).
 */
const CANDIDATES = [
  process.env.GEMINI_MODEL,
  "gemini-3.5-flash",
  "gemini-3.6-flash",
  "gemini-3-flash-preview",
  "gemini-3.5-flash-lite",
  "gemini-3.1-flash-lite",
  "gemini-flash-latest",
].filter((m): m is string => !!m);

let working: string | null = null;

export type GeminiPart = { text: string } | { inlineData: { mimeType: string; data: string } };
export type GeminiResult = { ok: true; text: string; model: string } | { ok: false; error: string; code?: number };

export function geminiConfigured() {
  return !!process.env.GEMINI_API_KEY;
}

async function callOnce(model: string, body: unknown, timeoutMs: number) {
  const res = await fetch(`https://generativelanguage.googleapis.com/v1beta/models/${model}:generateContent`, {
    method: "POST",
    headers: { "Content-Type": "application/json", "x-goog-api-key": process.env.GEMINI_API_KEY ?? "" },
    body: JSON.stringify(body),
    signal: AbortSignal.timeout(timeoutMs),
    cache: "no-store",
  });
  const json = await res.json().catch(() => null);
  return { status: res.status, json };
}

/**
 * One answer from the first model that gives one, inside an overall time budget.
 * - Thinking is capped (a long CQ in Bangla used to think for minutes); if a model rejects the
 *   setting, the same model is asked again without it.
 * - A model that times out does not end the attempt: the next (lighter) model gets the time left.
 */
export async function gemini({ system, parts, json = true, timeoutMs = 270_000 }: {
  system: string; parts: GeminiPart[]; json?: boolean; timeoutMs?: number;
}): Promise<GeminiResult> {
  if (!geminiConfigured()) return { ok: false, error: "GEMINI_API_KEY missing" };
  const deadline = Date.now() + timeoutMs;
  const make = (think: boolean) => ({
    systemInstruction: { parts: [{ text: system }] },
    contents: [{ role: "user", parts }],
    generationConfig: {
      ...(json ? { responseMimeType: "application/json" } : {}),
      maxOutputTokens: 60000,
      ...(think ? { thinkingConfig: { thinkingBudget: 2048 } } : {}),
    },
  });
  const order = working ? [working, ...CANDIDATES.filter((m) => m !== working)] : CANDIDATES;
  let last: GeminiResult = { ok: false, error: "no model available" };
  let timedOut = false;
  for (let i = 0; i < order.length; i++) {
    const model = order[i];
    const left = deadline - Date.now();
    if (left < 15_000) break;
    // the first model may use most of the budget, but leave room for a lighter one after it
    const slice = i === 0 ? Math.min(left - 40_000, 170_000) : left - 5_000;
    try {
      let { status, json: data } = await callOnce(model, make(true), Math.max(15_000, slice));
      if (status === 400 && /think/i.test(data?.error?.message ?? "")) ({ status, json: data } = await callOnce(model, make(false), Math.max(15_000, deadline - Date.now() - 5_000)));
      if (status === 200) {
        const text = (data?.candidates?.[0]?.content?.parts ?? [])
          .filter((p: { text?: string; thought?: boolean }) => p.text && !p.thought)
          .map((p: { text: string }) => p.text).join("");
        if (!text) {
          last = { ok: false, error: data?.candidates?.[0]?.finishReason ?? "empty answer", code: 200 };
          continue;
        }
        working = model;
        return { ok: true, text, model };
      }
      const msg: string = data?.error?.message ?? `HTTP ${status}`;
      last = { ok: false, error: msg, code: status };
      // Bad key → no point trying other models
      if (status === 400 && /api key/i.test(msg)) return last;
      if (status === 401 || status === 403) return last;
      // 404 (model gone), 429 (no free quota for this model), 5xx (busy) → try the next one
    } catch (e) {
      if (e instanceof Error && e.name === "TimeoutError") { timedOut = true; continue; }
      last = { ok: false, error: e instanceof Error ? e.message : "network error" };
    }
  }
  return timedOut && !last.ok && last.code === undefined ? { ok: false, error: "timeout" } : last;
}
