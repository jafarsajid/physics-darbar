import Link from "next/link";
import ThemeToggle from "./ThemeToggle";

export type NavItem = { href: string; label: string; soon?: boolean };

/** Shared app frame: sidebar on desktop, scrollable top bar on phones. */
export default function Shell({
  title, user, nav, children,
}: { title: string; user: string; nav: NavItem[]; children: React.ReactNode }) {
  return (
    <div className="min-h-screen md:flex">
      <aside className="border-b border-border bg-surface md:min-h-screen md:w-60 md:border-b-0 md:border-r">
        <div className="flex items-center justify-between px-4 py-4">
          <div>
            <div className="font-semibold">Physics Darbar</div>
            <div className="text-xs text-muted">{title} · {user}</div>
          </div>
        </div>
        <nav className="flex gap-1 overflow-x-auto px-2 pb-3 md:flex-col md:overflow-visible">
          {nav.map((n) => (
            <Link key={n.href} href={n.href}
              className="whitespace-nowrap rounded-lg px-3 py-2 text-sm hover:bg-surface-2">
              {n.label}{n.soon && <span className="ml-1 text-xs text-muted">· শীঘ্রই</span>}
            </Link>
          ))}
        </nav>
        <div className="hidden gap-2 px-4 pb-4 md:flex">
          <ThemeToggle />
          <form action="/auth/signout" method="post"><button className="btn-ghost text-sm">লগআউট</button></form>
        </div>
      </aside>
      <main className="flex-1 px-4 py-6 md:px-8">
        <div className="mb-4 flex justify-end gap-2 md:hidden">
          <ThemeToggle />
          <form action="/auth/signout" method="post"><button className="btn-ghost text-sm">লগআউট</button></form>
        </div>
        {children}
      </main>
    </div>
  );
}
