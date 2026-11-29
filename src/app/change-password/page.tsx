"use client";

import { useActionState } from "react";
import { changePassword } from "./actions";

export default function ChangePasswordPage() {
  const [state, action, pending] = useActionState(changePassword, undefined);
  return (
    <main className="flex min-h-screen items-center justify-center px-5">
      <form action={action} className="card w-full max-w-sm space-y-4 p-6">
        <div>
          <h1 className="text-xl font-semibold">নতুন পাসওয়ার্ড দিন</h1>
          <p className="text-sm text-muted">প্রথমবার লগইনের পর নিজের পাসওয়ার্ড বেছে নিন। এটা শুধু আপনি জানবেন।</p>
        </div>
        <div>
          <label className="label">নতুন পাসওয়ার্ড</label>
          <input name="password" type="password" className="input" minLength={6} required autoComplete="new-password" />
        </div>
        <div>
          <label className="label">আবার লিখুন</label>
          <input name="confirm" type="password" className="input" minLength={6} required autoComplete="new-password" />
        </div>
        {state?.error && <p className="text-sm text-danger">{state.error}</p>}
        <button className="btn w-full" disabled={pending}>{pending ? "সেভ হচ্ছে…" : "সেভ করুন"}</button>
      </form>
    </main>
  );
}
