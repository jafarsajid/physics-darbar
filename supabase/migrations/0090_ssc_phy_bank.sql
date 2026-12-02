-- SSC Physics: board-standard MCQ bank, all 14 chapters
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.1.1.q001', pg_temp.tid('ssc_phy', 1, 1), 'theory', 1, 'board', 'bn', $j${"kind":"theory","id":"SP.1.1.q001","topic":1,"level":1,"stems":["নিচের কোনটি মৌলিক রাশি?"],"options":["তাপমাত্রা","বল","বেগ","চাপ"],"answer":0,"why_wrong":{"1":"বল = ভর × ত্বরণ — লব্ধ রাশি।","2":"বেগ = সরণ/সময় — লব্ধ।","3":"চাপ = বল/ক্ষেত্রফল — লব্ধ।"},"explanation":["সাতটি মৌলিক রাশি: দৈর্ঘ্য, ভর, সময়, তাপমাত্রা, তড়িৎ প্রবাহ, দীপন তীব্রতা, পদার্থের পরিমাণ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোনটি মৌলিক রাশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"বেগ"},{"key":"b","text":"চাপ"},{"key":"c","text":"বল"},{"key":"d","text":"তাপমাত্রা"}]$j$::jsonb, 'engine:SP.1.1.q001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 1, 1) and not exists (select 1 from questions x where x.body = $j$নিচের কোনটি মৌলিক রাশি?$j$ and x.source_note = 'engine:SP.1.1.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সাতটি মৌলিক রাশি: দৈর্ঘ্য, ভর, সময়, তাপমাত্রা, তড়িৎ প্রবাহ, দীপন তীব্রতা, পদার্থের পরিমাণ।

অন্যগুলো কেন নয়:
- **ক:** বেগ = সরণ/সময় — লব্ধ।
- **খ:** চাপ = বল/ক্ষেত্রফল — লব্ধ।
- **গ:** বল = ভর × ত্বরণ — লব্ধ রাশি।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.1.1.q002', pg_temp.tid('ssc_phy', 1, 1), 'theory', 1, 'board', 'bn', $j${"kind":"theory","id":"SP.1.1.q002","topic":1,"level":1,"stems":["বলের SI একক কোনটি?"],"options":["নিউটন","জুল","ওয়াট","প্যাসকেল"],"answer":0,"why_wrong":{"1":"জুল কাজ/শক্তির একক।","2":"ওয়াট ক্ষমতার একক।","3":"প্যাসকেল চাপের একক।"},"explanation":["1 N = 1 kg m s⁻²।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বলের SI একক কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"প্যাসকেল"},{"key":"b","text":"নিউটন"},{"key":"c","text":"ওয়াট"},{"key":"d","text":"জুল"}]$j$::jsonb, 'engine:SP.1.1.q002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 1, 1) and not exists (select 1 from questions x where x.body = $j$বলের SI একক কোনটি?$j$ and x.source_note = 'engine:SP.1.1.q002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$1 N = 1 kg m s⁻²।

অন্যগুলো কেন নয়:
- **ক:** প্যাসকেল চাপের একক।
- **গ:** ওয়াট ক্ষমতার একক।
- **ঘ:** জুল কাজ/শক্তির একক।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.1.2.t001', pg_temp.tid('ssc_phy', 1, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"SP.1.2.t001","topic":2,"level":2,"vars":{"n":{"set":[10,20]},"M":{"set":[3,5,7]},"v":{"set":[4,6,8]}},"variants":[{"stems":["একটি ভার্নিয়ার স্কেলের {n} ভাগ প্রধান স্কেলের {=n-1|int} মিলিমিটারের সমান। প্রধান স্কেল পাঠ {M} cm ও ভার্নিয়ার সমপাতন {v} হলে দৈর্ঘ্য কত cm?"],"answer":"M + v/(10*n)","format":"r2","positive":true,"distractors":[{"expr":"M + v/n","why":"ভার্নিয়ার ধ্রুবক 1/n mm = 1/(10n) cm।"},{"expr":"M + v/100","why":"ভার্নিয়ার ধ্রুবক হিসাব করো।"},{"expr":"M + v*n/1000","why":"পাঠ = প্রধান + সমপাতন × ধ্রুবক।"}],"solution":["ভার্নিয়ার ধ্রুবক = 1 mm/{n} = {=1/(10*n)|r2} cm।","দৈর্ঘ্য = {M} + {v} × {=1/(10*n)|r2} = {=M + v/(10*n)|r2} cm।"],"unit":"cm"}],"concept":["ভার্নিয়ার ধ্রুবক = প্রধান স্কেলের ক্ষুদ্রতম ভাগ ÷ ভার্নিয়ারের ভাগ সংখ্যা।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ভার্নিয়ার স্কেলের 10 ভাগ প্রধান স্কেলের 9 মিলিমিটারের সমান। প্রধান স্কেল পাঠ 5 cm ও ভার্নিয়ার সমপাতন 6 হলে দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5.06 cm"},{"key":"b","text":"10.12 cm"},{"key":"c","text":"2.53 cm"},{"key":"d","text":"5.6 cm"}]$j$::jsonb, 'engine:SP.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 1, 2) and not exists (select 1 from questions x where x.body = $j$একটি ভার্নিয়ার স্কেলের 10 ভাগ প্রধান স্কেলের 9 মিলিমিটারের সমান। প্রধান স্কেল পাঠ 5 cm ও ভার্নিয়ার সমপাতন 6 হলে দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:SP.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ভার্নিয়ার ধ্রুবক = 1 mm/10 = 0.01 cm।
দৈর্ঘ্য = 5 + 6 × 0.01 = 5.06 cm।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** ভার্নিয়ার ধ্রুবক 1/n mm = 1/(10n) cm।

> ভার্নিয়ার ধ্রুবক = প্রধান স্কেলের ক্ষুদ্রতম ভাগ ÷ ভার্নিয়ারের ভাগ সংখ্যা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ভার্নিয়ার স্কেলের 10 ভাগ প্রধান স্কেলের 9 মিলিমিটারের সমান। প্রধান স্কেল পাঠ 7 cm ও ভার্নিয়ার সমপাতন 6 হলে দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7.06 cm"},{"key":"b","text":"14.12 cm"},{"key":"c","text":"3.53 cm"},{"key":"d","text":"7.6 cm"}]$j$::jsonb, 'engine:SP.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 1, 2) and not exists (select 1 from questions x where x.body = $j$একটি ভার্নিয়ার স্কেলের 10 ভাগ প্রধান স্কেলের 9 মিলিমিটারের সমান। প্রধান স্কেল পাঠ 7 cm ও ভার্নিয়ার সমপাতন 6 হলে দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:SP.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ভার্নিয়ার ধ্রুবক = 1 mm/10 = 0.01 cm।
দৈর্ঘ্য = 7 + 6 × 0.01 = 7.06 cm।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** ভার্নিয়ার ধ্রুবক 1/n mm = 1/(10n) cm।

> ভার্নিয়ার ধ্রুবক = প্রধান স্কেলের ক্ষুদ্রতম ভাগ ÷ ভার্নিয়ারের ভাগ সংখ্যা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ভার্নিয়ার স্কেলের 10 ভাগ প্রধান স্কেলের 9 মিলিমিটারের সমান। প্রধান স্কেল পাঠ 7 cm ও ভার্নিয়ার সমপাতন 6 হলে দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7.06 cm"},{"key":"b","text":"14.12 cm"},{"key":"c","text":"7.6 cm"},{"key":"d","text":"3.53 cm"}]$j$::jsonb, 'engine:SP.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 1, 2) and not exists (select 1 from questions x where x.body = $j$একটি ভার্নিয়ার স্কেলের 10 ভাগ প্রধান স্কেলের 9 মিলিমিটারের সমান। প্রধান স্কেল পাঠ 7 cm ও ভার্নিয়ার সমপাতন 6 হলে দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:SP.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ভার্নিয়ার ধ্রুবক = 1 mm/10 = 0.01 cm।
দৈর্ঘ্য = 7 + 6 × 0.01 = 7.06 cm।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** ভার্নিয়ার ধ্রুবক 1/n mm = 1/(10n) cm।
- **ঘ:** A common slip value — recheck each step.

> ভার্নিয়ার ধ্রুবক = প্রধান স্কেলের ক্ষুদ্রতম ভাগ ÷ ভার্নিয়ারের ভাগ সংখ্যা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ভার্নিয়ার স্কেলের 10 ভাগ প্রধান স্কেলের 9 মিলিমিটারের সমান। প্রধান স্কেল পাঠ 5 cm ও ভার্নিয়ার সমপাতন 4 হলে দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10.08 cm"},{"key":"b","text":"5.4 cm"},{"key":"c","text":"5.04 cm"},{"key":"d","text":"2.52 cm"}]$j$::jsonb, 'engine:SP.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 1, 2) and not exists (select 1 from questions x where x.body = $j$একটি ভার্নিয়ার স্কেলের 10 ভাগ প্রধান স্কেলের 9 মিলিমিটারের সমান। প্রধান স্কেল পাঠ 5 cm ও ভার্নিয়ার সমপাতন 4 হলে দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:SP.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ভার্নিয়ার ধ্রুবক = 1 mm/10 = 0.01 cm।
দৈর্ঘ্য = 5 + 4 × 0.01 = 5.04 cm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** ভার্নিয়ার ধ্রুবক 1/n mm = 1/(10n) cm।
- **ঘ:** A common slip value — recheck each step.

> ভার্নিয়ার ধ্রুবক = প্রধান স্কেলের ক্ষুদ্রতম ভাগ ÷ ভার্নিয়ারের ভাগ সংখ্যা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ভার্নিয়ার স্কেলের 10 ভাগ প্রধান স্কেলের 9 মিলিমিটারের সমান। প্রধান স্কেল পাঠ 7 cm ও ভার্নিয়ার সমপাতন 6 হলে দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7.06 cm"},{"key":"b","text":"3.53 cm"},{"key":"c","text":"14.12 cm"},{"key":"d","text":"7.6 cm"}]$j$::jsonb, 'engine:SP.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 1, 2) and not exists (select 1 from questions x where x.body = $j$একটি ভার্নিয়ার স্কেলের 10 ভাগ প্রধান স্কেলের 9 মিলিমিটারের সমান। প্রধান স্কেল পাঠ 7 cm ও ভার্নিয়ার সমপাতন 6 হলে দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:SP.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ভার্নিয়ার ধ্রুবক = 1 mm/10 = 0.01 cm।
দৈর্ঘ্য = 7 + 6 × 0.01 = 7.06 cm।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** ভার্নিয়ার ধ্রুবক 1/n mm = 1/(10n) cm।

> ভার্নিয়ার ধ্রুবক = প্রধান স্কেলের ক্ষুদ্রতম ভাগ ÷ ভার্নিয়ারের ভাগ সংখ্যা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ভার্নিয়ার স্কেলের 10 ভাগ প্রধান স্কেলের 9 মিলিমিটারের সমান। প্রধান স্কেল পাঠ 7 cm ও ভার্নিয়ার সমপাতন 8 হলে দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7.08 cm"},{"key":"b","text":"7.8 cm"},{"key":"c","text":"14.16 cm"},{"key":"d","text":"3.54 cm"}]$j$::jsonb, 'engine:SP.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 1, 2) and not exists (select 1 from questions x where x.body = $j$একটি ভার্নিয়ার স্কেলের 10 ভাগ প্রধান স্কেলের 9 মিলিমিটারের সমান। প্রধান স্কেল পাঠ 7 cm ও ভার্নিয়ার সমপাতন 8 হলে দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:SP.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ভার্নিয়ার ধ্রুবক = 1 mm/10 = 0.01 cm।
দৈর্ঘ্য = 7 + 8 × 0.01 = 7.08 cm।

অন্যগুলো কেন নয়:
- **খ:** ভার্নিয়ার ধ্রুবক 1/n mm = 1/(10n) cm।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> ভার্নিয়ার ধ্রুবক = প্রধান স্কেলের ক্ষুদ্রতম ভাগ ÷ ভার্নিয়ারের ভাগ সংখ্যা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ভার্নিয়ার স্কেলের 20 ভাগ প্রধান স্কেলের 19 মিলিমিটারের সমান। প্রধান স্কেল পাঠ 3 cm ও ভার্নিয়ার সমপাতন 4 হলে দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3.2 cm"},{"key":"b","text":"3.04 cm"},{"key":"c","text":"3.08 cm"},{"key":"d","text":"3.02 cm"}]$j$::jsonb, 'engine:SP.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 1, 2) and not exists (select 1 from questions x where x.body = $j$একটি ভার্নিয়ার স্কেলের 20 ভাগ প্রধান স্কেলের 19 মিলিমিটারের সমান। প্রধান স্কেল পাঠ 3 cm ও ভার্নিয়ার সমপাতন 4 হলে দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:SP.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ভার্নিয়ার ধ্রুবক = 1 mm/20 = 0.01 cm।
দৈর্ঘ্য = 3 + 4 × 0.01 = 3.02 cm।

অন্যগুলো কেন নয়:
- **ক:** ভার্নিয়ার ধ্রুবক 1/n mm = 1/(10n) cm।
- **খ:** ভার্নিয়ার ধ্রুবক হিসাব করো।
- **গ:** পাঠ = প্রধান + সমপাতন × ধ্রুবক।

> ভার্নিয়ার ধ্রুবক = প্রধান স্কেলের ক্ষুদ্রতম ভাগ ÷ ভার্নিয়ারের ভাগ সংখ্যা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ভার্নিয়ার স্কেলের 10 ভাগ প্রধান স্কেলের 9 মিলিমিটারের সমান। প্রধান স্কেল পাঠ 5 cm ও ভার্নিয়ার সমপাতন 8 হলে দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.54 cm"},{"key":"b","text":"5.08 cm"},{"key":"c","text":"10.16 cm"},{"key":"d","text":"5.8 cm"}]$j$::jsonb, 'engine:SP.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 1, 2) and not exists (select 1 from questions x where x.body = $j$একটি ভার্নিয়ার স্কেলের 10 ভাগ প্রধান স্কেলের 9 মিলিমিটারের সমান। প্রধান স্কেল পাঠ 5 cm ও ভার্নিয়ার সমপাতন 8 হলে দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:SP.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ভার্নিয়ার ধ্রুবক = 1 mm/10 = 0.01 cm।
দৈর্ঘ্য = 5 + 8 × 0.01 = 5.08 cm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** ভার্নিয়ার ধ্রুবক 1/n mm = 1/(10n) cm।

> ভার্নিয়ার ধ্রুবক = প্রধান স্কেলের ক্ষুদ্রতম ভাগ ÷ ভার্নিয়ারের ভাগ সংখ্যা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ভার্নিয়ার স্কেলের 20 ভাগ প্রধান স্কেলের 19 মিলিমিটারের সমান। প্রধান স্কেল পাঠ 3 cm ও ভার্নিয়ার সমপাতন 8 হলে দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3.4 cm"},{"key":"b","text":"3.04 cm"},{"key":"c","text":"3.16 cm"},{"key":"d","text":"3.08 cm"}]$j$::jsonb, 'engine:SP.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 1, 2) and not exists (select 1 from questions x where x.body = $j$একটি ভার্নিয়ার স্কেলের 20 ভাগ প্রধান স্কেলের 19 মিলিমিটারের সমান। প্রধান স্কেল পাঠ 3 cm ও ভার্নিয়ার সমপাতন 8 হলে দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:SP.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ভার্নিয়ার ধ্রুবক = 1 mm/20 = 0.01 cm।
দৈর্ঘ্য = 3 + 8 × 0.01 = 3.04 cm।

অন্যগুলো কেন নয়:
- **ক:** ভার্নিয়ার ধ্রুবক 1/n mm = 1/(10n) cm।
- **গ:** পাঠ = প্রধান + সমপাতন × ধ্রুবক।
- **ঘ:** ভার্নিয়ার ধ্রুবক হিসাব করো।

> ভার্নিয়ার ধ্রুবক = প্রধান স্কেলের ক্ষুদ্রতম ভাগ ÷ ভার্নিয়ারের ভাগ সংখ্যা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ভার্নিয়ার স্কেলের 20 ভাগ প্রধান স্কেলের 19 মিলিমিটারের সমান। প্রধান স্কেল পাঠ 5 cm ও ভার্নিয়ার সমপাতন 6 হলে দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5.3 cm"},{"key":"b","text":"5.03 cm"},{"key":"c","text":"5.12 cm"},{"key":"d","text":"5.06 cm"}]$j$::jsonb, 'engine:SP.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 1, 2) and not exists (select 1 from questions x where x.body = $j$একটি ভার্নিয়ার স্কেলের 20 ভাগ প্রধান স্কেলের 19 মিলিমিটারের সমান। প্রধান স্কেল পাঠ 5 cm ও ভার্নিয়ার সমপাতন 6 হলে দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:SP.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ভার্নিয়ার ধ্রুবক = 1 mm/20 = 0.01 cm।
দৈর্ঘ্য = 5 + 6 × 0.01 = 5.03 cm।

অন্যগুলো কেন নয়:
- **ক:** ভার্নিয়ার ধ্রুবক 1/n mm = 1/(10n) cm।
- **গ:** পাঠ = প্রধান + সমপাতন × ধ্রুবক।
- **ঘ:** ভার্নিয়ার ধ্রুবক হিসাব করো।

> ভার্নিয়ার ধ্রুবক = প্রধান স্কেলের ক্ষুদ্রতম ভাগ ÷ ভার্নিয়ারের ভাগ সংখ্যা।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.1.2.t002', pg_temp.tid('ssc_phy', 1, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"SP.1.2.t002","topic":2,"level":2,"vars":{"p":{"set":[0.5,1]},"N":{"set":[50,100]}},"variants":[{"stems":["একটি স্ক্রু গজের পিচ {p} mm এবং বৃত্তাকার স্কেলে {N}টি ভাগ। লঘিষ্ঠ গণন কত mm?"],"answer":"p/N","format":"sig3","positive":true,"distractors":[{"expr":"N/p","why":"লঘিষ্ঠ গণন = পিচ/ভাগ সংখ্যা।"},{"expr":"p*N","why":"ভাগ করতে হবে।"},{"expr":"p/N*10","why":"mm এককেই থাকবে।"}],"solution":["লঘিষ্ঠ গণন = পিচ ÷ বৃত্তাকার স্কেলের ভাগ = {p}/{N}।","= {=p/N|sig3} mm।"],"unit":"mm"}],"concept":["লঘিষ্ঠ গণন যত ছোট, পরিমাপ তত সূক্ষ্ম।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্ক্রু গজের পিচ 0.5 mm এবং বৃত্তাকার স্কেলে 100টি ভাগ। লঘিষ্ঠ গণন কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50 mm"},{"key":"b","text":"200 mm"},{"key":"c","text":"0.05 mm"},{"key":"d","text":"0.005 mm"}]$j$::jsonb, 'engine:SP.1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 1, 2) and not exists (select 1 from questions x where x.body = $j$একটি স্ক্রু গজের পিচ 0.5 mm এবং বৃত্তাকার স্কেলে 100টি ভাগ। লঘিষ্ঠ গণন কত mm?$j$ and x.source_note = 'engine:SP.1.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$লঘিষ্ঠ গণন = পিচ ÷ বৃত্তাকার স্কেলের ভাগ = 0.5/100।
= 0.005 mm।

অন্যগুলো কেন নয়:
- **ক:** ভাগ করতে হবে।
- **খ:** লঘিষ্ঠ গণন = পিচ/ভাগ সংখ্যা।
- **গ:** mm এককেই থাকবে।

> লঘিষ্ঠ গণন যত ছোট, পরিমাপ তত সূক্ষ্ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্ক্রু গজের পিচ 1 mm এবং বৃত্তাকার স্কেলে 50টি ভাগ। লঘিষ্ঠ গণন কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.2 mm"},{"key":"b","text":"50 mm"},{"key":"c","text":"0.02 mm"},{"key":"d","text":"0.04 mm"}]$j$::jsonb, 'engine:SP.1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 1, 2) and not exists (select 1 from questions x where x.body = $j$একটি স্ক্রু গজের পিচ 1 mm এবং বৃত্তাকার স্কেলে 50টি ভাগ। লঘিষ্ঠ গণন কত mm?$j$ and x.source_note = 'engine:SP.1.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$লঘিষ্ঠ গণন = পিচ ÷ বৃত্তাকার স্কেলের ভাগ = 1/50।
= 0.02 mm।

অন্যগুলো কেন নয়:
- **ক:** mm এককেই থাকবে।
- **খ:** লঘিষ্ঠ গণন = পিচ/ভাগ সংখ্যা।
- **ঘ:** A common slip value — recheck each step.

> লঘিষ্ঠ গণন যত ছোট, পরিমাপ তত সূক্ষ্ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্ক্রু গজের পিচ 0.5 mm এবং বৃত্তাকার স্কেলে 50টি ভাগ। লঘিষ্ঠ গণন কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100 mm"},{"key":"b","text":"0.1 mm"},{"key":"c","text":"0.01 mm"},{"key":"d","text":"25 mm"}]$j$::jsonb, 'engine:SP.1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 1, 2) and not exists (select 1 from questions x where x.body = $j$একটি স্ক্রু গজের পিচ 0.5 mm এবং বৃত্তাকার স্কেলে 50টি ভাগ। লঘিষ্ঠ গণন কত mm?$j$ and x.source_note = 'engine:SP.1.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$লঘিষ্ঠ গণন = পিচ ÷ বৃত্তাকার স্কেলের ভাগ = 0.5/50।
= 0.01 mm।

অন্যগুলো কেন নয়:
- **ক:** লঘিষ্ঠ গণন = পিচ/ভাগ সংখ্যা।
- **খ:** mm এককেই থাকবে।
- **ঘ:** ভাগ করতে হবে।

> লঘিষ্ঠ গণন যত ছোট, পরিমাপ তত সূক্ষ্ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্ক্রু গজের পিচ 1 mm এবং বৃত্তাকার স্কেলে 100টি ভাগ। লঘিষ্ঠ গণন কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100 mm"},{"key":"b","text":"0.01 mm"},{"key":"c","text":"0.1 mm"},{"key":"d","text":"0.02 mm"}]$j$::jsonb, 'engine:SP.1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 1, 2) and not exists (select 1 from questions x where x.body = $j$একটি স্ক্রু গজের পিচ 1 mm এবং বৃত্তাকার স্কেলে 100টি ভাগ। লঘিষ্ঠ গণন কত mm?$j$ and x.source_note = 'engine:SP.1.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$লঘিষ্ঠ গণন = পিচ ÷ বৃত্তাকার স্কেলের ভাগ = 1/100।
= 0.01 mm।

অন্যগুলো কেন নয়:
- **ক:** লঘিষ্ঠ গণন = পিচ/ভাগ সংখ্যা।
- **গ:** mm এককেই থাকবে।
- **ঘ:** A common slip value — recheck each step.

> লঘিষ্ঠ গণন যত ছোট, পরিমাপ তত সূক্ষ্ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্ক্রু গজের পিচ 0.5 mm এবং বৃত্তাকার স্কেলে 100টি ভাগ। লঘিষ্ঠ গণন কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50 mm"},{"key":"b","text":"0.005 mm"},{"key":"c","text":"200 mm"},{"key":"d","text":"0.05 mm"}]$j$::jsonb, 'engine:SP.1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 1, 2) and not exists (select 1 from questions x where x.body = $j$একটি স্ক্রু গজের পিচ 0.5 mm এবং বৃত্তাকার স্কেলে 100টি ভাগ। লঘিষ্ঠ গণন কত mm?$j$ and x.source_note = 'engine:SP.1.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$লঘিষ্ঠ গণন = পিচ ÷ বৃত্তাকার স্কেলের ভাগ = 0.5/100।
= 0.005 mm।

অন্যগুলো কেন নয়:
- **ক:** ভাগ করতে হবে।
- **গ:** লঘিষ্ঠ গণন = পিচ/ভাগ সংখ্যা।
- **ঘ:** mm এককেই থাকবে।

> লঘিষ্ঠ গণন যত ছোট, পরিমাপ তত সূক্ষ্ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্ক্রু গজের পিচ 1 mm এবং বৃত্তাকার স্কেলে 50টি ভাগ। লঘিষ্ঠ গণন কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.02 mm"},{"key":"b","text":"50 mm"},{"key":"c","text":"0.04 mm"},{"key":"d","text":"0.2 mm"}]$j$::jsonb, 'engine:SP.1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 1, 2) and not exists (select 1 from questions x where x.body = $j$একটি স্ক্রু গজের পিচ 1 mm এবং বৃত্তাকার স্কেলে 50টি ভাগ। লঘিষ্ঠ গণন কত mm?$j$ and x.source_note = 'engine:SP.1.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$লঘিষ্ঠ গণন = পিচ ÷ বৃত্তাকার স্কেলের ভাগ = 1/50।
= 0.02 mm।

অন্যগুলো কেন নয়:
- **খ:** লঘিষ্ঠ গণন = পিচ/ভাগ সংখ্যা।
- **গ:** A common slip value — recheck each step.
- **ঘ:** mm এককেই থাকবে।

> লঘিষ্ঠ গণন যত ছোট, পরিমাপ তত সূক্ষ্ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্ক্রু গজের পিচ 0.5 mm এবং বৃত্তাকার স্কেলে 50টি ভাগ। লঘিষ্ঠ গণন কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"25 mm"},{"key":"b","text":"0.1 mm"},{"key":"c","text":"100 mm"},{"key":"d","text":"0.01 mm"}]$j$::jsonb, 'engine:SP.1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 1, 2) and not exists (select 1 from questions x where x.body = $j$একটি স্ক্রু গজের পিচ 0.5 mm এবং বৃত্তাকার স্কেলে 50টি ভাগ। লঘিষ্ঠ গণন কত mm?$j$ and x.source_note = 'engine:SP.1.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$লঘিষ্ঠ গণন = পিচ ÷ বৃত্তাকার স্কেলের ভাগ = 0.5/50।
= 0.01 mm।

অন্যগুলো কেন নয়:
- **ক:** ভাগ করতে হবে।
- **খ:** mm এককেই থাকবে।
- **গ:** লঘিষ্ঠ গণন = পিচ/ভাগ সংখ্যা।

> লঘিষ্ঠ গণন যত ছোট, পরিমাপ তত সূক্ষ্ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্ক্রু গজের পিচ 1 mm এবং বৃত্তাকার স্কেলে 50টি ভাগ। লঘিষ্ঠ গণন কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.04 mm"},{"key":"b","text":"0.2 mm"},{"key":"c","text":"0.02 mm"},{"key":"d","text":"50 mm"}]$j$::jsonb, 'engine:SP.1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 1, 2) and not exists (select 1 from questions x where x.body = $j$একটি স্ক্রু গজের পিচ 1 mm এবং বৃত্তাকার স্কেলে 50টি ভাগ। লঘিষ্ঠ গণন কত mm?$j$ and x.source_note = 'engine:SP.1.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$লঘিষ্ঠ গণন = পিচ ÷ বৃত্তাকার স্কেলের ভাগ = 1/50।
= 0.02 mm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** mm এককেই থাকবে।
- **ঘ:** লঘিষ্ঠ গণন = পিচ/ভাগ সংখ্যা।

> লঘিষ্ঠ গণন যত ছোট, পরিমাপ তত সূক্ষ্ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্ক্রু গজের পিচ 0.5 mm এবং বৃত্তাকার স্কেলে 100টি ভাগ। লঘিষ্ঠ গণন কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.005 mm"},{"key":"b","text":"200 mm"},{"key":"c","text":"0.05 mm"},{"key":"d","text":"50 mm"}]$j$::jsonb, 'engine:SP.1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 1, 2) and not exists (select 1 from questions x where x.body = $j$একটি স্ক্রু গজের পিচ 0.5 mm এবং বৃত্তাকার স্কেলে 100টি ভাগ। লঘিষ্ঠ গণন কত mm?$j$ and x.source_note = 'engine:SP.1.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$লঘিষ্ঠ গণন = পিচ ÷ বৃত্তাকার স্কেলের ভাগ = 0.5/100।
= 0.005 mm।

অন্যগুলো কেন নয়:
- **খ:** লঘিষ্ঠ গণন = পিচ/ভাগ সংখ্যা।
- **গ:** mm এককেই থাকবে।
- **ঘ:** ভাগ করতে হবে।

> লঘিষ্ঠ গণন যত ছোট, পরিমাপ তত সূক্ষ্ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্ক্রু গজের পিচ 1 mm এবং বৃত্তাকার স্কেলে 50টি ভাগ। লঘিষ্ঠ গণন কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.2 mm"},{"key":"b","text":"0.04 mm"},{"key":"c","text":"0.02 mm"},{"key":"d","text":"50 mm"}]$j$::jsonb, 'engine:SP.1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 1, 2) and not exists (select 1 from questions x where x.body = $j$একটি স্ক্রু গজের পিচ 1 mm এবং বৃত্তাকার স্কেলে 50টি ভাগ। লঘিষ্ঠ গণন কত mm?$j$ and x.source_note = 'engine:SP.1.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$লঘিষ্ঠ গণন = পিচ ÷ বৃত্তাকার স্কেলের ভাগ = 1/50।
= 0.02 mm।

অন্যগুলো কেন নয়:
- **ক:** mm এককেই থাকবে।
- **খ:** A common slip value — recheck each step.
- **ঘ:** লঘিষ্ঠ গণন = পিচ/ভাগ সংখ্যা।

> লঘিষ্ঠ গণন যত ছোট, পরিমাপ তত সূক্ষ্ম।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.1.3.q001', pg_temp.tid('ssc_phy', 1, 3), 'theory', 1, 'board', 'bn', $j${"kind":"theory","id":"SP.1.3.q001","topic":3,"level":1,"stems":["0.00056 সংখ্যাটিকে বৈজ্ঞানিক প্রতীকে লিখলে কোনটি হয়?"],"options":["5.6×10⁻⁴","5.6×10⁻³","56×10⁻⁵","0.56×10⁻⁴"],"answer":0,"why_wrong":{"1":"দশমিক 4 ঘর ডানে সরেছে।","2":"বৈজ্ঞানিক প্রতীকে প্রথম অংশ 1 থেকে 10-এর মধ্যে।","3":"0.56 এর মান 1-এর কম।"},"explanation":["a × 10ⁿ যেখানে 1 ≤ a < 10।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.00056 সংখ্যাটিকে বৈজ্ঞানিক প্রতীকে লিখলে কোনটি হয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"5.6×10⁻⁴"},{"key":"b","text":"0.56×10⁻⁴"},{"key":"c","text":"56×10⁻⁵"},{"key":"d","text":"5.6×10⁻³"}]$j$::jsonb, 'engine:SP.1.3.q001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 1, 3) and not exists (select 1 from questions x where x.body = $j$0.00056 সংখ্যাটিকে বৈজ্ঞানিক প্রতীকে লিখলে কোনটি হয়?$j$ and x.source_note = 'engine:SP.1.3.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a × 10ⁿ যেখানে 1 ≤ a < 10।

অন্যগুলো কেন নয়:
- **খ:** 0.56 এর মান 1-এর কম।
- **গ:** বৈজ্ঞানিক প্রতীকে প্রথম অংশ 1 থেকে 10-এর মধ্যে।
- **ঘ:** দশমিক 4 ঘর ডানে সরেছে।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.2.2.t001', pg_temp.tid('ssc_phy', 2, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"SP.2.2.t001","topic":2,"level":2,"vars":{"d":{"set":[100,150,200,300]},"t":{"set":[10,20,25]}},"variants":[{"stems":["একজন সাইক্লিস্ট {t} s-এ {d} m পথ অতিক্রম করল। তার গড় দ্রুতি কত m/s?"],"answer":"d/t","format":"r2","positive":true,"distractors":[{"expr":"t/d","why":"দ্রুতি = দূরত্ব/সময়।"},{"expr":"d*t","why":"ভাগ করতে হবে।"},{"expr":"d/t*3.6","why":"km/h চাওয়া হয়নি।"}],"solution":["গড় দ্রুতি = {d}/{t}।","= {=d/t|r2} m/s।"],"unit":"m/s"}],"concept":["দ্রুতি স্কেলার, বেগ ভেক্টর।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন সাইক্লিস্ট 10 s-এ 200 m পথ অতিক্রম করল। তার গড় দ্রুতি কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.05 m/s"},{"key":"b","text":"20 m/s"},{"key":"c","text":"2000 m/s"},{"key":"d","text":"72 m/s"}]$j$::jsonb, 'engine:SP.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 2, 2) and not exists (select 1 from questions x where x.body = $j$একজন সাইক্লিস্ট 10 s-এ 200 m পথ অতিক্রম করল। তার গড় দ্রুতি কত m/s?$j$ and x.source_note = 'engine:SP.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$গড় দ্রুতি = 200/10।
= 20 m/s।

অন্যগুলো কেন নয়:
- **ক:** দ্রুতি = দূরত্ব/সময়।
- **গ:** ভাগ করতে হবে।
- **ঘ:** km/h চাওয়া হয়নি।

> দ্রুতি স্কেলার, বেগ ভেক্টর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন সাইক্লিস্ট 25 s-এ 150 m পথ অতিক্রম করল। তার গড় দ্রুতি কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"21.6 m/s"},{"key":"b","text":"6 m/s"},{"key":"c","text":"0.17 m/s"},{"key":"d","text":"3750 m/s"}]$j$::jsonb, 'engine:SP.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 2, 2) and not exists (select 1 from questions x where x.body = $j$একজন সাইক্লিস্ট 25 s-এ 150 m পথ অতিক্রম করল। তার গড় দ্রুতি কত m/s?$j$ and x.source_note = 'engine:SP.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$গড় দ্রুতি = 150/25।
= 6 m/s।

অন্যগুলো কেন নয়:
- **ক:** km/h চাওয়া হয়নি।
- **গ:** দ্রুতি = দূরত্ব/সময়।
- **ঘ:** ভাগ করতে হবে।

> দ্রুতি স্কেলার, বেগ ভেক্টর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন সাইক্লিস্ট 10 s-এ 200 m পথ অতিক্রম করল। তার গড় দ্রুতি কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"72 m/s"},{"key":"b","text":"20 m/s"},{"key":"c","text":"2000 m/s"},{"key":"d","text":"0.05 m/s"}]$j$::jsonb, 'engine:SP.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 2, 2) and not exists (select 1 from questions x where x.body = $j$একজন সাইক্লিস্ট 10 s-এ 200 m পথ অতিক্রম করল। তার গড় দ্রুতি কত m/s?$j$ and x.source_note = 'engine:SP.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$গড় দ্রুতি = 200/10।
= 20 m/s।

অন্যগুলো কেন নয়:
- **ক:** km/h চাওয়া হয়নি।
- **গ:** ভাগ করতে হবে।
- **ঘ:** দ্রুতি = দূরত্ব/সময়।

> দ্রুতি স্কেলার, বেগ ভেক্টর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন সাইক্লিস্ট 25 s-এ 200 m পথ অতিক্রম করল। তার গড় দ্রুতি কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5000 m/s"},{"key":"b","text":"28.8 m/s"},{"key":"c","text":"8 m/s"},{"key":"d","text":"0.13 m/s"}]$j$::jsonb, 'engine:SP.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 2, 2) and not exists (select 1 from questions x where x.body = $j$একজন সাইক্লিস্ট 25 s-এ 200 m পথ অতিক্রম করল। তার গড় দ্রুতি কত m/s?$j$ and x.source_note = 'engine:SP.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$গড় দ্রুতি = 200/25।
= 8 m/s।

অন্যগুলো কেন নয়:
- **ক:** ভাগ করতে হবে।
- **খ:** km/h চাওয়া হয়নি।
- **ঘ:** দ্রুতি = দূরত্ব/সময়।

> দ্রুতি স্কেলার, বেগ ভেক্টর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন সাইক্লিস্ট 25 s-এ 100 m পথ অতিক্রম করল। তার গড় দ্রুতি কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 m/s"},{"key":"b","text":"14.4 m/s"},{"key":"c","text":"2500 m/s"},{"key":"d","text":"0.25 m/s"}]$j$::jsonb, 'engine:SP.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 2, 2) and not exists (select 1 from questions x where x.body = $j$একজন সাইক্লিস্ট 25 s-এ 100 m পথ অতিক্রম করল। তার গড় দ্রুতি কত m/s?$j$ and x.source_note = 'engine:SP.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$গড় দ্রুতি = 100/25।
= 4 m/s।

অন্যগুলো কেন নয়:
- **খ:** km/h চাওয়া হয়নি।
- **গ:** ভাগ করতে হবে।
- **ঘ:** দ্রুতি = দূরত্ব/সময়।

> দ্রুতি স্কেলার, বেগ ভেক্টর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন সাইক্লিস্ট 20 s-এ 150 m পথ অতিক্রম করল। তার গড় দ্রুতি কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7.5 m/s"},{"key":"b","text":"27 m/s"},{"key":"c","text":"0.13 m/s"},{"key":"d","text":"3000 m/s"}]$j$::jsonb, 'engine:SP.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 2, 2) and not exists (select 1 from questions x where x.body = $j$একজন সাইক্লিস্ট 20 s-এ 150 m পথ অতিক্রম করল। তার গড় দ্রুতি কত m/s?$j$ and x.source_note = 'engine:SP.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$গড় দ্রুতি = 150/20।
= 7.5 m/s।

অন্যগুলো কেন নয়:
- **খ:** km/h চাওয়া হয়নি।
- **গ:** দ্রুতি = দূরত্ব/সময়।
- **ঘ:** ভাগ করতে হবে।

> দ্রুতি স্কেলার, বেগ ভেক্টর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন সাইক্লিস্ট 25 s-এ 200 m পথ অতিক্রম করল। তার গড় দ্রুতি কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.13 m/s"},{"key":"b","text":"28.8 m/s"},{"key":"c","text":"5000 m/s"},{"key":"d","text":"8 m/s"}]$j$::jsonb, 'engine:SP.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 2, 2) and not exists (select 1 from questions x where x.body = $j$একজন সাইক্লিস্ট 25 s-এ 200 m পথ অতিক্রম করল। তার গড় দ্রুতি কত m/s?$j$ and x.source_note = 'engine:SP.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$গড় দ্রুতি = 200/25।
= 8 m/s।

অন্যগুলো কেন নয়:
- **ক:** দ্রুতি = দূরত্ব/সময়।
- **খ:** km/h চাওয়া হয়নি।
- **গ:** ভাগ করতে হবে।

> দ্রুতি স্কেলার, বেগ ভেক্টর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন সাইক্লিস্ট 20 s-এ 200 m পথ অতিক্রম করল। তার গড় দ্রুতি কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"36 m/s"},{"key":"b","text":"4000 m/s"},{"key":"c","text":"0.1 m/s"},{"key":"d","text":"10 m/s"}]$j$::jsonb, 'engine:SP.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 2, 2) and not exists (select 1 from questions x where x.body = $j$একজন সাইক্লিস্ট 20 s-এ 200 m পথ অতিক্রম করল। তার গড় দ্রুতি কত m/s?$j$ and x.source_note = 'engine:SP.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$গড় দ্রুতি = 200/20।
= 10 m/s।

অন্যগুলো কেন নয়:
- **ক:** km/h চাওয়া হয়নি।
- **খ:** ভাগ করতে হবে।
- **গ:** দ্রুতি = দূরত্ব/সময়।

> দ্রুতি স্কেলার, বেগ ভেক্টর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন সাইক্লিস্ট 25 s-এ 200 m পথ অতিক্রম করল। তার গড় দ্রুতি কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"28.8 m/s"},{"key":"b","text":"8 m/s"},{"key":"c","text":"5000 m/s"},{"key":"d","text":"0.13 m/s"}]$j$::jsonb, 'engine:SP.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 2, 2) and not exists (select 1 from questions x where x.body = $j$একজন সাইক্লিস্ট 25 s-এ 200 m পথ অতিক্রম করল। তার গড় দ্রুতি কত m/s?$j$ and x.source_note = 'engine:SP.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$গড় দ্রুতি = 200/25।
= 8 m/s।

অন্যগুলো কেন নয়:
- **ক:** km/h চাওয়া হয়নি।
- **গ:** ভাগ করতে হবে।
- **ঘ:** দ্রুতি = দূরত্ব/সময়।

> দ্রুতি স্কেলার, বেগ ভেক্টর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন সাইক্লিস্ট 10 s-এ 300 m পথ অতিক্রম করল। তার গড় দ্রুতি কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3000 m/s"},{"key":"b","text":"108 m/s"},{"key":"c","text":"0.03 m/s"},{"key":"d","text":"30 m/s"}]$j$::jsonb, 'engine:SP.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 2, 2) and not exists (select 1 from questions x where x.body = $j$একজন সাইক্লিস্ট 10 s-এ 300 m পথ অতিক্রম করল। তার গড় দ্রুতি কত m/s?$j$ and x.source_note = 'engine:SP.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$গড় দ্রুতি = 300/10।
= 30 m/s।

অন্যগুলো কেন নয়:
- **ক:** ভাগ করতে হবে।
- **খ:** km/h চাওয়া হয়নি।
- **গ:** দ্রুতি = দূরত্ব/সময়।

> দ্রুতি স্কেলার, বেগ ভেক্টর।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.2.2.t002', pg_temp.tid('ssc_phy', 2, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"SP.2.2.t002","topic":2,"level":2,"vars":{"u":{"set":[0,5,10]},"v":{"set":[20,25,30]},"t":{"set":[4,5,10]}},"variants":[{"stems":["একটি গাড়ির বেগ {t} s-এ {u} m/s থেকে {v} m/s হলো। ত্বরণ কত m/s²?"],"answer":"(v - u)/t","format":"r2","positive":true,"distractors":[{"expr":"(v + u)/t","why":"বেগের পরিবর্তন v − u।"},{"expr":"v/t","why":"আদিবেগ বিয়োগ করো।"},{"expr":"(v - u)*t","why":"a = (v − u)/t।"}],"solution":["a = (v − u)/t = ({v} − {u})/{t}।","= {=(v - u)/t|r2} m/s²।"],"unit":"m/s²"}],"concept":["ত্বরণ = বেগ পরিবর্তনের হার।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ির বেগ 4 s-এ 10 m/s থেকে 20 m/s হলো। ত্বরণ কত m/s²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.5 m/s²"},{"key":"b","text":"40 m/s²"},{"key":"c","text":"5 m/s²"},{"key":"d","text":"7.5 m/s²"}]$j$::jsonb, 'engine:SP.2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 2, 2) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ির বেগ 4 s-এ 10 m/s থেকে 20 m/s হলো। ত্বরণ কত m/s²?$j$ and x.source_note = 'engine:SP.2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a = (v − u)/t = (20 − 10)/4।
= 2.5 m/s²।

অন্যগুলো কেন নয়:
- **খ:** a = (v − u)/t।
- **গ:** আদিবেগ বিয়োগ করো।
- **ঘ:** বেগের পরিবর্তন v − u।

> ত্বরণ = বেগ পরিবর্তনের হার।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ির বেগ 10 s-এ 5 m/s থেকে 30 m/s হলো। ত্বরণ কত m/s²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.5 m/s²"},{"key":"b","text":"250 m/s²"},{"key":"c","text":"3.5 m/s²"},{"key":"d","text":"3 m/s²"}]$j$::jsonb, 'engine:SP.2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 2, 2) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ির বেগ 10 s-এ 5 m/s থেকে 30 m/s হলো। ত্বরণ কত m/s²?$j$ and x.source_note = 'engine:SP.2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a = (v − u)/t = (30 − 5)/10।
= 2.5 m/s²।

অন্যগুলো কেন নয়:
- **খ:** a = (v − u)/t।
- **গ:** বেগের পরিবর্তন v − u।
- **ঘ:** আদিবেগ বিয়োগ করো।

> ত্বরণ = বেগ পরিবর্তনের হার।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ির বেগ 4 s-এ 0 m/s থেকে 30 m/s হলো। ত্বরণ কত m/s²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7.5 m/s²"},{"key":"b","text":"15 m/s²"},{"key":"c","text":"3.75 m/s²"},{"key":"d","text":"120 m/s²"}]$j$::jsonb, 'engine:SP.2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 2, 2) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ির বেগ 4 s-এ 0 m/s থেকে 30 m/s হলো। ত্বরণ কত m/s²?$j$ and x.source_note = 'engine:SP.2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a = (v − u)/t = (30 − 0)/4।
= 7.5 m/s²।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** a = (v − u)/t।

> ত্বরণ = বেগ পরিবর্তনের হার।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ির বেগ 10 s-এ 0 m/s থেকে 25 m/s হলো। ত্বরণ কত m/s²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"250 m/s²"},{"key":"b","text":"1.25 m/s²"},{"key":"c","text":"5 m/s²"},{"key":"d","text":"2.5 m/s²"}]$j$::jsonb, 'engine:SP.2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 2, 2) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ির বেগ 10 s-এ 0 m/s থেকে 25 m/s হলো। ত্বরণ কত m/s²?$j$ and x.source_note = 'engine:SP.2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a = (v − u)/t = (25 − 0)/10।
= 2.5 m/s²।

অন্যগুলো কেন নয়:
- **ক:** a = (v − u)/t।
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> ত্বরণ = বেগ পরিবর্তনের হার।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ির বেগ 5 s-এ 10 m/s থেকে 25 m/s হলো। ত্বরণ কত m/s²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"75 m/s²"},{"key":"b","text":"5 m/s²"},{"key":"c","text":"7 m/s²"},{"key":"d","text":"3 m/s²"}]$j$::jsonb, 'engine:SP.2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 2, 2) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ির বেগ 5 s-এ 10 m/s থেকে 25 m/s হলো। ত্বরণ কত m/s²?$j$ and x.source_note = 'engine:SP.2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a = (v − u)/t = (25 − 10)/5।
= 3 m/s²।

অন্যগুলো কেন নয়:
- **ক:** a = (v − u)/t।
- **খ:** আদিবেগ বিয়োগ করো।
- **গ:** বেগের পরিবর্তন v − u।

> ত্বরণ = বেগ পরিবর্তনের হার।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ির বেগ 5 s-এ 5 m/s থেকে 30 m/s হলো। ত্বরণ কত m/s²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7 m/s²"},{"key":"b","text":"6 m/s²"},{"key":"c","text":"5 m/s²"},{"key":"d","text":"125 m/s²"}]$j$::jsonb, 'engine:SP.2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 2, 2) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ির বেগ 5 s-এ 5 m/s থেকে 30 m/s হলো। ত্বরণ কত m/s²?$j$ and x.source_note = 'engine:SP.2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$a = (v − u)/t = (30 − 5)/5।
= 5 m/s²।

অন্যগুলো কেন নয়:
- **ক:** বেগের পরিবর্তন v − u।
- **খ:** আদিবেগ বিয়োগ করো।
- **ঘ:** a = (v − u)/t।

> ত্বরণ = বেগ পরিবর্তনের হার।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ির বেগ 5 s-এ 10 m/s থেকে 30 m/s হলো। ত্বরণ কত m/s²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 m/s²"},{"key":"b","text":"100 m/s²"},{"key":"c","text":"8 m/s²"},{"key":"d","text":"6 m/s²"}]$j$::jsonb, 'engine:SP.2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 2, 2) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ির বেগ 5 s-এ 10 m/s থেকে 30 m/s হলো। ত্বরণ কত m/s²?$j$ and x.source_note = 'engine:SP.2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a = (v − u)/t = (30 − 10)/5।
= 4 m/s²।

অন্যগুলো কেন নয়:
- **খ:** a = (v − u)/t।
- **গ:** বেগের পরিবর্তন v − u।
- **ঘ:** আদিবেগ বিয়োগ করো।

> ত্বরণ = বেগ পরিবর্তনের হার।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ির বেগ 10 s-এ 10 m/s থেকে 25 m/s হলো। ত্বরণ কত m/s²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.5 m/s²"},{"key":"b","text":"3.5 m/s²"},{"key":"c","text":"150 m/s²"},{"key":"d","text":"2.5 m/s²"}]$j$::jsonb, 'engine:SP.2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 2, 2) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ির বেগ 10 s-এ 10 m/s থেকে 25 m/s হলো। ত্বরণ কত m/s²?$j$ and x.source_note = 'engine:SP.2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a = (v − u)/t = (25 − 10)/10।
= 1.5 m/s²।

অন্যগুলো কেন নয়:
- **খ:** বেগের পরিবর্তন v − u।
- **গ:** a = (v − u)/t।
- **ঘ:** আদিবেগ বিয়োগ করো।

> ত্বরণ = বেগ পরিবর্তনের হার।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ির বেগ 10 s-এ 5 m/s থেকে 25 m/s হলো। ত্বরণ কত m/s²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3 m/s²"},{"key":"b","text":"2 m/s²"},{"key":"c","text":"2.5 m/s²"},{"key":"d","text":"200 m/s²"}]$j$::jsonb, 'engine:SP.2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 2, 2) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ির বেগ 10 s-এ 5 m/s থেকে 25 m/s হলো। ত্বরণ কত m/s²?$j$ and x.source_note = 'engine:SP.2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a = (v − u)/t = (25 − 5)/10।
= 2 m/s²।

অন্যগুলো কেন নয়:
- **ক:** বেগের পরিবর্তন v − u।
- **গ:** আদিবেগ বিয়োগ করো।
- **ঘ:** a = (v − u)/t।

> ত্বরণ = বেগ পরিবর্তনের হার।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ির বেগ 10 s-এ 0 m/s থেকে 25 m/s হলো। ত্বরণ কত m/s²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.5 m/s²"},{"key":"b","text":"250 m/s²"},{"key":"c","text":"1.25 m/s²"},{"key":"d","text":"5 m/s²"}]$j$::jsonb, 'engine:SP.2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 2, 2) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ির বেগ 10 s-এ 0 m/s থেকে 25 m/s হলো। ত্বরণ কত m/s²?$j$ and x.source_note = 'engine:SP.2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a = (v − u)/t = (25 − 0)/10।
= 2.5 m/s²।

অন্যগুলো কেন নয়:
- **খ:** a = (v − u)/t।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> ত্বরণ = বেগ পরিবর্তনের হার।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.2.3.t001', pg_temp.tid('ssc_phy', 2, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"SP.2.3.t001","topic":3,"level":2,"vars":{"u":{"set":[0,2,5]},"a":{"set":[2,3,4]},"t":{"set":[4,5,6]}},"variants":[{"stems":["একটি বস্তু {u} m/s আদিবেগ ও {a} m/s² সমত্বরণে চলছে। {t} s-এ কত m দূরত্ব অতিক্রম করবে?"],"answer":"u*t + a*t*t/2","format":"r1","positive":true,"distractors":[{"expr":"u*t + a*t*t","why":"s = ut + ½at²।"},{"expr":"u*t","why":"ত্বরণের অংশ যোগ করো।"},{"expr":"a*t*t/2","why":"আদিবেগের অংশ যোগ করো।"}],"solution":["s = ut + ½at² = {u}×{t} + ½×{a}×{t}²।","= {=u*t + a*t*t/2|r1} m।"],"unit":"m"}],"concept":["সমত্বরণে গতির তিন সমীকরণ: v = u + at, s = ut + ½at², v² = u² + 2as।"],"constraints":["u != 0"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তু 2 m/s আদিবেগ ও 3 m/s² সমত্বরণে চলছে। 4 s-এ কত m দূরত্ব অতিক্রম করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"32 m"},{"key":"b","text":"8 m"},{"key":"c","text":"24 m"},{"key":"d","text":"56 m"}]$j$::jsonb, 'engine:SP.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 2, 3) and not exists (select 1 from questions x where x.body = $j$একটি বস্তু 2 m/s আদিবেগ ও 3 m/s² সমত্বরণে চলছে। 4 s-এ কত m দূরত্ব অতিক্রম করবে?$j$ and x.source_note = 'engine:SP.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$s = ut + ½at² = 2×4 + ½×3×4²।
= 32 m।

অন্যগুলো কেন নয়:
- **খ:** ত্বরণের অংশ যোগ করো।
- **গ:** আদিবেগের অংশ যোগ করো।
- **ঘ:** s = ut + ½at²।

> সমত্বরণে গতির তিন সমীকরণ: v = u + at, s = ut + ½at², v² = u² + 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তু 2 m/s আদিবেগ ও 2 m/s² সমত্বরণে চলছে। 4 s-এ কত m দূরত্ব অতিক্রম করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"40 m"},{"key":"b","text":"16 m"},{"key":"c","text":"24 m"},{"key":"d","text":"8 m"}]$j$::jsonb, 'engine:SP.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 2, 3) and not exists (select 1 from questions x where x.body = $j$একটি বস্তু 2 m/s আদিবেগ ও 2 m/s² সমত্বরণে চলছে। 4 s-এ কত m দূরত্ব অতিক্রম করবে?$j$ and x.source_note = 'engine:SP.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$s = ut + ½at² = 2×4 + ½×2×4²।
= 24 m।

অন্যগুলো কেন নয়:
- **ক:** s = ut + ½at²।
- **খ:** আদিবেগের অংশ যোগ করো।
- **ঘ:** ত্বরণের অংশ যোগ করো।

> সমত্বরণে গতির তিন সমীকরণ: v = u + at, s = ut + ½at², v² = u² + 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তু 5 m/s আদিবেগ ও 3 m/s² সমত্বরণে চলছে। 6 s-এ কত m দূরত্ব অতিক্রম করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"84 m"},{"key":"b","text":"138 m"},{"key":"c","text":"30 m"},{"key":"d","text":"54 m"}]$j$::jsonb, 'engine:SP.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 2, 3) and not exists (select 1 from questions x where x.body = $j$একটি বস্তু 5 m/s আদিবেগ ও 3 m/s² সমত্বরণে চলছে। 6 s-এ কত m দূরত্ব অতিক্রম করবে?$j$ and x.source_note = 'engine:SP.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$s = ut + ½at² = 5×6 + ½×3×6²।
= 84 m।

অন্যগুলো কেন নয়:
- **খ:** s = ut + ½at²।
- **গ:** ত্বরণের অংশ যোগ করো।
- **ঘ:** আদিবেগের অংশ যোগ করো।

> সমত্বরণে গতির তিন সমীকরণ: v = u + at, s = ut + ½at², v² = u² + 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তু 5 m/s আদিবেগ ও 3 m/s² সমত্বরণে চলছে। 6 s-এ কত m দূরত্ব অতিক্রম করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"138 m"},{"key":"b","text":"30 m"},{"key":"c","text":"84 m"},{"key":"d","text":"54 m"}]$j$::jsonb, 'engine:SP.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 2, 3) and not exists (select 1 from questions x where x.body = $j$একটি বস্তু 5 m/s আদিবেগ ও 3 m/s² সমত্বরণে চলছে। 6 s-এ কত m দূরত্ব অতিক্রম করবে?$j$ and x.source_note = 'engine:SP.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$s = ut + ½at² = 5×6 + ½×3×6²।
= 84 m।

অন্যগুলো কেন নয়:
- **ক:** s = ut + ½at²।
- **খ:** ত্বরণের অংশ যোগ করো।
- **ঘ:** আদিবেগের অংশ যোগ করো।

> সমত্বরণে গতির তিন সমীকরণ: v = u + at, s = ut + ½at², v² = u² + 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তু 2 m/s আদিবেগ ও 2 m/s² সমত্বরণে চলছে। 4 s-এ কত m দূরত্ব অতিক্রম করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"24 m"},{"key":"b","text":"16 m"},{"key":"c","text":"40 m"},{"key":"d","text":"8 m"}]$j$::jsonb, 'engine:SP.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 2, 3) and not exists (select 1 from questions x where x.body = $j$একটি বস্তু 2 m/s আদিবেগ ও 2 m/s² সমত্বরণে চলছে। 4 s-এ কত m দূরত্ব অতিক্রম করবে?$j$ and x.source_note = 'engine:SP.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$s = ut + ½at² = 2×4 + ½×2×4²।
= 24 m।

অন্যগুলো কেন নয়:
- **খ:** আদিবেগের অংশ যোগ করো।
- **গ:** s = ut + ½at²।
- **ঘ:** ত্বরণের অংশ যোগ করো।

> সমত্বরণে গতির তিন সমীকরণ: v = u + at, s = ut + ½at², v² = u² + 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তু 5 m/s আদিবেগ ও 3 m/s² সমত্বরণে চলছে। 5 s-এ কত m দূরত্ব অতিক্রম করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"37.5 m"},{"key":"b","text":"25 m"},{"key":"c","text":"100 m"},{"key":"d","text":"62.5 m"}]$j$::jsonb, 'engine:SP.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 2, 3) and not exists (select 1 from questions x where x.body = $j$একটি বস্তু 5 m/s আদিবেগ ও 3 m/s² সমত্বরণে চলছে। 5 s-এ কত m দূরত্ব অতিক্রম করবে?$j$ and x.source_note = 'engine:SP.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$s = ut + ½at² = 5×5 + ½×3×5²।
= 62.5 m।

অন্যগুলো কেন নয়:
- **ক:** আদিবেগের অংশ যোগ করো।
- **খ:** ত্বরণের অংশ যোগ করো।
- **গ:** s = ut + ½at²।

> সমত্বরণে গতির তিন সমীকরণ: v = u + at, s = ut + ½at², v² = u² + 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তু 5 m/s আদিবেগ ও 3 m/s² সমত্বরণে চলছে। 5 s-এ কত m দূরত্ব অতিক্রম করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"25 m"},{"key":"b","text":"62.5 m"},{"key":"c","text":"37.5 m"},{"key":"d","text":"100 m"}]$j$::jsonb, 'engine:SP.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 2, 3) and not exists (select 1 from questions x where x.body = $j$একটি বস্তু 5 m/s আদিবেগ ও 3 m/s² সমত্বরণে চলছে। 5 s-এ কত m দূরত্ব অতিক্রম করবে?$j$ and x.source_note = 'engine:SP.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$s = ut + ½at² = 5×5 + ½×3×5²।
= 62.5 m।

অন্যগুলো কেন নয়:
- **ক:** ত্বরণের অংশ যোগ করো।
- **গ:** আদিবেগের অংশ যোগ করো।
- **ঘ:** s = ut + ½at²।

> সমত্বরণে গতির তিন সমীকরণ: v = u + at, s = ut + ½at², v² = u² + 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তু 5 m/s আদিবেগ ও 2 m/s² সমত্বরণে চলছে। 5 s-এ কত m দূরত্ব অতিক্রম করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"25 m"},{"key":"b","text":"75 m"},{"key":"c","text":"50 m"},{"key":"d","text":"100 m"}]$j$::jsonb, 'engine:SP.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 2, 3) and not exists (select 1 from questions x where x.body = $j$একটি বস্তু 5 m/s আদিবেগ ও 2 m/s² সমত্বরণে চলছে। 5 s-এ কত m দূরত্ব অতিক্রম করবে?$j$ and x.source_note = 'engine:SP.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$s = ut + ½at² = 5×5 + ½×2×5²।
= 50 m।

অন্যগুলো কেন নয়:
- **ক:** ত্বরণের অংশ যোগ করো।
- **খ:** s = ut + ½at²।
- **ঘ:** A common slip value — recheck each step.

> সমত্বরণে গতির তিন সমীকরণ: v = u + at, s = ut + ½at², v² = u² + 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তু 2 m/s আদিবেগ ও 3 m/s² সমত্বরণে চলছে। 4 s-এ কত m দূরত্ব অতিক্রম করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"56 m"},{"key":"b","text":"24 m"},{"key":"c","text":"32 m"},{"key":"d","text":"8 m"}]$j$::jsonb, 'engine:SP.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 2, 3) and not exists (select 1 from questions x where x.body = $j$একটি বস্তু 2 m/s আদিবেগ ও 3 m/s² সমত্বরণে চলছে। 4 s-এ কত m দূরত্ব অতিক্রম করবে?$j$ and x.source_note = 'engine:SP.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$s = ut + ½at² = 2×4 + ½×3×4²।
= 32 m।

অন্যগুলো কেন নয়:
- **ক:** s = ut + ½at²।
- **খ:** আদিবেগের অংশ যোগ করো।
- **ঘ:** ত্বরণের অংশ যোগ করো।

> সমত্বরণে গতির তিন সমীকরণ: v = u + at, s = ut + ½at², v² = u² + 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তু 5 m/s আদিবেগ ও 4 m/s² সমত্বরণে চলছে। 5 s-এ কত m দূরত্ব অতিক্রম করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"125 m"},{"key":"b","text":"50 m"},{"key":"c","text":"75 m"},{"key":"d","text":"25 m"}]$j$::jsonb, 'engine:SP.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 2, 3) and not exists (select 1 from questions x where x.body = $j$একটি বস্তু 5 m/s আদিবেগ ও 4 m/s² সমত্বরণে চলছে। 5 s-এ কত m দূরত্ব অতিক্রম করবে?$j$ and x.source_note = 'engine:SP.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$s = ut + ½at² = 5×5 + ½×4×5²।
= 75 m।

অন্যগুলো কেন নয়:
- **ক:** s = ut + ½at²।
- **খ:** আদিবেগের অংশ যোগ করো।
- **ঘ:** ত্বরণের অংশ যোগ করো।

> সমত্বরণে গতির তিন সমীকরণ: v = u + at, s = ut + ½at², v² = u² + 2as।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.2.4.t001', pg_temp.tid('ssc_phy', 2, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"SP.2.4.t001","topic":4,"level":2,"vars":{"t":{"set":[2,3,4,5]}},"variants":[{"stems":["একটি পাথর ছাদ থেকে ছেড়ে দেওয়া হলো; {t} s পর মাটিতে পড়ল। ছাদের উচ্চতা কত m? (g = 9.8 m/s²)"],"answer":"9.8*t*t/2","format":"r1","positive":true,"distractors":[{"expr":"9.8*t*t","why":"h = ½gt²।"},{"expr":"9.8*t","why":"এটা চূড়ান্ত বেগ।"},{"expr":"9.8*t/2","why":"t-এর বর্গ নাও।"}],"solution":["h = ½gt² = ½ × 9.8 × {t}²।","= {=9.8*t*t/2|r1} m।"],"unit":"m"}],"concept":["বাতাসের বাধা না থাকলে হালকা-ভারী সব বস্তু একসাথে পড়ে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাথর ছাদ থেকে ছেড়ে দেওয়া হলো; 5 s পর মাটিতে পড়ল। ছাদের উচ্চতা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"24.5 m"},{"key":"b","text":"49 m"},{"key":"c","text":"245 m"},{"key":"d","text":"122.5 m"}]$j$::jsonb, 'engine:SP.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 2, 4) and not exists (select 1 from questions x where x.body = $j$একটি পাথর ছাদ থেকে ছেড়ে দেওয়া হলো; 5 s পর মাটিতে পড়ল। ছাদের উচ্চতা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$h = ½gt² = ½ × 9.8 × 5²।
= 122.5 m।

অন্যগুলো কেন নয়:
- **ক:** t-এর বর্গ নাও।
- **খ:** এটা চূড়ান্ত বেগ।
- **গ:** h = ½gt²।

> বাতাসের বাধা না থাকলে হালকা-ভারী সব বস্তু একসাথে পড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাথর ছাদ থেকে ছেড়ে দেওয়া হলো; 4 s পর মাটিতে পড়ল। ছাদের উচ্চতা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"156.8 m"},{"key":"b","text":"19.6 m"},{"key":"c","text":"39.2 m"},{"key":"d","text":"78.4 m"}]$j$::jsonb, 'engine:SP.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 2, 4) and not exists (select 1 from questions x where x.body = $j$একটি পাথর ছাদ থেকে ছেড়ে দেওয়া হলো; 4 s পর মাটিতে পড়ল। ছাদের উচ্চতা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$h = ½gt² = ½ × 9.8 × 4²।
= 78.4 m।

অন্যগুলো কেন নয়:
- **ক:** h = ½gt²।
- **খ:** t-এর বর্গ নাও।
- **গ:** এটা চূড়ান্ত বেগ।

> বাতাসের বাধা না থাকলে হালকা-ভারী সব বস্তু একসাথে পড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাথর ছাদ থেকে ছেড়ে দেওয়া হলো; 5 s পর মাটিতে পড়ল। ছাদের উচ্চতা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"49 m"},{"key":"b","text":"24.5 m"},{"key":"c","text":"122.5 m"},{"key":"d","text":"245 m"}]$j$::jsonb, 'engine:SP.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 2, 4) and not exists (select 1 from questions x where x.body = $j$একটি পাথর ছাদ থেকে ছেড়ে দেওয়া হলো; 5 s পর মাটিতে পড়ল। ছাদের উচ্চতা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$h = ½gt² = ½ × 9.8 × 5²।
= 122.5 m।

অন্যগুলো কেন নয়:
- **ক:** এটা চূড়ান্ত বেগ।
- **খ:** t-এর বর্গ নাও।
- **ঘ:** h = ½gt²।

> বাতাসের বাধা না থাকলে হালকা-ভারী সব বস্তু একসাথে পড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাথর ছাদ থেকে ছেড়ে দেওয়া হলো; 4 s পর মাটিতে পড়ল। ছাদের উচ্চতা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"39.2 m"},{"key":"b","text":"78.4 m"},{"key":"c","text":"156.8 m"},{"key":"d","text":"19.6 m"}]$j$::jsonb, 'engine:SP.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 2, 4) and not exists (select 1 from questions x where x.body = $j$একটি পাথর ছাদ থেকে ছেড়ে দেওয়া হলো; 4 s পর মাটিতে পড়ল। ছাদের উচ্চতা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$h = ½gt² = ½ × 9.8 × 4²।
= 78.4 m।

অন্যগুলো কেন নয়:
- **ক:** এটা চূড়ান্ত বেগ।
- **গ:** h = ½gt²।
- **ঘ:** t-এর বর্গ নাও।

> বাতাসের বাধা না থাকলে হালকা-ভারী সব বস্তু একসাথে পড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাথর ছাদ থেকে ছেড়ে দেওয়া হলো; 4 s পর মাটিতে পড়ল। ছাদের উচ্চতা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"39.2 m"},{"key":"b","text":"78.4 m"},{"key":"c","text":"19.6 m"},{"key":"d","text":"156.8 m"}]$j$::jsonb, 'engine:SP.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 2, 4) and not exists (select 1 from questions x where x.body = $j$একটি পাথর ছাদ থেকে ছেড়ে দেওয়া হলো; 4 s পর মাটিতে পড়ল। ছাদের উচ্চতা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$h = ½gt² = ½ × 9.8 × 4²।
= 78.4 m।

অন্যগুলো কেন নয়:
- **ক:** এটা চূড়ান্ত বেগ।
- **গ:** t-এর বর্গ নাও।
- **ঘ:** h = ½gt²।

> বাতাসের বাধা না থাকলে হালকা-ভারী সব বস্তু একসাথে পড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাথর ছাদ থেকে ছেড়ে দেওয়া হলো; 2 s পর মাটিতে পড়ল। ছাদের উচ্চতা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"19.7 m"},{"key":"b","text":"9.8 m"},{"key":"c","text":"39.2 m"},{"key":"d","text":"19.6 m"}]$j$::jsonb, 'engine:SP.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 2, 4) and not exists (select 1 from questions x where x.body = $j$একটি পাথর ছাদ থেকে ছেড়ে দেওয়া হলো; 2 s পর মাটিতে পড়ল। ছাদের উচ্চতা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$h = ½gt² = ½ × 9.8 × 2²।
= 19.6 m।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** t-এর বর্গ নাও।
- **গ:** h = ½gt²।

> বাতাসের বাধা না থাকলে হালকা-ভারী সব বস্তু একসাথে পড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাথর ছাদ থেকে ছেড়ে দেওয়া হলো; 2 s পর মাটিতে পড়ল। ছাদের উচ্চতা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"19.6 m"},{"key":"b","text":"19.7 m"},{"key":"c","text":"39.2 m"},{"key":"d","text":"9.8 m"}]$j$::jsonb, 'engine:SP.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 2, 4) and not exists (select 1 from questions x where x.body = $j$একটি পাথর ছাদ থেকে ছেড়ে দেওয়া হলো; 2 s পর মাটিতে পড়ল। ছাদের উচ্চতা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$h = ½gt² = ½ × 9.8 × 2²।
= 19.6 m।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** h = ½gt²।
- **ঘ:** t-এর বর্গ নাও।

> বাতাসের বাধা না থাকলে হালকা-ভারী সব বস্তু একসাথে পড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাথর ছাদ থেকে ছেড়ে দেওয়া হলো; 5 s পর মাটিতে পড়ল। ছাদের উচ্চতা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"24.5 m"},{"key":"b","text":"122.5 m"},{"key":"c","text":"245 m"},{"key":"d","text":"49 m"}]$j$::jsonb, 'engine:SP.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 2, 4) and not exists (select 1 from questions x where x.body = $j$একটি পাথর ছাদ থেকে ছেড়ে দেওয়া হলো; 5 s পর মাটিতে পড়ল। ছাদের উচ্চতা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$h = ½gt² = ½ × 9.8 × 5²।
= 122.5 m।

অন্যগুলো কেন নয়:
- **ক:** t-এর বর্গ নাও।
- **গ:** h = ½gt²।
- **ঘ:** এটা চূড়ান্ত বেগ।

> বাতাসের বাধা না থাকলে হালকা-ভারী সব বস্তু একসাথে পড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাথর ছাদ থেকে ছেড়ে দেওয়া হলো; 5 s পর মাটিতে পড়ল। ছাদের উচ্চতা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"49 m"},{"key":"b","text":"122.5 m"},{"key":"c","text":"245 m"},{"key":"d","text":"24.5 m"}]$j$::jsonb, 'engine:SP.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 2, 4) and not exists (select 1 from questions x where x.body = $j$একটি পাথর ছাদ থেকে ছেড়ে দেওয়া হলো; 5 s পর মাটিতে পড়ল। ছাদের উচ্চতা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$h = ½gt² = ½ × 9.8 × 5²।
= 122.5 m।

অন্যগুলো কেন নয়:
- **ক:** এটা চূড়ান্ত বেগ।
- **গ:** h = ½gt²।
- **ঘ:** t-এর বর্গ নাও।

> বাতাসের বাধা না থাকলে হালকা-ভারী সব বস্তু একসাথে পড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাথর ছাদ থেকে ছেড়ে দেওয়া হলো; 2 s পর মাটিতে পড়ল। ছাদের উচ্চতা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"39.2 m"},{"key":"b","text":"19.6 m"},{"key":"c","text":"9.8 m"},{"key":"d","text":"19.7 m"}]$j$::jsonb, 'engine:SP.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 2, 4) and not exists (select 1 from questions x where x.body = $j$একটি পাথর ছাদ থেকে ছেড়ে দেওয়া হলো; 2 s পর মাটিতে পড়ল। ছাদের উচ্চতা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$h = ½gt² = ½ × 9.8 × 2²।
= 19.6 m।

অন্যগুলো কেন নয়:
- **ক:** h = ½gt²।
- **গ:** t-এর বর্গ নাও।
- **ঘ:** A common slip value — recheck each step.

> বাতাসের বাধা না থাকলে হালকা-ভারী সব বস্তু একসাথে পড়ে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.2.5.q001', pg_temp.tid('ssc_phy', 2, 5), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"SP.2.5.q001","topic":5,"level":2,"stems":["বেগ-সময় লেখচিত্রের নিচের ক্ষেত্রফল নির্দেশ করে —"],"options":["সরণ","ত্বরণ","বেগ","বল"],"answer":0,"why_wrong":{"1":"ত্বরণ = লেখচিত্রের ঢাল।","2":"বেগ y-অক্ষে নিজেই আছে।","3":"বল এখান থেকে সরাসরি পাওয়া যায় না।"},"explanation":["ক্ষেত্রফল = বেগ × সময় = সরণ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বেগ-সময় লেখচিত্রের নিচের ক্ষেত্রফল নির্দেশ করে —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ত্বরণ"},{"key":"b","text":"সরণ"},{"key":"c","text":"বেগ"},{"key":"d","text":"বল"}]$j$::jsonb, 'engine:SP.2.5.q001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 2, 5) and not exists (select 1 from questions x where x.body = $j$বেগ-সময় লেখচিত্রের নিচের ক্ষেত্রফল নির্দেশ করে —$j$ and x.source_note = 'engine:SP.2.5.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ক্ষেত্রফল = বেগ × সময় = সরণ।

অন্যগুলো কেন নয়:
- **ক:** ত্বরণ = লেখচিত্রের ঢাল।
- **গ:** বেগ y-অক্ষে নিজেই আছে।
- **ঘ:** বল এখান থেকে সরাসরি পাওয়া যায় না।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.2.1.q001', pg_temp.tid('ssc_phy', 2, 1), 'theory', 1, 'board', 'bn', $j${"kind":"theory","id":"SP.2.1.q001","topic":1,"level":1,"stems":["একজন দৌড়বিদ 400 m বৃত্তাকার ট্র্যাকে এক চক্কর দিয়ে শুরুর বিন্দুতে ফিরল। তার সরণ কত?"],"options":["0 m","400 m","200 m","800 m"],"answer":0,"why_wrong":{"1":"400 m হলো দূরত্ব।","2":"শুরু ও শেষ বিন্দু একই।","3":"সরণ সরলরৈখিক দূরত্ব।"},"explanation":["সরণ = শুরু থেকে শেষ বিন্দু পর্যন্ত সরলরৈখিক দূরত্ব = 0।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন দৌড়বিদ 400 m বৃত্তাকার ট্র্যাকে এক চক্কর দিয়ে শুরুর বিন্দুতে ফিরল। তার সরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"800 m"},{"key":"b","text":"400 m"},{"key":"c","text":"0 m"},{"key":"d","text":"200 m"}]$j$::jsonb, 'engine:SP.2.1.q001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 2, 1) and not exists (select 1 from questions x where x.body = $j$একজন দৌড়বিদ 400 m বৃত্তাকার ট্র্যাকে এক চক্কর দিয়ে শুরুর বিন্দুতে ফিরল। তার সরণ কত?$j$ and x.source_note = 'engine:SP.2.1.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সরণ = শুরু থেকে শেষ বিন্দু পর্যন্ত সরলরৈখিক দূরত্ব = 0।

অন্যগুলো কেন নয়:
- **ক:** সরণ সরলরৈখিক দূরত্ব।
- **খ:** 400 m হলো দূরত্ব।
- **ঘ:** শুরু ও শেষ বিন্দু একই।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.3.2.t001', pg_temp.tid('ssc_phy', 3, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"SP.3.2.t001","topic":2,"level":2,"vars":{"m":{"set":[2,5,10,20]},"a":{"set":[2,3,4]}},"variants":[{"stems":["{m} kg ভরের একটি বস্তুতে {a} m/s² ত্বরণ সৃষ্টি করতে কত N বল লাগবে?"],"answer":"m*a","format":"int","positive":true,"distractors":[{"expr":"m/a","why":"F = ma।"},{"expr":"a/m","why":"গুণ করতে হবে।"},{"expr":"m*a*9.8","why":"এখানে অভিকর্ষ নেই।"}],"solution":["F = ma = {m} × {a}।","= {=m*a|int} N।"],"unit":"N"}],"concept":["নিউটনের দ্বিতীয় সূত্র: F = ma।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 kg ভরের একটি বস্তুতে 2 m/s² ত্বরণ সৃষ্টি করতে কত N বল লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"196 N"},{"key":"b","text":"20 N"},{"key":"c","text":"40 N"},{"key":"d","text":"5 N"}]$j$::jsonb, 'engine:SP.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 3, 2) and not exists (select 1 from questions x where x.body = $j$10 kg ভরের একটি বস্তুতে 2 m/s² ত্বরণ সৃষ্টি করতে কত N বল লাগবে?$j$ and x.source_note = 'engine:SP.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F = ma = 10 × 2।
= 20 N।

অন্যগুলো কেন নয়:
- **ক:** এখানে অভিকর্ষ নেই।
- **গ:** A common slip value — recheck each step.
- **ঘ:** F = ma।

> নিউটনের দ্বিতীয় সূত্র: F = ma।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 kg ভরের একটি বস্তুতে 2 m/s² ত্বরণ সৃষ্টি করতে কত N বল লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 N"},{"key":"b","text":"20 N"},{"key":"c","text":"98 N"},{"key":"d","text":"5 N"}]$j$::jsonb, 'engine:SP.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 3, 2) and not exists (select 1 from questions x where x.body = $j$5 kg ভরের একটি বস্তুতে 2 m/s² ত্বরণ সৃষ্টি করতে কত N বল লাগবে?$j$ and x.source_note = 'engine:SP.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F = ma = 5 × 2।
= 10 N।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** এখানে অভিকর্ষ নেই।
- **ঘ:** A common slip value — recheck each step.

> নিউটনের দ্বিতীয় সূত্র: F = ma।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি বস্তুতে 4 m/s² ত্বরণ সৃষ্টি করতে কত N বল লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 N"},{"key":"b","text":"4 N"},{"key":"c","text":"8 N"},{"key":"d","text":"16 N"}]$j$::jsonb, 'engine:SP.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 3, 2) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি বস্তুতে 4 m/s² ত্বরণ সৃষ্টি করতে কত N বল লাগবে?$j$ and x.source_note = 'engine:SP.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$F = ma = 2 × 4।
= 8 N।

অন্যগুলো কেন নয়:
- **ক:** গুণ করতে হবে।
- **খ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> নিউটনের দ্বিতীয় সূত্র: F = ma।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 kg ভরের একটি বস্তুতে 2 m/s² ত্বরণ সৃষ্টি করতে কত N বল লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 N"},{"key":"b","text":"10 N"},{"key":"c","text":"20 N"},{"key":"d","text":"98 N"}]$j$::jsonb, 'engine:SP.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 3, 2) and not exists (select 1 from questions x where x.body = $j$5 kg ভরের একটি বস্তুতে 2 m/s² ত্বরণ সৃষ্টি করতে কত N বল লাগবে?$j$ and x.source_note = 'engine:SP.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F = ma = 5 × 2।
= 10 N।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** এখানে অভিকর্ষ নেই।

> নিউটনের দ্বিতীয় সূত্র: F = ma।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 kg ভরের একটি বস্তুতে 3 m/s² ত্বরণ সৃষ্টি করতে কত N বল লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"294 N"},{"key":"b","text":"60 N"},{"key":"c","text":"15 N"},{"key":"d","text":"30 N"}]$j$::jsonb, 'engine:SP.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 3, 2) and not exists (select 1 from questions x where x.body = $j$10 kg ভরের একটি বস্তুতে 3 m/s² ত্বরণ সৃষ্টি করতে কত N বল লাগবে?$j$ and x.source_note = 'engine:SP.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F = ma = 10 × 3।
= 30 N।

অন্যগুলো কেন নয়:
- **ক:** এখানে অভিকর্ষ নেই।
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> নিউটনের দ্বিতীয় সূত্র: F = ma।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 kg ভরের একটি বস্তুতে 2 m/s² ত্বরণ সৃষ্টি করতে কত N বল লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 N"},{"key":"b","text":"20 N"},{"key":"c","text":"196 N"},{"key":"d","text":"40 N"}]$j$::jsonb, 'engine:SP.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 3, 2) and not exists (select 1 from questions x where x.body = $j$10 kg ভরের একটি বস্তুতে 2 m/s² ত্বরণ সৃষ্টি করতে কত N বল লাগবে?$j$ and x.source_note = 'engine:SP.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F = ma = 10 × 2।
= 20 N।

অন্যগুলো কেন নয়:
- **ক:** F = ma।
- **গ:** এখানে অভিকর্ষ নেই।
- **ঘ:** A common slip value — recheck each step.

> নিউটনের দ্বিতীয় সূত্র: F = ma।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 kg ভরের একটি বস্তুতে 2 m/s² ত্বরণ সৃষ্টি করতে কত N বল লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"196 N"},{"key":"b","text":"5 N"},{"key":"c","text":"40 N"},{"key":"d","text":"20 N"}]$j$::jsonb, 'engine:SP.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 3, 2) and not exists (select 1 from questions x where x.body = $j$10 kg ভরের একটি বস্তুতে 2 m/s² ত্বরণ সৃষ্টি করতে কত N বল লাগবে?$j$ and x.source_note = 'engine:SP.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F = ma = 10 × 2।
= 20 N।

অন্যগুলো কেন নয়:
- **ক:** এখানে অভিকর্ষ নেই।
- **খ:** F = ma।
- **গ:** A common slip value — recheck each step.

> নিউটনের দ্বিতীয় সূত্র: F = ma।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 kg ভরের একটি বস্তুতে 3 m/s² ত্বরণ সৃষ্টি করতে কত N বল লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"60 N"},{"key":"b","text":"120 N"},{"key":"c","text":"30 N"},{"key":"d","text":"588 N"}]$j$::jsonb, 'engine:SP.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 3, 2) and not exists (select 1 from questions x where x.body = $j$20 kg ভরের একটি বস্তুতে 3 m/s² ত্বরণ সৃষ্টি করতে কত N বল লাগবে?$j$ and x.source_note = 'engine:SP.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F = ma = 20 × 3।
= 60 N।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** এখানে অভিকর্ষ নেই।

> নিউটনের দ্বিতীয় সূত্র: F = ma।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 kg ভরের একটি বস্তুতে 4 m/s² ত্বরণ সৃষ্টি করতে কত N বল লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"40 N"},{"key":"b","text":"80 N"},{"key":"c","text":"392 N"},{"key":"d","text":"20 N"}]$j$::jsonb, 'engine:SP.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 3, 2) and not exists (select 1 from questions x where x.body = $j$10 kg ভরের একটি বস্তুতে 4 m/s² ত্বরণ সৃষ্টি করতে কত N বল লাগবে?$j$ and x.source_note = 'engine:SP.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F = ma = 10 × 4।
= 40 N।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** এখানে অভিকর্ষ নেই।
- **ঘ:** A common slip value — recheck each step.

> নিউটনের দ্বিতীয় সূত্র: F = ma।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 kg ভরের একটি বস্তুতে 3 m/s² ত্বরণ সৃষ্টি করতে কত N বল লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"30 N"},{"key":"b","text":"16 N"},{"key":"c","text":"147 N"},{"key":"d","text":"15 N"}]$j$::jsonb, 'engine:SP.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 3, 2) and not exists (select 1 from questions x where x.body = $j$5 kg ভরের একটি বস্তুতে 3 m/s² ত্বরণ সৃষ্টি করতে কত N বল লাগবে?$j$ and x.source_note = 'engine:SP.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F = ma = 5 × 3।
= 15 N।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **গ:** এখানে অভিকর্ষ নেই।

> নিউটনের দ্বিতীয় সূত্র: F = ma।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.3.2.t002', pg_temp.tid('ssc_phy', 3, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"SP.3.2.t002","topic":2,"level":2,"vars":{"m":{"set":[0.5,2,5]},"v":{"set":[4,10,20]}},"variants":[{"stems":["{m} kg ভরের একটি বস্তু {v} m/s বেগে চলছে। এর ভরবেগ কত kg m/s?"],"answer":"m*v","format":"r1","positive":true,"distractors":[{"expr":"m*v*v/2","why":"এটা গতিশক্তি।"},{"expr":"v/m","why":"p = mv।"},{"expr":"m + v","why":"গুণ করতে হবে।"}],"solution":["p = mv = {m} × {v}।","= {=m*v|r1} kg m/s।"],"unit":"kg m/s"}],"concept":["ভরবেগ ভেক্টর রাশি — বেগের দিকে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি বস্তু 10 m/s বেগে চলছে। এর ভরবেগ কত kg m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20 kg m/s"},{"key":"b","text":"5 kg m/s"},{"key":"c","text":"12 kg m/s"},{"key":"d","text":"100 kg m/s"}]$j$::jsonb, 'engine:SP.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 3, 2) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি বস্তু 10 m/s বেগে চলছে। এর ভরবেগ কত kg m/s?$j$ and x.source_note = 'engine:SP.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$p = mv = 2 × 10।
= 20 kg m/s।

অন্যগুলো কেন নয়:
- **খ:** p = mv।
- **গ:** গুণ করতে হবে।
- **ঘ:** এটা গতিশক্তি।

> ভরবেগ ভেক্টর রাশি — বেগের দিকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি বস্তু 10 m/s বেগে চলছে। এর ভরবেগ কত kg m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100 kg m/s"},{"key":"b","text":"5 kg m/s"},{"key":"c","text":"12 kg m/s"},{"key":"d","text":"20 kg m/s"}]$j$::jsonb, 'engine:SP.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 3, 2) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি বস্তু 10 m/s বেগে চলছে। এর ভরবেগ কত kg m/s?$j$ and x.source_note = 'engine:SP.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$p = mv = 2 × 10।
= 20 kg m/s।

অন্যগুলো কেন নয়:
- **ক:** এটা গতিশক্তি।
- **খ:** p = mv।
- **গ:** গুণ করতে হবে।

> ভরবেগ ভেক্টর রাশি — বেগের দিকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 kg ভরের একটি বস্তু 20 m/s বেগে চলছে। এর ভরবেগ কত kg m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100 kg m/s"},{"key":"b","text":"25 kg m/s"},{"key":"c","text":"4 kg m/s"},{"key":"d","text":"1000 kg m/s"}]$j$::jsonb, 'engine:SP.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 3, 2) and not exists (select 1 from questions x where x.body = $j$5 kg ভরের একটি বস্তু 20 m/s বেগে চলছে। এর ভরবেগ কত kg m/s?$j$ and x.source_note = 'engine:SP.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$p = mv = 5 × 20।
= 100 kg m/s।

অন্যগুলো কেন নয়:
- **খ:** গুণ করতে হবে।
- **গ:** p = mv।
- **ঘ:** এটা গতিশক্তি।

> ভরবেগ ভেক্টর রাশি — বেগের দিকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি বস্তু 4 m/s বেগে চলছে। এর ভরবেগ কত kg m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8 kg m/s"},{"key":"b","text":"2 kg m/s"},{"key":"c","text":"6 kg m/s"},{"key":"d","text":"16 kg m/s"}]$j$::jsonb, 'engine:SP.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 3, 2) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি বস্তু 4 m/s বেগে চলছে। এর ভরবেগ কত kg m/s?$j$ and x.source_note = 'engine:SP.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$p = mv = 2 × 4।
= 8 kg m/s।

অন্যগুলো কেন নয়:
- **খ:** p = mv।
- **গ:** গুণ করতে হবে।
- **ঘ:** এটা গতিশক্তি।

> ভরবেগ ভেক্টর রাশি — বেগের দিকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 kg ভরের একটি বস্তু 4 m/s বেগে চলছে। এর ভরবেগ কত kg m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20 kg m/s"},{"key":"b","text":"0.8 kg m/s"},{"key":"c","text":"40 kg m/s"},{"key":"d","text":"9 kg m/s"}]$j$::jsonb, 'engine:SP.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 3, 2) and not exists (select 1 from questions x where x.body = $j$5 kg ভরের একটি বস্তু 4 m/s বেগে চলছে। এর ভরবেগ কত kg m/s?$j$ and x.source_note = 'engine:SP.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$p = mv = 5 × 4।
= 20 kg m/s।

অন্যগুলো কেন নয়:
- **খ:** p = mv।
- **গ:** এটা গতিশক্তি।
- **ঘ:** গুণ করতে হবে।

> ভরবেগ ভেক্টর রাশি — বেগের দিকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 kg ভরের একটি বস্তু 20 m/s বেগে চলছে। এর ভরবেগ কত kg m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 kg m/s"},{"key":"b","text":"100 kg m/s"},{"key":"c","text":"1000 kg m/s"},{"key":"d","text":"25 kg m/s"}]$j$::jsonb, 'engine:SP.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 3, 2) and not exists (select 1 from questions x where x.body = $j$5 kg ভরের একটি বস্তু 20 m/s বেগে চলছে। এর ভরবেগ কত kg m/s?$j$ and x.source_note = 'engine:SP.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$p = mv = 5 × 20।
= 100 kg m/s।

অন্যগুলো কেন নয়:
- **ক:** p = mv।
- **গ:** এটা গতিশক্তি।
- **ঘ:** গুণ করতে হবে।

> ভরবেগ ভেক্টর রাশি — বেগের দিকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি বস্তু 10 m/s বেগে চলছে। এর ভরবেগ কত kg m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20 kg m/s"},{"key":"b","text":"12 kg m/s"},{"key":"c","text":"100 kg m/s"},{"key":"d","text":"5 kg m/s"}]$j$::jsonb, 'engine:SP.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 3, 2) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি বস্তু 10 m/s বেগে চলছে। এর ভরবেগ কত kg m/s?$j$ and x.source_note = 'engine:SP.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$p = mv = 2 × 10।
= 20 kg m/s।

অন্যগুলো কেন নয়:
- **খ:** গুণ করতে হবে।
- **গ:** এটা গতিশক্তি।
- **ঘ:** p = mv।

> ভরবেগ ভেক্টর রাশি — বেগের দিকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 kg ভরের একটি বস্তু 4 m/s বেগে চলছে। এর ভরবেগ কত kg m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4.5 kg m/s"},{"key":"b","text":"4 kg m/s"},{"key":"c","text":"8 kg m/s"},{"key":"d","text":"2 kg m/s"}]$j$::jsonb, 'engine:SP.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 3, 2) and not exists (select 1 from questions x where x.body = $j$0.5 kg ভরের একটি বস্তু 4 m/s বেগে চলছে। এর ভরবেগ কত kg m/s?$j$ and x.source_note = 'engine:SP.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$p = mv = 0.5 × 4।
= 2 kg m/s।

অন্যগুলো কেন নয়:
- **ক:** গুণ করতে হবে।
- **খ:** এটা গতিশক্তি।
- **গ:** p = mv।

> ভরবেগ ভেক্টর রাশি — বেগের দিকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি বস্তু 20 m/s বেগে চলছে। এর ভরবেগ কত kg m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"40 kg m/s"},{"key":"b","text":"400 kg m/s"},{"key":"c","text":"22 kg m/s"},{"key":"d","text":"10 kg m/s"}]$j$::jsonb, 'engine:SP.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 3, 2) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি বস্তু 20 m/s বেগে চলছে। এর ভরবেগ কত kg m/s?$j$ and x.source_note = 'engine:SP.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$p = mv = 2 × 20।
= 40 kg m/s।

অন্যগুলো কেন নয়:
- **খ:** এটা গতিশক্তি।
- **গ:** গুণ করতে হবে।
- **ঘ:** p = mv।

> ভরবেগ ভেক্টর রাশি — বেগের দিকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 kg ভরের একটি বস্তু 20 m/s বেগে চলছে। এর ভরবেগ কত kg m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100 kg m/s"},{"key":"b","text":"10 kg m/s"},{"key":"c","text":"40 kg m/s"},{"key":"d","text":"20.5 kg m/s"}]$j$::jsonb, 'engine:SP.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 3, 2) and not exists (select 1 from questions x where x.body = $j$0.5 kg ভরের একটি বস্তু 20 m/s বেগে চলছে। এর ভরবেগ কত kg m/s?$j$ and x.source_note = 'engine:SP.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$p = mv = 0.5 × 20।
= 10 kg m/s।

অন্যগুলো কেন নয়:
- **ক:** এটা গতিশক্তি।
- **গ:** p = mv।
- **ঘ:** গুণ করতে হবে।

> ভরবেগ ভেক্টর রাশি — বেগের দিকে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.3.3.t001', pg_temp.tid('ssc_phy', 3, 3), 'template', 3, 'board', 'bn', $j${"kind":"template","id":"SP.3.3.t001","topic":3,"level":3,"vars":{"M":{"set":[2,4,5]},"m":{"set":[0.01,0.02,0.05]},"v":{"set":[200,300,400]}},"variants":[{"stems":["{M} kg ভরের একটি বন্দুক থেকে {m} kg ভরের গুলি {v} m/s বেগে ছোড়া হলো। বন্দুকের পশ্চাৎ বেগ কত m/s?"],"answer":"m*v/M","format":"r2","positive":true,"distractors":[{"expr":"M*v/m","why":"উল্টো অনুপাত।"},{"expr":"v","why":"ভরবেগ সমান, বেগ নয়।"},{"expr":"m*v","why":"বন্দুকের ভর দিয়ে ভাগ।"}],"solution":["আদি ভরবেগ শূন্য → MV = mv।","V = {m}×{v}/{M} = {=m*v/M|r2} m/s।"],"unit":"m/s"}],"concept":["ভরবেগের সংরক্ষণ: বাহ্যিক বল না থাকলে মোট ভরবেগ স্থির।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি বন্দুক থেকে 0.01 kg ভরের গুলি 400 m/s বেগে ছোড়া হলো। বন্দুকের পশ্চাৎ বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"4 m/s"},{"key":"b","text":"400 m/s"},{"key":"c","text":"80000 m/s"},{"key":"d","text":"2 m/s"}]$j$::jsonb, 'engine:SP.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 3, 3) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি বন্দুক থেকে 0.01 kg ভরের গুলি 400 m/s বেগে ছোড়া হলো। বন্দুকের পশ্চাৎ বেগ কত m/s?$j$ and x.source_note = 'engine:SP.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$আদি ভরবেগ শূন্য → MV = mv।
V = 0.01×400/2 = 2 m/s।

অন্যগুলো কেন নয়:
- **ক:** বন্দুকের ভর দিয়ে ভাগ।
- **খ:** ভরবেগ সমান, বেগ নয়।
- **গ:** উল্টো অনুপাত।

> ভরবেগের সংরক্ষণ: বাহ্যিক বল না থাকলে মোট ভরবেগ স্থির।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 kg ভরের একটি বন্দুক থেকে 0.05 kg ভরের গুলি 300 m/s বেগে ছোড়া হলো। বন্দুকের পশ্চাৎ বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"15 m/s"},{"key":"b","text":"300 m/s"},{"key":"c","text":"30000 m/s"},{"key":"d","text":"3 m/s"}]$j$::jsonb, 'engine:SP.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 3, 3) and not exists (select 1 from questions x where x.body = $j$5 kg ভরের একটি বন্দুক থেকে 0.05 kg ভরের গুলি 300 m/s বেগে ছোড়া হলো। বন্দুকের পশ্চাৎ বেগ কত m/s?$j$ and x.source_note = 'engine:SP.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$আদি ভরবেগ শূন্য → MV = mv।
V = 0.05×300/5 = 3 m/s।

অন্যগুলো কেন নয়:
- **ক:** বন্দুকের ভর দিয়ে ভাগ।
- **খ:** ভরবেগ সমান, বেগ নয়।
- **গ:** উল্টো অনুপাত।

> ভরবেগের সংরক্ষণ: বাহ্যিক বল না থাকলে মোট ভরবেগ স্থির।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 kg ভরের একটি বন্দুক থেকে 0.01 kg ভরের গুলি 200 m/s বেগে ছোড়া হলো। বন্দুকের পশ্চাৎ বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"200 m/s"},{"key":"b","text":"0.4 m/s"},{"key":"c","text":"100000 m/s"},{"key":"d","text":"2 m/s"}]$j$::jsonb, 'engine:SP.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 3, 3) and not exists (select 1 from questions x where x.body = $j$5 kg ভরের একটি বন্দুক থেকে 0.01 kg ভরের গুলি 200 m/s বেগে ছোড়া হলো। বন্দুকের পশ্চাৎ বেগ কত m/s?$j$ and x.source_note = 'engine:SP.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$আদি ভরবেগ শূন্য → MV = mv।
V = 0.01×200/5 = 0.4 m/s।

অন্যগুলো কেন নয়:
- **ক:** ভরবেগ সমান, বেগ নয়।
- **গ:** উল্টো অনুপাত।
- **ঘ:** বন্দুকের ভর দিয়ে ভাগ।

> ভরবেগের সংরক্ষণ: বাহ্যিক বল না থাকলে মোট ভরবেগ স্থির।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 kg ভরের একটি বন্দুক থেকে 0.02 kg ভরের গুলি 400 m/s বেগে ছোড়া হলো। বন্দুকের পশ্চাৎ বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"100000 m/s"},{"key":"b","text":"8 m/s"},{"key":"c","text":"400 m/s"},{"key":"d","text":"1.6 m/s"}]$j$::jsonb, 'engine:SP.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 3, 3) and not exists (select 1 from questions x where x.body = $j$5 kg ভরের একটি বন্দুক থেকে 0.02 kg ভরের গুলি 400 m/s বেগে ছোড়া হলো। বন্দুকের পশ্চাৎ বেগ কত m/s?$j$ and x.source_note = 'engine:SP.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$আদি ভরবেগ শূন্য → MV = mv।
V = 0.02×400/5 = 1.6 m/s।

অন্যগুলো কেন নয়:
- **ক:** উল্টো অনুপাত।
- **খ:** বন্দুকের ভর দিয়ে ভাগ।
- **গ:** ভরবেগ সমান, বেগ নয়।

> ভরবেগের সংরক্ষণ: বাহ্যিক বল না থাকলে মোট ভরবেগ স্থির।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি বন্দুক থেকে 0.02 kg ভরের গুলি 300 m/s বেগে ছোড়া হলো। বন্দুকের পশ্চাৎ বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"30000 m/s"},{"key":"b","text":"300 m/s"},{"key":"c","text":"3 m/s"},{"key":"d","text":"6 m/s"}]$j$::jsonb, 'engine:SP.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 3, 3) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি বন্দুক থেকে 0.02 kg ভরের গুলি 300 m/s বেগে ছোড়া হলো। বন্দুকের পশ্চাৎ বেগ কত m/s?$j$ and x.source_note = 'engine:SP.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$আদি ভরবেগ শূন্য → MV = mv।
V = 0.02×300/2 = 3 m/s।

অন্যগুলো কেন নয়:
- **ক:** উল্টো অনুপাত।
- **খ:** ভরবেগ সমান, বেগ নয়।
- **ঘ:** বন্দুকের ভর দিয়ে ভাগ।

> ভরবেগের সংরক্ষণ: বাহ্যিক বল না থাকলে মোট ভরবেগ স্থির।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি বন্দুক থেকে 0.01 kg ভরের গুলি 400 m/s বেগে ছোড়া হলো। বন্দুকের পশ্চাৎ বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"80000 m/s"},{"key":"b","text":"4 m/s"},{"key":"c","text":"2 m/s"},{"key":"d","text":"400 m/s"}]$j$::jsonb, 'engine:SP.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 3, 3) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি বন্দুক থেকে 0.01 kg ভরের গুলি 400 m/s বেগে ছোড়া হলো। বন্দুকের পশ্চাৎ বেগ কত m/s?$j$ and x.source_note = 'engine:SP.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$আদি ভরবেগ শূন্য → MV = mv।
V = 0.01×400/2 = 2 m/s।

অন্যগুলো কেন নয়:
- **ক:** উল্টো অনুপাত।
- **খ:** বন্দুকের ভর দিয়ে ভাগ।
- **ঘ:** ভরবেগ সমান, বেগ নয়।

> ভরবেগের সংরক্ষণ: বাহ্যিক বল না থাকলে মোট ভরবেগ স্থির।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 kg ভরের একটি বন্দুক থেকে 0.01 kg ভরের গুলি 300 m/s বেগে ছোড়া হলো। বন্দুকের পশ্চাৎ বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"300 m/s"},{"key":"b","text":"3 m/s"},{"key":"c","text":"0.75 m/s"},{"key":"d","text":"120000 m/s"}]$j$::jsonb, 'engine:SP.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 3, 3) and not exists (select 1 from questions x where x.body = $j$4 kg ভরের একটি বন্দুক থেকে 0.01 kg ভরের গুলি 300 m/s বেগে ছোড়া হলো। বন্দুকের পশ্চাৎ বেগ কত m/s?$j$ and x.source_note = 'engine:SP.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$আদি ভরবেগ শূন্য → MV = mv।
V = 0.01×300/4 = 0.75 m/s।

অন্যগুলো কেন নয়:
- **ক:** ভরবেগ সমান, বেগ নয়।
- **খ:** বন্দুকের ভর দিয়ে ভাগ।
- **ঘ:** উল্টো অনুপাত।

> ভরবেগের সংরক্ষণ: বাহ্যিক বল না থাকলে মোট ভরবেগ স্থির।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি বন্দুক থেকে 0.05 kg ভরের গুলি 300 m/s বেগে ছোড়া হলো। বন্দুকের পশ্চাৎ বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"15 m/s"},{"key":"b","text":"12000 m/s"},{"key":"c","text":"7.5 m/s"},{"key":"d","text":"300 m/s"}]$j$::jsonb, 'engine:SP.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 3, 3) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি বন্দুক থেকে 0.05 kg ভরের গুলি 300 m/s বেগে ছোড়া হলো। বন্দুকের পশ্চাৎ বেগ কত m/s?$j$ and x.source_note = 'engine:SP.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$আদি ভরবেগ শূন্য → MV = mv।
V = 0.05×300/2 = 7.5 m/s।

অন্যগুলো কেন নয়:
- **ক:** বন্দুকের ভর দিয়ে ভাগ।
- **খ:** উল্টো অনুপাত।
- **ঘ:** ভরবেগ সমান, বেগ নয়।

> ভরবেগের সংরক্ষণ: বাহ্যিক বল না থাকলে মোট ভরবেগ স্থির।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি বন্দুক থেকে 0.02 kg ভরের গুলি 400 m/s বেগে ছোড়া হলো। বন্দুকের পশ্চাৎ বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"4 m/s"},{"key":"b","text":"40000 m/s"},{"key":"c","text":"8 m/s"},{"key":"d","text":"400 m/s"}]$j$::jsonb, 'engine:SP.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 3, 3) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি বন্দুক থেকে 0.02 kg ভরের গুলি 400 m/s বেগে ছোড়া হলো। বন্দুকের পশ্চাৎ বেগ কত m/s?$j$ and x.source_note = 'engine:SP.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$আদি ভরবেগ শূন্য → MV = mv।
V = 0.02×400/2 = 4 m/s।

অন্যগুলো কেন নয়:
- **খ:** উল্টো অনুপাত।
- **গ:** বন্দুকের ভর দিয়ে ভাগ।
- **ঘ:** ভরবেগ সমান, বেগ নয়।

> ভরবেগের সংরক্ষণ: বাহ্যিক বল না থাকলে মোট ভরবেগ স্থির।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি বন্দুক থেকে 0.05 kg ভরের গুলি 400 m/s বেগে ছোড়া হলো। বন্দুকের পশ্চাৎ বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"400 m/s"},{"key":"b","text":"20 m/s"},{"key":"c","text":"10 m/s"},{"key":"d","text":"16000 m/s"}]$j$::jsonb, 'engine:SP.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 3, 3) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি বন্দুক থেকে 0.05 kg ভরের গুলি 400 m/s বেগে ছোড়া হলো। বন্দুকের পশ্চাৎ বেগ কত m/s?$j$ and x.source_note = 'engine:SP.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$আদি ভরবেগ শূন্য → MV = mv।
V = 0.05×400/2 = 10 m/s।

অন্যগুলো কেন নয়:
- **ক:** ভরবেগ সমান, বেগ নয়।
- **খ:** বন্দুকের ভর দিয়ে ভাগ।
- **ঘ:** উল্টো অনুপাত।

> ভরবেগের সংরক্ষণ: বাহ্যিক বল না থাকলে মোট ভরবেগ স্থির।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.3.1.q001', pg_temp.tid('ssc_phy', 3, 1), 'theory', 1, 'board', 'bn', $j${"kind":"theory","id":"SP.3.1.q001","topic":1,"level":1,"stems":["চলন্ত বাস হঠাৎ থামলে যাত্রীরা সামনে ঝুঁকে পড়ে কেন?"],"options":["গতি জড়তার জন্য","স্থিতি জড়তার জন্য","ঘর্ষণের জন্য","অভিকর্ষের জন্য"],"answer":0,"why_wrong":{"1":"স্থিতি জড়তায় বাস হঠাৎ চললে পেছনে হেলে।","2":"ঘর্ষণ বাস থামায়, কিন্তু ঝুঁকে পড়ার কারণ নয়।","3":"অভিকর্ষ নিচের দিকে।"},"explanation":["শরীরের উপরের অংশ গতিশীল থাকতে চায় — গতি জড়তা।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$চলন্ত বাস হঠাৎ থামলে যাত্রীরা সামনে ঝুঁকে পড়ে কেন?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"গতি জড়তার জন্য"},{"key":"b","text":"স্থিতি জড়তার জন্য"},{"key":"c","text":"ঘর্ষণের জন্য"},{"key":"d","text":"অভিকর্ষের জন্য"}]$j$::jsonb, 'engine:SP.3.1.q001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 3, 1) and not exists (select 1 from questions x where x.body = $j$চলন্ত বাস হঠাৎ থামলে যাত্রীরা সামনে ঝুঁকে পড়ে কেন?$j$ and x.source_note = 'engine:SP.3.1.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$শরীরের উপরের অংশ গতিশীল থাকতে চায় — গতি জড়তা।

অন্যগুলো কেন নয়:
- **খ:** স্থিতি জড়তায় বাস হঠাৎ চললে পেছনে হেলে।
- **গ:** ঘর্ষণ বাস থামায়, কিন্তু ঝুঁকে পড়ার কারণ নয়।
- **ঘ:** অভিকর্ষ নিচের দিকে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.3.4.q001', pg_temp.tid('ssc_phy', 3, 4), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"SP.3.4.q001","topic":4,"level":2,"stems":["কোনটি ঘর্ষণ কমানোর উপায় নয়?"],"options":["টায়ারে খাঁজ কাটা","বল বিয়ারিং ব্যবহার","পিচ্ছিলকারী তেল দেওয়া","তলকে মসৃণ করা"],"answer":0,"why_wrong":{"1":"বল বিয়ারিং আবর্ত ঘর্ষণে বদলে ঘর্ষণ কমায়।","2":"তেল ঘর্ষণ কমায়।","3":"মসৃণ তলে ঘর্ষণ কম।"},"explanation":["টায়ারের খাঁজ ঘর্ষণ বাড়ায় — যাতে পিছলে না যায়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি ঘর্ষণ কমানোর উপায় নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বল বিয়ারিং ব্যবহার"},{"key":"b","text":"তলকে মসৃণ করা"},{"key":"c","text":"পিচ্ছিলকারী তেল দেওয়া"},{"key":"d","text":"টায়ারে খাঁজ কাটা"}]$j$::jsonb, 'engine:SP.3.4.q001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 3, 4) and not exists (select 1 from questions x where x.body = $j$কোনটি ঘর্ষণ কমানোর উপায় নয়?$j$ and x.source_note = 'engine:SP.3.4.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$টায়ারের খাঁজ ঘর্ষণ বাড়ায় — যাতে পিছলে না যায়।

অন্যগুলো কেন নয়:
- **ক:** বল বিয়ারিং আবর্ত ঘর্ষণে বদলে ঘর্ষণ কমায়।
- **খ:** মসৃণ তলে ঘর্ষণ কম।
- **গ:** তেল ঘর্ষণ কমায়।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.4.1.t001', pg_temp.tid('ssc_phy', 4, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"SP.4.1.t001","topic":1,"level":2,"vars":{"F":{"set":[10,20,50]},"s":{"set":[2,5,10]}},"variants":[{"stems":["একটি বাক্সে {F} N বল প্রয়োগ করে বলের দিকে {s} m সরানো হলো। কৃতকাজ কত J?"],"answer":"F*s","format":"int","positive":true,"distractors":[{"expr":"F/s","why":"W = Fs।"},{"expr":"F*s/2","why":"বল ধ্রুব — ½ লাগবে না।"},{"expr":"F + s","why":"গুণ করতে হবে।"}],"solution":["W = Fs = {F} × {s}।","= {=F*s|int} J।"],"unit":"J"}],"concept":["বলের দিকে সরণ না হলে কাজ শূন্য।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বাক্সে 50 N বল প্রয়োগ করে বলের দিকে 2 m সরানো হলো। কৃতকাজ কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50 J"},{"key":"b","text":"100 J"},{"key":"c","text":"25 J"},{"key":"d","text":"52 J"}]$j$::jsonb, 'engine:SP.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 1) and not exists (select 1 from questions x where x.body = $j$একটি বাক্সে 50 N বল প্রয়োগ করে বলের দিকে 2 m সরানো হলো। কৃতকাজ কত J?$j$ and x.source_note = 'engine:SP.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$W = Fs = 50 × 2।
= 100 J।

অন্যগুলো কেন নয়:
- **ক:** বল ধ্রুব — ½ লাগবে না।
- **গ:** W = Fs।
- **ঘ:** গুণ করতে হবে।

> বলের দিকে সরণ না হলে কাজ শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বাক্সে 20 N বল প্রয়োগ করে বলের দিকে 5 m সরানো হলো। কৃতকাজ কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100 J"},{"key":"b","text":"4 J"},{"key":"c","text":"50 J"},{"key":"d","text":"25 J"}]$j$::jsonb, 'engine:SP.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 1) and not exists (select 1 from questions x where x.body = $j$একটি বাক্সে 20 N বল প্রয়োগ করে বলের দিকে 5 m সরানো হলো। কৃতকাজ কত J?$j$ and x.source_note = 'engine:SP.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$W = Fs = 20 × 5।
= 100 J।

অন্যগুলো কেন নয়:
- **খ:** W = Fs।
- **গ:** বল ধ্রুব — ½ লাগবে না।
- **ঘ:** গুণ করতে হবে।

> বলের দিকে সরণ না হলে কাজ শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বাক্সে 20 N বল প্রয়োগ করে বলের দিকে 2 m সরানো হলো। কৃতকাজ কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20 J"},{"key":"b","text":"10 J"},{"key":"c","text":"40 J"},{"key":"d","text":"22 J"}]$j$::jsonb, 'engine:SP.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 1) and not exists (select 1 from questions x where x.body = $j$একটি বাক্সে 20 N বল প্রয়োগ করে বলের দিকে 2 m সরানো হলো। কৃতকাজ কত J?$j$ and x.source_note = 'engine:SP.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$W = Fs = 20 × 2।
= 40 J।

অন্যগুলো কেন নয়:
- **ক:** বল ধ্রুব — ½ লাগবে না।
- **খ:** W = Fs।
- **ঘ:** গুণ করতে হবে।

> বলের দিকে সরণ না হলে কাজ শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বাক্সে 20 N বল প্রয়োগ করে বলের দিকে 10 m সরানো হলো। কৃতকাজ কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 J"},{"key":"b","text":"100 J"},{"key":"c","text":"200 J"},{"key":"d","text":"30 J"}]$j$::jsonb, 'engine:SP.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 1) and not exists (select 1 from questions x where x.body = $j$একটি বাক্সে 20 N বল প্রয়োগ করে বলের দিকে 10 m সরানো হলো। কৃতকাজ কত J?$j$ and x.source_note = 'engine:SP.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$W = Fs = 20 × 10।
= 200 J।

অন্যগুলো কেন নয়:
- **ক:** W = Fs।
- **খ:** বল ধ্রুব — ½ লাগবে না।
- **ঘ:** গুণ করতে হবে।

> বলের দিকে সরণ না হলে কাজ শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বাক্সে 20 N বল প্রয়োগ করে বলের দিকে 2 m সরানো হলো। কৃতকাজ কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 J"},{"key":"b","text":"22 J"},{"key":"c","text":"20 J"},{"key":"d","text":"40 J"}]$j$::jsonb, 'engine:SP.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 1) and not exists (select 1 from questions x where x.body = $j$একটি বাক্সে 20 N বল প্রয়োগ করে বলের দিকে 2 m সরানো হলো। কৃতকাজ কত J?$j$ and x.source_note = 'engine:SP.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$W = Fs = 20 × 2।
= 40 J।

অন্যগুলো কেন নয়:
- **ক:** W = Fs।
- **খ:** গুণ করতে হবে।
- **গ:** বল ধ্রুব — ½ লাগবে না।

> বলের দিকে সরণ না হলে কাজ শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বাক্সে 10 N বল প্রয়োগ করে বলের দিকে 2 m সরানো হলো। কৃতকাজ কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 J"},{"key":"b","text":"12 J"},{"key":"c","text":"20 J"},{"key":"d","text":"10 J"}]$j$::jsonb, 'engine:SP.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 1) and not exists (select 1 from questions x where x.body = $j$একটি বাক্সে 10 N বল প্রয়োগ করে বলের দিকে 2 m সরানো হলো। কৃতকাজ কত J?$j$ and x.source_note = 'engine:SP.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$W = Fs = 10 × 2।
= 20 J।

অন্যগুলো কেন নয়:
- **ক:** W = Fs।
- **খ:** গুণ করতে হবে।
- **ঘ:** বল ধ্রুব — ½ লাগবে না।

> বলের দিকে সরণ না হলে কাজ শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বাক্সে 20 N বল প্রয়োগ করে বলের দিকে 2 m সরানো হলো। কৃতকাজ কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"22 J"},{"key":"b","text":"40 J"},{"key":"c","text":"20 J"},{"key":"d","text":"10 J"}]$j$::jsonb, 'engine:SP.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 1) and not exists (select 1 from questions x where x.body = $j$একটি বাক্সে 20 N বল প্রয়োগ করে বলের দিকে 2 m সরানো হলো। কৃতকাজ কত J?$j$ and x.source_note = 'engine:SP.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$W = Fs = 20 × 2।
= 40 J।

অন্যগুলো কেন নয়:
- **ক:** গুণ করতে হবে।
- **গ:** বল ধ্রুব — ½ লাগবে না।
- **ঘ:** W = Fs।

> বলের দিকে সরণ না হলে কাজ শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বাক্সে 10 N বল প্রয়োগ করে বলের দিকে 5 m সরানো হলো। কৃতকাজ কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 J"},{"key":"b","text":"15 J"},{"key":"c","text":"25 J"},{"key":"d","text":"50 J"}]$j$::jsonb, 'engine:SP.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 1) and not exists (select 1 from questions x where x.body = $j$একটি বাক্সে 10 N বল প্রয়োগ করে বলের দিকে 5 m সরানো হলো। কৃতকাজ কত J?$j$ and x.source_note = 'engine:SP.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$W = Fs = 10 × 5।
= 50 J।

অন্যগুলো কেন নয়:
- **ক:** W = Fs।
- **খ:** গুণ করতে হবে।
- **গ:** বল ধ্রুব — ½ লাগবে না।

> বলের দিকে সরণ না হলে কাজ শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বাক্সে 20 N বল প্রয়োগ করে বলের দিকে 2 m সরানো হলো। কৃতকাজ কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"40 J"},{"key":"b","text":"10 J"},{"key":"c","text":"22 J"},{"key":"d","text":"20 J"}]$j$::jsonb, 'engine:SP.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 1) and not exists (select 1 from questions x where x.body = $j$একটি বাক্সে 20 N বল প্রয়োগ করে বলের দিকে 2 m সরানো হলো। কৃতকাজ কত J?$j$ and x.source_note = 'engine:SP.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$W = Fs = 20 × 2।
= 40 J।

অন্যগুলো কেন নয়:
- **খ:** W = Fs।
- **গ:** গুণ করতে হবে।
- **ঘ:** বল ধ্রুব — ½ লাগবে না।

> বলের দিকে সরণ না হলে কাজ শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বাক্সে 50 N বল প্রয়োগ করে বলের দিকে 2 m সরানো হলো। কৃতকাজ কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100 J"},{"key":"b","text":"52 J"},{"key":"c","text":"50 J"},{"key":"d","text":"25 J"}]$j$::jsonb, 'engine:SP.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 1) and not exists (select 1 from questions x where x.body = $j$একটি বাক্সে 50 N বল প্রয়োগ করে বলের দিকে 2 m সরানো হলো। কৃতকাজ কত J?$j$ and x.source_note = 'engine:SP.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$W = Fs = 50 × 2।
= 100 J।

অন্যগুলো কেন নয়:
- **খ:** গুণ করতে হবে।
- **গ:** বল ধ্রুব — ½ লাগবে না।
- **ঘ:** W = Fs।

> বলের দিকে সরণ না হলে কাজ শূন্য।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.4.2.t001', pg_temp.tid('ssc_phy', 4, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"SP.4.2.t001","topic":2,"level":2,"vars":{"m":{"set":[2,5,10]},"v":{"set":[2,4,6,10]}},"variants":[{"stems":["{m} kg ভরের একটি বস্তু {v} m/s বেগে চলছে। এর গতিশক্তি কত J?"],"answer":"m*v*v/2","format":"r1","positive":true,"distractors":[{"expr":"m*v*v","why":"E = ½mv²।"},{"expr":"m*v/2","why":"বেগের বর্গ।"},{"expr":"m*v","why":"এটা ভরবেগ।"}],"solution":["Eₖ = ½mv² = ½ × {m} × {v}²।","= {=m*v*v/2|r1} J।"],"unit":"J"}],"concept":["বেগ দ্বিগুণ হলে গতিশক্তি চারগুণ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 kg ভরের একটি বস্তু 10 m/s বেগে চলছে। এর গতিশক্তি কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"500 J"},{"key":"b","text":"50 J"},{"key":"c","text":"25 J"},{"key":"d","text":"250 J"}]$j$::jsonb, 'engine:SP.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 2) and not exists (select 1 from questions x where x.body = $j$5 kg ভরের একটি বস্তু 10 m/s বেগে চলছে। এর গতিশক্তি কত J?$j$ and x.source_note = 'engine:SP.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Eₖ = ½mv² = ½ × 5 × 10²।
= 250 J।

অন্যগুলো কেন নয়:
- **ক:** E = ½mv²।
- **খ:** এটা ভরবেগ।
- **গ:** বেগের বর্গ।

> বেগ দ্বিগুণ হলে গতিশক্তি চারগুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 kg ভরের একটি বস্তু 6 m/s বেগে চলছে। এর গতিশক্তি কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"30 J"},{"key":"b","text":"60 J"},{"key":"c","text":"180 J"},{"key":"d","text":"360 J"}]$j$::jsonb, 'engine:SP.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 2) and not exists (select 1 from questions x where x.body = $j$10 kg ভরের একটি বস্তু 6 m/s বেগে চলছে। এর গতিশক্তি কত J?$j$ and x.source_note = 'engine:SP.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Eₖ = ½mv² = ½ × 10 × 6²।
= 180 J।

অন্যগুলো কেন নয়:
- **ক:** বেগের বর্গ।
- **খ:** এটা ভরবেগ।
- **ঘ:** E = ½mv²।

> বেগ দ্বিগুণ হলে গতিশক্তি চারগুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি বস্তু 10 m/s বেগে চলছে। এর গতিশক্তি কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 J"},{"key":"b","text":"200 J"},{"key":"c","text":"20 J"},{"key":"d","text":"100 J"}]$j$::jsonb, 'engine:SP.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 2) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি বস্তু 10 m/s বেগে চলছে। এর গতিশক্তি কত J?$j$ and x.source_note = 'engine:SP.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Eₖ = ½mv² = ½ × 2 × 10²।
= 100 J।

অন্যগুলো কেন নয়:
- **ক:** বেগের বর্গ।
- **খ:** E = ½mv²।
- **গ:** এটা ভরবেগ।

> বেগ দ্বিগুণ হলে গতিশক্তি চারগুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 kg ভরের একটি বস্তু 6 m/s বেগে চলছে। এর গতিশক্তি কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"90 J"},{"key":"b","text":"30 J"},{"key":"c","text":"15 J"},{"key":"d","text":"180 J"}]$j$::jsonb, 'engine:SP.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 2) and not exists (select 1 from questions x where x.body = $j$5 kg ভরের একটি বস্তু 6 m/s বেগে চলছে। এর গতিশক্তি কত J?$j$ and x.source_note = 'engine:SP.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Eₖ = ½mv² = ½ × 5 × 6²।
= 90 J।

অন্যগুলো কেন নয়:
- **খ:** এটা ভরবেগ।
- **গ:** বেগের বর্গ।
- **ঘ:** E = ½mv²।

> বেগ দ্বিগুণ হলে গতিশক্তি চারগুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 kg ভরের একটি বস্তু 4 m/s বেগে চলছে। এর গতিশক্তি কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20 J"},{"key":"b","text":"80 J"},{"key":"c","text":"160 J"},{"key":"d","text":"40 J"}]$j$::jsonb, 'engine:SP.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 2) and not exists (select 1 from questions x where x.body = $j$10 kg ভরের একটি বস্তু 4 m/s বেগে চলছে। এর গতিশক্তি কত J?$j$ and x.source_note = 'engine:SP.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Eₖ = ½mv² = ½ × 10 × 4²।
= 80 J।

অন্যগুলো কেন নয়:
- **ক:** বেগের বর্গ।
- **গ:** E = ½mv²।
- **ঘ:** এটা ভরবেগ।

> বেগ দ্বিগুণ হলে গতিশক্তি চারগুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 kg ভরের একটি বস্তু 10 m/s বেগে চলছে। এর গতিশক্তি কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50 J"},{"key":"b","text":"500 J"},{"key":"c","text":"100 J"},{"key":"d","text":"1000 J"}]$j$::jsonb, 'engine:SP.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 2) and not exists (select 1 from questions x where x.body = $j$10 kg ভরের একটি বস্তু 10 m/s বেগে চলছে। এর গতিশক্তি কত J?$j$ and x.source_note = 'engine:SP.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Eₖ = ½mv² = ½ × 10 × 10²।
= 500 J।

অন্যগুলো কেন নয়:
- **ক:** বেগের বর্গ।
- **গ:** এটা ভরবেগ।
- **ঘ:** E = ½mv²।

> বেগ দ্বিগুণ হলে গতিশক্তি চারগুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 kg ভরের একটি বস্তু 6 m/s বেগে চলছে। এর গতিশক্তি কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"60 J"},{"key":"b","text":"360 J"},{"key":"c","text":"180 J"},{"key":"d","text":"30 J"}]$j$::jsonb, 'engine:SP.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 2) and not exists (select 1 from questions x where x.body = $j$10 kg ভরের একটি বস্তু 6 m/s বেগে চলছে। এর গতিশক্তি কত J?$j$ and x.source_note = 'engine:SP.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Eₖ = ½mv² = ½ × 10 × 6²।
= 180 J।

অন্যগুলো কেন নয়:
- **ক:** এটা ভরবেগ।
- **খ:** E = ½mv²।
- **ঘ:** বেগের বর্গ।

> বেগ দ্বিগুণ হলে গতিশক্তি চারগুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 kg ভরের একটি বস্তু 6 m/s বেগে চলছে। এর গতিশক্তি কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"15 J"},{"key":"b","text":"180 J"},{"key":"c","text":"30 J"},{"key":"d","text":"90 J"}]$j$::jsonb, 'engine:SP.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 2) and not exists (select 1 from questions x where x.body = $j$5 kg ভরের একটি বস্তু 6 m/s বেগে চলছে। এর গতিশক্তি কত J?$j$ and x.source_note = 'engine:SP.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Eₖ = ½mv² = ½ × 5 × 6²।
= 90 J।

অন্যগুলো কেন নয়:
- **ক:** বেগের বর্গ।
- **খ:** E = ½mv²।
- **গ:** এটা ভরবেগ।

> বেগ দ্বিগুণ হলে গতিশক্তি চারগুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 kg ভরের একটি বস্তু 10 m/s বেগে চলছে। এর গতিশক্তি কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100 J"},{"key":"b","text":"500 J"},{"key":"c","text":"50 J"},{"key":"d","text":"1000 J"}]$j$::jsonb, 'engine:SP.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 2) and not exists (select 1 from questions x where x.body = $j$10 kg ভরের একটি বস্তু 10 m/s বেগে চলছে। এর গতিশক্তি কত J?$j$ and x.source_note = 'engine:SP.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Eₖ = ½mv² = ½ × 10 × 10²।
= 500 J।

অন্যগুলো কেন নয়:
- **ক:** এটা ভরবেগ।
- **গ:** বেগের বর্গ।
- **ঘ:** E = ½mv²।

> বেগ দ্বিগুণ হলে গতিশক্তি চারগুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 kg ভরের একটি বস্তু 6 m/s বেগে চলছে। এর গতিশক্তি কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"360 J"},{"key":"b","text":"60 J"},{"key":"c","text":"180 J"},{"key":"d","text":"30 J"}]$j$::jsonb, 'engine:SP.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 2) and not exists (select 1 from questions x where x.body = $j$10 kg ভরের একটি বস্তু 6 m/s বেগে চলছে। এর গতিশক্তি কত J?$j$ and x.source_note = 'engine:SP.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Eₖ = ½mv² = ½ × 10 × 6²।
= 180 J।

অন্যগুলো কেন নয়:
- **ক:** E = ½mv²।
- **খ:** এটা ভরবেগ।
- **ঘ:** বেগের বর্গ।

> বেগ দ্বিগুণ হলে গতিশক্তি চারগুণ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.4.2.t002', pg_temp.tid('ssc_phy', 4, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"SP.4.2.t002","topic":2,"level":2,"vars":{"m":{"set":[2,5,10,50]},"h":{"set":[3,5,10,20]}},"variants":[{"stems":["{m} kg ভরের একটি বস্তুকে {h} m উঁচুতে তুললে বিভবশক্তি কত J? (g = 9.8 m/s²)"],"answer":"m*9.8*h","format":"r1","positive":true,"distractors":[{"expr":"m*h","why":"g দিয়ে গুণ।"},{"expr":"m*9.8*h/2","why":"Eₚ = mgh।"},{"expr":"9.8*h","why":"ভর দিয়ে গুণ।"}],"solution":["Eₚ = mgh = {m} × 9.8 × {h}।","= {=m*9.8*h|r1} J।"],"unit":"J"}],"concept":["বিভবশক্তি অবস্থানের কারণে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 kg ভরের একটি বস্তুকে 20 m উঁচুতে তুললে বিভবশক্তি কত J? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"980 J"},{"key":"b","text":"196 J"},{"key":"c","text":"490 J"},{"key":"d","text":"100 J"}]$j$::jsonb, 'engine:SP.4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 2) and not exists (select 1 from questions x where x.body = $j$5 kg ভরের একটি বস্তুকে 20 m উঁচুতে তুললে বিভবশক্তি কত J? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Eₚ = mgh = 5 × 9.8 × 20।
= 980 J।

অন্যগুলো কেন নয়:
- **খ:** ভর দিয়ে গুণ।
- **গ:** Eₚ = mgh।
- **ঘ:** g দিয়ে গুণ।

> বিভবশক্তি অবস্থানের কারণে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 kg ভরের একটি বস্তুকে 5 m উঁচুতে তুললে বিভবশক্তি কত J? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"250 J"},{"key":"b","text":"2450 J"},{"key":"c","text":"1225 J"},{"key":"d","text":"49 J"}]$j$::jsonb, 'engine:SP.4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 2) and not exists (select 1 from questions x where x.body = $j$50 kg ভরের একটি বস্তুকে 5 m উঁচুতে তুললে বিভবশক্তি কত J? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Eₚ = mgh = 50 × 9.8 × 5।
= 2450 J।

অন্যগুলো কেন নয়:
- **ক:** g দিয়ে গুণ।
- **গ:** Eₚ = mgh।
- **ঘ:** ভর দিয়ে গুণ।

> বিভবশক্তি অবস্থানের কারণে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 kg ভরের একটি বস্তুকে 10 m উঁচুতে তুললে বিভবশক্তি কত J? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"98 J"},{"key":"b","text":"490 J"},{"key":"c","text":"100 J"},{"key":"d","text":"980 J"}]$j$::jsonb, 'engine:SP.4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 2) and not exists (select 1 from questions x where x.body = $j$10 kg ভরের একটি বস্তুকে 10 m উঁচুতে তুললে বিভবশক্তি কত J? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Eₚ = mgh = 10 × 9.8 × 10।
= 980 J।

অন্যগুলো কেন নয়:
- **ক:** ভর দিয়ে গুণ।
- **খ:** Eₚ = mgh।
- **গ:** g দিয়ে গুণ।

> বিভবশক্তি অবস্থানের কারণে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 kg ভরের একটি বস্তুকে 3 m উঁচুতে তুললে বিভবশক্তি কত J? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"147 J"},{"key":"b","text":"29.4 J"},{"key":"c","text":"294 J"},{"key":"d","text":"30 J"}]$j$::jsonb, 'engine:SP.4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 2) and not exists (select 1 from questions x where x.body = $j$10 kg ভরের একটি বস্তুকে 3 m উঁচুতে তুললে বিভবশক্তি কত J? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Eₚ = mgh = 10 × 9.8 × 3।
= 294 J।

অন্যগুলো কেন নয়:
- **ক:** Eₚ = mgh।
- **খ:** ভর দিয়ে গুণ।
- **ঘ:** g দিয়ে গুণ।

> বিভবশক্তি অবস্থানের কারণে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 kg ভরের একটি বস্তুকে 10 m উঁচুতে তুললে বিভবশক্তি কত J? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100 J"},{"key":"b","text":"98 J"},{"key":"c","text":"980 J"},{"key":"d","text":"490 J"}]$j$::jsonb, 'engine:SP.4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 2) and not exists (select 1 from questions x where x.body = $j$10 kg ভরের একটি বস্তুকে 10 m উঁচুতে তুললে বিভবশক্তি কত J? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Eₚ = mgh = 10 × 9.8 × 10।
= 980 J।

অন্যগুলো কেন নয়:
- **ক:** g দিয়ে গুণ।
- **খ:** ভর দিয়ে গুণ।
- **ঘ:** Eₚ = mgh।

> বিভবশক্তি অবস্থানের কারণে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 kg ভরের একটি বস্তুকে 20 m উঁচুতে তুললে বিভবশক্তি কত J? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100 J"},{"key":"b","text":"980 J"},{"key":"c","text":"196 J"},{"key":"d","text":"490 J"}]$j$::jsonb, 'engine:SP.4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 2) and not exists (select 1 from questions x where x.body = $j$5 kg ভরের একটি বস্তুকে 20 m উঁচুতে তুললে বিভবশক্তি কত J? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Eₚ = mgh = 5 × 9.8 × 20।
= 980 J।

অন্যগুলো কেন নয়:
- **ক:** g দিয়ে গুণ।
- **গ:** ভর দিয়ে গুণ।
- **ঘ:** Eₚ = mgh।

> বিভবশক্তি অবস্থানের কারণে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 kg ভরের একটি বস্তুকে 20 m উঁচুতে তুললে বিভবশক্তি কত J? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1000 J"},{"key":"b","text":"9800 J"},{"key":"c","text":"4900 J"},{"key":"d","text":"196 J"}]$j$::jsonb, 'engine:SP.4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 2) and not exists (select 1 from questions x where x.body = $j$50 kg ভরের একটি বস্তুকে 20 m উঁচুতে তুললে বিভবশক্তি কত J? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Eₚ = mgh = 50 × 9.8 × 20।
= 9800 J।

অন্যগুলো কেন নয়:
- **ক:** g দিয়ে গুণ।
- **গ:** Eₚ = mgh।
- **ঘ:** ভর দিয়ে গুণ।

> বিভবশক্তি অবস্থানের কারণে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি বস্তুকে 10 m উঁচুতে তুললে বিভবশক্তি কত J? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"196 J"},{"key":"b","text":"392 J"},{"key":"c","text":"20 J"},{"key":"d","text":"98 J"}]$j$::jsonb, 'engine:SP.4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 2) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি বস্তুকে 10 m উঁচুতে তুললে বিভবশক্তি কত J? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Eₚ = mgh = 2 × 9.8 × 10।
= 196 J।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** g দিয়ে গুণ।
- **ঘ:** Eₚ = mgh।

> বিভবশক্তি অবস্থানের কারণে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 kg ভরের একটি বস্তুকে 10 m উঁচুতে তুললে বিভবশক্তি কত J? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"98 J"},{"key":"b","text":"980 J"},{"key":"c","text":"490 J"},{"key":"d","text":"100 J"}]$j$::jsonb, 'engine:SP.4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 2) and not exists (select 1 from questions x where x.body = $j$10 kg ভরের একটি বস্তুকে 10 m উঁচুতে তুললে বিভবশক্তি কত J? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Eₚ = mgh = 10 × 9.8 × 10।
= 980 J।

অন্যগুলো কেন নয়:
- **ক:** ভর দিয়ে গুণ।
- **গ:** Eₚ = mgh।
- **ঘ:** g দিয়ে গুণ।

> বিভবশক্তি অবস্থানের কারণে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 kg ভরের একটি বস্তুকে 3 m উঁচুতে তুললে বিভবশক্তি কত J? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"147 J"},{"key":"b","text":"29.4 J"},{"key":"c","text":"30 J"},{"key":"d","text":"294 J"}]$j$::jsonb, 'engine:SP.4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 2) and not exists (select 1 from questions x where x.body = $j$10 kg ভরের একটি বস্তুকে 3 m উঁচুতে তুললে বিভবশক্তি কত J? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Eₚ = mgh = 10 × 9.8 × 3।
= 294 J।

অন্যগুলো কেন নয়:
- **ক:** Eₚ = mgh।
- **খ:** ভর দিয়ে গুণ।
- **গ:** g দিয়ে গুণ।

> বিভবশক্তি অবস্থানের কারণে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.4.4.t001', pg_temp.tid('ssc_phy', 4, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"SP.4.4.t001","topic":4,"level":2,"vars":{"m":{"set":[40,50,60]},"h":{"set":[3,5,10]},"t":{"set":[5,10,20]}},"variants":[{"stems":["{m} kg ভরের একজন লোক {t} s-এ {h} m উঁচু সিঁড়ি বেয়ে উঠল। তার ক্ষমতা কত W? (g = 9.8 m/s²)"],"answer":"m*9.8*h/t","format":"r1","positive":true,"distractors":[{"expr":"m*9.8*h","why":"এটা কাজ; সময় দিয়ে ভাগ।"},{"expr":"m*h/t","why":"g দিয়ে গুণ।"},{"expr":"m*9.8*h*t","why":"P = W/t।"}],"solution":["W = mgh = {=m*9.8*h|r1} J।","P = W/t = {=m*9.8*h/t|r1} W।"],"unit":"W"}],"concept":["1 অশ্বক্ষমতা = 746 W।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60 kg ভরের একজন লোক 20 s-এ 3 m উঁচু সিঁড়ি বেয়ে উঠল। তার ক্ষমতা কত W? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"35280 W"},{"key":"b","text":"9 W"},{"key":"c","text":"88.2 W"},{"key":"d","text":"1764 W"}]$j$::jsonb, 'engine:SP.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 4) and not exists (select 1 from questions x where x.body = $j$60 kg ভরের একজন লোক 20 s-এ 3 m উঁচু সিঁড়ি বেয়ে উঠল। তার ক্ষমতা কত W? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$W = mgh = 1764 J।
P = W/t = 88.2 W।

অন্যগুলো কেন নয়:
- **ক:** P = W/t।
- **খ:** g দিয়ে গুণ।
- **ঘ:** এটা কাজ; সময় দিয়ে ভাগ।

> 1 অশ্বক্ষমতা = 746 W।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$40 kg ভরের একজন লোক 20 s-এ 10 m উঁচু সিঁড়ি বেয়ে উঠল। তার ক্ষমতা কত W? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"78400 W"},{"key":"b","text":"196 W"},{"key":"c","text":"20 W"},{"key":"d","text":"3920 W"}]$j$::jsonb, 'engine:SP.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 4) and not exists (select 1 from questions x where x.body = $j$40 kg ভরের একজন লোক 20 s-এ 10 m উঁচু সিঁড়ি বেয়ে উঠল। তার ক্ষমতা কত W? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$W = mgh = 3920 J।
P = W/t = 196 W।

অন্যগুলো কেন নয়:
- **ক:** P = W/t।
- **গ:** g দিয়ে গুণ।
- **ঘ:** এটা কাজ; সময় দিয়ে ভাগ।

> 1 অশ্বক্ষমতা = 746 W।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60 kg ভরের একজন লোক 10 s-এ 10 m উঁচু সিঁড়ি বেয়ে উঠল। তার ক্ষমতা কত W? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"60 W"},{"key":"b","text":"588 W"},{"key":"c","text":"5880 W"},{"key":"d","text":"58800 W"}]$j$::jsonb, 'engine:SP.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 4) and not exists (select 1 from questions x where x.body = $j$60 kg ভরের একজন লোক 10 s-এ 10 m উঁচু সিঁড়ি বেয়ে উঠল। তার ক্ষমতা কত W? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$W = mgh = 5880 J।
P = W/t = 588 W।

অন্যগুলো কেন নয়:
- **ক:** g দিয়ে গুণ।
- **গ:** এটা কাজ; সময় দিয়ে ভাগ।
- **ঘ:** P = W/t।

> 1 অশ্বক্ষমতা = 746 W।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$40 kg ভরের একজন লোক 10 s-এ 3 m উঁচু সিঁড়ি বেয়ে উঠল। তার ক্ষমতা কত W? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"11760 W"},{"key":"b","text":"12 W"},{"key":"c","text":"117.6 W"},{"key":"d","text":"1176 W"}]$j$::jsonb, 'engine:SP.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 4) and not exists (select 1 from questions x where x.body = $j$40 kg ভরের একজন লোক 10 s-এ 3 m উঁচু সিঁড়ি বেয়ে উঠল। তার ক্ষমতা কত W? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$W = mgh = 1176 J।
P = W/t = 117.6 W।

অন্যগুলো কেন নয়:
- **ক:** P = W/t।
- **খ:** g দিয়ে গুণ।
- **ঘ:** এটা কাজ; সময় দিয়ে ভাগ।

> 1 অশ্বক্ষমতা = 746 W।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$40 kg ভরের একজন লোক 10 s-এ 10 m উঁচু সিঁড়ি বেয়ে উঠল। তার ক্ষমতা কত W? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"39200 W"},{"key":"b","text":"40 W"},{"key":"c","text":"3920 W"},{"key":"d","text":"392 W"}]$j$::jsonb, 'engine:SP.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 4) and not exists (select 1 from questions x where x.body = $j$40 kg ভরের একজন লোক 10 s-এ 10 m উঁচু সিঁড়ি বেয়ে উঠল। তার ক্ষমতা কত W? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$W = mgh = 3920 J।
P = W/t = 392 W।

অন্যগুলো কেন নয়:
- **ক:** P = W/t।
- **খ:** g দিয়ে গুণ।
- **গ:** এটা কাজ; সময় দিয়ে ভাগ।

> 1 অশ্বক্ষমতা = 746 W।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$40 kg ভরের একজন লোক 5 s-এ 3 m উঁচু সিঁড়ি বেয়ে উঠল। তার ক্ষমতা কত W? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"24 W"},{"key":"b","text":"235.2 W"},{"key":"c","text":"5880 W"},{"key":"d","text":"1176 W"}]$j$::jsonb, 'engine:SP.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 4) and not exists (select 1 from questions x where x.body = $j$40 kg ভরের একজন লোক 5 s-এ 3 m উঁচু সিঁড়ি বেয়ে উঠল। তার ক্ষমতা কত W? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$W = mgh = 1176 J।
P = W/t = 235.2 W।

অন্যগুলো কেন নয়:
- **ক:** g দিয়ে গুণ।
- **গ:** P = W/t।
- **ঘ:** এটা কাজ; সময় দিয়ে ভাগ।

> 1 অশ্বক্ষমতা = 746 W।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 kg ভরের একজন লোক 5 s-এ 10 m উঁচু সিঁড়ি বেয়ে উঠল। তার ক্ষমতা কত W? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100 W"},{"key":"b","text":"24500 W"},{"key":"c","text":"4900 W"},{"key":"d","text":"980 W"}]$j$::jsonb, 'engine:SP.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 4) and not exists (select 1 from questions x where x.body = $j$50 kg ভরের একজন লোক 5 s-এ 10 m উঁচু সিঁড়ি বেয়ে উঠল। তার ক্ষমতা কত W? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$W = mgh = 4900 J।
P = W/t = 980 W।

অন্যগুলো কেন নয়:
- **ক:** g দিয়ে গুণ।
- **খ:** P = W/t।
- **গ:** এটা কাজ; সময় দিয়ে ভাগ।

> 1 অশ্বক্ষমতা = 746 W।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$40 kg ভরের একজন লোক 20 s-এ 3 m উঁচু সিঁড়ি বেয়ে উঠল। তার ক্ষমতা কত W? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6 W"},{"key":"b","text":"58.8 W"},{"key":"c","text":"1176 W"},{"key":"d","text":"23520 W"}]$j$::jsonb, 'engine:SP.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 4) and not exists (select 1 from questions x where x.body = $j$40 kg ভরের একজন লোক 20 s-এ 3 m উঁচু সিঁড়ি বেয়ে উঠল। তার ক্ষমতা কত W? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$W = mgh = 1176 J।
P = W/t = 58.8 W।

অন্যগুলো কেন নয়:
- **ক:** g দিয়ে গুণ।
- **গ:** এটা কাজ; সময় দিয়ে ভাগ।
- **ঘ:** P = W/t।

> 1 অশ্বক্ষমতা = 746 W।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 kg ভরের একজন লোক 20 s-এ 3 m উঁচু সিঁড়ি বেয়ে উঠল। তার ক্ষমতা কত W? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1470 W"},{"key":"b","text":"7.5 W"},{"key":"c","text":"73.5 W"},{"key":"d","text":"29400 W"}]$j$::jsonb, 'engine:SP.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 4) and not exists (select 1 from questions x where x.body = $j$50 kg ভরের একজন লোক 20 s-এ 3 m উঁচু সিঁড়ি বেয়ে উঠল। তার ক্ষমতা কত W? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$W = mgh = 1470 J।
P = W/t = 73.5 W।

অন্যগুলো কেন নয়:
- **ক:** এটা কাজ; সময় দিয়ে ভাগ।
- **খ:** g দিয়ে গুণ।
- **ঘ:** P = W/t।

> 1 অশ্বক্ষমতা = 746 W।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$40 kg ভরের একজন লোক 20 s-এ 3 m উঁচু সিঁড়ি বেয়ে উঠল। তার ক্ষমতা কত W? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1176 W"},{"key":"b","text":"58.8 W"},{"key":"c","text":"6 W"},{"key":"d","text":"23520 W"}]$j$::jsonb, 'engine:SP.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 4) and not exists (select 1 from questions x where x.body = $j$40 kg ভরের একজন লোক 20 s-এ 3 m উঁচু সিঁড়ি বেয়ে উঠল। তার ক্ষমতা কত W? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$W = mgh = 1176 J।
P = W/t = 58.8 W।

অন্যগুলো কেন নয়:
- **ক:** এটা কাজ; সময় দিয়ে ভাগ।
- **গ:** g দিয়ে গুণ।
- **ঘ:** P = W/t।

> 1 অশ্বক্ষমতা = 746 W।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.4.4.t002', pg_temp.tid('ssc_phy', 4, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"SP.4.4.t002","topic":4,"level":2,"vars":{"o":{"set":[300,400,600]},"i":{"set":[500,800,1000]}},"variants":[{"stems":["একটি মোটরে {i} J শক্তি দিলে {o} J কার্যকর কাজ পাওয়া যায়। কর্মদক্ষতা কত %?"],"answer":"o/i*100","format":"r1","positive":true,"distractors":[{"expr":"i/o*100","why":"দক্ষতা = লভ্য/প্রদত্ত।"},{"expr":"(i - o)/i*100","why":"এটা অপচয়ের অংশ।"},{"expr":"o/i","why":"শতকরায় ×100।"}],"solution":["η = {o}/{i} × 100।","= {=o/i*100|r1}%।"],"unit":"%"}],"concept":["কোনো যন্ত্রের দক্ষতা 100% হয় না।"],"constraints":["o < i"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মোটরে 1000 J শক্তি দিলে 400 J কার্যকর কাজ পাওয়া যায়। কর্মদক্ষতা কত %?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"40 %"},{"key":"b","text":"0.4 %"},{"key":"c","text":"250 %"},{"key":"d","text":"60 %"}]$j$::jsonb, 'engine:SP.4.4.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 4) and not exists (select 1 from questions x where x.body = $j$একটি মোটরে 1000 J শক্তি দিলে 400 J কার্যকর কাজ পাওয়া যায়। কর্মদক্ষতা কত %?$j$ and x.source_note = 'engine:SP.4.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$η = 400/1000 × 100।
= 40%।

অন্যগুলো কেন নয়:
- **খ:** শতকরায় ×100।
- **গ:** দক্ষতা = লভ্য/প্রদত্ত।
- **ঘ:** এটা অপচয়ের অংশ।

> কোনো যন্ত্রের দক্ষতা 100% হয় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মোটরে 1000 J শক্তি দিলে 600 J কার্যকর কাজ পাওয়া যায়। কর্মদক্ষতা কত %?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"40 %"},{"key":"b","text":"0.6 %"},{"key":"c","text":"166.7 %"},{"key":"d","text":"60 %"}]$j$::jsonb, 'engine:SP.4.4.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 4) and not exists (select 1 from questions x where x.body = $j$একটি মোটরে 1000 J শক্তি দিলে 600 J কার্যকর কাজ পাওয়া যায়। কর্মদক্ষতা কত %?$j$ and x.source_note = 'engine:SP.4.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$η = 600/1000 × 100।
= 60%।

অন্যগুলো কেন নয়:
- **ক:** এটা অপচয়ের অংশ।
- **খ:** শতকরায় ×100।
- **গ:** দক্ষতা = লভ্য/প্রদত্ত।

> কোনো যন্ত্রের দক্ষতা 100% হয় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মোটরে 800 J শক্তি দিলে 600 J কার্যকর কাজ পাওয়া যায়। কর্মদক্ষতা কত %?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"133.3 %"},{"key":"b","text":"25 %"},{"key":"c","text":"75 %"},{"key":"d","text":"0.8 %"}]$j$::jsonb, 'engine:SP.4.4.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 4) and not exists (select 1 from questions x where x.body = $j$একটি মোটরে 800 J শক্তি দিলে 600 J কার্যকর কাজ পাওয়া যায়। কর্মদক্ষতা কত %?$j$ and x.source_note = 'engine:SP.4.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$η = 600/800 × 100।
= 75%।

অন্যগুলো কেন নয়:
- **ক:** দক্ষতা = লভ্য/প্রদত্ত।
- **খ:** এটা অপচয়ের অংশ।
- **ঘ:** শতকরায় ×100।

> কোনো যন্ত্রের দক্ষতা 100% হয় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মোটরে 800 J শক্তি দিলে 400 J কার্যকর কাজ পাওয়া যায়। কর্মদক্ষতা কত %?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100 %"},{"key":"b","text":"50 %"},{"key":"c","text":"200 %"},{"key":"d","text":"0.5 %"}]$j$::jsonb, 'engine:SP.4.4.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 4) and not exists (select 1 from questions x where x.body = $j$একটি মোটরে 800 J শক্তি দিলে 400 J কার্যকর কাজ পাওয়া যায়। কর্মদক্ষতা কত %?$j$ and x.source_note = 'engine:SP.4.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$η = 400/800 × 100।
= 50%।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** দক্ষতা = লভ্য/প্রদত্ত।
- **ঘ:** শতকরায় ×100।

> কোনো যন্ত্রের দক্ষতা 100% হয় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মোটরে 800 J শক্তি দিলে 600 J কার্যকর কাজ পাওয়া যায়। কর্মদক্ষতা কত %?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"25 %"},{"key":"b","text":"133.3 %"},{"key":"c","text":"0.8 %"},{"key":"d","text":"75 %"}]$j$::jsonb, 'engine:SP.4.4.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 4) and not exists (select 1 from questions x where x.body = $j$একটি মোটরে 800 J শক্তি দিলে 600 J কার্যকর কাজ পাওয়া যায়। কর্মদক্ষতা কত %?$j$ and x.source_note = 'engine:SP.4.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$η = 600/800 × 100।
= 75%।

অন্যগুলো কেন নয়:
- **ক:** এটা অপচয়ের অংশ।
- **খ:** দক্ষতা = লভ্য/প্রদত্ত।
- **গ:** শতকরায় ×100।

> কোনো যন্ত্রের দক্ষতা 100% হয় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মোটরে 500 J শক্তি দিলে 300 J কার্যকর কাজ পাওয়া যায়। কর্মদক্ষতা কত %?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.6 %"},{"key":"b","text":"60 %"},{"key":"c","text":"166.7 %"},{"key":"d","text":"40 %"}]$j$::jsonb, 'engine:SP.4.4.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 4) and not exists (select 1 from questions x where x.body = $j$একটি মোটরে 500 J শক্তি দিলে 300 J কার্যকর কাজ পাওয়া যায়। কর্মদক্ষতা কত %?$j$ and x.source_note = 'engine:SP.4.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$η = 300/500 × 100।
= 60%।

অন্যগুলো কেন নয়:
- **ক:** শতকরায় ×100।
- **গ:** দক্ষতা = লভ্য/প্রদত্ত।
- **ঘ:** এটা অপচয়ের অংশ।

> কোনো যন্ত্রের দক্ষতা 100% হয় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মোটরে 800 J শক্তি দিলে 600 J কার্যকর কাজ পাওয়া যায়। কর্মদক্ষতা কত %?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"75 %"},{"key":"b","text":"0.8 %"},{"key":"c","text":"25 %"},{"key":"d","text":"133.3 %"}]$j$::jsonb, 'engine:SP.4.4.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 4) and not exists (select 1 from questions x where x.body = $j$একটি মোটরে 800 J শক্তি দিলে 600 J কার্যকর কাজ পাওয়া যায়। কর্মদক্ষতা কত %?$j$ and x.source_note = 'engine:SP.4.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$η = 600/800 × 100।
= 75%।

অন্যগুলো কেন নয়:
- **খ:** শতকরায় ×100।
- **গ:** এটা অপচয়ের অংশ।
- **ঘ:** দক্ষতা = লভ্য/প্রদত্ত।

> কোনো যন্ত্রের দক্ষতা 100% হয় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মোটরে 500 J শক্তি দিলে 300 J কার্যকর কাজ পাওয়া যায়। কর্মদক্ষতা কত %?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.6 %"},{"key":"b","text":"166.7 %"},{"key":"c","text":"60 %"},{"key":"d","text":"40 %"}]$j$::jsonb, 'engine:SP.4.4.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 4) and not exists (select 1 from questions x where x.body = $j$একটি মোটরে 500 J শক্তি দিলে 300 J কার্যকর কাজ পাওয়া যায়। কর্মদক্ষতা কত %?$j$ and x.source_note = 'engine:SP.4.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$η = 300/500 × 100।
= 60%।

অন্যগুলো কেন নয়:
- **ক:** শতকরায় ×100।
- **খ:** দক্ষতা = লভ্য/প্রদত্ত।
- **ঘ:** এটা অপচয়ের অংশ।

> কোনো যন্ত্রের দক্ষতা 100% হয় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মোটরে 800 J শক্তি দিলে 300 J কার্যকর কাজ পাওয়া যায়। কর্মদক্ষতা কত %?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"266.7 %"},{"key":"b","text":"0.4 %"},{"key":"c","text":"37.5 %"},{"key":"d","text":"62.5 %"}]$j$::jsonb, 'engine:SP.4.4.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 4) and not exists (select 1 from questions x where x.body = $j$একটি মোটরে 800 J শক্তি দিলে 300 J কার্যকর কাজ পাওয়া যায়। কর্মদক্ষতা কত %?$j$ and x.source_note = 'engine:SP.4.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$η = 300/800 × 100।
= 37.5%।

অন্যগুলো কেন নয়:
- **ক:** দক্ষতা = লভ্য/প্রদত্ত।
- **খ:** শতকরায় ×100।
- **ঘ:** এটা অপচয়ের অংশ।

> কোনো যন্ত্রের দক্ষতা 100% হয় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মোটরে 800 J শক্তি দিলে 600 J কার্যকর কাজ পাওয়া যায়। কর্মদক্ষতা কত %?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"75 %"},{"key":"b","text":"25 %"},{"key":"c","text":"133.3 %"},{"key":"d","text":"0.8 %"}]$j$::jsonb, 'engine:SP.4.4.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 4) and not exists (select 1 from questions x where x.body = $j$একটি মোটরে 800 J শক্তি দিলে 600 J কার্যকর কাজ পাওয়া যায়। কর্মদক্ষতা কত %?$j$ and x.source_note = 'engine:SP.4.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$η = 600/800 × 100।
= 75%।

অন্যগুলো কেন নয়:
- **খ:** এটা অপচয়ের অংশ।
- **গ:** দক্ষতা = লভ্য/প্রদত্ত।
- **ঘ:** শতকরায় ×100।

> কোনো যন্ত্রের দক্ষতা 100% হয় না।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.4.3.q001', pg_temp.tid('ssc_phy', 4, 3), 'theory', 1, 'board', 'bn', $j${"kind":"theory","id":"SP.4.3.q001","topic":3,"level":1,"stems":["সোলার প্যানেলে কোন শক্তি কোন শক্তিতে রূপান্তরিত হয়?"],"options":["আলোক শক্তি → তড়িৎ শক্তি","তাপ শক্তি → যান্ত্রিক শক্তি","রাসায়নিক শক্তি → তড়িৎ শক্তি","তড়িৎ শক্তি → আলোক শক্তি"],"answer":0,"why_wrong":{"1":"এটা তাপ ইঞ্জিনে।","2":"এটা ব্যাটারিতে।","3":"এটা বাল্বে।"},"explanation":["সোলার সেল ফটোতড়িৎ ক্রিয়ায় আলো থেকে বিদ্যুৎ দেয়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সোলার প্যানেলে কোন শক্তি কোন শক্তিতে রূপান্তরিত হয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"তড়িৎ শক্তি → আলোক শক্তি"},{"key":"b","text":"রাসায়নিক শক্তি → তড়িৎ শক্তি"},{"key":"c","text":"তাপ শক্তি → যান্ত্রিক শক্তি"},{"key":"d","text":"আলোক শক্তি → তড়িৎ শক্তি"}]$j$::jsonb, 'engine:SP.4.3.q001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 4, 3) and not exists (select 1 from questions x where x.body = $j$সোলার প্যানেলে কোন শক্তি কোন শক্তিতে রূপান্তরিত হয়?$j$ and x.source_note = 'engine:SP.4.3.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সোলার সেল ফটোতড়িৎ ক্রিয়ায় আলো থেকে বিদ্যুৎ দেয়।

অন্যগুলো কেন নয়:
- **ক:** এটা বাল্বে।
- **খ:** এটা ব্যাটারিতে।
- **গ:** এটা তাপ ইঞ্জিনে।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.5.1.t001', pg_temp.tid('ssc_phy', 5, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"SP.5.1.t001","topic":1,"level":2,"vars":{"m":{"set":[200,500,780]},"V":{"set":[100,200,250]}},"variants":[{"stems":["একটি বস্তুর ভর {m} g এবং আয়তন {V} cm³। এর ঘনত্ব কত g/cm³?"],"answer":"m/V","format":"r2","positive":true,"distractors":[{"expr":"V/m","why":"ঘনত্ব = ভর/আয়তন।"},{"expr":"m*V","why":"ভাগ করতে হবে।"},{"expr":"m/V*1000","why":"এককে g/cm³-ই।"}],"solution":["ρ = m/V = {m}/{V}।","= {=m/V|r2} g/cm³।"],"unit":"g/cm³"}],"concept":["পানির ঘনত্ব 1 g/cm³ = 1000 kg/m³।"],"constraints":["m != V"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর ভর 200 g এবং আয়তন 250 cm³। এর ঘনত্ব কত g/cm³?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.8 g/cm³"},{"key":"b","text":"50000 g/cm³"},{"key":"c","text":"800 g/cm³"},{"key":"d","text":"1.25 g/cm³"}]$j$::jsonb, 'engine:SP.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 1) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর ভর 200 g এবং আয়তন 250 cm³। এর ঘনত্ব কত g/cm³?$j$ and x.source_note = 'engine:SP.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ρ = m/V = 200/250।
= 0.8 g/cm³।

অন্যগুলো কেন নয়:
- **খ:** ভাগ করতে হবে।
- **গ:** এককে g/cm³-ই।
- **ঘ:** ঘনত্ব = ভর/আয়তন।

> পানির ঘনত্ব 1 g/cm³ = 1000 kg/m³।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর ভর 500 g এবং আয়তন 100 cm³। এর ঘনত্ব কত g/cm³?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5000 g/cm³"},{"key":"b","text":"0.2 g/cm³"},{"key":"c","text":"50000 g/cm³"},{"key":"d","text":"5 g/cm³"}]$j$::jsonb, 'engine:SP.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 1) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর ভর 500 g এবং আয়তন 100 cm³। এর ঘনত্ব কত g/cm³?$j$ and x.source_note = 'engine:SP.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ρ = m/V = 500/100।
= 5 g/cm³।

অন্যগুলো কেন নয়:
- **ক:** এককে g/cm³-ই।
- **খ:** ঘনত্ব = ভর/আয়তন।
- **গ:** ভাগ করতে হবে।

> পানির ঘনত্ব 1 g/cm³ = 1000 kg/m³।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর ভর 500 g এবং আয়তন 250 cm³। এর ঘনত্ব কত g/cm³?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"125000 g/cm³"},{"key":"b","text":"2000 g/cm³"},{"key":"c","text":"2 g/cm³"},{"key":"d","text":"0.5 g/cm³"}]$j$::jsonb, 'engine:SP.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 1) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর ভর 500 g এবং আয়তন 250 cm³। এর ঘনত্ব কত g/cm³?$j$ and x.source_note = 'engine:SP.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ρ = m/V = 500/250।
= 2 g/cm³।

অন্যগুলো কেন নয়:
- **ক:** ভাগ করতে হবে।
- **খ:** এককে g/cm³-ই।
- **ঘ:** ঘনত্ব = ভর/আয়তন।

> পানির ঘনত্ব 1 g/cm³ = 1000 kg/m³।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর ভর 500 g এবং আয়তন 200 cm³। এর ঘনত্ব কত g/cm³?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100000 g/cm³"},{"key":"b","text":"2500 g/cm³"},{"key":"c","text":"0.4 g/cm³"},{"key":"d","text":"2.5 g/cm³"}]$j$::jsonb, 'engine:SP.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 1) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর ভর 500 g এবং আয়তন 200 cm³। এর ঘনত্ব কত g/cm³?$j$ and x.source_note = 'engine:SP.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ρ = m/V = 500/200।
= 2.5 g/cm³।

অন্যগুলো কেন নয়:
- **ক:** ভাগ করতে হবে।
- **খ:** এককে g/cm³-ই।
- **গ:** ঘনত্ব = ভর/আয়তন।

> পানির ঘনত্ব 1 g/cm³ = 1000 kg/m³।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর ভর 500 g এবং আয়তন 250 cm³। এর ঘনত্ব কত g/cm³?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 g/cm³"},{"key":"b","text":"0.5 g/cm³"},{"key":"c","text":"125000 g/cm³"},{"key":"d","text":"2000 g/cm³"}]$j$::jsonb, 'engine:SP.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 1) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর ভর 500 g এবং আয়তন 250 cm³। এর ঘনত্ব কত g/cm³?$j$ and x.source_note = 'engine:SP.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ρ = m/V = 500/250।
= 2 g/cm³।

অন্যগুলো কেন নয়:
- **খ:** ঘনত্ব = ভর/আয়তন।
- **গ:** ভাগ করতে হবে।
- **ঘ:** এককে g/cm³-ই।

> পানির ঘনত্ব 1 g/cm³ = 1000 kg/m³।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর ভর 500 g এবং আয়তন 100 cm³। এর ঘনত্ব কত g/cm³?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.2 g/cm³"},{"key":"b","text":"50000 g/cm³"},{"key":"c","text":"5000 g/cm³"},{"key":"d","text":"5 g/cm³"}]$j$::jsonb, 'engine:SP.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 1) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর ভর 500 g এবং আয়তন 100 cm³। এর ঘনত্ব কত g/cm³?$j$ and x.source_note = 'engine:SP.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ρ = m/V = 500/100।
= 5 g/cm³।

অন্যগুলো কেন নয়:
- **ক:** ঘনত্ব = ভর/আয়তন।
- **খ:** ভাগ করতে হবে।
- **গ:** এককে g/cm³-ই।

> পানির ঘনত্ব 1 g/cm³ = 1000 kg/m³।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর ভর 500 g এবং আয়তন 250 cm³। এর ঘনত্ব কত g/cm³?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.5 g/cm³"},{"key":"b","text":"2 g/cm³"},{"key":"c","text":"125000 g/cm³"},{"key":"d","text":"2000 g/cm³"}]$j$::jsonb, 'engine:SP.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 1) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর ভর 500 g এবং আয়তন 250 cm³। এর ঘনত্ব কত g/cm³?$j$ and x.source_note = 'engine:SP.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ρ = m/V = 500/250।
= 2 g/cm³।

অন্যগুলো কেন নয়:
- **ক:** ঘনত্ব = ভর/আয়তন।
- **গ:** ভাগ করতে হবে।
- **ঘ:** এককে g/cm³-ই।

> পানির ঘনত্ব 1 g/cm³ = 1000 kg/m³।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর ভর 780 g এবং আয়তন 100 cm³। এর ঘনত্ব কত g/cm³?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7.8 g/cm³"},{"key":"b","text":"7800 g/cm³"},{"key":"c","text":"0.13 g/cm³"},{"key":"d","text":"78000 g/cm³"}]$j$::jsonb, 'engine:SP.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 1) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর ভর 780 g এবং আয়তন 100 cm³। এর ঘনত্ব কত g/cm³?$j$ and x.source_note = 'engine:SP.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ρ = m/V = 780/100।
= 7.8 g/cm³।

অন্যগুলো কেন নয়:
- **খ:** এককে g/cm³-ই।
- **গ:** ঘনত্ব = ভর/আয়তন।
- **ঘ:** ভাগ করতে হবে।

> পানির ঘনত্ব 1 g/cm³ = 1000 kg/m³।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর ভর 780 g এবং আয়তন 200 cm³। এর ঘনত্ব কত g/cm³?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.26 g/cm³"},{"key":"b","text":"156000 g/cm³"},{"key":"c","text":"3.9 g/cm³"},{"key":"d","text":"3900 g/cm³"}]$j$::jsonb, 'engine:SP.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 1) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর ভর 780 g এবং আয়তন 200 cm³। এর ঘনত্ব কত g/cm³?$j$ and x.source_note = 'engine:SP.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ρ = m/V = 780/200।
= 3.9 g/cm³।

অন্যগুলো কেন নয়:
- **ক:** ঘনত্ব = ভর/আয়তন।
- **খ:** ভাগ করতে হবে।
- **ঘ:** এককে g/cm³-ই।

> পানির ঘনত্ব 1 g/cm³ = 1000 kg/m³।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর ভর 500 g এবং আয়তন 200 cm³। এর ঘনত্ব কত g/cm³?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2500 g/cm³"},{"key":"b","text":"100000 g/cm³"},{"key":"c","text":"2.5 g/cm³"},{"key":"d","text":"0.4 g/cm³"}]$j$::jsonb, 'engine:SP.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 1) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর ভর 500 g এবং আয়তন 200 cm³। এর ঘনত্ব কত g/cm³?$j$ and x.source_note = 'engine:SP.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ρ = m/V = 500/200।
= 2.5 g/cm³।

অন্যগুলো কেন নয়:
- **ক:** এককে g/cm³-ই।
- **খ:** ভাগ করতে হবে।
- **ঘ:** ঘনত্ব = ভর/আয়তন।

> পানির ঘনত্ব 1 g/cm³ = 1000 kg/m³।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.5.2.t001', pg_temp.tid('ssc_phy', 5, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"SP.5.2.t001","topic":2,"level":2,"vars":{"h":{"set":[2,5,10,20]}},"variants":[{"stems":["একটি পুকুরের {h} m গভীরে পানির চাপ কত Pa? (পানির ঘনত্ব 1000 kg/m³, g = 9.8 m/s²)"],"answer":"h*1000*9.8","format":"r0","positive":true,"distractors":[{"expr":"h*1000","why":"g দিয়ে গুণ।"},{"expr":"h*9.8","why":"ঘনত্ব দিয়ে গুণ।"},{"expr":"h*1000*9.8/2","why":"P = hρg।"}],"solution":["P = hρg = {h} × 1000 × 9.8।","= {=h*1000*9.8|r0} Pa।"],"unit":"Pa"}],"concept":["গভীরতা বাড়লে চাপ বাড়ে — তাই বাঁধের নিচের দেয়াল মোটা।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পুকুরের 20 m গভীরে পানির চাপ কত Pa? (পানির ঘনত্ব 1000 kg/m³, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"196 Pa"},{"key":"b","text":"98000 Pa"},{"key":"c","text":"20000 Pa"},{"key":"d","text":"196000 Pa"}]$j$::jsonb, 'engine:SP.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 2) and not exists (select 1 from questions x where x.body = $j$একটি পুকুরের 20 m গভীরে পানির চাপ কত Pa? (পানির ঘনত্ব 1000 kg/m³, g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P = hρg = 20 × 1000 × 9.8।
= 196000 Pa।

অন্যগুলো কেন নয়:
- **ক:** ঘনত্ব দিয়ে গুণ।
- **খ:** P = hρg।
- **গ:** g দিয়ে গুণ।

> গভীরতা বাড়লে চাপ বাড়ে — তাই বাঁধের নিচের দেয়াল মোটা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পুকুরের 2 m গভীরে পানির চাপ কত Pa? (পানির ঘনত্ব 1000 kg/m³, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2000 Pa"},{"key":"b","text":"19600 Pa"},{"key":"c","text":"20 Pa"},{"key":"d","text":"9800 Pa"}]$j$::jsonb, 'engine:SP.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 2) and not exists (select 1 from questions x where x.body = $j$একটি পুকুরের 2 m গভীরে পানির চাপ কত Pa? (পানির ঘনত্ব 1000 kg/m³, g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P = hρg = 2 × 1000 × 9.8।
= 19600 Pa।

অন্যগুলো কেন নয়:
- **ক:** g দিয়ে গুণ।
- **গ:** ঘনত্ব দিয়ে গুণ।
- **ঘ:** P = hρg।

> গভীরতা বাড়লে চাপ বাড়ে — তাই বাঁধের নিচের দেয়াল মোটা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পুকুরের 2 m গভীরে পানির চাপ কত Pa? (পানির ঘনত্ব 1000 kg/m³, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20 Pa"},{"key":"b","text":"9800 Pa"},{"key":"c","text":"2000 Pa"},{"key":"d","text":"19600 Pa"}]$j$::jsonb, 'engine:SP.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 2) and not exists (select 1 from questions x where x.body = $j$একটি পুকুরের 2 m গভীরে পানির চাপ কত Pa? (পানির ঘনত্ব 1000 kg/m³, g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P = hρg = 2 × 1000 × 9.8।
= 19600 Pa।

অন্যগুলো কেন নয়:
- **ক:** ঘনত্ব দিয়ে গুণ।
- **খ:** P = hρg।
- **গ:** g দিয়ে গুণ।

> গভীরতা বাড়লে চাপ বাড়ে — তাই বাঁধের নিচের দেয়াল মোটা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পুকুরের 2 m গভীরে পানির চাপ কত Pa? (পানির ঘনত্ব 1000 kg/m³, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20 Pa"},{"key":"b","text":"9800 Pa"},{"key":"c","text":"19600 Pa"},{"key":"d","text":"2000 Pa"}]$j$::jsonb, 'engine:SP.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 2) and not exists (select 1 from questions x where x.body = $j$একটি পুকুরের 2 m গভীরে পানির চাপ কত Pa? (পানির ঘনত্ব 1000 kg/m³, g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P = hρg = 2 × 1000 × 9.8।
= 19600 Pa।

অন্যগুলো কেন নয়:
- **ক:** ঘনত্ব দিয়ে গুণ।
- **খ:** P = hρg।
- **ঘ:** g দিয়ে গুণ।

> গভীরতা বাড়লে চাপ বাড়ে — তাই বাঁধের নিচের দেয়াল মোটা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পুকুরের 2 m গভীরে পানির চাপ কত Pa? (পানির ঘনত্ব 1000 kg/m³, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2000 Pa"},{"key":"b","text":"19600 Pa"},{"key":"c","text":"9800 Pa"},{"key":"d","text":"20 Pa"}]$j$::jsonb, 'engine:SP.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 2) and not exists (select 1 from questions x where x.body = $j$একটি পুকুরের 2 m গভীরে পানির চাপ কত Pa? (পানির ঘনত্ব 1000 kg/m³, g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P = hρg = 2 × 1000 × 9.8।
= 19600 Pa।

অন্যগুলো কেন নয়:
- **ক:** g দিয়ে গুণ।
- **গ:** P = hρg।
- **ঘ:** ঘনত্ব দিয়ে গুণ।

> গভীরতা বাড়লে চাপ বাড়ে — তাই বাঁধের নিচের দেয়াল মোটা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পুকুরের 20 m গভীরে পানির চাপ কত Pa? (পানির ঘনত্ব 1000 kg/m³, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"196000 Pa"},{"key":"b","text":"20000 Pa"},{"key":"c","text":"196 Pa"},{"key":"d","text":"98000 Pa"}]$j$::jsonb, 'engine:SP.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 2) and not exists (select 1 from questions x where x.body = $j$একটি পুকুরের 20 m গভীরে পানির চাপ কত Pa? (পানির ঘনত্ব 1000 kg/m³, g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P = hρg = 20 × 1000 × 9.8।
= 196000 Pa।

অন্যগুলো কেন নয়:
- **খ:** g দিয়ে গুণ।
- **গ:** ঘনত্ব দিয়ে গুণ।
- **ঘ:** P = hρg।

> গভীরতা বাড়লে চাপ বাড়ে — তাই বাঁধের নিচের দেয়াল মোটা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পুকুরের 2 m গভীরে পানির চাপ কত Pa? (পানির ঘনত্ব 1000 kg/m³, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20 Pa"},{"key":"b","text":"2000 Pa"},{"key":"c","text":"9800 Pa"},{"key":"d","text":"19600 Pa"}]$j$::jsonb, 'engine:SP.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 2) and not exists (select 1 from questions x where x.body = $j$একটি পুকুরের 2 m গভীরে পানির চাপ কত Pa? (পানির ঘনত্ব 1000 kg/m³, g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P = hρg = 2 × 1000 × 9.8।
= 19600 Pa।

অন্যগুলো কেন নয়:
- **ক:** ঘনত্ব দিয়ে গুণ।
- **খ:** g দিয়ে গুণ।
- **গ:** P = hρg।

> গভীরতা বাড়লে চাপ বাড়ে — তাই বাঁধের নিচের দেয়াল মোটা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পুকুরের 20 m গভীরে পানির চাপ কত Pa? (পানির ঘনত্ব 1000 kg/m³, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"98000 Pa"},{"key":"b","text":"20000 Pa"},{"key":"c","text":"196 Pa"},{"key":"d","text":"196000 Pa"}]$j$::jsonb, 'engine:SP.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 2) and not exists (select 1 from questions x where x.body = $j$একটি পুকুরের 20 m গভীরে পানির চাপ কত Pa? (পানির ঘনত্ব 1000 kg/m³, g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P = hρg = 20 × 1000 × 9.8।
= 196000 Pa।

অন্যগুলো কেন নয়:
- **ক:** P = hρg।
- **খ:** g দিয়ে গুণ।
- **গ:** ঘনত্ব দিয়ে গুণ।

> গভীরতা বাড়লে চাপ বাড়ে — তাই বাঁধের নিচের দেয়াল মোটা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পুকুরের 5 m গভীরে পানির চাপ কত Pa? (পানির ঘনত্ব 1000 kg/m³, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"49000 Pa"},{"key":"b","text":"5000 Pa"},{"key":"c","text":"24500 Pa"},{"key":"d","text":"49 Pa"}]$j$::jsonb, 'engine:SP.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 2) and not exists (select 1 from questions x where x.body = $j$একটি পুকুরের 5 m গভীরে পানির চাপ কত Pa? (পানির ঘনত্ব 1000 kg/m³, g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P = hρg = 5 × 1000 × 9.8।
= 49000 Pa।

অন্যগুলো কেন নয়:
- **খ:** g দিয়ে গুণ।
- **গ:** P = hρg।
- **ঘ:** ঘনত্ব দিয়ে গুণ।

> গভীরতা বাড়লে চাপ বাড়ে — তাই বাঁধের নিচের দেয়াল মোটা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পুকুরের 5 m গভীরে পানির চাপ কত Pa? (পানির ঘনত্ব 1000 kg/m³, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"24500 Pa"},{"key":"b","text":"49000 Pa"},{"key":"c","text":"49 Pa"},{"key":"d","text":"5000 Pa"}]$j$::jsonb, 'engine:SP.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 2) and not exists (select 1 from questions x where x.body = $j$একটি পুকুরের 5 m গভীরে পানির চাপ কত Pa? (পানির ঘনত্ব 1000 kg/m³, g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P = hρg = 5 × 1000 × 9.8।
= 49000 Pa।

অন্যগুলো কেন নয়:
- **ক:** P = hρg।
- **গ:** ঘনত্ব দিয়ে গুণ।
- **ঘ:** g দিয়ে গুণ।

> গভীরতা বাড়লে চাপ বাড়ে — তাই বাঁধের নিচের দেয়াল মোটা।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.5.3.t001', pg_temp.tid('ssc_phy', 5, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"SP.5.3.t001","topic":3,"level":2,"vars":{"f":{"set":[10,20,50]},"a":{"set":[1,2,5]},"A":{"set":[50,100,200]}},"variants":[{"stems":["একটি হাইড্রোলিক প্রেসের ছোট পিস্টনের ক্ষেত্রফল {a} cm² ও বড়টির {A} cm²। ছোট পিস্টনে {f} N বল দিলে বড় পিস্টনে কত N বল পাওয়া যাবে?"],"answer":"f*A/a","format":"r0","positive":true,"distractors":[{"expr":"f*a/A","why":"বড় পিস্টনে বল বেশি।"},{"expr":"f","why":"প্যাসকেলের সূত্রে চাপ সমান, বল নয়।"},{"expr":"f*A","why":"ক্ষেত্রফলের অনুপাত লাগবে।"}],"solution":["চাপ সমান: f/a = F/A।","F = {f} × {A}/{a} = {=f*A/a|r0} N।"],"unit":"N"}],"concept":["প্যাসকেলের সূত্র: আবদ্ধ তরলে চাপ সব দিকে সমানভাবে সঞ্চালিত হয়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হাইড্রোলিক প্রেসের ছোট পিস্টনের ক্ষেত্রফল 2 cm² ও বড়টির 200 cm²। ছোট পিস্টনে 20 N বল দিলে বড় পিস্টনে কত N বল পাওয়া যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2000 N"},{"key":"b","text":"1000 N"},{"key":"c","text":"20 N"},{"key":"d","text":"4000 N"}]$j$::jsonb, 'engine:SP.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 3) and not exists (select 1 from questions x where x.body = $j$একটি হাইড্রোলিক প্রেসের ছোট পিস্টনের ক্ষেত্রফল 2 cm² ও বড়টির 200 cm²। ছোট পিস্টনে 20 N বল দিলে বড় পিস্টনে কত N বল পাওয়া যাবে?$j$ and x.source_note = 'engine:SP.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$চাপ সমান: f/a = F/A।
F = 20 × 200/2 = 2000 N।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** প্যাসকেলের সূত্রে চাপ সমান, বল নয়।
- **ঘ:** ক্ষেত্রফলের অনুপাত লাগবে।

> প্যাসকেলের সূত্র: আবদ্ধ তরলে চাপ সব দিকে সমানভাবে সঞ্চালিত হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হাইড্রোলিক প্রেসের ছোট পিস্টনের ক্ষেত্রফল 1 cm² ও বড়টির 50 cm²। ছোট পিস্টনে 10 N বল দিলে বড় পিস্টনে কত N বল পাওয়া যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"250 N"},{"key":"b","text":"1000 N"},{"key":"c","text":"500 N"},{"key":"d","text":"10 N"}]$j$::jsonb, 'engine:SP.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 3) and not exists (select 1 from questions x where x.body = $j$একটি হাইড্রোলিক প্রেসের ছোট পিস্টনের ক্ষেত্রফল 1 cm² ও বড়টির 50 cm²। ছোট পিস্টনে 10 N বল দিলে বড় পিস্টনে কত N বল পাওয়া যাবে?$j$ and x.source_note = 'engine:SP.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$চাপ সমান: f/a = F/A।
F = 10 × 50/1 = 500 N।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **ঘ:** প্যাসকেলের সূত্রে চাপ সমান, বল নয়।

> প্যাসকেলের সূত্র: আবদ্ধ তরলে চাপ সব দিকে সমানভাবে সঞ্চালিত হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হাইড্রোলিক প্রেসের ছোট পিস্টনের ক্ষেত্রফল 5 cm² ও বড়টির 50 cm²। ছোট পিস্টনে 20 N বল দিলে বড় পিস্টনে কত N বল পাওয়া যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 N"},{"key":"b","text":"1000 N"},{"key":"c","text":"200 N"},{"key":"d","text":"20 N"}]$j$::jsonb, 'engine:SP.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 3) and not exists (select 1 from questions x where x.body = $j$একটি হাইড্রোলিক প্রেসের ছোট পিস্টনের ক্ষেত্রফল 5 cm² ও বড়টির 50 cm²। ছোট পিস্টনে 20 N বল দিলে বড় পিস্টনে কত N বল পাওয়া যাবে?$j$ and x.source_note = 'engine:SP.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$চাপ সমান: f/a = F/A।
F = 20 × 50/5 = 200 N।

অন্যগুলো কেন নয়:
- **ক:** বড় পিস্টনে বল বেশি।
- **খ:** ক্ষেত্রফলের অনুপাত লাগবে।
- **ঘ:** প্যাসকেলের সূত্রে চাপ সমান, বল নয়।

> প্যাসকেলের সূত্র: আবদ্ধ তরলে চাপ সব দিকে সমানভাবে সঞ্চালিত হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হাইড্রোলিক প্রেসের ছোট পিস্টনের ক্ষেত্রফল 1 cm² ও বড়টির 50 cm²। ছোট পিস্টনে 20 N বল দিলে বড় পিস্টনে কত N বল পাওয়া যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1000 N"},{"key":"b","text":"500 N"},{"key":"c","text":"20 N"},{"key":"d","text":"2000 N"}]$j$::jsonb, 'engine:SP.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 3) and not exists (select 1 from questions x where x.body = $j$একটি হাইড্রোলিক প্রেসের ছোট পিস্টনের ক্ষেত্রফল 1 cm² ও বড়টির 50 cm²। ছোট পিস্টনে 20 N বল দিলে বড় পিস্টনে কত N বল পাওয়া যাবে?$j$ and x.source_note = 'engine:SP.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$চাপ সমান: f/a = F/A।
F = 20 × 50/1 = 1000 N।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** প্যাসকেলের সূত্রে চাপ সমান, বল নয়।
- **ঘ:** A common slip value — recheck each step.

> প্যাসকেলের সূত্র: আবদ্ধ তরলে চাপ সব দিকে সমানভাবে সঞ্চালিত হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হাইড্রোলিক প্রেসের ছোট পিস্টনের ক্ষেত্রফল 2 cm² ও বড়টির 200 cm²। ছোট পিস্টনে 10 N বল দিলে বড় পিস্টনে কত N বল পাওয়া যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"500 N"},{"key":"b","text":"10 N"},{"key":"c","text":"2000 N"},{"key":"d","text":"1000 N"}]$j$::jsonb, 'engine:SP.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 3) and not exists (select 1 from questions x where x.body = $j$একটি হাইড্রোলিক প্রেসের ছোট পিস্টনের ক্ষেত্রফল 2 cm² ও বড়টির 200 cm²। ছোট পিস্টনে 10 N বল দিলে বড় পিস্টনে কত N বল পাওয়া যাবে?$j$ and x.source_note = 'engine:SP.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$চাপ সমান: f/a = F/A।
F = 10 × 200/2 = 1000 N।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** প্যাসকেলের সূত্রে চাপ সমান, বল নয়।
- **গ:** ক্ষেত্রফলের অনুপাত লাগবে।

> প্যাসকেলের সূত্র: আবদ্ধ তরলে চাপ সব দিকে সমানভাবে সঞ্চালিত হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হাইড্রোলিক প্রেসের ছোট পিস্টনের ক্ষেত্রফল 2 cm² ও বড়টির 200 cm²। ছোট পিস্টনে 50 N বল দিলে বড় পিস্টনে কত N বল পাওয়া যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 N"},{"key":"b","text":"50 N"},{"key":"c","text":"5000 N"},{"key":"d","text":"10000 N"}]$j$::jsonb, 'engine:SP.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 3) and not exists (select 1 from questions x where x.body = $j$একটি হাইড্রোলিক প্রেসের ছোট পিস্টনের ক্ষেত্রফল 2 cm² ও বড়টির 200 cm²। ছোট পিস্টনে 50 N বল দিলে বড় পিস্টনে কত N বল পাওয়া যাবে?$j$ and x.source_note = 'engine:SP.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$চাপ সমান: f/a = F/A।
F = 50 × 200/2 = 5000 N।

অন্যগুলো কেন নয়:
- **ক:** বড় পিস্টনে বল বেশি।
- **খ:** প্যাসকেলের সূত্রে চাপ সমান, বল নয়।
- **ঘ:** ক্ষেত্রফলের অনুপাত লাগবে।

> প্যাসকেলের সূত্র: আবদ্ধ তরলে চাপ সব দিকে সমানভাবে সঞ্চালিত হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হাইড্রোলিক প্রেসের ছোট পিস্টনের ক্ষেত্রফল 2 cm² ও বড়টির 200 cm²। ছোট পিস্টনে 50 N বল দিলে বড় পিস্টনে কত N বল পাওয়া যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10000 N"},{"key":"b","text":"1 N"},{"key":"c","text":"50 N"},{"key":"d","text":"5000 N"}]$j$::jsonb, 'engine:SP.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 3) and not exists (select 1 from questions x where x.body = $j$একটি হাইড্রোলিক প্রেসের ছোট পিস্টনের ক্ষেত্রফল 2 cm² ও বড়টির 200 cm²। ছোট পিস্টনে 50 N বল দিলে বড় পিস্টনে কত N বল পাওয়া যাবে?$j$ and x.source_note = 'engine:SP.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$চাপ সমান: f/a = F/A।
F = 50 × 200/2 = 5000 N।

অন্যগুলো কেন নয়:
- **ক:** ক্ষেত্রফলের অনুপাত লাগবে।
- **খ:** বড় পিস্টনে বল বেশি।
- **গ:** প্যাসকেলের সূত্রে চাপ সমান, বল নয়।

> প্যাসকেলের সূত্র: আবদ্ধ তরলে চাপ সব দিকে সমানভাবে সঞ্চালিত হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হাইড্রোলিক প্রেসের ছোট পিস্টনের ক্ষেত্রফল 1 cm² ও বড়টির 50 cm²। ছোট পিস্টনে 50 N বল দিলে বড় পিস্টনে কত N বল পাওয়া যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2500 N"},{"key":"b","text":"1 N"},{"key":"c","text":"5000 N"},{"key":"d","text":"50 N"}]$j$::jsonb, 'engine:SP.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 3) and not exists (select 1 from questions x where x.body = $j$একটি হাইড্রোলিক প্রেসের ছোট পিস্টনের ক্ষেত্রফল 1 cm² ও বড়টির 50 cm²। ছোট পিস্টনে 50 N বল দিলে বড় পিস্টনে কত N বল পাওয়া যাবে?$j$ and x.source_note = 'engine:SP.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$চাপ সমান: f/a = F/A।
F = 50 × 50/1 = 2500 N।

অন্যগুলো কেন নয়:
- **খ:** বড় পিস্টনে বল বেশি।
- **গ:** A common slip value — recheck each step.
- **ঘ:** প্যাসকেলের সূত্রে চাপ সমান, বল নয়।

> প্যাসকেলের সূত্র: আবদ্ধ তরলে চাপ সব দিকে সমানভাবে সঞ্চালিত হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হাইড্রোলিক প্রেসের ছোট পিস্টনের ক্ষেত্রফল 2 cm² ও বড়টির 50 cm²। ছোট পিস্টনে 20 N বল দিলে বড় পিস্টনে কত N বল পাওয়া যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 N"},{"key":"b","text":"20 N"},{"key":"c","text":"500 N"},{"key":"d","text":"1000 N"}]$j$::jsonb, 'engine:SP.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 3) and not exists (select 1 from questions x where x.body = $j$একটি হাইড্রোলিক প্রেসের ছোট পিস্টনের ক্ষেত্রফল 2 cm² ও বড়টির 50 cm²। ছোট পিস্টনে 20 N বল দিলে বড় পিস্টনে কত N বল পাওয়া যাবে?$j$ and x.source_note = 'engine:SP.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$চাপ সমান: f/a = F/A।
F = 20 × 50/2 = 500 N।

অন্যগুলো কেন নয়:
- **ক:** বড় পিস্টনে বল বেশি।
- **খ:** প্যাসকেলের সূত্রে চাপ সমান, বল নয়।
- **ঘ:** ক্ষেত্রফলের অনুপাত লাগবে।

> প্যাসকেলের সূত্র: আবদ্ধ তরলে চাপ সব দিকে সমানভাবে সঞ্চালিত হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হাইড্রোলিক প্রেসের ছোট পিস্টনের ক্ষেত্রফল 1 cm² ও বড়টির 100 cm²। ছোট পিস্টনে 10 N বল দিলে বড় পিস্টনে কত N বল পাওয়া যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"500 N"},{"key":"b","text":"10 N"},{"key":"c","text":"1000 N"},{"key":"d","text":"2000 N"}]$j$::jsonb, 'engine:SP.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 3) and not exists (select 1 from questions x where x.body = $j$একটি হাইড্রোলিক প্রেসের ছোট পিস্টনের ক্ষেত্রফল 1 cm² ও বড়টির 100 cm²। ছোট পিস্টনে 10 N বল দিলে বড় পিস্টনে কত N বল পাওয়া যাবে?$j$ and x.source_note = 'engine:SP.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$চাপ সমান: f/a = F/A।
F = 10 × 100/1 = 1000 N।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** প্যাসকেলের সূত্রে চাপ সমান, বল নয়।
- **ঘ:** A common slip value — recheck each step.

> প্যাসকেলের সূত্র: আবদ্ধ তরলে চাপ সব দিকে সমানভাবে সঞ্চালিত হয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.5.4.t001', pg_temp.tid('ssc_phy', 5, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"SP.5.4.t001","topic":4,"level":2,"vars":{"V":{"set":[100,200,500]}},"variants":[{"stems":["{V} cm³ আয়তনের একটি বস্তু সম্পূর্ণ পানিতে ডুবালে এর উপর প্লবতা কত N? (পানির ঘনত্ব 1000 kg/m³, g = 9.8 m/s²)"],"answer":"V*1e-6*1000*9.8","format":"r2","positive":true,"distractors":[{"expr":"V*1000*9.8","why":"cm³ → m³ (×10⁻⁶)।"},{"expr":"V*1e-6*1000","why":"g দিয়ে গুণ।"},{"expr":"V*1e-3*9.8","why":"ঘনত্ব kg/m³-এ।"}],"solution":["প্লবতা = অপসারিত পানির ওজন = Vρg।","= {V}×10⁻⁶ × 1000 × 9.8 = {=V*1e-6*1000*9.8|r2} N।"],"unit":"N"}],"concept":["আর্কিমিডিসের সূত্র: প্লবতা = অপসারিত তরলের ওজন।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 cm³ আয়তনের একটি বস্তু সম্পূর্ণ পানিতে ডুবালে এর উপর প্লবতা কত N? (পানির ঘনত্ব 1000 kg/m³, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.2 N"},{"key":"b","text":"1960000 N"},{"key":"c","text":"1.96 N"},{"key":"d","text":"3.92 N"}]$j$::jsonb, 'engine:SP.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 4) and not exists (select 1 from questions x where x.body = $j$200 cm³ আয়তনের একটি বস্তু সম্পূর্ণ পানিতে ডুবালে এর উপর প্লবতা কত N? (পানির ঘনত্ব 1000 kg/m³, g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্লবতা = অপসারিত পানির ওজন = Vρg।
= 200×10⁻⁶ × 1000 × 9.8 = 1.96 N।

অন্যগুলো কেন নয়:
- **ক:** g দিয়ে গুণ।
- **খ:** cm³ → m³ (×10⁻⁶)।
- **ঘ:** A common slip value — recheck each step.

> আর্কিমিডিসের সূত্র: প্লবতা = অপসারিত তরলের ওজন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$500 cm³ আয়তনের একটি বস্তু সম্পূর্ণ পানিতে ডুবালে এর উপর প্লবতা কত N? (পানির ঘনত্ব 1000 kg/m³, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4.9 N"},{"key":"b","text":"9.8 N"},{"key":"c","text":"4900000 N"},{"key":"d","text":"0.5 N"}]$j$::jsonb, 'engine:SP.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 4) and not exists (select 1 from questions x where x.body = $j$500 cm³ আয়তনের একটি বস্তু সম্পূর্ণ পানিতে ডুবালে এর উপর প্লবতা কত N? (পানির ঘনত্ব 1000 kg/m³, g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$প্লবতা = অপসারিত পানির ওজন = Vρg।
= 500×10⁻⁶ × 1000 × 9.8 = 4.9 N।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** cm³ → m³ (×10⁻⁶)।
- **ঘ:** g দিয়ে গুণ।

> আর্কিমিডিসের সূত্র: প্লবতা = অপসারিত তরলের ওজন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$500 cm³ আয়তনের একটি বস্তু সম্পূর্ণ পানিতে ডুবালে এর উপর প্লবতা কত N? (পানির ঘনত্ব 1000 kg/m³, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9.8 N"},{"key":"b","text":"4.9 N"},{"key":"c","text":"0.5 N"},{"key":"d","text":"4900000 N"}]$j$::jsonb, 'engine:SP.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 4) and not exists (select 1 from questions x where x.body = $j$500 cm³ আয়তনের একটি বস্তু সম্পূর্ণ পানিতে ডুবালে এর উপর প্লবতা কত N? (পানির ঘনত্ব 1000 kg/m³, g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$প্লবতা = অপসারিত পানির ওজন = Vρg।
= 500×10⁻⁶ × 1000 × 9.8 = 4.9 N।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** g দিয়ে গুণ।
- **ঘ:** cm³ → m³ (×10⁻⁶)।

> আর্কিমিডিসের সূত্র: প্লবতা = অপসারিত তরলের ওজন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 cm³ আয়তনের একটি বস্তু সম্পূর্ণ পানিতে ডুবালে এর উপর প্লবতা কত N? (পানির ঘনত্ব 1000 kg/m³, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"980000 N"},{"key":"b","text":"1.96 N"},{"key":"c","text":"0.1 N"},{"key":"d","text":"0.98 N"}]$j$::jsonb, 'engine:SP.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 4) and not exists (select 1 from questions x where x.body = $j$100 cm³ আয়তনের একটি বস্তু সম্পূর্ণ পানিতে ডুবালে এর উপর প্লবতা কত N? (পানির ঘনত্ব 1000 kg/m³, g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$প্লবতা = অপসারিত পানির ওজন = Vρg।
= 100×10⁻⁶ × 1000 × 9.8 = 0.98 N।

অন্যগুলো কেন নয়:
- **ক:** cm³ → m³ (×10⁻⁶)।
- **খ:** A common slip value — recheck each step.
- **গ:** g দিয়ে গুণ।

> আর্কিমিডিসের সূত্র: প্লবতা = অপসারিত তরলের ওজন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 cm³ আয়তনের একটি বস্তু সম্পূর্ণ পানিতে ডুবালে এর উপর প্লবতা কত N? (পানির ঘনত্ব 1000 kg/m³, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3.92 N"},{"key":"b","text":"1.96 N"},{"key":"c","text":"0.2 N"},{"key":"d","text":"1960000 N"}]$j$::jsonb, 'engine:SP.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 4) and not exists (select 1 from questions x where x.body = $j$200 cm³ আয়তনের একটি বস্তু সম্পূর্ণ পানিতে ডুবালে এর উপর প্লবতা কত N? (পানির ঘনত্ব 1000 kg/m³, g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$প্লবতা = অপসারিত পানির ওজন = Vρg।
= 200×10⁻⁶ × 1000 × 9.8 = 1.96 N।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** g দিয়ে গুণ।
- **ঘ:** cm³ → m³ (×10⁻⁶)।

> আর্কিমিডিসের সূত্র: প্লবতা = অপসারিত তরলের ওজন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 cm³ আয়তনের একটি বস্তু সম্পূর্ণ পানিতে ডুবালে এর উপর প্লবতা কত N? (পানির ঘনত্ব 1000 kg/m³, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.1 N"},{"key":"b","text":"980000 N"},{"key":"c","text":"0.98 N"},{"key":"d","text":"1.96 N"}]$j$::jsonb, 'engine:SP.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 4) and not exists (select 1 from questions x where x.body = $j$100 cm³ আয়তনের একটি বস্তু সম্পূর্ণ পানিতে ডুবালে এর উপর প্লবতা কত N? (পানির ঘনত্ব 1000 kg/m³, g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্লবতা = অপসারিত পানির ওজন = Vρg।
= 100×10⁻⁶ × 1000 × 9.8 = 0.98 N।

অন্যগুলো কেন নয়:
- **ক:** g দিয়ে গুণ।
- **খ:** cm³ → m³ (×10⁻⁶)।
- **ঘ:** A common slip value — recheck each step.

> আর্কিমিডিসের সূত্র: প্লবতা = অপসারিত তরলের ওজন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$500 cm³ আয়তনের একটি বস্তু সম্পূর্ণ পানিতে ডুবালে এর উপর প্লবতা কত N? (পানির ঘনত্ব 1000 kg/m³, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9.8 N"},{"key":"b","text":"4900000 N"},{"key":"c","text":"0.5 N"},{"key":"d","text":"4.9 N"}]$j$::jsonb, 'engine:SP.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 4) and not exists (select 1 from questions x where x.body = $j$500 cm³ আয়তনের একটি বস্তু সম্পূর্ণ পানিতে ডুবালে এর উপর প্লবতা কত N? (পানির ঘনত্ব 1000 kg/m³, g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$প্লবতা = অপসারিত পানির ওজন = Vρg।
= 500×10⁻⁶ × 1000 × 9.8 = 4.9 N।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** cm³ → m³ (×10⁻⁶)।
- **গ:** g দিয়ে গুণ।

> আর্কিমিডিসের সূত্র: প্লবতা = অপসারিত তরলের ওজন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 cm³ আয়তনের একটি বস্তু সম্পূর্ণ পানিতে ডুবালে এর উপর প্লবতা কত N? (পানির ঘনত্ব 1000 kg/m³, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.96 N"},{"key":"b","text":"3.92 N"},{"key":"c","text":"0.2 N"},{"key":"d","text":"1960000 N"}]$j$::jsonb, 'engine:SP.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 4) and not exists (select 1 from questions x where x.body = $j$200 cm³ আয়তনের একটি বস্তু সম্পূর্ণ পানিতে ডুবালে এর উপর প্লবতা কত N? (পানির ঘনত্ব 1000 kg/m³, g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$প্লবতা = অপসারিত পানির ওজন = Vρg।
= 200×10⁻⁶ × 1000 × 9.8 = 1.96 N।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** g দিয়ে গুণ।
- **ঘ:** cm³ → m³ (×10⁻⁶)।

> আর্কিমিডিসের সূত্র: প্লবতা = অপসারিত তরলের ওজন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 cm³ আয়তনের একটি বস্তু সম্পূর্ণ পানিতে ডুবালে এর উপর প্লবতা কত N? (পানির ঘনত্ব 1000 kg/m³, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.1 N"},{"key":"b","text":"0.98 N"},{"key":"c","text":"1.96 N"},{"key":"d","text":"980000 N"}]$j$::jsonb, 'engine:SP.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 4) and not exists (select 1 from questions x where x.body = $j$100 cm³ আয়তনের একটি বস্তু সম্পূর্ণ পানিতে ডুবালে এর উপর প্লবতা কত N? (পানির ঘনত্ব 1000 kg/m³, g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$প্লবতা = অপসারিত পানির ওজন = Vρg।
= 100×10⁻⁶ × 1000 × 9.8 = 0.98 N।

অন্যগুলো কেন নয়:
- **ক:** g দিয়ে গুণ।
- **গ:** A common slip value — recheck each step.
- **ঘ:** cm³ → m³ (×10⁻⁶)।

> আর্কিমিডিসের সূত্র: প্লবতা = অপসারিত তরলের ওজন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$500 cm³ আয়তনের একটি বস্তু সম্পূর্ণ পানিতে ডুবালে এর উপর প্লবতা কত N? (পানির ঘনত্ব 1000 kg/m³, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4.9 N"},{"key":"b","text":"4900000 N"},{"key":"c","text":"9.8 N"},{"key":"d","text":"0.5 N"}]$j$::jsonb, 'engine:SP.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 4) and not exists (select 1 from questions x where x.body = $j$500 cm³ আয়তনের একটি বস্তু সম্পূর্ণ পানিতে ডুবালে এর উপর প্লবতা কত N? (পানির ঘনত্ব 1000 kg/m³, g = 9.8 m/s²)$j$ and x.source_note = 'engine:SP.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$প্লবতা = অপসারিত পানির ওজন = Vρg।
= 500×10⁻⁶ × 1000 × 9.8 = 4.9 N।

অন্যগুলো কেন নয়:
- **খ:** cm³ → m³ (×10⁻⁶)।
- **গ:** A common slip value — recheck each step.
- **ঘ:** g দিয়ে গুণ।

> আর্কিমিডিসের সূত্র: প্লবতা = অপসারিত তরলের ওজন।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.5.5.t001', pg_temp.tid('ssc_phy', 5, 5), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"SP.5.5.t001","topic":5,"level":2,"vars":{"F":{"set":[5,10,20]},"x":{"set":[2,4,5]}},"variants":[{"stems":["একটি স্প্রিংয়ে {F} N বল প্রয়োগে দৈর্ঘ্য {x} cm বাড়ে। স্প্রিং ধ্রুবক কত N/m?"],"answer":"F/(x/100)","format":"r1","positive":true,"distractors":[{"expr":"F/x","why":"cm → m।"},{"expr":"F*x/100","why":"k = F/x।"},{"expr":"x/100/F","why":"উল্টে গেছে।"}],"solution":["k = F/x = {F}/{=x/100|r2}।","= {=F/(x/100)|r1} N/m।"],"unit":"N/m"}],"concept":["হুকের সূত্র: স্থিতিস্থাপক সীমার মধ্যে F ∝ x।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্প্রিংয়ে 20 N বল প্রয়োগে দৈর্ঘ্য 5 cm বাড়ে। স্প্রিং ধ্রুবক কত N/m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 N/m"},{"key":"b","text":"4 N/m"},{"key":"c","text":"800 N/m"},{"key":"d","text":"400 N/m"}]$j$::jsonb, 'engine:SP.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি স্প্রিংয়ে 20 N বল প্রয়োগে দৈর্ঘ্য 5 cm বাড়ে। স্প্রিং ধ্রুবক কত N/m?$j$ and x.source_note = 'engine:SP.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$k = F/x = 20/0.05।
= 400 N/m।

অন্যগুলো কেন নয়:
- **ক:** k = F/x।
- **খ:** cm → m।
- **গ:** A common slip value — recheck each step.

> হুকের সূত্র: স্থিতিস্থাপক সীমার মধ্যে F ∝ x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্প্রিংয়ে 5 N বল প্রয়োগে দৈর্ঘ্য 5 cm বাড়ে। স্প্রিং ধ্রুবক কত N/m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"200 N/m"},{"key":"b","text":"100 N/m"},{"key":"c","text":"0.3 N/m"},{"key":"d","text":"1 N/m"}]$j$::jsonb, 'engine:SP.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি স্প্রিংয়ে 5 N বল প্রয়োগে দৈর্ঘ্য 5 cm বাড়ে। স্প্রিং ধ্রুবক কত N/m?$j$ and x.source_note = 'engine:SP.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$k = F/x = 5/0.05।
= 100 N/m।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** k = F/x।
- **ঘ:** cm → m।

> হুকের সূত্র: স্থিতিস্থাপক সীমার মধ্যে F ∝ x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্প্রিংয়ে 10 N বল প্রয়োগে দৈর্ঘ্য 4 cm বাড়ে। স্প্রিং ধ্রুবক কত N/m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.4 N/m"},{"key":"b","text":"2.5 N/m"},{"key":"c","text":"250 N/m"},{"key":"d","text":"500 N/m"}]$j$::jsonb, 'engine:SP.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি স্প্রিংয়ে 10 N বল প্রয়োগে দৈর্ঘ্য 4 cm বাড়ে। স্প্রিং ধ্রুবক কত N/m?$j$ and x.source_note = 'engine:SP.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$k = F/x = 10/0.04।
= 250 N/m।

অন্যগুলো কেন নয়:
- **ক:** k = F/x।
- **খ:** cm → m।
- **ঘ:** A common slip value — recheck each step.

> হুকের সূত্র: স্থিতিস্থাপক সীমার মধ্যে F ∝ x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্প্রিংয়ে 5 N বল প্রয়োগে দৈর্ঘ্য 2 cm বাড়ে। স্প্রিং ধ্রুবক কত N/m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"250 N/m"},{"key":"b","text":"2.5 N/m"},{"key":"c","text":"500 N/m"},{"key":"d","text":"0.1 N/m"}]$j$::jsonb, 'engine:SP.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি স্প্রিংয়ে 5 N বল প্রয়োগে দৈর্ঘ্য 2 cm বাড়ে। স্প্রিং ধ্রুবক কত N/m?$j$ and x.source_note = 'engine:SP.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$k = F/x = 5/0.02।
= 250 N/m।

অন্যগুলো কেন নয়:
- **খ:** cm → m।
- **গ:** A common slip value — recheck each step.
- **ঘ:** k = F/x।

> হুকের সূত্র: স্থিতিস্থাপক সীমার মধ্যে F ∝ x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্প্রিংয়ে 5 N বল প্রয়োগে দৈর্ঘ্য 5 cm বাড়ে। স্প্রিং ধ্রুবক কত N/m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 N/m"},{"key":"b","text":"200 N/m"},{"key":"c","text":"100 N/m"},{"key":"d","text":"0.3 N/m"}]$j$::jsonb, 'engine:SP.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি স্প্রিংয়ে 5 N বল প্রয়োগে দৈর্ঘ্য 5 cm বাড়ে। স্প্রিং ধ্রুবক কত N/m?$j$ and x.source_note = 'engine:SP.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$k = F/x = 5/0.05।
= 100 N/m।

অন্যগুলো কেন নয়:
- **ক:** cm → m।
- **খ:** A common slip value — recheck each step.
- **ঘ:** k = F/x।

> হুকের সূত্র: স্থিতিস্থাপক সীমার মধ্যে F ∝ x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্প্রিংয়ে 10 N বল প্রয়োগে দৈর্ঘ্য 4 cm বাড়ে। স্প্রিং ধ্রুবক কত N/m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"500 N/m"},{"key":"b","text":"250 N/m"},{"key":"c","text":"2.5 N/m"},{"key":"d","text":"0.4 N/m"}]$j$::jsonb, 'engine:SP.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি স্প্রিংয়ে 10 N বল প্রয়োগে দৈর্ঘ্য 4 cm বাড়ে। স্প্রিং ধ্রুবক কত N/m?$j$ and x.source_note = 'engine:SP.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$k = F/x = 10/0.04।
= 250 N/m।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** cm → m।
- **ঘ:** k = F/x।

> হুকের সূত্র: স্থিতিস্থাপক সীমার মধ্যে F ∝ x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্প্রিংয়ে 5 N বল প্রয়োগে দৈর্ঘ্য 4 cm বাড়ে। স্প্রিং ধ্রুবক কত N/m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"125 N/m"},{"key":"b","text":"1.3 N/m"},{"key":"c","text":"250 N/m"},{"key":"d","text":"0.2 N/m"}]$j$::jsonb, 'engine:SP.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি স্প্রিংয়ে 5 N বল প্রয়োগে দৈর্ঘ্য 4 cm বাড়ে। স্প্রিং ধ্রুবক কত N/m?$j$ and x.source_note = 'engine:SP.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$k = F/x = 5/0.04।
= 125 N/m।

অন্যগুলো কেন নয়:
- **খ:** cm → m।
- **গ:** A common slip value — recheck each step.
- **ঘ:** k = F/x।

> হুকের সূত্র: স্থিতিস্থাপক সীমার মধ্যে F ∝ x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্প্রিংয়ে 20 N বল প্রয়োগে দৈর্ঘ্য 4 cm বাড়ে। স্প্রিং ধ্রুবক কত N/m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1000 N/m"},{"key":"b","text":"500 N/m"},{"key":"c","text":"5 N/m"},{"key":"d","text":"0.8 N/m"}]$j$::jsonb, 'engine:SP.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি স্প্রিংয়ে 20 N বল প্রয়োগে দৈর্ঘ্য 4 cm বাড়ে। স্প্রিং ধ্রুবক কত N/m?$j$ and x.source_note = 'engine:SP.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$k = F/x = 20/0.04।
= 500 N/m।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** cm → m।
- **ঘ:** k = F/x।

> হুকের সূত্র: স্থিতিস্থাপক সীমার মধ্যে F ∝ x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্প্রিংয়ে 20 N বল প্রয়োগে দৈর্ঘ্য 5 cm বাড়ে। স্প্রিং ধ্রুবক কত N/m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"800 N/m"},{"key":"b","text":"4 N/m"},{"key":"c","text":"400 N/m"},{"key":"d","text":"1 N/m"}]$j$::jsonb, 'engine:SP.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি স্প্রিংয়ে 20 N বল প্রয়োগে দৈর্ঘ্য 5 cm বাড়ে। স্প্রিং ধ্রুবক কত N/m?$j$ and x.source_note = 'engine:SP.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$k = F/x = 20/0.05।
= 400 N/m।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** cm → m।
- **ঘ:** k = F/x।

> হুকের সূত্র: স্থিতিস্থাপক সীমার মধ্যে F ∝ x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্প্রিংয়ে 10 N বল প্রয়োগে দৈর্ঘ্য 2 cm বাড়ে। স্প্রিং ধ্রুবক কত N/m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 N/m"},{"key":"b","text":"500 N/m"},{"key":"c","text":"1000 N/m"},{"key":"d","text":"0.2 N/m"}]$j$::jsonb, 'engine:SP.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি স্প্রিংয়ে 10 N বল প্রয়োগে দৈর্ঘ্য 2 cm বাড়ে। স্প্রিং ধ্রুবক কত N/m?$j$ and x.source_note = 'engine:SP.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$k = F/x = 10/0.02।
= 500 N/m।

অন্যগুলো কেন নয়:
- **ক:** cm → m।
- **গ:** A common slip value — recheck each step.
- **ঘ:** k = F/x।

> হুকের সূত্র: স্থিতিস্থাপক সীমার মধ্যে F ∝ x।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.5.3.q001', pg_temp.tid('ssc_phy', 5, 3), 'theory', 1, 'board', 'bn', $j${"kind":"theory","id":"SP.5.3.q001","topic":3,"level":1,"stems":["সমুদ্রপৃষ্ঠে স্বাভাবিক বায়ুমণ্ডলীয় চাপ কত?"],"options":["প্রায় 1.013×10⁵ Pa","প্রায় 76 Pa","প্রায় 1000 Pa","প্রায় 9.8 Pa"],"answer":0,"why_wrong":{"1":"76 cm পারদস্তম্ভের সমান, 76 Pa নয়।","2":"এটা অনেক কম।","3":"এটা g-এর মান।"},"explanation":["76 cm পারদস্তম্ভ ≈ 1.013×10⁵ Pa।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সমুদ্রপৃষ্ঠে স্বাভাবিক বায়ুমণ্ডলীয় চাপ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"প্রায় 1000 Pa"},{"key":"b","text":"প্রায় 1.013×10⁵ Pa"},{"key":"c","text":"প্রায় 9.8 Pa"},{"key":"d","text":"প্রায় 76 Pa"}]$j$::jsonb, 'engine:SP.5.3.q001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 5, 3) and not exists (select 1 from questions x where x.body = $j$সমুদ্রপৃষ্ঠে স্বাভাবিক বায়ুমণ্ডলীয় চাপ কত?$j$ and x.source_note = 'engine:SP.5.3.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$76 cm পারদস্তম্ভ ≈ 1.013×10⁵ Pa।

অন্যগুলো কেন নয়:
- **ক:** এটা অনেক কম।
- **গ:** এটা g-এর মান।
- **ঘ:** 76 cm পারদস্তম্ভের সমান, 76 Pa নয়।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.6.1.t001', pg_temp.tid('ssc_phy', 6, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"SP.6.1.t001","topic":1,"level":2,"vars":{"c":{"set":[25,37,40,100]}},"variants":[{"stems":["{c}°C তাপমাত্রাকে ফারেনহাইট স্কেলে প্রকাশ করলে কত °F?"],"answer":"c*9/5 + 32","format":"r1","positive":true,"distractors":[{"expr":"c*5/9 + 32","why":"F = (9/5)C + 32।"},{"expr":"c*9/5","why":"32 যোগ করো।"},{"expr":"(c - 32)*5/9","why":"এটা উল্টো রূপান্তর।"}],"solution":["F = (9/5) × {c} + 32।","= {=c*9/5 + 32|r1}°F।"],"unit":"°F"}],"concept":["C/5 = (F − 32)/9 = (K − 273)/5।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100°C তাপমাত্রাকে ফারেনহাইট স্কেলে প্রকাশ করলে কত °F?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"87.6 °F"},{"key":"b","text":"37.8 °F"},{"key":"c","text":"212 °F"},{"key":"d","text":"180 °F"}]$j$::jsonb, 'engine:SP.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 6, 1) and not exists (select 1 from questions x where x.body = $j$100°C তাপমাত্রাকে ফারেনহাইট স্কেলে প্রকাশ করলে কত °F?$j$ and x.source_note = 'engine:SP.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$F = (9/5) × 100 + 32।
= 212°F।

অন্যগুলো কেন নয়:
- **ক:** F = (9/5)C + 32।
- **খ:** এটা উল্টো রূপান্তর।
- **ঘ:** 32 যোগ করো।

> C/5 = (F − 32)/9 = (K − 273)/5।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$25°C তাপমাত্রাকে ফারেনহাইট স্কেলে প্রকাশ করলে কত °F?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"77 °F"},{"key":"b","text":"45 °F"},{"key":"c","text":"154 °F"},{"key":"d","text":"45.9 °F"}]$j$::jsonb, 'engine:SP.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 6, 1) and not exists (select 1 from questions x where x.body = $j$25°C তাপমাত্রাকে ফারেনহাইট স্কেলে প্রকাশ করলে কত °F?$j$ and x.source_note = 'engine:SP.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F = (9/5) × 25 + 32।
= 77°F।

অন্যগুলো কেন নয়:
- **খ:** 32 যোগ করো।
- **গ:** A common slip value — recheck each step.
- **ঘ:** F = (9/5)C + 32।

> C/5 = (F − 32)/9 = (K − 273)/5।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100°C তাপমাত্রাকে ফারেনহাইট স্কেলে প্রকাশ করলে কত °F?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"180 °F"},{"key":"b","text":"212 °F"},{"key":"c","text":"37.8 °F"},{"key":"d","text":"87.6 °F"}]$j$::jsonb, 'engine:SP.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 6, 1) and not exists (select 1 from questions x where x.body = $j$100°C তাপমাত্রাকে ফারেনহাইট স্কেলে প্রকাশ করলে কত °F?$j$ and x.source_note = 'engine:SP.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F = (9/5) × 100 + 32।
= 212°F।

অন্যগুলো কেন নয়:
- **ক:** 32 যোগ করো।
- **গ:** এটা উল্টো রূপান্তর।
- **ঘ:** F = (9/5)C + 32।

> C/5 = (F − 32)/9 = (K − 273)/5।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$37°C তাপমাত্রাকে ফারেনহাইট স্কেলে প্রকাশ করলে কত °F?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"98.6 °F"},{"key":"b","text":"2.8 °F"},{"key":"c","text":"66.6 °F"},{"key":"d","text":"52.6 °F"}]$j$::jsonb, 'engine:SP.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 6, 1) and not exists (select 1 from questions x where x.body = $j$37°C তাপমাত্রাকে ফারেনহাইট স্কেলে প্রকাশ করলে কত °F?$j$ and x.source_note = 'engine:SP.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F = (9/5) × 37 + 32।
= 98.6°F।

অন্যগুলো কেন নয়:
- **খ:** এটা উল্টো রূপান্তর।
- **গ:** 32 যোগ করো।
- **ঘ:** F = (9/5)C + 32।

> C/5 = (F − 32)/9 = (K − 273)/5।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$37°C তাপমাত্রাকে ফারেনহাইট স্কেলে প্রকাশ করলে কত °F?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"66.6 °F"},{"key":"b","text":"98.6 °F"},{"key":"c","text":"2.8 °F"},{"key":"d","text":"52.6 °F"}]$j$::jsonb, 'engine:SP.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 6, 1) and not exists (select 1 from questions x where x.body = $j$37°C তাপমাত্রাকে ফারেনহাইট স্কেলে প্রকাশ করলে কত °F?$j$ and x.source_note = 'engine:SP.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F = (9/5) × 37 + 32।
= 98.6°F।

অন্যগুলো কেন নয়:
- **ক:** 32 যোগ করো।
- **গ:** এটা উল্টো রূপান্তর।
- **ঘ:** F = (9/5)C + 32।

> C/5 = (F − 32)/9 = (K − 273)/5।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$37°C তাপমাত্রাকে ফারেনহাইট স্কেলে প্রকাশ করলে কত °F?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"98.6 °F"},{"key":"b","text":"2.8 °F"},{"key":"c","text":"52.6 °F"},{"key":"d","text":"66.6 °F"}]$j$::jsonb, 'engine:SP.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 6, 1) and not exists (select 1 from questions x where x.body = $j$37°C তাপমাত্রাকে ফারেনহাইট স্কেলে প্রকাশ করলে কত °F?$j$ and x.source_note = 'engine:SP.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F = (9/5) × 37 + 32।
= 98.6°F।

অন্যগুলো কেন নয়:
- **খ:** এটা উল্টো রূপান্তর।
- **গ:** F = (9/5)C + 32।
- **ঘ:** 32 যোগ করো।

> C/5 = (F − 32)/9 = (K − 273)/5।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$37°C তাপমাত্রাকে ফারেনহাইট স্কেলে প্রকাশ করলে কত °F?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"66.6 °F"},{"key":"b","text":"98.6 °F"},{"key":"c","text":"52.6 °F"},{"key":"d","text":"2.8 °F"}]$j$::jsonb, 'engine:SP.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 6, 1) and not exists (select 1 from questions x where x.body = $j$37°C তাপমাত্রাকে ফারেনহাইট স্কেলে প্রকাশ করলে কত °F?$j$ and x.source_note = 'engine:SP.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F = (9/5) × 37 + 32।
= 98.6°F।

অন্যগুলো কেন নয়:
- **ক:** 32 যোগ করো।
- **গ:** F = (9/5)C + 32।
- **ঘ:** এটা উল্টো রূপান্তর।

> C/5 = (F − 32)/9 = (K − 273)/5।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100°C তাপমাত্রাকে ফারেনহাইট স্কেলে প্রকাশ করলে কত °F?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"87.6 °F"},{"key":"b","text":"212 °F"},{"key":"c","text":"180 °F"},{"key":"d","text":"37.8 °F"}]$j$::jsonb, 'engine:SP.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 6, 1) and not exists (select 1 from questions x where x.body = $j$100°C তাপমাত্রাকে ফারেনহাইট স্কেলে প্রকাশ করলে কত °F?$j$ and x.source_note = 'engine:SP.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F = (9/5) × 100 + 32।
= 212°F।

অন্যগুলো কেন নয়:
- **ক:** F = (9/5)C + 32।
- **গ:** 32 যোগ করো।
- **ঘ:** এটা উল্টো রূপান্তর।

> C/5 = (F − 32)/9 = (K − 273)/5।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$40°C তাপমাত্রাকে ফারেনহাইট স্কেলে প্রকাশ করলে কত °F?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"54.2 °F"},{"key":"b","text":"72 °F"},{"key":"c","text":"104 °F"},{"key":"d","text":"4.4 °F"}]$j$::jsonb, 'engine:SP.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 6, 1) and not exists (select 1 from questions x where x.body = $j$40°C তাপমাত্রাকে ফারেনহাইট স্কেলে প্রকাশ করলে কত °F?$j$ and x.source_note = 'engine:SP.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$F = (9/5) × 40 + 32।
= 104°F।

অন্যগুলো কেন নয়:
- **ক:** F = (9/5)C + 32।
- **খ:** 32 যোগ করো।
- **ঘ:** এটা উল্টো রূপান্তর।

> C/5 = (F − 32)/9 = (K − 273)/5।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$37°C তাপমাত্রাকে ফারেনহাইট স্কেলে প্রকাশ করলে কত °F?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.8 °F"},{"key":"b","text":"52.6 °F"},{"key":"c","text":"66.6 °F"},{"key":"d","text":"98.6 °F"}]$j$::jsonb, 'engine:SP.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 6, 1) and not exists (select 1 from questions x where x.body = $j$37°C তাপমাত্রাকে ফারেনহাইট স্কেলে প্রকাশ করলে কত °F?$j$ and x.source_note = 'engine:SP.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F = (9/5) × 37 + 32।
= 98.6°F।

অন্যগুলো কেন নয়:
- **ক:** এটা উল্টো রূপান্তর।
- **খ:** F = (9/5)C + 32।
- **গ:** 32 যোগ করো।

> C/5 = (F − 32)/9 = (K − 273)/5।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.6.3.t001', pg_temp.tid('ssc_phy', 6, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"SP.6.3.t001","topic":3,"level":2,"vars":{"m":{"set":[0.5,1,2]},"dt":{"set":[10,20,50]}},"variants":[{"stems":["{m} kg পানির তাপমাত্রা {dt}°C বাড়াতে কত J তাপ লাগবে? (পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹)"],"answer":"m*4200*dt","format":"sig3","positive":true,"distractors":[{"expr":"m*dt","why":"আপেক্ষিক তাপ দিয়ে গুণ।"},{"expr":"4200*dt","why":"ভর দিয়ে গুণ।"},{"expr":"m*4200/dt","why":"Q = mcΔθ।"}],"solution":["Q = mcΔθ = {m} × 4200 × {dt}।","= {=m*4200*dt|sig3} J।"],"unit":"J"}],"concept":["পানির আপেক্ষিক তাপ বেশি — তাই সমুদ্র তীরের আবহাওয়া মৃদু।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg পানির তাপমাত্রা 50°C বাড়াতে কত J তাপ লাগবে? (পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$2.1\\times10^{5}$ J"},{"key":"b","text":"100 J"},{"key":"c","text":"$4.2\\times10^{5}$ J"},{"key":"d","text":"168 J"}]$j$::jsonb, 'engine:SP.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 6, 3) and not exists (select 1 from questions x where x.body = $j$2 kg পানির তাপমাত্রা 50°C বাড়াতে কত J তাপ লাগবে? (পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹)$j$ and x.source_note = 'engine:SP.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Q = mcΔθ = 2 × 4200 × 50।
= $4.2\times10^{5}$ J।

অন্যগুলো কেন নয়:
- **ক:** ভর দিয়ে গুণ।
- **খ:** আপেক্ষিক তাপ দিয়ে গুণ।
- **ঘ:** Q = mcΔθ।

> পানির আপেক্ষিক তাপ বেশি — তাই সমুদ্র তীরের আবহাওয়া মৃদু।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 kg পানির তাপমাত্রা 50°C বাড়াতে কত J তাপ লাগবে? (পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$1.05\\times10^{5}$ J"},{"key":"b","text":"$2.1\\times10^{5}$ J"},{"key":"c","text":"25 J"},{"key":"d","text":"42 J"}]$j$::jsonb, 'engine:SP.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 6, 3) and not exists (select 1 from questions x where x.body = $j$0.5 kg পানির তাপমাত্রা 50°C বাড়াতে কত J তাপ লাগবে? (পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹)$j$ and x.source_note = 'engine:SP.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Q = mcΔθ = 0.5 × 4200 × 50।
= $1.05\times10^{5}$ J।

অন্যগুলো কেন নয়:
- **খ:** ভর দিয়ে গুণ।
- **গ:** আপেক্ষিক তাপ দিয়ে গুণ।
- **ঘ:** Q = mcΔθ।

> পানির আপেক্ষিক তাপ বেশি — তাই সমুদ্র তীরের আবহাওয়া মৃদু।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg পানির তাপমাত্রা 10°C বাড়াতে কত J তাপ লাগবে? (পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"84000 J"},{"key":"b","text":"42000 J"},{"key":"c","text":"20 J"},{"key":"d","text":"840 J"}]$j$::jsonb, 'engine:SP.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 6, 3) and not exists (select 1 from questions x where x.body = $j$2 kg পানির তাপমাত্রা 10°C বাড়াতে কত J তাপ লাগবে? (পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹)$j$ and x.source_note = 'engine:SP.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Q = mcΔθ = 2 × 4200 × 10।
= 84000 J।

অন্যগুলো কেন নয়:
- **খ:** ভর দিয়ে গুণ।
- **গ:** আপেক্ষিক তাপ দিয়ে গুণ।
- **ঘ:** Q = mcΔθ।

> পানির আপেক্ষিক তাপ বেশি — তাই সমুদ্র তীরের আবহাওয়া মৃদু।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 kg পানির তাপমাত্রা 50°C বাড়াতে কত J তাপ লাগবে? (পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"25 J"},{"key":"b","text":"$2.1\\times10^{5}$ J"},{"key":"c","text":"42 J"},{"key":"d","text":"$1.05\\times10^{5}$ J"}]$j$::jsonb, 'engine:SP.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 6, 3) and not exists (select 1 from questions x where x.body = $j$0.5 kg পানির তাপমাত্রা 50°C বাড়াতে কত J তাপ লাগবে? (পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹)$j$ and x.source_note = 'engine:SP.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Q = mcΔθ = 0.5 × 4200 × 50।
= $1.05\times10^{5}$ J।

অন্যগুলো কেন নয়:
- **ক:** আপেক্ষিক তাপ দিয়ে গুণ।
- **খ:** ভর দিয়ে গুণ।
- **গ:** Q = mcΔθ।

> পানির আপেক্ষিক তাপ বেশি — তাই সমুদ্র তীরের আবহাওয়া মৃদু।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg পানির তাপমাত্রা 10°C বাড়াতে কত J তাপ লাগবে? (পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"840 J"},{"key":"b","text":"42000 J"},{"key":"c","text":"20 J"},{"key":"d","text":"84000 J"}]$j$::jsonb, 'engine:SP.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 6, 3) and not exists (select 1 from questions x where x.body = $j$2 kg পানির তাপমাত্রা 10°C বাড়াতে কত J তাপ লাগবে? (পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹)$j$ and x.source_note = 'engine:SP.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Q = mcΔθ = 2 × 4200 × 10।
= 84000 J।

অন্যগুলো কেন নয়:
- **ক:** Q = mcΔθ।
- **খ:** ভর দিয়ে গুণ।
- **গ:** আপেক্ষিক তাপ দিয়ে গুণ।

> পানির আপেক্ষিক তাপ বেশি — তাই সমুদ্র তীরের আবহাওয়া মৃদু।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg পানির তাপমাত্রা 20°C বাড়াতে কত J তাপ লাগবে? (পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"420 J"},{"key":"b","text":"$1.68\\times10^{5}$ J"},{"key":"c","text":"84000 J"},{"key":"d","text":"40 J"}]$j$::jsonb, 'engine:SP.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 6, 3) and not exists (select 1 from questions x where x.body = $j$2 kg পানির তাপমাত্রা 20°C বাড়াতে কত J তাপ লাগবে? (পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹)$j$ and x.source_note = 'engine:SP.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Q = mcΔθ = 2 × 4200 × 20।
= $1.68\times10^{5}$ J।

অন্যগুলো কেন নয়:
- **ক:** Q = mcΔθ।
- **গ:** ভর দিয়ে গুণ।
- **ঘ:** আপেক্ষিক তাপ দিয়ে গুণ।

> পানির আপেক্ষিক তাপ বেশি — তাই সমুদ্র তীরের আবহাওয়া মৃদু।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 kg পানির তাপমাত্রা 10°C বাড়াতে কত J তাপ লাগবে? (পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"42000 J"},{"key":"b","text":"210 J"},{"key":"c","text":"21000 J"},{"key":"d","text":"5 J"}]$j$::jsonb, 'engine:SP.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 6, 3) and not exists (select 1 from questions x where x.body = $j$0.5 kg পানির তাপমাত্রা 10°C বাড়াতে কত J তাপ লাগবে? (পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹)$j$ and x.source_note = 'engine:SP.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Q = mcΔθ = 0.5 × 4200 × 10।
= 21000 J।

অন্যগুলো কেন নয়:
- **ক:** ভর দিয়ে গুণ।
- **খ:** Q = mcΔθ।
- **ঘ:** আপেক্ষিক তাপ দিয়ে গুণ।

> পানির আপেক্ষিক তাপ বেশি — তাই সমুদ্র তীরের আবহাওয়া মৃদু।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg পানির তাপমাত্রা 20°C বাড়াতে কত J তাপ লাগবে? (পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$1.68\\times10^{5}$ J"},{"key":"b","text":"420 J"},{"key":"c","text":"40 J"},{"key":"d","text":"84000 J"}]$j$::jsonb, 'engine:SP.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 6, 3) and not exists (select 1 from questions x where x.body = $j$2 kg পানির তাপমাত্রা 20°C বাড়াতে কত J তাপ লাগবে? (পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹)$j$ and x.source_note = 'engine:SP.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Q = mcΔθ = 2 × 4200 × 20।
= $1.68\times10^{5}$ J।

অন্যগুলো কেন নয়:
- **খ:** Q = mcΔθ।
- **গ:** আপেক্ষিক তাপ দিয়ে গুণ।
- **ঘ:** ভর দিয়ে গুণ।

> পানির আপেক্ষিক তাপ বেশি — তাই সমুদ্র তীরের আবহাওয়া মৃদু।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg পানির তাপমাত্রা 50°C বাড়াতে কত J তাপ লাগবে? (পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$4.2\\times10^{5}$ J"},{"key":"b","text":"$2.1\\times10^{5}$ J"},{"key":"c","text":"168 J"},{"key":"d","text":"100 J"}]$j$::jsonb, 'engine:SP.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 6, 3) and not exists (select 1 from questions x where x.body = $j$2 kg পানির তাপমাত্রা 50°C বাড়াতে কত J তাপ লাগবে? (পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹)$j$ and x.source_note = 'engine:SP.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Q = mcΔθ = 2 × 4200 × 50।
= $4.2\times10^{5}$ J।

অন্যগুলো কেন নয়:
- **খ:** ভর দিয়ে গুণ।
- **গ:** Q = mcΔθ।
- **ঘ:** আপেক্ষিক তাপ দিয়ে গুণ।

> পানির আপেক্ষিক তাপ বেশি — তাই সমুদ্র তীরের আবহাওয়া মৃদু।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 kg পানির তাপমাত্রা 50°C বাড়াতে কত J তাপ লাগবে? (পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"84 J"},{"key":"b","text":"$4.2\\times10^{5}$ J"},{"key":"c","text":"50 J"},{"key":"d","text":"$2.1\\times10^{5}$ J"}]$j$::jsonb, 'engine:SP.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 6, 3) and not exists (select 1 from questions x where x.body = $j$1 kg পানির তাপমাত্রা 50°C বাড়াতে কত J তাপ লাগবে? (পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹)$j$ and x.source_note = 'engine:SP.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Q = mcΔθ = 1 × 4200 × 50।
= $2.1\times10^{5}$ J।

অন্যগুলো কেন নয়:
- **ক:** Q = mcΔθ।
- **খ:** A common slip value — recheck each step.
- **গ:** আপেক্ষিক তাপ দিয়ে গুণ।

> পানির আপেক্ষিক তাপ বেশি — তাই সমুদ্র তীরের আবহাওয়া মৃদু।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.6.4.t001', pg_temp.tid('ssc_phy', 6, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"SP.6.4.t001","topic":4,"level":2,"vars":{"m":{"set":[0.1,0.5,1,2]}},"variants":[{"stems":["0°C-এর {m} kg বরফকে 0°C-এর পানিতে পরিণত করতে কত J তাপ লাগবে? (বরফ গলনের আপেক্ষিক সুপ্ত তাপ 3.36×10⁵ J/kg)"],"answer":"m*3.36e5","format":"sig3","positive":true,"distractors":[{"expr":"3.36e5/m","why":"Q = mL।"},{"expr":"m*4200","why":"এটা তাপমাত্রা বাড়ানোর আপেক্ষিক তাপ।"},{"expr":"m*3.36e5*100","why":"তাপমাত্রা বদলায় না।"}],"solution":["Q = mL = {m} × 3.36×10⁵।","= {=m*3.36e5|sig3} J।"],"unit":"J"}],"concept":["গলনের সময় তাপমাত্রা স্থির থাকে — তাপ সুপ্ত থাকে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0°C-এর 1 kg বরফকে 0°C-এর পানিতে পরিণত করতে কত J তাপ লাগবে? (বরফ গলনের আপেক্ষিক সুপ্ত তাপ 3.36×10⁵ J/kg)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$6.72\\times10^{5}$ J"},{"key":"b","text":"$3.36\\times10^{5}$ J"},{"key":"c","text":"4200 J"},{"key":"d","text":"$3.36\\times10^{7}$ J"}]$j$::jsonb, 'engine:SP.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 6, 4) and not exists (select 1 from questions x where x.body = $j$0°C-এর 1 kg বরফকে 0°C-এর পানিতে পরিণত করতে কত J তাপ লাগবে? (বরফ গলনের আপেক্ষিক সুপ্ত তাপ 3.36×10⁵ J/kg)$j$ and x.source_note = 'engine:SP.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Q = mL = 1 × 3.36×10⁵।
= $3.36\times10^{5}$ J।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** এটা তাপমাত্রা বাড়ানোর আপেক্ষিক তাপ।
- **ঘ:** তাপমাত্রা বদলায় না।

> গলনের সময় তাপমাত্রা স্থির থাকে — তাপ সুপ্ত থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0°C-এর 0.1 kg বরফকে 0°C-এর পানিতে পরিণত করতে কত J তাপ লাগবে? (বরফ গলনের আপেক্ষিক সুপ্ত তাপ 3.36×10⁵ J/kg)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$3.36\\times10^{6}$ J"},{"key":"b","text":"420 J"},{"key":"c","text":"33600 J"},{"key":"d","text":"67200 J"}]$j$::jsonb, 'engine:SP.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 6, 4) and not exists (select 1 from questions x where x.body = $j$0°C-এর 0.1 kg বরফকে 0°C-এর পানিতে পরিণত করতে কত J তাপ লাগবে? (বরফ গলনের আপেক্ষিক সুপ্ত তাপ 3.36×10⁵ J/kg)$j$ and x.source_note = 'engine:SP.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Q = mL = 0.1 × 3.36×10⁵।
= 33600 J।

অন্যগুলো কেন নয়:
- **ক:** Q = mL।
- **খ:** এটা তাপমাত্রা বাড়ানোর আপেক্ষিক তাপ।
- **ঘ:** A common slip value — recheck each step.

> গলনের সময় তাপমাত্রা স্থির থাকে — তাপ সুপ্ত থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0°C-এর 0.1 kg বরফকে 0°C-এর পানিতে পরিণত করতে কত J তাপ লাগবে? (বরফ গলনের আপেক্ষিক সুপ্ত তাপ 3.36×10⁵ J/kg)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"67200 J"},{"key":"b","text":"33600 J"},{"key":"c","text":"420 J"},{"key":"d","text":"$3.36\\times10^{6}$ J"}]$j$::jsonb, 'engine:SP.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 6, 4) and not exists (select 1 from questions x where x.body = $j$0°C-এর 0.1 kg বরফকে 0°C-এর পানিতে পরিণত করতে কত J তাপ লাগবে? (বরফ গলনের আপেক্ষিক সুপ্ত তাপ 3.36×10⁵ J/kg)$j$ and x.source_note = 'engine:SP.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Q = mL = 0.1 × 3.36×10⁵।
= 33600 J।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** এটা তাপমাত্রা বাড়ানোর আপেক্ষিক তাপ।
- **ঘ:** Q = mL।

> গলনের সময় তাপমাত্রা স্থির থাকে — তাপ সুপ্ত থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0°C-এর 0.5 kg বরফকে 0°C-এর পানিতে পরিণত করতে কত J তাপ লাগবে? (বরফ গলনের আপেক্ষিক সুপ্ত তাপ 3.36×10⁵ J/kg)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$6.72\\times10^{5}$ J"},{"key":"b","text":"$1.68\\times10^{5}$ J"},{"key":"c","text":"2100 J"},{"key":"d","text":"$1.68\\times10^{7}$ J"}]$j$::jsonb, 'engine:SP.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 6, 4) and not exists (select 1 from questions x where x.body = $j$0°C-এর 0.5 kg বরফকে 0°C-এর পানিতে পরিণত করতে কত J তাপ লাগবে? (বরফ গলনের আপেক্ষিক সুপ্ত তাপ 3.36×10⁵ J/kg)$j$ and x.source_note = 'engine:SP.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Q = mL = 0.5 × 3.36×10⁵।
= $1.68\times10^{5}$ J।

অন্যগুলো কেন নয়:
- **ক:** Q = mL।
- **গ:** এটা তাপমাত্রা বাড়ানোর আপেক্ষিক তাপ।
- **ঘ:** তাপমাত্রা বদলায় না।

> গলনের সময় তাপমাত্রা স্থির থাকে — তাপ সুপ্ত থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0°C-এর 2 kg বরফকে 0°C-এর পানিতে পরিণত করতে কত J তাপ লাগবে? (বরফ গলনের আপেক্ষিক সুপ্ত তাপ 3.36×10⁵ J/kg)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$6.72\\times10^{5}$ J"},{"key":"b","text":"$1.68\\times10^{5}$ J"},{"key":"c","text":"$6.72\\times10^{7}$ J"},{"key":"d","text":"8400 J"}]$j$::jsonb, 'engine:SP.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 6, 4) and not exists (select 1 from questions x where x.body = $j$0°C-এর 2 kg বরফকে 0°C-এর পানিতে পরিণত করতে কত J তাপ লাগবে? (বরফ গলনের আপেক্ষিক সুপ্ত তাপ 3.36×10⁵ J/kg)$j$ and x.source_note = 'engine:SP.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Q = mL = 2 × 3.36×10⁵।
= $6.72\times10^{5}$ J।

অন্যগুলো কেন নয়:
- **খ:** Q = mL।
- **গ:** তাপমাত্রা বদলায় না।
- **ঘ:** এটা তাপমাত্রা বাড়ানোর আপেক্ষিক তাপ।

> গলনের সময় তাপমাত্রা স্থির থাকে — তাপ সুপ্ত থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0°C-এর 0.1 kg বরফকে 0°C-এর পানিতে পরিণত করতে কত J তাপ লাগবে? (বরফ গলনের আপেক্ষিক সুপ্ত তাপ 3.36×10⁵ J/kg)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"67200 J"},{"key":"b","text":"$3.36\\times10^{6}$ J"},{"key":"c","text":"33600 J"},{"key":"d","text":"420 J"}]$j$::jsonb, 'engine:SP.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 6, 4) and not exists (select 1 from questions x where x.body = $j$0°C-এর 0.1 kg বরফকে 0°C-এর পানিতে পরিণত করতে কত J তাপ লাগবে? (বরফ গলনের আপেক্ষিক সুপ্ত তাপ 3.36×10⁵ J/kg)$j$ and x.source_note = 'engine:SP.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Q = mL = 0.1 × 3.36×10⁵।
= 33600 J।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** Q = mL।
- **ঘ:** এটা তাপমাত্রা বাড়ানোর আপেক্ষিক তাপ।

> গলনের সময় তাপমাত্রা স্থির থাকে — তাপ সুপ্ত থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0°C-এর 0.1 kg বরফকে 0°C-এর পানিতে পরিণত করতে কত J তাপ লাগবে? (বরফ গলনের আপেক্ষিক সুপ্ত তাপ 3.36×10⁵ J/kg)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"33600 J"},{"key":"b","text":"$3.36\\times10^{6}$ J"},{"key":"c","text":"67200 J"},{"key":"d","text":"420 J"}]$j$::jsonb, 'engine:SP.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 6, 4) and not exists (select 1 from questions x where x.body = $j$0°C-এর 0.1 kg বরফকে 0°C-এর পানিতে পরিণত করতে কত J তাপ লাগবে? (বরফ গলনের আপেক্ষিক সুপ্ত তাপ 3.36×10⁵ J/kg)$j$ and x.source_note = 'engine:SP.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Q = mL = 0.1 × 3.36×10⁵।
= 33600 J।

অন্যগুলো কেন নয়:
- **খ:** Q = mL।
- **গ:** A common slip value — recheck each step.
- **ঘ:** এটা তাপমাত্রা বাড়ানোর আপেক্ষিক তাপ।

> গলনের সময় তাপমাত্রা স্থির থাকে — তাপ সুপ্ত থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0°C-এর 0.5 kg বরফকে 0°C-এর পানিতে পরিণত করতে কত J তাপ লাগবে? (বরফ গলনের আপেক্ষিক সুপ্ত তাপ 3.36×10⁵ J/kg)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2100 J"},{"key":"b","text":"$6.72\\times10^{5}$ J"},{"key":"c","text":"$1.68\\times10^{5}$ J"},{"key":"d","text":"$1.68\\times10^{7}$ J"}]$j$::jsonb, 'engine:SP.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 6, 4) and not exists (select 1 from questions x where x.body = $j$0°C-এর 0.5 kg বরফকে 0°C-এর পানিতে পরিণত করতে কত J তাপ লাগবে? (বরফ গলনের আপেক্ষিক সুপ্ত তাপ 3.36×10⁵ J/kg)$j$ and x.source_note = 'engine:SP.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Q = mL = 0.5 × 3.36×10⁵।
= $1.68\times10^{5}$ J।

অন্যগুলো কেন নয়:
- **ক:** এটা তাপমাত্রা বাড়ানোর আপেক্ষিক তাপ।
- **খ:** Q = mL।
- **ঘ:** তাপমাত্রা বদলায় না।

> গলনের সময় তাপমাত্রা স্থির থাকে — তাপ সুপ্ত থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0°C-এর 2 kg বরফকে 0°C-এর পানিতে পরিণত করতে কত J তাপ লাগবে? (বরফ গলনের আপেক্ষিক সুপ্ত তাপ 3.36×10⁵ J/kg)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$1.68\\times10^{5}$ J"},{"key":"b","text":"8400 J"},{"key":"c","text":"$6.72\\times10^{7}$ J"},{"key":"d","text":"$6.72\\times10^{5}$ J"}]$j$::jsonb, 'engine:SP.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 6, 4) and not exists (select 1 from questions x where x.body = $j$0°C-এর 2 kg বরফকে 0°C-এর পানিতে পরিণত করতে কত J তাপ লাগবে? (বরফ গলনের আপেক্ষিক সুপ্ত তাপ 3.36×10⁵ J/kg)$j$ and x.source_note = 'engine:SP.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Q = mL = 2 × 3.36×10⁵।
= $6.72\times10^{5}$ J।

অন্যগুলো কেন নয়:
- **ক:** Q = mL।
- **খ:** এটা তাপমাত্রা বাড়ানোর আপেক্ষিক তাপ।
- **গ:** তাপমাত্রা বদলায় না।

> গলনের সময় তাপমাত্রা স্থির থাকে — তাপ সুপ্ত থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0°C-এর 0.5 kg বরফকে 0°C-এর পানিতে পরিণত করতে কত J তাপ লাগবে? (বরফ গলনের আপেক্ষিক সুপ্ত তাপ 3.36×10⁵ J/kg)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2100 J"},{"key":"b","text":"$1.68\\times10^{7}$ J"},{"key":"c","text":"$6.72\\times10^{5}$ J"},{"key":"d","text":"$1.68\\times10^{5}$ J"}]$j$::jsonb, 'engine:SP.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 6, 4) and not exists (select 1 from questions x where x.body = $j$0°C-এর 0.5 kg বরফকে 0°C-এর পানিতে পরিণত করতে কত J তাপ লাগবে? (বরফ গলনের আপেক্ষিক সুপ্ত তাপ 3.36×10⁵ J/kg)$j$ and x.source_note = 'engine:SP.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Q = mL = 0.5 × 3.36×10⁵।
= $1.68\times10^{5}$ J।

অন্যগুলো কেন নয়:
- **ক:** এটা তাপমাত্রা বাড়ানোর আপেক্ষিক তাপ।
- **খ:** তাপমাত্রা বদলায় না।
- **গ:** Q = mL।

> গলনের সময় তাপমাত্রা স্থির থাকে — তাপ সুপ্ত থাকে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.6.2.t001', pg_temp.tid('ssc_phy', 6, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"SP.6.2.t001","topic":2,"level":2,"vars":{"L":{"set":[10,20,50]},"a":{"set":[11,12,19]},"dt":{"set":[50,100]}},"variants":[{"stems":["{L} m লম্বা একটি ধাতব দণ্ডের তাপমাত্রা {dt}°C বাড়ানো হলো। দৈর্ঘ্য প্রসারণ সহগ {a}×10⁻⁶ K⁻¹ হলে দৈর্ঘ্য কত mm বাড়বে?"],"answer":"L*a*1e-6*dt*1000","format":"r2","positive":true,"distractors":[{"expr":"L*a*1e-6*dt","why":"m → mm।"},{"expr":"L*a*dt*1000","why":"সহগে 10⁻⁶।"},{"expr":"a*1e-6*dt*1000","why":"দৈর্ঘ্য দিয়ে গুণ।"}],"solution":["ΔL = LαΔθ = {L} × {a}×10⁻⁶ × {dt}।","= {=L*a*1e-6*dt*1000|r2} mm।"],"unit":"mm"}],"concept":["রেললাইনে ফাঁক রাখা হয় প্রসারণের জন্য।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 m লম্বা একটি ধাতব দণ্ডের তাপমাত্রা 50°C বাড়ানো হলো। দৈর্ঘ্য প্রসারণ সহগ 12×10⁻⁶ K⁻¹ হলে দৈর্ঘ্য কত mm বাড়বে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.01 mm"},{"key":"b","text":"6 mm"},{"key":"c","text":"6000000 mm"},{"key":"d","text":"0.6 mm"}]$j$::jsonb, 'engine:SP.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 6, 2) and not exists (select 1 from questions x where x.body = $j$10 m লম্বা একটি ধাতব দণ্ডের তাপমাত্রা 50°C বাড়ানো হলো। দৈর্ঘ্য প্রসারণ সহগ 12×10⁻⁶ K⁻¹ হলে দৈর্ঘ্য কত mm বাড়বে?$j$ and x.source_note = 'engine:SP.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ΔL = LαΔθ = 10 × 12×10⁻⁶ × 50।
= 6 mm।

অন্যগুলো কেন নয়:
- **ক:** m → mm।
- **গ:** সহগে 10⁻⁶।
- **ঘ:** দৈর্ঘ্য দিয়ে গুণ।

> রেললাইনে ফাঁক রাখা হয় প্রসারণের জন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 m লম্বা একটি ধাতব দণ্ডের তাপমাত্রা 100°C বাড়ানো হলো। দৈর্ঘ্য প্রসারণ সহগ 12×10⁻⁶ K⁻¹ হলে দৈর্ঘ্য কত mm বাড়বে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.2 mm"},{"key":"b","text":"60 mm"},{"key":"c","text":"0.06 mm"},{"key":"d","text":"120 mm"}]$j$::jsonb, 'engine:SP.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 6, 2) and not exists (select 1 from questions x where x.body = $j$50 m লম্বা একটি ধাতব দণ্ডের তাপমাত্রা 100°C বাড়ানো হলো। দৈর্ঘ্য প্রসারণ সহগ 12×10⁻⁶ K⁻¹ হলে দৈর্ঘ্য কত mm বাড়বে?$j$ and x.source_note = 'engine:SP.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ΔL = LαΔθ = 50 × 12×10⁻⁶ × 100।
= 60 mm।

অন্যগুলো কেন নয়:
- **ক:** দৈর্ঘ্য দিয়ে গুণ।
- **গ:** m → mm।
- **ঘ:** A common slip value — recheck each step.

> রেললাইনে ফাঁক রাখা হয় প্রসারণের জন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 m লম্বা একটি ধাতব দণ্ডের তাপমাত্রা 100°C বাড়ানো হলো। দৈর্ঘ্য প্রসারণ সহগ 11×10⁻⁶ K⁻¹ হলে দৈর্ঘ্য কত mm বাড়বে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.02 mm"},{"key":"b","text":"22 mm"},{"key":"c","text":"1.1 mm"},{"key":"d","text":"44 mm"}]$j$::jsonb, 'engine:SP.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 6, 2) and not exists (select 1 from questions x where x.body = $j$20 m লম্বা একটি ধাতব দণ্ডের তাপমাত্রা 100°C বাড়ানো হলো। দৈর্ঘ্য প্রসারণ সহগ 11×10⁻⁶ K⁻¹ হলে দৈর্ঘ্য কত mm বাড়বে?$j$ and x.source_note = 'engine:SP.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ΔL = LαΔθ = 20 × 11×10⁻⁶ × 100।
= 22 mm।

অন্যগুলো কেন নয়:
- **ক:** m → mm।
- **গ:** দৈর্ঘ্য দিয়ে গুণ।
- **ঘ:** A common slip value — recheck each step.

> রেললাইনে ফাঁক রাখা হয় প্রসারণের জন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 m লম্বা একটি ধাতব দণ্ডের তাপমাত্রা 100°C বাড়ানো হলো। দৈর্ঘ্য প্রসারণ সহগ 11×10⁻⁶ K⁻¹ হলে দৈর্ঘ্য কত mm বাড়বে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"55 mm"},{"key":"b","text":"110 mm"},{"key":"c","text":"1.1 mm"},{"key":"d","text":"0.05 mm"}]$j$::jsonb, 'engine:SP.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 6, 2) and not exists (select 1 from questions x where x.body = $j$50 m লম্বা একটি ধাতব দণ্ডের তাপমাত্রা 100°C বাড়ানো হলো। দৈর্ঘ্য প্রসারণ সহগ 11×10⁻⁶ K⁻¹ হলে দৈর্ঘ্য কত mm বাড়বে?$j$ and x.source_note = 'engine:SP.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ΔL = LαΔθ = 50 × 11×10⁻⁶ × 100।
= 55 mm।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** দৈর্ঘ্য দিয়ে গুণ।
- **ঘ:** m → mm।

> রেললাইনে ফাঁক রাখা হয় প্রসারণের জন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 m লম্বা একটি ধাতব দণ্ডের তাপমাত্রা 50°C বাড়ানো হলো। দৈর্ঘ্য প্রসারণ সহগ 19×10⁻⁶ K⁻¹ হলে দৈর্ঘ্য কত mm বাড়বে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"47.5 mm"},{"key":"b","text":"0.05 mm"},{"key":"c","text":"95 mm"},{"key":"d","text":"0.95 mm"}]$j$::jsonb, 'engine:SP.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 6, 2) and not exists (select 1 from questions x where x.body = $j$50 m লম্বা একটি ধাতব দণ্ডের তাপমাত্রা 50°C বাড়ানো হলো। দৈর্ঘ্য প্রসারণ সহগ 19×10⁻⁶ K⁻¹ হলে দৈর্ঘ্য কত mm বাড়বে?$j$ and x.source_note = 'engine:SP.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ΔL = LαΔθ = 50 × 19×10⁻⁶ × 50।
= 47.5 mm।

অন্যগুলো কেন নয়:
- **খ:** m → mm।
- **গ:** A common slip value — recheck each step.
- **ঘ:** দৈর্ঘ্য দিয়ে গুণ।

> রেললাইনে ফাঁক রাখা হয় প্রসারণের জন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 m লম্বা একটি ধাতব দণ্ডের তাপমাত্রা 100°C বাড়ানো হলো। দৈর্ঘ্য প্রসারণ সহগ 12×10⁻⁶ K⁻¹ হলে দৈর্ঘ্য কত mm বাড়বে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"120 mm"},{"key":"b","text":"60 mm"},{"key":"c","text":"1.2 mm"},{"key":"d","text":"0.06 mm"}]$j$::jsonb, 'engine:SP.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 6, 2) and not exists (select 1 from questions x where x.body = $j$50 m লম্বা একটি ধাতব দণ্ডের তাপমাত্রা 100°C বাড়ানো হলো। দৈর্ঘ্য প্রসারণ সহগ 12×10⁻⁶ K⁻¹ হলে দৈর্ঘ্য কত mm বাড়বে?$j$ and x.source_note = 'engine:SP.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ΔL = LαΔθ = 50 × 12×10⁻⁶ × 100।
= 60 mm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** দৈর্ঘ্য দিয়ে গুণ।
- **ঘ:** m → mm।

> রেললাইনে ফাঁক রাখা হয় প্রসারণের জন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 m লম্বা একটি ধাতব দণ্ডের তাপমাত্রা 100°C বাড়ানো হলো। দৈর্ঘ্য প্রসারণ সহগ 11×10⁻⁶ K⁻¹ হলে দৈর্ঘ্য কত mm বাড়বে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"11 mm"},{"key":"b","text":"22 mm"},{"key":"c","text":"0.01 mm"},{"key":"d","text":"1.1 mm"}]$j$::jsonb, 'engine:SP.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 6, 2) and not exists (select 1 from questions x where x.body = $j$10 m লম্বা একটি ধাতব দণ্ডের তাপমাত্রা 100°C বাড়ানো হলো। দৈর্ঘ্য প্রসারণ সহগ 11×10⁻⁶ K⁻¹ হলে দৈর্ঘ্য কত mm বাড়বে?$j$ and x.source_note = 'engine:SP.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ΔL = LαΔθ = 10 × 11×10⁻⁶ × 100।
= 11 mm।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** m → mm।
- **ঘ:** দৈর্ঘ্য দিয়ে গুণ।

> রেললাইনে ফাঁক রাখা হয় প্রসারণের জন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 m লম্বা একটি ধাতব দণ্ডের তাপমাত্রা 50°C বাড়ানো হলো। দৈর্ঘ্য প্রসারণ সহগ 11×10⁻⁶ K⁻¹ হলে দৈর্ঘ্য কত mm বাড়বে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5.5 mm"},{"key":"b","text":"0.55 mm"},{"key":"c","text":"5500000 mm"},{"key":"d","text":"0.01 mm"}]$j$::jsonb, 'engine:SP.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 6, 2) and not exists (select 1 from questions x where x.body = $j$10 m লম্বা একটি ধাতব দণ্ডের তাপমাত্রা 50°C বাড়ানো হলো। দৈর্ঘ্য প্রসারণ সহগ 11×10⁻⁶ K⁻¹ হলে দৈর্ঘ্য কত mm বাড়বে?$j$ and x.source_note = 'engine:SP.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ΔL = LαΔθ = 10 × 11×10⁻⁶ × 50।
= 5.5 mm।

অন্যগুলো কেন নয়:
- **খ:** দৈর্ঘ্য দিয়ে গুণ।
- **গ:** সহগে 10⁻⁶।
- **ঘ:** m → mm।

> রেললাইনে ফাঁক রাখা হয় প্রসারণের জন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 m লম্বা একটি ধাতব দণ্ডের তাপমাত্রা 50°C বাড়ানো হলো। দৈর্ঘ্য প্রসারণ সহগ 19×10⁻⁶ K⁻¹ হলে দৈর্ঘ্য কত mm বাড়বে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"47.5 mm"},{"key":"b","text":"95 mm"},{"key":"c","text":"0.05 mm"},{"key":"d","text":"0.95 mm"}]$j$::jsonb, 'engine:SP.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 6, 2) and not exists (select 1 from questions x where x.body = $j$50 m লম্বা একটি ধাতব দণ্ডের তাপমাত্রা 50°C বাড়ানো হলো। দৈর্ঘ্য প্রসারণ সহগ 19×10⁻⁶ K⁻¹ হলে দৈর্ঘ্য কত mm বাড়বে?$j$ and x.source_note = 'engine:SP.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ΔL = LαΔθ = 50 × 19×10⁻⁶ × 50।
= 47.5 mm।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** m → mm।
- **ঘ:** দৈর্ঘ্য দিয়ে গুণ।

> রেললাইনে ফাঁক রাখা হয় প্রসারণের জন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 m লম্বা একটি ধাতব দণ্ডের তাপমাত্রা 100°C বাড়ানো হলো। দৈর্ঘ্য প্রসারণ সহগ 11×10⁻⁶ K⁻¹ হলে দৈর্ঘ্য কত mm বাড়বে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"22 mm"},{"key":"b","text":"0.02 mm"},{"key":"c","text":"1.1 mm"},{"key":"d","text":"44 mm"}]$j$::jsonb, 'engine:SP.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 6, 2) and not exists (select 1 from questions x where x.body = $j$20 m লম্বা একটি ধাতব দণ্ডের তাপমাত্রা 100°C বাড়ানো হলো। দৈর্ঘ্য প্রসারণ সহগ 11×10⁻⁶ K⁻¹ হলে দৈর্ঘ্য কত mm বাড়বে?$j$ and x.source_note = 'engine:SP.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ΔL = LαΔθ = 20 × 11×10⁻⁶ × 100।
= 22 mm।

অন্যগুলো কেন নয়:
- **খ:** m → mm।
- **গ:** দৈর্ঘ্য দিয়ে গুণ।
- **ঘ:** A common slip value — recheck each step.

> রেললাইনে ফাঁক রাখা হয় প্রসারণের জন্য।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.6.1.q001', pg_temp.tid('ssc_phy', 6, 1), 'theory', 1, 'board', 'bn', $j${"kind":"theory","id":"SP.6.1.q001","topic":1,"level":1,"stems":["কোন তাপমাত্রায় সেলসিয়াস ও ফারেনহাইট স্কেলের পাঠ সমান?"],"options":["−40","0","32","100"],"answer":0,"why_wrong":{"1":"0°C = 32°F।","2":"32°F = 0°C।","3":"100°C = 212°F।"},"explanation":["C = F ধরে C/5 = (C − 32)/9 → C = −40।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন তাপমাত্রায় সেলসিয়াস ও ফারেনহাইট স্কেলের পাঠ সমান?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"−40"},{"key":"b","text":"100"},{"key":"c","text":"32"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:SP.6.1.q001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 6, 1) and not exists (select 1 from questions x where x.body = $j$কোন তাপমাত্রায় সেলসিয়াস ও ফারেনহাইট স্কেলের পাঠ সমান?$j$ and x.source_note = 'engine:SP.6.1.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$C = F ধরে C/5 = (C − 32)/9 → C = −40।

অন্যগুলো কেন নয়:
- **খ:** 100°C = 212°F।
- **গ:** 32°F = 0°C।
- **ঘ:** 0°C = 32°F।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.7.1.t001', pg_temp.tid('ssc_phy', 7, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"SP.7.1.t001","topic":1,"level":2,"vars":{"f":{"set":[170,256,340,512]},"v":{"set":[340,330]}},"variants":[{"stems":["{f} Hz কম্পাঙ্কের শব্দের তরঙ্গদৈর্ঘ্য কত m? (শব্দের বেগ {v} m/s)"],"answer":"v/f","format":"r2","positive":true,"distractors":[{"expr":"f/v","why":"λ = v/f।"},{"expr":"v*f","why":"ভাগ করতে হবে।"},{"expr":"v/f/2","why":"λ = v/f।"}],"solution":["λ = v/f = {v}/{f}।","≈ {=v/f|r2} m।"],"unit":"m"}],"concept":["v = fλ — সব তরঙ্গের মৌলিক সম্পর্ক।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$340 Hz কম্পাঙ্কের শব্দের তরঙ্গদৈর্ঘ্য কত m? (শব্দের বেগ 330 m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.97 m"},{"key":"b","text":"112200 m"},{"key":"c","text":"0.49 m"},{"key":"d","text":"1.03 m"}]$j$::jsonb, 'engine:SP.7.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 7, 1) and not exists (select 1 from questions x where x.body = $j$340 Hz কম্পাঙ্কের শব্দের তরঙ্গদৈর্ঘ্য কত m? (শব্দের বেগ 330 m/s)$j$ and x.source_note = 'engine:SP.7.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$λ = v/f = 330/340।
≈ 0.97 m।

অন্যগুলো কেন নয়:
- **খ:** ভাগ করতে হবে।
- **গ:** λ = v/f।
- **ঘ:** λ = v/f।

> v = fλ — সব তরঙ্গের মৌলিক সম্পর্ক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$256 Hz কম্পাঙ্কের শব্দের তরঙ্গদৈর্ঘ্য কত m? (শব্দের বেগ 340 m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.33 m"},{"key":"b","text":"0.75 m"},{"key":"c","text":"0.66 m"},{"key":"d","text":"87040 m"}]$j$::jsonb, 'engine:SP.7.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 7, 1) and not exists (select 1 from questions x where x.body = $j$256 Hz কম্পাঙ্কের শব্দের তরঙ্গদৈর্ঘ্য কত m? (শব্দের বেগ 340 m/s)$j$ and x.source_note = 'engine:SP.7.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$λ = v/f = 340/256।
≈ 1.33 m।

অন্যগুলো কেন নয়:
- **খ:** λ = v/f।
- **গ:** λ = v/f।
- **ঘ:** ভাগ করতে হবে।

> v = fλ — সব তরঙ্গের মৌলিক সম্পর্ক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$170 Hz কম্পাঙ্কের শব্দের তরঙ্গদৈর্ঘ্য কত m? (শব্দের বেগ 330 m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"56100 m"},{"key":"b","text":"0.97 m"},{"key":"c","text":"0.52 m"},{"key":"d","text":"1.94 m"}]$j$::jsonb, 'engine:SP.7.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 7, 1) and not exists (select 1 from questions x where x.body = $j$170 Hz কম্পাঙ্কের শব্দের তরঙ্গদৈর্ঘ্য কত m? (শব্দের বেগ 330 m/s)$j$ and x.source_note = 'engine:SP.7.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$λ = v/f = 330/170।
≈ 1.94 m।

অন্যগুলো কেন নয়:
- **ক:** ভাগ করতে হবে।
- **খ:** λ = v/f।
- **গ:** λ = v/f।

> v = fλ — সব তরঙ্গের মৌলিক সম্পর্ক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$256 Hz কম্পাঙ্কের শব্দের তরঙ্গদৈর্ঘ্য কত m? (শব্দের বেগ 330 m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.29 m"},{"key":"b","text":"0.78 m"},{"key":"c","text":"84480 m"},{"key":"d","text":"0.64 m"}]$j$::jsonb, 'engine:SP.7.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 7, 1) and not exists (select 1 from questions x where x.body = $j$256 Hz কম্পাঙ্কের শব্দের তরঙ্গদৈর্ঘ্য কত m? (শব্দের বেগ 330 m/s)$j$ and x.source_note = 'engine:SP.7.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$λ = v/f = 330/256।
≈ 1.29 m।

অন্যগুলো কেন নয়:
- **খ:** λ = v/f।
- **গ:** ভাগ করতে হবে।
- **ঘ:** λ = v/f।

> v = fλ — সব তরঙ্গের মৌলিক সম্পর্ক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$512 Hz কম্পাঙ্কের শব্দের তরঙ্গদৈর্ঘ্য কত m? (শব্দের বেগ 340 m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.33 m"},{"key":"b","text":"1.51 m"},{"key":"c","text":"174080 m"},{"key":"d","text":"0.66 m"}]$j$::jsonb, 'engine:SP.7.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 7, 1) and not exists (select 1 from questions x where x.body = $j$512 Hz কম্পাঙ্কের শব্দের তরঙ্গদৈর্ঘ্য কত m? (শব্দের বেগ 340 m/s)$j$ and x.source_note = 'engine:SP.7.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$λ = v/f = 340/512।
≈ 0.66 m।

অন্যগুলো কেন নয়:
- **ক:** λ = v/f।
- **খ:** λ = v/f।
- **গ:** ভাগ করতে হবে।

> v = fλ — সব তরঙ্গের মৌলিক সম্পর্ক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$256 Hz কম্পাঙ্কের শব্দের তরঙ্গদৈর্ঘ্য কত m? (শব্দের বেগ 340 m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.66 m"},{"key":"b","text":"1.33 m"},{"key":"c","text":"87040 m"},{"key":"d","text":"0.75 m"}]$j$::jsonb, 'engine:SP.7.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 7, 1) and not exists (select 1 from questions x where x.body = $j$256 Hz কম্পাঙ্কের শব্দের তরঙ্গদৈর্ঘ্য কত m? (শব্দের বেগ 340 m/s)$j$ and x.source_note = 'engine:SP.7.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$λ = v/f = 340/256।
≈ 1.33 m।

অন্যগুলো কেন নয়:
- **ক:** λ = v/f।
- **গ:** ভাগ করতে হবে।
- **ঘ:** λ = v/f।

> v = fλ — সব তরঙ্গের মৌলিক সম্পর্ক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$512 Hz কম্পাঙ্কের শব্দের তরঙ্গদৈর্ঘ্য কত m? (শব্দের বেগ 330 m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.32 m"},{"key":"b","text":"0.64 m"},{"key":"c","text":"168960 m"},{"key":"d","text":"1.55 m"}]$j$::jsonb, 'engine:SP.7.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 7, 1) and not exists (select 1 from questions x where x.body = $j$512 Hz কম্পাঙ্কের শব্দের তরঙ্গদৈর্ঘ্য কত m? (শব্দের বেগ 330 m/s)$j$ and x.source_note = 'engine:SP.7.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$λ = v/f = 330/512।
≈ 0.64 m।

অন্যগুলো কেন নয়:
- **ক:** λ = v/f।
- **গ:** ভাগ করতে হবে।
- **ঘ:** λ = v/f।

> v = fλ — সব তরঙ্গের মৌলিক সম্পর্ক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$340 Hz কম্পাঙ্কের শব্দের তরঙ্গদৈর্ঘ্য কত m? (শব্দের বেগ 340 m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 m"},{"key":"b","text":"115600 m"},{"key":"c","text":"0.5 m"},{"key":"d","text":"1 m"}]$j$::jsonb, 'engine:SP.7.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 7, 1) and not exists (select 1 from questions x where x.body = $j$340 Hz কম্পাঙ্কের শব্দের তরঙ্গদৈর্ঘ্য কত m? (শব্দের বেগ 340 m/s)$j$ and x.source_note = 'engine:SP.7.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$λ = v/f = 340/340।
≈ 1 m।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** ভাগ করতে হবে।
- **গ:** λ = v/f।

> v = fλ — সব তরঙ্গের মৌলিক সম্পর্ক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$256 Hz কম্পাঙ্কের শব্দের তরঙ্গদৈর্ঘ্য কত m? (শব্দের বেগ 330 m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.29 m"},{"key":"b","text":"84480 m"},{"key":"c","text":"0.78 m"},{"key":"d","text":"0.64 m"}]$j$::jsonb, 'engine:SP.7.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 7, 1) and not exists (select 1 from questions x where x.body = $j$256 Hz কম্পাঙ্কের শব্দের তরঙ্গদৈর্ঘ্য কত m? (শব্দের বেগ 330 m/s)$j$ and x.source_note = 'engine:SP.7.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$λ = v/f = 330/256।
≈ 1.29 m।

অন্যগুলো কেন নয়:
- **খ:** ভাগ করতে হবে।
- **গ:** λ = v/f।
- **ঘ:** λ = v/f।

> v = fλ — সব তরঙ্গের মৌলিক সম্পর্ক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$256 Hz কম্পাঙ্কের শব্দের তরঙ্গদৈর্ঘ্য কত m? (শব্দের বেগ 330 m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.78 m"},{"key":"b","text":"1.29 m"},{"key":"c","text":"84480 m"},{"key":"d","text":"0.64 m"}]$j$::jsonb, 'engine:SP.7.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 7, 1) and not exists (select 1 from questions x where x.body = $j$256 Hz কম্পাঙ্কের শব্দের তরঙ্গদৈর্ঘ্য কত m? (শব্দের বেগ 330 m/s)$j$ and x.source_note = 'engine:SP.7.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$λ = v/f = 330/256।
≈ 1.29 m।

অন্যগুলো কেন নয়:
- **ক:** λ = v/f।
- **গ:** ভাগ করতে হবে।
- **ঘ:** λ = v/f।

> v = fλ — সব তরঙ্গের মৌলিক সম্পর্ক।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.7.2.t001', pg_temp.tid('ssc_phy', 7, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"SP.7.2.t001","topic":2,"level":2,"vars":{"t":{"set":[1,2,3,4]},"v":{"set":[340]}},"variants":[{"stems":["একজন লোক একটি পাহাড়ের সামনে চিৎকার করে {t} s পর প্রতিধ্বনি শুনল। পাহাড়টি কত m দূরে? (শব্দের বেগ {v} m/s)"],"answer":"v*t/2","format":"r0","positive":true,"distractors":[{"expr":"v*t","why":"শব্দ যায় ও ফেরে — দূরত্ব অর্ধেক।"},{"expr":"v/t","why":"দূরত্ব = বেগ × সময়।"},{"expr":"v*t*2","why":"অর্ধেক করতে হবে।"}],"solution":["শব্দ মোট পথ যায় 2d = vt।","d = {v} × {t}/2 = {=v*t/2|r0} m।"],"unit":"m"}],"concept":["প্রতিধ্বনি শুনতে ন্যূনতম দূরত্ব প্রায় 17 m।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন লোক একটি পাহাড়ের সামনে চিৎকার করে 3 s পর প্রতিধ্বনি শুনল। পাহাড়টি কত m দূরে? (শব্দের বেগ 340 m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"113 m"},{"key":"b","text":"2040 m"},{"key":"c","text":"510 m"},{"key":"d","text":"1020 m"}]$j$::jsonb, 'engine:SP.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 7, 2) and not exists (select 1 from questions x where x.body = $j$একজন লোক একটি পাহাড়ের সামনে চিৎকার করে 3 s পর প্রতিধ্বনি শুনল। পাহাড়টি কত m দূরে? (শব্দের বেগ 340 m/s)$j$ and x.source_note = 'engine:SP.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$শব্দ মোট পথ যায় 2d = vt।
d = 340 × 3/2 = 510 m।

অন্যগুলো কেন নয়:
- **ক:** দূরত্ব = বেগ × সময়।
- **খ:** অর্ধেক করতে হবে।
- **ঘ:** শব্দ যায় ও ফেরে — দূরত্ব অর্ধেক।

> প্রতিধ্বনি শুনতে ন্যূনতম দূরত্ব প্রায় 17 m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন লোক একটি পাহাড়ের সামনে চিৎকার করে 1 s পর প্রতিধ্বনি শুনল। পাহাড়টি কত m দূরে? (শব্দের বেগ 340 m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"680 m"},{"key":"b","text":"85 m"},{"key":"c","text":"170 m"},{"key":"d","text":"340 m"}]$j$::jsonb, 'engine:SP.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 7, 2) and not exists (select 1 from questions x where x.body = $j$একজন লোক একটি পাহাড়ের সামনে চিৎকার করে 1 s পর প্রতিধ্বনি শুনল। পাহাড়টি কত m দূরে? (শব্দের বেগ 340 m/s)$j$ and x.source_note = 'engine:SP.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$শব্দ মোট পথ যায় 2d = vt।
d = 340 × 1/2 = 170 m।

অন্যগুলো কেন নয়:
- **ক:** অর্ধেক করতে হবে।
- **খ:** A common slip value — recheck each step.
- **ঘ:** শব্দ যায় ও ফেরে — দূরত্ব অর্ধেক।

> প্রতিধ্বনি শুনতে ন্যূনতম দূরত্ব প্রায় 17 m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন লোক একটি পাহাড়ের সামনে চিৎকার করে 2 s পর প্রতিধ্বনি শুনল। পাহাড়টি কত m দূরে? (শব্দের বেগ 340 m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"340 m"},{"key":"b","text":"170 m"},{"key":"c","text":"1360 m"},{"key":"d","text":"680 m"}]$j$::jsonb, 'engine:SP.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 7, 2) and not exists (select 1 from questions x where x.body = $j$একজন লোক একটি পাহাড়ের সামনে চিৎকার করে 2 s পর প্রতিধ্বনি শুনল। পাহাড়টি কত m দূরে? (শব্দের বেগ 340 m/s)$j$ and x.source_note = 'engine:SP.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$শব্দ মোট পথ যায় 2d = vt।
d = 340 × 2/2 = 340 m।

অন্যগুলো কেন নয়:
- **খ:** দূরত্ব = বেগ × সময়।
- **গ:** অর্ধেক করতে হবে।
- **ঘ:** শব্দ যায় ও ফেরে — দূরত্ব অর্ধেক।

> প্রতিধ্বনি শুনতে ন্যূনতম দূরত্ব প্রায় 17 m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন লোক একটি পাহাড়ের সামনে চিৎকার করে 1 s পর প্রতিধ্বনি শুনল। পাহাড়টি কত m দূরে? (শব্দের বেগ 340 m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"170 m"},{"key":"b","text":"680 m"},{"key":"c","text":"340 m"},{"key":"d","text":"85 m"}]$j$::jsonb, 'engine:SP.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 7, 2) and not exists (select 1 from questions x where x.body = $j$একজন লোক একটি পাহাড়ের সামনে চিৎকার করে 1 s পর প্রতিধ্বনি শুনল। পাহাড়টি কত m দূরে? (শব্দের বেগ 340 m/s)$j$ and x.source_note = 'engine:SP.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$শব্দ মোট পথ যায় 2d = vt।
d = 340 × 1/2 = 170 m।

অন্যগুলো কেন নয়:
- **খ:** অর্ধেক করতে হবে।
- **গ:** শব্দ যায় ও ফেরে — দূরত্ব অর্ধেক।
- **ঘ:** A common slip value — recheck each step.

> প্রতিধ্বনি শুনতে ন্যূনতম দূরত্ব প্রায় 17 m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন লোক একটি পাহাড়ের সামনে চিৎকার করে 2 s পর প্রতিধ্বনি শুনল। পাহাড়টি কত m দূরে? (শব্দের বেগ 340 m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"170 m"},{"key":"b","text":"680 m"},{"key":"c","text":"340 m"},{"key":"d","text":"1360 m"}]$j$::jsonb, 'engine:SP.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 7, 2) and not exists (select 1 from questions x where x.body = $j$একজন লোক একটি পাহাড়ের সামনে চিৎকার করে 2 s পর প্রতিধ্বনি শুনল। পাহাড়টি কত m দূরে? (শব্দের বেগ 340 m/s)$j$ and x.source_note = 'engine:SP.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$শব্দ মোট পথ যায় 2d = vt।
d = 340 × 2/2 = 340 m।

অন্যগুলো কেন নয়:
- **ক:** দূরত্ব = বেগ × সময়।
- **খ:** শব্দ যায় ও ফেরে — দূরত্ব অর্ধেক।
- **ঘ:** অর্ধেক করতে হবে।

> প্রতিধ্বনি শুনতে ন্যূনতম দূরত্ব প্রায় 17 m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন লোক একটি পাহাড়ের সামনে চিৎকার করে 4 s পর প্রতিধ্বনি শুনল। পাহাড়টি কত m দূরে? (শব্দের বেগ 340 m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"85 m"},{"key":"b","text":"1360 m"},{"key":"c","text":"2720 m"},{"key":"d","text":"680 m"}]$j$::jsonb, 'engine:SP.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 7, 2) and not exists (select 1 from questions x where x.body = $j$একজন লোক একটি পাহাড়ের সামনে চিৎকার করে 4 s পর প্রতিধ্বনি শুনল। পাহাড়টি কত m দূরে? (শব্দের বেগ 340 m/s)$j$ and x.source_note = 'engine:SP.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$শব্দ মোট পথ যায় 2d = vt।
d = 340 × 4/2 = 680 m।

অন্যগুলো কেন নয়:
- **ক:** দূরত্ব = বেগ × সময়।
- **খ:** শব্দ যায় ও ফেরে — দূরত্ব অর্ধেক।
- **গ:** অর্ধেক করতে হবে।

> প্রতিধ্বনি শুনতে ন্যূনতম দূরত্ব প্রায় 17 m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন লোক একটি পাহাড়ের সামনে চিৎকার করে 2 s পর প্রতিধ্বনি শুনল। পাহাড়টি কত m দূরে? (শব্দের বেগ 340 m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1360 m"},{"key":"b","text":"340 m"},{"key":"c","text":"680 m"},{"key":"d","text":"170 m"}]$j$::jsonb, 'engine:SP.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 7, 2) and not exists (select 1 from questions x where x.body = $j$একজন লোক একটি পাহাড়ের সামনে চিৎকার করে 2 s পর প্রতিধ্বনি শুনল। পাহাড়টি কত m দূরে? (শব্দের বেগ 340 m/s)$j$ and x.source_note = 'engine:SP.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$শব্দ মোট পথ যায় 2d = vt।
d = 340 × 2/2 = 340 m।

অন্যগুলো কেন নয়:
- **ক:** অর্ধেক করতে হবে।
- **গ:** শব্দ যায় ও ফেরে — দূরত্ব অর্ধেক।
- **ঘ:** দূরত্ব = বেগ × সময়।

> প্রতিধ্বনি শুনতে ন্যূনতম দূরত্ব প্রায় 17 m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন লোক একটি পাহাড়ের সামনে চিৎকার করে 3 s পর প্রতিধ্বনি শুনল। পাহাড়টি কত m দূরে? (শব্দের বেগ 340 m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"113 m"},{"key":"b","text":"1020 m"},{"key":"c","text":"2040 m"},{"key":"d","text":"510 m"}]$j$::jsonb, 'engine:SP.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 7, 2) and not exists (select 1 from questions x where x.body = $j$একজন লোক একটি পাহাড়ের সামনে চিৎকার করে 3 s পর প্রতিধ্বনি শুনল। পাহাড়টি কত m দূরে? (শব্দের বেগ 340 m/s)$j$ and x.source_note = 'engine:SP.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$শব্দ মোট পথ যায় 2d = vt।
d = 340 × 3/2 = 510 m।

অন্যগুলো কেন নয়:
- **ক:** দূরত্ব = বেগ × সময়।
- **খ:** শব্দ যায় ও ফেরে — দূরত্ব অর্ধেক।
- **গ:** অর্ধেক করতে হবে।

> প্রতিধ্বনি শুনতে ন্যূনতম দূরত্ব প্রায় 17 m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন লোক একটি পাহাড়ের সামনে চিৎকার করে 3 s পর প্রতিধ্বনি শুনল। পাহাড়টি কত m দূরে? (শব্দের বেগ 340 m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1020 m"},{"key":"b","text":"113 m"},{"key":"c","text":"2040 m"},{"key":"d","text":"510 m"}]$j$::jsonb, 'engine:SP.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 7, 2) and not exists (select 1 from questions x where x.body = $j$একজন লোক একটি পাহাড়ের সামনে চিৎকার করে 3 s পর প্রতিধ্বনি শুনল। পাহাড়টি কত m দূরে? (শব্দের বেগ 340 m/s)$j$ and x.source_note = 'engine:SP.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$শব্দ মোট পথ যায় 2d = vt।
d = 340 × 3/2 = 510 m।

অন্যগুলো কেন নয়:
- **ক:** শব্দ যায় ও ফেরে — দূরত্ব অর্ধেক।
- **খ:** দূরত্ব = বেগ × সময়।
- **গ:** অর্ধেক করতে হবে।

> প্রতিধ্বনি শুনতে ন্যূনতম দূরত্ব প্রায় 17 m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন লোক একটি পাহাড়ের সামনে চিৎকার করে 4 s পর প্রতিধ্বনি শুনল। পাহাড়টি কত m দূরে? (শব্দের বেগ 340 m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"680 m"},{"key":"b","text":"85 m"},{"key":"c","text":"1360 m"},{"key":"d","text":"2720 m"}]$j$::jsonb, 'engine:SP.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 7, 2) and not exists (select 1 from questions x where x.body = $j$একজন লোক একটি পাহাড়ের সামনে চিৎকার করে 4 s পর প্রতিধ্বনি শুনল। পাহাড়টি কত m দূরে? (শব্দের বেগ 340 m/s)$j$ and x.source_note = 'engine:SP.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$শব্দ মোট পথ যায় 2d = vt।
d = 340 × 4/2 = 680 m।

অন্যগুলো কেন নয়:
- **খ:** দূরত্ব = বেগ × সময়।
- **গ:** শব্দ যায় ও ফেরে — দূরত্ব অর্ধেক।
- **ঘ:** অর্ধেক করতে হবে।

> প্রতিধ্বনি শুনতে ন্যূনতম দূরত্ব প্রায় 17 m।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.7.1.t002', pg_temp.tid('ssc_phy', 7, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"SP.7.1.t002","topic":1,"level":2,"vars":{"n":{"set":[20,50,100]},"t":{"set":[2,4,5]}},"variants":[{"stems":["একটি দোলক {t} s-এ {n}টি পূর্ণ দোলন দেয়। এর কম্পাঙ্ক কত Hz?"],"answer":"n/t","format":"r1","positive":true,"distractors":[{"expr":"t/n","why":"এটা পর্যায়কাল।"},{"expr":"n*t","why":"f = n/t।"},{"expr":"n/t/2","why":"f = দোলন সংখ্যা/সময়।"}],"solution":["f = {n}/{t}।","= {=n/t|r1} Hz।"],"unit":"Hz"}],"concept":["পর্যায়কাল T = 1/f।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দোলক 2 s-এ 20টি পূর্ণ দোলন দেয়। এর কম্পাঙ্ক কত Hz?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.1 Hz"},{"key":"b","text":"40 Hz"},{"key":"c","text":"10 Hz"},{"key":"d","text":"5 Hz"}]$j$::jsonb, 'engine:SP.7.1.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 7, 1) and not exists (select 1 from questions x where x.body = $j$একটি দোলক 2 s-এ 20টি পূর্ণ দোলন দেয়। এর কম্পাঙ্ক কত Hz?$j$ and x.source_note = 'engine:SP.7.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$f = 20/2।
= 10 Hz।

অন্যগুলো কেন নয়:
- **ক:** এটা পর্যায়কাল।
- **খ:** f = n/t।
- **ঘ:** f = দোলন সংখ্যা/সময়।

> পর্যায়কাল T = 1/f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দোলক 2 s-এ 20টি পূর্ণ দোলন দেয়। এর কম্পাঙ্ক কত Hz?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"40 Hz"},{"key":"b","text":"0.1 Hz"},{"key":"c","text":"10 Hz"},{"key":"d","text":"5 Hz"}]$j$::jsonb, 'engine:SP.7.1.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 7, 1) and not exists (select 1 from questions x where x.body = $j$একটি দোলক 2 s-এ 20টি পূর্ণ দোলন দেয়। এর কম্পাঙ্ক কত Hz?$j$ and x.source_note = 'engine:SP.7.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$f = 20/2।
= 10 Hz।

অন্যগুলো কেন নয়:
- **ক:** f = n/t।
- **খ:** এটা পর্যায়কাল।
- **ঘ:** f = দোলন সংখ্যা/সময়।

> পর্যায়কাল T = 1/f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দোলক 2 s-এ 50টি পূর্ণ দোলন দেয়। এর কম্পাঙ্ক কত Hz?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100 Hz"},{"key":"b","text":"12.5 Hz"},{"key":"c","text":"25 Hz"},{"key":"d","text":"50 Hz"}]$j$::jsonb, 'engine:SP.7.1.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 7, 1) and not exists (select 1 from questions x where x.body = $j$একটি দোলক 2 s-এ 50টি পূর্ণ দোলন দেয়। এর কম্পাঙ্ক কত Hz?$j$ and x.source_note = 'engine:SP.7.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$f = 50/2।
= 25 Hz।

অন্যগুলো কেন নয়:
- **ক:** f = n/t।
- **খ:** f = দোলন সংখ্যা/সময়।
- **ঘ:** A common slip value — recheck each step.

> পর্যায়কাল T = 1/f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দোলক 2 s-এ 100টি পূর্ণ দোলন দেয়। এর কম্পাঙ্ক কত Hz?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50 Hz"},{"key":"b","text":"25 Hz"},{"key":"c","text":"200 Hz"},{"key":"d","text":"100 Hz"}]$j$::jsonb, 'engine:SP.7.1.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 7, 1) and not exists (select 1 from questions x where x.body = $j$একটি দোলক 2 s-এ 100টি পূর্ণ দোলন দেয়। এর কম্পাঙ্ক কত Hz?$j$ and x.source_note = 'engine:SP.7.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f = 100/2।
= 50 Hz।

অন্যগুলো কেন নয়:
- **খ:** f = দোলন সংখ্যা/সময়।
- **গ:** f = n/t।
- **ঘ:** A common slip value — recheck each step.

> পর্যায়কাল T = 1/f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দোলক 4 s-এ 100টি পূর্ণ দোলন দেয়। এর কম্পাঙ্ক কত Hz?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12.5 Hz"},{"key":"b","text":"50 Hz"},{"key":"c","text":"400 Hz"},{"key":"d","text":"25 Hz"}]$j$::jsonb, 'engine:SP.7.1.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 7, 1) and not exists (select 1 from questions x where x.body = $j$একটি দোলক 4 s-এ 100টি পূর্ণ দোলন দেয়। এর কম্পাঙ্ক কত Hz?$j$ and x.source_note = 'engine:SP.7.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$f = 100/4।
= 25 Hz।

অন্যগুলো কেন নয়:
- **ক:** f = দোলন সংখ্যা/সময়।
- **খ:** A common slip value — recheck each step.
- **গ:** f = n/t।

> পর্যায়কাল T = 1/f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দোলক 5 s-এ 100টি পূর্ণ দোলন দেয়। এর কম্পাঙ্ক কত Hz?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.1 Hz"},{"key":"b","text":"10 Hz"},{"key":"c","text":"20 Hz"},{"key":"d","text":"500 Hz"}]$j$::jsonb, 'engine:SP.7.1.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 7, 1) and not exists (select 1 from questions x where x.body = $j$একটি দোলক 5 s-এ 100টি পূর্ণ দোলন দেয়। এর কম্পাঙ্ক কত Hz?$j$ and x.source_note = 'engine:SP.7.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$f = 100/5।
= 20 Hz।

অন্যগুলো কেন নয়:
- **ক:** এটা পর্যায়কাল।
- **খ:** f = দোলন সংখ্যা/সময়।
- **ঘ:** f = n/t।

> পর্যায়কাল T = 1/f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দোলক 2 s-এ 20টি পূর্ণ দোলন দেয়। এর কম্পাঙ্ক কত Hz?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.1 Hz"},{"key":"b","text":"5 Hz"},{"key":"c","text":"40 Hz"},{"key":"d","text":"10 Hz"}]$j$::jsonb, 'engine:SP.7.1.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 7, 1) and not exists (select 1 from questions x where x.body = $j$একটি দোলক 2 s-এ 20টি পূর্ণ দোলন দেয়। এর কম্পাঙ্ক কত Hz?$j$ and x.source_note = 'engine:SP.7.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$f = 20/2।
= 10 Hz।

অন্যগুলো কেন নয়:
- **ক:** এটা পর্যায়কাল।
- **খ:** f = দোলন সংখ্যা/সময়।
- **গ:** f = n/t।

> পর্যায়কাল T = 1/f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দোলক 5 s-এ 50টি পূর্ণ দোলন দেয়। এর কম্পাঙ্ক কত Hz?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.1 Hz"},{"key":"b","text":"250 Hz"},{"key":"c","text":"5 Hz"},{"key":"d","text":"10 Hz"}]$j$::jsonb, 'engine:SP.7.1.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 7, 1) and not exists (select 1 from questions x where x.body = $j$একটি দোলক 5 s-এ 50টি পূর্ণ দোলন দেয়। এর কম্পাঙ্ক কত Hz?$j$ and x.source_note = 'engine:SP.7.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$f = 50/5।
= 10 Hz।

অন্যগুলো কেন নয়:
- **ক:** এটা পর্যায়কাল।
- **খ:** f = n/t।
- **গ:** f = দোলন সংখ্যা/সময়।

> পর্যায়কাল T = 1/f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দোলক 4 s-এ 100টি পূর্ণ দোলন দেয়। এর কম্পাঙ্ক কত Hz?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"25 Hz"},{"key":"b","text":"12.5 Hz"},{"key":"c","text":"50 Hz"},{"key":"d","text":"400 Hz"}]$j$::jsonb, 'engine:SP.7.1.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 7, 1) and not exists (select 1 from questions x where x.body = $j$একটি দোলক 4 s-এ 100টি পূর্ণ দোলন দেয়। এর কম্পাঙ্ক কত Hz?$j$ and x.source_note = 'engine:SP.7.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f = 100/4।
= 25 Hz।

অন্যগুলো কেন নয়:
- **খ:** f = দোলন সংখ্যা/সময়।
- **গ:** A common slip value — recheck each step.
- **ঘ:** f = n/t।

> পর্যায়কাল T = 1/f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দোলক 5 s-এ 20টি পূর্ণ দোলন দেয়। এর কম্পাঙ্ক কত Hz?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 Hz"},{"key":"b","text":"0.3 Hz"},{"key":"c","text":"100 Hz"},{"key":"d","text":"2 Hz"}]$j$::jsonb, 'engine:SP.7.1.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 7, 1) and not exists (select 1 from questions x where x.body = $j$একটি দোলক 5 s-এ 20টি পূর্ণ দোলন দেয়। এর কম্পাঙ্ক কত Hz?$j$ and x.source_note = 'engine:SP.7.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f = 20/5।
= 4 Hz।

অন্যগুলো কেন নয়:
- **খ:** এটা পর্যায়কাল।
- **গ:** f = n/t।
- **ঘ:** f = দোলন সংখ্যা/সময়।

> পর্যায়কাল T = 1/f।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.7.3.q001', pg_temp.tid('ssc_phy', 7, 3), 'theory', 1, 'board', 'bn', $j${"kind":"theory","id":"SP.7.3.q001","topic":3,"level":1,"stems":["মানুষের শ্রাব্যতার সীমা কত?"],"options":["20 Hz – 20000 Hz","2 Hz – 2000 Hz","200 Hz – 200000 Hz","0 – 20 Hz"],"answer":0,"why_wrong":{"1":"সীমা আরও বড়।","2":"20000 Hz-এর উপরে শব্দোত্তর।","3":"20 Hz-এর নিচে শব্দেতর।"},"explanation":["20 Hz-এর কম শব্দেতর (infrasonic), 20 kHz-এর বেশি শব্দোত্তর (ultrasonic)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$মানুষের শ্রাব্যতার সীমা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"20 Hz – 20000 Hz"},{"key":"b","text":"0 – 20 Hz"},{"key":"c","text":"200 Hz – 200000 Hz"},{"key":"d","text":"2 Hz – 2000 Hz"}]$j$::jsonb, 'engine:SP.7.3.q001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 7, 3) and not exists (select 1 from questions x where x.body = $j$মানুষের শ্রাব্যতার সীমা কত?$j$ and x.source_note = 'engine:SP.7.3.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$20 Hz-এর কম শব্দেতর (infrasonic), 20 kHz-এর বেশি শব্দোত্তর (ultrasonic)।

অন্যগুলো কেন নয়:
- **খ:** 20 Hz-এর নিচে শব্দেতর।
- **গ:** 20000 Hz-এর উপরে শব্দোত্তর।
- **ঘ:** সীমা আরও বড়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.7.1.q001', pg_temp.tid('ssc_phy', 7, 1), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"SP.7.1.q001","topic":1,"level":2,"stems":["শব্দ কোন মাধ্যমে সবচেয়ে দ্রুত চলে?"],"options":["কঠিন (ইস্পাত)","তরল (পানি)","বায়বীয় (বাতাস)","শূন্য মাধ্যম"],"answer":0,"why_wrong":{"1":"পানিতে বাতাসের চেয়ে দ্রুত, কঠিনের চেয়ে ধীর।","2":"বাতাসে সবচেয়ে ধীর।","3":"শূন্য মাধ্যমে শব্দ চলে না।"},"explanation":["ইস্পাতে প্রায় 5000 m/s, পানিতে 1500, বাতাসে 340।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$শব্দ কোন মাধ্যমে সবচেয়ে দ্রুত চলে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"তরল (পানি)"},{"key":"b","text":"বায়বীয় (বাতাস)"},{"key":"c","text":"কঠিন (ইস্পাত)"},{"key":"d","text":"শূন্য মাধ্যম"}]$j$::jsonb, 'engine:SP.7.1.q001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 7, 1) and not exists (select 1 from questions x where x.body = $j$শব্দ কোন মাধ্যমে সবচেয়ে দ্রুত চলে?$j$ and x.source_note = 'engine:SP.7.1.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ইস্পাতে প্রায় 5000 m/s, পানিতে 1500, বাতাসে 340।

অন্যগুলো কেন নয়:
- **ক:** পানিতে বাতাসের চেয়ে দ্রুত, কঠিনের চেয়ে ধীর।
- **খ:** বাতাসে সবচেয়ে ধীর।
- **ঘ:** শূন্য মাধ্যমে শব্দ চলে না।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.8.3.t001', pg_temp.tid('ssc_phy', 8, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"SP.8.3.t001","topic":3,"level":2,"vars":{"f":{"set":[10,15,20]},"u":{"set":[30,40,60]}},"variants":[{"stems":["{f} cm ফোকাস দূরত্বের একটি অবতল দর্পণ থেকে {u} cm দূরে একটি বস্তু রাখা হলো। প্রতিবিম্ব দর্পণ থেকে কত cm দূরে গঠিত হবে?"],"answer":"u*f/(u - f)","format":"r2","positive":true,"distractors":[{"expr":"u*f/(u + f)","why":"1/v = 1/f − 1/u।"},{"expr":"u - f","why":"দর্পণের সূত্র ব্যবহার করো।"},{"expr":"(u - f)/(u*f)","why":"এটা 1/v।"}],"solution":["1/v = 1/{f} − 1/{u}।","v = {=u*f/(u - f)|r2} cm।"],"unit":"cm"}],"concept":["বাস্তব-ধনাত্মক রীতি: অবতল দর্পণের f ধনাত্মক।"],"constraints":["u > f","u != 2*f"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$15 cm ফোকাস দূরত্বের একটি অবতল দর্পণ থেকে 60 cm দূরে একটি বস্তু রাখা হলো। প্রতিবিম্ব দর্পণ থেকে কত cm দূরে গঠিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20 cm"},{"key":"b","text":"0.05 cm"},{"key":"c","text":"45 cm"},{"key":"d","text":"12 cm"}]$j$::jsonb, 'engine:SP.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 8, 3) and not exists (select 1 from questions x where x.body = $j$15 cm ফোকাস দূরত্বের একটি অবতল দর্পণ থেকে 60 cm দূরে একটি বস্তু রাখা হলো। প্রতিবিম্ব দর্পণ থেকে কত cm দূরে গঠিত হবে?$j$ and x.source_note = 'engine:SP.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$1/v = 1/15 − 1/60।
v = 20 cm।

অন্যগুলো কেন নয়:
- **খ:** এটা 1/v।
- **গ:** দর্পণের সূত্র ব্যবহার করো।
- **ঘ:** 1/v = 1/f − 1/u।

> বাস্তব-ধনাত্মক রীতি: অবতল দর্পণের f ধনাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$15 cm ফোকাস দূরত্বের একটি অবতল দর্পণ থেকে 40 cm দূরে একটি বস্তু রাখা হলো। প্রতিবিম্ব দর্পণ থেকে কত cm দূরে গঠিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.04 cm"},{"key":"b","text":"24 cm"},{"key":"c","text":"10.91 cm"},{"key":"d","text":"25 cm"}]$j$::jsonb, 'engine:SP.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 8, 3) and not exists (select 1 from questions x where x.body = $j$15 cm ফোকাস দূরত্বের একটি অবতল দর্পণ থেকে 40 cm দূরে একটি বস্তু রাখা হলো। প্রতিবিম্ব দর্পণ থেকে কত cm দূরে গঠিত হবে?$j$ and x.source_note = 'engine:SP.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$1/v = 1/15 − 1/40।
v = 24 cm।

অন্যগুলো কেন নয়:
- **ক:** এটা 1/v।
- **গ:** 1/v = 1/f − 1/u।
- **ঘ:** দর্পণের সূত্র ব্যবহার করো।

> বাস্তব-ধনাত্মক রীতি: অবতল দর্পণের f ধনাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$15 cm ফোকাস দূরত্বের একটি অবতল দর্পণ থেকে 60 cm দূরে একটি বস্তু রাখা হলো। প্রতিবিম্ব দর্পণ থেকে কত cm দূরে গঠিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.05 cm"},{"key":"b","text":"12 cm"},{"key":"c","text":"45 cm"},{"key":"d","text":"20 cm"}]$j$::jsonb, 'engine:SP.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 8, 3) and not exists (select 1 from questions x where x.body = $j$15 cm ফোকাস দূরত্বের একটি অবতল দর্পণ থেকে 60 cm দূরে একটি বস্তু রাখা হলো। প্রতিবিম্ব দর্পণ থেকে কত cm দূরে গঠিত হবে?$j$ and x.source_note = 'engine:SP.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$1/v = 1/15 − 1/60।
v = 20 cm।

অন্যগুলো কেন নয়:
- **ক:** এটা 1/v।
- **খ:** 1/v = 1/f − 1/u।
- **গ:** দর্পণের সূত্র ব্যবহার করো।

> বাস্তব-ধনাত্মক রীতি: অবতল দর্পণের f ধনাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 cm ফোকাস দূরত্বের একটি অবতল দর্পণ থেকে 40 cm দূরে একটি বস্তু রাখা হলো। প্রতিবিম্ব দর্পণ থেকে কত cm দূরে গঠিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"13.33 cm"},{"key":"b","text":"0.08 cm"},{"key":"c","text":"30 cm"},{"key":"d","text":"8 cm"}]$j$::jsonb, 'engine:SP.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 8, 3) and not exists (select 1 from questions x where x.body = $j$10 cm ফোকাস দূরত্বের একটি অবতল দর্পণ থেকে 40 cm দূরে একটি বস্তু রাখা হলো। প্রতিবিম্ব দর্পণ থেকে কত cm দূরে গঠিত হবে?$j$ and x.source_note = 'engine:SP.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$1/v = 1/10 − 1/40।
v = 13.33 cm।

অন্যগুলো কেন নয়:
- **খ:** এটা 1/v।
- **গ:** দর্পণের সূত্র ব্যবহার করো।
- **ঘ:** 1/v = 1/f − 1/u।

> বাস্তব-ধনাত্মক রীতি: অবতল দর্পণের f ধনাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 cm ফোকাস দূরত্বের একটি অবতল দর্পণ থেকে 60 cm দূরে একটি বস্তু রাখা হলো। প্রতিবিম্ব দর্পণ থেকে কত cm দূরে গঠিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"15 cm"},{"key":"b","text":"30 cm"},{"key":"c","text":"40 cm"},{"key":"d","text":"0.03 cm"}]$j$::jsonb, 'engine:SP.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 8, 3) and not exists (select 1 from questions x where x.body = $j$20 cm ফোকাস দূরত্বের একটি অবতল দর্পণ থেকে 60 cm দূরে একটি বস্তু রাখা হলো। প্রতিবিম্ব দর্পণ থেকে কত cm দূরে গঠিত হবে?$j$ and x.source_note = 'engine:SP.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$1/v = 1/20 − 1/60।
v = 30 cm।

অন্যগুলো কেন নয়:
- **ক:** 1/v = 1/f − 1/u।
- **গ:** দর্পণের সূত্র ব্যবহার করো।
- **ঘ:** এটা 1/v।

> বাস্তব-ধনাত্মক রীতি: অবতল দর্পণের f ধনাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 cm ফোকাস দূরত্বের একটি অবতল দর্পণ থেকে 30 cm দূরে একটি বস্তু রাখা হলো। প্রতিবিম্ব দর্পণ থেকে কত cm দূরে গঠিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"15 cm"},{"key":"b","text":"0.07 cm"},{"key":"c","text":"20 cm"},{"key":"d","text":"7.5 cm"}]$j$::jsonb, 'engine:SP.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 8, 3) and not exists (select 1 from questions x where x.body = $j$10 cm ফোকাস দূরত্বের একটি অবতল দর্পণ থেকে 30 cm দূরে একটি বস্তু রাখা হলো। প্রতিবিম্ব দর্পণ থেকে কত cm দূরে গঠিত হবে?$j$ and x.source_note = 'engine:SP.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$1/v = 1/10 − 1/30।
v = 15 cm।

অন্যগুলো কেন নয়:
- **খ:** এটা 1/v।
- **গ:** দর্পণের সূত্র ব্যবহার করো।
- **ঘ:** 1/v = 1/f − 1/u।

> বাস্তব-ধনাত্মক রীতি: অবতল দর্পণের f ধনাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$15 cm ফোকাস দূরত্বের একটি অবতল দর্পণ থেকে 60 cm দূরে একটি বস্তু রাখা হলো। প্রতিবিম্ব দর্পণ থেকে কত cm দূরে গঠিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12 cm"},{"key":"b","text":"45 cm"},{"key":"c","text":"0.05 cm"},{"key":"d","text":"20 cm"}]$j$::jsonb, 'engine:SP.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 8, 3) and not exists (select 1 from questions x where x.body = $j$15 cm ফোকাস দূরত্বের একটি অবতল দর্পণ থেকে 60 cm দূরে একটি বস্তু রাখা হলো। প্রতিবিম্ব দর্পণ থেকে কত cm দূরে গঠিত হবে?$j$ and x.source_note = 'engine:SP.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$1/v = 1/15 − 1/60।
v = 20 cm।

অন্যগুলো কেন নয়:
- **ক:** 1/v = 1/f − 1/u।
- **খ:** দর্পণের সূত্র ব্যবহার করো।
- **গ:** এটা 1/v।

> বাস্তব-ধনাত্মক রীতি: অবতল দর্পণের f ধনাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$15 cm ফোকাস দূরত্বের একটি অবতল দর্পণ থেকে 60 cm দূরে একটি বস্তু রাখা হলো। প্রতিবিম্ব দর্পণ থেকে কত cm দূরে গঠিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12 cm"},{"key":"b","text":"0.05 cm"},{"key":"c","text":"20 cm"},{"key":"d","text":"45 cm"}]$j$::jsonb, 'engine:SP.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 8, 3) and not exists (select 1 from questions x where x.body = $j$15 cm ফোকাস দূরত্বের একটি অবতল দর্পণ থেকে 60 cm দূরে একটি বস্তু রাখা হলো। প্রতিবিম্ব দর্পণ থেকে কত cm দূরে গঠিত হবে?$j$ and x.source_note = 'engine:SP.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$1/v = 1/15 − 1/60।
v = 20 cm।

অন্যগুলো কেন নয়:
- **ক:** 1/v = 1/f − 1/u।
- **খ:** এটা 1/v।
- **ঘ:** দর্পণের সূত্র ব্যবহার করো।

> বাস্তব-ধনাত্মক রীতি: অবতল দর্পণের f ধনাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$15 cm ফোকাস দূরত্বের একটি অবতল দর্পণ থেকে 40 cm দূরে একটি বস্তু রাখা হলো। প্রতিবিম্ব দর্পণ থেকে কত cm দূরে গঠিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"24 cm"},{"key":"b","text":"25 cm"},{"key":"c","text":"10.91 cm"},{"key":"d","text":"0.04 cm"}]$j$::jsonb, 'engine:SP.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 8, 3) and not exists (select 1 from questions x where x.body = $j$15 cm ফোকাস দূরত্বের একটি অবতল দর্পণ থেকে 40 cm দূরে একটি বস্তু রাখা হলো। প্রতিবিম্ব দর্পণ থেকে কত cm দূরে গঠিত হবে?$j$ and x.source_note = 'engine:SP.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$1/v = 1/15 − 1/40।
v = 24 cm।

অন্যগুলো কেন নয়:
- **খ:** দর্পণের সূত্র ব্যবহার করো।
- **গ:** 1/v = 1/f − 1/u।
- **ঘ:** এটা 1/v।

> বাস্তব-ধনাত্মক রীতি: অবতল দর্পণের f ধনাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 cm ফোকাস দূরত্বের একটি অবতল দর্পণ থেকে 30 cm দূরে একটি বস্তু রাখা হলো। প্রতিবিম্ব দর্পণ থেকে কত cm দূরে গঠিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"15 cm"},{"key":"b","text":"7.5 cm"},{"key":"c","text":"0.07 cm"},{"key":"d","text":"20 cm"}]$j$::jsonb, 'engine:SP.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 8, 3) and not exists (select 1 from questions x where x.body = $j$10 cm ফোকাস দূরত্বের একটি অবতল দর্পণ থেকে 30 cm দূরে একটি বস্তু রাখা হলো। প্রতিবিম্ব দর্পণ থেকে কত cm দূরে গঠিত হবে?$j$ and x.source_note = 'engine:SP.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$1/v = 1/10 − 1/30।
v = 15 cm।

অন্যগুলো কেন নয়:
- **খ:** 1/v = 1/f − 1/u।
- **গ:** এটা 1/v।
- **ঘ:** দর্পণের সূত্র ব্যবহার করো।

> বাস্তব-ধনাত্মক রীতি: অবতল দর্পণের f ধনাত্মক।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.8.2.t001', pg_temp.tid('ssc_phy', 8, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"SP.8.2.t001","topic":2,"level":2,"vars":{"r":{"set":[20,30,40,50]}},"variants":[{"stems":["একটি গোলীয় দর্পণের বক্রতার ব্যাসার্ধ {r} cm। এর ফোকাস দূরত্ব কত cm?"],"answer":"r/2","format":"r1","positive":true,"distractors":[{"expr":"2*r","why":"f = r/2।"},{"expr":"r","why":"অর্ধেক।"},{"expr":"r/4","why":"f = r/2।"}],"solution":["f = r/2 = {r}/2।","= {=r/2|r1} cm।"],"unit":"cm"}],"concept":["ফোকাস বিন্দু মেরু ও বক্রতার কেন্দ্রের মাঝামাঝি।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গোলীয় দর্পণের বক্রতার ব্যাসার্ধ 30 cm। এর ফোকাস দূরত্ব কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"60 cm"},{"key":"b","text":"15 cm"},{"key":"c","text":"7.5 cm"},{"key":"d","text":"30 cm"}]$j$::jsonb, 'engine:SP.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি গোলীয় দর্পণের বক্রতার ব্যাসার্ধ 30 cm। এর ফোকাস দূরত্ব কত cm?$j$ and x.source_note = 'engine:SP.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$f = r/2 = 30/2।
= 15 cm।

অন্যগুলো কেন নয়:
- **ক:** f = r/2।
- **গ:** f = r/2।
- **ঘ:** অর্ধেক।

> ফোকাস বিন্দু মেরু ও বক্রতার কেন্দ্রের মাঝামাঝি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গোলীয় দর্পণের বক্রতার ব্যাসার্ধ 50 cm। এর ফোকাস দূরত্ব কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100 cm"},{"key":"b","text":"12.5 cm"},{"key":"c","text":"25 cm"},{"key":"d","text":"50 cm"}]$j$::jsonb, 'engine:SP.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি গোলীয় দর্পণের বক্রতার ব্যাসার্ধ 50 cm। এর ফোকাস দূরত্ব কত cm?$j$ and x.source_note = 'engine:SP.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$f = r/2 = 50/2।
= 25 cm।

অন্যগুলো কেন নয়:
- **ক:** f = r/2।
- **খ:** f = r/2।
- **ঘ:** অর্ধেক।

> ফোকাস বিন্দু মেরু ও বক্রতার কেন্দ্রের মাঝামাঝি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গোলীয় দর্পণের বক্রতার ব্যাসার্ধ 30 cm। এর ফোকাস দূরত্ব কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"15 cm"},{"key":"b","text":"30 cm"},{"key":"c","text":"7.5 cm"},{"key":"d","text":"60 cm"}]$j$::jsonb, 'engine:SP.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি গোলীয় দর্পণের বক্রতার ব্যাসার্ধ 30 cm। এর ফোকাস দূরত্ব কত cm?$j$ and x.source_note = 'engine:SP.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f = r/2 = 30/2।
= 15 cm।

অন্যগুলো কেন নয়:
- **খ:** অর্ধেক।
- **গ:** f = r/2।
- **ঘ:** f = r/2।

> ফোকাস বিন্দু মেরু ও বক্রতার কেন্দ্রের মাঝামাঝি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গোলীয় দর্পণের বক্রতার ব্যাসার্ধ 30 cm। এর ফোকাস দূরত্ব কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"15 cm"},{"key":"b","text":"60 cm"},{"key":"c","text":"30 cm"},{"key":"d","text":"7.5 cm"}]$j$::jsonb, 'engine:SP.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি গোলীয় দর্পণের বক্রতার ব্যাসার্ধ 30 cm। এর ফোকাস দূরত্ব কত cm?$j$ and x.source_note = 'engine:SP.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f = r/2 = 30/2।
= 15 cm।

অন্যগুলো কেন নয়:
- **খ:** f = r/2।
- **গ:** অর্ধেক।
- **ঘ:** f = r/2।

> ফোকাস বিন্দু মেরু ও বক্রতার কেন্দ্রের মাঝামাঝি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গোলীয় দর্পণের বক্রতার ব্যাসার্ধ 50 cm। এর ফোকাস দূরত্ব কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50 cm"},{"key":"b","text":"25 cm"},{"key":"c","text":"12.5 cm"},{"key":"d","text":"100 cm"}]$j$::jsonb, 'engine:SP.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি গোলীয় দর্পণের বক্রতার ব্যাসার্ধ 50 cm। এর ফোকাস দূরত্ব কত cm?$j$ and x.source_note = 'engine:SP.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$f = r/2 = 50/2।
= 25 cm।

অন্যগুলো কেন নয়:
- **ক:** অর্ধেক।
- **গ:** f = r/2।
- **ঘ:** f = r/2।

> ফোকাস বিন্দু মেরু ও বক্রতার কেন্দ্রের মাঝামাঝি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গোলীয় দর্পণের বক্রতার ব্যাসার্ধ 20 cm। এর ফোকাস দূরত্ব কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 cm"},{"key":"b","text":"10 cm"},{"key":"c","text":"40 cm"},{"key":"d","text":"20 cm"}]$j$::jsonb, 'engine:SP.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি গোলীয় দর্পণের বক্রতার ব্যাসার্ধ 20 cm। এর ফোকাস দূরত্ব কত cm?$j$ and x.source_note = 'engine:SP.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$f = r/2 = 20/2।
= 10 cm।

অন্যগুলো কেন নয়:
- **ক:** f = r/2।
- **গ:** f = r/2।
- **ঘ:** অর্ধেক।

> ফোকাস বিন্দু মেরু ও বক্রতার কেন্দ্রের মাঝামাঝি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গোলীয় দর্পণের বক্রতার ব্যাসার্ধ 40 cm। এর ফোকাস দূরত্ব কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 cm"},{"key":"b","text":"80 cm"},{"key":"c","text":"40 cm"},{"key":"d","text":"20 cm"}]$j$::jsonb, 'engine:SP.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি গোলীয় দর্পণের বক্রতার ব্যাসার্ধ 40 cm। এর ফোকাস দূরত্ব কত cm?$j$ and x.source_note = 'engine:SP.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$f = r/2 = 40/2।
= 20 cm।

অন্যগুলো কেন নয়:
- **ক:** f = r/2।
- **খ:** f = r/2।
- **গ:** অর্ধেক।

> ফোকাস বিন্দু মেরু ও বক্রতার কেন্দ্রের মাঝামাঝি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গোলীয় দর্পণের বক্রতার ব্যাসার্ধ 40 cm। এর ফোকাস দূরত্ব কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"40 cm"},{"key":"b","text":"80 cm"},{"key":"c","text":"20 cm"},{"key":"d","text":"10 cm"}]$j$::jsonb, 'engine:SP.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি গোলীয় দর্পণের বক্রতার ব্যাসার্ধ 40 cm। এর ফোকাস দূরত্ব কত cm?$j$ and x.source_note = 'engine:SP.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$f = r/2 = 40/2।
= 20 cm।

অন্যগুলো কেন নয়:
- **ক:** অর্ধেক।
- **খ:** f = r/2।
- **ঘ:** f = r/2।

> ফোকাস বিন্দু মেরু ও বক্রতার কেন্দ্রের মাঝামাঝি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গোলীয় দর্পণের বক্রতার ব্যাসার্ধ 40 cm। এর ফোকাস দূরত্ব কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"80 cm"},{"key":"b","text":"40 cm"},{"key":"c","text":"20 cm"},{"key":"d","text":"10 cm"}]$j$::jsonb, 'engine:SP.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি গোলীয় দর্পণের বক্রতার ব্যাসার্ধ 40 cm। এর ফোকাস দূরত্ব কত cm?$j$ and x.source_note = 'engine:SP.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$f = r/2 = 40/2।
= 20 cm।

অন্যগুলো কেন নয়:
- **ক:** f = r/2।
- **খ:** অর্ধেক।
- **ঘ:** f = r/2।

> ফোকাস বিন্দু মেরু ও বক্রতার কেন্দ্রের মাঝামাঝি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গোলীয় দর্পণের বক্রতার ব্যাসার্ধ 20 cm। এর ফোকাস দূরত্ব কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"40 cm"},{"key":"b","text":"5 cm"},{"key":"c","text":"10 cm"},{"key":"d","text":"20 cm"}]$j$::jsonb, 'engine:SP.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি গোলীয় দর্পণের বক্রতার ব্যাসার্ধ 20 cm। এর ফোকাস দূরত্ব কত cm?$j$ and x.source_note = 'engine:SP.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$f = r/2 = 20/2।
= 10 cm।

অন্যগুলো কেন নয়:
- **ক:** f = r/2।
- **খ:** f = r/2।
- **ঘ:** অর্ধেক।

> ফোকাস বিন্দু মেরু ও বক্রতার কেন্দ্রের মাঝামাঝি।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.8.1.q001', pg_temp.tid('ssc_phy', 8, 1), 'theory', 1, 'board', 'bn', $j${"kind":"theory","id":"SP.8.1.q001","topic":1,"level":1,"stems":["সমতল দর্পণে প্রতিবিম্বের বৈশিষ্ট্য কোনটি?"],"options":["অবাস্তব, সোজা, সমান আকার","বাস্তব, উল্টো, ছোট","অবাস্তব, উল্টো, বড়","বাস্তব, সোজা, সমান আকার"],"answer":0,"why_wrong":{"1":"সমতল দর্পণে বাস্তব প্রতিবিম্ব হয় না।","2":"প্রতিবিম্ব সোজা ও সমান।","3":"পর্দায় ধরা যায় না — অবাস্তব।"},"explanation":["প্রতিবিম্ব দর্পণের পেছনে যত দূরে, বস্তু সামনে তত দূরে; পার্শ্বীয় পরিবর্তন হয়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সমতল দর্পণে প্রতিবিম্বের বৈশিষ্ট্য কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"অবাস্তব, উল্টো, বড়"},{"key":"b","text":"বাস্তব, সোজা, সমান আকার"},{"key":"c","text":"অবাস্তব, সোজা, সমান আকার"},{"key":"d","text":"বাস্তব, উল্টো, ছোট"}]$j$::jsonb, 'engine:SP.8.1.q001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 8, 1) and not exists (select 1 from questions x where x.body = $j$সমতল দর্পণে প্রতিবিম্বের বৈশিষ্ট্য কোনটি?$j$ and x.source_note = 'engine:SP.8.1.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্রতিবিম্ব দর্পণের পেছনে যত দূরে, বস্তু সামনে তত দূরে; পার্শ্বীয় পরিবর্তন হয়।

অন্যগুলো কেন নয়:
- **ক:** প্রতিবিম্ব সোজা ও সমান।
- **খ:** পর্দায় ধরা যায় না — অবাস্তব।
- **ঘ:** সমতল দর্পণে বাস্তব প্রতিবিম্ব হয় না।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.8.2.q001', pg_temp.tid('ssc_phy', 8, 2), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"SP.8.2.q001","topic":2,"level":2,"stems":["গাড়ির পেছনের দৃশ্য দেখার জন্য কোন দর্পণ ব্যবহৃত হয়?"],"options":["উত্তল দর্পণ","অবতল দর্পণ","সমতল দর্পণ","পরাবৃত্তীয় দর্পণ"],"answer":0,"why_wrong":{"1":"অবতলে দৃশ্যক্ষেত্র ছোট।","2":"সমতলে দৃশ্যক্ষেত্র সীমিত।","3":"এটা টর্চ/হেডলাইটে।"},"explanation":["উত্তল দর্পণে সবসময় ছোট, সোজা প্রতিবিম্ব — দৃশ্যক্ষেত্র বড়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$গাড়ির পেছনের দৃশ্য দেখার জন্য কোন দর্পণ ব্যবহৃত হয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"পরাবৃত্তীয় দর্পণ"},{"key":"b","text":"অবতল দর্পণ"},{"key":"c","text":"সমতল দর্পণ"},{"key":"d","text":"উত্তল দর্পণ"}]$j$::jsonb, 'engine:SP.8.2.q001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 8, 2) and not exists (select 1 from questions x where x.body = $j$গাড়ির পেছনের দৃশ্য দেখার জন্য কোন দর্পণ ব্যবহৃত হয়?$j$ and x.source_note = 'engine:SP.8.2.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$উত্তল দর্পণে সবসময় ছোট, সোজা প্রতিবিম্ব — দৃশ্যক্ষেত্র বড়।

অন্যগুলো কেন নয়:
- **ক:** এটা টর্চ/হেডলাইটে।
- **খ:** অবতলে দৃশ্যক্ষেত্র ছোট।
- **গ:** সমতলে দৃশ্যক্ষেত্র সীমিত।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.8.3.t002', pg_temp.tid('ssc_phy', 8, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"SP.8.3.t002","topic":3,"level":2,"vars":{"h":{"set":[2,3,5]},"m":{"set":[2,3,4]}},"variants":[{"stems":["একটি দর্পণে {h} cm উঁচু বস্তুর বিবর্ধন {m}। প্রতিবিম্বের উচ্চতা কত cm?"],"answer":"h*m","format":"int","positive":true,"distractors":[{"expr":"h/m","why":"m = প্রতিবিম্বের উচ্চতা/বস্তুর উচ্চতা।"},{"expr":"h + m","why":"গুণ করতে হবে।"},{"expr":"m","why":"বস্তুর উচ্চতা দিয়ে গুণ।"}],"solution":["h' = m × h = {m} × {h}।","= {=h*m|int} cm।"],"unit":"cm"}],"concept":["m > 1 বড়, m < 1 ছোট প্রতিবিম্ব।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দর্পণে 3 cm উঁচু বস্তুর বিবর্ধন 4। প্রতিবিম্বের উচ্চতা কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7 cm"},{"key":"b","text":"24 cm"},{"key":"c","text":"12 cm"},{"key":"d","text":"4 cm"}]$j$::jsonb, 'engine:SP.8.3.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি দর্পণে 3 cm উঁচু বস্তুর বিবর্ধন 4। প্রতিবিম্বের উচ্চতা কত cm?$j$ and x.source_note = 'engine:SP.8.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$h' = m × h = 4 × 3।
= 12 cm।

অন্যগুলো কেন নয়:
- **ক:** গুণ করতে হবে।
- **খ:** A common slip value — recheck each step.
- **ঘ:** বস্তুর উচ্চতা দিয়ে গুণ।

> m > 1 বড়, m < 1 ছোট প্রতিবিম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দর্পণে 3 cm উঁচু বস্তুর বিবর্ধন 2। প্রতিবিম্বের উচ্চতা কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12 cm"},{"key":"b","text":"2 cm"},{"key":"c","text":"5 cm"},{"key":"d","text":"6 cm"}]$j$::jsonb, 'engine:SP.8.3.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি দর্পণে 3 cm উঁচু বস্তুর বিবর্ধন 2। প্রতিবিম্বের উচ্চতা কত cm?$j$ and x.source_note = 'engine:SP.8.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$h' = m × h = 2 × 3।
= 6 cm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** বস্তুর উচ্চতা দিয়ে গুণ।
- **গ:** গুণ করতে হবে।

> m > 1 বড়, m < 1 ছোট প্রতিবিম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দর্পণে 2 cm উঁচু বস্তুর বিবর্ধন 2। প্রতিবিম্বের উচ্চতা কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 cm"},{"key":"b","text":"1 cm"},{"key":"c","text":"8 cm"},{"key":"d","text":"4 cm"}]$j$::jsonb, 'engine:SP.8.3.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি দর্পণে 2 cm উঁচু বস্তুর বিবর্ধন 2। প্রতিবিম্বের উচ্চতা কত cm?$j$ and x.source_note = 'engine:SP.8.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$h' = m × h = 2 × 2।
= 4 cm।

অন্যগুলো কেন নয়:
- **ক:** বস্তুর উচ্চতা দিয়ে গুণ।
- **খ:** m = প্রতিবিম্বের উচ্চতা/বস্তুর উচ্চতা।
- **গ:** A common slip value — recheck each step.

> m > 1 বড়, m < 1 ছোট প্রতিবিম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দর্পণে 5 cm উঁচু বস্তুর বিবর্ধন 2। প্রতিবিম্বের উচ্চতা কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 cm"},{"key":"b","text":"20 cm"},{"key":"c","text":"10 cm"},{"key":"d","text":"7 cm"}]$j$::jsonb, 'engine:SP.8.3.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি দর্পণে 5 cm উঁচু বস্তুর বিবর্ধন 2। প্রতিবিম্বের উচ্চতা কত cm?$j$ and x.source_note = 'engine:SP.8.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$h' = m × h = 2 × 5।
= 10 cm।

অন্যগুলো কেন নয়:
- **ক:** বস্তুর উচ্চতা দিয়ে গুণ।
- **খ:** A common slip value — recheck each step.
- **ঘ:** গুণ করতে হবে।

> m > 1 বড়, m < 1 ছোট প্রতিবিম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দর্পণে 3 cm উঁচু বস্তুর বিবর্ধন 3। প্রতিবিম্বের উচ্চতা কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 cm"},{"key":"b","text":"3 cm"},{"key":"c","text":"6 cm"},{"key":"d","text":"9 cm"}]$j$::jsonb, 'engine:SP.8.3.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি দর্পণে 3 cm উঁচু বস্তুর বিবর্ধন 3। প্রতিবিম্বের উচ্চতা কত cm?$j$ and x.source_note = 'engine:SP.8.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$h' = m × h = 3 × 3।
= 9 cm।

অন্যগুলো কেন নয়:
- **ক:** m = প্রতিবিম্বের উচ্চতা/বস্তুর উচ্চতা।
- **খ:** বস্তুর উচ্চতা দিয়ে গুণ।
- **গ:** গুণ করতে হবে।

> m > 1 বড়, m < 1 ছোট প্রতিবিম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দর্পণে 2 cm উঁচু বস্তুর বিবর্ধন 3। প্রতিবিম্বের উচ্চতা কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3 cm"},{"key":"b","text":"12 cm"},{"key":"c","text":"5 cm"},{"key":"d","text":"6 cm"}]$j$::jsonb, 'engine:SP.8.3.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি দর্পণে 2 cm উঁচু বস্তুর বিবর্ধন 3। প্রতিবিম্বের উচ্চতা কত cm?$j$ and x.source_note = 'engine:SP.8.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$h' = m × h = 3 × 2।
= 6 cm।

অন্যগুলো কেন নয়:
- **ক:** বস্তুর উচ্চতা দিয়ে গুণ।
- **খ:** A common slip value — recheck each step.
- **গ:** গুণ করতে হবে।

> m > 1 বড়, m < 1 ছোট প্রতিবিম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দর্পণে 3 cm উঁচু বস্তুর বিবর্ধন 2। প্রতিবিম্বের উচ্চতা কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6 cm"},{"key":"b","text":"5 cm"},{"key":"c","text":"12 cm"},{"key":"d","text":"2 cm"}]$j$::jsonb, 'engine:SP.8.3.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি দর্পণে 3 cm উঁচু বস্তুর বিবর্ধন 2। প্রতিবিম্বের উচ্চতা কত cm?$j$ and x.source_note = 'engine:SP.8.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$h' = m × h = 2 × 3।
= 6 cm।

অন্যগুলো কেন নয়:
- **খ:** গুণ করতে হবে।
- **গ:** A common slip value — recheck each step.
- **ঘ:** বস্তুর উচ্চতা দিয়ে গুণ।

> m > 1 বড়, m < 1 ছোট প্রতিবিম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দর্পণে 2 cm উঁচু বস্তুর বিবর্ধন 2। প্রতিবিম্বের উচ্চতা কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8 cm"},{"key":"b","text":"1 cm"},{"key":"c","text":"4 cm"},{"key":"d","text":"2 cm"}]$j$::jsonb, 'engine:SP.8.3.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি দর্পণে 2 cm উঁচু বস্তুর বিবর্ধন 2। প্রতিবিম্বের উচ্চতা কত cm?$j$ and x.source_note = 'engine:SP.8.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$h' = m × h = 2 × 2।
= 4 cm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** m = প্রতিবিম্বের উচ্চতা/বস্তুর উচ্চতা।
- **ঘ:** বস্তুর উচ্চতা দিয়ে গুণ।

> m > 1 বড়, m < 1 ছোট প্রতিবিম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দর্পণে 5 cm উঁচু বস্তুর বিবর্ধন 2। প্রতিবিম্বের উচ্চতা কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20 cm"},{"key":"b","text":"10 cm"},{"key":"c","text":"2 cm"},{"key":"d","text":"7 cm"}]$j$::jsonb, 'engine:SP.8.3.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি দর্পণে 5 cm উঁচু বস্তুর বিবর্ধন 2। প্রতিবিম্বের উচ্চতা কত cm?$j$ and x.source_note = 'engine:SP.8.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$h' = m × h = 2 × 5।
= 10 cm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** বস্তুর উচ্চতা দিয়ে গুণ।
- **ঘ:** গুণ করতে হবে।

> m > 1 বড়, m < 1 ছোট প্রতিবিম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দর্পণে 5 cm উঁচু বস্তুর বিবর্ধন 3। প্রতিবিম্বের উচ্চতা কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3 cm"},{"key":"b","text":"30 cm"},{"key":"c","text":"15 cm"},{"key":"d","text":"8 cm"}]$j$::jsonb, 'engine:SP.8.3.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি দর্পণে 5 cm উঁচু বস্তুর বিবর্ধন 3। প্রতিবিম্বের উচ্চতা কত cm?$j$ and x.source_note = 'engine:SP.8.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$h' = m × h = 3 × 5।
= 15 cm।

অন্যগুলো কেন নয়:
- **ক:** বস্তুর উচ্চতা দিয়ে গুণ।
- **খ:** A common slip value — recheck each step.
- **ঘ:** গুণ করতে হবে।

> m > 1 বড়, m < 1 ছোট প্রতিবিম্ব।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.9.1.t001', pg_temp.tid('ssc_phy', 9, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"SP.9.1.t001","topic":1,"level":2,"vars":{"n":{"set":[1.33,1.5,2.42]}},"variants":[{"stems":["একটি মাধ্যমের প্রতিসরাঙ্ক {n}। ঐ মাধ্যমে আলোর বেগ কত ×10⁸ m/s? (শূন্যে 3×10⁸ m/s)"],"answer":"3/n","format":"r2","positive":true,"distractors":[{"expr":"3*n","why":"v = c/n।"},{"expr":"n/3","why":"উল্টে গেছে।"},{"expr":"3","why":"মাধ্যমে আলো ধীর।"}],"solution":["v = c/n = 3/{n}।","≈ {=3/n|r2} ×10⁸ m/s।"],"unit":"×10⁸ m/s"}],"concept":["ঘন মাধ্যমে আলোর বেগ কম, প্রতিসরাঙ্ক বেশি।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মাধ্যমের প্রতিসরাঙ্ক 2.42। ঐ মাধ্যমে আলোর বেগ কত ×10⁸ m/s? (শূন্যে 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7.26 ×10⁸ m/s"},{"key":"b","text":"3 ×10⁸ m/s"},{"key":"c","text":"0.81 ×10⁸ m/s"},{"key":"d","text":"1.24 ×10⁸ m/s"}]$j$::jsonb, 'engine:SP.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি মাধ্যমের প্রতিসরাঙ্ক 2.42। ঐ মাধ্যমে আলোর বেগ কত ×10⁸ m/s? (শূন্যে 3×10⁸ m/s)$j$ and x.source_note = 'engine:SP.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = c/n = 3/2.42।
≈ 1.24 ×10⁸ m/s।

অন্যগুলো কেন নয়:
- **ক:** v = c/n।
- **খ:** মাধ্যমে আলো ধীর।
- **গ:** উল্টে গেছে।

> ঘন মাধ্যমে আলোর বেগ কম, প্রতিসরাঙ্ক বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মাধ্যমের প্রতিসরাঙ্ক 1.5। ঐ মাধ্যমে আলোর বেগ কত ×10⁸ m/s? (শূন্যে 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 ×10⁸ m/s"},{"key":"b","text":"0.5 ×10⁸ m/s"},{"key":"c","text":"4.5 ×10⁸ m/s"},{"key":"d","text":"3 ×10⁸ m/s"}]$j$::jsonb, 'engine:SP.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি মাধ্যমের প্রতিসরাঙ্ক 1.5। ঐ মাধ্যমে আলোর বেগ কত ×10⁸ m/s? (শূন্যে 3×10⁸ m/s)$j$ and x.source_note = 'engine:SP.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = c/n = 3/1.5।
≈ 2 ×10⁸ m/s।

অন্যগুলো কেন নয়:
- **খ:** উল্টে গেছে।
- **গ:** v = c/n।
- **ঘ:** মাধ্যমে আলো ধীর।

> ঘন মাধ্যমে আলোর বেগ কম, প্রতিসরাঙ্ক বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মাধ্যমের প্রতিসরাঙ্ক 1.5। ঐ মাধ্যমে আলোর বেগ কত ×10⁸ m/s? (শূন্যে 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3 ×10⁸ m/s"},{"key":"b","text":"2 ×10⁸ m/s"},{"key":"c","text":"4.5 ×10⁸ m/s"},{"key":"d","text":"0.5 ×10⁸ m/s"}]$j$::jsonb, 'engine:SP.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি মাধ্যমের প্রতিসরাঙ্ক 1.5। ঐ মাধ্যমে আলোর বেগ কত ×10⁸ m/s? (শূন্যে 3×10⁸ m/s)$j$ and x.source_note = 'engine:SP.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v = c/n = 3/1.5।
≈ 2 ×10⁸ m/s।

অন্যগুলো কেন নয়:
- **ক:** মাধ্যমে আলো ধীর।
- **গ:** v = c/n।
- **ঘ:** উল্টে গেছে।

> ঘন মাধ্যমে আলোর বেগ কম, প্রতিসরাঙ্ক বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মাধ্যমের প্রতিসরাঙ্ক 2.42। ঐ মাধ্যমে আলোর বেগ কত ×10⁸ m/s? (শূন্যে 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3 ×10⁸ m/s"},{"key":"b","text":"0.81 ×10⁸ m/s"},{"key":"c","text":"1.24 ×10⁸ m/s"},{"key":"d","text":"7.26 ×10⁸ m/s"}]$j$::jsonb, 'engine:SP.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি মাধ্যমের প্রতিসরাঙ্ক 2.42। ঐ মাধ্যমে আলোর বেগ কত ×10⁸ m/s? (শূন্যে 3×10⁸ m/s)$j$ and x.source_note = 'engine:SP.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = c/n = 3/2.42।
≈ 1.24 ×10⁸ m/s।

অন্যগুলো কেন নয়:
- **ক:** মাধ্যমে আলো ধীর।
- **খ:** উল্টে গেছে।
- **ঘ:** v = c/n।

> ঘন মাধ্যমে আলোর বেগ কম, প্রতিসরাঙ্ক বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মাধ্যমের প্রতিসরাঙ্ক 1.33। ঐ মাধ্যমে আলোর বেগ কত ×10⁸ m/s? (শূন্যে 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.26 ×10⁸ m/s"},{"key":"b","text":"3.99 ×10⁸ m/s"},{"key":"c","text":"0.44 ×10⁸ m/s"},{"key":"d","text":"3 ×10⁸ m/s"}]$j$::jsonb, 'engine:SP.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি মাধ্যমের প্রতিসরাঙ্ক 1.33। ঐ মাধ্যমে আলোর বেগ কত ×10⁸ m/s? (শূন্যে 3×10⁸ m/s)$j$ and x.source_note = 'engine:SP.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = c/n = 3/1.33।
≈ 2.26 ×10⁸ m/s।

অন্যগুলো কেন নয়:
- **খ:** v = c/n।
- **গ:** উল্টে গেছে।
- **ঘ:** মাধ্যমে আলো ধীর।

> ঘন মাধ্যমে আলোর বেগ কম, প্রতিসরাঙ্ক বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মাধ্যমের প্রতিসরাঙ্ক 1.5। ঐ মাধ্যমে আলোর বেগ কত ×10⁸ m/s? (শূন্যে 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4.5 ×10⁸ m/s"},{"key":"b","text":"3 ×10⁸ m/s"},{"key":"c","text":"2 ×10⁸ m/s"},{"key":"d","text":"0.5 ×10⁸ m/s"}]$j$::jsonb, 'engine:SP.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি মাধ্যমের প্রতিসরাঙ্ক 1.5। ঐ মাধ্যমে আলোর বেগ কত ×10⁸ m/s? (শূন্যে 3×10⁸ m/s)$j$ and x.source_note = 'engine:SP.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = c/n = 3/1.5।
≈ 2 ×10⁸ m/s।

অন্যগুলো কেন নয়:
- **ক:** v = c/n।
- **খ:** মাধ্যমে আলো ধীর।
- **ঘ:** উল্টে গেছে।

> ঘন মাধ্যমে আলোর বেগ কম, প্রতিসরাঙ্ক বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মাধ্যমের প্রতিসরাঙ্ক 1.33। ঐ মাধ্যমে আলোর বেগ কত ×10⁸ m/s? (শূন্যে 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.26 ×10⁸ m/s"},{"key":"b","text":"3 ×10⁸ m/s"},{"key":"c","text":"3.99 ×10⁸ m/s"},{"key":"d","text":"0.44 ×10⁸ m/s"}]$j$::jsonb, 'engine:SP.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি মাধ্যমের প্রতিসরাঙ্ক 1.33। ঐ মাধ্যমে আলোর বেগ কত ×10⁸ m/s? (শূন্যে 3×10⁸ m/s)$j$ and x.source_note = 'engine:SP.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = c/n = 3/1.33।
≈ 2.26 ×10⁸ m/s।

অন্যগুলো কেন নয়:
- **খ:** মাধ্যমে আলো ধীর।
- **গ:** v = c/n।
- **ঘ:** উল্টে গেছে।

> ঘন মাধ্যমে আলোর বেগ কম, প্রতিসরাঙ্ক বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মাধ্যমের প্রতিসরাঙ্ক 1.33। ঐ মাধ্যমে আলোর বেগ কত ×10⁸ m/s? (শূন্যে 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3.99 ×10⁸ m/s"},{"key":"b","text":"0.44 ×10⁸ m/s"},{"key":"c","text":"2.26 ×10⁸ m/s"},{"key":"d","text":"3 ×10⁸ m/s"}]$j$::jsonb, 'engine:SP.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি মাধ্যমের প্রতিসরাঙ্ক 1.33। ঐ মাধ্যমে আলোর বেগ কত ×10⁸ m/s? (শূন্যে 3×10⁸ m/s)$j$ and x.source_note = 'engine:SP.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = c/n = 3/1.33।
≈ 2.26 ×10⁸ m/s।

অন্যগুলো কেন নয়:
- **ক:** v = c/n।
- **খ:** উল্টে গেছে।
- **ঘ:** মাধ্যমে আলো ধীর।

> ঘন মাধ্যমে আলোর বেগ কম, প্রতিসরাঙ্ক বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মাধ্যমের প্রতিসরাঙ্ক 1.33। ঐ মাধ্যমে আলোর বেগ কত ×10⁸ m/s? (শূন্যে 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.44 ×10⁸ m/s"},{"key":"b","text":"2.26 ×10⁸ m/s"},{"key":"c","text":"3 ×10⁸ m/s"},{"key":"d","text":"3.99 ×10⁸ m/s"}]$j$::jsonb, 'engine:SP.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি মাধ্যমের প্রতিসরাঙ্ক 1.33। ঐ মাধ্যমে আলোর বেগ কত ×10⁸ m/s? (শূন্যে 3×10⁸ m/s)$j$ and x.source_note = 'engine:SP.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v = c/n = 3/1.33।
≈ 2.26 ×10⁸ m/s।

অন্যগুলো কেন নয়:
- **ক:** উল্টে গেছে।
- **গ:** মাধ্যমে আলো ধীর।
- **ঘ:** v = c/n।

> ঘন মাধ্যমে আলোর বেগ কম, প্রতিসরাঙ্ক বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মাধ্যমের প্রতিসরাঙ্ক 1.33। ঐ মাধ্যমে আলোর বেগ কত ×10⁸ m/s? (শূন্যে 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.26 ×10⁸ m/s"},{"key":"b","text":"0.44 ×10⁸ m/s"},{"key":"c","text":"3 ×10⁸ m/s"},{"key":"d","text":"3.99 ×10⁸ m/s"}]$j$::jsonb, 'engine:SP.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি মাধ্যমের প্রতিসরাঙ্ক 1.33। ঐ মাধ্যমে আলোর বেগ কত ×10⁸ m/s? (শূন্যে 3×10⁸ m/s)$j$ and x.source_note = 'engine:SP.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = c/n = 3/1.33।
≈ 2.26 ×10⁸ m/s।

অন্যগুলো কেন নয়:
- **খ:** উল্টে গেছে।
- **গ:** মাধ্যমে আলো ধীর।
- **ঘ:** v = c/n।

> ঘন মাধ্যমে আলোর বেগ কম, প্রতিসরাঙ্ক বেশি।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.9.4.t001', pg_temp.tid('ssc_phy', 9, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"SP.9.4.t001","topic":4,"level":2,"vars":{"f":{"set":[20,25,40,50,-50,-25]}},"variants":[{"stems":["একটি লেন্সের ফোকাস দূরত্ব {f} cm। এর ক্ষমতা কত D?"],"answer":"100/f","format":"r2","positive":false,"distractors":[{"expr":"1/f","why":"f মিটারে নাও।"},{"expr":"f/100","why":"P = 1/f।"},{"expr":"-100/f","why":"চিহ্ন f-এর মতোই।"}],"solution":["P = 1/f(m) = 100/{f}।","= {=100/f|r2} D।"],"unit":"D"}],"concept":["উত্তল লেন্সের ক্ষমতা ধনাত্মক, অবতলের ঋণাত্মক।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি লেন্সের ফোকাস দূরত্ব 25 cm। এর ক্ষমতা কত D?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 D"},{"key":"b","text":"0.04 D"},{"key":"c","text":"0.25 D"},{"key":"d","text":"−4 D"}]$j$::jsonb, 'engine:SP.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি লেন্সের ফোকাস দূরত্ব 25 cm। এর ক্ষমতা কত D?$j$ and x.source_note = 'engine:SP.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P = 1/f(m) = 100/25।
= 4 D।

অন্যগুলো কেন নয়:
- **খ:** f মিটারে নাও।
- **গ:** P = 1/f।
- **ঘ:** চিহ্ন f-এর মতোই।

> উত্তল লেন্সের ক্ষমতা ধনাত্মক, অবতলের ঋণাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি লেন্সের ফোকাস দূরত্ব −25 cm। এর ক্ষমতা কত D?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−4 D"},{"key":"b","text":"−0.25 D"},{"key":"c","text":"−0.04 D"},{"key":"d","text":"4 D"}]$j$::jsonb, 'engine:SP.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি লেন্সের ফোকাস দূরত্ব −25 cm। এর ক্ষমতা কত D?$j$ and x.source_note = 'engine:SP.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P = 1/f(m) = 100/−25।
= −4 D।

অন্যগুলো কেন নয়:
- **খ:** P = 1/f।
- **গ:** f মিটারে নাও।
- **ঘ:** চিহ্ন f-এর মতোই।

> উত্তল লেন্সের ক্ষমতা ধনাত্মক, অবতলের ঋণাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি লেন্সের ফোকাস দূরত্ব 20 cm। এর ক্ষমতা কত D?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 D"},{"key":"b","text":"0.05 D"},{"key":"c","text":"−5 D"},{"key":"d","text":"0.2 D"}]$j$::jsonb, 'engine:SP.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি লেন্সের ফোকাস দূরত্ব 20 cm। এর ক্ষমতা কত D?$j$ and x.source_note = 'engine:SP.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P = 1/f(m) = 100/20।
= 5 D।

অন্যগুলো কেন নয়:
- **খ:** f মিটারে নাও।
- **গ:** চিহ্ন f-এর মতোই।
- **ঘ:** P = 1/f।

> উত্তল লেন্সের ক্ষমতা ধনাত্মক, অবতলের ঋণাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি লেন্সের ফোকাস দূরত্ব 20 cm। এর ক্ষমতা কত D?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−5 D"},{"key":"b","text":"0.05 D"},{"key":"c","text":"0.2 D"},{"key":"d","text":"5 D"}]$j$::jsonb, 'engine:SP.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি লেন্সের ফোকাস দূরত্ব 20 cm। এর ক্ষমতা কত D?$j$ and x.source_note = 'engine:SP.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P = 1/f(m) = 100/20।
= 5 D।

অন্যগুলো কেন নয়:
- **ক:** চিহ্ন f-এর মতোই।
- **খ:** f মিটারে নাও।
- **গ:** P = 1/f।

> উত্তল লেন্সের ক্ষমতা ধনাত্মক, অবতলের ঋণাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি লেন্সের ফোকাস দূরত্ব 25 cm। এর ক্ষমতা কত D?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.04 D"},{"key":"b","text":"0.25 D"},{"key":"c","text":"4 D"},{"key":"d","text":"−4 D"}]$j$::jsonb, 'engine:SP.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি লেন্সের ফোকাস দূরত্ব 25 cm। এর ক্ষমতা কত D?$j$ and x.source_note = 'engine:SP.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P = 1/f(m) = 100/25।
= 4 D।

অন্যগুলো কেন নয়:
- **ক:** f মিটারে নাও।
- **খ:** P = 1/f।
- **ঘ:** চিহ্ন f-এর মতোই।

> উত্তল লেন্সের ক্ষমতা ধনাত্মক, অবতলের ঋণাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি লেন্সের ফোকাস দূরত্ব 25 cm। এর ক্ষমতা কত D?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.25 D"},{"key":"b","text":"0.04 D"},{"key":"c","text":"−4 D"},{"key":"d","text":"4 D"}]$j$::jsonb, 'engine:SP.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি লেন্সের ফোকাস দূরত্ব 25 cm। এর ক্ষমতা কত D?$j$ and x.source_note = 'engine:SP.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P = 1/f(m) = 100/25।
= 4 D।

অন্যগুলো কেন নয়:
- **ক:** P = 1/f।
- **খ:** f মিটারে নাও।
- **গ:** চিহ্ন f-এর মতোই।

> উত্তল লেন্সের ক্ষমতা ধনাত্মক, অবতলের ঋণাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি লেন্সের ফোকাস দূরত্ব 20 cm। এর ক্ষমতা কত D?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−5 D"},{"key":"b","text":"0.2 D"},{"key":"c","text":"0.05 D"},{"key":"d","text":"5 D"}]$j$::jsonb, 'engine:SP.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি লেন্সের ফোকাস দূরত্ব 20 cm। এর ক্ষমতা কত D?$j$ and x.source_note = 'engine:SP.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P = 1/f(m) = 100/20।
= 5 D।

অন্যগুলো কেন নয়:
- **ক:** চিহ্ন f-এর মতোই।
- **খ:** P = 1/f।
- **গ:** f মিটারে নাও।

> উত্তল লেন্সের ক্ষমতা ধনাত্মক, অবতলের ঋণাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি লেন্সের ফোকাস দূরত্ব 25 cm। এর ক্ষমতা কত D?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 D"},{"key":"b","text":"0.04 D"},{"key":"c","text":"−4 D"},{"key":"d","text":"0.25 D"}]$j$::jsonb, 'engine:SP.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি লেন্সের ফোকাস দূরত্ব 25 cm। এর ক্ষমতা কত D?$j$ and x.source_note = 'engine:SP.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P = 1/f(m) = 100/25।
= 4 D।

অন্যগুলো কেন নয়:
- **খ:** f মিটারে নাও।
- **গ:** চিহ্ন f-এর মতোই।
- **ঘ:** P = 1/f।

> উত্তল লেন্সের ক্ষমতা ধনাত্মক, অবতলের ঋণাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি লেন্সের ফোকাস দূরত্ব −50 cm। এর ক্ষমতা কত D?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−0.02 D"},{"key":"b","text":"2 D"},{"key":"c","text":"−2 D"},{"key":"d","text":"−0.5 D"}]$j$::jsonb, 'engine:SP.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি লেন্সের ফোকাস দূরত্ব −50 cm। এর ক্ষমতা কত D?$j$ and x.source_note = 'engine:SP.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P = 1/f(m) = 100/−50।
= −2 D।

অন্যগুলো কেন নয়:
- **ক:** f মিটারে নাও।
- **খ:** চিহ্ন f-এর মতোই।
- **ঘ:** P = 1/f।

> উত্তল লেন্সের ক্ষমতা ধনাত্মক, অবতলের ঋণাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি লেন্সের ফোকাস দূরত্ব 20 cm। এর ক্ষমতা কত D?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 D"},{"key":"b","text":"−5 D"},{"key":"c","text":"0.2 D"},{"key":"d","text":"0.05 D"}]$j$::jsonb, 'engine:SP.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি লেন্সের ফোকাস দূরত্ব 20 cm। এর ক্ষমতা কত D?$j$ and x.source_note = 'engine:SP.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P = 1/f(m) = 100/20।
= 5 D।

অন্যগুলো কেন নয়:
- **খ:** চিহ্ন f-এর মতোই।
- **গ:** P = 1/f।
- **ঘ:** f মিটারে নাও।

> উত্তল লেন্সের ক্ষমতা ধনাত্মক, অবতলের ঋণাত্মক।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.9.3.t001', pg_temp.tid('ssc_phy', 9, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"SP.9.3.t001","topic":3,"level":2,"vars":{"f":{"set":[10,15,20]},"u":{"set":[30,40,60]}},"variants":[{"stems":["{f} cm ফোকাস দূরত্বের একটি উত্তল লেন্স থেকে {u} cm দূরে বস্তু রাখলে প্রতিবিম্বের দূরত্ব কত cm?"],"answer":"u*f/(u - f)","format":"r2","positive":true,"distractors":[{"expr":"u*f/(u + f)","why":"1/v = 1/f − 1/u।"},{"expr":"u - f","why":"লেন্সের সূত্র ব্যবহার করো।"},{"expr":"f","why":"বস্তু অসীমে নয়।"}],"solution":["1/v = 1/{f} − 1/{u}।","v = {=u*f/(u - f)|r2} cm।"],"unit":"cm"}],"concept":["বস্তু 2f-এ থাকলে প্রতিবিম্বও 2f-এ, সমান আকারে।"],"constraints":["u > f","u != 2*f"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 cm ফোকাস দূরত্বের একটি উত্তল লেন্স থেকে 60 cm দূরে বস্তু রাখলে প্রতিবিম্বের দূরত্ব কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20 cm"},{"key":"b","text":"30 cm"},{"key":"c","text":"40 cm"},{"key":"d","text":"15 cm"}]$j$::jsonb, 'engine:SP.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 9, 3) and not exists (select 1 from questions x where x.body = $j$20 cm ফোকাস দূরত্বের একটি উত্তল লেন্স থেকে 60 cm দূরে বস্তু রাখলে প্রতিবিম্বের দূরত্ব কত cm?$j$ and x.source_note = 'engine:SP.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$1/v = 1/20 − 1/60।
v = 30 cm।

অন্যগুলো কেন নয়:
- **ক:** বস্তু অসীমে নয়।
- **গ:** লেন্সের সূত্র ব্যবহার করো।
- **ঘ:** 1/v = 1/f − 1/u।

> বস্তু 2f-এ থাকলে প্রতিবিম্বও 2f-এ, সমান আকারে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 cm ফোকাস দূরত্বের একটি উত্তল লেন্স থেকে 60 cm দূরে বস্তু রাখলে প্রতিবিম্বের দূরত্ব কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"40 cm"},{"key":"b","text":"20 cm"},{"key":"c","text":"15 cm"},{"key":"d","text":"30 cm"}]$j$::jsonb, 'engine:SP.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 9, 3) and not exists (select 1 from questions x where x.body = $j$20 cm ফোকাস দূরত্বের একটি উত্তল লেন্স থেকে 60 cm দূরে বস্তু রাখলে প্রতিবিম্বের দূরত্ব কত cm?$j$ and x.source_note = 'engine:SP.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$1/v = 1/20 − 1/60।
v = 30 cm।

অন্যগুলো কেন নয়:
- **ক:** লেন্সের সূত্র ব্যবহার করো।
- **খ:** বস্তু অসীমে নয়।
- **গ:** 1/v = 1/f − 1/u।

> বস্তু 2f-এ থাকলে প্রতিবিম্বও 2f-এ, সমান আকারে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 cm ফোকাস দূরত্বের একটি উত্তল লেন্স থেকে 60 cm দূরে বস্তু রাখলে প্রতিবিম্বের দূরত্ব কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8.57 cm"},{"key":"b","text":"12 cm"},{"key":"c","text":"50 cm"},{"key":"d","text":"10 cm"}]$j$::jsonb, 'engine:SP.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 9, 3) and not exists (select 1 from questions x where x.body = $j$10 cm ফোকাস দূরত্বের একটি উত্তল লেন্স থেকে 60 cm দূরে বস্তু রাখলে প্রতিবিম্বের দূরত্ব কত cm?$j$ and x.source_note = 'engine:SP.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$1/v = 1/10 − 1/60।
v = 12 cm।

অন্যগুলো কেন নয়:
- **ক:** 1/v = 1/f − 1/u।
- **গ:** লেন্সের সূত্র ব্যবহার করো।
- **ঘ:** বস্তু অসীমে নয়।

> বস্তু 2f-এ থাকলে প্রতিবিম্বও 2f-এ, সমান আকারে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 cm ফোকাস দূরত্বের একটি উত্তল লেন্স থেকে 40 cm দূরে বস্তু রাখলে প্রতিবিম্বের দূরত্ব কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"30 cm"},{"key":"b","text":"13.33 cm"},{"key":"c","text":"10 cm"},{"key":"d","text":"8 cm"}]$j$::jsonb, 'engine:SP.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 9, 3) and not exists (select 1 from questions x where x.body = $j$10 cm ফোকাস দূরত্বের একটি উত্তল লেন্স থেকে 40 cm দূরে বস্তু রাখলে প্রতিবিম্বের দূরত্ব কত cm?$j$ and x.source_note = 'engine:SP.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$1/v = 1/10 − 1/40।
v = 13.33 cm।

অন্যগুলো কেন নয়:
- **ক:** লেন্সের সূত্র ব্যবহার করো।
- **গ:** বস্তু অসীমে নয়।
- **ঘ:** 1/v = 1/f − 1/u।

> বস্তু 2f-এ থাকলে প্রতিবিম্বও 2f-এ, সমান আকারে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$15 cm ফোকাস দূরত্বের একটি উত্তল লেন্স থেকে 60 cm দূরে বস্তু রাখলে প্রতিবিম্বের দূরত্ব কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12 cm"},{"key":"b","text":"15 cm"},{"key":"c","text":"20 cm"},{"key":"d","text":"45 cm"}]$j$::jsonb, 'engine:SP.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 9, 3) and not exists (select 1 from questions x where x.body = $j$15 cm ফোকাস দূরত্বের একটি উত্তল লেন্স থেকে 60 cm দূরে বস্তু রাখলে প্রতিবিম্বের দূরত্ব কত cm?$j$ and x.source_note = 'engine:SP.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$1/v = 1/15 − 1/60।
v = 20 cm।

অন্যগুলো কেন নয়:
- **ক:** 1/v = 1/f − 1/u।
- **খ:** বস্তু অসীমে নয়।
- **ঘ:** লেন্সের সূত্র ব্যবহার করো।

> বস্তু 2f-এ থাকলে প্রতিবিম্বও 2f-এ, সমান আকারে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 cm ফোকাস দূরত্বের একটি উত্তল লেন্স থেকে 30 cm দূরে বস্তু রাখলে প্রতিবিম্বের দূরত্ব কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12 cm"},{"key":"b","text":"10 cm"},{"key":"c","text":"60 cm"},{"key":"d","text":"20 cm"}]$j$::jsonb, 'engine:SP.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 9, 3) and not exists (select 1 from questions x where x.body = $j$20 cm ফোকাস দূরত্বের একটি উত্তল লেন্স থেকে 30 cm দূরে বস্তু রাখলে প্রতিবিম্বের দূরত্ব কত cm?$j$ and x.source_note = 'engine:SP.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$1/v = 1/20 − 1/30।
v = 60 cm।

অন্যগুলো কেন নয়:
- **ক:** 1/v = 1/f − 1/u।
- **খ:** লেন্সের সূত্র ব্যবহার করো।
- **ঘ:** বস্তু অসীমে নয়।

> বস্তু 2f-এ থাকলে প্রতিবিম্বও 2f-এ, সমান আকারে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 cm ফোকাস দূরত্বের একটি উত্তল লেন্স থেকে 30 cm দূরে বস্তু রাখলে প্রতিবিম্বের দূরত্ব কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20 cm"},{"key":"b","text":"12 cm"},{"key":"c","text":"60 cm"},{"key":"d","text":"10 cm"}]$j$::jsonb, 'engine:SP.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 9, 3) and not exists (select 1 from questions x where x.body = $j$20 cm ফোকাস দূরত্বের একটি উত্তল লেন্স থেকে 30 cm দূরে বস্তু রাখলে প্রতিবিম্বের দূরত্ব কত cm?$j$ and x.source_note = 'engine:SP.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$1/v = 1/20 − 1/30।
v = 60 cm।

অন্যগুলো কেন নয়:
- **ক:** বস্তু অসীমে নয়।
- **খ:** 1/v = 1/f − 1/u।
- **ঘ:** লেন্সের সূত্র ব্যবহার করো।

> বস্তু 2f-এ থাকলে প্রতিবিম্বও 2f-এ, সমান আকারে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 cm ফোকাস দূরত্বের একটি উত্তল লেন্স থেকে 30 cm দূরে বস্তু রাখলে প্রতিবিম্বের দূরত্ব কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20 cm"},{"key":"b","text":"10 cm"},{"key":"c","text":"60 cm"},{"key":"d","text":"12 cm"}]$j$::jsonb, 'engine:SP.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 9, 3) and not exists (select 1 from questions x where x.body = $j$20 cm ফোকাস দূরত্বের একটি উত্তল লেন্স থেকে 30 cm দূরে বস্তু রাখলে প্রতিবিম্বের দূরত্ব কত cm?$j$ and x.source_note = 'engine:SP.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$1/v = 1/20 − 1/30।
v = 60 cm।

অন্যগুলো কেন নয়:
- **ক:** বস্তু অসীমে নয়।
- **খ:** লেন্সের সূত্র ব্যবহার করো।
- **ঘ:** 1/v = 1/f − 1/u।

> বস্তু 2f-এ থাকলে প্রতিবিম্বও 2f-এ, সমান আকারে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 cm ফোকাস দূরত্বের একটি উত্তল লেন্স থেকে 30 cm দূরে বস্তু রাখলে প্রতিবিম্বের দূরত্ব কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 cm"},{"key":"b","text":"60 cm"},{"key":"c","text":"12 cm"},{"key":"d","text":"20 cm"}]$j$::jsonb, 'engine:SP.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 9, 3) and not exists (select 1 from questions x where x.body = $j$20 cm ফোকাস দূরত্বের একটি উত্তল লেন্স থেকে 30 cm দূরে বস্তু রাখলে প্রতিবিম্বের দূরত্ব কত cm?$j$ and x.source_note = 'engine:SP.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$1/v = 1/20 − 1/30।
v = 60 cm।

অন্যগুলো কেন নয়:
- **ক:** লেন্সের সূত্র ব্যবহার করো।
- **গ:** 1/v = 1/f − 1/u।
- **ঘ:** বস্তু অসীমে নয়।

> বস্তু 2f-এ থাকলে প্রতিবিম্বও 2f-এ, সমান আকারে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 cm ফোকাস দূরত্বের একটি উত্তল লেন্স থেকে 30 cm দূরে বস্তু রাখলে প্রতিবিম্বের দূরত্ব কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12 cm"},{"key":"b","text":"10 cm"},{"key":"c","text":"20 cm"},{"key":"d","text":"60 cm"}]$j$::jsonb, 'engine:SP.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 9, 3) and not exists (select 1 from questions x where x.body = $j$20 cm ফোকাস দূরত্বের একটি উত্তল লেন্স থেকে 30 cm দূরে বস্তু রাখলে প্রতিবিম্বের দূরত্ব কত cm?$j$ and x.source_note = 'engine:SP.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$1/v = 1/20 − 1/30।
v = 60 cm।

অন্যগুলো কেন নয়:
- **ক:** 1/v = 1/f − 1/u।
- **খ:** লেন্সের সূত্র ব্যবহার করো।
- **গ:** বস্তু অসীমে নয়।

> বস্তু 2f-এ থাকলে প্রতিবিম্বও 2f-এ, সমান আকারে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.9.2.q001', pg_temp.tid('ssc_phy', 9, 2), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"SP.9.2.q001","topic":2,"level":2,"stems":["অপটিক্যাল ফাইবার কোন নীতিতে কাজ করে?"],"options":["পূর্ণ অভ্যন্তরীণ প্রতিফলন","প্রতিসরণ","বিচ্ছুরণ","ব্যতিচার"],"answer":0,"why_wrong":{"1":"প্রতিসরণে আলো বেরিয়ে যেত।","2":"বিচ্ছুরণ রং ভাগ করে।","3":"ব্যতিচার এখানে প্রাসঙ্গিক নয়।"},"explanation":["আলো সংকট কোণের চেয়ে বড় কোণে পড়ে বারবার ভিতরে প্রতিফলিত হয়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অপটিক্যাল ফাইবার কোন নীতিতে কাজ করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"প্রতিসরণ"},{"key":"b","text":"বিচ্ছুরণ"},{"key":"c","text":"ব্যতিচার"},{"key":"d","text":"পূর্ণ অভ্যন্তরীণ প্রতিফলন"}]$j$::jsonb, 'engine:SP.9.2.q001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 9, 2) and not exists (select 1 from questions x where x.body = $j$অপটিক্যাল ফাইবার কোন নীতিতে কাজ করে?$j$ and x.source_note = 'engine:SP.9.2.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$আলো সংকট কোণের চেয়ে বড় কোণে পড়ে বারবার ভিতরে প্রতিফলিত হয়।

অন্যগুলো কেন নয়:
- **ক:** প্রতিসরণে আলো বেরিয়ে যেত।
- **খ:** বিচ্ছুরণ রং ভাগ করে।
- **গ:** ব্যতিচার এখানে প্রাসঙ্গিক নয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.9.4.q001', pg_temp.tid('ssc_phy', 9, 4), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"SP.9.4.q001","topic":4,"level":2,"stems":["ক্ষীণদৃষ্টি (মায়োপিয়া) সংশোধনে কোন লেন্স ব্যবহৃত হয়?"],"options":["অবতল লেন্স","উত্তল লেন্স","বাইফোকাল লেন্স","সিলিন্ড্রিক্যাল লেন্স"],"answer":0,"why_wrong":{"1":"উত্তল লেন্স দীর্ঘদৃষ্টিতে।","2":"বাইফোকাল দুই সমস্যা একসাথে থাকলে।","3":"সিলিন্ড্রিক্যাল নকুলান্ধতায় (অ্যাস্টিগমাটিজম)।"},"explanation":["ক্ষীণদৃষ্টিতে প্রতিবিম্ব রেটিনার সামনে পড়ে — অবতল লেন্স রশ্মি ছড়িয়ে পিছিয়ে দেয়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ক্ষীণদৃষ্টি (মায়োপিয়া) সংশোধনে কোন লেন্স ব্যবহৃত হয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"অবতল লেন্স"},{"key":"b","text":"সিলিন্ড্রিক্যাল লেন্স"},{"key":"c","text":"উত্তল লেন্স"},{"key":"d","text":"বাইফোকাল লেন্স"}]$j$::jsonb, 'engine:SP.9.4.q001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 9, 4) and not exists (select 1 from questions x where x.body = $j$ক্ষীণদৃষ্টি (মায়োপিয়া) সংশোধনে কোন লেন্স ব্যবহৃত হয়?$j$ and x.source_note = 'engine:SP.9.4.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ক্ষীণদৃষ্টিতে প্রতিবিম্ব রেটিনার সামনে পড়ে — অবতল লেন্স রশ্মি ছড়িয়ে পিছিয়ে দেয়।

অন্যগুলো কেন নয়:
- **খ:** সিলিন্ড্রিক্যাল নকুলান্ধতায় (অ্যাস্টিগমাটিজম)।
- **গ:** উত্তল লেন্স দীর্ঘদৃষ্টিতে।
- **ঘ:** বাইফোকাল দুই সমস্যা একসাথে থাকলে।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.10.2.t001', pg_temp.tid('ssc_phy', 10, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"SP.10.2.t001","topic":2,"level":2,"vars":{"q1":{"set":[1,2,3]},"q2":{"set":[2,4,5]},"r":{"set":[10,20,30]}},"variants":[{"stems":["{q1} μC ও {q2} μC দুটি আধান {r} cm দূরে আছে। এদের মধ্যে বল কত N? (k = 9×10⁹ N m² C⁻²)"],"answer":"9e9*q1*1e-6*q2*1e-6/(r/100)^2","format":"r2","positive":true,"distractors":[{"expr":"9e9*q1*1e-6*q2*1e-6/(r/100)","why":"দূরত্বের বর্গ।"},{"expr":"9e9*q1*q2/(r/100)^2","why":"μC → 10⁻⁶ C।"},{"expr":"9e9*q1*1e-6*q2*1e-6/r^2","why":"cm → m।"}],"solution":["F = kq₁q₂/r² = 9×10⁹ × {q1}×10⁻⁶ × {q2}×10⁻⁶/({=r/100|r2})²।","≈ {=9e9*q1*1e-6*q2*1e-6/(r/100)^2|r2} N।"],"unit":"N"}],"concept":["দূরত্ব দ্বিগুণ হলে বল এক-চতুর্থাংশ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 μC ও 4 μC দুটি আধান 10 cm দূরে আছে। এদের মধ্যে বল কত N? (k = 9×10⁹ N m² C⁻²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5.4 N"},{"key":"b","text":"10.8 N"},{"key":"c","text":"1.08 N"},{"key":"d","text":"21.6 N"}]$j$::jsonb, 'engine:SP.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 10, 2) and not exists (select 1 from questions x where x.body = $j$3 μC ও 4 μC দুটি আধান 10 cm দূরে আছে। এদের মধ্যে বল কত N? (k = 9×10⁹ N m² C⁻²)$j$ and x.source_note = 'engine:SP.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F = kq₁q₂/r² = 9×10⁹ × 3×10⁻⁶ × 4×10⁻⁶/(0.1)²।
≈ 10.8 N।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** দূরত্বের বর্গ।
- **ঘ:** A common slip value — recheck each step.

> দূরত্ব দ্বিগুণ হলে বল এক-চতুর্থাংশ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 μC ও 2 μC দুটি আধান 20 cm দূরে আছে। এদের মধ্যে বল কত N? (k = 9×10⁹ N m² C⁻²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.45 N"},{"key":"b","text":"0.18 N"},{"key":"c","text":"0.9 N"},{"key":"d","text":"1.8 N"}]$j$::jsonb, 'engine:SP.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 10, 2) and not exists (select 1 from questions x where x.body = $j$2 μC ও 2 μC দুটি আধান 20 cm দূরে আছে। এদের মধ্যে বল কত N? (k = 9×10⁹ N m² C⁻²)$j$ and x.source_note = 'engine:SP.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$F = kq₁q₂/r² = 9×10⁹ × 2×10⁻⁶ × 2×10⁻⁶/(0.2)²।
≈ 0.9 N।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** দূরত্বের বর্গ।
- **ঘ:** A common slip value — recheck each step.

> দূরত্ব দ্বিগুণ হলে বল এক-চতুর্থাংশ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 μC ও 4 μC দুটি আধান 20 cm দূরে আছে। এদের মধ্যে বল কত N? (k = 9×10⁹ N m² C⁻²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.7 N"},{"key":"b","text":"1.35 N"},{"key":"c","text":"0.54 N"},{"key":"d","text":"5.4 N"}]$j$::jsonb, 'engine:SP.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 10, 2) and not exists (select 1 from questions x where x.body = $j$3 μC ও 4 μC দুটি আধান 20 cm দূরে আছে। এদের মধ্যে বল কত N? (k = 9×10⁹ N m² C⁻²)$j$ and x.source_note = 'engine:SP.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F = kq₁q₂/r² = 9×10⁹ × 3×10⁻⁶ × 4×10⁻⁶/(0.2)²।
≈ 2.7 N।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** দূরত্বের বর্গ।
- **ঘ:** A common slip value — recheck each step.

> দূরত্ব দ্বিগুণ হলে বল এক-চতুর্থাংশ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 μC ও 4 μC দুটি আধান 20 cm দূরে আছে। এদের মধ্যে বল কত N? (k = 9×10⁹ N m² C⁻²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.45 N"},{"key":"b","text":"1.8 N"},{"key":"c","text":"0.18 N"},{"key":"d","text":"0.9 N"}]$j$::jsonb, 'engine:SP.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 10, 2) and not exists (select 1 from questions x where x.body = $j$1 μC ও 4 μC দুটি আধান 20 cm দূরে আছে। এদের মধ্যে বল কত N? (k = 9×10⁹ N m² C⁻²)$j$ and x.source_note = 'engine:SP.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F = kq₁q₂/r² = 9×10⁹ × 1×10⁻⁶ × 4×10⁻⁶/(0.2)²।
≈ 0.9 N।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **গ:** দূরত্বের বর্গ।

> দূরত্ব দ্বিগুণ হলে বল এক-চতুর্থাংশ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 μC ও 5 μC দুটি আধান 10 cm দূরে আছে। এদের মধ্যে বল কত N? (k = 9×10⁹ N m² C⁻²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"13.5 N"},{"key":"b","text":"1.35 N"},{"key":"c","text":"6.75 N"},{"key":"d","text":"27 N"}]$j$::jsonb, 'engine:SP.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 10, 2) and not exists (select 1 from questions x where x.body = $j$3 μC ও 5 μC দুটি আধান 10 cm দূরে আছে। এদের মধ্যে বল কত N? (k = 9×10⁹ N m² C⁻²)$j$ and x.source_note = 'engine:SP.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F = kq₁q₂/r² = 9×10⁹ × 3×10⁻⁶ × 5×10⁻⁶/(0.1)²।
≈ 13.5 N।

অন্যগুলো কেন নয়:
- **খ:** দূরত্বের বর্গ।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> দূরত্ব দ্বিগুণ হলে বল এক-চতুর্থাংশ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 μC ও 2 μC দুটি আধান 10 cm দূরে আছে। এদের মধ্যে বল কত N? (k = 9×10⁹ N m² C⁻²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.8 N"},{"key":"b","text":"0.18 N"},{"key":"c","text":"3.6 N"},{"key":"d","text":"0.9 N"}]$j$::jsonb, 'engine:SP.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 10, 2) and not exists (select 1 from questions x where x.body = $j$1 μC ও 2 μC দুটি আধান 10 cm দূরে আছে। এদের মধ্যে বল কত N? (k = 9×10⁹ N m² C⁻²)$j$ and x.source_note = 'engine:SP.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F = kq₁q₂/r² = 9×10⁹ × 1×10⁻⁶ × 2×10⁻⁶/(0.1)²।
≈ 1.8 N।

অন্যগুলো কেন নয়:
- **খ:** দূরত্বের বর্গ।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> দূরত্ব দ্বিগুণ হলে বল এক-চতুর্থাংশ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 μC ও 2 μC দুটি আধান 20 cm দূরে আছে। এদের মধ্যে বল কত N? (k = 9×10⁹ N m² C⁻²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.67 N"},{"key":"b","text":"0.27 N"},{"key":"c","text":"2.7 N"},{"key":"d","text":"1.35 N"}]$j$::jsonb, 'engine:SP.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 10, 2) and not exists (select 1 from questions x where x.body = $j$3 μC ও 2 μC দুটি আধান 20 cm দূরে আছে। এদের মধ্যে বল কত N? (k = 9×10⁹ N m² C⁻²)$j$ and x.source_note = 'engine:SP.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F = kq₁q₂/r² = 9×10⁹ × 3×10⁻⁶ × 2×10⁻⁶/(0.2)²।
≈ 1.35 N।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** দূরত্বের বর্গ।
- **গ:** A common slip value — recheck each step.

> দূরত্ব দ্বিগুণ হলে বল এক-চতুর্থাংশ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 μC ও 5 μC দুটি আধান 10 cm দূরে আছে। এদের মধ্যে বল কত N? (k = 9×10⁹ N m² C⁻²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4.5 N"},{"key":"b","text":"2.25 N"},{"key":"c","text":"9 N"},{"key":"d","text":"0.45 N"}]$j$::jsonb, 'engine:SP.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 10, 2) and not exists (select 1 from questions x where x.body = $j$1 μC ও 5 μC দুটি আধান 10 cm দূরে আছে। এদের মধ্যে বল কত N? (k = 9×10⁹ N m² C⁻²)$j$ and x.source_note = 'engine:SP.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F = kq₁q₂/r² = 9×10⁹ × 1×10⁻⁶ × 5×10⁻⁶/(0.1)²।
≈ 4.5 N।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** দূরত্বের বর্গ।

> দূরত্ব দ্বিগুণ হলে বল এক-চতুর্থাংশ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 μC ও 2 μC দুটি আধান 30 cm দূরে আছে। এদের মধ্যে বল কত N? (k = 9×10⁹ N m² C⁻²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.2 N"},{"key":"b","text":"0.18 N"},{"key":"c","text":"0.6 N"},{"key":"d","text":"0.3 N"}]$j$::jsonb, 'engine:SP.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 10, 2) and not exists (select 1 from questions x where x.body = $j$3 μC ও 2 μC দুটি আধান 30 cm দূরে আছে। এদের মধ্যে বল কত N? (k = 9×10⁹ N m² C⁻²)$j$ and x.source_note = 'engine:SP.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$F = kq₁q₂/r² = 9×10⁹ × 3×10⁻⁶ × 2×10⁻⁶/(0.3)²।
≈ 0.6 N।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** দূরত্বের বর্গ।
- **ঘ:** A common slip value — recheck each step.

> দূরত্ব দ্বিগুণ হলে বল এক-চতুর্থাংশ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 μC ও 5 μC দুটি আধান 20 cm দূরে আছে। এদের মধ্যে বল কত N? (k = 9×10⁹ N m² C⁻²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.25 N"},{"key":"b","text":"1.12 N"},{"key":"c","text":"0.45 N"},{"key":"d","text":"4.5 N"}]$j$::jsonb, 'engine:SP.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 10, 2) and not exists (select 1 from questions x where x.body = $j$2 μC ও 5 μC দুটি আধান 20 cm দূরে আছে। এদের মধ্যে বল কত N? (k = 9×10⁹ N m² C⁻²)$j$ and x.source_note = 'engine:SP.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F = kq₁q₂/r² = 9×10⁹ × 2×10⁻⁶ × 5×10⁻⁶/(0.2)²।
≈ 2.25 N।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** দূরত্বের বর্গ।
- **ঘ:** A common slip value — recheck each step.

> দূরত্ব দ্বিগুণ হলে বল এক-চতুর্থাংশ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.10.3.t001', pg_temp.tid('ssc_phy', 10, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"SP.10.3.t001","topic":3,"level":2,"vars":{"F":{"set":[0.02,0.05,0.1]},"q":{"set":[2,5,10]}},"variants":[{"stems":["কোনো বিন্দুতে {q} μC আধান {F} N বল অনুভব করে। ঐ বিন্দুতে তড়িৎ প্রাবল্য কত N/C?"],"answer":"F/(q*1e-6)","format":"r0","positive":true,"distractors":[{"expr":"F*q*1e-6","why":"E = F/q।"},{"expr":"F/q","why":"μC → C।"},{"expr":"q*1e-6/F","why":"উল্টে গেছে।"}],"solution":["E = F/q = {F}/({q}×10⁻⁶)।","= {=F/(q*1e-6)|r0} N/C।"],"unit":"N/C"}],"concept":["প্রাবল্য = একক ধনাত্মক আধানের উপর বল।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো বিন্দুতে 10 μC আধান 0.1 N বল অনুভব করে। ঐ বিন্দুতে তড়িৎ প্রাবল্য কত N/C?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20000 N/C"},{"key":"b","text":"10001 N/C"},{"key":"c","text":"5000 N/C"},{"key":"d","text":"10000 N/C"}]$j$::jsonb, 'engine:SP.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 10, 3) and not exists (select 1 from questions x where x.body = $j$কোনো বিন্দুতে 10 μC আধান 0.1 N বল অনুভব করে। ঐ বিন্দুতে তড়িৎ প্রাবল্য কত N/C?$j$ and x.source_note = 'engine:SP.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E = F/q = 0.1/(10×10⁻⁶)।
= 10000 N/C।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> প্রাবল্য = একক ধনাত্মক আধানের উপর বল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো বিন্দুতে 2 μC আধান 0.02 N বল অনুভব করে। ঐ বিন্দুতে তড়িৎ প্রাবল্য কত N/C?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20000 N/C"},{"key":"b","text":"5000 N/C"},{"key":"c","text":"10001 N/C"},{"key":"d","text":"10000 N/C"}]$j$::jsonb, 'engine:SP.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 10, 3) and not exists (select 1 from questions x where x.body = $j$কোনো বিন্দুতে 2 μC আধান 0.02 N বল অনুভব করে। ঐ বিন্দুতে তড়িৎ প্রাবল্য কত N/C?$j$ and x.source_note = 'engine:SP.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E = F/q = 0.02/(2×10⁻⁶)।
= 10000 N/C।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> প্রাবল্য = একক ধনাত্মক আধানের উপর বল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো বিন্দুতে 10 μC আধান 0.05 N বল অনুভব করে। ঐ বিন্দুতে তড়িৎ প্রাবল্য কত N/C?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5001 N/C"},{"key":"b","text":"5000 N/C"},{"key":"c","text":"2500 N/C"},{"key":"d","text":"10000 N/C"}]$j$::jsonb, 'engine:SP.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 10, 3) and not exists (select 1 from questions x where x.body = $j$কোনো বিন্দুতে 10 μC আধান 0.05 N বল অনুভব করে। ঐ বিন্দুতে তড়িৎ প্রাবল্য কত N/C?$j$ and x.source_note = 'engine:SP.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E = F/q = 0.05/(10×10⁻⁶)।
= 5000 N/C।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> প্রাবল্য = একক ধনাত্মক আধানের উপর বল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো বিন্দুতে 2 μC আধান 0.1 N বল অনুভব করে। ঐ বিন্দুতে তড়িৎ প্রাবল্য কত N/C?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50001 N/C"},{"key":"b","text":"100000 N/C"},{"key":"c","text":"25000 N/C"},{"key":"d","text":"50000 N/C"}]$j$::jsonb, 'engine:SP.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 10, 3) and not exists (select 1 from questions x where x.body = $j$কোনো বিন্দুতে 2 μC আধান 0.1 N বল অনুভব করে। ঐ বিন্দুতে তড়িৎ প্রাবল্য কত N/C?$j$ and x.source_note = 'engine:SP.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E = F/q = 0.1/(2×10⁻⁶)।
= 50000 N/C।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> প্রাবল্য = একক ধনাত্মক আধানের উপর বল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো বিন্দুতে 5 μC আধান 0.05 N বল অনুভব করে। ঐ বিন্দুতে তড়িৎ প্রাবল্য কত N/C?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5000 N/C"},{"key":"b","text":"10001 N/C"},{"key":"c","text":"10000 N/C"},{"key":"d","text":"20000 N/C"}]$j$::jsonb, 'engine:SP.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 10, 3) and not exists (select 1 from questions x where x.body = $j$কোনো বিন্দুতে 5 μC আধান 0.05 N বল অনুভব করে। ঐ বিন্দুতে তড়িৎ প্রাবল্য কত N/C?$j$ and x.source_note = 'engine:SP.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E = F/q = 0.05/(5×10⁻⁶)।
= 10000 N/C।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> প্রাবল্য = একক ধনাত্মক আধানের উপর বল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো বিন্দুতে 5 μC আধান 0.1 N বল অনুভব করে। ঐ বিন্দুতে তড়িৎ প্রাবল্য কত N/C?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20001 N/C"},{"key":"b","text":"40000 N/C"},{"key":"c","text":"20000 N/C"},{"key":"d","text":"10000 N/C"}]$j$::jsonb, 'engine:SP.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 10, 3) and not exists (select 1 from questions x where x.body = $j$কোনো বিন্দুতে 5 μC আধান 0.1 N বল অনুভব করে। ঐ বিন্দুতে তড়িৎ প্রাবল্য কত N/C?$j$ and x.source_note = 'engine:SP.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E = F/q = 0.1/(5×10⁻⁶)।
= 20000 N/C।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> প্রাবল্য = একক ধনাত্মক আধানের উপর বল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো বিন্দুতে 5 μC আধান 0.02 N বল অনুভব করে। ঐ বিন্দুতে তড়িৎ প্রাবল্য কত N/C?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2000 N/C"},{"key":"b","text":"8000 N/C"},{"key":"c","text":"4001 N/C"},{"key":"d","text":"4000 N/C"}]$j$::jsonb, 'engine:SP.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 10, 3) and not exists (select 1 from questions x where x.body = $j$কোনো বিন্দুতে 5 μC আধান 0.02 N বল অনুভব করে। ঐ বিন্দুতে তড়িৎ প্রাবল্য কত N/C?$j$ and x.source_note = 'engine:SP.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E = F/q = 0.02/(5×10⁻⁶)।
= 4000 N/C।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> প্রাবল্য = একক ধনাত্মক আধানের উপর বল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো বিন্দুতে 10 μC আধান 0.05 N বল অনুভব করে। ঐ বিন্দুতে তড়িৎ প্রাবল্য কত N/C?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5000 N/C"},{"key":"b","text":"2500 N/C"},{"key":"c","text":"10000 N/C"},{"key":"d","text":"5001 N/C"}]$j$::jsonb, 'engine:SP.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 10, 3) and not exists (select 1 from questions x where x.body = $j$কোনো বিন্দুতে 10 μC আধান 0.05 N বল অনুভব করে। ঐ বিন্দুতে তড়িৎ প্রাবল্য কত N/C?$j$ and x.source_note = 'engine:SP.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E = F/q = 0.05/(10×10⁻⁶)।
= 5000 N/C।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> প্রাবল্য = একক ধনাত্মক আধানের উপর বল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো বিন্দুতে 2 μC আধান 0.02 N বল অনুভব করে। ঐ বিন্দুতে তড়িৎ প্রাবল্য কত N/C?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10001 N/C"},{"key":"b","text":"5000 N/C"},{"key":"c","text":"20000 N/C"},{"key":"d","text":"10000 N/C"}]$j$::jsonb, 'engine:SP.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 10, 3) and not exists (select 1 from questions x where x.body = $j$কোনো বিন্দুতে 2 μC আধান 0.02 N বল অনুভব করে। ঐ বিন্দুতে তড়িৎ প্রাবল্য কত N/C?$j$ and x.source_note = 'engine:SP.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E = F/q = 0.02/(2×10⁻⁶)।
= 10000 N/C।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> প্রাবল্য = একক ধনাত্মক আধানের উপর বল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো বিন্দুতে 5 μC আধান 0.1 N বল অনুভব করে। ঐ বিন্দুতে তড়িৎ প্রাবল্য কত N/C?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20000 N/C"},{"key":"b","text":"20001 N/C"},{"key":"c","text":"40000 N/C"},{"key":"d","text":"10000 N/C"}]$j$::jsonb, 'engine:SP.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 10, 3) and not exists (select 1 from questions x where x.body = $j$কোনো বিন্দুতে 5 μC আধান 0.1 N বল অনুভব করে। ঐ বিন্দুতে তড়িৎ প্রাবল্য কত N/C?$j$ and x.source_note = 'engine:SP.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E = F/q = 0.1/(5×10⁻⁶)।
= 20000 N/C।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> প্রাবল্য = একক ধনাত্মক আধানের উপর বল।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.10.1.q001', pg_temp.tid('ssc_phy', 10, 1), 'theory', 1, 'board', 'bn', $j${"kind":"theory","id":"SP.10.1.q001","topic":1,"level":1,"stems":["কাচদণ্ডকে রেশমি কাপড় দিয়ে ঘষলে কাচদণ্ডে কোন আধান আসে?"],"options":["ধনাত্মক","ঋণাত্মক","কোনো আধান আসে না","উভয় আধান সমান"],"answer":0,"why_wrong":{"1":"ইলেকট্রন কাচ থেকে রেশমে যায়।","2":"ঘর্ষণে আধান স্থানান্তরিত হয়।","3":"একটিতে ঘাটতি, অন্যটিতে আধিক্য হয়।"},"explanation":["কাচ ইলেকট্রন হারায় → ধনাত্মক; রেশম পায় → ঋণাত্মক।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কাচদণ্ডকে রেশমি কাপড় দিয়ে ঘষলে কাচদণ্ডে কোন আধান আসে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"উভয় আধান সমান"},{"key":"b","text":"ধনাত্মক"},{"key":"c","text":"কোনো আধান আসে না"},{"key":"d","text":"ঋণাত্মক"}]$j$::jsonb, 'engine:SP.10.1.q001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 10, 1) and not exists (select 1 from questions x where x.body = $j$কাচদণ্ডকে রেশমি কাপড় দিয়ে ঘষলে কাচদণ্ডে কোন আধান আসে?$j$ and x.source_note = 'engine:SP.10.1.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$কাচ ইলেকট্রন হারায় → ধনাত্মক; রেশম পায় → ঋণাত্মক।

অন্যগুলো কেন নয়:
- **ক:** একটিতে ঘাটতি, অন্যটিতে আধিক্য হয়।
- **গ:** ঘর্ষণে আধান স্থানান্তরিত হয়।
- **ঘ:** ইলেকট্রন কাচ থেকে রেশমে যায়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.10.4.q001', pg_temp.tid('ssc_phy', 10, 4), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"SP.10.4.q001","topic":4,"level":2,"stems":["বজ্রপাত থেকে উঁচু ভবন রক্ষা করতে কী ব্যবহার করা হয়?"],"options":["বজ্র নিরোধক দণ্ড (তামার দণ্ড ভূমিতে সংযুক্ত)","কাচের আবরণ","প্লাস্টিকের ছাউনি","লোহার জানালা"],"answer":0,"why_wrong":{"1":"কাচ অন্তরক, আধান সরাতে পারে না।","2":"প্লাস্টিক অন্তরক।","3":"ভূমিতে সংযোগ না থাকলে কাজ করবে না।"},"explanation":["সূচালো পরিবাহী দণ্ড আধান নিরাপদে মাটিতে পাঠায়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বজ্রপাত থেকে উঁচু ভবন রক্ষা করতে কী ব্যবহার করা হয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"লোহার জানালা"},{"key":"b","text":"বজ্র নিরোধক দণ্ড (তামার দণ্ড ভূমিতে সংযুক্ত)"},{"key":"c","text":"প্লাস্টিকের ছাউনি"},{"key":"d","text":"কাচের আবরণ"}]$j$::jsonb, 'engine:SP.10.4.q001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 10, 4) and not exists (select 1 from questions x where x.body = $j$বজ্রপাত থেকে উঁচু ভবন রক্ষা করতে কী ব্যবহার করা হয়?$j$ and x.source_note = 'engine:SP.10.4.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সূচালো পরিবাহী দণ্ড আধান নিরাপদে মাটিতে পাঠায়।

অন্যগুলো কেন নয়:
- **ক:** ভূমিতে সংযোগ না থাকলে কাজ করবে না।
- **গ:** প্লাস্টিক অন্তরক।
- **ঘ:** কাচ অন্তরক, আধান সরাতে পারে না।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.11.1.t001', pg_temp.tid('ssc_phy', 11, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"SP.11.1.t001","topic":1,"level":2,"vars":{"V":{"set":[6,12,220]},"R":{"set":[2,4,10,55]}},"variants":[{"stems":["{R} Ω রোধের দুই প্রান্তে {V} V বিভব পার্থক্য দিলে প্রবাহ কত A?"],"answer":"V/R","format":"r2","positive":true,"distractors":[{"expr":"V*R","why":"I = V/R।"},{"expr":"R/V","why":"উল্টে গেছে।"},{"expr":"V/R/2","why":"ওহমের সূত্র সরাসরি।"}],"solution":["I = V/R = {V}/{R}।","= {=V/R|r2} A।"],"unit":"A"}],"concept":["ওহমের সূত্র: তাপমাত্রা স্থির থাকলে V ∝ I।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 Ω রোধের দুই প্রান্তে 6 V বিভব পার্থক্য দিলে প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.33 A"},{"key":"b","text":"3 A"},{"key":"c","text":"1.5 A"},{"key":"d","text":"12 A"}]$j$::jsonb, 'engine:SP.11.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 11, 1) and not exists (select 1 from questions x where x.body = $j$2 Ω রোধের দুই প্রান্তে 6 V বিভব পার্থক্য দিলে প্রবাহ কত A?$j$ and x.source_note = 'engine:SP.11.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$I = V/R = 6/2।
= 3 A।

অন্যগুলো কেন নয়:
- **ক:** উল্টে গেছে।
- **গ:** ওহমের সূত্র সরাসরি।
- **ঘ:** I = V/R।

> ওহমের সূত্র: তাপমাত্রা স্থির থাকলে V ∝ I।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 Ω রোধের দুই প্রান্তে 12 V বিভব পার্থক্য দিলে প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"48 A"},{"key":"b","text":"0.33 A"},{"key":"c","text":"3 A"},{"key":"d","text":"1.5 A"}]$j$::jsonb, 'engine:SP.11.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 11, 1) and not exists (select 1 from questions x where x.body = $j$4 Ω রোধের দুই প্রান্তে 12 V বিভব পার্থক্য দিলে প্রবাহ কত A?$j$ and x.source_note = 'engine:SP.11.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$I = V/R = 12/4।
= 3 A।

অন্যগুলো কেন নয়:
- **ক:** I = V/R।
- **খ:** উল্টে গেছে।
- **ঘ:** ওহমের সূত্র সরাসরি।

> ওহমের সূত্র: তাপমাত্রা স্থির থাকলে V ∝ I।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 Ω রোধের দুই প্রান্তে 220 V বিভব পার্থক্য দিলে প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"55 A"},{"key":"b","text":"440 A"},{"key":"c","text":"110 A"},{"key":"d","text":"0.01 A"}]$j$::jsonb, 'engine:SP.11.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 11, 1) and not exists (select 1 from questions x where x.body = $j$2 Ω রোধের দুই প্রান্তে 220 V বিভব পার্থক্য দিলে প্রবাহ কত A?$j$ and x.source_note = 'engine:SP.11.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$I = V/R = 220/2।
= 110 A।

অন্যগুলো কেন নয়:
- **ক:** ওহমের সূত্র সরাসরি।
- **খ:** I = V/R।
- **ঘ:** উল্টে গেছে।

> ওহমের সূত্র: তাপমাত্রা স্থির থাকলে V ∝ I।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$55 Ω রোধের দুই প্রান্তে 12 V বিভব পার্থক্য দিলে প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.22 A"},{"key":"b","text":"0.11 A"},{"key":"c","text":"660 A"},{"key":"d","text":"4.58 A"}]$j$::jsonb, 'engine:SP.11.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 11, 1) and not exists (select 1 from questions x where x.body = $j$55 Ω রোধের দুই প্রান্তে 12 V বিভব পার্থক্য দিলে প্রবাহ কত A?$j$ and x.source_note = 'engine:SP.11.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$I = V/R = 12/55।
= 0.22 A।

অন্যগুলো কেন নয়:
- **খ:** ওহমের সূত্র সরাসরি।
- **গ:** I = V/R।
- **ঘ:** উল্টে গেছে।

> ওহমের সূত্র: তাপমাত্রা স্থির থাকলে V ∝ I।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$55 Ω রোধের দুই প্রান্তে 220 V বিভব পার্থক্য দিলে প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 A"},{"key":"b","text":"4 A"},{"key":"c","text":"12100 A"},{"key":"d","text":"0.25 A"}]$j$::jsonb, 'engine:SP.11.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 11, 1) and not exists (select 1 from questions x where x.body = $j$55 Ω রোধের দুই প্রান্তে 220 V বিভব পার্থক্য দিলে প্রবাহ কত A?$j$ and x.source_note = 'engine:SP.11.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$I = V/R = 220/55।
= 4 A।

অন্যগুলো কেন নয়:
- **ক:** ওহমের সূত্র সরাসরি।
- **গ:** I = V/R।
- **ঘ:** উল্টে গেছে।

> ওহমের সূত্র: তাপমাত্রা স্থির থাকলে V ∝ I।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 Ω রোধের দুই প্রান্তে 220 V বিভব পার্থক্য দিলে প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.01 A"},{"key":"b","text":"110 A"},{"key":"c","text":"55 A"},{"key":"d","text":"440 A"}]$j$::jsonb, 'engine:SP.11.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 11, 1) and not exists (select 1 from questions x where x.body = $j$2 Ω রোধের দুই প্রান্তে 220 V বিভব পার্থক্য দিলে প্রবাহ কত A?$j$ and x.source_note = 'engine:SP.11.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$I = V/R = 220/2।
= 110 A।

অন্যগুলো কেন নয়:
- **ক:** উল্টে গেছে।
- **গ:** ওহমের সূত্র সরাসরি।
- **ঘ:** I = V/R।

> ওহমের সূত্র: তাপমাত্রা স্থির থাকলে V ∝ I।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 Ω রোধের দুই প্রান্তে 220 V বিভব পার্থক্য দিলে প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.05 A"},{"key":"b","text":"22 A"},{"key":"c","text":"2200 A"},{"key":"d","text":"11 A"}]$j$::jsonb, 'engine:SP.11.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 11, 1) and not exists (select 1 from questions x where x.body = $j$10 Ω রোধের দুই প্রান্তে 220 V বিভব পার্থক্য দিলে প্রবাহ কত A?$j$ and x.source_note = 'engine:SP.11.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$I = V/R = 220/10।
= 22 A।

অন্যগুলো কেন নয়:
- **ক:** উল্টে গেছে।
- **গ:** I = V/R।
- **ঘ:** ওহমের সূত্র সরাসরি।

> ওহমের সূত্র: তাপমাত্রা স্থির থাকলে V ∝ I।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$55 Ω রোধের দুই প্রান্তে 220 V বিভব পার্থক্য দিলে প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12100 A"},{"key":"b","text":"0.25 A"},{"key":"c","text":"2 A"},{"key":"d","text":"4 A"}]$j$::jsonb, 'engine:SP.11.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 11, 1) and not exists (select 1 from questions x where x.body = $j$55 Ω রোধের দুই প্রান্তে 220 V বিভব পার্থক্য দিলে প্রবাহ কত A?$j$ and x.source_note = 'engine:SP.11.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$I = V/R = 220/55।
= 4 A।

অন্যগুলো কেন নয়:
- **ক:** I = V/R।
- **খ:** উল্টে গেছে।
- **গ:** ওহমের সূত্র সরাসরি।

> ওহমের সূত্র: তাপমাত্রা স্থির থাকলে V ∝ I।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 Ω রোধের দুই প্রান্তে 12 V বিভব পার্থক্য দিলে প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"48 A"},{"key":"b","text":"0.33 A"},{"key":"c","text":"1.5 A"},{"key":"d","text":"3 A"}]$j$::jsonb, 'engine:SP.11.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 11, 1) and not exists (select 1 from questions x where x.body = $j$4 Ω রোধের দুই প্রান্তে 12 V বিভব পার্থক্য দিলে প্রবাহ কত A?$j$ and x.source_note = 'engine:SP.11.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$I = V/R = 12/4।
= 3 A।

অন্যগুলো কেন নয়:
- **ক:** I = V/R।
- **খ:** উল্টে গেছে।
- **গ:** ওহমের সূত্র সরাসরি।

> ওহমের সূত্র: তাপমাত্রা স্থির থাকলে V ∝ I।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 Ω রোধের দুই প্রান্তে 220 V বিভব পার্থক্য দিলে প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"55 A"},{"key":"b","text":"880 A"},{"key":"c","text":"0.02 A"},{"key":"d","text":"27.5 A"}]$j$::jsonb, 'engine:SP.11.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 11, 1) and not exists (select 1 from questions x where x.body = $j$4 Ω রোধের দুই প্রান্তে 220 V বিভব পার্থক্য দিলে প্রবাহ কত A?$j$ and x.source_note = 'engine:SP.11.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$I = V/R = 220/4।
= 55 A।

অন্যগুলো কেন নয়:
- **খ:** I = V/R।
- **গ:** উল্টে গেছে।
- **ঘ:** ওহমের সূত্র সরাসরি।

> ওহমের সূত্র: তাপমাত্রা স্থির থাকলে V ∝ I।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.11.2.t001', pg_temp.tid('ssc_phy', 11, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"SP.11.2.t001","topic":2,"level":2,"vars":{"a":{"set":[2,3,4,6]},"b":{"set":[3,6,12]}},"variants":[{"stems":["{a} Ω ও {b} Ω রোধ দুটি সমান্তরালে যুক্ত করলে তুল্য রোধ কত Ω?"],"answer":"a*b/(a + b)","format":"r2","positive":true,"distractors":[{"expr":"a + b","why":"এটা শ্রেণি সংযোগে।"},{"expr":"(a + b)/2","why":"গড় নয়।"},{"expr":"1/a + 1/b","why":"এটা 1/R; উল্টাতে হবে।"}],"solution":["1/R = 1/{a} + 1/{b}।","R = {=a*b/(a + b)|r2} Ω।"],"unit":"Ω"}],"concept":["সমান্তরালে তুল্য রোধ ছোটটির চেয়েও ছোট।"],"constraints":["a != b"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 Ω ও 3 Ω রোধ দুটি সমান্তরালে যুক্ত করলে তুল্য রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.83 Ω"},{"key":"b","text":"1.2 Ω"},{"key":"c","text":"5 Ω"},{"key":"d","text":"2.5 Ω"}]$j$::jsonb, 'engine:SP.11.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 11, 2) and not exists (select 1 from questions x where x.body = $j$2 Ω ও 3 Ω রোধ দুটি সমান্তরালে যুক্ত করলে তুল্য রোধ কত Ω?$j$ and x.source_note = 'engine:SP.11.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$1/R = 1/2 + 1/3।
R = 1.2 Ω।

অন্যগুলো কেন নয়:
- **ক:** এটা 1/R; উল্টাতে হবে।
- **গ:** এটা শ্রেণি সংযোগে।
- **ঘ:** গড় নয়।

> সমান্তরালে তুল্য রোধ ছোটটির চেয়েও ছোট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 Ω ও 3 Ω রোধ দুটি সমান্তরালে যুক্ত করলে তুল্য রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.5 Ω"},{"key":"b","text":"0.83 Ω"},{"key":"c","text":"5 Ω"},{"key":"d","text":"1.2 Ω"}]$j$::jsonb, 'engine:SP.11.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 11, 2) and not exists (select 1 from questions x where x.body = $j$2 Ω ও 3 Ω রোধ দুটি সমান্তরালে যুক্ত করলে তুল্য রোধ কত Ω?$j$ and x.source_note = 'engine:SP.11.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$1/R = 1/2 + 1/3।
R = 1.2 Ω।

অন্যগুলো কেন নয়:
- **ক:** গড় নয়।
- **খ:** এটা 1/R; উল্টাতে হবে।
- **গ:** এটা শ্রেণি সংযোগে।

> সমান্তরালে তুল্য রোধ ছোটটির চেয়েও ছোট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 Ω ও 3 Ω রোধ দুটি সমান্তরালে যুক্ত করলে তুল্য রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.5 Ω"},{"key":"b","text":"9 Ω"},{"key":"c","text":"4.5 Ω"},{"key":"d","text":"2 Ω"}]$j$::jsonb, 'engine:SP.11.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 11, 2) and not exists (select 1 from questions x where x.body = $j$6 Ω ও 3 Ω রোধ দুটি সমান্তরালে যুক্ত করলে তুল্য রোধ কত Ω?$j$ and x.source_note = 'engine:SP.11.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$1/R = 1/6 + 1/3।
R = 2 Ω।

অন্যগুলো কেন নয়:
- **ক:** এটা 1/R; উল্টাতে হবে।
- **খ:** এটা শ্রেণি সংযোগে।
- **গ:** গড় নয়।

> সমান্তরালে তুল্য রোধ ছোটটির চেয়েও ছোট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 Ω ও 6 Ω রোধ দুটি সমান্তরালে যুক্ত করলে তুল্য রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8 Ω"},{"key":"b","text":"4 Ω"},{"key":"c","text":"0.67 Ω"},{"key":"d","text":"1.5 Ω"}]$j$::jsonb, 'engine:SP.11.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 11, 2) and not exists (select 1 from questions x where x.body = $j$2 Ω ও 6 Ω রোধ দুটি সমান্তরালে যুক্ত করলে তুল্য রোধ কত Ω?$j$ and x.source_note = 'engine:SP.11.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$1/R = 1/2 + 1/6।
R = 1.5 Ω।

অন্যগুলো কেন নয়:
- **ক:** এটা শ্রেণি সংযোগে।
- **খ:** গড় নয়।
- **গ:** এটা 1/R; উল্টাতে হবে।

> সমান্তরালে তুল্য রোধ ছোটটির চেয়েও ছোট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 Ω ও 6 Ω রোধ দুটি সমান্তরালে যুক্ত করলে তুল্য রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4.5 Ω"},{"key":"b","text":"0.5 Ω"},{"key":"c","text":"9 Ω"},{"key":"d","text":"2 Ω"}]$j$::jsonb, 'engine:SP.11.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 11, 2) and not exists (select 1 from questions x where x.body = $j$3 Ω ও 6 Ω রোধ দুটি সমান্তরালে যুক্ত করলে তুল্য রোধ কত Ω?$j$ and x.source_note = 'engine:SP.11.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$1/R = 1/3 + 1/6।
R = 2 Ω।

অন্যগুলো কেন নয়:
- **ক:** গড় নয়।
- **খ:** এটা 1/R; উল্টাতে হবে।
- **গ:** এটা শ্রেণি সংযোগে।

> সমান্তরালে তুল্য রোধ ছোটটির চেয়েও ছোট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 Ω ও 12 Ω রোধ দুটি সমান্তরালে যুক্ত করলে তুল্য রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.58 Ω"},{"key":"b","text":"1.71 Ω"},{"key":"c","text":"7 Ω"},{"key":"d","text":"14 Ω"}]$j$::jsonb, 'engine:SP.11.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 11, 2) and not exists (select 1 from questions x where x.body = $j$2 Ω ও 12 Ω রোধ দুটি সমান্তরালে যুক্ত করলে তুল্য রোধ কত Ω?$j$ and x.source_note = 'engine:SP.11.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$1/R = 1/2 + 1/12।
R = 1.71 Ω।

অন্যগুলো কেন নয়:
- **ক:** এটা 1/R; উল্টাতে হবে।
- **গ:** গড় নয়।
- **ঘ:** এটা শ্রেণি সংযোগে।

> সমান্তরালে তুল্য রোধ ছোটটির চেয়েও ছোট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 Ω ও 3 Ω রোধ দুটি সমান্তরালে যুক্ত করলে তুল্য রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.5 Ω"},{"key":"b","text":"1.2 Ω"},{"key":"c","text":"5 Ω"},{"key":"d","text":"0.83 Ω"}]$j$::jsonb, 'engine:SP.11.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 11, 2) and not exists (select 1 from questions x where x.body = $j$2 Ω ও 3 Ω রোধ দুটি সমান্তরালে যুক্ত করলে তুল্য রোধ কত Ω?$j$ and x.source_note = 'engine:SP.11.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$1/R = 1/2 + 1/3।
R = 1.2 Ω।

অন্যগুলো কেন নয়:
- **ক:** গড় নয়।
- **গ:** এটা শ্রেণি সংযোগে।
- **ঘ:** এটা 1/R; উল্টাতে হবে।

> সমান্তরালে তুল্য রোধ ছোটটির চেয়েও ছোট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 Ω ও 12 Ω রোধ দুটি সমান্তরালে যুক্ত করলে তুল্য রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.25 Ω"},{"key":"b","text":"4 Ω"},{"key":"c","text":"18 Ω"},{"key":"d","text":"9 Ω"}]$j$::jsonb, 'engine:SP.11.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 11, 2) and not exists (select 1 from questions x where x.body = $j$6 Ω ও 12 Ω রোধ দুটি সমান্তরালে যুক্ত করলে তুল্য রোধ কত Ω?$j$ and x.source_note = 'engine:SP.11.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$1/R = 1/6 + 1/12।
R = 4 Ω।

অন্যগুলো কেন নয়:
- **ক:** এটা 1/R; উল্টাতে হবে।
- **গ:** এটা শ্রেণি সংযোগে।
- **ঘ:** গড় নয়।

> সমান্তরালে তুল্য রোধ ছোটটির চেয়েও ছোট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 Ω ও 12 Ω রোধ দুটি সমান্তরালে যুক্ত করলে তুল্য রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9 Ω"},{"key":"b","text":"4 Ω"},{"key":"c","text":"18 Ω"},{"key":"d","text":"0.25 Ω"}]$j$::jsonb, 'engine:SP.11.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 11, 2) and not exists (select 1 from questions x where x.body = $j$6 Ω ও 12 Ω রোধ দুটি সমান্তরালে যুক্ত করলে তুল্য রোধ কত Ω?$j$ and x.source_note = 'engine:SP.11.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$1/R = 1/6 + 1/12।
R = 4 Ω।

অন্যগুলো কেন নয়:
- **ক:** গড় নয়।
- **গ:** এটা শ্রেণি সংযোগে।
- **ঘ:** এটা 1/R; উল্টাতে হবে।

> সমান্তরালে তুল্য রোধ ছোটটির চেয়েও ছোট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 Ω ও 6 Ω রোধ দুটি সমান্তরালে যুক্ত করলে তুল্য রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9 Ω"},{"key":"b","text":"0.5 Ω"},{"key":"c","text":"4.5 Ω"},{"key":"d","text":"2 Ω"}]$j$::jsonb, 'engine:SP.11.2.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 11, 2) and not exists (select 1 from questions x where x.body = $j$3 Ω ও 6 Ω রোধ দুটি সমান্তরালে যুক্ত করলে তুল্য রোধ কত Ω?$j$ and x.source_note = 'engine:SP.11.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$1/R = 1/3 + 1/6।
R = 2 Ω।

অন্যগুলো কেন নয়:
- **ক:** এটা শ্রেণি সংযোগে।
- **খ:** এটা 1/R; উল্টাতে হবে।
- **গ:** গড় নয়।

> সমান্তরালে তুল্য রোধ ছোটটির চেয়েও ছোট।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.11.3.t001', pg_temp.tid('ssc_phy', 11, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"SP.11.3.t001","topic":3,"level":2,"vars":{"P":{"set":[40,60,100,1000]},"h":{"set":[4,5,8]},"d":{"set":[30]},"rate":{"set":[6,8,10]}},"variants":[{"stems":["একটি {P} W বাতি প্রতিদিন {h} ঘণ্টা জ্বলে। {d} দিনে বিদ্যুৎ বিল কত টাকা হবে? (প্রতি ইউনিট {rate} টাকা)"],"answer":"P*h*d/1000*rate","format":"r1","positive":true,"distractors":[{"expr":"P*h*d*rate","why":"W → kW (÷1000)।"},{"expr":"P*h*d/1000","why":"এটা ইউনিট, টাকা নয়।"},{"expr":"P*h/1000*rate","why":"দিনের সংখ্যা দিয়ে গুণ।"}],"solution":["ইউনিট = {P} × {h} × {d}/1000 = {=P*h*d/1000|r1} kWh।","বিল = {=P*h*d/1000|r1} × {rate} = {=P*h*d/1000*rate|r1} টাকা।"],"unit":"টাকা"}],"concept":["1 ইউনিট = 1 kWh।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি 60 W বাতি প্রতিদিন 5 ঘণ্টা জ্বলে। 30 দিনে বিদ্যুৎ বিল কত টাকা হবে? (প্রতি ইউনিট 10 টাকা)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3 টাকা"},{"key":"b","text":"9 টাকা"},{"key":"c","text":"90000 টাকা"},{"key":"d","text":"90 টাকা"}]$j$::jsonb, 'engine:SP.11.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 11, 3) and not exists (select 1 from questions x where x.body = $j$একটি 60 W বাতি প্রতিদিন 5 ঘণ্টা জ্বলে। 30 দিনে বিদ্যুৎ বিল কত টাকা হবে? (প্রতি ইউনিট 10 টাকা)$j$ and x.source_note = 'engine:SP.11.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ইউনিট = 60 × 5 × 30/1000 = 9 kWh।
বিল = 9 × 10 = 90 টাকা।

অন্যগুলো কেন নয়:
- **ক:** দিনের সংখ্যা দিয়ে গুণ।
- **খ:** এটা ইউনিট, টাকা নয়।
- **গ:** W → kW (÷1000)।

> 1 ইউনিট = 1 kWh।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি 100 W বাতি প্রতিদিন 8 ঘণ্টা জ্বলে। 30 দিনে বিদ্যুৎ বিল কত টাকা হবে? (প্রতি ইউনিট 8 টাকা)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"192 টাকা"},{"key":"b","text":"6.4 টাকা"},{"key":"c","text":"192000 টাকা"},{"key":"d","text":"24 টাকা"}]$j$::jsonb, 'engine:SP.11.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 11, 3) and not exists (select 1 from questions x where x.body = $j$একটি 100 W বাতি প্রতিদিন 8 ঘণ্টা জ্বলে। 30 দিনে বিদ্যুৎ বিল কত টাকা হবে? (প্রতি ইউনিট 8 টাকা)$j$ and x.source_note = 'engine:SP.11.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ইউনিট = 100 × 8 × 30/1000 = 24 kWh।
বিল = 24 × 8 = 192 টাকা।

অন্যগুলো কেন নয়:
- **খ:** দিনের সংখ্যা দিয়ে গুণ।
- **গ:** W → kW (÷1000)।
- **ঘ:** এটা ইউনিট, টাকা নয়।

> 1 ইউনিট = 1 kWh।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি 1000 W বাতি প্রতিদিন 5 ঘণ্টা জ্বলে। 30 দিনে বিদ্যুৎ বিল কত টাকা হবে? (প্রতি ইউনিট 10 টাকা)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1500000 টাকা"},{"key":"b","text":"150 টাকা"},{"key":"c","text":"1500 টাকা"},{"key":"d","text":"50 টাকা"}]$j$::jsonb, 'engine:SP.11.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 11, 3) and not exists (select 1 from questions x where x.body = $j$একটি 1000 W বাতি প্রতিদিন 5 ঘণ্টা জ্বলে। 30 দিনে বিদ্যুৎ বিল কত টাকা হবে? (প্রতি ইউনিট 10 টাকা)$j$ and x.source_note = 'engine:SP.11.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ইউনিট = 1000 × 5 × 30/1000 = 150 kWh।
বিল = 150 × 10 = 1500 টাকা।

অন্যগুলো কেন নয়:
- **ক:** W → kW (÷1000)।
- **খ:** এটা ইউনিট, টাকা নয়।
- **ঘ:** দিনের সংখ্যা দিয়ে গুণ।

> 1 ইউনিট = 1 kWh।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি 40 W বাতি প্রতিদিন 4 ঘণ্টা জ্বলে। 30 দিনে বিদ্যুৎ বিল কত টাকা হবে? (প্রতি ইউনিট 10 টাকা)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.6 টাকা"},{"key":"b","text":"48000 টাকা"},{"key":"c","text":"48 টাকা"},{"key":"d","text":"4.8 টাকা"}]$j$::jsonb, 'engine:SP.11.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 11, 3) and not exists (select 1 from questions x where x.body = $j$একটি 40 W বাতি প্রতিদিন 4 ঘণ্টা জ্বলে। 30 দিনে বিদ্যুৎ বিল কত টাকা হবে? (প্রতি ইউনিট 10 টাকা)$j$ and x.source_note = 'engine:SP.11.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ইউনিট = 40 × 4 × 30/1000 = 4.8 kWh।
বিল = 4.8 × 10 = 48 টাকা।

অন্যগুলো কেন নয়:
- **ক:** দিনের সংখ্যা দিয়ে গুণ।
- **খ:** W → kW (÷1000)।
- **ঘ:** এটা ইউনিট, টাকা নয়।

> 1 ইউনিট = 1 kWh।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি 60 W বাতি প্রতিদিন 8 ঘণ্টা জ্বলে। 30 দিনে বিদ্যুৎ বিল কত টাকা হবে? (প্রতি ইউনিট 10 টাকা)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4.8 টাকা"},{"key":"b","text":"14.4 টাকা"},{"key":"c","text":"144000 টাকা"},{"key":"d","text":"144 টাকা"}]$j$::jsonb, 'engine:SP.11.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 11, 3) and not exists (select 1 from questions x where x.body = $j$একটি 60 W বাতি প্রতিদিন 8 ঘণ্টা জ্বলে। 30 দিনে বিদ্যুৎ বিল কত টাকা হবে? (প্রতি ইউনিট 10 টাকা)$j$ and x.source_note = 'engine:SP.11.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ইউনিট = 60 × 8 × 30/1000 = 14.4 kWh।
বিল = 14.4 × 10 = 144 টাকা।

অন্যগুলো কেন নয়:
- **ক:** দিনের সংখ্যা দিয়ে গুণ।
- **খ:** এটা ইউনিট, টাকা নয়।
- **গ:** W → kW (÷1000)।

> 1 ইউনিট = 1 kWh।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি 100 W বাতি প্রতিদিন 5 ঘণ্টা জ্বলে। 30 দিনে বিদ্যুৎ বিল কত টাকা হবে? (প্রতি ইউনিট 10 টাকা)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"15 টাকা"},{"key":"b","text":"150 টাকা"},{"key":"c","text":"5 টাকা"},{"key":"d","text":"150000 টাকা"}]$j$::jsonb, 'engine:SP.11.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 11, 3) and not exists (select 1 from questions x where x.body = $j$একটি 100 W বাতি প্রতিদিন 5 ঘণ্টা জ্বলে। 30 দিনে বিদ্যুৎ বিল কত টাকা হবে? (প্রতি ইউনিট 10 টাকা)$j$ and x.source_note = 'engine:SP.11.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ইউনিট = 100 × 5 × 30/1000 = 15 kWh।
বিল = 15 × 10 = 150 টাকা।

অন্যগুলো কেন নয়:
- **ক:** এটা ইউনিট, টাকা নয়।
- **গ:** দিনের সংখ্যা দিয়ে গুণ।
- **ঘ:** W → kW (÷1000)।

> 1 ইউনিট = 1 kWh।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি 1000 W বাতি প্রতিদিন 5 ঘণ্টা জ্বলে। 30 দিনে বিদ্যুৎ বিল কত টাকা হবে? (প্রতি ইউনিট 10 টাকা)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1500 টাকা"},{"key":"b","text":"50 টাকা"},{"key":"c","text":"150 টাকা"},{"key":"d","text":"1500000 টাকা"}]$j$::jsonb, 'engine:SP.11.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 11, 3) and not exists (select 1 from questions x where x.body = $j$একটি 1000 W বাতি প্রতিদিন 5 ঘণ্টা জ্বলে। 30 দিনে বিদ্যুৎ বিল কত টাকা হবে? (প্রতি ইউনিট 10 টাকা)$j$ and x.source_note = 'engine:SP.11.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ইউনিট = 1000 × 5 × 30/1000 = 150 kWh।
বিল = 150 × 10 = 1500 টাকা।

অন্যগুলো কেন নয়:
- **খ:** দিনের সংখ্যা দিয়ে গুণ।
- **গ:** এটা ইউনিট, টাকা নয়।
- **ঘ:** W → kW (÷1000)।

> 1 ইউনিট = 1 kWh।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি 40 W বাতি প্রতিদিন 8 ঘণ্টা জ্বলে। 30 দিনে বিদ্যুৎ বিল কত টাকা হবে? (প্রতি ইউনিট 10 টাকা)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"96000 টাকা"},{"key":"b","text":"9.6 টাকা"},{"key":"c","text":"96 টাকা"},{"key":"d","text":"3.2 টাকা"}]$j$::jsonb, 'engine:SP.11.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 11, 3) and not exists (select 1 from questions x where x.body = $j$একটি 40 W বাতি প্রতিদিন 8 ঘণ্টা জ্বলে। 30 দিনে বিদ্যুৎ বিল কত টাকা হবে? (প্রতি ইউনিট 10 টাকা)$j$ and x.source_note = 'engine:SP.11.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ইউনিট = 40 × 8 × 30/1000 = 9.6 kWh।
বিল = 9.6 × 10 = 96 টাকা।

অন্যগুলো কেন নয়:
- **ক:** W → kW (÷1000)।
- **খ:** এটা ইউনিট, টাকা নয়।
- **ঘ:** দিনের সংখ্যা দিয়ে গুণ।

> 1 ইউনিট = 1 kWh।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি 1000 W বাতি প্রতিদিন 4 ঘণ্টা জ্বলে। 30 দিনে বিদ্যুৎ বিল কত টাকা হবে? (প্রতি ইউনিট 10 টাকা)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"120 টাকা"},{"key":"b","text":"40 টাকা"},{"key":"c","text":"1200 টাকা"},{"key":"d","text":"1200000 টাকা"}]$j$::jsonb, 'engine:SP.11.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 11, 3) and not exists (select 1 from questions x where x.body = $j$একটি 1000 W বাতি প্রতিদিন 4 ঘণ্টা জ্বলে। 30 দিনে বিদ্যুৎ বিল কত টাকা হবে? (প্রতি ইউনিট 10 টাকা)$j$ and x.source_note = 'engine:SP.11.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ইউনিট = 1000 × 4 × 30/1000 = 120 kWh।
বিল = 120 × 10 = 1200 টাকা।

অন্যগুলো কেন নয়:
- **ক:** এটা ইউনিট, টাকা নয়।
- **খ:** দিনের সংখ্যা দিয়ে গুণ।
- **ঘ:** W → kW (÷1000)।

> 1 ইউনিট = 1 kWh।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি 60 W বাতি প্রতিদিন 4 ঘণ্টা জ্বলে। 30 দিনে বিদ্যুৎ বিল কত টাকা হবে? (প্রতি ইউনিট 8 টাকা)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"57.6 টাকা"},{"key":"b","text":"1.9 টাকা"},{"key":"c","text":"57600 টাকা"},{"key":"d","text":"7.2 টাকা"}]$j$::jsonb, 'engine:SP.11.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 11, 3) and not exists (select 1 from questions x where x.body = $j$একটি 60 W বাতি প্রতিদিন 4 ঘণ্টা জ্বলে। 30 দিনে বিদ্যুৎ বিল কত টাকা হবে? (প্রতি ইউনিট 8 টাকা)$j$ and x.source_note = 'engine:SP.11.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ইউনিট = 60 × 4 × 30/1000 = 7.2 kWh।
বিল = 7.2 × 8 = 57.6 টাকা।

অন্যগুলো কেন নয়:
- **খ:** দিনের সংখ্যা দিয়ে গুণ।
- **গ:** W → kW (÷1000)।
- **ঘ:** এটা ইউনিট, টাকা নয়।

> 1 ইউনিট = 1 kWh।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.11.3.t002', pg_temp.tid('ssc_phy', 11, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"SP.11.3.t002","topic":3,"level":2,"vars":{"V":{"set":[220]},"P":{"set":[40,60,100,1100]}},"variants":[{"stems":["{V} V−{P} W একটি যন্ত্র কত A প্রবাহ টানে?"],"answer":"P/V","format":"r2","positive":true,"distractors":[{"expr":"V/P","why":"I = P/V।"},{"expr":"P*V","why":"ভাগ করতে হবে।"},{"expr":"V*V/P","why":"এটা রোধ।"}],"solution":["I = P/V = {P}/{V}।","≈ {=P/V|r2} A।"],"unit":"A"}],"concept":["ফিউজের মান প্রবাহের একটু বেশি রাখা হয়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$220 V−1100 W একটি যন্ত্র কত A প্রবাহ টানে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"242000 A"},{"key":"b","text":"0.2 A"},{"key":"c","text":"44 A"},{"key":"d","text":"5 A"}]$j$::jsonb, 'engine:SP.11.3.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 11, 3) and not exists (select 1 from questions x where x.body = $j$220 V−1100 W একটি যন্ত্র কত A প্রবাহ টানে?$j$ and x.source_note = 'engine:SP.11.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$I = P/V = 1100/220।
≈ 5 A।

অন্যগুলো কেন নয়:
- **ক:** ভাগ করতে হবে।
- **খ:** I = P/V।
- **গ:** এটা রোধ।

> ফিউজের মান প্রবাহের একটু বেশি রাখা হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$220 V−100 W একটি যন্ত্র কত A প্রবাহ টানে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.2 A"},{"key":"b","text":"22000 A"},{"key":"c","text":"484 A"},{"key":"d","text":"0.45 A"}]$j$::jsonb, 'engine:SP.11.3.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 11, 3) and not exists (select 1 from questions x where x.body = $j$220 V−100 W একটি যন্ত্র কত A প্রবাহ টানে?$j$ and x.source_note = 'engine:SP.11.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$I = P/V = 100/220।
≈ 0.45 A।

অন্যগুলো কেন নয়:
- **ক:** I = P/V।
- **খ:** ভাগ করতে হবে।
- **গ:** এটা রোধ।

> ফিউজের মান প্রবাহের একটু বেশি রাখা হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$220 V−1100 W একটি যন্ত্র কত A প্রবাহ টানে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"44 A"},{"key":"b","text":"5 A"},{"key":"c","text":"0.2 A"},{"key":"d","text":"242000 A"}]$j$::jsonb, 'engine:SP.11.3.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 11, 3) and not exists (select 1 from questions x where x.body = $j$220 V−1100 W একটি যন্ত্র কত A প্রবাহ টানে?$j$ and x.source_note = 'engine:SP.11.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$I = P/V = 1100/220।
≈ 5 A।

অন্যগুলো কেন নয়:
- **ক:** এটা রোধ।
- **গ:** I = P/V।
- **ঘ:** ভাগ করতে হবে।

> ফিউজের মান প্রবাহের একটু বেশি রাখা হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$220 V−40 W একটি যন্ত্র কত A প্রবাহ টানে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.18 A"},{"key":"b","text":"8800 A"},{"key":"c","text":"5.5 A"},{"key":"d","text":"1210 A"}]$j$::jsonb, 'engine:SP.11.3.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 11, 3) and not exists (select 1 from questions x where x.body = $j$220 V−40 W একটি যন্ত্র কত A প্রবাহ টানে?$j$ and x.source_note = 'engine:SP.11.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$I = P/V = 40/220।
≈ 0.18 A।

অন্যগুলো কেন নয়:
- **খ:** ভাগ করতে হবে।
- **গ:** I = P/V।
- **ঘ:** এটা রোধ।

> ফিউজের মান প্রবাহের একটু বেশি রাখা হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$220 V−60 W একটি যন্ত্র কত A প্রবাহ টানে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3.67 A"},{"key":"b","text":"806.67 A"},{"key":"c","text":"0.27 A"},{"key":"d","text":"13200 A"}]$j$::jsonb, 'engine:SP.11.3.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 11, 3) and not exists (select 1 from questions x where x.body = $j$220 V−60 W একটি যন্ত্র কত A প্রবাহ টানে?$j$ and x.source_note = 'engine:SP.11.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$I = P/V = 60/220।
≈ 0.27 A।

অন্যগুলো কেন নয়:
- **ক:** I = P/V।
- **খ:** এটা রোধ।
- **ঘ:** ভাগ করতে হবে।

> ফিউজের মান প্রবাহের একটু বেশি রাখা হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$220 V−40 W একটি যন্ত্র কত A প্রবাহ টানে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8800 A"},{"key":"b","text":"0.18 A"},{"key":"c","text":"1210 A"},{"key":"d","text":"5.5 A"}]$j$::jsonb, 'engine:SP.11.3.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 11, 3) and not exists (select 1 from questions x where x.body = $j$220 V−40 W একটি যন্ত্র কত A প্রবাহ টানে?$j$ and x.source_note = 'engine:SP.11.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$I = P/V = 40/220।
≈ 0.18 A।

অন্যগুলো কেন নয়:
- **ক:** ভাগ করতে হবে।
- **গ:** এটা রোধ।
- **ঘ:** I = P/V।

> ফিউজের মান প্রবাহের একটু বেশি রাখা হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$220 V−60 W একটি যন্ত্র কত A প্রবাহ টানে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.27 A"},{"key":"b","text":"13200 A"},{"key":"c","text":"806.67 A"},{"key":"d","text":"3.67 A"}]$j$::jsonb, 'engine:SP.11.3.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 11, 3) and not exists (select 1 from questions x where x.body = $j$220 V−60 W একটি যন্ত্র কত A প্রবাহ টানে?$j$ and x.source_note = 'engine:SP.11.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$I = P/V = 60/220।
≈ 0.27 A।

অন্যগুলো কেন নয়:
- **খ:** ভাগ করতে হবে।
- **গ:** এটা রোধ।
- **ঘ:** I = P/V।

> ফিউজের মান প্রবাহের একটু বেশি রাখা হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$220 V−100 W একটি যন্ত্র কত A প্রবাহ টানে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"22000 A"},{"key":"b","text":"484 A"},{"key":"c","text":"2.2 A"},{"key":"d","text":"0.45 A"}]$j$::jsonb, 'engine:SP.11.3.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 11, 3) and not exists (select 1 from questions x where x.body = $j$220 V−100 W একটি যন্ত্র কত A প্রবাহ টানে?$j$ and x.source_note = 'engine:SP.11.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$I = P/V = 100/220।
≈ 0.45 A।

অন্যগুলো কেন নয়:
- **ক:** ভাগ করতে হবে।
- **খ:** এটা রোধ।
- **গ:** I = P/V।

> ফিউজের মান প্রবাহের একটু বেশি রাখা হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$220 V−100 W একটি যন্ত্র কত A প্রবাহ টানে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"484 A"},{"key":"b","text":"22000 A"},{"key":"c","text":"2.2 A"},{"key":"d","text":"0.45 A"}]$j$::jsonb, 'engine:SP.11.3.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 11, 3) and not exists (select 1 from questions x where x.body = $j$220 V−100 W একটি যন্ত্র কত A প্রবাহ টানে?$j$ and x.source_note = 'engine:SP.11.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$I = P/V = 100/220।
≈ 0.45 A।

অন্যগুলো কেন নয়:
- **ক:** এটা রোধ।
- **খ:** ভাগ করতে হবে।
- **গ:** I = P/V।

> ফিউজের মান প্রবাহের একটু বেশি রাখা হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$220 V−40 W একটি যন্ত্র কত A প্রবাহ টানে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.18 A"},{"key":"b","text":"5.5 A"},{"key":"c","text":"8800 A"},{"key":"d","text":"1210 A"}]$j$::jsonb, 'engine:SP.11.3.t002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 11, 3) and not exists (select 1 from questions x where x.body = $j$220 V−40 W একটি যন্ত্র কত A প্রবাহ টানে?$j$ and x.source_note = 'engine:SP.11.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$I = P/V = 40/220।
≈ 0.18 A।

অন্যগুলো কেন নয়:
- **খ:** I = P/V।
- **গ:** ভাগ করতে হবে।
- **ঘ:** এটা রোধ।

> ফিউজের মান প্রবাহের একটু বেশি রাখা হয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.11.4.q001', pg_temp.tid('ssc_phy', 11, 4), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"SP.11.4.q001","topic":4,"level":2,"stems":["বাসাবাড়িতে বৈদ্যুতিক যন্ত্রগুলো কোন সংযোগে যুক্ত থাকে?"],"options":["সমান্তরাল","শ্রেণি","মিশ্র","যেকোনো একটি"],"answer":0,"why_wrong":{"1":"শ্রেণিতে একটি বন্ধ করলে সব বন্ধ হতো।","2":"বাসায় সাধারণত সমান্তরাল।","3":"প্রতিটি যন্ত্রে সমান ভোল্টেজ লাগে।"},"explanation":["সমান্তরালে প্রতিটি যন্ত্র পুরো 220 V পায় এবং আলাদাভাবে চালু-বন্ধ করা যায়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বাসাবাড়িতে বৈদ্যুতিক যন্ত্রগুলো কোন সংযোগে যুক্ত থাকে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"মিশ্র"},{"key":"b","text":"শ্রেণি"},{"key":"c","text":"সমান্তরাল"},{"key":"d","text":"যেকোনো একটি"}]$j$::jsonb, 'engine:SP.11.4.q001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 11, 4) and not exists (select 1 from questions x where x.body = $j$বাসাবাড়িতে বৈদ্যুতিক যন্ত্রগুলো কোন সংযোগে যুক্ত থাকে?$j$ and x.source_note = 'engine:SP.11.4.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সমান্তরালে প্রতিটি যন্ত্র পুরো 220 V পায় এবং আলাদাভাবে চালু-বন্ধ করা যায়।

অন্যগুলো কেন নয়:
- **ক:** বাসায় সাধারণত সমান্তরাল।
- **খ:** শ্রেণিতে একটি বন্ধ করলে সব বন্ধ হতো।
- **ঘ:** প্রতিটি যন্ত্রে সমান ভোল্টেজ লাগে।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.12.3.t001', pg_temp.tid('ssc_phy', 12, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"SP.12.3.t001","topic":3,"level":2,"vars":{"Np":{"set":[500,1000,2000]},"Ns":{"set":[50,100,4000]},"Vp":{"set":[220]}},"variants":[{"stems":["একটি ট্রান্সফরমারের মুখ্য কুণ্ডলীতে {Np} পাক ও গৌণ কুণ্ডলীতে {Ns} পাক। মুখ্যে {Vp} V দিলে গৌণে কত V পাওয়া যাবে?"],"answer":"Vp*Ns/Np","format":"r1","positive":true,"distractors":[{"expr":"Vp*Np/Ns","why":"Vₛ/Vₚ = Nₛ/Nₚ।"},{"expr":"Vp","why":"পাকের অনুপাতে বদলায়।"},{"expr":"Vp*Ns","why":"অনুপাত লাগবে।"}],"solution":["Vₛ = Vₚ × Nₛ/Nₚ = {Vp} × {Ns}/{Np}।","= {=Vp*Ns/Np|r1} V।"],"unit":"V"}],"concept":["Nₛ > Nₚ হলে স্টেপ-আপ, কম হলে স্টেপ-ডাউন।"],"constraints":["Ns != Np"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রান্সফরমারের মুখ্য কুণ্ডলীতে 2000 পাক ও গৌণ কুণ্ডলীতে 100 পাক। মুখ্যে 220 V দিলে গৌণে কত V পাওয়া যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"11 V"},{"key":"b","text":"220 V"},{"key":"c","text":"22000 V"},{"key":"d","text":"4400 V"}]$j$::jsonb, 'engine:SP.12.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 12, 3) and not exists (select 1 from questions x where x.body = $j$একটি ট্রান্সফরমারের মুখ্য কুণ্ডলীতে 2000 পাক ও গৌণ কুণ্ডলীতে 100 পাক। মুখ্যে 220 V দিলে গৌণে কত V পাওয়া যাবে?$j$ and x.source_note = 'engine:SP.12.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Vₛ = Vₚ × Nₛ/Nₚ = 220 × 100/2000।
= 11 V।

অন্যগুলো কেন নয়:
- **খ:** পাকের অনুপাতে বদলায়।
- **গ:** অনুপাত লাগবে।
- **ঘ:** Vₛ/Vₚ = Nₛ/Nₚ।

> Nₛ > Nₚ হলে স্টেপ-আপ, কম হলে স্টেপ-ডাউন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রান্সফরমারের মুখ্য কুণ্ডলীতে 500 পাক ও গৌণ কুণ্ডলীতে 4000 পাক। মুখ্যে 220 V দিলে গৌণে কত V পাওয়া যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"880000 V"},{"key":"b","text":"1760 V"},{"key":"c","text":"220 V"},{"key":"d","text":"27.5 V"}]$j$::jsonb, 'engine:SP.12.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 12, 3) and not exists (select 1 from questions x where x.body = $j$একটি ট্রান্সফরমারের মুখ্য কুণ্ডলীতে 500 পাক ও গৌণ কুণ্ডলীতে 4000 পাক। মুখ্যে 220 V দিলে গৌণে কত V পাওয়া যাবে?$j$ and x.source_note = 'engine:SP.12.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Vₛ = Vₚ × Nₛ/Nₚ = 220 × 4000/500।
= 1760 V।

অন্যগুলো কেন নয়:
- **ক:** অনুপাত লাগবে।
- **গ:** পাকের অনুপাতে বদলায়।
- **ঘ:** Vₛ/Vₚ = Nₛ/Nₚ।

> Nₛ > Nₚ হলে স্টেপ-আপ, কম হলে স্টেপ-ডাউন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রান্সফরমারের মুখ্য কুণ্ডলীতে 1000 পাক ও গৌণ কুণ্ডলীতে 100 পাক। মুখ্যে 220 V দিলে গৌণে কত V পাওয়া যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2200 V"},{"key":"b","text":"220 V"},{"key":"c","text":"22000 V"},{"key":"d","text":"22 V"}]$j$::jsonb, 'engine:SP.12.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 12, 3) and not exists (select 1 from questions x where x.body = $j$একটি ট্রান্সফরমারের মুখ্য কুণ্ডলীতে 1000 পাক ও গৌণ কুণ্ডলীতে 100 পাক। মুখ্যে 220 V দিলে গৌণে কত V পাওয়া যাবে?$j$ and x.source_note = 'engine:SP.12.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Vₛ = Vₚ × Nₛ/Nₚ = 220 × 100/1000।
= 22 V।

অন্যগুলো কেন নয়:
- **ক:** Vₛ/Vₚ = Nₛ/Nₚ।
- **খ:** পাকের অনুপাতে বদলায়।
- **গ:** অনুপাত লাগবে।

> Nₛ > Nₚ হলে স্টেপ-আপ, কম হলে স্টেপ-ডাউন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রান্সফরমারের মুখ্য কুণ্ডলীতে 1000 পাক ও গৌণ কুণ্ডলীতে 50 পাক। মুখ্যে 220 V দিলে গৌণে কত V পাওয়া যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"220 V"},{"key":"b","text":"4400 V"},{"key":"c","text":"11000 V"},{"key":"d","text":"11 V"}]$j$::jsonb, 'engine:SP.12.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 12, 3) and not exists (select 1 from questions x where x.body = $j$একটি ট্রান্সফরমারের মুখ্য কুণ্ডলীতে 1000 পাক ও গৌণ কুণ্ডলীতে 50 পাক। মুখ্যে 220 V দিলে গৌণে কত V পাওয়া যাবে?$j$ and x.source_note = 'engine:SP.12.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Vₛ = Vₚ × Nₛ/Nₚ = 220 × 50/1000।
= 11 V।

অন্যগুলো কেন নয়:
- **ক:** পাকের অনুপাতে বদলায়।
- **খ:** Vₛ/Vₚ = Nₛ/Nₚ।
- **গ:** অনুপাত লাগবে।

> Nₛ > Nₚ হলে স্টেপ-আপ, কম হলে স্টেপ-ডাউন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রান্সফরমারের মুখ্য কুণ্ডলীতে 500 পাক ও গৌণ কুণ্ডলীতে 100 পাক। মুখ্যে 220 V দিলে গৌণে কত V পাওয়া যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"22000 V"},{"key":"b","text":"220 V"},{"key":"c","text":"44 V"},{"key":"d","text":"1100 V"}]$j$::jsonb, 'engine:SP.12.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 12, 3) and not exists (select 1 from questions x where x.body = $j$একটি ট্রান্সফরমারের মুখ্য কুণ্ডলীতে 500 পাক ও গৌণ কুণ্ডলীতে 100 পাক। মুখ্যে 220 V দিলে গৌণে কত V পাওয়া যাবে?$j$ and x.source_note = 'engine:SP.12.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Vₛ = Vₚ × Nₛ/Nₚ = 220 × 100/500।
= 44 V।

অন্যগুলো কেন নয়:
- **ক:** অনুপাত লাগবে।
- **খ:** পাকের অনুপাতে বদলায়।
- **ঘ:** Vₛ/Vₚ = Nₛ/Nₚ।

> Nₛ > Nₚ হলে স্টেপ-আপ, কম হলে স্টেপ-ডাউন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রান্সফরমারের মুখ্য কুণ্ডলীতে 1000 পাক ও গৌণ কুণ্ডলীতে 100 পাক। মুখ্যে 220 V দিলে গৌণে কত V পাওয়া যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"22000 V"},{"key":"b","text":"22 V"},{"key":"c","text":"2200 V"},{"key":"d","text":"220 V"}]$j$::jsonb, 'engine:SP.12.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 12, 3) and not exists (select 1 from questions x where x.body = $j$একটি ট্রান্সফরমারের মুখ্য কুণ্ডলীতে 1000 পাক ও গৌণ কুণ্ডলীতে 100 পাক। মুখ্যে 220 V দিলে গৌণে কত V পাওয়া যাবে?$j$ and x.source_note = 'engine:SP.12.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Vₛ = Vₚ × Nₛ/Nₚ = 220 × 100/1000।
= 22 V।

অন্যগুলো কেন নয়:
- **ক:** অনুপাত লাগবে।
- **গ:** Vₛ/Vₚ = Nₛ/Nₚ।
- **ঘ:** পাকের অনুপাতে বদলায়।

> Nₛ > Nₚ হলে স্টেপ-আপ, কম হলে স্টেপ-ডাউন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রান্সফরমারের মুখ্য কুণ্ডলীতে 2000 পাক ও গৌণ কুণ্ডলীতে 4000 পাক। মুখ্যে 220 V দিলে গৌণে কত V পাওয়া যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"440 V"},{"key":"b","text":"110 V"},{"key":"c","text":"220 V"},{"key":"d","text":"880000 V"}]$j$::jsonb, 'engine:SP.12.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 12, 3) and not exists (select 1 from questions x where x.body = $j$একটি ট্রান্সফরমারের মুখ্য কুণ্ডলীতে 2000 পাক ও গৌণ কুণ্ডলীতে 4000 পাক। মুখ্যে 220 V দিলে গৌণে কত V পাওয়া যাবে?$j$ and x.source_note = 'engine:SP.12.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Vₛ = Vₚ × Nₛ/Nₚ = 220 × 4000/2000।
= 440 V।

অন্যগুলো কেন নয়:
- **খ:** Vₛ/Vₚ = Nₛ/Nₚ।
- **গ:** পাকের অনুপাতে বদলায়।
- **ঘ:** অনুপাত লাগবে।

> Nₛ > Nₚ হলে স্টেপ-আপ, কম হলে স্টেপ-ডাউন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রান্সফরমারের মুখ্য কুণ্ডলীতে 1000 পাক ও গৌণ কুণ্ডলীতে 50 পাক। মুখ্যে 220 V দিলে গৌণে কত V পাওয়া যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"11 V"},{"key":"b","text":"4400 V"},{"key":"c","text":"11000 V"},{"key":"d","text":"220 V"}]$j$::jsonb, 'engine:SP.12.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 12, 3) and not exists (select 1 from questions x where x.body = $j$একটি ট্রান্সফরমারের মুখ্য কুণ্ডলীতে 1000 পাক ও গৌণ কুণ্ডলীতে 50 পাক। মুখ্যে 220 V দিলে গৌণে কত V পাওয়া যাবে?$j$ and x.source_note = 'engine:SP.12.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Vₛ = Vₚ × Nₛ/Nₚ = 220 × 50/1000।
= 11 V।

অন্যগুলো কেন নয়:
- **খ:** Vₛ/Vₚ = Nₛ/Nₚ।
- **গ:** অনুপাত লাগবে।
- **ঘ:** পাকের অনুপাতে বদলায়।

> Nₛ > Nₚ হলে স্টেপ-আপ, কম হলে স্টেপ-ডাউন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রান্সফরমারের মুখ্য কুণ্ডলীতে 1000 পাক ও গৌণ কুণ্ডলীতে 4000 পাক। মুখ্যে 220 V দিলে গৌণে কত V পাওয়া যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"880000 V"},{"key":"b","text":"880 V"},{"key":"c","text":"55 V"},{"key":"d","text":"220 V"}]$j$::jsonb, 'engine:SP.12.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 12, 3) and not exists (select 1 from questions x where x.body = $j$একটি ট্রান্সফরমারের মুখ্য কুণ্ডলীতে 1000 পাক ও গৌণ কুণ্ডলীতে 4000 পাক। মুখ্যে 220 V দিলে গৌণে কত V পাওয়া যাবে?$j$ and x.source_note = 'engine:SP.12.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Vₛ = Vₚ × Nₛ/Nₚ = 220 × 4000/1000।
= 880 V।

অন্যগুলো কেন নয়:
- **ক:** অনুপাত লাগবে।
- **গ:** Vₛ/Vₚ = Nₛ/Nₚ।
- **ঘ:** পাকের অনুপাতে বদলায়।

> Nₛ > Nₚ হলে স্টেপ-আপ, কম হলে স্টেপ-ডাউন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রান্সফরমারের মুখ্য কুণ্ডলীতে 500 পাক ও গৌণ কুণ্ডলীতে 4000 পাক। মুখ্যে 220 V দিলে গৌণে কত V পাওয়া যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"220 V"},{"key":"b","text":"27.5 V"},{"key":"c","text":"880000 V"},{"key":"d","text":"1760 V"}]$j$::jsonb, 'engine:SP.12.3.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 12, 3) and not exists (select 1 from questions x where x.body = $j$একটি ট্রান্সফরমারের মুখ্য কুণ্ডলীতে 500 পাক ও গৌণ কুণ্ডলীতে 4000 পাক। মুখ্যে 220 V দিলে গৌণে কত V পাওয়া যাবে?$j$ and x.source_note = 'engine:SP.12.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Vₛ = Vₚ × Nₛ/Nₚ = 220 × 4000/500।
= 1760 V।

অন্যগুলো কেন নয়:
- **ক:** পাকের অনুপাতে বদলায়।
- **খ:** Vₛ/Vₚ = Nₛ/Nₚ।
- **গ:** অনুপাত লাগবে।

> Nₛ > Nₚ হলে স্টেপ-আপ, কম হলে স্টেপ-ডাউন।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.12.1.q001', pg_temp.tid('ssc_phy', 12, 1), 'theory', 1, 'board', 'bn', $j${"kind":"theory","id":"SP.12.1.q001","topic":1,"level":1,"stems":["তড়িৎ প্রবাহের চৌম্বক ক্রিয়া প্রথম কে আবিষ্কার করেন?"],"options":["ওরস্টেড","ফ্যারাডে","নিউটন","ওহম"],"answer":0,"why_wrong":{"1":"ফ্যারাডে তড়িৎচুম্বকীয় আবেশ আবিষ্কার করেন।","2":"নিউটন গতির সূত্র দেন।","3":"ওহম রোধের সূত্র দেন।"},"explanation":["১৮২০ সালে ওরস্টেড দেখান প্রবাহবাহী তারের পাশে কম্পাসের কাঁটা ঘোরে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িৎ প্রবাহের চৌম্বক ক্রিয়া প্রথম কে আবিষ্কার করেন?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"ওহম"},{"key":"b","text":"ফ্যারাডে"},{"key":"c","text":"নিউটন"},{"key":"d","text":"ওরস্টেড"}]$j$::jsonb, 'engine:SP.12.1.q001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 12, 1) and not exists (select 1 from questions x where x.body = $j$তড়িৎ প্রবাহের চৌম্বক ক্রিয়া প্রথম কে আবিষ্কার করেন?$j$ and x.source_note = 'engine:SP.12.1.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$১৮২০ সালে ওরস্টেড দেখান প্রবাহবাহী তারের পাশে কম্পাসের কাঁটা ঘোরে।

অন্যগুলো কেন নয়:
- **ক:** ওহম রোধের সূত্র দেন।
- **খ:** ফ্যারাডে তড়িৎচুম্বকীয় আবেশ আবিষ্কার করেন।
- **গ:** নিউটন গতির সূত্র দেন।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.12.2.q001', pg_temp.tid('ssc_phy', 12, 2), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"SP.12.2.q001","topic":2,"level":2,"stems":["বৈদ্যুতিক মোটরে কোন শক্তি কোন শক্তিতে রূপান্তরিত হয়?"],"options":["তড়িৎ → যান্ত্রিক","যান্ত্রিক → তড়িৎ","তাপ → তড়িৎ","রাসায়নিক → যান্ত্রিক"],"answer":0,"why_wrong":{"1":"এটা জেনারেটরে।","2":"এটা তাপবিদ্যুৎ।","3":"এটা ইঞ্জিনে।"},"explanation":["মোটর তড়িৎ শক্তি দিয়ে ঘোরে; জেনারেটর ঘুরে তড়িৎ দেয়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৈদ্যুতিক মোটরে কোন শক্তি কোন শক্তিতে রূপান্তরিত হয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"তড়িৎ → যান্ত্রিক"},{"key":"b","text":"যান্ত্রিক → তড়িৎ"},{"key":"c","text":"তাপ → তড়িৎ"},{"key":"d","text":"রাসায়নিক → যান্ত্রিক"}]$j$::jsonb, 'engine:SP.12.2.q001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 12, 2) and not exists (select 1 from questions x where x.body = $j$বৈদ্যুতিক মোটরে কোন শক্তি কোন শক্তিতে রূপান্তরিত হয়?$j$ and x.source_note = 'engine:SP.12.2.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$মোটর তড়িৎ শক্তি দিয়ে ঘোরে; জেনারেটর ঘুরে তড়িৎ দেয়।

অন্যগুলো কেন নয়:
- **খ:** এটা জেনারেটরে।
- **গ:** এটা তাপবিদ্যুৎ।
- **ঘ:** এটা ইঞ্জিনে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.12.3.q001', pg_temp.tid('ssc_phy', 12, 3), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"SP.12.3.q001","topic":3,"level":2,"stems":["ট্রান্সফরমার DC-তে কাজ করে না কেন?"],"options":["DC-তে চৌম্বক ফ্লাক্সের পরিবর্তন হয় না","DC-তে প্রবাহ খুব বেশি","DC-তে বিভব থাকে না","DC কুণ্ডলীতে প্রবেশ করে না"],"answer":0,"why_wrong":{"1":"সমস্যা প্রবাহের মান নয়।","2":"DC-তে বিভব আছে।","3":"DC কুণ্ডলী দিয়ে চলে।"},"explanation":["আবেশের জন্য ফ্লাক্স বদলাতে হয়; স্থির DC-তে ফ্লাক্স স্থির।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ট্রান্সফরমার DC-তে কাজ করে না কেন?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"DC-তে প্রবাহ খুব বেশি"},{"key":"b","text":"DC-তে বিভব থাকে না"},{"key":"c","text":"DC কুণ্ডলীতে প্রবেশ করে না"},{"key":"d","text":"DC-তে চৌম্বক ফ্লাক্সের পরিবর্তন হয় না"}]$j$::jsonb, 'engine:SP.12.3.q001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 12, 3) and not exists (select 1 from questions x where x.body = $j$ট্রান্সফরমার DC-তে কাজ করে না কেন?$j$ and x.source_note = 'engine:SP.12.3.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$আবেশের জন্য ফ্লাক্স বদলাতে হয়; স্থির DC-তে ফ্লাক্স স্থির।

অন্যগুলো কেন নয়:
- **ক:** সমস্যা প্রবাহের মান নয়।
- **খ:** DC-তে বিভব আছে।
- **গ:** DC কুণ্ডলী দিয়ে চলে।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.13.1.t001', pg_temp.tid('ssc_phy', 13, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"SP.13.1.t001","topic":1,"level":2,"vars":{"m":{"set":[64,80,100]},"T":{"set":[2,5,10]},"k":{"set":[2,3,4]}},"variants":[{"stems":["একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু {T} দিন। {m} g নমুনার {=k*T|int} দিন পর কত g অবশিষ্ট থাকবে?"],"answer":"m/2^k","format":"r2","positive":true,"distractors":[{"expr":"m/(2*k)","why":"প্রতি অর্ধায়ুতে অর্ধেক — বারবার।"},{"expr":"m - m/2^k","why":"এটা ক্ষয়প্রাপ্ত অংশ।"},{"expr":"m/k","why":"সূচকীয় হারে কমে।"}],"solution":["অর্ধায়ু সংখ্যা = {k}।","অবশিষ্ট = {m} ÷ (2-এর ঘাত {k}) = {=m/2^k|r2} g।"],"unit":"g"}],"concept":["অর্ধায়ু তাপ-চাপে বদলায় না।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 5 দিন। 100 g নমুনার 10 দিন পর কত g অবশিষ্ট থাকবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50 g"},{"key":"b","text":"25 g"},{"key":"c","text":"12.5 g"},{"key":"d","text":"75 g"}]$j$::jsonb, 'engine:SP.13.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 13, 1) and not exists (select 1 from questions x where x.body = $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 5 দিন। 100 g নমুনার 10 দিন পর কত g অবশিষ্ট থাকবে?$j$ and x.source_note = 'engine:SP.13.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$অর্ধায়ু সংখ্যা = 2।
অবশিষ্ট = 100 ÷ (2-এর ঘাত 2) = 25 g।

অন্যগুলো কেন নয়:
- **ক:** সূচকীয় হারে কমে।
- **গ:** A common slip value — recheck each step.
- **ঘ:** এটা ক্ষয়প্রাপ্ত অংশ।

> অর্ধায়ু তাপ-চাপে বদলায় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 5 দিন। 100 g নমুনার 15 দিন পর কত g অবশিষ্ট থাকবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"33.33 g"},{"key":"b","text":"87.5 g"},{"key":"c","text":"16.67 g"},{"key":"d","text":"12.5 g"}]$j$::jsonb, 'engine:SP.13.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 13, 1) and not exists (select 1 from questions x where x.body = $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 5 দিন। 100 g নমুনার 15 দিন পর কত g অবশিষ্ট থাকবে?$j$ and x.source_note = 'engine:SP.13.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$অর্ধায়ু সংখ্যা = 3।
অবশিষ্ট = 100 ÷ (2-এর ঘাত 3) = 12.5 g।

অন্যগুলো কেন নয়:
- **ক:** সূচকীয় হারে কমে।
- **খ:** এটা ক্ষয়প্রাপ্ত অংশ।
- **গ:** প্রতি অর্ধায়ুতে অর্ধেক — বারবার।

> অর্ধায়ু তাপ-চাপে বদলায় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 2 দিন। 64 g নমুনার 6 দিন পর কত g অবশিষ্ট থাকবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"21.33 g"},{"key":"b","text":"10.67 g"},{"key":"c","text":"8 g"},{"key":"d","text":"56 g"}]$j$::jsonb, 'engine:SP.13.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 13, 1) and not exists (select 1 from questions x where x.body = $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 2 দিন। 64 g নমুনার 6 দিন পর কত g অবশিষ্ট থাকবে?$j$ and x.source_note = 'engine:SP.13.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$অর্ধায়ু সংখ্যা = 3।
অবশিষ্ট = 64 ÷ (2-এর ঘাত 3) = 8 g।

অন্যগুলো কেন নয়:
- **ক:** সূচকীয় হারে কমে।
- **খ:** প্রতি অর্ধায়ুতে অর্ধেক — বারবার।
- **ঘ:** এটা ক্ষয়প্রাপ্ত অংশ।

> অর্ধায়ু তাপ-চাপে বদলায় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 2 দিন। 100 g নমুনার 4 দিন পর কত g অবশিষ্ট থাকবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"25 g"},{"key":"b","text":"50 g"},{"key":"c","text":"12.5 g"},{"key":"d","text":"75 g"}]$j$::jsonb, 'engine:SP.13.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 13, 1) and not exists (select 1 from questions x where x.body = $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 2 দিন। 100 g নমুনার 4 দিন পর কত g অবশিষ্ট থাকবে?$j$ and x.source_note = 'engine:SP.13.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অর্ধায়ু সংখ্যা = 2।
অবশিষ্ট = 100 ÷ (2-এর ঘাত 2) = 25 g।

অন্যগুলো কেন নয়:
- **খ:** সূচকীয় হারে কমে।
- **গ:** A common slip value — recheck each step.
- **ঘ:** এটা ক্ষয়প্রাপ্ত অংশ।

> অর্ধায়ু তাপ-চাপে বদলায় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 5 দিন। 80 g নমুনার 10 দিন পর কত g অবশিষ্ট থাকবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"40 g"},{"key":"b","text":"20 g"},{"key":"c","text":"10 g"},{"key":"d","text":"60 g"}]$j$::jsonb, 'engine:SP.13.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 13, 1) and not exists (select 1 from questions x where x.body = $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 5 দিন। 80 g নমুনার 10 দিন পর কত g অবশিষ্ট থাকবে?$j$ and x.source_note = 'engine:SP.13.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$অর্ধায়ু সংখ্যা = 2।
অবশিষ্ট = 80 ÷ (2-এর ঘাত 2) = 20 g।

অন্যগুলো কেন নয়:
- **ক:** সূচকীয় হারে কমে।
- **গ:** A common slip value — recheck each step.
- **ঘ:** এটা ক্ষয়প্রাপ্ত অংশ।

> অর্ধায়ু তাপ-চাপে বদলায় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 10 দিন। 100 g নমুনার 40 দিন পর কত g অবশিষ্ট থাকবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6.25 g"},{"key":"b","text":"93.75 g"},{"key":"c","text":"25 g"},{"key":"d","text":"12.5 g"}]$j$::jsonb, 'engine:SP.13.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 13, 1) and not exists (select 1 from questions x where x.body = $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 10 দিন। 100 g নমুনার 40 দিন পর কত g অবশিষ্ট থাকবে?$j$ and x.source_note = 'engine:SP.13.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অর্ধায়ু সংখ্যা = 4।
অবশিষ্ট = 100 ÷ (2-এর ঘাত 4) = 6.25 g।

অন্যগুলো কেন নয়:
- **খ:** এটা ক্ষয়প্রাপ্ত অংশ।
- **গ:** সূচকীয় হারে কমে।
- **ঘ:** প্রতি অর্ধায়ুতে অর্ধেক — বারবার।

> অর্ধায়ু তাপ-চাপে বদলায় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 10 দিন। 80 g নমুনার 40 দিন পর কত g অবশিষ্ট থাকবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 g"},{"key":"b","text":"75 g"},{"key":"c","text":"20 g"},{"key":"d","text":"10 g"}]$j$::jsonb, 'engine:SP.13.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 13, 1) and not exists (select 1 from questions x where x.body = $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 10 দিন। 80 g নমুনার 40 দিন পর কত g অবশিষ্ট থাকবে?$j$ and x.source_note = 'engine:SP.13.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অর্ধায়ু সংখ্যা = 4।
অবশিষ্ট = 80 ÷ (2-এর ঘাত 4) = 5 g।

অন্যগুলো কেন নয়:
- **খ:** এটা ক্ষয়প্রাপ্ত অংশ।
- **গ:** সূচকীয় হারে কমে।
- **ঘ:** প্রতি অর্ধায়ুতে অর্ধেক — বারবার।

> অর্ধায়ু তাপ-চাপে বদলায় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 2 দিন। 64 g নমুনার 8 দিন পর কত g অবশিষ্ট থাকবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 g"},{"key":"b","text":"60 g"},{"key":"c","text":"16 g"},{"key":"d","text":"8 g"}]$j$::jsonb, 'engine:SP.13.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 13, 1) and not exists (select 1 from questions x where x.body = $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 2 দিন। 64 g নমুনার 8 দিন পর কত g অবশিষ্ট থাকবে?$j$ and x.source_note = 'engine:SP.13.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অর্ধায়ু সংখ্যা = 4।
অবশিষ্ট = 64 ÷ (2-এর ঘাত 4) = 4 g।

অন্যগুলো কেন নয়:
- **খ:** এটা ক্ষয়প্রাপ্ত অংশ।
- **গ:** সূচকীয় হারে কমে।
- **ঘ:** প্রতি অর্ধায়ুতে অর্ধেক — বারবার।

> অর্ধায়ু তাপ-চাপে বদলায় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 5 দিন। 64 g নমুনার 15 দিন পর কত g অবশিষ্ট থাকবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8 g"},{"key":"b","text":"56 g"},{"key":"c","text":"10.67 g"},{"key":"d","text":"21.33 g"}]$j$::jsonb, 'engine:SP.13.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 13, 1) and not exists (select 1 from questions x where x.body = $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 5 দিন। 64 g নমুনার 15 দিন পর কত g অবশিষ্ট থাকবে?$j$ and x.source_note = 'engine:SP.13.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অর্ধায়ু সংখ্যা = 3।
অবশিষ্ট = 64 ÷ (2-এর ঘাত 3) = 8 g।

অন্যগুলো কেন নয়:
- **খ:** এটা ক্ষয়প্রাপ্ত অংশ।
- **গ:** প্রতি অর্ধায়ুতে অর্ধেক — বারবার।
- **ঘ:** সূচকীয় হারে কমে।

> অর্ধায়ু তাপ-চাপে বদলায় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 5 দিন। 100 g নমুনার 10 দিন পর কত g অবশিষ্ট থাকবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50 g"},{"key":"b","text":"12.5 g"},{"key":"c","text":"75 g"},{"key":"d","text":"25 g"}]$j$::jsonb, 'engine:SP.13.1.t001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 13, 1) and not exists (select 1 from questions x where x.body = $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 5 দিন। 100 g নমুনার 10 দিন পর কত g অবশিষ্ট থাকবে?$j$ and x.source_note = 'engine:SP.13.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$অর্ধায়ু সংখ্যা = 2।
অবশিষ্ট = 100 ÷ (2-এর ঘাত 2) = 25 g।

অন্যগুলো কেন নয়:
- **ক:** সূচকীয় হারে কমে।
- **খ:** A common slip value — recheck each step.
- **গ:** এটা ক্ষয়প্রাপ্ত অংশ।

> অর্ধায়ু তাপ-চাপে বদলায় না।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.13.1.q001', pg_temp.tid('ssc_phy', 13, 1), 'theory', 1, 'board', 'bn', $j${"kind":"theory","id":"SP.13.1.q001","topic":1,"level":1,"stems":["কোন তেজস্ক্রিয় রশ্মির ভেদনক্ষমতা সবচেয়ে বেশি?"],"options":["গামা রশ্মি","আলফা রশ্মি","বিটা রশ্মি","সবগুলো সমান"],"answer":0,"why_wrong":{"1":"আলফা কাগজেই আটকে যায়।","2":"বিটা পাতলা অ্যালুমিনিয়ামে আটকায়।","3":"ভেদনক্ষমতা ভিন্ন।"},"explanation":["গামা তড়িৎচুম্বকীয় তরঙ্গ — পুরু সীসা লাগে আটকাতে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন তেজস্ক্রিয় রশ্মির ভেদনক্ষমতা সবচেয়ে বেশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"সবগুলো সমান"},{"key":"b","text":"বিটা রশ্মি"},{"key":"c","text":"গামা রশ্মি"},{"key":"d","text":"আলফা রশ্মি"}]$j$::jsonb, 'engine:SP.13.1.q001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 13, 1) and not exists (select 1 from questions x where x.body = $j$কোন তেজস্ক্রিয় রশ্মির ভেদনক্ষমতা সবচেয়ে বেশি?$j$ and x.source_note = 'engine:SP.13.1.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$গামা তড়িৎচুম্বকীয় তরঙ্গ — পুরু সীসা লাগে আটকাতে।

অন্যগুলো কেন নয়:
- **ক:** ভেদনক্ষমতা ভিন্ন।
- **খ:** বিটা পাতলা অ্যালুমিনিয়ামে আটকায়।
- **ঘ:** আলফা কাগজেই আটকে যায়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.13.2.q001', pg_temp.tid('ssc_phy', 13, 2), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"SP.13.2.q001","topic":2,"level":2,"stems":["p-n জংশন ডায়োডের প্রধান কাজ কী?"],"options":["AC কে DC-তে রূপান্তর (একমুখীকরণ)","ভোল্টেজ বৃদ্ধি","প্রবাহ বিবর্ধন","আলো শোষণ"],"answer":0,"why_wrong":{"1":"এটা ট্রান্সফরমার।","2":"এটা ট্রানজিস্টর।","3":"এটা ফটোডায়োডের বিশেষ কাজ।"},"explanation":["ডায়োড এক দিকে প্রবাহ চলতে দেয় — রেক্টিফায়ার।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$p-n জংশন ডায়োডের প্রধান কাজ কী?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ভোল্টেজ বৃদ্ধি"},{"key":"b","text":"আলো শোষণ"},{"key":"c","text":"প্রবাহ বিবর্ধন"},{"key":"d","text":"AC কে DC-তে রূপান্তর (একমুখীকরণ)"}]$j$::jsonb, 'engine:SP.13.2.q001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 13, 2) and not exists (select 1 from questions x where x.body = $j$p-n জংশন ডায়োডের প্রধান কাজ কী?$j$ and x.source_note = 'engine:SP.13.2.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ডায়োড এক দিকে প্রবাহ চলতে দেয় — রেক্টিফায়ার।

অন্যগুলো কেন নয়:
- **ক:** এটা ট্রান্সফরমার।
- **খ:** এটা ফটোডায়োডের বিশেষ কাজ।
- **গ:** এটা ট্রানজিস্টর।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.13.3.q001', pg_temp.tid('ssc_phy', 13, 3), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"SP.13.3.q001","topic":3,"level":2,"stems":["ট্রানজিস্টরের তিনটি অংশ কী কী?"],"options":["নিঃসারক, ভূমি, সংগ্রাহক","অ্যানোড, ক্যাথোড, গ্রিড","মুখ্য, গৌণ, কোর","ধনাত্মক, ঋণাত্মক, নিরপেক্ষ"],"answer":0,"why_wrong":{"1":"এগুলো ভালভের অংশ।","2":"এগুলো ট্রান্সফরমারের।","3":"এগুলো বৈদ্যুতিক লাইনের।"},"explanation":["Emitter, Base, Collector।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ট্রানজিস্টরের তিনটি অংশ কী কী?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"মুখ্য, গৌণ, কোর"},{"key":"b","text":"ধনাত্মক, ঋণাত্মক, নিরপেক্ষ"},{"key":"c","text":"অ্যানোড, ক্যাথোড, গ্রিড"},{"key":"d","text":"নিঃসারক, ভূমি, সংগ্রাহক"}]$j$::jsonb, 'engine:SP.13.3.q001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 13, 3) and not exists (select 1 from questions x where x.body = $j$ট্রানজিস্টরের তিনটি অংশ কী কী?$j$ and x.source_note = 'engine:SP.13.3.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Emitter, Base, Collector।

অন্যগুলো কেন নয়:
- **ক:** এগুলো ট্রান্সফরমারের।
- **খ:** এগুলো বৈদ্যুতিক লাইনের।
- **গ:** এগুলো ভালভের অংশ।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.14.1.q001', pg_temp.tid('ssc_phy', 14, 1), 'theory', 1, 'board', 'bn', $j${"kind":"theory","id":"SP.14.1.q001","topic":1,"level":1,"stems":["গর্ভস্থ শিশুর অবস্থা দেখতে সাধারণত কোনটি ব্যবহার করা হয়?"],"options":["আলট্রাসনোগ্রাফি","এক্স-রে","সিটি স্ক্যান","রেডিওথেরাপি"],"answer":0,"why_wrong":{"1":"এক্স-রে আয়নিত করে — গর্ভস্থ শিশুর জন্য ক্ষতিকর।","2":"সিটি স্ক্যানেও এক্স-রে।","3":"রেডিওথেরাপি চিকিৎসা, পরীক্ষা নয়।"},"explanation":["আলট্রাসাউন্ড (শব্দোত্তর তরঙ্গ) নিরাপদ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$গর্ভস্থ শিশুর অবস্থা দেখতে সাধারণত কোনটি ব্যবহার করা হয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"রেডিওথেরাপি"},{"key":"b","text":"আলট্রাসনোগ্রাফি"},{"key":"c","text":"এক্স-রে"},{"key":"d","text":"সিটি স্ক্যান"}]$j$::jsonb, 'engine:SP.14.1.q001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 14, 1) and not exists (select 1 from questions x where x.body = $j$গর্ভস্থ শিশুর অবস্থা দেখতে সাধারণত কোনটি ব্যবহার করা হয়?$j$ and x.source_note = 'engine:SP.14.1.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$আলট্রাসাউন্ড (শব্দোত্তর তরঙ্গ) নিরাপদ।

অন্যগুলো কেন নয়:
- **ক:** রেডিওথেরাপি চিকিৎসা, পরীক্ষা নয়।
- **গ:** এক্স-রে আয়নিত করে — গর্ভস্থ শিশুর জন্য ক্ষতিকর।
- **ঘ:** সিটি স্ক্যানেও এক্স-রে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.14.1.q002', pg_temp.tid('ssc_phy', 14, 1), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"SP.14.1.q002","topic":1,"level":2,"stems":["এক্স-রে দিয়ে হাড়ের ছবি তোলা যায় কারণ —"],"options":["হাড় এক্স-রে বেশি শোষণ করে","হাড় এক্স-রে প্রতিফলিত করে","হাড় এক্স-রে তৈরি করে","মাংস এক্স-রে বেশি শোষণ করে"],"answer":0,"why_wrong":{"1":"শোষণের পার্থক্যই ছবি তৈরি করে।","2":"হাড় এক্স-রে তৈরি করে না।","3":"মাংস কম শোষণ করে।"},"explanation":["হাড়ে ক্যালসিয়াম ঘন — বেশি শোষণ করে, ফিল্মে সাদা দেখায়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$এক্স-রে দিয়ে হাড়ের ছবি তোলা যায় কারণ —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"হাড় এক্স-রে প্রতিফলিত করে"},{"key":"b","text":"হাড় এক্স-রে তৈরি করে"},{"key":"c","text":"হাড় এক্স-রে বেশি শোষণ করে"},{"key":"d","text":"মাংস এক্স-রে বেশি শোষণ করে"}]$j$::jsonb, 'engine:SP.14.1.q002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 14, 1) and not exists (select 1 from questions x where x.body = $j$এক্স-রে দিয়ে হাড়ের ছবি তোলা যায় কারণ —$j$ and x.source_note = 'engine:SP.14.1.q002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$হাড়ে ক্যালসিয়াম ঘন — বেশি শোষণ করে, ফিল্মে সাদা দেখায়।

অন্যগুলো কেন নয়:
- **ক:** শোষণের পার্থক্যই ছবি তৈরি করে।
- **খ:** হাড় এক্স-রে তৈরি করে না।
- **ঘ:** মাংস কম শোষণ করে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.14.2.q001', pg_temp.tid('ssc_phy', 14, 2), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"SP.14.2.q001","topic":2,"level":2,"stems":["ক্যানসার চিকিৎসায় রেডিওথেরাপিতে কী ব্যবহার হয়?"],"options":["গামা রশ্মি বা উচ্চশক্তির এক্স-রে","অবলোহিত রশ্মি","রেডিও তরঙ্গ","দৃশ্যমান আলো"],"answer":0,"why_wrong":{"1":"অবলোহিত শুধু তাপ দেয়।","2":"রেডিও তরঙ্গে শক্তি কম।","3":"দৃশ্যমান আলো কোষ ধ্বংস করে না।"},"explanation":["উচ্চশক্তির বিকিরণ ক্যানসার কোষ ধ্বংস করে (যেমন কোবাল্ট-60 থেকে গামা)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ক্যানসার চিকিৎসায় রেডিওথেরাপিতে কী ব্যবহার হয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"অবলোহিত রশ্মি"},{"key":"b","text":"গামা রশ্মি বা উচ্চশক্তির এক্স-রে"},{"key":"c","text":"রেডিও তরঙ্গ"},{"key":"d","text":"দৃশ্যমান আলো"}]$j$::jsonb, 'engine:SP.14.2.q001', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 14, 2) and not exists (select 1 from questions x where x.body = $j$ক্যানসার চিকিৎসায় রেডিওথেরাপিতে কী ব্যবহার হয়?$j$ and x.source_note = 'engine:SP.14.2.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$উচ্চশক্তির বিকিরণ ক্যানসার কোষ ধ্বংস করে (যেমন কোবাল্ট-60 থেকে গামা)।

অন্যগুলো কেন নয়:
- **ক:** অবলোহিত শুধু তাপ দেয়।
- **গ:** রেডিও তরঙ্গে শক্তি কম।
- **ঘ:** দৃশ্যমান আলো কোষ ধ্বংস করে না।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('SP.14.2.q002', pg_temp.tid('ssc_phy', 14, 2), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"SP.14.2.q002","topic":2,"level":2,"stems":["তেজস্ক্রিয় বিকিরণ থেকে সুরক্ষায় কোনটি সবচেয়ে কার্যকর?"],"options":["সীসার আবরণ","প্লাস্টিকের আবরণ","কাচের আবরণ","কাপড়ের আবরণ"],"answer":0,"why_wrong":{"1":"প্লাস্টিক গামা আটকায় না।","2":"সাধারণ কাচ যথেষ্ট নয়।","3":"কাপড় কোনো সুরক্ষা দেয় না।"},"explanation":["উচ্চ ঘনত্বের সীসা গামা/এক্স-রে শোষণ করে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তেজস্ক্রিয় বিকিরণ থেকে সুরক্ষায় কোনটি সবচেয়ে কার্যকর?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"প্লাস্টিকের আবরণ"},{"key":"b","text":"সীসার আবরণ"},{"key":"c","text":"কাপড়ের আবরণ"},{"key":"d","text":"কাচের আবরণ"}]$j$::jsonb, 'engine:SP.14.2.q002', 'approved' from topics t where t.id = pg_temp.tid('ssc_phy', 14, 2) and not exists (select 1 from questions x where x.body = $j$তেজস্ক্রিয় বিকিরণ থেকে সুরক্ষায় কোনটি সবচেয়ে কার্যকর?$j$ and x.source_note = 'engine:SP.14.2.q002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$উচ্চ ঘনত্বের সীসা গামা/এক্স-রে শোষণ করে।

অন্যগুলো কেন নয়:
- **ক:** প্লাস্টিক গামা আটকায় না।
- **গ:** কাপড় কোনো সুরক্ষা দেয় না।
- **ঘ:** সাধারণ কাচ যথেষ্ট নয়।$j$ from q;
