import type { ShellLabels } from "@/components/shell/AppShell";
import type { Key } from "@/lib/i18n/dict";

export function shellLabels(t: (k: Key) => string): ShellLabels {
  return {
    app: t("app.name"), soon: t("common.soon"), search: t("shell.search"), searchPh: t("shell.searchPh"),
    noResults: t("shell.noResults"), menu: t("shell.menu"), close: t("shell.close"), profile: t("shell.profile"),
    logout: t("common.logout"), changePassword: t("shell.changePassword"), themeDark: t("shell.themeDark"),
    themeLight: t("shell.themeLight"), theme: t("common.theme"), notifications: t("shell.notifications"),
    collapse: t("shell.collapse"), expand: t("shell.expand"), program: t("ps.choose"),
  };
}
