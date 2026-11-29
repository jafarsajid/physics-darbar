"use client";

export default function ThemeToggle() {
  function toggle() {
    const el = document.documentElement;
    const light = el.classList.toggle("light");
    try { localStorage.setItem("pd-theme", light ? "light" : "dark"); } catch {}
  }
  return (
    <button type="button" onClick={toggle} className="btn-ghost text-sm" aria-label="থিম বদলান">
      ◐ থিম
    </button>
  );
}
