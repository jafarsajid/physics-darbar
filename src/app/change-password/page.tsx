import { getLang } from "@/lib/i18n/server";
import ChangePasswordForm from "./ChangePasswordForm";

export default async function ChangePasswordPage() {
  return <ChangePasswordForm lang={await getLang()} />;
}
