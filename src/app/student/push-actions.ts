"use server";

import { z } from "zod";
import { getProfile } from "@/lib/auth";
import { createAdminClient } from "@/lib/supabase/admin";
import { sendPush } from "@/lib/push";

const Sub = z.object({
  endpoint: z.string().url().max(1000),
  keys: z.object({ p256dh: z.string().min(10).max(200), auth: z.string().min(8).max(100) }),
});

/** Save this phone's push subscription for the signed-in student or mentor, then send a test notification. */
export async function savePushSubscription(raw: unknown, userAgent: string) {
  const me = await getProfile();
  if (!me?.is_active) return { ok: false };
  const p = Sub.safeParse(raw);
  if (!p.success) return { ok: false };
  const admin = createAdminClient();
  const { error } = await admin.from("push_subscriptions").upsert({
    user_id: me.id, endpoint: p.data.endpoint, p256dh: p.data.keys.p256dh, auth: p.data.keys.auth,
    user_agent: userAgent.slice(0, 300),
  }, { onConflict: "endpoint" });
  if (error) return { ok: false };
  await sendPush([me.id], me.role === "teacher" ? {
    bn: { title: "নোটিফিকেশন চালু ✓", body: "ক্লাস, করণীয় আর সকালের সারাংশ এখন এই ফোনে আসবে।" },
    en: { title: "Notifications on ✓", body: "Class reminders, to-dos and the morning summary will reach this phone." },
    url: "/teacher", tag: "welcome",
  } : {
    bn: { title: "নোটিফিকেশন চালু ✓", body: "মেন্টরের নোটিশ আর নতুন কুইজ এখন ফোনে আসবে।" },
    en: { title: "Notifications on ✓", body: "Mentor notices and new quizzes will now reach this phone." },
    url: "/student", tag: "welcome",
  });
  return { ok: true };
}

export async function removePushSubscription(endpoint: string) {
  const me = await getProfile();
  if (!me) return { ok: false };
  await createAdminClient().from("push_subscriptions").delete().eq("endpoint", endpoint).eq("user_id", me.id);
  return { ok: true };
}
