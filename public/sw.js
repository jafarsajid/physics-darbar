// Physics Darbar service worker: phone notifications + makes the site installable.
self.addEventListener("install", () => self.skipWaiting());
self.addEventListener("activate", (e) => e.waitUntil(self.clients.claim()));

self.addEventListener("push", (event) => {
  let d = {};
  try { d = event.data ? event.data.json() : {}; } catch { d = { title: "Physics Darbar", body: event.data && event.data.text() }; }
  event.waitUntil(self.registration.showNotification(d.title || "Physics Darbar", {
    body: d.body || "",
    icon: "/icons/icon-192.png",
    badge: "/icons/badge-96.png",
    tag: d.tag || undefined,
    data: { url: d.url || "/student", snooze: d.snooze || null },
    actions: d.snooze ? [{ action: "snooze", title: d.lang === "en" ? "Remind in 1 h" : "১ ঘণ্টা পরে মনে করাও" }] : [],
  }));
});

self.addEventListener("notificationclick", (event) => {
  event.notification.close();
  const data = event.notification.data || {};
  if (event.action === "snooze" && data.snooze) {
    event.waitUntil(fetch(data.snooze, { method: "POST", credentials: "include" }).catch(() => {}));
    return;
  }
  const url = new URL((event.notification.data && event.notification.data.url) || "/student", self.location.origin).href;
  event.waitUntil((async () => {
    const all = await self.clients.matchAll({ type: "window", includeUncontrolled: true });
    for (const c of all) {
      if (c.url.startsWith(self.location.origin)) { await c.focus(); if ("navigate" in c) await c.navigate(url); return; }
    }
    await self.clients.openWindow(url);
  })());
});

// A network pass-through fetch handler: some browsers only offer "Install" when one exists.
self.addEventListener("fetch", () => {});
