-- HSC Higher Math 2nd paper: admission-standard MCQs
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM2.1.3.t001', pg_temp.tid('hmath2', 1, 3), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM2.1.3.t001","topic":3,"level":3,"vars":{"a":{"set":[-2,1,3,5]},"b":{"set":[2,3,4,6]}},"variants":[{"stems":["|x − ({a})| ≤ {b} অসমতাটির কতটি পূর্ণসংখ্যা সমাধান আছে?"],"answer":"2*b + 1","format":"int","positive":true,"distractors":[{"expr":"2*b","why":"প্রান্তবিন্দু দুটিই অন্তর্ভুক্ত (≤)।"},{"expr":"2*b - 1","why":"এটা < চিহ্ন হলে।"},{"expr":"b + 1","why":"উভয় দিকে b করে।"}],"solution":["{=a-b|int} ≤ x ≤ {=a+b|int}।","পূর্ণসংখ্যা = {=2*b + 1|int}টি।"]}],"concept":["|x − a| ≤ b ⇔ a − b ≤ x ≤ a + b।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$|x − (1)| ≤ 2 অসমতাটির কতটি পূর্ণসংখ্যা সমাধান আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10"},{"key":"b","text":"4"},{"key":"c","text":"5"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:AM2.1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$|x − (1)| ≤ 2 অসমতাটির কতটি পূর্ণসংখ্যা সমাধান আছে?$j$ and x.source_note = 'engine:AM2.1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$−1 ≤ x ≤ 3।
পূর্ণসংখ্যা = 5টি।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** প্রান্তবিন্দু দুটিই অন্তর্ভুক্ত (≤)।
- **ঘ:** এটা < চিহ্ন হলে।

> |x − a| ≤ b ⇔ a − b ≤ x ≤ a + b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$|x − (1)| ≤ 2 অসমতাটির কতটি পূর্ণসংখ্যা সমাধান আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4"},{"key":"b","text":"3"},{"key":"c","text":"5"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:AM2.1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$|x − (1)| ≤ 2 অসমতাটির কতটি পূর্ণসংখ্যা সমাধান আছে?$j$ and x.source_note = 'engine:AM2.1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$−1 ≤ x ≤ 3।
পূর্ণসংখ্যা = 5টি।

অন্যগুলো কেন নয়:
- **ক:** প্রান্তবিন্দু দুটিই অন্তর্ভুক্ত (≤)।
- **খ:** এটা < চিহ্ন হলে।
- **ঘ:** A common slip value — recheck each step.

> |x − a| ≤ b ⇔ a − b ≤ x ≤ a + b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$|x − (−2)| ≤ 4 অসমতাটির কতটি পূর্ণসংখ্যা সমাধান আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"9"},{"key":"b","text":"7"},{"key":"c","text":"8"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:AM2.1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$|x − (−2)| ≤ 4 অসমতাটির কতটি পূর্ণসংখ্যা সমাধান আছে?$j$ and x.source_note = 'engine:AM2.1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$−6 ≤ x ≤ 2।
পূর্ণসংখ্যা = 9টি।

অন্যগুলো কেন নয়:
- **খ:** এটা < চিহ্ন হলে।
- **গ:** প্রান্তবিন্দু দুটিই অন্তর্ভুক্ত (≤)।
- **ঘ:** উভয় দিকে b করে।

> |x − a| ≤ b ⇔ a − b ≤ x ≤ a + b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$|x − (5)| ≤ 3 অসমতাটির কতটি পূর্ণসংখ্যা সমাধান আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6"},{"key":"b","text":"4"},{"key":"c","text":"5"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:AM2.1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$|x − (5)| ≤ 3 অসমতাটির কতটি পূর্ণসংখ্যা সমাধান আছে?$j$ and x.source_note = 'engine:AM2.1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$2 ≤ x ≤ 8।
পূর্ণসংখ্যা = 7টি।

অন্যগুলো কেন নয়:
- **ক:** প্রান্তবিন্দু দুটিই অন্তর্ভুক্ত (≤)।
- **খ:** উভয় দিকে b করে।
- **গ:** এটা < চিহ্ন হলে।

> |x − a| ≤ b ⇔ a − b ≤ x ≤ a + b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$|x − (3)| ≤ 4 অসমতাটির কতটি পূর্ণসংখ্যা সমাধান আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5"},{"key":"b","text":"7"},{"key":"c","text":"9"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:AM2.1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$|x − (3)| ≤ 4 অসমতাটির কতটি পূর্ণসংখ্যা সমাধান আছে?$j$ and x.source_note = 'engine:AM2.1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$−1 ≤ x ≤ 7।
পূর্ণসংখ্যা = 9টি।

অন্যগুলো কেন নয়:
- **ক:** উভয় দিকে b করে।
- **খ:** এটা < চিহ্ন হলে।
- **ঘ:** প্রান্তবিন্দু দুটিই অন্তর্ভুক্ত (≤)।

> |x − a| ≤ b ⇔ a − b ≤ x ≤ a + b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$|x − (1)| ≤ 2 অসমতাটির কতটি পূর্ণসংখ্যা সমাধান আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10"},{"key":"b","text":"5"},{"key":"c","text":"3"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:AM2.1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$|x − (1)| ≤ 2 অসমতাটির কতটি পূর্ণসংখ্যা সমাধান আছে?$j$ and x.source_note = 'engine:AM2.1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$−1 ≤ x ≤ 3।
পূর্ণসংখ্যা = 5টি।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** এটা < চিহ্ন হলে।
- **ঘ:** প্রান্তবিন্দু দুটিই অন্তর্ভুক্ত (≤)।

> |x − a| ≤ b ⇔ a − b ≤ x ≤ a + b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$|x − (5)| ≤ 6 অসমতাটির কতটি পূর্ণসংখ্যা সমাধান আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"11"},{"key":"b","text":"7"},{"key":"c","text":"13"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:AM2.1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$|x − (5)| ≤ 6 অসমতাটির কতটি পূর্ণসংখ্যা সমাধান আছে?$j$ and x.source_note = 'engine:AM2.1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$−1 ≤ x ≤ 11।
পূর্ণসংখ্যা = 13টি।

অন্যগুলো কেন নয়:
- **ক:** এটা < চিহ্ন হলে।
- **খ:** উভয় দিকে b করে।
- **ঘ:** প্রান্তবিন্দু দুটিই অন্তর্ভুক্ত (≤)।

> |x − a| ≤ b ⇔ a − b ≤ x ≤ a + b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$|x − (1)| ≤ 2 অসমতাটির কতটি পূর্ণসংখ্যা সমাধান আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3"},{"key":"b","text":"4"},{"key":"c","text":"5"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:AM2.1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$|x − (1)| ≤ 2 অসমতাটির কতটি পূর্ণসংখ্যা সমাধান আছে?$j$ and x.source_note = 'engine:AM2.1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$−1 ≤ x ≤ 3।
পূর্ণসংখ্যা = 5টি।

অন্যগুলো কেন নয়:
- **ক:** এটা < চিহ্ন হলে।
- **খ:** প্রান্তবিন্দু দুটিই অন্তর্ভুক্ত (≤)।
- **ঘ:** A common slip value — recheck each step.

> |x − a| ≤ b ⇔ a − b ≤ x ≤ a + b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$|x − (1)| ≤ 4 অসমতাটির কতটি পূর্ণসংখ্যা সমাধান আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5"},{"key":"b","text":"9"},{"key":"c","text":"7"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:AM2.1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$|x − (1)| ≤ 4 অসমতাটির কতটি পূর্ণসংখ্যা সমাধান আছে?$j$ and x.source_note = 'engine:AM2.1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$−3 ≤ x ≤ 5।
পূর্ণসংখ্যা = 9টি।

অন্যগুলো কেন নয়:
- **ক:** উভয় দিকে b করে।
- **গ:** এটা < চিহ্ন হলে।
- **ঘ:** প্রান্তবিন্দু দুটিই অন্তর্ভুক্ত (≤)।

> |x − a| ≤ b ⇔ a − b ≤ x ≤ a + b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$|x − (3)| ≤ 4 অসমতাটির কতটি পূর্ণসংখ্যা সমাধান আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"9"},{"key":"b","text":"8"},{"key":"c","text":"5"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:AM2.1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$|x − (3)| ≤ 4 অসমতাটির কতটি পূর্ণসংখ্যা সমাধান আছে?$j$ and x.source_note = 'engine:AM2.1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$−1 ≤ x ≤ 7।
পূর্ণসংখ্যা = 9টি।

অন্যগুলো কেন নয়:
- **খ:** প্রান্তবিন্দু দুটিই অন্তর্ভুক্ত (≤)।
- **গ:** উভয় দিকে b করে।
- **ঘ:** এটা < চিহ্ন হলে।

> |x − a| ≤ b ⇔ a − b ≤ x ≤ a + b।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM2.1.2.t001', pg_temp.tid('hmath2', 1, 2), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM2.1.2.t001","topic":2,"level":3,"vars":{"a":{"set":[1,2,3]},"b":{"set":[4,5,6]}},"variants":[{"stems":["(x − {a})(x − {b}) < 0 অসমতার সমাধান ব্যবধিতে কতটি পূর্ণসংখ্যা আছে?"],"answer":"b - a - 1","format":"int","positive":true,"distractors":[{"expr":"b - a + 1","why":"খোলা ব্যবধি — প্রান্ত বাদ।"},{"expr":"b - a","why":"প্রান্ত দুটি বাদ দিলে b − a − 1।"},{"expr":"b + a","why":"মাঝের পূর্ণসংখ্যা গোনো।"}],"solution":["গুণফল ঋণাত্মক ⇒ {a} < x < {b}।","পূর্ণসংখ্যা = {=b - a - 1|int}টি।"]}],"concept":["দুই মূলের মাঝে গুণফল ঋণাত্মক, বাইরে ধনাত্মক।"],"constraints":["b - a - 1 > 0"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(x − 1)(x − 6) < 0 অসমতার সমাধান ব্যবধিতে কতটি পূর্ণসংখ্যা আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4"},{"key":"b","text":"5"},{"key":"c","text":"7"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:AM2.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$(x − 1)(x − 6) < 0 অসমতার সমাধান ব্যবধিতে কতটি পূর্ণসংখ্যা আছে?$j$ and x.source_note = 'engine:AM2.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$গুণফল ঋণাত্মক ⇒ 1 < x < 6।
পূর্ণসংখ্যা = 4টি।

অন্যগুলো কেন নয়:
- **খ:** প্রান্ত দুটি বাদ দিলে b − a − 1।
- **গ:** মাঝের পূর্ণসংখ্যা গোনো।
- **ঘ:** খোলা ব্যবধি — প্রান্ত বাদ।

> দুই মূলের মাঝে গুণফল ঋণাত্মক, বাইরে ধনাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(x − 2)(x − 6) < 0 অসমতার সমাধান ব্যবধিতে কতটি পূর্ণসংখ্যা আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5"},{"key":"b","text":"8"},{"key":"c","text":"4"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:AM2.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$(x − 2)(x − 6) < 0 অসমতার সমাধান ব্যবধিতে কতটি পূর্ণসংখ্যা আছে?$j$ and x.source_note = 'engine:AM2.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$গুণফল ঋণাত্মক ⇒ 2 < x < 6।
পূর্ণসংখ্যা = 3টি।

অন্যগুলো কেন নয়:
- **ক:** খোলা ব্যবধি — প্রান্ত বাদ।
- **খ:** মাঝের পূর্ণসংখ্যা গোনো।
- **গ:** প্রান্ত দুটি বাদ দিলে b − a − 1।

> দুই মূলের মাঝে গুণফল ঋণাত্মক, বাইরে ধনাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(x − 2)(x − 5) < 0 অসমতার সমাধান ব্যবধিতে কতটি পূর্ণসংখ্যা আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4"},{"key":"b","text":"7"},{"key":"c","text":"2"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:AM2.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$(x − 2)(x − 5) < 0 অসমতার সমাধান ব্যবধিতে কতটি পূর্ণসংখ্যা আছে?$j$ and x.source_note = 'engine:AM2.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$গুণফল ঋণাত্মক ⇒ 2 < x < 5।
পূর্ণসংখ্যা = 2টি।

অন্যগুলো কেন নয়:
- **ক:** খোলা ব্যবধি — প্রান্ত বাদ।
- **খ:** মাঝের পূর্ণসংখ্যা গোনো।
- **ঘ:** প্রান্ত দুটি বাদ দিলে b − a − 1।

> দুই মূলের মাঝে গুণফল ঋণাত্মক, বাইরে ধনাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(x − 2)(x − 4) < 0 অসমতার সমাধান ব্যবধিতে কতটি পূর্ণসংখ্যা আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3"},{"key":"b","text":"1"},{"key":"c","text":"6"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:AM2.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$(x − 2)(x − 4) < 0 অসমতার সমাধান ব্যবধিতে কতটি পূর্ণসংখ্যা আছে?$j$ and x.source_note = 'engine:AM2.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$গুণফল ঋণাত্মক ⇒ 2 < x < 4।
পূর্ণসংখ্যা = 1টি।

অন্যগুলো কেন নয়:
- **ক:** খোলা ব্যবধি — প্রান্ত বাদ।
- **গ:** মাঝের পূর্ণসংখ্যা গোনো।
- **ঘ:** প্রান্ত দুটি বাদ দিলে b − a − 1।

> দুই মূলের মাঝে গুণফল ঋণাত্মক, বাইরে ধনাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(x − 1)(x − 4) < 0 অসমতার সমাধান ব্যবধিতে কতটি পূর্ণসংখ্যা আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5"},{"key":"b","text":"4"},{"key":"c","text":"2"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:AM2.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$(x − 1)(x − 4) < 0 অসমতার সমাধান ব্যবধিতে কতটি পূর্ণসংখ্যা আছে?$j$ and x.source_note = 'engine:AM2.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$গুণফল ঋণাত্মক ⇒ 1 < x < 4।
পূর্ণসংখ্যা = 2টি।

অন্যগুলো কেন নয়:
- **ক:** মাঝের পূর্ণসংখ্যা গোনো।
- **খ:** খোলা ব্যবধি — প্রান্ত বাদ।
- **ঘ:** প্রান্ত দুটি বাদ দিলে b − a − 1।

> দুই মূলের মাঝে গুণফল ঋণাত্মক, বাইরে ধনাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(x − 2)(x − 5) < 0 অসমতার সমাধান ব্যবধিতে কতটি পূর্ণসংখ্যা আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7"},{"key":"b","text":"3"},{"key":"c","text":"2"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:AM2.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$(x − 2)(x − 5) < 0 অসমতার সমাধান ব্যবধিতে কতটি পূর্ণসংখ্যা আছে?$j$ and x.source_note = 'engine:AM2.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$গুণফল ঋণাত্মক ⇒ 2 < x < 5।
পূর্ণসংখ্যা = 2টি।

অন্যগুলো কেন নয়:
- **ক:** মাঝের পূর্ণসংখ্যা গোনো।
- **খ:** প্রান্ত দুটি বাদ দিলে b − a − 1।
- **ঘ:** খোলা ব্যবধি — প্রান্ত বাদ।

> দুই মূলের মাঝে গুণফল ঋণাত্মক, বাইরে ধনাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(x − 1)(x − 4) < 0 অসমতার সমাধান ব্যবধিতে কতটি পূর্ণসংখ্যা আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4"},{"key":"b","text":"2"},{"key":"c","text":"3"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:AM2.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$(x − 1)(x − 4) < 0 অসমতার সমাধান ব্যবধিতে কতটি পূর্ণসংখ্যা আছে?$j$ and x.source_note = 'engine:AM2.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$গুণফল ঋণাত্মক ⇒ 1 < x < 4।
পূর্ণসংখ্যা = 2টি।

অন্যগুলো কেন নয়:
- **ক:** খোলা ব্যবধি — প্রান্ত বাদ।
- **গ:** প্রান্ত দুটি বাদ দিলে b − a − 1।
- **ঘ:** মাঝের পূর্ণসংখ্যা গোনো।

> দুই মূলের মাঝে গুণফল ঋণাত্মক, বাইরে ধনাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(x − 2)(x − 5) < 0 অসমতার সমাধান ব্যবধিতে কতটি পূর্ণসংখ্যা আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2"},{"key":"b","text":"7"},{"key":"c","text":"3"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:AM2.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$(x − 2)(x − 5) < 0 অসমতার সমাধান ব্যবধিতে কতটি পূর্ণসংখ্যা আছে?$j$ and x.source_note = 'engine:AM2.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$গুণফল ঋণাত্মক ⇒ 2 < x < 5।
পূর্ণসংখ্যা = 2টি।

অন্যগুলো কেন নয়:
- **খ:** মাঝের পূর্ণসংখ্যা গোনো।
- **গ:** প্রান্ত দুটি বাদ দিলে b − a − 1।
- **ঘ:** খোলা ব্যবধি — প্রান্ত বাদ।

> দুই মূলের মাঝে গুণফল ঋণাত্মক, বাইরে ধনাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(x − 2)(x − 4) < 0 অসমতার সমাধান ব্যবধিতে কতটি পূর্ণসংখ্যা আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6"},{"key":"b","text":"1"},{"key":"c","text":"2"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:AM2.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$(x − 2)(x − 4) < 0 অসমতার সমাধান ব্যবধিতে কতটি পূর্ণসংখ্যা আছে?$j$ and x.source_note = 'engine:AM2.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$গুণফল ঋণাত্মক ⇒ 2 < x < 4।
পূর্ণসংখ্যা = 1টি।

অন্যগুলো কেন নয়:
- **ক:** মাঝের পূর্ণসংখ্যা গোনো।
- **গ:** প্রান্ত দুটি বাদ দিলে b − a − 1।
- **ঘ:** খোলা ব্যবধি — প্রান্ত বাদ।

> দুই মূলের মাঝে গুণফল ঋণাত্মক, বাইরে ধনাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(x − 3)(x − 6) < 0 অসমতার সমাধান ব্যবধিতে কতটি পূর্ণসংখ্যা আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3"},{"key":"b","text":"9"},{"key":"c","text":"2"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:AM2.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 2) and not exists (select 1 from questions x where x.body = $j$(x − 3)(x − 6) < 0 অসমতার সমাধান ব্যবধিতে কতটি পূর্ণসংখ্যা আছে?$j$ and x.source_note = 'engine:AM2.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$গুণফল ঋণাত্মক ⇒ 3 < x < 6।
পূর্ণসংখ্যা = 2টি।

অন্যগুলো কেন নয়:
- **ক:** প্রান্ত দুটি বাদ দিলে b − a − 1।
- **খ:** মাঝের পূর্ণসংখ্যা গোনো।
- **ঘ:** খোলা ব্যবধি — প্রান্ত বাদ।

> দুই মূলের মাঝে গুণফল ঋণাত্মক, বাইরে ধনাত্মক।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM2.1.3.t002', pg_temp.tid('hmath2', 1, 3), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM2.1.3.t002","topic":3,"level":3,"vars":{"a":{"set":[2,3,4]},"b":{"set":[1,5,7]}},"variants":[{"stems":["|{a}x − {b}| < 1 হলে x এর সমাধান ব্যবধির দৈর্ঘ্য কত?"],"answer":"2/a","format":"exact","positive":true,"distractors":[{"expr":"2","why":"a দিয়ে ভাগ করো।"},{"expr":"1/a","why":"দুই দিকে 1 করে — মোট 2/a।"},{"expr":"2*a","why":"ভাগ করতে হবে।"}],"solution":["−1 < {a}x − {b} < 1 ⇒ {=b-1|int}/{a} < x < {=b+1|int}/{a}।","দৈর্ঘ্য = 2/{a}।"]}],"concept":["পরম মানের অসমতা দুটি রৈখিক অসমতায় ভাঙে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$|3x − 5| < 1 হলে x এর সমাধান ব্যবধির দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2"},{"key":"b","text":"6"},{"key":"c","text":"$\\frac{2}{3}$"},{"key":"d","text":"$\\frac{1}{3}$"}]$j$::jsonb, 'engine:AM2.1.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$|3x − 5| < 1 হলে x এর সমাধান ব্যবধির দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:AM2.1.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$−1 < 3x − 5 < 1 ⇒ 4/3 < x < 6/3।
দৈর্ঘ্য = 2/3।

অন্যগুলো কেন নয়:
- **ক:** a দিয়ে ভাগ করো।
- **খ:** ভাগ করতে হবে।
- **ঘ:** দুই দিকে 1 করে — মোট 2/a।

> পরম মানের অসমতা দুটি রৈখিক অসমতায় ভাঙে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$|2x − 7| < 1 হলে x এর সমাধান ব্যবধির দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"4"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:AM2.1.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$|2x − 7| < 1 হলে x এর সমাধান ব্যবধির দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:AM2.1.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$−1 < 2x − 7 < 1 ⇒ 6/2 < x < 8/2।
দৈর্ঘ্য = 2/2।

অন্যগুলো কেন নয়:
- **ক:** a দিয়ে ভাগ করো।
- **খ:** দুই দিকে 1 করে — মোট 2/a।
- **গ:** ভাগ করতে হবে।

> পরম মানের অসমতা দুটি রৈখিক অসমতায় ভাঙে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$|4x − 7| < 1 হলে x এর সমাধান ব্যবধির দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{1}{4}$"},{"key":"b","text":"8"},{"key":"c","text":"2"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb, 'engine:AM2.1.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$|4x − 7| < 1 হলে x এর সমাধান ব্যবধির দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:AM2.1.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$−1 < 4x − 7 < 1 ⇒ 6/4 < x < 8/4।
দৈর্ঘ্য = 2/4।

অন্যগুলো কেন নয়:
- **ক:** দুই দিকে 1 করে — মোট 2/a।
- **খ:** ভাগ করতে হবে।
- **গ:** a দিয়ে ভাগ করো।

> পরম মানের অসমতা দুটি রৈখিক অসমতায় ভাঙে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$|2x − 1| < 1 হলে x এর সমাধান ব্যবধির দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2"},{"key":"b","text":"4"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:AM2.1.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$|2x − 1| < 1 হলে x এর সমাধান ব্যবধির দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:AM2.1.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$−1 < 2x − 1 < 1 ⇒ 0/2 < x < 2/2।
দৈর্ঘ্য = 2/2।

অন্যগুলো কেন নয়:
- **ক:** a দিয়ে ভাগ করো।
- **খ:** ভাগ করতে হবে।
- **গ:** দুই দিকে 1 করে — মোট 2/a।

> পরম মানের অসমতা দুটি রৈখিক অসমতায় ভাঙে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$|2x − 5| < 1 হলে x এর সমাধান ব্যবধির দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1"},{"key":"b","text":"4"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:AM2.1.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$|2x − 5| < 1 হলে x এর সমাধান ব্যবধির দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:AM2.1.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$−1 < 2x − 5 < 1 ⇒ 4/2 < x < 6/2।
দৈর্ঘ্য = 2/2।

অন্যগুলো কেন নয়:
- **খ:** ভাগ করতে হবে।
- **গ:** দুই দিকে 1 করে — মোট 2/a।
- **ঘ:** a দিয়ে ভাগ করো।

> পরম মানের অসমতা দুটি রৈখিক অসমতায় ভাঙে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$|3x − 1| < 1 হলে x এর সমাধান ব্যবধির দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2"},{"key":"b","text":"$\\frac{2}{3}$"},{"key":"c","text":"$\\frac{1}{3}$"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:AM2.1.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$|3x − 1| < 1 হলে x এর সমাধান ব্যবধির দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:AM2.1.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$−1 < 3x − 1 < 1 ⇒ 0/3 < x < 2/3।
দৈর্ঘ্য = 2/3।

অন্যগুলো কেন নয়:
- **ক:** a দিয়ে ভাগ করো।
- **গ:** দুই দিকে 1 করে — মোট 2/a।
- **ঘ:** ভাগ করতে হবে।

> পরম মানের অসমতা দুটি রৈখিক অসমতায় ভাঙে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$|2x − 5| < 1 হলে x এর সমাধান ব্যবধির দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{1}{2}$"},{"key":"b","text":"4"},{"key":"c","text":"2"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:AM2.1.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$|2x − 5| < 1 হলে x এর সমাধান ব্যবধির দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:AM2.1.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$−1 < 2x − 5 < 1 ⇒ 4/2 < x < 6/2।
দৈর্ঘ্য = 2/2।

অন্যগুলো কেন নয়:
- **ক:** দুই দিকে 1 করে — মোট 2/a।
- **খ:** ভাগ করতে হবে।
- **গ:** a দিয়ে ভাগ করো।

> পরম মানের অসমতা দুটি রৈখিক অসমতায় ভাঙে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$|2x − 1| < 1 হলে x এর সমাধান ব্যবধির দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4"},{"key":"b","text":"1"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:AM2.1.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$|2x − 1| < 1 হলে x এর সমাধান ব্যবধির দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:AM2.1.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$−1 < 2x − 1 < 1 ⇒ 0/2 < x < 2/2।
দৈর্ঘ্য = 2/2।

অন্যগুলো কেন নয়:
- **ক:** ভাগ করতে হবে।
- **গ:** দুই দিকে 1 করে — মোট 2/a।
- **ঘ:** a দিয়ে ভাগ করো।

> পরম মানের অসমতা দুটি রৈখিক অসমতায় ভাঙে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$|4x − 5| < 1 হলে x এর সমাধান ব্যবধির দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"8"},{"key":"d","text":"$\\frac{1}{4}$"}]$j$::jsonb, 'engine:AM2.1.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$|4x − 5| < 1 হলে x এর সমাধান ব্যবধির দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:AM2.1.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$−1 < 4x − 5 < 1 ⇒ 4/4 < x < 6/4।
দৈর্ঘ্য = 2/4।

অন্যগুলো কেন নয়:
- **ক:** a দিয়ে ভাগ করো।
- **গ:** ভাগ করতে হবে।
- **ঘ:** দুই দিকে 1 করে — মোট 2/a।

> পরম মানের অসমতা দুটি রৈখিক অসমতায় ভাঙে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$|3x − 1| < 1 হলে x এর সমাধান ব্যবধির দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{2}{3}$"},{"key":"b","text":"6"},{"key":"c","text":"$\\frac{1}{3}$"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:AM2.1.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 1, 3) and not exists (select 1 from questions x where x.body = $j$|3x − 1| < 1 হলে x এর সমাধান ব্যবধির দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:AM2.1.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$−1 < 3x − 1 < 1 ⇒ 0/3 < x < 2/3।
দৈর্ঘ্য = 2/3।

অন্যগুলো কেন নয়:
- **খ:** ভাগ করতে হবে।
- **গ:** দুই দিকে 1 করে — মোট 2/a।
- **ঘ:** a দিয়ে ভাগ করো।

> পরম মানের অসমতা দুটি রৈখিক অসমতায় ভাঙে।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM2.2.3.t001', pg_temp.tid('hmath2', 2, 3), 'template', 4, 'admission', 'bn', $j${"kind":"template","id":"AM2.2.3.t001","topic":3,"level":4,"vars":{"a":{"set":[8,10,12]},"b":{"set":[4,5,6]},"c":{"set":[5,6,8]},"p":{"set":[2,3,5]},"q":{"set":[1,2,4]}},"variants":[{"stems":["শর্ত: x + y ≤ {a}, x ≤ {b}, y ≤ {c}, x ≥ 0, y ≥ 0। z = {p}x + {q}y এর সর্বোচ্চ মান কত?"],"answer":"max(max(p*b + q*(a - b), p*(a - c) + q*c), max(p*b, q*c))","format":"int","positive":true,"distractors":[{"expr":"p*b + q*c","why":"(b, c) বিন্দু সম্ভাব্য অঞ্চলের বাইরে (b + c > a)।"},{"expr":"p*a","why":"x = a সম্ভব নয় (x ≤ b)।"},{"expr":"min(p*b + q*(a - b), p*(a - c) + q*c)","why":"সর্বোচ্চ মান চাওয়া হয়েছে।"}],"solution":["শীর্ষবিন্দু: (0, 0), ({b}, 0), ({b}, {=a-b|int}), ({=a-c|int}, {c}), (0, {c})।","z এর মান তুলনা করে সর্বোচ্চ = {=max(max(p*b + q*(a - b), p*(a - c) + q*c), max(p*b, q*c))|int}।"]}],"concept":["যোগাশ্রয়ী প্রোগ্রামে সর্বোচ্চ/সর্বনিম্ন মান সবসময় কোনো শীর্ষবিন্দুতে।"],"constraints":["b < a","c < a","b + c > a","p*b + q*(a - b) != p*(a - c) + q*c"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$শর্ত: x + y ≤ 10, x ≤ 6, y ≤ 5, x ≥ 0, y ≥ 0। z = 3x + 4y এর সর্বোচ্চ মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"38"},{"key":"b","text":"34"},{"key":"c","text":"30"},{"key":"d","text":"35"}]$j$::jsonb, 'engine:AM2.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 3) and not exists (select 1 from questions x where x.body = $j$শর্ত: x + y ≤ 10, x ≤ 6, y ≤ 5, x ≥ 0, y ≥ 0। z = 3x + 4y এর সর্বোচ্চ মান কত?$j$ and x.source_note = 'engine:AM2.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$শীর্ষবিন্দু: (0, 0), (6, 0), (6, 4), (5, 5), (0, 5)।
z এর মান তুলনা করে সর্বোচ্চ = 35।

অন্যগুলো কেন নয়:
- **ক:** (b, c) বিন্দু সম্ভাব্য অঞ্চলের বাইরে (b + c > a)।
- **খ:** সর্বোচ্চ মান চাওয়া হয়েছে।
- **গ:** x = a সম্ভব নয় (x ≤ b)।

> যোগাশ্রয়ী প্রোগ্রামে সর্বোচ্চ/সর্বনিম্ন মান সবসময় কোনো শীর্ষবিন্দুতে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$শর্ত: x + y ≤ 8, x ≤ 4, y ≤ 6, x ≥ 0, y ≥ 0। z = 2x + 4y এর সর্বোচ্চ মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"24"},{"key":"b","text":"28"},{"key":"c","text":"16"},{"key":"d","text":"32"}]$j$::jsonb, 'engine:AM2.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 3) and not exists (select 1 from questions x where x.body = $j$শর্ত: x + y ≤ 8, x ≤ 4, y ≤ 6, x ≥ 0, y ≥ 0। z = 2x + 4y এর সর্বোচ্চ মান কত?$j$ and x.source_note = 'engine:AM2.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$শীর্ষবিন্দু: (0, 0), (4, 0), (4, 4), (2, 6), (0, 6)।
z এর মান তুলনা করে সর্বোচ্চ = 28।

অন্যগুলো কেন নয়:
- **ক:** সর্বোচ্চ মান চাওয়া হয়েছে।
- **গ:** x = a সম্ভব নয় (x ≤ b)।
- **ঘ:** (b, c) বিন্দু সম্ভাব্য অঞ্চলের বাইরে (b + c > a)।

> যোগাশ্রয়ী প্রোগ্রামে সর্বোচ্চ/সর্বনিম্ন মান সবসময় কোনো শীর্ষবিন্দুতে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$শর্ত: x + y ≤ 10, x ≤ 6, y ≤ 6, x ≥ 0, y ≥ 0। z = 5x + 2y এর সর্বোচ্চ মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"32"},{"key":"b","text":"50"},{"key":"c","text":"42"},{"key":"d","text":"38"}]$j$::jsonb, 'engine:AM2.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 3) and not exists (select 1 from questions x where x.body = $j$শর্ত: x + y ≤ 10, x ≤ 6, y ≤ 6, x ≥ 0, y ≥ 0। z = 5x + 2y এর সর্বোচ্চ মান কত?$j$ and x.source_note = 'engine:AM2.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$শীর্ষবিন্দু: (0, 0), (6, 0), (6, 4), (4, 6), (0, 6)।
z এর মান তুলনা করে সর্বোচ্চ = 38।

অন্যগুলো কেন নয়:
- **ক:** সর্বোচ্চ মান চাওয়া হয়েছে।
- **খ:** x = a সম্ভব নয় (x ≤ b)।
- **গ:** (b, c) বিন্দু সম্ভাব্য অঞ্চলের বাইরে (b + c > a)।

> যোগাশ্রয়ী প্রোগ্রামে সর্বোচ্চ/সর্বনিম্ন মান সবসময় কোনো শীর্ষবিন্দুতে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$শর্ত: x + y ≤ 8, x ≤ 6, y ≤ 6, x ≥ 0, y ≥ 0। z = 5x + 2y এর সর্বোচ্চ মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"22"},{"key":"b","text":"42"},{"key":"c","text":"34"},{"key":"d","text":"40"}]$j$::jsonb, 'engine:AM2.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 3) and not exists (select 1 from questions x where x.body = $j$শর্ত: x + y ≤ 8, x ≤ 6, y ≤ 6, x ≥ 0, y ≥ 0। z = 5x + 2y এর সর্বোচ্চ মান কত?$j$ and x.source_note = 'engine:AM2.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$শীর্ষবিন্দু: (0, 0), (6, 0), (6, 2), (2, 6), (0, 6)।
z এর মান তুলনা করে সর্বোচ্চ = 34।

অন্যগুলো কেন নয়:
- **ক:** সর্বোচ্চ মান চাওয়া হয়েছে।
- **খ:** (b, c) বিন্দু সম্ভাব্য অঞ্চলের বাইরে (b + c > a)।
- **ঘ:** x = a সম্ভব নয় (x ≤ b)।

> যোগাশ্রয়ী প্রোগ্রামে সর্বোচ্চ/সর্বনিম্ন মান সবসময় কোনো শীর্ষবিন্দুতে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$শর্ত: x + y ≤ 8, x ≤ 6, y ≤ 5, x ≥ 0, y ≥ 0। z = 3x + 1y এর সর্বোচ্চ মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"23"},{"key":"b","text":"14"},{"key":"c","text":"20"},{"key":"d","text":"24"}]$j$::jsonb, 'engine:AM2.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 3) and not exists (select 1 from questions x where x.body = $j$শর্ত: x + y ≤ 8, x ≤ 6, y ≤ 5, x ≥ 0, y ≥ 0। z = 3x + 1y এর সর্বোচ্চ মান কত?$j$ and x.source_note = 'engine:AM2.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$শীর্ষবিন্দু: (0, 0), (6, 0), (6, 2), (3, 5), (0, 5)।
z এর মান তুলনা করে সর্বোচ্চ = 20।

অন্যগুলো কেন নয়:
- **ক:** (b, c) বিন্দু সম্ভাব্য অঞ্চলের বাইরে (b + c > a)।
- **খ:** সর্বোচ্চ মান চাওয়া হয়েছে।
- **ঘ:** x = a সম্ভব নয় (x ≤ b)।

> যোগাশ্রয়ী প্রোগ্রামে সর্বোচ্চ/সর্বনিম্ন মান সবসময় কোনো শীর্ষবিন্দুতে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$শর্ত: x + y ≤ 12, x ≤ 6, y ≤ 8, x ≥ 0, y ≥ 0। z = 3x + 1y এর সর্বোচ্চ মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"24"},{"key":"b","text":"26"},{"key":"c","text":"36"},{"key":"d","text":"20"}]$j$::jsonb, 'engine:AM2.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 3) and not exists (select 1 from questions x where x.body = $j$শর্ত: x + y ≤ 12, x ≤ 6, y ≤ 8, x ≥ 0, y ≥ 0। z = 3x + 1y এর সর্বোচ্চ মান কত?$j$ and x.source_note = 'engine:AM2.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$শীর্ষবিন্দু: (0, 0), (6, 0), (6, 6), (4, 8), (0, 8)।
z এর মান তুলনা করে সর্বোচ্চ = 24।

অন্যগুলো কেন নয়:
- **খ:** (b, c) বিন্দু সম্ভাব্য অঞ্চলের বাইরে (b + c > a)।
- **গ:** x = a সম্ভব নয় (x ≤ b)।
- **ঘ:** সর্বোচ্চ মান চাওয়া হয়েছে।

> যোগাশ্রয়ী প্রোগ্রামে সর্বোচ্চ/সর্বনিম্ন মান সবসময় কোনো শীর্ষবিন্দুতে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$শর্ত: x + y ≤ 10, x ≤ 5, y ≤ 6, x ≥ 0, y ≥ 0। z = 3x + 1y এর সর্বোচ্চ মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"20"},{"key":"b","text":"18"},{"key":"c","text":"30"},{"key":"d","text":"21"}]$j$::jsonb, 'engine:AM2.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 3) and not exists (select 1 from questions x where x.body = $j$শর্ত: x + y ≤ 10, x ≤ 5, y ≤ 6, x ≥ 0, y ≥ 0। z = 3x + 1y এর সর্বোচ্চ মান কত?$j$ and x.source_note = 'engine:AM2.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$শীর্ষবিন্দু: (0, 0), (5, 0), (5, 5), (4, 6), (0, 6)।
z এর মান তুলনা করে সর্বোচ্চ = 20।

অন্যগুলো কেন নয়:
- **খ:** সর্বোচ্চ মান চাওয়া হয়েছে।
- **গ:** x = a সম্ভব নয় (x ≤ b)।
- **ঘ:** (b, c) বিন্দু সম্ভাব্য অঞ্চলের বাইরে (b + c > a)।

> যোগাশ্রয়ী প্রোগ্রামে সর্বোচ্চ/সর্বনিম্ন মান সবসময় কোনো শীর্ষবিন্দুতে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$শর্ত: x + y ≤ 10, x ≤ 6, y ≤ 5, x ≥ 0, y ≥ 0। z = 5x + 2y এর সর্বোচ্চ মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"40"},{"key":"b","text":"38"},{"key":"c","text":"50"},{"key":"d","text":"35"}]$j$::jsonb, 'engine:AM2.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 3) and not exists (select 1 from questions x where x.body = $j$শর্ত: x + y ≤ 10, x ≤ 6, y ≤ 5, x ≥ 0, y ≥ 0। z = 5x + 2y এর সর্বোচ্চ মান কত?$j$ and x.source_note = 'engine:AM2.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$শীর্ষবিন্দু: (0, 0), (6, 0), (6, 4), (5, 5), (0, 5)।
z এর মান তুলনা করে সর্বোচ্চ = 38।

অন্যগুলো কেন নয়:
- **ক:** (b, c) বিন্দু সম্ভাব্য অঞ্চলের বাইরে (b + c > a)।
- **গ:** x = a সম্ভব নয় (x ≤ b)।
- **ঘ:** সর্বোচ্চ মান চাওয়া হয়েছে।

> যোগাশ্রয়ী প্রোগ্রামে সর্বোচ্চ/সর্বনিম্ন মান সবসময় কোনো শীর্ষবিন্দুতে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$শর্ত: x + y ≤ 8, x ≤ 4, y ≤ 5, x ≥ 0, y ≥ 0। z = 2x + 1y এর সর্বোচ্চ মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"16"},{"key":"b","text":"11"},{"key":"c","text":"13"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:AM2.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 3) and not exists (select 1 from questions x where x.body = $j$শর্ত: x + y ≤ 8, x ≤ 4, y ≤ 5, x ≥ 0, y ≥ 0। z = 2x + 1y এর সর্বোচ্চ মান কত?$j$ and x.source_note = 'engine:AM2.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$শীর্ষবিন্দু: (0, 0), (4, 0), (4, 4), (3, 5), (0, 5)।
z এর মান তুলনা করে সর্বোচ্চ = 12।

অন্যগুলো কেন নয়:
- **ক:** x = a সম্ভব নয় (x ≤ b)।
- **খ:** সর্বোচ্চ মান চাওয়া হয়েছে।
- **গ:** (b, c) বিন্দু সম্ভাব্য অঞ্চলের বাইরে (b + c > a)।

> যোগাশ্রয়ী প্রোগ্রামে সর্বোচ্চ/সর্বনিম্ন মান সবসময় কোনো শীর্ষবিন্দুতে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$শর্ত: x + y ≤ 8, x ≤ 5, y ≤ 5, x ≥ 0, y ≥ 0। z = 5x + 4y এর সর্বোচ্চ মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"37"},{"key":"b","text":"40"},{"key":"c","text":"35"},{"key":"d","text":"45"}]$j$::jsonb, 'engine:AM2.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 3) and not exists (select 1 from questions x where x.body = $j$শর্ত: x + y ≤ 8, x ≤ 5, y ≤ 5, x ≥ 0, y ≥ 0। z = 5x + 4y এর সর্বোচ্চ মান কত?$j$ and x.source_note = 'engine:AM2.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$শীর্ষবিন্দু: (0, 0), (5, 0), (5, 3), (3, 5), (0, 5)।
z এর মান তুলনা করে সর্বোচ্চ = 37।

অন্যগুলো কেন নয়:
- **খ:** x = a সম্ভব নয় (x ≤ b)।
- **গ:** সর্বোচ্চ মান চাওয়া হয়েছে।
- **ঘ:** (b, c) বিন্দু সম্ভাব্য অঞ্চলের বাইরে (b + c > a)।

> যোগাশ্রয়ী প্রোগ্রামে সর্বোচ্চ/সর্বনিম্ন মান সবসময় কোনো শীর্ষবিন্দুতে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM2.2.1.t001', pg_temp.tid('hmath2', 2, 1), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM2.2.1.t001","topic":1,"level":3,"vars":{"a":{"set":[2,3,4]},"b":{"set":[3,4,6]},"c":{"set":[12,24]}},"variants":[{"stems":["{a}x + {b}y ≤ {c}, x ≥ 0, y ≥ 0 দ্বারা নির্দিষ্ট অঞ্চলের ক্ষেত্রফল কত বর্গ একক?"],"answer":"c*c/(2*a*b)","format":"r2","positive":true,"distractors":[{"expr":"c*c/(a*b)","why":"ত্রিভুজ — ½।"},{"expr":"c/(2*a*b)","why":"ছেদকদ্বয় c/a ও c/b।"},{"expr":"c*c/(2*(a + b))","why":"ছেদকের গুণফলের অর্ধেক।"}],"solution":["x-ছেদক = {c}/{a}, y-ছেদক = {c}/{b}।","ক্ষেত্রফল = ½ × {=c/a|r2} × {=c/b|r2} ≈ {=c*c/(2*a*b)|r2}।"],"unit":"বর্গ একক"}],"concept":["প্রথম চতুর্ভাগে রেখার নিচের অঞ্চল একটি সমকোণী ত্রিভুজ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2x + 4y ≤ 24, x ≥ 0, y ≥ 0 দ্বারা নির্দিষ্ট অঞ্চলের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"36 বর্গ একক"},{"key":"b","text":"1.5 বর্গ একক"},{"key":"c","text":"48 বর্গ একক"},{"key":"d","text":"72 বর্গ একক"}]$j$::jsonb, 'engine:AM2.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$2x + 4y ≤ 24, x ≥ 0, y ≥ 0 দ্বারা নির্দিষ্ট অঞ্চলের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:AM2.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$x-ছেদক = 24/2, y-ছেদক = 24/4।
ক্ষেত্রফল = ½ × 12 × 6 ≈ 36।

অন্যগুলো কেন নয়:
- **খ:** ছেদকদ্বয় c/a ও c/b।
- **গ:** ছেদকের গুণফলের অর্ধেক।
- **ঘ:** ত্রিভুজ — ½।

> প্রথম চতুর্ভাগে রেখার নিচের অঞ্চল একটি সমকোণী ত্রিভুজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3x + 6y ≤ 24, x ≥ 0, y ≥ 0 দ্বারা নির্দিষ্ট অঞ্চলের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8 বর্গ একক"},{"key":"b","text":"0.67 বর্গ একক"},{"key":"c","text":"16 বর্গ একক"},{"key":"d","text":"32 বর্গ একক"}]$j$::jsonb, 'engine:AM2.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$3x + 6y ≤ 24, x ≥ 0, y ≥ 0 দ্বারা নির্দিষ্ট অঞ্চলের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:AM2.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$x-ছেদক = 24/3, y-ছেদক = 24/6।
ক্ষেত্রফল = ½ × 8 × 4 ≈ 16।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** ছেদকদ্বয় c/a ও c/b।
- **ঘ:** ত্রিভুজ — ½।

> প্রথম চতুর্ভাগে রেখার নিচের অঞ্চল একটি সমকোণী ত্রিভুজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2x + 3y ≤ 24, x ≥ 0, y ≥ 0 দ্বারা নির্দিষ্ট অঞ্চলের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2 বর্গ একক"},{"key":"b","text":"96 বর্গ একক"},{"key":"c","text":"48 বর্গ একক"},{"key":"d","text":"57.6 বর্গ একক"}]$j$::jsonb, 'engine:AM2.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$2x + 3y ≤ 24, x ≥ 0, y ≥ 0 দ্বারা নির্দিষ্ট অঞ্চলের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:AM2.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$x-ছেদক = 24/2, y-ছেদক = 24/3।
ক্ষেত্রফল = ½ × 12 × 8 ≈ 48।

অন্যগুলো কেন নয়:
- **ক:** ছেদকদ্বয় c/a ও c/b।
- **খ:** ত্রিভুজ — ½।
- **ঘ:** ছেদকের গুণফলের অর্ধেক।

> প্রথম চতুর্ভাগে রেখার নিচের অঞ্চল একটি সমকোণী ত্রিভুজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2x + 3y ≤ 24, x ≥ 0, y ≥ 0 দ্বারা নির্দিষ্ট অঞ্চলের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"57.6 বর্গ একক"},{"key":"b","text":"48 বর্গ একক"},{"key":"c","text":"96 বর্গ একক"},{"key":"d","text":"2 বর্গ একক"}]$j$::jsonb, 'engine:AM2.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$2x + 3y ≤ 24, x ≥ 0, y ≥ 0 দ্বারা নির্দিষ্ট অঞ্চলের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:AM2.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$x-ছেদক = 24/2, y-ছেদক = 24/3।
ক্ষেত্রফল = ½ × 12 × 8 ≈ 48।

অন্যগুলো কেন নয়:
- **ক:** ছেদকের গুণফলের অর্ধেক।
- **গ:** ত্রিভুজ — ½।
- **ঘ:** ছেদকদ্বয় c/a ও c/b।

> প্রথম চতুর্ভাগে রেখার নিচের অঞ্চল একটি সমকোণী ত্রিভুজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2x + 3y ≤ 24, x ≥ 0, y ≥ 0 দ্বারা নির্দিষ্ট অঞ্চলের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"57.6 বর্গ একক"},{"key":"b","text":"96 বর্গ একক"},{"key":"c","text":"2 বর্গ একক"},{"key":"d","text":"48 বর্গ একক"}]$j$::jsonb, 'engine:AM2.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$2x + 3y ≤ 24, x ≥ 0, y ≥ 0 দ্বারা নির্দিষ্ট অঞ্চলের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:AM2.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$x-ছেদক = 24/2, y-ছেদক = 24/3।
ক্ষেত্রফল = ½ × 12 × 8 ≈ 48।

অন্যগুলো কেন নয়:
- **ক:** ছেদকের গুণফলের অর্ধেক।
- **খ:** ত্রিভুজ — ½।
- **গ:** ছেদকদ্বয় c/a ও c/b।

> প্রথম চতুর্ভাগে রেখার নিচের অঞ্চল একটি সমকোণী ত্রিভুজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4x + 3y ≤ 24, x ≥ 0, y ≥ 0 দ্বারা নির্দিষ্ট অঞ্চলের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"41.14 বর্গ একক"},{"key":"b","text":"1 বর্গ একক"},{"key":"c","text":"24 বর্গ একক"},{"key":"d","text":"48 বর্গ একক"}]$j$::jsonb, 'engine:AM2.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$4x + 3y ≤ 24, x ≥ 0, y ≥ 0 দ্বারা নির্দিষ্ট অঞ্চলের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:AM2.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$x-ছেদক = 24/4, y-ছেদক = 24/3।
ক্ষেত্রফল = ½ × 6 × 8 ≈ 24।

অন্যগুলো কেন নয়:
- **ক:** ছেদকের গুণফলের অর্ধেক।
- **খ:** ছেদকদ্বয় c/a ও c/b।
- **ঘ:** ত্রিভুজ — ½।

> প্রথম চতুর্ভাগে রেখার নিচের অঞ্চল একটি সমকোণী ত্রিভুজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2x + 3y ≤ 12, x ≥ 0, y ≥ 0 দ্বারা নির্দিষ্ট অঞ্চলের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"12 বর্গ একক"},{"key":"b","text":"14.4 বর্গ একক"},{"key":"c","text":"24 বর্গ একক"},{"key":"d","text":"1 বর্গ একক"}]$j$::jsonb, 'engine:AM2.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$2x + 3y ≤ 12, x ≥ 0, y ≥ 0 দ্বারা নির্দিষ্ট অঞ্চলের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:AM2.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$x-ছেদক = 12/2, y-ছেদক = 12/3।
ক্ষেত্রফল = ½ × 6 × 4 ≈ 12।

অন্যগুলো কেন নয়:
- **খ:** ছেদকের গুণফলের অর্ধেক।
- **গ:** ত্রিভুজ — ½।
- **ঘ:** ছেদকদ্বয় c/a ও c/b।

> প্রথম চতুর্ভাগে রেখার নিচের অঞ্চল একটি সমকোণী ত্রিভুজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3x + 6y ≤ 12, x ≥ 0, y ≥ 0 দ্বারা নির্দিষ্ট অঞ্চলের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8 বর্গ একক"},{"key":"b","text":"0.33 বর্গ একক"},{"key":"c","text":"2 বর্গ একক"},{"key":"d","text":"4 বর্গ একক"}]$j$::jsonb, 'engine:AM2.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$3x + 6y ≤ 12, x ≥ 0, y ≥ 0 দ্বারা নির্দিষ্ট অঞ্চলের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:AM2.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$x-ছেদক = 12/3, y-ছেদক = 12/6।
ক্ষেত্রফল = ½ × 4 × 2 ≈ 4।

অন্যগুলো কেন নয়:
- **ক:** ত্রিভুজ — ½।
- **খ:** ছেদকদ্বয় c/a ও c/b।
- **গ:** A common slip value — recheck each step.

> প্রথম চতুর্ভাগে রেখার নিচের অঞ্চল একটি সমকোণী ত্রিভুজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3x + 6y ≤ 24, x ≥ 0, y ≥ 0 দ্বারা নির্দিষ্ট অঞ্চলের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.67 বর্গ একক"},{"key":"b","text":"32 বর্গ একক"},{"key":"c","text":"16 বর্গ একক"},{"key":"d","text":"8 বর্গ একক"}]$j$::jsonb, 'engine:AM2.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$3x + 6y ≤ 24, x ≥ 0, y ≥ 0 দ্বারা নির্দিষ্ট অঞ্চলের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:AM2.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$x-ছেদক = 24/3, y-ছেদক = 24/6।
ক্ষেত্রফল = ½ × 8 × 4 ≈ 16।

অন্যগুলো কেন নয়:
- **ক:** ছেদকদ্বয় c/a ও c/b।
- **খ:** ত্রিভুজ — ½।
- **ঘ:** A common slip value — recheck each step.

> প্রথম চতুর্ভাগে রেখার নিচের অঞ্চল একটি সমকোণী ত্রিভুজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4x + 4y ≤ 12, x ≥ 0, y ≥ 0 দ্বারা নির্দিষ্ট অঞ্চলের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.38 বর্গ একক"},{"key":"b","text":"9 বর্গ একক"},{"key":"c","text":"2.25 বর্গ একক"},{"key":"d","text":"4.5 বর্গ একক"}]$j$::jsonb, 'engine:AM2.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 1) and not exists (select 1 from questions x where x.body = $j$4x + 4y ≤ 12, x ≥ 0, y ≥ 0 দ্বারা নির্দিষ্ট অঞ্চলের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:AM2.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$x-ছেদক = 12/4, y-ছেদক = 12/4।
ক্ষেত্রফল = ½ × 3 × 3 ≈ 4.5।

অন্যগুলো কেন নয়:
- **ক:** ছেদকদ্বয় c/a ও c/b।
- **খ:** ত্রিভুজ — ½।
- **গ:** A common slip value — recheck each step.

> প্রথম চতুর্ভাগে রেখার নিচের অঞ্চল একটি সমকোণী ত্রিভুজ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM2.2.2.t001', pg_temp.tid('hmath2', 2, 2), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM2.2.2.t001","topic":2,"level":3,"vars":{"p":{"set":[20,30,40]},"q":{"set":[30,50]},"h":{"set":[40,60]},"x":{"set":[10,15]}},"variants":[{"stems":["একটি কারখানায় A পণ্যে প্রতি একক {p} টাকা ও B পণ্যে {q} টাকা লাভ। মোট {h} একক তৈরি করা যায় এবং B পণ্য সর্বোচ্চ {x} একক বিক্রি হয়। সর্বোচ্চ লাভ কত টাকা?"],"answer":"q*x + p*(h - x)","format":"int","positive":true,"distractors":[{"expr":"q*h","why":"B এর বিক্রয়সীমা আছে।"},{"expr":"p*h","why":"বেশি লাভের B যতটা সম্ভব বানাও।"},{"expr":"q*x","why":"বাকি সক্ষমতায় A বানাও।"}],"solution":["B বেশি লাভজনক → B = {x}, A = {=h-x|int}।","লাভ = {q}×{x} + {p}×{=h-x|int} = {=q*x + p*(h - x)|int} টাকা।"],"unit":"টাকা"}],"concept":["উদ্দেশ্য ফাংশন + শর্তাবলি → সম্ভাব্য অঞ্চলের শীর্ষবিন্দু যাচাই।"],"constraints":["q > p","x < h"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কারখানায় A পণ্যে প্রতি একক 20 টাকা ও B পণ্যে 50 টাকা লাভ। মোট 40 একক তৈরি করা যায় এবং B পণ্য সর্বোচ্চ 15 একক বিক্রি হয়। সর্বোচ্চ লাভ কত টাকা?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1250 টাকা"},{"key":"b","text":"750 টাকা"},{"key":"c","text":"2000 টাকা"},{"key":"d","text":"800 টাকা"}]$j$::jsonb, 'engine:AM2.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 2) and not exists (select 1 from questions x where x.body = $j$একটি কারখানায় A পণ্যে প্রতি একক 20 টাকা ও B পণ্যে 50 টাকা লাভ। মোট 40 একক তৈরি করা যায় এবং B পণ্য সর্বোচ্চ 15 একক বিক্রি হয়। সর্বোচ্চ লাভ কত টাকা?$j$ and x.source_note = 'engine:AM2.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$B বেশি লাভজনক → B = 15, A = 25।
লাভ = 50×15 + 20×25 = 1250 টাকা।

অন্যগুলো কেন নয়:
- **খ:** বাকি সক্ষমতায় A বানাও।
- **গ:** B এর বিক্রয়সীমা আছে।
- **ঘ:** বেশি লাভের B যতটা সম্ভব বানাও।

> উদ্দেশ্য ফাংশন + শর্তাবলি → সম্ভাব্য অঞ্চলের শীর্ষবিন্দু যাচাই।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কারখানায় A পণ্যে প্রতি একক 20 টাকা ও B পণ্যে 50 টাকা লাভ। মোট 40 একক তৈরি করা যায় এবং B পণ্য সর্বোচ্চ 15 একক বিক্রি হয়। সর্বোচ্চ লাভ কত টাকা?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2000 টাকা"},{"key":"b","text":"750 টাকা"},{"key":"c","text":"800 টাকা"},{"key":"d","text":"1250 টাকা"}]$j$::jsonb, 'engine:AM2.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 2) and not exists (select 1 from questions x where x.body = $j$একটি কারখানায় A পণ্যে প্রতি একক 20 টাকা ও B পণ্যে 50 টাকা লাভ। মোট 40 একক তৈরি করা যায় এবং B পণ্য সর্বোচ্চ 15 একক বিক্রি হয়। সর্বোচ্চ লাভ কত টাকা?$j$ and x.source_note = 'engine:AM2.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$B বেশি লাভজনক → B = 15, A = 25।
লাভ = 50×15 + 20×25 = 1250 টাকা।

অন্যগুলো কেন নয়:
- **ক:** B এর বিক্রয়সীমা আছে।
- **খ:** বাকি সক্ষমতায় A বানাও।
- **গ:** বেশি লাভের B যতটা সম্ভব বানাও।

> উদ্দেশ্য ফাংশন + শর্তাবলি → সম্ভাব্য অঞ্চলের শীর্ষবিন্দু যাচাই।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কারখানায় A পণ্যে প্রতি একক 20 টাকা ও B পণ্যে 30 টাকা লাভ। মোট 40 একক তৈরি করা যায় এবং B পণ্য সর্বোচ্চ 10 একক বিক্রি হয়। সর্বোচ্চ লাভ কত টাকা?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1200 টাকা"},{"key":"b","text":"300 টাকা"},{"key":"c","text":"900 টাকা"},{"key":"d","text":"800 টাকা"}]$j$::jsonb, 'engine:AM2.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 2) and not exists (select 1 from questions x where x.body = $j$একটি কারখানায় A পণ্যে প্রতি একক 20 টাকা ও B পণ্যে 30 টাকা লাভ। মোট 40 একক তৈরি করা যায় এবং B পণ্য সর্বোচ্চ 10 একক বিক্রি হয়। সর্বোচ্চ লাভ কত টাকা?$j$ and x.source_note = 'engine:AM2.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$B বেশি লাভজনক → B = 10, A = 30।
লাভ = 30×10 + 20×30 = 900 টাকা।

অন্যগুলো কেন নয়:
- **ক:** B এর বিক্রয়সীমা আছে।
- **খ:** বাকি সক্ষমতায় A বানাও।
- **ঘ:** বেশি লাভের B যতটা সম্ভব বানাও।

> উদ্দেশ্য ফাংশন + শর্তাবলি → সম্ভাব্য অঞ্চলের শীর্ষবিন্দু যাচাই।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কারখানায় A পণ্যে প্রতি একক 20 টাকা ও B পণ্যে 50 টাকা লাভ। মোট 60 একক তৈরি করা যায় এবং B পণ্য সর্বোচ্চ 15 একক বিক্রি হয়। সর্বোচ্চ লাভ কত টাকা?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3000 টাকা"},{"key":"b","text":"750 টাকা"},{"key":"c","text":"1650 টাকা"},{"key":"d","text":"1200 টাকা"}]$j$::jsonb, 'engine:AM2.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 2) and not exists (select 1 from questions x where x.body = $j$একটি কারখানায় A পণ্যে প্রতি একক 20 টাকা ও B পণ্যে 50 টাকা লাভ। মোট 60 একক তৈরি করা যায় এবং B পণ্য সর্বোচ্চ 15 একক বিক্রি হয়। সর্বোচ্চ লাভ কত টাকা?$j$ and x.source_note = 'engine:AM2.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$B বেশি লাভজনক → B = 15, A = 45।
লাভ = 50×15 + 20×45 = 1650 টাকা।

অন্যগুলো কেন নয়:
- **ক:** B এর বিক্রয়সীমা আছে।
- **খ:** বাকি সক্ষমতায় A বানাও।
- **ঘ:** বেশি লাভের B যতটা সম্ভব বানাও।

> উদ্দেশ্য ফাংশন + শর্তাবলি → সম্ভাব্য অঞ্চলের শীর্ষবিন্দু যাচাই।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কারখানায় A পণ্যে প্রতি একক 20 টাকা ও B পণ্যে 50 টাকা লাভ। মোট 60 একক তৈরি করা যায় এবং B পণ্য সর্বোচ্চ 15 একক বিক্রি হয়। সর্বোচ্চ লাভ কত টাকা?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"750 টাকা"},{"key":"b","text":"3000 টাকা"},{"key":"c","text":"1650 টাকা"},{"key":"d","text":"1200 টাকা"}]$j$::jsonb, 'engine:AM2.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 2) and not exists (select 1 from questions x where x.body = $j$একটি কারখানায় A পণ্যে প্রতি একক 20 টাকা ও B পণ্যে 50 টাকা লাভ। মোট 60 একক তৈরি করা যায় এবং B পণ্য সর্বোচ্চ 15 একক বিক্রি হয়। সর্বোচ্চ লাভ কত টাকা?$j$ and x.source_note = 'engine:AM2.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$B বেশি লাভজনক → B = 15, A = 45।
লাভ = 50×15 + 20×45 = 1650 টাকা।

অন্যগুলো কেন নয়:
- **ক:** বাকি সক্ষমতায় A বানাও।
- **খ:** B এর বিক্রয়সীমা আছে।
- **ঘ:** বেশি লাভের B যতটা সম্ভব বানাও।

> উদ্দেশ্য ফাংশন + শর্তাবলি → সম্ভাব্য অঞ্চলের শীর্ষবিন্দু যাচাই।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কারখানায় A পণ্যে প্রতি একক 40 টাকা ও B পণ্যে 50 টাকা লাভ। মোট 60 একক তৈরি করা যায় এবং B পণ্য সর্বোচ্চ 10 একক বিক্রি হয়। সর্বোচ্চ লাভ কত টাকা?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2500 টাকা"},{"key":"b","text":"3000 টাকা"},{"key":"c","text":"2400 টাকা"},{"key":"d","text":"500 টাকা"}]$j$::jsonb, 'engine:AM2.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 2) and not exists (select 1 from questions x where x.body = $j$একটি কারখানায় A পণ্যে প্রতি একক 40 টাকা ও B পণ্যে 50 টাকা লাভ। মোট 60 একক তৈরি করা যায় এবং B পণ্য সর্বোচ্চ 10 একক বিক্রি হয়। সর্বোচ্চ লাভ কত টাকা?$j$ and x.source_note = 'engine:AM2.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$B বেশি লাভজনক → B = 10, A = 50।
লাভ = 50×10 + 40×50 = 2500 টাকা।

অন্যগুলো কেন নয়:
- **খ:** B এর বিক্রয়সীমা আছে।
- **গ:** বেশি লাভের B যতটা সম্ভব বানাও।
- **ঘ:** বাকি সক্ষমতায় A বানাও।

> উদ্দেশ্য ফাংশন + শর্তাবলি → সম্ভাব্য অঞ্চলের শীর্ষবিন্দু যাচাই।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কারখানায় A পণ্যে প্রতি একক 30 টাকা ও B পণ্যে 50 টাকা লাভ। মোট 40 একক তৈরি করা যায় এবং B পণ্য সর্বোচ্চ 15 একক বিক্রি হয়। সর্বোচ্চ লাভ কত টাকা?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"750 টাকা"},{"key":"b","text":"1200 টাকা"},{"key":"c","text":"1500 টাকা"},{"key":"d","text":"2000 টাকা"}]$j$::jsonb, 'engine:AM2.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 2) and not exists (select 1 from questions x where x.body = $j$একটি কারখানায় A পণ্যে প্রতি একক 30 টাকা ও B পণ্যে 50 টাকা লাভ। মোট 40 একক তৈরি করা যায় এবং B পণ্য সর্বোচ্চ 15 একক বিক্রি হয়। সর্বোচ্চ লাভ কত টাকা?$j$ and x.source_note = 'engine:AM2.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$B বেশি লাভজনক → B = 15, A = 25।
লাভ = 50×15 + 30×25 = 1500 টাকা।

অন্যগুলো কেন নয়:
- **ক:** বাকি সক্ষমতায় A বানাও।
- **খ:** বেশি লাভের B যতটা সম্ভব বানাও।
- **ঘ:** B এর বিক্রয়সীমা আছে।

> উদ্দেশ্য ফাংশন + শর্তাবলি → সম্ভাব্য অঞ্চলের শীর্ষবিন্দু যাচাই।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কারখানায় A পণ্যে প্রতি একক 20 টাকা ও B পণ্যে 50 টাকা লাভ। মোট 60 একক তৈরি করা যায় এবং B পণ্য সর্বোচ্চ 10 একক বিক্রি হয়। সর্বোচ্চ লাভ কত টাকা?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1500 টাকা"},{"key":"b","text":"1200 টাকা"},{"key":"c","text":"3000 টাকা"},{"key":"d","text":"500 টাকা"}]$j$::jsonb, 'engine:AM2.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 2) and not exists (select 1 from questions x where x.body = $j$একটি কারখানায় A পণ্যে প্রতি একক 20 টাকা ও B পণ্যে 50 টাকা লাভ। মোট 60 একক তৈরি করা যায় এবং B পণ্য সর্বোচ্চ 10 একক বিক্রি হয়। সর্বোচ্চ লাভ কত টাকা?$j$ and x.source_note = 'engine:AM2.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$B বেশি লাভজনক → B = 10, A = 50।
লাভ = 50×10 + 20×50 = 1500 টাকা।

অন্যগুলো কেন নয়:
- **খ:** বেশি লাভের B যতটা সম্ভব বানাও।
- **গ:** B এর বিক্রয়সীমা আছে।
- **ঘ:** বাকি সক্ষমতায় A বানাও।

> উদ্দেশ্য ফাংশন + শর্তাবলি → সম্ভাব্য অঞ্চলের শীর্ষবিন্দু যাচাই।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কারখানায় A পণ্যে প্রতি একক 20 টাকা ও B পণ্যে 50 টাকা লাভ। মোট 40 একক তৈরি করা যায় এবং B পণ্য সর্বোচ্চ 15 একক বিক্রি হয়। সর্বোচ্চ লাভ কত টাকা?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"800 টাকা"},{"key":"b","text":"1250 টাকা"},{"key":"c","text":"2000 টাকা"},{"key":"d","text":"750 টাকা"}]$j$::jsonb, 'engine:AM2.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 2) and not exists (select 1 from questions x where x.body = $j$একটি কারখানায় A পণ্যে প্রতি একক 20 টাকা ও B পণ্যে 50 টাকা লাভ। মোট 40 একক তৈরি করা যায় এবং B পণ্য সর্বোচ্চ 15 একক বিক্রি হয়। সর্বোচ্চ লাভ কত টাকা?$j$ and x.source_note = 'engine:AM2.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$B বেশি লাভজনক → B = 15, A = 25।
লাভ = 50×15 + 20×25 = 1250 টাকা।

অন্যগুলো কেন নয়:
- **ক:** বেশি লাভের B যতটা সম্ভব বানাও।
- **গ:** B এর বিক্রয়সীমা আছে।
- **ঘ:** বাকি সক্ষমতায় A বানাও।

> উদ্দেশ্য ফাংশন + শর্তাবলি → সম্ভাব্য অঞ্চলের শীর্ষবিন্দু যাচাই।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কারখানায় A পণ্যে প্রতি একক 20 টাকা ও B পণ্যে 30 টাকা লাভ। মোট 60 একক তৈরি করা যায় এবং B পণ্য সর্বোচ্চ 15 একক বিক্রি হয়। সর্বোচ্চ লাভ কত টাকা?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"450 টাকা"},{"key":"b","text":"1350 টাকা"},{"key":"c","text":"1200 টাকা"},{"key":"d","text":"1800 টাকা"}]$j$::jsonb, 'engine:AM2.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 2, 2) and not exists (select 1 from questions x where x.body = $j$একটি কারখানায় A পণ্যে প্রতি একক 20 টাকা ও B পণ্যে 30 টাকা লাভ। মোট 60 একক তৈরি করা যায় এবং B পণ্য সর্বোচ্চ 15 একক বিক্রি হয়। সর্বোচ্চ লাভ কত টাকা?$j$ and x.source_note = 'engine:AM2.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$B বেশি লাভজনক → B = 15, A = 45।
লাভ = 30×15 + 20×45 = 1350 টাকা।

অন্যগুলো কেন নয়:
- **ক:** বাকি সক্ষমতায় A বানাও।
- **গ:** বেশি লাভের B যতটা সম্ভব বানাও।
- **ঘ:** B এর বিক্রয়সীমা আছে।

> উদ্দেশ্য ফাংশন + শর্তাবলি → সম্ভাব্য অঞ্চলের শীর্ষবিন্দু যাচাই।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM2.3.2.t001', pg_temp.tid('hmath2', 3, 2), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM2.3.2.t001","topic":2,"level":3,"vars":{"a":{"set":[1,2,3]},"b":{"set":[1,2,4]},"c":{"set":[2,3]},"d":{"set":[1,-1,2]}},"variants":[{"stems":["z = ({a} + {b}i)({c} + ({d})i) জটিল সংখ্যার মডুলাস কত?"],"answer":"sqrt((a*a + b*b)*(c*c + d*d))","format":"r2","positive":true,"distractors":[{"expr":"sqrt(a*a + b*b) + sqrt(c*c + d*d)","why":"|z₁z₂| = |z₁||z₂|, যোগ নয়।"},{"expr":"(a*a + b*b)*(c*c + d*d)","why":"বর্গমূল নাও।"},{"expr":"sqrt((a*c)^2 + (b*d)^2)","why":"আগে গুণ করে বাস্তব ও কাল্পনিক অংশ ঠিক করো।"}],"solution":["|z| = |{a} + {b}i| × |{c} + ({d})i| = √{=a*a + b*b|int} × √{=c*c + d*d|int}।","≈ {=sqrt((a*a + b*b)*(c*c + d*d))|r2}।"]}],"concept":["গুণফলের মডুলাস = মডুলাসের গুণফল।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$z = (1 + 4i)(3 + (−1)i) জটিল সংখ্যার মডুলাস কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"13.04"},{"key":"b","text":"170"},{"key":"c","text":"7.29"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:AM2.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$z = (1 + 4i)(3 + (−1)i) জটিল সংখ্যার মডুলাস কত?$j$ and x.source_note = 'engine:AM2.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$|z| = |1 + 4i| × |3 + (−1)i| = √17 × √10।
≈ 13.04।

অন্যগুলো কেন নয়:
- **খ:** বর্গমূল নাও।
- **গ:** |z₁z₂| = |z₁||z₂|, যোগ নয়।
- **ঘ:** আগে গুণ করে বাস্তব ও কাল্পনিক অংশ ঠিক করো।

> গুণফলের মডুলাস = মডুলাসের গুণফল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$z = (2 + 2i)(3 + (1)i) জটিল সংখ্যার মডুলাস কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8.94"},{"key":"b","text":"6.32"},{"key":"c","text":"80"},{"key":"d","text":"5.99"}]$j$::jsonb, 'engine:AM2.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$z = (2 + 2i)(3 + (1)i) জটিল সংখ্যার মডুলাস কত?$j$ and x.source_note = 'engine:AM2.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$|z| = |2 + 2i| × |3 + (1)i| = √8 × √10।
≈ 8.94।

অন্যগুলো কেন নয়:
- **খ:** আগে গুণ করে বাস্তব ও কাল্পনিক অংশ ঠিক করো।
- **গ:** বর্গমূল নাও।
- **ঘ:** |z₁z₂| = |z₁||z₂|, যোগ নয়।

> গুণফলের মডুলাস = মডুলাসের গুণফল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$z = (2 + 4i)(2 + (−1)i) জটিল সংখ্যার মডুলাস কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6.71"},{"key":"b","text":"10"},{"key":"c","text":"100"},{"key":"d","text":"5.66"}]$j$::jsonb, 'engine:AM2.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$z = (2 + 4i)(2 + (−1)i) জটিল সংখ্যার মডুলাস কত?$j$ and x.source_note = 'engine:AM2.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$|z| = |2 + 4i| × |2 + (−1)i| = √20 × √5।
≈ 10।

অন্যগুলো কেন নয়:
- **ক:** |z₁z₂| = |z₁||z₂|, যোগ নয়।
- **গ:** বর্গমূল নাও।
- **ঘ:** আগে গুণ করে বাস্তব ও কাল্পনিক অংশ ঠিক করো।

> গুণফলের মডুলাস = মডুলাসের গুণফল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$z = (1 + 4i)(3 + (2)i) জটিল সংখ্যার মডুলাস কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"221"},{"key":"b","text":"14.87"},{"key":"c","text":"7.73"},{"key":"d","text":"8.54"}]$j$::jsonb, 'engine:AM2.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$z = (1 + 4i)(3 + (2)i) জটিল সংখ্যার মডুলাস কত?$j$ and x.source_note = 'engine:AM2.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$|z| = |1 + 4i| × |3 + (2)i| = √17 × √13।
≈ 14.87।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নাও।
- **গ:** |z₁z₂| = |z₁||z₂|, যোগ নয়।
- **ঘ:** আগে গুণ করে বাস্তব ও কাল্পনিক অংশ ঠিক করো।

> গুণফলের মডুলাস = মডুলাসের গুণফল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$z = (2 + 4i)(2 + (1)i) জটিল সংখ্যার মডুলাস কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"100"},{"key":"b","text":"5.66"},{"key":"c","text":"10"},{"key":"d","text":"6.71"}]$j$::jsonb, 'engine:AM2.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$z = (2 + 4i)(2 + (1)i) জটিল সংখ্যার মডুলাস কত?$j$ and x.source_note = 'engine:AM2.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$|z| = |2 + 4i| × |2 + (1)i| = √20 × √5।
≈ 10।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নাও।
- **খ:** আগে গুণ করে বাস্তব ও কাল্পনিক অংশ ঠিক করো।
- **ঘ:** |z₁z₂| = |z₁||z₂|, যোগ নয়।

> গুণফলের মডুলাস = মডুলাসের গুণফল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$z = (1 + 2i)(2 + (−1)i) জটিল সংখ্যার মডুলাস কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.83"},{"key":"b","text":"5"},{"key":"c","text":"25"},{"key":"d","text":"4.47"}]$j$::jsonb, 'engine:AM2.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$z = (1 + 2i)(2 + (−1)i) জটিল সংখ্যার মডুলাস কত?$j$ and x.source_note = 'engine:AM2.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$|z| = |1 + 2i| × |2 + (−1)i| = √5 × √5।
≈ 5।

অন্যগুলো কেন নয়:
- **ক:** আগে গুণ করে বাস্তব ও কাল্পনিক অংশ ঠিক করো।
- **গ:** বর্গমূল নাও।
- **ঘ:** |z₁z₂| = |z₁||z₂|, যোগ নয়।

> গুণফলের মডুলাস = মডুলাসের গুণফল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$z = (2 + 1i)(2 + (−1)i) জটিল সংখ্যার মডুলাস কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5"},{"key":"b","text":"4.47"},{"key":"c","text":"4.12"},{"key":"d","text":"25"}]$j$::jsonb, 'engine:AM2.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$z = (2 + 1i)(2 + (−1)i) জটিল সংখ্যার মডুলাস কত?$j$ and x.source_note = 'engine:AM2.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$|z| = |2 + 1i| × |2 + (−1)i| = √5 × √5।
≈ 5।

অন্যগুলো কেন নয়:
- **খ:** |z₁z₂| = |z₁||z₂|, যোগ নয়।
- **গ:** আগে গুণ করে বাস্তব ও কাল্পনিক অংশ ঠিক করো।
- **ঘ:** বর্গমূল নাও।

> গুণফলের মডুলাস = মডুলাসের গুণফল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$z = (2 + 1i)(3 + (−1)i) জটিল সংখ্যার মডুলাস কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5.4"},{"key":"b","text":"50"},{"key":"c","text":"6.08"},{"key":"d","text":"7.07"}]$j$::jsonb, 'engine:AM2.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$z = (2 + 1i)(3 + (−1)i) জটিল সংখ্যার মডুলাস কত?$j$ and x.source_note = 'engine:AM2.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$|z| = |2 + 1i| × |3 + (−1)i| = √5 × √10।
≈ 7.07।

অন্যগুলো কেন নয়:
- **ক:** |z₁z₂| = |z₁||z₂|, যোগ নয়।
- **খ:** বর্গমূল নাও।
- **গ:** আগে গুণ করে বাস্তব ও কাল্পনিক অংশ ঠিক করো।

> গুণফলের মডুলাস = মডুলাসের গুণফল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$z = (3 + 1i)(2 + (−1)i) জটিল সংখ্যার মডুলাস কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6.08"},{"key":"b","text":"50"},{"key":"c","text":"5.4"},{"key":"d","text":"7.07"}]$j$::jsonb, 'engine:AM2.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$z = (3 + 1i)(2 + (−1)i) জটিল সংখ্যার মডুলাস কত?$j$ and x.source_note = 'engine:AM2.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$|z| = |3 + 1i| × |2 + (−1)i| = √10 × √5।
≈ 7.07।

অন্যগুলো কেন নয়:
- **ক:** আগে গুণ করে বাস্তব ও কাল্পনিক অংশ ঠিক করো।
- **খ:** বর্গমূল নাও।
- **গ:** |z₁z₂| = |z₁||z₂|, যোগ নয়।

> গুণফলের মডুলাস = মডুলাসের গুণফল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$z = (1 + 1i)(3 + (1)i) জটিল সংখ্যার মডুলাস কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"20"},{"key":"b","text":"4.58"},{"key":"c","text":"4.47"},{"key":"d","text":"3.16"}]$j$::jsonb, 'engine:AM2.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$z = (1 + 1i)(3 + (1)i) জটিল সংখ্যার মডুলাস কত?$j$ and x.source_note = 'engine:AM2.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$|z| = |1 + 1i| × |3 + (1)i| = √2 × √10।
≈ 4.47।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নাও।
- **খ:** |z₁z₂| = |z₁||z₂|, যোগ নয়।
- **ঘ:** আগে গুণ করে বাস্তব ও কাল্পনিক অংশ ঠিক করো।

> গুণফলের মডুলাস = মডুলাসের গুণফল।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM2.3.2.t002', pg_temp.tid('hmath2', 3, 2), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM2.3.2.t002","topic":2,"level":3,"vars":{"a":{"set":[1,2,3]},"b":{"set":[1,2,3]}},"variants":[{"stems":["z = −{a} + {b}i এর মুখ্য আর্গুমেন্ট কত ডিগ্রি?"],"answer":"180 - atan(b/a)","format":"r1","positive":true,"distractors":[{"expr":"atan(b/a)","why":"বিন্দুটি দ্বিতীয় চতুর্ভাগে।"},{"expr":"-atan(b/a)","why":"কাল্পনিক অংশ ধনাত্মক।"},{"expr":"180 + atan(b/a)","why":"মুখ্য মান −180° থেকে 180°।"}],"solution":["tanα = {b}/{a} → α ≈ {=atan(b/a)|r1}°; দ্বিতীয় চতুর্ভাগ।","arg z = 180° − α ≈ {=180 - atan(b/a)|r1}°।"],"unit":"°"}],"concept":["চতুর্ভাগ দেখে আর্গুমেন্ট ঠিক করো।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$z = −3 + 1i এর মুখ্য আর্গুমেন্ট কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"161.6 °"},{"key":"b","text":"323.1 °"},{"key":"c","text":"18.4 °"},{"key":"d","text":"198.4 °"}]$j$::jsonb, 'engine:AM2.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$z = −3 + 1i এর মুখ্য আর্গুমেন্ট কত ডিগ্রি?$j$ and x.source_note = 'engine:AM2.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$tanα = 1/3 → α ≈ 18.4°; দ্বিতীয় চতুর্ভাগ।
arg z = 180° − α ≈ 161.6°।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** বিন্দুটি দ্বিতীয় চতুর্ভাগে।
- **ঘ:** মুখ্য মান −180° থেকে 180°।

> চতুর্ভাগ দেখে আর্গুমেন্ট ঠিক করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$z = −2 + 1i এর মুখ্য আর্গুমেন্ট কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"306.9 °"},{"key":"b","text":"153.4 °"},{"key":"c","text":"26.6 °"},{"key":"d","text":"206.6 °"}]$j$::jsonb, 'engine:AM2.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$z = −2 + 1i এর মুখ্য আর্গুমেন্ট কত ডিগ্রি?$j$ and x.source_note = 'engine:AM2.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$tanα = 1/2 → α ≈ 26.6°; দ্বিতীয় চতুর্ভাগ।
arg z = 180° − α ≈ 153.4°।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** বিন্দুটি দ্বিতীয় চতুর্ভাগে।
- **ঘ:** মুখ্য মান −180° থেকে 180°।

> চতুর্ভাগ দেখে আর্গুমেন্ট ঠিক করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$z = −3 + 1i এর মুখ্য আর্গুমেন্ট কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"323.1 °"},{"key":"b","text":"161.6 °"},{"key":"c","text":"18.4 °"},{"key":"d","text":"198.4 °"}]$j$::jsonb, 'engine:AM2.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$z = −3 + 1i এর মুখ্য আর্গুমেন্ট কত ডিগ্রি?$j$ and x.source_note = 'engine:AM2.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$tanα = 1/3 → α ≈ 18.4°; দ্বিতীয় চতুর্ভাগ।
arg z = 180° − α ≈ 161.6°।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** বিন্দুটি দ্বিতীয় চতুর্ভাগে।
- **ঘ:** মুখ্য মান −180° থেকে 180°।

> চতুর্ভাগ দেখে আর্গুমেন্ট ঠিক করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$z = −3 + 3i এর মুখ্য আর্গুমেন্ট কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"135 °"},{"key":"b","text":"45 °"},{"key":"c","text":"270 °"},{"key":"d","text":"225 °"}]$j$::jsonb, 'engine:AM2.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$z = −3 + 3i এর মুখ্য আর্গুমেন্ট কত ডিগ্রি?$j$ and x.source_note = 'engine:AM2.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$tanα = 3/3 → α ≈ 45°; দ্বিতীয় চতুর্ভাগ।
arg z = 180° − α ≈ 135°।

অন্যগুলো কেন নয়:
- **খ:** বিন্দুটি দ্বিতীয় চতুর্ভাগে।
- **গ:** A common slip value — recheck each step.
- **ঘ:** মুখ্য মান −180° থেকে 180°।

> চতুর্ভাগ দেখে আর্গুমেন্ট ঠিক করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$z = −1 + 2i এর মুখ্য আর্গুমেন্ট কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"63.4 °"},{"key":"b","text":"233.1 °"},{"key":"c","text":"116.6 °"},{"key":"d","text":"243.4 °"}]$j$::jsonb, 'engine:AM2.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$z = −1 + 2i এর মুখ্য আর্গুমেন্ট কত ডিগ্রি?$j$ and x.source_note = 'engine:AM2.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$tanα = 2/1 → α ≈ 63.4°; দ্বিতীয় চতুর্ভাগ।
arg z = 180° − α ≈ 116.6°।

অন্যগুলো কেন নয়:
- **ক:** বিন্দুটি দ্বিতীয় চতুর্ভাগে।
- **খ:** A common slip value — recheck each step.
- **ঘ:** মুখ্য মান −180° থেকে 180°।

> চতুর্ভাগ দেখে আর্গুমেন্ট ঠিক করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$z = −3 + 2i এর মুখ্য আর্গুমেন্ট কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"33.7 °"},{"key":"b","text":"292.6 °"},{"key":"c","text":"213.7 °"},{"key":"d","text":"146.3 °"}]$j$::jsonb, 'engine:AM2.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$z = −3 + 2i এর মুখ্য আর্গুমেন্ট কত ডিগ্রি?$j$ and x.source_note = 'engine:AM2.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$tanα = 2/3 → α ≈ 33.7°; দ্বিতীয় চতুর্ভাগ।
arg z = 180° − α ≈ 146.3°।

অন্যগুলো কেন নয়:
- **ক:** বিন্দুটি দ্বিতীয় চতুর্ভাগে।
- **খ:** A common slip value — recheck each step.
- **গ:** মুখ্য মান −180° থেকে 180°।

> চতুর্ভাগ দেখে আর্গুমেন্ট ঠিক করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$z = −3 + 1i এর মুখ্য আর্গুমেন্ট কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"161.6 °"},{"key":"b","text":"198.4 °"},{"key":"c","text":"18.4 °"},{"key":"d","text":"323.1 °"}]$j$::jsonb, 'engine:AM2.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$z = −3 + 1i এর মুখ্য আর্গুমেন্ট কত ডিগ্রি?$j$ and x.source_note = 'engine:AM2.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$tanα = 1/3 → α ≈ 18.4°; দ্বিতীয় চতুর্ভাগ।
arg z = 180° − α ≈ 161.6°।

অন্যগুলো কেন নয়:
- **খ:** মুখ্য মান −180° থেকে 180°।
- **গ:** বিন্দুটি দ্বিতীয় চতুর্ভাগে।
- **ঘ:** A common slip value — recheck each step.

> চতুর্ভাগ দেখে আর্গুমেন্ট ঠিক করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$z = −2 + 3i এর মুখ্য আর্গুমেন্ট কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"236.3 °"},{"key":"b","text":"247.4 °"},{"key":"c","text":"123.7 °"},{"key":"d","text":"56.3 °"}]$j$::jsonb, 'engine:AM2.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$z = −2 + 3i এর মুখ্য আর্গুমেন্ট কত ডিগ্রি?$j$ and x.source_note = 'engine:AM2.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$tanα = 3/2 → α ≈ 56.3°; দ্বিতীয় চতুর্ভাগ।
arg z = 180° − α ≈ 123.7°।

অন্যগুলো কেন নয়:
- **ক:** মুখ্য মান −180° থেকে 180°।
- **খ:** A common slip value — recheck each step.
- **ঘ:** বিন্দুটি দ্বিতীয় চতুর্ভাগে।

> চতুর্ভাগ দেখে আর্গুমেন্ট ঠিক করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$z = −1 + 2i এর মুখ্য আর্গুমেন্ট কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"116.6 °"},{"key":"b","text":"233.1 °"},{"key":"c","text":"243.4 °"},{"key":"d","text":"63.4 °"}]$j$::jsonb, 'engine:AM2.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$z = −1 + 2i এর মুখ্য আর্গুমেন্ট কত ডিগ্রি?$j$ and x.source_note = 'engine:AM2.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$tanα = 2/1 → α ≈ 63.4°; দ্বিতীয় চতুর্ভাগ।
arg z = 180° − α ≈ 116.6°।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** মুখ্য মান −180° থেকে 180°।
- **ঘ:** বিন্দুটি দ্বিতীয় চতুর্ভাগে।

> চতুর্ভাগ দেখে আর্গুমেন্ট ঠিক করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$z = −3 + 1i এর মুখ্য আর্গুমেন্ট কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"18.4 °"},{"key":"b","text":"161.6 °"},{"key":"c","text":"323.1 °"},{"key":"d","text":"198.4 °"}]$j$::jsonb, 'engine:AM2.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$z = −3 + 1i এর মুখ্য আর্গুমেন্ট কত ডিগ্রি?$j$ and x.source_note = 'engine:AM2.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$tanα = 1/3 → α ≈ 18.4°; দ্বিতীয় চতুর্ভাগ।
arg z = 180° − α ≈ 161.6°।

অন্যগুলো কেন নয়:
- **ক:** বিন্দুটি দ্বিতীয় চতুর্ভাগে।
- **গ:** A common slip value — recheck each step.
- **ঘ:** মুখ্য মান −180° থেকে 180°।

> চতুর্ভাগ দেখে আর্গুমেন্ট ঠিক করো।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM2.3.5.t001', pg_temp.tid('hmath2', 3, 5), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM2.3.5.t001","topic":5,"level":3,"vars":{"n":{"set":[3,4,6,8]},"th":{"set":[15,30,45]}},"variants":[{"stems":["$(\\cos {th}° + i\\sin {th}°)$ কে n = {n} ঘাতে তুললে বাস্তব অংশ কত?"],"answer":"cos(n*th)","format":"r2","positive":false,"distractors":[{"expr":"cos(th)^n","why":"দ্য ময়ভার: cos nθ।"},{"expr":"n*cos(th)","why":"কোণ n গুণ হয়।"},{"expr":"sin(n*th)","why":"এটা কাল্পনিক অংশ।"}],"solution":["দ্য ময়ভার: (cosθ + i sinθ)ⁿ = cos nθ + i sin nθ।","বাস্তব অংশ = cos{=n*th|int}° ≈ {=cos(n*th)|r2}।"]}],"concept":["মডুলাস 1 হলে ঘাতে মডুলাস 1-ই থাকে।"],"constraints":["abs(cos(n*th) - sin(n*th)) > 0.01","abs(cos(n*th) - n*cos(th)) > 0.01"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(\cos 45° + i\sin 45°)$ কে n = 4 ঘাতে তুললে বাস্তব অংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0"},{"key":"b","text":"2.83"},{"key":"c","text":"0.25"},{"key":"d","text":"−1"}]$j$::jsonb, 'engine:AM2.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 5) and not exists (select 1 from questions x where x.body = $j$$(\cos 45° + i\sin 45°)$ কে n = 4 ঘাতে তুললে বাস্তব অংশ কত?$j$ and x.source_note = 'engine:AM2.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$দ্য ময়ভার: (cosθ + i sinθ)ⁿ = cos nθ + i sin nθ।
বাস্তব অংশ = cos180° ≈ −1।

অন্যগুলো কেন নয়:
- **ক:** এটা কাল্পনিক অংশ।
- **খ:** কোণ n গুণ হয়।
- **গ:** দ্য ময়ভার: cos nθ।

> মডুলাস 1 হলে ঘাতে মডুলাস 1-ই থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(\cos 30° + i\sin 30°)$ কে n = 8 ঘাতে তুললে বাস্তব অংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6.93"},{"key":"b","text":"−0.87"},{"key":"c","text":"−0.5"},{"key":"d","text":"0.32"}]$j$::jsonb, 'engine:AM2.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 5) and not exists (select 1 from questions x where x.body = $j$$(\cos 30° + i\sin 30°)$ কে n = 8 ঘাতে তুললে বাস্তব অংশ কত?$j$ and x.source_note = 'engine:AM2.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$দ্য ময়ভার: (cosθ + i sinθ)ⁿ = cos nθ + i sin nθ।
বাস্তব অংশ = cos240° ≈ −0.5।

অন্যগুলো কেন নয়:
- **ক:** কোণ n গুণ হয়।
- **খ:** এটা কাল্পনিক অংশ।
- **ঘ:** দ্য ময়ভার: cos nθ।

> মডুলাস 1 হলে ঘাতে মডুলাস 1-ই থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(\cos 15° + i\sin 15°)$ কে n = 8 ঘাতে তুললে বাস্তব অংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.76"},{"key":"b","text":"7.73"},{"key":"c","text":"0.87"},{"key":"d","text":"−0.5"}]$j$::jsonb, 'engine:AM2.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 5) and not exists (select 1 from questions x where x.body = $j$$(\cos 15° + i\sin 15°)$ কে n = 8 ঘাতে তুললে বাস্তব অংশ কত?$j$ and x.source_note = 'engine:AM2.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$দ্য ময়ভার: (cosθ + i sinθ)ⁿ = cos nθ + i sin nθ।
বাস্তব অংশ = cos120° ≈ −0.5।

অন্যগুলো কেন নয়:
- **ক:** দ্য ময়ভার: cos nθ।
- **খ:** কোণ n গুণ হয়।
- **গ:** এটা কাল্পনিক অংশ।

> মডুলাস 1 হলে ঘাতে মডুলাস 1-ই থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(\cos 15° + i\sin 15°)$ কে n = 8 ঘাতে তুললে বাস্তব অংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−0.5"},{"key":"b","text":"7.73"},{"key":"c","text":"0.76"},{"key":"d","text":"0.87"}]$j$::jsonb, 'engine:AM2.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 5) and not exists (select 1 from questions x where x.body = $j$$(\cos 15° + i\sin 15°)$ কে n = 8 ঘাতে তুললে বাস্তব অংশ কত?$j$ and x.source_note = 'engine:AM2.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$দ্য ময়ভার: (cosθ + i sinθ)ⁿ = cos nθ + i sin nθ।
বাস্তব অংশ = cos120° ≈ −0.5।

অন্যগুলো কেন নয়:
- **খ:** কোণ n গুণ হয়।
- **গ:** দ্য ময়ভার: cos nθ।
- **ঘ:** এটা কাল্পনিক অংশ।

> মডুলাস 1 হলে ঘাতে মডুলাস 1-ই থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(\cos 45° + i\sin 45°)$ কে n = 4 ঘাতে তুললে বাস্তব অংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0"},{"key":"b","text":"2.83"},{"key":"c","text":"−1"},{"key":"d","text":"0.25"}]$j$::jsonb, 'engine:AM2.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 5) and not exists (select 1 from questions x where x.body = $j$$(\cos 45° + i\sin 45°)$ কে n = 4 ঘাতে তুললে বাস্তব অংশ কত?$j$ and x.source_note = 'engine:AM2.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$দ্য ময়ভার: (cosθ + i sinθ)ⁿ = cos nθ + i sin nθ।
বাস্তব অংশ = cos180° ≈ −1।

অন্যগুলো কেন নয়:
- **ক:** এটা কাল্পনিক অংশ।
- **খ:** কোণ n গুণ হয়।
- **ঘ:** দ্য ময়ভার: cos nθ।

> মডুলাস 1 হলে ঘাতে মডুলাস 1-ই থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(\cos 30° + i\sin 30°)$ কে n = 8 ঘাতে তুললে বাস্তব অংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.32"},{"key":"b","text":"6.93"},{"key":"c","text":"−0.5"},{"key":"d","text":"−0.87"}]$j$::jsonb, 'engine:AM2.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 5) and not exists (select 1 from questions x where x.body = $j$$(\cos 30° + i\sin 30°)$ কে n = 8 ঘাতে তুললে বাস্তব অংশ কত?$j$ and x.source_note = 'engine:AM2.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$দ্য ময়ভার: (cosθ + i sinθ)ⁿ = cos nθ + i sin nθ।
বাস্তব অংশ = cos240° ≈ −0.5।

অন্যগুলো কেন নয়:
- **ক:** দ্য ময়ভার: cos nθ।
- **খ:** কোণ n গুণ হয়।
- **ঘ:** এটা কাল্পনিক অংশ।

> মডুলাস 1 হলে ঘাতে মডুলাস 1-ই থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(\cos 45° + i\sin 45°)$ কে n = 3 ঘাতে তুললে বাস্তব অংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−0.71"},{"key":"b","text":"2.12"},{"key":"c","text":"0.35"},{"key":"d","text":"0.71"}]$j$::jsonb, 'engine:AM2.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 5) and not exists (select 1 from questions x where x.body = $j$$(\cos 45° + i\sin 45°)$ কে n = 3 ঘাতে তুললে বাস্তব অংশ কত?$j$ and x.source_note = 'engine:AM2.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$দ্য ময়ভার: (cosθ + i sinθ)ⁿ = cos nθ + i sin nθ।
বাস্তব অংশ = cos135° ≈ −0.71।

অন্যগুলো কেন নয়:
- **খ:** কোণ n গুণ হয়।
- **গ:** দ্য ময়ভার: cos nθ।
- **ঘ:** এটা কাল্পনিক অংশ।

> মডুলাস 1 হলে ঘাতে মডুলাস 1-ই থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(\cos 15° + i\sin 15°)$ কে n = 4 ঘাতে তুললে বাস্তব অংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1"},{"key":"b","text":"0.5"},{"key":"c","text":"0.87"},{"key":"d","text":"3.86"}]$j$::jsonb, 'engine:AM2.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 5) and not exists (select 1 from questions x where x.body = $j$$(\cos 15° + i\sin 15°)$ কে n = 4 ঘাতে তুললে বাস্তব অংশ কত?$j$ and x.source_note = 'engine:AM2.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$দ্য ময়ভার: (cosθ + i sinθ)ⁿ = cos nθ + i sin nθ।
বাস্তব অংশ = cos60° ≈ 0.5।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** দ্য ময়ভার: cos nθ।
- **ঘ:** কোণ n গুণ হয়।

> মডুলাস 1 হলে ঘাতে মডুলাস 1-ই থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(\cos 30° + i\sin 30°)$ কে n = 3 ঘাতে তুললে বাস্তব অংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0"},{"key":"b","text":"1"},{"key":"c","text":"0.65"},{"key":"d","text":"2.6"}]$j$::jsonb, 'engine:AM2.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 5) and not exists (select 1 from questions x where x.body = $j$$(\cos 30° + i\sin 30°)$ কে n = 3 ঘাতে তুললে বাস্তব অংশ কত?$j$ and x.source_note = 'engine:AM2.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$দ্য ময়ভার: (cosθ + i sinθ)ⁿ = cos nθ + i sin nθ।
বাস্তব অংশ = cos90° ≈ 0।

অন্যগুলো কেন নয়:
- **খ:** এটা কাল্পনিক অংশ।
- **গ:** দ্য ময়ভার: cos nθ।
- **ঘ:** কোণ n গুণ হয়।

> মডুলাস 1 হলে ঘাতে মডুলাস 1-ই থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(\cos 15° + i\sin 15°)$ কে n = 8 ঘাতে তুললে বাস্তব অংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−0.5"},{"key":"b","text":"0.87"},{"key":"c","text":"0.76"},{"key":"d","text":"7.73"}]$j$::jsonb, 'engine:AM2.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 5) and not exists (select 1 from questions x where x.body = $j$$(\cos 15° + i\sin 15°)$ কে n = 8 ঘাতে তুললে বাস্তব অংশ কত?$j$ and x.source_note = 'engine:AM2.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$দ্য ময়ভার: (cosθ + i sinθ)ⁿ = cos nθ + i sin nθ।
বাস্তব অংশ = cos120° ≈ −0.5।

অন্যগুলো কেন নয়:
- **খ:** এটা কাল্পনিক অংশ।
- **গ:** দ্য ময়ভার: cos nθ।
- **ঘ:** কোণ n গুণ হয়।

> মডুলাস 1 হলে ঘাতে মডুলাস 1-ই থাকে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM2.3.4.q001', pg_temp.tid('hmath2', 3, 4), 'theory', 3, 'admission', 'bn', $j${"kind":"theory","id":"AM2.3.4.q001","topic":4,"level":3,"stems":["ω এককের একটি জটিল ঘনমূল হলে $(1 + \\omega - \\omega^2)^3$ এর মান কত?"],"options":["−8","8","0","−1"],"answer":0,"why_wrong":{"1":"1 + ω = −ω² → (−2ω²)³ = −8ω⁶।","2":"1 + ω + ω² = 0 থেকে সরল করো।","3":"ω⁶ = 1 কিন্তু (−2)³ = −8।"},"explanation":["1 + ω = −ω² ⇒ 1 + ω − ω² = −2ω² ⇒ ঘন = −8ω⁶ = −8।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ω এককের একটি জটিল ঘনমূল হলে $(1 + \omega - \omega^2)^3$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8"},{"key":"b","text":"−1"},{"key":"c","text":"0"},{"key":"d","text":"−8"}]$j$::jsonb, 'engine:AM2.3.4.q001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 4) and not exists (select 1 from questions x where x.body = $j$ω এককের একটি জটিল ঘনমূল হলে $(1 + \omega - \omega^2)^3$ এর মান কত?$j$ and x.source_note = 'engine:AM2.3.4.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$1 + ω = −ω² ⇒ 1 + ω − ω² = −2ω² ⇒ ঘন = −8ω⁶ = −8।

অন্যগুলো কেন নয়:
- **ক:** 1 + ω = −ω² → (−2ω²)³ = −8ω⁶।
- **খ:** ω⁶ = 1 কিন্তু (−2)³ = −8।
- **গ:** 1 + ω + ω² = 0 থেকে সরল করো।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM2.3.3.t001', pg_temp.tid('hmath2', 3, 3), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM2.3.3.t001","topic":3,"level":3,"vars":{"a":{"set":[3,5,7]},"b":{"set":[4,12,24]}},"variants":[{"stems":["{=a*a - b*b|int} + {=2*a*b|int}i এর একটি বর্গমূলের বাস্তব অংশ (ধনাত্মক) কত?"],"answer":"a","format":"int","positive":true,"distractors":[{"expr":"b","why":"এটা কাল্পনিক অংশ।"},{"expr":"a*a","why":"বর্গমূল চাওয়া।"},{"expr":"sqrt(a*a + b*b)","why":"এটা মডুলাসের বর্গমূল।"}],"solution":["(x + iy)² = x² − y² + 2ixy = {=a*a - b*b|int} + {=2*a*b|int}i।","x² − y² = {=a*a - b*b|int}, xy = {=a*b|int} → x = {a}, y = {b}।"]}],"concept":["বর্গমূল ±(x + iy) — দুটি।"],"constraints":["a != b"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$33 + 56i এর একটি বর্গমূলের বাস্তব অংশ (ধনাত্মক) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4"},{"key":"b","text":"7"},{"key":"c","text":"49"},{"key":"d","text":"14"}]$j$::jsonb, 'engine:AM2.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 3) and not exists (select 1 from questions x where x.body = $j$33 + 56i এর একটি বর্গমূলের বাস্তব অংশ (ধনাত্মক) কত?$j$ and x.source_note = 'engine:AM2.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$(x + iy)² = x² − y² + 2ixy = 33 + 56i।
x² − y² = 33, xy = 28 → x = 7, y = 4।

অন্যগুলো কেন নয়:
- **ক:** এটা কাল্পনিক অংশ।
- **গ:** বর্গমূল চাওয়া।
- **ঘ:** A common slip value — recheck each step.

> বর্গমূল ±(x + iy) — দুটি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$−567 + 144i এর একটি বর্গমূলের বাস্তব অংশ (ধনাত্মক) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"9"},{"key":"b","text":"6"},{"key":"c","text":"24"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:AM2.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 3) and not exists (select 1 from questions x where x.body = $j$−567 + 144i এর একটি বর্গমূলের বাস্তব অংশ (ধনাত্মক) কত?$j$ and x.source_note = 'engine:AM2.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$(x + iy)² = x² − y² + 2ixy = −567 + 144i।
x² − y² = −567, xy = 72 → x = 3, y = 24।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল চাওয়া।
- **খ:** A common slip value — recheck each step.
- **গ:** এটা কাল্পনিক অংশ।

> বর্গমূল ±(x + iy) — দুটি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$−551 + 240i এর একটি বর্গমূলের বাস্তব অংশ (ধনাত্মক) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"24"},{"key":"b","text":"25"},{"key":"c","text":"10"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:AM2.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 3) and not exists (select 1 from questions x where x.body = $j$−551 + 240i এর একটি বর্গমূলের বাস্তব অংশ (ধনাত্মক) কত?$j$ and x.source_note = 'engine:AM2.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$(x + iy)² = x² − y² + 2ixy = −551 + 240i।
x² − y² = −551, xy = 120 → x = 5, y = 24।

অন্যগুলো কেন নয়:
- **ক:** এটা কাল্পনিক অংশ।
- **খ:** বর্গমূল চাওয়া।
- **গ:** A common slip value — recheck each step.

> বর্গমূল ±(x + iy) — দুটি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$−551 + 240i এর একটি বর্গমূলের বাস্তব অংশ (ধনাত্মক) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5"},{"key":"b","text":"10"},{"key":"c","text":"24"},{"key":"d","text":"25"}]$j$::jsonb, 'engine:AM2.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 3) and not exists (select 1 from questions x where x.body = $j$−551 + 240i এর একটি বর্গমূলের বাস্তব অংশ (ধনাত্মক) কত?$j$ and x.source_note = 'engine:AM2.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$(x + iy)² = x² − y² + 2ixy = −551 + 240i।
x² − y² = −551, xy = 120 → x = 5, y = 24।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** এটা কাল্পনিক অংশ।
- **ঘ:** বর্গমূল চাওয়া।

> বর্গমূল ±(x + iy) — দুটি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$9 + 40i এর একটি বর্গমূলের বাস্তব অংশ (ধনাত্মক) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5"},{"key":"b","text":"25"},{"key":"c","text":"4"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:AM2.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 3) and not exists (select 1 from questions x where x.body = $j$9 + 40i এর একটি বর্গমূলের বাস্তব অংশ (ধনাত্মক) কত?$j$ and x.source_note = 'engine:AM2.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$(x + iy)² = x² − y² + 2ixy = 9 + 40i।
x² − y² = 9, xy = 20 → x = 5, y = 4।

অন্যগুলো কেন নয়:
- **খ:** বর্গমূল চাওয়া।
- **গ:** এটা কাল্পনিক অংশ।
- **ঘ:** A common slip value — recheck each step.

> বর্গমূল ±(x + iy) — দুটি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$9 + 40i এর একটি বর্গমূলের বাস্তব অংশ (ধনাত্মক) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"25"},{"key":"b","text":"4"},{"key":"c","text":"10"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:AM2.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 3) and not exists (select 1 from questions x where x.body = $j$9 + 40i এর একটি বর্গমূলের বাস্তব অংশ (ধনাত্মক) কত?$j$ and x.source_note = 'engine:AM2.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$(x + iy)² = x² − y² + 2ixy = 9 + 40i।
x² − y² = 9, xy = 20 → x = 5, y = 4।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল চাওয়া।
- **খ:** এটা কাল্পনিক অংশ।
- **গ:** A common slip value — recheck each step.

> বর্গমূল ±(x + iy) — দুটি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$9 + 40i এর একটি বর্গমূলের বাস্তব অংশ (ধনাত্মক) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10"},{"key":"b","text":"25"},{"key":"c","text":"5"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:AM2.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 3) and not exists (select 1 from questions x where x.body = $j$9 + 40i এর একটি বর্গমূলের বাস্তব অংশ (ধনাত্মক) কত?$j$ and x.source_note = 'engine:AM2.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$(x + iy)² = x² − y² + 2ixy = 9 + 40i।
x² − y² = 9, xy = 20 → x = 5, y = 4।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** বর্গমূল চাওয়া।
- **ঘ:** এটা কাল্পনিক অংশ।

> বর্গমূল ±(x + iy) — দুটি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$−527 + 336i এর একটি বর্গমূলের বাস্তব অংশ (ধনাত্মক) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"24"},{"key":"b","text":"25"},{"key":"c","text":"49"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:AM2.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 3) and not exists (select 1 from questions x where x.body = $j$−527 + 336i এর একটি বর্গমূলের বাস্তব অংশ (ধনাত্মক) কত?$j$ and x.source_note = 'engine:AM2.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$(x + iy)² = x² − y² + 2ixy = −527 + 336i।
x² − y² = −527, xy = 168 → x = 7, y = 24।

অন্যগুলো কেন নয়:
- **ক:** এটা কাল্পনিক অংশ।
- **খ:** এটা মডুলাসের বর্গমূল।
- **গ:** বর্গমূল চাওয়া।

> বর্গমূল ±(x + iy) — দুটি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$−527 + 336i এর একটি বর্গমূলের বাস্তব অংশ (ধনাত্মক) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"24"},{"key":"b","text":"49"},{"key":"c","text":"7"},{"key":"d","text":"25"}]$j$::jsonb, 'engine:AM2.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 3) and not exists (select 1 from questions x where x.body = $j$−527 + 336i এর একটি বর্গমূলের বাস্তব অংশ (ধনাত্মক) কত?$j$ and x.source_note = 'engine:AM2.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$(x + iy)² = x² − y² + 2ixy = −527 + 336i।
x² − y² = −527, xy = 168 → x = 7, y = 24।

অন্যগুলো কেন নয়:
- **ক:** এটা কাল্পনিক অংশ।
- **খ:** বর্গমূল চাওয়া।
- **ঘ:** এটা মডুলাসের বর্গমূল।

> বর্গমূল ±(x + iy) — দুটি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$33 + 56i এর একটি বর্গমূলের বাস্তব অংশ (ধনাত্মক) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"49"},{"key":"b","text":"4"},{"key":"c","text":"7"},{"key":"d","text":"14"}]$j$::jsonb, 'engine:AM2.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 3) and not exists (select 1 from questions x where x.body = $j$33 + 56i এর একটি বর্গমূলের বাস্তব অংশ (ধনাত্মক) কত?$j$ and x.source_note = 'engine:AM2.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$(x + iy)² = x² − y² + 2ixy = 33 + 56i।
x² − y² = 33, xy = 28 → x = 7, y = 4।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল চাওয়া।
- **খ:** এটা কাল্পনিক অংশ।
- **ঘ:** A common slip value — recheck each step.

> বর্গমূল ±(x + iy) — দুটি।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM2.4.3.t001', pg_temp.tid('hmath2', 4, 3), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM2.4.3.t001","topic":3,"level":3,"vars":{"a":{"set":[1,2,3]},"b":{"set":[-5,-7,4]},"c":{"set":[2,3,6]}},"variants":[{"stems":["{a}x² + ({b})x + {c} = 0 সমীকরণের মূলদ্বয় α, β হলে α² + β² এর মান কত?"],"answer":"(b*b - 2*a*c)/(a*a)","format":"exact","positive":false,"distractors":[{"expr":"(b*b + 2*a*c)/(a*a)","why":"α² + β² = (α + β)² − 2αβ।"},{"expr":"b*b/(a*a)","why":"−2αβ বাদ পড়েছে।"},{"expr":"(b*b - 2*a*c)/a","why":"হরে a²।"}],"solution":["α + β = {=-b|int}/{a}, αβ = {c}/{a}।","α² + β² = (α + β)² − 2αβ = ({=b*b - 2*a*c|int})/{=a*a|int}।"]}],"concept":["মূল না বের করেই সমমিত রাশি নির্ণয়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3x² + (4)x + 3 = 0 সমীকরণের মূলদ্বয় α, β হলে α² + β² এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{16}{9}$"},{"key":"b","text":"$\\frac{34}{9}$"},{"key":"c","text":"$-\\frac{2}{9}$"},{"key":"d","text":"$-\\frac{2}{3}$"}]$j$::jsonb, 'engine:AM2.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$3x² + (4)x + 3 = 0 সমীকরণের মূলদ্বয় α, β হলে α² + β² এর মান কত?$j$ and x.source_note = 'engine:AM2.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$α + β = −4/3, αβ = 3/3।
α² + β² = (α + β)² − 2αβ = (−2)/9।

অন্যগুলো কেন নয়:
- **ক:** −2αβ বাদ পড়েছে।
- **খ:** α² + β² = (α + β)² − 2αβ।
- **ঘ:** হরে a²।

> মূল না বের করেই সমমিত রাশি নির্ণয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1x² + (−7)x + 3 = 0 সমীকরণের মূলদ্বয় α, β হলে α² + β² এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"55"},{"key":"b","text":"86"},{"key":"c","text":"43"},{"key":"d","text":"49"}]$j$::jsonb, 'engine:AM2.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$1x² + (−7)x + 3 = 0 সমীকরণের মূলদ্বয় α, β হলে α² + β² এর মান কত?$j$ and x.source_note = 'engine:AM2.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$α + β = 7/1, αβ = 3/1।
α² + β² = (α + β)² − 2αβ = (43)/1।

অন্যগুলো কেন নয়:
- **ক:** α² + β² = (α + β)² − 2αβ।
- **খ:** A common slip value — recheck each step.
- **ঘ:** −2αβ বাদ পড়েছে।

> মূল না বের করেই সমমিত রাশি নির্ণয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2x² + (4)x + 6 = 0 সমীকরণের মূলদ্বয় α, β হলে α² + β² এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−4"},{"key":"b","text":"−2"},{"key":"c","text":"10"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:AM2.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$2x² + (4)x + 6 = 0 সমীকরণের মূলদ্বয় α, β হলে α² + β² এর মান কত?$j$ and x.source_note = 'engine:AM2.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$α + β = −4/2, αβ = 6/2।
α² + β² = (α + β)² − 2αβ = (−8)/4।

অন্যগুলো কেন নয়:
- **ক:** হরে a²।
- **গ:** α² + β² = (α + β)² − 2αβ।
- **ঘ:** −2αβ বাদ পড়েছে।

> মূল না বের করেই সমমিত রাশি নির্ণয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2x² + (−5)x + 2 = 0 সমীকরণের মূলদ্বয় α, β হলে α² + β² এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{17}{4}$"},{"key":"b","text":"$\\frac{33}{4}$"},{"key":"c","text":"$\\frac{17}{2}$"},{"key":"d","text":"$\\frac{25}{4}$"}]$j$::jsonb, 'engine:AM2.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$2x² + (−5)x + 2 = 0 সমীকরণের মূলদ্বয় α, β হলে α² + β² এর মান কত?$j$ and x.source_note = 'engine:AM2.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$α + β = 5/2, αβ = 2/2।
α² + β² = (α + β)² − 2αβ = (17)/4।

অন্যগুলো কেন নয়:
- **খ:** α² + β² = (α + β)² − 2αβ।
- **গ:** হরে a²।
- **ঘ:** −2αβ বাদ পড়েছে।

> মূল না বের করেই সমমিত রাশি নির্ণয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1x² + (−7)x + 3 = 0 সমীকরণের মূলদ্বয় α, β হলে α² + β² এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"43"},{"key":"b","text":"86"},{"key":"c","text":"55"},{"key":"d","text":"49"}]$j$::jsonb, 'engine:AM2.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$1x² + (−7)x + 3 = 0 সমীকরণের মূলদ্বয় α, β হলে α² + β² এর মান কত?$j$ and x.source_note = 'engine:AM2.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$α + β = 7/1, αβ = 3/1।
α² + β² = (α + β)² − 2αβ = (43)/1।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** α² + β² = (α + β)² − 2αβ।
- **ঘ:** −2αβ বাদ পড়েছে।

> মূল না বের করেই সমমিত রাশি নির্ণয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1x² + (4)x + 2 = 0 সমীকরণের মূলদ্বয় α, β হলে α² + β² এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"16"},{"key":"b","text":"12"},{"key":"c","text":"24"},{"key":"d","text":"20"}]$j$::jsonb, 'engine:AM2.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$1x² + (4)x + 2 = 0 সমীকরণের মূলদ্বয় α, β হলে α² + β² এর মান কত?$j$ and x.source_note = 'engine:AM2.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$α + β = −4/1, αβ = 2/1।
α² + β² = (α + β)² − 2αβ = (12)/1।

অন্যগুলো কেন নয়:
- **ক:** −2αβ বাদ পড়েছে।
- **গ:** A common slip value — recheck each step.
- **ঘ:** α² + β² = (α + β)² − 2αβ।

> মূল না বের করেই সমমিত রাশি নির্ণয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3x² + (4)x + 2 = 0 সমীকরণের মূলদ্বয় α, β হলে α² + β² এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{4}{3}$"},{"key":"b","text":"$\\frac{4}{9}$"},{"key":"c","text":"$\\frac{28}{9}$"},{"key":"d","text":"$\\frac{16}{9}$"}]$j$::jsonb, 'engine:AM2.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$3x² + (4)x + 2 = 0 সমীকরণের মূলদ্বয় α, β হলে α² + β² এর মান কত?$j$ and x.source_note = 'engine:AM2.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$α + β = −4/3, αβ = 2/3।
α² + β² = (α + β)² − 2αβ = (4)/9।

অন্যগুলো কেন নয়:
- **ক:** হরে a²।
- **গ:** α² + β² = (α + β)² − 2αβ।
- **ঘ:** −2αβ বাদ পড়েছে।

> মূল না বের করেই সমমিত রাশি নির্ণয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1x² + (4)x + 3 = 0 সমীকরণের মূলদ্বয় α, β হলে α² + β² এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10"},{"key":"b","text":"20"},{"key":"c","text":"16"},{"key":"d","text":"22"}]$j$::jsonb, 'engine:AM2.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$1x² + (4)x + 3 = 0 সমীকরণের মূলদ্বয় α, β হলে α² + β² এর মান কত?$j$ and x.source_note = 'engine:AM2.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$α + β = −4/1, αβ = 3/1।
α² + β² = (α + β)² − 2αβ = (10)/1।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** −2αβ বাদ পড়েছে।
- **ঘ:** α² + β² = (α + β)² − 2αβ।

> মূল না বের করেই সমমিত রাশি নির্ণয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1x² + (−5)x + 2 = 0 সমীকরণের মূলদ্বয় α, β হলে α² + β² এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"42"},{"key":"b","text":"21"},{"key":"c","text":"25"},{"key":"d","text":"29"}]$j$::jsonb, 'engine:AM2.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$1x² + (−5)x + 2 = 0 সমীকরণের মূলদ্বয় α, β হলে α² + β² এর মান কত?$j$ and x.source_note = 'engine:AM2.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$α + β = 5/1, αβ = 2/1।
α² + β² = (α + β)² − 2αβ = (21)/1।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** −2αβ বাদ পড়েছে।
- **ঘ:** α² + β² = (α + β)² − 2αβ।

> মূল না বের করেই সমমিত রাশি নির্ণয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1x² + (4)x + 3 = 0 সমীকরণের মূলদ্বয় α, β হলে α² + β² এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"16"},{"key":"b","text":"10"},{"key":"c","text":"20"},{"key":"d","text":"22"}]$j$::jsonb, 'engine:AM2.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$1x² + (4)x + 3 = 0 সমীকরণের মূলদ্বয় α, β হলে α² + β² এর মান কত?$j$ and x.source_note = 'engine:AM2.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$α + β = −4/1, αβ = 3/1।
α² + β² = (α + β)² − 2αβ = (10)/1।

অন্যগুলো কেন নয়:
- **ক:** −2αβ বাদ পড়েছে।
- **গ:** A common slip value — recheck each step.
- **ঘ:** α² + β² = (α + β)² − 2αβ।

> মূল না বের করেই সমমিত রাশি নির্ণয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM2.4.1.t001', pg_temp.tid('hmath2', 4, 1), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM2.4.1.t001","topic":1,"level":3,"vars":{"a":{"set":[1,2,3]},"b":{"set":[-2,4]},"c":{"set":[1,5]},"k":{"set":[1,2,-1]}},"variants":[{"stems":["f(x) = x³ + {a}x² + ({b})x + {c} কে (x − ({k})) দিয়ে ভাগ করলে ভাগশেষ কত?"],"answer":"k^3 + a*k*k + b*k + c","format":"int","positive":false,"distractors":[{"expr":"(-k)^3 + a*k*k - b*k + c","why":"x − k দিয়ে ভাগ → f(k), f(−k) নয়।"},{"expr":"c","why":"সম্পূর্ণ f(k) বের করো।"},{"expr":"k^3 + a*k*k + b*k","why":"ধ্রুবক পদ যোগ করো।"}],"solution":["ভাগশেষ উপপাদ্য: ভাগশেষ = f({k})।","= {=k^3|int} + {=a*k*k|int} + ({=b*k|int}) + {c} = {=k^3 + a*k*k + b*k + c|int}।"]}],"concept":["f(k) = 0 হলে (x − k) একটি উৎপাদক।"],"constraints":["k^3 + a*k*k + b*k + c != 0"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = x³ + 1x² + (4)x + 1 কে (x − (1)) দিয়ে ভাগ করলে ভাগশেষ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7"},{"key":"b","text":"−3"},{"key":"c","text":"6"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:AM2.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 1) and not exists (select 1 from questions x where x.body = $j$f(x) = x³ + 1x² + (4)x + 1 কে (x − (1)) দিয়ে ভাগ করলে ভাগশেষ কত?$j$ and x.source_note = 'engine:AM2.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ভাগশেষ উপপাদ্য: ভাগশেষ = f(1)।
= 1 + 1 + (4) + 1 = 7।

অন্যগুলো কেন নয়:
- **খ:** x − k দিয়ে ভাগ → f(k), f(−k) নয়।
- **গ:** ধ্রুবক পদ যোগ করো।
- **ঘ:** সম্পূর্ণ f(k) বের করো।

> f(k) = 0 হলে (x − k) একটি উৎপাদক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = x³ + 3x² + (−2)x + 1 কে (x − (−1)) দিয়ে ভাগ করলে ভাগশেষ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4"},{"key":"b","text":"3"},{"key":"c","text":"5"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:AM2.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 1) and not exists (select 1 from questions x where x.body = $j$f(x) = x³ + 3x² + (−2)x + 1 কে (x − (−1)) দিয়ে ভাগ করলে ভাগশেষ কত?$j$ and x.source_note = 'engine:AM2.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ভাগশেষ উপপাদ্য: ভাগশেষ = f(−1)।
= −1 + 3 + (2) + 1 = 5।

অন্যগুলো কেন নয়:
- **ক:** ধ্রুবক পদ যোগ করো।
- **খ:** x − k দিয়ে ভাগ → f(k), f(−k) নয়।
- **ঘ:** সম্পূর্ণ f(k) বের করো।

> f(k) = 0 হলে (x − k) একটি উৎপাদক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = x³ + 2x² + (−2)x + 1 কে (x − (1)) দিয়ে ভাগ করলে ভাগশেষ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4"},{"key":"b","text":"2"},{"key":"c","text":"3"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:AM2.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 1) and not exists (select 1 from questions x where x.body = $j$f(x) = x³ + 2x² + (−2)x + 1 কে (x − (1)) দিয়ে ভাগ করলে ভাগশেষ কত?$j$ and x.source_note = 'engine:AM2.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ভাগশেষ উপপাদ্য: ভাগশেষ = f(1)।
= 1 + 2 + (−2) + 1 = 2।

অন্যগুলো কেন নয়:
- **ক:** x − k দিয়ে ভাগ → f(k), f(−k) নয়।
- **গ:** A common slip value — recheck each step.
- **ঘ:** সম্পূর্ণ f(k) বের করো।

> f(k) = 0 হলে (x − k) একটি উৎপাদক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = x³ + 2x² + (−2)x + 1 কে (x − (−1)) দিয়ে ভাগ করলে ভাগশেষ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1"},{"key":"b","text":"3"},{"key":"c","text":"4"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:AM2.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 1) and not exists (select 1 from questions x where x.body = $j$f(x) = x³ + 2x² + (−2)x + 1 কে (x − (−1)) দিয়ে ভাগ করলে ভাগশেষ কত?$j$ and x.source_note = 'engine:AM2.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ভাগশেষ উপপাদ্য: ভাগশেষ = f(−1)।
= −1 + 2 + (2) + 1 = 4।

অন্যগুলো কেন নয়:
- **ক:** সম্পূর্ণ f(k) বের করো।
- **খ:** ধ্রুবক পদ যোগ করো।
- **ঘ:** x − k দিয়ে ভাগ → f(k), f(−k) নয়।

> f(k) = 0 হলে (x − k) একটি উৎপাদক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = x³ + 3x² + (4)x + 1 কে (x − (1)) দিয়ে ভাগ করলে ভাগশেষ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1"},{"key":"b","text":"−1"},{"key":"c","text":"8"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:AM2.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 1) and not exists (select 1 from questions x where x.body = $j$f(x) = x³ + 3x² + (4)x + 1 কে (x − (1)) দিয়ে ভাগ করলে ভাগশেষ কত?$j$ and x.source_note = 'engine:AM2.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ভাগশেষ উপপাদ্য: ভাগশেষ = f(1)।
= 1 + 3 + (4) + 1 = 9।

অন্যগুলো কেন নয়:
- **ক:** সম্পূর্ণ f(k) বের করো।
- **খ:** x − k দিয়ে ভাগ → f(k), f(−k) নয়।
- **গ:** ধ্রুবক পদ যোগ করো।

> f(k) = 0 হলে (x − k) একটি উৎপাদক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = x³ + 1x² + (−2)x + 5 কে (x − (2)) দিয়ে ভাগ করলে ভাগশেষ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"13"},{"key":"b","text":"8"},{"key":"c","text":"26"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:AM2.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 1) and not exists (select 1 from questions x where x.body = $j$f(x) = x³ + 1x² + (−2)x + 5 কে (x − (2)) দিয়ে ভাগ করলে ভাগশেষ কত?$j$ and x.source_note = 'engine:AM2.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ভাগশেষ উপপাদ্য: ভাগশেষ = f(2)।
= 8 + 4 + (−4) + 5 = 13।

অন্যগুলো কেন নয়:
- **খ:** ধ্রুবক পদ যোগ করো।
- **গ:** A common slip value — recheck each step.
- **ঘ:** x − k দিয়ে ভাগ → f(k), f(−k) নয়।

> f(k) = 0 হলে (x − k) একটি উৎপাদক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = x³ + 3x² + (−2)x + 5 কে (x − (1)) দিয়ে ভাগ করলে ভাগশেষ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"9"},{"key":"b","text":"2"},{"key":"c","text":"7"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:AM2.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 1) and not exists (select 1 from questions x where x.body = $j$f(x) = x³ + 3x² + (−2)x + 5 কে (x − (1)) দিয়ে ভাগ করলে ভাগশেষ কত?$j$ and x.source_note = 'engine:AM2.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ভাগশেষ উপপাদ্য: ভাগশেষ = f(1)।
= 1 + 3 + (−2) + 5 = 7।

অন্যগুলো কেন নয়:
- **ক:** x − k দিয়ে ভাগ → f(k), f(−k) নয়।
- **খ:** ধ্রুবক পদ যোগ করো।
- **ঘ:** সম্পূর্ণ f(k) বের করো।

> f(k) = 0 হলে (x − k) একটি উৎপাদক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = x³ + 1x² + (−2)x + 5 কে (x − (−1)) দিয়ে ভাগ করলে ভাগশেষ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5"},{"key":"b","text":"14"},{"key":"c","text":"7"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:AM2.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 1) and not exists (select 1 from questions x where x.body = $j$f(x) = x³ + 1x² + (−2)x + 5 কে (x − (−1)) দিয়ে ভাগ করলে ভাগশেষ কত?$j$ and x.source_note = 'engine:AM2.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ভাগশেষ উপপাদ্য: ভাগশেষ = f(−1)।
= −1 + 1 + (2) + 5 = 7।

অন্যগুলো কেন নয়:
- **ক:** x − k দিয়ে ভাগ → f(k), f(−k) নয়।
- **খ:** A common slip value — recheck each step.
- **ঘ:** ধ্রুবক পদ যোগ করো।

> f(k) = 0 হলে (x − k) একটি উৎপাদক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = x³ + 1x² + (−2)x + 1 কে (x − (−1)) দিয়ে ভাগ করলে ভাগশেষ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6"},{"key":"b","text":"3"},{"key":"c","text":"2"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:AM2.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 1) and not exists (select 1 from questions x where x.body = $j$f(x) = x³ + 1x² + (−2)x + 1 কে (x − (−1)) দিয়ে ভাগ করলে ভাগশেষ কত?$j$ and x.source_note = 'engine:AM2.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ভাগশেষ উপপাদ্য: ভাগশেষ = f(−1)।
= −1 + 1 + (2) + 1 = 3।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** ধ্রুবক পদ যোগ করো।
- **ঘ:** x − k দিয়ে ভাগ → f(k), f(−k) নয়।

> f(k) = 0 হলে (x − k) একটি উৎপাদক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = x³ + 3x² + (−2)x + 5 কে (x − (1)) দিয়ে ভাগ করলে ভাগশেষ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"9"},{"key":"b","text":"2"},{"key":"c","text":"5"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:AM2.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 1) and not exists (select 1 from questions x where x.body = $j$f(x) = x³ + 3x² + (−2)x + 5 কে (x − (1)) দিয়ে ভাগ করলে ভাগশেষ কত?$j$ and x.source_note = 'engine:AM2.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ভাগশেষ উপপাদ্য: ভাগশেষ = f(1)।
= 1 + 3 + (−2) + 5 = 7।

অন্যগুলো কেন নয়:
- **ক:** x − k দিয়ে ভাগ → f(k), f(−k) নয়।
- **খ:** ধ্রুবক পদ যোগ করো।
- **গ:** সম্পূর্ণ f(k) বের করো।

> f(k) = 0 হলে (x − k) একটি উৎপাদক।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM2.4.2.t001', pg_temp.tid('hmath2', 4, 2), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM2.4.2.t001","topic":2,"level":3,"vars":{"a":{"set":[1,2]},"c":{"set":[2,3,8]}},"variants":[{"stems":["{a}x² + kx + {c} = 0 সমীকরণের মূলদ্বয় বাস্তব ও সমান হলে k এর ধনাত্মক মান কত?"],"answer":"sqrt(4*a*c)","format":"r2","positive":true,"distractors":[{"expr":"4*a*c","why":"k² = 4ac — বর্গমূল নাও।"},{"expr":"sqrt(a*c)","why":"নিরূপক k² − 4ac = 0।"},{"expr":"2*a*c","why":"k = 2√(ac)।"}],"solution":["নিরূপক শূন্য: k² − 4·{a}·{c} = 0।","k = √{=4*a*c|int} ≈ {=sqrt(4*a*c)|r2}।"]}],"concept":["D > 0 বাস্তব ভিন্ন, D = 0 সমান, D < 0 জটিল মূল।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1x² + kx + 8 = 0 সমীকরণের মূলদ্বয় বাস্তব ও সমান হলে k এর ধনাত্মক মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.83"},{"key":"b","text":"16"},{"key":"c","text":"5.66"},{"key":"d","text":"32"}]$j$::jsonb, 'engine:AM2.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 2) and not exists (select 1 from questions x where x.body = $j$1x² + kx + 8 = 0 সমীকরণের মূলদ্বয় বাস্তব ও সমান হলে k এর ধনাত্মক মান কত?$j$ and x.source_note = 'engine:AM2.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$নিরূপক শূন্য: k² − 4·1·8 = 0।
k = √32 ≈ 5.66।

অন্যগুলো কেন নয়:
- **ক:** নিরূপক k² − 4ac = 0।
- **খ:** k = 2√(ac)।
- **ঘ:** k² = 4ac — বর্গমূল নাও।

> D > 0 বাস্তব ভিন্ন, D = 0 সমান, D < 0 জটিল মূল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2x² + kx + 3 = 0 সমীকরণের মূলদ্বয় বাস্তব ও সমান হলে k এর ধনাত্মক মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.9"},{"key":"b","text":"2.45"},{"key":"c","text":"24"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:AM2.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 2) and not exists (select 1 from questions x where x.body = $j$2x² + kx + 3 = 0 সমীকরণের মূলদ্বয় বাস্তব ও সমান হলে k এর ধনাত্মক মান কত?$j$ and x.source_note = 'engine:AM2.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$নিরূপক শূন্য: k² − 4·2·3 = 0।
k = √24 ≈ 4.9।

অন্যগুলো কেন নয়:
- **খ:** নিরূপক k² − 4ac = 0।
- **গ:** k² = 4ac — বর্গমূল নাও।
- **ঘ:** k = 2√(ac)।

> D > 0 বাস্তব ভিন্ন, D = 0 সমান, D < 0 জটিল মূল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1x² + kx + 8 = 0 সমীকরণের মূলদ্বয় বাস্তব ও সমান হলে k এর ধনাত্মক মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"32"},{"key":"b","text":"16"},{"key":"c","text":"2.83"},{"key":"d","text":"5.66"}]$j$::jsonb, 'engine:AM2.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 2) and not exists (select 1 from questions x where x.body = $j$1x² + kx + 8 = 0 সমীকরণের মূলদ্বয় বাস্তব ও সমান হলে k এর ধনাত্মক মান কত?$j$ and x.source_note = 'engine:AM2.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$নিরূপক শূন্য: k² − 4·1·8 = 0।
k = √32 ≈ 5.66।

অন্যগুলো কেন নয়:
- **ক:** k² = 4ac — বর্গমূল নাও।
- **খ:** k = 2√(ac)।
- **গ:** নিরূপক k² − 4ac = 0।

> D > 0 বাস্তব ভিন্ন, D = 0 সমান, D < 0 জটিল মূল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1x² + kx + 2 = 0 সমীকরণের মূলদ্বয় বাস্তব ও সমান হলে k এর ধনাত্মক মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.41"},{"key":"b","text":"4"},{"key":"c","text":"2.83"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:AM2.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 2) and not exists (select 1 from questions x where x.body = $j$1x² + kx + 2 = 0 সমীকরণের মূলদ্বয় বাস্তব ও সমান হলে k এর ধনাত্মক মান কত?$j$ and x.source_note = 'engine:AM2.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$নিরূপক শূন্য: k² − 4·1·2 = 0।
k = √8 ≈ 2.83।

অন্যগুলো কেন নয়:
- **ক:** নিরূপক k² − 4ac = 0।
- **খ:** k = 2√(ac)।
- **ঘ:** k² = 4ac — বর্গমূল নাও।

> D > 0 বাস্তব ভিন্ন, D = 0 সমান, D < 0 জটিল মূল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2x² + kx + 2 = 0 সমীকরণের মূলদ্বয় বাস্তব ও সমান হলে k এর ধনাত্মক মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8"},{"key":"b","text":"16"},{"key":"c","text":"2"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:AM2.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 2) and not exists (select 1 from questions x where x.body = $j$2x² + kx + 2 = 0 সমীকরণের মূলদ্বয় বাস্তব ও সমান হলে k এর ধনাত্মক মান কত?$j$ and x.source_note = 'engine:AM2.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$নিরূপক শূন্য: k² − 4·2·2 = 0।
k = √16 ≈ 4।

অন্যগুলো কেন নয়:
- **ক:** k = 2√(ac)।
- **খ:** k² = 4ac — বর্গমূল নাও।
- **গ:** নিরূপক k² − 4ac = 0।

> D > 0 বাস্তব ভিন্ন, D = 0 সমান, D < 0 জটিল মূল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1x² + kx + 3 = 0 সমীকরণের মূলদ্বয় বাস্তব ও সমান হলে k এর ধনাত্মক মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.46"},{"key":"b","text":"12"},{"key":"c","text":"6"},{"key":"d","text":"1.73"}]$j$::jsonb, 'engine:AM2.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 2) and not exists (select 1 from questions x where x.body = $j$1x² + kx + 3 = 0 সমীকরণের মূলদ্বয় বাস্তব ও সমান হলে k এর ধনাত্মক মান কত?$j$ and x.source_note = 'engine:AM2.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$নিরূপক শূন্য: k² − 4·1·3 = 0।
k = √12 ≈ 3.46।

অন্যগুলো কেন নয়:
- **খ:** k² = 4ac — বর্গমূল নাও।
- **গ:** k = 2√(ac)।
- **ঘ:** নিরূপক k² − 4ac = 0।

> D > 0 বাস্তব ভিন্ন, D = 0 সমান, D < 0 জটিল মূল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2x² + kx + 2 = 0 সমীকরণের মূলদ্বয় বাস্তব ও সমান হলে k এর ধনাত্মক মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4"},{"key":"b","text":"2"},{"key":"c","text":"8"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:AM2.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 2) and not exists (select 1 from questions x where x.body = $j$2x² + kx + 2 = 0 সমীকরণের মূলদ্বয় বাস্তব ও সমান হলে k এর ধনাত্মক মান কত?$j$ and x.source_note = 'engine:AM2.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$নিরূপক শূন্য: k² − 4·2·2 = 0।
k = √16 ≈ 4।

অন্যগুলো কেন নয়:
- **খ:** নিরূপক k² − 4ac = 0।
- **গ:** k = 2√(ac)।
- **ঘ:** k² = 4ac — বর্গমূল নাও।

> D > 0 বাস্তব ভিন্ন, D = 0 সমান, D < 0 জটিল মূল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1x² + kx + 3 = 0 সমীকরণের মূলদ্বয় বাস্তব ও সমান হলে k এর ধনাত্মক মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.73"},{"key":"b","text":"6"},{"key":"c","text":"3.46"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:AM2.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 2) and not exists (select 1 from questions x where x.body = $j$1x² + kx + 3 = 0 সমীকরণের মূলদ্বয় বাস্তব ও সমান হলে k এর ধনাত্মক মান কত?$j$ and x.source_note = 'engine:AM2.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$নিরূপক শূন্য: k² − 4·1·3 = 0।
k = √12 ≈ 3.46।

অন্যগুলো কেন নয়:
- **ক:** নিরূপক k² − 4ac = 0।
- **খ:** k = 2√(ac)।
- **ঘ:** k² = 4ac — বর্গমূল নাও।

> D > 0 বাস্তব ভিন্ন, D = 0 সমান, D < 0 জটিল মূল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1x² + kx + 3 = 0 সমীকরণের মূলদ্বয় বাস্তব ও সমান হলে k এর ধনাত্মক মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"12"},{"key":"b","text":"1.73"},{"key":"c","text":"6"},{"key":"d","text":"3.46"}]$j$::jsonb, 'engine:AM2.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 2) and not exists (select 1 from questions x where x.body = $j$1x² + kx + 3 = 0 সমীকরণের মূলদ্বয় বাস্তব ও সমান হলে k এর ধনাত্মক মান কত?$j$ and x.source_note = 'engine:AM2.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$নিরূপক শূন্য: k² − 4·1·3 = 0।
k = √12 ≈ 3.46।

অন্যগুলো কেন নয়:
- **ক:** k² = 4ac — বর্গমূল নাও।
- **খ:** নিরূপক k² − 4ac = 0।
- **গ:** k = 2√(ac)।

> D > 0 বাস্তব ভিন্ন, D = 0 সমান, D < 0 জটিল মূল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2x² + kx + 8 = 0 সমীকরণের মূলদ্বয় বাস্তব ও সমান হলে k এর ধনাত্মক মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4"},{"key":"b","text":"8"},{"key":"c","text":"32"},{"key":"d","text":"64"}]$j$::jsonb, 'engine:AM2.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 2) and not exists (select 1 from questions x where x.body = $j$2x² + kx + 8 = 0 সমীকরণের মূলদ্বয় বাস্তব ও সমান হলে k এর ধনাত্মক মান কত?$j$ and x.source_note = 'engine:AM2.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$নিরূপক শূন্য: k² − 4·2·8 = 0।
k = √64 ≈ 8।

অন্যগুলো কেন নয়:
- **ক:** নিরূপক k² − 4ac = 0।
- **গ:** k = 2√(ac)।
- **ঘ:** k² = 4ac — বর্গমূল নাও।

> D > 0 বাস্তব ভিন্ন, D = 0 সমান, D < 0 জটিল মূল।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM2.4.5.t001', pg_temp.tid('hmath2', 4, 5), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM2.4.5.t001","topic":5,"level":3,"vars":{"a":{"set":[1,2]},"b":{"set":[-6,3]},"c":{"set":[11,-4]},"d":{"set":[-6,5]}},"variants":[{"stems":["{a}x³ + ({b})x² + ({c})x + ({d}) = 0 সমীকরণের তিনটি মূলের গুণফল কত?"],"answer":"-d/a","format":"exact","positive":false,"distractors":[{"expr":"d/a","why":"ত্রিঘাতে গুণফল = −d/a।"},{"expr":"-b/a","why":"এটা মূলত্রয়ের যোগফল।"},{"expr":"c/a","why":"এটা দুটি দুটি করে গুণফলের যোগফল।"}],"solution":["αβγ = −d/a = −({d})/{a}।","= {=-d/a|r2}।"]}],"concept":["ত্রিঘাত: Σα = −b/a, Σαβ = c/a, αβγ = −d/a।"],"constraints":["d != b","-d != c"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2x³ + (3)x² + (−4)x + (5) = 0 সমীকরণের তিনটি মূলের গুণফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{5}{2}$"},{"key":"b","text":"−2"},{"key":"c","text":"$-\\frac{3}{2}$"},{"key":"d","text":"$-\\frac{5}{2}$"}]$j$::jsonb, 'engine:AM2.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 5) and not exists (select 1 from questions x where x.body = $j$2x³ + (3)x² + (−4)x + (5) = 0 সমীকরণের তিনটি মূলের গুণফল কত?$j$ and x.source_note = 'engine:AM2.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$αβγ = −d/a = −(5)/2।
= −2.5।

অন্যগুলো কেন নয়:
- **ক:** ত্রিঘাতে গুণফল = −d/a।
- **খ:** এটা দুটি দুটি করে গুণফলের যোগফল।
- **গ:** এটা মূলত্রয়ের যোগফল।

> ত্রিঘাত: Σα = −b/a, Σαβ = c/a, αβγ = −d/a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1x³ + (−6)x² + (−4)x + (5) = 0 সমীকরণের তিনটি মূলের গুণফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6"},{"key":"b","text":"5"},{"key":"c","text":"−4"},{"key":"d","text":"−5"}]$j$::jsonb, 'engine:AM2.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 5) and not exists (select 1 from questions x where x.body = $j$1x³ + (−6)x² + (−4)x + (5) = 0 সমীকরণের তিনটি মূলের গুণফল কত?$j$ and x.source_note = 'engine:AM2.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$αβγ = −d/a = −(5)/1।
= −5।

অন্যগুলো কেন নয়:
- **ক:** এটা মূলত্রয়ের যোগফল।
- **খ:** ত্রিঘাতে গুণফল = −d/a।
- **গ:** এটা দুটি দুটি করে গুণফলের যোগফল।

> ত্রিঘাত: Σα = −b/a, Σαβ = c/a, αβγ = −d/a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2x³ + (3)x² + (11)x + (−6) = 0 সমীকরণের তিনটি মূলের গুণফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{11}{2}$"},{"key":"b","text":"$-\\frac{3}{2}$"},{"key":"c","text":"−3"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:AM2.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 5) and not exists (select 1 from questions x where x.body = $j$2x³ + (3)x² + (11)x + (−6) = 0 সমীকরণের তিনটি মূলের গুণফল কত?$j$ and x.source_note = 'engine:AM2.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$αβγ = −d/a = −(−6)/2।
= 3।

অন্যগুলো কেন নয়:
- **ক:** এটা দুটি দুটি করে গুণফলের যোগফল।
- **খ:** এটা মূলত্রয়ের যোগফল।
- **গ:** ত্রিঘাতে গুণফল = −d/a।

> ত্রিঘাত: Σα = −b/a, Σαβ = c/a, αβγ = −d/a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1x³ + (3)x² + (−4)x + (5) = 0 সমীকরণের তিনটি মূলের গুণফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−5"},{"key":"b","text":"5"},{"key":"c","text":"−3"},{"key":"d","text":"−4"}]$j$::jsonb, 'engine:AM2.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 5) and not exists (select 1 from questions x where x.body = $j$1x³ + (3)x² + (−4)x + (5) = 0 সমীকরণের তিনটি মূলের গুণফল কত?$j$ and x.source_note = 'engine:AM2.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$αβγ = −d/a = −(5)/1।
= −5।

অন্যগুলো কেন নয়:
- **খ:** ত্রিঘাতে গুণফল = −d/a।
- **গ:** এটা মূলত্রয়ের যোগফল।
- **ঘ:** এটা দুটি দুটি করে গুণফলের যোগফল।

> ত্রিঘাত: Σα = −b/a, Σαβ = c/a, αβγ = −d/a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2x³ + (−6)x² + (11)x + (5) = 0 সমীকরণের তিনটি মূলের গুণফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3"},{"key":"b","text":"$-\\frac{5}{2}$"},{"key":"c","text":"$\\frac{5}{2}$"},{"key":"d","text":"$\\frac{11}{2}$"}]$j$::jsonb, 'engine:AM2.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 5) and not exists (select 1 from questions x where x.body = $j$2x³ + (−6)x² + (11)x + (5) = 0 সমীকরণের তিনটি মূলের গুণফল কত?$j$ and x.source_note = 'engine:AM2.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$αβγ = −d/a = −(5)/2।
= −2.5।

অন্যগুলো কেন নয়:
- **ক:** এটা মূলত্রয়ের যোগফল।
- **গ:** ত্রিঘাতে গুণফল = −d/a।
- **ঘ:** এটা দুটি দুটি করে গুণফলের যোগফল।

> ত্রিঘাত: Σα = −b/a, Σαβ = c/a, αβγ = −d/a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2x³ + (3)x² + (−4)x + (−6) = 0 সমীকরণের তিনটি মূলের গুণফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$-\\frac{3}{2}$"},{"key":"b","text":"−3"},{"key":"c","text":"3"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:AM2.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 5) and not exists (select 1 from questions x where x.body = $j$2x³ + (3)x² + (−4)x + (−6) = 0 সমীকরণের তিনটি মূলের গুণফল কত?$j$ and x.source_note = 'engine:AM2.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$αβγ = −d/a = −(−6)/2।
= 3।

অন্যগুলো কেন নয়:
- **ক:** এটা মূলত্রয়ের যোগফল।
- **খ:** ত্রিঘাতে গুণফল = −d/a।
- **ঘ:** এটা দুটি দুটি করে গুণফলের যোগফল।

> ত্রিঘাত: Σα = −b/a, Σαβ = c/a, αβγ = −d/a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1x³ + (3)x² + (11)x + (−6) = 0 সমীকরণের তিনটি মূলের গুণফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−6"},{"key":"b","text":"6"},{"key":"c","text":"11"},{"key":"d","text":"−3"}]$j$::jsonb, 'engine:AM2.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 5) and not exists (select 1 from questions x where x.body = $j$1x³ + (3)x² + (11)x + (−6) = 0 সমীকরণের তিনটি মূলের গুণফল কত?$j$ and x.source_note = 'engine:AM2.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$αβγ = −d/a = −(−6)/1।
= 6।

অন্যগুলো কেন নয়:
- **ক:** ত্রিঘাতে গুণফল = −d/a।
- **গ:** এটা দুটি দুটি করে গুণফলের যোগফল।
- **ঘ:** এটা মূলত্রয়ের যোগফল।

> ত্রিঘাত: Σα = −b/a, Σαβ = c/a, αβγ = −d/a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2x³ + (3)x² + (−4)x + (5) = 0 সমীকরণের তিনটি মূলের গুণফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$-\\frac{3}{2}$"},{"key":"b","text":"$\\frac{5}{2}$"},{"key":"c","text":"−2"},{"key":"d","text":"$-\\frac{5}{2}$"}]$j$::jsonb, 'engine:AM2.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 5) and not exists (select 1 from questions x where x.body = $j$2x³ + (3)x² + (−4)x + (5) = 0 সমীকরণের তিনটি মূলের গুণফল কত?$j$ and x.source_note = 'engine:AM2.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$αβγ = −d/a = −(5)/2।
= −2.5।

অন্যগুলো কেন নয়:
- **ক:** এটা মূলত্রয়ের যোগফল।
- **খ:** ত্রিঘাতে গুণফল = −d/a।
- **গ:** এটা দুটি দুটি করে গুণফলের যোগফল।

> ত্রিঘাত: Σα = −b/a, Σαβ = c/a, αβγ = −d/a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2x³ + (−6)x² + (−4)x + (5) = 0 সমীকরণের তিনটি মূলের গুণফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3"},{"key":"b","text":"$-\\frac{5}{2}$"},{"key":"c","text":"−2"},{"key":"d","text":"$\\frac{5}{2}$"}]$j$::jsonb, 'engine:AM2.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 5) and not exists (select 1 from questions x where x.body = $j$2x³ + (−6)x² + (−4)x + (5) = 0 সমীকরণের তিনটি মূলের গুণফল কত?$j$ and x.source_note = 'engine:AM2.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$αβγ = −d/a = −(5)/2।
= −2.5।

অন্যগুলো কেন নয়:
- **ক:** এটা মূলত্রয়ের যোগফল।
- **গ:** এটা দুটি দুটি করে গুণফলের যোগফল।
- **ঘ:** ত্রিঘাতে গুণফল = −d/a।

> ত্রিঘাত: Σα = −b/a, Σαβ = c/a, αβγ = −d/a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2x³ + (3)x² + (11)x + (5) = 0 সমীকরণের তিনটি মূলের গুণফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$-\\frac{3}{2}$"},{"key":"b","text":"$-\\frac{5}{2}$"},{"key":"c","text":"$\\frac{11}{2}$"},{"key":"d","text":"$\\frac{5}{2}$"}]$j$::jsonb, 'engine:AM2.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 5) and not exists (select 1 from questions x where x.body = $j$2x³ + (3)x² + (11)x + (5) = 0 সমীকরণের তিনটি মূলের গুণফল কত?$j$ and x.source_note = 'engine:AM2.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$αβγ = −d/a = −(5)/2।
= −2.5।

অন্যগুলো কেন নয়:
- **ক:** এটা মূলত্রয়ের যোগফল।
- **গ:** এটা দুটি দুটি করে গুণফলের যোগফল।
- **ঘ:** ত্রিঘাতে গুণফল = −d/a।

> ত্রিঘাত: Σα = −b/a, Σαβ = c/a, αβγ = −d/a।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM2.4.4.t001', pg_temp.tid('hmath2', 4, 4), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM2.4.4.t001","topic":4,"level":3,"vars":{"p":{"set":[1,2,3]},"q":{"set":[4,5,-1]}},"variants":[{"stems":["যে দ্বিঘাত সমীকরণের মূলদ্বয় {p} ও ({q}), তার x এর সহগ কত (x² এর সহগ 1)?"],"answer":"-(p + q)","format":"int","positive":false,"distractors":[{"expr":"p + q","why":"x² − (যোগফল)x + গুণফল।"},{"expr":"p*q","why":"এটা ধ্রুবক পদ।"},{"expr":"-(p*q)","why":"x এর সহগ = −(যোগফল)।"}],"solution":["সমীকরণ: x² − ({p} + ({q}))x + {p}·({q}) = 0।","x এর সহগ = {=-(p + q)|int}।"]}],"concept":["মূল দেওয়া থাকলে: x² − Sx + P = 0।"],"constraints":["p + q != 0","-(p + q) != p*q","p + q != p*q"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$যে দ্বিঘাত সমীকরণের মূলদ্বয় 2 ও (4), তার x এর সহগ কত (x² এর সহগ 1)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8"},{"key":"b","text":"−8"},{"key":"c","text":"6"},{"key":"d","text":"−6"}]$j$::jsonb, 'engine:AM2.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 4) and not exists (select 1 from questions x where x.body = $j$যে দ্বিঘাত সমীকরণের মূলদ্বয় 2 ও (4), তার x এর সহগ কত (x² এর সহগ 1)?$j$ and x.source_note = 'engine:AM2.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সমীকরণ: x² − (2 + (4))x + 2·(4) = 0।
x এর সহগ = −6।

অন্যগুলো কেন নয়:
- **ক:** এটা ধ্রুবক পদ।
- **খ:** x এর সহগ = −(যোগফল)।
- **গ:** x² − (যোগফল)x + গুণফল।

> মূল দেওয়া থাকলে: x² − Sx + P = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$যে দ্বিঘাত সমীকরণের মূলদ্বয় 3 ও (4), তার x এর সহগ কত (x² এর সহগ 1)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"12"},{"key":"b","text":"7"},{"key":"c","text":"−12"},{"key":"d","text":"−7"}]$j$::jsonb, 'engine:AM2.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 4) and not exists (select 1 from questions x where x.body = $j$যে দ্বিঘাত সমীকরণের মূলদ্বয় 3 ও (4), তার x এর সহগ কত (x² এর সহগ 1)?$j$ and x.source_note = 'engine:AM2.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সমীকরণ: x² − (3 + (4))x + 3·(4) = 0।
x এর সহগ = −7।

অন্যগুলো কেন নয়:
- **ক:** এটা ধ্রুবক পদ।
- **খ:** x² − (যোগফল)x + গুণফল।
- **গ:** x এর সহগ = −(যোগফল)।

> মূল দেওয়া থাকলে: x² − Sx + P = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$যে দ্বিঘাত সমীকরণের মূলদ্বয় 2 ও (−1), তার x এর সহগ কত (x² এর সহগ 1)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−1"},{"key":"b","text":"1"},{"key":"c","text":"−2"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:AM2.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 4) and not exists (select 1 from questions x where x.body = $j$যে দ্বিঘাত সমীকরণের মূলদ্বয় 2 ও (−1), তার x এর সহগ কত (x² এর সহগ 1)?$j$ and x.source_note = 'engine:AM2.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সমীকরণ: x² − (2 + (−1))x + 2·(−1) = 0।
x এর সহগ = −1।

অন্যগুলো কেন নয়:
- **খ:** x² − (যোগফল)x + গুণফল।
- **গ:** এটা ধ্রুবক পদ।
- **ঘ:** x এর সহগ = −(যোগফল)।

> মূল দেওয়া থাকলে: x² − Sx + P = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$যে দ্বিঘাত সমীকরণের মূলদ্বয় 2 ও (4), তার x এর সহগ কত (x² এর সহগ 1)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6"},{"key":"b","text":"−8"},{"key":"c","text":"−6"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:AM2.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 4) and not exists (select 1 from questions x where x.body = $j$যে দ্বিঘাত সমীকরণের মূলদ্বয় 2 ও (4), তার x এর সহগ কত (x² এর সহগ 1)?$j$ and x.source_note = 'engine:AM2.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সমীকরণ: x² − (2 + (4))x + 2·(4) = 0।
x এর সহগ = −6।

অন্যগুলো কেন নয়:
- **ক:** x² − (যোগফল)x + গুণফল।
- **খ:** x এর সহগ = −(যোগফল)।
- **ঘ:** এটা ধ্রুবক পদ।

> মূল দেওয়া থাকলে: x² − Sx + P = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$যে দ্বিঘাত সমীকরণের মূলদ্বয় 2 ও (−1), তার x এর সহগ কত (x² এর সহগ 1)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2"},{"key":"b","text":"1"},{"key":"c","text":"−2"},{"key":"d","text":"−1"}]$j$::jsonb, 'engine:AM2.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 4) and not exists (select 1 from questions x where x.body = $j$যে দ্বিঘাত সমীকরণের মূলদ্বয় 2 ও (−1), তার x এর সহগ কত (x² এর সহগ 1)?$j$ and x.source_note = 'engine:AM2.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সমীকরণ: x² − (2 + (−1))x + 2·(−1) = 0।
x এর সহগ = −1।

অন্যগুলো কেন নয়:
- **ক:** x এর সহগ = −(যোগফল)।
- **খ:** x² − (যোগফল)x + গুণফল।
- **গ:** এটা ধ্রুবক পদ।

> মূল দেওয়া থাকলে: x² − Sx + P = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$যে দ্বিঘাত সমীকরণের মূলদ্বয় 2 ও (5), তার x এর সহগ কত (x² এর সহগ 1)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−7"},{"key":"b","text":"7"},{"key":"c","text":"10"},{"key":"d","text":"−10"}]$j$::jsonb, 'engine:AM2.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 4) and not exists (select 1 from questions x where x.body = $j$যে দ্বিঘাত সমীকরণের মূলদ্বয় 2 ও (5), তার x এর সহগ কত (x² এর সহগ 1)?$j$ and x.source_note = 'engine:AM2.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সমীকরণ: x² − (2 + (5))x + 2·(5) = 0।
x এর সহগ = −7।

অন্যগুলো কেন নয়:
- **খ:** x² − (যোগফল)x + গুণফল।
- **গ:** এটা ধ্রুবক পদ।
- **ঘ:** x এর সহগ = −(যোগফল)।

> মূল দেওয়া থাকলে: x² − Sx + P = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$যে দ্বিঘাত সমীকরণের মূলদ্বয় 1 ও (5), তার x এর সহগ কত (x² এর সহগ 1)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−6"},{"key":"b","text":"6"},{"key":"c","text":"−5"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:AM2.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 4) and not exists (select 1 from questions x where x.body = $j$যে দ্বিঘাত সমীকরণের মূলদ্বয় 1 ও (5), তার x এর সহগ কত (x² এর সহগ 1)?$j$ and x.source_note = 'engine:AM2.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সমীকরণ: x² − (1 + (5))x + 1·(5) = 0।
x এর সহগ = −6।

অন্যগুলো কেন নয়:
- **খ:** x² − (যোগফল)x + গুণফল।
- **গ:** x এর সহগ = −(যোগফল)।
- **ঘ:** এটা ধ্রুবক পদ।

> মূল দেওয়া থাকলে: x² − Sx + P = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$যে দ্বিঘাত সমীকরণের মূলদ্বয় 2 ও (−1), তার x এর সহগ কত (x² এর সহগ 1)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−2"},{"key":"b","text":"2"},{"key":"c","text":"1"},{"key":"d","text":"−1"}]$j$::jsonb, 'engine:AM2.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 4) and not exists (select 1 from questions x where x.body = $j$যে দ্বিঘাত সমীকরণের মূলদ্বয় 2 ও (−1), তার x এর সহগ কত (x² এর সহগ 1)?$j$ and x.source_note = 'engine:AM2.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সমীকরণ: x² − (2 + (−1))x + 2·(−1) = 0।
x এর সহগ = −1।

অন্যগুলো কেন নয়:
- **ক:** এটা ধ্রুবক পদ।
- **খ:** x এর সহগ = −(যোগফল)।
- **গ:** x² − (যোগফল)x + গুণফল।

> মূল দেওয়া থাকলে: x² − Sx + P = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$যে দ্বিঘাত সমীকরণের মূলদ্বয় 1 ও (5), তার x এর সহগ কত (x² এর সহগ 1)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−5"},{"key":"b","text":"6"},{"key":"c","text":"−6"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:AM2.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 4) and not exists (select 1 from questions x where x.body = $j$যে দ্বিঘাত সমীকরণের মূলদ্বয় 1 ও (5), তার x এর সহগ কত (x² এর সহগ 1)?$j$ and x.source_note = 'engine:AM2.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সমীকরণ: x² − (1 + (5))x + 1·(5) = 0।
x এর সহগ = −6।

অন্যগুলো কেন নয়:
- **ক:** x এর সহগ = −(যোগফল)।
- **খ:** x² − (যোগফল)x + গুণফল।
- **ঘ:** এটা ধ্রুবক পদ।

> মূল দেওয়া থাকলে: x² − Sx + P = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$যে দ্বিঘাত সমীকরণের মূলদ্বয় 3 ও (4), তার x এর সহগ কত (x² এর সহগ 1)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"12"},{"key":"b","text":"−12"},{"key":"c","text":"−7"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:AM2.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 4) and not exists (select 1 from questions x where x.body = $j$যে দ্বিঘাত সমীকরণের মূলদ্বয় 3 ও (4), তার x এর সহগ কত (x² এর সহগ 1)?$j$ and x.source_note = 'engine:AM2.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সমীকরণ: x² − (3 + (4))x + 3·(4) = 0।
x এর সহগ = −7।

অন্যগুলো কেন নয়:
- **ক:** এটা ধ্রুবক পদ।
- **খ:** x এর সহগ = −(যোগফল)।
- **ঘ:** x² − (যোগফল)x + গুণফল।

> মূল দেওয়া থাকলে: x² − Sx + P = 0।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM2.5.3.t001', pg_temp.tid('hmath2', 5, 3), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM2.5.3.t001","topic":3,"level":3,"vars":{"n":{"set":[3,4,5,6]}},"variants":[{"stems":["$\\left(x + \\dfrac1x\\right)$ কে {=2*n|int} ঘাতে বিস্তৃত করলে x-বর্জিত পদের মান কত?"],"answer":"nCr(2*n, n)","format":"int","positive":true,"distractors":[{"expr":"nCr(2*n, n - 1)","why":"x-বর্জিত পদে r = n।"},{"expr":"nCr(2*n, n)/2","why":"পূর্ণ সহগ।"},{"expr":"2^(2*n)","why":"এটা সব সহগের যোগফল।"}],"solution":["সাধারণ পদ ²ⁿCᵣ x^(2n − 2r); x-বর্জিত হলে r = {n}।","পদ = C({=2*n|int}, {n}) = {=nCr(2*n, n)|int}।"]}],"concept":["x-বর্জিত পদ: x এর ঘাত শূন্য বসিয়ে r বের করো।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\left(x + \dfrac1x\right)$ কে 8 ঘাতে বিস্তৃত করলে x-বর্জিত পদের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"56"},{"key":"b","text":"256"},{"key":"c","text":"70"},{"key":"d","text":"35"}]$j$::jsonb, 'engine:AM2.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 3) and not exists (select 1 from questions x where x.body = $j$$\left(x + \dfrac1x\right)$ কে 8 ঘাতে বিস্তৃত করলে x-বর্জিত পদের মান কত?$j$ and x.source_note = 'engine:AM2.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সাধারণ পদ ²ⁿCᵣ x^(2n − 2r); x-বর্জিত হলে r = 4।
পদ = C(8, 4) = 70।

অন্যগুলো কেন নয়:
- **ক:** x-বর্জিত পদে r = n।
- **খ:** এটা সব সহগের যোগফল।
- **ঘ:** পূর্ণ সহগ।

> x-বর্জিত পদ: x এর ঘাত শূন্য বসিয়ে r বের করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\left(x + \dfrac1x\right)$ কে 12 ঘাতে বিস্তৃত করলে x-বর্জিত পদের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4096"},{"key":"b","text":"462"},{"key":"c","text":"792"},{"key":"d","text":"924"}]$j$::jsonb, 'engine:AM2.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 3) and not exists (select 1 from questions x where x.body = $j$$\left(x + \dfrac1x\right)$ কে 12 ঘাতে বিস্তৃত করলে x-বর্জিত পদের মান কত?$j$ and x.source_note = 'engine:AM2.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সাধারণ পদ ²ⁿCᵣ x^(2n − 2r); x-বর্জিত হলে r = 6।
পদ = C(12, 6) = 924।

অন্যগুলো কেন নয়:
- **ক:** এটা সব সহগের যোগফল।
- **খ:** পূর্ণ সহগ।
- **গ:** x-বর্জিত পদে r = n।

> x-বর্জিত পদ: x এর ঘাত শূন্য বসিয়ে r বের করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\left(x + \dfrac1x\right)$ কে 8 ঘাতে বিস্তৃত করলে x-বর্জিত পদের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"70"},{"key":"b","text":"56"},{"key":"c","text":"35"},{"key":"d","text":"256"}]$j$::jsonb, 'engine:AM2.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 3) and not exists (select 1 from questions x where x.body = $j$$\left(x + \dfrac1x\right)$ কে 8 ঘাতে বিস্তৃত করলে x-বর্জিত পদের মান কত?$j$ and x.source_note = 'engine:AM2.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সাধারণ পদ ²ⁿCᵣ x^(2n − 2r); x-বর্জিত হলে r = 4।
পদ = C(8, 4) = 70।

অন্যগুলো কেন নয়:
- **খ:** x-বর্জিত পদে r = n।
- **গ:** পূর্ণ সহগ।
- **ঘ:** এটা সব সহগের যোগফল।

> x-বর্জিত পদ: x এর ঘাত শূন্য বসিয়ে r বের করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\left(x + \dfrac1x\right)$ কে 6 ঘাতে বিস্তৃত করলে x-বর্জিত পদের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"64"},{"key":"b","text":"10"},{"key":"c","text":"15"},{"key":"d","text":"20"}]$j$::jsonb, 'engine:AM2.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 3) and not exists (select 1 from questions x where x.body = $j$$\left(x + \dfrac1x\right)$ কে 6 ঘাতে বিস্তৃত করলে x-বর্জিত পদের মান কত?$j$ and x.source_note = 'engine:AM2.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সাধারণ পদ ²ⁿCᵣ x^(2n − 2r); x-বর্জিত হলে r = 3।
পদ = C(6, 3) = 20।

অন্যগুলো কেন নয়:
- **ক:** এটা সব সহগের যোগফল।
- **খ:** পূর্ণ সহগ।
- **গ:** x-বর্জিত পদে r = n।

> x-বর্জিত পদ: x এর ঘাত শূন্য বসিয়ে r বের করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\left(x + \dfrac1x\right)$ কে 12 ঘাতে বিস্তৃত করলে x-বর্জিত পদের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"924"},{"key":"b","text":"792"},{"key":"c","text":"4096"},{"key":"d","text":"462"}]$j$::jsonb, 'engine:AM2.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 3) and not exists (select 1 from questions x where x.body = $j$$\left(x + \dfrac1x\right)$ কে 12 ঘাতে বিস্তৃত করলে x-বর্জিত পদের মান কত?$j$ and x.source_note = 'engine:AM2.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সাধারণ পদ ²ⁿCᵣ x^(2n − 2r); x-বর্জিত হলে r = 6।
পদ = C(12, 6) = 924।

অন্যগুলো কেন নয়:
- **খ:** x-বর্জিত পদে r = n।
- **গ:** এটা সব সহগের যোগফল।
- **ঘ:** পূর্ণ সহগ।

> x-বর্জিত পদ: x এর ঘাত শূন্য বসিয়ে r বের করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\left(x + \dfrac1x\right)$ কে 8 ঘাতে বিস্তৃত করলে x-বর্জিত পদের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"56"},{"key":"b","text":"35"},{"key":"c","text":"256"},{"key":"d","text":"70"}]$j$::jsonb, 'engine:AM2.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 3) and not exists (select 1 from questions x where x.body = $j$$\left(x + \dfrac1x\right)$ কে 8 ঘাতে বিস্তৃত করলে x-বর্জিত পদের মান কত?$j$ and x.source_note = 'engine:AM2.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সাধারণ পদ ²ⁿCᵣ x^(2n − 2r); x-বর্জিত হলে r = 4।
পদ = C(8, 4) = 70।

অন্যগুলো কেন নয়:
- **ক:** x-বর্জিত পদে r = n।
- **খ:** পূর্ণ সহগ।
- **গ:** এটা সব সহগের যোগফল।

> x-বর্জিত পদ: x এর ঘাত শূন্য বসিয়ে r বের করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\left(x + \dfrac1x\right)$ কে 6 ঘাতে বিস্তৃত করলে x-বর্জিত পদের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"15"},{"key":"b","text":"20"},{"key":"c","text":"10"},{"key":"d","text":"64"}]$j$::jsonb, 'engine:AM2.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 3) and not exists (select 1 from questions x where x.body = $j$$\left(x + \dfrac1x\right)$ কে 6 ঘাতে বিস্তৃত করলে x-বর্জিত পদের মান কত?$j$ and x.source_note = 'engine:AM2.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সাধারণ পদ ²ⁿCᵣ x^(2n − 2r); x-বর্জিত হলে r = 3।
পদ = C(6, 3) = 20।

অন্যগুলো কেন নয়:
- **ক:** x-বর্জিত পদে r = n।
- **গ:** পূর্ণ সহগ।
- **ঘ:** এটা সব সহগের যোগফল।

> x-বর্জিত পদ: x এর ঘাত শূন্য বসিয়ে r বের করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\left(x + \dfrac1x\right)$ কে 10 ঘাতে বিস্তৃত করলে x-বর্জিত পদের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"252"},{"key":"b","text":"1024"},{"key":"c","text":"210"},{"key":"d","text":"126"}]$j$::jsonb, 'engine:AM2.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 3) and not exists (select 1 from questions x where x.body = $j$$\left(x + \dfrac1x\right)$ কে 10 ঘাতে বিস্তৃত করলে x-বর্জিত পদের মান কত?$j$ and x.source_note = 'engine:AM2.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সাধারণ পদ ²ⁿCᵣ x^(2n − 2r); x-বর্জিত হলে r = 5।
পদ = C(10, 5) = 252।

অন্যগুলো কেন নয়:
- **খ:** এটা সব সহগের যোগফল।
- **গ:** x-বর্জিত পদে r = n।
- **ঘ:** পূর্ণ সহগ।

> x-বর্জিত পদ: x এর ঘাত শূন্য বসিয়ে r বের করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\left(x + \dfrac1x\right)$ কে 8 ঘাতে বিস্তৃত করলে x-বর্জিত পদের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"70"},{"key":"b","text":"35"},{"key":"c","text":"256"},{"key":"d","text":"56"}]$j$::jsonb, 'engine:AM2.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 3) and not exists (select 1 from questions x where x.body = $j$$\left(x + \dfrac1x\right)$ কে 8 ঘাতে বিস্তৃত করলে x-বর্জিত পদের মান কত?$j$ and x.source_note = 'engine:AM2.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সাধারণ পদ ²ⁿCᵣ x^(2n − 2r); x-বর্জিত হলে r = 4।
পদ = C(8, 4) = 70।

অন্যগুলো কেন নয়:
- **খ:** পূর্ণ সহগ।
- **গ:** এটা সব সহগের যোগফল।
- **ঘ:** x-বর্জিত পদে r = n।

> x-বর্জিত পদ: x এর ঘাত শূন্য বসিয়ে r বের করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\left(x + \dfrac1x\right)$ কে 10 ঘাতে বিস্তৃত করলে x-বর্জিত পদের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"126"},{"key":"b","text":"210"},{"key":"c","text":"252"},{"key":"d","text":"1024"}]$j$::jsonb, 'engine:AM2.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 3) and not exists (select 1 from questions x where x.body = $j$$\left(x + \dfrac1x\right)$ কে 10 ঘাতে বিস্তৃত করলে x-বর্জিত পদের মান কত?$j$ and x.source_note = 'engine:AM2.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সাধারণ পদ ²ⁿCᵣ x^(2n − 2r); x-বর্জিত হলে r = 5।
পদ = C(10, 5) = 252।

অন্যগুলো কেন নয়:
- **ক:** পূর্ণ সহগ।
- **খ:** x-বর্জিত পদে r = n।
- **ঘ:** এটা সব সহগের যোগফল।

> x-বর্জিত পদ: x এর ঘাত শূন্য বসিয়ে r বের করো।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM2.5.1.t001', pg_temp.tid('hmath2', 5, 1), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM2.5.1.t001","topic":1,"level":3,"vars":{"n":{"set":[5,6,7,8]},"a":{"set":[2,3]}},"variants":[{"stems":["$(1 + {a}x)$ কে {n} ঘাতে বিস্তৃত করলে x² পদের সহগ কত?"],"answer":"nCr(n, 2)*a*a","format":"int","positive":true,"distractors":[{"expr":"nCr(n, 2)*a","why":"aˣ² → a² গুণ।"},{"expr":"nCr(n, 2)","why":"a² দিয়ে গুণ।"},{"expr":"nCr(n, 3)*a*a*a","why":"এটা x³ এর সহগ।"}],"solution":["x² পদ = ⁿC₂ ({a}x)²।","সহগ = {=nCr(n, 2)|int} × {=a*a|int} = {=nCr(n, 2)*a*a|int}।"]}],"concept":["(1 + ax)ⁿ এ xʳ এর সহগ ⁿCᵣ aʳ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 + 3x)$ কে 8 ঘাতে বিস্তৃত করলে x² পদের সহগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"28"},{"key":"b","text":"1512"},{"key":"c","text":"252"},{"key":"d","text":"84"}]$j$::jsonb, 'engine:AM2.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$$(1 + 3x)$ কে 8 ঘাতে বিস্তৃত করলে x² পদের সহগ কত?$j$ and x.source_note = 'engine:AM2.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$x² পদ = ⁿC₂ (3x)²।
সহগ = 28 × 9 = 252।

অন্যগুলো কেন নয়:
- **ক:** a² দিয়ে গুণ।
- **খ:** এটা x³ এর সহগ।
- **ঘ:** aˣ² → a² গুণ।

> (1 + ax)ⁿ এ xʳ এর সহগ ⁿCᵣ aʳ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 + 2x)$ কে 6 ঘাতে বিস্তৃত করলে x² পদের সহগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"15"},{"key":"b","text":"30"},{"key":"c","text":"60"},{"key":"d","text":"160"}]$j$::jsonb, 'engine:AM2.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$$(1 + 2x)$ কে 6 ঘাতে বিস্তৃত করলে x² পদের সহগ কত?$j$ and x.source_note = 'engine:AM2.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$x² পদ = ⁿC₂ (2x)²।
সহগ = 15 × 4 = 60।

অন্যগুলো কেন নয়:
- **ক:** a² দিয়ে গুণ।
- **খ:** aˣ² → a² গুণ।
- **ঘ:** এটা x³ এর সহগ।

> (1 + ax)ⁿ এ xʳ এর সহগ ⁿCᵣ aʳ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 + 2x)$ কে 6 ঘাতে বিস্তৃত করলে x² পদের সহগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"15"},{"key":"b","text":"60"},{"key":"c","text":"30"},{"key":"d","text":"160"}]$j$::jsonb, 'engine:AM2.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$$(1 + 2x)$ কে 6 ঘাতে বিস্তৃত করলে x² পদের সহগ কত?$j$ and x.source_note = 'engine:AM2.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$x² পদ = ⁿC₂ (2x)²।
সহগ = 15 × 4 = 60।

অন্যগুলো কেন নয়:
- **ক:** a² দিয়ে গুণ।
- **গ:** aˣ² → a² গুণ।
- **ঘ:** এটা x³ এর সহগ।

> (1 + ax)ⁿ এ xʳ এর সহগ ⁿCᵣ aʳ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 + 3x)$ কে 8 ঘাতে বিস্তৃত করলে x² পদের সহগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"84"},{"key":"b","text":"28"},{"key":"c","text":"1512"},{"key":"d","text":"252"}]$j$::jsonb, 'engine:AM2.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$$(1 + 3x)$ কে 8 ঘাতে বিস্তৃত করলে x² পদের সহগ কত?$j$ and x.source_note = 'engine:AM2.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$x² পদ = ⁿC₂ (3x)²।
সহগ = 28 × 9 = 252।

অন্যগুলো কেন নয়:
- **ক:** aˣ² → a² গুণ।
- **খ:** a² দিয়ে গুণ।
- **গ:** এটা x³ এর সহগ।

> (1 + ax)ⁿ এ xʳ এর সহগ ⁿCᵣ aʳ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 + 3x)$ কে 7 ঘাতে বিস্তৃত করলে x² পদের সহগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"945"},{"key":"b","text":"21"},{"key":"c","text":"63"},{"key":"d","text":"189"}]$j$::jsonb, 'engine:AM2.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$$(1 + 3x)$ কে 7 ঘাতে বিস্তৃত করলে x² পদের সহগ কত?$j$ and x.source_note = 'engine:AM2.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$x² পদ = ⁿC₂ (3x)²।
সহগ = 21 × 9 = 189।

অন্যগুলো কেন নয়:
- **ক:** এটা x³ এর সহগ।
- **খ:** a² দিয়ে গুণ।
- **গ:** aˣ² → a² গুণ।

> (1 + ax)ⁿ এ xʳ এর সহগ ⁿCᵣ aʳ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 + 2x)$ কে 6 ঘাতে বিস্তৃত করলে x² পদের সহগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"60"},{"key":"b","text":"30"},{"key":"c","text":"15"},{"key":"d","text":"160"}]$j$::jsonb, 'engine:AM2.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$$(1 + 2x)$ কে 6 ঘাতে বিস্তৃত করলে x² পদের সহগ কত?$j$ and x.source_note = 'engine:AM2.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$x² পদ = ⁿC₂ (2x)²।
সহগ = 15 × 4 = 60।

অন্যগুলো কেন নয়:
- **খ:** aˣ² → a² গুণ।
- **গ:** a² দিয়ে গুণ।
- **ঘ:** এটা x³ এর সহগ।

> (1 + ax)ⁿ এ xʳ এর সহগ ⁿCᵣ aʳ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 + 3x)$ কে 8 ঘাতে বিস্তৃত করলে x² পদের সহগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"84"},{"key":"b","text":"28"},{"key":"c","text":"252"},{"key":"d","text":"1512"}]$j$::jsonb, 'engine:AM2.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$$(1 + 3x)$ কে 8 ঘাতে বিস্তৃত করলে x² পদের সহগ কত?$j$ and x.source_note = 'engine:AM2.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$x² পদ = ⁿC₂ (3x)²।
সহগ = 28 × 9 = 252।

অন্যগুলো কেন নয়:
- **ক:** aˣ² → a² গুণ।
- **খ:** a² দিয়ে গুণ।
- **ঘ:** এটা x³ এর সহগ।

> (1 + ax)ⁿ এ xʳ এর সহগ ⁿCᵣ aʳ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 + 3x)$ কে 6 ঘাতে বিস্তৃত করলে x² পদের সহগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"45"},{"key":"b","text":"15"},{"key":"c","text":"135"},{"key":"d","text":"540"}]$j$::jsonb, 'engine:AM2.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$$(1 + 3x)$ কে 6 ঘাতে বিস্তৃত করলে x² পদের সহগ কত?$j$ and x.source_note = 'engine:AM2.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$x² পদ = ⁿC₂ (3x)²।
সহগ = 15 × 9 = 135।

অন্যগুলো কেন নয়:
- **ক:** aˣ² → a² গুণ।
- **খ:** a² দিয়ে গুণ।
- **ঘ:** এটা x³ এর সহগ।

> (1 + ax)ⁿ এ xʳ এর সহগ ⁿCᵣ aʳ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 + 2x)$ কে 7 ঘাতে বিস্তৃত করলে x² পদের সহগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"84"},{"key":"b","text":"280"},{"key":"c","text":"21"},{"key":"d","text":"42"}]$j$::jsonb, 'engine:AM2.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$$(1 + 2x)$ কে 7 ঘাতে বিস্তৃত করলে x² পদের সহগ কত?$j$ and x.source_note = 'engine:AM2.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$x² পদ = ⁿC₂ (2x)²।
সহগ = 21 × 4 = 84।

অন্যগুলো কেন নয়:
- **খ:** এটা x³ এর সহগ।
- **গ:** a² দিয়ে গুণ।
- **ঘ:** aˣ² → a² গুণ।

> (1 + ax)ⁿ এ xʳ এর সহগ ⁿCᵣ aʳ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 + 3x)$ কে 7 ঘাতে বিস্তৃত করলে x² পদের সহগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"63"},{"key":"b","text":"21"},{"key":"c","text":"945"},{"key":"d","text":"189"}]$j$::jsonb, 'engine:AM2.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$$(1 + 3x)$ কে 7 ঘাতে বিস্তৃত করলে x² পদের সহগ কত?$j$ and x.source_note = 'engine:AM2.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$x² পদ = ⁿC₂ (3x)²।
সহগ = 21 × 9 = 189।

অন্যগুলো কেন নয়:
- **ক:** aˣ² → a² গুণ।
- **খ:** a² দিয়ে গুণ।
- **গ:** এটা x³ এর সহগ।

> (1 + ax)ⁿ এ xʳ এর সহগ ⁿCᵣ aʳ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM2.5.2.t001', pg_temp.tid('hmath2', 5, 2), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM2.5.2.t001","topic":2,"level":3,"vars":{"n":{"set":[6,8,10]}},"variants":[{"stems":["$(1 + x)$ কে {n} ঘাতে বিস্তৃত করলে মধ্যপদের সহগ কত?"],"answer":"nCr(n, n/2)","format":"int","positive":true,"distractors":[{"expr":"nCr(n, n/2 - 1)","why":"জোড় n এ মধ্যপদ (n/2 + 1) তম, সহগ ⁿC_{n/2}।"},{"expr":"2^n","why":"এটা সব সহগের যোগফল।"},{"expr":"nCr(n, n/2 + 1)","why":"r = n/2।"}],"solution":["পদ সংখ্যা {=n+1|int} (বিজোড়) → মধ্যপদ {=n/2+1|int} তম।","সহগ = C({n}, {=n/2|int}) = {=nCr(n, n/2)|int}।"]}],"concept":["n জোড় হলে একটি মধ্যপদ, বিজোড় হলে দুটি।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 + x)$ কে 10 ঘাতে বিস্তৃত করলে মধ্যপদের সহগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"252"},{"key":"b","text":"210"},{"key":"c","text":"1024"},{"key":"d","text":"504"}]$j$::jsonb, 'engine:AM2.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 2) and not exists (select 1 from questions x where x.body = $j$$(1 + x)$ কে 10 ঘাতে বিস্তৃত করলে মধ্যপদের সহগ কত?$j$ and x.source_note = 'engine:AM2.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$পদ সংখ্যা 11 (বিজোড়) → মধ্যপদ 6 তম।
সহগ = C(10, 5) = 252।

অন্যগুলো কেন নয়:
- **খ:** জোড় n এ মধ্যপদ (n/2 + 1) তম, সহগ ⁿC_{n/2}।
- **গ:** এটা সব সহগের যোগফল।
- **ঘ:** A common slip value — recheck each step.

> n জোড় হলে একটি মধ্যপদ, বিজোড় হলে দুটি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 + x)$ কে 6 ঘাতে বিস্তৃত করলে মধ্যপদের সহগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"40"},{"key":"b","text":"64"},{"key":"c","text":"15"},{"key":"d","text":"20"}]$j$::jsonb, 'engine:AM2.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 2) and not exists (select 1 from questions x where x.body = $j$$(1 + x)$ কে 6 ঘাতে বিস্তৃত করলে মধ্যপদের সহগ কত?$j$ and x.source_note = 'engine:AM2.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$পদ সংখ্যা 7 (বিজোড়) → মধ্যপদ 4 তম।
সহগ = C(6, 3) = 20।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** এটা সব সহগের যোগফল।
- **গ:** জোড় n এ মধ্যপদ (n/2 + 1) তম, সহগ ⁿC_{n/2}।

> n জোড় হলে একটি মধ্যপদ, বিজোড় হলে দুটি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 + x)$ কে 8 ঘাতে বিস্তৃত করলে মধ্যপদের সহগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"56"},{"key":"b","text":"70"},{"key":"c","text":"140"},{"key":"d","text":"256"}]$j$::jsonb, 'engine:AM2.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 2) and not exists (select 1 from questions x where x.body = $j$$(1 + x)$ কে 8 ঘাতে বিস্তৃত করলে মধ্যপদের সহগ কত?$j$ and x.source_note = 'engine:AM2.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$পদ সংখ্যা 9 (বিজোড়) → মধ্যপদ 5 তম।
সহগ = C(8, 4) = 70।

অন্যগুলো কেন নয়:
- **ক:** জোড় n এ মধ্যপদ (n/2 + 1) তম, সহগ ⁿC_{n/2}।
- **গ:** A common slip value — recheck each step.
- **ঘ:** এটা সব সহগের যোগফল।

> n জোড় হলে একটি মধ্যপদ, বিজোড় হলে দুটি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 + x)$ কে 10 ঘাতে বিস্তৃত করলে মধ্যপদের সহগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1024"},{"key":"b","text":"504"},{"key":"c","text":"210"},{"key":"d","text":"252"}]$j$::jsonb, 'engine:AM2.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 2) and not exists (select 1 from questions x where x.body = $j$$(1 + x)$ কে 10 ঘাতে বিস্তৃত করলে মধ্যপদের সহগ কত?$j$ and x.source_note = 'engine:AM2.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$পদ সংখ্যা 11 (বিজোড়) → মধ্যপদ 6 তম।
সহগ = C(10, 5) = 252।

অন্যগুলো কেন নয়:
- **ক:** এটা সব সহগের যোগফল।
- **খ:** A common slip value — recheck each step.
- **গ:** জোড় n এ মধ্যপদ (n/2 + 1) তম, সহগ ⁿC_{n/2}।

> n জোড় হলে একটি মধ্যপদ, বিজোড় হলে দুটি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 + x)$ কে 6 ঘাতে বিস্তৃত করলে মধ্যপদের সহগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"40"},{"key":"b","text":"15"},{"key":"c","text":"20"},{"key":"d","text":"64"}]$j$::jsonb, 'engine:AM2.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 2) and not exists (select 1 from questions x where x.body = $j$$(1 + x)$ কে 6 ঘাতে বিস্তৃত করলে মধ্যপদের সহগ কত?$j$ and x.source_note = 'engine:AM2.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$পদ সংখ্যা 7 (বিজোড়) → মধ্যপদ 4 তম।
সহগ = C(6, 3) = 20।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** জোড় n এ মধ্যপদ (n/2 + 1) তম, সহগ ⁿC_{n/2}।
- **ঘ:** এটা সব সহগের যোগফল।

> n জোড় হলে একটি মধ্যপদ, বিজোড় হলে দুটি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 + x)$ কে 8 ঘাতে বিস্তৃত করলে মধ্যপদের সহগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"140"},{"key":"b","text":"70"},{"key":"c","text":"256"},{"key":"d","text":"56"}]$j$::jsonb, 'engine:AM2.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 2) and not exists (select 1 from questions x where x.body = $j$$(1 + x)$ কে 8 ঘাতে বিস্তৃত করলে মধ্যপদের সহগ কত?$j$ and x.source_note = 'engine:AM2.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$পদ সংখ্যা 9 (বিজোড়) → মধ্যপদ 5 তম।
সহগ = C(8, 4) = 70।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** এটা সব সহগের যোগফল।
- **ঘ:** জোড় n এ মধ্যপদ (n/2 + 1) তম, সহগ ⁿC_{n/2}।

> n জোড় হলে একটি মধ্যপদ, বিজোড় হলে দুটি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 + x)$ কে 8 ঘাতে বিস্তৃত করলে মধ্যপদের সহগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"256"},{"key":"b","text":"70"},{"key":"c","text":"140"},{"key":"d","text":"56"}]$j$::jsonb, 'engine:AM2.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 2) and not exists (select 1 from questions x where x.body = $j$$(1 + x)$ কে 8 ঘাতে বিস্তৃত করলে মধ্যপদের সহগ কত?$j$ and x.source_note = 'engine:AM2.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$পদ সংখ্যা 9 (বিজোড়) → মধ্যপদ 5 তম।
সহগ = C(8, 4) = 70।

অন্যগুলো কেন নয়:
- **ক:** এটা সব সহগের যোগফল।
- **গ:** A common slip value — recheck each step.
- **ঘ:** জোড় n এ মধ্যপদ (n/2 + 1) তম, সহগ ⁿC_{n/2}।

> n জোড় হলে একটি মধ্যপদ, বিজোড় হলে দুটি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 + x)$ কে 6 ঘাতে বিস্তৃত করলে মধ্যপদের সহগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"15"},{"key":"b","text":"40"},{"key":"c","text":"20"},{"key":"d","text":"64"}]$j$::jsonb, 'engine:AM2.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 2) and not exists (select 1 from questions x where x.body = $j$$(1 + x)$ কে 6 ঘাতে বিস্তৃত করলে মধ্যপদের সহগ কত?$j$ and x.source_note = 'engine:AM2.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$পদ সংখ্যা 7 (বিজোড়) → মধ্যপদ 4 তম।
সহগ = C(6, 3) = 20।

অন্যগুলো কেন নয়:
- **ক:** জোড় n এ মধ্যপদ (n/2 + 1) তম, সহগ ⁿC_{n/2}।
- **খ:** A common slip value — recheck each step.
- **ঘ:** এটা সব সহগের যোগফল।

> n জোড় হলে একটি মধ্যপদ, বিজোড় হলে দুটি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 + x)$ কে 6 ঘাতে বিস্তৃত করলে মধ্যপদের সহগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"20"},{"key":"b","text":"15"},{"key":"c","text":"40"},{"key":"d","text":"64"}]$j$::jsonb, 'engine:AM2.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 2) and not exists (select 1 from questions x where x.body = $j$$(1 + x)$ কে 6 ঘাতে বিস্তৃত করলে মধ্যপদের সহগ কত?$j$ and x.source_note = 'engine:AM2.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$পদ সংখ্যা 7 (বিজোড়) → মধ্যপদ 4 তম।
সহগ = C(6, 3) = 20।

অন্যগুলো কেন নয়:
- **খ:** জোড় n এ মধ্যপদ (n/2 + 1) তম, সহগ ⁿC_{n/2}।
- **গ:** A common slip value — recheck each step.
- **ঘ:** এটা সব সহগের যোগফল।

> n জোড় হলে একটি মধ্যপদ, বিজোড় হলে দুটি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 + x)$ কে 10 ঘাতে বিস্তৃত করলে মধ্যপদের সহগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1024"},{"key":"b","text":"210"},{"key":"c","text":"252"},{"key":"d","text":"504"}]$j$::jsonb, 'engine:AM2.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 2) and not exists (select 1 from questions x where x.body = $j$$(1 + x)$ কে 10 ঘাতে বিস্তৃত করলে মধ্যপদের সহগ কত?$j$ and x.source_note = 'engine:AM2.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$পদ সংখ্যা 11 (বিজোড়) → মধ্যপদ 6 তম।
সহগ = C(10, 5) = 252।

অন্যগুলো কেন নয়:
- **ক:** এটা সব সহগের যোগফল।
- **খ:** জোড় n এ মধ্যপদ (n/2 + 1) তম, সহগ ⁿC_{n/2}।
- **ঘ:** A common slip value — recheck each step.

> n জোড় হলে একটি মধ্যপদ, বিজোড় হলে দুটি।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM2.5.4.t001', pg_temp.tid('hmath2', 5, 4), 'template', 4, 'admission', 'bn', $j${"kind":"template","id":"AM2.5.4.t001","topic":4,"level":4,"vars":{"k":{"set":[2,3,4]}},"variants":[{"stems":["$(1 - x)^{-{k}}$ এর বিস্তৃতিতে x² এর সহগ কত? (|x| < 1)"],"answer":"k*(k + 1)/2","format":"int","positive":true,"distractors":[{"expr":"k*(k - 1)/2","why":"ঋণাত্মক ঘাতে (−k)(−k − 1)/2!।"},{"expr":"-k*(k + 1)/2","why":"(−x)² ধনাত্মক।"},{"expr":"k*k","why":"সাধারণ সূত্রে n(n − 1)/2!।"}],"solution":["(1 − x)^(−n) = 1 + nx + n(n + 1)x²/2! + …, n = {k}।","x² এর সহগ = {k}·{=k+1|int}/2 = {=k*(k + 1)/2|int}।"]}],"concept":["ঋণাত্মক বা ভগ্নাংশ ঘাতে বিস্তৃতি অসীম ধারা।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 - x)^{-4}$ এর বিস্তৃতিতে x² এর সহগ কত? (|x| < 1)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"6"},{"key":"b","text":"16"},{"key":"c","text":"20"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:AM2.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 4) and not exists (select 1 from questions x where x.body = $j$$(1 - x)^{-4}$ এর বিস্তৃতিতে x² এর সহগ কত? (|x| < 1)$j$ and x.source_note = 'engine:AM2.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$(1 − x)^(−n) = 1 + nx + n(n + 1)x²/2! + …, n = 4।
x² এর সহগ = 4·5/2 = 10।

অন্যগুলো কেন নয়:
- **ক:** ঋণাত্মক ঘাতে (−k)(−k − 1)/2!।
- **খ:** সাধারণ সূত্রে n(n − 1)/2!।
- **গ:** A common slip value — recheck each step.

> ঋণাত্মক বা ভগ্নাংশ ঘাতে বিস্তৃতি অসীম ধারা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 - x)^{-2}$ এর বিস্তৃতিতে x² এর সহগ কত? (|x| < 1)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"1"},{"key":"b","text":"3"},{"key":"c","text":"4"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:AM2.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 4) and not exists (select 1 from questions x where x.body = $j$$(1 - x)^{-2}$ এর বিস্তৃতিতে x² এর সহগ কত? (|x| < 1)$j$ and x.source_note = 'engine:AM2.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$(1 − x)^(−n) = 1 + nx + n(n + 1)x²/2! + …, n = 2।
x² এর সহগ = 2·3/2 = 3।

অন্যগুলো কেন নয়:
- **ক:** ঋণাত্মক ঘাতে (−k)(−k − 1)/2!।
- **গ:** সাধারণ সূত্রে n(n − 1)/2!।
- **ঘ:** A common slip value — recheck each step.

> ঋণাত্মক বা ভগ্নাংশ ঘাতে বিস্তৃতি অসীম ধারা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 - x)^{-4}$ এর বিস্তৃতিতে x² এর সহগ কত? (|x| < 1)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"6"},{"key":"b","text":"10"},{"key":"c","text":"16"},{"key":"d","text":"20"}]$j$::jsonb, 'engine:AM2.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 4) and not exists (select 1 from questions x where x.body = $j$$(1 - x)^{-4}$ এর বিস্তৃতিতে x² এর সহগ কত? (|x| < 1)$j$ and x.source_note = 'engine:AM2.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$(1 − x)^(−n) = 1 + nx + n(n + 1)x²/2! + …, n = 4।
x² এর সহগ = 4·5/2 = 10।

অন্যগুলো কেন নয়:
- **ক:** ঋণাত্মক ঘাতে (−k)(−k − 1)/2!।
- **গ:** সাধারণ সূত্রে n(n − 1)/2!।
- **ঘ:** A common slip value — recheck each step.

> ঋণাত্মক বা ভগ্নাংশ ঘাতে বিস্তৃতি অসীম ধারা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 - x)^{-4}$ এর বিস্তৃতিতে x² এর সহগ কত? (|x| < 1)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"10"},{"key":"b","text":"20"},{"key":"c","text":"16"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:AM2.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 4) and not exists (select 1 from questions x where x.body = $j$$(1 - x)^{-4}$ এর বিস্তৃতিতে x² এর সহগ কত? (|x| < 1)$j$ and x.source_note = 'engine:AM2.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$(1 − x)^(−n) = 1 + nx + n(n + 1)x²/2! + …, n = 4।
x² এর সহগ = 4·5/2 = 10।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** সাধারণ সূত্রে n(n − 1)/2!।
- **ঘ:** ঋণাত্মক ঘাতে (−k)(−k − 1)/2!।

> ঋণাত্মক বা ভগ্নাংশ ঘাতে বিস্তৃতি অসীম ধারা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 - x)^{-3}$ এর বিস্তৃতিতে x² এর সহগ কত? (|x| < 1)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"3"},{"key":"b","text":"6"},{"key":"c","text":"12"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:AM2.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 4) and not exists (select 1 from questions x where x.body = $j$$(1 - x)^{-3}$ এর বিস্তৃতিতে x² এর সহগ কত? (|x| < 1)$j$ and x.source_note = 'engine:AM2.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$(1 − x)^(−n) = 1 + nx + n(n + 1)x²/2! + …, n = 3।
x² এর সহগ = 3·4/2 = 6।

অন্যগুলো কেন নয়:
- **ক:** ঋণাত্মক ঘাতে (−k)(−k − 1)/2!।
- **গ:** A common slip value — recheck each step.
- **ঘ:** সাধারণ সূত্রে n(n − 1)/2!।

> ঋণাত্মক বা ভগ্নাংশ ঘাতে বিস্তৃতি অসীম ধারা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 - x)^{-3}$ এর বিস্তৃতিতে x² এর সহগ কত? (|x| < 1)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"6"},{"key":"b","text":"9"},{"key":"c","text":"12"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:AM2.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 4) and not exists (select 1 from questions x where x.body = $j$$(1 - x)^{-3}$ এর বিস্তৃতিতে x² এর সহগ কত? (|x| < 1)$j$ and x.source_note = 'engine:AM2.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$(1 − x)^(−n) = 1 + nx + n(n + 1)x²/2! + …, n = 3।
x² এর সহগ = 3·4/2 = 6।

অন্যগুলো কেন নয়:
- **খ:** সাধারণ সূত্রে n(n − 1)/2!।
- **গ:** A common slip value — recheck each step.
- **ঘ:** ঋণাত্মক ঘাতে (−k)(−k − 1)/2!।

> ঋণাত্মক বা ভগ্নাংশ ঘাতে বিস্তৃতি অসীম ধারা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 - x)^{-2}$ এর বিস্তৃতিতে x² এর সহগ কত? (|x| < 1)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"4"},{"key":"b","text":"6"},{"key":"c","text":"3"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:AM2.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 4) and not exists (select 1 from questions x where x.body = $j$$(1 - x)^{-2}$ এর বিস্তৃতিতে x² এর সহগ কত? (|x| < 1)$j$ and x.source_note = 'engine:AM2.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$(1 − x)^(−n) = 1 + nx + n(n + 1)x²/2! + …, n = 2।
x² এর সহগ = 2·3/2 = 3।

অন্যগুলো কেন নয়:
- **ক:** সাধারণ সূত্রে n(n − 1)/2!।
- **খ:** A common slip value — recheck each step.
- **ঘ:** ঋণাত্মক ঘাতে (−k)(−k − 1)/2!।

> ঋণাত্মক বা ভগ্নাংশ ঘাতে বিস্তৃতি অসীম ধারা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 - x)^{-2}$ এর বিস্তৃতিতে x² এর সহগ কত? (|x| < 1)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"6"},{"key":"b","text":"4"},{"key":"c","text":"1"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:AM2.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 4) and not exists (select 1 from questions x where x.body = $j$$(1 - x)^{-2}$ এর বিস্তৃতিতে x² এর সহগ কত? (|x| < 1)$j$ and x.source_note = 'engine:AM2.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$(1 − x)^(−n) = 1 + nx + n(n + 1)x²/2! + …, n = 2।
x² এর সহগ = 2·3/2 = 3।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** সাধারণ সূত্রে n(n − 1)/2!।
- **গ:** ঋণাত্মক ঘাতে (−k)(−k − 1)/2!।

> ঋণাত্মক বা ভগ্নাংশ ঘাতে বিস্তৃতি অসীম ধারা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 - x)^{-4}$ এর বিস্তৃতিতে x² এর সহগ কত? (|x| < 1)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"20"},{"key":"b","text":"10"},{"key":"c","text":"6"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:AM2.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 4) and not exists (select 1 from questions x where x.body = $j$$(1 - x)^{-4}$ এর বিস্তৃতিতে x² এর সহগ কত? (|x| < 1)$j$ and x.source_note = 'engine:AM2.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$(1 − x)^(−n) = 1 + nx + n(n + 1)x²/2! + …, n = 4।
x² এর সহগ = 4·5/2 = 10।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** ঋণাত্মক ঘাতে (−k)(−k − 1)/2!।
- **ঘ:** সাধারণ সূত্রে n(n − 1)/2!।

> ঋণাত্মক বা ভগ্নাংশ ঘাতে বিস্তৃতি অসীম ধারা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 - x)^{-4}$ এর বিস্তৃতিতে x² এর সহগ কত? (|x| < 1)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"6"},{"key":"b","text":"20"},{"key":"c","text":"16"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:AM2.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 4) and not exists (select 1 from questions x where x.body = $j$$(1 - x)^{-4}$ এর বিস্তৃতিতে x² এর সহগ কত? (|x| < 1)$j$ and x.source_note = 'engine:AM2.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$(1 − x)^(−n) = 1 + nx + n(n + 1)x²/2! + …, n = 4।
x² এর সহগ = 4·5/2 = 10।

অন্যগুলো কেন নয়:
- **ক:** ঋণাত্মক ঘাতে (−k)(−k − 1)/2!।
- **খ:** A common slip value — recheck each step.
- **গ:** সাধারণ সূত্রে n(n − 1)/2!।

> ঋণাত্মক বা ভগ্নাংশ ঘাতে বিস্তৃতি অসীম ধারা।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM2.6.2.t001', pg_temp.tid('hmath2', 6, 2), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM2.6.2.t001","topic":2,"level":3,"vars":{"a":{"set":[5,10,13]},"b":{"set":[3,4,6,12]}},"variants":[{"stems":["$\\dfrac{x^2}{a^2} + \\dfrac{y^2}{b^2} = 1$ উপবৃত্তে a = {a}, b = {b}। উৎকেন্দ্রিকতা কত?"],"answer":"sqrt(1 - b*b/(a*a))","format":"r2","positive":true,"distractors":[{"expr":"sqrt(1 + b*b/(a*a))","why":"এটা অধিবৃত্তের সূত্র।"},{"expr":"b/a","why":"e = √(1 − b²/a²)।"},{"expr":"1 - b*b/(a*a)","why":"বর্গমূল নাও।"}],"solution":["e² = 1 − b²/a² = 1 − {=b*b|int}/{=a*a|int}।","e ≈ {=sqrt(1 - b*b/(a*a))|r2}।"]}],"concept":["উপবৃত্তে 0 < e < 1।"],"constraints":["a > b"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1$ উপবৃত্তে a = 13, b = 12। উৎকেন্দ্রিকতা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.38"},{"key":"b","text":"0.92"},{"key":"c","text":"0.15"},{"key":"d","text":"1.36"}]$j$::jsonb, 'engine:AM2.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1$ উপবৃত্তে a = 13, b = 12। উৎকেন্দ্রিকতা কত?$j$ and x.source_note = 'engine:AM2.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$e² = 1 − b²/a² = 1 − 144/169।
e ≈ 0.38।

অন্যগুলো কেন নয়:
- **খ:** e = √(1 − b²/a²)।
- **গ:** বর্গমূল নাও।
- **ঘ:** এটা অধিবৃত্তের সূত্র।

> উপবৃত্তে 0 < e < 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1$ উপবৃত্তে a = 5, b = 4। উৎকেন্দ্রিকতা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.28"},{"key":"b","text":"0.6"},{"key":"c","text":"0.8"},{"key":"d","text":"0.36"}]$j$::jsonb, 'engine:AM2.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1$ উপবৃত্তে a = 5, b = 4। উৎকেন্দ্রিকতা কত?$j$ and x.source_note = 'engine:AM2.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$e² = 1 − b²/a² = 1 − 16/25।
e ≈ 0.6।

অন্যগুলো কেন নয়:
- **ক:** এটা অধিবৃত্তের সূত্র।
- **গ:** e = √(1 − b²/a²)।
- **ঘ:** বর্গমূল নাও।

> উপবৃত্তে 0 < e < 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1$ উপবৃত্তে a = 10, b = 6। উৎকেন্দ্রিকতা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.8"},{"key":"b","text":"0.6"},{"key":"c","text":"0.64"},{"key":"d","text":"1.17"}]$j$::jsonb, 'engine:AM2.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1$ উপবৃত্তে a = 10, b = 6। উৎকেন্দ্রিকতা কত?$j$ and x.source_note = 'engine:AM2.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$e² = 1 − b²/a² = 1 − 36/100।
e ≈ 0.8।

অন্যগুলো কেন নয়:
- **খ:** e = √(1 − b²/a²)।
- **গ:** বর্গমূল নাও।
- **ঘ:** এটা অধিবৃত্তের সূত্র।

> উপবৃত্তে 0 < e < 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1$ উপবৃত্তে a = 5, b = 4। উৎকেন্দ্রিকতা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.6"},{"key":"b","text":"0.8"},{"key":"c","text":"0.36"},{"key":"d","text":"1.28"}]$j$::jsonb, 'engine:AM2.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1$ উপবৃত্তে a = 5, b = 4। উৎকেন্দ্রিকতা কত?$j$ and x.source_note = 'engine:AM2.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$e² = 1 − b²/a² = 1 − 16/25।
e ≈ 0.6।

অন্যগুলো কেন নয়:
- **খ:** e = √(1 − b²/a²)।
- **গ:** বর্গমূল নাও।
- **ঘ:** এটা অধিবৃত্তের সূত্র।

> উপবৃত্তে 0 < e < 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1$ উপবৃত্তে a = 10, b = 3। উৎকেন্দ্রিকতা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.04"},{"key":"b","text":"0.95"},{"key":"c","text":"0.91"},{"key":"d","text":"0.3"}]$j$::jsonb, 'engine:AM2.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1$ উপবৃত্তে a = 10, b = 3। উৎকেন্দ্রিকতা কত?$j$ and x.source_note = 'engine:AM2.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$e² = 1 − b²/a² = 1 − 9/100।
e ≈ 0.95।

অন্যগুলো কেন নয়:
- **ক:** এটা অধিবৃত্তের সূত্র।
- **গ:** বর্গমূল নাও।
- **ঘ:** e = √(1 − b²/a²)।

> উপবৃত্তে 0 < e < 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1$ উপবৃত্তে a = 13, b = 3। উৎকেন্দ্রিকতা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.23"},{"key":"b","text":"0.97"},{"key":"c","text":"1.03"},{"key":"d","text":"0.95"}]$j$::jsonb, 'engine:AM2.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1$ উপবৃত্তে a = 13, b = 3। উৎকেন্দ্রিকতা কত?$j$ and x.source_note = 'engine:AM2.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$e² = 1 − b²/a² = 1 − 9/169।
e ≈ 0.97।

অন্যগুলো কেন নয়:
- **ক:** e = √(1 − b²/a²)।
- **গ:** এটা অধিবৃত্তের সূত্র।
- **ঘ:** বর্গমূল নাও।

> উপবৃত্তে 0 < e < 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1$ উপবৃত্তে a = 5, b = 3। উৎকেন্দ্রিকতা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.8"},{"key":"b","text":"0.64"},{"key":"c","text":"1.17"},{"key":"d","text":"0.6"}]$j$::jsonb, 'engine:AM2.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1$ উপবৃত্তে a = 5, b = 3। উৎকেন্দ্রিকতা কত?$j$ and x.source_note = 'engine:AM2.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$e² = 1 − b²/a² = 1 − 9/25।
e ≈ 0.8।

অন্যগুলো কেন নয়:
- **খ:** বর্গমূল নাও।
- **গ:** এটা অধিবৃত্তের সূত্র।
- **ঘ:** e = √(1 − b²/a²)।

> উপবৃত্তে 0 < e < 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1$ উপবৃত্তে a = 13, b = 6। উৎকেন্দ্রিকতা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.89"},{"key":"b","text":"1.1"},{"key":"c","text":"0.79"},{"key":"d","text":"0.46"}]$j$::jsonb, 'engine:AM2.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1$ উপবৃত্তে a = 13, b = 6। উৎকেন্দ্রিকতা কত?$j$ and x.source_note = 'engine:AM2.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$e² = 1 − b²/a² = 1 − 36/169।
e ≈ 0.89।

অন্যগুলো কেন নয়:
- **খ:** এটা অধিবৃত্তের সূত্র।
- **গ:** বর্গমূল নাও।
- **ঘ:** e = √(1 − b²/a²)।

> উপবৃত্তে 0 < e < 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1$ উপবৃত্তে a = 13, b = 3। উৎকেন্দ্রিকতা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.97"},{"key":"b","text":"0.23"},{"key":"c","text":"0.95"},{"key":"d","text":"1.03"}]$j$::jsonb, 'engine:AM2.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1$ উপবৃত্তে a = 13, b = 3। উৎকেন্দ্রিকতা কত?$j$ and x.source_note = 'engine:AM2.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$e² = 1 − b²/a² = 1 − 9/169।
e ≈ 0.97।

অন্যগুলো কেন নয়:
- **খ:** e = √(1 − b²/a²)।
- **গ:** বর্গমূল নাও।
- **ঘ:** এটা অধিবৃত্তের সূত্র।

> উপবৃত্তে 0 < e < 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1$ উপবৃত্তে a = 13, b = 12। উৎকেন্দ্রিকতা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.15"},{"key":"b","text":"0.38"},{"key":"c","text":"0.92"},{"key":"d","text":"1.36"}]$j$::jsonb, 'engine:AM2.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1$ উপবৃত্তে a = 13, b = 12। উৎকেন্দ্রিকতা কত?$j$ and x.source_note = 'engine:AM2.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$e² = 1 − b²/a² = 1 − 144/169।
e ≈ 0.38।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নাও।
- **গ:** e = √(1 − b²/a²)।
- **ঘ:** এটা অধিবৃত্তের সূত্র।

> উপবৃত্তে 0 < e < 1।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM2.6.3.t001', pg_temp.tid('hmath2', 6, 3), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM2.6.3.t001","topic":3,"level":3,"vars":{"a":{"set":[3,4,5]},"b":{"set":[4,3,12]}},"variants":[{"stems":["$\\dfrac{x^2}{a^2} - \\dfrac{y^2}{b^2} = 1$ অধিবৃত্তে a = {a}, b = {b}। উৎকেন্দ্রিকতা কত?"],"answer":"sqrt(1 + b*b/(a*a))","format":"r2","positive":true,"distractors":[{"expr":"sqrt(1 - b*b/(a*a) + 1)","why":"e² = 1 + b²/a²।"},{"expr":"b/a","why":"e = √(1 + b²/a²)।"},{"expr":"1 + b*b/(a*a)","why":"বর্গমূল নাও।"}],"solution":["e² = 1 + b²/a² = 1 + {=b*b|int}/{=a*a|int}।","e ≈ {=sqrt(1 + b*b/(a*a))|r2}।"]}],"concept":["অধিবৃত্তে e > 1; আয়ত অধিবৃত্তে e = √2।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\dfrac{x^2}{a^2} - \dfrac{y^2}{b^2} = 1$ অধিবৃত্তে a = 5, b = 3। উৎকেন্দ্রিকতা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.36"},{"key":"b","text":"1.17"},{"key":"c","text":"1.28"},{"key":"d","text":"0.6"}]$j$::jsonb, 'engine:AM2.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 3) and not exists (select 1 from questions x where x.body = $j$$\dfrac{x^2}{a^2} - \dfrac{y^2}{b^2} = 1$ অধিবৃত্তে a = 5, b = 3। উৎকেন্দ্রিকতা কত?$j$ and x.source_note = 'engine:AM2.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$e² = 1 + b²/a² = 1 + 9/25।
e ≈ 1.17।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নাও।
- **গ:** e² = 1 + b²/a²।
- **ঘ:** e = √(1 + b²/a²)।

> অধিবৃত্তে e > 1; আয়ত অধিবৃত্তে e = √2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\dfrac{x^2}{a^2} - \dfrac{y^2}{b^2} = 1$ অধিবৃত্তে a = 5, b = 3। উৎকেন্দ্রিকতা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.17"},{"key":"b","text":"0.6"},{"key":"c","text":"1.36"},{"key":"d","text":"1.28"}]$j$::jsonb, 'engine:AM2.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 3) and not exists (select 1 from questions x where x.body = $j$$\dfrac{x^2}{a^2} - \dfrac{y^2}{b^2} = 1$ অধিবৃত্তে a = 5, b = 3। উৎকেন্দ্রিকতা কত?$j$ and x.source_note = 'engine:AM2.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$e² = 1 + b²/a² = 1 + 9/25।
e ≈ 1.17।

অন্যগুলো কেন নয়:
- **খ:** e = √(1 + b²/a²)।
- **গ:** বর্গমূল নাও।
- **ঘ:** e² = 1 + b²/a²।

> অধিবৃত্তে e > 1; আয়ত অধিবৃত্তে e = √2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\dfrac{x^2}{a^2} - \dfrac{y^2}{b^2} = 1$ অধিবৃত্তে a = 4, b = 3। উৎকেন্দ্রিকতা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.56"},{"key":"b","text":"1.25"},{"key":"c","text":"0.75"},{"key":"d","text":"1.2"}]$j$::jsonb, 'engine:AM2.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 3) and not exists (select 1 from questions x where x.body = $j$$\dfrac{x^2}{a^2} - \dfrac{y^2}{b^2} = 1$ অধিবৃত্তে a = 4, b = 3। উৎকেন্দ্রিকতা কত?$j$ and x.source_note = 'engine:AM2.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$e² = 1 + b²/a² = 1 + 9/16।
e ≈ 1.25।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নাও।
- **গ:** e = √(1 + b²/a²)।
- **ঘ:** e² = 1 + b²/a²।

> অধিবৃত্তে e > 1; আয়ত অধিবৃত্তে e = √2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\dfrac{x^2}{a^2} - \dfrac{y^2}{b^2} = 1$ অধিবৃত্তে a = 5, b = 4। উৎকেন্দ্রিকতা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.17"},{"key":"b","text":"0.8"},{"key":"c","text":"1.64"},{"key":"d","text":"1.28"}]$j$::jsonb, 'engine:AM2.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 3) and not exists (select 1 from questions x where x.body = $j$$\dfrac{x^2}{a^2} - \dfrac{y^2}{b^2} = 1$ অধিবৃত্তে a = 5, b = 4। উৎকেন্দ্রিকতা কত?$j$ and x.source_note = 'engine:AM2.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$e² = 1 + b²/a² = 1 + 16/25।
e ≈ 1.28।

অন্যগুলো কেন নয়:
- **ক:** e² = 1 + b²/a²।
- **খ:** e = √(1 + b²/a²)।
- **গ:** বর্গমূল নাও।

> অধিবৃত্তে e > 1; আয়ত অধিবৃত্তে e = √2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\dfrac{x^2}{a^2} - \dfrac{y^2}{b^2} = 1$ অধিবৃত্তে a = 4, b = 3। উৎকেন্দ্রিকতা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.75"},{"key":"b","text":"1.25"},{"key":"c","text":"1.2"},{"key":"d","text":"1.56"}]$j$::jsonb, 'engine:AM2.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 3) and not exists (select 1 from questions x where x.body = $j$$\dfrac{x^2}{a^2} - \dfrac{y^2}{b^2} = 1$ অধিবৃত্তে a = 4, b = 3। উৎকেন্দ্রিকতা কত?$j$ and x.source_note = 'engine:AM2.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$e² = 1 + b²/a² = 1 + 9/16।
e ≈ 1.25।

অন্যগুলো কেন নয়:
- **ক:** e = √(1 + b²/a²)।
- **গ:** e² = 1 + b²/a²।
- **ঘ:** বর্গমূল নাও।

> অধিবৃত্তে e > 1; আয়ত অধিবৃত্তে e = √2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\dfrac{x^2}{a^2} - \dfrac{y^2}{b^2} = 1$ অধিবৃত্তে a = 4, b = 4। উৎকেন্দ্রিকতা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.83"},{"key":"b","text":"2"},{"key":"c","text":"1.41"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:AM2.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 3) and not exists (select 1 from questions x where x.body = $j$$\dfrac{x^2}{a^2} - \dfrac{y^2}{b^2} = 1$ অধিবৃত্তে a = 4, b = 4। উৎকেন্দ্রিকতা কত?$j$ and x.source_note = 'engine:AM2.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$e² = 1 + b²/a² = 1 + 16/16।
e ≈ 1.41।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** বর্গমূল নাও।
- **ঘ:** e² = 1 + b²/a²।

> অধিবৃত্তে e > 1; আয়ত অধিবৃত্তে e = √2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\dfrac{x^2}{a^2} - \dfrac{y^2}{b^2} = 1$ অধিবৃত্তে a = 5, b = 4। উৎকেন্দ্রিকতা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.17"},{"key":"b","text":"1.64"},{"key":"c","text":"1.28"},{"key":"d","text":"0.8"}]$j$::jsonb, 'engine:AM2.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 3) and not exists (select 1 from questions x where x.body = $j$$\dfrac{x^2}{a^2} - \dfrac{y^2}{b^2} = 1$ অধিবৃত্তে a = 5, b = 4। উৎকেন্দ্রিকতা কত?$j$ and x.source_note = 'engine:AM2.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$e² = 1 + b²/a² = 1 + 16/25।
e ≈ 1.28।

অন্যগুলো কেন নয়:
- **ক:** e² = 1 + b²/a²।
- **খ:** বর্গমূল নাও।
- **ঘ:** e = √(1 + b²/a²)।

> অধিবৃত্তে e > 1; আয়ত অধিবৃত্তে e = √2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\dfrac{x^2}{a^2} - \dfrac{y^2}{b^2} = 1$ অধিবৃত্তে a = 4, b = 3। উৎকেন্দ্রিকতা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.75"},{"key":"b","text":"1.56"},{"key":"c","text":"1.2"},{"key":"d","text":"1.25"}]$j$::jsonb, 'engine:AM2.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 3) and not exists (select 1 from questions x where x.body = $j$$\dfrac{x^2}{a^2} - \dfrac{y^2}{b^2} = 1$ অধিবৃত্তে a = 4, b = 3। উৎকেন্দ্রিকতা কত?$j$ and x.source_note = 'engine:AM2.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$e² = 1 + b²/a² = 1 + 9/16।
e ≈ 1.25।

অন্যগুলো কেন নয়:
- **ক:** e = √(1 + b²/a²)।
- **খ:** বর্গমূল নাও।
- **গ:** e² = 1 + b²/a²।

> অধিবৃত্তে e > 1; আয়ত অধিবৃত্তে e = √2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\dfrac{x^2}{a^2} - \dfrac{y^2}{b^2} = 1$ অধিবৃত্তে a = 3, b = 3। উৎকেন্দ্রিকতা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.41"},{"key":"b","text":"2.83"},{"key":"c","text":"1"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:AM2.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 3) and not exists (select 1 from questions x where x.body = $j$$\dfrac{x^2}{a^2} - \dfrac{y^2}{b^2} = 1$ অধিবৃত্তে a = 3, b = 3। উৎকেন্দ্রিকতা কত?$j$ and x.source_note = 'engine:AM2.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$e² = 1 + b²/a² = 1 + 9/9।
e ≈ 1.41।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** e² = 1 + b²/a²।
- **ঘ:** বর্গমূল নাও।

> অধিবৃত্তে e > 1; আয়ত অধিবৃত্তে e = √2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\dfrac{x^2}{a^2} - \dfrac{y^2}{b^2} = 1$ অধিবৃত্তে a = 4, b = 12। উৎকেন্দ্রিকতা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.16"},{"key":"b","text":"6.32"},{"key":"c","text":"10"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:AM2.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 3) and not exists (select 1 from questions x where x.body = $j$$\dfrac{x^2}{a^2} - \dfrac{y^2}{b^2} = 1$ অধিবৃত্তে a = 4, b = 12। উৎকেন্দ্রিকতা কত?$j$ and x.source_note = 'engine:AM2.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$e² = 1 + b²/a² = 1 + 144/16।
e ≈ 3.16।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** বর্গমূল নাও।
- **ঘ:** e = √(1 + b²/a²)।

> অধিবৃত্তে e > 1; আয়ত অধিবৃত্তে e = √2।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM2.6.4.t001', pg_temp.tid('hmath2', 6, 4), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM2.6.4.t001","topic":4,"level":3,"vars":{"a":{"set":[5,10,13]},"b":{"set":[3,4,12]}},"variants":[{"stems":["$\\dfrac{x^2}{a^2} + \\dfrac{y^2}{b^2} = 1$ উপবৃত্তে a = {a}, b = {b}। উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?"],"answer":"2*b*b/a","format":"r2","positive":true,"distractors":[{"expr":"2*a*a/b","why":"উপবৃত্তে 2b²/a।"},{"expr":"b*b/a","why":"সূত্রে 2।"},{"expr":"4*a","why":"এটা পরাবৃত্তের।"}],"solution":["উপকেন্দ্রিক লম্ব = 2b²/a = 2×{=b*b|int}/{a}।","≈ {=2*b*b/a|r2}।"]}],"concept":["পরাবৃত্ত y² = 4ax এ উপকেন্দ্রিক লম্ব 4a।"],"constraints":["a > b"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1$ উপবৃত্তে a = 10, b = 3। উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"66.67"},{"key":"b","text":"1.8"},{"key":"c","text":"40"},{"key":"d","text":"0.9"}]$j$::jsonb, 'engine:AM2.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 4) and not exists (select 1 from questions x where x.body = $j$$\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1$ উপবৃত্তে a = 10, b = 3। উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:AM2.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$উপকেন্দ্রিক লম্ব = 2b²/a = 2×9/10।
≈ 1.8।

অন্যগুলো কেন নয়:
- **ক:** উপবৃত্তে 2b²/a।
- **গ:** এটা পরাবৃত্তের।
- **ঘ:** সূত্রে 2।

> পরাবৃত্ত y² = 4ax এ উপকেন্দ্রিক লম্ব 4a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1$ উপবৃত্তে a = 10, b = 4। উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.6"},{"key":"b","text":"50"},{"key":"c","text":"40"},{"key":"d","text":"3.2"}]$j$::jsonb, 'engine:AM2.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 4) and not exists (select 1 from questions x where x.body = $j$$\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1$ উপবৃত্তে a = 10, b = 4। উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:AM2.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$উপকেন্দ্রিক লম্ব = 2b²/a = 2×16/10।
≈ 3.2।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে 2।
- **খ:** উপবৃত্তে 2b²/a।
- **গ:** এটা পরাবৃত্তের।

> পরাবৃত্ত y² = 4ax এ উপকেন্দ্রিক লম্ব 4a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1$ উপবৃত্তে a = 13, b = 12। উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"28.17"},{"key":"b","text":"11.08"},{"key":"c","text":"52"},{"key":"d","text":"22.15"}]$j$::jsonb, 'engine:AM2.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 4) and not exists (select 1 from questions x where x.body = $j$$\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1$ উপবৃত্তে a = 13, b = 12। উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:AM2.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$উপকেন্দ্রিক লম্ব = 2b²/a = 2×144/13।
≈ 22.15।

অন্যগুলো কেন নয়:
- **ক:** উপবৃত্তে 2b²/a।
- **খ:** সূত্রে 2।
- **গ:** এটা পরাবৃত্তের।

> পরাবৃত্ত y² = 4ax এ উপকেন্দ্রিক লম্ব 4a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1$ উপবৃত্তে a = 10, b = 4। উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"40"},{"key":"b","text":"3.2"},{"key":"c","text":"1.6"},{"key":"d","text":"50"}]$j$::jsonb, 'engine:AM2.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 4) and not exists (select 1 from questions x where x.body = $j$$\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1$ উপবৃত্তে a = 10, b = 4। উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:AM2.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$উপকেন্দ্রিক লম্ব = 2b²/a = 2×16/10।
≈ 3.2।

অন্যগুলো কেন নয়:
- **ক:** এটা পরাবৃত্তের।
- **গ:** সূত্রে 2।
- **ঘ:** উপবৃত্তে 2b²/a।

> পরাবৃত্ত y² = 4ax এ উপকেন্দ্রিক লম্ব 4a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1$ উপবৃত্তে a = 5, b = 4। উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.2"},{"key":"b","text":"12.5"},{"key":"c","text":"20"},{"key":"d","text":"6.4"}]$j$::jsonb, 'engine:AM2.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 4) and not exists (select 1 from questions x where x.body = $j$$\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1$ উপবৃত্তে a = 5, b = 4। উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:AM2.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$উপকেন্দ্রিক লম্ব = 2b²/a = 2×16/5।
≈ 6.4।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে 2।
- **খ:** উপবৃত্তে 2b²/a।
- **গ:** এটা পরাবৃত্তের।

> পরাবৃত্ত y² = 4ax এ উপকেন্দ্রিক লম্ব 4a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1$ উপবৃত্তে a = 5, b = 4। উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6.4"},{"key":"b","text":"3.2"},{"key":"c","text":"20"},{"key":"d","text":"12.5"}]$j$::jsonb, 'engine:AM2.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 4) and not exists (select 1 from questions x where x.body = $j$$\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1$ উপবৃত্তে a = 5, b = 4। উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:AM2.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$উপকেন্দ্রিক লম্ব = 2b²/a = 2×16/5।
≈ 6.4।

অন্যগুলো কেন নয়:
- **খ:** সূত্রে 2।
- **গ:** এটা পরাবৃত্তের।
- **ঘ:** উপবৃত্তে 2b²/a।

> পরাবৃত্ত y² = 4ax এ উপকেন্দ্রিক লম্ব 4a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1$ উপবৃত্তে a = 13, b = 12। উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"11.08"},{"key":"b","text":"22.15"},{"key":"c","text":"52"},{"key":"d","text":"28.17"}]$j$::jsonb, 'engine:AM2.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 4) and not exists (select 1 from questions x where x.body = $j$$\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1$ উপবৃত্তে a = 13, b = 12। উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:AM2.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$উপকেন্দ্রিক লম্ব = 2b²/a = 2×144/13।
≈ 22.15।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে 2।
- **গ:** এটা পরাবৃত্তের।
- **ঘ:** উপবৃত্তে 2b²/a।

> পরাবৃত্ত y² = 4ax এ উপকেন্দ্রিক লম্ব 4a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1$ উপবৃত্তে a = 13, b = 3। উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.69"},{"key":"b","text":"52"},{"key":"c","text":"1.38"},{"key":"d","text":"112.67"}]$j$::jsonb, 'engine:AM2.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 4) and not exists (select 1 from questions x where x.body = $j$$\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1$ উপবৃত্তে a = 13, b = 3। উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:AM2.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$উপকেন্দ্রিক লম্ব = 2b²/a = 2×9/13।
≈ 1.38।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে 2।
- **খ:** এটা পরাবৃত্তের।
- **ঘ:** উপবৃত্তে 2b²/a।

> পরাবৃত্ত y² = 4ax এ উপকেন্দ্রিক লম্ব 4a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1$ উপবৃত্তে a = 13, b = 12। উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"52"},{"key":"b","text":"22.15"},{"key":"c","text":"28.17"},{"key":"d","text":"11.08"}]$j$::jsonb, 'engine:AM2.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 4) and not exists (select 1 from questions x where x.body = $j$$\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1$ উপবৃত্তে a = 13, b = 12। উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:AM2.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$উপকেন্দ্রিক লম্ব = 2b²/a = 2×144/13।
≈ 22.15।

অন্যগুলো কেন নয়:
- **ক:** এটা পরাবৃত্তের।
- **গ:** উপবৃত্তে 2b²/a।
- **ঘ:** সূত্রে 2।

> পরাবৃত্ত y² = 4ax এ উপকেন্দ্রিক লম্ব 4a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1$ উপবৃত্তে a = 10, b = 3। উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.8"},{"key":"b","text":"0.9"},{"key":"c","text":"66.67"},{"key":"d","text":"40"}]$j$::jsonb, 'engine:AM2.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 4) and not exists (select 1 from questions x where x.body = $j$$\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1$ উপবৃত্তে a = 10, b = 3। উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:AM2.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$উপকেন্দ্রিক লম্ব = 2b²/a = 2×9/10।
≈ 1.8।

অন্যগুলো কেন নয়:
- **খ:** সূত্রে 2।
- **গ:** উপবৃত্তে 2b²/a।
- **ঘ:** এটা পরাবৃত্তের।

> পরাবৃত্ত y² = 4ax এ উপকেন্দ্রিক লম্ব 4a।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM2.6.1.t001', pg_temp.tid('hmath2', 6, 1), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM2.6.1.t001","topic":1,"level":3,"vars":{"a":{"set":[2,3,4,5]},"x":{"set":[1,4,9]}},"variants":[{"stems":["y² = {=4*a|int}x পরাবৃত্তের উপর যে বিন্দুর ভুজ {x}, তার উপকেন্দ্রিক দূরত্ব (ফোকাস থেকে দূরত্ব) কত?"],"answer":"x + a","format":"int","positive":true,"distractors":[{"expr":"x - a","why":"দূরত্ব = নিয়ামক থেকে দূরত্ব = x + a।"},{"expr":"sqrt(4*a*x)","why":"এটা কোটি।"},{"expr":"x + 4*a","why":"a = {a}, 4a নয়।"}],"solution":["4a = {=4*a|int} → a = {a}; নিয়ামক x = −{a}।","ফোকাস দূরত্ব = নিয়ামক থেকে দূরত্ব = {x} + {a} = {=x + a|int}।"]}],"concept":["পরাবৃত্তে e = 1: ফোকাস দূরত্ব = নিয়ামক দূরত্ব।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y² = 12x পরাবৃত্তের উপর যে বিন্দুর ভুজ 9, তার উপকেন্দ্রিক দূরত্ব (ফোকাস থেকে দূরত্ব) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"24"},{"key":"b","text":"6"},{"key":"c","text":"12"},{"key":"d","text":"21"}]$j$::jsonb, 'engine:AM2.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 1) and not exists (select 1 from questions x where x.body = $j$y² = 12x পরাবৃত্তের উপর যে বিন্দুর ভুজ 9, তার উপকেন্দ্রিক দূরত্ব (ফোকাস থেকে দূরত্ব) কত?$j$ and x.source_note = 'engine:AM2.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$4a = 12 → a = 3; নিয়ামক x = −3।
ফোকাস দূরত্ব = নিয়ামক থেকে দূরত্ব = 9 + 3 = 12।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** দূরত্ব = নিয়ামক থেকে দূরত্ব = x + a।
- **ঘ:** a = 3, 4a নয়।

> পরাবৃত্তে e = 1: ফোকাস দূরত্ব = নিয়ামক দূরত্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y² = 8x পরাবৃত্তের উপর যে বিন্দুর ভুজ 9, তার উপকেন্দ্রিক দূরত্ব (ফোকাস থেকে দূরত্ব) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"17"},{"key":"b","text":"7"},{"key":"c","text":"22"},{"key":"d","text":"11"}]$j$::jsonb, 'engine:AM2.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 1) and not exists (select 1 from questions x where x.body = $j$y² = 8x পরাবৃত্তের উপর যে বিন্দুর ভুজ 9, তার উপকেন্দ্রিক দূরত্ব (ফোকাস থেকে দূরত্ব) কত?$j$ and x.source_note = 'engine:AM2.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$4a = 8 → a = 2; নিয়ামক x = −2।
ফোকাস দূরত্ব = নিয়ামক থেকে দূরত্ব = 9 + 2 = 11।

অন্যগুলো কেন নয়:
- **ক:** a = 2, 4a নয়।
- **খ:** দূরত্ব = নিয়ামক থেকে দূরত্ব = x + a।
- **গ:** A common slip value — recheck each step.

> পরাবৃত্তে e = 1: ফোকাস দূরত্ব = নিয়ামক দূরত্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y² = 12x পরাবৃত্তের উপর যে বিন্দুর ভুজ 4, তার উপকেন্দ্রিক দূরত্ব (ফোকাস থেকে দূরত্ব) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"14"},{"key":"b","text":"16"},{"key":"c","text":"1"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:AM2.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 1) and not exists (select 1 from questions x where x.body = $j$y² = 12x পরাবৃত্তের উপর যে বিন্দুর ভুজ 4, তার উপকেন্দ্রিক দূরত্ব (ফোকাস থেকে দূরত্ব) কত?$j$ and x.source_note = 'engine:AM2.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$4a = 12 → a = 3; নিয়ামক x = −3।
ফোকাস দূরত্ব = নিয়ামক থেকে দূরত্ব = 4 + 3 = 7।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** a = 3, 4a নয়।
- **গ:** দূরত্ব = নিয়ামক থেকে দূরত্ব = x + a।

> পরাবৃত্তে e = 1: ফোকাস দূরত্ব = নিয়ামক দূরত্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y² = 16x পরাবৃত্তের উপর যে বিন্দুর ভুজ 4, তার উপকেন্দ্রিক দূরত্ব (ফোকাস থেকে দূরত্ব) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"20"},{"key":"b","text":"8"},{"key":"c","text":"0"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:AM2.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 1) and not exists (select 1 from questions x where x.body = $j$y² = 16x পরাবৃত্তের উপর যে বিন্দুর ভুজ 4, তার উপকেন্দ্রিক দূরত্ব (ফোকাস থেকে দূরত্ব) কত?$j$ and x.source_note = 'engine:AM2.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$4a = 16 → a = 4; নিয়ামক x = −4।
ফোকাস দূরত্ব = নিয়ামক থেকে দূরত্ব = 4 + 4 = 8।

অন্যগুলো কেন নয়:
- **ক:** a = 4, 4a নয়।
- **গ:** দূরত্ব = নিয়ামক থেকে দূরত্ব = x + a।
- **ঘ:** A common slip value — recheck each step.

> পরাবৃত্তে e = 1: ফোকাস দূরত্ব = নিয়ামক দূরত্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y² = 20x পরাবৃত্তের উপর যে বিন্দুর ভুজ 9, তার উপকেন্দ্রিক দূরত্ব (ফোকাস থেকে দূরত্ব) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"28"},{"key":"b","text":"14"},{"key":"c","text":"4"},{"key":"d","text":"29"}]$j$::jsonb, 'engine:AM2.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 1) and not exists (select 1 from questions x where x.body = $j$y² = 20x পরাবৃত্তের উপর যে বিন্দুর ভুজ 9, তার উপকেন্দ্রিক দূরত্ব (ফোকাস থেকে দূরত্ব) কত?$j$ and x.source_note = 'engine:AM2.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$4a = 20 → a = 5; নিয়ামক x = −5।
ফোকাস দূরত্ব = নিয়ামক থেকে দূরত্ব = 9 + 5 = 14।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** দূরত্ব = নিয়ামক থেকে দূরত্ব = x + a।
- **ঘ:** a = 5, 4a নয়।

> পরাবৃত্তে e = 1: ফোকাস দূরত্ব = নিয়ামক দূরত্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y² = 20x পরাবৃত্তের উপর যে বিন্দুর ভুজ 9, তার উপকেন্দ্রিক দূরত্ব (ফোকাস থেকে দূরত্ব) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"28"},{"key":"b","text":"29"},{"key":"c","text":"14"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:AM2.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 1) and not exists (select 1 from questions x where x.body = $j$y² = 20x পরাবৃত্তের উপর যে বিন্দুর ভুজ 9, তার উপকেন্দ্রিক দূরত্ব (ফোকাস থেকে দূরত্ব) কত?$j$ and x.source_note = 'engine:AM2.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$4a = 20 → a = 5; নিয়ামক x = −5।
ফোকাস দূরত্ব = নিয়ামক থেকে দূরত্ব = 9 + 5 = 14।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** a = 5, 4a নয়।
- **ঘ:** দূরত্ব = নিয়ামক থেকে দূরত্ব = x + a।

> পরাবৃত্তে e = 1: ফোকাস দূরত্ব = নিয়ামক দূরত্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y² = 20x পরাবৃত্তের উপর যে বিন্দুর ভুজ 4, তার উপকেন্দ্রিক দূরত্ব (ফোকাস থেকে দূরত্ব) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"18"},{"key":"b","text":"24"},{"key":"c","text":"10"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:AM2.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 1) and not exists (select 1 from questions x where x.body = $j$y² = 20x পরাবৃত্তের উপর যে বিন্দুর ভুজ 4, তার উপকেন্দ্রিক দূরত্ব (ফোকাস থেকে দূরত্ব) কত?$j$ and x.source_note = 'engine:AM2.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$4a = 20 → a = 5; নিয়ামক x = −5।
ফোকাস দূরত্ব = নিয়ামক থেকে দূরত্ব = 4 + 5 = 9।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** a = 5, 4a নয়।
- **গ:** A common slip value — recheck each step.

> পরাবৃত্তে e = 1: ফোকাস দূরত্ব = নিয়ামক দূরত্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y² = 8x পরাবৃত্তের উপর যে বিন্দুর ভুজ 1, তার উপকেন্দ্রিক দূরত্ব (ফোকাস থেকে দূরত্ব) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4"},{"key":"b","text":"6"},{"key":"c","text":"3"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:AM2.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 1) and not exists (select 1 from questions x where x.body = $j$y² = 8x পরাবৃত্তের উপর যে বিন্দুর ভুজ 1, তার উপকেন্দ্রিক দূরত্ব (ফোকাস থেকে দূরত্ব) কত?$j$ and x.source_note = 'engine:AM2.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$4a = 8 → a = 2; নিয়ামক x = −2।
ফোকাস দূরত্ব = নিয়ামক থেকে দূরত্ব = 1 + 2 = 3।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **ঘ:** a = 2, 4a নয়।

> পরাবৃত্তে e = 1: ফোকাস দূরত্ব = নিয়ামক দূরত্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y² = 16x পরাবৃত্তের উপর যে বিন্দুর ভুজ 9, তার উপকেন্দ্রিক দূরত্ব (ফোকাস থেকে দূরত্ব) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"25"},{"key":"b","text":"5"},{"key":"c","text":"13"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:AM2.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 1) and not exists (select 1 from questions x where x.body = $j$y² = 16x পরাবৃত্তের উপর যে বিন্দুর ভুজ 9, তার উপকেন্দ্রিক দূরত্ব (ফোকাস থেকে দূরত্ব) কত?$j$ and x.source_note = 'engine:AM2.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$4a = 16 → a = 4; নিয়ামক x = −4।
ফোকাস দূরত্ব = নিয়ামক থেকে দূরত্ব = 9 + 4 = 13।

অন্যগুলো কেন নয়:
- **ক:** a = 4, 4a নয়।
- **খ:** দূরত্ব = নিয়ামক থেকে দূরত্ব = x + a।
- **ঘ:** এটা কোটি।

> পরাবৃত্তে e = 1: ফোকাস দূরত্ব = নিয়ামক দূরত্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y² = 8x পরাবৃত্তের উপর যে বিন্দুর ভুজ 9, তার উপকেন্দ্রিক দূরত্ব (ফোকাস থেকে দূরত্ব) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7"},{"key":"b","text":"11"},{"key":"c","text":"22"},{"key":"d","text":"17"}]$j$::jsonb, 'engine:AM2.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 1) and not exists (select 1 from questions x where x.body = $j$y² = 8x পরাবৃত্তের উপর যে বিন্দুর ভুজ 9, তার উপকেন্দ্রিক দূরত্ব (ফোকাস থেকে দূরত্ব) কত?$j$ and x.source_note = 'engine:AM2.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$4a = 8 → a = 2; নিয়ামক x = −2।
ফোকাস দূরত্ব = নিয়ামক থেকে দূরত্ব = 9 + 2 = 11।

অন্যগুলো কেন নয়:
- **ক:** দূরত্ব = নিয়ামক থেকে দূরত্ব = x + a।
- **গ:** A common slip value — recheck each step.
- **ঘ:** a = 2, 4a নয়।

> পরাবৃত্তে e = 1: ফোকাস দূরত্ব = নিয়ামক দূরত্ব।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM2.7.2.t001', pg_temp.tid('hmath2', 7, 2), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM2.7.2.t001","topic":2,"level":3,"vars":{"a":{"set":[1,2,3]},"b":{"set":[2,3,5]}},"variants":[{"stems":["$\\tan^{-1}$({a}/{=a+b|int}) + $\\tan^{-1}$({b}/{=a+b|int}) এর মান কত ডিগ্রি (দশমিকসহ)?"],"answer":"atan(a/(a + b)) + atan(b/(a + b))","format":"r1","positive":true,"distractors":[{"expr":"atan((a + b)/(a + b))","why":"যোগফলের সূত্রে হর 1 − xy।"},{"expr":"atan(a/(a + b))*2","why":"দুটি কোণ ভিন্ন।"},{"expr":"90 - atan(a/(a + b)) - atan(b/(a + b))","why":"যোগফল চাওয়া হয়েছে।"}],"solution":["tan⁻¹x + tan⁻¹y = tan⁻¹[(x + y)/(1 − xy)]।","≈ {=atan(a/(a + b)) + atan(b/(a + b))|r1}°।"],"unit":"°"}],"concept":["xy < 1 হলে সূত্র সরাসরি খাটে।"],"constraints":["a != b"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\tan^{-1}$(3/8) + $\tan^{-1}$(5/8) এর মান কত ডিগ্রি (দশমিকসহ)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"37.4 °"},{"key":"b","text":"41.1 °"},{"key":"c","text":"45 °"},{"key":"d","text":"52.6 °"}]$j$::jsonb, 'engine:AM2.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 2) and not exists (select 1 from questions x where x.body = $j$$\tan^{-1}$(3/8) + $\tan^{-1}$(5/8) এর মান কত ডিগ্রি (দশমিকসহ)?$j$ and x.source_note = 'engine:AM2.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$tan⁻¹x + tan⁻¹y = tan⁻¹[(x + y)/(1 − xy)]।
≈ 52.6°।

অন্যগুলো কেন নয়:
- **ক:** যোগফল চাওয়া হয়েছে।
- **খ:** দুটি কোণ ভিন্ন।
- **গ:** যোগফলের সূত্রে হর 1 − xy।

> xy < 1 হলে সূত্র সরাসরি খাটে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\tan^{-1}$(3/8) + $\tan^{-1}$(5/8) এর মান কত ডিগ্রি (দশমিকসহ)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"41.1 °"},{"key":"b","text":"45 °"},{"key":"c","text":"37.4 °"},{"key":"d","text":"52.6 °"}]$j$::jsonb, 'engine:AM2.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 2) and not exists (select 1 from questions x where x.body = $j$$\tan^{-1}$(3/8) + $\tan^{-1}$(5/8) এর মান কত ডিগ্রি (দশমিকসহ)?$j$ and x.source_note = 'engine:AM2.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$tan⁻¹x + tan⁻¹y = tan⁻¹[(x + y)/(1 − xy)]।
≈ 52.6°।

অন্যগুলো কেন নয়:
- **ক:** দুটি কোণ ভিন্ন।
- **খ:** যোগফলের সূত্রে হর 1 − xy।
- **গ:** যোগফল চাওয়া হয়েছে।

> xy < 1 হলে সূত্র সরাসরি খাটে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\tan^{-1}$(2/7) + $\tan^{-1}$(5/7) এর মান কত ডিগ্রি (দশমিকসহ)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"45 °"},{"key":"b","text":"31.9 °"},{"key":"c","text":"38.5 °"},{"key":"d","text":"51.5 °"}]$j$::jsonb, 'engine:AM2.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 2) and not exists (select 1 from questions x where x.body = $j$$\tan^{-1}$(2/7) + $\tan^{-1}$(5/7) এর মান কত ডিগ্রি (দশমিকসহ)?$j$ and x.source_note = 'engine:AM2.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$tan⁻¹x + tan⁻¹y = tan⁻¹[(x + y)/(1 − xy)]।
≈ 51.5°।

অন্যগুলো কেন নয়:
- **ক:** যোগফলের সূত্রে হর 1 − xy।
- **খ:** দুটি কোণ ভিন্ন।
- **গ:** যোগফল চাওয়া হয়েছে।

> xy < 1 হলে সূত্র সরাসরি খাটে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\tan^{-1}$(3/8) + $\tan^{-1}$(5/8) এর মান কত ডিগ্রি (দশমিকসহ)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"52.6 °"},{"key":"b","text":"45 °"},{"key":"c","text":"37.4 °"},{"key":"d","text":"41.1 °"}]$j$::jsonb, 'engine:AM2.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 2) and not exists (select 1 from questions x where x.body = $j$$\tan^{-1}$(3/8) + $\tan^{-1}$(5/8) এর মান কত ডিগ্রি (দশমিকসহ)?$j$ and x.source_note = 'engine:AM2.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$tan⁻¹x + tan⁻¹y = tan⁻¹[(x + y)/(1 − xy)]।
≈ 52.6°।

অন্যগুলো কেন নয়:
- **খ:** যোগফলের সূত্রে হর 1 − xy।
- **গ:** যোগফল চাওয়া হয়েছে।
- **ঘ:** দুটি কোণ ভিন্ন।

> xy < 1 হলে সূত্র সরাসরি খাটে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\tan^{-1}$(3/8) + $\tan^{-1}$(5/8) এর মান কত ডিগ্রি (দশমিকসহ)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"41.1 °"},{"key":"b","text":"52.6 °"},{"key":"c","text":"37.4 °"},{"key":"d","text":"45 °"}]$j$::jsonb, 'engine:AM2.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 2) and not exists (select 1 from questions x where x.body = $j$$\tan^{-1}$(3/8) + $\tan^{-1}$(5/8) এর মান কত ডিগ্রি (দশমিকসহ)?$j$ and x.source_note = 'engine:AM2.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$tan⁻¹x + tan⁻¹y = tan⁻¹[(x + y)/(1 − xy)]।
≈ 52.6°।

অন্যগুলো কেন নয়:
- **ক:** দুটি কোণ ভিন্ন।
- **গ:** যোগফল চাওয়া হয়েছে।
- **ঘ:** যোগফলের সূত্রে হর 1 − xy।

> xy < 1 হলে সূত্র সরাসরি খাটে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\tan^{-1}$(3/8) + $\tan^{-1}$(5/8) এর মান কত ডিগ্রি (দশমিকসহ)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"45 °"},{"key":"b","text":"41.1 °"},{"key":"c","text":"52.6 °"},{"key":"d","text":"37.4 °"}]$j$::jsonb, 'engine:AM2.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 2) and not exists (select 1 from questions x where x.body = $j$$\tan^{-1}$(3/8) + $\tan^{-1}$(5/8) এর মান কত ডিগ্রি (দশমিকসহ)?$j$ and x.source_note = 'engine:AM2.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$tan⁻¹x + tan⁻¹y = tan⁻¹[(x + y)/(1 − xy)]।
≈ 52.6°।

অন্যগুলো কেন নয়:
- **ক:** যোগফলের সূত্রে হর 1 − xy।
- **খ:** দুটি কোণ ভিন্ন।
- **ঘ:** যোগফল চাওয়া হয়েছে।

> xy < 1 হলে সূত্র সরাসরি খাটে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\tan^{-1}$(1/3) + $\tan^{-1}$(2/3) এর মান কত ডিগ্রি (দশমিকসহ)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"45 °"},{"key":"b","text":"37.9 °"},{"key":"c","text":"52.1 °"},{"key":"d","text":"36.9 °"}]$j$::jsonb, 'engine:AM2.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 2) and not exists (select 1 from questions x where x.body = $j$$\tan^{-1}$(1/3) + $\tan^{-1}$(2/3) এর মান কত ডিগ্রি (দশমিকসহ)?$j$ and x.source_note = 'engine:AM2.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$tan⁻¹x + tan⁻¹y = tan⁻¹[(x + y)/(1 − xy)]।
≈ 52.1°।

অন্যগুলো কেন নয়:
- **ক:** যোগফলের সূত্রে হর 1 − xy।
- **খ:** যোগফল চাওয়া হয়েছে।
- **ঘ:** দুটি কোণ ভিন্ন।

> xy < 1 হলে সূত্র সরাসরি খাটে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\tan^{-1}$(3/8) + $\tan^{-1}$(5/8) এর মান কত ডিগ্রি (দশমিকসহ)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"41.1 °"},{"key":"b","text":"37.4 °"},{"key":"c","text":"45 °"},{"key":"d","text":"52.6 °"}]$j$::jsonb, 'engine:AM2.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 2) and not exists (select 1 from questions x where x.body = $j$$\tan^{-1}$(3/8) + $\tan^{-1}$(5/8) এর মান কত ডিগ্রি (দশমিকসহ)?$j$ and x.source_note = 'engine:AM2.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$tan⁻¹x + tan⁻¹y = tan⁻¹[(x + y)/(1 − xy)]।
≈ 52.6°।

অন্যগুলো কেন নয়:
- **ক:** দুটি কোণ ভিন্ন।
- **খ:** যোগফল চাওয়া হয়েছে।
- **গ:** যোগফলের সূত্রে হর 1 − xy।

> xy < 1 হলে সূত্র সরাসরি খাটে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\tan^{-1}$(1/3) + $\tan^{-1}$(2/3) এর মান কত ডিগ্রি (দশমিকসহ)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"36.9 °"},{"key":"b","text":"45 °"},{"key":"c","text":"37.9 °"},{"key":"d","text":"52.1 °"}]$j$::jsonb, 'engine:AM2.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 2) and not exists (select 1 from questions x where x.body = $j$$\tan^{-1}$(1/3) + $\tan^{-1}$(2/3) এর মান কত ডিগ্রি (দশমিকসহ)?$j$ and x.source_note = 'engine:AM2.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$tan⁻¹x + tan⁻¹y = tan⁻¹[(x + y)/(1 − xy)]।
≈ 52.1°।

অন্যগুলো কেন নয়:
- **ক:** দুটি কোণ ভিন্ন।
- **খ:** যোগফলের সূত্রে হর 1 − xy।
- **গ:** যোগফল চাওয়া হয়েছে।

> xy < 1 হলে সূত্র সরাসরি খাটে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\tan^{-1}$(1/6) + $\tan^{-1}$(5/6) এর মান কত ডিগ্রি (দশমিকসহ)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"45 °"},{"key":"b","text":"40.7 °"},{"key":"c","text":"18.9 °"},{"key":"d","text":"49.3 °"}]$j$::jsonb, 'engine:AM2.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 2) and not exists (select 1 from questions x where x.body = $j$$\tan^{-1}$(1/6) + $\tan^{-1}$(5/6) এর মান কত ডিগ্রি (দশমিকসহ)?$j$ and x.source_note = 'engine:AM2.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$tan⁻¹x + tan⁻¹y = tan⁻¹[(x + y)/(1 − xy)]।
≈ 49.3°।

অন্যগুলো কেন নয়:
- **ক:** যোগফলের সূত্রে হর 1 − xy।
- **খ:** যোগফল চাওয়া হয়েছে।
- **গ:** দুটি কোণ ভিন্ন।

> xy < 1 হলে সূত্র সরাসরি খাটে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM2.7.4.t001', pg_temp.tid('hmath2', 7, 4), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM2.7.4.t001","topic":4,"level":3,"vars":{"n":{"set":[1,2,3]}},"variants":[{"stems":["0 ≤ x ≤ {=360*n|int}° ব্যবধিতে sin x = ½ সমীকরণের কতটি সমাধান আছে?"],"answer":"2*n","format":"int","positive":true,"distractors":[{"expr":"n","why":"প্রতি পূর্ণ ঘূর্ণনে দুটি সমাধান (30°, 150°)।"},{"expr":"2*n + 1","why":"360n° তে sin = 0, ½ নয়।"},{"expr":"4*n","why":"প্রতি 360° তে দুটি।"}],"solution":["প্রতি 360° তে sin x = ½ এর সমাধান 30° ও 150°।","মোট {=2*n|int}টি।"]}],"concept":["লেখচিত্রে y = ½ রেখা কয়বার ছেদ করে গুনে দেখো।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 ≤ x ≤ 1080° ব্যবধিতে sin x = ½ সমীকরণের কতটি সমাধান আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7"},{"key":"b","text":"6"},{"key":"c","text":"12"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:AM2.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 4) and not exists (select 1 from questions x where x.body = $j$0 ≤ x ≤ 1080° ব্যবধিতে sin x = ½ সমীকরণের কতটি সমাধান আছে?$j$ and x.source_note = 'engine:AM2.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$প্রতি 360° তে sin x = ½ এর সমাধান 30° ও 150°।
মোট 6টি।

অন্যগুলো কেন নয়:
- **ক:** 360n° তে sin = 0, ½ নয়।
- **গ:** প্রতি 360° তে দুটি।
- **ঘ:** প্রতি পূর্ণ ঘূর্ণনে দুটি সমাধান (30°, 150°)।

> লেখচিত্রে y = ½ রেখা কয়বার ছেদ করে গুনে দেখো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 ≤ x ≤ 1080° ব্যবধিতে sin x = ½ সমীকরণের কতটি সমাধান আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3"},{"key":"b","text":"6"},{"key":"c","text":"12"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:AM2.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 4) and not exists (select 1 from questions x where x.body = $j$0 ≤ x ≤ 1080° ব্যবধিতে sin x = ½ সমীকরণের কতটি সমাধান আছে?$j$ and x.source_note = 'engine:AM2.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$প্রতি 360° তে sin x = ½ এর সমাধান 30° ও 150°।
মোট 6টি।

অন্যগুলো কেন নয়:
- **ক:** প্রতি পূর্ণ ঘূর্ণনে দুটি সমাধান (30°, 150°)।
- **গ:** প্রতি 360° তে দুটি।
- **ঘ:** 360n° তে sin = 0, ½ নয়।

> লেখচিত্রে y = ½ রেখা কয়বার ছেদ করে গুনে দেখো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 ≤ x ≤ 360° ব্যবধিতে sin x = ½ সমীকরণের কতটি সমাধান আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3"},{"key":"b","text":"2"},{"key":"c","text":"1"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:AM2.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 4) and not exists (select 1 from questions x where x.body = $j$0 ≤ x ≤ 360° ব্যবধিতে sin x = ½ সমীকরণের কতটি সমাধান আছে?$j$ and x.source_note = 'engine:AM2.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$প্রতি 360° তে sin x = ½ এর সমাধান 30° ও 150°।
মোট 2টি।

অন্যগুলো কেন নয়:
- **ক:** 360n° তে sin = 0, ½ নয়।
- **গ:** প্রতি পূর্ণ ঘূর্ণনে দুটি সমাধান (30°, 150°)।
- **ঘ:** প্রতি 360° তে দুটি।

> লেখচিত্রে y = ½ রেখা কয়বার ছেদ করে গুনে দেখো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 ≤ x ≤ 360° ব্যবধিতে sin x = ½ সমীকরণের কতটি সমাধান আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1"},{"key":"b","text":"4"},{"key":"c","text":"3"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:AM2.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 4) and not exists (select 1 from questions x where x.body = $j$0 ≤ x ≤ 360° ব্যবধিতে sin x = ½ সমীকরণের কতটি সমাধান আছে?$j$ and x.source_note = 'engine:AM2.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$প্রতি 360° তে sin x = ½ এর সমাধান 30° ও 150°।
মোট 2টি।

অন্যগুলো কেন নয়:
- **ক:** প্রতি পূর্ণ ঘূর্ণনে দুটি সমাধান (30°, 150°)।
- **খ:** প্রতি 360° তে দুটি।
- **গ:** 360n° তে sin = 0, ½ নয়।

> লেখচিত্রে y = ½ রেখা কয়বার ছেদ করে গুনে দেখো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 ≤ x ≤ 720° ব্যবধিতে sin x = ½ সমীকরণের কতটি সমাধান আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5"},{"key":"b","text":"4"},{"key":"c","text":"2"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:AM2.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 4) and not exists (select 1 from questions x where x.body = $j$0 ≤ x ≤ 720° ব্যবধিতে sin x = ½ সমীকরণের কতটি সমাধান আছে?$j$ and x.source_note = 'engine:AM2.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$প্রতি 360° তে sin x = ½ এর সমাধান 30° ও 150°।
মোট 4টি।

অন্যগুলো কেন নয়:
- **ক:** 360n° তে sin = 0, ½ নয়।
- **গ:** প্রতি পূর্ণ ঘূর্ণনে দুটি সমাধান (30°, 150°)।
- **ঘ:** প্রতি 360° তে দুটি।

> লেখচিত্রে y = ½ রেখা কয়বার ছেদ করে গুনে দেখো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 ≤ x ≤ 1080° ব্যবধিতে sin x = ½ সমীকরণের কতটি সমাধান আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"12"},{"key":"b","text":"3"},{"key":"c","text":"6"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:AM2.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 4) and not exists (select 1 from questions x where x.body = $j$0 ≤ x ≤ 1080° ব্যবধিতে sin x = ½ সমীকরণের কতটি সমাধান আছে?$j$ and x.source_note = 'engine:AM2.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্রতি 360° তে sin x = ½ এর সমাধান 30° ও 150°।
মোট 6টি।

অন্যগুলো কেন নয়:
- **ক:** প্রতি 360° তে দুটি।
- **খ:** প্রতি পূর্ণ ঘূর্ণনে দুটি সমাধান (30°, 150°)।
- **ঘ:** 360n° তে sin = 0, ½ নয়।

> লেখচিত্রে y = ½ রেখা কয়বার ছেদ করে গুনে দেখো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 ≤ x ≤ 1080° ব্যবধিতে sin x = ½ সমীকরণের কতটি সমাধান আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3"},{"key":"b","text":"7"},{"key":"c","text":"6"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:AM2.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 4) and not exists (select 1 from questions x where x.body = $j$0 ≤ x ≤ 1080° ব্যবধিতে sin x = ½ সমীকরণের কতটি সমাধান আছে?$j$ and x.source_note = 'engine:AM2.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্রতি 360° তে sin x = ½ এর সমাধান 30° ও 150°।
মোট 6টি।

অন্যগুলো কেন নয়:
- **ক:** প্রতি পূর্ণ ঘূর্ণনে দুটি সমাধান (30°, 150°)।
- **খ:** 360n° তে sin = 0, ½ নয়।
- **ঘ:** প্রতি 360° তে দুটি।

> লেখচিত্রে y = ½ রেখা কয়বার ছেদ করে গুনে দেখো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 ≤ x ≤ 720° ব্যবধিতে sin x = ½ সমীকরণের কতটি সমাধান আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2"},{"key":"b","text":"8"},{"key":"c","text":"5"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:AM2.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 4) and not exists (select 1 from questions x where x.body = $j$0 ≤ x ≤ 720° ব্যবধিতে sin x = ½ সমীকরণের কতটি সমাধান আছে?$j$ and x.source_note = 'engine:AM2.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$প্রতি 360° তে sin x = ½ এর সমাধান 30° ও 150°।
মোট 4টি।

অন্যগুলো কেন নয়:
- **ক:** প্রতি পূর্ণ ঘূর্ণনে দুটি সমাধান (30°, 150°)।
- **খ:** প্রতি 360° তে দুটি।
- **গ:** 360n° তে sin = 0, ½ নয়।

> লেখচিত্রে y = ½ রেখা কয়বার ছেদ করে গুনে দেখো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 ≤ x ≤ 360° ব্যবধিতে sin x = ½ সমীকরণের কতটি সমাধান আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4"},{"key":"b","text":"1"},{"key":"c","text":"3"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:AM2.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 4) and not exists (select 1 from questions x where x.body = $j$0 ≤ x ≤ 360° ব্যবধিতে sin x = ½ সমীকরণের কতটি সমাধান আছে?$j$ and x.source_note = 'engine:AM2.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$প্রতি 360° তে sin x = ½ এর সমাধান 30° ও 150°।
মোট 2টি।

অন্যগুলো কেন নয়:
- **ক:** প্রতি 360° তে দুটি।
- **খ:** প্রতি পূর্ণ ঘূর্ণনে দুটি সমাধান (30°, 150°)।
- **গ:** 360n° তে sin = 0, ½ নয়।

> লেখচিত্রে y = ½ রেখা কয়বার ছেদ করে গুনে দেখো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 ≤ x ≤ 360° ব্যবধিতে sin x = ½ সমীকরণের কতটি সমাধান আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4"},{"key":"b","text":"3"},{"key":"c","text":"2"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:AM2.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 4) and not exists (select 1 from questions x where x.body = $j$0 ≤ x ≤ 360° ব্যবধিতে sin x = ½ সমীকরণের কতটি সমাধান আছে?$j$ and x.source_note = 'engine:AM2.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্রতি 360° তে sin x = ½ এর সমাধান 30° ও 150°।
মোট 2টি।

অন্যগুলো কেন নয়:
- **ক:** প্রতি 360° তে দুটি।
- **খ:** 360n° তে sin = 0, ½ নয়।
- **ঘ:** প্রতি পূর্ণ ঘূর্ণনে দুটি সমাধান (30°, 150°)।

> লেখচিত্রে y = ½ রেখা কয়বার ছেদ করে গুনে দেখো।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM2.7.1.t001', pg_temp.tid('hmath2', 7, 1), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM2.7.1.t001","topic":1,"level":3,"vars":{"x":{"set":[0.5,0.6,0.8]}},"variants":[{"stems":["$\\sin^{-1}$({x}) + $\\cos^{-1}$({x}) এর মান কত ডিগ্রি?"],"answer":"asin(x) + acos(x)","format":"r0","positive":true,"distractors":[{"expr":"2*asin(x)","why":"দুটি আলাদা ফাংশন।"},{"expr":"180","why":"sin⁻¹x + cos⁻¹x = π/2।"},{"expr":"asin(x) - acos(x) + 90","why":"যোগফল সবসময় 90°।"}],"solution":["sin⁻¹x + cos⁻¹x = π/2 (−1 ≤ x ≤ 1)।","= {=asin(x) + acos(x)|r0}°।"],"unit":"°"}],"concept":["অভেদ: sin⁻¹x + cos⁻¹x = π/2, tan⁻¹x + cot⁻¹x = π/2।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin^{-1}$(0.5) + $\cos^{-1}$(0.5) এর মান কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"90 °"},{"key":"b","text":"45 °"},{"key":"c","text":"60 °"},{"key":"d","text":"180 °"}]$j$::jsonb, 'engine:AM2.7.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 1) and not exists (select 1 from questions x where x.body = $j$$\sin^{-1}$(0.5) + $\cos^{-1}$(0.5) এর মান কত ডিগ্রি?$j$ and x.source_note = 'engine:AM2.7.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$sin⁻¹x + cos⁻¹x = π/2 (−1 ≤ x ≤ 1)।
= 90°।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** দুটি আলাদা ফাংশন।
- **ঘ:** sin⁻¹x + cos⁻¹x = π/2।

> অভেদ: sin⁻¹x + cos⁻¹x = π/2, tan⁻¹x + cot⁻¹x = π/2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin^{-1}$(0.8) + $\cos^{-1}$(0.8) এর মান কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"106 °"},{"key":"b","text":"45 °"},{"key":"c","text":"180 °"},{"key":"d","text":"90 °"}]$j$::jsonb, 'engine:AM2.7.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 1) and not exists (select 1 from questions x where x.body = $j$$\sin^{-1}$(0.8) + $\cos^{-1}$(0.8) এর মান কত ডিগ্রি?$j$ and x.source_note = 'engine:AM2.7.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$sin⁻¹x + cos⁻¹x = π/2 (−1 ≤ x ≤ 1)।
= 90°।

অন্যগুলো কেন নয়:
- **ক:** দুটি আলাদা ফাংশন।
- **খ:** A common slip value — recheck each step.
- **গ:** sin⁻¹x + cos⁻¹x = π/2।

> অভেদ: sin⁻¹x + cos⁻¹x = π/2, tan⁻¹x + cot⁻¹x = π/2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin^{-1}$(0.6) + $\cos^{-1}$(0.6) এর মান কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"45 °"},{"key":"b","text":"90 °"},{"key":"c","text":"180 °"},{"key":"d","text":"74 °"}]$j$::jsonb, 'engine:AM2.7.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 1) and not exists (select 1 from questions x where x.body = $j$$\sin^{-1}$(0.6) + $\cos^{-1}$(0.6) এর মান কত ডিগ্রি?$j$ and x.source_note = 'engine:AM2.7.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$sin⁻¹x + cos⁻¹x = π/2 (−1 ≤ x ≤ 1)।
= 90°।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** sin⁻¹x + cos⁻¹x = π/2।
- **ঘ:** দুটি আলাদা ফাংশন।

> অভেদ: sin⁻¹x + cos⁻¹x = π/2, tan⁻¹x + cot⁻¹x = π/2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin^{-1}$(0.6) + $\cos^{-1}$(0.6) এর মান কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"90 °"},{"key":"b","text":"180 °"},{"key":"c","text":"45 °"},{"key":"d","text":"74 °"}]$j$::jsonb, 'engine:AM2.7.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 1) and not exists (select 1 from questions x where x.body = $j$$\sin^{-1}$(0.6) + $\cos^{-1}$(0.6) এর মান কত ডিগ্রি?$j$ and x.source_note = 'engine:AM2.7.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$sin⁻¹x + cos⁻¹x = π/2 (−1 ≤ x ≤ 1)।
= 90°।

অন্যগুলো কেন নয়:
- **খ:** sin⁻¹x + cos⁻¹x = π/2।
- **গ:** A common slip value — recheck each step.
- **ঘ:** দুটি আলাদা ফাংশন।

> অভেদ: sin⁻¹x + cos⁻¹x = π/2, tan⁻¹x + cot⁻¹x = π/2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin^{-1}$(0.5) + $\cos^{-1}$(0.5) এর মান কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"60 °"},{"key":"b","text":"90 °"},{"key":"c","text":"180 °"},{"key":"d","text":"45 °"}]$j$::jsonb, 'engine:AM2.7.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 1) and not exists (select 1 from questions x where x.body = $j$$\sin^{-1}$(0.5) + $\cos^{-1}$(0.5) এর মান কত ডিগ্রি?$j$ and x.source_note = 'engine:AM2.7.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$sin⁻¹x + cos⁻¹x = π/2 (−1 ≤ x ≤ 1)।
= 90°।

অন্যগুলো কেন নয়:
- **ক:** দুটি আলাদা ফাংশন।
- **গ:** sin⁻¹x + cos⁻¹x = π/2।
- **ঘ:** A common slip value — recheck each step.

> অভেদ: sin⁻¹x + cos⁻¹x = π/2, tan⁻¹x + cot⁻¹x = π/2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin^{-1}$(0.6) + $\cos^{-1}$(0.6) এর মান কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"180 °"},{"key":"b","text":"90 °"},{"key":"c","text":"74 °"},{"key":"d","text":"45 °"}]$j$::jsonb, 'engine:AM2.7.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 1) and not exists (select 1 from questions x where x.body = $j$$\sin^{-1}$(0.6) + $\cos^{-1}$(0.6) এর মান কত ডিগ্রি?$j$ and x.source_note = 'engine:AM2.7.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$sin⁻¹x + cos⁻¹x = π/2 (−1 ≤ x ≤ 1)।
= 90°।

অন্যগুলো কেন নয়:
- **ক:** sin⁻¹x + cos⁻¹x = π/2।
- **গ:** দুটি আলাদা ফাংশন।
- **ঘ:** A common slip value — recheck each step.

> অভেদ: sin⁻¹x + cos⁻¹x = π/2, tan⁻¹x + cot⁻¹x = π/2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin^{-1}$(0.5) + $\cos^{-1}$(0.5) এর মান কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"45 °"},{"key":"b","text":"60 °"},{"key":"c","text":"180 °"},{"key":"d","text":"90 °"}]$j$::jsonb, 'engine:AM2.7.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 1) and not exists (select 1 from questions x where x.body = $j$$\sin^{-1}$(0.5) + $\cos^{-1}$(0.5) এর মান কত ডিগ্রি?$j$ and x.source_note = 'engine:AM2.7.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$sin⁻¹x + cos⁻¹x = π/2 (−1 ≤ x ≤ 1)।
= 90°।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** দুটি আলাদা ফাংশন।
- **গ:** sin⁻¹x + cos⁻¹x = π/2।

> অভেদ: sin⁻¹x + cos⁻¹x = π/2, tan⁻¹x + cot⁻¹x = π/2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin^{-1}$(0.5) + $\cos^{-1}$(0.5) এর মান কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"90 °"},{"key":"b","text":"60 °"},{"key":"c","text":"45 °"},{"key":"d","text":"180 °"}]$j$::jsonb, 'engine:AM2.7.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 1) and not exists (select 1 from questions x where x.body = $j$$\sin^{-1}$(0.5) + $\cos^{-1}$(0.5) এর মান কত ডিগ্রি?$j$ and x.source_note = 'engine:AM2.7.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$sin⁻¹x + cos⁻¹x = π/2 (−1 ≤ x ≤ 1)।
= 90°।

অন্যগুলো কেন নয়:
- **খ:** দুটি আলাদা ফাংশন।
- **গ:** A common slip value — recheck each step.
- **ঘ:** sin⁻¹x + cos⁻¹x = π/2।

> অভেদ: sin⁻¹x + cos⁻¹x = π/2, tan⁻¹x + cot⁻¹x = π/2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin^{-1}$(0.6) + $\cos^{-1}$(0.6) এর মান কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"74 °"},{"key":"b","text":"180 °"},{"key":"c","text":"45 °"},{"key":"d","text":"90 °"}]$j$::jsonb, 'engine:AM2.7.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 1) and not exists (select 1 from questions x where x.body = $j$$\sin^{-1}$(0.6) + $\cos^{-1}$(0.6) এর মান কত ডিগ্রি?$j$ and x.source_note = 'engine:AM2.7.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$sin⁻¹x + cos⁻¹x = π/2 (−1 ≤ x ≤ 1)।
= 90°।

অন্যগুলো কেন নয়:
- **ক:** দুটি আলাদা ফাংশন।
- **খ:** sin⁻¹x + cos⁻¹x = π/2।
- **গ:** A common slip value — recheck each step.

> অভেদ: sin⁻¹x + cos⁻¹x = π/2, tan⁻¹x + cot⁻¹x = π/2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin^{-1}$(0.5) + $\cos^{-1}$(0.5) এর মান কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"180 °"},{"key":"b","text":"45 °"},{"key":"c","text":"90 °"},{"key":"d","text":"60 °"}]$j$::jsonb, 'engine:AM2.7.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 1) and not exists (select 1 from questions x where x.body = $j$$\sin^{-1}$(0.5) + $\cos^{-1}$(0.5) এর মান কত ডিগ্রি?$j$ and x.source_note = 'engine:AM2.7.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sin⁻¹x + cos⁻¹x = π/2 (−1 ≤ x ≤ 1)।
= 90°।

অন্যগুলো কেন নয়:
- **ক:** sin⁻¹x + cos⁻¹x = π/2।
- **খ:** A common slip value — recheck each step.
- **ঘ:** দুটি আলাদা ফাংশন।

> অভেদ: sin⁻¹x + cos⁻¹x = π/2, tan⁻¹x + cot⁻¹x = π/2।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM2.7.3.t001', pg_temp.tid('hmath2', 7, 3), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM2.7.3.t001","topic":3,"level":3,"vars":{"k":{"set":[1,2,3]}},"variants":[{"stems":["tan x = √3 এর সাধারণ সমাধানে n = {k} বসালে x এর মান কত ডিগ্রি?"],"answer":"180*k + 60","format":"int","positive":true,"distractors":[{"expr":"360*k + 60","why":"tan এর পর্যায় 180°।"},{"expr":"180*k - 60","why":"মুখ্য মান +60°।"},{"expr":"90*k + 60","why":"x = nπ + π/3।"}],"solution":["x = nπ + π/3 = 180n° + 60°।","n = {k}: x = {=180*k + 60|int}°।"],"unit":"°"}],"concept":["sin: nπ + (−1)ⁿα, cos: 2nπ ± α, tan: nπ + α।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$tan x = √3 এর সাধারণ সমাধানে n = 2 বসালে x এর মান কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"420 °"},{"key":"b","text":"780 °"},{"key":"c","text":"300 °"},{"key":"d","text":"240 °"}]$j$::jsonb, 'engine:AM2.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 3) and not exists (select 1 from questions x where x.body = $j$tan x = √3 এর সাধারণ সমাধানে n = 2 বসালে x এর মান কত ডিগ্রি?$j$ and x.source_note = 'engine:AM2.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$x = nπ + π/3 = 180n° + 60°।
n = 2: x = 420°।

অন্যগুলো কেন নয়:
- **খ:** tan এর পর্যায় 180°।
- **গ:** মুখ্য মান +60°।
- **ঘ:** x = nπ + π/3।

> sin: nπ + (−1)ⁿα, cos: 2nπ ± α, tan: nπ + α।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$tan x = √3 এর সাধারণ সমাধানে n = 2 বসালে x এর মান কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"240 °"},{"key":"b","text":"300 °"},{"key":"c","text":"420 °"},{"key":"d","text":"780 °"}]$j$::jsonb, 'engine:AM2.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 3) and not exists (select 1 from questions x where x.body = $j$tan x = √3 এর সাধারণ সমাধানে n = 2 বসালে x এর মান কত ডিগ্রি?$j$ and x.source_note = 'engine:AM2.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$x = nπ + π/3 = 180n° + 60°।
n = 2: x = 420°।

অন্যগুলো কেন নয়:
- **ক:** x = nπ + π/3।
- **খ:** মুখ্য মান +60°।
- **ঘ:** tan এর পর্যায় 180°।

> sin: nπ + (−1)ⁿα, cos: 2nπ ± α, tan: nπ + α।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$tan x = √3 এর সাধারণ সমাধানে n = 2 বসালে x এর মান কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"420 °"},{"key":"b","text":"780 °"},{"key":"c","text":"240 °"},{"key":"d","text":"300 °"}]$j$::jsonb, 'engine:AM2.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 3) and not exists (select 1 from questions x where x.body = $j$tan x = √3 এর সাধারণ সমাধানে n = 2 বসালে x এর মান কত ডিগ্রি?$j$ and x.source_note = 'engine:AM2.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$x = nπ + π/3 = 180n° + 60°।
n = 2: x = 420°।

অন্যগুলো কেন নয়:
- **খ:** tan এর পর্যায় 180°।
- **গ:** x = nπ + π/3।
- **ঘ:** মুখ্য মান +60°।

> sin: nπ + (−1)ⁿα, cos: 2nπ ± α, tan: nπ + α।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$tan x = √3 এর সাধারণ সমাধানে n = 1 বসালে x এর মান কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"240 °"},{"key":"b","text":"150 °"},{"key":"c","text":"120 °"},{"key":"d","text":"420 °"}]$j$::jsonb, 'engine:AM2.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 3) and not exists (select 1 from questions x where x.body = $j$tan x = √3 এর সাধারণ সমাধানে n = 1 বসালে x এর মান কত ডিগ্রি?$j$ and x.source_note = 'engine:AM2.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$x = nπ + π/3 = 180n° + 60°।
n = 1: x = 240°।

অন্যগুলো কেন নয়:
- **খ:** x = nπ + π/3।
- **গ:** মুখ্য মান +60°।
- **ঘ:** tan এর পর্যায় 180°।

> sin: nπ + (−1)ⁿα, cos: 2nπ ± α, tan: nπ + α।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$tan x = √3 এর সাধারণ সমাধানে n = 2 বসালে x এর মান কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"420 °"},{"key":"b","text":"240 °"},{"key":"c","text":"780 °"},{"key":"d","text":"300 °"}]$j$::jsonb, 'engine:AM2.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 3) and not exists (select 1 from questions x where x.body = $j$tan x = √3 এর সাধারণ সমাধানে n = 2 বসালে x এর মান কত ডিগ্রি?$j$ and x.source_note = 'engine:AM2.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$x = nπ + π/3 = 180n° + 60°।
n = 2: x = 420°।

অন্যগুলো কেন নয়:
- **খ:** x = nπ + π/3।
- **গ:** tan এর পর্যায় 180°।
- **ঘ:** মুখ্য মান +60°।

> sin: nπ + (−1)ⁿα, cos: 2nπ ± α, tan: nπ + α।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$tan x = √3 এর সাধারণ সমাধানে n = 3 বসালে x এর মান কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"600 °"},{"key":"b","text":"330 °"},{"key":"c","text":"480 °"},{"key":"d","text":"1140 °"}]$j$::jsonb, 'engine:AM2.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 3) and not exists (select 1 from questions x where x.body = $j$tan x = √3 এর সাধারণ সমাধানে n = 3 বসালে x এর মান কত ডিগ্রি?$j$ and x.source_note = 'engine:AM2.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$x = nπ + π/3 = 180n° + 60°।
n = 3: x = 600°।

অন্যগুলো কেন নয়:
- **খ:** x = nπ + π/3।
- **গ:** মুখ্য মান +60°।
- **ঘ:** tan এর পর্যায় 180°।

> sin: nπ + (−1)ⁿα, cos: 2nπ ± α, tan: nπ + α।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$tan x = √3 এর সাধারণ সমাধানে n = 1 বসালে x এর মান কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"150 °"},{"key":"b","text":"420 °"},{"key":"c","text":"120 °"},{"key":"d","text":"240 °"}]$j$::jsonb, 'engine:AM2.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 3) and not exists (select 1 from questions x where x.body = $j$tan x = √3 এর সাধারণ সমাধানে n = 1 বসালে x এর মান কত ডিগ্রি?$j$ and x.source_note = 'engine:AM2.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$x = nπ + π/3 = 180n° + 60°।
n = 1: x = 240°।

অন্যগুলো কেন নয়:
- **ক:** x = nπ + π/3।
- **খ:** tan এর পর্যায় 180°।
- **গ:** মুখ্য মান +60°।

> sin: nπ + (−1)ⁿα, cos: 2nπ ± α, tan: nπ + α।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$tan x = √3 এর সাধারণ সমাধানে n = 2 বসালে x এর মান কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"780 °"},{"key":"b","text":"300 °"},{"key":"c","text":"420 °"},{"key":"d","text":"240 °"}]$j$::jsonb, 'engine:AM2.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 3) and not exists (select 1 from questions x where x.body = $j$tan x = √3 এর সাধারণ সমাধানে n = 2 বসালে x এর মান কত ডিগ্রি?$j$ and x.source_note = 'engine:AM2.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$x = nπ + π/3 = 180n° + 60°।
n = 2: x = 420°।

অন্যগুলো কেন নয়:
- **ক:** tan এর পর্যায় 180°।
- **খ:** মুখ্য মান +60°।
- **ঘ:** x = nπ + π/3।

> sin: nπ + (−1)ⁿα, cos: 2nπ ± α, tan: nπ + α।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$tan x = √3 এর সাধারণ সমাধানে n = 1 বসালে x এর মান কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"120 °"},{"key":"b","text":"150 °"},{"key":"c","text":"240 °"},{"key":"d","text":"420 °"}]$j$::jsonb, 'engine:AM2.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 3) and not exists (select 1 from questions x where x.body = $j$tan x = √3 এর সাধারণ সমাধানে n = 1 বসালে x এর মান কত ডিগ্রি?$j$ and x.source_note = 'engine:AM2.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$x = nπ + π/3 = 180n° + 60°।
n = 1: x = 240°।

অন্যগুলো কেন নয়:
- **ক:** মুখ্য মান +60°।
- **খ:** x = nπ + π/3।
- **ঘ:** tan এর পর্যায় 180°।

> sin: nπ + (−1)ⁿα, cos: 2nπ ± α, tan: nπ + α।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$tan x = √3 এর সাধারণ সমাধানে n = 3 বসালে x এর মান কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"480 °"},{"key":"b","text":"600 °"},{"key":"c","text":"330 °"},{"key":"d","text":"1140 °"}]$j$::jsonb, 'engine:AM2.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 7, 3) and not exists (select 1 from questions x where x.body = $j$tan x = √3 এর সাধারণ সমাধানে n = 3 বসালে x এর মান কত ডিগ্রি?$j$ and x.source_note = 'engine:AM2.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$x = nπ + π/3 = 180n° + 60°।
n = 3: x = 600°।

অন্যগুলো কেন নয়:
- **ক:** মুখ্য মান +60°।
- **গ:** x = nπ + π/3।
- **ঘ:** tan এর পর্যায় 180°।

> sin: nπ + (−1)ⁿα, cos: 2nπ ± α, tan: nπ + α।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM2.8.2.t001', pg_temp.tid('hmath2', 8, 2), 'template', 4, 'admission', 'bn', $j${"kind":"template","id":"AM2.8.2.t001","topic":2,"level":4,"vars":{"W":{"set":[10,20,50]},"a":{"set":[30,45]},"b":{"set":[60,45]}},"variants":[{"stems":["{W} N ওজনের একটি বস্তু দুটি সুতায় ঝুলছে; সুতা দুটি উল্লম্বের সাথে {a}° ও {b}° কোণ করে। প্রথম সুতার টান কত N?"],"answer":"W*sin(b)/sin(a + b)","format":"r2","positive":true,"distractors":[{"expr":"W*sin(a)/sin(a + b)","why":"লামির উপপাদ্যে বিপরীত কোণের সাইন।"},{"expr":"W*cos(a)","why":"সাম্যের দুই সমীকরণ একসাথে লাগবে।"},{"expr":"W/2","why":"কোণ ভিন্ন হলে টান সমান নয়।"}],"solution":["লামি: T₁/sin(180° − {b}°) = W/sin({a}° + {b}°)।","T₁ = {W}·sin{b}°/sin{=a+b|int}° ≈ {=W*sin(b)/sin(a + b)|r2} N।"],"unit":"N"}],"concept":["তিনটি বল সাম্যে: প্রতিটি বল ÷ অপর দুটির মধ্যবর্তী কোণের সাইন = ধ্রুবক।"],"constraints":["a != b"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 N ওজনের একটি বস্তু দুটি সুতায় ঝুলছে; সুতা দুটি উল্লম্বের সাথে 30° ও 45° কোণ করে। প্রথম সুতার টান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"10.35 N"},{"key":"b","text":"17.32 N"},{"key":"c","text":"14.64 N"},{"key":"d","text":"10 N"}]$j$::jsonb, 'engine:AM2.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 2) and not exists (select 1 from questions x where x.body = $j$20 N ওজনের একটি বস্তু দুটি সুতায় ঝুলছে; সুতা দুটি উল্লম্বের সাথে 30° ও 45° কোণ করে। প্রথম সুতার টান কত N?$j$ and x.source_note = 'engine:AM2.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$লামি: T₁/sin(180° − 45°) = W/sin(30° + 45°)।
T₁ = 20·sin45°/sin75° ≈ 14.64 N।

অন্যগুলো কেন নয়:
- **ক:** লামির উপপাদ্যে বিপরীত কোণের সাইন।
- **খ:** সাম্যের দুই সমীকরণ একসাথে লাগবে।
- **ঘ:** কোণ ভিন্ন হলে টান সমান নয়।

> তিনটি বল সাম্যে: প্রতিটি বল ÷ অপর দুটির মধ্যবর্তী কোণের সাইন = ধ্রুবক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 N ওজনের একটি বস্তু দুটি সুতায় ঝুলছে; সুতা দুটি উল্লম্বের সাথে 45° ও 60° কোণ করে। প্রথম সুতার টান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"17.93 N"},{"key":"b","text":"14.64 N"},{"key":"c","text":"10 N"},{"key":"d","text":"14.14 N"}]$j$::jsonb, 'engine:AM2.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 2) and not exists (select 1 from questions x where x.body = $j$20 N ওজনের একটি বস্তু দুটি সুতায় ঝুলছে; সুতা দুটি উল্লম্বের সাথে 45° ও 60° কোণ করে। প্রথম সুতার টান কত N?$j$ and x.source_note = 'engine:AM2.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$লামি: T₁/sin(180° − 60°) = W/sin(45° + 60°)।
T₁ = 20·sin60°/sin105° ≈ 17.93 N।

অন্যগুলো কেন নয়:
- **খ:** লামির উপপাদ্যে বিপরীত কোণের সাইন।
- **গ:** কোণ ভিন্ন হলে টান সমান নয়।
- **ঘ:** সাম্যের দুই সমীকরণ একসাথে লাগবে।

> তিনটি বল সাম্যে: প্রতিটি বল ÷ অপর দুটির মধ্যবর্তী কোণের সাইন = ধ্রুবক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 N ওজনের একটি বস্তু দুটি সুতায় ঝুলছে; সুতা দুটি উল্লম্বের সাথে 45° ও 60° কোণ করে। প্রথম সুতার টান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"7.07 N"},{"key":"b","text":"5 N"},{"key":"c","text":"7.32 N"},{"key":"d","text":"8.97 N"}]$j$::jsonb, 'engine:AM2.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 2) and not exists (select 1 from questions x where x.body = $j$10 N ওজনের একটি বস্তু দুটি সুতায় ঝুলছে; সুতা দুটি উল্লম্বের সাথে 45° ও 60° কোণ করে। প্রথম সুতার টান কত N?$j$ and x.source_note = 'engine:AM2.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$লামি: T₁/sin(180° − 60°) = W/sin(45° + 60°)।
T₁ = 10·sin60°/sin105° ≈ 8.97 N।

অন্যগুলো কেন নয়:
- **ক:** সাম্যের দুই সমীকরণ একসাথে লাগবে।
- **খ:** কোণ ভিন্ন হলে টান সমান নয়।
- **গ:** লামির উপপাদ্যে বিপরীত কোণের সাইন।

> তিনটি বল সাম্যে: প্রতিটি বল ÷ অপর দুটির মধ্যবর্তী কোণের সাইন = ধ্রুবক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 N ওজনের একটি বস্তু দুটি সুতায় ঝুলছে; সুতা দুটি উল্লম্বের সাথে 30° ও 45° কোণ করে। প্রথম সুতার টান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"43.3 N"},{"key":"b","text":"25 N"},{"key":"c","text":"36.6 N"},{"key":"d","text":"25.88 N"}]$j$::jsonb, 'engine:AM2.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 2) and not exists (select 1 from questions x where x.body = $j$50 N ওজনের একটি বস্তু দুটি সুতায় ঝুলছে; সুতা দুটি উল্লম্বের সাথে 30° ও 45° কোণ করে। প্রথম সুতার টান কত N?$j$ and x.source_note = 'engine:AM2.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$লামি: T₁/sin(180° − 45°) = W/sin(30° + 45°)।
T₁ = 50·sin45°/sin75° ≈ 36.6 N।

অন্যগুলো কেন নয়:
- **ক:** সাম্যের দুই সমীকরণ একসাথে লাগবে।
- **খ:** কোণ ভিন্ন হলে টান সমান নয়।
- **ঘ:** লামির উপপাদ্যে বিপরীত কোণের সাইন।

> তিনটি বল সাম্যে: প্রতিটি বল ÷ অপর দুটির মধ্যবর্তী কোণের সাইন = ধ্রুবক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 N ওজনের একটি বস্তু দুটি সুতায় ঝুলছে; সুতা দুটি উল্লম্বের সাথে 45° ও 60° কোণ করে। প্রথম সুতার টান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"35.36 N"},{"key":"b","text":"25 N"},{"key":"c","text":"44.83 N"},{"key":"d","text":"36.6 N"}]$j$::jsonb, 'engine:AM2.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 2) and not exists (select 1 from questions x where x.body = $j$50 N ওজনের একটি বস্তু দুটি সুতায় ঝুলছে; সুতা দুটি উল্লম্বের সাথে 45° ও 60° কোণ করে। প্রথম সুতার টান কত N?$j$ and x.source_note = 'engine:AM2.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$লামি: T₁/sin(180° − 60°) = W/sin(45° + 60°)।
T₁ = 50·sin60°/sin105° ≈ 44.83 N।

অন্যগুলো কেন নয়:
- **ক:** সাম্যের দুই সমীকরণ একসাথে লাগবে।
- **খ:** কোণ ভিন্ন হলে টান সমান নয়।
- **ঘ:** লামির উপপাদ্যে বিপরীত কোণের সাইন।

> তিনটি বল সাম্যে: প্রতিটি বল ÷ অপর দুটির মধ্যবর্তী কোণের সাইন = ধ্রুবক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 N ওজনের একটি বস্তু দুটি সুতায় ঝুলছে; সুতা দুটি উল্লম্বের সাথে 30° ও 60° কোণ করে। প্রথম সুতার টান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"17.32 N"},{"key":"b","text":"5 N"},{"key":"c","text":"4.33 N"},{"key":"d","text":"8.66 N"}]$j$::jsonb, 'engine:AM2.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 2) and not exists (select 1 from questions x where x.body = $j$10 N ওজনের একটি বস্তু দুটি সুতায় ঝুলছে; সুতা দুটি উল্লম্বের সাথে 30° ও 60° কোণ করে। প্রথম সুতার টান কত N?$j$ and x.source_note = 'engine:AM2.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$লামি: T₁/sin(180° − 60°) = W/sin(30° + 60°)।
T₁ = 10·sin60°/sin90° ≈ 8.66 N।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** লামির উপপাদ্যে বিপরীত কোণের সাইন।
- **গ:** A common slip value — recheck each step.

> তিনটি বল সাম্যে: প্রতিটি বল ÷ অপর দুটির মধ্যবর্তী কোণের সাইন = ধ্রুবক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 N ওজনের একটি বস্তু দুটি সুতায় ঝুলছে; সুতা দুটি উল্লম্বের সাথে 30° ও 60° কোণ করে। প্রথম সুতার টান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"17.32 N"},{"key":"b","text":"34.64 N"},{"key":"c","text":"10 N"},{"key":"d","text":"8.66 N"}]$j$::jsonb, 'engine:AM2.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 2) and not exists (select 1 from questions x where x.body = $j$20 N ওজনের একটি বস্তু দুটি সুতায় ঝুলছে; সুতা দুটি উল্লম্বের সাথে 30° ও 60° কোণ করে। প্রথম সুতার টান কত N?$j$ and x.source_note = 'engine:AM2.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$লামি: T₁/sin(180° − 60°) = W/sin(30° + 60°)।
T₁ = 20·sin60°/sin90° ≈ 17.32 N।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** লামির উপপাদ্যে বিপরীত কোণের সাইন।
- **ঘ:** A common slip value — recheck each step.

> তিনটি বল সাম্যে: প্রতিটি বল ÷ অপর দুটির মধ্যবর্তী কোণের সাইন = ধ্রুবক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 N ওজনের একটি বস্তু দুটি সুতায় ঝুলছে; সুতা দুটি উল্লম্বের সাথে 30° ও 45° কোণ করে। প্রথম সুতার টান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"36.6 N"},{"key":"b","text":"25.88 N"},{"key":"c","text":"25 N"},{"key":"d","text":"43.3 N"}]$j$::jsonb, 'engine:AM2.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 2) and not exists (select 1 from questions x where x.body = $j$50 N ওজনের একটি বস্তু দুটি সুতায় ঝুলছে; সুতা দুটি উল্লম্বের সাথে 30° ও 45° কোণ করে। প্রথম সুতার টান কত N?$j$ and x.source_note = 'engine:AM2.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$লামি: T₁/sin(180° − 45°) = W/sin(30° + 45°)।
T₁ = 50·sin45°/sin75° ≈ 36.6 N।

অন্যগুলো কেন নয়:
- **খ:** লামির উপপাদ্যে বিপরীত কোণের সাইন।
- **গ:** কোণ ভিন্ন হলে টান সমান নয়।
- **ঘ:** সাম্যের দুই সমীকরণ একসাথে লাগবে।

> তিনটি বল সাম্যে: প্রতিটি বল ÷ অপর দুটির মধ্যবর্তী কোণের সাইন = ধ্রুবক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 N ওজনের একটি বস্তু দুটি সুতায় ঝুলছে; সুতা দুটি উল্লম্বের সাথে 45° ও 60° কোণ করে। প্রথম সুতার টান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"5 N"},{"key":"b","text":"7.32 N"},{"key":"c","text":"8.97 N"},{"key":"d","text":"7.07 N"}]$j$::jsonb, 'engine:AM2.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 2) and not exists (select 1 from questions x where x.body = $j$10 N ওজনের একটি বস্তু দুটি সুতায় ঝুলছে; সুতা দুটি উল্লম্বের সাথে 45° ও 60° কোণ করে। প্রথম সুতার টান কত N?$j$ and x.source_note = 'engine:AM2.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$লামি: T₁/sin(180° − 60°) = W/sin(45° + 60°)।
T₁ = 10·sin60°/sin105° ≈ 8.97 N।

অন্যগুলো কেন নয়:
- **ক:** কোণ ভিন্ন হলে টান সমান নয়।
- **খ:** লামির উপপাদ্যে বিপরীত কোণের সাইন।
- **ঘ:** সাম্যের দুই সমীকরণ একসাথে লাগবে।

> তিনটি বল সাম্যে: প্রতিটি বল ÷ অপর দুটির মধ্যবর্তী কোণের সাইন = ধ্রুবক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 N ওজনের একটি বস্তু দুটি সুতায় ঝুলছে; সুতা দুটি উল্লম্বের সাথে 30° ও 45° কোণ করে। প্রথম সুতার টান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"5.18 N"},{"key":"b","text":"7.32 N"},{"key":"c","text":"8.66 N"},{"key":"d","text":"5 N"}]$j$::jsonb, 'engine:AM2.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 2) and not exists (select 1 from questions x where x.body = $j$10 N ওজনের একটি বস্তু দুটি সুতায় ঝুলছে; সুতা দুটি উল্লম্বের সাথে 30° ও 45° কোণ করে। প্রথম সুতার টান কত N?$j$ and x.source_note = 'engine:AM2.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$লামি: T₁/sin(180° − 45°) = W/sin(30° + 45°)।
T₁ = 10·sin45°/sin75° ≈ 7.32 N।

অন্যগুলো কেন নয়:
- **ক:** লামির উপপাদ্যে বিপরীত কোণের সাইন।
- **গ:** সাম্যের দুই সমীকরণ একসাথে লাগবে।
- **ঘ:** কোণ ভিন্ন হলে টান সমান নয়।

> তিনটি বল সাম্যে: প্রতিটি বল ÷ অপর দুটির মধ্যবর্তী কোণের সাইন = ধ্রুবক।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM2.8.3.t001', pg_temp.tid('hmath2', 8, 3), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM2.8.3.t001","topic":3,"level":3,"vars":{"P":{"set":[3,5,8]},"Q":{"set":[2,4,7]},"d":{"set":[10,20,30]}},"variants":[{"stems":["একটি দণ্ডের A ও B বিন্দুতে {P} N ও {Q} N সমমুখী সমান্তরাল বল কাজ করছে; AB = {d} cm। লব্ধি A থেকে কত cm দূরে ক্রিয়া করে?"],"answer":"Q*d/(P + Q)","format":"r2","positive":true,"distractors":[{"expr":"P*d/(P + Q)","why":"লব্ধি বড় বলের কাছে — A থেকে দূরত্ব Q·d/(P + Q)।"},{"expr":"d/2","why":"বল অসমান।"},{"expr":"Q*d/(P - Q)","why":"সমমুখী — যোগফল দিয়ে ভাগ।"}],"solution":["P·x = Q·(d − x) → x = Qd/(P + Q)।","= {Q}×{d}/{=P+Q|int} ≈ {=Q*d/(P + Q)|r2} cm।"],"unit":"cm"}],"concept":["সমমুখী সমান্তরাল বলের লব্ধি দুটির মাঝে, বড়টির কাছে।"],"constraints":["P != Q"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দণ্ডের A ও B বিন্দুতে 3 N ও 4 N সমমুখী সমান্তরাল বল কাজ করছে; AB = 10 cm। লব্ধি A থেকে কত cm দূরে ক্রিয়া করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"11.43 cm"},{"key":"b","text":"5.71 cm"},{"key":"c","text":"4.29 cm"},{"key":"d","text":"5 cm"}]$j$::jsonb, 'engine:AM2.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি দণ্ডের A ও B বিন্দুতে 3 N ও 4 N সমমুখী সমান্তরাল বল কাজ করছে; AB = 10 cm। লব্ধি A থেকে কত cm দূরে ক্রিয়া করে?$j$ and x.source_note = 'engine:AM2.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P·x = Q·(d − x) → x = Qd/(P + Q)।
= 4×10/7 ≈ 5.71 cm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** লব্ধি বড় বলের কাছে — A থেকে দূরত্ব Q·d/(P + Q)।
- **ঘ:** বল অসমান।

> সমমুখী সমান্তরাল বলের লব্ধি দুটির মাঝে, বড়টির কাছে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দণ্ডের A ও B বিন্দুতে 8 N ও 7 N সমমুখী সমান্তরাল বল কাজ করছে; AB = 10 cm। লব্ধি A থেকে কত cm দূরে ক্রিয়া করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5.33 cm"},{"key":"b","text":"5 cm"},{"key":"c","text":"70 cm"},{"key":"d","text":"4.67 cm"}]$j$::jsonb, 'engine:AM2.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি দণ্ডের A ও B বিন্দুতে 8 N ও 7 N সমমুখী সমান্তরাল বল কাজ করছে; AB = 10 cm। লব্ধি A থেকে কত cm দূরে ক্রিয়া করে?$j$ and x.source_note = 'engine:AM2.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P·x = Q·(d − x) → x = Qd/(P + Q)।
= 7×10/15 ≈ 4.67 cm।

অন্যগুলো কেন নয়:
- **ক:** লব্ধি বড় বলের কাছে — A থেকে দূরত্ব Q·d/(P + Q)।
- **খ:** বল অসমান।
- **গ:** সমমুখী — যোগফল দিয়ে ভাগ।

> সমমুখী সমান্তরাল বলের লব্ধি দুটির মাঝে, বড়টির কাছে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দণ্ডের A ও B বিন্দুতে 5 N ও 7 N সমমুখী সমান্তরাল বল কাজ করছে; AB = 10 cm। লব্ধি A থেকে কত cm দূরে ক্রিয়া করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5 cm"},{"key":"b","text":"5.83 cm"},{"key":"c","text":"11.67 cm"},{"key":"d","text":"4.17 cm"}]$j$::jsonb, 'engine:AM2.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি দণ্ডের A ও B বিন্দুতে 5 N ও 7 N সমমুখী সমান্তরাল বল কাজ করছে; AB = 10 cm। লব্ধি A থেকে কত cm দূরে ক্রিয়া করে?$j$ and x.source_note = 'engine:AM2.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P·x = Q·(d − x) → x = Qd/(P + Q)।
= 7×10/12 ≈ 5.83 cm।

অন্যগুলো কেন নয়:
- **ক:** বল অসমান।
- **গ:** A common slip value — recheck each step.
- **ঘ:** লব্ধি বড় বলের কাছে — A থেকে দূরত্ব Q·d/(P + Q)।

> সমমুখী সমান্তরাল বলের লব্ধি দুটির মাঝে, বড়টির কাছে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দণ্ডের A ও B বিন্দুতে 8 N ও 4 N সমমুখী সমান্তরাল বল কাজ করছে; AB = 10 cm। লব্ধি A থেকে কত cm দূরে ক্রিয়া করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10 cm"},{"key":"b","text":"6.67 cm"},{"key":"c","text":"5 cm"},{"key":"d","text":"3.33 cm"}]$j$::jsonb, 'engine:AM2.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি দণ্ডের A ও B বিন্দুতে 8 N ও 4 N সমমুখী সমান্তরাল বল কাজ করছে; AB = 10 cm। লব্ধি A থেকে কত cm দূরে ক্রিয়া করে?$j$ and x.source_note = 'engine:AM2.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P·x = Q·(d − x) → x = Qd/(P + Q)।
= 4×10/12 ≈ 3.33 cm।

অন্যগুলো কেন নয়:
- **ক:** সমমুখী — যোগফল দিয়ে ভাগ।
- **খ:** লব্ধি বড় বলের কাছে — A থেকে দূরত্ব Q·d/(P + Q)।
- **গ:** বল অসমান।

> সমমুখী সমান্তরাল বলের লব্ধি দুটির মাঝে, বড়টির কাছে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দণ্ডের A ও B বিন্দুতে 5 N ও 2 N সমমুখী সমান্তরাল বল কাজ করছে; AB = 10 cm। লব্ধি A থেকে কত cm দূরে ক্রিয়া করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.86 cm"},{"key":"b","text":"6.67 cm"},{"key":"c","text":"7.14 cm"},{"key":"d","text":"5 cm"}]$j$::jsonb, 'engine:AM2.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি দণ্ডের A ও B বিন্দুতে 5 N ও 2 N সমমুখী সমান্তরাল বল কাজ করছে; AB = 10 cm। লব্ধি A থেকে কত cm দূরে ক্রিয়া করে?$j$ and x.source_note = 'engine:AM2.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P·x = Q·(d − x) → x = Qd/(P + Q)।
= 2×10/7 ≈ 2.86 cm।

অন্যগুলো কেন নয়:
- **খ:** সমমুখী — যোগফল দিয়ে ভাগ।
- **গ:** লব্ধি বড় বলের কাছে — A থেকে দূরত্ব Q·d/(P + Q)।
- **ঘ:** বল অসমান।

> সমমুখী সমান্তরাল বলের লব্ধি দুটির মাঝে, বড়টির কাছে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দণ্ডের A ও B বিন্দুতে 8 N ও 7 N সমমুখী সমান্তরাল বল কাজ করছে; AB = 30 cm। লব্ধি A থেকে কত cm দূরে ক্রিয়া করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"15 cm"},{"key":"b","text":"210 cm"},{"key":"c","text":"16 cm"},{"key":"d","text":"14 cm"}]$j$::jsonb, 'engine:AM2.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি দণ্ডের A ও B বিন্দুতে 8 N ও 7 N সমমুখী সমান্তরাল বল কাজ করছে; AB = 30 cm। লব্ধি A থেকে কত cm দূরে ক্রিয়া করে?$j$ and x.source_note = 'engine:AM2.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P·x = Q·(d − x) → x = Qd/(P + Q)।
= 7×30/15 ≈ 14 cm।

অন্যগুলো কেন নয়:
- **ক:** বল অসমান।
- **খ:** সমমুখী — যোগফল দিয়ে ভাগ।
- **গ:** লব্ধি বড় বলের কাছে — A থেকে দূরত্ব Q·d/(P + Q)।

> সমমুখী সমান্তরাল বলের লব্ধি দুটির মাঝে, বড়টির কাছে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দণ্ডের A ও B বিন্দুতে 8 N ও 4 N সমমুখী সমান্তরাল বল কাজ করছে; AB = 30 cm। লব্ধি A থেকে কত cm দূরে ক্রিয়া করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"20 cm"},{"key":"b","text":"10 cm"},{"key":"c","text":"30 cm"},{"key":"d","text":"15 cm"}]$j$::jsonb, 'engine:AM2.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি দণ্ডের A ও B বিন্দুতে 8 N ও 4 N সমমুখী সমান্তরাল বল কাজ করছে; AB = 30 cm। লব্ধি A থেকে কত cm দূরে ক্রিয়া করে?$j$ and x.source_note = 'engine:AM2.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P·x = Q·(d − x) → x = Qd/(P + Q)।
= 4×30/12 ≈ 10 cm।

অন্যগুলো কেন নয়:
- **ক:** লব্ধি বড় বলের কাছে — A থেকে দূরত্ব Q·d/(P + Q)।
- **গ:** সমমুখী — যোগফল দিয়ে ভাগ।
- **ঘ:** বল অসমান।

> সমমুখী সমান্তরাল বলের লব্ধি দুটির মাঝে, বড়টির কাছে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দণ্ডের A ও B বিন্দুতে 3 N ও 2 N সমমুখী সমান্তরাল বল কাজ করছে; AB = 20 cm। লব্ধি A থেকে কত cm দূরে ক্রিয়া করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"40 cm"},{"key":"b","text":"10 cm"},{"key":"c","text":"8 cm"},{"key":"d","text":"12 cm"}]$j$::jsonb, 'engine:AM2.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি দণ্ডের A ও B বিন্দুতে 3 N ও 2 N সমমুখী সমান্তরাল বল কাজ করছে; AB = 20 cm। লব্ধি A থেকে কত cm দূরে ক্রিয়া করে?$j$ and x.source_note = 'engine:AM2.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P·x = Q·(d − x) → x = Qd/(P + Q)।
= 2×20/5 ≈ 8 cm।

অন্যগুলো কেন নয়:
- **ক:** সমমুখী — যোগফল দিয়ে ভাগ।
- **খ:** বল অসমান।
- **ঘ:** লব্ধি বড় বলের কাছে — A থেকে দূরত্ব Q·d/(P + Q)।

> সমমুখী সমান্তরাল বলের লব্ধি দুটির মাঝে, বড়টির কাছে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দণ্ডের A ও B বিন্দুতে 8 N ও 2 N সমমুখী সমান্তরাল বল কাজ করছে; AB = 30 cm। লব্ধি A থেকে কত cm দূরে ক্রিয়া করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10 cm"},{"key":"b","text":"15 cm"},{"key":"c","text":"6 cm"},{"key":"d","text":"24 cm"}]$j$::jsonb, 'engine:AM2.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি দণ্ডের A ও B বিন্দুতে 8 N ও 2 N সমমুখী সমান্তরাল বল কাজ করছে; AB = 30 cm। লব্ধি A থেকে কত cm দূরে ক্রিয়া করে?$j$ and x.source_note = 'engine:AM2.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P·x = Q·(d − x) → x = Qd/(P + Q)।
= 2×30/10 ≈ 6 cm।

অন্যগুলো কেন নয়:
- **ক:** সমমুখী — যোগফল দিয়ে ভাগ।
- **খ:** বল অসমান।
- **ঘ:** লব্ধি বড় বলের কাছে — A থেকে দূরত্ব Q·d/(P + Q)।

> সমমুখী সমান্তরাল বলের লব্ধি দুটির মাঝে, বড়টির কাছে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দণ্ডের A ও B বিন্দুতে 3 N ও 7 N সমমুখী সমান্তরাল বল কাজ করছে; AB = 10 cm। লব্ধি A থেকে কত cm দূরে ক্রিয়া করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5 cm"},{"key":"b","text":"7 cm"},{"key":"c","text":"14 cm"},{"key":"d","text":"3 cm"}]$j$::jsonb, 'engine:AM2.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি দণ্ডের A ও B বিন্দুতে 3 N ও 7 N সমমুখী সমান্তরাল বল কাজ করছে; AB = 10 cm। লব্ধি A থেকে কত cm দূরে ক্রিয়া করে?$j$ and x.source_note = 'engine:AM2.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P·x = Q·(d − x) → x = Qd/(P + Q)।
= 7×10/10 ≈ 7 cm।

অন্যগুলো কেন নয়:
- **ক:** বল অসমান।
- **গ:** A common slip value — recheck each step.
- **ঘ:** লব্ধি বড় বলের কাছে — A থেকে দূরত্ব Q·d/(P + Q)।

> সমমুখী সমান্তরাল বলের লব্ধি দুটির মাঝে, বড়টির কাছে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM2.8.1.t001', pg_temp.tid('hmath2', 8, 1), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM2.8.1.t001","topic":1,"level":3,"vars":{"P":{"set":[3,6,8]},"Q":{"set":[5,6,10]},"R":{"set":[7,10,14]}},"variants":[{"stems":["{P} N ও {Q} N দুটি বলের লব্ধি {R} N। বল দুটির মধ্যবর্তী কোণ কত ডিগ্রি?"],"answer":"acos((R*R - P*P - Q*Q)/(2*P*Q))","format":"r1","positive":true,"distractors":[{"expr":"acos((P*P + Q*Q - R*R)/(2*P*Q))","why":"R² = P² + Q² + 2PQcosθ।"},{"expr":"asin((R*R - P*P - Q*Q)/(2*P*Q))","why":"cosθ বের হয়।"},{"expr":"acos((R - P - Q)/(2*P*Q))","why":"বর্গ লাগবে।"}],"solution":["cosθ = (R² − P² − Q²)/(2PQ) = ({=R*R - P*P - Q*Q|int})/{=2*P*Q|int}।","θ ≈ {=acos((R*R - P*P - Q*Q)/(2*P*Q))|r1}°।"],"unit":"°"}],"concept":["লব্ধি |P − Q| থেকে P + Q এর মধ্যে থাকে।"],"constraints":["R < P + Q","R > abs(P - Q)","R*R != P*P + Q*Q"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$8 N ও 5 N দুটি বলের লব্ধি 7 N। বল দুটির মধ্যবর্তী কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"60 °"},{"key":"b","text":"240 °"},{"key":"c","text":"94.3 °"},{"key":"d","text":"120 °"}]$j$::jsonb, 'engine:AM2.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$8 N ও 5 N দুটি বলের লব্ধি 7 N। বল দুটির মধ্যবর্তী কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AM2.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$cosθ = (R² − P² − Q²)/(2PQ) = (−40)/80।
θ ≈ 120°।

অন্যগুলো কেন নয়:
- **ক:** R² = P² + Q² + 2PQcosθ।
- **খ:** A common slip value — recheck each step.
- **গ:** বর্গ লাগবে।

> লব্ধি |P − Q| থেকে P + Q এর মধ্যে থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$8 N ও 5 N দুটি বলের লব্ধি 10 N। বল দুটির মধ্যবর্তী কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"92.1 °"},{"key":"b","text":"97.9 °"},{"key":"c","text":"82.1 °"},{"key":"d","text":"7.9 °"}]$j$::jsonb, 'engine:AM2.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$8 N ও 5 N দুটি বলের লব্ধি 10 N। বল দুটির মধ্যবর্তী কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AM2.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$cosθ = (R² − P² − Q²)/(2PQ) = (11)/80।
θ ≈ 82.1°।

অন্যগুলো কেন নয়:
- **ক:** বর্গ লাগবে।
- **খ:** R² = P² + Q² + 2PQcosθ।
- **ঘ:** cosθ বের হয়।

> লব্ধি |P − Q| থেকে P + Q এর মধ্যে থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 N ও 10 N দুটি বলের লব্ধি 14 N। বল দুটির মধ্যবর্তী কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"60 °"},{"key":"b","text":"91 °"},{"key":"c","text":"120 °"},{"key":"d","text":"30 °"}]$j$::jsonb, 'engine:AM2.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$6 N ও 10 N দুটি বলের লব্ধি 14 N। বল দুটির মধ্যবর্তী কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AM2.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$cosθ = (R² − P² − Q²)/(2PQ) = (60)/120।
θ ≈ 60°।

অন্যগুলো কেন নয়:
- **খ:** বর্গ লাগবে।
- **গ:** R² = P² + Q² + 2PQcosθ।
- **ঘ:** cosθ বের হয়।

> লব্ধি |P − Q| থেকে P + Q এর মধ্যে থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$8 N ও 5 N দুটি বলের লব্ধি 10 N। বল দুটির মধ্যবর্তী কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"97.9 °"},{"key":"b","text":"7.9 °"},{"key":"c","text":"82.1 °"},{"key":"d","text":"92.1 °"}]$j$::jsonb, 'engine:AM2.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$8 N ও 5 N দুটি বলের লব্ধি 10 N। বল দুটির মধ্যবর্তী কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AM2.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$cosθ = (R² − P² − Q²)/(2PQ) = (11)/80।
θ ≈ 82.1°।

অন্যগুলো কেন নয়:
- **ক:** R² = P² + Q² + 2PQcosθ।
- **খ:** cosθ বের হয়।
- **ঘ:** বর্গ লাগবে।

> লব্ধি |P − Q| থেকে P + Q এর মধ্যে থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 N ও 10 N দুটি বলের লব্ধি 7 N। বল দুটির মধ্যবর্তী কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"272.9 °"},{"key":"b","text":"136.5 °"},{"key":"c","text":"94.3 °"},{"key":"d","text":"43.5 °"}]$j$::jsonb, 'engine:AM2.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$6 N ও 10 N দুটি বলের লব্ধি 7 N। বল দুটির মধ্যবর্তী কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AM2.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$cosθ = (R² − P² − Q²)/(2PQ) = (−87)/120।
θ ≈ 136.5°।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** বর্গ লাগবে।
- **ঘ:** R² = P² + Q² + 2PQcosθ।

> লব্ধি |P − Q| থেকে P + Q এর মধ্যে থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$8 N ও 5 N দুটি বলের লব্ধি 7 N। বল দুটির মধ্যবর্তী কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"60 °"},{"key":"b","text":"120 °"},{"key":"c","text":"94.3 °"},{"key":"d","text":"240 °"}]$j$::jsonb, 'engine:AM2.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$8 N ও 5 N দুটি বলের লব্ধি 7 N। বল দুটির মধ্যবর্তী কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AM2.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$cosθ = (R² − P² − Q²)/(2PQ) = (−40)/80।
θ ≈ 120°।

অন্যগুলো কেন নয়:
- **ক:** R² = P² + Q² + 2PQcosθ।
- **গ:** বর্গ লাগবে।
- **ঘ:** A common slip value — recheck each step.

> লব্ধি |P − Q| থেকে P + Q এর মধ্যে থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$8 N ও 10 N দুটি বলের লব্ধি 7 N। বল দুটির মধ্যবর্তী কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"271.9 °"},{"key":"b","text":"93.9 °"},{"key":"c","text":"44 °"},{"key":"d","text":"136 °"}]$j$::jsonb, 'engine:AM2.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$8 N ও 10 N দুটি বলের লব্ধি 7 N। বল দুটির মধ্যবর্তী কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AM2.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$cosθ = (R² − P² − Q²)/(2PQ) = (−115)/160।
θ ≈ 136°।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** বর্গ লাগবে।
- **গ:** R² = P² + Q² + 2PQcosθ।

> লব্ধি |P − Q| থেকে P + Q এর মধ্যে থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$8 N ও 10 N দুটি বলের লব্ধি 10 N। বল দুটির মধ্যবর্তী কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"113.6 °"},{"key":"b","text":"66.4 °"},{"key":"c","text":"227.2 °"},{"key":"d","text":"92.9 °"}]$j$::jsonb, 'engine:AM2.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$8 N ও 10 N দুটি বলের লব্ধি 10 N। বল দুটির মধ্যবর্তী কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AM2.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$cosθ = (R² − P² − Q²)/(2PQ) = (−64)/160।
θ ≈ 113.6°।

অন্যগুলো কেন নয়:
- **খ:** R² = P² + Q² + 2PQcosθ।
- **গ:** A common slip value — recheck each step.
- **ঘ:** বর্গ লাগবে।

> লব্ধি |P − Q| থেকে P + Q এর মধ্যে থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$8 N ও 5 N দুটি বলের লব্ধি 7 N। বল দুটির মধ্যবর্তী কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"240 °"},{"key":"b","text":"60 °"},{"key":"c","text":"120 °"},{"key":"d","text":"94.3 °"}]$j$::jsonb, 'engine:AM2.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$8 N ও 5 N দুটি বলের লব্ধি 7 N। বল দুটির মধ্যবর্তী কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AM2.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$cosθ = (R² − P² − Q²)/(2PQ) = (−40)/80।
θ ≈ 120°।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** R² = P² + Q² + 2PQcosθ।
- **ঘ:** বর্গ লাগবে।

> লব্ধি |P − Q| থেকে P + Q এর মধ্যে থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$8 N ও 5 N দুটি বলের লব্ধি 7 N। বল দুটির মধ্যবর্তী কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"120 °"},{"key":"b","text":"240 °"},{"key":"c","text":"60 °"},{"key":"d","text":"94.3 °"}]$j$::jsonb, 'engine:AM2.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$8 N ও 5 N দুটি বলের লব্ধি 7 N। বল দুটির মধ্যবর্তী কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AM2.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$cosθ = (R² − P² − Q²)/(2PQ) = (−40)/80।
θ ≈ 120°।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** R² = P² + Q² + 2PQcosθ।
- **ঘ:** বর্গ লাগবে।

> লব্ধি |P − Q| থেকে P + Q এর মধ্যে থাকে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM2.8.4.q001', pg_temp.tid('hmath2', 8, 4), 'theory', 3, 'admission', 'bn', $j${"kind":"theory","id":"AM2.8.4.q001","topic":4,"level":3,"stems":["দ্বন্দ্ব সম্পর্কে কোনটি সঠিক?"],"options":["দ্বন্দ্বের লব্ধি বল শূন্য, কিন্তু এটি ঘূর্ণন সৃষ্টি করে","দ্বন্দ্বকে একটি একক বল দিয়ে সাম্যে আনা যায়","দ্বন্দ্বের ভ্রামক বিন্দুর অবস্থানের উপর নির্ভর করে","দ্বন্দ্বের বল দুটি একই রেখায় ক্রিয়া করে"],"answer":0,"why_wrong":{"1":"দ্বন্দ্বকে সাম্যে আনতে বিপরীত দ্বন্দ্ব লাগে।","2":"দ্বন্দ্বের ভ্রামক যেকোনো বিন্দুর সাপেক্ষে একই।","3":"বল দুটি ভিন্ন রেখায় — সমান্তরাল।"},"explanation":["সমান, বিপরীত ও অসমরৈখিক দুটি সমান্তরাল বল = দ্বন্দ্ব; ভ্রামক = বল × বাহু।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বন্দ্ব সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"দ্বন্দ্বের লব্ধি বল শূন্য, কিন্তু এটি ঘূর্ণন সৃষ্টি করে"},{"key":"b","text":"দ্বন্দ্বের ভ্রামক বিন্দুর অবস্থানের উপর নির্ভর করে"},{"key":"c","text":"দ্বন্দ্বের বল দুটি একই রেখায় ক্রিয়া করে"},{"key":"d","text":"দ্বন্দ্বকে একটি একক বল দিয়ে সাম্যে আনা যায়"}]$j$::jsonb, 'engine:AM2.8.4.q001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 4) and not exists (select 1 from questions x where x.body = $j$দ্বন্দ্ব সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:AM2.8.4.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সমান, বিপরীত ও অসমরৈখিক দুটি সমান্তরাল বল = দ্বন্দ্ব; ভ্রামক = বল × বাহু।

অন্যগুলো কেন নয়:
- **খ:** দ্বন্দ্বের ভ্রামক যেকোনো বিন্দুর সাপেক্ষে একই।
- **গ:** বল দুটি ভিন্ন রেখায় — সমান্তরাল।
- **ঘ:** দ্বন্দ্বকে সাম্যে আনতে বিপরীত দ্বন্দ্ব লাগে।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM2.9.3.t001', pg_temp.tid('hmath2', 9, 3), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM2.9.3.t001","topic":3,"level":3,"vars":{"u":{"set":[20,30,40,49]},"a":{"set":[30,45,60]}},"variants":[{"stems":["একটি বস্তুকণা {u} m/s বেগে অনুভূমিকের সাথে {a}° কোণে নিক্ষিপ্ত। সর্বোচ্চ উচ্চতায় পৌঁছাতে সময় কত s? (g = 9.8 m/s²)"],"answer":"u*sin(a)/9.8","format":"r2","positive":true,"distractors":[{"expr":"2*u*sin(a)/9.8","why":"এটা মোট উড্ডয়নকাল।"},{"expr":"u*cos(a)/9.8","why":"উল্লম্ব উপাংশ u sinα।"},{"expr":"u/9.8","why":"উল্লম্ব উপাংশ নাও।"}],"solution":["উল্লম্ব বেগ = {u}·sin{a}° ≈ {=u*sin(a)|r2} m/s।","t = u sinα/g ≈ {=u*sin(a)/9.8|r2} s।"],"unit":"s"}],"concept":["উড্ডয়নকাল = 2 × সর্বোচ্চ উচ্চতার সময়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুকণা 30 m/s বেগে অনুভূমিকের সাথে 45° কোণে নিক্ষিপ্ত। সর্বোচ্চ উচ্চতায় পৌঁছাতে সময় কত s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.16 s"},{"key":"b","text":"4.33 s"},{"key":"c","text":"3.06 s"},{"key":"d","text":"1.08 s"}]$j$::jsonb, 'engine:AM2.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুকণা 30 m/s বেগে অনুভূমিকের সাথে 45° কোণে নিক্ষিপ্ত। সর্বোচ্চ উচ্চতায় পৌঁছাতে সময় কত s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AM2.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$উল্লম্ব বেগ = 30·sin45° ≈ 21.21 m/s।
t = u sinα/g ≈ 2.16 s।

অন্যগুলো কেন নয়:
- **খ:** এটা মোট উড্ডয়নকাল।
- **গ:** উল্লম্ব উপাংশ নাও।
- **ঘ:** A common slip value — recheck each step.

> উড্ডয়নকাল = 2 × সর্বোচ্চ উচ্চতার সময়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুকণা 49 m/s বেগে অনুভূমিকের সাথে 60° কোণে নিক্ষিপ্ত। সর্বোচ্চ উচ্চতায় পৌঁছাতে সময় কত s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.5 s"},{"key":"b","text":"5 s"},{"key":"c","text":"8.66 s"},{"key":"d","text":"4.33 s"}]$j$::jsonb, 'engine:AM2.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুকণা 49 m/s বেগে অনুভূমিকের সাথে 60° কোণে নিক্ষিপ্ত। সর্বোচ্চ উচ্চতায় পৌঁছাতে সময় কত s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AM2.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$উল্লম্ব বেগ = 49·sin60° ≈ 42.44 m/s।
t = u sinα/g ≈ 4.33 s।

অন্যগুলো কেন নয়:
- **ক:** উল্লম্ব উপাংশ u sinα।
- **খ:** উল্লম্ব উপাংশ নাও।
- **গ:** এটা মোট উড্ডয়নকাল।

> উড্ডয়নকাল = 2 × সর্বোচ্চ উচ্চতার সময়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুকণা 30 m/s বেগে অনুভূমিকের সাথে 30° কোণে নিক্ষিপ্ত। সর্বোচ্চ উচ্চতায় পৌঁছাতে সময় কত s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.65 s"},{"key":"b","text":"1.53 s"},{"key":"c","text":"0.77 s"},{"key":"d","text":"3.06 s"}]$j$::jsonb, 'engine:AM2.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুকণা 30 m/s বেগে অনুভূমিকের সাথে 30° কোণে নিক্ষিপ্ত। সর্বোচ্চ উচ্চতায় পৌঁছাতে সময় কত s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AM2.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$উল্লম্ব বেগ = 30·sin30° ≈ 15 m/s।
t = u sinα/g ≈ 1.53 s।

অন্যগুলো কেন নয়:
- **ক:** উল্লম্ব উপাংশ u sinα।
- **গ:** A common slip value — recheck each step.
- **ঘ:** এটা মোট উড্ডয়নকাল।

> উড্ডয়নকাল = 2 × সর্বোচ্চ উচ্চতার সময়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুকণা 40 m/s বেগে অনুভূমিকের সাথে 45° কোণে নিক্ষিপ্ত। সর্বোচ্চ উচ্চতায় পৌঁছাতে সময় কত s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.44 s"},{"key":"b","text":"5.77 s"},{"key":"c","text":"4.08 s"},{"key":"d","text":"2.89 s"}]$j$::jsonb, 'engine:AM2.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুকণা 40 m/s বেগে অনুভূমিকের সাথে 45° কোণে নিক্ষিপ্ত। সর্বোচ্চ উচ্চতায় পৌঁছাতে সময় কত s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AM2.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$উল্লম্ব বেগ = 40·sin45° ≈ 28.28 m/s।
t = u sinα/g ≈ 2.89 s।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** এটা মোট উড্ডয়নকাল।
- **গ:** উল্লম্ব উপাংশ নাও।

> উড্ডয়নকাল = 2 × সর্বোচ্চ উচ্চতার সময়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুকণা 20 m/s বেগে অনুভূমিকের সাথে 60° কোণে নিক্ষিপ্ত। সর্বোচ্চ উচ্চতায় পৌঁছাতে সময় কত s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.04 s"},{"key":"b","text":"3.53 s"},{"key":"c","text":"1.02 s"},{"key":"d","text":"1.77 s"}]$j$::jsonb, 'engine:AM2.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুকণা 20 m/s বেগে অনুভূমিকের সাথে 60° কোণে নিক্ষিপ্ত। সর্বোচ্চ উচ্চতায় পৌঁছাতে সময় কত s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AM2.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$উল্লম্ব বেগ = 20·sin60° ≈ 17.32 m/s।
t = u sinα/g ≈ 1.77 s।

অন্যগুলো কেন নয়:
- **ক:** উল্লম্ব উপাংশ নাও।
- **খ:** এটা মোট উড্ডয়নকাল।
- **গ:** উল্লম্ব উপাংশ u sinα।

> উড্ডয়নকাল = 2 × সর্বোচ্চ উচ্চতার সময়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুকণা 30 m/s বেগে অনুভূমিকের সাথে 45° কোণে নিক্ষিপ্ত। সর্বোচ্চ উচ্চতায় পৌঁছাতে সময় কত s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.33 s"},{"key":"b","text":"3.06 s"},{"key":"c","text":"1.08 s"},{"key":"d","text":"2.16 s"}]$j$::jsonb, 'engine:AM2.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুকণা 30 m/s বেগে অনুভূমিকের সাথে 45° কোণে নিক্ষিপ্ত। সর্বোচ্চ উচ্চতায় পৌঁছাতে সময় কত s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AM2.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$উল্লম্ব বেগ = 30·sin45° ≈ 21.21 m/s।
t = u sinα/g ≈ 2.16 s।

অন্যগুলো কেন নয়:
- **ক:** এটা মোট উড্ডয়নকাল।
- **খ:** উল্লম্ব উপাংশ নাও।
- **গ:** A common slip value — recheck each step.

> উড্ডয়নকাল = 2 × সর্বোচ্চ উচ্চতার সময়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুকণা 49 m/s বেগে অনুভূমিকের সাথে 60° কোণে নিক্ষিপ্ত। সর্বোচ্চ উচ্চতায় পৌঁছাতে সময় কত s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.5 s"},{"key":"b","text":"8.66 s"},{"key":"c","text":"5 s"},{"key":"d","text":"4.33 s"}]$j$::jsonb, 'engine:AM2.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুকণা 49 m/s বেগে অনুভূমিকের সাথে 60° কোণে নিক্ষিপ্ত। সর্বোচ্চ উচ্চতায় পৌঁছাতে সময় কত s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AM2.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$উল্লম্ব বেগ = 49·sin60° ≈ 42.44 m/s।
t = u sinα/g ≈ 4.33 s।

অন্যগুলো কেন নয়:
- **ক:** উল্লম্ব উপাংশ u sinα।
- **খ:** এটা মোট উড্ডয়নকাল।
- **গ:** উল্লম্ব উপাংশ নাও।

> উড্ডয়নকাল = 2 × সর্বোচ্চ উচ্চতার সময়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুকণা 40 m/s বেগে অনুভূমিকের সাথে 45° কোণে নিক্ষিপ্ত। সর্বোচ্চ উচ্চতায় পৌঁছাতে সময় কত s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.44 s"},{"key":"b","text":"5.77 s"},{"key":"c","text":"2.89 s"},{"key":"d","text":"4.08 s"}]$j$::jsonb, 'engine:AM2.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুকণা 40 m/s বেগে অনুভূমিকের সাথে 45° কোণে নিক্ষিপ্ত। সর্বোচ্চ উচ্চতায় পৌঁছাতে সময় কত s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AM2.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$উল্লম্ব বেগ = 40·sin45° ≈ 28.28 m/s।
t = u sinα/g ≈ 2.89 s।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** এটা মোট উড্ডয়নকাল।
- **ঘ:** উল্লম্ব উপাংশ নাও।

> উড্ডয়নকাল = 2 × সর্বোচ্চ উচ্চতার সময়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুকণা 30 m/s বেগে অনুভূমিকের সাথে 45° কোণে নিক্ষিপ্ত। সর্বোচ্চ উচ্চতায় পৌঁছাতে সময় কত s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.33 s"},{"key":"b","text":"1.08 s"},{"key":"c","text":"3.06 s"},{"key":"d","text":"2.16 s"}]$j$::jsonb, 'engine:AM2.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুকণা 30 m/s বেগে অনুভূমিকের সাথে 45° কোণে নিক্ষিপ্ত। সর্বোচ্চ উচ্চতায় পৌঁছাতে সময় কত s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AM2.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$উল্লম্ব বেগ = 30·sin45° ≈ 21.21 m/s।
t = u sinα/g ≈ 2.16 s।

অন্যগুলো কেন নয়:
- **ক:** এটা মোট উড্ডয়নকাল।
- **খ:** A common slip value — recheck each step.
- **গ:** উল্লম্ব উপাংশ নাও।

> উড্ডয়নকাল = 2 × সর্বোচ্চ উচ্চতার সময়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুকণা 30 m/s বেগে অনুভূমিকের সাথে 45° কোণে নিক্ষিপ্ত। সর্বোচ্চ উচ্চতায় পৌঁছাতে সময় কত s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.16 s"},{"key":"b","text":"1.08 s"},{"key":"c","text":"4.33 s"},{"key":"d","text":"3.06 s"}]$j$::jsonb, 'engine:AM2.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুকণা 30 m/s বেগে অনুভূমিকের সাথে 45° কোণে নিক্ষিপ্ত। সর্বোচ্চ উচ্চতায় পৌঁছাতে সময় কত s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AM2.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$উল্লম্ব বেগ = 30·sin45° ≈ 21.21 m/s।
t = u sinα/g ≈ 2.16 s।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** এটা মোট উড্ডয়নকাল।
- **ঘ:** উল্লম্ব উপাংশ নাও।

> উড্ডয়নকাল = 2 × সর্বোচ্চ উচ্চতার সময়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM2.9.2.t001', pg_temp.tid('hmath2', 9, 2), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM2.9.2.t001","topic":2,"level":3,"vars":{"u":{"set":[19.6,24.5,29.4,49]}},"variants":[{"stems":["একটি বল খাড়া উপরে {u} m/s বেগে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত m? (g = 9.8 m/s²)"],"answer":"u*u/(2*9.8)","format":"r1","positive":true,"distractors":[{"expr":"u*u/9.8","why":"h = u²/2g।"},{"expr":"u/9.8","why":"এটা সময়।"},{"expr":"u*u/(4*9.8)","why":"সূত্রে 2g।"}],"solution":["v² = u² − 2gh, শীর্ষে v = 0।","h = {u}²/(2×9.8) ≈ {=u*u/(2*9.8)|r1} m।"],"unit":"m"}],"concept":["উঠতে ও নামতে সময় সমান।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বল খাড়া উপরে 29.4 m/s বেগে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3 m"},{"key":"b","text":"44.1 m"},{"key":"c","text":"22 m"},{"key":"d","text":"88.2 m"}]$j$::jsonb, 'engine:AM2.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 2) and not exists (select 1 from questions x where x.body = $j$একটি বল খাড়া উপরে 29.4 m/s বেগে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AM2.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v² = u² − 2gh, শীর্ষে v = 0।
h = 29.4²/(2×9.8) ≈ 44.1 m।

অন্যগুলো কেন নয়:
- **ক:** এটা সময়।
- **গ:** সূত্রে 2g।
- **ঘ:** h = u²/2g।

> উঠতে ও নামতে সময় সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বল খাড়া উপরে 49 m/s বেগে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"122.5 m"},{"key":"b","text":"5 m"},{"key":"c","text":"61.2 m"},{"key":"d","text":"245 m"}]$j$::jsonb, 'engine:AM2.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 2) and not exists (select 1 from questions x where x.body = $j$একটি বল খাড়া উপরে 49 m/s বেগে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AM2.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v² = u² − 2gh, শীর্ষে v = 0।
h = 49²/(2×9.8) ≈ 122.5 m।

অন্যগুলো কেন নয়:
- **খ:** এটা সময়।
- **গ:** সূত্রে 2g।
- **ঘ:** h = u²/2g।

> উঠতে ও নামতে সময় সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বল খাড়া উপরে 24.5 m/s বেগে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"15.3 m"},{"key":"b","text":"61.2 m"},{"key":"c","text":"2.5 m"},{"key":"d","text":"30.6 m"}]$j$::jsonb, 'engine:AM2.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 2) and not exists (select 1 from questions x where x.body = $j$একটি বল খাড়া উপরে 24.5 m/s বেগে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AM2.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v² = u² − 2gh, শীর্ষে v = 0।
h = 24.5²/(2×9.8) ≈ 30.6 m।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে 2g।
- **খ:** h = u²/2g।
- **গ:** এটা সময়।

> উঠতে ও নামতে সময় সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বল খাড়া উপরে 19.6 m/s বেগে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2 m"},{"key":"b","text":"19.6 m"},{"key":"c","text":"9.8 m"},{"key":"d","text":"39.2 m"}]$j$::jsonb, 'engine:AM2.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 2) and not exists (select 1 from questions x where x.body = $j$একটি বল খাড়া উপরে 19.6 m/s বেগে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AM2.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v² = u² − 2gh, শীর্ষে v = 0।
h = 19.6²/(2×9.8) ≈ 19.6 m।

অন্যগুলো কেন নয়:
- **ক:** এটা সময়।
- **গ:** সূত্রে 2g।
- **ঘ:** h = u²/2g।

> উঠতে ও নামতে সময় সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বল খাড়া উপরে 19.6 m/s বেগে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"39.2 m"},{"key":"b","text":"9.8 m"},{"key":"c","text":"2 m"},{"key":"d","text":"19.6 m"}]$j$::jsonb, 'engine:AM2.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 2) and not exists (select 1 from questions x where x.body = $j$একটি বল খাড়া উপরে 19.6 m/s বেগে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AM2.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v² = u² − 2gh, শীর্ষে v = 0।
h = 19.6²/(2×9.8) ≈ 19.6 m।

অন্যগুলো কেন নয়:
- **ক:** h = u²/2g।
- **খ:** সূত্রে 2g।
- **গ:** এটা সময়।

> উঠতে ও নামতে সময় সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বল খাড়া উপরে 29.4 m/s বেগে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3 m"},{"key":"b","text":"88.2 m"},{"key":"c","text":"44.1 m"},{"key":"d","text":"22 m"}]$j$::jsonb, 'engine:AM2.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 2) and not exists (select 1 from questions x where x.body = $j$একটি বল খাড়া উপরে 29.4 m/s বেগে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AM2.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v² = u² − 2gh, শীর্ষে v = 0।
h = 29.4²/(2×9.8) ≈ 44.1 m।

অন্যগুলো কেন নয়:
- **ক:** এটা সময়।
- **খ:** h = u²/2g।
- **ঘ:** সূত্রে 2g।

> উঠতে ও নামতে সময় সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বল খাড়া উপরে 24.5 m/s বেগে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"15.3 m"},{"key":"b","text":"30.6 m"},{"key":"c","text":"61.2 m"},{"key":"d","text":"2.5 m"}]$j$::jsonb, 'engine:AM2.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 2) and not exists (select 1 from questions x where x.body = $j$একটি বল খাড়া উপরে 24.5 m/s বেগে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AM2.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v² = u² − 2gh, শীর্ষে v = 0।
h = 24.5²/(2×9.8) ≈ 30.6 m।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে 2g।
- **গ:** h = u²/2g।
- **ঘ:** এটা সময়।

> উঠতে ও নামতে সময় সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বল খাড়া উপরে 29.4 m/s বেগে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"44.1 m"},{"key":"b","text":"3 m"},{"key":"c","text":"88.2 m"},{"key":"d","text":"22 m"}]$j$::jsonb, 'engine:AM2.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 2) and not exists (select 1 from questions x where x.body = $j$একটি বল খাড়া উপরে 29.4 m/s বেগে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AM2.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v² = u² − 2gh, শীর্ষে v = 0।
h = 29.4²/(2×9.8) ≈ 44.1 m।

অন্যগুলো কেন নয়:
- **খ:** এটা সময়।
- **গ:** h = u²/2g।
- **ঘ:** সূত্রে 2g।

> উঠতে ও নামতে সময় সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বল খাড়া উপরে 29.4 m/s বেগে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3 m"},{"key":"b","text":"44.1 m"},{"key":"c","text":"88.2 m"},{"key":"d","text":"22 m"}]$j$::jsonb, 'engine:AM2.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 2) and not exists (select 1 from questions x where x.body = $j$একটি বল খাড়া উপরে 29.4 m/s বেগে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AM2.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v² = u² − 2gh, শীর্ষে v = 0।
h = 29.4²/(2×9.8) ≈ 44.1 m।

অন্যগুলো কেন নয়:
- **ক:** এটা সময়।
- **গ:** h = u²/2g।
- **ঘ:** সূত্রে 2g।

> উঠতে ও নামতে সময় সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বল খাড়া উপরে 29.4 m/s বেগে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"22 m"},{"key":"b","text":"3 m"},{"key":"c","text":"44.1 m"},{"key":"d","text":"88.2 m"}]$j$::jsonb, 'engine:AM2.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 2) and not exists (select 1 from questions x where x.body = $j$একটি বল খাড়া উপরে 29.4 m/s বেগে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AM2.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v² = u² − 2gh, শীর্ষে v = 0।
h = 29.4²/(2×9.8) ≈ 44.1 m।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে 2g।
- **খ:** এটা সময়।
- **ঘ:** h = u²/2g।

> উঠতে ও নামতে সময় সমান।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM2.9.4.t001', pg_temp.tid('hmath2', 9, 4), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM2.9.4.t001","topic":4,"level":3,"vars":{"v1":{"set":[40,50,60]},"v2":{"set":[30,40]},"th":{"set":[60,90,120]}},"variants":[{"stems":["দুটি গাড়ি {v1} km/h ও {v2} km/h বেগে চলছে; তাদের গতিপথের মধ্যবর্তী কোণ {th}°। একটির সাপেক্ষে অন্যটির আপেক্ষিক বেগের মান কত km/h?"],"answer":"sqrt(v1*v1 + v2*v2 - 2*v1*v2*cos(th))","format":"r1","positive":true,"distractors":[{"expr":"sqrt(v1*v1 + v2*v2 + 2*v1*v2*cos(th))","why":"আপেক্ষিক বেগ = ভেক্টর বিয়োগ।"},{"expr":"v1 - v2","why":"দিক বিবেচনা করো।"},{"expr":"v1 + v2","why":"এটা শুধু বিপরীতমুখী হলে।"}],"solution":["|v₁ − v₂|² = v₁² + v₂² − 2v₁v₂cosθ।","≈ {=sqrt(v1*v1 + v2*v2 - 2*v1*v2*cos(th))|r1} km/h।"],"unit":"km/h"}],"concept":["আপেক্ষিক বেগ = ভেক্টর বিয়োগ।"],"constraints":["v1 != v2"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি গাড়ি 60 km/h ও 40 km/h বেগে চলছে; তাদের গতিপথের মধ্যবর্তী কোণ 120°। একটির সাপেক্ষে অন্যটির আপেক্ষিক বেগের মান কত km/h?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"20 km/h"},{"key":"b","text":"100 km/h"},{"key":"c","text":"52.9 km/h"},{"key":"d","text":"87.2 km/h"}]$j$::jsonb, 'engine:AM2.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 4) and not exists (select 1 from questions x where x.body = $j$দুটি গাড়ি 60 km/h ও 40 km/h বেগে চলছে; তাদের গতিপথের মধ্যবর্তী কোণ 120°। একটির সাপেক্ষে অন্যটির আপেক্ষিক বেগের মান কত km/h?$j$ and x.source_note = 'engine:AM2.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$|v₁ − v₂|² = v₁² + v₂² − 2v₁v₂cosθ।
≈ 87.2 km/h।

অন্যগুলো কেন নয়:
- **ক:** দিক বিবেচনা করো।
- **খ:** এটা শুধু বিপরীতমুখী হলে।
- **গ:** আপেক্ষিক বেগ = ভেক্টর বিয়োগ।

> আপেক্ষিক বেগ = ভেক্টর বিয়োগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি গাড়ি 40 km/h ও 30 km/h বেগে চলছে; তাদের গতিপথের মধ্যবর্তী কোণ 90°। একটির সাপেক্ষে অন্যটির আপেক্ষিক বেগের মান কত km/h?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10 km/h"},{"key":"b","text":"70 km/h"},{"key":"c","text":"50 km/h"},{"key":"d","text":"100 km/h"}]$j$::jsonb, 'engine:AM2.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 4) and not exists (select 1 from questions x where x.body = $j$দুটি গাড়ি 40 km/h ও 30 km/h বেগে চলছে; তাদের গতিপথের মধ্যবর্তী কোণ 90°। একটির সাপেক্ষে অন্যটির আপেক্ষিক বেগের মান কত km/h?$j$ and x.source_note = 'engine:AM2.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$|v₁ − v₂|² = v₁² + v₂² − 2v₁v₂cosθ।
≈ 50 km/h।

অন্যগুলো কেন নয়:
- **ক:** দিক বিবেচনা করো।
- **খ:** এটা শুধু বিপরীতমুখী হলে।
- **ঘ:** A common slip value — recheck each step.

> আপেক্ষিক বেগ = ভেক্টর বিয়োগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি গাড়ি 50 km/h ও 30 km/h বেগে চলছে; তাদের গতিপথের মধ্যবর্তী কোণ 90°। একটির সাপেক্ষে অন্যটির আপেক্ষিক বেগের মান কত km/h?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"116.6 km/h"},{"key":"b","text":"58.3 km/h"},{"key":"c","text":"80 km/h"},{"key":"d","text":"20 km/h"}]$j$::jsonb, 'engine:AM2.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 4) and not exists (select 1 from questions x where x.body = $j$দুটি গাড়ি 50 km/h ও 30 km/h বেগে চলছে; তাদের গতিপথের মধ্যবর্তী কোণ 90°। একটির সাপেক্ষে অন্যটির আপেক্ষিক বেগের মান কত km/h?$j$ and x.source_note = 'engine:AM2.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$|v₁ − v₂|² = v₁² + v₂² − 2v₁v₂cosθ।
≈ 58.3 km/h।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** এটা শুধু বিপরীতমুখী হলে।
- **ঘ:** দিক বিবেচনা করো।

> আপেক্ষিক বেগ = ভেক্টর বিয়োগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি গাড়ি 40 km/h ও 30 km/h বেগে চলছে; তাদের গতিপথের মধ্যবর্তী কোণ 60°। একটির সাপেক্ষে অন্যটির আপেক্ষিক বেগের মান কত km/h?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"70 km/h"},{"key":"b","text":"36.1 km/h"},{"key":"c","text":"60.8 km/h"},{"key":"d","text":"10 km/h"}]$j$::jsonb, 'engine:AM2.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 4) and not exists (select 1 from questions x where x.body = $j$দুটি গাড়ি 40 km/h ও 30 km/h বেগে চলছে; তাদের গতিপথের মধ্যবর্তী কোণ 60°। একটির সাপেক্ষে অন্যটির আপেক্ষিক বেগের মান কত km/h?$j$ and x.source_note = 'engine:AM2.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$|v₁ − v₂|² = v₁² + v₂² − 2v₁v₂cosθ।
≈ 36.1 km/h।

অন্যগুলো কেন নয়:
- **ক:** এটা শুধু বিপরীতমুখী হলে।
- **গ:** আপেক্ষিক বেগ = ভেক্টর বিয়োগ।
- **ঘ:** দিক বিবেচনা করো।

> আপেক্ষিক বেগ = ভেক্টর বিয়োগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি গাড়ি 40 km/h ও 30 km/h বেগে চলছে; তাদের গতিপথের মধ্যবর্তী কোণ 90°। একটির সাপেক্ষে অন্যটির আপেক্ষিক বেগের মান কত km/h?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"100 km/h"},{"key":"b","text":"10 km/h"},{"key":"c","text":"50 km/h"},{"key":"d","text":"70 km/h"}]$j$::jsonb, 'engine:AM2.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 4) and not exists (select 1 from questions x where x.body = $j$দুটি গাড়ি 40 km/h ও 30 km/h বেগে চলছে; তাদের গতিপথের মধ্যবর্তী কোণ 90°। একটির সাপেক্ষে অন্যটির আপেক্ষিক বেগের মান কত km/h?$j$ and x.source_note = 'engine:AM2.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$|v₁ − v₂|² = v₁² + v₂² − 2v₁v₂cosθ।
≈ 50 km/h।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** দিক বিবেচনা করো।
- **ঘ:** এটা শুধু বিপরীতমুখী হলে।

> আপেক্ষিক বেগ = ভেক্টর বিয়োগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি গাড়ি 60 km/h ও 40 km/h বেগে চলছে; তাদের গতিপথের মধ্যবর্তী কোণ 60°। একটির সাপেক্ষে অন্যটির আপেক্ষিক বেগের মান কত km/h?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"100 km/h"},{"key":"b","text":"20 km/h"},{"key":"c","text":"87.2 km/h"},{"key":"d","text":"52.9 km/h"}]$j$::jsonb, 'engine:AM2.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 4) and not exists (select 1 from questions x where x.body = $j$দুটি গাড়ি 60 km/h ও 40 km/h বেগে চলছে; তাদের গতিপথের মধ্যবর্তী কোণ 60°। একটির সাপেক্ষে অন্যটির আপেক্ষিক বেগের মান কত km/h?$j$ and x.source_note = 'engine:AM2.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$|v₁ − v₂|² = v₁² + v₂² − 2v₁v₂cosθ।
≈ 52.9 km/h।

অন্যগুলো কেন নয়:
- **ক:** এটা শুধু বিপরীতমুখী হলে।
- **খ:** দিক বিবেচনা করো।
- **গ:** আপেক্ষিক বেগ = ভেক্টর বিয়োগ।

> আপেক্ষিক বেগ = ভেক্টর বিয়োগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি গাড়ি 60 km/h ও 40 km/h বেগে চলছে; তাদের গতিপথের মধ্যবর্তী কোণ 120°। একটির সাপেক্ষে অন্যটির আপেক্ষিক বেগের মান কত km/h?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"52.9 km/h"},{"key":"b","text":"20 km/h"},{"key":"c","text":"100 km/h"},{"key":"d","text":"87.2 km/h"}]$j$::jsonb, 'engine:AM2.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 4) and not exists (select 1 from questions x where x.body = $j$দুটি গাড়ি 60 km/h ও 40 km/h বেগে চলছে; তাদের গতিপথের মধ্যবর্তী কোণ 120°। একটির সাপেক্ষে অন্যটির আপেক্ষিক বেগের মান কত km/h?$j$ and x.source_note = 'engine:AM2.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$|v₁ − v₂|² = v₁² + v₂² − 2v₁v₂cosθ।
≈ 87.2 km/h।

অন্যগুলো কেন নয়:
- **ক:** আপেক্ষিক বেগ = ভেক্টর বিয়োগ।
- **খ:** দিক বিবেচনা করো।
- **গ:** এটা শুধু বিপরীতমুখী হলে।

> আপেক্ষিক বেগ = ভেক্টর বিয়োগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি গাড়ি 60 km/h ও 30 km/h বেগে চলছে; তাদের গতিপথের মধ্যবর্তী কোণ 120°। একটির সাপেক্ষে অন্যটির আপেক্ষিক বেগের মান কত km/h?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"79.4 km/h"},{"key":"b","text":"30 km/h"},{"key":"c","text":"52 km/h"},{"key":"d","text":"90 km/h"}]$j$::jsonb, 'engine:AM2.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 4) and not exists (select 1 from questions x where x.body = $j$দুটি গাড়ি 60 km/h ও 30 km/h বেগে চলছে; তাদের গতিপথের মধ্যবর্তী কোণ 120°। একটির সাপেক্ষে অন্যটির আপেক্ষিক বেগের মান কত km/h?$j$ and x.source_note = 'engine:AM2.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$|v₁ − v₂|² = v₁² + v₂² − 2v₁v₂cosθ।
≈ 79.4 km/h।

অন্যগুলো কেন নয়:
- **খ:** দিক বিবেচনা করো।
- **গ:** আপেক্ষিক বেগ = ভেক্টর বিয়োগ।
- **ঘ:** এটা শুধু বিপরীতমুখী হলে।

> আপেক্ষিক বেগ = ভেক্টর বিয়োগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি গাড়ি 50 km/h ও 30 km/h বেগে চলছে; তাদের গতিপথের মধ্যবর্তী কোণ 90°। একটির সাপেক্ষে অন্যটির আপেক্ষিক বেগের মান কত km/h?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"20 km/h"},{"key":"b","text":"116.6 km/h"},{"key":"c","text":"80 km/h"},{"key":"d","text":"58.3 km/h"}]$j$::jsonb, 'engine:AM2.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 4) and not exists (select 1 from questions x where x.body = $j$দুটি গাড়ি 50 km/h ও 30 km/h বেগে চলছে; তাদের গতিপথের মধ্যবর্তী কোণ 90°। একটির সাপেক্ষে অন্যটির আপেক্ষিক বেগের মান কত km/h?$j$ and x.source_note = 'engine:AM2.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$|v₁ − v₂|² = v₁² + v₂² − 2v₁v₂cosθ।
≈ 58.3 km/h।

অন্যগুলো কেন নয়:
- **ক:** দিক বিবেচনা করো।
- **খ:** A common slip value — recheck each step.
- **গ:** এটা শুধু বিপরীতমুখী হলে।

> আপেক্ষিক বেগ = ভেক্টর বিয়োগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি গাড়ি 50 km/h ও 30 km/h বেগে চলছে; তাদের গতিপথের মধ্যবর্তী কোণ 90°। একটির সাপেক্ষে অন্যটির আপেক্ষিক বেগের মান কত km/h?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"20 km/h"},{"key":"b","text":"80 km/h"},{"key":"c","text":"116.6 km/h"},{"key":"d","text":"58.3 km/h"}]$j$::jsonb, 'engine:AM2.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 4) and not exists (select 1 from questions x where x.body = $j$দুটি গাড়ি 50 km/h ও 30 km/h বেগে চলছে; তাদের গতিপথের মধ্যবর্তী কোণ 90°। একটির সাপেক্ষে অন্যটির আপেক্ষিক বেগের মান কত km/h?$j$ and x.source_note = 'engine:AM2.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$|v₁ − v₂|² = v₁² + v₂² − 2v₁v₂cosθ।
≈ 58.3 km/h।

অন্যগুলো কেন নয়:
- **ক:** দিক বিবেচনা করো।
- **খ:** এটা শুধু বিপরীতমুখী হলে।
- **গ:** A common slip value — recheck each step.

> আপেক্ষিক বেগ = ভেক্টর বিয়োগ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM2.9.1.t001', pg_temp.tid('hmath2', 9, 1), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM2.9.1.t001","topic":1,"level":3,"vars":{"u":{"set":[5,10,15]},"a":{"set":[2,3,4]},"n":{"set":[4,5,6]}},"variants":[{"stems":["একটি কণা {u} m/s আদিবেগ ও {a} m/s² সমত্বরণে চলছে। {n} তম সেকেন্ডে এবং {=n-1|int} তম সেকেন্ডে অতিক্রান্ত দূরত্বের পার্থক্য কত m?"],"answer":"a + 0*u*n","format":"int","positive":true,"distractors":[{"expr":"2*a + 0*u*n","why":"পরপর দুই সেকেন্ডের দূরত্বের পার্থক্য = a।"},{"expr":"a*n + 0*u","why":"পার্থক্য n-এর উপর নির্ভর করে না।"},{"expr":"u + a + 0*n","why":"আদিবেগ বাদ যায়।"}],"solution":["sₙ − sₙ₋₁ = [u + a(2n − 1)/2] − [u + a(2n − 3)/2]।","= a = {a} m।"],"unit":"m"}],"concept":["সমত্বরণে পরপর সেকেন্ডের দূরত্ব সমান্তর ধারা গঠন করে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 15 m/s আদিবেগ ও 4 m/s² সমত্বরণে চলছে। 6 তম সেকেন্ডে এবং 5 তম সেকেন্ডে অতিক্রান্ত দূরত্বের পার্থক্য কত m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8 m"},{"key":"b","text":"24 m"},{"key":"c","text":"19 m"},{"key":"d","text":"4 m"}]$j$::jsonb, 'engine:AM2.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণা 15 m/s আদিবেগ ও 4 m/s² সমত্বরণে চলছে। 6 তম সেকেন্ডে এবং 5 তম সেকেন্ডে অতিক্রান্ত দূরত্বের পার্থক্য কত m?$j$ and x.source_note = 'engine:AM2.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$sₙ − sₙ₋₁ = [u + a(2n − 1)/2] − [u + a(2n − 3)/2]।
= a = 4 m।

অন্যগুলো কেন নয়:
- **ক:** পরপর দুই সেকেন্ডের দূরত্বের পার্থক্য = a।
- **খ:** পার্থক্য n-এর উপর নির্ভর করে না।
- **গ:** আদিবেগ বাদ যায়।

> সমত্বরণে পরপর সেকেন্ডের দূরত্ব সমান্তর ধারা গঠন করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 5 m/s আদিবেগ ও 3 m/s² সমত্বরণে চলছে। 5 তম সেকেন্ডে এবং 4 তম সেকেন্ডে অতিক্রান্ত দূরত্বের পার্থক্য কত m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6 m"},{"key":"b","text":"15 m"},{"key":"c","text":"3 m"},{"key":"d","text":"8 m"}]$j$::jsonb, 'engine:AM2.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণা 5 m/s আদিবেগ ও 3 m/s² সমত্বরণে চলছে। 5 তম সেকেন্ডে এবং 4 তম সেকেন্ডে অতিক্রান্ত দূরত্বের পার্থক্য কত m?$j$ and x.source_note = 'engine:AM2.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sₙ − sₙ₋₁ = [u + a(2n − 1)/2] − [u + a(2n − 3)/2]।
= a = 3 m।

অন্যগুলো কেন নয়:
- **ক:** পরপর দুই সেকেন্ডের দূরত্বের পার্থক্য = a।
- **খ:** পার্থক্য n-এর উপর নির্ভর করে না।
- **ঘ:** আদিবেগ বাদ যায়।

> সমত্বরণে পরপর সেকেন্ডের দূরত্ব সমান্তর ধারা গঠন করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 10 m/s আদিবেগ ও 4 m/s² সমত্বরণে চলছে। 6 তম সেকেন্ডে এবং 5 তম সেকেন্ডে অতিক্রান্ত দূরত্বের পার্থক্য কত m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"14 m"},{"key":"b","text":"4 m"},{"key":"c","text":"24 m"},{"key":"d","text":"8 m"}]$j$::jsonb, 'engine:AM2.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণা 10 m/s আদিবেগ ও 4 m/s² সমত্বরণে চলছে। 6 তম সেকেন্ডে এবং 5 তম সেকেন্ডে অতিক্রান্ত দূরত্বের পার্থক্য কত m?$j$ and x.source_note = 'engine:AM2.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$sₙ − sₙ₋₁ = [u + a(2n − 1)/2] − [u + a(2n − 3)/2]।
= a = 4 m।

অন্যগুলো কেন নয়:
- **ক:** আদিবেগ বাদ যায়।
- **গ:** পার্থক্য n-এর উপর নির্ভর করে না।
- **ঘ:** পরপর দুই সেকেন্ডের দূরত্বের পার্থক্য = a।

> সমত্বরণে পরপর সেকেন্ডের দূরত্ব সমান্তর ধারা গঠন করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 15 m/s আদিবেগ ও 4 m/s² সমত্বরণে চলছে। 4 তম সেকেন্ডে এবং 3 তম সেকেন্ডে অতিক্রান্ত দূরত্বের পার্থক্য কত m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8 m"},{"key":"b","text":"4 m"},{"key":"c","text":"16 m"},{"key":"d","text":"19 m"}]$j$::jsonb, 'engine:AM2.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণা 15 m/s আদিবেগ ও 4 m/s² সমত্বরণে চলছে। 4 তম সেকেন্ডে এবং 3 তম সেকেন্ডে অতিক্রান্ত দূরত্বের পার্থক্য কত m?$j$ and x.source_note = 'engine:AM2.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$sₙ − sₙ₋₁ = [u + a(2n − 1)/2] − [u + a(2n − 3)/2]।
= a = 4 m।

অন্যগুলো কেন নয়:
- **ক:** পরপর দুই সেকেন্ডের দূরত্বের পার্থক্য = a।
- **গ:** পার্থক্য n-এর উপর নির্ভর করে না।
- **ঘ:** আদিবেগ বাদ যায়।

> সমত্বরণে পরপর সেকেন্ডের দূরত্ব সমান্তর ধারা গঠন করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 15 m/s আদিবেগ ও 2 m/s² সমত্বরণে চলছে। 5 তম সেকেন্ডে এবং 4 তম সেকেন্ডে অতিক্রান্ত দূরত্বের পার্থক্য কত m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4 m"},{"key":"b","text":"2 m"},{"key":"c","text":"17 m"},{"key":"d","text":"10 m"}]$j$::jsonb, 'engine:AM2.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণা 15 m/s আদিবেগ ও 2 m/s² সমত্বরণে চলছে। 5 তম সেকেন্ডে এবং 4 তম সেকেন্ডে অতিক্রান্ত দূরত্বের পার্থক্য কত m?$j$ and x.source_note = 'engine:AM2.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$sₙ − sₙ₋₁ = [u + a(2n − 1)/2] − [u + a(2n − 3)/2]।
= a = 2 m।

অন্যগুলো কেন নয়:
- **ক:** পরপর দুই সেকেন্ডের দূরত্বের পার্থক্য = a।
- **গ:** আদিবেগ বাদ যায়।
- **ঘ:** পার্থক্য n-এর উপর নির্ভর করে না।

> সমত্বরণে পরপর সেকেন্ডের দূরত্ব সমান্তর ধারা গঠন করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 5 m/s আদিবেগ ও 2 m/s² সমত্বরণে চলছে। 4 তম সেকেন্ডে এবং 3 তম সেকেন্ডে অতিক্রান্ত দূরত্বের পার্থক্য কত m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7 m"},{"key":"b","text":"2 m"},{"key":"c","text":"8 m"},{"key":"d","text":"4 m"}]$j$::jsonb, 'engine:AM2.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণা 5 m/s আদিবেগ ও 2 m/s² সমত্বরণে চলছে। 4 তম সেকেন্ডে এবং 3 তম সেকেন্ডে অতিক্রান্ত দূরত্বের পার্থক্য কত m?$j$ and x.source_note = 'engine:AM2.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$sₙ − sₙ₋₁ = [u + a(2n − 1)/2] − [u + a(2n − 3)/2]।
= a = 2 m।

অন্যগুলো কেন নয়:
- **ক:** আদিবেগ বাদ যায়।
- **গ:** পার্থক্য n-এর উপর নির্ভর করে না।
- **ঘ:** পরপর দুই সেকেন্ডের দূরত্বের পার্থক্য = a।

> সমত্বরণে পরপর সেকেন্ডের দূরত্ব সমান্তর ধারা গঠন করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 10 m/s আদিবেগ ও 3 m/s² সমত্বরণে চলছে। 5 তম সেকেন্ডে এবং 4 তম সেকেন্ডে অতিক্রান্ত দূরত্বের পার্থক্য কত m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3 m"},{"key":"b","text":"6 m"},{"key":"c","text":"13 m"},{"key":"d","text":"15 m"}]$j$::jsonb, 'engine:AM2.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণা 10 m/s আদিবেগ ও 3 m/s² সমত্বরণে চলছে। 5 তম সেকেন্ডে এবং 4 তম সেকেন্ডে অতিক্রান্ত দূরত্বের পার্থক্য কত m?$j$ and x.source_note = 'engine:AM2.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$sₙ − sₙ₋₁ = [u + a(2n − 1)/2] − [u + a(2n − 3)/2]।
= a = 3 m।

অন্যগুলো কেন নয়:
- **খ:** পরপর দুই সেকেন্ডের দূরত্বের পার্থক্য = a।
- **গ:** আদিবেগ বাদ যায়।
- **ঘ:** পার্থক্য n-এর উপর নির্ভর করে না।

> সমত্বরণে পরপর সেকেন্ডের দূরত্ব সমান্তর ধারা গঠন করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 15 m/s আদিবেগ ও 2 m/s² সমত্বরণে চলছে। 6 তম সেকেন্ডে এবং 5 তম সেকেন্ডে অতিক্রান্ত দূরত্বের পার্থক্য কত m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2 m"},{"key":"b","text":"17 m"},{"key":"c","text":"4 m"},{"key":"d","text":"12 m"}]$j$::jsonb, 'engine:AM2.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণা 15 m/s আদিবেগ ও 2 m/s² সমত্বরণে চলছে। 6 তম সেকেন্ডে এবং 5 তম সেকেন্ডে অতিক্রান্ত দূরত্বের পার্থক্য কত m?$j$ and x.source_note = 'engine:AM2.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$sₙ − sₙ₋₁ = [u + a(2n − 1)/2] − [u + a(2n − 3)/2]।
= a = 2 m।

অন্যগুলো কেন নয়:
- **খ:** আদিবেগ বাদ যায়।
- **গ:** পরপর দুই সেকেন্ডের দূরত্বের পার্থক্য = a।
- **ঘ:** পার্থক্য n-এর উপর নির্ভর করে না।

> সমত্বরণে পরপর সেকেন্ডের দূরত্ব সমান্তর ধারা গঠন করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 15 m/s আদিবেগ ও 4 m/s² সমত্বরণে চলছে। 5 তম সেকেন্ডে এবং 4 তম সেকেন্ডে অতিক্রান্ত দূরত্বের পার্থক্য কত m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8 m"},{"key":"b","text":"19 m"},{"key":"c","text":"4 m"},{"key":"d","text":"20 m"}]$j$::jsonb, 'engine:AM2.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণা 15 m/s আদিবেগ ও 4 m/s² সমত্বরণে চলছে। 5 তম সেকেন্ডে এবং 4 তম সেকেন্ডে অতিক্রান্ত দূরত্বের পার্থক্য কত m?$j$ and x.source_note = 'engine:AM2.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sₙ − sₙ₋₁ = [u + a(2n − 1)/2] − [u + a(2n − 3)/2]।
= a = 4 m।

অন্যগুলো কেন নয়:
- **ক:** পরপর দুই সেকেন্ডের দূরত্বের পার্থক্য = a।
- **খ:** আদিবেগ বাদ যায়।
- **ঘ:** পার্থক্য n-এর উপর নির্ভর করে না।

> সমত্বরণে পরপর সেকেন্ডের দূরত্ব সমান্তর ধারা গঠন করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 15 m/s আদিবেগ ও 2 m/s² সমত্বরণে চলছে। 5 তম সেকেন্ডে এবং 4 তম সেকেন্ডে অতিক্রান্ত দূরত্বের পার্থক্য কত m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2 m"},{"key":"b","text":"4 m"},{"key":"c","text":"10 m"},{"key":"d","text":"17 m"}]$j$::jsonb, 'engine:AM2.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণা 15 m/s আদিবেগ ও 2 m/s² সমত্বরণে চলছে। 5 তম সেকেন্ডে এবং 4 তম সেকেন্ডে অতিক্রান্ত দূরত্বের পার্থক্য কত m?$j$ and x.source_note = 'engine:AM2.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$sₙ − sₙ₋₁ = [u + a(2n − 1)/2] − [u + a(2n − 3)/2]।
= a = 2 m।

অন্যগুলো কেন নয়:
- **খ:** পরপর দুই সেকেন্ডের দূরত্বের পার্থক্য = a।
- **গ:** পার্থক্য n-এর উপর নির্ভর করে না।
- **ঘ:** আদিবেগ বাদ যায়।

> সমত্বরণে পরপর সেকেন্ডের দূরত্ব সমান্তর ধারা গঠন করে।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM2.10.2.t001', pg_temp.tid('hmath2', 10, 2), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM2.10.2.t001","topic":2,"level":3,"vars":{"a":{"set":[2,5,10]},"d":{"set":[1,2,3]},"n":{"set":[5,7,9]}},"variants":[{"stems":["{a}, {=a+d|int}, {=a+2*d|int}, … এভাবে {n}টি সংখ্যা (সাধারণ অন্তর {d}) এর পরিমিত ব্যবধান কত?"],"answer":"d*sqrt((n*n - 1)/12)","format":"r2","positive":true,"distractors":[{"expr":"d*(n*n - 1)/12","why":"এটা ভেদাঙ্ক — বর্গমূল নাও।"},{"expr":"d*sqrt(n*n/12)","why":"সূত্রে (n² − 1)।"},{"expr":"d*sqrt((n*n - 1)/12) + a","why":"স্থানান্তরে পরিমিত ব্যবধান বদলায় না।"}],"solution":["সমান্তর ধারার ভেদাঙ্ক = d²(n² − 1)/12।","σ = {d}√({=n*n - 1|int}/12) ≈ {=d*sqrt((n*n - 1)/12)|r2}।"]}],"concept":["প্রতিটি সংখ্যায় একই মান যোগ করলে পরিমিত ব্যবধান বদলায় না।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10, 12, 14, … এভাবে 5টি সংখ্যা (সাধারণ অন্তর 2) এর পরিমিত ব্যবধান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4"},{"key":"b","text":"12.83"},{"key":"c","text":"2.89"},{"key":"d","text":"2.83"}]$j$::jsonb, 'engine:AM2.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 2) and not exists (select 1 from questions x where x.body = $j$10, 12, 14, … এভাবে 5টি সংখ্যা (সাধারণ অন্তর 2) এর পরিমিত ব্যবধান কত?$j$ and x.source_note = 'engine:AM2.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সমান্তর ধারার ভেদাঙ্ক = d²(n² − 1)/12।
σ = 2√(24/12) ≈ 2.83।

অন্যগুলো কেন নয়:
- **ক:** এটা ভেদাঙ্ক — বর্গমূল নাও।
- **খ:** স্থানান্তরে পরিমিত ব্যবধান বদলায় না।
- **গ:** সূত্রে (n² − 1)।

> প্রতিটি সংখ্যায় একই মান যোগ করলে পরিমিত ব্যবধান বদলায় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2, 4, 6, … এভাবে 5টি সংখ্যা (সাধারণ অন্তর 2) এর পরিমিত ব্যবধান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.83"},{"key":"b","text":"4"},{"key":"c","text":"2.89"},{"key":"d","text":"2.83"}]$j$::jsonb, 'engine:AM2.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 2) and not exists (select 1 from questions x where x.body = $j$2, 4, 6, … এভাবে 5টি সংখ্যা (সাধারণ অন্তর 2) এর পরিমিত ব্যবধান কত?$j$ and x.source_note = 'engine:AM2.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সমান্তর ধারার ভেদাঙ্ক = d²(n² − 1)/12।
σ = 2√(24/12) ≈ 2.83।

অন্যগুলো কেন নয়:
- **ক:** স্থানান্তরে পরিমিত ব্যবধান বদলায় না।
- **খ:** এটা ভেদাঙ্ক — বর্গমূল নাও।
- **গ:** সূত্রে (n² − 1)।

> প্রতিটি সংখ্যায় একই মান যোগ করলে পরিমিত ব্যবধান বদলায় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10, 13, 16, … এভাবে 5টি সংখ্যা (সাধারণ অন্তর 3) এর পরিমিত ব্যবধান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.24"},{"key":"b","text":"6"},{"key":"c","text":"4.33"},{"key":"d","text":"14.24"}]$j$::jsonb, 'engine:AM2.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 2) and not exists (select 1 from questions x where x.body = $j$10, 13, 16, … এভাবে 5টি সংখ্যা (সাধারণ অন্তর 3) এর পরিমিত ব্যবধান কত?$j$ and x.source_note = 'engine:AM2.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সমান্তর ধারার ভেদাঙ্ক = d²(n² − 1)/12।
σ = 3√(24/12) ≈ 4.24।

অন্যগুলো কেন নয়:
- **খ:** এটা ভেদাঙ্ক — বর্গমূল নাও।
- **গ:** সূত্রে (n² − 1)।
- **ঘ:** স্থানান্তরে পরিমিত ব্যবধান বদলায় না।

> প্রতিটি সংখ্যায় একই মান যোগ করলে পরিমিত ব্যবধান বদলায় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5, 7, 9, … এভাবে 9টি সংখ্যা (সাধারণ অন্তর 2) এর পরিমিত ব্যবধান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5.2"},{"key":"b","text":"13.33"},{"key":"c","text":"10.16"},{"key":"d","text":"5.16"}]$j$::jsonb, 'engine:AM2.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 2) and not exists (select 1 from questions x where x.body = $j$5, 7, 9, … এভাবে 9টি সংখ্যা (সাধারণ অন্তর 2) এর পরিমিত ব্যবধান কত?$j$ and x.source_note = 'engine:AM2.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সমান্তর ধারার ভেদাঙ্ক = d²(n² − 1)/12।
σ = 2√(80/12) ≈ 5.16।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে (n² − 1)।
- **খ:** এটা ভেদাঙ্ক — বর্গমূল নাও।
- **গ:** স্থানান্তরে পরিমিত ব্যবধান বদলায় না।

> প্রতিটি সংখ্যায় একই মান যোগ করলে পরিমিত ব্যবধান বদলায় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5, 8, 11, … এভাবে 9টি সংখ্যা (সাধারণ অন্তর 3) এর পরিমিত ব্যবধান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7.79"},{"key":"b","text":"12.75"},{"key":"c","text":"7.75"},{"key":"d","text":"20"}]$j$::jsonb, 'engine:AM2.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 2) and not exists (select 1 from questions x where x.body = $j$5, 8, 11, … এভাবে 9টি সংখ্যা (সাধারণ অন্তর 3) এর পরিমিত ব্যবধান কত?$j$ and x.source_note = 'engine:AM2.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সমান্তর ধারার ভেদাঙ্ক = d²(n² − 1)/12।
σ = 3√(80/12) ≈ 7.75।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে (n² − 1)।
- **খ:** স্থানান্তরে পরিমিত ব্যবধান বদলায় না।
- **ঘ:** এটা ভেদাঙ্ক — বর্গমূল নাও।

> প্রতিটি সংখ্যায় একই মান যোগ করলে পরিমিত ব্যবধান বদলায় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2, 5, 8, … এভাবে 7টি সংখ্যা (সাধারণ অন্তর 3) এর পরিমিত ব্যবধান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6"},{"key":"b","text":"8"},{"key":"c","text":"12"},{"key":"d","text":"6.06"}]$j$::jsonb, 'engine:AM2.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 2) and not exists (select 1 from questions x where x.body = $j$2, 5, 8, … এভাবে 7টি সংখ্যা (সাধারণ অন্তর 3) এর পরিমিত ব্যবধান কত?$j$ and x.source_note = 'engine:AM2.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সমান্তর ধারার ভেদাঙ্ক = d²(n² − 1)/12।
σ = 3√(48/12) ≈ 6।

অন্যগুলো কেন নয়:
- **খ:** স্থানান্তরে পরিমিত ব্যবধান বদলায় না।
- **গ:** এটা ভেদাঙ্ক — বর্গমূল নাও।
- **ঘ:** সূত্রে (n² − 1)।

> প্রতিটি সংখ্যায় একই মান যোগ করলে পরিমিত ব্যবধান বদলায় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2, 5, 8, … এভাবে 7টি সংখ্যা (সাধারণ অন্তর 3) এর পরিমিত ব্যবধান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6"},{"key":"b","text":"12"},{"key":"c","text":"6.06"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:AM2.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 2) and not exists (select 1 from questions x where x.body = $j$2, 5, 8, … এভাবে 7টি সংখ্যা (সাধারণ অন্তর 3) এর পরিমিত ব্যবধান কত?$j$ and x.source_note = 'engine:AM2.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সমান্তর ধারার ভেদাঙ্ক = d²(n² − 1)/12।
σ = 3√(48/12) ≈ 6।

অন্যগুলো কেন নয়:
- **খ:** এটা ভেদাঙ্ক — বর্গমূল নাও।
- **গ:** সূত্রে (n² − 1)।
- **ঘ:** স্থানান্তরে পরিমিত ব্যবধান বদলায় না।

> প্রতিটি সংখ্যায় একই মান যোগ করলে পরিমিত ব্যবধান বদলায় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2, 4, 6, … এভাবে 5টি সংখ্যা (সাধারণ অন্তর 2) এর পরিমিত ব্যবধান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.83"},{"key":"b","text":"2.89"},{"key":"c","text":"4"},{"key":"d","text":"2.83"}]$j$::jsonb, 'engine:AM2.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 2) and not exists (select 1 from questions x where x.body = $j$2, 4, 6, … এভাবে 5টি সংখ্যা (সাধারণ অন্তর 2) এর পরিমিত ব্যবধান কত?$j$ and x.source_note = 'engine:AM2.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সমান্তর ধারার ভেদাঙ্ক = d²(n² − 1)/12।
σ = 2√(24/12) ≈ 2.83।

অন্যগুলো কেন নয়:
- **ক:** স্থানান্তরে পরিমিত ব্যবধান বদলায় না।
- **খ:** সূত্রে (n² − 1)।
- **গ:** এটা ভেদাঙ্ক — বর্গমূল নাও।

> প্রতিটি সংখ্যায় একই মান যোগ করলে পরিমিত ব্যবধান বদলায় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5, 6, 7, … এভাবে 9টি সংখ্যা (সাধারণ অন্তর 1) এর পরিমিত ব্যবধান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.6"},{"key":"b","text":"7.58"},{"key":"c","text":"6.67"},{"key":"d","text":"2.58"}]$j$::jsonb, 'engine:AM2.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 2) and not exists (select 1 from questions x where x.body = $j$5, 6, 7, … এভাবে 9টি সংখ্যা (সাধারণ অন্তর 1) এর পরিমিত ব্যবধান কত?$j$ and x.source_note = 'engine:AM2.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সমান্তর ধারার ভেদাঙ্ক = d²(n² − 1)/12।
σ = 1√(80/12) ≈ 2.58।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে (n² − 1)।
- **খ:** স্থানান্তরে পরিমিত ব্যবধান বদলায় না।
- **গ:** এটা ভেদাঙ্ক — বর্গমূল নাও।

> প্রতিটি সংখ্যায় একই মান যোগ করলে পরিমিত ব্যবধান বদলায় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2, 5, 8, … এভাবে 9টি সংখ্যা (সাধারণ অন্তর 3) এর পরিমিত ব্যবধান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"20"},{"key":"b","text":"9.75"},{"key":"c","text":"7.75"},{"key":"d","text":"7.79"}]$j$::jsonb, 'engine:AM2.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 2) and not exists (select 1 from questions x where x.body = $j$2, 5, 8, … এভাবে 9টি সংখ্যা (সাধারণ অন্তর 3) এর পরিমিত ব্যবধান কত?$j$ and x.source_note = 'engine:AM2.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সমান্তর ধারার ভেদাঙ্ক = d²(n² − 1)/12।
σ = 3√(80/12) ≈ 7.75।

অন্যগুলো কেন নয়:
- **ক:** এটা ভেদাঙ্ক — বর্গমূল নাও।
- **খ:** স্থানান্তরে পরিমিত ব্যবধান বদলায় না।
- **ঘ:** সূত্রে (n² − 1)।

> প্রতিটি সংখ্যায় একই মান যোগ করলে পরিমিত ব্যবধান বদলায় না।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM2.10.3.t001', pg_temp.tid('hmath2', 10, 3), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM2.10.3.t001","topic":3,"level":3,"vars":{"s":{"set":[4,5,6,7,8,9,10]}},"variants":[{"stems":["দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করলে উঠা সংখ্যাদ্বয়ের যোগফল {s} হওয়ার সম্ভাবনা কত?"],"answer":"min(s - 1, 13 - s)/36","format":"exact","positive":true,"distractors":[{"expr":"min(s - 1, 13 - s)/12 + 0.01","why":"মোট ফলাফল 36।"},{"expr":"1/11","why":"যোগফল 2–12 সমসম্ভাব্য নয়।"},{"expr":"(min(s - 1, 13 - s) + 1)/36","why":"অনুকূল জোড় গুনে দেখো।"}],"solution":["অনুকূল জোড় = {=min(s - 1, 13 - s)|int}টি।","P = {=min(s - 1, 13 - s)|int}/36।"]}],"concept":["যোগফল 7 সবচেয়ে বেশি সম্ভাব্য (6/36)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করলে উঠা সংখ্যাদ্বয়ের যোগফল 6 হওয়ার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{1}{11}$"},{"key":"b","text":"$\\frac{32}{75}$"},{"key":"c","text":"$\\frac{5}{36}$"},{"key":"d","text":"$\\frac{1}{6}$"}]$j$::jsonb, 'engine:AM2.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করলে উঠা সংখ্যাদ্বয়ের যোগফল 6 হওয়ার সম্ভাবনা কত?$j$ and x.source_note = 'engine:AM2.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$অনুকূল জোড় = 5টি।
P = 5/36।

অন্যগুলো কেন নয়:
- **ক:** যোগফল 2–12 সমসম্ভাব্য নয়।
- **খ:** মোট ফলাফল 36।
- **ঘ:** অনুকূল জোড় গুনে দেখো।

> যোগফল 7 সবচেয়ে বেশি সম্ভাব্য (6/36)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করলে উঠা সংখ্যাদ্বয়ের যোগফল 10 হওয়ার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{1}{11}$"},{"key":"b","text":"$\\frac{1}{9}$"},{"key":"c","text":"$\\frac{13}{50}$"},{"key":"d","text":"$\\frac{1}{12}$"}]$j$::jsonb, 'engine:AM2.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করলে উঠা সংখ্যাদ্বয়ের যোগফল 10 হওয়ার সম্ভাবনা কত?$j$ and x.source_note = 'engine:AM2.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$অনুকূল জোড় = 3টি।
P = 3/36।

অন্যগুলো কেন নয়:
- **ক:** যোগফল 2–12 সমসম্ভাব্য নয়।
- **খ:** অনুকূল জোড় গুনে দেখো।
- **গ:** মোট ফলাফল 36।

> যোগফল 7 সবচেয়ে বেশি সম্ভাব্য (6/36)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করলে উঠা সংখ্যাদ্বয়ের যোগফল 4 হওয়ার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{1}{12}$"},{"key":"b","text":"$\\frac{13}{50}$"},{"key":"c","text":"$\\frac{1}{11}$"},{"key":"d","text":"$\\frac{1}{9}$"}]$j$::jsonb, 'engine:AM2.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করলে উঠা সংখ্যাদ্বয়ের যোগফল 4 হওয়ার সম্ভাবনা কত?$j$ and x.source_note = 'engine:AM2.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অনুকূল জোড় = 3টি।
P = 3/36।

অন্যগুলো কেন নয়:
- **খ:** মোট ফলাফল 36।
- **গ:** যোগফল 2–12 সমসম্ভাব্য নয়।
- **ঘ:** অনুকূল জোড় গুনে দেখো।

> যোগফল 7 সবচেয়ে বেশি সম্ভাব্য (6/36)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করলে উঠা সংখ্যাদ্বয়ের যোগফল 6 হওয়ার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{32}{75}$"},{"key":"b","text":"$\\frac{1}{11}$"},{"key":"c","text":"$\\frac{1}{6}$"},{"key":"d","text":"$\\frac{5}{36}$"}]$j$::jsonb, 'engine:AM2.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করলে উঠা সংখ্যাদ্বয়ের যোগফল 6 হওয়ার সম্ভাবনা কত?$j$ and x.source_note = 'engine:AM2.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$অনুকূল জোড় = 5টি।
P = 5/36।

অন্যগুলো কেন নয়:
- **ক:** মোট ফলাফল 36।
- **খ:** যোগফল 2–12 সমসম্ভাব্য নয়।
- **গ:** অনুকূল জোড় গুনে দেখো।

> যোগফল 7 সবচেয়ে বেশি সম্ভাব্য (6/36)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করলে উঠা সংখ্যাদ্বয়ের যোগফল 8 হওয়ার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{1}{11}$"},{"key":"b","text":"$\\frac{1}{6}$"},{"key":"c","text":"$\\frac{5}{36}$"},{"key":"d","text":"$\\frac{32}{75}$"}]$j$::jsonb, 'engine:AM2.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করলে উঠা সংখ্যাদ্বয়ের যোগফল 8 হওয়ার সম্ভাবনা কত?$j$ and x.source_note = 'engine:AM2.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$অনুকূল জোড় = 5টি।
P = 5/36।

অন্যগুলো কেন নয়:
- **ক:** যোগফল 2–12 সমসম্ভাব্য নয়।
- **খ:** অনুকূল জোড় গুনে দেখো।
- **ঘ:** মোট ফলাফল 36।

> যোগফল 7 সবচেয়ে বেশি সম্ভাব্য (6/36)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করলে উঠা সংখ্যাদ্বয়ের যোগফল 10 হওয়ার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{1}{11}$"},{"key":"b","text":"$\\frac{13}{50}$"},{"key":"c","text":"$\\frac{1}{9}$"},{"key":"d","text":"$\\frac{1}{12}$"}]$j$::jsonb, 'engine:AM2.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করলে উঠা সংখ্যাদ্বয়ের যোগফল 10 হওয়ার সম্ভাবনা কত?$j$ and x.source_note = 'engine:AM2.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$অনুকূল জোড় = 3টি।
P = 3/36।

অন্যগুলো কেন নয়:
- **ক:** যোগফল 2–12 সমসম্ভাব্য নয়।
- **খ:** মোট ফলাফল 36।
- **গ:** অনুকূল জোড় গুনে দেখো।

> যোগফল 7 সবচেয়ে বেশি সম্ভাব্য (6/36)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করলে উঠা সংখ্যাদ্বয়ের যোগফল 6 হওয়ার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{1}{11}$"},{"key":"b","text":"$\\frac{1}{6}$"},{"key":"c","text":"$\\frac{32}{75}$"},{"key":"d","text":"$\\frac{5}{36}$"}]$j$::jsonb, 'engine:AM2.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করলে উঠা সংখ্যাদ্বয়ের যোগফল 6 হওয়ার সম্ভাবনা কত?$j$ and x.source_note = 'engine:AM2.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$অনুকূল জোড় = 5টি।
P = 5/36।

অন্যগুলো কেন নয়:
- **ক:** যোগফল 2–12 সমসম্ভাব্য নয়।
- **খ:** অনুকূল জোড় গুনে দেখো।
- **গ:** মোট ফলাফল 36।

> যোগফল 7 সবচেয়ে বেশি সম্ভাব্য (6/36)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করলে উঠা সংখ্যাদ্বয়ের যোগফল 5 হওয়ার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{103}{300}$"},{"key":"b","text":"$\\frac{1}{11}$"},{"key":"c","text":"$\\frac{5}{36}$"},{"key":"d","text":"$\\frac{1}{9}$"}]$j$::jsonb, 'engine:AM2.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করলে উঠা সংখ্যাদ্বয়ের যোগফল 5 হওয়ার সম্ভাবনা কত?$j$ and x.source_note = 'engine:AM2.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$অনুকূল জোড় = 4টি।
P = 4/36।

অন্যগুলো কেন নয়:
- **ক:** মোট ফলাফল 36।
- **খ:** যোগফল 2–12 সমসম্ভাব্য নয়।
- **গ:** অনুকূল জোড় গুনে দেখো।

> যোগফল 7 সবচেয়ে বেশি সম্ভাব্য (6/36)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করলে উঠা সংখ্যাদ্বয়ের যোগফল 4 হওয়ার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{13}{50}$"},{"key":"b","text":"$\\frac{1}{11}$"},{"key":"c","text":"$\\frac{1}{12}$"},{"key":"d","text":"$\\frac{1}{9}$"}]$j$::jsonb, 'engine:AM2.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করলে উঠা সংখ্যাদ্বয়ের যোগফল 4 হওয়ার সম্ভাবনা কত?$j$ and x.source_note = 'engine:AM2.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$অনুকূল জোড় = 3টি।
P = 3/36।

অন্যগুলো কেন নয়:
- **ক:** মোট ফলাফল 36।
- **খ:** যোগফল 2–12 সমসম্ভাব্য নয়।
- **ঘ:** অনুকূল জোড় গুনে দেখো।

> যোগফল 7 সবচেয়ে বেশি সম্ভাব্য (6/36)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করলে উঠা সংখ্যাদ্বয়ের যোগফল 9 হওয়ার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{1}{11}$"},{"key":"b","text":"$\\frac{1}{9}$"},{"key":"c","text":"$\\frac{103}{300}$"},{"key":"d","text":"$\\frac{5}{36}$"}]$j$::jsonb, 'engine:AM2.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করলে উঠা সংখ্যাদ্বয়ের যোগফল 9 হওয়ার সম্ভাবনা কত?$j$ and x.source_note = 'engine:AM2.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$অনুকূল জোড় = 4টি।
P = 4/36।

অন্যগুলো কেন নয়:
- **ক:** যোগফল 2–12 সমসম্ভাব্য নয়।
- **গ:** মোট ফলাফল 36।
- **ঘ:** অনুকূল জোড় গুনে দেখো।

> যোগফল 7 সবচেয়ে বেশি সম্ভাব্য (6/36)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM2.10.4.t001', pg_temp.tid('hmath2', 10, 4), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM2.10.4.t001","topic":4,"level":3,"vars":{"a":{"set":[0.4,0.5,0.6]},"b":{"set":[0.3,0.4]},"c":{"set":[0.1,0.2]}},"variants":[{"stems":["P(A) = {a}, P(B) = {b} এবং P(A∩B) = {c} হলে P(A|B) কত?"],"answer":"c/b","format":"r2","positive":true,"distractors":[{"expr":"c/a","why":"এটা P(B|A)।"},{"expr":"a*b","why":"নির্ভরশীল ঘটনা — গুণফল নয়।"},{"expr":"a + b - c","why":"এটা P(A∪B)।"}],"solution":["P(A|B) = P(A∩B)/P(B) = {c}/{b}।","≈ {=c/b|r2}।"]}],"concept":["P(A|B) = P(A) হলে A ও B স্বাধীন।"],"constraints":["c < b","c < a","abs(c/b - c/a) > 0.01"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P(A) = 0.4, P(B) = 0.3 এবং P(A∩B) = 0.2 হলে P(A|B) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.67"},{"key":"b","text":"0.12"},{"key":"c","text":"1.33"},{"key":"d","text":"0.5"}]$j$::jsonb, 'engine:AM2.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$P(A) = 0.4, P(B) = 0.3 এবং P(A∩B) = 0.2 হলে P(A|B) কত?$j$ and x.source_note = 'engine:AM2.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P(A|B) = P(A∩B)/P(B) = 0.2/0.3।
≈ 0.67।

অন্যগুলো কেন নয়:
- **খ:** নির্ভরশীল ঘটনা — গুণফল নয়।
- **গ:** A common slip value — recheck each step.
- **ঘ:** এটা P(B|A)।

> P(A|B) = P(A) হলে A ও B স্বাধীন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P(A) = 0.4, P(B) = 0.3 এবং P(A∩B) = 0.1 হলে P(A|B) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.6"},{"key":"b","text":"0.33"},{"key":"c","text":"0.12"},{"key":"d","text":"0.25"}]$j$::jsonb, 'engine:AM2.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$P(A) = 0.4, P(B) = 0.3 এবং P(A∩B) = 0.1 হলে P(A|B) কত?$j$ and x.source_note = 'engine:AM2.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P(A|B) = P(A∩B)/P(B) = 0.1/0.3।
≈ 0.33।

অন্যগুলো কেন নয়:
- **ক:** এটা P(A∪B)।
- **গ:** নির্ভরশীল ঘটনা — গুণফল নয়।
- **ঘ:** এটা P(B|A)।

> P(A|B) = P(A) হলে A ও B স্বাধীন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P(A) = 0.6, P(B) = 0.4 এবং P(A∩B) = 0.2 হলে P(A|B) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.24"},{"key":"b","text":"0.8"},{"key":"c","text":"0.5"},{"key":"d","text":"0.33"}]$j$::jsonb, 'engine:AM2.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$P(A) = 0.6, P(B) = 0.4 এবং P(A∩B) = 0.2 হলে P(A|B) কত?$j$ and x.source_note = 'engine:AM2.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P(A|B) = P(A∩B)/P(B) = 0.2/0.4।
≈ 0.5।

অন্যগুলো কেন নয়:
- **ক:** নির্ভরশীল ঘটনা — গুণফল নয়।
- **খ:** এটা P(A∪B)।
- **ঘ:** এটা P(B|A)।

> P(A|B) = P(A) হলে A ও B স্বাধীন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P(A) = 0.5, P(B) = 0.3 এবং P(A∩B) = 0.2 হলে P(A|B) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.15"},{"key":"b","text":"0.6"},{"key":"c","text":"0.4"},{"key":"d","text":"0.67"}]$j$::jsonb, 'engine:AM2.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$P(A) = 0.5, P(B) = 0.3 এবং P(A∩B) = 0.2 হলে P(A|B) কত?$j$ and x.source_note = 'engine:AM2.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P(A|B) = P(A∩B)/P(B) = 0.2/0.3।
≈ 0.67।

অন্যগুলো কেন নয়:
- **ক:** নির্ভরশীল ঘটনা — গুণফল নয়।
- **খ:** এটা P(A∪B)।
- **গ:** এটা P(B|A)।

> P(A|B) = P(A) হলে A ও B স্বাধীন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P(A) = 0.5, P(B) = 0.3 এবং P(A∩B) = 0.1 হলে P(A|B) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.2"},{"key":"b","text":"0.33"},{"key":"c","text":"0.15"},{"key":"d","text":"0.7"}]$j$::jsonb, 'engine:AM2.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$P(A) = 0.5, P(B) = 0.3 এবং P(A∩B) = 0.1 হলে P(A|B) কত?$j$ and x.source_note = 'engine:AM2.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P(A|B) = P(A∩B)/P(B) = 0.1/0.3।
≈ 0.33।

অন্যগুলো কেন নয়:
- **ক:** এটা P(B|A)।
- **গ:** নির্ভরশীল ঘটনা — গুণফল নয়।
- **ঘ:** এটা P(A∪B)।

> P(A|B) = P(A) হলে A ও B স্বাধীন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P(A) = 0.5, P(B) = 0.4 এবং P(A∩B) = 0.1 হলে P(A|B) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.25"},{"key":"b","text":"0.2"},{"key":"c","text":"0.8"},{"key":"d","text":"0.5"}]$j$::jsonb, 'engine:AM2.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$P(A) = 0.5, P(B) = 0.4 এবং P(A∩B) = 0.1 হলে P(A|B) কত?$j$ and x.source_note = 'engine:AM2.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P(A|B) = P(A∩B)/P(B) = 0.1/0.4।
≈ 0.25।

অন্যগুলো কেন নয়:
- **খ:** এটা P(B|A)।
- **গ:** এটা P(A∪B)।
- **ঘ:** A common slip value — recheck each step.

> P(A|B) = P(A) হলে A ও B স্বাধীন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P(A) = 0.6, P(B) = 0.4 এবং P(A∩B) = 0.1 হলে P(A|B) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.17"},{"key":"b","text":"0.24"},{"key":"c","text":"0.9"},{"key":"d","text":"0.25"}]$j$::jsonb, 'engine:AM2.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$P(A) = 0.6, P(B) = 0.4 এবং P(A∩B) = 0.1 হলে P(A|B) কত?$j$ and x.source_note = 'engine:AM2.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P(A|B) = P(A∩B)/P(B) = 0.1/0.4।
≈ 0.25।

অন্যগুলো কেন নয়:
- **ক:** এটা P(B|A)।
- **খ:** নির্ভরশীল ঘটনা — গুণফল নয়।
- **গ:** এটা P(A∪B)।

> P(A|B) = P(A) হলে A ও B স্বাধীন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P(A) = 0.5, P(B) = 0.3 এবং P(A∩B) = 0.2 হলে P(A|B) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.67"},{"key":"b","text":"0.4"},{"key":"c","text":"0.15"},{"key":"d","text":"0.6"}]$j$::jsonb, 'engine:AM2.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$P(A) = 0.5, P(B) = 0.3 এবং P(A∩B) = 0.2 হলে P(A|B) কত?$j$ and x.source_note = 'engine:AM2.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P(A|B) = P(A∩B)/P(B) = 0.2/0.3।
≈ 0.67।

অন্যগুলো কেন নয়:
- **খ:** এটা P(B|A)।
- **গ:** নির্ভরশীল ঘটনা — গুণফল নয়।
- **ঘ:** এটা P(A∪B)।

> P(A|B) = P(A) হলে A ও B স্বাধীন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P(A) = 0.6, P(B) = 0.4 এবং P(A∩B) = 0.2 হলে P(A|B) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.33"},{"key":"b","text":"0.24"},{"key":"c","text":"0.5"},{"key":"d","text":"0.8"}]$j$::jsonb, 'engine:AM2.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$P(A) = 0.6, P(B) = 0.4 এবং P(A∩B) = 0.2 হলে P(A|B) কত?$j$ and x.source_note = 'engine:AM2.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P(A|B) = P(A∩B)/P(B) = 0.2/0.4।
≈ 0.5।

অন্যগুলো কেন নয়:
- **ক:** এটা P(B|A)।
- **খ:** নির্ভরশীল ঘটনা — গুণফল নয়।
- **ঘ:** এটা P(A∪B)।

> P(A|B) = P(A) হলে A ও B স্বাধীন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P(A) = 0.6, P(B) = 0.3 এবং P(A∩B) = 0.2 হলে P(A|B) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.33"},{"key":"b","text":"0.7"},{"key":"c","text":"0.18"},{"key":"d","text":"0.67"}]$j$::jsonb, 'engine:AM2.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$P(A) = 0.6, P(B) = 0.3 এবং P(A∩B) = 0.2 হলে P(A|B) কত?$j$ and x.source_note = 'engine:AM2.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P(A|B) = P(A∩B)/P(B) = 0.2/0.3।
≈ 0.67।

অন্যগুলো কেন নয়:
- **ক:** এটা P(B|A)।
- **খ:** এটা P(A∪B)।
- **গ:** নির্ভরশীল ঘটনা — গুণফল নয়।

> P(A|B) = P(A) হলে A ও B স্বাধীন।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM2.10.4.t002', pg_temp.tid('hmath2', 10, 4), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM2.10.4.t002","topic":4,"level":3,"vars":{"a":{"set":[0.3,0.5,0.6]},"b":{"set":[0.2,0.4]}},"variants":[{"stems":["A ও B স্বাধীন ঘটনা; P(A) = {a}, P(B) = {b}। A অথবা B ঘটার সম্ভাবনা কত?"],"answer":"a + b - a*b","format":"r2","positive":true,"distractors":[{"expr":"a + b","why":"সাধারণ অংশ একবার বাদ দাও।"},{"expr":"a*b","why":"এটা উভয়ই ঘটার সম্ভাবনা।"},{"expr":"1 - a*b","why":"P(A∪B) = 1 − P(A')P(B')।"}],"solution":["স্বাধীন: P(A∩B) = {a} × {b} = {=a*b|r2}।","P(A∪B) = {a} + {b} − {=a*b|r2} = {=a + b - a*b|r2}।"]}],"concept":["স্বাধীন ঘটনায় P(A∩B) = P(A)P(B)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A ও B স্বাধীন ঘটনা; P(A) = 0.3, P(B) = 0.4। A অথবা B ঘটার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.7"},{"key":"b","text":"0.12"},{"key":"c","text":"0.58"},{"key":"d","text":"0.88"}]$j$::jsonb, 'engine:AM2.10.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$A ও B স্বাধীন ঘটনা; P(A) = 0.3, P(B) = 0.4। A অথবা B ঘটার সম্ভাবনা কত?$j$ and x.source_note = 'engine:AM2.10.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$স্বাধীন: P(A∩B) = 0.3 × 0.4 = 0.12।
P(A∪B) = 0.3 + 0.4 − 0.12 = 0.58।

অন্যগুলো কেন নয়:
- **ক:** সাধারণ অংশ একবার বাদ দাও।
- **খ:** এটা উভয়ই ঘটার সম্ভাবনা।
- **ঘ:** P(A∪B) = 1 − P(A')P(B')।

> স্বাধীন ঘটনায় P(A∩B) = P(A)P(B)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A ও B স্বাধীন ঘটনা; P(A) = 0.3, P(B) = 0.4। A অথবা B ঘটার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.88"},{"key":"b","text":"0.7"},{"key":"c","text":"0.58"},{"key":"d","text":"0.12"}]$j$::jsonb, 'engine:AM2.10.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$A ও B স্বাধীন ঘটনা; P(A) = 0.3, P(B) = 0.4। A অথবা B ঘটার সম্ভাবনা কত?$j$ and x.source_note = 'engine:AM2.10.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$স্বাধীন: P(A∩B) = 0.3 × 0.4 = 0.12।
P(A∪B) = 0.3 + 0.4 − 0.12 = 0.58।

অন্যগুলো কেন নয়:
- **ক:** P(A∪B) = 1 − P(A')P(B')।
- **খ:** সাধারণ অংশ একবার বাদ দাও।
- **ঘ:** এটা উভয়ই ঘটার সম্ভাবনা।

> স্বাধীন ঘটনায় P(A∩B) = P(A)P(B)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A ও B স্বাধীন ঘটনা; P(A) = 0.5, P(B) = 0.2। A অথবা B ঘটার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.1"},{"key":"b","text":"0.6"},{"key":"c","text":"0.7"},{"key":"d","text":"0.9"}]$j$::jsonb, 'engine:AM2.10.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$A ও B স্বাধীন ঘটনা; P(A) = 0.5, P(B) = 0.2। A অথবা B ঘটার সম্ভাবনা কত?$j$ and x.source_note = 'engine:AM2.10.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$স্বাধীন: P(A∩B) = 0.5 × 0.2 = 0.1।
P(A∪B) = 0.5 + 0.2 − 0.1 = 0.6।

অন্যগুলো কেন নয়:
- **ক:** এটা উভয়ই ঘটার সম্ভাবনা।
- **গ:** সাধারণ অংশ একবার বাদ দাও।
- **ঘ:** P(A∪B) = 1 − P(A')P(B')।

> স্বাধীন ঘটনায় P(A∩B) = P(A)P(B)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A ও B স্বাধীন ঘটনা; P(A) = 0.5, P(B) = 0.2। A অথবা B ঘটার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.7"},{"key":"b","text":"0.6"},{"key":"c","text":"0.9"},{"key":"d","text":"0.1"}]$j$::jsonb, 'engine:AM2.10.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$A ও B স্বাধীন ঘটনা; P(A) = 0.5, P(B) = 0.2। A অথবা B ঘটার সম্ভাবনা কত?$j$ and x.source_note = 'engine:AM2.10.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$স্বাধীন: P(A∩B) = 0.5 × 0.2 = 0.1।
P(A∪B) = 0.5 + 0.2 − 0.1 = 0.6।

অন্যগুলো কেন নয়:
- **ক:** সাধারণ অংশ একবার বাদ দাও।
- **গ:** P(A∪B) = 1 − P(A')P(B')।
- **ঘ:** এটা উভয়ই ঘটার সম্ভাবনা।

> স্বাধীন ঘটনায় P(A∩B) = P(A)P(B)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A ও B স্বাধীন ঘটনা; P(A) = 0.3, P(B) = 0.4। A অথবা B ঘটার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.88"},{"key":"b","text":"0.58"},{"key":"c","text":"0.12"},{"key":"d","text":"0.7"}]$j$::jsonb, 'engine:AM2.10.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$A ও B স্বাধীন ঘটনা; P(A) = 0.3, P(B) = 0.4। A অথবা B ঘটার সম্ভাবনা কত?$j$ and x.source_note = 'engine:AM2.10.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$স্বাধীন: P(A∩B) = 0.3 × 0.4 = 0.12।
P(A∪B) = 0.3 + 0.4 − 0.12 = 0.58।

অন্যগুলো কেন নয়:
- **ক:** P(A∪B) = 1 − P(A')P(B')।
- **গ:** এটা উভয়ই ঘটার সম্ভাবনা।
- **ঘ:** সাধারণ অংশ একবার বাদ দাও।

> স্বাধীন ঘটনায় P(A∩B) = P(A)P(B)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A ও B স্বাধীন ঘটনা; P(A) = 0.5, P(B) = 0.4। A অথবা B ঘটার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.2"},{"key":"b","text":"0.7"},{"key":"c","text":"0.9"},{"key":"d","text":"0.8"}]$j$::jsonb, 'engine:AM2.10.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$A ও B স্বাধীন ঘটনা; P(A) = 0.5, P(B) = 0.4। A অথবা B ঘটার সম্ভাবনা কত?$j$ and x.source_note = 'engine:AM2.10.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$স্বাধীন: P(A∩B) = 0.5 × 0.4 = 0.2।
P(A∪B) = 0.5 + 0.4 − 0.2 = 0.7।

অন্যগুলো কেন নয়:
- **ক:** এটা উভয়ই ঘটার সম্ভাবনা।
- **গ:** সাধারণ অংশ একবার বাদ দাও।
- **ঘ:** P(A∪B) = 1 − P(A')P(B')।

> স্বাধীন ঘটনায় P(A∩B) = P(A)P(B)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A ও B স্বাধীন ঘটনা; P(A) = 0.5, P(B) = 0.2। A অথবা B ঘটার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.6"},{"key":"b","text":"0.7"},{"key":"c","text":"0.1"},{"key":"d","text":"0.9"}]$j$::jsonb, 'engine:AM2.10.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$A ও B স্বাধীন ঘটনা; P(A) = 0.5, P(B) = 0.2। A অথবা B ঘটার সম্ভাবনা কত?$j$ and x.source_note = 'engine:AM2.10.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$স্বাধীন: P(A∩B) = 0.5 × 0.2 = 0.1।
P(A∪B) = 0.5 + 0.2 − 0.1 = 0.6।

অন্যগুলো কেন নয়:
- **খ:** সাধারণ অংশ একবার বাদ দাও।
- **গ:** এটা উভয়ই ঘটার সম্ভাবনা।
- **ঘ:** P(A∪B) = 1 − P(A')P(B')।

> স্বাধীন ঘটনায় P(A∩B) = P(A)P(B)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A ও B স্বাধীন ঘটনা; P(A) = 0.5, P(B) = 0.4। A অথবা B ঘটার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.8"},{"key":"b","text":"0.2"},{"key":"c","text":"0.7"},{"key":"d","text":"0.9"}]$j$::jsonb, 'engine:AM2.10.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$A ও B স্বাধীন ঘটনা; P(A) = 0.5, P(B) = 0.4। A অথবা B ঘটার সম্ভাবনা কত?$j$ and x.source_note = 'engine:AM2.10.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$স্বাধীন: P(A∩B) = 0.5 × 0.4 = 0.2।
P(A∪B) = 0.5 + 0.4 − 0.2 = 0.7।

অন্যগুলো কেন নয়:
- **ক:** P(A∪B) = 1 − P(A')P(B')।
- **খ:** এটা উভয়ই ঘটার সম্ভাবনা।
- **ঘ:** সাধারণ অংশ একবার বাদ দাও।

> স্বাধীন ঘটনায় P(A∩B) = P(A)P(B)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A ও B স্বাধীন ঘটনা; P(A) = 0.6, P(B) = 0.2। A অথবা B ঘটার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.12"},{"key":"b","text":"0.68"},{"key":"c","text":"0.8"},{"key":"d","text":"0.88"}]$j$::jsonb, 'engine:AM2.10.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$A ও B স্বাধীন ঘটনা; P(A) = 0.6, P(B) = 0.2। A অথবা B ঘটার সম্ভাবনা কত?$j$ and x.source_note = 'engine:AM2.10.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$স্বাধীন: P(A∩B) = 0.6 × 0.2 = 0.12।
P(A∪B) = 0.6 + 0.2 − 0.12 = 0.68।

অন্যগুলো কেন নয়:
- **ক:** এটা উভয়ই ঘটার সম্ভাবনা।
- **গ:** সাধারণ অংশ একবার বাদ দাও।
- **ঘ:** P(A∪B) = 1 − P(A')P(B')।

> স্বাধীন ঘটনায় P(A∩B) = P(A)P(B)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A ও B স্বাধীন ঘটনা; P(A) = 0.3, P(B) = 0.2। A অথবা B ঘটার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.44"},{"key":"b","text":"0.5"},{"key":"c","text":"0.06"},{"key":"d","text":"0.94"}]$j$::jsonb, 'engine:AM2.10.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$A ও B স্বাধীন ঘটনা; P(A) = 0.3, P(B) = 0.2। A অথবা B ঘটার সম্ভাবনা কত?$j$ and x.source_note = 'engine:AM2.10.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$স্বাধীন: P(A∩B) = 0.3 × 0.2 = 0.06।
P(A∪B) = 0.3 + 0.2 − 0.06 = 0.44।

অন্যগুলো কেন নয়:
- **খ:** সাধারণ অংশ একবার বাদ দাও।
- **গ:** এটা উভয়ই ঘটার সম্ভাবনা।
- **ঘ:** P(A∪B) = 1 − P(A')P(B')।

> স্বাধীন ঘটনায় P(A∩B) = P(A)P(B)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM2.10.1.t001', pg_temp.tid('hmath2', 10, 1), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM2.10.1.t001","topic":1,"level":3,"vars":{"m":{"set":[20,30,40]},"k":{"set":[2,3]},"c":{"set":[5,10]}},"variants":[{"stems":["কিছু সংখ্যার গড় {m}। প্রতিটি সংখ্যাকে {k} দিয়ে গুণ করে {c} যোগ করলে নতুন গড় কত?"],"answer":"k*m + c","format":"int","positive":true,"distractors":[{"expr":"m + c","why":"গুণও প্রভাব ফেলে।"},{"expr":"k*(m + c)","why":"আগে গুণ, তারপর যোগ।"},{"expr":"k*m","why":"যোগের প্রভাবও আছে।"}],"solution":["নতুন গড় = k × পুরনো গড় + c।","= {k}×{m} + {c} = {=k*m + c|int}।"]}],"concept":["পরিমিত ব্যবধানে শুধু গুণের প্রভাব থাকে (|k|σ), যোগের নয়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কিছু সংখ্যার গড় 30। প্রতিটি সংখ্যাকে 3 দিয়ে গুণ করে 5 যোগ করলে নতুন গড় কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"90"},{"key":"b","text":"105"},{"key":"c","text":"95"},{"key":"d","text":"35"}]$j$::jsonb, 'engine:AM2.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 1) and not exists (select 1 from questions x where x.body = $j$কিছু সংখ্যার গড় 30। প্রতিটি সংখ্যাকে 3 দিয়ে গুণ করে 5 যোগ করলে নতুন গড় কত?$j$ and x.source_note = 'engine:AM2.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$নতুন গড় = k × পুরনো গড় + c।
= 3×30 + 5 = 95।

অন্যগুলো কেন নয়:
- **ক:** যোগের প্রভাবও আছে।
- **খ:** আগে গুণ, তারপর যোগ।
- **ঘ:** গুণও প্রভাব ফেলে।

> পরিমিত ব্যবধানে শুধু গুণের প্রভাব থাকে (|k|σ), যোগের নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কিছু সংখ্যার গড় 20। প্রতিটি সংখ্যাকে 2 দিয়ে গুণ করে 10 যোগ করলে নতুন গড় কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"50"},{"key":"b","text":"30"},{"key":"c","text":"40"},{"key":"d","text":"60"}]$j$::jsonb, 'engine:AM2.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 1) and not exists (select 1 from questions x where x.body = $j$কিছু সংখ্যার গড় 20। প্রতিটি সংখ্যাকে 2 দিয়ে গুণ করে 10 যোগ করলে নতুন গড় কত?$j$ and x.source_note = 'engine:AM2.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$নতুন গড় = k × পুরনো গড় + c।
= 2×20 + 10 = 50।

অন্যগুলো কেন নয়:
- **খ:** গুণও প্রভাব ফেলে।
- **গ:** যোগের প্রভাবও আছে।
- **ঘ:** আগে গুণ, তারপর যোগ।

> পরিমিত ব্যবধানে শুধু গুণের প্রভাব থাকে (|k|σ), যোগের নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কিছু সংখ্যার গড় 30। প্রতিটি সংখ্যাকে 3 দিয়ে গুণ করে 5 যোগ করলে নতুন গড় কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"105"},{"key":"b","text":"35"},{"key":"c","text":"90"},{"key":"d","text":"95"}]$j$::jsonb, 'engine:AM2.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 1) and not exists (select 1 from questions x where x.body = $j$কিছু সংখ্যার গড় 30। প্রতিটি সংখ্যাকে 3 দিয়ে গুণ করে 5 যোগ করলে নতুন গড় কত?$j$ and x.source_note = 'engine:AM2.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$নতুন গড় = k × পুরনো গড় + c।
= 3×30 + 5 = 95।

অন্যগুলো কেন নয়:
- **ক:** আগে গুণ, তারপর যোগ।
- **খ:** গুণও প্রভাব ফেলে।
- **গ:** যোগের প্রভাবও আছে।

> পরিমিত ব্যবধানে শুধু গুণের প্রভাব থাকে (|k|σ), যোগের নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কিছু সংখ্যার গড় 20। প্রতিটি সংখ্যাকে 2 দিয়ে গুণ করে 5 যোগ করলে নতুন গড় কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"25"},{"key":"b","text":"40"},{"key":"c","text":"50"},{"key":"d","text":"45"}]$j$::jsonb, 'engine:AM2.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 1) and not exists (select 1 from questions x where x.body = $j$কিছু সংখ্যার গড় 20। প্রতিটি সংখ্যাকে 2 দিয়ে গুণ করে 5 যোগ করলে নতুন গড় কত?$j$ and x.source_note = 'engine:AM2.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$নতুন গড় = k × পুরনো গড় + c।
= 2×20 + 5 = 45।

অন্যগুলো কেন নয়:
- **ক:** গুণও প্রভাব ফেলে।
- **খ:** যোগের প্রভাবও আছে।
- **গ:** আগে গুণ, তারপর যোগ।

> পরিমিত ব্যবধানে শুধু গুণের প্রভাব থাকে (|k|σ), যোগের নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কিছু সংখ্যার গড় 40। প্রতিটি সংখ্যাকে 2 দিয়ে গুণ করে 10 যোগ করলে নতুন গড় কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"80"},{"key":"b","text":"100"},{"key":"c","text":"90"},{"key":"d","text":"50"}]$j$::jsonb, 'engine:AM2.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 1) and not exists (select 1 from questions x where x.body = $j$কিছু সংখ্যার গড় 40। প্রতিটি সংখ্যাকে 2 দিয়ে গুণ করে 10 যোগ করলে নতুন গড় কত?$j$ and x.source_note = 'engine:AM2.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$নতুন গড় = k × পুরনো গড় + c।
= 2×40 + 10 = 90।

অন্যগুলো কেন নয়:
- **ক:** যোগের প্রভাবও আছে।
- **খ:** আগে গুণ, তারপর যোগ।
- **ঘ:** গুণও প্রভাব ফেলে।

> পরিমিত ব্যবধানে শুধু গুণের প্রভাব থাকে (|k|σ), যোগের নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কিছু সংখ্যার গড় 20। প্রতিটি সংখ্যাকে 3 দিয়ে গুণ করে 5 যোগ করলে নতুন গড় কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"25"},{"key":"b","text":"65"},{"key":"c","text":"60"},{"key":"d","text":"75"}]$j$::jsonb, 'engine:AM2.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 1) and not exists (select 1 from questions x where x.body = $j$কিছু সংখ্যার গড় 20। প্রতিটি সংখ্যাকে 3 দিয়ে গুণ করে 5 যোগ করলে নতুন গড় কত?$j$ and x.source_note = 'engine:AM2.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$নতুন গড় = k × পুরনো গড় + c।
= 3×20 + 5 = 65।

অন্যগুলো কেন নয়:
- **ক:** গুণও প্রভাব ফেলে।
- **গ:** যোগের প্রভাবও আছে।
- **ঘ:** আগে গুণ, তারপর যোগ।

> পরিমিত ব্যবধানে শুধু গুণের প্রভাব থাকে (|k|σ), যোগের নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কিছু সংখ্যার গড় 30। প্রতিটি সংখ্যাকে 2 দিয়ে গুণ করে 5 যোগ করলে নতুন গড় কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"70"},{"key":"b","text":"65"},{"key":"c","text":"60"},{"key":"d","text":"35"}]$j$::jsonb, 'engine:AM2.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 1) and not exists (select 1 from questions x where x.body = $j$কিছু সংখ্যার গড় 30। প্রতিটি সংখ্যাকে 2 দিয়ে গুণ করে 5 যোগ করলে নতুন গড় কত?$j$ and x.source_note = 'engine:AM2.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$নতুন গড় = k × পুরনো গড় + c।
= 2×30 + 5 = 65।

অন্যগুলো কেন নয়:
- **ক:** আগে গুণ, তারপর যোগ।
- **গ:** যোগের প্রভাবও আছে।
- **ঘ:** গুণও প্রভাব ফেলে।

> পরিমিত ব্যবধানে শুধু গুণের প্রভাব থাকে (|k|σ), যোগের নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কিছু সংখ্যার গড় 20। প্রতিটি সংখ্যাকে 2 দিয়ে গুণ করে 5 যোগ করলে নতুন গড় কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"25"},{"key":"b","text":"40"},{"key":"c","text":"45"},{"key":"d","text":"50"}]$j$::jsonb, 'engine:AM2.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 1) and not exists (select 1 from questions x where x.body = $j$কিছু সংখ্যার গড় 20। প্রতিটি সংখ্যাকে 2 দিয়ে গুণ করে 5 যোগ করলে নতুন গড় কত?$j$ and x.source_note = 'engine:AM2.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$নতুন গড় = k × পুরনো গড় + c।
= 2×20 + 5 = 45।

অন্যগুলো কেন নয়:
- **ক:** গুণও প্রভাব ফেলে।
- **খ:** যোগের প্রভাবও আছে।
- **ঘ:** আগে গুণ, তারপর যোগ।

> পরিমিত ব্যবধানে শুধু গুণের প্রভাব থাকে (|k|σ), যোগের নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কিছু সংখ্যার গড় 20। প্রতিটি সংখ্যাকে 2 দিয়ে গুণ করে 10 যোগ করলে নতুন গড় কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"50"},{"key":"b","text":"30"},{"key":"c","text":"60"},{"key":"d","text":"40"}]$j$::jsonb, 'engine:AM2.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 1) and not exists (select 1 from questions x where x.body = $j$কিছু সংখ্যার গড় 20। প্রতিটি সংখ্যাকে 2 দিয়ে গুণ করে 10 যোগ করলে নতুন গড় কত?$j$ and x.source_note = 'engine:AM2.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$নতুন গড় = k × পুরনো গড় + c।
= 2×20 + 10 = 50।

অন্যগুলো কেন নয়:
- **খ:** গুণও প্রভাব ফেলে।
- **গ:** আগে গুণ, তারপর যোগ।
- **ঘ:** যোগের প্রভাবও আছে।

> পরিমিত ব্যবধানে শুধু গুণের প্রভাব থাকে (|k|σ), যোগের নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কিছু সংখ্যার গড় 20। প্রতিটি সংখ্যাকে 3 দিয়ে গুণ করে 10 যোগ করলে নতুন গড় কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"30"},{"key":"b","text":"70"},{"key":"c","text":"90"},{"key":"d","text":"60"}]$j$::jsonb, 'engine:AM2.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 1) and not exists (select 1 from questions x where x.body = $j$কিছু সংখ্যার গড় 20। প্রতিটি সংখ্যাকে 3 দিয়ে গুণ করে 10 যোগ করলে নতুন গড় কত?$j$ and x.source_note = 'engine:AM2.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$নতুন গড় = k × পুরনো গড় + c।
= 3×20 + 10 = 70।

অন্যগুলো কেন নয়:
- **ক:** গুণও প্রভাব ফেলে।
- **গ:** আগে গুণ, তারপর যোগ।
- **ঘ:** যোগের প্রভাবও আছে।

> পরিমিত ব্যবধানে শুধু গুণের প্রভাব থাকে (|k|σ), যোগের নয়।$j$ from q;
