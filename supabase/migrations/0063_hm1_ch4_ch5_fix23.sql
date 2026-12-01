-- Re-make HM1 ch2/ch3 engine snapshots (cleaner signs like + −2 → − 2): drop the earlier ones that no quiz or answer uses.
delete from questions q where (q.source_note like 'engine:HM1.2.%' or q.source_note like 'engine:HM1.3.%') and not exists (select 1 from answers a where a.question_id = q.id) and not exists (select 1 from quiz_questions x where x.question_id = q.id);
-- HSC Higher Math 1st paper ch4 (circles) + ch5 (permutations & combinations); ch2-ch3 snapshots re-made with cleaner signs
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.4.1.t001', pg_temp.tid('hmath1', 4, 1), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HM1.4.1.t001","topic":1,"level":1,"vars":{"h":{"set":[-4,-3,-2,-1,1,2,3,4]},"k":{"set":[-4,-3,-2,-1,1,2,3,4]},"r":{"set":[2,3,4,5]}},"variants":[{"stems":["({h}, {k}) কেন্দ্র ও {r} ব্যাসার্ধবিশিষ্ট বৃত্তের সমীকরণে ধ্রুবক পদ (x² + y² + 2gx + 2fy + c = 0 আকারে c) কত?"],"answer":"h*h+k*k-r*r","format":"int","positive":false,"distractors":[{"expr":"h*h+k*k+r*r","why":"c = h² + k² − r²।"},{"expr":"r*r-h*h-k*k","why":"চিহ্ন।"},{"expr":"h+k-r","why":"বর্গ নিতে হবে।"}],"solution":["(x − h)² + (y − k)² = r² বিস্তার করলে c = h² + k² − r²।","= {=h*h} + {=k*k} − {=r*r} = {=h*h+k*k-r*r}।"]}],"concept":["কেন্দ্র (−g, −f), ব্যাসার্ধ √(g² + f² − c)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(−3, 2) কেন্দ্র ও 5 ব্যাসার্ধবিশিষ্ট বৃত্তের সমীকরণে ধ্রুবক পদ (x² + y² + 2gx + 2fy + c = 0 আকারে c) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"38"},{"key":"b","text":"−12"},{"key":"c","text":"12"},{"key":"d","text":"−6"}]$j$::jsonb, 'engine:HM1.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 1) and not exists (select 1 from questions x where x.body = $j$(−3, 2) কেন্দ্র ও 5 ব্যাসার্ধবিশিষ্ট বৃত্তের সমীকরণে ধ্রুবক পদ (x² + y² + 2gx + 2fy + c = 0 আকারে c) কত?$j$ and x.source_note = 'engine:HM1.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$(x − h)² + (y − k)² = r² বিস্তার করলে c = h² + k² − r²।
= 9 + 4 − 25 = −12।

অন্যগুলো কেন নয়:
- **ক:** c = h² + k² − r²।
- **গ:** চিহ্ন।
- **ঘ:** বর্গ নিতে হবে।

> কেন্দ্র (−g, −f), ব্যাসার্ধ √(g² + f² − c)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(4, −1) কেন্দ্র ও 4 ব্যাসার্ধবিশিষ্ট বৃত্তের সমীকরণে ধ্রুবক পদ (x² + y² + 2gx + 2fy + c = 0 আকারে c) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"2"},{"key":"b","text":"33"},{"key":"c","text":"−1"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM1.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 1) and not exists (select 1 from questions x where x.body = $j$(4, −1) কেন্দ্র ও 4 ব্যাসার্ধবিশিষ্ট বৃত্তের সমীকরণে ধ্রুবক পদ (x² + y² + 2gx + 2fy + c = 0 আকারে c) কত?$j$ and x.source_note = 'engine:HM1.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$(x − h)² + (y − k)² = r² বিস্তার করলে c = h² + k² − r²।
= 16 + 1 − 16 = 1।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** c = h² + k² − r²।
- **গ:** চিহ্ন।

> কেন্দ্র (−g, −f), ব্যাসার্ধ √(g² + f² − c)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(2, −2) কেন্দ্র ও 5 ব্যাসার্ধবিশিষ্ট বৃত্তের সমীকরণে ধ্রুবক পদ (x² + y² + 2gx + 2fy + c = 0 আকারে c) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"−5"},{"key":"b","text":"17"},{"key":"c","text":"33"},{"key":"d","text":"−17"}]$j$::jsonb, 'engine:HM1.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 1) and not exists (select 1 from questions x where x.body = $j$(2, −2) কেন্দ্র ও 5 ব্যাসার্ধবিশিষ্ট বৃত্তের সমীকরণে ধ্রুবক পদ (x² + y² + 2gx + 2fy + c = 0 আকারে c) কত?$j$ and x.source_note = 'engine:HM1.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$(x − h)² + (y − k)² = r² বিস্তার করলে c = h² + k² − r²।
= 4 + 4 − 25 = −17।

অন্যগুলো কেন নয়:
- **ক:** বর্গ নিতে হবে।
- **খ:** চিহ্ন।
- **গ:** c = h² + k² − r²।

> কেন্দ্র (−g, −f), ব্যাসার্ধ √(g² + f² − c)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(2, −3) কেন্দ্র ও 2 ব্যাসার্ধবিশিষ্ট বৃত্তের সমীকরণে ধ্রুবক পদ (x² + y² + 2gx + 2fy + c = 0 আকারে c) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"17"},{"key":"b","text":"−3"},{"key":"c","text":"9"},{"key":"d","text":"−9"}]$j$::jsonb, 'engine:HM1.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 1) and not exists (select 1 from questions x where x.body = $j$(2, −3) কেন্দ্র ও 2 ব্যাসার্ধবিশিষ্ট বৃত্তের সমীকরণে ধ্রুবক পদ (x² + y² + 2gx + 2fy + c = 0 আকারে c) কত?$j$ and x.source_note = 'engine:HM1.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$(x − h)² + (y − k)² = r² বিস্তার করলে c = h² + k² − r²।
= 4 + 9 − 4 = 9।

অন্যগুলো কেন নয়:
- **ক:** c = h² + k² − r²।
- **খ:** বর্গ নিতে হবে।
- **ঘ:** চিহ্ন।

> কেন্দ্র (−g, −f), ব্যাসার্ধ √(g² + f² − c)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(4, −1) কেন্দ্র ও 3 ব্যাসার্ধবিশিষ্ট বৃত্তের সমীকরণে ধ্রুবক পদ (x² + y² + 2gx + 2fy + c = 0 আকারে c) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"−8"},{"key":"b","text":"8"},{"key":"c","text":"0"},{"key":"d","text":"26"}]$j$::jsonb, 'engine:HM1.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 1) and not exists (select 1 from questions x where x.body = $j$(4, −1) কেন্দ্র ও 3 ব্যাসার্ধবিশিষ্ট বৃত্তের সমীকরণে ধ্রুবক পদ (x² + y² + 2gx + 2fy + c = 0 আকারে c) কত?$j$ and x.source_note = 'engine:HM1.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$(x − h)² + (y − k)² = r² বিস্তার করলে c = h² + k² − r²।
= 16 + 1 − 9 = 8।

অন্যগুলো কেন নয়:
- **ক:** চিহ্ন।
- **গ:** বর্গ নিতে হবে।
- **ঘ:** c = h² + k² − r²।

> কেন্দ্র (−g, −f), ব্যাসার্ধ √(g² + f² − c)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(4, 1) কেন্দ্র ও 4 ব্যাসার্ধবিশিষ্ট বৃত্তের সমীকরণে ধ্রুবক পদ (x² + y² + 2gx + 2fy + c = 0 আকারে c) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"33"},{"key":"b","text":"−1"},{"key":"c","text":"2"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM1.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 1) and not exists (select 1 from questions x where x.body = $j$(4, 1) কেন্দ্র ও 4 ব্যাসার্ধবিশিষ্ট বৃত্তের সমীকরণে ধ্রুবক পদ (x² + y² + 2gx + 2fy + c = 0 আকারে c) কত?$j$ and x.source_note = 'engine:HM1.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$(x − h)² + (y − k)² = r² বিস্তার করলে c = h² + k² − r²।
= 16 + 1 − 16 = 1।

অন্যগুলো কেন নয়:
- **ক:** c = h² + k² − r²।
- **খ:** চিহ্ন।
- **গ:** A common slip value — recheck each step.

> কেন্দ্র (−g, −f), ব্যাসার্ধ √(g² + f² − c)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(4, 2) কেন্দ্র ও 3 ব্যাসার্ধবিশিষ্ট বৃত্তের সমীকরণে ধ্রুবক পদ (x² + y² + 2gx + 2fy + c = 0 আকারে c) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"3"},{"key":"b","text":"11"},{"key":"c","text":"−11"},{"key":"d","text":"29"}]$j$::jsonb, 'engine:HM1.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 1) and not exists (select 1 from questions x where x.body = $j$(4, 2) কেন্দ্র ও 3 ব্যাসার্ধবিশিষ্ট বৃত্তের সমীকরণে ধ্রুবক পদ (x² + y² + 2gx + 2fy + c = 0 আকারে c) কত?$j$ and x.source_note = 'engine:HM1.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$(x − h)² + (y − k)² = r² বিস্তার করলে c = h² + k² − r²।
= 16 + 4 − 9 = 11।

অন্যগুলো কেন নয়:
- **ক:** বর্গ নিতে হবে।
- **গ:** চিহ্ন।
- **ঘ:** c = h² + k² − r²।

> কেন্দ্র (−g, −f), ব্যাসার্ধ √(g² + f² − c)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(2, 2) কেন্দ্র ও 4 ব্যাসার্ধবিশিষ্ট বৃত্তের সমীকরণে ধ্রুবক পদ (x² + y² + 2gx + 2fy + c = 0 আকারে c) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"24"},{"key":"b","text":"−8"},{"key":"c","text":"0"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HM1.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 1) and not exists (select 1 from questions x where x.body = $j$(2, 2) কেন্দ্র ও 4 ব্যাসার্ধবিশিষ্ট বৃত্তের সমীকরণে ধ্রুবক পদ (x² + y² + 2gx + 2fy + c = 0 আকারে c) কত?$j$ and x.source_note = 'engine:HM1.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$(x − h)² + (y − k)² = r² বিস্তার করলে c = h² + k² − r²।
= 4 + 4 − 16 = −8।

অন্যগুলো কেন নয়:
- **ক:** c = h² + k² − r²।
- **গ:** বর্গ নিতে হবে।
- **ঘ:** চিহ্ন।

> কেন্দ্র (−g, −f), ব্যাসার্ধ √(g² + f² − c)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(3, −2) কেন্দ্র ও 4 ব্যাসার্ধবিশিষ্ট বৃত্তের সমীকরণে ধ্রুবক পদ (x² + y² + 2gx + 2fy + c = 0 আকারে c) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"3"},{"key":"b","text":"29"},{"key":"c","text":"−6"},{"key":"d","text":"−3"}]$j$::jsonb, 'engine:HM1.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 1) and not exists (select 1 from questions x where x.body = $j$(3, −2) কেন্দ্র ও 4 ব্যাসার্ধবিশিষ্ট বৃত্তের সমীকরণে ধ্রুবক পদ (x² + y² + 2gx + 2fy + c = 0 আকারে c) কত?$j$ and x.source_note = 'engine:HM1.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$(x − h)² + (y − k)² = r² বিস্তার করলে c = h² + k² − r²।
= 9 + 4 − 16 = −3।

অন্যগুলো কেন নয়:
- **ক:** চিহ্ন।
- **খ:** c = h² + k² − r²।
- **গ:** A common slip value — recheck each step.

> কেন্দ্র (−g, −f), ব্যাসার্ধ √(g² + f² − c)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(−3, −4) কেন্দ্র ও 5 ব্যাসার্ধবিশিষ্ট বৃত্তের সমীকরণে ধ্রুবক পদ (x² + y² + 2gx + 2fy + c = 0 আকারে c) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"−12"},{"key":"b","text":"50"},{"key":"c","text":"0"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM1.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 1) and not exists (select 1 from questions x where x.body = $j$(−3, −4) কেন্দ্র ও 5 ব্যাসার্ধবিশিষ্ট বৃত্তের সমীকরণে ধ্রুবক পদ (x² + y² + 2gx + 2fy + c = 0 আকারে c) কত?$j$ and x.source_note = 'engine:HM1.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$(x − h)² + (y − k)² = r² বিস্তার করলে c = h² + k² − r²।
= 9 + 16 − 25 = 0।

অন্যগুলো কেন নয়:
- **ক:** বর্গ নিতে হবে।
- **খ:** c = h² + k² − r²।
- **ঘ:** A common slip value — recheck each step.

> কেন্দ্র (−g, −f), ব্যাসার্ধ √(g² + f² − c)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.4.2.t001', pg_temp.tid('hmath1', 4, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.4.2.t001","topic":2,"level":2,"vars":{"g":{"set":[-4,-3,-2,-1,1,2,3,4]},"f":{"set":[-4,-3,-2,-1,1,2,3,4]},"c":{"set":[-20,-11,-4,-3,0,1]}},"variants":[{"stems":["$x^2 + y^2 {signed(2*g)}x {signed(2*f)}y {signed(c)} = 0$ বৃত্তের ব্যাসার্ধ কত?"],"answer":"sqrt(g*g+f*f-c)","format":"surd","positive":true,"distractors":[{"expr":"sqrt(g*g+f*f+c)","why":"r = √(g² + f² − c)।"},{"expr":"sqrt(4*g*g+4*f*f-c)","why":"g = 2g/2।"},{"expr":"g*g+f*f-c","why":"বর্গমূল।"}],"solution":["g = {g}, f = {f}।","r = √({=g*g} + {=f*f} − ({c})) = √{=g*g+f*f-c}।"]}],"concept":["g² + f² − c < 0 হলে বৃত্ত বাস্তব নয়।"],"constraints":["g*g+f*f-c > 0"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 + 8x - 2y + 1 = 0$ বৃত্তের ব্যাসার্ধ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"16"},{"key":"c","text":"4"},{"key":"d","text":"$3\\sqrt{2}$"}]$j$::jsonb, 'engine:HM1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 + 8x - 2y + 1 = 0$ বৃত্তের ব্যাসার্ধ কত?$j$ and x.source_note = 'engine:HM1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$g = 4, f = −1।
r = √(16 + 1 − (1)) = √16।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** বর্গমূল।
- **ঘ:** r = √(g² + f² − c)।

> g² + f² − c < 0 হলে বৃত্ত বাস্তব নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 + 8x - 6y - 11 = 0$ বৃত্তের ব্যাসার্ধ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"36"},{"key":"c","text":"3"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:HM1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 + 8x - 6y - 11 = 0$ বৃত্তের ব্যাসার্ধ কত?$j$ and x.source_note = 'engine:HM1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$g = 4, f = −3।
r = √(16 + 9 − (−11)) = √36।

অন্যগুলো কেন নয়:
- **খ:** বর্গমূল।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> g² + f² − c < 0 হলে বৃত্ত বাস্তব নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 + 2x - 4y - 4 = 0$ বৃত্তের ব্যাসার্ধ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"9"},{"key":"c","text":"$2\\sqrt{6}$"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 + 2x - 4y - 4 = 0$ বৃত্তের ব্যাসার্ধ কত?$j$ and x.source_note = 'engine:HM1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$g = 1, f = −2।
r = √(1 + 4 − (−4)) = √9।

অন্যগুলো কেন নয়:
- **খ:** বর্গমূল।
- **গ:** g = 2g/2।
- **ঘ:** r = √(g² + f² − c)।

> g² + f² − c < 0 হলে বৃত্ত বাস্তব নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 + 8x + 4y - 4 = 0$ বৃত্তের ব্যাসার্ধ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$2\\sqrt{6}$"},{"key":"b","text":"4"},{"key":"c","text":"$4\\sqrt{6}$"},{"key":"d","text":"24"}]$j$::jsonb, 'engine:HM1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 + 8x + 4y - 4 = 0$ বৃত্তের ব্যাসার্ধ কত?$j$ and x.source_note = 'engine:HM1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$g = 4, f = 2।
r = √(16 + 4 − (−4)) = √24।

অন্যগুলো কেন নয়:
- **খ:** r = √(g² + f² − c)।
- **গ:** A common slip value — recheck each step.
- **ঘ:** বর্গমূল।

> g² + f² − c < 0 হলে বৃত্ত বাস্তব নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 + 6x + 2y + 0 = 0$ বৃত্তের ব্যাসার্ধ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\sqrt{10}$"},{"key":"b","text":"$2\\sqrt{10}$"},{"key":"c","text":"$\\frac{\\sqrt{10}}{2}$"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:HM1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 + 6x + 2y + 0 = 0$ বৃত্তের ব্যাসার্ধ কত?$j$ and x.source_note = 'engine:HM1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$g = 3, f = 1।
r = √(9 + 1 − (0)) = √10।

অন্যগুলো কেন নয়:
- **খ:** g = 2g/2।
- **গ:** A common slip value — recheck each step.
- **ঘ:** বর্গমূল।

> g² + f² − c < 0 হলে বৃত্ত বাস্তব নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 - 4x - 4y - 4 = 0$ বৃত্তের ব্যাসার্ধ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"$2\\sqrt{3}$"},{"key":"c","text":"2"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:HM1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 - 4x - 4y - 4 = 0$ বৃত্তের ব্যাসার্ধ কত?$j$ and x.source_note = 'engine:HM1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$g = −2, f = −2।
r = √(4 + 4 − (−4)) = √12।

অন্যগুলো কেন নয়:
- **ক:** g = 2g/2।
- **গ:** r = √(g² + f² − c)।
- **ঘ:** বর্গমূল।

> g² + f² − c < 0 হলে বৃত্ত বাস্তব নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 + 2x + 4y + 1 = 0$ বৃত্তের ব্যাসার্ধ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"1"},{"key":"c","text":"2"},{"key":"d","text":"$\\sqrt{6}$"}]$j$::jsonb, 'engine:HM1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 + 2x + 4y + 1 = 0$ বৃত্তের ব্যাসার্ধ কত?$j$ and x.source_note = 'engine:HM1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$g = 1, f = 2।
r = √(1 + 4 − (1)) = √4।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল।
- **খ:** A common slip value — recheck each step.
- **ঘ:** r = √(g² + f² − c)।

> g² + f² − c < 0 হলে বৃত্ত বাস্তব নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 + 6x + 8y - 20 = 0$ বৃত্তের ব্যাসার্ধ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"45"},{"key":"b","text":"$6\\sqrt{5}$"},{"key":"c","text":"$\\sqrt{5}$"},{"key":"d","text":"$3\\sqrt{5}$"}]$j$::jsonb, 'engine:HM1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 + 6x + 8y - 20 = 0$ বৃত্তের ব্যাসার্ধ কত?$j$ and x.source_note = 'engine:HM1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$g = 3, f = 4।
r = √(9 + 16 − (−20)) = √45।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল।
- **খ:** A common slip value — recheck each step.
- **গ:** r = √(g² + f² − c)।

> g² + f² − c < 0 হলে বৃত্ত বাস্তব নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 + 4x + 8y - 4 = 0$ বৃত্তের ব্যাসার্ধ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$2\\sqrt{6}$"},{"key":"b","text":"4"},{"key":"c","text":"$4\\sqrt{6}$"},{"key":"d","text":"24"}]$j$::jsonb, 'engine:HM1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 + 4x + 8y - 4 = 0$ বৃত্তের ব্যাসার্ধ কত?$j$ and x.source_note = 'engine:HM1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$g = 2, f = 4।
r = √(4 + 16 − (−4)) = √24।

অন্যগুলো কেন নয়:
- **খ:** r = √(g² + f² − c)।
- **গ:** A common slip value — recheck each step.
- **ঘ:** বর্গমূল।

> g² + f² − c < 0 হলে বৃত্ত বাস্তব নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 - 2x - 2y + 0 = 0$ বৃত্তের ব্যাসার্ধ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\sqrt{2}$"},{"key":"b","text":"$2\\sqrt{2}$"},{"key":"c","text":"2"},{"key":"d","text":"$\\frac{\\sqrt{2}}{2}$"}]$j$::jsonb, 'engine:HM1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 - 2x - 2y + 0 = 0$ বৃত্তের ব্যাসার্ধ কত?$j$ and x.source_note = 'engine:HM1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$g = −1, f = −1।
r = √(1 + 1 − (0)) = √2।

অন্যগুলো কেন নয়:
- **খ:** g = 2g/2।
- **গ:** বর্গমূল।
- **ঘ:** A common slip value — recheck each step.

> g² + f² − c < 0 হলে বৃত্ত বাস্তব নয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.4.2.t002', pg_temp.tid('hmath1', 4, 2), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HM1.4.2.t002","topic":2,"level":1,"vars":{"g":{"set":[-4,-3,-2,-1,1,2,3,4]},"f":{"set":[-4,-3,-2,-1,1,2,3,4]}},"variants":[{"stems":["$x^2 + y^2 {signed(2*g)}x {signed(2*f)}y - 5 = 0$ বৃত্তের কেন্দ্রের y-স্থানাঙ্ক কত?"],"answer":"-f","format":"int","positive":false,"distractors":[{"expr":"f","why":"কেন্দ্র (−g, −f)।"},{"expr":"-2*f","why":"2f এর অর্ধেক।"},{"expr":"-g","why":"এটা x-স্থানাঙ্ক।"}],"solution":["কেন্দ্র (−g, −f), এখানে f = {f}।","y = {=-f}।"]}],"concept":["সাধারণ সমীকরণ থেকে কেন্দ্র: x ও y এর সহগের অর্ধেকের বিপরীত চিহ্ন।"],"constraints":["f != g"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 - 6x + 6y - 5 = 0$ বৃত্তের কেন্দ্রের y-স্থানাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"−2"},{"key":"b","text":"−6"},{"key":"c","text":"3"},{"key":"d","text":"−3"}]$j$::jsonb, 'engine:HM1.4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 - 6x + 6y - 5 = 0$ বৃত্তের কেন্দ্রের y-স্থানাঙ্ক কত?$j$ and x.source_note = 'engine:HM1.4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$কেন্দ্র (−g, −f), এখানে f = 3।
y = −3।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** 2f এর অর্ধেক।
- **গ:** কেন্দ্র (−g, −f)।

> সাধারণ সমীকরণ থেকে কেন্দ্র: x ও y এর সহগের অর্ধেকের বিপরীত চিহ্ন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 - 6x - 8y - 5 = 0$ বৃত্তের কেন্দ্রের y-স্থানাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"3"},{"key":"b","text":"−4"},{"key":"c","text":"8"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM1.4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 - 6x - 8y - 5 = 0$ বৃত্তের কেন্দ্রের y-স্থানাঙ্ক কত?$j$ and x.source_note = 'engine:HM1.4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$কেন্দ্র (−g, −f), এখানে f = −4।
y = 4।

অন্যগুলো কেন নয়:
- **ক:** এটা x-স্থানাঙ্ক।
- **খ:** কেন্দ্র (−g, −f)।
- **গ:** 2f এর অর্ধেক।

> সাধারণ সমীকরণ থেকে কেন্দ্র: x ও y এর সহগের অর্ধেকের বিপরীত চিহ্ন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 - 4x + 2y - 5 = 0$ বৃত্তের কেন্দ্রের y-স্থানাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"−1"},{"key":"b","text":"1"},{"key":"c","text":"2"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:HM1.4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 - 4x + 2y - 5 = 0$ বৃত্তের কেন্দ্রের y-স্থানাঙ্ক কত?$j$ and x.source_note = 'engine:HM1.4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$কেন্দ্র (−g, −f), এখানে f = 1।
y = −1।

অন্যগুলো কেন নয়:
- **খ:** কেন্দ্র (−g, −f)।
- **গ:** এটা x-স্থানাঙ্ক।
- **ঘ:** 2f এর অর্ধেক।

> সাধারণ সমীকরণ থেকে কেন্দ্র: x ও y এর সহগের অর্ধেকের বিপরীত চিহ্ন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 - 2x - 4y - 5 = 0$ বৃত্তের কেন্দ্রের y-স্থানাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"4"},{"key":"b","text":"1"},{"key":"c","text":"−2"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM1.4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 - 2x - 4y - 5 = 0$ বৃত্তের কেন্দ্রের y-স্থানাঙ্ক কত?$j$ and x.source_note = 'engine:HM1.4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$কেন্দ্র (−g, −f), এখানে f = −2।
y = 2।

অন্যগুলো কেন নয়:
- **ক:** 2f এর অর্ধেক।
- **খ:** এটা x-স্থানাঙ্ক।
- **গ:** কেন্দ্র (−g, −f)।

> সাধারণ সমীকরণ থেকে কেন্দ্র: x ও y এর সহগের অর্ধেকের বিপরীত চিহ্ন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 + 4x + 8y - 5 = 0$ বৃত্তের কেন্দ্রের y-স্থানাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"−4"},{"key":"b","text":"−2"},{"key":"c","text":"4"},{"key":"d","text":"−8"}]$j$::jsonb, 'engine:HM1.4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 + 4x + 8y - 5 = 0$ বৃত্তের কেন্দ্রের y-স্থানাঙ্ক কত?$j$ and x.source_note = 'engine:HM1.4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$কেন্দ্র (−g, −f), এখানে f = 4।
y = −4।

অন্যগুলো কেন নয়:
- **খ:** এটা x-স্থানাঙ্ক।
- **গ:** কেন্দ্র (−g, −f)।
- **ঘ:** 2f এর অর্ধেক।

> সাধারণ সমীকরণ থেকে কেন্দ্র: x ও y এর সহগের অর্ধেকের বিপরীত চিহ্ন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 - 8x + 4y - 5 = 0$ বৃত্তের কেন্দ্রের y-স্থানাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"−4"},{"key":"b","text":"2"},{"key":"c","text":"4"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:HM1.4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 - 8x + 4y - 5 = 0$ বৃত্তের কেন্দ্রের y-স্থানাঙ্ক কত?$j$ and x.source_note = 'engine:HM1.4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$কেন্দ্র (−g, −f), এখানে f = 2।
y = −2।

অন্যগুলো কেন নয়:
- **ক:** 2f এর অর্ধেক।
- **খ:** কেন্দ্র (−g, −f)।
- **গ:** এটা x-স্থানাঙ্ক।

> সাধারণ সমীকরণ থেকে কেন্দ্র: x ও y এর সহগের অর্ধেকের বিপরীত চিহ্ন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 + 2x - 2y - 5 = 0$ বৃত্তের কেন্দ্রের y-স্থানাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"2"},{"key":"b","text":"0"},{"key":"c","text":"−1"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM1.4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 + 2x - 2y - 5 = 0$ বৃত্তের কেন্দ্রের y-স্থানাঙ্ক কত?$j$ and x.source_note = 'engine:HM1.4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$কেন্দ্র (−g, −f), এখানে f = −1।
y = 1।

অন্যগুলো কেন নয়:
- **ক:** 2f এর অর্ধেক।
- **খ:** A common slip value — recheck each step.
- **গ:** কেন্দ্র (−g, −f)।

> সাধারণ সমীকরণ থেকে কেন্দ্র: x ও y এর সহগের অর্ধেকের বিপরীত চিহ্ন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 + 2x + 6y - 5 = 0$ বৃত্তের কেন্দ্রের y-স্থানাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"−3"},{"key":"b","text":"−6"},{"key":"c","text":"3"},{"key":"d","text":"−1"}]$j$::jsonb, 'engine:HM1.4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 + 2x + 6y - 5 = 0$ বৃত্তের কেন্দ্রের y-স্থানাঙ্ক কত?$j$ and x.source_note = 'engine:HM1.4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$কেন্দ্র (−g, −f), এখানে f = 3।
y = −3।

অন্যগুলো কেন নয়:
- **খ:** 2f এর অর্ধেক।
- **গ:** কেন্দ্র (−g, −f)।
- **ঘ:** এটা x-স্থানাঙ্ক।

> সাধারণ সমীকরণ থেকে কেন্দ্র: x ও y এর সহগের অর্ধেকের বিপরীত চিহ্ন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 + 6x - 8y - 5 = 0$ বৃত্তের কেন্দ্রের y-স্থানাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"8"},{"key":"b","text":"−4"},{"key":"c","text":"4"},{"key":"d","text":"−3"}]$j$::jsonb, 'engine:HM1.4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 + 6x - 8y - 5 = 0$ বৃত্তের কেন্দ্রের y-স্থানাঙ্ক কত?$j$ and x.source_note = 'engine:HM1.4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$কেন্দ্র (−g, −f), এখানে f = −4।
y = 4।

অন্যগুলো কেন নয়:
- **ক:** 2f এর অর্ধেক।
- **খ:** কেন্দ্র (−g, −f)।
- **ঘ:** এটা x-স্থানাঙ্ক।

> সাধারণ সমীকরণ থেকে কেন্দ্র: x ও y এর সহগের অর্ধেকের বিপরীত চিহ্ন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 - 2x - 8y - 5 = 0$ বৃত্তের কেন্দ্রের y-স্থানাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"−4"},{"key":"b","text":"1"},{"key":"c","text":"8"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM1.4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 - 2x - 8y - 5 = 0$ বৃত্তের কেন্দ্রের y-স্থানাঙ্ক কত?$j$ and x.source_note = 'engine:HM1.4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$কেন্দ্র (−g, −f), এখানে f = −4।
y = 4।

অন্যগুলো কেন নয়:
- **ক:** কেন্দ্র (−g, −f)।
- **খ:** এটা x-স্থানাঙ্ক।
- **গ:** 2f এর অর্ধেক।

> সাধারণ সমীকরণ থেকে কেন্দ্র: x ও y এর সহগের অর্ধেকের বিপরীত চিহ্ন।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.4.3.t001', pg_temp.tid('hmath1', 4, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.4.3.t001","topic":3,"level":2,"vars":{"g":{"set":[-5,-4,-3,3,4,5]},"c":{"set":[4,7,9]}},"variants":[{"stems":["$x^2 + y^2 {signed(2*g)}x + 6y + {c} = 0$ বৃত্তটি x-অক্ষ থেকে কত দৈর্ঘ্যের জ্যা কাটে?"],"answer":"2*sqrt(g*g-c)","format":"surd","positive":true,"distractors":[{"expr":"sqrt(g*g-c)","why":"জ্যার দৈর্ঘ্য 2√(g² − c)।"},{"expr":"2*sqrt(9-c)","why":"x-অক্ষের জন্য g ব্যবহার।"},{"expr":"2*sqrt(g*g+c)","why":"চিহ্ন।"}],"solution":["y = 0 বসালে x² + {=2*g}x + {c} = 0।","জ্যা = |x₁ − x₂| = 2√(g² − c) = 2√{=g*g-c}।"]}],"concept":["g² = c হলে বৃত্তটি x-অক্ষকে স্পর্শ করে।"],"constraints":["g*g-c > 0"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 - 10x + 6y + 9 = 0$ বৃত্তটি x-অক্ষ থেকে কত দৈর্ঘ্যের জ্যা কাটে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"0"},{"key":"c","text":"8"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:HM1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 3) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 - 10x + 6y + 9 = 0$ বৃত্তটি x-অক্ষ থেকে কত দৈর্ঘ্যের জ্যা কাটে?$j$ and x.source_note = 'engine:HM1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$y = 0 বসালে x² + −10x + 9 = 0।
জ্যা = |x₁ − x₂| = 2√(g² − c) = 2√16।

অন্যগুলো কেন নয়:
- **ক:** জ্যার দৈর্ঘ্য 2√(g² − c)।
- **খ:** x-অক্ষের জন্য g ব্যবহার।
- **ঘ:** A common slip value — recheck each step.

> g² = c হলে বৃত্তটি x-অক্ষকে স্পর্শ করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 - 8x + 6y + 9 = 0$ বৃত্তটি x-অক্ষ থেকে কত দৈর্ঘ্যের জ্যা কাটে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$2\\sqrt{7}$"},{"key":"b","text":"$\\sqrt{7}$"},{"key":"c","text":"0"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:HM1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 3) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 - 8x + 6y + 9 = 0$ বৃত্তটি x-অক্ষ থেকে কত দৈর্ঘ্যের জ্যা কাটে?$j$ and x.source_note = 'engine:HM1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$y = 0 বসালে x² + −8x + 9 = 0।
জ্যা = |x₁ − x₂| = 2√(g² − c) = 2√7।

অন্যগুলো কেন নয়:
- **খ:** জ্যার দৈর্ঘ্য 2√(g² − c)।
- **গ:** x-অক্ষের জন্য g ব্যবহার।
- **ঘ:** চিহ্ন।

> g² = c হলে বৃত্তটি x-অক্ষকে স্পর্শ করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 - 6x + 6y + 7 = 0$ বৃত্তটি x-অক্ষ থেকে কত দৈর্ঘ্যের জ্যা কাটে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$4\\sqrt{2}$"},{"key":"b","text":"8"},{"key":"c","text":"$\\sqrt{2}$"},{"key":"d","text":"$2\\sqrt{2}$"}]$j$::jsonb, 'engine:HM1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 3) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 - 6x + 6y + 7 = 0$ বৃত্তটি x-অক্ষ থেকে কত দৈর্ঘ্যের জ্যা কাটে?$j$ and x.source_note = 'engine:HM1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$y = 0 বসালে x² + −6x + 7 = 0।
জ্যা = |x₁ − x₂| = 2√(g² − c) = 2√2।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** চিহ্ন।
- **গ:** জ্যার দৈর্ঘ্য 2√(g² − c)।

> g² = c হলে বৃত্তটি x-অক্ষকে স্পর্শ করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 + 10x + 6y + 9 = 0$ বৃত্তটি x-অক্ষ থেকে কত দৈর্ঘ্যের জ্যা কাটে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"8"},{"key":"c","text":"4"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:HM1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 3) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 + 10x + 6y + 9 = 0$ বৃত্তটি x-অক্ষ থেকে কত দৈর্ঘ্যের জ্যা কাটে?$j$ and x.source_note = 'engine:HM1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$y = 0 বসালে x² + 10x + 9 = 0।
জ্যা = |x₁ − x₂| = 2√(g² − c) = 2√16।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** জ্যার দৈর্ঘ্য 2√(g² − c)।
- **ঘ:** x-অক্ষের জন্য g ব্যবহার।

> g² = c হলে বৃত্তটি x-অক্ষকে স্পর্শ করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 - 10x + 6y + 7 = 0$ বৃত্তটি x-অক্ষ থেকে কত দৈর্ঘ্যের জ্যা কাটে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$8\\sqrt{2}$"},{"key":"b","text":"$6\\sqrt{2}$"},{"key":"c","text":"$2\\sqrt{2}$"},{"key":"d","text":"$3\\sqrt{2}$"}]$j$::jsonb, 'engine:HM1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 3) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 - 10x + 6y + 7 = 0$ বৃত্তটি x-অক্ষ থেকে কত দৈর্ঘ্যের জ্যা কাটে?$j$ and x.source_note = 'engine:HM1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$y = 0 বসালে x² + −10x + 7 = 0।
জ্যা = |x₁ − x₂| = 2√(g² − c) = 2√18।

অন্যগুলো কেন নয়:
- **ক:** চিহ্ন।
- **গ:** x-অক্ষের জন্য g ব্যবহার।
- **ঘ:** জ্যার দৈর্ঘ্য 2√(g² − c)।

> g² = c হলে বৃত্তটি x-অক্ষকে স্পর্শ করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 + 8x + 6y + 4 = 0$ বৃত্তটি x-অক্ষ থেকে কত দৈর্ঘ্যের জ্যা কাটে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$4\\sqrt{5}$"},{"key":"b","text":"$4\\sqrt{3}$"},{"key":"c","text":"$2\\sqrt{5}$"},{"key":"d","text":"$2\\sqrt{3}$"}]$j$::jsonb, 'engine:HM1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 3) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 + 8x + 6y + 4 = 0$ বৃত্তটি x-অক্ষ থেকে কত দৈর্ঘ্যের জ্যা কাটে?$j$ and x.source_note = 'engine:HM1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$y = 0 বসালে x² + 8x + 4 = 0।
জ্যা = |x₁ − x₂| = 2√(g² − c) = 2√12।

অন্যগুলো কেন নয়:
- **ক:** চিহ্ন।
- **গ:** x-অক্ষের জন্য g ব্যবহার।
- **ঘ:** জ্যার দৈর্ঘ্য 2√(g² − c)।

> g² = c হলে বৃত্তটি x-অক্ষকে স্পর্শ করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 - 8x + 6y + 9 = 0$ বৃত্তটি x-অক্ষ থেকে কত দৈর্ঘ্যের জ্যা কাটে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"$\\sqrt{7}$"},{"key":"c","text":"0"},{"key":"d","text":"$2\\sqrt{7}$"}]$j$::jsonb, 'engine:HM1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 3) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 - 8x + 6y + 9 = 0$ বৃত্তটি x-অক্ষ থেকে কত দৈর্ঘ্যের জ্যা কাটে?$j$ and x.source_note = 'engine:HM1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$y = 0 বসালে x² + −8x + 9 = 0।
জ্যা = |x₁ − x₂| = 2√(g² − c) = 2√7।

অন্যগুলো কেন নয়:
- **ক:** চিহ্ন।
- **খ:** জ্যার দৈর্ঘ্য 2√(g² − c)।
- **গ:** x-অক্ষের জন্য g ব্যবহার।

> g² = c হলে বৃত্তটি x-অক্ষকে স্পর্শ করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 + 6x + 6y + 7 = 0$ বৃত্তটি x-অক্ষ থেকে কত দৈর্ঘ্যের জ্যা কাটে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\sqrt{2}$"},{"key":"b","text":"$2\\sqrt{2}$"},{"key":"c","text":"8"},{"key":"d","text":"$4\\sqrt{2}$"}]$j$::jsonb, 'engine:HM1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 3) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 + 6x + 6y + 7 = 0$ বৃত্তটি x-অক্ষ থেকে কত দৈর্ঘ্যের জ্যা কাটে?$j$ and x.source_note = 'engine:HM1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$y = 0 বসালে x² + 6x + 7 = 0।
জ্যা = |x₁ − x₂| = 2√(g² − c) = 2√2।

অন্যগুলো কেন নয়:
- **ক:** জ্যার দৈর্ঘ্য 2√(g² − c)।
- **গ:** চিহ্ন।
- **ঘ:** A common slip value — recheck each step.

> g² = c হলে বৃত্তটি x-অক্ষকে স্পর্শ করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 - 8x + 6y + 4 = 0$ বৃত্তটি x-অক্ষ থেকে কত দৈর্ঘ্যের জ্যা কাটে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$2\\sqrt{5}$"},{"key":"b","text":"$4\\sqrt{5}$"},{"key":"c","text":"$2\\sqrt{3}$"},{"key":"d","text":"$4\\sqrt{3}$"}]$j$::jsonb, 'engine:HM1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 3) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 - 8x + 6y + 4 = 0$ বৃত্তটি x-অক্ষ থেকে কত দৈর্ঘ্যের জ্যা কাটে?$j$ and x.source_note = 'engine:HM1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$y = 0 বসালে x² + −8x + 4 = 0।
জ্যা = |x₁ − x₂| = 2√(g² − c) = 2√12।

অন্যগুলো কেন নয়:
- **ক:** x-অক্ষের জন্য g ব্যবহার।
- **খ:** চিহ্ন।
- **গ:** জ্যার দৈর্ঘ্য 2√(g² − c)।

> g² = c হলে বৃত্তটি x-অক্ষকে স্পর্শ করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 - 6x + 6y + 4 = 0$ বৃত্তটি x-অক্ষ থেকে কত দৈর্ঘ্যের জ্যা কাটে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$4\\sqrt{5}$"},{"key":"b","text":"$2\\sqrt{5}$"},{"key":"c","text":"$6\\sqrt{5}$"},{"key":"d","text":"$\\sqrt{5}$"}]$j$::jsonb, 'engine:HM1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 3) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 - 6x + 6y + 4 = 0$ বৃত্তটি x-অক্ষ থেকে কত দৈর্ঘ্যের জ্যা কাটে?$j$ and x.source_note = 'engine:HM1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$y = 0 বসালে x² + −6x + 4 = 0।
জ্যা = |x₁ − x₂| = 2√(g² − c) = 2√5।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** জ্যার দৈর্ঘ্য 2√(g² − c)।

> g² = c হলে বৃত্তটি x-অক্ষকে স্পর্শ করে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.4.4.t001', pg_temp.tid('hmath1', 4, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.4.4.t001","topic":4,"level":2,"vars":{"a":{"set":[1,2,3,4,-2]},"b":{"set":[1,2,3,-1]}},"variants":[{"stems":["$x^2 + y^2 = {=a*a+b*b}$ বৃত্তের ({a}, {b}) বিন্দুতে স্পর্শকের ঢাল কত?"],"answer":"-a/b","format":"frac","positive":false,"distractors":[{"expr":"a/b","why":"স্পর্শক ব্যাসার্ধের লম্ব।"},{"expr":"b/a","why":"এটা ব্যাসার্ধের ঢাল।"},{"expr":"-b/a","why":"উল্টো।"}],"solution":["স্পর্শক: {a}x + {b}y = {=a*a+b*b}।","ঢাল = −{a}/{b} = {=-a/b|frac}।"]}],"concept":["x² + y² = a² বৃত্তের (x₁, y₁) এ স্পর্শক xx₁ + yy₁ = a²।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 = 5$ বৃত্তের (−2, 1) বিন্দুতে স্পর্শকের ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{1}{2}$"},{"key":"b","text":"−2"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 4) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 = 5$ বৃত্তের (−2, 1) বিন্দুতে স্পর্শকের ঢাল কত?$j$ and x.source_note = 'engine:HM1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$স্পর্শক: −2x + 1y = 5।
ঢাল = −−2/1 = 2।

অন্যগুলো কেন নয়:
- **ক:** এটা ব্যাসার্ধের ঢাল।
- **খ:** স্পর্শক ব্যাসার্ধের লম্ব।
- **গ:** উল্টো।

> x² + y² = a² বৃত্তের (x₁, y₁) এ স্পর্শক xx₁ + yy₁ = a²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 = 20$ বৃত্তের (4, 2) বিন্দুতে স্পর্শকের ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{1}{2}$"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"2"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:HM1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 4) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 = 20$ বৃত্তের (4, 2) বিন্দুতে স্পর্শকের ঢাল কত?$j$ and x.source_note = 'engine:HM1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$স্পর্শক: 4x + 2y = 20।
ঢাল = −4/2 = −2।

অন্যগুলো কেন নয়:
- **ক:** উল্টো।
- **খ:** এটা ব্যাসার্ধের ঢাল।
- **গ:** স্পর্শক ব্যাসার্ধের লম্ব।

> x² + y² = a² বৃত্তের (x₁, y₁) এ স্পর্শক xx₁ + yy₁ = a²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 = 2$ বৃত্তের (1, 1) বিন্দুতে স্পর্শকের ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−2"},{"key":"b","text":"1"},{"key":"c","text":"$-\\frac{1}{2}$"},{"key":"d","text":"−1"}]$j$::jsonb, 'engine:HM1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 4) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 = 2$ বৃত্তের (1, 1) বিন্দুতে স্পর্শকের ঢাল কত?$j$ and x.source_note = 'engine:HM1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$স্পর্শক: 1x + 1y = 2।
ঢাল = −1/1 = −1।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** স্পর্শক ব্যাসার্ধের লম্ব।
- **গ:** A common slip value — recheck each step.

> x² + y² = a² বৃত্তের (x₁, y₁) এ স্পর্শক xx₁ + yy₁ = a²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 = 2$ বৃত্তের (1, 1) বিন্দুতে স্পর্শকের ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"−1"},{"key":"c","text":"$-\\frac{1}{2}$"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:HM1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 4) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 = 2$ বৃত্তের (1, 1) বিন্দুতে স্পর্শকের ঢাল কত?$j$ and x.source_note = 'engine:HM1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$স্পর্শক: 1x + 1y = 2।
ঢাল = −1/1 = −1।

অন্যগুলো কেন নয়:
- **ক:** স্পর্শক ব্যাসার্ধের লম্ব।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> x² + y² = a² বৃত্তের (x₁, y₁) এ স্পর্শক xx₁ + yy₁ = a²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 = 13$ বৃত্তের (2, 3) বিন্দুতে স্পর্শকের ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{3}{2}$"},{"key":"b","text":"$-\\frac{3}{2}$"},{"key":"c","text":"$-\\frac{2}{3}$"},{"key":"d","text":"$\\frac{2}{3}$"}]$j$::jsonb, 'engine:HM1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 4) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 = 13$ বৃত্তের (2, 3) বিন্দুতে স্পর্শকের ঢাল কত?$j$ and x.source_note = 'engine:HM1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$স্পর্শক: 2x + 3y = 13।
ঢাল = −2/3 = $-\frac{2}{3}$।

অন্যগুলো কেন নয়:
- **ক:** এটা ব্যাসার্ধের ঢাল।
- **খ:** উল্টো।
- **ঘ:** স্পর্শক ব্যাসার্ধের লম্ব।

> x² + y² = a² বৃত্তের (x₁, y₁) এ স্পর্শক xx₁ + yy₁ = a²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 = 25$ বৃত্তের (4, 3) বিন্দুতে স্পর্শকের ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{4}{3}$"},{"key":"b","text":"$-\\frac{4}{3}$"},{"key":"c","text":"$-\\frac{3}{4}$"},{"key":"d","text":"$\\frac{3}{4}$"}]$j$::jsonb, 'engine:HM1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 4) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 = 25$ বৃত্তের (4, 3) বিন্দুতে স্পর্শকের ঢাল কত?$j$ and x.source_note = 'engine:HM1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$স্পর্শক: 4x + 3y = 25।
ঢাল = −4/3 = $-\frac{4}{3}$।

অন্যগুলো কেন নয়:
- **ক:** স্পর্শক ব্যাসার্ধের লম্ব।
- **গ:** উল্টো।
- **ঘ:** এটা ব্যাসার্ধের ঢাল।

> x² + y² = a² বৃত্তের (x₁, y₁) এ স্পর্শক xx₁ + yy₁ = a²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 = 5$ বৃত্তের (1, 2) বিন্দুতে স্পর্শকের ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{2}$"},{"key":"b","text":"$-\\frac{1}{2}$"},{"key":"c","text":"−2"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 4) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 = 5$ বৃত্তের (1, 2) বিন্দুতে স্পর্শকের ঢাল কত?$j$ and x.source_note = 'engine:HM1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$স্পর্শক: 1x + 2y = 5।
ঢাল = −1/2 = $-\frac{1}{2}$।

অন্যগুলো কেন নয়:
- **ক:** স্পর্শক ব্যাসার্ধের লম্ব।
- **গ:** উল্টো।
- **ঘ:** এটা ব্যাসার্ধের ঢাল।

> x² + y² = a² বৃত্তের (x₁, y₁) এ স্পর্শক xx₁ + yy₁ = a²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 = 17$ বৃত্তের (4, −1) বিন্দুতে স্পর্শকের ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{4}$"},{"key":"b","text":"$-\\frac{1}{4}$"},{"key":"c","text":"−4"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 4) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 = 17$ বৃত্তের (4, −1) বিন্দুতে স্পর্শকের ঢাল কত?$j$ and x.source_note = 'engine:HM1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$স্পর্শক: 4x + −1y = 17।
ঢাল = −4/−1 = 4।

অন্যগুলো কেন নয়:
- **ক:** উল্টো।
- **খ:** এটা ব্যাসার্ধের ঢাল।
- **গ:** স্পর্শক ব্যাসার্ধের লম্ব।

> x² + y² = a² বৃত্তের (x₁, y₁) এ স্পর্শক xx₁ + yy₁ = a²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 = 17$ বৃত্তের (4, −1) বিন্দুতে স্পর্শকের ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{1}{4}$"},{"key":"b","text":"−4"},{"key":"c","text":"$\\frac{1}{4}$"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 4) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 = 17$ বৃত্তের (4, −1) বিন্দুতে স্পর্শকের ঢাল কত?$j$ and x.source_note = 'engine:HM1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$স্পর্শক: 4x + −1y = 17।
ঢাল = −4/−1 = 4।

অন্যগুলো কেন নয়:
- **ক:** এটা ব্যাসার্ধের ঢাল।
- **খ:** স্পর্শক ব্যাসার্ধের লম্ব।
- **গ:** উল্টো।

> x² + y² = a² বৃত্তের (x₁, y₁) এ স্পর্শক xx₁ + yy₁ = a²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 = 20$ বৃত্তের (4, 2) বিন্দুতে স্পর্শকের ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"$-\\frac{1}{2}$"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:HM1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 4) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 = 20$ বৃত্তের (4, 2) বিন্দুতে স্পর্শকের ঢাল কত?$j$ and x.source_note = 'engine:HM1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$স্পর্শক: 4x + 2y = 20।
ঢাল = −4/2 = −2।

অন্যগুলো কেন নয়:
- **ক:** স্পর্শক ব্যাসার্ধের লম্ব।
- **খ:** উল্টো।
- **গ:** এটা ব্যাসার্ধের ঢাল।

> x² + y² = a² বৃত্তের (x₁, y₁) এ স্পর্শক xx₁ + yy₁ = a²।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.4.5.t001', pg_temp.tid('hmath1', 4, 5), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.4.5.t001","topic":5,"level":2,"vars":{"p":{"set":[4,5,6,7]},"q":{"set":[1,2,3]},"r":{"set":[1,2,3]}},"variants":[{"stems":["({p}, {q}) বিন্দু থেকে $x^2 + y^2 = {=r*r}$ বৃত্তে অঙ্কিত স্পর্শকের দৈর্ঘ্য কত?"],"answer":"sqrt(p*p+q*q-r*r)","format":"surd","positive":true,"distractors":[{"expr":"sqrt(p*p+q*q+r*r)","why":"√(x₁² + y₁² − r²)।"},{"expr":"p*p+q*q-r*r","why":"বর্গমূল।"},{"expr":"sqrt(p*p+q*q)","why":"ব্যাসার্ধ বাদ দাও।"}],"solution":["L = √(S₁) = √({=p*p} + {=q*q} − {=r*r})।","= √{=p*p+q*q-r*r}।"]}],"concept":["বিন্দু বৃত্তের বাইরে থাকলেই স্পর্শক আঁকা যায়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(4, 2) বিন্দু থেকে $x^2 + y^2 = 4$ বৃত্তে অঙ্কিত স্পর্শকের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"$2\\sqrt{5}$"},{"key":"c","text":"4"},{"key":"d","text":"$2\\sqrt{6}$"}]$j$::jsonb, 'engine:HM1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 5) and not exists (select 1 from questions x where x.body = $j$(4, 2) বিন্দু থেকে $x^2 + y^2 = 4$ বৃত্তে অঙ্কিত স্পর্শকের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$L = √(S₁) = √(16 + 4 − 4)।
= √16।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল।
- **খ:** ব্যাসার্ধ বাদ দাও।
- **ঘ:** √(x₁² + y₁² − r²)।

> বিন্দু বৃত্তের বাইরে থাকলেই স্পর্শক আঁকা যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(5, 2) বিন্দু থেকে $x^2 + y^2 = 9$ বৃত্তে অঙ্কিত স্পর্শকের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\sqrt{5}$"},{"key":"b","text":"$4\\sqrt{5}$"},{"key":"c","text":"20"},{"key":"d","text":"$2\\sqrt{5}$"}]$j$::jsonb, 'engine:HM1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 5) and not exists (select 1 from questions x where x.body = $j$(5, 2) বিন্দু থেকে $x^2 + y^2 = 9$ বৃত্তে অঙ্কিত স্পর্শকের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$L = √(S₁) = √(25 + 4 − 9)।
= √20।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **গ:** বর্গমূল।

> বিন্দু বৃত্তের বাইরে থাকলেই স্পর্শক আঁকা যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(4, 2) বিন্দু থেকে $x^2 + y^2 = 4$ বৃত্তে অঙ্কিত স্পর্শকের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"$2\\sqrt{6}$"},{"key":"c","text":"4"},{"key":"d","text":"$2\\sqrt{5}$"}]$j$::jsonb, 'engine:HM1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 5) and not exists (select 1 from questions x where x.body = $j$(4, 2) বিন্দু থেকে $x^2 + y^2 = 4$ বৃত্তে অঙ্কিত স্পর্শকের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$L = √(S₁) = √(16 + 4 − 4)।
= √16।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল।
- **খ:** √(x₁² + y₁² − r²)।
- **ঘ:** ব্যাসার্ধ বাদ দাও।

> বিন্দু বৃত্তের বাইরে থাকলেই স্পর্শক আঁকা যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(7, 3) বিন্দু থেকে $x^2 + y^2 = 4$ বৃত্তে অঙ্কিত স্পর্শকের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{3\\sqrt{6}}{2}$"},{"key":"b","text":"$6\\sqrt{6}$"},{"key":"c","text":"54"},{"key":"d","text":"$3\\sqrt{6}$"}]$j$::jsonb, 'engine:HM1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 5) and not exists (select 1 from questions x where x.body = $j$(7, 3) বিন্দু থেকে $x^2 + y^2 = 4$ বৃত্তে অঙ্কিত স্পর্শকের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$L = √(S₁) = √(49 + 9 − 4)।
= √54।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **গ:** বর্গমূল।

> বিন্দু বৃত্তের বাইরে থাকলেই স্পর্শক আঁকা যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(5, 3) বিন্দু থেকে $x^2 + y^2 = 9$ বৃত্তে অঙ্কিত স্পর্শকের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"5"},{"key":"c","text":"25"},{"key":"d","text":"$\\frac{5}{2}$"}]$j$::jsonb, 'engine:HM1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 5) and not exists (select 1 from questions x where x.body = $j$(5, 3) বিন্দু থেকে $x^2 + y^2 = 9$ বৃত্তে অঙ্কিত স্পর্শকের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$L = √(S₁) = √(25 + 9 − 9)।
= √25।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** বর্গমূল।
- **ঘ:** A common slip value — recheck each step.

> বিন্দু বৃত্তের বাইরে থাকলেই স্পর্শক আঁকা যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(4, 1) বিন্দু থেকে $x^2 + y^2 = 9$ বৃত্তে অঙ্কিত স্পর্শকের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"$\\sqrt{2}$"},{"key":"c","text":"$2\\sqrt{2}$"},{"key":"d","text":"$4\\sqrt{2}$"}]$j$::jsonb, 'engine:HM1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 5) and not exists (select 1 from questions x where x.body = $j$(4, 1) বিন্দু থেকে $x^2 + y^2 = 9$ বৃত্তে অঙ্কিত স্পর্শকের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$L = √(S₁) = √(16 + 1 − 9)।
= √8।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল।
- **খ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> বিন্দু বৃত্তের বাইরে থাকলেই স্পর্শক আঁকা যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(6, 3) বিন্দু থেকে $x^2 + y^2 = 9$ বৃত্তে অঙ্কিত স্পর্শকের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$3\\sqrt{6}$"},{"key":"b","text":"6"},{"key":"c","text":"$3\\sqrt{5}$"},{"key":"d","text":"36"}]$j$::jsonb, 'engine:HM1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 5) and not exists (select 1 from questions x where x.body = $j$(6, 3) বিন্দু থেকে $x^2 + y^2 = 9$ বৃত্তে অঙ্কিত স্পর্শকের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$L = √(S₁) = √(36 + 9 − 9)।
= √36।

অন্যগুলো কেন নয়:
- **ক:** √(x₁² + y₁² − r²)।
- **গ:** ব্যাসার্ধ বাদ দাও।
- **ঘ:** বর্গমূল।

> বিন্দু বৃত্তের বাইরে থাকলেই স্পর্শক আঁকা যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(7, 1) বিন্দু থেকে $x^2 + y^2 = 1$ বৃত্তে অঙ্কিত স্পর্শকের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"14"},{"key":"b","text":"$5\\sqrt{2}$"},{"key":"c","text":"7"},{"key":"d","text":"49"}]$j$::jsonb, 'engine:HM1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 5) and not exists (select 1 from questions x where x.body = $j$(7, 1) বিন্দু থেকে $x^2 + y^2 = 1$ বৃত্তে অঙ্কিত স্পর্শকের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$L = √(S₁) = √(49 + 1 − 1)।
= √49।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** ব্যাসার্ধ বাদ দাও।
- **ঘ:** বর্গমূল।

> বিন্দু বৃত্তের বাইরে থাকলেই স্পর্শক আঁকা যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(7, 2) বিন্দু থেকে $x^2 + y^2 = 4$ বৃত্তে অঙ্কিত স্পর্শকের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{7}{2}$"},{"key":"b","text":"7"},{"key":"c","text":"14"},{"key":"d","text":"49"}]$j$::jsonb, 'engine:HM1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 5) and not exists (select 1 from questions x where x.body = $j$(7, 2) বিন্দু থেকে $x^2 + y^2 = 4$ বৃত্তে অঙ্কিত স্পর্শকের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$L = √(S₁) = √(49 + 4 − 4)।
= √49।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** বর্গমূল।

> বিন্দু বৃত্তের বাইরে থাকলেই স্পর্শক আঁকা যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(5, 2) বিন্দু থেকে $x^2 + y^2 = 4$ বৃত্তে অঙ্কিত স্পর্শকের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"5"},{"key":"c","text":"25"},{"key":"d","text":"$\\frac{5}{2}$"}]$j$::jsonb, 'engine:HM1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 5) and not exists (select 1 from questions x where x.body = $j$(5, 2) বিন্দু থেকে $x^2 + y^2 = 4$ বৃত্তে অঙ্কিত স্পর্শকের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$L = √(S₁) = √(25 + 4 − 4)।
= √25।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** বর্গমূল।
- **ঘ:** A common slip value — recheck each step.

> বিন্দু বৃত্তের বাইরে থাকলেই স্পর্শক আঁকা যায়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.4.5.t002', pg_temp.tid('hmath1', 4, 5), 'template', 3, 'board', 'bn', $j${"kind":"template","id":"HM1.4.5.t002","topic":5,"level":3,"vars":{"a":{"set":[3,4,5]},"b":{"set":[1,2,3]},"d":{"set":[5,6,8,10]}},"variants":[{"stems":["দুটি বৃত্তের ব্যাসার্ধ {a} ও {b} এবং কেন্দ্রদ্বয়ের দূরত্ব {d}। বৃত্তদ্বয়ের মধ্যে সর্বোচ্চ কয়টি সাধারণ স্পর্শক আঁকা যাবে?"],"answer":"4*(d > a+b) + 3*(d == a+b) + 2*(d < a+b)*(d > abs(a-b))","format":"int","positive":true,"distractors":[{"expr":"2","why":"কেন্দ্রের দূরত্ব ও ব্যাসার্ধের যোগফল তুলনা করো।"},{"expr":"1","why":"অন্তঃস্পর্শে 1টি।"},{"expr":"0","why":"একটি অন্যটির ভেতরে থাকলে 0।"}],"solution":["r₁ + r₂ = {=a+b}, |r₁ − r₂| = {=abs(a-b)}, d = {d}।","সাধারণ স্পর্শক = {=4*(d > a+b) + 3*(d == a+b) + 2*(d < a+b)*(d > abs(a-b))}টি।"]}],"concept":["d > r₁ + r₂ → 4; বহিঃস্পর্শ → 3; ছেদ → 2; অন্তঃস্পর্শ → 1; ভেতরে → 0।"],"constraints":["d > abs(a-b)"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বৃত্তের ব্যাসার্ধ 4 ও 3 এবং কেন্দ্রদ্বয়ের দূরত্ব 5। বৃত্তদ্বয়ের মধ্যে সর্বোচ্চ কয়টি সাধারণ স্পর্শক আঁকা যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"0"},{"key":"b","text":"4"},{"key":"c","text":"1"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM1.4.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 5) and not exists (select 1 from questions x where x.body = $j$দুটি বৃত্তের ব্যাসার্ধ 4 ও 3 এবং কেন্দ্রদ্বয়ের দূরত্ব 5। বৃত্তদ্বয়ের মধ্যে সর্বোচ্চ কয়টি সাধারণ স্পর্শক আঁকা যাবে?$j$ and x.source_note = 'engine:HM1.4.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$r₁ + r₂ = 7, |r₁ − r₂| = 1, d = 5।
সাধারণ স্পর্শক = 2টি।

অন্যগুলো কেন নয়:
- **ক:** একটি অন্যটির ভেতরে থাকলে 0।
- **খ:** A common slip value — recheck each step.
- **গ:** অন্তঃস্পর্শে 1টি।

> d > r₁ + r₂ → 4; বহিঃস্পর্শ → 3; ছেদ → 2; অন্তঃস্পর্শ → 1; ভেতরে → 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বৃত্তের ব্যাসার্ধ 3 ও 1 এবং কেন্দ্রদ্বয়ের দূরত্ব 10। বৃত্তদ্বয়ের মধ্যে সর্বোচ্চ কয়টি সাধারণ স্পর্শক আঁকা যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"1"},{"key":"b","text":"2"},{"key":"c","text":"0"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM1.4.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 5) and not exists (select 1 from questions x where x.body = $j$দুটি বৃত্তের ব্যাসার্ধ 3 ও 1 এবং কেন্দ্রদ্বয়ের দূরত্ব 10। বৃত্তদ্বয়ের মধ্যে সর্বোচ্চ কয়টি সাধারণ স্পর্শক আঁকা যাবে?$j$ and x.source_note = 'engine:HM1.4.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$r₁ + r₂ = 4, |r₁ − r₂| = 2, d = 10।
সাধারণ স্পর্শক = 4টি।

অন্যগুলো কেন নয়:
- **ক:** অন্তঃস্পর্শে 1টি।
- **খ:** কেন্দ্রের দূরত্ব ও ব্যাসার্ধের যোগফল তুলনা করো।
- **গ:** একটি অন্যটির ভেতরে থাকলে 0।

> d > r₁ + r₂ → 4; বহিঃস্পর্শ → 3; ছেদ → 2; অন্তঃস্পর্শ → 1; ভেতরে → 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বৃত্তের ব্যাসার্ধ 3 ও 3 এবং কেন্দ্রদ্বয়ের দূরত্ব 8। বৃত্তদ্বয়ের মধ্যে সর্বোচ্চ কয়টি সাধারণ স্পর্শক আঁকা যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"2"},{"key":"b","text":"1"},{"key":"c","text":"0"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM1.4.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 5) and not exists (select 1 from questions x where x.body = $j$দুটি বৃত্তের ব্যাসার্ধ 3 ও 3 এবং কেন্দ্রদ্বয়ের দূরত্ব 8। বৃত্তদ্বয়ের মধ্যে সর্বোচ্চ কয়টি সাধারণ স্পর্শক আঁকা যাবে?$j$ and x.source_note = 'engine:HM1.4.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$r₁ + r₂ = 6, |r₁ − r₂| = 0, d = 8।
সাধারণ স্পর্শক = 4টি।

অন্যগুলো কেন নয়:
- **ক:** কেন্দ্রের দূরত্ব ও ব্যাসার্ধের যোগফল তুলনা করো।
- **খ:** অন্তঃস্পর্শে 1টি।
- **গ:** একটি অন্যটির ভেতরে থাকলে 0।

> d > r₁ + r₂ → 4; বহিঃস্পর্শ → 3; ছেদ → 2; অন্তঃস্পর্শ → 1; ভেতরে → 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বৃত্তের ব্যাসার্ধ 4 ও 2 এবং কেন্দ্রদ্বয়ের দূরত্ব 8। বৃত্তদ্বয়ের মধ্যে সর্বোচ্চ কয়টি সাধারণ স্পর্শক আঁকা যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"0"},{"key":"b","text":"1"},{"key":"c","text":"4"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM1.4.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 5) and not exists (select 1 from questions x where x.body = $j$দুটি বৃত্তের ব্যাসার্ধ 4 ও 2 এবং কেন্দ্রদ্বয়ের দূরত্ব 8। বৃত্তদ্বয়ের মধ্যে সর্বোচ্চ কয়টি সাধারণ স্পর্শক আঁকা যাবে?$j$ and x.source_note = 'engine:HM1.4.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$r₁ + r₂ = 6, |r₁ − r₂| = 2, d = 8।
সাধারণ স্পর্শক = 4টি।

অন্যগুলো কেন নয়:
- **ক:** একটি অন্যটির ভেতরে থাকলে 0।
- **খ:** অন্তঃস্পর্শে 1টি।
- **ঘ:** কেন্দ্রের দূরত্ব ও ব্যাসার্ধের যোগফল তুলনা করো।

> d > r₁ + r₂ → 4; বহিঃস্পর্শ → 3; ছেদ → 2; অন্তঃস্পর্শ → 1; ভেতরে → 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বৃত্তের ব্যাসার্ধ 5 ও 3 এবং কেন্দ্রদ্বয়ের দূরত্ব 8। বৃত্তদ্বয়ের মধ্যে সর্বোচ্চ কয়টি সাধারণ স্পর্শক আঁকা যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"3"},{"key":"b","text":"2"},{"key":"c","text":"0"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM1.4.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 5) and not exists (select 1 from questions x where x.body = $j$দুটি বৃত্তের ব্যাসার্ধ 5 ও 3 এবং কেন্দ্রদ্বয়ের দূরত্ব 8। বৃত্তদ্বয়ের মধ্যে সর্বোচ্চ কয়টি সাধারণ স্পর্শক আঁকা যাবে?$j$ and x.source_note = 'engine:HM1.4.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$r₁ + r₂ = 8, |r₁ − r₂| = 2, d = 8।
সাধারণ স্পর্শক = 3টি।

অন্যগুলো কেন নয়:
- **খ:** কেন্দ্রের দূরত্ব ও ব্যাসার্ধের যোগফল তুলনা করো।
- **গ:** একটি অন্যটির ভেতরে থাকলে 0।
- **ঘ:** অন্তঃস্পর্শে 1টি।

> d > r₁ + r₂ → 4; বহিঃস্পর্শ → 3; ছেদ → 2; অন্তঃস্পর্শ → 1; ভেতরে → 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বৃত্তের ব্যাসার্ধ 3 ও 1 এবং কেন্দ্রদ্বয়ের দূরত্ব 10। বৃত্তদ্বয়ের মধ্যে সর্বোচ্চ কয়টি সাধারণ স্পর্শক আঁকা যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"4"},{"key":"b","text":"2"},{"key":"c","text":"0"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM1.4.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 5) and not exists (select 1 from questions x where x.body = $j$দুটি বৃত্তের ব্যাসার্ধ 3 ও 1 এবং কেন্দ্রদ্বয়ের দূরত্ব 10। বৃত্তদ্বয়ের মধ্যে সর্বোচ্চ কয়টি সাধারণ স্পর্শক আঁকা যাবে?$j$ and x.source_note = 'engine:HM1.4.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$r₁ + r₂ = 4, |r₁ − r₂| = 2, d = 10।
সাধারণ স্পর্শক = 4টি।

অন্যগুলো কেন নয়:
- **খ:** কেন্দ্রের দূরত্ব ও ব্যাসার্ধের যোগফল তুলনা করো।
- **গ:** একটি অন্যটির ভেতরে থাকলে 0।
- **ঘ:** অন্তঃস্পর্শে 1টি।

> d > r₁ + r₂ → 4; বহিঃস্পর্শ → 3; ছেদ → 2; অন্তঃস্পর্শ → 1; ভেতরে → 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বৃত্তের ব্যাসার্ধ 3 ও 3 এবং কেন্দ্রদ্বয়ের দূরত্ব 5। বৃত্তদ্বয়ের মধ্যে সর্বোচ্চ কয়টি সাধারণ স্পর্শক আঁকা যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"2"},{"key":"b","text":"4"},{"key":"c","text":"1"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:HM1.4.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 5) and not exists (select 1 from questions x where x.body = $j$দুটি বৃত্তের ব্যাসার্ধ 3 ও 3 এবং কেন্দ্রদ্বয়ের দূরত্ব 5। বৃত্তদ্বয়ের মধ্যে সর্বোচ্চ কয়টি সাধারণ স্পর্শক আঁকা যাবে?$j$ and x.source_note = 'engine:HM1.4.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$r₁ + r₂ = 6, |r₁ − r₂| = 0, d = 5।
সাধারণ স্পর্শক = 2টি।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** অন্তঃস্পর্শে 1টি।
- **ঘ:** একটি অন্যটির ভেতরে থাকলে 0।

> d > r₁ + r₂ → 4; বহিঃস্পর্শ → 3; ছেদ → 2; অন্তঃস্পর্শ → 1; ভেতরে → 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বৃত্তের ব্যাসার্ধ 4 ও 3 এবং কেন্দ্রদ্বয়ের দূরত্ব 8। বৃত্তদ্বয়ের মধ্যে সর্বোচ্চ কয়টি সাধারণ স্পর্শক আঁকা যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"1"},{"key":"b","text":"0"},{"key":"c","text":"4"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM1.4.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 5) and not exists (select 1 from questions x where x.body = $j$দুটি বৃত্তের ব্যাসার্ধ 4 ও 3 এবং কেন্দ্রদ্বয়ের দূরত্ব 8। বৃত্তদ্বয়ের মধ্যে সর্বোচ্চ কয়টি সাধারণ স্পর্শক আঁকা যাবে?$j$ and x.source_note = 'engine:HM1.4.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$r₁ + r₂ = 7, |r₁ − r₂| = 1, d = 8।
সাধারণ স্পর্শক = 4টি।

অন্যগুলো কেন নয়:
- **ক:** অন্তঃস্পর্শে 1টি।
- **খ:** একটি অন্যটির ভেতরে থাকলে 0।
- **ঘ:** কেন্দ্রের দূরত্ব ও ব্যাসার্ধের যোগফল তুলনা করো।

> d > r₁ + r₂ → 4; বহিঃস্পর্শ → 3; ছেদ → 2; অন্তঃস্পর্শ → 1; ভেতরে → 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বৃত্তের ব্যাসার্ধ 3 ও 3 এবং কেন্দ্রদ্বয়ের দূরত্ব 8। বৃত্তদ্বয়ের মধ্যে সর্বোচ্চ কয়টি সাধারণ স্পর্শক আঁকা যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"4"},{"key":"b","text":"0"},{"key":"c","text":"1"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM1.4.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 5) and not exists (select 1 from questions x where x.body = $j$দুটি বৃত্তের ব্যাসার্ধ 3 ও 3 এবং কেন্দ্রদ্বয়ের দূরত্ব 8। বৃত্তদ্বয়ের মধ্যে সর্বোচ্চ কয়টি সাধারণ স্পর্শক আঁকা যাবে?$j$ and x.source_note = 'engine:HM1.4.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$r₁ + r₂ = 6, |r₁ − r₂| = 0, d = 8।
সাধারণ স্পর্শক = 4টি।

অন্যগুলো কেন নয়:
- **খ:** একটি অন্যটির ভেতরে থাকলে 0।
- **গ:** অন্তঃস্পর্শে 1টি।
- **ঘ:** কেন্দ্রের দূরত্ব ও ব্যাসার্ধের যোগফল তুলনা করো।

> d > r₁ + r₂ → 4; বহিঃস্পর্শ → 3; ছেদ → 2; অন্তঃস্পর্শ → 1; ভেতরে → 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বৃত্তের ব্যাসার্ধ 5 ও 1 এবং কেন্দ্রদ্বয়ের দূরত্ব 5। বৃত্তদ্বয়ের মধ্যে সর্বোচ্চ কয়টি সাধারণ স্পর্শক আঁকা যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"4"},{"key":"b","text":"2"},{"key":"c","text":"1"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:HM1.4.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 5) and not exists (select 1 from questions x where x.body = $j$দুটি বৃত্তের ব্যাসার্ধ 5 ও 1 এবং কেন্দ্রদ্বয়ের দূরত্ব 5। বৃত্তদ্বয়ের মধ্যে সর্বোচ্চ কয়টি সাধারণ স্পর্শক আঁকা যাবে?$j$ and x.source_note = 'engine:HM1.4.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$r₁ + r₂ = 6, |r₁ − r₂| = 4, d = 5।
সাধারণ স্পর্শক = 2টি।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** অন্তঃস্পর্শে 1টি।
- **ঘ:** একটি অন্যটির ভেতরে থাকলে 0।

> d > r₁ + r₂ → 4; বহিঃস্পর্শ → 3; ছেদ → 2; অন্তঃস্পর্শ → 1; ভেতরে → 0।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.4.1.p001', pg_temp.tid('hmath1', 4, 1), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HM1.4.1.p001","topic":1,"level":2,"stems":{"pick_true":["বৃত্তের সমীকরণ সম্পর্কে কোনটি সঠিক?"],"pick_false":["বৃত্তের সমীকরণ সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"বৃত্তের সমীকরণে x² ও y² এর সহগ সমান।","why":"শর্ত।"},{"text":"বৃত্তের সমীকরণে xy পদ থাকে না।","why":"শর্ত।"},{"text":"x² + y² = 0 একটি বিন্দু-বৃত্ত।","why":"ব্যাসার্ধ শূন্য।"},{"text":"মূলবিন্দুগামী বৃত্তে c = 0।","why":"(0,0) বসাও।"}],"false":[{"text":"x² + 2y² = 4 একটি বৃত্ত।","why":"সহগ অসমান — উপবৃত্ত।"},{"text":"বৃত্তের সমীকরণে xy পদ থাকতে পারে।","why":"থাকে না।"},{"text":"y-অক্ষকে স্পর্শ করলে g² = c।","why":"f² = c।"},{"text":"x² + y² + 4 = 0 একটি বাস্তব বৃত্ত।","why":"r² < 0।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃত্তের সমীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বৃত্তের সমীকরণে xy পদ থাকতে পারে।"},{"key":"b","text":"মূলবিন্দুগামী বৃত্তে c = 0।"},{"key":"c","text":"x² + y² = 0 একটি বিন্দু-বৃত্ত।"},{"key":"d","text":"বৃত্তের সমীকরণে xy পদ থাকে না।"}]$j$::jsonb, 'engine:HM1.4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 1) and not exists (select 1 from questions x where x.body = $j$বৃত্তের সমীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.4.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: থাকে না।

অন্যগুলো কেন নয়:
- **খ:** True: (0,0) বসাও।
- **গ:** True: ব্যাসার্ধ শূন্য।
- **ঘ:** True: শর্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃত্তের সমীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বৃত্তের সমীকরণে xy পদ থাকে না।"},{"key":"b","text":"বৃত্তের সমীকরণে x² ও y² এর সহগ সমান।"},{"key":"c","text":"x² + y² = 0 একটি বিন্দু-বৃত্ত।"},{"key":"d","text":"x² + y² + 4 = 0 একটি বাস্তব বৃত্ত।"}]$j$::jsonb, 'engine:HM1.4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 1) and not exists (select 1 from questions x where x.body = $j$বৃত্তের সমীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.4.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: r² < 0।

অন্যগুলো কেন নয়:
- **ক:** True: শর্ত।
- **খ:** True: শর্ত।
- **গ:** True: ব্যাসার্ধ শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃত্তের সমীকরণ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"x² + 2y² = 4 একটি বৃত্ত।"},{"key":"b","text":"x² + y² + 4 = 0 একটি বাস্তব বৃত্ত।"},{"key":"c","text":"মূলবিন্দুগামী বৃত্তে c = 0।"},{"key":"d","text":"বৃত্তের সমীকরণে xy পদ থাকতে পারে।"}]$j$::jsonb, 'engine:HM1.4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 1) and not exists (select 1 from questions x where x.body = $j$বৃত্তের সমীকরণ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.4.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: (0,0) বসাও।

অন্যগুলো কেন নয়:
- **ক:** False: সহগ অসমান — উপবৃত্ত।
- **খ:** False: r² < 0।
- **ঘ:** False: থাকে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃত্তের সমীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বৃত্তের সমীকরণে x² ও y² এর সহগ সমান।"},{"key":"b","text":"বৃত্তের সমীকরণে xy পদ থাকে না।"},{"key":"c","text":"y-অক্ষকে স্পর্শ করলে g² = c।"},{"key":"d","text":"মূলবিন্দুগামী বৃত্তে c = 0।"}]$j$::jsonb, 'engine:HM1.4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 1) and not exists (select 1 from questions x where x.body = $j$বৃত্তের সমীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.4.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: f² = c।

অন্যগুলো কেন নয়:
- **ক:** True: শর্ত।
- **খ:** True: শর্ত।
- **ঘ:** True: (0,0) বসাও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃত্তের সমীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"x² + y² = 0 একটি বিন্দু-বৃত্ত।"},{"key":"b","text":"বৃত্তের সমীকরণে xy পদ থাকে না।"},{"key":"c","text":"y-অক্ষকে স্পর্শ করলে g² = c।"},{"key":"d","text":"বৃত্তের সমীকরণে x² ও y² এর সহগ সমান।"}]$j$::jsonb, 'engine:HM1.4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 1) and not exists (select 1 from questions x where x.body = $j$বৃত্তের সমীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.4.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: f² = c।

অন্যগুলো কেন নয়:
- **ক:** True: ব্যাসার্ধ শূন্য।
- **খ:** True: শর্ত।
- **ঘ:** True: শর্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃত্তের সমীকরণ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"x² + 2y² = 4 একটি বৃত্ত।"},{"key":"b","text":"x² + y² + 4 = 0 একটি বাস্তব বৃত্ত।"},{"key":"c","text":"x² + y² = 0 একটি বিন্দু-বৃত্ত।"},{"key":"d","text":"বৃত্তের সমীকরণে xy পদ থাকতে পারে।"}]$j$::jsonb, 'engine:HM1.4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 1) and not exists (select 1 from questions x where x.body = $j$বৃত্তের সমীকরণ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.4.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: ব্যাসার্ধ শূন্য।

অন্যগুলো কেন নয়:
- **ক:** False: সহগ অসমান — উপবৃত্ত।
- **খ:** False: r² < 0।
- **ঘ:** False: থাকে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃত্তের সমীকরণ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"x² + y² + 4 = 0 একটি বাস্তব বৃত্ত।"},{"key":"b","text":"y-অক্ষকে স্পর্শ করলে g² = c।"},{"key":"c","text":"x² + 2y² = 4 একটি বৃত্ত।"},{"key":"d","text":"বৃত্তের সমীকরণে xy পদ থাকে না।"}]$j$::jsonb, 'engine:HM1.4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 1) and not exists (select 1 from questions x where x.body = $j$বৃত্তের সমীকরণ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.4.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: শর্ত।

অন্যগুলো কেন নয়:
- **ক:** False: r² < 0।
- **খ:** False: f² = c।
- **গ:** False: সহগ অসমান — উপবৃত্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃত্তের সমীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"x² + y² + 4 = 0 একটি বাস্তব বৃত্ত।"},{"key":"b","text":"মূলবিন্দুগামী বৃত্তে c = 0।"},{"key":"c","text":"বৃত্তের সমীকরণে xy পদ থাকে না।"},{"key":"d","text":"x² + y² = 0 একটি বিন্দু-বৃত্ত।"}]$j$::jsonb, 'engine:HM1.4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 1) and not exists (select 1 from questions x where x.body = $j$বৃত্তের সমীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.4.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: r² < 0।

অন্যগুলো কেন নয়:
- **খ:** True: (0,0) বসাও।
- **গ:** True: শর্ত।
- **ঘ:** True: ব্যাসার্ধ শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃত্তের সমীকরণ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"x² + y² = 0 একটি বিন্দু-বৃত্ত।"},{"key":"b","text":"x² + 2y² = 4 একটি বৃত্ত।"},{"key":"c","text":"x² + y² + 4 = 0 একটি বাস্তব বৃত্ত।"},{"key":"d","text":"বৃত্তের সমীকরণে xy পদ থাকতে পারে।"}]$j$::jsonb, 'engine:HM1.4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 1) and not exists (select 1 from questions x where x.body = $j$বৃত্তের সমীকরণ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.4.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: ব্যাসার্ধ শূন্য।

অন্যগুলো কেন নয়:
- **খ:** False: সহগ অসমান — উপবৃত্ত।
- **গ:** False: r² < 0।
- **ঘ:** False: থাকে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃত্তের সমীকরণ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"y-অক্ষকে স্পর্শ করলে g² = c।"},{"key":"b","text":"বৃত্তের সমীকরণে xy পদ থাকে না।"},{"key":"c","text":"x² + 2y² = 4 একটি বৃত্ত।"},{"key":"d","text":"বৃত্তের সমীকরণে xy পদ থাকতে পারে।"}]$j$::jsonb, 'engine:HM1.4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 1) and not exists (select 1 from questions x where x.body = $j$বৃত্তের সমীকরণ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.4.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: শর্ত।

অন্যগুলো কেন নয়:
- **ক:** False: f² = c।
- **গ:** False: সহগ অসমান — উপবৃত্ত।
- **ঘ:** False: থাকে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃত্তের সমীকরণ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বৃত্তের সমীকরণে x² ও y² এর সহগ সমান।"},{"key":"b","text":"x² + y² + 4 = 0 একটি বাস্তব বৃত্ত।"},{"key":"c","text":"y-অক্ষকে স্পর্শ করলে g² = c।"},{"key":"d","text":"x² + 2y² = 4 একটি বৃত্ত।"}]$j$::jsonb, 'engine:HM1.4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 1) and not exists (select 1 from questions x where x.body = $j$বৃত্তের সমীকরণ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.4.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: শর্ত।

অন্যগুলো কেন নয়:
- **খ:** False: r² < 0।
- **গ:** False: f² = c।
- **ঘ:** False: সহগ অসমান — উপবৃত্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃত্তের সমীকরণ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বৃত্তের সমীকরণে xy পদ থাকতে পারে।"},{"key":"b","text":"x² + 2y² = 4 একটি বৃত্ত।"},{"key":"c","text":"x² + y² + 4 = 0 একটি বাস্তব বৃত্ত।"},{"key":"d","text":"বৃত্তের সমীকরণে x² ও y² এর সহগ সমান।"}]$j$::jsonb, 'engine:HM1.4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 1) and not exists (select 1 from questions x where x.body = $j$বৃত্তের সমীকরণ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.4.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: শর্ত।

অন্যগুলো কেন নয়:
- **ক:** False: থাকে না।
- **খ:** False: সহগ অসমান — উপবৃত্ত।
- **গ:** False: r² < 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃত্তের সমীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"মূলবিন্দুগামী বৃত্তে c = 0।"},{"key":"b","text":"বৃত্তের সমীকরণে xy পদ থাকে না।"},{"key":"c","text":"y-অক্ষকে স্পর্শ করলে g² = c।"},{"key":"d","text":"বৃত্তের সমীকরণে x² ও y² এর সহগ সমান।"}]$j$::jsonb, 'engine:HM1.4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 1) and not exists (select 1 from questions x where x.body = $j$বৃত্তের সমীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.4.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: f² = c।

অন্যগুলো কেন নয়:
- **ক:** True: (0,0) বসাও।
- **খ:** True: শর্ত।
- **ঘ:** True: শর্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃত্তের সমীকরণ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"y-অক্ষকে স্পর্শ করলে g² = c।"},{"key":"b","text":"বৃত্তের সমীকরণে xy পদ থাকে না।"},{"key":"c","text":"বৃত্তের সমীকরণে xy পদ থাকতে পারে।"},{"key":"d","text":"x² + y² + 4 = 0 একটি বাস্তব বৃত্ত।"}]$j$::jsonb, 'engine:HM1.4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 1) and not exists (select 1 from questions x where x.body = $j$বৃত্তের সমীকরণ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.4.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: শর্ত।

অন্যগুলো কেন নয়:
- **ক:** False: f² = c।
- **গ:** False: থাকে না।
- **ঘ:** False: r² < 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃত্তের সমীকরণ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"x² + y² + 4 = 0 একটি বাস্তব বৃত্ত।"},{"key":"b","text":"বৃত্তের সমীকরণে xy পদ থাকতে পারে।"},{"key":"c","text":"বৃত্তের সমীকরণে x² ও y² এর সহগ সমান।"},{"key":"d","text":"x² + 2y² = 4 একটি বৃত্ত।"}]$j$::jsonb, 'engine:HM1.4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 1) and not exists (select 1 from questions x where x.body = $j$বৃত্তের সমীকরণ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.4.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: শর্ত।

অন্যগুলো কেন নয়:
- **ক:** False: r² < 0।
- **খ:** False: থাকে না।
- **ঘ:** False: সহগ অসমান — উপবৃত্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃত্তের সমীকরণ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"মূলবিন্দুগামী বৃত্তে c = 0।"},{"key":"b","text":"x² + 2y² = 4 একটি বৃত্ত।"},{"key":"c","text":"x² + y² + 4 = 0 একটি বাস্তব বৃত্ত।"},{"key":"d","text":"বৃত্তের সমীকরণে xy পদ থাকতে পারে।"}]$j$::jsonb, 'engine:HM1.4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 1) and not exists (select 1 from questions x where x.body = $j$বৃত্তের সমীকরণ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.4.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: (0,0) বসাও।

অন্যগুলো কেন নয়:
- **খ:** False: সহগ অসমান — উপবৃত্ত।
- **গ:** False: r² < 0।
- **ঘ:** False: থাকে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃত্তের সমীকরণ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"y-অক্ষকে স্পর্শ করলে g² = c।"},{"key":"b","text":"x² + y² + 4 = 0 একটি বাস্তব বৃত্ত।"},{"key":"c","text":"বৃত্তের সমীকরণে xy পদ থাকতে পারে।"},{"key":"d","text":"মূলবিন্দুগামী বৃত্তে c = 0।"}]$j$::jsonb, 'engine:HM1.4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 1) and not exists (select 1 from questions x where x.body = $j$বৃত্তের সমীকরণ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.4.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: (0,0) বসাও।

অন্যগুলো কেন নয়:
- **ক:** False: f² = c।
- **খ:** False: r² < 0।
- **গ:** False: থাকে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃত্তের সমীকরণ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"x² + y² + 4 = 0 একটি বাস্তব বৃত্ত।"},{"key":"b","text":"বৃত্তের সমীকরণে x² ও y² এর সহগ সমান।"},{"key":"c","text":"y-অক্ষকে স্পর্শ করলে g² = c।"},{"key":"d","text":"x² + 2y² = 4 একটি বৃত্ত।"}]$j$::jsonb, 'engine:HM1.4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 1) and not exists (select 1 from questions x where x.body = $j$বৃত্তের সমীকরণ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.4.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: শর্ত।

অন্যগুলো কেন নয়:
- **ক:** False: r² < 0।
- **গ:** False: f² = c।
- **ঘ:** False: সহগ অসমান — উপবৃত্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃত্তের সমীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বৃত্তের সমীকরণে xy পদ থাকে না।"},{"key":"b","text":"বৃত্তের সমীকরণে xy পদ থাকতে পারে।"},{"key":"c","text":"মূলবিন্দুগামী বৃত্তে c = 0।"},{"key":"d","text":"x² + y² = 0 একটি বিন্দু-বৃত্ত।"}]$j$::jsonb, 'engine:HM1.4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 1) and not exists (select 1 from questions x where x.body = $j$বৃত্তের সমীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.4.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: থাকে না।

অন্যগুলো কেন নয়:
- **ক:** True: শর্ত।
- **গ:** True: (0,0) বসাও।
- **ঘ:** True: ব্যাসার্ধ শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃত্তের সমীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"x² + y² = 0 একটি বিন্দু-বৃত্ত।"},{"key":"b","text":"বৃত্তের সমীকরণে xy পদ থাকে না।"},{"key":"c","text":"x² + y² + 4 = 0 একটি বাস্তব বৃত্ত।"},{"key":"d","text":"মূলবিন্দুগামী বৃত্তে c = 0।"}]$j$::jsonb, 'engine:HM1.4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 1) and not exists (select 1 from questions x where x.body = $j$বৃত্তের সমীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.4.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: r² < 0।

অন্যগুলো কেন নয়:
- **ক:** True: ব্যাসার্ধ শূন্য।
- **খ:** True: শর্ত।
- **ঘ:** True: (0,0) বসাও।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.4.4.q001', pg_temp.tid('hmath1', 4, 4), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"HM1.4.4.q001","topic":4,"level":2,"stems":["বৃত্তের কোনো বিন্দুতে অঙ্কিত অভিলম্ব সর্বদা —"],"options":["কেন্দ্রগামী","x-অক্ষের সমান্তরাল","স্পর্শকের সমান্তরাল","মূলবিন্দুগামী"],"answer":0,"why_wrong":{"1":"সাধারণভাবে নয়।","2":"স্পর্শকের লম্ব।","3":"কেন্দ্র মূলবিন্দুতে থাকলে কেবল।"},"explanation":["ব্যাসার্ধ স্পর্শকের লম্ব, তাই অভিলম্ব কেন্দ্র দিয়ে যায়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃত্তের কোনো বিন্দুতে অঙ্কিত অভিলম্ব সর্বদা —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"কেন্দ্রগামী"},{"key":"b","text":"স্পর্শকের সমান্তরাল"},{"key":"c","text":"x-অক্ষের সমান্তরাল"},{"key":"d","text":"মূলবিন্দুগামী"}]$j$::jsonb, 'engine:HM1.4.4.q001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 4) and not exists (select 1 from questions x where x.body = $j$বৃত্তের কোনো বিন্দুতে অঙ্কিত অভিলম্ব সর্বদা —$j$ and x.source_note = 'engine:HM1.4.4.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ব্যাসার্ধ স্পর্শকের লম্ব, তাই অভিলম্ব কেন্দ্র দিয়ে যায়।

অন্যগুলো কেন নয়:
- **খ:** স্পর্শকের লম্ব।
- **গ:** সাধারণভাবে নয়।
- **ঘ:** কেন্দ্র মূলবিন্দুতে থাকলে কেবল।$j$ from q;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 4, 2); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি বৃত্ত A(1, 2), B(3, −4) ও C(5, −6) বিন্দু তিনটি দিয়ে যায়।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি বৃত্ত A(1, 2), B(3, −4) ও C(5, −6) বিন্দু তিনটি দিয়ে যায়।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 4, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$বৃত্তের সাধারণ সমীকরণ লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$x² + y² + 2gx + 2fy + c = 0, যার কেন্দ্র (−g, −f) ও ব্যাসার্ধ √(g² + f² − c)।$s$::text), null);
  tid := pg_temp.tid('hmath1', 4, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$AB রেখাংশের লম্বদ্বিখণ্ডকের সমীকরণ নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$মধ্যবিন্দু (2, −1), AB এর ঢাল −3, লম্বের ঢাল 1/3: y + 1 = (x − 2)/3 → x − 3y − 5 = 0।$s$::text), null);
  tid := pg_temp.tid('hmath1', 4, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$বৃত্তটির সমীকরণ নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$তিনটি বিন্দু বসিয়ে: 2g + 4f + c = −5, 6g − 8f + c = −25, 10g − 12f + c = −61 → g = −11, f = −2, c = 25। সমীকরণ: x² + y² − 22x − 4y + 25 = 0 (কেন্দ্র (11, 2), r = √(121 + 4 − 25) = 10; কেন্দ্র খ-এর লম্বদ্বিখণ্ডকের উপর ✓)।$s$::text), null);
  tid := pg_temp.tid('hmath1', 4, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$বৃত্তটির কেন্দ্র থেকে x-অক্ষের দূরত্ব ও x-অক্ষে কর্তিত জ্যার দৈর্ঘ্য নির্ণয় করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$কেন্দ্র (11, 2) থেকে x-অক্ষের দূরত্ব 2। y = 0: x² − 22x + 25 = 0 → জ্যা = 2√(121 − 25) = 2√96 = 8√6।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 4, 4); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$$x^2 + y^2 - 4x + 6y - 12 = 0$ একটি বৃত্তের সমীকরণ এবং P(5, 1) একটি বিন্দু।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$$x^2 + y^2 - 4x + 6y - 12 = 0$ একটি বৃত্তের সমীকরণ এবং P(5, 1) একটি বিন্দু।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 4, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$বৃত্তটির কেন্দ্র ও ব্যাসার্ধ নির্ণয় করো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$কেন্দ্র (2, −3), r = √(4 + 9 + 12) = 5।$s$::text), null);
  tid := pg_temp.tid('hmath1', 4, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$দেখাও যে P বিন্দুটি বৃত্তের উপর অবস্থিত।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$25 + 1 − 20 + 6 − 12 = 0 ✓।$s$::text), null);
  tid := pg_temp.tid('hmath1', 4, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$P বিন্দুতে বৃত্তের স্পর্শকের সমীকরণ নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$xx₁ + yy₁ + g(x + x₁) + f(y + y₁) + c = 0: 5x + y − 2(x + 5) + 3(y + 1) − 12 = 0 → 3x + 4y − 19 = 0।$s$::text), null);
  tid := pg_temp.tid('hmath1', 4, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$P বিন্দুতে অভিলম্বের সমীকরণ নির্ণয় করো এবং দেখাও যে এটি কেন্দ্রগামী।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$স্পর্শকের ঢাল −3/4, অভিলম্বের ঢাল 4/3: y − 1 = (4/3)(x − 5) → 4x − 3y − 17 = 0। কেন্দ্র (2, −3): 8 + 9 − 17 = 0 ✓ — কেন্দ্রগামী।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 4, 3); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি বৃত্ত x-অক্ষকে (3, 0) বিন্দুতে স্পর্শ করে এবং y-অক্ষ থেকে 8 একক দৈর্ঘ্যের জ্যা কাটে।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি বৃত্ত x-অক্ষকে (3, 0) বিন্দুতে স্পর্শ করে এবং y-অক্ষ থেকে 8 একক দৈর্ঘ্যের জ্যা কাটে।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 4, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$x-অক্ষকে স্পর্শ করার শর্ত লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$g² = c, অর্থাৎ কেন্দ্রের y-স্থানাঙ্কের পরম মান ব্যাসার্ধের সমান।$s$::text), null);
  tid := pg_temp.tid('hmath1', 4, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$বৃত্তটির কেন্দ্রের x-স্থানাঙ্ক ও ব্যাসার্ধের সম্পর্ক লেখো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$স্পর্শবিন্দু (3, 0) হওয়ায় কেন্দ্র (3, k), ব্যাসার্ধ |k|।$s$::text), null);
  tid := pg_temp.tid('hmath1', 4, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$বৃত্তটির সমীকরণ নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$y-অক্ষে জ্যা = 2√(r² − 9) = 8 → r² = 25 → r = 5, k = ±5। সমীকরণ: (x − 3)² + (y ∓ 5)² = 25 → x² + y² − 6x ∓ 10y + 9 = 0।$s$::text), null);
  tid := pg_temp.tid('hmath1', 4, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$দুটি সম্ভাব্য বৃত্তের কেন্দ্রদ্বয়ের দূরত্ব নির্ণয় করে এদের পারস্পরিক অবস্থান বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$কেন্দ্র (3, 5) ও (3, −5), দূরত্ব 10 = r₁ + r₂ — বৃত্তদ্বয় পরস্পরকে বহিঃস্থভাবে (3, 0) বিন্দুতে স্পর্শ করে।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 4, 5); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$দুটি বৃত্ত C₁: $x^2 + y^2 = 16$ এবং C₂: $x^2 + y^2 - 12x + 20 = 0$।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$দুটি বৃত্ত C₁: $x^2 + y^2 = 16$ এবং C₂: $x^2 + y^2 - 12x + 20 = 0$।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 4, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$C₂ এর কেন্দ্র ও ব্যাসার্ধ নির্ণয় করো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$কেন্দ্র (6, 0), r = √(36 − 20) = 4।$s$::text), null);
  tid := pg_temp.tid('hmath1', 4, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$বৃত্তদ্বয়ের পারস্পরিক অবস্থান নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$কেন্দ্রদ্বয়ের দূরত্ব 6; r₁ + r₂ = 8 > 6 > |r₁ − r₂| = 0 → বৃত্তদ্বয় পরস্পরকে দুটি বিন্দুতে ছেদ করে।$s$::text), null);
  tid := pg_temp.tid('hmath1', 4, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$সাধারণ জ্যার সমীকরণ ও দৈর্ঘ্য নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$C₁ − C₂: 12x − 36 = 0 → x = 3; x = 3 এ y² = 7 → জ্যা = 2√7।$s$::text), null);
  tid := pg_temp.tid('hmath1', 4, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$(8, 0) বিন্দু থেকে উভয় বৃত্তে স্পর্শকের দৈর্ঘ্য নির্ণয় করো এবং কোন বিন্দু থেকে উভয় বৃত্তে সমান দৈর্ঘ্যের স্পর্শক আঁকা যায় বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$C₁: √(64 − 16) = √48 = 4√3; C₂: √(64 − 96 + 20) = √(−12) — বিন্দুটি C₂ এর ভেতরে, স্পর্শক আঁকা যায় না। সমান স্পর্শক: মূলাক্ষ x = 3 এর উপরের যেকোনো বিন্দু (বৃত্তের বাইরে থাকলে)।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 4, 1); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি বৃত্তের একটি ব্যাসের প্রান্তবিন্দু A(−2, 3) ও B(4, −5)।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি বৃত্তের একটি ব্যাসের প্রান্তবিন্দু A(−2, 3) ও B(4, −5)।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 4, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$বৃত্তের কেন্দ্র নির্ণয় করো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$AB এর মধ্যবিন্দু (1, −1)।$s$::text), null);
  tid := pg_temp.tid('hmath1', 4, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$বৃত্তের ব্যাসার্ধ নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$AB = √(36 + 64) = 10, তাই r = 5।$s$::text), null);
  tid := pg_temp.tid('hmath1', 4, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$ব্যাস আকারে বৃত্তের সমীকরণ নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$(x + 2)(x − 4) + (y − 3)(y + 5) = 0 → x² + y² − 2x + 2y − 23 = 0।$s$::text), null);
  tid := pg_temp.tid('hmath1', 4, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$দেখাও যে (−2, −5) বিন্দু বৃত্তের উপর আছে এবং এখান থেকে A ও B এর দিকে টানা রেখাংশদ্বয় পরস্পর লম্ব।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$4 + 25 + 4 − 10 − 23 = 0 ✓। PA এর ঢাল = 8/0 (উল্লম্ব, x = −2), PB এর ঢাল = 0/6 = 0 (অনুভূমিক) — পরস্পর লম্ব; অর্ধবৃত্তস্থ কোণ সমকোণ।$s$::text), null);
end $do$;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.5.2.t001', pg_temp.tid('hmath1', 5, 2), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HM1.5.2.t001","topic":2,"level":1,"vars":{"n":{"set":[5,6,7,8]},"r":{"set":[2,3]}},"variants":[{"stems":["$^{n}P_{r}$ এর মান কত, যখন n = {n} ও r = {r}?"],"answer":"fact(n)/fact(n-r)","format":"int","positive":true,"distractors":[{"expr":"fact(n)/(fact(r)*fact(n-r))","why":"এটা সমাবেশ।"},{"expr":"n^r","why":"এটা পুনরাবৃত্তিসহ।"},{"expr":"fact(n)/fact(r)","why":"nPr = n!/(n − r)!।"}],"solution":["nPr = n!/(n − r)! = {n}!/{=n-r}!।","= {=fact(n)/fact(n-r)}।"]}],"concept":["বিন্যাসে ক্রম গুরুত্বপূর্ণ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$^{n}P_{r}$ এর মান কত, যখন n = 6 ও r = 2?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"36"},{"key":"b","text":"15"},{"key":"c","text":"360"},{"key":"d","text":"30"}]$j$::jsonb, 'engine:HM1.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 2) and not exists (select 1 from questions x where x.body = $j$$^{n}P_{r}$ এর মান কত, যখন n = 6 ও r = 2?$j$ and x.source_note = 'engine:HM1.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$nPr = n!/(n − r)! = 6!/4!।
= 30।

অন্যগুলো কেন নয়:
- **ক:** এটা পুনরাবৃত্তিসহ।
- **খ:** এটা সমাবেশ।
- **গ:** nPr = n!/(n − r)!।

> বিন্যাসে ক্রম গুরুত্বপূর্ণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$^{n}P_{r}$ এর মান কত, যখন n = 5 ও r = 2?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"25"},{"key":"b","text":"20"},{"key":"c","text":"60"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:HM1.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 2) and not exists (select 1 from questions x where x.body = $j$$^{n}P_{r}$ এর মান কত, যখন n = 5 ও r = 2?$j$ and x.source_note = 'engine:HM1.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$nPr = n!/(n − r)! = 5!/3!।
= 20।

অন্যগুলো কেন নয়:
- **ক:** এটা পুনরাবৃত্তিসহ।
- **গ:** nPr = n!/(n − r)!।
- **ঘ:** এটা সমাবেশ।

> বিন্যাসে ক্রম গুরুত্বপূর্ণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$^{n}P_{r}$ এর মান কত, যখন n = 8 ও r = 2?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"112"},{"key":"b","text":"56"},{"key":"c","text":"64"},{"key":"d","text":"28"}]$j$::jsonb, 'engine:HM1.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 2) and not exists (select 1 from questions x where x.body = $j$$^{n}P_{r}$ এর মান কত, যখন n = 8 ও r = 2?$j$ and x.source_note = 'engine:HM1.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$nPr = n!/(n − r)! = 8!/6!।
= 56।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** এটা পুনরাবৃত্তিসহ।
- **ঘ:** এটা সমাবেশ।

> বিন্যাসে ক্রম গুরুত্বপূর্ণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$^{n}P_{r}$ এর মান কত, যখন n = 6 ও r = 2?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"15"},{"key":"b","text":"360"},{"key":"c","text":"36"},{"key":"d","text":"30"}]$j$::jsonb, 'engine:HM1.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 2) and not exists (select 1 from questions x where x.body = $j$$^{n}P_{r}$ এর মান কত, যখন n = 6 ও r = 2?$j$ and x.source_note = 'engine:HM1.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$nPr = n!/(n − r)! = 6!/4!।
= 30।

অন্যগুলো কেন নয়:
- **ক:** এটা সমাবেশ।
- **খ:** nPr = n!/(n − r)!।
- **গ:** এটা পুনরাবৃত্তিসহ।

> বিন্যাসে ক্রম গুরুত্বপূর্ণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$^{n}P_{r}$ এর মান কত, যখন n = 5 ও r = 3?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"20"},{"key":"b","text":"10"},{"key":"c","text":"60"},{"key":"d","text":"125"}]$j$::jsonb, 'engine:HM1.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 2) and not exists (select 1 from questions x where x.body = $j$$^{n}P_{r}$ এর মান কত, যখন n = 5 ও r = 3?$j$ and x.source_note = 'engine:HM1.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$nPr = n!/(n − r)! = 5!/2!।
= 60।

অন্যগুলো কেন নয়:
- **ক:** nPr = n!/(n − r)!।
- **খ:** এটা সমাবেশ।
- **ঘ:** এটা পুনরাবৃত্তিসহ।

> বিন্যাসে ক্রম গুরুত্বপূর্ণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$^{n}P_{r}$ এর মান কত, যখন n = 5 ও r = 2?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"10"},{"key":"b","text":"60"},{"key":"c","text":"20"},{"key":"d","text":"25"}]$j$::jsonb, 'engine:HM1.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 2) and not exists (select 1 from questions x where x.body = $j$$^{n}P_{r}$ এর মান কত, যখন n = 5 ও r = 2?$j$ and x.source_note = 'engine:HM1.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$nPr = n!/(n − r)! = 5!/3!।
= 20।

অন্যগুলো কেন নয়:
- **ক:** এটা সমাবেশ।
- **খ:** nPr = n!/(n − r)!।
- **ঘ:** এটা পুনরাবৃত্তিসহ।

> বিন্যাসে ক্রম গুরুত্বপূর্ণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$^{n}P_{r}$ এর মান কত, যখন n = 6 ও r = 2?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"15"},{"key":"b","text":"30"},{"key":"c","text":"36"},{"key":"d","text":"360"}]$j$::jsonb, 'engine:HM1.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 2) and not exists (select 1 from questions x where x.body = $j$$^{n}P_{r}$ এর মান কত, যখন n = 6 ও r = 2?$j$ and x.source_note = 'engine:HM1.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$nPr = n!/(n − r)! = 6!/4!।
= 30।

অন্যগুলো কেন নয়:
- **ক:** এটা সমাবেশ।
- **গ:** এটা পুনরাবৃত্তিসহ।
- **ঘ:** nPr = n!/(n − r)!।

> বিন্যাসে ক্রম গুরুত্বপূর্ণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$^{n}P_{r}$ এর মান কত, যখন n = 6 ও r = 3?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"20"},{"key":"b","text":"120"},{"key":"c","text":"216"},{"key":"d","text":"240"}]$j$::jsonb, 'engine:HM1.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 2) and not exists (select 1 from questions x where x.body = $j$$^{n}P_{r}$ এর মান কত, যখন n = 6 ও r = 3?$j$ and x.source_note = 'engine:HM1.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$nPr = n!/(n − r)! = 6!/3!।
= 120।

অন্যগুলো কেন নয়:
- **ক:** এটা সমাবেশ।
- **গ:** এটা পুনরাবৃত্তিসহ।
- **ঘ:** A common slip value — recheck each step.

> বিন্যাসে ক্রম গুরুত্বপূর্ণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$^{n}P_{r}$ এর মান কত, যখন n = 5 ও r = 3?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"10"},{"key":"b","text":"20"},{"key":"c","text":"60"},{"key":"d","text":"125"}]$j$::jsonb, 'engine:HM1.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 2) and not exists (select 1 from questions x where x.body = $j$$^{n}P_{r}$ এর মান কত, যখন n = 5 ও r = 3?$j$ and x.source_note = 'engine:HM1.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$nPr = n!/(n − r)! = 5!/2!।
= 60।

অন্যগুলো কেন নয়:
- **ক:** এটা সমাবেশ।
- **খ:** nPr = n!/(n − r)!।
- **ঘ:** এটা পুনরাবৃত্তিসহ।

> বিন্যাসে ক্রম গুরুত্বপূর্ণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$^{n}P_{r}$ এর মান কত, যখন n = 8 ও r = 3?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"512"},{"key":"b","text":"336"},{"key":"c","text":"6720"},{"key":"d","text":"56"}]$j$::jsonb, 'engine:HM1.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 2) and not exists (select 1 from questions x where x.body = $j$$^{n}P_{r}$ এর মান কত, যখন n = 8 ও r = 3?$j$ and x.source_note = 'engine:HM1.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$nPr = n!/(n − r)! = 8!/5!।
= 336।

অন্যগুলো কেন নয়:
- **ক:** এটা পুনরাবৃত্তিসহ।
- **গ:** nPr = n!/(n − r)!।
- **ঘ:** এটা সমাবেশ।

> বিন্যাসে ক্রম গুরুত্বপূর্ণ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.5.4.t001', pg_temp.tid('hmath1', 5, 4), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HM1.5.4.t001","topic":4,"level":1,"vars":{"n":{"set":[6,7,8,9,10]},"r":{"set":[2,3,4]}},"variants":[{"stems":["{n} জন খেলোয়াড় থেকে {r} জনের একটি দল কত ভাবে বাছাই করা যায়?"],"answer":"fact(n)/(fact(r)*fact(n-r))","format":"int","positive":true,"distractors":[{"expr":"fact(n)/fact(n-r)","why":"দলে ক্রম গুরুত্বহীন — সমাবেশ।"},{"expr":"n*r","why":"সূত্র nCr।"},{"expr":"fact(n)/fact(r)","why":"nCr = n!/(r!(n − r)!)।"}],"solution":["nCr = {n}!/({r}! × {=n-r}!)।","= {=fact(n)/(fact(r)*fact(n-r))}।"]}],"concept":["বাছাই = সমাবেশ, সাজানো = বিন্যাস।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 জন খেলোয়াড় থেকে 2 জনের একটি দল কত ভাবে বাছাই করা যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"15"},{"key":"b","text":"30"},{"key":"c","text":"12"},{"key":"d","text":"360"}]$j$::jsonb, 'engine:HM1.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$6 জন খেলোয়াড় থেকে 2 জনের একটি দল কত ভাবে বাছাই করা যায়?$j$ and x.source_note = 'engine:HM1.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$nCr = 6!/(2! × 4!)।
= 15।

অন্যগুলো কেন নয়:
- **খ:** দলে ক্রম গুরুত্বহীন — সমাবেশ।
- **গ:** সূত্র nCr।
- **ঘ:** nCr = n!/(r!(n − r)!)।

> বাছাই = সমাবেশ, সাজানো = বিন্যাস।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$9 জন খেলোয়াড় থেকে 2 জনের একটি দল কত ভাবে বাছাই করা যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"72"},{"key":"b","text":"37"},{"key":"c","text":"18"},{"key":"d","text":"36"}]$j$::jsonb, 'engine:HM1.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$9 জন খেলোয়াড় থেকে 2 জনের একটি দল কত ভাবে বাছাই করা যায়?$j$ and x.source_note = 'engine:HM1.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$nCr = 9!/(2! × 7!)।
= 36।

অন্যগুলো কেন নয়:
- **ক:** দলে ক্রম গুরুত্বহীন — সমাবেশ।
- **খ:** A common slip value — recheck each step.
- **গ:** সূত্র nCr।

> বাছাই = সমাবেশ, সাজানো = বিন্যাস।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$9 জন খেলোয়াড় থেকে 4 জনের একটি দল কত ভাবে বাছাই করা যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"126"},{"key":"b","text":"36"},{"key":"c","text":"252"},{"key":"d","text":"3024"}]$j$::jsonb, 'engine:HM1.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$9 জন খেলোয়াড় থেকে 4 জনের একটি দল কত ভাবে বাছাই করা যায়?$j$ and x.source_note = 'engine:HM1.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$nCr = 9!/(4! × 5!)।
= 126।

অন্যগুলো কেন নয়:
- **খ:** সূত্র nCr।
- **গ:** A common slip value — recheck each step.
- **ঘ:** দলে ক্রম গুরুত্বহীন — সমাবেশ।

> বাছাই = সমাবেশ, সাজানো = বিন্যাস।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$7 জন খেলোয়াড় থেকে 2 জনের একটি দল কত ভাবে বাছাই করা যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"42"},{"key":"b","text":"14"},{"key":"c","text":"2520"},{"key":"d","text":"21"}]$j$::jsonb, 'engine:HM1.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$7 জন খেলোয়াড় থেকে 2 জনের একটি দল কত ভাবে বাছাই করা যায়?$j$ and x.source_note = 'engine:HM1.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$nCr = 7!/(2! × 5!)।
= 21।

অন্যগুলো কেন নয়:
- **ক:** দলে ক্রম গুরুত্বহীন — সমাবেশ।
- **খ:** সূত্র nCr।
- **গ:** nCr = n!/(r!(n − r)!)।

> বাছাই = সমাবেশ, সাজানো = বিন্যাস।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$7 জন খেলোয়াড় থেকে 3 জনের একটি দল কত ভাবে বাছাই করা যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"210"},{"key":"b","text":"21"},{"key":"c","text":"35"},{"key":"d","text":"840"}]$j$::jsonb, 'engine:HM1.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$7 জন খেলোয়াড় থেকে 3 জনের একটি দল কত ভাবে বাছাই করা যায়?$j$ and x.source_note = 'engine:HM1.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$nCr = 7!/(3! × 4!)।
= 35।

অন্যগুলো কেন নয়:
- **ক:** দলে ক্রম গুরুত্বহীন — সমাবেশ।
- **খ:** সূত্র nCr।
- **ঘ:** nCr = n!/(r!(n − r)!)।

> বাছাই = সমাবেশ, সাজানো = বিন্যাস।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 জন খেলোয়াড় থেকে 4 জনের একটি দল কত ভাবে বাছাই করা যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"210"},{"key":"b","text":"5040"},{"key":"c","text":"420"},{"key":"d","text":"40"}]$j$::jsonb, 'engine:HM1.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$10 জন খেলোয়াড় থেকে 4 জনের একটি দল কত ভাবে বাছাই করা যায়?$j$ and x.source_note = 'engine:HM1.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$nCr = 10!/(4! × 6!)।
= 210।

অন্যগুলো কেন নয়:
- **খ:** দলে ক্রম গুরুত্বহীন — সমাবেশ।
- **গ:** A common slip value — recheck each step.
- **ঘ:** সূত্র nCr।

> বাছাই = সমাবেশ, সাজানো = বিন্যাস।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$8 জন খেলোয়াড় থেকে 2 জনের একটি দল কত ভাবে বাছাই করা যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"14"},{"key":"b","text":"28"},{"key":"c","text":"56"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:HM1.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$8 জন খেলোয়াড় থেকে 2 জনের একটি দল কত ভাবে বাছাই করা যায়?$j$ and x.source_note = 'engine:HM1.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$nCr = 8!/(2! × 6!)।
= 28।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** দলে ক্রম গুরুত্বহীন — সমাবেশ।
- **ঘ:** সূত্র nCr।

> বাছাই = সমাবেশ, সাজানো = বিন্যাস।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 জন খেলোয়াড় থেকে 3 জনের একটি দল কত ভাবে বাছাই করা যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"120"},{"key":"b","text":"40"},{"key":"c","text":"18"},{"key":"d","text":"20"}]$j$::jsonb, 'engine:HM1.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$6 জন খেলোয়াড় থেকে 3 জনের একটি দল কত ভাবে বাছাই করা যায়?$j$ and x.source_note = 'engine:HM1.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$nCr = 6!/(3! × 3!)।
= 20।

অন্যগুলো কেন নয়:
- **ক:** দলে ক্রম গুরুত্বহীন — সমাবেশ।
- **খ:** A common slip value — recheck each step.
- **গ:** সূত্র nCr।

> বাছাই = সমাবেশ, সাজানো = বিন্যাস।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$7 জন খেলোয়াড় থেকে 4 জনের একটি দল কত ভাবে বাছাই করা যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"210"},{"key":"b","text":"28"},{"key":"c","text":"840"},{"key":"d","text":"35"}]$j$::jsonb, 'engine:HM1.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$7 জন খেলোয়াড় থেকে 4 জনের একটি দল কত ভাবে বাছাই করা যায়?$j$ and x.source_note = 'engine:HM1.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$nCr = 7!/(4! × 3!)।
= 35।

অন্যগুলো কেন নয়:
- **ক:** nCr = n!/(r!(n − r)!)।
- **খ:** সূত্র nCr।
- **গ:** দলে ক্রম গুরুত্বহীন — সমাবেশ।

> বাছাই = সমাবেশ, সাজানো = বিন্যাস।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 জন খেলোয়াড় থেকে 3 জনের একটি দল কত ভাবে বাছাই করা যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"120"},{"key":"b","text":"20"},{"key":"c","text":"40"},{"key":"d","text":"18"}]$j$::jsonb, 'engine:HM1.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$6 জন খেলোয়াড় থেকে 3 জনের একটি দল কত ভাবে বাছাই করা যায়?$j$ and x.source_note = 'engine:HM1.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$nCr = 6!/(3! × 3!)।
= 20।

অন্যগুলো কেন নয়:
- **ক:** দলে ক্রম গুরুত্বহীন — সমাবেশ।
- **গ:** A common slip value — recheck each step.
- **ঘ:** সূত্র nCr।

> বাছাই = সমাবেশ, সাজানো = বিন্যাস।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.5.3.t001', pg_temp.tid('hmath1', 5, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.5.3.t001","topic":3,"level":2,"vars":{"z":{"set":[1]}},"contexts":[{"w":"ENGINEERING","n":39916800,"a":"277200","b":"39916800","c":"554400","d":"138600"},{"w":"MATHEMATICS","n":0,"a":"4989600","b":"39916800","c":"9979200","d":"2494800"},{"w":"BANGLADESH","n":0,"a":"1814400","b":"3628800","c":"907200","d":"453600"},{"w":"STATISTICS","n":0,"a":"50400","b":"3628800","c":"100800","d":"25200"}],"variants":[{"stems":["'{w}' শব্দের সবগুলো অক্ষর একত্রে নিয়ে কত প্রকারে সাজানো যায়?"],"answer_text":"{a}","distractors":[{"text":"{b}","why":"পুনরাবৃত্ত অক্ষরের ফ্যাক্টরিয়াল দিয়ে ভাগ করো।"},{"text":"{c}","why":"সব পুনরাবৃত্তি হিসাব করো।"},{"text":"{d}","why":"আবার গুনে দেখো।"}],"solution":["মোট অক্ষর n!, প্রতিটি পুনরাবৃত্ত অক্ষরের জন্য তার সংখ্যার ফ্যাক্টরিয়াল দিয়ে ভাগ।","= {a}।"]}],"concept":["n টি জিনিসের p টি এক রকম, q টি আরেক রকম হলে বিন্যাস = n!/(p! q!)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$'ENGINEERING' শব্দের সবগুলো অক্ষর একত্রে নিয়ে কত প্রকারে সাজানো যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"277200"},{"key":"b","text":"554400"},{"key":"c","text":"138600"},{"key":"d","text":"39916800"}]$j$::jsonb, 'engine:HM1.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$'ENGINEERING' শব্দের সবগুলো অক্ষর একত্রে নিয়ে কত প্রকারে সাজানো যায়?$j$ and x.source_note = 'engine:HM1.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$মোট অক্ষর n!, প্রতিটি পুনরাবৃত্ত অক্ষরের জন্য তার সংখ্যার ফ্যাক্টরিয়াল দিয়ে ভাগ।
= 277200।

অন্যগুলো কেন নয়:
- **খ:** সব পুনরাবৃত্তি হিসাব করো।
- **গ:** আবার গুনে দেখো।
- **ঘ:** পুনরাবৃত্ত অক্ষরের ফ্যাক্টরিয়াল দিয়ে ভাগ করো।

> n টি জিনিসের p টি এক রকম, q টি আরেক রকম হলে বিন্যাস = n!/(p! q!)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$'BANGLADESH' শব্দের সবগুলো অক্ষর একত্রে নিয়ে কত প্রকারে সাজানো যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3628800"},{"key":"b","text":"1814400"},{"key":"c","text":"907200"},{"key":"d","text":"453600"}]$j$::jsonb, 'engine:HM1.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$'BANGLADESH' শব্দের সবগুলো অক্ষর একত্রে নিয়ে কত প্রকারে সাজানো যায়?$j$ and x.source_note = 'engine:HM1.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$মোট অক্ষর n!, প্রতিটি পুনরাবৃত্ত অক্ষরের জন্য তার সংখ্যার ফ্যাক্টরিয়াল দিয়ে ভাগ।
= 1814400।

অন্যগুলো কেন নয়:
- **ক:** পুনরাবৃত্ত অক্ষরের ফ্যাক্টরিয়াল দিয়ে ভাগ করো।
- **গ:** সব পুনরাবৃত্তি হিসাব করো।
- **ঘ:** আবার গুনে দেখো।

> n টি জিনিসের p টি এক রকম, q টি আরেক রকম হলে বিন্যাস = n!/(p! q!)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$'BANGLADESH' শব্দের সবগুলো অক্ষর একত্রে নিয়ে কত প্রকারে সাজানো যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3628800"},{"key":"b","text":"907200"},{"key":"c","text":"1814400"},{"key":"d","text":"453600"}]$j$::jsonb, 'engine:HM1.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$'BANGLADESH' শব্দের সবগুলো অক্ষর একত্রে নিয়ে কত প্রকারে সাজানো যায়?$j$ and x.source_note = 'engine:HM1.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$মোট অক্ষর n!, প্রতিটি পুনরাবৃত্ত অক্ষরের জন্য তার সংখ্যার ফ্যাক্টরিয়াল দিয়ে ভাগ।
= 1814400।

অন্যগুলো কেন নয়:
- **ক:** পুনরাবৃত্ত অক্ষরের ফ্যাক্টরিয়াল দিয়ে ভাগ করো।
- **খ:** সব পুনরাবৃত্তি হিসাব করো।
- **ঘ:** আবার গুনে দেখো।

> n টি জিনিসের p টি এক রকম, q টি আরেক রকম হলে বিন্যাস = n!/(p! q!)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$'MATHEMATICS' শব্দের সবগুলো অক্ষর একত্রে নিয়ে কত প্রকারে সাজানো যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2494800"},{"key":"b","text":"4989600"},{"key":"c","text":"9979200"},{"key":"d","text":"39916800"}]$j$::jsonb, 'engine:HM1.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$'MATHEMATICS' শব্দের সবগুলো অক্ষর একত্রে নিয়ে কত প্রকারে সাজানো যায়?$j$ and x.source_note = 'engine:HM1.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$মোট অক্ষর n!, প্রতিটি পুনরাবৃত্ত অক্ষরের জন্য তার সংখ্যার ফ্যাক্টরিয়াল দিয়ে ভাগ।
= 4989600।

অন্যগুলো কেন নয়:
- **ক:** আবার গুনে দেখো।
- **গ:** সব পুনরাবৃত্তি হিসাব করো।
- **ঘ:** পুনরাবৃত্ত অক্ষরের ফ্যাক্টরিয়াল দিয়ে ভাগ করো।

> n টি জিনিসের p টি এক রকম, q টি আরেক রকম হলে বিন্যাস = n!/(p! q!)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$'STATISTICS' শব্দের সবগুলো অক্ষর একত্রে নিয়ে কত প্রকারে সাজানো যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3628800"},{"key":"b","text":"25200"},{"key":"c","text":"100800"},{"key":"d","text":"50400"}]$j$::jsonb, 'engine:HM1.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$'STATISTICS' শব্দের সবগুলো অক্ষর একত্রে নিয়ে কত প্রকারে সাজানো যায়?$j$ and x.source_note = 'engine:HM1.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$মোট অক্ষর n!, প্রতিটি পুনরাবৃত্ত অক্ষরের জন্য তার সংখ্যার ফ্যাক্টরিয়াল দিয়ে ভাগ।
= 50400।

অন্যগুলো কেন নয়:
- **ক:** পুনরাবৃত্ত অক্ষরের ফ্যাক্টরিয়াল দিয়ে ভাগ করো।
- **খ:** আবার গুনে দেখো।
- **গ:** সব পুনরাবৃত্তি হিসাব করো।

> n টি জিনিসের p টি এক রকম, q টি আরেক রকম হলে বিন্যাস = n!/(p! q!)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$'STATISTICS' শব্দের সবগুলো অক্ষর একত্রে নিয়ে কত প্রকারে সাজানো যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100800"},{"key":"b","text":"50400"},{"key":"c","text":"3628800"},{"key":"d","text":"25200"}]$j$::jsonb, 'engine:HM1.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$'STATISTICS' শব্দের সবগুলো অক্ষর একত্রে নিয়ে কত প্রকারে সাজানো যায়?$j$ and x.source_note = 'engine:HM1.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$মোট অক্ষর n!, প্রতিটি পুনরাবৃত্ত অক্ষরের জন্য তার সংখ্যার ফ্যাক্টরিয়াল দিয়ে ভাগ।
= 50400।

অন্যগুলো কেন নয়:
- **ক:** সব পুনরাবৃত্তি হিসাব করো।
- **গ:** পুনরাবৃত্ত অক্ষরের ফ্যাক্টরিয়াল দিয়ে ভাগ করো।
- **ঘ:** আবার গুনে দেখো।

> n টি জিনিসের p টি এক রকম, q টি আরেক রকম হলে বিন্যাস = n!/(p! q!)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$'ENGINEERING' শব্দের সবগুলো অক্ষর একত্রে নিয়ে কত প্রকারে সাজানো যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"138600"},{"key":"b","text":"39916800"},{"key":"c","text":"277200"},{"key":"d","text":"554400"}]$j$::jsonb, 'engine:HM1.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$'ENGINEERING' শব্দের সবগুলো অক্ষর একত্রে নিয়ে কত প্রকারে সাজানো যায়?$j$ and x.source_note = 'engine:HM1.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$মোট অক্ষর n!, প্রতিটি পুনরাবৃত্ত অক্ষরের জন্য তার সংখ্যার ফ্যাক্টরিয়াল দিয়ে ভাগ।
= 277200।

অন্যগুলো কেন নয়:
- **ক:** আবার গুনে দেখো।
- **খ:** পুনরাবৃত্ত অক্ষরের ফ্যাক্টরিয়াল দিয়ে ভাগ করো।
- **ঘ:** সব পুনরাবৃত্তি হিসাব করো।

> n টি জিনিসের p টি এক রকম, q টি আরেক রকম হলে বিন্যাস = n!/(p! q!)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$'MATHEMATICS' শব্দের সবগুলো অক্ষর একত্রে নিয়ে কত প্রকারে সাজানো যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9979200"},{"key":"b","text":"39916800"},{"key":"c","text":"2494800"},{"key":"d","text":"4989600"}]$j$::jsonb, 'engine:HM1.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$'MATHEMATICS' শব্দের সবগুলো অক্ষর একত্রে নিয়ে কত প্রকারে সাজানো যায়?$j$ and x.source_note = 'engine:HM1.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$মোট অক্ষর n!, প্রতিটি পুনরাবৃত্ত অক্ষরের জন্য তার সংখ্যার ফ্যাক্টরিয়াল দিয়ে ভাগ।
= 4989600।

অন্যগুলো কেন নয়:
- **ক:** সব পুনরাবৃত্তি হিসাব করো।
- **খ:** পুনরাবৃত্ত অক্ষরের ফ্যাক্টরিয়াল দিয়ে ভাগ করো।
- **গ:** আবার গুনে দেখো।

> n টি জিনিসের p টি এক রকম, q টি আরেক রকম হলে বিন্যাস = n!/(p! q!)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$'MATHEMATICS' শব্দের সবগুলো অক্ষর একত্রে নিয়ে কত প্রকারে সাজানো যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9979200"},{"key":"b","text":"4989600"},{"key":"c","text":"39916800"},{"key":"d","text":"2494800"}]$j$::jsonb, 'engine:HM1.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$'MATHEMATICS' শব্দের সবগুলো অক্ষর একত্রে নিয়ে কত প্রকারে সাজানো যায়?$j$ and x.source_note = 'engine:HM1.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$মোট অক্ষর n!, প্রতিটি পুনরাবৃত্ত অক্ষরের জন্য তার সংখ্যার ফ্যাক্টরিয়াল দিয়ে ভাগ।
= 4989600।

অন্যগুলো কেন নয়:
- **ক:** সব পুনরাবৃত্তি হিসাব করো।
- **গ:** পুনরাবৃত্ত অক্ষরের ফ্যাক্টরিয়াল দিয়ে ভাগ করো।
- **ঘ:** আবার গুনে দেখো।

> n টি জিনিসের p টি এক রকম, q টি আরেক রকম হলে বিন্যাস = n!/(p! q!)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$'MATHEMATICS' শব্দের সবগুলো অক্ষর একত্রে নিয়ে কত প্রকারে সাজানো যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9979200"},{"key":"b","text":"2494800"},{"key":"c","text":"39916800"},{"key":"d","text":"4989600"}]$j$::jsonb, 'engine:HM1.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$'MATHEMATICS' শব্দের সবগুলো অক্ষর একত্রে নিয়ে কত প্রকারে সাজানো যায়?$j$ and x.source_note = 'engine:HM1.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$মোট অক্ষর n!, প্রতিটি পুনরাবৃত্ত অক্ষরের জন্য তার সংখ্যার ফ্যাক্টরিয়াল দিয়ে ভাগ।
= 4989600।

অন্যগুলো কেন নয়:
- **ক:** সব পুনরাবৃত্তি হিসাব করো।
- **খ:** আবার গুনে দেখো।
- **গ:** পুনরাবৃত্ত অক্ষরের ফ্যাক্টরিয়াল দিয়ে ভাগ করো।

> n টি জিনিসের p টি এক রকম, q টি আরেক রকম হলে বিন্যাস = n!/(p! q!)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.5.3.t002', pg_temp.tid('hmath1', 5, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.5.3.t002","topic":3,"level":2,"vars":{"n":{"set":[5,6,7,8]}},"variants":[{"stems":["{n} জন লোক একটি গোল টেবিলের চারদিকে কত প্রকারে বসতে পারে?"],"answer":"fact(n-1)","format":"int","positive":true,"distractors":[{"expr":"fact(n)","why":"বৃত্তাকার বিন্যাসে (n − 1)!।"},{"expr":"fact(n-1)/2","why":"মালা বা হারের ক্ষেত্রে ÷ 2।"},{"expr":"fact(n-2)","why":"(n − 1)!।"}],"solution":["বৃত্তাকার বিন্যাস = (n − 1)! = {=n-1}!।","= {=fact(n-1)}।"]}],"concept":["মালা গাঁথার ক্ষেত্রে (উল্টানো যায়) (n − 1)!/2।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 জন লোক একটি গোল টেবিলের চারদিকে কত প্রকারে বসতে পারে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"24"},{"key":"b","text":"6"},{"key":"c","text":"12"},{"key":"d","text":"120"}]$j$::jsonb, 'engine:HM1.5.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$5 জন লোক একটি গোল টেবিলের চারদিকে কত প্রকারে বসতে পারে?$j$ and x.source_note = 'engine:HM1.5.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$বৃত্তাকার বিন্যাস = (n − 1)! = 4!।
= 24।

অন্যগুলো কেন নয়:
- **খ:** (n − 1)!।
- **গ:** মালা বা হারের ক্ষেত্রে ÷ 2।
- **ঘ:** বৃত্তাকার বিন্যাসে (n − 1)!।

> মালা গাঁথার ক্ষেত্রে (উল্টানো যায়) (n − 1)!/2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$8 জন লোক একটি গোল টেবিলের চারদিকে কত প্রকারে বসতে পারে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"720"},{"key":"b","text":"5041"},{"key":"c","text":"5040"},{"key":"d","text":"2520"}]$j$::jsonb, 'engine:HM1.5.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$8 জন লোক একটি গোল টেবিলের চারদিকে কত প্রকারে বসতে পারে?$j$ and x.source_note = 'engine:HM1.5.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$বৃত্তাকার বিন্যাস = (n − 1)! = 7!।
= 5040।

অন্যগুলো কেন নয়:
- **ক:** (n − 1)!।
- **খ:** A common slip value — recheck each step.
- **ঘ:** মালা বা হারের ক্ষেত্রে ÷ 2।

> মালা গাঁথার ক্ষেত্রে (উল্টানো যায়) (n − 1)!/2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 জন লোক একটি গোল টেবিলের চারদিকে কত প্রকারে বসতে পারে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"120"},{"key":"b","text":"6"},{"key":"c","text":"24"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:HM1.5.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$5 জন লোক একটি গোল টেবিলের চারদিকে কত প্রকারে বসতে পারে?$j$ and x.source_note = 'engine:HM1.5.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$বৃত্তাকার বিন্যাস = (n − 1)! = 4!।
= 24।

অন্যগুলো কেন নয়:
- **ক:** বৃত্তাকার বিন্যাসে (n − 1)!।
- **খ:** (n − 1)!।
- **ঘ:** মালা বা হারের ক্ষেত্রে ÷ 2।

> মালা গাঁথার ক্ষেত্রে (উল্টানো যায়) (n − 1)!/2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 জন লোক একটি গোল টেবিলের চারদিকে কত প্রকারে বসতে পারে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12"},{"key":"b","text":"24"},{"key":"c","text":"6"},{"key":"d","text":"120"}]$j$::jsonb, 'engine:HM1.5.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$5 জন লোক একটি গোল টেবিলের চারদিকে কত প্রকারে বসতে পারে?$j$ and x.source_note = 'engine:HM1.5.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$বৃত্তাকার বিন্যাস = (n − 1)! = 4!।
= 24।

অন্যগুলো কেন নয়:
- **ক:** মালা বা হারের ক্ষেত্রে ÷ 2।
- **গ:** (n − 1)!।
- **ঘ:** বৃত্তাকার বিন্যাসে (n − 1)!।

> মালা গাঁথার ক্ষেত্রে (উল্টানো যায়) (n − 1)!/2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$8 জন লোক একটি গোল টেবিলের চারদিকে কত প্রকারে বসতে পারে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5041"},{"key":"b","text":"2520"},{"key":"c","text":"5040"},{"key":"d","text":"720"}]$j$::jsonb, 'engine:HM1.5.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$8 জন লোক একটি গোল টেবিলের চারদিকে কত প্রকারে বসতে পারে?$j$ and x.source_note = 'engine:HM1.5.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$বৃত্তাকার বিন্যাস = (n − 1)! = 7!।
= 5040।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** মালা বা হারের ক্ষেত্রে ÷ 2।
- **ঘ:** (n − 1)!।

> মালা গাঁথার ক্ষেত্রে (উল্টানো যায়) (n − 1)!/2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 জন লোক একটি গোল টেবিলের চারদিকে কত প্রকারে বসতে পারে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"120"},{"key":"b","text":"24"},{"key":"c","text":"6"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:HM1.5.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$5 জন লোক একটি গোল টেবিলের চারদিকে কত প্রকারে বসতে পারে?$j$ and x.source_note = 'engine:HM1.5.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$বৃত্তাকার বিন্যাস = (n − 1)! = 4!।
= 24।

অন্যগুলো কেন নয়:
- **ক:** বৃত্তাকার বিন্যাসে (n − 1)!।
- **গ:** (n − 1)!।
- **ঘ:** মালা বা হারের ক্ষেত্রে ÷ 2।

> মালা গাঁথার ক্ষেত্রে (উল্টানো যায়) (n − 1)!/2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$7 জন লোক একটি গোল টেবিলের চারদিকে কত প্রকারে বসতে পারে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"120"},{"key":"b","text":"360"},{"key":"c","text":"5040"},{"key":"d","text":"720"}]$j$::jsonb, 'engine:HM1.5.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$7 জন লোক একটি গোল টেবিলের চারদিকে কত প্রকারে বসতে পারে?$j$ and x.source_note = 'engine:HM1.5.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$বৃত্তাকার বিন্যাস = (n − 1)! = 6!।
= 720।

অন্যগুলো কেন নয়:
- **ক:** (n − 1)!।
- **খ:** মালা বা হারের ক্ষেত্রে ÷ 2।
- **গ:** বৃত্তাকার বিন্যাসে (n − 1)!।

> মালা গাঁথার ক্ষেত্রে (উল্টানো যায়) (n − 1)!/2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 জন লোক একটি গোল টেবিলের চারদিকে কত প্রকারে বসতে পারে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"720"},{"key":"b","text":"120"},{"key":"c","text":"24"},{"key":"d","text":"60"}]$j$::jsonb, 'engine:HM1.5.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$6 জন লোক একটি গোল টেবিলের চারদিকে কত প্রকারে বসতে পারে?$j$ and x.source_note = 'engine:HM1.5.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$বৃত্তাকার বিন্যাস = (n − 1)! = 5!।
= 120।

অন্যগুলো কেন নয়:
- **ক:** বৃত্তাকার বিন্যাসে (n − 1)!।
- **গ:** (n − 1)!।
- **ঘ:** মালা বা হারের ক্ষেত্রে ÷ 2।

> মালা গাঁথার ক্ষেত্রে (উল্টানো যায়) (n − 1)!/2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$7 জন লোক একটি গোল টেবিলের চারদিকে কত প্রকারে বসতে পারে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"720"},{"key":"b","text":"5040"},{"key":"c","text":"360"},{"key":"d","text":"120"}]$j$::jsonb, 'engine:HM1.5.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$7 জন লোক একটি গোল টেবিলের চারদিকে কত প্রকারে বসতে পারে?$j$ and x.source_note = 'engine:HM1.5.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$বৃত্তাকার বিন্যাস = (n − 1)! = 6!।
= 720।

অন্যগুলো কেন নয়:
- **খ:** বৃত্তাকার বিন্যাসে (n − 1)!।
- **গ:** মালা বা হারের ক্ষেত্রে ÷ 2।
- **ঘ:** (n − 1)!।

> মালা গাঁথার ক্ষেত্রে (উল্টানো যায়) (n − 1)!/2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$8 জন লোক একটি গোল টেবিলের চারদিকে কত প্রকারে বসতে পারে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5041"},{"key":"b","text":"5040"},{"key":"c","text":"720"},{"key":"d","text":"2520"}]$j$::jsonb, 'engine:HM1.5.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$8 জন লোক একটি গোল টেবিলের চারদিকে কত প্রকারে বসতে পারে?$j$ and x.source_note = 'engine:HM1.5.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$বৃত্তাকার বিন্যাস = (n − 1)! = 7!।
= 5040।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** (n − 1)!।
- **ঘ:** মালা বা হারের ক্ষেত্রে ÷ 2।

> মালা গাঁথার ক্ষেত্রে (উল্টানো যায়) (n − 1)!/2।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.5.3.t003', pg_temp.tid('hmath1', 5, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.5.3.t003","topic":3,"level":2,"vars":{"n":{"set":[5,6,7]}},"variants":[{"stems":["{n} জন ছাত্রকে এক সারিতে বসানো হবে যাতে নির্দিষ্ট 2 জন সবসময় পাশাপাশি থাকে। কত প্রকারে সম্ভব?"],"answer":"2*fact(n-1)","format":"int","positive":true,"distractors":[{"expr":"fact(n-1)","why":"দুজন নিজেরা 2! ভাবে বসে।"},{"expr":"fact(n)-2*fact(n-1)","why":"এটা পাশাপাশি না থাকার উপায়।"},{"expr":"2*fact(n)","why":"দুজনকে এক ধরো: (n − 1)!।"}],"solution":["দুজনকে একক ধরে মোট {=n-1} টি একক: {=n-1}!।","দুজন নিজেদের মধ্যে 2!: মোট = 2 × {=fact(n-1)} = {=2*fact(n-1)}।"]}],"concept":["একসাথে থাকা: গুচ্ছকে এক ধরো; কখনো একসাথে না থাকা = মোট − একসাথে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 জন ছাত্রকে এক সারিতে বসানো হবে যাতে নির্দিষ্ট 2 জন সবসময় পাশাপাশি থাকে। কত প্রকারে সম্ভব?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"24"},{"key":"b","text":"72"},{"key":"c","text":"48"},{"key":"d","text":"240"}]$j$::jsonb, 'engine:HM1.5.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$5 জন ছাত্রকে এক সারিতে বসানো হবে যাতে নির্দিষ্ট 2 জন সবসময় পাশাপাশি থাকে। কত প্রকারে সম্ভব?$j$ and x.source_note = 'engine:HM1.5.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$দুজনকে একক ধরে মোট 4 টি একক: 4!।
দুজন নিজেদের মধ্যে 2!: মোট = 2 × 24 = 48।

অন্যগুলো কেন নয়:
- **ক:** দুজন নিজেরা 2! ভাবে বসে।
- **খ:** এটা পাশাপাশি না থাকার উপায়।
- **ঘ:** দুজনকে এক ধরো: (n − 1)!।

> একসাথে থাকা: গুচ্ছকে এক ধরো; কখনো একসাথে না থাকা = মোট − একসাথে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 জন ছাত্রকে এক সারিতে বসানো হবে যাতে নির্দিষ্ট 2 জন সবসময় পাশাপাশি থাকে। কত প্রকারে সম্ভব?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"240"},{"key":"b","text":"480"},{"key":"c","text":"120"},{"key":"d","text":"1440"}]$j$::jsonb, 'engine:HM1.5.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$6 জন ছাত্রকে এক সারিতে বসানো হবে যাতে নির্দিষ্ট 2 জন সবসময় পাশাপাশি থাকে। কত প্রকারে সম্ভব?$j$ and x.source_note = 'engine:HM1.5.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$দুজনকে একক ধরে মোট 5 টি একক: 5!।
দুজন নিজেদের মধ্যে 2!: মোট = 2 × 120 = 240।

অন্যগুলো কেন নয়:
- **খ:** এটা পাশাপাশি না থাকার উপায়।
- **গ:** দুজন নিজেরা 2! ভাবে বসে।
- **ঘ:** দুজনকে এক ধরো: (n − 1)!।

> একসাথে থাকা: গুচ্ছকে এক ধরো; কখনো একসাথে না থাকা = মোট − একসাথে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$7 জন ছাত্রকে এক সারিতে বসানো হবে যাতে নির্দিষ্ট 2 জন সবসময় পাশাপাশি থাকে। কত প্রকারে সম্ভব?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2880"},{"key":"b","text":"1440"},{"key":"c","text":"720"},{"key":"d","text":"3600"}]$j$::jsonb, 'engine:HM1.5.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$7 জন ছাত্রকে এক সারিতে বসানো হবে যাতে নির্দিষ্ট 2 জন সবসময় পাশাপাশি থাকে। কত প্রকারে সম্ভব?$j$ and x.source_note = 'engine:HM1.5.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$দুজনকে একক ধরে মোট 6 টি একক: 6!।
দুজন নিজেদের মধ্যে 2!: মোট = 2 × 720 = 1440।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** দুজন নিজেরা 2! ভাবে বসে।
- **ঘ:** এটা পাশাপাশি না থাকার উপায়।

> একসাথে থাকা: গুচ্ছকে এক ধরো; কখনো একসাথে না থাকা = মোট − একসাথে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$7 জন ছাত্রকে এক সারিতে বসানো হবে যাতে নির্দিষ্ট 2 জন সবসময় পাশাপাশি থাকে। কত প্রকারে সম্ভব?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3600"},{"key":"b","text":"720"},{"key":"c","text":"2880"},{"key":"d","text":"1440"}]$j$::jsonb, 'engine:HM1.5.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$7 জন ছাত্রকে এক সারিতে বসানো হবে যাতে নির্দিষ্ট 2 জন সবসময় পাশাপাশি থাকে। কত প্রকারে সম্ভব?$j$ and x.source_note = 'engine:HM1.5.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$দুজনকে একক ধরে মোট 6 টি একক: 6!।
দুজন নিজেদের মধ্যে 2!: মোট = 2 × 720 = 1440।

অন্যগুলো কেন নয়:
- **ক:** এটা পাশাপাশি না থাকার উপায়।
- **খ:** দুজন নিজেরা 2! ভাবে বসে।
- **গ:** A common slip value — recheck each step.

> একসাথে থাকা: গুচ্ছকে এক ধরো; কখনো একসাথে না থাকা = মোট − একসাথে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 জন ছাত্রকে এক সারিতে বসানো হবে যাতে নির্দিষ্ট 2 জন সবসময় পাশাপাশি থাকে। কত প্রকারে সম্ভব?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"120"},{"key":"b","text":"480"},{"key":"c","text":"1440"},{"key":"d","text":"240"}]$j$::jsonb, 'engine:HM1.5.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$6 জন ছাত্রকে এক সারিতে বসানো হবে যাতে নির্দিষ্ট 2 জন সবসময় পাশাপাশি থাকে। কত প্রকারে সম্ভব?$j$ and x.source_note = 'engine:HM1.5.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$দুজনকে একক ধরে মোট 5 টি একক: 5!।
দুজন নিজেদের মধ্যে 2!: মোট = 2 × 120 = 240।

অন্যগুলো কেন নয়:
- **ক:** দুজন নিজেরা 2! ভাবে বসে।
- **খ:** এটা পাশাপাশি না থাকার উপায়।
- **গ:** দুজনকে এক ধরো: (n − 1)!।

> একসাথে থাকা: গুচ্ছকে এক ধরো; কখনো একসাথে না থাকা = মোট − একসাথে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 জন ছাত্রকে এক সারিতে বসানো হবে যাতে নির্দিষ্ট 2 জন সবসময় পাশাপাশি থাকে। কত প্রকারে সম্ভব?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"480"},{"key":"b","text":"120"},{"key":"c","text":"240"},{"key":"d","text":"1440"}]$j$::jsonb, 'engine:HM1.5.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$6 জন ছাত্রকে এক সারিতে বসানো হবে যাতে নির্দিষ্ট 2 জন সবসময় পাশাপাশি থাকে। কত প্রকারে সম্ভব?$j$ and x.source_note = 'engine:HM1.5.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$দুজনকে একক ধরে মোট 5 টি একক: 5!।
দুজন নিজেদের মধ্যে 2!: মোট = 2 × 120 = 240।

অন্যগুলো কেন নয়:
- **ক:** এটা পাশাপাশি না থাকার উপায়।
- **খ:** দুজন নিজেরা 2! ভাবে বসে।
- **ঘ:** দুজনকে এক ধরো: (n − 1)!।

> একসাথে থাকা: গুচ্ছকে এক ধরো; কখনো একসাথে না থাকা = মোট − একসাথে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 জন ছাত্রকে এক সারিতে বসানো হবে যাতে নির্দিষ্ট 2 জন সবসময় পাশাপাশি থাকে। কত প্রকারে সম্ভব?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"120"},{"key":"b","text":"480"},{"key":"c","text":"240"},{"key":"d","text":"1440"}]$j$::jsonb, 'engine:HM1.5.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$6 জন ছাত্রকে এক সারিতে বসানো হবে যাতে নির্দিষ্ট 2 জন সবসময় পাশাপাশি থাকে। কত প্রকারে সম্ভব?$j$ and x.source_note = 'engine:HM1.5.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$দুজনকে একক ধরে মোট 5 টি একক: 5!।
দুজন নিজেদের মধ্যে 2!: মোট = 2 × 120 = 240।

অন্যগুলো কেন নয়:
- **ক:** দুজন নিজেরা 2! ভাবে বসে।
- **খ:** এটা পাশাপাশি না থাকার উপায়।
- **ঘ:** দুজনকে এক ধরো: (n − 1)!।

> একসাথে থাকা: গুচ্ছকে এক ধরো; কখনো একসাথে না থাকা = মোট − একসাথে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 জন ছাত্রকে এক সারিতে বসানো হবে যাতে নির্দিষ্ট 2 জন সবসময় পাশাপাশি থাকে। কত প্রকারে সম্ভব?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"72"},{"key":"b","text":"240"},{"key":"c","text":"24"},{"key":"d","text":"48"}]$j$::jsonb, 'engine:HM1.5.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$5 জন ছাত্রকে এক সারিতে বসানো হবে যাতে নির্দিষ্ট 2 জন সবসময় পাশাপাশি থাকে। কত প্রকারে সম্ভব?$j$ and x.source_note = 'engine:HM1.5.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$দুজনকে একক ধরে মোট 4 টি একক: 4!।
দুজন নিজেদের মধ্যে 2!: মোট = 2 × 24 = 48।

অন্যগুলো কেন নয়:
- **ক:** এটা পাশাপাশি না থাকার উপায়।
- **খ:** দুজনকে এক ধরো: (n − 1)!।
- **গ:** দুজন নিজেরা 2! ভাবে বসে।

> একসাথে থাকা: গুচ্ছকে এক ধরো; কখনো একসাথে না থাকা = মোট − একসাথে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$7 জন ছাত্রকে এক সারিতে বসানো হবে যাতে নির্দিষ্ট 2 জন সবসময় পাশাপাশি থাকে। কত প্রকারে সম্ভব?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2880"},{"key":"b","text":"1440"},{"key":"c","text":"3600"},{"key":"d","text":"720"}]$j$::jsonb, 'engine:HM1.5.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$7 জন ছাত্রকে এক সারিতে বসানো হবে যাতে নির্দিষ্ট 2 জন সবসময় পাশাপাশি থাকে। কত প্রকারে সম্ভব?$j$ and x.source_note = 'engine:HM1.5.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$দুজনকে একক ধরে মোট 6 টি একক: 6!।
দুজন নিজেদের মধ্যে 2!: মোট = 2 × 720 = 1440।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** এটা পাশাপাশি না থাকার উপায়।
- **ঘ:** দুজন নিজেরা 2! ভাবে বসে।

> একসাথে থাকা: গুচ্ছকে এক ধরো; কখনো একসাথে না থাকা = মোট − একসাথে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 জন ছাত্রকে এক সারিতে বসানো হবে যাতে নির্দিষ্ট 2 জন সবসময় পাশাপাশি থাকে। কত প্রকারে সম্ভব?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"72"},{"key":"b","text":"24"},{"key":"c","text":"48"},{"key":"d","text":"240"}]$j$::jsonb, 'engine:HM1.5.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$5 জন ছাত্রকে এক সারিতে বসানো হবে যাতে নির্দিষ্ট 2 জন সবসময় পাশাপাশি থাকে। কত প্রকারে সম্ভব?$j$ and x.source_note = 'engine:HM1.5.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$দুজনকে একক ধরে মোট 4 টি একক: 4!।
দুজন নিজেদের মধ্যে 2!: মোট = 2 × 24 = 48।

অন্যগুলো কেন নয়:
- **ক:** এটা পাশাপাশি না থাকার উপায়।
- **খ:** দুজন নিজেরা 2! ভাবে বসে।
- **ঘ:** দুজনকে এক ধরো: (n − 1)!।

> একসাথে থাকা: গুচ্ছকে এক ধরো; কখনো একসাথে না থাকা = মোট − একসাথে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.5.4.t002', pg_temp.tid('hmath1', 5, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.5.4.t002","topic":4,"level":2,"vars":{"m":{"set":[5,6,7]},"w":{"set":[4,5]},"a":{"set":[2,3]},"b":{"set":[2]}},"variants":[{"stems":["{m} জন পুরুষ ও {w} জন মহিলা থেকে {a} জন পুরুষ ও {b} জন মহিলা নিয়ে কত প্রকারে কমিটি গঠন করা যায়?"],"answer":"fact(m)/(fact(a)*fact(m-a))*fact(w)/(fact(b)*fact(w-b))","format":"int","positive":true,"distractors":[{"expr":"fact(m)/(fact(a)*fact(m-a))+fact(w)/(fact(b)*fact(w-b))","why":"উভয় ঘটনা একসাথে — গুণ।"},{"expr":"fact(m+w)/(fact(a+b)*fact(m+w-a-b))","why":"লিঙ্গভিত্তিক শর্ত মানা হয়নি।"},{"expr":"fact(m)/fact(m-a)*fact(w)/fact(w-b)","why":"কমিটিতে ক্রম নেই।"}],"solution":["{m}C{a} × {w}C{b}।","= {=fact(m)/(fact(a)*fact(m-a))} × {=fact(w)/(fact(b)*fact(w-b))} = {=fact(m)/(fact(a)*fact(m-a))*fact(w)/(fact(b)*fact(w-b))}।"]}],"concept":["গণনার গুণন নীতি: পরপর কাজ হলে গুণ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 জন পুরুষ ও 4 জন মহিলা থেকে 3 জন পুরুষ ও 2 জন মহিলা নিয়ে কত প্রকারে কমিটি গঠন করা যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"26"},{"key":"b","text":"1440"},{"key":"c","text":"120"},{"key":"d","text":"252"}]$j$::jsonb, 'engine:HM1.5.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$6 জন পুরুষ ও 4 জন মহিলা থেকে 3 জন পুরুষ ও 2 জন মহিলা নিয়ে কত প্রকারে কমিটি গঠন করা যায়?$j$ and x.source_note = 'engine:HM1.5.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$6C3 × 4C2।
= 20 × 6 = 120।

অন্যগুলো কেন নয়:
- **ক:** উভয় ঘটনা একসাথে — গুণ।
- **খ:** কমিটিতে ক্রম নেই।
- **ঘ:** লিঙ্গভিত্তিক শর্ত মানা হয়নি।

> গণনার গুণন নীতি: পরপর কাজ হলে গুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 জন পুরুষ ও 4 জন মহিলা থেকে 3 জন পুরুষ ও 2 জন মহিলা নিয়ে কত প্রকারে কমিটি গঠন করা যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1440"},{"key":"b","text":"252"},{"key":"c","text":"26"},{"key":"d","text":"120"}]$j$::jsonb, 'engine:HM1.5.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$6 জন পুরুষ ও 4 জন মহিলা থেকে 3 জন পুরুষ ও 2 জন মহিলা নিয়ে কত প্রকারে কমিটি গঠন করা যায়?$j$ and x.source_note = 'engine:HM1.5.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$6C3 × 4C2।
= 20 × 6 = 120।

অন্যগুলো কেন নয়:
- **ক:** কমিটিতে ক্রম নেই।
- **খ:** লিঙ্গভিত্তিক শর্ত মানা হয়নি।
- **গ:** উভয় ঘটনা একসাথে — গুণ।

> গণনার গুণন নীতি: পরপর কাজ হলে গুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 জন পুরুষ ও 5 জন মহিলা থেকে 2 জন পুরুষ ও 2 জন মহিলা নিয়ে কত প্রকারে কমিটি গঠন করা যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100"},{"key":"b","text":"210"},{"key":"c","text":"400"},{"key":"d","text":"20"}]$j$::jsonb, 'engine:HM1.5.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$5 জন পুরুষ ও 5 জন মহিলা থেকে 2 জন পুরুষ ও 2 জন মহিলা নিয়ে কত প্রকারে কমিটি গঠন করা যায়?$j$ and x.source_note = 'engine:HM1.5.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$5C2 × 5C2।
= 10 × 10 = 100।

অন্যগুলো কেন নয়:
- **খ:** লিঙ্গভিত্তিক শর্ত মানা হয়নি।
- **গ:** কমিটিতে ক্রম নেই।
- **ঘ:** উভয় ঘটনা একসাথে — গুণ।

> গণনার গুণন নীতি: পরপর কাজ হলে গুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 জন পুরুষ ও 5 জন মহিলা থেকে 3 জন পুরুষ ও 2 জন মহিলা নিয়ে কত প্রকারে কমিটি গঠন করা যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"200"},{"key":"b","text":"462"},{"key":"c","text":"2400"},{"key":"d","text":"30"}]$j$::jsonb, 'engine:HM1.5.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$6 জন পুরুষ ও 5 জন মহিলা থেকে 3 জন পুরুষ ও 2 জন মহিলা নিয়ে কত প্রকারে কমিটি গঠন করা যায়?$j$ and x.source_note = 'engine:HM1.5.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$6C3 × 5C2।
= 20 × 10 = 200।

অন্যগুলো কেন নয়:
- **খ:** লিঙ্গভিত্তিক শর্ত মানা হয়নি।
- **গ:** কমিটিতে ক্রম নেই।
- **ঘ:** উভয় ঘটনা একসাথে — গুণ।

> গণনার গুণন নীতি: পরপর কাজ হলে গুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 জন পুরুষ ও 5 জন মহিলা থেকে 2 জন পুরুষ ও 2 জন মহিলা নিয়ে কত প্রকারে কমিটি গঠন করা যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"210"},{"key":"b","text":"20"},{"key":"c","text":"100"},{"key":"d","text":"400"}]$j$::jsonb, 'engine:HM1.5.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$5 জন পুরুষ ও 5 জন মহিলা থেকে 2 জন পুরুষ ও 2 জন মহিলা নিয়ে কত প্রকারে কমিটি গঠন করা যায়?$j$ and x.source_note = 'engine:HM1.5.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$5C2 × 5C2।
= 10 × 10 = 100।

অন্যগুলো কেন নয়:
- **ক:** লিঙ্গভিত্তিক শর্ত মানা হয়নি।
- **খ:** উভয় ঘটনা একসাথে — গুণ।
- **ঘ:** কমিটিতে ক্রম নেই।

> গণনার গুণন নীতি: পরপর কাজ হলে গুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$7 জন পুরুষ ও 5 জন মহিলা থেকে 3 জন পুরুষ ও 2 জন মহিলা নিয়ে কত প্রকারে কমিটি গঠন করা যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"350"},{"key":"b","text":"792"},{"key":"c","text":"45"},{"key":"d","text":"4200"}]$j$::jsonb, 'engine:HM1.5.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$7 জন পুরুষ ও 5 জন মহিলা থেকে 3 জন পুরুষ ও 2 জন মহিলা নিয়ে কত প্রকারে কমিটি গঠন করা যায়?$j$ and x.source_note = 'engine:HM1.5.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$7C3 × 5C2।
= 35 × 10 = 350।

অন্যগুলো কেন নয়:
- **খ:** লিঙ্গভিত্তিক শর্ত মানা হয়নি।
- **গ:** উভয় ঘটনা একসাথে — গুণ।
- **ঘ:** কমিটিতে ক্রম নেই।

> গণনার গুণন নীতি: পরপর কাজ হলে গুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$7 জন পুরুষ ও 5 জন মহিলা থেকে 3 জন পুরুষ ও 2 জন মহিলা নিয়ে কত প্রকারে কমিটি গঠন করা যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"792"},{"key":"b","text":"45"},{"key":"c","text":"4200"},{"key":"d","text":"350"}]$j$::jsonb, 'engine:HM1.5.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$7 জন পুরুষ ও 5 জন মহিলা থেকে 3 জন পুরুষ ও 2 জন মহিলা নিয়ে কত প্রকারে কমিটি গঠন করা যায়?$j$ and x.source_note = 'engine:HM1.5.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$7C3 × 5C2।
= 35 × 10 = 350।

অন্যগুলো কেন নয়:
- **ক:** লিঙ্গভিত্তিক শর্ত মানা হয়নি।
- **খ:** উভয় ঘটনা একসাথে — গুণ।
- **গ:** কমিটিতে ক্রম নেই।

> গণনার গুণন নীতি: পরপর কাজ হলে গুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$7 জন পুরুষ ও 4 জন মহিলা থেকে 3 জন পুরুষ ও 2 জন মহিলা নিয়ে কত প্রকারে কমিটি গঠন করা যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"41"},{"key":"b","text":"462"},{"key":"c","text":"2520"},{"key":"d","text":"210"}]$j$::jsonb, 'engine:HM1.5.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$7 জন পুরুষ ও 4 জন মহিলা থেকে 3 জন পুরুষ ও 2 জন মহিলা নিয়ে কত প্রকারে কমিটি গঠন করা যায়?$j$ and x.source_note = 'engine:HM1.5.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$7C3 × 4C2।
= 35 × 6 = 210।

অন্যগুলো কেন নয়:
- **ক:** উভয় ঘটনা একসাথে — গুণ।
- **খ:** লিঙ্গভিত্তিক শর্ত মানা হয়নি।
- **গ:** কমিটিতে ক্রম নেই।

> গণনার গুণন নীতি: পরপর কাজ হলে গুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 জন পুরুষ ও 5 জন মহিলা থেকে 2 জন পুরুষ ও 2 জন মহিলা নিয়ে কত প্রকারে কমিটি গঠন করা যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"330"},{"key":"b","text":"150"},{"key":"c","text":"25"},{"key":"d","text":"600"}]$j$::jsonb, 'engine:HM1.5.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$6 জন পুরুষ ও 5 জন মহিলা থেকে 2 জন পুরুষ ও 2 জন মহিলা নিয়ে কত প্রকারে কমিটি গঠন করা যায়?$j$ and x.source_note = 'engine:HM1.5.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$6C2 × 5C2।
= 15 × 10 = 150।

অন্যগুলো কেন নয়:
- **ক:** লিঙ্গভিত্তিক শর্ত মানা হয়নি।
- **গ:** উভয় ঘটনা একসাথে — গুণ।
- **ঘ:** কমিটিতে ক্রম নেই।

> গণনার গুণন নীতি: পরপর কাজ হলে গুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 জন পুরুষ ও 5 জন মহিলা থেকে 2 জন পুরুষ ও 2 জন মহিলা নিয়ে কত প্রকারে কমিটি গঠন করা যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"25"},{"key":"b","text":"600"},{"key":"c","text":"150"},{"key":"d","text":"330"}]$j$::jsonb, 'engine:HM1.5.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$6 জন পুরুষ ও 5 জন মহিলা থেকে 2 জন পুরুষ ও 2 জন মহিলা নিয়ে কত প্রকারে কমিটি গঠন করা যায়?$j$ and x.source_note = 'engine:HM1.5.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$6C2 × 5C2।
= 15 × 10 = 150।

অন্যগুলো কেন নয়:
- **ক:** উভয় ঘটনা একসাথে — গুণ।
- **খ:** কমিটিতে ক্রম নেই।
- **ঘ:** লিঙ্গভিত্তিক শর্ত মানা হয়নি।

> গণনার গুণন নীতি: পরপর কাজ হলে গুণ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.5.4.t003', pg_temp.tid('hmath1', 5, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.5.4.t003","topic":4,"level":2,"vars":{"n":{"set":[5,6,7,8,10]}},"variants":[{"stems":["একটি {n} বাহুবিশিষ্ট বহুভুজের কর্ণের সংখ্যা কত?"],"answer":"n*(n-3)/2","format":"int","positive":true,"distractors":[{"expr":"n*(n-1)/2","why":"এতে বাহুগুলোও আছে; n বাদ দাও।"},{"expr":"n*(n-3)","why":"প্রতিটি কর্ণ দুবার গোনা হয়েছে।"},{"expr":"n*(n-2)/2","why":"সূত্র n(n − 3)/2।"}],"solution":["মোট রেখা = nC2 = {=n*(n-1)/2}।","কর্ণ = {=n*(n-1)/2} − {n} = {=n*(n-3)/2}।"]}],"concept":["n টি বিন্দু থেকে ত্রিভুজ: nC3 (সমরেখ না থাকলে)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি 8 বাহুবিশিষ্ট বহুভুজের কর্ণের সংখ্যা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"28"},{"key":"b","text":"40"},{"key":"c","text":"20"},{"key":"d","text":"24"}]$j$::jsonb, 'engine:HM1.5.4.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$একটি 8 বাহুবিশিষ্ট বহুভুজের কর্ণের সংখ্যা কত?$j$ and x.source_note = 'engine:HM1.5.4.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$মোট রেখা = nC2 = 28।
কর্ণ = 28 − 8 = 20।

অন্যগুলো কেন নয়:
- **ক:** এতে বাহুগুলোও আছে; n বাদ দাও।
- **খ:** প্রতিটি কর্ণ দুবার গোনা হয়েছে।
- **ঘ:** সূত্র n(n − 3)/2।

> n টি বিন্দু থেকে ত্রিভুজ: nC3 (সমরেখ না থাকলে)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি 5 বাহুবিশিষ্ট বহুভুজের কর্ণের সংখ্যা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"6"},{"key":"c","text":"5"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:HM1.5.4.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$একটি 5 বাহুবিশিষ্ট বহুভুজের কর্ণের সংখ্যা কত?$j$ and x.source_note = 'engine:HM1.5.4.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$মোট রেখা = nC2 = 10।
কর্ণ = 10 − 5 = 5।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **ঘ:** এতে বাহুগুলোও আছে; n বাদ দাও।

> n টি বিন্দু থেকে ত্রিভুজ: nC3 (সমরেখ না থাকলে)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি 8 বাহুবিশিষ্ট বহুভুজের কর্ণের সংখ্যা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"28"},{"key":"b","text":"40"},{"key":"c","text":"24"},{"key":"d","text":"20"}]$j$::jsonb, 'engine:HM1.5.4.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$একটি 8 বাহুবিশিষ্ট বহুভুজের কর্ণের সংখ্যা কত?$j$ and x.source_note = 'engine:HM1.5.4.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$মোট রেখা = nC2 = 28।
কর্ণ = 28 − 8 = 20।

অন্যগুলো কেন নয়:
- **ক:** এতে বাহুগুলোও আছে; n বাদ দাও।
- **খ:** প্রতিটি কর্ণ দুবার গোনা হয়েছে।
- **গ:** সূত্র n(n − 3)/2।

> n টি বিন্দু থেকে ত্রিভুজ: nC3 (সমরেখ না থাকলে)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি 8 বাহুবিশিষ্ট বহুভুজের কর্ণের সংখ্যা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20"},{"key":"b","text":"28"},{"key":"c","text":"40"},{"key":"d","text":"24"}]$j$::jsonb, 'engine:HM1.5.4.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$একটি 8 বাহুবিশিষ্ট বহুভুজের কর্ণের সংখ্যা কত?$j$ and x.source_note = 'engine:HM1.5.4.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$মোট রেখা = nC2 = 28।
কর্ণ = 28 − 8 = 20।

অন্যগুলো কেন নয়:
- **খ:** এতে বাহুগুলোও আছে; n বাদ দাও।
- **গ:** প্রতিটি কর্ণ দুবার গোনা হয়েছে।
- **ঘ:** সূত্র n(n − 3)/2।

> n টি বিন্দু থেকে ত্রিভুজ: nC3 (সমরেখ না থাকলে)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি 6 বাহুবিশিষ্ট বহুভুজের কর্ণের সংখ্যা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9"},{"key":"b","text":"18"},{"key":"c","text":"12"},{"key":"d","text":"15"}]$j$::jsonb, 'engine:HM1.5.4.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$একটি 6 বাহুবিশিষ্ট বহুভুজের কর্ণের সংখ্যা কত?$j$ and x.source_note = 'engine:HM1.5.4.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$মোট রেখা = nC2 = 15।
কর্ণ = 15 − 6 = 9।

অন্যগুলো কেন নয়:
- **খ:** প্রতিটি কর্ণ দুবার গোনা হয়েছে।
- **গ:** সূত্র n(n − 3)/2।
- **ঘ:** এতে বাহুগুলোও আছে; n বাদ দাও।

> n টি বিন্দু থেকে ত্রিভুজ: nC3 (সমরেখ না থাকলে)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি 6 বাহুবিশিষ্ট বহুভুজের কর্ণের সংখ্যা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9"},{"key":"b","text":"12"},{"key":"c","text":"18"},{"key":"d","text":"15"}]$j$::jsonb, 'engine:HM1.5.4.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$একটি 6 বাহুবিশিষ্ট বহুভুজের কর্ণের সংখ্যা কত?$j$ and x.source_note = 'engine:HM1.5.4.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$মোট রেখা = nC2 = 15।
কর্ণ = 15 − 6 = 9।

অন্যগুলো কেন নয়:
- **খ:** সূত্র n(n − 3)/2।
- **গ:** প্রতিটি কর্ণ দুবার গোনা হয়েছে।
- **ঘ:** এতে বাহুগুলোও আছে; n বাদ দাও।

> n টি বিন্দু থেকে ত্রিভুজ: nC3 (সমরেখ না থাকলে)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি 8 বাহুবিশিষ্ট বহুভুজের কর্ণের সংখ্যা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"24"},{"key":"b","text":"28"},{"key":"c","text":"20"},{"key":"d","text":"40"}]$j$::jsonb, 'engine:HM1.5.4.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$একটি 8 বাহুবিশিষ্ট বহুভুজের কর্ণের সংখ্যা কত?$j$ and x.source_note = 'engine:HM1.5.4.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$মোট রেখা = nC2 = 28।
কর্ণ = 28 − 8 = 20।

অন্যগুলো কেন নয়:
- **ক:** সূত্র n(n − 3)/2।
- **খ:** এতে বাহুগুলোও আছে; n বাদ দাও।
- **ঘ:** প্রতিটি কর্ণ দুবার গোনা হয়েছে।

> n টি বিন্দু থেকে ত্রিভুজ: nC3 (সমরেখ না থাকলে)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি 10 বাহুবিশিষ্ট বহুভুজের কর্ণের সংখ্যা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"40"},{"key":"b","text":"70"},{"key":"c","text":"35"},{"key":"d","text":"45"}]$j$::jsonb, 'engine:HM1.5.4.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$একটি 10 বাহুবিশিষ্ট বহুভুজের কর্ণের সংখ্যা কত?$j$ and x.source_note = 'engine:HM1.5.4.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$মোট রেখা = nC2 = 45।
কর্ণ = 45 − 10 = 35।

অন্যগুলো কেন নয়:
- **ক:** সূত্র n(n − 3)/2।
- **খ:** প্রতিটি কর্ণ দুবার গোনা হয়েছে।
- **ঘ:** এতে বাহুগুলোও আছে; n বাদ দাও।

> n টি বিন্দু থেকে ত্রিভুজ: nC3 (সমরেখ না থাকলে)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি 7 বাহুবিশিষ্ট বহুভুজের কর্ণের সংখ্যা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7"},{"key":"b","text":"21"},{"key":"c","text":"28"},{"key":"d","text":"14"}]$j$::jsonb, 'engine:HM1.5.4.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$একটি 7 বাহুবিশিষ্ট বহুভুজের কর্ণের সংখ্যা কত?$j$ and x.source_note = 'engine:HM1.5.4.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$মোট রেখা = nC2 = 21।
কর্ণ = 21 − 7 = 14।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** এতে বাহুগুলোও আছে; n বাদ দাও।
- **গ:** প্রতিটি কর্ণ দুবার গোনা হয়েছে।

> n টি বিন্দু থেকে ত্রিভুজ: nC3 (সমরেখ না থাকলে)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি 5 বাহুবিশিষ্ট বহুভুজের কর্ণের সংখ্যা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"4"},{"key":"c","text":"10"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM1.5.4.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$একটি 5 বাহুবিশিষ্ট বহুভুজের কর্ণের সংখ্যা কত?$j$ and x.source_note = 'engine:HM1.5.4.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$মোট রেখা = nC2 = 10।
কর্ণ = 10 − 5 = 5।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **গ:** এতে বাহুগুলোও আছে; n বাদ দাও।

> n টি বিন্দু থেকে ত্রিভুজ: nC3 (সমরেখ না থাকলে)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.5.4.t004', pg_temp.tid('hmath1', 5, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.5.4.t004","topic":4,"level":2,"vars":{"n":{"set":[8,10,12,15]},"r":{"set":[3,5]}},"variants":[{"stems":["$^{n}C_{r} = ^{n}C_{k}$ হলে (k ≠ r), যখন n = {n} ও r = {r}, k এর মান কত?"],"answer":"n-r","format":"int","positive":true,"distractors":[{"expr":"r","why":"k ≠ r শর্ত।"},{"expr":"n+r","why":"nCr = nC(n − r)।"},{"expr":"n-r-1","why":"n − r।"}],"solution":["nCr = nC(n − r)।","k = {n} − {r} = {=n-r}।"]}],"concept":["nCx = nCy হলে x = y অথবা x + y = n।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$^{n}C_{r} = ^{n}C_{k}$ হলে (k ≠ r), যখন n = 12 ও r = 3, k এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"8"},{"key":"c","text":"15"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:HM1.5.4.t004', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$$^{n}C_{r} = ^{n}C_{k}$ হলে (k ≠ r), যখন n = 12 ও r = 3, k এর মান কত?$j$ and x.source_note = 'engine:HM1.5.4.t004') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$nCr = nC(n − r)।
k = 12 − 3 = 9।

অন্যগুলো কেন নয়:
- **ক:** k ≠ r শর্ত।
- **খ:** n − r।
- **গ:** nCr = nC(n − r)।

> nCx = nCy হলে x = y অথবা x + y = n।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$^{n}C_{r} = ^{n}C_{k}$ হলে (k ≠ r), যখন n = 8 ও r = 5, k এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"3"},{"key":"c","text":"2"},{"key":"d","text":"13"}]$j$::jsonb, 'engine:HM1.5.4.t004', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$$^{n}C_{r} = ^{n}C_{k}$ হলে (k ≠ r), যখন n = 8 ও r = 5, k এর মান কত?$j$ and x.source_note = 'engine:HM1.5.4.t004') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$nCr = nC(n − r)।
k = 8 − 5 = 3।

অন্যগুলো কেন নয়:
- **ক:** k ≠ r শর্ত।
- **গ:** n − r।
- **ঘ:** nCr = nC(n − r)।

> nCx = nCy হলে x = y অথবা x + y = n।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$^{n}C_{r} = ^{n}C_{k}$ হলে (k ≠ r), যখন n = 15 ও r = 3, k এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12"},{"key":"b","text":"3"},{"key":"c","text":"18"},{"key":"d","text":"11"}]$j$::jsonb, 'engine:HM1.5.4.t004', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$$^{n}C_{r} = ^{n}C_{k}$ হলে (k ≠ r), যখন n = 15 ও r = 3, k এর মান কত?$j$ and x.source_note = 'engine:HM1.5.4.t004') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$nCr = nC(n − r)।
k = 15 − 3 = 12।

অন্যগুলো কেন নয়:
- **খ:** k ≠ r শর্ত।
- **গ:** nCr = nC(n − r)।
- **ঘ:** n − r।

> nCx = nCy হলে x = y অথবা x + y = n।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$^{n}C_{r} = ^{n}C_{k}$ হলে (k ≠ r), যখন n = 12 ও r = 5, k এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7"},{"key":"b","text":"17"},{"key":"c","text":"6"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM1.5.4.t004', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$$^{n}C_{r} = ^{n}C_{k}$ হলে (k ≠ r), যখন n = 12 ও r = 5, k এর মান কত?$j$ and x.source_note = 'engine:HM1.5.4.t004') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$nCr = nC(n − r)।
k = 12 − 5 = 7।

অন্যগুলো কেন নয়:
- **খ:** nCr = nC(n − r)।
- **গ:** n − r।
- **ঘ:** k ≠ r শর্ত।

> nCx = nCy হলে x = y অথবা x + y = n।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$^{n}C_{r} = ^{n}C_{k}$ হলে (k ≠ r), যখন n = 12 ও r = 3, k এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"15"},{"key":"c","text":"9"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HM1.5.4.t004', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$$^{n}C_{r} = ^{n}C_{k}$ হলে (k ≠ r), যখন n = 12 ও r = 3, k এর মান কত?$j$ and x.source_note = 'engine:HM1.5.4.t004') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$nCr = nC(n − r)।
k = 12 − 3 = 9।

অন্যগুলো কেন নয়:
- **ক:** k ≠ r শর্ত।
- **খ:** nCr = nC(n − r)।
- **ঘ:** n − r।

> nCx = nCy হলে x = y অথবা x + y = n।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$^{n}C_{r} = ^{n}C_{k}$ হলে (k ≠ r), যখন n = 10 ও r = 5, k এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"15"},{"key":"b","text":"10"},{"key":"c","text":"5"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM1.5.4.t004', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$$^{n}C_{r} = ^{n}C_{k}$ হলে (k ≠ r), যখন n = 10 ও r = 5, k এর মান কত?$j$ and x.source_note = 'engine:HM1.5.4.t004') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$nCr = nC(n − r)।
k = 10 − 5 = 5।

অন্যগুলো কেন নয়:
- **ক:** nCr = nC(n − r)।
- **খ:** A common slip value — recheck each step.
- **ঘ:** n − r।

> nCx = nCy হলে x = y অথবা x + y = n।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$^{n}C_{r} = ^{n}C_{k}$ হলে (k ≠ r), যখন n = 10 ও r = 5, k এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"15"},{"key":"b","text":"5"},{"key":"c","text":"4"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:HM1.5.4.t004', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$$^{n}C_{r} = ^{n}C_{k}$ হলে (k ≠ r), যখন n = 10 ও r = 5, k এর মান কত?$j$ and x.source_note = 'engine:HM1.5.4.t004') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$nCr = nC(n − r)।
k = 10 − 5 = 5।

অন্যগুলো কেন নয়:
- **ক:** nCr = nC(n − r)।
- **গ:** n − r।
- **ঘ:** A common slip value — recheck each step.

> nCx = nCy হলে x = y অথবা x + y = n।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$^{n}C_{r} = ^{n}C_{k}$ হলে (k ≠ r), যখন n = 15 ও r = 3, k এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"11"},{"key":"c","text":"12"},{"key":"d","text":"18"}]$j$::jsonb, 'engine:HM1.5.4.t004', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$$^{n}C_{r} = ^{n}C_{k}$ হলে (k ≠ r), যখন n = 15 ও r = 3, k এর মান কত?$j$ and x.source_note = 'engine:HM1.5.4.t004') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$nCr = nC(n − r)।
k = 15 − 3 = 12।

অন্যগুলো কেন নয়:
- **ক:** k ≠ r শর্ত।
- **খ:** n − r।
- **ঘ:** nCr = nC(n − r)।

> nCx = nCy হলে x = y অথবা x + y = n।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$^{n}C_{r} = ^{n}C_{k}$ হলে (k ≠ r), যখন n = 8 ও r = 5, k এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"13"},{"key":"b","text":"3"},{"key":"c","text":"2"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM1.5.4.t004', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$$^{n}C_{r} = ^{n}C_{k}$ হলে (k ≠ r), যখন n = 8 ও r = 5, k এর মান কত?$j$ and x.source_note = 'engine:HM1.5.4.t004') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$nCr = nC(n − r)।
k = 8 − 5 = 3।

অন্যগুলো কেন নয়:
- **ক:** nCr = nC(n − r)।
- **গ:** n − r।
- **ঘ:** k ≠ r শর্ত।

> nCx = nCy হলে x = y অথবা x + y = n।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$^{n}C_{r} = ^{n}C_{k}$ হলে (k ≠ r), যখন n = 8 ও r = 3, k এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"11"},{"key":"c","text":"4"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM1.5.4.t004', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$$^{n}C_{r} = ^{n}C_{k}$ হলে (k ≠ r), যখন n = 8 ও r = 3, k এর মান কত?$j$ and x.source_note = 'engine:HM1.5.4.t004') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$nCr = nC(n − r)।
k = 8 − 3 = 5।

অন্যগুলো কেন নয়:
- **ক:** k ≠ r শর্ত।
- **খ:** nCr = nC(n − r)।
- **গ:** n − r।

> nCx = nCy হলে x = y অথবা x + y = n।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.5.2.t002', pg_temp.tid('hmath1', 5, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.5.2.t002","topic":2,"level":2,"vars":{"d":{"set":[2,3,4]}},"variants":[{"stems":["0 ছাড়া 1 থেকে 9 পর্যন্ত অঙ্ক থেকে {d} অঙ্কের কতগুলো সংখ্যা তৈরি করা যায় যেখানে কোনো অঙ্ক পুনরাবৃত্তি হবে না?"],"answer":"fact(9)/fact(9-d)","format":"int","positive":true,"distractors":[{"expr":"9^d","why":"পুনরাবৃত্তি নিষিদ্ধ।"},{"expr":"fact(9)/(fact(d)*fact(9-d))","why":"সংখ্যায় ক্রম গুরুত্বপূর্ণ।"},{"expr":"fact(10)/fact(10-d)","why":"0 নেওয়া হচ্ছে না।"}],"solution":["9P{d} = 9!/{=9-d}!।","= {=fact(9)/fact(9-d)}।"]}],"concept":["পুনরাবৃত্তি অনুমোদিত হলে 9^d।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 ছাড়া 1 থেকে 9 পর্যন্ত অঙ্ক থেকে 4 অঙ্কের কতগুলো সংখ্যা তৈরি করা যায় যেখানে কোনো অঙ্ক পুনরাবৃত্তি হবে না?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6561"},{"key":"b","text":"3024"},{"key":"c","text":"126"},{"key":"d","text":"5040"}]$j$::jsonb, 'engine:HM1.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 2) and not exists (select 1 from questions x where x.body = $j$0 ছাড়া 1 থেকে 9 পর্যন্ত অঙ্ক থেকে 4 অঙ্কের কতগুলো সংখ্যা তৈরি করা যায় যেখানে কোনো অঙ্ক পুনরাবৃত্তি হবে না?$j$ and x.source_note = 'engine:HM1.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$9P4 = 9!/5!।
= 3024।

অন্যগুলো কেন নয়:
- **ক:** পুনরাবৃত্তি নিষিদ্ধ।
- **গ:** সংখ্যায় ক্রম গুরুত্বপূর্ণ।
- **ঘ:** 0 নেওয়া হচ্ছে না।

> পুনরাবৃত্তি অনুমোদিত হলে 9^d।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 ছাড়া 1 থেকে 9 পর্যন্ত অঙ্ক থেকে 4 অঙ্কের কতগুলো সংখ্যা তৈরি করা যায় যেখানে কোনো অঙ্ক পুনরাবৃত্তি হবে না?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3024"},{"key":"b","text":"6561"},{"key":"c","text":"126"},{"key":"d","text":"5040"}]$j$::jsonb, 'engine:HM1.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 2) and not exists (select 1 from questions x where x.body = $j$0 ছাড়া 1 থেকে 9 পর্যন্ত অঙ্ক থেকে 4 অঙ্কের কতগুলো সংখ্যা তৈরি করা যায় যেখানে কোনো অঙ্ক পুনরাবৃত্তি হবে না?$j$ and x.source_note = 'engine:HM1.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$9P4 = 9!/5!।
= 3024।

অন্যগুলো কেন নয়:
- **খ:** পুনরাবৃত্তি নিষিদ্ধ।
- **গ:** সংখ্যায় ক্রম গুরুত্বপূর্ণ।
- **ঘ:** 0 নেওয়া হচ্ছে না।

> পুনরাবৃত্তি অনুমোদিত হলে 9^d।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 ছাড়া 1 থেকে 9 পর্যন্ত অঙ্ক থেকে 2 অঙ্কের কতগুলো সংখ্যা তৈরি করা যায় যেখানে কোনো অঙ্ক পুনরাবৃত্তি হবে না?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"90"},{"key":"b","text":"81"},{"key":"c","text":"72"},{"key":"d","text":"36"}]$j$::jsonb, 'engine:HM1.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 2) and not exists (select 1 from questions x where x.body = $j$0 ছাড়া 1 থেকে 9 পর্যন্ত অঙ্ক থেকে 2 অঙ্কের কতগুলো সংখ্যা তৈরি করা যায় যেখানে কোনো অঙ্ক পুনরাবৃত্তি হবে না?$j$ and x.source_note = 'engine:HM1.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$9P2 = 9!/7!।
= 72।

অন্যগুলো কেন নয়:
- **ক:** 0 নেওয়া হচ্ছে না।
- **খ:** পুনরাবৃত্তি নিষিদ্ধ।
- **ঘ:** সংখ্যায় ক্রম গুরুত্বপূর্ণ।

> পুনরাবৃত্তি অনুমোদিত হলে 9^d।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 ছাড়া 1 থেকে 9 পর্যন্ত অঙ্ক থেকে 3 অঙ্কের কতগুলো সংখ্যা তৈরি করা যায় যেখানে কোনো অঙ্ক পুনরাবৃত্তি হবে না?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"504"},{"key":"b","text":"84"},{"key":"c","text":"720"},{"key":"d","text":"729"}]$j$::jsonb, 'engine:HM1.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 2) and not exists (select 1 from questions x where x.body = $j$0 ছাড়া 1 থেকে 9 পর্যন্ত অঙ্ক থেকে 3 অঙ্কের কতগুলো সংখ্যা তৈরি করা যায় যেখানে কোনো অঙ্ক পুনরাবৃত্তি হবে না?$j$ and x.source_note = 'engine:HM1.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$9P3 = 9!/6!।
= 504।

অন্যগুলো কেন নয়:
- **খ:** সংখ্যায় ক্রম গুরুত্বপূর্ণ।
- **গ:** 0 নেওয়া হচ্ছে না।
- **ঘ:** পুনরাবৃত্তি নিষিদ্ধ।

> পুনরাবৃত্তি অনুমোদিত হলে 9^d।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 ছাড়া 1 থেকে 9 পর্যন্ত অঙ্ক থেকে 4 অঙ্কের কতগুলো সংখ্যা তৈরি করা যায় যেখানে কোনো অঙ্ক পুনরাবৃত্তি হবে না?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"126"},{"key":"b","text":"6561"},{"key":"c","text":"5040"},{"key":"d","text":"3024"}]$j$::jsonb, 'engine:HM1.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 2) and not exists (select 1 from questions x where x.body = $j$0 ছাড়া 1 থেকে 9 পর্যন্ত অঙ্ক থেকে 4 অঙ্কের কতগুলো সংখ্যা তৈরি করা যায় যেখানে কোনো অঙ্ক পুনরাবৃত্তি হবে না?$j$ and x.source_note = 'engine:HM1.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$9P4 = 9!/5!।
= 3024।

অন্যগুলো কেন নয়:
- **ক:** সংখ্যায় ক্রম গুরুত্বপূর্ণ।
- **খ:** পুনরাবৃত্তি নিষিদ্ধ।
- **গ:** 0 নেওয়া হচ্ছে না।

> পুনরাবৃত্তি অনুমোদিত হলে 9^d।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 ছাড়া 1 থেকে 9 পর্যন্ত অঙ্ক থেকে 3 অঙ্কের কতগুলো সংখ্যা তৈরি করা যায় যেখানে কোনো অঙ্ক পুনরাবৃত্তি হবে না?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"84"},{"key":"b","text":"729"},{"key":"c","text":"504"},{"key":"d","text":"720"}]$j$::jsonb, 'engine:HM1.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 2) and not exists (select 1 from questions x where x.body = $j$0 ছাড়া 1 থেকে 9 পর্যন্ত অঙ্ক থেকে 3 অঙ্কের কতগুলো সংখ্যা তৈরি করা যায় যেখানে কোনো অঙ্ক পুনরাবৃত্তি হবে না?$j$ and x.source_note = 'engine:HM1.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$9P3 = 9!/6!।
= 504।

অন্যগুলো কেন নয়:
- **ক:** সংখ্যায় ক্রম গুরুত্বপূর্ণ।
- **খ:** পুনরাবৃত্তি নিষিদ্ধ।
- **ঘ:** 0 নেওয়া হচ্ছে না।

> পুনরাবৃত্তি অনুমোদিত হলে 9^d।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 ছাড়া 1 থেকে 9 পর্যন্ত অঙ্ক থেকে 4 অঙ্কের কতগুলো সংখ্যা তৈরি করা যায় যেখানে কোনো অঙ্ক পুনরাবৃত্তি হবে না?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"126"},{"key":"b","text":"3024"},{"key":"c","text":"5040"},{"key":"d","text":"6561"}]$j$::jsonb, 'engine:HM1.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 2) and not exists (select 1 from questions x where x.body = $j$0 ছাড়া 1 থেকে 9 পর্যন্ত অঙ্ক থেকে 4 অঙ্কের কতগুলো সংখ্যা তৈরি করা যায় যেখানে কোনো অঙ্ক পুনরাবৃত্তি হবে না?$j$ and x.source_note = 'engine:HM1.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$9P4 = 9!/5!।
= 3024।

অন্যগুলো কেন নয়:
- **ক:** সংখ্যায় ক্রম গুরুত্বপূর্ণ।
- **গ:** 0 নেওয়া হচ্ছে না।
- **ঘ:** পুনরাবৃত্তি নিষিদ্ধ।

> পুনরাবৃত্তি অনুমোদিত হলে 9^d।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 ছাড়া 1 থেকে 9 পর্যন্ত অঙ্ক থেকে 4 অঙ্কের কতগুলো সংখ্যা তৈরি করা যায় যেখানে কোনো অঙ্ক পুনরাবৃত্তি হবে না?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3024"},{"key":"b","text":"5040"},{"key":"c","text":"6561"},{"key":"d","text":"126"}]$j$::jsonb, 'engine:HM1.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 2) and not exists (select 1 from questions x where x.body = $j$0 ছাড়া 1 থেকে 9 পর্যন্ত অঙ্ক থেকে 4 অঙ্কের কতগুলো সংখ্যা তৈরি করা যায় যেখানে কোনো অঙ্ক পুনরাবৃত্তি হবে না?$j$ and x.source_note = 'engine:HM1.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$9P4 = 9!/5!।
= 3024।

অন্যগুলো কেন নয়:
- **খ:** 0 নেওয়া হচ্ছে না।
- **গ:** পুনরাবৃত্তি নিষিদ্ধ।
- **ঘ:** সংখ্যায় ক্রম গুরুত্বপূর্ণ।

> পুনরাবৃত্তি অনুমোদিত হলে 9^d।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 ছাড়া 1 থেকে 9 পর্যন্ত অঙ্ক থেকে 4 অঙ্কের কতগুলো সংখ্যা তৈরি করা যায় যেখানে কোনো অঙ্ক পুনরাবৃত্তি হবে না?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"126"},{"key":"b","text":"3024"},{"key":"c","text":"6561"},{"key":"d","text":"5040"}]$j$::jsonb, 'engine:HM1.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 2) and not exists (select 1 from questions x where x.body = $j$0 ছাড়া 1 থেকে 9 পর্যন্ত অঙ্ক থেকে 4 অঙ্কের কতগুলো সংখ্যা তৈরি করা যায় যেখানে কোনো অঙ্ক পুনরাবৃত্তি হবে না?$j$ and x.source_note = 'engine:HM1.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$9P4 = 9!/5!।
= 3024।

অন্যগুলো কেন নয়:
- **ক:** সংখ্যায় ক্রম গুরুত্বপূর্ণ।
- **গ:** পুনরাবৃত্তি নিষিদ্ধ।
- **ঘ:** 0 নেওয়া হচ্ছে না।

> পুনরাবৃত্তি অনুমোদিত হলে 9^d।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 ছাড়া 1 থেকে 9 পর্যন্ত অঙ্ক থেকে 3 অঙ্কের কতগুলো সংখ্যা তৈরি করা যায় যেখানে কোনো অঙ্ক পুনরাবৃত্তি হবে না?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"504"},{"key":"b","text":"720"},{"key":"c","text":"84"},{"key":"d","text":"729"}]$j$::jsonb, 'engine:HM1.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 2) and not exists (select 1 from questions x where x.body = $j$0 ছাড়া 1 থেকে 9 পর্যন্ত অঙ্ক থেকে 3 অঙ্কের কতগুলো সংখ্যা তৈরি করা যায় যেখানে কোনো অঙ্ক পুনরাবৃত্তি হবে না?$j$ and x.source_note = 'engine:HM1.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$9P3 = 9!/6!।
= 504।

অন্যগুলো কেন নয়:
- **খ:** 0 নেওয়া হচ্ছে না।
- **গ:** সংখ্যায় ক্রম গুরুত্বপূর্ণ।
- **ঘ:** পুনরাবৃত্তি নিষিদ্ধ।

> পুনরাবৃত্তি অনুমোদিত হলে 9^d।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.5.4.p001', pg_temp.tid('hmath1', 5, 4), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HM1.5.4.p001","topic":4,"level":2,"stems":{"pick_true":["বিন্যাস ও সমাবেশ সম্পর্কে কোনটি সঠিক?"],"pick_false":["বিন্যাস ও সমাবেশ সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"$^{n}P_{r} = r! \\times ^{n}C_{r}$","why":"প্রতিটি বাছাইকে r! ভাবে সাজানো যায়।"},{"text":"$^{n}C_{0} = 1$","why":"কিছুই না নেওয়ার উপায় একটি।"},{"text":"$^{n}C_{r} + ^{n}C_{r-1} = ^{n+1}C_{r}$","why":"পাস্কালের নিয়ম।"},{"text":"0! = 1","why":"সংজ্ঞা।"}],"false":[{"text":"$^{n}P_{r} < ^{n}C_{r}$ সব r ≥ 2 এর জন্য।","why":"বিন্যাস বড়।"},{"text":"0! = 0","why":"0! = 1।"},{"text":"$^{n}C_{r} = ^{n}C_{n+r}$","why":"nC(n − r)।"},{"text":"বাছাইয়ে ক্রম গুরুত্বপূর্ণ।","why":"সমাবেশে ক্রম গুরুত্বহীন।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বিন্যাস ও সমাবেশ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$^{n}C_{r} + ^{n}C_{r-1} = ^{n+1}C_{r}$"},{"key":"b","text":"$^{n}P_{r} < ^{n}C_{r}$ সব r ≥ 2 এর জন্য।"},{"key":"c","text":"বাছাইয়ে ক্রম গুরুত্বপূর্ণ।"},{"key":"d","text":"0! = 0"}]$j$::jsonb, 'engine:HM1.5.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$বিন্যাস ও সমাবেশ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.5.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: পাস্কালের নিয়ম।

অন্যগুলো কেন নয়:
- **খ:** False: বিন্যাস বড়।
- **গ:** False: সমাবেশে ক্রম গুরুত্বহীন।
- **ঘ:** False: 0! = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বিন্যাস ও সমাবেশ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$^{n}C_{r} + ^{n}C_{r-1} = ^{n+1}C_{r}$"},{"key":"b","text":"বাছাইয়ে ক্রম গুরুত্বপূর্ণ।"},{"key":"c","text":"$^{n}C_{0} = 1$"},{"key":"d","text":"$^{n}P_{r} = r! \\times ^{n}C_{r}$"}]$j$::jsonb, 'engine:HM1.5.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$বিন্যাস ও সমাবেশ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.5.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: সমাবেশে ক্রম গুরুত্বহীন।

অন্যগুলো কেন নয়:
- **ক:** True: পাস্কালের নিয়ম।
- **গ:** True: কিছুই না নেওয়ার উপায় একটি।
- **ঘ:** True: প্রতিটি বাছাইকে r! ভাবে সাজানো যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বিন্যাস ও সমাবেশ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বাছাইয়ে ক্রম গুরুত্বপূর্ণ।"},{"key":"b","text":"$^{n}P_{r} < ^{n}C_{r}$ সব r ≥ 2 এর জন্য।"},{"key":"c","text":"0! = 0"},{"key":"d","text":"$^{n}P_{r} = r! \\times ^{n}C_{r}$"}]$j$::jsonb, 'engine:HM1.5.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$বিন্যাস ও সমাবেশ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.5.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: প্রতিটি বাছাইকে r! ভাবে সাজানো যায়।

অন্যগুলো কেন নয়:
- **ক:** False: সমাবেশে ক্রম গুরুত্বহীন।
- **খ:** False: বিন্যাস বড়।
- **গ:** False: 0! = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বিন্যাস ও সমাবেশ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0! = 1"},{"key":"b","text":"$^{n}P_{r} = r! \\times ^{n}C_{r}$"},{"key":"c","text":"0! = 0"},{"key":"d","text":"$^{n}C_{r} + ^{n}C_{r-1} = ^{n+1}C_{r}$"}]$j$::jsonb, 'engine:HM1.5.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$বিন্যাস ও সমাবেশ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.5.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: 0! = 1।

অন্যগুলো কেন নয়:
- **ক:** True: সংজ্ঞা।
- **খ:** True: প্রতিটি বাছাইকে r! ভাবে সাজানো যায়।
- **ঘ:** True: পাস্কালের নিয়ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বিন্যাস ও সমাবেশ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0! = 1"},{"key":"b","text":"$^{n}C_{0} = 1$"},{"key":"c","text":"$^{n}C_{r} = ^{n}C_{n+r}$"},{"key":"d","text":"$^{n}P_{r} = r! \\times ^{n}C_{r}$"}]$j$::jsonb, 'engine:HM1.5.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$বিন্যাস ও সমাবেশ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.5.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: nC(n − r)।

অন্যগুলো কেন নয়:
- **ক:** True: সংজ্ঞা।
- **খ:** True: কিছুই না নেওয়ার উপায় একটি।
- **ঘ:** True: প্রতিটি বাছাইকে r! ভাবে সাজানো যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বিন্যাস ও সমাবেশ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$^{n}P_{r} < ^{n}C_{r}$ সব r ≥ 2 এর জন্য।"},{"key":"b","text":"$^{n}P_{r} = r! \\times ^{n}C_{r}$"},{"key":"c","text":"$^{n}C_{r} + ^{n}C_{r-1} = ^{n+1}C_{r}$"},{"key":"d","text":"$^{n}C_{0} = 1$"}]$j$::jsonb, 'engine:HM1.5.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$বিন্যাস ও সমাবেশ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.5.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: বিন্যাস বড়।

অন্যগুলো কেন নয়:
- **খ:** True: প্রতিটি বাছাইকে r! ভাবে সাজানো যায়।
- **গ:** True: পাস্কালের নিয়ম।
- **ঘ:** True: কিছুই না নেওয়ার উপায় একটি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বিন্যাস ও সমাবেশ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$^{n}P_{r} < ^{n}C_{r}$ সব r ≥ 2 এর জন্য।"},{"key":"b","text":"$^{n}C_{r} = ^{n}C_{n+r}$"},{"key":"c","text":"0! = 0"},{"key":"d","text":"$^{n}C_{r} + ^{n}C_{r-1} = ^{n+1}C_{r}$"}]$j$::jsonb, 'engine:HM1.5.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$বিন্যাস ও সমাবেশ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.5.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: পাস্কালের নিয়ম।

অন্যগুলো কেন নয়:
- **ক:** False: বিন্যাস বড়।
- **খ:** False: nC(n − r)।
- **গ:** False: 0! = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বিন্যাস ও সমাবেশ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0! = 0"},{"key":"b","text":"$^{n}C_{r} = ^{n}C_{n+r}$"},{"key":"c","text":"$^{n}P_{r} = r! \\times ^{n}C_{r}$"},{"key":"d","text":"বাছাইয়ে ক্রম গুরুত্বপূর্ণ।"}]$j$::jsonb, 'engine:HM1.5.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$বিন্যাস ও সমাবেশ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.5.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: প্রতিটি বাছাইকে r! ভাবে সাজানো যায়।

অন্যগুলো কেন নয়:
- **ক:** False: 0! = 1।
- **খ:** False: nC(n − r)।
- **ঘ:** False: সমাবেশে ক্রম গুরুত্বহীন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বিন্যাস ও সমাবেশ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$^{n}C_{r} = ^{n}C_{n+r}$"},{"key":"b","text":"বাছাইয়ে ক্রম গুরুত্বপূর্ণ।"},{"key":"c","text":"0! = 0"},{"key":"d","text":"0! = 1"}]$j$::jsonb, 'engine:HM1.5.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$বিন্যাস ও সমাবেশ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.5.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: সংজ্ঞা।

অন্যগুলো কেন নয়:
- **ক:** False: nC(n − r)।
- **খ:** False: সমাবেশে ক্রম গুরুত্বহীন।
- **গ:** False: 0! = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বিন্যাস ও সমাবেশ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0! = 0"},{"key":"b","text":"$^{n}P_{r} = r! \\times ^{n}C_{r}$"},{"key":"c","text":"$^{n}C_{r} + ^{n}C_{r-1} = ^{n+1}C_{r}$"},{"key":"d","text":"$^{n}C_{0} = 1$"}]$j$::jsonb, 'engine:HM1.5.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$বিন্যাস ও সমাবেশ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.5.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: 0! = 1।

অন্যগুলো কেন নয়:
- **খ:** True: প্রতিটি বাছাইকে r! ভাবে সাজানো যায়।
- **গ:** True: পাস্কালের নিয়ম।
- **ঘ:** True: কিছুই না নেওয়ার উপায় একটি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বিন্যাস ও সমাবেশ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বাছাইয়ে ক্রম গুরুত্বপূর্ণ।"},{"key":"b","text":"$^{n}C_{r} + ^{n}C_{r-1} = ^{n+1}C_{r}$"},{"key":"c","text":"0! = 1"},{"key":"d","text":"$^{n}C_{0} = 1$"}]$j$::jsonb, 'engine:HM1.5.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$বিন্যাস ও সমাবেশ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.5.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: সমাবেশে ক্রম গুরুত্বহীন।

অন্যগুলো কেন নয়:
- **খ:** True: পাস্কালের নিয়ম।
- **গ:** True: সংজ্ঞা।
- **ঘ:** True: কিছুই না নেওয়ার উপায় একটি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বিন্যাস ও সমাবেশ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0! = 1"},{"key":"b","text":"$^{n}C_{r} + ^{n}C_{r-1} = ^{n+1}C_{r}$"},{"key":"c","text":"বাছাইয়ে ক্রম গুরুত্বপূর্ণ।"},{"key":"d","text":"$^{n}P_{r} = r! \\times ^{n}C_{r}$"}]$j$::jsonb, 'engine:HM1.5.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$বিন্যাস ও সমাবেশ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.5.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: সমাবেশে ক্রম গুরুত্বহীন।

অন্যগুলো কেন নয়:
- **ক:** True: সংজ্ঞা।
- **খ:** True: পাস্কালের নিয়ম।
- **ঘ:** True: প্রতিটি বাছাইকে r! ভাবে সাজানো যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বিন্যাস ও সমাবেশ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$^{n}C_{r} = ^{n}C_{n+r}$"},{"key":"b","text":"$^{n}C_{r} + ^{n}C_{r-1} = ^{n+1}C_{r}$"},{"key":"c","text":"$^{n}C_{0} = 1$"},{"key":"d","text":"0! = 1"}]$j$::jsonb, 'engine:HM1.5.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$বিন্যাস ও সমাবেশ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.5.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: nC(n − r)।

অন্যগুলো কেন নয়:
- **খ:** True: পাস্কালের নিয়ম।
- **গ:** True: কিছুই না নেওয়ার উপায় একটি।
- **ঘ:** True: সংজ্ঞা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বিন্যাস ও সমাবেশ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$^{n}C_{r} + ^{n}C_{r-1} = ^{n+1}C_{r}$"},{"key":"b","text":"বাছাইয়ে ক্রম গুরুত্বপূর্ণ।"},{"key":"c","text":"$^{n}P_{r} = r! \\times ^{n}C_{r}$"},{"key":"d","text":"$^{n}C_{0} = 1$"}]$j$::jsonb, 'engine:HM1.5.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$বিন্যাস ও সমাবেশ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.5.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: সমাবেশে ক্রম গুরুত্বহীন।

অন্যগুলো কেন নয়:
- **ক:** True: পাস্কালের নিয়ম।
- **গ:** True: প্রতিটি বাছাইকে r! ভাবে সাজানো যায়।
- **ঘ:** True: কিছুই না নেওয়ার উপায় একটি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বিন্যাস ও সমাবেশ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বাছাইয়ে ক্রম গুরুত্বপূর্ণ।"},{"key":"b","text":"$^{n}C_{r} = ^{n}C_{n+r}$"},{"key":"c","text":"$^{n}C_{0} = 1$"},{"key":"d","text":"$^{n}P_{r} < ^{n}C_{r}$ সব r ≥ 2 এর জন্য।"}]$j$::jsonb, 'engine:HM1.5.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$বিন্যাস ও সমাবেশ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.5.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: কিছুই না নেওয়ার উপায় একটি।

অন্যগুলো কেন নয়:
- **ক:** False: সমাবেশে ক্রম গুরুত্বহীন।
- **খ:** False: nC(n − r)।
- **ঘ:** False: বিন্যাস বড়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বিন্যাস ও সমাবেশ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$^{n}C_{r} = ^{n}C_{n+r}$"},{"key":"b","text":"$^{n}C_{0} = 1$"},{"key":"c","text":"0! = 0"},{"key":"d","text":"বাছাইয়ে ক্রম গুরুত্বপূর্ণ।"}]$j$::jsonb, 'engine:HM1.5.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$বিন্যাস ও সমাবেশ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.5.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: কিছুই না নেওয়ার উপায় একটি।

অন্যগুলো কেন নয়:
- **ক:** False: nC(n − r)।
- **গ:** False: 0! = 1।
- **ঘ:** False: সমাবেশে ক্রম গুরুত্বহীন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বিন্যাস ও সমাবেশ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$^{n}P_{r} = r! \\times ^{n}C_{r}$"},{"key":"b","text":"0! = 0"},{"key":"c","text":"বাছাইয়ে ক্রম গুরুত্বপূর্ণ।"},{"key":"d","text":"$^{n}P_{r} < ^{n}C_{r}$ সব r ≥ 2 এর জন্য।"}]$j$::jsonb, 'engine:HM1.5.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$বিন্যাস ও সমাবেশ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.5.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: প্রতিটি বাছাইকে r! ভাবে সাজানো যায়।

অন্যগুলো কেন নয়:
- **খ:** False: 0! = 1।
- **গ:** False: সমাবেশে ক্রম গুরুত্বহীন।
- **ঘ:** False: বিন্যাস বড়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বিন্যাস ও সমাবেশ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0! = 1"},{"key":"b","text":"$^{n}C_{r} + ^{n}C_{r-1} = ^{n+1}C_{r}$"},{"key":"c","text":"$^{n}P_{r} = r! \\times ^{n}C_{r}$"},{"key":"d","text":"বাছাইয়ে ক্রম গুরুত্বপূর্ণ।"}]$j$::jsonb, 'engine:HM1.5.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$বিন্যাস ও সমাবেশ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.5.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: সমাবেশে ক্রম গুরুত্বহীন।

অন্যগুলো কেন নয়:
- **ক:** True: সংজ্ঞা।
- **খ:** True: পাস্কালের নিয়ম।
- **গ:** True: প্রতিটি বাছাইকে r! ভাবে সাজানো যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বিন্যাস ও সমাবেশ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$^{n}P_{r} < ^{n}C_{r}$ সব r ≥ 2 এর জন্য।"},{"key":"b","text":"বাছাইয়ে ক্রম গুরুত্বপূর্ণ।"},{"key":"c","text":"$^{n}C_{r} = ^{n}C_{n+r}$"},{"key":"d","text":"$^{n}P_{r} = r! \\times ^{n}C_{r}$"}]$j$::jsonb, 'engine:HM1.5.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$বিন্যাস ও সমাবেশ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.5.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: প্রতিটি বাছাইকে r! ভাবে সাজানো যায়।

অন্যগুলো কেন নয়:
- **ক:** False: বিন্যাস বড়।
- **খ:** False: সমাবেশে ক্রম গুরুত্বহীন।
- **গ:** False: nC(n − r)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বিন্যাস ও সমাবেশ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বাছাইয়ে ক্রম গুরুত্বপূর্ণ।"},{"key":"b","text":"$^{n}C_{0} = 1$"},{"key":"c","text":"0! = 0"},{"key":"d","text":"$^{n}P_{r} < ^{n}C_{r}$ সব r ≥ 2 এর জন্য।"}]$j$::jsonb, 'engine:HM1.5.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$বিন্যাস ও সমাবেশ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.5.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: কিছুই না নেওয়ার উপায় একটি।

অন্যগুলো কেন নয়:
- **ক:** False: সমাবেশে ক্রম গুরুত্বহীন।
- **গ:** False: 0! = 1।
- **ঘ:** False: বিন্যাস বড়।$j$ from q;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 5, 3); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$'EXAMINATION' শব্দটির অক্ষরগুলো নিয়ে বিভিন্ন বিন্যাস তৈরি করা হবে।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$'EXAMINATION' শব্দটির অক্ষরগুলো নিয়ে বিভিন্ন বিন্যাস তৈরি করা হবে।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 5, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$শব্দটিতে কোন কোন অক্ষর পুনরাবৃত্ত হয়েছে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$A (2 বার), I (2 বার), N (2 বার)।$s$::text), null);
  tid := pg_temp.tid('hmath1', 5, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$সবগুলো অক্ষর নিয়ে মোট বিন্যাস সংখ্যা নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$11!/(2! 2! 2!) = 4989600।$s$::text), null);
  tid := pg_temp.tid('hmath1', 5, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$স্বরবর্ণগুলো একত্রে রেখে বিন্যাস সংখ্যা নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$স্বর E, A, I, A, I, O (6টি), ব্যঞ্জন X, M, N, T, N (5টি)। স্বরগুচ্ছকে একক ধরে 6 একক: 6!/2! (N দুবার) = 360; স্বরগুলো নিজেদের মধ্যে 6!/(2! 2!) = 180; মোট = 360 × 180 = 64800।$s$::text), null);
  tid := pg_temp.tid('hmath1', 5, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$কতগুলো বিন্যাসে শব্দ E দিয়ে শুরু ও N দিয়ে শেষ হবে এবং মোট বিন্যাসের কত শতাংশ — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$মাঝের 9টি অক্ষর X, A, M, I, N, A, T, I, O: 9!/(2! 2!) = 90720। শতাংশ = 90720/4989600 × 100 ≈ 1.82%।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 5, 4); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি ক্লাসে 7 জন ছেলে ও 5 জন মেয়ে আছে। একটি বিতর্ক দল গঠনের জন্য 5 জন বাছাই করতে হবে।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি ক্লাসে 7 জন ছেলে ও 5 জন মেয়ে আছে। একটি বিতর্ক দল গঠনের জন্য 5 জন বাছাই করতে হবে।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 5, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$$^{12}C_{5}$ এর মান নির্ণয় করো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$792।$s$::text), null);
  tid := pg_temp.tid('hmath1', 5, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$কোনো শর্ত ছাড়া দল কত প্রকারে গঠন করা যায়?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$12C5 = 792।$s$::text), null);
  tid := pg_temp.tid('hmath1', 5, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$দলে অন্তত 2 জন মেয়ে থাকবে — এমন দল কত প্রকারে গঠন সম্ভব?$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$মোট − (0 মেয়ে) − (1 মেয়ে) = 792 − 21 − 175 = 596।$s$::text), null);
  tid := pg_temp.tid('hmath1', 5, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$নির্দিষ্ট একজন ছেলে ও একজন মেয়ে একসাথে দলে থাকতে চায় না — এ শর্তে দল কত প্রকারে গঠন সম্ভব এবং মোটের কত অংশ বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$দুজনই থাকে এমন দল = 10C3 = 120; শর্তযুক্ত = 792 − 120 = 672 (মোটের ≈ 84.8%)।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 5, 2); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$0, 1, 2, 3, 4, 5 অঙ্কগুলো ব্যবহার করে চার অঙ্কের সংখ্যা তৈরি করা হবে। কোনো অঙ্ক একাধিকবার ব্যবহার করা যাবে না।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$0, 1, 2, 3, 4, 5 অঙ্কগুলো ব্যবহার করে চার অঙ্কের সংখ্যা তৈরি করা হবে। কোনো অঙ্ক একাধিকবার ব্যবহার করা যাবে না।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 5, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$মোট কতগুলো চার অঙ্কের সংখ্যা তৈরি করা যাবে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$প্রথম ঘরে 0 বাদে 5 উপায়, বাকি তিন ঘরে 5P3 = 60: মোট 300।$s$::text), null);
  tid := pg_temp.tid('hmath1', 5, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$কতগুলো সংখ্যা 5 দ্বারা বিভাজ্য?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$শেষে 0: 5P3 = 60; শেষে 5: প্রথম ঘরে 4 উপায় × 4P2 = 12 → 48; মোট 108।$s$::text), null);
  tid := pg_temp.tid('hmath1', 5, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$কতগুলো সংখ্যা জোড়?$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$শেষে 0: 60; শেষে 2 বা 4: প্রতিটিতে 4 × 12 = 48 → 96; মোট 156।$s$::text), null);
  tid := pg_temp.tid('hmath1', 5, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$3000 এর চেয়ে বড় কতগুলো সংখ্যা তৈরি করা যাবে এবং তাদের মধ্যে কতগুলো বিজোড় বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$প্রথম অঙ্ক 3, 4 বা 5: 3 × 5P3 = 180। বিজোড় (শেষে 1, 3, 5): প্রথম 3 → শেষে 1 বা 5: 2 × 12 = 24; প্রথম 4 → শেষে 1, 3, 5: 3 × 12 = 36; প্রথম 5 → শেষে 1 বা 3: 24; মোট 84।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 5, 4); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি সমতলে 12টি বিন্দু আছে, যার মধ্যে 5টি একই সরলরেখায় অবস্থিত এবং বাকিগুলোর কোনো তিনটি সমরেখ নয়।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি সমতলে 12টি বিন্দু আছে, যার মধ্যে 5টি একই সরলরেখায় অবস্থিত এবং বাকিগুলোর কোনো তিনটি সমরেখ নয়।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 5, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$nCr = nC(n − r) সম্পর্কটি লেখো ও ব্যাখ্যা করো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$r টি বাছাই করা মানে বাকি n − r টি বাদ দেওয়া; তাই দুই সংখ্যা সমান।$s$::text), null);
  tid := pg_temp.tid('hmath1', 5, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$বিন্দুগুলো দিয়ে কতগুলো সরলরেখা আঁকা যায়?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$12C2 − 5C2 + 1 = 66 − 10 + 1 = 57।$s$::text), null);
  tid := pg_temp.tid('hmath1', 5, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$কতগুলো ত্রিভুজ গঠন করা যায়?$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$12C3 − 5C3 = 220 − 10 = 210।$s$::text), null);
  tid := pg_temp.tid('hmath1', 5, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$সমরেখ বিন্দুগুলোর কোনো দুটি নিয়ে কতগুলো চতুর্ভুজ (কোনো তিনটি শীর্ষ সমরেখ নয়) গঠন সম্ভব বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ঠিক 2টি সমরেখ থেকে ও 2টি বাকি 7টি থেকে: 5C2 × 7C2 = 10 × 21 = 210।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 5, 3); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$6 জন বন্ধু — যাদের মধ্যে রাফি ও সাকিব — একটি গোল টেবিলে খেতে বসবে। অন্যদিকে একই 6 জন একটি সারিতে ছবি তুলবে।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$6 জন বন্ধু — যাদের মধ্যে রাফি ও সাকিব — একটি গোল টেবিলে খেতে বসবে। অন্যদিকে একই 6 জন একটি সারিতে ছবি তুলবে।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 5, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$বৃত্তাকার বিন্যাস কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$বৃত্তাকারে বস্তু সাজানোর বিন্যাস, যেখানে শুধু আপেক্ষিক অবস্থান গুরুত্বপূর্ণ; n টি বস্তুর জন্য (n − 1)!।$s$::text), null);
  tid := pg_temp.tid('hmath1', 5, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$গোল টেবিলে মোট কত প্রকারে বসা যায়?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$(6 − 1)! = 120।$s$::text), null);
  tid := pg_temp.tid('hmath1', 5, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$গোল টেবিলে রাফি ও সাকিব পাশাপাশি বসবে এমন বিন্যাস কয়টি?$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$দুজনকে এক ধরে 5 একক: 4! = 24; নিজেদের মধ্যে 2!: 48।$s$::text), null);
  tid := pg_temp.tid('hmath1', 5, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$সারিতে ছবি তোলার সময় রাফি ও সাকিব পাশাপাশি না থাকার সম্ভাবনা নির্ণয় করো এবং গোল টেবিলের সাথে তুলনা করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$সারি: মোট 720, পাশাপাশি 2 × 5! = 240, না থাকা 480 → সম্ভাবনা 2/3। গোল টেবিল: না থাকা = 120 − 48 = 72 → 72/120 = 3/5। সারিতে পাশাপাশি না থাকার সম্ভাবনা বেশি।$s$::text), null);
end $do$;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.2.2.t001', pg_temp.tid('hmath1', 2, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.2.2.t001","topic":2,"level":2,"vars":{"a":{"set":[-3,-2,-1,1,2,3,4]},"b":{"set":[-3,-2,-1,1,2,3,4]},"c":{"set":[-3,-2,-1,1,2,3,4]}},"variants":[{"stems":["$\\vec{A} = {a}\\hat{i} {signed(b)}\\hat{j} {signed(c)}\\hat{k}$ হলে $|\\vec{A}|$ কত?"],"answer":"sqrt(a*a+b*b+c*c)","format":"surd","positive":true,"distractors":[{"expr":"abs(a)+abs(b)+abs(c)","why":"উপাংশের বর্গের যোগফলের বর্গমূল।"},{"expr":"a*a+b*b+c*c","why":"বর্গমূল নিতে হবে।"},{"expr":"sqrt(abs(a+b+c))","why":"প্রতিটি উপাংশ আলাদাভাবে বর্গ করো।"}],"solution":["$|\\vec{A}| = \\sqrt{a^2 + b^2 + c^2}$ = √{=a*a+b*b+c*c}।"]}],"concept":["মান সর্বদা অঋণাত্মক।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 1\hat{i} - 2\hat{j} - 2\hat{k}$ হলে $|\vec{A}|$ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\sqrt{3}$"},{"key":"b","text":"3"},{"key":"c","text":"9"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM1.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 2) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 1\hat{i} - 2\hat{j} - 2\hat{k}$ হলে $|\vec{A}|$ কত?$j$ and x.source_note = 'engine:HM1.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$|\vec{A}| = \sqrt{a^2 + b^2 + c^2}$ = √9।

অন্যগুলো কেন নয়:
- **ক:** প্রতিটি উপাংশ আলাদাভাবে বর্গ করো।
- **গ:** বর্গমূল নিতে হবে।
- **ঘ:** উপাংশের বর্গের যোগফলের বর্গমূল।

> মান সর্বদা অঋণাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 1\hat{i} + 1\hat{j} + 2\hat{k}$ হলে $|\vec{A}|$ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"4"},{"key":"c","text":"2"},{"key":"d","text":"$\\sqrt{6}$"}]$j$::jsonb, 'engine:HM1.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 2) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 1\hat{i} + 1\hat{j} + 2\hat{k}$ হলে $|\vec{A}|$ কত?$j$ and x.source_note = 'engine:HM1.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$$|\vec{A}| = \sqrt{a^2 + b^2 + c^2}$ = √6।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নিতে হবে।
- **খ:** উপাংশের বর্গের যোগফলের বর্গমূল।
- **গ:** প্রতিটি উপাংশ আলাদাভাবে বর্গ করো।

> মান সর্বদা অঋণাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = -1\hat{i} + 2\hat{j} + 1\hat{k}$ হলে $|\vec{A}|$ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\sqrt{6}$"},{"key":"b","text":"4"},{"key":"c","text":"6"},{"key":"d","text":"$\\sqrt{2}$"}]$j$::jsonb, 'engine:HM1.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 2) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = -1\hat{i} + 2\hat{j} + 1\hat{k}$ হলে $|\vec{A}|$ কত?$j$ and x.source_note = 'engine:HM1.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$$|\vec{A}| = \sqrt{a^2 + b^2 + c^2}$ = √6।

অন্যগুলো কেন নয়:
- **খ:** উপাংশের বর্গের যোগফলের বর্গমূল।
- **গ:** বর্গমূল নিতে হবে।
- **ঘ:** প্রতিটি উপাংশ আলাদাভাবে বর্গ করো।

> মান সর্বদা অঋণাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 1\hat{i} + 4\hat{j} + 1\hat{k}$ হলে $|\vec{A}|$ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$3\\sqrt{2}$"},{"key":"b","text":"$\\sqrt{6}$"},{"key":"c","text":"18"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM1.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 2) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 1\hat{i} + 4\hat{j} + 1\hat{k}$ হলে $|\vec{A}|$ কত?$j$ and x.source_note = 'engine:HM1.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$$|\vec{A}| = \sqrt{a^2 + b^2 + c^2}$ = √18।

অন্যগুলো কেন নয়:
- **খ:** প্রতিটি উপাংশ আলাদাভাবে বর্গ করো।
- **গ:** বর্গমূল নিতে হবে।
- **ঘ:** উপাংশের বর্গের যোগফলের বর্গমূল।

> মান সর্বদা অঋণাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = -2\hat{i} + 1\hat{j} - 2\hat{k}$ হলে $|\vec{A}|$ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"5"},{"key":"c","text":"9"},{"key":"d","text":"$\\sqrt{3}$"}]$j$::jsonb, 'engine:HM1.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 2) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = -2\hat{i} + 1\hat{j} - 2\hat{k}$ হলে $|\vec{A}|$ কত?$j$ and x.source_note = 'engine:HM1.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$$|\vec{A}| = \sqrt{a^2 + b^2 + c^2}$ = √9।

অন্যগুলো কেন নয়:
- **খ:** উপাংশের বর্গের যোগফলের বর্গমূল।
- **গ:** বর্গমূল নিতে হবে।
- **ঘ:** প্রতিটি উপাংশ আলাদাভাবে বর্গ করো।

> মান সর্বদা অঋণাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 2\hat{i} + 1\hat{j} - 2\hat{k}$ হলে $|\vec{A}|$ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"3"},{"key":"c","text":"9"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM1.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 2) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 2\hat{i} + 1\hat{j} - 2\hat{k}$ হলে $|\vec{A}|$ কত?$j$ and x.source_note = 'engine:HM1.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$|\vec{A}| = \sqrt{a^2 + b^2 + c^2}$ = √9।

অন্যগুলো কেন নয়:
- **ক:** প্রতিটি উপাংশ আলাদাভাবে বর্গ করো।
- **গ:** বর্গমূল নিতে হবে।
- **ঘ:** উপাংশের বর্গের যোগফলের বর্গমূল।

> মান সর্বদা অঋণাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = -2\hat{i} + 1\hat{j} + 1\hat{k}$ হলে $|\vec{A}|$ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"0"},{"key":"c","text":"$\\sqrt{6}$"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM1.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 2) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = -2\hat{i} + 1\hat{j} + 1\hat{k}$ হলে $|\vec{A}|$ কত?$j$ and x.source_note = 'engine:HM1.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$|\vec{A}| = \sqrt{a^2 + b^2 + c^2}$ = √6।

অন্যগুলো কেন নয়:
- **ক:** উপাংশের বর্গের যোগফলের বর্গমূল।
- **খ:** প্রতিটি উপাংশ আলাদাভাবে বর্গ করো।
- **ঘ:** বর্গমূল নিতে হবে।

> মান সর্বদা অঋণাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 2\hat{i} + 1\hat{j} - 2\hat{k}$ হলে $|\vec{A}|$ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"5"},{"key":"c","text":"3"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:HM1.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 2) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 2\hat{i} + 1\hat{j} - 2\hat{k}$ হলে $|\vec{A}|$ কত?$j$ and x.source_note = 'engine:HM1.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$|\vec{A}| = \sqrt{a^2 + b^2 + c^2}$ = √9।

অন্যগুলো কেন নয়:
- **ক:** প্রতিটি উপাংশ আলাদাভাবে বর্গ করো।
- **খ:** উপাংশের বর্গের যোগফলের বর্গমূল।
- **ঘ:** বর্গমূল নিতে হবে।

> মান সর্বদা অঋণাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = -1\hat{i} - 1\hat{j} - 1\hat{k}$ হলে $|\vec{A}|$ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$2\\sqrt{3}$"},{"key":"b","text":"$\\sqrt{3}$"},{"key":"c","text":"$\\frac{\\sqrt{3}}{2}$"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM1.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 2) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = -1\hat{i} - 1\hat{j} - 1\hat{k}$ হলে $|\vec{A}|$ কত?$j$ and x.source_note = 'engine:HM1.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$|\vec{A}| = \sqrt{a^2 + b^2 + c^2}$ = √3।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** উপাংশের বর্গের যোগফলের বর্গমূল।

> মান সর্বদা অঋণাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 4\hat{i} + 2\hat{j} + 2\hat{k}$ হলে $|\vec{A}|$ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"24"},{"key":"b","text":"8"},{"key":"c","text":"$2\\sqrt{6}$"},{"key":"d","text":"$2\\sqrt{2}$"}]$j$::jsonb, 'engine:HM1.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 2) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 4\hat{i} + 2\hat{j} + 2\hat{k}$ হলে $|\vec{A}|$ কত?$j$ and x.source_note = 'engine:HM1.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$|\vec{A}| = \sqrt{a^2 + b^2 + c^2}$ = √24।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নিতে হবে।
- **খ:** উপাংশের বর্গের যোগফলের বর্গমূল।
- **ঘ:** প্রতিটি উপাংশ আলাদাভাবে বর্গ করো।

> মান সর্বদা অঋণাত্মক।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.2.3.t001', pg_temp.tid('hmath1', 2, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.2.3.t001","topic":3,"level":2,"vars":{"a":{"set":[-3,-2,-1,1,2,3,4]},"b":{"set":[-3,-2,-1,1,2,3,4]},"c":{"set":[-3,-2,-1,1,2,3,4]},"p":{"set":[-3,-2,-1,1,2,3,4]},"q":{"set":[-3,-2,-1,1,2,3,4]},"r":{"set":[-3,-2,-1,1,2,3,4]}},"variants":[{"stems":["$\\vec{A} = {a}\\hat{i} {signed(b)}\\hat{j} {signed(c)}\\hat{k}$ ও $\\vec{B} = {p}\\hat{i} {signed(q)}\\hat{j} {signed(r)}\\hat{k}$ হলে $\\vec{A}\\cdot\\vec{B}$ কত?"],"answer":"a*p+b*q+c*r","format":"int","positive":false,"distractors":[{"expr":"a*p+b*q-c*r","why":"সব উপাংশের গুণফল যোগ।"},{"expr":"a*p","why":"তিন উপাংশই নাও।"},{"expr":"(a+b+c)*(p+q+r)","why":"অনুরূপ উপাংশ গুণ।"}],"solution":["$\\vec{A}\\cdot\\vec{B} = a_1b_1 + a_2b_2 + a_3b_3$।","= {=a*p+b*q+c*r}।"]}],"concept":["ডট গুণফল স্কেলার; শূন্য হলে ভেক্টরদ্বয় লম্ব।"],"constraints":["a*p+b*q+c*r != 0"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 1\hat{i} - 1\hat{j} + 3\hat{k}$ ও $\vec{B} = 3\hat{i} + 4\hat{j} + 4\hat{k}$ হলে $\vec{A}\cdot\vec{B}$ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−13"},{"key":"b","text":"11"},{"key":"c","text":"33"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM1.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 1\hat{i} - 1\hat{j} + 3\hat{k}$ ও $\vec{B} = 3\hat{i} + 4\hat{j} + 4\hat{k}$ হলে $\vec{A}\cdot\vec{B}$ কত?$j$ and x.source_note = 'engine:HM1.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$\vec{A}\cdot\vec{B} = a_1b_1 + a_2b_2 + a_3b_3$।
= 11।

অন্যগুলো কেন নয়:
- **ক:** সব উপাংশের গুণফল যোগ।
- **গ:** অনুরূপ উপাংশ গুণ।
- **ঘ:** তিন উপাংশই নাও।

> ডট গুণফল স্কেলার; শূন্য হলে ভেক্টরদ্বয় লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 4\hat{i} - 2\hat{j} - 3\hat{k}$ ও $\vec{B} = -2\hat{i} + 1\hat{j} - 3\hat{k}$ হলে $\vec{A}\cdot\vec{B}$ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−19"},{"key":"b","text":"4"},{"key":"c","text":"−1"},{"key":"d","text":"−8"}]$j$::jsonb, 'engine:HM1.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 4\hat{i} - 2\hat{j} - 3\hat{k}$ ও $\vec{B} = -2\hat{i} + 1\hat{j} - 3\hat{k}$ হলে $\vec{A}\cdot\vec{B}$ কত?$j$ and x.source_note = 'engine:HM1.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$\vec{A}\cdot\vec{B} = a_1b_1 + a_2b_2 + a_3b_3$।
= −1।

অন্যগুলো কেন নয়:
- **ক:** সব উপাংশের গুণফল যোগ।
- **খ:** অনুরূপ উপাংশ গুণ।
- **ঘ:** তিন উপাংশই নাও।

> ডট গুণফল স্কেলার; শূন্য হলে ভেক্টরদ্বয় লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = -1\hat{i} + 1\hat{j} + 1\hat{k}$ ও $\vec{B} = 1\hat{i} + 1\hat{j} + 4\hat{k}$ হলে $\vec{A}\cdot\vec{B}$ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"−1"},{"key":"c","text":"4"},{"key":"d","text":"−4"}]$j$::jsonb, 'engine:HM1.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = -1\hat{i} + 1\hat{j} + 1\hat{k}$ ও $\vec{B} = 1\hat{i} + 1\hat{j} + 4\hat{k}$ হলে $\vec{A}\cdot\vec{B}$ কত?$j$ and x.source_note = 'engine:HM1.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$\vec{A}\cdot\vec{B} = a_1b_1 + a_2b_2 + a_3b_3$।
= 4।

অন্যগুলো কেন নয়:
- **ক:** অনুরূপ উপাংশ গুণ।
- **খ:** তিন উপাংশই নাও।
- **ঘ:** সব উপাংশের গুণফল যোগ।

> ডট গুণফল স্কেলার; শূন্য হলে ভেক্টরদ্বয় লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 4\hat{i} - 1\hat{j} + 4\hat{k}$ ও $\vec{B} = 3\hat{i} + 2\hat{j} + 1\hat{k}$ হলে $\vec{A}\cdot\vec{B}$ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"42"},{"key":"c","text":"12"},{"key":"d","text":"14"}]$j$::jsonb, 'engine:HM1.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 4\hat{i} - 1\hat{j} + 4\hat{k}$ ও $\vec{B} = 3\hat{i} + 2\hat{j} + 1\hat{k}$ হলে $\vec{A}\cdot\vec{B}$ কত?$j$ and x.source_note = 'engine:HM1.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$$\vec{A}\cdot\vec{B} = a_1b_1 + a_2b_2 + a_3b_3$।
= 14।

অন্যগুলো কেন নয়:
- **ক:** সব উপাংশের গুণফল যোগ।
- **খ:** অনুরূপ উপাংশ গুণ।
- **গ:** তিন উপাংশই নাও।

> ডট গুণফল স্কেলার; শূন্য হলে ভেক্টরদ্বয় লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = -1\hat{i} - 2\hat{j} + 4\hat{k}$ ও $\vec{B} = 3\hat{i} + 4\hat{j} + 1\hat{k}$ হলে $\vec{A}\cdot\vec{B}$ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−3"},{"key":"b","text":"−15"},{"key":"c","text":"8"},{"key":"d","text":"−7"}]$j$::jsonb, 'engine:HM1.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = -1\hat{i} - 2\hat{j} + 4\hat{k}$ ও $\vec{B} = 3\hat{i} + 4\hat{j} + 1\hat{k}$ হলে $\vec{A}\cdot\vec{B}$ কত?$j$ and x.source_note = 'engine:HM1.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$$\vec{A}\cdot\vec{B} = a_1b_1 + a_2b_2 + a_3b_3$।
= −7।

অন্যগুলো কেন নয়:
- **ক:** তিন উপাংশই নাও।
- **খ:** সব উপাংশের গুণফল যোগ।
- **গ:** অনুরূপ উপাংশ গুণ।

> ডট গুণফল স্কেলার; শূন্য হলে ভেক্টরদ্বয় লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = -3\hat{i} + 4\hat{j} - 1\hat{k}$ ও $\vec{B} = 1\hat{i} + 4\hat{j} + 3\hat{k}$ হলে $\vec{A}\cdot\vec{B}$ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0"},{"key":"b","text":"10"},{"key":"c","text":"16"},{"key":"d","text":"−3"}]$j$::jsonb, 'engine:HM1.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = -3\hat{i} + 4\hat{j} - 1\hat{k}$ ও $\vec{B} = 1\hat{i} + 4\hat{j} + 3\hat{k}$ হলে $\vec{A}\cdot\vec{B}$ কত?$j$ and x.source_note = 'engine:HM1.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$\vec{A}\cdot\vec{B} = a_1b_1 + a_2b_2 + a_3b_3$।
= 10।

অন্যগুলো কেন নয়:
- **ক:** অনুরূপ উপাংশ গুণ।
- **গ:** সব উপাংশের গুণফল যোগ।
- **ঘ:** তিন উপাংশই নাও।

> ডট গুণফল স্কেলার; শূন্য হলে ভেক্টরদ্বয় লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = -1\hat{i} - 1\hat{j} + 1\hat{k}$ ও $\vec{B} = -2\hat{i} + 1\hat{j} - 2\hat{k}$ হলে $\vec{A}\cdot\vec{B}$ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−2"},{"key":"b","text":"3"},{"key":"c","text":"−1"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM1.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = -1\hat{i} - 1\hat{j} + 1\hat{k}$ ও $\vec{B} = -2\hat{i} + 1\hat{j} - 2\hat{k}$ হলে $\vec{A}\cdot\vec{B}$ কত?$j$ and x.source_note = 'engine:HM1.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$\vec{A}\cdot\vec{B} = a_1b_1 + a_2b_2 + a_3b_3$।
= −1।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** সব উপাংশের গুণফল যোগ।
- **ঘ:** তিন উপাংশই নাও।

> ডট গুণফল স্কেলার; শূন্য হলে ভেক্টরদ্বয় লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = -2\hat{i} - 1\hat{j} - 1\hat{k}$ ও $\vec{B} = -2\hat{i} - 2\hat{j} - 3\hat{k}$ হলে $\vec{A}\cdot\vec{B}$ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"4"},{"key":"c","text":"9"},{"key":"d","text":"28"}]$j$::jsonb, 'engine:HM1.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = -2\hat{i} - 1\hat{j} - 1\hat{k}$ ও $\vec{B} = -2\hat{i} - 2\hat{j} - 3\hat{k}$ হলে $\vec{A}\cdot\vec{B}$ কত?$j$ and x.source_note = 'engine:HM1.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$\vec{A}\cdot\vec{B} = a_1b_1 + a_2b_2 + a_3b_3$।
= 9।

অন্যগুলো কেন নয়:
- **ক:** সব উপাংশের গুণফল যোগ।
- **খ:** তিন উপাংশই নাও।
- **ঘ:** অনুরূপ উপাংশ গুণ।

> ডট গুণফল স্কেলার; শূন্য হলে ভেক্টরদ্বয় লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = -1\hat{i} + 1\hat{j} + 4\hat{k}$ ও $\vec{B} = 1\hat{i} + 2\hat{j} - 3\hat{k}$ হলে $\vec{A}\cdot\vec{B}$ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0"},{"key":"b","text":"−1"},{"key":"c","text":"−11"},{"key":"d","text":"13"}]$j$::jsonb, 'engine:HM1.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = -1\hat{i} + 1\hat{j} + 4\hat{k}$ ও $\vec{B} = 1\hat{i} + 2\hat{j} - 3\hat{k}$ হলে $\vec{A}\cdot\vec{B}$ কত?$j$ and x.source_note = 'engine:HM1.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$\vec{A}\cdot\vec{B} = a_1b_1 + a_2b_2 + a_3b_3$।
= −11।

অন্যগুলো কেন নয়:
- **ক:** অনুরূপ উপাংশ গুণ।
- **খ:** তিন উপাংশই নাও।
- **ঘ:** সব উপাংশের গুণফল যোগ।

> ডট গুণফল স্কেলার; শূন্য হলে ভেক্টরদ্বয় লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 2\hat{i} - 2\hat{j} + 2\hat{k}$ ও $\vec{B} = 2\hat{i} - 2\hat{j} + 2\hat{k}$ হলে $\vec{A}\cdot\vec{B}$ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12"},{"key":"b","text":"4"},{"key":"c","text":"24"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM1.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 2\hat{i} - 2\hat{j} + 2\hat{k}$ ও $\vec{B} = 2\hat{i} - 2\hat{j} + 2\hat{k}$ হলে $\vec{A}\cdot\vec{B}$ কত?$j$ and x.source_note = 'engine:HM1.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$$\vec{A}\cdot\vec{B} = a_1b_1 + a_2b_2 + a_3b_3$।
= 12।

অন্যগুলো কেন নয়:
- **খ:** সব উপাংশের গুণফল যোগ।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> ডট গুণফল স্কেলার; শূন্য হলে ভেক্টরদ্বয় লম্ব।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.2.3.t002', pg_temp.tid('hmath1', 2, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.2.3.t002","topic":3,"level":2,"vars":{"a":{"set":[1,2,3,4]},"b":{"set":[1,2,3]},"c":{"set":[1,2,5]}},"variants":[{"stems":["$\\vec{A} = {a}\\hat{i} + {b}\\hat{j} - \\hat{k}$ ও $\\vec{B} = m\\hat{i} - \\hat{j} - {c}\\hat{k}$ পরস্পর লম্ব হলে m এর মান কত?"],"answer":"(b-c)/a","format":"frac","positive":false,"distractors":[{"expr":"(b+c)/a","why":"ডট গুণফল: am − b + c = 0।"},{"expr":"(c-b)/a","why":"চিহ্ন দেখো।"},{"expr":"a/(b-c)","why":"উল্টো।"}],"solution":["লম্ব → A·B = 0 → {a}m − {b} + {c} = 0।","m = ({b} − {c})/{a} = {=(b-c)/a|frac}।"]}],"concept":["লম্ব ভেক্টরের ডট গুণফল শূন্য।"],"constraints":["b != c"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 4\hat{i} + 3\hat{j} - \hat{k}$ ও $\vec{B} = m\hat{i} - \hat{j} - 2\hat{k}$ পরস্পর লম্ব হলে m এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{5}{4}$"},{"key":"b","text":"4"},{"key":"c","text":"$\\frac{1}{4}$"},{"key":"d","text":"$-\\frac{1}{4}$"}]$j$::jsonb, 'engine:HM1.2.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 4\hat{i} + 3\hat{j} - \hat{k}$ ও $\vec{B} = m\hat{i} - \hat{j} - 2\hat{k}$ পরস্পর লম্ব হলে m এর মান কত?$j$ and x.source_note = 'engine:HM1.2.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$লম্ব → A·B = 0 → 4m − 3 + 2 = 0।
m = (3 − 2)/4 = $\frac{1}{4}$।

অন্যগুলো কেন নয়:
- **ক:** ডট গুণফল: am − b + c = 0।
- **খ:** উল্টো।
- **ঘ:** চিহ্ন দেখো।

> লম্ব ভেক্টরের ডট গুণফল শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 4\hat{i} + 2\hat{j} - \hat{k}$ ও $\vec{B} = m\hat{i} - \hat{j} - 1\hat{k}$ পরস্পর লম্ব হলে m এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{1}{4}$"},{"key":"b","text":"4"},{"key":"c","text":"$\\frac{1}{4}$"},{"key":"d","text":"$\\frac{3}{4}$"}]$j$::jsonb, 'engine:HM1.2.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 4\hat{i} + 2\hat{j} - \hat{k}$ ও $\vec{B} = m\hat{i} - \hat{j} - 1\hat{k}$ পরস্পর লম্ব হলে m এর মান কত?$j$ and x.source_note = 'engine:HM1.2.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$লম্ব → A·B = 0 → 4m − 2 + 1 = 0।
m = (2 − 1)/4 = $\frac{1}{4}$।

অন্যগুলো কেন নয়:
- **ক:** চিহ্ন দেখো।
- **খ:** উল্টো।
- **ঘ:** ডট গুণফল: am − b + c = 0।

> লম্ব ভেক্টরের ডট গুণফল শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 1\hat{i} + 3\hat{j} - \hat{k}$ ও $\vec{B} = m\hat{i} - \hat{j} - 2\hat{k}$ পরস্পর লম্ব হলে m এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−1"},{"key":"b","text":"2"},{"key":"c","text":"1"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM1.2.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 1\hat{i} + 3\hat{j} - \hat{k}$ ও $\vec{B} = m\hat{i} - \hat{j} - 2\hat{k}$ পরস্পর লম্ব হলে m এর মান কত?$j$ and x.source_note = 'engine:HM1.2.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$লম্ব → A·B = 0 → 1m − 3 + 2 = 0।
m = (3 − 2)/1 = 1।

অন্যগুলো কেন নয়:
- **ক:** চিহ্ন দেখো।
- **খ:** A common slip value — recheck each step.
- **ঘ:** ডট গুণফল: am − b + c = 0।

> লম্ব ভেক্টরের ডট গুণফল শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 4\hat{i} + 1\hat{j} - \hat{k}$ ও $\vec{B} = m\hat{i} - \hat{j} - 2\hat{k}$ পরস্পর লম্ব হলে m এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{4}$"},{"key":"b","text":"−4"},{"key":"c","text":"$\\frac{3}{4}$"},{"key":"d","text":"$-\\frac{1}{4}$"}]$j$::jsonb, 'engine:HM1.2.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 4\hat{i} + 1\hat{j} - \hat{k}$ ও $\vec{B} = m\hat{i} - \hat{j} - 2\hat{k}$ পরস্পর লম্ব হলে m এর মান কত?$j$ and x.source_note = 'engine:HM1.2.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$লম্ব → A·B = 0 → 4m − 1 + 2 = 0।
m = (1 − 2)/4 = $-\frac{1}{4}$।

অন্যগুলো কেন নয়:
- **ক:** চিহ্ন দেখো।
- **খ:** উল্টো।
- **গ:** ডট গুণফল: am − b + c = 0।

> লম্ব ভেক্টরের ডট গুণফল শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 4\hat{i} + 2\hat{j} - \hat{k}$ ও $\vec{B} = m\hat{i} - \hat{j} - 1\hat{k}$ পরস্পর লম্ব হলে m এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{3}{4}$"},{"key":"b","text":"4"},{"key":"c","text":"$-\\frac{1}{4}$"},{"key":"d","text":"$\\frac{1}{4}$"}]$j$::jsonb, 'engine:HM1.2.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 4\hat{i} + 2\hat{j} - \hat{k}$ ও $\vec{B} = m\hat{i} - \hat{j} - 1\hat{k}$ পরস্পর লম্ব হলে m এর মান কত?$j$ and x.source_note = 'engine:HM1.2.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$লম্ব → A·B = 0 → 4m − 2 + 1 = 0।
m = (2 − 1)/4 = $\frac{1}{4}$।

অন্যগুলো কেন নয়:
- **ক:** ডট গুণফল: am − b + c = 0।
- **খ:** উল্টো।
- **গ:** চিহ্ন দেখো।

> লম্ব ভেক্টরের ডট গুণফল শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 2\hat{i} + 3\hat{j} - \hat{k}$ ও $\vec{B} = m\hat{i} - \hat{j} - 5\hat{k}$ পরস্পর লম্ব হলে m এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"−2"},{"key":"c","text":"4"},{"key":"d","text":"−1"}]$j$::jsonb, 'engine:HM1.2.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 2\hat{i} + 3\hat{j} - \hat{k}$ ও $\vec{B} = m\hat{i} - \hat{j} - 5\hat{k}$ পরস্পর লম্ব হলে m এর মান কত?$j$ and x.source_note = 'engine:HM1.2.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$লম্ব → A·B = 0 → 2m − 3 + 5 = 0।
m = (3 − 5)/2 = −1।

অন্যগুলো কেন নয়:
- **ক:** চিহ্ন দেখো।
- **খ:** A common slip value — recheck each step.
- **গ:** ডট গুণফল: am − b + c = 0।

> লম্ব ভেক্টরের ডট গুণফল শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 3\hat{i} + 2\hat{j} - \hat{k}$ ও $\vec{B} = m\hat{i} - \hat{j} - 1\hat{k}$ পরস্পর লম্ব হলে m এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{3}$"},{"key":"b","text":"3"},{"key":"c","text":"$-\\frac{1}{3}$"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM1.2.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 3\hat{i} + 2\hat{j} - \hat{k}$ ও $\vec{B} = m\hat{i} - \hat{j} - 1\hat{k}$ পরস্পর লম্ব হলে m এর মান কত?$j$ and x.source_note = 'engine:HM1.2.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$লম্ব → A·B = 0 → 3m − 2 + 1 = 0।
m = (2 − 1)/3 = $\frac{1}{3}$।

অন্যগুলো কেন নয়:
- **খ:** উল্টো।
- **গ:** চিহ্ন দেখো।
- **ঘ:** ডট গুণফল: am − b + c = 0।

> লম্ব ভেক্টরের ডট গুণফল শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 2\hat{i} + 1\hat{j} - \hat{k}$ ও $\vec{B} = m\hat{i} - \hat{j} - 5\hat{k}$ পরস্পর লম্ব হলে m এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{1}{2}$"},{"key":"b","text":"3"},{"key":"c","text":"−2"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM1.2.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 2\hat{i} + 1\hat{j} - \hat{k}$ ও $\vec{B} = m\hat{i} - \hat{j} - 5\hat{k}$ পরস্পর লম্ব হলে m এর মান কত?$j$ and x.source_note = 'engine:HM1.2.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$লম্ব → A·B = 0 → 2m − 1 + 5 = 0।
m = (1 − 5)/2 = −2।

অন্যগুলো কেন নয়:
- **ক:** উল্টো।
- **খ:** ডট গুণফল: am − b + c = 0।
- **ঘ:** চিহ্ন দেখো।

> লম্ব ভেক্টরের ডট গুণফল শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 3\hat{i} + 3\hat{j} - \hat{k}$ ও $\vec{B} = m\hat{i} - \hat{j} - 1\hat{k}$ পরস্পর লম্ব হলে m এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{3}{2}$"},{"key":"b","text":"$-\\frac{2}{3}$"},{"key":"c","text":"$\\frac{4}{3}$"},{"key":"d","text":"$\\frac{2}{3}$"}]$j$::jsonb, 'engine:HM1.2.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 3\hat{i} + 3\hat{j} - \hat{k}$ ও $\vec{B} = m\hat{i} - \hat{j} - 1\hat{k}$ পরস্পর লম্ব হলে m এর মান কত?$j$ and x.source_note = 'engine:HM1.2.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$লম্ব → A·B = 0 → 3m − 3 + 1 = 0।
m = (3 − 1)/3 = $\frac{2}{3}$।

অন্যগুলো কেন নয়:
- **ক:** উল্টো।
- **খ:** চিহ্ন দেখো।
- **গ:** ডট গুণফল: am − b + c = 0।

> লম্ব ভেক্টরের ডট গুণফল শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 4\hat{i} + 3\hat{j} - \hat{k}$ ও $\vec{B} = m\hat{i} - \hat{j} - 1\hat{k}$ পরস্পর লম্ব হলে m এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{2}$"},{"key":"b","text":"$-\\frac{1}{2}$"},{"key":"c","text":"2"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM1.2.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 4\hat{i} + 3\hat{j} - \hat{k}$ ও $\vec{B} = m\hat{i} - \hat{j} - 1\hat{k}$ পরস্পর লম্ব হলে m এর মান কত?$j$ and x.source_note = 'engine:HM1.2.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$লম্ব → A·B = 0 → 4m − 3 + 1 = 0।
m = (3 − 1)/4 = $\frac{1}{2}$।

অন্যগুলো কেন নয়:
- **খ:** চিহ্ন দেখো।
- **গ:** উল্টো।
- **ঘ:** ডট গুণফল: am − b + c = 0।

> লম্ব ভেক্টরের ডট গুণফল শূন্য।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.2.4.t001', pg_temp.tid('hmath1', 2, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.2.4.t001","topic":4,"level":2,"vars":{"a":{"set":[1,2,3]},"b":{"set":[1,2,3]},"c":{"set":[1,2]},"d":{"set":[1,2,4]}},"variants":[{"stems":["$\\vec{A} = {a}\\hat{i} + {b}\\hat{j}$ ও $\\vec{B} = {c}\\hat{i} + {d}\\hat{j}$ দ্বারা গঠিত সামান্তরিকের ক্ষেত্রফল কত বর্গ একক?"],"answer":"abs(a*d-b*c)","format":"int","positive":true,"distractors":[{"expr":"abs(a*d-b*c)/2","why":"এটা ত্রিভুজের ক্ষেত্রফল।"},{"expr":"a*c+b*d","why":"এটা ডট গুণফল।"},{"expr":"abs(a*d+b*c)","why":"ক্রস গুণফলে বিয়োগ।"}],"solution":["ক্ষেত্রফল = $|\\vec{A}\\times\\vec{B}| = |a_1b_2 - a_2b_1|$।","= |{a}×{d} − {b}×{c}| = {=abs(a*d-b*c)}।"]}],"concept":["ত্রিভুজের ক্ষেত্রফল এর অর্ধেক।"],"constraints":["a*d != b*c"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 1\hat{i} + 2\hat{j}$ ও $\vec{B} = 1\hat{i} + 1\hat{j}$ দ্বারা গঠিত সামান্তরিকের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"0"},{"key":"c","text":"1"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 4) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 1\hat{i} + 2\hat{j}$ ও $\vec{B} = 1\hat{i} + 1\hat{j}$ দ্বারা গঠিত সামান্তরিকের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:HM1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ক্ষেত্রফল = $|\vec{A}\times\vec{B}| = |a_1b_2 - a_2b_1|$।
= |1×1 − 2×1| = 1।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **ঘ:** এটা ডট গুণফল।

> ত্রিভুজের ক্ষেত্রফল এর অর্ধেক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 1\hat{i} + 3\hat{j}$ ও $\vec{B} = 2\hat{i} + 4\hat{j}$ দ্বারা গঠিত সামান্তরিকের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"1"},{"key":"c","text":"2"},{"key":"d","text":"14"}]$j$::jsonb, 'engine:HM1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 4) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 1\hat{i} + 3\hat{j}$ ও $\vec{B} = 2\hat{i} + 4\hat{j}$ দ্বারা গঠিত সামান্তরিকের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:HM1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ক্ষেত্রফল = $|\vec{A}\times\vec{B}| = |a_1b_2 - a_2b_1|$।
= |1×4 − 3×2| = 2।

অন্যগুলো কেন নয়:
- **ক:** ক্রস গুণফলে বিয়োগ।
- **খ:** এটা ত্রিভুজের ক্ষেত্রফল।
- **ঘ:** এটা ডট গুণফল।

> ত্রিভুজের ক্ষেত্রফল এর অর্ধেক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 2\hat{i} + 3\hat{j}$ ও $\vec{B} = 1\hat{i} + 2\hat{j}$ দ্বারা গঠিত সামান্তরিকের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"1"},{"key":"c","text":"7"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HM1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 4) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 2\hat{i} + 3\hat{j}$ ও $\vec{B} = 1\hat{i} + 2\hat{j}$ দ্বারা গঠিত সামান্তরিকের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:HM1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ক্ষেত্রফল = $|\vec{A}\times\vec{B}| = |a_1b_2 - a_2b_1|$।
= |2×2 − 3×1| = 1।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** ক্রস গুণফলে বিয়োগ।
- **ঘ:** এটা ডট গুণফল।

> ত্রিভুজের ক্ষেত্রফল এর অর্ধেক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 3\hat{i} + 2\hat{j}$ ও $\vec{B} = 1\hat{i} + 4\hat{j}$ দ্বারা গঠিত সামান্তরিকের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"14"},{"key":"c","text":"5"},{"key":"d","text":"11"}]$j$::jsonb, 'engine:HM1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 4) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 3\hat{i} + 2\hat{j}$ ও $\vec{B} = 1\hat{i} + 4\hat{j}$ দ্বারা গঠিত সামান্তরিকের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:HM1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ক্ষেত্রফল = $|\vec{A}\times\vec{B}| = |a_1b_2 - a_2b_1|$।
= |3×4 − 2×1| = 10।

অন্যগুলো কেন নয়:
- **খ:** ক্রস গুণফলে বিয়োগ।
- **গ:** এটা ত্রিভুজের ক্ষেত্রফল।
- **ঘ:** এটা ডট গুণফল।

> ত্রিভুজের ক্ষেত্রফল এর অর্ধেক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 3\hat{i} + 1\hat{j}$ ও $\vec{B} = 1\hat{i} + 2\hat{j}$ দ্বারা গঠিত সামান্তরিকের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"10"},{"key":"c","text":"7"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 4) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 3\hat{i} + 1\hat{j}$ ও $\vec{B} = 1\hat{i} + 2\hat{j}$ দ্বারা গঠিত সামান্তরিকের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:HM1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ক্ষেত্রফল = $|\vec{A}\times\vec{B}| = |a_1b_2 - a_2b_1|$।
= |3×2 − 1×1| = 5।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **গ:** ক্রস গুণফলে বিয়োগ।

> ত্রিভুজের ক্ষেত্রফল এর অর্ধেক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 2\hat{i} + 2\hat{j}$ ও $\vec{B} = 2\hat{i} + 1\hat{j}$ দ্বারা গঠিত সামান্তরিকের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"2"},{"key":"c","text":"6"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 4) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 2\hat{i} + 2\hat{j}$ ও $\vec{B} = 2\hat{i} + 1\hat{j}$ দ্বারা গঠিত সামান্তরিকের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:HM1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ক্ষেত্রফল = $|\vec{A}\times\vec{B}| = |a_1b_2 - a_2b_1|$।
= |2×1 − 2×2| = 2।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** এটা ডট গুণফল।
- **ঘ:** এটা ত্রিভুজের ক্ষেত্রফল।

> ত্রিভুজের ক্ষেত্রফল এর অর্ধেক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 3\hat{i} + 3\hat{j}$ ও $\vec{B} = 2\hat{i} + 4\hat{j}$ দ্বারা গঠিত সামান্তরিকের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"18"},{"key":"b","text":"3"},{"key":"c","text":"6"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:HM1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 4) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 3\hat{i} + 3\hat{j}$ ও $\vec{B} = 2\hat{i} + 4\hat{j}$ দ্বারা গঠিত সামান্তরিকের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:HM1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ক্ষেত্রফল = $|\vec{A}\times\vec{B}| = |a_1b_2 - a_2b_1|$।
= |3×4 − 3×2| = 6।

অন্যগুলো কেন নয়:
- **ক:** এটা ডট গুণফল।
- **খ:** এটা ত্রিভুজের ক্ষেত্রফল।
- **ঘ:** A common slip value — recheck each step.

> ত্রিভুজের ক্ষেত্রফল এর অর্ধেক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 2\hat{i} + 3\hat{j}$ ও $\vec{B} = 1\hat{i} + 4\hat{j}$ দ্বারা গঠিত সামান্তরিকের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"11"},{"key":"b","text":"5"},{"key":"c","text":"14"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:HM1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 4) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 2\hat{i} + 3\hat{j}$ ও $\vec{B} = 1\hat{i} + 4\hat{j}$ দ্বারা গঠিত সামান্তরিকের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:HM1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ক্ষেত্রফল = $|\vec{A}\times\vec{B}| = |a_1b_2 - a_2b_1|$।
= |2×4 − 3×1| = 5।

অন্যগুলো কেন নয়:
- **ক:** ক্রস গুণফলে বিয়োগ।
- **গ:** এটা ডট গুণফল।
- **ঘ:** A common slip value — recheck each step.

> ত্রিভুজের ক্ষেত্রফল এর অর্ধেক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 2\hat{i} + 2\hat{j}$ ও $\vec{B} = 1\hat{i} + 2\hat{j}$ দ্বারা গঠিত সামান্তরিকের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"1"},{"key":"c","text":"4"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 4) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 2\hat{i} + 2\hat{j}$ ও $\vec{B} = 1\hat{i} + 2\hat{j}$ দ্বারা গঠিত সামান্তরিকের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:HM1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ক্ষেত্রফল = $|\vec{A}\times\vec{B}| = |a_1b_2 - a_2b_1|$।
= |2×2 − 2×1| = 2।

অন্যগুলো কেন নয়:
- **খ:** এটা ত্রিভুজের ক্ষেত্রফল।
- **গ:** A common slip value — recheck each step.
- **ঘ:** এটা ডট গুণফল।

> ত্রিভুজের ক্ষেত্রফল এর অর্ধেক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 2\hat{i} + 2\hat{j}$ ও $\vec{B} = 1\hat{i} + 4\hat{j}$ দ্বারা গঠিত সামান্তরিকের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"6"},{"key":"c","text":"12"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 4) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 2\hat{i} + 2\hat{j}$ ও $\vec{B} = 1\hat{i} + 4\hat{j}$ দ্বারা গঠিত সামান্তরিকের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:HM1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ক্ষেত্রফল = $|\vec{A}\times\vec{B}| = |a_1b_2 - a_2b_1|$।
= |2×4 − 2×1| = 6।

অন্যগুলো কেন নয়:
- **ক:** এটা ডট গুণফল।
- **গ:** A common slip value — recheck each step.
- **ঘ:** এটা ত্রিভুজের ক্ষেত্রফল।

> ত্রিভুজের ক্ষেত্রফল এর অর্ধেক।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.2.2.t002', pg_temp.tid('hmath1', 2, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.2.2.t002","topic":2,"level":2,"vars":{"a":{"set":[3,6,5,8]},"b":{"set":[4,8,12,6]}},"variants":[{"stems":["$\\vec{A} = {a}\\hat{i} + {b}\\hat{j}$ এর দিকে একক ভেক্টরের $\\hat{i}$ উপাংশ কত?"],"answer":"a/sqrt(a*a+b*b)","format":"frac","positive":true,"distractors":[{"expr":"b/sqrt(a*a+b*b)","why":"এটা ĵ উপাংশ।"},{"expr":"a/(a+b)","why":"মান দিয়ে ভাগ।"},{"expr":"1/sqrt(a*a+b*b)","why":"a দিয়ে গুণ।"}],"solution":["|A| = √{=a*a+b*b} = {=sqrt(a*a+b*b)}।","î উপাংশ = {a}/{=sqrt(a*a+b*b)} = {=a/sqrt(a*a+b*b)|frac}।"]}],"concept":["একক ভেক্টর = ভেক্টর/মান।"],"constraints":["sqrt(a*a+b*b) == floor(sqrt(a*a+b*b))"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 6\hat{i} + 8\hat{j}$ এর দিকে একক ভেক্টরের $\hat{i}$ উপাংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{4}{5}$"},{"key":"b","text":"$\\frac{3}{5}$"},{"key":"c","text":"$\\frac{1}{10}$"},{"key":"d","text":"$\\frac{3}{7}$"}]$j$::jsonb, 'engine:HM1.2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 2) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 6\hat{i} + 8\hat{j}$ এর দিকে একক ভেক্টরের $\hat{i}$ উপাংশ কত?$j$ and x.source_note = 'engine:HM1.2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$|A| = √100 = 10।
î উপাংশ = 6/10 = $\frac{3}{5}$।

অন্যগুলো কেন নয়:
- **ক:** এটা ĵ উপাংশ।
- **গ:** a দিয়ে গুণ।
- **ঘ:** মান দিয়ে ভাগ।

> একক ভেক্টর = ভেক্টর/মান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 3\hat{i} + 4\hat{j}$ এর দিকে একক ভেক্টরের $\hat{i}$ উপাংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{4}{5}$"},{"key":"b","text":"$\\frac{3}{7}$"},{"key":"c","text":"$\\frac{1}{5}$"},{"key":"d","text":"$\\frac{3}{5}$"}]$j$::jsonb, 'engine:HM1.2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 2) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 3\hat{i} + 4\hat{j}$ এর দিকে একক ভেক্টরের $\hat{i}$ উপাংশ কত?$j$ and x.source_note = 'engine:HM1.2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$|A| = √25 = 5।
î উপাংশ = 3/5 = $\frac{3}{5}$।

অন্যগুলো কেন নয়:
- **ক:** এটা ĵ উপাংশ।
- **খ:** মান দিয়ে ভাগ।
- **গ:** a দিয়ে গুণ।

> একক ভেক্টর = ভেক্টর/মান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 8\hat{i} + 6\hat{j}$ এর দিকে একক ভেক্টরের $\hat{i}$ উপাংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{4}{7}$"},{"key":"b","text":"$\\frac{3}{5}$"},{"key":"c","text":"$\\frac{1}{10}$"},{"key":"d","text":"$\\frac{4}{5}$"}]$j$::jsonb, 'engine:HM1.2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 2) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 8\hat{i} + 6\hat{j}$ এর দিকে একক ভেক্টরের $\hat{i}$ উপাংশ কত?$j$ and x.source_note = 'engine:HM1.2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$|A| = √100 = 10।
î উপাংশ = 8/10 = $\frac{4}{5}$।

অন্যগুলো কেন নয়:
- **ক:** মান দিয়ে ভাগ।
- **খ:** এটা ĵ উপাংশ।
- **গ:** a দিয়ে গুণ।

> একক ভেক্টর = ভেক্টর/মান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 6\hat{i} + 8\hat{j}$ এর দিকে একক ভেক্টরের $\hat{i}$ উপাংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{10}$"},{"key":"b","text":"$\\frac{3}{7}$"},{"key":"c","text":"$\\frac{3}{5}$"},{"key":"d","text":"$\\frac{4}{5}$"}]$j$::jsonb, 'engine:HM1.2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 2) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 6\hat{i} + 8\hat{j}$ এর দিকে একক ভেক্টরের $\hat{i}$ উপাংশ কত?$j$ and x.source_note = 'engine:HM1.2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$|A| = √100 = 10।
î উপাংশ = 6/10 = $\frac{3}{5}$।

অন্যগুলো কেন নয়:
- **ক:** a দিয়ে গুণ।
- **খ:** মান দিয়ে ভাগ।
- **ঘ:** এটা ĵ উপাংশ।

> একক ভেক্টর = ভেক্টর/মান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 6\hat{i} + 8\hat{j}$ এর দিকে একক ভেক্টরের $\hat{i}$ উপাংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{4}{5}$"},{"key":"b","text":"$\\frac{3}{7}$"},{"key":"c","text":"$\\frac{1}{10}$"},{"key":"d","text":"$\\frac{3}{5}$"}]$j$::jsonb, 'engine:HM1.2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 2) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 6\hat{i} + 8\hat{j}$ এর দিকে একক ভেক্টরের $\hat{i}$ উপাংশ কত?$j$ and x.source_note = 'engine:HM1.2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$|A| = √100 = 10।
î উপাংশ = 6/10 = $\frac{3}{5}$।

অন্যগুলো কেন নয়:
- **ক:** এটা ĵ উপাংশ।
- **খ:** মান দিয়ে ভাগ।
- **গ:** a দিয়ে গুণ।

> একক ভেক্টর = ভেক্টর/মান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 8\hat{i} + 6\hat{j}$ এর দিকে একক ভেক্টরের $\hat{i}$ উপাংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{10}$"},{"key":"b","text":"$\\frac{4}{7}$"},{"key":"c","text":"$\\frac{3}{5}$"},{"key":"d","text":"$\\frac{4}{5}$"}]$j$::jsonb, 'engine:HM1.2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 2) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 8\hat{i} + 6\hat{j}$ এর দিকে একক ভেক্টরের $\hat{i}$ উপাংশ কত?$j$ and x.source_note = 'engine:HM1.2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$|A| = √100 = 10।
î উপাংশ = 8/10 = $\frac{4}{5}$।

অন্যগুলো কেন নয়:
- **ক:** a দিয়ে গুণ।
- **খ:** মান দিয়ে ভাগ।
- **গ:** এটা ĵ উপাংশ।

> একক ভেক্টর = ভেক্টর/মান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 3\hat{i} + 4\hat{j}$ এর দিকে একক ভেক্টরের $\hat{i}$ উপাংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{3}{5}$"},{"key":"b","text":"$\\frac{3}{7}$"},{"key":"c","text":"$\\frac{4}{5}$"},{"key":"d","text":"$\\frac{1}{5}$"}]$j$::jsonb, 'engine:HM1.2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 2) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 3\hat{i} + 4\hat{j}$ এর দিকে একক ভেক্টরের $\hat{i}$ উপাংশ কত?$j$ and x.source_note = 'engine:HM1.2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$|A| = √25 = 5।
î উপাংশ = 3/5 = $\frac{3}{5}$।

অন্যগুলো কেন নয়:
- **খ:** মান দিয়ে ভাগ।
- **গ:** এটা ĵ উপাংশ।
- **ঘ:** a দিয়ে গুণ।

> একক ভেক্টর = ভেক্টর/মান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 6\hat{i} + 8\hat{j}$ এর দিকে একক ভেক্টরের $\hat{i}$ উপাংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{4}{5}$"},{"key":"b","text":"$\\frac{1}{10}$"},{"key":"c","text":"$\\frac{3}{5}$"},{"key":"d","text":"$\\frac{3}{7}$"}]$j$::jsonb, 'engine:HM1.2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 2) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 6\hat{i} + 8\hat{j}$ এর দিকে একক ভেক্টরের $\hat{i}$ উপাংশ কত?$j$ and x.source_note = 'engine:HM1.2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$|A| = √100 = 10।
î উপাংশ = 6/10 = $\frac{3}{5}$।

অন্যগুলো কেন নয়:
- **ক:** এটা ĵ উপাংশ।
- **খ:** a দিয়ে গুণ।
- **ঘ:** মান দিয়ে ভাগ।

> একক ভেক্টর = ভেক্টর/মান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 3\hat{i} + 4\hat{j}$ এর দিকে একক ভেক্টরের $\hat{i}$ উপাংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{5}$"},{"key":"b","text":"$\\frac{3}{7}$"},{"key":"c","text":"$\\frac{4}{5}$"},{"key":"d","text":"$\\frac{3}{5}$"}]$j$::jsonb, 'engine:HM1.2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 2) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 3\hat{i} + 4\hat{j}$ এর দিকে একক ভেক্টরের $\hat{i}$ উপাংশ কত?$j$ and x.source_note = 'engine:HM1.2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$|A| = √25 = 5।
î উপাংশ = 3/5 = $\frac{3}{5}$।

অন্যগুলো কেন নয়:
- **ক:** a দিয়ে গুণ।
- **খ:** মান দিয়ে ভাগ।
- **গ:** এটা ĵ উপাংশ।

> একক ভেক্টর = ভেক্টর/মান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 3\hat{i} + 4\hat{j}$ এর দিকে একক ভেক্টরের $\hat{i}$ উপাংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{3}{7}$"},{"key":"b","text":"$\\frac{1}{5}$"},{"key":"c","text":"$\\frac{3}{5}$"},{"key":"d","text":"$\\frac{4}{5}$"}]$j$::jsonb, 'engine:HM1.2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 2) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 3\hat{i} + 4\hat{j}$ এর দিকে একক ভেক্টরের $\hat{i}$ উপাংশ কত?$j$ and x.source_note = 'engine:HM1.2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$|A| = √25 = 5।
î উপাংশ = 3/5 = $\frac{3}{5}$।

অন্যগুলো কেন নয়:
- **ক:** মান দিয়ে ভাগ।
- **খ:** a দিয়ে গুণ।
- **ঘ:** এটা ĵ উপাংশ।

> একক ভেক্টর = ভেক্টর/মান।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.2.3.t003', pg_temp.tid('hmath1', 2, 3), 'template', 3, 'board', 'bn', $j${"kind":"template","id":"HM1.2.3.t003","topic":3,"level":3,"vars":{"a":{"set":[1,2,3]},"b":{"set":[1,2]},"c":{"set":[2,3]}},"variants":[{"stems":["$\\vec{A} = {a}\\hat{i} + {b}\\hat{j} + {c}\\hat{k}$ এর উপর $\\vec{B} = \\hat{i} + \\hat{j} + \\hat{k}$ এর অভিক্ষেপ (স্কেলার) কত?"],"answer":"(a+b+c)/sqrt(a*a+b*b+c*c)","format":"exact","positive":true,"distractors":[{"expr":"(a+b+c)/sqrt(3)","why":"যার উপর অভিক্ষেপ সেই ভেক্টরের মান দিয়ে ভাগ।"},{"expr":"a+b+c","why":"মান দিয়ে ভাগ।"},{"expr":"(a+b+c)/(a*a+b*b+c*c)","why":"বর্গমূল।"}],"solution":["অভিক্ষেপ $= \\frac{\\vec{A}\\cdot\\vec{B}}{|\\vec{A}|}$।","= {=a+b+c}/√{=a*a+b*b+c*c} = {=(a+b+c)/sqrt(a*a+b*b+c*c)|exact}।"]}],"concept":["B এর উপর A এর অভিক্ষেপ = A·B/|B|।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 2\hat{i} + 2\hat{j} + 3\hat{k}$ এর উপর $\vec{B} = \hat{i} + \hat{j} + \hat{k}$ এর অভিক্ষেপ (স্কেলার) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$\\frac{7}{17}$"},{"key":"b","text":"$\\frac{7\\sqrt{17}}{17}$"},{"key":"c","text":"$\\frac{7\\sqrt{3}}{3}$"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:HM1.2.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 2\hat{i} + 2\hat{j} + 3\hat{k}$ এর উপর $\vec{B} = \hat{i} + \hat{j} + \hat{k}$ এর অভিক্ষেপ (স্কেলার) কত?$j$ and x.source_note = 'engine:HM1.2.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$অভিক্ষেপ $= \frac{\vec{A}\cdot\vec{B}}{|\vec{A}|}$।
= 7/√17 = $\frac{7\sqrt{17}}{17}$।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল।
- **গ:** যার উপর অভিক্ষেপ সেই ভেক্টরের মান দিয়ে ভাগ।
- **ঘ:** মান দিয়ে ভাগ।

> B এর উপর A এর অভিক্ষেপ = A·B/|B|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 1\hat{i} + 2\hat{j} + 2\hat{k}$ এর উপর $\vec{B} = \hat{i} + \hat{j} + \hat{k}$ এর অভিক্ষেপ (স্কেলার) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$\\frac{5}{3}$"},{"key":"b","text":"$\\frac{5}{9}$"},{"key":"c","text":"5"},{"key":"d","text":"$\\frac{5\\sqrt{3}}{3}$"}]$j$::jsonb, 'engine:HM1.2.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 1\hat{i} + 2\hat{j} + 2\hat{k}$ এর উপর $\vec{B} = \hat{i} + \hat{j} + \hat{k}$ এর অভিক্ষেপ (স্কেলার) কত?$j$ and x.source_note = 'engine:HM1.2.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অভিক্ষেপ $= \frac{\vec{A}\cdot\vec{B}}{|\vec{A}|}$।
= 5/√9 = $\frac{5}{3}$।

অন্যগুলো কেন নয়:
- **খ:** বর্গমূল।
- **গ:** মান দিয়ে ভাগ।
- **ঘ:** যার উপর অভিক্ষেপ সেই ভেক্টরের মান দিয়ে ভাগ।

> B এর উপর A এর অভিক্ষেপ = A·B/|B|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 3\hat{i} + 1\hat{j} + 2\hat{k}$ এর উপর $\vec{B} = \hat{i} + \hat{j} + \hat{k}$ এর অভিক্ষেপ (স্কেলার) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$\\frac{3}{7}$"},{"key":"b","text":"$2\\sqrt{3}$"},{"key":"c","text":"6"},{"key":"d","text":"$\\frac{3\\sqrt{14}}{7}$"}]$j$::jsonb, 'engine:HM1.2.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 3\hat{i} + 1\hat{j} + 2\hat{k}$ এর উপর $\vec{B} = \hat{i} + \hat{j} + \hat{k}$ এর অভিক্ষেপ (স্কেলার) কত?$j$ and x.source_note = 'engine:HM1.2.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$অভিক্ষেপ $= \frac{\vec{A}\cdot\vec{B}}{|\vec{A}|}$।
= 6/√14 = $\frac{3\sqrt{14}}{7}$।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল।
- **খ:** যার উপর অভিক্ষেপ সেই ভেক্টরের মান দিয়ে ভাগ।
- **গ:** মান দিয়ে ভাগ।

> B এর উপর A এর অভিক্ষেপ = A·B/|B|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 1\hat{i} + 1\hat{j} + 2\hat{k}$ এর উপর $\vec{B} = \hat{i} + \hat{j} + \hat{k}$ এর অভিক্ষেপ (স্কেলার) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$\\frac{2}{3}$"},{"key":"b","text":"$\\frac{4\\sqrt{3}}{3}$"},{"key":"c","text":"$\\frac{2\\sqrt{6}}{3}$"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM1.2.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 1\hat{i} + 1\hat{j} + 2\hat{k}$ এর উপর $\vec{B} = \hat{i} + \hat{j} + \hat{k}$ এর অভিক্ষেপ (স্কেলার) কত?$j$ and x.source_note = 'engine:HM1.2.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$অভিক্ষেপ $= \frac{\vec{A}\cdot\vec{B}}{|\vec{A}|}$।
= 4/√6 = $\frac{2\sqrt{6}}{3}$।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল।
- **খ:** যার উপর অভিক্ষেপ সেই ভেক্টরের মান দিয়ে ভাগ।
- **ঘ:** মান দিয়ে ভাগ।

> B এর উপর A এর অভিক্ষেপ = A·B/|B|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 3\hat{i} + 2\hat{j} + 2\hat{k}$ এর উপর $\vec{B} = \hat{i} + \hat{j} + \hat{k}$ এর অভিক্ষেপ (স্কেলার) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$\\frac{7\\sqrt{17}}{17}$"},{"key":"b","text":"7"},{"key":"c","text":"$\\frac{7}{17}$"},{"key":"d","text":"$\\frac{7\\sqrt{3}}{3}$"}]$j$::jsonb, 'engine:HM1.2.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 3\hat{i} + 2\hat{j} + 2\hat{k}$ এর উপর $\vec{B} = \hat{i} + \hat{j} + \hat{k}$ এর অভিক্ষেপ (স্কেলার) কত?$j$ and x.source_note = 'engine:HM1.2.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অভিক্ষেপ $= \frac{\vec{A}\cdot\vec{B}}{|\vec{A}|}$।
= 7/√17 = $\frac{7\sqrt{17}}{17}$।

অন্যগুলো কেন নয়:
- **খ:** মান দিয়ে ভাগ।
- **গ:** বর্গমূল।
- **ঘ:** যার উপর অভিক্ষেপ সেই ভেক্টরের মান দিয়ে ভাগ।

> B এর উপর A এর অভিক্ষেপ = A·B/|B|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 1\hat{i} + 1\hat{j} + 3\hat{k}$ এর উপর $\vec{B} = \hat{i} + \hat{j} + \hat{k}$ এর অভিক্ষেপ (স্কেলার) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$\\frac{5\\sqrt{11}}{11}$"},{"key":"b","text":"$\\frac{5\\sqrt{3}}{3}$"},{"key":"c","text":"$\\frac{5}{11}$"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM1.2.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 1\hat{i} + 1\hat{j} + 3\hat{k}$ এর উপর $\vec{B} = \hat{i} + \hat{j} + \hat{k}$ এর অভিক্ষেপ (স্কেলার) কত?$j$ and x.source_note = 'engine:HM1.2.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অভিক্ষেপ $= \frac{\vec{A}\cdot\vec{B}}{|\vec{A}|}$।
= 5/√11 = $\frac{5\sqrt{11}}{11}$।

অন্যগুলো কেন নয়:
- **খ:** যার উপর অভিক্ষেপ সেই ভেক্টরের মান দিয়ে ভাগ।
- **গ:** বর্গমূল।
- **ঘ:** মান দিয়ে ভাগ।

> B এর উপর A এর অভিক্ষেপ = A·B/|B|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 3\hat{i} + 1\hat{j} + 3\hat{k}$ এর উপর $\vec{B} = \hat{i} + \hat{j} + \hat{k}$ এর অভিক্ষেপ (স্কেলার) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$\\frac{7}{19}$"},{"key":"b","text":"7"},{"key":"c","text":"$\\frac{7\\sqrt{19}}{19}$"},{"key":"d","text":"$\\frac{7\\sqrt{3}}{3}$"}]$j$::jsonb, 'engine:HM1.2.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 3\hat{i} + 1\hat{j} + 3\hat{k}$ এর উপর $\vec{B} = \hat{i} + \hat{j} + \hat{k}$ এর অভিক্ষেপ (স্কেলার) কত?$j$ and x.source_note = 'engine:HM1.2.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$অভিক্ষেপ $= \frac{\vec{A}\cdot\vec{B}}{|\vec{A}|}$।
= 7/√19 = $\frac{7\sqrt{19}}{19}$।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল।
- **খ:** মান দিয়ে ভাগ।
- **ঘ:** যার উপর অভিক্ষেপ সেই ভেক্টরের মান দিয়ে ভাগ।

> B এর উপর A এর অভিক্ষেপ = A·B/|B|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 1\hat{i} + 1\hat{j} + 2\hat{k}$ এর উপর $\vec{B} = \hat{i} + \hat{j} + \hat{k}$ এর অভিক্ষেপ (স্কেলার) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$\\frac{4\\sqrt{3}}{3}$"},{"key":"b","text":"4"},{"key":"c","text":"$\\frac{2}{3}$"},{"key":"d","text":"$\\frac{2\\sqrt{6}}{3}$"}]$j$::jsonb, 'engine:HM1.2.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 1\hat{i} + 1\hat{j} + 2\hat{k}$ এর উপর $\vec{B} = \hat{i} + \hat{j} + \hat{k}$ এর অভিক্ষেপ (স্কেলার) কত?$j$ and x.source_note = 'engine:HM1.2.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$অভিক্ষেপ $= \frac{\vec{A}\cdot\vec{B}}{|\vec{A}|}$।
= 4/√6 = $\frac{2\sqrt{6}}{3}$।

অন্যগুলো কেন নয়:
- **ক:** যার উপর অভিক্ষেপ সেই ভেক্টরের মান দিয়ে ভাগ।
- **খ:** মান দিয়ে ভাগ।
- **গ:** বর্গমূল।

> B এর উপর A এর অভিক্ষেপ = A·B/|B|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 2\hat{i} + 1\hat{j} + 3\hat{k}$ এর উপর $\vec{B} = \hat{i} + \hat{j} + \hat{k}$ এর অভিক্ষেপ (স্কেলার) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$\\frac{3\\sqrt{14}}{7}$"},{"key":"b","text":"$\\frac{3}{7}$"},{"key":"c","text":"$2\\sqrt{3}$"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM1.2.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 2\hat{i} + 1\hat{j} + 3\hat{k}$ এর উপর $\vec{B} = \hat{i} + \hat{j} + \hat{k}$ এর অভিক্ষেপ (স্কেলার) কত?$j$ and x.source_note = 'engine:HM1.2.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অভিক্ষেপ $= \frac{\vec{A}\cdot\vec{B}}{|\vec{A}|}$।
= 6/√14 = $\frac{3\sqrt{14}}{7}$।

অন্যগুলো কেন নয়:
- **খ:** বর্গমূল।
- **গ:** যার উপর অভিক্ষেপ সেই ভেক্টরের মান দিয়ে ভাগ।
- **ঘ:** মান দিয়ে ভাগ।

> B এর উপর A এর অভিক্ষেপ = A·B/|B|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 1\hat{i} + 1\hat{j} + 2\hat{k}$ এর উপর $\vec{B} = \hat{i} + \hat{j} + \hat{k}$ এর অভিক্ষেপ (স্কেলার) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$\\frac{2}{3}$"},{"key":"b","text":"$\\frac{2\\sqrt{6}}{3}$"},{"key":"c","text":"$\\frac{4\\sqrt{3}}{3}$"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM1.2.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 1\hat{i} + 1\hat{j} + 2\hat{k}$ এর উপর $\vec{B} = \hat{i} + \hat{j} + \hat{k}$ এর অভিক্ষেপ (স্কেলার) কত?$j$ and x.source_note = 'engine:HM1.2.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$অভিক্ষেপ $= \frac{\vec{A}\cdot\vec{B}}{|\vec{A}|}$।
= 4/√6 = $\frac{2\sqrt{6}}{3}$।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল।
- **গ:** যার উপর অভিক্ষেপ সেই ভেক্টরের মান দিয়ে ভাগ।
- **ঘ:** মান দিয়ে ভাগ।

> B এর উপর A এর অভিক্ষেপ = A·B/|B|।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.2.1.t001', pg_temp.tid('hmath1', 2, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.2.1.t001","topic":1,"level":2,"vars":{"p":{"set":[-3,-2,-1,1,2,3,4]},"q":{"set":[-3,-2,-1,1,2,3,4]},"u":{"set":[-3,-2,-1,1,2,3,4]},"w":{"set":[-3,-2,-1,1,2,3,4]}},"variants":[{"stems":["P({p}, {q}) ও Q({u}, {w}) বিন্দুর অবস্থান ভেক্টর দেওয়া আছে। $\\overrightarrow{PQ}$ এর মান কত?"],"answer":"sqrt((u-p)^2+(w-q)^2)","format":"surd","positive":true,"distractors":[{"expr":"sqrt((u+p)^2+(w+q)^2)","why":"PQ = Q − P।"},{"expr":"abs(u-p)+abs(w-q)","why":"বর্গের যোগফলের বর্গমূল।"},{"expr":"(u-p)^2+(w-q)^2","why":"বর্গমূল নাও।"}],"solution":["PQ = ({=u-p})î + ({=w-q})ĵ।","মান = √{=(u-p)^2+(w-q)^2}।"]}],"concept":["$\\overrightarrow{PQ}$ = Q এর অবস্থান ভেক্টর − P এর অবস্থান ভেক্টর।"],"constraints":["(u-p)^2+(w-q)^2 > 0"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P(2, −1) ও Q(3, −1) বিন্দুর অবস্থান ভেক্টর দেওয়া আছে। $\overrightarrow{PQ}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"1"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM1.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 1) and not exists (select 1 from questions x where x.body = $j$P(2, −1) ও Q(3, −1) বিন্দুর অবস্থান ভেক্টর দেওয়া আছে। $\overrightarrow{PQ}$ এর মান কত?$j$ and x.source_note = 'engine:HM1.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$PQ = (1)î + (0)ĵ।
মান = √1।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> $\overrightarrow{PQ}$ = Q এর অবস্থান ভেক্টর − P এর অবস্থান ভেক্টর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P(−3, 3) ও Q(2, 3) বিন্দুর অবস্থান ভেক্টর দেওয়া আছে। $\overrightarrow{PQ}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"10"},{"key":"c","text":"$\\frac{5}{2}$"},{"key":"d","text":"25"}]$j$::jsonb, 'engine:HM1.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 1) and not exists (select 1 from questions x where x.body = $j$P(−3, 3) ও Q(2, 3) বিন্দুর অবস্থান ভেক্টর দেওয়া আছে। $\overrightarrow{PQ}$ এর মান কত?$j$ and x.source_note = 'engine:HM1.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$PQ = (5)î + (0)ĵ।
মান = √25।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** বর্গমূল নাও।

> $\overrightarrow{PQ}$ = Q এর অবস্থান ভেক্টর − P এর অবস্থান ভেক্টর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P(2, −1) ও Q(2, 1) বিন্দুর অবস্থান ভেক্টর দেওয়া আছে। $\overrightarrow{PQ}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"1"},{"key":"c","text":"4"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM1.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 1) and not exists (select 1 from questions x where x.body = $j$P(2, −1) ও Q(2, 1) বিন্দুর অবস্থান ভেক্টর দেওয়া আছে। $\overrightarrow{PQ}$ এর মান কত?$j$ and x.source_note = 'engine:HM1.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$PQ = (0)î + (2)ĵ।
মান = √4।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **গ:** PQ = Q − P।

> $\overrightarrow{PQ}$ = Q এর অবস্থান ভেক্টর − P এর অবস্থান ভেক্টর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P(−1, 3) ও Q(2, 4) বিন্দুর অবস্থান ভেক্টর দেওয়া আছে। $\overrightarrow{PQ}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"10"},{"key":"c","text":"$\\sqrt{10}$"},{"key":"d","text":"$5\\sqrt{2}$"}]$j$::jsonb, 'engine:HM1.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 1) and not exists (select 1 from questions x where x.body = $j$P(−1, 3) ও Q(2, 4) বিন্দুর অবস্থান ভেক্টর দেওয়া আছে। $\overrightarrow{PQ}$ এর মান কত?$j$ and x.source_note = 'engine:HM1.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$PQ = (3)î + (1)ĵ।
মান = √10।

অন্যগুলো কেন নয়:
- **ক:** বর্গের যোগফলের বর্গমূল।
- **খ:** বর্গমূল নাও।
- **ঘ:** PQ = Q − P।

> $\overrightarrow{PQ}$ = Q এর অবস্থান ভেক্টর − P এর অবস্থান ভেক্টর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P(3, 1) ও Q(4, −2) বিন্দুর অবস্থান ভেক্টর দেওয়া আছে। $\overrightarrow{PQ}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$5\\sqrt{2}$"},{"key":"b","text":"$\\sqrt{10}$"},{"key":"c","text":"4"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:HM1.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 1) and not exists (select 1 from questions x where x.body = $j$P(3, 1) ও Q(4, −2) বিন্দুর অবস্থান ভেক্টর দেওয়া আছে। $\overrightarrow{PQ}$ এর মান কত?$j$ and x.source_note = 'engine:HM1.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$PQ = (1)î + (−3)ĵ।
মান = √10।

অন্যগুলো কেন নয়:
- **ক:** PQ = Q − P।
- **গ:** বর্গের যোগফলের বর্গমূল।
- **ঘ:** বর্গমূল নাও।

> $\overrightarrow{PQ}$ = Q এর অবস্থান ভেক্টর − P এর অবস্থান ভেক্টর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P(3, −3) ও Q(3, 2) বিন্দুর অবস্থান ভেক্টর দেওয়া আছে। $\overrightarrow{PQ}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"25"},{"key":"b","text":"$\\frac{5}{2}$"},{"key":"c","text":"10"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM1.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 1) and not exists (select 1 from questions x where x.body = $j$P(3, −3) ও Q(3, 2) বিন্দুর অবস্থান ভেক্টর দেওয়া আছে। $\overrightarrow{PQ}$ এর মান কত?$j$ and x.source_note = 'engine:HM1.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$PQ = (0)î + (5)ĵ।
মান = √25।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নাও।
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> $\overrightarrow{PQ}$ = Q এর অবস্থান ভেক্টর − P এর অবস্থান ভেক্টর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P(−2, 2) ও Q(1, 2) বিন্দুর অবস্থান ভেক্টর দেওয়া আছে। $\overrightarrow{PQ}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"$\\frac{3}{2}$"},{"key":"c","text":"9"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM1.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 1) and not exists (select 1 from questions x where x.body = $j$P(−2, 2) ও Q(1, 2) বিন্দুর অবস্থান ভেক্টর দেওয়া আছে। $\overrightarrow{PQ}$ এর মান কত?$j$ and x.source_note = 'engine:HM1.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$PQ = (3)î + (0)ĵ।
মান = √9।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **গ:** বর্গমূল নাও।

> $\overrightarrow{PQ}$ = Q এর অবস্থান ভেক্টর − P এর অবস্থান ভেক্টর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P(−1, −1) ও Q(2, 3) বিন্দুর অবস্থান ভেক্টর দেওয়া আছে। $\overrightarrow{PQ}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"25"},{"key":"b","text":"7"},{"key":"c","text":"5"},{"key":"d","text":"$\\sqrt{5}$"}]$j$::jsonb, 'engine:HM1.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 1) and not exists (select 1 from questions x where x.body = $j$P(−1, −1) ও Q(2, 3) বিন্দুর অবস্থান ভেক্টর দেওয়া আছে। $\overrightarrow{PQ}$ এর মান কত?$j$ and x.source_note = 'engine:HM1.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$PQ = (3)î + (4)ĵ।
মান = √25।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নাও।
- **খ:** বর্গের যোগফলের বর্গমূল।
- **ঘ:** PQ = Q − P।

> $\overrightarrow{PQ}$ = Q এর অবস্থান ভেক্টর − P এর অবস্থান ভেক্টর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P(−3, 3) ও Q(−2, 3) বিন্দুর অবস্থান ভেক্টর দেওয়া আছে। $\overrightarrow{PQ}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"2"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM1.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 1) and not exists (select 1 from questions x where x.body = $j$P(−3, 3) ও Q(−2, 3) বিন্দুর অবস্থান ভেক্টর দেওয়া আছে। $\overrightarrow{PQ}$ এর মান কত?$j$ and x.source_note = 'engine:HM1.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$PQ = (1)î + (0)ĵ।
মান = √1।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> $\overrightarrow{PQ}$ = Q এর অবস্থান ভেক্টর − P এর অবস্থান ভেক্টর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P(1, −3) ও Q(4, 1) বিন্দুর অবস্থান ভেক্টর দেওয়া আছে। $\overrightarrow{PQ}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"25"},{"key":"b","text":"10"},{"key":"c","text":"5"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:HM1.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 1) and not exists (select 1 from questions x where x.body = $j$P(1, −3) ও Q(4, 1) বিন্দুর অবস্থান ভেক্টর দেওয়া আছে। $\overrightarrow{PQ}$ এর মান কত?$j$ and x.source_note = 'engine:HM1.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$PQ = (3)î + (4)ĵ।
মান = √25।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নাও।
- **খ:** A common slip value — recheck each step.
- **ঘ:** বর্গের যোগফলের বর্গমূল।

> $\overrightarrow{PQ}$ = Q এর অবস্থান ভেক্টর − P এর অবস্থান ভেক্টর।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.2.3.p001', pg_temp.tid('hmath1', 2, 3), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HM1.2.3.p001","topic":3,"level":2,"stems":{"pick_true":["ভেক্টর গুণন সম্পর্কে কোনটি সঠিক?"],"pick_false":["ভেক্টর গুণন সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"$\\vec{A}\\cdot\\vec{B} = \\vec{B}\\cdot\\vec{A}$","why":"ডট গুণন বিনিময়যোগ্য।"},{"text":"$\\vec{A}\\times\\vec{B} = -\\vec{B}\\times\\vec{A}$","why":"ক্রস গুণন বিনিময়যোগ্য নয়।"},{"text":"$\\hat{i}\\times\\hat{j} = \\hat{k}$","why":"ডানহাতি পদ্ধতি।"},{"text":"$\\vec{A}\\times\\vec{A} = \\vec{0}$","why":"sin 0 = 0।"}],"false":[{"text":"$\\hat{i}\\cdot\\hat{i} = 0$","why":"= 1।"},{"text":"$\\hat{j}\\times\\hat{i} = \\hat{k}$","why":"= −k̂।"},{"text":"$\\vec{A}\\times\\vec{B} = \\vec{B}\\times\\vec{A}$","why":"চিহ্ন উল্টায়।"},{"text":"দুটি সমান্তরাল ভেক্টরের ডট গুণফল শূন্য।","why":"লম্ব হলে শূন্য।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর গুণন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দুটি সমান্তরাল ভেক্টরের ডট গুণফল শূন্য।"},{"key":"b","text":"$\\vec{A}\\times\\vec{B} = \\vec{B}\\times\\vec{A}$"},{"key":"c","text":"$\\hat{j}\\times\\hat{i} = \\hat{k}$"},{"key":"d","text":"$\\vec{A}\\cdot\\vec{B} = \\vec{B}\\cdot\\vec{A}$"}]$j$::jsonb, 'engine:HM1.2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$ভেক্টর গুণন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.2.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: ডট গুণন বিনিময়যোগ্য।

অন্যগুলো কেন নয়:
- **ক:** False: লম্ব হলে শূন্য।
- **খ:** False: চিহ্ন উল্টায়।
- **গ:** False: = −k̂।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর গুণন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\vec{A}\\times\\vec{B} = \\vec{B}\\times\\vec{A}$"},{"key":"b","text":"$\\vec{A}\\cdot\\vec{B} = \\vec{B}\\cdot\\vec{A}$"},{"key":"c","text":"$\\hat{i}\\cdot\\hat{i} = 0$"},{"key":"d","text":"$\\hat{j}\\times\\hat{i} = \\hat{k}$"}]$j$::jsonb, 'engine:HM1.2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$ভেক্টর গুণন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.2.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: ডট গুণন বিনিময়যোগ্য।

অন্যগুলো কেন নয়:
- **ক:** False: চিহ্ন উল্টায়।
- **গ:** False: = 1।
- **ঘ:** False: = −k̂।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর গুণন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দুটি সমান্তরাল ভেক্টরের ডট গুণফল শূন্য।"},{"key":"b","text":"$\\hat{i}\\cdot\\hat{i} = 0$"},{"key":"c","text":"$\\vec{A}\\times\\vec{B} = -\\vec{B}\\times\\vec{A}$"},{"key":"d","text":"$\\hat{j}\\times\\hat{i} = \\hat{k}$"}]$j$::jsonb, 'engine:HM1.2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$ভেক্টর গুণন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.2.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: ক্রস গুণন বিনিময়যোগ্য নয়।

অন্যগুলো কেন নয়:
- **ক:** False: লম্ব হলে শূন্য।
- **খ:** False: = 1।
- **ঘ:** False: = −k̂।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর গুণন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\vec{A}\\times\\vec{B} = \\vec{B}\\times\\vec{A}$"},{"key":"b","text":"$\\hat{j}\\times\\hat{i} = \\hat{k}$"},{"key":"c","text":"$\\vec{A}\\times\\vec{A} = \\vec{0}$"},{"key":"d","text":"$\\hat{i}\\cdot\\hat{i} = 0$"}]$j$::jsonb, 'engine:HM1.2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$ভেক্টর গুণন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.2.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: sin 0 = 0।

অন্যগুলো কেন নয়:
- **ক:** False: চিহ্ন উল্টায়।
- **খ:** False: = −k̂।
- **ঘ:** False: = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর গুণন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\vec{A}\\times\\vec{B} = -\\vec{B}\\times\\vec{A}$"},{"key":"b","text":"$\\hat{i}\\cdot\\hat{i} = 0$"},{"key":"c","text":"$\\vec{A}\\times\\vec{B} = \\vec{B}\\times\\vec{A}$"},{"key":"d","text":"$\\hat{j}\\times\\hat{i} = \\hat{k}$"}]$j$::jsonb, 'engine:HM1.2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$ভেক্টর গুণন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.2.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: ক্রস গুণন বিনিময়যোগ্য নয়।

অন্যগুলো কেন নয়:
- **খ:** False: = 1।
- **গ:** False: চিহ্ন উল্টায়।
- **ঘ:** False: = −k̂।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর গুণন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\vec{A}\\times\\vec{A} = \\vec{0}$"},{"key":"b","text":"$\\hat{i}\\times\\hat{j} = \\hat{k}$"},{"key":"c","text":"$\\vec{A}\\cdot\\vec{B} = \\vec{B}\\cdot\\vec{A}$"},{"key":"d","text":"$\\hat{j}\\times\\hat{i} = \\hat{k}$"}]$j$::jsonb, 'engine:HM1.2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$ভেক্টর গুণন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.2.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: = −k̂।

অন্যগুলো কেন নয়:
- **ক:** True: sin 0 = 0।
- **খ:** True: ডানহাতি পদ্ধতি।
- **গ:** True: ডট গুণন বিনিময়যোগ্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর গুণন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\hat{j}\\times\\hat{i} = \\hat{k}$"},{"key":"b","text":"দুটি সমান্তরাল ভেক্টরের ডট গুণফল শূন্য।"},{"key":"c","text":"$\\vec{A}\\times\\vec{A} = \\vec{0}$"},{"key":"d","text":"$\\vec{A}\\times\\vec{B} = \\vec{B}\\times\\vec{A}$"}]$j$::jsonb, 'engine:HM1.2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$ভেক্টর গুণন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.2.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: sin 0 = 0।

অন্যগুলো কেন নয়:
- **ক:** False: = −k̂।
- **খ:** False: লম্ব হলে শূন্য।
- **ঘ:** False: চিহ্ন উল্টায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর গুণন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\hat{j}\\times\\hat{i} = \\hat{k}$"},{"key":"b","text":"$\\vec{A}\\times\\vec{A} = \\vec{0}$"},{"key":"c","text":"$\\hat{i}\\cdot\\hat{i} = 0$"},{"key":"d","text":"দুটি সমান্তরাল ভেক্টরের ডট গুণফল শূন্য।"}]$j$::jsonb, 'engine:HM1.2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$ভেক্টর গুণন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.2.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: sin 0 = 0।

অন্যগুলো কেন নয়:
- **ক:** False: = −k̂।
- **গ:** False: = 1।
- **ঘ:** False: লম্ব হলে শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর গুণন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\vec{A}\\times\\vec{A} = \\vec{0}$"},{"key":"b","text":"$\\vec{A}\\times\\vec{B} = \\vec{B}\\times\\vec{A}$"},{"key":"c","text":"$\\hat{i}\\cdot\\hat{i} = 0$"},{"key":"d","text":"দুটি সমান্তরাল ভেক্টরের ডট গুণফল শূন্য।"}]$j$::jsonb, 'engine:HM1.2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$ভেক্টর গুণন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.2.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: sin 0 = 0।

অন্যগুলো কেন নয়:
- **খ:** False: চিহ্ন উল্টায়।
- **গ:** False: = 1।
- **ঘ:** False: লম্ব হলে শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর গুণন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\vec{A}\\times\\vec{B} = \\vec{B}\\times\\vec{A}$"},{"key":"b","text":"$\\vec{A}\\times\\vec{A} = \\vec{0}$"},{"key":"c","text":"$\\hat{j}\\times\\hat{i} = \\hat{k}$"},{"key":"d","text":"দুটি সমান্তরাল ভেক্টরের ডট গুণফল শূন্য।"}]$j$::jsonb, 'engine:HM1.2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$ভেক্টর গুণন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.2.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: sin 0 = 0।

অন্যগুলো কেন নয়:
- **ক:** False: চিহ্ন উল্টায়।
- **গ:** False: = −k̂।
- **ঘ:** False: লম্ব হলে শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর গুণন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\vec{A}\\times\\vec{A} = \\vec{0}$"},{"key":"b","text":"$\\vec{A}\\times\\vec{B} = -\\vec{B}\\times\\vec{A}$"},{"key":"c","text":"$\\hat{i}\\times\\hat{j} = \\hat{k}$"},{"key":"d","text":"$\\hat{i}\\cdot\\hat{i} = 0$"}]$j$::jsonb, 'engine:HM1.2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$ভেক্টর গুণন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.2.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: = 1।

অন্যগুলো কেন নয়:
- **ক:** True: sin 0 = 0।
- **খ:** True: ক্রস গুণন বিনিময়যোগ্য নয়।
- **গ:** True: ডানহাতি পদ্ধতি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর গুণন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\vec{A}\\cdot\\vec{B} = \\vec{B}\\cdot\\vec{A}$"},{"key":"b","text":"$\\vec{A}\\times\\vec{B} = -\\vec{B}\\times\\vec{A}$"},{"key":"c","text":"দুটি সমান্তরাল ভেক্টরের ডট গুণফল শূন্য।"},{"key":"d","text":"$\\hat{i}\\times\\hat{j} = \\hat{k}$"}]$j$::jsonb, 'engine:HM1.2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$ভেক্টর গুণন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.2.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: লম্ব হলে শূন্য।

অন্যগুলো কেন নয়:
- **ক:** True: ডট গুণন বিনিময়যোগ্য।
- **খ:** True: ক্রস গুণন বিনিময়যোগ্য নয়।
- **ঘ:** True: ডানহাতি পদ্ধতি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর গুণন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দুটি সমান্তরাল ভেক্টরের ডট গুণফল শূন্য।"},{"key":"b","text":"$\\vec{A}\\times\\vec{B} = \\vec{B}\\times\\vec{A}$"},{"key":"c","text":"$\\vec{A}\\times\\vec{A} = \\vec{0}$"},{"key":"d","text":"$\\hat{j}\\times\\hat{i} = \\hat{k}$"}]$j$::jsonb, 'engine:HM1.2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$ভেক্টর গুণন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.2.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: sin 0 = 0।

অন্যগুলো কেন নয়:
- **ক:** False: লম্ব হলে শূন্য।
- **খ:** False: চিহ্ন উল্টায়।
- **ঘ:** False: = −k̂।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর গুণন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\vec{A}\\times\\vec{B} = \\vec{B}\\times\\vec{A}$"},{"key":"b","text":"$\\vec{A}\\times\\vec{A} = \\vec{0}$"},{"key":"c","text":"$\\vec{A}\\cdot\\vec{B} = \\vec{B}\\cdot\\vec{A}$"},{"key":"d","text":"$\\hat{i}\\times\\hat{j} = \\hat{k}$"}]$j$::jsonb, 'engine:HM1.2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$ভেক্টর গুণন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.2.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: চিহ্ন উল্টায়।

অন্যগুলো কেন নয়:
- **খ:** True: sin 0 = 0।
- **গ:** True: ডট গুণন বিনিময়যোগ্য।
- **ঘ:** True: ডানহাতি পদ্ধতি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর গুণন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\vec{A}\\times\\vec{A} = \\vec{0}$"},{"key":"b","text":"$\\vec{A}\\cdot\\vec{B} = \\vec{B}\\cdot\\vec{A}$"},{"key":"c","text":"$\\vec{A}\\times\\vec{B} = \\vec{B}\\times\\vec{A}$"},{"key":"d","text":"$\\hat{i}\\times\\hat{j} = \\hat{k}$"}]$j$::jsonb, 'engine:HM1.2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$ভেক্টর গুণন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.2.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: চিহ্ন উল্টায়।

অন্যগুলো কেন নয়:
- **ক:** True: sin 0 = 0।
- **খ:** True: ডট গুণন বিনিময়যোগ্য।
- **ঘ:** True: ডানহাতি পদ্ধতি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর গুণন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\hat{i}\\cdot\\hat{i} = 0$"},{"key":"b","text":"$\\vec{A}\\times\\vec{B} = \\vec{B}\\times\\vec{A}$"},{"key":"c","text":"দুটি সমান্তরাল ভেক্টরের ডট গুণফল শূন্য।"},{"key":"d","text":"$\\hat{i}\\times\\hat{j} = \\hat{k}$"}]$j$::jsonb, 'engine:HM1.2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$ভেক্টর গুণন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.2.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: ডানহাতি পদ্ধতি।

অন্যগুলো কেন নয়:
- **ক:** False: = 1।
- **খ:** False: চিহ্ন উল্টায়।
- **গ:** False: লম্ব হলে শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর গুণন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\vec{A}\\times\\vec{B} = \\vec{B}\\times\\vec{A}$"},{"key":"b","text":"দুটি সমান্তরাল ভেক্টরের ডট গুণফল শূন্য।"},{"key":"c","text":"$\\hat{i}\\cdot\\hat{i} = 0$"},{"key":"d","text":"$\\vec{A}\\cdot\\vec{B} = \\vec{B}\\cdot\\vec{A}$"}]$j$::jsonb, 'engine:HM1.2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$ভেক্টর গুণন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.2.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: ডট গুণন বিনিময়যোগ্য।

অন্যগুলো কেন নয়:
- **ক:** False: চিহ্ন উল্টায়।
- **খ:** False: লম্ব হলে শূন্য।
- **গ:** False: = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর গুণন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\hat{i}\\times\\hat{j} = \\hat{k}$"},{"key":"b","text":"$\\hat{j}\\times\\hat{i} = \\hat{k}$"},{"key":"c","text":"দুটি সমান্তরাল ভেক্টরের ডট গুণফল শূন্য।"},{"key":"d","text":"$\\hat{i}\\cdot\\hat{i} = 0$"}]$j$::jsonb, 'engine:HM1.2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$ভেক্টর গুণন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.2.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: ডানহাতি পদ্ধতি।

অন্যগুলো কেন নয়:
- **খ:** False: = −k̂।
- **গ:** False: লম্ব হলে শূন্য।
- **ঘ:** False: = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর গুণন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\vec{A}\\cdot\\vec{B} = \\vec{B}\\cdot\\vec{A}$"},{"key":"b","text":"$\\vec{A}\\times\\vec{A} = \\vec{0}$"},{"key":"c","text":"$\\hat{i}\\times\\hat{j} = \\hat{k}$"},{"key":"d","text":"$\\hat{i}\\cdot\\hat{i} = 0$"}]$j$::jsonb, 'engine:HM1.2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$ভেক্টর গুণন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.2.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: = 1।

অন্যগুলো কেন নয়:
- **ক:** True: ডট গুণন বিনিময়যোগ্য।
- **খ:** True: sin 0 = 0।
- **গ:** True: ডানহাতি পদ্ধতি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর গুণন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\hat{i}\\cdot\\hat{i} = 0$"},{"key":"b","text":"$\\hat{j}\\times\\hat{i} = \\hat{k}$"},{"key":"c","text":"দুটি সমান্তরাল ভেক্টরের ডট গুণফল শূন্য।"},{"key":"d","text":"$\\vec{A}\\times\\vec{A} = \\vec{0}$"}]$j$::jsonb, 'engine:HM1.2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$ভেক্টর গুণন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.2.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: sin 0 = 0।

অন্যগুলো কেন নয়:
- **ক:** False: = 1।
- **খ:** False: = −k̂।
- **গ:** False: লম্ব হলে শূন্য।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.2.4.p001', pg_temp.tid('hmath1', 2, 4), 'statement_pool', 3, 'board', 'bn', $j${"kind":"statement_pool","id":"HM1.2.4.p001","topic":4,"level":3,"stems":{"pick_true":["তিনটি ভেক্টর $\\vec{A}, \\vec{B}, \\vec{C}$ সম্পর্কে কোনটি সঠিক?"],"pick_false":["তিনটি ভেক্টর $\\vec{A}, \\vec{B}, \\vec{C}$ সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"$\\vec{A}\\cdot(\\vec{B}\\times\\vec{C}) = 0$ হলে ভেক্টর তিনটি সমতলীয়।","why":"স্কেলার ত্রিগুণন শূন্য।"},{"text":"স্কেলার ত্রিগুণনের পরম মান সামান্তরিক ঘনবস্তুর আয়তন।","why":"জ্যামিতিক অর্থ।"},{"text":"$\\vec{A}\\times\\vec{B}$ উভয় ভেক্টরের লম্ব।","why":"সংজ্ঞা।"},{"text":"$\\vec{A}\\cdot(\\vec{A}\\times\\vec{B}) = 0$","why":"A ও A×B লম্ব।"}],"false":[{"text":"স্কেলার ত্রিগুণন শূন্য হলে ভেক্টর তিনটি পরস্পর লম্ব।","why":"সমতলীয়।"},{"text":"$\\vec{A}\\times\\vec{B}$ এর মান $|A||B|\\cos\\theta$।","why":"sin θ।"},{"text":"ক্রস গুণফল একটি স্কেলার রাশি।","why":"ভেক্টর।"},{"text":"ত্রিগুণনে চক্রাকারে স্থান বদলালে চিহ্ন উল্টায়।","why":"চক্রাকারে অপরিবর্তিত।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তিনটি ভেক্টর $\vec{A}, \vec{B}, \vec{C}$ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"স্কেলার ত্রিগুণনের পরম মান সামান্তরিক ঘনবস্তুর আয়তন।"},{"key":"b","text":"ক্রস গুণফল একটি স্কেলার রাশি।"},{"key":"c","text":"$\\vec{A}\\times\\vec{B}$ এর মান $|A||B|\\cos\\theta$।"},{"key":"d","text":"ত্রিগুণনে চক্রাকারে স্থান বদলালে চিহ্ন উল্টায়।"}]$j$::jsonb, 'engine:HM1.2.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 4) and not exists (select 1 from questions x where x.body = $j$তিনটি ভেক্টর $\vec{A}, \vec{B}, \vec{C}$ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.2.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: জ্যামিতিক অর্থ।

অন্যগুলো কেন নয়:
- **খ:** False: ভেক্টর।
- **গ:** False: sin θ।
- **ঘ:** False: চক্রাকারে অপরিবর্তিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তিনটি ভেক্টর $\vec{A}, \vec{B}, \vec{C}$ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$\\vec{A}\\times\\vec{B}$ এর মান $|A||B|\\cos\\theta$।"},{"key":"b","text":"$\\vec{A}\\cdot(\\vec{B}\\times\\vec{C}) = 0$ হলে ভেক্টর তিনটি সমতলীয়।"},{"key":"c","text":"ত্রিগুণনে চক্রাকারে স্থান বদলালে চিহ্ন উল্টায়।"},{"key":"d","text":"স্কেলার ত্রিগুণন শূন্য হলে ভেক্টর তিনটি পরস্পর লম্ব।"}]$j$::jsonb, 'engine:HM1.2.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 4) and not exists (select 1 from questions x where x.body = $j$তিনটি ভেক্টর $\vec{A}, \vec{B}, \vec{C}$ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.2.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: স্কেলার ত্রিগুণন শূন্য।

অন্যগুলো কেন নয়:
- **ক:** False: sin θ।
- **গ:** False: চক্রাকারে অপরিবর্তিত।
- **ঘ:** False: সমতলীয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তিনটি ভেক্টর $\vec{A}, \vec{B}, \vec{C}$ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$\\vec{A}\\cdot(\\vec{B}\\times\\vec{C}) = 0$ হলে ভেক্টর তিনটি সমতলীয়।"},{"key":"b","text":"স্কেলার ত্রিগুণন শূন্য হলে ভেক্টর তিনটি পরস্পর লম্ব।"},{"key":"c","text":"$\\vec{A}\\times\\vec{B}$ এর মান $|A||B|\\cos\\theta$।"},{"key":"d","text":"ক্রস গুণফল একটি স্কেলার রাশি।"}]$j$::jsonb, 'engine:HM1.2.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 4) and not exists (select 1 from questions x where x.body = $j$তিনটি ভেক্টর $\vec{A}, \vec{B}, \vec{C}$ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.2.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: স্কেলার ত্রিগুণন শূন্য।

অন্যগুলো কেন নয়:
- **খ:** False: সমতলীয়।
- **গ:** False: sin θ।
- **ঘ:** False: ভেক্টর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তিনটি ভেক্টর $\vec{A}, \vec{B}, \vec{C}$ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"স্কেলার ত্রিগুণন শূন্য হলে ভেক্টর তিনটি পরস্পর লম্ব।"},{"key":"b","text":"$\\vec{A}\\cdot(\\vec{B}\\times\\vec{C}) = 0$ হলে ভেক্টর তিনটি সমতলীয়।"},{"key":"c","text":"$\\vec{A}\\cdot(\\vec{A}\\times\\vec{B}) = 0$"},{"key":"d","text":"$\\vec{A}\\times\\vec{B}$ উভয় ভেক্টরের লম্ব।"}]$j$::jsonb, 'engine:HM1.2.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 4) and not exists (select 1 from questions x where x.body = $j$তিনটি ভেক্টর $\vec{A}, \vec{B}, \vec{C}$ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.2.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: সমতলীয়।

অন্যগুলো কেন নয়:
- **খ:** True: স্কেলার ত্রিগুণন শূন্য।
- **গ:** True: A ও A×B লম্ব।
- **ঘ:** True: সংজ্ঞা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তিনটি ভেক্টর $\vec{A}, \vec{B}, \vec{C}$ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$\\vec{A}\\cdot(\\vec{B}\\times\\vec{C}) = 0$ হলে ভেক্টর তিনটি সমতলীয়।"},{"key":"b","text":"$\\vec{A}\\times\\vec{B}$ উভয় ভেক্টরের লম্ব।"},{"key":"c","text":"$\\vec{A}\\times\\vec{B}$ এর মান $|A||B|\\cos\\theta$।"},{"key":"d","text":"$\\vec{A}\\cdot(\\vec{A}\\times\\vec{B}) = 0$"}]$j$::jsonb, 'engine:HM1.2.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 4) and not exists (select 1 from questions x where x.body = $j$তিনটি ভেক্টর $\vec{A}, \vec{B}, \vec{C}$ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.2.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: sin θ।

অন্যগুলো কেন নয়:
- **ক:** True: স্কেলার ত্রিগুণন শূন্য।
- **খ:** True: সংজ্ঞা।
- **ঘ:** True: A ও A×B লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তিনটি ভেক্টর $\vec{A}, \vec{B}, \vec{C}$ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"স্কেলার ত্রিগুণনের পরম মান সামান্তরিক ঘনবস্তুর আয়তন।"},{"key":"b","text":"$\\vec{A}\\cdot(\\vec{B}\\times\\vec{C}) = 0$ হলে ভেক্টর তিনটি সমতলীয়।"},{"key":"c","text":"$\\vec{A}\\times\\vec{B}$ উভয় ভেক্টরের লম্ব।"},{"key":"d","text":"ত্রিগুণনে চক্রাকারে স্থান বদলালে চিহ্ন উল্টায়।"}]$j$::jsonb, 'engine:HM1.2.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 4) and not exists (select 1 from questions x where x.body = $j$তিনটি ভেক্টর $\vec{A}, \vec{B}, \vec{C}$ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.2.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: চক্রাকারে অপরিবর্তিত।

অন্যগুলো কেন নয়:
- **ক:** True: জ্যামিতিক অর্থ।
- **খ:** True: স্কেলার ত্রিগুণন শূন্য।
- **গ:** True: সংজ্ঞা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তিনটি ভেক্টর $\vec{A}, \vec{B}, \vec{C}$ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"স্কেলার ত্রিগুণন শূন্য হলে ভেক্টর তিনটি পরস্পর লম্ব।"},{"key":"b","text":"ত্রিগুণনে চক্রাকারে স্থান বদলালে চিহ্ন উল্টায়।"},{"key":"c","text":"$\\vec{A}\\times\\vec{B}$ এর মান $|A||B|\\cos\\theta$।"},{"key":"d","text":"স্কেলার ত্রিগুণনের পরম মান সামান্তরিক ঘনবস্তুর আয়তন।"}]$j$::jsonb, 'engine:HM1.2.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 4) and not exists (select 1 from questions x where x.body = $j$তিনটি ভেক্টর $\vec{A}, \vec{B}, \vec{C}$ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.2.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: জ্যামিতিক অর্থ।

অন্যগুলো কেন নয়:
- **ক:** False: সমতলীয়।
- **খ:** False: চক্রাকারে অপরিবর্তিত।
- **গ:** False: sin θ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তিনটি ভেক্টর $\vec{A}, \vec{B}, \vec{C}$ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$\\vec{A}\\times\\vec{B}$ এর মান $|A||B|\\cos\\theta$।"},{"key":"b","text":"ত্রিগুণনে চক্রাকারে স্থান বদলালে চিহ্ন উল্টায়।"},{"key":"c","text":"$\\vec{A}\\cdot(\\vec{A}\\times\\vec{B}) = 0$"},{"key":"d","text":"ক্রস গুণফল একটি স্কেলার রাশি।"}]$j$::jsonb, 'engine:HM1.2.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 4) and not exists (select 1 from questions x where x.body = $j$তিনটি ভেক্টর $\vec{A}, \vec{B}, \vec{C}$ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.2.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: A ও A×B লম্ব।

অন্যগুলো কেন নয়:
- **ক:** False: sin θ।
- **খ:** False: চক্রাকারে অপরিবর্তিত।
- **ঘ:** False: ভেক্টর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তিনটি ভেক্টর $\vec{A}, \vec{B}, \vec{C}$ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"ক্রস গুণফল একটি স্কেলার রাশি।"},{"key":"b","text":"$\\vec{A}\\times\\vec{B}$ উভয় ভেক্টরের লম্ব।"},{"key":"c","text":"$\\vec{A}\\cdot(\\vec{A}\\times\\vec{B}) = 0$"},{"key":"d","text":"স্কেলার ত্রিগুণনের পরম মান সামান্তরিক ঘনবস্তুর আয়তন।"}]$j$::jsonb, 'engine:HM1.2.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 4) and not exists (select 1 from questions x where x.body = $j$তিনটি ভেক্টর $\vec{A}, \vec{B}, \vec{C}$ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.2.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: ভেক্টর।

অন্যগুলো কেন নয়:
- **খ:** True: সংজ্ঞা।
- **গ:** True: A ও A×B লম্ব।
- **ঘ:** True: জ্যামিতিক অর্থ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তিনটি ভেক্টর $\vec{A}, \vec{B}, \vec{C}$ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"ক্রস গুণফল একটি স্কেলার রাশি।"},{"key":"b","text":"$\\vec{A}\\times\\vec{B}$ উভয় ভেক্টরের লম্ব।"},{"key":"c","text":"ত্রিগুণনে চক্রাকারে স্থান বদলালে চিহ্ন উল্টায়।"},{"key":"d","text":"$\\vec{A}\\times\\vec{B}$ এর মান $|A||B|\\cos\\theta$।"}]$j$::jsonb, 'engine:HM1.2.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 4) and not exists (select 1 from questions x where x.body = $j$তিনটি ভেক্টর $\vec{A}, \vec{B}, \vec{C}$ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.2.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: সংজ্ঞা।

অন্যগুলো কেন নয়:
- **ক:** False: ভেক্টর।
- **গ:** False: চক্রাকারে অপরিবর্তিত।
- **ঘ:** False: sin θ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তিনটি ভেক্টর $\vec{A}, \vec{B}, \vec{C}$ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"স্কেলার ত্রিগুণনের পরম মান সামান্তরিক ঘনবস্তুর আয়তন।"},{"key":"b","text":"ত্রিগুণনে চক্রাকারে স্থান বদলালে চিহ্ন উল্টায়।"},{"key":"c","text":"$\\vec{A}\\times\\vec{B}$ উভয় ভেক্টরের লম্ব।"},{"key":"d","text":"$\\vec{A}\\cdot(\\vec{B}\\times\\vec{C}) = 0$ হলে ভেক্টর তিনটি সমতলীয়।"}]$j$::jsonb, 'engine:HM1.2.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 4) and not exists (select 1 from questions x where x.body = $j$তিনটি ভেক্টর $\vec{A}, \vec{B}, \vec{C}$ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.2.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: চক্রাকারে অপরিবর্তিত।

অন্যগুলো কেন নয়:
- **ক:** True: জ্যামিতিক অর্থ।
- **গ:** True: সংজ্ঞা।
- **ঘ:** True: স্কেলার ত্রিগুণন শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তিনটি ভেক্টর $\vec{A}, \vec{B}, \vec{C}$ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$\\vec{A}\\cdot(\\vec{A}\\times\\vec{B}) = 0$"},{"key":"b","text":"ত্রিগুণনে চক্রাকারে স্থান বদলালে চিহ্ন উল্টায়।"},{"key":"c","text":"$\\vec{A}\\cdot(\\vec{B}\\times\\vec{C}) = 0$ হলে ভেক্টর তিনটি সমতলীয়।"},{"key":"d","text":"$\\vec{A}\\times\\vec{B}$ উভয় ভেক্টরের লম্ব।"}]$j$::jsonb, 'engine:HM1.2.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 4) and not exists (select 1 from questions x where x.body = $j$তিনটি ভেক্টর $\vec{A}, \vec{B}, \vec{C}$ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.2.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: চক্রাকারে অপরিবর্তিত।

অন্যগুলো কেন নয়:
- **ক:** True: A ও A×B লম্ব।
- **গ:** True: স্কেলার ত্রিগুণন শূন্য।
- **ঘ:** True: সংজ্ঞা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তিনটি ভেক্টর $\vec{A}, \vec{B}, \vec{C}$ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$\\vec{A}\\times\\vec{B}$ উভয় ভেক্টরের লম্ব।"},{"key":"b","text":"$\\vec{A}\\cdot(\\vec{A}\\times\\vec{B}) = 0$"},{"key":"c","text":"ক্রস গুণফল একটি স্কেলার রাশি।"},{"key":"d","text":"স্কেলার ত্রিগুণনের পরম মান সামান্তরিক ঘনবস্তুর আয়তন।"}]$j$::jsonb, 'engine:HM1.2.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 4) and not exists (select 1 from questions x where x.body = $j$তিনটি ভেক্টর $\vec{A}, \vec{B}, \vec{C}$ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.2.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: ভেক্টর।

অন্যগুলো কেন নয়:
- **ক:** True: সংজ্ঞা।
- **খ:** True: A ও A×B লম্ব।
- **ঘ:** True: জ্যামিতিক অর্থ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তিনটি ভেক্টর $\vec{A}, \vec{B}, \vec{C}$ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$\\vec{A}\\times\\vec{B}$ উভয় ভেক্টরের লম্ব।"},{"key":"b","text":"স্কেলার ত্রিগুণন শূন্য হলে ভেক্টর তিনটি পরস্পর লম্ব।"},{"key":"c","text":"ক্রস গুণফল একটি স্কেলার রাশি।"},{"key":"d","text":"$\\vec{A}\\times\\vec{B}$ এর মান $|A||B|\\cos\\theta$।"}]$j$::jsonb, 'engine:HM1.2.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 4) and not exists (select 1 from questions x where x.body = $j$তিনটি ভেক্টর $\vec{A}, \vec{B}, \vec{C}$ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.2.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: সংজ্ঞা।

অন্যগুলো কেন নয়:
- **খ:** False: সমতলীয়।
- **গ:** False: ভেক্টর।
- **ঘ:** False: sin θ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তিনটি ভেক্টর $\vec{A}, \vec{B}, \vec{C}$ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$\\vec{A}\\cdot(\\vec{B}\\times\\vec{C}) = 0$ হলে ভেক্টর তিনটি সমতলীয়।"},{"key":"b","text":"$\\vec{A}\\times\\vec{B}$ উভয় ভেক্টরের লম্ব।"},{"key":"c","text":"স্কেলার ত্রিগুণনের পরম মান সামান্তরিক ঘনবস্তুর আয়তন।"},{"key":"d","text":"স্কেলার ত্রিগুণন শূন্য হলে ভেক্টর তিনটি পরস্পর লম্ব।"}]$j$::jsonb, 'engine:HM1.2.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 4) and not exists (select 1 from questions x where x.body = $j$তিনটি ভেক্টর $\vec{A}, \vec{B}, \vec{C}$ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.2.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: সমতলীয়।

অন্যগুলো কেন নয়:
- **ক:** True: স্কেলার ত্রিগুণন শূন্য।
- **খ:** True: সংজ্ঞা।
- **গ:** True: জ্যামিতিক অর্থ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তিনটি ভেক্টর $\vec{A}, \vec{B}, \vec{C}$ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$\\vec{A}\\times\\vec{B}$ এর মান $|A||B|\\cos\\theta$।"},{"key":"b","text":"স্কেলার ত্রিগুণনের পরম মান সামান্তরিক ঘনবস্তুর আয়তন।"},{"key":"c","text":"$\\vec{A}\\cdot(\\vec{B}\\times\\vec{C}) = 0$ হলে ভেক্টর তিনটি সমতলীয়।"},{"key":"d","text":"$\\vec{A}\\times\\vec{B}$ উভয় ভেক্টরের লম্ব।"}]$j$::jsonb, 'engine:HM1.2.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 4) and not exists (select 1 from questions x where x.body = $j$তিনটি ভেক্টর $\vec{A}, \vec{B}, \vec{C}$ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.2.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: sin θ।

অন্যগুলো কেন নয়:
- **খ:** True: জ্যামিতিক অর্থ।
- **গ:** True: স্কেলার ত্রিগুণন শূন্য।
- **ঘ:** True: সংজ্ঞা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তিনটি ভেক্টর $\vec{A}, \vec{B}, \vec{C}$ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"স্কেলার ত্রিগুণনের পরম মান সামান্তরিক ঘনবস্তুর আয়তন।"},{"key":"b","text":"ক্রস গুণফল একটি স্কেলার রাশি।"},{"key":"c","text":"$\\vec{A}\\cdot(\\vec{A}\\times\\vec{B}) = 0$"},{"key":"d","text":"$\\vec{A}\\times\\vec{B}$ উভয় ভেক্টরের লম্ব।"}]$j$::jsonb, 'engine:HM1.2.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 4) and not exists (select 1 from questions x where x.body = $j$তিনটি ভেক্টর $\vec{A}, \vec{B}, \vec{C}$ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.2.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: ভেক্টর।

অন্যগুলো কেন নয়:
- **ক:** True: জ্যামিতিক অর্থ।
- **গ:** True: A ও A×B লম্ব।
- **ঘ:** True: সংজ্ঞা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তিনটি ভেক্টর $\vec{A}, \vec{B}, \vec{C}$ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"ত্রিগুণনে চক্রাকারে স্থান বদলালে চিহ্ন উল্টায়।"},{"key":"b","text":"$\\vec{A}\\cdot(\\vec{B}\\times\\vec{C}) = 0$ হলে ভেক্টর তিনটি সমতলীয়।"},{"key":"c","text":"ক্রস গুণফল একটি স্কেলার রাশি।"},{"key":"d","text":"$\\vec{A}\\times\\vec{B}$ এর মান $|A||B|\\cos\\theta$।"}]$j$::jsonb, 'engine:HM1.2.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 4) and not exists (select 1 from questions x where x.body = $j$তিনটি ভেক্টর $\vec{A}, \vec{B}, \vec{C}$ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.2.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: স্কেলার ত্রিগুণন শূন্য।

অন্যগুলো কেন নয়:
- **ক:** False: চক্রাকারে অপরিবর্তিত।
- **গ:** False: ভেক্টর।
- **ঘ:** False: sin θ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তিনটি ভেক্টর $\vec{A}, \vec{B}, \vec{C}$ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"ত্রিগুণনে চক্রাকারে স্থান বদলালে চিহ্ন উল্টায়।"},{"key":"b","text":"ক্রস গুণফল একটি স্কেলার রাশি।"},{"key":"c","text":"$\\vec{A}\\times\\vec{B}$ উভয় ভেক্টরের লম্ব।"},{"key":"d","text":"$\\vec{A}\\times\\vec{B}$ এর মান $|A||B|\\cos\\theta$।"}]$j$::jsonb, 'engine:HM1.2.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 4) and not exists (select 1 from questions x where x.body = $j$তিনটি ভেক্টর $\vec{A}, \vec{B}, \vec{C}$ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.2.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: সংজ্ঞা।

অন্যগুলো কেন নয়:
- **ক:** False: চক্রাকারে অপরিবর্তিত।
- **খ:** False: ভেক্টর।
- **ঘ:** False: sin θ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তিনটি ভেক্টর $\vec{A}, \vec{B}, \vec{C}$ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"ত্রিগুণনে চক্রাকারে স্থান বদলালে চিহ্ন উল্টায়।"},{"key":"b","text":"ক্রস গুণফল একটি স্কেলার রাশি।"},{"key":"c","text":"স্কেলার ত্রিগুণন শূন্য হলে ভেক্টর তিনটি পরস্পর লম্ব।"},{"key":"d","text":"$\\vec{A}\\cdot(\\vec{A}\\times\\vec{B}) = 0$"}]$j$::jsonb, 'engine:HM1.2.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 4) and not exists (select 1 from questions x where x.body = $j$তিনটি ভেক্টর $\vec{A}, \vec{B}, \vec{C}$ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.2.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: A ও A×B লম্ব।

অন্যগুলো কেন নয়:
- **ক:** False: চক্রাকারে অপরিবর্তিত।
- **খ:** False: ভেক্টর।
- **গ:** False: সমতলীয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.2.5.t001', pg_temp.tid('hmath1', 2, 5), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.2.5.t001","topic":5,"level":2,"vars":{"a":{"set":[-3,-2,-1,1,2,3,4]},"b":{"set":[-3,-2,-1,1,2,3,4]},"p":{"set":[1,2,3]},"q":{"set":[1,2,-1]}},"variants":[{"stems":["({a}, {b}) বিন্দুগামী এবং $\\vec{d} = {p}\\hat{i} {signed(q)}\\hat{j}$ ভেক্টরের সমান্তরাল রেখার উপর t = 2 এর জন্য বিন্দুর x-স্থানাঙ্ক কত?"],"answer":"a + 2*p","format":"int","positive":false,"distractors":[{"expr":"a + p","why":"t = 2 বসাও।"},{"expr":"2*a + p","why":"r = a + t d।"},{"expr":"a - 2*p","why":"চিহ্ন দেখো।"}],"solution":["$\\vec{r} = \\vec{a} + t\\vec{d}$ → x = {a} + t × {p}।","t = 2 এ x = {=a+2*p}।"]}],"concept":["রেখার ভেক্টর সমীকরণ: r = a + td।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(4, −1) বিন্দুগামী এবং $\vec{d} = 1\hat{i} - 1\hat{j}$ ভেক্টরের সমান্তরাল রেখার উপর t = 2 এর জন্য বিন্দুর x-স্থানাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"2"},{"key":"c","text":"9"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 5) and not exists (select 1 from questions x where x.body = $j$(4, −1) বিন্দুগামী এবং $\vec{d} = 1\hat{i} - 1\hat{j}$ ভেক্টরের সমান্তরাল রেখার উপর t = 2 এর জন্য বিন্দুর x-স্থানাঙ্ক কত?$j$ and x.source_note = 'engine:HM1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$$\vec{r} = \vec{a} + t\vec{d}$ → x = 4 + t × 1।
t = 2 এ x = 6।

অন্যগুলো কেন নয়:
- **খ:** চিহ্ন দেখো।
- **গ:** r = a + t d।
- **ঘ:** t = 2 বসাও।

> রেখার ভেক্টর সমীকরণ: r = a + td।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(−2, 2) বিন্দুগামী এবং $\vec{d} = 1\hat{i} + 1\hat{j}$ ভেক্টরের সমান্তরাল রেখার উপর t = 2 এর জন্য বিন্দুর x-স্থানাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−3"},{"key":"b","text":"−1"},{"key":"c","text":"−4"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:HM1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 5) and not exists (select 1 from questions x where x.body = $j$(−2, 2) বিন্দুগামী এবং $\vec{d} = 1\hat{i} + 1\hat{j}$ ভেক্টরের সমান্তরাল রেখার উপর t = 2 এর জন্য বিন্দুর x-স্থানাঙ্ক কত?$j$ and x.source_note = 'engine:HM1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$$\vec{r} = \vec{a} + t\vec{d}$ → x = −2 + t × 1।
t = 2 এ x = 0।

অন্যগুলো কেন নয়:
- **ক:** r = a + t d।
- **খ:** t = 2 বসাও।
- **গ:** চিহ্ন দেখো।

> রেখার ভেক্টর সমীকরণ: r = a + td।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(2, 4) বিন্দুগামী এবং $\vec{d} = 2\hat{i} - 1\hat{j}$ ভেক্টরের সমান্তরাল রেখার উপর t = 2 এর জন্য বিন্দুর x-স্থানাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12"},{"key":"b","text":"−2"},{"key":"c","text":"4"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 5) and not exists (select 1 from questions x where x.body = $j$(2, 4) বিন্দুগামী এবং $\vec{d} = 2\hat{i} - 1\hat{j}$ ভেক্টরের সমান্তরাল রেখার উপর t = 2 এর জন্য বিন্দুর x-স্থানাঙ্ক কত?$j$ and x.source_note = 'engine:HM1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$$\vec{r} = \vec{a} + t\vec{d}$ → x = 2 + t × 2।
t = 2 এ x = 6।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** চিহ্ন দেখো।
- **গ:** t = 2 বসাও।

> রেখার ভেক্টর সমীকরণ: r = a + td।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(2, 2) বিন্দুগামী এবং $\vec{d} = 3\hat{i} + 1\hat{j}$ ভেক্টরের সমান্তরাল রেখার উপর t = 2 এর জন্য বিন্দুর x-স্থানাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7"},{"key":"b","text":"−4"},{"key":"c","text":"8"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 5) and not exists (select 1 from questions x where x.body = $j$(2, 2) বিন্দুগামী এবং $\vec{d} = 3\hat{i} + 1\hat{j}$ ভেক্টরের সমান্তরাল রেখার উপর t = 2 এর জন্য বিন্দুর x-স্থানাঙ্ক কত?$j$ and x.source_note = 'engine:HM1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$\vec{r} = \vec{a} + t\vec{d}$ → x = 2 + t × 3।
t = 2 এ x = 8।

অন্যগুলো কেন নয়:
- **ক:** r = a + t d।
- **খ:** চিহ্ন দেখো।
- **ঘ:** t = 2 বসাও।

> রেখার ভেক্টর সমীকরণ: r = a + td।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(4, −1) বিন্দুগামী এবং $\vec{d} = 1\hat{i} + 1\hat{j}$ ভেক্টরের সমান্তরাল রেখার উপর t = 2 এর জন্য বিন্দুর x-স্থানাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9"},{"key":"b","text":"5"},{"key":"c","text":"2"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 5) and not exists (select 1 from questions x where x.body = $j$(4, −1) বিন্দুগামী এবং $\vec{d} = 1\hat{i} + 1\hat{j}$ ভেক্টরের সমান্তরাল রেখার উপর t = 2 এর জন্য বিন্দুর x-স্থানাঙ্ক কত?$j$ and x.source_note = 'engine:HM1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$$\vec{r} = \vec{a} + t\vec{d}$ → x = 4 + t × 1।
t = 2 এ x = 6।

অন্যগুলো কেন নয়:
- **ক:** r = a + t d।
- **খ:** t = 2 বসাও।
- **গ:** চিহ্ন দেখো।

> রেখার ভেক্টর সমীকরণ: r = a + td।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(3, 4) বিন্দুগামী এবং $\vec{d} = 3\hat{i} + 2\hat{j}$ ভেক্টরের সমান্তরাল রেখার উপর t = 2 এর জন্য বিন্দুর x-স্থানাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−3"},{"key":"b","text":"9"},{"key":"c","text":"18"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 5) and not exists (select 1 from questions x where x.body = $j$(3, 4) বিন্দুগামী এবং $\vec{d} = 3\hat{i} + 2\hat{j}$ ভেক্টরের সমান্তরাল রেখার উপর t = 2 এর জন্য বিন্দুর x-স্থানাঙ্ক কত?$j$ and x.source_note = 'engine:HM1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$\vec{r} = \vec{a} + t\vec{d}$ → x = 3 + t × 3।
t = 2 এ x = 9।

অন্যগুলো কেন নয়:
- **ক:** চিহ্ন দেখো।
- **গ:** A common slip value — recheck each step.
- **ঘ:** t = 2 বসাও।

> রেখার ভেক্টর সমীকরণ: r = a + td।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(2, −3) বিন্দুগামী এবং $\vec{d} = 2\hat{i} + 1\hat{j}$ ভেক্টরের সমান্তরাল রেখার উপর t = 2 এর জন্য বিন্দুর x-স্থানাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"−2"},{"key":"c","text":"6"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:HM1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 5) and not exists (select 1 from questions x where x.body = $j$(2, −3) বিন্দুগামী এবং $\vec{d} = 2\hat{i} + 1\hat{j}$ ভেক্টরের সমান্তরাল রেখার উপর t = 2 এর জন্য বিন্দুর x-স্থানাঙ্ক কত?$j$ and x.source_note = 'engine:HM1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$\vec{r} = \vec{a} + t\vec{d}$ → x = 2 + t × 2।
t = 2 এ x = 6।

অন্যগুলো কেন নয়:
- **ক:** t = 2 বসাও।
- **খ:** চিহ্ন দেখো।
- **ঘ:** A common slip value — recheck each step.

> রেখার ভেক্টর সমীকরণ: r = a + td।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(−3, 2) বিন্দুগামী এবং $\vec{d} = 1\hat{i} + 2\hat{j}$ ভেক্টরের সমান্তরাল রেখার উপর t = 2 এর জন্য বিন্দুর x-স্থানাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−2"},{"key":"b","text":"0"},{"key":"c","text":"−5"},{"key":"d","text":"−1"}]$j$::jsonb, 'engine:HM1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 5) and not exists (select 1 from questions x where x.body = $j$(−3, 2) বিন্দুগামী এবং $\vec{d} = 1\hat{i} + 2\hat{j}$ ভেক্টরের সমান্তরাল রেখার উপর t = 2 এর জন্য বিন্দুর x-স্থানাঙ্ক কত?$j$ and x.source_note = 'engine:HM1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$$\vec{r} = \vec{a} + t\vec{d}$ → x = −3 + t × 1।
t = 2 এ x = −1।

অন্যগুলো কেন নয়:
- **ক:** t = 2 বসাও।
- **খ:** A common slip value — recheck each step.
- **গ:** r = a + t d।

> রেখার ভেক্টর সমীকরণ: r = a + td।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(2, 4) বিন্দুগামী এবং $\vec{d} = 3\hat{i} + 1\hat{j}$ ভেক্টরের সমান্তরাল রেখার উপর t = 2 এর জন্য বিন্দুর x-স্থানাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7"},{"key":"b","text":"−4"},{"key":"c","text":"8"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 5) and not exists (select 1 from questions x where x.body = $j$(2, 4) বিন্দুগামী এবং $\vec{d} = 3\hat{i} + 1\hat{j}$ ভেক্টরের সমান্তরাল রেখার উপর t = 2 এর জন্য বিন্দুর x-স্থানাঙ্ক কত?$j$ and x.source_note = 'engine:HM1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$\vec{r} = \vec{a} + t\vec{d}$ → x = 2 + t × 3।
t = 2 এ x = 8।

অন্যগুলো কেন নয়:
- **ক:** r = a + t d।
- **খ:** চিহ্ন দেখো।
- **ঘ:** t = 2 বসাও।

> রেখার ভেক্টর সমীকরণ: r = a + td।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(2, 1) বিন্দুগামী এবং $\vec{d} = 3\hat{i} + 2\hat{j}$ ভেক্টরের সমান্তরাল রেখার উপর t = 2 এর জন্য বিন্দুর x-স্থানাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7"},{"key":"b","text":"−4"},{"key":"c","text":"8"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 5) and not exists (select 1 from questions x where x.body = $j$(2, 1) বিন্দুগামী এবং $\vec{d} = 3\hat{i} + 2\hat{j}$ ভেক্টরের সমান্তরাল রেখার উপর t = 2 এর জন্য বিন্দুর x-স্থানাঙ্ক কত?$j$ and x.source_note = 'engine:HM1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$\vec{r} = \vec{a} + t\vec{d}$ → x = 2 + t × 3।
t = 2 এ x = 8।

অন্যগুলো কেন নয়:
- **ক:** r = a + t d।
- **খ:** চিহ্ন দেখো।
- **ঘ:** t = 2 বসাও।

> রেখার ভেক্টর সমীকরণ: r = a + td।$j$ from q;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 2, 3); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$$\vec{A} = 2\hat{i} - \hat{j} + 2\hat{k}$, $\vec{B} = \hat{i} + 2\hat{j} - 2\hat{k}$ এবং $\vec{C} = m\hat{i} + \hat{j} + 3\hat{k}$।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$$\vec{A} = 2\hat{i} - \hat{j} + 2\hat{k}$, $\vec{B} = \hat{i} + 2\hat{j} - 2\hat{k}$ এবং $\vec{C} = m\hat{i} + \hat{j} + 3\hat{k}$।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 2, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$$\vec{A}$ এর মান নির্ণয় করো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$|A| = √(4 + 1 + 4) = 3।$s$::text), null);
  tid := pg_temp.tid('hmath1', 2, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$$\vec{A}$ ও $\vec{B}$ এর অন্তর্ভুক্ত কোণ নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$A·B = 2 − 2 − 4 = −4; |B| = 3; cos θ = −4/9 → θ ≈ 116.4°।$s$::text), null);
  tid := pg_temp.tid('hmath1', 2, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$m এর মান কত হলে $\vec{A}$ ও $\vec{C}$ পরস্পর লম্ব হবে?$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$A·C = 2m − 1 + 6 = 0 → m = −5/2।$s$::text), null);
  tid := pg_temp.tid('hmath1', 2, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$$\vec{A}$ ও $\vec{B}$ উভয়ের লম্ব একক ভেক্টর নির্ণয় করো এবং এদের দ্বারা গঠিত ত্রিভুজের ক্ষেত্রফল নির্ণয় করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$A × B = (2 − 4)î − (−4 − 2)ĵ + (4 + 1)k̂ = −2î + 6ĵ + 5k̂; |A × B| = √65; একক ভেক্টর = ±(−2î + 6ĵ + 5k̂)/√65; ত্রিভুজের ক্ষেত্রফল = √65/2 বর্গ একক।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 2, 4); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি ত্রিভুজের শীর্ষবিন্দু তিনটির অবস্থান ভেক্টর $P = \hat{i} + 2\hat{j} + 3\hat{k}$, $Q = 2\hat{i} + 3\hat{j} + \hat{k}$ এবং $R = 3\hat{i} + \hat{j} + 2\hat{k}$।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি ত্রিভুজের শীর্ষবিন্দু তিনটির অবস্থান ভেক্টর $P = \hat{i} + 2\hat{j} + 3\hat{k}$, $Q = 2\hat{i} + 3\hat{j} + \hat{k}$ এবং $R = 3\hat{i} + \hat{j} + 2\hat{k}$।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 2, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$$\overrightarrow{PQ}$ নির্ণয় করো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$PQ = Q − P = î + ĵ − 2k̂।$s$::text), null);
  tid := pg_temp.tid('hmath1', 2, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$দেখাও যে ত্রিভুজটি সমবাহু।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$|PQ| = √(1 + 1 + 4) = √6; QR = î − 2ĵ + k̂, |QR| = √6; RP = −2î + ĵ + k̂, |RP| = √6। তিন বাহু সমান, তাই সমবাহু।$s$::text), null);
  tid := pg_temp.tid('hmath1', 2, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$ত্রিভুজটির ক্ষেত্রফল ভেক্টর পদ্ধতিতে নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$PQ × PR, PR = 2î − ĵ − k̂: PQ × PR = (−1 − 2)î − (−1 + 4)ĵ + (−1 − 2)k̂ = −3î − 3ĵ − 3k̂; |…| = 3√3; ক্ষেত্রফল = 3√3/2 বর্গ একক।$s$::text), null);
  tid := pg_temp.tid('hmath1', 2, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$ত্রিভুজের তলের লম্ব একক ভেক্টর নির্ণয় করে দেখাও যে মূলবিন্দু থেকে তলটির দূরত্ব 2√3।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$লম্ব একক ভেক্টর n̂ = −(î + ĵ + k̂)/√3 (বা বিপরীত)। তলের সমীকরণ: x + y + z = 6 (P বসিয়ে 1 + 2 + 3 = 6)। মূলবিন্দু থেকে দূরত্ব = 6/√3 = 2√3।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 2, 4); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$তিনটি ভেক্টর $\vec{a} = \hat{i} + 2\hat{j} - \hat{k}$, $\vec{b} = 2\hat{i} - \hat{j} + \hat{k}$ এবং $\vec{c} = \hat{i} + p\hat{j} + 2\hat{k}$।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$তিনটি ভেক্টর $\vec{a} = \hat{i} + 2\hat{j} - \hat{k}$, $\vec{b} = 2\hat{i} - \hat{j} + \hat{k}$ এবং $\vec{c} = \hat{i} + p\hat{j} + 2\hat{k}$।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 2, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$$\vec{a}\cdot\vec{b}$ নির্ণয় করো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$2 − 2 − 1 = −1।$s$::text), null);
  tid := pg_temp.tid('hmath1', 2, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$$\vec{b}$ এর উপর $\vec{a}$ এর অভিক্ষেপ নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$a·b/|b| = −1/√6।$s$::text), null);
  tid := pg_temp.tid('hmath1', 2, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$p = 3 হলে স্কেলার ত্রিগুণন $\vec{a}\cdot(\vec{b}\times\vec{c})$ নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$b × c = (−2 − 3)î − (4 − 1)ĵ + (6 + 1)k̂ = −5î − 3ĵ + 7k̂; a·(b × c) = −5 − 6 − 7 = −18।$s$::text), null);
  tid := pg_temp.tid('hmath1', 2, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$p এর মান কত হলে ভেক্টর তিনটি সমতলীয় হবে এবং তখন একটিকে অপর দুটির রৈখিক সমাবেশরূপে প্রকাশ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$নির্ণায়ক |1 2 −1; 2 −1 1; 1 p 2| = 1(−2 − p) − 2(4 − 1) − 1(2p + 1) = −9 − 3p = 0 → p = −3। তখন c = xa + yb: x + 2y = 1, 2x − y = −3, −x + y = 2 → x = −1, y = 1; c = −a + b।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 2, 1); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি নৌকা স্থির পানিতে $4\hat{i} + 3\hat{j}$ km/h বেগে চলতে পারে। নদীর স্রোতের বেগ $2\hat{i} - \hat{j}$ km/h। নৌকাটি O(0, 0) থেকে যাত্রা শুরু করল।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি নৌকা স্থির পানিতে $4\hat{i} + 3\hat{j}$ km/h বেগে চলতে পারে। নদীর স্রোতের বেগ $2\hat{i} - \hat{j}$ km/h। নৌকাটি O(0, 0) থেকে যাত্রা শুরু করল।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 2, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$নৌকার লব্ধি বেগ নির্ণয় করো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$v = (4 + 2)î + (3 − 1)ĵ = 6î + 2ĵ km/h।$s$::text), null);
  tid := pg_temp.tid('hmath1', 2, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$লব্ধি বেগের মান ও x-অক্ষের সাথে কোণ নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$|v| = √40 = 2√10 ≈ 6.32 km/h; tan θ = 2/6 → θ ≈ 18.4°।$s$::text), null);
  tid := pg_temp.tid('hmath1', 2, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$2 ঘণ্টা পর নৌকার অবস্থান ভেক্টর ও মূলবিন্দু থেকে দূরত্ব নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$r = 2(6î + 2ĵ) = 12î + 4ĵ; দূরত্ব = √160 = 4√10 ≈ 12.65 km।$s$::text), null);
  tid := pg_temp.tid('hmath1', 2, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$নৌকাটিকে ঠিক y-অক্ষ বরাবর চলতে হলে স্থির পানিতে এর বেগ কেমন হতে হবে (মান 5 km/h রেখে) — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$স্থির পানির বেগ aî + bĵ, a² + b² = 25; লব্ধি x-উপাংশ a + 2 = 0 → a = −2, b = √21। বেগ = −2î + √21 ĵ; লব্ধি = (√21 − 1)ĵ ≈ 3.58ĵ km/h।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 2, 5); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$A(1, 2, 3) বিন্দুগামী একটি রেখা $\vec{d} = 2\hat{i} - \hat{j} + 2\hat{k}$ ভেক্টরের সমান্তরাল। B(3, 1, 5) একটি বিন্দু।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$A(1, 2, 3) বিন্দুগামী একটি রেখা $\vec{d} = 2\hat{i} - \hat{j} + 2\hat{k}$ ভেক্টরের সমান্তরাল। B(3, 1, 5) একটি বিন্দু।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 2, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$রেখাটির ভেক্টর সমীকরণ লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$r = (î + 2ĵ + 3k̂) + t(2î − ĵ + 2k̂)।$s$::text), null);
  tid := pg_temp.tid('hmath1', 2, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$B বিন্দুটি রেখার উপর আছে কি না যাচাই করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$1 + 2t = 3 → t = 1; তখন y = 2 − 1 = 1 ✓, z = 3 + 2 = 5 ✓ — B রেখার উপর আছে।$s$::text), null);
  tid := pg_temp.tid('hmath1', 2, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$রেখাটির কার্তেসীয় (প্রতিসম) সমীকরণ নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$(x − 1)/2 = (y − 2)/(−1) = (z − 3)/2।$s$::text), null);
  tid := pg_temp.tid('hmath1', 2, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$মূলবিন্দু থেকে রেখার উপর লম্বের পাদবিন্দু ও লম্ব দূরত্ব নির্ণয় করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$পাদবিন্দু P = (1 + 2t, 2 − t, 3 + 2t), OP·d = 0 → 2(1 + 2t) − (2 − t) + 2(3 + 2t) = 6 + 9t = 0 → t = −2/3; P = (−1/3, 8/3, 5/3); দূরত্ব = √(1 + 64 + 25)/3 = √90/3 = √10।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 2, 2); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$$\vec{P} = 3\hat{i} + 4\hat{j}$ ও $\vec{Q} = \hat{i} - 2\hat{j} + 2\hat{k}$ দুটি ভেক্টর।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$$\vec{P} = 3\hat{i} + 4\hat{j}$ ও $\vec{Q} = \hat{i} - 2\hat{j} + 2\hat{k}$ দুটি ভেক্টর।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 2, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$$\vec{P}$ এর দিকে একক ভেক্টর নির্ণয় করো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$|P| = 5; P̂ = (3î + 4ĵ)/5।$s$::text), null);
  tid := pg_temp.tid('hmath1', 2, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$$\vec{Q}$ এর দিক কোসাইনগুলো নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$|Q| = 3; cos α = 1/3, cos β = −2/3, cos γ = 2/3।$s$::text), null);
  tid := pg_temp.tid('hmath1', 2, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$$\vec{P} + \vec{Q}$ ও $\vec{P} - \vec{Q}$ নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$P + Q = 4î + 2ĵ + 2k̂; P − Q = 2î + 6ĵ − 2k̂।$s$::text), null);
  tid := pg_temp.tid('hmath1', 2, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$দেখাও যে $|\vec{P} + \vec{Q}|^2 + |\vec{P} - \vec{Q}|^2 = 2(|\vec{P}|^2 + |\vec{Q}|^2)$ এবং এর জ্যামিতিক অর্থ ব্যাখ্যা করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$বাম: (16 + 4 + 4) + (4 + 36 + 4) = 24 + 44 = 68; ডান: 2(25 + 9) = 68 ✓। অর্থ: সামান্তরিকের কর্ণদ্বয়ের বর্গের যোগফল বাহুগুলোর বর্গের যোগফলের সমান (সামান্তরিক সূত্র)।$s$::text), null);
end $do$;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.3.1.t001', pg_temp.tid('hmath1', 3, 1), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HM1.3.1.t001","topic":1,"level":1,"vars":{"p":{"set":[-4,-3,-2,-1,1,2,3,4,5]},"q":{"set":[-4,-3,-2,-1,1,2,3,4,5]},"u":{"set":[-4,-3,-2,-1,1,2,3,4,5]},"w":{"set":[-4,-3,-2,-1,1,2,3,4,5]}},"variants":[{"stems":["(${p}$, ${q}$) ও (${u}$, ${w}$) বিন্দুদ্বয়ের দূরত্ব কত একক?"],"answer":"sqrt((u-p)^2+(w-q)^2)","format":"surd","positive":true,"distractors":[{"expr":"sqrt((u+p)^2+(w+q)^2)","why":"স্থানাঙ্কের পার্থক্য নাও।"},{"expr":"abs(u-p)+abs(w-q)","why":"পিথাগোরাস।"},{"expr":"(u-p)^2+(w-q)^2","why":"বর্গমূল।"}],"solution":["d = √[(x₂ − x₁)² + (y₂ − y₁)²]।","= √{=(u-p)^2+(w-q)^2}।"]}],"concept":["দূরত্ব সূত্র পিথাগোরাসের উপপাদ্য থেকে আসে।"],"constraints":["(u-p)^2+(w-q)^2 > 0"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$($5$, $2$) ও ($-1$, $2$) বিন্দুদ্বয়ের দূরত্ব কত একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$4\\sqrt{2}$"},{"key":"b","text":"6"},{"key":"c","text":"12"},{"key":"d","text":"36"}]$j$::jsonb, 'engine:HM1.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 1) and not exists (select 1 from questions x where x.body = $j$($5$, $2$) ও ($-1$, $2$) বিন্দুদ্বয়ের দূরত্ব কত একক?$j$ and x.source_note = 'engine:HM1.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$d = √[(x₂ − x₁)² + (y₂ − y₁)²]।
= √36।

অন্যগুলো কেন নয়:
- **ক:** স্থানাঙ্কের পার্থক্য নাও।
- **গ:** A common slip value — recheck each step.
- **ঘ:** বর্গমূল।

> দূরত্ব সূত্র পিথাগোরাসের উপপাদ্য থেকে আসে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$($1$, $1$) ও ($-3$, $-2$) বিন্দুদ্বয়ের দূরত্ব কত একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"7"},{"key":"b","text":"$\\sqrt{5}$"},{"key":"c","text":"5"},{"key":"d","text":"25"}]$j$::jsonb, 'engine:HM1.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 1) and not exists (select 1 from questions x where x.body = $j$($1$, $1$) ও ($-3$, $-2$) বিন্দুদ্বয়ের দূরত্ব কত একক?$j$ and x.source_note = 'engine:HM1.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$d = √[(x₂ − x₁)² + (y₂ − y₁)²]।
= √25।

অন্যগুলো কেন নয়:
- **ক:** পিথাগোরাস।
- **খ:** স্থানাঙ্কের পার্থক্য নাও।
- **ঘ:** বর্গমূল।

> দূরত্ব সূত্র পিথাগোরাসের উপপাদ্য থেকে আসে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$($4$, $-4$) ও ($-2$, $4$) বিন্দুদ্বয়ের দূরত্ব কত একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"100"},{"key":"b","text":"10"},{"key":"c","text":"14"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM1.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 1) and not exists (select 1 from questions x where x.body = $j$($4$, $-4$) ও ($-2$, $4$) বিন্দুদ্বয়ের দূরত্ব কত একক?$j$ and x.source_note = 'engine:HM1.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$d = √[(x₂ − x₁)² + (y₂ − y₁)²]।
= √100।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল।
- **গ:** পিথাগোরাস।
- **ঘ:** স্থানাঙ্কের পার্থক্য নাও।

> দূরত্ব সূত্র পিথাগোরাসের উপপাদ্য থেকে আসে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$($-3$, $-1$) ও ($-4$, $-4$) বিন্দুদ্বয়ের দূরত্ব কত একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$2\\sqrt{10}$"},{"key":"b","text":"10"},{"key":"c","text":"$\\sqrt{10}$"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM1.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 1) and not exists (select 1 from questions x where x.body = $j$($-3$, $-1$) ও ($-4$, $-4$) বিন্দুদ্বয়ের দূরত্ব কত একক?$j$ and x.source_note = 'engine:HM1.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$d = √[(x₂ − x₁)² + (y₂ − y₁)²]।
= √10।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** বর্গমূল।
- **ঘ:** পিথাগোরাস।

> দূরত্ব সূত্র পিথাগোরাসের উপপাদ্য থেকে আসে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$($-1$, $2$) ও ($-2$, $2$) বিন্দুদ্বয়ের দূরত্ব কত একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"2"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"1"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM1.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 1) and not exists (select 1 from questions x where x.body = $j$($-1$, $2$) ও ($-2$, $2$) বিন্দুদ্বয়ের দূরত্ব কত একক?$j$ and x.source_note = 'engine:HM1.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$d = √[(x₂ − x₁)² + (y₂ − y₁)²]।
= √1।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **ঘ:** স্থানাঙ্কের পার্থক্য নাও।

> দূরত্ব সূত্র পিথাগোরাসের উপপাদ্য থেকে আসে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$($-4$, $-4$) ও ($-3$, $-4$) বিন্দুদ্বয়ের দূরত্ব কত একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"1"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"2"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:HM1.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 1) and not exists (select 1 from questions x where x.body = $j$($-4$, $-4$) ও ($-3$, $-4$) বিন্দুদ্বয়ের দূরত্ব কত একক?$j$ and x.source_note = 'engine:HM1.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$d = √[(x₂ − x₁)² + (y₂ − y₁)²]।
= √1।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> দূরত্ব সূত্র পিথাগোরাসের উপপাদ্য থেকে আসে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$($4$, $-3$) ও ($-4$, $3$) বিন্দুদ্বয়ের দূরত্ব কত একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"10"},{"key":"b","text":"0"},{"key":"c","text":"14"},{"key":"d","text":"100"}]$j$::jsonb, 'engine:HM1.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 1) and not exists (select 1 from questions x where x.body = $j$($4$, $-3$) ও ($-4$, $3$) বিন্দুদ্বয়ের দূরত্ব কত একক?$j$ and x.source_note = 'engine:HM1.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$d = √[(x₂ − x₁)² + (y₂ − y₁)²]।
= √100।

অন্যগুলো কেন নয়:
- **খ:** স্থানাঙ্কের পার্থক্য নাও।
- **গ:** পিথাগোরাস।
- **ঘ:** বর্গমূল।

> দূরত্ব সূত্র পিথাগোরাসের উপপাদ্য থেকে আসে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$($5$, $1$) ও ($5$, $-4$) বিন্দুদ্বয়ের দূরত্ব কত একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{5}{2}$"},{"key":"b","text":"10"},{"key":"c","text":"25"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM1.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 1) and not exists (select 1 from questions x where x.body = $j$($5$, $1$) ও ($5$, $-4$) বিন্দুদ্বয়ের দূরত্ব কত একক?$j$ and x.source_note = 'engine:HM1.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$d = √[(x₂ − x₁)² + (y₂ − y₁)²]।
= √25।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **গ:** বর্গমূল।

> দূরত্ব সূত্র পিথাগোরাসের উপপাদ্য থেকে আসে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$($-4$, $5$) ও ($-4$, $3$) বিন্দুদ্বয়ের দূরত্ব কত একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$8\\sqrt{2}$"},{"key":"b","text":"2"},{"key":"c","text":"1"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM1.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 1) and not exists (select 1 from questions x where x.body = $j$($-4$, $5$) ও ($-4$, $3$) বিন্দুদ্বয়ের দূরত্ব কত একক?$j$ and x.source_note = 'engine:HM1.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$d = √[(x₂ − x₁)² + (y₂ − y₁)²]।
= √4।

অন্যগুলো কেন নয়:
- **ক:** স্থানাঙ্কের পার্থক্য নাও।
- **গ:** A common slip value — recheck each step.
- **ঘ:** বর্গমূল।

> দূরত্ব সূত্র পিথাগোরাসের উপপাদ্য থেকে আসে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$($2$, $-1$) ও ($3$, $-4$) বিন্দুদ্বয়ের দূরত্ব কত একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\sqrt{10}$"},{"key":"b","text":"$5\\sqrt{2}$"},{"key":"c","text":"10"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM1.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 1) and not exists (select 1 from questions x where x.body = $j$($2$, $-1$) ও ($3$, $-4$) বিন্দুদ্বয়ের দূরত্ব কত একক?$j$ and x.source_note = 'engine:HM1.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$d = √[(x₂ − x₁)² + (y₂ − y₁)²]।
= √10।

অন্যগুলো কেন নয়:
- **খ:** স্থানাঙ্কের পার্থক্য নাও।
- **গ:** বর্গমূল।
- **ঘ:** পিথাগোরাস।

> দূরত্ব সূত্র পিথাগোরাসের উপপাদ্য থেকে আসে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.3.2.t001', pg_temp.tid('hmath1', 3, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.3.2.t001","topic":2,"level":2,"vars":{"p":{"set":[-4,-3,-2,-1,1,2,3,4,5]},"q":{"set":[-4,-3,-2,-1,1,2,3,4,5]},"u":{"set":[-4,-3,-2,-1,1,2,3,4,5]},"w":{"set":[-4,-3,-2,-1,1,2,3,4,5]},"m":{"set":[1,2,3]},"n":{"set":[1,2,3]}},"variants":[{"stems":["A({p}, {q}) ও B({u}, {w}) সংযোগকারী রেখাংশকে {m} : {n} অনুপাতে অন্তর্বিভক্তকারী বিন্দুর x-স্থানাঙ্ক কত?"],"answer":"(m*u+n*p)/(m+n)","format":"frac","positive":false,"distractors":[{"expr":"(m*p+n*u)/(m+n)","why":"m গুণ হয় B এর সাথে।"},{"expr":"(u+p)/2","why":"এটা মধ্যবিন্দু।"},{"expr":"(m*u-n*p)/(m-n)","why":"এটা বহির্বিভক্তি।"}],"solution":["x = (m x₂ + n x₁)/(m + n) = ({m}×{u} + {n}×({p}))/{=m+n}।","= {=(m*u+n*p)/(m+n)|frac}।"]}],"concept":["বহির্বিভক্তিতে যোগের জায়গায় বিয়োগ।"],"constraints":["m != n","u != p"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A(−2, 3) ও B(1, −2) সংযোগকারী রেখাংশকে 3 : 2 অনুপাতে অন্তর্বিভক্তকারী বিন্দুর x-স্থানাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7"},{"key":"b","text":"$-\\frac{1}{2}$"},{"key":"c","text":"$-\\frac{1}{5}$"},{"key":"d","text":"$-\\frac{4}{5}$"}]$j$::jsonb, 'engine:HM1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 2) and not exists (select 1 from questions x where x.body = $j$A(−2, 3) ও B(1, −2) সংযোগকারী রেখাংশকে 3 : 2 অনুপাতে অন্তর্বিভক্তকারী বিন্দুর x-স্থানাঙ্ক কত?$j$ and x.source_note = 'engine:HM1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$x = (m x₂ + n x₁)/(m + n) = (3×1 + 2×(−2))/5।
= $-\frac{1}{5}$।

অন্যগুলো কেন নয়:
- **ক:** এটা বহির্বিভক্তি।
- **খ:** এটা মধ্যবিন্দু।
- **ঘ:** m গুণ হয় B এর সাথে।

> বহির্বিভক্তিতে যোগের জায়গায় বিয়োগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A(4, −1) ও B(−3, 5) সংযোগকারী রেখাংশকে 1 : 3 অনুপাতে অন্তর্বিভক্তকারী বিন্দুর x-স্থানাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{15}{2}$"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"$\\frac{9}{4}$"},{"key":"d","text":"$-\\frac{5}{4}$"}]$j$::jsonb, 'engine:HM1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 2) and not exists (select 1 from questions x where x.body = $j$A(4, −1) ও B(−3, 5) সংযোগকারী রেখাংশকে 1 : 3 অনুপাতে অন্তর্বিভক্তকারী বিন্দুর x-স্থানাঙ্ক কত?$j$ and x.source_note = 'engine:HM1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$x = (m x₂ + n x₁)/(m + n) = (1×−3 + 3×(4))/4।
= $\frac{9}{4}$।

অন্যগুলো কেন নয়:
- **ক:** এটা বহির্বিভক্তি।
- **খ:** এটা মধ্যবিন্দু।
- **ঘ:** m গুণ হয় B এর সাথে।

> বহির্বিভক্তিতে যোগের জায়গায় বিয়োগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A(4, −4) ও B(2, 1) সংযোগকারী রেখাংশকে 1 : 2 অনুপাতে অন্তর্বিভক্তকারী বিন্দুর x-স্থানাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"6"},{"key":"c","text":"$\\frac{8}{3}$"},{"key":"d","text":"$\\frac{10}{3}$"}]$j$::jsonb, 'engine:HM1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 2) and not exists (select 1 from questions x where x.body = $j$A(4, −4) ও B(2, 1) সংযোগকারী রেখাংশকে 1 : 2 অনুপাতে অন্তর্বিভক্তকারী বিন্দুর x-স্থানাঙ্ক কত?$j$ and x.source_note = 'engine:HM1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$x = (m x₂ + n x₁)/(m + n) = (1×2 + 2×(4))/3।
= $\frac{10}{3}$।

অন্যগুলো কেন নয়:
- **ক:** এটা মধ্যবিন্দু।
- **খ:** এটা বহির্বিভক্তি।
- **গ:** m গুণ হয় B এর সাথে।

> বহির্বিভক্তিতে যোগের জায়গায় বিয়োগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A(2, −4) ও B(4, −3) সংযোগকারী রেখাংশকে 3 : 2 অনুপাতে অন্তর্বিভক্তকারী বিন্দুর x-স্থানাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"$\\frac{14}{5}$"},{"key":"c","text":"8"},{"key":"d","text":"$\\frac{16}{5}$"}]$j$::jsonb, 'engine:HM1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 2) and not exists (select 1 from questions x where x.body = $j$A(2, −4) ও B(4, −3) সংযোগকারী রেখাংশকে 3 : 2 অনুপাতে অন্তর্বিভক্তকারী বিন্দুর x-স্থানাঙ্ক কত?$j$ and x.source_note = 'engine:HM1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$x = (m x₂ + n x₁)/(m + n) = (3×4 + 2×(2))/5।
= $\frac{16}{5}$।

অন্যগুলো কেন নয়:
- **ক:** এটা মধ্যবিন্দু।
- **খ:** m গুণ হয় B এর সাথে।
- **গ:** এটা বহির্বিভক্তি।

> বহির্বিভক্তিতে যোগের জায়গায় বিয়োগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A(−3, 4) ও B(−4, 3) সংযোগকারী রেখাংশকে 3 : 1 অনুপাতে অন্তর্বিভক্তকারী বিন্দুর x-স্থানাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{15}{4}$"},{"key":"b","text":"$-\\frac{9}{2}$"},{"key":"c","text":"$-\\frac{13}{4}$"},{"key":"d","text":"$-\\frac{7}{2}$"}]$j$::jsonb, 'engine:HM1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 2) and not exists (select 1 from questions x where x.body = $j$A(−3, 4) ও B(−4, 3) সংযোগকারী রেখাংশকে 3 : 1 অনুপাতে অন্তর্বিভক্তকারী বিন্দুর x-স্থানাঙ্ক কত?$j$ and x.source_note = 'engine:HM1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$x = (m x₂ + n x₁)/(m + n) = (3×−4 + 1×(−3))/4।
= $-\frac{15}{4}$।

অন্যগুলো কেন নয়:
- **খ:** এটা বহির্বিভক্তি।
- **গ:** m গুণ হয় B এর সাথে।
- **ঘ:** এটা মধ্যবিন্দু।

> বহির্বিভক্তিতে যোগের জায়গায় বিয়োগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A(−1, −3) ও B(3, −2) সংযোগকারী রেখাংশকে 1 : 2 অনুপাতে অন্তর্বিভক্তকারী বিন্দুর x-স্থানাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−5"},{"key":"b","text":"$\\frac{1}{3}$"},{"key":"c","text":"$\\frac{5}{3}$"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 2) and not exists (select 1 from questions x where x.body = $j$A(−1, −3) ও B(3, −2) সংযোগকারী রেখাংশকে 1 : 2 অনুপাতে অন্তর্বিভক্তকারী বিন্দুর x-স্থানাঙ্ক কত?$j$ and x.source_note = 'engine:HM1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$x = (m x₂ + n x₁)/(m + n) = (1×3 + 2×(−1))/3।
= $\frac{1}{3}$।

অন্যগুলো কেন নয়:
- **ক:** এটা বহির্বিভক্তি।
- **গ:** m গুণ হয় B এর সাথে।
- **ঘ:** এটা মধ্যবিন্দু।

> বহির্বিভক্তিতে যোগের জায়গায় বিয়োগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A(2, 5) ও B(5, 4) সংযোগকারী রেখাংশকে 3 : 2 অনুপাতে অন্তর্বিভক্তকারী বিন্দুর x-স্থানাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{7}{2}$"},{"key":"b","text":"11"},{"key":"c","text":"$\\frac{16}{5}$"},{"key":"d","text":"$\\frac{19}{5}$"}]$j$::jsonb, 'engine:HM1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 2) and not exists (select 1 from questions x where x.body = $j$A(2, 5) ও B(5, 4) সংযোগকারী রেখাংশকে 3 : 2 অনুপাতে অন্তর্বিভক্তকারী বিন্দুর x-স্থানাঙ্ক কত?$j$ and x.source_note = 'engine:HM1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$x = (m x₂ + n x₁)/(m + n) = (3×5 + 2×(2))/5।
= $\frac{19}{5}$।

অন্যগুলো কেন নয়:
- **ক:** এটা মধ্যবিন্দু।
- **খ:** এটা বহির্বিভক্তি।
- **গ:** m গুণ হয় B এর সাথে।

> বহির্বিভক্তিতে যোগের জায়গায় বিয়োগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A(−4, −1) ও B(1, 2) সংযোগকারী রেখাংশকে 1 : 3 অনুপাতে অন্তর্বিভক্তকারী বিন্দুর x-স্থানাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{13}{2}$"},{"key":"b","text":"$-\\frac{1}{4}$"},{"key":"c","text":"$-\\frac{3}{2}$"},{"key":"d","text":"$-\\frac{11}{4}$"}]$j$::jsonb, 'engine:HM1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 2) and not exists (select 1 from questions x where x.body = $j$A(−4, −1) ও B(1, 2) সংযোগকারী রেখাংশকে 1 : 3 অনুপাতে অন্তর্বিভক্তকারী বিন্দুর x-স্থানাঙ্ক কত?$j$ and x.source_note = 'engine:HM1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$x = (m x₂ + n x₁)/(m + n) = (1×1 + 3×(−4))/4।
= $-\frac{11}{4}$।

অন্যগুলো কেন নয়:
- **ক:** এটা বহির্বিভক্তি।
- **খ:** m গুণ হয় B এর সাথে।
- **গ:** এটা মধ্যবিন্দু।

> বহির্বিভক্তিতে যোগের জায়গায় বিয়োগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A(−3, −3) ও B(3, 5) সংযোগকারী রেখাংশকে 2 : 3 অনুপাতে অন্তর্বিভক্তকারী বিন্দুর x-স্থানাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−15"},{"key":"b","text":"$-\\frac{3}{5}$"},{"key":"c","text":"0"},{"key":"d","text":"$\\frac{3}{5}$"}]$j$::jsonb, 'engine:HM1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 2) and not exists (select 1 from questions x where x.body = $j$A(−3, −3) ও B(3, 5) সংযোগকারী রেখাংশকে 2 : 3 অনুপাতে অন্তর্বিভক্তকারী বিন্দুর x-স্থানাঙ্ক কত?$j$ and x.source_note = 'engine:HM1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$x = (m x₂ + n x₁)/(m + n) = (2×3 + 3×(−3))/5।
= $-\frac{3}{5}$।

অন্যগুলো কেন নয়:
- **ক:** এটা বহির্বিভক্তি।
- **গ:** এটা মধ্যবিন্দু।
- **ঘ:** m গুণ হয় B এর সাথে।

> বহির্বিভক্তিতে যোগের জায়গায় বিয়োগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A(4, 4) ও B(5, 5) সংযোগকারী রেখাংশকে 1 : 3 অনুপাতে অন্তর্বিভক্তকারী বিন্দুর x-স্থানাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{19}{4}$"},{"key":"b","text":"$\\frac{9}{2}$"},{"key":"c","text":"$\\frac{7}{2}$"},{"key":"d","text":"$\\frac{17}{4}$"}]$j$::jsonb, 'engine:HM1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 2) and not exists (select 1 from questions x where x.body = $j$A(4, 4) ও B(5, 5) সংযোগকারী রেখাংশকে 1 : 3 অনুপাতে অন্তর্বিভক্তকারী বিন্দুর x-স্থানাঙ্ক কত?$j$ and x.source_note = 'engine:HM1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$x = (m x₂ + n x₁)/(m + n) = (1×5 + 3×(4))/4।
= $\frac{17}{4}$।

অন্যগুলো কেন নয়:
- **ক:** m গুণ হয় B এর সাথে।
- **খ:** এটা মধ্যবিন্দু।
- **গ:** এটা বহির্বিভক্তি।

> বহির্বিভক্তিতে যোগের জায়গায় বিয়োগ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.3.2.t002', pg_temp.tid('hmath1', 3, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.3.2.t002","topic":2,"level":2,"vars":{"a":{"set":[-4,-3,-2,-1,1,2,3,4,5]},"b":{"set":[-4,-3,-2,-1,1,2,3,4,5]},"c":{"set":[-4,-3,-2,-1,1,2,3,4,5]},"d":{"set":[-4,-3,-2,-1,1,2,3,4,5]},"e":{"set":[-4,-3,-2,-1,1,2,3,4,5]},"f":{"set":[-4,-3,-2,-1,1,2,3,4,5]}},"variants":[{"stems":["(${a}$, ${b}$), (${c}$, ${d}$) ও (${e}$, ${f}$) শীর্ষবিশিষ্ট ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?"],"answer":"abs(a*(d-f)+c*(f-b)+e*(b-d))/2","format":"frac","positive":true,"distractors":[{"expr":"abs(a*(d-f)+c*(f-b)+e*(b-d))","why":"½ গুণ।"},{"expr":"abs(a*d+c*f+e*b)/2","why":"নির্ণায়ক সূত্র।"},{"expr":"abs(a*(d-f)+c*(f-b)+e*(b-d))/4","why":"½।"}],"solution":["ক্ষেত্রফল = ½|x₁(y₂ − y₃) + x₂(y₃ − y₁) + x₃(y₁ − y₂)|।","= {=abs(a*(d-f)+c*(f-b)+e*(b-d))/2|frac}।"]}],"concept":["ক্ষেত্রফল শূন্য হলে বিন্দু তিনটি সমরেখ।"],"constraints":["a*(d-f)+c*(f-b)+e*(b-d) != 0"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$($2$, $-2$), ($-2$, $3$) ও ($2$, $-1$) শীর্ষবিশিষ্ট ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"3"},{"key":"c","text":"4"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 2) and not exists (select 1 from questions x where x.body = $j$($2$, $-2$), ($-2$, $3$) ও ($2$, $-1$) শীর্ষবিশিষ্ট ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:HM1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ক্ষেত্রফল = ½|x₁(y₂ − y₃) + x₂(y₃ − y₁) + x₃(y₁ − y₂)|।
= 2।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** ½ গুণ।
- **ঘ:** ½।

> ক্ষেত্রফল শূন্য হলে বিন্দু তিনটি সমরেখ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$($2$, $4$), ($3$, $-1$) ও ($-2$, $-3$) শীর্ষবিশিষ্ট ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{27}{4}$"},{"key":"b","text":"$\\frac{27}{2}$"},{"key":"c","text":"$\\frac{19}{2}$"},{"key":"d","text":"27"}]$j$::jsonb, 'engine:HM1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 2) and not exists (select 1 from questions x where x.body = $j$($2$, $4$), ($3$, $-1$) ও ($-2$, $-3$) শীর্ষবিশিষ্ট ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:HM1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ক্ষেত্রফল = ½|x₁(y₂ − y₃) + x₂(y₃ − y₁) + x₃(y₁ − y₂)|।
= $\frac{27}{2}$।

অন্যগুলো কেন নয়:
- **ক:** ½।
- **গ:** নির্ণায়ক সূত্র।
- **ঘ:** ½ গুণ।

> ক্ষেত্রফল শূন্য হলে বিন্দু তিনটি সমরেখ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$($3$, $1$), ($2$, $-4$) ও ($4$, $4$) শীর্ষবিশিষ্ট ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"0"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 2) and not exists (select 1 from questions x where x.body = $j$($3$, $1$), ($2$, $-4$) ও ($4$, $4$) শীর্ষবিশিষ্ট ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:HM1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ক্ষেত্রফল = ½|x₁(y₂ − y₃) + x₂(y₃ − y₁) + x₃(y₁ − y₂)|।
= 1।

অন্যগুলো কেন নয়:
- **ক:** ½ গুণ।
- **খ:** ½।
- **গ:** নির্ণায়ক সূত্র।

> ক্ষেত্রফল শূন্য হলে বিন্দু তিনটি সমরেখ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$($5$, $-4$), ($-4$, $-4$) ও ($5$, $5$) শীর্ষবিশিষ্ট ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"30"},{"key":"b","text":"$\\frac{81}{2}$"},{"key":"c","text":"$\\frac{81}{4}$"},{"key":"d","text":"81"}]$j$::jsonb, 'engine:HM1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 2) and not exists (select 1 from questions x where x.body = $j$($5$, $-4$), ($-4$, $-4$) ও ($5$, $5$) শীর্ষবিশিষ্ট ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:HM1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ক্ষেত্রফল = ½|x₁(y₂ − y₃) + x₂(y₃ − y₁) + x₃(y₁ − y₂)|।
= $\frac{81}{2}$।

অন্যগুলো কেন নয়:
- **ক:** নির্ণায়ক সূত্র।
- **গ:** ½।
- **ঘ:** ½ গুণ।

> ক্ষেত্রফল শূন্য হলে বিন্দু তিনটি সমরেখ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$($5$, $-4$), ($4$, $-1$) ও ($-2$, $-1$) শীর্ষবিশিষ্ট ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{2}$"},{"key":"b","text":"18"},{"key":"c","text":"9"},{"key":"d","text":"$\\frac{9}{2}$"}]$j$::jsonb, 'engine:HM1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 2) and not exists (select 1 from questions x where x.body = $j$($5$, $-4$), ($4$, $-1$) ও ($-2$, $-1$) শীর্ষবিশিষ্ট ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:HM1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ক্ষেত্রফল = ½|x₁(y₂ − y₃) + x₂(y₃ − y₁) + x₃(y₁ − y₂)|।
= 9।

অন্যগুলো কেন নয়:
- **ক:** নির্ণায়ক সূত্র।
- **খ:** ½ গুণ।
- **ঘ:** ½।

> ক্ষেত্রফল শূন্য হলে বিন্দু তিনটি সমরেখ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$($-1$, $2$), ($-1$, $4$) ও ($-3$, $5$) শীর্ষবিশিষ্ট ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"1"},{"key":"c","text":"4"},{"key":"d","text":"$\\frac{15}{2}$"}]$j$::jsonb, 'engine:HM1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 2) and not exists (select 1 from questions x where x.body = $j$($-1$, $2$), ($-1$, $4$) ও ($-3$, $5$) শীর্ষবিশিষ্ট ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:HM1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ক্ষেত্রফল = ½|x₁(y₂ − y₃) + x₂(y₃ − y₁) + x₃(y₁ − y₂)|।
= 2।

অন্যগুলো কেন নয়:
- **খ:** ½।
- **গ:** ½ গুণ।
- **ঘ:** নির্ণায়ক সূত্র।

> ক্ষেত্রফল শূন্য হলে বিন্দু তিনটি সমরেখ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$($5$, $-4$), ($-4$, $5$) ও ($-3$, $1$) শীর্ষবিশিষ্ট ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{33}{2}$"},{"key":"b","text":"$\\frac{27}{2}$"},{"key":"c","text":"27"},{"key":"d","text":"$\\frac{27}{4}$"}]$j$::jsonb, 'engine:HM1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 2) and not exists (select 1 from questions x where x.body = $j$($5$, $-4$), ($-4$, $5$) ও ($-3$, $1$) শীর্ষবিশিষ্ট ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:HM1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ক্ষেত্রফল = ½|x₁(y₂ − y₃) + x₂(y₃ − y₁) + x₃(y₁ − y₂)|।
= $\frac{27}{2}$।

অন্যগুলো কেন নয়:
- **ক:** নির্ণায়ক সূত্র।
- **গ:** ½ গুণ।
- **ঘ:** ½।

> ক্ষেত্রফল শূন্য হলে বিন্দু তিনটি সমরেখ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$($-4$, $-2$), ($5$, $-4$) ও ($5$, $-2$) শীর্ষবিশিষ্ট ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"18"},{"key":"b","text":"2"},{"key":"c","text":"$\\frac{9}{2}$"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:HM1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 2) and not exists (select 1 from questions x where x.body = $j$($-4$, $-2$), ($5$, $-4$) ও ($5$, $-2$) শীর্ষবিশিষ্ট ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:HM1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ক্ষেত্রফল = ½|x₁(y₂ − y₃) + x₂(y₃ − y₁) + x₃(y₁ − y₂)|।
= 9।

অন্যগুলো কেন নয়:
- **ক:** ½ গুণ।
- **খ:** নির্ণায়ক সূত্র।
- **গ:** ½।

> ক্ষেত্রফল শূন্য হলে বিন্দু তিনটি সমরেখ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$($4$, $2$), ($-3$, $2$) ও ($-2$, $-2$) শীর্ষবিশিষ্ট ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7"},{"key":"b","text":"14"},{"key":"c","text":"5"},{"key":"d","text":"28"}]$j$::jsonb, 'engine:HM1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 2) and not exists (select 1 from questions x where x.body = $j$($4$, $2$), ($-3$, $2$) ও ($-2$, $-2$) শীর্ষবিশিষ্ট ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:HM1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ক্ষেত্রফল = ½|x₁(y₂ − y₃) + x₂(y₃ − y₁) + x₃(y₁ − y₂)|।
= 14।

অন্যগুলো কেন নয়:
- **ক:** ½।
- **গ:** নির্ণায়ক সূত্র।
- **ঘ:** ½ গুণ।

> ক্ষেত্রফল শূন্য হলে বিন্দু তিনটি সমরেখ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$($1$, $1$), ($4$, $3$) ও ($-1$, $-4$) শীর্ষবিশিষ্ট ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{11}{4}$"},{"key":"b","text":"11"},{"key":"c","text":"$\\frac{11}{2}$"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:HM1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 2) and not exists (select 1 from questions x where x.body = $j$($1$, $1$), ($4$, $3$) ও ($-1$, $-4$) শীর্ষবিশিষ্ট ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:HM1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ক্ষেত্রফল = ½|x₁(y₂ − y₃) + x₂(y₃ − y₁) + x₃(y₁ − y₂)|।
= $\frac{11}{2}$।

অন্যগুলো কেন নয়:
- **ক:** ½।
- **খ:** ½ গুণ।
- **ঘ:** নির্ণায়ক সূত্র।

> ক্ষেত্রফল শূন্য হলে বিন্দু তিনটি সমরেখ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.3.3.t001', pg_temp.tid('hmath1', 3, 3), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HM1.3.3.t001","topic":3,"level":1,"vars":{"p":{"set":[-4,-3,-2,-1,1,2,3,4,5]},"q":{"set":[-4,-3,-2,-1,1,2,3,4,5]},"u":{"set":[-4,-3,-2,-1,1,2,3,4,5]},"w":{"set":[-4,-3,-2,-1,1,2,3,4,5]}},"variants":[{"stems":["({p}, {q}) ও ({u}, {w}) বিন্দুগামী রেখার ঢাল কত?"],"answer":"(w-q)/(u-p)","format":"frac","positive":false,"distractors":[{"expr":"(u-p)/(w-q)","why":"ঢাল = Δy/Δx।"},{"expr":"(w+q)/(u+p)","why":"পার্থক্য।"},{"expr":"-(w-q)/(u-p)","why":"চিহ্ন দেখো।"}],"solution":["m = (y₂ − y₁)/(x₂ − x₁) = ({=w-q})/({=u-p})।","= {=(w-q)/(u-p)|frac}।"]}],"concept":["x-অক্ষের সমান্তরাল রেখার ঢাল 0, y-অক্ষের সমান্তরালের অসংজ্ঞায়িত।"],"constraints":["u != p","w != q"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(−1, 2) ও (−3, 3) বিন্দুগামী রেখার ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"−2"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"$-\\frac{5}{4}$"},{"key":"d","text":"$-\\frac{1}{2}$"}]$j$::jsonb, 'engine:HM1.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 3) and not exists (select 1 from questions x where x.body = $j$(−1, 2) ও (−3, 3) বিন্দুগামী রেখার ঢাল কত?$j$ and x.source_note = 'engine:HM1.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$m = (y₂ − y₁)/(x₂ − x₁) = (1)/(−2)।
= $-\frac{1}{2}$।

অন্যগুলো কেন নয়:
- **ক:** ঢাল = Δy/Δx।
- **খ:** চিহ্ন দেখো।
- **গ:** পার্থক্য।

> x-অক্ষের সমান্তরাল রেখার ঢাল 0, y-অক্ষের সমান্তরালের অসংজ্ঞায়িত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(−4, −3) ও (−2, 1) বিন্দুগামী রেখার ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{1}{2}$"},{"key":"b","text":"−2"},{"key":"c","text":"$\\frac{1}{3}$"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM1.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 3) and not exists (select 1 from questions x where x.body = $j$(−4, −3) ও (−2, 1) বিন্দুগামী রেখার ঢাল কত?$j$ and x.source_note = 'engine:HM1.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$m = (y₂ − y₁)/(x₂ − x₁) = (4)/(2)।
= 2।

অন্যগুলো কেন নয়:
- **ক:** ঢাল = Δy/Δx।
- **খ:** চিহ্ন দেখো।
- **গ:** পার্থক্য।

> x-অক্ষের সমান্তরাল রেখার ঢাল 0, y-অক্ষের সমান্তরালের অসংজ্ঞায়িত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(5, −1) ও (3, 4) বিন্দুগামী রেখার ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{3}{8}$"},{"key":"b","text":"$-\\frac{5}{2}$"},{"key":"c","text":"$-\\frac{2}{5}$"},{"key":"d","text":"$\\frac{5}{2}$"}]$j$::jsonb, 'engine:HM1.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 3) and not exists (select 1 from questions x where x.body = $j$(5, −1) ও (3, 4) বিন্দুগামী রেখার ঢাল কত?$j$ and x.source_note = 'engine:HM1.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$m = (y₂ − y₁)/(x₂ − x₁) = (5)/(−2)।
= $-\frac{5}{2}$।

অন্যগুলো কেন নয়:
- **ক:** পার্থক্য।
- **গ:** ঢাল = Δy/Δx।
- **ঘ:** চিহ্ন দেখো।

> x-অক্ষের সমান্তরাল রেখার ঢাল 0, y-অক্ষের সমান্তরালের অসংজ্ঞায়িত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(−4, 1) ও (−2, 4) বিন্দুগামী রেখার ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$-\\frac{5}{6}$"},{"key":"b","text":"$-\\frac{3}{2}$"},{"key":"c","text":"$\\frac{3}{2}$"},{"key":"d","text":"$\\frac{2}{3}$"}]$j$::jsonb, 'engine:HM1.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 3) and not exists (select 1 from questions x where x.body = $j$(−4, 1) ও (−2, 4) বিন্দুগামী রেখার ঢাল কত?$j$ and x.source_note = 'engine:HM1.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$m = (y₂ − y₁)/(x₂ − x₁) = (3)/(2)।
= $\frac{3}{2}$।

অন্যগুলো কেন নয়:
- **ক:** পার্থক্য।
- **খ:** চিহ্ন দেখো।
- **ঘ:** ঢাল = Δy/Δx।

> x-অক্ষের সমান্তরাল রেখার ঢাল 0, y-অক্ষের সমান্তরালের অসংজ্ঞায়িত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(1, 5) ও (−1, −3) বিন্দুগামী রেখার ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"8"},{"key":"b","text":"−4"},{"key":"c","text":"4"},{"key":"d","text":"$\\frac{1}{4}$"}]$j$::jsonb, 'engine:HM1.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 3) and not exists (select 1 from questions x where x.body = $j$(1, 5) ও (−1, −3) বিন্দুগামী রেখার ঢাল কত?$j$ and x.source_note = 'engine:HM1.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$m = (y₂ − y₁)/(x₂ − x₁) = (−8)/(−2)।
= 4।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** চিহ্ন দেখো।
- **ঘ:** ঢাল = Δy/Δx।

> x-অক্ষের সমান্তরাল রেখার ঢাল 0, y-অক্ষের সমান্তরালের অসংজ্ঞায়িত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(−4, 4) ও (−3, −3) বিন্দুগামী রেখার ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"−14"},{"key":"b","text":"7"},{"key":"c","text":"−7"},{"key":"d","text":"$-\\frac{1}{7}$"}]$j$::jsonb, 'engine:HM1.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 3) and not exists (select 1 from questions x where x.body = $j$(−4, 4) ও (−3, −3) বিন্দুগামী রেখার ঢাল কত?$j$ and x.source_note = 'engine:HM1.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$m = (y₂ − y₁)/(x₂ − x₁) = (−7)/(1)।
= −7।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** চিহ্ন দেখো।
- **ঘ:** ঢাল = Δy/Δx।

> x-অক্ষের সমান্তরাল রেখার ঢাল 0, y-অক্ষের সমান্তরালের অসংজ্ঞায়িত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(2, 2) ও (−2, 4) বিন্দুগামী রেখার ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{1}{2}$"},{"key":"b","text":"−1"},{"key":"c","text":"$-\\frac{1}{2}$"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:HM1.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 3) and not exists (select 1 from questions x where x.body = $j$(2, 2) ও (−2, 4) বিন্দুগামী রেখার ঢাল কত?$j$ and x.source_note = 'engine:HM1.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$m = (y₂ − y₁)/(x₂ − x₁) = (2)/(−4)।
= $-\frac{1}{2}$।

অন্যগুলো কেন নয়:
- **ক:** চিহ্ন দেখো।
- **খ:** A common slip value — recheck each step.
- **ঘ:** ঢাল = Δy/Δx।

> x-অক্ষের সমান্তরাল রেখার ঢাল 0, y-অক্ষের সমান্তরালের অসংজ্ঞায়িত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(1, −3) ও (−1, 3) বিন্দুগামী রেখার ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"−6"},{"key":"b","text":"−3"},{"key":"c","text":"$-\\frac{1}{3}$"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM1.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 3) and not exists (select 1 from questions x where x.body = $j$(1, −3) ও (−1, 3) বিন্দুগামী রেখার ঢাল কত?$j$ and x.source_note = 'engine:HM1.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$m = (y₂ − y₁)/(x₂ − x₁) = (6)/(−2)।
= −3।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** ঢাল = Δy/Δx।
- **ঘ:** চিহ্ন দেখো।

> x-অক্ষের সমান্তরাল রেখার ঢাল 0, y-অক্ষের সমান্তরালের অসংজ্ঞায়িত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(4, −4) ও (2, −2) বিন্দুগামী রেখার ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"−1"},{"key":"b","text":"$-\\frac{1}{2}$"},{"key":"c","text":"−2"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM1.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 3) and not exists (select 1 from questions x where x.body = $j$(4, −4) ও (2, −2) বিন্দুগামী রেখার ঢাল কত?$j$ and x.source_note = 'engine:HM1.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$m = (y₂ − y₁)/(x₂ − x₁) = (2)/(−2)।
= −1।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** চিহ্ন দেখো।

> x-অক্ষের সমান্তরাল রেখার ঢাল 0, y-অক্ষের সমান্তরালের অসংজ্ঞায়িত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(5, 5) ও (4, −3) বিন্দুগামী রেখার ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{1}{8}$"},{"key":"b","text":"8"},{"key":"c","text":"$\\frac{2}{9}$"},{"key":"d","text":"−8"}]$j$::jsonb, 'engine:HM1.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 3) and not exists (select 1 from questions x where x.body = $j$(5, 5) ও (4, −3) বিন্দুগামী রেখার ঢাল কত?$j$ and x.source_note = 'engine:HM1.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$m = (y₂ − y₁)/(x₂ − x₁) = (−8)/(−1)।
= 8।

অন্যগুলো কেন নয়:
- **ক:** ঢাল = Δy/Δx।
- **গ:** পার্থক্য।
- **ঘ:** চিহ্ন দেখো।

> x-অক্ষের সমান্তরাল রেখার ঢাল 0, y-অক্ষের সমান্তরালের অসংজ্ঞায়িত।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.3.3.t002', pg_temp.tid('hmath1', 3, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.3.3.t002","topic":3,"level":2,"vars":{"a":{"set":[1,2,3,4]},"b":{"set":[1,2,3,5]},"c":{"set":[-4,-3,-2,-1,1,2,3,4,5]}},"variants":[{"stems":["${a}x + {b}y {signed(c)} = 0$ রেখার ঢাল কত?"],"answer":"-a/b","format":"frac","positive":false,"distractors":[{"expr":"a/b","why":"ঢাল = −a/b।"},{"expr":"-b/a","why":"উল্টো।"},{"expr":"-c/b","why":"এটা y-ছেদক।"}],"solution":["by = −ax − c → y = −(a/b)x − c/b।","ঢাল = −{a}/{b} = {=-a/b|frac}।"]}],"concept":["ax + by + c = 0 রেখার ঢাল −a/b, y-ছেদক −c/b।"],"constraints":["a != b"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$1x + 3y - 4 = 0$ রেখার ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{3}$"},{"key":"b","text":"$-\\frac{1}{3}$"},{"key":"c","text":"$\\frac{4}{3}$"},{"key":"d","text":"−3"}]$j$::jsonb, 'engine:HM1.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 3) and not exists (select 1 from questions x where x.body = $j$$1x + 3y - 4 = 0$ রেখার ঢাল কত?$j$ and x.source_note = 'engine:HM1.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$by = −ax − c → y = −(a/b)x − c/b।
ঢাল = −1/3 = $-\frac{1}{3}$।

অন্যগুলো কেন নয়:
- **ক:** ঢাল = −a/b।
- **গ:** এটা y-ছেদক।
- **ঘ:** উল্টো।

> ax + by + c = 0 রেখার ঢাল −a/b, y-ছেদক −c/b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$1x + 5y + 2 = 0$ রেখার ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−5"},{"key":"b","text":"$\\frac{1}{5}$"},{"key":"c","text":"$-\\frac{1}{5}$"},{"key":"d","text":"$-\\frac{2}{5}$"}]$j$::jsonb, 'engine:HM1.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 3) and not exists (select 1 from questions x where x.body = $j$$1x + 5y + 2 = 0$ রেখার ঢাল কত?$j$ and x.source_note = 'engine:HM1.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$by = −ax − c → y = −(a/b)x − c/b।
ঢাল = −1/5 = $-\frac{1}{5}$।

অন্যগুলো কেন নয়:
- **ক:** উল্টো।
- **খ:** ঢাল = −a/b।
- **ঘ:** এটা y-ছেদক।

> ax + by + c = 0 রেখার ঢাল −a/b, y-ছেদক −c/b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$3x + 5y + 1 = 0$ রেখার ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{3}{5}$"},{"key":"b","text":"$\\frac{3}{5}$"},{"key":"c","text":"$-\\frac{5}{3}$"},{"key":"d","text":"$-\\frac{1}{5}$"}]$j$::jsonb, 'engine:HM1.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 3) and not exists (select 1 from questions x where x.body = $j$$3x + 5y + 1 = 0$ রেখার ঢাল কত?$j$ and x.source_note = 'engine:HM1.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$by = −ax − c → y = −(a/b)x − c/b।
ঢাল = −3/5 = $-\frac{3}{5}$।

অন্যগুলো কেন নয়:
- **খ:** ঢাল = −a/b।
- **গ:** উল্টো।
- **ঘ:** এটা y-ছেদক।

> ax + by + c = 0 রেখার ঢাল −a/b, y-ছেদক −c/b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$1x + 3y - 3 = 0$ রেখার ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"$\\frac{1}{3}$"},{"key":"c","text":"$-\\frac{1}{3}$"},{"key":"d","text":"−3"}]$j$::jsonb, 'engine:HM1.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 3) and not exists (select 1 from questions x where x.body = $j$$1x + 3y - 3 = 0$ রেখার ঢাল কত?$j$ and x.source_note = 'engine:HM1.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$by = −ax − c → y = −(a/b)x − c/b।
ঢাল = −1/3 = $-\frac{1}{3}$।

অন্যগুলো কেন নয়:
- **ক:** এটা y-ছেদক।
- **খ:** ঢাল = −a/b।
- **ঘ:** উল্টো।

> ax + by + c = 0 রেখার ঢাল −a/b, y-ছেদক −c/b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$4x + 3y + 4 = 0$ রেখার ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{3}{4}$"},{"key":"b","text":"$-\\frac{8}{3}$"},{"key":"c","text":"$\\frac{4}{3}$"},{"key":"d","text":"$-\\frac{4}{3}$"}]$j$::jsonb, 'engine:HM1.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 3) and not exists (select 1 from questions x where x.body = $j$$4x + 3y + 4 = 0$ রেখার ঢাল কত?$j$ and x.source_note = 'engine:HM1.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$by = −ax − c → y = −(a/b)x − c/b।
ঢাল = −4/3 = $-\frac{4}{3}$।

অন্যগুলো কেন নয়:
- **ক:** উল্টো।
- **খ:** A common slip value — recheck each step.
- **গ:** ঢাল = −a/b।

> ax + by + c = 0 রেখার ঢাল −a/b, y-ছেদক −c/b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$2x + 1y - 3 = 0$ রেখার ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{1}{2}$"},{"key":"b","text":"3"},{"key":"c","text":"2"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:HM1.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 3) and not exists (select 1 from questions x where x.body = $j$$2x + 1y - 3 = 0$ রেখার ঢাল কত?$j$ and x.source_note = 'engine:HM1.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$by = −ax − c → y = −(a/b)x − c/b।
ঢাল = −2/1 = −2।

অন্যগুলো কেন নয়:
- **ক:** উল্টো।
- **খ:** এটা y-ছেদক।
- **গ:** ঢাল = −a/b।

> ax + by + c = 0 রেখার ঢাল −a/b, y-ছেদক −c/b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$1x + 3y + 2 = 0$ রেখার ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{2}{3}$"},{"key":"b","text":"$-\\frac{1}{3}$"},{"key":"c","text":"−3"},{"key":"d","text":"$\\frac{1}{3}$"}]$j$::jsonb, 'engine:HM1.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 3) and not exists (select 1 from questions x where x.body = $j$$1x + 3y + 2 = 0$ রেখার ঢাল কত?$j$ and x.source_note = 'engine:HM1.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$by = −ax − c → y = −(a/b)x − c/b।
ঢাল = −1/3 = $-\frac{1}{3}$।

অন্যগুলো কেন নয়:
- **ক:** এটা y-ছেদক।
- **গ:** উল্টো।
- **ঘ:** ঢাল = −a/b।

> ax + by + c = 0 রেখার ঢাল −a/b, y-ছেদক −c/b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$1x + 2y - 4 = 0$ রেখার ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{1}{2}$"},{"key":"b","text":"−2"},{"key":"c","text":"2"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb, 'engine:HM1.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 3) and not exists (select 1 from questions x where x.body = $j$$1x + 2y - 4 = 0$ রেখার ঢাল কত?$j$ and x.source_note = 'engine:HM1.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$by = −ax − c → y = −(a/b)x − c/b।
ঢাল = −1/2 = $-\frac{1}{2}$।

অন্যগুলো কেন নয়:
- **খ:** উল্টো।
- **গ:** এটা y-ছেদক।
- **ঘ:** ঢাল = −a/b।

> ax + by + c = 0 রেখার ঢাল −a/b, y-ছেদক −c/b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$4x + 5y - 2 = 0$ রেখার ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{2}{5}$"},{"key":"b","text":"$-\\frac{4}{5}$"},{"key":"c","text":"$-\\frac{5}{4}$"},{"key":"d","text":"$\\frac{4}{5}$"}]$j$::jsonb, 'engine:HM1.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 3) and not exists (select 1 from questions x where x.body = $j$$4x + 5y - 2 = 0$ রেখার ঢাল কত?$j$ and x.source_note = 'engine:HM1.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$by = −ax − c → y = −(a/b)x − c/b।
ঢাল = −4/5 = $-\frac{4}{5}$।

অন্যগুলো কেন নয়:
- **ক:** এটা y-ছেদক।
- **গ:** উল্টো।
- **ঘ:** ঢাল = −a/b।

> ax + by + c = 0 রেখার ঢাল −a/b, y-ছেদক −c/b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$3x + 5y + 1 = 0$ রেখার ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{1}{5}$"},{"key":"b","text":"$-\\frac{3}{5}$"},{"key":"c","text":"$-\\frac{5}{3}$"},{"key":"d","text":"$\\frac{3}{5}$"}]$j$::jsonb, 'engine:HM1.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 3) and not exists (select 1 from questions x where x.body = $j$$3x + 5y + 1 = 0$ রেখার ঢাল কত?$j$ and x.source_note = 'engine:HM1.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$by = −ax − c → y = −(a/b)x − c/b।
ঢাল = −3/5 = $-\frac{3}{5}$।

অন্যগুলো কেন নয়:
- **ক:** এটা y-ছেদক।
- **গ:** উল্টো।
- **ঘ:** ঢাল = −a/b।

> ax + by + c = 0 রেখার ঢাল −a/b, y-ছেদক −c/b।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.3.3.t003', pg_temp.tid('hmath1', 3, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.3.3.t003","topic":3,"level":2,"vars":{"a":{"set":[2,3,4,5,6]},"b":{"set":[2,3,4,5,6]}},"variants":[{"stems":["x-অক্ষ ও y-অক্ষ থেকে যথাক্রমে {a} ও {b} একক ছেদক কাটে এমন রেখা ও অক্ষদ্বয় দ্বারা গঠিত ত্রিভুজের ক্ষেত্রফল কত?"],"answer":"a*b/2","format":"frac","positive":true,"distractors":[{"expr":"a*b","why":"½ গুণ।"},{"expr":"(a+b)/2","why":"গুণফল।"},{"expr":"a*b/4","why":"½।"}],"solution":["রেখা: x/{a} + y/{b} = 1।","ক্ষেত্রফল = ½ × {a} × {b} = {=a*b/2|frac}।"]}],"concept":["ছেদক আকার: x/a + y/b = 1।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x-অক্ষ ও y-অক্ষ থেকে যথাক্রমে 4 ও 2 একক ছেদক কাটে এমন রেখা ও অক্ষদ্বয় দ্বারা গঠিত ত্রিভুজের ক্ষেত্রফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"3"},{"key":"c","text":"2"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HM1.3.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 3) and not exists (select 1 from questions x where x.body = $j$x-অক্ষ ও y-অক্ষ থেকে যথাক্রমে 4 ও 2 একক ছেদক কাটে এমন রেখা ও অক্ষদ্বয় দ্বারা গঠিত ত্রিভুজের ক্ষেত্রফল কত?$j$ and x.source_note = 'engine:HM1.3.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$রেখা: x/4 + y/2 = 1।
ক্ষেত্রফল = ½ × 4 × 2 = 4।

অন্যগুলো কেন নয়:
- **খ:** গুণফল।
- **গ:** ½।
- **ঘ:** ½ গুণ।

> ছেদক আকার: x/a + y/b = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x-অক্ষ ও y-অক্ষ থেকে যথাক্রমে 2 ও 6 একক ছেদক কাটে এমন রেখা ও অক্ষদ্বয় দ্বারা গঠিত ত্রিভুজের ক্ষেত্রফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"3"},{"key":"c","text":"6"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:HM1.3.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 3) and not exists (select 1 from questions x where x.body = $j$x-অক্ষ ও y-অক্ষ থেকে যথাক্রমে 2 ও 6 একক ছেদক কাটে এমন রেখা ও অক্ষদ্বয় দ্বারা গঠিত ত্রিভুজের ক্ষেত্রফল কত?$j$ and x.source_note = 'engine:HM1.3.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$রেখা: x/2 + y/6 = 1।
ক্ষেত্রফল = ½ × 2 × 6 = 6।

অন্যগুলো কেন নয়:
- **ক:** গুণফল।
- **খ:** ½।
- **ঘ:** ½ গুণ।

> ছেদক আকার: x/a + y/b = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x-অক্ষ ও y-অক্ষ থেকে যথাক্রমে 2 ও 5 একক ছেদক কাটে এমন রেখা ও অক্ষদ্বয় দ্বারা গঠিত ত্রিভুজের ক্ষেত্রফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{7}{2}$"},{"key":"b","text":"5"},{"key":"c","text":"$\\frac{5}{2}$"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:HM1.3.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 3) and not exists (select 1 from questions x where x.body = $j$x-অক্ষ ও y-অক্ষ থেকে যথাক্রমে 2 ও 5 একক ছেদক কাটে এমন রেখা ও অক্ষদ্বয় দ্বারা গঠিত ত্রিভুজের ক্ষেত্রফল কত?$j$ and x.source_note = 'engine:HM1.3.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$রেখা: x/2 + y/5 = 1।
ক্ষেত্রফল = ½ × 2 × 5 = 5।

অন্যগুলো কেন নয়:
- **ক:** গুণফল।
- **গ:** ½।
- **ঘ:** ½ গুণ।

> ছেদক আকার: x/a + y/b = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x-অক্ষ ও y-অক্ষ থেকে যথাক্রমে 6 ও 2 একক ছেদক কাটে এমন রেখা ও অক্ষদ্বয় দ্বারা গঠিত ত্রিভুজের ক্ষেত্রফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"4"},{"key":"c","text":"12"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM1.3.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 3) and not exists (select 1 from questions x where x.body = $j$x-অক্ষ ও y-অক্ষ থেকে যথাক্রমে 6 ও 2 একক ছেদক কাটে এমন রেখা ও অক্ষদ্বয় দ্বারা গঠিত ত্রিভুজের ক্ষেত্রফল কত?$j$ and x.source_note = 'engine:HM1.3.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$রেখা: x/6 + y/2 = 1।
ক্ষেত্রফল = ½ × 6 × 2 = 6।

অন্যগুলো কেন নয়:
- **খ:** গুণফল।
- **গ:** ½ গুণ।
- **ঘ:** ½।

> ছেদক আকার: x/a + y/b = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x-অক্ষ ও y-অক্ষ থেকে যথাক্রমে 2 ও 2 একক ছেদক কাটে এমন রেখা ও অক্ষদ্বয় দ্বারা গঠিত ত্রিভুজের ক্ষেত্রফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"3"},{"key":"c","text":"2"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM1.3.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 3) and not exists (select 1 from questions x where x.body = $j$x-অক্ষ ও y-অক্ষ থেকে যথাক্রমে 2 ও 2 একক ছেদক কাটে এমন রেখা ও অক্ষদ্বয় দ্বারা গঠিত ত্রিভুজের ক্ষেত্রফল কত?$j$ and x.source_note = 'engine:HM1.3.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$রেখা: x/2 + y/2 = 1।
ক্ষেত্রফল = ½ × 2 × 2 = 2।

অন্যগুলো কেন নয়:
- **ক:** ½।
- **খ:** A common slip value — recheck each step.
- **ঘ:** ½ গুণ।

> ছেদক আকার: x/a + y/b = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x-অক্ষ ও y-অক্ষ থেকে যথাক্রমে 5 ও 3 একক ছেদক কাটে এমন রেখা ও অক্ষদ্বয় দ্বারা গঠিত ত্রিভুজের ক্ষেত্রফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{15}{2}$"},{"key":"b","text":"15"},{"key":"c","text":"4"},{"key":"d","text":"$\\frac{15}{4}$"}]$j$::jsonb, 'engine:HM1.3.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 3) and not exists (select 1 from questions x where x.body = $j$x-অক্ষ ও y-অক্ষ থেকে যথাক্রমে 5 ও 3 একক ছেদক কাটে এমন রেখা ও অক্ষদ্বয় দ্বারা গঠিত ত্রিভুজের ক্ষেত্রফল কত?$j$ and x.source_note = 'engine:HM1.3.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$রেখা: x/5 + y/3 = 1।
ক্ষেত্রফল = ½ × 5 × 3 = $\frac{15}{2}$।

অন্যগুলো কেন নয়:
- **খ:** ½ গুণ।
- **গ:** গুণফল।
- **ঘ:** ½।

> ছেদক আকার: x/a + y/b = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x-অক্ষ ও y-অক্ষ থেকে যথাক্রমে 6 ও 3 একক ছেদক কাটে এমন রেখা ও অক্ষদ্বয় দ্বারা গঠিত ত্রিভুজের ক্ষেত্রফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9"},{"key":"b","text":"$\\frac{9}{2}$"},{"key":"c","text":"18"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:HM1.3.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 3) and not exists (select 1 from questions x where x.body = $j$x-অক্ষ ও y-অক্ষ থেকে যথাক্রমে 6 ও 3 একক ছেদক কাটে এমন রেখা ও অক্ষদ্বয় দ্বারা গঠিত ত্রিভুজের ক্ষেত্রফল কত?$j$ and x.source_note = 'engine:HM1.3.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$রেখা: x/6 + y/3 = 1।
ক্ষেত্রফল = ½ × 6 × 3 = 9।

অন্যগুলো কেন নয়:
- **খ:** গুণফল।
- **গ:** ½ গুণ।
- **ঘ:** A common slip value — recheck each step.

> ছেদক আকার: x/a + y/b = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x-অক্ষ ও y-অক্ষ থেকে যথাক্রমে 4 ও 2 একক ছেদক কাটে এমন রেখা ও অক্ষদ্বয় দ্বারা গঠিত ত্রিভুজের ক্ষেত্রফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"2"},{"key":"c","text":"3"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HM1.3.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 3) and not exists (select 1 from questions x where x.body = $j$x-অক্ষ ও y-অক্ষ থেকে যথাক্রমে 4 ও 2 একক ছেদক কাটে এমন রেখা ও অক্ষদ্বয় দ্বারা গঠিত ত্রিভুজের ক্ষেত্রফল কত?$j$ and x.source_note = 'engine:HM1.3.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$রেখা: x/4 + y/2 = 1।
ক্ষেত্রফল = ½ × 4 × 2 = 4।

অন্যগুলো কেন নয়:
- **খ:** ½।
- **গ:** গুণফল।
- **ঘ:** ½ গুণ।

> ছেদক আকার: x/a + y/b = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x-অক্ষ ও y-অক্ষ থেকে যথাক্রমে 3 ও 4 একক ছেদক কাটে এমন রেখা ও অক্ষদ্বয় দ্বারা গঠিত ত্রিভুজের ক্ষেত্রফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"12"},{"key":"c","text":"6"},{"key":"d","text":"$\\frac{7}{2}$"}]$j$::jsonb, 'engine:HM1.3.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 3) and not exists (select 1 from questions x where x.body = $j$x-অক্ষ ও y-অক্ষ থেকে যথাক্রমে 3 ও 4 একক ছেদক কাটে এমন রেখা ও অক্ষদ্বয় দ্বারা গঠিত ত্রিভুজের ক্ষেত্রফল কত?$j$ and x.source_note = 'engine:HM1.3.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$রেখা: x/3 + y/4 = 1।
ক্ষেত্রফল = ½ × 3 × 4 = 6।

অন্যগুলো কেন নয়:
- **ক:** ½।
- **খ:** ½ গুণ।
- **ঘ:** গুণফল।

> ছেদক আকার: x/a + y/b = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x-অক্ষ ও y-অক্ষ থেকে যথাক্রমে 6 ও 6 একক ছেদক কাটে এমন রেখা ও অক্ষদ্বয় দ্বারা গঠিত ত্রিভুজের ক্ষেত্রফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"9"},{"key":"c","text":"36"},{"key":"d","text":"18"}]$j$::jsonb, 'engine:HM1.3.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 3) and not exists (select 1 from questions x where x.body = $j$x-অক্ষ ও y-অক্ষ থেকে যথাক্রমে 6 ও 6 একক ছেদক কাটে এমন রেখা ও অক্ষদ্বয় দ্বারা গঠিত ত্রিভুজের ক্ষেত্রফল কত?$j$ and x.source_note = 'engine:HM1.3.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$রেখা: x/6 + y/6 = 1।
ক্ষেত্রফল = ½ × 6 × 6 = 18।

অন্যগুলো কেন নয়:
- **ক:** গুণফল।
- **খ:** ½।
- **গ:** ½ গুণ।

> ছেদক আকার: x/a + y/b = 1।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.3.4.t001', pg_temp.tid('hmath1', 3, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.3.4.t001","topic":4,"level":2,"vars":{"a":{"set":[1,2,3]},"b":{"set":[1,2,3,4]},"k":{"set":[2,3,4,6]}},"variants":[{"stems":["${a}x + {b}y = 5$ ও $kx - 2y = 1$ রেখাদ্বয় পরস্পর লম্ব হলে k এর মান কত? (এখানে k অজ্ঞাত)"],"answer":"2*b/a","format":"frac","positive":true,"distractors":[{"expr":"-2*b/a","why":"m₁m₂ = −1।"},{"expr":"a/(2*b)","why":"উল্টো।"},{"expr":"-a*2/b","why":"আবার হিসাব করো।"}],"solution":["m₁ = −{a}/{b}, m₂ = k/2।","m₁m₂ = −1 → k = 2×{b}/{a} = {=2*b/a|frac}।"]}],"concept":["লম্ব রেখার ঢালের গুণফল −1; সমান্তরাল হলে ঢাল সমান।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$1x + 4y = 5$ ও $kx - 2y = 1$ রেখাদ্বয় পরস্পর লম্ব হলে k এর মান কত? (এখানে k অজ্ঞাত)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{8}$"},{"key":"b","text":"8"},{"key":"c","text":"16"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM1.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$$1x + 4y = 5$ ও $kx - 2y = 1$ রেখাদ্বয় পরস্পর লম্ব হলে k এর মান কত? (এখানে k অজ্ঞাত)$j$ and x.source_note = 'engine:HM1.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$m₁ = −1/4, m₂ = k/2।
m₁m₂ = −1 → k = 2×4/1 = 8।

অন্যগুলো কেন নয়:
- **ক:** উল্টো।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> লম্ব রেখার ঢালের গুণফল −1; সমান্তরাল হলে ঢাল সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$1x + 2y = 5$ ও $kx - 2y = 1$ রেখাদ্বয় পরস্পর লম্ব হলে k এর মান কত? (এখানে k অজ্ঞাত)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"$\\frac{1}{4}$"},{"key":"c","text":"4"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HM1.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$$1x + 2y = 5$ ও $kx - 2y = 1$ রেখাদ্বয় পরস্পর লম্ব হলে k এর মান কত? (এখানে k অজ্ঞাত)$j$ and x.source_note = 'engine:HM1.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$m₁ = −1/2, m₂ = k/2।
m₁m₂ = −1 → k = 2×2/1 = 4।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** উল্টো।
- **ঘ:** A common slip value — recheck each step.

> লম্ব রেখার ঢালের গুণফল −1; সমান্তরাল হলে ঢাল সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$3x + 1y = 5$ ও $kx - 2y = 1$ রেখাদ্বয় পরস্পর লম্ব হলে k এর মান কত? (এখানে k অজ্ঞাত)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{3}{2}$"},{"key":"b","text":"$\\frac{2}{3}$"},{"key":"c","text":"$\\frac{4}{3}$"},{"key":"d","text":"$\\frac{1}{3}$"}]$j$::jsonb, 'engine:HM1.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$$3x + 1y = 5$ ও $kx - 2y = 1$ রেখাদ্বয় পরস্পর লম্ব হলে k এর মান কত? (এখানে k অজ্ঞাত)$j$ and x.source_note = 'engine:HM1.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$m₁ = −3/1, m₂ = k/2।
m₁m₂ = −1 → k = 2×1/3 = $\frac{2}{3}$।

অন্যগুলো কেন নয়:
- **ক:** উল্টো।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> লম্ব রেখার ঢালের গুণফল −1; সমান্তরাল হলে ঢাল সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$2x + 4y = 5$ ও $kx - 2y = 1$ রেখাদ্বয় পরস্পর লম্ব হলে k এর মান কত? (এখানে k অজ্ঞাত)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{4}$"},{"key":"b","text":"8"},{"key":"c","text":"4"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM1.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$$2x + 4y = 5$ ও $kx - 2y = 1$ রেখাদ্বয় পরস্পর লম্ব হলে k এর মান কত? (এখানে k অজ্ঞাত)$j$ and x.source_note = 'engine:HM1.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$m₁ = −2/4, m₂ = k/2।
m₁m₂ = −1 → k = 2×4/2 = 4।

অন্যগুলো কেন নয়:
- **ক:** উল্টো।
- **খ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> লম্ব রেখার ঢালের গুণফল −1; সমান্তরাল হলে ঢাল সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$2x + 2y = 5$ ও $kx - 2y = 1$ রেখাদ্বয় পরস্পর লম্ব হলে k এর মান কত? (এখানে k অজ্ঞাত)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"4"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM1.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$$2x + 2y = 5$ ও $kx - 2y = 1$ রেখাদ্বয় পরস্পর লম্ব হলে k এর মান কত? (এখানে k অজ্ঞাত)$j$ and x.source_note = 'engine:HM1.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$m₁ = −2/2, m₂ = k/2।
m₁m₂ = −1 → k = 2×2/2 = 2।

অন্যগুলো কেন নয়:
- **খ:** উল্টো।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> লম্ব রেখার ঢালের গুণফল −1; সমান্তরাল হলে ঢাল সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$2x + 4y = 5$ ও $kx - 2y = 1$ রেখাদ্বয় পরস্পর লম্ব হলে k এর মান কত? (এখানে k অজ্ঞাত)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{4}$"},{"key":"b","text":"2"},{"key":"c","text":"8"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM1.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$$2x + 4y = 5$ ও $kx - 2y = 1$ রেখাদ্বয় পরস্পর লম্ব হলে k এর মান কত? (এখানে k অজ্ঞাত)$j$ and x.source_note = 'engine:HM1.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$m₁ = −2/4, m₂ = k/2।
m₁m₂ = −1 → k = 2×4/2 = 4।

অন্যগুলো কেন নয়:
- **ক:** উল্টো।
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> লম্ব রেখার ঢালের গুণফল −1; সমান্তরাল হলে ঢাল সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$2x + 2y = 5$ ও $kx - 2y = 1$ রেখাদ্বয় পরস্পর লম্ব হলে k এর মান কত? (এখানে k অজ্ঞাত)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{2}$"},{"key":"b","text":"4"},{"key":"c","text":"1"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM1.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$$2x + 2y = 5$ ও $kx - 2y = 1$ রেখাদ্বয় পরস্পর লম্ব হলে k এর মান কত? (এখানে k অজ্ঞাত)$j$ and x.source_note = 'engine:HM1.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$m₁ = −2/2, m₂ = k/2।
m₁m₂ = −1 → k = 2×2/2 = 2।

অন্যগুলো কেন নয়:
- **ক:** উল্টো।
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> লম্ব রেখার ঢালের গুণফল −1; সমান্তরাল হলে ঢাল সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$3x + 2y = 5$ ও $kx - 2y = 1$ রেখাদ্বয় পরস্পর লম্ব হলে k এর মান কত? (এখানে k অজ্ঞাত)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{8}{3}$"},{"key":"b","text":"$\\frac{2}{3}$"},{"key":"c","text":"$\\frac{4}{3}$"},{"key":"d","text":"$\\frac{3}{4}$"}]$j$::jsonb, 'engine:HM1.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$$3x + 2y = 5$ ও $kx - 2y = 1$ রেখাদ্বয় পরস্পর লম্ব হলে k এর মান কত? (এখানে k অজ্ঞাত)$j$ and x.source_note = 'engine:HM1.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$m₁ = −3/2, m₂ = k/2।
m₁m₂ = −1 → k = 2×2/3 = $\frac{4}{3}$।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **ঘ:** উল্টো।

> লম্ব রেখার ঢালের গুণফল −1; সমান্তরাল হলে ঢাল সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$1x + 1y = 5$ ও $kx - 2y = 1$ রেখাদ্বয় পরস্পর লম্ব হলে k এর মান কত? (এখানে k অজ্ঞাত)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"1"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM1.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$$1x + 1y = 5$ ও $kx - 2y = 1$ রেখাদ্বয় পরস্পর লম্ব হলে k এর মান কত? (এখানে k অজ্ঞাত)$j$ and x.source_note = 'engine:HM1.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$m₁ = −1/1, m₂ = k/2।
m₁m₂ = −1 → k = 2×1/1 = 2।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **গ:** উল্টো।

> লম্ব রেখার ঢালের গুণফল −1; সমান্তরাল হলে ঢাল সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$3x + 1y = 5$ ও $kx - 2y = 1$ রেখাদ্বয় পরস্পর লম্ব হলে k এর মান কত? (এখানে k অজ্ঞাত)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{3}{2}$"},{"key":"b","text":"$\\frac{4}{3}$"},{"key":"c","text":"$\\frac{1}{3}$"},{"key":"d","text":"$\\frac{2}{3}$"}]$j$::jsonb, 'engine:HM1.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$$3x + 1y = 5$ ও $kx - 2y = 1$ রেখাদ্বয় পরস্পর লম্ব হলে k এর মান কত? (এখানে k অজ্ঞাত)$j$ and x.source_note = 'engine:HM1.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$m₁ = −3/1, m₂ = k/2।
m₁m₂ = −1 → k = 2×1/3 = $\frac{2}{3}$।

অন্যগুলো কেন নয়:
- **ক:** উল্টো।
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> লম্ব রেখার ঢালের গুণফল −1; সমান্তরাল হলে ঢাল সমান।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.3.4.t002', pg_temp.tid('hmath1', 3, 4), 'template', 3, 'board', 'bn', $j${"kind":"template","id":"HM1.3.4.t002","topic":4,"level":3,"vars":{"m1":{"set":[1,2,3]},"m2":{"set":[-1,-2,3,0]}},"variants":[{"stems":["দুটি রেখার ঢাল {m1} ও {m2}। এদের অন্তর্ভুক্ত সূক্ষ্মকোণের ট্যানজেন্ট কত?"],"answer":"abs((m1-m2)/(1+m1*m2))","format":"frac","positive":true,"distractors":[{"expr":"abs((m1+m2)/(1-m1*m2))","why":"tan θ = |(m₁ − m₂)/(1 + m₁m₂)|।"},{"expr":"abs(m1-m2)","why":"হর বাদ পড়েছে।"},{"expr":"abs((m1-m2)/(1-m1*m2))","why":"হরে যোগ।"}],"solution":["tan θ = |(m₁ − m₂)/(1 + m₁m₂)|।","= |({m1} − ({m2}))/(1 + ({m1})({m2}))| = {=abs((m1-m2)/(1+m1*m2))|frac}।"]}],"concept":["1 + m₁m₂ = 0 হলে রেখাদ্বয় লম্ব।"],"constraints":["1+m1*m2 != 0","m1 != m2"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি রেখার ঢাল 3 ও −2। এদের অন্তর্ভুক্ত সূক্ষ্মকোণের ট্যানজেন্ট কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"5"},{"key":"b","text":"$\\frac{5}{7}$"},{"key":"c","text":"1"},{"key":"d","text":"$\\frac{1}{7}$"}]$j$::jsonb, 'engine:HM1.3.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$দুটি রেখার ঢাল 3 ও −2। এদের অন্তর্ভুক্ত সূক্ষ্মকোণের ট্যানজেন্ট কত?$j$ and x.source_note = 'engine:HM1.3.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$tan θ = |(m₁ − m₂)/(1 + m₁m₂)|।
= |(3 − (−2))/(1 + (3)(−2))| = 1।

অন্যগুলো কেন নয়:
- **ক:** হর বাদ পড়েছে।
- **খ:** হরে যোগ।
- **ঘ:** tan θ = |(m₁ − m₂)/(1 + m₁m₂)|।

> 1 + m₁m₂ = 0 হলে রেখাদ্বয় লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি রেখার ঢাল 3 ও −1। এদের অন্তর্ভুক্ত সূক্ষ্মকোণের ট্যানজেন্ট কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"4"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"1"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM1.3.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$দুটি রেখার ঢাল 3 ও −1। এদের অন্তর্ভুক্ত সূক্ষ্মকোণের ট্যানজেন্ট কত?$j$ and x.source_note = 'engine:HM1.3.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$tan θ = |(m₁ − m₂)/(1 + m₁m₂)|।
= |(3 − (−1))/(1 + (3)(−1))| = 2।

অন্যগুলো কেন নয়:
- **ক:** হর বাদ পড়েছে।
- **খ:** tan θ = |(m₁ − m₂)/(1 + m₁m₂)|।
- **গ:** হরে যোগ।

> 1 + m₁m₂ = 0 হলে রেখাদ্বয় লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি রেখার ঢাল 3 ও −2। এদের অন্তর্ভুক্ত সূক্ষ্মকোণের ট্যানজেন্ট কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$\\frac{1}{7}$"},{"key":"b","text":"5"},{"key":"c","text":"$\\frac{5}{7}$"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM1.3.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$দুটি রেখার ঢাল 3 ও −2। এদের অন্তর্ভুক্ত সূক্ষ্মকোণের ট্যানজেন্ট কত?$j$ and x.source_note = 'engine:HM1.3.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$tan θ = |(m₁ − m₂)/(1 + m₁m₂)|।
= |(3 − (−2))/(1 + (3)(−2))| = 1।

অন্যগুলো কেন নয়:
- **ক:** tan θ = |(m₁ − m₂)/(1 + m₁m₂)|।
- **খ:** হর বাদ পড়েছে।
- **গ:** হরে যোগ।

> 1 + m₁m₂ = 0 হলে রেখাদ্বয় লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি রেখার ঢাল 1 ও 0। এদের অন্তর্ভুক্ত সূক্ষ্মকোণের ট্যানজেন্ট কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"1"},{"key":"b","text":"2"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:HM1.3.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$দুটি রেখার ঢাল 1 ও 0। এদের অন্তর্ভুক্ত সূক্ষ্মকোণের ট্যানজেন্ট কত?$j$ and x.source_note = 'engine:HM1.3.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$tan θ = |(m₁ − m₂)/(1 + m₁m₂)|।
= |(1 − (0))/(1 + (1)(0))| = 1।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> 1 + m₁m₂ = 0 হলে রেখাদ্বয় লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি রেখার ঢাল 2 ও −2। এদের অন্তর্ভুক্ত সূক্ষ্মকোণের ট্যানজেন্ট কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"4"},{"key":"b","text":"$\\frac{4}{3}$"},{"key":"c","text":"$\\frac{4}{5}$"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:HM1.3.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$দুটি রেখার ঢাল 2 ও −2। এদের অন্তর্ভুক্ত সূক্ষ্মকোণের ট্যানজেন্ট কত?$j$ and x.source_note = 'engine:HM1.3.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$tan θ = |(m₁ − m₂)/(1 + m₁m₂)|।
= |(2 − (−2))/(1 + (2)(−2))| = $\frac{4}{3}$।

অন্যগুলো কেন নয়:
- **ক:** হর বাদ পড়েছে।
- **গ:** হরে যোগ।
- **ঘ:** tan θ = |(m₁ − m₂)/(1 + m₁m₂)|।

> 1 + m₁m₂ = 0 হলে রেখাদ্বয় লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি রেখার ঢাল 3 ও −1। এদের অন্তর্ভুক্ত সূক্ষ্মকোণের ট্যানজেন্ট কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$\\frac{1}{2}$"},{"key":"b","text":"4"},{"key":"c","text":"1"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM1.3.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$দুটি রেখার ঢাল 3 ও −1। এদের অন্তর্ভুক্ত সূক্ষ্মকোণের ট্যানজেন্ট কত?$j$ and x.source_note = 'engine:HM1.3.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$tan θ = |(m₁ − m₂)/(1 + m₁m₂)|।
= |(3 − (−1))/(1 + (3)(−1))| = 2।

অন্যগুলো কেন নয়:
- **ক:** tan θ = |(m₁ − m₂)/(1 + m₁m₂)|।
- **খ:** হর বাদ পড়েছে।
- **গ:** হরে যোগ।

> 1 + m₁m₂ = 0 হলে রেখাদ্বয় লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি রেখার ঢাল 2 ও −1। এদের অন্তর্ভুক্ত সূক্ষ্মকোণের ট্যানজেন্ট কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"6"},{"key":"b","text":"1"},{"key":"c","text":"$\\frac{1}{3}$"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM1.3.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$দুটি রেখার ঢাল 2 ও −1। এদের অন্তর্ভুক্ত সূক্ষ্মকোণের ট্যানজেন্ট কত?$j$ and x.source_note = 'engine:HM1.3.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$tan θ = |(m₁ − m₂)/(1 + m₁m₂)|।
= |(2 − (−1))/(1 + (2)(−1))| = 3।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** হরে যোগ।
- **গ:** tan θ = |(m₁ − m₂)/(1 + m₁m₂)|।

> 1 + m₁m₂ = 0 হলে রেখাদ্বয় লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি রেখার ঢাল 2 ও 0। এদের অন্তর্ভুক্ত সূক্ষ্মকোণের ট্যানজেন্ট কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"2"},{"key":"b","text":"3"},{"key":"c","text":"4"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM1.3.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$দুটি রেখার ঢাল 2 ও 0। এদের অন্তর্ভুক্ত সূক্ষ্মকোণের ট্যানজেন্ট কত?$j$ and x.source_note = 'engine:HM1.3.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$tan θ = |(m₁ − m₂)/(1 + m₁m₂)|।
= |(2 − (0))/(1 + (2)(0))| = 2।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> 1 + m₁m₂ = 0 হলে রেখাদ্বয় লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি রেখার ঢাল 2 ও −1। এদের অন্তর্ভুক্ত সূক্ষ্মকোণের ট্যানজেন্ট কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"1"},{"key":"b","text":"$\\frac{1}{3}$"},{"key":"c","text":"6"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM1.3.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$দুটি রেখার ঢাল 2 ও −1। এদের অন্তর্ভুক্ত সূক্ষ্মকোণের ট্যানজেন্ট কত?$j$ and x.source_note = 'engine:HM1.3.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$tan θ = |(m₁ − m₂)/(1 + m₁m₂)|।
= |(2 − (−1))/(1 + (2)(−1))| = 3।

অন্যগুলো কেন নয়:
- **ক:** হরে যোগ।
- **খ:** tan θ = |(m₁ − m₂)/(1 + m₁m₂)|।
- **গ:** A common slip value — recheck each step.

> 1 + m₁m₂ = 0 হলে রেখাদ্বয় লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি রেখার ঢাল 2 ও 0। এদের অন্তর্ভুক্ত সূক্ষ্মকোণের ট্যানজেন্ট কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"3"},{"key":"b","text":"2"},{"key":"c","text":"1"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM1.3.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$দুটি রেখার ঢাল 2 ও 0। এদের অন্তর্ভুক্ত সূক্ষ্মকোণের ট্যানজেন্ট কত?$j$ and x.source_note = 'engine:HM1.3.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$tan θ = |(m₁ − m₂)/(1 + m₁m₂)|।
= |(2 − (0))/(1 + (2)(0))| = 2।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> 1 + m₁m₂ = 0 হলে রেখাদ্বয় লম্ব।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.3.5.t001', pg_temp.tid('hmath1', 3, 5), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.3.5.t001","topic":5,"level":2,"vars":{"a":{"set":[3,4,5,12]},"p":{"set":[-4,-3,-2,-1,1,2,3,4,5]},"q":{"set":[-4,-3,-2,-1,1,2,3,4,5]},"c":{"set":[-4,-3,-2,-1,1,2,3,4,5]}},"variants":[{"stems":["(${p}$, ${q}$) বিন্দু থেকে $3x + 4y {signed(c)} = 0$ রেখার লম্ব দূরত্ব কত?"],"answer":"abs(3*p+4*q+c)/5","format":"frac","positive":true,"distractors":[{"expr":"abs(3*p+4*q+c)","why":"√(a² + b²) = 5 দিয়ে ভাগ।"},{"expr":"abs(3*p+4*q)/5","why":"c যোগ করো।"},{"expr":"abs(3*p+4*q+c)/7","why":"√(9 + 16) = 5।"}],"solution":["d = |ax₁ + by₁ + c|/√(a² + b²)।","= |3×({p}) + 4×({q}) + ({c})|/5 = {=abs(3*p+4*q+c)/5|frac}।"]}],"concept":["দূরত্ব শূন্য হলে বিন্দুটি রেখার উপর।"],"constraints":["3*p+4*q+c != 0"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$($-3$, $-2$) বিন্দু থেকে $3x + 4y + 1 = 0$ রেখার লম্ব দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"$\\frac{17}{5}$"},{"key":"c","text":"$\\frac{16}{7}$"},{"key":"d","text":"$\\frac{16}{5}$"}]$j$::jsonb, 'engine:HM1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 5) and not exists (select 1 from questions x where x.body = $j$($-3$, $-2$) বিন্দু থেকে $3x + 4y + 1 = 0$ রেখার লম্ব দূরত্ব কত?$j$ and x.source_note = 'engine:HM1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$d = |ax₁ + by₁ + c|/√(a² + b²)।
= |3×(−3) + 4×(−2) + (1)|/5 = $\frac{16}{5}$।

অন্যগুলো কেন নয়:
- **ক:** √(a² + b²) = 5 দিয়ে ভাগ।
- **খ:** c যোগ করো।
- **গ:** √(9 + 16) = 5।

> দূরত্ব শূন্য হলে বিন্দুটি রেখার উপর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$($-1$, $-1$) বিন্দু থেকে $3x + 4y - 1 = 0$ রেখার লম্ব দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{8}{7}$"},{"key":"b","text":"8"},{"key":"c","text":"$\\frac{7}{5}$"},{"key":"d","text":"$\\frac{8}{5}$"}]$j$::jsonb, 'engine:HM1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 5) and not exists (select 1 from questions x where x.body = $j$($-1$, $-1$) বিন্দু থেকে $3x + 4y - 1 = 0$ রেখার লম্ব দূরত্ব কত?$j$ and x.source_note = 'engine:HM1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$d = |ax₁ + by₁ + c|/√(a² + b²)।
= |3×(−1) + 4×(−1) + (−1)|/5 = $\frac{8}{5}$।

অন্যগুলো কেন নয়:
- **ক:** √(9 + 16) = 5।
- **খ:** √(a² + b²) = 5 দিয়ে ভাগ।
- **গ:** c যোগ করো।

> দূরত্ব শূন্য হলে বিন্দুটি রেখার উপর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$($1$, $3$) বিন্দু থেকে $3x + 4y + 3 = 0$ রেখার লম্ব দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"18"},{"key":"b","text":"$\\frac{18}{5}$"},{"key":"c","text":"$\\frac{18}{7}$"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 5) and not exists (select 1 from questions x where x.body = $j$($1$, $3$) বিন্দু থেকে $3x + 4y + 3 = 0$ রেখার লম্ব দূরত্ব কত?$j$ and x.source_note = 'engine:HM1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$d = |ax₁ + by₁ + c|/√(a² + b²)।
= |3×(1) + 4×(3) + (3)|/5 = $\frac{18}{5}$।

অন্যগুলো কেন নয়:
- **ক:** √(a² + b²) = 5 দিয়ে ভাগ।
- **গ:** √(9 + 16) = 5।
- **ঘ:** c যোগ করো।

> দূরত্ব শূন্য হলে বিন্দুটি রেখার উপর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$($-1$, $-4$) বিন্দু থেকে $3x + 4y + 1 = 0$ রেখার লম্ব দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{18}{5}$"},{"key":"b","text":"18"},{"key":"c","text":"$\\frac{19}{5}$"},{"key":"d","text":"$\\frac{18}{7}$"}]$j$::jsonb, 'engine:HM1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 5) and not exists (select 1 from questions x where x.body = $j$($-1$, $-4$) বিন্দু থেকে $3x + 4y + 1 = 0$ রেখার লম্ব দূরত্ব কত?$j$ and x.source_note = 'engine:HM1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$d = |ax₁ + by₁ + c|/√(a² + b²)।
= |3×(−1) + 4×(−4) + (1)|/5 = $\frac{18}{5}$।

অন্যগুলো কেন নয়:
- **খ:** √(a² + b²) = 5 দিয়ে ভাগ।
- **গ:** c যোগ করো।
- **ঘ:** √(9 + 16) = 5।

> দূরত্ব শূন্য হলে বিন্দুটি রেখার উপর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$($3$, $-2$) বিন্দু থেকে $3x + 4y + 4 = 0$ রেখার লম্ব দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{5}{7}$"},{"key":"b","text":"5"},{"key":"c","text":"$\\frac{1}{5}$"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 5) and not exists (select 1 from questions x where x.body = $j$($3$, $-2$) বিন্দু থেকে $3x + 4y + 4 = 0$ রেখার লম্ব দূরত্ব কত?$j$ and x.source_note = 'engine:HM1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$d = |ax₁ + by₁ + c|/√(a² + b²)।
= |3×(3) + 4×(−2) + (4)|/5 = 1।

অন্যগুলো কেন নয়:
- **ক:** √(9 + 16) = 5।
- **খ:** √(a² + b²) = 5 দিয়ে ভাগ।
- **গ:** c যোগ করো।

> দূরত্ব শূন্য হলে বিন্দুটি রেখার উপর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$($-2$, $5$) বিন্দু থেকে $3x + 4y - 3 = 0$ রেখার লম্ব দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{11}{5}$"},{"key":"b","text":"$\\frac{11}{7}$"},{"key":"c","text":"11"},{"key":"d","text":"$\\frac{14}{5}$"}]$j$::jsonb, 'engine:HM1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 5) and not exists (select 1 from questions x where x.body = $j$($-2$, $5$) বিন্দু থেকে $3x + 4y - 3 = 0$ রেখার লম্ব দূরত্ব কত?$j$ and x.source_note = 'engine:HM1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$d = |ax₁ + by₁ + c|/√(a² + b²)।
= |3×(−2) + 4×(5) + (−3)|/5 = $\frac{11}{5}$।

অন্যগুলো কেন নয়:
- **খ:** √(9 + 16) = 5।
- **গ:** √(a² + b²) = 5 দিয়ে ভাগ।
- **ঘ:** c যোগ করো।

> দূরত্ব শূন্য হলে বিন্দুটি রেখার উপর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$($1$, $3$) বিন্দু থেকে $3x + 4y - 2 = 0$ রেখার লম্ব দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{13}{5}$"},{"key":"b","text":"13"},{"key":"c","text":"$\\frac{13}{7}$"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 5) and not exists (select 1 from questions x where x.body = $j$($1$, $3$) বিন্দু থেকে $3x + 4y - 2 = 0$ রেখার লম্ব দূরত্ব কত?$j$ and x.source_note = 'engine:HM1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$d = |ax₁ + by₁ + c|/√(a² + b²)।
= |3×(1) + 4×(3) + (−2)|/5 = $\frac{13}{5}$।

অন্যগুলো কেন নয়:
- **খ:** √(a² + b²) = 5 দিয়ে ভাগ।
- **গ:** √(9 + 16) = 5।
- **ঘ:** c যোগ করো।

> দূরত্ব শূন্য হলে বিন্দুটি রেখার উপর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$($-3$, $4$) বিন্দু থেকে $3x + 4y - 3 = 0$ রেখার লম্ব দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"$\\frac{4}{7}$"},{"key":"c","text":"$\\frac{4}{5}$"},{"key":"d","text":"$\\frac{7}{5}$"}]$j$::jsonb, 'engine:HM1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 5) and not exists (select 1 from questions x where x.body = $j$($-3$, $4$) বিন্দু থেকে $3x + 4y - 3 = 0$ রেখার লম্ব দূরত্ব কত?$j$ and x.source_note = 'engine:HM1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$d = |ax₁ + by₁ + c|/√(a² + b²)।
= |3×(−3) + 4×(4) + (−3)|/5 = $\frac{4}{5}$।

অন্যগুলো কেন নয়:
- **ক:** √(a² + b²) = 5 দিয়ে ভাগ।
- **খ:** √(9 + 16) = 5।
- **ঘ:** c যোগ করো।

> দূরত্ব শূন্য হলে বিন্দুটি রেখার উপর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$($2$, $-1$) বিন্দু থেকে $3x + 4y + 5 = 0$ রেখার লম্ব দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{2}{5}$"},{"key":"b","text":"7"},{"key":"c","text":"$\\frac{7}{5}$"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 5) and not exists (select 1 from questions x where x.body = $j$($2$, $-1$) বিন্দু থেকে $3x + 4y + 5 = 0$ রেখার লম্ব দূরত্ব কত?$j$ and x.source_note = 'engine:HM1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$d = |ax₁ + by₁ + c|/√(a² + b²)।
= |3×(2) + 4×(−1) + (5)|/5 = $\frac{7}{5}$।

অন্যগুলো কেন নয়:
- **ক:** c যোগ করো।
- **খ:** √(a² + b²) = 5 দিয়ে ভাগ।
- **ঘ:** √(9 + 16) = 5।

> দূরত্ব শূন্য হলে বিন্দুটি রেখার উপর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$($-4$, $1$) বিন্দু থেকে $3x + 4y - 4 = 0$ রেখার লম্ব দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12"},{"key":"b","text":"$\\frac{12}{7}$"},{"key":"c","text":"$\\frac{8}{5}$"},{"key":"d","text":"$\\frac{12}{5}$"}]$j$::jsonb, 'engine:HM1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 5) and not exists (select 1 from questions x where x.body = $j$($-4$, $1$) বিন্দু থেকে $3x + 4y - 4 = 0$ রেখার লম্ব দূরত্ব কত?$j$ and x.source_note = 'engine:HM1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$d = |ax₁ + by₁ + c|/√(a² + b²)।
= |3×(−4) + 4×(1) + (−4)|/5 = $\frac{12}{5}$।

অন্যগুলো কেন নয়:
- **ক:** √(a² + b²) = 5 দিয়ে ভাগ।
- **খ:** √(9 + 16) = 5।
- **গ:** c যোগ করো।

> দূরত্ব শূন্য হলে বিন্দুটি রেখার উপর।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.3.5.t002', pg_temp.tid('hmath1', 3, 5), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.3.5.t002","topic":5,"level":2,"vars":{"c1":{"set":[-5,-3,1,2]},"c2":{"set":[5,7,10,12]}},"variants":[{"stems":["$3x - 4y {signed(c1)} = 0$ ও $3x - 4y + {c2} = 0$ সমান্তরাল রেখাদ্বয়ের মধ্যবর্তী দূরত্ব কত?"],"answer":"abs(c2-c1)/5","format":"frac","positive":true,"distractors":[{"expr":"abs(c2+c1)/5","why":"পার্থক্য নাও।"},{"expr":"abs(c2-c1)","why":"5 দিয়ে ভাগ।"},{"expr":"abs(c2-c1)/7","why":"√(9 + 16) = 5।"}],"solution":["d = |c₁ − c₂|/√(a² + b²)।","= |{c2} − ({c1})|/5 = {=abs(c2-c1)/5|frac}।"]}],"concept":["সমান্তরাল রেখায় x ও y এর সহগ একই হতে হবে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$3x - 4y + 2 = 0$ ও $3x - 4y + 5 = 0$ সমান্তরাল রেখাদ্বয়ের মধ্যবর্তী দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{3}{7}$"},{"key":"b","text":"$\\frac{3}{5}$"},{"key":"c","text":"3"},{"key":"d","text":"$\\frac{7}{5}$"}]$j$::jsonb, 'engine:HM1.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 5) and not exists (select 1 from questions x where x.body = $j$$3x - 4y + 2 = 0$ ও $3x - 4y + 5 = 0$ সমান্তরাল রেখাদ্বয়ের মধ্যবর্তী দূরত্ব কত?$j$ and x.source_note = 'engine:HM1.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$d = |c₁ − c₂|/√(a² + b²)।
= |5 − (2)|/5 = $\frac{3}{5}$।

অন্যগুলো কেন নয়:
- **ক:** √(9 + 16) = 5।
- **গ:** 5 দিয়ে ভাগ।
- **ঘ:** পার্থক্য নাও।

> সমান্তরাল রেখায় x ও y এর সহগ একই হতে হবে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$3x - 4y - 5 = 0$ ও $3x - 4y + 10 = 0$ সমান্তরাল রেখাদ্বয়ের মধ্যবর্তী দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{15}{7}$"},{"key":"b","text":"15"},{"key":"c","text":"1"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM1.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 5) and not exists (select 1 from questions x where x.body = $j$$3x - 4y - 5 = 0$ ও $3x - 4y + 10 = 0$ সমান্তরাল রেখাদ্বয়ের মধ্যবর্তী দূরত্ব কত?$j$ and x.source_note = 'engine:HM1.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$d = |c₁ − c₂|/√(a² + b²)।
= |10 − (−5)|/5 = 3।

অন্যগুলো কেন নয়:
- **ক:** √(9 + 16) = 5।
- **খ:** 5 দিয়ে ভাগ।
- **গ:** পার্থক্য নাও।

> সমান্তরাল রেখায় x ও y এর সহগ একই হতে হবে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$3x - 4y + 2 = 0$ ও $3x - 4y + 7 = 0$ সমান্তরাল রেখাদ্বয়ের মধ্যবর্তী দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"$\\frac{9}{5}$"},{"key":"c","text":"$\\frac{5}{7}$"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM1.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 5) and not exists (select 1 from questions x where x.body = $j$$3x - 4y + 2 = 0$ ও $3x - 4y + 7 = 0$ সমান্তরাল রেখাদ্বয়ের মধ্যবর্তী দূরত্ব কত?$j$ and x.source_note = 'engine:HM1.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$d = |c₁ − c₂|/√(a² + b²)।
= |7 − (2)|/5 = 1।

অন্যগুলো কেন নয়:
- **ক:** 5 দিয়ে ভাগ।
- **খ:** পার্থক্য নাও।
- **গ:** √(9 + 16) = 5।

> সমান্তরাল রেখায় x ও y এর সহগ একই হতে হবে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$3x - 4y + 1 = 0$ ও $3x - 4y + 7 = 0$ সমান্তরাল রেখাদ্বয়ের মধ্যবর্তী দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{8}{5}$"},{"key":"b","text":"6"},{"key":"c","text":"$\\frac{6}{5}$"},{"key":"d","text":"$\\frac{6}{7}$"}]$j$::jsonb, 'engine:HM1.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 5) and not exists (select 1 from questions x where x.body = $j$$3x - 4y + 1 = 0$ ও $3x - 4y + 7 = 0$ সমান্তরাল রেখাদ্বয়ের মধ্যবর্তী দূরত্ব কত?$j$ and x.source_note = 'engine:HM1.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$d = |c₁ − c₂|/√(a² + b²)।
= |7 − (1)|/5 = $\frac{6}{5}$।

অন্যগুলো কেন নয়:
- **ক:** পার্থক্য নাও।
- **খ:** 5 দিয়ে ভাগ।
- **ঘ:** √(9 + 16) = 5।

> সমান্তরাল রেখায় x ও y এর সহগ একই হতে হবে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$3x - 4y + 2 = 0$ ও $3x - 4y + 5 = 0$ সমান্তরাল রেখাদ্বয়ের মধ্যবর্তী দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{3}{7}$"},{"key":"b","text":"$\\frac{3}{5}$"},{"key":"c","text":"$\\frac{7}{5}$"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM1.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 5) and not exists (select 1 from questions x where x.body = $j$$3x - 4y + 2 = 0$ ও $3x - 4y + 5 = 0$ সমান্তরাল রেখাদ্বয়ের মধ্যবর্তী দূরত্ব কত?$j$ and x.source_note = 'engine:HM1.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$d = |c₁ − c₂|/√(a² + b²)।
= |5 − (2)|/5 = $\frac{3}{5}$।

অন্যগুলো কেন নয়:
- **ক:** √(9 + 16) = 5।
- **গ:** পার্থক্য নাও।
- **ঘ:** 5 দিয়ে ভাগ।

> সমান্তরাল রেখায় x ও y এর সহগ একই হতে হবে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$3x - 4y - 3 = 0$ ও $3x - 4y + 10 = 0$ সমান্তরাল রেখাদ্বয়ের মধ্যবর্তী দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"13"},{"key":"b","text":"$\\frac{13}{5}$"},{"key":"c","text":"$\\frac{13}{7}$"},{"key":"d","text":"$\\frac{7}{5}$"}]$j$::jsonb, 'engine:HM1.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 5) and not exists (select 1 from questions x where x.body = $j$$3x - 4y - 3 = 0$ ও $3x - 4y + 10 = 0$ সমান্তরাল রেখাদ্বয়ের মধ্যবর্তী দূরত্ব কত?$j$ and x.source_note = 'engine:HM1.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$d = |c₁ − c₂|/√(a² + b²)।
= |10 − (−3)|/5 = $\frac{13}{5}$।

অন্যগুলো কেন নয়:
- **ক:** 5 দিয়ে ভাগ।
- **গ:** √(9 + 16) = 5।
- **ঘ:** পার্থক্য নাও।

> সমান্তরাল রেখায় x ও y এর সহগ একই হতে হবে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$3x - 4y + 2 = 0$ ও $3x - 4y + 5 = 0$ সমান্তরাল রেখাদ্বয়ের মধ্যবর্তী দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{7}{5}$"},{"key":"b","text":"$\\frac{3}{7}$"},{"key":"c","text":"$\\frac{3}{5}$"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM1.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 5) and not exists (select 1 from questions x where x.body = $j$$3x - 4y + 2 = 0$ ও $3x - 4y + 5 = 0$ সমান্তরাল রেখাদ্বয়ের মধ্যবর্তী দূরত্ব কত?$j$ and x.source_note = 'engine:HM1.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$d = |c₁ − c₂|/√(a² + b²)।
= |5 − (2)|/5 = $\frac{3}{5}$।

অন্যগুলো কেন নয়:
- **ক:** পার্থক্য নাও।
- **খ:** √(9 + 16) = 5।
- **ঘ:** 5 দিয়ে ভাগ।

> সমান্তরাল রেখায় x ও y এর সহগ একই হতে হবে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$3x - 4y + 2 = 0$ ও $3x - 4y + 12 = 0$ সমান্তরাল রেখাদ্বয়ের মধ্যবর্তী দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"$\\frac{10}{7}$"},{"key":"c","text":"$\\frac{14}{5}$"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM1.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 5) and not exists (select 1 from questions x where x.body = $j$$3x - 4y + 2 = 0$ ও $3x - 4y + 12 = 0$ সমান্তরাল রেখাদ্বয়ের মধ্যবর্তী দূরত্ব কত?$j$ and x.source_note = 'engine:HM1.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$d = |c₁ − c₂|/√(a² + b²)।
= |12 − (2)|/5 = 2।

অন্যগুলো কেন নয়:
- **ক:** 5 দিয়ে ভাগ।
- **খ:** √(9 + 16) = 5।
- **গ:** পার্থক্য নাও।

> সমান্তরাল রেখায় x ও y এর সহগ একই হতে হবে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$3x - 4y + 2 = 0$ ও $3x - 4y + 5 = 0$ সমান্তরাল রেখাদ্বয়ের মধ্যবর্তী দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{3}{5}$"},{"key":"b","text":"$\\frac{7}{5}$"},{"key":"c","text":"3"},{"key":"d","text":"$\\frac{3}{7}$"}]$j$::jsonb, 'engine:HM1.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 5) and not exists (select 1 from questions x where x.body = $j$$3x - 4y + 2 = 0$ ও $3x - 4y + 5 = 0$ সমান্তরাল রেখাদ্বয়ের মধ্যবর্তী দূরত্ব কত?$j$ and x.source_note = 'engine:HM1.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$d = |c₁ − c₂|/√(a² + b²)।
= |5 − (2)|/5 = $\frac{3}{5}$।

অন্যগুলো কেন নয়:
- **খ:** পার্থক্য নাও।
- **গ:** 5 দিয়ে ভাগ।
- **ঘ:** √(9 + 16) = 5।

> সমান্তরাল রেখায় x ও y এর সহগ একই হতে হবে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$3x - 4y + 1 = 0$ ও $3x - 4y + 10 = 0$ সমান্তরাল রেখাদ্বয়ের মধ্যবর্তী দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{9}{7}$"},{"key":"b","text":"$\\frac{11}{5}$"},{"key":"c","text":"9"},{"key":"d","text":"$\\frac{9}{5}$"}]$j$::jsonb, 'engine:HM1.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 5) and not exists (select 1 from questions x where x.body = $j$$3x - 4y + 1 = 0$ ও $3x - 4y + 10 = 0$ সমান্তরাল রেখাদ্বয়ের মধ্যবর্তী দূরত্ব কত?$j$ and x.source_note = 'engine:HM1.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$d = |c₁ − c₂|/√(a² + b²)।
= |10 − (1)|/5 = $\frac{9}{5}$।

অন্যগুলো কেন নয়:
- **ক:** √(9 + 16) = 5।
- **খ:** পার্থক্য নাও।
- **গ:** 5 দিয়ে ভাগ।

> সমান্তরাল রেখায় x ও y এর সহগ একই হতে হবে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.3.3.t004', pg_temp.tid('hmath1', 3, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.3.3.t004","topic":3,"level":2,"vars":{"m":{"set":[-2,-1,2,3]},"p":{"set":[-4,-3,-2,-1,1,2,3,4,5]},"q":{"set":[-4,-3,-2,-1,1,2,3,4,5]}},"variants":[{"stems":["({p}, {q}) বিন্দুগামী এবং {m} ঢালবিশিষ্ট রেখা y-অক্ষকে কোথায় ছেদ করে (y-ছেদক)?"],"answer":"q - m*p","format":"int","positive":false,"distractors":[{"expr":"q + m*p","why":"y − y₁ = m(x − x₁), x = 0 বসাও।"},{"expr":"p - m*q","why":"x ও y গুলিয়ো না।"},{"expr":"m*p - q","why":"চিহ্ন।"}],"solution":["y − ({q}) = {m}(x − ({p}))।","x = 0 → y = {q} − {m}×({p}) = {=q-m*p}।"]}],"concept":["এক বিন্দু-ঢাল আকার: y − y₁ = m(x − x₁)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(3, 4) বিন্দুগামী এবং 2 ঢালবিশিষ্ট রেখা y-অক্ষকে কোথায় ছেদ করে (y-ছেদক)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"−5"},{"key":"c","text":"2"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:HM1.3.3.t004', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 3) and not exists (select 1 from questions x where x.body = $j$(3, 4) বিন্দুগামী এবং 2 ঢালবিশিষ্ট রেখা y-অক্ষকে কোথায় ছেদ করে (y-ছেদক)?$j$ and x.source_note = 'engine:HM1.3.3.t004') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$y − (4) = 2(x − (3))।
x = 0 → y = 4 − 2×(3) = −2।

অন্যগুলো কেন নয়:
- **ক:** y − y₁ = m(x − x₁), x = 0 বসাও।
- **খ:** x ও y গুলিয়ো না।
- **গ:** চিহ্ন।

> এক বিন্দু-ঢাল আকার: y − y₁ = m(x − x₁)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(2, 3) বিন্দুগামী এবং −2 ঢালবিশিষ্ট রেখা y-অক্ষকে কোথায় ছেদ করে (y-ছেদক)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−7"},{"key":"b","text":"7"},{"key":"c","text":"8"},{"key":"d","text":"−1"}]$j$::jsonb, 'engine:HM1.3.3.t004', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 3) and not exists (select 1 from questions x where x.body = $j$(2, 3) বিন্দুগামী এবং −2 ঢালবিশিষ্ট রেখা y-অক্ষকে কোথায় ছেদ করে (y-ছেদক)?$j$ and x.source_note = 'engine:HM1.3.3.t004') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$y − (3) = −2(x − (2))।
x = 0 → y = 3 − −2×(2) = 7।

অন্যগুলো কেন নয়:
- **ক:** চিহ্ন।
- **গ:** x ও y গুলিয়ো না।
- **ঘ:** y − y₁ = m(x − x₁), x = 0 বসাও।

> এক বিন্দু-ঢাল আকার: y − y₁ = m(x − x₁)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(−1, −4) বিন্দুগামী এবং 2 ঢালবিশিষ্ট রেখা y-অক্ষকে কোথায় ছেদ করে (y-ছেদক)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"−2"},{"key":"c","text":"7"},{"key":"d","text":"−6"}]$j$::jsonb, 'engine:HM1.3.3.t004', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 3) and not exists (select 1 from questions x where x.body = $j$(−1, −4) বিন্দুগামী এবং 2 ঢালবিশিষ্ট রেখা y-অক্ষকে কোথায় ছেদ করে (y-ছেদক)?$j$ and x.source_note = 'engine:HM1.3.3.t004') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$y − (−4) = 2(x − (−1))।
x = 0 → y = −4 − 2×(−1) = −2।

অন্যগুলো কেন নয়:
- **ক:** চিহ্ন।
- **গ:** x ও y গুলিয়ো না।
- **ঘ:** y − y₁ = m(x − x₁), x = 0 বসাও।

> এক বিন্দু-ঢাল আকার: y − y₁ = m(x − x₁)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(4, −1) বিন্দুগামী এবং 3 ঢালবিশিষ্ট রেখা y-অক্ষকে কোথায় ছেদ করে (y-ছেদক)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−13"},{"key":"b","text":"11"},{"key":"c","text":"7"},{"key":"d","text":"13"}]$j$::jsonb, 'engine:HM1.3.3.t004', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 3) and not exists (select 1 from questions x where x.body = $j$(4, −1) বিন্দুগামী এবং 3 ঢালবিশিষ্ট রেখা y-অক্ষকে কোথায় ছেদ করে (y-ছেদক)?$j$ and x.source_note = 'engine:HM1.3.3.t004') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$y − (−1) = 3(x − (4))।
x = 0 → y = −1 − 3×(4) = −13।

অন্যগুলো কেন নয়:
- **খ:** y − y₁ = m(x − x₁), x = 0 বসাও।
- **গ:** x ও y গুলিয়ো না।
- **ঘ:** চিহ্ন।

> এক বিন্দু-ঢাল আকার: y − y₁ = m(x − x₁)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(−4, 4) বিন্দুগামী এবং 2 ঢালবিশিষ্ট রেখা y-অক্ষকে কোথায় ছেদ করে (y-ছেদক)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"24"},{"key":"b","text":"−12"},{"key":"c","text":"−4"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:HM1.3.3.t004', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 3) and not exists (select 1 from questions x where x.body = $j$(−4, 4) বিন্দুগামী এবং 2 ঢালবিশিষ্ট রেখা y-অক্ষকে কোথায় ছেদ করে (y-ছেদক)?$j$ and x.source_note = 'engine:HM1.3.3.t004') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$y − (4) = 2(x − (−4))।
x = 0 → y = 4 − 2×(−4) = 12।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** x ও y গুলিয়ো না।
- **গ:** y − y₁ = m(x − x₁), x = 0 বসাও।

> এক বিন্দু-ঢাল আকার: y − y₁ = m(x − x₁)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(3, −4) বিন্দুগামী এবং 3 ঢালবিশিষ্ট রেখা y-অক্ষকে কোথায় ছেদ করে (y-ছেদক)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"15"},{"key":"c","text":"13"},{"key":"d","text":"−13"}]$j$::jsonb, 'engine:HM1.3.3.t004', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 3) and not exists (select 1 from questions x where x.body = $j$(3, −4) বিন্দুগামী এবং 3 ঢালবিশিষ্ট রেখা y-অক্ষকে কোথায় ছেদ করে (y-ছেদক)?$j$ and x.source_note = 'engine:HM1.3.3.t004') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$y − (−4) = 3(x − (3))।
x = 0 → y = −4 − 3×(3) = −13।

অন্যগুলো কেন নয়:
- **ক:** y − y₁ = m(x − x₁), x = 0 বসাও।
- **খ:** x ও y গুলিয়ো না।
- **গ:** চিহ্ন।

> এক বিন্দু-ঢাল আকার: y − y₁ = m(x − x₁)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(−2, 1) বিন্দুগামী এবং 2 ঢালবিশিষ্ট রেখা y-অক্ষকে কোথায় ছেদ করে (y-ছেদক)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"−3"},{"key":"c","text":"−4"},{"key":"d","text":"−5"}]$j$::jsonb, 'engine:HM1.3.3.t004', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 3) and not exists (select 1 from questions x where x.body = $j$(−2, 1) বিন্দুগামী এবং 2 ঢালবিশিষ্ট রেখা y-অক্ষকে কোথায় ছেদ করে (y-ছেদক)?$j$ and x.source_note = 'engine:HM1.3.3.t004') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$y − (1) = 2(x − (−2))।
x = 0 → y = 1 − 2×(−2) = 5।

অন্যগুলো কেন নয়:
- **খ:** y − y₁ = m(x − x₁), x = 0 বসাও।
- **গ:** x ও y গুলিয়ো না।
- **ঘ:** চিহ্ন।

> এক বিন্দু-ঢাল আকার: y − y₁ = m(x − x₁)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(3, 3) বিন্দুগামী এবং 2 ঢালবিশিষ্ট রেখা y-অক্ষকে কোথায় ছেদ করে (y-ছেদক)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−3"},{"key":"b","text":"3"},{"key":"c","text":"−6"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:HM1.3.3.t004', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 3) and not exists (select 1 from questions x where x.body = $j$(3, 3) বিন্দুগামী এবং 2 ঢালবিশিষ্ট রেখা y-অক্ষকে কোথায় ছেদ করে (y-ছেদক)?$j$ and x.source_note = 'engine:HM1.3.3.t004') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$y − (3) = 2(x − (3))।
x = 0 → y = 3 − 2×(3) = −3।

অন্যগুলো কেন নয়:
- **খ:** চিহ্ন।
- **গ:** A common slip value — recheck each step.
- **ঘ:** y − y₁ = m(x − x₁), x = 0 বসাও।

> এক বিন্দু-ঢাল আকার: y − y₁ = m(x − x₁)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(1, −2) বিন্দুগামী এবং −1 ঢালবিশিষ্ট রেখা y-অক্ষকে কোথায় ছেদ করে (y-ছেদক)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−1"},{"key":"b","text":"−3"},{"key":"c","text":"1"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:HM1.3.3.t004', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 3) and not exists (select 1 from questions x where x.body = $j$(1, −2) বিন্দুগামী এবং −1 ঢালবিশিষ্ট রেখা y-অক্ষকে কোথায় ছেদ করে (y-ছেদক)?$j$ and x.source_note = 'engine:HM1.3.3.t004') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$y − (−2) = −1(x − (1))।
x = 0 → y = −2 − −1×(1) = −1।

অন্যগুলো কেন নয়:
- **খ:** y − y₁ = m(x − x₁), x = 0 বসাও।
- **গ:** চিহ্ন।
- **ঘ:** A common slip value — recheck each step.

> এক বিন্দু-ঢাল আকার: y − y₁ = m(x − x₁)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(1, 1) বিন্দুগামী এবং −1 ঢালবিশিষ্ট রেখা y-অক্ষকে কোথায় ছেদ করে (y-ছেদক)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"4"},{"key":"c","text":"−2"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:HM1.3.3.t004', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 3) and not exists (select 1 from questions x where x.body = $j$(1, 1) বিন্দুগামী এবং −1 ঢালবিশিষ্ট রেখা y-অক্ষকে কোথায় ছেদ করে (y-ছেদক)?$j$ and x.source_note = 'engine:HM1.3.3.t004') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$y − (1) = −1(x − (1))।
x = 0 → y = 1 − −1×(1) = 2।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** চিহ্ন।
- **ঘ:** y − y₁ = m(x − x₁), x = 0 বসাও।

> এক বিন্দু-ঢাল আকার: y − y₁ = m(x − x₁)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.3.4.p001', pg_temp.tid('hmath1', 3, 4), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HM1.3.4.p001","topic":4,"level":2,"stems":{"pick_true":["সরলরেখা সম্পর্কে কোনটি সঠিক?"],"pick_false":["সরলরেখা সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"y = mx + c রেখার ঢাল m।","why":"ঢাল-ছেদক আকার।"},{"text":"x-অক্ষের সমীকরণ y = 0।","why":"সব বিন্দুর y = 0।"},{"text":"দুটি সমান্তরাল রেখার ঢাল সমান।","why":"সংজ্ঞা।"},{"text":"মূলবিন্দুগামী রেখার সমীকরণ y = mx।","why":"c = 0।"}],"false":[{"text":"x = 3 রেখার ঢাল 0।","why":"উল্লম্ব রেখা, ঢাল অসংজ্ঞায়িত।"},{"text":"লম্ব রেখার ঢালের গুণফল 1।","why":"−1।"},{"text":"y-অক্ষের সমীকরণ y = 0।","why":"x = 0।"},{"text":"ax + by + c = 0 এর ঢাল b/a।","why":"−a/b।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরলরেখা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"y-অক্ষের সমীকরণ y = 0।"},{"key":"b","text":"x = 3 রেখার ঢাল 0।"},{"key":"c","text":"x-অক্ষের সমীকরণ y = 0।"},{"key":"d","text":"ax + by + c = 0 এর ঢাল b/a।"}]$j$::jsonb, 'engine:HM1.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$সরলরেখা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: সব বিন্দুর y = 0।

অন্যগুলো কেন নয়:
- **ক:** False: x = 0।
- **খ:** False: উল্লম্ব রেখা, ঢাল অসংজ্ঞায়িত।
- **ঘ:** False: −a/b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরলরেখা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দুটি সমান্তরাল রেখার ঢাল সমান।"},{"key":"b","text":"x = 3 রেখার ঢাল 0।"},{"key":"c","text":"y = mx + c রেখার ঢাল m।"},{"key":"d","text":"মূলবিন্দুগামী রেখার সমীকরণ y = mx।"}]$j$::jsonb, 'engine:HM1.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$সরলরেখা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: উল্লম্ব রেখা, ঢাল অসংজ্ঞায়িত।

অন্যগুলো কেন নয়:
- **ক:** True: সংজ্ঞা।
- **গ:** True: ঢাল-ছেদক আকার।
- **ঘ:** True: c = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরলরেখা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"y = mx + c রেখার ঢাল m।"},{"key":"b","text":"লম্ব রেখার ঢালের গুণফল 1।"},{"key":"c","text":"x = 3 রেখার ঢাল 0।"},{"key":"d","text":"ax + by + c = 0 এর ঢাল b/a।"}]$j$::jsonb, 'engine:HM1.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$সরলরেখা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: ঢাল-ছেদক আকার।

অন্যগুলো কেন নয়:
- **খ:** False: −1।
- **গ:** False: উল্লম্ব রেখা, ঢাল অসংজ্ঞায়িত।
- **ঘ:** False: −a/b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরলরেখা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"লম্ব রেখার ঢালের গুণফল 1।"},{"key":"b","text":"x-অক্ষের সমীকরণ y = 0।"},{"key":"c","text":"x = 3 রেখার ঢাল 0।"},{"key":"d","text":"ax + by + c = 0 এর ঢাল b/a।"}]$j$::jsonb, 'engine:HM1.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$সরলরেখা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: সব বিন্দুর y = 0।

অন্যগুলো কেন নয়:
- **ক:** False: −1।
- **গ:** False: উল্লম্ব রেখা, ঢাল অসংজ্ঞায়িত।
- **ঘ:** False: −a/b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরলরেখা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"লম্ব রেখার ঢালের গুণফল 1।"},{"key":"b","text":"ax + by + c = 0 এর ঢাল b/a।"},{"key":"c","text":"y-অক্ষের সমীকরণ y = 0।"},{"key":"d","text":"মূলবিন্দুগামী রেখার সমীকরণ y = mx।"}]$j$::jsonb, 'engine:HM1.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$সরলরেখা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: c = 0।

অন্যগুলো কেন নয়:
- **ক:** False: −1।
- **খ:** False: −a/b।
- **গ:** False: x = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরলরেখা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দুটি সমান্তরাল রেখার ঢাল সমান।"},{"key":"b","text":"y = mx + c রেখার ঢাল m।"},{"key":"c","text":"মূলবিন্দুগামী রেখার সমীকরণ y = mx।"},{"key":"d","text":"y-অক্ষের সমীকরণ y = 0।"}]$j$::jsonb, 'engine:HM1.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$সরলরেখা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: x = 0।

অন্যগুলো কেন নয়:
- **ক:** True: সংজ্ঞা।
- **খ:** True: ঢাল-ছেদক আকার।
- **গ:** True: c = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরলরেখা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"মূলবিন্দুগামী রেখার সমীকরণ y = mx।"},{"key":"b","text":"দুটি সমান্তরাল রেখার ঢাল সমান।"},{"key":"c","text":"ax + by + c = 0 এর ঢাল b/a।"},{"key":"d","text":"y = mx + c রেখার ঢাল m।"}]$j$::jsonb, 'engine:HM1.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$সরলরেখা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: −a/b।

অন্যগুলো কেন নয়:
- **ক:** True: c = 0।
- **খ:** True: সংজ্ঞা।
- **ঘ:** True: ঢাল-ছেদক আকার।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরলরেখা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ax + by + c = 0 এর ঢাল b/a।"},{"key":"b","text":"x-অক্ষের সমীকরণ y = 0।"},{"key":"c","text":"x = 3 রেখার ঢাল 0।"},{"key":"d","text":"y-অক্ষের সমীকরণ y = 0।"}]$j$::jsonb, 'engine:HM1.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$সরলরেখা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: সব বিন্দুর y = 0।

অন্যগুলো কেন নয়:
- **ক:** False: −a/b।
- **গ:** False: উল্লম্ব রেখা, ঢাল অসংজ্ঞায়িত।
- **ঘ:** False: x = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরলরেখা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"y-অক্ষের সমীকরণ y = 0।"},{"key":"b","text":"লম্ব রেখার ঢালের গুণফল 1।"},{"key":"c","text":"x-অক্ষের সমীকরণ y = 0।"},{"key":"d","text":"ax + by + c = 0 এর ঢাল b/a।"}]$j$::jsonb, 'engine:HM1.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$সরলরেখা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: সব বিন্দুর y = 0।

অন্যগুলো কেন নয়:
- **ক:** False: x = 0।
- **খ:** False: −1।
- **ঘ:** False: −a/b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরলরেখা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"y = mx + c রেখার ঢাল m।"},{"key":"b","text":"x-অক্ষের সমীকরণ y = 0।"},{"key":"c","text":"দুটি সমান্তরাল রেখার ঢাল সমান।"},{"key":"d","text":"লম্ব রেখার ঢালের গুণফল 1।"}]$j$::jsonb, 'engine:HM1.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$সরলরেখা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: −1।

অন্যগুলো কেন নয়:
- **ক:** True: ঢাল-ছেদক আকার।
- **খ:** True: সব বিন্দুর y = 0।
- **গ:** True: সংজ্ঞা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরলরেখা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"y = mx + c রেখার ঢাল m।"},{"key":"b","text":"y-অক্ষের সমীকরণ y = 0।"},{"key":"c","text":"লম্ব রেখার ঢালের গুণফল 1।"},{"key":"d","text":"ax + by + c = 0 এর ঢাল b/a।"}]$j$::jsonb, 'engine:HM1.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$সরলরেখা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: ঢাল-ছেদক আকার।

অন্যগুলো কেন নয়:
- **খ:** False: x = 0।
- **গ:** False: −1।
- **ঘ:** False: −a/b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরলরেখা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"y-অক্ষের সমীকরণ y = 0।"},{"key":"b","text":"ax + by + c = 0 এর ঢাল b/a।"},{"key":"c","text":"x-অক্ষের সমীকরণ y = 0।"},{"key":"d","text":"লম্ব রেখার ঢালের গুণফল 1।"}]$j$::jsonb, 'engine:HM1.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$সরলরেখা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: সব বিন্দুর y = 0।

অন্যগুলো কেন নয়:
- **ক:** False: x = 0।
- **খ:** False: −a/b।
- **ঘ:** False: −1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরলরেখা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ax + by + c = 0 এর ঢাল b/a।"},{"key":"b","text":"মূলবিন্দুগামী রেখার সমীকরণ y = mx।"},{"key":"c","text":"y-অক্ষের সমীকরণ y = 0।"},{"key":"d","text":"x = 3 রেখার ঢাল 0।"}]$j$::jsonb, 'engine:HM1.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$সরলরেখা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: c = 0।

অন্যগুলো কেন নয়:
- **ক:** False: −a/b।
- **গ:** False: x = 0।
- **ঘ:** False: উল্লম্ব রেখা, ঢাল অসংজ্ঞায়িত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরলরেখা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দুটি সমান্তরাল রেখার ঢাল সমান।"},{"key":"b","text":"মূলবিন্দুগামী রেখার সমীকরণ y = mx।"},{"key":"c","text":"x-অক্ষের সমীকরণ y = 0।"},{"key":"d","text":"লম্ব রেখার ঢালের গুণফল 1।"}]$j$::jsonb, 'engine:HM1.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$সরলরেখা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: −1।

অন্যগুলো কেন নয়:
- **ক:** True: সংজ্ঞা।
- **খ:** True: c = 0।
- **গ:** True: সব বিন্দুর y = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরলরেখা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"x = 3 রেখার ঢাল 0।"},{"key":"b","text":"ax + by + c = 0 এর ঢাল b/a।"},{"key":"c","text":"y = mx + c রেখার ঢাল m।"},{"key":"d","text":"লম্ব রেখার ঢালের গুণফল 1।"}]$j$::jsonb, 'engine:HM1.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$সরলরেখা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: ঢাল-ছেদক আকার।

অন্যগুলো কেন নয়:
- **ক:** False: উল্লম্ব রেখা, ঢাল অসংজ্ঞায়িত।
- **খ:** False: −a/b।
- **ঘ:** False: −1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরলরেখা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"y-অক্ষের সমীকরণ y = 0।"},{"key":"b","text":"মূলবিন্দুগামী রেখার সমীকরণ y = mx।"},{"key":"c","text":"x-অক্ষের সমীকরণ y = 0।"},{"key":"d","text":"দুটি সমান্তরাল রেখার ঢাল সমান।"}]$j$::jsonb, 'engine:HM1.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$সরলরেখা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: x = 0।

অন্যগুলো কেন নয়:
- **খ:** True: c = 0।
- **গ:** True: সব বিন্দুর y = 0।
- **ঘ:** True: সংজ্ঞা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরলরেখা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"x = 3 রেখার ঢাল 0।"},{"key":"b","text":"লম্ব রেখার ঢালের গুণফল 1।"},{"key":"c","text":"ax + by + c = 0 এর ঢাল b/a।"},{"key":"d","text":"দুটি সমান্তরাল রেখার ঢাল সমান।"}]$j$::jsonb, 'engine:HM1.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$সরলরেখা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: সংজ্ঞা।

অন্যগুলো কেন নয়:
- **ক:** False: উল্লম্ব রেখা, ঢাল অসংজ্ঞায়িত।
- **খ:** False: −1।
- **গ:** False: −a/b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরলরেখা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"y-অক্ষের সমীকরণ y = 0।"},{"key":"b","text":"y = mx + c রেখার ঢাল m।"},{"key":"c","text":"লম্ব রেখার ঢালের গুণফল 1।"},{"key":"d","text":"x = 3 রেখার ঢাল 0।"}]$j$::jsonb, 'engine:HM1.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$সরলরেখা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: ঢাল-ছেদক আকার।

অন্যগুলো কেন নয়:
- **ক:** False: x = 0।
- **গ:** False: −1।
- **ঘ:** False: উল্লম্ব রেখা, ঢাল অসংজ্ঞায়িত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরলরেখা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ax + by + c = 0 এর ঢাল b/a।"},{"key":"b","text":"y = mx + c রেখার ঢাল m।"},{"key":"c","text":"x = 3 রেখার ঢাল 0।"},{"key":"d","text":"y-অক্ষের সমীকরণ y = 0।"}]$j$::jsonb, 'engine:HM1.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$সরলরেখা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: ঢাল-ছেদক আকার।

অন্যগুলো কেন নয়:
- **ক:** False: −a/b।
- **গ:** False: উল্লম্ব রেখা, ঢাল অসংজ্ঞায়িত।
- **ঘ:** False: x = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরলরেখা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"y-অক্ষের সমীকরণ y = 0।"},{"key":"b","text":"ax + by + c = 0 এর ঢাল b/a।"},{"key":"c","text":"y = mx + c রেখার ঢাল m।"},{"key":"d","text":"x = 3 রেখার ঢাল 0।"}]$j$::jsonb, 'engine:HM1.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$সরলরেখা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: ঢাল-ছেদক আকার।

অন্যগুলো কেন নয়:
- **ক:** False: x = 0।
- **খ:** False: −a/b।
- **ঘ:** False: উল্লম্ব রেখা, ঢাল অসংজ্ঞায়িত।$j$ from q;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 3, 4); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি ত্রিভুজ ABC এর শীর্ষবিন্দু A(2, 3), B(−1, −1) ও C(5, −3)।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি ত্রিভুজ ABC এর শীর্ষবিন্দু A(2, 3), B(−1, −1) ও C(5, −3)।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 3, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$AB বাহুর দৈর্ঘ্য নির্ণয় করো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$AB = √(9 + 16) = 5 একক।$s$::text), null);
  tid := pg_temp.tid('hmath1', 3, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$ত্রিভুজটির ক্ষেত্রফল নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$½|2(−1 + 3) + (−1)(−3 − 3) + 5(3 + 1)| = ½|4 + 6 + 20| = 15 বর্গ একক।$s$::text), null);
  tid := pg_temp.tid('hmath1', 3, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$A থেকে BC এর উপর অঙ্কিত লম্বের সমীকরণ নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$BC এর ঢাল = (−3 + 1)/(5 + 1) = −1/3; লম্বের ঢাল 3; y − 3 = 3(x − 2) → 3x − y − 3 = 0।$s$::text), null);
  tid := pg_temp.tid('hmath1', 3, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$A থেকে BC এর লম্ব দূরত্ব নির্ণয় করে ক্ষেত্রফল যাচাই করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$BC: y + 1 = −(x + 1)/3 → x + 3y + 4 = 0; দূরত্ব = |2 + 9 + 4|/√10 = 15/√10; BC = √40 = 2√10; ক্ষেত্রফল = ½ × 2√10 × 15/√10 = 15 ✓।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 3, 5); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$দুটি সরলরেখার সমীকরণ L₁: 3x − 4y + 7 = 0 এবং L₂: 4x + 3y − 1 = 0। P(1, 2) একটি বিন্দু।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$দুটি সরলরেখার সমীকরণ L₁: 3x − 4y + 7 = 0 এবং L₂: 4x + 3y − 1 = 0। P(1, 2) একটি বিন্দু।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 3, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$L₁ এর ঢাল ও y-ছেদক নির্ণয় করো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ঢাল = 3/4, y-ছেদক = 7/4।$s$::text), null);
  tid := pg_temp.tid('hmath1', 3, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$দেখাও যে L₁ ও L₂ পরস্পর লম্ব।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$m₁ = 3/4, m₂ = −4/3; m₁m₂ = −1, তাই লম্ব।$s$::text), null);
  tid := pg_temp.tid('hmath1', 3, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$L₁ ও L₂ এর ছেদবিন্দু নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$3x − 4y = −7 ও 4x + 3y = 1 সমাধান: x = −17/25, y = 31/25।$s$::text), null);
  tid := pg_temp.tid('hmath1', 3, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$P বিন্দু থেকে L₁ ও L₂ এর দূরত্ব নির্ণয় করে দেখাও যে P থেকে ছেদবিন্দুর দূরত্ব এদের সাহায্যে পাওয়া যায়।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$d₁ = |3 − 8 + 7|/5 = 2/5, d₂ = |4 + 6 − 1|/5 = 9/5। রেখাদ্বয় লম্ব বলে P থেকে ছেদবিন্দুর দূরত্ব = √(d₁² + d₂²) = √(4 + 81)/5 = √85/5। সরাসরি: √((1 + 17/25)² + (2 − 31/25)²) = √(42² + 19²)/25 = √2125/25 = √85/5 ✓।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 3, 3); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি সরলরেখা (2, 3) বিন্দু দিয়ে যায় এবং অক্ষদ্বয় থেকে সমান মানের কিন্তু বিপরীত চিহ্নের ছেদক কাটে। আরেকটি রেখা অক্ষদ্বয় থেকে সমান ধনাত্মক ছেদক কাটে এবং একই বিন্দু দিয়ে যায়।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি সরলরেখা (2, 3) বিন্দু দিয়ে যায় এবং অক্ষদ্বয় থেকে সমান মানের কিন্তু বিপরীত চিহ্নের ছেদক কাটে। আরেকটি রেখা অক্ষদ্বয় থেকে সমান ধনাত্মক ছেদক কাটে এবং একই বিন্দু দিয়ে যায়।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 3, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$ছেদক আকারে সরলরেখার সমীকরণ লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$x/a + y/b = 1, যেখানে a ও b যথাক্রমে x ও y অক্ষের ছেদক।$s$::text), null);
  tid := pg_temp.tid('hmath1', 3, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$প্রথম রেখাটির সমীকরণ নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$x/a − y/a = 1 → x − y = a; (2, 3) বসিয়ে a = −1 → x − y + 1 = 0।$s$::text), null);
  tid := pg_temp.tid('hmath1', 3, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$দ্বিতীয় রেখাটির সমীকরণ নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$x/a + y/a = 1 → x + y = a = 5 → x + y − 5 = 0।$s$::text), null);
  tid := pg_temp.tid('hmath1', 3, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$দেখাও যে রেখা দুটি পরস্পর লম্ব এবং দ্বিতীয় রেখা ও অক্ষদ্বয় দ্বারা গঠিত ত্রিভুজের ক্ষেত্রফল নির্ণয় করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ঢাল 1 ও −1, গুণফল −1 — লম্ব। দ্বিতীয় রেখার ছেদক 5 ও 5; ক্ষেত্রফল = ½ × 5 × 5 = 25/2 বর্গ একক।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 3, 2); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$A(−2, 1) ও B(4, 7) দুটি বিন্দু। P বিন্দু AB কে 1 : 2 অনুপাতে অন্তর্বিভক্ত করে এবং Q বিন্দু AB কে 1 : 2 অনুপাতে বহির্বিভক্ত করে।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$A(−2, 1) ও B(4, 7) দুটি বিন্দু। P বিন্দু AB কে 1 : 2 অনুপাতে অন্তর্বিভক্ত করে এবং Q বিন্দু AB কে 1 : 2 অনুপাতে বহির্বিভক্ত করে।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 3, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$AB এর মধ্যবিন্দু নির্ণয় করো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$(1, 4)।$s$::text), null);
  tid := pg_temp.tid('hmath1', 3, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$P বিন্দুর স্থানাঙ্ক নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$P = ((1×4 + 2×(−2))/3, (1×7 + 2×1)/3) = (0, 3)।$s$::text), null);
  tid := pg_temp.tid('hmath1', 3, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$Q বিন্দুর স্থানাঙ্ক নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$Q = ((1×4 − 2×(−2))/(1 − 2), (1×7 − 2×1)/(1 − 2)) = (−8, −5)।$s$::text), null);
  tid := pg_temp.tid('hmath1', 3, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$AB এর লম্বদ্বিখণ্ডকের সমীকরণ নির্ণয় করো এবং দেখাও যে এটি থেকে A ও B সমদূরবর্তী।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$AB এর ঢাল 1, লম্বদ্বিখণ্ডকের ঢাল −1, মধ্যবিন্দু (1, 4): x + y − 5 = 0। A থেকে দূরত্ব |−2 + 1 − 5|/√2 = 6/√2, B থেকে |4 + 7 − 5|/√2 = 6/√2 — সমান।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 3, 6); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি বিন্দু P(x, y) এমনভাবে চলে যে A(2, 0) ও B(−2, 0) বিন্দু থেকে এর দূরত্বের বর্গের যোগফল সর্বদা 26। অন্য একটি বিন্দু Q এমনভাবে চলে যে A থেকে এর দূরত্ব y-অক্ষ থেকে দূরত্বের সমান।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি বিন্দু P(x, y) এমনভাবে চলে যে A(2, 0) ও B(−2, 0) বিন্দু থেকে এর দূরত্বের বর্গের যোগফল সর্বদা 26। অন্য একটি বিন্দু Q এমনভাবে চলে যে A থেকে এর দূরত্ব y-অক্ষ থেকে দূরত্বের সমান।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 3, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$সঞ্চারপথ কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$নির্দিষ্ট শর্ত মেনে চলমান বিন্দুর অবস্থানগুলোর সমষ্টি দ্বারা গঠিত পথ।$s$::text), null);
  tid := pg_temp.tid('hmath1', 3, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$P এর সঞ্চারপথের সমীকরণ নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$(x − 2)² + y² + (x + 2)² + y² = 26 → 2x² + 2y² + 8 = 26 → x² + y² = 9।$s$::text), null);
  tid := pg_temp.tid('hmath1', 3, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$P এর সঞ্চারপথ কোন জ্যামিতিক আকৃতি — কেন্দ্র ও ব্যাসার্ধসহ লেখো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$মূলবিন্দুকেন্দ্রিক 3 একক ব্যাসার্ধের বৃত্ত।$s$::text), null);
  tid := pg_temp.tid('hmath1', 3, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$Q এর সঞ্চারপথ নির্ণয় করে P ও Q এর সঞ্চারপথের ছেদবিন্দু নির্ণয় করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$√((x − 2)² + y²) = |x| → y² = 4x − 4 (পরাবৃত্ত)। x² + 4x − 4 = 9 → x² + 4x − 13 = 0 → x = −2 + √17 (≈ 2.12; ধনাত্মক মূল নিতে হবে কারণ y² ≥ 0 এর জন্য x ≥ 1); y = ±√(4x − 4) ≈ ±2.12।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 3, 4); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$ABCD একটি সামান্তরিক যার A(1, 2), B(4, 3), C(5, 6)।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$ABCD একটি সামান্তরিক যার A(1, 2), B(4, 3), C(5, 6)।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 3, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$AC কর্ণের মধ্যবিন্দু নির্ণয় করো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$(3, 4)।$s$::text), null);
  tid := pg_temp.tid('hmath1', 3, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$D এর স্থানাঙ্ক নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$কর্ণদ্বয় পরস্পরকে সমদ্বিখণ্ডিত করে: B + D = A + C → D = (6 − 4, 8 − 3) = (2, 5)।$s$::text), null);
  tid := pg_temp.tid('hmath1', 3, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$AB ও AD বাহুর অন্তর্ভুক্ত কোণ নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$AB এর ঢাল 1/3, AD এর ঢাল 3; tan θ = |(3 − 1/3)/(1 + 1)| = 4/3 → θ ≈ 53.1°।$s$::text), null);
  tid := pg_temp.tid('hmath1', 3, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$সামান্তরিকের ক্ষেত্রফল নির্ণয় করো এবং এটি রম্বস কি না যাচাই করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ক্ষেত্রফল = 2 × ত্রিভুজ ABC = |1(3 − 6) + 4(6 − 2) + 5(2 − 3)| = |−3 + 16 − 5| = 8 বর্গ একক। AB = √10, AD = √10 — সন্নিহিত বাহু সমান, তাই রম্বস (কর্ণ AC = √32, BD = √8, অসমান বলে বর্গ নয়)।$s$::text), null);
end $do$;
