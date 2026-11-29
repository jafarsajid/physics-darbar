import { redirect } from "next/navigation";
import { teacherExists } from "./actions";
import SetupForm from "./SetupForm";

export const dynamic = "force-dynamic";

export default async function SetupPage() {
  if (await teacherExists()) redirect("/login");
  return (
    <main className="flex min-h-screen items-center justify-center px-5">
      <SetupForm />
    </main>
  );
}
