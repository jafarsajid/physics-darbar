import { Hammer } from "lucide-react";
import { EmptyState } from "@/components/ui/basics";
import { getT } from "@/lib/i18n/server";

export default async function ComingSoon() {
  const { t } = await getT();
  return (
    <EmptyState icon={<Hammer size={26} />} title={t("common.soonTitle")} body={t("common.soonBody")}
      action={{ href: "/teacher", label: t("empty.soonAction") }} />
  );
}
