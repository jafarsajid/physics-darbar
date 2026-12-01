-- HSC Higher Math 2nd paper ch1 (real numbers, inequalities), ch2 (linear programming), ch7 (inverse trig, trig equations): engine items, snapshots, board CQs
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.1.2.t001', pg_temp.tid('hmath2', 1, 2), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HM2.1.2.t001","topic":2,"level":1,"vars":{"a":{"set":[2,3,4,5]},"b":{"set":[1,3,5,7]},"c":{"set":[9,11,13,17]}},"variants":[{"stems":["${a}x + {b} < {c}$ অসমতার সমাধান x < কত?"],"answer":"(c-b)/a","format":"frac","positive":true,"distractors":[{"expr":"(c+b)/a","why":"b কে বিয়োগ করো।"},{"expr":"(c-b)*a","why":"a দিয়ে ভাগ।"},{"expr":"c/a - b","why":"আগে b বিয়োগ, তারপর ভাগ।"}],"solution":["{a}x < {c} − {b} = {=c-b}।","x < {=(c-b)/a|frac}।"]}],"concept":["ঋণাত্মক সংখ্যা দিয়ে গুণ/ভাগ করলে অসমতার চিহ্ন উল্টে যায়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$5x + 1 < 13$ অসমতার সমাধান x < কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{14}{5}$"},{"key":"b","text":"60"},{"key":"c","text":"$\\frac{8}{5}$"},{"key":"d","text":"$\\frac{12}{5}$"}]$j$::jsonb, 'engine:HM2.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$$5x + 1 < 13$ অসমতার সমাধান x < কত?$j$ and x.source_note = 'engine:HM2.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$5x < 13 − 1 = 12।
x < $\frac{12}{5}$।

অন্যগুলো কেন নয়:
- **ক:** b কে বিয়োগ করো।
- **খ:** a দিয়ে ভাগ।
- **গ:** আগে b বিয়োগ, তারপর ভাগ।

> ঋণাত্মক সংখ্যা দিয়ে গুণ/ভাগ করলে অসমতার চিহ্ন উল্টে যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$5x + 5 < 13$ অসমতার সমাধান x < কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{16}{5}$"},{"key":"b","text":"$\\frac{18}{5}$"},{"key":"c","text":"$\\frac{8}{5}$"},{"key":"d","text":"40"}]$j$::jsonb, 'engine:HM2.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$$5x + 5 < 13$ অসমতার সমাধান x < কত?$j$ and x.source_note = 'engine:HM2.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$5x < 13 − 5 = 8।
x < $\frac{8}{5}$।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** b কে বিয়োগ করো।
- **ঘ:** a দিয়ে ভাগ।

> ঋণাত্মক সংখ্যা দিয়ে গুণ/ভাগ করলে অসমতার চিহ্ন উল্টে যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$3x + 1 < 13$ অসমতার সমাধান x < কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"4"},{"key":"b","text":"$\\frac{10}{3}$"},{"key":"c","text":"$\\frac{14}{3}$"},{"key":"d","text":"36"}]$j$::jsonb, 'engine:HM2.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$$3x + 1 < 13$ অসমতার সমাধান x < কত?$j$ and x.source_note = 'engine:HM2.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$3x < 13 − 1 = 12।
x < 4।

অন্যগুলো কেন নয়:
- **খ:** আগে b বিয়োগ, তারপর ভাগ।
- **গ:** b কে বিয়োগ করো।
- **ঘ:** a দিয়ে ভাগ।

> ঋণাত্মক সংখ্যা দিয়ে গুণ/ভাগ করলে অসমতার চিহ্ন উল্টে যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$5x + 3 < 9$ অসমতার সমাধান x < কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{3}{5}$"},{"key":"b","text":"$\\frac{12}{5}$"},{"key":"c","text":"30"},{"key":"d","text":"$\\frac{6}{5}$"}]$j$::jsonb, 'engine:HM2.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$$5x + 3 < 9$ অসমতার সমাধান x < কত?$j$ and x.source_note = 'engine:HM2.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$5x < 9 − 3 = 6।
x < $\frac{6}{5}$।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** b কে বিয়োগ করো।
- **গ:** a দিয়ে ভাগ।

> ঋণাত্মক সংখ্যা দিয়ে গুণ/ভাগ করলে অসমতার চিহ্ন উল্টে যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$4x + 5 < 17$ অসমতার সমাধান x < কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{11}{2}$"},{"key":"b","text":"48"},{"key":"c","text":"6"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM2.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$$4x + 5 < 17$ অসমতার সমাধান x < কত?$j$ and x.source_note = 'engine:HM2.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$4x < 17 − 5 = 12।
x < 3।

অন্যগুলো কেন নয়:
- **ক:** b কে বিয়োগ করো।
- **খ:** a দিয়ে ভাগ।
- **গ:** A common slip value — recheck each step.

> ঋণাত্মক সংখ্যা দিয়ে গুণ/ভাগ করলে অসমতার চিহ্ন উল্টে যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$4x + 1 < 11$ অসমতার সমাধান x < কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{5}{2}$"},{"key":"b","text":"40"},{"key":"c","text":"$\\frac{7}{4}$"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM2.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$$4x + 1 < 11$ অসমতার সমাধান x < কত?$j$ and x.source_note = 'engine:HM2.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$4x < 11 − 1 = 10।
x < $\frac{5}{2}$।

অন্যগুলো কেন নয়:
- **খ:** a দিয়ে ভাগ।
- **গ:** আগে b বিয়োগ, তারপর ভাগ।
- **ঘ:** b কে বিয়োগ করো।

> ঋণাত্মক সংখ্যা দিয়ে গুণ/ভাগ করলে অসমতার চিহ্ন উল্টে যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$3x + 1 < 11$ অসমতার সমাধান x < কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"30"},{"key":"b","text":"$\\frac{10}{3}$"},{"key":"c","text":"4"},{"key":"d","text":"$\\frac{8}{3}$"}]$j$::jsonb, 'engine:HM2.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$$3x + 1 < 11$ অসমতার সমাধান x < কত?$j$ and x.source_note = 'engine:HM2.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$3x < 11 − 1 = 10।
x < $\frac{10}{3}$।

অন্যগুলো কেন নয়:
- **ক:** a দিয়ে ভাগ।
- **গ:** b কে বিয়োগ করো।
- **ঘ:** আগে b বিয়োগ, তারপর ভাগ।

> ঋণাত্মক সংখ্যা দিয়ে গুণ/ভাগ করলে অসমতার চিহ্ন উল্টে যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$3x + 1 < 9$ অসমতার সমাধান x < কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"24"},{"key":"b","text":"$\\frac{8}{3}$"},{"key":"c","text":"2"},{"key":"d","text":"$\\frac{10}{3}$"}]$j$::jsonb, 'engine:HM2.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$$3x + 1 < 9$ অসমতার সমাধান x < কত?$j$ and x.source_note = 'engine:HM2.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$3x < 9 − 1 = 8।
x < $\frac{8}{3}$।

অন্যগুলো কেন নয়:
- **ক:** a দিয়ে ভাগ।
- **গ:** আগে b বিয়োগ, তারপর ভাগ।
- **ঘ:** b কে বিয়োগ করো।

> ঋণাত্মক সংখ্যা দিয়ে গুণ/ভাগ করলে অসমতার চিহ্ন উল্টে যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$5x + 3 < 9$ অসমতার সমাধান x < কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{6}{5}$"},{"key":"b","text":"$\\frac{3}{5}$"},{"key":"c","text":"$\\frac{12}{5}$"},{"key":"d","text":"30"}]$j$::jsonb, 'engine:HM2.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$$5x + 3 < 9$ অসমতার সমাধান x < কত?$j$ and x.source_note = 'engine:HM2.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$5x < 9 − 3 = 6।
x < $\frac{6}{5}$।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** b কে বিয়োগ করো।
- **ঘ:** a দিয়ে ভাগ।

> ঋণাত্মক সংখ্যা দিয়ে গুণ/ভাগ করলে অসমতার চিহ্ন উল্টে যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$4x + 3 < 13$ অসমতার সমাধান x < কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"4"},{"key":"b","text":"$\\frac{1}{4}$"},{"key":"c","text":"40"},{"key":"d","text":"$\\frac{5}{2}$"}]$j$::jsonb, 'engine:HM2.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$$4x + 3 < 13$ অসমতার সমাধান x < কত?$j$ and x.source_note = 'engine:HM2.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$4x < 13 − 3 = 10।
x < $\frac{5}{2}$।

অন্যগুলো কেন নয়:
- **ক:** b কে বিয়োগ করো।
- **খ:** আগে b বিয়োগ, তারপর ভাগ।
- **গ:** a দিয়ে ভাগ।

> ঋণাত্মক সংখ্যা দিয়ে গুণ/ভাগ করলে অসমতার চিহ্ন উল্টে যায়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.1.3.t001', pg_temp.tid('hmath2', 1, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.1.3.t001","topic":3,"level":2,"vars":{"a":{"set":[1,2,3,-1,-2]},"b":{"set":[2,3,4,5]}},"variants":[{"stems":["$|x {signed(-a)}| < {b}$ অসমতার সমাধানে x এর বৃহত্তম পূর্ণসংখ্যা মান কত?"],"answer":"a+b-1","format":"int","positive":false,"distractors":[{"expr":"a+b","why":"অসমতা কঠোর (<), তাই প্রান্তবিন্দু বাদ।"},{"expr":"b-1","why":"কেন্দ্র {a} যোগ করো।"},{"expr":"a-b+1","why":"এটা ক্ষুদ্রতম মান।"}],"solution":["−{b} < x − ({a}) < {b} → {=a-b} < x < {=a+b}।","বৃহত্তম পূর্ণসংখ্যা = {=a+b-1}।"]}],"concept":["|x − a| < b ⇔ a − b < x < a + b।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$|x - 3| < 4$ অসমতার সমাধানে x এর বৃহত্তম পূর্ণসংখ্যা মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"3"},{"key":"c","text":"7"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:HM2.1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$$|x - 3| < 4$ অসমতার সমাধানে x এর বৃহত্তম পূর্ণসংখ্যা মান কত?$j$ and x.source_note = 'engine:HM2.1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$−4 < x − (3) < 4 → −1 < x < 7।
বৃহত্তম পূর্ণসংখ্যা = 6।

অন্যগুলো কেন নয়:
- **খ:** কেন্দ্র 3 যোগ করো।
- **গ:** অসমতা কঠোর (<), তাই প্রান্তবিন্দু বাদ।
- **ঘ:** এটা ক্ষুদ্রতম মান।

> |x − a| < b ⇔ a − b < x < a + b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$|x - 3| < 4$ অসমতার সমাধানে x এর বৃহত্তম পূর্ণসংখ্যা মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"0"},{"key":"c","text":"3"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:HM2.1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$$|x - 3| < 4$ অসমতার সমাধানে x এর বৃহত্তম পূর্ণসংখ্যা মান কত?$j$ and x.source_note = 'engine:HM2.1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$−4 < x − (3) < 4 → −1 < x < 7।
বৃহত্তম পূর্ণসংখ্যা = 6।

অন্যগুলো কেন নয়:
- **খ:** এটা ক্ষুদ্রতম মান।
- **গ:** কেন্দ্র 3 যোগ করো।
- **ঘ:** অসমতা কঠোর (<), তাই প্রান্তবিন্দু বাদ।

> |x − a| < b ⇔ a − b < x < a + b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$|x - 2| < 5$ অসমতার সমাধানে x এর বৃহত্তম পূর্ণসংখ্যা মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−2"},{"key":"b","text":"4"},{"key":"c","text":"6"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:HM2.1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$$|x - 2| < 5$ অসমতার সমাধানে x এর বৃহত্তম পূর্ণসংখ্যা মান কত?$j$ and x.source_note = 'engine:HM2.1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$−5 < x − (2) < 5 → −3 < x < 7।
বৃহত্তম পূর্ণসংখ্যা = 6।

অন্যগুলো কেন নয়:
- **ক:** এটা ক্ষুদ্রতম মান।
- **খ:** কেন্দ্র 2 যোগ করো।
- **ঘ:** অসমতা কঠোর (<), তাই প্রান্তবিন্দু বাদ।

> |x − a| < b ⇔ a − b < x < a + b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$|x + 2| < 4$ অসমতার সমাধানে x এর বৃহত্তম পূর্ণসংখ্যা মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"3"},{"key":"c","text":"2"},{"key":"d","text":"−5"}]$j$::jsonb, 'engine:HM2.1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$$|x + 2| < 4$ অসমতার সমাধানে x এর বৃহত্তম পূর্ণসংখ্যা মান কত?$j$ and x.source_note = 'engine:HM2.1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$−4 < x − (−2) < 4 → −6 < x < 2।
বৃহত্তম পূর্ণসংখ্যা = 1।

অন্যগুলো কেন নয়:
- **খ:** কেন্দ্র −2 যোগ করো।
- **গ:** অসমতা কঠোর (<), তাই প্রান্তবিন্দু বাদ।
- **ঘ:** এটা ক্ষুদ্রতম মান।

> |x − a| < b ⇔ a − b < x < a + b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$|x - 1| < 2$ অসমতার সমাধানে x এর বৃহত্তম পূর্ণসংখ্যা মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"0"},{"key":"c","text":"3"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM2.1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$$|x - 1| < 2$ অসমতার সমাধানে x এর বৃহত্তম পূর্ণসংখ্যা মান কত?$j$ and x.source_note = 'engine:HM2.1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$−2 < x − (1) < 2 → −1 < x < 3।
বৃহত্তম পূর্ণসংখ্যা = 2।

অন্যগুলো কেন নয়:
- **খ:** এটা ক্ষুদ্রতম মান।
- **গ:** অসমতা কঠোর (<), তাই প্রান্তবিন্দু বাদ।
- **ঘ:** কেন্দ্র 1 যোগ করো।

> |x − a| < b ⇔ a − b < x < a + b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$|x + 2| < 3$ অসমতার সমাধানে x এর বৃহত্তম পূর্ণসংখ্যা মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0"},{"key":"b","text":"2"},{"key":"c","text":"1"},{"key":"d","text":"−4"}]$j$::jsonb, 'engine:HM2.1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$$|x + 2| < 3$ অসমতার সমাধানে x এর বৃহত্তম পূর্ণসংখ্যা মান কত?$j$ and x.source_note = 'engine:HM2.1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$−3 < x − (−2) < 3 → −5 < x < 1।
বৃহত্তম পূর্ণসংখ্যা = 0।

অন্যগুলো কেন নয়:
- **খ:** কেন্দ্র −2 যোগ করো।
- **গ:** অসমতা কঠোর (<), তাই প্রান্তবিন্দু বাদ।
- **ঘ:** এটা ক্ষুদ্রতম মান।

> |x − a| < b ⇔ a − b < x < a + b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$|x - 1| < 4$ অসমতার সমাধানে x এর বৃহত্তম পূর্ণসংখ্যা মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"−2"},{"key":"c","text":"5"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM2.1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$$|x - 1| < 4$ অসমতার সমাধানে x এর বৃহত্তম পূর্ণসংখ্যা মান কত?$j$ and x.source_note = 'engine:HM2.1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$−4 < x − (1) < 4 → −3 < x < 5।
বৃহত্তম পূর্ণসংখ্যা = 4।

অন্যগুলো কেন নয়:
- **খ:** এটা ক্ষুদ্রতম মান।
- **গ:** অসমতা কঠোর (<), তাই প্রান্তবিন্দু বাদ।
- **ঘ:** কেন্দ্র 1 যোগ করো।

> |x − a| < b ⇔ a − b < x < a + b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$|x + 2| < 4$ অসমতার সমাধানে x এর বৃহত্তম পূর্ণসংখ্যা মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"−5"},{"key":"c","text":"2"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM2.1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$$|x + 2| < 4$ অসমতার সমাধানে x এর বৃহত্তম পূর্ণসংখ্যা মান কত?$j$ and x.source_note = 'engine:HM2.1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$−4 < x − (−2) < 4 → −6 < x < 2।
বৃহত্তম পূর্ণসংখ্যা = 1।

অন্যগুলো কেন নয়:
- **ক:** কেন্দ্র −2 যোগ করো।
- **খ:** এটা ক্ষুদ্রতম মান।
- **গ:** অসমতা কঠোর (<), তাই প্রান্তবিন্দু বাদ।

> |x − a| < b ⇔ a − b < x < a + b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$|x + 2| < 2$ অসমতার সমাধানে x এর বৃহত্তম পূর্ণসংখ্যা মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−3"},{"key":"b","text":"0"},{"key":"c","text":"1"},{"key":"d","text":"−1"}]$j$::jsonb, 'engine:HM2.1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$$|x + 2| < 2$ অসমতার সমাধানে x এর বৃহত্তম পূর্ণসংখ্যা মান কত?$j$ and x.source_note = 'engine:HM2.1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$−2 < x − (−2) < 2 → −4 < x < 0।
বৃহত্তম পূর্ণসংখ্যা = −1।

অন্যগুলো কেন নয়:
- **ক:** এটা ক্ষুদ্রতম মান।
- **খ:** অসমতা কঠোর (<), তাই প্রান্তবিন্দু বাদ।
- **গ:** কেন্দ্র −2 যোগ করো।

> |x − a| < b ⇔ a − b < x < a + b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$|x + 2| < 2$ অসমতার সমাধানে x এর বৃহত্তম পূর্ণসংখ্যা মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−1"},{"key":"b","text":"1"},{"key":"c","text":"−3"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:HM2.1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$$|x + 2| < 2$ অসমতার সমাধানে x এর বৃহত্তম পূর্ণসংখ্যা মান কত?$j$ and x.source_note = 'engine:HM2.1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$−2 < x − (−2) < 2 → −4 < x < 0।
বৃহত্তম পূর্ণসংখ্যা = −1।

অন্যগুলো কেন নয়:
- **খ:** কেন্দ্র −2 যোগ করো।
- **গ:** এটা ক্ষুদ্রতম মান।
- **ঘ:** অসমতা কঠোর (<), তাই প্রান্তবিন্দু বাদ।

> |x − a| < b ⇔ a − b < x < a + b।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.1.3.t002', pg_temp.tid('hmath2', 1, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.1.3.t002","topic":3,"level":2,"vars":{"a":{"set":[1,2,3]},"b":{"set":[3,4,5]}},"variants":[{"stems":["$|x {signed(-a)}| \\ge {b}$ অসমতার সমাধানে ধনাত্মক পূর্ণসংখ্যার মধ্যে ক্ষুদ্রতমটি কত?"],"answer":"a+b","format":"int","positive":true,"distractors":[{"expr":"a+b-1","why":"≥ তাই প্রান্তবিন্দু অন্তর্ভুক্ত, কিন্তু সীমা a + b।"},{"expr":"b","why":"কেন্দ্র যোগ করো।"},{"expr":"a-b","why":"এটা বাম দিকের সীমা।"}],"solution":["x − {a} ≥ {b} অথবা x − {a} ≤ −{b} → x ≥ {=a+b} অথবা x ≤ {=a-b}।","ক্ষুদ্রতম ধনাত্মক পূর্ণসংখ্যা = {=a+b}।"]}],"concept":["|x − a| ≥ b ⇔ x ≤ a − b অথবা x ≥ a + b।"],"constraints":["a < b"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$|x - 1| \ge 5$ অসমতার সমাধানে ধনাত্মক পূর্ণসংখ্যার মধ্যে ক্ষুদ্রতমটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"3"},{"key":"c","text":"12"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM2.1.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$$|x - 1| \ge 5$ অসমতার সমাধানে ধনাত্মক পূর্ণসংখ্যার মধ্যে ক্ষুদ্রতমটি কত?$j$ and x.source_note = 'engine:HM2.1.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$x − 1 ≥ 5 অথবা x − 1 ≤ −5 → x ≥ 6 অথবা x ≤ −4।
ক্ষুদ্রতম ধনাত্মক পূর্ণসংখ্যা = 6।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** ≥ তাই প্রান্তবিন্দু অন্তর্ভুক্ত, কিন্তু সীমা a + b।

> |x − a| ≥ b ⇔ x ≤ a − b অথবা x ≥ a + b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$|x - 1| \ge 4$ অসমতার সমাধানে ধনাত্মক পূর্ণসংখ্যার মধ্যে ক্ষুদ্রতমটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"10"},{"key":"c","text":"6"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM2.1.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$$|x - 1| \ge 4$ অসমতার সমাধানে ধনাত্মক পূর্ণসংখ্যার মধ্যে ক্ষুদ্রতমটি কত?$j$ and x.source_note = 'engine:HM2.1.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$x − 1 ≥ 4 অথবা x − 1 ≤ −4 → x ≥ 5 অথবা x ≤ −3।
ক্ষুদ্রতম ধনাত্মক পূর্ণসংখ্যা = 5।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** ≥ তাই প্রান্তবিন্দু অন্তর্ভুক্ত, কিন্তু সীমা a + b।

> |x − a| ≥ b ⇔ x ≤ a − b অথবা x ≥ a + b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$|x - 3| \ge 5$ অসমতার সমাধানে ধনাত্মক পূর্ণসংখ্যার মধ্যে ক্ষুদ্রতমটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"7"},{"key":"c","text":"8"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM2.1.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$$|x - 3| \ge 5$ অসমতার সমাধানে ধনাত্মক পূর্ণসংখ্যার মধ্যে ক্ষুদ্রতমটি কত?$j$ and x.source_note = 'engine:HM2.1.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$x − 3 ≥ 5 অথবা x − 3 ≤ −5 → x ≥ 8 অথবা x ≤ −2।
ক্ষুদ্রতম ধনাত্মক পূর্ণসংখ্যা = 8।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** ≥ তাই প্রান্তবিন্দু অন্তর্ভুক্ত, কিন্তু সীমা a + b।
- **ঘ:** কেন্দ্র যোগ করো।

> |x − a| ≥ b ⇔ x ≤ a − b অথবা x ≥ a + b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$|x - 3| \ge 5$ অসমতার সমাধানে ধনাত্মক পূর্ণসংখ্যার মধ্যে ক্ষুদ্রতমটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"8"},{"key":"c","text":"7"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM2.1.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$$|x - 3| \ge 5$ অসমতার সমাধানে ধনাত্মক পূর্ণসংখ্যার মধ্যে ক্ষুদ্রতমটি কত?$j$ and x.source_note = 'engine:HM2.1.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$x − 3 ≥ 5 অথবা x − 3 ≤ −5 → x ≥ 8 অথবা x ≤ −2।
ক্ষুদ্রতম ধনাত্মক পূর্ণসংখ্যা = 8।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** ≥ তাই প্রান্তবিন্দু অন্তর্ভুক্ত, কিন্তু সীমা a + b।
- **ঘ:** কেন্দ্র যোগ করো।

> |x − a| ≥ b ⇔ x ≤ a − b অথবা x ≥ a + b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$|x - 2| \ge 3$ অসমতার সমাধানে ধনাত্মক পূর্ণসংখ্যার মধ্যে ক্ষুদ্রতমটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"10"},{"key":"c","text":"3"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM2.1.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$$|x - 2| \ge 3$ অসমতার সমাধানে ধনাত্মক পূর্ণসংখ্যার মধ্যে ক্ষুদ্রতমটি কত?$j$ and x.source_note = 'engine:HM2.1.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$x − 2 ≥ 3 অথবা x − 2 ≤ −3 → x ≥ 5 অথবা x ≤ −1।
ক্ষুদ্রতম ধনাত্মক পূর্ণসংখ্যা = 5।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** কেন্দ্র যোগ করো।
- **ঘ:** ≥ তাই প্রান্তবিন্দু অন্তর্ভুক্ত, কিন্তু সীমা a + b।

> |x − a| ≥ b ⇔ x ≤ a − b অথবা x ≥ a + b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$|x - 1| \ge 3$ অসমতার সমাধানে ধনাত্মক পূর্ণসংখ্যার মধ্যে ক্ষুদ্রতমটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"8"},{"key":"c","text":"2"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM2.1.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$$|x - 1| \ge 3$ অসমতার সমাধানে ধনাত্মক পূর্ণসংখ্যার মধ্যে ক্ষুদ্রতমটি কত?$j$ and x.source_note = 'engine:HM2.1.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$x − 1 ≥ 3 অথবা x − 1 ≤ −3 → x ≥ 4 অথবা x ≤ −2।
ক্ষুদ্রতম ধনাত্মক পূর্ণসংখ্যা = 4।

অন্যগুলো কেন নয়:
- **ক:** ≥ তাই প্রান্তবিন্দু অন্তর্ভুক্ত, কিন্তু সীমা a + b।
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> |x − a| ≥ b ⇔ x ≤ a − b অথবা x ≥ a + b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$|x - 2| \ge 5$ অসমতার সমাধানে ধনাত্মক পূর্ণসংখ্যার মধ্যে ক্ষুদ্রতমটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"7"},{"key":"c","text":"6"},{"key":"d","text":"14"}]$j$::jsonb, 'engine:HM2.1.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$$|x - 2| \ge 5$ অসমতার সমাধানে ধনাত্মক পূর্ণসংখ্যার মধ্যে ক্ষুদ্রতমটি কত?$j$ and x.source_note = 'engine:HM2.1.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$x − 2 ≥ 5 অথবা x − 2 ≤ −5 → x ≥ 7 অথবা x ≤ −3।
ক্ষুদ্রতম ধনাত্মক পূর্ণসংখ্যা = 7।

অন্যগুলো কেন নয়:
- **ক:** কেন্দ্র যোগ করো।
- **গ:** ≥ তাই প্রান্তবিন্দু অন্তর্ভুক্ত, কিন্তু সীমা a + b।
- **ঘ:** A common slip value — recheck each step.

> |x − a| ≥ b ⇔ x ≤ a − b অথবা x ≥ a + b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$|x - 3| \ge 4$ অসমতার সমাধানে ধনাত্মক পূর্ণসংখ্যার মধ্যে ক্ষুদ্রতমটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7"},{"key":"b","text":"14"},{"key":"c","text":"6"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM2.1.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$$|x - 3| \ge 4$ অসমতার সমাধানে ধনাত্মক পূর্ণসংখ্যার মধ্যে ক্ষুদ্রতমটি কত?$j$ and x.source_note = 'engine:HM2.1.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$x − 3 ≥ 4 অথবা x − 3 ≤ −4 → x ≥ 7 অথবা x ≤ −1।
ক্ষুদ্রতম ধনাত্মক পূর্ণসংখ্যা = 7।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** ≥ তাই প্রান্তবিন্দু অন্তর্ভুক্ত, কিন্তু সীমা a + b।
- **ঘ:** কেন্দ্র যোগ করো।

> |x − a| ≥ b ⇔ x ≤ a − b অথবা x ≥ a + b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$|x - 1| \ge 3$ অসমতার সমাধানে ধনাত্মক পূর্ণসংখ্যার মধ্যে ক্ষুদ্রতমটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"3"},{"key":"c","text":"8"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM2.1.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$$|x - 1| \ge 3$ অসমতার সমাধানে ধনাত্মক পূর্ণসংখ্যার মধ্যে ক্ষুদ্রতমটি কত?$j$ and x.source_note = 'engine:HM2.1.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$x − 1 ≥ 3 অথবা x − 1 ≤ −3 → x ≥ 4 অথবা x ≤ −2।
ক্ষুদ্রতম ধনাত্মক পূর্ণসংখ্যা = 4।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** ≥ তাই প্রান্তবিন্দু অন্তর্ভুক্ত, কিন্তু সীমা a + b।
- **গ:** A common slip value — recheck each step.

> |x − a| ≥ b ⇔ x ≤ a − b অথবা x ≥ a + b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$|x - 1| \ge 5$ অসমতার সমাধানে ধনাত্মক পূর্ণসংখ্যার মধ্যে ক্ষুদ্রতমটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12"},{"key":"b","text":"6"},{"key":"c","text":"3"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM2.1.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$$|x - 1| \ge 5$ অসমতার সমাধানে ধনাত্মক পূর্ণসংখ্যার মধ্যে ক্ষুদ্রতমটি কত?$j$ and x.source_note = 'engine:HM2.1.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$x − 1 ≥ 5 অথবা x − 1 ≤ −5 → x ≥ 6 অথবা x ≤ −4।
ক্ষুদ্রতম ধনাত্মক পূর্ণসংখ্যা = 6।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** ≥ তাই প্রান্তবিন্দু অন্তর্ভুক্ত, কিন্তু সীমা a + b।

> |x − a| ≥ b ⇔ x ≤ a − b অথবা x ≥ a + b।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.1.2.t002', pg_temp.tid('hmath2', 1, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.1.2.t002","topic":2,"level":2,"vars":{"z":{"set":[1]}},"contexts":[{"e":"x^2 - 5x + 6 < 0","v":"2 < x < 3","w1":"x < 2 \\text{ অথবা } x > 3","w2":"-3 < x < -2","w3":"x > 3"},{"e":"x^2 - x - 6 > 0","v":"x < -2 \\text{ অথবা } x > 3","w1":"-2 < x < 3","w2":"x > 3","w3":"-3 < x < 2"},{"e":"x^2 - 9 \\le 0","v":"-3 \\le x \\le 3","w1":"x \\le -3 \\text{ অথবা } x \\ge 3","w2":"x \\le 3","w3":"0 \\le x \\le 3"},{"e":"x^2 + 2x - 8 \\ge 0","v":"x \\le -4 \\text{ অথবা } x \\ge 2","w1":"-4 \\le x \\le 2","w2":"x \\ge 2","w3":"x \\le -2 \\text{ অথবা } x \\ge 4"},{"e":"(x - 1)(x + 4) < 0","v":"-4 < x < 1","w1":"x < -4 \\text{ অথবা } x > 1","w2":"-1 < x < 4","w3":"x < 1"}],"variants":[{"stems":["${e}$ অসমতার সমাধান কোনটি?"],"answer_text":"${v}$","distractors":[{"text":"${w1}$","why":"< 0 হলে দুই মূলের মাঝে, > 0 হলে বাইরে।"},{"text":"${w2}$","why":"মূলের চিহ্ন আবার দেখো।"},{"text":"${w3}$","why":"সম্পূর্ণ ব্যবধি নাও।"}],"solution":["দ্বিঘাত রাশির মূল নির্ণয় করে সংখ্যারেখায় চিহ্ন বিচার।","সমাধান: ${v}$।"]}],"concept":["(x − α)(x − β) < 0 ⇔ α < x < β (α < β)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 - 5x + 6 < 0$ অসমতার সমাধান কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$x < 2 \\text{ অথবা } x > 3$"},{"key":"b","text":"$-3 < x < -2$"},{"key":"c","text":"$2 < x < 3$"},{"key":"d","text":"$x > 3$"}]$j$::jsonb, 'engine:HM2.1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 - 5x + 6 < 0$ অসমতার সমাধান কোনটি?$j$ and x.source_note = 'engine:HM2.1.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$দ্বিঘাত রাশির মূল নির্ণয় করে সংখ্যারেখায় চিহ্ন বিচার।
সমাধান: $2 < x < 3$।

অন্যগুলো কেন নয়:
- **ক:** < 0 হলে দুই মূলের মাঝে, > 0 হলে বাইরে।
- **খ:** মূলের চিহ্ন আবার দেখো।
- **ঘ:** সম্পূর্ণ ব্যবধি নাও।

> (x − α)(x − β) < 0 ⇔ α < x < β (α < β)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 - 9 \le 0$ অসমতার সমাধান কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$0 \\le x \\le 3$"},{"key":"b","text":"$x \\le 3$"},{"key":"c","text":"$-3 \\le x \\le 3$"},{"key":"d","text":"$x \\le -3 \\text{ অথবা } x \\ge 3$"}]$j$::jsonb, 'engine:HM2.1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 - 9 \le 0$ অসমতার সমাধান কোনটি?$j$ and x.source_note = 'engine:HM2.1.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$দ্বিঘাত রাশির মূল নির্ণয় করে সংখ্যারেখায় চিহ্ন বিচার।
সমাধান: $-3 \le x \le 3$।

অন্যগুলো কেন নয়:
- **ক:** সম্পূর্ণ ব্যবধি নাও।
- **খ:** মূলের চিহ্ন আবার দেখো।
- **ঘ:** < 0 হলে দুই মূলের মাঝে, > 0 হলে বাইরে।

> (x − α)(x − β) < 0 ⇔ α < x < β (α < β)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(x - 1)(x + 4) < 0$ অসমতার সমাধান কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$x < 1$"},{"key":"b","text":"$x < -4 \\text{ অথবা } x > 1$"},{"key":"c","text":"$-1 < x < 4$"},{"key":"d","text":"$-4 < x < 1$"}]$j$::jsonb, 'engine:HM2.1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$$(x - 1)(x + 4) < 0$ অসমতার সমাধান কোনটি?$j$ and x.source_note = 'engine:HM2.1.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$দ্বিঘাত রাশির মূল নির্ণয় করে সংখ্যারেখায় চিহ্ন বিচার।
সমাধান: $-4 < x < 1$।

অন্যগুলো কেন নয়:
- **ক:** সম্পূর্ণ ব্যবধি নাও।
- **খ:** < 0 হলে দুই মূলের মাঝে, > 0 হলে বাইরে।
- **গ:** মূলের চিহ্ন আবার দেখো।

> (x − α)(x − β) < 0 ⇔ α < x < β (α < β)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + 2x - 8 \ge 0$ অসমতার সমাধান কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-4 \\le x \\le 2$"},{"key":"b","text":"$x \\le -2 \\text{ অথবা } x \\ge 4$"},{"key":"c","text":"$x \\le -4 \\text{ অথবা } x \\ge 2$"},{"key":"d","text":"$x \\ge 2$"}]$j$::jsonb, 'engine:HM2.1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 + 2x - 8 \ge 0$ অসমতার সমাধান কোনটি?$j$ and x.source_note = 'engine:HM2.1.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$দ্বিঘাত রাশির মূল নির্ণয় করে সংখ্যারেখায় চিহ্ন বিচার।
সমাধান: $x \le -4 \text{ অথবা } x \ge 2$।

অন্যগুলো কেন নয়:
- **ক:** < 0 হলে দুই মূলের মাঝে, > 0 হলে বাইরে।
- **খ:** সম্পূর্ণ ব্যবধি নাও।
- **ঘ:** মূলের চিহ্ন আবার দেখো।

> (x − α)(x − β) < 0 ⇔ α < x < β (α < β)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 - 9 \le 0$ অসমতার সমাধান কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$x \\le -3 \\text{ অথবা } x \\ge 3$"},{"key":"b","text":"$0 \\le x \\le 3$"},{"key":"c","text":"$x \\le 3$"},{"key":"d","text":"$-3 \\le x \\le 3$"}]$j$::jsonb, 'engine:HM2.1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 - 9 \le 0$ অসমতার সমাধান কোনটি?$j$ and x.source_note = 'engine:HM2.1.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$দ্বিঘাত রাশির মূল নির্ণয় করে সংখ্যারেখায় চিহ্ন বিচার।
সমাধান: $-3 \le x \le 3$।

অন্যগুলো কেন নয়:
- **ক:** < 0 হলে দুই মূলের মাঝে, > 0 হলে বাইরে।
- **খ:** সম্পূর্ণ ব্যবধি নাও।
- **গ:** মূলের চিহ্ন আবার দেখো।

> (x − α)(x − β) < 0 ⇔ α < x < β (α < β)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 - x - 6 > 0$ অসমতার সমাধান কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$x < -2 \\text{ অথবা } x > 3$"},{"key":"b","text":"$-2 < x < 3$"},{"key":"c","text":"$x > 3$"},{"key":"d","text":"$-3 < x < 2$"}]$j$::jsonb, 'engine:HM2.1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 - x - 6 > 0$ অসমতার সমাধান কোনটি?$j$ and x.source_note = 'engine:HM2.1.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$দ্বিঘাত রাশির মূল নির্ণয় করে সংখ্যারেখায় চিহ্ন বিচার।
সমাধান: $x < -2 \text{ অথবা } x > 3$।

অন্যগুলো কেন নয়:
- **খ:** < 0 হলে দুই মূলের মাঝে, > 0 হলে বাইরে।
- **গ:** মূলের চিহ্ন আবার দেখো।
- **ঘ:** সম্পূর্ণ ব্যবধি নাও।

> (x − α)(x − β) < 0 ⇔ α < x < β (α < β)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 - 5x + 6 < 0$ অসমতার সমাধান কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-3 < x < -2$"},{"key":"b","text":"$x > 3$"},{"key":"c","text":"$2 < x < 3$"},{"key":"d","text":"$x < 2 \\text{ অথবা } x > 3$"}]$j$::jsonb, 'engine:HM2.1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 - 5x + 6 < 0$ অসমতার সমাধান কোনটি?$j$ and x.source_note = 'engine:HM2.1.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$দ্বিঘাত রাশির মূল নির্ণয় করে সংখ্যারেখায় চিহ্ন বিচার।
সমাধান: $2 < x < 3$।

অন্যগুলো কেন নয়:
- **ক:** মূলের চিহ্ন আবার দেখো।
- **খ:** সম্পূর্ণ ব্যবধি নাও।
- **ঘ:** < 0 হলে দুই মূলের মাঝে, > 0 হলে বাইরে।

> (x − α)(x − β) < 0 ⇔ α < x < β (α < β)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(x - 1)(x + 4) < 0$ অসমতার সমাধান কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-4 < x < 1$"},{"key":"b","text":"$x < 1$"},{"key":"c","text":"$x < -4 \\text{ অথবা } x > 1$"},{"key":"d","text":"$-1 < x < 4$"}]$j$::jsonb, 'engine:HM2.1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$$(x - 1)(x + 4) < 0$ অসমতার সমাধান কোনটি?$j$ and x.source_note = 'engine:HM2.1.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$দ্বিঘাত রাশির মূল নির্ণয় করে সংখ্যারেখায় চিহ্ন বিচার।
সমাধান: $-4 < x < 1$।

অন্যগুলো কেন নয়:
- **খ:** সম্পূর্ণ ব্যবধি নাও।
- **গ:** < 0 হলে দুই মূলের মাঝে, > 0 হলে বাইরে।
- **ঘ:** মূলের চিহ্ন আবার দেখো।

> (x − α)(x − β) < 0 ⇔ α < x < β (α < β)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(x - 1)(x + 4) < 0$ অসমতার সমাধান কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$x < -4 \\text{ অথবা } x > 1$"},{"key":"b","text":"$x < 1$"},{"key":"c","text":"$-4 < x < 1$"},{"key":"d","text":"$-1 < x < 4$"}]$j$::jsonb, 'engine:HM2.1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$$(x - 1)(x + 4) < 0$ অসমতার সমাধান কোনটি?$j$ and x.source_note = 'engine:HM2.1.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$দ্বিঘাত রাশির মূল নির্ণয় করে সংখ্যারেখায় চিহ্ন বিচার।
সমাধান: $-4 < x < 1$।

অন্যগুলো কেন নয়:
- **ক:** < 0 হলে দুই মূলের মাঝে, > 0 হলে বাইরে।
- **খ:** সম্পূর্ণ ব্যবধি নাও।
- **ঘ:** মূলের চিহ্ন আবার দেখো।

> (x − α)(x − β) < 0 ⇔ α < x < β (α < β)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 - 9 \le 0$ অসমতার সমাধান কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$x \\le -3 \\text{ অথবা } x \\ge 3$"},{"key":"b","text":"$-3 \\le x \\le 3$"},{"key":"c","text":"$x \\le 3$"},{"key":"d","text":"$0 \\le x \\le 3$"}]$j$::jsonb, 'engine:HM2.1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 - 9 \le 0$ অসমতার সমাধান কোনটি?$j$ and x.source_note = 'engine:HM2.1.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$দ্বিঘাত রাশির মূল নির্ণয় করে সংখ্যারেখায় চিহ্ন বিচার।
সমাধান: $-3 \le x \le 3$।

অন্যগুলো কেন নয়:
- **ক:** < 0 হলে দুই মূলের মাঝে, > 0 হলে বাইরে।
- **গ:** মূলের চিহ্ন আবার দেখো।
- **ঘ:** সম্পূর্ণ ব্যবধি নাও।

> (x − α)(x − β) < 0 ⇔ α < x < β (α < β)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.1.1.p001', pg_temp.tid('hmath2', 1, 1), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HM2.1.1.p001","topic":1,"level":2,"stems":{"pick_true":["বাস্তব সংখ্যা সম্পর্কে কোনটি সঠিক?"],"pick_false":["বাস্তব সংখ্যা সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"√2 একটি অমূলদ সংখ্যা।","why":"p/q আকারে প্রকাশ করা যায় না।"},{"text":"দুটি বাস্তব সংখ্যার মাঝে অসংখ্য বাস্তব সংখ্যা আছে।","why":"ঘনত্ব ধর্ম।"},{"text":"[a, b] বদ্ধ ব্যবধিতে a ও b অন্তর্ভুক্ত।","why":"সংজ্ঞা।"},{"text":"প্রতিটি মূলদ সংখ্যা বাস্তব সংখ্যা।","why":"Q ⊂ R।"}],"false":[{"text":"π একটি মূলদ সংখ্যা।","why":"অমূলদ।"},{"text":"(a, b) খোলা ব্যবধিতে a অন্তর্ভুক্ত।","why":"অন্তর্ভুক্ত নয়।"},{"text":"0.333… একটি অমূলদ সংখ্যা।","why":"1/3, মূলদ।"},{"text":"দুটি অমূলদ সংখ্যার যোগফল সর্বদা অমূলদ।","why":"√2 + (−√2) = 0।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বাস্তব সংখ্যা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.333… একটি অমূলদ সংখ্যা।"},{"key":"b","text":"(a, b) খোলা ব্যবধিতে a অন্তর্ভুক্ত।"},{"key":"c","text":"দুটি অমূলদ সংখ্যার যোগফল সর্বদা অমূলদ।"},{"key":"d","text":"প্রতিটি মূলদ সংখ্যা বাস্তব সংখ্যা।"}]$j$::jsonb, 'engine:HM2.1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 1) and not exists (select 1 from questions x where x.body = $j$বাস্তব সংখ্যা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.1.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Q ⊂ R।

অন্যগুলো কেন নয়:
- **ক:** False: 1/3, মূলদ।
- **খ:** False: অন্তর্ভুক্ত নয়।
- **গ:** False: √2 + (−√2) = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বাস্তব সংখ্যা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"π একটি মূলদ সংখ্যা।"},{"key":"b","text":"0.333… একটি অমূলদ সংখ্যা।"},{"key":"c","text":"(a, b) খোলা ব্যবধিতে a অন্তর্ভুক্ত।"},{"key":"d","text":"প্রতিটি মূলদ সংখ্যা বাস্তব সংখ্যা।"}]$j$::jsonb, 'engine:HM2.1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 1) and not exists (select 1 from questions x where x.body = $j$বাস্তব সংখ্যা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.1.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Q ⊂ R।

অন্যগুলো কেন নয়:
- **ক:** False: অমূলদ।
- **খ:** False: 1/3, মূলদ।
- **গ:** False: অন্তর্ভুক্ত নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বাস্তব সংখ্যা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"[a, b] বদ্ধ ব্যবধিতে a ও b অন্তর্ভুক্ত।"},{"key":"b","text":"দুটি বাস্তব সংখ্যার মাঝে অসংখ্য বাস্তব সংখ্যা আছে।"},{"key":"c","text":"প্রতিটি মূলদ সংখ্যা বাস্তব সংখ্যা।"},{"key":"d","text":"(a, b) খোলা ব্যবধিতে a অন্তর্ভুক্ত।"}]$j$::jsonb, 'engine:HM2.1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 1) and not exists (select 1 from questions x where x.body = $j$বাস্তব সংখ্যা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.1.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: অন্তর্ভুক্ত নয়।

অন্যগুলো কেন নয়:
- **ক:** True: সংজ্ঞা।
- **খ:** True: ঘনত্ব ধর্ম।
- **গ:** True: Q ⊂ R।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বাস্তব সংখ্যা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"√2 একটি অমূলদ সংখ্যা।"},{"key":"b","text":"দুটি বাস্তব সংখ্যার মাঝে অসংখ্য বাস্তব সংখ্যা আছে।"},{"key":"c","text":"[a, b] বদ্ধ ব্যবধিতে a ও b অন্তর্ভুক্ত।"},{"key":"d","text":"0.333… একটি অমূলদ সংখ্যা।"}]$j$::jsonb, 'engine:HM2.1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 1) and not exists (select 1 from questions x where x.body = $j$বাস্তব সংখ্যা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.1.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: 1/3, মূলদ।

অন্যগুলো কেন নয়:
- **ক:** True: p/q আকারে প্রকাশ করা যায় না।
- **খ:** True: ঘনত্ব ধর্ম।
- **গ:** True: সংজ্ঞা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বাস্তব সংখ্যা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দুটি বাস্তব সংখ্যার মাঝে অসংখ্য বাস্তব সংখ্যা আছে।"},{"key":"b","text":"√2 একটি অমূলদ সংখ্যা।"},{"key":"c","text":"0.333… একটি অমূলদ সংখ্যা।"},{"key":"d","text":"[a, b] বদ্ধ ব্যবধিতে a ও b অন্তর্ভুক্ত।"}]$j$::jsonb, 'engine:HM2.1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 1) and not exists (select 1 from questions x where x.body = $j$বাস্তব সংখ্যা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.1.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: 1/3, মূলদ।

অন্যগুলো কেন নয়:
- **ক:** True: ঘনত্ব ধর্ম।
- **খ:** True: p/q আকারে প্রকাশ করা যায় না।
- **ঘ:** True: সংজ্ঞা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বাস্তব সংখ্যা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দুটি অমূলদ সংখ্যার যোগফল সর্বদা অমূলদ।"},{"key":"b","text":"π একটি মূলদ সংখ্যা।"},{"key":"c","text":"(a, b) খোলা ব্যবধিতে a অন্তর্ভুক্ত।"},{"key":"d","text":"[a, b] বদ্ধ ব্যবধিতে a ও b অন্তর্ভুক্ত।"}]$j$::jsonb, 'engine:HM2.1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 1) and not exists (select 1 from questions x where x.body = $j$বাস্তব সংখ্যা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.1.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: সংজ্ঞা।

অন্যগুলো কেন নয়:
- **ক:** False: √2 + (−√2) = 0।
- **খ:** False: অমূলদ।
- **গ:** False: অন্তর্ভুক্ত নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বাস্তব সংখ্যা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"π একটি মূলদ সংখ্যা।"},{"key":"b","text":"দুটি অমূলদ সংখ্যার যোগফল সর্বদা অমূলদ।"},{"key":"c","text":"0.333… একটি অমূলদ সংখ্যা।"},{"key":"d","text":"দুটি বাস্তব সংখ্যার মাঝে অসংখ্য বাস্তব সংখ্যা আছে।"}]$j$::jsonb, 'engine:HM2.1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 1) and not exists (select 1 from questions x where x.body = $j$বাস্তব সংখ্যা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.1.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: ঘনত্ব ধর্ম।

অন্যগুলো কেন নয়:
- **ক:** False: অমূলদ।
- **খ:** False: √2 + (−√2) = 0।
- **গ:** False: 1/3, মূলদ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বাস্তব সংখ্যা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দুটি বাস্তব সংখ্যার মাঝে অসংখ্য বাস্তব সংখ্যা আছে।"},{"key":"b","text":"π একটি মূলদ সংখ্যা।"},{"key":"c","text":"(a, b) খোলা ব্যবধিতে a অন্তর্ভুক্ত।"},{"key":"d","text":"দুটি অমূলদ সংখ্যার যোগফল সর্বদা অমূলদ।"}]$j$::jsonb, 'engine:HM2.1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 1) and not exists (select 1 from questions x where x.body = $j$বাস্তব সংখ্যা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.1.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: ঘনত্ব ধর্ম।

অন্যগুলো কেন নয়:
- **খ:** False: অমূলদ।
- **গ:** False: অন্তর্ভুক্ত নয়।
- **ঘ:** False: √2 + (−√2) = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বাস্তব সংখ্যা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"প্রতিটি মূলদ সংখ্যা বাস্তব সংখ্যা।"},{"key":"b","text":"√2 একটি অমূলদ সংখ্যা।"},{"key":"c","text":"[a, b] বদ্ধ ব্যবধিতে a ও b অন্তর্ভুক্ত।"},{"key":"d","text":"0.333… একটি অমূলদ সংখ্যা।"}]$j$::jsonb, 'engine:HM2.1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 1) and not exists (select 1 from questions x where x.body = $j$বাস্তব সংখ্যা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.1.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: 1/3, মূলদ।

অন্যগুলো কেন নয়:
- **ক:** True: Q ⊂ R।
- **খ:** True: p/q আকারে প্রকাশ করা যায় না।
- **গ:** True: সংজ্ঞা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বাস্তব সংখ্যা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"প্রতিটি মূলদ সংখ্যা বাস্তব সংখ্যা।"},{"key":"b","text":"0.333… একটি অমূলদ সংখ্যা।"},{"key":"c","text":"দুটি অমূলদ সংখ্যার যোগফল সর্বদা অমূলদ।"},{"key":"d","text":"π একটি মূলদ সংখ্যা।"}]$j$::jsonb, 'engine:HM2.1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 1) and not exists (select 1 from questions x where x.body = $j$বাস্তব সংখ্যা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.1.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Q ⊂ R।

অন্যগুলো কেন নয়:
- **খ:** False: 1/3, মূলদ।
- **গ:** False: √2 + (−√2) = 0।
- **ঘ:** False: অমূলদ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বাস্তব সংখ্যা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দুটি অমূলদ সংখ্যার যোগফল সর্বদা অমূলদ।"},{"key":"b","text":"π একটি মূলদ সংখ্যা।"},{"key":"c","text":"0.333… একটি অমূলদ সংখ্যা।"},{"key":"d","text":"প্রতিটি মূলদ সংখ্যা বাস্তব সংখ্যা।"}]$j$::jsonb, 'engine:HM2.1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 1) and not exists (select 1 from questions x where x.body = $j$বাস্তব সংখ্যা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.1.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Q ⊂ R।

অন্যগুলো কেন নয়:
- **ক:** False: √2 + (−√2) = 0।
- **খ:** False: অমূলদ।
- **গ:** False: 1/3, মূলদ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বাস্তব সংখ্যা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"[a, b] বদ্ধ ব্যবধিতে a ও b অন্তর্ভুক্ত।"},{"key":"b","text":"দুটি বাস্তব সংখ্যার মাঝে অসংখ্য বাস্তব সংখ্যা আছে।"},{"key":"c","text":"(a, b) খোলা ব্যবধিতে a অন্তর্ভুক্ত।"},{"key":"d","text":"প্রতিটি মূলদ সংখ্যা বাস্তব সংখ্যা।"}]$j$::jsonb, 'engine:HM2.1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 1) and not exists (select 1 from questions x where x.body = $j$বাস্তব সংখ্যা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.1.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: অন্তর্ভুক্ত নয়।

অন্যগুলো কেন নয়:
- **ক:** True: সংজ্ঞা।
- **খ:** True: ঘনত্ব ধর্ম।
- **ঘ:** True: Q ⊂ R।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বাস্তব সংখ্যা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"π একটি মূলদ সংখ্যা।"},{"key":"b","text":"(a, b) খোলা ব্যবধিতে a অন্তর্ভুক্ত।"},{"key":"c","text":"দুটি অমূলদ সংখ্যার যোগফল সর্বদা অমূলদ।"},{"key":"d","text":"√2 একটি অমূলদ সংখ্যা।"}]$j$::jsonb, 'engine:HM2.1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 1) and not exists (select 1 from questions x where x.body = $j$বাস্তব সংখ্যা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.1.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: p/q আকারে প্রকাশ করা যায় না।

অন্যগুলো কেন নয়:
- **ক:** False: অমূলদ।
- **খ:** False: অন্তর্ভুক্ত নয়।
- **গ:** False: √2 + (−√2) = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বাস্তব সংখ্যা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"√2 একটি অমূলদ সংখ্যা।"},{"key":"b","text":"0.333… একটি অমূলদ সংখ্যা।"},{"key":"c","text":"(a, b) খোলা ব্যবধিতে a অন্তর্ভুক্ত।"},{"key":"d","text":"দুটি অমূলদ সংখ্যার যোগফল সর্বদা অমূলদ।"}]$j$::jsonb, 'engine:HM2.1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 1) and not exists (select 1 from questions x where x.body = $j$বাস্তব সংখ্যা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.1.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: p/q আকারে প্রকাশ করা যায় না।

অন্যগুলো কেন নয়:
- **খ:** False: 1/3, মূলদ।
- **গ:** False: অন্তর্ভুক্ত নয়।
- **ঘ:** False: √2 + (−√2) = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বাস্তব সংখ্যা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"√2 একটি অমূলদ সংখ্যা।"},{"key":"b","text":"[a, b] বদ্ধ ব্যবধিতে a ও b অন্তর্ভুক্ত।"},{"key":"c","text":"π একটি মূলদ সংখ্যা।"},{"key":"d","text":"দুটি বাস্তব সংখ্যার মাঝে অসংখ্য বাস্তব সংখ্যা আছে।"}]$j$::jsonb, 'engine:HM2.1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 1) and not exists (select 1 from questions x where x.body = $j$বাস্তব সংখ্যা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.1.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: অমূলদ।

অন্যগুলো কেন নয়:
- **ক:** True: p/q আকারে প্রকাশ করা যায় না।
- **খ:** True: সংজ্ঞা।
- **ঘ:** True: ঘনত্ব ধর্ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বাস্তব সংখ্যা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.333… একটি অমূলদ সংখ্যা।"},{"key":"b","text":"π একটি মূলদ সংখ্যা।"},{"key":"c","text":"√2 একটি অমূলদ সংখ্যা।"},{"key":"d","text":"দুটি অমূলদ সংখ্যার যোগফল সর্বদা অমূলদ।"}]$j$::jsonb, 'engine:HM2.1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 1) and not exists (select 1 from questions x where x.body = $j$বাস্তব সংখ্যা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.1.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: p/q আকারে প্রকাশ করা যায় না।

অন্যগুলো কেন নয়:
- **ক:** False: 1/3, মূলদ।
- **খ:** False: অমূলদ।
- **ঘ:** False: √2 + (−√2) = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বাস্তব সংখ্যা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"[a, b] বদ্ধ ব্যবধিতে a ও b অন্তর্ভুক্ত।"},{"key":"b","text":"দুটি অমূলদ সংখ্যার যোগফল সর্বদা অমূলদ।"},{"key":"c","text":"0.333… একটি অমূলদ সংখ্যা।"},{"key":"d","text":"π একটি মূলদ সংখ্যা।"}]$j$::jsonb, 'engine:HM2.1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 1) and not exists (select 1 from questions x where x.body = $j$বাস্তব সংখ্যা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.1.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: সংজ্ঞা।

অন্যগুলো কেন নয়:
- **খ:** False: √2 + (−√2) = 0।
- **গ:** False: 1/3, মূলদ।
- **ঘ:** False: অমূলদ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বাস্তব সংখ্যা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"প্রতিটি মূলদ সংখ্যা বাস্তব সংখ্যা।"},{"key":"b","text":"π একটি মূলদ সংখ্যা।"},{"key":"c","text":"দুটি বাস্তব সংখ্যার মাঝে অসংখ্য বাস্তব সংখ্যা আছে।"},{"key":"d","text":"√2 একটি অমূলদ সংখ্যা।"}]$j$::jsonb, 'engine:HM2.1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 1) and not exists (select 1 from questions x where x.body = $j$বাস্তব সংখ্যা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.1.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: অমূলদ।

অন্যগুলো কেন নয়:
- **ক:** True: Q ⊂ R।
- **গ:** True: ঘনত্ব ধর্ম।
- **ঘ:** True: p/q আকারে প্রকাশ করা যায় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বাস্তব সংখ্যা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"√2 একটি অমূলদ সংখ্যা।"},{"key":"b","text":"দুটি বাস্তব সংখ্যার মাঝে অসংখ্য বাস্তব সংখ্যা আছে।"},{"key":"c","text":"প্রতিটি মূলদ সংখ্যা বাস্তব সংখ্যা।"},{"key":"d","text":"π একটি মূলদ সংখ্যা।"}]$j$::jsonb, 'engine:HM2.1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 1) and not exists (select 1 from questions x where x.body = $j$বাস্তব সংখ্যা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.1.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: অমূলদ।

অন্যগুলো কেন নয়:
- **ক:** True: p/q আকারে প্রকাশ করা যায় না।
- **খ:** True: ঘনত্ব ধর্ম।
- **গ:** True: Q ⊂ R।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বাস্তব সংখ্যা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"√2 একটি অমূলদ সংখ্যা।"},{"key":"b","text":"দুটি বাস্তব সংখ্যার মাঝে অসংখ্য বাস্তব সংখ্যা আছে।"},{"key":"c","text":"π একটি মূলদ সংখ্যা।"},{"key":"d","text":"প্রতিটি মূলদ সংখ্যা বাস্তব সংখ্যা।"}]$j$::jsonb, 'engine:HM2.1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 1) and not exists (select 1 from questions x where x.body = $j$বাস্তব সংখ্যা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.1.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: অমূলদ।

অন্যগুলো কেন নয়:
- **ক:** True: p/q আকারে প্রকাশ করা যায় না।
- **খ:** True: ঘনত্ব ধর্ম।
- **ঘ:** True: Q ⊂ R।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.1.3.t003', pg_temp.tid('hmath2', 1, 3), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HM2.1.3.t003","topic":3,"level":1,"vars":{"a":{"set":[-7,-5,-3,2,4,6]},"b":{"set":[-4,-2,3,5]}},"variants":[{"stems":["|{a}| − |{b}| এর মান কত?"],"answer":"abs(a) - abs(b)","format":"int","positive":false,"distractors":[{"expr":"abs(a-b)","why":"আগে প্রতিটির পরম মান।"},{"expr":"a - b","why":"পরম মান নাও।"},{"expr":"abs(a)+abs(b)","why":"বিয়োগ।"}],"solution":["|{a}| = {=abs(a)}, |{b}| = {=abs(b)}।","পার্থক্য = {=abs(a)-abs(b)}।"]}],"concept":["|a − b| ≥ ||a| − |b||।"],"constraints":["abs(a) != abs(b)"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$|−7| − |3| এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"4"},{"key":"b","text":"10"},{"key":"c","text":"8"},{"key":"d","text":"−10"}]$j$::jsonb, 'engine:HM2.1.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$|−7| − |3| এর মান কত?$j$ and x.source_note = 'engine:HM2.1.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$|−7| = 7, |3| = 3।
পার্থক্য = 4।

অন্যগুলো কেন নয়:
- **খ:** আগে প্রতিটির পরম মান।
- **গ:** A common slip value — recheck each step.
- **ঘ:** পরম মান নাও।

> |a − b| ≥ ||a| − |b||।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$|6| − |5| এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"2"},{"key":"b","text":"0"},{"key":"c","text":"1"},{"key":"d","text":"11"}]$j$::jsonb, 'engine:HM2.1.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$|6| − |5| এর মান কত?$j$ and x.source_note = 'engine:HM2.1.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$|6| = 6, |5| = 5।
পার্থক্য = 1।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **ঘ:** বিয়োগ।

> |a − b| ≥ ||a| − |b||।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$|6| − |5| এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"11"},{"key":"b","text":"0"},{"key":"c","text":"2"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM2.1.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$|6| − |5| এর মান কত?$j$ and x.source_note = 'engine:HM2.1.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$|6| = 6, |5| = 5।
পার্থক্য = 1।

অন্যগুলো কেন নয়:
- **ক:** বিয়োগ।
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> |a − b| ≥ ||a| − |b||।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$|−7| − |3| এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"−10"},{"key":"b","text":"8"},{"key":"c","text":"4"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:HM2.1.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$|−7| − |3| এর মান কত?$j$ and x.source_note = 'engine:HM2.1.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$|−7| = 7, |3| = 3।
পার্থক্য = 4।

অন্যগুলো কেন নয়:
- **ক:** পরম মান নাও।
- **খ:** A common slip value — recheck each step.
- **ঘ:** আগে প্রতিটির পরম মান।

> |a − b| ≥ ||a| − |b||।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$|−5| − |−4| এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"2"},{"key":"b","text":"−1"},{"key":"c","text":"9"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM2.1.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$|−5| − |−4| এর মান কত?$j$ and x.source_note = 'engine:HM2.1.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$|−5| = 5, |−4| = 4।
পার্থক্য = 1।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** পরম মান নাও।
- **গ:** বিয়োগ।

> |a − b| ≥ ||a| − |b||।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$|−5| − |−4| এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"9"},{"key":"b","text":"2"},{"key":"c","text":"−1"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM2.1.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$|−5| − |−4| এর মান কত?$j$ and x.source_note = 'engine:HM2.1.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$|−5| = 5, |−4| = 4।
পার্থক্য = 1।

অন্যগুলো কেন নয়:
- **ক:** বিয়োগ।
- **খ:** A common slip value — recheck each step.
- **গ:** পরম মান নাও।

> |a − b| ≥ ||a| − |b||।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$|−3| − |−2| এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"1"},{"key":"b","text":"5"},{"key":"c","text":"2"},{"key":"d","text":"−1"}]$j$::jsonb, 'engine:HM2.1.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$|−3| − |−2| এর মান কত?$j$ and x.source_note = 'engine:HM2.1.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$|−3| = 3, |−2| = 2।
পার্থক্য = 1।

অন্যগুলো কেন নয়:
- **খ:** বিয়োগ।
- **গ:** A common slip value — recheck each step.
- **ঘ:** পরম মান নাও।

> |a − b| ≥ ||a| − |b||।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$|−3| − |−4| এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"7"},{"key":"b","text":"1"},{"key":"c","text":"−1"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:HM2.1.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$|−3| − |−4| এর মান কত?$j$ and x.source_note = 'engine:HM2.1.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$|−3| = 3, |−4| = 4।
পার্থক্য = −1।

অন্যগুলো কেন নয়:
- **ক:** বিয়োগ।
- **খ:** আগে প্রতিটির পরম মান।
- **ঘ:** A common slip value — recheck each step.

> |a − b| ≥ ||a| − |b||।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$|4| − |3| এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"2"},{"key":"b","text":"7"},{"key":"c","text":"0"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM2.1.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$|4| − |3| এর মান কত?$j$ and x.source_note = 'engine:HM2.1.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$|4| = 4, |3| = 3।
পার্থক্য = 1।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** বিয়োগ।
- **গ:** A common slip value — recheck each step.

> |a − b| ≥ ||a| − |b||।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$|4| − |5| এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"9"},{"key":"b","text":"−2"},{"key":"c","text":"−1"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM2.1.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$|4| − |5| এর মান কত?$j$ and x.source_note = 'engine:HM2.1.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$|4| = 4, |5| = 5।
পার্থক্য = −1।

অন্যগুলো কেন নয়:
- **ক:** বিয়োগ।
- **খ:** A common slip value — recheck each step.
- **ঘ:** আগে প্রতিটির পরম মান।

> |a − b| ≥ ||a| − |b||।$j$ from q;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath2', 1, 2); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$দুটি অসমতা: (i) $\frac{2x - 3}{4} + 6 \ge 2 + \frac{4x}{3}$ এবং (ii) $x^2 - 7x + 10 \le 0$।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$দুটি অসমতা: (i) $\frac{2x - 3}{4} + 6 \ge 2 + \frac{4x}{3}$ এবং (ii) $x^2 - 7x + 10 \le 0$।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath2', 1, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$অসমতার কোন ধর্মে ঋণাত্মক সংখ্যা দিয়ে গুণ করলে চিহ্ন উল্টে যায় — উদাহরণ দাও।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$a < b হলে −a > −b; যেমন 2 < 3 কিন্তু −2 > −3।$s$::text), null);
  tid := pg_temp.tid('hmath2', 1, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$(i) নং অসমতার সমাধান নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$12 দিয়ে গুণ: 6x − 9 + 72 ≥ 24 + 16x → 39 ≥ 10x → x ≤ 3.9।$s$::text), null);
  tid := pg_temp.tid('hmath2', 1, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$(ii) নং অসমতার সমাধান নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$(x − 2)(x − 5) ≤ 0 → 2 ≤ x ≤ 5।$s$::text), null);
  tid := pg_temp.tid('hmath2', 1, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$উভয় অসমতা একসাথে সিদ্ধ করে এমন x এর সেট নির্ণয় করো এবং সংখ্যারেখায় দেখাও।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$সাধারণ অংশ: 2 ≤ x ≤ 3.9, অর্থাৎ [2, 3.9]। পূর্ণসংখ্যা সমাধান 2, 3। সংখ্যারেখায় 2 ও 3.9 এ ভরাট বিন্দু, মাঝের অংশ চিহ্নিত।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath2', 1, 3); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি কারখানায় যন্ত্রাংশের আদর্শ দৈর্ঘ্য 50 mm। মানসম্পন্ন হতে হলে প্রকৃত দৈর্ঘ্য x এর জন্য |x − 50| ≤ 0.2 হতে হবে। অপর একটি শর্ত |2x − 3| > 5।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি কারখানায় যন্ত্রাংশের আদর্শ দৈর্ঘ্য 50 mm। মানসম্পন্ন হতে হলে প্রকৃত দৈর্ঘ্য x এর জন্য |x − 50| ≤ 0.2 হতে হবে। অপর একটি শর্ত |2x − 3| > 5।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath2', 1, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$পরম মান |a| এর জ্যামিতিক অর্থ কী?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$সংখ্যারেখায় মূলবিন্দু থেকে a এর দূরত্ব।$s$::text), null);
  tid := pg_temp.tid('hmath2', 1, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$|x − 50| ≤ 0.2 এর সমাধান ব্যবধি আকারে লেখো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$49.8 ≤ x ≤ 50.2, অর্থাৎ [49.8, 50.2]।$s$::text), null);
  tid := pg_temp.tid('hmath2', 1, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$|2x − 3| > 5 অসমতার সমাধান নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$2x − 3 > 5 → x > 4 অথবা 2x − 3 < −5 → x < −1। সমাধান: (−∞, −1) ∪ (4, ∞)।$s$::text), null);
  tid := pg_temp.tid('hmath2', 1, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$একটি যন্ত্রাংশের দৈর্ঘ্য 50.15 mm হলে তা মানসম্পন্ন কি না যাচাই করো এবং সর্বোচ্চ শতকরা ত্রুটি নির্ণয় করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$|50.15 − 50| = 0.15 ≤ 0.2 — মানসম্পন্ন। সর্বোচ্চ ত্রুটি 0.2/50 × 100 = 0.4%।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath2', 1, 1); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$a = √2 এবং b = √8 দুটি বাস্তব সংখ্যা। এছাড়া A = [−2, 5) এবং B = (1, 7] দুটি ব্যবধি।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$a = √2 এবং b = √8 দুটি বাস্তব সংখ্যা। এছাড়া A = [−2, 5) এবং B = (1, 7] দুটি ব্যবধি।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath2', 1, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$মূলদ ও অমূলদ সংখ্যার পার্থক্য লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$মূলদ সংখ্যা p/q (q ≠ 0, p, q পূর্ণসংখ্যা) আকারে লেখা যায়; অমূলদ লেখা যায় না, দশমিক বিস্তার অসীম ও অপৌনঃপুনিক।$s$::text), null);
  tid := pg_temp.tid('hmath2', 1, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$a + b ও ab মূলদ না অমূলদ — নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$a + b = √2 + 2√2 = 3√2 (অমূলদ); ab = √16 = 4 (মূলদ)।$s$::text), null);
  tid := pg_temp.tid('hmath2', 1, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$A ∩ B ও A ∪ B নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$A ∩ B = (1, 5); A ∪ B = [−2, 7]।$s$::text), null);
  tid := pg_temp.tid('hmath2', 1, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$A − B নির্ণয় করো এবং দেখাও যে এতে কোনো মূলদ সংখ্যার পাশে অসংখ্য অমূলদ সংখ্যা আছে।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$A − B = [−2, 1]। যেকোনো দুটি বাস্তব সংখ্যার মাঝে অসংখ্য অমূলদ সংখ্যা থাকে, যেমন 0 ও 1 এর মাঝে √2/n (n = 2, 3, 4, …)।$s$::text), null);
end $do$;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.2.3.t001', pg_temp.tid('hmath2', 2, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.2.3.t001","topic":3,"level":2,"vars":{"z":{"set":[1]}},"contexts":[{"c":"x + y \\le 4","z":"Z = 3x + 2y","v":"12","w1":"8","w2":"10","w3":"6","pts":"(0, 0), (4, 0), (0, 4)"},{"c":"x + y \\le 6, x \\le 4","z":"Z = 2x + 3y","v":"18","w1":"14","w2":"8","w3":"12","pts":"(0, 0), (4, 0), (4, 2), (0, 6)"},{"c":"2x + y \\le 8, x + 2y \\le 7","z":"Z = x + y","v":"5","w1":"4","w2":"3.5","w3":"8","pts":"(0, 0), (4, 0), (3, 2), (0, 3.5)"},{"c":"x + y \\le 5, y \\le 3","z":"Z = 5x + 4y","v":"25","w1":"22","w2":"12","w3":"20","pts":"(0, 0), (5, 0), (2, 3), (0, 3)"}],"variants":[{"stems":["x, y ≥ 0 এবং ${c}$ শর্তে ${z}$ এর সর্বোচ্চ মান কত?"],"answer_text":"{v}","distractors":[{"text":"{w1}","why":"সব কৌণিক বিন্দুতে Z হিসাব করো।"},{"text":"{w2}","why":"সর্বোচ্চ মান একটি কৌণিক বিন্দুতে।"},{"text":"{w3}","why":"সম্ভাব্য অঞ্চলের শীর্ষবিন্দু আবার দেখো।"}],"solution":["সম্ভাব্য অঞ্চলের কৌণিক বিন্দু: {pts}।","Z এর সর্বোচ্চ মান = {v}।"]}],"concept":["যোগাশ্রয়ী প্রোগ্রামের সর্বোচ্চ/সর্বনিম্ন মান সম্ভাব্য অঞ্চলের কোনো কৌণিক বিন্দুতে পাওয়া যায়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x, y ≥ 0 এবং $2x + y \le 8, x + 2y \le 7$ শর্তে $Z = x + y$ এর সর্বোচ্চ মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"3.5"},{"key":"c","text":"4"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM2.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 3) and not exists (select 1 from questions x where x.body = $j$x, y ≥ 0 এবং $2x + y \le 8, x + 2y \le 7$ শর্তে $Z = x + y$ এর সর্বোচ্চ মান কত?$j$ and x.source_note = 'engine:HM2.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সম্ভাব্য অঞ্চলের কৌণিক বিন্দু: (0, 0), (4, 0), (3, 2), (0, 3.5)।
Z এর সর্বোচ্চ মান = 5।

অন্যগুলো কেন নয়:
- **ক:** সম্ভাব্য অঞ্চলের শীর্ষবিন্দু আবার দেখো।
- **খ:** সর্বোচ্চ মান একটি কৌণিক বিন্দুতে।
- **গ:** সব কৌণিক বিন্দুতে Z হিসাব করো।

> যোগাশ্রয়ী প্রোগ্রামের সর্বোচ্চ/সর্বনিম্ন মান সম্ভাব্য অঞ্চলের কোনো কৌণিক বিন্দুতে পাওয়া যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x, y ≥ 0 এবং $x + y \le 6, x \le 4$ শর্তে $Z = 2x + 3y$ এর সর্বোচ্চ মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"14"},{"key":"b","text":"8"},{"key":"c","text":"18"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:HM2.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 3) and not exists (select 1 from questions x where x.body = $j$x, y ≥ 0 এবং $x + y \le 6, x \le 4$ শর্তে $Z = 2x + 3y$ এর সর্বোচ্চ মান কত?$j$ and x.source_note = 'engine:HM2.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সম্ভাব্য অঞ্চলের কৌণিক বিন্দু: (0, 0), (4, 0), (4, 2), (0, 6)।
Z এর সর্বোচ্চ মান = 18।

অন্যগুলো কেন নয়:
- **ক:** সব কৌণিক বিন্দুতে Z হিসাব করো।
- **খ:** সর্বোচ্চ মান একটি কৌণিক বিন্দুতে।
- **ঘ:** সম্ভাব্য অঞ্চলের শীর্ষবিন্দু আবার দেখো।

> যোগাশ্রয়ী প্রোগ্রামের সর্বোচ্চ/সর্বনিম্ন মান সম্ভাব্য অঞ্চলের কোনো কৌণিক বিন্দুতে পাওয়া যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x, y ≥ 0 এবং $x + y \le 6, x \le 4$ শর্তে $Z = 2x + 3y$ এর সর্বোচ্চ মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"14"},{"key":"b","text":"12"},{"key":"c","text":"18"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HM2.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 3) and not exists (select 1 from questions x where x.body = $j$x, y ≥ 0 এবং $x + y \le 6, x \le 4$ শর্তে $Z = 2x + 3y$ এর সর্বোচ্চ মান কত?$j$ and x.source_note = 'engine:HM2.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সম্ভাব্য অঞ্চলের কৌণিক বিন্দু: (0, 0), (4, 0), (4, 2), (0, 6)।
Z এর সর্বোচ্চ মান = 18।

অন্যগুলো কেন নয়:
- **ক:** সব কৌণিক বিন্দুতে Z হিসাব করো।
- **খ:** সম্ভাব্য অঞ্চলের শীর্ষবিন্দু আবার দেখো।
- **ঘ:** সর্বোচ্চ মান একটি কৌণিক বিন্দুতে।

> যোগাশ্রয়ী প্রোগ্রামের সর্বোচ্চ/সর্বনিম্ন মান সম্ভাব্য অঞ্চলের কোনো কৌণিক বিন্দুতে পাওয়া যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x, y ≥ 0 এবং $x + y \le 4$ শর্তে $Z = 3x + 2y$ এর সর্বোচ্চ মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"6"},{"key":"c","text":"12"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:HM2.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 3) and not exists (select 1 from questions x where x.body = $j$x, y ≥ 0 এবং $x + y \le 4$ শর্তে $Z = 3x + 2y$ এর সর্বোচ্চ মান কত?$j$ and x.source_note = 'engine:HM2.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সম্ভাব্য অঞ্চলের কৌণিক বিন্দু: (0, 0), (4, 0), (0, 4)।
Z এর সর্বোচ্চ মান = 12।

অন্যগুলো কেন নয়:
- **ক:** সব কৌণিক বিন্দুতে Z হিসাব করো।
- **খ:** সম্ভাব্য অঞ্চলের শীর্ষবিন্দু আবার দেখো।
- **ঘ:** সর্বোচ্চ মান একটি কৌণিক বিন্দুতে।

> যোগাশ্রয়ী প্রোগ্রামের সর্বোচ্চ/সর্বনিম্ন মান সম্ভাব্য অঞ্চলের কোনো কৌণিক বিন্দুতে পাওয়া যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x, y ≥ 0 এবং $x + y \le 5, y \le 3$ শর্তে $Z = 5x + 4y$ এর সর্বোচ্চ মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12"},{"key":"b","text":"22"},{"key":"c","text":"20"},{"key":"d","text":"25"}]$j$::jsonb, 'engine:HM2.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 3) and not exists (select 1 from questions x where x.body = $j$x, y ≥ 0 এবং $x + y \le 5, y \le 3$ শর্তে $Z = 5x + 4y$ এর সর্বোচ্চ মান কত?$j$ and x.source_note = 'engine:HM2.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সম্ভাব্য অঞ্চলের কৌণিক বিন্দু: (0, 0), (5, 0), (2, 3), (0, 3)।
Z এর সর্বোচ্চ মান = 25।

অন্যগুলো কেন নয়:
- **ক:** সর্বোচ্চ মান একটি কৌণিক বিন্দুতে।
- **খ:** সব কৌণিক বিন্দুতে Z হিসাব করো।
- **গ:** সম্ভাব্য অঞ্চলের শীর্ষবিন্দু আবার দেখো।

> যোগাশ্রয়ী প্রোগ্রামের সর্বোচ্চ/সর্বনিম্ন মান সম্ভাব্য অঞ্চলের কোনো কৌণিক বিন্দুতে পাওয়া যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x, y ≥ 0 এবং $x + y \le 6, x \le 4$ শর্তে $Z = 2x + 3y$ এর সর্বোচ্চ মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"12"},{"key":"c","text":"14"},{"key":"d","text":"18"}]$j$::jsonb, 'engine:HM2.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 3) and not exists (select 1 from questions x where x.body = $j$x, y ≥ 0 এবং $x + y \le 6, x \le 4$ শর্তে $Z = 2x + 3y$ এর সর্বোচ্চ মান কত?$j$ and x.source_note = 'engine:HM2.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সম্ভাব্য অঞ্চলের কৌণিক বিন্দু: (0, 0), (4, 0), (4, 2), (0, 6)।
Z এর সর্বোচ্চ মান = 18।

অন্যগুলো কেন নয়:
- **ক:** সর্বোচ্চ মান একটি কৌণিক বিন্দুতে।
- **খ:** সম্ভাব্য অঞ্চলের শীর্ষবিন্দু আবার দেখো।
- **গ:** সব কৌণিক বিন্দুতে Z হিসাব করো।

> যোগাশ্রয়ী প্রোগ্রামের সর্বোচ্চ/সর্বনিম্ন মান সম্ভাব্য অঞ্চলের কোনো কৌণিক বিন্দুতে পাওয়া যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x, y ≥ 0 এবং $x + y \le 6, x \le 4$ শর্তে $Z = 2x + 3y$ এর সর্বোচ্চ মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"14"},{"key":"c","text":"18"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:HM2.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 3) and not exists (select 1 from questions x where x.body = $j$x, y ≥ 0 এবং $x + y \le 6, x \le 4$ শর্তে $Z = 2x + 3y$ এর সর্বোচ্চ মান কত?$j$ and x.source_note = 'engine:HM2.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সম্ভাব্য অঞ্চলের কৌণিক বিন্দু: (0, 0), (4, 0), (4, 2), (0, 6)।
Z এর সর্বোচ্চ মান = 18।

অন্যগুলো কেন নয়:
- **ক:** সর্বোচ্চ মান একটি কৌণিক বিন্দুতে।
- **খ:** সব কৌণিক বিন্দুতে Z হিসাব করো।
- **ঘ:** সম্ভাব্য অঞ্চলের শীর্ষবিন্দু আবার দেখো।

> যোগাশ্রয়ী প্রোগ্রামের সর্বোচ্চ/সর্বনিম্ন মান সম্ভাব্য অঞ্চলের কোনো কৌণিক বিন্দুতে পাওয়া যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x, y ≥ 0 এবং $2x + y \le 8, x + 2y \le 7$ শর্তে $Z = x + y$ এর সর্বোচ্চ মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"8"},{"key":"c","text":"4"},{"key":"d","text":"3.5"}]$j$::jsonb, 'engine:HM2.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 3) and not exists (select 1 from questions x where x.body = $j$x, y ≥ 0 এবং $2x + y \le 8, x + 2y \le 7$ শর্তে $Z = x + y$ এর সর্বোচ্চ মান কত?$j$ and x.source_note = 'engine:HM2.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সম্ভাব্য অঞ্চলের কৌণিক বিন্দু: (0, 0), (4, 0), (3, 2), (0, 3.5)।
Z এর সর্বোচ্চ মান = 5।

অন্যগুলো কেন নয়:
- **খ:** সম্ভাব্য অঞ্চলের শীর্ষবিন্দু আবার দেখো।
- **গ:** সব কৌণিক বিন্দুতে Z হিসাব করো।
- **ঘ:** সর্বোচ্চ মান একটি কৌণিক বিন্দুতে।

> যোগাশ্রয়ী প্রোগ্রামের সর্বোচ্চ/সর্বনিম্ন মান সম্ভাব্য অঞ্চলের কোনো কৌণিক বিন্দুতে পাওয়া যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x, y ≥ 0 এবং $2x + y \le 8, x + 2y \le 7$ শর্তে $Z = x + y$ এর সর্বোচ্চ মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"8"},{"key":"c","text":"5"},{"key":"d","text":"3.5"}]$j$::jsonb, 'engine:HM2.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 3) and not exists (select 1 from questions x where x.body = $j$x, y ≥ 0 এবং $2x + y \le 8, x + 2y \le 7$ শর্তে $Z = x + y$ এর সর্বোচ্চ মান কত?$j$ and x.source_note = 'engine:HM2.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সম্ভাব্য অঞ্চলের কৌণিক বিন্দু: (0, 0), (4, 0), (3, 2), (0, 3.5)।
Z এর সর্বোচ্চ মান = 5।

অন্যগুলো কেন নয়:
- **ক:** সব কৌণিক বিন্দুতে Z হিসাব করো।
- **খ:** সম্ভাব্য অঞ্চলের শীর্ষবিন্দু আবার দেখো।
- **ঘ:** সর্বোচ্চ মান একটি কৌণিক বিন্দুতে।

> যোগাশ্রয়ী প্রোগ্রামের সর্বোচ্চ/সর্বনিম্ন মান সম্ভাব্য অঞ্চলের কোনো কৌণিক বিন্দুতে পাওয়া যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x, y ≥ 0 এবং $x + y \le 6, x \le 4$ শর্তে $Z = 2x + 3y$ এর সর্বোচ্চ মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"18"},{"key":"b","text":"14"},{"key":"c","text":"8"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:HM2.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 3) and not exists (select 1 from questions x where x.body = $j$x, y ≥ 0 এবং $x + y \le 6, x \le 4$ শর্তে $Z = 2x + 3y$ এর সর্বোচ্চ মান কত?$j$ and x.source_note = 'engine:HM2.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সম্ভাব্য অঞ্চলের কৌণিক বিন্দু: (0, 0), (4, 0), (4, 2), (0, 6)।
Z এর সর্বোচ্চ মান = 18।

অন্যগুলো কেন নয়:
- **খ:** সব কৌণিক বিন্দুতে Z হিসাব করো।
- **গ:** সর্বোচ্চ মান একটি কৌণিক বিন্দুতে।
- **ঘ:** সম্ভাব্য অঞ্চলের শীর্ষবিন্দু আবার দেখো।

> যোগাশ্রয়ী প্রোগ্রামের সর্বোচ্চ/সর্বনিম্ন মান সম্ভাব্য অঞ্চলের কোনো কৌণিক বিন্দুতে পাওয়া যায়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.2.1.p001', pg_temp.tid('hmath2', 2, 1), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HM2.2.1.p001","topic":1,"level":2,"stems":{"pick_true":["যোগাশ্রয়ী প্রোগ্রাম সম্পর্কে কোনটি সঠিক?"],"pick_false":["যোগাশ্রয়ী প্রোগ্রাম সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"উদ্দেশ্য ফাংশন চলকগুলোর একঘাত রাশি।","why":"যোগাশ্রয়ী।"},{"text":"সম্ভাব্য অঞ্চল সব শর্ত একসাথে পূরণ করে।","why":"সংজ্ঞা।"},{"text":"সাধারণত x ≥ 0, y ≥ 0 অঋণাত্মকতার শর্ত থাকে।","why":"বাস্তব পরিমাণ।"},{"text":"x + y ≤ 4 এর লেখচিত্র মূলবিন্দুর দিকের অর্ধতল।","why":"(0,0) সিদ্ধ।"}],"false":[{"text":"সর্বোচ্চ মান সম্ভাব্য অঞ্চলের ভেতরের বিন্দুতে পাওয়া যায়।","why":"কৌণিক বিন্দুতে।"},{"text":"উদ্দেশ্য ফাংশনে x² থাকতে পারে।","why":"একঘাত হতে হবে।"},{"text":"সম্ভাব্য অঞ্চল সর্বদা অসীম।","why":"সাধারণত বদ্ধ।"},{"text":"x + y ≥ 4 এর অঞ্চলে মূলবিন্দু আছে।","why":"0 ≥ 4 মিথ্যা।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$যোগাশ্রয়ী প্রোগ্রাম সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সর্বোচ্চ মান সম্ভাব্য অঞ্চলের ভেতরের বিন্দুতে পাওয়া যায়।"},{"key":"b","text":"সম্ভাব্য অঞ্চল সর্বদা অসীম।"},{"key":"c","text":"x + y ≥ 4 এর অঞ্চলে মূলবিন্দু আছে।"},{"key":"d","text":"সাধারণত x ≥ 0, y ≥ 0 অঋণাত্মকতার শর্ত থাকে।"}]$j$::jsonb, 'engine:HM2.2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$যোগাশ্রয়ী প্রোগ্রাম সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.2.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: বাস্তব পরিমাণ।

অন্যগুলো কেন নয়:
- **ক:** False: কৌণিক বিন্দুতে।
- **খ:** False: সাধারণত বদ্ধ।
- **গ:** False: 0 ≥ 4 মিথ্যা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$যোগাশ্রয়ী প্রোগ্রাম সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সম্ভাব্য অঞ্চল সব শর্ত একসাথে পূরণ করে।"},{"key":"b","text":"সাধারণত x ≥ 0, y ≥ 0 অঋণাত্মকতার শর্ত থাকে।"},{"key":"c","text":"সম্ভাব্য অঞ্চল সর্বদা অসীম।"},{"key":"d","text":"x + y ≤ 4 এর লেখচিত্র মূলবিন্দুর দিকের অর্ধতল।"}]$j$::jsonb, 'engine:HM2.2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$যোগাশ্রয়ী প্রোগ্রাম সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.2.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: সাধারণত বদ্ধ।

অন্যগুলো কেন নয়:
- **ক:** True: সংজ্ঞা।
- **খ:** True: বাস্তব পরিমাণ।
- **ঘ:** True: (0,0) সিদ্ধ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$যোগাশ্রয়ী প্রোগ্রাম সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সম্ভাব্য অঞ্চল সর্বদা অসীম।"},{"key":"b","text":"উদ্দেশ্য ফাংশনে x² থাকতে পারে।"},{"key":"c","text":"উদ্দেশ্য ফাংশন চলকগুলোর একঘাত রাশি।"},{"key":"d","text":"সর্বোচ্চ মান সম্ভাব্য অঞ্চলের ভেতরের বিন্দুতে পাওয়া যায়।"}]$j$::jsonb, 'engine:HM2.2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$যোগাশ্রয়ী প্রোগ্রাম সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.2.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: যোগাশ্রয়ী।

অন্যগুলো কেন নয়:
- **ক:** False: সাধারণত বদ্ধ।
- **খ:** False: একঘাত হতে হবে।
- **ঘ:** False: কৌণিক বিন্দুতে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$যোগাশ্রয়ী প্রোগ্রাম সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"x + y ≥ 4 এর অঞ্চলে মূলবিন্দু আছে।"},{"key":"b","text":"উদ্দেশ্য ফাংশনে x² থাকতে পারে।"},{"key":"c","text":"সাধারণত x ≥ 0, y ≥ 0 অঋণাত্মকতার শর্ত থাকে।"},{"key":"d","text":"সম্ভাব্য অঞ্চল সর্বদা অসীম।"}]$j$::jsonb, 'engine:HM2.2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$যোগাশ্রয়ী প্রোগ্রাম সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.2.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: বাস্তব পরিমাণ।

অন্যগুলো কেন নয়:
- **ক:** False: 0 ≥ 4 মিথ্যা।
- **খ:** False: একঘাত হতে হবে।
- **ঘ:** False: সাধারণত বদ্ধ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$যোগাশ্রয়ী প্রোগ্রাম সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"x + y ≥ 4 এর অঞ্চলে মূলবিন্দু আছে।"},{"key":"b","text":"সর্বোচ্চ মান সম্ভাব্য অঞ্চলের ভেতরের বিন্দুতে পাওয়া যায়।"},{"key":"c","text":"উদ্দেশ্য ফাংশনে x² থাকতে পারে।"},{"key":"d","text":"x + y ≤ 4 এর লেখচিত্র মূলবিন্দুর দিকের অর্ধতল।"}]$j$::jsonb, 'engine:HM2.2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$যোগাশ্রয়ী প্রোগ্রাম সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.2.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: (0,0) সিদ্ধ।

অন্যগুলো কেন নয়:
- **ক:** False: 0 ≥ 4 মিথ্যা।
- **খ:** False: কৌণিক বিন্দুতে।
- **গ:** False: একঘাত হতে হবে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$যোগাশ্রয়ী প্রোগ্রাম সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সর্বোচ্চ মান সম্ভাব্য অঞ্চলের ভেতরের বিন্দুতে পাওয়া যায়।"},{"key":"b","text":"সম্ভাব্য অঞ্চল সর্বদা অসীম।"},{"key":"c","text":"সম্ভাব্য অঞ্চল সব শর্ত একসাথে পূরণ করে।"},{"key":"d","text":"উদ্দেশ্য ফাংশনে x² থাকতে পারে।"}]$j$::jsonb, 'engine:HM2.2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$যোগাশ্রয়ী প্রোগ্রাম সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.2.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: সংজ্ঞা।

অন্যগুলো কেন নয়:
- **ক:** False: কৌণিক বিন্দুতে।
- **খ:** False: সাধারণত বদ্ধ।
- **ঘ:** False: একঘাত হতে হবে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$যোগাশ্রয়ী প্রোগ্রাম সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"উদ্দেশ্য ফাংশন চলকগুলোর একঘাত রাশি।"},{"key":"b","text":"x + y ≤ 4 এর লেখচিত্র মূলবিন্দুর দিকের অর্ধতল।"},{"key":"c","text":"উদ্দেশ্য ফাংশনে x² থাকতে পারে।"},{"key":"d","text":"সাধারণত x ≥ 0, y ≥ 0 অঋণাত্মকতার শর্ত থাকে।"}]$j$::jsonb, 'engine:HM2.2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$যোগাশ্রয়ী প্রোগ্রাম সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.2.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: একঘাত হতে হবে।

অন্যগুলো কেন নয়:
- **ক:** True: যোগাশ্রয়ী।
- **খ:** True: (0,0) সিদ্ধ।
- **ঘ:** True: বাস্তব পরিমাণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$যোগাশ্রয়ী প্রোগ্রাম সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সাধারণত x ≥ 0, y ≥ 0 অঋণাত্মকতার শর্ত থাকে।"},{"key":"b","text":"উদ্দেশ্য ফাংশনে x² থাকতে পারে।"},{"key":"c","text":"উদ্দেশ্য ফাংশন চলকগুলোর একঘাত রাশি।"},{"key":"d","text":"সম্ভাব্য অঞ্চল সব শর্ত একসাথে পূরণ করে।"}]$j$::jsonb, 'engine:HM2.2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$যোগাশ্রয়ী প্রোগ্রাম সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.2.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: একঘাত হতে হবে।

অন্যগুলো কেন নয়:
- **ক:** True: বাস্তব পরিমাণ।
- **গ:** True: যোগাশ্রয়ী।
- **ঘ:** True: সংজ্ঞা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$যোগাশ্রয়ী প্রোগ্রাম সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"x + y ≤ 4 এর লেখচিত্র মূলবিন্দুর দিকের অর্ধতল।"},{"key":"b","text":"সর্বোচ্চ মান সম্ভাব্য অঞ্চলের ভেতরের বিন্দুতে পাওয়া যায়।"},{"key":"c","text":"সম্ভাব্য অঞ্চল সর্বদা অসীম।"},{"key":"d","text":"উদ্দেশ্য ফাংশনে x² থাকতে পারে।"}]$j$::jsonb, 'engine:HM2.2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$যোগাশ্রয়ী প্রোগ্রাম সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.2.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: (0,0) সিদ্ধ।

অন্যগুলো কেন নয়:
- **খ:** False: কৌণিক বিন্দুতে।
- **গ:** False: সাধারণত বদ্ধ।
- **ঘ:** False: একঘাত হতে হবে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$যোগাশ্রয়ী প্রোগ্রাম সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"উদ্দেশ্য ফাংশনে x² থাকতে পারে।"},{"key":"b","text":"সর্বোচ্চ মান সম্ভাব্য অঞ্চলের ভেতরের বিন্দুতে পাওয়া যায়।"},{"key":"c","text":"উদ্দেশ্য ফাংশন চলকগুলোর একঘাত রাশি।"},{"key":"d","text":"সম্ভাব্য অঞ্চল সর্বদা অসীম।"}]$j$::jsonb, 'engine:HM2.2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$যোগাশ্রয়ী প্রোগ্রাম সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.2.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: যোগাশ্রয়ী।

অন্যগুলো কেন নয়:
- **ক:** False: একঘাত হতে হবে।
- **খ:** False: কৌণিক বিন্দুতে।
- **ঘ:** False: সাধারণত বদ্ধ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$যোগাশ্রয়ী প্রোগ্রাম সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সম্ভাব্য অঞ্চল সর্বদা অসীম।"},{"key":"b","text":"x + y ≤ 4 এর লেখচিত্র মূলবিন্দুর দিকের অর্ধতল।"},{"key":"c","text":"সাধারণত x ≥ 0, y ≥ 0 অঋণাত্মকতার শর্ত থাকে।"},{"key":"d","text":"উদ্দেশ্য ফাংশন চলকগুলোর একঘাত রাশি।"}]$j$::jsonb, 'engine:HM2.2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$যোগাশ্রয়ী প্রোগ্রাম সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.2.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: সাধারণত বদ্ধ।

অন্যগুলো কেন নয়:
- **খ:** True: (0,0) সিদ্ধ।
- **গ:** True: বাস্তব পরিমাণ।
- **ঘ:** True: যোগাশ্রয়ী।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$যোগাশ্রয়ী প্রোগ্রাম সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"x + y ≥ 4 এর অঞ্চলে মূলবিন্দু আছে।"},{"key":"b","text":"সাধারণত x ≥ 0, y ≥ 0 অঋণাত্মকতার শর্ত থাকে।"},{"key":"c","text":"উদ্দেশ্য ফাংশন চলকগুলোর একঘাত রাশি।"},{"key":"d","text":"x + y ≤ 4 এর লেখচিত্র মূলবিন্দুর দিকের অর্ধতল।"}]$j$::jsonb, 'engine:HM2.2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$যোগাশ্রয়ী প্রোগ্রাম সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.2.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: 0 ≥ 4 মিথ্যা।

অন্যগুলো কেন নয়:
- **খ:** True: বাস্তব পরিমাণ।
- **গ:** True: যোগাশ্রয়ী।
- **ঘ:** True: (0,0) সিদ্ধ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$যোগাশ্রয়ী প্রোগ্রাম সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"উদ্দেশ্য ফাংশনে x² থাকতে পারে।"},{"key":"b","text":"x + y ≥ 4 এর অঞ্চলে মূলবিন্দু আছে।"},{"key":"c","text":"সম্ভাব্য অঞ্চল সব শর্ত একসাথে পূরণ করে।"},{"key":"d","text":"সর্বোচ্চ মান সম্ভাব্য অঞ্চলের ভেতরের বিন্দুতে পাওয়া যায়।"}]$j$::jsonb, 'engine:HM2.2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$যোগাশ্রয়ী প্রোগ্রাম সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.2.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: সংজ্ঞা।

অন্যগুলো কেন নয়:
- **ক:** False: একঘাত হতে হবে।
- **খ:** False: 0 ≥ 4 মিথ্যা।
- **ঘ:** False: কৌণিক বিন্দুতে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$যোগাশ্রয়ী প্রোগ্রাম সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"x + y ≤ 4 এর লেখচিত্র মূলবিন্দুর দিকের অর্ধতল।"},{"key":"b","text":"উদ্দেশ্য ফাংশন চলকগুলোর একঘাত রাশি।"},{"key":"c","text":"সম্ভাব্য অঞ্চল সব শর্ত একসাথে পূরণ করে।"},{"key":"d","text":"সর্বোচ্চ মান সম্ভাব্য অঞ্চলের ভেতরের বিন্দুতে পাওয়া যায়।"}]$j$::jsonb, 'engine:HM2.2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$যোগাশ্রয়ী প্রোগ্রাম সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.2.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: কৌণিক বিন্দুতে।

অন্যগুলো কেন নয়:
- **ক:** True: (0,0) সিদ্ধ।
- **খ:** True: যোগাশ্রয়ী।
- **গ:** True: সংজ্ঞা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$যোগাশ্রয়ী প্রোগ্রাম সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সম্ভাব্য অঞ্চল সব শর্ত একসাথে পূরণ করে।"},{"key":"b","text":"সম্ভাব্য অঞ্চল সর্বদা অসীম।"},{"key":"c","text":"উদ্দেশ্য ফাংশন চলকগুলোর একঘাত রাশি।"},{"key":"d","text":"x + y ≤ 4 এর লেখচিত্র মূলবিন্দুর দিকের অর্ধতল।"}]$j$::jsonb, 'engine:HM2.2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$যোগাশ্রয়ী প্রোগ্রাম সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.2.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: সাধারণত বদ্ধ।

অন্যগুলো কেন নয়:
- **ক:** True: সংজ্ঞা।
- **গ:** True: যোগাশ্রয়ী।
- **ঘ:** True: (0,0) সিদ্ধ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$যোগাশ্রয়ী প্রোগ্রাম সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সম্ভাব্য অঞ্চল সব শর্ত একসাথে পূরণ করে।"},{"key":"b","text":"সম্ভাব্য অঞ্চল সর্বদা অসীম।"},{"key":"c","text":"সর্বোচ্চ মান সম্ভাব্য অঞ্চলের ভেতরের বিন্দুতে পাওয়া যায়।"},{"key":"d","text":"x + y ≥ 4 এর অঞ্চলে মূলবিন্দু আছে।"}]$j$::jsonb, 'engine:HM2.2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$যোগাশ্রয়ী প্রোগ্রাম সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.2.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: সংজ্ঞা।

অন্যগুলো কেন নয়:
- **খ:** False: সাধারণত বদ্ধ।
- **গ:** False: কৌণিক বিন্দুতে।
- **ঘ:** False: 0 ≥ 4 মিথ্যা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$যোগাশ্রয়ী প্রোগ্রাম সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"উদ্দেশ্য ফাংশন চলকগুলোর একঘাত রাশি।"},{"key":"b","text":"সর্বোচ্চ মান সম্ভাব্য অঞ্চলের ভেতরের বিন্দুতে পাওয়া যায়।"},{"key":"c","text":"সম্ভাব্য অঞ্চল সর্বদা অসীম।"},{"key":"d","text":"x + y ≥ 4 এর অঞ্চলে মূলবিন্দু আছে।"}]$j$::jsonb, 'engine:HM2.2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$যোগাশ্রয়ী প্রোগ্রাম সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.2.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: যোগাশ্রয়ী।

অন্যগুলো কেন নয়:
- **খ:** False: কৌণিক বিন্দুতে।
- **গ:** False: সাধারণত বদ্ধ।
- **ঘ:** False: 0 ≥ 4 মিথ্যা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$যোগাশ্রয়ী প্রোগ্রাম সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"x + y ≥ 4 এর অঞ্চলে মূলবিন্দু আছে।"},{"key":"b","text":"x + y ≤ 4 এর লেখচিত্র মূলবিন্দুর দিকের অর্ধতল।"},{"key":"c","text":"উদ্দেশ্য ফাংশন চলকগুলোর একঘাত রাশি।"},{"key":"d","text":"সাধারণত x ≥ 0, y ≥ 0 অঋণাত্মকতার শর্ত থাকে।"}]$j$::jsonb, 'engine:HM2.2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$যোগাশ্রয়ী প্রোগ্রাম সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.2.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: 0 ≥ 4 মিথ্যা।

অন্যগুলো কেন নয়:
- **খ:** True: (0,0) সিদ্ধ।
- **গ:** True: যোগাশ্রয়ী।
- **ঘ:** True: বাস্তব পরিমাণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$যোগাশ্রয়ী প্রোগ্রাম সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"উদ্দেশ্য ফাংশনে x² থাকতে পারে।"},{"key":"b","text":"সম্ভাব্য অঞ্চল সব শর্ত একসাথে পূরণ করে।"},{"key":"c","text":"সম্ভাব্য অঞ্চল সর্বদা অসীম।"},{"key":"d","text":"x + y ≥ 4 এর অঞ্চলে মূলবিন্দু আছে।"}]$j$::jsonb, 'engine:HM2.2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$যোগাশ্রয়ী প্রোগ্রাম সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.2.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: সংজ্ঞা।

অন্যগুলো কেন নয়:
- **ক:** False: একঘাত হতে হবে।
- **গ:** False: সাধারণত বদ্ধ।
- **ঘ:** False: 0 ≥ 4 মিথ্যা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$যোগাশ্রয়ী প্রোগ্রাম সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সম্ভাব্য অঞ্চল সর্বদা অসীম।"},{"key":"b","text":"উদ্দেশ্য ফাংশন চলকগুলোর একঘাত রাশি।"},{"key":"c","text":"x + y ≥ 4 এর অঞ্চলে মূলবিন্দু আছে।"},{"key":"d","text":"সর্বোচ্চ মান সম্ভাব্য অঞ্চলের ভেতরের বিন্দুতে পাওয়া যায়।"}]$j$::jsonb, 'engine:HM2.2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$যোগাশ্রয়ী প্রোগ্রাম সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.2.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: যোগাশ্রয়ী।

অন্যগুলো কেন নয়:
- **ক:** False: সাধারণত বদ্ধ।
- **গ:** False: 0 ≥ 4 মিথ্যা।
- **ঘ:** False: কৌণিক বিন্দুতে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.2.1.t001', pg_temp.tid('hmath2', 2, 1), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HM2.2.1.t001","topic":1,"level":1,"vars":{"a":{"set":[2,3,4]},"b":{"set":[3,4,5]},"c":{"set":[12,24,60]}},"variants":[{"stems":["${a}x + {b}y \\le {c}$ রেখাটি x-অক্ষকে কোন বিন্দুতে ছেদ করে (x-স্থানাঙ্ক)?"],"answer":"c/a","format":"frac","positive":true,"distractors":[{"expr":"c/b","why":"y = 0 বসাও।"},{"expr":"a*c","why":"ভাগ হবে।"},{"expr":"c","why":"সহগ দিয়ে ভাগ।"}],"solution":["y = 0 → {a}x = {c}।","x = {=c/a|frac}।"]}],"concept":["লেখচিত্র আঁকতে অক্ষদ্বয়ের ছেদবিন্দু নাও।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$2x + 5y \le 24$ রেখাটি x-অক্ষকে কোন বিন্দুতে ছেদ করে (x-স্থানাঙ্ক)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"24"},{"key":"b","text":"$\\frac{24}{5}$"},{"key":"c","text":"12"},{"key":"d","text":"48"}]$j$::jsonb, 'engine:HM2.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$$2x + 5y \le 24$ রেখাটি x-অক্ষকে কোন বিন্দুতে ছেদ করে (x-স্থানাঙ্ক)?$j$ and x.source_note = 'engine:HM2.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$y = 0 → 2x = 24।
x = 12।

অন্যগুলো কেন নয়:
- **ক:** সহগ দিয়ে ভাগ।
- **খ:** y = 0 বসাও।
- **ঘ:** ভাগ হবে।

> লেখচিত্র আঁকতে অক্ষদ্বয়ের ছেদবিন্দু নাও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$2x + 3y \le 24$ রেখাটি x-অক্ষকে কোন বিন্দুতে ছেদ করে (x-স্থানাঙ্ক)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"24"},{"key":"b","text":"8"},{"key":"c","text":"12"},{"key":"d","text":"48"}]$j$::jsonb, 'engine:HM2.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$$2x + 3y \le 24$ রেখাটি x-অক্ষকে কোন বিন্দুতে ছেদ করে (x-স্থানাঙ্ক)?$j$ and x.source_note = 'engine:HM2.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$y = 0 → 2x = 24।
x = 12।

অন্যগুলো কেন নয়:
- **ক:** সহগ দিয়ে ভাগ।
- **খ:** y = 0 বসাও।
- **ঘ:** ভাগ হবে।

> লেখচিত্র আঁকতে অক্ষদ্বয়ের ছেদবিন্দু নাও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$2x + 3y \le 24$ রেখাটি x-অক্ষকে কোন বিন্দুতে ছেদ করে (x-স্থানাঙ্ক)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"8"},{"key":"b","text":"48"},{"key":"c","text":"24"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:HM2.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$$2x + 3y \le 24$ রেখাটি x-অক্ষকে কোন বিন্দুতে ছেদ করে (x-স্থানাঙ্ক)?$j$ and x.source_note = 'engine:HM2.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$y = 0 → 2x = 24।
x = 12।

অন্যগুলো কেন নয়:
- **ক:** y = 0 বসাও।
- **খ:** ভাগ হবে।
- **গ:** সহগ দিয়ে ভাগ।

> লেখচিত্র আঁকতে অক্ষদ্বয়ের ছেদবিন্দু নাও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$3x + 5y \le 60$ রেখাটি x-অক্ষকে কোন বিন্দুতে ছেদ করে (x-স্থানাঙ্ক)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"12"},{"key":"b","text":"180"},{"key":"c","text":"60"},{"key":"d","text":"20"}]$j$::jsonb, 'engine:HM2.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$$3x + 5y \le 60$ রেখাটি x-অক্ষকে কোন বিন্দুতে ছেদ করে (x-স্থানাঙ্ক)?$j$ and x.source_note = 'engine:HM2.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$y = 0 → 3x = 60।
x = 20।

অন্যগুলো কেন নয়:
- **ক:** y = 0 বসাও।
- **খ:** ভাগ হবে।
- **গ:** সহগ দিয়ে ভাগ।

> লেখচিত্র আঁকতে অক্ষদ্বয়ের ছেদবিন্দু নাও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$3x + 3y \le 60$ রেখাটি x-অক্ষকে কোন বিন্দুতে ছেদ করে (x-স্থানাঙ্ক)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"20"},{"key":"b","text":"40"},{"key":"c","text":"60"},{"key":"d","text":"180"}]$j$::jsonb, 'engine:HM2.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$$3x + 3y \le 60$ রেখাটি x-অক্ষকে কোন বিন্দুতে ছেদ করে (x-স্থানাঙ্ক)?$j$ and x.source_note = 'engine:HM2.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$y = 0 → 3x = 60।
x = 20।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** সহগ দিয়ে ভাগ।
- **ঘ:** ভাগ হবে।

> লেখচিত্র আঁকতে অক্ষদ্বয়ের ছেদবিন্দু নাও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$4x + 4y \le 24$ রেখাটি x-অক্ষকে কোন বিন্দুতে ছেদ করে (x-স্থানাঙ্ক)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"12"},{"key":"b","text":"96"},{"key":"c","text":"24"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM2.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$$4x + 4y \le 24$ রেখাটি x-অক্ষকে কোন বিন্দুতে ছেদ করে (x-স্থানাঙ্ক)?$j$ and x.source_note = 'engine:HM2.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$y = 0 → 4x = 24।
x = 6।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** ভাগ হবে।
- **গ:** সহগ দিয়ে ভাগ।

> লেখচিত্র আঁকতে অক্ষদ্বয়ের ছেদবিন্দু নাও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$3x + 3y \le 60$ রেখাটি x-অক্ষকে কোন বিন্দুতে ছেদ করে (x-স্থানাঙ্ক)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"20"},{"key":"b","text":"180"},{"key":"c","text":"40"},{"key":"d","text":"60"}]$j$::jsonb, 'engine:HM2.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$$3x + 3y \le 60$ রেখাটি x-অক্ষকে কোন বিন্দুতে ছেদ করে (x-স্থানাঙ্ক)?$j$ and x.source_note = 'engine:HM2.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$y = 0 → 3x = 60।
x = 20।

অন্যগুলো কেন নয়:
- **খ:** ভাগ হবে।
- **গ:** A common slip value — recheck each step.
- **ঘ:** সহগ দিয়ে ভাগ।

> লেখচিত্র আঁকতে অক্ষদ্বয়ের ছেদবিন্দু নাও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$3x + 3y \le 60$ রেখাটি x-অক্ষকে কোন বিন্দুতে ছেদ করে (x-স্থানাঙ্ক)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"40"},{"key":"b","text":"180"},{"key":"c","text":"20"},{"key":"d","text":"60"}]$j$::jsonb, 'engine:HM2.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$$3x + 3y \le 60$ রেখাটি x-অক্ষকে কোন বিন্দুতে ছেদ করে (x-স্থানাঙ্ক)?$j$ and x.source_note = 'engine:HM2.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$y = 0 → 3x = 60।
x = 20।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** ভাগ হবে।
- **ঘ:** সহগ দিয়ে ভাগ।

> লেখচিত্র আঁকতে অক্ষদ্বয়ের ছেদবিন্দু নাও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$3x + 5y \le 12$ রেখাটি x-অক্ষকে কোন বিন্দুতে ছেদ করে (x-স্থানাঙ্ক)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"4"},{"key":"b","text":"$\\frac{12}{5}$"},{"key":"c","text":"36"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:HM2.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$$3x + 5y \le 12$ রেখাটি x-অক্ষকে কোন বিন্দুতে ছেদ করে (x-স্থানাঙ্ক)?$j$ and x.source_note = 'engine:HM2.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$y = 0 → 3x = 12।
x = 4।

অন্যগুলো কেন নয়:
- **খ:** y = 0 বসাও।
- **গ:** ভাগ হবে।
- **ঘ:** সহগ দিয়ে ভাগ।

> লেখচিত্র আঁকতে অক্ষদ্বয়ের ছেদবিন্দু নাও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$4x + 5y \le 24$ রেখাটি x-অক্ষকে কোন বিন্দুতে ছেদ করে (x-স্থানাঙ্ক)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"24"},{"key":"b","text":"$\\frac{24}{5}$"},{"key":"c","text":"96"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM2.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$$4x + 5y \le 24$ রেখাটি x-অক্ষকে কোন বিন্দুতে ছেদ করে (x-স্থানাঙ্ক)?$j$ and x.source_note = 'engine:HM2.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$y = 0 → 4x = 24।
x = 6।

অন্যগুলো কেন নয়:
- **ক:** সহগ দিয়ে ভাগ।
- **খ:** y = 0 বসাও।
- **গ:** ভাগ হবে।

> লেখচিত্র আঁকতে অক্ষদ্বয়ের ছেদবিন্দু নাও।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.2.2.t001', pg_temp.tid('hmath2', 2, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.2.2.t001","topic":2,"level":2,"vars":{"p":{"set":[30,40,50]},"q":{"set":[20,30,60]}},"variants":[{"stems":["একজন ব্যবসায়ী প্রতিটি A পণ্যে {p} টাকা ও B পণ্যে {q} টাকা লাভ করেন। x টি A ও y টি B বিক্রি করলে লাভের উদ্দেশ্য ফাংশনে y এর সহগ কত?"],"answer":"q","format":"int","positive":true,"distractors":[{"expr":"p","why":"y হলো B এর সংখ্যা।"},{"expr":"p+q","why":"প্রতিটির আলাদা সহগ।"},{"expr":"q/p","why":"লাভ সরাসরি সহগ।"}],"solution":["Z = {p}x + {q}y।","y এর সহগ = {q}।"]}],"concept":["উদ্দেশ্য ফাংশন: যা সর্বোচ্চ বা সর্বনিম্ন করতে হবে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন ব্যবসায়ী প্রতিটি A পণ্যে 30 টাকা ও B পণ্যে 20 টাকা লাভ করেন। x টি A ও y টি B বিক্রি করলে লাভের উদ্দেশ্য ফাংশনে y এর সহগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20"},{"key":"b","text":"50"},{"key":"c","text":"40"},{"key":"d","text":"30"}]$j$::jsonb, 'engine:HM2.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 2) and not exists (select 1 from questions x where x.body = $j$একজন ব্যবসায়ী প্রতিটি A পণ্যে 30 টাকা ও B পণ্যে 20 টাকা লাভ করেন। x টি A ও y টি B বিক্রি করলে লাভের উদ্দেশ্য ফাংশনে y এর সহগ কত?$j$ and x.source_note = 'engine:HM2.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Z = 30x + 20y।
y এর সহগ = 20।

অন্যগুলো কেন নয়:
- **খ:** প্রতিটির আলাদা সহগ।
- **গ:** A common slip value — recheck each step.
- **ঘ:** y হলো B এর সংখ্যা।

> উদ্দেশ্য ফাংশন: যা সর্বোচ্চ বা সর্বনিম্ন করতে হবে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন ব্যবসায়ী প্রতিটি A পণ্যে 40 টাকা ও B পণ্যে 20 টাকা লাভ করেন। x টি A ও y টি B বিক্রি করলে লাভের উদ্দেশ্য ফাংশনে y এর সহগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20"},{"key":"b","text":"60"},{"key":"c","text":"10"},{"key":"d","text":"40"}]$j$::jsonb, 'engine:HM2.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 2) and not exists (select 1 from questions x where x.body = $j$একজন ব্যবসায়ী প্রতিটি A পণ্যে 40 টাকা ও B পণ্যে 20 টাকা লাভ করেন। x টি A ও y টি B বিক্রি করলে লাভের উদ্দেশ্য ফাংশনে y এর সহগ কত?$j$ and x.source_note = 'engine:HM2.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Z = 40x + 20y।
y এর সহগ = 20।

অন্যগুলো কেন নয়:
- **খ:** প্রতিটির আলাদা সহগ।
- **গ:** A common slip value — recheck each step.
- **ঘ:** y হলো B এর সংখ্যা।

> উদ্দেশ্য ফাংশন: যা সর্বোচ্চ বা সর্বনিম্ন করতে হবে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন ব্যবসায়ী প্রতিটি A পণ্যে 40 টাকা ও B পণ্যে 20 টাকা লাভ করেন। x টি A ও y টি B বিক্রি করলে লাভের উদ্দেশ্য ফাংশনে y এর সহগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20"},{"key":"b","text":"10"},{"key":"c","text":"60"},{"key":"d","text":"40"}]$j$::jsonb, 'engine:HM2.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 2) and not exists (select 1 from questions x where x.body = $j$একজন ব্যবসায়ী প্রতিটি A পণ্যে 40 টাকা ও B পণ্যে 20 টাকা লাভ করেন। x টি A ও y টি B বিক্রি করলে লাভের উদ্দেশ্য ফাংশনে y এর সহগ কত?$j$ and x.source_note = 'engine:HM2.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Z = 40x + 20y।
y এর সহগ = 20।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** প্রতিটির আলাদা সহগ।
- **ঘ:** y হলো B এর সংখ্যা।

> উদ্দেশ্য ফাংশন: যা সর্বোচ্চ বা সর্বনিম্ন করতে হবে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন ব্যবসায়ী প্রতিটি A পণ্যে 30 টাকা ও B পণ্যে 60 টাকা লাভ করেন। x টি A ও y টি B বিক্রি করলে লাভের উদ্দেশ্য ফাংশনে y এর সহগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"60"},{"key":"c","text":"90"},{"key":"d","text":"30"}]$j$::jsonb, 'engine:HM2.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 2) and not exists (select 1 from questions x where x.body = $j$একজন ব্যবসায়ী প্রতিটি A পণ্যে 30 টাকা ও B পণ্যে 60 টাকা লাভ করেন। x টি A ও y টি B বিক্রি করলে লাভের উদ্দেশ্য ফাংশনে y এর সহগ কত?$j$ and x.source_note = 'engine:HM2.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Z = 30x + 60y।
y এর সহগ = 60।

অন্যগুলো কেন নয়:
- **ক:** লাভ সরাসরি সহগ।
- **গ:** প্রতিটির আলাদা সহগ।
- **ঘ:** y হলো B এর সংখ্যা।

> উদ্দেশ্য ফাংশন: যা সর্বোচ্চ বা সর্বনিম্ন করতে হবে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন ব্যবসায়ী প্রতিটি A পণ্যে 30 টাকা ও B পণ্যে 30 টাকা লাভ করেন। x টি A ও y টি B বিক্রি করলে লাভের উদ্দেশ্য ফাংশনে y এর সহগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"15"},{"key":"c","text":"30"},{"key":"d","text":"60"}]$j$::jsonb, 'engine:HM2.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 2) and not exists (select 1 from questions x where x.body = $j$একজন ব্যবসায়ী প্রতিটি A পণ্যে 30 টাকা ও B পণ্যে 30 টাকা লাভ করেন। x টি A ও y টি B বিক্রি করলে লাভের উদ্দেশ্য ফাংশনে y এর সহগ কত?$j$ and x.source_note = 'engine:HM2.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Z = 30x + 30y।
y এর সহগ = 30।

অন্যগুলো কেন নয়:
- **ক:** লাভ সরাসরি সহগ।
- **খ:** A common slip value — recheck each step.
- **ঘ:** প্রতিটির আলাদা সহগ।

> উদ্দেশ্য ফাংশন: যা সর্বোচ্চ বা সর্বনিম্ন করতে হবে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন ব্যবসায়ী প্রতিটি A পণ্যে 30 টাকা ও B পণ্যে 60 টাকা লাভ করেন। x টি A ও y টি B বিক্রি করলে লাভের উদ্দেশ্য ফাংশনে y এর সহগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"30"},{"key":"b","text":"2"},{"key":"c","text":"90"},{"key":"d","text":"60"}]$j$::jsonb, 'engine:HM2.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 2) and not exists (select 1 from questions x where x.body = $j$একজন ব্যবসায়ী প্রতিটি A পণ্যে 30 টাকা ও B পণ্যে 60 টাকা লাভ করেন। x টি A ও y টি B বিক্রি করলে লাভের উদ্দেশ্য ফাংশনে y এর সহগ কত?$j$ and x.source_note = 'engine:HM2.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Z = 30x + 60y।
y এর সহগ = 60।

অন্যগুলো কেন নয়:
- **ক:** y হলো B এর সংখ্যা।
- **খ:** লাভ সরাসরি সহগ।
- **গ:** প্রতিটির আলাদা সহগ।

> উদ্দেশ্য ফাংশন: যা সর্বোচ্চ বা সর্বনিম্ন করতে হবে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন ব্যবসায়ী প্রতিটি A পণ্যে 40 টাকা ও B পণ্যে 20 টাকা লাভ করেন। x টি A ও y টি B বিক্রি করলে লাভের উদ্দেশ্য ফাংশনে y এর সহগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"60"},{"key":"b","text":"20"},{"key":"c","text":"10"},{"key":"d","text":"40"}]$j$::jsonb, 'engine:HM2.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 2) and not exists (select 1 from questions x where x.body = $j$একজন ব্যবসায়ী প্রতিটি A পণ্যে 40 টাকা ও B পণ্যে 20 টাকা লাভ করেন। x টি A ও y টি B বিক্রি করলে লাভের উদ্দেশ্য ফাংশনে y এর সহগ কত?$j$ and x.source_note = 'engine:HM2.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Z = 40x + 20y।
y এর সহগ = 20।

অন্যগুলো কেন নয়:
- **ক:** প্রতিটির আলাদা সহগ।
- **গ:** A common slip value — recheck each step.
- **ঘ:** y হলো B এর সংখ্যা।

> উদ্দেশ্য ফাংশন: যা সর্বোচ্চ বা সর্বনিম্ন করতে হবে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন ব্যবসায়ী প্রতিটি A পণ্যে 30 টাকা ও B পণ্যে 20 টাকা লাভ করেন। x টি A ও y টি B বিক্রি করলে লাভের উদ্দেশ্য ফাংশনে y এর সহগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"30"},{"key":"b","text":"40"},{"key":"c","text":"20"},{"key":"d","text":"50"}]$j$::jsonb, 'engine:HM2.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 2) and not exists (select 1 from questions x where x.body = $j$একজন ব্যবসায়ী প্রতিটি A পণ্যে 30 টাকা ও B পণ্যে 20 টাকা লাভ করেন। x টি A ও y টি B বিক্রি করলে লাভের উদ্দেশ্য ফাংশনে y এর সহগ কত?$j$ and x.source_note = 'engine:HM2.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Z = 30x + 20y।
y এর সহগ = 20।

অন্যগুলো কেন নয়:
- **ক:** y হলো B এর সংখ্যা।
- **খ:** A common slip value — recheck each step.
- **ঘ:** প্রতিটির আলাদা সহগ।

> উদ্দেশ্য ফাংশন: যা সর্বোচ্চ বা সর্বনিম্ন করতে হবে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন ব্যবসায়ী প্রতিটি A পণ্যে 30 টাকা ও B পণ্যে 60 টাকা লাভ করেন। x টি A ও y টি B বিক্রি করলে লাভের উদ্দেশ্য ফাংশনে y এর সহগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"90"},{"key":"b","text":"2"},{"key":"c","text":"30"},{"key":"d","text":"60"}]$j$::jsonb, 'engine:HM2.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 2) and not exists (select 1 from questions x where x.body = $j$একজন ব্যবসায়ী প্রতিটি A পণ্যে 30 টাকা ও B পণ্যে 60 টাকা লাভ করেন। x টি A ও y টি B বিক্রি করলে লাভের উদ্দেশ্য ফাংশনে y এর সহগ কত?$j$ and x.source_note = 'engine:HM2.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Z = 30x + 60y।
y এর সহগ = 60।

অন্যগুলো কেন নয়:
- **ক:** প্রতিটির আলাদা সহগ।
- **খ:** লাভ সরাসরি সহগ।
- **গ:** y হলো B এর সংখ্যা।

> উদ্দেশ্য ফাংশন: যা সর্বোচ্চ বা সর্বনিম্ন করতে হবে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন ব্যবসায়ী প্রতিটি A পণ্যে 50 টাকা ও B পণ্যে 60 টাকা লাভ করেন। x টি A ও y টি B বিক্রি করলে লাভের উদ্দেশ্য ফাংশনে y এর সহগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"120"},{"key":"b","text":"110"},{"key":"c","text":"50"},{"key":"d","text":"60"}]$j$::jsonb, 'engine:HM2.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 2) and not exists (select 1 from questions x where x.body = $j$একজন ব্যবসায়ী প্রতিটি A পণ্যে 50 টাকা ও B পণ্যে 60 টাকা লাভ করেন। x টি A ও y টি B বিক্রি করলে লাভের উদ্দেশ্য ফাংশনে y এর সহগ কত?$j$ and x.source_note = 'engine:HM2.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Z = 50x + 60y।
y এর সহগ = 60।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** প্রতিটির আলাদা সহগ।
- **গ:** y হলো B এর সংখ্যা।

> উদ্দেশ্য ফাংশন: যা সর্বোচ্চ বা সর্বনিম্ন করতে হবে।$j$ from q;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath2', 2, 3); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একজন কৃষকের 10 একর জমি আছে। তিনি ধান ও গম চাষ করবেন। প্রতি একর ধানে 2 দিন ও গমে 1 দিন শ্রম লাগে; মোট শ্রম 16 দিনের বেশি নয়। প্রতি একর ধানে লাভ 4000 টাকা ও গমে 3000 টাকা।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একজন কৃষকের 10 একর জমি আছে। তিনি ধান ও গম চাষ করবেন। প্রতি একর ধানে 2 দিন ও গমে 1 দিন শ্রম লাগে; মোট শ্রম 16 দিনের বেশি নয়। প্রতি একর ধানে লাভ 4000 টাকা ও গমে 3000 টাকা।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath2', 2, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$যোগাশ্রয়ী প্রোগ্রামের উদ্দেশ্য ফাংশন কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$যে একঘাত ফাংশনের সর্বোচ্চ বা সর্বনিম্ন মান নির্ণয় করতে হয়।$s$::text), null);
  tid := pg_temp.tid('hmath2', 2, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$সমস্যাটিকে যোগাশ্রয়ী প্রোগ্রাম আকারে প্রকাশ করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ধান x, গম y একর: সর্বোচ্চ Z = 4000x + 3000y; শর্ত x + y ≤ 10, 2x + y ≤ 16, x, y ≥ 0।$s$::text), null);
  tid := pg_temp.tid('hmath2', 2, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$সম্ভাব্য অঞ্চলের কৌণিক বিন্দুগুলো নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$(0, 0), (8, 0), (6, 4), (0, 10)। [x + y = 10 ও 2x + y = 16 এর ছেদ (6, 4)]$s$::text), null);
  tid := pg_temp.tid('hmath2', 2, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$সর্বোচ্চ লাভের জন্য কত একর ধান ও কত একর গম চাষ করা উচিত — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$Z(8, 0) = 32000, Z(6, 4) = 36000, Z(0, 10) = 30000। সর্বোচ্চ 36000 টাকা: 6 একর ধান ও 4 একর গম।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath2', 2, 3); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি খাদ্য মিশ্রণে কমপক্ষে 8 একক প্রোটিন ও 12 একক শর্করা থাকতে হবে। খাদ্য A তে প্রতি কেজিতে 2 একক প্রোটিন ও 2 একক শর্করা, খাদ্য B তে 1 একক প্রোটিন ও 3 একক শর্করা আছে। A এর দাম কেজি প্রতি 50 টাকা ও B এর 40 টাকা।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি খাদ্য মিশ্রণে কমপক্ষে 8 একক প্রোটিন ও 12 একক শর্করা থাকতে হবে। খাদ্য A তে প্রতি কেজিতে 2 একক প্রোটিন ও 2 একক শর্করা, খাদ্য B তে 1 একক প্রোটিন ও 3 একক শর্করা আছে। A এর দাম কেজি প্রতি 50 টাকা ও B এর 40 টাকা।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath2', 2, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$সম্ভাব্য অঞ্চল কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$সবগুলো শর্ত একসাথে সিদ্ধ করে এমন বিন্দুগুলোর সেট।$s$::text), null);
  tid := pg_temp.tid('hmath2', 2, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$সমস্যাটির শর্তগুলো অসমতা আকারে লেখো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$2x + y ≥ 8, 2x + 3y ≥ 12, x, y ≥ 0; উদ্দেশ্য: সর্বনিম্ন C = 50x + 40y।$s$::text), null);
  tid := pg_temp.tid('hmath2', 2, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$সম্ভাব্য অঞ্চলের কৌণিক বিন্দুগুলো নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$(0, 8), (3, 2), (6, 0)। [2x + y = 8 ও 2x + 3y = 12 এর ছেদ: y = 2, x = 3]$s$::text), null);
  tid := pg_temp.tid('hmath2', 2, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$সর্বনিম্ন খরচে মিশ্রণ তৈরির জন্য কত কেজি A ও কত কেজি B লাগবে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$C(0, 8) = 320, C(3, 2) = 230, C(6, 0) = 300। সর্বনিম্ন 230 টাকা: 3 kg A ও 2 kg B। (অঞ্চল অসীম হলেও সর্বনিম্ন মান কৌণিক বিন্দুতে)$s$::text), null);
end $do$;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.7.1.t001', pg_temp.tid('hmath2', 7, 1), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HM2.7.1.t001","topic":1,"level":1,"vars":{"z":{"set":[1]}},"contexts":[{"e":"\\sin^{-1}\\left(\\frac{1}{2}\\right)","v":"\\frac{\\pi}{6}","w1":"\\frac{\\pi}{3}","w2":"\\frac{5\\pi}{6}","w3":"\\frac{\\pi}{4}"},{"e":"\\cos^{-1}\\left(-\\frac{1}{2}\\right)","v":"\\frac{2\\pi}{3}","w1":"-\\frac{\\pi}{3}","w2":"\\frac{\\pi}{3}","w3":"\\frac{4\\pi}{3}"},{"e":"\\tan^{-1}(-1)","v":"-\\frac{\\pi}{4}","w1":"\\frac{3\\pi}{4}","w2":"\\frac{\\pi}{4}","w3":"-\\frac{3\\pi}{4}"},{"e":"\\sin^{-1}\\left(-\\frac{\\sqrt{3}}{2}\\right)","v":"-\\frac{\\pi}{3}","w1":"\\frac{4\\pi}{3}","w2":"-\\frac{\\pi}{6}","w3":"\\frac{2\\pi}{3}"},{"e":"\\cos^{-1}(0)","v":"\\frac{\\pi}{2}","w1":"0","w2":"\\pi","w3":"-\\frac{\\pi}{2}"},{"e":"\\tan^{-1}\\sqrt{3}","v":"\\frac{\\pi}{3}","w1":"\\frac{\\pi}{6}","w2":"\\frac{4\\pi}{3}","w3":"\\frac{2\\pi}{3}"}],"variants":[{"stems":["${e}$ এর মুখ্য মান কত?"],"answer_text":"${v}$","distractors":[{"text":"${w1}$","why":"মুখ্য মানের ব্যবধি দেখো: sin⁻¹ [−π/2, π/2], cos⁻¹ [0, π], tan⁻¹ (−π/2, π/2)।"},{"text":"${w2}$","why":"বিশেষ কোণের মান মিলাও।"},{"text":"${w3}$","why":"ঋণাত্মক মানের ক্ষেত্রে ব্যবধি মেনে চলো।"}],"solution":["মুখ্য মানের ব্যবধিতে কোণটি খোঁজো।","= ${v}$।"]}],"concept":["cos⁻¹(−x) = π − cos⁻¹x, sin⁻¹(−x) = −sin⁻¹x।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin^{-1}\left(\frac{1}{2}\right)$ এর মুখ্য মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{\\pi}{3}$"},{"key":"b","text":"$\\frac{\\pi}{6}$"},{"key":"c","text":"$\\frac{5\\pi}{6}$"},{"key":"d","text":"$\\frac{\\pi}{4}$"}]$j$::jsonb, 'engine:HM2.7.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 1) and not exists (select 1 from questions x where x.body = $j$$\sin^{-1}\left(\frac{1}{2}\right)$ এর মুখ্য মান কত?$j$ and x.source_note = 'engine:HM2.7.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$মুখ্য মানের ব্যবধিতে কোণটি খোঁজো।
= $\frac{\pi}{6}$।

অন্যগুলো কেন নয়:
- **ক:** মুখ্য মানের ব্যবধি দেখো: sin⁻¹ [−π/2, π/2], cos⁻¹ [0, π], tan⁻¹ (−π/2, π/2)।
- **গ:** বিশেষ কোণের মান মিলাও।
- **ঘ:** ঋণাত্মক মানের ক্ষেত্রে ব্যবধি মেনে চলো।

> cos⁻¹(−x) = π − cos⁻¹x, sin⁻¹(−x) = −sin⁻¹x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\tan^{-1}\sqrt{3}$ এর মুখ্য মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{\\pi}{3}$"},{"key":"b","text":"$\\frac{\\pi}{6}$"},{"key":"c","text":"$\\frac{4\\pi}{3}$"},{"key":"d","text":"$\\frac{2\\pi}{3}$"}]$j$::jsonb, 'engine:HM2.7.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 1) and not exists (select 1 from questions x where x.body = $j$$\tan^{-1}\sqrt{3}$ এর মুখ্য মান কত?$j$ and x.source_note = 'engine:HM2.7.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$মুখ্য মানের ব্যবধিতে কোণটি খোঁজো।
= $\frac{\pi}{3}$।

অন্যগুলো কেন নয়:
- **খ:** মুখ্য মানের ব্যবধি দেখো: sin⁻¹ [−π/2, π/2], cos⁻¹ [0, π], tan⁻¹ (−π/2, π/2)।
- **গ:** বিশেষ কোণের মান মিলাও।
- **ঘ:** ঋণাত্মক মানের ক্ষেত্রে ব্যবধি মেনে চলো।

> cos⁻¹(−x) = π − cos⁻¹x, sin⁻¹(−x) = −sin⁻¹x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\tan^{-1}(-1)$ এর মুখ্য মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{\\pi}{4}$"},{"key":"b","text":"$-\\frac{\\pi}{4}$"},{"key":"c","text":"$\\frac{3\\pi}{4}$"},{"key":"d","text":"$-\\frac{3\\pi}{4}$"}]$j$::jsonb, 'engine:HM2.7.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 1) and not exists (select 1 from questions x where x.body = $j$$\tan^{-1}(-1)$ এর মুখ্য মান কত?$j$ and x.source_note = 'engine:HM2.7.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$মুখ্য মানের ব্যবধিতে কোণটি খোঁজো।
= $-\frac{\pi}{4}$।

অন্যগুলো কেন নয়:
- **ক:** বিশেষ কোণের মান মিলাও।
- **গ:** মুখ্য মানের ব্যবধি দেখো: sin⁻¹ [−π/2, π/2], cos⁻¹ [0, π], tan⁻¹ (−π/2, π/2)।
- **ঘ:** ঋণাত্মক মানের ক্ষেত্রে ব্যবধি মেনে চলো।

> cos⁻¹(−x) = π − cos⁻¹x, sin⁻¹(−x) = −sin⁻¹x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin^{-1}\left(-\frac{\sqrt{3}}{2}\right)$ এর মুখ্য মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$-\\frac{\\pi}{3}$"},{"key":"b","text":"$\\frac{2\\pi}{3}$"},{"key":"c","text":"$-\\frac{\\pi}{6}$"},{"key":"d","text":"$\\frac{4\\pi}{3}$"}]$j$::jsonb, 'engine:HM2.7.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 1) and not exists (select 1 from questions x where x.body = $j$$\sin^{-1}\left(-\frac{\sqrt{3}}{2}\right)$ এর মুখ্য মান কত?$j$ and x.source_note = 'engine:HM2.7.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$মুখ্য মানের ব্যবধিতে কোণটি খোঁজো।
= $-\frac{\pi}{3}$।

অন্যগুলো কেন নয়:
- **খ:** ঋণাত্মক মানের ক্ষেত্রে ব্যবধি মেনে চলো।
- **গ:** বিশেষ কোণের মান মিলাও।
- **ঘ:** মুখ্য মানের ব্যবধি দেখো: sin⁻¹ [−π/2, π/2], cos⁻¹ [0, π], tan⁻¹ (−π/2, π/2)।

> cos⁻¹(−x) = π − cos⁻¹x, sin⁻¹(−x) = −sin⁻¹x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin^{-1}\left(-\frac{\sqrt{3}}{2}\right)$ এর মুখ্য মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$-\\frac{\\pi}{6}$"},{"key":"b","text":"$-\\frac{\\pi}{3}$"},{"key":"c","text":"$\\frac{4\\pi}{3}$"},{"key":"d","text":"$\\frac{2\\pi}{3}$"}]$j$::jsonb, 'engine:HM2.7.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 1) and not exists (select 1 from questions x where x.body = $j$$\sin^{-1}\left(-\frac{\sqrt{3}}{2}\right)$ এর মুখ্য মান কত?$j$ and x.source_note = 'engine:HM2.7.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$মুখ্য মানের ব্যবধিতে কোণটি খোঁজো।
= $-\frac{\pi}{3}$।

অন্যগুলো কেন নয়:
- **ক:** বিশেষ কোণের মান মিলাও।
- **গ:** মুখ্য মানের ব্যবধি দেখো: sin⁻¹ [−π/2, π/2], cos⁻¹ [0, π], tan⁻¹ (−π/2, π/2)।
- **ঘ:** ঋণাত্মক মানের ক্ষেত্রে ব্যবধি মেনে চলো।

> cos⁻¹(−x) = π − cos⁻¹x, sin⁻¹(−x) = −sin⁻¹x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\tan^{-1}\sqrt{3}$ এর মুখ্য মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{2\\pi}{3}$"},{"key":"b","text":"$\\frac{\\pi}{3}$"},{"key":"c","text":"$\\frac{4\\pi}{3}$"},{"key":"d","text":"$\\frac{\\pi}{6}$"}]$j$::jsonb, 'engine:HM2.7.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 1) and not exists (select 1 from questions x where x.body = $j$$\tan^{-1}\sqrt{3}$ এর মুখ্য মান কত?$j$ and x.source_note = 'engine:HM2.7.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$মুখ্য মানের ব্যবধিতে কোণটি খোঁজো।
= $\frac{\pi}{3}$।

অন্যগুলো কেন নয়:
- **ক:** ঋণাত্মক মানের ক্ষেত্রে ব্যবধি মেনে চলো।
- **গ:** বিশেষ কোণের মান মিলাও।
- **ঘ:** মুখ্য মানের ব্যবধি দেখো: sin⁻¹ [−π/2, π/2], cos⁻¹ [0, π], tan⁻¹ (−π/2, π/2)।

> cos⁻¹(−x) = π − cos⁻¹x, sin⁻¹(−x) = −sin⁻¹x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\cos^{-1}(0)$ এর মুখ্য মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$0$"},{"key":"b","text":"$\\pi$"},{"key":"c","text":"$-\\frac{\\pi}{2}$"},{"key":"d","text":"$\\frac{\\pi}{2}$"}]$j$::jsonb, 'engine:HM2.7.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 1) and not exists (select 1 from questions x where x.body = $j$$\cos^{-1}(0)$ এর মুখ্য মান কত?$j$ and x.source_note = 'engine:HM2.7.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$মুখ্য মানের ব্যবধিতে কোণটি খোঁজো।
= $\frac{\pi}{2}$।

অন্যগুলো কেন নয়:
- **ক:** মুখ্য মানের ব্যবধি দেখো: sin⁻¹ [−π/2, π/2], cos⁻¹ [0, π], tan⁻¹ (−π/2, π/2)।
- **খ:** বিশেষ কোণের মান মিলাও।
- **গ:** ঋণাত্মক মানের ক্ষেত্রে ব্যবধি মেনে চলো।

> cos⁻¹(−x) = π − cos⁻¹x, sin⁻¹(−x) = −sin⁻¹x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\cos^{-1}(0)$ এর মুখ্য মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\pi$"},{"key":"b","text":"$-\\frac{\\pi}{2}$"},{"key":"c","text":"$0$"},{"key":"d","text":"$\\frac{\\pi}{2}$"}]$j$::jsonb, 'engine:HM2.7.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 1) and not exists (select 1 from questions x where x.body = $j$$\cos^{-1}(0)$ এর মুখ্য মান কত?$j$ and x.source_note = 'engine:HM2.7.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$মুখ্য মানের ব্যবধিতে কোণটি খোঁজো।
= $\frac{\pi}{2}$।

অন্যগুলো কেন নয়:
- **ক:** বিশেষ কোণের মান মিলাও।
- **খ:** ঋণাত্মক মানের ক্ষেত্রে ব্যবধি মেনে চলো।
- **গ:** মুখ্য মানের ব্যবধি দেখো: sin⁻¹ [−π/2, π/2], cos⁻¹ [0, π], tan⁻¹ (−π/2, π/2)।

> cos⁻¹(−x) = π − cos⁻¹x, sin⁻¹(−x) = −sin⁻¹x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\tan^{-1}\sqrt{3}$ এর মুখ্য মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{4\\pi}{3}$"},{"key":"b","text":"$\\frac{\\pi}{6}$"},{"key":"c","text":"$\\frac{\\pi}{3}$"},{"key":"d","text":"$\\frac{2\\pi}{3}$"}]$j$::jsonb, 'engine:HM2.7.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 1) and not exists (select 1 from questions x where x.body = $j$$\tan^{-1}\sqrt{3}$ এর মুখ্য মান কত?$j$ and x.source_note = 'engine:HM2.7.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$মুখ্য মানের ব্যবধিতে কোণটি খোঁজো।
= $\frac{\pi}{3}$।

অন্যগুলো কেন নয়:
- **ক:** বিশেষ কোণের মান মিলাও।
- **খ:** মুখ্য মানের ব্যবধি দেখো: sin⁻¹ [−π/2, π/2], cos⁻¹ [0, π], tan⁻¹ (−π/2, π/2)।
- **ঘ:** ঋণাত্মক মানের ক্ষেত্রে ব্যবধি মেনে চলো।

> cos⁻¹(−x) = π − cos⁻¹x, sin⁻¹(−x) = −sin⁻¹x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\tan^{-1}(-1)$ এর মুখ্য মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$-\\frac{\\pi}{4}$"},{"key":"b","text":"$\\frac{\\pi}{4}$"},{"key":"c","text":"$-\\frac{3\\pi}{4}$"},{"key":"d","text":"$\\frac{3\\pi}{4}$"}]$j$::jsonb, 'engine:HM2.7.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 1) and not exists (select 1 from questions x where x.body = $j$$\tan^{-1}(-1)$ এর মুখ্য মান কত?$j$ and x.source_note = 'engine:HM2.7.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$মুখ্য মানের ব্যবধিতে কোণটি খোঁজো।
= $-\frac{\pi}{4}$।

অন্যগুলো কেন নয়:
- **খ:** বিশেষ কোণের মান মিলাও।
- **গ:** ঋণাত্মক মানের ক্ষেত্রে ব্যবধি মেনে চলো।
- **ঘ:** মুখ্য মানের ব্যবধি দেখো: sin⁻¹ [−π/2, π/2], cos⁻¹ [0, π], tan⁻¹ (−π/2, π/2)।

> cos⁻¹(−x) = π − cos⁻¹x, sin⁻¹(−x) = −sin⁻¹x।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.7.2.t001', pg_temp.tid('hmath2', 7, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.7.2.t001","topic":2,"level":2,"vars":{"z":{"set":[1]}},"contexts":[{"e":"\\tan^{-1}\\frac{1}{2} + \\tan^{-1}\\frac{1}{3}","v":"\\frac{\\pi}{4}","w1":"\\frac{\\pi}{3}","w2":"\\frac{\\pi}{6}","w3":"\\tan^{-1}\\frac{5}{6}"},{"e":"\\sin^{-1} x + \\cos^{-1} x","v":"\\frac{\\pi}{2}","w1":"\\pi","w2":"0","w3":"\\frac{\\pi}{4}"},{"e":"\\tan^{-1} 2 + \\tan^{-1} 3","v":"\\frac{3\\pi}{4}","w1":"-\\frac{\\pi}{4}","w2":"\\frac{\\pi}{4}","w3":"\\tan^{-1} 5"},{"e":"2\\tan^{-1}\\frac{1}{3}","v":"\\tan^{-1}\\frac{3}{4}","w1":"\\tan^{-1}\\frac{2}{3}","w2":"\\tan^{-1}\\frac{1}{9}","w3":"\\tan^{-1}\\frac{4}{3}"},{"e":"\\tan^{-1} x + \\cot^{-1} x","v":"\\frac{\\pi}{2}","w1":"\\pi","w2":"0","w3":"\\frac{\\pi}{4}"}],"variants":[{"stems":["${e}$ এর মান কত?"],"answer_text":"${v}$","distractors":[{"text":"${w1}$","why":"tan⁻¹a + tan⁻¹b = tan⁻¹((a + b)/(1 − ab)) (ab < 1)।"},{"text":"${w2}$","why":"ab > 1 হলে π যোগ করতে হয়।"},{"text":"${w3}$","why":"সূত্রের হর 1 − ab।"}],"solution":["বিপরীত ত্রিকোণমিতিক সূত্র প্রয়োগ।","= ${v}$।"]}],"concept":["2tan⁻¹x = tan⁻¹(2x/(1 − x²)) (|x| < 1)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\tan^{-1}\frac{1}{2} + \tan^{-1}\frac{1}{3}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{\\pi}{3}$"},{"key":"b","text":"$\\frac{\\pi}{6}$"},{"key":"c","text":"$\\frac{\\pi}{4}$"},{"key":"d","text":"$\\tan^{-1}\\frac{5}{6}$"}]$j$::jsonb, 'engine:HM2.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 2) and not exists (select 1 from questions x where x.body = $j$$\tan^{-1}\frac{1}{2} + \tan^{-1}\frac{1}{3}$ এর মান কত?$j$ and x.source_note = 'engine:HM2.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$বিপরীত ত্রিকোণমিতিক সূত্র প্রয়োগ।
= $\frac{\pi}{4}$।

অন্যগুলো কেন নয়:
- **ক:** tan⁻¹a + tan⁻¹b = tan⁻¹((a + b)/(1 − ab)) (ab < 1)।
- **খ:** ab > 1 হলে π যোগ করতে হয়।
- **ঘ:** সূত্রের হর 1 − ab।

> 2tan⁻¹x = tan⁻¹(2x/(1 − x²)) (|x| < 1)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin^{-1} x + \cos^{-1} x$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{\\pi}{2}$"},{"key":"b","text":"$\\pi$"},{"key":"c","text":"$\\frac{\\pi}{4}$"},{"key":"d","text":"$0$"}]$j$::jsonb, 'engine:HM2.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 2) and not exists (select 1 from questions x where x.body = $j$$\sin^{-1} x + \cos^{-1} x$ এর মান কত?$j$ and x.source_note = 'engine:HM2.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$বিপরীত ত্রিকোণমিতিক সূত্র প্রয়োগ।
= $\frac{\pi}{2}$।

অন্যগুলো কেন নয়:
- **খ:** tan⁻¹a + tan⁻¹b = tan⁻¹((a + b)/(1 − ab)) (ab < 1)।
- **গ:** সূত্রের হর 1 − ab।
- **ঘ:** ab > 1 হলে π যোগ করতে হয়।

> 2tan⁻¹x = tan⁻¹(2x/(1 − x²)) (|x| < 1)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$2\tan^{-1}\frac{1}{3}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\tan^{-1}\\frac{4}{3}$"},{"key":"b","text":"$\\tan^{-1}\\frac{3}{4}$"},{"key":"c","text":"$\\tan^{-1}\\frac{1}{9}$"},{"key":"d","text":"$\\tan^{-1}\\frac{2}{3}$"}]$j$::jsonb, 'engine:HM2.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 2) and not exists (select 1 from questions x where x.body = $j$$2\tan^{-1}\frac{1}{3}$ এর মান কত?$j$ and x.source_note = 'engine:HM2.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$বিপরীত ত্রিকোণমিতিক সূত্র প্রয়োগ।
= $\tan^{-1}\frac{3}{4}$।

অন্যগুলো কেন নয়:
- **ক:** সূত্রের হর 1 − ab।
- **গ:** ab > 1 হলে π যোগ করতে হয়।
- **ঘ:** tan⁻¹a + tan⁻¹b = tan⁻¹((a + b)/(1 − ab)) (ab < 1)।

> 2tan⁻¹x = tan⁻¹(2x/(1 − x²)) (|x| < 1)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\tan^{-1} x + \cot^{-1} x$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$0$"},{"key":"b","text":"$\\frac{\\pi}{4}$"},{"key":"c","text":"$\\frac{\\pi}{2}$"},{"key":"d","text":"$\\pi$"}]$j$::jsonb, 'engine:HM2.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 2) and not exists (select 1 from questions x where x.body = $j$$\tan^{-1} x + \cot^{-1} x$ এর মান কত?$j$ and x.source_note = 'engine:HM2.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$বিপরীত ত্রিকোণমিতিক সূত্র প্রয়োগ।
= $\frac{\pi}{2}$।

অন্যগুলো কেন নয়:
- **ক:** ab > 1 হলে π যোগ করতে হয়।
- **খ:** সূত্রের হর 1 − ab।
- **ঘ:** tan⁻¹a + tan⁻¹b = tan⁻¹((a + b)/(1 − ab)) (ab < 1)।

> 2tan⁻¹x = tan⁻¹(2x/(1 − x²)) (|x| < 1)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\tan^{-1} 2 + \tan^{-1} 3$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\tan^{-1} 5$"},{"key":"b","text":"$\\frac{3\\pi}{4}$"},{"key":"c","text":"$-\\frac{\\pi}{4}$"},{"key":"d","text":"$\\frac{\\pi}{4}$"}]$j$::jsonb, 'engine:HM2.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 2) and not exists (select 1 from questions x where x.body = $j$$\tan^{-1} 2 + \tan^{-1} 3$ এর মান কত?$j$ and x.source_note = 'engine:HM2.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$বিপরীত ত্রিকোণমিতিক সূত্র প্রয়োগ।
= $\frac{3\pi}{4}$।

অন্যগুলো কেন নয়:
- **ক:** সূত্রের হর 1 − ab।
- **গ:** tan⁻¹a + tan⁻¹b = tan⁻¹((a + b)/(1 − ab)) (ab < 1)।
- **ঘ:** ab > 1 হলে π যোগ করতে হয়।

> 2tan⁻¹x = tan⁻¹(2x/(1 − x²)) (|x| < 1)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\tan^{-1}\frac{1}{2} + \tan^{-1}\frac{1}{3}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{\\pi}{4}$"},{"key":"b","text":"$\\frac{\\pi}{3}$"},{"key":"c","text":"$\\tan^{-1}\\frac{5}{6}$"},{"key":"d","text":"$\\frac{\\pi}{6}$"}]$j$::jsonb, 'engine:HM2.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 2) and not exists (select 1 from questions x where x.body = $j$$\tan^{-1}\frac{1}{2} + \tan^{-1}\frac{1}{3}$ এর মান কত?$j$ and x.source_note = 'engine:HM2.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$বিপরীত ত্রিকোণমিতিক সূত্র প্রয়োগ।
= $\frac{\pi}{4}$।

অন্যগুলো কেন নয়:
- **খ:** tan⁻¹a + tan⁻¹b = tan⁻¹((a + b)/(1 − ab)) (ab < 1)।
- **গ:** সূত্রের হর 1 − ab।
- **ঘ:** ab > 1 হলে π যোগ করতে হয়।

> 2tan⁻¹x = tan⁻¹(2x/(1 − x²)) (|x| < 1)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin^{-1} x + \cos^{-1} x$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$0$"},{"key":"b","text":"$\\frac{\\pi}{2}$"},{"key":"c","text":"$\\frac{\\pi}{4}$"},{"key":"d","text":"$\\pi$"}]$j$::jsonb, 'engine:HM2.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 2) and not exists (select 1 from questions x where x.body = $j$$\sin^{-1} x + \cos^{-1} x$ এর মান কত?$j$ and x.source_note = 'engine:HM2.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$বিপরীত ত্রিকোণমিতিক সূত্র প্রয়োগ।
= $\frac{\pi}{2}$।

অন্যগুলো কেন নয়:
- **ক:** ab > 1 হলে π যোগ করতে হয়।
- **গ:** সূত্রের হর 1 − ab।
- **ঘ:** tan⁻¹a + tan⁻¹b = tan⁻¹((a + b)/(1 − ab)) (ab < 1)।

> 2tan⁻¹x = tan⁻¹(2x/(1 − x²)) (|x| < 1)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin^{-1} x + \cos^{-1} x$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$0$"},{"key":"b","text":"$\\frac{\\pi}{4}$"},{"key":"c","text":"$\\pi$"},{"key":"d","text":"$\\frac{\\pi}{2}$"}]$j$::jsonb, 'engine:HM2.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 2) and not exists (select 1 from questions x where x.body = $j$$\sin^{-1} x + \cos^{-1} x$ এর মান কত?$j$ and x.source_note = 'engine:HM2.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$বিপরীত ত্রিকোণমিতিক সূত্র প্রয়োগ।
= $\frac{\pi}{2}$।

অন্যগুলো কেন নয়:
- **ক:** ab > 1 হলে π যোগ করতে হয়।
- **খ:** সূত্রের হর 1 − ab।
- **গ:** tan⁻¹a + tan⁻¹b = tan⁻¹((a + b)/(1 − ab)) (ab < 1)।

> 2tan⁻¹x = tan⁻¹(2x/(1 − x²)) (|x| < 1)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin^{-1} x + \cos^{-1} x$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{\\pi}{2}$"},{"key":"b","text":"$0$"},{"key":"c","text":"$\\frac{\\pi}{4}$"},{"key":"d","text":"$\\pi$"}]$j$::jsonb, 'engine:HM2.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 2) and not exists (select 1 from questions x where x.body = $j$$\sin^{-1} x + \cos^{-1} x$ এর মান কত?$j$ and x.source_note = 'engine:HM2.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$বিপরীত ত্রিকোণমিতিক সূত্র প্রয়োগ।
= $\frac{\pi}{2}$।

অন্যগুলো কেন নয়:
- **খ:** ab > 1 হলে π যোগ করতে হয়।
- **গ:** সূত্রের হর 1 − ab।
- **ঘ:** tan⁻¹a + tan⁻¹b = tan⁻¹((a + b)/(1 − ab)) (ab < 1)।

> 2tan⁻¹x = tan⁻¹(2x/(1 − x²)) (|x| < 1)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin^{-1} x + \cos^{-1} x$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{\\pi}{4}$"},{"key":"b","text":"$\\frac{\\pi}{2}$"},{"key":"c","text":"$0$"},{"key":"d","text":"$\\pi$"}]$j$::jsonb, 'engine:HM2.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 2) and not exists (select 1 from questions x where x.body = $j$$\sin^{-1} x + \cos^{-1} x$ এর মান কত?$j$ and x.source_note = 'engine:HM2.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$বিপরীত ত্রিকোণমিতিক সূত্র প্রয়োগ।
= $\frac{\pi}{2}$।

অন্যগুলো কেন নয়:
- **ক:** সূত্রের হর 1 − ab।
- **গ:** ab > 1 হলে π যোগ করতে হয়।
- **ঘ:** tan⁻¹a + tan⁻¹b = tan⁻¹((a + b)/(1 − ab)) (ab < 1)।

> 2tan⁻¹x = tan⁻¹(2x/(1 − x²)) (|x| < 1)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.7.3.t001', pg_temp.tid('hmath2', 7, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.7.3.t001","topic":3,"level":2,"vars":{"z":{"set":[1]}},"contexts":[{"e":"\\sin\\theta = \\frac{1}{2}","v":"n\\pi + (-1)^n\\frac{\\pi}{6}","w1":"2n\\pi \\pm \\frac{\\pi}{6}","w2":"n\\pi + \\frac{\\pi}{6}","w3":"n\\pi \\pm \\frac{\\pi}{3}"},{"e":"\\cos\\theta = \\frac{1}{2}","v":"2n\\pi \\pm \\frac{\\pi}{3}","w1":"n\\pi + (-1)^n\\frac{\\pi}{3}","w2":"n\\pi + \\frac{\\pi}{3}","w3":"2n\\pi \\pm \\frac{\\pi}{6}"},{"e":"\\tan\\theta = 1","v":"n\\pi + \\frac{\\pi}{4}","w1":"2n\\pi + \\frac{\\pi}{4}","w2":"n\\pi \\pm \\frac{\\pi}{4}","w3":"n\\pi + (-1)^n\\frac{\\pi}{4}"},{"e":"\\sin\\theta = 0","v":"n\\pi","w1":"(2n + 1)\\frac{\\pi}{2}","w2":"2n\\pi","w3":"\\frac{n\\pi}{2}"},{"e":"\\cos\\theta = 0","v":"(2n + 1)\\frac{\\pi}{2}","w1":"n\\pi","w2":"2n\\pi","w3":"n\\pi + \\frac{\\pi}{4}"}],"variants":[{"stems":["${e}$ সমীকরণের সাধারণ সমাধান কোনটি? (n ∈ ℤ)"],"answer_text":"$\\theta = {v}$","distractors":[{"text":"$\\theta = {w1}$","why":"sin এর সাধারণ সমাধান nπ + (−1)ⁿα, cos এর 2nπ ± α, tan এর nπ + α।"},{"text":"$\\theta = {w2}$","why":"সব সমাধান ধরা পড়ছে কি না দেখো।"},{"text":"$\\theta = {w3}$","why":"মুখ্য কোণ α আবার দেখো।"}],"solution":["উপযুক্ত সাধারণ সমাধানের সূত্র প্রয়োগ।","θ = ${v}$।"]}],"concept":["sinθ = sinα ⇒ θ = nπ + (−1)ⁿα; cosθ = cosα ⇒ θ = 2nπ ± α; tanθ = tanα ⇒ θ = nπ + α।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\cos\theta = 0$ সমীকরণের সাধারণ সমাধান কোনটি? (n ∈ ℤ)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\theta = n\\pi + \\frac{\\pi}{4}$"},{"key":"b","text":"$\\theta = (2n + 1)\\frac{\\pi}{2}$"},{"key":"c","text":"$\\theta = 2n\\pi$"},{"key":"d","text":"$\\theta = n\\pi$"}]$j$::jsonb, 'engine:HM2.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 3) and not exists (select 1 from questions x where x.body = $j$$\cos\theta = 0$ সমীকরণের সাধারণ সমাধান কোনটি? (n ∈ ℤ)$j$ and x.source_note = 'engine:HM2.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$উপযুক্ত সাধারণ সমাধানের সূত্র প্রয়োগ।
θ = $(2n + 1)\frac{\pi}{2}$।

অন্যগুলো কেন নয়:
- **ক:** মুখ্য কোণ α আবার দেখো।
- **গ:** সব সমাধান ধরা পড়ছে কি না দেখো।
- **ঘ:** sin এর সাধারণ সমাধান nπ + (−1)ⁿα, cos এর 2nπ ± α, tan এর nπ + α।

> sinθ = sinα ⇒ θ = nπ + (−1)ⁿα; cosθ = cosα ⇒ θ = 2nπ ± α; tanθ = tanα ⇒ θ = nπ + α।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin\theta = 0$ সমীকরণের সাধারণ সমাধান কোনটি? (n ∈ ℤ)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\theta = n\\pi$"},{"key":"b","text":"$\\theta = 2n\\pi$"},{"key":"c","text":"$\\theta = \\frac{n\\pi}{2}$"},{"key":"d","text":"$\\theta = (2n + 1)\\frac{\\pi}{2}$"}]$j$::jsonb, 'engine:HM2.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 3) and not exists (select 1 from questions x where x.body = $j$$\sin\theta = 0$ সমীকরণের সাধারণ সমাধান কোনটি? (n ∈ ℤ)$j$ and x.source_note = 'engine:HM2.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$উপযুক্ত সাধারণ সমাধানের সূত্র প্রয়োগ।
θ = $n\pi$।

অন্যগুলো কেন নয়:
- **খ:** সব সমাধান ধরা পড়ছে কি না দেখো।
- **গ:** মুখ্য কোণ α আবার দেখো।
- **ঘ:** sin এর সাধারণ সমাধান nπ + (−1)ⁿα, cos এর 2nπ ± α, tan এর nπ + α।

> sinθ = sinα ⇒ θ = nπ + (−1)ⁿα; cosθ = cosα ⇒ θ = 2nπ ± α; tanθ = tanα ⇒ θ = nπ + α।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\cos\theta = 0$ সমীকরণের সাধারণ সমাধান কোনটি? (n ∈ ℤ)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\theta = (2n + 1)\\frac{\\pi}{2}$"},{"key":"b","text":"$\\theta = 2n\\pi$"},{"key":"c","text":"$\\theta = n\\pi + \\frac{\\pi}{4}$"},{"key":"d","text":"$\\theta = n\\pi$"}]$j$::jsonb, 'engine:HM2.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 3) and not exists (select 1 from questions x where x.body = $j$$\cos\theta = 0$ সমীকরণের সাধারণ সমাধান কোনটি? (n ∈ ℤ)$j$ and x.source_note = 'engine:HM2.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$উপযুক্ত সাধারণ সমাধানের সূত্র প্রয়োগ।
θ = $(2n + 1)\frac{\pi}{2}$।

অন্যগুলো কেন নয়:
- **খ:** সব সমাধান ধরা পড়ছে কি না দেখো।
- **গ:** মুখ্য কোণ α আবার দেখো।
- **ঘ:** sin এর সাধারণ সমাধান nπ + (−1)ⁿα, cos এর 2nπ ± α, tan এর nπ + α।

> sinθ = sinα ⇒ θ = nπ + (−1)ⁿα; cosθ = cosα ⇒ θ = 2nπ ± α; tanθ = tanα ⇒ θ = nπ + α।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin\theta = 0$ সমীকরণের সাধারণ সমাধান কোনটি? (n ∈ ℤ)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\theta = n\\pi$"},{"key":"b","text":"$\\theta = 2n\\pi$"},{"key":"c","text":"$\\theta = (2n + 1)\\frac{\\pi}{2}$"},{"key":"d","text":"$\\theta = \\frac{n\\pi}{2}$"}]$j$::jsonb, 'engine:HM2.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 3) and not exists (select 1 from questions x where x.body = $j$$\sin\theta = 0$ সমীকরণের সাধারণ সমাধান কোনটি? (n ∈ ℤ)$j$ and x.source_note = 'engine:HM2.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$উপযুক্ত সাধারণ সমাধানের সূত্র প্রয়োগ।
θ = $n\pi$।

অন্যগুলো কেন নয়:
- **খ:** সব সমাধান ধরা পড়ছে কি না দেখো।
- **গ:** sin এর সাধারণ সমাধান nπ + (−1)ⁿα, cos এর 2nπ ± α, tan এর nπ + α।
- **ঘ:** মুখ্য কোণ α আবার দেখো।

> sinθ = sinα ⇒ θ = nπ + (−1)ⁿα; cosθ = cosα ⇒ θ = 2nπ ± α; tanθ = tanα ⇒ θ = nπ + α।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\cos\theta = \frac{1}{2}$ সমীকরণের সাধারণ সমাধান কোনটি? (n ∈ ℤ)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\theta = n\\pi + \\frac{\\pi}{3}$"},{"key":"b","text":"$\\theta = n\\pi + (-1)^n\\frac{\\pi}{3}$"},{"key":"c","text":"$\\theta = 2n\\pi \\pm \\frac{\\pi}{3}$"},{"key":"d","text":"$\\theta = 2n\\pi \\pm \\frac{\\pi}{6}$"}]$j$::jsonb, 'engine:HM2.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 3) and not exists (select 1 from questions x where x.body = $j$$\cos\theta = \frac{1}{2}$ সমীকরণের সাধারণ সমাধান কোনটি? (n ∈ ℤ)$j$ and x.source_note = 'engine:HM2.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$উপযুক্ত সাধারণ সমাধানের সূত্র প্রয়োগ।
θ = $2n\pi \pm \frac{\pi}{3}$।

অন্যগুলো কেন নয়:
- **ক:** সব সমাধান ধরা পড়ছে কি না দেখো।
- **খ:** sin এর সাধারণ সমাধান nπ + (−1)ⁿα, cos এর 2nπ ± α, tan এর nπ + α।
- **ঘ:** মুখ্য কোণ α আবার দেখো।

> sinθ = sinα ⇒ θ = nπ + (−1)ⁿα; cosθ = cosα ⇒ θ = 2nπ ± α; tanθ = tanα ⇒ θ = nπ + α।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin\theta = \frac{1}{2}$ সমীকরণের সাধারণ সমাধান কোনটি? (n ∈ ℤ)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\theta = n\\pi + \\frac{\\pi}{6}$"},{"key":"b","text":"$\\theta = 2n\\pi \\pm \\frac{\\pi}{6}$"},{"key":"c","text":"$\\theta = n\\pi \\pm \\frac{\\pi}{3}$"},{"key":"d","text":"$\\theta = n\\pi + (-1)^n\\frac{\\pi}{6}$"}]$j$::jsonb, 'engine:HM2.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 3) and not exists (select 1 from questions x where x.body = $j$$\sin\theta = \frac{1}{2}$ সমীকরণের সাধারণ সমাধান কোনটি? (n ∈ ℤ)$j$ and x.source_note = 'engine:HM2.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$উপযুক্ত সাধারণ সমাধানের সূত্র প্রয়োগ।
θ = $n\pi + (-1)^n\frac{\pi}{6}$।

অন্যগুলো কেন নয়:
- **ক:** সব সমাধান ধরা পড়ছে কি না দেখো।
- **খ:** sin এর সাধারণ সমাধান nπ + (−1)ⁿα, cos এর 2nπ ± α, tan এর nπ + α।
- **গ:** মুখ্য কোণ α আবার দেখো।

> sinθ = sinα ⇒ θ = nπ + (−1)ⁿα; cosθ = cosα ⇒ θ = 2nπ ± α; tanθ = tanα ⇒ θ = nπ + α।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin\theta = 0$ সমীকরণের সাধারণ সমাধান কোনটি? (n ∈ ℤ)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\theta = 2n\\pi$"},{"key":"b","text":"$\\theta = n\\pi$"},{"key":"c","text":"$\\theta = \\frac{n\\pi}{2}$"},{"key":"d","text":"$\\theta = (2n + 1)\\frac{\\pi}{2}$"}]$j$::jsonb, 'engine:HM2.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 3) and not exists (select 1 from questions x where x.body = $j$$\sin\theta = 0$ সমীকরণের সাধারণ সমাধান কোনটি? (n ∈ ℤ)$j$ and x.source_note = 'engine:HM2.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$উপযুক্ত সাধারণ সমাধানের সূত্র প্রয়োগ।
θ = $n\pi$।

অন্যগুলো কেন নয়:
- **ক:** সব সমাধান ধরা পড়ছে কি না দেখো।
- **গ:** মুখ্য কোণ α আবার দেখো।
- **ঘ:** sin এর সাধারণ সমাধান nπ + (−1)ⁿα, cos এর 2nπ ± α, tan এর nπ + α।

> sinθ = sinα ⇒ θ = nπ + (−1)ⁿα; cosθ = cosα ⇒ θ = 2nπ ± α; tanθ = tanα ⇒ θ = nπ + α।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\cos\theta = \frac{1}{2}$ সমীকরণের সাধারণ সমাধান কোনটি? (n ∈ ℤ)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\theta = n\\pi + \\frac{\\pi}{3}$"},{"key":"b","text":"$\\theta = 2n\\pi \\pm \\frac{\\pi}{6}$"},{"key":"c","text":"$\\theta = n\\pi + (-1)^n\\frac{\\pi}{3}$"},{"key":"d","text":"$\\theta = 2n\\pi \\pm \\frac{\\pi}{3}$"}]$j$::jsonb, 'engine:HM2.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 3) and not exists (select 1 from questions x where x.body = $j$$\cos\theta = \frac{1}{2}$ সমীকরণের সাধারণ সমাধান কোনটি? (n ∈ ℤ)$j$ and x.source_note = 'engine:HM2.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$উপযুক্ত সাধারণ সমাধানের সূত্র প্রয়োগ।
θ = $2n\pi \pm \frac{\pi}{3}$।

অন্যগুলো কেন নয়:
- **ক:** সব সমাধান ধরা পড়ছে কি না দেখো।
- **খ:** মুখ্য কোণ α আবার দেখো।
- **গ:** sin এর সাধারণ সমাধান nπ + (−1)ⁿα, cos এর 2nπ ± α, tan এর nπ + α।

> sinθ = sinα ⇒ θ = nπ + (−1)ⁿα; cosθ = cosα ⇒ θ = 2nπ ± α; tanθ = tanα ⇒ θ = nπ + α।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin\theta = \frac{1}{2}$ সমীকরণের সাধারণ সমাধান কোনটি? (n ∈ ℤ)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\theta = n\\pi \\pm \\frac{\\pi}{3}$"},{"key":"b","text":"$\\theta = 2n\\pi \\pm \\frac{\\pi}{6}$"},{"key":"c","text":"$\\theta = n\\pi + \\frac{\\pi}{6}$"},{"key":"d","text":"$\\theta = n\\pi + (-1)^n\\frac{\\pi}{6}$"}]$j$::jsonb, 'engine:HM2.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 3) and not exists (select 1 from questions x where x.body = $j$$\sin\theta = \frac{1}{2}$ সমীকরণের সাধারণ সমাধান কোনটি? (n ∈ ℤ)$j$ and x.source_note = 'engine:HM2.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$উপযুক্ত সাধারণ সমাধানের সূত্র প্রয়োগ।
θ = $n\pi + (-1)^n\frac{\pi}{6}$।

অন্যগুলো কেন নয়:
- **ক:** মুখ্য কোণ α আবার দেখো।
- **খ:** sin এর সাধারণ সমাধান nπ + (−1)ⁿα, cos এর 2nπ ± α, tan এর nπ + α।
- **গ:** সব সমাধান ধরা পড়ছে কি না দেখো।

> sinθ = sinα ⇒ θ = nπ + (−1)ⁿα; cosθ = cosα ⇒ θ = 2nπ ± α; tanθ = tanα ⇒ θ = nπ + α।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin\theta = \frac{1}{2}$ সমীকরণের সাধারণ সমাধান কোনটি? (n ∈ ℤ)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\theta = n\\pi + (-1)^n\\frac{\\pi}{6}$"},{"key":"b","text":"$\\theta = n\\pi + \\frac{\\pi}{6}$"},{"key":"c","text":"$\\theta = n\\pi \\pm \\frac{\\pi}{3}$"},{"key":"d","text":"$\\theta = 2n\\pi \\pm \\frac{\\pi}{6}$"}]$j$::jsonb, 'engine:HM2.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 3) and not exists (select 1 from questions x where x.body = $j$$\sin\theta = \frac{1}{2}$ সমীকরণের সাধারণ সমাধান কোনটি? (n ∈ ℤ)$j$ and x.source_note = 'engine:HM2.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$উপযুক্ত সাধারণ সমাধানের সূত্র প্রয়োগ।
θ = $n\pi + (-1)^n\frac{\pi}{6}$।

অন্যগুলো কেন নয়:
- **খ:** সব সমাধান ধরা পড়ছে কি না দেখো।
- **গ:** মুখ্য কোণ α আবার দেখো।
- **ঘ:** sin এর সাধারণ সমাধান nπ + (−1)ⁿα, cos এর 2nπ ± α, tan এর nπ + α।

> sinθ = sinα ⇒ θ = nπ + (−1)ⁿα; cosθ = cosα ⇒ θ = 2nπ ± α; tanθ = tanα ⇒ θ = nπ + α।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.7.4.t001', pg_temp.tid('hmath2', 7, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.7.4.t001","topic":4,"level":2,"vars":{"k":{"set":[1,2,3]}},"variants":[{"stems":["0 ≤ θ ≤ 2π ব্যবধিতে $\\sin {k}\\theta = 0$ সমীকরণের কতটি সমাধান আছে? (k = {k})"],"answer":"2*k+1","format":"int","positive":true,"distractors":[{"expr":"2*k","why":"প্রান্তবিন্দু 0 ও 2π দুটোই অন্তর্ভুক্ত।"},{"expr":"k+1","why":"kθ = nπ → θ = nπ/k।"},{"expr":"2*k-1","why":"প্রান্তবিন্দু গুনো।"}],"solution":["kθ = nπ → θ = nπ/{k}, 0 ≤ θ ≤ 2π → n = 0, 1, …, {=2*k}।","সমাধান সংখ্যা = {=2*k+1}।"]}],"concept":["ব্যবধি বদ্ধ হলে প্রান্তবিন্দু গোনো।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 ≤ θ ≤ 2π ব্যবধিতে $\sin 3\theta = 0$ সমীকরণের কতটি সমাধান আছে? (k = 3)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"7"},{"key":"c","text":"5"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM2.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 4) and not exists (select 1 from questions x where x.body = $j$0 ≤ θ ≤ 2π ব্যবধিতে $\sin 3\theta = 0$ সমীকরণের কতটি সমাধান আছে? (k = 3)$j$ and x.source_note = 'engine:HM2.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$kθ = nπ → θ = nπ/3, 0 ≤ θ ≤ 2π → n = 0, 1, …, 6।
সমাধান সংখ্যা = 7।

অন্যগুলো কেন নয়:
- **ক:** kθ = nπ → θ = nπ/k।
- **গ:** প্রান্তবিন্দু গুনো।
- **ঘ:** প্রান্তবিন্দু 0 ও 2π দুটোই অন্তর্ভুক্ত।

> ব্যবধি বদ্ধ হলে প্রান্তবিন্দু গোনো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 ≤ θ ≤ 2π ব্যবধিতে $\sin 2\theta = 0$ সমীকরণের কতটি সমাধান আছে? (k = 2)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"10"},{"key":"c","text":"5"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM2.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 4) and not exists (select 1 from questions x where x.body = $j$0 ≤ θ ≤ 2π ব্যবধিতে $\sin 2\theta = 0$ সমীকরণের কতটি সমাধান আছে? (k = 2)$j$ and x.source_note = 'engine:HM2.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$kθ = nπ → θ = nπ/2, 0 ≤ θ ≤ 2π → n = 0, 1, …, 4।
সমাধান সংখ্যা = 5।

অন্যগুলো কেন নয়:
- **ক:** kθ = nπ → θ = nπ/k।
- **খ:** A common slip value — recheck each step.
- **ঘ:** প্রান্তবিন্দু 0 ও 2π দুটোই অন্তর্ভুক্ত।

> ব্যবধি বদ্ধ হলে প্রান্তবিন্দু গোনো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 ≤ θ ≤ 2π ব্যবধিতে $\sin 1\theta = 0$ সমীকরণের কতটি সমাধান আছে? (k = 1)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"2"},{"key":"c","text":"6"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM2.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 4) and not exists (select 1 from questions x where x.body = $j$0 ≤ θ ≤ 2π ব্যবধিতে $\sin 1\theta = 0$ সমীকরণের কতটি সমাধান আছে? (k = 1)$j$ and x.source_note = 'engine:HM2.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$kθ = nπ → θ = nπ/1, 0 ≤ θ ≤ 2π → n = 0, 1, …, 2।
সমাধান সংখ্যা = 3।

অন্যগুলো কেন নয়:
- **খ:** প্রান্তবিন্দু 0 ও 2π দুটোই অন্তর্ভুক্ত।
- **গ:** A common slip value — recheck each step.
- **ঘ:** প্রান্তবিন্দু গুনো।

> ব্যবধি বদ্ধ হলে প্রান্তবিন্দু গোনো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 ≤ θ ≤ 2π ব্যবধিতে $\sin 2\theta = 0$ সমীকরণের কতটি সমাধান আছে? (k = 2)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"3"},{"key":"c","text":"10"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM2.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 4) and not exists (select 1 from questions x where x.body = $j$0 ≤ θ ≤ 2π ব্যবধিতে $\sin 2\theta = 0$ সমীকরণের কতটি সমাধান আছে? (k = 2)$j$ and x.source_note = 'engine:HM2.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$kθ = nπ → θ = nπ/2, 0 ≤ θ ≤ 2π → n = 0, 1, …, 4।
সমাধান সংখ্যা = 5।

অন্যগুলো কেন নয়:
- **খ:** kθ = nπ → θ = nπ/k।
- **গ:** A common slip value — recheck each step.
- **ঘ:** প্রান্তবিন্দু 0 ও 2π দুটোই অন্তর্ভুক্ত।

> ব্যবধি বদ্ধ হলে প্রান্তবিন্দু গোনো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 ≤ θ ≤ 2π ব্যবধিতে $\sin 1\theta = 0$ সমীকরণের কতটি সমাধান আছে? (k = 1)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"3"},{"key":"c","text":"1"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM2.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 4) and not exists (select 1 from questions x where x.body = $j$0 ≤ θ ≤ 2π ব্যবধিতে $\sin 1\theta = 0$ সমীকরণের কতটি সমাধান আছে? (k = 1)$j$ and x.source_note = 'engine:HM2.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$kθ = nπ → θ = nπ/1, 0 ≤ θ ≤ 2π → n = 0, 1, …, 2।
সমাধান সংখ্যা = 3।

অন্যগুলো কেন নয়:
- **ক:** প্রান্তবিন্দু 0 ও 2π দুটোই অন্তর্ভুক্ত।
- **গ:** প্রান্তবিন্দু গুনো।
- **ঘ:** A common slip value — recheck each step.

> ব্যবধি বদ্ধ হলে প্রান্তবিন্দু গোনো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 ≤ θ ≤ 2π ব্যবধিতে $\sin 3\theta = 0$ সমীকরণের কতটি সমাধান আছে? (k = 3)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"4"},{"key":"c","text":"7"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM2.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 4) and not exists (select 1 from questions x where x.body = $j$0 ≤ θ ≤ 2π ব্যবধিতে $\sin 3\theta = 0$ সমীকরণের কতটি সমাধান আছে? (k = 3)$j$ and x.source_note = 'engine:HM2.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$kθ = nπ → θ = nπ/3, 0 ≤ θ ≤ 2π → n = 0, 1, …, 6।
সমাধান সংখ্যা = 7।

অন্যগুলো কেন নয়:
- **ক:** প্রান্তবিন্দু 0 ও 2π দুটোই অন্তর্ভুক্ত।
- **খ:** kθ = nπ → θ = nπ/k।
- **ঘ:** প্রান্তবিন্দু গুনো।

> ব্যবধি বদ্ধ হলে প্রান্তবিন্দু গোনো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 ≤ θ ≤ 2π ব্যবধিতে $\sin 1\theta = 0$ সমীকরণের কতটি সমাধান আছে? (k = 1)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"2"},{"key":"c","text":"1"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM2.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 4) and not exists (select 1 from questions x where x.body = $j$0 ≤ θ ≤ 2π ব্যবধিতে $\sin 1\theta = 0$ সমীকরণের কতটি সমাধান আছে? (k = 1)$j$ and x.source_note = 'engine:HM2.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$kθ = nπ → θ = nπ/1, 0 ≤ θ ≤ 2π → n = 0, 1, …, 2।
সমাধান সংখ্যা = 3।

অন্যগুলো কেন নয়:
- **খ:** প্রান্তবিন্দু 0 ও 2π দুটোই অন্তর্ভুক্ত।
- **গ:** প্রান্তবিন্দু গুনো।
- **ঘ:** A common slip value — recheck each step.

> ব্যবধি বদ্ধ হলে প্রান্তবিন্দু গোনো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 ≤ θ ≤ 2π ব্যবধিতে $\sin 2\theta = 0$ সমীকরণের কতটি সমাধান আছে? (k = 2)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"5"},{"key":"c","text":"4"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:HM2.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 4) and not exists (select 1 from questions x where x.body = $j$0 ≤ θ ≤ 2π ব্যবধিতে $\sin 2\theta = 0$ সমীকরণের কতটি সমাধান আছে? (k = 2)$j$ and x.source_note = 'engine:HM2.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$kθ = nπ → θ = nπ/2, 0 ≤ θ ≤ 2π → n = 0, 1, …, 4।
সমাধান সংখ্যা = 5।

অন্যগুলো কেন নয়:
- **ক:** kθ = nπ → θ = nπ/k।
- **গ:** প্রান্তবিন্দু 0 ও 2π দুটোই অন্তর্ভুক্ত।
- **ঘ:** A common slip value — recheck each step.

> ব্যবধি বদ্ধ হলে প্রান্তবিন্দু গোনো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 ≤ θ ≤ 2π ব্যবধিতে $\sin 1\theta = 0$ সমীকরণের কতটি সমাধান আছে? (k = 1)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"1"},{"key":"c","text":"3"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM2.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 4) and not exists (select 1 from questions x where x.body = $j$0 ≤ θ ≤ 2π ব্যবধিতে $\sin 1\theta = 0$ সমীকরণের কতটি সমাধান আছে? (k = 1)$j$ and x.source_note = 'engine:HM2.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$kθ = nπ → θ = nπ/1, 0 ≤ θ ≤ 2π → n = 0, 1, …, 2।
সমাধান সংখ্যা = 3।

অন্যগুলো কেন নয়:
- **ক:** প্রান্তবিন্দু 0 ও 2π দুটোই অন্তর্ভুক্ত।
- **খ:** প্রান্তবিন্দু গুনো।
- **ঘ:** A common slip value — recheck each step.

> ব্যবধি বদ্ধ হলে প্রান্তবিন্দু গোনো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 ≤ θ ≤ 2π ব্যবধিতে $\sin 3\theta = 0$ সমীকরণের কতটি সমাধান আছে? (k = 3)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"6"},{"key":"c","text":"7"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM2.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 4) and not exists (select 1 from questions x where x.body = $j$0 ≤ θ ≤ 2π ব্যবধিতে $\sin 3\theta = 0$ সমীকরণের কতটি সমাধান আছে? (k = 3)$j$ and x.source_note = 'engine:HM2.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$kθ = nπ → θ = nπ/3, 0 ≤ θ ≤ 2π → n = 0, 1, …, 6।
সমাধান সংখ্যা = 7।

অন্যগুলো কেন নয়:
- **ক:** প্রান্তবিন্দু গুনো।
- **খ:** প্রান্তবিন্দু 0 ও 2π দুটোই অন্তর্ভুক্ত।
- **ঘ:** kθ = nπ → θ = nπ/k।

> ব্যবধি বদ্ধ হলে প্রান্তবিন্দু গোনো।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.7.1.p001', pg_temp.tid('hmath2', 7, 1), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HM2.7.1.p001","topic":1,"level":2,"stems":{"pick_true":["বিপরীত ত্রিকোণমিতিক ফাংশন সম্পর্কে কোনটি সঠিক?"],"pick_false":["বিপরীত ত্রিকোণমিতিক ফাংশন সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"sin⁻¹x এর ডোমেন [−1, 1]।","why":"sin এর রেঞ্জ।"},{"text":"cos⁻¹x এর রেঞ্জ [0, π]।","why":"মুখ্য মান।"},{"text":"tan⁻¹x এর ডোমেন সব বাস্তব সংখ্যা।","why":"ℝ।"},{"text":"sin(sin⁻¹x) = x যখন |x| ≤ 1।","why":"সংজ্ঞা।"}],"false":[{"text":"sin⁻¹x = 1/sin x।","why":"বিপরীত ফাংশন, অন্যোন্যক নয়।"},{"text":"cos⁻¹x এর রেঞ্জ [−π/2, π/2]।","why":"[0, π]।"},{"text":"sin⁻¹(2) একটি বাস্তব সংখ্যা।","why":"ডোমেনের বাইরে।"},{"text":"sin⁻¹(sin x) = x সব x এর জন্য।","why":"শুধু [−π/2, π/2] এ।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বিপরীত ত্রিকোণমিতিক ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"tan⁻¹x এর ডোমেন সব বাস্তব সংখ্যা।"},{"key":"b","text":"sin⁻¹x এর ডোমেন [−1, 1]।"},{"key":"c","text":"sin⁻¹x = 1/sin x।"},{"key":"d","text":"sin(sin⁻¹x) = x যখন |x| ≤ 1।"}]$j$::jsonb, 'engine:HM2.7.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 1) and not exists (select 1 from questions x where x.body = $j$বিপরীত ত্রিকোণমিতিক ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.7.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: বিপরীত ফাংশন, অন্যোন্যক নয়।

অন্যগুলো কেন নয়:
- **ক:** True: ℝ।
- **খ:** True: sin এর রেঞ্জ।
- **ঘ:** True: সংজ্ঞা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বিপরীত ত্রিকোণমিতিক ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"sin⁻¹(sin x) = x সব x এর জন্য।"},{"key":"b","text":"cos⁻¹x এর রেঞ্জ [0, π]।"},{"key":"c","text":"sin⁻¹x এর ডোমেন [−1, 1]।"},{"key":"d","text":"sin(sin⁻¹x) = x যখন |x| ≤ 1।"}]$j$::jsonb, 'engine:HM2.7.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 1) and not exists (select 1 from questions x where x.body = $j$বিপরীত ত্রিকোণমিতিক ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.7.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: শুধু [−π/2, π/2] এ।

অন্যগুলো কেন নয়:
- **খ:** True: মুখ্য মান।
- **গ:** True: sin এর রেঞ্জ।
- **ঘ:** True: সংজ্ঞা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বিপরীত ত্রিকোণমিতিক ফাংশন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"sin⁻¹(2) একটি বাস্তব সংখ্যা।"},{"key":"b","text":"cos⁻¹x এর রেঞ্জ [−π/2, π/2]।"},{"key":"c","text":"sin(sin⁻¹x) = x যখন |x| ≤ 1।"},{"key":"d","text":"sin⁻¹(sin x) = x সব x এর জন্য।"}]$j$::jsonb, 'engine:HM2.7.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 1) and not exists (select 1 from questions x where x.body = $j$বিপরীত ত্রিকোণমিতিক ফাংশন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.7.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: সংজ্ঞা।

অন্যগুলো কেন নয়:
- **ক:** False: ডোমেনের বাইরে।
- **খ:** False: [0, π]।
- **ঘ:** False: শুধু [−π/2, π/2] এ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বিপরীত ত্রিকোণমিতিক ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"tan⁻¹x এর ডোমেন সব বাস্তব সংখ্যা।"},{"key":"b","text":"sin⁻¹(sin x) = x সব x এর জন্য।"},{"key":"c","text":"sin⁻¹x এর ডোমেন [−1, 1]।"},{"key":"d","text":"sin(sin⁻¹x) = x যখন |x| ≤ 1।"}]$j$::jsonb, 'engine:HM2.7.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 1) and not exists (select 1 from questions x where x.body = $j$বিপরীত ত্রিকোণমিতিক ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.7.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: শুধু [−π/2, π/2] এ।

অন্যগুলো কেন নয়:
- **ক:** True: ℝ।
- **গ:** True: sin এর রেঞ্জ।
- **ঘ:** True: সংজ্ঞা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বিপরীত ত্রিকোণমিতিক ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"sin⁻¹(2) একটি বাস্তব সংখ্যা।"},{"key":"b","text":"cos⁻¹x এর রেঞ্জ [0, π]।"},{"key":"c","text":"tan⁻¹x এর ডোমেন সব বাস্তব সংখ্যা।"},{"key":"d","text":"sin⁻¹x এর ডোমেন [−1, 1]।"}]$j$::jsonb, 'engine:HM2.7.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 1) and not exists (select 1 from questions x where x.body = $j$বিপরীত ত্রিকোণমিতিক ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.7.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: ডোমেনের বাইরে।

অন্যগুলো কেন নয়:
- **খ:** True: মুখ্য মান।
- **গ:** True: ℝ।
- **ঘ:** True: sin এর রেঞ্জ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বিপরীত ত্রিকোণমিতিক ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"tan⁻¹x এর ডোমেন সব বাস্তব সংখ্যা।"},{"key":"b","text":"sin⁻¹(sin x) = x সব x এর জন্য।"},{"key":"c","text":"sin⁻¹x এর ডোমেন [−1, 1]।"},{"key":"d","text":"cos⁻¹x এর রেঞ্জ [0, π]।"}]$j$::jsonb, 'engine:HM2.7.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 1) and not exists (select 1 from questions x where x.body = $j$বিপরীত ত্রিকোণমিতিক ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.7.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: শুধু [−π/2, π/2] এ।

অন্যগুলো কেন নয়:
- **ক:** True: ℝ।
- **গ:** True: sin এর রেঞ্জ।
- **ঘ:** True: মুখ্য মান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বিপরীত ত্রিকোণমিতিক ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"sin⁻¹x = 1/sin x।"},{"key":"b","text":"sin⁻¹x এর ডোমেন [−1, 1]।"},{"key":"c","text":"cos⁻¹x এর রেঞ্জ [0, π]।"},{"key":"d","text":"tan⁻¹x এর ডোমেন সব বাস্তব সংখ্যা।"}]$j$::jsonb, 'engine:HM2.7.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 1) and not exists (select 1 from questions x where x.body = $j$বিপরীত ত্রিকোণমিতিক ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.7.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: বিপরীত ফাংশন, অন্যোন্যক নয়।

অন্যগুলো কেন নয়:
- **খ:** True: sin এর রেঞ্জ।
- **গ:** True: মুখ্য মান।
- **ঘ:** True: ℝ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বিপরীত ত্রিকোণমিতিক ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"sin⁻¹x এর ডোমেন [−1, 1]।"},{"key":"b","text":"sin(sin⁻¹x) = x যখন |x| ≤ 1।"},{"key":"c","text":"sin⁻¹(sin x) = x সব x এর জন্য।"},{"key":"d","text":"cos⁻¹x এর রেঞ্জ [0, π]।"}]$j$::jsonb, 'engine:HM2.7.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 1) and not exists (select 1 from questions x where x.body = $j$বিপরীত ত্রিকোণমিতিক ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.7.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: শুধু [−π/2, π/2] এ।

অন্যগুলো কেন নয়:
- **ক:** True: sin এর রেঞ্জ।
- **খ:** True: সংজ্ঞা।
- **ঘ:** True: মুখ্য মান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বিপরীত ত্রিকোণমিতিক ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"sin⁻¹x এর ডোমেন [−1, 1]।"},{"key":"b","text":"sin⁻¹(2) একটি বাস্তব সংখ্যা।"},{"key":"c","text":"sin(sin⁻¹x) = x যখন |x| ≤ 1।"},{"key":"d","text":"cos⁻¹x এর রেঞ্জ [0, π]।"}]$j$::jsonb, 'engine:HM2.7.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 1) and not exists (select 1 from questions x where x.body = $j$বিপরীত ত্রিকোণমিতিক ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.7.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: ডোমেনের বাইরে।

অন্যগুলো কেন নয়:
- **ক:** True: sin এর রেঞ্জ।
- **গ:** True: সংজ্ঞা।
- **ঘ:** True: মুখ্য মান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বিপরীত ত্রিকোণমিতিক ফাংশন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"sin⁻¹x = 1/sin x।"},{"key":"b","text":"sin⁻¹(2) একটি বাস্তব সংখ্যা।"},{"key":"c","text":"sin⁻¹(sin x) = x সব x এর জন্য।"},{"key":"d","text":"tan⁻¹x এর ডোমেন সব বাস্তব সংখ্যা।"}]$j$::jsonb, 'engine:HM2.7.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 1) and not exists (select 1 from questions x where x.body = $j$বিপরীত ত্রিকোণমিতিক ফাংশন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.7.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: ℝ।

অন্যগুলো কেন নয়:
- **ক:** False: বিপরীত ফাংশন, অন্যোন্যক নয়।
- **খ:** False: ডোমেনের বাইরে।
- **গ:** False: শুধু [−π/2, π/2] এ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বিপরীত ত্রিকোণমিতিক ফাংশন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"sin⁻¹x = 1/sin x।"},{"key":"b","text":"sin⁻¹(sin x) = x সব x এর জন্য।"},{"key":"c","text":"sin⁻¹(2) একটি বাস্তব সংখ্যা।"},{"key":"d","text":"tan⁻¹x এর ডোমেন সব বাস্তব সংখ্যা।"}]$j$::jsonb, 'engine:HM2.7.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 1) and not exists (select 1 from questions x where x.body = $j$বিপরীত ত্রিকোণমিতিক ফাংশন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.7.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: ℝ।

অন্যগুলো কেন নয়:
- **ক:** False: বিপরীত ফাংশন, অন্যোন্যক নয়।
- **খ:** False: শুধু [−π/2, π/2] এ।
- **গ:** False: ডোমেনের বাইরে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বিপরীত ত্রিকোণমিতিক ফাংশন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"cos⁻¹x এর রেঞ্জ [−π/2, π/2]।"},{"key":"b","text":"sin(sin⁻¹x) = x যখন |x| ≤ 1।"},{"key":"c","text":"sin⁻¹x = 1/sin x।"},{"key":"d","text":"sin⁻¹(2) একটি বাস্তব সংখ্যা।"}]$j$::jsonb, 'engine:HM2.7.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 1) and not exists (select 1 from questions x where x.body = $j$বিপরীত ত্রিকোণমিতিক ফাংশন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.7.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: সংজ্ঞা।

অন্যগুলো কেন নয়:
- **ক:** False: [0, π]।
- **গ:** False: বিপরীত ফাংশন, অন্যোন্যক নয়।
- **ঘ:** False: ডোমেনের বাইরে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বিপরীত ত্রিকোণমিতিক ফাংশন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"sin(sin⁻¹x) = x যখন |x| ≤ 1।"},{"key":"b","text":"sin⁻¹x = 1/sin x।"},{"key":"c","text":"sin⁻¹(2) একটি বাস্তব সংখ্যা।"},{"key":"d","text":"sin⁻¹(sin x) = x সব x এর জন্য।"}]$j$::jsonb, 'engine:HM2.7.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 1) and not exists (select 1 from questions x where x.body = $j$বিপরীত ত্রিকোণমিতিক ফাংশন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.7.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: সংজ্ঞা।

অন্যগুলো কেন নয়:
- **খ:** False: বিপরীত ফাংশন, অন্যোন্যক নয়।
- **গ:** False: ডোমেনের বাইরে।
- **ঘ:** False: শুধু [−π/2, π/2] এ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বিপরীত ত্রিকোণমিতিক ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"tan⁻¹x এর ডোমেন সব বাস্তব সংখ্যা।"},{"key":"b","text":"sin(sin⁻¹x) = x যখন |x| ≤ 1।"},{"key":"c","text":"sin⁻¹(2) একটি বাস্তব সংখ্যা।"},{"key":"d","text":"cos⁻¹x এর রেঞ্জ [0, π]।"}]$j$::jsonb, 'engine:HM2.7.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 1) and not exists (select 1 from questions x where x.body = $j$বিপরীত ত্রিকোণমিতিক ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.7.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: ডোমেনের বাইরে।

অন্যগুলো কেন নয়:
- **ক:** True: ℝ।
- **খ:** True: সংজ্ঞা।
- **ঘ:** True: মুখ্য মান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বিপরীত ত্রিকোণমিতিক ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"sin⁻¹x এর ডোমেন [−1, 1]।"},{"key":"b","text":"sin(sin⁻¹x) = x যখন |x| ≤ 1।"},{"key":"c","text":"cos⁻¹x এর রেঞ্জ [0, π]।"},{"key":"d","text":"sin⁻¹x = 1/sin x।"}]$j$::jsonb, 'engine:HM2.7.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 1) and not exists (select 1 from questions x where x.body = $j$বিপরীত ত্রিকোণমিতিক ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.7.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: বিপরীত ফাংশন, অন্যোন্যক নয়।

অন্যগুলো কেন নয়:
- **ক:** True: sin এর রেঞ্জ।
- **খ:** True: সংজ্ঞা।
- **গ:** True: মুখ্য মান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বিপরীত ত্রিকোণমিতিক ফাংশন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"sin⁻¹x = 1/sin x।"},{"key":"b","text":"sin⁻¹(sin x) = x সব x এর জন্য।"},{"key":"c","text":"sin⁻¹(2) একটি বাস্তব সংখ্যা।"},{"key":"d","text":"cos⁻¹x এর রেঞ্জ [0, π]।"}]$j$::jsonb, 'engine:HM2.7.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 1) and not exists (select 1 from questions x where x.body = $j$বিপরীত ত্রিকোণমিতিক ফাংশন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.7.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: মুখ্য মান।

অন্যগুলো কেন নয়:
- **ক:** False: বিপরীত ফাংশন, অন্যোন্যক নয়।
- **খ:** False: শুধু [−π/2, π/2] এ।
- **গ:** False: ডোমেনের বাইরে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বিপরীত ত্রিকোণমিতিক ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"cos⁻¹x এর রেঞ্জ [−π/2, π/2]।"},{"key":"b","text":"sin(sin⁻¹x) = x যখন |x| ≤ 1।"},{"key":"c","text":"sin⁻¹x এর ডোমেন [−1, 1]।"},{"key":"d","text":"cos⁻¹x এর রেঞ্জ [0, π]।"}]$j$::jsonb, 'engine:HM2.7.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 1) and not exists (select 1 from questions x where x.body = $j$বিপরীত ত্রিকোণমিতিক ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.7.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: [0, π]।

অন্যগুলো কেন নয়:
- **খ:** True: সংজ্ঞা।
- **গ:** True: sin এর রেঞ্জ।
- **ঘ:** True: মুখ্য মান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বিপরীত ত্রিকোণমিতিক ফাংশন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"cos⁻¹x এর রেঞ্জ [0, π]।"},{"key":"b","text":"sin⁻¹x = 1/sin x।"},{"key":"c","text":"cos⁻¹x এর রেঞ্জ [−π/2, π/2]।"},{"key":"d","text":"sin⁻¹(2) একটি বাস্তব সংখ্যা।"}]$j$::jsonb, 'engine:HM2.7.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 1) and not exists (select 1 from questions x where x.body = $j$বিপরীত ত্রিকোণমিতিক ফাংশন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.7.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: মুখ্য মান।

অন্যগুলো কেন নয়:
- **খ:** False: বিপরীত ফাংশন, অন্যোন্যক নয়।
- **গ:** False: [0, π]।
- **ঘ:** False: ডোমেনের বাইরে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বিপরীত ত্রিকোণমিতিক ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"sin⁻¹(sin x) = x সব x এর জন্য।"},{"key":"b","text":"sin(sin⁻¹x) = x যখন |x| ≤ 1।"},{"key":"c","text":"sin⁻¹x এর ডোমেন [−1, 1]।"},{"key":"d","text":"cos⁻¹x এর রেঞ্জ [0, π]।"}]$j$::jsonb, 'engine:HM2.7.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 1) and not exists (select 1 from questions x where x.body = $j$বিপরীত ত্রিকোণমিতিক ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.7.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: শুধু [−π/2, π/2] এ।

অন্যগুলো কেন নয়:
- **খ:** True: সংজ্ঞা।
- **গ:** True: sin এর রেঞ্জ।
- **ঘ:** True: মুখ্য মান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বিপরীত ত্রিকোণমিতিক ফাংশন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"tan⁻¹x এর ডোমেন সব বাস্তব সংখ্যা।"},{"key":"b","text":"sin⁻¹x = 1/sin x।"},{"key":"c","text":"cos⁻¹x এর রেঞ্জ [−π/2, π/2]।"},{"key":"d","text":"sin⁻¹(sin x) = x সব x এর জন্য।"}]$j$::jsonb, 'engine:HM2.7.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 1) and not exists (select 1 from questions x where x.body = $j$বিপরীত ত্রিকোণমিতিক ফাংশন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.7.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: ℝ।

অন্যগুলো কেন নয়:
- **খ:** False: বিপরীত ফাংশন, অন্যোন্যক নয়।
- **গ:** False: [0, π]।
- **ঘ:** False: শুধু [−π/2, π/2] এ।$j$ from q;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath2', 7, 2); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$$\tan^{-1}\frac{1}{2} + \tan^{-1}\frac{1}{5} + \tan^{-1}\frac{1}{8}$ একটি রাশি।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$$\tan^{-1}\frac{1}{2} + \tan^{-1}\frac{1}{5} + \tan^{-1}\frac{1}{8}$ একটি রাশি।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath2', 7, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$tan⁻¹x + tan⁻¹y এর সূত্রটি লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$tan⁻¹x + tan⁻¹y = tan⁻¹((x + y)/(1 − xy)), যখন xy < 1।$s$::text), null);
  tid := pg_temp.tid('hmath2', 7, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$$\tan^{-1}\frac{1}{2} + \tan^{-1}\frac{1}{5}$ এর মান নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$tan⁻¹((7/10)/(9/10)) = tan⁻¹(7/9)।$s$::text), null);
  tid := pg_temp.tid('hmath2', 7, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$প্রমাণ করো যে সম্পূর্ণ রাশিটির মান π/4।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$tan⁻¹(7/9) + tan⁻¹(1/8) = tan⁻¹((7/9 + 1/8)/(1 − 7/72)) = tan⁻¹((65/72)/(65/72)) = tan⁻¹1 = π/4।$s$::text), null);
  tid := pg_temp.tid('hmath2', 7, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$$\sin^{-1}\frac{3}{5} + \cos^{-1}\frac{12}{13}$ কে tan⁻¹ আকারে প্রকাশ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$sin⁻¹(3/5) = tan⁻¹(3/4), cos⁻¹(12/13) = tan⁻¹(5/12); যোগফল = tan⁻¹((3/4 + 5/12)/(1 − 15/48)) = tan⁻¹((14/12)/(33/48)) = tan⁻¹(56/33)।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath2', 7, 3); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$$2\cos^2\theta + 3\sin\theta = 0$ একটি ত্রিকোণমিতিক সমীকরণ।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$$2\cos^2\theta + 3\sin\theta = 0$ একটি ত্রিকোণমিতিক সমীকরণ।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath2', 7, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$sinθ = 0 সমীকরণের সাধারণ সমাধান লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$θ = nπ, n ∈ ℤ।$s$::text), null);
  tid := pg_temp.tid('hmath2', 7, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$সমীকরণটিকে sinθ এর দ্বিঘাত সমীকরণে রূপান্তর করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$2(1 − sin²θ) + 3sinθ = 0 → 2sin²θ − 3sinθ − 2 = 0।$s$::text), null);
  tid := pg_temp.tid('hmath2', 7, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$sinθ এর গ্রহণযোগ্য মান নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$(2sinθ + 1)(sinθ − 2) = 0 → sinθ = −1/2 (sinθ = 2 অসম্ভব)।$s$::text), null);
  tid := pg_temp.tid('hmath2', 7, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$সাধারণ সমাধান এবং 0 ≤ θ ≤ 2π ব্যবধিতে সমাধানগুলো নির্ণয় করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$θ = nπ + (−1)ⁿ(−π/6) = nπ − (−1)ⁿ π/6। ব্যবধিতে: 7π/6 ও 11π/6।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath2', 7, 4); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$$\sin x + \sin 3x = \sin 2x$ একটি সমীকরণ।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$$\sin x + \sin 3x = \sin 2x$ একটি সমীকরণ।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath2', 7, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$sin C + sin D এর সূত্রটি লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$2 sin((C + D)/2) cos((C − D)/2)।$s$::text), null);
  tid := pg_temp.tid('hmath2', 7, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$বাম পক্ষকে গুণফল আকারে প্রকাশ করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$2 sin 2x cos x।$s$::text), null);
  tid := pg_temp.tid('hmath2', 7, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$সমীকরণটির সাধারণ সমাধান নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$2sin2x cosx − sin2x = 0 → sin2x(2cosx − 1) = 0 → x = nπ/2 অথবা x = 2nπ ± π/3।$s$::text), null);
  tid := pg_temp.tid('hmath2', 7, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$0 ≤ x ≤ π ব্যবধিতে সব সমাধান নির্ণয় করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$nπ/2 থেকে: 0, π/2, π; 2nπ ± π/3 থেকে: π/3। মোট: 0, π/3, π/2, π।$s$::text), null);
end $do$;
