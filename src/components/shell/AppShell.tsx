"use client";

import { useEffect, useState } from "react";
import Link from "next/link";
import { usePathname } from "next/navigation";
import { Bell, KeyRound, Layers, LogOut, Menu as MenuIcon, PanelLeftClose, PanelLeftOpen, Search, X } from "lucide-react";
import Menu, { MenuDivider, MenuItem } from "@/components/ui/Menu";
import ThemeToggle, { ThemeMenuRow } from "@/components/ThemeToggle";
import LangSwitch from "@/components/LangSwitch";
import CommandPalette, { type PaletteItem } from "./CommandPalette";
import { SideLink, TabLink } from "./NavLink";
import { ICONS, type IconName } from "./icons";
import type { Lang } from "@/lib/i18n/dict";

export type NavItem = { href: string; label: string; icon: IconName; soon?: boolean; exact?: boolean; count?: number };
export type NavSection = { title?: string; items: NavItem[] };
export type TabItem = NavItem | { more: true; label: string };

export type ShellLabels = {
  app: string; soon: string; search: string; searchPh: string; noResults: string; menu: string; close: string;
  profile: string; logout: string; changePassword: string; themeDark: string; themeLight: string; theme: string;
  notifications: string; collapse: string; expand: string; program: string;
};

function isActive(path: string, item: NavItem) {
  return item.exact ? path === item.href : path === item.href || path.startsWith(item.href + "/");
}

/**
 * App frame (UX_SPEC §3.1, §4.1):
 * desktop = fixed sidebar + top bar · phone = top bar + bottom tab bar (+ ☰ drawer for the mentor).
 */
export default function AppShell({
  variant, lang, user, sections, tabs, switcher, mobileSwitcher, palette = [], labels, bellCount = 0, navCollapsed = false, children,
}: {
  variant: "mentor" | "student"; lang: Lang; user: { name: string; username: string };
  sections: NavSection[]; tabs: TabItem[]; switcher?: React.ReactNode; mobileSwitcher?: React.ReactNode;
  palette?: PaletteItem[]; labels: ShellLabels; bellCount?: number; navCollapsed?: boolean; children: React.ReactNode;
}) {
  const path = usePathname();
  // Desktop sidebar: full, or icons only. Remembered in a cookie so the page doesn't jump on load.
  const [collapsed, setCollapsed] = useState(navCollapsed);
  const toggleNav = () => {
    const next = !collapsed;
    setCollapsed(next);
    document.cookie = `pd-nav=${next ? "1" : "0"}; path=/; max-age=31536000; samesite=lax`;
  };
  const [drawer, setDrawer] = useState(false);
  const [paletteOpen, setPaletteOpen] = useState(false);
  const mentor = variant === "mentor";

  useEffect(() => { setDrawer(false); }, [path]);
  useEffect(() => {
    if (!drawer) return;
    const onKey = (e: KeyboardEvent) => { if (e.key === "Escape") setDrawer(false); };
    document.addEventListener("keydown", onKey);
    return () => document.removeEventListener("keydown", onKey);
  }, [drawer]);

  const nav = (onNavigate?: () => void, slim = false) => (
    <nav className={`flex flex-col gap-0.5 pb-6 ${slim ? "px-2" : "px-3"}`}>
      {sections.map((s, i) => (
        <div key={i} className={i > 0 ? "mt-3" : ""}>
          {s.title && slim && <div className="mx-2 mb-2 h-px bg-border" />}
          {s.title && !slim && (
            <div className="flex items-center gap-2 px-3 pb-1.5 pt-1 text-xs font-medium text-muted">
              <span className="h-px w-3 bg-border" />{s.title}<span className="h-px flex-1 bg-border" />
            </div>
          )}
          {s.items.map((it) => (
            <SideLink key={it.href} {...it} active={isActive(path, it)} soonLabel={labels.soon} onNavigate={onNavigate} slim={slim} />
          ))}
        </div>
      ))}
    </nav>
  );

  const brand = (
    <Link href={mentor ? "/teacher" : "/student"} className="flex items-center gap-2 font-semibold">
      <span className="flex h-8 w-8 items-center justify-center rounded-[9px] bg-accent text-sm font-bold text-accent-text">Φ</span>
      <span>{labels.app}</span>
    </Link>
  );

  const initials = user.name.trim().split(/\s+/).map((w) => w[0]).slice(0, 2).join("").toUpperCase() || "?";

  const profileMenu = (
    <Menu label={labels.profile} panelClassName="w-64"
      trigger={
        <span className="flex h-11 w-11 items-center justify-center">
          <span className="flex h-9 w-9 items-center justify-center rounded-full bg-surface-2 text-sm font-semibold ring-1 ring-border">{initials}</span>
        </span>
      }>
      <div className="px-2.5 pb-2 pt-1.5">
        <div className="truncate font-semibold">{user.name}</div>
        <div className="truncate text-xs text-muted">@{user.username}</div>
      </div>
      <MenuDivider />
      {/* Students (and mentors on phones) get language + theme here */}
      <div className={mentor ? "md:hidden" : ""}>
        <div className="px-2.5 py-1.5"><LangSwitch lang={lang} className="w-full [&>button]:flex-1" /></div>
        <ThemeMenuRow darkLabel={labels.themeDark} lightLabel={labels.themeLight} />
        <MenuDivider />
      </div>
      <MenuItem as="a" href="/change-password" icon={<KeyRound size={16} />}>{labels.changePassword}</MenuItem>
      <form action="/auth/signout" method="post">
        <MenuItem as="submit" icon={<LogOut size={16} />} danger>{labels.logout}</MenuItem>
      </form>
    </Menu>
  );

  return (
    <div className="min-h-dvh md:pl-[var(--sidebar-w)]" style={{ "--sidebar-w": collapsed ? "4.5rem" : "16rem" } as React.CSSProperties}>
      {/* Desktop sidebar: full or icons only */}
      <aside className="fixed inset-y-0 left-0 z-30 hidden w-[var(--sidebar-w)] flex-col overflow-y-auto overflow-x-hidden border-r border-border bg-surface transition-[width] duration-200 md:flex">
        <div className={`flex items-center pb-3 pt-4 ${collapsed ? "justify-center px-2" : "px-5"}`}>
          {collapsed ? (
            <Link href={mentor ? "/teacher" : "/student"} title={labels.app} className="flex h-8 w-8 items-center justify-center rounded-[9px] bg-accent text-sm font-bold text-accent-text">Φ</Link>
          ) : brand}
        </div>
        {switcher && (collapsed ? (
          <div className="flex justify-center pb-3">
            <button type="button" className="icon-btn" onClick={toggleNav} title={labels.program} aria-label={labels.program}><Layers size={19} /></button>
          </div>
        ) : <div className="px-3 pb-3">{switcher}</div>)}
        {nav(undefined, collapsed)}
      </aside>

      {/* Phone drawer (mentor) */}
      {drawer && (
        <div className="fixed inset-0 z-[55] md:hidden">
          <div className="anim-fade absolute inset-0 bg-[var(--overlay)]" onClick={() => setDrawer(false)} aria-hidden />
          <aside className="anim-left absolute inset-y-0 left-0 flex w-[82%] max-w-xs flex-col overflow-y-auto bg-surface shadow-[var(--shadow)]">
            <div className="flex items-center justify-between px-4 py-3">
              {brand}
              <button type="button" className="icon-btn" onClick={() => setDrawer(false)} aria-label={labels.close}><X size={20} /></button>
            </div>
            {nav(() => setDrawer(false))}
          </aside>
        </div>
      )}

      {/* Top bar */}
      <header className="sticky top-0 z-20 flex h-14 items-center gap-1 border-b border-border bg-[color-mix(in_srgb,var(--bg)_88%,transparent)] px-2 backdrop-blur md:h-16 md:px-6">
        {mentor && (
          <button type="button" className="icon-btn md:hidden" onClick={() => setDrawer(true)} aria-label={labels.menu}>
            <MenuIcon size={21} />
          </button>
        )}
        <button type="button" className="icon-btn -ml-2 mr-1 hidden md:inline-flex" onClick={toggleNav}
          aria-label={collapsed ? labels.expand : labels.collapse} title={collapsed ? labels.expand : labels.collapse}>
          {collapsed ? <PanelLeftOpen size={20} /> : <PanelLeftClose size={20} />}
        </button>
        <div className="min-w-0 flex-1 md:hidden">{mentor ? mobileSwitcher : <div className="pl-2">{brand}</div>}</div>

        {mentor && (
          <button type="button" onClick={() => setPaletteOpen(true)}
            className="hidden h-10 w-full max-w-sm items-center gap-2 rounded-[var(--radius-control)] border border-border bg-surface px-3 text-sm text-muted hover:border-muted md:flex">
            <Search size={16} /><span className="flex-1 text-left">{labels.search}</span>
            <kbd className="rounded border border-border px-1.5 text-[11px]">Ctrl K</kbd>
          </button>
        )}
        <div className="hidden flex-1 md:block" />

        {mentor && (
          <>
            <button type="button" className="icon-btn md:hidden" onClick={() => setPaletteOpen(true)} aria-label={labels.search}><Search size={20} /></button>
            <div className="hidden items-center gap-1 md:flex">
              <LangSwitch lang={lang} />
              <ThemeToggle label={labels.theme} />
            </div>
          </>
        )}
        {!mentor && (
          <Link href="/student/notices" className="icon-btn relative" aria-label={labels.notifications} title={labels.notifications}>
            <Bell size={20} />
            {bellCount > 0 && (
              <span className="absolute right-1.5 top-1.5 flex h-[18px] min-w-[18px] items-center justify-center rounded-full bg-danger px-1 text-[11px] font-semibold text-white">
                {bellCount > 9 ? "9+" : bellCount}
              </span>
            )}
          </Link>
        )}
        {profileMenu}
      </header>

      <main className="mx-auto w-full max-w-6xl px-4 pb-28 pt-5 md:px-8 md:pb-12 md:pt-7">{children}</main>

      {/* Phone tab bar */}
      <nav className="safe-bottom fixed inset-x-0 bottom-0 z-30 flex border-t border-border bg-surface md:hidden">
        {tabs.map((tb) =>
          "more" in tb ? (
            <button key="more" type="button" onClick={() => setDrawer(true)}
              className="flex min-h-[56px] flex-1 flex-col items-center justify-center gap-0.5 text-[11px] text-muted">
              <ICONS.more size={21} /><span>{tb.label}</span>
            </button>
          ) : (
            <TabLink key={tb.href} href={tb.href} label={tb.label} icon={tb.icon} active={isActive(path, tb)} />
          ),
        )}
      </nav>

      {mentor && (
        <CommandPalette items={palette} open={paletteOpen} setOpen={setPaletteOpen}
          placeholder={labels.searchPh} empty={labels.noResults} />
      )}
    </div>
  );
}
