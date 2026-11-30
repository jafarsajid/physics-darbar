"use server";

import { revalidatePath } from "next/cache";
import { z } from "zod";
import { requireTeacher } from "@/lib/auth";
import { createClient } from "@/lib/supabase/server";
import { resolveStudents, sendPush } from "@/lib/push";

const Post = z.object({
  text: z.string().trim().min(1).max(4000),
  target: z.object({ kind: z.enum(["all", "program", "batch", "student"]), id: z.string().uuid().nullable() }),
  pinned: z.boolean(),
});

/** First line = title (what the phone notification shows), the rest = body. */
export async function postAnnouncement(raw: z.input<typeof Post>) {
  await requireTeacher();
  const p = Post.safeParse(raw);
  if (!p.success) return { ok: false as const, error: "INVALID" };
  const { text, target, pinned } = p.data;
  if (target.kind !== "all" && !target.id) return { ok: false as const, error: "TARGET" };
  const [first, ...rest] = text.split("\n");
  const title = first.trim().slice(0, 140) || text.slice(0, 140);
  const body = rest.join("\n").trim() || null;

  const supabase = await createClient();
  const { data: a, error } = await supabase.from("announcements").insert({
    title, body, pinned,
    target_program_id: target.kind === "program" ? target.id : null,
    target_batch_id: target.kind === "batch" ? target.id : null,
    target_student_id: target.kind === "student" ? target.id : null,
  }).select("id").single();
  if (error || !a) return { ok: false as const, error: error?.message ?? "error" };

  const students = await resolveStudents({
    programId: target.kind === "program" ? target.id : null,
    batchId: target.kind === "batch" ? target.id : null,
    studentId: target.kind === "student" ? target.id : null,
  });
  const short = (body ?? "").replace(/\s+/g, " ").slice(0, 160);
  const sent = await sendPush(students, {
    bn: { title: `📣 ${title}`, body: short || "মেন্টরের নতুন নোটিশ" },
    en: { title: `📣 ${title}`, body: short || "New notice from your mentor" },
    url: "/student/notices", tag: `notice-${a.id}`,
  });
  if (sent) await supabase.from("announcements").update({ push_sent: sent }).eq("id", a.id);

  revalidatePath("/teacher/announcements");
  return { ok: true as const, people: students.length, phones: sent };
}

export async function setPinned(id: string, pinned: boolean) {
  await requireTeacher();
  const supabase = await createClient();
  await supabase.from("announcements").update({ pinned }).eq("id", id);
  revalidatePath("/teacher/announcements");
}

export async function deleteAnnouncement(id: string) {
  await requireTeacher();
  const supabase = await createClient();
  await supabase.from("announcements").delete().eq("id", id);
  revalidatePath("/teacher/announcements");
}
