import { redirect } from "next/navigation";

// The login form lives on the front page now.
export default function LoginPage() {
  redirect("/");
}
