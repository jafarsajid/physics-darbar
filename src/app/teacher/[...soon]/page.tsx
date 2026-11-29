import { getT } from "@/lib/i18n/server";

export default async function ComingSoon() {
  const { t } = await getT();
  return (
    <div className="card p-6">
      <h1 className="text-lg font-semibold">{t("common.soonTitle")}</h1>
      <p className="mt-1 text-sm text-muted">{t("common.soonBody")}</p>
    </div>
  );
}
