import "server-only";
import * as webpush from "web-push";
import { cache } from "react";
import { createAdminClient } from "@/lib/supabase/admin";

/**
 * Phone notifications (Web Push). VAPID keys are created by the server the
 * first time they're needed and kept in app_secrets (service role only), so
 * nobody has to copy keys around.
 */
export const getVapid = cache(async () => {
  const admin = createAdminClient();
  const read = async () => {
    const { data } = await admin.from("app_secrets").select("key, value").in("key", ["vapid_public", "vapid_private"]);
    const m = Object.fromEntries((data ?? []).map((r) => [r.key, r.value]));
    return m.vapid_public && m.vapid_private ? { publicKey: m.vapid_public as string, privateKey: m.vapid_private as string } : null;
  };
  const have = await read();
  if (have) return have;
  const k = webpush.generateVAPIDKeys();
  // ignoreDuplicates: if two requests race, the first pair wins and both re-read it
  await admin.from("app_secrets").upsert([
    { key: "vapid_public", value: k.publicKey }, { key: "vapid_private", value: k.privateKey },
  ], { onConflict: "key", ignoreDuplicates: true });
  return (await read()) ?? k;
});

export type PushText = { title: string; body: string };
export type PushMessage = { bn: PushText; en: PushText; url: string; tag?: string; snooze?: string };

/** Send to these students' phones, in each student's own language. Returns how many phones accepted it. */
export async function sendPush(studentIds: string[], msg: PushMessage) {
  const ids = [...new Set(studentIds)];
  if (!ids.length) return 0;
  const admin = createAdminClient();
  const [{ data: subs }, { data: people }, vapid] = await Promise.all([
    admin.from("push_subscriptions").select("id, user_id, endpoint, p256dh, auth").in("user_id", ids),
    admin.from("profiles").select("id, medium").in("id", ids),
    getVapid(),
  ]);
  if (!subs?.length) return 0;
  const medium = new Map((people ?? []).map((p) => [p.id, p.medium as "bn" | "en"]));
  webpush.setVapidDetails("https://physics-darbar.vercel.app", vapid.publicKey, vapid.privateKey);

  const dead: string[] = [];
  const results = await Promise.all(subs.map(async (s) => {
    const text = msg[medium.get(s.user_id) ?? "bn"];
    try {
      await webpush.sendNotification(
        { endpoint: s.endpoint, keys: { p256dh: s.p256dh, auth: s.auth } },
        JSON.stringify({ title: text.title, body: text.body, url: msg.url, tag: msg.tag, snooze: msg.snooze, lang: medium.get(s.user_id) ?? "bn" }),
        { TTL: 60 * 60 * 24 * 3, urgency: "high" },
      );
      return true;
    } catch (e) {
      const code = (e as { statusCode?: number }).statusCode;
      if (code === 404 || code === 410) dead.push(s.id);   // phone unsubscribed / app removed
      return false;
    }
  }));
  if (dead.length) await admin.from("push_subscriptions").delete().in("id", dead);
  return results.filter(Boolean).length;
}

/** Students reached by an announcement / assignment target. */
export async function resolveStudents(t: { programId?: string | null; batchId?: string | null; studentId?: string | null }) {
  const admin = createAdminClient();
  if (t.studentId) return [t.studentId];
  if (t.batchId) {
    const { data } = await admin.from("batch_members").select("student_id").eq("batch_id", t.batchId);
    return (data ?? []).map((r) => r.student_id as string);
  }
  if (t.programId) {
    const { data } = await admin.from("enrollments").select("student_id").eq("program_id", t.programId);
    return [...new Set((data ?? []).map((r) => r.student_id as string))];
  }
  const { data } = await admin.from("profiles").select("id").eq("role", "student").eq("is_active", true);
  return (data ?? []).map((r) => r.id as string);
}
