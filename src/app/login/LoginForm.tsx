"use client";

import { useActionState, useState } from "react";
import { translator, type Lang } from "@/lib/i18n/dict";
import { login } from "./actions";

export default function LoginForm({ lang }: { lang: Lang }) {
  const t = translator(lang);
  const [state, action, pending] = useActionState(login, undefined);
  const [mode, setMode] = useState<"student" | "mentor">("student");

  return (
    <form action={action} className="card w-full max-w-sm space-y-4 p-6 shadow-2xl backdrop-blur">
      <input type="hidden" name="lang" value={lang} />
      <input type="hidden" name="mode" value={mode} />
      <div>
        <h1 className="text-xl font-semibold">{mode === "student" ? t("login.student") : t("login.teacher")}</h1>
      </div>
      <div>
        <label className="label" htmlFor="username">{t("login.username")}</label>
        <input id="username" name="username" className="input" autoComplete="username" autoCapitalize="none" required />
      </div>
      <div>
        <label className="label" htmlFor="password">{t("login.password")}</label>
        <input id="password" name="password" type="password" className="input" autoComplete="current-password" required />
      </div>
      {state?.error && <p className="text-sm text-danger">{state.error}</p>}
      <button className="btn w-full" disabled={pending}>{pending ? t("common.wait") : t("login.submit")}</button>
      {mode === "student" && <p className="text-xs text-muted">{t("login.forgot")}</p>}
      <div className="border-t border-border pt-3 text-center">
        <button type="button" className="text-sm text-muted hover:text-accent"
          onClick={() => setMode(mode === "student" ? "mentor" : "student")}>
          {mode === "student" ? t("login.areTeacher") : t("login.areStudent")}
        </button>
      </div>
    </form>
  );
}
