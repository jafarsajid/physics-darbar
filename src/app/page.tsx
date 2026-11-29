import Link from "next/link";
import { redirect } from "next/navigation";
import { getProfile } from "@/lib/auth";

// Landing page. Branding / portfolio slots are intentionally empty for now.
export default async function Home() {
  const profile = await getProfile().catch(() => null);
  if (profile?.is_active) redirect(profile.role === "teacher" ? "/teacher" : "/student");

  return (
    <main className="mx-auto flex min-h-screen max-w-3xl flex-col px-5">
      <header className="flex items-center justify-between py-5">
        <span className="text-lg font-semibold">Physics Darbar</span>
        <Link href="/login" className="btn">লগইন</Link>
      </header>

      <section className="flex flex-1 flex-col justify-center gap-5 pb-24">
        <h1 className="text-3xl font-bold leading-tight sm:text-4xl">
          বাস্তব উদাহরণ থেকে ধারণা,<br />ধারণা থেকে টাইপ, টাইপ থেকে দক্ষতা।
        </h1>
        <p className="max-w-xl text-muted">
          HSC, ইঞ্জিনিয়ারিং ও ক-ইউনিট ভর্তি, আর CSCA-র শিক্ষার্থীদের জন্য প্র্যাকটিস, এক্সাম আর অগ্রগতির হিসাব এক জায়গায়।
        </p>
        <div className="flex gap-3">
          <Link href="/login" className="btn">শিক্ষার্থী লগইন</Link>
        </div>
        {/* TODO(later): portfolio, tracks, live demo quiz, contact */}
      </section>
    </main>
  );
}
