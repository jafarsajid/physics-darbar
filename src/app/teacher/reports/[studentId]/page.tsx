import Link from "next/link";
import { notFound } from "next/navigation";
import { ArrowLeft } from "lucide-react";
import { createClient } from "@/lib/supabase/server";
import { getT } from "@/lib/i18n/server";
import { buildReport } from "@/lib/reports";
import { PageHeader } from "@/components/ui/basics";
import StudentReportView from "@/components/charts/StudentReportView";

export default async function StudentReport({ params, searchParams }: {
  params: Promise<{ studentId: string }>; searchParams: Promise<{ days?: string; subject?: string }>;
}) {
  const { studentId } = await params;
  const sp = await searchParams;
  const supabase = await createClient();
  const [{ lang, t }, { data: p }] = await Promise.all([
    getT(), supabase.from("profiles").select("id, full_name, username").eq("id", studentId).single(),
  ]);
  if (!p) notFound();
  const days = sp.days === "7" ? 7 : sp.days === "30" ? 30 : null;
  const r = await buildReport({ programId: null, batchId: null, studentId, subjectId: sp.subject ?? null, days, lang });
  const q = (patch: { days?: string; subject?: string }) => {
    const s = new URLSearchParams(); const n = { days: sp.days, subject: r.subjectId ?? undefined, ...patch };
    Object.entries(n).forEach(([k, v]) => { if (v) s.set(k, v); });
    return `/teacher/reports/${studentId}${s.size ? `?${s}` : ""}`;
  };

  return (
    <div>
      <Link href="/teacher/reports" className="t-small mb-2 inline-flex items-center gap-1 text-muted hover:text-text"><ArrowLeft size={14} />{t("rp.back")}</Link>
      <PageHeader title={p.full_name} description={<span className="num">@{p.username}</span>} />
      <div className="no-scrollbar -mx-4 mb-5 flex gap-2 overflow-x-auto px-4 md:mx-0 md:px-0">
        {([["7", t("rp.d7")], ["30", t("rp.d30")], [undefined, t("rp.all")]] as const).map(([v, l]) => (
          <Link key={l} href={q({ days: v })} className="chip" data-active={sp.days === v}>{l}</Link>
        ))}
        {r.subjects.length > 1 && <span className="mx-1 h-6 w-px flex-none bg-border" />}
        {r.subjects.length > 1 && r.subjects.map((s) => <Link key={s.id} href={q({ subject: s.id })} className="chip" data-active={r.subjectId === s.id}>{s.name}</Link>)}
      </div>
      <StudentReportView r={r} lang={lang} studentId={studentId} mentor />
    </div>
  );
}
