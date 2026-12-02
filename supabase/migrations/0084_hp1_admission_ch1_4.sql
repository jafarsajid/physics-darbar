-- HSC Physics 1st paper ch1-4: engineering/varsity admission-standard MCQs (engine templates + snapshots)
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.1.4.t001', pg_temp.tid('phy1', 1, 4), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.1.4.t001","topic":4,"level":3,"vars":{"n":{"set":[10,20,50]},"M":{"set":[23,31,45,52]},"v":{"set":[4,6,7,8]},"z":{"set":[1,2,3]}},"variants":[{"stems":["একটি ভার্নিয়ার স্কেলের {n} ভাগ প্রধান স্কেলের {=n-1|int} ভাগের সমান; প্রধান স্কেলের ক্ষুদ্রতম ভাগ 1 mm। একটি দণ্ড মাপতে প্রধান স্কেল পাঠ {M} mm ও ভার্নিয়ারের {v} তম দাগ মিলে গেল। যন্ত্রটির শূন্য ত্রুটি +{z} ভার্নিয়ার ভাগ। দণ্ডের প্রকৃত দৈর্ঘ্য কত mm?"],"answer":"M + (v - z)/n","format":"r2","positive":true,"distractors":[{"expr":"M + (v + z)/n","why":"ধনাত্মক শূন্য ত্রুটি বিয়োগ করতে হয়।"},{"expr":"M + v/n","why":"শূন্য ত্রুটি সংশোধন করা হয়নি।"},{"expr":"M + (v - z)/(n - 1)","why":"ভার্নিয়ার ধ্রুবক 1/n mm।"}],"solution":["ভার্নিয়ার ধ্রুবক = 1 mm/{n} = {=1/n|r2} mm।","পাঠ = {M} + {v}×{=1/n|r2}; শূন্য ত্রুটি বিয়োগ: {M} + ({v} − {z})/{n} = {=M + (v - z)/n|r2} mm।"],"unit":"mm"}],"concept":["ধনাত্মক শূন্য ত্রুটি পাঠ থেকে বিয়োগ, ঋণাত্মক হলে যোগ।"],"constraints":["v > z"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ভার্নিয়ার স্কেলের 10 ভাগ প্রধান স্কেলের 9 ভাগের সমান; প্রধান স্কেলের ক্ষুদ্রতম ভাগ 1 mm। একটি দণ্ড মাপতে প্রধান স্কেল পাঠ 45 mm ও ভার্নিয়ারের 8 তম দাগ মিলে গেল। যন্ত্রটির শূন্য ত্রুটি +2 ভার্নিয়ার ভাগ। দণ্ডের প্রকৃত দৈর্ঘ্য কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"46 mm"},{"key":"b","text":"45.67 mm"},{"key":"c","text":"45.6 mm"},{"key":"d","text":"45.8 mm"}]$j$::jsonb, 'engine:AP1.1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি ভার্নিয়ার স্কেলের 10 ভাগ প্রধান স্কেলের 9 ভাগের সমান; প্রধান স্কেলের ক্ষুদ্রতম ভাগ 1 mm। একটি দণ্ড মাপতে প্রধান স্কেল পাঠ 45 mm ও ভার্নিয়ারের 8 তম দাগ মিলে গেল। যন্ত্রটির শূন্য ত্রুটি +2 ভার্নিয়ার ভাগ। দণ্ডের প্রকৃত দৈর্ঘ্য কত mm?$j$ and x.source_note = 'engine:AP1.1.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ভার্নিয়ার ধ্রুবক = 1 mm/10 = 0.1 mm।
পাঠ = 45 + 8×0.1; শূন্য ত্রুটি বিয়োগ: 45 + (8 − 2)/10 = 45.6 mm।

অন্যগুলো কেন নয়:
- **ক:** ধনাত্মক শূন্য ত্রুটি বিয়োগ করতে হয়।
- **খ:** ভার্নিয়ার ধ্রুবক 1/n mm।
- **ঘ:** শূন্য ত্রুটি সংশোধন করা হয়নি।

> ধনাত্মক শূন্য ত্রুটি পাঠ থেকে বিয়োগ, ঋণাত্মক হলে যোগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ভার্নিয়ার স্কেলের 10 ভাগ প্রধান স্কেলের 9 ভাগের সমান; প্রধান স্কেলের ক্ষুদ্রতম ভাগ 1 mm। একটি দণ্ড মাপতে প্রধান স্কেল পাঠ 23 mm ও ভার্নিয়ারের 8 তম দাগ মিলে গেল। যন্ত্রটির শূন্য ত্রুটি +2 ভার্নিয়ার ভাগ। দণ্ডের প্রকৃত দৈর্ঘ্য কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"23.67 mm"},{"key":"b","text":"24 mm"},{"key":"c","text":"23.8 mm"},{"key":"d","text":"23.6 mm"}]$j$::jsonb, 'engine:AP1.1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি ভার্নিয়ার স্কেলের 10 ভাগ প্রধান স্কেলের 9 ভাগের সমান; প্রধান স্কেলের ক্ষুদ্রতম ভাগ 1 mm। একটি দণ্ড মাপতে প্রধান স্কেল পাঠ 23 mm ও ভার্নিয়ারের 8 তম দাগ মিলে গেল। যন্ত্রটির শূন্য ত্রুটি +2 ভার্নিয়ার ভাগ। দণ্ডের প্রকৃত দৈর্ঘ্য কত mm?$j$ and x.source_note = 'engine:AP1.1.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ভার্নিয়ার ধ্রুবক = 1 mm/10 = 0.1 mm।
পাঠ = 23 + 8×0.1; শূন্য ত্রুটি বিয়োগ: 23 + (8 − 2)/10 = 23.6 mm।

অন্যগুলো কেন নয়:
- **ক:** ভার্নিয়ার ধ্রুবক 1/n mm।
- **খ:** ধনাত্মক শূন্য ত্রুটি বিয়োগ করতে হয়।
- **গ:** শূন্য ত্রুটি সংশোধন করা হয়নি।

> ধনাত্মক শূন্য ত্রুটি পাঠ থেকে বিয়োগ, ঋণাত্মক হলে যোগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ভার্নিয়ার স্কেলের 50 ভাগ প্রধান স্কেলের 49 ভাগের সমান; প্রধান স্কেলের ক্ষুদ্রতম ভাগ 1 mm। একটি দণ্ড মাপতে প্রধান স্কেল পাঠ 52 mm ও ভার্নিয়ারের 6 তম দাগ মিলে গেল। যন্ত্রটির শূন্য ত্রুটি +2 ভার্নিয়ার ভাগ। দণ্ডের প্রকৃত দৈর্ঘ্য কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"52.16 mm"},{"key":"b","text":"52.12 mm"},{"key":"c","text":"52.08 mm"},{"key":"d","text":"104.16 mm"}]$j$::jsonb, 'engine:AP1.1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি ভার্নিয়ার স্কেলের 50 ভাগ প্রধান স্কেলের 49 ভাগের সমান; প্রধান স্কেলের ক্ষুদ্রতম ভাগ 1 mm। একটি দণ্ড মাপতে প্রধান স্কেল পাঠ 52 mm ও ভার্নিয়ারের 6 তম দাগ মিলে গেল। যন্ত্রটির শূন্য ত্রুটি +2 ভার্নিয়ার ভাগ। দণ্ডের প্রকৃত দৈর্ঘ্য কত mm?$j$ and x.source_note = 'engine:AP1.1.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ভার্নিয়ার ধ্রুবক = 1 mm/50 = 0.02 mm।
পাঠ = 52 + 6×0.02; শূন্য ত্রুটি বিয়োগ: 52 + (6 − 2)/50 = 52.08 mm।

অন্যগুলো কেন নয়:
- **ক:** ধনাত্মক শূন্য ত্রুটি বিয়োগ করতে হয়।
- **খ:** শূন্য ত্রুটি সংশোধন করা হয়নি।
- **ঘ:** A common slip value — recheck each step.

> ধনাত্মক শূন্য ত্রুটি পাঠ থেকে বিয়োগ, ঋণাত্মক হলে যোগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ভার্নিয়ার স্কেলের 50 ভাগ প্রধান স্কেলের 49 ভাগের সমান; প্রধান স্কেলের ক্ষুদ্রতম ভাগ 1 mm। একটি দণ্ড মাপতে প্রধান স্কেল পাঠ 52 mm ও ভার্নিয়ারের 8 তম দাগ মিলে গেল। যন্ত্রটির শূন্য ত্রুটি +2 ভার্নিয়ার ভাগ। দণ্ডের প্রকৃত দৈর্ঘ্য কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"52.12 mm"},{"key":"b","text":"52.2 mm"},{"key":"c","text":"104.24 mm"},{"key":"d","text":"52.16 mm"}]$j$::jsonb, 'engine:AP1.1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি ভার্নিয়ার স্কেলের 50 ভাগ প্রধান স্কেলের 49 ভাগের সমান; প্রধান স্কেলের ক্ষুদ্রতম ভাগ 1 mm। একটি দণ্ড মাপতে প্রধান স্কেল পাঠ 52 mm ও ভার্নিয়ারের 8 তম দাগ মিলে গেল। যন্ত্রটির শূন্য ত্রুটি +2 ভার্নিয়ার ভাগ। দণ্ডের প্রকৃত দৈর্ঘ্য কত mm?$j$ and x.source_note = 'engine:AP1.1.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ভার্নিয়ার ধ্রুবক = 1 mm/50 = 0.02 mm।
পাঠ = 52 + 8×0.02; শূন্য ত্রুটি বিয়োগ: 52 + (8 − 2)/50 = 52.12 mm।

অন্যগুলো কেন নয়:
- **খ:** ধনাত্মক শূন্য ত্রুটি বিয়োগ করতে হয়।
- **গ:** A common slip value — recheck each step.
- **ঘ:** শূন্য ত্রুটি সংশোধন করা হয়নি।

> ধনাত্মক শূন্য ত্রুটি পাঠ থেকে বিয়োগ, ঋণাত্মক হলে যোগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ভার্নিয়ার স্কেলের 20 ভাগ প্রধান স্কেলের 19 ভাগের সমান; প্রধান স্কেলের ক্ষুদ্রতম ভাগ 1 mm। একটি দণ্ড মাপতে প্রধান স্কেল পাঠ 31 mm ও ভার্নিয়ারের 4 তম দাগ মিলে গেল। যন্ত্রটির শূন্য ত্রুটি +2 ভার্নিয়ার ভাগ। দণ্ডের প্রকৃত দৈর্ঘ্য কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"31.3 mm"},{"key":"b","text":"31.2 mm"},{"key":"c","text":"31.1 mm"},{"key":"d","text":"31.11 mm"}]$j$::jsonb, 'engine:AP1.1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি ভার্নিয়ার স্কেলের 20 ভাগ প্রধান স্কেলের 19 ভাগের সমান; প্রধান স্কেলের ক্ষুদ্রতম ভাগ 1 mm। একটি দণ্ড মাপতে প্রধান স্কেল পাঠ 31 mm ও ভার্নিয়ারের 4 তম দাগ মিলে গেল। যন্ত্রটির শূন্য ত্রুটি +2 ভার্নিয়ার ভাগ। দণ্ডের প্রকৃত দৈর্ঘ্য কত mm?$j$ and x.source_note = 'engine:AP1.1.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ভার্নিয়ার ধ্রুবক = 1 mm/20 = 0.05 mm।
পাঠ = 31 + 4×0.05; শূন্য ত্রুটি বিয়োগ: 31 + (4 − 2)/20 = 31.1 mm।

অন্যগুলো কেন নয়:
- **ক:** ধনাত্মক শূন্য ত্রুটি বিয়োগ করতে হয়।
- **খ:** শূন্য ত্রুটি সংশোধন করা হয়নি।
- **ঘ:** ভার্নিয়ার ধ্রুবক 1/n mm।

> ধনাত্মক শূন্য ত্রুটি পাঠ থেকে বিয়োগ, ঋণাত্মক হলে যোগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ভার্নিয়ার স্কেলের 10 ভাগ প্রধান স্কেলের 9 ভাগের সমান; প্রধান স্কেলের ক্ষুদ্রতম ভাগ 1 mm। একটি দণ্ড মাপতে প্রধান স্কেল পাঠ 23 mm ও ভার্নিয়ারের 6 তম দাগ মিলে গেল। যন্ত্রটির শূন্য ত্রুটি +3 ভার্নিয়ার ভাগ। দণ্ডের প্রকৃত দৈর্ঘ্য কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"23.33 mm"},{"key":"b","text":"23.9 mm"},{"key":"c","text":"23.3 mm"},{"key":"d","text":"23.6 mm"}]$j$::jsonb, 'engine:AP1.1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি ভার্নিয়ার স্কেলের 10 ভাগ প্রধান স্কেলের 9 ভাগের সমান; প্রধান স্কেলের ক্ষুদ্রতম ভাগ 1 mm। একটি দণ্ড মাপতে প্রধান স্কেল পাঠ 23 mm ও ভার্নিয়ারের 6 তম দাগ মিলে গেল। যন্ত্রটির শূন্য ত্রুটি +3 ভার্নিয়ার ভাগ। দণ্ডের প্রকৃত দৈর্ঘ্য কত mm?$j$ and x.source_note = 'engine:AP1.1.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ভার্নিয়ার ধ্রুবক = 1 mm/10 = 0.1 mm।
পাঠ = 23 + 6×0.1; শূন্য ত্রুটি বিয়োগ: 23 + (6 − 3)/10 = 23.3 mm।

অন্যগুলো কেন নয়:
- **ক:** ভার্নিয়ার ধ্রুবক 1/n mm।
- **খ:** ধনাত্মক শূন্য ত্রুটি বিয়োগ করতে হয়।
- **ঘ:** শূন্য ত্রুটি সংশোধন করা হয়নি।

> ধনাত্মক শূন্য ত্রুটি পাঠ থেকে বিয়োগ, ঋণাত্মক হলে যোগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ভার্নিয়ার স্কেলের 50 ভাগ প্রধান স্কেলের 49 ভাগের সমান; প্রধান স্কেলের ক্ষুদ্রতম ভাগ 1 mm। একটি দণ্ড মাপতে প্রধান স্কেল পাঠ 52 mm ও ভার্নিয়ারের 4 তম দাগ মিলে গেল। যন্ত্রটির শূন্য ত্রুটি +3 ভার্নিয়ার ভাগ। দণ্ডের প্রকৃত দৈর্ঘ্য কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"104.04 mm"},{"key":"b","text":"52.02 mm"},{"key":"c","text":"52.08 mm"},{"key":"d","text":"52.14 mm"}]$j$::jsonb, 'engine:AP1.1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি ভার্নিয়ার স্কেলের 50 ভাগ প্রধান স্কেলের 49 ভাগের সমান; প্রধান স্কেলের ক্ষুদ্রতম ভাগ 1 mm। একটি দণ্ড মাপতে প্রধান স্কেল পাঠ 52 mm ও ভার্নিয়ারের 4 তম দাগ মিলে গেল। যন্ত্রটির শূন্য ত্রুটি +3 ভার্নিয়ার ভাগ। দণ্ডের প্রকৃত দৈর্ঘ্য কত mm?$j$ and x.source_note = 'engine:AP1.1.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ভার্নিয়ার ধ্রুবক = 1 mm/50 = 0.02 mm।
পাঠ = 52 + 4×0.02; শূন্য ত্রুটি বিয়োগ: 52 + (4 − 3)/50 = 52.02 mm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** শূন্য ত্রুটি সংশোধন করা হয়নি।
- **ঘ:** ধনাত্মক শূন্য ত্রুটি বিয়োগ করতে হয়।

> ধনাত্মক শূন্য ত্রুটি পাঠ থেকে বিয়োগ, ঋণাত্মক হলে যোগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ভার্নিয়ার স্কেলের 50 ভাগ প্রধান স্কেলের 49 ভাগের সমান; প্রধান স্কেলের ক্ষুদ্রতম ভাগ 1 mm। একটি দণ্ড মাপতে প্রধান স্কেল পাঠ 52 mm ও ভার্নিয়ারের 7 তম দাগ মিলে গেল। যন্ত্রটির শূন্য ত্রুটি +1 ভার্নিয়ার ভাগ। দণ্ডের প্রকৃত দৈর্ঘ্য কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"52.12 mm"},{"key":"b","text":"52.14 mm"},{"key":"c","text":"52.16 mm"},{"key":"d","text":"104.24 mm"}]$j$::jsonb, 'engine:AP1.1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি ভার্নিয়ার স্কেলের 50 ভাগ প্রধান স্কেলের 49 ভাগের সমান; প্রধান স্কেলের ক্ষুদ্রতম ভাগ 1 mm। একটি দণ্ড মাপতে প্রধান স্কেল পাঠ 52 mm ও ভার্নিয়ারের 7 তম দাগ মিলে গেল। যন্ত্রটির শূন্য ত্রুটি +1 ভার্নিয়ার ভাগ। দণ্ডের প্রকৃত দৈর্ঘ্য কত mm?$j$ and x.source_note = 'engine:AP1.1.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ভার্নিয়ার ধ্রুবক = 1 mm/50 = 0.02 mm।
পাঠ = 52 + 7×0.02; শূন্য ত্রুটি বিয়োগ: 52 + (7 − 1)/50 = 52.12 mm।

অন্যগুলো কেন নয়:
- **খ:** শূন্য ত্রুটি সংশোধন করা হয়নি।
- **গ:** ধনাত্মক শূন্য ত্রুটি বিয়োগ করতে হয়।
- **ঘ:** A common slip value — recheck each step.

> ধনাত্মক শূন্য ত্রুটি পাঠ থেকে বিয়োগ, ঋণাত্মক হলে যোগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ভার্নিয়ার স্কেলের 20 ভাগ প্রধান স্কেলের 19 ভাগের সমান; প্রধান স্কেলের ক্ষুদ্রতম ভাগ 1 mm। একটি দণ্ড মাপতে প্রধান স্কেল পাঠ 52 mm ও ভার্নিয়ারের 8 তম দাগ মিলে গেল। যন্ত্রটির শূন্য ত্রুটি +2 ভার্নিয়ার ভাগ। দণ্ডের প্রকৃত দৈর্ঘ্য কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"52.3 mm"},{"key":"b","text":"52.4 mm"},{"key":"c","text":"52.32 mm"},{"key":"d","text":"52.5 mm"}]$j$::jsonb, 'engine:AP1.1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি ভার্নিয়ার স্কেলের 20 ভাগ প্রধান স্কেলের 19 ভাগের সমান; প্রধান স্কেলের ক্ষুদ্রতম ভাগ 1 mm। একটি দণ্ড মাপতে প্রধান স্কেল পাঠ 52 mm ও ভার্নিয়ারের 8 তম দাগ মিলে গেল। যন্ত্রটির শূন্য ত্রুটি +2 ভার্নিয়ার ভাগ। দণ্ডের প্রকৃত দৈর্ঘ্য কত mm?$j$ and x.source_note = 'engine:AP1.1.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ভার্নিয়ার ধ্রুবক = 1 mm/20 = 0.05 mm।
পাঠ = 52 + 8×0.05; শূন্য ত্রুটি বিয়োগ: 52 + (8 − 2)/20 = 52.3 mm।

অন্যগুলো কেন নয়:
- **খ:** শূন্য ত্রুটি সংশোধন করা হয়নি।
- **গ:** ভার্নিয়ার ধ্রুবক 1/n mm।
- **ঘ:** ধনাত্মক শূন্য ত্রুটি বিয়োগ করতে হয়।

> ধনাত্মক শূন্য ত্রুটি পাঠ থেকে বিয়োগ, ঋণাত্মক হলে যোগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ভার্নিয়ার স্কেলের 20 ভাগ প্রধান স্কেলের 19 ভাগের সমান; প্রধান স্কেলের ক্ষুদ্রতম ভাগ 1 mm। একটি দণ্ড মাপতে প্রধান স্কেল পাঠ 31 mm ও ভার্নিয়ারের 7 তম দাগ মিলে গেল। যন্ত্রটির শূন্য ত্রুটি +1 ভার্নিয়ার ভাগ। দণ্ডের প্রকৃত দৈর্ঘ্য কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"31.4 mm"},{"key":"b","text":"31.32 mm"},{"key":"c","text":"31.35 mm"},{"key":"d","text":"31.3 mm"}]$j$::jsonb, 'engine:AP1.1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি ভার্নিয়ার স্কেলের 20 ভাগ প্রধান স্কেলের 19 ভাগের সমান; প্রধান স্কেলের ক্ষুদ্রতম ভাগ 1 mm। একটি দণ্ড মাপতে প্রধান স্কেল পাঠ 31 mm ও ভার্নিয়ারের 7 তম দাগ মিলে গেল। যন্ত্রটির শূন্য ত্রুটি +1 ভার্নিয়ার ভাগ। দণ্ডের প্রকৃত দৈর্ঘ্য কত mm?$j$ and x.source_note = 'engine:AP1.1.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ভার্নিয়ার ধ্রুবক = 1 mm/20 = 0.05 mm।
পাঠ = 31 + 7×0.05; শূন্য ত্রুটি বিয়োগ: 31 + (7 − 1)/20 = 31.3 mm।

অন্যগুলো কেন নয়:
- **ক:** ধনাত্মক শূন্য ত্রুটি বিয়োগ করতে হয়।
- **খ:** ভার্নিয়ার ধ্রুবক 1/n mm।
- **গ:** শূন্য ত্রুটি সংশোধন করা হয়নি।

> ধনাত্মক শূন্য ত্রুটি পাঠ থেকে বিয়োগ, ঋণাত্মক হলে যোগ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.1.4.t002', pg_temp.tid('phy1', 1, 4), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.1.4.t002","topic":4,"level":3,"vars":{"L":{"set":[3,5,7,9]},"C":{"set":[12,27,38,45]},"z":{"set":[2,3,4]},"p":{"set":[0.5,1]}},"variants":[{"stems":["একটি স্ক্রু গজের পিচ {p} mm, বৃত্তাকার স্কেলে {=100*p|int} ভাগ। একটি তারের ব্যাস মাপতে রৈখিক স্কেল পাঠ {L} mm, বৃত্তাকার স্কেল পাঠ {C} ভাগ। শূন্য ত্রুটি +{z} ভাগ। তারের প্রকৃত ব্যাস কত mm?"],"answer":"L + (C - z)*0.01","format":"r2","positive":true,"distractors":[{"expr":"L + (C + z)*0.01","why":"ধনাত্মক শূন্য ত্রুটি বিয়োগ হবে।"},{"expr":"L + C*0.01","why":"শূন্য ত্রুটি বাদ পড়েছে।"},{"expr":"L + (C - z)*0.1","why":"লঘিষ্ঠ গণন = পিচ ÷ ভাগ সংখ্যা = 0.01 mm।"}],"solution":["লঘিষ্ঠ গণন = {p}/{=100*p|int} = 0.01 mm।","ব্যাস = {L} + ({C} − {z})×0.01 = {=L + (C - z)*0.01|r2} mm।"],"unit":"mm"}],"concept":["স্ক্রু গজের লঘিষ্ঠ গণন = পিচ/বৃত্তাকার স্কেলের ভাগ সংখ্যা।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্ক্রু গজের পিচ 1 mm, বৃত্তাকার স্কেলে 100 ভাগ। একটি তারের ব্যাস মাপতে রৈখিক স্কেল পাঠ 5 mm, বৃত্তাকার স্কেল পাঠ 12 ভাগ। শূন্য ত্রুটি +3 ভাগ। তারের প্রকৃত ব্যাস কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5.12 mm"},{"key":"b","text":"5.15 mm"},{"key":"c","text":"5.9 mm"},{"key":"d","text":"5.09 mm"}]$j$::jsonb, 'engine:AP1.1.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি স্ক্রু গজের পিচ 1 mm, বৃত্তাকার স্কেলে 100 ভাগ। একটি তারের ব্যাস মাপতে রৈখিক স্কেল পাঠ 5 mm, বৃত্তাকার স্কেল পাঠ 12 ভাগ। শূন্য ত্রুটি +3 ভাগ। তারের প্রকৃত ব্যাস কত mm?$j$ and x.source_note = 'engine:AP1.1.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$লঘিষ্ঠ গণন = 1/100 = 0.01 mm।
ব্যাস = 5 + (12 − 3)×0.01 = 5.09 mm।

অন্যগুলো কেন নয়:
- **ক:** শূন্য ত্রুটি বাদ পড়েছে।
- **খ:** ধনাত্মক শূন্য ত্রুটি বিয়োগ হবে।
- **গ:** লঘিষ্ঠ গণন = পিচ ÷ ভাগ সংখ্যা = 0.01 mm।

> স্ক্রু গজের লঘিষ্ঠ গণন = পিচ/বৃত্তাকার স্কেলের ভাগ সংখ্যা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্ক্রু গজের পিচ 0.5 mm, বৃত্তাকার স্কেলে 50 ভাগ। একটি তারের ব্যাস মাপতে রৈখিক স্কেল পাঠ 9 mm, বৃত্তাকার স্কেল পাঠ 45 ভাগ। শূন্য ত্রুটি +2 ভাগ। তারের প্রকৃত ব্যাস কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"9.47 mm"},{"key":"b","text":"9.45 mm"},{"key":"c","text":"13.3 mm"},{"key":"d","text":"9.43 mm"}]$j$::jsonb, 'engine:AP1.1.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি স্ক্রু গজের পিচ 0.5 mm, বৃত্তাকার স্কেলে 50 ভাগ। একটি তারের ব্যাস মাপতে রৈখিক স্কেল পাঠ 9 mm, বৃত্তাকার স্কেল পাঠ 45 ভাগ। শূন্য ত্রুটি +2 ভাগ। তারের প্রকৃত ব্যাস কত mm?$j$ and x.source_note = 'engine:AP1.1.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$লঘিষ্ঠ গণন = 0.5/50 = 0.01 mm।
ব্যাস = 9 + (45 − 2)×0.01 = 9.43 mm।

অন্যগুলো কেন নয়:
- **ক:** ধনাত্মক শূন্য ত্রুটি বিয়োগ হবে।
- **খ:** শূন্য ত্রুটি বাদ পড়েছে।
- **গ:** লঘিষ্ঠ গণন = পিচ ÷ ভাগ সংখ্যা = 0.01 mm।

> স্ক্রু গজের লঘিষ্ঠ গণন = পিচ/বৃত্তাকার স্কেলের ভাগ সংখ্যা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্ক্রু গজের পিচ 0.5 mm, বৃত্তাকার স্কেলে 50 ভাগ। একটি তারের ব্যাস মাপতে রৈখিক স্কেল পাঠ 7 mm, বৃত্তাকার স্কেল পাঠ 12 ভাগ। শূন্য ত্রুটি +2 ভাগ। তারের প্রকৃত ব্যাস কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7.14 mm"},{"key":"b","text":"7.12 mm"},{"key":"c","text":"7.1 mm"},{"key":"d","text":"8 mm"}]$j$::jsonb, 'engine:AP1.1.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি স্ক্রু গজের পিচ 0.5 mm, বৃত্তাকার স্কেলে 50 ভাগ। একটি তারের ব্যাস মাপতে রৈখিক স্কেল পাঠ 7 mm, বৃত্তাকার স্কেল পাঠ 12 ভাগ। শূন্য ত্রুটি +2 ভাগ। তারের প্রকৃত ব্যাস কত mm?$j$ and x.source_note = 'engine:AP1.1.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$লঘিষ্ঠ গণন = 0.5/50 = 0.01 mm।
ব্যাস = 7 + (12 − 2)×0.01 = 7.1 mm।

অন্যগুলো কেন নয়:
- **ক:** ধনাত্মক শূন্য ত্রুটি বিয়োগ হবে।
- **খ:** শূন্য ত্রুটি বাদ পড়েছে।
- **ঘ:** লঘিষ্ঠ গণন = পিচ ÷ ভাগ সংখ্যা = 0.01 mm।

> স্ক্রু গজের লঘিষ্ঠ গণন = পিচ/বৃত্তাকার স্কেলের ভাগ সংখ্যা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্ক্রু গজের পিচ 1 mm, বৃত্তাকার স্কেলে 100 ভাগ। একটি তারের ব্যাস মাপতে রৈখিক স্কেল পাঠ 3 mm, বৃত্তাকার স্কেল পাঠ 27 ভাগ। শূন্য ত্রুটি +4 ভাগ। তারের প্রকৃত ব্যাস কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.31 mm"},{"key":"b","text":"5.3 mm"},{"key":"c","text":"3.23 mm"},{"key":"d","text":"3.27 mm"}]$j$::jsonb, 'engine:AP1.1.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি স্ক্রু গজের পিচ 1 mm, বৃত্তাকার স্কেলে 100 ভাগ। একটি তারের ব্যাস মাপতে রৈখিক স্কেল পাঠ 3 mm, বৃত্তাকার স্কেল পাঠ 27 ভাগ। শূন্য ত্রুটি +4 ভাগ। তারের প্রকৃত ব্যাস কত mm?$j$ and x.source_note = 'engine:AP1.1.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$লঘিষ্ঠ গণন = 1/100 = 0.01 mm।
ব্যাস = 3 + (27 − 4)×0.01 = 3.23 mm।

অন্যগুলো কেন নয়:
- **ক:** ধনাত্মক শূন্য ত্রুটি বিয়োগ হবে।
- **খ:** লঘিষ্ঠ গণন = পিচ ÷ ভাগ সংখ্যা = 0.01 mm।
- **ঘ:** শূন্য ত্রুটি বাদ পড়েছে।

> স্ক্রু গজের লঘিষ্ঠ গণন = পিচ/বৃত্তাকার স্কেলের ভাগ সংখ্যা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্ক্রু গজের পিচ 0.5 mm, বৃত্তাকার স্কেলে 50 ভাগ। একটি তারের ব্যাস মাপতে রৈখিক স্কেল পাঠ 5 mm, বৃত্তাকার স্কেল পাঠ 45 ভাগ। শূন্য ত্রুটি +2 ভাগ। তারের প্রকৃত ব্যাস কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5.45 mm"},{"key":"b","text":"5.47 mm"},{"key":"c","text":"5.43 mm"},{"key":"d","text":"9.3 mm"}]$j$::jsonb, 'engine:AP1.1.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি স্ক্রু গজের পিচ 0.5 mm, বৃত্তাকার স্কেলে 50 ভাগ। একটি তারের ব্যাস মাপতে রৈখিক স্কেল পাঠ 5 mm, বৃত্তাকার স্কেল পাঠ 45 ভাগ। শূন্য ত্রুটি +2 ভাগ। তারের প্রকৃত ব্যাস কত mm?$j$ and x.source_note = 'engine:AP1.1.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$লঘিষ্ঠ গণন = 0.5/50 = 0.01 mm।
ব্যাস = 5 + (45 − 2)×0.01 = 5.43 mm।

অন্যগুলো কেন নয়:
- **ক:** শূন্য ত্রুটি বাদ পড়েছে।
- **খ:** ধনাত্মক শূন্য ত্রুটি বিয়োগ হবে।
- **ঘ:** লঘিষ্ঠ গণন = পিচ ÷ ভাগ সংখ্যা = 0.01 mm।

> স্ক্রু গজের লঘিষ্ঠ গণন = পিচ/বৃত্তাকার স্কেলের ভাগ সংখ্যা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্ক্রু গজের পিচ 1 mm, বৃত্তাকার স্কেলে 100 ভাগ। একটি তারের ব্যাস মাপতে রৈখিক স্কেল পাঠ 7 mm, বৃত্তাকার স্কেল পাঠ 27 ভাগ। শূন্য ত্রুটি +3 ভাগ। তারের প্রকৃত ব্যাস কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7.3 mm"},{"key":"b","text":"7.24 mm"},{"key":"c","text":"9.4 mm"},{"key":"d","text":"7.27 mm"}]$j$::jsonb, 'engine:AP1.1.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি স্ক্রু গজের পিচ 1 mm, বৃত্তাকার স্কেলে 100 ভাগ। একটি তারের ব্যাস মাপতে রৈখিক স্কেল পাঠ 7 mm, বৃত্তাকার স্কেল পাঠ 27 ভাগ। শূন্য ত্রুটি +3 ভাগ। তারের প্রকৃত ব্যাস কত mm?$j$ and x.source_note = 'engine:AP1.1.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$লঘিষ্ঠ গণন = 1/100 = 0.01 mm।
ব্যাস = 7 + (27 − 3)×0.01 = 7.24 mm।

অন্যগুলো কেন নয়:
- **ক:** ধনাত্মক শূন্য ত্রুটি বিয়োগ হবে।
- **গ:** লঘিষ্ঠ গণন = পিচ ÷ ভাগ সংখ্যা = 0.01 mm।
- **ঘ:** শূন্য ত্রুটি বাদ পড়েছে।

> স্ক্রু গজের লঘিষ্ঠ গণন = পিচ/বৃত্তাকার স্কেলের ভাগ সংখ্যা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্ক্রু গজের পিচ 1 mm, বৃত্তাকার স্কেলে 100 ভাগ। একটি তারের ব্যাস মাপতে রৈখিক স্কেল পাঠ 9 mm, বৃত্তাকার স্কেল পাঠ 12 ভাগ। শূন্য ত্রুটি +2 ভাগ। তারের প্রকৃত ব্যাস কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"9.12 mm"},{"key":"b","text":"9.14 mm"},{"key":"c","text":"9.1 mm"},{"key":"d","text":"10 mm"}]$j$::jsonb, 'engine:AP1.1.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি স্ক্রু গজের পিচ 1 mm, বৃত্তাকার স্কেলে 100 ভাগ। একটি তারের ব্যাস মাপতে রৈখিক স্কেল পাঠ 9 mm, বৃত্তাকার স্কেল পাঠ 12 ভাগ। শূন্য ত্রুটি +2 ভাগ। তারের প্রকৃত ব্যাস কত mm?$j$ and x.source_note = 'engine:AP1.1.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$লঘিষ্ঠ গণন = 1/100 = 0.01 mm।
ব্যাস = 9 + (12 − 2)×0.01 = 9.1 mm।

অন্যগুলো কেন নয়:
- **ক:** শূন্য ত্রুটি বাদ পড়েছে।
- **খ:** ধনাত্মক শূন্য ত্রুটি বিয়োগ হবে।
- **ঘ:** লঘিষ্ঠ গণন = পিচ ÷ ভাগ সংখ্যা = 0.01 mm।

> স্ক্রু গজের লঘিষ্ঠ গণন = পিচ/বৃত্তাকার স্কেলের ভাগ সংখ্যা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্ক্রু গজের পিচ 1 mm, বৃত্তাকার স্কেলে 100 ভাগ। একটি তারের ব্যাস মাপতে রৈখিক স্কেল পাঠ 3 mm, বৃত্তাকার স্কেল পাঠ 38 ভাগ। শূন্য ত্রুটি +4 ভাগ। তারের প্রকৃত ব্যাস কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.38 mm"},{"key":"b","text":"3.34 mm"},{"key":"c","text":"3.42 mm"},{"key":"d","text":"6.4 mm"}]$j$::jsonb, 'engine:AP1.1.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি স্ক্রু গজের পিচ 1 mm, বৃত্তাকার স্কেলে 100 ভাগ। একটি তারের ব্যাস মাপতে রৈখিক স্কেল পাঠ 3 mm, বৃত্তাকার স্কেল পাঠ 38 ভাগ। শূন্য ত্রুটি +4 ভাগ। তারের প্রকৃত ব্যাস কত mm?$j$ and x.source_note = 'engine:AP1.1.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$লঘিষ্ঠ গণন = 1/100 = 0.01 mm।
ব্যাস = 3 + (38 − 4)×0.01 = 3.34 mm।

অন্যগুলো কেন নয়:
- **ক:** শূন্য ত্রুটি বাদ পড়েছে।
- **গ:** ধনাত্মক শূন্য ত্রুটি বিয়োগ হবে।
- **ঘ:** লঘিষ্ঠ গণন = পিচ ÷ ভাগ সংখ্যা = 0.01 mm।

> স্ক্রু গজের লঘিষ্ঠ গণন = পিচ/বৃত্তাকার স্কেলের ভাগ সংখ্যা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্ক্রু গজের পিচ 1 mm, বৃত্তাকার স্কেলে 100 ভাগ। একটি তারের ব্যাস মাপতে রৈখিক স্কেল পাঠ 5 mm, বৃত্তাকার স্কেল পাঠ 27 ভাগ। শূন্য ত্রুটি +2 ভাগ। তারের প্রকৃত ব্যাস কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7.5 mm"},{"key":"b","text":"5.27 mm"},{"key":"c","text":"5.29 mm"},{"key":"d","text":"5.25 mm"}]$j$::jsonb, 'engine:AP1.1.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি স্ক্রু গজের পিচ 1 mm, বৃত্তাকার স্কেলে 100 ভাগ। একটি তারের ব্যাস মাপতে রৈখিক স্কেল পাঠ 5 mm, বৃত্তাকার স্কেল পাঠ 27 ভাগ। শূন্য ত্রুটি +2 ভাগ। তারের প্রকৃত ব্যাস কত mm?$j$ and x.source_note = 'engine:AP1.1.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$লঘিষ্ঠ গণন = 1/100 = 0.01 mm।
ব্যাস = 5 + (27 − 2)×0.01 = 5.25 mm।

অন্যগুলো কেন নয়:
- **ক:** লঘিষ্ঠ গণন = পিচ ÷ ভাগ সংখ্যা = 0.01 mm।
- **খ:** শূন্য ত্রুটি বাদ পড়েছে।
- **গ:** ধনাত্মক শূন্য ত্রুটি বিয়োগ হবে।

> স্ক্রু গজের লঘিষ্ঠ গণন = পিচ/বৃত্তাকার স্কেলের ভাগ সংখ্যা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্ক্রু গজের পিচ 1 mm, বৃত্তাকার স্কেলে 100 ভাগ। একটি তারের ব্যাস মাপতে রৈখিক স্কেল পাঠ 9 mm, বৃত্তাকার স্কেল পাঠ 38 ভাগ। শূন্য ত্রুটি +4 ভাগ। তারের প্রকৃত ব্যাস কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"9.38 mm"},{"key":"b","text":"9.34 mm"},{"key":"c","text":"12.4 mm"},{"key":"d","text":"9.42 mm"}]$j$::jsonb, 'engine:AP1.1.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি স্ক্রু গজের পিচ 1 mm, বৃত্তাকার স্কেলে 100 ভাগ। একটি তারের ব্যাস মাপতে রৈখিক স্কেল পাঠ 9 mm, বৃত্তাকার স্কেল পাঠ 38 ভাগ। শূন্য ত্রুটি +4 ভাগ। তারের প্রকৃত ব্যাস কত mm?$j$ and x.source_note = 'engine:AP1.1.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$লঘিষ্ঠ গণন = 1/100 = 0.01 mm।
ব্যাস = 9 + (38 − 4)×0.01 = 9.34 mm।

অন্যগুলো কেন নয়:
- **ক:** শূন্য ত্রুটি বাদ পড়েছে।
- **গ:** লঘিষ্ঠ গণন = পিচ ÷ ভাগ সংখ্যা = 0.01 mm।
- **ঘ:** ধনাত্মক শূন্য ত্রুটি বিয়োগ হবে।

> স্ক্রু গজের লঘিষ্ঠ গণন = পিচ/বৃত্তাকার স্কেলের ভাগ সংখ্যা।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.1.5.t001', pg_temp.tid('phy1', 1, 5), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.1.5.t001","topic":5,"level":3,"vars":{"p":{"set":[2,3]},"q":{"set":[1,2,3]},"a":{"set":[1,2]},"b":{"set":[1,2,3]},"c":{"set":[1,2,4]}},"variants":[{"stems":["একটি রাশি X = (A-এর ঘাত {p}) × (B-এর ঘাত {q}) ÷ C। A, B, C মাপার শতকরা ত্রুটি যথাক্রমে {a}%, {b}%, {c}%। X-এর সর্বোচ্চ শতকরা ত্রুটি কত?"],"answer":"p*a + q*b + c","format":"int","positive":true,"distractors":[{"expr":"p*a + q*b - c","why":"ভাগের ক্ষেত্রেও ত্রুটি যোগ হয়।"},{"expr":"a + b + c","why":"ঘাত দিয়ে গুণ করতে হবে।"},{"expr":"p*a + q*b","why":"C-এর ত্রুটিও যোগ হবে।"}],"solution":["সর্বোচ্চ আপেক্ষিক ত্রুটি = {p}×{a} + {q}×{b} + {c}।","= {=p*a + q*b + c|int}%।"],"unit":"%"}],"concept":["গুণ-ভাগ উভয় ক্ষেত্রে শতকরা ত্রুটি (ঘাতসহ) যোগ হয়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি রাশি X = (A-এর ঘাত 3) × (B-এর ঘাত 1) ÷ C। A, B, C মাপার শতকরা ত্রুটি যথাক্রমে 1%, 1%, 2%। X-এর সর্বোচ্চ শতকরা ত্রুটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"12 %"},{"key":"b","text":"6 %"},{"key":"c","text":"4 %"},{"key":"d","text":"2 %"}]$j$::jsonb, 'engine:AP1.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি রাশি X = (A-এর ঘাত 3) × (B-এর ঘাত 1) ÷ C। A, B, C মাপার শতকরা ত্রুটি যথাক্রমে 1%, 1%, 2%। X-এর সর্বোচ্চ শতকরা ত্রুটি কত?$j$ and x.source_note = 'engine:AP1.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সর্বোচ্চ আপেক্ষিক ত্রুটি = 3×1 + 1×1 + 2।
= 6%।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** ঘাত দিয়ে গুণ করতে হবে।
- **ঘ:** ভাগের ক্ষেত্রেও ত্রুটি যোগ হয়।

> গুণ-ভাগ উভয় ক্ষেত্রে শতকরা ত্রুটি (ঘাতসহ) যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি রাশি X = (A-এর ঘাত 2) × (B-এর ঘাত 2) ÷ C। A, B, C মাপার শতকরা ত্রুটি যথাক্রমে 2%, 2%, 4%। X-এর সর্বোচ্চ শতকরা ত্রুটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4 %"},{"key":"b","text":"12 %"},{"key":"c","text":"8 %"},{"key":"d","text":"24 %"}]$j$::jsonb, 'engine:AP1.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি রাশি X = (A-এর ঘাত 2) × (B-এর ঘাত 2) ÷ C। A, B, C মাপার শতকরা ত্রুটি যথাক্রমে 2%, 2%, 4%। X-এর সর্বোচ্চ শতকরা ত্রুটি কত?$j$ and x.source_note = 'engine:AP1.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সর্বোচ্চ আপেক্ষিক ত্রুটি = 2×2 + 2×2 + 4।
= 12%।

অন্যগুলো কেন নয়:
- **ক:** ভাগের ক্ষেত্রেও ত্রুটি যোগ হয়।
- **গ:** ঘাত দিয়ে গুণ করতে হবে।
- **ঘ:** A common slip value — recheck each step.

> গুণ-ভাগ উভয় ক্ষেত্রে শতকরা ত্রুটি (ঘাতসহ) যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি রাশি X = (A-এর ঘাত 3) × (B-এর ঘাত 1) ÷ C। A, B, C মাপার শতকরা ত্রুটি যথাক্রমে 2%, 2%, 1%। X-এর সর্বোচ্চ শতকরা ত্রুটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5 %"},{"key":"b","text":"9 %"},{"key":"c","text":"7 %"},{"key":"d","text":"8 %"}]$j$::jsonb, 'engine:AP1.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি রাশি X = (A-এর ঘাত 3) × (B-এর ঘাত 1) ÷ C। A, B, C মাপার শতকরা ত্রুটি যথাক্রমে 2%, 2%, 1%। X-এর সর্বোচ্চ শতকরা ত্রুটি কত?$j$ and x.source_note = 'engine:AP1.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সর্বোচ্চ আপেক্ষিক ত্রুটি = 3×2 + 1×2 + 1।
= 9%।

অন্যগুলো কেন নয়:
- **ক:** ঘাত দিয়ে গুণ করতে হবে।
- **গ:** ভাগের ক্ষেত্রেও ত্রুটি যোগ হয়।
- **ঘ:** C-এর ত্রুটিও যোগ হবে।

> গুণ-ভাগ উভয় ক্ষেত্রে শতকরা ত্রুটি (ঘাতসহ) যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি রাশি X = (A-এর ঘাত 3) × (B-এর ঘাত 1) ÷ C। A, B, C মাপার শতকরা ত্রুটি যথাক্রমে 1%, 3%, 4%। X-এর সর্বোচ্চ শতকরা ত্রুটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10 %"},{"key":"b","text":"6 %"},{"key":"c","text":"8 %"},{"key":"d","text":"2 %"}]$j$::jsonb, 'engine:AP1.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি রাশি X = (A-এর ঘাত 3) × (B-এর ঘাত 1) ÷ C। A, B, C মাপার শতকরা ত্রুটি যথাক্রমে 1%, 3%, 4%। X-এর সর্বোচ্চ শতকরা ত্রুটি কত?$j$ and x.source_note = 'engine:AP1.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সর্বোচ্চ আপেক্ষিক ত্রুটি = 3×1 + 1×3 + 4।
= 10%।

অন্যগুলো কেন নয়:
- **খ:** C-এর ত্রুটিও যোগ হবে।
- **গ:** ঘাত দিয়ে গুণ করতে হবে।
- **ঘ:** ভাগের ক্ষেত্রেও ত্রুটি যোগ হয়।

> গুণ-ভাগ উভয় ক্ষেত্রে শতকরা ত্রুটি (ঘাতসহ) যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি রাশি X = (A-এর ঘাত 3) × (B-এর ঘাত 1) ÷ C। A, B, C মাপার শতকরা ত্রুটি যথাক্রমে 1%, 3%, 1%। X-এর সর্বোচ্চ শতকরা ত্রুটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7 %"},{"key":"b","text":"6 %"},{"key":"c","text":"14 %"},{"key":"d","text":"5 %"}]$j$::jsonb, 'engine:AP1.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি রাশি X = (A-এর ঘাত 3) × (B-এর ঘাত 1) ÷ C। A, B, C মাপার শতকরা ত্রুটি যথাক্রমে 1%, 3%, 1%। X-এর সর্বোচ্চ শতকরা ত্রুটি কত?$j$ and x.source_note = 'engine:AP1.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সর্বোচ্চ আপেক্ষিক ত্রুটি = 3×1 + 1×3 + 1।
= 7%।

অন্যগুলো কেন নয়:
- **খ:** C-এর ত্রুটিও যোগ হবে।
- **গ:** A common slip value — recheck each step.
- **ঘ:** ভাগের ক্ষেত্রেও ত্রুটি যোগ হয়।

> গুণ-ভাগ উভয় ক্ষেত্রে শতকরা ত্রুটি (ঘাতসহ) যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি রাশি X = (A-এর ঘাত 3) × (B-এর ঘাত 1) ÷ C। A, B, C মাপার শতকরা ত্রুটি যথাক্রমে 1%, 3%, 1%। X-এর সর্বোচ্চ শতকরা ত্রুটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5 %"},{"key":"b","text":"6 %"},{"key":"c","text":"14 %"},{"key":"d","text":"7 %"}]$j$::jsonb, 'engine:AP1.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি রাশি X = (A-এর ঘাত 3) × (B-এর ঘাত 1) ÷ C। A, B, C মাপার শতকরা ত্রুটি যথাক্রমে 1%, 3%, 1%। X-এর সর্বোচ্চ শতকরা ত্রুটি কত?$j$ and x.source_note = 'engine:AP1.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সর্বোচ্চ আপেক্ষিক ত্রুটি = 3×1 + 1×3 + 1।
= 7%।

অন্যগুলো কেন নয়:
- **ক:** ভাগের ক্ষেত্রেও ত্রুটি যোগ হয়।
- **খ:** C-এর ত্রুটিও যোগ হবে।
- **গ:** A common slip value — recheck each step.

> গুণ-ভাগ উভয় ক্ষেত্রে শতকরা ত্রুটি (ঘাতসহ) যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি রাশি X = (A-এর ঘাত 3) × (B-এর ঘাত 3) ÷ C। A, B, C মাপার শতকরা ত্রুটি যথাক্রমে 2%, 2%, 2%। X-এর সর্বোচ্চ শতকরা ত্রুটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"14 %"},{"key":"b","text":"10 %"},{"key":"c","text":"6 %"},{"key":"d","text":"12 %"}]$j$::jsonb, 'engine:AP1.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি রাশি X = (A-এর ঘাত 3) × (B-এর ঘাত 3) ÷ C। A, B, C মাপার শতকরা ত্রুটি যথাক্রমে 2%, 2%, 2%। X-এর সর্বোচ্চ শতকরা ত্রুটি কত?$j$ and x.source_note = 'engine:AP1.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সর্বোচ্চ আপেক্ষিক ত্রুটি = 3×2 + 3×2 + 2।
= 14%।

অন্যগুলো কেন নয়:
- **খ:** ভাগের ক্ষেত্রেও ত্রুটি যোগ হয়।
- **গ:** ঘাত দিয়ে গুণ করতে হবে।
- **ঘ:** C-এর ত্রুটিও যোগ হবে।

> গুণ-ভাগ উভয় ক্ষেত্রে শতকরা ত্রুটি (ঘাতসহ) যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি রাশি X = (A-এর ঘাত 2) × (B-এর ঘাত 2) ÷ C। A, B, C মাপার শতকরা ত্রুটি যথাক্রমে 1%, 2%, 1%। X-এর সর্বোচ্চ শতকরা ত্রুটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4 %"},{"key":"b","text":"7 %"},{"key":"c","text":"6 %"},{"key":"d","text":"5 %"}]$j$::jsonb, 'engine:AP1.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি রাশি X = (A-এর ঘাত 2) × (B-এর ঘাত 2) ÷ C। A, B, C মাপার শতকরা ত্রুটি যথাক্রমে 1%, 2%, 1%। X-এর সর্বোচ্চ শতকরা ত্রুটি কত?$j$ and x.source_note = 'engine:AP1.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সর্বোচ্চ আপেক্ষিক ত্রুটি = 2×1 + 2×2 + 1।
= 7%।

অন্যগুলো কেন নয়:
- **ক:** ঘাত দিয়ে গুণ করতে হবে।
- **গ:** C-এর ত্রুটিও যোগ হবে।
- **ঘ:** ভাগের ক্ষেত্রেও ত্রুটি যোগ হয়।

> গুণ-ভাগ উভয় ক্ষেত্রে শতকরা ত্রুটি (ঘাতসহ) যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি রাশি X = (A-এর ঘাত 2) × (B-এর ঘাত 3) ÷ C। A, B, C মাপার শতকরা ত্রুটি যথাক্রমে 1%, 3%, 4%। X-এর সর্বোচ্চ শতকরা ত্রুটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"11 %"},{"key":"b","text":"7 %"},{"key":"c","text":"8 %"},{"key":"d","text":"15 %"}]$j$::jsonb, 'engine:AP1.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি রাশি X = (A-এর ঘাত 2) × (B-এর ঘাত 3) ÷ C। A, B, C মাপার শতকরা ত্রুটি যথাক্রমে 1%, 3%, 4%। X-এর সর্বোচ্চ শতকরা ত্রুটি কত?$j$ and x.source_note = 'engine:AP1.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সর্বোচ্চ আপেক্ষিক ত্রুটি = 2×1 + 3×3 + 4।
= 15%।

অন্যগুলো কেন নয়:
- **ক:** C-এর ত্রুটিও যোগ হবে।
- **খ:** ভাগের ক্ষেত্রেও ত্রুটি যোগ হয়।
- **গ:** ঘাত দিয়ে গুণ করতে হবে।

> গুণ-ভাগ উভয় ক্ষেত্রে শতকরা ত্রুটি (ঘাতসহ) যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি রাশি X = (A-এর ঘাত 3) × (B-এর ঘাত 3) ÷ C। A, B, C মাপার শতকরা ত্রুটি যথাক্রমে 2%, 1%, 4%। X-এর সর্বোচ্চ শতকরা ত্রুটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5 %"},{"key":"b","text":"13 %"},{"key":"c","text":"9 %"},{"key":"d","text":"7 %"}]$j$::jsonb, 'engine:AP1.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি রাশি X = (A-এর ঘাত 3) × (B-এর ঘাত 3) ÷ C। A, B, C মাপার শতকরা ত্রুটি যথাক্রমে 2%, 1%, 4%। X-এর সর্বোচ্চ শতকরা ত্রুটি কত?$j$ and x.source_note = 'engine:AP1.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সর্বোচ্চ আপেক্ষিক ত্রুটি = 3×2 + 3×1 + 4।
= 13%।

অন্যগুলো কেন নয়:
- **ক:** ভাগের ক্ষেত্রেও ত্রুটি যোগ হয়।
- **গ:** C-এর ত্রুটিও যোগ হবে।
- **ঘ:** ঘাত দিয়ে গুণ করতে হবে।

> গুণ-ভাগ উভয় ক্ষেত্রে শতকরা ত্রুটি (ঘাতসহ) যোগ হয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.1.5.t002', pg_temp.tid('phy1', 1, 5), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.1.5.t002","topic":5,"level":3,"vars":{"m":{"set":[1,2]},"r":{"set":[1,2,3]},"l":{"set":[1,2]}},"variants":[{"stems":["একটি তারের ভর, ব্যাসার্ধ ও দৈর্ঘ্য মাপার শতকরা ত্রুটি যথাক্রমে {m}%, {r}% ও {l}%। তারের উপাদানের ঘনত্ব (ρ = m/πr²l) নির্ণয়ে সর্বোচ্চ শতকরা ত্রুটি কত?"],"answer":"m + 2*r + l","format":"int","positive":true,"distractors":[{"expr":"m + r + l","why":"r² — ব্যাসার্ধের ত্রুটি দ্বিগুণ হবে।"},{"expr":"m + 2*r - l","why":"ভাগেও ত্রুটি যোগ হয়।"},{"expr":"2*r + l","why":"ভরের ত্রুটিও যোগ হবে।"}],"solution":["Δρ/ρ = Δm/m + 2Δr/r + Δl/l।","= {m} + 2×{r} + {l} = {=m + 2*r + l|int}%।"],"unit":"%"}],"concept":["ঘাতযুক্ত রাশির ত্রুটি ঘাত দিয়ে গুণ হয়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারের ভর, ব্যাসার্ধ ও দৈর্ঘ্য মাপার শতকরা ত্রুটি যথাক্রমে 1%, 1% ও 1%। তারের উপাদানের ঘনত্ব (ρ = m/πr²l) নির্ণয়ে সর্বোচ্চ শতকরা ত্রুটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8 %"},{"key":"b","text":"2 %"},{"key":"c","text":"3 %"},{"key":"d","text":"4 %"}]$j$::jsonb, 'engine:AP1.1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি তারের ভর, ব্যাসার্ধ ও দৈর্ঘ্য মাপার শতকরা ত্রুটি যথাক্রমে 1%, 1% ও 1%। তারের উপাদানের ঘনত্ব (ρ = m/πr²l) নির্ণয়ে সর্বোচ্চ শতকরা ত্রুটি কত?$j$ and x.source_note = 'engine:AP1.1.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Δρ/ρ = Δm/m + 2Δr/r + Δl/l।
= 1 + 2×1 + 1 = 4%।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** ভাগেও ত্রুটি যোগ হয়।
- **গ:** r² — ব্যাসার্ধের ত্রুটি দ্বিগুণ হবে।

> ঘাতযুক্ত রাশির ত্রুটি ঘাত দিয়ে গুণ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারের ভর, ব্যাসার্ধ ও দৈর্ঘ্য মাপার শতকরা ত্রুটি যথাক্রমে 1%, 2% ও 2%। তারের উপাদানের ঘনত্ব (ρ = m/πr²l) নির্ণয়ে সর্বোচ্চ শতকরা ত্রুটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5 %"},{"key":"b","text":"6 %"},{"key":"c","text":"7 %"},{"key":"d","text":"3 %"}]$j$::jsonb, 'engine:AP1.1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি তারের ভর, ব্যাসার্ধ ও দৈর্ঘ্য মাপার শতকরা ত্রুটি যথাক্রমে 1%, 2% ও 2%। তারের উপাদানের ঘনত্ব (ρ = m/πr²l) নির্ণয়ে সর্বোচ্চ শতকরা ত্রুটি কত?$j$ and x.source_note = 'engine:AP1.1.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Δρ/ρ = Δm/m + 2Δr/r + Δl/l।
= 1 + 2×2 + 2 = 7%।

অন্যগুলো কেন নয়:
- **ক:** r² — ব্যাসার্ধের ত্রুটি দ্বিগুণ হবে।
- **খ:** ভরের ত্রুটিও যোগ হবে।
- **ঘ:** ভাগেও ত্রুটি যোগ হয়।

> ঘাতযুক্ত রাশির ত্রুটি ঘাত দিয়ে গুণ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারের ভর, ব্যাসার্ধ ও দৈর্ঘ্য মাপার শতকরা ত্রুটি যথাক্রমে 2%, 3% ও 2%। তারের উপাদানের ঘনত্ব (ρ = m/πr²l) নির্ণয়ে সর্বোচ্চ শতকরা ত্রুটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8 %"},{"key":"b","text":"6 %"},{"key":"c","text":"7 %"},{"key":"d","text":"10 %"}]$j$::jsonb, 'engine:AP1.1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি তারের ভর, ব্যাসার্ধ ও দৈর্ঘ্য মাপার শতকরা ত্রুটি যথাক্রমে 2%, 3% ও 2%। তারের উপাদানের ঘনত্ব (ρ = m/πr²l) নির্ণয়ে সর্বোচ্চ শতকরা ত্রুটি কত?$j$ and x.source_note = 'engine:AP1.1.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Δρ/ρ = Δm/m + 2Δr/r + Δl/l।
= 2 + 2×3 + 2 = 10%।

অন্যগুলো কেন নয়:
- **ক:** ভরের ত্রুটিও যোগ হবে।
- **খ:** ভাগেও ত্রুটি যোগ হয়।
- **গ:** r² — ব্যাসার্ধের ত্রুটি দ্বিগুণ হবে।

> ঘাতযুক্ত রাশির ত্রুটি ঘাত দিয়ে গুণ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারের ভর, ব্যাসার্ধ ও দৈর্ঘ্য মাপার শতকরা ত্রুটি যথাক্রমে 1%, 1% ও 1%। তারের উপাদানের ঘনত্ব (ρ = m/πr²l) নির্ণয়ে সর্বোচ্চ শতকরা ত্রুটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4 %"},{"key":"b","text":"2 %"},{"key":"c","text":"8 %"},{"key":"d","text":"3 %"}]$j$::jsonb, 'engine:AP1.1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি তারের ভর, ব্যাসার্ধ ও দৈর্ঘ্য মাপার শতকরা ত্রুটি যথাক্রমে 1%, 1% ও 1%। তারের উপাদানের ঘনত্ব (ρ = m/πr²l) নির্ণয়ে সর্বোচ্চ শতকরা ত্রুটি কত?$j$ and x.source_note = 'engine:AP1.1.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Δρ/ρ = Δm/m + 2Δr/r + Δl/l।
= 1 + 2×1 + 1 = 4%।

অন্যগুলো কেন নয়:
- **খ:** ভাগেও ত্রুটি যোগ হয়।
- **গ:** A common slip value — recheck each step.
- **ঘ:** r² — ব্যাসার্ধের ত্রুটি দ্বিগুণ হবে।

> ঘাতযুক্ত রাশির ত্রুটি ঘাত দিয়ে গুণ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারের ভর, ব্যাসার্ধ ও দৈর্ঘ্য মাপার শতকরা ত্রুটি যথাক্রমে 2%, 3% ও 1%। তারের উপাদানের ঘনত্ব (ρ = m/πr²l) নির্ণয়ে সর্বোচ্চ শতকরা ত্রুটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"18 %"},{"key":"b","text":"6 %"},{"key":"c","text":"7 %"},{"key":"d","text":"9 %"}]$j$::jsonb, 'engine:AP1.1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি তারের ভর, ব্যাসার্ধ ও দৈর্ঘ্য মাপার শতকরা ত্রুটি যথাক্রমে 2%, 3% ও 1%। তারের উপাদানের ঘনত্ব (ρ = m/πr²l) নির্ণয়ে সর্বোচ্চ শতকরা ত্রুটি কত?$j$ and x.source_note = 'engine:AP1.1.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Δρ/ρ = Δm/m + 2Δr/r + Δl/l।
= 2 + 2×3 + 1 = 9%।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** r² — ব্যাসার্ধের ত্রুটি দ্বিগুণ হবে।
- **গ:** ভাগেও ত্রুটি যোগ হয়।

> ঘাতযুক্ত রাশির ত্রুটি ঘাত দিয়ে গুণ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারের ভর, ব্যাসার্ধ ও দৈর্ঘ্য মাপার শতকরা ত্রুটি যথাক্রমে 1%, 1% ও 1%। তারের উপাদানের ঘনত্ব (ρ = m/πr²l) নির্ণয়ে সর্বোচ্চ শতকরা ত্রুটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4 %"},{"key":"b","text":"3 %"},{"key":"c","text":"8 %"},{"key":"d","text":"2 %"}]$j$::jsonb, 'engine:AP1.1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি তারের ভর, ব্যাসার্ধ ও দৈর্ঘ্য মাপার শতকরা ত্রুটি যথাক্রমে 1%, 1% ও 1%। তারের উপাদানের ঘনত্ব (ρ = m/πr²l) নির্ণয়ে সর্বোচ্চ শতকরা ত্রুটি কত?$j$ and x.source_note = 'engine:AP1.1.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Δρ/ρ = Δm/m + 2Δr/r + Δl/l।
= 1 + 2×1 + 1 = 4%।

অন্যগুলো কেন নয়:
- **খ:** r² — ব্যাসার্ধের ত্রুটি দ্বিগুণ হবে।
- **গ:** A common slip value — recheck each step.
- **ঘ:** ভাগেও ত্রুটি যোগ হয়।

> ঘাতযুক্ত রাশির ত্রুটি ঘাত দিয়ে গুণ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারের ভর, ব্যাসার্ধ ও দৈর্ঘ্য মাপার শতকরা ত্রুটি যথাক্রমে 1%, 3% ও 2%। তারের উপাদানের ঘনত্ব (ρ = m/πr²l) নির্ণয়ে সর্বোচ্চ শতকরা ত্রুটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6 %"},{"key":"b","text":"8 %"},{"key":"c","text":"9 %"},{"key":"d","text":"5 %"}]$j$::jsonb, 'engine:AP1.1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি তারের ভর, ব্যাসার্ধ ও দৈর্ঘ্য মাপার শতকরা ত্রুটি যথাক্রমে 1%, 3% ও 2%। তারের উপাদানের ঘনত্ব (ρ = m/πr²l) নির্ণয়ে সর্বোচ্চ শতকরা ত্রুটি কত?$j$ and x.source_note = 'engine:AP1.1.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Δρ/ρ = Δm/m + 2Δr/r + Δl/l।
= 1 + 2×3 + 2 = 9%।

অন্যগুলো কেন নয়:
- **ক:** r² — ব্যাসার্ধের ত্রুটি দ্বিগুণ হবে।
- **খ:** ভরের ত্রুটিও যোগ হবে।
- **ঘ:** ভাগেও ত্রুটি যোগ হয়।

> ঘাতযুক্ত রাশির ত্রুটি ঘাত দিয়ে গুণ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারের ভর, ব্যাসার্ধ ও দৈর্ঘ্য মাপার শতকরা ত্রুটি যথাক্রমে 2%, 1% ও 2%। তারের উপাদানের ঘনত্ব (ρ = m/πr²l) নির্ণয়ে সর্বোচ্চ শতকরা ত্রুটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4 %"},{"key":"b","text":"6 %"},{"key":"c","text":"2 %"},{"key":"d","text":"5 %"}]$j$::jsonb, 'engine:AP1.1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি তারের ভর, ব্যাসার্ধ ও দৈর্ঘ্য মাপার শতকরা ত্রুটি যথাক্রমে 2%, 1% ও 2%। তারের উপাদানের ঘনত্ব (ρ = m/πr²l) নির্ণয়ে সর্বোচ্চ শতকরা ত্রুটি কত?$j$ and x.source_note = 'engine:AP1.1.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Δρ/ρ = Δm/m + 2Δr/r + Δl/l।
= 2 + 2×1 + 2 = 6%।

অন্যগুলো কেন নয়:
- **ক:** ভরের ত্রুটিও যোগ হবে।
- **গ:** ভাগেও ত্রুটি যোগ হয়।
- **ঘ:** r² — ব্যাসার্ধের ত্রুটি দ্বিগুণ হবে।

> ঘাতযুক্ত রাশির ত্রুটি ঘাত দিয়ে গুণ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারের ভর, ব্যাসার্ধ ও দৈর্ঘ্য মাপার শতকরা ত্রুটি যথাক্রমে 1%, 2% ও 2%। তারের উপাদানের ঘনত্ব (ρ = m/πr²l) নির্ণয়ে সর্বোচ্চ শতকরা ত্রুটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7 %"},{"key":"b","text":"6 %"},{"key":"c","text":"5 %"},{"key":"d","text":"3 %"}]$j$::jsonb, 'engine:AP1.1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি তারের ভর, ব্যাসার্ধ ও দৈর্ঘ্য মাপার শতকরা ত্রুটি যথাক্রমে 1%, 2% ও 2%। তারের উপাদানের ঘনত্ব (ρ = m/πr²l) নির্ণয়ে সর্বোচ্চ শতকরা ত্রুটি কত?$j$ and x.source_note = 'engine:AP1.1.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Δρ/ρ = Δm/m + 2Δr/r + Δl/l।
= 1 + 2×2 + 2 = 7%।

অন্যগুলো কেন নয়:
- **খ:** ভরের ত্রুটিও যোগ হবে।
- **গ:** r² — ব্যাসার্ধের ত্রুটি দ্বিগুণ হবে।
- **ঘ:** ভাগেও ত্রুটি যোগ হয়।

> ঘাতযুক্ত রাশির ত্রুটি ঘাত দিয়ে গুণ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারের ভর, ব্যাসার্ধ ও দৈর্ঘ্য মাপার শতকরা ত্রুটি যথাক্রমে 1%, 1% ও 1%। তারের উপাদানের ঘনত্ব (ρ = m/πr²l) নির্ণয়ে সর্বোচ্চ শতকরা ত্রুটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3 %"},{"key":"b","text":"2 %"},{"key":"c","text":"8 %"},{"key":"d","text":"4 %"}]$j$::jsonb, 'engine:AP1.1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি তারের ভর, ব্যাসার্ধ ও দৈর্ঘ্য মাপার শতকরা ত্রুটি যথাক্রমে 1%, 1% ও 1%। তারের উপাদানের ঘনত্ব (ρ = m/πr²l) নির্ণয়ে সর্বোচ্চ শতকরা ত্রুটি কত?$j$ and x.source_note = 'engine:AP1.1.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Δρ/ρ = Δm/m + 2Δr/r + Δl/l।
= 1 + 2×1 + 1 = 4%।

অন্যগুলো কেন নয়:
- **ক:** r² — ব্যাসার্ধের ত্রুটি দ্বিগুণ হবে।
- **খ:** ভাগেও ত্রুটি যোগ হয়।
- **গ:** A common slip value — recheck each step.

> ঘাতযুক্ত রাশির ত্রুটি ঘাত দিয়ে গুণ হয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.1.5.t003', pg_temp.tid('phy1', 1, 5), 'template', 2, 'admission', 'bn', $j${"kind":"template","id":"AP1.1.5.t003","topic":5,"level":2,"vars":{"a":{"set":[12.3,25.6,40.2]},"ea":{"set":[0.1,0.2]},"b":{"set":[5.4,8.1,10.5]},"eb":{"set":[0.1,0.3]}},"variants":[{"stems":["দুটি দৈর্ঘ্য ({a} ± {ea}) cm ও ({b} ± {eb}) cm। এদের পার্থক্যের পরম ত্রুটি কত cm?"],"answer":"ea + eb","format":"r1","positive":true,"distractors":[{"expr":"abs(ea - eb) + 0.05","why":"বিয়োগেও পরম ত্রুটি যোগ হয়।"},{"expr":"(ea + eb)/2","why":"গড় নয়, যোগফল।"},{"expr":"ea*eb + 0.1","why":"পরম ত্রুটি যোগ করো।"}],"solution":["যোগ বা বিয়োগে পরম ত্রুটি যোগ হয়।","Δ = {ea} + {eb} = {=ea + eb|r1} cm।"],"unit":"cm"}],"concept":["যোগ-বিয়োগে পরম ত্রুটি, গুণ-ভাগে আপেক্ষিক ত্রুটি যোগ হয়।"],"constraints":["ea != eb"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি দৈর্ঘ্য (40.2 ± 0.2) cm ও (8.1 ± 0.3) cm। এদের পার্থক্যের পরম ত্রুটি কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 3, $j$[{"key":"a","text":"0.5 cm"},{"key":"b","text":"0.1 cm"},{"key":"c","text":"0.3 cm"},{"key":"d","text":"0.2 cm"}]$j$::jsonb, 'engine:AP1.1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$দুটি দৈর্ঘ্য (40.2 ± 0.2) cm ও (8.1 ± 0.3) cm। এদের পার্থক্যের পরম ত্রুটি কত cm?$j$ and x.source_note = 'engine:AP1.1.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$যোগ বা বিয়োগে পরম ত্রুটি যোগ হয়।
Δ = 0.2 + 0.3 = 0.5 cm।

অন্যগুলো কেন নয়:
- **খ:** বিয়োগেও পরম ত্রুটি যোগ হয়।
- **গ:** গড় নয়, যোগফল।
- **ঘ:** পরম ত্রুটি যোগ করো।

> যোগ-বিয়োগে পরম ত্রুটি, গুণ-ভাগে আপেক্ষিক ত্রুটি যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি দৈর্ঘ্য (12.3 ± 0.2) cm ও (8.1 ± 0.3) cm। এদের পার্থক্যের পরম ত্রুটি কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 3, $j$[{"key":"a","text":"0.1 cm"},{"key":"b","text":"0.5 cm"},{"key":"c","text":"0.3 cm"},{"key":"d","text":"0.2 cm"}]$j$::jsonb, 'engine:AP1.1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$দুটি দৈর্ঘ্য (12.3 ± 0.2) cm ও (8.1 ± 0.3) cm। এদের পার্থক্যের পরম ত্রুটি কত cm?$j$ and x.source_note = 'engine:AP1.1.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$যোগ বা বিয়োগে পরম ত্রুটি যোগ হয়।
Δ = 0.2 + 0.3 = 0.5 cm।

অন্যগুলো কেন নয়:
- **ক:** বিয়োগেও পরম ত্রুটি যোগ হয়।
- **গ:** গড় নয়, যোগফল।
- **ঘ:** পরম ত্রুটি যোগ করো।

> যোগ-বিয়োগে পরম ত্রুটি, গুণ-ভাগে আপেক্ষিক ত্রুটি যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি দৈর্ঘ্য (12.3 ± 0.1) cm ও (5.4 ± 0.3) cm। এদের পার্থক্যের পরম ত্রুটি কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 3, $j$[{"key":"a","text":"0.2 cm"},{"key":"b","text":"0.3 cm"},{"key":"c","text":"0.1 cm"},{"key":"d","text":"0.4 cm"}]$j$::jsonb, 'engine:AP1.1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$দুটি দৈর্ঘ্য (12.3 ± 0.1) cm ও (5.4 ± 0.3) cm। এদের পার্থক্যের পরম ত্রুটি কত cm?$j$ and x.source_note = 'engine:AP1.1.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$যোগ বা বিয়োগে পরম ত্রুটি যোগ হয়।
Δ = 0.1 + 0.3 = 0.4 cm।

অন্যগুলো কেন নয়:
- **ক:** গড় নয়, যোগফল।
- **খ:** বিয়োগেও পরম ত্রুটি যোগ হয়।
- **গ:** পরম ত্রুটি যোগ করো।

> যোগ-বিয়োগে পরম ত্রুটি, গুণ-ভাগে আপেক্ষিক ত্রুটি যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি দৈর্ঘ্য (25.6 ± 0.2) cm ও (5.4 ± 0.1) cm। এদের পার্থক্যের পরম ত্রুটি কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 3, $j$[{"key":"a","text":"0.6 cm"},{"key":"b","text":"0.1 cm"},{"key":"c","text":"0.2 cm"},{"key":"d","text":"0.3 cm"}]$j$::jsonb, 'engine:AP1.1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$দুটি দৈর্ঘ্য (25.6 ± 0.2) cm ও (5.4 ± 0.1) cm। এদের পার্থক্যের পরম ত্রুটি কত cm?$j$ and x.source_note = 'engine:AP1.1.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$যোগ বা বিয়োগে পরম ত্রুটি যোগ হয়।
Δ = 0.2 + 0.1 = 0.3 cm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** পরম ত্রুটি যোগ করো।
- **গ:** বিয়োগেও পরম ত্রুটি যোগ হয়।

> যোগ-বিয়োগে পরম ত্রুটি, গুণ-ভাগে আপেক্ষিক ত্রুটি যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি দৈর্ঘ্য (25.6 ± 0.2) cm ও (5.4 ± 0.1) cm। এদের পার্থক্যের পরম ত্রুটি কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 3, $j$[{"key":"a","text":"0.3 cm"},{"key":"b","text":"0.2 cm"},{"key":"c","text":"0.6 cm"},{"key":"d","text":"0.1 cm"}]$j$::jsonb, 'engine:AP1.1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$দুটি দৈর্ঘ্য (25.6 ± 0.2) cm ও (5.4 ± 0.1) cm। এদের পার্থক্যের পরম ত্রুটি কত cm?$j$ and x.source_note = 'engine:AP1.1.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$যোগ বা বিয়োগে পরম ত্রুটি যোগ হয়।
Δ = 0.2 + 0.1 = 0.3 cm।

অন্যগুলো কেন নয়:
- **খ:** বিয়োগেও পরম ত্রুটি যোগ হয়।
- **গ:** A common slip value — recheck each step.
- **ঘ:** পরম ত্রুটি যোগ করো।

> যোগ-বিয়োগে পরম ত্রুটি, গুণ-ভাগে আপেক্ষিক ত্রুটি যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি দৈর্ঘ্য (40.2 ± 0.1) cm ও (5.4 ± 0.3) cm। এদের পার্থক্যের পরম ত্রুটি কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 3, $j$[{"key":"a","text":"0.2 cm"},{"key":"b","text":"0.1 cm"},{"key":"c","text":"0.3 cm"},{"key":"d","text":"0.4 cm"}]$j$::jsonb, 'engine:AP1.1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$দুটি দৈর্ঘ্য (40.2 ± 0.1) cm ও (5.4 ± 0.3) cm। এদের পার্থক্যের পরম ত্রুটি কত cm?$j$ and x.source_note = 'engine:AP1.1.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$যোগ বা বিয়োগে পরম ত্রুটি যোগ হয়।
Δ = 0.1 + 0.3 = 0.4 cm।

অন্যগুলো কেন নয়:
- **ক:** গড় নয়, যোগফল।
- **খ:** পরম ত্রুটি যোগ করো।
- **গ:** বিয়োগেও পরম ত্রুটি যোগ হয়।

> যোগ-বিয়োগে পরম ত্রুটি, গুণ-ভাগে আপেক্ষিক ত্রুটি যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি দৈর্ঘ্য (25.6 ± 0.2) cm ও (8.1 ± 0.1) cm। এদের পার্থক্যের পরম ত্রুটি কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 3, $j$[{"key":"a","text":"0.6 cm"},{"key":"b","text":"0.1 cm"},{"key":"c","text":"0.2 cm"},{"key":"d","text":"0.3 cm"}]$j$::jsonb, 'engine:AP1.1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$দুটি দৈর্ঘ্য (25.6 ± 0.2) cm ও (8.1 ± 0.1) cm। এদের পার্থক্যের পরম ত্রুটি কত cm?$j$ and x.source_note = 'engine:AP1.1.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$যোগ বা বিয়োগে পরম ত্রুটি যোগ হয়।
Δ = 0.2 + 0.1 = 0.3 cm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** পরম ত্রুটি যোগ করো।
- **গ:** বিয়োগেও পরম ত্রুটি যোগ হয়।

> যোগ-বিয়োগে পরম ত্রুটি, গুণ-ভাগে আপেক্ষিক ত্রুটি যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি দৈর্ঘ্য (12.3 ± 0.2) cm ও (8.1 ± 0.3) cm। এদের পার্থক্যের পরম ত্রুটি কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 3, $j$[{"key":"a","text":"0.1 cm"},{"key":"b","text":"0.3 cm"},{"key":"c","text":"0.2 cm"},{"key":"d","text":"0.5 cm"}]$j$::jsonb, 'engine:AP1.1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$দুটি দৈর্ঘ্য (12.3 ± 0.2) cm ও (8.1 ± 0.3) cm। এদের পার্থক্যের পরম ত্রুটি কত cm?$j$ and x.source_note = 'engine:AP1.1.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$যোগ বা বিয়োগে পরম ত্রুটি যোগ হয়।
Δ = 0.2 + 0.3 = 0.5 cm।

অন্যগুলো কেন নয়:
- **ক:** বিয়োগেও পরম ত্রুটি যোগ হয়।
- **খ:** গড় নয়, যোগফল।
- **গ:** পরম ত্রুটি যোগ করো।

> যোগ-বিয়োগে পরম ত্রুটি, গুণ-ভাগে আপেক্ষিক ত্রুটি যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি দৈর্ঘ্য (40.2 ± 0.2) cm ও (8.1 ± 0.3) cm। এদের পার্থক্যের পরম ত্রুটি কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 3, $j$[{"key":"a","text":"0.2 cm"},{"key":"b","text":"0.5 cm"},{"key":"c","text":"0.1 cm"},{"key":"d","text":"0.3 cm"}]$j$::jsonb, 'engine:AP1.1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$দুটি দৈর্ঘ্য (40.2 ± 0.2) cm ও (8.1 ± 0.3) cm। এদের পার্থক্যের পরম ত্রুটি কত cm?$j$ and x.source_note = 'engine:AP1.1.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$যোগ বা বিয়োগে পরম ত্রুটি যোগ হয়।
Δ = 0.2 + 0.3 = 0.5 cm।

অন্যগুলো কেন নয়:
- **ক:** পরম ত্রুটি যোগ করো।
- **গ:** বিয়োগেও পরম ত্রুটি যোগ হয়।
- **ঘ:** গড় নয়, যোগফল।

> যোগ-বিয়োগে পরম ত্রুটি, গুণ-ভাগে আপেক্ষিক ত্রুটি যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি দৈর্ঘ্য (12.3 ± 0.2) cm ও (10.5 ± 0.3) cm। এদের পার্থক্যের পরম ত্রুটি কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 3, $j$[{"key":"a","text":"0.2 cm"},{"key":"b","text":"0.5 cm"},{"key":"c","text":"0.1 cm"},{"key":"d","text":"0.3 cm"}]$j$::jsonb, 'engine:AP1.1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$দুটি দৈর্ঘ্য (12.3 ± 0.2) cm ও (10.5 ± 0.3) cm। এদের পার্থক্যের পরম ত্রুটি কত cm?$j$ and x.source_note = 'engine:AP1.1.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$যোগ বা বিয়োগে পরম ত্রুটি যোগ হয়।
Δ = 0.2 + 0.3 = 0.5 cm।

অন্যগুলো কেন নয়:
- **ক:** পরম ত্রুটি যোগ করো।
- **গ:** বিয়োগেও পরম ত্রুটি যোগ হয়।
- **ঘ:** গড় নয়, যোগফল।

> যোগ-বিয়োগে পরম ত্রুটি, গুণ-ভাগে আপেক্ষিক ত্রুটি যোগ হয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.1.3.q001', pg_temp.tid('phy1', 1, 3), 'theory', 3, 'admission', 'bn', $j${"kind":"theory","id":"AP1.1.3.q001","topic":3,"level":3,"stems":["ভ্যান্ডার ওয়ালস সমীকরণ (P + a/V²)(V − b) = RT-এ a/b রাশির মাত্রা কোনটি?"],"options":["[ML²T⁻²]","[ML⁵T⁻²]","[L³]","[ML⁻¹T⁻²]"],"answer":0,"why_wrong":{"1":"এটি শুধু a-এর মাত্রা।","2":"এটি b-এর মাত্রা।","3":"এটি চাপের মাত্রা।"},"explanation":["a = PV² → [ML⁵T⁻²]; b = V → [L³]; a/b = [ML²T⁻²] — শক্তির মাত্রা।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভ্যান্ডার ওয়ালস সমীকরণ (P + a/V²)(V − b) = RT-এ a/b রাশির মাত্রা কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"[L³]"},{"key":"b","text":"[ML²T⁻²]"},{"key":"c","text":"[ML⁵T⁻²]"},{"key":"d","text":"[ML⁻¹T⁻²]"}]$j$::jsonb, 'engine:AP1.1.3.q001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 3) and not exists (select 1 from questions x where x.body = $j$ভ্যান্ডার ওয়ালস সমীকরণ (P + a/V²)(V − b) = RT-এ a/b রাশির মাত্রা কোনটি?$j$ and x.source_note = 'engine:AP1.1.3.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a = PV² → [ML⁵T⁻²]; b = V → [L³]; a/b = [ML²T⁻²] — শক্তির মাত্রা।

অন্যগুলো কেন নয়:
- **ক:** এটি b-এর মাত্রা।
- **গ:** এটি শুধু a-এর মাত্রা।
- **ঘ:** এটি চাপের মাত্রা।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.1.3.q002', pg_temp.tid('phy1', 1, 3), 'theory', 3, 'admission', 'bn', $j${"kind":"theory","id":"AP1.1.3.q002","topic":3,"level":3,"stems":["কোনো দোলকের পর্যায়কাল T দৈর্ঘ্য l, ভর m ও অভিকর্ষজ ত্বরণ g-এর উপর নির্ভর করে ধরলে মাত্রা বিশ্লেষণে পাওয়া যায় —"],"options":["T ∝ √(l/g), ভরের উপর নির্ভর করে না","T ∝ √(lg)","T ∝ m√(l/g)","T ∝ l/g"],"answer":0,"why_wrong":{"1":"মাত্রা [LT⁻²·L]^½ = L T⁻¹ — সময় নয়।","2":"মাত্রায় M থেকে যায়, তাই m-এর ঘাত শূন্য।","3":"মাত্রা T² হয়, T নয়।"},"explanation":["T = k·mˣlʸgᶻ → M: x = 0; L: y + z = 0; T: −2z = 1 → z = −½, y = ½।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো দোলকের পর্যায়কাল T দৈর্ঘ্য l, ভর m ও অভিকর্ষজ ত্বরণ g-এর উপর নির্ভর করে ধরলে মাত্রা বিশ্লেষণে পাওয়া যায় —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"T ∝ √(l/g), ভরের উপর নির্ভর করে না"},{"key":"b","text":"T ∝ l/g"},{"key":"c","text":"T ∝ √(lg)"},{"key":"d","text":"T ∝ m√(l/g)"}]$j$::jsonb, 'engine:AP1.1.3.q002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 3) and not exists (select 1 from questions x where x.body = $j$কোনো দোলকের পর্যায়কাল T দৈর্ঘ্য l, ভর m ও অভিকর্ষজ ত্বরণ g-এর উপর নির্ভর করে ধরলে মাত্রা বিশ্লেষণে পাওয়া যায় —$j$ and x.source_note = 'engine:AP1.1.3.q002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T = k·mˣlʸgᶻ → M: x = 0; L: y + z = 0; T: −2z = 1 → z = −½, y = ½।

অন্যগুলো কেন নয়:
- **খ:** মাত্রা T² হয়, T নয়।
- **গ:** মাত্রা [LT⁻²·L]^½ = L T⁻¹ — সময় নয়।
- **ঘ:** মাত্রায় M থেকে যায়, তাই m-এর ঘাত শূন্য।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.1.3.q003', pg_temp.tid('phy1', 1, 3), 'theory', 3, 'admission', 'bn', $j${"kind":"theory","id":"AP1.1.3.q003","topic":3,"level":3,"stems":["SI এককে G = 6.67×10⁻¹¹ N m² kg⁻²। CGS এককে এর মান —"],"options":["6.67×10⁻⁸","6.67×10⁻⁹","6.67×10⁻¹⁴","6.67×10⁻⁵"],"answer":0,"why_wrong":{"1":"মাত্রা [M⁻¹L³T⁻²] ধরে হিসাব করো: 10⁻¹¹×10³ = 10⁻⁸।","2":"kg→g ও m→cm দুটোই রূপান্তর করো।","3":"L³ এর রূপান্তর 10⁶, M⁻¹ এর 10⁻³।"},"explanation":["n₂ = n₁(M₁/M₂)⁻¹(L₁/L₂)³ = 6.67×10⁻¹¹ × (10³)⁻¹ × (10²)³ = 6.67×10⁻⁸।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$SI এককে G = 6.67×10⁻¹¹ N m² kg⁻²। CGS এককে এর মান —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6.67×10⁻⁹"},{"key":"b","text":"6.67×10⁻⁵"},{"key":"c","text":"6.67×10⁻⁸"},{"key":"d","text":"6.67×10⁻¹⁴"}]$j$::jsonb, 'engine:AP1.1.3.q003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 3) and not exists (select 1 from questions x where x.body = $j$SI এককে G = 6.67×10⁻¹¹ N m² kg⁻²। CGS এককে এর মান —$j$ and x.source_note = 'engine:AP1.1.3.q003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$n₂ = n₁(M₁/M₂)⁻¹(L₁/L₂)³ = 6.67×10⁻¹¹ × (10³)⁻¹ × (10²)³ = 6.67×10⁻⁸।

অন্যগুলো কেন নয়:
- **ক:** মাত্রা [M⁻¹L³T⁻²] ধরে হিসাব করো: 10⁻¹¹×10³ = 10⁻⁸।
- **খ:** L³ এর রূপান্তর 10⁶, M⁻¹ এর 10⁻³।
- **ঘ:** kg→g ও m→cm দুটোই রূপান্তর করো।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.1.5.q001', pg_temp.tid('phy1', 1, 5), 'theory', 2, 'admission', 'bn', $j${"kind":"theory","id":"AP1.1.5.q001","topic":5,"level":2,"stems":["0.004050 সংখ্যাটিতে তাৎপর্যপূর্ণ অঙ্ক কয়টি?"],"options":["4","3","6","7"],"answer":0,"why_wrong":{"1":"শেষের শূন্যটিও (দশমিকের পরে) তাৎপর্যপূর্ণ।","2":"শুরুর শূন্যগুলো তাৎপর্যপূর্ণ নয়।","3":"শুধু 4, 0, 5, 0 গণনা হবে।"},"explanation":["শুরুর শূন্য বাদ; 4, 0, 5 ও শেষের 0 → 4টি।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.004050 সংখ্যাটিতে তাৎপর্যপূর্ণ অঙ্ক কয়টি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"7"},{"key":"c","text":"3"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:AP1.1.5.q001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$0.004050 সংখ্যাটিতে তাৎপর্যপূর্ণ অঙ্ক কয়টি?$j$ and x.source_note = 'engine:AP1.1.5.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$শুরুর শূন্য বাদ; 4, 0, 5 ও শেষের 0 → 4টি।

অন্যগুলো কেন নয়:
- **ক:** শুরুর শূন্যগুলো তাৎপর্যপূর্ণ নয়।
- **খ:** শুধু 4, 0, 5, 0 গণনা হবে।
- **গ:** শেষের শূন্যটিও (দশমিকের পরে) তাৎপর্যপূর্ণ।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.2.2.t001', pg_temp.tid('phy1', 2, 2), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.2.2.t001","topic":2,"level":3,"vars":{"P":{"set":[3,5,6,8]},"Q":{"set":[4,7,10]},"th":{"set":[60,120,135]}},"variants":[{"stems":["{P} N ও {Q} N মানের দুটি বল একটি বিন্দুতে {th}° কোণে ক্রিয়া করছে। লব্ধির মান কত N?"],"answer":"sqrt(P*P + Q*Q + 2*P*Q*cos(th))","format":"r2","positive":true,"distractors":[{"expr":"sqrt(P*P + Q*Q)","why":"কোণ 90° নয়।"},{"expr":"P + Q","why":"এটা সর্বোচ্চ লব্ধি।"},{"expr":"sqrt(P*P + Q*Q - 2*P*Q*cos(th))","why":"সূত্রে +2PQcosθ।"}],"solution":["R² = P² + Q² + 2PQcosθ = {P}² + {Q}² + 2×{P}×{Q}×cos{th}°।","R ≈ {=sqrt(P*P + Q*Q + 2*P*Q*cos(th))|r2} N।"],"unit":"N"}],"concept":["θ বাড়লে লব্ধি কমে।"],"constraints":["P != Q"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$8 N ও 4 N মানের দুটি বল একটি বিন্দুতে 120° কোণে ক্রিয়া করছে। লব্ধির মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6.93 N"},{"key":"b","text":"10.58 N"},{"key":"c","text":"8.94 N"},{"key":"d","text":"12 N"}]$j$::jsonb, 'engine:AP1.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$8 N ও 4 N মানের দুটি বল একটি বিন্দুতে 120° কোণে ক্রিয়া করছে। লব্ধির মান কত N?$j$ and x.source_note = 'engine:AP1.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R² = P² + Q² + 2PQcosθ = 8² + 4² + 2×8×4×cos120°।
R ≈ 6.93 N।

অন্যগুলো কেন নয়:
- **খ:** সূত্রে +2PQcosθ।
- **গ:** কোণ 90° নয়।
- **ঘ:** এটা সর্বোচ্চ লব্ধি।

> θ বাড়লে লব্ধি কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 N ও 10 N মানের দুটি বল একটি বিন্দুতে 120° কোণে ক্রিয়া করছে। লব্ধির মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10.44 N"},{"key":"b","text":"13 N"},{"key":"c","text":"8.89 N"},{"key":"d","text":"11.79 N"}]$j$::jsonb, 'engine:AP1.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$3 N ও 10 N মানের দুটি বল একটি বিন্দুতে 120° কোণে ক্রিয়া করছে। লব্ধির মান কত N?$j$ and x.source_note = 'engine:AP1.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R² = P² + Q² + 2PQcosθ = 3² + 10² + 2×3×10×cos120°।
R ≈ 8.89 N।

অন্যগুলো কেন নয়:
- **ক:** কোণ 90° নয়।
- **খ:** এটা সর্বোচ্চ লব্ধি।
- **ঘ:** সূত্রে +2PQcosθ।

> θ বাড়লে লব্ধি কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$8 N ও 4 N মানের দুটি বল একটি বিন্দুতে 120° কোণে ক্রিয়া করছে। লব্ধির মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6.93 N"},{"key":"b","text":"12 N"},{"key":"c","text":"10.58 N"},{"key":"d","text":"8.94 N"}]$j$::jsonb, 'engine:AP1.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$8 N ও 4 N মানের দুটি বল একটি বিন্দুতে 120° কোণে ক্রিয়া করছে। লব্ধির মান কত N?$j$ and x.source_note = 'engine:AP1.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R² = P² + Q² + 2PQcosθ = 8² + 4² + 2×8×4×cos120°।
R ≈ 6.93 N।

অন্যগুলো কেন নয়:
- **খ:** এটা সর্বোচ্চ লব্ধি।
- **গ:** সূত্রে +2PQcosθ।
- **ঘ:** কোণ 90° নয়।

> θ বাড়লে লব্ধি কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 N ও 4 N মানের দুটি বল একটি বিন্দুতে 135° কোণে ক্রিয়া করছে। লব্ধির মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7 N"},{"key":"b","text":"5 N"},{"key":"c","text":"6.48 N"},{"key":"d","text":"2.83 N"}]$j$::jsonb, 'engine:AP1.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$3 N ও 4 N মানের দুটি বল একটি বিন্দুতে 135° কোণে ক্রিয়া করছে। লব্ধির মান কত N?$j$ and x.source_note = 'engine:AP1.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$R² = P² + Q² + 2PQcosθ = 3² + 4² + 2×3×4×cos135°।
R ≈ 2.83 N।

অন্যগুলো কেন নয়:
- **ক:** এটা সর্বোচ্চ লব্ধি।
- **খ:** কোণ 90° নয়।
- **গ:** সূত্রে +2PQcosθ।

> θ বাড়লে লব্ধি কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 N ও 7 N মানের দুটি বল একটি বিন্দুতে 120° কোণে ক্রিয়া করছে। লব্ধির মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"11.27 N"},{"key":"b","text":"6.56 N"},{"key":"c","text":"9.22 N"},{"key":"d","text":"13 N"}]$j$::jsonb, 'engine:AP1.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$6 N ও 7 N মানের দুটি বল একটি বিন্দুতে 120° কোণে ক্রিয়া করছে। লব্ধির মান কত N?$j$ and x.source_note = 'engine:AP1.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R² = P² + Q² + 2PQcosθ = 6² + 7² + 2×6×7×cos120°।
R ≈ 6.56 N।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে +2PQcosθ।
- **গ:** কোণ 90° নয়।
- **ঘ:** এটা সর্বোচ্চ লব্ধি।

> θ বাড়লে লব্ধি কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 N ও 4 N মানের দুটি বল একটি বিন্দুতে 135° কোণে ক্রিয়া করছে। লব্ধির মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"9.27 N"},{"key":"b","text":"10 N"},{"key":"c","text":"7.21 N"},{"key":"d","text":"4.25 N"}]$j$::jsonb, 'engine:AP1.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$6 N ও 4 N মানের দুটি বল একটি বিন্দুতে 135° কোণে ক্রিয়া করছে। লব্ধির মান কত N?$j$ and x.source_note = 'engine:AP1.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$R² = P² + Q² + 2PQcosθ = 6² + 4² + 2×6×4×cos135°।
R ≈ 4.25 N।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে +2PQcosθ।
- **খ:** এটা সর্বোচ্চ লব্ধি।
- **গ:** কোণ 90° নয়।

> θ বাড়লে লব্ধি কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$8 N ও 4 N মানের দুটি বল একটি বিন্দুতে 120° কোণে ক্রিয়া করছে। লব্ধির মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8.94 N"},{"key":"b","text":"6.93 N"},{"key":"c","text":"12 N"},{"key":"d","text":"10.58 N"}]$j$::jsonb, 'engine:AP1.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$8 N ও 4 N মানের দুটি বল একটি বিন্দুতে 120° কোণে ক্রিয়া করছে। লব্ধির মান কত N?$j$ and x.source_note = 'engine:AP1.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R² = P² + Q² + 2PQcosθ = 8² + 4² + 2×8×4×cos120°।
R ≈ 6.93 N।

অন্যগুলো কেন নয়:
- **ক:** কোণ 90° নয়।
- **গ:** এটা সর্বোচ্চ লব্ধি।
- **ঘ:** সূত্রে +2PQcosθ।

> θ বাড়লে লব্ধি কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$8 N ও 10 N মানের দুটি বল একটি বিন্দুতে 120° কোণে ক্রিয়া করছে। লব্ধির মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"12.81 N"},{"key":"b","text":"18 N"},{"key":"c","text":"9.17 N"},{"key":"d","text":"15.62 N"}]$j$::jsonb, 'engine:AP1.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$8 N ও 10 N মানের দুটি বল একটি বিন্দুতে 120° কোণে ক্রিয়া করছে। লব্ধির মান কত N?$j$ and x.source_note = 'engine:AP1.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R² = P² + Q² + 2PQcosθ = 8² + 10² + 2×8×10×cos120°।
R ≈ 9.17 N।

অন্যগুলো কেন নয়:
- **ক:** কোণ 90° নয়।
- **খ:** এটা সর্বোচ্চ লব্ধি।
- **ঘ:** সূত্রে +2PQcosθ।

> θ বাড়লে লব্ধি কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$8 N ও 7 N মানের দুটি বল একটি বিন্দুতে 120° কোণে ক্রিয়া করছে। লব্ধির মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"13 N"},{"key":"b","text":"7.55 N"},{"key":"c","text":"10.63 N"},{"key":"d","text":"15 N"}]$j$::jsonb, 'engine:AP1.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$8 N ও 7 N মানের দুটি বল একটি বিন্দুতে 120° কোণে ক্রিয়া করছে। লব্ধির মান কত N?$j$ and x.source_note = 'engine:AP1.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R² = P² + Q² + 2PQcosθ = 8² + 7² + 2×8×7×cos120°।
R ≈ 7.55 N।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে +2PQcosθ।
- **গ:** কোণ 90° নয়।
- **ঘ:** এটা সর্বোচ্চ লব্ধি।

> θ বাড়লে লব্ধি কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$8 N ও 7 N মানের দুটি বল একটি বিন্দুতে 135° কোণে ক্রিয়া করছে। লব্ধির মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5.81 N"},{"key":"b","text":"10.63 N"},{"key":"c","text":"15 N"},{"key":"d","text":"13.86 N"}]$j$::jsonb, 'engine:AP1.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$8 N ও 7 N মানের দুটি বল একটি বিন্দুতে 135° কোণে ক্রিয়া করছে। লব্ধির মান কত N?$j$ and x.source_note = 'engine:AP1.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R² = P² + Q² + 2PQcosθ = 8² + 7² + 2×8×7×cos135°।
R ≈ 5.81 N।

অন্যগুলো কেন নয়:
- **খ:** কোণ 90° নয়।
- **গ:** এটা সর্বোচ্চ লব্ধি।
- **ঘ:** সূত্রে +2PQcosθ।

> θ বাড়লে লব্ধি কমে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.2.2.t002', pg_temp.tid('phy1', 2, 2), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.2.2.t002","topic":2,"level":3,"vars":{"P":{"set":[3,5,6,9]},"Q":{"set":[10,13,15]}},"variants":[{"stems":["P = {P} N ও Q = {Q} N দুটি বলের লব্ধি P বলের সাথে লম্ব। লব্ধির মান কত N?"],"answer":"sqrt(Q*Q - P*P)","format":"r2","positive":true,"distractors":[{"expr":"sqrt(Q*Q + P*P)","why":"লব্ধি P-এর লম্ব হলে R² = Q² − P²।"},{"expr":"Q - P","why":"ভেক্টর যোগে সরাসরি বিয়োগ নয়।"},{"expr":"Q","why":"লব্ধি Q-এর চেয়ে ছোট।"}],"solution":["P + Qcosθ = 0 → Qcosθ = −P।","R² = Q² − P² → R = {=sqrt(Q*Q - P*P)|r2} N।"],"unit":"N"}],"concept":["লব্ধি P-এর লম্ব হলে P, R, Q একটি সমকোণী ত্রিভুজ গঠন করে, Q অতিভুজ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P = 6 N ও Q = 13 N দুটি বলের লব্ধি P বলের সাথে লম্ব। লব্ধির মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"13 N"},{"key":"b","text":"14.32 N"},{"key":"c","text":"7 N"},{"key":"d","text":"11.53 N"}]$j$::jsonb, 'engine:AP1.2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$P = 6 N ও Q = 13 N দুটি বলের লব্ধি P বলের সাথে লম্ব। লব্ধির মান কত N?$j$ and x.source_note = 'engine:AP1.2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P + Qcosθ = 0 → Qcosθ = −P।
R² = Q² − P² → R = 11.53 N।

অন্যগুলো কেন নয়:
- **ক:** লব্ধি Q-এর চেয়ে ছোট।
- **খ:** লব্ধি P-এর লম্ব হলে R² = Q² − P²।
- **গ:** ভেক্টর যোগে সরাসরি বিয়োগ নয়।

> লব্ধি P-এর লম্ব হলে P, R, Q একটি সমকোণী ত্রিভুজ গঠন করে, Q অতিভুজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P = 9 N ও Q = 15 N দুটি বলের লব্ধি P বলের সাথে লম্ব। লব্ধির মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"17.49 N"},{"key":"b","text":"6 N"},{"key":"c","text":"12 N"},{"key":"d","text":"15 N"}]$j$::jsonb, 'engine:AP1.2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$P = 9 N ও Q = 15 N দুটি বলের লব্ধি P বলের সাথে লম্ব। লব্ধির মান কত N?$j$ and x.source_note = 'engine:AP1.2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P + Qcosθ = 0 → Qcosθ = −P।
R² = Q² − P² → R = 12 N।

অন্যগুলো কেন নয়:
- **ক:** লব্ধি P-এর লম্ব হলে R² = Q² − P²।
- **খ:** ভেক্টর যোগে সরাসরি বিয়োগ নয়।
- **ঘ:** লব্ধি Q-এর চেয়ে ছোট।

> লব্ধি P-এর লম্ব হলে P, R, Q একটি সমকোণী ত্রিভুজ গঠন করে, Q অতিভুজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P = 9 N ও Q = 15 N দুটি বলের লব্ধি P বলের সাথে লম্ব। লব্ধির মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"17.49 N"},{"key":"b","text":"15 N"},{"key":"c","text":"6 N"},{"key":"d","text":"12 N"}]$j$::jsonb, 'engine:AP1.2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$P = 9 N ও Q = 15 N দুটি বলের লব্ধি P বলের সাথে লম্ব। লব্ধির মান কত N?$j$ and x.source_note = 'engine:AP1.2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P + Qcosθ = 0 → Qcosθ = −P।
R² = Q² − P² → R = 12 N।

অন্যগুলো কেন নয়:
- **ক:** লব্ধি P-এর লম্ব হলে R² = Q² − P²।
- **খ:** লব্ধি Q-এর চেয়ে ছোট।
- **গ:** ভেক্টর যোগে সরাসরি বিয়োগ নয়।

> লব্ধি P-এর লম্ব হলে P, R, Q একটি সমকোণী ত্রিভুজ গঠন করে, Q অতিভুজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P = 3 N ও Q = 15 N দুটি বলের লব্ধি P বলের সাথে লম্ব। লব্ধির মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"14.7 N"},{"key":"b","text":"15 N"},{"key":"c","text":"15.3 N"},{"key":"d","text":"12 N"}]$j$::jsonb, 'engine:AP1.2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$P = 3 N ও Q = 15 N দুটি বলের লব্ধি P বলের সাথে লম্ব। লব্ধির মান কত N?$j$ and x.source_note = 'engine:AP1.2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P + Qcosθ = 0 → Qcosθ = −P।
R² = Q² − P² → R = 14.7 N।

অন্যগুলো কেন নয়:
- **খ:** লব্ধি Q-এর চেয়ে ছোট।
- **গ:** লব্ধি P-এর লম্ব হলে R² = Q² − P²।
- **ঘ:** ভেক্টর যোগে সরাসরি বিয়োগ নয়।

> লব্ধি P-এর লম্ব হলে P, R, Q একটি সমকোণী ত্রিভুজ গঠন করে, Q অতিভুজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P = 5 N ও Q = 10 N দুটি বলের লব্ধি P বলের সাথে লম্ব। লব্ধির মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5 N"},{"key":"b","text":"11.18 N"},{"key":"c","text":"8.66 N"},{"key":"d","text":"10 N"}]$j$::jsonb, 'engine:AP1.2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$P = 5 N ও Q = 10 N দুটি বলের লব্ধি P বলের সাথে লম্ব। লব্ধির মান কত N?$j$ and x.source_note = 'engine:AP1.2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P + Qcosθ = 0 → Qcosθ = −P।
R² = Q² − P² → R = 8.66 N।

অন্যগুলো কেন নয়:
- **ক:** ভেক্টর যোগে সরাসরি বিয়োগ নয়।
- **খ:** লব্ধি P-এর লম্ব হলে R² = Q² − P²।
- **ঘ:** লব্ধি Q-এর চেয়ে ছোট।

> লব্ধি P-এর লম্ব হলে P, R, Q একটি সমকোণী ত্রিভুজ গঠন করে, Q অতিভুজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P = 6 N ও Q = 15 N দুটি বলের লব্ধি P বলের সাথে লম্ব। লব্ধির মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"13.75 N"},{"key":"b","text":"15 N"},{"key":"c","text":"9 N"},{"key":"d","text":"16.16 N"}]$j$::jsonb, 'engine:AP1.2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$P = 6 N ও Q = 15 N দুটি বলের লব্ধি P বলের সাথে লম্ব। লব্ধির মান কত N?$j$ and x.source_note = 'engine:AP1.2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P + Qcosθ = 0 → Qcosθ = −P।
R² = Q² − P² → R = 13.75 N।

অন্যগুলো কেন নয়:
- **খ:** লব্ধি Q-এর চেয়ে ছোট।
- **গ:** ভেক্টর যোগে সরাসরি বিয়োগ নয়।
- **ঘ:** লব্ধি P-এর লম্ব হলে R² = Q² − P²।

> লব্ধি P-এর লম্ব হলে P, R, Q একটি সমকোণী ত্রিভুজ গঠন করে, Q অতিভুজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P = 3 N ও Q = 13 N দুটি বলের লব্ধি P বলের সাথে লম্ব। লব্ধির মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"13.34 N"},{"key":"b","text":"12.65 N"},{"key":"c","text":"10 N"},{"key":"d","text":"13 N"}]$j$::jsonb, 'engine:AP1.2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$P = 3 N ও Q = 13 N দুটি বলের লব্ধি P বলের সাথে লম্ব। লব্ধির মান কত N?$j$ and x.source_note = 'engine:AP1.2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P + Qcosθ = 0 → Qcosθ = −P।
R² = Q² − P² → R = 12.65 N।

অন্যগুলো কেন নয়:
- **ক:** লব্ধি P-এর লম্ব হলে R² = Q² − P²।
- **গ:** ভেক্টর যোগে সরাসরি বিয়োগ নয়।
- **ঘ:** লব্ধি Q-এর চেয়ে ছোট।

> লব্ধি P-এর লম্ব হলে P, R, Q একটি সমকোণী ত্রিভুজ গঠন করে, Q অতিভুজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P = 3 N ও Q = 15 N দুটি বলের লব্ধি P বলের সাথে লম্ব। লব্ধির মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"15.3 N"},{"key":"b","text":"12 N"},{"key":"c","text":"15 N"},{"key":"d","text":"14.7 N"}]$j$::jsonb, 'engine:AP1.2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$P = 3 N ও Q = 15 N দুটি বলের লব্ধি P বলের সাথে লম্ব। লব্ধির মান কত N?$j$ and x.source_note = 'engine:AP1.2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P + Qcosθ = 0 → Qcosθ = −P।
R² = Q² − P² → R = 14.7 N।

অন্যগুলো কেন নয়:
- **ক:** লব্ধি P-এর লম্ব হলে R² = Q² − P²।
- **খ:** ভেক্টর যোগে সরাসরি বিয়োগ নয়।
- **গ:** লব্ধি Q-এর চেয়ে ছোট।

> লব্ধি P-এর লম্ব হলে P, R, Q একটি সমকোণী ত্রিভুজ গঠন করে, Q অতিভুজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P = 3 N ও Q = 10 N দুটি বলের লব্ধি P বলের সাথে লম্ব। লব্ধির মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7 N"},{"key":"b","text":"10 N"},{"key":"c","text":"9.54 N"},{"key":"d","text":"10.44 N"}]$j$::jsonb, 'engine:AP1.2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$P = 3 N ও Q = 10 N দুটি বলের লব্ধি P বলের সাথে লম্ব। লব্ধির মান কত N?$j$ and x.source_note = 'engine:AP1.2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P + Qcosθ = 0 → Qcosθ = −P।
R² = Q² − P² → R = 9.54 N।

অন্যগুলো কেন নয়:
- **ক:** ভেক্টর যোগে সরাসরি বিয়োগ নয়।
- **খ:** লব্ধি Q-এর চেয়ে ছোট।
- **ঘ:** লব্ধি P-এর লম্ব হলে R² = Q² − P²।

> লব্ধি P-এর লম্ব হলে P, R, Q একটি সমকোণী ত্রিভুজ গঠন করে, Q অতিভুজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P = 5 N ও Q = 15 N দুটি বলের লব্ধি P বলের সাথে লম্ব। লব্ধির মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"15.81 N"},{"key":"b","text":"15 N"},{"key":"c","text":"14.14 N"},{"key":"d","text":"10 N"}]$j$::jsonb, 'engine:AP1.2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$P = 5 N ও Q = 15 N দুটি বলের লব্ধি P বলের সাথে লম্ব। লব্ধির মান কত N?$j$ and x.source_note = 'engine:AP1.2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P + Qcosθ = 0 → Qcosθ = −P।
R² = Q² − P² → R = 14.14 N।

অন্যগুলো কেন নয়:
- **ক:** লব্ধি P-এর লম্ব হলে R² = Q² − P²।
- **খ:** লব্ধি Q-এর চেয়ে ছোট।
- **ঘ:** ভেক্টর যোগে সরাসরি বিয়োগ নয়।

> লব্ধি P-এর লম্ব হলে P, R, Q একটি সমকোণী ত্রিভুজ গঠন করে, Q অতিভুজ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.2.4.t001', pg_temp.tid('phy1', 2, 4), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.2.4.t001","topic":4,"level":3,"vars":{"d":{"set":[100,150,200,300]},"u":{"set":[4,5,8,10]},"v":{"set":[2,3]}},"variants":[{"stems":["{d} m প্রশস্ত নদীতে স্রোতের বেগ {v} m/s। স্থির পানিতে {u} m/s বেগের নৌকা সবচেয়ে কম সময়ে নদী পার হলো। নৌকাটি অপর পাড়ে কত m ভাটিতে পৌঁছাবে?"],"answer":"v*d/u","format":"r1","positive":true,"distractors":[{"expr":"u*d/v","why":"সময় = d/u; ভাটি = v × সময়।"},{"expr":"d","why":"ভাটি সরণ ভিন্ন।"},{"expr":"d/sqrt(u*u - v*v)*v","why":"সবচেয়ে কম সময়ে নৌকা সোজা অপর পাড়ের দিকে চালানো হয়।"}],"solution":["সবচেয়ে কম সময়: t = d/u = {d}/{u}।","ভাটি সরণ = v t = {v}×{d}/{u} = {=v*d/u|r1} m।"],"unit":"m"}],"concept":["ন্যূনতম সময়ে পার হতে নৌকা পাড়ের লম্ব দিকে চালাতে হয়।"],"constraints":["u > v"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 m প্রশস্ত নদীতে স্রোতের বেগ 3 m/s। স্থির পানিতে 4 m/s বেগের নৌকা সবচেয়ে কম সময়ে নদী পার হলো। নৌকাটি অপর পাড়ে কত m ভাটিতে পৌঁছাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"266.7 m"},{"key":"b","text":"226.8 m"},{"key":"c","text":"150 m"},{"key":"d","text":"200 m"}]$j$::jsonb, 'engine:AP1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$200 m প্রশস্ত নদীতে স্রোতের বেগ 3 m/s। স্থির পানিতে 4 m/s বেগের নৌকা সবচেয়ে কম সময়ে নদী পার হলো। নৌকাটি অপর পাড়ে কত m ভাটিতে পৌঁছাবে?$j$ and x.source_note = 'engine:AP1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সবচেয়ে কম সময়: t = d/u = 200/4।
ভাটি সরণ = v t = 3×200/4 = 150 m।

অন্যগুলো কেন নয়:
- **ক:** সময় = d/u; ভাটি = v × সময়।
- **খ:** সবচেয়ে কম সময়ে নৌকা সোজা অপর পাড়ের দিকে চালানো হয়।
- **ঘ:** ভাটি সরণ ভিন্ন।

> ন্যূনতম সময়ে পার হতে নৌকা পাড়ের লম্ব দিকে চালাতে হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$150 m প্রশস্ত নদীতে স্রোতের বেগ 3 m/s। স্থির পানিতে 4 m/s বেগের নৌকা সবচেয়ে কম সময়ে নদী পার হলো। নৌকাটি অপর পাড়ে কত m ভাটিতে পৌঁছাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"112.5 m"},{"key":"b","text":"170.1 m"},{"key":"c","text":"200 m"},{"key":"d","text":"150 m"}]$j$::jsonb, 'engine:AP1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$150 m প্রশস্ত নদীতে স্রোতের বেগ 3 m/s। স্থির পানিতে 4 m/s বেগের নৌকা সবচেয়ে কম সময়ে নদী পার হলো। নৌকাটি অপর পাড়ে কত m ভাটিতে পৌঁছাবে?$j$ and x.source_note = 'engine:AP1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সবচেয়ে কম সময়: t = d/u = 150/4।
ভাটি সরণ = v t = 3×150/4 = 112.5 m।

অন্যগুলো কেন নয়:
- **খ:** সবচেয়ে কম সময়ে নৌকা সোজা অপর পাড়ের দিকে চালানো হয়।
- **গ:** সময় = d/u; ভাটি = v × সময়।
- **ঘ:** ভাটি সরণ ভিন্ন।

> ন্যূনতম সময়ে পার হতে নৌকা পাড়ের লম্ব দিকে চালাতে হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 m প্রশস্ত নদীতে স্রোতের বেগ 3 m/s। স্থির পানিতে 5 m/s বেগের নৌকা সবচেয়ে কম সময়ে নদী পার হলো। নৌকাটি অপর পাড়ে কত m ভাটিতে পৌঁছাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"100 m"},{"key":"b","text":"166.7 m"},{"key":"c","text":"60 m"},{"key":"d","text":"75 m"}]$j$::jsonb, 'engine:AP1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$100 m প্রশস্ত নদীতে স্রোতের বেগ 3 m/s। স্থির পানিতে 5 m/s বেগের নৌকা সবচেয়ে কম সময়ে নদী পার হলো। নৌকাটি অপর পাড়ে কত m ভাটিতে পৌঁছাবে?$j$ and x.source_note = 'engine:AP1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সবচেয়ে কম সময়: t = d/u = 100/5।
ভাটি সরণ = v t = 3×100/5 = 60 m।

অন্যগুলো কেন নয়:
- **ক:** ভাটি সরণ ভিন্ন।
- **খ:** সময় = d/u; ভাটি = v × সময়।
- **ঘ:** সবচেয়ে কম সময়ে নৌকা সোজা অপর পাড়ের দিকে চালানো হয়।

> ন্যূনতম সময়ে পার হতে নৌকা পাড়ের লম্ব দিকে চালাতে হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$300 m প্রশস্ত নদীতে স্রোতের বেগ 3 m/s। স্থির পানিতে 10 m/s বেগের নৌকা সবচেয়ে কম সময়ে নদী পার হলো। নৌকাটি অপর পাড়ে কত m ভাটিতে পৌঁছাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"300 m"},{"key":"b","text":"1000 m"},{"key":"c","text":"94.3 m"},{"key":"d","text":"90 m"}]$j$::jsonb, 'engine:AP1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$300 m প্রশস্ত নদীতে স্রোতের বেগ 3 m/s। স্থির পানিতে 10 m/s বেগের নৌকা সবচেয়ে কম সময়ে নদী পার হলো। নৌকাটি অপর পাড়ে কত m ভাটিতে পৌঁছাবে?$j$ and x.source_note = 'engine:AP1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সবচেয়ে কম সময়: t = d/u = 300/10।
ভাটি সরণ = v t = 3×300/10 = 90 m।

অন্যগুলো কেন নয়:
- **ক:** ভাটি সরণ ভিন্ন।
- **খ:** সময় = d/u; ভাটি = v × সময়।
- **গ:** সবচেয়ে কম সময়ে নৌকা সোজা অপর পাড়ের দিকে চালানো হয়।

> ন্যূনতম সময়ে পার হতে নৌকা পাড়ের লম্ব দিকে চালাতে হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$300 m প্রশস্ত নদীতে স্রোতের বেগ 2 m/s। স্থির পানিতে 4 m/s বেগের নৌকা সবচেয়ে কম সময়ে নদী পার হলো। নৌকাটি অপর পাড়ে কত m ভাটিতে পৌঁছাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"300 m"},{"key":"b","text":"600 m"},{"key":"c","text":"173.2 m"},{"key":"d","text":"150 m"}]$j$::jsonb, 'engine:AP1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$300 m প্রশস্ত নদীতে স্রোতের বেগ 2 m/s। স্থির পানিতে 4 m/s বেগের নৌকা সবচেয়ে কম সময়ে নদী পার হলো। নৌকাটি অপর পাড়ে কত m ভাটিতে পৌঁছাবে?$j$ and x.source_note = 'engine:AP1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সবচেয়ে কম সময়: t = d/u = 300/4।
ভাটি সরণ = v t = 2×300/4 = 150 m।

অন্যগুলো কেন নয়:
- **ক:** ভাটি সরণ ভিন্ন।
- **খ:** সময় = d/u; ভাটি = v × সময়।
- **গ:** সবচেয়ে কম সময়ে নৌকা সোজা অপর পাড়ের দিকে চালানো হয়।

> ন্যূনতম সময়ে পার হতে নৌকা পাড়ের লম্ব দিকে চালাতে হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$150 m প্রশস্ত নদীতে স্রোতের বেগ 2 m/s। স্থির পানিতে 5 m/s বেগের নৌকা সবচেয়ে কম সময়ে নদী পার হলো। নৌকাটি অপর পাড়ে কত m ভাটিতে পৌঁছাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"65.5 m"},{"key":"b","text":"150 m"},{"key":"c","text":"60 m"},{"key":"d","text":"375 m"}]$j$::jsonb, 'engine:AP1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$150 m প্রশস্ত নদীতে স্রোতের বেগ 2 m/s। স্থির পানিতে 5 m/s বেগের নৌকা সবচেয়ে কম সময়ে নদী পার হলো। নৌকাটি অপর পাড়ে কত m ভাটিতে পৌঁছাবে?$j$ and x.source_note = 'engine:AP1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সবচেয়ে কম সময়: t = d/u = 150/5।
ভাটি সরণ = v t = 2×150/5 = 60 m।

অন্যগুলো কেন নয়:
- **ক:** সবচেয়ে কম সময়ে নৌকা সোজা অপর পাড়ের দিকে চালানো হয়।
- **খ:** ভাটি সরণ ভিন্ন।
- **ঘ:** সময় = d/u; ভাটি = v × সময়।

> ন্যূনতম সময়ে পার হতে নৌকা পাড়ের লম্ব দিকে চালাতে হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$150 m প্রশস্ত নদীতে স্রোতের বেগ 2 m/s। স্থির পানিতে 4 m/s বেগের নৌকা সবচেয়ে কম সময়ে নদী পার হলো। নৌকাটি অপর পাড়ে কত m ভাটিতে পৌঁছাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"300 m"},{"key":"b","text":"150 m"},{"key":"c","text":"86.6 m"},{"key":"d","text":"75 m"}]$j$::jsonb, 'engine:AP1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$150 m প্রশস্ত নদীতে স্রোতের বেগ 2 m/s। স্থির পানিতে 4 m/s বেগের নৌকা সবচেয়ে কম সময়ে নদী পার হলো। নৌকাটি অপর পাড়ে কত m ভাটিতে পৌঁছাবে?$j$ and x.source_note = 'engine:AP1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সবচেয়ে কম সময়: t = d/u = 150/4।
ভাটি সরণ = v t = 2×150/4 = 75 m।

অন্যগুলো কেন নয়:
- **ক:** সময় = d/u; ভাটি = v × সময়।
- **খ:** ভাটি সরণ ভিন্ন।
- **গ:** সবচেয়ে কম সময়ে নৌকা সোজা অপর পাড়ের দিকে চালানো হয়।

> ন্যূনতম সময়ে পার হতে নৌকা পাড়ের লম্ব দিকে চালাতে হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 m প্রশস্ত নদীতে স্রোতের বেগ 3 m/s। স্থির পানিতে 4 m/s বেগের নৌকা সবচেয়ে কম সময়ে নদী পার হলো। নৌকাটি অপর পাড়ে কত m ভাটিতে পৌঁছাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"75 m"},{"key":"b","text":"113.4 m"},{"key":"c","text":"100 m"},{"key":"d","text":"133.3 m"}]$j$::jsonb, 'engine:AP1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$100 m প্রশস্ত নদীতে স্রোতের বেগ 3 m/s। স্থির পানিতে 4 m/s বেগের নৌকা সবচেয়ে কম সময়ে নদী পার হলো। নৌকাটি অপর পাড়ে কত m ভাটিতে পৌঁছাবে?$j$ and x.source_note = 'engine:AP1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সবচেয়ে কম সময়: t = d/u = 100/4।
ভাটি সরণ = v t = 3×100/4 = 75 m।

অন্যগুলো কেন নয়:
- **খ:** সবচেয়ে কম সময়ে নৌকা সোজা অপর পাড়ের দিকে চালানো হয়।
- **গ:** ভাটি সরণ ভিন্ন।
- **ঘ:** সময় = d/u; ভাটি = v × সময়।

> ন্যূনতম সময়ে পার হতে নৌকা পাড়ের লম্ব দিকে চালাতে হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 m প্রশস্ত নদীতে স্রোতের বেগ 3 m/s। স্থির পানিতে 10 m/s বেগের নৌকা সবচেয়ে কম সময়ে নদী পার হলো। নৌকাটি অপর পাড়ে কত m ভাটিতে পৌঁছাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"333.3 m"},{"key":"b","text":"100 m"},{"key":"c","text":"31.4 m"},{"key":"d","text":"30 m"}]$j$::jsonb, 'engine:AP1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$100 m প্রশস্ত নদীতে স্রোতের বেগ 3 m/s। স্থির পানিতে 10 m/s বেগের নৌকা সবচেয়ে কম সময়ে নদী পার হলো। নৌকাটি অপর পাড়ে কত m ভাটিতে পৌঁছাবে?$j$ and x.source_note = 'engine:AP1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সবচেয়ে কম সময়: t = d/u = 100/10।
ভাটি সরণ = v t = 3×100/10 = 30 m।

অন্যগুলো কেন নয়:
- **ক:** সময় = d/u; ভাটি = v × সময়।
- **খ:** ভাটি সরণ ভিন্ন।
- **গ:** সবচেয়ে কম সময়ে নৌকা সোজা অপর পাড়ের দিকে চালানো হয়।

> ন্যূনতম সময়ে পার হতে নৌকা পাড়ের লম্ব দিকে চালাতে হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$300 m প্রশস্ত নদীতে স্রোতের বেগ 2 m/s। স্থির পানিতে 10 m/s বেগের নৌকা সবচেয়ে কম সময়ে নদী পার হলো। নৌকাটি অপর পাড়ে কত m ভাটিতে পৌঁছাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"61.2 m"},{"key":"b","text":"60 m"},{"key":"c","text":"1500 m"},{"key":"d","text":"300 m"}]$j$::jsonb, 'engine:AP1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$300 m প্রশস্ত নদীতে স্রোতের বেগ 2 m/s। স্থির পানিতে 10 m/s বেগের নৌকা সবচেয়ে কম সময়ে নদী পার হলো। নৌকাটি অপর পাড়ে কত m ভাটিতে পৌঁছাবে?$j$ and x.source_note = 'engine:AP1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সবচেয়ে কম সময়: t = d/u = 300/10।
ভাটি সরণ = v t = 2×300/10 = 60 m।

অন্যগুলো কেন নয়:
- **ক:** সবচেয়ে কম সময়ে নৌকা সোজা অপর পাড়ের দিকে চালানো হয়।
- **গ:** সময় = d/u; ভাটি = v × সময়।
- **ঘ:** ভাটি সরণ ভিন্ন।

> ন্যূনতম সময়ে পার হতে নৌকা পাড়ের লম্ব দিকে চালাতে হয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.2.4.t002', pg_temp.tid('phy1', 2, 4), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.2.4.t002","topic":4,"level":3,"vars":{"d":{"set":[120,200,300]},"u":{"set":[5,10,13]},"v":{"set":[3,4]}},"variants":[{"stems":["{d} m প্রশস্ত নদীতে স্রোতের বেগ {v} m/s; নৌকার বেগ {u} m/s। নৌকাটি ঠিক সোজাসুজি অপর পাড়ে পৌঁছাতে কত সময় লাগবে?"],"answer":"d/sqrt(u*u - v*v)","format":"r1","positive":true,"distractors":[{"expr":"d/u","why":"এটা ন্যূনতম সময়, সোজা পথের নয়।"},{"expr":"d/(u - v)","why":"উপাংশ √(u² − v²)।"},{"expr":"d/sqrt(u*u + v*v)","why":"লব্ধি বেগ √(u² − v²)।"}],"solution":["উজানে কোণ রেখে চালালে আড়াআড়ি বেগ = √(u² − v²) = {=sqrt(u*u - v*v)|r2} m/s।","t = {d}/{=sqrt(u*u - v*v)|r2} ≈ {=d/sqrt(u*u - v*v)|r1} s।"],"unit":"s"}],"concept":["সবচেয়ে কম দূরত্বে (সোজা) পার হতে u > v হতে হবে।"],"constraints":["u > v"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$300 m প্রশস্ত নদীতে স্রোতের বেগ 4 m/s; নৌকার বেগ 13 m/s। নৌকাটি ঠিক সোজাসুজি অপর পাড়ে পৌঁছাতে কত সময় লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"23.1 s"},{"key":"b","text":"24.3 s"},{"key":"c","text":"22.1 s"},{"key":"d","text":"33.3 s"}]$j$::jsonb, 'engine:AP1.2.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$300 m প্রশস্ত নদীতে স্রোতের বেগ 4 m/s; নৌকার বেগ 13 m/s। নৌকাটি ঠিক সোজাসুজি অপর পাড়ে পৌঁছাতে কত সময় লাগবে?$j$ and x.source_note = 'engine:AP1.2.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$উজানে কোণ রেখে চালালে আড়াআড়ি বেগ = √(u² − v²) = 12.37 m/s।
t = 300/12.37 ≈ 24.3 s।

অন্যগুলো কেন নয়:
- **ক:** এটা ন্যূনতম সময়, সোজা পথের নয়।
- **গ:** লব্ধি বেগ √(u² − v²)।
- **ঘ:** উপাংশ √(u² − v²)।

> সবচেয়ে কম দূরত্বে (সোজা) পার হতে u > v হতে হবে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$120 m প্রশস্ত নদীতে স্রোতের বেগ 4 m/s; নৌকার বেগ 5 m/s। নৌকাটি ঠিক সোজাসুজি অপর পাড়ে পৌঁছাতে কত সময় লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"120 s"},{"key":"b","text":"18.7 s"},{"key":"c","text":"24 s"},{"key":"d","text":"40 s"}]$j$::jsonb, 'engine:AP1.2.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$120 m প্রশস্ত নদীতে স্রোতের বেগ 4 m/s; নৌকার বেগ 5 m/s। নৌকাটি ঠিক সোজাসুজি অপর পাড়ে পৌঁছাতে কত সময় লাগবে?$j$ and x.source_note = 'engine:AP1.2.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$উজানে কোণ রেখে চালালে আড়াআড়ি বেগ = √(u² − v²) = 3 m/s।
t = 120/3 ≈ 40 s।

অন্যগুলো কেন নয়:
- **ক:** উপাংশ √(u² − v²)।
- **খ:** লব্ধি বেগ √(u² − v²)।
- **গ:** এটা ন্যূনতম সময়, সোজা পথের নয়।

> সবচেয়ে কম দূরত্বে (সোজা) পার হতে u > v হতে হবে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$120 m প্রশস্ত নদীতে স্রোতের বেগ 3 m/s; নৌকার বেগ 5 m/s। নৌকাটি ঠিক সোজাসুজি অপর পাড়ে পৌঁছাতে কত সময় লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"60 s"},{"key":"b","text":"30 s"},{"key":"c","text":"20.6 s"},{"key":"d","text":"24 s"}]$j$::jsonb, 'engine:AP1.2.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$120 m প্রশস্ত নদীতে স্রোতের বেগ 3 m/s; নৌকার বেগ 5 m/s। নৌকাটি ঠিক সোজাসুজি অপর পাড়ে পৌঁছাতে কত সময় লাগবে?$j$ and x.source_note = 'engine:AP1.2.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$উজানে কোণ রেখে চালালে আড়াআড়ি বেগ = √(u² − v²) = 4 m/s।
t = 120/4 ≈ 30 s।

অন্যগুলো কেন নয়:
- **ক:** উপাংশ √(u² − v²)।
- **গ:** লব্ধি বেগ √(u² − v²)।
- **ঘ:** এটা ন্যূনতম সময়, সোজা পথের নয়।

> সবচেয়ে কম দূরত্বে (সোজা) পার হতে u > v হতে হবে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 m প্রশস্ত নদীতে স্রোতের বেগ 3 m/s; নৌকার বেগ 13 m/s। নৌকাটি ঠিক সোজাসুজি অপর পাড়ে পৌঁছাতে কত সময় লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"20 s"},{"key":"b","text":"15 s"},{"key":"c","text":"15.8 s"},{"key":"d","text":"15.4 s"}]$j$::jsonb, 'engine:AP1.2.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$200 m প্রশস্ত নদীতে স্রোতের বেগ 3 m/s; নৌকার বেগ 13 m/s। নৌকাটি ঠিক সোজাসুজি অপর পাড়ে পৌঁছাতে কত সময় লাগবে?$j$ and x.source_note = 'engine:AP1.2.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$উজানে কোণ রেখে চালালে আড়াআড়ি বেগ = √(u² − v²) = 12.65 m/s।
t = 200/12.65 ≈ 15.8 s।

অন্যগুলো কেন নয়:
- **ক:** উপাংশ √(u² − v²)।
- **খ:** লব্ধি বেগ √(u² − v²)।
- **ঘ:** এটা ন্যূনতম সময়, সোজা পথের নয়।

> সবচেয়ে কম দূরত্বে (সোজা) পার হতে u > v হতে হবে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$120 m প্রশস্ত নদীতে স্রোতের বেগ 3 m/s; নৌকার বেগ 5 m/s। নৌকাটি ঠিক সোজাসুজি অপর পাড়ে পৌঁছাতে কত সময় লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"20.6 s"},{"key":"b","text":"24 s"},{"key":"c","text":"60 s"},{"key":"d","text":"30 s"}]$j$::jsonb, 'engine:AP1.2.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$120 m প্রশস্ত নদীতে স্রোতের বেগ 3 m/s; নৌকার বেগ 5 m/s। নৌকাটি ঠিক সোজাসুজি অপর পাড়ে পৌঁছাতে কত সময় লাগবে?$j$ and x.source_note = 'engine:AP1.2.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$উজানে কোণ রেখে চালালে আড়াআড়ি বেগ = √(u² − v²) = 4 m/s।
t = 120/4 ≈ 30 s।

অন্যগুলো কেন নয়:
- **ক:** লব্ধি বেগ √(u² − v²)।
- **খ:** এটা ন্যূনতম সময়, সোজা পথের নয়।
- **গ:** উপাংশ √(u² − v²)।

> সবচেয়ে কম দূরত্বে (সোজা) পার হতে u > v হতে হবে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$300 m প্রশস্ত নদীতে স্রোতের বেগ 4 m/s; নৌকার বেগ 10 m/s। নৌকাটি ঠিক সোজাসুজি অপর পাড়ে পৌঁছাতে কত সময় লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"50 s"},{"key":"b","text":"32.7 s"},{"key":"c","text":"30 s"},{"key":"d","text":"27.9 s"}]$j$::jsonb, 'engine:AP1.2.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$300 m প্রশস্ত নদীতে স্রোতের বেগ 4 m/s; নৌকার বেগ 10 m/s। নৌকাটি ঠিক সোজাসুজি অপর পাড়ে পৌঁছাতে কত সময় লাগবে?$j$ and x.source_note = 'engine:AP1.2.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$উজানে কোণ রেখে চালালে আড়াআড়ি বেগ = √(u² − v²) = 9.17 m/s।
t = 300/9.17 ≈ 32.7 s।

অন্যগুলো কেন নয়:
- **ক:** উপাংশ √(u² − v²)।
- **গ:** এটা ন্যূনতম সময়, সোজা পথের নয়।
- **ঘ:** লব্ধি বেগ √(u² − v²)।

> সবচেয়ে কম দূরত্বে (সোজা) পার হতে u > v হতে হবে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$300 m প্রশস্ত নদীতে স্রোতের বেগ 3 m/s; নৌকার বেগ 5 m/s। নৌকাটি ঠিক সোজাসুজি অপর পাড়ে পৌঁছাতে কত সময় লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"75 s"},{"key":"b","text":"51.4 s"},{"key":"c","text":"60 s"},{"key":"d","text":"150 s"}]$j$::jsonb, 'engine:AP1.2.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$300 m প্রশস্ত নদীতে স্রোতের বেগ 3 m/s; নৌকার বেগ 5 m/s। নৌকাটি ঠিক সোজাসুজি অপর পাড়ে পৌঁছাতে কত সময় লাগবে?$j$ and x.source_note = 'engine:AP1.2.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$উজানে কোণ রেখে চালালে আড়াআড়ি বেগ = √(u² − v²) = 4 m/s।
t = 300/4 ≈ 75 s।

অন্যগুলো কেন নয়:
- **খ:** লব্ধি বেগ √(u² − v²)।
- **গ:** এটা ন্যূনতম সময়, সোজা পথের নয়।
- **ঘ:** উপাংশ √(u² − v²)।

> সবচেয়ে কম দূরত্বে (সোজা) পার হতে u > v হতে হবে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$120 m প্রশস্ত নদীতে স্রোতের বেগ 4 m/s; নৌকার বেগ 5 m/s। নৌকাটি ঠিক সোজাসুজি অপর পাড়ে পৌঁছাতে কত সময় লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"18.7 s"},{"key":"b","text":"120 s"},{"key":"c","text":"24 s"},{"key":"d","text":"40 s"}]$j$::jsonb, 'engine:AP1.2.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$120 m প্রশস্ত নদীতে স্রোতের বেগ 4 m/s; নৌকার বেগ 5 m/s। নৌকাটি ঠিক সোজাসুজি অপর পাড়ে পৌঁছাতে কত সময় লাগবে?$j$ and x.source_note = 'engine:AP1.2.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$উজানে কোণ রেখে চালালে আড়াআড়ি বেগ = √(u² − v²) = 3 m/s।
t = 120/3 ≈ 40 s।

অন্যগুলো কেন নয়:
- **ক:** লব্ধি বেগ √(u² − v²)।
- **খ:** উপাংশ √(u² − v²)।
- **গ:** এটা ন্যূনতম সময়, সোজা পথের নয়।

> সবচেয়ে কম দূরত্বে (সোজা) পার হতে u > v হতে হবে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$120 m প্রশস্ত নদীতে স্রোতের বেগ 4 m/s; নৌকার বেগ 13 m/s। নৌকাটি ঠিক সোজাসুজি অপর পাড়ে পৌঁছাতে কত সময় লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8.8 s"},{"key":"b","text":"13.3 s"},{"key":"c","text":"9.2 s"},{"key":"d","text":"9.7 s"}]$j$::jsonb, 'engine:AP1.2.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$120 m প্রশস্ত নদীতে স্রোতের বেগ 4 m/s; নৌকার বেগ 13 m/s। নৌকাটি ঠিক সোজাসুজি অপর পাড়ে পৌঁছাতে কত সময় লাগবে?$j$ and x.source_note = 'engine:AP1.2.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$উজানে কোণ রেখে চালালে আড়াআড়ি বেগ = √(u² − v²) = 12.37 m/s।
t = 120/12.37 ≈ 9.7 s।

অন্যগুলো কেন নয়:
- **ক:** লব্ধি বেগ √(u² − v²)।
- **খ:** উপাংশ √(u² − v²)।
- **গ:** এটা ন্যূনতম সময়, সোজা পথের নয়।

> সবচেয়ে কম দূরত্বে (সোজা) পার হতে u > v হতে হবে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 m প্রশস্ত নদীতে স্রোতের বেগ 4 m/s; নৌকার বেগ 13 m/s। নৌকাটি ঠিক সোজাসুজি অপর পাড়ে পৌঁছাতে কত সময় লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"15.4 s"},{"key":"b","text":"16.2 s"},{"key":"c","text":"22.2 s"},{"key":"d","text":"14.7 s"}]$j$::jsonb, 'engine:AP1.2.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$200 m প্রশস্ত নদীতে স্রোতের বেগ 4 m/s; নৌকার বেগ 13 m/s। নৌকাটি ঠিক সোজাসুজি অপর পাড়ে পৌঁছাতে কত সময় লাগবে?$j$ and x.source_note = 'engine:AP1.2.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$উজানে কোণ রেখে চালালে আড়াআড়ি বেগ = √(u² − v²) = 12.37 m/s।
t = 200/12.37 ≈ 16.2 s।

অন্যগুলো কেন নয়:
- **ক:** এটা ন্যূনতম সময়, সোজা পথের নয়।
- **গ:** উপাংশ √(u² − v²)।
- **ঘ:** লব্ধি বেগ √(u² − v²)।

> সবচেয়ে কম দূরত্বে (সোজা) পার হতে u > v হতে হবে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.2.5.t001', pg_temp.tid('phy1', 2, 5), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.2.5.t001","topic":5,"level":3,"vars":{"r":{"set":[6,8,10,12]},"m":{"set":[2,3,5]}},"variants":[{"stems":["বৃষ্টি খাড়াভাবে {r} m/s বেগে পড়ছে। একজন লোক {m} m/s বেগে অনুভূমিকভাবে হাঁটছে। বৃষ্টি থেকে বাঁচতে তাকে ছাতা উল্লম্বের সাথে কত ডিগ্রি কোণে সামনে হেলিয়ে ধরতে হবে?"],"answer":"atan(m/r)","format":"r1","positive":true,"distractors":[{"expr":"atan(r/m)","why":"উল্লম্বের সাথে কোণ: tanθ = লোকের বেগ/বৃষ্টির বেগ।"},{"expr":"asin(m/r)","why":"tan দিয়ে হিসাব।"},{"expr":"90 - atan(m/r) + 5","why":"উল্লম্ব থেকে মাপো।"}],"solution":["লোকের সাপেক্ষে বৃষ্টির বেগ: খাড়া {r}, পেছনের দিকে {m}।","tanθ = {m}/{r} → θ ≈ {=atan(m/r)|r1}°।"],"unit":"°"}],"concept":["আপেক্ষিক বেগ = বৃষ্টির বেগ − লোকের বেগ (ভেক্টর বিয়োগ)।"],"constraints":["m < r"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃষ্টি খাড়াভাবে 10 m/s বেগে পড়ছে। একজন লোক 5 m/s বেগে অনুভূমিকভাবে হাঁটছে। বৃষ্টি থেকে বাঁচতে তাকে ছাতা উল্লম্বের সাথে কত ডিগ্রি কোণে সামনে হেলিয়ে ধরতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"30 °"},{"key":"b","text":"68.4 °"},{"key":"c","text":"63.4 °"},{"key":"d","text":"26.6 °"}]$j$::jsonb, 'engine:AP1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 5) and not exists (select 1 from questions x where x.body = $j$বৃষ্টি খাড়াভাবে 10 m/s বেগে পড়ছে। একজন লোক 5 m/s বেগে অনুভূমিকভাবে হাঁটছে। বৃষ্টি থেকে বাঁচতে তাকে ছাতা উল্লম্বের সাথে কত ডিগ্রি কোণে সামনে হেলিয়ে ধরতে হবে?$j$ and x.source_note = 'engine:AP1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$লোকের সাপেক্ষে বৃষ্টির বেগ: খাড়া 10, পেছনের দিকে 5।
tanθ = 5/10 → θ ≈ 26.6°।

অন্যগুলো কেন নয়:
- **ক:** tan দিয়ে হিসাব।
- **খ:** উল্লম্ব থেকে মাপো।
- **গ:** উল্লম্বের সাথে কোণ: tanθ = লোকের বেগ/বৃষ্টির বেগ।

> আপেক্ষিক বেগ = বৃষ্টির বেগ − লোকের বেগ (ভেক্টর বিয়োগ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃষ্টি খাড়াভাবে 10 m/s বেগে পড়ছে। একজন লোক 2 m/s বেগে অনুভূমিকভাবে হাঁটছে। বৃষ্টি থেকে বাঁচতে তাকে ছাতা উল্লম্বের সাথে কত ডিগ্রি কোণে সামনে হেলিয়ে ধরতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"11.5 °"},{"key":"b","text":"83.7 °"},{"key":"c","text":"78.7 °"},{"key":"d","text":"11.3 °"}]$j$::jsonb, 'engine:AP1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 5) and not exists (select 1 from questions x where x.body = $j$বৃষ্টি খাড়াভাবে 10 m/s বেগে পড়ছে। একজন লোক 2 m/s বেগে অনুভূমিকভাবে হাঁটছে। বৃষ্টি থেকে বাঁচতে তাকে ছাতা উল্লম্বের সাথে কত ডিগ্রি কোণে সামনে হেলিয়ে ধরতে হবে?$j$ and x.source_note = 'engine:AP1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$লোকের সাপেক্ষে বৃষ্টির বেগ: খাড়া 10, পেছনের দিকে 2।
tanθ = 2/10 → θ ≈ 11.3°।

অন্যগুলো কেন নয়:
- **ক:** tan দিয়ে হিসাব।
- **খ:** উল্লম্ব থেকে মাপো।
- **গ:** উল্লম্বের সাথে কোণ: tanθ = লোকের বেগ/বৃষ্টির বেগ।

> আপেক্ষিক বেগ = বৃষ্টির বেগ − লোকের বেগ (ভেক্টর বিয়োগ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃষ্টি খাড়াভাবে 12 m/s বেগে পড়ছে। একজন লোক 3 m/s বেগে অনুভূমিকভাবে হাঁটছে। বৃষ্টি থেকে বাঁচতে তাকে ছাতা উল্লম্বের সাথে কত ডিগ্রি কোণে সামনে হেলিয়ে ধরতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"81 °"},{"key":"b","text":"14 °"},{"key":"c","text":"14.5 °"},{"key":"d","text":"76 °"}]$j$::jsonb, 'engine:AP1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 5) and not exists (select 1 from questions x where x.body = $j$বৃষ্টি খাড়াভাবে 12 m/s বেগে পড়ছে। একজন লোক 3 m/s বেগে অনুভূমিকভাবে হাঁটছে। বৃষ্টি থেকে বাঁচতে তাকে ছাতা উল্লম্বের সাথে কত ডিগ্রি কোণে সামনে হেলিয়ে ধরতে হবে?$j$ and x.source_note = 'engine:AP1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$লোকের সাপেক্ষে বৃষ্টির বেগ: খাড়া 12, পেছনের দিকে 3।
tanθ = 3/12 → θ ≈ 14°।

অন্যগুলো কেন নয়:
- **ক:** উল্লম্ব থেকে মাপো।
- **গ:** tan দিয়ে হিসাব।
- **ঘ:** উল্লম্বের সাথে কোণ: tanθ = লোকের বেগ/বৃষ্টির বেগ।

> আপেক্ষিক বেগ = বৃষ্টির বেগ − লোকের বেগ (ভেক্টর বিয়োগ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃষ্টি খাড়াভাবে 8 m/s বেগে পড়ছে। একজন লোক 3 m/s বেগে অনুভূমিকভাবে হাঁটছে। বৃষ্টি থেকে বাঁচতে তাকে ছাতা উল্লম্বের সাথে কত ডিগ্রি কোণে সামনে হেলিয়ে ধরতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"74.4 °"},{"key":"b","text":"20.6 °"},{"key":"c","text":"22 °"},{"key":"d","text":"69.4 °"}]$j$::jsonb, 'engine:AP1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 5) and not exists (select 1 from questions x where x.body = $j$বৃষ্টি খাড়াভাবে 8 m/s বেগে পড়ছে। একজন লোক 3 m/s বেগে অনুভূমিকভাবে হাঁটছে। বৃষ্টি থেকে বাঁচতে তাকে ছাতা উল্লম্বের সাথে কত ডিগ্রি কোণে সামনে হেলিয়ে ধরতে হবে?$j$ and x.source_note = 'engine:AP1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$লোকের সাপেক্ষে বৃষ্টির বেগ: খাড়া 8, পেছনের দিকে 3।
tanθ = 3/8 → θ ≈ 20.6°।

অন্যগুলো কেন নয়:
- **ক:** উল্লম্ব থেকে মাপো।
- **গ:** tan দিয়ে হিসাব।
- **ঘ:** উল্লম্বের সাথে কোণ: tanθ = লোকের বেগ/বৃষ্টির বেগ।

> আপেক্ষিক বেগ = বৃষ্টির বেগ − লোকের বেগ (ভেক্টর বিয়োগ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃষ্টি খাড়াভাবে 8 m/s বেগে পড়ছে। একজন লোক 5 m/s বেগে অনুভূমিকভাবে হাঁটছে। বৃষ্টি থেকে বাঁচতে তাকে ছাতা উল্লম্বের সাথে কত ডিগ্রি কোণে সামনে হেলিয়ে ধরতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"32 °"},{"key":"b","text":"63 °"},{"key":"c","text":"38.7 °"},{"key":"d","text":"58 °"}]$j$::jsonb, 'engine:AP1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 5) and not exists (select 1 from questions x where x.body = $j$বৃষ্টি খাড়াভাবে 8 m/s বেগে পড়ছে। একজন লোক 5 m/s বেগে অনুভূমিকভাবে হাঁটছে। বৃষ্টি থেকে বাঁচতে তাকে ছাতা উল্লম্বের সাথে কত ডিগ্রি কোণে সামনে হেলিয়ে ধরতে হবে?$j$ and x.source_note = 'engine:AP1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$লোকের সাপেক্ষে বৃষ্টির বেগ: খাড়া 8, পেছনের দিকে 5।
tanθ = 5/8 → θ ≈ 32°।

অন্যগুলো কেন নয়:
- **খ:** উল্লম্ব থেকে মাপো।
- **গ:** tan দিয়ে হিসাব।
- **ঘ:** উল্লম্বের সাথে কোণ: tanθ = লোকের বেগ/বৃষ্টির বেগ।

> আপেক্ষিক বেগ = বৃষ্টির বেগ − লোকের বেগ (ভেক্টর বিয়োগ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃষ্টি খাড়াভাবে 12 m/s বেগে পড়ছে। একজন লোক 3 m/s বেগে অনুভূমিকভাবে হাঁটছে। বৃষ্টি থেকে বাঁচতে তাকে ছাতা উল্লম্বের সাথে কত ডিগ্রি কোণে সামনে হেলিয়ে ধরতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"14 °"},{"key":"b","text":"81 °"},{"key":"c","text":"76 °"},{"key":"d","text":"14.5 °"}]$j$::jsonb, 'engine:AP1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 5) and not exists (select 1 from questions x where x.body = $j$বৃষ্টি খাড়াভাবে 12 m/s বেগে পড়ছে। একজন লোক 3 m/s বেগে অনুভূমিকভাবে হাঁটছে। বৃষ্টি থেকে বাঁচতে তাকে ছাতা উল্লম্বের সাথে কত ডিগ্রি কোণে সামনে হেলিয়ে ধরতে হবে?$j$ and x.source_note = 'engine:AP1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$লোকের সাপেক্ষে বৃষ্টির বেগ: খাড়া 12, পেছনের দিকে 3।
tanθ = 3/12 → θ ≈ 14°।

অন্যগুলো কেন নয়:
- **খ:** উল্লম্ব থেকে মাপো।
- **গ:** উল্লম্বের সাথে কোণ: tanθ = লোকের বেগ/বৃষ্টির বেগ।
- **ঘ:** tan দিয়ে হিসাব।

> আপেক্ষিক বেগ = বৃষ্টির বেগ − লোকের বেগ (ভেক্টর বিয়োগ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃষ্টি খাড়াভাবে 8 m/s বেগে পড়ছে। একজন লোক 2 m/s বেগে অনুভূমিকভাবে হাঁটছে। বৃষ্টি থেকে বাঁচতে তাকে ছাতা উল্লম্বের সাথে কত ডিগ্রি কোণে সামনে হেলিয়ে ধরতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"81 °"},{"key":"b","text":"14.5 °"},{"key":"c","text":"14 °"},{"key":"d","text":"76 °"}]$j$::jsonb, 'engine:AP1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 5) and not exists (select 1 from questions x where x.body = $j$বৃষ্টি খাড়াভাবে 8 m/s বেগে পড়ছে। একজন লোক 2 m/s বেগে অনুভূমিকভাবে হাঁটছে। বৃষ্টি থেকে বাঁচতে তাকে ছাতা উল্লম্বের সাথে কত ডিগ্রি কোণে সামনে হেলিয়ে ধরতে হবে?$j$ and x.source_note = 'engine:AP1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$লোকের সাপেক্ষে বৃষ্টির বেগ: খাড়া 8, পেছনের দিকে 2।
tanθ = 2/8 → θ ≈ 14°।

অন্যগুলো কেন নয়:
- **ক:** উল্লম্ব থেকে মাপো।
- **খ:** tan দিয়ে হিসাব।
- **ঘ:** উল্লম্বের সাথে কোণ: tanθ = লোকের বেগ/বৃষ্টির বেগ।

> আপেক্ষিক বেগ = বৃষ্টির বেগ − লোকের বেগ (ভেক্টর বিয়োগ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃষ্টি খাড়াভাবে 8 m/s বেগে পড়ছে। একজন লোক 5 m/s বেগে অনুভূমিকভাবে হাঁটছে। বৃষ্টি থেকে বাঁচতে তাকে ছাতা উল্লম্বের সাথে কত ডিগ্রি কোণে সামনে হেলিয়ে ধরতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"63 °"},{"key":"b","text":"58 °"},{"key":"c","text":"32 °"},{"key":"d","text":"38.7 °"}]$j$::jsonb, 'engine:AP1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 5) and not exists (select 1 from questions x where x.body = $j$বৃষ্টি খাড়াভাবে 8 m/s বেগে পড়ছে। একজন লোক 5 m/s বেগে অনুভূমিকভাবে হাঁটছে। বৃষ্টি থেকে বাঁচতে তাকে ছাতা উল্লম্বের সাথে কত ডিগ্রি কোণে সামনে হেলিয়ে ধরতে হবে?$j$ and x.source_note = 'engine:AP1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$লোকের সাপেক্ষে বৃষ্টির বেগ: খাড়া 8, পেছনের দিকে 5।
tanθ = 5/8 → θ ≈ 32°।

অন্যগুলো কেন নয়:
- **ক:** উল্লম্ব থেকে মাপো।
- **খ:** উল্লম্বের সাথে কোণ: tanθ = লোকের বেগ/বৃষ্টির বেগ।
- **ঘ:** tan দিয়ে হিসাব।

> আপেক্ষিক বেগ = বৃষ্টির বেগ − লোকের বেগ (ভেক্টর বিয়োগ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃষ্টি খাড়াভাবে 10 m/s বেগে পড়ছে। একজন লোক 2 m/s বেগে অনুভূমিকভাবে হাঁটছে। বৃষ্টি থেকে বাঁচতে তাকে ছাতা উল্লম্বের সাথে কত ডিগ্রি কোণে সামনে হেলিয়ে ধরতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"83.7 °"},{"key":"b","text":"78.7 °"},{"key":"c","text":"11.5 °"},{"key":"d","text":"11.3 °"}]$j$::jsonb, 'engine:AP1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 5) and not exists (select 1 from questions x where x.body = $j$বৃষ্টি খাড়াভাবে 10 m/s বেগে পড়ছে। একজন লোক 2 m/s বেগে অনুভূমিকভাবে হাঁটছে। বৃষ্টি থেকে বাঁচতে তাকে ছাতা উল্লম্বের সাথে কত ডিগ্রি কোণে সামনে হেলিয়ে ধরতে হবে?$j$ and x.source_note = 'engine:AP1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$লোকের সাপেক্ষে বৃষ্টির বেগ: খাড়া 10, পেছনের দিকে 2।
tanθ = 2/10 → θ ≈ 11.3°।

অন্যগুলো কেন নয়:
- **ক:** উল্লম্ব থেকে মাপো।
- **খ:** উল্লম্বের সাথে কোণ: tanθ = লোকের বেগ/বৃষ্টির বেগ।
- **গ:** tan দিয়ে হিসাব।

> আপেক্ষিক বেগ = বৃষ্টির বেগ − লোকের বেগ (ভেক্টর বিয়োগ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃষ্টি খাড়াভাবে 8 m/s বেগে পড়ছে। একজন লোক 3 m/s বেগে অনুভূমিকভাবে হাঁটছে। বৃষ্টি থেকে বাঁচতে তাকে ছাতা উল্লম্বের সাথে কত ডিগ্রি কোণে সামনে হেলিয়ে ধরতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"20.6 °"},{"key":"b","text":"22 °"},{"key":"c","text":"74.4 °"},{"key":"d","text":"69.4 °"}]$j$::jsonb, 'engine:AP1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 5) and not exists (select 1 from questions x where x.body = $j$বৃষ্টি খাড়াভাবে 8 m/s বেগে পড়ছে। একজন লোক 3 m/s বেগে অনুভূমিকভাবে হাঁটছে। বৃষ্টি থেকে বাঁচতে তাকে ছাতা উল্লম্বের সাথে কত ডিগ্রি কোণে সামনে হেলিয়ে ধরতে হবে?$j$ and x.source_note = 'engine:AP1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$লোকের সাপেক্ষে বৃষ্টির বেগ: খাড়া 8, পেছনের দিকে 3।
tanθ = 3/8 → θ ≈ 20.6°।

অন্যগুলো কেন নয়:
- **খ:** tan দিয়ে হিসাব।
- **গ:** উল্লম্ব থেকে মাপো।
- **ঘ:** উল্লম্বের সাথে কোণ: tanθ = লোকের বেগ/বৃষ্টির বেগ।

> আপেক্ষিক বেগ = বৃষ্টির বেগ − লোকের বেগ (ভেক্টর বিয়োগ)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.2.7.t001', pg_temp.tid('phy1', 2, 7), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.2.7.t001","topic":7,"level":3,"vars":{"a1":{"set":[1,2]},"a2":{"set":[2,3]},"a3":{"set":[1,2,3]},"b1":{"set":[2,3]},"b2":{"set":[1,4]},"b3":{"set":[2,4]}},"variants":[{"stems":["A = {a1}î + {a2}ĵ + {a3}k̂ ও B = {b1}î + {b2}ĵ + {b3}k̂। B-এর দিকে A-এর অভিক্ষেপ কত?"],"answer":"(a1*b1 + a2*b2 + a3*b3)/sqrt(b1*b1 + b2*b2 + b3*b3)","format":"r2","positive":true,"distractors":[{"expr":"(a1*b1 + a2*b2 + a3*b3)/sqrt(a1*a1 + a2*a2 + a3*a3)","why":"এটা A-এর দিকে B-এর অভিক্ষেপ।"},{"expr":"a1*b1 + a2*b2 + a3*b3","why":"|B| দিয়ে ভাগ করো।"},{"expr":"(a1*b1 + a2*b2 + a3*b3)/(b1*b1 + b2*b2 + b3*b3)","why":"|B|² নয়, |B|।"}],"solution":["A·B = {=a1*b1 + a2*b2 + a3*b3|int}, |B| = {=sqrt(b1*b1 + b2*b2 + b3*b3)|r2}।","অভিক্ষেপ = A·B/|B| ≈ {=(a1*b1 + a2*b2 + a3*b3)/sqrt(b1*b1 + b2*b2 + b3*b3)|r2}।"]}],"concept":["যার উপর অভিক্ষেপ, তার মান দিয়ে ভাগ।"],"constraints":["a1*a1 + a2*a2 + a3*a3 != b1*b1 + b2*b2 + b3*b3"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = 2î + 3ĵ + 2k̂ ও B = 2î + 4ĵ + 4k̂। B-এর দিকে A-এর অভিক্ষেপ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5.82"},{"key":"b","text":"4"},{"key":"c","text":"24"},{"key":"d","text":"0.67"}]$j$::jsonb, 'engine:AP1.2.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 7) and not exists (select 1 from questions x where x.body = $j$A = 2î + 3ĵ + 2k̂ ও B = 2î + 4ĵ + 4k̂। B-এর দিকে A-এর অভিক্ষেপ কত?$j$ and x.source_note = 'engine:AP1.2.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$A·B = 24, |B| = 6।
অভিক্ষেপ = A·B/|B| ≈ 4।

অন্যগুলো কেন নয়:
- **ক:** এটা A-এর দিকে B-এর অভিক্ষেপ।
- **গ:** |B| দিয়ে ভাগ করো।
- **ঘ:** |B|² নয়, |B|।

> যার উপর অভিক্ষেপ, তার মান দিয়ে ভাগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = 1î + 2ĵ + 2k̂ ও B = 2î + 4ĵ + 2k̂। B-এর দিকে A-এর অভিক্ষেপ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.67"},{"key":"b","text":"2.86"},{"key":"c","text":"0.58"},{"key":"d","text":"14"}]$j$::jsonb, 'engine:AP1.2.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 7) and not exists (select 1 from questions x where x.body = $j$A = 1î + 2ĵ + 2k̂ ও B = 2î + 4ĵ + 2k̂। B-এর দিকে A-এর অভিক্ষেপ কত?$j$ and x.source_note = 'engine:AP1.2.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$A·B = 14, |B| = 4.9।
অভিক্ষেপ = A·B/|B| ≈ 2.86।

অন্যগুলো কেন নয়:
- **ক:** এটা A-এর দিকে B-এর অভিক্ষেপ।
- **গ:** |B|² নয়, |B|।
- **ঘ:** |B| দিয়ে ভাগ করো।

> যার উপর অভিক্ষেপ, তার মান দিয়ে ভাগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = 2î + 3ĵ + 1k̂ ও B = 2î + 1ĵ + 4k̂। B-এর দিকে A-এর অভিক্ষেপ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"11"},{"key":"b","text":"2.94"},{"key":"c","text":"2.4"},{"key":"d","text":"0.52"}]$j$::jsonb, 'engine:AP1.2.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 7) and not exists (select 1 from questions x where x.body = $j$A = 2î + 3ĵ + 1k̂ ও B = 2î + 1ĵ + 4k̂। B-এর দিকে A-এর অভিক্ষেপ কত?$j$ and x.source_note = 'engine:AP1.2.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$A·B = 11, |B| = 4.58।
অভিক্ষেপ = A·B/|B| ≈ 2.4।

অন্যগুলো কেন নয়:
- **ক:** |B| দিয়ে ভাগ করো।
- **খ:** এটা A-এর দিকে B-এর অভিক্ষেপ।
- **ঘ:** |B|² নয়, |B|।

> যার উপর অভিক্ষেপ, তার মান দিয়ে ভাগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = 1î + 3ĵ + 2k̂ ও B = 2î + 1ĵ + 4k̂। B-এর দিকে A-এর অভিক্ষেপ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"13"},{"key":"b","text":"0.62"},{"key":"c","text":"3.47"},{"key":"d","text":"2.84"}]$j$::jsonb, 'engine:AP1.2.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 7) and not exists (select 1 from questions x where x.body = $j$A = 1î + 3ĵ + 2k̂ ও B = 2î + 1ĵ + 4k̂। B-এর দিকে A-এর অভিক্ষেপ কত?$j$ and x.source_note = 'engine:AP1.2.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$A·B = 13, |B| = 4.58।
অভিক্ষেপ = A·B/|B| ≈ 2.84।

অন্যগুলো কেন নয়:
- **ক:** |B| দিয়ে ভাগ করো।
- **খ:** |B|² নয়, |B|।
- **গ:** এটা A-এর দিকে B-এর অভিক্ষেপ।

> যার উপর অভিক্ষেপ, তার মান দিয়ে ভাগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = 1î + 2ĵ + 2k̂ ও B = 2î + 4ĵ + 2k̂। B-এর দিকে A-এর অভিক্ষেপ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.58"},{"key":"b","text":"14"},{"key":"c","text":"2.86"},{"key":"d","text":"4.67"}]$j$::jsonb, 'engine:AP1.2.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 7) and not exists (select 1 from questions x where x.body = $j$A = 1î + 2ĵ + 2k̂ ও B = 2î + 4ĵ + 2k̂। B-এর দিকে A-এর অভিক্ষেপ কত?$j$ and x.source_note = 'engine:AP1.2.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$A·B = 14, |B| = 4.9।
অভিক্ষেপ = A·B/|B| ≈ 2.86।

অন্যগুলো কেন নয়:
- **ক:** |B|² নয়, |B|।
- **খ:** |B| দিয়ে ভাগ করো।
- **ঘ:** এটা A-এর দিকে B-এর অভিক্ষেপ।

> যার উপর অভিক্ষেপ, তার মান দিয়ে ভাগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = 1î + 3ĵ + 2k̂ ও B = 2î + 1ĵ + 4k̂। B-এর দিকে A-এর অভিক্ষেপ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.47"},{"key":"b","text":"2.84"},{"key":"c","text":"0.62"},{"key":"d","text":"13"}]$j$::jsonb, 'engine:AP1.2.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 7) and not exists (select 1 from questions x where x.body = $j$A = 1î + 3ĵ + 2k̂ ও B = 2î + 1ĵ + 4k̂। B-এর দিকে A-এর অভিক্ষেপ কত?$j$ and x.source_note = 'engine:AP1.2.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$A·B = 13, |B| = 4.58।
অভিক্ষেপ = A·B/|B| ≈ 2.84।

অন্যগুলো কেন নয়:
- **ক:** এটা A-এর দিকে B-এর অভিক্ষেপ।
- **গ:** |B|² নয়, |B|।
- **ঘ:** |B| দিয়ে ভাগ করো।

> যার উপর অভিক্ষেপ, তার মান দিয়ে ভাগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = 2î + 3ĵ + 3k̂ ও B = 3î + 4ĵ + 2k̂। B-এর দিকে A-এর অভিক্ষেপ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.46"},{"key":"b","text":"5.12"},{"key":"c","text":"24"},{"key":"d","text":"0.83"}]$j$::jsonb, 'engine:AP1.2.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 7) and not exists (select 1 from questions x where x.body = $j$A = 2î + 3ĵ + 3k̂ ও B = 3î + 4ĵ + 2k̂। B-এর দিকে A-এর অভিক্ষেপ কত?$j$ and x.source_note = 'engine:AP1.2.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$A·B = 24, |B| = 5.39।
অভিক্ষেপ = A·B/|B| ≈ 4.46।

অন্যগুলো কেন নয়:
- **খ:** এটা A-এর দিকে B-এর অভিক্ষেপ।
- **গ:** |B| দিয়ে ভাগ করো।
- **ঘ:** |B|² নয়, |B|।

> যার উপর অভিক্ষেপ, তার মান দিয়ে ভাগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = 2î + 3ĵ + 1k̂ ও B = 2î + 4ĵ + 4k̂। B-এর দিকে A-এর অভিক্ষেপ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.33"},{"key":"b","text":"0.56"},{"key":"c","text":"5.35"},{"key":"d","text":"20"}]$j$::jsonb, 'engine:AP1.2.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 7) and not exists (select 1 from questions x where x.body = $j$A = 2î + 3ĵ + 1k̂ ও B = 2î + 4ĵ + 4k̂। B-এর দিকে A-এর অভিক্ষেপ কত?$j$ and x.source_note = 'engine:AP1.2.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$A·B = 20, |B| = 6।
অভিক্ষেপ = A·B/|B| ≈ 3.33।

অন্যগুলো কেন নয়:
- **খ:** |B|² নয়, |B|।
- **গ:** এটা A-এর দিকে B-এর অভিক্ষেপ।
- **ঘ:** |B| দিয়ে ভাগ করো।

> যার উপর অভিক্ষেপ, তার মান দিয়ে ভাগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = 1î + 2ĵ + 1k̂ ও B = 2î + 4ĵ + 4k̂। B-এর দিকে A-এর অভিক্ষেপ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5.72"},{"key":"b","text":"14"},{"key":"c","text":"2.33"},{"key":"d","text":"0.39"}]$j$::jsonb, 'engine:AP1.2.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 7) and not exists (select 1 from questions x where x.body = $j$A = 1î + 2ĵ + 1k̂ ও B = 2î + 4ĵ + 4k̂। B-এর দিকে A-এর অভিক্ষেপ কত?$j$ and x.source_note = 'engine:AP1.2.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$A·B = 14, |B| = 6।
অভিক্ষেপ = A·B/|B| ≈ 2.33।

অন্যগুলো কেন নয়:
- **ক:** এটা A-এর দিকে B-এর অভিক্ষেপ।
- **খ:** |B| দিয়ে ভাগ করো।
- **ঘ:** |B|² নয়, |B|।

> যার উপর অভিক্ষেপ, তার মান দিয়ে ভাগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = 2î + 2ĵ + 3k̂ ও B = 2î + 4ĵ + 4k̂। B-এর দিকে A-এর অভিক্ষেপ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.67"},{"key":"b","text":"24"},{"key":"c","text":"4"},{"key":"d","text":"5.82"}]$j$::jsonb, 'engine:AP1.2.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 7) and not exists (select 1 from questions x where x.body = $j$A = 2î + 2ĵ + 3k̂ ও B = 2î + 4ĵ + 4k̂। B-এর দিকে A-এর অভিক্ষেপ কত?$j$ and x.source_note = 'engine:AP1.2.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$A·B = 24, |B| = 6।
অভিক্ষেপ = A·B/|B| ≈ 4।

অন্যগুলো কেন নয়:
- **ক:** |B|² নয়, |B|।
- **খ:** |B| দিয়ে ভাগ করো।
- **ঘ:** এটা A-এর দিকে B-এর অভিক্ষেপ।

> যার উপর অভিক্ষেপ, তার মান দিয়ে ভাগ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.2.7.t002', pg_temp.tid('phy1', 2, 7), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.2.7.t002","topic":7,"level":3,"vars":{"a1":{"set":[1,2,3]},"a2":{"set":[1,2]},"a3":{"set":[1,2,2]},"b1":{"set":[1,2]},"b2":{"set":[2,3]},"b3":{"set":[1,3]}},"variants":[{"stems":["A = {a1}î + {a2}ĵ + {a3}k̂ ও B = {b1}î − {b2}ĵ + {b3}k̂-এর মধ্যবর্তী কোণ কত ডিগ্রি?"],"answer":"acos((a1*b1 - a2*b2 + a3*b3)/(sqrt(a1*a1 + a2*a2 + a3*a3)*sqrt(b1*b1 + b2*b2 + b3*b3)))","format":"r1","positive":true,"distractors":[{"expr":"acos((a1*b1 + a2*b2 + a3*b3)/(sqrt(a1*a1 + a2*a2 + a3*a3)*sqrt(b1*b1 + b2*b2 + b3*b3)))","why":"B-এর ĵ উপাংশ ঋণাত্মক।"},{"expr":"asin((a1*b1 - a2*b2 + a3*b3)/(sqrt(a1*a1 + a2*a2 + a3*a3)*sqrt(b1*b1 + b2*b2 + b3*b3)))","why":"ডট গুণনে cos।"},{"expr":"90","why":"ডট গুণন শূন্য নয়।"}],"solution":["A·B = {a1}×{b1} − {a2}×{b2} + {a3}×{b3} = {=a1*b1 - a2*b2 + a3*b3|int}।","cosθ = A·B/(|A||B|) → θ ≈ {=acos((a1*b1 - a2*b2 + a3*b3)/(sqrt(a1*a1 + a2*a2 + a3*a3)*sqrt(b1*b1 + b2*b2 + b3*b3)))|r1}°।"],"unit":"°"}],"concept":["A·B ঋণাত্মক হলে কোণ স্থূল।"],"constraints":["a1*b1 - a2*b2 + a3*b3 != 0"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = 2î + 2ĵ + 2k̂ ও B = 1î − 3ĵ + 3k̂-এর মধ্যবর্তী কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"22 °"},{"key":"b","text":"90 °"},{"key":"c","text":"82.4 °"},{"key":"d","text":"7.6 °"}]$j$::jsonb, 'engine:AP1.2.7.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 7) and not exists (select 1 from questions x where x.body = $j$A = 2î + 2ĵ + 2k̂ ও B = 1î − 3ĵ + 3k̂-এর মধ্যবর্তী কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP1.2.7.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$A·B = 2×1 − 2×3 + 2×3 = 2।
cosθ = A·B/(|A||B|) → θ ≈ 82.4°।

অন্যগুলো কেন নয়:
- **ক:** B-এর ĵ উপাংশ ঋণাত্মক।
- **খ:** ডট গুণন শূন্য নয়।
- **ঘ:** ডট গুণনে cos।

> A·B ঋণাত্মক হলে কোণ স্থূল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = 3î + 2ĵ + 2k̂ ও B = 2î − 2ĵ + 1k̂-এর মধ্যবর্তী কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"18.9 °"},{"key":"b","text":"71.1 °"},{"key":"c","text":"90 °"},{"key":"d","text":"14 °"}]$j$::jsonb, 'engine:AP1.2.7.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 7) and not exists (select 1 from questions x where x.body = $j$A = 3î + 2ĵ + 2k̂ ও B = 2î − 2ĵ + 1k̂-এর মধ্যবর্তী কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP1.2.7.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$A·B = 3×2 − 2×2 + 2×1 = 4।
cosθ = A·B/(|A||B|) → θ ≈ 71.1°।

অন্যগুলো কেন নয়:
- **ক:** ডট গুণনে cos।
- **গ:** ডট গুণন শূন্য নয়।
- **ঘ:** B-এর ĵ উপাংশ ঋণাত্মক।

> A·B ঋণাত্মক হলে কোণ স্থূল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = 3î + 1ĵ + 1k̂ ও B = 1î − 3ĵ + 3k̂-এর মধ্যবর্তী কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"12 °"},{"key":"b","text":"90 °"},{"key":"c","text":"51.5 °"},{"key":"d","text":"78 °"}]$j$::jsonb, 'engine:AP1.2.7.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 7) and not exists (select 1 from questions x where x.body = $j$A = 3î + 1ĵ + 1k̂ ও B = 1î − 3ĵ + 3k̂-এর মধ্যবর্তী কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP1.2.7.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$A·B = 3×1 − 1×3 + 1×3 = 3।
cosθ = A·B/(|A||B|) → θ ≈ 78°।

অন্যগুলো কেন নয়:
- **ক:** ডট গুণনে cos।
- **খ:** ডট গুণন শূন্য নয়।
- **গ:** B-এর ĵ উপাংশ ঋণাত্মক।

> A·B ঋণাত্মক হলে কোণ স্থূল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = 1î + 2ĵ + 2k̂ ও B = 1î − 3ĵ + 3k̂-এর মধ্যবর্তী কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"85.6 °"},{"key":"b","text":"4.4 °"},{"key":"c","text":"90 °"},{"key":"d","text":"6.2 °"}]$j$::jsonb, 'engine:AP1.2.7.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 7) and not exists (select 1 from questions x where x.body = $j$A = 1î + 2ĵ + 2k̂ ও B = 1î − 3ĵ + 3k̂-এর মধ্যবর্তী কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP1.2.7.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$A·B = 1×1 − 2×3 + 2×3 = 1।
cosθ = A·B/(|A||B|) → θ ≈ 85.6°।

অন্যগুলো কেন নয়:
- **খ:** ডট গুণনে cos।
- **গ:** ডট গুণন শূন্য নয়।
- **ঘ:** B-এর ĵ উপাংশ ঋণাত্মক।

> A·B ঋণাত্মক হলে কোণ স্থূল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = 2î + 2ĵ + 2k̂ ও B = 2î − 2ĵ + 3k̂-এর মধ্যবর্তী কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"24.8 °"},{"key":"b","text":"65.2 °"},{"key":"c","text":"90 °"},{"key":"d","text":"11.4 °"}]$j$::jsonb, 'engine:AP1.2.7.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 7) and not exists (select 1 from questions x where x.body = $j$A = 2î + 2ĵ + 2k̂ ও B = 2î − 2ĵ + 3k̂-এর মধ্যবর্তী কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP1.2.7.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$A·B = 2×2 − 2×2 + 2×3 = 6।
cosθ = A·B/(|A||B|) → θ ≈ 65.2°।

অন্যগুলো কেন নয়:
- **ক:** ডট গুণনে cos।
- **গ:** ডট গুণন শূন্য নয়।
- **ঘ:** B-এর ĵ উপাংশ ঋণাত্মক।

> A·B ঋণাত্মক হলে কোণ স্থূল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = 3î + 2ĵ + 1k̂ ও B = 1î − 2ĵ + 3k̂-এর মধ্যবর্তী কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8.2 °"},{"key":"b","text":"44.4 °"},{"key":"c","text":"81.8 °"},{"key":"d","text":"90 °"}]$j$::jsonb, 'engine:AP1.2.7.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 7) and not exists (select 1 from questions x where x.body = $j$A = 3î + 2ĵ + 1k̂ ও B = 1î − 2ĵ + 3k̂-এর মধ্যবর্তী কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP1.2.7.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$A·B = 3×1 − 2×2 + 1×3 = 2।
cosθ = A·B/(|A||B|) → θ ≈ 81.8°।

অন্যগুলো কেন নয়:
- **ক:** ডট গুণনে cos।
- **খ:** B-এর ĵ উপাংশ ঋণাত্মক।
- **ঘ:** ডট গুণন শূন্য নয়।

> A·B ঋণাত্মক হলে কোণ স্থূল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = 2î + 2ĵ + 2k̂ ও B = 2î − 3ĵ + 3k̂-এর মধ্যবর্তী কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10 °"},{"key":"b","text":"75.7 °"},{"key":"c","text":"90 °"},{"key":"d","text":"14.3 °"}]$j$::jsonb, 'engine:AP1.2.7.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 7) and not exists (select 1 from questions x where x.body = $j$A = 2î + 2ĵ + 2k̂ ও B = 2î − 3ĵ + 3k̂-এর মধ্যবর্তী কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP1.2.7.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$A·B = 2×2 − 2×3 + 2×3 = 4।
cosθ = A·B/(|A||B|) → θ ≈ 75.7°।

অন্যগুলো কেন নয়:
- **ক:** B-এর ĵ উপাংশ ঋণাত্মক।
- **গ:** ডট গুণন শূন্য নয়।
- **ঘ:** ডট গুণনে cos।

> A·B ঋণাত্মক হলে কোণ স্থূল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = 3î + 1ĵ + 1k̂ ও B = 2î − 2ĵ + 1k̂-এর মধ্যবর্তী কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"30.2 °"},{"key":"b","text":"59.8 °"},{"key":"c","text":"90 °"},{"key":"d","text":"25.2 °"}]$j$::jsonb, 'engine:AP1.2.7.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 7) and not exists (select 1 from questions x where x.body = $j$A = 3î + 1ĵ + 1k̂ ও B = 2î − 2ĵ + 1k̂-এর মধ্যবর্তী কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP1.2.7.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$A·B = 3×2 − 1×2 + 1×1 = 5।
cosθ = A·B/(|A||B|) → θ ≈ 59.8°।

অন্যগুলো কেন নয়:
- **ক:** ডট গুণনে cos।
- **গ:** ডট গুণন শূন্য নয়।
- **ঘ:** B-এর ĵ উপাংশ ঋণাত্মক।

> A·B ঋণাত্মক হলে কোণ স্থূল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = 3î + 2ĵ + 2k̂ ও B = 1î − 2ĵ + 3k̂-এর মধ্যবর্তী কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"32.6 °"},{"key":"b","text":"71.1 °"},{"key":"c","text":"18.9 °"},{"key":"d","text":"90 °"}]$j$::jsonb, 'engine:AP1.2.7.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 7) and not exists (select 1 from questions x where x.body = $j$A = 3î + 2ĵ + 2k̂ ও B = 1î − 2ĵ + 3k̂-এর মধ্যবর্তী কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP1.2.7.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$A·B = 3×1 − 2×2 + 2×3 = 5।
cosθ = A·B/(|A||B|) → θ ≈ 71.1°।

অন্যগুলো কেন নয়:
- **ক:** B-এর ĵ উপাংশ ঋণাত্মক।
- **গ:** ডট গুণনে cos।
- **ঘ:** ডট গুণন শূন্য নয়।

> A·B ঋণাত্মক হলে কোণ স্থূল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = 1î + 1ĵ + 2k̂ ও B = 1î − 2ĵ + 3k̂-এর মধ্যবর্তী কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"56.9 °"},{"key":"b","text":"33.1 °"},{"key":"c","text":"10.9 °"},{"key":"d","text":"90 °"}]$j$::jsonb, 'engine:AP1.2.7.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 7) and not exists (select 1 from questions x where x.body = $j$A = 1î + 1ĵ + 2k̂ ও B = 1î − 2ĵ + 3k̂-এর মধ্যবর্তী কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP1.2.7.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$A·B = 1×1 − 1×2 + 2×3 = 5।
cosθ = A·B/(|A||B|) → θ ≈ 56.9°।

অন্যগুলো কেন নয়:
- **খ:** ডট গুণনে cos।
- **গ:** B-এর ĵ উপাংশ ঋণাত্মক।
- **ঘ:** ডট গুণন শূন্য নয়।

> A·B ঋণাত্মক হলে কোণ স্থূল।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.2.8.t001', pg_temp.tid('phy1', 2, 8), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.2.8.t001","topic":8,"level":3,"vars":{"a1":{"set":[1,2]},"a2":{"set":[2,3]},"a3":{"set":[1,3]},"b1":{"set":[2,3]},"b2":{"set":[1,2]},"b3":{"set":[1,4]}},"variants":[{"stems":["একটি ত্রিভুজের দুটি বাহু A = {a1}î + {a2}ĵ + {a3}k̂ ও B = {b1}î + {b2}ĵ + {b3}k̂ দ্বারা নির্দেশিত। ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?"],"answer":"sqrt((a2*b3 - a3*b2)^2 + (a3*b1 - a1*b3)^2 + (a1*b2 - a2*b1)^2)/2","format":"r2","positive":true,"distractors":[{"expr":"sqrt((a2*b3 - a3*b2)^2 + (a3*b1 - a1*b3)^2 + (a1*b2 - a2*b1)^2)","why":"এটা সামান্তরিকের ক্ষেত্রফল।"},{"expr":"(a1*b1 + a2*b2 + a3*b3)/2","why":"ক্ষেত্রফলে ক্রস গুণন লাগে।"},{"expr":"sqrt((a2*b3 + a3*b2)^2 + (a3*b1 + a1*b3)^2 + (a1*b2 + a2*b1)^2)/2","why":"নির্ণায়কে বিয়োগ হবে।"}],"solution":["A × B = ({=a2*b3 - a3*b2|int})î + ({=a3*b1 - a1*b3|int})ĵ + ({=a1*b2 - a2*b1|int})k̂।","ক্ষেত্রফল = ½|A × B| ≈ {=sqrt((a2*b3 - a3*b2)^2 + (a3*b1 - a1*b3)^2 + (a1*b2 - a2*b1)^2)/2|r2}।"],"unit":"বর্গ একক"}],"concept":["সামান্তরিক = |A × B|, ত্রিভুজ = ½|A × B|।"],"constraints":["a1*b2 - a2*b1 != 0"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ত্রিভুজের দুটি বাহু A = 1î + 3ĵ + 1k̂ ও B = 2î + 1ĵ + 4k̂ দ্বারা নির্দেশিত। ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6.12 বর্গ একক"},{"key":"b","text":"7.97 বর্গ একক"},{"key":"c","text":"12.25 বর্গ একক"},{"key":"d","text":"4.5 বর্গ একক"}]$j$::jsonb, 'engine:AP1.2.8.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 8) and not exists (select 1 from questions x where x.body = $j$একটি ত্রিভুজের দুটি বাহু A = 1î + 3ĵ + 1k̂ ও B = 2î + 1ĵ + 4k̂ দ্বারা নির্দেশিত। ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:AP1.2.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$A × B = (11)î + (−2)ĵ + (−5)k̂।
ক্ষেত্রফল = ½|A × B| ≈ 6.12।

অন্যগুলো কেন নয়:
- **খ:** নির্ণায়কে বিয়োগ হবে।
- **গ:** এটা সামান্তরিকের ক্ষেত্রফল।
- **ঘ:** ক্ষেত্রফলে ক্রস গুণন লাগে।

> সামান্তরিক = |A × B|, ত্রিভুজ = ½|A × B|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ত্রিভুজের দুটি বাহু A = 1î + 3ĵ + 1k̂ ও B = 2î + 1ĵ + 1k̂ দ্বারা নির্দেশিত। ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3 বর্গ একক"},{"key":"b","text":"2.74 বর্গ একক"},{"key":"c","text":"5.48 বর্গ একক"},{"key":"d","text":"4.3 বর্গ একক"}]$j$::jsonb, 'engine:AP1.2.8.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 8) and not exists (select 1 from questions x where x.body = $j$একটি ত্রিভুজের দুটি বাহু A = 1î + 3ĵ + 1k̂ ও B = 2î + 1ĵ + 1k̂ দ্বারা নির্দেশিত। ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:AP1.2.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$A × B = (2)î + (1)ĵ + (−5)k̂।
ক্ষেত্রফল = ½|A × B| ≈ 2.74।

অন্যগুলো কেন নয়:
- **ক:** ক্ষেত্রফলে ক্রস গুণন লাগে।
- **গ:** এটা সামান্তরিকের ক্ষেত্রফল।
- **ঘ:** নির্ণায়কে বিয়োগ হবে।

> সামান্তরিক = |A × B|, ত্রিভুজ = ½|A × B|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ত্রিভুজের দুটি বাহু A = 2î + 3ĵ + 3k̂ ও B = 2î + 2ĵ + 1k̂ দ্বারা নির্দেশিত। ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7.83 বর্গ একক"},{"key":"b","text":"2.69 বর্গ একক"},{"key":"c","text":"5.39 বর্গ একক"},{"key":"d","text":"6.5 বর্গ একক"}]$j$::jsonb, 'engine:AP1.2.8.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 8) and not exists (select 1 from questions x where x.body = $j$একটি ত্রিভুজের দুটি বাহু A = 2î + 3ĵ + 3k̂ ও B = 2î + 2ĵ + 1k̂ দ্বারা নির্দেশিত। ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:AP1.2.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$A × B = (−3)î + (4)ĵ + (−2)k̂।
ক্ষেত্রফল = ½|A × B| ≈ 2.69।

অন্যগুলো কেন নয়:
- **ক:** নির্ণায়কে বিয়োগ হবে।
- **গ:** এটা সামান্তরিকের ক্ষেত্রফল।
- **ঘ:** ক্ষেত্রফলে ক্রস গুণন লাগে।

> সামান্তরিক = |A × B|, ত্রিভুজ = ½|A × B|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ত্রিভুজের দুটি বাহু A = 2î + 2ĵ + 3k̂ ও B = 2î + 1ĵ + 1k̂ দ্বারা নির্দেশিত। ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.29 বর্গ একক"},{"key":"b","text":"5.59 বর্গ একক"},{"key":"c","text":"4.58 বর্গ একক"},{"key":"d","text":"4.5 বর্গ একক"}]$j$::jsonb, 'engine:AP1.2.8.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 8) and not exists (select 1 from questions x where x.body = $j$একটি ত্রিভুজের দুটি বাহু A = 2î + 2ĵ + 3k̂ ও B = 2î + 1ĵ + 1k̂ দ্বারা নির্দেশিত। ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:AP1.2.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$A × B = (−1)î + (4)ĵ + (−2)k̂।
ক্ষেত্রফল = ½|A × B| ≈ 2.29।

অন্যগুলো কেন নয়:
- **খ:** নির্ণায়কে বিয়োগ হবে।
- **গ:** এটা সামান্তরিকের ক্ষেত্রফল।
- **ঘ:** ক্ষেত্রফলে ক্রস গুণন লাগে।

> সামান্তরিক = |A × B|, ত্রিভুজ = ½|A × B|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ত্রিভুজের দুটি বাহু A = 1î + 3ĵ + 1k̂ ও B = 3î + 2ĵ + 1k̂ দ্বারা নির্দেশিত। ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.67 বর্গ একক"},{"key":"b","text":"5 বর্গ একক"},{"key":"c","text":"7.35 বর্গ একক"},{"key":"d","text":"6.36 বর্গ একক"}]$j$::jsonb, 'engine:AP1.2.8.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 8) and not exists (select 1 from questions x where x.body = $j$একটি ত্রিভুজের দুটি বাহু A = 1î + 3ĵ + 1k̂ ও B = 3î + 2ĵ + 1k̂ দ্বারা নির্দেশিত। ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:AP1.2.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$A × B = (1)î + (2)ĵ + (−7)k̂।
ক্ষেত্রফল = ½|A × B| ≈ 3.67।

অন্যগুলো কেন নয়:
- **খ:** ক্ষেত্রফলে ক্রস গুণন লাগে।
- **গ:** এটা সামান্তরিকের ক্ষেত্রফল।
- **ঘ:** নির্ণায়কে বিয়োগ হবে।

> সামান্তরিক = |A × B|, ত্রিভুজ = ½|A × B|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ত্রিভুজের দুটি বাহু A = 1î + 3ĵ + 1k̂ ও B = 3î + 2ĵ + 4k̂ দ্বারা নির্দেশিত। ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6.5 বর্গ একক"},{"key":"b","text":"6.12 বর্গ একক"},{"key":"c","text":"12.25 বর্গ একক"},{"key":"d","text":"9.57 বর্গ একক"}]$j$::jsonb, 'engine:AP1.2.8.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 8) and not exists (select 1 from questions x where x.body = $j$একটি ত্রিভুজের দুটি বাহু A = 1î + 3ĵ + 1k̂ ও B = 3î + 2ĵ + 4k̂ দ্বারা নির্দেশিত। ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:AP1.2.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$A × B = (10)î + (−1)ĵ + (−7)k̂।
ক্ষেত্রফল = ½|A × B| ≈ 6.12।

অন্যগুলো কেন নয়:
- **ক:** ক্ষেত্রফলে ক্রস গুণন লাগে।
- **গ:** এটা সামান্তরিকের ক্ষেত্রফল।
- **ঘ:** নির্ণায়কে বিয়োগ হবে।

> সামান্তরিক = |A × B|, ত্রিভুজ = ½|A × B|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ত্রিভুজের দুটি বাহু A = 2î + 3ĵ + 1k̂ ও B = 3î + 2ĵ + 1k̂ দ্বারা নির্দেশিত। ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7.4 বর্গ একক"},{"key":"b","text":"2.6 বর্গ একক"},{"key":"c","text":"5.2 বর্গ একক"},{"key":"d","text":"6.5 বর্গ একক"}]$j$::jsonb, 'engine:AP1.2.8.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 8) and not exists (select 1 from questions x where x.body = $j$একটি ত্রিভুজের দুটি বাহু A = 2î + 3ĵ + 1k̂ ও B = 3î + 2ĵ + 1k̂ দ্বারা নির্দেশিত। ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:AP1.2.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$A × B = (1)î + (1)ĵ + (−5)k̂।
ক্ষেত্রফল = ½|A × B| ≈ 2.6।

অন্যগুলো কেন নয়:
- **ক:** নির্ণায়কে বিয়োগ হবে।
- **গ:** এটা সামান্তরিকের ক্ষেত্রফল।
- **ঘ:** ক্ষেত্রফলে ক্রস গুণন লাগে।

> সামান্তরিক = |A × B|, ত্রিভুজ = ½|A × B|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ত্রিভুজের দুটি বাহু A = 2î + 3ĵ + 1k̂ ও B = 3î + 2ĵ + 4k̂ দ্বারা নির্দেশিত। ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"11.02 বর্গ একক"},{"key":"b","text":"12.25 বর্গ একক"},{"key":"c","text":"8 বর্গ একক"},{"key":"d","text":"6.12 বর্গ একক"}]$j$::jsonb, 'engine:AP1.2.8.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 8) and not exists (select 1 from questions x where x.body = $j$একটি ত্রিভুজের দুটি বাহু A = 2î + 3ĵ + 1k̂ ও B = 3î + 2ĵ + 4k̂ দ্বারা নির্দেশিত। ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:AP1.2.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$A × B = (10)î + (−5)ĵ + (−5)k̂।
ক্ষেত্রফল = ½|A × B| ≈ 6.12।

অন্যগুলো কেন নয়:
- **ক:** নির্ণায়কে বিয়োগ হবে।
- **খ:** এটা সামান্তরিকের ক্ষেত্রফল।
- **গ:** ক্ষেত্রফলে ক্রস গুণন লাগে।

> সামান্তরিক = |A × B|, ত্রিভুজ = ½|A × B|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ত্রিভুজের দুটি বাহু A = 1î + 3ĵ + 1k̂ ও B = 2î + 2ĵ + 1k̂ দ্বারা নির্দেশিত। ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.95 বর্গ একক"},{"key":"b","text":"4.5 বর্গ একক"},{"key":"c","text":"2.12 বর্গ একক"},{"key":"d","text":"4.24 বর্গ একক"}]$j$::jsonb, 'engine:AP1.2.8.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 8) and not exists (select 1 from questions x where x.body = $j$একটি ত্রিভুজের দুটি বাহু A = 1î + 3ĵ + 1k̂ ও B = 2î + 2ĵ + 1k̂ দ্বারা নির্দেশিত। ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:AP1.2.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$A × B = (1)î + (1)ĵ + (−4)k̂।
ক্ষেত্রফল = ½|A × B| ≈ 2.12।

অন্যগুলো কেন নয়:
- **ক:** নির্ণায়কে বিয়োগ হবে।
- **খ:** ক্ষেত্রফলে ক্রস গুণন লাগে।
- **ঘ:** এটা সামান্তরিকের ক্ষেত্রফল।

> সামান্তরিক = |A × B|, ত্রিভুজ = ½|A × B|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ত্রিভুজের দুটি বাহু A = 1î + 2ĵ + 1k̂ ও B = 2î + 2ĵ + 1k̂ দ্বারা নির্দেশিত। ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.12 বর্গ একক"},{"key":"b","text":"3.5 বর্গ একক"},{"key":"c","text":"3.91 বর্গ একক"},{"key":"d","text":"2.24 বর্গ একক"}]$j$::jsonb, 'engine:AP1.2.8.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 8) and not exists (select 1 from questions x where x.body = $j$একটি ত্রিভুজের দুটি বাহু A = 1î + 2ĵ + 1k̂ ও B = 2î + 2ĵ + 1k̂ দ্বারা নির্দেশিত। ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:AP1.2.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$A × B = (0)î + (1)ĵ + (−2)k̂।
ক্ষেত্রফল = ½|A × B| ≈ 1.12।

অন্যগুলো কেন নয়:
- **খ:** ক্ষেত্রফলে ক্রস গুণন লাগে।
- **গ:** নির্ণায়কে বিয়োগ হবে।
- **ঘ:** এটা সামান্তরিকের ক্ষেত্রফল।

> সামান্তরিক = |A × B|, ত্রিভুজ = ½|A × B|।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.2.9.t001', pg_temp.tid('phy1', 2, 9), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.2.9.t001","topic":9,"level":3,"vars":{"p":{"set":[2,3,4]},"q":{"set":[1,2,5]},"r":{"set":[1,2,3]},"s":{"set":[2,4]},"t":{"set":[1,3]}},"variants":[{"stems":["A = {p}î + mĵ + {q}k̂ ও B = {r}î + {s}ĵ − {t}k̂ পরস্পর লম্ব হলে m-এর মান কত?"],"answer":"(q*t - p*r)/s","format":"r2","positive":false,"distractors":[{"expr":"(p*r - q*t)/s","why":"চিহ্ন: pr + ms − qt = 0।"},{"expr":"-(p*r + q*t)/s","why":"B-এর k̂ উপাংশ ঋণাত্মক।"},{"expr":"(q*t - p*r)/s + 1","why":"A·B = 0 থেকে হিসাব করো।"}],"solution":["A·B = {p}×{r} + {s}m − {q}×{t} = 0।","m = ({=q*t|int} − {=p*r|int})/{s} = {=(q*t - p*r)/s|r2}।"]}],"concept":["লম্ব হওয়ার শর্ত A·B = 0; সমান্তরাল হওয়ার শর্ত A × B = 0।"],"constraints":["q*t != p*r"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = 3î + mĵ + 5k̂ ও B = 1î + 2ĵ − 1k̂ পরস্পর লম্ব হলে m-এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−4"},{"key":"b","text":"2"},{"key":"c","text":"−1"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:AP1.2.9.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 9) and not exists (select 1 from questions x where x.body = $j$A = 3î + mĵ + 5k̂ ও B = 1î + 2ĵ − 1k̂ পরস্পর লম্ব হলে m-এর মান কত?$j$ and x.source_note = 'engine:AP1.2.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$A·B = 3×1 + 2m − 5×1 = 0।
m = (5 − 3)/2 = 1।

অন্যগুলো কেন নয়:
- **ক:** B-এর k̂ উপাংশ ঋণাত্মক।
- **খ:** A·B = 0 থেকে হিসাব করো।
- **গ:** চিহ্ন: pr + ms − qt = 0।

> লম্ব হওয়ার শর্ত A·B = 0; সমান্তরাল হওয়ার শর্ত A × B = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = 4î + mĵ + 5k̂ ও B = 3î + 4ĵ − 1k̂ পরস্পর লম্ব হলে m-এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.75"},{"key":"b","text":"−1.75"},{"key":"c","text":"−0.75"},{"key":"d","text":"−4.25"}]$j$::jsonb, 'engine:AP1.2.9.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 9) and not exists (select 1 from questions x where x.body = $j$A = 4î + mĵ + 5k̂ ও B = 3î + 4ĵ − 1k̂ পরস্পর লম্ব হলে m-এর মান কত?$j$ and x.source_note = 'engine:AP1.2.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$A·B = 4×3 + 4m − 5×1 = 0।
m = (5 − 12)/4 = −1.75।

অন্যগুলো কেন নয়:
- **ক:** চিহ্ন: pr + ms − qt = 0।
- **গ:** A·B = 0 থেকে হিসাব করো।
- **ঘ:** B-এর k̂ উপাংশ ঋণাত্মক।

> লম্ব হওয়ার শর্ত A·B = 0; সমান্তরাল হওয়ার শর্ত A × B = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = 4î + mĵ + 5k̂ ও B = 2î + 4ĵ − 1k̂ পরস্পর লম্ব হলে m-এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.75"},{"key":"b","text":"0.25"},{"key":"c","text":"−0.75"},{"key":"d","text":"−3.25"}]$j$::jsonb, 'engine:AP1.2.9.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 9) and not exists (select 1 from questions x where x.body = $j$A = 4î + mĵ + 5k̂ ও B = 2î + 4ĵ − 1k̂ পরস্পর লম্ব হলে m-এর মান কত?$j$ and x.source_note = 'engine:AP1.2.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$A·B = 4×2 + 4m − 5×1 = 0।
m = (5 − 8)/4 = −0.75।

অন্যগুলো কেন নয়:
- **ক:** চিহ্ন: pr + ms − qt = 0।
- **খ:** A·B = 0 থেকে হিসাব করো।
- **ঘ:** B-এর k̂ উপাংশ ঋণাত্মক।

> লম্ব হওয়ার শর্ত A·B = 0; সমান্তরাল হওয়ার শর্ত A × B = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = 3î + mĵ + 2k̂ ও B = 1î + 4ĵ − 1k̂ পরস্পর লম্ব হলে m-এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.25"},{"key":"b","text":"0.75"},{"key":"c","text":"−0.25"},{"key":"d","text":"−1.25"}]$j$::jsonb, 'engine:AP1.2.9.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 9) and not exists (select 1 from questions x where x.body = $j$A = 3î + mĵ + 2k̂ ও B = 1î + 4ĵ − 1k̂ পরস্পর লম্ব হলে m-এর মান কত?$j$ and x.source_note = 'engine:AP1.2.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$A·B = 3×1 + 4m − 2×1 = 0।
m = (2 − 3)/4 = −0.25।

অন্যগুলো কেন নয়:
- **ক:** চিহ্ন: pr + ms − qt = 0।
- **খ:** A·B = 0 থেকে হিসাব করো।
- **ঘ:** B-এর k̂ উপাংশ ঋণাত্মক।

> লম্ব হওয়ার শর্ত A·B = 0; সমান্তরাল হওয়ার শর্ত A × B = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = 3î + mĵ + 2k̂ ও B = 1î + 2ĵ − 1k̂ পরস্পর লম্ব হলে m-এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−0.5"},{"key":"b","text":"0.5"},{"key":"c","text":"−2.5"},{"key":"d","text":"−1"}]$j$::jsonb, 'engine:AP1.2.9.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 9) and not exists (select 1 from questions x where x.body = $j$A = 3î + mĵ + 2k̂ ও B = 1î + 2ĵ − 1k̂ পরস্পর লম্ব হলে m-এর মান কত?$j$ and x.source_note = 'engine:AP1.2.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$A·B = 3×1 + 2m − 2×1 = 0।
m = (2 − 3)/2 = −0.5।

অন্যগুলো কেন নয়:
- **খ:** চিহ্ন: pr + ms − qt = 0।
- **গ:** B-এর k̂ উপাংশ ঋণাত্মক।
- **ঘ:** A common slip value — recheck each step.

> লম্ব হওয়ার শর্ত A·B = 0; সমান্তরাল হওয়ার শর্ত A × B = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = 3î + mĵ + 5k̂ ও B = 3î + 2ĵ − 3k̂ পরস্পর লম্ব হলে m-এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−12"},{"key":"b","text":"3"},{"key":"c","text":"−3"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:AP1.2.9.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 9) and not exists (select 1 from questions x where x.body = $j$A = 3î + mĵ + 5k̂ ও B = 3î + 2ĵ − 3k̂ পরস্পর লম্ব হলে m-এর মান কত?$j$ and x.source_note = 'engine:AP1.2.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$A·B = 3×3 + 2m − 5×3 = 0।
m = (15 − 9)/2 = 3।

অন্যগুলো কেন নয়:
- **ক:** B-এর k̂ উপাংশ ঋণাত্মক।
- **গ:** চিহ্ন: pr + ms − qt = 0।
- **ঘ:** A·B = 0 থেকে হিসাব করো।

> লম্ব হওয়ার শর্ত A·B = 0; সমান্তরাল হওয়ার শর্ত A × B = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = 2î + mĵ + 5k̂ ও B = 3î + 2ĵ − 3k̂ পরস্পর লম্ব হলে m-এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.5"},{"key":"b","text":"5.5"},{"key":"c","text":"−10.5"},{"key":"d","text":"−4.5"}]$j$::jsonb, 'engine:AP1.2.9.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 9) and not exists (select 1 from questions x where x.body = $j$A = 2î + mĵ + 5k̂ ও B = 3î + 2ĵ − 3k̂ পরস্পর লম্ব হলে m-এর মান কত?$j$ and x.source_note = 'engine:AP1.2.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$A·B = 2×3 + 2m − 5×3 = 0।
m = (15 − 6)/2 = 4.5।

অন্যগুলো কেন নয়:
- **খ:** A·B = 0 থেকে হিসাব করো।
- **গ:** B-এর k̂ উপাংশ ঋণাত্মক।
- **ঘ:** চিহ্ন: pr + ms − qt = 0।

> লম্ব হওয়ার শর্ত A·B = 0; সমান্তরাল হওয়ার শর্ত A × B = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = 4î + mĵ + 1k̂ ও B = 1î + 4ĵ − 1k̂ পরস্পর লম্ব হলে m-এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.25"},{"key":"b","text":"−1.25"},{"key":"c","text":"−0.75"},{"key":"d","text":"0.75"}]$j$::jsonb, 'engine:AP1.2.9.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 9) and not exists (select 1 from questions x where x.body = $j$A = 4î + mĵ + 1k̂ ও B = 1î + 4ĵ − 1k̂ পরস্পর লম্ব হলে m-এর মান কত?$j$ and x.source_note = 'engine:AP1.2.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$A·B = 4×1 + 4m − 1×1 = 0।
m = (1 − 4)/4 = −0.75।

অন্যগুলো কেন নয়:
- **ক:** A·B = 0 থেকে হিসাব করো।
- **খ:** B-এর k̂ উপাংশ ঋণাত্মক।
- **ঘ:** চিহ্ন: pr + ms − qt = 0।

> লম্ব হওয়ার শর্ত A·B = 0; সমান্তরাল হওয়ার শর্ত A × B = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = 2î + mĵ + 5k̂ ও B = 2î + 2ĵ − 3k̂ পরস্পর লম্ব হলে m-এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5.5"},{"key":"b","text":"6.5"},{"key":"c","text":"−5.5"},{"key":"d","text":"−9.5"}]$j$::jsonb, 'engine:AP1.2.9.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 9) and not exists (select 1 from questions x where x.body = $j$A = 2î + mĵ + 5k̂ ও B = 2î + 2ĵ − 3k̂ পরস্পর লম্ব হলে m-এর মান কত?$j$ and x.source_note = 'engine:AP1.2.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$A·B = 2×2 + 2m − 5×3 = 0।
m = (15 − 4)/2 = 5.5।

অন্যগুলো কেন নয়:
- **খ:** A·B = 0 থেকে হিসাব করো।
- **গ:** চিহ্ন: pr + ms − qt = 0।
- **ঘ:** B-এর k̂ উপাংশ ঋণাত্মক।

> লম্ব হওয়ার শর্ত A·B = 0; সমান্তরাল হওয়ার শর্ত A × B = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = 4î + mĵ + 5k̂ ও B = 3î + 2ĵ − 3k̂ পরস্পর লম্ব হলে m-এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.5"},{"key":"b","text":"1.5"},{"key":"c","text":"−1.5"},{"key":"d","text":"−13.5"}]$j$::jsonb, 'engine:AP1.2.9.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 9) and not exists (select 1 from questions x where x.body = $j$A = 4î + mĵ + 5k̂ ও B = 3î + 2ĵ − 3k̂ পরস্পর লম্ব হলে m-এর মান কত?$j$ and x.source_note = 'engine:AP1.2.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$A·B = 4×3 + 2m − 5×3 = 0।
m = (15 − 12)/2 = 1.5।

অন্যগুলো কেন নয়:
- **ক:** A·B = 0 থেকে হিসাব করো।
- **গ:** চিহ্ন: pr + ms − qt = 0।
- **ঘ:** B-এর k̂ উপাংশ ঋণাত্মক।

> লম্ব হওয়ার শর্ত A·B = 0; সমান্তরাল হওয়ার শর্ত A × B = 0।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.2.10.t001', pg_temp.tid('phy1', 2, 10), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.2.10.t001","topic":10,"level":3,"vars":{"x":{"set":[1,2]},"y":{"set":[1,2,3]},"z":{"set":[1,2,3]}},"variants":[{"stems":["φ = x²y + yz হলে ({x}, {y}, {z}) বিন্দুতে ∇φ-এর মান কত?"],"answer":"sqrt((2*x*y)^2 + (x*x + z)^2 + y*y)","format":"r2","positive":true,"distractors":[{"expr":"sqrt((2*x*y)^2 + (x*x + z)^2)","why":"∂φ/∂z = y উপাংশও আছে।"},{"expr":"2*x*y + x*x + z + y","why":"উপাংশ যোগ নয়, মান নিতে হয়।"},{"expr":"sqrt((x*y)^2 + (x*x + z)^2 + y*y)","why":"∂(x²y)/∂x = 2xy।"}],"solution":["∇φ = 2xy î + (x² + z) ĵ + y k̂ = {=2*x*y|int}î + {=x*x + z|int}ĵ + {y}k̂।","|∇φ| ≈ {=sqrt((2*x*y)^2 + (x*x + z)^2 + y*y)|r2}।"]}],"concept":["গ্রেডিয়েন্ট স্কেলার ক্ষেত্রের সর্বোচ্চ বৃদ্ধির দিক ও হার দেয়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$φ = x²y + yz হলে (1, 2, 1) বিন্দুতে ∇φ-এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8"},{"key":"b","text":"4.9"},{"key":"c","text":"4.47"},{"key":"d","text":"3.46"}]$j$::jsonb, 'engine:AP1.2.10.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$φ = x²y + yz হলে (1, 2, 1) বিন্দুতে ∇φ-এর মান কত?$j$ and x.source_note = 'engine:AP1.2.10.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$∇φ = 2xy î + (x² + z) ĵ + y k̂ = 4î + 2ĵ + 2k̂।
|∇φ| ≈ 4.9।

অন্যগুলো কেন নয়:
- **ক:** উপাংশ যোগ নয়, মান নিতে হয়।
- **গ:** ∂φ/∂z = y উপাংশও আছে।
- **ঘ:** ∂(x²y)/∂x = 2xy।

> গ্রেডিয়েন্ট স্কেলার ক্ষেত্রের সর্বোচ্চ বৃদ্ধির দিক ও হার দেয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$φ = x²y + yz হলে (1, 3, 2) বিন্দুতে ∇φ-এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7.35"},{"key":"b","text":"12"},{"key":"c","text":"6.71"},{"key":"d","text":"5.2"}]$j$::jsonb, 'engine:AP1.2.10.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$φ = x²y + yz হলে (1, 3, 2) বিন্দুতে ∇φ-এর মান কত?$j$ and x.source_note = 'engine:AP1.2.10.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$∇φ = 2xy î + (x² + z) ĵ + y k̂ = 6î + 3ĵ + 3k̂।
|∇φ| ≈ 7.35।

অন্যগুলো কেন নয়:
- **খ:** উপাংশ যোগ নয়, মান নিতে হয়।
- **গ:** ∂φ/∂z = y উপাংশও আছে।
- **ঘ:** ∂(x²y)/∂x = 2xy।

> গ্রেডিয়েন্ট স্কেলার ক্ষেত্রের সর্বোচ্চ বৃদ্ধির দিক ও হার দেয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$φ = x²y + yz হলে (2, 2, 1) বিন্দুতে ∇φ-এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"9.43"},{"key":"b","text":"15"},{"key":"c","text":"9.64"},{"key":"d","text":"6.71"}]$j$::jsonb, 'engine:AP1.2.10.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$φ = x²y + yz হলে (2, 2, 1) বিন্দুতে ∇φ-এর মান কত?$j$ and x.source_note = 'engine:AP1.2.10.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$∇φ = 2xy î + (x² + z) ĵ + y k̂ = 8î + 5ĵ + 2k̂।
|∇φ| ≈ 9.64।

অন্যগুলো কেন নয়:
- **ক:** ∂φ/∂z = y উপাংশও আছে।
- **খ:** উপাংশ যোগ নয়, মান নিতে হয়।
- **ঘ:** ∂(x²y)/∂x = 2xy।

> গ্রেডিয়েন্ট স্কেলার ক্ষেত্রের সর্বোচ্চ বৃদ্ধির দিক ও হার দেয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$φ = x²y + yz হলে (2, 1, 3) বিন্দুতে ∇φ-এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"12"},{"key":"b","text":"8.06"},{"key":"c","text":"7.35"},{"key":"d","text":"8.12"}]$j$::jsonb, 'engine:AP1.2.10.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$φ = x²y + yz হলে (2, 1, 3) বিন্দুতে ∇φ-এর মান কত?$j$ and x.source_note = 'engine:AP1.2.10.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$∇φ = 2xy î + (x² + z) ĵ + y k̂ = 4î + 7ĵ + 1k̂।
|∇φ| ≈ 8.12।

অন্যগুলো কেন নয়:
- **ক:** উপাংশ যোগ নয়, মান নিতে হয়।
- **খ:** ∂φ/∂z = y উপাংশও আছে।
- **গ:** ∂(x²y)/∂x = 2xy।

> গ্রেডিয়েন্ট স্কেলার ক্ষেত্রের সর্বোচ্চ বৃদ্ধির দিক ও হার দেয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$φ = x²y + yz হলে (1, 2, 2) বিন্দুতে ∇φ-এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.12"},{"key":"b","text":"5.39"},{"key":"c","text":"5"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:AP1.2.10.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$φ = x²y + yz হলে (1, 2, 2) বিন্দুতে ∇φ-এর মান কত?$j$ and x.source_note = 'engine:AP1.2.10.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$∇φ = 2xy î + (x² + z) ĵ + y k̂ = 4î + 3ĵ + 2k̂।
|∇φ| ≈ 5.39।

অন্যগুলো কেন নয়:
- **ক:** ∂(x²y)/∂x = 2xy।
- **গ:** ∂φ/∂z = y উপাংশও আছে।
- **ঘ:** উপাংশ যোগ নয়, মান নিতে হয়।

> গ্রেডিয়েন্ট স্কেলার ক্ষেত্রের সর্বোচ্চ বৃদ্ধির দিক ও হার দেয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$φ = x²y + yz হলে (2, 1, 3) বিন্দুতে ∇φ-এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8.12"},{"key":"b","text":"12"},{"key":"c","text":"7.35"},{"key":"d","text":"8.06"}]$j$::jsonb, 'engine:AP1.2.10.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$φ = x²y + yz হলে (2, 1, 3) বিন্দুতে ∇φ-এর মান কত?$j$ and x.source_note = 'engine:AP1.2.10.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$∇φ = 2xy î + (x² + z) ĵ + y k̂ = 4î + 7ĵ + 1k̂।
|∇φ| ≈ 8.12।

অন্যগুলো কেন নয়:
- **খ:** উপাংশ যোগ নয়, মান নিতে হয়।
- **গ:** ∂(x²y)/∂x = 2xy।
- **ঘ:** ∂φ/∂z = y উপাংশও আছে।

> গ্রেডিয়েন্ট স্কেলার ক্ষেত্রের সর্বোচ্চ বৃদ্ধির দিক ও হার দেয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$φ = x²y + yz হলে (2, 3, 3) বিন্দুতে ∇φ-এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"13.89"},{"key":"b","text":"22"},{"key":"c","text":"14.21"},{"key":"d","text":"9.7"}]$j$::jsonb, 'engine:AP1.2.10.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$φ = x²y + yz হলে (2, 3, 3) বিন্দুতে ∇φ-এর মান কত?$j$ and x.source_note = 'engine:AP1.2.10.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$∇φ = 2xy î + (x² + z) ĵ + y k̂ = 12î + 7ĵ + 3k̂।
|∇φ| ≈ 14.21।

অন্যগুলো কেন নয়:
- **ক:** ∂φ/∂z = y উপাংশও আছে।
- **খ:** উপাংশ যোগ নয়, মান নিতে হয়।
- **ঘ:** ∂(x²y)/∂x = 2xy।

> গ্রেডিয়েন্ট স্কেলার ক্ষেত্রের সর্বোচ্চ বৃদ্ধির দিক ও হার দেয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$φ = x²y + yz হলে (1, 2, 3) বিন্দুতে ∇φ-এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10"},{"key":"b","text":"6"},{"key":"c","text":"5.66"},{"key":"d","text":"4.9"}]$j$::jsonb, 'engine:AP1.2.10.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$φ = x²y + yz হলে (1, 2, 3) বিন্দুতে ∇φ-এর মান কত?$j$ and x.source_note = 'engine:AP1.2.10.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$∇φ = 2xy î + (x² + z) ĵ + y k̂ = 4î + 4ĵ + 2k̂।
|∇φ| ≈ 6।

অন্যগুলো কেন নয়:
- **ক:** উপাংশ যোগ নয়, মান নিতে হয়।
- **গ:** ∂φ/∂z = y উপাংশও আছে।
- **ঘ:** ∂(x²y)/∂x = 2xy।

> গ্রেডিয়েন্ট স্কেলার ক্ষেত্রের সর্বোচ্চ বৃদ্ধির দিক ও হার দেয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$φ = x²y + yz হলে (2, 2, 3) বিন্দুতে ∇φ-এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"17"},{"key":"b","text":"8.31"},{"key":"c","text":"10.63"},{"key":"d","text":"10.82"}]$j$::jsonb, 'engine:AP1.2.10.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$φ = x²y + yz হলে (2, 2, 3) বিন্দুতে ∇φ-এর মান কত?$j$ and x.source_note = 'engine:AP1.2.10.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$∇φ = 2xy î + (x² + z) ĵ + y k̂ = 8î + 7ĵ + 2k̂।
|∇φ| ≈ 10.82।

অন্যগুলো কেন নয়:
- **ক:** উপাংশ যোগ নয়, মান নিতে হয়।
- **খ:** ∂(x²y)/∂x = 2xy।
- **গ:** ∂φ/∂z = y উপাংশও আছে।

> গ্রেডিয়েন্ট স্কেলার ক্ষেত্রের সর্বোচ্চ বৃদ্ধির দিক ও হার দেয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$φ = x²y + yz হলে (2, 3, 1) বিন্দুতে ∇φ-এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"13.34"},{"key":"b","text":"13"},{"key":"c","text":"8.37"},{"key":"d","text":"20"}]$j$::jsonb, 'engine:AP1.2.10.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$φ = x²y + yz হলে (2, 3, 1) বিন্দুতে ∇φ-এর মান কত?$j$ and x.source_note = 'engine:AP1.2.10.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$∇φ = 2xy î + (x² + z) ĵ + y k̂ = 12î + 5ĵ + 3k̂।
|∇φ| ≈ 13.34।

অন্যগুলো কেন নয়:
- **খ:** ∂φ/∂z = y উপাংশও আছে।
- **গ:** ∂(x²y)/∂x = 2xy।
- **ঘ:** উপাংশ যোগ নয়, মান নিতে হয়।

> গ্রেডিয়েন্ট স্কেলার ক্ষেত্রের সর্বোচ্চ বৃদ্ধির দিক ও হার দেয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.2.10.t002', pg_temp.tid('phy1', 2, 10), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.2.10.t002","topic":10,"level":3,"vars":{"a":{"set":[1,2,3]},"x":{"set":[1,2]},"y":{"set":[1,3]},"z":{"set":[2,4]}},"variants":[{"stems":["A = {a}x²î − xyĵ + yzk̂ হলে ({x}, {y}, {z}) বিন্দুতে ∇·A-এর মান কত?"],"answer":"2*a*x - x + y","format":"int","positive":true,"distractors":[{"expr":"2*a*x + x + y","why":"∂(−xy)/∂y = −x।"},{"expr":"a*x - x + y","why":"∂(ax²)/∂x = 2ax।"},{"expr":"2*a*x - x + z","why":"∂(yz)/∂z = y।"}],"solution":["∇·A = ∂(ax²)/∂x + ∂(−xy)/∂y + ∂(yz)/∂z = 2ax − x + y।","= {=2*a*x|int} − {x} + {y} = {=2*a*x - x + y|int}।"]}],"concept":["ডাইভারজেন্স শূন্য হলে ক্ষেত্রটি সলিনয়ডাল।"],"constraints":["2*a*x - x + y > 0","x != y","y != z"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = 2x²î − xyĵ + yzk̂ হলে (2, 3, 4) বিন্দুতে ∇·A-এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"13"},{"key":"b","text":"5"},{"key":"c","text":"9"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:AP1.2.10.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$A = 2x²î − xyĵ + yzk̂ হলে (2, 3, 4) বিন্দুতে ∇·A-এর মান কত?$j$ and x.source_note = 'engine:AP1.2.10.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$∇·A = ∂(ax²)/∂x + ∂(−xy)/∂y + ∂(yz)/∂z = 2ax − x + y।
= 8 − 2 + 3 = 9।

অন্যগুলো কেন নয়:
- **ক:** ∂(−xy)/∂y = −x।
- **খ:** ∂(ax²)/∂x = 2ax।
- **ঘ:** ∂(yz)/∂z = y।

> ডাইভারজেন্স শূন্য হলে ক্ষেত্রটি সলিনয়ডাল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = 2x²î − xyĵ + yzk̂ হলে (2, 1, 4) বিন্দুতে ∇·A-এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10"},{"key":"b","text":"7"},{"key":"c","text":"11"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:AP1.2.10.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$A = 2x²î − xyĵ + yzk̂ হলে (2, 1, 4) বিন্দুতে ∇·A-এর মান কত?$j$ and x.source_note = 'engine:AP1.2.10.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$∇·A = ∂(ax²)/∂x + ∂(−xy)/∂y + ∂(yz)/∂z = 2ax − x + y।
= 8 − 2 + 1 = 7।

অন্যগুলো কেন নয়:
- **ক:** ∂(yz)/∂z = y।
- **গ:** ∂(−xy)/∂y = −x।
- **ঘ:** ∂(ax²)/∂x = 2ax।

> ডাইভারজেন্স শূন্য হলে ক্ষেত্রটি সলিনয়ডাল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = 1x²î − xyĵ + yzk̂ হলে (2, 1, 4) বিন্দুতে ∇·A-এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1"},{"key":"b","text":"3"},{"key":"c","text":"6"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:AP1.2.10.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$A = 1x²î − xyĵ + yzk̂ হলে (2, 1, 4) বিন্দুতে ∇·A-এর মান কত?$j$ and x.source_note = 'engine:AP1.2.10.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$∇·A = ∂(ax²)/∂x + ∂(−xy)/∂y + ∂(yz)/∂z = 2ax − x + y।
= 4 − 2 + 1 = 3।

অন্যগুলো কেন নয়:
- **ক:** ∂(ax²)/∂x = 2ax।
- **গ:** ∂(yz)/∂z = y।
- **ঘ:** ∂(−xy)/∂y = −x।

> ডাইভারজেন্স শূন্য হলে ক্ষেত্রটি সলিনয়ডাল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = 2x²î − xyĵ + yzk̂ হলে (1, 3, 4) বিন্দুতে ∇·A-এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8"},{"key":"b","text":"7"},{"key":"c","text":"6"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:AP1.2.10.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$A = 2x²î − xyĵ + yzk̂ হলে (1, 3, 4) বিন্দুতে ∇·A-এর মান কত?$j$ and x.source_note = 'engine:AP1.2.10.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$∇·A = ∂(ax²)/∂x + ∂(−xy)/∂y + ∂(yz)/∂z = 2ax − x + y।
= 4 − 1 + 3 = 6।

অন্যগুলো কেন নয়:
- **ক:** ∂(−xy)/∂y = −x।
- **খ:** ∂(yz)/∂z = y।
- **ঘ:** ∂(ax²)/∂x = 2ax।

> ডাইভারজেন্স শূন্য হলে ক্ষেত্রটি সলিনয়ডাল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = 3x²î − xyĵ + yzk̂ হলে (2, 1, 2) বিন্দুতে ∇·A-এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"12"},{"key":"b","text":"15"},{"key":"c","text":"11"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:AP1.2.10.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$A = 3x²î − xyĵ + yzk̂ হলে (2, 1, 2) বিন্দুতে ∇·A-এর মান কত?$j$ and x.source_note = 'engine:AP1.2.10.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$∇·A = ∂(ax²)/∂x + ∂(−xy)/∂y + ∂(yz)/∂z = 2ax − x + y।
= 12 − 2 + 1 = 11।

অন্যগুলো কেন নয়:
- **ক:** ∂(yz)/∂z = y।
- **খ:** ∂(−xy)/∂y = −x।
- **ঘ:** ∂(ax²)/∂x = 2ax।

> ডাইভারজেন্স শূন্য হলে ক্ষেত্রটি সলিনয়ডাল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = 2x²î − xyĵ + yzk̂ হলে (2, 3, 2) বিন্দুতে ∇·A-এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"13"},{"key":"b","text":"9"},{"key":"c","text":"5"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:AP1.2.10.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$A = 2x²î − xyĵ + yzk̂ হলে (2, 3, 2) বিন্দুতে ∇·A-এর মান কত?$j$ and x.source_note = 'engine:AP1.2.10.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$∇·A = ∂(ax²)/∂x + ∂(−xy)/∂y + ∂(yz)/∂z = 2ax − x + y।
= 8 − 2 + 3 = 9।

অন্যগুলো কেন নয়:
- **ক:** ∂(−xy)/∂y = −x।
- **গ:** ∂(ax²)/∂x = 2ax।
- **ঘ:** ∂(yz)/∂z = y।

> ডাইভারজেন্স শূন্য হলে ক্ষেত্রটি সলিনয়ডাল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = 1x²î − xyĵ + yzk̂ হলে (2, 3, 2) বিন্দুতে ∇·A-এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4"},{"key":"b","text":"9"},{"key":"c","text":"5"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:AP1.2.10.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$A = 1x²î − xyĵ + yzk̂ হলে (2, 3, 2) বিন্দুতে ∇·A-এর মান কত?$j$ and x.source_note = 'engine:AP1.2.10.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$∇·A = ∂(ax²)/∂x + ∂(−xy)/∂y + ∂(yz)/∂z = 2ax − x + y।
= 4 − 2 + 3 = 5।

অন্যগুলো কেন নয়:
- **ক:** ∂(yz)/∂z = y।
- **খ:** ∂(−xy)/∂y = −x।
- **ঘ:** ∂(ax²)/∂x = 2ax।

> ডাইভারজেন্স শূন্য হলে ক্ষেত্রটি সলিনয়ডাল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = 1x²î − xyĵ + yzk̂ হলে (2, 3, 4) বিন্দুতে ∇·A-এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5"},{"key":"b","text":"3"},{"key":"c","text":"6"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:AP1.2.10.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$A = 1x²î − xyĵ + yzk̂ হলে (2, 3, 4) বিন্দুতে ∇·A-এর মান কত?$j$ and x.source_note = 'engine:AP1.2.10.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$∇·A = ∂(ax²)/∂x + ∂(−xy)/∂y + ∂(yz)/∂z = 2ax − x + y।
= 4 − 2 + 3 = 5।

অন্যগুলো কেন নয়:
- **খ:** ∂(ax²)/∂x = 2ax।
- **গ:** ∂(yz)/∂z = y।
- **ঘ:** ∂(−xy)/∂y = −x।

> ডাইভারজেন্স শূন্য হলে ক্ষেত্রটি সলিনয়ডাল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = 2x²î − xyĵ + yzk̂ হলে (2, 1, 4) বিন্দুতে ∇·A-এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"11"},{"key":"b","text":"3"},{"key":"c","text":"10"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:AP1.2.10.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$A = 2x²î − xyĵ + yzk̂ হলে (2, 1, 4) বিন্দুতে ∇·A-এর মান কত?$j$ and x.source_note = 'engine:AP1.2.10.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$∇·A = ∂(ax²)/∂x + ∂(−xy)/∂y + ∂(yz)/∂z = 2ax − x + y।
= 8 − 2 + 1 = 7।

অন্যগুলো কেন নয়:
- **ক:** ∂(−xy)/∂y = −x।
- **খ:** ∂(ax²)/∂x = 2ax।
- **গ:** ∂(yz)/∂z = y।

> ডাইভারজেন্স শূন্য হলে ক্ষেত্রটি সলিনয়ডাল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = 3x²î − xyĵ + yzk̂ হলে (2, 1, 2) বিন্দুতে ∇·A-এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5"},{"key":"b","text":"15"},{"key":"c","text":"11"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:AP1.2.10.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$A = 3x²î − xyĵ + yzk̂ হলে (2, 1, 2) বিন্দুতে ∇·A-এর মান কত?$j$ and x.source_note = 'engine:AP1.2.10.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$∇·A = ∂(ax²)/∂x + ∂(−xy)/∂y + ∂(yz)/∂z = 2ax − x + y।
= 12 − 2 + 1 = 11।

অন্যগুলো কেন নয়:
- **ক:** ∂(ax²)/∂x = 2ax।
- **খ:** ∂(−xy)/∂y = −x।
- **ঘ:** ∂(yz)/∂z = y।

> ডাইভারজেন্স শূন্য হলে ক্ষেত্রটি সলিনয়ডাল।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.3.2.t001', pg_temp.tid('phy1', 3, 2), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.3.2.t001","topic":2,"level":3,"vars":{"u":{"set":[0,2,5]},"a":{"set":[2,4,6]},"n":{"set":[3,5,8,10]}},"variants":[{"stems":["একটি বস্তু {u} m/s আদিবেগ ও {a} m/s² সমত্বরণে চলছে। {n} তম সেকেন্ডে বস্তুটি কত m দূরত্ব অতিক্রম করবে?"],"answer":"u + a*(2*n - 1)/2","format":"r1","positive":true,"distractors":[{"expr":"u*n + a*n*n/2","why":"এটা n সেকেন্ডে মোট দূরত্ব।"},{"expr":"u + a*(2*n + 1)/2","why":"সূত্রে (2n − 1)।"},{"expr":"u + a*n","why":"এটা n সেকেন্ড শেষে বেগ।"}],"solution":["sₙ = u + a(2n − 1)/2 = {u} + {a}×{=2*n-1|int}/2।","= {=u + a*(2*n - 1)/2|r1} m।"],"unit":"m"}],"concept":["n তম সেকেন্ডের দূরত্ব = n সেকেন্ডের দূরত্ব − (n − 1) সেকেন্ডের দূরত্ব।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তু 5 m/s আদিবেগ ও 2 m/s² সমত্বরণে চলছে। 8 তম সেকেন্ডে বস্তুটি কত m দূরত্ব অতিক্রম করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"104 m"},{"key":"b","text":"22 m"},{"key":"c","text":"20 m"},{"key":"d","text":"21 m"}]$j$::jsonb, 'engine:AP1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তু 5 m/s আদিবেগ ও 2 m/s² সমত্বরণে চলছে। 8 তম সেকেন্ডে বস্তুটি কত m দূরত্ব অতিক্রম করবে?$j$ and x.source_note = 'engine:AP1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sₙ = u + a(2n − 1)/2 = 5 + 2×15/2।
= 20 m।

অন্যগুলো কেন নয়:
- **ক:** এটা n সেকেন্ডে মোট দূরত্ব।
- **খ:** সূত্রে (2n − 1)।
- **ঘ:** এটা n সেকেন্ড শেষে বেগ।

> n তম সেকেন্ডের দূরত্ব = n সেকেন্ডের দূরত্ব − (n − 1) সেকেন্ডের দূরত্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তু 2 m/s আদিবেগ ও 2 m/s² সমত্বরণে চলছে। 8 তম সেকেন্ডে বস্তুটি কত m দূরত্ব অতিক্রম করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"17 m"},{"key":"b","text":"18 m"},{"key":"c","text":"80 m"},{"key":"d","text":"19 m"}]$j$::jsonb, 'engine:AP1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তু 2 m/s আদিবেগ ও 2 m/s² সমত্বরণে চলছে। 8 তম সেকেন্ডে বস্তুটি কত m দূরত্ব অতিক্রম করবে?$j$ and x.source_note = 'engine:AP1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$sₙ = u + a(2n − 1)/2 = 2 + 2×15/2।
= 17 m।

অন্যগুলো কেন নয়:
- **খ:** এটা n সেকেন্ড শেষে বেগ।
- **গ:** এটা n সেকেন্ডে মোট দূরত্ব।
- **ঘ:** সূত্রে (2n − 1)।

> n তম সেকেন্ডের দূরত্ব = n সেকেন্ডের দূরত্ব − (n − 1) সেকেন্ডের দূরত্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তু 2 m/s আদিবেগ ও 2 m/s² সমত্বরণে চলছে। 8 তম সেকেন্ডে বস্তুটি কত m দূরত্ব অতিক্রম করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"19 m"},{"key":"b","text":"80 m"},{"key":"c","text":"17 m"},{"key":"d","text":"18 m"}]$j$::jsonb, 'engine:AP1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তু 2 m/s আদিবেগ ও 2 m/s² সমত্বরণে চলছে। 8 তম সেকেন্ডে বস্তুটি কত m দূরত্ব অতিক্রম করবে?$j$ and x.source_note = 'engine:AP1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sₙ = u + a(2n − 1)/2 = 2 + 2×15/2।
= 17 m।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে (2n − 1)।
- **খ:** এটা n সেকেন্ডে মোট দূরত্ব।
- **ঘ:** এটা n সেকেন্ড শেষে বেগ।

> n তম সেকেন্ডের দূরত্ব = n সেকেন্ডের দূরত্ব − (n − 1) সেকেন্ডের দূরত্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তু 0 m/s আদিবেগ ও 4 m/s² সমত্বরণে চলছে। 3 তম সেকেন্ডে বস্তুটি কত m দূরত্ব অতিক্রম করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"14 m"},{"key":"b","text":"10 m"},{"key":"c","text":"18 m"},{"key":"d","text":"12 m"}]$j$::jsonb, 'engine:AP1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তু 0 m/s আদিবেগ ও 4 m/s² সমত্বরণে চলছে। 3 তম সেকেন্ডে বস্তুটি কত m দূরত্ব অতিক্রম করবে?$j$ and x.source_note = 'engine:AP1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$sₙ = u + a(2n − 1)/2 = 0 + 4×5/2।
= 10 m।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে (2n − 1)।
- **গ:** এটা n সেকেন্ডে মোট দূরত্ব।
- **ঘ:** এটা n সেকেন্ড শেষে বেগ।

> n তম সেকেন্ডের দূরত্ব = n সেকেন্ডের দূরত্ব − (n − 1) সেকেন্ডের দূরত্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তু 2 m/s আদিবেগ ও 6 m/s² সমত্বরণে চলছে। 8 তম সেকেন্ডে বস্তুটি কত m দূরত্ব অতিক্রম করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"208 m"},{"key":"b","text":"53 m"},{"key":"c","text":"50 m"},{"key":"d","text":"47 m"}]$j$::jsonb, 'engine:AP1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তু 2 m/s আদিবেগ ও 6 m/s² সমত্বরণে চলছে। 8 তম সেকেন্ডে বস্তুটি কত m দূরত্ব অতিক্রম করবে?$j$ and x.source_note = 'engine:AP1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$sₙ = u + a(2n − 1)/2 = 2 + 6×15/2।
= 47 m।

অন্যগুলো কেন নয়:
- **ক:** এটা n সেকেন্ডে মোট দূরত্ব।
- **খ:** সূত্রে (2n − 1)।
- **গ:** এটা n সেকেন্ড শেষে বেগ।

> n তম সেকেন্ডের দূরত্ব = n সেকেন্ডের দূরত্ব − (n − 1) সেকেন্ডের দূরত্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তু 5 m/s আদিবেগ ও 6 m/s² সমত্বরণে চলছে। 5 তম সেকেন্ডে বস্তুটি কত m দূরত্ব অতিক্রম করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"38 m"},{"key":"b","text":"100 m"},{"key":"c","text":"32 m"},{"key":"d","text":"35 m"}]$j$::jsonb, 'engine:AP1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তু 5 m/s আদিবেগ ও 6 m/s² সমত্বরণে চলছে। 5 তম সেকেন্ডে বস্তুটি কত m দূরত্ব অতিক্রম করবে?$j$ and x.source_note = 'engine:AP1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sₙ = u + a(2n − 1)/2 = 5 + 6×9/2।
= 32 m।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে (2n − 1)।
- **খ:** এটা n সেকেন্ডে মোট দূরত্ব।
- **ঘ:** এটা n সেকেন্ড শেষে বেগ।

> n তম সেকেন্ডের দূরত্ব = n সেকেন্ডের দূরত্ব − (n − 1) সেকেন্ডের দূরত্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তু 2 m/s আদিবেগ ও 4 m/s² সমত্বরণে চলছে। 8 তম সেকেন্ডে বস্তুটি কত m দূরত্ব অতিক্রম করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"36 m"},{"key":"b","text":"144 m"},{"key":"c","text":"34 m"},{"key":"d","text":"32 m"}]$j$::jsonb, 'engine:AP1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তু 2 m/s আদিবেগ ও 4 m/s² সমত্বরণে চলছে। 8 তম সেকেন্ডে বস্তুটি কত m দূরত্ব অতিক্রম করবে?$j$ and x.source_note = 'engine:AP1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$sₙ = u + a(2n − 1)/2 = 2 + 4×15/2।
= 32 m।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে (2n − 1)।
- **খ:** এটা n সেকেন্ডে মোট দূরত্ব।
- **গ:** এটা n সেকেন্ড শেষে বেগ।

> n তম সেকেন্ডের দূরত্ব = n সেকেন্ডের দূরত্ব − (n − 1) সেকেন্ডের দূরত্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তু 5 m/s আদিবেগ ও 4 m/s² সমত্বরণে চলছে। 10 তম সেকেন্ডে বস্তুটি কত m দূরত্ব অতিক্রম করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"47 m"},{"key":"b","text":"45 m"},{"key":"c","text":"250 m"},{"key":"d","text":"43 m"}]$j$::jsonb, 'engine:AP1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তু 5 m/s আদিবেগ ও 4 m/s² সমত্বরণে চলছে। 10 তম সেকেন্ডে বস্তুটি কত m দূরত্ব অতিক্রম করবে?$j$ and x.source_note = 'engine:AP1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$sₙ = u + a(2n − 1)/2 = 5 + 4×19/2।
= 43 m।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে (2n − 1)।
- **খ:** এটা n সেকেন্ড শেষে বেগ।
- **গ:** এটা n সেকেন্ডে মোট দূরত্ব।

> n তম সেকেন্ডের দূরত্ব = n সেকেন্ডের দূরত্ব − (n − 1) সেকেন্ডের দূরত্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তু 5 m/s আদিবেগ ও 4 m/s² সমত্বরণে চলছে। 10 তম সেকেন্ডে বস্তুটি কত m দূরত্ব অতিক্রম করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"250 m"},{"key":"b","text":"47 m"},{"key":"c","text":"45 m"},{"key":"d","text":"43 m"}]$j$::jsonb, 'engine:AP1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তু 5 m/s আদিবেগ ও 4 m/s² সমত্বরণে চলছে। 10 তম সেকেন্ডে বস্তুটি কত m দূরত্ব অতিক্রম করবে?$j$ and x.source_note = 'engine:AP1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$sₙ = u + a(2n − 1)/2 = 5 + 4×19/2।
= 43 m।

অন্যগুলো কেন নয়:
- **ক:** এটা n সেকেন্ডে মোট দূরত্ব।
- **খ:** সূত্রে (2n − 1)।
- **গ:** এটা n সেকেন্ড শেষে বেগ।

> n তম সেকেন্ডের দূরত্ব = n সেকেন্ডের দূরত্ব − (n − 1) সেকেন্ডের দূরত্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তু 0 m/s আদিবেগ ও 4 m/s² সমত্বরণে চলছে। 5 তম সেকেন্ডে বস্তুটি কত m দূরত্ব অতিক্রম করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"20 m"},{"key":"b","text":"22 m"},{"key":"c","text":"18 m"},{"key":"d","text":"50 m"}]$j$::jsonb, 'engine:AP1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তু 0 m/s আদিবেগ ও 4 m/s² সমত্বরণে চলছে। 5 তম সেকেন্ডে বস্তুটি কত m দূরত্ব অতিক্রম করবে?$j$ and x.source_note = 'engine:AP1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sₙ = u + a(2n − 1)/2 = 0 + 4×9/2।
= 18 m।

অন্যগুলো কেন নয়:
- **ক:** এটা n সেকেন্ড শেষে বেগ।
- **খ:** সূত্রে (2n − 1)।
- **ঘ:** এটা n সেকেন্ডে মোট দূরত্ব।

> n তম সেকেন্ডের দূরত্ব = n সেকেন্ডের দূরত্ব − (n − 1) সেকেন্ডের দূরত্ব।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.3.3.t001', pg_temp.tid('phy1', 3, 3), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.3.3.t001","topic":3,"level":3,"vars":{"u":{"set":[10,15,20]},"h":{"set":[20,40,60,80]}},"variants":[{"stems":["{h} m উঁচু ছাদ থেকে একটি বল {u} m/s বেগে খাড়া উপরে ছোড়া হলো। বলটি মাটিতে পৌঁছাতে কত সময় লাগবে? (g = 9.8 m/s²)"],"answer":"(u + sqrt(u*u + 2*9.8*h))/9.8","format":"r2","positive":true,"distractors":[{"expr":"sqrt(2*h/9.8)","why":"বলটি উপরে ছোড়া হয়েছে, সরাসরি ফেলা নয়।"},{"expr":"2*u/9.8","why":"এটা শুধু ছাদে ফিরে আসার সময়।"},{"expr":"(sqrt(u*u + 2*9.8*h) - u)/9.8","why":"এটা নিচে ছুড়লে সময়।"}],"solution":["উপরকে ধনাত্মক: −{h} = {u}t − ½(9.8)t²।","t = [{u} + √({u}² + 2×9.8×{h})]/9.8 ≈ {=(u + sqrt(u*u + 2*9.8*h))/9.8|r2} s।"],"unit":"s"}],"concept":["চিহ্ন নিয়ম একবার ঠিক করে পুরো হিসাবে মেনে চলো।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60 m উঁচু ছাদ থেকে একটি বল 20 m/s বেগে খাড়া উপরে ছোড়া হলো। বলটি মাটিতে পৌঁছাতে কত সময় লাগবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.5 s"},{"key":"b","text":"2.01 s"},{"key":"c","text":"6.09 s"},{"key":"d","text":"4.08 s"}]$j$::jsonb, 'engine:AP1.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$60 m উঁচু ছাদ থেকে একটি বল 20 m/s বেগে খাড়া উপরে ছোড়া হলো। বলটি মাটিতে পৌঁছাতে কত সময় লাগবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$উপরকে ধনাত্মক: −60 = 20t − ½(9.8)t²।
t = [20 + √(20² + 2×9.8×60)]/9.8 ≈ 6.09 s।

অন্যগুলো কেন নয়:
- **ক:** বলটি উপরে ছোড়া হয়েছে, সরাসরি ফেলা নয়।
- **খ:** এটা নিচে ছুড়লে সময়।
- **ঘ:** এটা শুধু ছাদে ফিরে আসার সময়।

> চিহ্ন নিয়ম একবার ঠিক করে পুরো হিসাবে মেনে চলো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$80 m উঁচু ছাদ থেকে একটি বল 20 m/s বেগে খাড়া উপরে ছোড়া হলো। বলটি মাটিতে পৌঁছাতে কত সময় লাগবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.49 s"},{"key":"b","text":"4.04 s"},{"key":"c","text":"6.57 s"},{"key":"d","text":"4.08 s"}]$j$::jsonb, 'engine:AP1.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$80 m উঁচু ছাদ থেকে একটি বল 20 m/s বেগে খাড়া উপরে ছোড়া হলো। বলটি মাটিতে পৌঁছাতে কত সময় লাগবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$উপরকে ধনাত্মক: −80 = 20t − ½(9.8)t²।
t = [20 + √(20² + 2×9.8×80)]/9.8 ≈ 6.57 s।

অন্যগুলো কেন নয়:
- **ক:** এটা নিচে ছুড়লে সময়।
- **খ:** বলটি উপরে ছোড়া হয়েছে, সরাসরি ফেলা নয়।
- **ঘ:** এটা শুধু ছাদে ফিরে আসার সময়।

> চিহ্ন নিয়ম একবার ঠিক করে পুরো হিসাবে মেনে চলো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$80 m উঁচু ছাদ থেকে একটি বল 10 m/s বেগে খাড়া উপরে ছোড়া হলো। বলটি মাটিতে পৌঁছাতে কত সময় লাগবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5.19 s"},{"key":"b","text":"4.04 s"},{"key":"c","text":"3.15 s"},{"key":"d","text":"2.04 s"}]$j$::jsonb, 'engine:AP1.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$80 m উঁচু ছাদ থেকে একটি বল 10 m/s বেগে খাড়া উপরে ছোড়া হলো। বলটি মাটিতে পৌঁছাতে কত সময় লাগবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$উপরকে ধনাত্মক: −80 = 10t − ½(9.8)t²।
t = [10 + √(10² + 2×9.8×80)]/9.8 ≈ 5.19 s।

অন্যগুলো কেন নয়:
- **খ:** বলটি উপরে ছোড়া হয়েছে, সরাসরি ফেলা নয়।
- **গ:** এটা নিচে ছুড়লে সময়।
- **ঘ:** এটা শুধু ছাদে ফিরে আসার সময়।

> চিহ্ন নিয়ম একবার ঠিক করে পুরো হিসাবে মেনে চলো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$80 m উঁচু ছাদ থেকে একটি বল 15 m/s বেগে খাড়া উপরে ছোড়া হলো। বলটি মাটিতে পৌঁছাতে কত সময় লাগবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.79 s"},{"key":"b","text":"5.85 s"},{"key":"c","text":"4.04 s"},{"key":"d","text":"3.06 s"}]$j$::jsonb, 'engine:AP1.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$80 m উঁচু ছাদ থেকে একটি বল 15 m/s বেগে খাড়া উপরে ছোড়া হলো। বলটি মাটিতে পৌঁছাতে কত সময় লাগবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$উপরকে ধনাত্মক: −80 = 15t − ½(9.8)t²।
t = [15 + √(15² + 2×9.8×80)]/9.8 ≈ 5.85 s।

অন্যগুলো কেন নয়:
- **ক:** এটা নিচে ছুড়লে সময়।
- **গ:** বলটি উপরে ছোড়া হয়েছে, সরাসরি ফেলা নয়।
- **ঘ:** এটা শুধু ছাদে ফিরে আসার সময়।

> চিহ্ন নিয়ম একবার ঠিক করে পুরো হিসাবে মেনে চলো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60 m উঁচু ছাদ থেকে একটি বল 20 m/s বেগে খাড়া উপরে ছোড়া হলো। বলটি মাটিতে পৌঁছাতে কত সময় লাগবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.08 s"},{"key":"b","text":"6.09 s"},{"key":"c","text":"3.5 s"},{"key":"d","text":"2.01 s"}]$j$::jsonb, 'engine:AP1.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$60 m উঁচু ছাদ থেকে একটি বল 20 m/s বেগে খাড়া উপরে ছোড়া হলো। বলটি মাটিতে পৌঁছাতে কত সময় লাগবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$উপরকে ধনাত্মক: −60 = 20t − ½(9.8)t²।
t = [20 + √(20² + 2×9.8×60)]/9.8 ≈ 6.09 s।

অন্যগুলো কেন নয়:
- **ক:** এটা শুধু ছাদে ফিরে আসার সময়।
- **গ:** বলটি উপরে ছোড়া হয়েছে, সরাসরি ফেলা নয়।
- **ঘ:** এটা নিচে ছুড়লে সময়।

> চিহ্ন নিয়ম একবার ঠিক করে পুরো হিসাবে মেনে চলো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 m উঁচু ছাদ থেকে একটি বল 15 m/s বেগে খাড়া উপরে ছোড়া হলো। বলটি মাটিতে পৌঁছাতে কত সময় লাগবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.06 s"},{"key":"b","text":"2.02 s"},{"key":"c","text":"4.07 s"},{"key":"d","text":"1 s"}]$j$::jsonb, 'engine:AP1.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$20 m উঁচু ছাদ থেকে একটি বল 15 m/s বেগে খাড়া উপরে ছোড়া হলো। বলটি মাটিতে পৌঁছাতে কত সময় লাগবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$উপরকে ধনাত্মক: −20 = 15t − ½(9.8)t²।
t = [15 + √(15² + 2×9.8×20)]/9.8 ≈ 4.07 s।

অন্যগুলো কেন নয়:
- **ক:** এটা শুধু ছাদে ফিরে আসার সময়।
- **খ:** বলটি উপরে ছোড়া হয়েছে, সরাসরি ফেলা নয়।
- **ঘ:** এটা নিচে ছুড়লে সময়।

> চিহ্ন নিয়ম একবার ঠিক করে পুরো হিসাবে মেনে চলো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$40 m উঁচু ছাদ থেকে একটি বল 20 m/s বেগে খাড়া উপরে ছোড়া হলো। বলটি মাটিতে পৌঁছাতে কত সময় লাগবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.86 s"},{"key":"b","text":"1.47 s"},{"key":"c","text":"4.08 s"},{"key":"d","text":"5.55 s"}]$j$::jsonb, 'engine:AP1.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$40 m উঁচু ছাদ থেকে একটি বল 20 m/s বেগে খাড়া উপরে ছোড়া হলো। বলটি মাটিতে পৌঁছাতে কত সময় লাগবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$উপরকে ধনাত্মক: −40 = 20t − ½(9.8)t²।
t = [20 + √(20² + 2×9.8×40)]/9.8 ≈ 5.55 s।

অন্যগুলো কেন নয়:
- **ক:** বলটি উপরে ছোড়া হয়েছে, সরাসরি ফেলা নয়।
- **খ:** এটা নিচে ছুড়লে সময়।
- **গ:** এটা শুধু ছাদে ফিরে আসার সময়।

> চিহ্ন নিয়ম একবার ঠিক করে পুরো হিসাবে মেনে চলো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60 m উঁচু ছাদ থেকে একটি বল 15 m/s বেগে খাড়া উপরে ছোড়া হলো। বলটি মাটিতে পৌঁছাতে কত সময় লাগবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5.35 s"},{"key":"b","text":"3.06 s"},{"key":"c","text":"3.5 s"},{"key":"d","text":"2.29 s"}]$j$::jsonb, 'engine:AP1.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$60 m উঁচু ছাদ থেকে একটি বল 15 m/s বেগে খাড়া উপরে ছোড়া হলো। বলটি মাটিতে পৌঁছাতে কত সময় লাগবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$উপরকে ধনাত্মক: −60 = 15t − ½(9.8)t²।
t = [15 + √(15² + 2×9.8×60)]/9.8 ≈ 5.35 s।

অন্যগুলো কেন নয়:
- **খ:** এটা শুধু ছাদে ফিরে আসার সময়।
- **গ:** বলটি উপরে ছোড়া হয়েছে, সরাসরি ফেলা নয়।
- **ঘ:** এটা নিচে ছুড়লে সময়।

> চিহ্ন নিয়ম একবার ঠিক করে পুরো হিসাবে মেনে চলো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$40 m উঁচু ছাদ থেকে একটি বল 10 m/s বেগে খাড়া উপরে ছোড়া হলো। বলটি মাটিতে পৌঁছাতে কত সময় লাগবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.01 s"},{"key":"b","text":"2.04 s"},{"key":"c","text":"2.86 s"},{"key":"d","text":"4.05 s"}]$j$::jsonb, 'engine:AP1.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$40 m উঁচু ছাদ থেকে একটি বল 10 m/s বেগে খাড়া উপরে ছোড়া হলো। বলটি মাটিতে পৌঁছাতে কত সময় লাগবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$উপরকে ধনাত্মক: −40 = 10t − ½(9.8)t²।
t = [10 + √(10² + 2×9.8×40)]/9.8 ≈ 4.05 s।

অন্যগুলো কেন নয়:
- **ক:** এটা নিচে ছুড়লে সময়।
- **খ:** এটা শুধু ছাদে ফিরে আসার সময়।
- **গ:** বলটি উপরে ছোড়া হয়েছে, সরাসরি ফেলা নয়।

> চিহ্ন নিয়ম একবার ঠিক করে পুরো হিসাবে মেনে চলো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 m উঁচু ছাদ থেকে একটি বল 10 m/s বেগে খাড়া উপরে ছোড়া হলো। বলটি মাটিতে পৌঁছাতে কত সময় লাগবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.24 s"},{"key":"b","text":"2.04 s"},{"key":"c","text":"2.02 s"},{"key":"d","text":"3.28 s"}]$j$::jsonb, 'engine:AP1.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$20 m উঁচু ছাদ থেকে একটি বল 10 m/s বেগে খাড়া উপরে ছোড়া হলো। বলটি মাটিতে পৌঁছাতে কত সময় লাগবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$উপরকে ধনাত্মক: −20 = 10t − ½(9.8)t²।
t = [10 + √(10² + 2×9.8×20)]/9.8 ≈ 3.28 s।

অন্যগুলো কেন নয়:
- **ক:** এটা নিচে ছুড়লে সময়।
- **খ:** এটা শুধু ছাদে ফিরে আসার সময়।
- **গ:** বলটি উপরে ছোড়া হয়েছে, সরাসরি ফেলা নয়।

> চিহ্ন নিয়ম একবার ঠিক করে পুরো হিসাবে মেনে চলো।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.3.3.t002', pg_temp.tid('phy1', 3, 3), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.3.3.t002","topic":3,"level":3,"vars":{"h":{"set":[40,60,80,100]},"u":{"set":[20,25,40]}},"variants":[{"stems":["{h} m উঁচু টাওয়ার থেকে একটি বল ছেড়ে দেওয়া হলো এবং একই মুহূর্তে মাটি থেকে আরেকটি বল {u} m/s বেগে খাড়া উপরে ছোড়া হলো। কত সময় পর বল দুটি মিলিত হবে?"],"answer":"h/u","format":"r2","positive":true,"distractors":[{"expr":"sqrt(2*h/9.8)","why":"দুটির ত্বরণ একই, তাই আপেক্ষিক গতি সমবেগ।"},{"expr":"h/(2*u)","why":"আপেক্ষিক বেগ u।"},{"expr":"u/9.8","why":"এটা সর্বোচ্চ উচ্চতায় পৌঁছানোর সময়।"}],"solution":["একটির সাপেক্ষে অন্যটির আপেক্ষিক ত্বরণ শূন্য, আপেক্ষিক বেগ {u} m/s।","t = {h}/{u} = {=h/u|r2} s।"],"unit":"s"}],"concept":["একই অভিকর্ষে থাকা দুটি বস্তুর আপেক্ষিক গতি সমবেগ।"],"constraints":["h/u < sqrt(2*h/9.8)"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60 m উঁচু টাওয়ার থেকে একটি বল ছেড়ে দেওয়া হলো এবং একই মুহূর্তে মাটি থেকে আরেকটি বল 40 m/s বেগে খাড়া উপরে ছোড়া হলো। কত সময় পর বল দুটি মিলিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.08 s"},{"key":"b","text":"3.5 s"},{"key":"c","text":"1.5 s"},{"key":"d","text":"0.75 s"}]$j$::jsonb, 'engine:AP1.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$60 m উঁচু টাওয়ার থেকে একটি বল ছেড়ে দেওয়া হলো এবং একই মুহূর্তে মাটি থেকে আরেকটি বল 40 m/s বেগে খাড়া উপরে ছোড়া হলো। কত সময় পর বল দুটি মিলিত হবে?$j$ and x.source_note = 'engine:AP1.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$একটির সাপেক্ষে অন্যটির আপেক্ষিক ত্বরণ শূন্য, আপেক্ষিক বেগ 40 m/s।
t = 60/40 = 1.5 s।

অন্যগুলো কেন নয়:
- **ক:** এটা সর্বোচ্চ উচ্চতায় পৌঁছানোর সময়।
- **খ:** দুটির ত্বরণ একই, তাই আপেক্ষিক গতি সমবেগ।
- **ঘ:** আপেক্ষিক বেগ u।

> একই অভিকর্ষে থাকা দুটি বস্তুর আপেক্ষিক গতি সমবেগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$80 m উঁচু টাওয়ার থেকে একটি বল ছেড়ে দেওয়া হলো এবং একই মুহূর্তে মাটি থেকে আরেকটি বল 25 m/s বেগে খাড়া উপরে ছোড়া হলো। কত সময় পর বল দুটি মিলিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.04 s"},{"key":"b","text":"1.6 s"},{"key":"c","text":"3.2 s"},{"key":"d","text":"2.55 s"}]$j$::jsonb, 'engine:AP1.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$80 m উঁচু টাওয়ার থেকে একটি বল ছেড়ে দেওয়া হলো এবং একই মুহূর্তে মাটি থেকে আরেকটি বল 25 m/s বেগে খাড়া উপরে ছোড়া হলো। কত সময় পর বল দুটি মিলিত হবে?$j$ and x.source_note = 'engine:AP1.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$একটির সাপেক্ষে অন্যটির আপেক্ষিক ত্বরণ শূন্য, আপেক্ষিক বেগ 25 m/s।
t = 80/25 = 3.2 s।

অন্যগুলো কেন নয়:
- **ক:** দুটির ত্বরণ একই, তাই আপেক্ষিক গতি সমবেগ।
- **খ:** আপেক্ষিক বেগ u।
- **ঘ:** এটা সর্বোচ্চ উচ্চতায় পৌঁছানোর সময়।

> একই অভিকর্ষে থাকা দুটি বস্তুর আপেক্ষিক গতি সমবেগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60 m উঁচু টাওয়ার থেকে একটি বল ছেড়ে দেওয়া হলো এবং একই মুহূর্তে মাটি থেকে আরেকটি বল 40 m/s বেগে খাড়া উপরে ছোড়া হলো। কত সময় পর বল দুটি মিলিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.75 s"},{"key":"b","text":"3.5 s"},{"key":"c","text":"4.08 s"},{"key":"d","text":"1.5 s"}]$j$::jsonb, 'engine:AP1.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$60 m উঁচু টাওয়ার থেকে একটি বল ছেড়ে দেওয়া হলো এবং একই মুহূর্তে মাটি থেকে আরেকটি বল 40 m/s বেগে খাড়া উপরে ছোড়া হলো। কত সময় পর বল দুটি মিলিত হবে?$j$ and x.source_note = 'engine:AP1.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$একটির সাপেক্ষে অন্যটির আপেক্ষিক ত্বরণ শূন্য, আপেক্ষিক বেগ 40 m/s।
t = 60/40 = 1.5 s।

অন্যগুলো কেন নয়:
- **ক:** আপেক্ষিক বেগ u।
- **খ:** দুটির ত্বরণ একই, তাই আপেক্ষিক গতি সমবেগ।
- **গ:** এটা সর্বোচ্চ উচ্চতায় পৌঁছানোর সময়।

> একই অভিকর্ষে থাকা দুটি বস্তুর আপেক্ষিক গতি সমবেগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$80 m উঁচু টাওয়ার থেকে একটি বল ছেড়ে দেওয়া হলো এবং একই মুহূর্তে মাটি থেকে আরেকটি বল 25 m/s বেগে খাড়া উপরে ছোড়া হলো। কত সময় পর বল দুটি মিলিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.2 s"},{"key":"b","text":"4.04 s"},{"key":"c","text":"1.6 s"},{"key":"d","text":"2.55 s"}]$j$::jsonb, 'engine:AP1.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$80 m উঁচু টাওয়ার থেকে একটি বল ছেড়ে দেওয়া হলো এবং একই মুহূর্তে মাটি থেকে আরেকটি বল 25 m/s বেগে খাড়া উপরে ছোড়া হলো। কত সময় পর বল দুটি মিলিত হবে?$j$ and x.source_note = 'engine:AP1.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$একটির সাপেক্ষে অন্যটির আপেক্ষিক ত্বরণ শূন্য, আপেক্ষিক বেগ 25 m/s।
t = 80/25 = 3.2 s।

অন্যগুলো কেন নয়:
- **খ:** দুটির ত্বরণ একই, তাই আপেক্ষিক গতি সমবেগ।
- **গ:** আপেক্ষিক বেগ u।
- **ঘ:** এটা সর্বোচ্চ উচ্চতায় পৌঁছানোর সময়।

> একই অভিকর্ষে থাকা দুটি বস্তুর আপেক্ষিক গতি সমবেগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60 m উঁচু টাওয়ার থেকে একটি বল ছেড়ে দেওয়া হলো এবং একই মুহূর্তে মাটি থেকে আরেকটি বল 40 m/s বেগে খাড়া উপরে ছোড়া হলো। কত সময় পর বল দুটি মিলিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.75 s"},{"key":"b","text":"4.08 s"},{"key":"c","text":"1.5 s"},{"key":"d","text":"3.5 s"}]$j$::jsonb, 'engine:AP1.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$60 m উঁচু টাওয়ার থেকে একটি বল ছেড়ে দেওয়া হলো এবং একই মুহূর্তে মাটি থেকে আরেকটি বল 40 m/s বেগে খাড়া উপরে ছোড়া হলো। কত সময় পর বল দুটি মিলিত হবে?$j$ and x.source_note = 'engine:AP1.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$একটির সাপেক্ষে অন্যটির আপেক্ষিক ত্বরণ শূন্য, আপেক্ষিক বেগ 40 m/s।
t = 60/40 = 1.5 s।

অন্যগুলো কেন নয়:
- **ক:** আপেক্ষিক বেগ u।
- **খ:** এটা সর্বোচ্চ উচ্চতায় পৌঁছানোর সময়।
- **ঘ:** দুটির ত্বরণ একই, তাই আপেক্ষিক গতি সমবেগ।

> একই অভিকর্ষে থাকা দুটি বস্তুর আপেক্ষিক গতি সমবেগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$80 m উঁচু টাওয়ার থেকে একটি বল ছেড়ে দেওয়া হলো এবং একই মুহূর্তে মাটি থেকে আরেকটি বল 20 m/s বেগে খাড়া উপরে ছোড়া হলো। কত সময় পর বল দুটি মিলিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2 s"},{"key":"b","text":"2.04 s"},{"key":"c","text":"4.04 s"},{"key":"d","text":"4 s"}]$j$::jsonb, 'engine:AP1.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$80 m উঁচু টাওয়ার থেকে একটি বল ছেড়ে দেওয়া হলো এবং একই মুহূর্তে মাটি থেকে আরেকটি বল 20 m/s বেগে খাড়া উপরে ছোড়া হলো। কত সময় পর বল দুটি মিলিত হবে?$j$ and x.source_note = 'engine:AP1.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$একটির সাপেক্ষে অন্যটির আপেক্ষিক ত্বরণ শূন্য, আপেক্ষিক বেগ 20 m/s।
t = 80/20 = 4 s।

অন্যগুলো কেন নয়:
- **ক:** আপেক্ষিক বেগ u।
- **খ:** এটা সর্বোচ্চ উচ্চতায় পৌঁছানোর সময়।
- **গ:** দুটির ত্বরণ একই, তাই আপেক্ষিক গতি সমবেগ।

> একই অভিকর্ষে থাকা দুটি বস্তুর আপেক্ষিক গতি সমবেগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$80 m উঁচু টাওয়ার থেকে একটি বল ছেড়ে দেওয়া হলো এবং একই মুহূর্তে মাটি থেকে আরেকটি বল 40 m/s বেগে খাড়া উপরে ছোড়া হলো। কত সময় পর বল দুটি মিলিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.08 s"},{"key":"b","text":"1 s"},{"key":"c","text":"4.04 s"},{"key":"d","text":"2 s"}]$j$::jsonb, 'engine:AP1.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$80 m উঁচু টাওয়ার থেকে একটি বল ছেড়ে দেওয়া হলো এবং একই মুহূর্তে মাটি থেকে আরেকটি বল 40 m/s বেগে খাড়া উপরে ছোড়া হলো। কত সময় পর বল দুটি মিলিত হবে?$j$ and x.source_note = 'engine:AP1.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$একটির সাপেক্ষে অন্যটির আপেক্ষিক ত্বরণ শূন্য, আপেক্ষিক বেগ 40 m/s।
t = 80/40 = 2 s।

অন্যগুলো কেন নয়:
- **ক:** এটা সর্বোচ্চ উচ্চতায় পৌঁছানোর সময়।
- **খ:** আপেক্ষিক বেগ u।
- **গ:** দুটির ত্বরণ একই, তাই আপেক্ষিক গতি সমবেগ।

> একই অভিকর্ষে থাকা দুটি বস্তুর আপেক্ষিক গতি সমবেগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 m উঁচু টাওয়ার থেকে একটি বল ছেড়ে দেওয়া হলো এবং একই মুহূর্তে মাটি থেকে আরেকটি বল 25 m/s বেগে খাড়া উপরে ছোড়া হলো। কত সময় পর বল দুটি মিলিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2 s"},{"key":"b","text":"4 s"},{"key":"c","text":"2.55 s"},{"key":"d","text":"4.52 s"}]$j$::jsonb, 'engine:AP1.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$100 m উঁচু টাওয়ার থেকে একটি বল ছেড়ে দেওয়া হলো এবং একই মুহূর্তে মাটি থেকে আরেকটি বল 25 m/s বেগে খাড়া উপরে ছোড়া হলো। কত সময় পর বল দুটি মিলিত হবে?$j$ and x.source_note = 'engine:AP1.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$একটির সাপেক্ষে অন্যটির আপেক্ষিক ত্বরণ শূন্য, আপেক্ষিক বেগ 25 m/s।
t = 100/25 = 4 s।

অন্যগুলো কেন নয়:
- **ক:** আপেক্ষিক বেগ u।
- **গ:** এটা সর্বোচ্চ উচ্চতায় পৌঁছানোর সময়।
- **ঘ:** দুটির ত্বরণ একই, তাই আপেক্ষিক গতি সমবেগ।

> একই অভিকর্ষে থাকা দুটি বস্তুর আপেক্ষিক গতি সমবেগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$40 m উঁচু টাওয়ার থেকে একটি বল ছেড়ে দেওয়া হলো এবং একই মুহূর্তে মাটি থেকে আরেকটি বল 40 m/s বেগে খাড়া উপরে ছোড়া হলো। কত সময় পর বল দুটি মিলিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.5 s"},{"key":"b","text":"4.08 s"},{"key":"c","text":"2.86 s"},{"key":"d","text":"1 s"}]$j$::jsonb, 'engine:AP1.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$40 m উঁচু টাওয়ার থেকে একটি বল ছেড়ে দেওয়া হলো এবং একই মুহূর্তে মাটি থেকে আরেকটি বল 40 m/s বেগে খাড়া উপরে ছোড়া হলো। কত সময় পর বল দুটি মিলিত হবে?$j$ and x.source_note = 'engine:AP1.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$একটির সাপেক্ষে অন্যটির আপেক্ষিক ত্বরণ শূন্য, আপেক্ষিক বেগ 40 m/s।
t = 40/40 = 1 s।

অন্যগুলো কেন নয়:
- **ক:** আপেক্ষিক বেগ u।
- **খ:** এটা সর্বোচ্চ উচ্চতায় পৌঁছানোর সময়।
- **গ:** দুটির ত্বরণ একই, তাই আপেক্ষিক গতি সমবেগ।

> একই অভিকর্ষে থাকা দুটি বস্তুর আপেক্ষিক গতি সমবেগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$40 m উঁচু টাওয়ার থেকে একটি বল ছেড়ে দেওয়া হলো এবং একই মুহূর্তে মাটি থেকে আরেকটি বল 20 m/s বেগে খাড়া উপরে ছোড়া হলো। কত সময় পর বল দুটি মিলিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2 s"},{"key":"b","text":"2.86 s"},{"key":"c","text":"2.04 s"},{"key":"d","text":"1 s"}]$j$::jsonb, 'engine:AP1.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$40 m উঁচু টাওয়ার থেকে একটি বল ছেড়ে দেওয়া হলো এবং একই মুহূর্তে মাটি থেকে আরেকটি বল 20 m/s বেগে খাড়া উপরে ছোড়া হলো। কত সময় পর বল দুটি মিলিত হবে?$j$ and x.source_note = 'engine:AP1.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$একটির সাপেক্ষে অন্যটির আপেক্ষিক ত্বরণ শূন্য, আপেক্ষিক বেগ 20 m/s।
t = 40/20 = 2 s।

অন্যগুলো কেন নয়:
- **খ:** দুটির ত্বরণ একই, তাই আপেক্ষিক গতি সমবেগ।
- **গ:** এটা সর্বোচ্চ উচ্চতায় পৌঁছানোর সময়।
- **ঘ:** আপেক্ষিক বেগ u।

> একই অভিকর্ষে থাকা দুটি বস্তুর আপেক্ষিক গতি সমবেগ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.3.5.t001', pg_temp.tid('phy1', 3, 5), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.3.5.t001","topic":5,"level":3,"vars":{"u":{"set":[20,30,40]},"th":{"set":[30,37,53,60]}},"variants":[{"stems":["একটি বস্তু অনুভূমিকের সাথে {th}° কোণে {u} m/s বেগে নিক্ষেপ করা হলো। এর অনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)"],"answer":"u*u*sin(2*th)/9.8","format":"r1","positive":true,"distractors":[{"expr":"u*u*sin(th)/9.8","why":"পাল্লায় sin2θ।"},{"expr":"u*u*sin(th)*sin(th)/(2*9.8)","why":"এটা সর্বোচ্চ উচ্চতা।"},{"expr":"u*u/9.8","why":"এটা সর্বোচ্চ পাল্লা (45°-এ)।"}],"solution":["R = u² sin2θ/g = {u}² × sin{=2*th|int}°/9.8।","≈ {=u*u*sin(2*th)/9.8|r1} m।"],"unit":"m"}],"concept":["θ ও (90° − θ) কোণে পাল্লা সমান।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তু অনুভূমিকের সাথে 37° কোণে 40 m/s বেগে নিক্ষেপ করা হলো। এর অনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"163.3 m"},{"key":"b","text":"156.9 m"},{"key":"c","text":"29.4 m"},{"key":"d","text":"98 m"}]$j$::jsonb, 'engine:AP1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি বস্তু অনুভূমিকের সাথে 37° কোণে 40 m/s বেগে নিক্ষেপ করা হলো। এর অনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R = u² sin2θ/g = 40² × sin74°/9.8।
≈ 156.9 m।

অন্যগুলো কেন নয়:
- **ক:** এটা সর্বোচ্চ পাল্লা (45°-এ)।
- **গ:** এটা সর্বোচ্চ উচ্চতা।
- **ঘ:** পাল্লায় sin2θ।

> θ ও (90° − θ) কোণে পাল্লা সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তু অনুভূমিকের সাথে 53° কোণে 20 m/s বেগে নিক্ষেপ করা হলো। এর অনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"40.8 m"},{"key":"b","text":"39.2 m"},{"key":"c","text":"13.1 m"},{"key":"d","text":"32.7 m"}]$j$::jsonb, 'engine:AP1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি বস্তু অনুভূমিকের সাথে 53° কোণে 20 m/s বেগে নিক্ষেপ করা হলো। এর অনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R = u² sin2θ/g = 20² × sin106°/9.8।
≈ 39.2 m।

অন্যগুলো কেন নয়:
- **ক:** এটা সর্বোচ্চ পাল্লা (45°-এ)।
- **গ:** এটা সর্বোচ্চ উচ্চতা।
- **ঘ:** পাল্লায় sin2θ।

> θ ও (90° − θ) কোণে পাল্লা সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তু অনুভূমিকের সাথে 30° কোণে 30 m/s বেগে নিক্ষেপ করা হলো। এর অনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"11.5 m"},{"key":"b","text":"79.5 m"},{"key":"c","text":"91.8 m"},{"key":"d","text":"45.9 m"}]$j$::jsonb, 'engine:AP1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি বস্তু অনুভূমিকের সাথে 30° কোণে 30 m/s বেগে নিক্ষেপ করা হলো। এর অনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R = u² sin2θ/g = 30² × sin60°/9.8।
≈ 79.5 m।

অন্যগুলো কেন নয়:
- **ক:** এটা সর্বোচ্চ উচ্চতা।
- **গ:** এটা সর্বোচ্চ পাল্লা (45°-এ)।
- **ঘ:** পাল্লায় sin2θ।

> θ ও (90° − θ) কোণে পাল্লা সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তু অনুভূমিকের সাথে 53° কোণে 30 m/s বেগে নিক্ষেপ করা হলো। এর অনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"88.3 m"},{"key":"b","text":"29.4 m"},{"key":"c","text":"91.8 m"},{"key":"d","text":"73.5 m"}]$j$::jsonb, 'engine:AP1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি বস্তু অনুভূমিকের সাথে 53° কোণে 30 m/s বেগে নিক্ষেপ করা হলো। এর অনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R = u² sin2θ/g = 30² × sin106°/9.8।
≈ 88.3 m।

অন্যগুলো কেন নয়:
- **খ:** এটা সর্বোচ্চ উচ্চতা।
- **গ:** এটা সর্বোচ্চ পাল্লা (45°-এ)।
- **ঘ:** পাল্লায় sin2θ।

> θ ও (90° − θ) কোণে পাল্লা সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তু অনুভূমিকের সাথে 37° কোণে 40 m/s বেগে নিক্ষেপ করা হলো। এর অনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"163.3 m"},{"key":"b","text":"98 m"},{"key":"c","text":"29.4 m"},{"key":"d","text":"156.9 m"}]$j$::jsonb, 'engine:AP1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি বস্তু অনুভূমিকের সাথে 37° কোণে 40 m/s বেগে নিক্ষেপ করা হলো। এর অনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$R = u² sin2θ/g = 40² × sin74°/9.8।
≈ 156.9 m।

অন্যগুলো কেন নয়:
- **ক:** এটা সর্বোচ্চ পাল্লা (45°-এ)।
- **খ:** পাল্লায় sin2θ।
- **গ:** এটা সর্বোচ্চ উচ্চতা।

> θ ও (90° − θ) কোণে পাল্লা সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তু অনুভূমিকের সাথে 53° কোণে 30 m/s বেগে নিক্ষেপ করা হলো। এর অনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"91.8 m"},{"key":"b","text":"73.5 m"},{"key":"c","text":"88.3 m"},{"key":"d","text":"29.4 m"}]$j$::jsonb, 'engine:AP1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি বস্তু অনুভূমিকের সাথে 53° কোণে 30 m/s বেগে নিক্ষেপ করা হলো। এর অনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R = u² sin2θ/g = 30² × sin106°/9.8।
≈ 88.3 m।

অন্যগুলো কেন নয়:
- **ক:** এটা সর্বোচ্চ পাল্লা (45°-এ)।
- **খ:** পাল্লায় sin2θ।
- **ঘ:** এটা সর্বোচ্চ উচ্চতা।

> θ ও (90° − θ) কোণে পাল্লা সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তু অনুভূমিকের সাথে 30° কোণে 30 m/s বেগে নিক্ষেপ করা হলো। এর অনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"79.5 m"},{"key":"b","text":"11.5 m"},{"key":"c","text":"91.8 m"},{"key":"d","text":"45.9 m"}]$j$::jsonb, 'engine:AP1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি বস্তু অনুভূমিকের সাথে 30° কোণে 30 m/s বেগে নিক্ষেপ করা হলো। এর অনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R = u² sin2θ/g = 30² × sin60°/9.8।
≈ 79.5 m।

অন্যগুলো কেন নয়:
- **খ:** এটা সর্বোচ্চ উচ্চতা।
- **গ:** এটা সর্বোচ্চ পাল্লা (45°-এ)।
- **ঘ:** পাল্লায় sin2θ।

> θ ও (90° − θ) কোণে পাল্লা সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তু অনুভূমিকের সাথে 30° কোণে 40 m/s বেগে নিক্ষেপ করা হলো। এর অনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"20.4 m"},{"key":"b","text":"163.3 m"},{"key":"c","text":"81.6 m"},{"key":"d","text":"141.4 m"}]$j$::jsonb, 'engine:AP1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি বস্তু অনুভূমিকের সাথে 30° কোণে 40 m/s বেগে নিক্ষেপ করা হলো। এর অনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$R = u² sin2θ/g = 40² × sin60°/9.8।
≈ 141.4 m।

অন্যগুলো কেন নয়:
- **ক:** এটা সর্বোচ্চ উচ্চতা।
- **খ:** এটা সর্বোচ্চ পাল্লা (45°-এ)।
- **গ:** পাল্লায় sin2θ।

> θ ও (90° − θ) কোণে পাল্লা সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তু অনুভূমিকের সাথে 53° কোণে 20 m/s বেগে নিক্ষেপ করা হলো। এর অনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"32.7 m"},{"key":"b","text":"40.8 m"},{"key":"c","text":"13.1 m"},{"key":"d","text":"39.2 m"}]$j$::jsonb, 'engine:AP1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি বস্তু অনুভূমিকের সাথে 53° কোণে 20 m/s বেগে নিক্ষেপ করা হলো। এর অনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$R = u² sin2θ/g = 20² × sin106°/9.8।
≈ 39.2 m।

অন্যগুলো কেন নয়:
- **ক:** পাল্লায় sin2θ।
- **খ:** এটা সর্বোচ্চ পাল্লা (45°-এ)।
- **গ:** এটা সর্বোচ্চ উচ্চতা।

> θ ও (90° − θ) কোণে পাল্লা সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তু অনুভূমিকের সাথে 60° কোণে 40 m/s বেগে নিক্ষেপ করা হলো। এর অনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"282.8 m"},{"key":"b","text":"163.3 m"},{"key":"c","text":"61.2 m"},{"key":"d","text":"141.4 m"}]$j$::jsonb, 'engine:AP1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি বস্তু অনুভূমিকের সাথে 60° কোণে 40 m/s বেগে নিক্ষেপ করা হলো। এর অনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$R = u² sin2θ/g = 40² × sin120°/9.8।
≈ 141.4 m।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** এটা সর্বোচ্চ পাল্লা (45°-এ)।
- **গ:** এটা সর্বোচ্চ উচ্চতা।

> θ ও (90° − θ) কোণে পাল্লা সমান।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.3.5.t002', pg_temp.tid('phy1', 3, 5), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.3.5.t002","topic":5,"level":3,"vars":{"h":{"set":[20,45,80]},"u":{"set":[5,10,15]}},"variants":[{"stems":["{h} m উঁচু খাড়া পাহাড় থেকে একটি পাথর {u} m/s বেগে অনুভূমিকভাবে ছোড়া হলো। পাথরটি পাহাড়ের পাদদেশ থেকে কত দূরে পড়বে? (g = 9.8 m/s²)"],"answer":"u*sqrt(2*h/9.8)","format":"r1","positive":true,"distractors":[{"expr":"sqrt(2*h/9.8)","why":"দূরত্ব = বেগ × সময়।"},{"expr":"u*u/9.8","why":"এটা কোণে ছোড়ার পাল্লার মতো।"},{"expr":"u*2*h/9.8","why":"সময় = √(2h/g)।"}],"solution":["পড়ার সময় t = √(2×{h}/9.8) ≈ {=sqrt(2*h/9.8)|r2} s।","দূরত্ব = {u} × t ≈ {=u*sqrt(2*h/9.8)|r1} m।"],"unit":"m"}],"concept":["অনুভূমিক ও উল্লম্ব গতি স্বাধীন।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$45 m উঁচু খাড়া পাহাড় থেকে একটি পাথর 5 m/s বেগে অনুভূমিকভাবে ছোড়া হলো। পাথরটি পাহাড়ের পাদদেশ থেকে কত দূরে পড়বে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"45.9 m"},{"key":"b","text":"2.6 m"},{"key":"c","text":"15.2 m"},{"key":"d","text":"3 m"}]$j$::jsonb, 'engine:AP1.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$45 m উঁচু খাড়া পাহাড় থেকে একটি পাথর 5 m/s বেগে অনুভূমিকভাবে ছোড়া হলো। পাথরটি পাহাড়ের পাদদেশ থেকে কত দূরে পড়বে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$পড়ার সময় t = √(2×45/9.8) ≈ 3.03 s।
দূরত্ব = 5 × t ≈ 15.2 m।

অন্যগুলো কেন নয়:
- **ক:** সময় = √(2h/g)।
- **খ:** এটা কোণে ছোড়ার পাল্লার মতো।
- **ঘ:** দূরত্ব = বেগ × সময়।

> অনুভূমিক ও উল্লম্ব গতি স্বাধীন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$45 m উঁচু খাড়া পাহাড় থেকে একটি পাথর 5 m/s বেগে অনুভূমিকভাবে ছোড়া হলো। পাথরটি পাহাড়ের পাদদেশ থেকে কত দূরে পড়বে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.6 m"},{"key":"b","text":"15.2 m"},{"key":"c","text":"3 m"},{"key":"d","text":"45.9 m"}]$j$::jsonb, 'engine:AP1.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$45 m উঁচু খাড়া পাহাড় থেকে একটি পাথর 5 m/s বেগে অনুভূমিকভাবে ছোড়া হলো। পাথরটি পাহাড়ের পাদদেশ থেকে কত দূরে পড়বে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$পড়ার সময় t = √(2×45/9.8) ≈ 3.03 s।
দূরত্ব = 5 × t ≈ 15.2 m।

অন্যগুলো কেন নয়:
- **ক:** এটা কোণে ছোড়ার পাল্লার মতো।
- **গ:** দূরত্ব = বেগ × সময়।
- **ঘ:** সময় = √(2h/g)।

> অনুভূমিক ও উল্লম্ব গতি স্বাধীন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$80 m উঁচু খাড়া পাহাড় থেকে একটি পাথর 5 m/s বেগে অনুভূমিকভাবে ছোড়া হলো। পাথরটি পাহাড়ের পাদদেশ থেকে কত দূরে পড়বে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4 m"},{"key":"b","text":"20.2 m"},{"key":"c","text":"2.6 m"},{"key":"d","text":"81.6 m"}]$j$::jsonb, 'engine:AP1.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$80 m উঁচু খাড়া পাহাড় থেকে একটি পাথর 5 m/s বেগে অনুভূমিকভাবে ছোড়া হলো। পাথরটি পাহাড়ের পাদদেশ থেকে কত দূরে পড়বে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$পড়ার সময় t = √(2×80/9.8) ≈ 4.04 s।
দূরত্ব = 5 × t ≈ 20.2 m।

অন্যগুলো কেন নয়:
- **ক:** দূরত্ব = বেগ × সময়।
- **গ:** এটা কোণে ছোড়ার পাল্লার মতো।
- **ঘ:** সময় = √(2h/g)।

> অনুভূমিক ও উল্লম্ব গতি স্বাধীন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$80 m উঁচু খাড়া পাহাড় থেকে একটি পাথর 10 m/s বেগে অনুভূমিকভাবে ছোড়া হলো। পাথরটি পাহাড়ের পাদদেশ থেকে কত দূরে পড়বে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"163.3 m"},{"key":"b","text":"40.4 m"},{"key":"c","text":"10.2 m"},{"key":"d","text":"4 m"}]$j$::jsonb, 'engine:AP1.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$80 m উঁচু খাড়া পাহাড় থেকে একটি পাথর 10 m/s বেগে অনুভূমিকভাবে ছোড়া হলো। পাথরটি পাহাড়ের পাদদেশ থেকে কত দূরে পড়বে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$পড়ার সময় t = √(2×80/9.8) ≈ 4.04 s।
দূরত্ব = 10 × t ≈ 40.4 m।

অন্যগুলো কেন নয়:
- **ক:** সময় = √(2h/g)।
- **গ:** এটা কোণে ছোড়ার পাল্লার মতো।
- **ঘ:** দূরত্ব = বেগ × সময়।

> অনুভূমিক ও উল্লম্ব গতি স্বাধীন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$45 m উঁচু খাড়া পাহাড় থেকে একটি পাথর 10 m/s বেগে অনুভূমিকভাবে ছোড়া হলো। পাথরটি পাহাড়ের পাদদেশ থেকে কত দূরে পড়বে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"91.8 m"},{"key":"b","text":"30.3 m"},{"key":"c","text":"10.2 m"},{"key":"d","text":"3 m"}]$j$::jsonb, 'engine:AP1.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$45 m উঁচু খাড়া পাহাড় থেকে একটি পাথর 10 m/s বেগে অনুভূমিকভাবে ছোড়া হলো। পাথরটি পাহাড়ের পাদদেশ থেকে কত দূরে পড়বে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$পড়ার সময় t = √(2×45/9.8) ≈ 3.03 s।
দূরত্ব = 10 × t ≈ 30.3 m।

অন্যগুলো কেন নয়:
- **ক:** সময় = √(2h/g)।
- **গ:** এটা কোণে ছোড়ার পাল্লার মতো।
- **ঘ:** দূরত্ব = বেগ × সময়।

> অনুভূমিক ও উল্লম্ব গতি স্বাধীন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 m উঁচু খাড়া পাহাড় থেকে একটি পাথর 5 m/s বেগে অনুভূমিকভাবে ছোড়া হলো। পাথরটি পাহাড়ের পাদদেশ থেকে কত দূরে পড়বে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10.1 m"},{"key":"b","text":"20.4 m"},{"key":"c","text":"2.6 m"},{"key":"d","text":"2 m"}]$j$::jsonb, 'engine:AP1.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$20 m উঁচু খাড়া পাহাড় থেকে একটি পাথর 5 m/s বেগে অনুভূমিকভাবে ছোড়া হলো। পাথরটি পাহাড়ের পাদদেশ থেকে কত দূরে পড়বে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$পড়ার সময় t = √(2×20/9.8) ≈ 2.02 s।
দূরত্ব = 5 × t ≈ 10.1 m।

অন্যগুলো কেন নয়:
- **খ:** সময় = √(2h/g)।
- **গ:** এটা কোণে ছোড়ার পাল্লার মতো।
- **ঘ:** দূরত্ব = বেগ × সময়।

> অনুভূমিক ও উল্লম্ব গতি স্বাধীন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$45 m উঁচু খাড়া পাহাড় থেকে একটি পাথর 5 m/s বেগে অনুভূমিকভাবে ছোড়া হলো। পাথরটি পাহাড়ের পাদদেশ থেকে কত দূরে পড়বে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3 m"},{"key":"b","text":"15.2 m"},{"key":"c","text":"45.9 m"},{"key":"d","text":"2.6 m"}]$j$::jsonb, 'engine:AP1.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$45 m উঁচু খাড়া পাহাড় থেকে একটি পাথর 5 m/s বেগে অনুভূমিকভাবে ছোড়া হলো। পাথরটি পাহাড়ের পাদদেশ থেকে কত দূরে পড়বে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$পড়ার সময় t = √(2×45/9.8) ≈ 3.03 s।
দূরত্ব = 5 × t ≈ 15.2 m।

অন্যগুলো কেন নয়:
- **ক:** দূরত্ব = বেগ × সময়।
- **গ:** সময় = √(2h/g)।
- **ঘ:** এটা কোণে ছোড়ার পাল্লার মতো।

> অনুভূমিক ও উল্লম্ব গতি স্বাধীন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$45 m উঁচু খাড়া পাহাড় থেকে একটি পাথর 10 m/s বেগে অনুভূমিকভাবে ছোড়া হলো। পাথরটি পাহাড়ের পাদদেশ থেকে কত দূরে পড়বে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3 m"},{"key":"b","text":"30.3 m"},{"key":"c","text":"91.8 m"},{"key":"d","text":"10.2 m"}]$j$::jsonb, 'engine:AP1.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$45 m উঁচু খাড়া পাহাড় থেকে একটি পাথর 10 m/s বেগে অনুভূমিকভাবে ছোড়া হলো। পাথরটি পাহাড়ের পাদদেশ থেকে কত দূরে পড়বে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$পড়ার সময় t = √(2×45/9.8) ≈ 3.03 s।
দূরত্ব = 10 × t ≈ 30.3 m।

অন্যগুলো কেন নয়:
- **ক:** দূরত্ব = বেগ × সময়।
- **গ:** সময় = √(2h/g)।
- **ঘ:** এটা কোণে ছোড়ার পাল্লার মতো।

> অনুভূমিক ও উল্লম্ব গতি স্বাধীন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$45 m উঁচু খাড়া পাহাড় থেকে একটি পাথর 5 m/s বেগে অনুভূমিকভাবে ছোড়া হলো। পাথরটি পাহাড়ের পাদদেশ থেকে কত দূরে পড়বে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"15.2 m"},{"key":"b","text":"2.6 m"},{"key":"c","text":"45.9 m"},{"key":"d","text":"3 m"}]$j$::jsonb, 'engine:AP1.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$45 m উঁচু খাড়া পাহাড় থেকে একটি পাথর 5 m/s বেগে অনুভূমিকভাবে ছোড়া হলো। পাথরটি পাহাড়ের পাদদেশ থেকে কত দূরে পড়বে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$পড়ার সময় t = √(2×45/9.8) ≈ 3.03 s।
দূরত্ব = 5 × t ≈ 15.2 m।

অন্যগুলো কেন নয়:
- **খ:** এটা কোণে ছোড়ার পাল্লার মতো।
- **গ:** সময় = √(2h/g)।
- **ঘ:** দূরত্ব = বেগ × সময়।

> অনুভূমিক ও উল্লম্ব গতি স্বাধীন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$45 m উঁচু খাড়া পাহাড় থেকে একটি পাথর 10 m/s বেগে অনুভূমিকভাবে ছোড়া হলো। পাথরটি পাহাড়ের পাদদেশ থেকে কত দূরে পড়বে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"91.8 m"},{"key":"b","text":"30.3 m"},{"key":"c","text":"3 m"},{"key":"d","text":"10.2 m"}]$j$::jsonb, 'engine:AP1.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$45 m উঁচু খাড়া পাহাড় থেকে একটি পাথর 10 m/s বেগে অনুভূমিকভাবে ছোড়া হলো। পাথরটি পাহাড়ের পাদদেশ থেকে কত দূরে পড়বে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$পড়ার সময় t = √(2×45/9.8) ≈ 3.03 s।
দূরত্ব = 10 × t ≈ 30.3 m।

অন্যগুলো কেন নয়:
- **ক:** সময় = √(2h/g)।
- **গ:** দূরত্ব = বেগ × সময়।
- **ঘ:** এটা কোণে ছোড়ার পাল্লার মতো।

> অনুভূমিক ও উল্লম্ব গতি স্বাধীন।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.3.5.t003', pg_temp.tid('phy1', 3, 5), 'template', 4, 'admission', 'bn', $j${"kind":"template","id":"AP1.3.5.t003","topic":5,"level":4,"vars":{"u":{"set":[20,30,40]},"th":{"set":[30,45,60]},"t":{"set":[1,2]}},"variants":[{"stems":["একটি প্রাস {u} m/s বেগে অনুভূমিকের সাথে {th}° কোণে ছোড়া হলো। {t} s পর এর বেগের মান কত m/s? (g = 9.8 m/s²)"],"answer":"sqrt((u*cos(th))^2 + (u*sin(th) - 9.8*t)^2)","format":"r2","positive":true,"distractors":[{"expr":"u - 9.8*t","why":"অনুভূমিক উপাংশ অপরিবর্তিত থাকে।"},{"expr":"u*cos(th)","why":"এটা শুধু অনুভূমিক উপাংশ।"},{"expr":"sqrt((u*cos(th))^2 + (u*sin(th) + 9.8*t)^2)","why":"উপরের দিকে উপাংশ কমে।"}],"solution":["vₓ = {u}cos{th}° ≈ {=u*cos(th)|r2}; v_y = {u}sin{th}° − 9.8×{t} ≈ {=u*sin(th) - 9.8*t|r2}।","v ≈ {=sqrt((u*cos(th))^2 + (u*sin(th) - 9.8*t)^2)|r2} m/s।"],"unit":"m/s"}],"concept":["সর্বোচ্চ বিন্দুতে বেগ = u cosθ (শুধু অনুভূমিক)।"],"constraints":["u*sin(th) - 9.8*t > 0"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রাস 20 m/s বেগে অনুভূমিকের সাথে 30° কোণে ছোড়া হলো। 1 s পর এর বেগের মান কত m/s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"10.2 m/s"},{"key":"b","text":"17.32 m/s"},{"key":"c","text":"26.31 m/s"},{"key":"d","text":"34.64 m/s"}]$j$::jsonb, 'engine:AP1.3.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি প্রাস 20 m/s বেগে অনুভূমিকের সাথে 30° কোণে ছোড়া হলো। 1 s পর এর বেগের মান কত m/s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.3.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$vₓ = 20cos30° ≈ 17.32; v_y = 20sin30° − 9.8×1 ≈ 0.2।
v ≈ 17.32 m/s।

অন্যগুলো কেন নয়:
- **ক:** অনুভূমিক উপাংশ অপরিবর্তিত থাকে।
- **গ:** উপরের দিকে উপাংশ কমে।
- **ঘ:** A common slip value — recheck each step.

> সর্বোচ্চ বিন্দুতে বেগ = u cosθ (শুধু অনুভূমিক)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রাস 40 m/s বেগে অনুভূমিকের সাথে 30° কোণে ছোড়া হলো। 2 s পর এর বেগের মান কত m/s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"69.29 m/s"},{"key":"b","text":"52.61 m/s"},{"key":"c","text":"34.64 m/s"},{"key":"d","text":"20.4 m/s"}]$j$::jsonb, 'engine:AP1.3.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি প্রাস 40 m/s বেগে অনুভূমিকের সাথে 30° কোণে ছোড়া হলো। 2 s পর এর বেগের মান কত m/s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.3.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$vₓ = 40cos30° ≈ 34.64; v_y = 40sin30° − 9.8×2 ≈ 0.4।
v ≈ 34.64 m/s।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** উপরের দিকে উপাংশ কমে।
- **ঘ:** অনুভূমিক উপাংশ অপরিবর্তিত থাকে।

> সর্বোচ্চ বিন্দুতে বেগ = u cosθ (শুধু অনুভূমিক)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রাস 30 m/s বেগে অনুভূমিকের সাথে 60° কোণে ছোড়া হলো। 1 s পর এর বেগের মান কত m/s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"38.8 m/s"},{"key":"b","text":"22.06 m/s"},{"key":"c","text":"15 m/s"},{"key":"d","text":"20.2 m/s"}]$j$::jsonb, 'engine:AP1.3.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি প্রাস 30 m/s বেগে অনুভূমিকের সাথে 60° কোণে ছোড়া হলো। 1 s পর এর বেগের মান কত m/s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.3.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$vₓ = 30cos60° ≈ 15; v_y = 30sin60° − 9.8×1 ≈ 16.18।
v ≈ 22.06 m/s।

অন্যগুলো কেন নয়:
- **ক:** উপরের দিকে উপাংশ কমে।
- **গ:** এটা শুধু অনুভূমিক উপাংশ।
- **ঘ:** অনুভূমিক উপাংশ অপরিবর্তিত থাকে।

> সর্বোচ্চ বিন্দুতে বেগ = u cosθ (শুধু অনুভূমিক)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রাস 40 m/s বেগে অনুভূমিকের সাথে 60° কোণে ছোড়া হলো। 1 s পর এর বেগের মান কত m/s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"20 m/s"},{"key":"b","text":"31.89 m/s"},{"key":"c","text":"30.2 m/s"},{"key":"d","text":"48.73 m/s"}]$j$::jsonb, 'engine:AP1.3.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি প্রাস 40 m/s বেগে অনুভূমিকের সাথে 60° কোণে ছোড়া হলো। 1 s পর এর বেগের মান কত m/s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.3.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$vₓ = 40cos60° ≈ 20; v_y = 40sin60° − 9.8×1 ≈ 24.84।
v ≈ 31.89 m/s।

অন্যগুলো কেন নয়:
- **ক:** এটা শুধু অনুভূমিক উপাংশ।
- **গ:** অনুভূমিক উপাংশ অপরিবর্তিত থাকে।
- **ঘ:** উপরের দিকে উপাংশ কমে।

> সর্বোচ্চ বিন্দুতে বেগ = u cosθ (শুধু অনুভূমিক)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রাস 40 m/s বেগে অনুভূমিকের সাথে 30° কোণে ছোড়া হলো। 2 s পর এর বেগের মান কত m/s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"20.4 m/s"},{"key":"b","text":"34.64 m/s"},{"key":"c","text":"52.61 m/s"},{"key":"d","text":"69.29 m/s"}]$j$::jsonb, 'engine:AP1.3.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি প্রাস 40 m/s বেগে অনুভূমিকের সাথে 30° কোণে ছোড়া হলো। 2 s পর এর বেগের মান কত m/s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.3.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$vₓ = 40cos30° ≈ 34.64; v_y = 40sin30° − 9.8×2 ≈ 0.4।
v ≈ 34.64 m/s।

অন্যগুলো কেন নয়:
- **ক:** অনুভূমিক উপাংশ অপরিবর্তিত থাকে।
- **গ:** উপরের দিকে উপাংশ কমে।
- **ঘ:** A common slip value — recheck each step.

> সর্বোচ্চ বিন্দুতে বেগ = u cosθ (শুধু অনুভূমিক)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রাস 30 m/s বেগে অনুভূমিকের সাথে 30° কোণে ছোড়া হলো। 1 s পর এর বেগের মান কত m/s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"20.2 m/s"},{"key":"b","text":"35.92 m/s"},{"key":"c","text":"26.5 m/s"},{"key":"d","text":"25.98 m/s"}]$j$::jsonb, 'engine:AP1.3.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি প্রাস 30 m/s বেগে অনুভূমিকের সাথে 30° কোণে ছোড়া হলো। 1 s পর এর বেগের মান কত m/s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.3.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$vₓ = 30cos30° ≈ 25.98; v_y = 30sin30° − 9.8×1 ≈ 5.2।
v ≈ 26.5 m/s।

অন্যগুলো কেন নয়:
- **ক:** অনুভূমিক উপাংশ অপরিবর্তিত থাকে।
- **খ:** উপরের দিকে উপাংশ কমে।
- **ঘ:** এটা শুধু অনুভূমিক উপাংশ।

> সর্বোচ্চ বিন্দুতে বেগ = u cosθ (শুধু অনুভূমিক)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রাস 20 m/s বেগে অনুভূমিকের সাথে 60° কোণে ছোড়া হলো। 1 s পর এর বেগের মান কত m/s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"28.91 m/s"},{"key":"b","text":"12.51 m/s"},{"key":"c","text":"10.2 m/s"},{"key":"d","text":"10 m/s"}]$j$::jsonb, 'engine:AP1.3.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি প্রাস 20 m/s বেগে অনুভূমিকের সাথে 60° কোণে ছোড়া হলো। 1 s পর এর বেগের মান কত m/s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.3.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$vₓ = 20cos60° ≈ 10; v_y = 20sin60° − 9.8×1 ≈ 7.52।
v ≈ 12.51 m/s।

অন্যগুলো কেন নয়:
- **ক:** উপরের দিকে উপাংশ কমে।
- **গ:** অনুভূমিক উপাংশ অপরিবর্তিত থাকে।
- **ঘ:** এটা শুধু অনুভূমিক উপাংশ।

> সর্বোচ্চ বিন্দুতে বেগ = u cosθ (শুধু অনুভূমিক)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রাস 20 m/s বেগে অনুভূমিকের সাথে 45° কোণে ছোড়া হলো। 1 s পর এর বেগের মান কত m/s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"14.79 m/s"},{"key":"b","text":"10.2 m/s"},{"key":"c","text":"27.81 m/s"},{"key":"d","text":"14.14 m/s"}]$j$::jsonb, 'engine:AP1.3.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি প্রাস 20 m/s বেগে অনুভূমিকের সাথে 45° কোণে ছোড়া হলো। 1 s পর এর বেগের মান কত m/s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.3.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$vₓ = 20cos45° ≈ 14.14; v_y = 20sin45° − 9.8×1 ≈ 4.34।
v ≈ 14.79 m/s।

অন্যগুলো কেন নয়:
- **খ:** অনুভূমিক উপাংশ অপরিবর্তিত থাকে।
- **গ:** উপরের দিকে উপাংশ কমে।
- **ঘ:** এটা শুধু অনুভূমিক উপাংশ।

> সর্বোচ্চ বিন্দুতে বেগ = u cosθ (শুধু অনুভূমিক)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রাস 40 m/s বেগে অনুভূমিকের সাথে 60° কোণে ছোড়া হলো। 1 s পর এর বেগের মান কত m/s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"30.2 m/s"},{"key":"b","text":"31.89 m/s"},{"key":"c","text":"48.73 m/s"},{"key":"d","text":"20 m/s"}]$j$::jsonb, 'engine:AP1.3.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি প্রাস 40 m/s বেগে অনুভূমিকের সাথে 60° কোণে ছোড়া হলো। 1 s পর এর বেগের মান কত m/s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.3.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$vₓ = 40cos60° ≈ 20; v_y = 40sin60° − 9.8×1 ≈ 24.84।
v ≈ 31.89 m/s।

অন্যগুলো কেন নয়:
- **ক:** অনুভূমিক উপাংশ অপরিবর্তিত থাকে।
- **গ:** উপরের দিকে উপাংশ কমে।
- **ঘ:** এটা শুধু অনুভূমিক উপাংশ।

> সর্বোচ্চ বিন্দুতে বেগ = u cosθ (শুধু অনুভূমিক)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রাস 20 m/s বেগে অনুভূমিকের সাথে 60° কোণে ছোড়া হলো। 1 s পর এর বেগের মান কত m/s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"10 m/s"},{"key":"b","text":"12.51 m/s"},{"key":"c","text":"28.91 m/s"},{"key":"d","text":"10.2 m/s"}]$j$::jsonb, 'engine:AP1.3.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি প্রাস 20 m/s বেগে অনুভূমিকের সাথে 60° কোণে ছোড়া হলো। 1 s পর এর বেগের মান কত m/s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.3.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$vₓ = 20cos60° ≈ 10; v_y = 20sin60° − 9.8×1 ≈ 7.52।
v ≈ 12.51 m/s।

অন্যগুলো কেন নয়:
- **ক:** এটা শুধু অনুভূমিক উপাংশ।
- **গ:** উপরের দিকে উপাংশ কমে।
- **ঘ:** অনুভূমিক উপাংশ অপরিবর্তিত থাকে।

> সর্বোচ্চ বিন্দুতে বেগ = u cosθ (শুধু অনুভূমিক)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.3.6.t001', pg_temp.tid('phy1', 3, 6), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.3.6.t001","topic":6,"level":3,"vars":{"N":{"set":[60,120,300]},"r":{"set":[0.1,0.2,0.5]}},"variants":[{"stems":["একটি পাখার ব্লেডের প্রান্ত অক্ষ থেকে {r} m দূরে; পাখা মিনিটে {N} বার ঘোরে। প্রান্তের কেন্দ্রমুখী ত্বরণ কত m/s²?"],"answer":"(2*pi*N/60)^2*r","format":"r2","positive":true,"distractors":[{"expr":"(2*pi*N)^2*r","why":"মিনিটকে সেকেন্ডে আনতে ÷60।"},{"expr":"2*pi*N/60*r","why":"এটা রৈখিক বেগ।"},{"expr":"(pi*N/60)^2*r","why":"ω = 2πN/60।"}],"solution":["ω = 2π×{N}/60 ≈ {=2*pi*N/60|r2} rad/s।","a = ω²r ≈ {=(2*pi*N/60)^2*r|r2} m/s²।"],"unit":"m/s²"}],"concept":["সমদ্রুতির বৃত্তাকার গতিতেও ত্বরণ আছে — দিক বদলায় বলে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাখার ব্লেডের প্রান্ত অক্ষ থেকে 0.1 m দূরে; পাখা মিনিটে 60 বার ঘোরে। প্রান্তের কেন্দ্রমুখী ত্বরণ কত m/s²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.63 m/s²"},{"key":"b","text":"14212.23 m/s²"},{"key":"c","text":"3.95 m/s²"},{"key":"d","text":"0.99 m/s²"}]$j$::jsonb, 'engine:AP1.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 6) and not exists (select 1 from questions x where x.body = $j$একটি পাখার ব্লেডের প্রান্ত অক্ষ থেকে 0.1 m দূরে; পাখা মিনিটে 60 বার ঘোরে। প্রান্তের কেন্দ্রমুখী ত্বরণ কত m/s²?$j$ and x.source_note = 'engine:AP1.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ω = 2π×60/60 ≈ 6.28 rad/s।
a = ω²r ≈ 3.95 m/s²।

অন্যগুলো কেন নয়:
- **ক:** এটা রৈখিক বেগ।
- **খ:** মিনিটকে সেকেন্ডে আনতে ÷60।
- **ঘ:** ω = 2πN/60।

> সমদ্রুতির বৃত্তাকার গতিতেও ত্বরণ আছে — দিক বদলায় বলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাখার ব্লেডের প্রান্ত অক্ষ থেকে 0.1 m দূরে; পাখা মিনিটে 120 বার ঘোরে। প্রান্তের কেন্দ্রমুখী ত্বরণ কত m/s²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.95 m/s²"},{"key":"b","text":"56848.92 m/s²"},{"key":"c","text":"1.26 m/s²"},{"key":"d","text":"15.79 m/s²"}]$j$::jsonb, 'engine:AP1.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 6) and not exists (select 1 from questions x where x.body = $j$একটি পাখার ব্লেডের প্রান্ত অক্ষ থেকে 0.1 m দূরে; পাখা মিনিটে 120 বার ঘোরে। প্রান্তের কেন্দ্রমুখী ত্বরণ কত m/s²?$j$ and x.source_note = 'engine:AP1.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ω = 2π×120/60 ≈ 12.57 rad/s।
a = ω²r ≈ 15.79 m/s²।

অন্যগুলো কেন নয়:
- **ক:** ω = 2πN/60।
- **খ:** মিনিটকে সেকেন্ডে আনতে ÷60।
- **গ:** এটা রৈখিক বেগ।

> সমদ্রুতির বৃত্তাকার গতিতেও ত্বরণ আছে — দিক বদলায় বলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাখার ব্লেডের প্রান্ত অক্ষ থেকে 0.5 m দূরে; পাখা মিনিটে 120 বার ঘোরে। প্রান্তের কেন্দ্রমুখী ত্বরণ কত m/s²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"284244.61 m/s²"},{"key":"b","text":"78.96 m/s²"},{"key":"c","text":"19.74 m/s²"},{"key":"d","text":"6.28 m/s²"}]$j$::jsonb, 'engine:AP1.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 6) and not exists (select 1 from questions x where x.body = $j$একটি পাখার ব্লেডের প্রান্ত অক্ষ থেকে 0.5 m দূরে; পাখা মিনিটে 120 বার ঘোরে। প্রান্তের কেন্দ্রমুখী ত্বরণ কত m/s²?$j$ and x.source_note = 'engine:AP1.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ω = 2π×120/60 ≈ 12.57 rad/s।
a = ω²r ≈ 78.96 m/s²।

অন্যগুলো কেন নয়:
- **ক:** মিনিটকে সেকেন্ডে আনতে ÷60।
- **গ:** ω = 2πN/60।
- **ঘ:** এটা রৈখিক বেগ।

> সমদ্রুতির বৃত্তাকার গতিতেও ত্বরণ আছে — দিক বদলায় বলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাখার ব্লেডের প্রান্ত অক্ষ থেকে 0.1 m দূরে; পাখা মিনিটে 300 বার ঘোরে। প্রান্তের কেন্দ্রমুখী ত্বরণ কত m/s²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"355305.76 m/s²"},{"key":"b","text":"24.67 m/s²"},{"key":"c","text":"98.7 m/s²"},{"key":"d","text":"3.14 m/s²"}]$j$::jsonb, 'engine:AP1.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 6) and not exists (select 1 from questions x where x.body = $j$একটি পাখার ব্লেডের প্রান্ত অক্ষ থেকে 0.1 m দূরে; পাখা মিনিটে 300 বার ঘোরে। প্রান্তের কেন্দ্রমুখী ত্বরণ কত m/s²?$j$ and x.source_note = 'engine:AP1.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ω = 2π×300/60 ≈ 31.42 rad/s।
a = ω²r ≈ 98.7 m/s²।

অন্যগুলো কেন নয়:
- **ক:** মিনিটকে সেকেন্ডে আনতে ÷60।
- **খ:** ω = 2πN/60।
- **ঘ:** এটা রৈখিক বেগ।

> সমদ্রুতির বৃত্তাকার গতিতেও ত্বরণ আছে — দিক বদলায় বলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাখার ব্লেডের প্রান্ত অক্ষ থেকে 0.1 m দূরে; পাখা মিনিটে 300 বার ঘোরে। প্রান্তের কেন্দ্রমুখী ত্বরণ কত m/s²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"98.7 m/s²"},{"key":"b","text":"24.67 m/s²"},{"key":"c","text":"355305.76 m/s²"},{"key":"d","text":"3.14 m/s²"}]$j$::jsonb, 'engine:AP1.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 6) and not exists (select 1 from questions x where x.body = $j$একটি পাখার ব্লেডের প্রান্ত অক্ষ থেকে 0.1 m দূরে; পাখা মিনিটে 300 বার ঘোরে। প্রান্তের কেন্দ্রমুখী ত্বরণ কত m/s²?$j$ and x.source_note = 'engine:AP1.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ω = 2π×300/60 ≈ 31.42 rad/s।
a = ω²r ≈ 98.7 m/s²।

অন্যগুলো কেন নয়:
- **খ:** ω = 2πN/60।
- **গ:** মিনিটকে সেকেন্ডে আনতে ÷60।
- **ঘ:** এটা রৈখিক বেগ।

> সমদ্রুতির বৃত্তাকার গতিতেও ত্বরণ আছে — দিক বদলায় বলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাখার ব্লেডের প্রান্ত অক্ষ থেকে 0.1 m দূরে; পাখা মিনিটে 300 বার ঘোরে। প্রান্তের কেন্দ্রমুখী ত্বরণ কত m/s²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"24.67 m/s²"},{"key":"b","text":"355305.76 m/s²"},{"key":"c","text":"98.7 m/s²"},{"key":"d","text":"3.14 m/s²"}]$j$::jsonb, 'engine:AP1.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 6) and not exists (select 1 from questions x where x.body = $j$একটি পাখার ব্লেডের প্রান্ত অক্ষ থেকে 0.1 m দূরে; পাখা মিনিটে 300 বার ঘোরে। প্রান্তের কেন্দ্রমুখী ত্বরণ কত m/s²?$j$ and x.source_note = 'engine:AP1.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ω = 2π×300/60 ≈ 31.42 rad/s।
a = ω²r ≈ 98.7 m/s²।

অন্যগুলো কেন নয়:
- **ক:** ω = 2πN/60।
- **খ:** মিনিটকে সেকেন্ডে আনতে ÷60।
- **ঘ:** এটা রৈখিক বেগ।

> সমদ্রুতির বৃত্তাকার গতিতেও ত্বরণ আছে — দিক বদলায় বলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাখার ব্লেডের প্রান্ত অক্ষ থেকে 0.2 m দূরে; পাখা মিনিটে 120 বার ঘোরে। প্রান্তের কেন্দ্রমুখী ত্বরণ কত m/s²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.51 m/s²"},{"key":"b","text":"113697.84 m/s²"},{"key":"c","text":"7.9 m/s²"},{"key":"d","text":"31.58 m/s²"}]$j$::jsonb, 'engine:AP1.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 6) and not exists (select 1 from questions x where x.body = $j$একটি পাখার ব্লেডের প্রান্ত অক্ষ থেকে 0.2 m দূরে; পাখা মিনিটে 120 বার ঘোরে। প্রান্তের কেন্দ্রমুখী ত্বরণ কত m/s²?$j$ and x.source_note = 'engine:AP1.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ω = 2π×120/60 ≈ 12.57 rad/s।
a = ω²r ≈ 31.58 m/s²।

অন্যগুলো কেন নয়:
- **ক:** এটা রৈখিক বেগ।
- **খ:** মিনিটকে সেকেন্ডে আনতে ÷60।
- **গ:** ω = 2πN/60।

> সমদ্রুতির বৃত্তাকার গতিতেও ত্বরণ আছে — দিক বদলায় বলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাখার ব্লেডের প্রান্ত অক্ষ থেকে 0.1 m দূরে; পাখা মিনিটে 300 বার ঘোরে। প্রান্তের কেন্দ্রমুখী ত্বরণ কত m/s²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"98.7 m/s²"},{"key":"b","text":"3.14 m/s²"},{"key":"c","text":"24.67 m/s²"},{"key":"d","text":"355305.76 m/s²"}]$j$::jsonb, 'engine:AP1.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 6) and not exists (select 1 from questions x where x.body = $j$একটি পাখার ব্লেডের প্রান্ত অক্ষ থেকে 0.1 m দূরে; পাখা মিনিটে 300 বার ঘোরে। প্রান্তের কেন্দ্রমুখী ত্বরণ কত m/s²?$j$ and x.source_note = 'engine:AP1.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ω = 2π×300/60 ≈ 31.42 rad/s।
a = ω²r ≈ 98.7 m/s²।

অন্যগুলো কেন নয়:
- **খ:** এটা রৈখিক বেগ।
- **গ:** ω = 2πN/60।
- **ঘ:** মিনিটকে সেকেন্ডে আনতে ÷60।

> সমদ্রুতির বৃত্তাকার গতিতেও ত্বরণ আছে — দিক বদলায় বলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাখার ব্লেডের প্রান্ত অক্ষ থেকে 0.5 m দূরে; পাখা মিনিটে 60 বার ঘোরে। প্রান্তের কেন্দ্রমুখী ত্বরণ কত m/s²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"71061.15 m/s²"},{"key":"b","text":"4.93 m/s²"},{"key":"c","text":"19.74 m/s²"},{"key":"d","text":"3.14 m/s²"}]$j$::jsonb, 'engine:AP1.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 6) and not exists (select 1 from questions x where x.body = $j$একটি পাখার ব্লেডের প্রান্ত অক্ষ থেকে 0.5 m দূরে; পাখা মিনিটে 60 বার ঘোরে। প্রান্তের কেন্দ্রমুখী ত্বরণ কত m/s²?$j$ and x.source_note = 'engine:AP1.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ω = 2π×60/60 ≈ 6.28 rad/s।
a = ω²r ≈ 19.74 m/s²।

অন্যগুলো কেন নয়:
- **ক:** মিনিটকে সেকেন্ডে আনতে ÷60।
- **খ:** ω = 2πN/60।
- **ঘ:** এটা রৈখিক বেগ।

> সমদ্রুতির বৃত্তাকার গতিতেও ত্বরণ আছে — দিক বদলায় বলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাখার ব্লেডের প্রান্ত অক্ষ থেকে 0.5 m দূরে; পাখা মিনিটে 120 বার ঘোরে। প্রান্তের কেন্দ্রমুখী ত্বরণ কত m/s²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"19.74 m/s²"},{"key":"b","text":"284244.61 m/s²"},{"key":"c","text":"78.96 m/s²"},{"key":"d","text":"6.28 m/s²"}]$j$::jsonb, 'engine:AP1.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 6) and not exists (select 1 from questions x where x.body = $j$একটি পাখার ব্লেডের প্রান্ত অক্ষ থেকে 0.5 m দূরে; পাখা মিনিটে 120 বার ঘোরে। প্রান্তের কেন্দ্রমুখী ত্বরণ কত m/s²?$j$ and x.source_note = 'engine:AP1.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ω = 2π×120/60 ≈ 12.57 rad/s।
a = ω²r ≈ 78.96 m/s²।

অন্যগুলো কেন নয়:
- **ক:** ω = 2πN/60।
- **খ:** মিনিটকে সেকেন্ডে আনতে ÷60।
- **ঘ:** এটা রৈখিক বেগ।

> সমদ্রুতির বৃত্তাকার গতিতেও ত্বরণ আছে — দিক বদলায় বলে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.3.4.t001', pg_temp.tid('phy1', 3, 4), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.3.4.t001","topic":4,"level":3,"vars":{"a":{"set":[2,3,4]},"t1":{"set":[5,10]},"t2":{"set":[4,6,8]}},"variants":[{"stems":["একটি গাড়ি স্থির অবস্থা থেকে {a} m/s² সমত্বরণে {t1} s চলল, তারপর সমমন্দনে আরও {t2} s চলে থেমে গেল। মোট অতিক্রান্ত দূরত্ব কত m?"],"answer":"a*t1*(t1 + t2)/2","format":"r1","positive":true,"distractors":[{"expr":"a*t1*t1/2","why":"মন্দনের অংশও যোগ করো।"},{"expr":"a*t1*(t1 + t2)","why":"v–t লেখচিত্র ত্রিভুজ — ½ লাগবে।"},{"expr":"a*(t1 + t2)^2/2","why":"পুরো সময় সমত্বরণ নয়।"}],"solution":["সর্বোচ্চ বেগ v = {a}×{t1} = {=a*t1|int} m/s।","v–t লেখচিত্রের ক্ষেত্রফল = ½ × {=t1+t2|int} × {=a*t1|int} = {=a*t1*(t1 + t2)/2|r1} m।"],"unit":"m"}],"concept":["v–t লেখচিত্রের নিচের ক্ষেত্রফল = সরণ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি স্থির অবস্থা থেকে 2 m/s² সমত্বরণে 10 s চলল, তারপর সমমন্দনে আরও 4 s চলে থেমে গেল। মোট অতিক্রান্ত দূরত্ব কত m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"100 m"},{"key":"b","text":"140 m"},{"key":"c","text":"280 m"},{"key":"d","text":"196 m"}]$j$::jsonb, 'engine:AP1.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 4) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি স্থির অবস্থা থেকে 2 m/s² সমত্বরণে 10 s চলল, তারপর সমমন্দনে আরও 4 s চলে থেমে গেল। মোট অতিক্রান্ত দূরত্ব কত m?$j$ and x.source_note = 'engine:AP1.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সর্বোচ্চ বেগ v = 2×10 = 20 m/s।
v–t লেখচিত্রের ক্ষেত্রফল = ½ × 14 × 20 = 140 m।

অন্যগুলো কেন নয়:
- **ক:** মন্দনের অংশও যোগ করো।
- **গ:** v–t লেখচিত্র ত্রিভুজ — ½ লাগবে।
- **ঘ:** পুরো সময় সমত্বরণ নয়।

> v–t লেখচিত্রের নিচের ক্ষেত্রফল = সরণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি স্থির অবস্থা থেকে 4 m/s² সমত্বরণে 5 s চলল, তারপর সমমন্দনে আরও 8 s চলে থেমে গেল। মোট অতিক্রান্ত দূরত্ব কত m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"130 m"},{"key":"b","text":"50 m"},{"key":"c","text":"260 m"},{"key":"d","text":"338 m"}]$j$::jsonb, 'engine:AP1.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 4) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি স্থির অবস্থা থেকে 4 m/s² সমত্বরণে 5 s চলল, তারপর সমমন্দনে আরও 8 s চলে থেমে গেল। মোট অতিক্রান্ত দূরত্ব কত m?$j$ and x.source_note = 'engine:AP1.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সর্বোচ্চ বেগ v = 4×5 = 20 m/s।
v–t লেখচিত্রের ক্ষেত্রফল = ½ × 13 × 20 = 130 m।

অন্যগুলো কেন নয়:
- **খ:** মন্দনের অংশও যোগ করো।
- **গ:** v–t লেখচিত্র ত্রিভুজ — ½ লাগবে।
- **ঘ:** পুরো সময় সমত্বরণ নয়।

> v–t লেখচিত্রের নিচের ক্ষেত্রফল = সরণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি স্থির অবস্থা থেকে 3 m/s² সমত্বরণে 10 s চলল, তারপর সমমন্দনে আরও 4 s চলে থেমে গেল। মোট অতিক্রান্ত দূরত্ব কত m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"210 m"},{"key":"b","text":"294 m"},{"key":"c","text":"420 m"},{"key":"d","text":"150 m"}]$j$::jsonb, 'engine:AP1.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 4) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি স্থির অবস্থা থেকে 3 m/s² সমত্বরণে 10 s চলল, তারপর সমমন্দনে আরও 4 s চলে থেমে গেল। মোট অতিক্রান্ত দূরত্ব কত m?$j$ and x.source_note = 'engine:AP1.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সর্বোচ্চ বেগ v = 3×10 = 30 m/s।
v–t লেখচিত্রের ক্ষেত্রফল = ½ × 14 × 30 = 210 m।

অন্যগুলো কেন নয়:
- **খ:** পুরো সময় সমত্বরণ নয়।
- **গ:** v–t লেখচিত্র ত্রিভুজ — ½ লাগবে।
- **ঘ:** মন্দনের অংশও যোগ করো।

> v–t লেখচিত্রের নিচের ক্ষেত্রফল = সরণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি স্থির অবস্থা থেকে 4 m/s² সমত্বরণে 5 s চলল, তারপর সমমন্দনে আরও 4 s চলে থেমে গেল। মোট অতিক্রান্ত দূরত্ব কত m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"180 m"},{"key":"b","text":"162 m"},{"key":"c","text":"50 m"},{"key":"d","text":"90 m"}]$j$::jsonb, 'engine:AP1.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 4) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি স্থির অবস্থা থেকে 4 m/s² সমত্বরণে 5 s চলল, তারপর সমমন্দনে আরও 4 s চলে থেমে গেল। মোট অতিক্রান্ত দূরত্ব কত m?$j$ and x.source_note = 'engine:AP1.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সর্বোচ্চ বেগ v = 4×5 = 20 m/s।
v–t লেখচিত্রের ক্ষেত্রফল = ½ × 9 × 20 = 90 m।

অন্যগুলো কেন নয়:
- **ক:** v–t লেখচিত্র ত্রিভুজ — ½ লাগবে।
- **খ:** পুরো সময় সমত্বরণ নয়।
- **গ:** মন্দনের অংশও যোগ করো।

> v–t লেখচিত্রের নিচের ক্ষেত্রফল = সরণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি স্থির অবস্থা থেকে 3 m/s² সমত্বরণে 5 s চলল, তারপর সমমন্দনে আরও 8 s চলে থেমে গেল। মোট অতিক্রান্ত দূরত্ব কত m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"253.5 m"},{"key":"b","text":"37.5 m"},{"key":"c","text":"97.5 m"},{"key":"d","text":"195 m"}]$j$::jsonb, 'engine:AP1.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 4) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি স্থির অবস্থা থেকে 3 m/s² সমত্বরণে 5 s চলল, তারপর সমমন্দনে আরও 8 s চলে থেমে গেল। মোট অতিক্রান্ত দূরত্ব কত m?$j$ and x.source_note = 'engine:AP1.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সর্বোচ্চ বেগ v = 3×5 = 15 m/s।
v–t লেখচিত্রের ক্ষেত্রফল = ½ × 13 × 15 = 97.5 m।

অন্যগুলো কেন নয়:
- **ক:** পুরো সময় সমত্বরণ নয়।
- **খ:** মন্দনের অংশও যোগ করো।
- **ঘ:** v–t লেখচিত্র ত্রিভুজ — ½ লাগবে।

> v–t লেখচিত্রের নিচের ক্ষেত্রফল = সরণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি স্থির অবস্থা থেকে 4 m/s² সমত্বরণে 5 s চলল, তারপর সমমন্দনে আরও 4 s চলে থেমে গেল। মোট অতিক্রান্ত দূরত্ব কত m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"90 m"},{"key":"b","text":"180 m"},{"key":"c","text":"50 m"},{"key":"d","text":"162 m"}]$j$::jsonb, 'engine:AP1.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 4) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি স্থির অবস্থা থেকে 4 m/s² সমত্বরণে 5 s চলল, তারপর সমমন্দনে আরও 4 s চলে থেমে গেল। মোট অতিক্রান্ত দূরত্ব কত m?$j$ and x.source_note = 'engine:AP1.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সর্বোচ্চ বেগ v = 4×5 = 20 m/s।
v–t লেখচিত্রের ক্ষেত্রফল = ½ × 9 × 20 = 90 m।

অন্যগুলো কেন নয়:
- **খ:** v–t লেখচিত্র ত্রিভুজ — ½ লাগবে।
- **গ:** মন্দনের অংশও যোগ করো।
- **ঘ:** পুরো সময় সমত্বরণ নয়।

> v–t লেখচিত্রের নিচের ক্ষেত্রফল = সরণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি স্থির অবস্থা থেকে 4 m/s² সমত্বরণে 10 s চলল, তারপর সমমন্দনে আরও 8 s চলে থেমে গেল। মোট অতিক্রান্ত দূরত্ব কত m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"720 m"},{"key":"b","text":"200 m"},{"key":"c","text":"360 m"},{"key":"d","text":"648 m"}]$j$::jsonb, 'engine:AP1.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 4) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি স্থির অবস্থা থেকে 4 m/s² সমত্বরণে 10 s চলল, তারপর সমমন্দনে আরও 8 s চলে থেমে গেল। মোট অতিক্রান্ত দূরত্ব কত m?$j$ and x.source_note = 'engine:AP1.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সর্বোচ্চ বেগ v = 4×10 = 40 m/s।
v–t লেখচিত্রের ক্ষেত্রফল = ½ × 18 × 40 = 360 m।

অন্যগুলো কেন নয়:
- **ক:** v–t লেখচিত্র ত্রিভুজ — ½ লাগবে।
- **খ:** মন্দনের অংশও যোগ করো।
- **ঘ:** পুরো সময় সমত্বরণ নয়।

> v–t লেখচিত্রের নিচের ক্ষেত্রফল = সরণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি স্থির অবস্থা থেকে 2 m/s² সমত্বরণে 5 s চলল, তারপর সমমন্দনে আরও 8 s চলে থেমে গেল। মোট অতিক্রান্ত দূরত্ব কত m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"25 m"},{"key":"b","text":"169 m"},{"key":"c","text":"130 m"},{"key":"d","text":"65 m"}]$j$::jsonb, 'engine:AP1.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 4) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি স্থির অবস্থা থেকে 2 m/s² সমত্বরণে 5 s চলল, তারপর সমমন্দনে আরও 8 s চলে থেমে গেল। মোট অতিক্রান্ত দূরত্ব কত m?$j$ and x.source_note = 'engine:AP1.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সর্বোচ্চ বেগ v = 2×5 = 10 m/s।
v–t লেখচিত্রের ক্ষেত্রফল = ½ × 13 × 10 = 65 m।

অন্যগুলো কেন নয়:
- **ক:** মন্দনের অংশও যোগ করো।
- **খ:** পুরো সময় সমত্বরণ নয়।
- **গ:** v–t লেখচিত্র ত্রিভুজ — ½ লাগবে।

> v–t লেখচিত্রের নিচের ক্ষেত্রফল = সরণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি স্থির অবস্থা থেকে 3 m/s² সমত্বরণে 5 s চলল, তারপর সমমন্দনে আরও 4 s চলে থেমে গেল। মোট অতিক্রান্ত দূরত্ব কত m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"67.5 m"},{"key":"b","text":"121.5 m"},{"key":"c","text":"37.5 m"},{"key":"d","text":"135 m"}]$j$::jsonb, 'engine:AP1.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 4) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি স্থির অবস্থা থেকে 3 m/s² সমত্বরণে 5 s চলল, তারপর সমমন্দনে আরও 4 s চলে থেমে গেল। মোট অতিক্রান্ত দূরত্ব কত m?$j$ and x.source_note = 'engine:AP1.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সর্বোচ্চ বেগ v = 3×5 = 15 m/s।
v–t লেখচিত্রের ক্ষেত্রফল = ½ × 9 × 15 = 67.5 m।

অন্যগুলো কেন নয়:
- **খ:** পুরো সময় সমত্বরণ নয়।
- **গ:** মন্দনের অংশও যোগ করো।
- **ঘ:** v–t লেখচিত্র ত্রিভুজ — ½ লাগবে।

> v–t লেখচিত্রের নিচের ক্ষেত্রফল = সরণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি স্থির অবস্থা থেকে 3 m/s² সমত্বরণে 10 s চলল, তারপর সমমন্দনে আরও 6 s চলে থেমে গেল। মোট অতিক্রান্ত দূরত্ব কত m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"150 m"},{"key":"b","text":"384 m"},{"key":"c","text":"480 m"},{"key":"d","text":"240 m"}]$j$::jsonb, 'engine:AP1.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 4) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি স্থির অবস্থা থেকে 3 m/s² সমত্বরণে 10 s চলল, তারপর সমমন্দনে আরও 6 s চলে থেমে গেল। মোট অতিক্রান্ত দূরত্ব কত m?$j$ and x.source_note = 'engine:AP1.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সর্বোচ্চ বেগ v = 3×10 = 30 m/s।
v–t লেখচিত্রের ক্ষেত্রফল = ½ × 16 × 30 = 240 m।

অন্যগুলো কেন নয়:
- **ক:** মন্দনের অংশও যোগ করো।
- **খ:** পুরো সময় সমত্বরণ নয়।
- **গ:** v–t লেখচিত্র ত্রিভুজ — ½ লাগবে।

> v–t লেখচিত্রের নিচের ক্ষেত্রফল = সরণ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.3.2.t002', pg_temp.tid('phy1', 3, 2), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.3.2.t002","topic":2,"level":3,"vars":{"u":{"set":[15,20,25]},"tr":{"set":[0.5,0.8,1]},"a":{"set":[5,6,8]}},"variants":[{"stems":["{u} m/s বেগের একটি গাড়ির চালক সামনে বাধা দেখে {tr} s পর ব্রেক চাপলেন; ব্রেকে মন্দন {a} m/s²। দেখার মুহূর্ত থেকে গাড়িটি কত m গিয়ে থামবে?"],"answer":"u*tr + u*u/(2*a)","format":"r1","positive":true,"distractors":[{"expr":"u*u/(2*a)","why":"প্রতিক্রিয়া সময়ের দূরত্বও যোগ করো।"},{"expr":"u*tr + u*u/a","why":"v² = 2as → s = u²/2a।"},{"expr":"u*tr","why":"ব্রেকের পরের দূরত্ব বাদ পড়েছে।"}],"solution":["প্রতিক্রিয়া কালে: {u}×{tr} = {=u*tr|r1} m; ব্রেকে: {u}²/(2×{a}) = {=u*u/(2*a)|r1} m।","মোট ≈ {=u*tr + u*u/(2*a)|r1} m।"],"unit":"m"}],"concept":["বেগ দ্বিগুণ হলে ব্রেকিং দূরত্ব চারগুণ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$25 m/s বেগের একটি গাড়ির চালক সামনে বাধা দেখে 0.5 s পর ব্রেক চাপলেন; ব্রেকে মন্দন 6 m/s²। দেখার মুহূর্ত থেকে গাড়িটি কত m গিয়ে থামবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"12.5 m"},{"key":"b","text":"116.7 m"},{"key":"c","text":"52.1 m"},{"key":"d","text":"64.6 m"}]$j$::jsonb, 'engine:AP1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$25 m/s বেগের একটি গাড়ির চালক সামনে বাধা দেখে 0.5 s পর ব্রেক চাপলেন; ব্রেকে মন্দন 6 m/s²। দেখার মুহূর্ত থেকে গাড়িটি কত m গিয়ে থামবে?$j$ and x.source_note = 'engine:AP1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$প্রতিক্রিয়া কালে: 25×0.5 = 12.5 m; ব্রেকে: 25²/(2×6) = 52.1 m।
মোট ≈ 64.6 m।

অন্যগুলো কেন নয়:
- **ক:** ব্রেকের পরের দূরত্ব বাদ পড়েছে।
- **খ:** v² = 2as → s = u²/2a।
- **গ:** প্রতিক্রিয়া সময়ের দূরত্বও যোগ করো।

> বেগ দ্বিগুণ হলে ব্রেকিং দূরত্ব চারগুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 m/s বেগের একটি গাড়ির চালক সামনে বাধা দেখে 0.5 s পর ব্রেক চাপলেন; ব্রেকে মন্দন 8 m/s²। দেখার মুহূর্ত থেকে গাড়িটি কত m গিয়ে থামবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"60 m"},{"key":"b","text":"10 m"},{"key":"c","text":"25 m"},{"key":"d","text":"35 m"}]$j$::jsonb, 'engine:AP1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$20 m/s বেগের একটি গাড়ির চালক সামনে বাধা দেখে 0.5 s পর ব্রেক চাপলেন; ব্রেকে মন্দন 8 m/s²। দেখার মুহূর্ত থেকে গাড়িটি কত m গিয়ে থামবে?$j$ and x.source_note = 'engine:AP1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$প্রতিক্রিয়া কালে: 20×0.5 = 10 m; ব্রেকে: 20²/(2×8) = 25 m।
মোট ≈ 35 m।

অন্যগুলো কেন নয়:
- **ক:** v² = 2as → s = u²/2a।
- **খ:** ব্রেকের পরের দূরত্ব বাদ পড়েছে।
- **গ:** প্রতিক্রিয়া সময়ের দূরত্বও যোগ করো।

> বেগ দ্বিগুণ হলে ব্রেকিং দূরত্ব চারগুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$25 m/s বেগের একটি গাড়ির চালক সামনে বাধা দেখে 0.5 s পর ব্রেক চাপলেন; ব্রেকে মন্দন 6 m/s²। দেখার মুহূর্ত থেকে গাড়িটি কত m গিয়ে থামবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"64.6 m"},{"key":"b","text":"12.5 m"},{"key":"c","text":"116.7 m"},{"key":"d","text":"52.1 m"}]$j$::jsonb, 'engine:AP1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$25 m/s বেগের একটি গাড়ির চালক সামনে বাধা দেখে 0.5 s পর ব্রেক চাপলেন; ব্রেকে মন্দন 6 m/s²। দেখার মুহূর্ত থেকে গাড়িটি কত m গিয়ে থামবে?$j$ and x.source_note = 'engine:AP1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$প্রতিক্রিয়া কালে: 25×0.5 = 12.5 m; ব্রেকে: 25²/(2×6) = 52.1 m।
মোট ≈ 64.6 m।

অন্যগুলো কেন নয়:
- **খ:** ব্রেকের পরের দূরত্ব বাদ পড়েছে।
- **গ:** v² = 2as → s = u²/2a।
- **ঘ:** প্রতিক্রিয়া সময়ের দূরত্বও যোগ করো।

> বেগ দ্বিগুণ হলে ব্রেকিং দূরত্ব চারগুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 m/s বেগের একটি গাড়ির চালক সামনে বাধা দেখে 0.5 s পর ব্রেক চাপলেন; ব্রেকে মন্দন 5 m/s²। দেখার মুহূর্ত থেকে গাড়িটি কত m গিয়ে থামবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"40 m"},{"key":"b","text":"10 m"},{"key":"c","text":"50 m"},{"key":"d","text":"90 m"}]$j$::jsonb, 'engine:AP1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$20 m/s বেগের একটি গাড়ির চালক সামনে বাধা দেখে 0.5 s পর ব্রেক চাপলেন; ব্রেকে মন্দন 5 m/s²। দেখার মুহূর্ত থেকে গাড়িটি কত m গিয়ে থামবে?$j$ and x.source_note = 'engine:AP1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্রতিক্রিয়া কালে: 20×0.5 = 10 m; ব্রেকে: 20²/(2×5) = 40 m।
মোট ≈ 50 m।

অন্যগুলো কেন নয়:
- **ক:** প্রতিক্রিয়া সময়ের দূরত্বও যোগ করো।
- **খ:** ব্রেকের পরের দূরত্ব বাদ পড়েছে।
- **ঘ:** v² = 2as → s = u²/2a।

> বেগ দ্বিগুণ হলে ব্রেকিং দূরত্ব চারগুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 m/s বেগের একটি গাড়ির চালক সামনে বাধা দেখে 0.5 s পর ব্রেক চাপলেন; ব্রেকে মন্দন 6 m/s²। দেখার মুহূর্ত থেকে গাড়িটি কত m গিয়ে থামবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10 m"},{"key":"b","text":"43.3 m"},{"key":"c","text":"33.3 m"},{"key":"d","text":"76.7 m"}]$j$::jsonb, 'engine:AP1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$20 m/s বেগের একটি গাড়ির চালক সামনে বাধা দেখে 0.5 s পর ব্রেক চাপলেন; ব্রেকে মন্দন 6 m/s²। দেখার মুহূর্ত থেকে গাড়িটি কত m গিয়ে থামবে?$j$ and x.source_note = 'engine:AP1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$প্রতিক্রিয়া কালে: 20×0.5 = 10 m; ব্রেকে: 20²/(2×6) = 33.3 m।
মোট ≈ 43.3 m।

অন্যগুলো কেন নয়:
- **ক:** ব্রেকের পরের দূরত্ব বাদ পড়েছে।
- **গ:** প্রতিক্রিয়া সময়ের দূরত্বও যোগ করো।
- **ঘ:** v² = 2as → s = u²/2a।

> বেগ দ্বিগুণ হলে ব্রেকিং দূরত্ব চারগুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 m/s বেগের একটি গাড়ির চালক সামনে বাধা দেখে 0.5 s পর ব্রেক চাপলেন; ব্রেকে মন্দন 8 m/s²। দেখার মুহূর্ত থেকে গাড়িটি কত m গিয়ে থামবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"25 m"},{"key":"b","text":"35 m"},{"key":"c","text":"10 m"},{"key":"d","text":"60 m"}]$j$::jsonb, 'engine:AP1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$20 m/s বেগের একটি গাড়ির চালক সামনে বাধা দেখে 0.5 s পর ব্রেক চাপলেন; ব্রেকে মন্দন 8 m/s²। দেখার মুহূর্ত থেকে গাড়িটি কত m গিয়ে থামবে?$j$ and x.source_note = 'engine:AP1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$প্রতিক্রিয়া কালে: 20×0.5 = 10 m; ব্রেকে: 20²/(2×8) = 25 m।
মোট ≈ 35 m।

অন্যগুলো কেন নয়:
- **ক:** প্রতিক্রিয়া সময়ের দূরত্বও যোগ করো।
- **গ:** ব্রেকের পরের দূরত্ব বাদ পড়েছে।
- **ঘ:** v² = 2as → s = u²/2a।

> বেগ দ্বিগুণ হলে ব্রেকিং দূরত্ব চারগুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 m/s বেগের একটি গাড়ির চালক সামনে বাধা দেখে 0.5 s পর ব্রেক চাপলেন; ব্রেকে মন্দন 6 m/s²। দেখার মুহূর্ত থেকে গাড়িটি কত m গিয়ে থামবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10 m"},{"key":"b","text":"76.7 m"},{"key":"c","text":"43.3 m"},{"key":"d","text":"33.3 m"}]$j$::jsonb, 'engine:AP1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$20 m/s বেগের একটি গাড়ির চালক সামনে বাধা দেখে 0.5 s পর ব্রেক চাপলেন; ব্রেকে মন্দন 6 m/s²। দেখার মুহূর্ত থেকে গাড়িটি কত m গিয়ে থামবে?$j$ and x.source_note = 'engine:AP1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্রতিক্রিয়া কালে: 20×0.5 = 10 m; ব্রেকে: 20²/(2×6) = 33.3 m।
মোট ≈ 43.3 m।

অন্যগুলো কেন নয়:
- **ক:** ব্রেকের পরের দূরত্ব বাদ পড়েছে।
- **খ:** v² = 2as → s = u²/2a।
- **ঘ:** প্রতিক্রিয়া সময়ের দূরত্বও যোগ করো।

> বেগ দ্বিগুণ হলে ব্রেকিং দূরত্ব চারগুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$15 m/s বেগের একটি গাড়ির চালক সামনে বাধা দেখে 1 s পর ব্রেক চাপলেন; ব্রেকে মন্দন 6 m/s²। দেখার মুহূর্ত থেকে গাড়িটি কত m গিয়ে থামবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"33.8 m"},{"key":"b","text":"15 m"},{"key":"c","text":"52.5 m"},{"key":"d","text":"18.8 m"}]$j$::jsonb, 'engine:AP1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$15 m/s বেগের একটি গাড়ির চালক সামনে বাধা দেখে 1 s পর ব্রেক চাপলেন; ব্রেকে মন্দন 6 m/s²। দেখার মুহূর্ত থেকে গাড়িটি কত m গিয়ে থামবে?$j$ and x.source_note = 'engine:AP1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$প্রতিক্রিয়া কালে: 15×1 = 15 m; ব্রেকে: 15²/(2×6) = 18.8 m।
মোট ≈ 33.8 m।

অন্যগুলো কেন নয়:
- **খ:** ব্রেকের পরের দূরত্ব বাদ পড়েছে।
- **গ:** v² = 2as → s = u²/2a।
- **ঘ:** প্রতিক্রিয়া সময়ের দূরত্বও যোগ করো।

> বেগ দ্বিগুণ হলে ব্রেকিং দূরত্ব চারগুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$15 m/s বেগের একটি গাড়ির চালক সামনে বাধা দেখে 0.8 s পর ব্রেক চাপলেন; ব্রেকে মন্দন 8 m/s²। দেখার মুহূর্ত থেকে গাড়িটি কত m গিয়ে থামবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"14.1 m"},{"key":"b","text":"40.1 m"},{"key":"c","text":"26.1 m"},{"key":"d","text":"12 m"}]$j$::jsonb, 'engine:AP1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$15 m/s বেগের একটি গাড়ির চালক সামনে বাধা দেখে 0.8 s পর ব্রেক চাপলেন; ব্রেকে মন্দন 8 m/s²। দেখার মুহূর্ত থেকে গাড়িটি কত m গিয়ে থামবে?$j$ and x.source_note = 'engine:AP1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্রতিক্রিয়া কালে: 15×0.8 = 12 m; ব্রেকে: 15²/(2×8) = 14.1 m।
মোট ≈ 26.1 m।

অন্যগুলো কেন নয়:
- **ক:** প্রতিক্রিয়া সময়ের দূরত্বও যোগ করো।
- **খ:** v² = 2as → s = u²/2a।
- **ঘ:** ব্রেকের পরের দূরত্ব বাদ পড়েছে।

> বেগ দ্বিগুণ হলে ব্রেকিং দূরত্ব চারগুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$15 m/s বেগের একটি গাড়ির চালক সামনে বাধা দেখে 0.5 s পর ব্রেক চাপলেন; ব্রেকে মন্দন 5 m/s²। দেখার মুহূর্ত থেকে গাড়িটি কত m গিয়ে থামবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"22.5 m"},{"key":"b","text":"7.5 m"},{"key":"c","text":"30 m"},{"key":"d","text":"52.5 m"}]$j$::jsonb, 'engine:AP1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$15 m/s বেগের একটি গাড়ির চালক সামনে বাধা দেখে 0.5 s পর ব্রেক চাপলেন; ব্রেকে মন্দন 5 m/s²। দেখার মুহূর্ত থেকে গাড়িটি কত m গিয়ে থামবে?$j$ and x.source_note = 'engine:AP1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্রতিক্রিয়া কালে: 15×0.5 = 7.5 m; ব্রেকে: 15²/(2×5) = 22.5 m।
মোট ≈ 30 m।

অন্যগুলো কেন নয়:
- **ক:** প্রতিক্রিয়া সময়ের দূরত্বও যোগ করো।
- **খ:** ব্রেকের পরের দূরত্ব বাদ পড়েছে।
- **ঘ:** v² = 2as → s = u²/2a।

> বেগ দ্বিগুণ হলে ব্রেকিং দূরত্ব চারগুণ।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.4.5.t001', pg_temp.tid('phy1', 4, 5), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.4.5.t001","topic":5,"level":3,"vars":{"m1":{"set":[3,5,6]},"m2":{"set":[1,2,4]}},"variants":[{"stems":["একটি হালকা ঘর্ষণহীন কপিকলের দুপাশে {m1} kg ও {m2} kg ভর সুতায় ঝোলানো। ভর দুটির ত্বরণ কত m/s²? (g = 9.8 m/s²)"],"answer":"(m1 - m2)*9.8/(m1 + m2)","format":"r2","positive":true,"distractors":[{"expr":"(m1 - m2)*9.8/m1","why":"মোট ভর দিয়ে ভাগ।"},{"expr":"(m1 + m2)*9.8/(m1 - m2)","why":"উল্টো অনুপাত।"},{"expr":"9.8*m2/(m1 + m2)","why":"চালক বল ওজনের পার্থক্য।"}],"solution":["a = (m₁ − m₂)g/(m₁ + m₂) = ({m1} − {m2})×9.8/{=m1+m2|int}।","≈ {=(m1 - m2)*9.8/(m1 + m2)|r2} m/s²।"],"unit":"m/s²"}],"concept":["চালক বল = ওজনের পার্থক্য, চালিত ভর = মোট ভর।"],"constraints":["m1 > m2"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হালকা ঘর্ষণহীন কপিকলের দুপাশে 5 kg ও 2 kg ভর সুতায় ঝোলানো। ভর দুটির ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.2 m/s²"},{"key":"b","text":"22.87 m/s²"},{"key":"c","text":"2.8 m/s²"},{"key":"d","text":"5.88 m/s²"}]$j$::jsonb, 'engine:AP1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$একটি হালকা ঘর্ষণহীন কপিকলের দুপাশে 5 kg ও 2 kg ভর সুতায় ঝোলানো। ভর দুটির ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a = (m₁ − m₂)g/(m₁ + m₂) = (5 − 2)×9.8/7।
≈ 4.2 m/s²।

অন্যগুলো কেন নয়:
- **খ:** উল্টো অনুপাত।
- **গ:** চালক বল ওজনের পার্থক্য।
- **ঘ:** মোট ভর দিয়ে ভাগ।

> চালক বল = ওজনের পার্থক্য, চালিত ভর = মোট ভর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হালকা ঘর্ষণহীন কপিকলের দুপাশে 6 kg ও 1 kg ভর সুতায় ঝোলানো। ভর দুটির ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"13.72 m/s²"},{"key":"b","text":"7 m/s²"},{"key":"c","text":"8.17 m/s²"},{"key":"d","text":"1.4 m/s²"}]$j$::jsonb, 'engine:AP1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$একটি হালকা ঘর্ষণহীন কপিকলের দুপাশে 6 kg ও 1 kg ভর সুতায় ঝোলানো। ভর দুটির ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a = (m₁ − m₂)g/(m₁ + m₂) = (6 − 1)×9.8/7।
≈ 7 m/s²।

অন্যগুলো কেন নয়:
- **ক:** উল্টো অনুপাত।
- **গ:** মোট ভর দিয়ে ভাগ।
- **ঘ:** চালক বল ওজনের পার্থক্য।

> চালক বল = ওজনের পার্থক্য, চালিত ভর = মোট ভর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হালকা ঘর্ষণহীন কপিকলের দুপাশে 5 kg ও 1 kg ভর সুতায় ঝোলানো। ভর দুটির ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.63 m/s²"},{"key":"b","text":"14.7 m/s²"},{"key":"c","text":"6.53 m/s²"},{"key":"d","text":"7.84 m/s²"}]$j$::jsonb, 'engine:AP1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$একটি হালকা ঘর্ষণহীন কপিকলের দুপাশে 5 kg ও 1 kg ভর সুতায় ঝোলানো। ভর দুটির ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$a = (m₁ − m₂)g/(m₁ + m₂) = (5 − 1)×9.8/6।
≈ 6.53 m/s²।

অন্যগুলো কেন নয়:
- **ক:** চালক বল ওজনের পার্থক্য।
- **খ:** উল্টো অনুপাত।
- **ঘ:** মোট ভর দিয়ে ভাগ।

> চালক বল = ওজনের পার্থক্য, চালিত ভর = মোট ভর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হালকা ঘর্ষণহীন কপিকলের দুপাশে 6 kg ও 4 kg ভর সুতায় ঝোলানো। ভর দুটির ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.27 m/s²"},{"key":"b","text":"49 m/s²"},{"key":"c","text":"3.92 m/s²"},{"key":"d","text":"1.96 m/s²"}]$j$::jsonb, 'engine:AP1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$একটি হালকা ঘর্ষণহীন কপিকলের দুপাশে 6 kg ও 4 kg ভর সুতায় ঝোলানো। ভর দুটির ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a = (m₁ − m₂)g/(m₁ + m₂) = (6 − 4)×9.8/10।
≈ 1.96 m/s²।

অন্যগুলো কেন নয়:
- **ক:** মোট ভর দিয়ে ভাগ।
- **খ:** উল্টো অনুপাত।
- **গ:** চালক বল ওজনের পার্থক্য।

> চালক বল = ওজনের পার্থক্য, চালিত ভর = মোট ভর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হালকা ঘর্ষণহীন কপিকলের দুপাশে 3 kg ও 1 kg ভর সুতায় ঝোলানো। ভর দুটির ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6.53 m/s²"},{"key":"b","text":"4.9 m/s²"},{"key":"c","text":"19.6 m/s²"},{"key":"d","text":"2.45 m/s²"}]$j$::jsonb, 'engine:AP1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$একটি হালকা ঘর্ষণহীন কপিকলের দুপাশে 3 kg ও 1 kg ভর সুতায় ঝোলানো। ভর দুটির ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a = (m₁ − m₂)g/(m₁ + m₂) = (3 − 1)×9.8/4।
≈ 4.9 m/s²।

অন্যগুলো কেন নয়:
- **ক:** মোট ভর দিয়ে ভাগ।
- **গ:** উল্টো অনুপাত।
- **ঘ:** চালক বল ওজনের পার্থক্য।

> চালক বল = ওজনের পার্থক্য, চালিত ভর = মোট ভর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হালকা ঘর্ষণহীন কপিকলের দুপাশে 3 kg ও 2 kg ভর সুতায় ঝোলানো। ভর দুটির ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.27 m/s²"},{"key":"b","text":"49 m/s²"},{"key":"c","text":"3.92 m/s²"},{"key":"d","text":"1.96 m/s²"}]$j$::jsonb, 'engine:AP1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$একটি হালকা ঘর্ষণহীন কপিকলের দুপাশে 3 kg ও 2 kg ভর সুতায় ঝোলানো। ভর দুটির ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a = (m₁ − m₂)g/(m₁ + m₂) = (3 − 2)×9.8/5।
≈ 1.96 m/s²।

অন্যগুলো কেন নয়:
- **ক:** মোট ভর দিয়ে ভাগ।
- **খ:** উল্টো অনুপাত।
- **গ:** চালক বল ওজনের পার্থক্য।

> চালক বল = ওজনের পার্থক্য, চালিত ভর = মোট ভর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হালকা ঘর্ষণহীন কপিকলের দুপাশে 6 kg ও 2 kg ভর সুতায় ঝোলানো। ভর দুটির ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.9 m/s²"},{"key":"b","text":"2.45 m/s²"},{"key":"c","text":"6.53 m/s²"},{"key":"d","text":"19.6 m/s²"}]$j$::jsonb, 'engine:AP1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$একটি হালকা ঘর্ষণহীন কপিকলের দুপাশে 6 kg ও 2 kg ভর সুতায় ঝোলানো। ভর দুটির ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a = (m₁ − m₂)g/(m₁ + m₂) = (6 − 2)×9.8/8।
≈ 4.9 m/s²।

অন্যগুলো কেন নয়:
- **খ:** চালক বল ওজনের পার্থক্য।
- **গ:** মোট ভর দিয়ে ভাগ।
- **ঘ:** উল্টো অনুপাত।

> চালক বল = ওজনের পার্থক্য, চালিত ভর = মোট ভর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হালকা ঘর্ষণহীন কপিকলের দুপাশে 6 kg ও 1 kg ভর সুতায় ঝোলানো। ভর দুটির ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"13.72 m/s²"},{"key":"b","text":"7 m/s²"},{"key":"c","text":"1.4 m/s²"},{"key":"d","text":"8.17 m/s²"}]$j$::jsonb, 'engine:AP1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$একটি হালকা ঘর্ষণহীন কপিকলের দুপাশে 6 kg ও 1 kg ভর সুতায় ঝোলানো। ভর দুটির ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a = (m₁ − m₂)g/(m₁ + m₂) = (6 − 1)×9.8/7।
≈ 7 m/s²।

অন্যগুলো কেন নয়:
- **ক:** উল্টো অনুপাত।
- **গ:** চালক বল ওজনের পার্থক্য।
- **ঘ:** মোট ভর দিয়ে ভাগ।

> চালক বল = ওজনের পার্থক্য, চালিত ভর = মোট ভর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হালকা ঘর্ষণহীন কপিকলের দুপাশে 6 kg ও 2 kg ভর সুতায় ঝোলানো। ভর দুটির ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6.53 m/s²"},{"key":"b","text":"2.45 m/s²"},{"key":"c","text":"4.9 m/s²"},{"key":"d","text":"19.6 m/s²"}]$j$::jsonb, 'engine:AP1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$একটি হালকা ঘর্ষণহীন কপিকলের দুপাশে 6 kg ও 2 kg ভর সুতায় ঝোলানো। ভর দুটির ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$a = (m₁ − m₂)g/(m₁ + m₂) = (6 − 2)×9.8/8।
≈ 4.9 m/s²।

অন্যগুলো কেন নয়:
- **ক:** মোট ভর দিয়ে ভাগ।
- **খ:** চালক বল ওজনের পার্থক্য।
- **ঘ:** উল্টো অনুপাত।

> চালক বল = ওজনের পার্থক্য, চালিত ভর = মোট ভর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হালকা ঘর্ষণহীন কপিকলের দুপাশে 5 kg ও 2 kg ভর সুতায় ঝোলানো। ভর দুটির ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.8 m/s²"},{"key":"b","text":"4.2 m/s²"},{"key":"c","text":"5.88 m/s²"},{"key":"d","text":"22.87 m/s²"}]$j$::jsonb, 'engine:AP1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$একটি হালকা ঘর্ষণহীন কপিকলের দুপাশে 5 kg ও 2 kg ভর সুতায় ঝোলানো। ভর দুটির ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a = (m₁ − m₂)g/(m₁ + m₂) = (5 − 2)×9.8/7।
≈ 4.2 m/s²।

অন্যগুলো কেন নয়:
- **ক:** চালক বল ওজনের পার্থক্য।
- **গ:** মোট ভর দিয়ে ভাগ।
- **ঘ:** উল্টো অনুপাত।

> চালক বল = ওজনের পার্থক্য, চালিত ভর = মোট ভর।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.4.5.t002', pg_temp.tid('phy1', 4, 5), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.4.5.t002","topic":5,"level":3,"vars":{"m1":{"set":[3,5,6]},"m2":{"set":[1,2,4]}},"variants":[{"stems":["অ্যাটউড যন্ত্রে {m1} kg ও {m2} kg ভর ঝুলছে। সুতার টান কত N? (g = 9.8 m/s²)"],"answer":"2*m1*m2*9.8/(m1 + m2)","format":"r2","positive":true,"distractors":[{"expr":"m1*m2*9.8/(m1 + m2)","why":"সূত্রে 2 আছে।"},{"expr":"(m1 - m2)*9.8","why":"এটা চালক বল।"},{"expr":"m2*9.8","why":"ছোট ভরটি ত্বরিত হচ্ছে, টান বেশি।"}],"solution":["T = 2m₁m₂g/(m₁ + m₂)।","= 2×{m1}×{m2}×9.8/{=m1+m2|int} ≈ {=2*m1*m2*9.8/(m1 + m2)|r2} N।"],"unit":"N"}],"concept":["টান দুই ওজনের মাঝামাঝি হয়।"],"constraints":["m1 > m2"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অ্যাটউড যন্ত্রে 6 kg ও 4 kg ভর ঝুলছে। সুতার টান কত N? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"47.04 N"},{"key":"b","text":"39.2 N"},{"key":"c","text":"23.52 N"},{"key":"d","text":"19.6 N"}]$j$::jsonb, 'engine:AP1.4.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$অ্যাটউড যন্ত্রে 6 kg ও 4 kg ভর ঝুলছে। সুতার টান কত N? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T = 2m₁m₂g/(m₁ + m₂)।
= 2×6×4×9.8/10 ≈ 47.04 N।

অন্যগুলো কেন নয়:
- **খ:** ছোট ভরটি ত্বরিত হচ্ছে, টান বেশি।
- **গ:** সূত্রে 2 আছে।
- **ঘ:** এটা চালক বল।

> টান দুই ওজনের মাঝামাঝি হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অ্যাটউড যন্ত্রে 6 kg ও 1 kg ভর ঝুলছে। সুতার টান কত N? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"49 N"},{"key":"b","text":"8.4 N"},{"key":"c","text":"9.8 N"},{"key":"d","text":"16.8 N"}]$j$::jsonb, 'engine:AP1.4.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$অ্যাটউড যন্ত্রে 6 kg ও 1 kg ভর ঝুলছে। সুতার টান কত N? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T = 2m₁m₂g/(m₁ + m₂)।
= 2×6×1×9.8/7 ≈ 16.8 N।

অন্যগুলো কেন নয়:
- **ক:** এটা চালক বল।
- **খ:** সূত্রে 2 আছে।
- **গ:** ছোট ভরটি ত্বরিত হচ্ছে, টান বেশি।

> টান দুই ওজনের মাঝামাঝি হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অ্যাটউড যন্ত্রে 6 kg ও 2 kg ভর ঝুলছে। সুতার টান কত N? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"29.4 N"},{"key":"b","text":"19.6 N"},{"key":"c","text":"14.7 N"},{"key":"d","text":"39.2 N"}]$j$::jsonb, 'engine:AP1.4.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$অ্যাটউড যন্ত্রে 6 kg ও 2 kg ভর ঝুলছে। সুতার টান কত N? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T = 2m₁m₂g/(m₁ + m₂)।
= 2×6×2×9.8/8 ≈ 29.4 N।

অন্যগুলো কেন নয়:
- **খ:** ছোট ভরটি ত্বরিত হচ্ছে, টান বেশি।
- **গ:** সূত্রে 2 আছে।
- **ঘ:** এটা চালক বল।

> টান দুই ওজনের মাঝামাঝি হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অ্যাটউড যন্ত্রে 5 kg ও 4 kg ভর ঝুলছে। সুতার টান কত N? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"43.56 N"},{"key":"b","text":"9.8 N"},{"key":"c","text":"39.2 N"},{"key":"d","text":"21.78 N"}]$j$::jsonb, 'engine:AP1.4.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$অ্যাটউড যন্ত্রে 5 kg ও 4 kg ভর ঝুলছে। সুতার টান কত N? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T = 2m₁m₂g/(m₁ + m₂)।
= 2×5×4×9.8/9 ≈ 43.56 N।

অন্যগুলো কেন নয়:
- **খ:** এটা চালক বল।
- **গ:** ছোট ভরটি ত্বরিত হচ্ছে, টান বেশি।
- **ঘ:** সূত্রে 2 আছে।

> টান দুই ওজনের মাঝামাঝি হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অ্যাটউড যন্ত্রে 3 kg ও 2 kg ভর ঝুলছে। সুতার টান কত N? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"19.6 N"},{"key":"b","text":"11.76 N"},{"key":"c","text":"9.8 N"},{"key":"d","text":"23.52 N"}]$j$::jsonb, 'engine:AP1.4.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$অ্যাটউড যন্ত্রে 3 kg ও 2 kg ভর ঝুলছে। সুতার টান কত N? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T = 2m₁m₂g/(m₁ + m₂)।
= 2×3×2×9.8/5 ≈ 23.52 N।

অন্যগুলো কেন নয়:
- **ক:** ছোট ভরটি ত্বরিত হচ্ছে, টান বেশি।
- **খ:** সূত্রে 2 আছে।
- **গ:** এটা চালক বল।

> টান দুই ওজনের মাঝামাঝি হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অ্যাটউড যন্ত্রে 3 kg ও 1 kg ভর ঝুলছে। সুতার টান কত N? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"9.8 N"},{"key":"b","text":"7.35 N"},{"key":"c","text":"19.6 N"},{"key":"d","text":"14.7 N"}]$j$::jsonb, 'engine:AP1.4.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$অ্যাটউড যন্ত্রে 3 kg ও 1 kg ভর ঝুলছে। সুতার টান কত N? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T = 2m₁m₂g/(m₁ + m₂)।
= 2×3×1×9.8/4 ≈ 14.7 N।

অন্যগুলো কেন নয়:
- **ক:** ছোট ভরটি ত্বরিত হচ্ছে, টান বেশি।
- **খ:** সূত্রে 2 আছে।
- **গ:** এটা চালক বল।

> টান দুই ওজনের মাঝামাঝি হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অ্যাটউড যন্ত্রে 3 kg ও 2 kg ভর ঝুলছে। সুতার টান কত N? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"23.52 N"},{"key":"b","text":"11.76 N"},{"key":"c","text":"9.8 N"},{"key":"d","text":"19.6 N"}]$j$::jsonb, 'engine:AP1.4.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$অ্যাটউড যন্ত্রে 3 kg ও 2 kg ভর ঝুলছে। সুতার টান কত N? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T = 2m₁m₂g/(m₁ + m₂)।
= 2×3×2×9.8/5 ≈ 23.52 N।

অন্যগুলো কেন নয়:
- **খ:** সূত্রে 2 আছে।
- **গ:** এটা চালক বল।
- **ঘ:** ছোট ভরটি ত্বরিত হচ্ছে, টান বেশি।

> টান দুই ওজনের মাঝামাঝি হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অ্যাটউড যন্ত্রে 3 kg ও 2 kg ভর ঝুলছে। সুতার টান কত N? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"19.6 N"},{"key":"b","text":"9.8 N"},{"key":"c","text":"23.52 N"},{"key":"d","text":"11.76 N"}]$j$::jsonb, 'engine:AP1.4.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$অ্যাটউড যন্ত্রে 3 kg ও 2 kg ভর ঝুলছে। সুতার টান কত N? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T = 2m₁m₂g/(m₁ + m₂)।
= 2×3×2×9.8/5 ≈ 23.52 N।

অন্যগুলো কেন নয়:
- **ক:** ছোট ভরটি ত্বরিত হচ্ছে, টান বেশি।
- **খ:** এটা চালক বল।
- **ঘ:** সূত্রে 2 আছে।

> টান দুই ওজনের মাঝামাঝি হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অ্যাটউড যন্ত্রে 5 kg ও 1 kg ভর ঝুলছে। সুতার টান কত N? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"39.2 N"},{"key":"b","text":"9.8 N"},{"key":"c","text":"8.17 N"},{"key":"d","text":"16.33 N"}]$j$::jsonb, 'engine:AP1.4.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$অ্যাটউড যন্ত্রে 5 kg ও 1 kg ভর ঝুলছে। সুতার টান কত N? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T = 2m₁m₂g/(m₁ + m₂)।
= 2×5×1×9.8/6 ≈ 16.33 N।

অন্যগুলো কেন নয়:
- **ক:** এটা চালক বল।
- **খ:** ছোট ভরটি ত্বরিত হচ্ছে, টান বেশি।
- **গ:** সূত্রে 2 আছে।

> টান দুই ওজনের মাঝামাঝি হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অ্যাটউড যন্ত্রে 5 kg ও 4 kg ভর ঝুলছে। সুতার টান কত N? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"21.78 N"},{"key":"b","text":"39.2 N"},{"key":"c","text":"9.8 N"},{"key":"d","text":"43.56 N"}]$j$::jsonb, 'engine:AP1.4.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$অ্যাটউড যন্ত্রে 5 kg ও 4 kg ভর ঝুলছে। সুতার টান কত N? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T = 2m₁m₂g/(m₁ + m₂)।
= 2×5×4×9.8/9 ≈ 43.56 N।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে 2 আছে।
- **খ:** ছোট ভরটি ত্বরিত হচ্ছে, টান বেশি।
- **গ:** এটা চালক বল।

> টান দুই ওজনের মাঝামাঝি হয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.4.5.t003', pg_temp.tid('phy1', 4, 5), 'template', 2, 'admission', 'bn', $j${"kind":"template","id":"AP1.4.5.t003","topic":5,"level":2,"vars":{"m":{"set":[50,60,70]},"a":{"set":[1,2,3]}},"variants":[{"stems":["{m} kg ভরের একজন লোক একটি লিফটে দাঁড়িয়ে। লিফটটি {a} m/s² ত্বরণে নিচে নামতে শুরু করলে মেঝের উপর তার আপাত ওজন কত N? (g = 9.8 m/s²)"],"answer":"m*(9.8 - a)","format":"r1","positive":true,"distractors":[{"expr":"m*(9.8 + a)","why":"নিচে ত্বরণে ওজন কমে।"},{"expr":"m*9.8","why":"ত্বরণের প্রভাব বাদ পড়েছে।"},{"expr":"m*a","why":"R = m(g − a)।"}],"solution":["R = m(g − a) = {m}×(9.8 − {a})।","= {=m*(9.8 - a)|r1} N।"],"unit":"N"}],"concept":["মুক্তভাবে পড়ন্ত লিফটে (a = g) আপাত ওজন শূন্য।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60 kg ভরের একজন লোক একটি লিফটে দাঁড়িয়ে। লিফটটি 1 m/s² ত্বরণে নিচে নামতে শুরু করলে মেঝের উপর তার আপাত ওজন কত N? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 3, $j$[{"key":"a","text":"648 N"},{"key":"b","text":"60 N"},{"key":"c","text":"528 N"},{"key":"d","text":"588 N"}]$j$::jsonb, 'engine:AP1.4.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$60 kg ভরের একজন লোক একটি লিফটে দাঁড়িয়ে। লিফটটি 1 m/s² ত্বরণে নিচে নামতে শুরু করলে মেঝের উপর তার আপাত ওজন কত N? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R = m(g − a) = 60×(9.8 − 1)।
= 528 N।

অন্যগুলো কেন নয়:
- **ক:** নিচে ত্বরণে ওজন কমে।
- **খ:** R = m(g − a)।
- **ঘ:** ত্বরণের প্রভাব বাদ পড়েছে।

> মুক্তভাবে পড়ন্ত লিফটে (a = g) আপাত ওজন শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 kg ভরের একজন লোক একটি লিফটে দাঁড়িয়ে। লিফটটি 2 m/s² ত্বরণে নিচে নামতে শুরু করলে মেঝের উপর তার আপাত ওজন কত N? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 3, $j$[{"key":"a","text":"490 N"},{"key":"b","text":"590 N"},{"key":"c","text":"390 N"},{"key":"d","text":"100 N"}]$j$::jsonb, 'engine:AP1.4.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$50 kg ভরের একজন লোক একটি লিফটে দাঁড়িয়ে। লিফটটি 2 m/s² ত্বরণে নিচে নামতে শুরু করলে মেঝের উপর তার আপাত ওজন কত N? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R = m(g − a) = 50×(9.8 − 2)।
= 390 N।

অন্যগুলো কেন নয়:
- **ক:** ত্বরণের প্রভাব বাদ পড়েছে।
- **খ:** নিচে ত্বরণে ওজন কমে।
- **ঘ:** R = m(g − a)।

> মুক্তভাবে পড়ন্ত লিফটে (a = g) আপাত ওজন শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$70 kg ভরের একজন লোক একটি লিফটে দাঁড়িয়ে। লিফটটি 2 m/s² ত্বরণে নিচে নামতে শুরু করলে মেঝের উপর তার আপাত ওজন কত N? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 3, $j$[{"key":"a","text":"686 N"},{"key":"b","text":"546 N"},{"key":"c","text":"140 N"},{"key":"d","text":"826 N"}]$j$::jsonb, 'engine:AP1.4.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$70 kg ভরের একজন লোক একটি লিফটে দাঁড়িয়ে। লিফটটি 2 m/s² ত্বরণে নিচে নামতে শুরু করলে মেঝের উপর তার আপাত ওজন কত N? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R = m(g − a) = 70×(9.8 − 2)।
= 546 N।

অন্যগুলো কেন নয়:
- **ক:** ত্বরণের প্রভাব বাদ পড়েছে।
- **গ:** R = m(g − a)।
- **ঘ:** নিচে ত্বরণে ওজন কমে।

> মুক্তভাবে পড়ন্ত লিফটে (a = g) আপাত ওজন শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$70 kg ভরের একজন লোক একটি লিফটে দাঁড়িয়ে। লিফটটি 3 m/s² ত্বরণে নিচে নামতে শুরু করলে মেঝের উপর তার আপাত ওজন কত N? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 3, $j$[{"key":"a","text":"476 N"},{"key":"b","text":"686 N"},{"key":"c","text":"210 N"},{"key":"d","text":"896 N"}]$j$::jsonb, 'engine:AP1.4.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$70 kg ভরের একজন লোক একটি লিফটে দাঁড়িয়ে। লিফটটি 3 m/s² ত্বরণে নিচে নামতে শুরু করলে মেঝের উপর তার আপাত ওজন কত N? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R = m(g − a) = 70×(9.8 − 3)।
= 476 N।

অন্যগুলো কেন নয়:
- **খ:** ত্বরণের প্রভাব বাদ পড়েছে।
- **গ:** R = m(g − a)।
- **ঘ:** নিচে ত্বরণে ওজন কমে।

> মুক্তভাবে পড়ন্ত লিফটে (a = g) আপাত ওজন শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 kg ভরের একজন লোক একটি লিফটে দাঁড়িয়ে। লিফটটি 1 m/s² ত্বরণে নিচে নামতে শুরু করলে মেঝের উপর তার আপাত ওজন কত N? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 3, $j$[{"key":"a","text":"50 N"},{"key":"b","text":"490 N"},{"key":"c","text":"540 N"},{"key":"d","text":"440 N"}]$j$::jsonb, 'engine:AP1.4.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$50 kg ভরের একজন লোক একটি লিফটে দাঁড়িয়ে। লিফটটি 1 m/s² ত্বরণে নিচে নামতে শুরু করলে মেঝের উপর তার আপাত ওজন কত N? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$R = m(g − a) = 50×(9.8 − 1)।
= 440 N।

অন্যগুলো কেন নয়:
- **ক:** R = m(g − a)।
- **খ:** ত্বরণের প্রভাব বাদ পড়েছে।
- **গ:** নিচে ত্বরণে ওজন কমে।

> মুক্তভাবে পড়ন্ত লিফটে (a = g) আপাত ওজন শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60 kg ভরের একজন লোক একটি লিফটে দাঁড়িয়ে। লিফটটি 3 m/s² ত্বরণে নিচে নামতে শুরু করলে মেঝের উপর তার আপাত ওজন কত N? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 3, $j$[{"key":"a","text":"768 N"},{"key":"b","text":"408 N"},{"key":"c","text":"180 N"},{"key":"d","text":"588 N"}]$j$::jsonb, 'engine:AP1.4.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$60 kg ভরের একজন লোক একটি লিফটে দাঁড়িয়ে। লিফটটি 3 m/s² ত্বরণে নিচে নামতে শুরু করলে মেঝের উপর তার আপাত ওজন কত N? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R = m(g − a) = 60×(9.8 − 3)।
= 408 N।

অন্যগুলো কেন নয়:
- **ক:** নিচে ত্বরণে ওজন কমে।
- **গ:** R = m(g − a)।
- **ঘ:** ত্বরণের প্রভাব বাদ পড়েছে।

> মুক্তভাবে পড়ন্ত লিফটে (a = g) আপাত ওজন শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$70 kg ভরের একজন লোক একটি লিফটে দাঁড়িয়ে। লিফটটি 3 m/s² ত্বরণে নিচে নামতে শুরু করলে মেঝের উপর তার আপাত ওজন কত N? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 3, $j$[{"key":"a","text":"210 N"},{"key":"b","text":"476 N"},{"key":"c","text":"896 N"},{"key":"d","text":"686 N"}]$j$::jsonb, 'engine:AP1.4.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$70 kg ভরের একজন লোক একটি লিফটে দাঁড়িয়ে। লিফটটি 3 m/s² ত্বরণে নিচে নামতে শুরু করলে মেঝের উপর তার আপাত ওজন কত N? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R = m(g − a) = 70×(9.8 − 3)।
= 476 N।

অন্যগুলো কেন নয়:
- **ক:** R = m(g − a)।
- **গ:** নিচে ত্বরণে ওজন কমে।
- **ঘ:** ত্বরণের প্রভাব বাদ পড়েছে।

> মুক্তভাবে পড়ন্ত লিফটে (a = g) আপাত ওজন শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 kg ভরের একজন লোক একটি লিফটে দাঁড়িয়ে। লিফটটি 3 m/s² ত্বরণে নিচে নামতে শুরু করলে মেঝের উপর তার আপাত ওজন কত N? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 3, $j$[{"key":"a","text":"640 N"},{"key":"b","text":"490 N"},{"key":"c","text":"340 N"},{"key":"d","text":"150 N"}]$j$::jsonb, 'engine:AP1.4.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$50 kg ভরের একজন লোক একটি লিফটে দাঁড়িয়ে। লিফটটি 3 m/s² ত্বরণে নিচে নামতে শুরু করলে মেঝের উপর তার আপাত ওজন কত N? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R = m(g − a) = 50×(9.8 − 3)।
= 340 N।

অন্যগুলো কেন নয়:
- **ক:** নিচে ত্বরণে ওজন কমে।
- **খ:** ত্বরণের প্রভাব বাদ পড়েছে।
- **ঘ:** R = m(g − a)।

> মুক্তভাবে পড়ন্ত লিফটে (a = g) আপাত ওজন শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 kg ভরের একজন লোক একটি লিফটে দাঁড়িয়ে। লিফটটি 3 m/s² ত্বরণে নিচে নামতে শুরু করলে মেঝের উপর তার আপাত ওজন কত N? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 3, $j$[{"key":"a","text":"150 N"},{"key":"b","text":"340 N"},{"key":"c","text":"490 N"},{"key":"d","text":"640 N"}]$j$::jsonb, 'engine:AP1.4.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$50 kg ভরের একজন লোক একটি লিফটে দাঁড়িয়ে। লিফটটি 3 m/s² ত্বরণে নিচে নামতে শুরু করলে মেঝের উপর তার আপাত ওজন কত N? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R = m(g − a) = 50×(9.8 − 3)।
= 340 N।

অন্যগুলো কেন নয়:
- **ক:** R = m(g − a)।
- **গ:** ত্বরণের প্রভাব বাদ পড়েছে।
- **ঘ:** নিচে ত্বরণে ওজন কমে।

> মুক্তভাবে পড়ন্ত লিফটে (a = g) আপাত ওজন শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60 kg ভরের একজন লোক একটি লিফটে দাঁড়িয়ে। লিফটটি 1 m/s² ত্বরণে নিচে নামতে শুরু করলে মেঝের উপর তার আপাত ওজন কত N? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 3, $j$[{"key":"a","text":"528 N"},{"key":"b","text":"588 N"},{"key":"c","text":"648 N"},{"key":"d","text":"60 N"}]$j$::jsonb, 'engine:AP1.4.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 5) and not exists (select 1 from questions x where x.body = $j$60 kg ভরের একজন লোক একটি লিফটে দাঁড়িয়ে। লিফটটি 1 m/s² ত্বরণে নিচে নামতে শুরু করলে মেঝের উপর তার আপাত ওজন কত N? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R = m(g − a) = 60×(9.8 − 1)।
= 528 N।

অন্যগুলো কেন নয়:
- **খ:** ত্বরণের প্রভাব বাদ পড়েছে।
- **গ:** নিচে ত্বরণে ওজন কমে।
- **ঘ:** R = m(g − a)।

> মুক্তভাবে পড়ন্ত লিফটে (a = g) আপাত ওজন শূন্য।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.4.4.t001', pg_temp.tid('phy1', 4, 4), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.4.4.t001","topic":4,"level":3,"vars":{"th":{"set":[30,37,45,53]},"mu":{"set":[0.1,0.2,0.3]}},"variants":[{"stems":["{th}° নত তলে একটি বস্তু পিছলে নামছে; গতীয় ঘর্ষণ সহগ {mu}। বস্তুর ত্বরণ কত m/s²? (g = 9.8 m/s²)"],"answer":"9.8*(sin(th) - mu*cos(th))","format":"r2","positive":true,"distractors":[{"expr":"9.8*sin(th)","why":"ঘর্ষণ বাদ পড়েছে।"},{"expr":"9.8*(sin(th) + mu*cos(th))","why":"নামার সময় ঘর্ষণ উপরের দিকে।"},{"expr":"9.8*(cos(th) - mu*sin(th))","why":"ঢাল বরাবর উপাংশ mg sinθ।"}],"solution":["a = g(sinθ − μcosθ) = 9.8(sin{th}° − {mu}×cos{th}°)।","≈ {=9.8*(sin(th) - mu*cos(th))|r2} m/s²।"],"unit":"m/s²"}],"concept":["স্থির থাকার শর্ত tanθ ≤ μₛ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$45° নত তলে একটি বস্তু পিছলে নামছে; গতীয় ঘর্ষণ সহগ 0.2। বস্তুর ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6.93 m/s²"},{"key":"b","text":"8.32 m/s²"},{"key":"c","text":"11.09 m/s²"},{"key":"d","text":"5.54 m/s²"}]$j$::jsonb, 'engine:AP1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 4) and not exists (select 1 from questions x where x.body = $j$45° নত তলে একটি বস্তু পিছলে নামছে; গতীয় ঘর্ষণ সহগ 0.2। বস্তুর ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a = g(sinθ − μcosθ) = 9.8(sin45° − 0.2×cos45°)।
≈ 5.54 m/s²।

অন্যগুলো কেন নয়:
- **ক:** ঘর্ষণ বাদ পড়েছে।
- **খ:** নামার সময় ঘর্ষণ উপরের দিকে।
- **গ:** A common slip value — recheck each step.

> স্থির থাকার শর্ত tanθ ≤ μₛ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$45° নত তলে একটি বস্তু পিছলে নামছে; গতীয় ঘর্ষণ সহগ 0.1। বস্তুর ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6.24 m/s²"},{"key":"b","text":"12.47 m/s²"},{"key":"c","text":"7.62 m/s²"},{"key":"d","text":"6.93 m/s²"}]$j$::jsonb, 'engine:AP1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 4) and not exists (select 1 from questions x where x.body = $j$45° নত তলে একটি বস্তু পিছলে নামছে; গতীয় ঘর্ষণ সহগ 0.1। বস্তুর ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a = g(sinθ − μcosθ) = 9.8(sin45° − 0.1×cos45°)।
≈ 6.24 m/s²।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** নামার সময় ঘর্ষণ উপরের দিকে।
- **ঘ:** ঘর্ষণ বাদ পড়েছে।

> স্থির থাকার শর্ত tanθ ≤ μₛ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$37° নত তলে একটি বস্তু পিছলে নামছে; গতীয় ঘর্ষণ সহগ 0.1। বস্তুর ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5.1 m/s²"},{"key":"b","text":"7.25 m/s²"},{"key":"c","text":"6.66 m/s²"},{"key":"d","text":"5.88 m/s²"}]$j$::jsonb, 'engine:AP1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 4) and not exists (select 1 from questions x where x.body = $j$37° নত তলে একটি বস্তু পিছলে নামছে; গতীয় ঘর্ষণ সহগ 0.1। বস্তুর ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a = g(sinθ − μcosθ) = 9.8(sin37° − 0.1×cos37°)।
≈ 5.1 m/s²।

অন্যগুলো কেন নয়:
- **খ:** ঢাল বরাবর উপাংশ mg sinθ।
- **গ:** নামার সময় ঘর্ষণ উপরের দিকে।
- **ঘ:** ঘর্ষণ বাদ পড়েছে।

> স্থির থাকার শর্ত tanθ ≤ μₛ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$45° নত তলে একটি বস্তু পিছলে নামছে; গতীয় ঘর্ষণ সহগ 0.2। বস্তুর ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"11.09 m/s²"},{"key":"b","text":"5.54 m/s²"},{"key":"c","text":"6.93 m/s²"},{"key":"d","text":"8.32 m/s²"}]$j$::jsonb, 'engine:AP1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 4) and not exists (select 1 from questions x where x.body = $j$45° নত তলে একটি বস্তু পিছলে নামছে; গতীয় ঘর্ষণ সহগ 0.2। বস্তুর ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a = g(sinθ − μcosθ) = 9.8(sin45° − 0.2×cos45°)।
≈ 5.54 m/s²।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** ঘর্ষণ বাদ পড়েছে।
- **ঘ:** নামার সময় ঘর্ষণ উপরের দিকে।

> স্থির থাকার শর্ত tanθ ≤ μₛ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$53° নত তলে একটি বস্তু পিছলে নামছে; গতীয় ঘর্ষণ সহগ 0.1। বস্তুর ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7.84 m/s²"},{"key":"b","text":"8.43 m/s²"},{"key":"c","text":"7.25 m/s²"},{"key":"d","text":"5.1 m/s²"}]$j$::jsonb, 'engine:AP1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 4) and not exists (select 1 from questions x where x.body = $j$53° নত তলে একটি বস্তু পিছলে নামছে; গতীয় ঘর্ষণ সহগ 0.1। বস্তুর ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$a = g(sinθ − μcosθ) = 9.8(sin53° − 0.1×cos53°)।
≈ 7.25 m/s²।

অন্যগুলো কেন নয়:
- **ক:** ঘর্ষণ বাদ পড়েছে।
- **খ:** নামার সময় ঘর্ষণ উপরের দিকে।
- **ঘ:** ঢাল বরাবর উপাংশ mg sinθ।

> স্থির থাকার শর্ত tanθ ≤ μₛ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$37° নত তলে একটি বস্তু পিছলে নামছে; গতীয় ঘর্ষণ সহগ 0.1। বস্তুর ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5.88 m/s²"},{"key":"b","text":"5.1 m/s²"},{"key":"c","text":"7.25 m/s²"},{"key":"d","text":"6.66 m/s²"}]$j$::jsonb, 'engine:AP1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 4) and not exists (select 1 from questions x where x.body = $j$37° নত তলে একটি বস্তু পিছলে নামছে; গতীয় ঘর্ষণ সহগ 0.1। বস্তুর ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a = g(sinθ − μcosθ) = 9.8(sin37° − 0.1×cos37°)।
≈ 5.1 m/s²।

অন্যগুলো কেন নয়:
- **ক:** ঘর্ষণ বাদ পড়েছে।
- **গ:** ঢাল বরাবর উপাংশ mg sinθ।
- **ঘ:** নামার সময় ঘর্ষণ উপরের দিকে।

> স্থির থাকার শর্ত tanθ ≤ μₛ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$37° নত তলে একটি বস্তু পিছলে নামছে; গতীয় ঘর্ষণ সহগ 0.2। বস্তুর ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6.66 m/s²"},{"key":"b","text":"7.45 m/s²"},{"key":"c","text":"5.88 m/s²"},{"key":"d","text":"4.31 m/s²"}]$j$::jsonb, 'engine:AP1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 4) and not exists (select 1 from questions x where x.body = $j$37° নত তলে একটি বস্তু পিছলে নামছে; গতীয় ঘর্ষণ সহগ 0.2। বস্তুর ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a = g(sinθ − μcosθ) = 9.8(sin37° − 0.2×cos37°)।
≈ 4.31 m/s²।

অন্যগুলো কেন নয়:
- **ক:** ঢাল বরাবর উপাংশ mg sinθ।
- **খ:** নামার সময় ঘর্ষণ উপরের দিকে।
- **গ:** ঘর্ষণ বাদ পড়েছে।

> স্থির থাকার শর্ত tanθ ≤ μₛ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$53° নত তলে একটি বস্তু পিছলে নামছে; গতীয় ঘর্ষণ সহগ 0.1। বস্তুর ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7.84 m/s²"},{"key":"b","text":"8.43 m/s²"},{"key":"c","text":"5.1 m/s²"},{"key":"d","text":"7.25 m/s²"}]$j$::jsonb, 'engine:AP1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 4) and not exists (select 1 from questions x where x.body = $j$53° নত তলে একটি বস্তু পিছলে নামছে; গতীয় ঘর্ষণ সহগ 0.1। বস্তুর ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a = g(sinθ − μcosθ) = 9.8(sin53° − 0.1×cos53°)।
≈ 7.25 m/s²।

অন্যগুলো কেন নয়:
- **ক:** ঘর্ষণ বাদ পড়েছে।
- **খ:** নামার সময় ঘর্ষণ উপরের দিকে।
- **গ:** ঢাল বরাবর উপাংশ mg sinθ।

> স্থির থাকার শর্ত tanθ ≤ μₛ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$45° নত তলে একটি বস্তু পিছলে নামছে; গতীয় ঘর্ষণ সহগ 0.2। বস্তুর ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"11.09 m/s²"},{"key":"b","text":"5.54 m/s²"},{"key":"c","text":"8.32 m/s²"},{"key":"d","text":"6.93 m/s²"}]$j$::jsonb, 'engine:AP1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 4) and not exists (select 1 from questions x where x.body = $j$45° নত তলে একটি বস্তু পিছলে নামছে; গতীয় ঘর্ষণ সহগ 0.2। বস্তুর ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a = g(sinθ − μcosθ) = 9.8(sin45° − 0.2×cos45°)।
≈ 5.54 m/s²।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** নামার সময় ঘর্ষণ উপরের দিকে।
- **ঘ:** ঘর্ষণ বাদ পড়েছে।

> স্থির থাকার শর্ত tanθ ≤ μₛ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$30° নত তলে একটি বস্তু পিছলে নামছে; গতীয় ঘর্ষণ সহগ 0.1। বস্তুর ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.05 m/s²"},{"key":"b","text":"4.9 m/s²"},{"key":"c","text":"5.75 m/s²"},{"key":"d","text":"8 m/s²"}]$j$::jsonb, 'engine:AP1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 4) and not exists (select 1 from questions x where x.body = $j$30° নত তলে একটি বস্তু পিছলে নামছে; গতীয় ঘর্ষণ সহগ 0.1। বস্তুর ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a = g(sinθ − μcosθ) = 9.8(sin30° − 0.1×cos30°)।
≈ 4.05 m/s²।

অন্যগুলো কেন নয়:
- **খ:** ঘর্ষণ বাদ পড়েছে।
- **গ:** নামার সময় ঘর্ষণ উপরের দিকে।
- **ঘ:** ঢাল বরাবর উপাংশ mg sinθ।

> স্থির থাকার শর্ত tanθ ≤ μₛ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.4.3.t001', pg_temp.tid('phy1', 4, 3), 'template', 4, 'admission', 'bn', $j${"kind":"template","id":"AP1.4.3.t001","topic":3,"level":4,"vars":{"m1":{"set":[1,2,3]},"m2":{"set":[4,5,6]},"u1":{"set":[6,8,10]}},"variants":[{"stems":["{m1} kg ভরের একটি বল {u1} m/s বেগে স্থির {m2} kg ভরের বলকে সোজাসুজি স্থিতিস্থাপক ধাক্কা দিল। ধাক্কার পর দ্বিতীয় বলের বেগ কত m/s?"],"answer":"2*m1*u1/(m1 + m2)","format":"r2","positive":true,"distractors":[{"expr":"m1*u1/(m1 + m2)","why":"এটা অস্থিতিস্থাপক সংঘর্ষে মিলিত বেগ।"},{"expr":"(m2 - m1)*u1/(m1 + m2)","why":"এটা প্রথম বলের বেগের মান।"},{"expr":"m1*u1/m2","why":"গতিশক্তিও সংরক্ষিত — সূত্রে 2m₁/(m₁ + m₂)।"}],"solution":["v₂ = 2m₁u₁/(m₁ + m₂) = 2×{m1}×{u1}/{=m1+m2|int}।","≈ {=2*m1*u1/(m1 + m2)|r2} m/s।"],"unit":"m/s"}],"concept":["সমান ভরের স্থিতিস্থাপক সংঘর্ষে বেগ অদলবদল হয়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি বল 8 m/s বেগে স্থির 4 kg ভরের বলকে সোজাসুজি স্থিতিস্থাপক ধাক্কা দিল। ধাক্কার পর দ্বিতীয় বলের বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"4 m/s"},{"key":"b","text":"5.33 m/s"},{"key":"c","text":"10.67 m/s"},{"key":"d","text":"2.67 m/s"}]$j$::jsonb, 'engine:AP1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 3) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি বল 8 m/s বেগে স্থির 4 kg ভরের বলকে সোজাসুজি স্থিতিস্থাপক ধাক্কা দিল। ধাক্কার পর দ্বিতীয় বলের বেগ কত m/s?$j$ and x.source_note = 'engine:AP1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v₂ = 2m₁u₁/(m₁ + m₂) = 2×2×8/6।
≈ 5.33 m/s।

অন্যগুলো কেন নয়:
- **ক:** গতিশক্তিও সংরক্ষিত — সূত্রে 2m₁/(m₁ + m₂)।
- **গ:** A common slip value — recheck each step.
- **ঘ:** এটা অস্থিতিস্থাপক সংঘর্ষে মিলিত বেগ।

> সমান ভরের স্থিতিস্থাপক সংঘর্ষে বেগ অদলবদল হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 kg ভরের একটি বল 10 m/s বেগে স্থির 4 kg ভরের বলকে সোজাসুজি স্থিতিস্থাপক ধাক্কা দিল। ধাক্কার পর দ্বিতীয় বলের বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"6 m/s"},{"key":"b","text":"4 m/s"},{"key":"c","text":"2 m/s"},{"key":"d","text":"2.5 m/s"}]$j$::jsonb, 'engine:AP1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 3) and not exists (select 1 from questions x where x.body = $j$1 kg ভরের একটি বল 10 m/s বেগে স্থির 4 kg ভরের বলকে সোজাসুজি স্থিতিস্থাপক ধাক্কা দিল। ধাক্কার পর দ্বিতীয় বলের বেগ কত m/s?$j$ and x.source_note = 'engine:AP1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v₂ = 2m₁u₁/(m₁ + m₂) = 2×1×10/5।
≈ 4 m/s।

অন্যগুলো কেন নয়:
- **ক:** এটা প্রথম বলের বেগের মান।
- **গ:** এটা অস্থিতিস্থাপক সংঘর্ষে মিলিত বেগ।
- **ঘ:** গতিশক্তিও সংরক্ষিত — সূত্রে 2m₁/(m₁ + m₂)।

> সমান ভরের স্থিতিস্থাপক সংঘর্ষে বেগ অদলবদল হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি বল 8 m/s বেগে স্থির 6 kg ভরের বলকে সোজাসুজি স্থিতিস্থাপক ধাক্কা দিল। ধাক্কার পর দ্বিতীয় বলের বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"4 m/s"},{"key":"b","text":"8 m/s"},{"key":"c","text":"2.67 m/s"},{"key":"d","text":"2 m/s"}]$j$::jsonb, 'engine:AP1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 3) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি বল 8 m/s বেগে স্থির 6 kg ভরের বলকে সোজাসুজি স্থিতিস্থাপক ধাক্কা দিল। ধাক্কার পর দ্বিতীয় বলের বেগ কত m/s?$j$ and x.source_note = 'engine:AP1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v₂ = 2m₁u₁/(m₁ + m₂) = 2×2×8/8।
≈ 4 m/s।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** গতিশক্তিও সংরক্ষিত — সূত্রে 2m₁/(m₁ + m₂)।
- **ঘ:** এটা অস্থিতিস্থাপক সংঘর্ষে মিলিত বেগ।

> সমান ভরের স্থিতিস্থাপক সংঘর্ষে বেগ অদলবদল হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 kg ভরের একটি বল 6 m/s বেগে স্থির 6 kg ভরের বলকে সোজাসুজি স্থিতিস্থাপক ধাক্কা দিল। ধাক্কার পর দ্বিতীয় বলের বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"8 m/s"},{"key":"b","text":"3 m/s"},{"key":"c","text":"4 m/s"},{"key":"d","text":"2 m/s"}]$j$::jsonb, 'engine:AP1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 3) and not exists (select 1 from questions x where x.body = $j$3 kg ভরের একটি বল 6 m/s বেগে স্থির 6 kg ভরের বলকে সোজাসুজি স্থিতিস্থাপক ধাক্কা দিল। ধাক্কার পর দ্বিতীয় বলের বেগ কত m/s?$j$ and x.source_note = 'engine:AP1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v₂ = 2m₁u₁/(m₁ + m₂) = 2×3×6/9।
≈ 4 m/s।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** গতিশক্তিও সংরক্ষিত — সূত্রে 2m₁/(m₁ + m₂)।
- **ঘ:** এটা অস্থিতিস্থাপক সংঘর্ষে মিলিত বেগ।

> সমান ভরের স্থিতিস্থাপক সংঘর্ষে বেগ অদলবদল হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 kg ভরের একটি বল 8 m/s বেগে স্থির 4 kg ভরের বলকে সোজাসুজি স্থিতিস্থাপক ধাক্কা দিল। ধাক্কার পর দ্বিতীয় বলের বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"3.2 m/s"},{"key":"b","text":"4.8 m/s"},{"key":"c","text":"2 m/s"},{"key":"d","text":"1.6 m/s"}]$j$::jsonb, 'engine:AP1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 3) and not exists (select 1 from questions x where x.body = $j$1 kg ভরের একটি বল 8 m/s বেগে স্থির 4 kg ভরের বলকে সোজাসুজি স্থিতিস্থাপক ধাক্কা দিল। ধাক্কার পর দ্বিতীয় বলের বেগ কত m/s?$j$ and x.source_note = 'engine:AP1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v₂ = 2m₁u₁/(m₁ + m₂) = 2×1×8/5।
≈ 3.2 m/s।

অন্যগুলো কেন নয়:
- **খ:** এটা প্রথম বলের বেগের মান।
- **গ:** গতিশক্তিও সংরক্ষিত — সূত্রে 2m₁/(m₁ + m₂)।
- **ঘ:** এটা অস্থিতিস্থাপক সংঘর্ষে মিলিত বেগ।

> সমান ভরের স্থিতিস্থাপক সংঘর্ষে বেগ অদলবদল হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি বল 8 m/s বেগে স্থির 6 kg ভরের বলকে সোজাসুজি স্থিতিস্থাপক ধাক্কা দিল। ধাক্কার পর দ্বিতীয় বলের বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"8 m/s"},{"key":"b","text":"2.67 m/s"},{"key":"c","text":"2 m/s"},{"key":"d","text":"4 m/s"}]$j$::jsonb, 'engine:AP1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 3) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি বল 8 m/s বেগে স্থির 6 kg ভরের বলকে সোজাসুজি স্থিতিস্থাপক ধাক্কা দিল। ধাক্কার পর দ্বিতীয় বলের বেগ কত m/s?$j$ and x.source_note = 'engine:AP1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v₂ = 2m₁u₁/(m₁ + m₂) = 2×2×8/8।
≈ 4 m/s।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** গতিশক্তিও সংরক্ষিত — সূত্রে 2m₁/(m₁ + m₂)।
- **গ:** এটা অস্থিতিস্থাপক সংঘর্ষে মিলিত বেগ।

> সমান ভরের স্থিতিস্থাপক সংঘর্ষে বেগ অদলবদল হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 kg ভরের একটি বল 6 m/s বেগে স্থির 5 kg ভরের বলকে সোজাসুজি স্থিতিস্থাপক ধাক্কা দিল। ধাক্কার পর দ্বিতীয় বলের বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"4 m/s"},{"key":"b","text":"1 m/s"},{"key":"c","text":"1.2 m/s"},{"key":"d","text":"2 m/s"}]$j$::jsonb, 'engine:AP1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 3) and not exists (select 1 from questions x where x.body = $j$1 kg ভরের একটি বল 6 m/s বেগে স্থির 5 kg ভরের বলকে সোজাসুজি স্থিতিস্থাপক ধাক্কা দিল। ধাক্কার পর দ্বিতীয় বলের বেগ কত m/s?$j$ and x.source_note = 'engine:AP1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v₂ = 2m₁u₁/(m₁ + m₂) = 2×1×6/6।
≈ 2 m/s।

অন্যগুলো কেন নয়:
- **ক:** এটা প্রথম বলের বেগের মান।
- **খ:** এটা অস্থিতিস্থাপক সংঘর্ষে মিলিত বেগ।
- **গ:** গতিশক্তিও সংরক্ষিত — সূত্রে 2m₁/(m₁ + m₂)।

> সমান ভরের স্থিতিস্থাপক সংঘর্ষে বেগ অদলবদল হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 kg ভরের একটি বল 10 m/s বেগে স্থির 4 kg ভরের বলকে সোজাসুজি স্থিতিস্থাপক ধাক্কা দিল। ধাক্কার পর দ্বিতীয় বলের বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"1.43 m/s"},{"key":"b","text":"4.29 m/s"},{"key":"c","text":"7.5 m/s"},{"key":"d","text":"8.57 m/s"}]$j$::jsonb, 'engine:AP1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 3) and not exists (select 1 from questions x where x.body = $j$3 kg ভরের একটি বল 10 m/s বেগে স্থির 4 kg ভরের বলকে সোজাসুজি স্থিতিস্থাপক ধাক্কা দিল। ধাক্কার পর দ্বিতীয় বলের বেগ কত m/s?$j$ and x.source_note = 'engine:AP1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v₂ = 2m₁u₁/(m₁ + m₂) = 2×3×10/7।
≈ 8.57 m/s।

অন্যগুলো কেন নয়:
- **ক:** এটা প্রথম বলের বেগের মান।
- **খ:** এটা অস্থিতিস্থাপক সংঘর্ষে মিলিত বেগ।
- **গ:** গতিশক্তিও সংরক্ষিত — সূত্রে 2m₁/(m₁ + m₂)।

> সমান ভরের স্থিতিস্থাপক সংঘর্ষে বেগ অদলবদল হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 kg ভরের একটি বল 6 m/s বেগে স্থির 4 kg ভরের বলকে সোজাসুজি স্থিতিস্থাপক ধাক্কা দিল। ধাক্কার পর দ্বিতীয় বলের বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"1.2 m/s"},{"key":"b","text":"1.5 m/s"},{"key":"c","text":"3.6 m/s"},{"key":"d","text":"2.4 m/s"}]$j$::jsonb, 'engine:AP1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 3) and not exists (select 1 from questions x where x.body = $j$1 kg ভরের একটি বল 6 m/s বেগে স্থির 4 kg ভরের বলকে সোজাসুজি স্থিতিস্থাপক ধাক্কা দিল। ধাক্কার পর দ্বিতীয় বলের বেগ কত m/s?$j$ and x.source_note = 'engine:AP1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v₂ = 2m₁u₁/(m₁ + m₂) = 2×1×6/5।
≈ 2.4 m/s।

অন্যগুলো কেন নয়:
- **ক:** এটা অস্থিতিস্থাপক সংঘর্ষে মিলিত বেগ।
- **খ:** গতিশক্তিও সংরক্ষিত — সূত্রে 2m₁/(m₁ + m₂)।
- **গ:** এটা প্রথম বলের বেগের মান।

> সমান ভরের স্থিতিস্থাপক সংঘর্ষে বেগ অদলবদল হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 kg ভরের একটি বল 10 m/s বেগে স্থির 4 kg ভরের বলকে সোজাসুজি স্থিতিস্থাপক ধাক্কা দিল। ধাক্কার পর দ্বিতীয় বলের বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"4 m/s"},{"key":"b","text":"2 m/s"},{"key":"c","text":"2.5 m/s"},{"key":"d","text":"6 m/s"}]$j$::jsonb, 'engine:AP1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 3) and not exists (select 1 from questions x where x.body = $j$1 kg ভরের একটি বল 10 m/s বেগে স্থির 4 kg ভরের বলকে সোজাসুজি স্থিতিস্থাপক ধাক্কা দিল। ধাক্কার পর দ্বিতীয় বলের বেগ কত m/s?$j$ and x.source_note = 'engine:AP1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v₂ = 2m₁u₁/(m₁ + m₂) = 2×1×10/5।
≈ 4 m/s।

অন্যগুলো কেন নয়:
- **খ:** এটা অস্থিতিস্থাপক সংঘর্ষে মিলিত বেগ।
- **গ:** গতিশক্তিও সংরক্ষিত — সূত্রে 2m₁/(m₁ + m₂)।
- **ঘ:** এটা প্রথম বলের বেগের মান।

> সমান ভরের স্থিতিস্থাপক সংঘর্ষে বেগ অদলবদল হয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.4.3.t002', pg_temp.tid('phy1', 4, 3), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.4.3.t002","topic":3,"level":3,"vars":{"m1":{"set":[2,3,4]},"m2":{"set":[1,2,6]},"u1":{"set":[5,8,10]},"u2":{"set":[1,2]}},"variants":[{"stems":["{m1} kg ভরের একটি বস্তু {u1} m/s বেগে একই দিকে {u2} m/s বেগে চলমান {m2} kg ভরের বস্তুর সাথে ধাক্কা খেয়ে জুড়ে গেল। সংঘর্ষে কত J গতিশক্তি হারাবে?"],"answer":"m1*m2*(u1 - u2)^2/(2*(m1 + m2))","format":"r2","positive":true,"distractors":[{"expr":"(m1*u1*u1 + m2*u2*u2)/2","why":"এটা মোট আদি গতিশক্তি।"},{"expr":"m1*m2*(u1 + u2)^2/(2*(m1 + m2))","why":"একই দিকে — আপেক্ষিক বেগ u₁ − u₂।"},{"expr":"m1*m2*(u1 - u2)^2/(m1 + m2)","why":"সূত্রে ½ আছে।"}],"solution":["মিলিত বেগ v = ({m1}×{u1} + {m2}×{u2})/{=m1+m2|int} ≈ {=(m1*u1 + m2*u2)/(m1 + m2)|r2} m/s।","ক্ষয় = m₁m₂(u₁ − u₂)²/[2(m₁ + m₂)] ≈ {=m1*m2*(u1 - u2)^2/(2*(m1 + m2))|r2} J।"],"unit":"J"}],"concept":["পূর্ণ অস্থিতিস্থাপক সংঘর্ষে ভরবেগ সংরক্ষিত, গতিশক্তি নয়।"],"constraints":["m1 != m2"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 kg ভরের একটি বস্তু 8 m/s বেগে একই দিকে 2 m/s বেগে চলমান 6 kg ভরের বস্তুর সাথে ধাক্কা খেয়ে জুড়ে গেল। সংঘর্ষে কত J গতিশক্তি হারাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"100 J"},{"key":"b","text":"36 J"},{"key":"c","text":"72 J"},{"key":"d","text":"108 J"}]$j$::jsonb, 'engine:AP1.4.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 3) and not exists (select 1 from questions x where x.body = $j$3 kg ভরের একটি বস্তু 8 m/s বেগে একই দিকে 2 m/s বেগে চলমান 6 kg ভরের বস্তুর সাথে ধাক্কা খেয়ে জুড়ে গেল। সংঘর্ষে কত J গতিশক্তি হারাবে?$j$ and x.source_note = 'engine:AP1.4.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$মিলিত বেগ v = (3×8 + 6×2)/9 ≈ 4 m/s।
ক্ষয় = m₁m₂(u₁ − u₂)²/[2(m₁ + m₂)] ≈ 36 J।

অন্যগুলো কেন নয়:
- **ক:** একই দিকে — আপেক্ষিক বেগ u₁ − u₂।
- **গ:** সূত্রে ½ আছে।
- **ঘ:** এটা মোট আদি গতিশক্তি।

> পূর্ণ অস্থিতিস্থাপক সংঘর্ষে ভরবেগ সংরক্ষিত, গতিশক্তি নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 kg ভরের একটি বস্তু 5 m/s বেগে একই দিকে 2 m/s বেগে চলমান 2 kg ভরের বস্তুর সাথে ধাক্কা খেয়ে জুড়ে গেল। সংঘর্ষে কত J গতিশক্তি হারাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"54 J"},{"key":"b","text":"6 J"},{"key":"c","text":"32.67 J"},{"key":"d","text":"12 J"}]$j$::jsonb, 'engine:AP1.4.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 3) and not exists (select 1 from questions x where x.body = $j$4 kg ভরের একটি বস্তু 5 m/s বেগে একই দিকে 2 m/s বেগে চলমান 2 kg ভরের বস্তুর সাথে ধাক্কা খেয়ে জুড়ে গেল। সংঘর্ষে কত J গতিশক্তি হারাবে?$j$ and x.source_note = 'engine:AP1.4.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$মিলিত বেগ v = (4×5 + 2×2)/6 ≈ 4 m/s।
ক্ষয় = m₁m₂(u₁ − u₂)²/[2(m₁ + m₂)] ≈ 6 J।

অন্যগুলো কেন নয়:
- **ক:** এটা মোট আদি গতিশক্তি।
- **গ:** একই দিকে — আপেক্ষিক বেগ u₁ − u₂।
- **ঘ:** সূত্রে ½ আছে।

> পূর্ণ অস্থিতিস্থাপক সংঘর্ষে ভরবেগ সংরক্ষিত, গতিশক্তি নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 kg ভরের একটি বস্তু 8 m/s বেগে একই দিকে 2 m/s বেগে চলমান 6 kg ভরের বস্তুর সাথে ধাক্কা খেয়ে জুড়ে গেল। সংঘর্ষে কত J গতিশক্তি হারাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"100 J"},{"key":"b","text":"72 J"},{"key":"c","text":"108 J"},{"key":"d","text":"36 J"}]$j$::jsonb, 'engine:AP1.4.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 3) and not exists (select 1 from questions x where x.body = $j$3 kg ভরের একটি বস্তু 8 m/s বেগে একই দিকে 2 m/s বেগে চলমান 6 kg ভরের বস্তুর সাথে ধাক্কা খেয়ে জুড়ে গেল। সংঘর্ষে কত J গতিশক্তি হারাবে?$j$ and x.source_note = 'engine:AP1.4.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$মিলিত বেগ v = (3×8 + 6×2)/9 ≈ 4 m/s।
ক্ষয় = m₁m₂(u₁ − u₂)²/[2(m₁ + m₂)] ≈ 36 J।

অন্যগুলো কেন নয়:
- **ক:** একই দিকে — আপেক্ষিক বেগ u₁ − u₂।
- **খ:** সূত্রে ½ আছে।
- **গ:** এটা মোট আদি গতিশক্তি।

> পূর্ণ অস্থিতিস্থাপক সংঘর্ষে ভরবেগ সংরক্ষিত, গতিশক্তি নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি বস্তু 10 m/s বেগে একই দিকে 1 m/s বেগে চলমান 6 kg ভরের বস্তুর সাথে ধাক্কা খেয়ে জুড়ে গেল। সংঘর্ষে কত J গতিশক্তি হারাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"103 J"},{"key":"b","text":"121.5 J"},{"key":"c","text":"60.75 J"},{"key":"d","text":"90.75 J"}]$j$::jsonb, 'engine:AP1.4.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 3) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি বস্তু 10 m/s বেগে একই দিকে 1 m/s বেগে চলমান 6 kg ভরের বস্তুর সাথে ধাক্কা খেয়ে জুড়ে গেল। সংঘর্ষে কত J গতিশক্তি হারাবে?$j$ and x.source_note = 'engine:AP1.4.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$মিলিত বেগ v = (2×10 + 6×1)/8 ≈ 3.25 m/s।
ক্ষয় = m₁m₂(u₁ − u₂)²/[2(m₁ + m₂)] ≈ 60.75 J।

অন্যগুলো কেন নয়:
- **ক:** এটা মোট আদি গতিশক্তি।
- **খ:** সূত্রে ½ আছে।
- **ঘ:** একই দিকে — আপেক্ষিক বেগ u₁ − u₂।

> পূর্ণ অস্থিতিস্থাপক সংঘর্ষে ভরবেগ সংরক্ষিত, গতিশক্তি নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 kg ভরের একটি বস্তু 10 m/s বেগে একই দিকে 2 m/s বেগে চলমান 6 kg ভরের বস্তুর সাথে ধাক্কা খেয়ে জুড়ে গেল। সংঘর্ষে কত J গতিশক্তি হারাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"153.6 J"},{"key":"b","text":"212 J"},{"key":"c","text":"76.8 J"},{"key":"d","text":"172.8 J"}]$j$::jsonb, 'engine:AP1.4.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 3) and not exists (select 1 from questions x where x.body = $j$4 kg ভরের একটি বস্তু 10 m/s বেগে একই দিকে 2 m/s বেগে চলমান 6 kg ভরের বস্তুর সাথে ধাক্কা খেয়ে জুড়ে গেল। সংঘর্ষে কত J গতিশক্তি হারাবে?$j$ and x.source_note = 'engine:AP1.4.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$মিলিত বেগ v = (4×10 + 6×2)/10 ≈ 5.2 m/s।
ক্ষয় = m₁m₂(u₁ − u₂)²/[2(m₁ + m₂)] ≈ 76.8 J।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে ½ আছে।
- **খ:** এটা মোট আদি গতিশক্তি।
- **ঘ:** একই দিকে — আপেক্ষিক বেগ u₁ − u₂।

> পূর্ণ অস্থিতিস্থাপক সংঘর্ষে ভরবেগ সংরক্ষিত, গতিশক্তি নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি বস্তু 10 m/s বেগে একই দিকে 2 m/s বেগে চলমান 6 kg ভরের বস্তুর সাথে ধাক্কা খেয়ে জুড়ে গেল। সংঘর্ষে কত J গতিশক্তি হারাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"96 J"},{"key":"b","text":"108 J"},{"key":"c","text":"48 J"},{"key":"d","text":"112 J"}]$j$::jsonb, 'engine:AP1.4.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 3) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি বস্তু 10 m/s বেগে একই দিকে 2 m/s বেগে চলমান 6 kg ভরের বস্তুর সাথে ধাক্কা খেয়ে জুড়ে গেল। সংঘর্ষে কত J গতিশক্তি হারাবে?$j$ and x.source_note = 'engine:AP1.4.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$মিলিত বেগ v = (2×10 + 6×2)/8 ≈ 4 m/s।
ক্ষয় = m₁m₂(u₁ − u₂)²/[2(m₁ + m₂)] ≈ 48 J।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে ½ আছে।
- **খ:** একই দিকে — আপেক্ষিক বেগ u₁ − u₂।
- **ঘ:** এটা মোট আদি গতিশক্তি।

> পূর্ণ অস্থিতিস্থাপক সংঘর্ষে ভরবেগ সংরক্ষিত, গতিশক্তি নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি বস্তু 10 m/s বেগে একই দিকে 1 m/s বেগে চলমান 1 kg ভরের বস্তুর সাথে ধাক্কা খেয়ে জুড়ে গেল। সংঘর্ষে কত J গতিশক্তি হারাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"40.33 J"},{"key":"b","text":"27 J"},{"key":"c","text":"100.5 J"},{"key":"d","text":"54 J"}]$j$::jsonb, 'engine:AP1.4.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 3) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি বস্তু 10 m/s বেগে একই দিকে 1 m/s বেগে চলমান 1 kg ভরের বস্তুর সাথে ধাক্কা খেয়ে জুড়ে গেল। সংঘর্ষে কত J গতিশক্তি হারাবে?$j$ and x.source_note = 'engine:AP1.4.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$মিলিত বেগ v = (2×10 + 1×1)/3 ≈ 7 m/s।
ক্ষয় = m₁m₂(u₁ − u₂)²/[2(m₁ + m₂)] ≈ 27 J।

অন্যগুলো কেন নয়:
- **ক:** একই দিকে — আপেক্ষিক বেগ u₁ − u₂।
- **গ:** এটা মোট আদি গতিশক্তি।
- **ঘ:** সূত্রে ½ আছে।

> পূর্ণ অস্থিতিস্থাপক সংঘর্ষে ভরবেগ সংরক্ষিত, গতিশক্তি নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি বস্তু 5 m/s বেগে একই দিকে 2 m/s বেগে চলমান 6 kg ভরের বস্তুর সাথে ধাক্কা খেয়ে জুড়ে গেল। সংঘর্ষে কত J গতিশক্তি হারাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"37 J"},{"key":"b","text":"6.75 J"},{"key":"c","text":"13.5 J"},{"key":"d","text":"36.75 J"}]$j$::jsonb, 'engine:AP1.4.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 3) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি বস্তু 5 m/s বেগে একই দিকে 2 m/s বেগে চলমান 6 kg ভরের বস্তুর সাথে ধাক্কা খেয়ে জুড়ে গেল। সংঘর্ষে কত J গতিশক্তি হারাবে?$j$ and x.source_note = 'engine:AP1.4.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$মিলিত বেগ v = (2×5 + 6×2)/8 ≈ 2.75 m/s।
ক্ষয় = m₁m₂(u₁ − u₂)²/[2(m₁ + m₂)] ≈ 6.75 J।

অন্যগুলো কেন নয়:
- **ক:** এটা মোট আদি গতিশক্তি।
- **গ:** সূত্রে ½ আছে।
- **ঘ:** একই দিকে — আপেক্ষিক বেগ u₁ − u₂।

> পূর্ণ অস্থিতিস্থাপক সংঘর্ষে ভরবেগ সংরক্ষিত, গতিশক্তি নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি বস্তু 10 m/s বেগে একই দিকে 2 m/s বেগে চলমান 1 kg ভরের বস্তুর সাথে ধাক্কা খেয়ে জুড়ে গেল। সংঘর্ষে কত J গতিশক্তি হারাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"21.33 J"},{"key":"b","text":"102 J"},{"key":"c","text":"48 J"},{"key":"d","text":"42.67 J"}]$j$::jsonb, 'engine:AP1.4.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 3) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি বস্তু 10 m/s বেগে একই দিকে 2 m/s বেগে চলমান 1 kg ভরের বস্তুর সাথে ধাক্কা খেয়ে জুড়ে গেল। সংঘর্ষে কত J গতিশক্তি হারাবে?$j$ and x.source_note = 'engine:AP1.4.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$মিলিত বেগ v = (2×10 + 1×2)/3 ≈ 7.33 m/s।
ক্ষয় = m₁m₂(u₁ − u₂)²/[2(m₁ + m₂)] ≈ 21.33 J।

অন্যগুলো কেন নয়:
- **খ:** এটা মোট আদি গতিশক্তি।
- **গ:** একই দিকে — আপেক্ষিক বেগ u₁ − u₂।
- **ঘ:** সূত্রে ½ আছে।

> পূর্ণ অস্থিতিস্থাপক সংঘর্ষে ভরবেগ সংরক্ষিত, গতিশক্তি নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 kg ভরের একটি বস্তু 8 m/s বেগে একই দিকে 1 m/s বেগে চলমান 1 kg ভরের বস্তুর সাথে ধাক্কা খেয়ে জুড়ে গেল। সংঘর্ষে কত J গতিশক্তি হারাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"30.38 J"},{"key":"b","text":"18.38 J"},{"key":"c","text":"96.5 J"},{"key":"d","text":"36.75 J"}]$j$::jsonb, 'engine:AP1.4.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 3) and not exists (select 1 from questions x where x.body = $j$3 kg ভরের একটি বস্তু 8 m/s বেগে একই দিকে 1 m/s বেগে চলমান 1 kg ভরের বস্তুর সাথে ধাক্কা খেয়ে জুড়ে গেল। সংঘর্ষে কত J গতিশক্তি হারাবে?$j$ and x.source_note = 'engine:AP1.4.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$মিলিত বেগ v = (3×8 + 1×1)/4 ≈ 6.25 m/s।
ক্ষয় = m₁m₂(u₁ − u₂)²/[2(m₁ + m₂)] ≈ 18.38 J।

অন্যগুলো কেন নয়:
- **ক:** একই দিকে — আপেক্ষিক বেগ u₁ − u₂।
- **গ:** এটা মোট আদি গতিশক্তি।
- **ঘ:** সূত্রে ½ আছে।

> পূর্ণ অস্থিতিস্থাপক সংঘর্ষে ভরবেগ সংরক্ষিত, গতিশক্তি নয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.4.2.t001', pg_temp.tid('phy1', 4, 2), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.4.2.t001","topic":2,"level":3,"vars":{"m":{"set":[0.15,0.16]},"u":{"set":[20,25,30]},"v":{"set":[15,20]},"t":{"set":[0.01,0.02,0.05]}},"variants":[{"stems":["{m} kg ভরের একটি ক্রিকেট বল {u} m/s বেগে ব্যাটে লেগে {v} m/s বেগে ঠিক উল্টো দিকে ফিরে গেল। স্পর্শকাল {t} s হলে ব্যাটের গড় বল কত N?"],"answer":"m*(u + v)/t","format":"r0","positive":true,"distractors":[{"expr":"m*(u - v)/t","why":"দিক উল্টেছে — বেগ যোগ হবে।"},{"expr":"m*u/t","why":"ফিরতি বেগও হিসাব করো।"},{"expr":"m*(u + v)*t","why":"F = Δp/Δt।"}],"solution":["Δp = {m}×({u} + {v}) = {=m*(u + v)|r2} kg m/s।","F = Δp/t = {=m*(u + v)/t|r0} N।"],"unit":"N"}],"concept":["বলের ঘাত = ভরবেগের পরিবর্তন।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.16 kg ভরের একটি ক্রিকেট বল 30 m/s বেগে ব্যাটে লেগে 15 m/s বেগে ঠিক উল্টো দিকে ফিরে গেল। স্পর্শকাল 0.05 s হলে ব্যাটের গড় বল কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"288 N"},{"key":"b","text":"96 N"},{"key":"c","text":"48 N"},{"key":"d","text":"144 N"}]$j$::jsonb, 'engine:AP1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 2) and not exists (select 1 from questions x where x.body = $j$0.16 kg ভরের একটি ক্রিকেট বল 30 m/s বেগে ব্যাটে লেগে 15 m/s বেগে ঠিক উল্টো দিকে ফিরে গেল। স্পর্শকাল 0.05 s হলে ব্যাটের গড় বল কত N?$j$ and x.source_note = 'engine:AP1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Δp = 0.16×(30 + 15) = 7.2 kg m/s।
F = Δp/t = 144 N।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** ফিরতি বেগও হিসাব করো।
- **গ:** দিক উল্টেছে — বেগ যোগ হবে।

> বলের ঘাত = ভরবেগের পরিবর্তন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.16 kg ভরের একটি ক্রিকেট বল 25 m/s বেগে ব্যাটে লেগে 20 m/s বেগে ঠিক উল্টো দিকে ফিরে গেল। স্পর্শকাল 0.05 s হলে ব্যাটের গড় বল কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"16 N"},{"key":"b","text":"288 N"},{"key":"c","text":"80 N"},{"key":"d","text":"144 N"}]$j$::jsonb, 'engine:AP1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 2) and not exists (select 1 from questions x where x.body = $j$0.16 kg ভরের একটি ক্রিকেট বল 25 m/s বেগে ব্যাটে লেগে 20 m/s বেগে ঠিক উল্টো দিকে ফিরে গেল। স্পর্শকাল 0.05 s হলে ব্যাটের গড় বল কত N?$j$ and x.source_note = 'engine:AP1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Δp = 0.16×(25 + 20) = 7.2 kg m/s।
F = Δp/t = 144 N।

অন্যগুলো কেন নয়:
- **ক:** দিক উল্টেছে — বেগ যোগ হবে।
- **খ:** A common slip value — recheck each step.
- **গ:** ফিরতি বেগও হিসাব করো।

> বলের ঘাত = ভরবেগের পরিবর্তন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.15 kg ভরের একটি ক্রিকেট বল 30 m/s বেগে ব্যাটে লেগে 15 m/s বেগে ঠিক উল্টো দিকে ফিরে গেল। স্পর্শকাল 0.01 s হলে ব্যাটের গড় বল কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"225 N"},{"key":"b","text":"450 N"},{"key":"c","text":"1350 N"},{"key":"d","text":"675 N"}]$j$::jsonb, 'engine:AP1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 2) and not exists (select 1 from questions x where x.body = $j$0.15 kg ভরের একটি ক্রিকেট বল 30 m/s বেগে ব্যাটে লেগে 15 m/s বেগে ঠিক উল্টো দিকে ফিরে গেল। স্পর্শকাল 0.01 s হলে ব্যাটের গড় বল কত N?$j$ and x.source_note = 'engine:AP1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Δp = 0.15×(30 + 15) = 6.75 kg m/s।
F = Δp/t = 675 N।

অন্যগুলো কেন নয়:
- **ক:** দিক উল্টেছে — বেগ যোগ হবে।
- **খ:** ফিরতি বেগও হিসাব করো।
- **গ:** A common slip value — recheck each step.

> বলের ঘাত = ভরবেগের পরিবর্তন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.15 kg ভরের একটি ক্রিকেট বল 25 m/s বেগে ব্যাটে লেগে 20 m/s বেগে ঠিক উল্টো দিকে ফিরে গেল। স্পর্শকাল 0.05 s হলে ব্যাটের গড় বল কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"270 N"},{"key":"b","text":"15 N"},{"key":"c","text":"135 N"},{"key":"d","text":"75 N"}]$j$::jsonb, 'engine:AP1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 2) and not exists (select 1 from questions x where x.body = $j$0.15 kg ভরের একটি ক্রিকেট বল 25 m/s বেগে ব্যাটে লেগে 20 m/s বেগে ঠিক উল্টো দিকে ফিরে গেল। স্পর্শকাল 0.05 s হলে ব্যাটের গড় বল কত N?$j$ and x.source_note = 'engine:AP1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Δp = 0.15×(25 + 20) = 6.75 kg m/s।
F = Δp/t = 135 N।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** দিক উল্টেছে — বেগ যোগ হবে।
- **ঘ:** ফিরতি বেগও হিসাব করো।

> বলের ঘাত = ভরবেগের পরিবর্তন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.16 kg ভরের একটি ক্রিকেট বল 30 m/s বেগে ব্যাটে লেগে 15 m/s বেগে ঠিক উল্টো দিকে ফিরে গেল। স্পর্শকাল 0.02 s হলে ব্যাটের গড় বল কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"240 N"},{"key":"b","text":"720 N"},{"key":"c","text":"120 N"},{"key":"d","text":"360 N"}]$j$::jsonb, 'engine:AP1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 2) and not exists (select 1 from questions x where x.body = $j$0.16 kg ভরের একটি ক্রিকেট বল 30 m/s বেগে ব্যাটে লেগে 15 m/s বেগে ঠিক উল্টো দিকে ফিরে গেল। স্পর্শকাল 0.02 s হলে ব্যাটের গড় বল কত N?$j$ and x.source_note = 'engine:AP1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Δp = 0.16×(30 + 15) = 7.2 kg m/s।
F = Δp/t = 360 N।

অন্যগুলো কেন নয়:
- **ক:** ফিরতি বেগও হিসাব করো।
- **খ:** A common slip value — recheck each step.
- **গ:** দিক উল্টেছে — বেগ যোগ হবে।

> বলের ঘাত = ভরবেগের পরিবর্তন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.16 kg ভরের একটি ক্রিকেট বল 25 m/s বেগে ব্যাটে লেগে 20 m/s বেগে ঠিক উল্টো দিকে ফিরে গেল। স্পর্শকাল 0.01 s হলে ব্যাটের গড় বল কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"720 N"},{"key":"b","text":"1440 N"},{"key":"c","text":"400 N"},{"key":"d","text":"80 N"}]$j$::jsonb, 'engine:AP1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 2) and not exists (select 1 from questions x where x.body = $j$0.16 kg ভরের একটি ক্রিকেট বল 25 m/s বেগে ব্যাটে লেগে 20 m/s বেগে ঠিক উল্টো দিকে ফিরে গেল। স্পর্শকাল 0.01 s হলে ব্যাটের গড় বল কত N?$j$ and x.source_note = 'engine:AP1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Δp = 0.16×(25 + 20) = 7.2 kg m/s।
F = Δp/t = 720 N।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** ফিরতি বেগও হিসাব করো।
- **ঘ:** দিক উল্টেছে — বেগ যোগ হবে।

> বলের ঘাত = ভরবেগের পরিবর্তন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.16 kg ভরের একটি ক্রিকেট বল 25 m/s বেগে ব্যাটে লেগে 20 m/s বেগে ঠিক উল্টো দিকে ফিরে গেল। স্পর্শকাল 0.02 s হলে ব্যাটের গড় বল কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"40 N"},{"key":"b","text":"200 N"},{"key":"c","text":"360 N"},{"key":"d","text":"720 N"}]$j$::jsonb, 'engine:AP1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 2) and not exists (select 1 from questions x where x.body = $j$0.16 kg ভরের একটি ক্রিকেট বল 25 m/s বেগে ব্যাটে লেগে 20 m/s বেগে ঠিক উল্টো দিকে ফিরে গেল। স্পর্শকাল 0.02 s হলে ব্যাটের গড় বল কত N?$j$ and x.source_note = 'engine:AP1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Δp = 0.16×(25 + 20) = 7.2 kg m/s।
F = Δp/t = 360 N।

অন্যগুলো কেন নয়:
- **ক:** দিক উল্টেছে — বেগ যোগ হবে।
- **খ:** ফিরতি বেগও হিসাব করো।
- **ঘ:** A common slip value — recheck each step.

> বলের ঘাত = ভরবেগের পরিবর্তন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.15 kg ভরের একটি ক্রিকেট বল 30 m/s বেগে ব্যাটে লেগে 20 m/s বেগে ঠিক উল্টো দিকে ফিরে গেল। স্পর্শকাল 0.05 s হলে ব্যাটের গড় বল কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"300 N"},{"key":"b","text":"30 N"},{"key":"c","text":"90 N"},{"key":"d","text":"150 N"}]$j$::jsonb, 'engine:AP1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 2) and not exists (select 1 from questions x where x.body = $j$0.15 kg ভরের একটি ক্রিকেট বল 30 m/s বেগে ব্যাটে লেগে 20 m/s বেগে ঠিক উল্টো দিকে ফিরে গেল। স্পর্শকাল 0.05 s হলে ব্যাটের গড় বল কত N?$j$ and x.source_note = 'engine:AP1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Δp = 0.15×(30 + 20) = 7.5 kg m/s।
F = Δp/t = 150 N।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** দিক উল্টেছে — বেগ যোগ হবে।
- **গ:** ফিরতি বেগও হিসাব করো।

> বলের ঘাত = ভরবেগের পরিবর্তন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.16 kg ভরের একটি ক্রিকেট বল 20 m/s বেগে ব্যাটে লেগে 20 m/s বেগে ঠিক উল্টো দিকে ফিরে গেল। স্পর্শকাল 0.05 s হলে ব্যাটের গড় বল কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"256 N"},{"key":"b","text":"128 N"},{"key":"c","text":"64 N"},{"key":"d","text":"0 N"}]$j$::jsonb, 'engine:AP1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 2) and not exists (select 1 from questions x where x.body = $j$0.16 kg ভরের একটি ক্রিকেট বল 20 m/s বেগে ব্যাটে লেগে 20 m/s বেগে ঠিক উল্টো দিকে ফিরে গেল। স্পর্শকাল 0.05 s হলে ব্যাটের গড় বল কত N?$j$ and x.source_note = 'engine:AP1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Δp = 0.16×(20 + 20) = 6.4 kg m/s।
F = Δp/t = 128 N।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** ফিরতি বেগও হিসাব করো।
- **ঘ:** দিক উল্টেছে — বেগ যোগ হবে।

> বলের ঘাত = ভরবেগের পরিবর্তন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.15 kg ভরের একটি ক্রিকেট বল 25 m/s বেগে ব্যাটে লেগে 15 m/s বেগে ঠিক উল্টো দিকে ফিরে গেল। স্পর্শকাল 0.05 s হলে ব্যাটের গড় বল কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"30 N"},{"key":"b","text":"75 N"},{"key":"c","text":"240 N"},{"key":"d","text":"120 N"}]$j$::jsonb, 'engine:AP1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 2) and not exists (select 1 from questions x where x.body = $j$0.15 kg ভরের একটি ক্রিকেট বল 25 m/s বেগে ব্যাটে লেগে 15 m/s বেগে ঠিক উল্টো দিকে ফিরে গেল। স্পর্শকাল 0.05 s হলে ব্যাটের গড় বল কত N?$j$ and x.source_note = 'engine:AP1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Δp = 0.15×(25 + 15) = 6 kg m/s।
F = Δp/t = 120 N।

অন্যগুলো কেন নয়:
- **ক:** দিক উল্টেছে — বেগ যোগ হবে।
- **খ:** ফিরতি বেগও হিসাব করো।
- **গ:** A common slip value — recheck each step.

> বলের ঘাত = ভরবেগের পরিবর্তন।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.4.6.t001', pg_temp.tid('phy1', 4, 6), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.4.6.t001","topic":6,"level":3,"vars":{"v":{"set":[15,20,25]},"r":{"set":[50,100,150]}},"variants":[{"stems":["{r} m ব্যাসার্ধের একটি বাঁক {v} m/s বেগে নিরাপদে (ঘর্ষণ ছাড়া) পার হতে রাস্তার ব্যাংকিং কোণ কত ডিগ্রি হওয়া উচিত? (g = 9.8 m/s²)"],"answer":"atan(v*v/(r*9.8))","format":"r1","positive":true,"distractors":[{"expr":"atan(r*9.8/(v*v))","why":"tanθ = v²/rg।"},{"expr":"asin(v*v/(r*9.8))","why":"tan ব্যবহার করো।"},{"expr":"atan(v/(r*9.8))","why":"বেগের বর্গ লাগবে।"}],"solution":["tanθ = v²/(rg) = {v}²/({r}×9.8) ≈ {=v*v/(r*9.8)|r2}।","θ ≈ {=atan(v*v/(r*9.8))|r1}°।"],"unit":"°"}],"concept":["ব্যাংকিংয়ে অভিলম্ব প্রতিক্রিয়ার অনুভূমিক উপাংশ কেন্দ্রমুখী বল দেয়।"],"constraints":["v*v/(r*9.8) < 1"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 m ব্যাসার্ধের একটি বাঁক 15 m/s বেগে নিরাপদে (ঘর্ষণ ছাড়া) পার হতে রাস্তার ব্যাংকিং কোণ কত ডিগ্রি হওয়া উচিত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"65.3 °"},{"key":"b","text":"27.3 °"},{"key":"c","text":"24.7 °"},{"key":"d","text":"1.8 °"}]$j$::jsonb, 'engine:AP1.4.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 6) and not exists (select 1 from questions x where x.body = $j$50 m ব্যাসার্ধের একটি বাঁক 15 m/s বেগে নিরাপদে (ঘর্ষণ ছাড়া) পার হতে রাস্তার ব্যাংকিং কোণ কত ডিগ্রি হওয়া উচিত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$tanθ = v²/(rg) = 15²/(50×9.8) ≈ 0.46।
θ ≈ 24.7°।

অন্যগুলো কেন নয়:
- **ক:** tanθ = v²/rg।
- **খ:** tan ব্যবহার করো।
- **ঘ:** বেগের বর্গ লাগবে।

> ব্যাংকিংয়ে অভিলম্ব প্রতিক্রিয়ার অনুভূমিক উপাংশ কেন্দ্রমুখী বল দেয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 m ব্যাসার্ধের একটি বাঁক 15 m/s বেগে নিরাপদে (ঘর্ষণ ছাড়া) পার হতে রাস্তার ব্যাংকিং কোণ কত ডিগ্রি হওয়া উচিত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"13.3 °"},{"key":"b","text":"12.9 °"},{"key":"c","text":"77.1 °"},{"key":"d","text":"0.9 °"}]$j$::jsonb, 'engine:AP1.4.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 6) and not exists (select 1 from questions x where x.body = $j$100 m ব্যাসার্ধের একটি বাঁক 15 m/s বেগে নিরাপদে (ঘর্ষণ ছাড়া) পার হতে রাস্তার ব্যাংকিং কোণ কত ডিগ্রি হওয়া উচিত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$tanθ = v²/(rg) = 15²/(100×9.8) ≈ 0.23।
θ ≈ 12.9°।

অন্যগুলো কেন নয়:
- **ক:** tan ব্যবহার করো।
- **গ:** tanθ = v²/rg।
- **ঘ:** বেগের বর্গ লাগবে।

> ব্যাংকিংয়ে অভিলম্ব প্রতিক্রিয়ার অনুভূমিক উপাংশ কেন্দ্রমুখী বল দেয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$150 m ব্যাসার্ধের একটি বাঁক 20 m/s বেগে নিরাপদে (ঘর্ষণ ছাড়া) পার হতে রাস্তার ব্যাংকিং কোণ কত ডিগ্রি হওয়া উচিত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"15.2 °"},{"key":"b","text":"0.8 °"},{"key":"c","text":"15.8 °"},{"key":"d","text":"74.8 °"}]$j$::jsonb, 'engine:AP1.4.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 6) and not exists (select 1 from questions x where x.body = $j$150 m ব্যাসার্ধের একটি বাঁক 20 m/s বেগে নিরাপদে (ঘর্ষণ ছাড়া) পার হতে রাস্তার ব্যাংকিং কোণ কত ডিগ্রি হওয়া উচিত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$tanθ = v²/(rg) = 20²/(150×9.8) ≈ 0.27।
θ ≈ 15.2°।

অন্যগুলো কেন নয়:
- **খ:** বেগের বর্গ লাগবে।
- **গ:** tan ব্যবহার করো।
- **ঘ:** tanθ = v²/rg।

> ব্যাংকিংয়ে অভিলম্ব প্রতিক্রিয়ার অনুভূমিক উপাংশ কেন্দ্রমুখী বল দেয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 m ব্যাসার্ধের একটি বাঁক 20 m/s বেগে নিরাপদে (ঘর্ষণ ছাড়া) পার হতে রাস্তার ব্যাংকিং কোণ কত ডিগ্রি হওয়া উচিত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"67.8 °"},{"key":"b","text":"24.1 °"},{"key":"c","text":"1.2 °"},{"key":"d","text":"22.2 °"}]$j$::jsonb, 'engine:AP1.4.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 6) and not exists (select 1 from questions x where x.body = $j$100 m ব্যাসার্ধের একটি বাঁক 20 m/s বেগে নিরাপদে (ঘর্ষণ ছাড়া) পার হতে রাস্তার ব্যাংকিং কোণ কত ডিগ্রি হওয়া উচিত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$tanθ = v²/(rg) = 20²/(100×9.8) ≈ 0.41।
θ ≈ 22.2°।

অন্যগুলো কেন নয়:
- **ক:** tanθ = v²/rg।
- **খ:** tan ব্যবহার করো।
- **গ:** বেগের বর্গ লাগবে।

> ব্যাংকিংয়ে অভিলম্ব প্রতিক্রিয়ার অনুভূমিক উপাংশ কেন্দ্রমুখী বল দেয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$150 m ব্যাসার্ধের একটি বাঁক 25 m/s বেগে নিরাপদে (ঘর্ষণ ছাড়া) পার হতে রাস্তার ব্যাংকিং কোণ কত ডিগ্রি হওয়া উচিত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"67 °"},{"key":"b","text":"1 °"},{"key":"c","text":"23 °"},{"key":"d","text":"25.2 °"}]$j$::jsonb, 'engine:AP1.4.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 6) and not exists (select 1 from questions x where x.body = $j$150 m ব্যাসার্ধের একটি বাঁক 25 m/s বেগে নিরাপদে (ঘর্ষণ ছাড়া) পার হতে রাস্তার ব্যাংকিং কোণ কত ডিগ্রি হওয়া উচিত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$tanθ = v²/(rg) = 25²/(150×9.8) ≈ 0.43।
θ ≈ 23°।

অন্যগুলো কেন নয়:
- **ক:** tanθ = v²/rg।
- **খ:** বেগের বর্গ লাগবে।
- **ঘ:** tan ব্যবহার করো।

> ব্যাংকিংয়ে অভিলম্ব প্রতিক্রিয়ার অনুভূমিক উপাংশ কেন্দ্রমুখী বল দেয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 m ব্যাসার্ধের একটি বাঁক 20 m/s বেগে নিরাপদে (ঘর্ষণ ছাড়া) পার হতে রাস্তার ব্যাংকিং কোণ কত ডিগ্রি হওয়া উচিত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"22.2 °"},{"key":"b","text":"24.1 °"},{"key":"c","text":"1.2 °"},{"key":"d","text":"67.8 °"}]$j$::jsonb, 'engine:AP1.4.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 6) and not exists (select 1 from questions x where x.body = $j$100 m ব্যাসার্ধের একটি বাঁক 20 m/s বেগে নিরাপদে (ঘর্ষণ ছাড়া) পার হতে রাস্তার ব্যাংকিং কোণ কত ডিগ্রি হওয়া উচিত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$tanθ = v²/(rg) = 20²/(100×9.8) ≈ 0.41।
θ ≈ 22.2°।

অন্যগুলো কেন নয়:
- **খ:** tan ব্যবহার করো।
- **গ:** বেগের বর্গ লাগবে।
- **ঘ:** tanθ = v²/rg।

> ব্যাংকিংয়ে অভিলম্ব প্রতিক্রিয়ার অনুভূমিক উপাংশ কেন্দ্রমুখী বল দেয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 m ব্যাসার্ধের একটি বাঁক 20 m/s বেগে নিরাপদে (ঘর্ষণ ছাড়া) পার হতে রাস্তার ব্যাংকিং কোণ কত ডিগ্রি হওয়া উচিত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"39.2 °"},{"key":"b","text":"50.8 °"},{"key":"c","text":"54.7 °"},{"key":"d","text":"2.3 °"}]$j$::jsonb, 'engine:AP1.4.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 6) and not exists (select 1 from questions x where x.body = $j$50 m ব্যাসার্ধের একটি বাঁক 20 m/s বেগে নিরাপদে (ঘর্ষণ ছাড়া) পার হতে রাস্তার ব্যাংকিং কোণ কত ডিগ্রি হওয়া উচিত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$tanθ = v²/(rg) = 20²/(50×9.8) ≈ 0.82।
θ ≈ 39.2°।

অন্যগুলো কেন নয়:
- **খ:** tanθ = v²/rg।
- **গ:** tan ব্যবহার করো।
- **ঘ:** বেগের বর্গ লাগবে।

> ব্যাংকিংয়ে অভিলম্ব প্রতিক্রিয়ার অনুভূমিক উপাংশ কেন্দ্রমুখী বল দেয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 m ব্যাসার্ধের একটি বাঁক 15 m/s বেগে নিরাপদে (ঘর্ষণ ছাড়া) পার হতে রাস্তার ব্যাংকিং কোণ কত ডিগ্রি হওয়া উচিত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.8 °"},{"key":"b","text":"27.3 °"},{"key":"c","text":"65.3 °"},{"key":"d","text":"24.7 °"}]$j$::jsonb, 'engine:AP1.4.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 6) and not exists (select 1 from questions x where x.body = $j$50 m ব্যাসার্ধের একটি বাঁক 15 m/s বেগে নিরাপদে (ঘর্ষণ ছাড়া) পার হতে রাস্তার ব্যাংকিং কোণ কত ডিগ্রি হওয়া উচিত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$tanθ = v²/(rg) = 15²/(50×9.8) ≈ 0.46।
θ ≈ 24.7°।

অন্যগুলো কেন নয়:
- **ক:** বেগের বর্গ লাগবে।
- **খ:** tan ব্যবহার করো।
- **গ:** tanθ = v²/rg।

> ব্যাংকিংয়ে অভিলম্ব প্রতিক্রিয়ার অনুভূমিক উপাংশ কেন্দ্রমুখী বল দেয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 m ব্যাসার্ধের একটি বাঁক 20 m/s বেগে নিরাপদে (ঘর্ষণ ছাড়া) পার হতে রাস্তার ব্যাংকিং কোণ কত ডিগ্রি হওয়া উচিত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.3 °"},{"key":"b","text":"39.2 °"},{"key":"c","text":"50.8 °"},{"key":"d","text":"54.7 °"}]$j$::jsonb, 'engine:AP1.4.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 6) and not exists (select 1 from questions x where x.body = $j$50 m ব্যাসার্ধের একটি বাঁক 20 m/s বেগে নিরাপদে (ঘর্ষণ ছাড়া) পার হতে রাস্তার ব্যাংকিং কোণ কত ডিগ্রি হওয়া উচিত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$tanθ = v²/(rg) = 20²/(50×9.8) ≈ 0.82।
θ ≈ 39.2°।

অন্যগুলো কেন নয়:
- **ক:** বেগের বর্গ লাগবে।
- **গ:** tanθ = v²/rg।
- **ঘ:** tan ব্যবহার করো।

> ব্যাংকিংয়ে অভিলম্ব প্রতিক্রিয়ার অনুভূমিক উপাংশ কেন্দ্রমুখী বল দেয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 m ব্যাসার্ধের একটি বাঁক 20 m/s বেগে নিরাপদে (ঘর্ষণ ছাড়া) পার হতে রাস্তার ব্যাংকিং কোণ কত ডিগ্রি হওয়া উচিত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.2 °"},{"key":"b","text":"24.1 °"},{"key":"c","text":"22.2 °"},{"key":"d","text":"67.8 °"}]$j$::jsonb, 'engine:AP1.4.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 6) and not exists (select 1 from questions x where x.body = $j$100 m ব্যাসার্ধের একটি বাঁক 20 m/s বেগে নিরাপদে (ঘর্ষণ ছাড়া) পার হতে রাস্তার ব্যাংকিং কোণ কত ডিগ্রি হওয়া উচিত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$tanθ = v²/(rg) = 20²/(100×9.8) ≈ 0.41।
θ ≈ 22.2°।

অন্যগুলো কেন নয়:
- **ক:** বেগের বর্গ লাগবে।
- **খ:** tan ব্যবহার করো।
- **ঘ:** tanθ = v²/rg।

> ব্যাংকিংয়ে অভিলম্ব প্রতিক্রিয়ার অনুভূমিক উপাংশ কেন্দ্রমুখী বল দেয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.4.6.t002', pg_temp.tid('phy1', 4, 6), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.4.6.t002","topic":6,"level":3,"vars":{"mu":{"set":[0.3,0.4,0.5,0.6]},"r":{"set":[40,60,90]}},"variants":[{"stems":["সমতল রাস্তায় {r} m ব্যাসার্ধের বাঁকে টায়ার ও রাস্তার ঘর্ষণ সহগ {mu}। গাড়ি পিছলে না গিয়ে সর্বোচ্চ কত m/s বেগে বাঁক নিতে পারবে? (g = 9.8 m/s²)"],"answer":"sqrt(mu*r*9.8)","format":"r2","positive":true,"distractors":[{"expr":"mu*r*9.8","why":"বর্গমূল নিতে হবে।"},{"expr":"sqrt(r*9.8/mu)","why":"v² = μrg।"},{"expr":"sqrt(mu*r)","why":"g বাদ পড়েছে।"}],"solution":["mv²/r ≤ μmg → v = √(μrg) = √({mu}×{r}×9.8)।","≈ {=sqrt(mu*r*9.8)|r2} m/s।"],"unit":"m/s"}],"concept":["নিরাপদ বেগ ভরের উপর নির্ভর করে না।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সমতল রাস্তায় 60 m ব্যাসার্ধের বাঁকে টায়ার ও রাস্তার ঘর্ষণ সহগ 0.5। গাড়ি পিছলে না গিয়ে সর্বোচ্চ কত m/s বেগে বাঁক নিতে পারবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"17.15 m/s"},{"key":"b","text":"5.48 m/s"},{"key":"c","text":"34.29 m/s"},{"key":"d","text":"294 m/s"}]$j$::jsonb, 'engine:AP1.4.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 6) and not exists (select 1 from questions x where x.body = $j$সমতল রাস্তায় 60 m ব্যাসার্ধের বাঁকে টায়ার ও রাস্তার ঘর্ষণ সহগ 0.5। গাড়ি পিছলে না গিয়ে সর্বোচ্চ কত m/s বেগে বাঁক নিতে পারবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$mv²/r ≤ μmg → v = √(μrg) = √(0.5×60×9.8)।
≈ 17.15 m/s।

অন্যগুলো কেন নয়:
- **খ:** g বাদ পড়েছে।
- **গ:** v² = μrg।
- **ঘ:** বর্গমূল নিতে হবে।

> নিরাপদ বেগ ভরের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সমতল রাস্তায় 40 m ব্যাসার্ধের বাঁকে টায়ার ও রাস্তার ঘর্ষণ সহগ 0.3। গাড়ি পিছলে না গিয়ে সর্বোচ্চ কত m/s বেগে বাঁক নিতে পারবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10.84 m/s"},{"key":"b","text":"3.46 m/s"},{"key":"c","text":"36.15 m/s"},{"key":"d","text":"117.6 m/s"}]$j$::jsonb, 'engine:AP1.4.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 6) and not exists (select 1 from questions x where x.body = $j$সমতল রাস্তায় 40 m ব্যাসার্ধের বাঁকে টায়ার ও রাস্তার ঘর্ষণ সহগ 0.3। গাড়ি পিছলে না গিয়ে সর্বোচ্চ কত m/s বেগে বাঁক নিতে পারবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$mv²/r ≤ μmg → v = √(μrg) = √(0.3×40×9.8)।
≈ 10.84 m/s।

অন্যগুলো কেন নয়:
- **খ:** g বাদ পড়েছে।
- **গ:** v² = μrg।
- **ঘ:** বর্গমূল নিতে হবে।

> নিরাপদ বেগ ভরের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সমতল রাস্তায় 90 m ব্যাসার্ধের বাঁকে টায়ার ও রাস্তার ঘর্ষণ সহগ 0.5। গাড়ি পিছলে না গিয়ে সর্বোচ্চ কত m/s বেগে বাঁক নিতে পারবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"21 m/s"},{"key":"b","text":"42 m/s"},{"key":"c","text":"6.71 m/s"},{"key":"d","text":"441 m/s"}]$j$::jsonb, 'engine:AP1.4.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 6) and not exists (select 1 from questions x where x.body = $j$সমতল রাস্তায় 90 m ব্যাসার্ধের বাঁকে টায়ার ও রাস্তার ঘর্ষণ সহগ 0.5। গাড়ি পিছলে না গিয়ে সর্বোচ্চ কত m/s বেগে বাঁক নিতে পারবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$mv²/r ≤ μmg → v = √(μrg) = √(0.5×90×9.8)।
≈ 21 m/s।

অন্যগুলো কেন নয়:
- **খ:** v² = μrg।
- **গ:** g বাদ পড়েছে।
- **ঘ:** বর্গমূল নিতে হবে।

> নিরাপদ বেগ ভরের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সমতল রাস্তায় 90 m ব্যাসার্ধের বাঁকে টায়ার ও রাস্তার ঘর্ষণ সহগ 0.4। গাড়ি পিছলে না গিয়ে সর্বোচ্চ কত m/s বেগে বাঁক নিতে পারবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"46.96 m/s"},{"key":"b","text":"352.8 m/s"},{"key":"c","text":"6 m/s"},{"key":"d","text":"18.78 m/s"}]$j$::jsonb, 'engine:AP1.4.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 6) and not exists (select 1 from questions x where x.body = $j$সমতল রাস্তায় 90 m ব্যাসার্ধের বাঁকে টায়ার ও রাস্তার ঘর্ষণ সহগ 0.4। গাড়ি পিছলে না গিয়ে সর্বোচ্চ কত m/s বেগে বাঁক নিতে পারবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$mv²/r ≤ μmg → v = √(μrg) = √(0.4×90×9.8)।
≈ 18.78 m/s।

অন্যগুলো কেন নয়:
- **ক:** v² = μrg।
- **খ:** বর্গমূল নিতে হবে।
- **গ:** g বাদ পড়েছে।

> নিরাপদ বেগ ভরের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সমতল রাস্তায় 40 m ব্যাসার্ধের বাঁকে টায়ার ও রাস্তার ঘর্ষণ সহগ 0.3। গাড়ি পিছলে না গিয়ে সর্বোচ্চ কত m/s বেগে বাঁক নিতে পারবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10.84 m/s"},{"key":"b","text":"3.46 m/s"},{"key":"c","text":"117.6 m/s"},{"key":"d","text":"36.15 m/s"}]$j$::jsonb, 'engine:AP1.4.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 6) and not exists (select 1 from questions x where x.body = $j$সমতল রাস্তায় 40 m ব্যাসার্ধের বাঁকে টায়ার ও রাস্তার ঘর্ষণ সহগ 0.3। গাড়ি পিছলে না গিয়ে সর্বোচ্চ কত m/s বেগে বাঁক নিতে পারবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$mv²/r ≤ μmg → v = √(μrg) = √(0.3×40×9.8)।
≈ 10.84 m/s।

অন্যগুলো কেন নয়:
- **খ:** g বাদ পড়েছে।
- **গ:** বর্গমূল নিতে হবে।
- **ঘ:** v² = μrg।

> নিরাপদ বেগ ভরের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সমতল রাস্তায় 60 m ব্যাসার্ধের বাঁকে টায়ার ও রাস্তার ঘর্ষণ সহগ 0.4। গাড়ি পিছলে না গিয়ে সর্বোচ্চ কত m/s বেগে বাঁক নিতে পারবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"235.2 m/s"},{"key":"b","text":"38.34 m/s"},{"key":"c","text":"15.34 m/s"},{"key":"d","text":"4.9 m/s"}]$j$::jsonb, 'engine:AP1.4.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 6) and not exists (select 1 from questions x where x.body = $j$সমতল রাস্তায় 60 m ব্যাসার্ধের বাঁকে টায়ার ও রাস্তার ঘর্ষণ সহগ 0.4। গাড়ি পিছলে না গিয়ে সর্বোচ্চ কত m/s বেগে বাঁক নিতে পারবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$mv²/r ≤ μmg → v = √(μrg) = √(0.4×60×9.8)।
≈ 15.34 m/s।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নিতে হবে।
- **খ:** v² = μrg।
- **ঘ:** g বাদ পড়েছে।

> নিরাপদ বেগ ভরের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সমতল রাস্তায় 60 m ব্যাসার্ধের বাঁকে টায়ার ও রাস্তার ঘর্ষণ সহগ 0.4। গাড়ি পিছলে না গিয়ে সর্বোচ্চ কত m/s বেগে বাঁক নিতে পারবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"38.34 m/s"},{"key":"b","text":"235.2 m/s"},{"key":"c","text":"15.34 m/s"},{"key":"d","text":"4.9 m/s"}]$j$::jsonb, 'engine:AP1.4.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 6) and not exists (select 1 from questions x where x.body = $j$সমতল রাস্তায় 60 m ব্যাসার্ধের বাঁকে টায়ার ও রাস্তার ঘর্ষণ সহগ 0.4। গাড়ি পিছলে না গিয়ে সর্বোচ্চ কত m/s বেগে বাঁক নিতে পারবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$mv²/r ≤ μmg → v = √(μrg) = √(0.4×60×9.8)।
≈ 15.34 m/s।

অন্যগুলো কেন নয়:
- **ক:** v² = μrg।
- **খ:** বর্গমূল নিতে হবে।
- **ঘ:** g বাদ পড়েছে।

> নিরাপদ বেগ ভরের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সমতল রাস্তায় 90 m ব্যাসার্ধের বাঁকে টায়ার ও রাস্তার ঘর্ষণ সহগ 0.5। গাড়ি পিছলে না গিয়ে সর্বোচ্চ কত m/s বেগে বাঁক নিতে পারবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"441 m/s"},{"key":"b","text":"21 m/s"},{"key":"c","text":"6.71 m/s"},{"key":"d","text":"42 m/s"}]$j$::jsonb, 'engine:AP1.4.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 6) and not exists (select 1 from questions x where x.body = $j$সমতল রাস্তায় 90 m ব্যাসার্ধের বাঁকে টায়ার ও রাস্তার ঘর্ষণ সহগ 0.5। গাড়ি পিছলে না গিয়ে সর্বোচ্চ কত m/s বেগে বাঁক নিতে পারবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$mv²/r ≤ μmg → v = √(μrg) = √(0.5×90×9.8)।
≈ 21 m/s।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নিতে হবে।
- **গ:** g বাদ পড়েছে।
- **ঘ:** v² = μrg।

> নিরাপদ বেগ ভরের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সমতল রাস্তায় 90 m ব্যাসার্ধের বাঁকে টায়ার ও রাস্তার ঘর্ষণ সহগ 0.5। গাড়ি পিছলে না গিয়ে সর্বোচ্চ কত m/s বেগে বাঁক নিতে পারবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"42 m/s"},{"key":"b","text":"441 m/s"},{"key":"c","text":"6.71 m/s"},{"key":"d","text":"21 m/s"}]$j$::jsonb, 'engine:AP1.4.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 6) and not exists (select 1 from questions x where x.body = $j$সমতল রাস্তায় 90 m ব্যাসার্ধের বাঁকে টায়ার ও রাস্তার ঘর্ষণ সহগ 0.5। গাড়ি পিছলে না গিয়ে সর্বোচ্চ কত m/s বেগে বাঁক নিতে পারবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$mv²/r ≤ μmg → v = √(μrg) = √(0.5×90×9.8)।
≈ 21 m/s।

অন্যগুলো কেন নয়:
- **ক:** v² = μrg।
- **খ:** বর্গমূল নিতে হবে।
- **গ:** g বাদ পড়েছে।

> নিরাপদ বেগ ভরের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সমতল রাস্তায় 60 m ব্যাসার্ধের বাঁকে টায়ার ও রাস্তার ঘর্ষণ সহগ 0.6। গাড়ি পিছলে না গিয়ে সর্বোচ্চ কত m/s বেগে বাঁক নিতে পারবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"18.78 m/s"},{"key":"b","text":"31.3 m/s"},{"key":"c","text":"6 m/s"},{"key":"d","text":"352.8 m/s"}]$j$::jsonb, 'engine:AP1.4.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 6) and not exists (select 1 from questions x where x.body = $j$সমতল রাস্তায় 60 m ব্যাসার্ধের বাঁকে টায়ার ও রাস্তার ঘর্ষণ সহগ 0.6। গাড়ি পিছলে না গিয়ে সর্বোচ্চ কত m/s বেগে বাঁক নিতে পারবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$mv²/r ≤ μmg → v = √(μrg) = √(0.6×60×9.8)।
≈ 18.78 m/s।

অন্যগুলো কেন নয়:
- **খ:** v² = μrg।
- **গ:** g বাদ পড়েছে।
- **ঘ:** বর্গমূল নিতে হবে।

> নিরাপদ বেগ ভরের উপর নির্ভর করে না।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.4.7.t001', pg_temp.tid('phy1', 4, 7), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.4.7.t001","topic":7,"level":3,"vars":{"I1":{"set":[4,5,6]},"w1":{"set":[2,3,4]},"k":{"set":[2,3]}},"variants":[{"stems":["একজন নৃত্যশিল্পী হাত ছড়িয়ে {w1} rad/s কৌণিক বেগে ঘুরছে; জড়তার ভ্রামক {I1} kg m²। হাত গুটিয়ে নিলে জড়তার ভ্রামক {k} গুণ কমে যায়। নতুন কৌণিক বেগ কত rad/s?"],"answer":"w1*k","format":"r1","positive":true,"distractors":[{"expr":"w1/k","why":"I কমলে ω বাড়ে।"},{"expr":"w1*k*k","why":"কৌণিক ভরবেগ Iω সংরক্ষিত — ω শুধু k গুণ।"},{"expr":"w1","why":"কৌণিক ভরবেগ সংরক্ষণে ω বদলায়।"}],"solution":["I₁ω₁ = I₂ω₂, I₂ = {I1}/{k}।","ω₂ = {w1}×{k} = {=w1*k|r1} rad/s।"],"unit":"rad/s"}],"concept":["বাহ্যিক টর্ক না থাকলে কৌণিক ভরবেগ সংরক্ষিত।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন নৃত্যশিল্পী হাত ছড়িয়ে 2 rad/s কৌণিক বেগে ঘুরছে; জড়তার ভ্রামক 5 kg m²। হাত গুটিয়ে নিলে জড়তার ভ্রামক 3 গুণ কমে যায়। নতুন কৌণিক বেগ কত rad/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"18 rad/s"},{"key":"b","text":"0.7 rad/s"},{"key":"c","text":"2 rad/s"},{"key":"d","text":"6 rad/s"}]$j$::jsonb, 'engine:AP1.4.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 7) and not exists (select 1 from questions x where x.body = $j$একজন নৃত্যশিল্পী হাত ছড়িয়ে 2 rad/s কৌণিক বেগে ঘুরছে; জড়তার ভ্রামক 5 kg m²। হাত গুটিয়ে নিলে জড়তার ভ্রামক 3 গুণ কমে যায়। নতুন কৌণিক বেগ কত rad/s?$j$ and x.source_note = 'engine:AP1.4.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$I₁ω₁ = I₂ω₂, I₂ = 5/3।
ω₂ = 2×3 = 6 rad/s।

অন্যগুলো কেন নয়:
- **ক:** কৌণিক ভরবেগ Iω সংরক্ষিত — ω শুধু k গুণ।
- **খ:** I কমলে ω বাড়ে।
- **গ:** কৌণিক ভরবেগ সংরক্ষণে ω বদলায়।

> বাহ্যিক টর্ক না থাকলে কৌণিক ভরবেগ সংরক্ষিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন নৃত্যশিল্পী হাত ছড়িয়ে 4 rad/s কৌণিক বেগে ঘুরছে; জড়তার ভ্রামক 4 kg m²। হাত গুটিয়ে নিলে জড়তার ভ্রামক 2 গুণ কমে যায়। নতুন কৌণিক বেগ কত rad/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"16 rad/s"},{"key":"b","text":"4 rad/s"},{"key":"c","text":"2 rad/s"},{"key":"d","text":"8 rad/s"}]$j$::jsonb, 'engine:AP1.4.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 7) and not exists (select 1 from questions x where x.body = $j$একজন নৃত্যশিল্পী হাত ছড়িয়ে 4 rad/s কৌণিক বেগে ঘুরছে; জড়তার ভ্রামক 4 kg m²। হাত গুটিয়ে নিলে জড়তার ভ্রামক 2 গুণ কমে যায়। নতুন কৌণিক বেগ কত rad/s?$j$ and x.source_note = 'engine:AP1.4.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$I₁ω₁ = I₂ω₂, I₂ = 4/2।
ω₂ = 4×2 = 8 rad/s।

অন্যগুলো কেন নয়:
- **ক:** কৌণিক ভরবেগ Iω সংরক্ষিত — ω শুধু k গুণ।
- **খ:** কৌণিক ভরবেগ সংরক্ষণে ω বদলায়।
- **গ:** I কমলে ω বাড়ে।

> বাহ্যিক টর্ক না থাকলে কৌণিক ভরবেগ সংরক্ষিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন নৃত্যশিল্পী হাত ছড়িয়ে 4 rad/s কৌণিক বেগে ঘুরছে; জড়তার ভ্রামক 5 kg m²। হাত গুটিয়ে নিলে জড়তার ভ্রামক 3 গুণ কমে যায়। নতুন কৌণিক বেগ কত rad/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.3 rad/s"},{"key":"b","text":"4 rad/s"},{"key":"c","text":"12 rad/s"},{"key":"d","text":"36 rad/s"}]$j$::jsonb, 'engine:AP1.4.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 7) and not exists (select 1 from questions x where x.body = $j$একজন নৃত্যশিল্পী হাত ছড়িয়ে 4 rad/s কৌণিক বেগে ঘুরছে; জড়তার ভ্রামক 5 kg m²। হাত গুটিয়ে নিলে জড়তার ভ্রামক 3 গুণ কমে যায়। নতুন কৌণিক বেগ কত rad/s?$j$ and x.source_note = 'engine:AP1.4.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$I₁ω₁ = I₂ω₂, I₂ = 5/3।
ω₂ = 4×3 = 12 rad/s।

অন্যগুলো কেন নয়:
- **ক:** I কমলে ω বাড়ে।
- **খ:** কৌণিক ভরবেগ সংরক্ষণে ω বদলায়।
- **ঘ:** কৌণিক ভরবেগ Iω সংরক্ষিত — ω শুধু k গুণ।

> বাহ্যিক টর্ক না থাকলে কৌণিক ভরবেগ সংরক্ষিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন নৃত্যশিল্পী হাত ছড়িয়ে 3 rad/s কৌণিক বেগে ঘুরছে; জড়তার ভ্রামক 4 kg m²। হাত গুটিয়ে নিলে জড়তার ভ্রামক 3 গুণ কমে যায়। নতুন কৌণিক বেগ কত rad/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1 rad/s"},{"key":"b","text":"3 rad/s"},{"key":"c","text":"9 rad/s"},{"key":"d","text":"27 rad/s"}]$j$::jsonb, 'engine:AP1.4.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 7) and not exists (select 1 from questions x where x.body = $j$একজন নৃত্যশিল্পী হাত ছড়িয়ে 3 rad/s কৌণিক বেগে ঘুরছে; জড়তার ভ্রামক 4 kg m²। হাত গুটিয়ে নিলে জড়তার ভ্রামক 3 গুণ কমে যায়। নতুন কৌণিক বেগ কত rad/s?$j$ and x.source_note = 'engine:AP1.4.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$I₁ω₁ = I₂ω₂, I₂ = 4/3।
ω₂ = 3×3 = 9 rad/s।

অন্যগুলো কেন নয়:
- **ক:** I কমলে ω বাড়ে।
- **খ:** কৌণিক ভরবেগ সংরক্ষণে ω বদলায়।
- **ঘ:** কৌণিক ভরবেগ Iω সংরক্ষিত — ω শুধু k গুণ।

> বাহ্যিক টর্ক না থাকলে কৌণিক ভরবেগ সংরক্ষিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন নৃত্যশিল্পী হাত ছড়িয়ে 3 rad/s কৌণিক বেগে ঘুরছে; জড়তার ভ্রামক 5 kg m²। হাত গুটিয়ে নিলে জড়তার ভ্রামক 3 গুণ কমে যায়। নতুন কৌণিক বেগ কত rad/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"9 rad/s"},{"key":"b","text":"3 rad/s"},{"key":"c","text":"27 rad/s"},{"key":"d","text":"1 rad/s"}]$j$::jsonb, 'engine:AP1.4.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 7) and not exists (select 1 from questions x where x.body = $j$একজন নৃত্যশিল্পী হাত ছড়িয়ে 3 rad/s কৌণিক বেগে ঘুরছে; জড়তার ভ্রামক 5 kg m²। হাত গুটিয়ে নিলে জড়তার ভ্রামক 3 গুণ কমে যায়। নতুন কৌণিক বেগ কত rad/s?$j$ and x.source_note = 'engine:AP1.4.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$I₁ω₁ = I₂ω₂, I₂ = 5/3।
ω₂ = 3×3 = 9 rad/s।

অন্যগুলো কেন নয়:
- **খ:** কৌণিক ভরবেগ সংরক্ষণে ω বদলায়।
- **গ:** কৌণিক ভরবেগ Iω সংরক্ষিত — ω শুধু k গুণ।
- **ঘ:** I কমলে ω বাড়ে।

> বাহ্যিক টর্ক না থাকলে কৌণিক ভরবেগ সংরক্ষিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন নৃত্যশিল্পী হাত ছড়িয়ে 4 rad/s কৌণিক বেগে ঘুরছে; জড়তার ভ্রামক 4 kg m²। হাত গুটিয়ে নিলে জড়তার ভ্রামক 3 গুণ কমে যায়। নতুন কৌণিক বেগ কত rad/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"12 rad/s"},{"key":"b","text":"1.3 rad/s"},{"key":"c","text":"4 rad/s"},{"key":"d","text":"36 rad/s"}]$j$::jsonb, 'engine:AP1.4.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 7) and not exists (select 1 from questions x where x.body = $j$একজন নৃত্যশিল্পী হাত ছড়িয়ে 4 rad/s কৌণিক বেগে ঘুরছে; জড়তার ভ্রামক 4 kg m²। হাত গুটিয়ে নিলে জড়তার ভ্রামক 3 গুণ কমে যায়। নতুন কৌণিক বেগ কত rad/s?$j$ and x.source_note = 'engine:AP1.4.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$I₁ω₁ = I₂ω₂, I₂ = 4/3।
ω₂ = 4×3 = 12 rad/s।

অন্যগুলো কেন নয়:
- **খ:** I কমলে ω বাড়ে।
- **গ:** কৌণিক ভরবেগ সংরক্ষণে ω বদলায়।
- **ঘ:** কৌণিক ভরবেগ Iω সংরক্ষিত — ω শুধু k গুণ।

> বাহ্যিক টর্ক না থাকলে কৌণিক ভরবেগ সংরক্ষিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন নৃত্যশিল্পী হাত ছড়িয়ে 2 rad/s কৌণিক বেগে ঘুরছে; জড়তার ভ্রামক 5 kg m²। হাত গুটিয়ে নিলে জড়তার ভ্রামক 3 গুণ কমে যায়। নতুন কৌণিক বেগ কত rad/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2 rad/s"},{"key":"b","text":"18 rad/s"},{"key":"c","text":"0.7 rad/s"},{"key":"d","text":"6 rad/s"}]$j$::jsonb, 'engine:AP1.4.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 7) and not exists (select 1 from questions x where x.body = $j$একজন নৃত্যশিল্পী হাত ছড়িয়ে 2 rad/s কৌণিক বেগে ঘুরছে; জড়তার ভ্রামক 5 kg m²। হাত গুটিয়ে নিলে জড়তার ভ্রামক 3 গুণ কমে যায়। নতুন কৌণিক বেগ কত rad/s?$j$ and x.source_note = 'engine:AP1.4.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$I₁ω₁ = I₂ω₂, I₂ = 5/3।
ω₂ = 2×3 = 6 rad/s।

অন্যগুলো কেন নয়:
- **ক:** কৌণিক ভরবেগ সংরক্ষণে ω বদলায়।
- **খ:** কৌণিক ভরবেগ Iω সংরক্ষিত — ω শুধু k গুণ।
- **গ:** I কমলে ω বাড়ে।

> বাহ্যিক টর্ক না থাকলে কৌণিক ভরবেগ সংরক্ষিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন নৃত্যশিল্পী হাত ছড়িয়ে 2 rad/s কৌণিক বেগে ঘুরছে; জড়তার ভ্রামক 4 kg m²। হাত গুটিয়ে নিলে জড়তার ভ্রামক 3 গুণ কমে যায়। নতুন কৌণিক বেগ কত rad/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6 rad/s"},{"key":"b","text":"2 rad/s"},{"key":"c","text":"0.7 rad/s"},{"key":"d","text":"18 rad/s"}]$j$::jsonb, 'engine:AP1.4.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 7) and not exists (select 1 from questions x where x.body = $j$একজন নৃত্যশিল্পী হাত ছড়িয়ে 2 rad/s কৌণিক বেগে ঘুরছে; জড়তার ভ্রামক 4 kg m²। হাত গুটিয়ে নিলে জড়তার ভ্রামক 3 গুণ কমে যায়। নতুন কৌণিক বেগ কত rad/s?$j$ and x.source_note = 'engine:AP1.4.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$I₁ω₁ = I₂ω₂, I₂ = 4/3।
ω₂ = 2×3 = 6 rad/s।

অন্যগুলো কেন নয়:
- **খ:** কৌণিক ভরবেগ সংরক্ষণে ω বদলায়।
- **গ:** I কমলে ω বাড়ে।
- **ঘ:** কৌণিক ভরবেগ Iω সংরক্ষিত — ω শুধু k গুণ।

> বাহ্যিক টর্ক না থাকলে কৌণিক ভরবেগ সংরক্ষিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন নৃত্যশিল্পী হাত ছড়িয়ে 4 rad/s কৌণিক বেগে ঘুরছে; জড়তার ভ্রামক 5 kg m²। হাত গুটিয়ে নিলে জড়তার ভ্রামক 3 গুণ কমে যায়। নতুন কৌণিক বেগ কত rad/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.3 rad/s"},{"key":"b","text":"12 rad/s"},{"key":"c","text":"36 rad/s"},{"key":"d","text":"4 rad/s"}]$j$::jsonb, 'engine:AP1.4.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 7) and not exists (select 1 from questions x where x.body = $j$একজন নৃত্যশিল্পী হাত ছড়িয়ে 4 rad/s কৌণিক বেগে ঘুরছে; জড়তার ভ্রামক 5 kg m²। হাত গুটিয়ে নিলে জড়তার ভ্রামক 3 গুণ কমে যায়। নতুন কৌণিক বেগ কত rad/s?$j$ and x.source_note = 'engine:AP1.4.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$I₁ω₁ = I₂ω₂, I₂ = 5/3।
ω₂ = 4×3 = 12 rad/s।

অন্যগুলো কেন নয়:
- **ক:** I কমলে ω বাড়ে।
- **গ:** কৌণিক ভরবেগ Iω সংরক্ষিত — ω শুধু k গুণ।
- **ঘ:** কৌণিক ভরবেগ সংরক্ষণে ω বদলায়।

> বাহ্যিক টর্ক না থাকলে কৌণিক ভরবেগ সংরক্ষিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন নৃত্যশিল্পী হাত ছড়িয়ে 4 rad/s কৌণিক বেগে ঘুরছে; জড়তার ভ্রামক 4 kg m²। হাত গুটিয়ে নিলে জড়তার ভ্রামক 3 গুণ কমে যায়। নতুন কৌণিক বেগ কত rad/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"36 rad/s"},{"key":"b","text":"1.3 rad/s"},{"key":"c","text":"4 rad/s"},{"key":"d","text":"12 rad/s"}]$j$::jsonb, 'engine:AP1.4.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 7) and not exists (select 1 from questions x where x.body = $j$একজন নৃত্যশিল্পী হাত ছড়িয়ে 4 rad/s কৌণিক বেগে ঘুরছে; জড়তার ভ্রামক 4 kg m²। হাত গুটিয়ে নিলে জড়তার ভ্রামক 3 গুণ কমে যায়। নতুন কৌণিক বেগ কত rad/s?$j$ and x.source_note = 'engine:AP1.4.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$I₁ω₁ = I₂ω₂, I₂ = 4/3।
ω₂ = 4×3 = 12 rad/s।

অন্যগুলো কেন নয়:
- **ক:** কৌণিক ভরবেগ Iω সংরক্ষিত — ω শুধু k গুণ।
- **খ:** I কমলে ω বাড়ে।
- **গ:** কৌণিক ভরবেগ সংরক্ষণে ω বদলায়।

> বাহ্যিক টর্ক না থাকলে কৌণিক ভরবেগ সংরক্ষিত।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.4.8.t001', pg_temp.tid('phy1', 4, 8), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.4.8.t001","topic":8,"level":3,"vars":{"M":{"set":[2,4,5]},"R":{"set":[0.1,0.2,0.3]},"N":{"set":[60,120,300]}},"variants":[{"stems":["{M} kg ভর ও {R} m ব্যাসার্ধের একটি সুষম চাকতি (I = ½MR²) অক্ষের চারদিকে মিনিটে {N} বার ঘুরছে। এর ঘূর্ণন গতিশক্তি কত J?"],"answer":"0.25*M*R*R*(2*pi*N/60)^2","format":"r2","positive":true,"distractors":[{"expr":"0.5*M*R*R*(2*pi*N/60)^2","why":"I = ½MR², E = ½Iω² — দুটো ½।"},{"expr":"0.25*M*R*R*(2*pi*N)^2","why":"ω-এ মিনিট → সেকেন্ড।"},{"expr":"0.25*M*R*(2*pi*N/60)^2","why":"R² লাগবে।"}],"solution":["ω = 2π×{N}/60 ≈ {=2*pi*N/60|r2} rad/s; I = ½×{M}×{R}² = {=0.5*M*R*R|r2} kg m²।","E = ½Iω² ≈ {=0.25*M*R*R*(2*pi*N/60)^2|r2} J।"],"unit":"J"}],"concept":["ঘূর্ণন গতিশক্তি ½Iω² — রৈখিক ½mv²-এর অনুরূপ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভর ও 0.2 m ব্যাসার্ধের একটি সুষম চাকতি (I = ½MR²) অক্ষের চারদিকে মিনিটে 60 বার ঘুরছে। এর ঘূর্ণন গতিশক্তি কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.58 J"},{"key":"b","text":"3.95 J"},{"key":"c","text":"0.79 J"},{"key":"d","text":"2842.45 J"}]$j$::jsonb, 'engine:AP1.4.8.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 8) and not exists (select 1 from questions x where x.body = $j$2 kg ভর ও 0.2 m ব্যাসার্ধের একটি সুষম চাকতি (I = ½MR²) অক্ষের চারদিকে মিনিটে 60 বার ঘুরছে। এর ঘূর্ণন গতিশক্তি কত J?$j$ and x.source_note = 'engine:AP1.4.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ω = 2π×60/60 ≈ 6.28 rad/s; I = ½×2×0.2² = 0.04 kg m²।
E = ½Iω² ≈ 0.79 J।

অন্যগুলো কেন নয়:
- **ক:** I = ½MR², E = ½Iω² — দুটো ½।
- **খ:** R² লাগবে।
- **ঘ:** ω-এ মিনিট → সেকেন্ড।

> ঘূর্ণন গতিশক্তি ½Iω² — রৈখিক ½mv²-এর অনুরূপ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভর ও 0.2 m ব্যাসার্ধের একটি সুষম চাকতি (I = ½MR²) অক্ষের চারদিকে মিনিটে 120 বার ঘুরছে। এর ঘূর্ণন গতিশক্তি কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6.32 J"},{"key":"b","text":"11369.78 J"},{"key":"c","text":"15.79 J"},{"key":"d","text":"3.16 J"}]$j$::jsonb, 'engine:AP1.4.8.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 8) and not exists (select 1 from questions x where x.body = $j$2 kg ভর ও 0.2 m ব্যাসার্ধের একটি সুষম চাকতি (I = ½MR²) অক্ষের চারদিকে মিনিটে 120 বার ঘুরছে। এর ঘূর্ণন গতিশক্তি কত J?$j$ and x.source_note = 'engine:AP1.4.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ω = 2π×120/60 ≈ 12.57 rad/s; I = ½×2×0.2² = 0.04 kg m²।
E = ½Iω² ≈ 3.16 J।

অন্যগুলো কেন নয়:
- **ক:** I = ½MR², E = ½Iω² — দুটো ½।
- **খ:** ω-এ মিনিট → সেকেন্ড।
- **গ:** R² লাগবে।

> ঘূর্ণন গতিশক্তি ½Iω² — রৈখিক ½mv²-এর অনুরূপ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভর ও 0.3 m ব্যাসার্ধের একটি সুষম চাকতি (I = ½MR²) অক্ষের চারদিকে মিনিটে 120 বার ঘুরছে। এর ঘূর্ণন গতিশক্তি কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"25582.01 J"},{"key":"b","text":"7.11 J"},{"key":"c","text":"14.21 J"},{"key":"d","text":"23.69 J"}]$j$::jsonb, 'engine:AP1.4.8.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 8) and not exists (select 1 from questions x where x.body = $j$2 kg ভর ও 0.3 m ব্যাসার্ধের একটি সুষম চাকতি (I = ½MR²) অক্ষের চারদিকে মিনিটে 120 বার ঘুরছে। এর ঘূর্ণন গতিশক্তি কত J?$j$ and x.source_note = 'engine:AP1.4.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ω = 2π×120/60 ≈ 12.57 rad/s; I = ½×2×0.3² = 0.09 kg m²।
E = ½Iω² ≈ 7.11 J।

অন্যগুলো কেন নয়:
- **ক:** ω-এ মিনিট → সেকেন্ড।
- **গ:** I = ½MR², E = ½Iω² — দুটো ½।
- **ঘ:** R² লাগবে।

> ঘূর্ণন গতিশক্তি ½Iω² — রৈখিক ½mv²-এর অনুরূপ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 kg ভর ও 0.3 m ব্যাসার্ধের একটি সুষম চাকতি (I = ½MR²) অক্ষের চারদিকে মিনিটে 120 বার ঘুরছে। এর ঘূর্ণন গতিশক্তি কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"14.21 J"},{"key":"b","text":"28.42 J"},{"key":"c","text":"47.37 J"},{"key":"d","text":"51164.03 J"}]$j$::jsonb, 'engine:AP1.4.8.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 8) and not exists (select 1 from questions x where x.body = $j$4 kg ভর ও 0.3 m ব্যাসার্ধের একটি সুষম চাকতি (I = ½MR²) অক্ষের চারদিকে মিনিটে 120 বার ঘুরছে। এর ঘূর্ণন গতিশক্তি কত J?$j$ and x.source_note = 'engine:AP1.4.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ω = 2π×120/60 ≈ 12.57 rad/s; I = ½×4×0.3² = 0.18 kg m²।
E = ½Iω² ≈ 14.21 J।

অন্যগুলো কেন নয়:
- **খ:** I = ½MR², E = ½Iω² — দুটো ½।
- **গ:** R² লাগবে।
- **ঘ:** ω-এ মিনিট → সেকেন্ড।

> ঘূর্ণন গতিশক্তি ½Iω² — রৈখিক ½mv²-এর অনুরূপ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 kg ভর ও 0.3 m ব্যাসার্ধের একটি সুষম চাকতি (I = ½MR²) অক্ষের চারদিকে মিনিটে 120 বার ঘুরছে। এর ঘূর্ণন গতিশক্তি কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"51164.03 J"},{"key":"b","text":"14.21 J"},{"key":"c","text":"47.37 J"},{"key":"d","text":"28.42 J"}]$j$::jsonb, 'engine:AP1.4.8.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 8) and not exists (select 1 from questions x where x.body = $j$4 kg ভর ও 0.3 m ব্যাসার্ধের একটি সুষম চাকতি (I = ½MR²) অক্ষের চারদিকে মিনিটে 120 বার ঘুরছে। এর ঘূর্ণন গতিশক্তি কত J?$j$ and x.source_note = 'engine:AP1.4.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ω = 2π×120/60 ≈ 12.57 rad/s; I = ½×4×0.3² = 0.18 kg m²।
E = ½Iω² ≈ 14.21 J।

অন্যগুলো কেন নয়:
- **ক:** ω-এ মিনিট → সেকেন্ড।
- **গ:** R² লাগবে।
- **ঘ:** I = ½MR², E = ½Iω² — দুটো ½।

> ঘূর্ণন গতিশক্তি ½Iω² — রৈখিক ½mv²-এর অনুরূপ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 kg ভর ও 0.1 m ব্যাসার্ধের একটি সুষম চাকতি (I = ½MR²) অক্ষের চারদিকে মিনিটে 300 বার ঘুরছে। এর ঘূর্ণন গতিশক্তি কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"9.87 J"},{"key":"b","text":"19.74 J"},{"key":"c","text":"35530.58 J"},{"key":"d","text":"98.7 J"}]$j$::jsonb, 'engine:AP1.4.8.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 8) and not exists (select 1 from questions x where x.body = $j$4 kg ভর ও 0.1 m ব্যাসার্ধের একটি সুষম চাকতি (I = ½MR²) অক্ষের চারদিকে মিনিটে 300 বার ঘুরছে। এর ঘূর্ণন গতিশক্তি কত J?$j$ and x.source_note = 'engine:AP1.4.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ω = 2π×300/60 ≈ 31.42 rad/s; I = ½×4×0.1² = 0.02 kg m²।
E = ½Iω² ≈ 9.87 J।

অন্যগুলো কেন নয়:
- **খ:** I = ½MR², E = ½Iω² — দুটো ½।
- **গ:** ω-এ মিনিট → সেকেন্ড।
- **ঘ:** R² লাগবে।

> ঘূর্ণন গতিশক্তি ½Iω² — রৈখিক ½mv²-এর অনুরূপ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভর ও 0.3 m ব্যাসার্ধের একটি সুষম চাকতি (I = ½MR²) অক্ষের চারদিকে মিনিটে 300 বার ঘুরছে। এর ঘূর্ণন গতিশক্তি কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"44.41 J"},{"key":"b","text":"148.04 J"},{"key":"c","text":"159887.59 J"},{"key":"d","text":"88.83 J"}]$j$::jsonb, 'engine:AP1.4.8.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 8) and not exists (select 1 from questions x where x.body = $j$2 kg ভর ও 0.3 m ব্যাসার্ধের একটি সুষম চাকতি (I = ½MR²) অক্ষের চারদিকে মিনিটে 300 বার ঘুরছে। এর ঘূর্ণন গতিশক্তি কত J?$j$ and x.source_note = 'engine:AP1.4.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ω = 2π×300/60 ≈ 31.42 rad/s; I = ½×2×0.3² = 0.09 kg m²।
E = ½Iω² ≈ 44.41 J।

অন্যগুলো কেন নয়:
- **খ:** R² লাগবে।
- **গ:** ω-এ মিনিট → সেকেন্ড।
- **ঘ:** I = ½MR², E = ½Iω² — দুটো ½।

> ঘূর্ণন গতিশক্তি ½Iω² — রৈখিক ½mv²-এর অনুরূপ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভর ও 0.2 m ব্যাসার্ধের একটি সুষম চাকতি (I = ½MR²) অক্ষের চারদিকে মিনিটে 120 বার ঘুরছে। এর ঘূর্ণন গতিশক্তি কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6.32 J"},{"key":"b","text":"3.16 J"},{"key":"c","text":"15.79 J"},{"key":"d","text":"11369.78 J"}]$j$::jsonb, 'engine:AP1.4.8.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 8) and not exists (select 1 from questions x where x.body = $j$2 kg ভর ও 0.2 m ব্যাসার্ধের একটি সুষম চাকতি (I = ½MR²) অক্ষের চারদিকে মিনিটে 120 বার ঘুরছে। এর ঘূর্ণন গতিশক্তি কত J?$j$ and x.source_note = 'engine:AP1.4.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ω = 2π×120/60 ≈ 12.57 rad/s; I = ½×2×0.2² = 0.04 kg m²।
E = ½Iω² ≈ 3.16 J।

অন্যগুলো কেন নয়:
- **ক:** I = ½MR², E = ½Iω² — দুটো ½।
- **গ:** R² লাগবে।
- **ঘ:** ω-এ মিনিট → সেকেন্ড।

> ঘূর্ণন গতিশক্তি ½Iω² — রৈখিক ½mv²-এর অনুরূপ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 kg ভর ও 0.2 m ব্যাসার্ধের একটি সুষম চাকতি (I = ½MR²) অক্ষের চারদিকে মিনিটে 300 বার ঘুরছে। এর ঘূর্ণন গতিশক্তি কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"39.48 J"},{"key":"b","text":"78.96 J"},{"key":"c","text":"197.39 J"},{"key":"d","text":"142122.3 J"}]$j$::jsonb, 'engine:AP1.4.8.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 8) and not exists (select 1 from questions x where x.body = $j$4 kg ভর ও 0.2 m ব্যাসার্ধের একটি সুষম চাকতি (I = ½MR²) অক্ষের চারদিকে মিনিটে 300 বার ঘুরছে। এর ঘূর্ণন গতিশক্তি কত J?$j$ and x.source_note = 'engine:AP1.4.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ω = 2π×300/60 ≈ 31.42 rad/s; I = ½×4×0.2² = 0.08 kg m²।
E = ½Iω² ≈ 39.48 J।

অন্যগুলো কেন নয়:
- **খ:** I = ½MR², E = ½Iω² — দুটো ½।
- **গ:** R² লাগবে।
- **ঘ:** ω-এ মিনিট → সেকেন্ড।

> ঘূর্ণন গতিশক্তি ½Iω² — রৈখিক ½mv²-এর অনুরূপ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 kg ভর ও 0.2 m ব্যাসার্ধের একটি সুষম চাকতি (I = ½MR²) অক্ষের চারদিকে মিনিটে 300 বার ঘুরছে। এর ঘূর্ণন গতিশক্তি কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"177652.88 J"},{"key":"b","text":"246.74 J"},{"key":"c","text":"98.7 J"},{"key":"d","text":"49.35 J"}]$j$::jsonb, 'engine:AP1.4.8.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 8) and not exists (select 1 from questions x where x.body = $j$5 kg ভর ও 0.2 m ব্যাসার্ধের একটি সুষম চাকতি (I = ½MR²) অক্ষের চারদিকে মিনিটে 300 বার ঘুরছে। এর ঘূর্ণন গতিশক্তি কত J?$j$ and x.source_note = 'engine:AP1.4.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ω = 2π×300/60 ≈ 31.42 rad/s; I = ½×5×0.2² = 0.1 kg m²।
E = ½Iω² ≈ 49.35 J।

অন্যগুলো কেন নয়:
- **ক:** ω-এ মিনিট → সেকেন্ড।
- **খ:** R² লাগবে।
- **গ:** I = ½MR², E = ½Iω² — দুটো ½।

> ঘূর্ণন গতিশক্তি ½Iω² — রৈখিক ½mv²-এর অনুরূপ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.4.8.t002', pg_temp.tid('phy1', 4, 8), 'template', 4, 'admission', 'bn', $j${"kind":"template","id":"AP1.4.8.t002","topic":8,"level":4,"vars":{"th":{"set":[30,37,53]}},"variants":[{"stems":["একটি নিরেট চাকতি (I = ½MR²) {th}° নত তল বেয়ে পিছলে না গিয়ে গড়িয়ে নামছে। এর রৈখিক ত্বরণ কত m/s²? (g = 9.8 m/s²)"],"answer":"2*9.8*sin(th)/3","format":"r2","positive":true,"distractors":[{"expr":"9.8*sin(th)","why":"গড়ানোর সময় শক্তির অংশ ঘূর্ণনে যায়।"},{"expr":"9.8*sin(th)/2","why":"এটা বলয়ের (I = MR²) জন্য।"},{"expr":"5*9.8*sin(th)/7","why":"এটা নিরেট গোলকের জন্য।"}],"solution":["a = g sinθ/(1 + I/MR²) = g sinθ/(1 + ½)।","= ⅔ × 9.8 × sin{th}° ≈ {=2*9.8*sin(th)/3|r2} m/s²।"],"unit":"m/s²"}],"concept":["জড়তার ভ্রামক যত কম, গড়ানো তত দ্রুত — গোলক > চাকতি > বলয়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নিরেট চাকতি (I = ½MR²) 37° নত তল বেয়ে পিছলে না গিয়ে গড়িয়ে নামছে। এর রৈখিক ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"5.88 m/s²"},{"key":"b","text":"4.2 m/s²"},{"key":"c","text":"2.94 m/s²"},{"key":"d","text":"3.92 m/s²"}]$j$::jsonb, 'engine:AP1.4.8.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 8) and not exists (select 1 from questions x where x.body = $j$একটি নিরেট চাকতি (I = ½MR²) 37° নত তল বেয়ে পিছলে না গিয়ে গড়িয়ে নামছে। এর রৈখিক ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.8.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a = g sinθ/(1 + I/MR²) = g sinθ/(1 + ½)।
= ⅔ × 9.8 × sin37° ≈ 3.92 m/s²।

অন্যগুলো কেন নয়:
- **ক:** গড়ানোর সময় শক্তির অংশ ঘূর্ণনে যায়।
- **খ:** এটা নিরেট গোলকের জন্য।
- **গ:** এটা বলয়ের (I = MR²) জন্য।

> জড়তার ভ্রামক যত কম, গড়ানো তত দ্রুত — গোলক > চাকতি > বলয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নিরেট চাকতি (I = ½MR²) 53° নত তল বেয়ে পিছলে না গিয়ে গড়িয়ে নামছে। এর রৈখিক ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"7.84 m/s²"},{"key":"b","text":"5.23 m/s²"},{"key":"c","text":"5.6 m/s²"},{"key":"d","text":"3.92 m/s²"}]$j$::jsonb, 'engine:AP1.4.8.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 8) and not exists (select 1 from questions x where x.body = $j$একটি নিরেট চাকতি (I = ½MR²) 53° নত তল বেয়ে পিছলে না গিয়ে গড়িয়ে নামছে। এর রৈখিক ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.8.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a = g sinθ/(1 + I/MR²) = g sinθ/(1 + ½)।
= ⅔ × 9.8 × sin53° ≈ 5.23 m/s²।

অন্যগুলো কেন নয়:
- **ক:** গড়ানোর সময় শক্তির অংশ ঘূর্ণনে যায়।
- **গ:** এটা নিরেট গোলকের জন্য।
- **ঘ:** এটা বলয়ের (I = MR²) জন্য।

> জড়তার ভ্রামক যত কম, গড়ানো তত দ্রুত — গোলক > চাকতি > বলয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নিরেট চাকতি (I = ½MR²) 37° নত তল বেয়ে পিছলে না গিয়ে গড়িয়ে নামছে। এর রৈখিক ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"2.94 m/s²"},{"key":"b","text":"3.92 m/s²"},{"key":"c","text":"4.2 m/s²"},{"key":"d","text":"5.88 m/s²"}]$j$::jsonb, 'engine:AP1.4.8.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 8) and not exists (select 1 from questions x where x.body = $j$একটি নিরেট চাকতি (I = ½MR²) 37° নত তল বেয়ে পিছলে না গিয়ে গড়িয়ে নামছে। এর রৈখিক ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.8.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a = g sinθ/(1 + I/MR²) = g sinθ/(1 + ½)।
= ⅔ × 9.8 × sin37° ≈ 3.92 m/s²।

অন্যগুলো কেন নয়:
- **ক:** এটা বলয়ের (I = MR²) জন্য।
- **গ:** এটা নিরেট গোলকের জন্য।
- **ঘ:** গড়ানোর সময় শক্তির অংশ ঘূর্ণনে যায়।

> জড়তার ভ্রামক যত কম, গড়ানো তত দ্রুত — গোলক > চাকতি > বলয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নিরেট চাকতি (I = ½MR²) 30° নত তল বেয়ে পিছলে না গিয়ে গড়িয়ে নামছে। এর রৈখিক ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"3.5 m/s²"},{"key":"b","text":"4.9 m/s²"},{"key":"c","text":"3.27 m/s²"},{"key":"d","text":"2.45 m/s²"}]$j$::jsonb, 'engine:AP1.4.8.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 8) and not exists (select 1 from questions x where x.body = $j$একটি নিরেট চাকতি (I = ½MR²) 30° নত তল বেয়ে পিছলে না গিয়ে গড়িয়ে নামছে। এর রৈখিক ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.8.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$a = g sinθ/(1 + I/MR²) = g sinθ/(1 + ½)।
= ⅔ × 9.8 × sin30° ≈ 3.27 m/s²।

অন্যগুলো কেন নয়:
- **ক:** এটা নিরেট গোলকের জন্য।
- **খ:** গড়ানোর সময় শক্তির অংশ ঘূর্ণনে যায়।
- **ঘ:** এটা বলয়ের (I = MR²) জন্য।

> জড়তার ভ্রামক যত কম, গড়ানো তত দ্রুত — গোলক > চাকতি > বলয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নিরেট চাকতি (I = ½MR²) 30° নত তল বেয়ে পিছলে না গিয়ে গড়িয়ে নামছে। এর রৈখিক ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"2.45 m/s²"},{"key":"b","text":"4.9 m/s²"},{"key":"c","text":"3.5 m/s²"},{"key":"d","text":"3.27 m/s²"}]$j$::jsonb, 'engine:AP1.4.8.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 8) and not exists (select 1 from questions x where x.body = $j$একটি নিরেট চাকতি (I = ½MR²) 30° নত তল বেয়ে পিছলে না গিয়ে গড়িয়ে নামছে। এর রৈখিক ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.8.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a = g sinθ/(1 + I/MR²) = g sinθ/(1 + ½)।
= ⅔ × 9.8 × sin30° ≈ 3.27 m/s²।

অন্যগুলো কেন নয়:
- **ক:** এটা বলয়ের (I = MR²) জন্য।
- **খ:** গড়ানোর সময় শক্তির অংশ ঘূর্ণনে যায়।
- **গ:** এটা নিরেট গোলকের জন্য।

> জড়তার ভ্রামক যত কম, গড়ানো তত দ্রুত — গোলক > চাকতি > বলয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নিরেট চাকতি (I = ½MR²) 53° নত তল বেয়ে পিছলে না গিয়ে গড়িয়ে নামছে। এর রৈখিক ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"7.84 m/s²"},{"key":"b","text":"3.92 m/s²"},{"key":"c","text":"5.23 m/s²"},{"key":"d","text":"5.6 m/s²"}]$j$::jsonb, 'engine:AP1.4.8.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 8) and not exists (select 1 from questions x where x.body = $j$একটি নিরেট চাকতি (I = ½MR²) 53° নত তল বেয়ে পিছলে না গিয়ে গড়িয়ে নামছে। এর রৈখিক ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.8.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$a = g sinθ/(1 + I/MR²) = g sinθ/(1 + ½)।
= ⅔ × 9.8 × sin53° ≈ 5.23 m/s²।

অন্যগুলো কেন নয়:
- **ক:** গড়ানোর সময় শক্তির অংশ ঘূর্ণনে যায়।
- **খ:** এটা বলয়ের (I = MR²) জন্য।
- **ঘ:** এটা নিরেট গোলকের জন্য।

> জড়তার ভ্রামক যত কম, গড়ানো তত দ্রুত — গোলক > চাকতি > বলয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নিরেট চাকতি (I = ½MR²) 37° নত তল বেয়ে পিছলে না গিয়ে গড়িয়ে নামছে। এর রৈখিক ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"4.2 m/s²"},{"key":"b","text":"5.88 m/s²"},{"key":"c","text":"3.92 m/s²"},{"key":"d","text":"2.94 m/s²"}]$j$::jsonb, 'engine:AP1.4.8.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 8) and not exists (select 1 from questions x where x.body = $j$একটি নিরেট চাকতি (I = ½MR²) 37° নত তল বেয়ে পিছলে না গিয়ে গড়িয়ে নামছে। এর রৈখিক ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.8.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$a = g sinθ/(1 + I/MR²) = g sinθ/(1 + ½)।
= ⅔ × 9.8 × sin37° ≈ 3.92 m/s²।

অন্যগুলো কেন নয়:
- **ক:** এটা নিরেট গোলকের জন্য।
- **খ:** গড়ানোর সময় শক্তির অংশ ঘূর্ণনে যায়।
- **ঘ:** এটা বলয়ের (I = MR²) জন্য।

> জড়তার ভ্রামক যত কম, গড়ানো তত দ্রুত — গোলক > চাকতি > বলয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নিরেট চাকতি (I = ½MR²) 37° নত তল বেয়ে পিছলে না গিয়ে গড়িয়ে নামছে। এর রৈখিক ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"4.2 m/s²"},{"key":"b","text":"2.94 m/s²"},{"key":"c","text":"3.92 m/s²"},{"key":"d","text":"5.88 m/s²"}]$j$::jsonb, 'engine:AP1.4.8.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 8) and not exists (select 1 from questions x where x.body = $j$একটি নিরেট চাকতি (I = ½MR²) 37° নত তল বেয়ে পিছলে না গিয়ে গড়িয়ে নামছে। এর রৈখিক ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.8.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$a = g sinθ/(1 + I/MR²) = g sinθ/(1 + ½)।
= ⅔ × 9.8 × sin37° ≈ 3.92 m/s²।

অন্যগুলো কেন নয়:
- **ক:** এটা নিরেট গোলকের জন্য।
- **খ:** এটা বলয়ের (I = MR²) জন্য।
- **ঘ:** গড়ানোর সময় শক্তির অংশ ঘূর্ণনে যায়।

> জড়তার ভ্রামক যত কম, গড়ানো তত দ্রুত — গোলক > চাকতি > বলয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নিরেট চাকতি (I = ½MR²) 53° নত তল বেয়ে পিছলে না গিয়ে গড়িয়ে নামছে। এর রৈখিক ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"5.23 m/s²"},{"key":"b","text":"5.6 m/s²"},{"key":"c","text":"3.92 m/s²"},{"key":"d","text":"7.84 m/s²"}]$j$::jsonb, 'engine:AP1.4.8.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 8) and not exists (select 1 from questions x where x.body = $j$একটি নিরেট চাকতি (I = ½MR²) 53° নত তল বেয়ে পিছলে না গিয়ে গড়িয়ে নামছে। এর রৈখিক ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.8.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a = g sinθ/(1 + I/MR²) = g sinθ/(1 + ½)।
= ⅔ × 9.8 × sin53° ≈ 5.23 m/s²।

অন্যগুলো কেন নয়:
- **খ:** এটা নিরেট গোলকের জন্য।
- **গ:** এটা বলয়ের (I = MR²) জন্য।
- **ঘ:** গড়ানোর সময় শক্তির অংশ ঘূর্ণনে যায়।

> জড়তার ভ্রামক যত কম, গড়ানো তত দ্রুত — গোলক > চাকতি > বলয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নিরেট চাকতি (I = ½MR²) 53° নত তল বেয়ে পিছলে না গিয়ে গড়িয়ে নামছে। এর রৈখিক ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"5.23 m/s²"},{"key":"b","text":"3.92 m/s²"},{"key":"c","text":"7.84 m/s²"},{"key":"d","text":"5.6 m/s²"}]$j$::jsonb, 'engine:AP1.4.8.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 4, 8) and not exists (select 1 from questions x where x.body = $j$একটি নিরেট চাকতি (I = ½MR²) 53° নত তল বেয়ে পিছলে না গিয়ে গড়িয়ে নামছে। এর রৈখিক ত্বরণ কত m/s²? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.4.8.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a = g sinθ/(1 + I/MR²) = g sinθ/(1 + ½)।
= ⅔ × 9.8 × sin53° ≈ 5.23 m/s²।

অন্যগুলো কেন নয়:
- **খ:** এটা বলয়ের (I = MR²) জন্য।
- **গ:** গড়ানোর সময় শক্তির অংশ ঘূর্ণনে যায়।
- **ঘ:** এটা নিরেট গোলকের জন্য।

> জড়তার ভ্রামক যত কম, গড়ানো তত দ্রুত — গোলক > চাকতি > বলয়।$j$ from q;
