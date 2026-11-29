import { createClient } from "@/lib/supabase/server";

type Topic = { id: string; position: number; name_bn: string; name_en: string };
type Chapter = { id: string; number: number; name_bn: string; name_en: string; topics: Topic[] };
type Subject = { id: string; code: string; name_bn: string; position: number; chapters: Chapter[] };

export default async function SyllabusPage() {
  const supabase = await createClient();
  const { data } = await supabase
    .from("subjects")
    .select("id, code, name_bn, position, chapters(id, number, name_bn, name_en, topics(id, position, name_bn, name_en))")
    .order("position");

  const subjects = (data ?? []) as Subject[];

  return (
    <div className="space-y-6">
      <div>
        <h1 className="text-2xl font-semibold">সিলেবাস ম্যাপ</h1>
        <p className="text-sm text-muted">
          খসড়া: অধ্যায় ও প্রধান টপিক। সূত্র, টাইপ, টিক আর ব্যক্তিগত নোট এখানেই যোগ হবে।
        </p>
      </div>
      {subjects.map((s) => (
        <section key={s.id} className="space-y-3">
          <h2 className="text-lg font-semibold">{s.name_bn}</h2>
          {[...s.chapters].sort((a, b) => a.number - b.number).map((c) => (
            <details key={c.id} className="card p-4">
              <summary className="cursor-pointer">
                <span className="font-medium">{c.number}. {c.name_bn}</span>
                <span className="ml-2 text-xs text-muted">{c.name_en} · {c.topics.length} টপিক</span>
              </summary>
              <ol className="mt-3 space-y-1 pl-5 text-sm">
                {[...c.topics].sort((a, b) => a.position - b.position).map((t) => (
                  <li key={t.id} className="list-decimal">
                    {t.name_bn} <span className="text-xs text-muted">· {t.name_en}</span>
                  </li>
                ))}
              </ol>
            </details>
          ))}
        </section>
      ))}
    </div>
  );
}
