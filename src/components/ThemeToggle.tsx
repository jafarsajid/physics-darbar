"use client";

export default function ThemeToggle({ label = "◐" }: { label?: string }) {
  function toggle() {
    const el = document.documentElement;
    const light = el.classList.toggle("light");
    try { localStorage.setItem("pd-theme", light ? "light" : "dark"); } catch {}
  }
  return (
    <button type="button" onClick={toggle} className="btn-ghost text-sm" aria-label={label}>
      {label}
    </button>
  );
}
