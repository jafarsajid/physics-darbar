-- HSC Physics 1st paper ch.4 Newtonian mechanics: board-standard engine MCQs (bn) + bank snapshots + board-pattern CQs with answers. Numbers checked by code.
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.4.1.t001', pg_temp.tid('phy1', 4, 1), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HP1.4.1.t001","topic":1,"level":1,"vars":{"m":{"set":[2,4,5,10,20]},"a":{"set":[2,3,4,5]}},"variants":[{"stems":["{m} kg ভরের একটি বস্তুতে {a} m/s² ত্বরণ সৃষ্টি করতে কত বল লাগবে?"],"answer":"m*a","unit":"N","format":"int","distractors":[{"expr":"m/a","why":"F = ma, গুণ।"},{"expr":"m+a","why":"F = ma।"},{"expr":"m*a*9.8","why":"g লাগবে না, F = ma।"}],"solution":["F = ma = {m} × {a} = {=m*a} N।"]},{"stems":["{=m*a} N বল {m} kg ভরের বস্তুর ওপর প্রয়োগ করলে ত্বরণ কত?"],"answer":"a","unit":"m/s²","format":"int","distractors":[{"expr":"m*a*m","why":"a = F/m।"},{"expr":"m","why":"a = F/m = {=m*a}/{m}।"},{"expr":"a*2","why":"আবার ভাগ করো।"}],"solution":["a = F/m = {=m*a}/{m} = {a} m/s²।"]}],"concept":["F = ma।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 kg ভরের একটি বস্তুতে 4 m/s² ত্বরণ সৃষ্টি করতে কত বল লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"20 N"},{"key":"b","text":"9 N"},{"key":"c","text":"40 N"},{"key":"d","text":"196 N"}]$j$::jsonb, 'engine:HP1.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$5 kg ভরের একটি বস্তুতে 4 m/s² ত্বরণ সৃষ্টি করতে কত বল লাগবে?$j$ and x.source_note = 'engine:HP1.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F = ma = 5 × 4 = 20 N।

অন্যগুলো কেন নয়:
- **খ:** F = ma।
- **গ:** A common slip value — recheck each step.
- **ঘ:** g লাগবে না, F = ma।

> F = ma।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 kg ভরের একটি বস্তুতে 5 m/s² ত্বরণ সৃষ্টি করতে কত বল লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"4 N"},{"key":"b","text":"25 N"},{"key":"c","text":"100 N"},{"key":"d","text":"980 N"}]$j$::jsonb, 'engine:HP1.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$20 kg ভরের একটি বস্তুতে 5 m/s² ত্বরণ সৃষ্টি করতে কত বল লাগবে?$j$ and x.source_note = 'engine:HP1.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$F = ma = 20 × 5 = 100 N।

অন্যগুলো কেন নয়:
- **ক:** F = ma, গুণ।
- **খ:** F = ma।
- **ঘ:** g লাগবে না, F = ma।

> F = ma।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 N বল 5 kg ভরের বস্তুর ওপর প্রয়োগ করলে ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"4 m/s²"},{"key":"b","text":"100 m/s²"},{"key":"c","text":"8 m/s²"},{"key":"d","text":"5 m/s²"}]$j$::jsonb, 'engine:HP1.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$20 N বল 5 kg ভরের বস্তুর ওপর প্রয়োগ করলে ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a = F/m = 20/5 = 4 m/s²।

অন্যগুলো কেন নয়:
- **খ:** a = F/m।
- **গ:** আবার ভাগ করো।
- **ঘ:** a = F/m = 20/5।

> F = ma।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$80 N বল 20 kg ভরের বস্তুর ওপর প্রয়োগ করলে ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"4 m/s²"},{"key":"b","text":"1600 m/s²"},{"key":"c","text":"8 m/s²"},{"key":"d","text":"20 m/s²"}]$j$::jsonb, 'engine:HP1.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$80 N বল 20 kg ভরের বস্তুর ওপর প্রয়োগ করলে ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a = F/m = 80/20 = 4 m/s²।

অন্যগুলো কেন নয়:
- **খ:** a = F/m।
- **গ:** আবার ভাগ করো।
- **ঘ:** a = F/m = 80/20।

> F = ma।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 N বল 2 kg ভরের বস্তুর ওপর প্রয়োগ করলে ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"12 m/s²"},{"key":"b","text":"3 m/s²"},{"key":"c","text":"6 m/s²"},{"key":"d","text":"2 m/s²"}]$j$::jsonb, 'engine:HP1.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$6 N বল 2 kg ভরের বস্তুর ওপর প্রয়োগ করলে ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a = F/m = 6/2 = 3 m/s²।

অন্যগুলো কেন নয়:
- **ক:** a = F/m।
- **গ:** আবার ভাগ করো।
- **ঘ:** a = F/m = 6/2।

> F = ma।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 N বল 2 kg ভরের বস্তুর ওপর প্রয়োগ করলে ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"2 m/s²"},{"key":"b","text":"6 m/s²"},{"key":"c","text":"12 m/s²"},{"key":"d","text":"3 m/s²"}]$j$::jsonb, 'engine:HP1.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$6 N বল 2 kg ভরের বস্তুর ওপর প্রয়োগ করলে ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a = F/m = 6/2 = 3 m/s²।

অন্যগুলো কেন নয়:
- **ক:** a = F/m = 6/2।
- **খ:** আবার ভাগ করো।
- **গ:** a = F/m।

> F = ma।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$25 N বল 5 kg ভরের বস্তুর ওপর প্রয়োগ করলে ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"10 m/s²"},{"key":"b","text":"5 m/s²"},{"key":"c","text":"6 m/s²"},{"key":"d","text":"125 m/s²"}]$j$::jsonb, 'engine:HP1.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$25 N বল 5 kg ভরের বস্তুর ওপর প্রয়োগ করলে ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a = F/m = 25/5 = 5 m/s²।

অন্যগুলো কেন নয়:
- **ক:** আবার ভাগ করো।
- **গ:** A common slip value — recheck each step.
- **ঘ:** a = F/m।

> F = ma।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 N বল 10 kg ভরের বস্তুর ওপর প্রয়োগ করলে ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"200 m/s²"},{"key":"b","text":"2 m/s²"},{"key":"c","text":"10 m/s²"},{"key":"d","text":"4 m/s²"}]$j$::jsonb, 'engine:HP1.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$20 N বল 10 kg ভরের বস্তুর ওপর প্রয়োগ করলে ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a = F/m = 20/10 = 2 m/s²।

অন্যগুলো কেন নয়:
- **ক:** a = F/m।
- **গ:** a = F/m = 20/10।
- **ঘ:** আবার ভাগ করো।

> F = ma।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 kg ভরের একটি বস্তুতে 2 m/s² ত্বরণ সৃষ্টি করতে কত বল লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"16 N"},{"key":"b","text":"6 N"},{"key":"c","text":"8 N"},{"key":"d","text":"2 N"}]$j$::jsonb, 'engine:HP1.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$4 kg ভরের একটি বস্তুতে 2 m/s² ত্বরণ সৃষ্টি করতে কত বল লাগবে?$j$ and x.source_note = 'engine:HP1.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$F = ma = 4 × 2 = 8 N।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** F = ma।
- **ঘ:** F = ma, গুণ।

> F = ma।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$12 N বল 4 kg ভরের বস্তুর ওপর প্রয়োগ করলে ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"6 m/s²"},{"key":"b","text":"4 m/s²"},{"key":"c","text":"3 m/s²"},{"key":"d","text":"48 m/s²"}]$j$::jsonb, 'engine:HP1.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$12 N বল 4 kg ভরের বস্তুর ওপর প্রয়োগ করলে ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$a = F/m = 12/4 = 3 m/s²।

অন্যগুলো কেন নয়:
- **ক:** আবার ভাগ করো।
- **খ:** a = F/m = 12/4।
- **ঘ:** a = F/m।

> F = ma।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 kg ভরের একটি বস্তুতে 5 m/s² ত্বরণ সৃষ্টি করতে কত বল লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"490 N"},{"key":"b","text":"50 N"},{"key":"c","text":"2 N"},{"key":"d","text":"15 N"}]$j$::jsonb, 'engine:HP1.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$10 kg ভরের একটি বস্তুতে 5 m/s² ত্বরণ সৃষ্টি করতে কত বল লাগবে?$j$ and x.source_note = 'engine:HP1.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F = ma = 10 × 5 = 50 N।

অন্যগুলো কেন নয়:
- **ক:** g লাগবে না, F = ma।
- **গ:** F = ma, গুণ।
- **ঘ:** F = ma।

> F = ma।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$15 N বল 5 kg ভরের বস্তুর ওপর প্রয়োগ করলে ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"6 m/s²"},{"key":"b","text":"3 m/s²"},{"key":"c","text":"5 m/s²"},{"key":"d","text":"75 m/s²"}]$j$::jsonb, 'engine:HP1.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$15 N বল 5 kg ভরের বস্তুর ওপর প্রয়োগ করলে ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a = F/m = 15/5 = 3 m/s²।

অন্যগুলো কেন নয়:
- **ক:** আবার ভাগ করো।
- **গ:** a = F/m = 15/5।
- **ঘ:** a = F/m।

> F = ma।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি বস্তুতে 4 m/s² ত্বরণ সৃষ্টি করতে কত বল লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"4 N"},{"key":"b","text":"6 N"},{"key":"c","text":"16 N"},{"key":"d","text":"8 N"}]$j$::jsonb, 'engine:HP1.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি বস্তুতে 4 m/s² ত্বরণ সৃষ্টি করতে কত বল লাগবে?$j$ and x.source_note = 'engine:HP1.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F = ma = 2 × 4 = 8 N।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** F = ma।
- **গ:** A common slip value — recheck each step.

> F = ma।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$40 N বল 10 kg ভরের বস্তুর ওপর প্রয়োগ করলে ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"400 m/s²"},{"key":"b","text":"10 m/s²"},{"key":"c","text":"8 m/s²"},{"key":"d","text":"4 m/s²"}]$j$::jsonb, 'engine:HP1.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$40 N বল 10 kg ভরের বস্তুর ওপর প্রয়োগ করলে ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a = F/m = 40/10 = 4 m/s²।

অন্যগুলো কেন নয়:
- **ক:** a = F/m।
- **খ:** a = F/m = 40/10।
- **গ:** আবার ভাগ করো।

> F = ma।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 kg ভরের একটি বস্তুতে 4 m/s² ত্বরণ সৃষ্টি করতে কত বল লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"14 N"},{"key":"b","text":"392 N"},{"key":"c","text":"80 N"},{"key":"d","text":"40 N"}]$j$::jsonb, 'engine:HP1.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$10 kg ভরের একটি বস্তুতে 4 m/s² ত্বরণ সৃষ্টি করতে কত বল লাগবে?$j$ and x.source_note = 'engine:HP1.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F = ma = 10 × 4 = 40 N।

অন্যগুলো কেন নয়:
- **ক:** F = ma।
- **খ:** g লাগবে না, F = ma।
- **গ:** A common slip value — recheck each step.

> F = ma।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 N বল 5 kg ভরের বস্তুর ওপর প্রয়োগ করলে ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"5 m/s²"},{"key":"b","text":"4 m/s²"},{"key":"c","text":"100 m/s²"},{"key":"d","text":"8 m/s²"}]$j$::jsonb, 'engine:HP1.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$20 N বল 5 kg ভরের বস্তুর ওপর প্রয়োগ করলে ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a = F/m = 20/5 = 4 m/s²।

অন্যগুলো কেন নয়:
- **ক:** a = F/m = 20/5।
- **গ:** a = F/m।
- **ঘ:** আবার ভাগ করো।

> F = ma।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$8 N বল 2 kg ভরের বস্তুর ওপর প্রয়োগ করলে ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"16 m/s²"},{"key":"b","text":"2 m/s²"},{"key":"c","text":"8 m/s²"},{"key":"d","text":"4 m/s²"}]$j$::jsonb, 'engine:HP1.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$8 N বল 2 kg ভরের বস্তুর ওপর প্রয়োগ করলে ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a = F/m = 8/2 = 4 m/s²।

অন্যগুলো কেন নয়:
- **ক:** a = F/m।
- **খ:** a = F/m = 8/2।
- **গ:** আবার ভাগ করো।

> F = ma।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 N বল 2 kg ভরের বস্তুর ওপর প্রয়োগ করলে ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"3 m/s²"},{"key":"b","text":"6 m/s²"},{"key":"c","text":"12 m/s²"},{"key":"d","text":"2 m/s²"}]$j$::jsonb, 'engine:HP1.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$6 N বল 2 kg ভরের বস্তুর ওপর প্রয়োগ করলে ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a = F/m = 6/2 = 3 m/s²।

অন্যগুলো কেন নয়:
- **খ:** আবার ভাগ করো।
- **গ:** a = F/m।
- **ঘ:** a = F/m = 6/2।

> F = ma।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 N বল 10 kg ভরের বস্তুর ওপর প্রয়োগ করলে ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"500 m/s²"},{"key":"b","text":"6 m/s²"},{"key":"c","text":"5 m/s²"},{"key":"d","text":"10 m/s²"}]$j$::jsonb, 'engine:HP1.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$50 N বল 10 kg ভরের বস্তুর ওপর প্রয়োগ করলে ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$a = F/m = 50/10 = 5 m/s²।

অন্যগুলো কেন নয়:
- **ক:** a = F/m।
- **খ:** A common slip value — recheck each step.
- **ঘ:** a = F/m = 50/10।

> F = ma।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 kg ভরের একটি বস্তুতে 4 m/s² ত্বরণ সৃষ্টি করতে কত বল লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"1 N"},{"key":"b","text":"16 N"},{"key":"c","text":"32 N"},{"key":"d","text":"8 N"}]$j$::jsonb, 'engine:HP1.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$4 kg ভরের একটি বস্তুতে 4 m/s² ত্বরণ সৃষ্টি করতে কত বল লাগবে?$j$ and x.source_note = 'engine:HP1.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F = ma = 4 × 4 = 16 N।

অন্যগুলো কেন নয়:
- **ক:** F = ma, গুণ।
- **গ:** A common slip value — recheck each step.
- **ঘ:** F = ma।

> F = ma।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.4.1.t002', pg_temp.tid('phy1', 4, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.4.1.t002","topic":1,"level":2,"vars":{"m":{"set":[50,60,70]},"a":{"set":[1.2,2.2,4.2]}},"variants":[{"stems":["{m} kg ভরের একজন লোক লিফটে দাঁড়িয়ে আছে। লিফট {a} m/s² ত্বরণে উপরে উঠলে মেঝের প্রতিক্রিয়া বল কত? (g = 9.8 m/s²)"],"answer":"m*(9.8+a)","unit":"N","format":"auto","distractors":[{"expr":"m*(9.8-a)","why":"উপরে ত্বরণ → আপাত ওজন বাড়ে: R = m(g + a)।"},{"expr":"m*9.8","why":"এটা স্থির লিফটে।"},{"expr":"m*a","why":"R − mg = ma।"}],"solution":["R − mg = ma → R = m(g + a)।","= {m} × {=9.8+a} = {=m*(9.8+a)} N।"]},{"stems":["{m} kg ভরের একজন লোক লিফটে দাঁড়িয়ে আছে। লিফট {a} m/s² ত্বরণে নিচে নামলে মেঝের প্রতিক্রিয়া বল কত? (g = 9.8 m/s²)"],"answer":"m*(9.8-a)","unit":"N","format":"auto","distractors":[{"expr":"m*(9.8+a)","why":"নিচে ত্বরণ → আপাত ওজন কমে।"},{"expr":"m*9.8","why":"লিফট ত্বরিত।"},{"expr":"0","why":"শূন্য শুধু মুক্তভাবে পড়লে (a = g)।"}],"solution":["mg − R = ma → R = m(g − a)।","= {m} × {=9.8-a} = {=m*(9.8-a)} N।"]}],"concept":["লিফট: উপরে ত্বরণে R = m(g + a), নিচে R = m(g − a)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60 kg ভরের একজন লোক লিফটে দাঁড়িয়ে আছে। লিফট 1.2 m/s² ত্বরণে উপরে উঠলে মেঝের প্রতিক্রিয়া বল কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"516 N"},{"key":"b","text":"660 N"},{"key":"c","text":"72 N"},{"key":"d","text":"588 N"}]$j$::jsonb, 'engine:HP1.4.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$60 kg ভরের একজন লোক লিফটে দাঁড়িয়ে আছে। লিফট 1.2 m/s² ত্বরণে উপরে উঠলে মেঝের প্রতিক্রিয়া বল কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R − mg = ma → R = m(g + a)।
= 60 × 11 = 660 N।

অন্যগুলো কেন নয়:
- **ক:** উপরে ত্বরণ → আপাত ওজন বাড়ে: R = m(g + a)।
- **গ:** R − mg = ma।
- **ঘ:** এটা স্থির লিফটে।

> লিফট: উপরে ত্বরণে R = m(g + a), নিচে R = m(g − a)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$70 kg ভরের একজন লোক লিফটে দাঁড়িয়ে আছে। লিফট 4.2 m/s² ত্বরণে নিচে নামলে মেঝের প্রতিক্রিয়া বল কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"392 N"},{"key":"b","text":"0 N"},{"key":"c","text":"686 N"},{"key":"d","text":"980 N"}]$j$::jsonb, 'engine:HP1.4.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$70 kg ভরের একজন লোক লিফটে দাঁড়িয়ে আছে। লিফট 4.2 m/s² ত্বরণে নিচে নামলে মেঝের প্রতিক্রিয়া বল কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$mg − R = ma → R = m(g − a)।
= 70 × 5.6 = 392 N।

অন্যগুলো কেন নয়:
- **খ:** শূন্য শুধু মুক্তভাবে পড়লে (a = g)।
- **গ:** লিফট ত্বরিত।
- **ঘ:** নিচে ত্বরণ → আপাত ওজন কমে।

> লিফট: উপরে ত্বরণে R = m(g + a), নিচে R = m(g − a)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60 kg ভরের একজন লোক লিফটে দাঁড়িয়ে আছে। লিফট 1.2 m/s² ত্বরণে উপরে উঠলে মেঝের প্রতিক্রিয়া বল কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"588 N"},{"key":"b","text":"660 N"},{"key":"c","text":"72 N"},{"key":"d","text":"516 N"}]$j$::jsonb, 'engine:HP1.4.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$60 kg ভরের একজন লোক লিফটে দাঁড়িয়ে আছে। লিফট 1.2 m/s² ত্বরণে উপরে উঠলে মেঝের প্রতিক্রিয়া বল কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R − mg = ma → R = m(g + a)।
= 60 × 11 = 660 N।

অন্যগুলো কেন নয়:
- **ক:** এটা স্থির লিফটে।
- **গ:** R − mg = ma।
- **ঘ:** উপরে ত্বরণ → আপাত ওজন বাড়ে: R = m(g + a)।

> লিফট: উপরে ত্বরণে R = m(g + a), নিচে R = m(g − a)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$70 kg ভরের একজন লোক লিফটে দাঁড়িয়ে আছে। লিফট 1.2 m/s² ত্বরণে উপরে উঠলে মেঝের প্রতিক্রিয়া বল কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"84 N"},{"key":"b","text":"770 N"},{"key":"c","text":"686 N"},{"key":"d","text":"602 N"}]$j$::jsonb, 'engine:HP1.4.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$70 kg ভরের একজন লোক লিফটে দাঁড়িয়ে আছে। লিফট 1.2 m/s² ত্বরণে উপরে উঠলে মেঝের প্রতিক্রিয়া বল কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R − mg = ma → R = m(g + a)।
= 70 × 11 = 770 N।

অন্যগুলো কেন নয়:
- **ক:** R − mg = ma।
- **গ:** এটা স্থির লিফটে।
- **ঘ:** উপরে ত্বরণ → আপাত ওজন বাড়ে: R = m(g + a)।

> লিফট: উপরে ত্বরণে R = m(g + a), নিচে R = m(g − a)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$70 kg ভরের একজন লোক লিফটে দাঁড়িয়ে আছে। লিফট 2.2 m/s² ত্বরণে উপরে উঠলে মেঝের প্রতিক্রিয়া বল কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"840 N"},{"key":"b","text":"532 N"},{"key":"c","text":"154 N"},{"key":"d","text":"686 N"}]$j$::jsonb, 'engine:HP1.4.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$70 kg ভরের একজন লোক লিফটে দাঁড়িয়ে আছে। লিফট 2.2 m/s² ত্বরণে উপরে উঠলে মেঝের প্রতিক্রিয়া বল কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R − mg = ma → R = m(g + a)।
= 70 × 12 = 840 N।

অন্যগুলো কেন নয়:
- **খ:** উপরে ত্বরণ → আপাত ওজন বাড়ে: R = m(g + a)।
- **গ:** R − mg = ma।
- **ঘ:** এটা স্থির লিফটে।

> লিফট: উপরে ত্বরণে R = m(g + a), নিচে R = m(g − a)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 kg ভরের একজন লোক লিফটে দাঁড়িয়ে আছে। লিফট 2.2 m/s² ত্বরণে নিচে নামলে মেঝের প্রতিক্রিয়া বল কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"380 N"},{"key":"b","text":"600 N"},{"key":"c","text":"0 N"},{"key":"d","text":"490 N"}]$j$::jsonb, 'engine:HP1.4.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$50 kg ভরের একজন লোক লিফটে দাঁড়িয়ে আছে। লিফট 2.2 m/s² ত্বরণে নিচে নামলে মেঝের প্রতিক্রিয়া বল কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$mg − R = ma → R = m(g − a)।
= 50 × 7.6 = 380 N।

অন্যগুলো কেন নয়:
- **খ:** নিচে ত্বরণ → আপাত ওজন কমে।
- **গ:** শূন্য শুধু মুক্তভাবে পড়লে (a = g)।
- **ঘ:** লিফট ত্বরিত।

> লিফট: উপরে ত্বরণে R = m(g + a), নিচে R = m(g − a)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60 kg ভরের একজন লোক লিফটে দাঁড়িয়ে আছে। লিফট 2.2 m/s² ত্বরণে নিচে নামলে মেঝের প্রতিক্রিয়া বল কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"720 N"},{"key":"b","text":"0 N"},{"key":"c","text":"456 N"},{"key":"d","text":"588 N"}]$j$::jsonb, 'engine:HP1.4.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$60 kg ভরের একজন লোক লিফটে দাঁড়িয়ে আছে। লিফট 2.2 m/s² ত্বরণে নিচে নামলে মেঝের প্রতিক্রিয়া বল কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$mg − R = ma → R = m(g − a)।
= 60 × 7.6 = 456 N।

অন্যগুলো কেন নয়:
- **ক:** নিচে ত্বরণ → আপাত ওজন কমে।
- **খ:** শূন্য শুধু মুক্তভাবে পড়লে (a = g)।
- **ঘ:** লিফট ত্বরিত।

> লিফট: উপরে ত্বরণে R = m(g + a), নিচে R = m(g − a)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$70 kg ভরের একজন লোক লিফটে দাঁড়িয়ে আছে। লিফট 2.2 m/s² ত্বরণে নিচে নামলে মেঝের প্রতিক্রিয়া বল কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0 N"},{"key":"b","text":"532 N"},{"key":"c","text":"686 N"},{"key":"d","text":"840 N"}]$j$::jsonb, 'engine:HP1.4.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$70 kg ভরের একজন লোক লিফটে দাঁড়িয়ে আছে। লিফট 2.2 m/s² ত্বরণে নিচে নামলে মেঝের প্রতিক্রিয়া বল কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$mg − R = ma → R = m(g − a)।
= 70 × 7.6 = 532 N।

অন্যগুলো কেন নয়:
- **ক:** শূন্য শুধু মুক্তভাবে পড়লে (a = g)।
- **গ:** লিফট ত্বরিত।
- **ঘ:** নিচে ত্বরণ → আপাত ওজন কমে।

> লিফট: উপরে ত্বরণে R = m(g + a), নিচে R = m(g − a)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60 kg ভরের একজন লোক লিফটে দাঁড়িয়ে আছে। লিফট 1.2 m/s² ত্বরণে নিচে নামলে মেঝের প্রতিক্রিয়া বল কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0 N"},{"key":"b","text":"588 N"},{"key":"c","text":"516 N"},{"key":"d","text":"660 N"}]$j$::jsonb, 'engine:HP1.4.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$60 kg ভরের একজন লোক লিফটে দাঁড়িয়ে আছে। লিফট 1.2 m/s² ত্বরণে নিচে নামলে মেঝের প্রতিক্রিয়া বল কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$mg − R = ma → R = m(g − a)।
= 60 × 8.6 = 516 N।

অন্যগুলো কেন নয়:
- **ক:** শূন্য শুধু মুক্তভাবে পড়লে (a = g)।
- **খ:** লিফট ত্বরিত।
- **ঘ:** নিচে ত্বরণ → আপাত ওজন কমে।

> লিফট: উপরে ত্বরণে R = m(g + a), নিচে R = m(g − a)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60 kg ভরের একজন লোক লিফটে দাঁড়িয়ে আছে। লিফট 1.2 m/s² ত্বরণে উপরে উঠলে মেঝের প্রতিক্রিয়া বল কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"660 N"},{"key":"b","text":"516 N"},{"key":"c","text":"588 N"},{"key":"d","text":"72 N"}]$j$::jsonb, 'engine:HP1.4.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$60 kg ভরের একজন লোক লিফটে দাঁড়িয়ে আছে। লিফট 1.2 m/s² ত্বরণে উপরে উঠলে মেঝের প্রতিক্রিয়া বল কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R − mg = ma → R = m(g + a)।
= 60 × 11 = 660 N।

অন্যগুলো কেন নয়:
- **খ:** উপরে ত্বরণ → আপাত ওজন বাড়ে: R = m(g + a)।
- **গ:** এটা স্থির লিফটে।
- **ঘ:** R − mg = ma।

> লিফট: উপরে ত্বরণে R = m(g + a), নিচে R = m(g − a)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$70 kg ভরের একজন লোক লিফটে দাঁড়িয়ে আছে। লিফট 1.2 m/s² ত্বরণে নিচে নামলে মেঝের প্রতিক্রিয়া বল কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"686 N"},{"key":"b","text":"0 N"},{"key":"c","text":"770 N"},{"key":"d","text":"602 N"}]$j$::jsonb, 'engine:HP1.4.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$70 kg ভরের একজন লোক লিফটে দাঁড়িয়ে আছে। লিফট 1.2 m/s² ত্বরণে নিচে নামলে মেঝের প্রতিক্রিয়া বল কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$mg − R = ma → R = m(g − a)।
= 70 × 8.6 = 602 N।

অন্যগুলো কেন নয়:
- **ক:** লিফট ত্বরিত।
- **খ:** শূন্য শুধু মুক্তভাবে পড়লে (a = g)।
- **গ:** নিচে ত্বরণ → আপাত ওজন কমে।

> লিফট: উপরে ত্বরণে R = m(g + a), নিচে R = m(g − a)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$70 kg ভরের একজন লোক লিফটে দাঁড়িয়ে আছে। লিফট 4.2 m/s² ত্বরণে নিচে নামলে মেঝের প্রতিক্রিয়া বল কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"686 N"},{"key":"b","text":"980 N"},{"key":"c","text":"392 N"},{"key":"d","text":"0 N"}]$j$::jsonb, 'engine:HP1.4.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$70 kg ভরের একজন লোক লিফটে দাঁড়িয়ে আছে। লিফট 4.2 m/s² ত্বরণে নিচে নামলে মেঝের প্রতিক্রিয়া বল কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$mg − R = ma → R = m(g − a)।
= 70 × 5.6 = 392 N।

অন্যগুলো কেন নয়:
- **ক:** লিফট ত্বরিত।
- **খ:** নিচে ত্বরণ → আপাত ওজন কমে।
- **ঘ:** শূন্য শুধু মুক্তভাবে পড়লে (a = g)।

> লিফট: উপরে ত্বরণে R = m(g + a), নিচে R = m(g − a)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60 kg ভরের একজন লোক লিফটে দাঁড়িয়ে আছে। লিফট 2.2 m/s² ত্বরণে নিচে নামলে মেঝের প্রতিক্রিয়া বল কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0 N"},{"key":"b","text":"588 N"},{"key":"c","text":"720 N"},{"key":"d","text":"456 N"}]$j$::jsonb, 'engine:HP1.4.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$60 kg ভরের একজন লোক লিফটে দাঁড়িয়ে আছে। লিফট 2.2 m/s² ত্বরণে নিচে নামলে মেঝের প্রতিক্রিয়া বল কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$mg − R = ma → R = m(g − a)।
= 60 × 7.6 = 456 N।

অন্যগুলো কেন নয়:
- **ক:** শূন্য শুধু মুক্তভাবে পড়লে (a = g)।
- **খ:** লিফট ত্বরিত।
- **গ:** নিচে ত্বরণ → আপাত ওজন কমে।

> লিফট: উপরে ত্বরণে R = m(g + a), নিচে R = m(g − a)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60 kg ভরের একজন লোক লিফটে দাঁড়িয়ে আছে। লিফট 2.2 m/s² ত্বরণে নিচে নামলে মেঝের প্রতিক্রিয়া বল কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"588 N"},{"key":"b","text":"0 N"},{"key":"c","text":"720 N"},{"key":"d","text":"456 N"}]$j$::jsonb, 'engine:HP1.4.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$60 kg ভরের একজন লোক লিফটে দাঁড়িয়ে আছে। লিফট 2.2 m/s² ত্বরণে নিচে নামলে মেঝের প্রতিক্রিয়া বল কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$mg − R = ma → R = m(g − a)।
= 60 × 7.6 = 456 N।

অন্যগুলো কেন নয়:
- **ক:** লিফট ত্বরিত।
- **খ:** শূন্য শুধু মুক্তভাবে পড়লে (a = g)।
- **গ:** নিচে ত্বরণ → আপাত ওজন কমে।

> লিফট: উপরে ত্বরণে R = m(g + a), নিচে R = m(g − a)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 kg ভরের একজন লোক লিফটে দাঁড়িয়ে আছে। লিফট 2.2 m/s² ত্বরণে উপরে উঠলে মেঝের প্রতিক্রিয়া বল কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"490 N"},{"key":"b","text":"110 N"},{"key":"c","text":"380 N"},{"key":"d","text":"600 N"}]$j$::jsonb, 'engine:HP1.4.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$50 kg ভরের একজন লোক লিফটে দাঁড়িয়ে আছে। লিফট 2.2 m/s² ত্বরণে উপরে উঠলে মেঝের প্রতিক্রিয়া বল কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$R − mg = ma → R = m(g + a)।
= 50 × 12 = 600 N।

অন্যগুলো কেন নয়:
- **ক:** এটা স্থির লিফটে।
- **খ:** R − mg = ma।
- **গ:** উপরে ত্বরণ → আপাত ওজন বাড়ে: R = m(g + a)।

> লিফট: উপরে ত্বরণে R = m(g + a), নিচে R = m(g − a)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$70 kg ভরের একজন লোক লিফটে দাঁড়িয়ে আছে। লিফট 4.2 m/s² ত্বরণে উপরে উঠলে মেঝের প্রতিক্রিয়া বল কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"686 N"},{"key":"b","text":"294 N"},{"key":"c","text":"980 N"},{"key":"d","text":"392 N"}]$j$::jsonb, 'engine:HP1.4.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$70 kg ভরের একজন লোক লিফটে দাঁড়িয়ে আছে। লিফট 4.2 m/s² ত্বরণে উপরে উঠলে মেঝের প্রতিক্রিয়া বল কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R − mg = ma → R = m(g + a)।
= 70 × 14 = 980 N।

অন্যগুলো কেন নয়:
- **ক:** এটা স্থির লিফটে।
- **খ:** R − mg = ma।
- **ঘ:** উপরে ত্বরণ → আপাত ওজন বাড়ে: R = m(g + a)।

> লিফট: উপরে ত্বরণে R = m(g + a), নিচে R = m(g − a)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 kg ভরের একজন লোক লিফটে দাঁড়িয়ে আছে। লিফট 1.2 m/s² ত্বরণে উপরে উঠলে মেঝের প্রতিক্রিয়া বল কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"550 N"},{"key":"b","text":"490 N"},{"key":"c","text":"60 N"},{"key":"d","text":"430 N"}]$j$::jsonb, 'engine:HP1.4.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$50 kg ভরের একজন লোক লিফটে দাঁড়িয়ে আছে। লিফট 1.2 m/s² ত্বরণে উপরে উঠলে মেঝের প্রতিক্রিয়া বল কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R − mg = ma → R = m(g + a)।
= 50 × 11 = 550 N।

অন্যগুলো কেন নয়:
- **খ:** এটা স্থির লিফটে।
- **গ:** R − mg = ma।
- **ঘ:** উপরে ত্বরণ → আপাত ওজন বাড়ে: R = m(g + a)।

> লিফট: উপরে ত্বরণে R = m(g + a), নিচে R = m(g − a)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$70 kg ভরের একজন লোক লিফটে দাঁড়িয়ে আছে। লিফট 2.2 m/s² ত্বরণে নিচে নামলে মেঝের প্রতিক্রিয়া বল কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0 N"},{"key":"b","text":"686 N"},{"key":"c","text":"532 N"},{"key":"d","text":"840 N"}]$j$::jsonb, 'engine:HP1.4.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$70 kg ভরের একজন লোক লিফটে দাঁড়িয়ে আছে। লিফট 2.2 m/s² ত্বরণে নিচে নামলে মেঝের প্রতিক্রিয়া বল কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$mg − R = ma → R = m(g − a)।
= 70 × 7.6 = 532 N।

অন্যগুলো কেন নয়:
- **ক:** শূন্য শুধু মুক্তভাবে পড়লে (a = g)।
- **খ:** লিফট ত্বরিত।
- **ঘ:** নিচে ত্বরণ → আপাত ওজন কমে।

> লিফট: উপরে ত্বরণে R = m(g + a), নিচে R = m(g − a)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$70 kg ভরের একজন লোক লিফটে দাঁড়িয়ে আছে। লিফট 4.2 m/s² ত্বরণে উপরে উঠলে মেঝের প্রতিক্রিয়া বল কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"980 N"},{"key":"b","text":"686 N"},{"key":"c","text":"392 N"},{"key":"d","text":"294 N"}]$j$::jsonb, 'engine:HP1.4.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$70 kg ভরের একজন লোক লিফটে দাঁড়িয়ে আছে। লিফট 4.2 m/s² ত্বরণে উপরে উঠলে মেঝের প্রতিক্রিয়া বল কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R − mg = ma → R = m(g + a)।
= 70 × 14 = 980 N।

অন্যগুলো কেন নয়:
- **খ:** এটা স্থির লিফটে।
- **গ:** উপরে ত্বরণ → আপাত ওজন বাড়ে: R = m(g + a)।
- **ঘ:** R − mg = ma।

> লিফট: উপরে ত্বরণে R = m(g + a), নিচে R = m(g − a)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60 kg ভরের একজন লোক লিফটে দাঁড়িয়ে আছে। লিফট 1.2 m/s² ত্বরণে নিচে নামলে মেঝের প্রতিক্রিয়া বল কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0 N"},{"key":"b","text":"516 N"},{"key":"c","text":"660 N"},{"key":"d","text":"588 N"}]$j$::jsonb, 'engine:HP1.4.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$60 kg ভরের একজন লোক লিফটে দাঁড়িয়ে আছে। লিফট 1.2 m/s² ত্বরণে নিচে নামলে মেঝের প্রতিক্রিয়া বল কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$mg − R = ma → R = m(g − a)।
= 60 × 8.6 = 516 N।

অন্যগুলো কেন নয়:
- **ক:** শূন্য শুধু মুক্তভাবে পড়লে (a = g)।
- **গ:** নিচে ত্বরণ → আপাত ওজন কমে।
- **ঘ:** লিফট ত্বরিত।

> লিফট: উপরে ত্বরণে R = m(g + a), নিচে R = m(g − a)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.4.1.p001', pg_temp.tid('phy1', 4, 1), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HP1.4.1.p001","topic":1,"level":2,"stems":{"pick_true":["নিউটনের গতিসূত্র সম্পর্কে কোনটি সঠিক?"],"pick_false":["নিউটনের গতিসূত্র সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"প্রথম সূত্র থেকে বলের সংজ্ঞা ও জড়তার ধারণা পাওয়া যায়।","why":"বল না থাকলে অবস্থা বদলায় না।"},{"text":"ক্রিয়া ও প্রতিক্রিয়া ভিন্ন বস্তুর ওপর কাজ করে।","why":"তাই কাটাকাটি হয় না।"},{"text":"দ্বিতীয় সূত্র থেকে F = ma পাওয়া যায়।","why":"ভরবেগের পরিবর্তনের হার = বল।"},{"text":"চলন্ত বাস হঠাৎ থামলে যাত্রী সামনে ঝুঁকে পড়ে — গতি জড়তা।","why":"শরীরের উপরের অংশ চলতে চায়।"}],"false":[{"text":"ক্রিয়া ও প্রতিক্রিয়া একই বস্তুর ওপর কাজ করে।","why":"ভিন্ন বস্তুর ওপর।"},{"text":"বল না থাকলে বস্তু অবশ্যই থেমে যায়।","why":"সমবেগে চলতে থাকে।"},{"text":"ভর বেশি হলে জড়তা কম।","why":"ভর জড়তার পরিমাপ — বেশি ভর, বেশি জড়তা।"},{"text":"প্রতিক্রিয়া বল ক্রিয়া বলের চেয়ে ছোট।","why":"সমান ও বিপরীত।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিউটনের গতিসূত্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ক্রিয়া ও প্রতিক্রিয়া ভিন্ন বস্তুর ওপর কাজ করে।"},{"key":"b","text":"বল না থাকলে বস্তু অবশ্যই থেমে যায়।"},{"key":"c","text":"ভর বেশি হলে জড়তা কম।"},{"key":"d","text":"ক্রিয়া ও প্রতিক্রিয়া একই বস্তুর ওপর কাজ করে।"}]$j$::jsonb, 'engine:HP1.4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$নিউটনের গতিসূত্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.4.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: তাই কাটাকাটি হয় না।

অন্যগুলো কেন নয়:
- **খ:** False: সমবেগে চলতে থাকে।
- **গ:** False: ভর জড়তার পরিমাপ — বেশি ভর, বেশি জড়তা।
- **ঘ:** False: ভিন্ন বস্তুর ওপর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিউটনের গতিসূত্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ক্রিয়া ও প্রতিক্রিয়া একই বস্তুর ওপর কাজ করে।"},{"key":"b","text":"বল না থাকলে বস্তু অবশ্যই থেমে যায়।"},{"key":"c","text":"ভর বেশি হলে জড়তা কম।"},{"key":"d","text":"চলন্ত বাস হঠাৎ থামলে যাত্রী সামনে ঝুঁকে পড়ে — গতি জড়তা।"}]$j$::jsonb, 'engine:HP1.4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$নিউটনের গতিসূত্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.4.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: শরীরের উপরের অংশ চলতে চায়।

অন্যগুলো কেন নয়:
- **ক:** False: ভিন্ন বস্তুর ওপর।
- **খ:** False: সমবেগে চলতে থাকে।
- **গ:** False: ভর জড়তার পরিমাপ — বেশি ভর, বেশি জড়তা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিউটনের গতিসূত্র সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ক্রিয়া ও প্রতিক্রিয়া একই বস্তুর ওপর কাজ করে।"},{"key":"b","text":"প্রথম সূত্র থেকে বলের সংজ্ঞা ও জড়তার ধারণা পাওয়া যায়।"},{"key":"c","text":"চলন্ত বাস হঠাৎ থামলে যাত্রী সামনে ঝুঁকে পড়ে — গতি জড়তা।"},{"key":"d","text":"দ্বিতীয় সূত্র থেকে F = ma পাওয়া যায়।"}]$j$::jsonb, 'engine:HP1.4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$নিউটনের গতিসূত্র সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.4.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: ভিন্ন বস্তুর ওপর।

অন্যগুলো কেন নয়:
- **খ:** True: বল না থাকলে অবস্থা বদলায় না।
- **গ:** True: শরীরের উপরের অংশ চলতে চায়।
- **ঘ:** True: ভরবেগের পরিবর্তনের হার = বল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিউটনের গতিসূত্র সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"প্রতিক্রিয়া বল ক্রিয়া বলের চেয়ে ছোট।"},{"key":"b","text":"চলন্ত বাস হঠাৎ থামলে যাত্রী সামনে ঝুঁকে পড়ে — গতি জড়তা।"},{"key":"c","text":"প্রথম সূত্র থেকে বলের সংজ্ঞা ও জড়তার ধারণা পাওয়া যায়।"},{"key":"d","text":"ক্রিয়া ও প্রতিক্রিয়া ভিন্ন বস্তুর ওপর কাজ করে।"}]$j$::jsonb, 'engine:HP1.4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$নিউটনের গতিসূত্র সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.4.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: সমান ও বিপরীত।

অন্যগুলো কেন নয়:
- **খ:** True: শরীরের উপরের অংশ চলতে চায়।
- **গ:** True: বল না থাকলে অবস্থা বদলায় না।
- **ঘ:** True: তাই কাটাকাটি হয় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিউটনের গতিসূত্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"প্রতিক্রিয়া বল ক্রিয়া বলের চেয়ে ছোট।"},{"key":"b","text":"চলন্ত বাস হঠাৎ থামলে যাত্রী সামনে ঝুঁকে পড়ে — গতি জড়তা।"},{"key":"c","text":"বল না থাকলে বস্তু অবশ্যই থেমে যায়।"},{"key":"d","text":"ক্রিয়া ও প্রতিক্রিয়া একই বস্তুর ওপর কাজ করে।"}]$j$::jsonb, 'engine:HP1.4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$নিউটনের গতিসূত্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.4.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: শরীরের উপরের অংশ চলতে চায়।

অন্যগুলো কেন নয়:
- **ক:** False: সমান ও বিপরীত।
- **গ:** False: সমবেগে চলতে থাকে।
- **ঘ:** False: ভিন্ন বস্তুর ওপর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিউটনের গতিসূত্র সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"প্রথম সূত্র থেকে বলের সংজ্ঞা ও জড়তার ধারণা পাওয়া যায়।"},{"key":"b","text":"দ্বিতীয় সূত্র থেকে F = ma পাওয়া যায়।"},{"key":"c","text":"বল না থাকলে বস্তু অবশ্যই থেমে যায়।"},{"key":"d","text":"ক্রিয়া ও প্রতিক্রিয়া ভিন্ন বস্তুর ওপর কাজ করে।"}]$j$::jsonb, 'engine:HP1.4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$নিউটনের গতিসূত্র সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.4.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: সমবেগে চলতে থাকে।

অন্যগুলো কেন নয়:
- **ক:** True: বল না থাকলে অবস্থা বদলায় না।
- **খ:** True: ভরবেগের পরিবর্তনের হার = বল।
- **ঘ:** True: তাই কাটাকাটি হয় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিউটনের গতিসূত্র সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"চলন্ত বাস হঠাৎ থামলে যাত্রী সামনে ঝুঁকে পড়ে — গতি জড়তা।"},{"key":"b","text":"দ্বিতীয় সূত্র থেকে F = ma পাওয়া যায়।"},{"key":"c","text":"বল না থাকলে বস্তু অবশ্যই থেমে যায়।"},{"key":"d","text":"প্রথম সূত্র থেকে বলের সংজ্ঞা ও জড়তার ধারণা পাওয়া যায়।"}]$j$::jsonb, 'engine:HP1.4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$নিউটনের গতিসূত্র সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.4.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: সমবেগে চলতে থাকে।

অন্যগুলো কেন নয়:
- **ক:** True: শরীরের উপরের অংশ চলতে চায়।
- **খ:** True: ভরবেগের পরিবর্তনের হার = বল।
- **ঘ:** True: বল না থাকলে অবস্থা বদলায় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিউটনের গতিসূত্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ক্রিয়া ও প্রতিক্রিয়া একই বস্তুর ওপর কাজ করে।"},{"key":"b","text":"প্রতিক্রিয়া বল ক্রিয়া বলের চেয়ে ছোট।"},{"key":"c","text":"প্রথম সূত্র থেকে বলের সংজ্ঞা ও জড়তার ধারণা পাওয়া যায়।"},{"key":"d","text":"বল না থাকলে বস্তু অবশ্যই থেমে যায়।"}]$j$::jsonb, 'engine:HP1.4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$নিউটনের গতিসূত্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.4.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: বল না থাকলে অবস্থা বদলায় না।

অন্যগুলো কেন নয়:
- **ক:** False: ভিন্ন বস্তুর ওপর।
- **খ:** False: সমান ও বিপরীত।
- **ঘ:** False: সমবেগে চলতে থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিউটনের গতিসূত্র সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"চলন্ত বাস হঠাৎ থামলে যাত্রী সামনে ঝুঁকে পড়ে — গতি জড়তা।"},{"key":"b","text":"প্রথম সূত্র থেকে বলের সংজ্ঞা ও জড়তার ধারণা পাওয়া যায়।"},{"key":"c","text":"বল না থাকলে বস্তু অবশ্যই থেমে যায়।"},{"key":"d","text":"দ্বিতীয় সূত্র থেকে F = ma পাওয়া যায়।"}]$j$::jsonb, 'engine:HP1.4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$নিউটনের গতিসূত্র সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.4.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: সমবেগে চলতে থাকে।

অন্যগুলো কেন নয়:
- **ক:** True: শরীরের উপরের অংশ চলতে চায়।
- **খ:** True: বল না থাকলে অবস্থা বদলায় না।
- **ঘ:** True: ভরবেগের পরিবর্তনের হার = বল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিউটনের গতিসূত্র সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"প্রথম সূত্র থেকে বলের সংজ্ঞা ও জড়তার ধারণা পাওয়া যায়।"},{"key":"b","text":"দ্বিতীয় সূত্র থেকে F = ma পাওয়া যায়।"},{"key":"c","text":"প্রতিক্রিয়া বল ক্রিয়া বলের চেয়ে ছোট।"},{"key":"d","text":"ক্রিয়া ও প্রতিক্রিয়া ভিন্ন বস্তুর ওপর কাজ করে।"}]$j$::jsonb, 'engine:HP1.4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$নিউটনের গতিসূত্র সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.4.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: সমান ও বিপরীত।

অন্যগুলো কেন নয়:
- **ক:** True: বল না থাকলে অবস্থা বদলায় না।
- **খ:** True: ভরবেগের পরিবর্তনের হার = বল।
- **ঘ:** True: তাই কাটাকাটি হয় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিউটনের গতিসূত্র সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ক্রিয়া ও প্রতিক্রিয়া একই বস্তুর ওপর কাজ করে।"},{"key":"b","text":"ক্রিয়া ও প্রতিক্রিয়া ভিন্ন বস্তুর ওপর কাজ করে।"},{"key":"c","text":"চলন্ত বাস হঠাৎ থামলে যাত্রী সামনে ঝুঁকে পড়ে — গতি জড়তা।"},{"key":"d","text":"প্রথম সূত্র থেকে বলের সংজ্ঞা ও জড়তার ধারণা পাওয়া যায়।"}]$j$::jsonb, 'engine:HP1.4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$নিউটনের গতিসূত্র সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.4.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: ভিন্ন বস্তুর ওপর।

অন্যগুলো কেন নয়:
- **খ:** True: তাই কাটাকাটি হয় না।
- **গ:** True: শরীরের উপরের অংশ চলতে চায়।
- **ঘ:** True: বল না থাকলে অবস্থা বদলায় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিউটনের গতিসূত্র সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"প্রতিক্রিয়া বল ক্রিয়া বলের চেয়ে ছোট।"},{"key":"b","text":"দ্বিতীয় সূত্র থেকে F = ma পাওয়া যায়।"},{"key":"c","text":"প্রথম সূত্র থেকে বলের সংজ্ঞা ও জড়তার ধারণা পাওয়া যায়।"},{"key":"d","text":"চলন্ত বাস হঠাৎ থামলে যাত্রী সামনে ঝুঁকে পড়ে — গতি জড়তা।"}]$j$::jsonb, 'engine:HP1.4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$নিউটনের গতিসূত্র সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.4.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: সমান ও বিপরীত।

অন্যগুলো কেন নয়:
- **খ:** True: ভরবেগের পরিবর্তনের হার = বল।
- **গ:** True: বল না থাকলে অবস্থা বদলায় না।
- **ঘ:** True: শরীরের উপরের অংশ চলতে চায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিউটনের গতিসূত্র সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ক্রিয়া ও প্রতিক্রিয়া ভিন্ন বস্তুর ওপর কাজ করে।"},{"key":"b","text":"প্রথম সূত্র থেকে বলের সংজ্ঞা ও জড়তার ধারণা পাওয়া যায়।"},{"key":"c","text":"দ্বিতীয় সূত্র থেকে F = ma পাওয়া যায়।"},{"key":"d","text":"বল না থাকলে বস্তু অবশ্যই থেমে যায়।"}]$j$::jsonb, 'engine:HP1.4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$নিউটনের গতিসূত্র সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.4.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: সমবেগে চলতে থাকে।

অন্যগুলো কেন নয়:
- **ক:** True: তাই কাটাকাটি হয় না।
- **খ:** True: বল না থাকলে অবস্থা বদলায় না।
- **গ:** True: ভরবেগের পরিবর্তনের হার = বল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিউটনের গতিসূত্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ক্রিয়া ও প্রতিক্রিয়া একই বস্তুর ওপর কাজ করে।"},{"key":"b","text":"প্রথম সূত্র থেকে বলের সংজ্ঞা ও জড়তার ধারণা পাওয়া যায়।"},{"key":"c","text":"বল না থাকলে বস্তু অবশ্যই থেমে যায়।"},{"key":"d","text":"ভর বেশি হলে জড়তা কম।"}]$j$::jsonb, 'engine:HP1.4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$নিউটনের গতিসূত্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.4.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: বল না থাকলে অবস্থা বদলায় না।

অন্যগুলো কেন নয়:
- **ক:** False: ভিন্ন বস্তুর ওপর।
- **গ:** False: সমবেগে চলতে থাকে।
- **ঘ:** False: ভর জড়তার পরিমাপ — বেশি ভর, বেশি জড়তা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিউটনের গতিসূত্র সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"চলন্ত বাস হঠাৎ থামলে যাত্রী সামনে ঝুঁকে পড়ে — গতি জড়তা।"},{"key":"b","text":"প্রথম সূত্র থেকে বলের সংজ্ঞা ও জড়তার ধারণা পাওয়া যায়।"},{"key":"c","text":"ক্রিয়া ও প্রতিক্রিয়া একই বস্তুর ওপর কাজ করে।"},{"key":"d","text":"দ্বিতীয় সূত্র থেকে F = ma পাওয়া যায়।"}]$j$::jsonb, 'engine:HP1.4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$নিউটনের গতিসূত্র সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.4.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: ভিন্ন বস্তুর ওপর।

অন্যগুলো কেন নয়:
- **ক:** True: শরীরের উপরের অংশ চলতে চায়।
- **খ:** True: বল না থাকলে অবস্থা বদলায় না।
- **ঘ:** True: ভরবেগের পরিবর্তনের হার = বল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিউটনের গতিসূত্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ভর বেশি হলে জড়তা কম।"},{"key":"b","text":"ক্রিয়া ও প্রতিক্রিয়া একই বস্তুর ওপর কাজ করে।"},{"key":"c","text":"প্রতিক্রিয়া বল ক্রিয়া বলের চেয়ে ছোট।"},{"key":"d","text":"দ্বিতীয় সূত্র থেকে F = ma পাওয়া যায়।"}]$j$::jsonb, 'engine:HP1.4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$নিউটনের গতিসূত্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.4.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: ভরবেগের পরিবর্তনের হার = বল।

অন্যগুলো কেন নয়:
- **ক:** False: ভর জড়তার পরিমাপ — বেশি ভর, বেশি জড়তা।
- **খ:** False: ভিন্ন বস্তুর ওপর।
- **গ:** False: সমান ও বিপরীত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিউটনের গতিসূত্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ভর বেশি হলে জড়তা কম।"},{"key":"b","text":"প্রতিক্রিয়া বল ক্রিয়া বলের চেয়ে ছোট।"},{"key":"c","text":"ক্রিয়া ও প্রতিক্রিয়া একই বস্তুর ওপর কাজ করে।"},{"key":"d","text":"ক্রিয়া ও প্রতিক্রিয়া ভিন্ন বস্তুর ওপর কাজ করে।"}]$j$::jsonb, 'engine:HP1.4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$নিউটনের গতিসূত্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.4.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: তাই কাটাকাটি হয় না।

অন্যগুলো কেন নয়:
- **ক:** False: ভর জড়তার পরিমাপ — বেশি ভর, বেশি জড়তা।
- **খ:** False: সমান ও বিপরীত।
- **গ:** False: ভিন্ন বস্তুর ওপর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিউটনের গতিসূত্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ক্রিয়া ও প্রতিক্রিয়া একই বস্তুর ওপর কাজ করে।"},{"key":"b","text":"দ্বিতীয় সূত্র থেকে F = ma পাওয়া যায়।"},{"key":"c","text":"ভর বেশি হলে জড়তা কম।"},{"key":"d","text":"প্রতিক্রিয়া বল ক্রিয়া বলের চেয়ে ছোট।"}]$j$::jsonb, 'engine:HP1.4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$নিউটনের গতিসূত্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.4.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: ভরবেগের পরিবর্তনের হার = বল।

অন্যগুলো কেন নয়:
- **ক:** False: ভিন্ন বস্তুর ওপর।
- **গ:** False: ভর জড়তার পরিমাপ — বেশি ভর, বেশি জড়তা।
- **ঘ:** False: সমান ও বিপরীত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিউটনের গতিসূত্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"প্রতিক্রিয়া বল ক্রিয়া বলের চেয়ে ছোট।"},{"key":"b","text":"ভর বেশি হলে জড়তা কম।"},{"key":"c","text":"বল না থাকলে বস্তু অবশ্যই থেমে যায়।"},{"key":"d","text":"চলন্ত বাস হঠাৎ থামলে যাত্রী সামনে ঝুঁকে পড়ে — গতি জড়তা।"}]$j$::jsonb, 'engine:HP1.4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$নিউটনের গতিসূত্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.4.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: শরীরের উপরের অংশ চলতে চায়।

অন্যগুলো কেন নয়:
- **ক:** False: সমান ও বিপরীত।
- **খ:** False: ভর জড়তার পরিমাপ — বেশি ভর, বেশি জড়তা।
- **গ:** False: সমবেগে চলতে থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিউটনের গতিসূত্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বল না থাকলে বস্তু অবশ্যই থেমে যায়।"},{"key":"b","text":"ভর বেশি হলে জড়তা কম।"},{"key":"c","text":"দ্বিতীয় সূত্র থেকে F = ma পাওয়া যায়।"},{"key":"d","text":"প্রতিক্রিয়া বল ক্রিয়া বলের চেয়ে ছোট।"}]$j$::jsonb, 'engine:HP1.4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 1) and not exists (select 1 from questions x where x.body = $j$নিউটনের গতিসূত্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.4.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: ভরবেগের পরিবর্তনের হার = বল।

অন্যগুলো কেন নয়:
- **ক:** False: সমবেগে চলতে থাকে।
- **খ:** False: ভর জড়তার পরিমাপ — বেশি ভর, বেশি জড়তা।
- **ঘ:** False: সমান ও বিপরীত।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.4.2.t001', pg_temp.tid('phy1', 4, 2), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HP1.4.2.t001","topic":2,"level":1,"vars":{"m":{"set":[0.1,0.2,0.5]},"v":{"set":[10,20,30]},"t":{"set":[0.01,0.02,0.05,0.1]}},"derived":{"F":"m*v/t"},"constraints":["nice(F, 'dec1')"],"variants":[{"stems":["{m} kg ভরের একটি বল {v} m/s বেগে এসে দেয়ালে {t} s এ থেমে যায়। দেয়াল বলটির ওপর গড়ে কত বল প্রয়োগ করে?"],"answer":"F","unit":"N","format":"auto","distractors":[{"expr":"m*v","why":"এটা ঘাত (ভরবেগের পরিবর্তন); ÷ সময়।"},{"expr":"m*v*t","why":"F = Δp/Δt।"},{"expr":"2*F","why":"থেমে যায় (ফেরে না): Δp = mv।"}],"solution":["Δp = {m} × {v} = {=m*v} kg·m/s।","F = Δp/Δt = {=m*v}/{t} = {F} N।"]},{"stems":["{m} kg ভরের একটি বল {v} m/s বেগে দেয়ালে লেগে একই দ্রুতিতে ফিরে আসে। ভরবেগের পরিবর্তনের মান কত?"],"answer":"2*m*v","unit":"kg·m/s","format":"auto","distractors":[{"expr":"m*v","why":"দিক উল্টায়: Δp = mv − (−mv) = 2mv।"},{"expr":"0","why":"দ্রুতি এক, বেগ নয়।"},{"expr":"m*v/2","why":"Δp = 2mv।"}],"solution":["Δp = m(v − (−v)) = 2mv।","= 2 × {m} × {v} = {=2*m*v} kg·m/s।"]}],"concept":["ঘাত = FΔt = Δp।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 kg ভরের একটি বল 10 m/s বেগে এসে দেয়ালে 0.1 s এ থেমে যায়। দেয়াল বলটির ওপর গড়ে কত বল প্রয়োগ করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"0.5 N"},{"key":"b","text":"5 N"},{"key":"c","text":"100 N"},{"key":"d","text":"50 N"}]$j$::jsonb, 'engine:HP1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 2) and not exists (select 1 from questions x where x.body = $j$0.5 kg ভরের একটি বল 10 m/s বেগে এসে দেয়ালে 0.1 s এ থেমে যায়। দেয়াল বলটির ওপর গড়ে কত বল প্রয়োগ করে?$j$ and x.source_note = 'engine:HP1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Δp = 0.5 × 10 = 5 kg·m/s।
F = Δp/Δt = 5/0.1 = 50 N।

অন্যগুলো কেন নয়:
- **ক:** F = Δp/Δt।
- **খ:** এটা ঘাত (ভরবেগের পরিবর্তন); ÷ সময়।
- **গ:** থেমে যায় (ফেরে না): Δp = mv।

> ঘাত = FΔt = Δp।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.2 kg ভরের একটি বল 30 m/s বেগে দেয়ালে লেগে একই দ্রুতিতে ফিরে আসে। ভরবেগের পরিবর্তনের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"3 kg·m/s"},{"key":"b","text":"6 kg·m/s"},{"key":"c","text":"0 kg·m/s"},{"key":"d","text":"12 kg·m/s"}]$j$::jsonb, 'engine:HP1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 2) and not exists (select 1 from questions x where x.body = $j$0.2 kg ভরের একটি বল 30 m/s বেগে দেয়ালে লেগে একই দ্রুতিতে ফিরে আসে। ভরবেগের পরিবর্তনের মান কত?$j$ and x.source_note = 'engine:HP1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Δp = m(v − (−v)) = 2mv।
= 2 × 0.2 × 30 = 12 kg·m/s।

অন্যগুলো কেন নয়:
- **ক:** Δp = 2mv।
- **খ:** দিক উল্টায়: Δp = mv − (−mv) = 2mv।
- **গ:** দ্রুতি এক, বেগ নয়।

> ঘাত = FΔt = Δp।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.1 kg ভরের একটি বল 20 m/s বেগে এসে দেয়ালে 0.01 s এ থেমে যায়। দেয়াল বলটির ওপর গড়ে কত বল প্রয়োগ করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"0.02 N"},{"key":"b","text":"200 N"},{"key":"c","text":"2 N"},{"key":"d","text":"400 N"}]$j$::jsonb, 'engine:HP1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 2) and not exists (select 1 from questions x where x.body = $j$0.1 kg ভরের একটি বল 20 m/s বেগে এসে দেয়ালে 0.01 s এ থেমে যায়। দেয়াল বলটির ওপর গড়ে কত বল প্রয়োগ করে?$j$ and x.source_note = 'engine:HP1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Δp = 0.1 × 20 = 2 kg·m/s।
F = Δp/Δt = 2/0.01 = 200 N।

অন্যগুলো কেন নয়:
- **ক:** F = Δp/Δt।
- **গ:** এটা ঘাত (ভরবেগের পরিবর্তন); ÷ সময়।
- **ঘ:** থেমে যায় (ফেরে না): Δp = mv।

> ঘাত = FΔt = Δp।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.2 kg ভরের একটি বল 20 m/s বেগে দেয়ালে লেগে একই দ্রুতিতে ফিরে আসে। ভরবেগের পরিবর্তনের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"8 kg·m/s"},{"key":"b","text":"4 kg·m/s"},{"key":"c","text":"0 kg·m/s"},{"key":"d","text":"2 kg·m/s"}]$j$::jsonb, 'engine:HP1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 2) and not exists (select 1 from questions x where x.body = $j$0.2 kg ভরের একটি বল 20 m/s বেগে দেয়ালে লেগে একই দ্রুতিতে ফিরে আসে। ভরবেগের পরিবর্তনের মান কত?$j$ and x.source_note = 'engine:HP1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Δp = m(v − (−v)) = 2mv।
= 2 × 0.2 × 20 = 8 kg·m/s।

অন্যগুলো কেন নয়:
- **খ:** দিক উল্টায়: Δp = mv − (−mv) = 2mv।
- **গ:** দ্রুতি এক, বেগ নয়।
- **ঘ:** Δp = 2mv।

> ঘাত = FΔt = Δp।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.2 kg ভরের একটি বল 30 m/s বেগে এসে দেয়ালে 0.01 s এ থেমে যায়। দেয়াল বলটির ওপর গড়ে কত বল প্রয়োগ করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"600 N"},{"key":"b","text":"1200 N"},{"key":"c","text":"0.06 N"},{"key":"d","text":"6 N"}]$j$::jsonb, 'engine:HP1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 2) and not exists (select 1 from questions x where x.body = $j$0.2 kg ভরের একটি বল 30 m/s বেগে এসে দেয়ালে 0.01 s এ থেমে যায়। দেয়াল বলটির ওপর গড়ে কত বল প্রয়োগ করে?$j$ and x.source_note = 'engine:HP1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Δp = 0.2 × 30 = 6 kg·m/s।
F = Δp/Δt = 6/0.01 = 600 N।

অন্যগুলো কেন নয়:
- **খ:** থেমে যায় (ফেরে না): Δp = mv।
- **গ:** F = Δp/Δt।
- **ঘ:** এটা ঘাত (ভরবেগের পরিবর্তন); ÷ সময়।

> ঘাত = FΔt = Δp।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.2 kg ভরের একটি বল 10 m/s বেগে এসে দেয়ালে 0.02 s এ থেমে যায়। দেয়াল বলটির ওপর গড়ে কত বল প্রয়োগ করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"100 N"},{"key":"b","text":"0.04 N"},{"key":"c","text":"2 N"},{"key":"d","text":"200 N"}]$j$::jsonb, 'engine:HP1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 2) and not exists (select 1 from questions x where x.body = $j$0.2 kg ভরের একটি বল 10 m/s বেগে এসে দেয়ালে 0.02 s এ থেমে যায়। দেয়াল বলটির ওপর গড়ে কত বল প্রয়োগ করে?$j$ and x.source_note = 'engine:HP1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Δp = 0.2 × 10 = 2 kg·m/s।
F = Δp/Δt = 2/0.02 = 100 N।

অন্যগুলো কেন নয়:
- **খ:** F = Δp/Δt।
- **গ:** এটা ঘাত (ভরবেগের পরিবর্তন); ÷ সময়।
- **ঘ:** থেমে যায় (ফেরে না): Δp = mv।

> ঘাত = FΔt = Δp।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 kg ভরের একটি বল 30 m/s বেগে এসে দেয়ালে 0.01 s এ থেমে যায়। দেয়াল বলটির ওপর গড়ে কত বল প্রয়োগ করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"1500 N"},{"key":"b","text":"0.15 N"},{"key":"c","text":"15 N"},{"key":"d","text":"3000 N"}]$j$::jsonb, 'engine:HP1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 2) and not exists (select 1 from questions x where x.body = $j$0.5 kg ভরের একটি বল 30 m/s বেগে এসে দেয়ালে 0.01 s এ থেমে যায়। দেয়াল বলটির ওপর গড়ে কত বল প্রয়োগ করে?$j$ and x.source_note = 'engine:HP1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Δp = 0.5 × 30 = 15 kg·m/s।
F = Δp/Δt = 15/0.01 = 1500 N।

অন্যগুলো কেন নয়:
- **খ:** F = Δp/Δt।
- **গ:** এটা ঘাত (ভরবেগের পরিবর্তন); ÷ সময়।
- **ঘ:** থেমে যায় (ফেরে না): Δp = mv।

> ঘাত = FΔt = Δp।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.1 kg ভরের একটি বল 30 m/s বেগে দেয়ালে লেগে একই দ্রুতিতে ফিরে আসে। ভরবেগের পরিবর্তনের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"1.5 kg·m/s"},{"key":"b","text":"0 kg·m/s"},{"key":"c","text":"3 kg·m/s"},{"key":"d","text":"6 kg·m/s"}]$j$::jsonb, 'engine:HP1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 2) and not exists (select 1 from questions x where x.body = $j$0.1 kg ভরের একটি বল 30 m/s বেগে দেয়ালে লেগে একই দ্রুতিতে ফিরে আসে। ভরবেগের পরিবর্তনের মান কত?$j$ and x.source_note = 'engine:HP1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Δp = m(v − (−v)) = 2mv।
= 2 × 0.1 × 30 = 6 kg·m/s।

অন্যগুলো কেন নয়:
- **ক:** Δp = 2mv।
- **খ:** দ্রুতি এক, বেগ নয়।
- **গ:** দিক উল্টায়: Δp = mv − (−mv) = 2mv।

> ঘাত = FΔt = Δp।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.1 kg ভরের একটি বল 10 m/s বেগে দেয়ালে লেগে একই দ্রুতিতে ফিরে আসে। ভরবেগের পরিবর্তনের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"2 kg·m/s"},{"key":"b","text":"1 kg·m/s"},{"key":"c","text":"0 kg·m/s"},{"key":"d","text":"0.5 kg·m/s"}]$j$::jsonb, 'engine:HP1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 2) and not exists (select 1 from questions x where x.body = $j$0.1 kg ভরের একটি বল 10 m/s বেগে দেয়ালে লেগে একই দ্রুতিতে ফিরে আসে। ভরবেগের পরিবর্তনের মান কত?$j$ and x.source_note = 'engine:HP1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Δp = m(v − (−v)) = 2mv।
= 2 × 0.1 × 10 = 2 kg·m/s।

অন্যগুলো কেন নয়:
- **খ:** দিক উল্টায়: Δp = mv − (−mv) = 2mv।
- **গ:** দ্রুতি এক, বেগ নয়।
- **ঘ:** Δp = 2mv।

> ঘাত = FΔt = Δp।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.2 kg ভরের একটি বল 30 m/s বেগে দেয়ালে লেগে একই দ্রুতিতে ফিরে আসে। ভরবেগের পরিবর্তনের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"6 kg·m/s"},{"key":"b","text":"12 kg·m/s"},{"key":"c","text":"0 kg·m/s"},{"key":"d","text":"3 kg·m/s"}]$j$::jsonb, 'engine:HP1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 2) and not exists (select 1 from questions x where x.body = $j$0.2 kg ভরের একটি বল 30 m/s বেগে দেয়ালে লেগে একই দ্রুতিতে ফিরে আসে। ভরবেগের পরিবর্তনের মান কত?$j$ and x.source_note = 'engine:HP1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Δp = m(v − (−v)) = 2mv।
= 2 × 0.2 × 30 = 12 kg·m/s।

অন্যগুলো কেন নয়:
- **ক:** দিক উল্টায়: Δp = mv − (−mv) = 2mv।
- **গ:** দ্রুতি এক, বেগ নয়।
- **ঘ:** Δp = 2mv।

> ঘাত = FΔt = Δp।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.2 kg ভরের একটি বল 30 m/s বেগে দেয়ালে লেগে একই দ্রুতিতে ফিরে আসে। ভরবেগের পরিবর্তনের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"12 kg·m/s"},{"key":"b","text":"3 kg·m/s"},{"key":"c","text":"6 kg·m/s"},{"key":"d","text":"0 kg·m/s"}]$j$::jsonb, 'engine:HP1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 2) and not exists (select 1 from questions x where x.body = $j$0.2 kg ভরের একটি বল 30 m/s বেগে দেয়ালে লেগে একই দ্রুতিতে ফিরে আসে। ভরবেগের পরিবর্তনের মান কত?$j$ and x.source_note = 'engine:HP1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Δp = m(v − (−v)) = 2mv।
= 2 × 0.2 × 30 = 12 kg·m/s।

অন্যগুলো কেন নয়:
- **খ:** Δp = 2mv।
- **গ:** দিক উল্টায়: Δp = mv − (−mv) = 2mv।
- **ঘ:** দ্রুতি এক, বেগ নয়।

> ঘাত = FΔt = Δp।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.2 kg ভরের একটি বল 20 m/s বেগে এসে দেয়ালে 0.02 s এ থেমে যায়। দেয়াল বলটির ওপর গড়ে কত বল প্রয়োগ করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"400 N"},{"key":"b","text":"4 N"},{"key":"c","text":"0.08 N"},{"key":"d","text":"200 N"}]$j$::jsonb, 'engine:HP1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 2) and not exists (select 1 from questions x where x.body = $j$0.2 kg ভরের একটি বল 20 m/s বেগে এসে দেয়ালে 0.02 s এ থেমে যায়। দেয়াল বলটির ওপর গড়ে কত বল প্রয়োগ করে?$j$ and x.source_note = 'engine:HP1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Δp = 0.2 × 20 = 4 kg·m/s।
F = Δp/Δt = 4/0.02 = 200 N।

অন্যগুলো কেন নয়:
- **ক:** থেমে যায় (ফেরে না): Δp = mv।
- **খ:** এটা ঘাত (ভরবেগের পরিবর্তন); ÷ সময়।
- **গ:** F = Δp/Δt।

> ঘাত = FΔt = Δp।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.1 kg ভরের একটি বল 20 m/s বেগে দেয়ালে লেগে একই দ্রুতিতে ফিরে আসে। ভরবেগের পরিবর্তনের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"1 kg·m/s"},{"key":"b","text":"4 kg·m/s"},{"key":"c","text":"0 kg·m/s"},{"key":"d","text":"2 kg·m/s"}]$j$::jsonb, 'engine:HP1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 2) and not exists (select 1 from questions x where x.body = $j$0.1 kg ভরের একটি বল 20 m/s বেগে দেয়ালে লেগে একই দ্রুতিতে ফিরে আসে। ভরবেগের পরিবর্তনের মান কত?$j$ and x.source_note = 'engine:HP1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Δp = m(v − (−v)) = 2mv।
= 2 × 0.1 × 20 = 4 kg·m/s।

অন্যগুলো কেন নয়:
- **ক:** Δp = 2mv।
- **গ:** দ্রুতি এক, বেগ নয়।
- **ঘ:** দিক উল্টায়: Δp = mv − (−mv) = 2mv।

> ঘাত = FΔt = Δp।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 kg ভরের একটি বল 20 m/s বেগে দেয়ালে লেগে একই দ্রুতিতে ফিরে আসে। ভরবেগের পরিবর্তনের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"20 kg·m/s"},{"key":"b","text":"0 kg·m/s"},{"key":"c","text":"10 kg·m/s"},{"key":"d","text":"5 kg·m/s"}]$j$::jsonb, 'engine:HP1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 2) and not exists (select 1 from questions x where x.body = $j$0.5 kg ভরের একটি বল 20 m/s বেগে দেয়ালে লেগে একই দ্রুতিতে ফিরে আসে। ভরবেগের পরিবর্তনের মান কত?$j$ and x.source_note = 'engine:HP1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Δp = m(v − (−v)) = 2mv।
= 2 × 0.5 × 20 = 20 kg·m/s।

অন্যগুলো কেন নয়:
- **খ:** দ্রুতি এক, বেগ নয়।
- **গ:** দিক উল্টায়: Δp = mv − (−mv) = 2mv।
- **ঘ:** Δp = 2mv।

> ঘাত = FΔt = Δp।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.2 kg ভরের একটি বল 10 m/s বেগে এসে দেয়ালে 0.1 s এ থেমে যায়। দেয়াল বলটির ওপর গড়ে কত বল প্রয়োগ করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"20 N"},{"key":"b","text":"2 N"},{"key":"c","text":"40 N"},{"key":"d","text":"0.2 N"}]$j$::jsonb, 'engine:HP1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 2) and not exists (select 1 from questions x where x.body = $j$0.2 kg ভরের একটি বল 10 m/s বেগে এসে দেয়ালে 0.1 s এ থেমে যায়। দেয়াল বলটির ওপর গড়ে কত বল প্রয়োগ করে?$j$ and x.source_note = 'engine:HP1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Δp = 0.2 × 10 = 2 kg·m/s।
F = Δp/Δt = 2/0.1 = 20 N।

অন্যগুলো কেন নয়:
- **খ:** এটা ঘাত (ভরবেগের পরিবর্তন); ÷ সময়।
- **গ:** থেমে যায় (ফেরে না): Δp = mv।
- **ঘ:** F = Δp/Δt।

> ঘাত = FΔt = Δp।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.1 kg ভরের একটি বল 30 m/s বেগে এসে দেয়ালে 0.1 s এ থেমে যায়। দেয়াল বলটির ওপর গড়ে কত বল প্রয়োগ করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"60 N"},{"key":"b","text":"30 N"},{"key":"c","text":"3 N"},{"key":"d","text":"0.3 N"}]$j$::jsonb, 'engine:HP1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 2) and not exists (select 1 from questions x where x.body = $j$0.1 kg ভরের একটি বল 30 m/s বেগে এসে দেয়ালে 0.1 s এ থেমে যায়। দেয়াল বলটির ওপর গড়ে কত বল প্রয়োগ করে?$j$ and x.source_note = 'engine:HP1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Δp = 0.1 × 30 = 3 kg·m/s।
F = Δp/Δt = 3/0.1 = 30 N।

অন্যগুলো কেন নয়:
- **ক:** থেমে যায় (ফেরে না): Δp = mv।
- **গ:** এটা ঘাত (ভরবেগের পরিবর্তন); ÷ সময়।
- **ঘ:** F = Δp/Δt।

> ঘাত = FΔt = Δp।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 kg ভরের একটি বল 20 m/s বেগে দেয়ালে লেগে একই দ্রুতিতে ফিরে আসে। ভরবেগের পরিবর্তনের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"20 kg·m/s"},{"key":"b","text":"10 kg·m/s"},{"key":"c","text":"5 kg·m/s"},{"key":"d","text":"0 kg·m/s"}]$j$::jsonb, 'engine:HP1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 2) and not exists (select 1 from questions x where x.body = $j$0.5 kg ভরের একটি বল 20 m/s বেগে দেয়ালে লেগে একই দ্রুতিতে ফিরে আসে। ভরবেগের পরিবর্তনের মান কত?$j$ and x.source_note = 'engine:HP1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Δp = m(v − (−v)) = 2mv।
= 2 × 0.5 × 20 = 20 kg·m/s।

অন্যগুলো কেন নয়:
- **খ:** দিক উল্টায়: Δp = mv − (−mv) = 2mv।
- **গ:** Δp = 2mv।
- **ঘ:** দ্রুতি এক, বেগ নয়।

> ঘাত = FΔt = Δp।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.1 kg ভরের একটি বল 20 m/s বেগে দেয়ালে লেগে একই দ্রুতিতে ফিরে আসে। ভরবেগের পরিবর্তনের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"1 kg·m/s"},{"key":"b","text":"0 kg·m/s"},{"key":"c","text":"2 kg·m/s"},{"key":"d","text":"4 kg·m/s"}]$j$::jsonb, 'engine:HP1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 2) and not exists (select 1 from questions x where x.body = $j$0.1 kg ভরের একটি বল 20 m/s বেগে দেয়ালে লেগে একই দ্রুতিতে ফিরে আসে। ভরবেগের পরিবর্তনের মান কত?$j$ and x.source_note = 'engine:HP1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Δp = m(v − (−v)) = 2mv।
= 2 × 0.1 × 20 = 4 kg·m/s।

অন্যগুলো কেন নয়:
- **ক:** Δp = 2mv।
- **খ:** দ্রুতি এক, বেগ নয়।
- **গ:** দিক উল্টায়: Δp = mv − (−mv) = 2mv।

> ঘাত = FΔt = Δp।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.2 kg ভরের একটি বল 10 m/s বেগে এসে দেয়ালে 0.01 s এ থেমে যায়। দেয়াল বলটির ওপর গড়ে কত বল প্রয়োগ করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"400 N"},{"key":"b","text":"0.02 N"},{"key":"c","text":"2 N"},{"key":"d","text":"200 N"}]$j$::jsonb, 'engine:HP1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 2) and not exists (select 1 from questions x where x.body = $j$0.2 kg ভরের একটি বল 10 m/s বেগে এসে দেয়ালে 0.01 s এ থেমে যায়। দেয়াল বলটির ওপর গড়ে কত বল প্রয়োগ করে?$j$ and x.source_note = 'engine:HP1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Δp = 0.2 × 10 = 2 kg·m/s।
F = Δp/Δt = 2/0.01 = 200 N।

অন্যগুলো কেন নয়:
- **ক:** থেমে যায় (ফেরে না): Δp = mv।
- **খ:** F = Δp/Δt।
- **গ:** এটা ঘাত (ভরবেগের পরিবর্তন); ÷ সময়।

> ঘাত = FΔt = Δp।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 kg ভরের একটি বল 20 m/s বেগে এসে দেয়ালে 0.05 s এ থেমে যায়। দেয়াল বলটির ওপর গড়ে কত বল প্রয়োগ করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"200 N"},{"key":"b","text":"10 N"},{"key":"c","text":"0.5 N"},{"key":"d","text":"400 N"}]$j$::jsonb, 'engine:HP1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 2) and not exists (select 1 from questions x where x.body = $j$0.5 kg ভরের একটি বল 20 m/s বেগে এসে দেয়ালে 0.05 s এ থেমে যায়। দেয়াল বলটির ওপর গড়ে কত বল প্রয়োগ করে?$j$ and x.source_note = 'engine:HP1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Δp = 0.5 × 20 = 10 kg·m/s।
F = Δp/Δt = 10/0.05 = 200 N।

অন্যগুলো কেন নয়:
- **খ:** এটা ঘাত (ভরবেগের পরিবর্তন); ÷ সময়।
- **গ:** F = Δp/Δt।
- **ঘ:** থেমে যায় (ফেরে না): Δp = mv।

> ঘাত = FΔt = Δp।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.4.2.t002', pg_temp.tid('phy1', 4, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.4.2.t002","topic":2,"level":2,"vars":{"M":{"set":[2,4,5,10]},"m":{"set":[0.01,0.02,0.05]},"v":{"set":[200,300,400,500]}},"derived":{"V":"m*v/M"},"constraints":["nice(V, 'dec2')"],"variants":[{"stems":["{M} kg ভরের একটি বন্দুক থেকে {m} kg ভরের গুলি {v} m/s বেগে ছোড়া হলো। বন্দুকের পশ্চাৎ বেগ কত?"],"answer":"V","unit":"m/s","format":"auto","distractors":[{"expr":"M*v/m","why":"ভরবেগ সংরক্ষণ: MV = mv → V = mv/M।"},{"expr":"v","why":"ভারী বন্দুক অনেক ধীরে পিছায়।"},{"expr":"m*v","why":"M দিয়ে ভাগ করো।"}],"solution":["0 = mv − MV।","V = {m} × {v}/{M} = {V} m/s।"]}],"concept":["বাহ্যিক বল না থাকলে মোট ভরবেগ সংরক্ষিত।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 kg ভরের একটি বন্দুক থেকে 0.01 kg ভরের গুলি 300 m/s বেগে ছোড়া হলো। বন্দুকের পশ্চাৎ বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$1.2\\times10^{5}$ m/s"},{"key":"b","text":"0.75 m/s"},{"key":"c","text":"300 m/s"},{"key":"d","text":"3 m/s"}]$j$::jsonb, 'engine:HP1.4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 2) and not exists (select 1 from questions x where x.body = $j$4 kg ভরের একটি বন্দুক থেকে 0.01 kg ভরের গুলি 300 m/s বেগে ছোড়া হলো। বন্দুকের পশ্চাৎ বেগ কত?$j$ and x.source_note = 'engine:HP1.4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$0 = mv − MV।
V = 0.01 × 300/4 = 0.75 m/s।

অন্যগুলো কেন নয়:
- **ক:** ভরবেগ সংরক্ষণ: MV = mv → V = mv/M।
- **গ:** ভারী বন্দুক অনেক ধীরে পিছায়।
- **ঘ:** M দিয়ে ভাগ করো।

> বাহ্যিক বল না থাকলে মোট ভরবেগ সংরক্ষিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 kg ভরের একটি বন্দুক থেকে 0.01 kg ভরের গুলি 200 m/s বেগে ছোড়া হলো। বন্দুকের পশ্চাৎ বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$1\\times10^{5}$ m/s"},{"key":"b","text":"0.4 m/s"},{"key":"c","text":"200 m/s"},{"key":"d","text":"2 m/s"}]$j$::jsonb, 'engine:HP1.4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 2) and not exists (select 1 from questions x where x.body = $j$5 kg ভরের একটি বন্দুক থেকে 0.01 kg ভরের গুলি 200 m/s বেগে ছোড়া হলো। বন্দুকের পশ্চাৎ বেগ কত?$j$ and x.source_note = 'engine:HP1.4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$0 = mv − MV।
V = 0.01 × 200/5 = 0.4 m/s।

অন্যগুলো কেন নয়:
- **ক:** ভরবেগ সংরক্ষণ: MV = mv → V = mv/M।
- **গ:** ভারী বন্দুক অনেক ধীরে পিছায়।
- **ঘ:** M দিয়ে ভাগ করো।

> বাহ্যিক বল না থাকলে মোট ভরবেগ সংরক্ষিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 kg ভরের একটি বন্দুক থেকে 0.01 kg ভরের গুলি 500 m/s বেগে ছোড়া হলো। বন্দুকের পশ্চাৎ বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$2\\times10^{5}$ m/s"},{"key":"b","text":"500 m/s"},{"key":"c","text":"5 m/s"},{"key":"d","text":"1.25 m/s"}]$j$::jsonb, 'engine:HP1.4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 2) and not exists (select 1 from questions x where x.body = $j$4 kg ভরের একটি বন্দুক থেকে 0.01 kg ভরের গুলি 500 m/s বেগে ছোড়া হলো। বন্দুকের পশ্চাৎ বেগ কত?$j$ and x.source_note = 'engine:HP1.4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$0 = mv − MV।
V = 0.01 × 500/4 = 1.25 m/s।

অন্যগুলো কেন নয়:
- **ক:** ভরবেগ সংরক্ষণ: MV = mv → V = mv/M।
- **খ:** ভারী বন্দুক অনেক ধীরে পিছায়।
- **গ:** M দিয়ে ভাগ করো।

> বাহ্যিক বল না থাকলে মোট ভরবেগ সংরক্ষিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 kg ভরের একটি বন্দুক থেকে 0.02 kg ভরের গুলি 300 m/s বেগে ছোড়া হলো। বন্দুকের পশ্চাৎ বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.2 m/s"},{"key":"b","text":"6 m/s"},{"key":"c","text":"$7.5\\times10^{4}$ m/s"},{"key":"d","text":"300 m/s"}]$j$::jsonb, 'engine:HP1.4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 2) and not exists (select 1 from questions x where x.body = $j$5 kg ভরের একটি বন্দুক থেকে 0.02 kg ভরের গুলি 300 m/s বেগে ছোড়া হলো। বন্দুকের পশ্চাৎ বেগ কত?$j$ and x.source_note = 'engine:HP1.4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$0 = mv − MV।
V = 0.02 × 300/5 = 1.2 m/s।

অন্যগুলো কেন নয়:
- **খ:** M দিয়ে ভাগ করো।
- **গ:** ভরবেগ সংরক্ষণ: MV = mv → V = mv/M।
- **ঘ:** ভারী বন্দুক অনেক ধীরে পিছায়।

> বাহ্যিক বল না থাকলে মোট ভরবেগ সংরক্ষিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 kg ভরের একটি বন্দুক থেকে 0.01 kg ভরের গুলি 400 m/s বেগে ছোড়া হলো। বন্দুকের পশ্চাৎ বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.8 m/s"},{"key":"b","text":"400 m/s"},{"key":"c","text":"4 m/s"},{"key":"d","text":"$2\\times10^{5}$ m/s"}]$j$::jsonb, 'engine:HP1.4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 2) and not exists (select 1 from questions x where x.body = $j$5 kg ভরের একটি বন্দুক থেকে 0.01 kg ভরের গুলি 400 m/s বেগে ছোড়া হলো। বন্দুকের পশ্চাৎ বেগ কত?$j$ and x.source_note = 'engine:HP1.4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$0 = mv − MV।
V = 0.01 × 400/5 = 0.8 m/s।

অন্যগুলো কেন নয়:
- **খ:** ভারী বন্দুক অনেক ধীরে পিছায়।
- **গ:** M দিয়ে ভাগ করো।
- **ঘ:** ভরবেগ সংরক্ষণ: MV = mv → V = mv/M।

> বাহ্যিক বল না থাকলে মোট ভরবেগ সংরক্ষিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি বন্দুক থেকে 0.05 kg ভরের গুলি 400 m/s বেগে ছোড়া হলো। বন্দুকের পশ্চাৎ বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"400 m/s"},{"key":"b","text":"10 m/s"},{"key":"c","text":"$1.6\\times10^{4}$ m/s"},{"key":"d","text":"20 m/s"}]$j$::jsonb, 'engine:HP1.4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 2) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি বন্দুক থেকে 0.05 kg ভরের গুলি 400 m/s বেগে ছোড়া হলো। বন্দুকের পশ্চাৎ বেগ কত?$j$ and x.source_note = 'engine:HP1.4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$0 = mv − MV।
V = 0.05 × 400/2 = 10 m/s।

অন্যগুলো কেন নয়:
- **ক:** ভারী বন্দুক অনেক ধীরে পিছায়।
- **গ:** ভরবেগ সংরক্ষণ: MV = mv → V = mv/M।
- **ঘ:** M দিয়ে ভাগ করো।

> বাহ্যিক বল না থাকলে মোট ভরবেগ সংরক্ষিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি বন্দুক থেকে 0.01 kg ভরের গুলি 200 m/s বেগে ছোড়া হলো। বন্দুকের পশ্চাৎ বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 m/s"},{"key":"b","text":"200 m/s"},{"key":"c","text":"1 m/s"},{"key":"d","text":"$4\\times10^{4}$ m/s"}]$j$::jsonb, 'engine:HP1.4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 2) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি বন্দুক থেকে 0.01 kg ভরের গুলি 200 m/s বেগে ছোড়া হলো। বন্দুকের পশ্চাৎ বেগ কত?$j$ and x.source_note = 'engine:HP1.4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$0 = mv − MV।
V = 0.01 × 200/2 = 1 m/s।

অন্যগুলো কেন নয়:
- **ক:** M দিয়ে ভাগ করো।
- **খ:** ভারী বন্দুক অনেক ধীরে পিছায়।
- **ঘ:** ভরবেগ সংরক্ষণ: MV = mv → V = mv/M।

> বাহ্যিক বল না থাকলে মোট ভরবেগ সংরক্ষিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 kg ভরের একটি বন্দুক থেকে 0.01 kg ভরের গুলি 500 m/s বেগে ছোড়া হলো। বন্দুকের পশ্চাৎ বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$5\\times10^{5}$ m/s"},{"key":"b","text":"500 m/s"},{"key":"c","text":"5 m/s"},{"key":"d","text":"0.5 m/s"}]$j$::jsonb, 'engine:HP1.4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 2) and not exists (select 1 from questions x where x.body = $j$10 kg ভরের একটি বন্দুক থেকে 0.01 kg ভরের গুলি 500 m/s বেগে ছোড়া হলো। বন্দুকের পশ্চাৎ বেগ কত?$j$ and x.source_note = 'engine:HP1.4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$0 = mv − MV।
V = 0.01 × 500/10 = 0.5 m/s।

অন্যগুলো কেন নয়:
- **ক:** ভরবেগ সংরক্ষণ: MV = mv → V = mv/M।
- **খ:** ভারী বন্দুক অনেক ধীরে পিছায়।
- **গ:** M দিয়ে ভাগ করো।

> বাহ্যিক বল না থাকলে মোট ভরবেগ সংরক্ষিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 kg ভরের একটি বন্দুক থেকে 0.05 kg ভরের গুলি 400 m/s বেগে ছোড়া হলো। বন্দুকের পশ্চাৎ বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"400 m/s"},{"key":"b","text":"5 m/s"},{"key":"c","text":"$3.2\\times10^{4}$ m/s"},{"key":"d","text":"20 m/s"}]$j$::jsonb, 'engine:HP1.4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 2) and not exists (select 1 from questions x where x.body = $j$4 kg ভরের একটি বন্দুক থেকে 0.05 kg ভরের গুলি 400 m/s বেগে ছোড়া হলো। বন্দুকের পশ্চাৎ বেগ কত?$j$ and x.source_note = 'engine:HP1.4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$0 = mv − MV।
V = 0.05 × 400/4 = 5 m/s।

অন্যগুলো কেন নয়:
- **ক:** ভারী বন্দুক অনেক ধীরে পিছায়।
- **গ:** ভরবেগ সংরক্ষণ: MV = mv → V = mv/M।
- **ঘ:** M দিয়ে ভাগ করো।

> বাহ্যিক বল না থাকলে মোট ভরবেগ সংরক্ষিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি বন্দুক থেকে 0.05 kg ভরের গুলি 500 m/s বেগে ছোড়া হলো। বন্দুকের পশ্চাৎ বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"500 m/s"},{"key":"b","text":"$2\\times10^{4}$ m/s"},{"key":"c","text":"25 m/s"},{"key":"d","text":"12.5 m/s"}]$j$::jsonb, 'engine:HP1.4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 2) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি বন্দুক থেকে 0.05 kg ভরের গুলি 500 m/s বেগে ছোড়া হলো। বন্দুকের পশ্চাৎ বেগ কত?$j$ and x.source_note = 'engine:HP1.4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$0 = mv − MV।
V = 0.05 × 500/2 = 12.5 m/s।

অন্যগুলো কেন নয়:
- **ক:** ভারী বন্দুক অনেক ধীরে পিছায়।
- **খ:** ভরবেগ সংরক্ষণ: MV = mv → V = mv/M।
- **গ:** M দিয়ে ভাগ করো।

> বাহ্যিক বল না থাকলে মোট ভরবেগ সংরক্ষিত।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.4.3.t001', pg_temp.tid('phy1', 4, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.4.3.t001","topic":3,"level":2,"vars":{"m1":{"set":[1,2,3,4]},"m2":{"set":[1,2,3,4]},"u":{"set":[4,6,8,12]}},"derived":{"V":"m1*u/(m1+m2)"},"constraints":["nice(V, 'dec2')"],"variants":[{"stems":["{m1} kg ভরের একটি বস্তু {u} m/s বেগে স্থির {m2} kg ভরের বস্তুকে আঘাত করে এবং দুটি একসাথে জুড়ে যায়। মিলিত বেগ কত?"],"answer":"V","unit":"m/s","format":"auto","distractors":[{"expr":"u","why":"ভর বাড়ায় বেগ কমে।"},{"expr":"m1*u/m2","why":"মোট ভর (m₁ + m₂) দিয়ে ভাগ।"},{"expr":"u/2","why":"ভর সমান হলেই কেবল অর্ধেক।"}],"solution":["m₁u = (m₁ + m₂)V।","V = {m1}×{u}/{=m1+m2} = {V} m/s।"]},{"stems":["{m1} kg ভরের একটি বস্তু {u} m/s বেগে স্থির {m2} kg ভরের বস্তুর সাথে সম্পূর্ণ অস্থিতিস্থাপক সংঘর্ষে লিপ্ত হয়। গতিশক্তি কত হারায়?"],"answer":"m1*u*u/2-(m1+m2)*V*V/2","unit":"J","format":"auto","distractors":[{"expr":"0","why":"অস্থিতিস্থাপক সংঘর্ষে গতিশক্তি সংরক্ষিত নয়।"},{"expr":"m1*u*u/2","why":"মিলিত বস্তুর শেষ গতিশক্তি বাদ দাও।"},{"expr":"(m1+m2)*V*V/2","why":"এটা শেষ গতিশক্তি; ক্ষয় = শুরু − শেষ।"}],"solution":["V = {V} m/s।","ক্ষয় = ½×{m1}×{u}² − ½×{=m1+m2}×{V}² = {=m1*u*u/2-(m1+m2)*V*V/2} J।"]}],"concept":["সব সংঘর্ষে ভরবেগ সংরক্ষিত; স্থিতিস্থাপকে গতিশক্তিও।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 kg ভরের একটি বস্তু 6 m/s বেগে স্থির 2 kg ভরের বস্তুর সাথে সম্পূর্ণ অস্থিতিস্থাপক সংঘর্ষে লিপ্ত হয়। গতিশক্তি কত হারায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"48 J"},{"key":"b","text":"72 J"},{"key":"c","text":"0 J"},{"key":"d","text":"24 J"}]$j$::jsonb, 'engine:HP1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 3) and not exists (select 1 from questions x where x.body = $j$4 kg ভরের একটি বস্তু 6 m/s বেগে স্থির 2 kg ভরের বস্তুর সাথে সম্পূর্ণ অস্থিতিস্থাপক সংঘর্ষে লিপ্ত হয়। গতিশক্তি কত হারায়?$j$ and x.source_note = 'engine:HP1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$V = 4 m/s।
ক্ষয় = ½×4×6² − ½×6×4² = 24 J।

অন্যগুলো কেন নয়:
- **ক:** এটা শেষ গতিশক্তি; ক্ষয় = শুরু − শেষ।
- **খ:** মিলিত বস্তুর শেষ গতিশক্তি বাদ দাও।
- **গ:** অস্থিতিস্থাপক সংঘর্ষে গতিশক্তি সংরক্ষিত নয়।

> সব সংঘর্ষে ভরবেগ সংরক্ষিত; স্থিতিস্থাপকে গতিশক্তিও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 kg ভরের একটি বস্তু 12 m/s বেগে স্থির 2 kg ভরের বস্তুর সাথে সম্পূর্ণ অস্থিতিস্থাপক সংঘর্ষে লিপ্ত হয়। গতিশক্তি কত হারায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"288 J"},{"key":"b","text":"0 J"},{"key":"c","text":"192 J"},{"key":"d","text":"96 J"}]$j$::jsonb, 'engine:HP1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 3) and not exists (select 1 from questions x where x.body = $j$4 kg ভরের একটি বস্তু 12 m/s বেগে স্থির 2 kg ভরের বস্তুর সাথে সম্পূর্ণ অস্থিতিস্থাপক সংঘর্ষে লিপ্ত হয়। গতিশক্তি কত হারায়?$j$ and x.source_note = 'engine:HP1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$V = 8 m/s।
ক্ষয় = ½×4×12² − ½×6×8² = 96 J।

অন্যগুলো কেন নয়:
- **ক:** মিলিত বস্তুর শেষ গতিশক্তি বাদ দাও।
- **খ:** অস্থিতিস্থাপক সংঘর্ষে গতিশক্তি সংরক্ষিত নয়।
- **গ:** এটা শেষ গতিশক্তি; ক্ষয় = শুরু − শেষ।

> সব সংঘর্ষে ভরবেগ সংরক্ষিত; স্থিতিস্থাপকে গতিশক্তিও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 kg ভরের একটি বস্তু 8 m/s বেগে স্থির 1 kg ভরের বস্তুকে আঘাত করে এবং দুটি একসাথে জুড়ে যায়। মিলিত বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8 m/s"},{"key":"b","text":"2 m/s"},{"key":"c","text":"5 m/s"},{"key":"d","text":"4 m/s"}]$j$::jsonb, 'engine:HP1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 3) and not exists (select 1 from questions x where x.body = $j$1 kg ভরের একটি বস্তু 8 m/s বেগে স্থির 1 kg ভরের বস্তুকে আঘাত করে এবং দুটি একসাথে জুড়ে যায়। মিলিত বেগ কত?$j$ and x.source_note = 'engine:HP1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$m₁u = (m₁ + m₂)V।
V = 1×8/2 = 4 m/s।

অন্যগুলো কেন নয়:
- **ক:** ভর বাড়ায় বেগ কমে।
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> সব সংঘর্ষে ভরবেগ সংরক্ষিত; স্থিতিস্থাপকে গতিশক্তিও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 kg ভরের একটি বস্তু 6 m/s বেগে স্থির 2 kg ভরের বস্তুর সাথে সম্পূর্ণ অস্থিতিস্থাপক সংঘর্ষে লিপ্ত হয়। গতিশক্তি কত হারায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"18 J"},{"key":"b","text":"6 J"},{"key":"c","text":"12 J"},{"key":"d","text":"0 J"}]$j$::jsonb, 'engine:HP1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 3) and not exists (select 1 from questions x where x.body = $j$1 kg ভরের একটি বস্তু 6 m/s বেগে স্থির 2 kg ভরের বস্তুর সাথে সম্পূর্ণ অস্থিতিস্থাপক সংঘর্ষে লিপ্ত হয়। গতিশক্তি কত হারায়?$j$ and x.source_note = 'engine:HP1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$V = 2 m/s।
ক্ষয় = ½×1×6² − ½×3×2² = 12 J।

অন্যগুলো কেন নয়:
- **ক:** মিলিত বস্তুর শেষ গতিশক্তি বাদ দাও।
- **খ:** এটা শেষ গতিশক্তি; ক্ষয় = শুরু − শেষ।
- **ঘ:** অস্থিতিস্থাপক সংঘর্ষে গতিশক্তি সংরক্ষিত নয়।

> সব সংঘর্ষে ভরবেগ সংরক্ষিত; স্থিতিস্থাপকে গতিশক্তিও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি বস্তু 6 m/s বেগে স্থির 2 kg ভরের বস্তুকে আঘাত করে এবং দুটি একসাথে জুড়ে যায়। মিলিত বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3 m/s"},{"key":"b","text":"1.5 m/s"},{"key":"c","text":"4 m/s"},{"key":"d","text":"6 m/s"}]$j$::jsonb, 'engine:HP1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 3) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি বস্তু 6 m/s বেগে স্থির 2 kg ভরের বস্তুকে আঘাত করে এবং দুটি একসাথে জুড়ে যায়। মিলিত বেগ কত?$j$ and x.source_note = 'engine:HP1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$m₁u = (m₁ + m₂)V।
V = 2×6/4 = 3 m/s।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** ভর বাড়ায় বেগ কমে।

> সব সংঘর্ষে ভরবেগ সংরক্ষিত; স্থিতিস্থাপকে গতিশক্তিও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 kg ভরের একটি বস্তু 4 m/s বেগে স্থির 1 kg ভরের বস্তুর সাথে সম্পূর্ণ অস্থিতিস্থাপক সংঘর্ষে লিপ্ত হয়। গতিশক্তি কত হারায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6 J"},{"key":"b","text":"18 J"},{"key":"c","text":"0 J"},{"key":"d","text":"24 J"}]$j$::jsonb, 'engine:HP1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 3) and not exists (select 1 from questions x where x.body = $j$3 kg ভরের একটি বস্তু 4 m/s বেগে স্থির 1 kg ভরের বস্তুর সাথে সম্পূর্ণ অস্থিতিস্থাপক সংঘর্ষে লিপ্ত হয়। গতিশক্তি কত হারায়?$j$ and x.source_note = 'engine:HP1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$V = 3 m/s।
ক্ষয় = ½×3×4² − ½×4×3² = 6 J।

অন্যগুলো কেন নয়:
- **খ:** এটা শেষ গতিশক্তি; ক্ষয় = শুরু − শেষ।
- **গ:** অস্থিতিস্থাপক সংঘর্ষে গতিশক্তি সংরক্ষিত নয়।
- **ঘ:** মিলিত বস্তুর শেষ গতিশক্তি বাদ দাও।

> সব সংঘর্ষে ভরবেগ সংরক্ষিত; স্থিতিস্থাপকে গতিশক্তিও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 kg ভরের একটি বস্তু 8 m/s বেগে স্থির 2 kg ভরের বস্তুকে আঘাত করে এবং দুটি একসাথে জুড়ে যায়। মিলিত বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12 m/s"},{"key":"b","text":"4.8 m/s"},{"key":"c","text":"8 m/s"},{"key":"d","text":"4 m/s"}]$j$::jsonb, 'engine:HP1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 3) and not exists (select 1 from questions x where x.body = $j$3 kg ভরের একটি বস্তু 8 m/s বেগে স্থির 2 kg ভরের বস্তুকে আঘাত করে এবং দুটি একসাথে জুড়ে যায়। মিলিত বেগ কত?$j$ and x.source_note = 'engine:HP1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$m₁u = (m₁ + m₂)V।
V = 3×8/5 = 4.8 m/s।

অন্যগুলো কেন নয়:
- **ক:** মোট ভর (m₁ + m₂) দিয়ে ভাগ।
- **গ:** ভর বাড়ায় বেগ কমে।
- **ঘ:** ভর সমান হলেই কেবল অর্ধেক।

> সব সংঘর্ষে ভরবেগ সংরক্ষিত; স্থিতিস্থাপকে গতিশক্তিও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 kg ভরের একটি বস্তু 4 m/s বেগে স্থির 3 kg ভরের বস্তুকে আঘাত করে এবং দুটি একসাথে জুড়ে যায়। মিলিত বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 m/s"},{"key":"b","text":"$\\frac{4}{3}$ m/s"},{"key":"c","text":"4 m/s"},{"key":"d","text":"2 m/s"}]$j$::jsonb, 'engine:HP1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 3) and not exists (select 1 from questions x where x.body = $j$1 kg ভরের একটি বস্তু 4 m/s বেগে স্থির 3 kg ভরের বস্তুকে আঘাত করে এবং দুটি একসাথে জুড়ে যায়। মিলিত বেগ কত?$j$ and x.source_note = 'engine:HP1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$m₁u = (m₁ + m₂)V।
V = 1×4/4 = 1 m/s।

অন্যগুলো কেন নয়:
- **খ:** মোট ভর (m₁ + m₂) দিয়ে ভাগ।
- **গ:** ভর বাড়ায় বেগ কমে।
- **ঘ:** ভর সমান হলেই কেবল অর্ধেক।

> সব সংঘর্ষে ভরবেগ সংরক্ষিত; স্থিতিস্থাপকে গতিশক্তিও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 kg ভরের একটি বস্তু 12 m/s বেগে স্থির 2 kg ভরের বস্তুর সাথে সম্পূর্ণ অস্থিতিস্থাপক সংঘর্ষে লিপ্ত হয়। গতিশক্তি কত হারায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"86.4 J"},{"key":"b","text":"129.6 J"},{"key":"c","text":"0 J"},{"key":"d","text":"216 J"}]$j$::jsonb, 'engine:HP1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 3) and not exists (select 1 from questions x where x.body = $j$3 kg ভরের একটি বস্তু 12 m/s বেগে স্থির 2 kg ভরের বস্তুর সাথে সম্পূর্ণ অস্থিতিস্থাপক সংঘর্ষে লিপ্ত হয়। গতিশক্তি কত হারায়?$j$ and x.source_note = 'engine:HP1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$V = 7.2 m/s।
ক্ষয় = ½×3×12² − ½×5×7.2² = 86.4 J।

অন্যগুলো কেন নয়:
- **খ:** এটা শেষ গতিশক্তি; ক্ষয় = শুরু − শেষ।
- **গ:** অস্থিতিস্থাপক সংঘর্ষে গতিশক্তি সংরক্ষিত নয়।
- **ঘ:** মিলিত বস্তুর শেষ গতিশক্তি বাদ দাও।

> সব সংঘর্ষে ভরবেগ সংরক্ষিত; স্থিতিস্থাপকে গতিশক্তিও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 kg ভরের একটি বস্তু 6 m/s বেগে স্থির 3 kg ভরের বস্তুর সাথে সম্পূর্ণ অস্থিতিস্থাপক সংঘর্ষে লিপ্ত হয়। গতিশক্তি কত হারায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"18 J"},{"key":"b","text":"13.5 J"},{"key":"c","text":"4.5 J"},{"key":"d","text":"0 J"}]$j$::jsonb, 'engine:HP1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 3) and not exists (select 1 from questions x where x.body = $j$1 kg ভরের একটি বস্তু 6 m/s বেগে স্থির 3 kg ভরের বস্তুর সাথে সম্পূর্ণ অস্থিতিস্থাপক সংঘর্ষে লিপ্ত হয়। গতিশক্তি কত হারায়?$j$ and x.source_note = 'engine:HP1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$V = 1.5 m/s।
ক্ষয় = ½×1×6² − ½×4×1.5² = 13.5 J।

অন্যগুলো কেন নয়:
- **ক:** মিলিত বস্তুর শেষ গতিশক্তি বাদ দাও।
- **গ:** এটা শেষ গতিশক্তি; ক্ষয় = শুরু − শেষ।
- **ঘ:** অস্থিতিস্থাপক সংঘর্ষে গতিশক্তি সংরক্ষিত নয়।

> সব সংঘর্ষে ভরবেগ সংরক্ষিত; স্থিতিস্থাপকে গতিশক্তিও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি বস্তু 6 m/s বেগে স্থির 3 kg ভরের বস্তুকে আঘাত করে এবং দুটি একসাথে জুড়ে যায়। মিলিত বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 m/s"},{"key":"b","text":"6 m/s"},{"key":"c","text":"2.4 m/s"},{"key":"d","text":"3 m/s"}]$j$::jsonb, 'engine:HP1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 3) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি বস্তু 6 m/s বেগে স্থির 3 kg ভরের বস্তুকে আঘাত করে এবং দুটি একসাথে জুড়ে যায়। মিলিত বেগ কত?$j$ and x.source_note = 'engine:HP1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$m₁u = (m₁ + m₂)V।
V = 2×6/5 = 2.4 m/s।

অন্যগুলো কেন নয়:
- **ক:** মোট ভর (m₁ + m₂) দিয়ে ভাগ।
- **খ:** ভর বাড়ায় বেগ কমে।
- **ঘ:** ভর সমান হলেই কেবল অর্ধেক।

> সব সংঘর্ষে ভরবেগ সংরক্ষিত; স্থিতিস্থাপকে গতিশক্তিও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি বস্তু 6 m/s বেগে স্থির 4 kg ভরের বস্তুর সাথে সম্পূর্ণ অস্থিতিস্থাপক সংঘর্ষে লিপ্ত হয়। গতিশক্তি কত হারায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0 J"},{"key":"b","text":"12 J"},{"key":"c","text":"24 J"},{"key":"d","text":"36 J"}]$j$::jsonb, 'engine:HP1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 3) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি বস্তু 6 m/s বেগে স্থির 4 kg ভরের বস্তুর সাথে সম্পূর্ণ অস্থিতিস্থাপক সংঘর্ষে লিপ্ত হয়। গতিশক্তি কত হারায়?$j$ and x.source_note = 'engine:HP1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$V = 2 m/s।
ক্ষয় = ½×2×6² − ½×6×2² = 24 J।

অন্যগুলো কেন নয়:
- **ক:** অস্থিতিস্থাপক সংঘর্ষে গতিশক্তি সংরক্ষিত নয়।
- **খ:** এটা শেষ গতিশক্তি; ক্ষয় = শুরু − শেষ।
- **ঘ:** মিলিত বস্তুর শেষ গতিশক্তি বাদ দাও।

> সব সংঘর্ষে ভরবেগ সংরক্ষিত; স্থিতিস্থাপকে গতিশক্তিও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি বস্তু 6 m/s বেগে স্থির 1 kg ভরের বস্তুকে আঘাত করে এবং দুটি একসাথে জুড়ে যায়। মিলিত বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 m/s"},{"key":"b","text":"6 m/s"},{"key":"c","text":"3 m/s"},{"key":"d","text":"12 m/s"}]$j$::jsonb, 'engine:HP1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 3) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি বস্তু 6 m/s বেগে স্থির 1 kg ভরের বস্তুকে আঘাত করে এবং দুটি একসাথে জুড়ে যায়। মিলিত বেগ কত?$j$ and x.source_note = 'engine:HP1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$m₁u = (m₁ + m₂)V।
V = 2×6/3 = 4 m/s।

অন্যগুলো কেন নয়:
- **খ:** ভর বাড়ায় বেগ কমে।
- **গ:** ভর সমান হলেই কেবল অর্ধেক।
- **ঘ:** মোট ভর (m₁ + m₂) দিয়ে ভাগ।

> সব সংঘর্ষে ভরবেগ সংরক্ষিত; স্থিতিস্থাপকে গতিশক্তিও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি বস্তু 12 m/s বেগে স্থির 3 kg ভরের বস্তুকে আঘাত করে এবং দুটি একসাথে জুড়ে যায়। মিলিত বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6 m/s"},{"key":"b","text":"8 m/s"},{"key":"c","text":"4.8 m/s"},{"key":"d","text":"12 m/s"}]$j$::jsonb, 'engine:HP1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 3) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি বস্তু 12 m/s বেগে স্থির 3 kg ভরের বস্তুকে আঘাত করে এবং দুটি একসাথে জুড়ে যায়। মিলিত বেগ কত?$j$ and x.source_note = 'engine:HP1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$m₁u = (m₁ + m₂)V।
V = 2×12/5 = 4.8 m/s।

অন্যগুলো কেন নয়:
- **ক:** ভর সমান হলেই কেবল অর্ধেক।
- **খ:** মোট ভর (m₁ + m₂) দিয়ে ভাগ।
- **ঘ:** ভর বাড়ায় বেগ কমে।

> সব সংঘর্ষে ভরবেগ সংরক্ষিত; স্থিতিস্থাপকে গতিশক্তিও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 kg ভরের একটি বস্তু 12 m/s বেগে স্থির 4 kg ভরের বস্তুর সাথে সম্পূর্ণ অস্থিতিস্থাপক সংঘর্ষে লিপ্ত হয়। গতিশক্তি কত হারায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0 J"},{"key":"b","text":"288 J"},{"key":"c","text":"144 J"},{"key":"d","text":"72 J"}]$j$::jsonb, 'engine:HP1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 3) and not exists (select 1 from questions x where x.body = $j$4 kg ভরের একটি বস্তু 12 m/s বেগে স্থির 4 kg ভরের বস্তুর সাথে সম্পূর্ণ অস্থিতিস্থাপক সংঘর্ষে লিপ্ত হয়। গতিশক্তি কত হারায়?$j$ and x.source_note = 'engine:HP1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$V = 6 m/s।
ক্ষয় = ½×4×12² − ½×8×6² = 144 J।

অন্যগুলো কেন নয়:
- **ক:** অস্থিতিস্থাপক সংঘর্ষে গতিশক্তি সংরক্ষিত নয়।
- **খ:** মিলিত বস্তুর শেষ গতিশক্তি বাদ দাও।
- **ঘ:** A common slip value — recheck each step.

> সব সংঘর্ষে ভরবেগ সংরক্ষিত; স্থিতিস্থাপকে গতিশক্তিও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 kg ভরের একটি বস্তু 6 m/s বেগে স্থির 1 kg ভরের বস্তুর সাথে সম্পূর্ণ অস্থিতিস্থাপক সংঘর্ষে লিপ্ত হয়। গতিশক্তি কত হারায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0 J"},{"key":"b","text":"40.5 J"},{"key":"c","text":"13.5 J"},{"key":"d","text":"54 J"}]$j$::jsonb, 'engine:HP1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 3) and not exists (select 1 from questions x where x.body = $j$3 kg ভরের একটি বস্তু 6 m/s বেগে স্থির 1 kg ভরের বস্তুর সাথে সম্পূর্ণ অস্থিতিস্থাপক সংঘর্ষে লিপ্ত হয়। গতিশক্তি কত হারায়?$j$ and x.source_note = 'engine:HP1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$V = 4.5 m/s।
ক্ষয় = ½×3×6² − ½×4×4.5² = 13.5 J।

অন্যগুলো কেন নয়:
- **ক:** অস্থিতিস্থাপক সংঘর্ষে গতিশক্তি সংরক্ষিত নয়।
- **খ:** এটা শেষ গতিশক্তি; ক্ষয় = শুরু − শেষ।
- **ঘ:** মিলিত বস্তুর শেষ গতিশক্তি বাদ দাও।

> সব সংঘর্ষে ভরবেগ সংরক্ষিত; স্থিতিস্থাপকে গতিশক্তিও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি বস্তু 6 m/s বেগে স্থির 2 kg ভরের বস্তুকে আঘাত করে এবং দুটি একসাথে জুড়ে যায়। মিলিত বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 m/s"},{"key":"b","text":"1.5 m/s"},{"key":"c","text":"3 m/s"},{"key":"d","text":"6 m/s"}]$j$::jsonb, 'engine:HP1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 3) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি বস্তু 6 m/s বেগে স্থির 2 kg ভরের বস্তুকে আঘাত করে এবং দুটি একসাথে জুড়ে যায়। মিলিত বেগ কত?$j$ and x.source_note = 'engine:HP1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$m₁u = (m₁ + m₂)V।
V = 2×6/4 = 3 m/s।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **ঘ:** ভর বাড়ায় বেগ কমে।

> সব সংঘর্ষে ভরবেগ সংরক্ষিত; স্থিতিস্থাপকে গতিশক্তিও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 kg ভরের একটি বস্তু 12 m/s বেগে স্থির 4 kg ভরের বস্তুর সাথে সম্পূর্ণ অস্থিতিস্থাপক সংঘর্ষে লিপ্ত হয়। গতিশক্তি কত হারায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"288 J"},{"key":"b","text":"0 J"},{"key":"c","text":"72 J"},{"key":"d","text":"144 J"}]$j$::jsonb, 'engine:HP1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 3) and not exists (select 1 from questions x where x.body = $j$4 kg ভরের একটি বস্তু 12 m/s বেগে স্থির 4 kg ভরের বস্তুর সাথে সম্পূর্ণ অস্থিতিস্থাপক সংঘর্ষে লিপ্ত হয়। গতিশক্তি কত হারায়?$j$ and x.source_note = 'engine:HP1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$V = 6 m/s।
ক্ষয় = ½×4×12² − ½×8×6² = 144 J।

অন্যগুলো কেন নয়:
- **ক:** মিলিত বস্তুর শেষ গতিশক্তি বাদ দাও।
- **খ:** অস্থিতিস্থাপক সংঘর্ষে গতিশক্তি সংরক্ষিত নয়।
- **গ:** A common slip value — recheck each step.

> সব সংঘর্ষে ভরবেগ সংরক্ষিত; স্থিতিস্থাপকে গতিশক্তিও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি বস্তু 12 m/s বেগে স্থির 1 kg ভরের বস্তুর সাথে সম্পূর্ণ অস্থিতিস্থাপক সংঘর্ষে লিপ্ত হয়। গতিশক্তি কত হারায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0 J"},{"key":"b","text":"96 J"},{"key":"c","text":"48 J"},{"key":"d","text":"144 J"}]$j$::jsonb, 'engine:HP1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 3) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি বস্তু 12 m/s বেগে স্থির 1 kg ভরের বস্তুর সাথে সম্পূর্ণ অস্থিতিস্থাপক সংঘর্ষে লিপ্ত হয়। গতিশক্তি কত হারায়?$j$ and x.source_note = 'engine:HP1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$V = 8 m/s।
ক্ষয় = ½×2×12² − ½×3×8² = 48 J।

অন্যগুলো কেন নয়:
- **ক:** অস্থিতিস্থাপক সংঘর্ষে গতিশক্তি সংরক্ষিত নয়।
- **খ:** এটা শেষ গতিশক্তি; ক্ষয় = শুরু − শেষ।
- **ঘ:** মিলিত বস্তুর শেষ গতিশক্তি বাদ দাও।

> সব সংঘর্ষে ভরবেগ সংরক্ষিত; স্থিতিস্থাপকে গতিশক্তিও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 kg ভরের একটি বস্তু 4 m/s বেগে স্থির 4 kg ভরের বস্তুকে আঘাত করে এবং দুটি একসাথে জুড়ে যায়। মিলিত বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 m/s"},{"key":"b","text":"1 m/s"},{"key":"c","text":"3 m/s"},{"key":"d","text":"2 m/s"}]$j$::jsonb, 'engine:HP1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 3) and not exists (select 1 from questions x where x.body = $j$4 kg ভরের একটি বস্তু 4 m/s বেগে স্থির 4 kg ভরের বস্তুকে আঘাত করে এবং দুটি একসাথে জুড়ে যায়। মিলিত বেগ কত?$j$ and x.source_note = 'engine:HP1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$m₁u = (m₁ + m₂)V।
V = 4×4/8 = 2 m/s।

অন্যগুলো কেন নয়:
- **ক:** ভর বাড়ায় বেগ কমে।
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> সব সংঘর্ষে ভরবেগ সংরক্ষিত; স্থিতিস্থাপকে গতিশক্তিও।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.4.3.q001', pg_temp.tid('phy1', 4, 3), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"HP1.4.3.q001","topic":3,"level":2,"stems":["সমান ভরের দুটি বলের একটি স্থির অপরটির সাথে একমাত্রিক স্থিতিস্থাপক সংঘর্ষ হলে —"],"options":["বেগ বিনিময় হয়","দুটিই থেমে যায়","দুটিই একসাথে চলে","আঘাতকারী দ্বিগুণ বেগে ফেরে"],"answer":0,"why_wrong":{"1":"ভরবেগ সংরক্ষণ ভঙ্গ হতো।","2":"এটা অস্থিতিস্থাপক।","3":"শক্তি সংরক্ষণ ভঙ্গ।"},"explanation":["সমান ভর, স্থিতিস্থাপক: আঘাতকারী থামে, অন্যটি একই বেগে চলে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সমান ভরের দুটি বলের একটি স্থির অপরটির সাথে একমাত্রিক স্থিতিস্থাপক সংঘর্ষ হলে —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"আঘাতকারী দ্বিগুণ বেগে ফেরে"},{"key":"b","text":"বেগ বিনিময় হয়"},{"key":"c","text":"দুটিই একসাথে চলে"},{"key":"d","text":"দুটিই থেমে যায়"}]$j$::jsonb, 'engine:HP1.4.3.q001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 3) and not exists (select 1 from questions x where x.body = $j$সমান ভরের দুটি বলের একটি স্থির অপরটির সাথে একমাত্রিক স্থিতিস্থাপক সংঘর্ষ হলে —$j$ and x.source_note = 'engine:HP1.4.3.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সমান ভর, স্থিতিস্থাপক: আঘাতকারী থামে, অন্যটি একই বেগে চলে।

অন্যগুলো কেন নয়:
- **ক:** শক্তি সংরক্ষণ ভঙ্গ।
- **গ:** এটা অস্থিতিস্থাপক।
- **ঘ:** ভরবেগ সংরক্ষণ ভঙ্গ হতো।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.4.4.t001', pg_temp.tid('phy1', 4, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.4.4.t001","topic":4,"level":2,"vars":{"m":{"set":[2,5,10,20]},"mu":{"set":[0.1,0.2,0.25,0.5]}},"variants":[{"stems":["অনুভূমিক মেঝেতে {m} kg ভরের বাক্সকে সমবেগে টানতে কত বল লাগবে? (μ = {mu}, g = 9.8 m/s²)"],"answer":"mu*m*9.8","unit":"N","format":"auto","distractors":[{"expr":"m*9.8","why":"এটা ওজন; ঘর্ষণ = μR।"},{"expr":"mu*m","why":"R = mg।"},{"expr":"0","why":"সমবেগে টানতেও ঘর্ষণ অতিক্রম করতে হয়।"}],"solution":["সমবেগ → F = f = μmg।","= {mu} × {m} × 9.8 = {=mu*m*9.8} N।"]},{"stems":["{m} kg ভরের একটি বাক্স অনুভূমিক মেঝেতে ধাক্কা খেয়ে চলছে। μ = {mu} হলে মন্দন কত? (g = 9.8 m/s²)"],"answer":"mu*9.8","unit":"m/s²","format":"auto","distractors":[{"expr":"mu*m*9.8","why":"এটা ঘর্ষণ বল; a = f/m।"},{"expr":"9.8","why":"a = μg।"},{"expr":"mu","why":"g দিয়ে গুণ।"}],"solution":["a = μmg/m = μg = {=mu*9.8} m/s² (ভরের ওপর নির্ভর করে না)।"]}],"concept":["গতীয় ঘর্ষণ f = μR; অনুভূমিক তলে R = mg।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 kg ভরের একটি বাক্স অনুভূমিক মেঝেতে ধাক্কা খেয়ে চলছে। μ = 0.1 হলে মন্দন কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.96 m/s²"},{"key":"b","text":"0.1 m/s²"},{"key":"c","text":"9.8 m/s²"},{"key":"d","text":"0.98 m/s²"}]$j$::jsonb, 'engine:HP1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 4) and not exists (select 1 from questions x where x.body = $j$10 kg ভরের একটি বাক্স অনুভূমিক মেঝেতে ধাক্কা খেয়ে চলছে। μ = 0.1 হলে মন্দন কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a = μmg/m = μg = 0.98 m/s² (ভরের ওপর নির্ভর করে না)।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** g দিয়ে গুণ।
- **গ:** এটা ঘর্ষণ বল; a = f/m।

> গতীয় ঘর্ষণ f = μR; অনুভূমিক তলে R = mg।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অনুভূমিক মেঝেতে 20 kg ভরের বাক্সকে সমবেগে টানতে কত বল লাগবে? (μ = 0.1, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"196 N"},{"key":"b","text":"2 N"},{"key":"c","text":"19.6 N"},{"key":"d","text":"0 N"}]$j$::jsonb, 'engine:HP1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 4) and not exists (select 1 from questions x where x.body = $j$অনুভূমিক মেঝেতে 20 kg ভরের বাক্সকে সমবেগে টানতে কত বল লাগবে? (μ = 0.1, g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সমবেগ → F = f = μmg।
= 0.1 × 20 × 9.8 = 19.6 N।

অন্যগুলো কেন নয়:
- **ক:** এটা ওজন; ঘর্ষণ = μR।
- **খ:** R = mg।
- **ঘ:** সমবেগে টানতেও ঘর্ষণ অতিক্রম করতে হয়।

> গতীয় ঘর্ষণ f = μR; অনুভূমিক তলে R = mg।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অনুভূমিক মেঝেতে 2 kg ভরের বাক্সকে সমবেগে টানতে কত বল লাগবে? (μ = 0.2, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.4 N"},{"key":"b","text":"19.6 N"},{"key":"c","text":"3.92 N"},{"key":"d","text":"0 N"}]$j$::jsonb, 'engine:HP1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 4) and not exists (select 1 from questions x where x.body = $j$অনুভূমিক মেঝেতে 2 kg ভরের বাক্সকে সমবেগে টানতে কত বল লাগবে? (μ = 0.2, g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সমবেগ → F = f = μmg।
= 0.2 × 2 × 9.8 = 3.92 N।

অন্যগুলো কেন নয়:
- **ক:** R = mg।
- **খ:** এটা ওজন; ঘর্ষণ = μR।
- **ঘ:** সমবেগে টানতেও ঘর্ষণ অতিক্রম করতে হয়।

> গতীয় ঘর্ষণ f = μR; অনুভূমিক তলে R = mg।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি বাক্স অনুভূমিক মেঝেতে ধাক্কা খেয়ে চলছে। μ = 0.25 হলে মন্দন কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.25 m/s²"},{"key":"b","text":"2.45 m/s²"},{"key":"c","text":"9.8 m/s²"},{"key":"d","text":"4.9 m/s²"}]$j$::jsonb, 'engine:HP1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 4) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি বাক্স অনুভূমিক মেঝেতে ধাক্কা খেয়ে চলছে। μ = 0.25 হলে মন্দন কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a = μmg/m = μg = 2.45 m/s² (ভরের ওপর নির্ভর করে না)।

অন্যগুলো কেন নয়:
- **ক:** g দিয়ে গুণ।
- **গ:** a = μg।
- **ঘ:** এটা ঘর্ষণ বল; a = f/m।

> গতীয় ঘর্ষণ f = μR; অনুভূমিক তলে R = mg।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 kg ভরের একটি বাক্স অনুভূমিক মেঝেতে ধাক্কা খেয়ে চলছে। μ = 0.1 হলে মন্দন কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.98 m/s²"},{"key":"b","text":"1.96 m/s²"},{"key":"c","text":"9.8 m/s²"},{"key":"d","text":"0.1 m/s²"}]$j$::jsonb, 'engine:HP1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 4) and not exists (select 1 from questions x where x.body = $j$10 kg ভরের একটি বাক্স অনুভূমিক মেঝেতে ধাক্কা খেয়ে চলছে। μ = 0.1 হলে মন্দন কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a = μmg/m = μg = 0.98 m/s² (ভরের ওপর নির্ভর করে না)।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** এটা ঘর্ষণ বল; a = f/m।
- **ঘ:** g দিয়ে গুণ।

> গতীয় ঘর্ষণ f = μR; অনুভূমিক তলে R = mg।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 kg ভরের একটি বাক্স অনুভূমিক মেঝেতে ধাক্কা খেয়ে চলছে। μ = 0.25 হলে মন্দন কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9.8 m/s²"},{"key":"b","text":"12.25 m/s²"},{"key":"c","text":"0.25 m/s²"},{"key":"d","text":"2.45 m/s²"}]$j$::jsonb, 'engine:HP1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 4) and not exists (select 1 from questions x where x.body = $j$5 kg ভরের একটি বাক্স অনুভূমিক মেঝেতে ধাক্কা খেয়ে চলছে। μ = 0.25 হলে মন্দন কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a = μmg/m = μg = 2.45 m/s² (ভরের ওপর নির্ভর করে না)।

অন্যগুলো কেন নয়:
- **ক:** a = μg।
- **খ:** এটা ঘর্ষণ বল; a = f/m।
- **গ:** g দিয়ে গুণ।

> গতীয় ঘর্ষণ f = μR; অনুভূমিক তলে R = mg।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অনুভূমিক মেঝেতে 5 kg ভরের বাক্সকে সমবেগে টানতে কত বল লাগবে? (μ = 0.2, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 N"},{"key":"b","text":"0 N"},{"key":"c","text":"49 N"},{"key":"d","text":"9.8 N"}]$j$::jsonb, 'engine:HP1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 4) and not exists (select 1 from questions x where x.body = $j$অনুভূমিক মেঝেতে 5 kg ভরের বাক্সকে সমবেগে টানতে কত বল লাগবে? (μ = 0.2, g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সমবেগ → F = f = μmg।
= 0.2 × 5 × 9.8 = 9.8 N।

অন্যগুলো কেন নয়:
- **ক:** R = mg।
- **খ:** সমবেগে টানতেও ঘর্ষণ অতিক্রম করতে হয়।
- **গ:** এটা ওজন; ঘর্ষণ = μR।

> গতীয় ঘর্ষণ f = μR; অনুভূমিক তলে R = mg।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অনুভূমিক মেঝেতে 10 kg ভরের বাক্সকে সমবেগে টানতে কত বল লাগবে? (μ = 0.5, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 N"},{"key":"b","text":"98 N"},{"key":"c","text":"49 N"},{"key":"d","text":"0 N"}]$j$::jsonb, 'engine:HP1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 4) and not exists (select 1 from questions x where x.body = $j$অনুভূমিক মেঝেতে 10 kg ভরের বাক্সকে সমবেগে টানতে কত বল লাগবে? (μ = 0.5, g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সমবেগ → F = f = μmg।
= 0.5 × 10 × 9.8 = 49 N।

অন্যগুলো কেন নয়:
- **ক:** R = mg।
- **খ:** এটা ওজন; ঘর্ষণ = μR।
- **ঘ:** সমবেগে টানতেও ঘর্ষণ অতিক্রম করতে হয়।

> গতীয় ঘর্ষণ f = μR; অনুভূমিক তলে R = mg।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অনুভূমিক মেঝেতে 5 kg ভরের বাক্সকে সমবেগে টানতে কত বল লাগবে? (μ = 0.2, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0 N"},{"key":"b","text":"9.8 N"},{"key":"c","text":"1 N"},{"key":"d","text":"49 N"}]$j$::jsonb, 'engine:HP1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 4) and not exists (select 1 from questions x where x.body = $j$অনুভূমিক মেঝেতে 5 kg ভরের বাক্সকে সমবেগে টানতে কত বল লাগবে? (μ = 0.2, g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সমবেগ → F = f = μmg।
= 0.2 × 5 × 9.8 = 9.8 N।

অন্যগুলো কেন নয়:
- **ক:** সমবেগে টানতেও ঘর্ষণ অতিক্রম করতে হয়।
- **গ:** R = mg।
- **ঘ:** এটা ওজন; ঘর্ষণ = μR।

> গতীয় ঘর্ষণ f = μR; অনুভূমিক তলে R = mg।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 kg ভরের একটি বাক্স অনুভূমিক মেঝেতে ধাক্কা খেয়ে চলছে। μ = 0.25 হলে মন্দন কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.45 m/s²"},{"key":"b","text":"0.25 m/s²"},{"key":"c","text":"9.8 m/s²"},{"key":"d","text":"24.5 m/s²"}]$j$::jsonb, 'engine:HP1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 4) and not exists (select 1 from questions x where x.body = $j$10 kg ভরের একটি বাক্স অনুভূমিক মেঝেতে ধাক্কা খেয়ে চলছে। μ = 0.25 হলে মন্দন কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a = μmg/m = μg = 2.45 m/s² (ভরের ওপর নির্ভর করে না)।

অন্যগুলো কেন নয়:
- **খ:** g দিয়ে গুণ।
- **গ:** a = μg।
- **ঘ:** এটা ঘর্ষণ বল; a = f/m।

> গতীয় ঘর্ষণ f = μR; অনুভূমিক তলে R = mg।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অনুভূমিক মেঝেতে 20 kg ভরের বাক্সকে সমবেগে টানতে কত বল লাগবে? (μ = 0.25, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0 N"},{"key":"b","text":"5 N"},{"key":"c","text":"49 N"},{"key":"d","text":"196 N"}]$j$::jsonb, 'engine:HP1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 4) and not exists (select 1 from questions x where x.body = $j$অনুভূমিক মেঝেতে 20 kg ভরের বাক্সকে সমবেগে টানতে কত বল লাগবে? (μ = 0.25, g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সমবেগ → F = f = μmg।
= 0.25 × 20 × 9.8 = 49 N।

অন্যগুলো কেন নয়:
- **ক:** সমবেগে টানতেও ঘর্ষণ অতিক্রম করতে হয়।
- **খ:** R = mg।
- **ঘ:** এটা ওজন; ঘর্ষণ = μR।

> গতীয় ঘর্ষণ f = μR; অনুভূমিক তলে R = mg।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অনুভূমিক মেঝেতে 5 kg ভরের বাক্সকে সমবেগে টানতে কত বল লাগবে? (μ = 0.5, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0 N"},{"key":"b","text":"24.5 N"},{"key":"c","text":"49 N"},{"key":"d","text":"2.5 N"}]$j$::jsonb, 'engine:HP1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 4) and not exists (select 1 from questions x where x.body = $j$অনুভূমিক মেঝেতে 5 kg ভরের বাক্সকে সমবেগে টানতে কত বল লাগবে? (μ = 0.5, g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সমবেগ → F = f = μmg।
= 0.5 × 5 × 9.8 = 24.5 N।

অন্যগুলো কেন নয়:
- **ক:** সমবেগে টানতেও ঘর্ষণ অতিক্রম করতে হয়।
- **গ:** এটা ওজন; ঘর্ষণ = μR।
- **ঘ:** R = mg।

> গতীয় ঘর্ষণ f = μR; অনুভূমিক তলে R = mg।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 kg ভরের একটি বাক্স অনুভূমিক মেঝেতে ধাক্কা খেয়ে চলছে। μ = 0.25 হলে মন্দন কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.45 m/s²"},{"key":"b","text":"9.8 m/s²"},{"key":"c","text":"24.5 m/s²"},{"key":"d","text":"0.25 m/s²"}]$j$::jsonb, 'engine:HP1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 4) and not exists (select 1 from questions x where x.body = $j$10 kg ভরের একটি বাক্স অনুভূমিক মেঝেতে ধাক্কা খেয়ে চলছে। μ = 0.25 হলে মন্দন কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a = μmg/m = μg = 2.45 m/s² (ভরের ওপর নির্ভর করে না)।

অন্যগুলো কেন নয়:
- **খ:** a = μg।
- **গ:** এটা ঘর্ষণ বল; a = f/m।
- **ঘ:** g দিয়ে গুণ।

> গতীয় ঘর্ষণ f = μR; অনুভূমিক তলে R = mg।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 kg ভরের একটি বাক্স অনুভূমিক মেঝেতে ধাক্কা খেয়ে চলছে। μ = 0.2 হলে মন্দন কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9.8 m/s²"},{"key":"b","text":"39.2 m/s²"},{"key":"c","text":"1.96 m/s²"},{"key":"d","text":"0.2 m/s²"}]$j$::jsonb, 'engine:HP1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 4) and not exists (select 1 from questions x where x.body = $j$20 kg ভরের একটি বাক্স অনুভূমিক মেঝেতে ধাক্কা খেয়ে চলছে। μ = 0.2 হলে মন্দন কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$a = μmg/m = μg = 1.96 m/s² (ভরের ওপর নির্ভর করে না)।

অন্যগুলো কেন নয়:
- **ক:** a = μg।
- **খ:** এটা ঘর্ষণ বল; a = f/m।
- **ঘ:** g দিয়ে গুণ।

> গতীয় ঘর্ষণ f = μR; অনুভূমিক তলে R = mg।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অনুভূমিক মেঝেতে 5 kg ভরের বাক্সকে সমবেগে টানতে কত বল লাগবে? (μ = 0.5, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.5 N"},{"key":"b","text":"24.5 N"},{"key":"c","text":"0 N"},{"key":"d","text":"49 N"}]$j$::jsonb, 'engine:HP1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 4) and not exists (select 1 from questions x where x.body = $j$অনুভূমিক মেঝেতে 5 kg ভরের বাক্সকে সমবেগে টানতে কত বল লাগবে? (μ = 0.5, g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সমবেগ → F = f = μmg।
= 0.5 × 5 × 9.8 = 24.5 N।

অন্যগুলো কেন নয়:
- **ক:** R = mg।
- **গ:** সমবেগে টানতেও ঘর্ষণ অতিক্রম করতে হয়।
- **ঘ:** এটা ওজন; ঘর্ষণ = μR।

> গতীয় ঘর্ষণ f = μR; অনুভূমিক তলে R = mg।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 kg ভরের একটি বাক্স অনুভূমিক মেঝেতে ধাক্কা খেয়ে চলছে। μ = 0.5 হলে মন্দন কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9.8 m/s²"},{"key":"b","text":"0.5 m/s²"},{"key":"c","text":"4.9 m/s²"},{"key":"d","text":"24.5 m/s²"}]$j$::jsonb, 'engine:HP1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 4) and not exists (select 1 from questions x where x.body = $j$5 kg ভরের একটি বাক্স অনুভূমিক মেঝেতে ধাক্কা খেয়ে চলছে। μ = 0.5 হলে মন্দন কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$a = μmg/m = μg = 4.9 m/s² (ভরের ওপর নির্ভর করে না)।

অন্যগুলো কেন নয়:
- **ক:** a = μg।
- **খ:** g দিয়ে গুণ।
- **ঘ:** এটা ঘর্ষণ বল; a = f/m।

> গতীয় ঘর্ষণ f = μR; অনুভূমিক তলে R = mg।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 kg ভরের একটি বাক্স অনুভূমিক মেঝেতে ধাক্কা খেয়ে চলছে। μ = 0.1 হলে মন্দন কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.98 m/s²"},{"key":"b","text":"9.8 m/s²"},{"key":"c","text":"19.6 m/s²"},{"key":"d","text":"0.1 m/s²"}]$j$::jsonb, 'engine:HP1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 4) and not exists (select 1 from questions x where x.body = $j$20 kg ভরের একটি বাক্স অনুভূমিক মেঝেতে ধাক্কা খেয়ে চলছে। μ = 0.1 হলে মন্দন কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a = μmg/m = μg = 0.98 m/s² (ভরের ওপর নির্ভর করে না)।

অন্যগুলো কেন নয়:
- **খ:** a = μg।
- **গ:** এটা ঘর্ষণ বল; a = f/m।
- **ঘ:** g দিয়ে গুণ।

> গতীয় ঘর্ষণ f = μR; অনুভূমিক তলে R = mg।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 kg ভরের একটি বাক্স অনুভূমিক মেঝেতে ধাক্কা খেয়ে চলছে। μ = 0.25 হলে মন্দন কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9.8 m/s²"},{"key":"b","text":"12.25 m/s²"},{"key":"c","text":"2.45 m/s²"},{"key":"d","text":"0.25 m/s²"}]$j$::jsonb, 'engine:HP1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 4) and not exists (select 1 from questions x where x.body = $j$5 kg ভরের একটি বাক্স অনুভূমিক মেঝেতে ধাক্কা খেয়ে চলছে। μ = 0.25 হলে মন্দন কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$a = μmg/m = μg = 2.45 m/s² (ভরের ওপর নির্ভর করে না)।

অন্যগুলো কেন নয়:
- **ক:** a = μg।
- **খ:** এটা ঘর্ষণ বল; a = f/m।
- **ঘ:** g দিয়ে গুণ।

> গতীয় ঘর্ষণ f = μR; অনুভূমিক তলে R = mg।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অনুভূমিক মেঝেতে 5 kg ভরের বাক্সকে সমবেগে টানতে কত বল লাগবে? (μ = 0.25, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12.25 N"},{"key":"b","text":"1.25 N"},{"key":"c","text":"0 N"},{"key":"d","text":"49 N"}]$j$::jsonb, 'engine:HP1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 4) and not exists (select 1 from questions x where x.body = $j$অনুভূমিক মেঝেতে 5 kg ভরের বাক্সকে সমবেগে টানতে কত বল লাগবে? (μ = 0.25, g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সমবেগ → F = f = μmg।
= 0.25 × 5 × 9.8 = 12.25 N।

অন্যগুলো কেন নয়:
- **খ:** R = mg।
- **গ:** সমবেগে টানতেও ঘর্ষণ অতিক্রম করতে হয়।
- **ঘ:** এটা ওজন; ঘর্ষণ = μR।

> গতীয় ঘর্ষণ f = μR; অনুভূমিক তলে R = mg।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অনুভূমিক মেঝেতে 20 kg ভরের বাক্সকে সমবেগে টানতে কত বল লাগবে? (μ = 0.2, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 N"},{"key":"b","text":"196 N"},{"key":"c","text":"39.2 N"},{"key":"d","text":"0 N"}]$j$::jsonb, 'engine:HP1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 4) and not exists (select 1 from questions x where x.body = $j$অনুভূমিক মেঝেতে 20 kg ভরের বাক্সকে সমবেগে টানতে কত বল লাগবে? (μ = 0.2, g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সমবেগ → F = f = μmg।
= 0.2 × 20 × 9.8 = 39.2 N।

অন্যগুলো কেন নয়:
- **ক:** R = mg।
- **খ:** এটা ওজন; ঘর্ষণ = μR।
- **ঘ:** সমবেগে টানতেও ঘর্ষণ অতিক্রম করতে হয়।

> গতীয় ঘর্ষণ f = μR; অনুভূমিক তলে R = mg।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.4.4.t002', pg_temp.tid('phy1', 4, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.4.4.t002","topic":4,"level":2,"contexts":[{"th":30,"mu":"\\dfrac{1}{\\sqrt{3}}"},{"th":45,"mu":"1"},{"th":60,"mu":"\\sqrt{3}"}],"variants":[{"stems":["একটি নততলের নতি কোণ {th}° হলে বস্তুটি নামতে শুরু করে। স্থিতি ঘর্ষণ গুণাঙ্ক কত?"],"answer_text":"${mu}$","distractors":[{"text":"$\\sin {th}^\\circ$","why":"μ = tan θ (বিরাম কোণ)।"},{"text":"$\\cos {th}^\\circ$","why":"μ = tan θ।"},{"text":"${th}$","why":"কোণ নয়, tan θ।"}],"solution":["সীমায় mg sinθ = μ mg cosθ।","μ = tan {th}° = ${mu}$।"]}],"concept":["বিরাম কোণ λ: μ = tan λ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নততলের নতি কোণ 45° হলে বস্তুটি নামতে শুরু করে। স্থিতি ঘর্ষণ গুণাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$1$"},{"key":"b","text":"$\\cos 45^\\circ$"},{"key":"c","text":"$45$"},{"key":"d","text":"$\\sin 45^\\circ$"}]$j$::jsonb, 'engine:HP1.4.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 4) and not exists (select 1 from questions x where x.body = $j$একটি নততলের নতি কোণ 45° হলে বস্তুটি নামতে শুরু করে। স্থিতি ঘর্ষণ গুণাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.4.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সীমায় mg sinθ = μ mg cosθ।
μ = tan 45° = $1$।

অন্যগুলো কেন নয়:
- **খ:** μ = tan θ।
- **গ:** কোণ নয়, tan θ।
- **ঘ:** μ = tan θ (বিরাম কোণ)।

> বিরাম কোণ λ: μ = tan λ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নততলের নতি কোণ 30° হলে বস্তুটি নামতে শুরু করে। স্থিতি ঘর্ষণ গুণাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$30$"},{"key":"b","text":"$\\cos 30^\\circ$"},{"key":"c","text":"$\\sin 30^\\circ$"},{"key":"d","text":"$\\dfrac{1}{\\sqrt{3}}$"}]$j$::jsonb, 'engine:HP1.4.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 4) and not exists (select 1 from questions x where x.body = $j$একটি নততলের নতি কোণ 30° হলে বস্তুটি নামতে শুরু করে। স্থিতি ঘর্ষণ গুণাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.4.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সীমায় mg sinθ = μ mg cosθ।
μ = tan 30° = $\dfrac{1}{\sqrt{3}}$।

অন্যগুলো কেন নয়:
- **ক:** কোণ নয়, tan θ।
- **খ:** μ = tan θ।
- **গ:** μ = tan θ (বিরাম কোণ)।

> বিরাম কোণ λ: μ = tan λ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নততলের নতি কোণ 60° হলে বস্তুটি নামতে শুরু করে। স্থিতি ঘর্ষণ গুণাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$60$"},{"key":"b","text":"$\\sqrt{3}$"},{"key":"c","text":"$\\sin 60^\\circ$"},{"key":"d","text":"$\\cos 60^\\circ$"}]$j$::jsonb, 'engine:HP1.4.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 4) and not exists (select 1 from questions x where x.body = $j$একটি নততলের নতি কোণ 60° হলে বস্তুটি নামতে শুরু করে। স্থিতি ঘর্ষণ গুণাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.4.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সীমায় mg sinθ = μ mg cosθ।
μ = tan 60° = $\sqrt{3}$।

অন্যগুলো কেন নয়:
- **ক:** কোণ নয়, tan θ।
- **গ:** μ = tan θ (বিরাম কোণ)।
- **ঘ:** μ = tan θ।

> বিরাম কোণ λ: μ = tan λ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নততলের নতি কোণ 45° হলে বস্তুটি নামতে শুরু করে। স্থিতি ঘর্ষণ গুণাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\sin 45^\\circ$"},{"key":"b","text":"$1$"},{"key":"c","text":"$\\cos 45^\\circ$"},{"key":"d","text":"$45$"}]$j$::jsonb, 'engine:HP1.4.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 4) and not exists (select 1 from questions x where x.body = $j$একটি নততলের নতি কোণ 45° হলে বস্তুটি নামতে শুরু করে। স্থিতি ঘর্ষণ গুণাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.4.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সীমায় mg sinθ = μ mg cosθ।
μ = tan 45° = $1$।

অন্যগুলো কেন নয়:
- **ক:** μ = tan θ (বিরাম কোণ)।
- **গ:** μ = tan θ।
- **ঘ:** কোণ নয়, tan θ।

> বিরাম কোণ λ: μ = tan λ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নততলের নতি কোণ 30° হলে বস্তুটি নামতে শুরু করে। স্থিতি ঘর্ষণ গুণাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\sin 30^\\circ$"},{"key":"b","text":"$\\cos 30^\\circ$"},{"key":"c","text":"$30$"},{"key":"d","text":"$\\dfrac{1}{\\sqrt{3}}$"}]$j$::jsonb, 'engine:HP1.4.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 4) and not exists (select 1 from questions x where x.body = $j$একটি নততলের নতি কোণ 30° হলে বস্তুটি নামতে শুরু করে। স্থিতি ঘর্ষণ গুণাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.4.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সীমায় mg sinθ = μ mg cosθ।
μ = tan 30° = $\dfrac{1}{\sqrt{3}}$।

অন্যগুলো কেন নয়:
- **ক:** μ = tan θ (বিরাম কোণ)।
- **খ:** μ = tan θ।
- **গ:** কোণ নয়, tan θ।

> বিরাম কোণ λ: μ = tan λ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নততলের নতি কোণ 60° হলে বস্তুটি নামতে শুরু করে। স্থিতি ঘর্ষণ গুণাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\sqrt{3}$"},{"key":"b","text":"$60$"},{"key":"c","text":"$\\sin 60^\\circ$"},{"key":"d","text":"$\\cos 60^\\circ$"}]$j$::jsonb, 'engine:HP1.4.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 4) and not exists (select 1 from questions x where x.body = $j$একটি নততলের নতি কোণ 60° হলে বস্তুটি নামতে শুরু করে। স্থিতি ঘর্ষণ গুণাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.4.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সীমায় mg sinθ = μ mg cosθ।
μ = tan 60° = $\sqrt{3}$।

অন্যগুলো কেন নয়:
- **খ:** কোণ নয়, tan θ।
- **গ:** μ = tan θ (বিরাম কোণ)।
- **ঘ:** μ = tan θ।

> বিরাম কোণ λ: μ = tan λ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নততলের নতি কোণ 30° হলে বস্তুটি নামতে শুরু করে। স্থিতি ঘর্ষণ গুণাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\dfrac{1}{\\sqrt{3}}$"},{"key":"b","text":"$\\cos 30^\\circ$"},{"key":"c","text":"$\\sin 30^\\circ$"},{"key":"d","text":"$30$"}]$j$::jsonb, 'engine:HP1.4.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 4) and not exists (select 1 from questions x where x.body = $j$একটি নততলের নতি কোণ 30° হলে বস্তুটি নামতে শুরু করে। স্থিতি ঘর্ষণ গুণাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.4.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সীমায় mg sinθ = μ mg cosθ।
μ = tan 30° = $\dfrac{1}{\sqrt{3}}$।

অন্যগুলো কেন নয়:
- **খ:** μ = tan θ।
- **গ:** μ = tan θ (বিরাম কোণ)।
- **ঘ:** কোণ নয়, tan θ।

> বিরাম কোণ λ: μ = tan λ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নততলের নতি কোণ 60° হলে বস্তুটি নামতে শুরু করে। স্থিতি ঘর্ষণ গুণাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\cos 60^\\circ$"},{"key":"b","text":"$\\sqrt{3}$"},{"key":"c","text":"$\\sin 60^\\circ$"},{"key":"d","text":"$60$"}]$j$::jsonb, 'engine:HP1.4.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 4) and not exists (select 1 from questions x where x.body = $j$একটি নততলের নতি কোণ 60° হলে বস্তুটি নামতে শুরু করে। স্থিতি ঘর্ষণ গুণাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.4.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সীমায় mg sinθ = μ mg cosθ।
μ = tan 60° = $\sqrt{3}$।

অন্যগুলো কেন নয়:
- **ক:** μ = tan θ।
- **গ:** μ = tan θ (বিরাম কোণ)।
- **ঘ:** কোণ নয়, tan θ।

> বিরাম কোণ λ: μ = tan λ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নততলের নতি কোণ 45° হলে বস্তুটি নামতে শুরু করে। স্থিতি ঘর্ষণ গুণাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$45$"},{"key":"b","text":"$\\sin 45^\\circ$"},{"key":"c","text":"$1$"},{"key":"d","text":"$\\cos 45^\\circ$"}]$j$::jsonb, 'engine:HP1.4.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 4) and not exists (select 1 from questions x where x.body = $j$একটি নততলের নতি কোণ 45° হলে বস্তুটি নামতে শুরু করে। স্থিতি ঘর্ষণ গুণাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.4.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সীমায় mg sinθ = μ mg cosθ।
μ = tan 45° = $1$।

অন্যগুলো কেন নয়:
- **ক:** কোণ নয়, tan θ।
- **খ:** μ = tan θ (বিরাম কোণ)।
- **ঘ:** μ = tan θ।

> বিরাম কোণ λ: μ = tan λ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নততলের নতি কোণ 45° হলে বস্তুটি নামতে শুরু করে। স্থিতি ঘর্ষণ গুণাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\cos 45^\\circ$"},{"key":"b","text":"$45$"},{"key":"c","text":"$1$"},{"key":"d","text":"$\\sin 45^\\circ$"}]$j$::jsonb, 'engine:HP1.4.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 4) and not exists (select 1 from questions x where x.body = $j$একটি নততলের নতি কোণ 45° হলে বস্তুটি নামতে শুরু করে। স্থিতি ঘর্ষণ গুণাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.4.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সীমায় mg sinθ = μ mg cosθ।
μ = tan 45° = $1$।

অন্যগুলো কেন নয়:
- **ক:** μ = tan θ।
- **খ:** কোণ নয়, tan θ।
- **ঘ:** μ = tan θ (বিরাম কোণ)।

> বিরাম কোণ λ: μ = tan λ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.4.5.t001', pg_temp.tid('phy1', 4, 5), 'template', 3, 'board', 'bn', $j${"kind":"template","id":"HP1.4.5.t001","topic":5,"level":3,"vars":{"m1":{"set":[2,3,4,5]},"m2":{"set":[1,2,3]}},"constraints":["m1 > m2"],"variants":[{"stems":["একটি হালকা ঘর্ষণহীন পুলির দুই পাশে {m1} kg ও {m2} kg ভর ঝোলানো (অ্যাটউড যন্ত্র)। ত্বরণ কত? (g = 9.8 m/s²)"],"answer":"(m1-m2)*9.8/(m1+m2)","unit":"m/s²","format":"auto","distractors":[{"expr":"9.8","why":"দুই পাশের ওজনের পার্থক্যই চালক বল।"},{"expr":"(m1-m2)*9.8/m1","why":"মোট ভর (m₁ + m₂) চলে।"},{"expr":"(m1+m2)*9.8/(m1-m2)","why":"উল্টো হয়ে গেছে।"}],"solution":["a = (m₁ − m₂)g/(m₁ + m₂)।","= {=m1-m2}×9.8/{=m1+m2} = {=(m1-m2)*9.8/(m1+m2)} m/s²।"]},{"stems":["একটি হালকা ঘর্ষণহীন পুলির দুই পাশে {m1} kg ও {m2} kg ভর ঝোলানো। সুতার টান কত? (g = 9.8 m/s²)"],"answer":"2*m1*m2*9.8/(m1+m2)","unit":"N","format":"auto","distractors":[{"expr":"m1*9.8","why":"ভারী ভর ত্বরিত হচ্ছে, তাই T < m₁g।"},{"expr":"m2*9.8","why":"হালকা ভর উপরে ত্বরিত, তাই T > m₂g।"},{"expr":"(m1+m2)*9.8","why":"T = 2m₁m₂g/(m₁ + m₂)।"}],"solution":["T = 2m₁m₂g/(m₁ + m₂)।","= 2×{m1}×{m2}×9.8/{=m1+m2} = {=2*m1*m2*9.8/(m1+m2)} N।"]}],"concept":["অ্যাটউড: a = (m₁−m₂)g/(m₁+m₂), T = 2m₁m₂g/(m₁+m₂)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হালকা ঘর্ষণহীন পুলির দুই পাশে 4 kg ও 1 kg ভর ঝোলানো। সুতার টান কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"15.68 N"},{"key":"b","text":"39.2 N"},{"key":"c","text":"49 N"},{"key":"d","text":"9.8 N"}]$j$::jsonb, 'engine:HP1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$একটি হালকা ঘর্ষণহীন পুলির দুই পাশে 4 kg ও 1 kg ভর ঝোলানো। সুতার টান কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T = 2m₁m₂g/(m₁ + m₂)।
= 2×4×1×9.8/5 = 15.68 N।

অন্যগুলো কেন নয়:
- **খ:** ভারী ভর ত্বরিত হচ্ছে, তাই T < m₁g।
- **গ:** T = 2m₁m₂g/(m₁ + m₂)।
- **ঘ:** হালকা ভর উপরে ত্বরিত, তাই T > m₂g।

> অ্যাটউড: a = (m₁−m₂)g/(m₁+m₂), T = 2m₁m₂g/(m₁+m₂)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হালকা ঘর্ষণহীন পুলির দুই পাশে 3 kg ও 1 kg ভর ঝোলানো। সুতার টান কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"39.2 N"},{"key":"b","text":"14.7 N"},{"key":"c","text":"29.4 N"},{"key":"d","text":"9.8 N"}]$j$::jsonb, 'engine:HP1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$একটি হালকা ঘর্ষণহীন পুলির দুই পাশে 3 kg ও 1 kg ভর ঝোলানো। সুতার টান কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T = 2m₁m₂g/(m₁ + m₂)।
= 2×3×1×9.8/4 = 14.7 N।

অন্যগুলো কেন নয়:
- **ক:** T = 2m₁m₂g/(m₁ + m₂)।
- **গ:** ভারী ভর ত্বরিত হচ্ছে, তাই T < m₁g।
- **ঘ:** হালকা ভর উপরে ত্বরিত, তাই T > m₂g।

> অ্যাটউড: a = (m₁−m₂)g/(m₁+m₂), T = 2m₁m₂g/(m₁+m₂)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হালকা ঘর্ষণহীন পুলির দুই পাশে 4 kg ও 1 kg ভর ঝোলানো (অ্যাটউড যন্ত্র)। ত্বরণ কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"5.88 m/s²"},{"key":"b","text":"9.8 m/s²"},{"key":"c","text":"$\\frac{49}{3}$ m/s²"},{"key":"d","text":"7.35 m/s²"}]$j$::jsonb, 'engine:HP1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$একটি হালকা ঘর্ষণহীন পুলির দুই পাশে 4 kg ও 1 kg ভর ঝোলানো (অ্যাটউড যন্ত্র)। ত্বরণ কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a = (m₁ − m₂)g/(m₁ + m₂)।
= 3×9.8/5 = 5.88 m/s²।

অন্যগুলো কেন নয়:
- **খ:** দুই পাশের ওজনের পার্থক্যই চালক বল।
- **গ:** উল্টো হয়ে গেছে।
- **ঘ:** মোট ভর (m₁ + m₂) চলে।

> অ্যাটউড: a = (m₁−m₂)g/(m₁+m₂), T = 2m₁m₂g/(m₁+m₂)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হালকা ঘর্ষণহীন পুলির দুই পাশে 3 kg ও 2 kg ভর ঝোলানো। সুতার টান কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"23.52 N"},{"key":"b","text":"19.6 N"},{"key":"c","text":"29.4 N"},{"key":"d","text":"49 N"}]$j$::jsonb, 'engine:HP1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$একটি হালকা ঘর্ষণহীন পুলির দুই পাশে 3 kg ও 2 kg ভর ঝোলানো। সুতার টান কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T = 2m₁m₂g/(m₁ + m₂)।
= 2×3×2×9.8/5 = 23.52 N।

অন্যগুলো কেন নয়:
- **খ:** হালকা ভর উপরে ত্বরিত, তাই T > m₂g।
- **গ:** ভারী ভর ত্বরিত হচ্ছে, তাই T < m₁g।
- **ঘ:** T = 2m₁m₂g/(m₁ + m₂)।

> অ্যাটউড: a = (m₁−m₂)g/(m₁+m₂), T = 2m₁m₂g/(m₁+m₂)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হালকা ঘর্ষণহীন পুলির দুই পাশে 4 kg ও 3 kg ভর ঝোলানো। সুতার টান কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"39.2 N"},{"key":"b","text":"68.6 N"},{"key":"c","text":"33.6 N"},{"key":"d","text":"29.4 N"}]$j$::jsonb, 'engine:HP1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$একটি হালকা ঘর্ষণহীন পুলির দুই পাশে 4 kg ও 3 kg ভর ঝোলানো। সুতার টান কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T = 2m₁m₂g/(m₁ + m₂)।
= 2×4×3×9.8/7 = 33.6 N।

অন্যগুলো কেন নয়:
- **ক:** ভারী ভর ত্বরিত হচ্ছে, তাই T < m₁g।
- **খ:** T = 2m₁m₂g/(m₁ + m₂)।
- **ঘ:** হালকা ভর উপরে ত্বরিত, তাই T > m₂g।

> অ্যাটউড: a = (m₁−m₂)g/(m₁+m₂), T = 2m₁m₂g/(m₁+m₂)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হালকা ঘর্ষণহীন পুলির দুই পাশে 3 kg ও 1 kg ভর ঝোলানো। সুতার টান কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"29.4 N"},{"key":"b","text":"39.2 N"},{"key":"c","text":"14.7 N"},{"key":"d","text":"9.8 N"}]$j$::jsonb, 'engine:HP1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$একটি হালকা ঘর্ষণহীন পুলির দুই পাশে 3 kg ও 1 kg ভর ঝোলানো। সুতার টান কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T = 2m₁m₂g/(m₁ + m₂)।
= 2×3×1×9.8/4 = 14.7 N।

অন্যগুলো কেন নয়:
- **ক:** ভারী ভর ত্বরিত হচ্ছে, তাই T < m₁g।
- **খ:** T = 2m₁m₂g/(m₁ + m₂)।
- **ঘ:** হালকা ভর উপরে ত্বরিত, তাই T > m₂g।

> অ্যাটউড: a = (m₁−m₂)g/(m₁+m₂), T = 2m₁m₂g/(m₁+m₂)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হালকা ঘর্ষণহীন পুলির দুই পাশে 4 kg ও 3 kg ভর ঝোলানো (অ্যাটউড যন্ত্র)। ত্বরণ কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"2.45 m/s²"},{"key":"b","text":"1.4 m/s²"},{"key":"c","text":"9.8 m/s²"},{"key":"d","text":"68.6 m/s²"}]$j$::jsonb, 'engine:HP1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$একটি হালকা ঘর্ষণহীন পুলির দুই পাশে 4 kg ও 3 kg ভর ঝোলানো (অ্যাটউড যন্ত্র)। ত্বরণ কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a = (m₁ − m₂)g/(m₁ + m₂)।
= 1×9.8/7 = 1.4 m/s²।

অন্যগুলো কেন নয়:
- **ক:** মোট ভর (m₁ + m₂) চলে।
- **গ:** দুই পাশের ওজনের পার্থক্যই চালক বল।
- **ঘ:** উল্টো হয়ে গেছে।

> অ্যাটউড: a = (m₁−m₂)g/(m₁+m₂), T = 2m₁m₂g/(m₁+m₂)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হালকা ঘর্ষণহীন পুলির দুই পাশে 5 kg ও 3 kg ভর ঝোলানো। সুতার টান কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"49 N"},{"key":"b","text":"36.75 N"},{"key":"c","text":"29.4 N"},{"key":"d","text":"78.4 N"}]$j$::jsonb, 'engine:HP1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$একটি হালকা ঘর্ষণহীন পুলির দুই পাশে 5 kg ও 3 kg ভর ঝোলানো। সুতার টান কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T = 2m₁m₂g/(m₁ + m₂)।
= 2×5×3×9.8/8 = 36.75 N।

অন্যগুলো কেন নয়:
- **ক:** ভারী ভর ত্বরিত হচ্ছে, তাই T < m₁g।
- **গ:** হালকা ভর উপরে ত্বরিত, তাই T > m₂g।
- **ঘ:** T = 2m₁m₂g/(m₁ + m₂)।

> অ্যাটউড: a = (m₁−m₂)g/(m₁+m₂), T = 2m₁m₂g/(m₁+m₂)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হালকা ঘর্ষণহীন পুলির দুই পাশে 5 kg ও 1 kg ভর ঝোলানো। সুতার টান কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$\\frac{49}{3}$ N"},{"key":"b","text":"9.8 N"},{"key":"c","text":"49 N"},{"key":"d","text":"58.8 N"}]$j$::jsonb, 'engine:HP1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$একটি হালকা ঘর্ষণহীন পুলির দুই পাশে 5 kg ও 1 kg ভর ঝোলানো। সুতার টান কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T = 2m₁m₂g/(m₁ + m₂)।
= 2×5×1×9.8/6 = $\frac{49}{3}$ N।

অন্যগুলো কেন নয়:
- **খ:** হালকা ভর উপরে ত্বরিত, তাই T > m₂g।
- **গ:** ভারী ভর ত্বরিত হচ্ছে, তাই T < m₁g।
- **ঘ:** T = 2m₁m₂g/(m₁ + m₂)।

> অ্যাটউড: a = (m₁−m₂)g/(m₁+m₂), T = 2m₁m₂g/(m₁+m₂)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হালকা ঘর্ষণহীন পুলির দুই পাশে 5 kg ও 3 kg ভর ঝোলানো। সুতার টান কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"49 N"},{"key":"b","text":"78.4 N"},{"key":"c","text":"29.4 N"},{"key":"d","text":"36.75 N"}]$j$::jsonb, 'engine:HP1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$একটি হালকা ঘর্ষণহীন পুলির দুই পাশে 5 kg ও 3 kg ভর ঝোলানো। সুতার টান কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T = 2m₁m₂g/(m₁ + m₂)।
= 2×5×3×9.8/8 = 36.75 N।

অন্যগুলো কেন নয়:
- **ক:** ভারী ভর ত্বরিত হচ্ছে, তাই T < m₁g।
- **খ:** T = 2m₁m₂g/(m₁ + m₂)।
- **গ:** হালকা ভর উপরে ত্বরিত, তাই T > m₂g।

> অ্যাটউড: a = (m₁−m₂)g/(m₁+m₂), T = 2m₁m₂g/(m₁+m₂)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হালকা ঘর্ষণহীন পুলির দুই পাশে 5 kg ও 2 kg ভর ঝোলানো (অ্যাটউড যন্ত্র)। ত্বরণ কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"4.2 m/s²"},{"key":"b","text":"8.4 m/s²"},{"key":"c","text":"9.8 m/s²"},{"key":"d","text":"5.88 m/s²"}]$j$::jsonb, 'engine:HP1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$একটি হালকা ঘর্ষণহীন পুলির দুই পাশে 5 kg ও 2 kg ভর ঝোলানো (অ্যাটউড যন্ত্র)। ত্বরণ কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a = (m₁ − m₂)g/(m₁ + m₂)।
= 3×9.8/7 = 4.2 m/s²।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** দুই পাশের ওজনের পার্থক্যই চালক বল।
- **ঘ:** মোট ভর (m₁ + m₂) চলে।

> অ্যাটউড: a = (m₁−m₂)g/(m₁+m₂), T = 2m₁m₂g/(m₁+m₂)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হালকা ঘর্ষণহীন পুলির দুই পাশে 4 kg ও 1 kg ভর ঝোলানো (অ্যাটউড যন্ত্র)। ত্বরণ কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"9.8 m/s²"},{"key":"b","text":"$\\frac{49}{3}$ m/s²"},{"key":"c","text":"7.35 m/s²"},{"key":"d","text":"5.88 m/s²"}]$j$::jsonb, 'engine:HP1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$একটি হালকা ঘর্ষণহীন পুলির দুই পাশে 4 kg ও 1 kg ভর ঝোলানো (অ্যাটউড যন্ত্র)। ত্বরণ কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a = (m₁ − m₂)g/(m₁ + m₂)।
= 3×9.8/5 = 5.88 m/s²।

অন্যগুলো কেন নয়:
- **ক:** দুই পাশের ওজনের পার্থক্যই চালক বল।
- **খ:** উল্টো হয়ে গেছে।
- **গ:** মোট ভর (m₁ + m₂) চলে।

> অ্যাটউড: a = (m₁−m₂)g/(m₁+m₂), T = 2m₁m₂g/(m₁+m₂)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হালকা ঘর্ষণহীন পুলির দুই পাশে 3 kg ও 1 kg ভর ঝোলানো (অ্যাটউড যন্ত্র)। ত্বরণ কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"19.6 m/s²"},{"key":"b","text":"4.9 m/s²"},{"key":"c","text":"9.8 m/s²"},{"key":"d","text":"2.45 m/s²"}]$j$::jsonb, 'engine:HP1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$একটি হালকা ঘর্ষণহীন পুলির দুই পাশে 3 kg ও 1 kg ভর ঝোলানো (অ্যাটউড যন্ত্র)। ত্বরণ কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a = (m₁ − m₂)g/(m₁ + m₂)।
= 2×9.8/4 = 4.9 m/s²।

অন্যগুলো কেন নয়:
- **ক:** উল্টো হয়ে গেছে।
- **গ:** দুই পাশের ওজনের পার্থক্যই চালক বল।
- **ঘ:** A common slip value — recheck each step.

> অ্যাটউড: a = (m₁−m₂)g/(m₁+m₂), T = 2m₁m₂g/(m₁+m₂)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হালকা ঘর্ষণহীন পুলির দুই পাশে 4 kg ও 3 kg ভর ঝোলানো। সুতার টান কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"68.6 N"},{"key":"b","text":"29.4 N"},{"key":"c","text":"33.6 N"},{"key":"d","text":"39.2 N"}]$j$::jsonb, 'engine:HP1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$একটি হালকা ঘর্ষণহীন পুলির দুই পাশে 4 kg ও 3 kg ভর ঝোলানো। সুতার টান কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T = 2m₁m₂g/(m₁ + m₂)।
= 2×4×3×9.8/7 = 33.6 N।

অন্যগুলো কেন নয়:
- **ক:** T = 2m₁m₂g/(m₁ + m₂)।
- **খ:** হালকা ভর উপরে ত্বরিত, তাই T > m₂g।
- **ঘ:** ভারী ভর ত্বরিত হচ্ছে, তাই T < m₁g।

> অ্যাটউড: a = (m₁−m₂)g/(m₁+m₂), T = 2m₁m₂g/(m₁+m₂)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হালকা ঘর্ষণহীন পুলির দুই পাশে 3 kg ও 2 kg ভর ঝোলানো (অ্যাটউড যন্ত্র)। ত্বরণ কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"9.8 m/s²"},{"key":"b","text":"3.92 m/s²"},{"key":"c","text":"1.96 m/s²"},{"key":"d","text":"49 m/s²"}]$j$::jsonb, 'engine:HP1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$একটি হালকা ঘর্ষণহীন পুলির দুই পাশে 3 kg ও 2 kg ভর ঝোলানো (অ্যাটউড যন্ত্র)। ত্বরণ কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$a = (m₁ − m₂)g/(m₁ + m₂)।
= 1×9.8/5 = 1.96 m/s²।

অন্যগুলো কেন নয়:
- **ক:** দুই পাশের ওজনের পার্থক্যই চালক বল।
- **খ:** A common slip value — recheck each step.
- **ঘ:** উল্টো হয়ে গেছে।

> অ্যাটউড: a = (m₁−m₂)g/(m₁+m₂), T = 2m₁m₂g/(m₁+m₂)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হালকা ঘর্ষণহীন পুলির দুই পাশে 3 kg ও 2 kg ভর ঝোলানো (অ্যাটউড যন্ত্র)। ত্বরণ কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"3.92 m/s²"},{"key":"b","text":"49 m/s²"},{"key":"c","text":"1.96 m/s²"},{"key":"d","text":"9.8 m/s²"}]$j$::jsonb, 'engine:HP1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$একটি হালকা ঘর্ষণহীন পুলির দুই পাশে 3 kg ও 2 kg ভর ঝোলানো (অ্যাটউড যন্ত্র)। ত্বরণ কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$a = (m₁ − m₂)g/(m₁ + m₂)।
= 1×9.8/5 = 1.96 m/s²।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** উল্টো হয়ে গেছে।
- **ঘ:** দুই পাশের ওজনের পার্থক্যই চালক বল।

> অ্যাটউড: a = (m₁−m₂)g/(m₁+m₂), T = 2m₁m₂g/(m₁+m₂)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হালকা ঘর্ষণহীন পুলির দুই পাশে 3 kg ও 1 kg ভর ঝোলানো (অ্যাটউড যন্ত্র)। ত্বরণ কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"9.8 m/s²"},{"key":"b","text":"4.9 m/s²"},{"key":"c","text":"2.45 m/s²"},{"key":"d","text":"19.6 m/s²"}]$j$::jsonb, 'engine:HP1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$একটি হালকা ঘর্ষণহীন পুলির দুই পাশে 3 kg ও 1 kg ভর ঝোলানো (অ্যাটউড যন্ত্র)। ত্বরণ কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a = (m₁ − m₂)g/(m₁ + m₂)।
= 2×9.8/4 = 4.9 m/s²।

অন্যগুলো কেন নয়:
- **ক:** দুই পাশের ওজনের পার্থক্যই চালক বল।
- **গ:** A common slip value — recheck each step.
- **ঘ:** উল্টো হয়ে গেছে।

> অ্যাটউড: a = (m₁−m₂)g/(m₁+m₂), T = 2m₁m₂g/(m₁+m₂)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হালকা ঘর্ষণহীন পুলির দুই পাশে 5 kg ও 3 kg ভর ঝোলানো (অ্যাটউড যন্ত্র)। ত্বরণ কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"39.2 m/s²"},{"key":"b","text":"3.92 m/s²"},{"key":"c","text":"9.8 m/s²"},{"key":"d","text":"2.45 m/s²"}]$j$::jsonb, 'engine:HP1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$একটি হালকা ঘর্ষণহীন পুলির দুই পাশে 5 kg ও 3 kg ভর ঝোলানো (অ্যাটউড যন্ত্র)। ত্বরণ কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a = (m₁ − m₂)g/(m₁ + m₂)।
= 2×9.8/8 = 2.45 m/s²।

অন্যগুলো কেন নয়:
- **ক:** উল্টো হয়ে গেছে।
- **খ:** মোট ভর (m₁ + m₂) চলে।
- **গ:** দুই পাশের ওজনের পার্থক্যই চালক বল।

> অ্যাটউড: a = (m₁−m₂)g/(m₁+m₂), T = 2m₁m₂g/(m₁+m₂)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হালকা ঘর্ষণহীন পুলির দুই পাশে 4 kg ও 3 kg ভর ঝোলানো। সুতার টান কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"33.6 N"},{"key":"b","text":"68.6 N"},{"key":"c","text":"39.2 N"},{"key":"d","text":"29.4 N"}]$j$::jsonb, 'engine:HP1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$একটি হালকা ঘর্ষণহীন পুলির দুই পাশে 4 kg ও 3 kg ভর ঝোলানো। সুতার টান কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T = 2m₁m₂g/(m₁ + m₂)।
= 2×4×3×9.8/7 = 33.6 N।

অন্যগুলো কেন নয়:
- **খ:** T = 2m₁m₂g/(m₁ + m₂)।
- **গ:** ভারী ভর ত্বরিত হচ্ছে, তাই T < m₁g।
- **ঘ:** হালকা ভর উপরে ত্বরিত, তাই T > m₂g।

> অ্যাটউড: a = (m₁−m₂)g/(m₁+m₂), T = 2m₁m₂g/(m₁+m₂)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হালকা ঘর্ষণহীন পুলির দুই পাশে 5 kg ও 1 kg ভর ঝোলানো। সুতার টান কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"9.8 N"},{"key":"b","text":"58.8 N"},{"key":"c","text":"$\\frac{49}{3}$ N"},{"key":"d","text":"49 N"}]$j$::jsonb, 'engine:HP1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$একটি হালকা ঘর্ষণহীন পুলির দুই পাশে 5 kg ও 1 kg ভর ঝোলানো। সুতার টান কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T = 2m₁m₂g/(m₁ + m₂)।
= 2×5×1×9.8/6 = $\frac{49}{3}$ N।

অন্যগুলো কেন নয়:
- **ক:** হালকা ভর উপরে ত্বরিত, তাই T > m₂g।
- **খ:** T = 2m₁m₂g/(m₁ + m₂)।
- **ঘ:** ভারী ভর ত্বরিত হচ্ছে, তাই T < m₁g।

> অ্যাটউড: a = (m₁−m₂)g/(m₁+m₂), T = 2m₁m₂g/(m₁+m₂)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.4.6.t001', pg_temp.tid('phy1', 4, 6), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.4.6.t001","topic":6,"level":2,"vars":{"m":{"set":[0.5,1,2]},"v":{"set":[2,4,5,6]},"r":{"set":[0.5,1,2]}},"variants":[{"stems":["{m} kg ভরের একটি পাথর {r} m লম্বা সুতায় বেঁধে {v} m/s দ্রুতিতে অনুভূমিক বৃত্তে ঘোরানো হচ্ছে। কেন্দ্রমুখী বল কত?"],"answer":"m*v*v/r","unit":"N","format":"auto","distractors":[{"expr":"m*v/r","why":"F = mv²/r।"},{"expr":"m*v*v*r","why":"r দিয়ে ভাগ।"},{"expr":"m*v*v/(2*r)","why":"F = mv²/r।"}],"solution":["F = mv²/r = {m}×{=v*v}/{r} = {=m*v*v/r} N।"]}],"concept":["কেন্দ্রমুখী বল F = mv²/r = mω²r।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 kg ভরের একটি পাথর 2 m লম্বা সুতায় বেঁধে 2 m/s দ্রুতিতে অনুভূমিক বৃত্তে ঘোরানো হচ্ছে। কেন্দ্রমুখী বল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 N"},{"key":"b","text":"2 N"},{"key":"c","text":"4 N"},{"key":"d","text":"8 N"}]$j$::jsonb, 'engine:HP1.4.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 6) and not exists (select 1 from questions x where x.body = $j$1 kg ভরের একটি পাথর 2 m লম্বা সুতায় বেঁধে 2 m/s দ্রুতিতে অনুভূমিক বৃত্তে ঘোরানো হচ্ছে। কেন্দ্রমুখী বল কত?$j$ and x.source_note = 'engine:HP1.4.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F = mv²/r = 1×4/2 = 2 N।

অন্যগুলো কেন নয়:
- **ক:** F = mv²/r।
- **গ:** A common slip value — recheck each step.
- **ঘ:** r দিয়ে ভাগ।

> কেন্দ্রমুখী বল F = mv²/r = mω²r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি পাথর 1 m লম্বা সুতায় বেঁধে 5 m/s দ্রুতিতে অনুভূমিক বৃত্তে ঘোরানো হচ্ছে। কেন্দ্রমুখী বল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 N"},{"key":"b","text":"25 N"},{"key":"c","text":"50 N"},{"key":"d","text":"100 N"}]$j$::jsonb, 'engine:HP1.4.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 6) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি পাথর 1 m লম্বা সুতায় বেঁধে 5 m/s দ্রুতিতে অনুভূমিক বৃত্তে ঘোরানো হচ্ছে। কেন্দ্রমুখী বল কত?$j$ and x.source_note = 'engine:HP1.4.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$F = mv²/r = 2×25/1 = 50 N।

অন্যগুলো কেন নয়:
- **ক:** F = mv²/r।
- **খ:** F = mv²/r।
- **ঘ:** A common slip value — recheck each step.

> কেন্দ্রমুখী বল F = mv²/r = mω²r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি পাথর 2 m লম্বা সুতায় বেঁধে 2 m/s দ্রুতিতে অনুভূমিক বৃত্তে ঘোরানো হচ্ছে। কেন্দ্রমুখী বল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16 N"},{"key":"b","text":"8 N"},{"key":"c","text":"4 N"},{"key":"d","text":"2 N"}]$j$::jsonb, 'engine:HP1.4.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 6) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি পাথর 2 m লম্বা সুতায় বেঁধে 2 m/s দ্রুতিতে অনুভূমিক বৃত্তে ঘোরানো হচ্ছে। কেন্দ্রমুখী বল কত?$j$ and x.source_note = 'engine:HP1.4.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$F = mv²/r = 2×4/2 = 4 N।

অন্যগুলো কেন নয়:
- **ক:** r দিয়ে ভাগ।
- **খ:** A common slip value — recheck each step.
- **ঘ:** F = mv²/r।

> কেন্দ্রমুখী বল F = mv²/r = mω²r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 kg ভরের একটি পাথর 2 m লম্বা সুতায় বেঁধে 4 m/s দ্রুতিতে অনুভূমিক বৃত্তে ঘোরানো হচ্ছে। কেন্দ্রমুখী বল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 N"},{"key":"b","text":"1 N"},{"key":"c","text":"4 N"},{"key":"d","text":"16 N"}]$j$::jsonb, 'engine:HP1.4.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 6) and not exists (select 1 from questions x where x.body = $j$0.5 kg ভরের একটি পাথর 2 m লম্বা সুতায় বেঁধে 4 m/s দ্রুতিতে অনুভূমিক বৃত্তে ঘোরানো হচ্ছে। কেন্দ্রমুখী বল কত?$j$ and x.source_note = 'engine:HP1.4.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$F = mv²/r = 0.5×16/2 = 4 N।

অন্যগুলো কেন নয়:
- **ক:** F = mv²/r।
- **খ:** F = mv²/r।
- **ঘ:** r দিয়ে ভাগ।

> কেন্দ্রমুখী বল F = mv²/r = mω²r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 kg ভরের একটি পাথর 1 m লম্বা সুতায় বেঁধে 6 m/s দ্রুতিতে অনুভূমিক বৃত্তে ঘোরানো হচ্ছে। কেন্দ্রমুখী বল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"18 N"},{"key":"b","text":"6 N"},{"key":"c","text":"36 N"},{"key":"d","text":"72 N"}]$j$::jsonb, 'engine:HP1.4.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 6) and not exists (select 1 from questions x where x.body = $j$1 kg ভরের একটি পাথর 1 m লম্বা সুতায় বেঁধে 6 m/s দ্রুতিতে অনুভূমিক বৃত্তে ঘোরানো হচ্ছে। কেন্দ্রমুখী বল কত?$j$ and x.source_note = 'engine:HP1.4.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$F = mv²/r = 1×36/1 = 36 N।

অন্যগুলো কেন নয়:
- **ক:** F = mv²/r।
- **খ:** F = mv²/r।
- **ঘ:** A common slip value — recheck each step.

> কেন্দ্রমুখী বল F = mv²/r = mω²r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি পাথর 0.5 m লম্বা সুতায় বেঁধে 4 m/s দ্রুতিতে অনুভূমিক বৃত্তে ঘোরানো হচ্ছে। কেন্দ্রমুখী বল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"64 N"},{"key":"b","text":"128 N"},{"key":"c","text":"32 N"},{"key":"d","text":"16 N"}]$j$::jsonb, 'engine:HP1.4.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 6) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি পাথর 0.5 m লম্বা সুতায় বেঁধে 4 m/s দ্রুতিতে অনুভূমিক বৃত্তে ঘোরানো হচ্ছে। কেন্দ্রমুখী বল কত?$j$ and x.source_note = 'engine:HP1.4.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F = mv²/r = 2×16/0.5 = 64 N।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** F = mv²/r।
- **ঘ:** F = mv²/r।

> কেন্দ্রমুখী বল F = mv²/r = mω²r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি পাথর 1 m লম্বা সুতায় বেঁধে 4 m/s দ্রুতিতে অনুভূমিক বৃত্তে ঘোরানো হচ্ছে। কেন্দ্রমুখী বল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"32 N"},{"key":"b","text":"64 N"},{"key":"c","text":"16 N"},{"key":"d","text":"8 N"}]$j$::jsonb, 'engine:HP1.4.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 6) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি পাথর 1 m লম্বা সুতায় বেঁধে 4 m/s দ্রুতিতে অনুভূমিক বৃত্তে ঘোরানো হচ্ছে। কেন্দ্রমুখী বল কত?$j$ and x.source_note = 'engine:HP1.4.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F = mv²/r = 2×16/1 = 32 N।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** F = mv²/r।
- **ঘ:** F = mv²/r।

> কেন্দ্রমুখী বল F = mv²/r = mω²r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি পাথর 2 m লম্বা সুতায় বেঁধে 5 m/s দ্রুতিতে অনুভূমিক বৃত্তে ঘোরানো হচ্ছে। কেন্দ্রমুখী বল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 N"},{"key":"b","text":"100 N"},{"key":"c","text":"25 N"},{"key":"d","text":"12.5 N"}]$j$::jsonb, 'engine:HP1.4.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 6) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি পাথর 2 m লম্বা সুতায় বেঁধে 5 m/s দ্রুতিতে অনুভূমিক বৃত্তে ঘোরানো হচ্ছে। কেন্দ্রমুখী বল কত?$j$ and x.source_note = 'engine:HP1.4.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$F = mv²/r = 2×25/2 = 25 N।

অন্যগুলো কেন নয়:
- **ক:** F = mv²/r।
- **খ:** r দিয়ে ভাগ।
- **ঘ:** F = mv²/r।

> কেন্দ্রমুখী বল F = mv²/r = mω²r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি পাথর 0.5 m লম্বা সুতায় বেঁধে 4 m/s দ্রুতিতে অনুভূমিক বৃত্তে ঘোরানো হচ্ছে। কেন্দ্রমুখী বল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16 N"},{"key":"b","text":"64 N"},{"key":"c","text":"128 N"},{"key":"d","text":"32 N"}]$j$::jsonb, 'engine:HP1.4.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 6) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি পাথর 0.5 m লম্বা সুতায় বেঁধে 4 m/s দ্রুতিতে অনুভূমিক বৃত্তে ঘোরানো হচ্ছে। কেন্দ্রমুখী বল কত?$j$ and x.source_note = 'engine:HP1.4.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F = mv²/r = 2×16/0.5 = 64 N।

অন্যগুলো কেন নয়:
- **ক:** F = mv²/r।
- **গ:** A common slip value — recheck each step.
- **ঘ:** F = mv²/r।

> কেন্দ্রমুখী বল F = mv²/r = mω²r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি পাথর 0.5 m লম্বা সুতায় বেঁধে 4 m/s দ্রুতিতে অনুভূমিক বৃত্তে ঘোরানো হচ্ছে। কেন্দ্রমুখী বল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"128 N"},{"key":"b","text":"16 N"},{"key":"c","text":"32 N"},{"key":"d","text":"64 N"}]$j$::jsonb, 'engine:HP1.4.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 6) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি পাথর 0.5 m লম্বা সুতায় বেঁধে 4 m/s দ্রুতিতে অনুভূমিক বৃত্তে ঘোরানো হচ্ছে। কেন্দ্রমুখী বল কত?$j$ and x.source_note = 'engine:HP1.4.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F = mv²/r = 2×16/0.5 = 64 N।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** F = mv²/r।
- **গ:** F = mv²/r।

> কেন্দ্রমুখী বল F = mv²/r = mω²r।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.4.6.t002', pg_temp.tid('phy1', 4, 6), 'template', 3, 'board', 'bn', $j${"kind":"template","id":"HP1.4.6.t002","topic":6,"level":3,"contexts":[{"r":40,"v":"14\\sqrt{2}","th":45},{"r":10,"v":"7\\sqrt{2}","th":45},{"r":90,"v":"21\\sqrt{2}","th":45},{"r":160,"v":"28\\sqrt{2}","th":45},{"r":250,"v":"35\\sqrt{2}","th":45}],"variants":[{"stems":["{r} m ব্যাসার্ধের বাঁকা রাস্তা {th}° কোণে ঢালু (ব্যাংকিং)। ঘর্ষণ ছাড়া নিরাপদে বাঁক নেওয়ার বেগ কত? (g = 9.8 m/s²)"],"answer_text":"${v}$ m/s","distractors":[{"text":"$\\sqrt{{r}}$ m/s","why":"v² = rg tanθ।"},{"text":"${r}$ m/s","why":"v = √(rg tanθ)।"},{"text":"$9.8$ m/s","why":"v² = rg tanθ।"}],"solution":["tanθ = v²/(rg) → v² = rg tanθ।","v = ${v}$ m/s।"]}],"concept":["ব্যাংকিং: tanθ = v²/(rg)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$160 m ব্যাসার্ধের বাঁকা রাস্তা 45° কোণে ঢালু (ব্যাংকিং)। ঘর্ষণ ছাড়া নিরাপদে বাঁক নেওয়ার বেগ কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$28\\sqrt{2}$ m/s"},{"key":"b","text":"$\\sqrt{160}$ m/s"},{"key":"c","text":"$9.8$ m/s"},{"key":"d","text":"$160$ m/s"}]$j$::jsonb, 'engine:HP1.4.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 6) and not exists (select 1 from questions x where x.body = $j$160 m ব্যাসার্ধের বাঁকা রাস্তা 45° কোণে ঢালু (ব্যাংকিং)। ঘর্ষণ ছাড়া নিরাপদে বাঁক নেওয়ার বেগ কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$tanθ = v²/(rg) → v² = rg tanθ।
v = $28\sqrt{2}$ m/s।

অন্যগুলো কেন নয়:
- **খ:** v² = rg tanθ।
- **গ:** v² = rg tanθ।
- **ঘ:** v = √(rg tanθ)।

> ব্যাংকিং: tanθ = v²/(rg)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$40 m ব্যাসার্ধের বাঁকা রাস্তা 45° কোণে ঢালু (ব্যাংকিং)। ঘর্ষণ ছাড়া নিরাপদে বাঁক নেওয়ার বেগ কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$14\\sqrt{2}$ m/s"},{"key":"b","text":"$9.8$ m/s"},{"key":"c","text":"$\\sqrt{40}$ m/s"},{"key":"d","text":"$40$ m/s"}]$j$::jsonb, 'engine:HP1.4.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 6) and not exists (select 1 from questions x where x.body = $j$40 m ব্যাসার্ধের বাঁকা রাস্তা 45° কোণে ঢালু (ব্যাংকিং)। ঘর্ষণ ছাড়া নিরাপদে বাঁক নেওয়ার বেগ কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$tanθ = v²/(rg) → v² = rg tanθ।
v = $14\sqrt{2}$ m/s।

অন্যগুলো কেন নয়:
- **খ:** v² = rg tanθ।
- **গ:** v² = rg tanθ।
- **ঘ:** v = √(rg tanθ)।

> ব্যাংকিং: tanθ = v²/(rg)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$160 m ব্যাসার্ধের বাঁকা রাস্তা 45° কোণে ঢালু (ব্যাংকিং)। ঘর্ষণ ছাড়া নিরাপদে বাঁক নেওয়ার বেগ কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$\\sqrt{160}$ m/s"},{"key":"b","text":"$9.8$ m/s"},{"key":"c","text":"$160$ m/s"},{"key":"d","text":"$28\\sqrt{2}$ m/s"}]$j$::jsonb, 'engine:HP1.4.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 6) and not exists (select 1 from questions x where x.body = $j$160 m ব্যাসার্ধের বাঁকা রাস্তা 45° কোণে ঢালু (ব্যাংকিং)। ঘর্ষণ ছাড়া নিরাপদে বাঁক নেওয়ার বেগ কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$tanθ = v²/(rg) → v² = rg tanθ।
v = $28\sqrt{2}$ m/s।

অন্যগুলো কেন নয়:
- **ক:** v² = rg tanθ।
- **খ:** v² = rg tanθ।
- **গ:** v = √(rg tanθ)।

> ব্যাংকিং: tanθ = v²/(rg)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$160 m ব্যাসার্ধের বাঁকা রাস্তা 45° কোণে ঢালু (ব্যাংকিং)। ঘর্ষণ ছাড়া নিরাপদে বাঁক নেওয়ার বেগ কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$28\\sqrt{2}$ m/s"},{"key":"b","text":"$160$ m/s"},{"key":"c","text":"$\\sqrt{160}$ m/s"},{"key":"d","text":"$9.8$ m/s"}]$j$::jsonb, 'engine:HP1.4.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 6) and not exists (select 1 from questions x where x.body = $j$160 m ব্যাসার্ধের বাঁকা রাস্তা 45° কোণে ঢালু (ব্যাংকিং)। ঘর্ষণ ছাড়া নিরাপদে বাঁক নেওয়ার বেগ কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$tanθ = v²/(rg) → v² = rg tanθ।
v = $28\sqrt{2}$ m/s।

অন্যগুলো কেন নয়:
- **খ:** v = √(rg tanθ)।
- **গ:** v² = rg tanθ।
- **ঘ:** v² = rg tanθ।

> ব্যাংকিং: tanθ = v²/(rg)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$40 m ব্যাসার্ধের বাঁকা রাস্তা 45° কোণে ঢালু (ব্যাংকিং)। ঘর্ষণ ছাড়া নিরাপদে বাঁক নেওয়ার বেগ কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$9.8$ m/s"},{"key":"b","text":"$40$ m/s"},{"key":"c","text":"$14\\sqrt{2}$ m/s"},{"key":"d","text":"$\\sqrt{40}$ m/s"}]$j$::jsonb, 'engine:HP1.4.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 6) and not exists (select 1 from questions x where x.body = $j$40 m ব্যাসার্ধের বাঁকা রাস্তা 45° কোণে ঢালু (ব্যাংকিং)। ঘর্ষণ ছাড়া নিরাপদে বাঁক নেওয়ার বেগ কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$tanθ = v²/(rg) → v² = rg tanθ।
v = $14\sqrt{2}$ m/s।

অন্যগুলো কেন নয়:
- **ক:** v² = rg tanθ।
- **খ:** v = √(rg tanθ)।
- **ঘ:** v² = rg tanθ।

> ব্যাংকিং: tanθ = v²/(rg)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$250 m ব্যাসার্ধের বাঁকা রাস্তা 45° কোণে ঢালু (ব্যাংকিং)। ঘর্ষণ ছাড়া নিরাপদে বাঁক নেওয়ার বেগ কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$35\\sqrt{2}$ m/s"},{"key":"b","text":"$250$ m/s"},{"key":"c","text":"$\\sqrt{250}$ m/s"},{"key":"d","text":"$9.8$ m/s"}]$j$::jsonb, 'engine:HP1.4.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 6) and not exists (select 1 from questions x where x.body = $j$250 m ব্যাসার্ধের বাঁকা রাস্তা 45° কোণে ঢালু (ব্যাংকিং)। ঘর্ষণ ছাড়া নিরাপদে বাঁক নেওয়ার বেগ কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$tanθ = v²/(rg) → v² = rg tanθ।
v = $35\sqrt{2}$ m/s।

অন্যগুলো কেন নয়:
- **খ:** v = √(rg tanθ)।
- **গ:** v² = rg tanθ।
- **ঘ:** v² = rg tanθ।

> ব্যাংকিং: tanθ = v²/(rg)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 m ব্যাসার্ধের বাঁকা রাস্তা 45° কোণে ঢালু (ব্যাংকিং)। ঘর্ষণ ছাড়া নিরাপদে বাঁক নেওয়ার বেগ কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$9.8$ m/s"},{"key":"b","text":"$\\sqrt{10}$ m/s"},{"key":"c","text":"$10$ m/s"},{"key":"d","text":"$7\\sqrt{2}$ m/s"}]$j$::jsonb, 'engine:HP1.4.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 6) and not exists (select 1 from questions x where x.body = $j$10 m ব্যাসার্ধের বাঁকা রাস্তা 45° কোণে ঢালু (ব্যাংকিং)। ঘর্ষণ ছাড়া নিরাপদে বাঁক নেওয়ার বেগ কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$tanθ = v²/(rg) → v² = rg tanθ।
v = $7\sqrt{2}$ m/s।

অন্যগুলো কেন নয়:
- **ক:** v² = rg tanθ।
- **খ:** v² = rg tanθ।
- **গ:** v = √(rg tanθ)।

> ব্যাংকিং: tanθ = v²/(rg)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$160 m ব্যাসার্ধের বাঁকা রাস্তা 45° কোণে ঢালু (ব্যাংকিং)। ঘর্ষণ ছাড়া নিরাপদে বাঁক নেওয়ার বেগ কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$\\sqrt{160}$ m/s"},{"key":"b","text":"$28\\sqrt{2}$ m/s"},{"key":"c","text":"$160$ m/s"},{"key":"d","text":"$9.8$ m/s"}]$j$::jsonb, 'engine:HP1.4.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 6) and not exists (select 1 from questions x where x.body = $j$160 m ব্যাসার্ধের বাঁকা রাস্তা 45° কোণে ঢালু (ব্যাংকিং)। ঘর্ষণ ছাড়া নিরাপদে বাঁক নেওয়ার বেগ কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$tanθ = v²/(rg) → v² = rg tanθ।
v = $28\sqrt{2}$ m/s।

অন্যগুলো কেন নয়:
- **ক:** v² = rg tanθ।
- **গ:** v = √(rg tanθ)।
- **ঘ:** v² = rg tanθ।

> ব্যাংকিং: tanθ = v²/(rg)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$40 m ব্যাসার্ধের বাঁকা রাস্তা 45° কোণে ঢালু (ব্যাংকিং)। ঘর্ষণ ছাড়া নিরাপদে বাঁক নেওয়ার বেগ কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$40$ m/s"},{"key":"b","text":"$9.8$ m/s"},{"key":"c","text":"$14\\sqrt{2}$ m/s"},{"key":"d","text":"$\\sqrt{40}$ m/s"}]$j$::jsonb, 'engine:HP1.4.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 6) and not exists (select 1 from questions x where x.body = $j$40 m ব্যাসার্ধের বাঁকা রাস্তা 45° কোণে ঢালু (ব্যাংকিং)। ঘর্ষণ ছাড়া নিরাপদে বাঁক নেওয়ার বেগ কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$tanθ = v²/(rg) → v² = rg tanθ।
v = $14\sqrt{2}$ m/s।

অন্যগুলো কেন নয়:
- **ক:** v = √(rg tanθ)।
- **খ:** v² = rg tanθ।
- **ঘ:** v² = rg tanθ।

> ব্যাংকিং: tanθ = v²/(rg)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 m ব্যাসার্ধের বাঁকা রাস্তা 45° কোণে ঢালু (ব্যাংকিং)। ঘর্ষণ ছাড়া নিরাপদে বাঁক নেওয়ার বেগ কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$9.8$ m/s"},{"key":"b","text":"$7\\sqrt{2}$ m/s"},{"key":"c","text":"$10$ m/s"},{"key":"d","text":"$\\sqrt{10}$ m/s"}]$j$::jsonb, 'engine:HP1.4.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 6) and not exists (select 1 from questions x where x.body = $j$10 m ব্যাসার্ধের বাঁকা রাস্তা 45° কোণে ঢালু (ব্যাংকিং)। ঘর্ষণ ছাড়া নিরাপদে বাঁক নেওয়ার বেগ কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.4.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$tanθ = v²/(rg) → v² = rg tanθ।
v = $7\sqrt{2}$ m/s।

অন্যগুলো কেন নয়:
- **ক:** v² = rg tanθ।
- **গ:** v = √(rg tanθ)।
- **ঘ:** v² = rg tanθ।

> ব্যাংকিং: tanθ = v²/(rg)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.4.7.t001', pg_temp.tid('phy1', 4, 7), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HP1.4.7.t001","topic":7,"level":1,"vars":{"F":{"set":[5,10,20,50]},"r":{"set":[0.2,0.5,2,1.5]}},"variants":[{"stems":["একটি দরজার কবজা থেকে {r} m দূরে লম্বভাবে {F} N বল প্রয়োগ করা হলো। টর্ক কত?"],"answer":"F*r","unit":"N·m","format":"auto","distractors":[{"expr":"F/r","why":"τ = rF।"},{"expr":"F","why":"বাহুর দৈর্ঘ্য গুণ করো।"},{"expr":"F*r/2","why":"লম্বভাবে: sin 90° = 1।"}],"solution":["τ = rF sinθ, θ = 90°।","= {r}×{F} = {=F*r} N·m।"]}],"concept":["τ = r × F, মান rF sinθ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দরজার কবজা থেকে 0.5 m দূরে লম্বভাবে 50 N বল প্রয়োগ করা হলো। টর্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"12.5 N·m"},{"key":"b","text":"25 N·m"},{"key":"c","text":"50 N·m"},{"key":"d","text":"100 N·m"}]$j$::jsonb, 'engine:HP1.4.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 7) and not exists (select 1 from questions x where x.body = $j$একটি দরজার কবজা থেকে 0.5 m দূরে লম্বভাবে 50 N বল প্রয়োগ করা হলো। টর্ক কত?$j$ and x.source_note = 'engine:HP1.4.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$τ = rF sinθ, θ = 90°।
= 0.5×50 = 25 N·m।

অন্যগুলো কেন নয়:
- **ক:** লম্বভাবে: sin 90° = 1।
- **গ:** বাহুর দৈর্ঘ্য গুণ করো।
- **ঘ:** τ = rF।

> τ = r × F, মান rF sinθ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দরজার কবজা থেকে 0.2 m দূরে লম্বভাবে 5 N বল প্রয়োগ করা হলো। টর্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"25 N·m"},{"key":"b","text":"1 N·m"},{"key":"c","text":"0.5 N·m"},{"key":"d","text":"5 N·m"}]$j$::jsonb, 'engine:HP1.4.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 7) and not exists (select 1 from questions x where x.body = $j$একটি দরজার কবজা থেকে 0.2 m দূরে লম্বভাবে 5 N বল প্রয়োগ করা হলো। টর্ক কত?$j$ and x.source_note = 'engine:HP1.4.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$τ = rF sinθ, θ = 90°।
= 0.2×5 = 1 N·m।

অন্যগুলো কেন নয়:
- **ক:** τ = rF।
- **গ:** লম্বভাবে: sin 90° = 1।
- **ঘ:** বাহুর দৈর্ঘ্য গুণ করো।

> τ = r × F, মান rF sinθ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দরজার কবজা থেকে 1.5 m দূরে লম্বভাবে 20 N বল প্রয়োগ করা হলো। টর্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"30 N·m"},{"key":"b","text":"$\\frac{40}{3}$ N·m"},{"key":"c","text":"15 N·m"},{"key":"d","text":"20 N·m"}]$j$::jsonb, 'engine:HP1.4.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 7) and not exists (select 1 from questions x where x.body = $j$একটি দরজার কবজা থেকে 1.5 m দূরে লম্বভাবে 20 N বল প্রয়োগ করা হলো। টর্ক কত?$j$ and x.source_note = 'engine:HP1.4.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$τ = rF sinθ, θ = 90°।
= 1.5×20 = 30 N·m।

অন্যগুলো কেন নয়:
- **খ:** τ = rF।
- **গ:** লম্বভাবে: sin 90° = 1।
- **ঘ:** বাহুর দৈর্ঘ্য গুণ করো।

> τ = r × F, মান rF sinθ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দরজার কবজা থেকে 0.5 m দূরে লম্বভাবে 5 N বল প্রয়োগ করা হলো। টর্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"10 N·m"},{"key":"b","text":"5 N·m"},{"key":"c","text":"1.25 N·m"},{"key":"d","text":"2.5 N·m"}]$j$::jsonb, 'engine:HP1.4.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 7) and not exists (select 1 from questions x where x.body = $j$একটি দরজার কবজা থেকে 0.5 m দূরে লম্বভাবে 5 N বল প্রয়োগ করা হলো। টর্ক কত?$j$ and x.source_note = 'engine:HP1.4.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$τ = rF sinθ, θ = 90°।
= 0.5×5 = 2.5 N·m।

অন্যগুলো কেন নয়:
- **ক:** τ = rF।
- **খ:** বাহুর দৈর্ঘ্য গুণ করো।
- **গ:** লম্বভাবে: sin 90° = 1।

> τ = r × F, মান rF sinθ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দরজার কবজা থেকে 2 m দূরে লম্বভাবে 50 N বল প্রয়োগ করা হলো। টর্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"100 N·m"},{"key":"b","text":"200 N·m"},{"key":"c","text":"50 N·m"},{"key":"d","text":"25 N·m"}]$j$::jsonb, 'engine:HP1.4.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 7) and not exists (select 1 from questions x where x.body = $j$একটি দরজার কবজা থেকে 2 m দূরে লম্বভাবে 50 N বল প্রয়োগ করা হলো। টর্ক কত?$j$ and x.source_note = 'engine:HP1.4.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$τ = rF sinθ, θ = 90°।
= 2×50 = 100 N·m।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** বাহুর দৈর্ঘ্য গুণ করো।
- **ঘ:** τ = rF।

> τ = r × F, মান rF sinθ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দরজার কবজা থেকে 0.5 m দূরে লম্বভাবে 50 N বল প্রয়োগ করা হলো। টর্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"25 N·m"},{"key":"b","text":"50 N·m"},{"key":"c","text":"100 N·m"},{"key":"d","text":"12.5 N·m"}]$j$::jsonb, 'engine:HP1.4.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 7) and not exists (select 1 from questions x where x.body = $j$একটি দরজার কবজা থেকে 0.5 m দূরে লম্বভাবে 50 N বল প্রয়োগ করা হলো। টর্ক কত?$j$ and x.source_note = 'engine:HP1.4.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$τ = rF sinθ, θ = 90°।
= 0.5×50 = 25 N·m।

অন্যগুলো কেন নয়:
- **খ:** বাহুর দৈর্ঘ্য গুণ করো।
- **গ:** τ = rF।
- **ঘ:** লম্বভাবে: sin 90° = 1।

> τ = r × F, মান rF sinθ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দরজার কবজা থেকে 2 m দূরে লম্বভাবে 10 N বল প্রয়োগ করা হলো। টর্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"5 N·m"},{"key":"b","text":"10 N·m"},{"key":"c","text":"40 N·m"},{"key":"d","text":"20 N·m"}]$j$::jsonb, 'engine:HP1.4.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 7) and not exists (select 1 from questions x where x.body = $j$একটি দরজার কবজা থেকে 2 m দূরে লম্বভাবে 10 N বল প্রয়োগ করা হলো। টর্ক কত?$j$ and x.source_note = 'engine:HP1.4.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$τ = rF sinθ, θ = 90°।
= 2×10 = 20 N·m।

অন্যগুলো কেন নয়:
- **ক:** τ = rF।
- **খ:** বাহুর দৈর্ঘ্য গুণ করো।
- **গ:** A common slip value — recheck each step.

> τ = r × F, মান rF sinθ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দরজার কবজা থেকে 2 m দূরে লম্বভাবে 10 N বল প্রয়োগ করা হলো। টর্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"5 N·m"},{"key":"b","text":"20 N·m"},{"key":"c","text":"40 N·m"},{"key":"d","text":"10 N·m"}]$j$::jsonb, 'engine:HP1.4.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 7) and not exists (select 1 from questions x where x.body = $j$একটি দরজার কবজা থেকে 2 m দূরে লম্বভাবে 10 N বল প্রয়োগ করা হলো। টর্ক কত?$j$ and x.source_note = 'engine:HP1.4.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$τ = rF sinθ, θ = 90°।
= 2×10 = 20 N·m।

অন্যগুলো কেন নয়:
- **ক:** τ = rF।
- **গ:** A common slip value — recheck each step.
- **ঘ:** বাহুর দৈর্ঘ্য গুণ করো।

> τ = r × F, মান rF sinθ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দরজার কবজা থেকে 0.2 m দূরে লম্বভাবে 5 N বল প্রয়োগ করা হলো। টর্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"1 N·m"},{"key":"b","text":"25 N·m"},{"key":"c","text":"0.5 N·m"},{"key":"d","text":"5 N·m"}]$j$::jsonb, 'engine:HP1.4.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 7) and not exists (select 1 from questions x where x.body = $j$একটি দরজার কবজা থেকে 0.2 m দূরে লম্বভাবে 5 N বল প্রয়োগ করা হলো। টর্ক কত?$j$ and x.source_note = 'engine:HP1.4.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$τ = rF sinθ, θ = 90°।
= 0.2×5 = 1 N·m।

অন্যগুলো কেন নয়:
- **খ:** τ = rF।
- **গ:** লম্বভাবে: sin 90° = 1।
- **ঘ:** বাহুর দৈর্ঘ্য গুণ করো।

> τ = r × F, মান rF sinθ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দরজার কবজা থেকে 2 m দূরে লম্বভাবে 5 N বল প্রয়োগ করা হলো। টর্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"2.5 N·m"},{"key":"b","text":"20 N·m"},{"key":"c","text":"5 N·m"},{"key":"d","text":"10 N·m"}]$j$::jsonb, 'engine:HP1.4.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 7) and not exists (select 1 from questions x where x.body = $j$একটি দরজার কবজা থেকে 2 m দূরে লম্বভাবে 5 N বল প্রয়োগ করা হলো। টর্ক কত?$j$ and x.source_note = 'engine:HP1.4.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$τ = rF sinθ, θ = 90°।
= 2×5 = 10 N·m।

অন্যগুলো কেন নয়:
- **ক:** τ = rF।
- **খ:** A common slip value — recheck each step.
- **গ:** বাহুর দৈর্ঘ্য গুণ করো।

> τ = r × F, মান rF sinθ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.4.7.t002', pg_temp.tid('phy1', 4, 7), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.4.7.t002","topic":7,"level":2,"vars":{"I1":{"set":[2,3,4,6]},"w1":{"set":[2,3,4,6]},"k":{"set":[2,3]}},"variants":[{"stems":["একজন নর্তকী হাত ছড়িয়ে {w1} rad/s কৌণিক বেগে ঘুরছে। হাত গুটিয়ে নিলে জড়তার ভ্রামক {k} ভাগের এক ভাগ হয়। নতুন কৌণিক বেগ কত?"],"answer":"w1*k","unit":"rad/s","format":"int","distractors":[{"expr":"w1/k","why":"Iω ধ্রুব: I কমলে ω বাড়ে।"},{"expr":"w1","why":"কৌণিক ভরবেগ সংরক্ষিত, ω বদলায়।"},{"expr":"w1*k*k","why":"ω ∝ 1/I, বর্গ নয়।"}],"solution":["I₁ω₁ = I₂ω₂, I₂ = I₁/{k}।","ω₂ = {k}×{w1} = {=w1*k} rad/s।"]}],"concept":["বাহ্যিক টর্ক না থাকলে L = Iω সংরক্ষিত।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন নর্তকী হাত ছড়িয়ে 3 rad/s কৌণিক বেগে ঘুরছে। হাত গুটিয়ে নিলে জড়তার ভ্রামক 3 ভাগের এক ভাগ হয়। নতুন কৌণিক বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 rad/s"},{"key":"b","text":"9 rad/s"},{"key":"c","text":"3 rad/s"},{"key":"d","text":"27 rad/s"}]$j$::jsonb, 'engine:HP1.4.7.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 7) and not exists (select 1 from questions x where x.body = $j$একজন নর্তকী হাত ছড়িয়ে 3 rad/s কৌণিক বেগে ঘুরছে। হাত গুটিয়ে নিলে জড়তার ভ্রামক 3 ভাগের এক ভাগ হয়। নতুন কৌণিক বেগ কত?$j$ and x.source_note = 'engine:HP1.4.7.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$I₁ω₁ = I₂ω₂, I₂ = I₁/3।
ω₂ = 3×3 = 9 rad/s।

অন্যগুলো কেন নয়:
- **ক:** Iω ধ্রুব: I কমলে ω বাড়ে।
- **গ:** কৌণিক ভরবেগ সংরক্ষিত, ω বদলায়।
- **ঘ:** ω ∝ 1/I, বর্গ নয়।

> বাহ্যিক টর্ক না থাকলে L = Iω সংরক্ষিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন নর্তকী হাত ছড়িয়ে 6 rad/s কৌণিক বেগে ঘুরছে। হাত গুটিয়ে নিলে জড়তার ভ্রামক 2 ভাগের এক ভাগ হয়। নতুন কৌণিক বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12 rad/s"},{"key":"b","text":"3 rad/s"},{"key":"c","text":"6 rad/s"},{"key":"d","text":"24 rad/s"}]$j$::jsonb, 'engine:HP1.4.7.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 7) and not exists (select 1 from questions x where x.body = $j$একজন নর্তকী হাত ছড়িয়ে 6 rad/s কৌণিক বেগে ঘুরছে। হাত গুটিয়ে নিলে জড়তার ভ্রামক 2 ভাগের এক ভাগ হয়। নতুন কৌণিক বেগ কত?$j$ and x.source_note = 'engine:HP1.4.7.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$I₁ω₁ = I₂ω₂, I₂ = I₁/2।
ω₂ = 2×6 = 12 rad/s।

অন্যগুলো কেন নয়:
- **খ:** Iω ধ্রুব: I কমলে ω বাড়ে।
- **গ:** কৌণিক ভরবেগ সংরক্ষিত, ω বদলায়।
- **ঘ:** ω ∝ 1/I, বর্গ নয়।

> বাহ্যিক টর্ক না থাকলে L = Iω সংরক্ষিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন নর্তকী হাত ছড়িয়ে 3 rad/s কৌণিক বেগে ঘুরছে। হাত গুটিয়ে নিলে জড়তার ভ্রামক 2 ভাগের এক ভাগ হয়। নতুন কৌণিক বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3 rad/s"},{"key":"b","text":"7 rad/s"},{"key":"c","text":"12 rad/s"},{"key":"d","text":"6 rad/s"}]$j$::jsonb, 'engine:HP1.4.7.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 7) and not exists (select 1 from questions x where x.body = $j$একজন নর্তকী হাত ছড়িয়ে 3 rad/s কৌণিক বেগে ঘুরছে। হাত গুটিয়ে নিলে জড়তার ভ্রামক 2 ভাগের এক ভাগ হয়। নতুন কৌণিক বেগ কত?$j$ and x.source_note = 'engine:HP1.4.7.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$I₁ω₁ = I₂ω₂, I₂ = I₁/2।
ω₂ = 2×3 = 6 rad/s।

অন্যগুলো কেন নয়:
- **ক:** কৌণিক ভরবেগ সংরক্ষিত, ω বদলায়।
- **খ:** A common slip value — recheck each step.
- **গ:** ω ∝ 1/I, বর্গ নয়।

> বাহ্যিক টর্ক না থাকলে L = Iω সংরক্ষিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন নর্তকী হাত ছড়িয়ে 4 rad/s কৌণিক বেগে ঘুরছে। হাত গুটিয়ে নিলে জড়তার ভ্রামক 3 ভাগের এক ভাগ হয়। নতুন কৌণিক বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12 rad/s"},{"key":"b","text":"4 rad/s"},{"key":"c","text":"36 rad/s"},{"key":"d","text":"24 rad/s"}]$j$::jsonb, 'engine:HP1.4.7.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 7) and not exists (select 1 from questions x where x.body = $j$একজন নর্তকী হাত ছড়িয়ে 4 rad/s কৌণিক বেগে ঘুরছে। হাত গুটিয়ে নিলে জড়তার ভ্রামক 3 ভাগের এক ভাগ হয়। নতুন কৌণিক বেগ কত?$j$ and x.source_note = 'engine:HP1.4.7.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$I₁ω₁ = I₂ω₂, I₂ = I₁/3।
ω₂ = 3×4 = 12 rad/s।

অন্যগুলো কেন নয়:
- **খ:** কৌণিক ভরবেগ সংরক্ষিত, ω বদলায়।
- **গ:** ω ∝ 1/I, বর্গ নয়।
- **ঘ:** A common slip value — recheck each step.

> বাহ্যিক টর্ক না থাকলে L = Iω সংরক্ষিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন নর্তকী হাত ছড়িয়ে 3 rad/s কৌণিক বেগে ঘুরছে। হাত গুটিয়ে নিলে জড়তার ভ্রামক 3 ভাগের এক ভাগ হয়। নতুন কৌণিক বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"27 rad/s"},{"key":"b","text":"9 rad/s"},{"key":"c","text":"3 rad/s"},{"key":"d","text":"1 rad/s"}]$j$::jsonb, 'engine:HP1.4.7.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 7) and not exists (select 1 from questions x where x.body = $j$একজন নর্তকী হাত ছড়িয়ে 3 rad/s কৌণিক বেগে ঘুরছে। হাত গুটিয়ে নিলে জড়তার ভ্রামক 3 ভাগের এক ভাগ হয়। নতুন কৌণিক বেগ কত?$j$ and x.source_note = 'engine:HP1.4.7.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$I₁ω₁ = I₂ω₂, I₂ = I₁/3।
ω₂ = 3×3 = 9 rad/s।

অন্যগুলো কেন নয়:
- **ক:** ω ∝ 1/I, বর্গ নয়।
- **গ:** কৌণিক ভরবেগ সংরক্ষিত, ω বদলায়।
- **ঘ:** Iω ধ্রুব: I কমলে ω বাড়ে।

> বাহ্যিক টর্ক না থাকলে L = Iω সংরক্ষিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন নর্তকী হাত ছড়িয়ে 6 rad/s কৌণিক বেগে ঘুরছে। হাত গুটিয়ে নিলে জড়তার ভ্রামক 3 ভাগের এক ভাগ হয়। নতুন কৌণিক বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"18 rad/s"},{"key":"b","text":"6 rad/s"},{"key":"c","text":"2 rad/s"},{"key":"d","text":"54 rad/s"}]$j$::jsonb, 'engine:HP1.4.7.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 7) and not exists (select 1 from questions x where x.body = $j$একজন নর্তকী হাত ছড়িয়ে 6 rad/s কৌণিক বেগে ঘুরছে। হাত গুটিয়ে নিলে জড়তার ভ্রামক 3 ভাগের এক ভাগ হয়। নতুন কৌণিক বেগ কত?$j$ and x.source_note = 'engine:HP1.4.7.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$I₁ω₁ = I₂ω₂, I₂ = I₁/3।
ω₂ = 3×6 = 18 rad/s।

অন্যগুলো কেন নয়:
- **খ:** কৌণিক ভরবেগ সংরক্ষিত, ω বদলায়।
- **গ:** Iω ধ্রুব: I কমলে ω বাড়ে।
- **ঘ:** ω ∝ 1/I, বর্গ নয়।

> বাহ্যিক টর্ক না থাকলে L = Iω সংরক্ষিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন নর্তকী হাত ছড়িয়ে 6 rad/s কৌণিক বেগে ঘুরছে। হাত গুটিয়ে নিলে জড়তার ভ্রামক 2 ভাগের এক ভাগ হয়। নতুন কৌণিক বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3 rad/s"},{"key":"b","text":"12 rad/s"},{"key":"c","text":"6 rad/s"},{"key":"d","text":"24 rad/s"}]$j$::jsonb, 'engine:HP1.4.7.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 7) and not exists (select 1 from questions x where x.body = $j$একজন নর্তকী হাত ছড়িয়ে 6 rad/s কৌণিক বেগে ঘুরছে। হাত গুটিয়ে নিলে জড়তার ভ্রামক 2 ভাগের এক ভাগ হয়। নতুন কৌণিক বেগ কত?$j$ and x.source_note = 'engine:HP1.4.7.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$I₁ω₁ = I₂ω₂, I₂ = I₁/2।
ω₂ = 2×6 = 12 rad/s।

অন্যগুলো কেন নয়:
- **ক:** Iω ধ্রুব: I কমলে ω বাড়ে।
- **গ:** কৌণিক ভরবেগ সংরক্ষিত, ω বদলায়।
- **ঘ:** ω ∝ 1/I, বর্গ নয়।

> বাহ্যিক টর্ক না থাকলে L = Iω সংরক্ষিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন নর্তকী হাত ছড়িয়ে 2 rad/s কৌণিক বেগে ঘুরছে। হাত গুটিয়ে নিলে জড়তার ভ্রামক 3 ভাগের এক ভাগ হয়। নতুন কৌণিক বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6 rad/s"},{"key":"b","text":"2 rad/s"},{"key":"c","text":"18 rad/s"},{"key":"d","text":"12 rad/s"}]$j$::jsonb, 'engine:HP1.4.7.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 7) and not exists (select 1 from questions x where x.body = $j$একজন নর্তকী হাত ছড়িয়ে 2 rad/s কৌণিক বেগে ঘুরছে। হাত গুটিয়ে নিলে জড়তার ভ্রামক 3 ভাগের এক ভাগ হয়। নতুন কৌণিক বেগ কত?$j$ and x.source_note = 'engine:HP1.4.7.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$I₁ω₁ = I₂ω₂, I₂ = I₁/3।
ω₂ = 3×2 = 6 rad/s।

অন্যগুলো কেন নয়:
- **খ:** কৌণিক ভরবেগ সংরক্ষিত, ω বদলায়।
- **গ:** ω ∝ 1/I, বর্গ নয়।
- **ঘ:** A common slip value — recheck each step.

> বাহ্যিক টর্ক না থাকলে L = Iω সংরক্ষিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন নর্তকী হাত ছড়িয়ে 2 rad/s কৌণিক বেগে ঘুরছে। হাত গুটিয়ে নিলে জড়তার ভ্রামক 2 ভাগের এক ভাগ হয়। নতুন কৌণিক বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 rad/s"},{"key":"b","text":"4 rad/s"},{"key":"c","text":"1 rad/s"},{"key":"d","text":"8 rad/s"}]$j$::jsonb, 'engine:HP1.4.7.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 7) and not exists (select 1 from questions x where x.body = $j$একজন নর্তকী হাত ছড়িয়ে 2 rad/s কৌণিক বেগে ঘুরছে। হাত গুটিয়ে নিলে জড়তার ভ্রামক 2 ভাগের এক ভাগ হয়। নতুন কৌণিক বেগ কত?$j$ and x.source_note = 'engine:HP1.4.7.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$I₁ω₁ = I₂ω₂, I₂ = I₁/2।
ω₂ = 2×2 = 4 rad/s।

অন্যগুলো কেন নয়:
- **ক:** কৌণিক ভরবেগ সংরক্ষিত, ω বদলায়।
- **গ:** Iω ধ্রুব: I কমলে ω বাড়ে।
- **ঘ:** ω ∝ 1/I, বর্গ নয়।

> বাহ্যিক টর্ক না থাকলে L = Iω সংরক্ষিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন নর্তকী হাত ছড়িয়ে 6 rad/s কৌণিক বেগে ঘুরছে। হাত গুটিয়ে নিলে জড়তার ভ্রামক 3 ভাগের এক ভাগ হয়। নতুন কৌণিক বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 rad/s"},{"key":"b","text":"54 rad/s"},{"key":"c","text":"6 rad/s"},{"key":"d","text":"18 rad/s"}]$j$::jsonb, 'engine:HP1.4.7.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 7) and not exists (select 1 from questions x where x.body = $j$একজন নর্তকী হাত ছড়িয়ে 6 rad/s কৌণিক বেগে ঘুরছে। হাত গুটিয়ে নিলে জড়তার ভ্রামক 3 ভাগের এক ভাগ হয়। নতুন কৌণিক বেগ কত?$j$ and x.source_note = 'engine:HP1.4.7.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$I₁ω₁ = I₂ω₂, I₂ = I₁/3।
ω₂ = 3×6 = 18 rad/s।

অন্যগুলো কেন নয়:
- **ক:** Iω ধ্রুব: I কমলে ω বাড়ে।
- **খ:** ω ∝ 1/I, বর্গ নয়।
- **গ:** কৌণিক ভরবেগ সংরক্ষিত, ω বদলায়।

> বাহ্যিক টর্ক না থাকলে L = Iω সংরক্ষিত।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.4.7.q001', pg_temp.tid('phy1', 4, 7), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"HP1.4.7.q001","topic":7,"level":2,"stems":["M ভর ও R ব্যাসার্ধের একটি নিরেট চাকতির কেন্দ্রগামী লম্ব অক্ষের সাপেক্ষে জড়তার ভ্রামক —"],"options":["$\\frac12 MR^2$","$MR^2$","$\\frac25 MR^2$","$\\frac23 MR^2$"],"answer":0,"why_wrong":{"1":"এটা পাতলা রিং।","2":"এটা নিরেট গোলক।","3":"এটা ফাঁপা গোলক।"},"explanation":["নিরেট চাকতি: I = ½MR²।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$M ভর ও R ব্যাসার্ধের একটি নিরেট চাকতির কেন্দ্রগামী লম্ব অক্ষের সাপেক্ষে জড়তার ভ্রামক —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac12 MR^2$"},{"key":"b","text":"$\\frac23 MR^2$"},{"key":"c","text":"$MR^2$"},{"key":"d","text":"$\\frac25 MR^2$"}]$j$::jsonb, 'engine:HP1.4.7.q001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 7) and not exists (select 1 from questions x where x.body = $j$M ভর ও R ব্যাসার্ধের একটি নিরেট চাকতির কেন্দ্রগামী লম্ব অক্ষের সাপেক্ষে জড়তার ভ্রামক —$j$ and x.source_note = 'engine:HP1.4.7.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$নিরেট চাকতি: I = ½MR²।

অন্যগুলো কেন নয়:
- **খ:** এটা ফাঁপা গোলক।
- **গ:** এটা পাতলা রিং।
- **ঘ:** এটা নিরেট গোলক।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.4.8.t001', pg_temp.tid('phy1', 4, 8), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.4.8.t001","topic":8,"level":2,"vars":{"I":{"set":[0.5,1,2,4]},"w":{"set":[2,4,5,10]}},"variants":[{"stems":["{I} kg·m² জড়তার ভ্রামকের একটি চাকা {w} rad/s কৌণিক বেগে ঘুরছে। এর ঘূর্ণন গতিশক্তি কত?"],"answer":"I*w*w/2","unit":"J","format":"auto","distractors":[{"expr":"I*w*w","why":"E = ½Iω²।"},{"expr":"I*w/2","why":"ω বর্গ হবে।"},{"expr":"I*w","why":"এটা কৌণিক ভরবেগ।"}],"solution":["E = ½Iω² = ½×{I}×{=w*w} = {=I*w*w/2} J।"]}],"concept":["ঘূর্ণন গতিশক্তি ½Iω²; গড়ানো বস্তুর মোট = ½mv² + ½Iω²।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 kg·m² জড়তার ভ্রামকের একটি চাকা 5 rad/s কৌণিক বেগে ঘুরছে। এর ঘূর্ণন গতিশক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50 J"},{"key":"b","text":"20 J"},{"key":"c","text":"10 J"},{"key":"d","text":"100 J"}]$j$::jsonb, 'engine:HP1.4.8.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 8) and not exists (select 1 from questions x where x.body = $j$4 kg·m² জড়তার ভ্রামকের একটি চাকা 5 rad/s কৌণিক বেগে ঘুরছে। এর ঘূর্ণন গতিশক্তি কত?$j$ and x.source_note = 'engine:HP1.4.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E = ½Iω² = ½×4×25 = 50 J।

অন্যগুলো কেন নয়:
- **খ:** এটা কৌণিক ভরবেগ।
- **গ:** ω বর্গ হবে।
- **ঘ:** E = ½Iω²।

> ঘূর্ণন গতিশক্তি ½Iω²; গড়ানো বস্তুর মোট = ½mv² + ½Iω²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 kg·m² জড়তার ভ্রামকের একটি চাকা 10 rad/s কৌণিক বেগে ঘুরছে। এর ঘূর্ণন গতিশক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 J"},{"key":"b","text":"25 J"},{"key":"c","text":"2.5 J"},{"key":"d","text":"50 J"}]$j$::jsonb, 'engine:HP1.4.8.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 8) and not exists (select 1 from questions x where x.body = $j$0.5 kg·m² জড়তার ভ্রামকের একটি চাকা 10 rad/s কৌণিক বেগে ঘুরছে। এর ঘূর্ণন গতিশক্তি কত?$j$ and x.source_note = 'engine:HP1.4.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E = ½Iω² = ½×0.5×100 = 25 J।

অন্যগুলো কেন নয়:
- **ক:** এটা কৌণিক ভরবেগ।
- **গ:** ω বর্গ হবে।
- **ঘ:** E = ½Iω²।

> ঘূর্ণন গতিশক্তি ½Iω²; গড়ানো বস্তুর মোট = ½mv² + ½Iω²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 kg·m² জড়তার ভ্রামকের একটি চাকা 4 rad/s কৌণিক বেগে ঘুরছে। এর ঘূর্ণন গতিশক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16 J"},{"key":"b","text":"64 J"},{"key":"c","text":"32 J"},{"key":"d","text":"8 J"}]$j$::jsonb, 'engine:HP1.4.8.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 8) and not exists (select 1 from questions x where x.body = $j$4 kg·m² জড়তার ভ্রামকের একটি চাকা 4 rad/s কৌণিক বেগে ঘুরছে। এর ঘূর্ণন গতিশক্তি কত?$j$ and x.source_note = 'engine:HP1.4.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E = ½Iω² = ½×4×16 = 32 J।

অন্যগুলো কেন নয়:
- **ক:** এটা কৌণিক ভরবেগ।
- **খ:** E = ½Iω²।
- **ঘ:** ω বর্গ হবে।

> ঘূর্ণন গতিশক্তি ½Iω²; গড়ানো বস্তুর মোট = ½mv² + ½Iω²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 kg·m² জড়তার ভ্রামকের একটি চাকা 4 rad/s কৌণিক বেগে ঘুরছে। এর ঘূর্ণন গতিশক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 J"},{"key":"b","text":"2 J"},{"key":"c","text":"1 J"},{"key":"d","text":"8 J"}]$j$::jsonb, 'engine:HP1.4.8.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 8) and not exists (select 1 from questions x where x.body = $j$0.5 kg·m² জড়তার ভ্রামকের একটি চাকা 4 rad/s কৌণিক বেগে ঘুরছে। এর ঘূর্ণন গতিশক্তি কত?$j$ and x.source_note = 'engine:HP1.4.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E = ½Iω² = ½×0.5×16 = 4 J।

অন্যগুলো কেন নয়:
- **খ:** এটা কৌণিক ভরবেগ।
- **গ:** ω বর্গ হবে।
- **ঘ:** E = ½Iω²।

> ঘূর্ণন গতিশক্তি ½Iω²; গড়ানো বস্তুর মোট = ½mv² + ½Iω²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg·m² জড়তার ভ্রামকের একটি চাকা 4 rad/s কৌণিক বেগে ঘুরছে। এর ঘূর্ণন গতিশক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16 J"},{"key":"b","text":"4 J"},{"key":"c","text":"32 J"},{"key":"d","text":"8 J"}]$j$::jsonb, 'engine:HP1.4.8.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 8) and not exists (select 1 from questions x where x.body = $j$2 kg·m² জড়তার ভ্রামকের একটি চাকা 4 rad/s কৌণিক বেগে ঘুরছে। এর ঘূর্ণন গতিশক্তি কত?$j$ and x.source_note = 'engine:HP1.4.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E = ½Iω² = ½×2×16 = 16 J।

অন্যগুলো কেন নয়:
- **খ:** ω বর্গ হবে।
- **গ:** E = ½Iω²।
- **ঘ:** এটা কৌণিক ভরবেগ।

> ঘূর্ণন গতিশক্তি ½Iω²; গড়ানো বস্তুর মোট = ½mv² + ½Iω²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg·m² জড়তার ভ্রামকের একটি চাকা 10 rad/s কৌণিক বেগে ঘুরছে। এর ঘূর্ণন গতিশক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"200 J"},{"key":"b","text":"100 J"},{"key":"c","text":"10 J"},{"key":"d","text":"20 J"}]$j$::jsonb, 'engine:HP1.4.8.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 8) and not exists (select 1 from questions x where x.body = $j$2 kg·m² জড়তার ভ্রামকের একটি চাকা 10 rad/s কৌণিক বেগে ঘুরছে। এর ঘূর্ণন গতিশক্তি কত?$j$ and x.source_note = 'engine:HP1.4.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E = ½Iω² = ½×2×100 = 100 J।

অন্যগুলো কেন নয়:
- **ক:** E = ½Iω²।
- **গ:** ω বর্গ হবে।
- **ঘ:** এটা কৌণিক ভরবেগ।

> ঘূর্ণন গতিশক্তি ½Iω²; গড়ানো বস্তুর মোট = ½mv² + ½Iω²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 kg·m² জড়তার ভ্রামকের একটি চাকা 10 rad/s কৌণিক বেগে ঘুরছে। এর ঘূর্ণন গতিশক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 J"},{"key":"b","text":"50 J"},{"key":"c","text":"25 J"},{"key":"d","text":"2.5 J"}]$j$::jsonb, 'engine:HP1.4.8.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 8) and not exists (select 1 from questions x where x.body = $j$0.5 kg·m² জড়তার ভ্রামকের একটি চাকা 10 rad/s কৌণিক বেগে ঘুরছে। এর ঘূর্ণন গতিশক্তি কত?$j$ and x.source_note = 'engine:HP1.4.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E = ½Iω² = ½×0.5×100 = 25 J।

অন্যগুলো কেন নয়:
- **ক:** এটা কৌণিক ভরবেগ।
- **খ:** E = ½Iω²।
- **ঘ:** ω বর্গ হবে।

> ঘূর্ণন গতিশক্তি ½Iω²; গড়ানো বস্তুর মোট = ½mv² + ½Iω²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 kg·m² জড়তার ভ্রামকের একটি চাকা 2 rad/s কৌণিক বেগে ঘুরছে। এর ঘূর্ণন গতিশক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 J"},{"key":"b","text":"8 J"},{"key":"c","text":"9 J"},{"key":"d","text":"16 J"}]$j$::jsonb, 'engine:HP1.4.8.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 8) and not exists (select 1 from questions x where x.body = $j$4 kg·m² জড়তার ভ্রামকের একটি চাকা 2 rad/s কৌণিক বেগে ঘুরছে। এর ঘূর্ণন গতিশক্তি কত?$j$ and x.source_note = 'engine:HP1.4.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E = ½Iω² = ½×4×4 = 8 J।

অন্যগুলো কেন নয়:
- **ক:** ω বর্গ হবে।
- **গ:** A common slip value — recheck each step.
- **ঘ:** E = ½Iω²।

> ঘূর্ণন গতিশক্তি ½Iω²; গড়ানো বস্তুর মোট = ½mv² + ½Iω²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg·m² জড়তার ভ্রামকের একটি চাকা 5 rad/s কৌণিক বেগে ঘুরছে। এর ঘূর্ণন গতিশক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50 J"},{"key":"b","text":"5 J"},{"key":"c","text":"25 J"},{"key":"d","text":"10 J"}]$j$::jsonb, 'engine:HP1.4.8.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 8) and not exists (select 1 from questions x where x.body = $j$2 kg·m² জড়তার ভ্রামকের একটি চাকা 5 rad/s কৌণিক বেগে ঘুরছে। এর ঘূর্ণন গতিশক্তি কত?$j$ and x.source_note = 'engine:HP1.4.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E = ½Iω² = ½×2×25 = 25 J।

অন্যগুলো কেন নয়:
- **ক:** E = ½Iω²।
- **খ:** ω বর্গ হবে।
- **ঘ:** এটা কৌণিক ভরবেগ।

> ঘূর্ণন গতিশক্তি ½Iω²; গড়ানো বস্তুর মোট = ½mv² + ½Iω²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 kg·m² জড়তার ভ্রামকের একটি চাকা 5 rad/s কৌণিক বেগে ঘুরছে। এর ঘূর্ণন গতিশক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20 J"},{"key":"b","text":"10 J"},{"key":"c","text":"50 J"},{"key":"d","text":"100 J"}]$j$::jsonb, 'engine:HP1.4.8.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 8) and not exists (select 1 from questions x where x.body = $j$4 kg·m² জড়তার ভ্রামকের একটি চাকা 5 rad/s কৌণিক বেগে ঘুরছে। এর ঘূর্ণন গতিশক্তি কত?$j$ and x.source_note = 'engine:HP1.4.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E = ½Iω² = ½×4×25 = 50 J।

অন্যগুলো কেন নয়:
- **ক:** এটা কৌণিক ভরবেগ।
- **খ:** ω বর্গ হবে।
- **ঘ:** E = ½Iω²।

> ঘূর্ণন গতিশক্তি ½Iω²; গড়ানো বস্তুর মোট = ½mv² + ½Iω²।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.4.8.q001', pg_temp.tid('phy1', 4, 8), 'theory', 3, 'board', 'bn', $j${"kind":"theory","id":"HP1.4.8.q001","topic":8,"level":3,"stems":["একই ভর ও ব্যাসার্ধের একটি রিং ও একটি নিরেট চাকতি একই নততল বেয়ে পিছলানো ছাড়া গড়িয়ে নামে। কোনটি আগে নিচে পৌঁছাবে?"],"options":["চাকতি","রিং","একসাথে","নততলের কোণের ওপর নির্ভর করে"],"answer":0,"why_wrong":{"1":"রিংয়ের I বেশি → বেশি শক্তি ঘূর্ণনে যায় → ধীর।","2":"I ভিন্ন হওয়ায় ত্বরণ ভিন্ন।","3":"যেকোনো কোণে চাকতি আগে।"},"explanation":["a = g sinθ/(1 + I/mR²); চাকতির I/mR² = ½ < রিংয়ের 1।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একই ভর ও ব্যাসার্ধের একটি রিং ও একটি নিরেট চাকতি একই নততল বেয়ে পিছলানো ছাড়া গড়িয়ে নামে। কোনটি আগে নিচে পৌঁছাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"রিং"},{"key":"b","text":"চাকতি"},{"key":"c","text":"একসাথে"},{"key":"d","text":"নততলের কোণের ওপর নির্ভর করে"}]$j$::jsonb, 'engine:HP1.4.8.q001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 8) and not exists (select 1 from questions x where x.body = $j$একই ভর ও ব্যাসার্ধের একটি রিং ও একটি নিরেট চাকতি একই নততল বেয়ে পিছলানো ছাড়া গড়িয়ে নামে। কোনটি আগে নিচে পৌঁছাবে?$j$ and x.source_note = 'engine:HP1.4.8.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a = g sinθ/(1 + I/mR²); চাকতির I/mR² = ½ < রিংয়ের 1।

অন্যগুলো কেন নয়:
- **ক:** রিংয়ের I বেশি → বেশি শক্তি ঘূর্ণনে যায় → ধীর।
- **গ:** I ভিন্ন হওয়ায় ত্বরণ ভিন্ন।
- **ঘ:** যেকোনো কোণে চাকতি আগে।$j$ from q;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy1', 4, 1); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$60 kg ভরের একজন ছাত্র একটি লিফটে ওজন মাপার যন্ত্রের ওপর দাঁড়িয়ে আছে। লিফটটি প্রথমে 2.2 m/s² ত্বরণে উপরে ওঠে, পরে সমবেগে চলে এবং শেষে 2.2 m/s² মন্দনে থামে। (g = 9.8 m/s²)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$60 kg ভরের একজন ছাত্র একটি লিফটে ওজন মাপার যন্ত্রের ওপর দাঁড়িয়ে আছে। লিফটটি প্রথমে 2.2 m/s² ত্বরণে উপরে ওঠে, পরে সমবেগে চলে এবং শেষে 2.2 m/s² মন্দনে থামে। (g = 9.8 m/s²)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy1', 4, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$জড়তা কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$বস্তু যে অবস্থায় আছে সেই অবস্থা বজায় রাখতে চাওয়ার প্রবণতাকে জড়তা বলে।$s$::text), null);
  tid := pg_temp.tid('phy1', 4, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$চলন্ত বাস হঠাৎ থামলে যাত্রী সামনে ঝুঁকে পড়ে কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$পায়ের অংশ বাসের সাথে থামে, কিন্তু শরীরের উপরের অংশ গতি জড়তায় চলতে চায়।$s$::text), null);
  tid := pg_temp.tid('phy1', 4, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$লিফট উপরে ত্বরিত হওয়ার সময় যন্ত্রের পাঠ কত?$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$R = m(g + a) = 60×12 = 720 N।$s$::text), null);
  tid := pg_temp.tid('phy1', 4, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$তিনটি দশায় ছাত্রের আপাত ওজনের তুলনা গাণিতিকভাবে বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ত্বরণে 720 N, সমবেগে 588 N, মন্দনে (উপরে চলাকালে) 456 N → প্রথমটি সবচেয়ে বেশি, শেষটি সবচেয়ে কম।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy1', 4, 2); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$5 kg ভরের একটি রাইফেল থেকে 0.02 kg ভরের একটি গুলি 500 m/s বেগে ছোড়া হলো। গুলিটি 0.1 m পুরু একটি কাঠের তক্তা ভেদ করে 250 m/s বেগে বেরিয়ে যায়।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$5 kg ভরের একটি রাইফেল থেকে 0.02 kg ভরের একটি গুলি 500 m/s বেগে ছোড়া হলো। গুলিটি 0.1 m পুরু একটি কাঠের তক্তা ভেদ করে 250 m/s বেগে বেরিয়ে যায়।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy1', 4, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$ঘাত কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$বল ও বলের ক্রিয়াকালের গুণফলকে ঘাত বলে; এটি ভরবেগের পরিবর্তনের সমান।$s$::text), null);
  tid := pg_temp.tid('phy1', 4, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$বন্দুক ছোড়ার সময় কাঁধে ধাক্কা লাগে কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ভরবেগ সংরক্ষণে গুলি সামনে গেলে বন্দুক পেছনে বেগ পায়।$s$::text), null);
  tid := pg_temp.tid('phy1', 4, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$রাইফেলের পশ্চাৎ বেগ নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$MV = mv → V = 0.02×500/5 = 2 m/s।$s$::text), null);
  tid := pg_temp.tid('phy1', 4, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$তক্তাটি গুলির ওপর গড়ে কত বাধা বল প্রয়োগ করে এবং গুলির কত শতাংশ গতিশক্তি হারায় — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$v² = u² − 2as → a = (500² − 250²)/(2×0.1) = 937500 m/s²; F = ma = 18750 N; গতিশক্তি ∝ v² → 75% হারায়।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy1', 4, 3); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$3 kg ভরের একটি গোলক 10 m/s বেগে চলে স্থির 2 kg ভরের আরেকটি গোলককে সোজাসুজি আঘাত করল।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$3 kg ভরের একটি গোলক 10 m/s বেগে চলে স্থির 2 kg ভরের আরেকটি গোলককে সোজাসুজি আঘাত করল।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy1', 4, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$স্থিতিস্থাপক সংঘর্ষ কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$যে সংঘর্ষে মোট ভরবেগ ও মোট গতিশক্তি দুটোই সংরক্ষিত থাকে।$s$::text), null);
  tid := pg_temp.tid('phy1', 4, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$সংঘর্ষে ভরবেগ সংরক্ষিত হলেও গতিশক্তি সব সময় সংরক্ষিত হয় না কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$অস্থিতিস্থাপক সংঘর্ষে কিছু গতিশক্তি তাপ, শব্দ ও বিকৃতিতে রূপান্তরিত হয়।$s$::text), null);
  tid := pg_temp.tid('phy1', 4, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$গোলক দুটি জুড়ে গেলে মিলিত বেগ ও গতিশক্তির ক্ষয় নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$V = 3×10/5 = 6 m/s; ক্ষয় = 150 − 90 = 60 J।$s$::text), null);
  tid := pg_temp.tid('phy1', 4, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$সংঘর্ষ পূর্ণ স্থিতিস্থাপক হলে কোন গোলকটি দ্রুত চলবে — গাণিতিকভাবে দেখাও।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$v₁ = (m₁−m₂)u/(m₁+m₂) = 2 m/s, v₂ = 2m₁u/(m₁+m₂) = 12 m/s → দ্বিতীয় গোলক দ্রুত।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy1', 4, 4); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$10 kg ভরের একটি বাক্স অনুভূমিক মেঝের ওপর রাখা। বাক্স ও মেঝের মধ্যে গতীয় ঘর্ষণ গুণাঙ্ক 0.2। একজন শ্রমিক বাক্সটিকে 50 N অনুভূমিক বল দিয়ে টানছে। (g = 9.8 m/s²)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$10 kg ভরের একটি বাক্স অনুভূমিক মেঝের ওপর রাখা। বাক্স ও মেঝের মধ্যে গতীয় ঘর্ষণ গুণাঙ্ক 0.2। একজন শ্রমিক বাক্সটিকে 50 N অনুভূমিক বল দিয়ে টানছে। (g = 9.8 m/s²)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy1', 4, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$ঘর্ষণ গুণাঙ্ক কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$সীমিত ঘর্ষণ বল ও অভিলম্ব প্রতিক্রিয়ার অনুপাতকে ঘর্ষণ গুণাঙ্ক বলে (μ = f/R)।$s$::text), null);
  tid := pg_temp.tid('phy1', 4, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$চলমান বস্তুর ঘর্ষণ স্থির বস্তুর সীমিত ঘর্ষণের চেয়ে কম কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$চলমান অবস্থায় তলের অসমতলগুলো পুরোপুরি আটকে যাওয়ার সময় পায় না।$s$::text), null);
  tid := pg_temp.tid('phy1', 4, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$বাক্সটির ত্বরণ নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$f = μmg = 19.6 N; a = (50 − 19.6)/10 = 3.04 m/s²।$s$::text), null);
  tid := pg_temp.tid('phy1', 4, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$একই বল অনুভূমিকের সাথে 30° কোণে উপরের দিকে প্রয়োগ করলে ত্বরণ বাড়বে না কমবে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$অনুভূমিক উপাংশ 50cos30° = 43.3 N; R = mg − 50 sin30° = 73 N; f = 14.6 N; a = 2.87 m/s² → কমবে।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy1', 4, 5); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি হালকা ঘর্ষণহীন কপিকলের ওপর দিয়ে যাওয়া সুতার দুই প্রান্তে 5 kg ও 3 kg ভর ঝোলানো। স্থির অবস্থা থেকে ছেড়ে দেওয়া হলো। (g = 9.8 m/s²)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি হালকা ঘর্ষণহীন কপিকলের ওপর দিয়ে যাওয়া সুতার দুই প্রান্তে 5 kg ও 3 kg ভর ঝোলানো। স্থির অবস্থা থেকে ছেড়ে দেওয়া হলো। (g = 9.8 m/s²)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy1', 4, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$টান কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$সুতা, তার বা দড়ির মাধ্যমে যে বল সঞ্চালিত হয় তাকে টান বলে।$s$::text), null);
  tid := pg_temp.tid('phy1', 4, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$এখানে সুতার টান ভারী বস্তুর ওজনের চেয়ে কম কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ভারী বস্তু নিচে ত্বরিত হয়, তাই mg − T = ma > 0।$s$::text), null);
  tid := pg_temp.tid('phy1', 4, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$ব্যবস্থাটির ত্বরণ ও সুতার টান নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$a = (5−3)g/(5+3) = 2.45 m/s²; T = 2×5×3×g/8 = 36.75 N।$s$::text), null);
  tid := pg_temp.tid('phy1', 4, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$2 s পর সুতা ছিঁড়ে গেলে হালকা বস্তুটি আরও কত উপরে উঠবে — গাণিতিকভাবে দেখাও।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$2 s এ v = 2.45×2 = 4.9 m/s; সুতা ছিঁড়লে মুক্ত ঊর্ধ্বগতি: h = v²/2g = 1.23 m।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy1', 4, 6); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$50 m ব্যাসার্ধের একটি বাঁকা সমতল রাস্তায় 1000 kg ভরের একটি গাড়ি 14 m/s বেগে বাঁক নিচ্ছে। (g = 9.8 m/s²)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$50 m ব্যাসার্ধের একটি বাঁকা সমতল রাস্তায় 1000 kg ভরের একটি গাড়ি 14 m/s বেগে বাঁক নিচ্ছে। (g = 9.8 m/s²)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy1', 4, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$কেন্দ্রমুখী বল কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$বৃত্তপথে চলমান বস্তুর ওপর কেন্দ্রের দিকে যে বল ক্রিয়া করে তাকে কেন্দ্রমুখী বল বলে।$s$::text), null);
  tid := pg_temp.tid('phy1', 4, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$বাঁকা রাস্তার বাইরের কিনারা উঁচু রাখা হয় কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$অভিলম্ব প্রতিক্রিয়ার অনুভূমিক উপাংশ প্রয়োজনীয় কেন্দ্রমুখী বল জোগায়, ঘর্ষণের ওপর নির্ভরতা কমে।$s$::text), null);
  tid := pg_temp.tid('phy1', 4, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$গাড়িটির জন্য প্রয়োজনীয় কেন্দ্রমুখী বল নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$F = mv²/r = 1000×196/50 = 3920 N।$s$::text), null);
  tid := pg_temp.tid('phy1', 4, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$ঘর্ষণ ছাড়া এই বেগে নিরাপদে বাঁক নিতে রাস্তাটি কত কোণে ঢালু করতে হবে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$tanθ = v²/(rg) = 196/(50×9.8) = 0.4 → θ ≈ 21.8°।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy1', 4, 7); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি ঘূর্ণায়মান চেয়ারে বসে একজন লোক দুই হাতে দুটি ডাম্বেল প্রসারিত করে ধরে আছেন; তখন ব্যবস্থার জড়তার ভ্রামক 4 kg·m² ও কৌণিক বেগ 6 rad/s। হাত গুটিয়ে নিলে জড়তার ভ্রামক 1.5 kg·m² হয়।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি ঘূর্ণায়মান চেয়ারে বসে একজন লোক দুই হাতে দুটি ডাম্বেল প্রসারিত করে ধরে আছেন; তখন ব্যবস্থার জড়তার ভ্রামক 4 kg·m² ও কৌণিক বেগ 6 rad/s। হাত গুটিয়ে নিলে জড়তার ভ্রামক 1.5 kg·m² হয়।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy1', 4, 7);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$জড়তার ভ্রামক কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ঘূর্ণন অক্ষ থেকে প্রতিটি কণার ভর ও দূরত্বের বর্গের গুণফলের সমষ্টি (I = Σmr²)।$s$::text), null);
  tid := pg_temp.tid('phy1', 4, 7);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$কৌণিক ভরবেগ সংরক্ষণের শর্ত ব্যাখ্যা করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$বাহ্যিক টর্ক শূন্য হলে dL/dt = 0, তাই L = Iω ধ্রুব থাকে।$s$::text), null);
  tid := pg_temp.tid('phy1', 4, 7);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$হাত গুটানোর পর কৌণিক বেগ নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$I₁ω₁ = I₂ω₂ → ω₂ = 4×6/1.5 = 16 rad/s।$s$::text), null);
  tid := pg_temp.tid('phy1', 4, 7);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$হাত গুটানোর ফলে ঘূর্ণন গতিশক্তি সংরক্ষিত থাকে কি? গাণিতিক যুক্তি দাও।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$আগে ½×4×6² = 72 J, পরে ½×1.5×16² = 192 J → বাড়ে; বাড়তি শক্তি আসে লোকটির পেশির কাজ থেকে।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy1', 4, 8); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$2 kg ভর ও 0.1 m ব্যাসার্ধের একটি নিরেট চাকতি এবং সমান ভর ও ব্যাসার্ধের একটি রিং 1.5 m উঁচু নততলের শীর্ষ থেকে স্থির অবস্থা থেকে পিছলানো ছাড়া গড়িয়ে নামছে। (g = 9.8 m/s²)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$2 kg ভর ও 0.1 m ব্যাসার্ধের একটি নিরেট চাকতি এবং সমান ভর ও ব্যাসার্ধের একটি রিং 1.5 m উঁচু নততলের শীর্ষ থেকে স্থির অবস্থা থেকে পিছলানো ছাড়া গড়িয়ে নামছে। (g = 9.8 m/s²)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy1', 4, 8);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$ঘূর্ণন গতিশক্তি কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ঘূর্ণনরত বস্তুর ঘূর্ণনের জন্য যে গতিশক্তি থাকে: ½Iω²।$s$::text), null);
  tid := pg_temp.tid('phy1', 4, 7);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$সমান ভরের রিংয়ের জড়তার ভ্রামক চাকতির চেয়ে বেশি কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$রিংয়ের সব ভর অক্ষ থেকে সর্বোচ্চ দূরত্ব R এ থাকে।$s$::text), null);
  tid := pg_temp.tid('phy1', 4, 8);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$নিচে পৌঁছানোর মুহূর্তে চাকতির রৈখিক বেগ নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$mgh = ½mv² + ½(½mR²)(v/R)² = ¾mv² → v = √(4gh/3) = 4.43 m/s।$s$::text), null);
  tid := pg_temp.tid('phy1', 4, 8);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$কোনটি আগে নিচে পৌঁছাবে — গাণিতিকভাবে বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$রিং: mgh = mv² → v = √(gh) = 3.83 m/s < 4.43 m/s; ত্বরণও কম, তাই চাকতি আগে পৌঁছাবে।$s$::text), null);
end $do$;
