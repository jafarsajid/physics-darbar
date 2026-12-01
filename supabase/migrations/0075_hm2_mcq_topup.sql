-- Higher Math 2nd paper MCQ top-up: 26 more variable engine items across all chapters
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.1.2.t010', pg_temp.tid('hmath2', 1, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.1.2.t010","topic":2,"level":2,"vars":{"a":{"set":[2,3,4]},"b":{"set":[5,7,9,11]},"c":{"set":[1,3]}},"variants":[{"stems":["$-{b} < {a}x - {c} < {b}$ অসমতার সমাধানে x এর ক্ষুদ্রতম পূর্ণসাংখ্যিক মান কত?"],"answer":"floor((c-b)/a)+1","format":"int","positive":false,"distractors":[{"expr":"floor((c-b)/a)","why":"অসমতা কঠোর — প্রান্তবিন্দু বাদ।"},{"expr":"floor((c+b)/a)","why":"এটা বৃহত্তম দিকের সীমা।"},{"expr":"-b","why":"c যোগ করে a দিয়ে ভাগ।"}],"solution":["{=c-b} < {a}x < {=c+b} → {=(c-b)/a|frac} < x < {=(c+b)/a|frac}।","ক্ষুদ্রতম পূর্ণসংখ্যা = {=floor((c-b)/a)+1}।"]}],"concept":["তিন অংশেই একই প্রক্রিয়া প্রয়োগ।"],"constraints":["(c-b)/a - floor((c-b)/a) > 0.01"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$-5 < 3x - 3 < 5$ অসমতার সমাধানে x এর ক্ষুদ্রতম পূর্ণসাংখ্যিক মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−5"},{"key":"b","text":"2"},{"key":"c","text":"0"},{"key":"d","text":"−1"}]$j$::jsonb, 'engine:HM2.1.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$$-5 < 3x - 3 < 5$ অসমতার সমাধানে x এর ক্ষুদ্রতম পূর্ণসাংখ্যিক মান কত?$j$ and x.source_note = 'engine:HM2.1.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$−2 < 3x < 8 → $-\frac{2}{3}$ < x < $\frac{8}{3}$।
ক্ষুদ্রতম পূর্ণসংখ্যা = 0।

অন্যগুলো কেন নয়:
- **ক:** c যোগ করে a দিয়ে ভাগ।
- **খ:** এটা বৃহত্তম দিকের সীমা।
- **ঘ:** অসমতা কঠোর — প্রান্তবিন্দু বাদ।

> তিন অংশেই একই প্রক্রিয়া প্রয়োগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$-11 < 3x - 3 < 11$ অসমতার সমাধানে x এর ক্ষুদ্রতম পূর্ণসাংখ্যিক মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"−11"},{"key":"c","text":"−2"},{"key":"d","text":"−3"}]$j$::jsonb, 'engine:HM2.1.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$$-11 < 3x - 3 < 11$ অসমতার সমাধানে x এর ক্ষুদ্রতম পূর্ণসাংখ্যিক মান কত?$j$ and x.source_note = 'engine:HM2.1.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$−8 < 3x < 14 → $-\frac{8}{3}$ < x < $\frac{14}{3}$।
ক্ষুদ্রতম পূর্ণসংখ্যা = −2।

অন্যগুলো কেন নয়:
- **ক:** এটা বৃহত্তম দিকের সীমা।
- **খ:** c যোগ করে a দিয়ে ভাগ।
- **ঘ:** অসমতা কঠোর — প্রান্তবিন্দু বাদ।

> তিন অংশেই একই প্রক্রিয়া প্রয়োগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$-9 < 4x - 3 < 9$ অসমতার সমাধানে x এর ক্ষুদ্রতম পূর্ণসাংখ্যিক মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−9"},{"key":"b","text":"−2"},{"key":"c","text":"−1"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM2.1.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$$-9 < 4x - 3 < 9$ অসমতার সমাধানে x এর ক্ষুদ্রতম পূর্ণসাংখ্যিক মান কত?$j$ and x.source_note = 'engine:HM2.1.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$−6 < 4x < 12 → $-\frac{3}{2}$ < x < 3।
ক্ষুদ্রতম পূর্ণসংখ্যা = −1।

অন্যগুলো কেন নয়:
- **ক:** c যোগ করে a দিয়ে ভাগ।
- **খ:** অসমতা কঠোর — প্রান্তবিন্দু বাদ।
- **ঘ:** এটা বৃহত্তম দিকের সীমা।

> তিন অংশেই একই প্রক্রিয়া প্রয়োগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$-11 < 3x - 1 < 11$ অসমতার সমাধানে x এর ক্ষুদ্রতম পূর্ণসাংখ্যিক মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"−11"},{"key":"c","text":"−3"},{"key":"d","text":"−4"}]$j$::jsonb, 'engine:HM2.1.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$$-11 < 3x - 1 < 11$ অসমতার সমাধানে x এর ক্ষুদ্রতম পূর্ণসাংখ্যিক মান কত?$j$ and x.source_note = 'engine:HM2.1.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$−10 < 3x < 12 → $-\frac{10}{3}$ < x < 4।
ক্ষুদ্রতম পূর্ণসংখ্যা = −3।

অন্যগুলো কেন নয়:
- **ক:** এটা বৃহত্তম দিকের সীমা।
- **খ:** c যোগ করে a দিয়ে ভাগ।
- **ঘ:** অসমতা কঠোর — প্রান্তবিন্দু বাদ।

> তিন অংশেই একই প্রক্রিয়া প্রয়োগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$-5 < 3x - 3 < 5$ অসমতার সমাধানে x এর ক্ষুদ্রতম পূর্ণসাংখ্যিক মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"0"},{"key":"c","text":"−1"},{"key":"d","text":"−5"}]$j$::jsonb, 'engine:HM2.1.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$$-5 < 3x - 3 < 5$ অসমতার সমাধানে x এর ক্ষুদ্রতম পূর্ণসাংখ্যিক মান কত?$j$ and x.source_note = 'engine:HM2.1.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$−2 < 3x < 8 → $-\frac{2}{3}$ < x < $\frac{8}{3}$।
ক্ষুদ্রতম পূর্ণসংখ্যা = 0।

অন্যগুলো কেন নয়:
- **ক:** এটা বৃহত্তম দিকের সীমা।
- **গ:** অসমতা কঠোর — প্রান্তবিন্দু বাদ।
- **ঘ:** c যোগ করে a দিয়ে ভাগ।

> তিন অংশেই একই প্রক্রিয়া প্রয়োগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$-7 < 3x - 3 < 7$ অসমতার সমাধানে x এর ক্ষুদ্রতম পূর্ণসাংখ্যিক মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−1"},{"key":"b","text":"−2"},{"key":"c","text":"−7"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM2.1.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$$-7 < 3x - 3 < 7$ অসমতার সমাধানে x এর ক্ষুদ্রতম পূর্ণসাংখ্যিক মান কত?$j$ and x.source_note = 'engine:HM2.1.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$−4 < 3x < 10 → $-\frac{4}{3}$ < x < $\frac{10}{3}$।
ক্ষুদ্রতম পূর্ণসংখ্যা = −1।

অন্যগুলো কেন নয়:
- **খ:** অসমতা কঠোর — প্রান্তবিন্দু বাদ।
- **গ:** c যোগ করে a দিয়ে ভাগ।
- **ঘ:** এটা বৃহত্তম দিকের সীমা।

> তিন অংশেই একই প্রক্রিয়া প্রয়োগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$-11 < 4x - 1 < 11$ অসমতার সমাধানে x এর ক্ষুদ্রতম পূর্ণসাংখ্যিক মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−11"},{"key":"b","text":"−2"},{"key":"c","text":"3"},{"key":"d","text":"−3"}]$j$::jsonb, 'engine:HM2.1.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$$-11 < 4x - 1 < 11$ অসমতার সমাধানে x এর ক্ষুদ্রতম পূর্ণসাংখ্যিক মান কত?$j$ and x.source_note = 'engine:HM2.1.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$−10 < 4x < 12 → $-\frac{5}{2}$ < x < 3।
ক্ষুদ্রতম পূর্ণসংখ্যা = −2।

অন্যগুলো কেন নয়:
- **ক:** c যোগ করে a দিয়ে ভাগ।
- **গ:** এটা বৃহত্তম দিকের সীমা।
- **ঘ:** অসমতা কঠোর — প্রান্তবিন্দু বাদ।

> তিন অংশেই একই প্রক্রিয়া প্রয়োগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$-9 < 4x - 3 < 9$ অসমতার সমাধানে x এর ক্ষুদ্রতম পূর্ণসাংখ্যিক মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−9"},{"key":"b","text":"−1"},{"key":"c","text":"−2"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM2.1.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$$-9 < 4x - 3 < 9$ অসমতার সমাধানে x এর ক্ষুদ্রতম পূর্ণসাংখ্যিক মান কত?$j$ and x.source_note = 'engine:HM2.1.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$−6 < 4x < 12 → $-\frac{3}{2}$ < x < 3।
ক্ষুদ্রতম পূর্ণসংখ্যা = −1।

অন্যগুলো কেন নয়:
- **ক:** c যোগ করে a দিয়ে ভাগ।
- **গ:** অসমতা কঠোর — প্রান্তবিন্দু বাদ।
- **ঘ:** এটা বৃহত্তম দিকের সীমা।

> তিন অংশেই একই প্রক্রিয়া প্রয়োগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$-9 < 4x - 3 < 9$ অসমতার সমাধানে x এর ক্ষুদ্রতম পূর্ণসাংখ্যিক মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−1"},{"key":"b","text":"−9"},{"key":"c","text":"−2"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM2.1.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$$-9 < 4x - 3 < 9$ অসমতার সমাধানে x এর ক্ষুদ্রতম পূর্ণসাংখ্যিক মান কত?$j$ and x.source_note = 'engine:HM2.1.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$−6 < 4x < 12 → $-\frac{3}{2}$ < x < 3।
ক্ষুদ্রতম পূর্ণসংখ্যা = −1।

অন্যগুলো কেন নয়:
- **খ:** c যোগ করে a দিয়ে ভাগ।
- **গ:** অসমতা কঠোর — প্রান্তবিন্দু বাদ।
- **ঘ:** এটা বৃহত্তম দিকের সীমা।

> তিন অংশেই একই প্রক্রিয়া প্রয়োগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$-7 < 4x - 1 < 7$ অসমতার সমাধানে x এর ক্ষুদ্রতম পূর্ণসাংখ্যিক মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−7"},{"key":"b","text":"−2"},{"key":"c","text":"2"},{"key":"d","text":"−1"}]$j$::jsonb, 'engine:HM2.1.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$$-7 < 4x - 1 < 7$ অসমতার সমাধানে x এর ক্ষুদ্রতম পূর্ণসাংখ্যিক মান কত?$j$ and x.source_note = 'engine:HM2.1.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$−6 < 4x < 8 → $-\frac{3}{2}$ < x < 2।
ক্ষুদ্রতম পূর্ণসংখ্যা = −1।

অন্যগুলো কেন নয়:
- **ক:** c যোগ করে a দিয়ে ভাগ।
- **খ:** অসমতা কঠোর — প্রান্তবিন্দু বাদ।
- **গ:** এটা বৃহত্তম দিকের সীমা।

> তিন অংশেই একই প্রক্রিয়া প্রয়োগ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.1.3.t010', pg_temp.tid('hmath2', 1, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.1.3.t010","topic":3,"level":2,"vars":{"a":{"set":[-4,-3,-2,-1,1,2,3,4,5]},"b":{"set":[2,3,5]}},"variants":[{"stems":["$|2x {signed(-a)}| \\le {b}$ এর সমাধান ব্যবধির দৈর্ঘ্য কত?"],"answer":"b","format":"int","positive":true,"distractors":[{"expr":"2*b","why":"|2x − a| ≤ b → দৈর্ঘ্য 2b/2 = b।"},{"expr":"b/2","why":"2 দিয়ে ভাগ করার পর ব্যবধির দৈর্ঘ্য b।"},{"expr":"a+b","why":"দৈর্ঘ্য কেন্দ্রের উপর নির্ভর করে না।"}],"solution":["({a} − {b})/2 ≤ x ≤ ({a} + {b})/2।","দৈর্ঘ্য = {b}।"]}],"concept":["|px − q| ≤ r এর সমাধান ব্যবধির দৈর্ঘ্য 2r/|p|।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$|2x - 1| \le 5$ এর সমাধান ব্যবধির দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"4"},{"key":"c","text":"10"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM2.1.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$$|2x - 1| \le 5$ এর সমাধান ব্যবধির দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.1.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$(1 − 5)/2 ≤ x ≤ (1 + 5)/2।
দৈর্ঘ্য = 5।

অন্যগুলো কেন নয়:
- **ক:** দৈর্ঘ্য কেন্দ্রের উপর নির্ভর করে না।
- **খ:** A common slip value — recheck each step.
- **গ:** |2x − a| ≤ b → দৈর্ঘ্য 2b/2 = b।

> |px − q| ≤ r এর সমাধান ব্যবধির দৈর্ঘ্য 2r/|p|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$|2x - 3| \le 2$ এর সমাধান ব্যবধির দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"5"},{"key":"c","text":"2"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM2.1.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$$|2x - 3| \le 2$ এর সমাধান ব্যবধির দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.1.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$(3 − 2)/2 ≤ x ≤ (3 + 2)/2।
দৈর্ঘ্য = 2।

অন্যগুলো কেন নয়:
- **ক:** 2 দিয়ে ভাগ করার পর ব্যবধির দৈর্ঘ্য b।
- **খ:** দৈর্ঘ্য কেন্দ্রের উপর নির্ভর করে না।
- **ঘ:** |2x − a| ≤ b → দৈর্ঘ্য 2b/2 = b।

> |px − q| ≤ r এর সমাধান ব্যবধির দৈর্ঘ্য 2r/|p|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$|2x + 2| \le 3$ এর সমাধান ব্যবধির দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"1"},{"key":"c","text":"6"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM2.1.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$$|2x + 2| \le 3$ এর সমাধান ব্যবধির দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.1.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$(−2 − 3)/2 ≤ x ≤ (−2 + 3)/2।
দৈর্ঘ্য = 3।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** দৈর্ঘ্য কেন্দ্রের উপর নির্ভর করে না।
- **গ:** |2x − a| ≤ b → দৈর্ঘ্য 2b/2 = b।

> |px − q| ≤ r এর সমাধান ব্যবধির দৈর্ঘ্য 2r/|p|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$|2x - 2| \le 2$ এর সমাধান ব্যবধির দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"4"},{"key":"c","text":"2"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM2.1.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$$|2x - 2| \le 2$ এর সমাধান ব্যবধির দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.1.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$(2 − 2)/2 ≤ x ≤ (2 + 2)/2।
দৈর্ঘ্য = 2।

অন্যগুলো কেন নয়:
- **ক:** 2 দিয়ে ভাগ করার পর ব্যবধির দৈর্ঘ্য b।
- **খ:** |2x − a| ≤ b → দৈর্ঘ্য 2b/2 = b।
- **ঘ:** A common slip value — recheck each step.

> |px − q| ≤ r এর সমাধান ব্যবধির দৈর্ঘ্য 2r/|p|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$|2x + 4| \le 3$ এর সমাধান ব্যবধির দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"2"},{"key":"c","text":"4"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM2.1.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$$|2x + 4| \le 3$ এর সমাধান ব্যবধির দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.1.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$(−4 − 3)/2 ≤ x ≤ (−4 + 3)/2।
দৈর্ঘ্য = 3।

অন্যগুলো কেন নয়:
- **ক:** |2x − a| ≤ b → দৈর্ঘ্য 2b/2 = b।
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> |px − q| ≤ r এর সমাধান ব্যবধির দৈর্ঘ্য 2r/|p|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$|2x - 5| \le 2$ এর সমাধান ব্যবধির দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7"},{"key":"b","text":"1"},{"key":"c","text":"2"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM2.1.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$$|2x - 5| \le 2$ এর সমাধান ব্যবধির দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.1.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$(5 − 2)/2 ≤ x ≤ (5 + 2)/2।
দৈর্ঘ্য = 2।

অন্যগুলো কেন নয়:
- **ক:** দৈর্ঘ্য কেন্দ্রের উপর নির্ভর করে না।
- **খ:** 2 দিয়ে ভাগ করার পর ব্যবধির দৈর্ঘ্য b।
- **ঘ:** |2x − a| ≤ b → দৈর্ঘ্য 2b/2 = b।

> |px − q| ≤ r এর সমাধান ব্যবধির দৈর্ঘ্য 2r/|p|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$|2x - 4| \le 3$ এর সমাধান ব্যবধির দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"7"},{"key":"c","text":"6"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM2.1.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$$|2x - 4| \le 3$ এর সমাধান ব্যবধির দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.1.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$(4 − 3)/2 ≤ x ≤ (4 + 3)/2।
দৈর্ঘ্য = 3।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** দৈর্ঘ্য কেন্দ্রের উপর নির্ভর করে না।
- **গ:** |2x − a| ≤ b → দৈর্ঘ্য 2b/2 = b।

> |px − q| ≤ r এর সমাধান ব্যবধির দৈর্ঘ্য 2r/|p|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$|2x + 2| \le 3$ এর সমাধান ব্যবধির দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"3"},{"key":"c","text":"6"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM2.1.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$$|2x + 2| \le 3$ এর সমাধান ব্যবধির দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.1.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$(−2 − 3)/2 ≤ x ≤ (−2 + 3)/2।
দৈর্ঘ্য = 3।

অন্যগুলো কেন নয়:
- **ক:** দৈর্ঘ্য কেন্দ্রের উপর নির্ভর করে না।
- **গ:** |2x − a| ≤ b → দৈর্ঘ্য 2b/2 = b।
- **ঘ:** A common slip value — recheck each step.

> |px − q| ≤ r এর সমাধান ব্যবধির দৈর্ঘ্য 2r/|p|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$|2x + 3| \le 5$ এর সমাধান ব্যবধির দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"10"},{"key":"c","text":"2"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM2.1.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$$|2x + 3| \le 5$ এর সমাধান ব্যবধির দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.1.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$(−3 − 5)/2 ≤ x ≤ (−3 + 5)/2।
দৈর্ঘ্য = 5।

অন্যগুলো কেন নয়:
- **খ:** |2x − a| ≤ b → দৈর্ঘ্য 2b/2 = b।
- **গ:** দৈর্ঘ্য কেন্দ্রের উপর নির্ভর করে না।
- **ঘ:** A common slip value — recheck each step.

> |px − q| ≤ r এর সমাধান ব্যবধির দৈর্ঘ্য 2r/|p|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$|2x - 1| \le 5$ এর সমাধান ব্যবধির দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"5"},{"key":"c","text":"10"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM2.1.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$$|2x - 1| \le 5$ এর সমাধান ব্যবধির দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.1.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$(1 − 5)/2 ≤ x ≤ (1 + 5)/2।
দৈর্ঘ্য = 5।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** |2x − a| ≤ b → দৈর্ঘ্য 2b/2 = b।
- **ঘ:** দৈর্ঘ্য কেন্দ্রের উপর নির্ভর করে না।

> |px − q| ≤ r এর সমাধান ব্যবধির দৈর্ঘ্য 2r/|p|।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.1.2.t011', pg_temp.tid('hmath2', 1, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.1.2.t011","topic":2,"level":2,"vars":{"a":{"set":[1,2,3]},"b":{"set":[4,5,6,7]}},"variants":[{"stems":["$(x - {a})(x - {b}) < 0$ অসমতা সিদ্ধ করে এমন কয়টি পূর্ণসংখ্যা আছে?"],"answer":"b-a-1","format":"int","positive":true,"distractors":[{"expr":"b-a+1","why":"প্রান্তবিন্দু বাদ (<)।"},{"expr":"b-a","why":"উভয় প্রান্ত বাদ।"},{"expr":"b+a","why":"মাঝের পূর্ণসংখ্যা গুনো।"}],"solution":["সমাধান {a} < x < {b}।","পূর্ণসংখ্যা {=a+1} থেকে {=b-1}: {=b-a-1}টি।"]}],"concept":["≤ হলে প্রান্তসহ b − a + 1টি।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(x - 3)(x - 4) < 0$ অসমতা সিদ্ধ করে এমন কয়টি পূর্ণসংখ্যা আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7"},{"key":"b","text":"2"},{"key":"c","text":"0"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM2.1.2.t011', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$$(x - 3)(x - 4) < 0$ অসমতা সিদ্ধ করে এমন কয়টি পূর্ণসংখ্যা আছে?$j$ and x.source_note = 'engine:HM2.1.2.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সমাধান 3 < x < 4।
পূর্ণসংখ্যা 4 থেকে 3: 0টি।

অন্যগুলো কেন নয়:
- **ক:** মাঝের পূর্ণসংখ্যা গুনো।
- **খ:** প্রান্তবিন্দু বাদ (<)।
- **ঘ:** উভয় প্রান্ত বাদ।

> ≤ হলে প্রান্তসহ b − a + 1টি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(x - 3)(x - 4) < 0$ অসমতা সিদ্ধ করে এমন কয়টি পূর্ণসংখ্যা আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"2"},{"key":"c","text":"0"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:HM2.1.2.t011', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$$(x - 3)(x - 4) < 0$ অসমতা সিদ্ধ করে এমন কয়টি পূর্ণসংখ্যা আছে?$j$ and x.source_note = 'engine:HM2.1.2.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সমাধান 3 < x < 4।
পূর্ণসংখ্যা 4 থেকে 3: 0টি।

অন্যগুলো কেন নয়:
- **ক:** উভয় প্রান্ত বাদ।
- **খ:** প্রান্তবিন্দু বাদ (<)।
- **ঘ:** মাঝের পূর্ণসংখ্যা গুনো।

> ≤ হলে প্রান্তসহ b − a + 1টি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(x - 3)(x - 5) < 0$ অসমতা সিদ্ধ করে এমন কয়টি পূর্ণসংখ্যা আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"8"},{"key":"c","text":"1"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM2.1.2.t011', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$$(x - 3)(x - 5) < 0$ অসমতা সিদ্ধ করে এমন কয়টি পূর্ণসংখ্যা আছে?$j$ and x.source_note = 'engine:HM2.1.2.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সমাধান 3 < x < 5।
পূর্ণসংখ্যা 4 থেকে 4: 1টি।

অন্যগুলো কেন নয়:
- **ক:** উভয় প্রান্ত বাদ।
- **খ:** মাঝের পূর্ণসংখ্যা গুনো।
- **ঘ:** প্রান্তবিন্দু বাদ (<)।

> ≤ হলে প্রান্তসহ b − a + 1টি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(x - 2)(x - 4) < 0$ অসমতা সিদ্ধ করে এমন কয়টি পূর্ণসংখ্যা আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"2"},{"key":"c","text":"3"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM2.1.2.t011', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$$(x - 2)(x - 4) < 0$ অসমতা সিদ্ধ করে এমন কয়টি পূর্ণসংখ্যা আছে?$j$ and x.source_note = 'engine:HM2.1.2.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সমাধান 2 < x < 4।
পূর্ণসংখ্যা 3 থেকে 3: 1টি।

অন্যগুলো কেন নয়:
- **খ:** উভয় প্রান্ত বাদ।
- **গ:** প্রান্তবিন্দু বাদ (<)।
- **ঘ:** মাঝের পূর্ণসংখ্যা গুনো।

> ≤ হলে প্রান্তসহ b − a + 1টি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(x - 2)(x - 6) < 0$ অসমতা সিদ্ধ করে এমন কয়টি পূর্ণসংখ্যা আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"5"},{"key":"c","text":"8"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM2.1.2.t011', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$$(x - 2)(x - 6) < 0$ অসমতা সিদ্ধ করে এমন কয়টি পূর্ণসংখ্যা আছে?$j$ and x.source_note = 'engine:HM2.1.2.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সমাধান 2 < x < 6।
পূর্ণসংখ্যা 3 থেকে 5: 3টি।

অন্যগুলো কেন নয়:
- **খ:** প্রান্তবিন্দু বাদ (<)।
- **গ:** মাঝের পূর্ণসংখ্যা গুনো।
- **ঘ:** উভয় প্রান্ত বাদ।

> ≤ হলে প্রান্তসহ b − a + 1টি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(x - 2)(x - 5) < 0$ অসমতা সিদ্ধ করে এমন কয়টি পূর্ণসংখ্যা আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"3"},{"key":"c","text":"7"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM2.1.2.t011', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$$(x - 2)(x - 5) < 0$ অসমতা সিদ্ধ করে এমন কয়টি পূর্ণসংখ্যা আছে?$j$ and x.source_note = 'engine:HM2.1.2.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সমাধান 2 < x < 5।
পূর্ণসংখ্যা 3 থেকে 4: 2টি।

অন্যগুলো কেন নয়:
- **ক:** প্রান্তবিন্দু বাদ (<)।
- **খ:** উভয় প্রান্ত বাদ।
- **গ:** মাঝের পূর্ণসংখ্যা গুনো।

> ≤ হলে প্রান্তসহ b − a + 1টি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(x - 2)(x - 4) < 0$ অসমতা সিদ্ধ করে এমন কয়টি পূর্ণসংখ্যা আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"1"},{"key":"c","text":"2"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM2.1.2.t011', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$$(x - 2)(x - 4) < 0$ অসমতা সিদ্ধ করে এমন কয়টি পূর্ণসংখ্যা আছে?$j$ and x.source_note = 'engine:HM2.1.2.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সমাধান 2 < x < 4।
পূর্ণসংখ্যা 3 থেকে 3: 1টি।

অন্যগুলো কেন নয়:
- **ক:** মাঝের পূর্ণসংখ্যা গুনো।
- **গ:** উভয় প্রান্ত বাদ।
- **ঘ:** প্রান্তবিন্দু বাদ (<)।

> ≤ হলে প্রান্তসহ b − a + 1টি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(x - 3)(x - 5) < 0$ অসমতা সিদ্ধ করে এমন কয়টি পূর্ণসংখ্যা আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"3"},{"key":"c","text":"8"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM2.1.2.t011', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$$(x - 3)(x - 5) < 0$ অসমতা সিদ্ধ করে এমন কয়টি পূর্ণসংখ্যা আছে?$j$ and x.source_note = 'engine:HM2.1.2.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সমাধান 3 < x < 5।
পূর্ণসংখ্যা 4 থেকে 4: 1টি।

অন্যগুলো কেন নয়:
- **খ:** প্রান্তবিন্দু বাদ (<)।
- **গ:** মাঝের পূর্ণসংখ্যা গুনো।
- **ঘ:** উভয় প্রান্ত বাদ।

> ≤ হলে প্রান্তসহ b − a + 1টি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(x - 2)(x - 4) < 0$ অসমতা সিদ্ধ করে এমন কয়টি পূর্ণসংখ্যা আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"6"},{"key":"c","text":"3"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM2.1.2.t011', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$$(x - 2)(x - 4) < 0$ অসমতা সিদ্ধ করে এমন কয়টি পূর্ণসংখ্যা আছে?$j$ and x.source_note = 'engine:HM2.1.2.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সমাধান 2 < x < 4।
পূর্ণসংখ্যা 3 থেকে 3: 1টি।

অন্যগুলো কেন নয়:
- **খ:** মাঝের পূর্ণসংখ্যা গুনো।
- **গ:** প্রান্তবিন্দু বাদ (<)।
- **ঘ:** উভয় প্রান্ত বাদ।

> ≤ হলে প্রান্তসহ b − a + 1টি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(x - 3)(x - 5) < 0$ অসমতা সিদ্ধ করে এমন কয়টি পূর্ণসংখ্যা আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"8"},{"key":"c","text":"3"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM2.1.2.t011', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$$(x - 3)(x - 5) < 0$ অসমতা সিদ্ধ করে এমন কয়টি পূর্ণসংখ্যা আছে?$j$ and x.source_note = 'engine:HM2.1.2.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সমাধান 3 < x < 5।
পূর্ণসংখ্যা 4 থেকে 4: 1টি।

অন্যগুলো কেন নয়:
- **ক:** উভয় প্রান্ত বাদ।
- **খ:** মাঝের পূর্ণসংখ্যা গুনো।
- **গ:** প্রান্তবিন্দু বাদ (<)।

> ≤ হলে প্রান্তসহ b − a + 1টি।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.2.1.t010', pg_temp.tid('hmath2', 2, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.2.1.t010","topic":1,"level":2,"vars":{"a":{"set":[2,3,4,5]},"b":{"set":[2,3,4,6]},"c":{"set":[12,24,60]}},"variants":[{"stems":["${a}x + {b}y \\le {c}$, x ≥ 0, y ≥ 0 দ্বারা গঠিত ত্রিভুজাকার অঞ্চলের ক্ষেত্রফল কত?"],"answer":"c*c/(2*a*b)","format":"frac","positive":true,"distractors":[{"expr":"c*c/(a*b)","why":"½ × ভূমি × উচ্চতা।"},{"expr":"c/(2*a*b)","why":"দুই ছেদকের গুণফল।"},{"expr":"c*c/(4*a*b)","why":"½।"}],"solution":["ছেদক: x = {=c/a|frac}, y = {=c/b|frac}।","ক্ষেত্রফল = ½ × {=c/a|frac} × {=c/b|frac} = {=c*c/(2*a*b)|frac}।"]}],"concept":["সম্ভাব্য অঞ্চল অক্ষ ও রেখা দ্বারা আবদ্ধ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$5x + 2y \le 12$, x ≥ 0, y ≥ 0 দ্বারা গঠিত ত্রিভুজাকার অঞ্চলের ক্ষেত্রফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{3}{5}$"},{"key":"b","text":"$\\frac{18}{5}$"},{"key":"c","text":"$\\frac{72}{5}$"},{"key":"d","text":"$\\frac{36}{5}$"}]$j$::jsonb, 'engine:HM2.2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$$5x + 2y \le 12$, x ≥ 0, y ≥ 0 দ্বারা গঠিত ত্রিভুজাকার অঞ্চলের ক্ষেত্রফল কত?$j$ and x.source_note = 'engine:HM2.2.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ছেদক: x = $\frac{12}{5}$, y = 6।
ক্ষেত্রফল = ½ × $\frac{12}{5}$ × 6 = $\frac{36}{5}$।

অন্যগুলো কেন নয়:
- **ক:** দুই ছেদকের গুণফল।
- **খ:** ½।
- **গ:** ½ × ভূমি × উচ্চতা।

> সম্ভাব্য অঞ্চল অক্ষ ও রেখা দ্বারা আবদ্ধ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$5x + 2y \le 12$, x ≥ 0, y ≥ 0 দ্বারা গঠিত ত্রিভুজাকার অঞ্চলের ক্ষেত্রফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{72}{5}$"},{"key":"b","text":"$\\frac{3}{5}$"},{"key":"c","text":"$\\frac{36}{5}$"},{"key":"d","text":"$\\frac{18}{5}$"}]$j$::jsonb, 'engine:HM2.2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$$5x + 2y \le 12$, x ≥ 0, y ≥ 0 দ্বারা গঠিত ত্রিভুজাকার অঞ্চলের ক্ষেত্রফল কত?$j$ and x.source_note = 'engine:HM2.2.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ছেদক: x = $\frac{12}{5}$, y = 6।
ক্ষেত্রফল = ½ × $\frac{12}{5}$ × 6 = $\frac{36}{5}$।

অন্যগুলো কেন নয়:
- **ক:** ½ × ভূমি × উচ্চতা।
- **খ:** দুই ছেদকের গুণফল।
- **ঘ:** ½।

> সম্ভাব্য অঞ্চল অক্ষ ও রেখা দ্বারা আবদ্ধ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$3x + 2y \le 24$, x ≥ 0, y ≥ 0 দ্বারা গঠিত ত্রিভুজাকার অঞ্চলের ক্ষেত্রফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"48"},{"key":"c","text":"96"},{"key":"d","text":"24"}]$j$::jsonb, 'engine:HM2.2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$$3x + 2y \le 24$, x ≥ 0, y ≥ 0 দ্বারা গঠিত ত্রিভুজাকার অঞ্চলের ক্ষেত্রফল কত?$j$ and x.source_note = 'engine:HM2.2.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ছেদক: x = 8, y = 12।
ক্ষেত্রফল = ½ × 8 × 12 = 48।

অন্যগুলো কেন নয়:
- **ক:** দুই ছেদকের গুণফল।
- **গ:** ½ × ভূমি × উচ্চতা।
- **ঘ:** ½।

> সম্ভাব্য অঞ্চল অক্ষ ও রেখা দ্বারা আবদ্ধ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$5x + 6y \le 24$, x ≥ 0, y ≥ 0 দ্বারা গঠিত ত্রিভুজাকার অঞ্চলের ক্ষেত্রফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{24}{5}$"},{"key":"b","text":"$\\frac{2}{5}$"},{"key":"c","text":"$\\frac{48}{5}$"},{"key":"d","text":"$\\frac{96}{5}$"}]$j$::jsonb, 'engine:HM2.2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$$5x + 6y \le 24$, x ≥ 0, y ≥ 0 দ্বারা গঠিত ত্রিভুজাকার অঞ্চলের ক্ষেত্রফল কত?$j$ and x.source_note = 'engine:HM2.2.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ছেদক: x = $\frac{24}{5}$, y = 4।
ক্ষেত্রফল = ½ × $\frac{24}{5}$ × 4 = $\frac{48}{5}$।

অন্যগুলো কেন নয়:
- **ক:** ½।
- **খ:** দুই ছেদকের গুণফল।
- **ঘ:** ½ × ভূমি × উচ্চতা।

> সম্ভাব্য অঞ্চল অক্ষ ও রেখা দ্বারা আবদ্ধ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$5x + 3y \le 12$, x ≥ 0, y ≥ 0 দ্বারা গঠিত ত্রিভুজাকার অঞ্চলের ক্ষেত্রফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{48}{5}$"},{"key":"b","text":"$\\frac{2}{5}$"},{"key":"c","text":"$\\frac{12}{5}$"},{"key":"d","text":"$\\frac{24}{5}$"}]$j$::jsonb, 'engine:HM2.2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$$5x + 3y \le 12$, x ≥ 0, y ≥ 0 দ্বারা গঠিত ত্রিভুজাকার অঞ্চলের ক্ষেত্রফল কত?$j$ and x.source_note = 'engine:HM2.2.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ছেদক: x = $\frac{12}{5}$, y = 4।
ক্ষেত্রফল = ½ × $\frac{12}{5}$ × 4 = $\frac{24}{5}$।

অন্যগুলো কেন নয়:
- **ক:** ½ × ভূমি × উচ্চতা।
- **খ:** দুই ছেদকের গুণফল।
- **গ:** ½।

> সম্ভাব্য অঞ্চল অক্ষ ও রেখা দ্বারা আবদ্ধ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$3x + 6y \le 12$, x ≥ 0, y ≥ 0 দ্বারা গঠিত ত্রিভুজাকার অঞ্চলের ক্ষেত্রফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"$\\frac{1}{3}$"},{"key":"c","text":"2"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM2.2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$$3x + 6y \le 12$, x ≥ 0, y ≥ 0 দ্বারা গঠিত ত্রিভুজাকার অঞ্চলের ক্ষেত্রফল কত?$j$ and x.source_note = 'engine:HM2.2.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ছেদক: x = 4, y = 2।
ক্ষেত্রফল = ½ × 4 × 2 = 4।

অন্যগুলো কেন নয়:
- **ক:** ½ × ভূমি × উচ্চতা।
- **খ:** দুই ছেদকের গুণফল।
- **গ:** ½।

> সম্ভাব্য অঞ্চল অক্ষ ও রেখা দ্বারা আবদ্ধ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$3x + 4y \le 12$, x ≥ 0, y ≥ 0 দ্বারা গঠিত ত্রিভুজাকার অঞ্চলের ক্ষেত্রফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12"},{"key":"b","text":"3"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM2.2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$$3x + 4y \le 12$, x ≥ 0, y ≥ 0 দ্বারা গঠিত ত্রিভুজাকার অঞ্চলের ক্ষেত্রফল কত?$j$ and x.source_note = 'engine:HM2.2.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ছেদক: x = 4, y = 3।
ক্ষেত্রফল = ½ × 4 × 3 = 6।

অন্যগুলো কেন নয়:
- **ক:** ½ × ভূমি × উচ্চতা।
- **খ:** ½।
- **গ:** দুই ছেদকের গুণফল।

> সম্ভাব্য অঞ্চল অক্ষ ও রেখা দ্বারা আবদ্ধ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$2x + 4y \le 12$, x ≥ 0, y ≥ 0 দ্বারা গঠিত ত্রিভুজাকার অঞ্চলের ক্ষেত্রফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"18"},{"key":"b","text":"$\\frac{3}{4}$"},{"key":"c","text":"9"},{"key":"d","text":"$\\frac{9}{2}$"}]$j$::jsonb, 'engine:HM2.2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$$2x + 4y \le 12$, x ≥ 0, y ≥ 0 দ্বারা গঠিত ত্রিভুজাকার অঞ্চলের ক্ষেত্রফল কত?$j$ and x.source_note = 'engine:HM2.2.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ছেদক: x = 6, y = 3।
ক্ষেত্রফল = ½ × 6 × 3 = 9।

অন্যগুলো কেন নয়:
- **ক:** ½ × ভূমি × উচ্চতা।
- **খ:** দুই ছেদকের গুণফল।
- **ঘ:** ½।

> সম্ভাব্য অঞ্চল অক্ষ ও রেখা দ্বারা আবদ্ধ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$3x + 6y \le 24$, x ≥ 0, y ≥ 0 দ্বারা গঠিত ত্রিভুজাকার অঞ্চলের ক্ষেত্রফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"8"},{"key":"c","text":"$\\frac{2}{3}$"},{"key":"d","text":"32"}]$j$::jsonb, 'engine:HM2.2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$$3x + 6y \le 24$, x ≥ 0, y ≥ 0 দ্বারা গঠিত ত্রিভুজাকার অঞ্চলের ক্ষেত্রফল কত?$j$ and x.source_note = 'engine:HM2.2.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ছেদক: x = 8, y = 4।
ক্ষেত্রফল = ½ × 8 × 4 = 16।

অন্যগুলো কেন নয়:
- **খ:** ½।
- **গ:** দুই ছেদকের গুণফল।
- **ঘ:** ½ × ভূমি × উচ্চতা।

> সম্ভাব্য অঞ্চল অক্ষ ও রেখা দ্বারা আবদ্ধ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$3x + 2y \le 12$, x ≥ 0, y ≥ 0 দ্বারা গঠিত ত্রিভুজাকার অঞ্চলের ক্ষেত্রফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12"},{"key":"b","text":"24"},{"key":"c","text":"1"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM2.2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$$3x + 2y \le 12$, x ≥ 0, y ≥ 0 দ্বারা গঠিত ত্রিভুজাকার অঞ্চলের ক্ষেত্রফল কত?$j$ and x.source_note = 'engine:HM2.2.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ছেদক: x = 4, y = 6।
ক্ষেত্রফল = ½ × 4 × 6 = 12।

অন্যগুলো কেন নয়:
- **খ:** ½ × ভূমি × উচ্চতা।
- **গ:** দুই ছেদকের গুণফল।
- **ঘ:** ½।

> সম্ভাব্য অঞ্চল অক্ষ ও রেখা দ্বারা আবদ্ধ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.2.3.t010', pg_temp.tid('hmath2', 2, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.2.3.t010","topic":3,"level":2,"vars":{"a":{"set":[2,3,4]},"b":{"set":[3,5,6]},"m":{"set":[4,6,8]}},"variants":[{"stems":["x + y ≤ {m}, x, y ≥ 0 শর্তে Z = {a}x + {b}y এর সর্বোচ্চ মান কত?"],"answer":"max(a, b)*m","format":"int","positive":true,"distractors":[{"expr":"min(a, b)*m","why":"বড় সহগের অক্ষের কৌণিক বিন্দুতে।"},{"expr":"(a+b)*m","why":"x + y ≤ m একসাথে।"},{"expr":"(a+b)*m/2","why":"কৌণিক বিন্দু যাচাই করো।"}],"solution":["কৌণিক বিন্দু (0, 0), ({m}, 0), (0, {m})।","Z এর সর্বোচ্চ = {=max(a,b)*m}।"]}],"concept":["সর্বোচ্চ মান কোনো কৌণিক বিন্দুতে।"],"constraints":["a != b"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x + y ≤ 6, x, y ≥ 0 শর্তে Z = 4x + 6y এর সর্বোচ্চ মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"24"},{"key":"b","text":"36"},{"key":"c","text":"30"},{"key":"d","text":"60"}]$j$::jsonb, 'engine:HM2.2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 3) and not exists (select 1 from questions x where x.body = $j$x + y ≤ 6, x, y ≥ 0 শর্তে Z = 4x + 6y এর সর্বোচ্চ মান কত?$j$ and x.source_note = 'engine:HM2.2.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$কৌণিক বিন্দু (0, 0), (6, 0), (0, 6)।
Z এর সর্বোচ্চ = 36।

অন্যগুলো কেন নয়:
- **ক:** বড় সহগের অক্ষের কৌণিক বিন্দুতে।
- **গ:** কৌণিক বিন্দু যাচাই করো।
- **ঘ:** x + y ≤ m একসাথে।

> সর্বোচ্চ মান কোনো কৌণিক বিন্দুতে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x + y ≤ 8, x, y ≥ 0 শর্তে Z = 4x + 6y এর সর্বোচ্চ মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"48"},{"key":"b","text":"80"},{"key":"c","text":"40"},{"key":"d","text":"32"}]$j$::jsonb, 'engine:HM2.2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 3) and not exists (select 1 from questions x where x.body = $j$x + y ≤ 8, x, y ≥ 0 শর্তে Z = 4x + 6y এর সর্বোচ্চ মান কত?$j$ and x.source_note = 'engine:HM2.2.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$কৌণিক বিন্দু (0, 0), (8, 0), (0, 8)।
Z এর সর্বোচ্চ = 48।

অন্যগুলো কেন নয়:
- **খ:** x + y ≤ m একসাথে।
- **গ:** কৌণিক বিন্দু যাচাই করো।
- **ঘ:** বড় সহগের অক্ষের কৌণিক বিন্দুতে।

> সর্বোচ্চ মান কোনো কৌণিক বিন্দুতে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x + y ≤ 8, x, y ≥ 0 শর্তে Z = 2x + 6y এর সর্বোচ্চ মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"48"},{"key":"b","text":"16"},{"key":"c","text":"64"},{"key":"d","text":"32"}]$j$::jsonb, 'engine:HM2.2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 3) and not exists (select 1 from questions x where x.body = $j$x + y ≤ 8, x, y ≥ 0 শর্তে Z = 2x + 6y এর সর্বোচ্চ মান কত?$j$ and x.source_note = 'engine:HM2.2.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$কৌণিক বিন্দু (0, 0), (8, 0), (0, 8)।
Z এর সর্বোচ্চ = 48।

অন্যগুলো কেন নয়:
- **খ:** বড় সহগের অক্ষের কৌণিক বিন্দুতে।
- **গ:** x + y ≤ m একসাথে।
- **ঘ:** কৌণিক বিন্দু যাচাই করো।

> সর্বোচ্চ মান কোনো কৌণিক বিন্দুতে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x + y ≤ 4, x, y ≥ 0 শর্তে Z = 4x + 3y এর সর্বোচ্চ মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"14"},{"key":"c","text":"28"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:HM2.2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 3) and not exists (select 1 from questions x where x.body = $j$x + y ≤ 4, x, y ≥ 0 শর্তে Z = 4x + 3y এর সর্বোচ্চ মান কত?$j$ and x.source_note = 'engine:HM2.2.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$কৌণিক বিন্দু (0, 0), (4, 0), (0, 4)।
Z এর সর্বোচ্চ = 16।

অন্যগুলো কেন নয়:
- **খ:** কৌণিক বিন্দু যাচাই করো।
- **গ:** x + y ≤ m একসাথে।
- **ঘ:** বড় সহগের অক্ষের কৌণিক বিন্দুতে।

> সর্বোচ্চ মান কোনো কৌণিক বিন্দুতে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x + y ≤ 8, x, y ≥ 0 শর্তে Z = 3x + 6y এর সর্বোচ্চ মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"72"},{"key":"b","text":"48"},{"key":"c","text":"24"},{"key":"d","text":"36"}]$j$::jsonb, 'engine:HM2.2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 3) and not exists (select 1 from questions x where x.body = $j$x + y ≤ 8, x, y ≥ 0 শর্তে Z = 3x + 6y এর সর্বোচ্চ মান কত?$j$ and x.source_note = 'engine:HM2.2.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$কৌণিক বিন্দু (0, 0), (8, 0), (0, 8)।
Z এর সর্বোচ্চ = 48।

অন্যগুলো কেন নয়:
- **ক:** x + y ≤ m একসাথে।
- **গ:** বড় সহগের অক্ষের কৌণিক বিন্দুতে।
- **ঘ:** কৌণিক বিন্দু যাচাই করো।

> সর্বোচ্চ মান কোনো কৌণিক বিন্দুতে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x + y ≤ 4, x, y ≥ 0 শর্তে Z = 3x + 5y এর সর্বোচ্চ মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"32"},{"key":"b","text":"12"},{"key":"c","text":"16"},{"key":"d","text":"20"}]$j$::jsonb, 'engine:HM2.2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 3) and not exists (select 1 from questions x where x.body = $j$x + y ≤ 4, x, y ≥ 0 শর্তে Z = 3x + 5y এর সর্বোচ্চ মান কত?$j$ and x.source_note = 'engine:HM2.2.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$কৌণিক বিন্দু (0, 0), (4, 0), (0, 4)।
Z এর সর্বোচ্চ = 20।

অন্যগুলো কেন নয়:
- **ক:** x + y ≤ m একসাথে।
- **খ:** বড় সহগের অক্ষের কৌণিক বিন্দুতে।
- **গ:** কৌণিক বিন্দু যাচাই করো।

> সর্বোচ্চ মান কোনো কৌণিক বিন্দুতে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x + y ≤ 6, x, y ≥ 0 শর্তে Z = 4x + 5y এর সর্বোচ্চ মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"54"},{"key":"b","text":"24"},{"key":"c","text":"30"},{"key":"d","text":"27"}]$j$::jsonb, 'engine:HM2.2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 3) and not exists (select 1 from questions x where x.body = $j$x + y ≤ 6, x, y ≥ 0 শর্তে Z = 4x + 5y এর সর্বোচ্চ মান কত?$j$ and x.source_note = 'engine:HM2.2.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$কৌণিক বিন্দু (0, 0), (6, 0), (0, 6)।
Z এর সর্বোচ্চ = 30।

অন্যগুলো কেন নয়:
- **ক:** x + y ≤ m একসাথে।
- **খ:** বড় সহগের অক্ষের কৌণিক বিন্দুতে।
- **ঘ:** কৌণিক বিন্দু যাচাই করো।

> সর্বোচ্চ মান কোনো কৌণিক বিন্দুতে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x + y ≤ 8, x, y ≥ 0 শর্তে Z = 4x + 6y এর সর্বোচ্চ মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"48"},{"key":"b","text":"80"},{"key":"c","text":"32"},{"key":"d","text":"40"}]$j$::jsonb, 'engine:HM2.2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 3) and not exists (select 1 from questions x where x.body = $j$x + y ≤ 8, x, y ≥ 0 শর্তে Z = 4x + 6y এর সর্বোচ্চ মান কত?$j$ and x.source_note = 'engine:HM2.2.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$কৌণিক বিন্দু (0, 0), (8, 0), (0, 8)।
Z এর সর্বোচ্চ = 48।

অন্যগুলো কেন নয়:
- **খ:** x + y ≤ m একসাথে।
- **গ:** বড় সহগের অক্ষের কৌণিক বিন্দুতে।
- **ঘ:** কৌণিক বিন্দু যাচাই করো।

> সর্বোচ্চ মান কোনো কৌণিক বিন্দুতে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x + y ≤ 8, x, y ≥ 0 শর্তে Z = 2x + 5y এর সর্বোচ্চ মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"56"},{"key":"b","text":"28"},{"key":"c","text":"40"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:HM2.2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 3) and not exists (select 1 from questions x where x.body = $j$x + y ≤ 8, x, y ≥ 0 শর্তে Z = 2x + 5y এর সর্বোচ্চ মান কত?$j$ and x.source_note = 'engine:HM2.2.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$কৌণিক বিন্দু (0, 0), (8, 0), (0, 8)।
Z এর সর্বোচ্চ = 40।

অন্যগুলো কেন নয়:
- **ক:** x + y ≤ m একসাথে।
- **খ:** কৌণিক বিন্দু যাচাই করো।
- **ঘ:** বড় সহগের অক্ষের কৌণিক বিন্দুতে।

> সর্বোচ্চ মান কোনো কৌণিক বিন্দুতে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x + y ≤ 4, x, y ≥ 0 শর্তে Z = 2x + 5y এর সর্বোচ্চ মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20"},{"key":"b","text":"14"},{"key":"c","text":"28"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HM2.2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 3) and not exists (select 1 from questions x where x.body = $j$x + y ≤ 4, x, y ≥ 0 শর্তে Z = 2x + 5y এর সর্বোচ্চ মান কত?$j$ and x.source_note = 'engine:HM2.2.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$কৌণিক বিন্দু (0, 0), (4, 0), (0, 4)।
Z এর সর্বোচ্চ = 20।

অন্যগুলো কেন নয়:
- **খ:** কৌণিক বিন্দু যাচাই করো।
- **গ:** x + y ≤ m একসাথে।
- **ঘ:** বড় সহগের অক্ষের কৌণিক বিন্দুতে।

> সর্বোচ্চ মান কোনো কৌণিক বিন্দুতে।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.3.1.t010', pg_temp.tid('hmath2', 3, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.3.1.t010","topic":1,"level":2,"vars":{"a":{"set":[-4,-3,-2,-1,1,2,3,4,5]},"b":{"set":[-4,-3,-2,-1,1,2,3,4,5]},"c":{"set":[-4,-3,-2,-1,1,2,3,4,5]},"d":{"set":[-4,-3,-2,-1,1,2,3,4,5]}},"variants":[{"stems":["$({a} {signed(b)}i) + ({c} {signed(d)}i)$ এর মডুলাসের বর্গ কত?"],"answer":"(a+c)^2 + (b+d)^2","format":"int","positive":true,"distractors":[{"expr":"a*a+b*b+c*c+d*d","why":"আগে যোগ, তারপর মডুলাস।"},{"expr":"(a+c)^2 - (b+d)^2","why":"যোগ হবে।"},{"expr":"abs(a+c)+abs(b+d)","why":"বর্গ নাও।"}],"solution":["যোগফল = {=a+c} + ({=b+d})i।","|z|² = {=(a+c)^2} + {=(b+d)^2} = {=(a+c)^2 + (b+d)^2}।"]}],"concept":["|z|² = z z̄।"],"constraints":["(a+c)^2 + (b+d)^2 > 0"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(2 - 4i) + (-1 - 1i)$ এর মডুলাসের বর্গ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"26"},{"key":"b","text":"22"},{"key":"c","text":"6"},{"key":"d","text":"52"}]$j$::jsonb, 'engine:HM2.3.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$$(2 - 4i) + (-1 - 1i)$ এর মডুলাসের বর্গ কত?$j$ and x.source_note = 'engine:HM2.3.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$যোগফল = 1 + (−5)i।
|z|² = 1 + 25 = 26।

অন্যগুলো কেন নয়:
- **খ:** আগে যোগ, তারপর মডুলাস।
- **গ:** বর্গ নাও।
- **ঘ:** A common slip value — recheck each step.

> |z|² = z z̄।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(4 - 3i) + (3 + 4i)$ এর মডুলাসের বর্গ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50"},{"key":"b","text":"100"},{"key":"c","text":"8"},{"key":"d","text":"48"}]$j$::jsonb, 'engine:HM2.3.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$$(4 - 3i) + (3 + 4i)$ এর মডুলাসের বর্গ কত?$j$ and x.source_note = 'engine:HM2.3.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$যোগফল = 7 + (1)i।
|z|² = 49 + 1 = 50।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** বর্গ নাও।
- **ঘ:** যোগ হবে।

> |z|² = z z̄।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(-1 - 4i) + (4 - 2i)$ এর মডুলাসের বর্গ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"45"},{"key":"b","text":"90"},{"key":"c","text":"37"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:HM2.3.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$$(-1 - 4i) + (4 - 2i)$ এর মডুলাসের বর্গ কত?$j$ and x.source_note = 'engine:HM2.3.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$যোগফল = 3 + (−6)i।
|z|² = 9 + 36 = 45।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** আগে যোগ, তারপর মডুলাস।
- **ঘ:** বর্গ নাও।

> |z|² = z z̄।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(-4 - 2i) + (-3 + 3i)$ এর মডুলাসের বর্গ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"38"},{"key":"b","text":"48"},{"key":"c","text":"8"},{"key":"d","text":"50"}]$j$::jsonb, 'engine:HM2.3.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$$(-4 - 2i) + (-3 + 3i)$ এর মডুলাসের বর্গ কত?$j$ and x.source_note = 'engine:HM2.3.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$যোগফল = −7 + (1)i।
|z|² = 49 + 1 = 50।

অন্যগুলো কেন নয়:
- **ক:** আগে যোগ, তারপর মডুলাস।
- **খ:** যোগ হবে।
- **গ:** বর্গ নাও।

> |z|² = z z̄।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(-2 + 2i) + (5 - 1i)$ এর মডুলাসের বর্গ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"4"},{"key":"c","text":"8"},{"key":"d","text":"34"}]$j$::jsonb, 'engine:HM2.3.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$$(-2 + 2i) + (5 - 1i)$ এর মডুলাসের বর্গ কত?$j$ and x.source_note = 'engine:HM2.3.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$যোগফল = 3 + (1)i।
|z|² = 9 + 1 = 10।

অন্যগুলো কেন নয়:
- **খ:** বর্গ নাও।
- **গ:** যোগ হবে।
- **ঘ:** আগে যোগ, তারপর মডুলাস।

> |z|² = z z̄।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(-2 + 1i) + (-3 + 5i)$ এর মডুলাসের বর্গ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"39"},{"key":"b","text":"122"},{"key":"c","text":"11"},{"key":"d","text":"61"}]$j$::jsonb, 'engine:HM2.3.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$$(-2 + 1i) + (-3 + 5i)$ এর মডুলাসের বর্গ কত?$j$ and x.source_note = 'engine:HM2.3.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$যোগফল = −5 + (6)i।
|z|² = 25 + 36 = 61।

অন্যগুলো কেন নয়:
- **ক:** আগে যোগ, তারপর মডুলাস।
- **খ:** A common slip value — recheck each step.
- **গ:** বর্গ নাও।

> |z|² = z z̄।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(-3 - 1i) + (-3 - 1i)$ এর মডুলাসের বর্গ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"32"},{"key":"b","text":"20"},{"key":"c","text":"40"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HM2.3.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$$(-3 - 1i) + (-3 - 1i)$ এর মডুলাসের বর্গ কত?$j$ and x.source_note = 'engine:HM2.3.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$যোগফল = −6 + (−2)i।
|z|² = 36 + 4 = 40।

অন্যগুলো কেন নয়:
- **ক:** যোগ হবে।
- **খ:** আগে যোগ, তারপর মডুলাস।
- **ঘ:** বর্গ নাও।

> |z|² = z z̄।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(-4 + 3i) + (-1 + 1i)$ এর মডুলাসের বর্গ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"27"},{"key":"b","text":"9"},{"key":"c","text":"41"},{"key":"d","text":"82"}]$j$::jsonb, 'engine:HM2.3.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$$(-4 + 3i) + (-1 + 1i)$ এর মডুলাসের বর্গ কত?$j$ and x.source_note = 'engine:HM2.3.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$যোগফল = −5 + (4)i।
|z|² = 25 + 16 = 41।

অন্যগুলো কেন নয়:
- **ক:** আগে যোগ, তারপর মডুলাস।
- **খ:** যোগ হবে।
- **ঘ:** A common slip value — recheck each step.

> |z|² = z z̄।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(3 + 3i) + (-3 + 1i)$ এর মডুলাসের বর্গ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"28"},{"key":"c","text":"32"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM2.3.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$$(3 + 3i) + (-3 + 1i)$ এর মডুলাসের বর্গ কত?$j$ and x.source_note = 'engine:HM2.3.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$যোগফল = 0 + (4)i।
|z|² = 0 + 16 = 16।

অন্যগুলো কেন নয়:
- **খ:** আগে যোগ, তারপর মডুলাস।
- **গ:** A common slip value — recheck each step.
- **ঘ:** বর্গ নাও।

> |z|² = z z̄।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(-2 + 4i) + (-4 - 3i)$ এর মডুলাসের বর্গ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7"},{"key":"b","text":"37"},{"key":"c","text":"35"},{"key":"d","text":"45"}]$j$::jsonb, 'engine:HM2.3.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$$(-2 + 4i) + (-4 - 3i)$ এর মডুলাসের বর্গ কত?$j$ and x.source_note = 'engine:HM2.3.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$যোগফল = −6 + (1)i।
|z|² = 36 + 1 = 37।

অন্যগুলো কেন নয়:
- **ক:** বর্গ নাও।
- **গ:** যোগ হবে।
- **ঘ:** আগে যোগ, তারপর মডুলাস।

> |z|² = z z̄।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.3.1.t011', pg_temp.tid('hmath2', 3, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.3.1.t011","topic":1,"level":2,"vars":{"a":{"set":[1,2,3,4,5,6]},"b":{"set":[1,2,3,4,5,6]}},"variants":[{"stems":["$({a} + {b}i)^2$ এর কাল্পনিক অংশ কত?"],"answer":"2*a*b","format":"int","positive":true,"distractors":[{"expr":"a*b","why":"(a + bi)² = a² − b² + 2abi।"},{"expr":"a*a-b*b","why":"এটা বাস্তব অংশ।"},{"expr":"b*b","why":"2ab।"}],"solution":["(a + bi)² = a² − b² + 2abi।","কাল্পনিক অংশ = 2 × {a} × {b} = {=2*a*b}।"]}],"concept":["i² = −1।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(6 + 1i)^2$ এর কাল্পনিক অংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"35"},{"key":"c","text":"12"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM2.3.1.t011', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$$(6 + 1i)^2$ এর কাল্পনিক অংশ কত?$j$ and x.source_note = 'engine:HM2.3.1.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$(a + bi)² = a² − b² + 2abi।
কাল্পনিক অংশ = 2 × 6 × 1 = 12।

অন্যগুলো কেন নয়:
- **ক:** (a + bi)² = a² − b² + 2abi।
- **খ:** এটা বাস্তব অংশ।
- **ঘ:** 2ab।

> i² = −1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(5 + 6i)^2$ এর কাল্পনিক অংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"120"},{"key":"b","text":"36"},{"key":"c","text":"30"},{"key":"d","text":"60"}]$j$::jsonb, 'engine:HM2.3.1.t011', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$$(5 + 6i)^2$ এর কাল্পনিক অংশ কত?$j$ and x.source_note = 'engine:HM2.3.1.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$(a + bi)² = a² − b² + 2abi।
কাল্পনিক অংশ = 2 × 5 × 6 = 60।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** 2ab।
- **গ:** (a + bi)² = a² − b² + 2abi।

> i² = −1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(2 + 1i)^2$ এর কাল্পনিক অংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"3"},{"key":"c","text":"1"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM2.3.1.t011', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$$(2 + 1i)^2$ এর কাল্পনিক অংশ কত?$j$ and x.source_note = 'engine:HM2.3.1.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$(a + bi)² = a² − b² + 2abi।
কাল্পনিক অংশ = 2 × 2 × 1 = 4।

অন্যগুলো কেন নয়:
- **খ:** এটা বাস্তব অংশ।
- **গ:** 2ab।
- **ঘ:** (a + bi)² = a² − b² + 2abi।

> i² = −1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(3 + 6i)^2$ এর কাল্পনিক অংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"18"},{"key":"b","text":"72"},{"key":"c","text":"36"},{"key":"d","text":"37"}]$j$::jsonb, 'engine:HM2.3.1.t011', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$$(3 + 6i)^2$ এর কাল্পনিক অংশ কত?$j$ and x.source_note = 'engine:HM2.3.1.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$(a + bi)² = a² − b² + 2abi।
কাল্পনিক অংশ = 2 × 3 × 6 = 36।

অন্যগুলো কেন নয়:
- **ক:** (a + bi)² = a² − b² + 2abi।
- **খ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> i² = −1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(6 + 6i)^2$ এর কাল্পনিক অংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"144"},{"key":"b","text":"72"},{"key":"c","text":"36"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:HM2.3.1.t011', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$$(6 + 6i)^2$ এর কাল্পনিক অংশ কত?$j$ and x.source_note = 'engine:HM2.3.1.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$(a + bi)² = a² − b² + 2abi।
কাল্পনিক অংশ = 2 × 6 × 6 = 72।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** (a + bi)² = a² − b² + 2abi।
- **ঘ:** এটা বাস্তব অংশ।

> i² = −1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 + 1i)^2$ এর কাল্পনিক অংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0"},{"key":"b","text":"1"},{"key":"c","text":"2"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM2.3.1.t011', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$$(1 + 1i)^2$ এর কাল্পনিক অংশ কত?$j$ and x.source_note = 'engine:HM2.3.1.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$(a + bi)² = a² − b² + 2abi।
কাল্পনিক অংশ = 2 × 1 × 1 = 2।

অন্যগুলো কেন নয়:
- **ক:** এটা বাস্তব অংশ।
- **খ:** (a + bi)² = a² − b² + 2abi।
- **ঘ:** A common slip value — recheck each step.

> i² = −1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(5 + 5i)^2$ এর কাল্পনিক অংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0"},{"key":"b","text":"50"},{"key":"c","text":"25"},{"key":"d","text":"100"}]$j$::jsonb, 'engine:HM2.3.1.t011', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$$(5 + 5i)^2$ এর কাল্পনিক অংশ কত?$j$ and x.source_note = 'engine:HM2.3.1.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$(a + bi)² = a² − b² + 2abi।
কাল্পনিক অংশ = 2 × 5 × 5 = 50।

অন্যগুলো কেন নয়:
- **ক:** এটা বাস্তব অংশ।
- **গ:** (a + bi)² = a² − b² + 2abi।
- **ঘ:** A common slip value — recheck each step.

> i² = −1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 + 6i)^2$ এর কাল্পনিক অংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"36"},{"key":"b","text":"6"},{"key":"c","text":"12"},{"key":"d","text":"24"}]$j$::jsonb, 'engine:HM2.3.1.t011', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$$(1 + 6i)^2$ এর কাল্পনিক অংশ কত?$j$ and x.source_note = 'engine:HM2.3.1.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$(a + bi)² = a² − b² + 2abi।
কাল্পনিক অংশ = 2 × 1 × 6 = 12।

অন্যগুলো কেন নয়:
- **ক:** 2ab।
- **খ:** (a + bi)² = a² − b² + 2abi।
- **ঘ:** A common slip value — recheck each step.

> i² = −1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(2 + 5i)^2$ এর কাল্পনিক অংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"25"},{"key":"b","text":"40"},{"key":"c","text":"10"},{"key":"d","text":"20"}]$j$::jsonb, 'engine:HM2.3.1.t011', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$$(2 + 5i)^2$ এর কাল্পনিক অংশ কত?$j$ and x.source_note = 'engine:HM2.3.1.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$(a + bi)² = a² − b² + 2abi।
কাল্পনিক অংশ = 2 × 2 × 5 = 20।

অন্যগুলো কেন নয়:
- **ক:** 2ab।
- **খ:** A common slip value — recheck each step.
- **গ:** (a + bi)² = a² − b² + 2abi।

> i² = −1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(2 + 6i)^2$ এর কাল্পনিক অংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"36"},{"key":"b","text":"24"},{"key":"c","text":"12"},{"key":"d","text":"48"}]$j$::jsonb, 'engine:HM2.3.1.t011', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$$(2 + 6i)^2$ এর কাল্পনিক অংশ কত?$j$ and x.source_note = 'engine:HM2.3.1.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$(a + bi)² = a² − b² + 2abi।
কাল্পনিক অংশ = 2 × 2 × 6 = 24।

অন্যগুলো কেন নয়:
- **ক:** 2ab।
- **গ:** (a + bi)² = a² − b² + 2abi।
- **ঘ:** A common slip value — recheck each step.

> i² = −1।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.3.2.t010', pg_temp.tid('hmath2', 3, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.3.2.t010","topic":2,"level":2,"vars":{"a":{"set":[1,2,3,4,5,6]},"b":{"set":[1,2,3,4,5,6]}},"variants":[{"stems":["$z = {a} + {b}i$ হলে $z\\bar{z}$ এর মান কত?"],"answer":"a*a+b*b","format":"int","positive":true,"distractors":[{"expr":"a*a-b*b","why":"z z̄ = a² + b²।"},{"expr":"2*a","why":"এটা z + z̄।"},{"expr":"sqrt(a*a+b*b)","why":"এটা |z|।"}],"solution":["z z̄ = (a + bi)(a − bi) = a² + b²।","= {=a*a+b*b}।"]}],"concept":["z + z̄ = 2Re(z), z − z̄ = 2i Im(z)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$z = 4 + 5i$ হলে $z\bar{z}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"41"},{"key":"c","text":"42"},{"key":"d","text":"82"}]$j$::jsonb, 'engine:HM2.3.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$$z = 4 + 5i$ হলে $z\bar{z}$ এর মান কত?$j$ and x.source_note = 'engine:HM2.3.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$z z̄ = (a + bi)(a − bi) = a² + b²।
= 41।

অন্যগুলো কেন নয়:
- **ক:** এটা z + z̄।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> z + z̄ = 2Re(z), z − z̄ = 2i Im(z)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$z = 1 + 2i$ হলে $z\bar{z}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"6"},{"key":"c","text":"5"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM2.3.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$$z = 1 + 2i$ হলে $z\bar{z}$ এর মান কত?$j$ and x.source_note = 'engine:HM2.3.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$z z̄ = (a + bi)(a − bi) = a² + b²।
= 5।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **ঘ:** এটা z + z̄।

> z + z̄ = 2Re(z), z − z̄ = 2i Im(z)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$z = 6 + 3i$ হলে $z\bar{z}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"90"},{"key":"b","text":"27"},{"key":"c","text":"12"},{"key":"d","text":"45"}]$j$::jsonb, 'engine:HM2.3.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$$z = 6 + 3i$ হলে $z\bar{z}$ এর মান কত?$j$ and x.source_note = 'engine:HM2.3.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$z z̄ = (a + bi)(a − bi) = a² + b²।
= 45।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** z z̄ = a² + b²।
- **গ:** এটা z + z̄।

> z + z̄ = 2Re(z), z − z̄ = 2i Im(z)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$z = 6 + 4i$ হলে $z\bar{z}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20"},{"key":"b","text":"52"},{"key":"c","text":"104"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:HM2.3.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$$z = 6 + 4i$ হলে $z\bar{z}$ এর মান কত?$j$ and x.source_note = 'engine:HM2.3.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$z z̄ = (a + bi)(a − bi) = a² + b²।
= 52।

অন্যগুলো কেন নয়:
- **ক:** z z̄ = a² + b²।
- **গ:** A common slip value — recheck each step.
- **ঘ:** এটা z + z̄।

> z + z̄ = 2Re(z), z − z̄ = 2i Im(z)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$z = 1 + 6i$ হলে $z\bar{z}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"74"},{"key":"b","text":"2"},{"key":"c","text":"38"},{"key":"d","text":"37"}]$j$::jsonb, 'engine:HM2.3.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$$z = 1 + 6i$ হলে $z\bar{z}$ এর মান কত?$j$ and x.source_note = 'engine:HM2.3.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$z z̄ = (a + bi)(a − bi) = a² + b²।
= 37।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** এটা z + z̄।
- **গ:** A common slip value — recheck each step.

> z + z̄ = 2Re(z), z − z̄ = 2i Im(z)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$z = 6 + 3i$ হলে $z\bar{z}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12"},{"key":"b","text":"90"},{"key":"c","text":"45"},{"key":"d","text":"27"}]$j$::jsonb, 'engine:HM2.3.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$$z = 6 + 3i$ হলে $z\bar{z}$ এর মান কত?$j$ and x.source_note = 'engine:HM2.3.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$z z̄ = (a + bi)(a − bi) = a² + b²।
= 45।

অন্যগুলো কেন নয়:
- **ক:** এটা z + z̄।
- **খ:** A common slip value — recheck each step.
- **ঘ:** z z̄ = a² + b²।

> z + z̄ = 2Re(z), z − z̄ = 2i Im(z)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$z = 6 + 3i$ হলে $z\bar{z}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"45"},{"key":"b","text":"12"},{"key":"c","text":"27"},{"key":"d","text":"90"}]$j$::jsonb, 'engine:HM2.3.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$$z = 6 + 3i$ হলে $z\bar{z}$ এর মান কত?$j$ and x.source_note = 'engine:HM2.3.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$z z̄ = (a + bi)(a − bi) = a² + b²।
= 45।

অন্যগুলো কেন নয়:
- **খ:** এটা z + z̄।
- **গ:** z z̄ = a² + b²।
- **ঘ:** A common slip value — recheck each step.

> z + z̄ = 2Re(z), z − z̄ = 2i Im(z)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$z = 6 + 6i$ হলে $z\bar{z}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12"},{"key":"b","text":"0"},{"key":"c","text":"72"},{"key":"d","text":"144"}]$j$::jsonb, 'engine:HM2.3.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$$z = 6 + 6i$ হলে $z\bar{z}$ এর মান কত?$j$ and x.source_note = 'engine:HM2.3.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$z z̄ = (a + bi)(a − bi) = a² + b²।
= 72।

অন্যগুলো কেন নয়:
- **ক:** এটা z + z̄।
- **খ:** z z̄ = a² + b²।
- **ঘ:** A common slip value — recheck each step.

> z + z̄ = 2Re(z), z − z̄ = 2i Im(z)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$z = 2 + 6i$ হলে $z\bar{z}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"40"},{"key":"b","text":"20"},{"key":"c","text":"4"},{"key":"d","text":"80"}]$j$::jsonb, 'engine:HM2.3.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$$z = 2 + 6i$ হলে $z\bar{z}$ এর মান কত?$j$ and x.source_note = 'engine:HM2.3.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$z z̄ = (a + bi)(a − bi) = a² + b²।
= 40।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** এটা z + z̄।
- **ঘ:** A common slip value — recheck each step.

> z + z̄ = 2Re(z), z − z̄ = 2i Im(z)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$z = 5 + 6i$ হলে $z\bar{z}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"62"},{"key":"b","text":"122"},{"key":"c","text":"61"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:HM2.3.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$$z = 5 + 6i$ হলে $z\bar{z}$ এর মান কত?$j$ and x.source_note = 'engine:HM2.3.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$z z̄ = (a + bi)(a − bi) = a² + b²।
= 61।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **ঘ:** এটা z + z̄।

> z + z̄ = 2Re(z), z − z̄ = 2i Im(z)।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.4.3.t010', pg_temp.tid('hmath2', 4, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.4.3.t010","topic":3,"level":2,"vars":{"s":{"set":[2,3,4,5,6]},"p":{"set":[1,2,3,-1,-2]}},"variants":[{"stems":["একটি দ্বিঘাত সমীকরণের মূলদ্বয়ের যোগফল {s} ও গুণফল {p} হলে $\\frac{1}{\\alpha} + \\frac{1}{\\beta}$ এর মান কত?"],"answer":"s/p","format":"frac","positive":false,"distractors":[{"expr":"p/s","why":"(α + β)/αβ।"},{"expr":"1/s","why":"গুণফল দিয়ে ভাগ।"},{"expr":"s*p","why":"ভাগ হবে।"}],"solution":["1/α + 1/β = (α + β)/(αβ)।","= {s}/({p}) = {=s/p|frac}।"]}],"concept":["অন্যোন্যক মূলের সমীকরণ: x → 1/x বসাও।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দ্বিঘাত সমীকরণের মূলদ্বয়ের যোগফল 3 ও গুণফল −1 হলে $\frac{1}{\alpha} + \frac{1}{\beta}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{1}{3}$"},{"key":"b","text":"−3"},{"key":"c","text":"−6"},{"key":"d","text":"$\\frac{1}{3}$"}]$j$::jsonb, 'engine:HM2.4.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি দ্বিঘাত সমীকরণের মূলদ্বয়ের যোগফল 3 ও গুণফল −1 হলে $\frac{1}{\alpha} + \frac{1}{\beta}$ এর মান কত?$j$ and x.source_note = 'engine:HM2.4.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$1/α + 1/β = (α + β)/(αβ)।
= 3/(−1) = −3।

অন্যগুলো কেন নয়:
- **ক:** (α + β)/αβ।
- **গ:** A common slip value — recheck each step.
- **ঘ:** গুণফল দিয়ে ভাগ।

> অন্যোন্যক মূলের সমীকরণ: x → 1/x বসাও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দ্বিঘাত সমীকরণের মূলদ্বয়ের যোগফল 2 ও গুণফল 1 হলে $\frac{1}{\alpha} + \frac{1}{\beta}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"4"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM2.4.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি দ্বিঘাত সমীকরণের মূলদ্বয়ের যোগফল 2 ও গুণফল 1 হলে $\frac{1}{\alpha} + \frac{1}{\beta}$ এর মান কত?$j$ and x.source_note = 'engine:HM2.4.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$1/α + 1/β = (α + β)/(αβ)।
= 2/(1) = 2।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **গ:** (α + β)/αβ।

> অন্যোন্যক মূলের সমীকরণ: x → 1/x বসাও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দ্বিঘাত সমীকরণের মূলদ্বয়ের যোগফল 4 ও গুণফল −1 হলে $\frac{1}{\alpha} + \frac{1}{\beta}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{1}{4}$"},{"key":"b","text":"−8"},{"key":"c","text":"$\\frac{1}{4}$"},{"key":"d","text":"−4"}]$j$::jsonb, 'engine:HM2.4.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি দ্বিঘাত সমীকরণের মূলদ্বয়ের যোগফল 4 ও গুণফল −1 হলে $\frac{1}{\alpha} + \frac{1}{\beta}$ এর মান কত?$j$ and x.source_note = 'engine:HM2.4.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$1/α + 1/β = (α + β)/(αβ)।
= 4/(−1) = −4।

অন্যগুলো কেন নয়:
- **ক:** (α + β)/αβ।
- **খ:** A common slip value — recheck each step.
- **গ:** গুণফল দিয়ে ভাগ।

> অন্যোন্যক মূলের সমীকরণ: x → 1/x বসাও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দ্বিঘাত সমীকরণের মূলদ্বয়ের যোগফল 5 ও গুণফল −2 হলে $\frac{1}{\alpha} + \frac{1}{\beta}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{5}$"},{"key":"b","text":"−10"},{"key":"c","text":"$-\\frac{2}{5}$"},{"key":"d","text":"$-\\frac{5}{2}$"}]$j$::jsonb, 'engine:HM2.4.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি দ্বিঘাত সমীকরণের মূলদ্বয়ের যোগফল 5 ও গুণফল −2 হলে $\frac{1}{\alpha} + \frac{1}{\beta}$ এর মান কত?$j$ and x.source_note = 'engine:HM2.4.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$1/α + 1/β = (α + β)/(αβ)।
= 5/(−2) = $-\frac{5}{2}$।

অন্যগুলো কেন নয়:
- **ক:** গুণফল দিয়ে ভাগ।
- **খ:** ভাগ হবে।
- **গ:** (α + β)/αβ।

> অন্যোন্যক মূলের সমীকরণ: x → 1/x বসাও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দ্বিঘাত সমীকরণের মূলদ্বয়ের যোগফল 2 ও গুণফল 1 হলে $\frac{1}{\alpha} + \frac{1}{\beta}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"4"},{"key":"c","text":"1"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb, 'engine:HM2.4.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি দ্বিঘাত সমীকরণের মূলদ্বয়ের যোগফল 2 ও গুণফল 1 হলে $\frac{1}{\alpha} + \frac{1}{\beta}$ এর মান কত?$j$ and x.source_note = 'engine:HM2.4.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$1/α + 1/β = (α + β)/(αβ)।
= 2/(1) = 2।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** (α + β)/αβ।

> অন্যোন্যক মূলের সমীকরণ: x → 1/x বসাও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দ্বিঘাত সমীকরণের মূলদ্বয়ের যোগফল 5 ও গুণফল −2 হলে $\frac{1}{\alpha} + \frac{1}{\beta}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{5}{2}$"},{"key":"b","text":"$\\frac{1}{5}$"},{"key":"c","text":"$-\\frac{2}{5}$"},{"key":"d","text":"−10"}]$j$::jsonb, 'engine:HM2.4.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি দ্বিঘাত সমীকরণের মূলদ্বয়ের যোগফল 5 ও গুণফল −2 হলে $\frac{1}{\alpha} + \frac{1}{\beta}$ এর মান কত?$j$ and x.source_note = 'engine:HM2.4.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$1/α + 1/β = (α + β)/(αβ)।
= 5/(−2) = $-\frac{5}{2}$।

অন্যগুলো কেন নয়:
- **খ:** গুণফল দিয়ে ভাগ।
- **গ:** (α + β)/αβ।
- **ঘ:** ভাগ হবে।

> অন্যোন্যক মূলের সমীকরণ: x → 1/x বসাও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দ্বিঘাত সমীকরণের মূলদ্বয়ের যোগফল 4 ও গুণফল −2 হলে $\frac{1}{\alpha} + \frac{1}{\beta}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{4}$"},{"key":"b","text":"−8"},{"key":"c","text":"$-\\frac{1}{2}$"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:HM2.4.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি দ্বিঘাত সমীকরণের মূলদ্বয়ের যোগফল 4 ও গুণফল −2 হলে $\frac{1}{\alpha} + \frac{1}{\beta}$ এর মান কত?$j$ and x.source_note = 'engine:HM2.4.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$1/α + 1/β = (α + β)/(αβ)।
= 4/(−2) = −2।

অন্যগুলো কেন নয়:
- **ক:** গুণফল দিয়ে ভাগ।
- **খ:** ভাগ হবে।
- **গ:** (α + β)/αβ।

> অন্যোন্যক মূলের সমীকরণ: x → 1/x বসাও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দ্বিঘাত সমীকরণের মূলদ্বয়ের যোগফল 2 ও গুণফল 2 হলে $\frac{1}{\alpha} + \frac{1}{\beta}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"1"},{"key":"c","text":"4"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb, 'engine:HM2.4.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি দ্বিঘাত সমীকরণের মূলদ্বয়ের যোগফল 2 ও গুণফল 2 হলে $\frac{1}{\alpha} + \frac{1}{\beta}$ এর মান কত?$j$ and x.source_note = 'engine:HM2.4.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$1/α + 1/β = (α + β)/(αβ)।
= 2/(2) = 1।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** ভাগ হবে।
- **ঘ:** গুণফল দিয়ে ভাগ।

> অন্যোন্যক মূলের সমীকরণ: x → 1/x বসাও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দ্বিঘাত সমীকরণের মূলদ্বয়ের যোগফল 2 ও গুণফল 3 হলে $\frac{1}{\alpha} + \frac{1}{\beta}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{3}{2}$"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"6"},{"key":"d","text":"$\\frac{2}{3}$"}]$j$::jsonb, 'engine:HM2.4.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি দ্বিঘাত সমীকরণের মূলদ্বয়ের যোগফল 2 ও গুণফল 3 হলে $\frac{1}{\alpha} + \frac{1}{\beta}$ এর মান কত?$j$ and x.source_note = 'engine:HM2.4.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$1/α + 1/β = (α + β)/(αβ)।
= 2/(3) = $\frac{2}{3}$।

অন্যগুলো কেন নয়:
- **ক:** (α + β)/αβ।
- **খ:** গুণফল দিয়ে ভাগ।
- **গ:** ভাগ হবে।

> অন্যোন্যক মূলের সমীকরণ: x → 1/x বসাও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দ্বিঘাত সমীকরণের মূলদ্বয়ের যোগফল 3 ও গুণফল 3 হলে $\frac{1}{\alpha} + \frac{1}{\beta}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"$\\frac{1}{3}$"},{"key":"c","text":"9"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM2.4.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি দ্বিঘাত সমীকরণের মূলদ্বয়ের যোগফল 3 ও গুণফল 3 হলে $\frac{1}{\alpha} + \frac{1}{\beta}$ এর মান কত?$j$ and x.source_note = 'engine:HM2.4.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$1/α + 1/β = (α + β)/(αβ)।
= 3/(3) = 1।

অন্যগুলো কেন নয়:
- **খ:** গুণফল দিয়ে ভাগ।
- **গ:** ভাগ হবে।
- **ঘ:** A common slip value — recheck each step.

> অন্যোন্যক মূলের সমীকরণ: x → 1/x বসাও।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.4.3.t011', pg_temp.tid('hmath2', 4, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.4.3.t011","topic":3,"level":2,"vars":{"s":{"set":[3,4,5,6]},"p":{"set":[1,2,3]}},"variants":[{"stems":["মূলদ্বয়ের যোগফল {s} ও গুণফল {p} হলে $(\\alpha - \\beta)^2$ এর মান কত?"],"answer":"s*s - 4*p","format":"int","positive":false,"distractors":[{"expr":"s*s - 2*p","why":"(α − β)² = (α + β)² − 4αβ।"},{"expr":"s*s + 4*p","why":"বিয়োগ।"},{"expr":"s - 4*p","why":"যোগফলের বর্গ।"}],"solution":["(α − β)² = (α + β)² − 4αβ।","= {=s*s} − {=4*p} = {=s*s-4*p}।"]}],"concept":["(α − β)² = নিশ্চায়ক/a²।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$মূলদ্বয়ের যোগফল 4 ও গুণফল 3 হলে $(\alpha - \beta)^2$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"−8"},{"key":"c","text":"28"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:HM2.4.3.t011', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$মূলদ্বয়ের যোগফল 4 ও গুণফল 3 হলে $(\alpha - \beta)^2$ এর মান কত?$j$ and x.source_note = 'engine:HM2.4.3.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$(α − β)² = (α + β)² − 4αβ।
= 16 − 12 = 4।

অন্যগুলো কেন নয়:
- **খ:** যোগফলের বর্গ।
- **গ:** বিয়োগ।
- **ঘ:** (α − β)² = (α + β)² − 4αβ।

> (α − β)² = নিশ্চায়ক/a²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$মূলদ্বয়ের যোগফল 6 ও গুণফল 3 হলে $(\alpha - \beta)^2$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"24"},{"key":"b","text":"30"},{"key":"c","text":"48"},{"key":"d","text":"−6"}]$j$::jsonb, 'engine:HM2.4.3.t011', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$মূলদ্বয়ের যোগফল 6 ও গুণফল 3 হলে $(\alpha - \beta)^2$ এর মান কত?$j$ and x.source_note = 'engine:HM2.4.3.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$(α − β)² = (α + β)² − 4αβ।
= 36 − 12 = 24।

অন্যগুলো কেন নয়:
- **খ:** (α − β)² = (α + β)² − 4αβ।
- **গ:** বিয়োগ।
- **ঘ:** যোগফলের বর্গ।

> (α − β)² = নিশ্চায়ক/a²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$মূলদ্বয়ের যোগফল 5 ও গুণফল 2 হলে $(\alpha - \beta)^2$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"17"},{"key":"b","text":"33"},{"key":"c","text":"21"},{"key":"d","text":"−3"}]$j$::jsonb, 'engine:HM2.4.3.t011', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$মূলদ্বয়ের যোগফল 5 ও গুণফল 2 হলে $(\alpha - \beta)^2$ এর মান কত?$j$ and x.source_note = 'engine:HM2.4.3.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$(α − β)² = (α + β)² − 4αβ।
= 25 − 8 = 17।

অন্যগুলো কেন নয়:
- **খ:** বিয়োগ।
- **গ:** (α − β)² = (α + β)² − 4αβ।
- **ঘ:** যোগফলের বর্গ।

> (α − β)² = নিশ্চায়ক/a²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$মূলদ্বয়ের যোগফল 4 ও গুণফল 3 হলে $(\alpha - \beta)^2$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−8"},{"key":"b","text":"4"},{"key":"c","text":"10"},{"key":"d","text":"28"}]$j$::jsonb, 'engine:HM2.4.3.t011', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$মূলদ্বয়ের যোগফল 4 ও গুণফল 3 হলে $(\alpha - \beta)^2$ এর মান কত?$j$ and x.source_note = 'engine:HM2.4.3.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$(α − β)² = (α + β)² − 4αβ।
= 16 − 12 = 4।

অন্যগুলো কেন নয়:
- **ক:** যোগফলের বর্গ।
- **গ:** (α − β)² = (α + β)² − 4αβ।
- **ঘ:** বিয়োগ।

> (α − β)² = নিশ্চায়ক/a²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$মূলদ্বয়ের যোগফল 6 ও গুণফল 3 হলে $(\alpha - \beta)^2$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−6"},{"key":"b","text":"30"},{"key":"c","text":"24"},{"key":"d","text":"48"}]$j$::jsonb, 'engine:HM2.4.3.t011', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$মূলদ্বয়ের যোগফল 6 ও গুণফল 3 হলে $(\alpha - \beta)^2$ এর মান কত?$j$ and x.source_note = 'engine:HM2.4.3.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$(α − β)² = (α + β)² − 4αβ।
= 36 − 12 = 24।

অন্যগুলো কেন নয়:
- **ক:** যোগফলের বর্গ।
- **খ:** (α − β)² = (α + β)² − 4αβ।
- **ঘ:** বিয়োগ।

> (α − β)² = নিশ্চায়ক/a²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$মূলদ্বয়ের যোগফল 5 ও গুণফল 3 হলে $(\alpha - \beta)^2$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"13"},{"key":"b","text":"37"},{"key":"c","text":"19"},{"key":"d","text":"−7"}]$j$::jsonb, 'engine:HM2.4.3.t011', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$মূলদ্বয়ের যোগফল 5 ও গুণফল 3 হলে $(\alpha - \beta)^2$ এর মান কত?$j$ and x.source_note = 'engine:HM2.4.3.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$(α − β)² = (α + β)² − 4αβ।
= 25 − 12 = 13।

অন্যগুলো কেন নয়:
- **খ:** বিয়োগ।
- **গ:** (α − β)² = (α + β)² − 4αβ।
- **ঘ:** যোগফলের বর্গ।

> (α − β)² = নিশ্চায়ক/a²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$মূলদ্বয়ের যোগফল 6 ও গুণফল 2 হলে $(\alpha - \beta)^2$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"44"},{"key":"b","text":"−2"},{"key":"c","text":"28"},{"key":"d","text":"32"}]$j$::jsonb, 'engine:HM2.4.3.t011', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$মূলদ্বয়ের যোগফল 6 ও গুণফল 2 হলে $(\alpha - \beta)^2$ এর মান কত?$j$ and x.source_note = 'engine:HM2.4.3.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$(α − β)² = (α + β)² − 4αβ।
= 36 − 8 = 28।

অন্যগুলো কেন নয়:
- **ক:** বিয়োগ।
- **খ:** যোগফলের বর্গ।
- **ঘ:** (α − β)² = (α + β)² − 4αβ।

> (α − β)² = নিশ্চায়ক/a²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$মূলদ্বয়ের যোগফল 6 ও গুণফল 3 হলে $(\alpha - \beta)^2$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"30"},{"key":"b","text":"24"},{"key":"c","text":"48"},{"key":"d","text":"−6"}]$j$::jsonb, 'engine:HM2.4.3.t011', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$মূলদ্বয়ের যোগফল 6 ও গুণফল 3 হলে $(\alpha - \beta)^2$ এর মান কত?$j$ and x.source_note = 'engine:HM2.4.3.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$(α − β)² = (α + β)² − 4αβ।
= 36 − 12 = 24।

অন্যগুলো কেন নয়:
- **ক:** (α − β)² = (α + β)² − 4αβ।
- **গ:** বিয়োগ।
- **ঘ:** যোগফলের বর্গ।

> (α − β)² = নিশ্চায়ক/a²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$মূলদ্বয়ের যোগফল 6 ও গুণফল 3 হলে $(\alpha - \beta)^2$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"24"},{"key":"b","text":"48"},{"key":"c","text":"−6"},{"key":"d","text":"30"}]$j$::jsonb, 'engine:HM2.4.3.t011', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$মূলদ্বয়ের যোগফল 6 ও গুণফল 3 হলে $(\alpha - \beta)^2$ এর মান কত?$j$ and x.source_note = 'engine:HM2.4.3.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$(α − β)² = (α + β)² − 4αβ।
= 36 − 12 = 24।

অন্যগুলো কেন নয়:
- **খ:** বিয়োগ।
- **গ:** যোগফলের বর্গ।
- **ঘ:** (α − β)² = (α + β)² − 4αβ।

> (α − β)² = নিশ্চায়ক/a²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$মূলদ্বয়ের যোগফল 5 ও গুণফল 3 হলে $(\alpha - \beta)^2$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"13"},{"key":"b","text":"−7"},{"key":"c","text":"19"},{"key":"d","text":"37"}]$j$::jsonb, 'engine:HM2.4.3.t011', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$মূলদ্বয়ের যোগফল 5 ও গুণফল 3 হলে $(\alpha - \beta)^2$ এর মান কত?$j$ and x.source_note = 'engine:HM2.4.3.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$(α − β)² = (α + β)² − 4αβ।
= 25 − 12 = 13।

অন্যগুলো কেন নয়:
- **খ:** যোগফলের বর্গ।
- **গ:** (α − β)² = (α + β)² − 4αβ।
- **ঘ:** বিয়োগ।

> (α − β)² = নিশ্চায়ক/a²।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.4.1.t010', pg_temp.tid('hmath2', 4, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.4.1.t010","topic":1,"level":2,"vars":{"a":{"set":[1,2,3]},"b":{"set":[-4,-3,-2,-1,1,2,3,4,5]},"c":{"set":[-4,-3,-2,-1,1,2,3,4,5]}},"variants":[{"stems":["$f(x) = {a}x^2 {signed(b)}x {signed(c)}$ হলে f(−1) + f(1) এর মান কত?"],"answer":"2*a + 2*c","format":"int","positive":false,"distractors":[{"expr":"2*b","why":"বিজোড় ঘাত কাটাকাটি হয়।"},{"expr":"2*a + 2*b + 2*c","why":"f(−1) এ x এর পদ ঋণাত্মক।"},{"expr":"a + c","why":"দুবার।"}],"solution":["f(1) = {a} {signed(b)} {signed(c)}, f(−1) = {a} {signed(-b)} {signed(c)}।","যোগফল = {=2*a+2*c}।"]}],"concept":["f(1) + f(−1) = জোড় ঘাতের সহগের যোগফলের দ্বিগুণ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 1x^2 - 2x + 3$ হলে f(−1) + f(1) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"16"},{"key":"c","text":"8"},{"key":"d","text":"−4"}]$j$::jsonb, 'engine:HM2.4.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 1) and not exists (select 1 from questions x where x.body = $j$$f(x) = 1x^2 - 2x + 3$ হলে f(−1) + f(1) এর মান কত?$j$ and x.source_note = 'engine:HM2.4.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$f(1) = 1 $- 2$ $+ 3$, f(−1) = 1 $+ 2$ $+ 3$।
যোগফল = 8।

অন্যগুলো কেন নয়:
- **ক:** f(−1) এ x এর পদ ঋণাত্মক।
- **খ:** A common slip value — recheck each step.
- **ঘ:** বিজোড় ঘাত কাটাকাটি হয়।

> f(1) + f(−1) = জোড় ঘাতের সহগের যোগফলের দ্বিগুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 1x^2 - 4x + 2$ হলে f(−1) + f(1) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−2"},{"key":"b","text":"6"},{"key":"c","text":"3"},{"key":"d","text":"−8"}]$j$::jsonb, 'engine:HM2.4.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 1) and not exists (select 1 from questions x where x.body = $j$$f(x) = 1x^2 - 4x + 2$ হলে f(−1) + f(1) এর মান কত?$j$ and x.source_note = 'engine:HM2.4.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$f(1) = 1 $- 4$ $+ 2$, f(−1) = 1 $+ 4$ $+ 2$।
যোগফল = 6।

অন্যগুলো কেন নয়:
- **ক:** f(−1) এ x এর পদ ঋণাত্মক।
- **গ:** দুবার।
- **ঘ:** বিজোড় ঘাত কাটাকাটি হয়।

> f(1) + f(−1) = জোড় ঘাতের সহগের যোগফলের দ্বিগুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 1x^2 - 2x - 2$ হলে f(−1) + f(1) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−4"},{"key":"b","text":"−1"},{"key":"c","text":"−6"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:HM2.4.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 1) and not exists (select 1 from questions x where x.body = $j$$f(x) = 1x^2 - 2x - 2$ হলে f(−1) + f(1) এর মান কত?$j$ and x.source_note = 'engine:HM2.4.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$f(1) = 1 $- 2$ $- 2$, f(−1) = 1 $+ 2$ $- 2$।
যোগফল = −2।

অন্যগুলো কেন নয়:
- **ক:** বিজোড় ঘাত কাটাকাটি হয়।
- **খ:** দুবার।
- **গ:** f(−1) এ x এর পদ ঋণাত্মক।

> f(1) + f(−1) = জোড় ঘাতের সহগের যোগফলের দ্বিগুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 1x^2 - 4x + 5$ হলে f(−1) + f(1) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"−8"},{"key":"c","text":"12"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM2.4.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 1) and not exists (select 1 from questions x where x.body = $j$$f(x) = 1x^2 - 4x + 5$ হলে f(−1) + f(1) এর মান কত?$j$ and x.source_note = 'engine:HM2.4.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$f(1) = 1 $- 4$ $+ 5$, f(−1) = 1 $+ 4$ $+ 5$।
যোগফল = 12।

অন্যগুলো কেন নয়:
- **ক:** দুবার।
- **খ:** বিজোড় ঘাত কাটাকাটি হয়।
- **ঘ:** f(−1) এ x এর পদ ঋণাত্মক।

> f(1) + f(−1) = জোড় ঘাতের সহগের যোগফলের দ্বিগুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 1x^2 + 2x + 4$ হলে f(−1) + f(1) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"5"},{"key":"c","text":"14"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM2.4.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 1) and not exists (select 1 from questions x where x.body = $j$$f(x) = 1x^2 + 2x + 4$ হলে f(−1) + f(1) এর মান কত?$j$ and x.source_note = 'engine:HM2.4.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f(1) = 1 $+ 2$ $+ 4$, f(−1) = 1 $- 2$ $+ 4$।
যোগফল = 10।

অন্যগুলো কেন নয়:
- **খ:** দুবার।
- **গ:** f(−1) এ x এর পদ ঋণাত্মক।
- **ঘ:** বিজোড় ঘাত কাটাকাটি হয়।

> f(1) + f(−1) = জোড় ঘাতের সহগের যোগফলের দ্বিগুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 1x^2 - 3x + 3$ হলে f(−1) + f(1) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"8"},{"key":"c","text":"4"},{"key":"d","text":"−6"}]$j$::jsonb, 'engine:HM2.4.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 1) and not exists (select 1 from questions x where x.body = $j$$f(x) = 1x^2 - 3x + 3$ হলে f(−1) + f(1) এর মান কত?$j$ and x.source_note = 'engine:HM2.4.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$f(1) = 1 $- 3$ $+ 3$, f(−1) = 1 $+ 3$ $+ 3$।
যোগফল = 8।

অন্যগুলো কেন নয়:
- **ক:** f(−1) এ x এর পদ ঋণাত্মক।
- **গ:** দুবার।
- **ঘ:** বিজোড় ঘাত কাটাকাটি হয়।

> f(1) + f(−1) = জোড় ঘাতের সহগের যোগফলের দ্বিগুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 1x^2 + 1x - 3$ হলে f(−1) + f(1) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−2"},{"key":"b","text":"−4"},{"key":"c","text":"2"},{"key":"d","text":"−8"}]$j$::jsonb, 'engine:HM2.4.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 1) and not exists (select 1 from questions x where x.body = $j$$f(x) = 1x^2 + 1x - 3$ হলে f(−1) + f(1) এর মান কত?$j$ and x.source_note = 'engine:HM2.4.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$f(1) = 1 $+ 1$ $- 3$, f(−1) = 1 $- 1$ $- 3$।
যোগফল = −4।

অন্যগুলো কেন নয়:
- **ক:** f(−1) এ x এর পদ ঋণাত্মক।
- **গ:** বিজোড় ঘাত কাটাকাটি হয়।
- **ঘ:** A common slip value — recheck each step.

> f(1) + f(−1) = জোড় ঘাতের সহগের যোগফলের দ্বিগুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 1x^2 - 4x + 1$ হলে f(−1) + f(1) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−4"},{"key":"b","text":"−8"},{"key":"c","text":"4"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM2.4.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 1) and not exists (select 1 from questions x where x.body = $j$$f(x) = 1x^2 - 4x + 1$ হলে f(−1) + f(1) এর মান কত?$j$ and x.source_note = 'engine:HM2.4.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$f(1) = 1 $- 4$ $+ 1$, f(−1) = 1 $+ 4$ $+ 1$।
যোগফল = 4।

অন্যগুলো কেন নয়:
- **ক:** f(−1) এ x এর পদ ঋণাত্মক।
- **খ:** বিজোড় ঘাত কাটাকাটি হয়।
- **ঘ:** দুবার।

> f(1) + f(−1) = জোড় ঘাতের সহগের যোগফলের দ্বিগুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 3x^2 + 3x - 4$ হলে f(−1) + f(1) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−1"},{"key":"b","text":"4"},{"key":"c","text":"6"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:HM2.4.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 1) and not exists (select 1 from questions x where x.body = $j$$f(x) = 3x^2 + 3x - 4$ হলে f(−1) + f(1) এর মান কত?$j$ and x.source_note = 'engine:HM2.4.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$f(1) = 3 $+ 3$ $- 4$, f(−1) = 3 $- 3$ $- 4$।
যোগফল = −2।

অন্যগুলো কেন নয়:
- **ক:** দুবার।
- **খ:** f(−1) এ x এর পদ ঋণাত্মক।
- **গ:** বিজোড় ঘাত কাটাকাটি হয়।

> f(1) + f(−1) = জোড় ঘাতের সহগের যোগফলের দ্বিগুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 1x^2 + 4x + 2$ হলে f(−1) + f(1) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"8"},{"key":"c","text":"14"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM2.4.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 1) and not exists (select 1 from questions x where x.body = $j$$f(x) = 1x^2 + 4x + 2$ হলে f(−1) + f(1) এর মান কত?$j$ and x.source_note = 'engine:HM2.4.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f(1) = 1 $+ 4$ $+ 2$, f(−1) = 1 $- 4$ $+ 2$।
যোগফল = 6।

অন্যগুলো কেন নয়:
- **খ:** বিজোড় ঘাত কাটাকাটি হয়।
- **গ:** f(−1) এ x এর পদ ঋণাত্মক।
- **ঘ:** দুবার।

> f(1) + f(−1) = জোড় ঘাতের সহগের যোগফলের দ্বিগুণ।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.5.2.t010', pg_temp.tid('hmath2', 5, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.5.2.t010","topic":2,"level":2,"vars":{"n":{"set":[5,6,7,8]},"r":{"set":[1,2,3]}},"variants":[{"stems":["$(x + 2)^n$ এর বিস্তৃতিতে $x^{n-r}$ এর সহগ কত, যখন n = {n} ও r = {r}?"],"answer":"fact(n)/(fact(r)*fact(n-r))*2^r","format":"int","positive":true,"distractors":[{"expr":"fact(n)/(fact(r)*fact(n-r))","why":"2 এর ঘাত r গুণ।"},{"expr":"fact(n)/(fact(r)*fact(n-r))*2","why":"ঘাত r।"},{"expr":"2^r","why":"nCr গুণ।"}],"solution":["T(r+1) = nCr x^(n−r) 2ʳ।","সহগ = {=fact(n)/(fact(r)*fact(n-r))} × {=2^r} = {=fact(n)/(fact(r)*fact(n-r))*2^r}।"]}],"concept":["পদের ক্রম r + 1।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(x + 2)^n$ এর বিস্তৃতিতে $x^{n-r}$ এর সহগ কত, যখন n = 8 ও r = 3?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"112"},{"key":"c","text":"56"},{"key":"d","text":"448"}]$j$::jsonb, 'engine:HM2.5.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 2) and not exists (select 1 from questions x where x.body = $j$$(x + 2)^n$ এর বিস্তৃতিতে $x^{n-r}$ এর সহগ কত, যখন n = 8 ও r = 3?$j$ and x.source_note = 'engine:HM2.5.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T(r+1) = nCr x^(n−r) 2ʳ।
সহগ = 56 × 8 = 448।

অন্যগুলো কেন নয়:
- **ক:** nCr গুণ।
- **খ:** ঘাত r।
- **গ:** 2 এর ঘাত r গুণ।

> পদের ক্রম r + 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(x + 2)^n$ এর বিস্তৃতিতে $x^{n-r}$ এর সহগ কত, যখন n = 5 ও r = 3?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20"},{"key":"b","text":"8"},{"key":"c","text":"10"},{"key":"d","text":"80"}]$j$::jsonb, 'engine:HM2.5.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 2) and not exists (select 1 from questions x where x.body = $j$$(x + 2)^n$ এর বিস্তৃতিতে $x^{n-r}$ এর সহগ কত, যখন n = 5 ও r = 3?$j$ and x.source_note = 'engine:HM2.5.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T(r+1) = nCr x^(n−r) 2ʳ।
সহগ = 10 × 8 = 80।

অন্যগুলো কেন নয়:
- **ক:** ঘাত r।
- **খ:** nCr গুণ।
- **গ:** 2 এর ঘাত r গুণ।

> পদের ক্রম r + 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(x + 2)^n$ এর বিস্তৃতিতে $x^{n-r}$ এর সহগ কত, যখন n = 5 ও r = 1?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20"},{"key":"b","text":"10"},{"key":"c","text":"2"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM2.5.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 2) and not exists (select 1 from questions x where x.body = $j$$(x + 2)^n$ এর বিস্তৃতিতে $x^{n-r}$ এর সহগ কত, যখন n = 5 ও r = 1?$j$ and x.source_note = 'engine:HM2.5.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T(r+1) = nCr x^(n−r) 2ʳ।
সহগ = 5 × 2 = 10।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** nCr গুণ।
- **ঘ:** 2 এর ঘাত r গুণ।

> পদের ক্রম r + 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(x + 2)^n$ এর বিস্তৃতিতে $x^{n-r}$ এর সহগ কত, যখন n = 5 ও r = 3?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"20"},{"key":"c","text":"80"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HM2.5.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 2) and not exists (select 1 from questions x where x.body = $j$$(x + 2)^n$ এর বিস্তৃতিতে $x^{n-r}$ এর সহগ কত, যখন n = 5 ও r = 3?$j$ and x.source_note = 'engine:HM2.5.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T(r+1) = nCr x^(n−r) 2ʳ।
সহগ = 10 × 8 = 80।

অন্যগুলো কেন নয়:
- **ক:** 2 এর ঘাত r গুণ।
- **খ:** ঘাত r।
- **ঘ:** nCr গুণ।

> পদের ক্রম r + 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(x + 2)^n$ এর বিস্তৃতিতে $x^{n-r}$ এর সহগ কত, যখন n = 6 ও r = 3?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"160"},{"key":"b","text":"20"},{"key":"c","text":"40"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HM2.5.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 2) and not exists (select 1 from questions x where x.body = $j$$(x + 2)^n$ এর বিস্তৃতিতে $x^{n-r}$ এর সহগ কত, যখন n = 6 ও r = 3?$j$ and x.source_note = 'engine:HM2.5.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T(r+1) = nCr x^(n−r) 2ʳ।
সহগ = 20 × 8 = 160।

অন্যগুলো কেন নয়:
- **খ:** 2 এর ঘাত r গুণ।
- **গ:** ঘাত r।
- **ঘ:** nCr গুণ।

> পদের ক্রম r + 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(x + 2)^n$ এর বিস্তৃতিতে $x^{n-r}$ এর সহগ কত, যখন n = 6 ও r = 3?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"20"},{"key":"c","text":"40"},{"key":"d","text":"160"}]$j$::jsonb, 'engine:HM2.5.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 2) and not exists (select 1 from questions x where x.body = $j$$(x + 2)^n$ এর বিস্তৃতিতে $x^{n-r}$ এর সহগ কত, যখন n = 6 ও r = 3?$j$ and x.source_note = 'engine:HM2.5.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T(r+1) = nCr x^(n−r) 2ʳ।
সহগ = 20 × 8 = 160।

অন্যগুলো কেন নয়:
- **ক:** nCr গুণ।
- **খ:** 2 এর ঘাত r গুণ।
- **গ:** ঘাত r।

> পদের ক্রম r + 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(x + 2)^n$ এর বিস্তৃতিতে $x^{n-r}$ এর সহগ কত, যখন n = 8 ও r = 1?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"16"},{"key":"c","text":"2"},{"key":"d","text":"32"}]$j$::jsonb, 'engine:HM2.5.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 2) and not exists (select 1 from questions x where x.body = $j$$(x + 2)^n$ এর বিস্তৃতিতে $x^{n-r}$ এর সহগ কত, যখন n = 8 ও r = 1?$j$ and x.source_note = 'engine:HM2.5.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T(r+1) = nCr x^(n−r) 2ʳ।
সহগ = 8 × 2 = 16।

অন্যগুলো কেন নয়:
- **ক:** 2 এর ঘাত r গুণ।
- **গ:** nCr গুণ।
- **ঘ:** A common slip value — recheck each step.

> পদের ক্রম r + 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(x + 2)^n$ এর বিস্তৃতিতে $x^{n-r}$ এর সহগ কত, যখন n = 5 ও r = 1?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"10"},{"key":"c","text":"20"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM2.5.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 2) and not exists (select 1 from questions x where x.body = $j$$(x + 2)^n$ এর বিস্তৃতিতে $x^{n-r}$ এর সহগ কত, যখন n = 5 ও r = 1?$j$ and x.source_note = 'engine:HM2.5.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T(r+1) = nCr x^(n−r) 2ʳ।
সহগ = 5 × 2 = 10।

অন্যগুলো কেন নয়:
- **ক:** 2 এর ঘাত r গুণ।
- **গ:** A common slip value — recheck each step.
- **ঘ:** nCr গুণ।

> পদের ক্রম r + 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(x + 2)^n$ এর বিস্তৃতিতে $x^{n-r}$ এর সহগ কত, যখন n = 6 ও r = 1?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"2"},{"key":"c","text":"12"},{"key":"d","text":"24"}]$j$::jsonb, 'engine:HM2.5.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 2) and not exists (select 1 from questions x where x.body = $j$$(x + 2)^n$ এর বিস্তৃতিতে $x^{n-r}$ এর সহগ কত, যখন n = 6 ও r = 1?$j$ and x.source_note = 'engine:HM2.5.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T(r+1) = nCr x^(n−r) 2ʳ।
সহগ = 6 × 2 = 12।

অন্যগুলো কেন নয়:
- **ক:** 2 এর ঘাত r গুণ।
- **খ:** nCr গুণ।
- **ঘ:** A common slip value — recheck each step.

> পদের ক্রম r + 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(x + 2)^n$ এর বিস্তৃতিতে $x^{n-r}$ এর সহগ কত, যখন n = 5 ও r = 2?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20"},{"key":"b","text":"10"},{"key":"c","text":"4"},{"key":"d","text":"40"}]$j$::jsonb, 'engine:HM2.5.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 2) and not exists (select 1 from questions x where x.body = $j$$(x + 2)^n$ এর বিস্তৃতিতে $x^{n-r}$ এর সহগ কত, যখন n = 5 ও r = 2?$j$ and x.source_note = 'engine:HM2.5.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T(r+1) = nCr x^(n−r) 2ʳ।
সহগ = 10 × 4 = 40।

অন্যগুলো কেন নয়:
- **ক:** ঘাত r।
- **খ:** 2 এর ঘাত r গুণ।
- **গ:** nCr গুণ।

> পদের ক্রম r + 1।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.5.1.t010', pg_temp.tid('hmath2', 5, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.5.1.t010","topic":1,"level":2,"vars":{"n":{"set":[4,5,6,7]}},"variants":[{"stems":["$(2 + x)^n$ এর বিস্তৃতিতে সবগুলো সহগের যোগফল কত, যখন n = {n}?"],"answer":"3^n","format":"int","positive":true,"distractors":[{"expr":"2^n","why":"x = 1 বসাও: (2 + 1)ⁿ।"},{"expr":"n+1","why":"পদসংখ্যা নয়।"},{"expr":"3*n","why":"ঘাত।"}],"solution":["x = 1 বসালে (2 + 1)ⁿ।","= 3 এর ঘাত {n} = {=3^n}।"]}],"concept":["সহগের যোগফল = x = 1 এ মান।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(2 + x)^n$ এর বিস্তৃতিতে সবগুলো সহগের যোগফল কত, যখন n = 6?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7"},{"key":"b","text":"729"},{"key":"c","text":"18"},{"key":"d","text":"64"}]$j$::jsonb, 'engine:HM2.5.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$$(2 + x)^n$ এর বিস্তৃতিতে সবগুলো সহগের যোগফল কত, যখন n = 6?$j$ and x.source_note = 'engine:HM2.5.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$x = 1 বসালে (2 + 1)ⁿ।
= 3 এর ঘাত 6 = 729।

অন্যগুলো কেন নয়:
- **ক:** পদসংখ্যা নয়।
- **গ:** ঘাত।
- **ঘ:** x = 1 বসাও: (2 + 1)ⁿ।

> সহগের যোগফল = x = 1 এ মান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(2 + x)^n$ এর বিস্তৃতিতে সবগুলো সহগের যোগফল কত, যখন n = 6?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"729"},{"key":"b","text":"18"},{"key":"c","text":"64"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:HM2.5.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$$(2 + x)^n$ এর বিস্তৃতিতে সবগুলো সহগের যোগফল কত, যখন n = 6?$j$ and x.source_note = 'engine:HM2.5.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$x = 1 বসালে (2 + 1)ⁿ।
= 3 এর ঘাত 6 = 729।

অন্যগুলো কেন নয়:
- **খ:** ঘাত।
- **গ:** x = 1 বসাও: (2 + 1)ⁿ।
- **ঘ:** পদসংখ্যা নয়।

> সহগের যোগফল = x = 1 এ মান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(2 + x)^n$ এর বিস্তৃতিতে সবগুলো সহগের যোগফল কত, যখন n = 5?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"32"},{"key":"b","text":"6"},{"key":"c","text":"15"},{"key":"d","text":"243"}]$j$::jsonb, 'engine:HM2.5.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$$(2 + x)^n$ এর বিস্তৃতিতে সবগুলো সহগের যোগফল কত, যখন n = 5?$j$ and x.source_note = 'engine:HM2.5.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$x = 1 বসালে (2 + 1)ⁿ।
= 3 এর ঘাত 5 = 243।

অন্যগুলো কেন নয়:
- **ক:** x = 1 বসাও: (2 + 1)ⁿ।
- **খ:** পদসংখ্যা নয়।
- **গ:** ঘাত।

> সহগের যোগফল = x = 1 এ মান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(2 + x)^n$ এর বিস্তৃতিতে সবগুলো সহগের যোগফল কত, যখন n = 4?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12"},{"key":"b","text":"5"},{"key":"c","text":"16"},{"key":"d","text":"81"}]$j$::jsonb, 'engine:HM2.5.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$$(2 + x)^n$ এর বিস্তৃতিতে সবগুলো সহগের যোগফল কত, যখন n = 4?$j$ and x.source_note = 'engine:HM2.5.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$x = 1 বসালে (2 + 1)ⁿ।
= 3 এর ঘাত 4 = 81।

অন্যগুলো কেন নয়:
- **ক:** ঘাত।
- **খ:** পদসংখ্যা নয়।
- **গ:** x = 1 বসাও: (2 + 1)ⁿ।

> সহগের যোগফল = x = 1 এ মান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(2 + x)^n$ এর বিস্তৃতিতে সবগুলো সহগের যোগফল কত, যখন n = 6?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"64"},{"key":"b","text":"7"},{"key":"c","text":"18"},{"key":"d","text":"729"}]$j$::jsonb, 'engine:HM2.5.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$$(2 + x)^n$ এর বিস্তৃতিতে সবগুলো সহগের যোগফল কত, যখন n = 6?$j$ and x.source_note = 'engine:HM2.5.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$x = 1 বসালে (2 + 1)ⁿ।
= 3 এর ঘাত 6 = 729।

অন্যগুলো কেন নয়:
- **ক:** x = 1 বসাও: (2 + 1)ⁿ।
- **খ:** পদসংখ্যা নয়।
- **গ:** ঘাত।

> সহগের যোগফল = x = 1 এ মান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(2 + x)^n$ এর বিস্তৃতিতে সবগুলো সহগের যোগফল কত, যখন n = 5?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"32"},{"key":"c","text":"15"},{"key":"d","text":"243"}]$j$::jsonb, 'engine:HM2.5.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$$(2 + x)^n$ এর বিস্তৃতিতে সবগুলো সহগের যোগফল কত, যখন n = 5?$j$ and x.source_note = 'engine:HM2.5.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$x = 1 বসালে (2 + 1)ⁿ।
= 3 এর ঘাত 5 = 243।

অন্যগুলো কেন নয়:
- **ক:** পদসংখ্যা নয়।
- **খ:** x = 1 বসাও: (2 + 1)ⁿ।
- **গ:** ঘাত।

> সহগের যোগফল = x = 1 এ মান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(2 + x)^n$ এর বিস্তৃতিতে সবগুলো সহগের যোগফল কত, যখন n = 4?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12"},{"key":"b","text":"5"},{"key":"c","text":"81"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:HM2.5.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$$(2 + x)^n$ এর বিস্তৃতিতে সবগুলো সহগের যোগফল কত, যখন n = 4?$j$ and x.source_note = 'engine:HM2.5.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$x = 1 বসালে (2 + 1)ⁿ।
= 3 এর ঘাত 4 = 81।

অন্যগুলো কেন নয়:
- **ক:** ঘাত।
- **খ:** পদসংখ্যা নয়।
- **ঘ:** x = 1 বসাও: (2 + 1)ⁿ।

> সহগের যোগফল = x = 1 এ মান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(2 + x)^n$ এর বিস্তৃতিতে সবগুলো সহগের যোগফল কত, যখন n = 6?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7"},{"key":"b","text":"64"},{"key":"c","text":"729"},{"key":"d","text":"18"}]$j$::jsonb, 'engine:HM2.5.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$$(2 + x)^n$ এর বিস্তৃতিতে সবগুলো সহগের যোগফল কত, যখন n = 6?$j$ and x.source_note = 'engine:HM2.5.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$x = 1 বসালে (2 + 1)ⁿ।
= 3 এর ঘাত 6 = 729।

অন্যগুলো কেন নয়:
- **ক:** পদসংখ্যা নয়।
- **খ:** x = 1 বসাও: (2 + 1)ⁿ।
- **ঘ:** ঘাত।

> সহগের যোগফল = x = 1 এ মান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(2 + x)^n$ এর বিস্তৃতিতে সবগুলো সহগের যোগফল কত, যখন n = 4?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"81"},{"key":"c","text":"12"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM2.5.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$$(2 + x)^n$ এর বিস্তৃতিতে সবগুলো সহগের যোগফল কত, যখন n = 4?$j$ and x.source_note = 'engine:HM2.5.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$x = 1 বসালে (2 + 1)ⁿ।
= 3 এর ঘাত 4 = 81।

অন্যগুলো কেন নয়:
- **ক:** x = 1 বসাও: (2 + 1)ⁿ।
- **গ:** ঘাত।
- **ঘ:** পদসংখ্যা নয়।

> সহগের যোগফল = x = 1 এ মান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(2 + x)^n$ এর বিস্তৃতিতে সবগুলো সহগের যোগফল কত, যখন n = 7?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"128"},{"key":"b","text":"21"},{"key":"c","text":"2187"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HM2.5.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$$(2 + x)^n$ এর বিস্তৃতিতে সবগুলো সহগের যোগফল কত, যখন n = 7?$j$ and x.source_note = 'engine:HM2.5.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$x = 1 বসালে (2 + 1)ⁿ।
= 3 এর ঘাত 7 = 2187।

অন্যগুলো কেন নয়:
- **ক:** x = 1 বসাও: (2 + 1)ⁿ।
- **খ:** ঘাত।
- **ঘ:** পদসংখ্যা নয়।

> সহগের যোগফল = x = 1 এ মান।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.6.1.t010', pg_temp.tid('hmath2', 6, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.6.1.t010","topic":1,"level":2,"vars":{"a":{"set":[1,2,3,4]},"x":{"set":[1,4,9]}},"variants":[{"stems":["$y^2 = {=4*a}x$ পরাবৃত্তের যে বিন্দুর ভুজ {x}, তার উপকেন্দ্রিক দূরত্ব কত?"],"answer":"x + a","format":"int","positive":true,"distractors":[{"expr":"x","why":"উপকেন্দ্রিক দূরত্ব = x + a।"},{"expr":"x - a","why":"দিকাক্ষ থেকে দূরত্ব x + a।"},{"expr":"4*a","why":"এটা উপকেন্দ্রিক লম্ব।"}],"solution":["উপকেন্দ্রিক দূরত্ব = দিকাক্ষ থেকে দূরত্ব = x + a।","= {x} + {a} = {=x+a}।"]}],"concept":["পরাবৃত্তের সংজ্ঞাগত ধর্ম।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$y^2 = 4x$ পরাবৃত্তের যে বিন্দুর ভুজ 9, তার উপকেন্দ্রিক দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9"},{"key":"b","text":"4"},{"key":"c","text":"8"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:HM2.6.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 1) and not exists (select 1 from questions x where x.body = $j$$y^2 = 4x$ পরাবৃত্তের যে বিন্দুর ভুজ 9, তার উপকেন্দ্রিক দূরত্ব কত?$j$ and x.source_note = 'engine:HM2.6.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$উপকেন্দ্রিক দূরত্ব = দিকাক্ষ থেকে দূরত্ব = x + a।
= 9 + 1 = 10।

অন্যগুলো কেন নয়:
- **ক:** উপকেন্দ্রিক দূরত্ব = x + a।
- **খ:** এটা উপকেন্দ্রিক লম্ব।
- **গ:** দিকাক্ষ থেকে দূরত্ব x + a।

> পরাবৃত্তের সংজ্ঞাগত ধর্ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$y^2 = 8x$ পরাবৃত্তের যে বিন্দুর ভুজ 1, তার উপকেন্দ্রিক দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"3"},{"key":"c","text":"1"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM2.6.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 1) and not exists (select 1 from questions x where x.body = $j$$y^2 = 8x$ পরাবৃত্তের যে বিন্দুর ভুজ 1, তার উপকেন্দ্রিক দূরত্ব কত?$j$ and x.source_note = 'engine:HM2.6.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$উপকেন্দ্রিক দূরত্ব = দিকাক্ষ থেকে দূরত্ব = x + a।
= 1 + 2 = 3।

অন্যগুলো কেন নয়:
- **ক:** এটা উপকেন্দ্রিক লম্ব।
- **গ:** উপকেন্দ্রিক দূরত্ব = x + a।
- **ঘ:** A common slip value — recheck each step.

> পরাবৃত্তের সংজ্ঞাগত ধর্ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$y^2 = 16x$ পরাবৃত্তের যে বিন্দুর ভুজ 1, তার উপকেন্দ্রিক দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"16"},{"key":"c","text":"1"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM2.6.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 1) and not exists (select 1 from questions x where x.body = $j$$y^2 = 16x$ পরাবৃত্তের যে বিন্দুর ভুজ 1, তার উপকেন্দ্রিক দূরত্ব কত?$j$ and x.source_note = 'engine:HM2.6.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$উপকেন্দ্রিক দূরত্ব = দিকাক্ষ থেকে দূরত্ব = x + a।
= 1 + 4 = 5।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** এটা উপকেন্দ্রিক লম্ব।
- **গ:** উপকেন্দ্রিক দূরত্ব = x + a।

> পরাবৃত্তের সংজ্ঞাগত ধর্ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$y^2 = 8x$ পরাবৃত্তের যে বিন্দুর ভুজ 4, তার উপকেন্দ্রিক দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"8"},{"key":"c","text":"6"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM2.6.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 1) and not exists (select 1 from questions x where x.body = $j$$y^2 = 8x$ পরাবৃত্তের যে বিন্দুর ভুজ 4, তার উপকেন্দ্রিক দূরত্ব কত?$j$ and x.source_note = 'engine:HM2.6.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$উপকেন্দ্রিক দূরত্ব = দিকাক্ষ থেকে দূরত্ব = x + a।
= 4 + 2 = 6।

অন্যগুলো কেন নয়:
- **ক:** দিকাক্ষ থেকে দূরত্ব x + a।
- **খ:** এটা উপকেন্দ্রিক লম্ব।
- **ঘ:** উপকেন্দ্রিক দূরত্ব = x + a।

> পরাবৃত্তের সংজ্ঞাগত ধর্ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$y^2 = 16x$ পরাবৃত্তের যে বিন্দুর ভুজ 4, তার উপকেন্দ্রিক দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0"},{"key":"b","text":"8"},{"key":"c","text":"4"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:HM2.6.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 1) and not exists (select 1 from questions x where x.body = $j$$y^2 = 16x$ পরাবৃত্তের যে বিন্দুর ভুজ 4, তার উপকেন্দ্রিক দূরত্ব কত?$j$ and x.source_note = 'engine:HM2.6.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$উপকেন্দ্রিক দূরত্ব = দিকাক্ষ থেকে দূরত্ব = x + a।
= 4 + 4 = 8।

অন্যগুলো কেন নয়:
- **ক:** দিকাক্ষ থেকে দূরত্ব x + a।
- **গ:** উপকেন্দ্রিক দূরত্ব = x + a।
- **ঘ:** এটা উপকেন্দ্রিক লম্ব।

> পরাবৃত্তের সংজ্ঞাগত ধর্ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$y^2 = 8x$ পরাবৃত্তের যে বিন্দুর ভুজ 4, তার উপকেন্দ্রিক দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"2"},{"key":"c","text":"4"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM2.6.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 1) and not exists (select 1 from questions x where x.body = $j$$y^2 = 8x$ পরাবৃত্তের যে বিন্দুর ভুজ 4, তার উপকেন্দ্রিক দূরত্ব কত?$j$ and x.source_note = 'engine:HM2.6.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$উপকেন্দ্রিক দূরত্ব = দিকাক্ষ থেকে দূরত্ব = x + a।
= 4 + 2 = 6।

অন্যগুলো কেন নয়:
- **ক:** এটা উপকেন্দ্রিক লম্ব।
- **খ:** দিকাক্ষ থেকে দূরত্ব x + a।
- **গ:** উপকেন্দ্রিক দূরত্ব = x + a।

> পরাবৃত্তের সংজ্ঞাগত ধর্ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$y^2 = 8x$ পরাবৃত্তের যে বিন্দুর ভুজ 4, তার উপকেন্দ্রিক দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"2"},{"key":"c","text":"6"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HM2.6.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 1) and not exists (select 1 from questions x where x.body = $j$$y^2 = 8x$ পরাবৃত্তের যে বিন্দুর ভুজ 4, তার উপকেন্দ্রিক দূরত্ব কত?$j$ and x.source_note = 'engine:HM2.6.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$উপকেন্দ্রিক দূরত্ব = দিকাক্ষ থেকে দূরত্ব = x + a।
= 4 + 2 = 6।

অন্যগুলো কেন নয়:
- **ক:** উপকেন্দ্রিক দূরত্ব = x + a।
- **খ:** দিকাক্ষ থেকে দূরত্ব x + a।
- **ঘ:** এটা উপকেন্দ্রিক লম্ব।

> পরাবৃত্তের সংজ্ঞাগত ধর্ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$y^2 = 8x$ পরাবৃত্তের যে বিন্দুর ভুজ 1, তার উপকেন্দ্রিক দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"1"},{"key":"c","text":"8"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM2.6.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 1) and not exists (select 1 from questions x where x.body = $j$$y^2 = 8x$ পরাবৃত্তের যে বিন্দুর ভুজ 1, তার উপকেন্দ্রিক দূরত্ব কত?$j$ and x.source_note = 'engine:HM2.6.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$উপকেন্দ্রিক দূরত্ব = দিকাক্ষ থেকে দূরত্ব = x + a।
= 1 + 2 = 3।

অন্যগুলো কেন নয়:
- **খ:** উপকেন্দ্রিক দূরত্ব = x + a।
- **গ:** এটা উপকেন্দ্রিক লম্ব।
- **ঘ:** A common slip value — recheck each step.

> পরাবৃত্তের সংজ্ঞাগত ধর্ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$y^2 = 4x$ পরাবৃত্তের যে বিন্দুর ভুজ 4, তার উপকেন্দ্রিক দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"3"},{"key":"c","text":"4"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM2.6.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 1) and not exists (select 1 from questions x where x.body = $j$$y^2 = 4x$ পরাবৃত্তের যে বিন্দুর ভুজ 4, তার উপকেন্দ্রিক দূরত্ব কত?$j$ and x.source_note = 'engine:HM2.6.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$উপকেন্দ্রিক দূরত্ব = দিকাক্ষ থেকে দূরত্ব = x + a।
= 4 + 1 = 5।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** দিকাক্ষ থেকে দূরত্ব x + a।
- **গ:** উপকেন্দ্রিক দূরত্ব = x + a।

> পরাবৃত্তের সংজ্ঞাগত ধর্ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$y^2 = 4x$ পরাবৃত্তের যে বিন্দুর ভুজ 1, তার উপকেন্দ্রিক দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"0"},{"key":"c","text":"2"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM2.6.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 1) and not exists (select 1 from questions x where x.body = $j$$y^2 = 4x$ পরাবৃত্তের যে বিন্দুর ভুজ 1, তার উপকেন্দ্রিক দূরত্ব কত?$j$ and x.source_note = 'engine:HM2.6.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$উপকেন্দ্রিক দূরত্ব = দিকাক্ষ থেকে দূরত্ব = x + a।
= 1 + 1 = 2।

অন্যগুলো কেন নয়:
- **ক:** এটা উপকেন্দ্রিক লম্ব।
- **খ:** দিকাক্ষ থেকে দূরত্ব x + a।
- **ঘ:** উপকেন্দ্রিক দূরত্ব = x + a।

> পরাবৃত্তের সংজ্ঞাগত ধর্ম।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.6.2.t010', pg_temp.tid('hmath2', 6, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.6.2.t010","topic":2,"level":2,"vars":{"a":{"set":[3,4,5,6]},"b":{"set":[1,2,3]}},"variants":[{"stems":["$\\frac{x^2}{{=a*a}} + \\frac{y^2}{{=b*b}} = 1$ উপবৃত্তের ক্ষুদ্রাক্ষের দৈর্ঘ্য কত?"],"answer":"2*b","format":"int","positive":true,"distractors":[{"expr":"2*a","why":"এটা বৃহদাক্ষ (a > b)।"},{"expr":"b","why":"দৈর্ঘ্য 2b।"},{"expr":"b*b","why":"বর্গমূল।"}],"solution":["b² = {=b*b} → b = {b}।","ক্ষুদ্রাক্ষ = 2b = {=2*b}।"]}],"concept":["উপবৃত্তের ক্ষেত্রফল πab।"],"constraints":["a > b"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{25} + \frac{y^2}{9} = 1$ উপবৃত্তের ক্ষুদ্রাক্ষের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9"},{"key":"b","text":"10"},{"key":"c","text":"6"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM2.6.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{25} + \frac{y^2}{9} = 1$ উপবৃত্তের ক্ষুদ্রাক্ষের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$b² = 9 → b = 3।
ক্ষুদ্রাক্ষ = 2b = 6।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল।
- **খ:** এটা বৃহদাক্ষ (a > b)।
- **ঘ:** দৈর্ঘ্য 2b।

> উপবৃত্তের ক্ষেত্রফল πab।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{25} + \frac{y^2}{9} = 1$ উপবৃত্তের ক্ষুদ্রাক্ষের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"10"},{"key":"c","text":"9"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM2.6.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{25} + \frac{y^2}{9} = 1$ উপবৃত্তের ক্ষুদ্রাক্ষের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$b² = 9 → b = 3।
ক্ষুদ্রাক্ষ = 2b = 6।

অন্যগুলো কেন নয়:
- **ক:** দৈর্ঘ্য 2b।
- **খ:** এটা বৃহদাক্ষ (a > b)।
- **গ:** বর্গমূল।

> উপবৃত্তের ক্ষেত্রফল πab।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{36} + \frac{y^2}{1} = 1$ উপবৃত্তের ক্ষুদ্রাক্ষের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"12"},{"key":"c","text":"4"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM2.6.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{36} + \frac{y^2}{1} = 1$ উপবৃত্তের ক্ষুদ্রাক্ষের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$b² = 1 → b = 1।
ক্ষুদ্রাক্ষ = 2b = 2।

অন্যগুলো কেন নয়:
- **ক:** দৈর্ঘ্য 2b।
- **খ:** এটা বৃহদাক্ষ (a > b)।
- **গ:** A common slip value — recheck each step.

> উপবৃত্তের ক্ষেত্রফল πab।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{25} + \frac{y^2}{9} = 1$ উপবৃত্তের ক্ষুদ্রাক্ষের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"3"},{"key":"c","text":"10"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:HM2.6.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{25} + \frac{y^2}{9} = 1$ উপবৃত্তের ক্ষুদ্রাক্ষের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$b² = 9 → b = 3।
ক্ষুদ্রাক্ষ = 2b = 6।

অন্যগুলো কেন নয়:
- **খ:** দৈর্ঘ্য 2b।
- **গ:** এটা বৃহদাক্ষ (a > b)।
- **ঘ:** বর্গমূল।

> উপবৃত্তের ক্ষেত্রফল πab।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{9} + \frac{y^2}{4} = 1$ উপবৃত্তের ক্ষুদ্রাক্ষের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"2"},{"key":"c","text":"4"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM2.6.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{9} + \frac{y^2}{4} = 1$ উপবৃত্তের ক্ষুদ্রাক্ষের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$b² = 4 → b = 2।
ক্ষুদ্রাক্ষ = 2b = 4।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** দৈর্ঘ্য 2b।
- **ঘ:** এটা বৃহদাক্ষ (a > b)।

> উপবৃত্তের ক্ষেত্রফল πab।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{9} + \frac{y^2}{4} = 1$ উপবৃত্তের ক্ষুদ্রাক্ষের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"6"},{"key":"c","text":"2"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM2.6.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{9} + \frac{y^2}{4} = 1$ উপবৃত্তের ক্ষুদ্রাক্ষের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$b² = 4 → b = 2।
ক্ষুদ্রাক্ষ = 2b = 4।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** এটা বৃহদাক্ষ (a > b)।
- **গ:** দৈর্ঘ্য 2b।

> উপবৃত্তের ক্ষেত্রফল πab।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{16} + \frac{y^2}{4} = 1$ উপবৃত্তের ক্ষুদ্রাক্ষের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"8"},{"key":"c","text":"5"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM2.6.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{16} + \frac{y^2}{4} = 1$ উপবৃত্তের ক্ষুদ্রাক্ষের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$b² = 4 → b = 2।
ক্ষুদ্রাক্ষ = 2b = 4।

অন্যগুলো কেন নয়:
- **ক:** দৈর্ঘ্য 2b।
- **খ:** এটা বৃহদাক্ষ (a > b)।
- **গ:** A common slip value — recheck each step.

> উপবৃত্তের ক্ষেত্রফল πab।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{25} + \frac{y^2}{4} = 1$ উপবৃত্তের ক্ষুদ্রাক্ষের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"8"},{"key":"c","text":"10"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM2.6.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{25} + \frac{y^2}{4} = 1$ উপবৃত্তের ক্ষুদ্রাক্ষের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$b² = 4 → b = 2।
ক্ষুদ্রাক্ষ = 2b = 4।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** এটা বৃহদাক্ষ (a > b)।
- **ঘ:** দৈর্ঘ্য 2b।

> উপবৃত্তের ক্ষেত্রফল πab।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{16} + \frac{y^2}{4} = 1$ উপবৃত্তের ক্ষুদ্রাক্ষের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"2"},{"key":"c","text":"4"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM2.6.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{16} + \frac{y^2}{4} = 1$ উপবৃত্তের ক্ষুদ্রাক্ষের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$b² = 4 → b = 2।
ক্ষুদ্রাক্ষ = 2b = 4।

অন্যগুলো কেন নয়:
- **ক:** এটা বৃহদাক্ষ (a > b)।
- **খ:** দৈর্ঘ্য 2b।
- **ঘ:** A common slip value — recheck each step.

> উপবৃত্তের ক্ষেত্রফল πab।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{16} + \frac{y^2}{1} = 1$ উপবৃত্তের ক্ষুদ্রাক্ষের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"1"},{"key":"c","text":"8"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM2.6.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{16} + \frac{y^2}{1} = 1$ উপবৃত্তের ক্ষুদ্রাক্ষের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$b² = 1 → b = 1।
ক্ষুদ্রাক্ষ = 2b = 2।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** দৈর্ঘ্য 2b।
- **গ:** এটা বৃহদাক্ষ (a > b)।

> উপবৃত্তের ক্ষেত্রফল πab।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.6.3.t010', pg_temp.tid('hmath2', 6, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.6.3.t010","topic":3,"level":2,"vars":{"a":{"set":[2,3,4]},"b":{"set":[1,2,3]}},"variants":[{"stems":["$\\frac{x^2}{{=a*a}} - \\frac{y^2}{{=b*b}} = 1$ অধিবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?"],"answer":"2*b*b/a","format":"frac","positive":true,"distractors":[{"expr":"2*a*a/b","why":"2b²/a।"},{"expr":"b*b/a","why":"2 গুণ।"},{"expr":"2*b/a","why":"b² নিতে হবে।"}],"solution":["উপকেন্দ্রিক লম্ব = 2b²/a।","= 2 × {=b*b}/{a} = {=2*b*b/a|frac}।"]}],"concept":["অধিবৃত্তেও উপকেন্দ্রিক লম্ব 2b²/a।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{4} - \frac{y^2}{4} = 1$ অধিবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"8"},{"key":"c","text":"5"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM2.6.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 3) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{4} - \frac{y^2}{4} = 1$ অধিবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$উপকেন্দ্রিক লম্ব = 2b²/a।
= 2 × 4/2 = 4।

অন্যগুলো কেন নয়:
- **ক:** 2 গুণ।
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> অধিবৃত্তেও উপকেন্দ্রিক লম্ব 2b²/a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{16} - \frac{y^2}{1} = 1$ অধিবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{2}$"},{"key":"b","text":"32"},{"key":"c","text":"1"},{"key":"d","text":"$\\frac{1}{4}$"}]$j$::jsonb, 'engine:HM2.6.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 3) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{16} - \frac{y^2}{1} = 1$ অধিবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$উপকেন্দ্রিক লম্ব = 2b²/a।
= 2 × 1/4 = $\frac{1}{2}$।

অন্যগুলো কেন নয়:
- **খ:** 2b²/a।
- **গ:** A common slip value — recheck each step.
- **ঘ:** 2 গুণ।

> অধিবৃত্তেও উপকেন্দ্রিক লম্ব 2b²/a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{4} - \frac{y^2}{4} = 1$ অধিবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"4"},{"key":"c","text":"2"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HM2.6.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 3) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{4} - \frac{y^2}{4} = 1$ অধিবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$উপকেন্দ্রিক লম্ব = 2b²/a।
= 2 × 4/2 = 4।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** 2 গুণ।
- **ঘ:** A common slip value — recheck each step.

> অধিবৃত্তেও উপকেন্দ্রিক লম্ব 2b²/a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{9} - \frac{y^2}{9} = 1$ অধিবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"2"},{"key":"c","text":"12"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM2.6.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 3) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{9} - \frac{y^2}{9} = 1$ অধিবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$উপকেন্দ্রিক লম্ব = 2b²/a।
= 2 × 9/3 = 6।

অন্যগুলো কেন নয়:
- **খ:** b² নিতে হবে।
- **গ:** A common slip value — recheck each step.
- **ঘ:** 2 গুণ।

> অধিবৃত্তেও উপকেন্দ্রিক লম্ব 2b²/a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{16} - \frac{y^2}{9} = 1$ অধিবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{9}{4}$"},{"key":"b","text":"$\\frac{9}{2}$"},{"key":"c","text":"$\\frac{32}{3}$"},{"key":"d","text":"$\\frac{3}{2}$"}]$j$::jsonb, 'engine:HM2.6.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 3) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{16} - \frac{y^2}{9} = 1$ অধিবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$উপকেন্দ্রিক লম্ব = 2b²/a।
= 2 × 9/4 = $\frac{9}{2}$।

অন্যগুলো কেন নয়:
- **ক:** 2 গুণ।
- **গ:** 2b²/a।
- **ঘ:** b² নিতে হবে।

> অধিবৃত্তেও উপকেন্দ্রিক লম্ব 2b²/a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{4} - \frac{y^2}{1} = 1$ অধিবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"8"},{"key":"c","text":"1"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb, 'engine:HM2.6.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 3) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{4} - \frac{y^2}{1} = 1$ অধিবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$উপকেন্দ্রিক লম্ব = 2b²/a।
= 2 × 1/2 = 1।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** 2b²/a।
- **ঘ:** 2 গুণ।

> অধিবৃত্তেও উপকেন্দ্রিক লম্ব 2b²/a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{16} - \frac{y^2}{1} = 1$ অধিবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{4}$"},{"key":"b","text":"32"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM2.6.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 3) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{16} - \frac{y^2}{1} = 1$ অধিবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$উপকেন্দ্রিক লম্ব = 2b²/a।
= 2 × 1/4 = $\frac{1}{2}$।

অন্যগুলো কেন নয়:
- **ক:** 2 গুণ।
- **খ:** 2b²/a।
- **ঘ:** A common slip value — recheck each step.

> অধিবৃত্তেও উপকেন্দ্রিক লম্ব 2b²/a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{4} - \frac{y^2}{4} = 1$ অধিবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"5"},{"key":"c","text":"8"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM2.6.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 3) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{4} - \frac{y^2}{4} = 1$ অধিবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$উপকেন্দ্রিক লম্ব = 2b²/a।
= 2 × 4/2 = 4।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** 2 গুণ।

> অধিবৃত্তেও উপকেন্দ্রিক লম্ব 2b²/a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{16} - \frac{y^2}{4} = 1$ অধিবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"2"},{"key":"c","text":"16"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM2.6.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 3) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{16} - \frac{y^2}{4} = 1$ অধিবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$উপকেন্দ্রিক লম্ব = 2b²/a।
= 2 × 4/4 = 2।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** 2b²/a।
- **ঘ:** 2 গুণ।

> অধিবৃত্তেও উপকেন্দ্রিক লম্ব 2b²/a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{4} - \frac{y^2}{4} = 1$ অধিবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"5"},{"key":"c","text":"4"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HM2.6.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 3) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{4} - \frac{y^2}{4} = 1$ অধিবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$উপকেন্দ্রিক লম্ব = 2b²/a।
= 2 × 4/2 = 4।

অন্যগুলো কেন নয়:
- **ক:** 2 গুণ।
- **খ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> অধিবৃত্তেও উপকেন্দ্রিক লম্ব 2b²/a।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.7.4.t010', pg_temp.tid('hmath2', 7, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.7.4.t010","topic":4,"level":2,"vars":{"k":{"set":[2,3,4]}},"variants":[{"stems":["0 < θ < 2π ব্যবধিতে $\\cos {k}\\theta = 1$ সমীকরণের কয়টি সমাধান আছে? (k = {k})"],"answer":"k-1","format":"int","positive":true,"distractors":[{"expr":"k","why":"θ = 0 ও 2π বাদ (খোলা ব্যবধি)।"},{"expr":"k+1","why":"প্রান্তবিন্দু বাদ।"},{"expr":"2*k","why":"kθ = 2nπ।"}],"solution":["kθ = 2nπ → θ = 2nπ/{k}।","0 < θ < 2π → n = 1, …, {=k-1}: {=k-1}টি।"]}],"concept":["খোলা বনাম বদ্ধ ব্যবধি লক্ষ করো।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 < θ < 2π ব্যবধিতে $\cos 3\theta = 1$ সমীকরণের কয়টি সমাধান আছে? (k = 3)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"6"},{"key":"c","text":"3"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM2.7.4.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 4) and not exists (select 1 from questions x where x.body = $j$0 < θ < 2π ব্যবধিতে $\cos 3\theta = 1$ সমীকরণের কয়টি সমাধান আছে? (k = 3)$j$ and x.source_note = 'engine:HM2.7.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$kθ = 2nπ → θ = 2nπ/3।
0 < θ < 2π → n = 1, …, 2: 2টি।

অন্যগুলো কেন নয়:
- **খ:** kθ = 2nπ।
- **গ:** θ = 0 ও 2π বাদ (খোলা ব্যবধি)।
- **ঘ:** প্রান্তবিন্দু বাদ।

> খোলা বনাম বদ্ধ ব্যবধি লক্ষ করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 < θ < 2π ব্যবধিতে $\cos 2\theta = 1$ সমীকরণের কয়টি সমাধান আছে? (k = 2)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"4"},{"key":"c","text":"3"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM2.7.4.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 4) and not exists (select 1 from questions x where x.body = $j$0 < θ < 2π ব্যবধিতে $\cos 2\theta = 1$ সমীকরণের কয়টি সমাধান আছে? (k = 2)$j$ and x.source_note = 'engine:HM2.7.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$kθ = 2nπ → θ = 2nπ/2।
0 < θ < 2π → n = 1, …, 1: 1টি।

অন্যগুলো কেন নয়:
- **খ:** kθ = 2nπ।
- **গ:** প্রান্তবিন্দু বাদ।
- **ঘ:** θ = 0 ও 2π বাদ (খোলা ব্যবধি)।

> খোলা বনাম বদ্ধ ব্যবধি লক্ষ করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 < θ < 2π ব্যবধিতে $\cos 3\theta = 1$ সমীকরণের কয়টি সমাধান আছে? (k = 3)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"2"},{"key":"c","text":"6"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM2.7.4.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 4) and not exists (select 1 from questions x where x.body = $j$0 < θ < 2π ব্যবধিতে $\cos 3\theta = 1$ সমীকরণের কয়টি সমাধান আছে? (k = 3)$j$ and x.source_note = 'engine:HM2.7.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$kθ = 2nπ → θ = 2nπ/3।
0 < θ < 2π → n = 1, …, 2: 2টি।

অন্যগুলো কেন নয়:
- **ক:** প্রান্তবিন্দু বাদ।
- **গ:** kθ = 2nπ।
- **ঘ:** θ = 0 ও 2π বাদ (খোলা ব্যবধি)।

> খোলা বনাম বদ্ধ ব্যবধি লক্ষ করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 < θ < 2π ব্যবধিতে $\cos 4\theta = 1$ সমীকরণের কয়টি সমাধান আছে? (k = 4)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"3"},{"key":"c","text":"8"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM2.7.4.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 4) and not exists (select 1 from questions x where x.body = $j$0 < θ < 2π ব্যবধিতে $\cos 4\theta = 1$ সমীকরণের কয়টি সমাধান আছে? (k = 4)$j$ and x.source_note = 'engine:HM2.7.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$kθ = 2nπ → θ = 2nπ/4।
0 < θ < 2π → n = 1, …, 3: 3টি।

অন্যগুলো কেন নয়:
- **ক:** প্রান্তবিন্দু বাদ।
- **গ:** kθ = 2nπ।
- **ঘ:** θ = 0 ও 2π বাদ (খোলা ব্যবধি)।

> খোলা বনাম বদ্ধ ব্যবধি লক্ষ করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 < θ < 2π ব্যবধিতে $\cos 4\theta = 1$ সমীকরণের কয়টি সমাধান আছে? (k = 4)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"8"},{"key":"c","text":"3"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM2.7.4.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 4) and not exists (select 1 from questions x where x.body = $j$0 < θ < 2π ব্যবধিতে $\cos 4\theta = 1$ সমীকরণের কয়টি সমাধান আছে? (k = 4)$j$ and x.source_note = 'engine:HM2.7.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$kθ = 2nπ → θ = 2nπ/4।
0 < θ < 2π → n = 1, …, 3: 3টি।

অন্যগুলো কেন নয়:
- **ক:** θ = 0 ও 2π বাদ (খোলা ব্যবধি)।
- **খ:** kθ = 2nπ।
- **ঘ:** প্রান্তবিন্দু বাদ।

> খোলা বনাম বদ্ধ ব্যবধি লক্ষ করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 < θ < 2π ব্যবধিতে $\cos 4\theta = 1$ সমীকরণের কয়টি সমাধান আছে? (k = 4)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"5"},{"key":"c","text":"8"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM2.7.4.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 4) and not exists (select 1 from questions x where x.body = $j$0 < θ < 2π ব্যবধিতে $\cos 4\theta = 1$ সমীকরণের কয়টি সমাধান আছে? (k = 4)$j$ and x.source_note = 'engine:HM2.7.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$kθ = 2nπ → θ = 2nπ/4।
0 < θ < 2π → n = 1, …, 3: 3টি।

অন্যগুলো কেন নয়:
- **খ:** প্রান্তবিন্দু বাদ।
- **গ:** kθ = 2nπ।
- **ঘ:** θ = 0 ও 2π বাদ (খোলা ব্যবধি)।

> খোলা বনাম বদ্ধ ব্যবধি লক্ষ করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 < θ < 2π ব্যবধিতে $\cos 3\theta = 1$ সমীকরণের কয়টি সমাধান আছে? (k = 3)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"4"},{"key":"c","text":"6"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM2.7.4.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 4) and not exists (select 1 from questions x where x.body = $j$0 < θ < 2π ব্যবধিতে $\cos 3\theta = 1$ সমীকরণের কয়টি সমাধান আছে? (k = 3)$j$ and x.source_note = 'engine:HM2.7.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$kθ = 2nπ → θ = 2nπ/3।
0 < θ < 2π → n = 1, …, 2: 2টি।

অন্যগুলো কেন নয়:
- **ক:** θ = 0 ও 2π বাদ (খোলা ব্যবধি)।
- **খ:** প্রান্তবিন্দু বাদ।
- **গ:** kθ = 2nπ।

> খোলা বনাম বদ্ধ ব্যবধি লক্ষ করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 < θ < 2π ব্যবধিতে $\cos 4\theta = 1$ সমীকরণের কয়টি সমাধান আছে? (k = 4)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"5"},{"key":"c","text":"4"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HM2.7.4.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 4) and not exists (select 1 from questions x where x.body = $j$0 < θ < 2π ব্যবধিতে $\cos 4\theta = 1$ সমীকরণের কয়টি সমাধান আছে? (k = 4)$j$ and x.source_note = 'engine:HM2.7.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$kθ = 2nπ → θ = 2nπ/4।
0 < θ < 2π → n = 1, …, 3: 3টি।

অন্যগুলো কেন নয়:
- **খ:** প্রান্তবিন্দু বাদ।
- **গ:** θ = 0 ও 2π বাদ (খোলা ব্যবধি)।
- **ঘ:** kθ = 2nπ।

> খোলা বনাম বদ্ধ ব্যবধি লক্ষ করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 < θ < 2π ব্যবধিতে $\cos 3\theta = 1$ সমীকরণের কয়টি সমাধান আছে? (k = 3)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"6"},{"key":"c","text":"3"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM2.7.4.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 4) and not exists (select 1 from questions x where x.body = $j$0 < θ < 2π ব্যবধিতে $\cos 3\theta = 1$ সমীকরণের কয়টি সমাধান আছে? (k = 3)$j$ and x.source_note = 'engine:HM2.7.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$kθ = 2nπ → θ = 2nπ/3।
0 < θ < 2π → n = 1, …, 2: 2টি।

অন্যগুলো কেন নয়:
- **ক:** প্রান্তবিন্দু বাদ।
- **খ:** kθ = 2nπ।
- **গ:** θ = 0 ও 2π বাদ (খোলা ব্যবধি)।

> খোলা বনাম বদ্ধ ব্যবধি লক্ষ করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 < θ < 2π ব্যবধিতে $\cos 4\theta = 1$ সমীকরণের কয়টি সমাধান আছে? (k = 4)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"5"},{"key":"c","text":"3"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HM2.7.4.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 4) and not exists (select 1 from questions x where x.body = $j$0 < θ < 2π ব্যবধিতে $\cos 4\theta = 1$ সমীকরণের কয়টি সমাধান আছে? (k = 4)$j$ and x.source_note = 'engine:HM2.7.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$kθ = 2nπ → θ = 2nπ/4।
0 < θ < 2π → n = 1, …, 3: 3টি।

অন্যগুলো কেন নয়:
- **ক:** θ = 0 ও 2π বাদ (খোলা ব্যবধি)।
- **খ:** প্রান্তবিন্দু বাদ।
- **ঘ:** kθ = 2nπ।

> খোলা বনাম বদ্ধ ব্যবধি লক্ষ করো।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.8.1.t010', pg_temp.tid('hmath2', 8, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.8.1.t010","topic":1,"level":2,"vars":{"P":{"set":[3,5,8,12]},"Q":{"set":[4,12,15,5]}},"variants":[{"stems":["দুটি বল {P} N ও {Q} N পরস্পর লম্বভাবে ক্রিয়া করলে লব্ধির মান কত N?"],"answer":"sqrt(P*P+Q*Q)","format":"surd","positive":true,"distractors":[{"expr":"P+Q","why":"লম্ব বলের লব্ধি √(P² + Q²)।"},{"expr":"abs(P-Q)","why":"বিপরীত নয়, লম্ব।"},{"expr":"P*P+Q*Q","why":"বর্গমূল।"}],"solution":["R = √(P² + Q²) = √({=P*P} + {=Q*Q})।","= {=sqrt(P*P+Q*Q)|surd} N।"],"unit":"N"}],"concept":["α = 90° এ cos α = 0।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বল 12 N ও 4 N পরস্পর লম্বভাবে ক্রিয়া করলে লব্ধির মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8 N"},{"key":"b","text":"160 N"},{"key":"c","text":"16 N"},{"key":"d","text":"$4\\sqrt{10}$ N"}]$j$::jsonb, 'engine:HM2.8.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$দুটি বল 12 N ও 4 N পরস্পর লম্বভাবে ক্রিয়া করলে লব্ধির মান কত N?$j$ and x.source_note = 'engine:HM2.8.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$R = √(P² + Q²) = √(144 + 16)।
= $4\sqrt{10}$ N।

অন্যগুলো কেন নয়:
- **ক:** বিপরীত নয়, লম্ব।
- **খ:** বর্গমূল।
- **গ:** লম্ব বলের লব্ধি √(P² + Q²)।

> α = 90° এ cos α = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বল 5 N ও 15 N পরস্পর লম্বভাবে ক্রিয়া করলে লব্ধির মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$5\\sqrt{10}$ N"},{"key":"b","text":"250 N"},{"key":"c","text":"10 N"},{"key":"d","text":"20 N"}]$j$::jsonb, 'engine:HM2.8.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$দুটি বল 5 N ও 15 N পরস্পর লম্বভাবে ক্রিয়া করলে লব্ধির মান কত N?$j$ and x.source_note = 'engine:HM2.8.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R = √(P² + Q²) = √(25 + 225)।
= $5\sqrt{10}$ N।

অন্যগুলো কেন নয়:
- **খ:** বর্গমূল।
- **গ:** বিপরীত নয়, লম্ব।
- **ঘ:** লম্ব বলের লব্ধি √(P² + Q²)।

> α = 90° এ cos α = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বল 3 N ও 4 N পরস্পর লম্বভাবে ক্রিয়া করলে লব্ধির মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 N"},{"key":"b","text":"7 N"},{"key":"c","text":"25 N"},{"key":"d","text":"1 N"}]$j$::jsonb, 'engine:HM2.8.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$দুটি বল 3 N ও 4 N পরস্পর লম্বভাবে ক্রিয়া করলে লব্ধির মান কত N?$j$ and x.source_note = 'engine:HM2.8.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R = √(P² + Q²) = √(9 + 16)।
= 5 N।

অন্যগুলো কেন নয়:
- **খ:** লম্ব বলের লব্ধি √(P² + Q²)।
- **গ:** বর্গমূল।
- **ঘ:** বিপরীত নয়, লম্ব।

> α = 90° এ cos α = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বল 8 N ও 15 N পরস্পর লম্বভাবে ক্রিয়া করলে লব্ধির মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"289 N"},{"key":"b","text":"7 N"},{"key":"c","text":"23 N"},{"key":"d","text":"17 N"}]$j$::jsonb, 'engine:HM2.8.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$দুটি বল 8 N ও 15 N পরস্পর লম্বভাবে ক্রিয়া করলে লব্ধির মান কত N?$j$ and x.source_note = 'engine:HM2.8.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$R = √(P² + Q²) = √(64 + 225)।
= 17 N।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল।
- **খ:** বিপরীত নয়, লম্ব।
- **গ:** লম্ব বলের লব্ধি √(P² + Q²)।

> α = 90° এ cos α = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বল 5 N ও 15 N পরস্পর লম্বভাবে ক্রিয়া করলে লব্ধির মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 N"},{"key":"b","text":"20 N"},{"key":"c","text":"$5\\sqrt{10}$ N"},{"key":"d","text":"250 N"}]$j$::jsonb, 'engine:HM2.8.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$দুটি বল 5 N ও 15 N পরস্পর লম্বভাবে ক্রিয়া করলে লব্ধির মান কত N?$j$ and x.source_note = 'engine:HM2.8.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R = √(P² + Q²) = √(25 + 225)।
= $5\sqrt{10}$ N।

অন্যগুলো কেন নয়:
- **ক:** বিপরীত নয়, লম্ব।
- **খ:** লম্ব বলের লব্ধি √(P² + Q²)।
- **ঘ:** বর্গমূল।

> α = 90° এ cos α = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বল 5 N ও 5 N পরস্পর লম্বভাবে ক্রিয়া করলে লব্ধির মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 N"},{"key":"b","text":"50 N"},{"key":"c","text":"0 N"},{"key":"d","text":"$5\\sqrt{2}$ N"}]$j$::jsonb, 'engine:HM2.8.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$দুটি বল 5 N ও 5 N পরস্পর লম্বভাবে ক্রিয়া করলে লব্ধির মান কত N?$j$ and x.source_note = 'engine:HM2.8.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$R = √(P² + Q²) = √(25 + 25)।
= $5\sqrt{2}$ N।

অন্যগুলো কেন নয়:
- **ক:** লম্ব বলের লব্ধি √(P² + Q²)।
- **খ:** বর্গমূল।
- **গ:** বিপরীত নয়, লম্ব।

> α = 90° এ cos α = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বল 12 N ও 12 N পরস্পর লম্বভাবে ক্রিয়া করলে লব্ধির মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"288 N"},{"key":"b","text":"$12\\sqrt{2}$ N"},{"key":"c","text":"24 N"},{"key":"d","text":"0 N"}]$j$::jsonb, 'engine:HM2.8.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$দুটি বল 12 N ও 12 N পরস্পর লম্বভাবে ক্রিয়া করলে লব্ধির মান কত N?$j$ and x.source_note = 'engine:HM2.8.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R = √(P² + Q²) = √(144 + 144)।
= $12\sqrt{2}$ N।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল।
- **গ:** লম্ব বলের লব্ধি √(P² + Q²)।
- **ঘ:** বিপরীত নয়, লম্ব।

> α = 90° এ cos α = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বল 12 N ও 12 N পরস্পর লম্বভাবে ক্রিয়া করলে লব্ধির মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"288 N"},{"key":"b","text":"24 N"},{"key":"c","text":"$12\\sqrt{2}$ N"},{"key":"d","text":"0 N"}]$j$::jsonb, 'engine:HM2.8.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$দুটি বল 12 N ও 12 N পরস্পর লম্বভাবে ক্রিয়া করলে লব্ধির মান কত N?$j$ and x.source_note = 'engine:HM2.8.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R = √(P² + Q²) = √(144 + 144)।
= $12\sqrt{2}$ N।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল।
- **খ:** লম্ব বলের লব্ধি √(P² + Q²)।
- **ঘ:** বিপরীত নয়, লম্ব।

> α = 90° এ cos α = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বল 5 N ও 12 N পরস্পর লম্বভাবে ক্রিয়া করলে লব্ধির মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7 N"},{"key":"b","text":"17 N"},{"key":"c","text":"169 N"},{"key":"d","text":"13 N"}]$j$::jsonb, 'engine:HM2.8.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$দুটি বল 5 N ও 12 N পরস্পর লম্বভাবে ক্রিয়া করলে লব্ধির মান কত N?$j$ and x.source_note = 'engine:HM2.8.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$R = √(P² + Q²) = √(25 + 144)।
= 13 N।

অন্যগুলো কেন নয়:
- **ক:** বিপরীত নয়, লম্ব।
- **খ:** লম্ব বলের লব্ধি √(P² + Q²)।
- **গ:** বর্গমূল।

> α = 90° এ cos α = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বল 12 N ও 4 N পরস্পর লম্বভাবে ক্রিয়া করলে লব্ধির মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16 N"},{"key":"b","text":"$4\\sqrt{10}$ N"},{"key":"c","text":"8 N"},{"key":"d","text":"160 N"}]$j$::jsonb, 'engine:HM2.8.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$দুটি বল 12 N ও 4 N পরস্পর লম্বভাবে ক্রিয়া করলে লব্ধির মান কত N?$j$ and x.source_note = 'engine:HM2.8.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R = √(P² + Q²) = √(144 + 16)।
= $4\sqrt{10}$ N।

অন্যগুলো কেন নয়:
- **ক:** লম্ব বলের লব্ধি √(P² + Q²)।
- **গ:** বিপরীত নয়, লম্ব।
- **ঘ:** বর্গমূল।

> α = 90° এ cos α = 0।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.8.1.t011', pg_temp.tid('hmath2', 8, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.8.1.t011","topic":1,"level":2,"vars":{"P":{"set":[6,8,10]},"Q":{"set":[6,8,10]}},"variants":[{"stems":["দুটি সমান বল {P} N পরস্পর 120° কোণে ক্রিয়া করলে লব্ধির মান কত N?"],"answer":"P","format":"int","positive":true,"distractors":[{"expr":"2*P","why":"R² = 2P²(1 + cos120°) = P²।"},{"expr":"P*1.7321","why":"এটা 60° কোণের জন্য।"},{"expr":"0","why":"180° হলে শূন্য।"}],"solution":["R² = P² + P² + 2P² cos120° = P²।","R = {P} N।"],"unit":"N"}],"concept":["দুটি সমান বলের লব্ধি 2P cos(α/2)।"],"constraints":["P == Q"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি সমান বল 6 N পরস্পর 120° কোণে ক্রিয়া করলে লব্ধির মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3 N"},{"key":"b","text":"12 N"},{"key":"c","text":"0 N"},{"key":"d","text":"6 N"}]$j$::jsonb, 'engine:HM2.8.1.t011', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$দুটি সমান বল 6 N পরস্পর 120° কোণে ক্রিয়া করলে লব্ধির মান কত N?$j$ and x.source_note = 'engine:HM2.8.1.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$R² = P² + P² + 2P² cos120° = P²।
R = 6 N।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** R² = 2P²(1 + cos120°) = P²।
- **গ:** 180° হলে শূন্য।

> দুটি সমান বলের লব্ধি 2P cos(α/2)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি সমান বল 10 N পরস্পর 120° কোণে ক্রিয়া করলে লব্ধির মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20 N"},{"key":"b","text":"5 N"},{"key":"c","text":"10 N"},{"key":"d","text":"0 N"}]$j$::jsonb, 'engine:HM2.8.1.t011', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$দুটি সমান বল 10 N পরস্পর 120° কোণে ক্রিয়া করলে লব্ধির মান কত N?$j$ and x.source_note = 'engine:HM2.8.1.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R² = P² + P² + 2P² cos120° = P²।
R = 10 N।

অন্যগুলো কেন নয়:
- **ক:** R² = 2P²(1 + cos120°) = P²।
- **খ:** A common slip value — recheck each step.
- **ঘ:** 180° হলে শূন্য।

> দুটি সমান বলের লব্ধি 2P cos(α/2)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি সমান বল 8 N পরস্পর 120° কোণে ক্রিয়া করলে লব্ধির মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 N"},{"key":"b","text":"0 N"},{"key":"c","text":"16 N"},{"key":"d","text":"8 N"}]$j$::jsonb, 'engine:HM2.8.1.t011', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$দুটি সমান বল 8 N পরস্পর 120° কোণে ক্রিয়া করলে লব্ধির মান কত N?$j$ and x.source_note = 'engine:HM2.8.1.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$R² = P² + P² + 2P² cos120° = P²।
R = 8 N।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** 180° হলে শূন্য।
- **গ:** R² = 2P²(1 + cos120°) = P²।

> দুটি সমান বলের লব্ধি 2P cos(α/2)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি সমান বল 10 N পরস্পর 120° কোণে ক্রিয়া করলে লব্ধির মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0 N"},{"key":"b","text":"20 N"},{"key":"c","text":"10 N"},{"key":"d","text":"5 N"}]$j$::jsonb, 'engine:HM2.8.1.t011', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$দুটি সমান বল 10 N পরস্পর 120° কোণে ক্রিয়া করলে লব্ধির মান কত N?$j$ and x.source_note = 'engine:HM2.8.1.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R² = P² + P² + 2P² cos120° = P²।
R = 10 N।

অন্যগুলো কেন নয়:
- **ক:** 180° হলে শূন্য।
- **খ:** R² = 2P²(1 + cos120°) = P²।
- **ঘ:** A common slip value — recheck each step.

> দুটি সমান বলের লব্ধি 2P cos(α/2)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি সমান বল 6 N পরস্পর 120° কোণে ক্রিয়া করলে লব্ধির মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6 N"},{"key":"b","text":"3 N"},{"key":"c","text":"0 N"},{"key":"d","text":"12 N"}]$j$::jsonb, 'engine:HM2.8.1.t011', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$দুটি সমান বল 6 N পরস্পর 120° কোণে ক্রিয়া করলে লব্ধির মান কত N?$j$ and x.source_note = 'engine:HM2.8.1.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R² = P² + P² + 2P² cos120° = P²।
R = 6 N।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** 180° হলে শূন্য।
- **ঘ:** R² = 2P²(1 + cos120°) = P²।

> দুটি সমান বলের লব্ধি 2P cos(α/2)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি সমান বল 10 N পরস্পর 120° কোণে ক্রিয়া করলে লব্ধির মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 N"},{"key":"b","text":"20 N"},{"key":"c","text":"10 N"},{"key":"d","text":"0 N"}]$j$::jsonb, 'engine:HM2.8.1.t011', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$দুটি সমান বল 10 N পরস্পর 120° কোণে ক্রিয়া করলে লব্ধির মান কত N?$j$ and x.source_note = 'engine:HM2.8.1.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R² = P² + P² + 2P² cos120° = P²।
R = 10 N।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** R² = 2P²(1 + cos120°) = P²।
- **ঘ:** 180° হলে শূন্য।

> দুটি সমান বলের লব্ধি 2P cos(α/2)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি সমান বল 6 N পরস্পর 120° কোণে ক্রিয়া করলে লব্ধির মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6 N"},{"key":"b","text":"0 N"},{"key":"c","text":"3 N"},{"key":"d","text":"12 N"}]$j$::jsonb, 'engine:HM2.8.1.t011', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$দুটি সমান বল 6 N পরস্পর 120° কোণে ক্রিয়া করলে লব্ধির মান কত N?$j$ and x.source_note = 'engine:HM2.8.1.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R² = P² + P² + 2P² cos120° = P²।
R = 6 N।

অন্যগুলো কেন নয়:
- **খ:** 180° হলে শূন্য।
- **গ:** A common slip value — recheck each step.
- **ঘ:** R² = 2P²(1 + cos120°) = P²।

> দুটি সমান বলের লব্ধি 2P cos(α/2)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি সমান বল 6 N পরস্পর 120° কোণে ক্রিয়া করলে লব্ধির মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12 N"},{"key":"b","text":"3 N"},{"key":"c","text":"6 N"},{"key":"d","text":"0 N"}]$j$::jsonb, 'engine:HM2.8.1.t011', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$দুটি সমান বল 6 N পরস্পর 120° কোণে ক্রিয়া করলে লব্ধির মান কত N?$j$ and x.source_note = 'engine:HM2.8.1.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R² = P² + P² + 2P² cos120° = P²।
R = 6 N।

অন্যগুলো কেন নয়:
- **ক:** R² = 2P²(1 + cos120°) = P²।
- **খ:** A common slip value — recheck each step.
- **ঘ:** 180° হলে শূন্য।

> দুটি সমান বলের লব্ধি 2P cos(α/2)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি সমান বল 6 N পরস্পর 120° কোণে ক্রিয়া করলে লব্ধির মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0 N"},{"key":"b","text":"3 N"},{"key":"c","text":"6 N"},{"key":"d","text":"12 N"}]$j$::jsonb, 'engine:HM2.8.1.t011', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$দুটি সমান বল 6 N পরস্পর 120° কোণে ক্রিয়া করলে লব্ধির মান কত N?$j$ and x.source_note = 'engine:HM2.8.1.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R² = P² + P² + 2P² cos120° = P²।
R = 6 N।

অন্যগুলো কেন নয়:
- **ক:** 180° হলে শূন্য।
- **খ:** A common slip value — recheck each step.
- **ঘ:** R² = 2P²(1 + cos120°) = P²।

> দুটি সমান বলের লব্ধি 2P cos(α/2)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি সমান বল 6 N পরস্পর 120° কোণে ক্রিয়া করলে লব্ধির মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0 N"},{"key":"b","text":"12 N"},{"key":"c","text":"6 N"},{"key":"d","text":"3 N"}]$j$::jsonb, 'engine:HM2.8.1.t011', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$দুটি সমান বল 6 N পরস্পর 120° কোণে ক্রিয়া করলে লব্ধির মান কত N?$j$ and x.source_note = 'engine:HM2.8.1.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R² = P² + P² + 2P² cos120° = P²।
R = 6 N।

অন্যগুলো কেন নয়:
- **ক:** 180° হলে শূন্য।
- **খ:** R² = 2P²(1 + cos120°) = P²।
- **ঘ:** A common slip value — recheck each step.

> দুটি সমান বলের লব্ধি 2P cos(α/2)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.8.3.t010', pg_temp.tid('hmath2', 8, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.8.3.t010","topic":3,"level":2,"vars":{"P":{"set":[10,20,30]},"Q":{"set":[40,50,60]},"d":{"set":[6,12]}},"variants":[{"stems":["{P} N ও {Q} N দুটি বিপরীতমুখী সমান্তরাল বল {d} m দূরে ক্রিয়া করে। লব্ধি {Q} N বল থেকে কত m দূরে (বাইরে) ক্রিয়া করবে?"],"answer":"P*d/(Q-P)","format":"frac","positive":true,"distractors":[{"expr":"Q*d/(Q-P)","why":"লব্ধি বড় বলের দিকে, P/(Q − P) অনুপাতে।"},{"expr":"P*d/(Q+P)","why":"বিপরীতমুখী — বিয়োগ।"},{"expr":"d","why":"সূত্র প্রয়োগ করো।"}],"solution":["Q × x = P × (x + d) → x = Pd/(Q − P)।","= {P} × {d}/{=Q-P} = {=P*d/(Q-P)|frac} m।"],"unit":"m"}],"concept":["বিপরীতমুখী সমান্তরাল বলের লব্ধি বড় বলের বাইরের দিকে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 N ও 50 N দুটি বিপরীতমুখী সমান্তরাল বল 12 m দূরে ক্রিয়া করে। লব্ধি 50 N বল থেকে কত m দূরে (বাইরে) ক্রিয়া করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"15 m"},{"key":"b","text":"2 m"},{"key":"c","text":"12 m"},{"key":"d","text":"3 m"}]$j$::jsonb, 'engine:HM2.8.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 3) and not exists (select 1 from questions x where x.body = $j$10 N ও 50 N দুটি বিপরীতমুখী সমান্তরাল বল 12 m দূরে ক্রিয়া করে। লব্ধি 50 N বল থেকে কত m দূরে (বাইরে) ক্রিয়া করবে?$j$ and x.source_note = 'engine:HM2.8.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Q × x = P × (x + d) → x = Pd/(Q − P)।
= 10 × 12/40 = 3 m।

অন্যগুলো কেন নয়:
- **ক:** লব্ধি বড় বলের দিকে, P/(Q − P) অনুপাতে।
- **খ:** বিপরীতমুখী — বিয়োগ।
- **গ:** সূত্র প্রয়োগ করো।

> বিপরীতমুখী সমান্তরাল বলের লব্ধি বড় বলের বাইরের দিকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$30 N ও 50 N দুটি বিপরীতমুখী সমান্তরাল বল 6 m দূরে ক্রিয়া করে। লব্ধি 50 N বল থেকে কত m দূরে (বাইরে) ক্রিয়া করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9 m"},{"key":"b","text":"6 m"},{"key":"c","text":"15 m"},{"key":"d","text":"$\\frac{9}{4}$ m"}]$j$::jsonb, 'engine:HM2.8.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 3) and not exists (select 1 from questions x where x.body = $j$30 N ও 50 N দুটি বিপরীতমুখী সমান্তরাল বল 6 m দূরে ক্রিয়া করে। লব্ধি 50 N বল থেকে কত m দূরে (বাইরে) ক্রিয়া করবে?$j$ and x.source_note = 'engine:HM2.8.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Q × x = P × (x + d) → x = Pd/(Q − P)।
= 30 × 6/20 = 9 m।

অন্যগুলো কেন নয়:
- **খ:** সূত্র প্রয়োগ করো।
- **গ:** লব্ধি বড় বলের দিকে, P/(Q − P) অনুপাতে।
- **ঘ:** বিপরীতমুখী — বিয়োগ।

> বিপরীতমুখী সমান্তরাল বলের লব্ধি বড় বলের বাইরের দিকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 N ও 40 N দুটি বিপরীতমুখী সমান্তরাল বল 6 m দূরে ক্রিয়া করে। লব্ধি 40 N বল থেকে কত m দূরে (বাইরে) ক্রিয়া করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6 m"},{"key":"b","text":"$\\frac{6}{5}$ m"},{"key":"c","text":"8 m"},{"key":"d","text":"2 m"}]$j$::jsonb, 'engine:HM2.8.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 3) and not exists (select 1 from questions x where x.body = $j$10 N ও 40 N দুটি বিপরীতমুখী সমান্তরাল বল 6 m দূরে ক্রিয়া করে। লব্ধি 40 N বল থেকে কত m দূরে (বাইরে) ক্রিয়া করবে?$j$ and x.source_note = 'engine:HM2.8.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Q × x = P × (x + d) → x = Pd/(Q − P)।
= 10 × 6/30 = 2 m।

অন্যগুলো কেন নয়:
- **ক:** সূত্র প্রয়োগ করো।
- **খ:** বিপরীতমুখী — বিয়োগ।
- **গ:** লব্ধি বড় বলের দিকে, P/(Q − P) অনুপাতে।

> বিপরীতমুখী সমান্তরাল বলের লব্ধি বড় বলের বাইরের দিকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 N ও 50 N দুটি বিপরীতমুখী সমান্তরাল বল 6 m দূরে ক্রিয়া করে। লব্ধি 50 N বল থেকে কত m দূরে (বাইরে) ক্রিয়া করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6 m"},{"key":"b","text":"$\\frac{15}{2}$ m"},{"key":"c","text":"1 m"},{"key":"d","text":"$\\frac{3}{2}$ m"}]$j$::jsonb, 'engine:HM2.8.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 3) and not exists (select 1 from questions x where x.body = $j$10 N ও 50 N দুটি বিপরীতমুখী সমান্তরাল বল 6 m দূরে ক্রিয়া করে। লব্ধি 50 N বল থেকে কত m দূরে (বাইরে) ক্রিয়া করবে?$j$ and x.source_note = 'engine:HM2.8.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Q × x = P × (x + d) → x = Pd/(Q − P)।
= 10 × 6/40 = $\frac{3}{2}$ m।

অন্যগুলো কেন নয়:
- **ক:** সূত্র প্রয়োগ করো।
- **খ:** লব্ধি বড় বলের দিকে, P/(Q − P) অনুপাতে।
- **গ:** বিপরীতমুখী — বিয়োগ।

> বিপরীতমুখী সমান্তরাল বলের লব্ধি বড় বলের বাইরের দিকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$30 N ও 40 N দুটি বিপরীতমুখী সমান্তরাল বল 12 m দূরে ক্রিয়া করে। লব্ধি 40 N বল থেকে কত m দূরে (বাইরে) ক্রিয়া করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{36}{7}$ m"},{"key":"b","text":"12 m"},{"key":"c","text":"48 m"},{"key":"d","text":"36 m"}]$j$::jsonb, 'engine:HM2.8.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 3) and not exists (select 1 from questions x where x.body = $j$30 N ও 40 N দুটি বিপরীতমুখী সমান্তরাল বল 12 m দূরে ক্রিয়া করে। লব্ধি 40 N বল থেকে কত m দূরে (বাইরে) ক্রিয়া করবে?$j$ and x.source_note = 'engine:HM2.8.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Q × x = P × (x + d) → x = Pd/(Q − P)।
= 30 × 12/10 = 36 m।

অন্যগুলো কেন নয়:
- **ক:** বিপরীতমুখী — বিয়োগ।
- **খ:** সূত্র প্রয়োগ করো।
- **গ:** লব্ধি বড় বলের দিকে, P/(Q − P) অনুপাতে।

> বিপরীতমুখী সমান্তরাল বলের লব্ধি বড় বলের বাইরের দিকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 N ও 60 N দুটি বিপরীতমুখী সমান্তরাল বল 12 m দূরে ক্রিয়া করে। লব্ধি 60 N বল থেকে কত m দূরে (বাইরে) ক্রিয়া করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"18 m"},{"key":"b","text":"6 m"},{"key":"c","text":"3 m"},{"key":"d","text":"12 m"}]$j$::jsonb, 'engine:HM2.8.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 3) and not exists (select 1 from questions x where x.body = $j$20 N ও 60 N দুটি বিপরীতমুখী সমান্তরাল বল 12 m দূরে ক্রিয়া করে। লব্ধি 60 N বল থেকে কত m দূরে (বাইরে) ক্রিয়া করবে?$j$ and x.source_note = 'engine:HM2.8.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Q × x = P × (x + d) → x = Pd/(Q − P)।
= 20 × 12/40 = 6 m।

অন্যগুলো কেন নয়:
- **ক:** লব্ধি বড় বলের দিকে, P/(Q − P) অনুপাতে।
- **গ:** বিপরীতমুখী — বিয়োগ।
- **ঘ:** সূত্র প্রয়োগ করো।

> বিপরীতমুখী সমান্তরাল বলের লব্ধি বড় বলের বাইরের দিকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 N ও 50 N দুটি বিপরীতমুখী সমান্তরাল বল 6 m দূরে ক্রিয়া করে। লব্ধি 50 N বল থেকে কত m দূরে (বাইরে) ক্রিয়া করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6 m"},{"key":"b","text":"$\\frac{15}{2}$ m"},{"key":"c","text":"$\\frac{3}{2}$ m"},{"key":"d","text":"1 m"}]$j$::jsonb, 'engine:HM2.8.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 3) and not exists (select 1 from questions x where x.body = $j$10 N ও 50 N দুটি বিপরীতমুখী সমান্তরাল বল 6 m দূরে ক্রিয়া করে। লব্ধি 50 N বল থেকে কত m দূরে (বাইরে) ক্রিয়া করবে?$j$ and x.source_note = 'engine:HM2.8.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Q × x = P × (x + d) → x = Pd/(Q − P)।
= 10 × 6/40 = $\frac{3}{2}$ m।

অন্যগুলো কেন নয়:
- **ক:** সূত্র প্রয়োগ করো।
- **খ:** লব্ধি বড় বলের দিকে, P/(Q − P) অনুপাতে।
- **ঘ:** বিপরীতমুখী — বিয়োগ।

> বিপরীতমুখী সমান্তরাল বলের লব্ধি বড় বলের বাইরের দিকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$30 N ও 60 N দুটি বিপরীতমুখী সমান্তরাল বল 6 m দূরে ক্রিয়া করে। লব্ধি 60 N বল থেকে কত m দূরে (বাইরে) ক্রিয়া করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 m"},{"key":"b","text":"12 m"},{"key":"c","text":"6 m"},{"key":"d","text":"3 m"}]$j$::jsonb, 'engine:HM2.8.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 3) and not exists (select 1 from questions x where x.body = $j$30 N ও 60 N দুটি বিপরীতমুখী সমান্তরাল বল 6 m দূরে ক্রিয়া করে। লব্ধি 60 N বল থেকে কত m দূরে (বাইরে) ক্রিয়া করবে?$j$ and x.source_note = 'engine:HM2.8.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Q × x = P × (x + d) → x = Pd/(Q − P)।
= 30 × 6/30 = 6 m।

অন্যগুলো কেন নয়:
- **ক:** বিপরীতমুখী — বিয়োগ।
- **খ:** লব্ধি বড় বলের দিকে, P/(Q − P) অনুপাতে।
- **ঘ:** A common slip value — recheck each step.

> বিপরীতমুখী সমান্তরাল বলের লব্ধি বড় বলের বাইরের দিকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$30 N ও 50 N দুটি বিপরীতমুখী সমান্তরাল বল 12 m দূরে ক্রিয়া করে। লব্ধি 50 N বল থেকে কত m দূরে (বাইরে) ক্রিয়া করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"18 m"},{"key":"b","text":"$\\frac{9}{2}$ m"},{"key":"c","text":"12 m"},{"key":"d","text":"30 m"}]$j$::jsonb, 'engine:HM2.8.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 3) and not exists (select 1 from questions x where x.body = $j$30 N ও 50 N দুটি বিপরীতমুখী সমান্তরাল বল 12 m দূরে ক্রিয়া করে। লব্ধি 50 N বল থেকে কত m দূরে (বাইরে) ক্রিয়া করবে?$j$ and x.source_note = 'engine:HM2.8.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Q × x = P × (x + d) → x = Pd/(Q − P)।
= 30 × 12/20 = 18 m।

অন্যগুলো কেন নয়:
- **খ:** বিপরীতমুখী — বিয়োগ।
- **গ:** সূত্র প্রয়োগ করো।
- **ঘ:** লব্ধি বড় বলের দিকে, P/(Q − P) অনুপাতে।

> বিপরীতমুখী সমান্তরাল বলের লব্ধি বড় বলের বাইরের দিকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 N ও 40 N দুটি বিপরীতমুখী সমান্তরাল বল 6 m দূরে ক্রিয়া করে। লব্ধি 40 N বল থেকে কত m দূরে (বাইরে) ক্রিয়া করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12 m"},{"key":"b","text":"3 m"},{"key":"c","text":"6 m"},{"key":"d","text":"2 m"}]$j$::jsonb, 'engine:HM2.8.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 3) and not exists (select 1 from questions x where x.body = $j$20 N ও 40 N দুটি বিপরীতমুখী সমান্তরাল বল 6 m দূরে ক্রিয়া করে। লব্ধি 40 N বল থেকে কত m দূরে (বাইরে) ক্রিয়া করবে?$j$ and x.source_note = 'engine:HM2.8.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Q × x = P × (x + d) → x = Pd/(Q − P)।
= 20 × 6/20 = 6 m।

অন্যগুলো কেন নয়:
- **ক:** লব্ধি বড় বলের দিকে, P/(Q − P) অনুপাতে।
- **খ:** A common slip value — recheck each step.
- **ঘ:** বিপরীতমুখী — বিয়োগ।

> বিপরীতমুখী সমান্তরাল বলের লব্ধি বড় বলের বাইরের দিকে।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.9.1.t010', pg_temp.tid('hmath2', 9, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.9.1.t010","topic":1,"level":2,"vars":{"u":{"set":[10,20,30]},"v":{"set":[0,5]}},"variants":[{"stems":["একটি গাড়ি {u} m/s বেগ থেকে সুষম মন্দনে 50 m দূরত্বে বেগ কমিয়ে {v} m/s করল। মন্দন কত m/s²?"],"answer":"(u*u - v*v)/100","format":"r2","positive":true,"distractors":[{"expr":"(u*u - v*v)/50","why":"v² = u² − 2as → a = (u² − v²)/2s।"},{"expr":"(u - v)/50","why":"বর্গ নাও।"},{"expr":"(u*u + v*v)/100","why":"বিয়োগ।"}],"solution":["v² = u² − 2as → a = ({=u*u} − {=v*v})/100।","= {=(u*u-v*v)/100|r2} m/s²।"],"unit":"m/s²"}],"concept":["v² = u² ± 2as।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি 30 m/s বেগ থেকে সুষম মন্দনে 50 m দূরত্বে বেগ কমিয়ে 5 m/s করল। মন্দন কত m/s²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8.75 m/s²"},{"key":"b","text":"9.25 m/s²"},{"key":"c","text":"17.5 m/s²"},{"key":"d","text":"0.5 m/s²"}]$j$::jsonb, 'engine:HM2.9.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি 30 m/s বেগ থেকে সুষম মন্দনে 50 m দূরত্বে বেগ কমিয়ে 5 m/s করল। মন্দন কত m/s²?$j$ and x.source_note = 'engine:HM2.9.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v² = u² − 2as → a = (900 − 25)/100।
= 8.75 m/s²।

অন্যগুলো কেন নয়:
- **খ:** বিয়োগ।
- **গ:** v² = u² − 2as → a = (u² − v²)/2s।
- **ঘ:** বর্গ নাও।

> v² = u² ± 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি 20 m/s বেগ থেকে সুষম মন্দনে 50 m দূরত্বে বেগ কমিয়ে 5 m/s করল। মন্দন কত m/s²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.3 m/s²"},{"key":"b","text":"7.5 m/s²"},{"key":"c","text":"4.25 m/s²"},{"key":"d","text":"3.75 m/s²"}]$j$::jsonb, 'engine:HM2.9.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি 20 m/s বেগ থেকে সুষম মন্দনে 50 m দূরত্বে বেগ কমিয়ে 5 m/s করল। মন্দন কত m/s²?$j$ and x.source_note = 'engine:HM2.9.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v² = u² − 2as → a = (400 − 25)/100।
= 3.75 m/s²।

অন্যগুলো কেন নয়:
- **ক:** বর্গ নাও।
- **খ:** v² = u² − 2as → a = (u² − v²)/2s।
- **গ:** বিয়োগ।

> v² = u² ± 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি 20 m/s বেগ থেকে সুষম মন্দনে 50 m দূরত্বে বেগ কমিয়ে 5 m/s করল। মন্দন কত m/s²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3.75 m/s²"},{"key":"b","text":"4.25 m/s²"},{"key":"c","text":"7.5 m/s²"},{"key":"d","text":"0.3 m/s²"}]$j$::jsonb, 'engine:HM2.9.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি 20 m/s বেগ থেকে সুষম মন্দনে 50 m দূরত্বে বেগ কমিয়ে 5 m/s করল। মন্দন কত m/s²?$j$ and x.source_note = 'engine:HM2.9.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v² = u² − 2as → a = (400 − 25)/100।
= 3.75 m/s²।

অন্যগুলো কেন নয়:
- **খ:** বিয়োগ।
- **গ:** v² = u² − 2as → a = (u² − v²)/2s।
- **ঘ:** বর্গ নাও।

> v² = u² ± 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি 20 m/s বেগ থেকে সুষম মন্দনে 50 m দূরত্বে বেগ কমিয়ে 0 m/s করল। মন্দন কত m/s²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 m/s²"},{"key":"b","text":"0.4 m/s²"},{"key":"c","text":"2 m/s²"},{"key":"d","text":"8 m/s²"}]$j$::jsonb, 'engine:HM2.9.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি 20 m/s বেগ থেকে সুষম মন্দনে 50 m দূরত্বে বেগ কমিয়ে 0 m/s করল। মন্দন কত m/s²?$j$ and x.source_note = 'engine:HM2.9.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v² = u² − 2as → a = (400 − 0)/100।
= 4 m/s²।

অন্যগুলো কেন নয়:
- **খ:** বর্গ নাও।
- **গ:** A common slip value — recheck each step.
- **ঘ:** v² = u² − 2as → a = (u² − v²)/2s।

> v² = u² ± 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি 30 m/s বেগ থেকে সুষম মন্দনে 50 m দূরত্বে বেগ কমিয়ে 0 m/s করল। মন্দন কত m/s²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.6 m/s²"},{"key":"b","text":"4.5 m/s²"},{"key":"c","text":"18 m/s²"},{"key":"d","text":"9 m/s²"}]$j$::jsonb, 'engine:HM2.9.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি 30 m/s বেগ থেকে সুষম মন্দনে 50 m দূরত্বে বেগ কমিয়ে 0 m/s করল। মন্দন কত m/s²?$j$ and x.source_note = 'engine:HM2.9.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v² = u² − 2as → a = (900 − 0)/100।
= 9 m/s²।

অন্যগুলো কেন নয়:
- **ক:** বর্গ নাও।
- **খ:** A common slip value — recheck each step.
- **গ:** v² = u² − 2as → a = (u² − v²)/2s।

> v² = u² ± 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি 10 m/s বেগ থেকে সুষম মন্দনে 50 m দূরত্বে বেগ কমিয়ে 0 m/s করল। মন্দন কত m/s²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 m/s²"},{"key":"b","text":"0.5 m/s²"},{"key":"c","text":"1 m/s²"},{"key":"d","text":"0.2 m/s²"}]$j$::jsonb, 'engine:HM2.9.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি 10 m/s বেগ থেকে সুষম মন্দনে 50 m দূরত্বে বেগ কমিয়ে 0 m/s করল। মন্দন কত m/s²?$j$ and x.source_note = 'engine:HM2.9.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v² = u² − 2as → a = (100 − 0)/100।
= 1 m/s²।

অন্যগুলো কেন নয়:
- **ক:** v² = u² − 2as → a = (u² − v²)/2s।
- **খ:** A common slip value — recheck each step.
- **ঘ:** বর্গ নাও।

> v² = u² ± 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি 30 m/s বেগ থেকে সুষম মন্দনে 50 m দূরত্বে বেগ কমিয়ে 0 m/s করল। মন্দন কত m/s²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4.5 m/s²"},{"key":"b","text":"18 m/s²"},{"key":"c","text":"0.6 m/s²"},{"key":"d","text":"9 m/s²"}]$j$::jsonb, 'engine:HM2.9.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি 30 m/s বেগ থেকে সুষম মন্দনে 50 m দূরত্বে বেগ কমিয়ে 0 m/s করল। মন্দন কত m/s²?$j$ and x.source_note = 'engine:HM2.9.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v² = u² − 2as → a = (900 − 0)/100।
= 9 m/s²।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** v² = u² − 2as → a = (u² − v²)/2s।
- **গ:** বর্গ নাও।

> v² = u² ± 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি 30 m/s বেগ থেকে সুষম মন্দনে 50 m দূরত্বে বেগ কমিয়ে 0 m/s করল। মন্দন কত m/s²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"18 m/s²"},{"key":"b","text":"4.5 m/s²"},{"key":"c","text":"9 m/s²"},{"key":"d","text":"0.6 m/s²"}]$j$::jsonb, 'engine:HM2.9.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি 30 m/s বেগ থেকে সুষম মন্দনে 50 m দূরত্বে বেগ কমিয়ে 0 m/s করল। মন্দন কত m/s²?$j$ and x.source_note = 'engine:HM2.9.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v² = u² − 2as → a = (900 − 0)/100।
= 9 m/s²।

অন্যগুলো কেন নয়:
- **ক:** v² = u² − 2as → a = (u² − v²)/2s।
- **খ:** A common slip value — recheck each step.
- **ঘ:** বর্গ নাও।

> v² = u² ± 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি 10 m/s বেগ থেকে সুষম মন্দনে 50 m দূরত্বে বেগ কমিয়ে 0 m/s করল। মন্দন কত m/s²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.2 m/s²"},{"key":"b","text":"0.5 m/s²"},{"key":"c","text":"2 m/s²"},{"key":"d","text":"1 m/s²"}]$j$::jsonb, 'engine:HM2.9.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি 10 m/s বেগ থেকে সুষম মন্দনে 50 m দূরত্বে বেগ কমিয়ে 0 m/s করল। মন্দন কত m/s²?$j$ and x.source_note = 'engine:HM2.9.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v² = u² − 2as → a = (100 − 0)/100।
= 1 m/s²।

অন্যগুলো কেন নয়:
- **ক:** বর্গ নাও।
- **খ:** A common slip value — recheck each step.
- **গ:** v² = u² − 2as → a = (u² − v²)/2s।

> v² = u² ± 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি 20 m/s বেগ থেকে সুষম মন্দনে 50 m দূরত্বে বেগ কমিয়ে 5 m/s করল। মন্দন কত m/s²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3.75 m/s²"},{"key":"b","text":"7.5 m/s²"},{"key":"c","text":"0.3 m/s²"},{"key":"d","text":"4.25 m/s²"}]$j$::jsonb, 'engine:HM2.9.1.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি 20 m/s বেগ থেকে সুষম মন্দনে 50 m দূরত্বে বেগ কমিয়ে 5 m/s করল। মন্দন কত m/s²?$j$ and x.source_note = 'engine:HM2.9.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v² = u² − 2as → a = (400 − 25)/100।
= 3.75 m/s²।

অন্যগুলো কেন নয়:
- **খ:** v² = u² − 2as → a = (u² − v²)/2s।
- **গ:** বর্গ নাও।
- **ঘ:** বিয়োগ।

> v² = u² ± 2as।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.9.2.t010', pg_temp.tid('hmath2', 9, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.9.2.t010","topic":2,"level":2,"vars":{"t":{"set":[2,3,4,5]}},"variants":[{"stems":["একটি বস্তু স্থির অবস্থা থেকে মুক্তভাবে পড়লে {t} s পর এর বেগ কত m/s? (g = 9.8 m/s²)"],"answer":"9.8*t","format":"r1","positive":true,"distractors":[{"expr":"4.9*t*t","why":"এটা দূরত্ব।"},{"expr":"9.8*t*t","why":"v = gt।"},{"expr":"4.9*t","why":"v = gt।"}],"solution":["v = gt = 9.8 × {t}।","= {=9.8*t|r1} m/s।"],"unit":"m/s"}],"concept":["মুক্ত পতনে h = ½gt²।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তু স্থির অবস্থা থেকে মুক্তভাবে পড়লে 5 s পর এর বেগ কত m/s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"122.5 m/s"},{"key":"b","text":"24.5 m/s"},{"key":"c","text":"245 m/s"},{"key":"d","text":"49 m/s"}]$j$::jsonb, 'engine:HM2.9.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তু স্থির অবস্থা থেকে মুক্তভাবে পড়লে 5 s পর এর বেগ কত m/s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = gt = 9.8 × 5।
= 49 m/s।

অন্যগুলো কেন নয়:
- **ক:** এটা দূরত্ব।
- **খ:** v = gt।
- **গ:** v = gt।

> মুক্ত পতনে h = ½gt²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তু স্থির অবস্থা থেকে মুক্তভাবে পড়লে 3 s পর এর বেগ কত m/s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"44.1 m/s"},{"key":"b","text":"14.7 m/s"},{"key":"c","text":"29.4 m/s"},{"key":"d","text":"88.2 m/s"}]$j$::jsonb, 'engine:HM2.9.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তু স্থির অবস্থা থেকে মুক্তভাবে পড়লে 3 s পর এর বেগ কত m/s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = gt = 9.8 × 3।
= 29.4 m/s।

অন্যগুলো কেন নয়:
- **ক:** এটা দূরত্ব।
- **খ:** v = gt।
- **ঘ:** v = gt।

> মুক্ত পতনে h = ½gt²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তু স্থির অবস্থা থেকে মুক্তভাবে পড়লে 3 s পর এর বেগ কত m/s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"14.7 m/s"},{"key":"b","text":"88.2 m/s"},{"key":"c","text":"29.4 m/s"},{"key":"d","text":"44.1 m/s"}]$j$::jsonb, 'engine:HM2.9.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তু স্থির অবস্থা থেকে মুক্তভাবে পড়লে 3 s পর এর বেগ কত m/s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = gt = 9.8 × 3।
= 29.4 m/s।

অন্যগুলো কেন নয়:
- **ক:** v = gt।
- **খ:** v = gt।
- **ঘ:** এটা দূরত্ব।

> মুক্ত পতনে h = ½gt²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তু স্থির অবস্থা থেকে মুক্তভাবে পড়লে 4 s পর এর বেগ কত m/s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"19.6 m/s"},{"key":"b","text":"39.2 m/s"},{"key":"c","text":"156.8 m/s"},{"key":"d","text":"78.4 m/s"}]$j$::jsonb, 'engine:HM2.9.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তু স্থির অবস্থা থেকে মুক্তভাবে পড়লে 4 s পর এর বেগ কত m/s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v = gt = 9.8 × 4।
= 39.2 m/s।

অন্যগুলো কেন নয়:
- **ক:** v = gt।
- **গ:** v = gt।
- **ঘ:** এটা দূরত্ব।

> মুক্ত পতনে h = ½gt²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তু স্থির অবস্থা থেকে মুক্তভাবে পড়লে 2 s পর এর বেগ কত m/s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"19.6 m/s"},{"key":"b","text":"19.7 m/s"},{"key":"c","text":"39.2 m/s"},{"key":"d","text":"9.8 m/s"}]$j$::jsonb, 'engine:HM2.9.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তু স্থির অবস্থা থেকে মুক্তভাবে পড়লে 2 s পর এর বেগ কত m/s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = gt = 9.8 × 2।
= 19.6 m/s।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** v = gt।
- **ঘ:** v = gt।

> মুক্ত পতনে h = ½gt²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তু স্থির অবস্থা থেকে মুক্তভাবে পড়লে 3 s পর এর বেগ কত m/s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"14.7 m/s"},{"key":"b","text":"44.1 m/s"},{"key":"c","text":"29.4 m/s"},{"key":"d","text":"88.2 m/s"}]$j$::jsonb, 'engine:HM2.9.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তু স্থির অবস্থা থেকে মুক্তভাবে পড়লে 3 s পর এর বেগ কত m/s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = gt = 9.8 × 3।
= 29.4 m/s।

অন্যগুলো কেন নয়:
- **ক:** v = gt।
- **খ:** এটা দূরত্ব।
- **ঘ:** v = gt।

> মুক্ত পতনে h = ½gt²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তু স্থির অবস্থা থেকে মুক্তভাবে পড়লে 2 s পর এর বেগ কত m/s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"39.2 m/s"},{"key":"b","text":"19.6 m/s"},{"key":"c","text":"9.8 m/s"},{"key":"d","text":"19.7 m/s"}]$j$::jsonb, 'engine:HM2.9.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তু স্থির অবস্থা থেকে মুক্তভাবে পড়লে 2 s পর এর বেগ কত m/s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v = gt = 9.8 × 2।
= 19.6 m/s।

অন্যগুলো কেন নয়:
- **ক:** v = gt।
- **গ:** v = gt।
- **ঘ:** A common slip value — recheck each step.

> মুক্ত পতনে h = ½gt²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তু স্থির অবস্থা থেকে মুক্তভাবে পড়লে 4 s পর এর বেগ কত m/s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"78.4 m/s"},{"key":"b","text":"19.6 m/s"},{"key":"c","text":"39.2 m/s"},{"key":"d","text":"156.8 m/s"}]$j$::jsonb, 'engine:HM2.9.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তু স্থির অবস্থা থেকে মুক্তভাবে পড়লে 4 s পর এর বেগ কত m/s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = gt = 9.8 × 4।
= 39.2 m/s।

অন্যগুলো কেন নয়:
- **ক:** এটা দূরত্ব।
- **খ:** v = gt।
- **ঘ:** v = gt।

> মুক্ত পতনে h = ½gt²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তু স্থির অবস্থা থেকে মুক্তভাবে পড়লে 3 s পর এর বেগ কত m/s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"29.4 m/s"},{"key":"b","text":"44.1 m/s"},{"key":"c","text":"14.7 m/s"},{"key":"d","text":"88.2 m/s"}]$j$::jsonb, 'engine:HM2.9.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তু স্থির অবস্থা থেকে মুক্তভাবে পড়লে 3 s পর এর বেগ কত m/s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = gt = 9.8 × 3।
= 29.4 m/s।

অন্যগুলো কেন নয়:
- **খ:** এটা দূরত্ব।
- **গ:** v = gt।
- **ঘ:** v = gt।

> মুক্ত পতনে h = ½gt²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তু স্থির অবস্থা থেকে মুক্তভাবে পড়লে 3 s পর এর বেগ কত m/s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"44.1 m/s"},{"key":"b","text":"29.4 m/s"},{"key":"c","text":"88.2 m/s"},{"key":"d","text":"14.7 m/s"}]$j$::jsonb, 'engine:HM2.9.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তু স্থির অবস্থা থেকে মুক্তভাবে পড়লে 3 s পর এর বেগ কত m/s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v = gt = 9.8 × 3।
= 29.4 m/s।

অন্যগুলো কেন নয়:
- **ক:** এটা দূরত্ব।
- **গ:** v = gt।
- **ঘ:** v = gt।

> মুক্ত পতনে h = ½gt²।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.9.3.t010', pg_temp.tid('hmath2', 9, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.9.3.t010","topic":3,"level":2,"vars":{"u":{"set":[14,21,28,35]}},"variants":[{"stems":["একটি প্রক্ষেপককে {u} m/s বেগে নিক্ষেপ করলে সর্বোচ্চ আনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)"],"answer":"u*u/9.8","format":"r1","positive":true,"distractors":[{"expr":"u*u/(2*9.8)","why":"সর্বোচ্চ পাল্লা u²/g (α = 45°)।"},{"expr":"u/9.8","why":"বর্গ নাও।"},{"expr":"2*u*u/9.8","why":"u²/g।"}],"solution":["R_max = u²/g (α = 45°)।","= {=u*u}/9.8 = {=u*u/9.8|r1} m।"],"unit":"m"}],"concept":["সর্বোচ্চ পাল্লায় সর্বোচ্চ উচ্চতা = R_max/4।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রক্ষেপককে 14 m/s বেগে নিক্ষেপ করলে সর্বোচ্চ আনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 m"},{"key":"b","text":"20 m"},{"key":"c","text":"1.4 m"},{"key":"d","text":"40 m"}]$j$::jsonb, 'engine:HM2.9.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি প্রক্ষেপককে 14 m/s বেগে নিক্ষেপ করলে সর্বোচ্চ আনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R_max = u²/g (α = 45°)।
= 196/9.8 = 20 m।

অন্যগুলো কেন নয়:
- **ক:** সর্বোচ্চ পাল্লা u²/g (α = 45°)।
- **গ:** বর্গ নাও।
- **ঘ:** u²/g।

> সর্বোচ্চ পাল্লায় সর্বোচ্চ উচ্চতা = R_max/4।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রক্ষেপককে 35 m/s বেগে নিক্ষেপ করলে সর্বোচ্চ আনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"62.5 m"},{"key":"b","text":"250 m"},{"key":"c","text":"125 m"},{"key":"d","text":"3.6 m"}]$j$::jsonb, 'engine:HM2.9.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি প্রক্ষেপককে 35 m/s বেগে নিক্ষেপ করলে সর্বোচ্চ আনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R_max = u²/g (α = 45°)।
= 1225/9.8 = 125 m।

অন্যগুলো কেন নয়:
- **ক:** সর্বোচ্চ পাল্লা u²/g (α = 45°)।
- **খ:** u²/g।
- **ঘ:** বর্গ নাও।

> সর্বোচ্চ পাল্লায় সর্বোচ্চ উচ্চতা = R_max/4।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রক্ষেপককে 14 m/s বেগে নিক্ষেপ করলে সর্বোচ্চ আনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.4 m"},{"key":"b","text":"20 m"},{"key":"c","text":"10 m"},{"key":"d","text":"40 m"}]$j$::jsonb, 'engine:HM2.9.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি প্রক্ষেপককে 14 m/s বেগে নিক্ষেপ করলে সর্বোচ্চ আনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R_max = u²/g (α = 45°)।
= 196/9.8 = 20 m।

অন্যগুলো কেন নয়:
- **ক:** বর্গ নাও।
- **গ:** সর্বোচ্চ পাল্লা u²/g (α = 45°)।
- **ঘ:** u²/g।

> সর্বোচ্চ পাল্লায় সর্বোচ্চ উচ্চতা = R_max/4।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রক্ষেপককে 28 m/s বেগে নিক্ষেপ করলে সর্বোচ্চ আনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"40 m"},{"key":"b","text":"2.9 m"},{"key":"c","text":"80 m"},{"key":"d","text":"160 m"}]$j$::jsonb, 'engine:HM2.9.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি প্রক্ষেপককে 28 m/s বেগে নিক্ষেপ করলে সর্বোচ্চ আনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R_max = u²/g (α = 45°)।
= 784/9.8 = 80 m।

অন্যগুলো কেন নয়:
- **ক:** সর্বোচ্চ পাল্লা u²/g (α = 45°)।
- **খ:** বর্গ নাও।
- **ঘ:** u²/g।

> সর্বোচ্চ পাল্লায় সর্বোচ্চ উচ্চতা = R_max/4।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রক্ষেপককে 35 m/s বেগে নিক্ষেপ করলে সর্বোচ্চ আনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"62.5 m"},{"key":"b","text":"125 m"},{"key":"c","text":"250 m"},{"key":"d","text":"3.6 m"}]$j$::jsonb, 'engine:HM2.9.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি প্রক্ষেপককে 35 m/s বেগে নিক্ষেপ করলে সর্বোচ্চ আনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R_max = u²/g (α = 45°)।
= 1225/9.8 = 125 m।

অন্যগুলো কেন নয়:
- **ক:** সর্বোচ্চ পাল্লা u²/g (α = 45°)।
- **গ:** u²/g।
- **ঘ:** বর্গ নাও।

> সর্বোচ্চ পাল্লায় সর্বোচ্চ উচ্চতা = R_max/4।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রক্ষেপককে 28 m/s বেগে নিক্ষেপ করলে সর্বোচ্চ আনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"80 m"},{"key":"b","text":"40 m"},{"key":"c","text":"2.9 m"},{"key":"d","text":"160 m"}]$j$::jsonb, 'engine:HM2.9.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি প্রক্ষেপককে 28 m/s বেগে নিক্ষেপ করলে সর্বোচ্চ আনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R_max = u²/g (α = 45°)।
= 784/9.8 = 80 m।

অন্যগুলো কেন নয়:
- **খ:** সর্বোচ্চ পাল্লা u²/g (α = 45°)।
- **গ:** বর্গ নাও।
- **ঘ:** u²/g।

> সর্বোচ্চ পাল্লায় সর্বোচ্চ উচ্চতা = R_max/4।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রক্ষেপককে 35 m/s বেগে নিক্ষেপ করলে সর্বোচ্চ আনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"125 m"},{"key":"b","text":"3.6 m"},{"key":"c","text":"62.5 m"},{"key":"d","text":"250 m"}]$j$::jsonb, 'engine:HM2.9.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি প্রক্ষেপককে 35 m/s বেগে নিক্ষেপ করলে সর্বোচ্চ আনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R_max = u²/g (α = 45°)।
= 1225/9.8 = 125 m।

অন্যগুলো কেন নয়:
- **খ:** বর্গ নাও।
- **গ:** সর্বোচ্চ পাল্লা u²/g (α = 45°)।
- **ঘ:** u²/g।

> সর্বোচ্চ পাল্লায় সর্বোচ্চ উচ্চতা = R_max/4।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রক্ষেপককে 14 m/s বেগে নিক্ষেপ করলে সর্বোচ্চ আনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 m"},{"key":"b","text":"40 m"},{"key":"c","text":"20 m"},{"key":"d","text":"1.4 m"}]$j$::jsonb, 'engine:HM2.9.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি প্রক্ষেপককে 14 m/s বেগে নিক্ষেপ করলে সর্বোচ্চ আনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R_max = u²/g (α = 45°)।
= 196/9.8 = 20 m।

অন্যগুলো কেন নয়:
- **ক:** সর্বোচ্চ পাল্লা u²/g (α = 45°)।
- **খ:** u²/g।
- **ঘ:** বর্গ নাও।

> সর্বোচ্চ পাল্লায় সর্বোচ্চ উচ্চতা = R_max/4।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রক্ষেপককে 14 m/s বেগে নিক্ষেপ করলে সর্বোচ্চ আনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.4 m"},{"key":"b","text":"20 m"},{"key":"c","text":"40 m"},{"key":"d","text":"10 m"}]$j$::jsonb, 'engine:HM2.9.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি প্রক্ষেপককে 14 m/s বেগে নিক্ষেপ করলে সর্বোচ্চ আনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R_max = u²/g (α = 45°)।
= 196/9.8 = 20 m।

অন্যগুলো কেন নয়:
- **ক:** বর্গ নাও।
- **গ:** u²/g।
- **ঘ:** সর্বোচ্চ পাল্লা u²/g (α = 45°)।

> সর্বোচ্চ পাল্লায় সর্বোচ্চ উচ্চতা = R_max/4।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রক্ষেপককে 21 m/s বেগে নিক্ষেপ করলে সর্বোচ্চ আনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"22.5 m"},{"key":"b","text":"2.1 m"},{"key":"c","text":"45 m"},{"key":"d","text":"90 m"}]$j$::jsonb, 'engine:HM2.9.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি প্রক্ষেপককে 21 m/s বেগে নিক্ষেপ করলে সর্বোচ্চ আনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R_max = u²/g (α = 45°)।
= 441/9.8 = 45 m।

অন্যগুলো কেন নয়:
- **ক:** সর্বোচ্চ পাল্লা u²/g (α = 45°)।
- **খ:** বর্গ নাও।
- **ঘ:** u²/g।

> সর্বোচ্চ পাল্লায় সর্বোচ্চ উচ্চতা = R_max/4।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.10.3.t010', pg_temp.tid('hmath2', 10, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.10.3.t010","topic":3,"level":2,"vars":{"n":{"set":[1,2,3,4,5,6]}},"variants":[{"stems":["একটি নিরপেক্ষ ছক্কা নিক্ষেপে {n} এর চেয়ে বড় সংখ্যা ওঠার সম্ভাবনা কত?"],"answer":"(6-n)/6","format":"exact","positive":true,"distractors":[{"expr":"n/6","why":"এটা ≤ n হওয়ার সম্ভাবনা।"},{"expr":"(7-n)/6","why":"সমান নয়, বড়।"},{"expr":"1/6","why":"অনুকূল ফলাফল গুনো।"}],"solution":["অনুকূল ফলাফল {=6-n}টি।","P = {=(6-n)/6|exact}।"]}],"concept":["P(A′) = 1 − P(A)।"],"constraints":["n < 6"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নিরপেক্ষ ছক্কা নিক্ষেপে 5 এর চেয়ে বড় সংখ্যা ওঠার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{3}$"},{"key":"b","text":"$\\frac{5}{6}$"},{"key":"c","text":"$\\frac{1}{12}$"},{"key":"d","text":"$\\frac{1}{6}$"}]$j$::jsonb, 'engine:HM2.10.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$একটি নিরপেক্ষ ছক্কা নিক্ষেপে 5 এর চেয়ে বড় সংখ্যা ওঠার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$অনুকূল ফলাফল 1টি।
P = $\frac{1}{6}$।

অন্যগুলো কেন নয়:
- **ক:** সমান নয়, বড়।
- **খ:** এটা ≤ n হওয়ার সম্ভাবনা।
- **গ:** A common slip value — recheck each step.

> P(A′) = 1 − P(A)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নিরপেক্ষ ছক্কা নিক্ষেপে 2 এর চেয়ে বড় সংখ্যা ওঠার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{6}$"},{"key":"b","text":"$\\frac{2}{3}$"},{"key":"c","text":"$\\frac{5}{6}$"},{"key":"d","text":"$\\frac{1}{3}$"}]$j$::jsonb, 'engine:HM2.10.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$একটি নিরপেক্ষ ছক্কা নিক্ষেপে 2 এর চেয়ে বড় সংখ্যা ওঠার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$অনুকূল ফলাফল 4টি।
P = $\frac{2}{3}$।

অন্যগুলো কেন নয়:
- **ক:** অনুকূল ফলাফল গুনো।
- **গ:** সমান নয়, বড়।
- **ঘ:** এটা ≤ n হওয়ার সম্ভাবনা।

> P(A′) = 1 − P(A)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নিরপেক্ষ ছক্কা নিক্ষেপে 4 এর চেয়ে বড় সংখ্যা ওঠার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{3}$"},{"key":"b","text":"$\\frac{2}{3}$"},{"key":"c","text":"$\\frac{1}{6}$"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb, 'engine:HM2.10.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$একটি নিরপেক্ষ ছক্কা নিক্ষেপে 4 এর চেয়ে বড় সংখ্যা ওঠার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অনুকূল ফলাফল 2টি।
P = $\frac{1}{3}$।

অন্যগুলো কেন নয়:
- **খ:** এটা ≤ n হওয়ার সম্ভাবনা।
- **গ:** অনুকূল ফলাফল গুনো।
- **ঘ:** সমান নয়, বড়।

> P(A′) = 1 − P(A)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নিরপেক্ষ ছক্কা নিক্ষেপে 3 এর চেয়ে বড় সংখ্যা ওঠার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"$\\frac{1}{6}$"},{"key":"d","text":"$\\frac{2}{3}$"}]$j$::jsonb, 'engine:HM2.10.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$একটি নিরপেক্ষ ছক্কা নিক্ষেপে 3 এর চেয়ে বড় সংখ্যা ওঠার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$অনুকূল ফলাফল 3টি।
P = $\frac{1}{2}$।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** অনুকূল ফলাফল গুনো।
- **ঘ:** সমান নয়, বড়।

> P(A′) = 1 − P(A)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নিরপেক্ষ ছক্কা নিক্ষেপে 5 এর চেয়ে বড় সংখ্যা ওঠার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{6}$"},{"key":"b","text":"$\\frac{1}{12}$"},{"key":"c","text":"$\\frac{5}{6}$"},{"key":"d","text":"$\\frac{1}{3}$"}]$j$::jsonb, 'engine:HM2.10.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$একটি নিরপেক্ষ ছক্কা নিক্ষেপে 5 এর চেয়ে বড় সংখ্যা ওঠার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অনুকূল ফলাফল 1টি।
P = $\frac{1}{6}$।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** এটা ≤ n হওয়ার সম্ভাবনা।
- **ঘ:** সমান নয়, বড়।

> P(A′) = 1 − P(A)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নিরপেক্ষ ছক্কা নিক্ষেপে 1 এর চেয়ে বড় সংখ্যা ওঠার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{5}{6}$"},{"key":"b","text":"1"},{"key":"c","text":"$\\frac{1}{6}$"},{"key":"d","text":"$\\frac{5}{3}$"}]$j$::jsonb, 'engine:HM2.10.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$একটি নিরপেক্ষ ছক্কা নিক্ষেপে 1 এর চেয়ে বড় সংখ্যা ওঠার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অনুকূল ফলাফল 5টি।
P = $\frac{5}{6}$।

অন্যগুলো কেন নয়:
- **খ:** সমান নয়, বড়।
- **গ:** এটা ≤ n হওয়ার সম্ভাবনা।
- **ঘ:** A common slip value — recheck each step.

> P(A′) = 1 − P(A)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নিরপেক্ষ ছক্কা নিক্ষেপে 1 এর চেয়ে বড় সংখ্যা ওঠার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{5}{3}$"},{"key":"b","text":"$\\frac{5}{6}$"},{"key":"c","text":"$\\frac{1}{6}$"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM2.10.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$একটি নিরপেক্ষ ছক্কা নিক্ষেপে 1 এর চেয়ে বড় সংখ্যা ওঠার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$অনুকূল ফলাফল 5টি।
P = $\frac{5}{6}$।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** এটা ≤ n হওয়ার সম্ভাবনা।
- **ঘ:** সমান নয়, বড়।

> P(A′) = 1 − P(A)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নিরপেক্ষ ছক্কা নিক্ষেপে 5 এর চেয়ে বড় সংখ্যা ওঠার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{6}$"},{"key":"b","text":"$\\frac{5}{6}$"},{"key":"c","text":"$\\frac{1}{3}$"},{"key":"d","text":"$\\frac{1}{12}$"}]$j$::jsonb, 'engine:HM2.10.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$একটি নিরপেক্ষ ছক্কা নিক্ষেপে 5 এর চেয়ে বড় সংখ্যা ওঠার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অনুকূল ফলাফল 1টি।
P = $\frac{1}{6}$।

অন্যগুলো কেন নয়:
- **খ:** এটা ≤ n হওয়ার সম্ভাবনা।
- **গ:** সমান নয়, বড়।
- **ঘ:** A common slip value — recheck each step.

> P(A′) = 1 − P(A)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নিরপেক্ষ ছক্কা নিক্ষেপে 5 এর চেয়ে বড় সংখ্যা ওঠার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{5}{6}$"},{"key":"b","text":"$\\frac{1}{6}$"},{"key":"c","text":"$\\frac{1}{3}$"},{"key":"d","text":"$\\frac{1}{12}$"}]$j$::jsonb, 'engine:HM2.10.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$একটি নিরপেক্ষ ছক্কা নিক্ষেপে 5 এর চেয়ে বড় সংখ্যা ওঠার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$অনুকূল ফলাফল 1টি।
P = $\frac{1}{6}$।

অন্যগুলো কেন নয়:
- **ক:** এটা ≤ n হওয়ার সম্ভাবনা।
- **গ:** সমান নয়, বড়।
- **ঘ:** A common slip value — recheck each step.

> P(A′) = 1 − P(A)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নিরপেক্ষ ছক্কা নিক্ষেপে 2 এর চেয়ে বড় সংখ্যা ওঠার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{5}{6}$"},{"key":"b","text":"$\\frac{1}{3}$"},{"key":"c","text":"$\\frac{1}{6}$"},{"key":"d","text":"$\\frac{2}{3}$"}]$j$::jsonb, 'engine:HM2.10.3.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$একটি নিরপেক্ষ ছক্কা নিক্ষেপে 2 এর চেয়ে বড় সংখ্যা ওঠার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$অনুকূল ফলাফল 4টি।
P = $\frac{2}{3}$।

অন্যগুলো কেন নয়:
- **ক:** সমান নয়, বড়।
- **খ:** এটা ≤ n হওয়ার সম্ভাবনা।
- **গ:** অনুকূল ফলাফল গুনো।

> P(A′) = 1 − P(A)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.10.4.t010', pg_temp.tid('hmath2', 10, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.10.4.t010","topic":4,"level":2,"vars":{"a":{"set":[2,3,4,5]},"b":{"set":[3,4,5,6]}},"variants":[{"stems":["দুটি স্বাধীন ঘটনা A ও B এর জন্য P(A) = 1/{a} ও P(B) = 1/{b}। উভয় ঘটনাই না ঘটার সম্ভাবনা কত?"],"answer":"(1-1/a)*(1-1/b)","format":"exact","positive":true,"distractors":[{"expr":"1-1/(a*b)","why":"এটা উভয় একসাথে না ঘটার নয়।"},{"expr":"1/(a*b)","why":"এটা উভয় ঘটার।"},{"expr":"1 - 1/a - 1/b","why":"স্বাধীন হলে পরিপূরকও স্বাধীন।"}],"solution":["P(A′ ∩ B′) = P(A′)P(B′) = (1 − 1/{a})(1 − 1/{b})।","= {=(1-1/a)*(1-1/b)|exact}।"]}],"concept":["স্বাধীন ঘটনার পরিপূরকও স্বাধীন।"],"constraints":["a != b"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি স্বাধীন ঘটনা A ও B এর জন্য P(A) = 1/4 ও P(B) = 1/6। উভয় ঘটনাই না ঘটার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{5}{8}$"},{"key":"b","text":"$\\frac{7}{12}$"},{"key":"c","text":"$\\frac{1}{24}$"},{"key":"d","text":"$\\frac{23}{24}$"}]$j$::jsonb, 'engine:HM2.10.4.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$দুটি স্বাধীন ঘটনা A ও B এর জন্য P(A) = 1/4 ও P(B) = 1/6। উভয় ঘটনাই না ঘটার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P(A′ ∩ B′) = P(A′)P(B′) = (1 − 1/4)(1 − 1/6)।
= $\frac{5}{8}$।

অন্যগুলো কেন নয়:
- **খ:** স্বাধীন হলে পরিপূরকও স্বাধীন।
- **গ:** এটা উভয় ঘটার।
- **ঘ:** এটা উভয় একসাথে না ঘটার নয়।

> স্বাধীন ঘটনার পরিপূরকও স্বাধীন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি স্বাধীন ঘটনা A ও B এর জন্য P(A) = 1/3 ও P(B) = 1/5। উভয় ঘটনাই না ঘটার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{15}$"},{"key":"b","text":"$\\frac{8}{15}$"},{"key":"c","text":"$\\frac{14}{15}$"},{"key":"d","text":"$\\frac{7}{15}$"}]$j$::jsonb, 'engine:HM2.10.4.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$দুটি স্বাধীন ঘটনা A ও B এর জন্য P(A) = 1/3 ও P(B) = 1/5। উভয় ঘটনাই না ঘটার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P(A′ ∩ B′) = P(A′)P(B′) = (1 − 1/3)(1 − 1/5)।
= $\frac{8}{15}$।

অন্যগুলো কেন নয়:
- **ক:** এটা উভয় ঘটার।
- **গ:** এটা উভয় একসাথে না ঘটার নয়।
- **ঘ:** স্বাধীন হলে পরিপূরকও স্বাধীন।

> স্বাধীন ঘটনার পরিপূরকও স্বাধীন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি স্বাধীন ঘটনা A ও B এর জন্য P(A) = 1/5 ও P(B) = 1/3। উভয় ঘটনাই না ঘটার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{15}$"},{"key":"b","text":"$\\frac{7}{15}$"},{"key":"c","text":"$\\frac{14}{15}$"},{"key":"d","text":"$\\frac{8}{15}$"}]$j$::jsonb, 'engine:HM2.10.4.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$দুটি স্বাধীন ঘটনা A ও B এর জন্য P(A) = 1/5 ও P(B) = 1/3। উভয় ঘটনাই না ঘটার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P(A′ ∩ B′) = P(A′)P(B′) = (1 − 1/5)(1 − 1/3)।
= $\frac{8}{15}$।

অন্যগুলো কেন নয়:
- **ক:** এটা উভয় ঘটার।
- **খ:** স্বাধীন হলে পরিপূরকও স্বাধীন।
- **গ:** এটা উভয় একসাথে না ঘটার নয়।

> স্বাধীন ঘটনার পরিপূরকও স্বাধীন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি স্বাধীন ঘটনা A ও B এর জন্য P(A) = 1/4 ও P(B) = 1/3। উভয় ঘটনাই না ঘটার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{5}{12}$"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"$\\frac{1}{12}$"},{"key":"d","text":"$\\frac{11}{12}$"}]$j$::jsonb, 'engine:HM2.10.4.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$দুটি স্বাধীন ঘটনা A ও B এর জন্য P(A) = 1/4 ও P(B) = 1/3। উভয় ঘটনাই না ঘটার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P(A′ ∩ B′) = P(A′)P(B′) = (1 − 1/4)(1 − 1/3)।
= $\frac{1}{2}$।

অন্যগুলো কেন নয়:
- **ক:** স্বাধীন হলে পরিপূরকও স্বাধীন।
- **গ:** এটা উভয় ঘটার।
- **ঘ:** এটা উভয় একসাথে না ঘটার নয়।

> স্বাধীন ঘটনার পরিপূরকও স্বাধীন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি স্বাধীন ঘটনা A ও B এর জন্য P(A) = 1/4 ও P(B) = 1/5। উভয় ঘটনাই না ঘটার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{3}{5}$"},{"key":"b","text":"$\\frac{11}{20}$"},{"key":"c","text":"$\\frac{19}{20}$"},{"key":"d","text":"$\\frac{1}{20}$"}]$j$::jsonb, 'engine:HM2.10.4.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$দুটি স্বাধীন ঘটনা A ও B এর জন্য P(A) = 1/4 ও P(B) = 1/5। উভয় ঘটনাই না ঘটার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P(A′ ∩ B′) = P(A′)P(B′) = (1 − 1/4)(1 − 1/5)।
= $\frac{3}{5}$।

অন্যগুলো কেন নয়:
- **খ:** স্বাধীন হলে পরিপূরকও স্বাধীন।
- **গ:** এটা উভয় একসাথে না ঘটার নয়।
- **ঘ:** এটা উভয় ঘটার।

> স্বাধীন ঘটনার পরিপূরকও স্বাধীন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি স্বাধীন ঘটনা A ও B এর জন্য P(A) = 1/4 ও P(B) = 1/5। উভয় ঘটনাই না ঘটার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{20}$"},{"key":"b","text":"$\\frac{3}{5}$"},{"key":"c","text":"$\\frac{19}{20}$"},{"key":"d","text":"$\\frac{11}{20}$"}]$j$::jsonb, 'engine:HM2.10.4.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$দুটি স্বাধীন ঘটনা A ও B এর জন্য P(A) = 1/4 ও P(B) = 1/5। উভয় ঘটনাই না ঘটার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P(A′ ∩ B′) = P(A′)P(B′) = (1 − 1/4)(1 − 1/5)।
= $\frac{3}{5}$।

অন্যগুলো কেন নয়:
- **ক:** এটা উভয় ঘটার।
- **গ:** এটা উভয় একসাথে না ঘটার নয়।
- **ঘ:** স্বাধীন হলে পরিপূরকও স্বাধীন।

> স্বাধীন ঘটনার পরিপূরকও স্বাধীন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি স্বাধীন ঘটনা A ও B এর জন্য P(A) = 1/3 ও P(B) = 1/4। উভয় ঘটনাই না ঘটার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{5}{12}$"},{"key":"b","text":"$\\frac{1}{12}$"},{"key":"c","text":"$\\frac{11}{12}$"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb, 'engine:HM2.10.4.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$দুটি স্বাধীন ঘটনা A ও B এর জন্য P(A) = 1/3 ও P(B) = 1/4। উভয় ঘটনাই না ঘটার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P(A′ ∩ B′) = P(A′)P(B′) = (1 − 1/3)(1 − 1/4)।
= $\frac{1}{2}$।

অন্যগুলো কেন নয়:
- **ক:** স্বাধীন হলে পরিপূরকও স্বাধীন।
- **খ:** এটা উভয় ঘটার।
- **গ:** এটা উভয় একসাথে না ঘটার নয়।

> স্বাধীন ঘটনার পরিপূরকও স্বাধীন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি স্বাধীন ঘটনা A ও B এর জন্য P(A) = 1/4 ও P(B) = 1/6। উভয় ঘটনাই না ঘটার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{7}{12}$"},{"key":"b","text":"$\\frac{23}{24}$"},{"key":"c","text":"$\\frac{5}{8}$"},{"key":"d","text":"$\\frac{1}{24}$"}]$j$::jsonb, 'engine:HM2.10.4.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$দুটি স্বাধীন ঘটনা A ও B এর জন্য P(A) = 1/4 ও P(B) = 1/6। উভয় ঘটনাই না ঘটার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P(A′ ∩ B′) = P(A′)P(B′) = (1 − 1/4)(1 − 1/6)।
= $\frac{5}{8}$।

অন্যগুলো কেন নয়:
- **ক:** স্বাধীন হলে পরিপূরকও স্বাধীন।
- **খ:** এটা উভয় একসাথে না ঘটার নয়।
- **ঘ:** এটা উভয় ঘটার।

> স্বাধীন ঘটনার পরিপূরকও স্বাধীন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি স্বাধীন ঘটনা A ও B এর জন্য P(A) = 1/2 ও P(B) = 1/3। উভয় ঘটনাই না ঘটার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{5}{6}$"},{"key":"b","text":"$\\frac{1}{6}$"},{"key":"c","text":"$\\frac{1}{3}$"},{"key":"d","text":"$\\frac{2}{3}$"}]$j$::jsonb, 'engine:HM2.10.4.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$দুটি স্বাধীন ঘটনা A ও B এর জন্য P(A) = 1/2 ও P(B) = 1/3। উভয় ঘটনাই না ঘটার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P(A′ ∩ B′) = P(A′)P(B′) = (1 − 1/2)(1 − 1/3)।
= $\frac{1}{3}$।

অন্যগুলো কেন নয়:
- **ক:** এটা উভয় একসাথে না ঘটার নয়।
- **খ:** এটা উভয় ঘটার।
- **ঘ:** A common slip value — recheck each step.

> স্বাধীন ঘটনার পরিপূরকও স্বাধীন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি স্বাধীন ঘটনা A ও B এর জন্য P(A) = 1/2 ও P(B) = 1/6। উভয় ঘটনাই না ঘটার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{12}$"},{"key":"b","text":"$\\frac{5}{12}$"},{"key":"c","text":"$\\frac{11}{12}$"},{"key":"d","text":"$\\frac{1}{3}$"}]$j$::jsonb, 'engine:HM2.10.4.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$দুটি স্বাধীন ঘটনা A ও B এর জন্য P(A) = 1/2 ও P(B) = 1/6। উভয় ঘটনাই না ঘটার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P(A′ ∩ B′) = P(A′)P(B′) = (1 − 1/2)(1 − 1/6)।
= $\frac{5}{12}$।

অন্যগুলো কেন নয়:
- **ক:** এটা উভয় ঘটার।
- **গ:** এটা উভয় একসাথে না ঘটার নয়।
- **ঘ:** স্বাধীন হলে পরিপূরকও স্বাধীন।

> স্বাধীন ঘটনার পরিপূরকও স্বাধীন।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.10.2.t010', pg_temp.tid('hmath2', 10, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.10.2.t010","topic":2,"level":2,"vars":{"s":{"set":[2,3,4,5]},"k":{"set":[2,3]}},"variants":[{"stems":["একটি উপাত্তের পরিমিত ব্যবধান {s}। প্রতিটি মানকে {k} দিয়ে গুণ করে 7 যোগ করলে নতুন ভেদাঙ্ক কত?"],"answer":"(k*s)^2","format":"int","positive":true,"distractors":[{"expr":"k*s","why":"এটা নতুন পরিমিত ব্যবধান।"},{"expr":"k*s*s","why":"k² গুণ হয়।"},{"expr":"(k*s)^2 + 7","why":"ধ্রুবক যোগে ভেদাঙ্ক বদলায় না।"}],"solution":["নতুন σ = {k} × {s} = {=k*s}।","ভেদাঙ্ক = {=(k*s)^2}।"]}],"concept":["y = kx + c হলে σᵧ = |k|σₓ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি উপাত্তের পরিমিত ব্যবধান 4। প্রতিটি মানকে 3 দিয়ে গুণ করে 7 যোগ করলে নতুন ভেদাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"144"},{"key":"b","text":"48"},{"key":"c","text":"12"},{"key":"d","text":"151"}]$j$::jsonb, 'engine:HM2.10.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 2) and not exists (select 1 from questions x where x.body = $j$একটি উপাত্তের পরিমিত ব্যবধান 4। প্রতিটি মানকে 3 দিয়ে গুণ করে 7 যোগ করলে নতুন ভেদাঙ্ক কত?$j$ and x.source_note = 'engine:HM2.10.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$নতুন σ = 3 × 4 = 12।
ভেদাঙ্ক = 144।

অন্যগুলো কেন নয়:
- **খ:** k² গুণ হয়।
- **গ:** এটা নতুন পরিমিত ব্যবধান।
- **ঘ:** ধ্রুবক যোগে ভেদাঙ্ক বদলায় না।

> y = kx + c হলে σᵧ = |k|σₓ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি উপাত্তের পরিমিত ব্যবধান 2। প্রতিটি মানকে 3 দিয়ে গুণ করে 7 যোগ করলে নতুন ভেদাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"12"},{"key":"c","text":"36"},{"key":"d","text":"43"}]$j$::jsonb, 'engine:HM2.10.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 2) and not exists (select 1 from questions x where x.body = $j$একটি উপাত্তের পরিমিত ব্যবধান 2। প্রতিটি মানকে 3 দিয়ে গুণ করে 7 যোগ করলে নতুন ভেদাঙ্ক কত?$j$ and x.source_note = 'engine:HM2.10.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$নতুন σ = 3 × 2 = 6।
ভেদাঙ্ক = 36।

অন্যগুলো কেন নয়:
- **ক:** এটা নতুন পরিমিত ব্যবধান।
- **খ:** k² গুণ হয়।
- **ঘ:** ধ্রুবক যোগে ভেদাঙ্ক বদলায় না।

> y = kx + c হলে σᵧ = |k|σₓ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি উপাত্তের পরিমিত ব্যবধান 3। প্রতিটি মানকে 3 দিয়ে গুণ করে 7 যোগ করলে নতুন ভেদাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"81"},{"key":"b","text":"9"},{"key":"c","text":"27"},{"key":"d","text":"88"}]$j$::jsonb, 'engine:HM2.10.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 2) and not exists (select 1 from questions x where x.body = $j$একটি উপাত্তের পরিমিত ব্যবধান 3। প্রতিটি মানকে 3 দিয়ে গুণ করে 7 যোগ করলে নতুন ভেদাঙ্ক কত?$j$ and x.source_note = 'engine:HM2.10.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$নতুন σ = 3 × 3 = 9।
ভেদাঙ্ক = 81।

অন্যগুলো কেন নয়:
- **খ:** এটা নতুন পরিমিত ব্যবধান।
- **গ:** k² গুণ হয়।
- **ঘ:** ধ্রুবক যোগে ভেদাঙ্ক বদলায় না।

> y = kx + c হলে σᵧ = |k|σₓ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি উপাত্তের পরিমিত ব্যবধান 2। প্রতিটি মানকে 2 দিয়ে গুণ করে 7 যোগ করলে নতুন ভেদাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"23"},{"key":"b","text":"16"},{"key":"c","text":"4"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HM2.10.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 2) and not exists (select 1 from questions x where x.body = $j$একটি উপাত্তের পরিমিত ব্যবধান 2। প্রতিটি মানকে 2 দিয়ে গুণ করে 7 যোগ করলে নতুন ভেদাঙ্ক কত?$j$ and x.source_note = 'engine:HM2.10.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$নতুন σ = 2 × 2 = 4।
ভেদাঙ্ক = 16।

অন্যগুলো কেন নয়:
- **ক:** ধ্রুবক যোগে ভেদাঙ্ক বদলায় না।
- **গ:** এটা নতুন পরিমিত ব্যবধান।
- **ঘ:** k² গুণ হয়।

> y = kx + c হলে σᵧ = |k|σₓ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি উপাত্তের পরিমিত ব্যবধান 2। প্রতিটি মানকে 2 দিয়ে গুণ করে 7 যোগ করলে নতুন ভেদাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"23"},{"key":"b","text":"16"},{"key":"c","text":"8"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM2.10.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 2) and not exists (select 1 from questions x where x.body = $j$একটি উপাত্তের পরিমিত ব্যবধান 2। প্রতিটি মানকে 2 দিয়ে গুণ করে 7 যোগ করলে নতুন ভেদাঙ্ক কত?$j$ and x.source_note = 'engine:HM2.10.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$নতুন σ = 2 × 2 = 4।
ভেদাঙ্ক = 16।

অন্যগুলো কেন নয়:
- **ক:** ধ্রুবক যোগে ভেদাঙ্ক বদলায় না।
- **গ:** k² গুণ হয়।
- **ঘ:** এটা নতুন পরিমিত ব্যবধান।

> y = kx + c হলে σᵧ = |k|σₓ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি উপাত্তের পরিমিত ব্যবধান 4। প্রতিটি মানকে 3 দিয়ে গুণ করে 7 যোগ করলে নতুন ভেদাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"48"},{"key":"b","text":"151"},{"key":"c","text":"144"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:HM2.10.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 2) and not exists (select 1 from questions x where x.body = $j$একটি উপাত্তের পরিমিত ব্যবধান 4। প্রতিটি মানকে 3 দিয়ে গুণ করে 7 যোগ করলে নতুন ভেদাঙ্ক কত?$j$ and x.source_note = 'engine:HM2.10.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$নতুন σ = 3 × 4 = 12।
ভেদাঙ্ক = 144।

অন্যগুলো কেন নয়:
- **ক:** k² গুণ হয়।
- **খ:** ধ্রুবক যোগে ভেদাঙ্ক বদলায় না।
- **ঘ:** এটা নতুন পরিমিত ব্যবধান।

> y = kx + c হলে σᵧ = |k|σₓ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি উপাত্তের পরিমিত ব্যবধান 3। প্রতিটি মানকে 2 দিয়ে গুণ করে 7 যোগ করলে নতুন ভেদাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"43"},{"key":"b","text":"6"},{"key":"c","text":"18"},{"key":"d","text":"36"}]$j$::jsonb, 'engine:HM2.10.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 2) and not exists (select 1 from questions x where x.body = $j$একটি উপাত্তের পরিমিত ব্যবধান 3। প্রতিটি মানকে 2 দিয়ে গুণ করে 7 যোগ করলে নতুন ভেদাঙ্ক কত?$j$ and x.source_note = 'engine:HM2.10.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$নতুন σ = 2 × 3 = 6।
ভেদাঙ্ক = 36।

অন্যগুলো কেন নয়:
- **ক:** ধ্রুবক যোগে ভেদাঙ্ক বদলায় না।
- **খ:** এটা নতুন পরিমিত ব্যবধান।
- **গ:** k² গুণ হয়।

> y = kx + c হলে σᵧ = |k|σₓ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি উপাত্তের পরিমিত ব্যবধান 5। প্রতিটি মানকে 2 দিয়ে গুণ করে 7 যোগ করলে নতুন ভেদাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50"},{"key":"b","text":"10"},{"key":"c","text":"107"},{"key":"d","text":"100"}]$j$::jsonb, 'engine:HM2.10.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 2) and not exists (select 1 from questions x where x.body = $j$একটি উপাত্তের পরিমিত ব্যবধান 5। প্রতিটি মানকে 2 দিয়ে গুণ করে 7 যোগ করলে নতুন ভেদাঙ্ক কত?$j$ and x.source_note = 'engine:HM2.10.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$নতুন σ = 2 × 5 = 10।
ভেদাঙ্ক = 100।

অন্যগুলো কেন নয়:
- **ক:** k² গুণ হয়।
- **খ:** এটা নতুন পরিমিত ব্যবধান।
- **গ:** ধ্রুবক যোগে ভেদাঙ্ক বদলায় না।

> y = kx + c হলে σᵧ = |k|σₓ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি উপাত্তের পরিমিত ব্যবধান 2। প্রতিটি মানকে 2 দিয়ে গুণ করে 7 যোগ করলে নতুন ভেদাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"8"},{"key":"c","text":"4"},{"key":"d","text":"23"}]$j$::jsonb, 'engine:HM2.10.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 2) and not exists (select 1 from questions x where x.body = $j$একটি উপাত্তের পরিমিত ব্যবধান 2। প্রতিটি মানকে 2 দিয়ে গুণ করে 7 যোগ করলে নতুন ভেদাঙ্ক কত?$j$ and x.source_note = 'engine:HM2.10.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$নতুন σ = 2 × 2 = 4।
ভেদাঙ্ক = 16।

অন্যগুলো কেন নয়:
- **খ:** k² গুণ হয়।
- **গ:** এটা নতুন পরিমিত ব্যবধান।
- **ঘ:** ধ্রুবক যোগে ভেদাঙ্ক বদলায় না।

> y = kx + c হলে σᵧ = |k|σₓ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি উপাত্তের পরিমিত ব্যবধান 3। প্রতিটি মানকে 2 দিয়ে গুণ করে 7 যোগ করলে নতুন ভেদাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"18"},{"key":"b","text":"36"},{"key":"c","text":"6"},{"key":"d","text":"43"}]$j$::jsonb, 'engine:HM2.10.2.t010', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 2) and not exists (select 1 from questions x where x.body = $j$একটি উপাত্তের পরিমিত ব্যবধান 3। প্রতিটি মানকে 2 দিয়ে গুণ করে 7 যোগ করলে নতুন ভেদাঙ্ক কত?$j$ and x.source_note = 'engine:HM2.10.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$নতুন σ = 2 × 3 = 6।
ভেদাঙ্ক = 36।

অন্যগুলো কেন নয়:
- **ক:** k² গুণ হয়।
- **গ:** এটা নতুন পরিমিত ব্যবধান।
- **ঘ:** ধ্রুবক যোগে ভেদাঙ্ক বদলায় না।

> y = kx + c হলে σᵧ = |k|σₓ।$j$ from q;
