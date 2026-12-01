-- HSC Physics 1st paper MCQ top-up for thin chapters (1, 6, 7, 8, 10): board-standard engine items + bank snapshots. Numbers checked by code.
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.1.4.t010', pg_temp.tid('phy1', 1, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.1.4.t010","topic":4,"level":2,"vars":{"n":{"set":[10,20,50]},"m":{"set":[1]}},"variants":[{"stems":["কোনো স্লাইড ক্যালিপার্সে ভার্নিয়ার স্কেলের {n} ঘর প্রধান স্কেলের ({n} − 1) ঘরের (প্রতি ঘর 1 mm) সমান। ভার্নিয়ার ধ্রুবক কত mm?"],"answer":"1/n","format":"dec2","distractors":[{"expr":"1/(n-1)","why":"VC = s/n, (n−1) দিয়ে নয়।"},{"expr":"n/10","why":"VC খুব ছোট রাশি।"},{"expr":"1/(2*n)","why":"অর্ধেক নয়।"}],"solution":["VC = প্রধান স্কেলের এক ঘর ÷ ভার্নিয়ার ঘরসংখ্যা = 1/{n} mm।"],"unit":"mm"}],"concept":["VC = s − v = s/n।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো স্লাইড ক্যালিপার্সে ভার্নিয়ার স্কেলের 10 ঘর প্রধান স্কেলের (10 − 1) ঘরের (প্রতি ঘর 1 mm) সমান। ভার্নিয়ার ধ্রুবক কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.1 mm"},{"key":"b","text":"1 mm"},{"key":"c","text":"0.05 mm"},{"key":"d","text":"0.2 mm"}]$j$::jsonb, 'engine:HP1.1.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$কোনো স্লাইড ক্যালিপার্সে ভার্নিয়ার স্কেলের 10 ঘর প্রধান স্কেলের (10 − 1) ঘরের (প্রতি ঘর 1 mm) সমান। ভার্নিয়ার ধ্রুবক কত mm?$j$ and x.source_note = 'engine:HP1.1.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$VC = প্রধান স্কেলের এক ঘর ÷ ভার্নিয়ার ঘরসংখ্যা = 1/10 mm।

অন্যগুলো কেন নয়:
- **খ:** VC খুব ছোট রাশি।
- **গ:** অর্ধেক নয়।
- **ঘ:** A common slip value — recheck each step.

> VC = s − v = s/n।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো স্লাইড ক্যালিপার্সে ভার্নিয়ার স্কেলের 10 ঘর প্রধান স্কেলের (10 − 1) ঘরের (প্রতি ঘর 1 mm) সমান। ভার্নিয়ার ধ্রুবক কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.1 mm"},{"key":"b","text":"0.05 mm"},{"key":"c","text":"0.2 mm"},{"key":"d","text":"1 mm"}]$j$::jsonb, 'engine:HP1.1.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$কোনো স্লাইড ক্যালিপার্সে ভার্নিয়ার স্কেলের 10 ঘর প্রধান স্কেলের (10 − 1) ঘরের (প্রতি ঘর 1 mm) সমান। ভার্নিয়ার ধ্রুবক কত mm?$j$ and x.source_note = 'engine:HP1.1.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$VC = প্রধান স্কেলের এক ঘর ÷ ভার্নিয়ার ঘরসংখ্যা = 1/10 mm।

অন্যগুলো কেন নয়:
- **খ:** অর্ধেক নয়।
- **গ:** A common slip value — recheck each step.
- **ঘ:** VC খুব ছোট রাশি।

> VC = s − v = s/n।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো স্লাইড ক্যালিপার্সে ভার্নিয়ার স্কেলের 20 ঘর প্রধান স্কেলের (20 − 1) ঘরের (প্রতি ঘর 1 mm) সমান। ভার্নিয়ার ধ্রুবক কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.1 mm"},{"key":"b","text":"0.05 mm"},{"key":"c","text":"2 mm"},{"key":"d","text":"0.06 mm"}]$j$::jsonb, 'engine:HP1.1.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$কোনো স্লাইড ক্যালিপার্সে ভার্নিয়ার স্কেলের 20 ঘর প্রধান স্কেলের (20 − 1) ঘরের (প্রতি ঘর 1 mm) সমান। ভার্নিয়ার ধ্রুবক কত mm?$j$ and x.source_note = 'engine:HP1.1.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$VC = প্রধান স্কেলের এক ঘর ÷ ভার্নিয়ার ঘরসংখ্যা = 1/20 mm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** VC খুব ছোট রাশি।
- **ঘ:** A common slip value — recheck each step.

> VC = s − v = s/n।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো স্লাইড ক্যালিপার্সে ভার্নিয়ার স্কেলের 20 ঘর প্রধান স্কেলের (20 − 1) ঘরের (প্রতি ঘর 1 mm) সমান। ভার্নিয়ার ধ্রুবক কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.06 mm"},{"key":"b","text":"0.05 mm"},{"key":"c","text":"0.1 mm"},{"key":"d","text":"2 mm"}]$j$::jsonb, 'engine:HP1.1.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$কোনো স্লাইড ক্যালিপার্সে ভার্নিয়ার স্কেলের 20 ঘর প্রধান স্কেলের (20 − 1) ঘরের (প্রতি ঘর 1 mm) সমান। ভার্নিয়ার ধ্রুবক কত mm?$j$ and x.source_note = 'engine:HP1.1.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$VC = প্রধান স্কেলের এক ঘর ÷ ভার্নিয়ার ঘরসংখ্যা = 1/20 mm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** VC খুব ছোট রাশি।

> VC = s − v = s/n।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো স্লাইড ক্যালিপার্সে ভার্নিয়ার স্কেলের 50 ঘর প্রধান স্কেলের (50 − 1) ঘরের (প্রতি ঘর 1 mm) সমান। ভার্নিয়ার ধ্রুবক কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.04 mm"},{"key":"b","text":"0.01 mm"},{"key":"c","text":"5 mm"},{"key":"d","text":"0.02 mm"}]$j$::jsonb, 'engine:HP1.1.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$কোনো স্লাইড ক্যালিপার্সে ভার্নিয়ার স্কেলের 50 ঘর প্রধান স্কেলের (50 − 1) ঘরের (প্রতি ঘর 1 mm) সমান। ভার্নিয়ার ধ্রুবক কত mm?$j$ and x.source_note = 'engine:HP1.1.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$VC = প্রধান স্কেলের এক ঘর ÷ ভার্নিয়ার ঘরসংখ্যা = 1/50 mm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** অর্ধেক নয়।
- **গ:** VC খুব ছোট রাশি।

> VC = s − v = s/n।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো স্লাইড ক্যালিপার্সে ভার্নিয়ার স্কেলের 50 ঘর প্রধান স্কেলের (50 − 1) ঘরের (প্রতি ঘর 1 mm) সমান। ভার্নিয়ার ধ্রুবক কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.02 mm"},{"key":"b","text":"0.04 mm"},{"key":"c","text":"5 mm"},{"key":"d","text":"0.01 mm"}]$j$::jsonb, 'engine:HP1.1.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$কোনো স্লাইড ক্যালিপার্সে ভার্নিয়ার স্কেলের 50 ঘর প্রধান স্কেলের (50 − 1) ঘরের (প্রতি ঘর 1 mm) সমান। ভার্নিয়ার ধ্রুবক কত mm?$j$ and x.source_note = 'engine:HP1.1.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$VC = প্রধান স্কেলের এক ঘর ÷ ভার্নিয়ার ঘরসংখ্যা = 1/50 mm।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** VC খুব ছোট রাশি।
- **ঘ:** অর্ধেক নয়।

> VC = s − v = s/n।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো স্লাইড ক্যালিপার্সে ভার্নিয়ার স্কেলের 20 ঘর প্রধান স্কেলের (20 − 1) ঘরের (প্রতি ঘর 1 mm) সমান। ভার্নিয়ার ধ্রুবক কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.1 mm"},{"key":"b","text":"0.06 mm"},{"key":"c","text":"2 mm"},{"key":"d","text":"0.05 mm"}]$j$::jsonb, 'engine:HP1.1.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$কোনো স্লাইড ক্যালিপার্সে ভার্নিয়ার স্কেলের 20 ঘর প্রধান স্কেলের (20 − 1) ঘরের (প্রতি ঘর 1 mm) সমান। ভার্নিয়ার ধ্রুবক কত mm?$j$ and x.source_note = 'engine:HP1.1.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$VC = প্রধান স্কেলের এক ঘর ÷ ভার্নিয়ার ঘরসংখ্যা = 1/20 mm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **গ:** VC খুব ছোট রাশি।

> VC = s − v = s/n।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো স্লাইড ক্যালিপার্সে ভার্নিয়ার স্কেলের 20 ঘর প্রধান স্কেলের (20 − 1) ঘরের (প্রতি ঘর 1 mm) সমান। ভার্নিয়ার ধ্রুবক কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.06 mm"},{"key":"b","text":"2 mm"},{"key":"c","text":"0.05 mm"},{"key":"d","text":"0.1 mm"}]$j$::jsonb, 'engine:HP1.1.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$কোনো স্লাইড ক্যালিপার্সে ভার্নিয়ার স্কেলের 20 ঘর প্রধান স্কেলের (20 − 1) ঘরের (প্রতি ঘর 1 mm) সমান। ভার্নিয়ার ধ্রুবক কত mm?$j$ and x.source_note = 'engine:HP1.1.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$VC = প্রধান স্কেলের এক ঘর ÷ ভার্নিয়ার ঘরসংখ্যা = 1/20 mm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** VC খুব ছোট রাশি।
- **ঘ:** A common slip value — recheck each step.

> VC = s − v = s/n।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো স্লাইড ক্যালিপার্সে ভার্নিয়ার স্কেলের 50 ঘর প্রধান স্কেলের (50 − 1) ঘরের (প্রতি ঘর 1 mm) সমান। ভার্নিয়ার ধ্রুবক কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.04 mm"},{"key":"b","text":"0.02 mm"},{"key":"c","text":"5 mm"},{"key":"d","text":"0.01 mm"}]$j$::jsonb, 'engine:HP1.1.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$কোনো স্লাইড ক্যালিপার্সে ভার্নিয়ার স্কেলের 50 ঘর প্রধান স্কেলের (50 − 1) ঘরের (প্রতি ঘর 1 mm) সমান। ভার্নিয়ার ধ্রুবক কত mm?$j$ and x.source_note = 'engine:HP1.1.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$VC = প্রধান স্কেলের এক ঘর ÷ ভার্নিয়ার ঘরসংখ্যা = 1/50 mm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** VC খুব ছোট রাশি।
- **ঘ:** অর্ধেক নয়।

> VC = s − v = s/n।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো স্লাইড ক্যালিপার্সে ভার্নিয়ার স্কেলের 10 ঘর প্রধান স্কেলের (10 − 1) ঘরের (প্রতি ঘর 1 mm) সমান। ভার্নিয়ার ধ্রুবক কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 mm"},{"key":"b","text":"0.1 mm"},{"key":"c","text":"0.05 mm"},{"key":"d","text":"0.2 mm"}]$j$::jsonb, 'engine:HP1.1.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$কোনো স্লাইড ক্যালিপার্সে ভার্নিয়ার স্কেলের 10 ঘর প্রধান স্কেলের (10 − 1) ঘরের (প্রতি ঘর 1 mm) সমান। ভার্নিয়ার ধ্রুবক কত mm?$j$ and x.source_note = 'engine:HP1.1.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$VC = প্রধান স্কেলের এক ঘর ÷ ভার্নিয়ার ঘরসংখ্যা = 1/10 mm।

অন্যগুলো কেন নয়:
- **ক:** VC খুব ছোট রাশি।
- **গ:** অর্ধেক নয়।
- **ঘ:** A common slip value — recheck each step.

> VC = s − v = s/n।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.1.4.t011', pg_temp.tid('phy1', 1, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.1.4.t011","topic":4,"level":2,"vars":{"M":{"set":[12,15,23,31,42]},"V":{"set":[2,3,4,6,7]},"e":{"set":[1,2,3]}},"variants":[{"stems":["একটি স্লাইড ক্যালিপার্সের ভার্নিয়ার ধ্রুবক 0.1 mm ও শূন্য ত্রুটি +0.{e} mm। প্রধান স্কেল পাঠ {M} mm ও ভার্নিয়ার সমপাতন {V} হলে সঠিক দৈর্ঘ্য কত mm?"],"answer":"M + V*0.1 - e*0.1","format":"dec2","distractors":[{"expr":"M + V*0.1 + e*0.1","why":"ধনাত্মক শূন্য ত্রুটি বিয়োগ হয়।"},{"expr":"M + V*0.1","why":"শূন্য ত্রুটি সংশোধন বাকি।"},{"expr":"M + V - e*0.1","why":"সমপাতন × VC।"}],"solution":["পাঠ = {M} + {V}×0.1 mm।","সঠিক = পাঠ − (+0.{e}) = {=M+V*0.1-e*0.1} mm।"],"unit":"mm"}],"concept":["সঠিক পাঠ = পর্যবেক্ষিত পাঠ − শূন্য ত্রুটি (চিহ্নসহ)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্লাইড ক্যালিপার্সের ভার্নিয়ার ধ্রুবক 0.1 mm ও শূন্য ত্রুটি +0.3 mm। প্রধান স্কেল পাঠ 42 mm ও ভার্নিয়ার সমপাতন 3 হলে সঠিক দৈর্ঘ্য কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"44.7 mm"},{"key":"b","text":"42.3 mm"},{"key":"c","text":"42.6 mm"},{"key":"d","text":"42 mm"}]$j$::jsonb, 'engine:HP1.1.4.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি স্লাইড ক্যালিপার্সের ভার্নিয়ার ধ্রুবক 0.1 mm ও শূন্য ত্রুটি +0.3 mm। প্রধান স্কেল পাঠ 42 mm ও ভার্নিয়ার সমপাতন 3 হলে সঠিক দৈর্ঘ্য কত mm?$j$ and x.source_note = 'engine:HP1.1.4.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$পাঠ = 42 + 3×0.1 mm।
সঠিক = পাঠ − (+0.3) = 42 mm।

অন্যগুলো কেন নয়:
- **ক:** সমপাতন × VC।
- **খ:** শূন্য ত্রুটি সংশোধন বাকি।
- **গ:** ধনাত্মক শূন্য ত্রুটি বিয়োগ হয়।

> সঠিক পাঠ = পর্যবেক্ষিত পাঠ − শূন্য ত্রুটি (চিহ্নসহ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্লাইড ক্যালিপার্সের ভার্নিয়ার ধ্রুবক 0.1 mm ও শূন্য ত্রুটি +0.1 mm। প্রধান স্কেল পাঠ 12 mm ও ভার্নিয়ার সমপাতন 2 হলে সঠিক দৈর্ঘ্য কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12.2 mm"},{"key":"b","text":"13.9 mm"},{"key":"c","text":"12.1 mm"},{"key":"d","text":"12.3 mm"}]$j$::jsonb, 'engine:HP1.1.4.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি স্লাইড ক্যালিপার্সের ভার্নিয়ার ধ্রুবক 0.1 mm ও শূন্য ত্রুটি +0.1 mm। প্রধান স্কেল পাঠ 12 mm ও ভার্নিয়ার সমপাতন 2 হলে সঠিক দৈর্ঘ্য কত mm?$j$ and x.source_note = 'engine:HP1.1.4.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$পাঠ = 12 + 2×0.1 mm।
সঠিক = পাঠ − (+0.1) = 12.1 mm।

অন্যগুলো কেন নয়:
- **ক:** শূন্য ত্রুটি সংশোধন বাকি।
- **খ:** সমপাতন × VC।
- **ঘ:** ধনাত্মক শূন্য ত্রুটি বিয়োগ হয়।

> সঠিক পাঠ = পর্যবেক্ষিত পাঠ − শূন্য ত্রুটি (চিহ্নসহ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্লাইড ক্যালিপার্সের ভার্নিয়ার ধ্রুবক 0.1 mm ও শূন্য ত্রুটি +0.3 mm। প্রধান স্কেল পাঠ 15 mm ও ভার্নিয়ার সমপাতন 2 হলে সঠিক দৈর্ঘ্য কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"15.2 mm"},{"key":"b","text":"15.5 mm"},{"key":"c","text":"16.7 mm"},{"key":"d","text":"14.9 mm"}]$j$::jsonb, 'engine:HP1.1.4.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি স্লাইড ক্যালিপার্সের ভার্নিয়ার ধ্রুবক 0.1 mm ও শূন্য ত্রুটি +0.3 mm। প্রধান স্কেল পাঠ 15 mm ও ভার্নিয়ার সমপাতন 2 হলে সঠিক দৈর্ঘ্য কত mm?$j$ and x.source_note = 'engine:HP1.1.4.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$পাঠ = 15 + 2×0.1 mm।
সঠিক = পাঠ − (+0.3) = 14.9 mm।

অন্যগুলো কেন নয়:
- **ক:** শূন্য ত্রুটি সংশোধন বাকি।
- **খ:** ধনাত্মক শূন্য ত্রুটি বিয়োগ হয়।
- **গ:** সমপাতন × VC।

> সঠিক পাঠ = পর্যবেক্ষিত পাঠ − শূন্য ত্রুটি (চিহ্নসহ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্লাইড ক্যালিপার্সের ভার্নিয়ার ধ্রুবক 0.1 mm ও শূন্য ত্রুটি +0.2 mm। প্রধান স্কেল পাঠ 23 mm ও ভার্নিয়ার সমপাতন 2 হলে সঠিক দৈর্ঘ্য কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"23.2 mm"},{"key":"b","text":"23 mm"},{"key":"c","text":"23.4 mm"},{"key":"d","text":"24.8 mm"}]$j$::jsonb, 'engine:HP1.1.4.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি স্লাইড ক্যালিপার্সের ভার্নিয়ার ধ্রুবক 0.1 mm ও শূন্য ত্রুটি +0.2 mm। প্রধান স্কেল পাঠ 23 mm ও ভার্নিয়ার সমপাতন 2 হলে সঠিক দৈর্ঘ্য কত mm?$j$ and x.source_note = 'engine:HP1.1.4.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$পাঠ = 23 + 2×0.1 mm।
সঠিক = পাঠ − (+0.2) = 23 mm।

অন্যগুলো কেন নয়:
- **ক:** শূন্য ত্রুটি সংশোধন বাকি।
- **গ:** ধনাত্মক শূন্য ত্রুটি বিয়োগ হয়।
- **ঘ:** সমপাতন × VC।

> সঠিক পাঠ = পর্যবেক্ষিত পাঠ − শূন্য ত্রুটি (চিহ্নসহ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্লাইড ক্যালিপার্সের ভার্নিয়ার ধ্রুবক 0.1 mm ও শূন্য ত্রুটি +0.2 mm। প্রধান স্কেল পাঠ 15 mm ও ভার্নিয়ার সমপাতন 7 হলে সঠিক দৈর্ঘ্য কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"15.9 mm"},{"key":"b","text":"15.5 mm"},{"key":"c","text":"21.8 mm"},{"key":"d","text":"15.7 mm"}]$j$::jsonb, 'engine:HP1.1.4.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি স্লাইড ক্যালিপার্সের ভার্নিয়ার ধ্রুবক 0.1 mm ও শূন্য ত্রুটি +0.2 mm। প্রধান স্কেল পাঠ 15 mm ও ভার্নিয়ার সমপাতন 7 হলে সঠিক দৈর্ঘ্য কত mm?$j$ and x.source_note = 'engine:HP1.1.4.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$পাঠ = 15 + 7×0.1 mm।
সঠিক = পাঠ − (+0.2) = 15.5 mm।

অন্যগুলো কেন নয়:
- **ক:** ধনাত্মক শূন্য ত্রুটি বিয়োগ হয়।
- **গ:** সমপাতন × VC।
- **ঘ:** শূন্য ত্রুটি সংশোধন বাকি।

> সঠিক পাঠ = পর্যবেক্ষিত পাঠ − শূন্য ত্রুটি (চিহ্নসহ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্লাইড ক্যালিপার্সের ভার্নিয়ার ধ্রুবক 0.1 mm ও শূন্য ত্রুটি +0.3 mm। প্রধান স্কেল পাঠ 15 mm ও ভার্নিয়ার সমপাতন 3 হলে সঠিক দৈর্ঘ্য কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"15.6 mm"},{"key":"b","text":"15 mm"},{"key":"c","text":"17.7 mm"},{"key":"d","text":"15.3 mm"}]$j$::jsonb, 'engine:HP1.1.4.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি স্লাইড ক্যালিপার্সের ভার্নিয়ার ধ্রুবক 0.1 mm ও শূন্য ত্রুটি +0.3 mm। প্রধান স্কেল পাঠ 15 mm ও ভার্নিয়ার সমপাতন 3 হলে সঠিক দৈর্ঘ্য কত mm?$j$ and x.source_note = 'engine:HP1.1.4.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$পাঠ = 15 + 3×0.1 mm।
সঠিক = পাঠ − (+0.3) = 15 mm।

অন্যগুলো কেন নয়:
- **ক:** ধনাত্মক শূন্য ত্রুটি বিয়োগ হয়।
- **গ:** সমপাতন × VC।
- **ঘ:** শূন্য ত্রুটি সংশোধন বাকি।

> সঠিক পাঠ = পর্যবেক্ষিত পাঠ − শূন্য ত্রুটি (চিহ্নসহ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্লাইড ক্যালিপার্সের ভার্নিয়ার ধ্রুবক 0.1 mm ও শূন্য ত্রুটি +0.1 mm। প্রধান স্কেল পাঠ 42 mm ও ভার্নিয়ার সমপাতন 7 হলে সঠিক দৈর্ঘ্য কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"42.6 mm"},{"key":"b","text":"48.9 mm"},{"key":"c","text":"42.8 mm"},{"key":"d","text":"42.7 mm"}]$j$::jsonb, 'engine:HP1.1.4.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি স্লাইড ক্যালিপার্সের ভার্নিয়ার ধ্রুবক 0.1 mm ও শূন্য ত্রুটি +0.1 mm। প্রধান স্কেল পাঠ 42 mm ও ভার্নিয়ার সমপাতন 7 হলে সঠিক দৈর্ঘ্য কত mm?$j$ and x.source_note = 'engine:HP1.1.4.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$পাঠ = 42 + 7×0.1 mm।
সঠিক = পাঠ − (+0.1) = 42.6 mm।

অন্যগুলো কেন নয়:
- **খ:** সমপাতন × VC।
- **গ:** ধনাত্মক শূন্য ত্রুটি বিয়োগ হয়।
- **ঘ:** শূন্য ত্রুটি সংশোধন বাকি।

> সঠিক পাঠ = পর্যবেক্ষিত পাঠ − শূন্য ত্রুটি (চিহ্নসহ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্লাইড ক্যালিপার্সের ভার্নিয়ার ধ্রুবক 0.1 mm ও শূন্য ত্রুটি +0.2 mm। প্রধান স্কেল পাঠ 42 mm ও ভার্নিয়ার সমপাতন 2 হলে সঠিক দৈর্ঘ্য কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"42.2 mm"},{"key":"b","text":"43.8 mm"},{"key":"c","text":"42.4 mm"},{"key":"d","text":"42 mm"}]$j$::jsonb, 'engine:HP1.1.4.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি স্লাইড ক্যালিপার্সের ভার্নিয়ার ধ্রুবক 0.1 mm ও শূন্য ত্রুটি +0.2 mm। প্রধান স্কেল পাঠ 42 mm ও ভার্নিয়ার সমপাতন 2 হলে সঠিক দৈর্ঘ্য কত mm?$j$ and x.source_note = 'engine:HP1.1.4.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$পাঠ = 42 + 2×0.1 mm।
সঠিক = পাঠ − (+0.2) = 42 mm।

অন্যগুলো কেন নয়:
- **ক:** শূন্য ত্রুটি সংশোধন বাকি।
- **খ:** সমপাতন × VC।
- **গ:** ধনাত্মক শূন্য ত্রুটি বিয়োগ হয়।

> সঠিক পাঠ = পর্যবেক্ষিত পাঠ − শূন্য ত্রুটি (চিহ্নসহ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্লাইড ক্যালিপার্সের ভার্নিয়ার ধ্রুবক 0.1 mm ও শূন্য ত্রুটি +0.3 mm। প্রধান স্কেল পাঠ 12 mm ও ভার্নিয়ার সমপাতন 3 হলে সঠিক দৈর্ঘ্য কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12.6 mm"},{"key":"b","text":"12.3 mm"},{"key":"c","text":"12 mm"},{"key":"d","text":"14.7 mm"}]$j$::jsonb, 'engine:HP1.1.4.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি স্লাইড ক্যালিপার্সের ভার্নিয়ার ধ্রুবক 0.1 mm ও শূন্য ত্রুটি +0.3 mm। প্রধান স্কেল পাঠ 12 mm ও ভার্নিয়ার সমপাতন 3 হলে সঠিক দৈর্ঘ্য কত mm?$j$ and x.source_note = 'engine:HP1.1.4.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$পাঠ = 12 + 3×0.1 mm।
সঠিক = পাঠ − (+0.3) = 12 mm।

অন্যগুলো কেন নয়:
- **ক:** ধনাত্মক শূন্য ত্রুটি বিয়োগ হয়।
- **খ:** শূন্য ত্রুটি সংশোধন বাকি।
- **ঘ:** সমপাতন × VC।

> সঠিক পাঠ = পর্যবেক্ষিত পাঠ − শূন্য ত্রুটি (চিহ্নসহ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্লাইড ক্যালিপার্সের ভার্নিয়ার ধ্রুবক 0.1 mm ও শূন্য ত্রুটি +0.1 mm। প্রধান স্কেল পাঠ 31 mm ও ভার্নিয়ার সমপাতন 7 হলে সঠিক দৈর্ঘ্য কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"37.9 mm"},{"key":"b","text":"31.6 mm"},{"key":"c","text":"31.8 mm"},{"key":"d","text":"31.7 mm"}]$j$::jsonb, 'engine:HP1.1.4.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি স্লাইড ক্যালিপার্সের ভার্নিয়ার ধ্রুবক 0.1 mm ও শূন্য ত্রুটি +0.1 mm। প্রধান স্কেল পাঠ 31 mm ও ভার্নিয়ার সমপাতন 7 হলে সঠিক দৈর্ঘ্য কত mm?$j$ and x.source_note = 'engine:HP1.1.4.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$পাঠ = 31 + 7×0.1 mm।
সঠিক = পাঠ − (+0.1) = 31.6 mm।

অন্যগুলো কেন নয়:
- **ক:** সমপাতন × VC।
- **গ:** ধনাত্মক শূন্য ত্রুটি বিয়োগ হয়।
- **ঘ:** শূন্য ত্রুটি সংশোধন বাকি।

> সঠিক পাঠ = পর্যবেক্ষিত পাঠ − শূন্য ত্রুটি (চিহ্নসহ)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.1.4.t012', pg_temp.tid('phy1', 1, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.1.4.t012","topic":4,"level":2,"vars":{"p":{"set":[0.5,1]},"n":{"set":[50,100]},"L":{"set":[2,3,4]},"c":{"set":[12,25,37,44]}},"variants":[{"stems":["একটি স্ক্রু গজের পিচ {p} mm ও বৃত্তাকার স্কেলে {n} ঘর। রৈখিক পাঠ {L} mm ও বৃত্তাকার পাঠ {c} হলে ব্যাস কত mm?"],"answer":"L + c*p/n","format":"dec2","distractors":[{"expr":"L + c/n","why":"LC = পিচ ÷ ঘরসংখ্যা।"},{"expr":"L + c*p","why":"÷ n বাকি।"},{"expr":"c*p/n","why":"রৈখিক পাঠ যোগ করো।"}],"solution":["LC = {p}/{n} mm।","d = {L} + {c} × LC = {=L+c*p/n} mm।"],"unit":"mm"}],"concept":["পাঠ = রৈখিক পাঠ + বৃত্তাকার পাঠ × লঘিষ্ঠ গণন।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্ক্রু গজের পিচ 1 mm ও বৃত্তাকার স্কেলে 50 ঘর। রৈখিক পাঠ 2 mm ও বৃত্তাকার পাঠ 25 হলে ব্যাস কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 mm"},{"key":"b","text":"27 mm"},{"key":"c","text":"2.5 mm"},{"key":"d","text":"0.5 mm"}]$j$::jsonb, 'engine:HP1.1.4.t012', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি স্ক্রু গজের পিচ 1 mm ও বৃত্তাকার স্কেলে 50 ঘর। রৈখিক পাঠ 2 mm ও বৃত্তাকার পাঠ 25 হলে ব্যাস কত mm?$j$ and x.source_note = 'engine:HP1.1.4.t012') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$LC = 1/50 mm।
d = 2 + 25 × LC = 2.5 mm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** ÷ n বাকি।
- **ঘ:** রৈখিক পাঠ যোগ করো।

> পাঠ = রৈখিক পাঠ + বৃত্তাকার পাঠ × লঘিষ্ঠ গণন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্ক্রু গজের পিচ 0.5 mm ও বৃত্তাকার স্কেলে 50 ঘর। রৈখিক পাঠ 2 mm ও বৃত্তাকার পাঠ 44 হলে ব্যাস কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.88 mm"},{"key":"b","text":"2.44 mm"},{"key":"c","text":"24 mm"},{"key":"d","text":"0.44 mm"}]$j$::jsonb, 'engine:HP1.1.4.t012', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি স্ক্রু গজের পিচ 0.5 mm ও বৃত্তাকার স্কেলে 50 ঘর। রৈখিক পাঠ 2 mm ও বৃত্তাকার পাঠ 44 হলে ব্যাস কত mm?$j$ and x.source_note = 'engine:HP1.1.4.t012') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$LC = 0.5/50 mm।
d = 2 + 44 × LC = 2.44 mm।

অন্যগুলো কেন নয়:
- **ক:** LC = পিচ ÷ ঘরসংখ্যা।
- **গ:** ÷ n বাকি।
- **ঘ:** রৈখিক পাঠ যোগ করো।

> পাঠ = রৈখিক পাঠ + বৃত্তাকার পাঠ × লঘিষ্ঠ গণন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্ক্রু গজের পিচ 0.5 mm ও বৃত্তাকার স্কেলে 50 ঘর। রৈখিক পাঠ 2 mm ও বৃত্তাকার পাঠ 37 হলে ব্যাস কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.74 mm"},{"key":"b","text":"20.5 mm"},{"key":"c","text":"2.37 mm"},{"key":"d","text":"0.37 mm"}]$j$::jsonb, 'engine:HP1.1.4.t012', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি স্ক্রু গজের পিচ 0.5 mm ও বৃত্তাকার স্কেলে 50 ঘর। রৈখিক পাঠ 2 mm ও বৃত্তাকার পাঠ 37 হলে ব্যাস কত mm?$j$ and x.source_note = 'engine:HP1.1.4.t012') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$LC = 0.5/50 mm।
d = 2 + 37 × LC = 2.37 mm।

অন্যগুলো কেন নয়:
- **ক:** LC = পিচ ÷ ঘরসংখ্যা।
- **খ:** ÷ n বাকি।
- **ঘ:** রৈখিক পাঠ যোগ করো।

> পাঠ = রৈখিক পাঠ + বৃত্তাকার পাঠ × লঘিষ্ঠ গণন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্ক্রু গজের পিচ 1 mm ও বৃত্তাকার স্কেলে 50 ঘর। রৈখিক পাঠ 4 mm ও বৃত্তাকার পাঠ 25 হলে ব্যাস কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4.5 mm"},{"key":"b","text":"0.5 mm"},{"key":"c","text":"29 mm"},{"key":"d","text":"9 mm"}]$j$::jsonb, 'engine:HP1.1.4.t012', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি স্ক্রু গজের পিচ 1 mm ও বৃত্তাকার স্কেলে 50 ঘর। রৈখিক পাঠ 4 mm ও বৃত্তাকার পাঠ 25 হলে ব্যাস কত mm?$j$ and x.source_note = 'engine:HP1.1.4.t012') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$LC = 1/50 mm।
d = 4 + 25 × LC = 4.5 mm।

অন্যগুলো কেন নয়:
- **খ:** রৈখিক পাঠ যোগ করো।
- **গ:** ÷ n বাকি।
- **ঘ:** A common slip value — recheck each step.

> পাঠ = রৈখিক পাঠ + বৃত্তাকার পাঠ × লঘিষ্ঠ গণন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্ক্রু গজের পিচ 0.5 mm ও বৃত্তাকার স্কেলে 50 ঘর। রৈখিক পাঠ 3 mm ও বৃত্তাকার পাঠ 44 হলে ব্যাস কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"25 mm"},{"key":"b","text":"0.44 mm"},{"key":"c","text":"3.88 mm"},{"key":"d","text":"3.44 mm"}]$j$::jsonb, 'engine:HP1.1.4.t012', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি স্ক্রু গজের পিচ 0.5 mm ও বৃত্তাকার স্কেলে 50 ঘর। রৈখিক পাঠ 3 mm ও বৃত্তাকার পাঠ 44 হলে ব্যাস কত mm?$j$ and x.source_note = 'engine:HP1.1.4.t012') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$LC = 0.5/50 mm।
d = 3 + 44 × LC = 3.44 mm।

অন্যগুলো কেন নয়:
- **ক:** ÷ n বাকি।
- **খ:** রৈখিক পাঠ যোগ করো।
- **গ:** LC = পিচ ÷ ঘরসংখ্যা।

> পাঠ = রৈখিক পাঠ + বৃত্তাকার পাঠ × লঘিষ্ঠ গণন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্ক্রু গজের পিচ 1 mm ও বৃত্তাকার স্কেলে 50 ঘর। রৈখিক পাঠ 3 mm ও বৃত্তাকার পাঠ 44 হলে ব্যাস কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3.88 mm"},{"key":"b","text":"47 mm"},{"key":"c","text":"7.76 mm"},{"key":"d","text":"0.88 mm"}]$j$::jsonb, 'engine:HP1.1.4.t012', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি স্ক্রু গজের পিচ 1 mm ও বৃত্তাকার স্কেলে 50 ঘর। রৈখিক পাঠ 3 mm ও বৃত্তাকার পাঠ 44 হলে ব্যাস কত mm?$j$ and x.source_note = 'engine:HP1.1.4.t012') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$LC = 1/50 mm।
d = 3 + 44 × LC = 3.88 mm।

অন্যগুলো কেন নয়:
- **খ:** ÷ n বাকি।
- **গ:** A common slip value — recheck each step.
- **ঘ:** রৈখিক পাঠ যোগ করো।

> পাঠ = রৈখিক পাঠ + বৃত্তাকার পাঠ × লঘিষ্ঠ গণন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্ক্রু গজের পিচ 1 mm ও বৃত্তাকার স্কেলে 100 ঘর। রৈখিক পাঠ 2 mm ও বৃত্তাকার পাঠ 12 হলে ব্যাস কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"14 mm"},{"key":"b","text":"4.24 mm"},{"key":"c","text":"0.12 mm"},{"key":"d","text":"2.12 mm"}]$j$::jsonb, 'engine:HP1.1.4.t012', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি স্ক্রু গজের পিচ 1 mm ও বৃত্তাকার স্কেলে 100 ঘর। রৈখিক পাঠ 2 mm ও বৃত্তাকার পাঠ 12 হলে ব্যাস কত mm?$j$ and x.source_note = 'engine:HP1.1.4.t012') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$LC = 1/100 mm।
d = 2 + 12 × LC = 2.12 mm।

অন্যগুলো কেন নয়:
- **ক:** ÷ n বাকি।
- **খ:** A common slip value — recheck each step.
- **গ:** রৈখিক পাঠ যোগ করো।

> পাঠ = রৈখিক পাঠ + বৃত্তাকার পাঠ × লঘিষ্ঠ গণন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্ক্রু গজের পিচ 1 mm ও বৃত্তাকার স্কেলে 50 ঘর। রৈখিক পাঠ 3 mm ও বৃত্তাকার পাঠ 12 হলে ব্যাস কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3.24 mm"},{"key":"b","text":"15 mm"},{"key":"c","text":"6.48 mm"},{"key":"d","text":"0.24 mm"}]$j$::jsonb, 'engine:HP1.1.4.t012', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি স্ক্রু গজের পিচ 1 mm ও বৃত্তাকার স্কেলে 50 ঘর। রৈখিক পাঠ 3 mm ও বৃত্তাকার পাঠ 12 হলে ব্যাস কত mm?$j$ and x.source_note = 'engine:HP1.1.4.t012') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$LC = 1/50 mm।
d = 3 + 12 × LC = 3.24 mm।

অন্যগুলো কেন নয়:
- **খ:** ÷ n বাকি।
- **গ:** A common slip value — recheck each step.
- **ঘ:** রৈখিক পাঠ যোগ করো।

> পাঠ = রৈখিক পাঠ + বৃত্তাকার পাঠ × লঘিষ্ঠ গণন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্ক্রু গজের পিচ 0.5 mm ও বৃত্তাকার স্কেলে 50 ঘর। রৈখিক পাঠ 4 mm ও বৃত্তাকার পাঠ 37 হলে ব্যাস কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4.74 mm"},{"key":"b","text":"4.37 mm"},{"key":"c","text":"22.5 mm"},{"key":"d","text":"0.37 mm"}]$j$::jsonb, 'engine:HP1.1.4.t012', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি স্ক্রু গজের পিচ 0.5 mm ও বৃত্তাকার স্কেলে 50 ঘর। রৈখিক পাঠ 4 mm ও বৃত্তাকার পাঠ 37 হলে ব্যাস কত mm?$j$ and x.source_note = 'engine:HP1.1.4.t012') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$LC = 0.5/50 mm।
d = 4 + 37 × LC = 4.37 mm।

অন্যগুলো কেন নয়:
- **ক:** LC = পিচ ÷ ঘরসংখ্যা।
- **গ:** ÷ n বাকি।
- **ঘ:** রৈখিক পাঠ যোগ করো।

> পাঠ = রৈখিক পাঠ + বৃত্তাকার পাঠ × লঘিষ্ঠ গণন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্ক্রু গজের পিচ 0.5 mm ও বৃত্তাকার স্কেলে 50 ঘর। রৈখিক পাঠ 3 mm ও বৃত্তাকার পাঠ 25 হলে ব্যাস কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3.25 mm"},{"key":"b","text":"15.5 mm"},{"key":"c","text":"3.5 mm"},{"key":"d","text":"0.25 mm"}]$j$::jsonb, 'engine:HP1.1.4.t012', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি স্ক্রু গজের পিচ 0.5 mm ও বৃত্তাকার স্কেলে 50 ঘর। রৈখিক পাঠ 3 mm ও বৃত্তাকার পাঠ 25 হলে ব্যাস কত mm?$j$ and x.source_note = 'engine:HP1.1.4.t012') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$LC = 0.5/50 mm।
d = 3 + 25 × LC = 3.25 mm।

অন্যগুলো কেন নয়:
- **খ:** ÷ n বাকি।
- **গ:** LC = পিচ ÷ ঘরসংখ্যা।
- **ঘ:** রৈখিক পাঠ যোগ করো।

> পাঠ = রৈখিক পাঠ + বৃত্তাকার পাঠ × লঘিষ্ঠ গণন।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.1.5.t010', pg_temp.tid('phy1', 1, 5), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.1.5.t010","topic":5,"level":2,"vars":{"a":{"set":[1,2,3]},"b":{"set":[1,2]},"c":{"set":[2,3,4]}},"variants":[{"stems":["R = AᵃBᵇ/Cᶜ সম্পর্কে A, B, C পরিমাপের শতকরা ত্রুটি যথাক্রমে 1%, 2%, 1%। এখানে a = {a}, b = {b}, c = {c}। R এর সর্বোচ্চ শতকরা ত্রুটি কত?"],"answer":"a*1 + b*2 + c*1","format":"int","distractors":[{"expr":"a*1 + b*2 - c*1","why":"ত্রুটি সর্বদা যোগ হয়।"},{"expr":"1 + 2 + 1","why":"ঘাত দিয়ে গুণ করো।"},{"expr":"a + b + c","why":"প্রতিটির নিজস্ব শতকরা ত্রুটি।"}],"solution":["ΔR/R = aΔA/A + bΔB/B + cΔC/C।","= {a}×1 + {b}×2 + {c}×1 = {=a+2*b+c}%।"],"unit":"%"}],"concept":["গুণ/ভাগে শতকরা ত্রুটি ঘাতসহ যোগ হয়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$R = AᵃBᵇ/Cᶜ সম্পর্কে A, B, C পরিমাপের শতকরা ত্রুটি যথাক্রমে 1%, 2%, 1%। এখানে a = 3, b = 2, c = 4। R এর সর্বোচ্চ শতকরা ত্রুটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3 %"},{"key":"b","text":"9 %"},{"key":"c","text":"11 %"},{"key":"d","text":"4 %"}]$j$::jsonb, 'engine:HP1.1.5.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$R = AᵃBᵇ/Cᶜ সম্পর্কে A, B, C পরিমাপের শতকরা ত্রুটি যথাক্রমে 1%, 2%, 1%। এখানে a = 3, b = 2, c = 4। R এর সর্বোচ্চ শতকরা ত্রুটি কত?$j$ and x.source_note = 'engine:HP1.1.5.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ΔR/R = aΔA/A + bΔB/B + cΔC/C।
= 3×1 + 2×2 + 4×1 = 11%।

অন্যগুলো কেন নয়:
- **ক:** ত্রুটি সর্বদা যোগ হয়।
- **খ:** প্রতিটির নিজস্ব শতকরা ত্রুটি।
- **ঘ:** ঘাত দিয়ে গুণ করো।

> গুণ/ভাগে শতকরা ত্রুটি ঘাতসহ যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$R = AᵃBᵇ/Cᶜ সম্পর্কে A, B, C পরিমাপের শতকরা ত্রুটি যথাক্রমে 1%, 2%, 1%। এখানে a = 3, b = 1, c = 2। R এর সর্বোচ্চ শতকরা ত্রুটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 %"},{"key":"b","text":"7 %"},{"key":"c","text":"6 %"},{"key":"d","text":"3 %"}]$j$::jsonb, 'engine:HP1.1.5.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$R = AᵃBᵇ/Cᶜ সম্পর্কে A, B, C পরিমাপের শতকরা ত্রুটি যথাক্রমে 1%, 2%, 1%। এখানে a = 3, b = 1, c = 2। R এর সর্বোচ্চ শতকরা ত্রুটি কত?$j$ and x.source_note = 'engine:HP1.1.5.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ΔR/R = aΔA/A + bΔB/B + cΔC/C।
= 3×1 + 1×2 + 2×1 = 7%।

অন্যগুলো কেন নয়:
- **ক:** ঘাত দিয়ে গুণ করো।
- **গ:** প্রতিটির নিজস্ব শতকরা ত্রুটি।
- **ঘ:** ত্রুটি সর্বদা যোগ হয়।

> গুণ/ভাগে শতকরা ত্রুটি ঘাতসহ যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$R = AᵃBᵇ/Cᶜ সম্পর্কে A, B, C পরিমাপের শতকরা ত্রুটি যথাক্রমে 1%, 2%, 1%। এখানে a = 2, b = 2, c = 2। R এর সর্বোচ্চ শতকরা ত্রুটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16 %"},{"key":"b","text":"6 %"},{"key":"c","text":"4 %"},{"key":"d","text":"8 %"}]$j$::jsonb, 'engine:HP1.1.5.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$R = AᵃBᵇ/Cᶜ সম্পর্কে A, B, C পরিমাপের শতকরা ত্রুটি যথাক্রমে 1%, 2%, 1%। এখানে a = 2, b = 2, c = 2। R এর সর্বোচ্চ শতকরা ত্রুটি কত?$j$ and x.source_note = 'engine:HP1.1.5.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ΔR/R = aΔA/A + bΔB/B + cΔC/C।
= 2×1 + 2×2 + 2×1 = 8%।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** প্রতিটির নিজস্ব শতকরা ত্রুটি।
- **গ:** ত্রুটি সর্বদা যোগ হয়।

> গুণ/ভাগে শতকরা ত্রুটি ঘাতসহ যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$R = AᵃBᵇ/Cᶜ সম্পর্কে A, B, C পরিমাপের শতকরা ত্রুটি যথাক্রমে 1%, 2%, 1%। এখানে a = 2, b = 1, c = 3। R এর সর্বোচ্চ শতকরা ত্রুটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6 %"},{"key":"b","text":"1 %"},{"key":"c","text":"4 %"},{"key":"d","text":"7 %"}]$j$::jsonb, 'engine:HP1.1.5.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$R = AᵃBᵇ/Cᶜ সম্পর্কে A, B, C পরিমাপের শতকরা ত্রুটি যথাক্রমে 1%, 2%, 1%। এখানে a = 2, b = 1, c = 3। R এর সর্বোচ্চ শতকরা ত্রুটি কত?$j$ and x.source_note = 'engine:HP1.1.5.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ΔR/R = aΔA/A + bΔB/B + cΔC/C।
= 2×1 + 1×2 + 3×1 = 7%।

অন্যগুলো কেন নয়:
- **ক:** প্রতিটির নিজস্ব শতকরা ত্রুটি।
- **খ:** ত্রুটি সর্বদা যোগ হয়।
- **গ:** ঘাত দিয়ে গুণ করো।

> গুণ/ভাগে শতকরা ত্রুটি ঘাতসহ যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$R = AᵃBᵇ/Cᶜ সম্পর্কে A, B, C পরিমাপের শতকরা ত্রুটি যথাক্রমে 1%, 2%, 1%। এখানে a = 2, b = 1, c = 4। R এর সর্বোচ্চ শতকরা ত্রুটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0 %"},{"key":"b","text":"8 %"},{"key":"c","text":"4 %"},{"key":"d","text":"7 %"}]$j$::jsonb, 'engine:HP1.1.5.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$R = AᵃBᵇ/Cᶜ সম্পর্কে A, B, C পরিমাপের শতকরা ত্রুটি যথাক্রমে 1%, 2%, 1%। এখানে a = 2, b = 1, c = 4। R এর সর্বোচ্চ শতকরা ত্রুটি কত?$j$ and x.source_note = 'engine:HP1.1.5.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ΔR/R = aΔA/A + bΔB/B + cΔC/C।
= 2×1 + 1×2 + 4×1 = 8%।

অন্যগুলো কেন নয়:
- **ক:** ত্রুটি সর্বদা যোগ হয়।
- **গ:** ঘাত দিয়ে গুণ করো।
- **ঘ:** প্রতিটির নিজস্ব শতকরা ত্রুটি।

> গুণ/ভাগে শতকরা ত্রুটি ঘাতসহ যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$R = AᵃBᵇ/Cᶜ সম্পর্কে A, B, C পরিমাপের শতকরা ত্রুটি যথাক্রমে 1%, 2%, 1%। এখানে a = 3, b = 1, c = 2। R এর সর্বোচ্চ শতকরা ত্রুটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3 %"},{"key":"b","text":"7 %"},{"key":"c","text":"4 %"},{"key":"d","text":"6 %"}]$j$::jsonb, 'engine:HP1.1.5.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$R = AᵃBᵇ/Cᶜ সম্পর্কে A, B, C পরিমাপের শতকরা ত্রুটি যথাক্রমে 1%, 2%, 1%। এখানে a = 3, b = 1, c = 2। R এর সর্বোচ্চ শতকরা ত্রুটি কত?$j$ and x.source_note = 'engine:HP1.1.5.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ΔR/R = aΔA/A + bΔB/B + cΔC/C।
= 3×1 + 1×2 + 2×1 = 7%।

অন্যগুলো কেন নয়:
- **ক:** ত্রুটি সর্বদা যোগ হয়।
- **গ:** ঘাত দিয়ে গুণ করো।
- **ঘ:** প্রতিটির নিজস্ব শতকরা ত্রুটি।

> গুণ/ভাগে শতকরা ত্রুটি ঘাতসহ যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$R = AᵃBᵇ/Cᶜ সম্পর্কে A, B, C পরিমাপের শতকরা ত্রুটি যথাক্রমে 1%, 2%, 1%। এখানে a = 2, b = 2, c = 4। R এর সর্বোচ্চ শতকরা ত্রুটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8 %"},{"key":"b","text":"10 %"},{"key":"c","text":"2 %"},{"key":"d","text":"4 %"}]$j$::jsonb, 'engine:HP1.1.5.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$R = AᵃBᵇ/Cᶜ সম্পর্কে A, B, C পরিমাপের শতকরা ত্রুটি যথাক্রমে 1%, 2%, 1%। এখানে a = 2, b = 2, c = 4। R এর সর্বোচ্চ শতকরা ত্রুটি কত?$j$ and x.source_note = 'engine:HP1.1.5.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ΔR/R = aΔA/A + bΔB/B + cΔC/C।
= 2×1 + 2×2 + 4×1 = 10%।

অন্যগুলো কেন নয়:
- **ক:** প্রতিটির নিজস্ব শতকরা ত্রুটি।
- **গ:** ত্রুটি সর্বদা যোগ হয়।
- **ঘ:** ঘাত দিয়ে গুণ করো।

> গুণ/ভাগে শতকরা ত্রুটি ঘাতসহ যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$R = AᵃBᵇ/Cᶜ সম্পর্কে A, B, C পরিমাপের শতকরা ত্রুটি যথাক্রমে 1%, 2%, 1%। এখানে a = 3, b = 2, c = 4। R এর সর্বোচ্চ শতকরা ত্রুটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"11 %"},{"key":"b","text":"9 %"},{"key":"c","text":"4 %"},{"key":"d","text":"3 %"}]$j$::jsonb, 'engine:HP1.1.5.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$R = AᵃBᵇ/Cᶜ সম্পর্কে A, B, C পরিমাপের শতকরা ত্রুটি যথাক্রমে 1%, 2%, 1%। এখানে a = 3, b = 2, c = 4। R এর সর্বোচ্চ শতকরা ত্রুটি কত?$j$ and x.source_note = 'engine:HP1.1.5.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ΔR/R = aΔA/A + bΔB/B + cΔC/C।
= 3×1 + 2×2 + 4×1 = 11%।

অন্যগুলো কেন নয়:
- **খ:** প্রতিটির নিজস্ব শতকরা ত্রুটি।
- **গ:** ঘাত দিয়ে গুণ করো।
- **ঘ:** ত্রুটি সর্বদা যোগ হয়।

> গুণ/ভাগে শতকরা ত্রুটি ঘাতসহ যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$R = AᵃBᵇ/Cᶜ সম্পর্কে A, B, C পরিমাপের শতকরা ত্রুটি যথাক্রমে 1%, 2%, 1%। এখানে a = 3, b = 2, c = 2। R এর সর্বোচ্চ শতকরা ত্রুটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 %"},{"key":"b","text":"5 %"},{"key":"c","text":"7 %"},{"key":"d","text":"9 %"}]$j$::jsonb, 'engine:HP1.1.5.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$R = AᵃBᵇ/Cᶜ সম্পর্কে A, B, C পরিমাপের শতকরা ত্রুটি যথাক্রমে 1%, 2%, 1%। এখানে a = 3, b = 2, c = 2। R এর সর্বোচ্চ শতকরা ত্রুটি কত?$j$ and x.source_note = 'engine:HP1.1.5.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ΔR/R = aΔA/A + bΔB/B + cΔC/C।
= 3×1 + 2×2 + 2×1 = 9%।

অন্যগুলো কেন নয়:
- **ক:** ঘাত দিয়ে গুণ করো।
- **খ:** ত্রুটি সর্বদা যোগ হয়।
- **গ:** প্রতিটির নিজস্ব শতকরা ত্রুটি।

> গুণ/ভাগে শতকরা ত্রুটি ঘাতসহ যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$R = AᵃBᵇ/Cᶜ সম্পর্কে A, B, C পরিমাপের শতকরা ত্রুটি যথাক্রমে 1%, 2%, 1%। এখানে a = 1, b = 2, c = 3। R এর সর্বোচ্চ শতকরা ত্রুটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8 %"},{"key":"b","text":"6 %"},{"key":"c","text":"2 %"},{"key":"d","text":"4 %"}]$j$::jsonb, 'engine:HP1.1.5.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$R = AᵃBᵇ/Cᶜ সম্পর্কে A, B, C পরিমাপের শতকরা ত্রুটি যথাক্রমে 1%, 2%, 1%। এখানে a = 1, b = 2, c = 3। R এর সর্বোচ্চ শতকরা ত্রুটি কত?$j$ and x.source_note = 'engine:HP1.1.5.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ΔR/R = aΔA/A + bΔB/B + cΔC/C।
= 1×1 + 2×2 + 3×1 = 8%।

অন্যগুলো কেন নয়:
- **খ:** প্রতিটির নিজস্ব শতকরা ত্রুটি।
- **গ:** ত্রুটি সর্বদা যোগ হয়।
- **ঘ:** ঘাত দিয়ে গুণ করো।

> গুণ/ভাগে শতকরা ত্রুটি ঘাতসহ যোগ হয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.1.2.q010', pg_temp.tid('phy1', 1, 2), 'theory', 1, 'board', 'bn', $j${"kind":"theory","id":"HP1.1.2.q010","topic":2,"level":1,"stems":["নিচের কোনটি মৌলিক রাশি?"],"options":["তড়িৎ প্রবাহ","তড়িৎ আধান","বল","চাপ"],"answer":0,"why_wrong":{"1":"আধান = প্রবাহ × সময় (লব্ধ)।","2":"বল = ভর × ত্বরণ।","3":"চাপ = বল/ক্ষেত্রফল।"},"explanation":["SI-তে ৭টি মৌলিক রাশি: দৈর্ঘ্য, ভর, সময়, তাপমাত্রা, তড়িৎ প্রবাহ, দীপন তীব্রতা, পদার্থের পরিমাণ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোনটি মৌলিক রাশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"তড়িৎ আধান"},{"key":"b","text":"বল"},{"key":"c","text":"তড়িৎ প্রবাহ"},{"key":"d","text":"চাপ"}]$j$::jsonb, 'engine:HP1.1.2.q010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 2) and not exists (select 1 from questions x where x.body = $j$নিচের কোনটি মৌলিক রাশি?$j$ and x.source_note = 'engine:HP1.1.2.q010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$SI-তে ৭টি মৌলিক রাশি: দৈর্ঘ্য, ভর, সময়, তাপমাত্রা, তড়িৎ প্রবাহ, দীপন তীব্রতা, পদার্থের পরিমাণ।

অন্যগুলো কেন নয়:
- **ক:** আধান = প্রবাহ × সময় (লব্ধ)।
- **খ:** বল = ভর × ত্বরণ।
- **ঘ:** চাপ = বল/ক্ষেত্রফল।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.1.3.q010', pg_temp.tid('phy1', 1, 3), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"HP1.1.3.q010","topic":3,"level":2,"stems":["নিচের কোন জোড়ার মাত্রা একই?"],"options":["কাজ ও টর্ক","বল ও ভরবেগ","চাপ ও বল","ক্ষমতা ও শক্তি"],"answer":0,"why_wrong":{"1":"ভরবেগ = MLT⁻¹, বল = MLT⁻²।","2":"চাপ = ML⁻¹T⁻²।","3":"ক্ষমতা = ML²T⁻³।"},"explanation":["কাজ ও টর্ক উভয়ই ML²T⁻²।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোন জোড়ার মাত্রা একই?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"চাপ ও বল"},{"key":"b","text":"কাজ ও টর্ক"},{"key":"c","text":"ক্ষমতা ও শক্তি"},{"key":"d","text":"বল ও ভরবেগ"}]$j$::jsonb, 'engine:HP1.1.3.q010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 3) and not exists (select 1 from questions x where x.body = $j$নিচের কোন জোড়ার মাত্রা একই?$j$ and x.source_note = 'engine:HP1.1.3.q010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$কাজ ও টর্ক উভয়ই ML²T⁻²।

অন্যগুলো কেন নয়:
- **ক:** চাপ = ML⁻¹T⁻²।
- **গ:** ক্ষমতা = ML²T⁻³।
- **ঘ:** ভরবেগ = MLT⁻¹, বল = MLT⁻²।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.1.5.p010', pg_temp.tid('phy1', 1, 5), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HP1.1.5.p010","topic":5,"level":2,"stems":{"pick_true":["তাৎপর্যপূর্ণ অঙ্ক সম্পর্কে কোনটি সঠিক?"],"pick_false":["তাৎপর্যপূর্ণ অঙ্ক সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"0.00450 এ তাৎপর্যপূর্ণ অঙ্ক 3টি।","why":"শুরুর শূন্য গণ্য নয়, শেষের শূন্য গণ্য।"},{"text":"2.050 এ তাৎপর্যপূর্ণ অঙ্ক 4টি।","why":"মাঝের ও দশমিকের পরের শেষ শূন্য গণ্য।"},{"text":"গুণফলে তাৎপর্যপূর্ণ অঙ্ক সবচেয়ে কম অঙ্কবিশিষ্ট রাশির সমান রাখা হয়।","why":"নিয়ম।"},{"text":"6.02×10²³ এ তাৎপর্যপূর্ণ অঙ্ক 3টি।","why":"ঘাত গণ্য নয়।"}],"false":[{"text":"0.0045 এ তাৎপর্যপূর্ণ অঙ্ক 5টি।","why":"মাত্র 2টি।"},{"text":"শুরুর শূন্যগুলো তাৎপর্যপূর্ণ।","why":"শুধু দশমিকের অবস্থান বোঝায়।"},{"text":"যোগফলে সবচেয়ে বেশি দশমিক স্থান রাখা হয়।","why":"সবচেয়ে কম দশমিক স্থান।"},{"text":"100.0 এ তাৎপর্যপূর্ণ অঙ্ক 1টি।","why":"4টি।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তাৎপর্যপূর্ণ অঙ্ক সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"গুণফলে তাৎপর্যপূর্ণ অঙ্ক সবচেয়ে কম অঙ্কবিশিষ্ট রাশির সমান রাখা হয়।"},{"key":"b","text":"যোগফলে সবচেয়ে বেশি দশমিক স্থান রাখা হয়।"},{"key":"c","text":"2.050 এ তাৎপর্যপূর্ণ অঙ্ক 4টি।"},{"key":"d","text":"0.00450 এ তাৎপর্যপূর্ণ অঙ্ক 3টি।"}]$j$::jsonb, 'engine:HP1.1.5.p010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$তাৎপর্যপূর্ণ অঙ্ক সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.1.5.p010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: সবচেয়ে কম দশমিক স্থান।

অন্যগুলো কেন নয়:
- **ক:** True: নিয়ম।
- **গ:** True: মাঝের ও দশমিকের পরের শেষ শূন্য গণ্য।
- **ঘ:** True: শুরুর শূন্য গণ্য নয়, শেষের শূন্য গণ্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তাৎপর্যপূর্ণ অঙ্ক সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"গুণফলে তাৎপর্যপূর্ণ অঙ্ক সবচেয়ে কম অঙ্কবিশিষ্ট রাশির সমান রাখা হয়।"},{"key":"b","text":"শুরুর শূন্যগুলো তাৎপর্যপূর্ণ।"},{"key":"c","text":"0.0045 এ তাৎপর্যপূর্ণ অঙ্ক 5টি।"},{"key":"d","text":"যোগফলে সবচেয়ে বেশি দশমিক স্থান রাখা হয়।"}]$j$::jsonb, 'engine:HP1.1.5.p010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$তাৎপর্যপূর্ণ অঙ্ক সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.1.5.p010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: নিয়ম।

অন্যগুলো কেন নয়:
- **খ:** False: শুধু দশমিকের অবস্থান বোঝায়।
- **গ:** False: মাত্র 2টি।
- **ঘ:** False: সবচেয়ে কম দশমিক স্থান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তাৎপর্যপূর্ণ অঙ্ক সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100.0 এ তাৎপর্যপূর্ণ অঙ্ক 1টি।"},{"key":"b","text":"শুরুর শূন্যগুলো তাৎপর্যপূর্ণ।"},{"key":"c","text":"2.050 এ তাৎপর্যপূর্ণ অঙ্ক 4টি।"},{"key":"d","text":"0.0045 এ তাৎপর্যপূর্ণ অঙ্ক 5টি।"}]$j$::jsonb, 'engine:HP1.1.5.p010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$তাৎপর্যপূর্ণ অঙ্ক সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.1.5.p010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: মাঝের ও দশমিকের পরের শেষ শূন্য গণ্য।

অন্যগুলো কেন নয়:
- **ক:** False: 4টি।
- **খ:** False: শুধু দশমিকের অবস্থান বোঝায়।
- **ঘ:** False: মাত্র 2টি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তাৎপর্যপূর্ণ অঙ্ক সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"শুরুর শূন্যগুলো তাৎপর্যপূর্ণ।"},{"key":"b","text":"100.0 এ তাৎপর্যপূর্ণ অঙ্ক 1টি।"},{"key":"c","text":"0.0045 এ তাৎপর্যপূর্ণ অঙ্ক 5টি।"},{"key":"d","text":"6.02×10²³ এ তাৎপর্যপূর্ণ অঙ্ক 3টি।"}]$j$::jsonb, 'engine:HP1.1.5.p010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$তাৎপর্যপূর্ণ অঙ্ক সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.1.5.p010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: ঘাত গণ্য নয়।

অন্যগুলো কেন নয়:
- **ক:** False: শুধু দশমিকের অবস্থান বোঝায়।
- **খ:** False: 4টি।
- **গ:** False: মাত্র 2টি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তাৎপর্যপূর্ণ অঙ্ক সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100.0 এ তাৎপর্যপূর্ণ অঙ্ক 1টি।"},{"key":"b","text":"গুণফলে তাৎপর্যপূর্ণ অঙ্ক সবচেয়ে কম অঙ্কবিশিষ্ট রাশির সমান রাখা হয়।"},{"key":"c","text":"শুরুর শূন্যগুলো তাৎপর্যপূর্ণ।"},{"key":"d","text":"যোগফলে সবচেয়ে বেশি দশমিক স্থান রাখা হয়।"}]$j$::jsonb, 'engine:HP1.1.5.p010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$তাৎপর্যপূর্ণ অঙ্ক সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.1.5.p010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: নিয়ম।

অন্যগুলো কেন নয়:
- **ক:** False: 4টি।
- **গ:** False: শুধু দশমিকের অবস্থান বোঝায়।
- **ঘ:** False: সবচেয়ে কম দশমিক স্থান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তাৎপর্যপূর্ণ অঙ্ক সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.00450 এ তাৎপর্যপূর্ণ অঙ্ক 3টি।"},{"key":"b","text":"গুণফলে তাৎপর্যপূর্ণ অঙ্ক সবচেয়ে কম অঙ্কবিশিষ্ট রাশির সমান রাখা হয়।"},{"key":"c","text":"2.050 এ তাৎপর্যপূর্ণ অঙ্ক 4টি।"},{"key":"d","text":"0.0045 এ তাৎপর্যপূর্ণ অঙ্ক 5টি।"}]$j$::jsonb, 'engine:HP1.1.5.p010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$তাৎপর্যপূর্ণ অঙ্ক সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.1.5.p010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: মাত্র 2টি।

অন্যগুলো কেন নয়:
- **ক:** True: শুরুর শূন্য গণ্য নয়, শেষের শূন্য গণ্য।
- **খ:** True: নিয়ম।
- **গ:** True: মাঝের ও দশমিকের পরের শেষ শূন্য গণ্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তাৎপর্যপূর্ণ অঙ্ক সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100.0 এ তাৎপর্যপূর্ণ অঙ্ক 1টি।"},{"key":"b","text":"গুণফলে তাৎপর্যপূর্ণ অঙ্ক সবচেয়ে কম অঙ্কবিশিষ্ট রাশির সমান রাখা হয়।"},{"key":"c","text":"6.02×10²³ এ তাৎপর্যপূর্ণ অঙ্ক 3টি।"},{"key":"d","text":"2.050 এ তাৎপর্যপূর্ণ অঙ্ক 4টি।"}]$j$::jsonb, 'engine:HP1.1.5.p010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$তাৎপর্যপূর্ণ অঙ্ক সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.1.5.p010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: 4টি।

অন্যগুলো কেন নয়:
- **খ:** True: নিয়ম।
- **গ:** True: ঘাত গণ্য নয়।
- **ঘ:** True: মাঝের ও দশমিকের পরের শেষ শূন্য গণ্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তাৎপর্যপূর্ণ অঙ্ক সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100.0 এ তাৎপর্যপূর্ণ অঙ্ক 1টি।"},{"key":"b","text":"6.02×10²³ এ তাৎপর্যপূর্ণ অঙ্ক 3টি।"},{"key":"c","text":"গুণফলে তাৎপর্যপূর্ণ অঙ্ক সবচেয়ে কম অঙ্কবিশিষ্ট রাশির সমান রাখা হয়।"},{"key":"d","text":"2.050 এ তাৎপর্যপূর্ণ অঙ্ক 4টি।"}]$j$::jsonb, 'engine:HP1.1.5.p010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$তাৎপর্যপূর্ণ অঙ্ক সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.1.5.p010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: 4টি।

অন্যগুলো কেন নয়:
- **খ:** True: ঘাত গণ্য নয়।
- **গ:** True: নিয়ম।
- **ঘ:** True: মাঝের ও দশমিকের পরের শেষ শূন্য গণ্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তাৎপর্যপূর্ণ অঙ্ক সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.0045 এ তাৎপর্যপূর্ণ অঙ্ক 5টি।"},{"key":"b","text":"6.02×10²³ এ তাৎপর্যপূর্ণ অঙ্ক 3টি।"},{"key":"c","text":"শুরুর শূন্যগুলো তাৎপর্যপূর্ণ।"},{"key":"d","text":"যোগফলে সবচেয়ে বেশি দশমিক স্থান রাখা হয়।"}]$j$::jsonb, 'engine:HP1.1.5.p010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$তাৎপর্যপূর্ণ অঙ্ক সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.1.5.p010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: ঘাত গণ্য নয়।

অন্যগুলো কেন নয়:
- **ক:** False: মাত্র 2টি।
- **গ:** False: শুধু দশমিকের অবস্থান বোঝায়।
- **ঘ:** False: সবচেয়ে কম দশমিক স্থান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তাৎপর্যপূর্ণ অঙ্ক সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.00450 এ তাৎপর্যপূর্ণ অঙ্ক 3টি।"},{"key":"b","text":"2.050 এ তাৎপর্যপূর্ণ অঙ্ক 4টি।"},{"key":"c","text":"গুণফলে তাৎপর্যপূর্ণ অঙ্ক সবচেয়ে কম অঙ্কবিশিষ্ট রাশির সমান রাখা হয়।"},{"key":"d","text":"শুরুর শূন্যগুলো তাৎপর্যপূর্ণ।"}]$j$::jsonb, 'engine:HP1.1.5.p010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$তাৎপর্যপূর্ণ অঙ্ক সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.1.5.p010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: শুধু দশমিকের অবস্থান বোঝায়।

অন্যগুলো কেন নয়:
- **ক:** True: শুরুর শূন্য গণ্য নয়, শেষের শূন্য গণ্য।
- **খ:** True: মাঝের ও দশমিকের পরের শেষ শূন্য গণ্য।
- **গ:** True: নিয়ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তাৎপর্যপূর্ণ অঙ্ক সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"গুণফলে তাৎপর্যপূর্ণ অঙ্ক সবচেয়ে কম অঙ্কবিশিষ্ট রাশির সমান রাখা হয়।"},{"key":"b","text":"0.0045 এ তাৎপর্যপূর্ণ অঙ্ক 5টি।"},{"key":"c","text":"0.00450 এ তাৎপর্যপূর্ণ অঙ্ক 3টি।"},{"key":"d","text":"6.02×10²³ এ তাৎপর্যপূর্ণ অঙ্ক 3টি।"}]$j$::jsonb, 'engine:HP1.1.5.p010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$তাৎপর্যপূর্ণ অঙ্ক সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.1.5.p010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: মাত্র 2টি।

অন্যগুলো কেন নয়:
- **ক:** True: নিয়ম।
- **গ:** True: শুরুর শূন্য গণ্য নয়, শেষের শূন্য গণ্য।
- **ঘ:** True: ঘাত গণ্য নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তাৎপর্যপূর্ণ অঙ্ক সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100.0 এ তাৎপর্যপূর্ণ অঙ্ক 1টি।"},{"key":"b","text":"গুণফলে তাৎপর্যপূর্ণ অঙ্ক সবচেয়ে কম অঙ্কবিশিষ্ট রাশির সমান রাখা হয়।"},{"key":"c","text":"শুরুর শূন্যগুলো তাৎপর্যপূর্ণ।"},{"key":"d","text":"0.0045 এ তাৎপর্যপূর্ণ অঙ্ক 5টি।"}]$j$::jsonb, 'engine:HP1.1.5.p010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$তাৎপর্যপূর্ণ অঙ্ক সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.1.5.p010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: নিয়ম।

অন্যগুলো কেন নয়:
- **ক:** False: 4টি।
- **গ:** False: শুধু দশমিকের অবস্থান বোঝায়।
- **ঘ:** False: মাত্র 2টি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তাৎপর্যপূর্ণ অঙ্ক সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"শুরুর শূন্যগুলো তাৎপর্যপূর্ণ।"},{"key":"b","text":"গুণফলে তাৎপর্যপূর্ণ অঙ্ক সবচেয়ে কম অঙ্কবিশিষ্ট রাশির সমান রাখা হয়।"},{"key":"c","text":"0.00450 এ তাৎপর্যপূর্ণ অঙ্ক 3টি।"},{"key":"d","text":"6.02×10²³ এ তাৎপর্যপূর্ণ অঙ্ক 3টি।"}]$j$::jsonb, 'engine:HP1.1.5.p010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$তাৎপর্যপূর্ণ অঙ্ক সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.1.5.p010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: শুধু দশমিকের অবস্থান বোঝায়।

অন্যগুলো কেন নয়:
- **খ:** True: নিয়ম।
- **গ:** True: শুরুর শূন্য গণ্য নয়, শেষের শূন্য গণ্য।
- **ঘ:** True: ঘাত গণ্য নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তাৎপর্যপূর্ণ অঙ্ক সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.00450 এ তাৎপর্যপূর্ণ অঙ্ক 3টি।"},{"key":"b","text":"0.0045 এ তাৎপর্যপূর্ণ অঙ্ক 5টি।"},{"key":"c","text":"শুরুর শূন্যগুলো তাৎপর্যপূর্ণ।"},{"key":"d","text":"100.0 এ তাৎপর্যপূর্ণ অঙ্ক 1টি।"}]$j$::jsonb, 'engine:HP1.1.5.p010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$তাৎপর্যপূর্ণ অঙ্ক সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.1.5.p010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: শুরুর শূন্য গণ্য নয়, শেষের শূন্য গণ্য।

অন্যগুলো কেন নয়:
- **খ:** False: মাত্র 2টি।
- **গ:** False: শুধু দশমিকের অবস্থান বোঝায়।
- **ঘ:** False: 4টি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তাৎপর্যপূর্ণ অঙ্ক সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"শুরুর শূন্যগুলো তাৎপর্যপূর্ণ।"},{"key":"b","text":"0.00450 এ তাৎপর্যপূর্ণ অঙ্ক 3টি।"},{"key":"c","text":"2.050 এ তাৎপর্যপূর্ণ অঙ্ক 4টি।"},{"key":"d","text":"6.02×10²³ এ তাৎপর্যপূর্ণ অঙ্ক 3টি।"}]$j$::jsonb, 'engine:HP1.1.5.p010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$তাৎপর্যপূর্ণ অঙ্ক সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.1.5.p010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: শুধু দশমিকের অবস্থান বোঝায়।

অন্যগুলো কেন নয়:
- **খ:** True: শুরুর শূন্য গণ্য নয়, শেষের শূন্য গণ্য।
- **গ:** True: মাঝের ও দশমিকের পরের শেষ শূন্য গণ্য।
- **ঘ:** True: ঘাত গণ্য নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তাৎপর্যপূর্ণ অঙ্ক সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"গুণফলে তাৎপর্যপূর্ণ অঙ্ক সবচেয়ে কম অঙ্কবিশিষ্ট রাশির সমান রাখা হয়।"},{"key":"b","text":"2.050 এ তাৎপর্যপূর্ণ অঙ্ক 4টি।"},{"key":"c","text":"6.02×10²³ এ তাৎপর্যপূর্ণ অঙ্ক 3টি।"},{"key":"d","text":"যোগফলে সবচেয়ে বেশি দশমিক স্থান রাখা হয়।"}]$j$::jsonb, 'engine:HP1.1.5.p010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$তাৎপর্যপূর্ণ অঙ্ক সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.1.5.p010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: সবচেয়ে কম দশমিক স্থান।

অন্যগুলো কেন নয়:
- **ক:** True: নিয়ম।
- **খ:** True: মাঝের ও দশমিকের পরের শেষ শূন্য গণ্য।
- **গ:** True: ঘাত গণ্য নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তাৎপর্যপূর্ণ অঙ্ক সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"যোগফলে সবচেয়ে বেশি দশমিক স্থান রাখা হয়।"},{"key":"b","text":"100.0 এ তাৎপর্যপূর্ণ অঙ্ক 1টি।"},{"key":"c","text":"0.00450 এ তাৎপর্যপূর্ণ অঙ্ক 3টি।"},{"key":"d","text":"শুরুর শূন্যগুলো তাৎপর্যপূর্ণ।"}]$j$::jsonb, 'engine:HP1.1.5.p010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$তাৎপর্যপূর্ণ অঙ্ক সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.1.5.p010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: শুরুর শূন্য গণ্য নয়, শেষের শূন্য গণ্য।

অন্যগুলো কেন নয়:
- **ক:** False: সবচেয়ে কম দশমিক স্থান।
- **খ:** False: 4টি।
- **ঘ:** False: শুধু দশমিকের অবস্থান বোঝায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তাৎপর্যপূর্ণ অঙ্ক সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"গুণফলে তাৎপর্যপূর্ণ অঙ্ক সবচেয়ে কম অঙ্কবিশিষ্ট রাশির সমান রাখা হয়।"},{"key":"b","text":"শুরুর শূন্যগুলো তাৎপর্যপূর্ণ।"},{"key":"c","text":"2.050 এ তাৎপর্যপূর্ণ অঙ্ক 4টি।"},{"key":"d","text":"6.02×10²³ এ তাৎপর্যপূর্ণ অঙ্ক 3টি।"}]$j$::jsonb, 'engine:HP1.1.5.p010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$তাৎপর্যপূর্ণ অঙ্ক সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.1.5.p010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: শুধু দশমিকের অবস্থান বোঝায়।

অন্যগুলো কেন নয়:
- **ক:** True: নিয়ম।
- **গ:** True: মাঝের ও দশমিকের পরের শেষ শূন্য গণ্য।
- **ঘ:** True: ঘাত গণ্য নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তাৎপর্যপূর্ণ অঙ্ক সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.0045 এ তাৎপর্যপূর্ণ অঙ্ক 5টি।"},{"key":"b","text":"গুণফলে তাৎপর্যপূর্ণ অঙ্ক সবচেয়ে কম অঙ্কবিশিষ্ট রাশির সমান রাখা হয়।"},{"key":"c","text":"যোগফলে সবচেয়ে বেশি দশমিক স্থান রাখা হয়।"},{"key":"d","text":"শুরুর শূন্যগুলো তাৎপর্যপূর্ণ।"}]$j$::jsonb, 'engine:HP1.1.5.p010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$তাৎপর্যপূর্ণ অঙ্ক সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.1.5.p010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: নিয়ম।

অন্যগুলো কেন নয়:
- **ক:** False: মাত্র 2টি।
- **গ:** False: সবচেয়ে কম দশমিক স্থান।
- **ঘ:** False: শুধু দশমিকের অবস্থান বোঝায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তাৎপর্যপূর্ণ অঙ্ক সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"গুণফলে তাৎপর্যপূর্ণ অঙ্ক সবচেয়ে কম অঙ্কবিশিষ্ট রাশির সমান রাখা হয়।"},{"key":"b","text":"100.0 এ তাৎপর্যপূর্ণ অঙ্ক 1টি।"},{"key":"c","text":"শুরুর শূন্যগুলো তাৎপর্যপূর্ণ।"},{"key":"d","text":"0.0045 এ তাৎপর্যপূর্ণ অঙ্ক 5টি।"}]$j$::jsonb, 'engine:HP1.1.5.p010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$তাৎপর্যপূর্ণ অঙ্ক সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.1.5.p010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: নিয়ম।

অন্যগুলো কেন নয়:
- **খ:** False: 4টি।
- **গ:** False: শুধু দশমিকের অবস্থান বোঝায়।
- **ঘ:** False: মাত্র 2টি।$j$ from q;
-- next chapter

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.6.2.t010', pg_temp.tid('phy1', 6, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.6.2.t010","topic":2,"level":2,"vars":{"k":{"set":[2,3,4,5]}},"variants":[{"stems":["ভূপৃষ্ঠ থেকে কত উচ্চতায় g এর মান ভূপৃষ্ঠের 1/{=k*k} অংশ হবে? (R = পৃথিবীর ব্যাসার্ধ)"],"answer":"k - 1","format":"int","distractors":[{"expr":"k","why":"R+h = kR → h = (k−1)R।"},{"expr":"k*k - 1","why":"g ∝ 1/r², তাই r = kR।"},{"expr":"k + 1","why":"বিয়োগ হবে।"}],"solution":["g' = g R²/(R+h)² = g/{=k*k} → R + h = {k}R।","h = {=k-1}R।"],"unit":"R"}],"concept":["g ∝ 1/(R+h)²।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে কত উচ্চতায় g এর মান ভূপৃষ্ঠের 1/9 অংশ হবে? (R = পৃথিবীর ব্যাসার্ধ)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8 R"},{"key":"b","text":"4 R"},{"key":"c","text":"2 R"},{"key":"d","text":"3 R"}]$j$::jsonb, 'engine:HP1.6.2.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে কত উচ্চতায় g এর মান ভূপৃষ্ঠের 1/9 অংশ হবে? (R = পৃথিবীর ব্যাসার্ধ)$j$ and x.source_note = 'engine:HP1.6.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$g' = g R²/(R+h)² = g/9 → R + h = 3R।
h = 2R।

অন্যগুলো কেন নয়:
- **ক:** g ∝ 1/r², তাই r = kR।
- **খ:** বিয়োগ হবে।
- **ঘ:** R+h = kR → h = (k−1)R।

> g ∝ 1/(R+h)²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে কত উচ্চতায় g এর মান ভূপৃষ্ঠের 1/4 অংশ হবে? (R = পৃথিবীর ব্যাসার্ধ)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0 R"},{"key":"b","text":"3 R"},{"key":"c","text":"2 R"},{"key":"d","text":"1 R"}]$j$::jsonb, 'engine:HP1.6.2.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে কত উচ্চতায় g এর মান ভূপৃষ্ঠের 1/4 অংশ হবে? (R = পৃথিবীর ব্যাসার্ধ)$j$ and x.source_note = 'engine:HP1.6.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$g' = g R²/(R+h)² = g/4 → R + h = 2R।
h = 1R।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** g ∝ 1/r², তাই r = kR।
- **গ:** R+h = kR → h = (k−1)R।

> g ∝ 1/(R+h)²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে কত উচ্চতায় g এর মান ভূপৃষ্ঠের 1/9 অংশ হবে? (R = পৃথিবীর ব্যাসার্ধ)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 R"},{"key":"b","text":"4 R"},{"key":"c","text":"8 R"},{"key":"d","text":"3 R"}]$j$::jsonb, 'engine:HP1.6.2.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে কত উচ্চতায় g এর মান ভূপৃষ্ঠের 1/9 অংশ হবে? (R = পৃথিবীর ব্যাসার্ধ)$j$ and x.source_note = 'engine:HP1.6.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$g' = g R²/(R+h)² = g/9 → R + h = 3R।
h = 2R।

অন্যগুলো কেন নয়:
- **খ:** বিয়োগ হবে।
- **গ:** g ∝ 1/r², তাই r = kR।
- **ঘ:** R+h = kR → h = (k−1)R।

> g ∝ 1/(R+h)²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে কত উচ্চতায় g এর মান ভূপৃষ্ঠের 1/9 অংশ হবে? (R = পৃথিবীর ব্যাসার্ধ)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 R"},{"key":"b","text":"8 R"},{"key":"c","text":"4 R"},{"key":"d","text":"3 R"}]$j$::jsonb, 'engine:HP1.6.2.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে কত উচ্চতায় g এর মান ভূপৃষ্ঠের 1/9 অংশ হবে? (R = পৃথিবীর ব্যাসার্ধ)$j$ and x.source_note = 'engine:HP1.6.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$g' = g R²/(R+h)² = g/9 → R + h = 3R।
h = 2R।

অন্যগুলো কেন নয়:
- **খ:** g ∝ 1/r², তাই r = kR।
- **গ:** বিয়োগ হবে।
- **ঘ:** R+h = kR → h = (k−1)R।

> g ∝ 1/(R+h)²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে কত উচ্চতায় g এর মান ভূপৃষ্ঠের 1/25 অংশ হবে? (R = পৃথিবীর ব্যাসার্ধ)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 R"},{"key":"b","text":"4 R"},{"key":"c","text":"6 R"},{"key":"d","text":"24 R"}]$j$::jsonb, 'engine:HP1.6.2.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে কত উচ্চতায় g এর মান ভূপৃষ্ঠের 1/25 অংশ হবে? (R = পৃথিবীর ব্যাসার্ধ)$j$ and x.source_note = 'engine:HP1.6.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$g' = g R²/(R+h)² = g/25 → R + h = 5R।
h = 4R।

অন্যগুলো কেন নয়:
- **ক:** R+h = kR → h = (k−1)R।
- **গ:** বিয়োগ হবে।
- **ঘ:** g ∝ 1/r², তাই r = kR।

> g ∝ 1/(R+h)²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে কত উচ্চতায় g এর মান ভূপৃষ্ঠের 1/16 অংশ হবে? (R = পৃথিবীর ব্যাসার্ধ)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 R"},{"key":"b","text":"4 R"},{"key":"c","text":"15 R"},{"key":"d","text":"3 R"}]$j$::jsonb, 'engine:HP1.6.2.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে কত উচ্চতায় g এর মান ভূপৃষ্ঠের 1/16 অংশ হবে? (R = পৃথিবীর ব্যাসার্ধ)$j$ and x.source_note = 'engine:HP1.6.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$g' = g R²/(R+h)² = g/16 → R + h = 4R।
h = 3R।

অন্যগুলো কেন নয়:
- **ক:** বিয়োগ হবে।
- **খ:** R+h = kR → h = (k−1)R।
- **গ:** g ∝ 1/r², তাই r = kR।

> g ∝ 1/(R+h)²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে কত উচ্চতায় g এর মান ভূপৃষ্ঠের 1/25 অংশ হবে? (R = পৃথিবীর ব্যাসার্ধ)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 R"},{"key":"b","text":"6 R"},{"key":"c","text":"5 R"},{"key":"d","text":"24 R"}]$j$::jsonb, 'engine:HP1.6.2.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে কত উচ্চতায় g এর মান ভূপৃষ্ঠের 1/25 অংশ হবে? (R = পৃথিবীর ব্যাসার্ধ)$j$ and x.source_note = 'engine:HP1.6.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$g' = g R²/(R+h)² = g/25 → R + h = 5R।
h = 4R।

অন্যগুলো কেন নয়:
- **খ:** বিয়োগ হবে।
- **গ:** R+h = kR → h = (k−1)R।
- **ঘ:** g ∝ 1/r², তাই r = kR।

> g ∝ 1/(R+h)²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে কত উচ্চতায় g এর মান ভূপৃষ্ঠের 1/25 অংশ হবে? (R = পৃথিবীর ব্যাসার্ধ)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"24 R"},{"key":"b","text":"4 R"},{"key":"c","text":"5 R"},{"key":"d","text":"6 R"}]$j$::jsonb, 'engine:HP1.6.2.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে কত উচ্চতায় g এর মান ভূপৃষ্ঠের 1/25 অংশ হবে? (R = পৃথিবীর ব্যাসার্ধ)$j$ and x.source_note = 'engine:HP1.6.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$g' = g R²/(R+h)² = g/25 → R + h = 5R।
h = 4R।

অন্যগুলো কেন নয়:
- **ক:** g ∝ 1/r², তাই r = kR।
- **গ:** R+h = kR → h = (k−1)R।
- **ঘ:** বিয়োগ হবে।

> g ∝ 1/(R+h)²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে কত উচ্চতায় g এর মান ভূপৃষ্ঠের 1/16 অংশ হবে? (R = পৃথিবীর ব্যাসার্ধ)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"15 R"},{"key":"b","text":"4 R"},{"key":"c","text":"3 R"},{"key":"d","text":"5 R"}]$j$::jsonb, 'engine:HP1.6.2.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে কত উচ্চতায় g এর মান ভূপৃষ্ঠের 1/16 অংশ হবে? (R = পৃথিবীর ব্যাসার্ধ)$j$ and x.source_note = 'engine:HP1.6.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$g' = g R²/(R+h)² = g/16 → R + h = 4R।
h = 3R।

অন্যগুলো কেন নয়:
- **ক:** g ∝ 1/r², তাই r = kR।
- **খ:** R+h = kR → h = (k−1)R।
- **ঘ:** বিয়োগ হবে।

> g ∝ 1/(R+h)²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে কত উচ্চতায় g এর মান ভূপৃষ্ঠের 1/16 অংশ হবে? (R = পৃথিবীর ব্যাসার্ধ)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 R"},{"key":"b","text":"3 R"},{"key":"c","text":"5 R"},{"key":"d","text":"15 R"}]$j$::jsonb, 'engine:HP1.6.2.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে কত উচ্চতায় g এর মান ভূপৃষ্ঠের 1/16 অংশ হবে? (R = পৃথিবীর ব্যাসার্ধ)$j$ and x.source_note = 'engine:HP1.6.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$g' = g R²/(R+h)² = g/16 → R + h = 4R।
h = 3R।

অন্যগুলো কেন নয়:
- **ক:** R+h = kR → h = (k−1)R।
- **গ:** বিয়োগ হবে।
- **ঘ:** g ∝ 1/r², তাই r = kR।

> g ∝ 1/(R+h)²।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.6.2.t011', pg_temp.tid('phy1', 6, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.6.2.t011","topic":2,"level":2,"vars":{"f":{"set":[2,4,5,10]}},"variants":[{"stems":["পৃথিবীর কেন্দ্রের দিকে কত গভীরতায় g এর মান ভূপৃষ্ঠের 1/{f} অংশ কমে যাবে? (R = 6400 km)"],"answer":"6400/f","format":"int","distractors":[{"expr":"6400*(1-1/f)","why":"g' = g(1 − d/R) — হ্রাস d/R।"},{"expr":"6400/(f*f)","why":"গভীরতায় সম্পর্ক রৈখিক।"},{"expr":"6400/(2*f)","why":"উচ্চতার সূত্র (2h/R) নয়।"}],"solution":["হ্রাস = g d/R = g/{f}।","d = R/{f} = {=6400/f} km।"],"unit":"km"}],"concept":["গভীরতায় g' = g(1 − d/R)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পৃথিবীর কেন্দ্রের দিকে কত গভীরতায় g এর মান ভূপৃষ্ঠের 1/5 অংশ কমে যাবে? (R = 6400 km)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"256 km"},{"key":"b","text":"5120 km"},{"key":"c","text":"1280 km"},{"key":"d","text":"640 km"}]$j$::jsonb, 'engine:HP1.6.2.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$পৃথিবীর কেন্দ্রের দিকে কত গভীরতায় g এর মান ভূপৃষ্ঠের 1/5 অংশ কমে যাবে? (R = 6400 km)$j$ and x.source_note = 'engine:HP1.6.2.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$হ্রাস = g d/R = g/5।
d = R/5 = 1280 km।

অন্যগুলো কেন নয়:
- **ক:** গভীরতায় সম্পর্ক রৈখিক।
- **খ:** g' = g(1 − d/R) — হ্রাস d/R।
- **ঘ:** উচ্চতার সূত্র (2h/R) নয়।

> গভীরতায় g' = g(1 − d/R)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পৃথিবীর কেন্দ্রের দিকে কত গভীরতায় g এর মান ভূপৃষ্ঠের 1/5 অংশ কমে যাবে? (R = 6400 km)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"256 km"},{"key":"b","text":"5120 km"},{"key":"c","text":"640 km"},{"key":"d","text":"1280 km"}]$j$::jsonb, 'engine:HP1.6.2.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$পৃথিবীর কেন্দ্রের দিকে কত গভীরতায় g এর মান ভূপৃষ্ঠের 1/5 অংশ কমে যাবে? (R = 6400 km)$j$ and x.source_note = 'engine:HP1.6.2.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$হ্রাস = g d/R = g/5।
d = R/5 = 1280 km।

অন্যগুলো কেন নয়:
- **ক:** গভীরতায় সম্পর্ক রৈখিক।
- **খ:** g' = g(1 − d/R) — হ্রাস d/R।
- **গ:** উচ্চতার সূত্র (2h/R) নয়।

> গভীরতায় g' = g(1 − d/R)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পৃথিবীর কেন্দ্রের দিকে কত গভীরতায় g এর মান ভূপৃষ্ঠের 1/10 অংশ কমে যাবে? (R = 6400 km)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"64 km"},{"key":"b","text":"320 km"},{"key":"c","text":"5760 km"},{"key":"d","text":"640 km"}]$j$::jsonb, 'engine:HP1.6.2.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$পৃথিবীর কেন্দ্রের দিকে কত গভীরতায় g এর মান ভূপৃষ্ঠের 1/10 অংশ কমে যাবে? (R = 6400 km)$j$ and x.source_note = 'engine:HP1.6.2.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$হ্রাস = g d/R = g/10।
d = R/10 = 640 km।

অন্যগুলো কেন নয়:
- **ক:** গভীরতায় সম্পর্ক রৈখিক।
- **খ:** উচ্চতার সূত্র (2h/R) নয়।
- **গ:** g' = g(1 − d/R) — হ্রাস d/R।

> গভীরতায় g' = g(1 − d/R)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পৃথিবীর কেন্দ্রের দিকে কত গভীরতায় g এর মান ভূপৃষ্ঠের 1/10 অংশ কমে যাবে? (R = 6400 km)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"640 km"},{"key":"b","text":"5760 km"},{"key":"c","text":"64 km"},{"key":"d","text":"320 km"}]$j$::jsonb, 'engine:HP1.6.2.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$পৃথিবীর কেন্দ্রের দিকে কত গভীরতায় g এর মান ভূপৃষ্ঠের 1/10 অংশ কমে যাবে? (R = 6400 km)$j$ and x.source_note = 'engine:HP1.6.2.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$হ্রাস = g d/R = g/10।
d = R/10 = 640 km।

অন্যগুলো কেন নয়:
- **খ:** g' = g(1 − d/R) — হ্রাস d/R।
- **গ:** গভীরতায় সম্পর্ক রৈখিক।
- **ঘ:** উচ্চতার সূত্র (2h/R) নয়।

> গভীরতায় g' = g(1 − d/R)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পৃথিবীর কেন্দ্রের দিকে কত গভীরতায় g এর মান ভূপৃষ্ঠের 1/10 অংশ কমে যাবে? (R = 6400 km)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"640 km"},{"key":"b","text":"64 km"},{"key":"c","text":"320 km"},{"key":"d","text":"5760 km"}]$j$::jsonb, 'engine:HP1.6.2.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$পৃথিবীর কেন্দ্রের দিকে কত গভীরতায় g এর মান ভূপৃষ্ঠের 1/10 অংশ কমে যাবে? (R = 6400 km)$j$ and x.source_note = 'engine:HP1.6.2.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$হ্রাস = g d/R = g/10।
d = R/10 = 640 km।

অন্যগুলো কেন নয়:
- **খ:** গভীরতায় সম্পর্ক রৈখিক।
- **গ:** উচ্চতার সূত্র (2h/R) নয়।
- **ঘ:** g' = g(1 − d/R) — হ্রাস d/R।

> গভীরতায় g' = g(1 − d/R)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পৃথিবীর কেন্দ্রের দিকে কত গভীরতায় g এর মান ভূপৃষ্ঠের 1/2 অংশ কমে যাবে? (R = 6400 km)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1600 km"},{"key":"b","text":"3200 km"},{"key":"c","text":"3201 km"},{"key":"d","text":"6400 km"}]$j$::jsonb, 'engine:HP1.6.2.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$পৃথিবীর কেন্দ্রের দিকে কত গভীরতায় g এর মান ভূপৃষ্ঠের 1/2 অংশ কমে যাবে? (R = 6400 km)$j$ and x.source_note = 'engine:HP1.6.2.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$হ্রাস = g d/R = g/2।
d = R/2 = 3200 km।

অন্যগুলো কেন নয়:
- **ক:** গভীরতায় সম্পর্ক রৈখিক।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> গভীরতায় g' = g(1 − d/R)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পৃথিবীর কেন্দ্রের দিকে কত গভীরতায় g এর মান ভূপৃষ্ঠের 1/2 অংশ কমে যাবে? (R = 6400 km)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3201 km"},{"key":"b","text":"1600 km"},{"key":"c","text":"3200 km"},{"key":"d","text":"6400 km"}]$j$::jsonb, 'engine:HP1.6.2.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$পৃথিবীর কেন্দ্রের দিকে কত গভীরতায় g এর মান ভূপৃষ্ঠের 1/2 অংশ কমে যাবে? (R = 6400 km)$j$ and x.source_note = 'engine:HP1.6.2.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$হ্রাস = g d/R = g/2।
d = R/2 = 3200 km।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** গভীরতায় সম্পর্ক রৈখিক।
- **ঘ:** A common slip value — recheck each step.

> গভীরতায় g' = g(1 − d/R)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পৃথিবীর কেন্দ্রের দিকে কত গভীরতায় g এর মান ভূপৃষ্ঠের 1/4 অংশ কমে যাবে? (R = 6400 km)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4800 km"},{"key":"b","text":"400 km"},{"key":"c","text":"1600 km"},{"key":"d","text":"800 km"}]$j$::jsonb, 'engine:HP1.6.2.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$পৃথিবীর কেন্দ্রের দিকে কত গভীরতায় g এর মান ভূপৃষ্ঠের 1/4 অংশ কমে যাবে? (R = 6400 km)$j$ and x.source_note = 'engine:HP1.6.2.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$হ্রাস = g d/R = g/4।
d = R/4 = 1600 km।

অন্যগুলো কেন নয়:
- **ক:** g' = g(1 − d/R) — হ্রাস d/R।
- **খ:** গভীরতায় সম্পর্ক রৈখিক।
- **ঘ:** উচ্চতার সূত্র (2h/R) নয়।

> গভীরতায় g' = g(1 − d/R)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পৃথিবীর কেন্দ্রের দিকে কত গভীরতায় g এর মান ভূপৃষ্ঠের 1/5 অংশ কমে যাবে? (R = 6400 km)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1280 km"},{"key":"b","text":"640 km"},{"key":"c","text":"256 km"},{"key":"d","text":"5120 km"}]$j$::jsonb, 'engine:HP1.6.2.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$পৃথিবীর কেন্দ্রের দিকে কত গভীরতায় g এর মান ভূপৃষ্ঠের 1/5 অংশ কমে যাবে? (R = 6400 km)$j$ and x.source_note = 'engine:HP1.6.2.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$হ্রাস = g d/R = g/5।
d = R/5 = 1280 km।

অন্যগুলো কেন নয়:
- **খ:** উচ্চতার সূত্র (2h/R) নয়।
- **গ:** গভীরতায় সম্পর্ক রৈখিক।
- **ঘ:** g' = g(1 − d/R) — হ্রাস d/R।

> গভীরতায় g' = g(1 − d/R)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পৃথিবীর কেন্দ্রের দিকে কত গভীরতায় g এর মান ভূপৃষ্ঠের 1/4 অংশ কমে যাবে? (R = 6400 km)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4800 km"},{"key":"b","text":"1600 km"},{"key":"c","text":"400 km"},{"key":"d","text":"800 km"}]$j$::jsonb, 'engine:HP1.6.2.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$পৃথিবীর কেন্দ্রের দিকে কত গভীরতায় g এর মান ভূপৃষ্ঠের 1/4 অংশ কমে যাবে? (R = 6400 km)$j$ and x.source_note = 'engine:HP1.6.2.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$হ্রাস = g d/R = g/4।
d = R/4 = 1600 km।

অন্যগুলো কেন নয়:
- **ক:** g' = g(1 − d/R) — হ্রাস d/R।
- **গ:** গভীরতায় সম্পর্ক রৈখিক।
- **ঘ:** উচ্চতার সূত্র (2h/R) নয়।

> গভীরতায় g' = g(1 − d/R)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.6.4.t010', pg_temp.tid('phy1', 6, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.6.4.t010","topic":4,"level":2,"vars":{"k":{"set":[2,3,4]},"m":{"set":[2,4,8,9]}},"variants":[{"stems":["একটি গ্রহের ভর পৃথিবীর {m} গুণ ও ব্যাসার্ধ পৃথিবীর {k} গুণ। পৃথিবীর মুক্তিবেগ 11.2 km/s হলে গ্রহটির মুক্তিবেগ কত km/s?"],"answer":"11.2*sqrt(m/k)","format":"dec2","distractors":[{"expr":"11.2*m/k","why":"v ∝ √(M/R)।"},{"expr":"11.2*sqrt(m*k)","why":"R দিয়ে ভাগ।"},{"expr":"11.2*sqrt(k/m)","why":"উল্টো অনুপাত।"}],"solution":["vₑ = √(2GM/R) ∝ √(M/R)।","= 11.2 × √({m}/{k}) = {=11.2*sqrt(m/k)|dec2} km/s।"],"unit":"km/s"}],"concept":["মুক্তিবেগ বস্তুর ভরের উপর নির্ভর করে না।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্রহের ভর পৃথিবীর 9 গুণ ও ব্যাসার্ধ পৃথিবীর 4 গুণ। পৃথিবীর মুক্তিবেগ 11.2 km/s হলে গ্রহটির মুক্তিবেগ কত km/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16.8 km/s"},{"key":"b","text":"67.2 km/s"},{"key":"c","text":"33.6 km/s"},{"key":"d","text":"25.2 km/s"}]$j$::jsonb, 'engine:HP1.6.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 4) and not exists (select 1 from questions x where x.body = $j$একটি গ্রহের ভর পৃথিবীর 9 গুণ ও ব্যাসার্ধ পৃথিবীর 4 গুণ। পৃথিবীর মুক্তিবেগ 11.2 km/s হলে গ্রহটির মুক্তিবেগ কত km/s?$j$ and x.source_note = 'engine:HP1.6.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$vₑ = √(2GM/R) ∝ √(M/R)।
= 11.2 × √(9/4) = 16.8 km/s।

অন্যগুলো কেন নয়:
- **খ:** R দিয়ে ভাগ।
- **গ:** A common slip value — recheck each step.
- **ঘ:** v ∝ √(M/R)।

> মুক্তিবেগ বস্তুর ভরের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্রহের ভর পৃথিবীর 9 গুণ ও ব্যাসার্ধ পৃথিবীর 4 গুণ। পৃথিবীর মুক্তিবেগ 11.2 km/s হলে গ্রহটির মুক্তিবেগ কত km/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"67.2 km/s"},{"key":"b","text":"25.2 km/s"},{"key":"c","text":"16.8 km/s"},{"key":"d","text":"33.6 km/s"}]$j$::jsonb, 'engine:HP1.6.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 4) and not exists (select 1 from questions x where x.body = $j$একটি গ্রহের ভর পৃথিবীর 9 গুণ ও ব্যাসার্ধ পৃথিবীর 4 গুণ। পৃথিবীর মুক্তিবেগ 11.2 km/s হলে গ্রহটির মুক্তিবেগ কত km/s?$j$ and x.source_note = 'engine:HP1.6.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$vₑ = √(2GM/R) ∝ √(M/R)।
= 11.2 × √(9/4) = 16.8 km/s।

অন্যগুলো কেন নয়:
- **ক:** R দিয়ে ভাগ।
- **খ:** v ∝ √(M/R)।
- **ঘ:** A common slip value — recheck each step.

> মুক্তিবেগ বস্তুর ভরের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্রহের ভর পৃথিবীর 9 গুণ ও ব্যাসার্ধ পৃথিবীর 4 গুণ। পৃথিবীর মুক্তিবেগ 11.2 km/s হলে গ্রহটির মুক্তিবেগ কত km/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"25.2 km/s"},{"key":"b","text":"16.8 km/s"},{"key":"c","text":"67.2 km/s"},{"key":"d","text":"33.6 km/s"}]$j$::jsonb, 'engine:HP1.6.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 4) and not exists (select 1 from questions x where x.body = $j$একটি গ্রহের ভর পৃথিবীর 9 গুণ ও ব্যাসার্ধ পৃথিবীর 4 গুণ। পৃথিবীর মুক্তিবেগ 11.2 km/s হলে গ্রহটির মুক্তিবেগ কত km/s?$j$ and x.source_note = 'engine:HP1.6.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$vₑ = √(2GM/R) ∝ √(M/R)।
= 11.2 × √(9/4) = 16.8 km/s।

অন্যগুলো কেন নয়:
- **ক:** v ∝ √(M/R)।
- **গ:** R দিয়ে ভাগ।
- **ঘ:** A common slip value — recheck each step.

> মুক্তিবেগ বস্তুর ভরের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্রহের ভর পৃথিবীর 8 গুণ ও ব্যাসার্ধ পৃথিবীর 2 গুণ। পৃথিবীর মুক্তিবেগ 11.2 km/s হলে গ্রহটির মুক্তিবেগ কত km/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5.6 km/s"},{"key":"b","text":"44.8 km/s"},{"key":"c","text":"22.4 km/s"},{"key":"d","text":"11.2 km/s"}]$j$::jsonb, 'engine:HP1.6.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 4) and not exists (select 1 from questions x where x.body = $j$একটি গ্রহের ভর পৃথিবীর 8 গুণ ও ব্যাসার্ধ পৃথিবীর 2 গুণ। পৃথিবীর মুক্তিবেগ 11.2 km/s হলে গ্রহটির মুক্তিবেগ কত km/s?$j$ and x.source_note = 'engine:HP1.6.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$vₑ = √(2GM/R) ∝ √(M/R)।
= 11.2 × √(8/2) = 22.4 km/s।

অন্যগুলো কেন নয়:
- **ক:** উল্টো অনুপাত।
- **খ:** v ∝ √(M/R)।
- **ঘ:** A common slip value — recheck each step.

> মুক্তিবেগ বস্তুর ভরের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্রহের ভর পৃথিবীর 2 গুণ ও ব্যাসার্ধ পৃথিবীর 2 গুণ। পৃথিবীর মুক্তিবেগ 11.2 km/s হলে গ্রহটির মুক্তিবেগ কত km/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"11.2 km/s"},{"key":"b","text":"11.21 km/s"},{"key":"c","text":"5.6 km/s"},{"key":"d","text":"22.4 km/s"}]$j$::jsonb, 'engine:HP1.6.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 4) and not exists (select 1 from questions x where x.body = $j$একটি গ্রহের ভর পৃথিবীর 2 গুণ ও ব্যাসার্ধ পৃথিবীর 2 গুণ। পৃথিবীর মুক্তিবেগ 11.2 km/s হলে গ্রহটির মুক্তিবেগ কত km/s?$j$ and x.source_note = 'engine:HP1.6.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$vₑ = √(2GM/R) ∝ √(M/R)।
= 11.2 × √(2/2) = 11.2 km/s।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** R দিয়ে ভাগ।

> মুক্তিবেগ বস্তুর ভরের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্রহের ভর পৃথিবীর 8 গুণ ও ব্যাসার্ধ পৃথিবীর 2 গুণ। পৃথিবীর মুক্তিবেগ 11.2 km/s হলে গ্রহটির মুক্তিবেগ কত km/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"44.8 km/s"},{"key":"b","text":"5.6 km/s"},{"key":"c","text":"11.2 km/s"},{"key":"d","text":"22.4 km/s"}]$j$::jsonb, 'engine:HP1.6.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 4) and not exists (select 1 from questions x where x.body = $j$একটি গ্রহের ভর পৃথিবীর 8 গুণ ও ব্যাসার্ধ পৃথিবীর 2 গুণ। পৃথিবীর মুক্তিবেগ 11.2 km/s হলে গ্রহটির মুক্তিবেগ কত km/s?$j$ and x.source_note = 'engine:HP1.6.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$vₑ = √(2GM/R) ∝ √(M/R)।
= 11.2 × √(8/2) = 22.4 km/s।

অন্যগুলো কেন নয়:
- **ক:** v ∝ √(M/R)।
- **খ:** উল্টো অনুপাত।
- **গ:** A common slip value — recheck each step.

> মুক্তিবেগ বস্তুর ভরের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্রহের ভর পৃথিবীর 4 গুণ ও ব্যাসার্ধ পৃথিবীর 4 গুণ। পৃথিবীর মুক্তিবেগ 11.2 km/s হলে গ্রহটির মুক্তিবেগ কত km/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5.6 km/s"},{"key":"b","text":"22.4 km/s"},{"key":"c","text":"11.2 km/s"},{"key":"d","text":"44.8 km/s"}]$j$::jsonb, 'engine:HP1.6.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 4) and not exists (select 1 from questions x where x.body = $j$একটি গ্রহের ভর পৃথিবীর 4 গুণ ও ব্যাসার্ধ পৃথিবীর 4 গুণ। পৃথিবীর মুক্তিবেগ 11.2 km/s হলে গ্রহটির মুক্তিবেগ কত km/s?$j$ and x.source_note = 'engine:HP1.6.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$vₑ = √(2GM/R) ∝ √(M/R)।
= 11.2 × √(4/4) = 11.2 km/s।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **ঘ:** R দিয়ে ভাগ।

> মুক্তিবেগ বস্তুর ভরের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্রহের ভর পৃথিবীর 4 গুণ ও ব্যাসার্ধ পৃথিবীর 4 গুণ। পৃথিবীর মুক্তিবেগ 11.2 km/s হলে গ্রহটির মুক্তিবেগ কত km/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"11.2 km/s"},{"key":"b","text":"22.4 km/s"},{"key":"c","text":"44.8 km/s"},{"key":"d","text":"5.6 km/s"}]$j$::jsonb, 'engine:HP1.6.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 4) and not exists (select 1 from questions x where x.body = $j$একটি গ্রহের ভর পৃথিবীর 4 গুণ ও ব্যাসার্ধ পৃথিবীর 4 গুণ। পৃথিবীর মুক্তিবেগ 11.2 km/s হলে গ্রহটির মুক্তিবেগ কত km/s?$j$ and x.source_note = 'engine:HP1.6.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$vₑ = √(2GM/R) ∝ √(M/R)।
= 11.2 × √(4/4) = 11.2 km/s।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** R দিয়ে ভাগ।
- **ঘ:** A common slip value — recheck each step.

> মুক্তিবেগ বস্তুর ভরের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্রহের ভর পৃথিবীর 9 গুণ ও ব্যাসার্ধ পৃথিবীর 4 গুণ। পৃথিবীর মুক্তিবেগ 11.2 km/s হলে গ্রহটির মুক্তিবেগ কত km/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"25.2 km/s"},{"key":"b","text":"33.6 km/s"},{"key":"c","text":"67.2 km/s"},{"key":"d","text":"16.8 km/s"}]$j$::jsonb, 'engine:HP1.6.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 4) and not exists (select 1 from questions x where x.body = $j$একটি গ্রহের ভর পৃথিবীর 9 গুণ ও ব্যাসার্ধ পৃথিবীর 4 গুণ। পৃথিবীর মুক্তিবেগ 11.2 km/s হলে গ্রহটির মুক্তিবেগ কত km/s?$j$ and x.source_note = 'engine:HP1.6.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$vₑ = √(2GM/R) ∝ √(M/R)।
= 11.2 × √(9/4) = 16.8 km/s।

অন্যগুলো কেন নয়:
- **ক:** v ∝ √(M/R)।
- **খ:** A common slip value — recheck each step.
- **গ:** R দিয়ে ভাগ।

> মুক্তিবেগ বস্তুর ভরের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্রহের ভর পৃথিবীর 2 গুণ ও ব্যাসার্ধ পৃথিবীর 2 গুণ। পৃথিবীর মুক্তিবেগ 11.2 km/s হলে গ্রহটির মুক্তিবেগ কত km/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"11.2 km/s"},{"key":"b","text":"5.6 km/s"},{"key":"c","text":"22.4 km/s"},{"key":"d","text":"11.21 km/s"}]$j$::jsonb, 'engine:HP1.6.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 4) and not exists (select 1 from questions x where x.body = $j$একটি গ্রহের ভর পৃথিবীর 2 গুণ ও ব্যাসার্ধ পৃথিবীর 2 গুণ। পৃথিবীর মুক্তিবেগ 11.2 km/s হলে গ্রহটির মুক্তিবেগ কত km/s?$j$ and x.source_note = 'engine:HP1.6.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$vₑ = √(2GM/R) ∝ √(M/R)।
= 11.2 × √(2/2) = 11.2 km/s।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** R দিয়ে ভাগ।
- **ঘ:** A common slip value — recheck each step.

> মুক্তিবেগ বস্তুর ভরের উপর নির্ভর করে না।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.6.6.t010', pg_temp.tid('phy1', 6, 6), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.6.6.t010","topic":6,"level":2,"vars":{"k":{"set":[4,9,16]}},"variants":[{"stems":["দুটি গ্রহের সূর্য থেকে গড় দূরত্বের অনুপাত {k} : 1। তাদের পর্যায়কালের অনুপাত কত?"],"answer":"k*sqrt(k)","format":"int","distractors":[{"expr":"k*k","why":"T² ∝ r³।"},{"expr":"sqrt(k)","why":"T ∝ r^{3/2}।"},{"expr":"k","why":"T ∝ r নয়।"}],"solution":["T² ∝ r³ → T₁/T₂ = ({k})^{3/2}।","= {=k*sqrt(k)} : 1।"]}],"concept":["কেপলারের তৃতীয় সূত্র: T² ∝ r³।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি গ্রহের সূর্য থেকে গড় দূরত্বের অনুপাত 9 : 1। তাদের পর্যায়কালের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"9"},{"key":"c","text":"81"},{"key":"d","text":"27"}]$j$::jsonb, 'engine:HP1.6.6.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 6) and not exists (select 1 from questions x where x.body = $j$দুটি গ্রহের সূর্য থেকে গড় দূরত্বের অনুপাত 9 : 1। তাদের পর্যায়কালের অনুপাত কত?$j$ and x.source_note = 'engine:HP1.6.6.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T² ∝ r³ → T₁/T₂ = (9)^{3/2}।
= 27 : 1।

অন্যগুলো কেন নয়:
- **ক:** T ∝ r^{3/2}।
- **খ:** T ∝ r নয়।
- **গ:** T² ∝ r³।

> কেপলারের তৃতীয় সূত্র: T² ∝ r³।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি গ্রহের সূর্য থেকে গড় দূরত্বের অনুপাত 16 : 1। তাদের পর্যায়কালের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"4"},{"key":"c","text":"256"},{"key":"d","text":"64"}]$j$::jsonb, 'engine:HP1.6.6.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 6) and not exists (select 1 from questions x where x.body = $j$দুটি গ্রহের সূর্য থেকে গড় দূরত্বের অনুপাত 16 : 1। তাদের পর্যায়কালের অনুপাত কত?$j$ and x.source_note = 'engine:HP1.6.6.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T² ∝ r³ → T₁/T₂ = (16)^{3/2}।
= 64 : 1।

অন্যগুলো কেন নয়:
- **ক:** T ∝ r নয়।
- **খ:** T ∝ r^{3/2}।
- **গ:** T² ∝ r³।

> কেপলারের তৃতীয় সূত্র: T² ∝ r³।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি গ্রহের সূর্য থেকে গড় দূরত্বের অনুপাত 16 : 1। তাদের পর্যায়কালের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"256"},{"key":"c","text":"16"},{"key":"d","text":"64"}]$j$::jsonb, 'engine:HP1.6.6.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 6) and not exists (select 1 from questions x where x.body = $j$দুটি গ্রহের সূর্য থেকে গড় দূরত্বের অনুপাত 16 : 1। তাদের পর্যায়কালের অনুপাত কত?$j$ and x.source_note = 'engine:HP1.6.6.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T² ∝ r³ → T₁/T₂ = (16)^{3/2}।
= 64 : 1।

অন্যগুলো কেন নয়:
- **ক:** T ∝ r^{3/2}।
- **খ:** T² ∝ r³।
- **গ:** T ∝ r নয়।

> কেপলারের তৃতীয় সূত্র: T² ∝ r³।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি গ্রহের সূর্য থেকে গড় দূরত্বের অনুপাত 9 : 1। তাদের পর্যায়কালের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"81"},{"key":"b","text":"3"},{"key":"c","text":"9"},{"key":"d","text":"27"}]$j$::jsonb, 'engine:HP1.6.6.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 6) and not exists (select 1 from questions x where x.body = $j$দুটি গ্রহের সূর্য থেকে গড় দূরত্বের অনুপাত 9 : 1। তাদের পর্যায়কালের অনুপাত কত?$j$ and x.source_note = 'engine:HP1.6.6.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T² ∝ r³ → T₁/T₂ = (9)^{3/2}।
= 27 : 1।

অন্যগুলো কেন নয়:
- **ক:** T² ∝ r³।
- **খ:** T ∝ r^{3/2}।
- **গ:** T ∝ r নয়।

> কেপলারের তৃতীয় সূত্র: T² ∝ r³।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি গ্রহের সূর্য থেকে গড় দূরত্বের অনুপাত 4 : 1। তাদের পর্যায়কালের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"8"},{"key":"c","text":"16"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HP1.6.6.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 6) and not exists (select 1 from questions x where x.body = $j$দুটি গ্রহের সূর্য থেকে গড় দূরত্বের অনুপাত 4 : 1। তাদের পর্যায়কালের অনুপাত কত?$j$ and x.source_note = 'engine:HP1.6.6.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T² ∝ r³ → T₁/T₂ = (4)^{3/2}।
= 8 : 1।

অন্যগুলো কেন নয়:
- **ক:** T ∝ r^{3/2}।
- **গ:** T² ∝ r³।
- **ঘ:** T ∝ r নয়।

> কেপলারের তৃতীয় সূত্র: T² ∝ r³।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি গ্রহের সূর্য থেকে গড় দূরত্বের অনুপাত 9 : 1। তাদের পর্যায়কালের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9"},{"key":"b","text":"81"},{"key":"c","text":"27"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HP1.6.6.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 6) and not exists (select 1 from questions x where x.body = $j$দুটি গ্রহের সূর্য থেকে গড় দূরত্বের অনুপাত 9 : 1। তাদের পর্যায়কালের অনুপাত কত?$j$ and x.source_note = 'engine:HP1.6.6.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T² ∝ r³ → T₁/T₂ = (9)^{3/2}।
= 27 : 1।

অন্যগুলো কেন নয়:
- **ক:** T ∝ r নয়।
- **খ:** T² ∝ r³।
- **ঘ:** T ∝ r^{3/2}।

> কেপলারের তৃতীয় সূত্র: T² ∝ r³।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি গ্রহের সূর্য থেকে গড় দূরত্বের অনুপাত 4 : 1। তাদের পর্যায়কালের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"8"},{"key":"c","text":"2"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HP1.6.6.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 6) and not exists (select 1 from questions x where x.body = $j$দুটি গ্রহের সূর্য থেকে গড় দূরত্বের অনুপাত 4 : 1। তাদের পর্যায়কালের অনুপাত কত?$j$ and x.source_note = 'engine:HP1.6.6.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T² ∝ r³ → T₁/T₂ = (4)^{3/2}।
= 8 : 1।

অন্যগুলো কেন নয়:
- **ক:** T² ∝ r³।
- **গ:** T ∝ r^{3/2}।
- **ঘ:** T ∝ r নয়।

> কেপলারের তৃতীয় সূত্র: T² ∝ r³।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি গ্রহের সূর্য থেকে গড় দূরত্বের অনুপাত 9 : 1। তাদের পর্যায়কালের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"9"},{"key":"c","text":"27"},{"key":"d","text":"81"}]$j$::jsonb, 'engine:HP1.6.6.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 6) and not exists (select 1 from questions x where x.body = $j$দুটি গ্রহের সূর্য থেকে গড় দূরত্বের অনুপাত 9 : 1। তাদের পর্যায়কালের অনুপাত কত?$j$ and x.source_note = 'engine:HP1.6.6.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T² ∝ r³ → T₁/T₂ = (9)^{3/2}।
= 27 : 1।

অন্যগুলো কেন নয়:
- **ক:** T ∝ r^{3/2}।
- **খ:** T ∝ r নয়।
- **ঘ:** T² ∝ r³।

> কেপলারের তৃতীয় সূত্র: T² ∝ r³।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি গ্রহের সূর্য থেকে গড় দূরত্বের অনুপাত 16 : 1। তাদের পর্যায়কালের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"64"},{"key":"c","text":"256"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:HP1.6.6.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 6) and not exists (select 1 from questions x where x.body = $j$দুটি গ্রহের সূর্য থেকে গড় দূরত্বের অনুপাত 16 : 1। তাদের পর্যায়কালের অনুপাত কত?$j$ and x.source_note = 'engine:HP1.6.6.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T² ∝ r³ → T₁/T₂ = (16)^{3/2}।
= 64 : 1।

অন্যগুলো কেন নয়:
- **ক:** T ∝ r^{3/2}।
- **গ:** T² ∝ r³।
- **ঘ:** T ∝ r নয়।

> কেপলারের তৃতীয় সূত্র: T² ∝ r³।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি গ্রহের সূর্য থেকে গড় দূরত্বের অনুপাত 16 : 1। তাদের পর্যায়কালের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"256"},{"key":"b","text":"64"},{"key":"c","text":"16"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HP1.6.6.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 6) and not exists (select 1 from questions x where x.body = $j$দুটি গ্রহের সূর্য থেকে গড় দূরত্বের অনুপাত 16 : 1। তাদের পর্যায়কালের অনুপাত কত?$j$ and x.source_note = 'engine:HP1.6.6.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T² ∝ r³ → T₁/T₂ = (16)^{3/2}।
= 64 : 1।

অন্যগুলো কেন নয়:
- **ক:** T² ∝ r³।
- **গ:** T ∝ r নয়।
- **ঘ:** T ∝ r^{3/2}।

> কেপলারের তৃতীয় সূত্র: T² ∝ r³।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.6.5.q010', pg_temp.tid('phy1', 6, 5), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"HP1.6.5.q010","topic":5,"level":2,"stems":["ভূ-স্থির উপগ্রহের জন্য কোনটি সঠিক নয়?"],"options":["এটি মেরু কক্ষপথে ঘোরে","পর্যায়কাল 24 ঘণ্টা","পৃথিবীর ঘূর্ণনের দিকে ঘোরে","ভূপৃষ্ঠ থেকে প্রায় 36000 km উচ্চতায় থাকে"],"answer":0,"why_wrong":{"1":"পর্যায়কাল 24 h সঠিক।","2":"পশ্চিম থেকে পূর্বে — সঠিক।","3":"≈ 35800 km — সঠিক।"},"explanation":["ভূ-স্থির উপগ্রহ বিষুবীয় তলে ঘোরে, মেরু কক্ষপথে নয়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূ-স্থির উপগ্রহের জন্য কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"পর্যায়কাল 24 ঘণ্টা"},{"key":"b","text":"এটি মেরু কক্ষপথে ঘোরে"},{"key":"c","text":"ভূপৃষ্ঠ থেকে প্রায় 36000 km উচ্চতায় থাকে"},{"key":"d","text":"পৃথিবীর ঘূর্ণনের দিকে ঘোরে"}]$j$::jsonb, 'engine:HP1.6.5.q010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$ভূ-স্থির উপগ্রহের জন্য কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.6.5.q010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ভূ-স্থির উপগ্রহ বিষুবীয় তলে ঘোরে, মেরু কক্ষপথে নয়।

অন্যগুলো কেন নয়:
- **ক:** পর্যায়কাল 24 h সঠিক।
- **গ:** ≈ 35800 km — সঠিক।
- **ঘ:** পশ্চিম থেকে পূর্বে — সঠিক।$j$ from q;
-- next chapter

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.7.2.t010', pg_temp.tid('phy1', 7, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.7.2.t010","topic":2,"level":2,"vars":{"F":{"set":[100,200,400]},"L":{"set":[1,2,3]},"A":{"set":[1,2,4]},"Y":{"set":[1,2]}},"variants":[{"stems":["{L} m দৈর্ঘ্য ও {A} mm² প্রস্থচ্ছেদের একটি তারের ইয়ং গুণাঙ্ক {Y}×10¹¹ N/m²। {F} N বল প্রয়োগে দৈর্ঘ্য বৃদ্ধি কত mm?"],"answer":"F*L/(A*Y*100)","format":"dec2","distractors":[{"expr":"F*L/(A*Y*1000)","why":"mm² → 10⁻⁶ m²।"},{"expr":"F*L/(A*Y*10)","why":"এককে ভুল।"},{"expr":"F/(A*Y*100)","why":"দৈর্ঘ্য L দিয়ে গুণ।"}],"solution":["l = FL/(AY) = {F}×{L}/({A}×10⁻⁶ × {Y}×10¹¹) m।","= {=F*L/(A*Y*100)} mm।"],"unit":"mm"}],"concept":["l = FL/(AY)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 m দৈর্ঘ্য ও 1 mm² প্রস্থচ্ছেদের একটি তারের ইয়ং গুণাঙ্ক 2×10¹¹ N/m²। 400 N বল প্রয়োগে দৈর্ঘ্য বৃদ্ধি কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6 mm"},{"key":"b","text":"2 mm"},{"key":"c","text":"0.6 mm"},{"key":"d","text":"60 mm"}]$j$::jsonb, 'engine:HP1.7.2.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 2) and not exists (select 1 from questions x where x.body = $j$3 m দৈর্ঘ্য ও 1 mm² প্রস্থচ্ছেদের একটি তারের ইয়ং গুণাঙ্ক 2×10¹¹ N/m²। 400 N বল প্রয়োগে দৈর্ঘ্য বৃদ্ধি কত mm?$j$ and x.source_note = 'engine:HP1.7.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$l = FL/(AY) = 400×3/(1×10⁻⁶ × 2×10¹¹) m।
= 6 mm।

অন্যগুলো কেন নয়:
- **খ:** দৈর্ঘ্য L দিয়ে গুণ।
- **গ:** mm² → 10⁻⁶ m²।
- **ঘ:** এককে ভুল।

> l = FL/(AY)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 m দৈর্ঘ্য ও 2 mm² প্রস্থচ্ছেদের একটি তারের ইয়ং গুণাঙ্ক 2×10¹¹ N/m²। 100 N বল প্রয়োগে দৈর্ঘ্য বৃদ্ধি কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.26 mm"},{"key":"b","text":"0.5 mm"},{"key":"c","text":"0.25 mm"},{"key":"d","text":"2.5 mm"}]$j$::jsonb, 'engine:HP1.7.2.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 2) and not exists (select 1 from questions x where x.body = $j$1 m দৈর্ঘ্য ও 2 mm² প্রস্থচ্ছেদের একটি তারের ইয়ং গুণাঙ্ক 2×10¹¹ N/m²। 100 N বল প্রয়োগে দৈর্ঘ্য বৃদ্ধি কত mm?$j$ and x.source_note = 'engine:HP1.7.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$l = FL/(AY) = 100×1/(2×10⁻⁶ × 2×10¹¹) m।
= 0.25 mm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **ঘ:** এককে ভুল।

> l = FL/(AY)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 m দৈর্ঘ্য ও 4 mm² প্রস্থচ্ছেদের একটি তারের ইয়ং গুণাঙ্ক 2×10¹¹ N/m²। 200 N বল প্রয়োগে দৈর্ঘ্য বৃদ্ধি কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.5 mm"},{"key":"b","text":"7.5 mm"},{"key":"c","text":"0.25 mm"},{"key":"d","text":"0.75 mm"}]$j$::jsonb, 'engine:HP1.7.2.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 2) and not exists (select 1 from questions x where x.body = $j$3 m দৈর্ঘ্য ও 4 mm² প্রস্থচ্ছেদের একটি তারের ইয়ং গুণাঙ্ক 2×10¹¹ N/m²। 200 N বল প্রয়োগে দৈর্ঘ্য বৃদ্ধি কত mm?$j$ and x.source_note = 'engine:HP1.7.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$l = FL/(AY) = 200×3/(4×10⁻⁶ × 2×10¹¹) m।
= 0.75 mm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** এককে ভুল।
- **গ:** দৈর্ঘ্য L দিয়ে গুণ।

> l = FL/(AY)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 m দৈর্ঘ্য ও 1 mm² প্রস্থচ্ছেদের একটি তারের ইয়ং গুণাঙ্ক 1×10¹¹ N/m²। 200 N বল প্রয়োগে দৈর্ঘ্য বৃদ্ধি কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 mm"},{"key":"b","text":"20 mm"},{"key":"c","text":"0.2 mm"},{"key":"d","text":"4 mm"}]$j$::jsonb, 'engine:HP1.7.2.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 2) and not exists (select 1 from questions x where x.body = $j$1 m দৈর্ঘ্য ও 1 mm² প্রস্থচ্ছেদের একটি তারের ইয়ং গুণাঙ্ক 1×10¹¹ N/m²। 200 N বল প্রয়োগে দৈর্ঘ্য বৃদ্ধি কত mm?$j$ and x.source_note = 'engine:HP1.7.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$l = FL/(AY) = 200×1/(1×10⁻⁶ × 1×10¹¹) m।
= 2 mm।

অন্যগুলো কেন নয়:
- **খ:** এককে ভুল।
- **গ:** mm² → 10⁻⁶ m²।
- **ঘ:** A common slip value — recheck each step.

> l = FL/(AY)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 m দৈর্ঘ্য ও 1 mm² প্রস্থচ্ছেদের একটি তারের ইয়ং গুণাঙ্ক 1×10¹¹ N/m²। 200 N বল প্রয়োগে দৈর্ঘ্য বৃদ্ধি কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 mm"},{"key":"b","text":"20 mm"},{"key":"c","text":"2 mm"},{"key":"d","text":"0.2 mm"}]$j$::jsonb, 'engine:HP1.7.2.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 2) and not exists (select 1 from questions x where x.body = $j$1 m দৈর্ঘ্য ও 1 mm² প্রস্থচ্ছেদের একটি তারের ইয়ং গুণাঙ্ক 1×10¹¹ N/m²। 200 N বল প্রয়োগে দৈর্ঘ্য বৃদ্ধি কত mm?$j$ and x.source_note = 'engine:HP1.7.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$l = FL/(AY) = 200×1/(1×10⁻⁶ × 1×10¹¹) m।
= 2 mm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** এককে ভুল।
- **ঘ:** mm² → 10⁻⁶ m²।

> l = FL/(AY)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 m দৈর্ঘ্য ও 2 mm² প্রস্থচ্ছেদের একটি তারের ইয়ং গুণাঙ্ক 1×10¹¹ N/m²। 400 N বল প্রয়োগে দৈর্ঘ্য বৃদ্ধি কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 mm"},{"key":"b","text":"0.2 mm"},{"key":"c","text":"4 mm"},{"key":"d","text":"20 mm"}]$j$::jsonb, 'engine:HP1.7.2.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 2) and not exists (select 1 from questions x where x.body = $j$1 m দৈর্ঘ্য ও 2 mm² প্রস্থচ্ছেদের একটি তারের ইয়ং গুণাঙ্ক 1×10¹¹ N/m²। 400 N বল প্রয়োগে দৈর্ঘ্য বৃদ্ধি কত mm?$j$ and x.source_note = 'engine:HP1.7.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$l = FL/(AY) = 400×1/(2×10⁻⁶ × 1×10¹¹) m।
= 2 mm।

অন্যগুলো কেন নয়:
- **খ:** mm² → 10⁻⁶ m²।
- **গ:** A common slip value — recheck each step.
- **ঘ:** এককে ভুল।

> l = FL/(AY)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 m দৈর্ঘ্য ও 4 mm² প্রস্থচ্ছেদের একটি তারের ইয়ং গুণাঙ্ক 1×10¹¹ N/m²। 100 N বল প্রয়োগে দৈর্ঘ্য বৃদ্ধি কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.5 mm"},{"key":"b","text":"0.26 mm"},{"key":"c","text":"0.5 mm"},{"key":"d","text":"0.25 mm"}]$j$::jsonb, 'engine:HP1.7.2.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 2) and not exists (select 1 from questions x where x.body = $j$1 m দৈর্ঘ্য ও 4 mm² প্রস্থচ্ছেদের একটি তারের ইয়ং গুণাঙ্ক 1×10¹¹ N/m²। 100 N বল প্রয়োগে দৈর্ঘ্য বৃদ্ধি কত mm?$j$ and x.source_note = 'engine:HP1.7.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$l = FL/(AY) = 100×1/(4×10⁻⁶ × 1×10¹¹) m।
= 0.25 mm।

অন্যগুলো কেন নয়:
- **ক:** এককে ভুল।
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> l = FL/(AY)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 m দৈর্ঘ্য ও 1 mm² প্রস্থচ্ছেদের একটি তারের ইয়ং গুণাঙ্ক 1×10¹¹ N/m²। 400 N বল প্রয়োগে দৈর্ঘ্য বৃদ্ধি কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 mm"},{"key":"b","text":"0.4 mm"},{"key":"c","text":"40 mm"},{"key":"d","text":"8 mm"}]$j$::jsonb, 'engine:HP1.7.2.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 2) and not exists (select 1 from questions x where x.body = $j$1 m দৈর্ঘ্য ও 1 mm² প্রস্থচ্ছেদের একটি তারের ইয়ং গুণাঙ্ক 1×10¹¹ N/m²। 400 N বল প্রয়োগে দৈর্ঘ্য বৃদ্ধি কত mm?$j$ and x.source_note = 'engine:HP1.7.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$l = FL/(AY) = 400×1/(1×10⁻⁶ × 1×10¹¹) m।
= 4 mm।

অন্যগুলো কেন নয়:
- **খ:** mm² → 10⁻⁶ m²।
- **গ:** এককে ভুল।
- **ঘ:** A common slip value — recheck each step.

> l = FL/(AY)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 m দৈর্ঘ্য ও 1 mm² প্রস্থচ্ছেদের একটি তারের ইয়ং গুণাঙ্ক 1×10¹¹ N/m²। 400 N বল প্রয়োগে দৈর্ঘ্য বৃদ্ধি কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 mm"},{"key":"b","text":"0.8 mm"},{"key":"c","text":"80 mm"},{"key":"d","text":"8 mm"}]$j$::jsonb, 'engine:HP1.7.2.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 2) and not exists (select 1 from questions x where x.body = $j$2 m দৈর্ঘ্য ও 1 mm² প্রস্থচ্ছেদের একটি তারের ইয়ং গুণাঙ্ক 1×10¹¹ N/m²। 400 N বল প্রয়োগে দৈর্ঘ্য বৃদ্ধি কত mm?$j$ and x.source_note = 'engine:HP1.7.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$l = FL/(AY) = 400×2/(1×10⁻⁶ × 1×10¹¹) m।
= 8 mm।

অন্যগুলো কেন নয়:
- **ক:** দৈর্ঘ্য L দিয়ে গুণ।
- **খ:** mm² → 10⁻⁶ m²।
- **গ:** এককে ভুল।

> l = FL/(AY)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 m দৈর্ঘ্য ও 4 mm² প্রস্থচ্ছেদের একটি তারের ইয়ং গুণাঙ্ক 2×10¹¹ N/m²। 200 N বল প্রয়োগে দৈর্ঘ্য বৃদ্ধি কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7.5 mm"},{"key":"b","text":"1.5 mm"},{"key":"c","text":"0.25 mm"},{"key":"d","text":"0.75 mm"}]$j$::jsonb, 'engine:HP1.7.2.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 2) and not exists (select 1 from questions x where x.body = $j$3 m দৈর্ঘ্য ও 4 mm² প্রস্থচ্ছেদের একটি তারের ইয়ং গুণাঙ্ক 2×10¹¹ N/m²। 200 N বল প্রয়োগে দৈর্ঘ্য বৃদ্ধি কত mm?$j$ and x.source_note = 'engine:HP1.7.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$l = FL/(AY) = 200×3/(4×10⁻⁶ × 2×10¹¹) m।
= 0.75 mm।

অন্যগুলো কেন নয়:
- **ক:** এককে ভুল।
- **খ:** A common slip value — recheck each step.
- **গ:** দৈর্ঘ্য L দিয়ে গুণ।

> l = FL/(AY)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.7.4.t010', pg_temp.tid('phy1', 7, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.7.4.t010","topic":4,"level":2,"vars":{"k":{"set":[2,3,4]}},"variants":[{"stems":["একটি ছোট গোলক সান্দ্র তরলে প্রান্তিক বেগে পড়ছে। একই উপাদানের {k} গুণ ব্যাসার্ধের গোলকের প্রান্তিক বেগ কত গুণ হবে?"],"answer":"k*k","format":"int","distractors":[{"expr":"k","why":"v ∝ r²।"},{"expr":"k*k*k","why":"ওজন ∝ r³, কিন্তু সান্দ্র বল ∝ r।"},{"expr":"1/k","why":"বড় গোলক দ্রুত পড়ে।"}],"solution":["v = 2r²(ρ−σ)g/(9η) ∝ r²।","→ {=k*k} গুণ।"]}],"concept":["স্টোকসের সূত্র: F = 6πηrv।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ছোট গোলক সান্দ্র তরলে প্রান্তিক বেগে পড়ছে। একই উপাদানের 2 গুণ ব্যাসার্ধের গোলকের প্রান্তিক বেগ কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"5"},{"key":"c","text":"4"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HP1.7.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 4) and not exists (select 1 from questions x where x.body = $j$একটি ছোট গোলক সান্দ্র তরলে প্রান্তিক বেগে পড়ছে। একই উপাদানের 2 গুণ ব্যাসার্ধের গোলকের প্রান্তিক বেগ কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.7.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = 2r²(ρ−σ)g/(9η) ∝ r²।
→ 4 গুণ।

অন্যগুলো কেন নয়:
- **ক:** v ∝ r²।
- **খ:** A common slip value — recheck each step.
- **ঘ:** ওজন ∝ r³, কিন্তু সান্দ্র বল ∝ r।

> স্টোকসের সূত্র: F = 6πηrv।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ছোট গোলক সান্দ্র তরলে প্রান্তিক বেগে পড়ছে। একই উপাদানের 4 গুণ ব্যাসার্ধের গোলকের প্রান্তিক বেগ কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"32"},{"key":"c","text":"4"},{"key":"d","text":"64"}]$j$::jsonb, 'engine:HP1.7.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 4) and not exists (select 1 from questions x where x.body = $j$একটি ছোট গোলক সান্দ্র তরলে প্রান্তিক বেগে পড়ছে। একই উপাদানের 4 গুণ ব্যাসার্ধের গোলকের প্রান্তিক বেগ কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.7.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = 2r²(ρ−σ)g/(9η) ∝ r²।
→ 16 গুণ।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** v ∝ r²।
- **ঘ:** ওজন ∝ r³, কিন্তু সান্দ্র বল ∝ r।

> স্টোকসের সূত্র: F = 6πηrv।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ছোট গোলক সান্দ্র তরলে প্রান্তিক বেগে পড়ছে। একই উপাদানের 4 গুণ ব্যাসার্ধের গোলকের প্রান্তিক বেগ কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"32"},{"key":"b","text":"64"},{"key":"c","text":"4"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:HP1.7.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 4) and not exists (select 1 from questions x where x.body = $j$একটি ছোট গোলক সান্দ্র তরলে প্রান্তিক বেগে পড়ছে। একই উপাদানের 4 গুণ ব্যাসার্ধের গোলকের প্রান্তিক বেগ কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.7.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = 2r²(ρ−σ)g/(9η) ∝ r²।
→ 16 গুণ।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** ওজন ∝ r³, কিন্তু সান্দ্র বল ∝ r।
- **গ:** v ∝ r²।

> স্টোকসের সূত্র: F = 6πηrv।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ছোট গোলক সান্দ্র তরলে প্রান্তিক বেগে পড়ছে। একই উপাদানের 4 গুণ ব্যাসার্ধের গোলকের প্রান্তিক বেগ কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"32"},{"key":"c","text":"64"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:HP1.7.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 4) and not exists (select 1 from questions x where x.body = $j$একটি ছোট গোলক সান্দ্র তরলে প্রান্তিক বেগে পড়ছে। একই উপাদানের 4 গুণ ব্যাসার্ধের গোলকের প্রান্তিক বেগ কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.7.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = 2r²(ρ−σ)g/(9η) ∝ r²।
→ 16 গুণ।

অন্যগুলো কেন নয়:
- **ক:** v ∝ r²।
- **খ:** A common slip value — recheck each step.
- **গ:** ওজন ∝ r³, কিন্তু সান্দ্র বল ∝ r।

> স্টোকসের সূত্র: F = 6πηrv।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ছোট গোলক সান্দ্র তরলে প্রান্তিক বেগে পড়ছে। একই উপাদানের 3 গুণ ব্যাসার্ধের গোলকের প্রান্তিক বেগ কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"18"},{"key":"b","text":"3"},{"key":"c","text":"9"},{"key":"d","text":"27"}]$j$::jsonb, 'engine:HP1.7.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 4) and not exists (select 1 from questions x where x.body = $j$একটি ছোট গোলক সান্দ্র তরলে প্রান্তিক বেগে পড়ছে। একই উপাদানের 3 গুণ ব্যাসার্ধের গোলকের প্রান্তিক বেগ কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.7.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = 2r²(ρ−σ)g/(9η) ∝ r²।
→ 9 গুণ।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** v ∝ r²।
- **ঘ:** ওজন ∝ r³, কিন্তু সান্দ্র বল ∝ r।

> স্টোকসের সূত্র: F = 6πηrv।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ছোট গোলক সান্দ্র তরলে প্রান্তিক বেগে পড়ছে। একই উপাদানের 4 গুণ ব্যাসার্ধের গোলকের প্রান্তিক বেগ কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"64"},{"key":"b","text":"4"},{"key":"c","text":"32"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:HP1.7.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 4) and not exists (select 1 from questions x where x.body = $j$একটি ছোট গোলক সান্দ্র তরলে প্রান্তিক বেগে পড়ছে। একই উপাদানের 4 গুণ ব্যাসার্ধের গোলকের প্রান্তিক বেগ কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.7.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = 2r²(ρ−σ)g/(9η) ∝ r²।
→ 16 গুণ।

অন্যগুলো কেন নয়:
- **ক:** ওজন ∝ r³, কিন্তু সান্দ্র বল ∝ r।
- **খ:** v ∝ r²।
- **গ:** A common slip value — recheck each step.

> স্টোকসের সূত্র: F = 6πηrv।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ছোট গোলক সান্দ্র তরলে প্রান্তিক বেগে পড়ছে। একই উপাদানের 2 গুণ ব্যাসার্ধের গোলকের প্রান্তিক বেগ কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"8"},{"key":"c","text":"4"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HP1.7.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 4) and not exists (select 1 from questions x where x.body = $j$একটি ছোট গোলক সান্দ্র তরলে প্রান্তিক বেগে পড়ছে। একই উপাদানের 2 গুণ ব্যাসার্ধের গোলকের প্রান্তিক বেগ কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.7.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = 2r²(ρ−σ)g/(9η) ∝ r²।
→ 4 গুণ।

অন্যগুলো কেন নয়:
- **ক:** v ∝ r²।
- **খ:** ওজন ∝ r³, কিন্তু সান্দ্র বল ∝ r।
- **ঘ:** A common slip value — recheck each step.

> স্টোকসের সূত্র: F = 6πηrv।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ছোট গোলক সান্দ্র তরলে প্রান্তিক বেগে পড়ছে। একই উপাদানের 4 গুণ ব্যাসার্ধের গোলকের প্রান্তিক বেগ কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"4"},{"key":"c","text":"64"},{"key":"d","text":"32"}]$j$::jsonb, 'engine:HP1.7.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 4) and not exists (select 1 from questions x where x.body = $j$একটি ছোট গোলক সান্দ্র তরলে প্রান্তিক বেগে পড়ছে। একই উপাদানের 4 গুণ ব্যাসার্ধের গোলকের প্রান্তিক বেগ কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.7.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = 2r²(ρ−σ)g/(9η) ∝ r²।
→ 16 গুণ।

অন্যগুলো কেন নয়:
- **খ:** v ∝ r²।
- **গ:** ওজন ∝ r³, কিন্তু সান্দ্র বল ∝ r।
- **ঘ:** A common slip value — recheck each step.

> স্টোকসের সূত্র: F = 6πηrv।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ছোট গোলক সান্দ্র তরলে প্রান্তিক বেগে পড়ছে। একই উপাদানের 2 গুণ ব্যাসার্ধের গোলকের প্রান্তিক বেগ কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"8"},{"key":"c","text":"2"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HP1.7.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 4) and not exists (select 1 from questions x where x.body = $j$একটি ছোট গোলক সান্দ্র তরলে প্রান্তিক বেগে পড়ছে। একই উপাদানের 2 গুণ ব্যাসার্ধের গোলকের প্রান্তিক বেগ কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.7.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = 2r²(ρ−σ)g/(9η) ∝ r²।
→ 4 গুণ।

অন্যগুলো কেন নয়:
- **খ:** ওজন ∝ r³, কিন্তু সান্দ্র বল ∝ r।
- **গ:** v ∝ r²।
- **ঘ:** A common slip value — recheck each step.

> স্টোকসের সূত্র: F = 6πηrv।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ছোট গোলক সান্দ্র তরলে প্রান্তিক বেগে পড়ছে। একই উপাদানের 3 গুণ ব্যাসার্ধের গোলকের প্রান্তিক বেগ কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"27"},{"key":"c","text":"18"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:HP1.7.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 4) and not exists (select 1 from questions x where x.body = $j$একটি ছোট গোলক সান্দ্র তরলে প্রান্তিক বেগে পড়ছে। একই উপাদানের 3 গুণ ব্যাসার্ধের গোলকের প্রান্তিক বেগ কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.7.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = 2r²(ρ−σ)g/(9η) ∝ r²।
→ 9 গুণ।

অন্যগুলো কেন নয়:
- **ক:** v ∝ r²।
- **খ:** ওজন ∝ r³, কিন্তু সান্দ্র বল ∝ r।
- **গ:** A common slip value — recheck each step.

> স্টোকসের সূত্র: F = 6πηrv।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.7.5.t010', pg_temp.tid('phy1', 7, 5), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.7.5.t010","topic":5,"level":2,"vars":{"rho":{"set":[800,1000]},"r":{"set":[0.1,0.2,0.25,0.5]}},"variants":[{"stems":["একটি তরলের পৃষ্ঠটান 0.049 N/m ও ঘনত্ব {rho} kg/m³। স্পর্শ কোণ 0° হলে {r} mm ব্যাসার্ধের কৈশিক নলে তরল কত cm উঠবে? (g = 9.8 m/s²)"],"answer":"1000/(r*rho)","format":"dec2","distractors":[{"expr":"500/(r*rho)","why":"h = 2T/(rρg)।"},{"expr":"10/(r*rho)","why":"m → cm।"},{"expr":"2000/(r*rho)","why":"ব্যাস নয়, ব্যাসার্ধ।"}],"solution":["h = 2T cosθ/(rρg) = 2×0.049/({r}×10⁻³×{rho}×9.8) m।","= {=1000/(r*rho)} cm।"],"unit":"cm"}],"concept":["h ∝ 1/r — সরু নলে বেশি ওঠে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তরলের পৃষ্ঠটান 0.049 N/m ও ঘনত্ব 800 kg/m³। স্পর্শ কোণ 0° হলে 0.1 mm ব্যাসার্ধের কৈশিক নলে তরল কত cm উঠবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12.51 cm"},{"key":"b","text":"6.25 cm"},{"key":"c","text":"12.5 cm"},{"key":"d","text":"25 cm"}]$j$::jsonb, 'engine:HP1.7.5.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$একটি তরলের পৃষ্ঠটান 0.049 N/m ও ঘনত্ব 800 kg/m³। স্পর্শ কোণ 0° হলে 0.1 mm ব্যাসার্ধের কৈশিক নলে তরল কত cm উঠবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.7.5.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$h = 2T cosθ/(rρg) = 2×0.049/(0.1×10⁻³×800×9.8) m।
= 12.5 cm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** h = 2T/(rρg)।
- **ঘ:** ব্যাস নয়, ব্যাসার্ধ।

> h ∝ 1/r — সরু নলে বেশি ওঠে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তরলের পৃষ্ঠটান 0.049 N/m ও ঘনত্ব 800 kg/m³। স্পর্শ কোণ 0° হলে 0.25 mm ব্যাসার্ধের কৈশিক নলে তরল কত cm উঠবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.05 cm"},{"key":"b","text":"10 cm"},{"key":"c","text":"5 cm"},{"key":"d","text":"2.5 cm"}]$j$::jsonb, 'engine:HP1.7.5.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$একটি তরলের পৃষ্ঠটান 0.049 N/m ও ঘনত্ব 800 kg/m³। স্পর্শ কোণ 0° হলে 0.25 mm ব্যাসার্ধের কৈশিক নলে তরল কত cm উঠবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.7.5.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$h = 2T cosθ/(rρg) = 2×0.049/(0.25×10⁻³×800×9.8) m।
= 5 cm।

অন্যগুলো কেন নয়:
- **ক:** m → cm।
- **খ:** ব্যাস নয়, ব্যাসার্ধ।
- **ঘ:** h = 2T/(rρg)।

> h ∝ 1/r — সরু নলে বেশি ওঠে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তরলের পৃষ্ঠটান 0.049 N/m ও ঘনত্ব 1000 kg/m³। স্পর্শ কোণ 0° হলে 0.1 mm ব্যাসার্ধের কৈশিক নলে তরল কত cm উঠবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.1 cm"},{"key":"b","text":"5 cm"},{"key":"c","text":"20 cm"},{"key":"d","text":"10 cm"}]$j$::jsonb, 'engine:HP1.7.5.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$একটি তরলের পৃষ্ঠটান 0.049 N/m ও ঘনত্ব 1000 kg/m³। স্পর্শ কোণ 0° হলে 0.1 mm ব্যাসার্ধের কৈশিক নলে তরল কত cm উঠবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.7.5.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$h = 2T cosθ/(rρg) = 2×0.049/(0.1×10⁻³×1000×9.8) m।
= 10 cm।

অন্যগুলো কেন নয়:
- **ক:** m → cm।
- **খ:** h = 2T/(rρg)।
- **গ:** ব্যাস নয়, ব্যাসার্ধ।

> h ∝ 1/r — সরু নলে বেশি ওঠে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তরলের পৃষ্ঠটান 0.049 N/m ও ঘনত্ব 1000 kg/m³। স্পর্শ কোণ 0° হলে 0.25 mm ব্যাসার্ধের কৈশিক নলে তরল কত cm উঠবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.04 cm"},{"key":"b","text":"8 cm"},{"key":"c","text":"4 cm"},{"key":"d","text":"2 cm"}]$j$::jsonb, 'engine:HP1.7.5.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$একটি তরলের পৃষ্ঠটান 0.049 N/m ও ঘনত্ব 1000 kg/m³। স্পর্শ কোণ 0° হলে 0.25 mm ব্যাসার্ধের কৈশিক নলে তরল কত cm উঠবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.7.5.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$h = 2T cosθ/(rρg) = 2×0.049/(0.25×10⁻³×1000×9.8) m।
= 4 cm।

অন্যগুলো কেন নয়:
- **ক:** m → cm।
- **খ:** ব্যাস নয়, ব্যাসার্ধ।
- **ঘ:** h = 2T/(rρg)।

> h ∝ 1/r — সরু নলে বেশি ওঠে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তরলের পৃষ্ঠটান 0.049 N/m ও ঘনত্ব 1000 kg/m³। স্পর্শ কোণ 0° হলে 0.2 mm ব্যাসার্ধের কৈশিক নলে তরল কত cm উঠবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.05 cm"},{"key":"b","text":"10 cm"},{"key":"c","text":"5 cm"},{"key":"d","text":"2.5 cm"}]$j$::jsonb, 'engine:HP1.7.5.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$একটি তরলের পৃষ্ঠটান 0.049 N/m ও ঘনত্ব 1000 kg/m³। স্পর্শ কোণ 0° হলে 0.2 mm ব্যাসার্ধের কৈশিক নলে তরল কত cm উঠবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.7.5.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$h = 2T cosθ/(rρg) = 2×0.049/(0.2×10⁻³×1000×9.8) m।
= 5 cm।

অন্যগুলো কেন নয়:
- **ক:** m → cm।
- **খ:** ব্যাস নয়, ব্যাসার্ধ।
- **ঘ:** h = 2T/(rρg)।

> h ∝ 1/r — সরু নলে বেশি ওঠে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তরলের পৃষ্ঠটান 0.049 N/m ও ঘনত্ব 1000 kg/m³। স্পর্শ কোণ 0° হলে 0.25 mm ব্যাসার্ধের কৈশিক নলে তরল কত cm উঠবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8 cm"},{"key":"b","text":"4 cm"},{"key":"c","text":"2 cm"},{"key":"d","text":"0.04 cm"}]$j$::jsonb, 'engine:HP1.7.5.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$একটি তরলের পৃষ্ঠটান 0.049 N/m ও ঘনত্ব 1000 kg/m³। স্পর্শ কোণ 0° হলে 0.25 mm ব্যাসার্ধের কৈশিক নলে তরল কত cm উঠবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.7.5.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$h = 2T cosθ/(rρg) = 2×0.049/(0.25×10⁻³×1000×9.8) m।
= 4 cm।

অন্যগুলো কেন নয়:
- **ক:** ব্যাস নয়, ব্যাসার্ধ।
- **গ:** h = 2T/(rρg)।
- **ঘ:** m → cm।

> h ∝ 1/r — সরু নলে বেশি ওঠে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তরলের পৃষ্ঠটান 0.049 N/m ও ঘনত্ব 1000 kg/m³। স্পর্শ কোণ 0° হলে 0.1 mm ব্যাসার্ধের কৈশিক নলে তরল কত cm উঠবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20 cm"},{"key":"b","text":"5 cm"},{"key":"c","text":"0.1 cm"},{"key":"d","text":"10 cm"}]$j$::jsonb, 'engine:HP1.7.5.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$একটি তরলের পৃষ্ঠটান 0.049 N/m ও ঘনত্ব 1000 kg/m³। স্পর্শ কোণ 0° হলে 0.1 mm ব্যাসার্ধের কৈশিক নলে তরল কত cm উঠবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.7.5.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$h = 2T cosθ/(rρg) = 2×0.049/(0.1×10⁻³×1000×9.8) m।
= 10 cm।

অন্যগুলো কেন নয়:
- **ক:** ব্যাস নয়, ব্যাসার্ধ।
- **খ:** h = 2T/(rρg)।
- **গ:** m → cm।

> h ∝ 1/r — সরু নলে বেশি ওঠে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তরলের পৃষ্ঠটান 0.049 N/m ও ঘনত্ব 1000 kg/m³। স্পর্শ কোণ 0° হলে 0.5 mm ব্যাসার্ধের কৈশিক নলে তরল কত cm উঠবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 cm"},{"key":"b","text":"1 cm"},{"key":"c","text":"0.02 cm"},{"key":"d","text":"4 cm"}]$j$::jsonb, 'engine:HP1.7.5.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$একটি তরলের পৃষ্ঠটান 0.049 N/m ও ঘনত্ব 1000 kg/m³। স্পর্শ কোণ 0° হলে 0.5 mm ব্যাসার্ধের কৈশিক নলে তরল কত cm উঠবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.7.5.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$h = 2T cosθ/(rρg) = 2×0.049/(0.5×10⁻³×1000×9.8) m।
= 2 cm।

অন্যগুলো কেন নয়:
- **খ:** h = 2T/(rρg)।
- **গ:** m → cm।
- **ঘ:** ব্যাস নয়, ব্যাসার্ধ।

> h ∝ 1/r — সরু নলে বেশি ওঠে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তরলের পৃষ্ঠটান 0.049 N/m ও ঘনত্ব 800 kg/m³। স্পর্শ কোণ 0° হলে 0.2 mm ব্যাসার্ধের কৈশিক নলে তরল কত cm উঠবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6.26 cm"},{"key":"b","text":"6.25 cm"},{"key":"c","text":"12.5 cm"},{"key":"d","text":"6.24 cm"}]$j$::jsonb, 'engine:HP1.7.5.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$একটি তরলের পৃষ্ঠটান 0.049 N/m ও ঘনত্ব 800 kg/m³। স্পর্শ কোণ 0° হলে 0.2 mm ব্যাসার্ধের কৈশিক নলে তরল কত cm উঠবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.7.5.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$h = 2T cosθ/(rρg) = 2×0.049/(0.2×10⁻³×800×9.8) m।
= 6.25 cm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** ব্যাস নয়, ব্যাসার্ধ।
- **ঘ:** A common slip value — recheck each step.

> h ∝ 1/r — সরু নলে বেশি ওঠে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তরলের পৃষ্ঠটান 0.049 N/m ও ঘনত্ব 800 kg/m³। স্পর্শ কোণ 0° হলে 0.2 mm ব্যাসার্ধের কৈশিক নলে তরল কত cm উঠবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6.26 cm"},{"key":"b","text":"6.24 cm"},{"key":"c","text":"6.25 cm"},{"key":"d","text":"12.5 cm"}]$j$::jsonb, 'engine:HP1.7.5.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$একটি তরলের পৃষ্ঠটান 0.049 N/m ও ঘনত্ব 800 kg/m³। স্পর্শ কোণ 0° হলে 0.2 mm ব্যাসার্ধের কৈশিক নলে তরল কত cm উঠবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.7.5.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$h = 2T cosθ/(rρg) = 2×0.049/(0.2×10⁻³×800×9.8) m।
= 6.25 cm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **ঘ:** ব্যাস নয়, ব্যাসার্ধ।

> h ∝ 1/r — সরু নলে বেশি ওঠে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.7.5.t011', pg_temp.tid('phy1', 7, 5), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.7.5.t011","topic":5,"level":2,"vars":{"T":{"set":[0.03,0.05,0.07]},"r":{"set":[1,2,5]}},"variants":[{"stems":["{r} mm ব্যাসার্ধের একটি সাবানের বুদবুদের পৃষ্ঠটান {T} N/m। বুদবুদের ভেতর ও বাইরের চাপের পার্থক্য কত Pa?"],"answer":"4*T/(r*1e-3)","format":"int","distractors":[{"expr":"2*T/(r*1e-3)","why":"বুদবুদের দুটি পৃষ্ঠ → 4T/r।"},{"expr":"4*T/r","why":"mm → m।"},{"expr":"8*T/(r*1e-3)","why":"4T/r।"}],"solution":["সাবানের বুদবুদের দুই পৃষ্ঠ → ΔP = 4T/r।","= 4×{T}/({r}×10⁻³) = {=4*T/(r*1e-3)} Pa।"],"unit":"Pa"}],"concept":["তরলের ফোঁটায় ΔP = 2T/r, বুদবুদে 4T/r।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 mm ব্যাসার্ধের একটি সাবানের বুদবুদের পৃষ্ঠটান 0.03 N/m। বুদবুদের ভেতর ও বাইরের চাপের পার্থক্য কত Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12 Pa"},{"key":"b","text":"25 Pa"},{"key":"c","text":"24 Pa"},{"key":"d","text":"48 Pa"}]$j$::jsonb, 'engine:HP1.7.5.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$5 mm ব্যাসার্ধের একটি সাবানের বুদবুদের পৃষ্ঠটান 0.03 N/m। বুদবুদের ভেতর ও বাইরের চাপের পার্থক্য কত Pa?$j$ and x.source_note = 'engine:HP1.7.5.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সাবানের বুদবুদের দুই পৃষ্ঠ → ΔP = 4T/r।
= 4×0.03/(5×10⁻³) = 24 Pa।

অন্যগুলো কেন নয়:
- **ক:** বুদবুদের দুটি পৃষ্ঠ → 4T/r।
- **খ:** A common slip value — recheck each step.
- **ঘ:** 4T/r।

> তরলের ফোঁটায় ΔP = 2T/r, বুদবুদে 4T/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 mm ব্যাসার্ধের একটি সাবানের বুদবুদের পৃষ্ঠটান 0.07 N/m। বুদবুদের ভেতর ও বাইরের চাপের পার্থক্য কত Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"140 Pa"},{"key":"b","text":"280 Pa"},{"key":"c","text":"560 Pa"},{"key":"d","text":"281 Pa"}]$j$::jsonb, 'engine:HP1.7.5.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$1 mm ব্যাসার্ধের একটি সাবানের বুদবুদের পৃষ্ঠটান 0.07 N/m। বুদবুদের ভেতর ও বাইরের চাপের পার্থক্য কত Pa?$j$ and x.source_note = 'engine:HP1.7.5.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সাবানের বুদবুদের দুই পৃষ্ঠ → ΔP = 4T/r।
= 4×0.07/(1×10⁻³) = 280 Pa।

অন্যগুলো কেন নয়:
- **ক:** বুদবুদের দুটি পৃষ্ঠ → 4T/r।
- **গ:** 4T/r।
- **ঘ:** A common slip value — recheck each step.

> তরলের ফোঁটায় ΔP = 2T/r, বুদবুদে 4T/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 mm ব্যাসার্ধের একটি সাবানের বুদবুদের পৃষ্ঠটান 0.05 N/m। বুদবুদের ভেতর ও বাইরের চাপের পার্থক্য কত Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100 Pa"},{"key":"b","text":"200 Pa"},{"key":"c","text":"50 Pa"},{"key":"d","text":"101 Pa"}]$j$::jsonb, 'engine:HP1.7.5.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$2 mm ব্যাসার্ধের একটি সাবানের বুদবুদের পৃষ্ঠটান 0.05 N/m। বুদবুদের ভেতর ও বাইরের চাপের পার্থক্য কত Pa?$j$ and x.source_note = 'engine:HP1.7.5.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সাবানের বুদবুদের দুই পৃষ্ঠ → ΔP = 4T/r।
= 4×0.05/(2×10⁻³) = 100 Pa।

অন্যগুলো কেন নয়:
- **খ:** 4T/r।
- **গ:** বুদবুদের দুটি পৃষ্ঠ → 4T/r।
- **ঘ:** A common slip value — recheck each step.

> তরলের ফোঁটায় ΔP = 2T/r, বুদবুদে 4T/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 mm ব্যাসার্ধের একটি সাবানের বুদবুদের পৃষ্ঠটান 0.03 N/m। বুদবুদের ভেতর ও বাইরের চাপের পার্থক্য কত Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"120 Pa"},{"key":"b","text":"60 Pa"},{"key":"c","text":"30 Pa"},{"key":"d","text":"61 Pa"}]$j$::jsonb, 'engine:HP1.7.5.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$2 mm ব্যাসার্ধের একটি সাবানের বুদবুদের পৃষ্ঠটান 0.03 N/m। বুদবুদের ভেতর ও বাইরের চাপের পার্থক্য কত Pa?$j$ and x.source_note = 'engine:HP1.7.5.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সাবানের বুদবুদের দুই পৃষ্ঠ → ΔP = 4T/r।
= 4×0.03/(2×10⁻³) = 60 Pa।

অন্যগুলো কেন নয়:
- **ক:** 4T/r।
- **গ:** বুদবুদের দুটি পৃষ্ঠ → 4T/r।
- **ঘ:** A common slip value — recheck each step.

> তরলের ফোঁটায় ΔP = 2T/r, বুদবুদে 4T/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 mm ব্যাসার্ধের একটি সাবানের বুদবুদের পৃষ্ঠটান 0.05 N/m। বুদবুদের ভেতর ও বাইরের চাপের পার্থক্য কত Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"40 Pa"},{"key":"b","text":"41 Pa"},{"key":"c","text":"20 Pa"},{"key":"d","text":"80 Pa"}]$j$::jsonb, 'engine:HP1.7.5.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$5 mm ব্যাসার্ধের একটি সাবানের বুদবুদের পৃষ্ঠটান 0.05 N/m। বুদবুদের ভেতর ও বাইরের চাপের পার্থক্য কত Pa?$j$ and x.source_note = 'engine:HP1.7.5.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সাবানের বুদবুদের দুই পৃষ্ঠ → ΔP = 4T/r।
= 4×0.05/(5×10⁻³) = 40 Pa।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** বুদবুদের দুটি পৃষ্ঠ → 4T/r।
- **ঘ:** 4T/r।

> তরলের ফোঁটায় ΔP = 2T/r, বুদবুদে 4T/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 mm ব্যাসার্ধের একটি সাবানের বুদবুদের পৃষ্ঠটান 0.05 N/m। বুদবুদের ভেতর ও বাইরের চাপের পার্থক্য কত Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"200 Pa"},{"key":"b","text":"201 Pa"},{"key":"c","text":"100 Pa"},{"key":"d","text":"400 Pa"}]$j$::jsonb, 'engine:HP1.7.5.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$1 mm ব্যাসার্ধের একটি সাবানের বুদবুদের পৃষ্ঠটান 0.05 N/m। বুদবুদের ভেতর ও বাইরের চাপের পার্থক্য কত Pa?$j$ and x.source_note = 'engine:HP1.7.5.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সাবানের বুদবুদের দুই পৃষ্ঠ → ΔP = 4T/r।
= 4×0.05/(1×10⁻³) = 200 Pa।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** বুদবুদের দুটি পৃষ্ঠ → 4T/r।
- **ঘ:** 4T/r।

> তরলের ফোঁটায় ΔP = 2T/r, বুদবুদে 4T/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 mm ব্যাসার্ধের একটি সাবানের বুদবুদের পৃষ্ঠটান 0.07 N/m। বুদবুদের ভেতর ও বাইরের চাপের পার্থক্য কত Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"280 Pa"},{"key":"b","text":"560 Pa"},{"key":"c","text":"140 Pa"},{"key":"d","text":"281 Pa"}]$j$::jsonb, 'engine:HP1.7.5.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$1 mm ব্যাসার্ধের একটি সাবানের বুদবুদের পৃষ্ঠটান 0.07 N/m। বুদবুদের ভেতর ও বাইরের চাপের পার্থক্য কত Pa?$j$ and x.source_note = 'engine:HP1.7.5.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সাবানের বুদবুদের দুই পৃষ্ঠ → ΔP = 4T/r।
= 4×0.07/(1×10⁻³) = 280 Pa।

অন্যগুলো কেন নয়:
- **খ:** 4T/r।
- **গ:** বুদবুদের দুটি পৃষ্ঠ → 4T/r।
- **ঘ:** A common slip value — recheck each step.

> তরলের ফোঁটায় ΔP = 2T/r, বুদবুদে 4T/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 mm ব্যাসার্ধের একটি সাবানের বুদবুদের পৃষ্ঠটান 0.07 N/m। বুদবুদের ভেতর ও বাইরের চাপের পার্থক্য কত Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"281 Pa"},{"key":"b","text":"560 Pa"},{"key":"c","text":"280 Pa"},{"key":"d","text":"140 Pa"}]$j$::jsonb, 'engine:HP1.7.5.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$1 mm ব্যাসার্ধের একটি সাবানের বুদবুদের পৃষ্ঠটান 0.07 N/m। বুদবুদের ভেতর ও বাইরের চাপের পার্থক্য কত Pa?$j$ and x.source_note = 'engine:HP1.7.5.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সাবানের বুদবুদের দুই পৃষ্ঠ → ΔP = 4T/r।
= 4×0.07/(1×10⁻³) = 280 Pa।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** 4T/r।
- **ঘ:** বুদবুদের দুটি পৃষ্ঠ → 4T/r।

> তরলের ফোঁটায় ΔP = 2T/r, বুদবুদে 4T/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 mm ব্যাসার্ধের একটি সাবানের বুদবুদের পৃষ্ঠটান 0.03 N/m। বুদবুদের ভেতর ও বাইরের চাপের পার্থক্য কত Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12 Pa"},{"key":"b","text":"48 Pa"},{"key":"c","text":"25 Pa"},{"key":"d","text":"24 Pa"}]$j$::jsonb, 'engine:HP1.7.5.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$5 mm ব্যাসার্ধের একটি সাবানের বুদবুদের পৃষ্ঠটান 0.03 N/m। বুদবুদের ভেতর ও বাইরের চাপের পার্থক্য কত Pa?$j$ and x.source_note = 'engine:HP1.7.5.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সাবানের বুদবুদের দুই পৃষ্ঠ → ΔP = 4T/r।
= 4×0.03/(5×10⁻³) = 24 Pa।

অন্যগুলো কেন নয়:
- **ক:** বুদবুদের দুটি পৃষ্ঠ → 4T/r।
- **খ:** 4T/r।
- **গ:** A common slip value — recheck each step.

> তরলের ফোঁটায় ΔP = 2T/r, বুদবুদে 4T/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 mm ব্যাসার্ধের একটি সাবানের বুদবুদের পৃষ্ঠটান 0.03 N/m। বুদবুদের ভেতর ও বাইরের চাপের পার্থক্য কত Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"30 Pa"},{"key":"b","text":"60 Pa"},{"key":"c","text":"61 Pa"},{"key":"d","text":"120 Pa"}]$j$::jsonb, 'engine:HP1.7.5.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$2 mm ব্যাসার্ধের একটি সাবানের বুদবুদের পৃষ্ঠটান 0.03 N/m। বুদবুদের ভেতর ও বাইরের চাপের পার্থক্য কত Pa?$j$ and x.source_note = 'engine:HP1.7.5.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সাবানের বুদবুদের দুই পৃষ্ঠ → ΔP = 4T/r।
= 4×0.03/(2×10⁻³) = 60 Pa।

অন্যগুলো কেন নয়:
- **ক:** বুদবুদের দুটি পৃষ্ঠ → 4T/r।
- **গ:** A common slip value — recheck each step.
- **ঘ:** 4T/r।

> তরলের ফোঁটায় ΔP = 2T/r, বুদবুদে 4T/r।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.7.1.p010', pg_temp.tid('phy1', 7, 1), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HP1.7.1.p010","topic":1,"level":2,"stems":{"pick_true":["স্থিতিস্থাপকতা সম্পর্কে কোনটি সঠিক?"],"pick_false":["স্থিতিস্থাপকতা সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"স্থিতিস্থাপক সীমার মধ্যে পীড়ন বিকৃতির সমানুপাতিক।","why":"হুকের সূত্র।"},{"text":"বিকৃতির কোনো একক নেই।","why":"দৈর্ঘ্যের অনুপাত।"},{"text":"রাবারের চেয়ে ইস্পাত বেশি স্থিতিস্থাপক।","why":"Y বেশি।"},{"text":"পীড়নের একক ও চাপের একক একই।","why":"N/m²।"}],"false":[{"text":"বিকৃতির একক N/m²।","why":"বিকৃতি মাত্রাহীন।"},{"text":"রাবার ইস্পাতের চেয়ে বেশি স্থিতিস্থাপক।","why":"ইস্পাত বেশি।"},{"text":"স্থিতিস্থাপক সীমা পেরোলেও বস্তু আগের আকারে ফেরে।","why":"স্থায়ী বিকৃতি হয়।"},{"text":"ইয়ং গুণাঙ্ক বলের উপর নির্ভর করে।","why":"উপাদানের ধর্ম।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থিতিস্থাপকতা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"পীড়নের একক ও চাপের একক একই।"},{"key":"b","text":"রাবার ইস্পাতের চেয়ে বেশি স্থিতিস্থাপক।"},{"key":"c","text":"বিকৃতির কোনো একক নেই।"},{"key":"d","text":"স্থিতিস্থাপক সীমার মধ্যে পীড়ন বিকৃতির সমানুপাতিক।"}]$j$::jsonb, 'engine:HP1.7.1.p010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 1) and not exists (select 1 from questions x where x.body = $j$স্থিতিস্থাপকতা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.7.1.p010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: ইস্পাত বেশি।

অন্যগুলো কেন নয়:
- **ক:** True: N/m²।
- **গ:** True: দৈর্ঘ্যের অনুপাত।
- **ঘ:** True: হুকের সূত্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থিতিস্থাপকতা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"স্থিতিস্থাপক সীমার মধ্যে পীড়ন বিকৃতির সমানুপাতিক।"},{"key":"b","text":"রাবার ইস্পাতের চেয়ে বেশি স্থিতিস্থাপক।"},{"key":"c","text":"বিকৃতির কোনো একক নেই।"},{"key":"d","text":"রাবারের চেয়ে ইস্পাত বেশি স্থিতিস্থাপক।"}]$j$::jsonb, 'engine:HP1.7.1.p010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 1) and not exists (select 1 from questions x where x.body = $j$স্থিতিস্থাপকতা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.7.1.p010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: ইস্পাত বেশি।

অন্যগুলো কেন নয়:
- **ক:** True: হুকের সূত্র।
- **গ:** True: দৈর্ঘ্যের অনুপাত।
- **ঘ:** True: Y বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থিতিস্থাপকতা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"স্থিতিস্থাপক সীমার মধ্যে পীড়ন বিকৃতির সমানুপাতিক।"},{"key":"b","text":"বিকৃতির একক N/m²।"},{"key":"c","text":"ইয়ং গুণাঙ্ক বলের উপর নির্ভর করে।"},{"key":"d","text":"রাবার ইস্পাতের চেয়ে বেশি স্থিতিস্থাপক।"}]$j$::jsonb, 'engine:HP1.7.1.p010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 1) and not exists (select 1 from questions x where x.body = $j$স্থিতিস্থাপকতা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.7.1.p010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: হুকের সূত্র।

অন্যগুলো কেন নয়:
- **খ:** False: বিকৃতি মাত্রাহীন।
- **গ:** False: উপাদানের ধর্ম।
- **ঘ:** False: ইস্পাত বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থিতিস্থাপকতা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"পীড়নের একক ও চাপের একক একই।"},{"key":"b","text":"রাবারের চেয়ে ইস্পাত বেশি স্থিতিস্থাপক।"},{"key":"c","text":"বিকৃতির কোনো একক নেই।"},{"key":"d","text":"স্থিতিস্থাপক সীমা পেরোলেও বস্তু আগের আকারে ফেরে।"}]$j$::jsonb, 'engine:HP1.7.1.p010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 1) and not exists (select 1 from questions x where x.body = $j$স্থিতিস্থাপকতা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.7.1.p010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: স্থায়ী বিকৃতি হয়।

অন্যগুলো কেন নয়:
- **ক:** True: N/m²।
- **খ:** True: Y বেশি।
- **গ:** True: দৈর্ঘ্যের অনুপাত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থিতিস্থাপকতা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"স্থিতিস্থাপক সীমার মধ্যে পীড়ন বিকৃতির সমানুপাতিক।"},{"key":"b","text":"বিকৃতির কোনো একক নেই।"},{"key":"c","text":"বিকৃতির একক N/m²।"},{"key":"d","text":"রাবারের চেয়ে ইস্পাত বেশি স্থিতিস্থাপক।"}]$j$::jsonb, 'engine:HP1.7.1.p010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 1) and not exists (select 1 from questions x where x.body = $j$স্থিতিস্থাপকতা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.7.1.p010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: বিকৃতি মাত্রাহীন।

অন্যগুলো কেন নয়:
- **ক:** True: হুকের সূত্র।
- **খ:** True: দৈর্ঘ্যের অনুপাত।
- **ঘ:** True: Y বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থিতিস্থাপকতা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"পীড়নের একক ও চাপের একক একই।"},{"key":"b","text":"বিকৃতির কোনো একক নেই।"},{"key":"c","text":"রাবার ইস্পাতের চেয়ে বেশি স্থিতিস্থাপক।"},{"key":"d","text":"রাবারের চেয়ে ইস্পাত বেশি স্থিতিস্থাপক।"}]$j$::jsonb, 'engine:HP1.7.1.p010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 1) and not exists (select 1 from questions x where x.body = $j$স্থিতিস্থাপকতা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.7.1.p010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: ইস্পাত বেশি।

অন্যগুলো কেন নয়:
- **ক:** True: N/m²।
- **খ:** True: দৈর্ঘ্যের অনুপাত।
- **ঘ:** True: Y বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থিতিস্থাপকতা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"রাবারের চেয়ে ইস্পাত বেশি স্থিতিস্থাপক।"},{"key":"b","text":"রাবার ইস্পাতের চেয়ে বেশি স্থিতিস্থাপক।"},{"key":"c","text":"বিকৃতির একক N/m²।"},{"key":"d","text":"ইয়ং গুণাঙ্ক বলের উপর নির্ভর করে।"}]$j$::jsonb, 'engine:HP1.7.1.p010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 1) and not exists (select 1 from questions x where x.body = $j$স্থিতিস্থাপকতা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.7.1.p010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Y বেশি।

অন্যগুলো কেন নয়:
- **খ:** False: ইস্পাত বেশি।
- **গ:** False: বিকৃতি মাত্রাহীন।
- **ঘ:** False: উপাদানের ধর্ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থিতিস্থাপকতা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"রাবার ইস্পাতের চেয়ে বেশি স্থিতিস্থাপক।"},{"key":"b","text":"বিকৃতির কোনো একক নেই।"},{"key":"c","text":"স্থিতিস্থাপক সীমা পেরোলেও বস্তু আগের আকারে ফেরে।"},{"key":"d","text":"ইয়ং গুণাঙ্ক বলের উপর নির্ভর করে।"}]$j$::jsonb, 'engine:HP1.7.1.p010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 1) and not exists (select 1 from questions x where x.body = $j$স্থিতিস্থাপকতা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.7.1.p010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: দৈর্ঘ্যের অনুপাত।

অন্যগুলো কেন নয়:
- **ক:** False: ইস্পাত বেশি।
- **গ:** False: স্থায়ী বিকৃতি হয়।
- **ঘ:** False: উপাদানের ধর্ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থিতিস্থাপকতা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ইয়ং গুণাঙ্ক বলের উপর নির্ভর করে।"},{"key":"b","text":"রাবার ইস্পাতের চেয়ে বেশি স্থিতিস্থাপক।"},{"key":"c","text":"রাবারের চেয়ে ইস্পাত বেশি স্থিতিস্থাপক।"},{"key":"d","text":"স্থিতিস্থাপক সীমা পেরোলেও বস্তু আগের আকারে ফেরে।"}]$j$::jsonb, 'engine:HP1.7.1.p010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 1) and not exists (select 1 from questions x where x.body = $j$স্থিতিস্থাপকতা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.7.1.p010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Y বেশি।

অন্যগুলো কেন নয়:
- **ক:** False: উপাদানের ধর্ম।
- **খ:** False: ইস্পাত বেশি।
- **ঘ:** False: স্থায়ী বিকৃতি হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থিতিস্থাপকতা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বিকৃতির একক N/m²।"},{"key":"b","text":"পীড়নের একক ও চাপের একক একই।"},{"key":"c","text":"বিকৃতির কোনো একক নেই।"},{"key":"d","text":"স্থিতিস্থাপক সীমার মধ্যে পীড়ন বিকৃতির সমানুপাতিক।"}]$j$::jsonb, 'engine:HP1.7.1.p010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 1) and not exists (select 1 from questions x where x.body = $j$স্থিতিস্থাপকতা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.7.1.p010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: বিকৃতি মাত্রাহীন।

অন্যগুলো কেন নয়:
- **খ:** True: N/m²।
- **গ:** True: দৈর্ঘ্যের অনুপাত।
- **ঘ:** True: হুকের সূত্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থিতিস্থাপকতা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ইয়ং গুণাঙ্ক বলের উপর নির্ভর করে।"},{"key":"b","text":"বিকৃতির একক N/m²।"},{"key":"c","text":"স্থিতিস্থাপক সীমা পেরোলেও বস্তু আগের আকারে ফেরে।"},{"key":"d","text":"পীড়নের একক ও চাপের একক একই।"}]$j$::jsonb, 'engine:HP1.7.1.p010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 1) and not exists (select 1 from questions x where x.body = $j$স্থিতিস্থাপকতা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.7.1.p010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: N/m²।

অন্যগুলো কেন নয়:
- **ক:** False: উপাদানের ধর্ম।
- **খ:** False: বিকৃতি মাত্রাহীন।
- **গ:** False: স্থায়ী বিকৃতি হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থিতিস্থাপকতা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"স্থিতিস্থাপক সীমার মধ্যে পীড়ন বিকৃতির সমানুপাতিক।"},{"key":"b","text":"ইয়ং গুণাঙ্ক বলের উপর নির্ভর করে।"},{"key":"c","text":"রাবারের চেয়ে ইস্পাত বেশি স্থিতিস্থাপক।"},{"key":"d","text":"বিকৃতির কোনো একক নেই।"}]$j$::jsonb, 'engine:HP1.7.1.p010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 1) and not exists (select 1 from questions x where x.body = $j$স্থিতিস্থাপকতা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.7.1.p010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: উপাদানের ধর্ম।

অন্যগুলো কেন নয়:
- **ক:** True: হুকের সূত্র।
- **গ:** True: Y বেশি।
- **ঘ:** True: দৈর্ঘ্যের অনুপাত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থিতিস্থাপকতা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"স্থিতিস্থাপক সীমার মধ্যে পীড়ন বিকৃতির সমানুপাতিক।"},{"key":"b","text":"স্থিতিস্থাপক সীমা পেরোলেও বস্তু আগের আকারে ফেরে।"},{"key":"c","text":"ইয়ং গুণাঙ্ক বলের উপর নির্ভর করে।"},{"key":"d","text":"রাবার ইস্পাতের চেয়ে বেশি স্থিতিস্থাপক।"}]$j$::jsonb, 'engine:HP1.7.1.p010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 1) and not exists (select 1 from questions x where x.body = $j$স্থিতিস্থাপকতা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.7.1.p010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: হুকের সূত্র।

অন্যগুলো কেন নয়:
- **খ:** False: স্থায়ী বিকৃতি হয়।
- **গ:** False: উপাদানের ধর্ম।
- **ঘ:** False: ইস্পাত বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থিতিস্থাপকতা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"স্থিতিস্থাপক সীমা পেরোলেও বস্তু আগের আকারে ফেরে।"},{"key":"b","text":"বিকৃতির একক N/m²।"},{"key":"c","text":"স্থিতিস্থাপক সীমার মধ্যে পীড়ন বিকৃতির সমানুপাতিক।"},{"key":"d","text":"রাবার ইস্পাতের চেয়ে বেশি স্থিতিস্থাপক।"}]$j$::jsonb, 'engine:HP1.7.1.p010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 1) and not exists (select 1 from questions x where x.body = $j$স্থিতিস্থাপকতা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.7.1.p010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: হুকের সূত্র।

অন্যগুলো কেন নয়:
- **ক:** False: স্থায়ী বিকৃতি হয়।
- **খ:** False: বিকৃতি মাত্রাহীন।
- **ঘ:** False: ইস্পাত বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থিতিস্থাপকতা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"রাবারের চেয়ে ইস্পাত বেশি স্থিতিস্থাপক।"},{"key":"b","text":"বিকৃতির কোনো একক নেই।"},{"key":"c","text":"পীড়নের একক ও চাপের একক একই।"},{"key":"d","text":"ইয়ং গুণাঙ্ক বলের উপর নির্ভর করে।"}]$j$::jsonb, 'engine:HP1.7.1.p010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 1) and not exists (select 1 from questions x where x.body = $j$স্থিতিস্থাপকতা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.7.1.p010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: উপাদানের ধর্ম।

অন্যগুলো কেন নয়:
- **ক:** True: Y বেশি।
- **খ:** True: দৈর্ঘ্যের অনুপাত।
- **গ:** True: N/m²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থিতিস্থাপকতা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বিকৃতির কোনো একক নেই।"},{"key":"b","text":"পীড়নের একক ও চাপের একক একই।"},{"key":"c","text":"রাবারের চেয়ে ইস্পাত বেশি স্থিতিস্থাপক।"},{"key":"d","text":"ইয়ং গুণাঙ্ক বলের উপর নির্ভর করে।"}]$j$::jsonb, 'engine:HP1.7.1.p010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 1) and not exists (select 1 from questions x where x.body = $j$স্থিতিস্থাপকতা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.7.1.p010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: উপাদানের ধর্ম।

অন্যগুলো কেন নয়:
- **ক:** True: দৈর্ঘ্যের অনুপাত।
- **খ:** True: N/m²।
- **গ:** True: Y বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থিতিস্থাপকতা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"স্থিতিস্থাপক সীমা পেরোলেও বস্তু আগের আকারে ফেরে।"},{"key":"b","text":"রাবার ইস্পাতের চেয়ে বেশি স্থিতিস্থাপক।"},{"key":"c","text":"পীড়নের একক ও চাপের একক একই।"},{"key":"d","text":"বিকৃতির একক N/m²।"}]$j$::jsonb, 'engine:HP1.7.1.p010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 1) and not exists (select 1 from questions x where x.body = $j$স্থিতিস্থাপকতা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.7.1.p010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: N/m²।

অন্যগুলো কেন নয়:
- **ক:** False: স্থায়ী বিকৃতি হয়।
- **খ:** False: ইস্পাত বেশি।
- **ঘ:** False: বিকৃতি মাত্রাহীন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থিতিস্থাপকতা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"রাবার ইস্পাতের চেয়ে বেশি স্থিতিস্থাপক।"},{"key":"b","text":"পীড়নের একক ও চাপের একক একই।"},{"key":"c","text":"স্থিতিস্থাপক সীমা পেরোলেও বস্তু আগের আকারে ফেরে।"},{"key":"d","text":"বিকৃতির একক N/m²।"}]$j$::jsonb, 'engine:HP1.7.1.p010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 1) and not exists (select 1 from questions x where x.body = $j$স্থিতিস্থাপকতা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.7.1.p010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: N/m²।

অন্যগুলো কেন নয়:
- **ক:** False: ইস্পাত বেশি।
- **গ:** False: স্থায়ী বিকৃতি হয়।
- **ঘ:** False: বিকৃতি মাত্রাহীন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থিতিস্থাপকতা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"রাবারের চেয়ে ইস্পাত বেশি স্থিতিস্থাপক।"},{"key":"b","text":"ইয়ং গুণাঙ্ক বলের উপর নির্ভর করে।"},{"key":"c","text":"রাবার ইস্পাতের চেয়ে বেশি স্থিতিস্থাপক।"},{"key":"d","text":"স্থিতিস্থাপক সীমা পেরোলেও বস্তু আগের আকারে ফেরে।"}]$j$::jsonb, 'engine:HP1.7.1.p010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 1) and not exists (select 1 from questions x where x.body = $j$স্থিতিস্থাপকতা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.7.1.p010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Y বেশি।

অন্যগুলো কেন নয়:
- **খ:** False: উপাদানের ধর্ম।
- **গ:** False: ইস্পাত বেশি।
- **ঘ:** False: স্থায়ী বিকৃতি হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থিতিস্থাপকতা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"রাবার ইস্পাতের চেয়ে বেশি স্থিতিস্থাপক।"},{"key":"b","text":"পীড়নের একক ও চাপের একক একই।"},{"key":"c","text":"স্থিতিস্থাপক সীমা পেরোলেও বস্তু আগের আকারে ফেরে।"},{"key":"d","text":"ইয়ং গুণাঙ্ক বলের উপর নির্ভর করে।"}]$j$::jsonb, 'engine:HP1.7.1.p010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 1) and not exists (select 1 from questions x where x.body = $j$স্থিতিস্থাপকতা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.7.1.p010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: N/m²।

অন্যগুলো কেন নয়:
- **ক:** False: ইস্পাত বেশি।
- **গ:** False: স্থায়ী বিকৃতি হয়।
- **ঘ:** False: উপাদানের ধর্ম।$j$ from q;
-- next chapter

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.8.2.t010', pg_temp.tid('phy1', 8, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.8.2.t010","topic":2,"level":2,"vars":{"L":{"set":[1,2.25,4,6.25]}},"variants":[{"stems":["একটি সরল দোলকের কার্যকর দৈর্ঘ্য {L} m। দোলনকাল কত s? (g = π² m/s² ধরো)"],"answer":"2*sqrt(L)","format":"int","distractors":[{"expr":"sqrt(L)","why":"T = 2π√(L/g) = 2√L।"},{"expr":"2*L","why":"বর্গমূল নিতে হবে।"},{"expr":"4*sqrt(L)","why":"2π/π = 2।"}],"solution":["T = 2π√(L/π²) = 2√L।","= 2 × √{L} = {=2*sqrt(L)} s।"],"unit":"s"}],"concept":["g = π² ধরলে সেকেন্ড দোলকের দৈর্ঘ্য 1 m।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সরল দোলকের কার্যকর দৈর্ঘ্য 4 m। দোলনকাল কত s? (g = π² m/s² ধরো)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8 s"},{"key":"b","text":"2 s"},{"key":"c","text":"4 s"},{"key":"d","text":"5 s"}]$j$::jsonb, 'engine:HP1.8.2.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি সরল দোলকের কার্যকর দৈর্ঘ্য 4 m। দোলনকাল কত s? (g = π² m/s² ধরো)$j$ and x.source_note = 'engine:HP1.8.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T = 2π√(L/π²) = 2√L।
= 2 × √4 = 4 s।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নিতে হবে।
- **খ:** T = 2π√(L/g) = 2√L।
- **ঘ:** A common slip value — recheck each step.

> g = π² ধরলে সেকেন্ড দোলকের দৈর্ঘ্য 1 m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সরল দোলকের কার্যকর দৈর্ঘ্য 4 m। দোলনকাল কত s? (g = π² m/s² ধরো)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 s"},{"key":"b","text":"4 s"},{"key":"c","text":"8 s"},{"key":"d","text":"2 s"}]$j$::jsonb, 'engine:HP1.8.2.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি সরল দোলকের কার্যকর দৈর্ঘ্য 4 m। দোলনকাল কত s? (g = π² m/s² ধরো)$j$ and x.source_note = 'engine:HP1.8.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T = 2π√(L/π²) = 2√L।
= 2 × √4 = 4 s।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** বর্গমূল নিতে হবে।
- **ঘ:** T = 2π√(L/g) = 2√L।

> g = π² ধরলে সেকেন্ড দোলকের দৈর্ঘ্য 1 m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সরল দোলকের কার্যকর দৈর্ঘ্য 4 m। দোলনকাল কত s? (g = π² m/s² ধরো)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 s"},{"key":"b","text":"8 s"},{"key":"c","text":"2 s"},{"key":"d","text":"4 s"}]$j$::jsonb, 'engine:HP1.8.2.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি সরল দোলকের কার্যকর দৈর্ঘ্য 4 m। দোলনকাল কত s? (g = π² m/s² ধরো)$j$ and x.source_note = 'engine:HP1.8.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T = 2π√(L/π²) = 2√L।
= 2 × √4 = 4 s।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** বর্গমূল নিতে হবে।
- **গ:** T = 2π√(L/g) = 2√L।

> g = π² ধরলে সেকেন্ড দোলকের দৈর্ঘ্য 1 m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সরল দোলকের কার্যকর দৈর্ঘ্য 2.25 m। দোলনকাল কত s? (g = π² m/s² ধরো)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6 s"},{"key":"b","text":"4 s"},{"key":"c","text":"2 s"},{"key":"d","text":"3 s"}]$j$::jsonb, 'engine:HP1.8.2.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি সরল দোলকের কার্যকর দৈর্ঘ্য 2.25 m। দোলনকাল কত s? (g = π² m/s² ধরো)$j$ and x.source_note = 'engine:HP1.8.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T = 2π√(L/π²) = 2√L।
= 2 × √2.25 = 3 s।

অন্যগুলো কেন নয়:
- **ক:** 2π/π = 2।
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> g = π² ধরলে সেকেন্ড দোলকের দৈর্ঘ্য 1 m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সরল দোলকের কার্যকর দৈর্ঘ্য 6.25 m। দোলনকাল কত s? (g = π² m/s² ধরো)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 s"},{"key":"b","text":"6 s"},{"key":"c","text":"5 s"},{"key":"d","text":"10 s"}]$j$::jsonb, 'engine:HP1.8.2.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি সরল দোলকের কার্যকর দৈর্ঘ্য 6.25 m। দোলনকাল কত s? (g = π² m/s² ধরো)$j$ and x.source_note = 'engine:HP1.8.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T = 2π√(L/π²) = 2√L।
= 2 × √6.25 = 5 s।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **ঘ:** 2π/π = 2।

> g = π² ধরলে সেকেন্ড দোলকের দৈর্ঘ্য 1 m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সরল দোলকের কার্যকর দৈর্ঘ্য 6.25 m। দোলনকাল কত s? (g = π² m/s² ধরো)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 s"},{"key":"b","text":"10 s"},{"key":"c","text":"6 s"},{"key":"d","text":"4 s"}]$j$::jsonb, 'engine:HP1.8.2.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি সরল দোলকের কার্যকর দৈর্ঘ্য 6.25 m। দোলনকাল কত s? (g = π² m/s² ধরো)$j$ and x.source_note = 'engine:HP1.8.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T = 2π√(L/π²) = 2√L।
= 2 × √6.25 = 5 s।

অন্যগুলো কেন নয়:
- **খ:** 2π/π = 2।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> g = π² ধরলে সেকেন্ড দোলকের দৈর্ঘ্য 1 m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সরল দোলকের কার্যকর দৈর্ঘ্য 6.25 m। দোলনকাল কত s? (g = π² m/s² ধরো)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 s"},{"key":"b","text":"6 s"},{"key":"c","text":"10 s"},{"key":"d","text":"4 s"}]$j$::jsonb, 'engine:HP1.8.2.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি সরল দোলকের কার্যকর দৈর্ঘ্য 6.25 m। দোলনকাল কত s? (g = π² m/s² ধরো)$j$ and x.source_note = 'engine:HP1.8.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T = 2π√(L/π²) = 2√L।
= 2 × √6.25 = 5 s।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** 2π/π = 2।
- **ঘ:** A common slip value — recheck each step.

> g = π² ধরলে সেকেন্ড দোলকের দৈর্ঘ্য 1 m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সরল দোলকের কার্যকর দৈর্ঘ্য 4 m। দোলনকাল কত s? (g = π² m/s² ধরো)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 s"},{"key":"b","text":"5 s"},{"key":"c","text":"4 s"},{"key":"d","text":"8 s"}]$j$::jsonb, 'engine:HP1.8.2.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি সরল দোলকের কার্যকর দৈর্ঘ্য 4 m। দোলনকাল কত s? (g = π² m/s² ধরো)$j$ and x.source_note = 'engine:HP1.8.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T = 2π√(L/π²) = 2√L।
= 2 × √4 = 4 s।

অন্যগুলো কেন নয়:
- **ক:** T = 2π√(L/g) = 2√L।
- **খ:** A common slip value — recheck each step.
- **ঘ:** বর্গমূল নিতে হবে।

> g = π² ধরলে সেকেন্ড দোলকের দৈর্ঘ্য 1 m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সরল দোলকের কার্যকর দৈর্ঘ্য 1 m। দোলনকাল কত s? (g = π² m/s² ধরো)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 s"},{"key":"b","text":"2 s"},{"key":"c","text":"3 s"},{"key":"d","text":"1 s"}]$j$::jsonb, 'engine:HP1.8.2.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি সরল দোলকের কার্যকর দৈর্ঘ্য 1 m। দোলনকাল কত s? (g = π² m/s² ধরো)$j$ and x.source_note = 'engine:HP1.8.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T = 2π√(L/π²) = 2√L।
= 2 × √1 = 2 s।

অন্যগুলো কেন নয়:
- **ক:** 2π/π = 2।
- **গ:** A common slip value — recheck each step.
- **ঘ:** T = 2π√(L/g) = 2√L।

> g = π² ধরলে সেকেন্ড দোলকের দৈর্ঘ্য 1 m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সরল দোলকের কার্যকর দৈর্ঘ্য 6.25 m। দোলনকাল কত s? (g = π² m/s² ধরো)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 s"},{"key":"b","text":"5 s"},{"key":"c","text":"6 s"},{"key":"d","text":"4 s"}]$j$::jsonb, 'engine:HP1.8.2.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি সরল দোলকের কার্যকর দৈর্ঘ্য 6.25 m। দোলনকাল কত s? (g = π² m/s² ধরো)$j$ and x.source_note = 'engine:HP1.8.2.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T = 2π√(L/π²) = 2√L।
= 2 × √6.25 = 5 s।

অন্যগুলো কেন নয়:
- **ক:** 2π/π = 2।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> g = π² ধরলে সেকেন্ড দোলকের দৈর্ঘ্য 1 m।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.8.2.t011', pg_temp.tid('phy1', 8, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.8.2.t011","topic":2,"level":2,"vars":{"k":{"set":[4,9,16]}},"variants":[{"stems":["একটি সরল দোলকের দৈর্ঘ্য {k} গুণ করলে দোলনকাল কত গুণ হবে?"],"answer":"sqrt(k)","format":"int","distractors":[{"expr":"k","why":"T ∝ √L।"},{"expr":"k*k","why":"T ∝ √L।"},{"expr":"1/sqrt(k)","why":"দৈর্ঘ্য বাড়লে T বাড়ে।"}],"solution":["T ∝ √L।","→ √{k} = {=sqrt(k)} গুণ।"]}],"concept":["T = 2π√(L/g)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সরল দোলকের দৈর্ঘ্য 16 গুণ করলে দোলনকাল কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"256"},{"key":"b","text":"8"},{"key":"c","text":"4"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:HP1.8.2.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি সরল দোলকের দৈর্ঘ্য 16 গুণ করলে দোলনকাল কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.8.2.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T ∝ √L।
→ √16 = 4 গুণ।

অন্যগুলো কেন নয়:
- **ক:** T ∝ √L।
- **খ:** A common slip value — recheck each step.
- **ঘ:** T ∝ √L।

> T = 2π√(L/g)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সরল দোলকের দৈর্ঘ্য 4 গুণ করলে দোলনকাল কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"4"},{"key":"c","text":"2"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HP1.8.2.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি সরল দোলকের দৈর্ঘ্য 4 গুণ করলে দোলনকাল কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.8.2.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T ∝ √L।
→ √4 = 2 গুণ।

অন্যগুলো কেন নয়:
- **ক:** T ∝ √L।
- **খ:** T ∝ √L।
- **ঘ:** A common slip value — recheck each step.

> T = 2π√(L/g)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সরল দোলকের দৈর্ঘ্য 4 গুণ করলে দোলনকাল কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"16"},{"key":"c","text":"2"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HP1.8.2.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি সরল দোলকের দৈর্ঘ্য 4 গুণ করলে দোলনকাল কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.8.2.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T ∝ √L।
→ √4 = 2 গুণ।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** T ∝ √L।
- **ঘ:** T ∝ √L।

> T = 2π√(L/g)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সরল দোলকের দৈর্ঘ্য 9 গুণ করলে দোলনকাল কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"81"},{"key":"b","text":"9"},{"key":"c","text":"6"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HP1.8.2.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি সরল দোলকের দৈর্ঘ্য 9 গুণ করলে দোলনকাল কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.8.2.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T ∝ √L।
→ √9 = 3 গুণ।

অন্যগুলো কেন নয়:
- **ক:** T ∝ √L।
- **খ:** T ∝ √L।
- **গ:** A common slip value — recheck each step.

> T = 2π√(L/g)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সরল দোলকের দৈর্ঘ্য 16 গুণ করলে দোলনকাল কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"8"},{"key":"c","text":"256"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HP1.8.2.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি সরল দোলকের দৈর্ঘ্য 16 গুণ করলে দোলনকাল কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.8.2.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T ∝ √L।
→ √16 = 4 গুণ।

অন্যগুলো কেন নয়:
- **ক:** T ∝ √L।
- **খ:** A common slip value — recheck each step.
- **গ:** T ∝ √L।

> T = 2π√(L/g)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সরল দোলকের দৈর্ঘ্য 9 গুণ করলে দোলনকাল কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9"},{"key":"b","text":"81"},{"key":"c","text":"3"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HP1.8.2.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি সরল দোলকের দৈর্ঘ্য 9 গুণ করলে দোলনকাল কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.8.2.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T ∝ √L।
→ √9 = 3 গুণ।

অন্যগুলো কেন নয়:
- **ক:** T ∝ √L।
- **খ:** T ∝ √L।
- **ঘ:** A common slip value — recheck each step.

> T = 2π√(L/g)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সরল দোলকের দৈর্ঘ্য 16 গুণ করলে দোলনকাল কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"4"},{"key":"c","text":"8"},{"key":"d","text":"256"}]$j$::jsonb, 'engine:HP1.8.2.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি সরল দোলকের দৈর্ঘ্য 16 গুণ করলে দোলনকাল কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.8.2.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T ∝ √L।
→ √16 = 4 গুণ।

অন্যগুলো কেন নয়:
- **ক:** T ∝ √L।
- **গ:** A common slip value — recheck each step.
- **ঘ:** T ∝ √L।

> T = 2π√(L/g)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সরল দোলকের দৈর্ঘ্য 9 গুণ করলে দোলনকাল কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"81"},{"key":"b","text":"3"},{"key":"c","text":"6"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:HP1.8.2.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি সরল দোলকের দৈর্ঘ্য 9 গুণ করলে দোলনকাল কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.8.2.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T ∝ √L।
→ √9 = 3 গুণ।

অন্যগুলো কেন নয়:
- **ক:** T ∝ √L।
- **গ:** A common slip value — recheck each step.
- **ঘ:** T ∝ √L।

> T = 2π√(L/g)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সরল দোলকের দৈর্ঘ্য 16 গুণ করলে দোলনকাল কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"256"},{"key":"b","text":"16"},{"key":"c","text":"4"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HP1.8.2.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি সরল দোলকের দৈর্ঘ্য 16 গুণ করলে দোলনকাল কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.8.2.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T ∝ √L।
→ √16 = 4 গুণ।

অন্যগুলো কেন নয়:
- **ক:** T ∝ √L।
- **খ:** T ∝ √L।
- **ঘ:** A common slip value — recheck each step.

> T = 2π√(L/g)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সরল দোলকের দৈর্ঘ্য 16 গুণ করলে দোলনকাল কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"256"},{"key":"c","text":"16"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HP1.8.2.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি সরল দোলকের দৈর্ঘ্য 16 গুণ করলে দোলনকাল কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.8.2.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T ∝ √L।
→ √16 = 4 গুণ।

অন্যগুলো কেন নয়:
- **খ:** T ∝ √L।
- **গ:** T ∝ √L।
- **ঘ:** A common slip value — recheck each step.

> T = 2π√(L/g)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.8.3.t010', pg_temp.tid('phy1', 8, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.8.3.t010","topic":3,"level":2,"vars":{"m":{"set":[0.25,1,4]},"k":{"set":[16,36,64,100]}},"variants":[{"stems":["k = {k} N/m স্প্রিংয়ে {m} kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত rad/s?"],"answer":"sqrt(k/m)","format":"int","distractors":[{"expr":"sqrt(k*m)","why":"ω = √(k/m)।"},{"expr":"k/m","why":"বর্গমূল নিতে হবে।"},{"expr":"2*sqrt(k/m)","why":"অতিরিক্ত 2।"}],"solution":["ω = √(k/m) = √({k}/{m})।","= {=sqrt(k/m)} rad/s।"],"unit":"rad/s"}],"concept":["ω = √(k/m), T = 2π/ω।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$k = 64 N/m স্প্রিংয়ে 0.25 kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত rad/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"256 rad/s"},{"key":"b","text":"32 rad/s"},{"key":"c","text":"16 rad/s"},{"key":"d","text":"4 rad/s"}]$j$::jsonb, 'engine:HP1.8.3.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$k = 64 N/m স্প্রিংয়ে 0.25 kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত rad/s?$j$ and x.source_note = 'engine:HP1.8.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ω = √(k/m) = √(64/0.25)।
= 16 rad/s।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নিতে হবে।
- **খ:** অতিরিক্ত 2।
- **ঘ:** ω = √(k/m)।

> ω = √(k/m), T = 2π/ω।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$k = 64 N/m স্প্রিংয়ে 4 kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত rad/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 rad/s"},{"key":"b","text":"8 rad/s"},{"key":"c","text":"2 rad/s"},{"key":"d","text":"16 rad/s"}]$j$::jsonb, 'engine:HP1.8.3.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$k = 64 N/m স্প্রিংয়ে 4 kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত rad/s?$j$ and x.source_note = 'engine:HP1.8.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ω = √(k/m) = √(64/4)।
= 4 rad/s।

অন্যগুলো কেন নয়:
- **খ:** অতিরিক্ত 2।
- **গ:** A common slip value — recheck each step.
- **ঘ:** ω = √(k/m)।

> ω = √(k/m), T = 2π/ω।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$k = 100 N/m স্প্রিংয়ে 4 kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত rad/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"25 rad/s"},{"key":"b","text":"20 rad/s"},{"key":"c","text":"10 rad/s"},{"key":"d","text":"5 rad/s"}]$j$::jsonb, 'engine:HP1.8.3.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$k = 100 N/m স্প্রিংয়ে 4 kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত rad/s?$j$ and x.source_note = 'engine:HP1.8.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ω = √(k/m) = √(100/4)।
= 5 rad/s।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নিতে হবে।
- **খ:** ω = √(k/m)।
- **গ:** অতিরিক্ত 2।

> ω = √(k/m), T = 2π/ω।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$k = 64 N/m স্প্রিংয়ে 0.25 kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত rad/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"256 rad/s"},{"key":"b","text":"4 rad/s"},{"key":"c","text":"16 rad/s"},{"key":"d","text":"32 rad/s"}]$j$::jsonb, 'engine:HP1.8.3.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$k = 64 N/m স্প্রিংয়ে 0.25 kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত rad/s?$j$ and x.source_note = 'engine:HP1.8.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ω = √(k/m) = √(64/0.25)।
= 16 rad/s।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নিতে হবে।
- **খ:** ω = √(k/m)।
- **ঘ:** অতিরিক্ত 2।

> ω = √(k/m), T = 2π/ω।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$k = 100 N/m স্প্রিংয়ে 4 kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত rad/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"25 rad/s"},{"key":"b","text":"10 rad/s"},{"key":"c","text":"20 rad/s"},{"key":"d","text":"5 rad/s"}]$j$::jsonb, 'engine:HP1.8.3.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$k = 100 N/m স্প্রিংয়ে 4 kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত rad/s?$j$ and x.source_note = 'engine:HP1.8.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ω = √(k/m) = √(100/4)।
= 5 rad/s।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নিতে হবে।
- **খ:** অতিরিক্ত 2।
- **গ:** ω = √(k/m)।

> ω = √(k/m), T = 2π/ω।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$k = 64 N/m স্প্রিংয়ে 4 kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত rad/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 rad/s"},{"key":"b","text":"2 rad/s"},{"key":"c","text":"8 rad/s"},{"key":"d","text":"16 rad/s"}]$j$::jsonb, 'engine:HP1.8.3.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$k = 64 N/m স্প্রিংয়ে 4 kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত rad/s?$j$ and x.source_note = 'engine:HP1.8.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ω = √(k/m) = √(64/4)।
= 4 rad/s।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** অতিরিক্ত 2।
- **ঘ:** ω = √(k/m)।

> ω = √(k/m), T = 2π/ω।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$k = 100 N/m স্প্রিংয়ে 0.25 kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত rad/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20 rad/s"},{"key":"b","text":"40 rad/s"},{"key":"c","text":"5 rad/s"},{"key":"d","text":"400 rad/s"}]$j$::jsonb, 'engine:HP1.8.3.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$k = 100 N/m স্প্রিংয়ে 0.25 kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত rad/s?$j$ and x.source_note = 'engine:HP1.8.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ω = √(k/m) = √(100/0.25)।
= 20 rad/s।

অন্যগুলো কেন নয়:
- **খ:** অতিরিক্ত 2।
- **গ:** ω = √(k/m)।
- **ঘ:** বর্গমূল নিতে হবে।

> ω = √(k/m), T = 2π/ω।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$k = 36 N/m স্প্রিংয়ে 4 kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত rad/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12 rad/s"},{"key":"b","text":"3 rad/s"},{"key":"c","text":"9 rad/s"},{"key":"d","text":"6 rad/s"}]$j$::jsonb, 'engine:HP1.8.3.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$k = 36 N/m স্প্রিংয়ে 4 kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত rad/s?$j$ and x.source_note = 'engine:HP1.8.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ω = √(k/m) = √(36/4)।
= 3 rad/s।

অন্যগুলো কেন নয়:
- **ক:** ω = √(k/m)।
- **গ:** বর্গমূল নিতে হবে।
- **ঘ:** অতিরিক্ত 2।

> ω = √(k/m), T = 2π/ω।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$k = 64 N/m স্প্রিংয়ে 1 kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত rad/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 rad/s"},{"key":"b","text":"8 rad/s"},{"key":"c","text":"16 rad/s"},{"key":"d","text":"64 rad/s"}]$j$::jsonb, 'engine:HP1.8.3.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$k = 64 N/m স্প্রিংয়ে 1 kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত rad/s?$j$ and x.source_note = 'engine:HP1.8.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ω = √(k/m) = √(64/1)।
= 8 rad/s।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** অতিরিক্ত 2।
- **ঘ:** বর্গমূল নিতে হবে।

> ω = √(k/m), T = 2π/ω।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$k = 64 N/m স্প্রিংয়ে 4 kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত rad/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8 rad/s"},{"key":"b","text":"2 rad/s"},{"key":"c","text":"4 rad/s"},{"key":"d","text":"16 rad/s"}]$j$::jsonb, 'engine:HP1.8.3.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$k = 64 N/m স্প্রিংয়ে 4 kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত rad/s?$j$ and x.source_note = 'engine:HP1.8.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ω = √(k/m) = √(64/4)।
= 4 rad/s।

অন্যগুলো কেন নয়:
- **ক:** অতিরিক্ত 2।
- **খ:** A common slip value — recheck each step.
- **ঘ:** ω = √(k/m)।

> ω = √(k/m), T = 2π/ω।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.8.4.t010', pg_temp.tid('phy1', 8, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.8.4.t010","topic":4,"level":2,"vars":{"k":{"set":[50,100,200]},"A":{"set":[2,4,5,10]}},"variants":[{"stems":["k = {k} N/m স্প্রিংয়ে আবদ্ধ বস্তু {A} cm বিস্তারে সরল ছন্দিত গতিতে দুলছে। মোট শক্তি কত J?"],"answer":"k*A*A/20000","format":"dec2","distractors":[{"expr":"k*A*A/10000","why":"E = ½kA²।"},{"expr":"k*A/200","why":"A² নিতে হবে।"},{"expr":"k*A*A/2","why":"cm → m।"}],"solution":["E = ½kA² = ½ × {k} × ({A}×10⁻²)²।","= {=k*A*A/20000} J।"],"unit":"J"}],"concept":["মোট শক্তি = ½kA², সব অবস্থানে ধ্রুব।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$k = 100 N/m স্প্রিংয়ে আবদ্ধ বস্তু 2 cm বিস্তারে সরল ছন্দিত গতিতে দুলছে। মোট শক্তি কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"200 J"},{"key":"b","text":"1 J"},{"key":"c","text":"0.02 J"},{"key":"d","text":"0.04 J"}]$j$::jsonb, 'engine:HP1.8.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 4) and not exists (select 1 from questions x where x.body = $j$k = 100 N/m স্প্রিংয়ে আবদ্ধ বস্তু 2 cm বিস্তারে সরল ছন্দিত গতিতে দুলছে। মোট শক্তি কত J?$j$ and x.source_note = 'engine:HP1.8.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E = ½kA² = ½ × 100 × (2×10⁻²)²।
= 0.02 J।

অন্যগুলো কেন নয়:
- **ক:** cm → m।
- **খ:** A² নিতে হবে।
- **ঘ:** E = ½kA²।

> মোট শক্তি = ½kA², সব অবস্থানে ধ্রুব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$k = 200 N/m স্প্রিংয়ে আবদ্ধ বস্তু 10 cm বিস্তারে সরল ছন্দিত গতিতে দুলছে। মোট শক্তি কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10000 J"},{"key":"b","text":"10 J"},{"key":"c","text":"1 J"},{"key":"d","text":"2 J"}]$j$::jsonb, 'engine:HP1.8.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 4) and not exists (select 1 from questions x where x.body = $j$k = 200 N/m স্প্রিংয়ে আবদ্ধ বস্তু 10 cm বিস্তারে সরল ছন্দিত গতিতে দুলছে। মোট শক্তি কত J?$j$ and x.source_note = 'engine:HP1.8.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E = ½kA² = ½ × 200 × (10×10⁻²)²।
= 1 J।

অন্যগুলো কেন নয়:
- **ক:** cm → m।
- **খ:** A² নিতে হবে।
- **ঘ:** E = ½kA²।

> মোট শক্তি = ½kA², সব অবস্থানে ধ্রুব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$k = 200 N/m স্প্রিংয়ে আবদ্ধ বস্তু 2 cm বিস্তারে সরল ছন্দিত গতিতে দুলছে। মোট শক্তি কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 J"},{"key":"b","text":"0.04 J"},{"key":"c","text":"400 J"},{"key":"d","text":"0.08 J"}]$j$::jsonb, 'engine:HP1.8.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 4) and not exists (select 1 from questions x where x.body = $j$k = 200 N/m স্প্রিংয়ে আবদ্ধ বস্তু 2 cm বিস্তারে সরল ছন্দিত গতিতে দুলছে। মোট শক্তি কত J?$j$ and x.source_note = 'engine:HP1.8.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E = ½kA² = ½ × 200 × (2×10⁻²)²।
= 0.04 J।

অন্যগুলো কেন নয়:
- **ক:** A² নিতে হবে।
- **গ:** cm → m।
- **ঘ:** E = ½kA²।

> মোট শক্তি = ½kA², সব অবস্থানে ধ্রুব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$k = 200 N/m স্প্রিংয়ে আবদ্ধ বস্তু 10 cm বিস্তারে সরল ছন্দিত গতিতে দুলছে। মোট শক্তি কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10000 J"},{"key":"b","text":"1 J"},{"key":"c","text":"10 J"},{"key":"d","text":"2 J"}]$j$::jsonb, 'engine:HP1.8.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 4) and not exists (select 1 from questions x where x.body = $j$k = 200 N/m স্প্রিংয়ে আবদ্ধ বস্তু 10 cm বিস্তারে সরল ছন্দিত গতিতে দুলছে। মোট শক্তি কত J?$j$ and x.source_note = 'engine:HP1.8.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E = ½kA² = ½ × 200 × (10×10⁻²)²।
= 1 J।

অন্যগুলো কেন নয়:
- **ক:** cm → m।
- **গ:** A² নিতে হবে।
- **ঘ:** E = ½kA²।

> মোট শক্তি = ½kA², সব অবস্থানে ধ্রুব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$k = 200 N/m স্প্রিংয়ে আবদ্ধ বস্তু 10 cm বিস্তারে সরল ছন্দিত গতিতে দুলছে। মোট শক্তি কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 J"},{"key":"b","text":"1 J"},{"key":"c","text":"10000 J"},{"key":"d","text":"10 J"}]$j$::jsonb, 'engine:HP1.8.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 4) and not exists (select 1 from questions x where x.body = $j$k = 200 N/m স্প্রিংয়ে আবদ্ধ বস্তু 10 cm বিস্তারে সরল ছন্দিত গতিতে দুলছে। মোট শক্তি কত J?$j$ and x.source_note = 'engine:HP1.8.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E = ½kA² = ½ × 200 × (10×10⁻²)²।
= 1 J।

অন্যগুলো কেন নয়:
- **ক:** E = ½kA²।
- **গ:** cm → m।
- **ঘ:** A² নিতে হবে।

> মোট শক্তি = ½kA², সব অবস্থানে ধ্রুব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$k = 50 N/m স্প্রিংয়ে আবদ্ধ বস্তু 4 cm বিস্তারে সরল ছন্দিত গতিতে দুলছে। মোট শক্তি কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.04 J"},{"key":"b","text":"400 J"},{"key":"c","text":"1 J"},{"key":"d","text":"0.08 J"}]$j$::jsonb, 'engine:HP1.8.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 4) and not exists (select 1 from questions x where x.body = $j$k = 50 N/m স্প্রিংয়ে আবদ্ধ বস্তু 4 cm বিস্তারে সরল ছন্দিত গতিতে দুলছে। মোট শক্তি কত J?$j$ and x.source_note = 'engine:HP1.8.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E = ½kA² = ½ × 50 × (4×10⁻²)²।
= 0.04 J।

অন্যগুলো কেন নয়:
- **খ:** cm → m।
- **গ:** A² নিতে হবে।
- **ঘ:** E = ½kA²।

> মোট শক্তি = ½kA², সব অবস্থানে ধ্রুব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$k = 100 N/m স্প্রিংয়ে আবদ্ধ বস্তু 4 cm বিস্তারে সরল ছন্দিত গতিতে দুলছে। মোট শক্তি কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.08 J"},{"key":"b","text":"0.16 J"},{"key":"c","text":"800 J"},{"key":"d","text":"2 J"}]$j$::jsonb, 'engine:HP1.8.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 4) and not exists (select 1 from questions x where x.body = $j$k = 100 N/m স্প্রিংয়ে আবদ্ধ বস্তু 4 cm বিস্তারে সরল ছন্দিত গতিতে দুলছে। মোট শক্তি কত J?$j$ and x.source_note = 'engine:HP1.8.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E = ½kA² = ½ × 100 × (4×10⁻²)²।
= 0.08 J।

অন্যগুলো কেন নয়:
- **খ:** E = ½kA²।
- **গ:** cm → m।
- **ঘ:** A² নিতে হবে।

> মোট শক্তি = ½kA², সব অবস্থানে ধ্রুব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$k = 200 N/m স্প্রিংয়ে আবদ্ধ বস্তু 2 cm বিস্তারে সরল ছন্দিত গতিতে দুলছে। মোট শক্তি কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.04 J"},{"key":"b","text":"0.08 J"},{"key":"c","text":"2 J"},{"key":"d","text":"400 J"}]$j$::jsonb, 'engine:HP1.8.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 4) and not exists (select 1 from questions x where x.body = $j$k = 200 N/m স্প্রিংয়ে আবদ্ধ বস্তু 2 cm বিস্তারে সরল ছন্দিত গতিতে দুলছে। মোট শক্তি কত J?$j$ and x.source_note = 'engine:HP1.8.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E = ½kA² = ½ × 200 × (2×10⁻²)²।
= 0.04 J।

অন্যগুলো কেন নয়:
- **খ:** E = ½kA²।
- **গ:** A² নিতে হবে।
- **ঘ:** cm → m।

> মোট শক্তি = ½kA², সব অবস্থানে ধ্রুব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$k = 50 N/m স্প্রিংয়ে আবদ্ধ বস্তু 2 cm বিস্তারে সরল ছন্দিত গতিতে দুলছে। মোট শক্তি কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100 J"},{"key":"b","text":"0.5 J"},{"key":"c","text":"0.01 J"},{"key":"d","text":"0.02 J"}]$j$::jsonb, 'engine:HP1.8.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 4) and not exists (select 1 from questions x where x.body = $j$k = 50 N/m স্প্রিংয়ে আবদ্ধ বস্তু 2 cm বিস্তারে সরল ছন্দিত গতিতে দুলছে। মোট শক্তি কত J?$j$ and x.source_note = 'engine:HP1.8.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E = ½kA² = ½ × 50 × (2×10⁻²)²।
= 0.01 J।

অন্যগুলো কেন নয়:
- **ক:** cm → m।
- **খ:** A² নিতে হবে।
- **ঘ:** E = ½kA²।

> মোট শক্তি = ½kA², সব অবস্থানে ধ্রুব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$k = 50 N/m স্প্রিংয়ে আবদ্ধ বস্তু 10 cm বিস্তারে সরল ছন্দিত গতিতে দুলছে। মোট শক্তি কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.5 J"},{"key":"b","text":"0.5 J"},{"key":"c","text":"0.25 J"},{"key":"d","text":"2500 J"}]$j$::jsonb, 'engine:HP1.8.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 4) and not exists (select 1 from questions x where x.body = $j$k = 50 N/m স্প্রিংয়ে আবদ্ধ বস্তু 10 cm বিস্তারে সরল ছন্দিত গতিতে দুলছে। মোট শক্তি কত J?$j$ and x.source_note = 'engine:HP1.8.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E = ½kA² = ½ × 50 × (10×10⁻²)²।
= 0.25 J।

অন্যগুলো কেন নয়:
- **ক:** A² নিতে হবে।
- **খ:** E = ½kA²।
- **ঘ:** cm → m।

> মোট শক্তি = ½kA², সব অবস্থানে ধ্রুব।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.8.1.q010', pg_temp.tid('phy1', 8, 1), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"HP1.8.1.q010","topic":1,"level":2,"stems":["সরল ছন্দিত স্পন্দনরত কণার সর্বোচ্চ বিস্তারে কোনটি সর্বোচ্চ?"],"options":["ত্বরণ","বেগ","গতিশক্তি","ভরবেগ"],"answer":0,"why_wrong":{"1":"প্রান্তে বেগ শূন্য।","2":"প্রান্তে গতিশক্তি শূন্য।","3":"বেগ শূন্য বলে ভরবেগও শূন্য।"},"explanation":["a = −ω²x, প্রান্তে |x| সর্বোচ্চ বলে ত্বরণ সর্বোচ্চ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দনরত কণার সর্বোচ্চ বিস্তারে কোনটি সর্বোচ্চ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"গতিশক্তি"},{"key":"b","text":"ত্বরণ"},{"key":"c","text":"বেগ"},{"key":"d","text":"ভরবেগ"}]$j$::jsonb, 'engine:HP1.8.1.q010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দনরত কণার সর্বোচ্চ বিস্তারে কোনটি সর্বোচ্চ?$j$ and x.source_note = 'engine:HP1.8.1.q010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a = −ω²x, প্রান্তে |x| সর্বোচ্চ বলে ত্বরণ সর্বোচ্চ।

অন্যগুলো কেন নয়:
- **ক:** প্রান্তে গতিশক্তি শূন্য।
- **গ:** প্রান্তে বেগ শূন্য।
- **ঘ:** বেগ শূন্য বলে ভরবেগও শূন্য।$j$ from q;
-- next chapter

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.10.1.t010', pg_temp.tid('phy1', 10, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.10.1.t010","topic":1,"level":2,"vars":{"P":{"set":[1,2,3]},"T1":{"set":[27,77,127]},"T2":{"set":[127,227,327]}},"variants":[{"stems":["একটি বদ্ধ পাত্রে গ্যাসের চাপ {T1} °C তাপমাত্রায় {P}×10⁵ Pa। আয়তন স্থির রেখে তাপমাত্রা {T2} °C করলে চাপ কত ×10⁵ Pa?"],"answer":"P*(T2+273)/(T1+273)","format":"dec2","distractors":[{"expr":"P*T2/T1","why":"কেলভিনে নিতে হবে।"},{"expr":"P*(T1+273)/(T2+273)","why":"P ∝ T।"},{"expr":"P","why":"তাপমাত্রা বাড়লে চাপ বাড়ে।"}],"solution":["P₂ = P₁T₂/T₁ = {P} × {=T2+273}/{=T1+273}।","= {=P*(T2+273)/(T1+273)|dec2}×10⁵ Pa।"],"unit":"×10⁵ Pa"}],"concept":["আয়তন স্থির: P ∝ T (কেলভিন)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বদ্ধ পাত্রে গ্যাসের চাপ 127 °C তাপমাত্রায় 1×10⁵ Pa। আয়তন স্থির রেখে তাপমাত্রা 227 °C করলে চাপ কত ×10⁵ Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.8 ×10⁵ Pa"},{"key":"b","text":"1 ×10⁵ Pa"},{"key":"c","text":"2.5 ×10⁵ Pa"},{"key":"d","text":"1.25 ×10⁵ Pa"}]$j$::jsonb, 'engine:HP1.10.1.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$একটি বদ্ধ পাত্রে গ্যাসের চাপ 127 °C তাপমাত্রায় 1×10⁵ Pa। আয়তন স্থির রেখে তাপমাত্রা 227 °C করলে চাপ কত ×10⁵ Pa?$j$ and x.source_note = 'engine:HP1.10.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P₂ = P₁T₂/T₁ = 1 × 500/400।
= 1.25×10⁵ Pa।

অন্যগুলো কেন নয়:
- **ক:** P ∝ T।
- **খ:** তাপমাত্রা বাড়লে চাপ বাড়ে।
- **গ:** A common slip value — recheck each step.

> আয়তন স্থির: P ∝ T (কেলভিন)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বদ্ধ পাত্রে গ্যাসের চাপ 127 °C তাপমাত্রায় 2×10⁵ Pa। আয়তন স্থির রেখে তাপমাত্রা 227 °C করলে চাপ কত ×10⁵ Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 ×10⁵ Pa"},{"key":"b","text":"1.6 ×10⁵ Pa"},{"key":"c","text":"2.5 ×10⁵ Pa"},{"key":"d","text":"5 ×10⁵ Pa"}]$j$::jsonb, 'engine:HP1.10.1.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$একটি বদ্ধ পাত্রে গ্যাসের চাপ 127 °C তাপমাত্রায় 2×10⁵ Pa। আয়তন স্থির রেখে তাপমাত্রা 227 °C করলে চাপ কত ×10⁵ Pa?$j$ and x.source_note = 'engine:HP1.10.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P₂ = P₁T₂/T₁ = 2 × 500/400।
= 2.5×10⁵ Pa।

অন্যগুলো কেন নয়:
- **ক:** তাপমাত্রা বাড়লে চাপ বাড়ে।
- **খ:** P ∝ T।
- **ঘ:** A common slip value — recheck each step.

> আয়তন স্থির: P ∝ T (কেলভিন)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বদ্ধ পাত্রে গ্যাসের চাপ 127 °C তাপমাত্রায় 1×10⁵ Pa। আয়তন স্থির রেখে তাপমাত্রা 227 °C করলে চাপ কত ×10⁵ Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.25 ×10⁵ Pa"},{"key":"b","text":"0.8 ×10⁵ Pa"},{"key":"c","text":"1 ×10⁵ Pa"},{"key":"d","text":"2.5 ×10⁵ Pa"}]$j$::jsonb, 'engine:HP1.10.1.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$একটি বদ্ধ পাত্রে গ্যাসের চাপ 127 °C তাপমাত্রায় 1×10⁵ Pa। আয়তন স্থির রেখে তাপমাত্রা 227 °C করলে চাপ কত ×10⁵ Pa?$j$ and x.source_note = 'engine:HP1.10.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P₂ = P₁T₂/T₁ = 1 × 500/400।
= 1.25×10⁵ Pa।

অন্যগুলো কেন নয়:
- **খ:** P ∝ T।
- **গ:** তাপমাত্রা বাড়লে চাপ বাড়ে।
- **ঘ:** A common slip value — recheck each step.

> আয়তন স্থির: P ∝ T (কেলভিন)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বদ্ধ পাত্রে গ্যাসের চাপ 27 °C তাপমাত্রায় 3×10⁵ Pa। আয়তন স্থির রেখে তাপমাত্রা 127 °C করলে চাপ কত ×10⁵ Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.25 ×10⁵ Pa"},{"key":"b","text":"4 ×10⁵ Pa"},{"key":"c","text":"3 ×10⁵ Pa"},{"key":"d","text":"8 ×10⁵ Pa"}]$j$::jsonb, 'engine:HP1.10.1.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$একটি বদ্ধ পাত্রে গ্যাসের চাপ 27 °C তাপমাত্রায় 3×10⁵ Pa। আয়তন স্থির রেখে তাপমাত্রা 127 °C করলে চাপ কত ×10⁵ Pa?$j$ and x.source_note = 'engine:HP1.10.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P₂ = P₁T₂/T₁ = 3 × 400/300।
= 4×10⁵ Pa।

অন্যগুলো কেন নয়:
- **ক:** P ∝ T।
- **গ:** তাপমাত্রা বাড়লে চাপ বাড়ে।
- **ঘ:** A common slip value — recheck each step.

> আয়তন স্থির: P ∝ T (কেলভিন)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বদ্ধ পাত্রে গ্যাসের চাপ 27 °C তাপমাত্রায় 3×10⁵ Pa। আয়তন স্থির রেখে তাপমাত্রা 227 °C করলে চাপ কত ×10⁵ Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.8 ×10⁵ Pa"},{"key":"b","text":"3 ×10⁵ Pa"},{"key":"c","text":"10 ×10⁵ Pa"},{"key":"d","text":"5 ×10⁵ Pa"}]$j$::jsonb, 'engine:HP1.10.1.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$একটি বদ্ধ পাত্রে গ্যাসের চাপ 27 °C তাপমাত্রায় 3×10⁵ Pa। আয়তন স্থির রেখে তাপমাত্রা 227 °C করলে চাপ কত ×10⁵ Pa?$j$ and x.source_note = 'engine:HP1.10.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P₂ = P₁T₂/T₁ = 3 × 500/300।
= 5×10⁵ Pa।

অন্যগুলো কেন নয়:
- **ক:** P ∝ T।
- **খ:** তাপমাত্রা বাড়লে চাপ বাড়ে।
- **গ:** A common slip value — recheck each step.

> আয়তন স্থির: P ∝ T (কেলভিন)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বদ্ধ পাত্রে গ্যাসের চাপ 27 °C তাপমাত্রায় 2×10⁵ Pa। আয়তন স্থির রেখে তাপমাত্রা 327 °C করলে চাপ কত ×10⁵ Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 ×10⁵ Pa"},{"key":"b","text":"4 ×10⁵ Pa"},{"key":"c","text":"1 ×10⁵ Pa"},{"key":"d","text":"8 ×10⁵ Pa"}]$j$::jsonb, 'engine:HP1.10.1.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$একটি বদ্ধ পাত্রে গ্যাসের চাপ 27 °C তাপমাত্রায় 2×10⁵ Pa। আয়তন স্থির রেখে তাপমাত্রা 327 °C করলে চাপ কত ×10⁵ Pa?$j$ and x.source_note = 'engine:HP1.10.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P₂ = P₁T₂/T₁ = 2 × 600/300।
= 4×10⁵ Pa।

অন্যগুলো কেন নয়:
- **ক:** তাপমাত্রা বাড়লে চাপ বাড়ে।
- **গ:** P ∝ T।
- **ঘ:** A common slip value — recheck each step.

> আয়তন স্থির: P ∝ T (কেলভিন)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বদ্ধ পাত্রে গ্যাসের চাপ 27 °C তাপমাত্রায় 3×10⁵ Pa। আয়তন স্থির রেখে তাপমাত্রা 327 °C করলে চাপ কত ×10⁵ Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.5 ×10⁵ Pa"},{"key":"b","text":"3 ×10⁵ Pa"},{"key":"c","text":"12 ×10⁵ Pa"},{"key":"d","text":"6 ×10⁵ Pa"}]$j$::jsonb, 'engine:HP1.10.1.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$একটি বদ্ধ পাত্রে গ্যাসের চাপ 27 °C তাপমাত্রায় 3×10⁵ Pa। আয়তন স্থির রেখে তাপমাত্রা 327 °C করলে চাপ কত ×10⁵ Pa?$j$ and x.source_note = 'engine:HP1.10.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P₂ = P₁T₂/T₁ = 3 × 600/300।
= 6×10⁵ Pa।

অন্যগুলো কেন নয়:
- **ক:** P ∝ T।
- **খ:** তাপমাত্রা বাড়লে চাপ বাড়ে।
- **গ:** A common slip value — recheck each step.

> আয়তন স্থির: P ∝ T (কেলভিন)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বদ্ধ পাত্রে গ্যাসের চাপ 27 °C তাপমাত্রায় 3×10⁵ Pa। আয়তন স্থির রেখে তাপমাত্রা 327 °C করলে চাপ কত ×10⁵ Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3 ×10⁵ Pa"},{"key":"b","text":"1.5 ×10⁵ Pa"},{"key":"c","text":"6 ×10⁵ Pa"},{"key":"d","text":"12 ×10⁵ Pa"}]$j$::jsonb, 'engine:HP1.10.1.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$একটি বদ্ধ পাত্রে গ্যাসের চাপ 27 °C তাপমাত্রায় 3×10⁵ Pa। আয়তন স্থির রেখে তাপমাত্রা 327 °C করলে চাপ কত ×10⁵ Pa?$j$ and x.source_note = 'engine:HP1.10.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P₂ = P₁T₂/T₁ = 3 × 600/300।
= 6×10⁵ Pa।

অন্যগুলো কেন নয়:
- **ক:** তাপমাত্রা বাড়লে চাপ বাড়ে।
- **খ:** P ∝ T।
- **ঘ:** A common slip value — recheck each step.

> আয়তন স্থির: P ∝ T (কেলভিন)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বদ্ধ পাত্রে গ্যাসের চাপ 127 °C তাপমাত্রায় 2×10⁵ Pa। আয়তন স্থির রেখে তাপমাত্রা 327 °C করলে চাপ কত ×10⁵ Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 ×10⁵ Pa"},{"key":"b","text":"3 ×10⁵ Pa"},{"key":"c","text":"6 ×10⁵ Pa"},{"key":"d","text":"1.5 ×10⁵ Pa"}]$j$::jsonb, 'engine:HP1.10.1.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$একটি বদ্ধ পাত্রে গ্যাসের চাপ 127 °C তাপমাত্রায় 2×10⁵ Pa। আয়তন স্থির রেখে তাপমাত্রা 327 °C করলে চাপ কত ×10⁵ Pa?$j$ and x.source_note = 'engine:HP1.10.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P₂ = P₁T₂/T₁ = 2 × 600/400।
= 3×10⁵ Pa।

অন্যগুলো কেন নয়:
- **ক:** তাপমাত্রা বাড়লে চাপ বাড়ে।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> আয়তন স্থির: P ∝ T (কেলভিন)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বদ্ধ পাত্রে গ্যাসের চাপ 27 °C তাপমাত্রায় 3×10⁵ Pa। আয়তন স্থির রেখে তাপমাত্রা 127 °C করলে চাপ কত ×10⁵ Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3 ×10⁵ Pa"},{"key":"b","text":"8 ×10⁵ Pa"},{"key":"c","text":"2.25 ×10⁵ Pa"},{"key":"d","text":"4 ×10⁵ Pa"}]$j$::jsonb, 'engine:HP1.10.1.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$একটি বদ্ধ পাত্রে গ্যাসের চাপ 27 °C তাপমাত্রায় 3×10⁵ Pa। আয়তন স্থির রেখে তাপমাত্রা 127 °C করলে চাপ কত ×10⁵ Pa?$j$ and x.source_note = 'engine:HP1.10.1.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P₂ = P₁T₂/T₁ = 3 × 400/300।
= 4×10⁵ Pa।

অন্যগুলো কেন নয়:
- **ক:** তাপমাত্রা বাড়লে চাপ বাড়ে।
- **খ:** A common slip value — recheck each step.
- **গ:** P ∝ T।

> আয়তন স্থির: P ∝ T (কেলভিন)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.10.3.t010', pg_temp.tid('phy1', 10, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.10.3.t010","topic":3,"level":2,"vars":{"k":{"set":[4,9,16]}},"variants":[{"stems":["কোনো গ্যাসের পরম তাপমাত্রা {k} গুণ করলে অণুর rms বেগ কত গুণ হবে?"],"answer":"sqrt(k)","format":"int","distractors":[{"expr":"k","why":"c ∝ √T।"},{"expr":"k*k","why":"c ∝ √T।"},{"expr":"1/sqrt(k)","why":"উষ্ণ গ্যাসে অণু দ্রুত।"}],"solution":["c = √(3RT/M) ∝ √T।","→ {=sqrt(k)} গুণ।"]}],"concept":["rms বেগ ∝ √(T/M)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্যাসের পরম তাপমাত্রা 9 গুণ করলে অণুর rms বেগ কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9"},{"key":"b","text":"6"},{"key":"c","text":"3"},{"key":"d","text":"81"}]$j$::jsonb, 'engine:HP1.10.3.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$কোনো গ্যাসের পরম তাপমাত্রা 9 গুণ করলে অণুর rms বেগ কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.10.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$c = √(3RT/M) ∝ √T।
→ 3 গুণ।

অন্যগুলো কেন নয়:
- **ক:** c ∝ √T।
- **খ:** A common slip value — recheck each step.
- **ঘ:** c ∝ √T।

> rms বেগ ∝ √(T/M)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্যাসের পরম তাপমাত্রা 9 গুণ করলে অণুর rms বেগ কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"81"},{"key":"b","text":"3"},{"key":"c","text":"9"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HP1.10.3.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$কোনো গ্যাসের পরম তাপমাত্রা 9 গুণ করলে অণুর rms বেগ কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.10.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$c = √(3RT/M) ∝ √T।
→ 3 গুণ।

অন্যগুলো কেন নয়:
- **ক:** c ∝ √T।
- **গ:** c ∝ √T।
- **ঘ:** A common slip value — recheck each step.

> rms বেগ ∝ √(T/M)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্যাসের পরম তাপমাত্রা 4 গুণ করলে অণুর rms বেগ কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"4"},{"key":"c","text":"2"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:HP1.10.3.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$কোনো গ্যাসের পরম তাপমাত্রা 4 গুণ করলে অণুর rms বেগ কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.10.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$c = √(3RT/M) ∝ √T।
→ 2 গুণ।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** c ∝ √T।
- **ঘ:** c ∝ √T।

> rms বেগ ∝ √(T/M)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্যাসের পরম তাপমাত্রা 9 গুণ করলে অণুর rms বেগ কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"9"},{"key":"c","text":"3"},{"key":"d","text":"81"}]$j$::jsonb, 'engine:HP1.10.3.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$কোনো গ্যাসের পরম তাপমাত্রা 9 গুণ করলে অণুর rms বেগ কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.10.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$c = √(3RT/M) ∝ √T।
→ 3 গুণ।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** c ∝ √T।
- **ঘ:** c ∝ √T।

> rms বেগ ∝ √(T/M)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্যাসের পরম তাপমাত্রা 16 গুণ করলে অণুর rms বেগ কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"16"},{"key":"c","text":"4"},{"key":"d","text":"256"}]$j$::jsonb, 'engine:HP1.10.3.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$কোনো গ্যাসের পরম তাপমাত্রা 16 গুণ করলে অণুর rms বেগ কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.10.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$c = √(3RT/M) ∝ √T।
→ 4 গুণ।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** c ∝ √T।
- **ঘ:** c ∝ √T।

> rms বেগ ∝ √(T/M)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্যাসের পরম তাপমাত্রা 4 গুণ করলে অণুর rms বেগ কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"2"},{"key":"c","text":"1"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HP1.10.3.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$কোনো গ্যাসের পরম তাপমাত্রা 4 গুণ করলে অণুর rms বেগ কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.10.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$c = √(3RT/M) ∝ √T।
→ 2 গুণ।

অন্যগুলো কেন নয়:
- **ক:** c ∝ √T।
- **গ:** A common slip value — recheck each step.
- **ঘ:** c ∝ √T।

> rms বেগ ∝ √(T/M)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্যাসের পরম তাপমাত্রা 4 গুণ করলে অণুর rms বেগ কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"16"},{"key":"c","text":"2"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HP1.10.3.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$কোনো গ্যাসের পরম তাপমাত্রা 4 গুণ করলে অণুর rms বেগ কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.10.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$c = √(3RT/M) ∝ √T।
→ 2 গুণ।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** c ∝ √T।
- **ঘ:** c ∝ √T।

> rms বেগ ∝ √(T/M)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্যাসের পরম তাপমাত্রা 9 গুণ করলে অণুর rms বেগ কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"81"},{"key":"b","text":"6"},{"key":"c","text":"3"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:HP1.10.3.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$কোনো গ্যাসের পরম তাপমাত্রা 9 গুণ করলে অণুর rms বেগ কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.10.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$c = √(3RT/M) ∝ √T।
→ 3 গুণ।

অন্যগুলো কেন নয়:
- **ক:** c ∝ √T।
- **খ:** A common slip value — recheck each step.
- **ঘ:** c ∝ √T।

> rms বেগ ∝ √(T/M)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্যাসের পরম তাপমাত্রা 16 গুণ করলে অণুর rms বেগ কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"256"},{"key":"c","text":"16"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HP1.10.3.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$কোনো গ্যাসের পরম তাপমাত্রা 16 গুণ করলে অণুর rms বেগ কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.10.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$c = √(3RT/M) ∝ √T।
→ 4 গুণ।

অন্যগুলো কেন নয়:
- **খ:** c ∝ √T।
- **গ:** c ∝ √T।
- **ঘ:** A common slip value — recheck each step.

> rms বেগ ∝ √(T/M)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্যাসের পরম তাপমাত্রা 16 গুণ করলে অণুর rms বেগ কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"256"},{"key":"c","text":"4"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:HP1.10.3.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$কোনো গ্যাসের পরম তাপমাত্রা 16 গুণ করলে অণুর rms বেগ কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.10.3.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$c = √(3RT/M) ∝ √T।
→ 4 গুণ।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** c ∝ √T।
- **ঘ:** c ∝ √T।

> rms বেগ ∝ √(T/M)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.10.3.t011', pg_temp.tid('phy1', 10, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.10.3.t011","topic":3,"level":2,"vars":{"c":{"set":[400,500,600]},"k":{"set":[4,9,16]}},"variants":[{"stems":["27 °C তাপমাত্রায় কোনো গ্যাসের অণুর rms বেগ {c} m/s। কোন তাপমাত্রায় তা {=sqrt(k)} গুণ হবে এবং তখন বেগ কত m/s?"],"answer":"c*sqrt(k)","format":"int","distractors":[{"expr":"c*k","why":"c ∝ √T।"},{"expr":"c*sqrt(k)/2","why":"√T অনুপাত সরাসরি।"},{"expr":"c + sqrt(k)","why":"গুণ হবে।"}],"solution":["c ∝ √T → T = {k} × 300 K = {=300*k} K।","বেগ = {c} × {=sqrt(k)} = {=c*sqrt(k)} m/s।"],"unit":"m/s"}],"concept":["rms বেগ ∝ √T (কেলভিন)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$27 °C তাপমাত্রায় কোনো গ্যাসের অণুর rms বেগ 500 m/s। কোন তাপমাত্রায় তা 2 গুণ হবে এবং তখন বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2000 m/s"},{"key":"b","text":"500 m/s"},{"key":"c","text":"502 m/s"},{"key":"d","text":"1000 m/s"}]$j$::jsonb, 'engine:HP1.10.3.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$27 °C তাপমাত্রায় কোনো গ্যাসের অণুর rms বেগ 500 m/s। কোন তাপমাত্রায় তা 2 গুণ হবে এবং তখন বেগ কত m/s?$j$ and x.source_note = 'engine:HP1.10.3.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$c ∝ √T → T = 4 × 300 K = 1200 K।
বেগ = 500 × 2 = 1000 m/s।

অন্যগুলো কেন নয়:
- **ক:** c ∝ √T।
- **খ:** √T অনুপাত সরাসরি।
- **গ:** গুণ হবে।

> rms বেগ ∝ √T (কেলভিন)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$27 °C তাপমাত্রায় কোনো গ্যাসের অণুর rms বেগ 600 m/s। কোন তাপমাত্রায় তা 3 গুণ হবে এবং তখন বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5400 m/s"},{"key":"b","text":"1800 m/s"},{"key":"c","text":"603 m/s"},{"key":"d","text":"900 m/s"}]$j$::jsonb, 'engine:HP1.10.3.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$27 °C তাপমাত্রায় কোনো গ্যাসের অণুর rms বেগ 600 m/s। কোন তাপমাত্রায় তা 3 গুণ হবে এবং তখন বেগ কত m/s?$j$ and x.source_note = 'engine:HP1.10.3.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$c ∝ √T → T = 9 × 300 K = 2700 K।
বেগ = 600 × 3 = 1800 m/s।

অন্যগুলো কেন নয়:
- **ক:** c ∝ √T।
- **গ:** গুণ হবে।
- **ঘ:** √T অনুপাত সরাসরি।

> rms বেগ ∝ √T (কেলভিন)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$27 °C তাপমাত্রায় কোনো গ্যাসের অণুর rms বেগ 500 m/s। কোন তাপমাত্রায় তা 2 গুণ হবে এবং তখন বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"502 m/s"},{"key":"b","text":"1000 m/s"},{"key":"c","text":"2000 m/s"},{"key":"d","text":"500 m/s"}]$j$::jsonb, 'engine:HP1.10.3.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$27 °C তাপমাত্রায় কোনো গ্যাসের অণুর rms বেগ 500 m/s। কোন তাপমাত্রায় তা 2 গুণ হবে এবং তখন বেগ কত m/s?$j$ and x.source_note = 'engine:HP1.10.3.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$c ∝ √T → T = 4 × 300 K = 1200 K।
বেগ = 500 × 2 = 1000 m/s।

অন্যগুলো কেন নয়:
- **ক:** গুণ হবে।
- **গ:** c ∝ √T।
- **ঘ:** √T অনুপাত সরাসরি।

> rms বেগ ∝ √T (কেলভিন)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$27 °C তাপমাত্রায় কোনো গ্যাসের অণুর rms বেগ 400 m/s। কোন তাপমাত্রায় তা 3 গুণ হবে এবং তখন বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"403 m/s"},{"key":"b","text":"600 m/s"},{"key":"c","text":"3600 m/s"},{"key":"d","text":"1200 m/s"}]$j$::jsonb, 'engine:HP1.10.3.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$27 °C তাপমাত্রায় কোনো গ্যাসের অণুর rms বেগ 400 m/s। কোন তাপমাত্রায় তা 3 গুণ হবে এবং তখন বেগ কত m/s?$j$ and x.source_note = 'engine:HP1.10.3.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$c ∝ √T → T = 9 × 300 K = 2700 K।
বেগ = 400 × 3 = 1200 m/s।

অন্যগুলো কেন নয়:
- **ক:** গুণ হবে।
- **খ:** √T অনুপাত সরাসরি।
- **গ:** c ∝ √T।

> rms বেগ ∝ √T (কেলভিন)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$27 °C তাপমাত্রায় কোনো গ্যাসের অণুর rms বেগ 600 m/s। কোন তাপমাত্রায় তা 2 গুণ হবে এবং তখন বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2400 m/s"},{"key":"b","text":"602 m/s"},{"key":"c","text":"600 m/s"},{"key":"d","text":"1200 m/s"}]$j$::jsonb, 'engine:HP1.10.3.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$27 °C তাপমাত্রায় কোনো গ্যাসের অণুর rms বেগ 600 m/s। কোন তাপমাত্রায় তা 2 গুণ হবে এবং তখন বেগ কত m/s?$j$ and x.source_note = 'engine:HP1.10.3.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$c ∝ √T → T = 4 × 300 K = 1200 K।
বেগ = 600 × 2 = 1200 m/s।

অন্যগুলো কেন নয়:
- **ক:** c ∝ √T।
- **খ:** গুণ হবে।
- **গ:** √T অনুপাত সরাসরি।

> rms বেগ ∝ √T (কেলভিন)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$27 °C তাপমাত্রায় কোনো গ্যাসের অণুর rms বেগ 600 m/s। কোন তাপমাত্রায় তা 3 গুণ হবে এবং তখন বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1800 m/s"},{"key":"b","text":"900 m/s"},{"key":"c","text":"603 m/s"},{"key":"d","text":"5400 m/s"}]$j$::jsonb, 'engine:HP1.10.3.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$27 °C তাপমাত্রায় কোনো গ্যাসের অণুর rms বেগ 600 m/s। কোন তাপমাত্রায় তা 3 গুণ হবে এবং তখন বেগ কত m/s?$j$ and x.source_note = 'engine:HP1.10.3.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$c ∝ √T → T = 9 × 300 K = 2700 K।
বেগ = 600 × 3 = 1800 m/s।

অন্যগুলো কেন নয়:
- **খ:** √T অনুপাত সরাসরি।
- **গ:** গুণ হবে।
- **ঘ:** c ∝ √T।

> rms বেগ ∝ √T (কেলভিন)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$27 °C তাপমাত্রায় কোনো গ্যাসের অণুর rms বেগ 600 m/s। কোন তাপমাত্রায় তা 4 গুণ হবে এবং তখন বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"604 m/s"},{"key":"b","text":"9600 m/s"},{"key":"c","text":"1200 m/s"},{"key":"d","text":"2400 m/s"}]$j$::jsonb, 'engine:HP1.10.3.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$27 °C তাপমাত্রায় কোনো গ্যাসের অণুর rms বেগ 600 m/s। কোন তাপমাত্রায় তা 4 গুণ হবে এবং তখন বেগ কত m/s?$j$ and x.source_note = 'engine:HP1.10.3.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$c ∝ √T → T = 16 × 300 K = 4800 K।
বেগ = 600 × 4 = 2400 m/s।

অন্যগুলো কেন নয়:
- **ক:** গুণ হবে।
- **খ:** c ∝ √T।
- **গ:** √T অনুপাত সরাসরি।

> rms বেগ ∝ √T (কেলভিন)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$27 °C তাপমাত্রায় কোনো গ্যাসের অণুর rms বেগ 600 m/s। কোন তাপমাত্রায় তা 2 গুণ হবে এবং তখন বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"602 m/s"},{"key":"b","text":"2400 m/s"},{"key":"c","text":"1200 m/s"},{"key":"d","text":"600 m/s"}]$j$::jsonb, 'engine:HP1.10.3.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$27 °C তাপমাত্রায় কোনো গ্যাসের অণুর rms বেগ 600 m/s। কোন তাপমাত্রায় তা 2 গুণ হবে এবং তখন বেগ কত m/s?$j$ and x.source_note = 'engine:HP1.10.3.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$c ∝ √T → T = 4 × 300 K = 1200 K।
বেগ = 600 × 2 = 1200 m/s।

অন্যগুলো কেন নয়:
- **ক:** গুণ হবে।
- **খ:** c ∝ √T।
- **ঘ:** √T অনুপাত সরাসরি।

> rms বেগ ∝ √T (কেলভিন)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$27 °C তাপমাত্রায় কোনো গ্যাসের অণুর rms বেগ 600 m/s। কোন তাপমাত্রায় তা 2 গুণ হবে এবং তখন বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"600 m/s"},{"key":"b","text":"1200 m/s"},{"key":"c","text":"602 m/s"},{"key":"d","text":"2400 m/s"}]$j$::jsonb, 'engine:HP1.10.3.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$27 °C তাপমাত্রায় কোনো গ্যাসের অণুর rms বেগ 600 m/s। কোন তাপমাত্রায় তা 2 গুণ হবে এবং তখন বেগ কত m/s?$j$ and x.source_note = 'engine:HP1.10.3.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$c ∝ √T → T = 4 × 300 K = 1200 K।
বেগ = 600 × 2 = 1200 m/s।

অন্যগুলো কেন নয়:
- **ক:** √T অনুপাত সরাসরি।
- **গ:** গুণ হবে।
- **ঘ:** c ∝ √T।

> rms বেগ ∝ √T (কেলভিন)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$27 °C তাপমাত্রায় কোনো গ্যাসের অণুর rms বেগ 600 m/s। কোন তাপমাত্রায় তা 3 গুণ হবে এবং তখন বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1800 m/s"},{"key":"b","text":"603 m/s"},{"key":"c","text":"900 m/s"},{"key":"d","text":"5400 m/s"}]$j$::jsonb, 'engine:HP1.10.3.t011', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$27 °C তাপমাত্রায় কোনো গ্যাসের অণুর rms বেগ 600 m/s। কোন তাপমাত্রায় তা 3 গুণ হবে এবং তখন বেগ কত m/s?$j$ and x.source_note = 'engine:HP1.10.3.t011') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$c ∝ √T → T = 9 × 300 K = 2700 K।
বেগ = 600 × 3 = 1800 m/s।

অন্যগুলো কেন নয়:
- **খ:** গুণ হবে।
- **গ:** √T অনুপাত সরাসরি।
- **ঘ:** c ∝ √T।

> rms বেগ ∝ √T (কেলভিন)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.10.4.t010', pg_temp.tid('phy1', 10, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.10.4.t010","topic":4,"level":2,"vars":{"n":{"set":[1,2,3]},"T":{"set":[300,400,500]}},"variants":[{"stems":["{T} K তাপমাত্রায় {n} mol একপরমাণুক আদর্শ গ্যাসের মোট অভ্যন্তরীণ শক্তি কত J? (R = 8.31 J/mol·K)"],"answer":"1.5*n*8.31*T","format":"int","distractors":[{"expr":"2.5*n*8.31*T","why":"দ্বিপরমাণুক নয় — স্বাধীনতার মাত্রা 3।"},{"expr":"n*8.31*T","why":"প্রতি মাত্রায় ½RT।"},{"expr":"0.5*n*8.31*T","why":"3টি মাত্রা।"}],"solution":["একপরমাণুক: f = 3 → U = (3/2)nRT।","= 1.5 × {n} × 8.31 × {T} ≈ {=1.5*n*8.31*T|int} J।"],"unit":"J"}],"concept":["শক্তির সমবিভাজন: প্রতি স্বাধীনতার মাত্রায় ½kT।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$300 K তাপমাত্রায় 2 mol একপরমাণুক আদর্শ গ্যাসের মোট অভ্যন্তরীণ শক্তি কত J? (R = 8.31 J/mol·K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7479 J"},{"key":"b","text":"7480 J"},{"key":"c","text":"2493 J"},{"key":"d","text":"4986 J"}]$j$::jsonb, 'engine:HP1.10.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 4) and not exists (select 1 from questions x where x.body = $j$300 K তাপমাত্রায় 2 mol একপরমাণুক আদর্শ গ্যাসের মোট অভ্যন্তরীণ শক্তি কত J? (R = 8.31 J/mol·K)$j$ and x.source_note = 'engine:HP1.10.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$একপরমাণুক: f = 3 → U = (3/2)nRT।
= 1.5 × 2 × 8.31 × 300 ≈ 7479 J।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** 3টি মাত্রা।
- **ঘ:** প্রতি মাত্রায় ½RT।

> শক্তির সমবিভাজন: প্রতি স্বাধীনতার মাত্রায় ½kT।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$400 K তাপমাত্রায় 1 mol একপরমাণুক আদর্শ গ্যাসের মোট অভ্যন্তরীণ শক্তি কত J? (R = 8.31 J/mol·K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1662 J"},{"key":"b","text":"8310 J"},{"key":"c","text":"3324 J"},{"key":"d","text":"4986 J"}]$j$::jsonb, 'engine:HP1.10.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 4) and not exists (select 1 from questions x where x.body = $j$400 K তাপমাত্রায় 1 mol একপরমাণুক আদর্শ গ্যাসের মোট অভ্যন্তরীণ শক্তি কত J? (R = 8.31 J/mol·K)$j$ and x.source_note = 'engine:HP1.10.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$একপরমাণুক: f = 3 → U = (3/2)nRT।
= 1.5 × 1 × 8.31 × 400 ≈ 4986 J।

অন্যগুলো কেন নয়:
- **ক:** 3টি মাত্রা।
- **খ:** দ্বিপরমাণুক নয় — স্বাধীনতার মাত্রা 3।
- **গ:** প্রতি মাত্রায় ½RT।

> শক্তির সমবিভাজন: প্রতি স্বাধীনতার মাত্রায় ½kT।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$300 K তাপমাত্রায় 2 mol একপরমাণুক আদর্শ গ্যাসের মোট অভ্যন্তরীণ শক্তি কত J? (R = 8.31 J/mol·K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2493 J"},{"key":"b","text":"4986 J"},{"key":"c","text":"7480 J"},{"key":"d","text":"7479 J"}]$j$::jsonb, 'engine:HP1.10.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 4) and not exists (select 1 from questions x where x.body = $j$300 K তাপমাত্রায় 2 mol একপরমাণুক আদর্শ গ্যাসের মোট অভ্যন্তরীণ শক্তি কত J? (R = 8.31 J/mol·K)$j$ and x.source_note = 'engine:HP1.10.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$একপরমাণুক: f = 3 → U = (3/2)nRT।
= 1.5 × 2 × 8.31 × 300 ≈ 7479 J।

অন্যগুলো কেন নয়:
- **ক:** 3টি মাত্রা।
- **খ:** প্রতি মাত্রায় ½RT।
- **গ:** A common slip value — recheck each step.

> শক্তির সমবিভাজন: প্রতি স্বাধীনতার মাত্রায় ½kT।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$400 K তাপমাত্রায় 1 mol একপরমাণুক আদর্শ গ্যাসের মোট অভ্যন্তরীণ শক্তি কত J? (R = 8.31 J/mol·K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1662 J"},{"key":"b","text":"4986 J"},{"key":"c","text":"3324 J"},{"key":"d","text":"8310 J"}]$j$::jsonb, 'engine:HP1.10.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 4) and not exists (select 1 from questions x where x.body = $j$400 K তাপমাত্রায় 1 mol একপরমাণুক আদর্শ গ্যাসের মোট অভ্যন্তরীণ শক্তি কত J? (R = 8.31 J/mol·K)$j$ and x.source_note = 'engine:HP1.10.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$একপরমাণুক: f = 3 → U = (3/2)nRT।
= 1.5 × 1 × 8.31 × 400 ≈ 4986 J।

অন্যগুলো কেন নয়:
- **ক:** 3টি মাত্রা।
- **গ:** প্রতি মাত্রায় ½RT।
- **ঘ:** দ্বিপরমাণুক নয় — স্বাধীনতার মাত্রা 3।

> শক্তির সমবিভাজন: প্রতি স্বাধীনতার মাত্রায় ½kT।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$400 K তাপমাত্রায় 1 mol একপরমাণুক আদর্শ গ্যাসের মোট অভ্যন্তরীণ শক্তি কত J? (R = 8.31 J/mol·K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4986 J"},{"key":"b","text":"3324 J"},{"key":"c","text":"1662 J"},{"key":"d","text":"8310 J"}]$j$::jsonb, 'engine:HP1.10.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 4) and not exists (select 1 from questions x where x.body = $j$400 K তাপমাত্রায় 1 mol একপরমাণুক আদর্শ গ্যাসের মোট অভ্যন্তরীণ শক্তি কত J? (R = 8.31 J/mol·K)$j$ and x.source_note = 'engine:HP1.10.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$একপরমাণুক: f = 3 → U = (3/2)nRT।
= 1.5 × 1 × 8.31 × 400 ≈ 4986 J।

অন্যগুলো কেন নয়:
- **খ:** প্রতি মাত্রায় ½RT।
- **গ:** 3টি মাত্রা।
- **ঘ:** দ্বিপরমাণুক নয় — স্বাধীনতার মাত্রা 3।

> শক্তির সমবিভাজন: প্রতি স্বাধীনতার মাত্রায় ½kT।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$400 K তাপমাত্রায় 1 mol একপরমাণুক আদর্শ গ্যাসের মোট অভ্যন্তরীণ শক্তি কত J? (R = 8.31 J/mol·K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8310 J"},{"key":"b","text":"1662 J"},{"key":"c","text":"4986 J"},{"key":"d","text":"3324 J"}]$j$::jsonb, 'engine:HP1.10.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 4) and not exists (select 1 from questions x where x.body = $j$400 K তাপমাত্রায় 1 mol একপরমাণুক আদর্শ গ্যাসের মোট অভ্যন্তরীণ শক্তি কত J? (R = 8.31 J/mol·K)$j$ and x.source_note = 'engine:HP1.10.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$একপরমাণুক: f = 3 → U = (3/2)nRT।
= 1.5 × 1 × 8.31 × 400 ≈ 4986 J।

অন্যগুলো কেন নয়:
- **ক:** দ্বিপরমাণুক নয় — স্বাধীনতার মাত্রা 3।
- **খ:** 3টি মাত্রা।
- **ঘ:** প্রতি মাত্রায় ½RT।

> শক্তির সমবিভাজন: প্রতি স্বাধীনতার মাত্রায় ½kT।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$300 K তাপমাত্রায় 2 mol একপরমাণুক আদর্শ গ্যাসের মোট অভ্যন্তরীণ শক্তি কত J? (R = 8.31 J/mol·K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4986 J"},{"key":"b","text":"2493 J"},{"key":"c","text":"7479 J"},{"key":"d","text":"7480 J"}]$j$::jsonb, 'engine:HP1.10.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 4) and not exists (select 1 from questions x where x.body = $j$300 K তাপমাত্রায় 2 mol একপরমাণুক আদর্শ গ্যাসের মোট অভ্যন্তরীণ শক্তি কত J? (R = 8.31 J/mol·K)$j$ and x.source_note = 'engine:HP1.10.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$একপরমাণুক: f = 3 → U = (3/2)nRT।
= 1.5 × 2 × 8.31 × 300 ≈ 7479 J।

অন্যগুলো কেন নয়:
- **ক:** প্রতি মাত্রায় ½RT।
- **খ:** 3টি মাত্রা।
- **ঘ:** A common slip value — recheck each step.

> শক্তির সমবিভাজন: প্রতি স্বাধীনতার মাত্রায় ½kT।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$400 K তাপমাত্রায় 2 mol একপরমাণুক আদর্শ গ্যাসের মোট অভ্যন্তরীণ শক্তি কত J? (R = 8.31 J/mol·K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6648 J"},{"key":"b","text":"4986 J"},{"key":"c","text":"9972 J"},{"key":"d","text":"3324 J"}]$j$::jsonb, 'engine:HP1.10.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 4) and not exists (select 1 from questions x where x.body = $j$400 K তাপমাত্রায় 2 mol একপরমাণুক আদর্শ গ্যাসের মোট অভ্যন্তরীণ শক্তি কত J? (R = 8.31 J/mol·K)$j$ and x.source_note = 'engine:HP1.10.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$একপরমাণুক: f = 3 → U = (3/2)nRT।
= 1.5 × 2 × 8.31 × 400 ≈ 9972 J।

অন্যগুলো কেন নয়:
- **ক:** প্রতি মাত্রায় ½RT।
- **খ:** A common slip value — recheck each step.
- **ঘ:** 3টি মাত্রা।

> শক্তির সমবিভাজন: প্রতি স্বাধীনতার মাত্রায় ½kT।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$300 K তাপমাত্রায় 2 mol একপরমাণুক আদর্শ গ্যাসের মোট অভ্যন্তরীণ শক্তি কত J? (R = 8.31 J/mol·K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2493 J"},{"key":"b","text":"7479 J"},{"key":"c","text":"7480 J"},{"key":"d","text":"4986 J"}]$j$::jsonb, 'engine:HP1.10.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 4) and not exists (select 1 from questions x where x.body = $j$300 K তাপমাত্রায় 2 mol একপরমাণুক আদর্শ গ্যাসের মোট অভ্যন্তরীণ শক্তি কত J? (R = 8.31 J/mol·K)$j$ and x.source_note = 'engine:HP1.10.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$একপরমাণুক: f = 3 → U = (3/2)nRT।
= 1.5 × 2 × 8.31 × 300 ≈ 7479 J।

অন্যগুলো কেন নয়:
- **ক:** 3টি মাত্রা।
- **গ:** A common slip value — recheck each step.
- **ঘ:** প্রতি মাত্রায় ½RT।

> শক্তির সমবিভাজন: প্রতি স্বাধীনতার মাত্রায় ½kT।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$400 K তাপমাত্রায় 1 mol একপরমাণুক আদর্শ গ্যাসের মোট অভ্যন্তরীণ শক্তি কত J? (R = 8.31 J/mol·K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3324 J"},{"key":"b","text":"8310 J"},{"key":"c","text":"4986 J"},{"key":"d","text":"1662 J"}]$j$::jsonb, 'engine:HP1.10.4.t010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 4) and not exists (select 1 from questions x where x.body = $j$400 K তাপমাত্রায় 1 mol একপরমাণুক আদর্শ গ্যাসের মোট অভ্যন্তরীণ শক্তি কত J? (R = 8.31 J/mol·K)$j$ and x.source_note = 'engine:HP1.10.4.t010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$একপরমাণুক: f = 3 → U = (3/2)nRT।
= 1.5 × 1 × 8.31 × 400 ≈ 4986 J।

অন্যগুলো কেন নয়:
- **ক:** প্রতি মাত্রায় ½RT।
- **খ:** দ্বিপরমাণুক নয় — স্বাধীনতার মাত্রা 3।
- **ঘ:** 3টি মাত্রা।

> শক্তির সমবিভাজন: প্রতি স্বাধীনতার মাত্রায় ½kT।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.10.2.q010', pg_temp.tid('phy1', 10, 2), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"HP1.10.2.q010","topic":2,"level":2,"stems":["গ্যাসের গতিতত্ত্বের মৌলিক স্বীকার্য কোনটি নয়?"],"options":["অণুগুলোর মধ্যে শক্তিশালী আকর্ষণ বল আছে","অণুগুলো সর্বদা এলোমেলোভাবে চলে","সংঘর্ষ পূর্ণ স্থিতিস্থাপক","অণুর নিজস্ব আয়তন পাত্রের আয়তনের তুলনায় নগণ্য"],"answer":0,"why_wrong":{"1":"স্বীকার্য।","2":"স্বীকার্য।","3":"স্বীকার্য।"},"explanation":["আদর্শ গ্যাসে আন্তঃআণবিক বল নগণ্য ধরা হয়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$গ্যাসের গতিতত্ত্বের মৌলিক স্বীকার্য কোনটি নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"অণুগুলোর মধ্যে শক্তিশালী আকর্ষণ বল আছে"},{"key":"b","text":"অণুগুলো সর্বদা এলোমেলোভাবে চলে"},{"key":"c","text":"সংঘর্ষ পূর্ণ স্থিতিস্থাপক"},{"key":"d","text":"অণুর নিজস্ব আয়তন পাত্রের আয়তনের তুলনায় নগণ্য"}]$j$::jsonb, 'engine:HP1.10.2.q010', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 2) and not exists (select 1 from questions x where x.body = $j$গ্যাসের গতিতত্ত্বের মৌলিক স্বীকার্য কোনটি নয়?$j$ and x.source_note = 'engine:HP1.10.2.q010') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$আদর্শ গ্যাসে আন্তঃআণবিক বল নগণ্য ধরা হয়।

অন্যগুলো কেন নয়:
- **খ:** স্বীকার্য।
- **গ:** স্বীকার্য।
- **ঘ:** স্বীকার্য।$j$ from q;
