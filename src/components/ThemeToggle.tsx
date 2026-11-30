"use client";

import { useEffect, useState } from "react";
import { Moon, Sun } from "lucide-react";

function apply(light: boolean) {
  document.documentElement.classList.toggle("light", light);
  try { localStorage.setItem("pd-theme", light ? "light" : "dark"); } catch {}
  document.querySelector('meta[name="theme-color"]')?.setAttribute("content", light ? "#f6f4ec" : "#121810");
}

function useLight() {
  const [light, setLight] = useState(false);
  useEffect(() => { setLight(document.documentElement.classList.contains("light")); }, []);
  return [light, (v: boolean) => { apply(v); setLight(v); }] as const;
}

/** Icon button for the top bar. */
export default function ThemeToggle({ label = "Theme" }: { label?: string }) {
  const [light, setLight] = useLight();
  return (
    <button type="button" onClick={() => setLight(!light)} className="icon-btn" aria-label={label} title={label}>
      {light ? <Moon size={19} /> : <Sun size={19} />}
    </button>
  );
}

/** Row for menus: "Light theme" / "Dark theme". */
export function ThemeMenuRow({ darkLabel, lightLabel }: { darkLabel: string; lightLabel: string }) {
  const [light, setLight] = useLight();
  return (
    <button type="button" role="menuitem" onClick={() => setLight(!light)}
      className="flex min-h-[40px] w-full items-center gap-2.5 rounded-lg px-2.5 text-left text-sm hover:bg-surface-2">
      <span className="text-muted">{light ? <Moon size={16} /> : <Sun size={16} />}</span>
      <span className="flex-1">{light ? darkLabel : lightLabel}</span>
    </button>
  );
}
