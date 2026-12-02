"use client";

import { useEffect, useState, useTransition } from "react";
import { Bell, BellRing, Check, Loader2, Share, SquarePlus, Smartphone, X } from "lucide-react";
import { useToast } from "@/components/ui/Toast";
import { translator, type Lang } from "@/lib/i18n/dict";
import { savePushSubscription } from "@/app/student/push-actions";

type State = "loading" | "unsupported" | "ios-install" | "ask" | "denied" | "on" | "hidden";

function urlBase64ToUint8Array(base64: string) {
  const pad = "=".repeat((4 - (base64.length % 4)) % 4);
  const raw = atob((base64 + pad).replace(/-/g, "+").replace(/_/g, "/"));
  return Uint8Array.from([...raw].map((c) => c.charCodeAt(0)));
}

const isIos = () => /iphone|ipad|ipod/i.test(navigator.userAgent) || (navigator.platform === "MacIntel" && navigator.maxTouchPoints > 1);
const isStandalone = () => window.matchMedia("(display-mode: standalone)").matches || (navigator as unknown as { standalone?: boolean }).standalone === true;

/**
 * Student card: "get mentor notices on your phone".
 * iPhone: only works from the Home Screen app (iOS 16.4+), so we show the 3 steps first.
 * Permission is asked only after the student taps (iOS never asks twice).
 */
export default function PushPrompt({ lang, vapidKey, compact = false, title }: { lang: Lang; vapidKey: string; compact?: boolean; title?: string }) {
  const t = translator(lang);
  const toast = useToast();
  const [state, setState] = useState<State>("loading");
  const [pending, start] = useTransition();

  useEffect(() => {
    (async () => {
      try { if (localStorage.getItem("pd-push-later") === "1" && compact) { setState("hidden"); return; } } catch {}
      const supported = "serviceWorker" in navigator && "PushManager" in window && "Notification" in window;
      if (!supported) { setState(isIos() && !isStandalone() ? "ios-install" : "unsupported"); return; }
      if (Notification.permission === "denied") { setState("denied"); return; }
      const reg = await navigator.serviceWorker.register("/sw.js");
      const sub = await reg.pushManager.getSubscription();
      setState(sub && Notification.permission === "granted" ? "on" : "ask");
    })().catch(() => setState("unsupported"));
  }, [compact]);

  function enable() {
    start(async () => {
      try {
        const perm = await Notification.requestPermission();
        if (perm !== "granted") { setState(perm === "denied" ? "denied" : "ask"); return; }
        const reg = await navigator.serviceWorker.register("/sw.js");
        await navigator.serviceWorker.ready;
        const sub = (await reg.pushManager.getSubscription())
          ?? await reg.pushManager.subscribe({ userVisibleOnly: true, applicationServerKey: urlBase64ToUint8Array(vapidKey) });
        const r = await savePushSubscription(sub.toJSON(), navigator.userAgent);
        if (r.ok) { setState("on"); toast(t("push.on")); } else toast("error", { tone: "danger" });
      } catch { toast(t("push.unsupported"), { tone: "warn" }); }
    });
  }

  if (state === "loading" || state === "hidden") return null;
  if (state === "on") {
    return compact ? null : <p className="t-small flex items-center gap-1.5 text-ok"><Check size={14} />{t("push.on")}</p>;
  }

  const later = compact && (
    <button type="button" className="icon-btn -mr-2 -mt-2 flex-none" aria-label={t("push.later")} title={t("push.later")}
      onClick={() => { try { localStorage.setItem("pd-push-later", "1"); } catch {} setState("hidden"); }}><X size={17} /></button>
  );

  if (state === "ios-install") {
    const steps = [
      { icon: Share, text: t("push.ios1") }, { icon: SquarePlus, text: t("push.ios2") },
      { icon: Smartphone, text: t("push.ios3") }, { icon: Bell, text: t("push.ios4") },
    ];
    return (
      <div className="card border-accent/50 p-4">
        <div className="flex gap-3">
          <BellRing size={22} className="mt-0.5 flex-none text-accent" />
          <div className="min-w-0 flex-1">
            <p className="font-semibold">{t("push.iosTitle")}</p>
            <ol className="mt-3 space-y-2">
              {steps.map((s, i) => (
                <li key={i} className="flex items-center gap-3 text-sm">
                  <span className="flex h-7 w-7 flex-none items-center justify-center rounded-full bg-accent-soft text-accent"><s.icon size={15} /></span>{s.text}
                </li>
              ))}
            </ol>
          </div>
          {later}
        </div>
      </div>
    );
  }

  return (
    <div className="card border-accent/50 p-4">
      <div className="flex gap-3">
        <BellRing size={22} className="mt-0.5 flex-none text-accent" />
        <div className="min-w-0 flex-1">
          <p className="font-semibold">{title ?? t("push.title")}</p>
          {(state === "denied" || state === "unsupported") && <p className="t-small mt-0.5 text-muted">{t(state === "denied" ? "push.denied" : "push.unsupported")}</p>}
          {state === "ask" && (
            <button type="button" className="btn mt-3" disabled={pending} onClick={enable}>
              {pending ? <Loader2 size={17} className="spin" /> : <Bell size={17} />}{t("push.enable")}
            </button>
          )}
        </div>
        {later}
      </div>
    </div>
  );
}
