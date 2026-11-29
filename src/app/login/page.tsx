"use client";

import { useActionState } from "react";
import { login } from "./actions";

export default function LoginPage() {
  const [state, action, pending] = useActionState(login, undefined);

  return (
    <main className="flex min-h-screen items-center justify-center px-5">
      <form action={action} className="card w-full max-w-sm space-y-4 p-6">
        <div>
          <h1 className="text-xl font-semibold">Physics Darbar</h1>
          <p className="text-sm text-muted">লগইন করুন</p>
        </div>
        <div>
          <label className="label" htmlFor="username">Username</label>
          <input id="username" name="username" className="input" autoComplete="username"
                 autoCapitalize="none" required />
        </div>
        <div>
          <label className="label" htmlFor="password">পাসওয়ার্ড</label>
          <input id="password" name="password" type="password" className="input"
                 autoComplete="current-password" required />
        </div>
        {state?.error && <p className="text-sm text-danger">{state.error}</p>}
        <button className="btn w-full" disabled={pending}>{pending ? "অপেক্ষা করুন…" : "লগইন"}</button>
        <p className="text-xs text-muted">পাসওয়ার্ড ভুলে গেলে শিক্ষককে জানান।</p>
      </form>
    </main>
  );
}
