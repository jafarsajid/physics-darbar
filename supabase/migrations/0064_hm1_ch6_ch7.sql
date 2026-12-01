-- HSC Higher Math 1st paper ch6 (trigonometric ratios) + ch7 (associated angles, compound & multiple angles, triangles): engine items, snapshots, board CQs
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.6.1.t001', pg_temp.tid('hmath1', 6, 1), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HM1.6.1.t001","topic":1,"level":1,"vars":{"d":{"set":[30,45,60,120,135,150,210,270,300]}},"variants":[{"stems":["{d}° কে রেডিয়ানে প্রকাশ করো।"],"answer":"d*pi/180","format":"pi","positive":true,"distractors":[{"expr":"d*pi/360","why":"π রেডিয়ান = 180°।"},{"expr":"d/180","why":"π গুণ।"},{"expr":"d*pi/90","why":"180 দিয়ে ভাগ।"}],"solution":["রেডিয়ান = ডিগ্রি × π/180 = {d} × π/180।","= {=d*pi/180|pi}।"]}],"concept":["1 রেডিয়ান ≈ 57.3°।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$270° কে রেডিয়ানে প্রকাশ করো।$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{5\\pi}{2}$"},{"key":"b","text":"$\\frac{3\\pi}{2}$"},{"key":"c","text":"$\\frac{3\\pi}{4}$"},{"key":"d","text":"$3\\pi$"}]$j$::jsonb, 'engine:HM1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 1) and not exists (select 1 from questions x where x.body = $j$270° কে রেডিয়ানে প্রকাশ করো।$j$ and x.source_note = 'engine:HM1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$রেডিয়ান = ডিগ্রি × π/180 = 270 × π/180।
= $\frac{3\pi}{2}$।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** π রেডিয়ান = 180°।
- **ঘ:** 180 দিয়ে ভাগ।

> 1 রেডিয়ান ≈ 57.3°।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$120° কে রেডিয়ানে প্রকাশ করো।$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{4\\pi}{3}$"},{"key":"b","text":"$\\frac{5\\pi}{3}$"},{"key":"c","text":"$\\frac{\\pi}{3}$"},{"key":"d","text":"$\\frac{2\\pi}{3}$"}]$j$::jsonb, 'engine:HM1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 1) and not exists (select 1 from questions x where x.body = $j$120° কে রেডিয়ানে প্রকাশ করো।$j$ and x.source_note = 'engine:HM1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$রেডিয়ান = ডিগ্রি × π/180 = 120 × π/180।
= $\frac{2\pi}{3}$।

অন্যগুলো কেন নয়:
- **ক:** 180 দিয়ে ভাগ।
- **খ:** A common slip value — recheck each step.
- **গ:** π রেডিয়ান = 180°।

> 1 রেডিয়ান ≈ 57.3°।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60° কে রেডিয়ানে প্রকাশ করো।$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{\\pi}{6}$"},{"key":"b","text":"$\\frac{4\\pi}{3}$"},{"key":"c","text":"$\\frac{2\\pi}{3}$"},{"key":"d","text":"$\\frac{\\pi}{3}$"}]$j$::jsonb, 'engine:HM1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 1) and not exists (select 1 from questions x where x.body = $j$60° কে রেডিয়ানে প্রকাশ করো।$j$ and x.source_note = 'engine:HM1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$রেডিয়ান = ডিগ্রি × π/180 = 60 × π/180।
= $\frac{\pi}{3}$।

অন্যগুলো কেন নয়:
- **ক:** π রেডিয়ান = 180°।
- **খ:** A common slip value — recheck each step.
- **গ:** 180 দিয়ে ভাগ।

> 1 রেডিয়ান ≈ 57.3°।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$270° কে রেডিয়ানে প্রকাশ করো।$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{3\\pi}{2}$"},{"key":"b","text":"$\\frac{3\\pi}{4}$"},{"key":"c","text":"$\\frac{5\\pi}{2}$"},{"key":"d","text":"$3\\pi$"}]$j$::jsonb, 'engine:HM1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 1) and not exists (select 1 from questions x where x.body = $j$270° কে রেডিয়ানে প্রকাশ করো।$j$ and x.source_note = 'engine:HM1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$রেডিয়ান = ডিগ্রি × π/180 = 270 × π/180।
= $\frac{3\pi}{2}$।

অন্যগুলো কেন নয়:
- **খ:** π রেডিয়ান = 180°।
- **গ:** A common slip value — recheck each step.
- **ঘ:** 180 দিয়ে ভাগ।

> 1 রেডিয়ান ≈ 57.3°।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$150° কে রেডিয়ানে প্রকাশ করো।$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{5\\pi}{3}$"},{"key":"b","text":"$\\frac{11\\pi}{6}$"},{"key":"c","text":"$\\frac{5\\pi}{6}$"},{"key":"d","text":"$\\frac{5\\pi}{12}$"}]$j$::jsonb, 'engine:HM1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 1) and not exists (select 1 from questions x where x.body = $j$150° কে রেডিয়ানে প্রকাশ করো।$j$ and x.source_note = 'engine:HM1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$রেডিয়ান = ডিগ্রি × π/180 = 150 × π/180।
= $\frac{5\pi}{6}$।

অন্যগুলো কেন নয়:
- **ক:** 180 দিয়ে ভাগ।
- **খ:** A common slip value — recheck each step.
- **ঘ:** π রেডিয়ান = 180°।

> 1 রেডিয়ান ≈ 57.3°।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$270° কে রেডিয়ানে প্রকাশ করো।$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{5\\pi}{2}$"},{"key":"b","text":"$\\frac{3\\pi}{4}$"},{"key":"c","text":"$3\\pi$"},{"key":"d","text":"$\\frac{3\\pi}{2}$"}]$j$::jsonb, 'engine:HM1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 1) and not exists (select 1 from questions x where x.body = $j$270° কে রেডিয়ানে প্রকাশ করো।$j$ and x.source_note = 'engine:HM1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$রেডিয়ান = ডিগ্রি × π/180 = 270 × π/180।
= $\frac{3\pi}{2}$।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** π রেডিয়ান = 180°।
- **গ:** 180 দিয়ে ভাগ।

> 1 রেডিয়ান ≈ 57.3°।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$270° কে রেডিয়ানে প্রকাশ করো।$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{5\\pi}{2}$"},{"key":"b","text":"$\\frac{3\\pi}{2}$"},{"key":"c","text":"$3\\pi$"},{"key":"d","text":"$\\frac{3\\pi}{4}$"}]$j$::jsonb, 'engine:HM1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 1) and not exists (select 1 from questions x where x.body = $j$270° কে রেডিয়ানে প্রকাশ করো।$j$ and x.source_note = 'engine:HM1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$রেডিয়ান = ডিগ্রি × π/180 = 270 × π/180।
= $\frac{3\pi}{2}$।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** 180 দিয়ে ভাগ।
- **ঘ:** π রেডিয়ান = 180°।

> 1 রেডিয়ান ≈ 57.3°।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$210° কে রেডিয়ানে প্রকাশ করো।$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{7\\pi}{12}$"},{"key":"b","text":"$\\frac{7\\pi}{3}$"},{"key":"c","text":"$\\frac{7\\pi}{6}$"},{"key":"d","text":"$\\frac{13\\pi}{6}$"}]$j$::jsonb, 'engine:HM1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 1) and not exists (select 1 from questions x where x.body = $j$210° কে রেডিয়ানে প্রকাশ করো।$j$ and x.source_note = 'engine:HM1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$রেডিয়ান = ডিগ্রি × π/180 = 210 × π/180।
= $\frac{7\pi}{6}$।

অন্যগুলো কেন নয়:
- **ক:** π রেডিয়ান = 180°।
- **খ:** 180 দিয়ে ভাগ।
- **ঘ:** A common slip value — recheck each step.

> 1 রেডিয়ান ≈ 57.3°।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$210° কে রেডিয়ানে প্রকাশ করো।$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{13\\pi}{6}$"},{"key":"b","text":"$\\frac{7\\pi}{6}$"},{"key":"c","text":"$\\frac{7\\pi}{12}$"},{"key":"d","text":"$\\frac{7\\pi}{3}$"}]$j$::jsonb, 'engine:HM1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 1) and not exists (select 1 from questions x where x.body = $j$210° কে রেডিয়ানে প্রকাশ করো।$j$ and x.source_note = 'engine:HM1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$রেডিয়ান = ডিগ্রি × π/180 = 210 × π/180।
= $\frac{7\pi}{6}$।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** π রেডিয়ান = 180°।
- **ঘ:** 180 দিয়ে ভাগ।

> 1 রেডিয়ান ≈ 57.3°।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$135° কে রেডিয়ানে প্রকাশ করো।$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{3\\pi}{8}$"},{"key":"b","text":"$\\frac{3\\pi}{4}$"},{"key":"c","text":"$\\frac{7\\pi}{4}$"},{"key":"d","text":"$\\frac{3\\pi}{2}$"}]$j$::jsonb, 'engine:HM1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 1) and not exists (select 1 from questions x where x.body = $j$135° কে রেডিয়ানে প্রকাশ করো।$j$ and x.source_note = 'engine:HM1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$রেডিয়ান = ডিগ্রি × π/180 = 135 × π/180।
= $\frac{3\pi}{4}$।

অন্যগুলো কেন নয়:
- **ক:** π রেডিয়ান = 180°।
- **গ:** A common slip value — recheck each step.
- **ঘ:** 180 দিয়ে ভাগ।

> 1 রেডিয়ান ≈ 57.3°।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.6.1.t002', pg_temp.tid('hmath1', 6, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.6.1.t002","topic":1,"level":2,"vars":{"r":{"set":[5,10,12,14,21]},"d":{"set":[30,45,60,90,120]}},"variants":[{"stems":["{r} cm ব্যাসার্ধের বৃত্তে {d}° কেন্দ্রস্থ কোণ উৎপন্নকারী বৃত্তচাপের দৈর্ঘ্য কত cm?"],"answer":"r*d*pi/180","format":"pi","positive":true,"distractors":[{"expr":"r*d/180","why":"θ রেডিয়ানে: s = rθ।"},{"expr":"r*d*pi/360","why":"π/180।"},{"expr":"2*r*d*pi/180","why":"s = rθ।"}],"solution":["θ = {d}π/180 রেডিয়ান।","s = rθ = {r} × {=d*pi/180|pi} = {=r*d*pi/180|pi} cm।"],"unit":"cm"}],"concept":["চাপের দৈর্ঘ্য s = rθ (θ রেডিয়ানে)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 cm ব্যাসার্ধের বৃত্তে 90° কেন্দ্রস্থ কোণ উৎপন্নকারী বৃত্তচাপের দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$5\\pi$ cm"},{"key":"b","text":"$\\frac{5\\pi}{2}$ cm"},{"key":"c","text":"$\\frac{7\\pi}{2}$ cm"},{"key":"d","text":"$\\frac{5\\pi}{4}$ cm"}]$j$::jsonb, 'engine:HM1.6.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 1) and not exists (select 1 from questions x where x.body = $j$5 cm ব্যাসার্ধের বৃত্তে 90° কেন্দ্রস্থ কোণ উৎপন্নকারী বৃত্তচাপের দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:HM1.6.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$θ = 90π/180 রেডিয়ান।
s = rθ = 5 × $\frac{\pi}{2}$ = $\frac{5\pi}{2}$ cm।

অন্যগুলো কেন নয়:
- **ক:** s = rθ।
- **গ:** A common slip value — recheck each step.
- **ঘ:** π/180।

> চাপের দৈর্ঘ্য s = rθ (θ রেডিয়ানে)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$14 cm ব্যাসার্ধের বৃত্তে 120° কেন্দ্রস্থ কোণ উৎপন্নকারী বৃত্তচাপের দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{31\\pi}{3}$ cm"},{"key":"b","text":"$\\frac{14\\pi}{3}$ cm"},{"key":"c","text":"$\\frac{56\\pi}{3}$ cm"},{"key":"d","text":"$\\frac{28\\pi}{3}$ cm"}]$j$::jsonb, 'engine:HM1.6.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 1) and not exists (select 1 from questions x where x.body = $j$14 cm ব্যাসার্ধের বৃত্তে 120° কেন্দ্রস্থ কোণ উৎপন্নকারী বৃত্তচাপের দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:HM1.6.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$θ = 120π/180 রেডিয়ান।
s = rθ = 14 × $\frac{2\pi}{3}$ = $\frac{28\pi}{3}$ cm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** π/180।
- **গ:** s = rθ।

> চাপের দৈর্ঘ্য s = rθ (θ রেডিয়ানে)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$21 cm ব্যাসার্ধের বৃত্তে 90° কেন্দ্রস্থ কোণ উৎপন্নকারী বৃত্তচাপের দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{23\\pi}{2}$ cm"},{"key":"b","text":"$\\frac{21\\pi}{2}$ cm"},{"key":"c","text":"$21\\pi$ cm"},{"key":"d","text":"$\\frac{21\\pi}{4}$ cm"}]$j$::jsonb, 'engine:HM1.6.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 1) and not exists (select 1 from questions x where x.body = $j$21 cm ব্যাসার্ধের বৃত্তে 90° কেন্দ্রস্থ কোণ উৎপন্নকারী বৃত্তচাপের দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:HM1.6.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$θ = 90π/180 রেডিয়ান।
s = rθ = 21 × $\frac{\pi}{2}$ = $\frac{21\pi}{2}$ cm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** s = rθ।
- **ঘ:** π/180।

> চাপের দৈর্ঘ্য s = rθ (θ রেডিয়ানে)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$14 cm ব্যাসার্ধের বৃত্তে 90° কেন্দ্রস্থ কোণ উৎপন্নকারী বৃত্তচাপের দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$7\\pi$ cm"},{"key":"b","text":"$8\\pi$ cm"},{"key":"c","text":"$\\frac{7\\pi}{2}$ cm"},{"key":"d","text":"$14\\pi$ cm"}]$j$::jsonb, 'engine:HM1.6.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 1) and not exists (select 1 from questions x where x.body = $j$14 cm ব্যাসার্ধের বৃত্তে 90° কেন্দ্রস্থ কোণ উৎপন্নকারী বৃত্তচাপের দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:HM1.6.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$θ = 90π/180 রেডিয়ান।
s = rθ = 14 × $\frac{\pi}{2}$ = $7\pi$ cm।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** π/180।
- **ঘ:** s = rθ।

> চাপের দৈর্ঘ্য s = rθ (θ রেডিয়ানে)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 cm ব্যাসার্ধের বৃত্তে 60° কেন্দ্রস্থ কোণ উৎপন্নকারী বৃত্তচাপের দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{8\\pi}{3}$ cm"},{"key":"b","text":"$\\frac{10\\pi}{3}$ cm"},{"key":"c","text":"$\\frac{5\\pi}{3}$ cm"},{"key":"d","text":"$\\frac{5\\pi}{6}$ cm"}]$j$::jsonb, 'engine:HM1.6.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 1) and not exists (select 1 from questions x where x.body = $j$5 cm ব্যাসার্ধের বৃত্তে 60° কেন্দ্রস্থ কোণ উৎপন্নকারী বৃত্তচাপের দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:HM1.6.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$θ = 60π/180 রেডিয়ান।
s = rθ = 5 × $\frac{\pi}{3}$ = $\frac{5\pi}{3}$ cm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** s = rθ।
- **ঘ:** π/180।

> চাপের দৈর্ঘ্য s = rθ (θ রেডিয়ানে)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$12 cm ব্যাসার্ধের বৃত্তে 60° কেন্দ্রস্থ কোণ উৎপন্নকারী বৃত্তচাপের দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$8\\pi$ cm"},{"key":"b","text":"$5\\pi$ cm"},{"key":"c","text":"$4\\pi$ cm"},{"key":"d","text":"$2\\pi$ cm"}]$j$::jsonb, 'engine:HM1.6.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 1) and not exists (select 1 from questions x where x.body = $j$12 cm ব্যাসার্ধের বৃত্তে 60° কেন্দ্রস্থ কোণ উৎপন্নকারী বৃত্তচাপের দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:HM1.6.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$θ = 60π/180 রেডিয়ান।
s = rθ = 12 × $\frac{\pi}{3}$ = $4\pi$ cm।

অন্যগুলো কেন নয়:
- **ক:** s = rθ।
- **খ:** A common slip value — recheck each step.
- **ঘ:** π/180।

> চাপের দৈর্ঘ্য s = rθ (θ রেডিয়ানে)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$14 cm ব্যাসার্ধের বৃত্তে 45° কেন্দ্রস্থ কোণ উৎপন্নকারী বৃত্তচাপের দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{7\\pi}{4}$ cm"},{"key":"b","text":"$\\frac{9\\pi}{2}$ cm"},{"key":"c","text":"$\\frac{7\\pi}{2}$ cm"},{"key":"d","text":"$7\\pi$ cm"}]$j$::jsonb, 'engine:HM1.6.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 1) and not exists (select 1 from questions x where x.body = $j$14 cm ব্যাসার্ধের বৃত্তে 45° কেন্দ্রস্থ কোণ উৎপন্নকারী বৃত্তচাপের দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:HM1.6.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$θ = 45π/180 রেডিয়ান।
s = rθ = 14 × $\frac{\pi}{4}$ = $\frac{7\pi}{2}$ cm।

অন্যগুলো কেন নয়:
- **ক:** π/180।
- **খ:** A common slip value — recheck each step.
- **ঘ:** s = rθ।

> চাপের দৈর্ঘ্য s = rθ (θ রেডিয়ানে)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 cm ব্যাসার্ধের বৃত্তে 60° কেন্দ্রস্থ কোণ উৎপন্নকারী বৃত্তচাপের দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{5\\pi}{3}$ cm"},{"key":"b","text":"$\\frac{13\\pi}{3}$ cm"},{"key":"c","text":"$\\frac{20\\pi}{3}$ cm"},{"key":"d","text":"$\\frac{10\\pi}{3}$ cm"}]$j$::jsonb, 'engine:HM1.6.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 1) and not exists (select 1 from questions x where x.body = $j$10 cm ব্যাসার্ধের বৃত্তে 60° কেন্দ্রস্থ কোণ উৎপন্নকারী বৃত্তচাপের দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:HM1.6.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$θ = 60π/180 রেডিয়ান।
s = rθ = 10 × $\frac{\pi}{3}$ = $\frac{10\pi}{3}$ cm।

অন্যগুলো কেন নয়:
- **ক:** π/180।
- **খ:** A common slip value — recheck each step.
- **গ:** s = rθ।

> চাপের দৈর্ঘ্য s = rθ (θ রেডিয়ানে)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 cm ব্যাসার্ধের বৃত্তে 60° কেন্দ্রস্থ কোণ উৎপন্নকারী বৃত্তচাপের দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{5\\pi}{3}$ cm"},{"key":"b","text":"$\\frac{13\\pi}{3}$ cm"},{"key":"c","text":"$\\frac{10\\pi}{3}$ cm"},{"key":"d","text":"$\\frac{20\\pi}{3}$ cm"}]$j$::jsonb, 'engine:HM1.6.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 1) and not exists (select 1 from questions x where x.body = $j$10 cm ব্যাসার্ধের বৃত্তে 60° কেন্দ্রস্থ কোণ উৎপন্নকারী বৃত্তচাপের দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:HM1.6.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$θ = 60π/180 রেডিয়ান।
s = rθ = 10 × $\frac{\pi}{3}$ = $\frac{10\pi}{3}$ cm।

অন্যগুলো কেন নয়:
- **ক:** π/180।
- **খ:** A common slip value — recheck each step.
- **ঘ:** s = rθ।

> চাপের দৈর্ঘ্য s = rθ (θ রেডিয়ানে)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$21 cm ব্যাসার্ধের বৃত্তে 60° কেন্দ্রস্থ কোণ উৎপন্নকারী বৃত্তচাপের দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$7\\pi$ cm"},{"key":"b","text":"$\\frac{7\\pi}{2}$ cm"},{"key":"c","text":"$14\\pi$ cm"},{"key":"d","text":"$8\\pi$ cm"}]$j$::jsonb, 'engine:HM1.6.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 1) and not exists (select 1 from questions x where x.body = $j$21 cm ব্যাসার্ধের বৃত্তে 60° কেন্দ্রস্থ কোণ উৎপন্নকারী বৃত্তচাপের দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:HM1.6.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$θ = 60π/180 রেডিয়ান।
s = rθ = 21 × $\frac{\pi}{3}$ = $7\pi$ cm।

অন্যগুলো কেন নয়:
- **খ:** π/180।
- **গ:** s = rθ।
- **ঘ:** A common slip value — recheck each step.

> চাপের দৈর্ঘ্য s = rθ (θ রেডিয়ানে)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.6.3.t001', pg_temp.tid('hmath1', 6, 3), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HM1.6.3.t001","topic":3,"level":1,"vars":{"z":{"set":[1]}},"contexts":[{"f":"sin","a":"30","v":"\\frac{1}{2}","w1":"\\frac{\\sqrt{3}}{2}","w2":"\\frac{1}{\\sqrt{2}}","w3":"1"},{"f":"cos","a":"60","v":"\\frac{1}{2}","w1":"\\frac{\\sqrt{3}}{2}","w2":"0","w3":"\\frac{1}{\\sqrt{2}}"},{"f":"tan","a":"60","v":"\\sqrt{3}","w1":"\\frac{1}{\\sqrt{3}}","w2":"1","w3":"\\frac{\\sqrt{3}}{2}"},{"f":"sec","a":"45","v":"\\sqrt{2}","w1":"\\frac{1}{\\sqrt{2}}","w2":"2","w3":"1"},{"f":"cosec","a":"30","v":"2","w1":"\\frac{1}{2}","w2":"\\frac{2}{\\sqrt{3}}","w3":"\\sqrt{2}"},{"f":"cot","a":"30","v":"\\sqrt{3}","w1":"\\frac{1}{\\sqrt{3}}","w2":"1","w3":"\\frac{\\sqrt{3}}{2}"},{"f":"sin","a":"120","v":"\\frac{\\sqrt{3}}{2}","w1":"-\\frac{\\sqrt{3}}{2}","w2":"\\frac{1}{2}","w3":"-\\frac{1}{2}"},{"f":"cos","a":"135","v":"-\\frac{1}{\\sqrt{2}}","w1":"\\frac{1}{\\sqrt{2}}","w2":"-\\frac{1}{2}","w3":"-\\frac{\\sqrt{3}}{2}"},{"f":"tan","a":"150","v":"-\\frac{1}{\\sqrt{3}}","w1":"\\frac{1}{\\sqrt{3}}","w2":"-\\sqrt{3}","w3":"\\sqrt{3}"},{"f":"cos","a":"240","v":"-\\frac{1}{2}","w1":"\\frac{1}{2}","w2":"-\\frac{\\sqrt{3}}{2}","w3":"\\frac{\\sqrt{3}}{2}"}],"variants":[{"stems":["{f} {a}° এর মান কত?"],"answer_text":"${v}$","distractors":[{"text":"${w1}$","why":"চতুর্ভাগ অনুযায়ী চিহ্ন ও অনুপাত আবার দেখো।"},{"text":"${w2}$","why":"বিশেষ কোণের সারণি মিলাও।"},{"text":"${w3}$","why":"sin ও cos গুলিয়ে ফেলো না।"}],"solution":["{f} {a}° = ${v}$।"]}],"concept":["সব-সিন-ট্যান-কস (ASTC): প্রথম চতুর্ভাগে সব ধনাত্মক, দ্বিতীয়তে sin, তৃতীয়তে tan, চতুর্থতে cos।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$tan 60° এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{1}{\\sqrt{3}}$"},{"key":"b","text":"$1$"},{"key":"c","text":"$\\frac{\\sqrt{3}}{2}$"},{"key":"d","text":"$\\sqrt{3}$"}]$j$::jsonb, 'engine:HM1.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 3) and not exists (select 1 from questions x where x.body = $j$tan 60° এর মান কত?$j$ and x.source_note = 'engine:HM1.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$tan 60° = $\sqrt{3}$।

অন্যগুলো কেন নয়:
- **ক:** চতুর্ভাগ অনুযায়ী চিহ্ন ও অনুপাত আবার দেখো।
- **খ:** বিশেষ কোণের সারণি মিলাও।
- **গ:** sin ও cos গুলিয়ে ফেলো না।

> সব-সিন-ট্যান-কস (ASTC): প্রথম চতুর্ভাগে সব ধনাত্মক, দ্বিতীয়তে sin, তৃতীয়তে tan, চতুর্থতে cos।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$sin 30° এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{1}{2}$"},{"key":"b","text":"$\\frac{\\sqrt{3}}{2}$"},{"key":"c","text":"$1$"},{"key":"d","text":"$\\frac{1}{\\sqrt{2}}$"}]$j$::jsonb, 'engine:HM1.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 3) and not exists (select 1 from questions x where x.body = $j$sin 30° এর মান কত?$j$ and x.source_note = 'engine:HM1.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$sin 30° = $\frac{1}{2}$।

অন্যগুলো কেন নয়:
- **খ:** চতুর্ভাগ অনুযায়ী চিহ্ন ও অনুপাত আবার দেখো।
- **গ:** sin ও cos গুলিয়ে ফেলো না।
- **ঘ:** বিশেষ কোণের সারণি মিলাও।

> সব-সিন-ট্যান-কস (ASTC): প্রথম চতুর্ভাগে সব ধনাত্মক, দ্বিতীয়তে sin, তৃতীয়তে tan, চতুর্থতে cos।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$cos 240° এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{1}{2}$"},{"key":"b","text":"$\\frac{\\sqrt{3}}{2}$"},{"key":"c","text":"$-\\frac{1}{2}$"},{"key":"d","text":"$-\\frac{\\sqrt{3}}{2}$"}]$j$::jsonb, 'engine:HM1.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 3) and not exists (select 1 from questions x where x.body = $j$cos 240° এর মান কত?$j$ and x.source_note = 'engine:HM1.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$cos 240° = $-\frac{1}{2}$।

অন্যগুলো কেন নয়:
- **ক:** চতুর্ভাগ অনুযায়ী চিহ্ন ও অনুপাত আবার দেখো।
- **খ:** sin ও cos গুলিয়ে ফেলো না।
- **ঘ:** বিশেষ কোণের সারণি মিলাও।

> সব-সিন-ট্যান-কস (ASTC): প্রথম চতুর্ভাগে সব ধনাত্মক, দ্বিতীয়তে sin, তৃতীয়তে tan, চতুর্থতে cos।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$tan 60° এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{\\sqrt{3}}{2}$"},{"key":"b","text":"$1$"},{"key":"c","text":"$\\frac{1}{\\sqrt{3}}$"},{"key":"d","text":"$\\sqrt{3}$"}]$j$::jsonb, 'engine:HM1.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 3) and not exists (select 1 from questions x where x.body = $j$tan 60° এর মান কত?$j$ and x.source_note = 'engine:HM1.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$tan 60° = $\sqrt{3}$।

অন্যগুলো কেন নয়:
- **ক:** sin ও cos গুলিয়ে ফেলো না।
- **খ:** বিশেষ কোণের সারণি মিলাও।
- **গ:** চতুর্ভাগ অনুযায়ী চিহ্ন ও অনুপাত আবার দেখো।

> সব-সিন-ট্যান-কস (ASTC): প্রথম চতুর্ভাগে সব ধনাত্মক, দ্বিতীয়তে sin, তৃতীয়তে tan, চতুর্থতে cos।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$sin 30° এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{\\sqrt{3}}{2}$"},{"key":"b","text":"$1$"},{"key":"c","text":"$\\frac{1}{\\sqrt{2}}$"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb, 'engine:HM1.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 3) and not exists (select 1 from questions x where x.body = $j$sin 30° এর মান কত?$j$ and x.source_note = 'engine:HM1.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$sin 30° = $\frac{1}{2}$।

অন্যগুলো কেন নয়:
- **ক:** চতুর্ভাগ অনুযায়ী চিহ্ন ও অনুপাত আবার দেখো।
- **খ:** sin ও cos গুলিয়ে ফেলো না।
- **গ:** বিশেষ কোণের সারণি মিলাও।

> সব-সিন-ট্যান-কস (ASTC): প্রথম চতুর্ভাগে সব ধনাত্মক, দ্বিতীয়তে sin, তৃতীয়তে tan, চতুর্থতে cos।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$tan 150° এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$-\\frac{1}{\\sqrt{3}}$"},{"key":"b","text":"$\\sqrt{3}$"},{"key":"c","text":"$-\\sqrt{3}$"},{"key":"d","text":"$\\frac{1}{\\sqrt{3}}$"}]$j$::jsonb, 'engine:HM1.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 3) and not exists (select 1 from questions x where x.body = $j$tan 150° এর মান কত?$j$ and x.source_note = 'engine:HM1.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$tan 150° = $-\frac{1}{\sqrt{3}}$।

অন্যগুলো কেন নয়:
- **খ:** sin ও cos গুলিয়ে ফেলো না।
- **গ:** বিশেষ কোণের সারণি মিলাও।
- **ঘ:** চতুর্ভাগ অনুযায়ী চিহ্ন ও অনুপাত আবার দেখো।

> সব-সিন-ট্যান-কস (ASTC): প্রথম চতুর্ভাগে সব ধনাত্মক, দ্বিতীয়তে sin, তৃতীয়তে tan, চতুর্থতে cos।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$tan 60° এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{\\sqrt{3}}{2}$"},{"key":"b","text":"$\\frac{1}{\\sqrt{3}}$"},{"key":"c","text":"$\\sqrt{3}$"},{"key":"d","text":"$1$"}]$j$::jsonb, 'engine:HM1.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 3) and not exists (select 1 from questions x where x.body = $j$tan 60° এর মান কত?$j$ and x.source_note = 'engine:HM1.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$tan 60° = $\sqrt{3}$।

অন্যগুলো কেন নয়:
- **ক:** sin ও cos গুলিয়ে ফেলো না।
- **খ:** চতুর্ভাগ অনুযায়ী চিহ্ন ও অনুপাত আবার দেখো।
- **ঘ:** বিশেষ কোণের সারণি মিলাও।

> সব-সিন-ট্যান-কস (ASTC): প্রথম চতুর্ভাগে সব ধনাত্মক, দ্বিতীয়তে sin, তৃতীয়তে tan, চতুর্থতে cos।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$sin 30° এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{1}{\\sqrt{2}}$"},{"key":"b","text":"$1$"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"$\\frac{\\sqrt{3}}{2}$"}]$j$::jsonb, 'engine:HM1.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 3) and not exists (select 1 from questions x where x.body = $j$sin 30° এর মান কত?$j$ and x.source_note = 'engine:HM1.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sin 30° = $\frac{1}{2}$।

অন্যগুলো কেন নয়:
- **ক:** বিশেষ কোণের সারণি মিলাও।
- **খ:** sin ও cos গুলিয়ে ফেলো না।
- **ঘ:** চতুর্ভাগ অনুযায়ী চিহ্ন ও অনুপাত আবার দেখো।

> সব-সিন-ট্যান-কস (ASTC): প্রথম চতুর্ভাগে সব ধনাত্মক, দ্বিতীয়তে sin, তৃতীয়তে tan, চতুর্থতে cos।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$tan 60° এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\sqrt{3}$"},{"key":"b","text":"$\\frac{1}{\\sqrt{3}}$"},{"key":"c","text":"$1$"},{"key":"d","text":"$\\frac{\\sqrt{3}}{2}$"}]$j$::jsonb, 'engine:HM1.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 3) and not exists (select 1 from questions x where x.body = $j$tan 60° এর মান কত?$j$ and x.source_note = 'engine:HM1.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$tan 60° = $\sqrt{3}$।

অন্যগুলো কেন নয়:
- **খ:** চতুর্ভাগ অনুযায়ী চিহ্ন ও অনুপাত আবার দেখো।
- **গ:** বিশেষ কোণের সারণি মিলাও।
- **ঘ:** sin ও cos গুলিয়ে ফেলো না।

> সব-সিন-ট্যান-কস (ASTC): প্রথম চতুর্ভাগে সব ধনাত্মক, দ্বিতীয়তে sin, তৃতীয়তে tan, চতুর্থতে cos।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$sin 120° এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{\\sqrt{3}}{2}$"},{"key":"b","text":"$-\\frac{\\sqrt{3}}{2}$"},{"key":"c","text":"$-\\frac{1}{2}$"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb, 'engine:HM1.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 3) and not exists (select 1 from questions x where x.body = $j$sin 120° এর মান কত?$j$ and x.source_note = 'engine:HM1.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$sin 120° = $\frac{\sqrt{3}}{2}$।

অন্যগুলো কেন নয়:
- **খ:** চতুর্ভাগ অনুযায়ী চিহ্ন ও অনুপাত আবার দেখো।
- **গ:** sin ও cos গুলিয়ে ফেলো না।
- **ঘ:** বিশেষ কোণের সারণি মিলাও।

> সব-সিন-ট্যান-কস (ASTC): প্রথম চতুর্ভাগে সব ধনাত্মক, দ্বিতীয়তে sin, তৃতীয়তে tan, চতুর্থতে cos।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.6.2.t001', pg_temp.tid('hmath1', 6, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.6.2.t001","topic":2,"level":2,"vars":{"a":{"set":[3,5,8,7]},"b":{"set":[4,12,15,24]}},"variants":[{"stems":["$\\sin\\theta = \\frac{{a}}{{=sqrt(a*a+b*b)}}$ এবং θ সূক্ষ্মকোণ হলে tan θ এর মান কত?"],"answer":"a/b","format":"frac","positive":true,"distractors":[{"expr":"b/a","why":"tan = sin/cos = লম্ব/ভূমি।"},{"expr":"a/sqrt(a*a+b*b)","why":"এটা sin।"},{"expr":"b/sqrt(a*a+b*b)","why":"এটা cos।"}],"solution":["লম্ব = {a}, অতিভুজ = {=sqrt(a*a+b*b)}, ভূমি = {b}।","tan θ = {a}/{b} = {=a/b|frac}।"]}],"concept":["sin² θ + cos² θ = 1।"],"constraints":["sqrt(a*a+b*b) == floor(sqrt(a*a+b*b))"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin\theta = \frac{5}{13}$ এবং θ সূক্ষ্মকোণ হলে tan θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{5}{6}$"},{"key":"b","text":"$\\frac{12}{5}$"},{"key":"c","text":"$\\frac{5}{12}$"},{"key":"d","text":"$\\frac{17}{12}$"}]$j$::jsonb, 'engine:HM1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\sin\theta = \frac{5}{13}$ এবং θ সূক্ষ্মকোণ হলে tan θ এর মান কত?$j$ and x.source_note = 'engine:HM1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$লম্ব = 5, অতিভুজ = 13, ভূমি = 12।
tan θ = 5/12 = $\frac{5}{12}$।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** tan = sin/cos = লম্ব/ভূমি।
- **ঘ:** A common slip value — recheck each step.

> sin² θ + cos² θ = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin\theta = \frac{3}{5}$ এবং θ সূক্ষ্মকোণ হলে tan θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{4}{3}$"},{"key":"b","text":"$\\frac{3}{4}$"},{"key":"c","text":"$\\frac{4}{5}$"},{"key":"d","text":"$\\frac{3}{5}$"}]$j$::jsonb, 'engine:HM1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\sin\theta = \frac{3}{5}$ এবং θ সূক্ষ্মকোণ হলে tan θ এর মান কত?$j$ and x.source_note = 'engine:HM1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$লম্ব = 3, অতিভুজ = 5, ভূমি = 4।
tan θ = 3/4 = $\frac{3}{4}$।

অন্যগুলো কেন নয়:
- **ক:** tan = sin/cos = লম্ব/ভূমি।
- **গ:** এটা cos।
- **ঘ:** এটা sin।

> sin² θ + cos² θ = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin\theta = \frac{5}{13}$ এবং θ সূক্ষ্মকোণ হলে tan θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{5}{6}$"},{"key":"b","text":"$\\frac{5}{12}$"},{"key":"c","text":"$\\frac{12}{5}$"},{"key":"d","text":"$\\frac{17}{12}$"}]$j$::jsonb, 'engine:HM1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\sin\theta = \frac{5}{13}$ এবং θ সূক্ষ্মকোণ হলে tan θ এর মান কত?$j$ and x.source_note = 'engine:HM1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$লম্ব = 5, অতিভুজ = 13, ভূমি = 12।
tan θ = 5/12 = $\frac{5}{12}$।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** tan = sin/cos = লম্ব/ভূমি।
- **ঘ:** A common slip value — recheck each step.

> sin² θ + cos² θ = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin\theta = \frac{3}{5}$ এবং θ সূক্ষ্মকোণ হলে tan θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{3}{4}$"},{"key":"b","text":"$\\frac{3}{5}$"},{"key":"c","text":"$\\frac{4}{5}$"},{"key":"d","text":"$\\frac{4}{3}$"}]$j$::jsonb, 'engine:HM1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\sin\theta = \frac{3}{5}$ এবং θ সূক্ষ্মকোণ হলে tan θ এর মান কত?$j$ and x.source_note = 'engine:HM1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$লম্ব = 3, অতিভুজ = 5, ভূমি = 4।
tan θ = 3/4 = $\frac{3}{4}$।

অন্যগুলো কেন নয়:
- **খ:** এটা sin।
- **গ:** এটা cos।
- **ঘ:** tan = sin/cos = লম্ব/ভূমি।

> sin² θ + cos² θ = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin\theta = \frac{5}{13}$ এবং θ সূক্ষ্মকোণ হলে tan θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{12}{5}$"},{"key":"b","text":"$\\frac{5}{12}$"},{"key":"c","text":"$\\frac{17}{12}$"},{"key":"d","text":"$\\frac{5}{6}$"}]$j$::jsonb, 'engine:HM1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\sin\theta = \frac{5}{13}$ এবং θ সূক্ষ্মকোণ হলে tan θ এর মান কত?$j$ and x.source_note = 'engine:HM1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$লম্ব = 5, অতিভুজ = 13, ভূমি = 12।
tan θ = 5/12 = $\frac{5}{12}$।

অন্যগুলো কেন নয়:
- **ক:** tan = sin/cos = লম্ব/ভূমি।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> sin² θ + cos² θ = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin\theta = \frac{3}{5}$ এবং θ সূক্ষ্মকোণ হলে tan θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{3}{4}$"},{"key":"b","text":"$\\frac{4}{3}$"},{"key":"c","text":"$\\frac{3}{5}$"},{"key":"d","text":"$\\frac{4}{5}$"}]$j$::jsonb, 'engine:HM1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\sin\theta = \frac{3}{5}$ এবং θ সূক্ষ্মকোণ হলে tan θ এর মান কত?$j$ and x.source_note = 'engine:HM1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$লম্ব = 3, অতিভুজ = 5, ভূমি = 4।
tan θ = 3/4 = $\frac{3}{4}$।

অন্যগুলো কেন নয়:
- **খ:** tan = sin/cos = লম্ব/ভূমি।
- **গ:** এটা sin।
- **ঘ:** এটা cos।

> sin² θ + cos² θ = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin\theta = \frac{5}{13}$ এবং θ সূক্ষ্মকোণ হলে tan θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{12}{5}$"},{"key":"b","text":"$\\frac{17}{12}$"},{"key":"c","text":"$\\frac{5}{12}$"},{"key":"d","text":"$\\frac{5}{6}$"}]$j$::jsonb, 'engine:HM1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\sin\theta = \frac{5}{13}$ এবং θ সূক্ষ্মকোণ হলে tan θ এর মান কত?$j$ and x.source_note = 'engine:HM1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$লম্ব = 5, অতিভুজ = 13, ভূমি = 12।
tan θ = 5/12 = $\frac{5}{12}$।

অন্যগুলো কেন নয়:
- **ক:** tan = sin/cos = লম্ব/ভূমি।
- **খ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> sin² θ + cos² θ = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin\theta = \frac{3}{5}$ এবং θ সূক্ষ্মকোণ হলে tan θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{3}{4}$"},{"key":"b","text":"$\\frac{4}{3}$"},{"key":"c","text":"$\\frac{4}{5}$"},{"key":"d","text":"$\\frac{3}{5}$"}]$j$::jsonb, 'engine:HM1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\sin\theta = \frac{3}{5}$ এবং θ সূক্ষ্মকোণ হলে tan θ এর মান কত?$j$ and x.source_note = 'engine:HM1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$লম্ব = 3, অতিভুজ = 5, ভূমি = 4।
tan θ = 3/4 = $\frac{3}{4}$।

অন্যগুলো কেন নয়:
- **খ:** tan = sin/cos = লম্ব/ভূমি।
- **গ:** এটা cos।
- **ঘ:** এটা sin।

> sin² θ + cos² θ = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin\theta = \frac{3}{5}$ এবং θ সূক্ষ্মকোণ হলে tan θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{4}{5}$"},{"key":"b","text":"$\\frac{3}{5}$"},{"key":"c","text":"$\\frac{3}{4}$"},{"key":"d","text":"$\\frac{4}{3}$"}]$j$::jsonb, 'engine:HM1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\sin\theta = \frac{3}{5}$ এবং θ সূক্ষ্মকোণ হলে tan θ এর মান কত?$j$ and x.source_note = 'engine:HM1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$লম্ব = 3, অতিভুজ = 5, ভূমি = 4।
tan θ = 3/4 = $\frac{3}{4}$।

অন্যগুলো কেন নয়:
- **ক:** এটা cos।
- **খ:** এটা sin।
- **ঘ:** tan = sin/cos = লম্ব/ভূমি।

> sin² θ + cos² θ = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin\theta = \frac{5}{13}$ এবং θ সূক্ষ্মকোণ হলে tan θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{5}{12}$"},{"key":"b","text":"$\\frac{12}{5}$"},{"key":"c","text":"$\\frac{17}{12}$"},{"key":"d","text":"$\\frac{5}{6}$"}]$j$::jsonb, 'engine:HM1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\sin\theta = \frac{5}{13}$ এবং θ সূক্ষ্মকোণ হলে tan θ এর মান কত?$j$ and x.source_note = 'engine:HM1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$লম্ব = 5, অতিভুজ = 13, ভূমি = 12।
tan θ = 5/12 = $\frac{5}{12}$।

অন্যগুলো কেন নয়:
- **খ:** tan = sin/cos = লম্ব/ভূমি।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> sin² θ + cos² θ = 1।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.6.2.p001', pg_temp.tid('hmath1', 6, 2), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HM1.6.2.p001","topic":2,"level":2,"stems":{"pick_true":["নিচের কোনটি একটি অভেদ?"],"pick_false":["নিচের কোনটি অভেদ নয়?"]},"true":[{"text":"$\\sin^2\\theta + \\cos^2\\theta = 1$","why":"মৌলিক অভেদ।"},{"text":"$\\sec^2\\theta - \\tan^2\\theta = 1$","why":"দ্বিতীয় অভেদ।"},{"text":"$\\csc^2\\theta - \\cot^2\\theta = 1$","why":"তৃতীয় অভেদ।"},{"text":"$\\tan\\theta\\cot\\theta = 1$","why":"পরস্পর বিপরীত।"}],"false":[{"text":"$\\sin\\theta + \\cos\\theta = 1$","why":"সব θ এর জন্য নয়।"},{"text":"$\\sec^2\\theta + \\tan^2\\theta = 1$","why":"বিয়োগ হবে।"},{"text":"$\\sin 2\\theta = 2\\sin\\theta$","why":"2 sinθ cosθ।"},{"text":"$\\tan\\theta = \\cos\\theta/\\sin\\theta$","why":"sin/cos।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোনটি একটি অভেদ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\sin 2\\theta = 2\\sin\\theta$"},{"key":"b","text":"$\\tan\\theta = \\cos\\theta/\\sin\\theta$"},{"key":"c","text":"$\\sin\\theta + \\cos\\theta = 1$"},{"key":"d","text":"$\\tan\\theta\\cot\\theta = 1$"}]$j$::jsonb, 'engine:HM1.6.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 2) and not exists (select 1 from questions x where x.body = $j$নিচের কোনটি একটি অভেদ?$j$ and x.source_note = 'engine:HM1.6.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: পরস্পর বিপরীত।

অন্যগুলো কেন নয়:
- **ক:** False: 2 sinθ cosθ।
- **খ:** False: sin/cos।
- **গ:** False: সব θ এর জন্য নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোনটি অভেদ নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\csc^2\\theta - \\cot^2\\theta = 1$"},{"key":"b","text":"$\\sin 2\\theta = 2\\sin\\theta$"},{"key":"c","text":"$\\sin^2\\theta + \\cos^2\\theta = 1$"},{"key":"d","text":"$\\tan\\theta\\cot\\theta = 1$"}]$j$::jsonb, 'engine:HM1.6.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 2) and not exists (select 1 from questions x where x.body = $j$নিচের কোনটি অভেদ নয়?$j$ and x.source_note = 'engine:HM1.6.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: 2 sinθ cosθ।

অন্যগুলো কেন নয়:
- **ক:** True: তৃতীয় অভেদ।
- **গ:** True: মৌলিক অভেদ।
- **ঘ:** True: পরস্পর বিপরীত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোনটি একটি অভেদ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\sin 2\\theta = 2\\sin\\theta$"},{"key":"b","text":"$\\tan\\theta = \\cos\\theta/\\sin\\theta$"},{"key":"c","text":"$\\sin^2\\theta + \\cos^2\\theta = 1$"},{"key":"d","text":"$\\sec^2\\theta + \\tan^2\\theta = 1$"}]$j$::jsonb, 'engine:HM1.6.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 2) and not exists (select 1 from questions x where x.body = $j$নিচের কোনটি একটি অভেদ?$j$ and x.source_note = 'engine:HM1.6.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: মৌলিক অভেদ।

অন্যগুলো কেন নয়:
- **ক:** False: 2 sinθ cosθ।
- **খ:** False: sin/cos।
- **ঘ:** False: বিয়োগ হবে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোনটি একটি অভেদ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\sin 2\\theta = 2\\sin\\theta$"},{"key":"b","text":"$\\sec^2\\theta - \\tan^2\\theta = 1$"},{"key":"c","text":"$\\sin\\theta + \\cos\\theta = 1$"},{"key":"d","text":"$\\tan\\theta = \\cos\\theta/\\sin\\theta$"}]$j$::jsonb, 'engine:HM1.6.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 2) and not exists (select 1 from questions x where x.body = $j$নিচের কোনটি একটি অভেদ?$j$ and x.source_note = 'engine:HM1.6.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: দ্বিতীয় অভেদ।

অন্যগুলো কেন নয়:
- **ক:** False: 2 sinθ cosθ।
- **গ:** False: সব θ এর জন্য নয়।
- **ঘ:** False: sin/cos।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোনটি অভেদ নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\tan\\theta\\cot\\theta = 1$"},{"key":"b","text":"$\\sin 2\\theta = 2\\sin\\theta$"},{"key":"c","text":"$\\sec^2\\theta - \\tan^2\\theta = 1$"},{"key":"d","text":"$\\csc^2\\theta - \\cot^2\\theta = 1$"}]$j$::jsonb, 'engine:HM1.6.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 2) and not exists (select 1 from questions x where x.body = $j$নিচের কোনটি অভেদ নয়?$j$ and x.source_note = 'engine:HM1.6.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: 2 sinθ cosθ।

অন্যগুলো কেন নয়:
- **ক:** True: পরস্পর বিপরীত।
- **গ:** True: দ্বিতীয় অভেদ।
- **ঘ:** True: তৃতীয় অভেদ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোনটি একটি অভেদ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\tan\\theta = \\cos\\theta/\\sin\\theta$"},{"key":"b","text":"$\\sin 2\\theta = 2\\sin\\theta$"},{"key":"c","text":"$\\sec^2\\theta + \\tan^2\\theta = 1$"},{"key":"d","text":"$\\sin^2\\theta + \\cos^2\\theta = 1$"}]$j$::jsonb, 'engine:HM1.6.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 2) and not exists (select 1 from questions x where x.body = $j$নিচের কোনটি একটি অভেদ?$j$ and x.source_note = 'engine:HM1.6.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: মৌলিক অভেদ।

অন্যগুলো কেন নয়:
- **ক:** False: sin/cos।
- **খ:** False: 2 sinθ cosθ।
- **গ:** False: বিয়োগ হবে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোনটি একটি অভেদ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\sec^2\\theta - \\tan^2\\theta = 1$"},{"key":"b","text":"$\\sec^2\\theta + \\tan^2\\theta = 1$"},{"key":"c","text":"$\\sin 2\\theta = 2\\sin\\theta$"},{"key":"d","text":"$\\sin\\theta + \\cos\\theta = 1$"}]$j$::jsonb, 'engine:HM1.6.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 2) and not exists (select 1 from questions x where x.body = $j$নিচের কোনটি একটি অভেদ?$j$ and x.source_note = 'engine:HM1.6.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: দ্বিতীয় অভেদ।

অন্যগুলো কেন নয়:
- **খ:** False: বিয়োগ হবে।
- **গ:** False: 2 sinθ cosθ।
- **ঘ:** False: সব θ এর জন্য নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোনটি একটি অভেদ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\sec^2\\theta + \\tan^2\\theta = 1$"},{"key":"b","text":"$\\sin\\theta + \\cos\\theta = 1$"},{"key":"c","text":"$\\tan\\theta = \\cos\\theta/\\sin\\theta$"},{"key":"d","text":"$\\tan\\theta\\cot\\theta = 1$"}]$j$::jsonb, 'engine:HM1.6.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 2) and not exists (select 1 from questions x where x.body = $j$নিচের কোনটি একটি অভেদ?$j$ and x.source_note = 'engine:HM1.6.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: পরস্পর বিপরীত।

অন্যগুলো কেন নয়:
- **ক:** False: বিয়োগ হবে।
- **খ:** False: সব θ এর জন্য নয়।
- **গ:** False: sin/cos।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোনটি অভেদ নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\tan\\theta\\cot\\theta = 1$"},{"key":"b","text":"$\\csc^2\\theta - \\cot^2\\theta = 1$"},{"key":"c","text":"$\\sin 2\\theta = 2\\sin\\theta$"},{"key":"d","text":"$\\sec^2\\theta - \\tan^2\\theta = 1$"}]$j$::jsonb, 'engine:HM1.6.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 2) and not exists (select 1 from questions x where x.body = $j$নিচের কোনটি অভেদ নয়?$j$ and x.source_note = 'engine:HM1.6.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: 2 sinθ cosθ।

অন্যগুলো কেন নয়:
- **ক:** True: পরস্পর বিপরীত।
- **খ:** True: তৃতীয় অভেদ।
- **ঘ:** True: দ্বিতীয় অভেদ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোনটি একটি অভেদ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\sec^2\\theta - \\tan^2\\theta = 1$"},{"key":"b","text":"$\\sec^2\\theta + \\tan^2\\theta = 1$"},{"key":"c","text":"$\\tan\\theta = \\cos\\theta/\\sin\\theta$"},{"key":"d","text":"$\\sin 2\\theta = 2\\sin\\theta$"}]$j$::jsonb, 'engine:HM1.6.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 2) and not exists (select 1 from questions x where x.body = $j$নিচের কোনটি একটি অভেদ?$j$ and x.source_note = 'engine:HM1.6.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: দ্বিতীয় অভেদ।

অন্যগুলো কেন নয়:
- **খ:** False: বিয়োগ হবে।
- **গ:** False: sin/cos।
- **ঘ:** False: 2 sinθ cosθ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোনটি একটি অভেদ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\sin 2\\theta = 2\\sin\\theta$"},{"key":"b","text":"$\\tan\\theta = \\cos\\theta/\\sin\\theta$"},{"key":"c","text":"$\\csc^2\\theta - \\cot^2\\theta = 1$"},{"key":"d","text":"$\\sec^2\\theta + \\tan^2\\theta = 1$"}]$j$::jsonb, 'engine:HM1.6.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 2) and not exists (select 1 from questions x where x.body = $j$নিচের কোনটি একটি অভেদ?$j$ and x.source_note = 'engine:HM1.6.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: তৃতীয় অভেদ।

অন্যগুলো কেন নয়:
- **ক:** False: 2 sinθ cosθ।
- **খ:** False: sin/cos।
- **ঘ:** False: বিয়োগ হবে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোনটি একটি অভেদ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\sin\\theta + \\cos\\theta = 1$"},{"key":"b","text":"$\\tan\\theta = \\cos\\theta/\\sin\\theta$"},{"key":"c","text":"$\\csc^2\\theta - \\cot^2\\theta = 1$"},{"key":"d","text":"$\\sin 2\\theta = 2\\sin\\theta$"}]$j$::jsonb, 'engine:HM1.6.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 2) and not exists (select 1 from questions x where x.body = $j$নিচের কোনটি একটি অভেদ?$j$ and x.source_note = 'engine:HM1.6.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: তৃতীয় অভেদ।

অন্যগুলো কেন নয়:
- **ক:** False: সব θ এর জন্য নয়।
- **খ:** False: sin/cos।
- **ঘ:** False: 2 sinθ cosθ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোনটি একটি অভেদ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\tan\\theta = \\cos\\theta/\\sin\\theta$"},{"key":"b","text":"$\\sin\\theta + \\cos\\theta = 1$"},{"key":"c","text":"$\\sin^2\\theta + \\cos^2\\theta = 1$"},{"key":"d","text":"$\\sin 2\\theta = 2\\sin\\theta$"}]$j$::jsonb, 'engine:HM1.6.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 2) and not exists (select 1 from questions x where x.body = $j$নিচের কোনটি একটি অভেদ?$j$ and x.source_note = 'engine:HM1.6.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: মৌলিক অভেদ।

অন্যগুলো কেন নয়:
- **ক:** False: sin/cos।
- **খ:** False: সব θ এর জন্য নয়।
- **ঘ:** False: 2 sinθ cosθ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোনটি একটি অভেদ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\tan\\theta\\cot\\theta = 1$"},{"key":"b","text":"$\\sec^2\\theta + \\tan^2\\theta = 1$"},{"key":"c","text":"$\\sin\\theta + \\cos\\theta = 1$"},{"key":"d","text":"$\\sin 2\\theta = 2\\sin\\theta$"}]$j$::jsonb, 'engine:HM1.6.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 2) and not exists (select 1 from questions x where x.body = $j$নিচের কোনটি একটি অভেদ?$j$ and x.source_note = 'engine:HM1.6.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: পরস্পর বিপরীত।

অন্যগুলো কেন নয়:
- **খ:** False: বিয়োগ হবে।
- **গ:** False: সব θ এর জন্য নয়।
- **ঘ:** False: 2 sinθ cosθ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোনটি একটি অভেদ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\tan\\theta = \\cos\\theta/\\sin\\theta$"},{"key":"b","text":"$\\sin\\theta + \\cos\\theta = 1$"},{"key":"c","text":"$\\sec^2\\theta + \\tan^2\\theta = 1$"},{"key":"d","text":"$\\sec^2\\theta - \\tan^2\\theta = 1$"}]$j$::jsonb, 'engine:HM1.6.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 2) and not exists (select 1 from questions x where x.body = $j$নিচের কোনটি একটি অভেদ?$j$ and x.source_note = 'engine:HM1.6.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: দ্বিতীয় অভেদ।

অন্যগুলো কেন নয়:
- **ক:** False: sin/cos।
- **খ:** False: সব θ এর জন্য নয়।
- **গ:** False: বিয়োগ হবে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোনটি অভেদ নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\sec^2\\theta - \\tan^2\\theta = 1$"},{"key":"b","text":"$\\sec^2\\theta + \\tan^2\\theta = 1$"},{"key":"c","text":"$\\sin^2\\theta + \\cos^2\\theta = 1$"},{"key":"d","text":"$\\tan\\theta\\cot\\theta = 1$"}]$j$::jsonb, 'engine:HM1.6.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 2) and not exists (select 1 from questions x where x.body = $j$নিচের কোনটি অভেদ নয়?$j$ and x.source_note = 'engine:HM1.6.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: বিয়োগ হবে।

অন্যগুলো কেন নয়:
- **ক:** True: দ্বিতীয় অভেদ।
- **গ:** True: মৌলিক অভেদ।
- **ঘ:** True: পরস্পর বিপরীত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোনটি অভেদ নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\csc^2\\theta - \\cot^2\\theta = 1$"},{"key":"b","text":"$\\tan\\theta\\cot\\theta = 1$"},{"key":"c","text":"$\\sin^2\\theta + \\cos^2\\theta = 1$"},{"key":"d","text":"$\\tan\\theta = \\cos\\theta/\\sin\\theta$"}]$j$::jsonb, 'engine:HM1.6.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 2) and not exists (select 1 from questions x where x.body = $j$নিচের কোনটি অভেদ নয়?$j$ and x.source_note = 'engine:HM1.6.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: sin/cos।

অন্যগুলো কেন নয়:
- **ক:** True: তৃতীয় অভেদ।
- **খ:** True: পরস্পর বিপরীত।
- **গ:** True: মৌলিক অভেদ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোনটি অভেদ নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\csc^2\\theta - \\cot^2\\theta = 1$"},{"key":"b","text":"$\\sin 2\\theta = 2\\sin\\theta$"},{"key":"c","text":"$\\sec^2\\theta - \\tan^2\\theta = 1$"},{"key":"d","text":"$\\sin^2\\theta + \\cos^2\\theta = 1$"}]$j$::jsonb, 'engine:HM1.6.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 2) and not exists (select 1 from questions x where x.body = $j$নিচের কোনটি অভেদ নয়?$j$ and x.source_note = 'engine:HM1.6.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: 2 sinθ cosθ।

অন্যগুলো কেন নয়:
- **ক:** True: তৃতীয় অভেদ।
- **গ:** True: দ্বিতীয় অভেদ।
- **ঘ:** True: মৌলিক অভেদ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোনটি একটি অভেদ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\tan\\theta = \\cos\\theta/\\sin\\theta$"},{"key":"b","text":"$\\sec^2\\theta + \\tan^2\\theta = 1$"},{"key":"c","text":"$\\sin 2\\theta = 2\\sin\\theta$"},{"key":"d","text":"$\\csc^2\\theta - \\cot^2\\theta = 1$"}]$j$::jsonb, 'engine:HM1.6.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 2) and not exists (select 1 from questions x where x.body = $j$নিচের কোনটি একটি অভেদ?$j$ and x.source_note = 'engine:HM1.6.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: তৃতীয় অভেদ।

অন্যগুলো কেন নয়:
- **ক:** False: sin/cos।
- **খ:** False: বিয়োগ হবে।
- **গ:** False: 2 sinθ cosθ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোনটি একটি অভেদ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\sin\\theta + \\cos\\theta = 1$"},{"key":"b","text":"$\\tan\\theta = \\cos\\theta/\\sin\\theta$"},{"key":"c","text":"$\\sec^2\\theta - \\tan^2\\theta = 1$"},{"key":"d","text":"$\\sin 2\\theta = 2\\sin\\theta$"}]$j$::jsonb, 'engine:HM1.6.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 2) and not exists (select 1 from questions x where x.body = $j$নিচের কোনটি একটি অভেদ?$j$ and x.source_note = 'engine:HM1.6.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: দ্বিতীয় অভেদ।

অন্যগুলো কেন নয়:
- **ক:** False: সব θ এর জন্য নয়।
- **খ:** False: sin/cos।
- **ঘ:** False: 2 sinθ cosθ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.6.4.t001', pg_temp.tid('hmath1', 6, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.6.4.t001","topic":4,"level":2,"vars":{"k":{"set":[2,3,4,5]}},"variants":[{"stems":["$\\tan\\theta + \\cot\\theta = {k}$ হলে $\\tan^2\\theta + \\cot^2\\theta$ এর মান কত?"],"answer":"k*k-2","format":"int","positive":true,"distractors":[{"expr":"k*k","why":"(a + b)² = a² + b² + 2ab, ab = 1।"},{"expr":"k*k+2","why":"বিয়োগ হবে।"},{"expr":"2*k","why":"বর্গ।"}],"solution":["(tanθ + cotθ)² = tan²θ + cot²θ + 2।","= {=k*k} − 2 = {=k*k-2}।"]}],"concept":["tanθ × cotθ = 1।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\tan\theta + \cot\theta = 4$ হলে $\tan^2\theta + \cot^2\theta$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"16"},{"key":"c","text":"14"},{"key":"d","text":"18"}]$j$::jsonb, 'engine:HM1.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 4) and not exists (select 1 from questions x where x.body = $j$$\tan\theta + \cot\theta = 4$ হলে $\tan^2\theta + \cot^2\theta$ এর মান কত?$j$ and x.source_note = 'engine:HM1.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$(tanθ + cotθ)² = tan²θ + cot²θ + 2।
= 16 − 2 = 14।

অন্যগুলো কেন নয়:
- **ক:** বর্গ।
- **খ:** (a + b)² = a² + b² + 2ab, ab = 1।
- **ঘ:** বিয়োগ হবে।

> tanθ × cotθ = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\tan\theta + \cot\theta = 3$ হলে $\tan^2\theta + \cot^2\theta$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7"},{"key":"b","text":"6"},{"key":"c","text":"9"},{"key":"d","text":"11"}]$j$::jsonb, 'engine:HM1.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 4) and not exists (select 1 from questions x where x.body = $j$$\tan\theta + \cot\theta = 3$ হলে $\tan^2\theta + \cot^2\theta$ এর মান কত?$j$ and x.source_note = 'engine:HM1.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$(tanθ + cotθ)² = tan²θ + cot²θ + 2।
= 9 − 2 = 7।

অন্যগুলো কেন নয়:
- **খ:** বর্গ।
- **গ:** (a + b)² = a² + b² + 2ab, ab = 1।
- **ঘ:** বিয়োগ হবে।

> tanθ × cotθ = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\tan\theta + \cot\theta = 4$ হলে $\tan^2\theta + \cot^2\theta$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"14"},{"key":"b","text":"18"},{"key":"c","text":"8"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:HM1.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 4) and not exists (select 1 from questions x where x.body = $j$$\tan\theta + \cot\theta = 4$ হলে $\tan^2\theta + \cot^2\theta$ এর মান কত?$j$ and x.source_note = 'engine:HM1.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$(tanθ + cotθ)² = tan²θ + cot²θ + 2।
= 16 − 2 = 14।

অন্যগুলো কেন নয়:
- **খ:** বিয়োগ হবে।
- **গ:** বর্গ।
- **ঘ:** (a + b)² = a² + b² + 2ab, ab = 1।

> tanθ × cotθ = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\tan\theta + \cot\theta = 2$ হলে $\tan^2\theta + \cot^2\theta$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"2"},{"key":"c","text":"1"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM1.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 4) and not exists (select 1 from questions x where x.body = $j$$\tan\theta + \cot\theta = 2$ হলে $\tan^2\theta + \cot^2\theta$ এর মান কত?$j$ and x.source_note = 'engine:HM1.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$(tanθ + cotθ)² = tan²θ + cot²θ + 2।
= 4 − 2 = 2।

অন্যগুলো কেন নয়:
- **ক:** বিয়োগ হবে।
- **গ:** A common slip value — recheck each step.
- **ঘ:** (a + b)² = a² + b² + 2ab, ab = 1।

> tanθ × cotθ = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\tan\theta + \cot\theta = 2$ হলে $\tan^2\theta + \cot^2\theta$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"6"},{"key":"c","text":"2"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM1.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 4) and not exists (select 1 from questions x where x.body = $j$$\tan\theta + \cot\theta = 2$ হলে $\tan^2\theta + \cot^2\theta$ এর মান কত?$j$ and x.source_note = 'engine:HM1.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$(tanθ + cotθ)² = tan²θ + cot²θ + 2।
= 4 − 2 = 2।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** বিয়োগ হবে।
- **ঘ:** (a + b)² = a² + b² + 2ab, ab = 1।

> tanθ × cotθ = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\tan\theta + \cot\theta = 4$ হলে $\tan^2\theta + \cot^2\theta$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"18"},{"key":"b","text":"14"},{"key":"c","text":"16"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HM1.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 4) and not exists (select 1 from questions x where x.body = $j$$\tan\theta + \cot\theta = 4$ হলে $\tan^2\theta + \cot^2\theta$ এর মান কত?$j$ and x.source_note = 'engine:HM1.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$(tanθ + cotθ)² = tan²θ + cot²θ + 2।
= 16 − 2 = 14।

অন্যগুলো কেন নয়:
- **ক:** বিয়োগ হবে।
- **গ:** (a + b)² = a² + b² + 2ab, ab = 1।
- **ঘ:** বর্গ।

> tanθ × cotθ = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\tan\theta + \cot\theta = 5$ হলে $\tan^2\theta + \cot^2\theta$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"27"},{"key":"b","text":"25"},{"key":"c","text":"23"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:HM1.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 4) and not exists (select 1 from questions x where x.body = $j$$\tan\theta + \cot\theta = 5$ হলে $\tan^2\theta + \cot^2\theta$ এর মান কত?$j$ and x.source_note = 'engine:HM1.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$(tanθ + cotθ)² = tan²θ + cot²θ + 2।
= 25 − 2 = 23।

অন্যগুলো কেন নয়:
- **ক:** বিয়োগ হবে।
- **খ:** (a + b)² = a² + b² + 2ab, ab = 1।
- **ঘ:** বর্গ।

> tanθ × cotθ = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\tan\theta + \cot\theta = 3$ হলে $\tan^2\theta + \cot^2\theta$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9"},{"key":"b","text":"11"},{"key":"c","text":"6"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:HM1.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 4) and not exists (select 1 from questions x where x.body = $j$$\tan\theta + \cot\theta = 3$ হলে $\tan^2\theta + \cot^2\theta$ এর মান কত?$j$ and x.source_note = 'engine:HM1.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$(tanθ + cotθ)² = tan²θ + cot²θ + 2।
= 9 − 2 = 7।

অন্যগুলো কেন নয়:
- **ক:** (a + b)² = a² + b² + 2ab, ab = 1।
- **খ:** বিয়োগ হবে।
- **গ:** বর্গ।

> tanθ × cotθ = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\tan\theta + \cot\theta = 2$ হলে $\tan^2\theta + \cot^2\theta$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"4"},{"key":"c","text":"6"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM1.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 4) and not exists (select 1 from questions x where x.body = $j$$\tan\theta + \cot\theta = 2$ হলে $\tan^2\theta + \cot^2\theta$ এর মান কত?$j$ and x.source_note = 'engine:HM1.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$(tanθ + cotθ)² = tan²θ + cot²θ + 2।
= 4 − 2 = 2।

অন্যগুলো কেন নয়:
- **খ:** (a + b)² = a² + b² + 2ab, ab = 1।
- **গ:** বিয়োগ হবে।
- **ঘ:** A common slip value — recheck each step.

> tanθ × cotθ = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\tan\theta + \cot\theta = 4$ হলে $\tan^2\theta + \cot^2\theta$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"14"},{"key":"c","text":"18"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:HM1.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 4) and not exists (select 1 from questions x where x.body = $j$$\tan\theta + \cot\theta = 4$ হলে $\tan^2\theta + \cot^2\theta$ এর মান কত?$j$ and x.source_note = 'engine:HM1.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$(tanθ + cotθ)² = tan²θ + cot²θ + 2।
= 16 − 2 = 14।

অন্যগুলো কেন নয়:
- **ক:** বর্গ।
- **গ:** বিয়োগ হবে।
- **ঘ:** (a + b)² = a² + b² + 2ab, ab = 1।

> tanθ × cotθ = 1।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.6.3.q001', pg_temp.tid('hmath1', 6, 3), 'theory', 1, 'board', 'bn', $j${"kind":"theory","id":"HM1.6.3.q001","topic":3,"level":1,"stems":["কোনো কোণ তৃতীয় চতুর্ভাগে থাকলে কোন অনুপাত ধনাত্মক?"],"options":["tan ও cot","sin ও cosec","cos ও sec","সবগুলো"],"answer":0,"why_wrong":{"1":"দ্বিতীয় চতুর্ভাগে।","2":"চতুর্থ চতুর্ভাগে।","3":"প্রথম চতুর্ভাগে।"},"explanation":["ASTC নিয়ম।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো কোণ তৃতীয় চতুর্ভাগে থাকলে কোন অনুপাত ধনাত্মক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"সবগুলো"},{"key":"b","text":"tan ও cot"},{"key":"c","text":"cos ও sec"},{"key":"d","text":"sin ও cosec"}]$j$::jsonb, 'engine:HM1.6.3.q001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 3) and not exists (select 1 from questions x where x.body = $j$কোনো কোণ তৃতীয় চতুর্ভাগে থাকলে কোন অনুপাত ধনাত্মক?$j$ and x.source_note = 'engine:HM1.6.3.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ASTC নিয়ম।

অন্যগুলো কেন নয়:
- **ক:** প্রথম চতুর্ভাগে।
- **গ:** চতুর্থ চতুর্ভাগে।
- **ঘ:** দ্বিতীয় চতুর্ভাগে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.6.4.t002', pg_temp.tid('hmath1', 6, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.6.4.t002","topic":4,"level":2,"vars":{"a":{"set":[3,5,8]},"b":{"set":[4,12,15]}},"variants":[{"stems":["$\\cos\\theta = \\frac{{a}}{{=sqrt(a*a+b*b)}}$ এবং θ চতুর্থ চতুর্ভাগে থাকলে sin θ এর মান কত?"],"answer":"-b/sqrt(a*a+b*b)","format":"exact","positive":false,"distractors":[{"expr":"b/sqrt(a*a+b*b)","why":"চতুর্থ চতুর্ভাগে sin ঋণাত্মক।"},{"expr":"-a/b","why":"এটা ভিন্ন অনুপাত।"},{"expr":"-a/sqrt(a*a+b*b)","why":"sin² = 1 − cos²।"}],"solution":["sin θ = ±√(1 − cos²θ) = ±{b}/{=sqrt(a*a+b*b)}।","চতুর্থ চতুর্ভাগে sin ঋণাত্মক → {=-b/sqrt(a*a+b*b)|exact}।"]}],"concept":["চতুর্থ চতুর্ভাগে শুধু cos ও sec ধনাত্মক।"],"constraints":["sqrt(a*a+b*b) == floor(sqrt(a*a+b*b))"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\cos\theta = \frac{5}{13}$ এবং θ চতুর্থ চতুর্ভাগে থাকলে sin θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{12}{13}$"},{"key":"b","text":"$-\\frac{5}{13}$"},{"key":"c","text":"$-\\frac{12}{13}$"},{"key":"d","text":"$-\\frac{5}{12}$"}]$j$::jsonb, 'engine:HM1.6.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 4) and not exists (select 1 from questions x where x.body = $j$$\cos\theta = \frac{5}{13}$ এবং θ চতুর্থ চতুর্ভাগে থাকলে sin θ এর মান কত?$j$ and x.source_note = 'engine:HM1.6.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sin θ = ±√(1 − cos²θ) = ±12/13।
চতুর্থ চতুর্ভাগে sin ঋণাত্মক → $-\frac{12}{13}$।

অন্যগুলো কেন নয়:
- **ক:** চতুর্থ চতুর্ভাগে sin ঋণাত্মক।
- **খ:** sin² = 1 − cos²।
- **ঘ:** এটা ভিন্ন অনুপাত।

> চতুর্থ চতুর্ভাগে শুধু cos ও sec ধনাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\cos\theta = \frac{8}{17}$ এবং θ চতুর্থ চতুর্ভাগে থাকলে sin θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{8}{17}$"},{"key":"b","text":"$-\\frac{8}{15}$"},{"key":"c","text":"$-\\frac{15}{17}$"},{"key":"d","text":"$\\frac{15}{17}$"}]$j$::jsonb, 'engine:HM1.6.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 4) and not exists (select 1 from questions x where x.body = $j$$\cos\theta = \frac{8}{17}$ এবং θ চতুর্থ চতুর্ভাগে থাকলে sin θ এর মান কত?$j$ and x.source_note = 'engine:HM1.6.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sin θ = ±√(1 − cos²θ) = ±15/17।
চতুর্থ চতুর্ভাগে sin ঋণাত্মক → $-\frac{15}{17}$।

অন্যগুলো কেন নয়:
- **ক:** sin² = 1 − cos²।
- **খ:** এটা ভিন্ন অনুপাত।
- **ঘ:** চতুর্থ চতুর্ভাগে sin ঋণাত্মক।

> চতুর্থ চতুর্ভাগে শুধু cos ও sec ধনাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\cos\theta = \frac{3}{5}$ এবং θ চতুর্থ চতুর্ভাগে থাকলে sin θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{3}{5}$"},{"key":"b","text":"$-\\frac{4}{5}$"},{"key":"c","text":"$\\frac{4}{5}$"},{"key":"d","text":"$-\\frac{3}{4}$"}]$j$::jsonb, 'engine:HM1.6.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 4) and not exists (select 1 from questions x where x.body = $j$$\cos\theta = \frac{3}{5}$ এবং θ চতুর্থ চতুর্ভাগে থাকলে sin θ এর মান কত?$j$ and x.source_note = 'engine:HM1.6.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$sin θ = ±√(1 − cos²θ) = ±4/5।
চতুর্থ চতুর্ভাগে sin ঋণাত্মক → $-\frac{4}{5}$।

অন্যগুলো কেন নয়:
- **ক:** sin² = 1 − cos²।
- **গ:** চতুর্থ চতুর্ভাগে sin ঋণাত্মক।
- **ঘ:** এটা ভিন্ন অনুপাত।

> চতুর্থ চতুর্ভাগে শুধু cos ও sec ধনাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\cos\theta = \frac{5}{13}$ এবং θ চতুর্থ চতুর্ভাগে থাকলে sin θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{12}{13}$"},{"key":"b","text":"$\\frac{12}{13}$"},{"key":"c","text":"$-\\frac{5}{13}$"},{"key":"d","text":"$-\\frac{5}{12}$"}]$j$::jsonb, 'engine:HM1.6.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 4) and not exists (select 1 from questions x where x.body = $j$$\cos\theta = \frac{5}{13}$ এবং θ চতুর্থ চতুর্ভাগে থাকলে sin θ এর মান কত?$j$ and x.source_note = 'engine:HM1.6.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$sin θ = ±√(1 − cos²θ) = ±12/13।
চতুর্থ চতুর্ভাগে sin ঋণাত্মক → $-\frac{12}{13}$।

অন্যগুলো কেন নয়:
- **খ:** চতুর্থ চতুর্ভাগে sin ঋণাত্মক।
- **গ:** sin² = 1 − cos²।
- **ঘ:** এটা ভিন্ন অনুপাত।

> চতুর্থ চতুর্ভাগে শুধু cos ও sec ধনাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\cos\theta = \frac{5}{13}$ এবং θ চতুর্থ চতুর্ভাগে থাকলে sin θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{5}{12}$"},{"key":"b","text":"$\\frac{12}{13}$"},{"key":"c","text":"$-\\frac{12}{13}$"},{"key":"d","text":"$-\\frac{5}{13}$"}]$j$::jsonb, 'engine:HM1.6.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 4) and not exists (select 1 from questions x where x.body = $j$$\cos\theta = \frac{5}{13}$ এবং θ চতুর্থ চতুর্ভাগে থাকলে sin θ এর মান কত?$j$ and x.source_note = 'engine:HM1.6.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sin θ = ±√(1 − cos²θ) = ±12/13।
চতুর্থ চতুর্ভাগে sin ঋণাত্মক → $-\frac{12}{13}$।

অন্যগুলো কেন নয়:
- **ক:** এটা ভিন্ন অনুপাত।
- **খ:** চতুর্থ চতুর্ভাগে sin ঋণাত্মক।
- **ঘ:** sin² = 1 − cos²।

> চতুর্থ চতুর্ভাগে শুধু cos ও sec ধনাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\cos\theta = \frac{8}{17}$ এবং θ চতুর্থ চতুর্ভাগে থাকলে sin θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{8}{17}$"},{"key":"b","text":"$-\\frac{8}{15}$"},{"key":"c","text":"$\\frac{15}{17}$"},{"key":"d","text":"$-\\frac{15}{17}$"}]$j$::jsonb, 'engine:HM1.6.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 4) and not exists (select 1 from questions x where x.body = $j$$\cos\theta = \frac{8}{17}$ এবং θ চতুর্থ চতুর্ভাগে থাকলে sin θ এর মান কত?$j$ and x.source_note = 'engine:HM1.6.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$sin θ = ±√(1 − cos²θ) = ±15/17।
চতুর্থ চতুর্ভাগে sin ঋণাত্মক → $-\frac{15}{17}$।

অন্যগুলো কেন নয়:
- **ক:** sin² = 1 − cos²।
- **খ:** এটা ভিন্ন অনুপাত।
- **গ:** চতুর্থ চতুর্ভাগে sin ঋণাত্মক।

> চতুর্থ চতুর্ভাগে শুধু cos ও sec ধনাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\cos\theta = \frac{3}{5}$ এবং θ চতুর্থ চতুর্ভাগে থাকলে sin θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{3}{5}$"},{"key":"b","text":"$-\\frac{3}{4}$"},{"key":"c","text":"$\\frac{4}{5}$"},{"key":"d","text":"$-\\frac{4}{5}$"}]$j$::jsonb, 'engine:HM1.6.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 4) and not exists (select 1 from questions x where x.body = $j$$\cos\theta = \frac{3}{5}$ এবং θ চতুর্থ চতুর্ভাগে থাকলে sin θ এর মান কত?$j$ and x.source_note = 'engine:HM1.6.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$sin θ = ±√(1 − cos²θ) = ±4/5।
চতুর্থ চতুর্ভাগে sin ঋণাত্মক → $-\frac{4}{5}$।

অন্যগুলো কেন নয়:
- **ক:** sin² = 1 − cos²।
- **খ:** এটা ভিন্ন অনুপাত।
- **গ:** চতুর্থ চতুর্ভাগে sin ঋণাত্মক।

> চতুর্থ চতুর্ভাগে শুধু cos ও sec ধনাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\cos\theta = \frac{3}{5}$ এবং θ চতুর্থ চতুর্ভাগে থাকলে sin θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{4}{5}$"},{"key":"b","text":"$-\\frac{3}{4}$"},{"key":"c","text":"$\\frac{4}{5}$"},{"key":"d","text":"$-\\frac{3}{5}$"}]$j$::jsonb, 'engine:HM1.6.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 4) and not exists (select 1 from questions x where x.body = $j$$\cos\theta = \frac{3}{5}$ এবং θ চতুর্থ চতুর্ভাগে থাকলে sin θ এর মান কত?$j$ and x.source_note = 'engine:HM1.6.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$sin θ = ±√(1 − cos²θ) = ±4/5।
চতুর্থ চতুর্ভাগে sin ঋণাত্মক → $-\frac{4}{5}$।

অন্যগুলো কেন নয়:
- **খ:** এটা ভিন্ন অনুপাত।
- **গ:** চতুর্থ চতুর্ভাগে sin ঋণাত্মক।
- **ঘ:** sin² = 1 − cos²।

> চতুর্থ চতুর্ভাগে শুধু cos ও sec ধনাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\cos\theta = \frac{8}{17}$ এবং θ চতুর্থ চতুর্ভাগে থাকলে sin θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{15}{17}$"},{"key":"b","text":"$-\\frac{8}{15}$"},{"key":"c","text":"$-\\frac{8}{17}$"},{"key":"d","text":"$\\frac{15}{17}$"}]$j$::jsonb, 'engine:HM1.6.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 4) and not exists (select 1 from questions x where x.body = $j$$\cos\theta = \frac{8}{17}$ এবং θ চতুর্থ চতুর্ভাগে থাকলে sin θ এর মান কত?$j$ and x.source_note = 'engine:HM1.6.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$sin θ = ±√(1 − cos²θ) = ±15/17।
চতুর্থ চতুর্ভাগে sin ঋণাত্মক → $-\frac{15}{17}$।

অন্যগুলো কেন নয়:
- **খ:** এটা ভিন্ন অনুপাত।
- **গ:** sin² = 1 − cos²।
- **ঘ:** চতুর্থ চতুর্ভাগে sin ঋণাত্মক।

> চতুর্থ চতুর্ভাগে শুধু cos ও sec ধনাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\cos\theta = \frac{8}{17}$ এবং θ চতুর্থ চতুর্ভাগে থাকলে sin θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{15}{17}$"},{"key":"b","text":"$-\\frac{8}{17}$"},{"key":"c","text":"$-\\frac{8}{15}$"},{"key":"d","text":"$-\\frac{15}{17}$"}]$j$::jsonb, 'engine:HM1.6.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 4) and not exists (select 1 from questions x where x.body = $j$$\cos\theta = \frac{8}{17}$ এবং θ চতুর্থ চতুর্ভাগে থাকলে sin θ এর মান কত?$j$ and x.source_note = 'engine:HM1.6.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$sin θ = ±√(1 − cos²θ) = ±15/17।
চতুর্থ চতুর্ভাগে sin ঋণাত্মক → $-\frac{15}{17}$।

অন্যগুলো কেন নয়:
- **ক:** চতুর্থ চতুর্ভাগে sin ঋণাত্মক।
- **খ:** sin² = 1 − cos²।
- **গ:** এটা ভিন্ন অনুপাত।

> চতুর্থ চতুর্ভাগে শুধু cos ও sec ধনাত্মক।$j$ from q;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 6, 2); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$$\tan\theta = \frac{5}{12}$ এবং θ তৃতীয় চতুর্ভাগে অবস্থিত।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$$\tan\theta = \frac{5}{12}$ এবং θ তৃতীয় চতুর্ভাগে অবস্থিত।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 6, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$তৃতীয় চতুর্ভাগে কোন ত্রিকোণমিতিক অনুপাতগুলো ধনাত্মক?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$tan ও cot।$s$::text), null);
  tid := pg_temp.tid('hmath1', 6, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$sin θ ও cos θ এর মান নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$অতিভুজ 13; তৃতীয় চতুর্ভাগে sin θ = −5/13, cos θ = −12/13।$s$::text), null);
  tid := pg_temp.tid('hmath1', 6, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$$\frac{\sin\theta + \cos\theta}{\sec\theta + \csc\theta}$ এর মান নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$লব = −17/13; sec θ = −13/12, cosec θ = −13/5 → হর = −13(1/12 + 1/5) = −221/60; মান = (−17/13)/(−221/60) = 60/169।$s$::text), null);
  tid := pg_temp.tid('hmath1', 6, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$প্রমাণ করো যে $\frac{1 + \sin\theta}{\cos\theta} = \sec\theta + \tan\theta$ এবং উদ্দীপকের মান দিয়ে উভয় পক্ষ যাচাই করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$বাম = 1/cosθ + sinθ/cosθ = secθ + tanθ ✓। মান: বাম = (1 − 5/13)/(−12/13) = (8/13)(−13/12) = −2/3; ডান = −13/12 + 5/12 = −8/12 = −2/3 ✓।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 6, 1); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি ঘড়ির মিনিটের কাঁটা 14 cm লম্বা এবং ঘণ্টার কাঁটা 10 cm লম্বা। সকাল 9:00 টা থেকে 9:20 পর্যন্ত সময় পর্যবেক্ষণ করা হলো। (π = 22/7)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি ঘড়ির মিনিটের কাঁটা 14 cm লম্বা এবং ঘণ্টার কাঁটা 10 cm লম্বা। সকাল 9:00 টা থেকে 9:20 পর্যন্ত সময় পর্যবেক্ষণ করা হলো। (π = 22/7)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 6, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$1 রেডিয়ান কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$বৃত্তের ব্যাসার্ধের সমান দৈর্ঘ্যের চাপ কেন্দ্রে যে কোণ উৎপন্ন করে।$s$::text), null);
  tid := pg_temp.tid('hmath1', 6, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$20 মিনিটে মিনিটের কাঁটা কত রেডিয়ান কোণ ঘোরে?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$60 মিনিটে 2π, তাই 20 মিনিটে 2π/3 রেডিয়ান (120°)।$s$::text), null);
  tid := pg_temp.tid('hmath1', 6, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$এই সময়ে মিনিটের কাঁটার মাথা কত দূরত্ব অতিক্রম করে?$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$s = rθ = 14 × 2π/3 = 14 × 2 × 22/(7 × 3) = 88/3 ≈ 29.33 cm।$s$::text), null);
  tid := pg_temp.tid('hmath1', 6, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$9:20 এ দুই কাঁটার মধ্যবর্তী কোণ রেডিয়ানে নির্ণয় করো এবং কাঁটা দুটির মাথার দূরত্ব নির্ণয় করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$মিনিটের কাঁটা 120° (12 থেকে), ঘণ্টার কাঁটা 270° + 10° = 280°; ব্যবধান 160° = 8π/9। মাথার দূরত্ব = √(14² + 10² − 2·14·10·cos160°) ≈ 23.65 cm।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 6, 4); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$$\sin\theta + \cos\theta = \sqrt{2}\cos\theta$ এবং θ একটি সূক্ষ্মকোণ।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$$\sin\theta + \cos\theta = \sqrt{2}\cos\theta$ এবং θ একটি সূক্ষ্মকোণ।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 6, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$$\sin^2 30^\circ + \cos^2 60^\circ$ এর মান নির্ণয় করো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$1/4 + 1/4 = 1/2।$s$::text), null);
  tid := pg_temp.tid('hmath1', 6, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$দেখাও যে $\tan\theta = \sqrt{2} - 1$।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$উভয় পক্ষকে cos θ দিয়ে ভাগ করে: tan θ + 1 = √2 → tan θ = √2 − 1।$s$::text), null);
  tid := pg_temp.tid('hmath1', 6, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$প্রমাণ করো যে $\cos\theta - \sin\theta = \sqrt{2}\sin\theta$।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$sin θ = (√2 − 1)cos θ → cos θ = sin θ/(√2 − 1) = (√2 + 1) sin θ → cos θ − sin θ = √2 sin θ ✓।$s$::text), null);
  tid := pg_temp.tid('hmath1', 6, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$θ এর মান নির্ণয় করো এবং দেখাও যে θ = 22.5°।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$tan θ = √2 − 1 = tan 22.5° (কারণ tan 45° = 2tan22.5°/(1 − tan²22.5°) = 1 → t² + 2t − 1 = 0 → t = √2 − 1)। তাই θ = 22.5° = π/8।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 6, 3); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি কোণ θ = 300° এবং আরেকটি কোণ φ = −495°।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি কোণ θ = 300° এবং আরেকটি কোণ φ = −495°।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 6, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$θ কোন চতুর্ভাগে অবস্থিত?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$চতুর্থ চতুর্ভাগে (270° থেকে 360° এর মধ্যে)।$s$::text), null);
  tid := pg_temp.tid('hmath1', 6, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$θ কে রেডিয়ানে প্রকাশ করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$300 × π/180 = 5π/3।$s$::text), null);
  tid := pg_temp.tid('hmath1', 6, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$sin θ, cos θ ও tan θ এর মান নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$sin 300° = −√3/2, cos 300° = 1/2, tan 300° = −√3।$s$::text), null);
  tid := pg_temp.tid('hmath1', 6, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$φ এর অবস্থান নির্ণয় করে cos φ ও tan φ এর মান বের করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$−495° + 720° = 225° — তৃতীয় চতুর্ভাগ। cos φ = cos 225° = −1/√2, tan φ = tan 225° = 1।$s$::text), null);
end $do$;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.7.1.t001', pg_temp.tid('hmath1', 7, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.7.1.t001","topic":1,"level":2,"vars":{"z":{"set":[1]}},"contexts":[{"e":"\\sin(90^\\circ + \\theta)","v":"\\cos\\theta","w1":"-\\cos\\theta","w2":"\\sin\\theta","w3":"-\\sin\\theta"},{"e":"\\cos(180^\\circ - \\theta)","v":"-\\cos\\theta","w1":"\\cos\\theta","w2":"\\sin\\theta","w3":"-\\sin\\theta"},{"e":"\\tan(180^\\circ + \\theta)","v":"\\tan\\theta","w1":"-\\tan\\theta","w2":"\\cot\\theta","w3":"-\\cot\\theta"},{"e":"\\cos(270^\\circ + \\theta)","v":"\\sin\\theta","w1":"-\\sin\\theta","w2":"\\cos\\theta","w3":"-\\cos\\theta"},{"e":"\\sin(-\\theta)","v":"-\\sin\\theta","w1":"\\sin\\theta","w2":"\\cos\\theta","w3":"-\\cos\\theta"},{"e":"\\cot(90^\\circ - \\theta)","v":"\\tan\\theta","w1":"-\\tan\\theta","w2":"\\cot\\theta","w3":"-\\cot\\theta"},{"e":"\\sec(360^\\circ - \\theta)","v":"\\sec\\theta","w1":"-\\sec\\theta","w2":"\\csc\\theta","w3":"-\\csc\\theta"},{"e":"\\sin(270^\\circ - \\theta)","v":"-\\cos\\theta","w1":"\\cos\\theta","w2":"-\\sin\\theta","w3":"\\sin\\theta"}],"variants":[{"stems":["${e}$ এর সমান কোনটি?"],"answer_text":"${v}$","distractors":[{"text":"${w1}$","why":"কোণটি কোন চতুর্ভাগে তা দেখে চিহ্ন দাও।"},{"text":"${w2}$","why":"90° বা 270° এর সাথে অনুপাত বদলায়, 180°/360° এ বদলায় না।"},{"text":"${w3}$","why":"চিহ্ন ও অনুপাত দুটিই মিলাও।"}],"solution":["θ সূক্ষ্মকোণ ধরে চতুর্ভাগ নির্ণয় করো এবং 90°/270° হলে অনুপাত বদলাও।","${e} = {v}$।"]}],"concept":["n × 90° ± θ: n বিজোড় হলে sin ↔ cos, tan ↔ cot; চিহ্ন নির্ধারণ হয় চতুর্ভাগ দিয়ে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sec(360^\circ - \theta)$ এর সমান কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\sec\\theta$"},{"key":"b","text":"$-\\csc\\theta$"},{"key":"c","text":"$\\sec\\theta$"},{"key":"d","text":"$\\csc\\theta$"}]$j$::jsonb, 'engine:HM1.7.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 1) and not exists (select 1 from questions x where x.body = $j$$\sec(360^\circ - \theta)$ এর সমান কোনটি?$j$ and x.source_note = 'engine:HM1.7.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$θ সূক্ষ্মকোণ ধরে চতুর্ভাগ নির্ণয় করো এবং 90°/270° হলে অনুপাত বদলাও।
$\sec(360^\circ - \theta) = \sec\theta$।

অন্যগুলো কেন নয়:
- **ক:** কোণটি কোন চতুর্ভাগে তা দেখে চিহ্ন দাও।
- **খ:** চিহ্ন ও অনুপাত দুটিই মিলাও।
- **ঘ:** 90° বা 270° এর সাথে অনুপাত বদলায়, 180°/360° এ বদলায় না।

> n × 90° ± θ: n বিজোড় হলে sin ↔ cos, tan ↔ cot; চিহ্ন নির্ধারণ হয় চতুর্ভাগ দিয়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\cos(180^\circ - \theta)$ এর সমান কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\sin\\theta$"},{"key":"b","text":"$\\sin\\theta$"},{"key":"c","text":"$\\cos\\theta$"},{"key":"d","text":"$-\\cos\\theta$"}]$j$::jsonb, 'engine:HM1.7.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 1) and not exists (select 1 from questions x where x.body = $j$$\cos(180^\circ - \theta)$ এর সমান কোনটি?$j$ and x.source_note = 'engine:HM1.7.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$θ সূক্ষ্মকোণ ধরে চতুর্ভাগ নির্ণয় করো এবং 90°/270° হলে অনুপাত বদলাও।
$\cos(180^\circ - \theta) = -\cos\theta$।

অন্যগুলো কেন নয়:
- **ক:** চিহ্ন ও অনুপাত দুটিই মিলাও।
- **খ:** 90° বা 270° এর সাথে অনুপাত বদলায়, 180°/360° এ বদলায় না।
- **গ:** কোণটি কোন চতুর্ভাগে তা দেখে চিহ্ন দাও।

> n × 90° ± θ: n বিজোড় হলে sin ↔ cos, tan ↔ cot; চিহ্ন নির্ধারণ হয় চতুর্ভাগ দিয়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\tan(180^\circ + \theta)$ এর সমান কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\cot\\theta$"},{"key":"b","text":"$-\\cot\\theta$"},{"key":"c","text":"$\\tan\\theta$"},{"key":"d","text":"$-\\tan\\theta$"}]$j$::jsonb, 'engine:HM1.7.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 1) and not exists (select 1 from questions x where x.body = $j$$\tan(180^\circ + \theta)$ এর সমান কোনটি?$j$ and x.source_note = 'engine:HM1.7.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$θ সূক্ষ্মকোণ ধরে চতুর্ভাগ নির্ণয় করো এবং 90°/270° হলে অনুপাত বদলাও।
$\tan(180^\circ + \theta) = \tan\theta$।

অন্যগুলো কেন নয়:
- **ক:** 90° বা 270° এর সাথে অনুপাত বদলায়, 180°/360° এ বদলায় না।
- **খ:** চিহ্ন ও অনুপাত দুটিই মিলাও।
- **ঘ:** কোণটি কোন চতুর্ভাগে তা দেখে চিহ্ন দাও।

> n × 90° ± θ: n বিজোড় হলে sin ↔ cos, tan ↔ cot; চিহ্ন নির্ধারণ হয় চতুর্ভাগ দিয়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\cos(270^\circ + \theta)$ এর সমান কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\sin\\theta$"},{"key":"b","text":"$\\cos\\theta$"},{"key":"c","text":"$-\\sin\\theta$"},{"key":"d","text":"$-\\cos\\theta$"}]$j$::jsonb, 'engine:HM1.7.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 1) and not exists (select 1 from questions x where x.body = $j$$\cos(270^\circ + \theta)$ এর সমান কোনটি?$j$ and x.source_note = 'engine:HM1.7.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$θ সূক্ষ্মকোণ ধরে চতুর্ভাগ নির্ণয় করো এবং 90°/270° হলে অনুপাত বদলাও।
$\cos(270^\circ + \theta) = \sin\theta$।

অন্যগুলো কেন নয়:
- **খ:** 90° বা 270° এর সাথে অনুপাত বদলায়, 180°/360° এ বদলায় না।
- **গ:** কোণটি কোন চতুর্ভাগে তা দেখে চিহ্ন দাও।
- **ঘ:** চিহ্ন ও অনুপাত দুটিই মিলাও।

> n × 90° ± θ: n বিজোড় হলে sin ↔ cos, tan ↔ cot; চিহ্ন নির্ধারণ হয় চতুর্ভাগ দিয়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\tan(180^\circ + \theta)$ এর সমান কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\tan\\theta$"},{"key":"b","text":"$\\cot\\theta$"},{"key":"c","text":"$\\tan\\theta$"},{"key":"d","text":"$-\\cot\\theta$"}]$j$::jsonb, 'engine:HM1.7.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 1) and not exists (select 1 from questions x where x.body = $j$$\tan(180^\circ + \theta)$ এর সমান কোনটি?$j$ and x.source_note = 'engine:HM1.7.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$θ সূক্ষ্মকোণ ধরে চতুর্ভাগ নির্ণয় করো এবং 90°/270° হলে অনুপাত বদলাও।
$\tan(180^\circ + \theta) = \tan\theta$।

অন্যগুলো কেন নয়:
- **ক:** কোণটি কোন চতুর্ভাগে তা দেখে চিহ্ন দাও।
- **খ:** 90° বা 270° এর সাথে অনুপাত বদলায়, 180°/360° এ বদলায় না।
- **ঘ:** চিহ্ন ও অনুপাত দুটিই মিলাও।

> n × 90° ± θ: n বিজোড় হলে sin ↔ cos, tan ↔ cot; চিহ্ন নির্ধারণ হয় চতুর্ভাগ দিয়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\cos(270^\circ + \theta)$ এর সমান কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\cos\\theta$"},{"key":"b","text":"$\\cos\\theta$"},{"key":"c","text":"$-\\sin\\theta$"},{"key":"d","text":"$\\sin\\theta$"}]$j$::jsonb, 'engine:HM1.7.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 1) and not exists (select 1 from questions x where x.body = $j$$\cos(270^\circ + \theta)$ এর সমান কোনটি?$j$ and x.source_note = 'engine:HM1.7.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$θ সূক্ষ্মকোণ ধরে চতুর্ভাগ নির্ণয় করো এবং 90°/270° হলে অনুপাত বদলাও।
$\cos(270^\circ + \theta) = \sin\theta$।

অন্যগুলো কেন নয়:
- **ক:** চিহ্ন ও অনুপাত দুটিই মিলাও।
- **খ:** 90° বা 270° এর সাথে অনুপাত বদলায়, 180°/360° এ বদলায় না।
- **গ:** কোণটি কোন চতুর্ভাগে তা দেখে চিহ্ন দাও।

> n × 90° ± θ: n বিজোড় হলে sin ↔ cos, tan ↔ cot; চিহ্ন নির্ধারণ হয় চতুর্ভাগ দিয়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sec(360^\circ - \theta)$ এর সমান কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\sec\\theta$"},{"key":"b","text":"$-\\csc\\theta$"},{"key":"c","text":"$-\\sec\\theta$"},{"key":"d","text":"$\\csc\\theta$"}]$j$::jsonb, 'engine:HM1.7.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 1) and not exists (select 1 from questions x where x.body = $j$$\sec(360^\circ - \theta)$ এর সমান কোনটি?$j$ and x.source_note = 'engine:HM1.7.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$θ সূক্ষ্মকোণ ধরে চতুর্ভাগ নির্ণয় করো এবং 90°/270° হলে অনুপাত বদলাও।
$\sec(360^\circ - \theta) = \sec\theta$।

অন্যগুলো কেন নয়:
- **খ:** চিহ্ন ও অনুপাত দুটিই মিলাও।
- **গ:** কোণটি কোন চতুর্ভাগে তা দেখে চিহ্ন দাও।
- **ঘ:** 90° বা 270° এর সাথে অনুপাত বদলায়, 180°/360° এ বদলায় না।

> n × 90° ± θ: n বিজোড় হলে sin ↔ cos, tan ↔ cot; চিহ্ন নির্ধারণ হয় চতুর্ভাগ দিয়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin(-\theta)$ এর সমান কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\sin\\theta$"},{"key":"b","text":"$\\sin\\theta$"},{"key":"c","text":"$\\cos\\theta$"},{"key":"d","text":"$-\\cos\\theta$"}]$j$::jsonb, 'engine:HM1.7.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 1) and not exists (select 1 from questions x where x.body = $j$$\sin(-\theta)$ এর সমান কোনটি?$j$ and x.source_note = 'engine:HM1.7.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$θ সূক্ষ্মকোণ ধরে চতুর্ভাগ নির্ণয় করো এবং 90°/270° হলে অনুপাত বদলাও।
$\sin(-\theta) = -\sin\theta$।

অন্যগুলো কেন নয়:
- **খ:** কোণটি কোন চতুর্ভাগে তা দেখে চিহ্ন দাও।
- **গ:** 90° বা 270° এর সাথে অনুপাত বদলায়, 180°/360° এ বদলায় না।
- **ঘ:** চিহ্ন ও অনুপাত দুটিই মিলাও।

> n × 90° ± θ: n বিজোড় হলে sin ↔ cos, tan ↔ cot; চিহ্ন নির্ধারণ হয় চতুর্ভাগ দিয়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\cos(180^\circ - \theta)$ এর সমান কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\sin\\theta$"},{"key":"b","text":"$-\\sin\\theta$"},{"key":"c","text":"$-\\cos\\theta$"},{"key":"d","text":"$\\cos\\theta$"}]$j$::jsonb, 'engine:HM1.7.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 1) and not exists (select 1 from questions x where x.body = $j$$\cos(180^\circ - \theta)$ এর সমান কোনটি?$j$ and x.source_note = 'engine:HM1.7.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$θ সূক্ষ্মকোণ ধরে চতুর্ভাগ নির্ণয় করো এবং 90°/270° হলে অনুপাত বদলাও।
$\cos(180^\circ - \theta) = -\cos\theta$।

অন্যগুলো কেন নয়:
- **ক:** 90° বা 270° এর সাথে অনুপাত বদলায়, 180°/360° এ বদলায় না।
- **খ:** চিহ্ন ও অনুপাত দুটিই মিলাও।
- **ঘ:** কোণটি কোন চতুর্ভাগে তা দেখে চিহ্ন দাও।

> n × 90° ± θ: n বিজোড় হলে sin ↔ cos, tan ↔ cot; চিহ্ন নির্ধারণ হয় চতুর্ভাগ দিয়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\tan(180^\circ + \theta)$ এর সমান কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\tan\\theta$"},{"key":"b","text":"$\\cot\\theta$"},{"key":"c","text":"$-\\cot\\theta$"},{"key":"d","text":"$\\tan\\theta$"}]$j$::jsonb, 'engine:HM1.7.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 1) and not exists (select 1 from questions x where x.body = $j$$\tan(180^\circ + \theta)$ এর সমান কোনটি?$j$ and x.source_note = 'engine:HM1.7.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$θ সূক্ষ্মকোণ ধরে চতুর্ভাগ নির্ণয় করো এবং 90°/270° হলে অনুপাত বদলাও।
$\tan(180^\circ + \theta) = \tan\theta$।

অন্যগুলো কেন নয়:
- **ক:** কোণটি কোন চতুর্ভাগে তা দেখে চিহ্ন দাও।
- **খ:** 90° বা 270° এর সাথে অনুপাত বদলায়, 180°/360° এ বদলায় না।
- **গ:** চিহ্ন ও অনুপাত দুটিই মিলাও।

> n × 90° ± θ: n বিজোড় হলে sin ↔ cos, tan ↔ cot; চিহ্ন নির্ধারণ হয় চতুর্ভাগ দিয়ে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.7.2.t001', pg_temp.tid('hmath1', 7, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.7.2.t001","topic":2,"level":2,"vars":{"z":{"set":[1]}},"contexts":[{"c":5,"s":12,"h":13},{"c":12,"s":5,"h":13},{"c":8,"s":15,"h":17},{"c":15,"s":8,"h":17}],"variants":[{"stems":["A ও B সূক্ষ্মকোণ এবং sin A = 3/5, cos B = {c}/{h} হলে sin(A + B) এর মান কত?"],"answer":"(3*c + 4*s)/(5*h)","format":"exact","distractors":[{"expr":"(3*c - 4*s)/(5*h)","why":"sin(A + B) = sinA cosB + cosA sinB।"},{"expr":"(4*c - 3*s)/(5*h)","why":"এটা cos(A + B)।"},{"expr":"(4*c + 3*s)/(5*h)","why":"sin ও cos গুলিয়েছে।"}],"solution":["cos A = 4/5, sin B = {s}/{h}।","sin(A + B) = (3/5)({c}/{h}) + (4/5)({s}/{h}) = {=(3*c+4*s)/(5*h)|exact}।"]}],"concept":["sin(A ± B) = sinA cosB ± cosA sinB।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A ও B সূক্ষ্মকোণ এবং sin A = 3/5, cos B = 5/13 হলে sin(A + B) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{16}{65}$"},{"key":"b","text":"$-\\frac{33}{65}$"},{"key":"c","text":"$\\frac{56}{65}$"},{"key":"d","text":"$\\frac{63}{65}$"}]$j$::jsonb, 'engine:HM1.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 2) and not exists (select 1 from questions x where x.body = $j$A ও B সূক্ষ্মকোণ এবং sin A = 3/5, cos B = 5/13 হলে sin(A + B) এর মান কত?$j$ and x.source_note = 'engine:HM1.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$cos A = 4/5, sin B = 12/13।
sin(A + B) = (3/5)(5/13) + (4/5)(12/13) = $\frac{63}{65}$।

অন্যগুলো কেন নয়:
- **ক:** এটা cos(A + B)।
- **খ:** sin(A + B) = sinA cosB + cosA sinB।
- **গ:** sin ও cos গুলিয়েছে।

> sin(A ± B) = sinA cosB ± cosA sinB।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A ও B সূক্ষ্মকোণ এবং sin A = 3/5, cos B = 5/13 হলে sin(A + B) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{33}{65}$"},{"key":"b","text":"$\\frac{63}{65}$"},{"key":"c","text":"$\\frac{56}{65}$"},{"key":"d","text":"$-\\frac{16}{65}$"}]$j$::jsonb, 'engine:HM1.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 2) and not exists (select 1 from questions x where x.body = $j$A ও B সূক্ষ্মকোণ এবং sin A = 3/5, cos B = 5/13 হলে sin(A + B) এর মান কত?$j$ and x.source_note = 'engine:HM1.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$cos A = 4/5, sin B = 12/13।
sin(A + B) = (3/5)(5/13) + (4/5)(12/13) = $\frac{63}{65}$।

অন্যগুলো কেন নয়:
- **ক:** sin(A + B) = sinA cosB + cosA sinB।
- **গ:** sin ও cos গুলিয়েছে।
- **ঘ:** এটা cos(A + B)।

> sin(A ± B) = sinA cosB ± cosA sinB।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A ও B সূক্ষ্মকোণ এবং sin A = 3/5, cos B = 15/17 হলে sin(A + B) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{77}{85}$"},{"key":"b","text":"$\\frac{84}{85}$"},{"key":"c","text":"$\\frac{13}{85}$"},{"key":"d","text":"$\\frac{36}{85}$"}]$j$::jsonb, 'engine:HM1.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 2) and not exists (select 1 from questions x where x.body = $j$A ও B সূক্ষ্মকোণ এবং sin A = 3/5, cos B = 15/17 হলে sin(A + B) এর মান কত?$j$ and x.source_note = 'engine:HM1.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$cos A = 4/5, sin B = 8/17।
sin(A + B) = (3/5)(15/17) + (4/5)(8/17) = $\frac{77}{85}$।

অন্যগুলো কেন নয়:
- **খ:** sin ও cos গুলিয়েছে।
- **গ:** sin(A + B) = sinA cosB + cosA sinB।
- **ঘ:** এটা cos(A + B)।

> sin(A ± B) = sinA cosB ± cosA sinB।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A ও B সূক্ষ্মকোণ এবং sin A = 3/5, cos B = 12/13 হলে sin(A + B) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{16}{65}$"},{"key":"b","text":"$\\frac{63}{65}$"},{"key":"c","text":"$\\frac{33}{65}$"},{"key":"d","text":"$\\frac{56}{65}$"}]$j$::jsonb, 'engine:HM1.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 2) and not exists (select 1 from questions x where x.body = $j$A ও B সূক্ষ্মকোণ এবং sin A = 3/5, cos B = 12/13 হলে sin(A + B) এর মান কত?$j$ and x.source_note = 'engine:HM1.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$cos A = 4/5, sin B = 5/13।
sin(A + B) = (3/5)(12/13) + (4/5)(5/13) = $\frac{56}{65}$।

অন্যগুলো কেন নয়:
- **ক:** sin(A + B) = sinA cosB + cosA sinB।
- **খ:** sin ও cos গুলিয়েছে।
- **গ:** এটা cos(A + B)।

> sin(A ± B) = sinA cosB ± cosA sinB।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A ও B সূক্ষ্মকোণ এবং sin A = 3/5, cos B = 12/13 হলে sin(A + B) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{56}{65}$"},{"key":"b","text":"$\\frac{33}{65}$"},{"key":"c","text":"$\\frac{16}{65}$"},{"key":"d","text":"$\\frac{63}{65}$"}]$j$::jsonb, 'engine:HM1.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 2) and not exists (select 1 from questions x where x.body = $j$A ও B সূক্ষ্মকোণ এবং sin A = 3/5, cos B = 12/13 হলে sin(A + B) এর মান কত?$j$ and x.source_note = 'engine:HM1.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$cos A = 4/5, sin B = 5/13।
sin(A + B) = (3/5)(12/13) + (4/5)(5/13) = $\frac{56}{65}$।

অন্যগুলো কেন নয়:
- **খ:** এটা cos(A + B)।
- **গ:** sin(A + B) = sinA cosB + cosA sinB।
- **ঘ:** sin ও cos গুলিয়েছে।

> sin(A ± B) = sinA cosB ± cosA sinB।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A ও B সূক্ষ্মকোণ এবং sin A = 3/5, cos B = 15/17 হলে sin(A + B) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{84}{85}$"},{"key":"b","text":"$\\frac{36}{85}$"},{"key":"c","text":"$\\frac{13}{85}$"},{"key":"d","text":"$\\frac{77}{85}$"}]$j$::jsonb, 'engine:HM1.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 2) and not exists (select 1 from questions x where x.body = $j$A ও B সূক্ষ্মকোণ এবং sin A = 3/5, cos B = 15/17 হলে sin(A + B) এর মান কত?$j$ and x.source_note = 'engine:HM1.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$cos A = 4/5, sin B = 8/17।
sin(A + B) = (3/5)(15/17) + (4/5)(8/17) = $\frac{77}{85}$।

অন্যগুলো কেন নয়:
- **ক:** sin ও cos গুলিয়েছে।
- **খ:** এটা cos(A + B)।
- **গ:** sin(A + B) = sinA cosB + cosA sinB।

> sin(A ± B) = sinA cosB ± cosA sinB।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A ও B সূক্ষ্মকোণ এবং sin A = 3/5, cos B = 15/17 হলে sin(A + B) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{36}{85}$"},{"key":"b","text":"$\\frac{13}{85}$"},{"key":"c","text":"$\\frac{84}{85}$"},{"key":"d","text":"$\\frac{77}{85}$"}]$j$::jsonb, 'engine:HM1.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 2) and not exists (select 1 from questions x where x.body = $j$A ও B সূক্ষ্মকোণ এবং sin A = 3/5, cos B = 15/17 হলে sin(A + B) এর মান কত?$j$ and x.source_note = 'engine:HM1.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$cos A = 4/5, sin B = 8/17।
sin(A + B) = (3/5)(15/17) + (4/5)(8/17) = $\frac{77}{85}$।

অন্যগুলো কেন নয়:
- **ক:** এটা cos(A + B)।
- **খ:** sin(A + B) = sinA cosB + cosA sinB।
- **গ:** sin ও cos গুলিয়েছে।

> sin(A ± B) = sinA cosB ± cosA sinB।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A ও B সূক্ষ্মকোণ এবং sin A = 3/5, cos B = 12/13 হলে sin(A + B) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{33}{65}$"},{"key":"b","text":"$\\frac{16}{65}$"},{"key":"c","text":"$\\frac{63}{65}$"},{"key":"d","text":"$\\frac{56}{65}$"}]$j$::jsonb, 'engine:HM1.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 2) and not exists (select 1 from questions x where x.body = $j$A ও B সূক্ষ্মকোণ এবং sin A = 3/5, cos B = 12/13 হলে sin(A + B) এর মান কত?$j$ and x.source_note = 'engine:HM1.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$cos A = 4/5, sin B = 5/13।
sin(A + B) = (3/5)(12/13) + (4/5)(5/13) = $\frac{56}{65}$।

অন্যগুলো কেন নয়:
- **ক:** এটা cos(A + B)।
- **খ:** sin(A + B) = sinA cosB + cosA sinB।
- **গ:** sin ও cos গুলিয়েছে।

> sin(A ± B) = sinA cosB ± cosA sinB।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A ও B সূক্ষ্মকোণ এবং sin A = 3/5, cos B = 12/13 হলে sin(A + B) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{16}{65}$"},{"key":"b","text":"$\\frac{56}{65}$"},{"key":"c","text":"$\\frac{63}{65}$"},{"key":"d","text":"$\\frac{33}{65}$"}]$j$::jsonb, 'engine:HM1.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 2) and not exists (select 1 from questions x where x.body = $j$A ও B সূক্ষ্মকোণ এবং sin A = 3/5, cos B = 12/13 হলে sin(A + B) এর মান কত?$j$ and x.source_note = 'engine:HM1.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$cos A = 4/5, sin B = 5/13।
sin(A + B) = (3/5)(12/13) + (4/5)(5/13) = $\frac{56}{65}$।

অন্যগুলো কেন নয়:
- **ক:** sin(A + B) = sinA cosB + cosA sinB।
- **গ:** sin ও cos গুলিয়েছে।
- **ঘ:** এটা cos(A + B)।

> sin(A ± B) = sinA cosB ± cosA sinB।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A ও B সূক্ষ্মকোণ এবং sin A = 3/5, cos B = 8/17 হলে sin(A + B) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{36}{85}$"},{"key":"b","text":"$\\frac{84}{85}$"},{"key":"c","text":"$\\frac{77}{85}$"},{"key":"d","text":"$-\\frac{13}{85}$"}]$j$::jsonb, 'engine:HM1.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 2) and not exists (select 1 from questions x where x.body = $j$A ও B সূক্ষ্মকোণ এবং sin A = 3/5, cos B = 8/17 হলে sin(A + B) এর মান কত?$j$ and x.source_note = 'engine:HM1.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$cos A = 4/5, sin B = 15/17।
sin(A + B) = (3/5)(8/17) + (4/5)(15/17) = $\frac{84}{85}$।

অন্যগুলো কেন নয়:
- **ক:** sin(A + B) = sinA cosB + cosA sinB।
- **গ:** sin ও cos গুলিয়েছে।
- **ঘ:** এটা cos(A + B)।

> sin(A ± B) = sinA cosB ± cosA sinB।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.7.3.t001', pg_temp.tid('hmath1', 7, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.7.3.t001","topic":3,"level":2,"vars":{"a":{"set":[3,5,8]},"b":{"set":[4,12,15]}},"variants":[{"stems":["$\\sin\\theta = \\frac{{a}}{{=sqrt(a*a+b*b)}}$ (θ সূক্ষ্মকোণ) হলে sin 2θ এর মান কত?"],"answer":"2*a*b/(a*a+b*b)","format":"exact","positive":true,"distractors":[{"expr":"2*a/sqrt(a*a+b*b)","why":"sin 2θ = 2 sinθ cosθ।"},{"expr":"(b*b-a*a)/(a*a+b*b)","why":"এটা cos 2θ।"},{"expr":"a*b/(a*a+b*b)","why":"2 গুণ।"}],"solution":["cos θ = {b}/{=sqrt(a*a+b*b)}।","sin 2θ = 2 × {a} × {b}/{=a*a+b*b} = {=2*a*b/(a*a+b*b)|exact}।"]}],"concept":["cos 2θ = cos²θ − sin²θ = 1 − 2sin²θ।"],"constraints":["sqrt(a*a+b*b) == floor(sqrt(a*a+b*b))"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin\theta = \frac{3}{5}$ (θ সূক্ষ্মকোণ) হলে sin 2θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{24}{25}$"},{"key":"b","text":"$\\frac{6}{5}$"},{"key":"c","text":"$\\frac{7}{25}$"},{"key":"d","text":"$\\frac{12}{25}$"}]$j$::jsonb, 'engine:HM1.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$$\sin\theta = \frac{3}{5}$ (θ সূক্ষ্মকোণ) হলে sin 2θ এর মান কত?$j$ and x.source_note = 'engine:HM1.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$cos θ = 4/5।
sin 2θ = 2 × 3 × 4/25 = $\frac{24}{25}$।

অন্যগুলো কেন নয়:
- **খ:** sin 2θ = 2 sinθ cosθ।
- **গ:** এটা cos 2θ।
- **ঘ:** 2 গুণ।

> cos 2θ = cos²θ − sin²θ = 1 − 2sin²θ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin\theta = \frac{5}{13}$ (θ সূক্ষ্মকোণ) হলে sin 2θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{120}{169}$"},{"key":"b","text":"$\\frac{10}{13}$"},{"key":"c","text":"$\\frac{60}{169}$"},{"key":"d","text":"$\\frac{119}{169}$"}]$j$::jsonb, 'engine:HM1.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$$\sin\theta = \frac{5}{13}$ (θ সূক্ষ্মকোণ) হলে sin 2θ এর মান কত?$j$ and x.source_note = 'engine:HM1.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$cos θ = 12/13।
sin 2θ = 2 × 5 × 12/169 = $\frac{120}{169}$।

অন্যগুলো কেন নয়:
- **খ:** sin 2θ = 2 sinθ cosθ।
- **গ:** 2 গুণ।
- **ঘ:** এটা cos 2θ।

> cos 2θ = cos²θ − sin²θ = 1 − 2sin²θ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin\theta = \frac{5}{13}$ (θ সূক্ষ্মকোণ) হলে sin 2θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{60}{169}$"},{"key":"b","text":"$\\frac{120}{169}$"},{"key":"c","text":"$\\frac{119}{169}$"},{"key":"d","text":"$\\frac{10}{13}$"}]$j$::jsonb, 'engine:HM1.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$$\sin\theta = \frac{5}{13}$ (θ সূক্ষ্মকোণ) হলে sin 2θ এর মান কত?$j$ and x.source_note = 'engine:HM1.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$cos θ = 12/13।
sin 2θ = 2 × 5 × 12/169 = $\frac{120}{169}$।

অন্যগুলো কেন নয়:
- **ক:** 2 গুণ।
- **গ:** এটা cos 2θ।
- **ঘ:** sin 2θ = 2 sinθ cosθ।

> cos 2θ = cos²θ − sin²θ = 1 − 2sin²θ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin\theta = \frac{5}{13}$ (θ সূক্ষ্মকোণ) হলে sin 2θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{120}{169}$"},{"key":"b","text":"$\\frac{10}{13}$"},{"key":"c","text":"$\\frac{119}{169}$"},{"key":"d","text":"$\\frac{60}{169}$"}]$j$::jsonb, 'engine:HM1.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$$\sin\theta = \frac{5}{13}$ (θ সূক্ষ্মকোণ) হলে sin 2θ এর মান কত?$j$ and x.source_note = 'engine:HM1.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$cos θ = 12/13।
sin 2θ = 2 × 5 × 12/169 = $\frac{120}{169}$।

অন্যগুলো কেন নয়:
- **খ:** sin 2θ = 2 sinθ cosθ।
- **গ:** এটা cos 2θ।
- **ঘ:** 2 গুণ।

> cos 2θ = cos²θ − sin²θ = 1 − 2sin²θ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin\theta = \frac{8}{17}$ (θ সূক্ষ্মকোণ) হলে sin 2θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{120}{289}$"},{"key":"b","text":"$\\frac{161}{289}$"},{"key":"c","text":"$\\frac{16}{17}$"},{"key":"d","text":"$\\frac{240}{289}$"}]$j$::jsonb, 'engine:HM1.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$$\sin\theta = \frac{8}{17}$ (θ সূক্ষ্মকোণ) হলে sin 2θ এর মান কত?$j$ and x.source_note = 'engine:HM1.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$cos θ = 15/17।
sin 2θ = 2 × 8 × 15/289 = $\frac{240}{289}$।

অন্যগুলো কেন নয়:
- **ক:** 2 গুণ।
- **খ:** এটা cos 2θ।
- **গ:** sin 2θ = 2 sinθ cosθ।

> cos 2θ = cos²θ − sin²θ = 1 − 2sin²θ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin\theta = \frac{5}{13}$ (θ সূক্ষ্মকোণ) হলে sin 2θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{120}{169}$"},{"key":"b","text":"$\\frac{60}{169}$"},{"key":"c","text":"$\\frac{119}{169}$"},{"key":"d","text":"$\\frac{10}{13}$"}]$j$::jsonb, 'engine:HM1.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$$\sin\theta = \frac{5}{13}$ (θ সূক্ষ্মকোণ) হলে sin 2θ এর মান কত?$j$ and x.source_note = 'engine:HM1.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$cos θ = 12/13।
sin 2θ = 2 × 5 × 12/169 = $\frac{120}{169}$।

অন্যগুলো কেন নয়:
- **খ:** 2 গুণ।
- **গ:** এটা cos 2θ।
- **ঘ:** sin 2θ = 2 sinθ cosθ।

> cos 2θ = cos²θ − sin²θ = 1 − 2sin²θ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin\theta = \frac{3}{5}$ (θ সূক্ষ্মকোণ) হলে sin 2θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{12}{25}$"},{"key":"b","text":"$\\frac{24}{25}$"},{"key":"c","text":"$\\frac{6}{5}$"},{"key":"d","text":"$\\frac{7}{25}$"}]$j$::jsonb, 'engine:HM1.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$$\sin\theta = \frac{3}{5}$ (θ সূক্ষ্মকোণ) হলে sin 2θ এর মান কত?$j$ and x.source_note = 'engine:HM1.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$cos θ = 4/5।
sin 2θ = 2 × 3 × 4/25 = $\frac{24}{25}$।

অন্যগুলো কেন নয়:
- **ক:** 2 গুণ।
- **গ:** sin 2θ = 2 sinθ cosθ।
- **ঘ:** এটা cos 2θ।

> cos 2θ = cos²θ − sin²θ = 1 − 2sin²θ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin\theta = \frac{8}{17}$ (θ সূক্ষ্মকোণ) হলে sin 2θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{16}{17}$"},{"key":"b","text":"$\\frac{120}{289}$"},{"key":"c","text":"$\\frac{161}{289}$"},{"key":"d","text":"$\\frac{240}{289}$"}]$j$::jsonb, 'engine:HM1.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$$\sin\theta = \frac{8}{17}$ (θ সূক্ষ্মকোণ) হলে sin 2θ এর মান কত?$j$ and x.source_note = 'engine:HM1.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$cos θ = 15/17।
sin 2θ = 2 × 8 × 15/289 = $\frac{240}{289}$।

অন্যগুলো কেন নয়:
- **ক:** sin 2θ = 2 sinθ cosθ।
- **খ:** 2 গুণ।
- **গ:** এটা cos 2θ।

> cos 2θ = cos²θ − sin²θ = 1 − 2sin²θ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin\theta = \frac{3}{5}$ (θ সূক্ষ্মকোণ) হলে sin 2θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{6}{5}$"},{"key":"b","text":"$\\frac{7}{25}$"},{"key":"c","text":"$\\frac{12}{25}$"},{"key":"d","text":"$\\frac{24}{25}$"}]$j$::jsonb, 'engine:HM1.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$$\sin\theta = \frac{3}{5}$ (θ সূক্ষ্মকোণ) হলে sin 2θ এর মান কত?$j$ and x.source_note = 'engine:HM1.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$cos θ = 4/5।
sin 2θ = 2 × 3 × 4/25 = $\frac{24}{25}$।

অন্যগুলো কেন নয়:
- **ক:** sin 2θ = 2 sinθ cosθ।
- **খ:** এটা cos 2θ।
- **গ:** 2 গুণ।

> cos 2θ = cos²θ − sin²θ = 1 − 2sin²θ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\sin\theta = \frac{5}{13}$ (θ সূক্ষ্মকোণ) হলে sin 2θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{60}{169}$"},{"key":"b","text":"$\\frac{10}{13}$"},{"key":"c","text":"$\\frac{119}{169}$"},{"key":"d","text":"$\\frac{120}{169}$"}]$j$::jsonb, 'engine:HM1.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$$\sin\theta = \frac{5}{13}$ (θ সূক্ষ্মকোণ) হলে sin 2θ এর মান কত?$j$ and x.source_note = 'engine:HM1.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$cos θ = 12/13।
sin 2θ = 2 × 5 × 12/169 = $\frac{120}{169}$।

অন্যগুলো কেন নয়:
- **ক:** 2 গুণ।
- **খ:** sin 2θ = 2 sinθ cosθ।
- **গ:** এটা cos 2θ।

> cos 2θ = cos²θ − sin²θ = 1 − 2sin²θ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.7.3.t002', pg_temp.tid('hmath1', 7, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.7.3.t002","topic":3,"level":2,"vars":{"t":{"set":[2,3,4]}},"variants":[{"stems":["$\\tan\\theta = \\frac{1}{{t}}$ হলে tan 2θ এর মান কত?"],"answer":"2*t/(t*t-1)","format":"frac","positive":true,"distractors":[{"expr":"2/t","why":"tan 2θ = 2tanθ/(1 − tan²θ)।"},{"expr":"2*t/(t*t+1)","why":"এটা sin 2θ।"},{"expr":"(t*t-1)/(2*t)","why":"উল্টো।"}],"solution":["tan 2θ = 2tanθ/(1 − tan²θ) = (2/{t})/(1 − 1/{=t*t})।","= {=2*t/(t*t-1)|frac}।"]}],"concept":["sin 2θ = 2tanθ/(1 + tan²θ)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\tan\theta = \frac{1}{3}$ হলে tan 2θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{3}{5}$"},{"key":"b","text":"$\\frac{2}{3}$"},{"key":"c","text":"$\\frac{3}{4}$"},{"key":"d","text":"$\\frac{4}{3}$"}]$j$::jsonb, 'engine:HM1.7.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$$\tan\theta = \frac{1}{3}$ হলে tan 2θ এর মান কত?$j$ and x.source_note = 'engine:HM1.7.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$tan 2θ = 2tanθ/(1 − tan²θ) = (2/3)/(1 − 1/9)।
= $\frac{3}{4}$।

অন্যগুলো কেন নয়:
- **ক:** এটা sin 2θ।
- **খ:** tan 2θ = 2tanθ/(1 − tan²θ)।
- **ঘ:** উল্টো।

> sin 2θ = 2tanθ/(1 + tan²θ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\tan\theta = \frac{1}{2}$ হলে tan 2θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{3}{4}$"},{"key":"b","text":"$\\frac{4}{3}$"},{"key":"c","text":"$\\frac{4}{5}$"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM1.7.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$$\tan\theta = \frac{1}{2}$ হলে tan 2θ এর মান কত?$j$ and x.source_note = 'engine:HM1.7.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$tan 2θ = 2tanθ/(1 − tan²θ) = (2/2)/(1 − 1/4)।
= $\frac{4}{3}$।

অন্যগুলো কেন নয়:
- **ক:** উল্টো।
- **গ:** এটা sin 2θ।
- **ঘ:** tan 2θ = 2tanθ/(1 − tan²θ)।

> sin 2θ = 2tanθ/(1 + tan²θ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\tan\theta = \frac{1}{2}$ হলে tan 2θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"$\\frac{3}{4}$"},{"key":"c","text":"$\\frac{4}{5}$"},{"key":"d","text":"$\\frac{4}{3}$"}]$j$::jsonb, 'engine:HM1.7.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$$\tan\theta = \frac{1}{2}$ হলে tan 2θ এর মান কত?$j$ and x.source_note = 'engine:HM1.7.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$tan 2θ = 2tanθ/(1 − tan²θ) = (2/2)/(1 − 1/4)।
= $\frac{4}{3}$।

অন্যগুলো কেন নয়:
- **ক:** tan 2θ = 2tanθ/(1 − tan²θ)।
- **খ:** উল্টো।
- **গ:** এটা sin 2θ।

> sin 2θ = 2tanθ/(1 + tan²θ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\tan\theta = \frac{1}{2}$ হলে tan 2θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{4}{5}$"},{"key":"b","text":"1"},{"key":"c","text":"$\\frac{3}{4}$"},{"key":"d","text":"$\\frac{4}{3}$"}]$j$::jsonb, 'engine:HM1.7.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$$\tan\theta = \frac{1}{2}$ হলে tan 2θ এর মান কত?$j$ and x.source_note = 'engine:HM1.7.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$tan 2θ = 2tanθ/(1 − tan²θ) = (2/2)/(1 − 1/4)।
= $\frac{4}{3}$।

অন্যগুলো কেন নয়:
- **ক:** এটা sin 2θ।
- **খ:** tan 2θ = 2tanθ/(1 − tan²θ)।
- **গ:** উল্টো।

> sin 2θ = 2tanθ/(1 + tan²θ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\tan\theta = \frac{1}{2}$ হলে tan 2θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{4}{3}$"},{"key":"b","text":"$\\frac{4}{5}$"},{"key":"c","text":"$\\frac{3}{4}$"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM1.7.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$$\tan\theta = \frac{1}{2}$ হলে tan 2θ এর মান কত?$j$ and x.source_note = 'engine:HM1.7.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$tan 2θ = 2tanθ/(1 − tan²θ) = (2/2)/(1 − 1/4)।
= $\frac{4}{3}$।

অন্যগুলো কেন নয়:
- **খ:** এটা sin 2θ।
- **গ:** উল্টো।
- **ঘ:** tan 2θ = 2tanθ/(1 − tan²θ)।

> sin 2θ = 2tanθ/(1 + tan²θ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\tan\theta = \frac{1}{2}$ হলে tan 2θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"$\\frac{4}{5}$"},{"key":"c","text":"$\\frac{4}{3}$"},{"key":"d","text":"$\\frac{3}{4}$"}]$j$::jsonb, 'engine:HM1.7.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$$\tan\theta = \frac{1}{2}$ হলে tan 2θ এর মান কত?$j$ and x.source_note = 'engine:HM1.7.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$tan 2θ = 2tanθ/(1 − tan²θ) = (2/2)/(1 − 1/4)।
= $\frac{4}{3}$।

অন্যগুলো কেন নয়:
- **ক:** tan 2θ = 2tanθ/(1 − tan²θ)।
- **খ:** এটা sin 2θ।
- **ঘ:** উল্টো।

> sin 2θ = 2tanθ/(1 + tan²θ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\tan\theta = \frac{1}{2}$ হলে tan 2θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"$\\frac{4}{5}$"},{"key":"c","text":"$\\frac{3}{4}$"},{"key":"d","text":"$\\frac{4}{3}$"}]$j$::jsonb, 'engine:HM1.7.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$$\tan\theta = \frac{1}{2}$ হলে tan 2θ এর মান কত?$j$ and x.source_note = 'engine:HM1.7.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$tan 2θ = 2tanθ/(1 − tan²θ) = (2/2)/(1 − 1/4)।
= $\frac{4}{3}$।

অন্যগুলো কেন নয়:
- **ক:** tan 2θ = 2tanθ/(1 − tan²θ)।
- **খ:** এটা sin 2θ।
- **গ:** উল্টো।

> sin 2θ = 2tanθ/(1 + tan²θ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\tan\theta = \frac{1}{2}$ হলে tan 2θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{4}{3}$"},{"key":"b","text":"1"},{"key":"c","text":"$\\frac{3}{4}$"},{"key":"d","text":"$\\frac{4}{5}$"}]$j$::jsonb, 'engine:HM1.7.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$$\tan\theta = \frac{1}{2}$ হলে tan 2θ এর মান কত?$j$ and x.source_note = 'engine:HM1.7.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$tan 2θ = 2tanθ/(1 − tan²θ) = (2/2)/(1 − 1/4)।
= $\frac{4}{3}$।

অন্যগুলো কেন নয়:
- **খ:** tan 2θ = 2tanθ/(1 − tan²θ)।
- **গ:** উল্টো।
- **ঘ:** এটা sin 2θ।

> sin 2θ = 2tanθ/(1 + tan²θ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\tan\theta = \frac{1}{3}$ হলে tan 2θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{4}{3}$"},{"key":"b","text":"$\\frac{3}{5}$"},{"key":"c","text":"$\\frac{3}{4}$"},{"key":"d","text":"$\\frac{2}{3}$"}]$j$::jsonb, 'engine:HM1.7.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$$\tan\theta = \frac{1}{3}$ হলে tan 2θ এর মান কত?$j$ and x.source_note = 'engine:HM1.7.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$tan 2θ = 2tanθ/(1 − tan²θ) = (2/3)/(1 − 1/9)।
= $\frac{3}{4}$।

অন্যগুলো কেন নয়:
- **ক:** উল্টো।
- **খ:** এটা sin 2θ।
- **ঘ:** tan 2θ = 2tanθ/(1 − tan²θ)।

> sin 2θ = 2tanθ/(1 + tan²θ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\tan\theta = \frac{1}{3}$ হলে tan 2θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{4}{3}$"},{"key":"b","text":"$\\frac{3}{4}$"},{"key":"c","text":"$\\frac{3}{5}$"},{"key":"d","text":"$\\frac{2}{3}$"}]$j$::jsonb, 'engine:HM1.7.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$$\tan\theta = \frac{1}{3}$ হলে tan 2θ এর মান কত?$j$ and x.source_note = 'engine:HM1.7.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$tan 2θ = 2tanθ/(1 − tan²θ) = (2/3)/(1 − 1/9)।
= $\frac{3}{4}$।

অন্যগুলো কেন নয়:
- **ক:** উল্টো।
- **গ:** এটা sin 2θ।
- **ঘ:** tan 2θ = 2tanθ/(1 − tan²θ)।

> sin 2θ = 2tanθ/(1 + tan²θ)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.7.5.t001', pg_temp.tid('hmath1', 7, 5), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.7.5.t001","topic":5,"level":2,"vars":{"b":{"set":[3,4,5]},"c":{"set":[5,6,8]},"A":{"set":[60,120]}},"variants":[{"stems":["ত্রিভুজ ABC তে b = {b}, c = {c} এবং ∠A = {A}° হলে a² এর মান কত?"],"answer":"b*b + c*c - 2*b*c*cos(A)","format":"int","positive":true,"distractors":[{"expr":"b*b + c*c + 2*b*c*cos(A)","why":"a² = b² + c² − 2bc cosA।"},{"expr":"b*b + c*c","why":"কোসাইন পদ বাদ পড়েছে।"},{"expr":"b*b + c*c - b*c","why":"cos A এর মান দেখো।"}],"solution":["a² = b² + c² − 2bc cos A = {=b*b} + {=c*c} − 2({b})({c}) cos {A}°।","= {=b*b + c*c - 2*b*c*cos(A)}।"]}],"concept":["কোসাইন সূত্র; ∠A = 90° হলে পিথাগোরাস।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ত্রিভুজ ABC তে b = 4, c = 8 এবং ∠A = 60° হলে a² এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"112"},{"key":"b","text":"96"},{"key":"c","text":"80"},{"key":"d","text":"48"}]$j$::jsonb, 'engine:HM1.7.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 5) and not exists (select 1 from questions x where x.body = $j$ত্রিভুজ ABC তে b = 4, c = 8 এবং ∠A = 60° হলে a² এর মান কত?$j$ and x.source_note = 'engine:HM1.7.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a² = b² + c² − 2bc cos A = 16 + 64 − 2(4)(8) cos 60°।
= 48।

অন্যগুলো কেন নয়:
- **ক:** a² = b² + c² − 2bc cosA।
- **খ:** A common slip value — recheck each step.
- **গ:** কোসাইন পদ বাদ পড়েছে।

> কোসাইন সূত্র; ∠A = 90° হলে পিথাগোরাস।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ত্রিভুজ ABC তে b = 5, c = 6 এবং ∠A = 60° হলে a² এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"62"},{"key":"b","text":"91"},{"key":"c","text":"31"},{"key":"d","text":"61"}]$j$::jsonb, 'engine:HM1.7.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 5) and not exists (select 1 from questions x where x.body = $j$ত্রিভুজ ABC তে b = 5, c = 6 এবং ∠A = 60° হলে a² এর মান কত?$j$ and x.source_note = 'engine:HM1.7.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$a² = b² + c² − 2bc cos A = 25 + 36 − 2(5)(6) cos 60°।
= 31।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** a² = b² + c² − 2bc cosA।
- **ঘ:** কোসাইন পদ বাদ পড়েছে।

> কোসাইন সূত্র; ∠A = 90° হলে পিথাগোরাস।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ত্রিভুজ ABC তে b = 4, c = 6 এবং ∠A = 60° হলে a² এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"52"},{"key":"b","text":"76"},{"key":"c","text":"28"},{"key":"d","text":"56"}]$j$::jsonb, 'engine:HM1.7.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 5) and not exists (select 1 from questions x where x.body = $j$ত্রিভুজ ABC তে b = 4, c = 6 এবং ∠A = 60° হলে a² এর মান কত?$j$ and x.source_note = 'engine:HM1.7.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$a² = b² + c² − 2bc cos A = 16 + 36 − 2(4)(6) cos 60°।
= 28।

অন্যগুলো কেন নয়:
- **ক:** কোসাইন পদ বাদ পড়েছে।
- **খ:** a² = b² + c² − 2bc cosA।
- **ঘ:** A common slip value — recheck each step.

> কোসাইন সূত্র; ∠A = 90° হলে পিথাগোরাস।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ত্রিভুজ ABC তে b = 5, c = 5 এবং ∠A = 60° হলে a² এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50"},{"key":"b","text":"25"},{"key":"c","text":"75"},{"key":"d","text":"26"}]$j$::jsonb, 'engine:HM1.7.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 5) and not exists (select 1 from questions x where x.body = $j$ত্রিভুজ ABC তে b = 5, c = 5 এবং ∠A = 60° হলে a² এর মান কত?$j$ and x.source_note = 'engine:HM1.7.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a² = b² + c² − 2bc cos A = 25 + 25 − 2(5)(5) cos 60°।
= 25।

অন্যগুলো কেন নয়:
- **ক:** কোসাইন পদ বাদ পড়েছে।
- **গ:** a² = b² + c² − 2bc cosA।
- **ঘ:** A common slip value — recheck each step.

> কোসাইন সূত্র; ∠A = 90° হলে পিথাগোরাস।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ত্রিভুজ ABC তে b = 4, c = 8 এবং ∠A = 120° হলে a² এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"48"},{"key":"b","text":"80"},{"key":"c","text":"112"},{"key":"d","text":"224"}]$j$::jsonb, 'engine:HM1.7.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 5) and not exists (select 1 from questions x where x.body = $j$ত্রিভুজ ABC তে b = 4, c = 8 এবং ∠A = 120° হলে a² এর মান কত?$j$ and x.source_note = 'engine:HM1.7.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$a² = b² + c² − 2bc cos A = 16 + 64 − 2(4)(8) cos 120°।
= 112।

অন্যগুলো কেন নয়:
- **ক:** a² = b² + c² − 2bc cosA।
- **খ:** কোসাইন পদ বাদ পড়েছে।
- **ঘ:** A common slip value — recheck each step.

> কোসাইন সূত্র; ∠A = 90° হলে পিথাগোরাস।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ত্রিভুজ ABC তে b = 5, c = 8 এবং ∠A = 120° হলে a² এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"258"},{"key":"b","text":"129"},{"key":"c","text":"49"},{"key":"d","text":"89"}]$j$::jsonb, 'engine:HM1.7.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 5) and not exists (select 1 from questions x where x.body = $j$ত্রিভুজ ABC তে b = 5, c = 8 এবং ∠A = 120° হলে a² এর মান কত?$j$ and x.source_note = 'engine:HM1.7.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a² = b² + c² − 2bc cos A = 25 + 64 − 2(5)(8) cos 120°।
= 129।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** a² = b² + c² − 2bc cosA।
- **ঘ:** কোসাইন পদ বাদ পড়েছে।

> কোসাইন সূত্র; ∠A = 90° হলে পিথাগোরাস।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ত্রিভুজ ABC তে b = 4, c = 8 এবং ∠A = 60° হলে a² এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"48"},{"key":"b","text":"80"},{"key":"c","text":"112"},{"key":"d","text":"96"}]$j$::jsonb, 'engine:HM1.7.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 5) and not exists (select 1 from questions x where x.body = $j$ত্রিভুজ ABC তে b = 4, c = 8 এবং ∠A = 60° হলে a² এর মান কত?$j$ and x.source_note = 'engine:HM1.7.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a² = b² + c² − 2bc cos A = 16 + 64 − 2(4)(8) cos 60°।
= 48।

অন্যগুলো কেন নয়:
- **খ:** কোসাইন পদ বাদ পড়েছে।
- **গ:** a² = b² + c² − 2bc cosA।
- **ঘ:** A common slip value — recheck each step.

> কোসাইন সূত্র; ∠A = 90° হলে পিথাগোরাস।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ত্রিভুজ ABC তে b = 3, c = 5 এবং ∠A = 120° হলে a² এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"34"},{"key":"b","text":"98"},{"key":"c","text":"49"},{"key":"d","text":"19"}]$j$::jsonb, 'engine:HM1.7.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 5) and not exists (select 1 from questions x where x.body = $j$ত্রিভুজ ABC তে b = 3, c = 5 এবং ∠A = 120° হলে a² এর মান কত?$j$ and x.source_note = 'engine:HM1.7.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$a² = b² + c² − 2bc cos A = 9 + 25 − 2(3)(5) cos 120°।
= 49।

অন্যগুলো কেন নয়:
- **ক:** কোসাইন পদ বাদ পড়েছে।
- **খ:** A common slip value — recheck each step.
- **ঘ:** a² = b² + c² − 2bc cosA।

> কোসাইন সূত্র; ∠A = 90° হলে পিথাগোরাস।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ত্রিভুজ ABC তে b = 3, c = 8 এবং ∠A = 120° হলে a² এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"73"},{"key":"b","text":"49"},{"key":"c","text":"194"},{"key":"d","text":"97"}]$j$::jsonb, 'engine:HM1.7.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 5) and not exists (select 1 from questions x where x.body = $j$ত্রিভুজ ABC তে b = 3, c = 8 এবং ∠A = 120° হলে a² এর মান কত?$j$ and x.source_note = 'engine:HM1.7.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a² = b² + c² − 2bc cos A = 9 + 64 − 2(3)(8) cos 120°।
= 97।

অন্যগুলো কেন নয়:
- **ক:** কোসাইন পদ বাদ পড়েছে।
- **খ:** a² = b² + c² − 2bc cosA।
- **গ:** A common slip value — recheck each step.

> কোসাইন সূত্র; ∠A = 90° হলে পিথাগোরাস।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ত্রিভুজ ABC তে b = 3, c = 8 এবং ∠A = 60° হলে a² এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"97"},{"key":"b","text":"98"},{"key":"c","text":"49"},{"key":"d","text":"73"}]$j$::jsonb, 'engine:HM1.7.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 5) and not exists (select 1 from questions x where x.body = $j$ত্রিভুজ ABC তে b = 3, c = 8 এবং ∠A = 60° হলে a² এর মান কত?$j$ and x.source_note = 'engine:HM1.7.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$a² = b² + c² − 2bc cos A = 9 + 64 − 2(3)(8) cos 60°।
= 49।

অন্যগুলো কেন নয়:
- **ক:** a² = b² + c² − 2bc cosA।
- **খ:** A common slip value — recheck each step.
- **ঘ:** কোসাইন পদ বাদ পড়েছে।

> কোসাইন সূত্র; ∠A = 90° হলে পিথাগোরাস।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.7.5.t002', pg_temp.tid('hmath1', 7, 5), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.7.5.t002","topic":5,"level":2,"vars":{"a":{"set":[4,6,8,10]},"A":{"set":[30]},"B":{"set":[45,60,90]}},"variants":[{"stems":["ত্রিভুজ ABC তে a = {a}, ∠A = 30°, ∠B = {B}° হলে b এর মান কত?"],"answer":"a*sin(B)/sin(A)","format":"surd","positive":true,"distractors":[{"expr":"a*sin(A)/sin(B)","why":"a/sinA = b/sinB।"},{"expr":"a*cos(B)/sin(A)","why":"sine সূত্র।"},{"expr":"a*sin(B)","why":"sinA দিয়ে ভাগ।"}],"solution":["a/sin A = b/sin B → b = a sin B/sin A = {a} × sin {B}°/(1/2)।","= {=a*sin(B)/sin(A)|surd}।"]}],"concept":["সাইন সূত্র: a/sinA = b/sinB = c/sinC = 2R।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ত্রিভুজ ABC তে a = 4, ∠A = 30°, ∠B = 45° হলে b এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$8\\sqrt{2}$"},{"key":"b","text":"$2\\sqrt{2}$"},{"key":"c","text":"$12\\sqrt{2}$"},{"key":"d","text":"$4\\sqrt{2}$"}]$j$::jsonb, 'engine:HM1.7.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 5) and not exists (select 1 from questions x where x.body = $j$ত্রিভুজ ABC তে a = 4, ∠A = 30°, ∠B = 45° হলে b এর মান কত?$j$ and x.source_note = 'engine:HM1.7.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a/sin A = b/sin B → b = a sin B/sin A = 4 × sin 45°/(1/2)।
= $4\sqrt{2}$।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** a/sinA = b/sinB।
- **গ:** A common slip value — recheck each step.

> সাইন সূত্র: a/sinA = b/sinB = c/sinC = 2R।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ত্রিভুজ ABC তে a = 10, ∠A = 30°, ∠B = 60° হলে b এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{10\\sqrt{3}}{3}$"},{"key":"b","text":"$10\\sqrt{3}$"},{"key":"c","text":"$5\\sqrt{3}$"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:HM1.7.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 5) and not exists (select 1 from questions x where x.body = $j$ত্রিভুজ ABC তে a = 10, ∠A = 30°, ∠B = 60° হলে b এর মান কত?$j$ and x.source_note = 'engine:HM1.7.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a/sin A = b/sin B → b = a sin B/sin A = 10 × sin 60°/(1/2)।
= $10\sqrt{3}$।

অন্যগুলো কেন নয়:
- **ক:** a/sinA = b/sinB।
- **গ:** sinA দিয়ে ভাগ।
- **ঘ:** sine সূত্র।

> সাইন সূত্র: a/sinA = b/sinB = c/sinC = 2R।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ত্রিভুজ ABC তে a = 4, ∠A = 30°, ∠B = 60° হলে b এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$4\\sqrt{3}$"},{"key":"b","text":"$2\\sqrt{3}$"},{"key":"c","text":"4"},{"key":"d","text":"$\\frac{4\\sqrt{3}}{3}$"}]$j$::jsonb, 'engine:HM1.7.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 5) and not exists (select 1 from questions x where x.body = $j$ত্রিভুজ ABC তে a = 4, ∠A = 30°, ∠B = 60° হলে b এর মান কত?$j$ and x.source_note = 'engine:HM1.7.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a/sin A = b/sin B → b = a sin B/sin A = 4 × sin 60°/(1/2)।
= $4\sqrt{3}$।

অন্যগুলো কেন নয়:
- **খ:** sinA দিয়ে ভাগ।
- **গ:** sine সূত্র।
- **ঘ:** a/sinA = b/sinB।

> সাইন সূত্র: a/sinA = b/sinB = c/sinC = 2R।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ত্রিভুজ ABC তে a = 8, ∠A = 30°, ∠B = 60° হলে b এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{8\\sqrt{3}}{3}$"},{"key":"b","text":"8"},{"key":"c","text":"$4\\sqrt{3}$"},{"key":"d","text":"$8\\sqrt{3}$"}]$j$::jsonb, 'engine:HM1.7.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 5) and not exists (select 1 from questions x where x.body = $j$ত্রিভুজ ABC তে a = 8, ∠A = 30°, ∠B = 60° হলে b এর মান কত?$j$ and x.source_note = 'engine:HM1.7.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a/sin A = b/sin B → b = a sin B/sin A = 8 × sin 60°/(1/2)।
= $8\sqrt{3}$।

অন্যগুলো কেন নয়:
- **ক:** a/sinA = b/sinB।
- **খ:** sine সূত্র।
- **গ:** sinA দিয়ে ভাগ।

> সাইন সূত্র: a/sinA = b/sinB = c/sinC = 2R।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ত্রিভুজ ABC তে a = 8, ∠A = 30°, ∠B = 60° হলে b এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$8\\sqrt{3}$"},{"key":"b","text":"$4\\sqrt{3}$"},{"key":"c","text":"8"},{"key":"d","text":"$\\frac{8\\sqrt{3}}{3}$"}]$j$::jsonb, 'engine:HM1.7.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 5) and not exists (select 1 from questions x where x.body = $j$ত্রিভুজ ABC তে a = 8, ∠A = 30°, ∠B = 60° হলে b এর মান কত?$j$ and x.source_note = 'engine:HM1.7.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a/sin A = b/sin B → b = a sin B/sin A = 8 × sin 60°/(1/2)।
= $8\sqrt{3}$।

অন্যগুলো কেন নয়:
- **খ:** sinA দিয়ে ভাগ।
- **গ:** sine সূত্র।
- **ঘ:** a/sinA = b/sinB।

> সাইন সূত্র: a/sinA = b/sinB = c/sinC = 2R।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ত্রিভুজ ABC তে a = 4, ∠A = 30°, ∠B = 90° হলে b এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"4"},{"key":"c","text":"8"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:HM1.7.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 5) and not exists (select 1 from questions x where x.body = $j$ত্রিভুজ ABC তে a = 4, ∠A = 30°, ∠B = 90° হলে b এর মান কত?$j$ and x.source_note = 'engine:HM1.7.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$a/sin A = b/sin B → b = a sin B/sin A = 4 × sin 90°/(1/2)।
= 8।

অন্যগুলো কেন নয়:
- **ক:** a/sinA = b/sinB।
- **খ:** sinA দিয়ে ভাগ।
- **ঘ:** sine সূত্র।

> সাইন সূত্র: a/sinA = b/sinB = c/sinC = 2R।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ত্রিভুজ ABC তে a = 6, ∠A = 30°, ∠B = 90° হলে b এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"12"},{"key":"c","text":"6"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:HM1.7.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 5) and not exists (select 1 from questions x where x.body = $j$ত্রিভুজ ABC তে a = 6, ∠A = 30°, ∠B = 90° হলে b এর মান কত?$j$ and x.source_note = 'engine:HM1.7.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a/sin A = b/sin B → b = a sin B/sin A = 6 × sin 90°/(1/2)।
= 12।

অন্যগুলো কেন নয়:
- **ক:** a/sinA = b/sinB।
- **গ:** sinA দিয়ে ভাগ।
- **ঘ:** sine সূত্র।

> সাইন সূত্র: a/sinA = b/sinB = c/sinC = 2R।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ত্রিভুজ ABC তে a = 6, ∠A = 30°, ∠B = 90° হলে b এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"6"},{"key":"c","text":"12"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:HM1.7.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 5) and not exists (select 1 from questions x where x.body = $j$ত্রিভুজ ABC তে a = 6, ∠A = 30°, ∠B = 90° হলে b এর মান কত?$j$ and x.source_note = 'engine:HM1.7.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$a/sin A = b/sin B → b = a sin B/sin A = 6 × sin 90°/(1/2)।
= 12।

অন্যগুলো কেন নয়:
- **ক:** a/sinA = b/sinB।
- **খ:** sinA দিয়ে ভাগ।
- **ঘ:** sine সূত্র।

> সাইন সূত্র: a/sinA = b/sinB = c/sinC = 2R।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ত্রিভুজ ABC তে a = 4, ∠A = 30°, ∠B = 90° হলে b এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"0"},{"key":"c","text":"8"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM1.7.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 5) and not exists (select 1 from questions x where x.body = $j$ত্রিভুজ ABC তে a = 4, ∠A = 30°, ∠B = 90° হলে b এর মান কত?$j$ and x.source_note = 'engine:HM1.7.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$a/sin A = b/sin B → b = a sin B/sin A = 4 × sin 90°/(1/2)।
= 8।

অন্যগুলো কেন নয়:
- **ক:** sinA দিয়ে ভাগ।
- **খ:** sine সূত্র।
- **ঘ:** a/sinA = b/sinB।

> সাইন সূত্র: a/sinA = b/sinB = c/sinC = 2R।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ত্রিভুজ ABC তে a = 8, ∠A = 30°, ∠B = 90° হলে b এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"8"},{"key":"c","text":"16"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:HM1.7.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 5) and not exists (select 1 from questions x where x.body = $j$ত্রিভুজ ABC তে a = 8, ∠A = 30°, ∠B = 90° হলে b এর মান কত?$j$ and x.source_note = 'engine:HM1.7.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$a/sin A = b/sin B → b = a sin B/sin A = 8 × sin 90°/(1/2)।
= 16।

অন্যগুলো কেন নয়:
- **ক:** a/sinA = b/sinB।
- **খ:** sinA দিয়ে ভাগ।
- **ঘ:** sine সূত্র।

> সাইন সূত্র: a/sinA = b/sinB = c/sinC = 2R।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.7.4.t001', pg_temp.tid('hmath1', 7, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.7.4.t001","topic":4,"level":2,"vars":{"a":{"set":[75,105]},"b":{"set":[15]}},"variants":[{"stems":["sin {a}° + sin {b}° এর মান কত?"],"answer":"sin(a)+sin(b)","format":"surd","positive":true,"distractors":[{"expr":"sin(a)-sin(b)","why":"রূপান্তর: 2 sin((A+B)/2) cos((A−B)/2)।"},{"expr":"2*sin(a)","why":"দুটি আলাদা কোণ।"},{"expr":"(sin(a)+sin(b))/2","why":"2 গুণ বাকি।"}],"solution":["sin C + sin D = 2 sin((C + D)/2) cos((C − D)/2)।","= 2 sin {=(a+b)/2}° cos {=(a-b)/2}° = {=sin(a)+sin(b)|surd}।"]}],"concept":["যোগফলকে গুণফলে রূপান্তর।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$sin 105° + sin 15° এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{\\sqrt{6}}{4}$"},{"key":"b","text":"$\\sqrt{6}$"},{"key":"c","text":"$\\frac{\\sqrt{2}}{2}$"},{"key":"d","text":"$\\frac{\\sqrt{6}}{2}$"}]$j$::jsonb, 'engine:HM1.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 4) and not exists (select 1 from questions x where x.body = $j$sin 105° + sin 15° এর মান কত?$j$ and x.source_note = 'engine:HM1.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$sin C + sin D = 2 sin((C + D)/2) cos((C − D)/2)।
= 2 sin 60° cos 45° = $\frac{\sqrt{6}}{2}$।

অন্যগুলো কেন নয়:
- **ক:** 2 গুণ বাকি।
- **খ:** A common slip value — recheck each step.
- **গ:** রূপান্তর: 2 sin((A+B)/2) cos((A−B)/2)।

> যোগফলকে গুণফলে রূপান্তর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$sin 75° + sin 15° এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{\\sqrt{6}}{4}$"},{"key":"b","text":"$\\sqrt{6}$"},{"key":"c","text":"$\\frac{\\sqrt{6}}{2}$"},{"key":"d","text":"$\\frac{\\sqrt{2}}{2}$"}]$j$::jsonb, 'engine:HM1.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 4) and not exists (select 1 from questions x where x.body = $j$sin 75° + sin 15° এর মান কত?$j$ and x.source_note = 'engine:HM1.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sin C + sin D = 2 sin((C + D)/2) cos((C − D)/2)।
= 2 sin 45° cos 30° = $\frac{\sqrt{6}}{2}$।

অন্যগুলো কেন নয়:
- **ক:** 2 গুণ বাকি।
- **খ:** A common slip value — recheck each step.
- **ঘ:** রূপান্তর: 2 sin((A+B)/2) cos((A−B)/2)।

> যোগফলকে গুণফলে রূপান্তর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$sin 75° + sin 15° এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{\\sqrt{2}}{2}$"},{"key":"b","text":"$\\sqrt{6}$"},{"key":"c","text":"$\\frac{\\sqrt{6}}{2}$"},{"key":"d","text":"$\\frac{\\sqrt{6}}{4}$"}]$j$::jsonb, 'engine:HM1.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 4) and not exists (select 1 from questions x where x.body = $j$sin 75° + sin 15° এর মান কত?$j$ and x.source_note = 'engine:HM1.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sin C + sin D = 2 sin((C + D)/2) cos((C − D)/2)।
= 2 sin 45° cos 30° = $\frac{\sqrt{6}}{2}$।

অন্যগুলো কেন নয়:
- **ক:** রূপান্তর: 2 sin((A+B)/2) cos((A−B)/2)।
- **খ:** A common slip value — recheck each step.
- **ঘ:** 2 গুণ বাকি।

> যোগফলকে গুণফলে রূপান্তর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$sin 105° + sin 15° এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\sqrt{6}$"},{"key":"b","text":"$\\frac{\\sqrt{6}}{2}$"},{"key":"c","text":"$\\frac{\\sqrt{6}}{4}$"},{"key":"d","text":"$\\frac{\\sqrt{2}}{2}$"}]$j$::jsonb, 'engine:HM1.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 4) and not exists (select 1 from questions x where x.body = $j$sin 105° + sin 15° এর মান কত?$j$ and x.source_note = 'engine:HM1.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$sin C + sin D = 2 sin((C + D)/2) cos((C − D)/2)।
= 2 sin 60° cos 45° = $\frac{\sqrt{6}}{2}$।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** 2 গুণ বাকি।
- **ঘ:** রূপান্তর: 2 sin((A+B)/2) cos((A−B)/2)।

> যোগফলকে গুণফলে রূপান্তর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$sin 75° + sin 15° এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{\\sqrt{6}}{2}$"},{"key":"b","text":"$\\sqrt{6}$"},{"key":"c","text":"$\\frac{\\sqrt{6}}{4}$"},{"key":"d","text":"$\\frac{\\sqrt{2}}{2}$"}]$j$::jsonb, 'engine:HM1.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 4) and not exists (select 1 from questions x where x.body = $j$sin 75° + sin 15° এর মান কত?$j$ and x.source_note = 'engine:HM1.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$sin C + sin D = 2 sin((C + D)/2) cos((C − D)/2)।
= 2 sin 45° cos 30° = $\frac{\sqrt{6}}{2}$।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** 2 গুণ বাকি।
- **ঘ:** রূপান্তর: 2 sin((A+B)/2) cos((A−B)/2)।

> যোগফলকে গুণফলে রূপান্তর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$sin 105° + sin 15° এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\sqrt{6}$"},{"key":"b","text":"$\\frac{\\sqrt{2}}{2}$"},{"key":"c","text":"$\\frac{\\sqrt{6}}{2}$"},{"key":"d","text":"$\\frac{\\sqrt{6}}{4}$"}]$j$::jsonb, 'engine:HM1.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 4) and not exists (select 1 from questions x where x.body = $j$sin 105° + sin 15° এর মান কত?$j$ and x.source_note = 'engine:HM1.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sin C + sin D = 2 sin((C + D)/2) cos((C − D)/2)।
= 2 sin 60° cos 45° = $\frac{\sqrt{6}}{2}$।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** রূপান্তর: 2 sin((A+B)/2) cos((A−B)/2)।
- **ঘ:** 2 গুণ বাকি।

> যোগফলকে গুণফলে রূপান্তর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$sin 75° + sin 15° এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\sqrt{6}$"},{"key":"b","text":"$\\frac{\\sqrt{6}}{4}$"},{"key":"c","text":"$\\frac{\\sqrt{6}}{2}$"},{"key":"d","text":"$\\frac{\\sqrt{2}}{2}$"}]$j$::jsonb, 'engine:HM1.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 4) and not exists (select 1 from questions x where x.body = $j$sin 75° + sin 15° এর মান কত?$j$ and x.source_note = 'engine:HM1.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sin C + sin D = 2 sin((C + D)/2) cos((C − D)/2)।
= 2 sin 45° cos 30° = $\frac{\sqrt{6}}{2}$।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** 2 গুণ বাকি।
- **ঘ:** রূপান্তর: 2 sin((A+B)/2) cos((A−B)/2)।

> যোগফলকে গুণফলে রূপান্তর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$sin 105° + sin 15° এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{\\sqrt{2}}{2}$"},{"key":"b","text":"$\\frac{\\sqrt{6}}{2}$"},{"key":"c","text":"$\\frac{\\sqrt{6}}{4}$"},{"key":"d","text":"$\\sqrt{6}$"}]$j$::jsonb, 'engine:HM1.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 4) and not exists (select 1 from questions x where x.body = $j$sin 105° + sin 15° এর মান কত?$j$ and x.source_note = 'engine:HM1.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$sin C + sin D = 2 sin((C + D)/2) cos((C − D)/2)।
= 2 sin 60° cos 45° = $\frac{\sqrt{6}}{2}$।

অন্যগুলো কেন নয়:
- **ক:** রূপান্তর: 2 sin((A+B)/2) cos((A−B)/2)।
- **গ:** 2 গুণ বাকি।
- **ঘ:** A common slip value — recheck each step.

> যোগফলকে গুণফলে রূপান্তর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$sin 105° + sin 15° এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{\\sqrt{6}}{2}$"},{"key":"b","text":"$\\frac{\\sqrt{6}}{4}$"},{"key":"c","text":"$\\frac{\\sqrt{2}}{2}$"},{"key":"d","text":"$\\sqrt{6}$"}]$j$::jsonb, 'engine:HM1.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 4) and not exists (select 1 from questions x where x.body = $j$sin 105° + sin 15° এর মান কত?$j$ and x.source_note = 'engine:HM1.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$sin C + sin D = 2 sin((C + D)/2) cos((C − D)/2)।
= 2 sin 60° cos 45° = $\frac{\sqrt{6}}{2}$।

অন্যগুলো কেন নয়:
- **খ:** 2 গুণ বাকি।
- **গ:** রূপান্তর: 2 sin((A+B)/2) cos((A−B)/2)।
- **ঘ:** A common slip value — recheck each step.

> যোগফলকে গুণফলে রূপান্তর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$sin 75° + sin 15° এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{\\sqrt{6}}{2}$"},{"key":"b","text":"$\\frac{\\sqrt{6}}{4}$"},{"key":"c","text":"$\\frac{\\sqrt{2}}{2}$"},{"key":"d","text":"$\\sqrt{6}$"}]$j$::jsonb, 'engine:HM1.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 4) and not exists (select 1 from questions x where x.body = $j$sin 75° + sin 15° এর মান কত?$j$ and x.source_note = 'engine:HM1.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$sin C + sin D = 2 sin((C + D)/2) cos((C − D)/2)।
= 2 sin 45° cos 30° = $\frac{\sqrt{6}}{2}$।

অন্যগুলো কেন নয়:
- **খ:** 2 গুণ বাকি।
- **গ:** রূপান্তর: 2 sin((A+B)/2) cos((A−B)/2)।
- **ঘ:** A common slip value — recheck each step.

> যোগফলকে গুণফলে রূপান্তর।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.7.3.p001', pg_temp.tid('hmath1', 7, 3), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HM1.7.3.p001","topic":3,"level":2,"stems":{"pick_true":["কোনটি সঠিক?"],"pick_false":["কোনটি সঠিক নয়?"]},"true":[{"text":"$\\cos 2\\theta = 1 - 2\\sin^2\\theta$","why":"দ্বিগুণ কোণ।"},{"text":"$\\sin 3\\theta = 3\\sin\\theta - 4\\sin^3\\theta$","why":"ত্রিগুণ কোণ।"},{"text":"$\\cos 3\\theta = 4\\cos^3\\theta - 3\\cos\\theta$","why":"ত্রিগুণ কোণ।"},{"text":"$1 + \\cos 2\\theta = 2\\cos^2\\theta$","why":"দ্বিগুণ কোণ।"}],"false":[{"text":"$\\cos 2\\theta = 2\\sin^2\\theta - 1$","why":"1 − 2sin²θ।"},{"text":"$\\sin 3\\theta = 3\\sin\\theta + 4\\sin^3\\theta$","why":"বিয়োগ।"},{"text":"$\\tan 2\\theta = \\frac{2\\tan\\theta}{1 + \\tan^2\\theta}$","why":"হরে বিয়োগ।"},{"text":"$1 - \\cos 2\\theta = 2\\cos^2\\theta$","why":"2sin²θ।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\tan 2\\theta = \\frac{2\\tan\\theta}{1 + \\tan^2\\theta}$"},{"key":"b","text":"$\\sin 3\\theta = 3\\sin\\theta + 4\\sin^3\\theta$"},{"key":"c","text":"$1 + \\cos 2\\theta = 2\\cos^2\\theta$"},{"key":"d","text":"$\\cos 2\\theta = 2\\sin^2\\theta - 1$"}]$j$::jsonb, 'engine:HM1.7.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.7.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: দ্বিগুণ কোণ।

অন্যগুলো কেন নয়:
- **ক:** False: হরে বিয়োগ।
- **খ:** False: বিয়োগ।
- **ঘ:** False: 1 − 2sin²θ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$1 + \\cos 2\\theta = 2\\cos^2\\theta$"},{"key":"b","text":"$\\sin 3\\theta = 3\\sin\\theta - 4\\sin^3\\theta$"},{"key":"c","text":"$\\cos 2\\theta = 1 - 2\\sin^2\\theta$"},{"key":"d","text":"$\\cos 2\\theta = 2\\sin^2\\theta - 1$"}]$j$::jsonb, 'engine:HM1.7.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.7.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: 1 − 2sin²θ।

অন্যগুলো কেন নয়:
- **ক:** True: দ্বিগুণ কোণ।
- **খ:** True: ত্রিগুণ কোণ।
- **গ:** True: দ্বিগুণ কোণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\tan 2\\theta = \\frac{2\\tan\\theta}{1 + \\tan^2\\theta}$"},{"key":"b","text":"$\\sin 3\\theta = 3\\sin\\theta + 4\\sin^3\\theta$"},{"key":"c","text":"$\\cos 2\\theta = 1 - 2\\sin^2\\theta$"},{"key":"d","text":"$1 - \\cos 2\\theta = 2\\cos^2\\theta$"}]$j$::jsonb, 'engine:HM1.7.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.7.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: দ্বিগুণ কোণ।

অন্যগুলো কেন নয়:
- **ক:** False: হরে বিয়োগ।
- **খ:** False: বিয়োগ।
- **ঘ:** False: 2sin²θ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\sin 3\\theta = 3\\sin\\theta - 4\\sin^3\\theta$"},{"key":"b","text":"$\\cos 3\\theta = 4\\cos^3\\theta - 3\\cos\\theta$"},{"key":"c","text":"$1 + \\cos 2\\theta = 2\\cos^2\\theta$"},{"key":"d","text":"$\\tan 2\\theta = \\frac{2\\tan\\theta}{1 + \\tan^2\\theta}$"}]$j$::jsonb, 'engine:HM1.7.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.7.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: হরে বিয়োগ।

অন্যগুলো কেন নয়:
- **ক:** True: ত্রিগুণ কোণ।
- **খ:** True: ত্রিগুণ কোণ।
- **গ:** True: দ্বিগুণ কোণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\sin 3\\theta = 3\\sin\\theta + 4\\sin^3\\theta$"},{"key":"b","text":"$1 + \\cos 2\\theta = 2\\cos^2\\theta$"},{"key":"c","text":"$\\sin 3\\theta = 3\\sin\\theta - 4\\sin^3\\theta$"},{"key":"d","text":"$\\cos 3\\theta = 4\\cos^3\\theta - 3\\cos\\theta$"}]$j$::jsonb, 'engine:HM1.7.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.7.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: বিয়োগ।

অন্যগুলো কেন নয়:
- **খ:** True: দ্বিগুণ কোণ।
- **গ:** True: ত্রিগুণ কোণ।
- **ঘ:** True: ত্রিগুণ কোণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\tan 2\\theta = \\frac{2\\tan\\theta}{1 + \\tan^2\\theta}$"},{"key":"b","text":"$\\sin 3\\theta = 3\\sin\\theta + 4\\sin^3\\theta$"},{"key":"c","text":"$1 + \\cos 2\\theta = 2\\cos^2\\theta$"},{"key":"d","text":"$1 - \\cos 2\\theta = 2\\cos^2\\theta$"}]$j$::jsonb, 'engine:HM1.7.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.7.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: দ্বিগুণ কোণ।

অন্যগুলো কেন নয়:
- **ক:** False: হরে বিয়োগ।
- **খ:** False: বিয়োগ।
- **ঘ:** False: 2sin²θ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\sin 3\\theta = 3\\sin\\theta + 4\\sin^3\\theta$"},{"key":"b","text":"$\\sin 3\\theta = 3\\sin\\theta - 4\\sin^3\\theta$"},{"key":"c","text":"$\\tan 2\\theta = \\frac{2\\tan\\theta}{1 + \\tan^2\\theta}$"},{"key":"d","text":"$1 - \\cos 2\\theta = 2\\cos^2\\theta$"}]$j$::jsonb, 'engine:HM1.7.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.7.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: ত্রিগুণ কোণ।

অন্যগুলো কেন নয়:
- **ক:** False: বিয়োগ।
- **গ:** False: হরে বিয়োগ।
- **ঘ:** False: 2sin²θ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$1 - \\cos 2\\theta = 2\\cos^2\\theta$"},{"key":"b","text":"$\\cos 3\\theta = 4\\cos^3\\theta - 3\\cos\\theta$"},{"key":"c","text":"$\\cos 2\\theta = 2\\sin^2\\theta - 1$"},{"key":"d","text":"$\\sin 3\\theta = 3\\sin\\theta + 4\\sin^3\\theta$"}]$j$::jsonb, 'engine:HM1.7.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.7.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: ত্রিগুণ কোণ।

অন্যগুলো কেন নয়:
- **ক:** False: 2sin²θ।
- **গ:** False: 1 − 2sin²θ।
- **ঘ:** False: বিয়োগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$1 - \\cos 2\\theta = 2\\cos^2\\theta$"},{"key":"b","text":"$\\cos 3\\theta = 4\\cos^3\\theta - 3\\cos\\theta$"},{"key":"c","text":"$\\sin 3\\theta = 3\\sin\\theta + 4\\sin^3\\theta$"},{"key":"d","text":"$\\cos 2\\theta = 2\\sin^2\\theta - 1$"}]$j$::jsonb, 'engine:HM1.7.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.7.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: ত্রিগুণ কোণ।

অন্যগুলো কেন নয়:
- **ক:** False: 2sin²θ।
- **গ:** False: বিয়োগ।
- **ঘ:** False: 1 − 2sin²θ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\sin 3\\theta = 3\\sin\\theta - 4\\sin^3\\theta$"},{"key":"b","text":"$\\tan 2\\theta = \\frac{2\\tan\\theta}{1 + \\tan^2\\theta}$"},{"key":"c","text":"$\\sin 3\\theta = 3\\sin\\theta + 4\\sin^3\\theta$"},{"key":"d","text":"$\\cos 2\\theta = 2\\sin^2\\theta - 1$"}]$j$::jsonb, 'engine:HM1.7.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.7.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: ত্রিগুণ কোণ।

অন্যগুলো কেন নয়:
- **খ:** False: হরে বিয়োগ।
- **গ:** False: বিয়োগ।
- **ঘ:** False: 1 − 2sin²θ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$1 + \\cos 2\\theta = 2\\cos^2\\theta$"},{"key":"b","text":"$\\cos 3\\theta = 4\\cos^3\\theta - 3\\cos\\theta$"},{"key":"c","text":"$\\cos 2\\theta = 2\\sin^2\\theta - 1$"},{"key":"d","text":"$\\cos 2\\theta = 1 - 2\\sin^2\\theta$"}]$j$::jsonb, 'engine:HM1.7.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.7.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: 1 − 2sin²θ।

অন্যগুলো কেন নয়:
- **ক:** True: দ্বিগুণ কোণ।
- **খ:** True: ত্রিগুণ কোণ।
- **ঘ:** True: দ্বিগুণ কোণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\cos 2\\theta = 2\\sin^2\\theta - 1$"},{"key":"b","text":"$\\sin 3\\theta = 3\\sin\\theta + 4\\sin^3\\theta$"},{"key":"c","text":"$\\cos 3\\theta = 4\\cos^3\\theta - 3\\cos\\theta$"},{"key":"d","text":"$\\tan 2\\theta = \\frac{2\\tan\\theta}{1 + \\tan^2\\theta}$"}]$j$::jsonb, 'engine:HM1.7.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.7.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: ত্রিগুণ কোণ।

অন্যগুলো কেন নয়:
- **ক:** False: 1 − 2sin²θ।
- **খ:** False: বিয়োগ।
- **ঘ:** False: হরে বিয়োগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\sin 3\\theta = 3\\sin\\theta + 4\\sin^3\\theta$"},{"key":"b","text":"$\\cos 2\\theta = 1 - 2\\sin^2\\theta$"},{"key":"c","text":"$1 + \\cos 2\\theta = 2\\cos^2\\theta$"},{"key":"d","text":"$\\sin 3\\theta = 3\\sin\\theta - 4\\sin^3\\theta$"}]$j$::jsonb, 'engine:HM1.7.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.7.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: বিয়োগ।

অন্যগুলো কেন নয়:
- **খ:** True: দ্বিগুণ কোণ।
- **গ:** True: দ্বিগুণ কোণ।
- **ঘ:** True: ত্রিগুণ কোণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\sin 3\\theta = 3\\sin\\theta + 4\\sin^3\\theta$"},{"key":"b","text":"$\\cos 2\\theta = 2\\sin^2\\theta - 1$"},{"key":"c","text":"$\\cos 3\\theta = 4\\cos^3\\theta - 3\\cos\\theta$"},{"key":"d","text":"$\\tan 2\\theta = \\frac{2\\tan\\theta}{1 + \\tan^2\\theta}$"}]$j$::jsonb, 'engine:HM1.7.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.7.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: ত্রিগুণ কোণ।

অন্যগুলো কেন নয়:
- **ক:** False: বিয়োগ।
- **খ:** False: 1 − 2sin²θ।
- **ঘ:** False: হরে বিয়োগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\cos 3\\theta = 4\\cos^3\\theta - 3\\cos\\theta$"},{"key":"b","text":"$1 - \\cos 2\\theta = 2\\cos^2\\theta$"},{"key":"c","text":"$1 + \\cos 2\\theta = 2\\cos^2\\theta$"},{"key":"d","text":"$\\sin 3\\theta = 3\\sin\\theta - 4\\sin^3\\theta$"}]$j$::jsonb, 'engine:HM1.7.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.7.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: 2sin²θ।

অন্যগুলো কেন নয়:
- **ক:** True: ত্রিগুণ কোণ।
- **গ:** True: দ্বিগুণ কোণ।
- **ঘ:** True: ত্রিগুণ কোণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$1 + \\cos 2\\theta = 2\\cos^2\\theta$"},{"key":"b","text":"$\\sin 3\\theta = 3\\sin\\theta + 4\\sin^3\\theta$"},{"key":"c","text":"$\\cos 2\\theta = 2\\sin^2\\theta - 1$"},{"key":"d","text":"$1 - \\cos 2\\theta = 2\\cos^2\\theta$"}]$j$::jsonb, 'engine:HM1.7.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.7.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: দ্বিগুণ কোণ।

অন্যগুলো কেন নয়:
- **খ:** False: বিয়োগ।
- **গ:** False: 1 − 2sin²θ।
- **ঘ:** False: 2sin²θ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$1 - \\cos 2\\theta = 2\\cos^2\\theta$"},{"key":"b","text":"$\\tan 2\\theta = \\frac{2\\tan\\theta}{1 + \\tan^2\\theta}$"},{"key":"c","text":"$\\cos 2\\theta = 2\\sin^2\\theta - 1$"},{"key":"d","text":"$\\sin 3\\theta = 3\\sin\\theta - 4\\sin^3\\theta$"}]$j$::jsonb, 'engine:HM1.7.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.7.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: ত্রিগুণ কোণ।

অন্যগুলো কেন নয়:
- **ক:** False: 2sin²θ।
- **খ:** False: হরে বিয়োগ।
- **গ:** False: 1 − 2sin²θ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\cos 2\\theta = 2\\sin^2\\theta - 1$"},{"key":"b","text":"$\\sin 3\\theta = 3\\sin\\theta - 4\\sin^3\\theta$"},{"key":"c","text":"$1 + \\cos 2\\theta = 2\\cos^2\\theta$"},{"key":"d","text":"$\\cos 3\\theta = 4\\cos^3\\theta - 3\\cos\\theta$"}]$j$::jsonb, 'engine:HM1.7.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.7.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: 1 − 2sin²θ।

অন্যগুলো কেন নয়:
- **খ:** True: ত্রিগুণ কোণ।
- **গ:** True: দ্বিগুণ কোণ।
- **ঘ:** True: ত্রিগুণ কোণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\cos 2\\theta = 1 - 2\\sin^2\\theta$"},{"key":"b","text":"$1 - \\cos 2\\theta = 2\\cos^2\\theta$"},{"key":"c","text":"$\\cos 3\\theta = 4\\cos^3\\theta - 3\\cos\\theta$"},{"key":"d","text":"$1 + \\cos 2\\theta = 2\\cos^2\\theta$"}]$j$::jsonb, 'engine:HM1.7.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.7.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: 2sin²θ।

অন্যগুলো কেন নয়:
- **ক:** True: দ্বিগুণ কোণ।
- **গ:** True: ত্রিগুণ কোণ।
- **ঘ:** True: দ্বিগুণ কোণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\cos 3\\theta = 4\\cos^3\\theta - 3\\cos\\theta$"},{"key":"b","text":"$\\tan 2\\theta = \\frac{2\\tan\\theta}{1 + \\tan^2\\theta}$"},{"key":"c","text":"$\\sin 3\\theta = 3\\sin\\theta + 4\\sin^3\\theta$"},{"key":"d","text":"$\\cos 2\\theta = 2\\sin^2\\theta - 1$"}]$j$::jsonb, 'engine:HM1.7.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.7.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: ত্রিগুণ কোণ।

অন্যগুলো কেন নয়:
- **খ:** False: হরে বিয়োগ।
- **গ:** False: বিয়োগ।
- **ঘ:** False: 1 − 2sin²θ।$j$ from q;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 7, 2); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$A + B + C = π, যেখানে A, B, C একটি ত্রিভুজের কোণ। এছাড়া $\tan A = \frac{1}{2}$ ও $\tan B = \frac{1}{3}$।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$A + B + C = π, যেখানে A, B, C একটি ত্রিভুজের কোণ। এছাড়া $\tan A = \frac{1}{2}$ ও $\tan B = \frac{1}{3}$।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 7, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$tan(A + B) এর সূত্রটি লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$tan(A + B) = (tanA + tanB)/(1 − tanA tanB)।$s$::text), null);
  tid := pg_temp.tid('hmath1', 7, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$A + B এর মান নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$tan(A + B) = (1/2 + 1/3)/(1 − 1/6) = (5/6)/(5/6) = 1 → A + B = 45°।$s$::text), null);
  tid := pg_temp.tid('hmath1', 7, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$C এর মান নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$C = 180° − 45° = 135°।$s$::text), null);
  tid := pg_temp.tid('hmath1', 7, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$প্রমাণ করো যে যেকোনো ত্রিভুজে tanA + tanB + tanC = tanA tanB tanC এবং উদ্দীপকের মান দিয়ে যাচাই করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$A + B = π − C → tan(A + B) = −tanC → (tanA + tanB) = −tanC(1 − tanA tanB) → tanA + tanB + tanC = tanA tanB tanC। যাচাই: tanC = −1; বাম = 1/2 + 1/3 − 1 = −1/6; ডান = (1/2)(1/3)(−1) = −1/6 ✓।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 7, 3); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$$\cos\theta = \frac{3}{5}$ এবং $\frac{3\pi}{2} < \theta < 2\pi$।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$$\cos\theta = \frac{3}{5}$ এবং $\frac{3\pi}{2} < \theta < 2\pi$।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 7, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$θ কোন চতুর্ভাগে অবস্থিত?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$চতুর্থ চতুর্ভাগে।$s$::text), null);
  tid := pg_temp.tid('hmath1', 7, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$sin θ ও tan θ নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$sin θ = −4/5, tan θ = −4/3।$s$::text), null);
  tid := pg_temp.tid('hmath1', 7, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$sin 2θ ও cos 2θ এর মান নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$sin 2θ = 2(−4/5)(3/5) = −24/25; cos 2θ = 9/25 − 16/25 = −7/25।$s$::text), null);
  tid := pg_temp.tid('hmath1', 7, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$$\sin\frac{\theta}{2}$ ও $\cos\frac{\theta}{2}$ এর মান চিহ্নসহ নির্ণয় করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$3π/4 < θ/2 < π (দ্বিতীয় চতুর্ভাগ): sin(θ/2) = +√((1 − 3/5)/2) = 1/√5, cos(θ/2) = −√((1 + 3/5)/2) = −2/√5।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 7, 5); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$ABC ত্রিভুজে a = 7 cm, b = 5 cm এবং c = 3 cm।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$ABC ত্রিভুজে a = 7 cm, b = 5 cm এবং c = 3 cm।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 7, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$সাইন সূত্রটি লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$a/sinA = b/sinB = c/sinC = 2R।$s$::text), null);
  tid := pg_temp.tid('hmath1', 7, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$বৃহত্তম কোণটি নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$বৃহত্তম বাহু a এর বিপরীত কোণ A: cos A = (25 + 9 − 49)/(2·5·3) = −15/30 = −1/2 → A = 120°।$s$::text), null);
  tid := pg_temp.tid('hmath1', 7, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$ত্রিভুজটির ক্ষেত্রফল নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$Δ = ½bc sinA = ½ × 5 × 3 × (√3/2) = 15√3/4 ≈ 6.5 cm²।$s$::text), null);
  tid := pg_temp.tid('hmath1', 7, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$ত্রিভুজটির পরিবৃত্তের ব্যাসার্ধ নির্ণয় করো এবং অন্তর্বৃত্তের ব্যাসার্ধের সাথে তুলনা করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$R = a/(2 sinA) = 7/√3 ≈ 4.04 cm। s = 7.5, r = Δ/s = (15√3/4)/7.5 = √3/2 ≈ 0.87 cm। R/r = 14/3।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 7, 4); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$f(θ) = sin 3θ + sin θ এবং g(θ) = cos 3θ + cos θ।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$f(θ) = sin 3θ + sin θ এবং g(θ) = cos 3θ + cos θ।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 7, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$sin C + sin D কে গুণফলে প্রকাশের সূত্রটি লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$sin C + sin D = 2 sin((C + D)/2) cos((C − D)/2)।$s$::text), null);
  tid := pg_temp.tid('hmath1', 7, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$f(θ) কে গুণফল আকারে প্রকাশ করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$f(θ) = 2 sin 2θ cos θ।$s$::text), null);
  tid := pg_temp.tid('hmath1', 7, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$প্রমাণ করো যে f(θ)/g(θ) = tan 2θ।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$g(θ) = 2 cos 2θ cos θ; f/g = (2 sin2θ cosθ)/(2 cos2θ cosθ) = tan 2θ।$s$::text), null);
  tid := pg_temp.tid('hmath1', 7, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$0 ≤ θ ≤ π ব্যবধিতে f(θ) = 0 সমীকরণের সমাধান নির্ণয় করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$2 sin2θ cosθ = 0 → sin 2θ = 0 → θ = 0, π/2, π; অথবা cos θ = 0 → θ = π/2। সমাধান: 0, π/2, π।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 7, 1); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি পাহাড়ের চূড়া থেকে একটি নৌকার অবনমন কোণ 30°। নৌকাটি পাহাড়ের দিকে 200 m এগিয়ে এলে অবনমন কোণ হয় 60°।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি পাহাড়ের চূড়া থেকে একটি নৌকার অবনমন কোণ 30°। নৌকাটি পাহাড়ের দিকে 200 m এগিয়ে এলে অবনমন কোণ হয় 60°।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 7, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$উন্নতি কোণ কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$অনুভূমিক রেখার উপরে থাকা কোনো বস্তুর দিকে দৃষ্টিরেখা অনুভূমিকের সাথে যে কোণ উৎপন্ন করে।$s$::text), null);
  tid := pg_temp.tid('hmath1', 7, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$অবনমন কোণ ও উন্নতি কোণ সমান হয় কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$দুটি সমান্তরাল অনুভূমিক রেখাকে দৃষ্টিরেখা ছেদ করে; একান্তর কোণ হিসেবে সমান।$s$::text), null);
  tid := pg_temp.tid('hmath1', 7, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$পাহাড়ের উচ্চতা নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$h = x tan60° = (x + 200) tan30° → √3x = (x + 200)/√3 → 3x = x + 200 → x = 100 m; h = 100√3 ≈ 173.2 m।$s$::text), null);
  tid := pg_temp.tid('hmath1', 7, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$নৌকাটি 60° অবনমন কোণের অবস্থান থেকে আরও কত এগোলে অবনমন কোণ 75° হবে বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$75° এ দূরত্ব = h/tan75° = 100√3/(2 + √3) ≈ 46.4 m; আরও এগোতে হবে 100 − 46.4 ≈ 53.6 m।$s$::text), null);
end $do$;
