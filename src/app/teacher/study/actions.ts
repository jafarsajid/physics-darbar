"use server";

import { revalidatePath } from "next/cache";
import { requireTeacher } from "@/lib/auth";
import { createClient } from "@/lib/supabase/server";
import { gemini, geminiConfigured, type GeminiPart } from "@/lib/ai/gemini";
import { FIG_NAMES } from "@/components/figs";
import { SIM_NAMES } from "@/components/NoteBody";

export type NoteState = { error?: string; ok?: boolean } | undefined;

export async function saveNote(_: NoteState, formData: FormData): Promise<NoteState> {
  await requireTeacher();
  const topic_id = String(formData.get("topic_id"));
  const lang = String(formData.get("lang")) === "en" ? "en" : "bn";
  const body = String(formData.get("body") ?? "");
  const is_published = formData.get("is_published") === "on";
  const supabase = await createClient();
  const { error } = body.trim()
    ? await supabase.from("topic_notes").upsert(
        { topic_id, lang, body, is_published, updated_at: new Date().toISOString() },
        { onConflict: "topic_id,lang" })
    : await supabase.from("topic_notes").delete().eq("topic_id", topic_id).eq("lang", lang);
  if (error) return { error: error.message };
  revalidatePath(`/teacher/study/${topic_id}`);
  return { ok: true };
}

// ───────────────────────── AI draft of a topic note


const NOTE_SPEC = `Write the note in this markdown dialect (it is rendered by the site):
- Sections are "## " headings, in this order: real-life example; step-by-step concept; formula and derivation; type-based solved problems; board-style questions; admission (engineering/varsity) style questions; common mistakes; at a glance.
- Math in $...$ (inline) or $$...$$ (display), KaTeX.
- **bold** for key terms. "- " bullet lists. "> " for one important remark.
- Boxes (start with ":::kind title", end with a line ":::"; they can nest):
  :::type টাইপ ১: <name>   → one problem type with a short how-to, containing one or more :::example
  :::example <problem>     → the problem, then a line "---", then the full solution (hidden until tapped)
  :::check                 → a quick MCQ: question line, options "- [x] right" / "- [ ] wrong" (exactly one [x]), then "> why" line(s)
  :::cq <title>            → a creative question: stem lines, then parts "ক) …", "খ) …", "গ) …", "ঘ) …", each followed by answer lines starting with "=> "
  :::formula <title>       → key formulas
  :::mistake               → common mistakes as a list
  :::tip                   → a short tip
- Figures drawn to scale by the site (use only when they fit, with real numbers): FIGS.
  Syntax: ::fig[name]{key=value key=value} caption
  vec-add {A B theta mode=tri|para|sub}, vec-comp {F theta}, river {u v theta d}, rain {r w}
- Live simulations (only these names): SIMS. Syntax: ::sim[name]{key=value} title
  vec-add {A B theta}, river {u v theta d}, projectile (no params), motion-graph (no params)
- If a diagram is needed that is not in the list, describe it in one bracketed line: [চিত্র: …].`;

export async function draftNoteWithAi(topicId: string, lang: "bn" | "en", instruction: string, files: { type: string; data: string }[] = []):
  Promise<{ ok: true; body: string; model: string } | { ok: false; error: string }> {
  await requireTeacher();
  if (!geminiConfigured()) return { ok: false, error: "AI_NOT_CONFIGURED" };
  if (files.length > 8 || files.some((f) => !/^(image\/(png|jpeg|webp)|application\/pdf)$/.test(f.type)) || files.reduce((n, f) => n + f.data.length, 0) > 4_300_000) {
    return { ok: false, error: "FILE" };
  }
  const supabase = await createClient();
  const { data: topic } = await supabase.from("topics")
    .select("name_bn, name_en, chapters(number, name_bn, name_en, subjects(name_bn, name_en, exam), topics(position, name_bn, name_en))")
    .eq("id", topicId).single();
  if (!topic) return { ok: false, error: "TOPIC" };
  const ch = (Array.isArray(topic.chapters) ? topic.chapters[0] : topic.chapters) as unknown as {
    number: number; name_bn: string; name_en: string;
    subjects: { name_bn: string; name_en: string; exam: string } | null;
    topics: { position: number; name_bn: string; name_en: string }[];
  };
  const nm = (x: { name_bn: string; name_en: string } | null | undefined) => (x ? (lang === "bn" ? x.name_bn : x.name_en) : "");
  const context = [
    `Level: ${ch.subjects?.exam ?? ""} (Bangladesh NCTB curriculum)`,
    `Subject: ${nm(ch.subjects)}`,
    `Chapter ${ch.number}: ${nm(ch)}`,
    `Other topics in this chapter (don't cover them here): ${(ch.topics ?? []).sort((a, b) => a.position - b.position).map(nm).filter((x) => x !== nm(topic)).join("; ")}`,
    `THIS TOPIC: ${nm(topic)}`,
  ].join("\n");
  const system = [
    `You are an experienced Bangladeshi mentor writing a self-study note for one topic, so a student can learn it without a book.`,
    `Write in ${lang === "bn" ? "standard NCTB textbook Bangla (SI units and symbols in Latin)" : "clear English"}. Teach from first principles with real-life Bangladeshi examples, step by step.`,
    `Be correct above all. Every number in every solution must be computed carefully; prefer clean numbers.`,
    `Board-style and admission-style questions must be your own original questions; never name a board, university or year.`,
    `Include at least 2–4 problem types with worked examples, 2 :::check questions, 1 :::cq with 4 parts and answers, 1–2 admission-style examples.`,
    NOTE_SPEC.replace("FIGS", FIG_NAMES.join(", ")).replace("SIMS", SIM_NAMES.join(", ")),
    `Attached images/PDFs (if any) are the mentor's book pages or notes: follow their content and level.`,
    `Return only the note markdown, nothing else.`,
  ].join("\n");
  const parts: GeminiPart[] = [
    { text: `CONTEXT\n${context}\n\nMENTOR'S INSTRUCTION\n${instruction.trim() || "Write the full note."}` },
    ...files.map((f) => ({ inlineData: { mimeType: f.type, data: f.data } })),
  ];
  const res = await gemini({ system, parts, json: false });
  if (!res.ok) return { ok: false, error: res.code === 429 ? "QUOTA" : res.error === "timeout" ? "TIMEOUT" : res.error };
  // Drop figures/simulations the site can't draw
  const body = res.text.replace(/^```(?:markdown|md)?\s*|\s*```$/g, "").split("\n").filter((l) => {
    const m = l.trim().match(/^::(fig|sim)\[([\w-]+)\]/);
    if (!m) return true;
    return (m[1] === "fig" ? FIG_NAMES : SIM_NAMES).includes(m[2]);
  }).join("\n").trim();
  return { ok: true, body, model: res.model };
}
