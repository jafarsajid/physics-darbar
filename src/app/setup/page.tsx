import { redirect } from "next/navigation";
import { teacherExists } from "./actions";
import SetupForm from "./SetupForm";
import { getLang } from "@/lib/i18n/server";

export const dynamic = "force-dynamic";

export default async function SetupPage() {
  if (await teacherExists()) redirect("/");
  return (
    <main className="flex min-h-screen items-center justify-center px-5">
      <SetupForm lang={await getLang()} />
    </main>
  );
}
