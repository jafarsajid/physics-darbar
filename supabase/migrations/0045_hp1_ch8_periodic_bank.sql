-- HSC Physics 1st paper ch.8 Periodic motion: board-standard engine MCQs (bn) + bank snapshots + board-pattern CQs with answers. Numbers checked by code.
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.8.1.t001', pg_temp.tid('phy1', 8, 1), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HP1.8.1.t001","topic":1,"level":1,"vars":{"A":{"set":[2,4,5,10]},"w":{"set":[2,4,5,10]}},"variants":[{"stems":["একটি কণার সরণ $x = {A}\\sin {w}t$ (cm)। সর্বোচ্চ বেগ কত?"],"answer":"A*w","unit":"cm/s","format":"int","distractors":[{"expr":"A*w*w","why":"এটা সর্বোচ্চ ত্বরণ।"},{"expr":"A","why":"এটা বিস্তার।"},{"expr":"w","why":"v_max = Aω।"}],"solution":["v_max = Aω = {A}×{w} = {=A*w} cm/s।"]},{"stems":["একটি কণার সরণ $x = {A}\\sin {w}t$ (cm)। সর্বোচ্চ ত্বরণ কত?"],"answer":"A*w*w","unit":"cm/s²","format":"int","distractors":[{"expr":"A*w","why":"এটা সর্বোচ্চ বেগ।"},{"expr":"w*w","why":"a_max = Aω²।"},{"expr":"A*A*w","why":"a_max = Aω²।"}],"solution":["a_max = Aω² = {A}×{=w*w} = {=A*w*w} cm/s²।"]}],"concept":["x = A sin ωt; v_max = Aω; a_max = Aω²; a = −ω²x।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণার সরণ $x = 5\sin 2t$ (cm)। সর্বোচ্চ ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"4 cm/s²"},{"key":"b","text":"10 cm/s²"},{"key":"c","text":"50 cm/s²"},{"key":"d","text":"20 cm/s²"}]$j$::jsonb, 'engine:HP1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণার সরণ $x = 5\sin 2t$ (cm)। সর্বোচ্চ ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a_max = Aω² = 5×4 = 20 cm/s²।

অন্যগুলো কেন নয়:
- **ক:** a_max = Aω²।
- **খ:** এটা সর্বোচ্চ বেগ।
- **গ:** a_max = Aω²।

> x = A sin ωt; v_max = Aω; a_max = Aω²; a = −ω²x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণার সরণ $x = 10\sin 4t$ (cm)। সর্বোচ্চ বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"40 cm/s"},{"key":"b","text":"160 cm/s"},{"key":"c","text":"10 cm/s"},{"key":"d","text":"4 cm/s"}]$j$::jsonb, 'engine:HP1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণার সরণ $x = 10\sin 4t$ (cm)। সর্বোচ্চ বেগ কত?$j$ and x.source_note = 'engine:HP1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v_max = Aω = 10×4 = 40 cm/s।

অন্যগুলো কেন নয়:
- **খ:** এটা সর্বোচ্চ ত্বরণ।
- **গ:** এটা বিস্তার।
- **ঘ:** v_max = Aω।

> x = A sin ωt; v_max = Aω; a_max = Aω²; a = −ω²x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণার সরণ $x = 4\sin 5t$ (cm)। সর্বোচ্চ বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"20 cm/s"},{"key":"b","text":"5 cm/s"},{"key":"c","text":"100 cm/s"},{"key":"d","text":"4 cm/s"}]$j$::jsonb, 'engine:HP1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণার সরণ $x = 4\sin 5t$ (cm)। সর্বোচ্চ বেগ কত?$j$ and x.source_note = 'engine:HP1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v_max = Aω = 4×5 = 20 cm/s।

অন্যগুলো কেন নয়:
- **খ:** v_max = Aω।
- **গ:** এটা সর্বোচ্চ ত্বরণ।
- **ঘ:** এটা বিস্তার।

> x = A sin ωt; v_max = Aω; a_max = Aω²; a = −ω²x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণার সরণ $x = 4\sin 4t$ (cm)। সর্বোচ্চ বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"64 cm/s"},{"key":"b","text":"16 cm/s"},{"key":"c","text":"32 cm/s"},{"key":"d","text":"4 cm/s"}]$j$::jsonb, 'engine:HP1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণার সরণ $x = 4\sin 4t$ (cm)। সর্বোচ্চ বেগ কত?$j$ and x.source_note = 'engine:HP1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v_max = Aω = 4×4 = 16 cm/s।

অন্যগুলো কেন নয়:
- **ক:** এটা সর্বোচ্চ ত্বরণ।
- **গ:** A common slip value — recheck each step.
- **ঘ:** এটা বিস্তার।

> x = A sin ωt; v_max = Aω; a_max = Aω²; a = −ω²x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণার সরণ $x = 10\sin 5t$ (cm)। সর্বোচ্চ বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"10 cm/s"},{"key":"b","text":"5 cm/s"},{"key":"c","text":"50 cm/s"},{"key":"d","text":"250 cm/s"}]$j$::jsonb, 'engine:HP1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণার সরণ $x = 10\sin 5t$ (cm)। সর্বোচ্চ বেগ কত?$j$ and x.source_note = 'engine:HP1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v_max = Aω = 10×5 = 50 cm/s।

অন্যগুলো কেন নয়:
- **ক:** এটা বিস্তার।
- **খ:** v_max = Aω।
- **ঘ:** এটা সর্বোচ্চ ত্বরণ।

> x = A sin ωt; v_max = Aω; a_max = Aω²; a = −ω²x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণার সরণ $x = 5\sin 5t$ (cm)। সর্বোচ্চ বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"25 cm/s"},{"key":"b","text":"125 cm/s"},{"key":"c","text":"5 cm/s"},{"key":"d","text":"50 cm/s"}]$j$::jsonb, 'engine:HP1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণার সরণ $x = 5\sin 5t$ (cm)। সর্বোচ্চ বেগ কত?$j$ and x.source_note = 'engine:HP1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v_max = Aω = 5×5 = 25 cm/s।

অন্যগুলো কেন নয়:
- **খ:** এটা সর্বোচ্চ ত্বরণ।
- **গ:** এটা বিস্তার।
- **ঘ:** A common slip value — recheck each step.

> x = A sin ωt; v_max = Aω; a_max = Aω²; a = −ω²x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণার সরণ $x = 4\sin 10t$ (cm)। সর্বোচ্চ ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"40 cm/s²"},{"key":"b","text":"160 cm/s²"},{"key":"c","text":"400 cm/s²"},{"key":"d","text":"100 cm/s²"}]$j$::jsonb, 'engine:HP1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণার সরণ $x = 4\sin 10t$ (cm)। সর্বোচ্চ ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$a_max = Aω² = 4×100 = 400 cm/s²।

অন্যগুলো কেন নয়:
- **ক:** এটা সর্বোচ্চ বেগ।
- **খ:** a_max = Aω²।
- **ঘ:** a_max = Aω²।

> x = A sin ωt; v_max = Aω; a_max = Aω²; a = −ω²x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণার সরণ $x = 4\sin 5t$ (cm)। সর্বোচ্চ ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"25 cm/s²"},{"key":"b","text":"80 cm/s²"},{"key":"c","text":"100 cm/s²"},{"key":"d","text":"20 cm/s²"}]$j$::jsonb, 'engine:HP1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণার সরণ $x = 4\sin 5t$ (cm)। সর্বোচ্চ ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$a_max = Aω² = 4×25 = 100 cm/s²।

অন্যগুলো কেন নয়:
- **ক:** a_max = Aω²।
- **খ:** a_max = Aω²।
- **ঘ:** এটা সর্বোচ্চ বেগ।

> x = A sin ωt; v_max = Aω; a_max = Aω²; a = −ω²x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণার সরণ $x = 2\sin 4t$ (cm)। সর্বোচ্চ ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"8 cm/s²"},{"key":"b","text":"64 cm/s²"},{"key":"c","text":"32 cm/s²"},{"key":"d","text":"16 cm/s²"}]$j$::jsonb, 'engine:HP1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণার সরণ $x = 2\sin 4t$ (cm)। সর্বোচ্চ ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$a_max = Aω² = 2×16 = 32 cm/s²।

অন্যগুলো কেন নয়:
- **ক:** এটা সর্বোচ্চ বেগ।
- **খ:** A common slip value — recheck each step.
- **ঘ:** a_max = Aω²।

> x = A sin ωt; v_max = Aω; a_max = Aω²; a = −ω²x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণার সরণ $x = 10\sin 2t$ (cm)। সর্বোচ্চ ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"20 cm/s²"},{"key":"b","text":"40 cm/s²"},{"key":"c","text":"200 cm/s²"},{"key":"d","text":"4 cm/s²"}]$j$::jsonb, 'engine:HP1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণার সরণ $x = 10\sin 2t$ (cm)। সর্বোচ্চ ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a_max = Aω² = 10×4 = 40 cm/s²।

অন্যগুলো কেন নয়:
- **ক:** এটা সর্বোচ্চ বেগ।
- **গ:** a_max = Aω²।
- **ঘ:** a_max = Aω²।

> x = A sin ωt; v_max = Aω; a_max = Aω²; a = −ω²x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণার সরণ $x = 4\sin 2t$ (cm)। সর্বোচ্চ ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"32 cm/s²"},{"key":"b","text":"8 cm/s²"},{"key":"c","text":"4 cm/s²"},{"key":"d","text":"16 cm/s²"}]$j$::jsonb, 'engine:HP1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণার সরণ $x = 4\sin 2t$ (cm)। সর্বোচ্চ ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a_max = Aω² = 4×4 = 16 cm/s²।

অন্যগুলো কেন নয়:
- **ক:** a_max = Aω²।
- **খ:** এটা সর্বোচ্চ বেগ।
- **গ:** a_max = Aω²।

> x = A sin ωt; v_max = Aω; a_max = Aω²; a = −ω²x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণার সরণ $x = 4\sin 10t$ (cm)। সর্বোচ্চ বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"4 cm/s"},{"key":"b","text":"400 cm/s"},{"key":"c","text":"40 cm/s"},{"key":"d","text":"10 cm/s"}]$j$::jsonb, 'engine:HP1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণার সরণ $x = 4\sin 10t$ (cm)। সর্বোচ্চ বেগ কত?$j$ and x.source_note = 'engine:HP1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v_max = Aω = 4×10 = 40 cm/s।

অন্যগুলো কেন নয়:
- **ক:** এটা বিস্তার।
- **খ:** এটা সর্বোচ্চ ত্বরণ।
- **ঘ:** v_max = Aω।

> x = A sin ωt; v_max = Aω; a_max = Aω²; a = −ω²x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণার সরণ $x = 4\sin 5t$ (cm)। সর্বোচ্চ বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"100 cm/s"},{"key":"b","text":"20 cm/s"},{"key":"c","text":"4 cm/s"},{"key":"d","text":"5 cm/s"}]$j$::jsonb, 'engine:HP1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণার সরণ $x = 4\sin 5t$ (cm)। সর্বোচ্চ বেগ কত?$j$ and x.source_note = 'engine:HP1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v_max = Aω = 4×5 = 20 cm/s।

অন্যগুলো কেন নয়:
- **ক:** এটা সর্বোচ্চ ত্বরণ।
- **গ:** এটা বিস্তার।
- **ঘ:** v_max = Aω।

> x = A sin ωt; v_max = Aω; a_max = Aω²; a = −ω²x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণার সরণ $x = 2\sin 10t$ (cm)। সর্বোচ্চ ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"100 cm/s²"},{"key":"b","text":"20 cm/s²"},{"key":"c","text":"40 cm/s²"},{"key":"d","text":"200 cm/s²"}]$j$::jsonb, 'engine:HP1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণার সরণ $x = 2\sin 10t$ (cm)। সর্বোচ্চ ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a_max = Aω² = 2×100 = 200 cm/s²।

অন্যগুলো কেন নয়:
- **ক:** a_max = Aω²।
- **খ:** এটা সর্বোচ্চ বেগ।
- **গ:** a_max = Aω²।

> x = A sin ωt; v_max = Aω; a_max = Aω²; a = −ω²x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণার সরণ $x = 10\sin 5t$ (cm)। সর্বোচ্চ ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"50 cm/s²"},{"key":"b","text":"250 cm/s²"},{"key":"c","text":"500 cm/s²"},{"key":"d","text":"25 cm/s²"}]$j$::jsonb, 'engine:HP1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণার সরণ $x = 10\sin 5t$ (cm)। সর্বোচ্চ ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a_max = Aω² = 10×25 = 250 cm/s²।

অন্যগুলো কেন নয়:
- **ক:** এটা সর্বোচ্চ বেগ।
- **গ:** a_max = Aω²।
- **ঘ:** a_max = Aω²।

> x = A sin ωt; v_max = Aω; a_max = Aω²; a = −ω²x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণার সরণ $x = 5\sin 5t$ (cm)। সর্বোচ্চ বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"5 cm/s"},{"key":"b","text":"25 cm/s"},{"key":"c","text":"50 cm/s"},{"key":"d","text":"125 cm/s"}]$j$::jsonb, 'engine:HP1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণার সরণ $x = 5\sin 5t$ (cm)। সর্বোচ্চ বেগ কত?$j$ and x.source_note = 'engine:HP1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v_max = Aω = 5×5 = 25 cm/s।

অন্যগুলো কেন নয়:
- **ক:** এটা বিস্তার।
- **গ:** A common slip value — recheck each step.
- **ঘ:** এটা সর্বোচ্চ ত্বরণ।

> x = A sin ωt; v_max = Aω; a_max = Aω²; a = −ω²x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণার সরণ $x = 5\sin 4t$ (cm)। সর্বোচ্চ বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"80 cm/s"},{"key":"b","text":"5 cm/s"},{"key":"c","text":"4 cm/s"},{"key":"d","text":"20 cm/s"}]$j$::jsonb, 'engine:HP1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণার সরণ $x = 5\sin 4t$ (cm)। সর্বোচ্চ বেগ কত?$j$ and x.source_note = 'engine:HP1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v_max = Aω = 5×4 = 20 cm/s।

অন্যগুলো কেন নয়:
- **ক:** এটা সর্বোচ্চ ত্বরণ।
- **খ:** এটা বিস্তার।
- **গ:** v_max = Aω।

> x = A sin ωt; v_max = Aω; a_max = Aω²; a = −ω²x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণার সরণ $x = 4\sin 5t$ (cm)। সর্বোচ্চ ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"100 cm/s²"},{"key":"b","text":"80 cm/s²"},{"key":"c","text":"25 cm/s²"},{"key":"d","text":"20 cm/s²"}]$j$::jsonb, 'engine:HP1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণার সরণ $x = 4\sin 5t$ (cm)। সর্বোচ্চ ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a_max = Aω² = 4×25 = 100 cm/s²।

অন্যগুলো কেন নয়:
- **খ:** a_max = Aω²।
- **গ:** a_max = Aω²।
- **ঘ:** এটা সর্বোচ্চ বেগ।

> x = A sin ωt; v_max = Aω; a_max = Aω²; a = −ω²x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণার সরণ $x = 2\sin 4t$ (cm)। সর্বোচ্চ বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"4 cm/s"},{"key":"b","text":"32 cm/s"},{"key":"c","text":"8 cm/s"},{"key":"d","text":"2 cm/s"}]$j$::jsonb, 'engine:HP1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণার সরণ $x = 2\sin 4t$ (cm)। সর্বোচ্চ বেগ কত?$j$ and x.source_note = 'engine:HP1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v_max = Aω = 2×4 = 8 cm/s।

অন্যগুলো কেন নয়:
- **ক:** v_max = Aω।
- **খ:** এটা সর্বোচ্চ ত্বরণ।
- **ঘ:** এটা বিস্তার।

> x = A sin ωt; v_max = Aω; a_max = Aω²; a = −ω²x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণার সরণ $x = 4\sin 10t$ (cm)। সর্বোচ্চ ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"400 cm/s²"},{"key":"b","text":"100 cm/s²"},{"key":"c","text":"160 cm/s²"},{"key":"d","text":"40 cm/s²"}]$j$::jsonb, 'engine:HP1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণার সরণ $x = 4\sin 10t$ (cm)। সর্বোচ্চ ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a_max = Aω² = 4×100 = 400 cm/s²।

অন্যগুলো কেন নয়:
- **খ:** a_max = Aω²।
- **গ:** a_max = Aω²।
- **ঘ:** এটা সর্বোচ্চ বেগ।

> x = A sin ωt; v_max = Aω; a_max = Aω²; a = −ω²x।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.8.2.t001', pg_temp.tid('phy1', 8, 2), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HP1.8.2.t001","topic":2,"level":1,"vars":{"k":{"set":[4,9,16]}},"variants":[{"stems":["একটি সরল দোলকের কার্যকর দৈর্ঘ্য {k} গুণ করলে দোলনকাল কত গুণ হবে?"],"answer":"sqrt(k)","format":"int","distractors":[{"expr":"k","why":"T ∝ √L।"},{"expr":"k*k","why":"T ∝ √L।"},{"expr":"1/sqrt(k)","why":"দৈর্ঘ্য বাড়লে T বাড়ে।"}],"solution":["T = 2π√(L/g) ∝ √L।","√{k} = {=sqrt(k)} গুণ।"]},{"stems":["কোনো গ্রহে g পৃথিবীর {k} ভাগের এক ভাগ। সেখানে একটি সরল দোলকের দোলনকাল পৃথিবীর কত গুণ?"],"answer":"sqrt(k)","format":"int","distractors":[{"expr":"1/sqrt(k)","why":"g কমলে T বাড়ে: T ∝ 1/√g।"},{"expr":"k","why":"বর্গমূল নাও।"},{"expr":"1","why":"T, g এর ওপর নির্ভর করে।"}],"solution":["T ∝ 1/√g।","→ √{k} = {=sqrt(k)} গুণ।"]}],"concept":["T = 2π√(L/g); ভর বা বিস্তারের (ছোট) ওপর নির্ভর করে না।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্রহে g পৃথিবীর 9 ভাগের এক ভাগ। সেখানে একটি সরল দোলকের দোলনকাল পৃথিবীর কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"3"},{"key":"b","text":"9"},{"key":"c","text":"6"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HP1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$কোনো গ্রহে g পৃথিবীর 9 ভাগের এক ভাগ। সেখানে একটি সরল দোলকের দোলনকাল পৃথিবীর কত গুণ?$j$ and x.source_note = 'engine:HP1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T ∝ 1/√g।
→ √9 = 3 গুণ।

অন্যগুলো কেন নয়:
- **খ:** বর্গমূল নাও।
- **গ:** A common slip value — recheck each step.
- **ঘ:** T, g এর ওপর নির্ভর করে।

> T = 2π√(L/g); ভর বা বিস্তারের (ছোট) ওপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্রহে g পৃথিবীর 9 ভাগের এক ভাগ। সেখানে একটি সরল দোলকের দোলনকাল পৃথিবীর কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"6"},{"key":"b","text":"1"},{"key":"c","text":"9"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HP1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$কোনো গ্রহে g পৃথিবীর 9 ভাগের এক ভাগ। সেখানে একটি সরল দোলকের দোলনকাল পৃথিবীর কত গুণ?$j$ and x.source_note = 'engine:HP1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T ∝ 1/√g।
→ √9 = 3 গুণ।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** T, g এর ওপর নির্ভর করে।
- **গ:** বর্গমূল নাও।

> T = 2π√(L/g); ভর বা বিস্তারের (ছোট) ওপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্রহে g পৃথিবীর 4 ভাগের এক ভাগ। সেখানে একটি সরল দোলকের দোলনকাল পৃথিবীর কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"3"},{"key":"b","text":"1"},{"key":"c","text":"4"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HP1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$কোনো গ্রহে g পৃথিবীর 4 ভাগের এক ভাগ। সেখানে একটি সরল দোলকের দোলনকাল পৃথিবীর কত গুণ?$j$ and x.source_note = 'engine:HP1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T ∝ 1/√g।
→ √4 = 2 গুণ।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** T, g এর ওপর নির্ভর করে।
- **গ:** বর্গমূল নাও।

> T = 2π√(L/g); ভর বা বিস্তারের (ছোট) ওপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্রহে g পৃথিবীর 16 ভাগের এক ভাগ। সেখানে একটি সরল দোলকের দোলনকাল পৃথিবীর কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"8"},{"key":"b","text":"1"},{"key":"c","text":"16"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HP1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$কোনো গ্রহে g পৃথিবীর 16 ভাগের এক ভাগ। সেখানে একটি সরল দোলকের দোলনকাল পৃথিবীর কত গুণ?$j$ and x.source_note = 'engine:HP1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T ∝ 1/√g।
→ √16 = 4 গুণ।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** T, g এর ওপর নির্ভর করে।
- **গ:** বর্গমূল নাও।

> T = 2π√(L/g); ভর বা বিস্তারের (ছোট) ওপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সরল দোলকের কার্যকর দৈর্ঘ্য 16 গুণ করলে দোলনকাল কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"16"},{"key":"b","text":"4"},{"key":"c","text":"8"},{"key":"d","text":"256"}]$j$::jsonb, 'engine:HP1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি সরল দোলকের কার্যকর দৈর্ঘ্য 16 গুণ করলে দোলনকাল কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T = 2π√(L/g) ∝ √L।
√16 = 4 গুণ।

অন্যগুলো কেন নয়:
- **ক:** T ∝ √L।
- **গ:** A common slip value — recheck each step.
- **ঘ:** T ∝ √L।

> T = 2π√(L/g); ভর বা বিস্তারের (ছোট) ওপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্রহে g পৃথিবীর 9 ভাগের এক ভাগ। সেখানে একটি সরল দোলকের দোলনকাল পৃথিবীর কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"9"},{"key":"b","text":"3"},{"key":"c","text":"1"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HP1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$কোনো গ্রহে g পৃথিবীর 9 ভাগের এক ভাগ। সেখানে একটি সরল দোলকের দোলনকাল পৃথিবীর কত গুণ?$j$ and x.source_note = 'engine:HP1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T ∝ 1/√g।
→ √9 = 3 গুণ।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নাও।
- **গ:** T, g এর ওপর নির্ভর করে।
- **ঘ:** A common slip value — recheck each step.

> T = 2π√(L/g); ভর বা বিস্তারের (ছোট) ওপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্রহে g পৃথিবীর 9 ভাগের এক ভাগ। সেখানে একটি সরল দোলকের দোলনকাল পৃথিবীর কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"1"},{"key":"b","text":"9"},{"key":"c","text":"3"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HP1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$কোনো গ্রহে g পৃথিবীর 9 ভাগের এক ভাগ। সেখানে একটি সরল দোলকের দোলনকাল পৃথিবীর কত গুণ?$j$ and x.source_note = 'engine:HP1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T ∝ 1/√g।
→ √9 = 3 গুণ।

অন্যগুলো কেন নয়:
- **ক:** T, g এর ওপর নির্ভর করে।
- **খ:** বর্গমূল নাও।
- **ঘ:** A common slip value — recheck each step.

> T = 2π√(L/g); ভর বা বিস্তারের (ছোট) ওপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্রহে g পৃথিবীর 9 ভাগের এক ভাগ। সেখানে একটি সরল দোলকের দোলনকাল পৃথিবীর কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"9"},{"key":"b","text":"3"},{"key":"c","text":"6"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HP1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$কোনো গ্রহে g পৃথিবীর 9 ভাগের এক ভাগ। সেখানে একটি সরল দোলকের দোলনকাল পৃথিবীর কত গুণ?$j$ and x.source_note = 'engine:HP1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T ∝ 1/√g।
→ √9 = 3 গুণ।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নাও।
- **গ:** A common slip value — recheck each step.
- **ঘ:** T, g এর ওপর নির্ভর করে।

> T = 2π√(L/g); ভর বা বিস্তারের (ছোট) ওপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্রহে g পৃথিবীর 9 ভাগের এক ভাগ। সেখানে একটি সরল দোলকের দোলনকাল পৃথিবীর কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"3"},{"key":"b","text":"6"},{"key":"c","text":"1"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:HP1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$কোনো গ্রহে g পৃথিবীর 9 ভাগের এক ভাগ। সেখানে একটি সরল দোলকের দোলনকাল পৃথিবীর কত গুণ?$j$ and x.source_note = 'engine:HP1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T ∝ 1/√g।
→ √9 = 3 গুণ।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** T, g এর ওপর নির্ভর করে।
- **ঘ:** বর্গমূল নাও।

> T = 2π√(L/g); ভর বা বিস্তারের (ছোট) ওপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্রহে g পৃথিবীর 4 ভাগের এক ভাগ। সেখানে একটি সরল দোলকের দোলনকাল পৃথিবীর কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"3"},{"key":"b","text":"2"},{"key":"c","text":"1"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HP1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$কোনো গ্রহে g পৃথিবীর 4 ভাগের এক ভাগ। সেখানে একটি সরল দোলকের দোলনকাল পৃথিবীর কত গুণ?$j$ and x.source_note = 'engine:HP1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T ∝ 1/√g।
→ √4 = 2 গুণ।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** T, g এর ওপর নির্ভর করে।
- **ঘ:** বর্গমূল নাও।

> T = 2π√(L/g); ভর বা বিস্তারের (ছোট) ওপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সরল দোলকের কার্যকর দৈর্ঘ্য 16 গুণ করলে দোলনকাল কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"8"},{"key":"b","text":"16"},{"key":"c","text":"4"},{"key":"d","text":"256"}]$j$::jsonb, 'engine:HP1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি সরল দোলকের কার্যকর দৈর্ঘ্য 16 গুণ করলে দোলনকাল কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T = 2π√(L/g) ∝ √L।
√16 = 4 গুণ।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** T ∝ √L।
- **ঘ:** T ∝ √L।

> T = 2π√(L/g); ভর বা বিস্তারের (ছোট) ওপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সরল দোলকের কার্যকর দৈর্ঘ্য 9 গুণ করলে দোলনকাল কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"6"},{"key":"b","text":"9"},{"key":"c","text":"81"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HP1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি সরল দোলকের কার্যকর দৈর্ঘ্য 9 গুণ করলে দোলনকাল কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T = 2π√(L/g) ∝ √L।
√9 = 3 গুণ।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** T ∝ √L।
- **গ:** T ∝ √L।

> T = 2π√(L/g); ভর বা বিস্তারের (ছোট) ওপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্রহে g পৃথিবীর 4 ভাগের এক ভাগ। সেখানে একটি সরল দোলকের দোলনকাল পৃথিবীর কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"2"},{"key":"b","text":"4"},{"key":"c","text":"3"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HP1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$কোনো গ্রহে g পৃথিবীর 4 ভাগের এক ভাগ। সেখানে একটি সরল দোলকের দোলনকাল পৃথিবীর কত গুণ?$j$ and x.source_note = 'engine:HP1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T ∝ 1/√g।
→ √4 = 2 গুণ।

অন্যগুলো কেন নয়:
- **খ:** বর্গমূল নাও।
- **গ:** A common slip value — recheck each step.
- **ঘ:** T, g এর ওপর নির্ভর করে।

> T = 2π√(L/g); ভর বা বিস্তারের (ছোট) ওপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সরল দোলকের কার্যকর দৈর্ঘ্য 9 গুণ করলে দোলনকাল কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"3"},{"key":"b","text":"6"},{"key":"c","text":"81"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:HP1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি সরল দোলকের কার্যকর দৈর্ঘ্য 9 গুণ করলে দোলনকাল কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T = 2π√(L/g) ∝ √L।
√9 = 3 গুণ।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** T ∝ √L।
- **ঘ:** T ∝ √L।

> T = 2π√(L/g); ভর বা বিস্তারের (ছোট) ওপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সরল দোলকের কার্যকর দৈর্ঘ্য 16 গুণ করলে দোলনকাল কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"16"},{"key":"b","text":"4"},{"key":"c","text":"256"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HP1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি সরল দোলকের কার্যকর দৈর্ঘ্য 16 গুণ করলে দোলনকাল কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T = 2π√(L/g) ∝ √L।
√16 = 4 গুণ।

অন্যগুলো কেন নয়:
- **ক:** T ∝ √L।
- **গ:** T ∝ √L।
- **ঘ:** A common slip value — recheck each step.

> T = 2π√(L/g); ভর বা বিস্তারের (ছোট) ওপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্রহে g পৃথিবীর 9 ভাগের এক ভাগ। সেখানে একটি সরল দোলকের দোলনকাল পৃথিবীর কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"6"},{"key":"b","text":"9"},{"key":"c","text":"1"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HP1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$কোনো গ্রহে g পৃথিবীর 9 ভাগের এক ভাগ। সেখানে একটি সরল দোলকের দোলনকাল পৃথিবীর কত গুণ?$j$ and x.source_note = 'engine:HP1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T ∝ 1/√g।
→ √9 = 3 গুণ।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** বর্গমূল নাও।
- **গ:** T, g এর ওপর নির্ভর করে।

> T = 2π√(L/g); ভর বা বিস্তারের (ছোট) ওপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্রহে g পৃথিবীর 16 ভাগের এক ভাগ। সেখানে একটি সরল দোলকের দোলনকাল পৃথিবীর কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"16"},{"key":"b","text":"1"},{"key":"c","text":"8"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HP1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$কোনো গ্রহে g পৃথিবীর 16 ভাগের এক ভাগ। সেখানে একটি সরল দোলকের দোলনকাল পৃথিবীর কত গুণ?$j$ and x.source_note = 'engine:HP1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T ∝ 1/√g।
→ √16 = 4 গুণ।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নাও।
- **খ:** T, g এর ওপর নির্ভর করে।
- **গ:** A common slip value — recheck each step.

> T = 2π√(L/g); ভর বা বিস্তারের (ছোট) ওপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সরল দোলকের কার্যকর দৈর্ঘ্য 9 গুণ করলে দোলনকাল কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"3"},{"key":"b","text":"81"},{"key":"c","text":"6"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:HP1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি সরল দোলকের কার্যকর দৈর্ঘ্য 9 গুণ করলে দোলনকাল কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T = 2π√(L/g) ∝ √L।
√9 = 3 গুণ।

অন্যগুলো কেন নয়:
- **খ:** T ∝ √L।
- **গ:** A common slip value — recheck each step.
- **ঘ:** T ∝ √L।

> T = 2π√(L/g); ভর বা বিস্তারের (ছোট) ওপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সরল দোলকের কার্যকর দৈর্ঘ্য 9 গুণ করলে দোলনকাল কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"81"},{"key":"b","text":"6"},{"key":"c","text":"9"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HP1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি সরল দোলকের কার্যকর দৈর্ঘ্য 9 গুণ করলে দোলনকাল কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T = 2π√(L/g) ∝ √L।
√9 = 3 গুণ।

অন্যগুলো কেন নয়:
- **ক:** T ∝ √L।
- **খ:** A common slip value — recheck each step.
- **গ:** T ∝ √L।

> T = 2π√(L/g); ভর বা বিস্তারের (ছোট) ওপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সরল দোলকের কার্যকর দৈর্ঘ্য 9 গুণ করলে দোলনকাল কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"3"},{"key":"b","text":"9"},{"key":"c","text":"6"},{"key":"d","text":"81"}]$j$::jsonb, 'engine:HP1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি সরল দোলকের কার্যকর দৈর্ঘ্য 9 গুণ করলে দোলনকাল কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T = 2π√(L/g) ∝ √L।
√9 = 3 গুণ।

অন্যগুলো কেন নয়:
- **খ:** T ∝ √L।
- **গ:** A common slip value — recheck each step.
- **ঘ:** T ∝ √L।

> T = 2π√(L/g); ভর বা বিস্তারের (ছোট) ওপর নির্ভর করে না।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.8.3.t001', pg_temp.tid('phy1', 8, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.8.3.t001","topic":3,"level":2,"vars":{"m":{"set":[0.5,1,2,4]},"k":{"set":[50,100,200,800]}},"derived":{"w":"sqrt(k/m)"},"constraints":["isInt(w)"],"variants":[{"stems":["{k} N/m স্প্রিং ধ্রুবকের স্প্রিংয়ে {m} kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত?"],"answer":"w","unit":"rad/s","format":"int","distractors":[{"expr":"k/m","why":"ω = √(k/m)।"},{"expr":"sqrt(m/k)*100","why":"উল্টো হয়ে গেছে।"},{"expr":"w*2","why":"ω = √(k/m)।"}],"solution":["ω = √(k/m) = √({=k/m}) = {w} rad/s।"]},{"stems":["একটি স্প্রিং-ভর ব্যবস্থায় ভর 4 গুণ করলে দোলনকাল কত গুণ হবে?"],"answer":"2","format":"int","distractors":[{"expr":"4","why":"T ∝ √m।"},{"expr":"0.5","why":"ভর বাড়লে T বাড়ে।"},{"expr":"16","why":"T ∝ √m।"}],"solution":["T = 2π√(m/k) ∝ √m → 2 গুণ।"]}],"concept":["স্প্রিং: T = 2π√(m/k)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্প্রিং-ভর ব্যবস্থায় ভর 4 গুণ করলে দোলনকাল কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"1"},{"key":"c","text":"16"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HP1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি স্প্রিং-ভর ব্যবস্থায় ভর 4 গুণ করলে দোলনকাল কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T = 2π√(m/k) ∝ √m → 2 গুণ।

অন্যগুলো কেন নয়:
- **ক:** T ∝ √m।
- **খ:** A common slip value — recheck each step.
- **গ:** T ∝ √m।

> স্প্রিং: T = 2π√(m/k)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 N/m স্প্রিং ধ্রুবকের স্প্রিংয়ে 0.5 kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20 rad/s"},{"key":"b","text":"400 rad/s"},{"key":"c","text":"5 rad/s"},{"key":"d","text":"40 rad/s"}]$j$::jsonb, 'engine:HP1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$200 N/m স্প্রিং ধ্রুবকের স্প্রিংয়ে 0.5 kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ω = √(k/m) = √(400) = 20 rad/s।

অন্যগুলো কেন নয়:
- **খ:** ω = √(k/m)।
- **গ:** উল্টো হয়ে গেছে।
- **ঘ:** ω = √(k/m)।

> স্প্রিং: T = 2π√(m/k)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্প্রিং-ভর ব্যবস্থায় ভর 4 গুণ করলে দোলনকাল কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"2"},{"key":"c","text":"1"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:HP1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি স্প্রিং-ভর ব্যবস্থায় ভর 4 গুণ করলে দোলনকাল কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T = 2π√(m/k) ∝ √m → 2 গুণ।

অন্যগুলো কেন নয়:
- **ক:** T ∝ √m।
- **গ:** A common slip value — recheck each step.
- **ঘ:** T ∝ √m।

> স্প্রিং: T = 2π√(m/k)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্প্রিং-ভর ব্যবস্থায় ভর 4 গুণ করলে দোলনকাল কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"16"},{"key":"c","text":"2"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HP1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি স্প্রিং-ভর ব্যবস্থায় ভর 4 গুণ করলে দোলনকাল কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T = 2π√(m/k) ∝ √m → 2 গুণ।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** T ∝ √m।
- **ঘ:** T ∝ √m।

> স্প্রিং: T = 2π√(m/k)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্প্রিং-ভর ব্যবস্থায় ভর 4 গুণ করলে দোলনকাল কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"2"},{"key":"c","text":"16"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HP1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি স্প্রিং-ভর ব্যবস্থায় ভর 4 গুণ করলে দোলনকাল কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T = 2π√(m/k) ∝ √m → 2 গুণ।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** T ∝ √m।
- **ঘ:** T ∝ √m।

> স্প্রিং: T = 2π√(m/k)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্প্রিং-ভর ব্যবস্থায় ভর 4 গুণ করলে দোলনকাল কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"16"},{"key":"c","text":"2"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HP1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি স্প্রিং-ভর ব্যবস্থায় ভর 4 গুণ করলে দোলনকাল কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T = 2π√(m/k) ∝ √m → 2 গুণ।

অন্যগুলো কেন নয়:
- **ক:** T ∝ √m।
- **খ:** T ∝ √m।
- **ঘ:** A common slip value — recheck each step.

> স্প্রিং: T = 2π√(m/k)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$800 N/m স্প্রিং ধ্রুবকের স্প্রিংয়ে 0.5 kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"80 rad/s"},{"key":"b","text":"40 rad/s"},{"key":"c","text":"20 rad/s"},{"key":"d","text":"1600 rad/s"}]$j$::jsonb, 'engine:HP1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$800 N/m স্প্রিং ধ্রুবকের স্প্রিংয়ে 0.5 kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ω = √(k/m) = √(1600) = 40 rad/s।

অন্যগুলো কেন নয়:
- **ক:** ω = √(k/m)।
- **গ:** A common slip value — recheck each step.
- **ঘ:** ω = √(k/m)।

> স্প্রিং: T = 2π√(m/k)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$800 N/m স্প্রিং ধ্রুবকের স্প্রিংয়ে 0.5 kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"40 rad/s"},{"key":"b","text":"20 rad/s"},{"key":"c","text":"1600 rad/s"},{"key":"d","text":"80 rad/s"}]$j$::jsonb, 'engine:HP1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$800 N/m স্প্রিং ধ্রুবকের স্প্রিংয়ে 0.5 kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ω = √(k/m) = √(1600) = 40 rad/s।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** ω = √(k/m)।
- **ঘ:** ω = √(k/m)।

> স্প্রিং: T = 2π√(m/k)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্প্রিং-ভর ব্যবস্থায় ভর 4 গুণ করলে দোলনকাল কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"16"},{"key":"c","text":"1"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HP1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি স্প্রিং-ভর ব্যবস্থায় ভর 4 গুণ করলে দোলনকাল কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T = 2π√(m/k) ∝ √m → 2 গুণ।

অন্যগুলো কেন নয়:
- **খ:** T ∝ √m।
- **গ:** A common slip value — recheck each step.
- **ঘ:** T ∝ √m।

> স্প্রিং: T = 2π√(m/k)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 N/m স্প্রিং ধ্রুবকের স্প্রিংয়ে 2 kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 rad/s"},{"key":"b","text":"25 rad/s"},{"key":"c","text":"20 rad/s"},{"key":"d","text":"5 rad/s"}]$j$::jsonb, 'engine:HP1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$50 N/m স্প্রিং ধ্রুবকের স্প্রিংয়ে 2 kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ω = √(k/m) = √(25) = 5 rad/s।

অন্যগুলো কেন নয়:
- **ক:** ω = √(k/m)।
- **খ:** ω = √(k/m)।
- **গ:** উল্টো হয়ে গেছে।

> স্প্রিং: T = 2π√(m/k)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 N/m স্প্রিং ধ্রুবকের স্প্রিংয়ে 0.5 kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100 rad/s"},{"key":"b","text":"20 rad/s"},{"key":"c","text":"5 rad/s"},{"key":"d","text":"10 rad/s"}]$j$::jsonb, 'engine:HP1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$50 N/m স্প্রিং ধ্রুবকের স্প্রিংয়ে 0.5 kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ω = √(k/m) = √(100) = 10 rad/s।

অন্যগুলো কেন নয়:
- **ক:** ω = √(k/m)।
- **খ:** ω = √(k/m)।
- **গ:** A common slip value — recheck each step.

> স্প্রিং: T = 2π√(m/k)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্প্রিং-ভর ব্যবস্থায় ভর 4 গুণ করলে দোলনকাল কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"2"},{"key":"c","text":"16"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HP1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি স্প্রিং-ভর ব্যবস্থায় ভর 4 গুণ করলে দোলনকাল কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T = 2π√(m/k) ∝ √m → 2 গুণ।

অন্যগুলো কেন নয়:
- **ক:** T ∝ √m।
- **গ:** T ∝ √m।
- **ঘ:** A common slip value — recheck each step.

> স্প্রিং: T = 2π√(m/k)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্প্রিং-ভর ব্যবস্থায় ভর 4 গুণ করলে দোলনকাল কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"4"},{"key":"c","text":"16"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HP1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি স্প্রিং-ভর ব্যবস্থায় ভর 4 গুণ করলে দোলনকাল কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T = 2π√(m/k) ∝ √m → 2 গুণ।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** T ∝ √m।
- **গ:** T ∝ √m।

> স্প্রিং: T = 2π√(m/k)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্প্রিং-ভর ব্যবস্থায় ভর 4 গুণ করলে দোলনকাল কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"4"},{"key":"c","text":"2"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:HP1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি স্প্রিং-ভর ব্যবস্থায় ভর 4 গুণ করলে দোলনকাল কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T = 2π√(m/k) ∝ √m → 2 গুণ।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** T ∝ √m।
- **ঘ:** T ∝ √m।

> স্প্রিং: T = 2π√(m/k)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 N/m স্প্রিং ধ্রুবকের স্প্রিংয়ে 4 kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"25 rad/s"},{"key":"b","text":"5 rad/s"},{"key":"c","text":"10 rad/s"},{"key":"d","text":"20 rad/s"}]$j$::jsonb, 'engine:HP1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$100 N/m স্প্রিং ধ্রুবকের স্প্রিংয়ে 4 kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ω = √(k/m) = √(25) = 5 rad/s।

অন্যগুলো কেন নয়:
- **ক:** ω = √(k/m)।
- **গ:** ω = √(k/m)।
- **ঘ:** উল্টো হয়ে গেছে।

> স্প্রিং: T = 2π√(m/k)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 N/m স্প্রিং ধ্রুবকের স্প্রিংয়ে 1 kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 rad/s"},{"key":"b","text":"100 rad/s"},{"key":"c","text":"20 rad/s"},{"key":"d","text":"10 rad/s"}]$j$::jsonb, 'engine:HP1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$100 N/m স্প্রিং ধ্রুবকের স্প্রিংয়ে 1 kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ω = √(k/m) = √(100) = 10 rad/s।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** ω = √(k/m)।
- **গ:** ω = √(k/m)।

> স্প্রিং: T = 2π√(m/k)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 N/m স্প্রিং ধ্রুবকের স্প্রিংয়ে 4 kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 rad/s"},{"key":"b","text":"25 rad/s"},{"key":"c","text":"20 rad/s"},{"key":"d","text":"5 rad/s"}]$j$::jsonb, 'engine:HP1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$100 N/m স্প্রিং ধ্রুবকের স্প্রিংয়ে 4 kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ω = √(k/m) = √(25) = 5 rad/s।

অন্যগুলো কেন নয়:
- **ক:** ω = √(k/m)।
- **খ:** ω = √(k/m)।
- **গ:** উল্টো হয়ে গেছে।

> স্প্রিং: T = 2π√(m/k)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$800 N/m স্প্রিং ধ্রুবকের স্প্রিংয়ে 2 kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"400 rad/s"},{"key":"b","text":"5 rad/s"},{"key":"c","text":"40 rad/s"},{"key":"d","text":"20 rad/s"}]$j$::jsonb, 'engine:HP1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$800 N/m স্প্রিং ধ্রুবকের স্প্রিংয়ে 2 kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ω = √(k/m) = √(400) = 20 rad/s।

অন্যগুলো কেন নয়:
- **ক:** ω = √(k/m)।
- **খ:** উল্টো হয়ে গেছে।
- **গ:** ω = √(k/m)।

> স্প্রিং: T = 2π√(m/k)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 N/m স্প্রিং ধ্রুবকের স্প্রিংয়ে 4 kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 rad/s"},{"key":"b","text":"25 rad/s"},{"key":"c","text":"5 rad/s"},{"key":"d","text":"20 rad/s"}]$j$::jsonb, 'engine:HP1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$100 N/m স্প্রিং ধ্রুবকের স্প্রিংয়ে 4 kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ω = √(k/m) = √(25) = 5 rad/s।

অন্যগুলো কেন নয়:
- **ক:** ω = √(k/m)।
- **খ:** ω = √(k/m)।
- **ঘ:** উল্টো হয়ে গেছে।

> স্প্রিং: T = 2π√(m/k)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 N/m স্প্রিং ধ্রুবকের স্প্রিংয়ে 2 kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 rad/s"},{"key":"b","text":"25 rad/s"},{"key":"c","text":"10 rad/s"},{"key":"d","text":"20 rad/s"}]$j$::jsonb, 'engine:HP1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$50 N/m স্প্রিং ধ্রুবকের স্প্রিংয়ে 2 kg ভর ঝুলিয়ে দোলানো হলো। কৌণিক কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ω = √(k/m) = √(25) = 5 rad/s।

অন্যগুলো কেন নয়:
- **খ:** ω = √(k/m)।
- **গ:** ω = √(k/m)।
- **ঘ:** উল্টো হয়ে গেছে।

> স্প্রিং: T = 2π√(m/k)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.8.4.t001', pg_temp.tid('phy1', 8, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.8.4.t001","topic":4,"level":2,"vars":{"k":{"set":[100,200,400]},"A":{"set":[0.05,0.1,0.2]},"f":{"set":[2,3,4]}},"variants":[{"stems":["{k} N/m স্প্রিং ধ্রুবকের দোলকের বিস্তার {A} m। মোট শক্তি কত?"],"answer":"k*A*A/2","unit":"J","format":"auto","distractors":[{"expr":"k*A*A","why":"E = ½kA²।"},{"expr":"k*A/2","why":"A বর্গ হবে।"},{"expr":"k*A*A/4","why":"এটা x = A/√2 অবস্থানে গতিশক্তি।"}],"solution":["E = ½kA² = ½×{k}×{=A*A} = {=k*A*A/2} J।"]},{"stems":["সরল ছন্দিত স্পন্দনে কোন সরণে গতিশক্তি ও বিভব শক্তি সমান হয়?"],"answer_text":"$x = \\pm\\dfrac{A}{\\sqrt{2}}$","distractors":[{"text":"$x = \\pm\\dfrac{A}{2}$","why":"½kx² = ½·½kA² → x² = A²/2।"},{"text":"$x = 0$","why":"সেখানে বিভব শক্তি শূন্য।"},{"text":"$x = \\pm A$","why":"সেখানে গতিশক্তি শূন্য।"}],"solution":["U = E/2 → ½kx² = ¼kA² → x = ±A/√2।"]}],"concept":["E = ½kA² ধ্রুব; KE = ½k(A² − x²)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দনে কোন সরণে গতিশক্তি ও বিভব শক্তি সমান হয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$x = \\pm\\dfrac{A}{2}$"},{"key":"b","text":"$x = 0$"},{"key":"c","text":"$x = \\pm A$"},{"key":"d","text":"$x = \\pm\\dfrac{A}{\\sqrt{2}}$"}]$j$::jsonb, 'engine:HP1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 4) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দনে কোন সরণে গতিশক্তি ও বিভব শক্তি সমান হয়?$j$ and x.source_note = 'engine:HP1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$U = E/2 → ½kx² = ¼kA² → x = ±A/√2।

অন্যগুলো কেন নয়:
- **ক:** ½kx² = ½·½kA² → x² = A²/2।
- **খ:** সেখানে বিভব শক্তি শূন্য।
- **গ:** সেখানে গতিশক্তি শূন্য।

> E = ½kA² ধ্রুব; KE = ½k(A² − x²)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 N/m স্প্রিং ধ্রুবকের দোলকের বিস্তার 0.2 m। মোট শক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20 J"},{"key":"b","text":"2 J"},{"key":"c","text":"8 J"},{"key":"d","text":"4 J"}]$j$::jsonb, 'engine:HP1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 4) and not exists (select 1 from questions x where x.body = $j$200 N/m স্প্রিং ধ্রুবকের দোলকের বিস্তার 0.2 m। মোট শক্তি কত?$j$ and x.source_note = 'engine:HP1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E = ½kA² = ½×200×0.04 = 4 J।

অন্যগুলো কেন নয়:
- **ক:** A বর্গ হবে।
- **খ:** এটা x = A/√2 অবস্থানে গতিশক্তি।
- **গ:** E = ½kA²।

> E = ½kA² ধ্রুব; KE = ½k(A² − x²)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 N/m স্প্রিং ধ্রুবকের দোলকের বিস্তার 0.1 m। মোট শক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 J"},{"key":"b","text":"0.5 J"},{"key":"c","text":"10 J"},{"key":"d","text":"1 J"}]$j$::jsonb, 'engine:HP1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 4) and not exists (select 1 from questions x where x.body = $j$200 N/m স্প্রিং ধ্রুবকের দোলকের বিস্তার 0.1 m। মোট শক্তি কত?$j$ and x.source_note = 'engine:HP1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E = ½kA² = ½×200×0.01 = 1 J।

অন্যগুলো কেন নয়:
- **ক:** E = ½kA²।
- **খ:** এটা x = A/√2 অবস্থানে গতিশক্তি।
- **গ:** A বর্গ হবে।

> E = ½kA² ধ্রুব; KE = ½k(A² − x²)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 N/m স্প্রিং ধ্রুবকের দোলকের বিস্তার 0.05 m। মোট শক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{8}$ J"},{"key":"b","text":"0.5 J"},{"key":"c","text":"0.25 J"},{"key":"d","text":"5 J"}]$j$::jsonb, 'engine:HP1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 4) and not exists (select 1 from questions x where x.body = $j$200 N/m স্প্রিং ধ্রুবকের দোলকের বিস্তার 0.05 m। মোট শক্তি কত?$j$ and x.source_note = 'engine:HP1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E = ½kA² = ½×200×$2.5\times10^{-3}$ = 0.25 J।

অন্যগুলো কেন নয়:
- **ক:** এটা x = A/√2 অবস্থানে গতিশক্তি।
- **খ:** E = ½kA²।
- **ঘ:** A বর্গ হবে।

> E = ½kA² ধ্রুব; KE = ½k(A² − x²)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$400 N/m স্প্রিং ধ্রুবকের দোলকের বিস্তার 0.2 m। মোট শক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 J"},{"key":"b","text":"16 J"},{"key":"c","text":"40 J"},{"key":"d","text":"8 J"}]$j$::jsonb, 'engine:HP1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 4) and not exists (select 1 from questions x where x.body = $j$400 N/m স্প্রিং ধ্রুবকের দোলকের বিস্তার 0.2 m। মোট শক্তি কত?$j$ and x.source_note = 'engine:HP1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E = ½kA² = ½×400×0.04 = 8 J।

অন্যগুলো কেন নয়:
- **ক:** এটা x = A/√2 অবস্থানে গতিশক্তি।
- **খ:** E = ½kA²।
- **গ:** A বর্গ হবে।

> E = ½kA² ধ্রুব; KE = ½k(A² − x²)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$400 N/m স্প্রিং ধ্রুবকের দোলকের বিস্তার 0.2 m। মোট শক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 J"},{"key":"b","text":"8 J"},{"key":"c","text":"40 J"},{"key":"d","text":"16 J"}]$j$::jsonb, 'engine:HP1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 4) and not exists (select 1 from questions x where x.body = $j$400 N/m স্প্রিং ধ্রুবকের দোলকের বিস্তার 0.2 m। মোট শক্তি কত?$j$ and x.source_note = 'engine:HP1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E = ½kA² = ½×400×0.04 = 8 J।

অন্যগুলো কেন নয়:
- **ক:** এটা x = A/√2 অবস্থানে গতিশক্তি।
- **গ:** A বর্গ হবে।
- **ঘ:** E = ½kA²।

> E = ½kA² ধ্রুব; KE = ½k(A² − x²)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 N/m স্প্রিং ধ্রুবকের দোলকের বিস্তার 0.2 m। মোট শক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 J"},{"key":"b","text":"2 J"},{"key":"c","text":"8 J"},{"key":"d","text":"20 J"}]$j$::jsonb, 'engine:HP1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 4) and not exists (select 1 from questions x where x.body = $j$200 N/m স্প্রিং ধ্রুবকের দোলকের বিস্তার 0.2 m। মোট শক্তি কত?$j$ and x.source_note = 'engine:HP1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E = ½kA² = ½×200×0.04 = 4 J।

অন্যগুলো কেন নয়:
- **খ:** এটা x = A/√2 অবস্থানে গতিশক্তি।
- **গ:** E = ½kA²।
- **ঘ:** A বর্গ হবে।

> E = ½kA² ধ্রুব; KE = ½k(A² − x²)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দনে কোন সরণে গতিশক্তি ও বিভব শক্তি সমান হয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$x = 0$"},{"key":"b","text":"$x = \\pm A$"},{"key":"c","text":"$x = \\pm\\dfrac{A}{\\sqrt{2}}$"},{"key":"d","text":"$x = \\pm\\dfrac{A}{2}$"}]$j$::jsonb, 'engine:HP1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 4) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দনে কোন সরণে গতিশক্তি ও বিভব শক্তি সমান হয়?$j$ and x.source_note = 'engine:HP1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$U = E/2 → ½kx² = ¼kA² → x = ±A/√2।

অন্যগুলো কেন নয়:
- **ক:** সেখানে বিভব শক্তি শূন্য।
- **খ:** সেখানে গতিশক্তি শূন্য।
- **ঘ:** ½kx² = ½·½kA² → x² = A²/2।

> E = ½kA² ধ্রুব; KE = ½k(A² − x²)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দনে কোন সরণে গতিশক্তি ও বিভব শক্তি সমান হয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$x = \\pm A$"},{"key":"b","text":"$x = \\pm\\dfrac{A}{2}$"},{"key":"c","text":"$x = 0$"},{"key":"d","text":"$x = \\pm\\dfrac{A}{\\sqrt{2}}$"}]$j$::jsonb, 'engine:HP1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 4) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দনে কোন সরণে গতিশক্তি ও বিভব শক্তি সমান হয়?$j$ and x.source_note = 'engine:HP1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$U = E/2 → ½kx² = ¼kA² → x = ±A/√2।

অন্যগুলো কেন নয়:
- **ক:** সেখানে গতিশক্তি শূন্য।
- **খ:** ½kx² = ½·½kA² → x² = A²/2।
- **গ:** সেখানে বিভব শক্তি শূন্য।

> E = ½kA² ধ্রুব; KE = ½k(A² − x²)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 N/m স্প্রিং ধ্রুবকের দোলকের বিস্তার 0.05 m। মোট শক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.25 J"},{"key":"b","text":"0.5 J"},{"key":"c","text":"5 J"},{"key":"d","text":"$\\frac{1}{8}$ J"}]$j$::jsonb, 'engine:HP1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 4) and not exists (select 1 from questions x where x.body = $j$200 N/m স্প্রিং ধ্রুবকের দোলকের বিস্তার 0.05 m। মোট শক্তি কত?$j$ and x.source_note = 'engine:HP1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E = ½kA² = ½×200×$2.5\times10^{-3}$ = 0.25 J।

অন্যগুলো কেন নয়:
- **খ:** E = ½kA²।
- **গ:** A বর্গ হবে।
- **ঘ:** এটা x = A/√2 অবস্থানে গতিশক্তি।

> E = ½kA² ধ্রুব; KE = ½k(A² − x²)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 N/m স্প্রিং ধ্রুবকের দোলকের বিস্তার 0.1 m। মোট শক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 J"},{"key":"b","text":"0.5 J"},{"key":"c","text":"5 J"},{"key":"d","text":"0.25 J"}]$j$::jsonb, 'engine:HP1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 4) and not exists (select 1 from questions x where x.body = $j$100 N/m স্প্রিং ধ্রুবকের দোলকের বিস্তার 0.1 m। মোট শক্তি কত?$j$ and x.source_note = 'engine:HP1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E = ½kA² = ½×100×0.01 = 0.5 J।

অন্যগুলো কেন নয়:
- **ক:** E = ½kA²।
- **গ:** A বর্গ হবে।
- **ঘ:** এটা x = A/√2 অবস্থানে গতিশক্তি।

> E = ½kA² ধ্রুব; KE = ½k(A² − x²)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$400 N/m স্প্রিং ধ্রুবকের দোলকের বিস্তার 0.05 m। মোট শক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.25 J"},{"key":"b","text":"0.5 J"},{"key":"c","text":"1 J"},{"key":"d","text":"10 J"}]$j$::jsonb, 'engine:HP1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 4) and not exists (select 1 from questions x where x.body = $j$400 N/m স্প্রিং ধ্রুবকের দোলকের বিস্তার 0.05 m। মোট শক্তি কত?$j$ and x.source_note = 'engine:HP1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E = ½kA² = ½×400×$2.5\times10^{-3}$ = 0.5 J।

অন্যগুলো কেন নয়:
- **ক:** এটা x = A/√2 অবস্থানে গতিশক্তি।
- **গ:** E = ½kA²।
- **ঘ:** A বর্গ হবে।

> E = ½kA² ধ্রুব; KE = ½k(A² − x²)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দনে কোন সরণে গতিশক্তি ও বিভব শক্তি সমান হয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$x = 0$"},{"key":"b","text":"$x = \\pm A$"},{"key":"c","text":"$x = \\pm\\dfrac{A}{2}$"},{"key":"d","text":"$x = \\pm\\dfrac{A}{\\sqrt{2}}$"}]$j$::jsonb, 'engine:HP1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 4) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দনে কোন সরণে গতিশক্তি ও বিভব শক্তি সমান হয়?$j$ and x.source_note = 'engine:HP1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$U = E/2 → ½kx² = ¼kA² → x = ±A/√2।

অন্যগুলো কেন নয়:
- **ক:** সেখানে বিভব শক্তি শূন্য।
- **খ:** সেখানে গতিশক্তি শূন্য।
- **গ:** ½kx² = ½·½kA² → x² = A²/2।

> E = ½kA² ধ্রুব; KE = ½k(A² − x²)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$400 N/m স্প্রিং ধ্রুবকের দোলকের বিস্তার 0.1 m। মোট শক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 J"},{"key":"b","text":"1 J"},{"key":"c","text":"20 J"},{"key":"d","text":"4 J"}]$j$::jsonb, 'engine:HP1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 4) and not exists (select 1 from questions x where x.body = $j$400 N/m স্প্রিং ধ্রুবকের দোলকের বিস্তার 0.1 m। মোট শক্তি কত?$j$ and x.source_note = 'engine:HP1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E = ½kA² = ½×400×0.01 = 2 J।

অন্যগুলো কেন নয়:
- **খ:** এটা x = A/√2 অবস্থানে গতিশক্তি।
- **গ:** A বর্গ হবে।
- **ঘ:** E = ½kA²।

> E = ½kA² ধ্রুব; KE = ½k(A² − x²)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দনে কোন সরণে গতিশক্তি ও বিভব শক্তি সমান হয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$x = \\pm\\dfrac{A}{\\sqrt{2}}$"},{"key":"b","text":"$x = 0$"},{"key":"c","text":"$x = \\pm A$"},{"key":"d","text":"$x = \\pm\\dfrac{A}{2}$"}]$j$::jsonb, 'engine:HP1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 4) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দনে কোন সরণে গতিশক্তি ও বিভব শক্তি সমান হয়?$j$ and x.source_note = 'engine:HP1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$U = E/2 → ½kx² = ¼kA² → x = ±A/√2।

অন্যগুলো কেন নয়:
- **খ:** সেখানে বিভব শক্তি শূন্য।
- **গ:** সেখানে গতিশক্তি শূন্য।
- **ঘ:** ½kx² = ½·½kA² → x² = A²/2।

> E = ½kA² ধ্রুব; KE = ½k(A² − x²)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দনে কোন সরণে গতিশক্তি ও বিভব শক্তি সমান হয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$x = \\pm\\dfrac{A}{2}$"},{"key":"b","text":"$x = \\pm A$"},{"key":"c","text":"$x = 0$"},{"key":"d","text":"$x = \\pm\\dfrac{A}{\\sqrt{2}}$"}]$j$::jsonb, 'engine:HP1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 4) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দনে কোন সরণে গতিশক্তি ও বিভব শক্তি সমান হয়?$j$ and x.source_note = 'engine:HP1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$U = E/2 → ½kx² = ¼kA² → x = ±A/√2।

অন্যগুলো কেন নয়:
- **ক:** ½kx² = ½·½kA² → x² = A²/2।
- **খ:** সেখানে গতিশক্তি শূন্য।
- **গ:** সেখানে বিভব শক্তি শূন্য।

> E = ½kA² ধ্রুব; KE = ½k(A² − x²)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 N/m স্প্রিং ধ্রুবকের দোলকের বিস্তার 0.1 m। মোট শক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.25 J"},{"key":"b","text":"5 J"},{"key":"c","text":"1 J"},{"key":"d","text":"0.5 J"}]$j$::jsonb, 'engine:HP1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 4) and not exists (select 1 from questions x where x.body = $j$100 N/m স্প্রিং ধ্রুবকের দোলকের বিস্তার 0.1 m। মোট শক্তি কত?$j$ and x.source_note = 'engine:HP1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E = ½kA² = ½×100×0.01 = 0.5 J।

অন্যগুলো কেন নয়:
- **ক:** এটা x = A/√2 অবস্থানে গতিশক্তি।
- **খ:** A বর্গ হবে।
- **গ:** E = ½kA²।

> E = ½kA² ধ্রুব; KE = ½k(A² − x²)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 N/m স্প্রিং ধ্রুবকের দোলকের বিস্তার 0.1 m। মোট শক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 J"},{"key":"b","text":"5 J"},{"key":"c","text":"0.25 J"},{"key":"d","text":"0.5 J"}]$j$::jsonb, 'engine:HP1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 4) and not exists (select 1 from questions x where x.body = $j$100 N/m স্প্রিং ধ্রুবকের দোলকের বিস্তার 0.1 m। মোট শক্তি কত?$j$ and x.source_note = 'engine:HP1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E = ½kA² = ½×100×0.01 = 0.5 J।

অন্যগুলো কেন নয়:
- **ক:** E = ½kA²।
- **খ:** A বর্গ হবে।
- **গ:** এটা x = A/√2 অবস্থানে গতিশক্তি।

> E = ½kA² ধ্রুব; KE = ½k(A² − x²)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 N/m স্প্রিং ধ্রুবকের দোলকের বিস্তার 0.05 m। মোট শক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 J"},{"key":"b","text":"$\\frac{1}{8}$ J"},{"key":"c","text":"0.25 J"},{"key":"d","text":"0.5 J"}]$j$::jsonb, 'engine:HP1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 4) and not exists (select 1 from questions x where x.body = $j$200 N/m স্প্রিং ধ্রুবকের দোলকের বিস্তার 0.05 m। মোট শক্তি কত?$j$ and x.source_note = 'engine:HP1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E = ½kA² = ½×200×$2.5\times10^{-3}$ = 0.25 J।

অন্যগুলো কেন নয়:
- **ক:** A বর্গ হবে।
- **খ:** এটা x = A/√2 অবস্থানে গতিশক্তি।
- **ঘ:** E = ½kA²।

> E = ½kA² ধ্রুব; KE = ½k(A² − x²)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 N/m স্প্রিং ধ্রুবকের দোলকের বিস্তার 0.05 m। মোট শক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{8}$ J"},{"key":"b","text":"5 J"},{"key":"c","text":"0.25 J"},{"key":"d","text":"0.5 J"}]$j$::jsonb, 'engine:HP1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 4) and not exists (select 1 from questions x where x.body = $j$200 N/m স্প্রিং ধ্রুবকের দোলকের বিস্তার 0.05 m। মোট শক্তি কত?$j$ and x.source_note = 'engine:HP1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E = ½kA² = ½×200×$2.5\times10^{-3}$ = 0.25 J।

অন্যগুলো কেন নয়:
- **ক:** এটা x = A/√2 অবস্থানে গতিশক্তি।
- **খ:** A বর্গ হবে।
- **ঘ:** E = ½kA²।

> E = ½kA² ধ্রুব; KE = ½k(A² − x²)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.8.1.p001', pg_temp.tid('phy1', 8, 1), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HP1.8.1.p001","topic":1,"level":2,"stems":{"pick_true":["সরল ছন্দিত স্পন্দন সম্পর্কে কোনটি সঠিক?"],"pick_false":["সরল ছন্দিত স্পন্দন সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"ত্বরণ সরণের সমানুপাতিক ও বিপরীতমুখী।","why":"a = −ω²x।"},{"text":"সাম্যাবস্থানে বেগ সর্বোচ্চ।","why":"x = 0 তে v = Aω।"},{"text":"প্রান্তে ত্বরণ সর্বোচ্চ।","why":"x = ±A।"},{"text":"মোট যান্ত্রিক শক্তি ধ্রুব থাকে।","why":"অবমন্দন নেই।"},{"text":"বেগ ও সরণের দশা পার্থক্য π/2।","why":"sin ও cos।"}],"false":[{"text":"সাম্যাবস্থানে ত্বরণ সর্বোচ্চ।","why":"x = 0 তে a = 0।"},{"text":"প্রান্তে বেগ সর্বোচ্চ।","why":"প্রান্তে v = 0।"},{"text":"সরল দোলকের দোলনকাল ববের ভরের ওপর নির্ভর করে।","why":"নির্ভর করে না।"},{"text":"ত্বরণ ও সরণ একই দিকে।","why":"বিপরীত দিকে।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"প্রান্তে ত্বরণ সর্বোচ্চ।"},{"key":"b","text":"সাম্যাবস্থানে ত্বরণ সর্বোচ্চ।"},{"key":"c","text":"মোট যান্ত্রিক শক্তি ধ্রুব থাকে।"},{"key":"d","text":"ত্বরণ সরণের সমানুপাতিক ও বিপরীতমুখী।"}]$j$::jsonb, 'engine:HP1.8.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.8.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: x = 0 তে a = 0।

অন্যগুলো কেন নয়:
- **ক:** True: x = ±A।
- **গ:** True: অবমন্দন নেই।
- **ঘ:** True: a = −ω²x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সরল দোলকের দোলনকাল ববের ভরের ওপর নির্ভর করে।"},{"key":"b","text":"ত্বরণ ও সরণ একই দিকে।"},{"key":"c","text":"প্রান্তে বেগ সর্বোচ্চ।"},{"key":"d","text":"সাম্যাবস্থানে বেগ সর্বোচ্চ।"}]$j$::jsonb, 'engine:HP1.8.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.8.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: x = 0 তে v = Aω।

অন্যগুলো কেন নয়:
- **ক:** False: নির্ভর করে না।
- **খ:** False: বিপরীত দিকে।
- **গ:** False: প্রান্তে v = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সাম্যাবস্থানে বেগ সর্বোচ্চ।"},{"key":"b","text":"প্রান্তে ত্বরণ সর্বোচ্চ।"},{"key":"c","text":"ত্বরণ সরণের সমানুপাতিক ও বিপরীতমুখী।"},{"key":"d","text":"প্রান্তে বেগ সর্বোচ্চ।"}]$j$::jsonb, 'engine:HP1.8.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.8.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: প্রান্তে v = 0।

অন্যগুলো কেন নয়:
- **ক:** True: x = 0 তে v = Aω।
- **খ:** True: x = ±A।
- **গ:** True: a = −ω²x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সাম্যাবস্থানে ত্বরণ সর্বোচ্চ।"},{"key":"b","text":"মোট যান্ত্রিক শক্তি ধ্রুব থাকে।"},{"key":"c","text":"ত্বরণ সরণের সমানুপাতিক ও বিপরীতমুখী।"},{"key":"d","text":"বেগ ও সরণের দশা পার্থক্য π/2।"}]$j$::jsonb, 'engine:HP1.8.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.8.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: x = 0 তে a = 0।

অন্যগুলো কেন নয়:
- **খ:** True: অবমন্দন নেই।
- **গ:** True: a = −ω²x।
- **ঘ:** True: sin ও cos।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ত্বরণ সরণের সমানুপাতিক ও বিপরীতমুখী।"},{"key":"b","text":"প্রান্তে বেগ সর্বোচ্চ।"},{"key":"c","text":"ত্বরণ ও সরণ একই দিকে।"},{"key":"d","text":"সাম্যাবস্থানে ত্বরণ সর্বোচ্চ।"}]$j$::jsonb, 'engine:HP1.8.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.8.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: a = −ω²x।

অন্যগুলো কেন নয়:
- **খ:** False: প্রান্তে v = 0।
- **গ:** False: বিপরীত দিকে।
- **ঘ:** False: x = 0 তে a = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সরল দোলকের দোলনকাল ববের ভরের ওপর নির্ভর করে।"},{"key":"b","text":"সাম্যাবস্থানে বেগ সর্বোচ্চ।"},{"key":"c","text":"ত্বরণ সরণের সমানুপাতিক ও বিপরীতমুখী।"},{"key":"d","text":"প্রান্তে ত্বরণ সর্বোচ্চ।"}]$j$::jsonb, 'engine:HP1.8.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.8.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: নির্ভর করে না।

অন্যগুলো কেন নয়:
- **খ:** True: x = 0 তে v = Aω।
- **গ:** True: a = −ω²x।
- **ঘ:** True: x = ±A।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"মোট যান্ত্রিক শক্তি ধ্রুব থাকে।"},{"key":"b","text":"সাম্যাবস্থানে ত্বরণ সর্বোচ্চ।"},{"key":"c","text":"ত্বরণ ও সরণ একই দিকে।"},{"key":"d","text":"সরল দোলকের দোলনকাল ববের ভরের ওপর নির্ভর করে।"}]$j$::jsonb, 'engine:HP1.8.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.8.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: অবমন্দন নেই।

অন্যগুলো কেন নয়:
- **খ:** False: x = 0 তে a = 0।
- **গ:** False: বিপরীত দিকে।
- **ঘ:** False: নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সরল দোলকের দোলনকাল ববের ভরের ওপর নির্ভর করে।"},{"key":"b","text":"ত্বরণ ও সরণ একই দিকে।"},{"key":"c","text":"প্রান্তে বেগ সর্বোচ্চ।"},{"key":"d","text":"মোট যান্ত্রিক শক্তি ধ্রুব থাকে।"}]$j$::jsonb, 'engine:HP1.8.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.8.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: অবমন্দন নেই।

অন্যগুলো কেন নয়:
- **ক:** False: নির্ভর করে না।
- **খ:** False: বিপরীত দিকে।
- **গ:** False: প্রান্তে v = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বেগ ও সরণের দশা পার্থক্য π/2।"},{"key":"b","text":"ত্বরণ সরণের সমানুপাতিক ও বিপরীতমুখী।"},{"key":"c","text":"প্রান্তে ত্বরণ সর্বোচ্চ।"},{"key":"d","text":"সরল দোলকের দোলনকাল ববের ভরের ওপর নির্ভর করে।"}]$j$::jsonb, 'engine:HP1.8.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.8.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: নির্ভর করে না।

অন্যগুলো কেন নয়:
- **ক:** True: sin ও cos।
- **খ:** True: a = −ω²x।
- **গ:** True: x = ±A।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"প্রান্তে বেগ সর্বোচ্চ।"},{"key":"b","text":"সাম্যাবস্থানে বেগ সর্বোচ্চ।"},{"key":"c","text":"প্রান্তে ত্বরণ সর্বোচ্চ।"},{"key":"d","text":"বেগ ও সরণের দশা পার্থক্য π/2।"}]$j$::jsonb, 'engine:HP1.8.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.8.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: প্রান্তে v = 0।

অন্যগুলো কেন নয়:
- **খ:** True: x = 0 তে v = Aω।
- **গ:** True: x = ±A।
- **ঘ:** True: sin ও cos।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ত্বরণ ও সরণ একই দিকে।"},{"key":"b","text":"প্রান্তে বেগ সর্বোচ্চ।"},{"key":"c","text":"বেগ ও সরণের দশা পার্থক্য π/2।"},{"key":"d","text":"সরল দোলকের দোলনকাল ববের ভরের ওপর নির্ভর করে।"}]$j$::jsonb, 'engine:HP1.8.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.8.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: sin ও cos।

অন্যগুলো কেন নয়:
- **ক:** False: বিপরীত দিকে।
- **খ:** False: প্রান্তে v = 0।
- **ঘ:** False: নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"প্রান্তে ত্বরণ সর্বোচ্চ।"},{"key":"b","text":"ত্বরণ ও সরণ একই দিকে।"},{"key":"c","text":"বেগ ও সরণের দশা পার্থক্য π/2।"},{"key":"d","text":"মোট যান্ত্রিক শক্তি ধ্রুব থাকে।"}]$j$::jsonb, 'engine:HP1.8.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.8.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: বিপরীত দিকে।

অন্যগুলো কেন নয়:
- **ক:** True: x = ±A।
- **গ:** True: sin ও cos।
- **ঘ:** True: অবমন্দন নেই।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সরল দোলকের দোলনকাল ববের ভরের ওপর নির্ভর করে।"},{"key":"b","text":"সাম্যাবস্থানে ত্বরণ সর্বোচ্চ।"},{"key":"c","text":"প্রান্তে ত্বরণ সর্বোচ্চ।"},{"key":"d","text":"প্রান্তে বেগ সর্বোচ্চ।"}]$j$::jsonb, 'engine:HP1.8.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.8.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: x = ±A।

অন্যগুলো কেন নয়:
- **ক:** False: নির্ভর করে না।
- **খ:** False: x = 0 তে a = 0।
- **ঘ:** False: প্রান্তে v = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সাম্যাবস্থানে ত্বরণ সর্বোচ্চ।"},{"key":"b","text":"সরল দোলকের দোলনকাল ববের ভরের ওপর নির্ভর করে।"},{"key":"c","text":"প্রান্তে বেগ সর্বোচ্চ।"},{"key":"d","text":"মোট যান্ত্রিক শক্তি ধ্রুব থাকে।"}]$j$::jsonb, 'engine:HP1.8.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.8.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: অবমন্দন নেই।

অন্যগুলো কেন নয়:
- **ক:** False: x = 0 তে a = 0।
- **খ:** False: নির্ভর করে না।
- **গ:** False: প্রান্তে v = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ত্বরণ ও সরণ একই দিকে।"},{"key":"b","text":"সাম্যাবস্থানে ত্বরণ সর্বোচ্চ।"},{"key":"c","text":"ত্বরণ সরণের সমানুপাতিক ও বিপরীতমুখী।"},{"key":"d","text":"প্রান্তে বেগ সর্বোচ্চ।"}]$j$::jsonb, 'engine:HP1.8.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.8.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: a = −ω²x।

অন্যগুলো কেন নয়:
- **ক:** False: বিপরীত দিকে।
- **খ:** False: x = 0 তে a = 0।
- **ঘ:** False: প্রান্তে v = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সরল দোলকের দোলনকাল ববের ভরের ওপর নির্ভর করে।"},{"key":"b","text":"বেগ ও সরণের দশা পার্থক্য π/2।"},{"key":"c","text":"ত্বরণ সরণের সমানুপাতিক ও বিপরীতমুখী।"},{"key":"d","text":"প্রান্তে ত্বরণ সর্বোচ্চ।"}]$j$::jsonb, 'engine:HP1.8.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.8.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: নির্ভর করে না।

অন্যগুলো কেন নয়:
- **খ:** True: sin ও cos।
- **গ:** True: a = −ω²x।
- **ঘ:** True: x = ±A।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সাম্যাবস্থানে ত্বরণ সর্বোচ্চ।"},{"key":"b","text":"ত্বরণ ও সরণ একই দিকে।"},{"key":"c","text":"মোট যান্ত্রিক শক্তি ধ্রুব থাকে।"},{"key":"d","text":"প্রান্তে বেগ সর্বোচ্চ।"}]$j$::jsonb, 'engine:HP1.8.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.8.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: অবমন্দন নেই।

অন্যগুলো কেন নয়:
- **ক:** False: x = 0 তে a = 0।
- **খ:** False: বিপরীত দিকে।
- **ঘ:** False: প্রান্তে v = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সরল দোলকের দোলনকাল ববের ভরের ওপর নির্ভর করে।"},{"key":"b","text":"সাম্যাবস্থানে ত্বরণ সর্বোচ্চ।"},{"key":"c","text":"বেগ ও সরণের দশা পার্থক্য π/2।"},{"key":"d","text":"প্রান্তে বেগ সর্বোচ্চ।"}]$j$::jsonb, 'engine:HP1.8.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.8.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: sin ও cos।

অন্যগুলো কেন নয়:
- **ক:** False: নির্ভর করে না।
- **খ:** False: x = 0 তে a = 0।
- **ঘ:** False: প্রান্তে v = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"প্রান্তে বেগ সর্বোচ্চ।"},{"key":"b","text":"ত্বরণ ও সরণ একই দিকে।"},{"key":"c","text":"সরল দোলকের দোলনকাল ববের ভরের ওপর নির্ভর করে।"},{"key":"d","text":"ত্বরণ সরণের সমানুপাতিক ও বিপরীতমুখী।"}]$j$::jsonb, 'engine:HP1.8.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.8.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: a = −ω²x।

অন্যগুলো কেন নয়:
- **ক:** False: প্রান্তে v = 0।
- **খ:** False: বিপরীত দিকে।
- **গ:** False: নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বেগ ও সরণের দশা পার্থক্য π/2।"},{"key":"b","text":"প্রান্তে বেগ সর্বোচ্চ।"},{"key":"c","text":"সাম্যাবস্থানে বেগ সর্বোচ্চ।"},{"key":"d","text":"ত্বরণ সরণের সমানুপাতিক ও বিপরীতমুখী।"}]$j$::jsonb, 'engine:HP1.8.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.8.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: প্রান্তে v = 0।

অন্যগুলো কেন নয়:
- **ক:** True: sin ও cos।
- **গ:** True: x = 0 তে v = Aω।
- **ঘ:** True: a = −ω²x।$j$ from q;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy1', 8, 2); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি সরল দোলকের কার্যকর দৈর্ঘ্য 1 m। দোলকটিকে পৃথিবী থেকে চাঁদে নেওয়া হলো, যেখানে g চাঁদে পৃথিবীর 1/6 ভাগ। (পৃথিবীতে g = 9.8 m/s²)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি সরল দোলকের কার্যকর দৈর্ঘ্য 1 m। দোলকটিকে পৃথিবী থেকে চাঁদে নেওয়া হলো, যেখানে g চাঁদে পৃথিবীর 1/6 ভাগ। (পৃথিবীতে g = 9.8 m/s²)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy1', 8, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$সেকেন্ড দোলক কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$যে সরল দোলকের দোলনকাল 2 s (প্রতি অর্ধ-দোলনে 1 s)।$s$::text), null);
  tid := pg_temp.tid('phy1', 8, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$দোলকের ববের ভর দ্বিগুণ করলে দোলনকাল বদলায় না কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$T = 2π√(L/g) সূত্রে ভর নেই; প্রত্যানয়ক বল ও জড়তা দুটোই ভরের সমানুপাতিক।$s$::text), null);
  tid := pg_temp.tid('phy1', 8, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$পৃথিবীতে দোলকটির দোলনকাল নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$T = 2π√(1/9.8) = 2.01 s।$s$::text), null);
  tid := pg_temp.tid('phy1', 8, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$চাঁদে দোলকটিকে সেকেন্ড দোলক বানাতে দৈর্ঘ্য কত করতে হবে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$g_চাঁদ = 1.63 m/s²; T = 2 s এর জন্য L = gT²/4π² = 0.165 m — দৈর্ঘ্য প্রায় 6 ভাগের এক ভাগে কমাতে হবে।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy1', 8, 3); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$200 N/m স্প্রিং ধ্রুবকের একটি হালকা স্প্রিংয়ের প্রান্তে 2 kg ভর বেঁধে ঘর্ষণহীন অনুভূমিক তলে 0.1 m টেনে ছেড়ে দেওয়া হলো।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$200 N/m স্প্রিং ধ্রুবকের একটি হালকা স্প্রিংয়ের প্রান্তে 2 kg ভর বেঁধে ঘর্ষণহীন অনুভূমিক তলে 0.1 m টেনে ছেড়ে দেওয়া হলো।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy1', 8, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$সরল ছন্দিত স্পন্দন কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$যে পর্যাবৃত্ত গতিতে ত্বরণ সাম্যাবস্থান থেকে সরণের সমানুপাতিক ও সাম্যাবস্থানের দিকে।$s$::text), null);
  tid := pg_temp.tid('phy1', 8, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$সাম্যাবস্থানে কণার বেগ সর্বোচ্চ হয় কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$সেখানে বিভব শক্তি শূন্য, পুরো শক্তি গতিশক্তি।$s$::text), null);
  tid := pg_temp.tid('phy1', 8, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$কণার দোলনকাল ও সর্বোচ্চ বেগ নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ω = √(k/m) = 10 rad/s; T = 2π/ω = 0.628 s; v_max = Aω = 1 m/s।$s$::text), null);
  tid := pg_temp.tid('phy1', 8, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$সাম্যাবস্থান থেকে 0.05 m দূরে গতিশক্তি মোট শক্তির কত অংশ — গাণিতিকভাবে দেখাও।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$E = ½kA² = 1 J; U = ½k(0.05)² = 0.25 J; KE = 0.75 J = মোটের 3/4 অংশ।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy1', 8, 1); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি কণার সরণ x = 0.05 sin(4πt + π/6) m।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি কণার সরণ x = 0.05 sin(4πt + π/6) m।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy1', 8, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$দশা কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$কোনো মুহূর্তে কম্পনশীল কণার অবস্থা ও গতির দিক নির্দেশক রাশি (ωt + δ)।$s$::text), null);
  tid := pg_temp.tid('phy1', 8, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$সরল ছন্দিত স্পন্দনে ত্বরণের ঋণাত্মক চিহ্নের তাৎপর্য কী?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ত্বরণ সর্বদা সরণের বিপরীতে, সাম্যাবস্থানের দিকে।$s$::text), null);
  tid := pg_temp.tid('phy1', 8, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$কণার কম্পাঙ্ক, দোলনকাল ও আদি দশা নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ω = 4π → f = 2 Hz, T = 0.5 s, আদি দশা π/6।$s$::text), null);
  tid := pg_temp.tid('phy1', 8, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$t = 0 মুহূর্তে কণার সরণ ও বেগ নির্ণয় করে দেখাও কণাটি কোন দিকে চলছে।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$x = 0.05 sin(π/6) = 0.025 m; v = 0.05×4π cos(π/6) = 0.544 m/s > 0 → ধনাত্মক দিকে (প্রান্তের দিকে) চলছে।$s$::text), null);
end $do$;
