import "server-only";
import { createClient } from "@/lib/supabase/server";
import { getSyllabus } from "@/lib/syllabus";
import { pick, type Lang } from "@/lib/i18n/dict";

/**
 * Reports are computed here from attempts + answers (no extra tables).
 * RLS decides what the caller sees: the mentor everything, a student only himself.
 */

export const MIN_N = 8;            // answers on a topic before we call it weak (decision log §2.6)
export const RUSH_MS = 15_000;     // a wrong answer faster than this counts as "rushed", slower as a concept gap
export const WEAK = 0.5;           // accuracy below this = weak

export type Acc = { c: number; n: number };
const acc = (a: Acc) => (a.n ? a.c / a.n : null);
const add = (m: Map<string, Acc>, k: string, ok: boolean) => {
  const v = m.get(k) ?? { c: 0, n: 0 };
  v.n++; if (ok) v.c++;
  m.set(k, v);
};

export type ReportScope = {
  programId: string | null; batchId: string | null; studentId: string | null;
  programIds?: string[] | null;            // a whole category (Academic / Admission / Scholarship) when no single program
  subjectId: string | null; days: number | null; lang: Lang;
};

export type StudentRow = {
  id: string; name: string; username: string;
  attempts: number; avgPct: number | null; answered: number; accuracy: number | null;
  lastActive: string | null; trend: number | null;          // last 3 attempts minus the 3 before, in % points
  assigned: number; submitted: number; pending: number; missed: number;
  weakest: { label: string; acc: number } | null;
  practice: number; practiceAcc: number | null;          // self-practice + mock answers (engine questions)
  openMistakes: number;                                  // cards still in the mistake notebook
};
export type TopicRow = { id: string; name: string; chapter: string; c: number; n: number; acc: number; weakStudents: number; few: boolean; kind: "topic" | "chapter" };
export type QuestionStat = {
  id: string; body: string; chapter: string; c: number; n: number; acc: number;
  correct: string | null; topWrong: { text: string; count: number } | null;
};
export type Mistake = { qid: string; body: string; chosen: string | null; correct: string | null; at: string; chapter: string };
export type ChapterCol = { id: string; label: string; short: string };

function weekStart(d: Date) {
  const x = new Date(d.getTime() + 6 * 3600e3);             // Dhaka
  const day = (x.getUTCDay() + 1) % 7;                       // weeks start on Saturday
  x.setUTCHours(0, 0, 0, 0);
  x.setUTCDate(x.getUTCDate() - day);
  return x.toISOString().slice(0, 10);
}

export async function buildReport(scope: ReportScope) {
  const supabase = await createClient();
  const since = scope.days ? new Date(Date.now() - scope.days * 864e5).toISOString() : null;

  // ── who is in scope
  const [{ data: profiles }, { data: enr }, { data: members }, syllabus] = await Promise.all([
    supabase.from("profiles").select("id, full_name, username, is_active").eq("role", "student"),
    supabase.from("enrollments").select("student_id, program_id, subject_id"),
    supabase.from("batch_members").select("student_id, batch_id"),
    getSyllabus(),
  ]);
  let ids = (profiles ?? []).filter((p) => p.is_active).map((p) => p.id as string);
  if (scope.programId) { const s = new Set((enr ?? []).filter((e) => e.program_id === scope.programId).map((e) => e.student_id)); ids = ids.filter((i) => s.has(i)); }
  else if (scope.programIds) { const ps = new Set(scope.programIds); const s = new Set((enr ?? []).filter((e) => ps.has(e.program_id)).map((e) => e.student_id)); ids = ids.filter((i) => s.has(i)); }
  if (scope.batchId) { const s = new Set((members ?? []).filter((m) => m.batch_id === scope.batchId).map((m) => m.student_id)); ids = ids.filter((i) => s.has(i)); }
  if (scope.studentId) ids = ids.filter((i) => i === scope.studentId).length ? [scope.studentId] : (profiles ?? []).some((p) => p.id === scope.studentId) ? [scope.studentId] : [];
  const nameOf = new Map((profiles ?? []).map((p) => [p.id as string, { name: p.full_name as string, username: p.username as string }]));

  // ── syllabus lookups
  const chapterInfo = new Map<string, { subjectId: string; subject: string; number: number; name: string }>();
  const topicInfo = new Map<string, { chapterId: string; name: string }>();
  for (const s of syllabus) for (const c of s.chapters) {
    chapterInfo.set(c.id, { subjectId: s.id, subject: pick(s, "name", scope.lang), number: c.number, name: pick(c, "name", scope.lang) });
    for (const tp of c.topics) topicInfo.set(tp.id, { chapterId: c.id, name: pick(tp, "name", scope.lang) });
  }

  if (!ids.length) return empty(syllabus, scope);

  // ── attempts + answers
  let aq = supabase.from("attempts").select("id, student_id, assignment_id, quiz_id, score, max_score, started_at, submitted_at, quizzes(title)")
    .in("student_id", ids).not("submitted_at", "is", null).or("needs_grading.eq.false,graded_at.not.is.null").order("submitted_at");
  if (since) aq = aq.gte("submitted_at", since);
  let pq = supabase.from("practice_attempts").select("student_id, topic_id, is_correct, created_at, is_mock").in("student_id", ids).order("created_at").limit(20000);
  if (since) pq = pq.gte("created_at", since);
  const [{ data: attempts }, { data: assignments }, { data: practiceRows }, { data: cards }] = await Promise.all([
    aq,
    supabase.from("assignments").select("id, opens_at, due_at, target_batch_id, target_student_id").eq("kind", "quiz"),
    pq,
    supabase.from("mistake_cards").select("student_id").in("student_id", ids).eq("retired", false),
  ]);
  const attemptIds = (attempts ?? []).map((a) => a.id as string);
  type Ans = { attempt_id: string; question_id: string; chosen: string[] | null; is_correct: boolean | null; time_ms: number | null; answered_at: string; questions: { chapter_id: string | null; topic_id: string | null; standard: string } | null };
  const answers: Ans[] = [];
  for (let i = 0; i < attemptIds.length; i += 100) {
    const { data } = await supabase.from("answers").select("attempt_id, question_id, chosen, is_correct, time_ms, answered_at, questions(chapter_id, topic_id, standard)")
      .in("attempt_id", attemptIds.slice(i, i + 100));
    for (const r of data ?? []) if (r.is_correct !== null) answers.push({ ...r, questions: Array.isArray(r.questions) ? r.questions[0] : r.questions } as Ans);
  }
  const studentOfAttempt = new Map((attempts ?? []).map((a) => [a.id as string, a.student_id as string]));

  // ── subjects that actually have answers; pick the requested or the busiest
  const subjCount = new Map<string, number>();
  for (const a of answers) { const ch = a.questions?.chapter_id && chapterInfo.get(a.questions.chapter_id); if (ch) subjCount.set(ch.subjectId, (subjCount.get(ch.subjectId) ?? 0) + 1); }
  for (const p of practiceRows ?? []) { const ch = p.topic_id && chapterInfo.get(topicInfo.get(p.topic_id)?.chapterId ?? ""); if (ch) subjCount.set(ch.subjectId, (subjCount.get(ch.subjectId) ?? 0) + 1); }
  const subjects = [...subjCount.entries()].sort((a, b) => b[1] - a[1]).map(([id]) => ({ id, name: syllabus.find((s) => s.id === id) ? pick(syllabus.find((s) => s.id === id)!, "name", scope.lang) : "" }));
  const subjectId = scope.subjectId && subjCount.has(scope.subjectId) ? scope.subjectId : subjects[0]?.id ?? null;

  // ── aggregate
  const byStudentChapter = new Map<string, Map<string, Acc>>();
  const byStudentTopic = new Map<string, Map<string, Acc>>();
  const byTopic = new Map<string, Acc>();
  const byChapter = new Map<string, Acc>();
  const byStandard = new Map<string, Acc>();
  const byWeek = new Map<string, Acc>();
  const lastActive = new Map<string, string>();
  const byQuestion = new Map<string, Acc & { wrong: Map<string, number> }>();
  const wrongList: Ans[] = [];
  let total: Acc = { c: 0, n: 0 }, rushed = 0, concept = 0;
  const src = { quiz: { c: 0, n: 0 } as Acc, practice: { c: 0, n: 0 } as Acc, mock: { c: 0, n: 0 } as Acc };
  const practiceOf = new Map<string, Acc>();

  for (const a of answers) {
    const sid = studentOfAttempt.get(a.attempt_id); if (!sid) continue;
    const ok = !!a.is_correct;
    const ch = a.questions?.chapter_id ?? null, tp = a.questions?.topic_id ?? null;
    total = { c: total.c + (ok ? 1 : 0), n: total.n + 1 };
    src.quiz.n++; if (ok) src.quiz.c++;
    if (!ok) { if ((a.time_ms ?? 0) > 0 && (a.time_ms ?? 0) < RUSH_MS) rushed++; else concept++; }
    if (a.questions?.standard) add(byStandard, a.questions.standard, ok);
    const qs = byQuestion.get(a.question_id) ?? { c: 0, n: 0, wrong: new Map<string, number>() };
    qs.n++; if (ok) qs.c++;
    const pickd = a.chosen?.[0];
    if (!ok && pickd) qs.wrong.set(pickd, (qs.wrong.get(pickd) ?? 0) + 1);
    byQuestion.set(a.question_id, qs);
    if (!ok) wrongList.push(a);
    add(byWeek, weekStart(new Date(a.answered_at)), ok);
    if (ch) {
      if (!byStudentChapter.has(sid)) byStudentChapter.set(sid, new Map());
      add(byStudentChapter.get(sid)!, ch, ok);
      if (!subjectId || chapterInfo.get(ch)?.subjectId === subjectId) add(byChapter, ch, ok);
    }
    if (tp && (!subjectId || chapterInfo.get(topicInfo.get(tp)?.chapterId ?? "")?.subjectId === subjectId)) {
      add(byTopic, tp, ok);
      if (!byStudentTopic.has(sid)) byStudentTopic.set(sid, new Map());
      add(byStudentTopic.get(sid)!, tp, ok);
    }
  }
  for (const at of attempts ?? []) {
    const prev = lastActive.get(at.student_id); if (!prev || at.submitted_at > prev) lastActive.set(at.student_id, at.submitted_at);
  }
  // self-practice and mock answers count toward weak areas, the heatmap and the trend too
  for (const p of practiceRows ?? []) {
    const sid = p.student_id as string, ok = !!p.is_correct, tp = p.topic_id as string | null;
    total = { c: total.c + (ok ? 1 : 0), n: total.n + 1 };
    const bucket = p.is_mock ? src.mock : src.practice;
    bucket.n++; if (ok) bucket.c++;
    add(practiceOf, sid, ok);
    add(byWeek, weekStart(new Date(p.created_at)), ok);
    const prev = lastActive.get(sid); if (!prev || p.created_at > prev) lastActive.set(sid, p.created_at);
    const ch = tp ? topicInfo.get(tp)?.chapterId ?? null : null;
    if (ch) {
      if (!byStudentChapter.has(sid)) byStudentChapter.set(sid, new Map());
      add(byStudentChapter.get(sid)!, ch, ok);
      if (!subjectId || chapterInfo.get(ch)?.subjectId === subjectId) {
        add(byChapter, ch, ok);
        add(byTopic, tp!, ok);
        if (!byStudentTopic.has(sid)) byStudentTopic.set(sid, new Map());
        add(byStudentTopic.get(sid)!, tp!, ok);
      }
    }
  }
  const openOf = new Map<string, number>();
  (cards ?? []).forEach((c) => openOf.set(c.student_id, (openOf.get(c.student_id) ?? 0) + 1));

  // ── assignments: assigned / submitted / pending / missed per student
  const batchesOf = new Map<string, Set<string>>();
  (members ?? []).forEach((m) => { if (!batchesOf.has(m.student_id)) batchesOf.set(m.student_id, new Set()); batchesOf.get(m.student_id)!.add(m.batch_id); });
  const now = Date.now();
  const submittedSet = new Set((attempts ?? []).filter((a) => a.assignment_id).map((a) => `${a.student_id}:${a.assignment_id}`));
  // (attempts were filtered by date; for completion we only count assignments opened in the same window)
  const work = (sid: string) => {
    const mine = (assignments ?? []).filter((x) => (x.target_student_id === sid || (x.target_batch_id && batchesOf.get(sid)?.has(x.target_batch_id)))
      && new Date(x.opens_at).getTime() <= now && (!since || x.opens_at >= since));
    let submitted = 0, pending = 0, missed = 0;
    for (const x of mine) {
      if (submittedSet.has(`${sid}:${x.id}`)) submitted++;
      else if (x.due_at && new Date(x.due_at).getTime() < now) missed++;
      else pending++;
    }
    return { assigned: mine.length, submitted, pending, missed };
  };

  const students: StudentRow[] = ids.map((sid) => {
    const mine = (attempts ?? []).filter((a) => a.student_id === sid);
    const pcts = mine.map((a) => (Number(a.max_score) ? (Number(a.score) / Number(a.max_score)) * 100 : 0));
    const avg = pcts.length ? pcts.reduce((s, x) => s + x, 0) / pcts.length : null;
    const last3 = pcts.slice(-3), prev3 = pcts.slice(-6, -3);
    const trend = last3.length && prev3.length ? last3.reduce((s, x) => s + x, 0) / last3.length - prev3.reduce((s, x) => s + x, 0) / prev3.length : null;
    const chMap = byStudentChapter.get(sid) ?? new Map<string, Acc>();
    let answered = 0, correct = 0;
    chMap.forEach((v) => { answered += v.n; correct += v.c; });
    const weakestCh = [...chMap.entries()].filter(([, v]) => v.n >= 4).map(([k, v]) => ({ k, a: v.c / v.n })).sort((x, y) => x.a - y.a)[0];
    const info = weakestCh && chapterInfo.get(weakestCh.k);
    return {
      id: sid, name: nameOf.get(sid)?.name ?? "?", username: nameOf.get(sid)?.username ?? "",
      attempts: mine.length, avgPct: avg, answered, accuracy: answered ? correct / answered : null,
      lastActive: lastActive.get(sid) ?? null, trend, ...work(sid),
      weakest: info && weakestCh.a < 0.7 ? { label: `${info.number}. ${info.name}`, acc: weakestCh.a } : null,
      practice: practiceOf.get(sid)?.n ?? 0, practiceAcc: practiceOf.get(sid) ? acc(practiceOf.get(sid)!) : null,
      openMistakes: openOf.get(sid) ?? 0,
    };
  });

  // ── heatmap columns: chapters of the chosen subject that have answers
  const chapters: ChapterCol[] = [...byChapter.keys()]
    .map((id) => ({ id, info: chapterInfo.get(id)! })).filter((x) => x.info)
    .sort((a, b) => a.info.number - b.info.number)
    .map(({ id, info }) => ({ id, label: `${info.number}. ${info.name}`, short: `${info.number}. ${info.name.length > 14 ? `${info.name.slice(0, 13)}…` : info.name}` }));
  const heat: Record<string, Record<string, Acc>> = {};
  for (const s of students) {
    heat[s.id] = {};
    const m = byStudentChapter.get(s.id);
    for (const c of chapters) { const v = m?.get(c.id); if (v) heat[s.id][c.id] = v; }
  }

  // ── weak areas: topics (any amount of data, flagged when thin); chapters when questions carry no topic
  let topics: TopicRow[] = [...byTopic.entries()].map(([id, v]) => {
    const info = topicInfo.get(id); const ch = info && chapterInfo.get(info.chapterId);
    let weakStudents = 0;
    byStudentTopic.forEach((m) => { const x = m.get(id); if (x && x.n >= 3 && x.c / x.n < WEAK) weakStudents++; });
    return { id, name: info?.name ?? "?", chapter: ch ? `${ch.number}. ${ch.name}` : "", c: v.c, n: v.n, acc: v.c / v.n, weakStudents, few: v.n < MIN_N, kind: "topic" as const };
  });
  const topicCovered = [...byTopic.values()].reduce((x, v) => x + v.n, 0);
  if (topicCovered < total.n / 2) {
    // Most answers have no topic: fall back to chapters so the mentor still sees where it went wrong
    topics = [...byChapter.entries()].map(([id, v]) => {
      const ch = chapterInfo.get(id);
      return { id, name: ch ? `${ch.number}. ${ch.name}` : "?", chapter: ch?.subject ?? "", c: v.c, n: v.n, acc: v.c / v.n, weakStudents: 0, few: v.n < MIN_N, kind: "chapter" as const };
    });
  }
  topics.sort((a, b) => a.acc - b.acc || b.n - a.n);

  // ── question by question: hardest first, with the wrong option most picked
  const qids = [...byQuestion.keys()];
  const qInfo = new Map<string, { body: string; options: { key: string; text: string }[]; chapter_id: string | null; correct: string[] }>();
  for (let i = 0; i < qids.length && i < 600; i += 150) {
    const { data } = await supabase.from("questions").select("id, body, options, chapter_id, question_keys(correct)").in("id", qids.slice(i, i + 150));
    for (const q of data ?? []) {
      const k = Array.isArray(q.question_keys) ? q.question_keys[0] : q.question_keys;
      qInfo.set(q.id, { body: q.body, options: q.options ?? [], chapter_id: q.chapter_id, correct: Array.isArray(k?.correct) ? (k!.correct as string[]) : [] });
    }
  }
  const optText = (qid: string, key: string | null | undefined) => {
    if (!key) return null;
    const o = qInfo.get(qid)?.options.find((x) => x.key === key);
    return o ? `${key.toUpperCase()}. ${o.text}` : key;
  };
  const chLabel = (id: string | null | undefined) => { const c = id ? chapterInfo.get(id) : null; return c ? `${c.number}. ${c.name}` : ""; };
  const questions: QuestionStat[] = [...byQuestion.entries()].filter(([id]) => qInfo.has(id)).map(([id, v]) => {
    const top = [...v.wrong.entries()].sort((a, b) => b[1] - a[1])[0];
    const q = qInfo.get(id)!;
    return {
      id, body: q.body, chapter: chLabel(q.chapter_id), c: v.c, n: v.n, acc: v.c / v.n,
      correct: optText(id, q.correct[0]), topWrong: top ? { text: optText(id, top[0]) ?? top[0], count: top[1] } : null,
    };
  }).sort((a, b) => a.acc - b.acc || b.n - a.n);
  const mistakesList: Mistake[] = wrongList.filter((a) => qInfo.has(a.question_id)).sort((a, b) => b.answered_at.localeCompare(a.answered_at)).slice(0, 30).map((a) => ({
    qid: a.question_id, body: qInfo.get(a.question_id)!.body, chosen: optText(a.question_id, a.chosen?.[0]),
    correct: optText(a.question_id, qInfo.get(a.question_id)!.correct[0]), at: a.answered_at, chapter: chLabel(a.questions?.chapter_id),
  }));

  const weeks = [...byWeek.entries()].sort((a, b) => a[0].localeCompare(b[0])).slice(-12).map(([week, v]) => ({ week, acc: v.c / v.n, n: v.n }));
  const chapterBars = chapters.map((c) => ({ ...c, ...byChapter.get(c.id)! }));
  const attemptsSeries = (attempts ?? []).map((a) => ({
    at: a.submitted_at as string, pct: Number(a.max_score) ? (Number(a.score) / Number(a.max_score)) * 100 : 0, student: a.student_id as string,
  }));

  // ── exams in scope, newest first
  const examMap = new Map<string, { id: string; title: string; n: number; sum: number; last: string }>();
  for (const a of attempts ?? []) {
    const q = Array.isArray(a.quizzes) ? a.quizzes[0] : a.quizzes;
    const e = examMap.get(a.quiz_id) ?? { id: a.quiz_id as string, title: (q as { title?: string } | null)?.title ?? "", n: 0, sum: 0, last: a.submitted_at as string };
    e.n++; e.sum += Number(a.max_score) ? (Number(a.score) / Number(a.max_score)) * 100 : 0;
    if (a.submitted_at > e.last) e.last = a.submitted_at as string;
    examMap.set(a.quiz_id, e);
  }
  const exams = [...examMap.values()].sort((a, b) => b.last.localeCompare(a.last)).slice(0, 10).map((e) => ({ id: e.id, title: e.title, n: e.n, avg: e.sum / e.n, last: e.last }));

  const active = students.filter((s) => s.attempts > 0 || s.practice > 0).length;
  const assigned = students.reduce((x, s) => x + s.assigned, 0), submitted = students.reduce((x, s) => x + s.submitted, 0);
  return {
    students, chapters, heat, topics, weeks, chapterBars, attemptsSeries, subjects, subjectId, questions, mistakesList, exams,
    standards: Object.fromEntries([...byStandard.entries()]) as Record<string, Acc>,
    mistakes: { rushed, concept }, sources: src,
    kpi: {
      students: ids.length, active,
      avgPct: students.filter((s) => s.avgPct !== null).length ? students.filter((s) => s.avgPct !== null).reduce((x, s) => x + (s.avgPct ?? 0), 0) / students.filter((s) => s.avgPct !== null).length : null,
      completion: assigned ? submitted / assigned : null, answered: total.n, accuracy: acc(total),
      pending: students.reduce((x, s) => x + s.pending, 0), missed: students.reduce((x, s) => x + s.missed, 0),
    },
  };
}

function empty(syllabus: Awaited<ReturnType<typeof getSyllabus>>, scope: ReportScope) {
  void syllabus; void scope;
  return {
    students: [] as StudentRow[], chapters: [] as ChapterCol[], heat: {} as Record<string, Record<string, Acc>>, topics: [] as TopicRow[],
    weeks: [] as { week: string; acc: number; n: number }[], chapterBars: [] as (ChapterCol & Acc)[],
    attemptsSeries: [] as { at: string; pct: number; student: string }[], subjects: [] as { id: string; name: string }[], subjectId: null as string | null,
    questions: [] as QuestionStat[], mistakesList: [] as Mistake[],
    exams: [] as { id: string; title: string; n: number; avg: number; last: string }[],
    standards: {} as Record<string, Acc>, mistakes: { rushed: 0, concept: 0 }, sources: { quiz: { c: 0, n: 0 }, practice: { c: 0, n: 0 }, mock: { c: 0, n: 0 } },
    kpi: { students: 0, active: 0, avgPct: null as number | null, completion: null as number | null, answered: 0, accuracy: null as number | null, pending: 0, missed: 0 },
  };
}

export type Report = Awaited<ReturnType<typeof buildReport>>;
