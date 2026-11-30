import Link from "next/link";
import { ChevronRight, ClipboardCheck, Images } from "lucide-react";
import { createClient } from "@/lib/supabase/server";
import { getT } from "@/lib/i18n/server";
import { fmtDate, num } from "@/lib/i18n/dict";
import { EmptyState, Meta, PageHeader } from "@/components/ui/basics";

type Row = {
  id: string; submitted_at: string; graded_at: string | null; score: number | null; max_score: number | null;
  profiles: { full_name: string; username: string } | { full_name: string; username: string }[] | null;
  quizzes: { title: string } | { title: string }[] | null;
  attempt_pages: { count: number }[];
};
const one = <T,>(x: T | T[] | null) => (Array.isArray(x) ? x[0] : x);

/** Scripts to mark: oldest waiting first, then the recently marked ones. */
export default async function GradeList() {
  const supabase = await createClient();
  const [{ lang, t }, { data: waiting }, { data: done }] = await Promise.all([
    getT(),
    supabase.from("attempts").select("id, submitted_at, graded_at, score, max_score, profiles(full_name, username), quizzes(title), attempt_pages(count)")
      .eq("needs_grading", true).is("graded_at", null).not("submitted_at", "is", null).order("submitted_at"),
    supabase.from("attempts").select("id, submitted_at, graded_at, score, max_score, profiles(full_name, username), quizzes(title), attempt_pages(count)")
      .eq("needs_grading", true).not("graded_at", "is", null).order("graded_at", { ascending: false }).limit(40),
  ]);

  const row = (a: Row, pending: boolean) => {
    const p = one(a.profiles);
    return (
      <li key={a.id}>
        <Link href={`/teacher/grade/${a.id}`} className="flex items-center gap-3 px-4 py-3 hover:bg-surface-2">
          <div className="min-w-0 flex-1">
            <div className="font-medium">{p?.full_name} <span className="t-small text-muted">@{p?.username}</span></div>
            <div className="t-small flex flex-wrap gap-x-3 text-muted">
              <span>{one(a.quizzes)?.title}</span>
              <Meta icon={Images} label={t("ex.pages")}>{num(a.attempt_pages?.[0]?.count ?? 0, lang)}</Meta>
              <span>{fmtDate(pending ? a.submitted_at : a.graded_at, lang)}</span>
            </div>
          </div>
          {!pending && <span className="num">{num(a.score ?? 0, lang)}/{num(a.max_score ?? 0, lang)}</span>}
          <ChevronRight size={18} className="text-muted" />
        </Link>
      </li>
    );
  };

  return (
    <div>
      <PageHeader title={t("gr.title")} />
      {(waiting ?? []).length === 0 ? (
        <EmptyState icon={<ClipboardCheck size={24} />} title={t("gr.none")} />
      ) : (
        <>
          <h2 className="t-section mb-2">{t("gr.waiting")} · {num(waiting!.length, lang)}</h2>
          <ul className="card mb-6 divide-y divide-border">{(waiting as Row[]).map((a) => row(a, true))}</ul>
        </>
      )}
      {(done ?? []).length > 0 && (
        <>
          <h2 className="t-section mb-2 mt-6">{t("gr.done")}</h2>
          <ul className="card divide-y divide-border">{(done as Row[]).map((a) => row(a, false))}</ul>
        </>
      )}
    </div>
  );
}
