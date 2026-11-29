"use client";

import { useActionState } from "react";
import { createTeacher } from "./actions";

export default function SetupForm() {
  const [state, action, pending] = useActionState(createTeacher, undefined);
  return (
    <form action={action} className="card w-full max-w-sm space-y-4 p-6">
      <div>
        <h1 className="text-xl font-semibold">প্রথমবারের সেটআপ</h1>
        <p className="text-sm text-muted">শিক্ষকের অ্যাকাউন্ট তৈরি করুন। এটা একবারই করা যায়।</p>
      </div>
      <div>
        <label className="label">সেটআপ কোড</label>
        <input name="setup_code" className="input" required />
      </div>
      <div>
        <label className="label">আপনার নাম</label>
        <input name="full_name" className="input" required />
      </div>
      <div>
        <label className="label">Username</label>
        <input name="username" className="input" autoCapitalize="none" required />
      </div>
      <div>
        <label className="label">পাসওয়ার্ড (অন্তত ৮ অক্ষর)</label>
        <input name="password" type="password" className="input" minLength={8} required />
      </div>
      {state?.error && <p className="text-sm text-danger">{state.error}</p>}
      <button className="btn w-full" disabled={pending}>{pending ? "তৈরি হচ্ছে…" : "অ্যাকাউন্ট তৈরি করুন"}</button>
    </form>
  );
}
