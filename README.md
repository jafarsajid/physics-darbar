# Physics Darbar

শিক্ষকের নিজস্ব পোর্টাল: শিক্ষার্থী ও ব্যাচ, সিলেবাস ম্যাপ, প্রশ্ন ব্যাংক, কুইজ/এক্সাম, দুর্বলতার রিপোর্ট, AI দিয়ে প্রশ্ন বানানো।
পুরো পরিকল্পনা: [PLAN.md](PLAN.md)

## চালু করার ধাপ (একবারই)

### ১. Supabase (ডেটাবেস + লগইন)
1. https://supabase.com → **Sign in with GitHub** → **New project**
   - Region: **Singapore** (বাংলাদেশের সবচেয়ে কাছে)
   - Database password: শক্ত একটা পাসওয়ার্ড দিন, কোথাও লিখে রাখুন
2. প্রজেক্ট তৈরি হলে বাম পাশে **SQL Editor** → **New query**
3. `supabase/migrations/` ফোল্ডারের ফাইলগুলো **ক্রমানুসারে** (0001, 0002, 0003…) একটা একটা করে পেস্ট করে **Run**
4. **Project Settings → API** থেকে তিনটা জিনিস কপি করুন:
   - Project URL
   - `anon` `public` key
   - `service_role` key (**গোপন** — কাউকে দেবেন না, চ্যাটেও না)

### ২. Vercel (সাইট চালানো)
1. https://vercel.com → **Continue with GitHub**
2. **Add New → Project** → `physics-darbar` রিপো বেছে **Import**
3. **Environment Variables**-এ এগুলো বসান:

| নাম | মান |
|---|---|
| `NEXT_PUBLIC_SUPABASE_URL` | Supabase-এর Project URL |
| `NEXT_PUBLIC_SUPABASE_ANON_KEY` | `anon` key |
| `SUPABASE_SERVICE_ROLE_KEY` | `service_role` key |
| `SETUP_CODE` | নিজের বানানো যেকোনো গোপন শব্দ |

4. **Deploy**

### ৩. শিক্ষকের অ্যাকাউন্ট
সাইটের লিংকের শেষে `/setup` লিখে যান (যেমন `physics-darbar.vercel.app/setup`)।
সেটআপ কোড, নাম, username আর পাসওয়ার্ড দিন। এই পেজ একবারই কাজ করে।

### ৪. শিক্ষার্থী
টিচার প্যানেল → **শিক্ষার্থী ও ব্যাচ** → প্রতি লাইনে `নাম, username` লিখে একসাথে অনেকজনের অ্যাকাউন্ট।
তৈরি হওয়া পাসওয়ার্ড কপি করে WhatsApp-এ পাঠান। প্রথম লগইনে শিক্ষার্থী নিজের পাসওয়ার্ড বেছে নেবে।

## ডেভেলপারদের জন্য

```bash
cp .env.example .env.local   # মান বসান
npm install
npm run dev
```

- Next.js 15 (App Router) + TypeScript + Tailwind v4
- Supabase: Postgres + Auth + RLS। শিক্ষার্থীরা কখনো `questions` / `question_keys` সরাসরি পড়তে পারে না — কুইজ সার্ভার থেকে পরিবেশন ও মূল্যায়ন হয়।
- username লগইন: ভেতরে `username@users.physics-darbar.invalid` ইমেইলে রূপান্তর (`src/lib/config.ts`)।
- নতুন বিষয় (যেমন রসায়ন) = `subjects` + `chapters`-এ নতুন সারি, কোড বদলাতে হয় না।
