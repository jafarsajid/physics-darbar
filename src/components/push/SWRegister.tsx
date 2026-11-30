"use client";

import { useEffect } from "react";

/** Registers the service worker so the site can be installed and receive notifications. */
export default function SWRegister() {
  useEffect(() => {
    if ("serviceWorker" in navigator) navigator.serviceWorker.register("/sw.js").catch(() => {});
  }, []);
  return null;
}
