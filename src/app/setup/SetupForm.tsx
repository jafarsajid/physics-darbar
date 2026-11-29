"use client";

import { useActionState } from "react";
import { createTeacher } from "./actions";
import { translator, type Lang } from "@/lib/i18n/dict";

export default function SetupForm({ lang }: { lang: Lang }) {
  const t = translator(lang);
  const [state, action, pending] = useActionState(createTeacher, undefined);
  return (
    <form action={action} className="card w-full max-w-sm space-y-4 p-6">
      <div>
        <h1 className="text-xl font-semibold">{t("setup.title")}</h1>
        <p className="text-sm text-muted">{t("setup.sub")}</p>
      </div>
      <div>
        <label className="label">{t("setup.code")}</label>
        <input name="setup_code" className="input" required />
      </div>
      <div>
        <label className="label">{t("setup.name")}</label>
        <input name="full_name" className="input" required />
      </div>
      <div>
        <label className="label">Username</label>
        <input name="username" className="input" autoCapitalize="none" required />
      </div>
      <div>
        <label className="label">{t("setup.password")}</label>
        <input name="password" type="password" className="input" minLength={8} required />
      </div>
      {state?.error && <p className="text-sm text-danger">{state.error}</p>}
      <button className="btn w-full" disabled={pending}>{pending ? t("setup.creating") : t("setup.submit")}</button>
    </form>
  );
}
