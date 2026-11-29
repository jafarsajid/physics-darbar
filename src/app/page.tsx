import { redirect } from "next/navigation";
import { getProfile } from "@/lib/auth";
import { getT } from "@/lib/i18n/server";
import PhysicsBackdrop from "@/components/PhysicsBackdrop";
import LangSwitch from "@/components/LangSwitch";
import ThemeToggle from "@/components/ThemeToggle";
import LoginForm from "./login/LoginForm";

// Front page = login. (Portfolio / branding will be added here later.)
export default async function Home() {
  const profile = await getProfile().catch(() => null);
  if (profile?.is_active) {
    if (profile.must_change_password) redirect("/change-password");
    redirect(profile.role === "teacher" ? "/teacher" : "/student");
  }
  const { lang, t } = await getT();

  return (
    <main className="relative flex min-h-screen flex-col overflow-hidden">
      <PhysicsBackdrop />
      <header className="relative z-10 flex items-center justify-between px-5 py-4">
        <span className="text-lg font-semibold">{t("app.name")}</span>
        <div className="flex items-center gap-2">
          <LangSwitch lang={lang} />
          <ThemeToggle label={t("common.theme")} />
        </div>
      </header>
      <section className="relative z-10 flex flex-1 flex-col items-center justify-center gap-6 px-5 pb-16">
        <p className="max-w-md text-center text-lg text-muted">{t("login.tagline")}</p>
        <LoginForm lang={lang} />
      </section>
    </main>
  );
}
