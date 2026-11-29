# Physics Darbar

শিক্ষকের নিজস্ব প্ল্যাটফর্ম: শিক্ষার্থী ও ব্যাচ, প্রশ্ন ব্যাংক, কুইজ / এক্সাম / প্র্যাকটিস, সিলেবাস ম্যাপ, দুর্বলতার রিপোর্ট।
পুরো পরিকল্পনা: [PLAN.md](PLAN.md)

## চালু করার ধাপ (একবারই)

### ১. Supabase (ডেটাবেস + লগইন)
1. https://supabase.com → **Start your project** → GitHub দিয়ে লগইন।
2. **New project** → নাম `physics-darbar`, Region **Singapore** (বাংলাদেশের সবচেয়ে কাছে), একটা ডেটাবেস পাসওয়ার্ড দিন (কোথাও লিখে রাখুন)।
3. প্রজেক্ট তৈরি হলে বাম দিকে **SQL Editor** → **New query**। নিচের ফাইলগুলো **ক্রমানুসারে** খুলে, পুরো লেখা কপি করে পেস্ট করে **Run** চাপুন:
   - `supabase/migrations/0001_schema.sql`
   - `supabase/migrations/0002_seed_syllabus.sql`
   - `supabase/migrations/0003_subjects.sql`
4. **Project Settings → API** থেকে তিনটা জিনিস লাগবে: `Project URL`, `anon public` key, `service_role` key।
   ⚠️ `service_role` key কাউকে দেবেন না, চ্যাটে বা কোডে পেস্ট করবেন না।

### ২. Vercel (সাইট চালানো)
1. https://vercel.com → GitHub দিয়ে লগইন → **Add New → Project** → `physics-darbar` রিপো **Import**।
2. **Environment Variables**-এ এগুলো বসান:

| নাম | মান |
|---|---|
| `NEXT_PUBLIC_SUPABASE_URL` | Supabase-এর Project URL |
| `NEXT_PUBLIC_SUPABASE_ANON_KEY` | anon public key |
| `SUPABASE_SERVICE_ROLE_KEY` | service_role key |
| `SETUP_CODE` | নিজের বানানো যেকোনো গোপন শব্দ (শিক্ষক অ্যাকাউন্ট খুলতে একবার লাগবে) |

3. **Deploy** চাপুন। ১–২ মিনিট পরে একটা লিংক পাবেন, যেমন `physics-darbar.vercel.app`।

### ৩. শিক্ষক অ্যাকাউন্ট
লিংকের শেষে `/setup` লিখে খুলুন (যেমন `physics-darbar.vercel.app/setup`) → সেটআপ কোড, নাম, username, পাসওয়ার্ড দিন।
এটা একবারই কাজ করে; শিক্ষক অ্যাকাউন্ট তৈরি হলে পেজটা বন্ধ হয়ে যায়।

## যা যা কাজ করছে
- username দিয়ে লগইন, প্রথম লগইনে শিক্ষার্থী নিজের পাসওয়ার্ড বদলায়
- শিক্ষার্থীর অ্যাকাউন্ট একজন বা একসাথে অনেকজন, অস্থায়ী পাসওয়ার্ড, রিসেট, নিষ্ক্রিয় করা
- ব্যাচ (HSC / ভর্তি / CSCA, বাংলা / English, প্রাইভেট)
- সিলেবাস ম্যাপ: ফিজিক্স ১ম ও ২য় পত্র (২১ অধ্যায়, ১২০ টপিক), উচ্চতর গণিত ১ম ও ২য় পত্র, ICT
- প্রশ্ন ব্যাংক: MCQ, সমীকরণ ($...$), লাইভ প্রিভিউ, মান / নতুনত্ব / কঠিনতা / ভাষা / উৎস
- কুইজ রেসিপি (যেমন ৭ বোর্ড + ৩ ভর্তি), ব্যাচ বা একজনকে অ্যাসাইন, টাইমার, সার্ভারে গ্রেডিং
- প্র্যাকটিস মোড: উত্তর দিলেই সঙ্গে সঙ্গে সঠিক উত্তর ও ব্যাখ্যা
- কুইজ / এক্সাম: জমা দেওয়ার পর নম্বর, সঠিক উত্তর ও ব্যাখ্যা (ভুলগুলো আগে)

## ডেভেলপমেন্ট
```bash
cp .env.example .env.local   # মান বসান
npm install
npm run dev
```
