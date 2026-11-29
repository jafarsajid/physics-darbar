"use client";

import { useActionState } from "react";
import { changePassword } from "./actions";
import { translator, type Lang } from "@/lib/i18n/dict";

export default function ChangePasswordForm({ lang }: { lang: Lang }) {
  const t = translator(lang);
  const [state, action, pending] = useActionState(changePassword, undefined);
  return (
    <main className="flex min-h-screen items-center justify-center px-5">
      <form action={action} className="card w-full max-w-sm space-y-4 p-6">
        <div>
          <h1 className="text-xl font-semibold">{t("pw.title")}</h1>
          <p className="text-sm text-muted">{t("pw.sub")}</p>
        </div>
        <div>
          <label className="label">{t("pw.new")}</label>
          <input name="password" type="password" className="input" minLength={6} required autoComplete="new-password" />
        </div>
        <div>
          <label className="label">{t("pw.again")}</label>
          <input name="confirm" type="password" className="input" minLength={6} required autoComplete="new-password" />
        </div>
        {state?.error && <p className="text-sm text-danger">{state.error}</p>}
        <button className="btn w-full" disabled={pending}>{pending ? t("common.saving") : t("common.save")}</button>
      </form>
    </main>
  );
}
