-- HSC Physics 1st paper ch.6: board-standard engine MCQs (bn) + bank snapshots + board-pattern CQs with answers. Numbers checked by code.
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.6.1.t001', pg_temp.tid('phy1', 6, 1), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HP1.6.1.t001","topic":1,"level":1,"vars":{"F":{"set":[16,36,64,100]},"k":{"set":[2,3,4]}},"variants":[{"stems":["দুটি বস্তুর মধ্যে মহাকর্ষ বল {F} N। দূরত্ব {k} গুণ করলে বল কত হবে?"],"answer":"F/k^2","unit":"N","format":"auto","distractors":[{"expr":"F/k","why":"F ∝ 1/r²।"},{"expr":"F*k^2","why":"দূরত্ব বাড়লে বল কমে।"},{"expr":"F","why":"দূরত্বের ওপর নির্ভর করে।"}],"solution":["F ∝ 1/r²।","F′ = {F}/{=k^2} = {=F/k^2} N।"]},{"stems":["দুটি বস্তুর মধ্যে মহাকর্ষ বল {F} N। প্রতিটির ভর {k} গুণ করলে বল কত হবে?"],"answer":"F*k^2","unit":"N","format":"auto","distractors":[{"expr":"F*k","why":"দুটি ভরই বেড়েছে: × {k} × {k}।"},{"expr":"F/k^2","why":"ভর বাড়লে বল বাড়ে।"},{"expr":"2*F*k","why":"F ∝ m₁m₂।"}],"solution":["F ∝ m₁m₂।","F′ = {F}×{=k^2} = {=F*k^2} N।"]}],"concept":["F = Gm₁m₂/r²।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বস্তুর মধ্যে মহাকর্ষ বল 16 N। দূরত্ব 3 গুণ করলে বল কত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"16 N"},{"key":"b","text":"$\\frac{16}{3}$ N"},{"key":"c","text":"$\\frac{16}{9}$ N"},{"key":"d","text":"144 N"}]$j$::jsonb, 'engine:HP1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 1) and not exists (select 1 from questions x where x.body = $j$দুটি বস্তুর মধ্যে মহাকর্ষ বল 16 N। দূরত্ব 3 গুণ করলে বল কত হবে?$j$ and x.source_note = 'engine:HP1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$F ∝ 1/r²।
F′ = 16/9 = $\frac{16}{9}$ N।

অন্যগুলো কেন নয়:
- **ক:** দূরত্বের ওপর নির্ভর করে।
- **খ:** F ∝ 1/r²।
- **ঘ:** দূরত্ব বাড়লে বল কমে।

> F = Gm₁m₂/r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বস্তুর মধ্যে মহাকর্ষ বল 64 N। প্রতিটির ভর 2 গুণ করলে বল কত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"512 N"},{"key":"b","text":"128 N"},{"key":"c","text":"16 N"},{"key":"d","text":"256 N"}]$j$::jsonb, 'engine:HP1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 1) and not exists (select 1 from questions x where x.body = $j$দুটি বস্তুর মধ্যে মহাকর্ষ বল 64 N। প্রতিটির ভর 2 গুণ করলে বল কত হবে?$j$ and x.source_note = 'engine:HP1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F ∝ m₁m₂।
F′ = 64×4 = 256 N।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** দুটি ভরই বেড়েছে: × 2 × 2।
- **গ:** ভর বাড়লে বল বাড়ে।

> F = Gm₁m₂/r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বস্তুর মধ্যে মহাকর্ষ বল 16 N। প্রতিটির ভর 4 গুণ করলে বল কত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"64 N"},{"key":"b","text":"1 N"},{"key":"c","text":"128 N"},{"key":"d","text":"256 N"}]$j$::jsonb, 'engine:HP1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 1) and not exists (select 1 from questions x where x.body = $j$দুটি বস্তুর মধ্যে মহাকর্ষ বল 16 N। প্রতিটির ভর 4 গুণ করলে বল কত হবে?$j$ and x.source_note = 'engine:HP1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F ∝ m₁m₂।
F′ = 16×16 = 256 N।

অন্যগুলো কেন নয়:
- **ক:** দুটি ভরই বেড়েছে: × 4 × 4।
- **খ:** ভর বাড়লে বল বাড়ে।
- **গ:** F ∝ m₁m₂।

> F = Gm₁m₂/r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বস্তুর মধ্যে মহাকর্ষ বল 16 N। প্রতিটির ভর 4 গুণ করলে বল কত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"128 N"},{"key":"b","text":"64 N"},{"key":"c","text":"1 N"},{"key":"d","text":"256 N"}]$j$::jsonb, 'engine:HP1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 1) and not exists (select 1 from questions x where x.body = $j$দুটি বস্তুর মধ্যে মহাকর্ষ বল 16 N। প্রতিটির ভর 4 গুণ করলে বল কত হবে?$j$ and x.source_note = 'engine:HP1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F ∝ m₁m₂।
F′ = 16×16 = 256 N।

অন্যগুলো কেন নয়:
- **ক:** F ∝ m₁m₂।
- **খ:** দুটি ভরই বেড়েছে: × 4 × 4।
- **গ:** ভর বাড়লে বল বাড়ে।

> F = Gm₁m₂/r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বস্তুর মধ্যে মহাকর্ষ বল 100 N। প্রতিটির ভর 4 গুণ করলে বল কত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"1600 N"},{"key":"b","text":"800 N"},{"key":"c","text":"6.25 N"},{"key":"d","text":"400 N"}]$j$::jsonb, 'engine:HP1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 1) and not exists (select 1 from questions x where x.body = $j$দুটি বস্তুর মধ্যে মহাকর্ষ বল 100 N। প্রতিটির ভর 4 গুণ করলে বল কত হবে?$j$ and x.source_note = 'engine:HP1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F ∝ m₁m₂।
F′ = 100×16 = 1600 N।

অন্যগুলো কেন নয়:
- **খ:** F ∝ m₁m₂।
- **গ:** ভর বাড়লে বল বাড়ে।
- **ঘ:** দুটি ভরই বেড়েছে: × 4 × 4।

> F = Gm₁m₂/r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বস্তুর মধ্যে মহাকর্ষ বল 36 N। প্রতিটির ভর 2 গুণ করলে বল কত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"9 N"},{"key":"b","text":"144 N"},{"key":"c","text":"288 N"},{"key":"d","text":"72 N"}]$j$::jsonb, 'engine:HP1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 1) and not exists (select 1 from questions x where x.body = $j$দুটি বস্তুর মধ্যে মহাকর্ষ বল 36 N। প্রতিটির ভর 2 গুণ করলে বল কত হবে?$j$ and x.source_note = 'engine:HP1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F ∝ m₁m₂।
F′ = 36×4 = 144 N।

অন্যগুলো কেন নয়:
- **ক:** ভর বাড়লে বল বাড়ে।
- **গ:** A common slip value — recheck each step.
- **ঘ:** দুটি ভরই বেড়েছে: × 2 × 2।

> F = Gm₁m₂/r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বস্তুর মধ্যে মহাকর্ষ বল 36 N। দূরত্ব 3 গুণ করলে বল কত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"36 N"},{"key":"b","text":"12 N"},{"key":"c","text":"324 N"},{"key":"d","text":"4 N"}]$j$::jsonb, 'engine:HP1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 1) and not exists (select 1 from questions x where x.body = $j$দুটি বস্তুর মধ্যে মহাকর্ষ বল 36 N। দূরত্ব 3 গুণ করলে বল কত হবে?$j$ and x.source_note = 'engine:HP1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F ∝ 1/r²।
F′ = 36/9 = 4 N।

অন্যগুলো কেন নয়:
- **ক:** দূরত্বের ওপর নির্ভর করে।
- **খ:** F ∝ 1/r²।
- **গ:** দূরত্ব বাড়লে বল কমে।

> F = Gm₁m₂/r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বস্তুর মধ্যে মহাকর্ষ বল 64 N। প্রতিটির ভর 2 গুণ করলে বল কত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"512 N"},{"key":"b","text":"16 N"},{"key":"c","text":"256 N"},{"key":"d","text":"128 N"}]$j$::jsonb, 'engine:HP1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 1) and not exists (select 1 from questions x where x.body = $j$দুটি বস্তুর মধ্যে মহাকর্ষ বল 64 N। প্রতিটির ভর 2 গুণ করলে বল কত হবে?$j$ and x.source_note = 'engine:HP1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$F ∝ m₁m₂।
F′ = 64×4 = 256 N।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** ভর বাড়লে বল বাড়ে।
- **ঘ:** দুটি ভরই বেড়েছে: × 2 × 2।

> F = Gm₁m₂/r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বস্তুর মধ্যে মহাকর্ষ বল 100 N। প্রতিটির ভর 4 গুণ করলে বল কত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"400 N"},{"key":"b","text":"800 N"},{"key":"c","text":"6.25 N"},{"key":"d","text":"1600 N"}]$j$::jsonb, 'engine:HP1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 1) and not exists (select 1 from questions x where x.body = $j$দুটি বস্তুর মধ্যে মহাকর্ষ বল 100 N। প্রতিটির ভর 4 গুণ করলে বল কত হবে?$j$ and x.source_note = 'engine:HP1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F ∝ m₁m₂।
F′ = 100×16 = 1600 N।

অন্যগুলো কেন নয়:
- **ক:** দুটি ভরই বেড়েছে: × 4 × 4।
- **খ:** F ∝ m₁m₂।
- **গ:** ভর বাড়লে বল বাড়ে।

> F = Gm₁m₂/r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বস্তুর মধ্যে মহাকর্ষ বল 100 N। দূরত্ব 3 গুণ করলে বল কত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"100 N"},{"key":"b","text":"$\\frac{100}{3}$ N"},{"key":"c","text":"900 N"},{"key":"d","text":"$\\frac{100}{9}$ N"}]$j$::jsonb, 'engine:HP1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 1) and not exists (select 1 from questions x where x.body = $j$দুটি বস্তুর মধ্যে মহাকর্ষ বল 100 N। দূরত্ব 3 গুণ করলে বল কত হবে?$j$ and x.source_note = 'engine:HP1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F ∝ 1/r²।
F′ = 100/9 = $\frac{100}{9}$ N।

অন্যগুলো কেন নয়:
- **ক:** দূরত্বের ওপর নির্ভর করে।
- **খ:** F ∝ 1/r²।
- **গ:** দূরত্ব বাড়লে বল কমে।

> F = Gm₁m₂/r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বস্তুর মধ্যে মহাকর্ষ বল 16 N। দূরত্ব 2 গুণ করলে বল কত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"4 N"},{"key":"b","text":"16 N"},{"key":"c","text":"8 N"},{"key":"d","text":"64 N"}]$j$::jsonb, 'engine:HP1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 1) and not exists (select 1 from questions x where x.body = $j$দুটি বস্তুর মধ্যে মহাকর্ষ বল 16 N। দূরত্ব 2 গুণ করলে বল কত হবে?$j$ and x.source_note = 'engine:HP1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F ∝ 1/r²।
F′ = 16/4 = 4 N।

অন্যগুলো কেন নয়:
- **খ:** দূরত্বের ওপর নির্ভর করে।
- **গ:** F ∝ 1/r²।
- **ঘ:** দূরত্ব বাড়লে বল কমে।

> F = Gm₁m₂/r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বস্তুর মধ্যে মহাকর্ষ বল 16 N। প্রতিটির ভর 4 গুণ করলে বল কত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"1 N"},{"key":"b","text":"256 N"},{"key":"c","text":"128 N"},{"key":"d","text":"64 N"}]$j$::jsonb, 'engine:HP1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 1) and not exists (select 1 from questions x where x.body = $j$দুটি বস্তুর মধ্যে মহাকর্ষ বল 16 N। প্রতিটির ভর 4 গুণ করলে বল কত হবে?$j$ and x.source_note = 'engine:HP1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F ∝ m₁m₂।
F′ = 16×16 = 256 N।

অন্যগুলো কেন নয়:
- **ক:** ভর বাড়লে বল বাড়ে।
- **গ:** F ∝ m₁m₂।
- **ঘ:** দুটি ভরই বেড়েছে: × 4 × 4।

> F = Gm₁m₂/r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বস্তুর মধ্যে মহাকর্ষ বল 36 N। দূরত্ব 3 গুণ করলে বল কত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"324 N"},{"key":"b","text":"36 N"},{"key":"c","text":"4 N"},{"key":"d","text":"12 N"}]$j$::jsonb, 'engine:HP1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 1) and not exists (select 1 from questions x where x.body = $j$দুটি বস্তুর মধ্যে মহাকর্ষ বল 36 N। দূরত্ব 3 গুণ করলে বল কত হবে?$j$ and x.source_note = 'engine:HP1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$F ∝ 1/r²।
F′ = 36/9 = 4 N।

অন্যগুলো কেন নয়:
- **ক:** দূরত্ব বাড়লে বল কমে।
- **খ:** দূরত্বের ওপর নির্ভর করে।
- **ঘ:** F ∝ 1/r²।

> F = Gm₁m₂/r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বস্তুর মধ্যে মহাকর্ষ বল 36 N। প্রতিটির ভর 3 গুণ করলে বল কত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"324 N"},{"key":"b","text":"108 N"},{"key":"c","text":"216 N"},{"key":"d","text":"4 N"}]$j$::jsonb, 'engine:HP1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 1) and not exists (select 1 from questions x where x.body = $j$দুটি বস্তুর মধ্যে মহাকর্ষ বল 36 N। প্রতিটির ভর 3 গুণ করলে বল কত হবে?$j$ and x.source_note = 'engine:HP1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F ∝ m₁m₂।
F′ = 36×9 = 324 N।

অন্যগুলো কেন নয়:
- **খ:** দুটি ভরই বেড়েছে: × 3 × 3।
- **গ:** F ∝ m₁m₂।
- **ঘ:** ভর বাড়লে বল বাড়ে।

> F = Gm₁m₂/r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বস্তুর মধ্যে মহাকর্ষ বল 64 N। দূরত্ব 2 গুণ করলে বল কত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"256 N"},{"key":"b","text":"16 N"},{"key":"c","text":"64 N"},{"key":"d","text":"32 N"}]$j$::jsonb, 'engine:HP1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 1) and not exists (select 1 from questions x where x.body = $j$দুটি বস্তুর মধ্যে মহাকর্ষ বল 64 N। দূরত্ব 2 গুণ করলে বল কত হবে?$j$ and x.source_note = 'engine:HP1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F ∝ 1/r²।
F′ = 64/4 = 16 N।

অন্যগুলো কেন নয়:
- **ক:** দূরত্ব বাড়লে বল কমে।
- **গ:** দূরত্বের ওপর নির্ভর করে।
- **ঘ:** F ∝ 1/r²।

> F = Gm₁m₂/r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বস্তুর মধ্যে মহাকর্ষ বল 100 N। দূরত্ব 3 গুণ করলে বল কত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{100}{3}$ N"},{"key":"b","text":"900 N"},{"key":"c","text":"100 N"},{"key":"d","text":"$\\frac{100}{9}$ N"}]$j$::jsonb, 'engine:HP1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 1) and not exists (select 1 from questions x where x.body = $j$দুটি বস্তুর মধ্যে মহাকর্ষ বল 100 N। দূরত্ব 3 গুণ করলে বল কত হবে?$j$ and x.source_note = 'engine:HP1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F ∝ 1/r²।
F′ = 100/9 = $\frac{100}{9}$ N।

অন্যগুলো কেন নয়:
- **ক:** F ∝ 1/r²।
- **খ:** দূরত্ব বাড়লে বল কমে।
- **গ:** দূরত্বের ওপর নির্ভর করে।

> F = Gm₁m₂/r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বস্তুর মধ্যে মহাকর্ষ বল 36 N। প্রতিটির ভর 3 গুণ করলে বল কত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"324 N"},{"key":"b","text":"4 N"},{"key":"c","text":"108 N"},{"key":"d","text":"216 N"}]$j$::jsonb, 'engine:HP1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 1) and not exists (select 1 from questions x where x.body = $j$দুটি বস্তুর মধ্যে মহাকর্ষ বল 36 N। প্রতিটির ভর 3 গুণ করলে বল কত হবে?$j$ and x.source_note = 'engine:HP1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F ∝ m₁m₂।
F′ = 36×9 = 324 N।

অন্যগুলো কেন নয়:
- **খ:** ভর বাড়লে বল বাড়ে।
- **গ:** দুটি ভরই বেড়েছে: × 3 × 3।
- **ঘ:** F ∝ m₁m₂।

> F = Gm₁m₂/r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বস্তুর মধ্যে মহাকর্ষ বল 64 N। প্রতিটির ভর 4 গুণ করলে বল কত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"256 N"},{"key":"b","text":"1024 N"},{"key":"c","text":"512 N"},{"key":"d","text":"4 N"}]$j$::jsonb, 'engine:HP1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 1) and not exists (select 1 from questions x where x.body = $j$দুটি বস্তুর মধ্যে মহাকর্ষ বল 64 N। প্রতিটির ভর 4 গুণ করলে বল কত হবে?$j$ and x.source_note = 'engine:HP1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F ∝ m₁m₂।
F′ = 64×16 = 1024 N।

অন্যগুলো কেন নয়:
- **ক:** দুটি ভরই বেড়েছে: × 4 × 4।
- **গ:** F ∝ m₁m₂।
- **ঘ:** ভর বাড়লে বল বাড়ে।

> F = Gm₁m₂/r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বস্তুর মধ্যে মহাকর্ষ বল 36 N। দূরত্ব 4 গুণ করলে বল কত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"576 N"},{"key":"b","text":"9 N"},{"key":"c","text":"36 N"},{"key":"d","text":"2.25 N"}]$j$::jsonb, 'engine:HP1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 1) and not exists (select 1 from questions x where x.body = $j$দুটি বস্তুর মধ্যে মহাকর্ষ বল 36 N। দূরত্ব 4 গুণ করলে বল কত হবে?$j$ and x.source_note = 'engine:HP1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F ∝ 1/r²।
F′ = 36/16 = 2.25 N।

অন্যগুলো কেন নয়:
- **ক:** দূরত্ব বাড়লে বল কমে।
- **খ:** F ∝ 1/r²।
- **গ:** দূরত্বের ওপর নির্ভর করে।

> F = Gm₁m₂/r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বস্তুর মধ্যে মহাকর্ষ বল 36 N। দূরত্ব 4 গুণ করলে বল কত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"9 N"},{"key":"b","text":"36 N"},{"key":"c","text":"576 N"},{"key":"d","text":"2.25 N"}]$j$::jsonb, 'engine:HP1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 1) and not exists (select 1 from questions x where x.body = $j$দুটি বস্তুর মধ্যে মহাকর্ষ বল 36 N। দূরত্ব 4 গুণ করলে বল কত হবে?$j$ and x.source_note = 'engine:HP1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F ∝ 1/r²।
F′ = 36/16 = 2.25 N।

অন্যগুলো কেন নয়:
- **ক:** F ∝ 1/r²।
- **খ:** দূরত্বের ওপর নির্ভর করে।
- **গ:** দূরত্ব বাড়লে বল কমে।

> F = Gm₁m₂/r²।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.6.2.t001', pg_temp.tid('phy1', 6, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.6.2.t001","topic":2,"level":2,"vars":{"k":{"set":[1,2,3]}},"variants":[{"stems":["পৃথিবীর ব্যাসার্ধ R। পৃষ্ঠ থেকে {k}R উচ্চতায় অভিকর্ষজ ত্বরণ পৃষ্ঠের কত গুণ?"],"answer":"1/(k+1)^2","format":"frac","distractors":[{"expr":"1/k^2","why":"কেন্দ্র থেকে দূরত্ব R + {k}R = {=k+1}R।"},{"expr":"1/(k+1)","why":"g ∝ 1/r²।"},{"expr":"(k+1)^2","why":"উচ্চতায় g কমে।"}],"solution":["g′ = g R²/(R + h)² = g/({=k+1})²।","= {=1/(k+1)^2|frac} g।"]},{"stems":["পৃথিবীর কেন্দ্র থেকে R/{=k+1} দূরত্বে (পৃথিবীর ভেতরে) অভিকর্ষজ ত্বরণ পৃষ্ঠের কত গুণ?"],"answer":"1/(k+1)","format":"frac","distractors":[{"expr":"1/(k+1)^2","why":"ভেতরে g ∝ r (বর্গ নয়)।"},{"expr":"(k+1)^2","why":"ভেতরে গেলে g কমে।"},{"expr":"k+1","why":"g′ = g(r/R)।"}],"solution":["ভূপৃষ্ঠের নিচে g′ = g × r/R।","= g/{=k+1}।"]}],"concept":["উচ্চতায় g′ = gR²/(R+h)²; গভীরতায় g′ = g(1 − d/R)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পৃথিবীর ব্যাসার্ধ R। পৃষ্ঠ থেকে 1R উচ্চতায় অভিকর্ষজ ত্বরণ পৃষ্ঠের কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"1"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"$\\frac{1}{4}$"}]$j$::jsonb, 'engine:HP1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$পৃথিবীর ব্যাসার্ধ R। পৃষ্ঠ থেকে 1R উচ্চতায় অভিকর্ষজ ত্বরণ পৃষ্ঠের কত গুণ?$j$ and x.source_note = 'engine:HP1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$g′ = g R²/(R + h)² = g/(2)²।
= $\frac{1}{4}$ g।

অন্যগুলো কেন নয়:
- **ক:** উচ্চতায় g কমে।
- **খ:** কেন্দ্র থেকে দূরত্ব R + 1R = 2R।
- **গ:** g ∝ 1/r²।

> উচ্চতায় g′ = gR²/(R+h)²; গভীরতায় g′ = g(1 − d/R)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পৃথিবীর কেন্দ্র থেকে R/3 দূরত্বে (পৃথিবীর ভেতরে) অভিকর্ষজ ত্বরণ পৃষ্ঠের কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9"},{"key":"b","text":"$\\frac{1}{3}$"},{"key":"c","text":"$\\frac{1}{9}$"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HP1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$পৃথিবীর কেন্দ্র থেকে R/3 দূরত্বে (পৃথিবীর ভেতরে) অভিকর্ষজ ত্বরণ পৃষ্ঠের কত গুণ?$j$ and x.source_note = 'engine:HP1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ভূপৃষ্ঠের নিচে g′ = g × r/R।
= g/3।

অন্যগুলো কেন নয়:
- **ক:** ভেতরে গেলে g কমে।
- **গ:** ভেতরে g ∝ r (বর্গ নয়)।
- **ঘ:** g′ = g(r/R)।

> উচ্চতায় g′ = gR²/(R+h)²; গভীরতায় g′ = g(1 − d/R)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পৃথিবীর কেন্দ্র থেকে R/4 দূরত্বে (পৃথিবীর ভেতরে) অভিকর্ষজ ত্বরণ পৃষ্ঠের কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"4"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"$\\frac{1}{4}$"}]$j$::jsonb, 'engine:HP1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$পৃথিবীর কেন্দ্র থেকে R/4 দূরত্বে (পৃথিবীর ভেতরে) অভিকর্ষজ ত্বরণ পৃষ্ঠের কত গুণ?$j$ and x.source_note = 'engine:HP1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ভূপৃষ্ঠের নিচে g′ = g × r/R।
= g/4।

অন্যগুলো কেন নয়:
- **ক:** ভেতরে গেলে g কমে।
- **খ:** g′ = g(r/R)।
- **গ:** A common slip value — recheck each step.

> উচ্চতায় g′ = gR²/(R+h)²; গভীরতায় g′ = g(1 − d/R)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পৃথিবীর কেন্দ্র থেকে R/2 দূরত্বে (পৃথিবীর ভেতরে) অভিকর্ষজ ত্বরণ পৃষ্ঠের কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{4}$"},{"key":"b","text":"2"},{"key":"c","text":"4"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb, 'engine:HP1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$পৃথিবীর কেন্দ্র থেকে R/2 দূরত্বে (পৃথিবীর ভেতরে) অভিকর্ষজ ত্বরণ পৃষ্ঠের কত গুণ?$j$ and x.source_note = 'engine:HP1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ভূপৃষ্ঠের নিচে g′ = g × r/R।
= g/2।

অন্যগুলো কেন নয়:
- **ক:** ভেতরে g ∝ r (বর্গ নয়)।
- **খ:** g′ = g(r/R)।
- **গ:** ভেতরে গেলে g কমে।

> উচ্চতায় g′ = gR²/(R+h)²; গভীরতায় g′ = g(1 − d/R)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পৃথিবীর ব্যাসার্ধ R। পৃষ্ঠ থেকে 2R উচ্চতায় অভিকর্ষজ ত্বরণ পৃষ্ঠের কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{3}$"},{"key":"b","text":"$\\frac{1}{4}$"},{"key":"c","text":"9"},{"key":"d","text":"$\\frac{1}{9}$"}]$j$::jsonb, 'engine:HP1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$পৃথিবীর ব্যাসার্ধ R। পৃষ্ঠ থেকে 2R উচ্চতায় অভিকর্ষজ ত্বরণ পৃষ্ঠের কত গুণ?$j$ and x.source_note = 'engine:HP1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$g′ = g R²/(R + h)² = g/(3)²।
= $\frac{1}{9}$ g।

অন্যগুলো কেন নয়:
- **ক:** g ∝ 1/r²।
- **খ:** কেন্দ্র থেকে দূরত্ব R + 2R = 3R।
- **গ:** উচ্চতায় g কমে।

> উচ্চতায় g′ = gR²/(R+h)²; গভীরতায় g′ = g(1 − d/R)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পৃথিবীর ব্যাসার্ধ R। পৃষ্ঠ থেকে 1R উচ্চতায় অভিকর্ষজ ত্বরণ পৃষ্ঠের কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{4}$"},{"key":"b","text":"4"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HP1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$পৃথিবীর ব্যাসার্ধ R। পৃষ্ঠ থেকে 1R উচ্চতায় অভিকর্ষজ ত্বরণ পৃষ্ঠের কত গুণ?$j$ and x.source_note = 'engine:HP1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$g′ = g R²/(R + h)² = g/(2)²।
= $\frac{1}{4}$ g।

অন্যগুলো কেন নয়:
- **খ:** উচ্চতায় g কমে।
- **গ:** g ∝ 1/r²।
- **ঘ:** কেন্দ্র থেকে দূরত্ব R + 1R = 2R।

> উচ্চতায় g′ = gR²/(R+h)²; গভীরতায় g′ = g(1 − d/R)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পৃথিবীর কেন্দ্র থেকে R/4 দূরত্বে (পৃথিবীর ভেতরে) অভিকর্ষজ ত্বরণ পৃষ্ঠের কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{4}$"},{"key":"b","text":"4"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:HP1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$পৃথিবীর কেন্দ্র থেকে R/4 দূরত্বে (পৃথিবীর ভেতরে) অভিকর্ষজ ত্বরণ পৃষ্ঠের কত গুণ?$j$ and x.source_note = 'engine:HP1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ভূপৃষ্ঠের নিচে g′ = g × r/R।
= g/4।

অন্যগুলো কেন নয়:
- **খ:** g′ = g(r/R)।
- **গ:** A common slip value — recheck each step.
- **ঘ:** ভেতরে গেলে g কমে।

> উচ্চতায় g′ = gR²/(R+h)²; গভীরতায় g′ = g(1 − d/R)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পৃথিবীর কেন্দ্র থেকে R/2 দূরত্বে (পৃথিবীর ভেতরে) অভিকর্ষজ ত্বরণ পৃষ্ঠের কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"2"},{"key":"d","text":"$\\frac{1}{4}$"}]$j$::jsonb, 'engine:HP1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$পৃথিবীর কেন্দ্র থেকে R/2 দূরত্বে (পৃথিবীর ভেতরে) অভিকর্ষজ ত্বরণ পৃষ্ঠের কত গুণ?$j$ and x.source_note = 'engine:HP1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ভূপৃষ্ঠের নিচে g′ = g × r/R।
= g/2।

অন্যগুলো কেন নয়:
- **ক:** ভেতরে গেলে g কমে।
- **গ:** g′ = g(r/R)।
- **ঘ:** ভেতরে g ∝ r (বর্গ নয়)।

> উচ্চতায় g′ = gR²/(R+h)²; গভীরতায় g′ = g(1 − d/R)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পৃথিবীর কেন্দ্র থেকে R/2 দূরত্বে (পৃথিবীর ভেতরে) অভিকর্ষজ ত্বরণ পৃষ্ঠের কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"4"},{"key":"c","text":"$\\frac{1}{4}$"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb, 'engine:HP1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$পৃথিবীর কেন্দ্র থেকে R/2 দূরত্বে (পৃথিবীর ভেতরে) অভিকর্ষজ ত্বরণ পৃষ্ঠের কত গুণ?$j$ and x.source_note = 'engine:HP1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ভূপৃষ্ঠের নিচে g′ = g × r/R।
= g/2।

অন্যগুলো কেন নয়:
- **ক:** g′ = g(r/R)।
- **খ:** ভেতরে গেলে g কমে।
- **গ:** ভেতরে g ∝ r (বর্গ নয়)।

> উচ্চতায় g′ = gR²/(R+h)²; গভীরতায় g′ = g(1 − d/R)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পৃথিবীর ব্যাসার্ধ R। পৃষ্ঠ থেকে 2R উচ্চতায় অভিকর্ষজ ত্বরণ পৃষ্ঠের কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{4}$"},{"key":"b","text":"9"},{"key":"c","text":"$\\frac{1}{9}$"},{"key":"d","text":"$\\frac{1}{3}$"}]$j$::jsonb, 'engine:HP1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$পৃথিবীর ব্যাসার্ধ R। পৃষ্ঠ থেকে 2R উচ্চতায় অভিকর্ষজ ত্বরণ পৃষ্ঠের কত গুণ?$j$ and x.source_note = 'engine:HP1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$g′ = g R²/(R + h)² = g/(3)²।
= $\frac{1}{9}$ g।

অন্যগুলো কেন নয়:
- **ক:** কেন্দ্র থেকে দূরত্ব R + 2R = 3R।
- **খ:** উচ্চতায় g কমে।
- **ঘ:** g ∝ 1/r²।

> উচ্চতায় g′ = gR²/(R+h)²; গভীরতায় g′ = g(1 − d/R)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পৃথিবীর ব্যাসার্ধ R। পৃষ্ঠ থেকে 1R উচ্চতায় অভিকর্ষজ ত্বরণ পৃষ্ঠের কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{4}$"},{"key":"b","text":"1"},{"key":"c","text":"4"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb, 'engine:HP1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$পৃথিবীর ব্যাসার্ধ R। পৃষ্ঠ থেকে 1R উচ্চতায় অভিকর্ষজ ত্বরণ পৃষ্ঠের কত গুণ?$j$ and x.source_note = 'engine:HP1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$g′ = g R²/(R + h)² = g/(2)²।
= $\frac{1}{4}$ g।

অন্যগুলো কেন নয়:
- **খ:** কেন্দ্র থেকে দূরত্ব R + 1R = 2R।
- **গ:** উচ্চতায় g কমে।
- **ঘ:** g ∝ 1/r²।

> উচ্চতায় g′ = gR²/(R+h)²; গভীরতায় g′ = g(1 − d/R)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পৃথিবীর ব্যাসার্ধ R। পৃষ্ঠ থেকে 2R উচ্চতায় অভিকর্ষজ ত্বরণ পৃষ্ঠের কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{3}$"},{"key":"b","text":"9"},{"key":"c","text":"$\\frac{1}{9}$"},{"key":"d","text":"$\\frac{1}{4}$"}]$j$::jsonb, 'engine:HP1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$পৃথিবীর ব্যাসার্ধ R। পৃষ্ঠ থেকে 2R উচ্চতায় অভিকর্ষজ ত্বরণ পৃষ্ঠের কত গুণ?$j$ and x.source_note = 'engine:HP1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$g′ = g R²/(R + h)² = g/(3)²।
= $\frac{1}{9}$ g।

অন্যগুলো কেন নয়:
- **ক:** g ∝ 1/r²।
- **খ:** উচ্চতায় g কমে।
- **ঘ:** কেন্দ্র থেকে দূরত্ব R + 2R = 3R।

> উচ্চতায় g′ = gR²/(R+h)²; গভীরতায় g′ = g(1 − d/R)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পৃথিবীর কেন্দ্র থেকে R/2 দূরত্বে (পৃথিবীর ভেতরে) অভিকর্ষজ ত্বরণ পৃষ্ঠের কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"$\\frac{1}{4}$"},{"key":"c","text":"2"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb, 'engine:HP1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$পৃথিবীর কেন্দ্র থেকে R/2 দূরত্বে (পৃথিবীর ভেতরে) অভিকর্ষজ ত্বরণ পৃষ্ঠের কত গুণ?$j$ and x.source_note = 'engine:HP1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ভূপৃষ্ঠের নিচে g′ = g × r/R।
= g/2।

অন্যগুলো কেন নয়:
- **ক:** ভেতরে গেলে g কমে।
- **খ:** ভেতরে g ∝ r (বর্গ নয়)।
- **গ:** g′ = g(r/R)।

> উচ্চতায় g′ = gR²/(R+h)²; গভীরতায় g′ = g(1 − d/R)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পৃথিবীর কেন্দ্র থেকে R/4 দূরত্বে (পৃথিবীর ভেতরে) অভিকর্ষজ ত্বরণ পৃষ্ঠের কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"$\\frac{1}{4}$"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:HP1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$পৃথিবীর কেন্দ্র থেকে R/4 দূরত্বে (পৃথিবীর ভেতরে) অভিকর্ষজ ত্বরণ পৃষ্ঠের কত গুণ?$j$ and x.source_note = 'engine:HP1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ভূপৃষ্ঠের নিচে g′ = g × r/R।
= g/4।

অন্যগুলো কেন নয়:
- **ক:** g′ = g(r/R)।
- **গ:** A common slip value — recheck each step.
- **ঘ:** ভেতরে গেলে g কমে।

> উচ্চতায় g′ = gR²/(R+h)²; গভীরতায় g′ = g(1 − d/R)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পৃথিবীর ব্যাসার্ধ R। পৃষ্ঠ থেকে 1R উচ্চতায় অভিকর্ষজ ত্বরণ পৃষ্ঠের কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"1"},{"key":"d","text":"$\\frac{1}{4}$"}]$j$::jsonb, 'engine:HP1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$পৃথিবীর ব্যাসার্ধ R। পৃষ্ঠ থেকে 1R উচ্চতায় অভিকর্ষজ ত্বরণ পৃষ্ঠের কত গুণ?$j$ and x.source_note = 'engine:HP1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$g′ = g R²/(R + h)² = g/(2)²।
= $\frac{1}{4}$ g।

অন্যগুলো কেন নয়:
- **ক:** উচ্চতায় g কমে।
- **খ:** g ∝ 1/r²।
- **গ:** কেন্দ্র থেকে দূরত্ব R + 1R = 2R।

> উচ্চতায় g′ = gR²/(R+h)²; গভীরতায় g′ = g(1 − d/R)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পৃথিবীর ব্যাসার্ধ R। পৃষ্ঠ থেকে 1R উচ্চতায় অভিকর্ষজ ত্বরণ পৃষ্ঠের কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"$\\frac{1}{4}$"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HP1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$পৃথিবীর ব্যাসার্ধ R। পৃষ্ঠ থেকে 1R উচ্চতায় অভিকর্ষজ ত্বরণ পৃষ্ঠের কত গুণ?$j$ and x.source_note = 'engine:HP1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$g′ = g R²/(R + h)² = g/(2)²।
= $\frac{1}{4}$ g।

অন্যগুলো কেন নয়:
- **ক:** কেন্দ্র থেকে দূরত্ব R + 1R = 2R।
- **খ:** g ∝ 1/r²।
- **ঘ:** উচ্চতায় g কমে।

> উচ্চতায় g′ = gR²/(R+h)²; গভীরতায় g′ = g(1 − d/R)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পৃথিবীর কেন্দ্র থেকে R/4 দূরত্বে (পৃথিবীর ভেতরে) অভিকর্ষজ ত্বরণ পৃষ্ঠের কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"4"},{"key":"c","text":"$\\frac{1}{4}$"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb, 'engine:HP1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$পৃথিবীর কেন্দ্র থেকে R/4 দূরত্বে (পৃথিবীর ভেতরে) অভিকর্ষজ ত্বরণ পৃষ্ঠের কত গুণ?$j$ and x.source_note = 'engine:HP1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ভূপৃষ্ঠের নিচে g′ = g × r/R।
= g/4।

অন্যগুলো কেন নয়:
- **ক:** ভেতরে গেলে g কমে।
- **খ:** g′ = g(r/R)।
- **ঘ:** A common slip value — recheck each step.

> উচ্চতায় g′ = gR²/(R+h)²; গভীরতায় g′ = g(1 − d/R)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পৃথিবীর কেন্দ্র থেকে R/3 দূরত্বে (পৃথিবীর ভেতরে) অভিকর্ষজ ত্বরণ পৃষ্ঠের কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{9}$"},{"key":"b","text":"3"},{"key":"c","text":"$\\frac{1}{3}$"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:HP1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$পৃথিবীর কেন্দ্র থেকে R/3 দূরত্বে (পৃথিবীর ভেতরে) অভিকর্ষজ ত্বরণ পৃষ্ঠের কত গুণ?$j$ and x.source_note = 'engine:HP1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ভূপৃষ্ঠের নিচে g′ = g × r/R।
= g/3।

অন্যগুলো কেন নয়:
- **ক:** ভেতরে g ∝ r (বর্গ নয়)।
- **খ:** g′ = g(r/R)।
- **ঘ:** ভেতরে গেলে g কমে।

> উচ্চতায় g′ = gR²/(R+h)²; গভীরতায় g′ = g(1 − d/R)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পৃথিবীর কেন্দ্র থেকে R/2 দূরত্বে (পৃথিবীর ভেতরে) অভিকর্ষজ ত্বরণ পৃষ্ঠের কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{4}$"},{"key":"b","text":"4"},{"key":"c","text":"2"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb, 'engine:HP1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$পৃথিবীর কেন্দ্র থেকে R/2 দূরত্বে (পৃথিবীর ভেতরে) অভিকর্ষজ ত্বরণ পৃষ্ঠের কত গুণ?$j$ and x.source_note = 'engine:HP1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ভূপৃষ্ঠের নিচে g′ = g × r/R।
= g/2।

অন্যগুলো কেন নয়:
- **ক:** ভেতরে g ∝ r (বর্গ নয়)।
- **খ:** ভেতরে গেলে g কমে।
- **গ:** g′ = g(r/R)।

> উচ্চতায় g′ = gR²/(R+h)²; গভীরতায় g′ = g(1 − d/R)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পৃথিবীর কেন্দ্র থেকে R/2 দূরত্বে (পৃথিবীর ভেতরে) অভিকর্ষজ ত্বরণ পৃষ্ঠের কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{2}$"},{"key":"b","text":"2"},{"key":"c","text":"$\\frac{1}{4}$"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HP1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$পৃথিবীর কেন্দ্র থেকে R/2 দূরত্বে (পৃথিবীর ভেতরে) অভিকর্ষজ ত্বরণ পৃষ্ঠের কত গুণ?$j$ and x.source_note = 'engine:HP1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ভূপৃষ্ঠের নিচে g′ = g × r/R।
= g/2।

অন্যগুলো কেন নয়:
- **খ:** g′ = g(r/R)।
- **গ:** ভেতরে g ∝ r (বর্গ নয়)।
- **ঘ:** ভেতরে গেলে g কমে।

> উচ্চতায় g′ = gR²/(R+h)²; গভীরতায় g′ = g(1 − d/R)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.6.4.t001', pg_temp.tid('phy1', 6, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.6.4.t001","topic":4,"level":2,"vars":{"k":{"set":[2,3,4]}},"variants":[{"stems":["কোনো গ্রহের ভর পৃথিবীর {=k*k} গুণ ও ব্যাসার্ধ {k} গুণ হলে সেখানে মুক্তিবেগ পৃথিবীর কত গুণ?"],"answer_text":"$\\sqrt{{k}}$ গুণ","distractors":[{"text":"{k} গুণ","why":"vₑ = √(2GM/R) ∝ √(M/R) = √{k}।"},{"text":"{=k*k} গুণ","why":"বর্গমূল নাও।"},{"text":"1 গুণ","why":"M/R = {k}।"}],"solution":["vₑ ∝ √(M/R) = √({=k*k}/{k}) = √{k}।"]}],"concept":["মুক্তিবেগ vₑ = √(2GM/R) = √(2gR) ≈ 11.2 km/s।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্রহের ভর পৃথিবীর 9 গুণ ও ব্যাসার্ধ 3 গুণ হলে সেখানে মুক্তিবেগ পৃথিবীর কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9 গুণ"},{"key":"b","text":"$\\sqrt{3}$ গুণ"},{"key":"c","text":"1 গুণ"},{"key":"d","text":"3 গুণ"}]$j$::jsonb, 'engine:HP1.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 4) and not exists (select 1 from questions x where x.body = $j$কোনো গ্রহের ভর পৃথিবীর 9 গুণ ও ব্যাসার্ধ 3 গুণ হলে সেখানে মুক্তিবেগ পৃথিবীর কত গুণ?$j$ and x.source_note = 'engine:HP1.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$vₑ ∝ √(M/R) = √(9/3) = √3।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নাও।
- **গ:** M/R = 3।
- **ঘ:** vₑ = √(2GM/R) ∝ √(M/R) = √3।

> মুক্তিবেগ vₑ = √(2GM/R) = √(2gR) ≈ 11.2 km/s।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্রহের ভর পৃথিবীর 9 গুণ ও ব্যাসার্ধ 3 গুণ হলে সেখানে মুক্তিবেগ পৃথিবীর কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 গুণ"},{"key":"b","text":"$\\sqrt{3}$ গুণ"},{"key":"c","text":"9 গুণ"},{"key":"d","text":"3 গুণ"}]$j$::jsonb, 'engine:HP1.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 4) and not exists (select 1 from questions x where x.body = $j$কোনো গ্রহের ভর পৃথিবীর 9 গুণ ও ব্যাসার্ধ 3 গুণ হলে সেখানে মুক্তিবেগ পৃথিবীর কত গুণ?$j$ and x.source_note = 'engine:HP1.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$vₑ ∝ √(M/R) = √(9/3) = √3।

অন্যগুলো কেন নয়:
- **ক:** M/R = 3।
- **গ:** বর্গমূল নাও।
- **ঘ:** vₑ = √(2GM/R) ∝ √(M/R) = √3।

> মুক্তিবেগ vₑ = √(2GM/R) = √(2gR) ≈ 11.2 km/s।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্রহের ভর পৃথিবীর 16 গুণ ও ব্যাসার্ধ 4 গুণ হলে সেখানে মুক্তিবেগ পৃথিবীর কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\sqrt{4}$ গুণ"},{"key":"b","text":"4 গুণ"},{"key":"c","text":"16 গুণ"},{"key":"d","text":"1 গুণ"}]$j$::jsonb, 'engine:HP1.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 4) and not exists (select 1 from questions x where x.body = $j$কোনো গ্রহের ভর পৃথিবীর 16 গুণ ও ব্যাসার্ধ 4 গুণ হলে সেখানে মুক্তিবেগ পৃথিবীর কত গুণ?$j$ and x.source_note = 'engine:HP1.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$vₑ ∝ √(M/R) = √(16/4) = √4।

অন্যগুলো কেন নয়:
- **খ:** vₑ = √(2GM/R) ∝ √(M/R) = √4।
- **গ:** বর্গমূল নাও।
- **ঘ:** M/R = 4।

> মুক্তিবেগ vₑ = √(2GM/R) = √(2gR) ≈ 11.2 km/s।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্রহের ভর পৃথিবীর 4 গুণ ও ব্যাসার্ধ 2 গুণ হলে সেখানে মুক্তিবেগ পৃথিবীর কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 গুণ"},{"key":"b","text":"$\\sqrt{2}$ গুণ"},{"key":"c","text":"2 গুণ"},{"key":"d","text":"1 গুণ"}]$j$::jsonb, 'engine:HP1.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 4) and not exists (select 1 from questions x where x.body = $j$কোনো গ্রহের ভর পৃথিবীর 4 গুণ ও ব্যাসার্ধ 2 গুণ হলে সেখানে মুক্তিবেগ পৃথিবীর কত গুণ?$j$ and x.source_note = 'engine:HP1.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$vₑ ∝ √(M/R) = √(4/2) = √2।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নাও।
- **গ:** vₑ = √(2GM/R) ∝ √(M/R) = √2।
- **ঘ:** M/R = 2।

> মুক্তিবেগ vₑ = √(2GM/R) = √(2gR) ≈ 11.2 km/s।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্রহের ভর পৃথিবীর 4 গুণ ও ব্যাসার্ধ 2 গুণ হলে সেখানে মুক্তিবেগ পৃথিবীর কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 গুণ"},{"key":"b","text":"4 গুণ"},{"key":"c","text":"$\\sqrt{2}$ গুণ"},{"key":"d","text":"2 গুণ"}]$j$::jsonb, 'engine:HP1.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 4) and not exists (select 1 from questions x where x.body = $j$কোনো গ্রহের ভর পৃথিবীর 4 গুণ ও ব্যাসার্ধ 2 গুণ হলে সেখানে মুক্তিবেগ পৃথিবীর কত গুণ?$j$ and x.source_note = 'engine:HP1.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$vₑ ∝ √(M/R) = √(4/2) = √2।

অন্যগুলো কেন নয়:
- **ক:** M/R = 2।
- **খ:** বর্গমূল নাও।
- **ঘ:** vₑ = √(2GM/R) ∝ √(M/R) = √2।

> মুক্তিবেগ vₑ = √(2GM/R) = √(2gR) ≈ 11.2 km/s।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্রহের ভর পৃথিবীর 4 গুণ ও ব্যাসার্ধ 2 গুণ হলে সেখানে মুক্তিবেগ পৃথিবীর কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\sqrt{2}$ গুণ"},{"key":"b","text":"4 গুণ"},{"key":"c","text":"1 গুণ"},{"key":"d","text":"2 গুণ"}]$j$::jsonb, 'engine:HP1.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 4) and not exists (select 1 from questions x where x.body = $j$কোনো গ্রহের ভর পৃথিবীর 4 গুণ ও ব্যাসার্ধ 2 গুণ হলে সেখানে মুক্তিবেগ পৃথিবীর কত গুণ?$j$ and x.source_note = 'engine:HP1.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$vₑ ∝ √(M/R) = √(4/2) = √2।

অন্যগুলো কেন নয়:
- **খ:** বর্গমূল নাও।
- **গ:** M/R = 2।
- **ঘ:** vₑ = √(2GM/R) ∝ √(M/R) = √2।

> মুক্তিবেগ vₑ = √(2GM/R) = √(2gR) ≈ 11.2 km/s।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্রহের ভর পৃথিবীর 9 গুণ ও ব্যাসার্ধ 3 গুণ হলে সেখানে মুক্তিবেগ পৃথিবীর কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9 গুণ"},{"key":"b","text":"1 গুণ"},{"key":"c","text":"3 গুণ"},{"key":"d","text":"$\\sqrt{3}$ গুণ"}]$j$::jsonb, 'engine:HP1.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 4) and not exists (select 1 from questions x where x.body = $j$কোনো গ্রহের ভর পৃথিবীর 9 গুণ ও ব্যাসার্ধ 3 গুণ হলে সেখানে মুক্তিবেগ পৃথিবীর কত গুণ?$j$ and x.source_note = 'engine:HP1.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$vₑ ∝ √(M/R) = √(9/3) = √3।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নাও।
- **খ:** M/R = 3।
- **গ:** vₑ = √(2GM/R) ∝ √(M/R) = √3।

> মুক্তিবেগ vₑ = √(2GM/R) = √(2gR) ≈ 11.2 km/s।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্রহের ভর পৃথিবীর 4 গুণ ও ব্যাসার্ধ 2 গুণ হলে সেখানে মুক্তিবেগ পৃথিবীর কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 গুণ"},{"key":"b","text":"$\\sqrt{2}$ গুণ"},{"key":"c","text":"2 গুণ"},{"key":"d","text":"4 গুণ"}]$j$::jsonb, 'engine:HP1.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 4) and not exists (select 1 from questions x where x.body = $j$কোনো গ্রহের ভর পৃথিবীর 4 গুণ ও ব্যাসার্ধ 2 গুণ হলে সেখানে মুক্তিবেগ পৃথিবীর কত গুণ?$j$ and x.source_note = 'engine:HP1.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$vₑ ∝ √(M/R) = √(4/2) = √2।

অন্যগুলো কেন নয়:
- **ক:** M/R = 2।
- **গ:** vₑ = √(2GM/R) ∝ √(M/R) = √2।
- **ঘ:** বর্গমূল নাও।

> মুক্তিবেগ vₑ = √(2GM/R) = √(2gR) ≈ 11.2 km/s।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্রহের ভর পৃথিবীর 4 গুণ ও ব্যাসার্ধ 2 গুণ হলে সেখানে মুক্তিবেগ পৃথিবীর কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 গুণ"},{"key":"b","text":"4 গুণ"},{"key":"c","text":"$\\sqrt{2}$ গুণ"},{"key":"d","text":"1 গুণ"}]$j$::jsonb, 'engine:HP1.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 4) and not exists (select 1 from questions x where x.body = $j$কোনো গ্রহের ভর পৃথিবীর 4 গুণ ও ব্যাসার্ধ 2 গুণ হলে সেখানে মুক্তিবেগ পৃথিবীর কত গুণ?$j$ and x.source_note = 'engine:HP1.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$vₑ ∝ √(M/R) = √(4/2) = √2।

অন্যগুলো কেন নয়:
- **ক:** vₑ = √(2GM/R) ∝ √(M/R) = √2।
- **খ:** বর্গমূল নাও।
- **ঘ:** M/R = 2।

> মুক্তিবেগ vₑ = √(2GM/R) = √(2gR) ≈ 11.2 km/s।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্রহের ভর পৃথিবীর 9 গুণ ও ব্যাসার্ধ 3 গুণ হলে সেখানে মুক্তিবেগ পৃথিবীর কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9 গুণ"},{"key":"b","text":"$\\sqrt{3}$ গুণ"},{"key":"c","text":"3 গুণ"},{"key":"d","text":"1 গুণ"}]$j$::jsonb, 'engine:HP1.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 4) and not exists (select 1 from questions x where x.body = $j$কোনো গ্রহের ভর পৃথিবীর 9 গুণ ও ব্যাসার্ধ 3 গুণ হলে সেখানে মুক্তিবেগ পৃথিবীর কত গুণ?$j$ and x.source_note = 'engine:HP1.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$vₑ ∝ √(M/R) = √(9/3) = √3।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নাও।
- **গ:** vₑ = √(2GM/R) ∝ √(M/R) = √3।
- **ঘ:** M/R = 3।

> মুক্তিবেগ vₑ = √(2GM/R) = √(2gR) ≈ 11.2 km/s।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.6.5.t001', pg_temp.tid('phy1', 6, 5), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.6.5.t001","topic":5,"level":2,"vars":{"k":{"set":[4,9,16]}},"variants":[{"stems":["দুটি উপগ্রহের কক্ষপথের ব্যাসার্ধের অনুপাত {k} : 1। এদের পর্যায়কালের অনুপাত কত?"],"answer_text":"{=k*sqrt(k)} : 1","distractors":[{"text":"{k} : 1","why":"T² ∝ r³ → T ∝ r^(3/2)।"},{"text":"{=k*k} : 1","why":"T ∝ r^1.5।"},{"text":"{=sqrt(k)} : 1","why":"T ∝ r^(3/2)।"}],"solution":["কেপলার: T² ∝ r³।","T₁/T₂ = {k}^(3/2) = {=k*sqrt(k)}।"]},{"stems":["দুটি উপগ্রহের কক্ষপথের ব্যাসার্ধের অনুপাত {k} : 1। এদের কক্ষীয় বেগের অনুপাত কত?"],"answer_text":"1 : {=sqrt(k)}","distractors":[{"text":"{=sqrt(k)} : 1","why":"দূরের উপগ্রহ ধীরে চলে: v ∝ 1/√r।"},{"text":"1 : {k}","why":"v ∝ 1/√r।"},{"text":"1 : 1","why":"v = √(GM/r)।"}],"solution":["v = √(GM/r) ∝ 1/√r।","v₁ : v₂ = 1 : √{k} = 1 : {=sqrt(k)}।"]}],"concept":["v = √(GM/r), T = 2πr/v; T² ∝ r³।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি উপগ্রহের কক্ষপথের ব্যাসার্ধের অনুপাত 16 : 1। এদের কক্ষীয় বেগের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 : 1"},{"key":"b","text":"1 : 4"},{"key":"c","text":"1 : 16"},{"key":"d","text":"1 : 1"}]$j$::jsonb, 'engine:HP1.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$দুটি উপগ্রহের কক্ষপথের ব্যাসার্ধের অনুপাত 16 : 1। এদের কক্ষীয় বেগের অনুপাত কত?$j$ and x.source_note = 'engine:HP1.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v = √(GM/r) ∝ 1/√r।
v₁ : v₂ = 1 : √16 = 1 : 4।

অন্যগুলো কেন নয়:
- **ক:** দূরের উপগ্রহ ধীরে চলে: v ∝ 1/√r।
- **গ:** v ∝ 1/√r।
- **ঘ:** v = √(GM/r)।

> v = √(GM/r), T = 2πr/v; T² ∝ r³।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি উপগ্রহের কক্ষপথের ব্যাসার্ধের অনুপাত 16 : 1। এদের পর্যায়কালের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"64 : 1"},{"key":"b","text":"4 : 1"},{"key":"c","text":"16 : 1"},{"key":"d","text":"256 : 1"}]$j$::jsonb, 'engine:HP1.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$দুটি উপগ্রহের কক্ষপথের ব্যাসার্ধের অনুপাত 16 : 1। এদের পর্যায়কালের অনুপাত কত?$j$ and x.source_note = 'engine:HP1.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$কেপলার: T² ∝ r³।
T₁/T₂ = 16^(3/2) = 64।

অন্যগুলো কেন নয়:
- **খ:** T ∝ r^(3/2)।
- **গ:** T² ∝ r³ → T ∝ r^(3/2)।
- **ঘ:** T ∝ r^1.5।

> v = √(GM/r), T = 2πr/v; T² ∝ r³।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি উপগ্রহের কক্ষপথের ব্যাসার্ধের অনুপাত 4 : 1। এদের পর্যায়কালের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16 : 1"},{"key":"b","text":"2 : 1"},{"key":"c","text":"8 : 1"},{"key":"d","text":"4 : 1"}]$j$::jsonb, 'engine:HP1.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$দুটি উপগ্রহের কক্ষপথের ব্যাসার্ধের অনুপাত 4 : 1। এদের পর্যায়কালের অনুপাত কত?$j$ and x.source_note = 'engine:HP1.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$কেপলার: T² ∝ r³।
T₁/T₂ = 4^(3/2) = 8।

অন্যগুলো কেন নয়:
- **ক:** T ∝ r^1.5।
- **খ:** T ∝ r^(3/2)।
- **ঘ:** T² ∝ r³ → T ∝ r^(3/2)।

> v = √(GM/r), T = 2πr/v; T² ∝ r³।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি উপগ্রহের কক্ষপথের ব্যাসার্ধের অনুপাত 16 : 1। এদের কক্ষীয় বেগের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 : 1"},{"key":"b","text":"1 : 16"},{"key":"c","text":"1 : 4"},{"key":"d","text":"4 : 1"}]$j$::jsonb, 'engine:HP1.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$দুটি উপগ্রহের কক্ষপথের ব্যাসার্ধের অনুপাত 16 : 1। এদের কক্ষীয় বেগের অনুপাত কত?$j$ and x.source_note = 'engine:HP1.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = √(GM/r) ∝ 1/√r।
v₁ : v₂ = 1 : √16 = 1 : 4।

অন্যগুলো কেন নয়:
- **ক:** v = √(GM/r)।
- **খ:** v ∝ 1/√r।
- **ঘ:** দূরের উপগ্রহ ধীরে চলে: v ∝ 1/√r।

> v = √(GM/r), T = 2πr/v; T² ∝ r³।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি উপগ্রহের কক্ষপথের ব্যাসার্ধের অনুপাত 16 : 1। এদের পর্যায়কালের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 : 1"},{"key":"b","text":"16 : 1"},{"key":"c","text":"64 : 1"},{"key":"d","text":"256 : 1"}]$j$::jsonb, 'engine:HP1.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$দুটি উপগ্রহের কক্ষপথের ব্যাসার্ধের অনুপাত 16 : 1। এদের পর্যায়কালের অনুপাত কত?$j$ and x.source_note = 'engine:HP1.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$কেপলার: T² ∝ r³।
T₁/T₂ = 16^(3/2) = 64।

অন্যগুলো কেন নয়:
- **ক:** T ∝ r^(3/2)।
- **খ:** T² ∝ r³ → T ∝ r^(3/2)।
- **ঘ:** T ∝ r^1.5।

> v = √(GM/r), T = 2πr/v; T² ∝ r³।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি উপগ্রহের কক্ষপথের ব্যাসার্ধের অনুপাত 16 : 1। এদের কক্ষীয় বেগের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 : 1"},{"key":"b","text":"1 : 4"},{"key":"c","text":"1 : 16"},{"key":"d","text":"4 : 1"}]$j$::jsonb, 'engine:HP1.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$দুটি উপগ্রহের কক্ষপথের ব্যাসার্ধের অনুপাত 16 : 1। এদের কক্ষীয় বেগের অনুপাত কত?$j$ and x.source_note = 'engine:HP1.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v = √(GM/r) ∝ 1/√r।
v₁ : v₂ = 1 : √16 = 1 : 4।

অন্যগুলো কেন নয়:
- **ক:** v = √(GM/r)।
- **গ:** v ∝ 1/√r।
- **ঘ:** দূরের উপগ্রহ ধীরে চলে: v ∝ 1/√r।

> v = √(GM/r), T = 2πr/v; T² ∝ r³।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি উপগ্রহের কক্ষপথের ব্যাসার্ধের অনুপাত 4 : 1। এদের পর্যায়কালের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 : 1"},{"key":"b","text":"16 : 1"},{"key":"c","text":"8 : 1"},{"key":"d","text":"2 : 1"}]$j$::jsonb, 'engine:HP1.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$দুটি উপগ্রহের কক্ষপথের ব্যাসার্ধের অনুপাত 4 : 1। এদের পর্যায়কালের অনুপাত কত?$j$ and x.source_note = 'engine:HP1.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$কেপলার: T² ∝ r³।
T₁/T₂ = 4^(3/2) = 8।

অন্যগুলো কেন নয়:
- **ক:** T² ∝ r³ → T ∝ r^(3/2)।
- **খ:** T ∝ r^1.5।
- **ঘ:** T ∝ r^(3/2)।

> v = √(GM/r), T = 2πr/v; T² ∝ r³।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি উপগ্রহের কক্ষপথের ব্যাসার্ধের অনুপাত 16 : 1। এদের পর্যায়কালের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"64 : 1"},{"key":"b","text":"256 : 1"},{"key":"c","text":"4 : 1"},{"key":"d","text":"16 : 1"}]$j$::jsonb, 'engine:HP1.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$দুটি উপগ্রহের কক্ষপথের ব্যাসার্ধের অনুপাত 16 : 1। এদের পর্যায়কালের অনুপাত কত?$j$ and x.source_note = 'engine:HP1.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$কেপলার: T² ∝ r³।
T₁/T₂ = 16^(3/2) = 64।

অন্যগুলো কেন নয়:
- **খ:** T ∝ r^1.5।
- **গ:** T ∝ r^(3/2)।
- **ঘ:** T² ∝ r³ → T ∝ r^(3/2)।

> v = √(GM/r), T = 2πr/v; T² ∝ r³।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি উপগ্রহের কক্ষপথের ব্যাসার্ধের অনুপাত 16 : 1। এদের কক্ষীয় বেগের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 : 4"},{"key":"b","text":"1 : 1"},{"key":"c","text":"4 : 1"},{"key":"d","text":"1 : 16"}]$j$::jsonb, 'engine:HP1.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$দুটি উপগ্রহের কক্ষপথের ব্যাসার্ধের অনুপাত 16 : 1। এদের কক্ষীয় বেগের অনুপাত কত?$j$ and x.source_note = 'engine:HP1.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = √(GM/r) ∝ 1/√r।
v₁ : v₂ = 1 : √16 = 1 : 4।

অন্যগুলো কেন নয়:
- **খ:** v = √(GM/r)।
- **গ:** দূরের উপগ্রহ ধীরে চলে: v ∝ 1/√r।
- **ঘ:** v ∝ 1/√r।

> v = √(GM/r), T = 2πr/v; T² ∝ r³।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি উপগ্রহের কক্ষপথের ব্যাসার্ধের অনুপাত 4 : 1। এদের কক্ষীয় বেগের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 : 1"},{"key":"b","text":"1 : 4"},{"key":"c","text":"1 : 2"},{"key":"d","text":"2 : 1"}]$j$::jsonb, 'engine:HP1.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$দুটি উপগ্রহের কক্ষপথের ব্যাসার্ধের অনুপাত 4 : 1। এদের কক্ষীয় বেগের অনুপাত কত?$j$ and x.source_note = 'engine:HP1.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = √(GM/r) ∝ 1/√r।
v₁ : v₂ = 1 : √4 = 1 : 2।

অন্যগুলো কেন নয়:
- **ক:** v = √(GM/r)।
- **খ:** v ∝ 1/√r।
- **ঘ:** দূরের উপগ্রহ ধীরে চলে: v ∝ 1/√r।

> v = √(GM/r), T = 2πr/v; T² ∝ r³।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি উপগ্রহের কক্ষপথের ব্যাসার্ধের অনুপাত 4 : 1। এদের কক্ষীয় বেগের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 : 1"},{"key":"b","text":"1 : 4"},{"key":"c","text":"1 : 1"},{"key":"d","text":"1 : 2"}]$j$::jsonb, 'engine:HP1.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$দুটি উপগ্রহের কক্ষপথের ব্যাসার্ধের অনুপাত 4 : 1। এদের কক্ষীয় বেগের অনুপাত কত?$j$ and x.source_note = 'engine:HP1.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = √(GM/r) ∝ 1/√r।
v₁ : v₂ = 1 : √4 = 1 : 2।

অন্যগুলো কেন নয়:
- **ক:** দূরের উপগ্রহ ধীরে চলে: v ∝ 1/√r।
- **খ:** v ∝ 1/√r।
- **গ:** v = √(GM/r)।

> v = √(GM/r), T = 2πr/v; T² ∝ r³।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি উপগ্রহের কক্ষপথের ব্যাসার্ধের অনুপাত 4 : 1। এদের কক্ষীয় বেগের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 : 2"},{"key":"b","text":"2 : 1"},{"key":"c","text":"1 : 1"},{"key":"d","text":"1 : 4"}]$j$::jsonb, 'engine:HP1.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$দুটি উপগ্রহের কক্ষপথের ব্যাসার্ধের অনুপাত 4 : 1। এদের কক্ষীয় বেগের অনুপাত কত?$j$ and x.source_note = 'engine:HP1.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = √(GM/r) ∝ 1/√r।
v₁ : v₂ = 1 : √4 = 1 : 2।

অন্যগুলো কেন নয়:
- **খ:** দূরের উপগ্রহ ধীরে চলে: v ∝ 1/√r।
- **গ:** v = √(GM/r)।
- **ঘ:** v ∝ 1/√r।

> v = √(GM/r), T = 2πr/v; T² ∝ r³।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি উপগ্রহের কক্ষপথের ব্যাসার্ধের অনুপাত 16 : 1। এদের পর্যায়কালের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16 : 1"},{"key":"b","text":"4 : 1"},{"key":"c","text":"64 : 1"},{"key":"d","text":"256 : 1"}]$j$::jsonb, 'engine:HP1.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$দুটি উপগ্রহের কক্ষপথের ব্যাসার্ধের অনুপাত 16 : 1। এদের পর্যায়কালের অনুপাত কত?$j$ and x.source_note = 'engine:HP1.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$কেপলার: T² ∝ r³।
T₁/T₂ = 16^(3/2) = 64।

অন্যগুলো কেন নয়:
- **ক:** T² ∝ r³ → T ∝ r^(3/2)।
- **খ:** T ∝ r^(3/2)।
- **ঘ:** T ∝ r^1.5।

> v = √(GM/r), T = 2πr/v; T² ∝ r³।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি উপগ্রহের কক্ষপথের ব্যাসার্ধের অনুপাত 9 : 1। এদের কক্ষীয় বেগের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 : 3"},{"key":"b","text":"1 : 1"},{"key":"c","text":"3 : 1"},{"key":"d","text":"1 : 9"}]$j$::jsonb, 'engine:HP1.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$দুটি উপগ্রহের কক্ষপথের ব্যাসার্ধের অনুপাত 9 : 1। এদের কক্ষীয় বেগের অনুপাত কত?$j$ and x.source_note = 'engine:HP1.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = √(GM/r) ∝ 1/√r।
v₁ : v₂ = 1 : √9 = 1 : 3।

অন্যগুলো কেন নয়:
- **খ:** v = √(GM/r)।
- **গ:** দূরের উপগ্রহ ধীরে চলে: v ∝ 1/√r।
- **ঘ:** v ∝ 1/√r।

> v = √(GM/r), T = 2πr/v; T² ∝ r³।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি উপগ্রহের কক্ষপথের ব্যাসার্ধের অনুপাত 9 : 1। এদের পর্যায়কালের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"81 : 1"},{"key":"b","text":"27 : 1"},{"key":"c","text":"3 : 1"},{"key":"d","text":"9 : 1"}]$j$::jsonb, 'engine:HP1.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$দুটি উপগ্রহের কক্ষপথের ব্যাসার্ধের অনুপাত 9 : 1। এদের পর্যায়কালের অনুপাত কত?$j$ and x.source_note = 'engine:HP1.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$কেপলার: T² ∝ r³।
T₁/T₂ = 9^(3/2) = 27।

অন্যগুলো কেন নয়:
- **ক:** T ∝ r^1.5।
- **গ:** T ∝ r^(3/2)।
- **ঘ:** T² ∝ r³ → T ∝ r^(3/2)।

> v = √(GM/r), T = 2πr/v; T² ∝ r³।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি উপগ্রহের কক্ষপথের ব্যাসার্ধের অনুপাত 16 : 1। এদের পর্যায়কালের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"64 : 1"},{"key":"b","text":"4 : 1"},{"key":"c","text":"256 : 1"},{"key":"d","text":"16 : 1"}]$j$::jsonb, 'engine:HP1.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$দুটি উপগ্রহের কক্ষপথের ব্যাসার্ধের অনুপাত 16 : 1। এদের পর্যায়কালের অনুপাত কত?$j$ and x.source_note = 'engine:HP1.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$কেপলার: T² ∝ r³।
T₁/T₂ = 16^(3/2) = 64।

অন্যগুলো কেন নয়:
- **খ:** T ∝ r^(3/2)।
- **গ:** T ∝ r^1.5।
- **ঘ:** T² ∝ r³ → T ∝ r^(3/2)।

> v = √(GM/r), T = 2πr/v; T² ∝ r³।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি উপগ্রহের কক্ষপথের ব্যাসার্ধের অনুপাত 9 : 1। এদের কক্ষীয় বেগের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 : 1"},{"key":"b","text":"1 : 9"},{"key":"c","text":"1 : 3"},{"key":"d","text":"3 : 1"}]$j$::jsonb, 'engine:HP1.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$দুটি উপগ্রহের কক্ষপথের ব্যাসার্ধের অনুপাত 9 : 1। এদের কক্ষীয় বেগের অনুপাত কত?$j$ and x.source_note = 'engine:HP1.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = √(GM/r) ∝ 1/√r।
v₁ : v₂ = 1 : √9 = 1 : 3।

অন্যগুলো কেন নয়:
- **ক:** v = √(GM/r)।
- **খ:** v ∝ 1/√r।
- **ঘ:** দূরের উপগ্রহ ধীরে চলে: v ∝ 1/√r।

> v = √(GM/r), T = 2πr/v; T² ∝ r³।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি উপগ্রহের কক্ষপথের ব্যাসার্ধের অনুপাত 9 : 1। এদের পর্যায়কালের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3 : 1"},{"key":"b","text":"81 : 1"},{"key":"c","text":"9 : 1"},{"key":"d","text":"27 : 1"}]$j$::jsonb, 'engine:HP1.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$দুটি উপগ্রহের কক্ষপথের ব্যাসার্ধের অনুপাত 9 : 1। এদের পর্যায়কালের অনুপাত কত?$j$ and x.source_note = 'engine:HP1.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$কেপলার: T² ∝ r³।
T₁/T₂ = 9^(3/2) = 27।

অন্যগুলো কেন নয়:
- **ক:** T ∝ r^(3/2)।
- **খ:** T ∝ r^1.5।
- **গ:** T² ∝ r³ → T ∝ r^(3/2)।

> v = √(GM/r), T = 2πr/v; T² ∝ r³।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি উপগ্রহের কক্ষপথের ব্যাসার্ধের অনুপাত 9 : 1। এদের পর্যায়কালের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3 : 1"},{"key":"b","text":"27 : 1"},{"key":"c","text":"9 : 1"},{"key":"d","text":"81 : 1"}]$j$::jsonb, 'engine:HP1.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$দুটি উপগ্রহের কক্ষপথের ব্যাসার্ধের অনুপাত 9 : 1। এদের পর্যায়কালের অনুপাত কত?$j$ and x.source_note = 'engine:HP1.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$কেপলার: T² ∝ r³।
T₁/T₂ = 9^(3/2) = 27।

অন্যগুলো কেন নয়:
- **ক:** T ∝ r^(3/2)।
- **গ:** T² ∝ r³ → T ∝ r^(3/2)।
- **ঘ:** T ∝ r^1.5।

> v = √(GM/r), T = 2πr/v; T² ∝ r³।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি উপগ্রহের কক্ষপথের ব্যাসার্ধের অনুপাত 16 : 1। এদের পর্যায়কালের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16 : 1"},{"key":"b","text":"256 : 1"},{"key":"c","text":"64 : 1"},{"key":"d","text":"4 : 1"}]$j$::jsonb, 'engine:HP1.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$দুটি উপগ্রহের কক্ষপথের ব্যাসার্ধের অনুপাত 16 : 1। এদের পর্যায়কালের অনুপাত কত?$j$ and x.source_note = 'engine:HP1.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$কেপলার: T² ∝ r³।
T₁/T₂ = 16^(3/2) = 64।

অন্যগুলো কেন নয়:
- **ক:** T² ∝ r³ → T ∝ r^(3/2)।
- **খ:** T ∝ r^1.5।
- **ঘ:** T ∝ r^(3/2)।

> v = √(GM/r), T = 2πr/v; T² ∝ r³।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.6.5.p001', pg_temp.tid('phy1', 6, 5), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HP1.6.5.p001","topic":5,"level":2,"stems":{"pick_true":["ভূস্থির উপগ্রহ সম্পর্কে কোনটি সঠিক?"],"pick_false":["ভূস্থির উপগ্রহ সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"এর পর্যায়কাল 24 ঘণ্টা।","why":"পৃথিবীর আহ্নিক গতির সমান।"},{"text":"এটি বিষুবরেখার ঠিক ওপরে পশ্চিম থেকে পূর্বে ঘোরে।","why":"পৃথিবীর ঘূর্ণনের দিকে।"},{"text":"ভূপৃষ্ঠ থেকে এর উচ্চতা প্রায় 36,000 km।","why":"T = 24 h থেকে হিসাব।"},{"text":"যোগাযোগ ও টিভি সম্প্রচারে ব্যবহৃত হয়।","why":"আকাশে স্থির মনে হয়।"}],"false":[{"text":"এটি মেরু অঞ্চলের ওপর দিয়ে ঘোরে।","why":"বিষুবীয় তলে থাকে।"},{"text":"এর পর্যায়কাল 12 ঘণ্টা।","why":"24 ঘণ্টা।"},{"text":"এটি পূর্ব থেকে পশ্চিমে ঘোরে।","why":"পশ্চিম থেকে পূর্বে।"},{"text":"এর ভর বাড়ালে উচ্চতা বদলাতে হয়।","why":"কক্ষপথ ভরের ওপর নির্ভর করে না।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূস্থির উপগ্রহ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"এর পর্যায়কাল 24 ঘণ্টা।"},{"key":"b","text":"ভূপৃষ্ঠ থেকে এর উচ্চতা প্রায় 36,000 km।"},{"key":"c","text":"এটি বিষুবরেখার ঠিক ওপরে পশ্চিম থেকে পূর্বে ঘোরে।"},{"key":"d","text":"এটি মেরু অঞ্চলের ওপর দিয়ে ঘোরে।"}]$j$::jsonb, 'engine:HP1.6.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$ভূস্থির উপগ্রহ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.6.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: বিষুবীয় তলে থাকে।

অন্যগুলো কেন নয়:
- **ক:** True: পৃথিবীর আহ্নিক গতির সমান।
- **খ:** True: T = 24 h থেকে হিসাব।
- **গ:** True: পৃথিবীর ঘূর্ণনের দিকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূস্থির উপগ্রহ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"এর পর্যায়কাল 12 ঘণ্টা।"},{"key":"b","text":"এটি মেরু অঞ্চলের ওপর দিয়ে ঘোরে।"},{"key":"c","text":"এটি পূর্ব থেকে পশ্চিমে ঘোরে।"},{"key":"d","text":"এর পর্যায়কাল 24 ঘণ্টা।"}]$j$::jsonb, 'engine:HP1.6.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$ভূস্থির উপগ্রহ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.6.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: পৃথিবীর আহ্নিক গতির সমান।

অন্যগুলো কেন নয়:
- **ক:** False: 24 ঘণ্টা।
- **খ:** False: বিষুবীয় তলে থাকে।
- **গ:** False: পশ্চিম থেকে পূর্বে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূস্থির উপগ্রহ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"এটি বিষুবরেখার ঠিক ওপরে পশ্চিম থেকে পূর্বে ঘোরে।"},{"key":"b","text":"এর পর্যায়কাল 12 ঘণ্টা।"},{"key":"c","text":"এটি মেরু অঞ্চলের ওপর দিয়ে ঘোরে।"},{"key":"d","text":"এটি পূর্ব থেকে পশ্চিমে ঘোরে।"}]$j$::jsonb, 'engine:HP1.6.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$ভূস্থির উপগ্রহ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.6.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: পৃথিবীর ঘূর্ণনের দিকে।

অন্যগুলো কেন নয়:
- **খ:** False: 24 ঘণ্টা।
- **গ:** False: বিষুবীয় তলে থাকে।
- **ঘ:** False: পশ্চিম থেকে পূর্বে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূস্থির উপগ্রহ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"এটি বিষুবরেখার ঠিক ওপরে পশ্চিম থেকে পূর্বে ঘোরে।"},{"key":"b","text":"এর পর্যায়কাল 12 ঘণ্টা।"},{"key":"c","text":"এর ভর বাড়ালে উচ্চতা বদলাতে হয়।"},{"key":"d","text":"এটি মেরু অঞ্চলের ওপর দিয়ে ঘোরে।"}]$j$::jsonb, 'engine:HP1.6.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$ভূস্থির উপগ্রহ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.6.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: পৃথিবীর ঘূর্ণনের দিকে।

অন্যগুলো কেন নয়:
- **খ:** False: 24 ঘণ্টা।
- **গ:** False: কক্ষপথ ভরের ওপর নির্ভর করে না।
- **ঘ:** False: বিষুবীয় তলে থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূস্থির উপগ্রহ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"এটি বিষুবরেখার ঠিক ওপরে পশ্চিম থেকে পূর্বে ঘোরে।"},{"key":"b","text":"এর পর্যায়কাল 24 ঘণ্টা।"},{"key":"c","text":"এর পর্যায়কাল 12 ঘণ্টা।"},{"key":"d","text":"যোগাযোগ ও টিভি সম্প্রচারে ব্যবহৃত হয়।"}]$j$::jsonb, 'engine:HP1.6.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$ভূস্থির উপগ্রহ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.6.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: 24 ঘণ্টা।

অন্যগুলো কেন নয়:
- **ক:** True: পৃথিবীর ঘূর্ণনের দিকে।
- **খ:** True: পৃথিবীর আহ্নিক গতির সমান।
- **ঘ:** True: আকাশে স্থির মনে হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূস্থির উপগ্রহ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"এটি পূর্ব থেকে পশ্চিমে ঘোরে।"},{"key":"b","text":"এর ভর বাড়ালে উচ্চতা বদলাতে হয়।"},{"key":"c","text":"এর পর্যায়কাল 12 ঘণ্টা।"},{"key":"d","text":"ভূপৃষ্ঠ থেকে এর উচ্চতা প্রায় 36,000 km।"}]$j$::jsonb, 'engine:HP1.6.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$ভূস্থির উপগ্রহ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.6.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: T = 24 h থেকে হিসাব।

অন্যগুলো কেন নয়:
- **ক:** False: পশ্চিম থেকে পূর্বে।
- **খ:** False: কক্ষপথ ভরের ওপর নির্ভর করে না।
- **গ:** False: 24 ঘণ্টা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূস্থির উপগ্রহ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"এটি বিষুবরেখার ঠিক ওপরে পশ্চিম থেকে পূর্বে ঘোরে।"},{"key":"b","text":"এর পর্যায়কাল 12 ঘণ্টা।"},{"key":"c","text":"এটি পূর্ব থেকে পশ্চিমে ঘোরে।"},{"key":"d","text":"এটি মেরু অঞ্চলের ওপর দিয়ে ঘোরে।"}]$j$::jsonb, 'engine:HP1.6.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$ভূস্থির উপগ্রহ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.6.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: পৃথিবীর ঘূর্ণনের দিকে।

অন্যগুলো কেন নয়:
- **খ:** False: 24 ঘণ্টা।
- **গ:** False: পশ্চিম থেকে পূর্বে।
- **ঘ:** False: বিষুবীয় তলে থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূস্থির উপগ্রহ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"এটি মেরু অঞ্চলের ওপর দিয়ে ঘোরে।"},{"key":"b","text":"এর পর্যায়কাল 12 ঘণ্টা।"},{"key":"c","text":"যোগাযোগ ও টিভি সম্প্রচারে ব্যবহৃত হয়।"},{"key":"d","text":"এর ভর বাড়ালে উচ্চতা বদলাতে হয়।"}]$j$::jsonb, 'engine:HP1.6.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$ভূস্থির উপগ্রহ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.6.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: আকাশে স্থির মনে হয়।

অন্যগুলো কেন নয়:
- **ক:** False: বিষুবীয় তলে থাকে।
- **খ:** False: 24 ঘণ্টা।
- **ঘ:** False: কক্ষপথ ভরের ওপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূস্থির উপগ্রহ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"এটি পূর্ব থেকে পশ্চিমে ঘোরে।"},{"key":"b","text":"এর ভর বাড়ালে উচ্চতা বদলাতে হয়।"},{"key":"c","text":"ভূপৃষ্ঠ থেকে এর উচ্চতা প্রায় 36,000 km।"},{"key":"d","text":"এর পর্যায়কাল 12 ঘণ্টা।"}]$j$::jsonb, 'engine:HP1.6.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$ভূস্থির উপগ্রহ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.6.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: T = 24 h থেকে হিসাব।

অন্যগুলো কেন নয়:
- **ক:** False: পশ্চিম থেকে পূর্বে।
- **খ:** False: কক্ষপথ ভরের ওপর নির্ভর করে না।
- **ঘ:** False: 24 ঘণ্টা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূস্থির উপগ্রহ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"এটি পূর্ব থেকে পশ্চিমে ঘোরে।"},{"key":"b","text":"এর পর্যায়কাল 24 ঘণ্টা।"},{"key":"c","text":"এর ভর বাড়ালে উচ্চতা বদলাতে হয়।"},{"key":"d","text":"এর পর্যায়কাল 12 ঘণ্টা।"}]$j$::jsonb, 'engine:HP1.6.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$ভূস্থির উপগ্রহ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.6.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: পৃথিবীর আহ্নিক গতির সমান।

অন্যগুলো কেন নয়:
- **ক:** False: পশ্চিম থেকে পূর্বে।
- **গ:** False: কক্ষপথ ভরের ওপর নির্ভর করে না।
- **ঘ:** False: 24 ঘণ্টা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূস্থির উপগ্রহ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"এর পর্যায়কাল 12 ঘণ্টা।"},{"key":"b","text":"ভূপৃষ্ঠ থেকে এর উচ্চতা প্রায় 36,000 km।"},{"key":"c","text":"এটি মেরু অঞ্চলের ওপর দিয়ে ঘোরে।"},{"key":"d","text":"এটি পূর্ব থেকে পশ্চিমে ঘোরে।"}]$j$::jsonb, 'engine:HP1.6.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$ভূস্থির উপগ্রহ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.6.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: T = 24 h থেকে হিসাব।

অন্যগুলো কেন নয়:
- **ক:** False: 24 ঘণ্টা।
- **গ:** False: বিষুবীয় তলে থাকে।
- **ঘ:** False: পশ্চিম থেকে পূর্বে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূস্থির উপগ্রহ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"এটি বিষুবরেখার ঠিক ওপরে পশ্চিম থেকে পূর্বে ঘোরে।"},{"key":"b","text":"এর পর্যায়কাল 12 ঘণ্টা।"},{"key":"c","text":"যোগাযোগ ও টিভি সম্প্রচারে ব্যবহৃত হয়।"},{"key":"d","text":"এর পর্যায়কাল 24 ঘণ্টা।"}]$j$::jsonb, 'engine:HP1.6.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$ভূস্থির উপগ্রহ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.6.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: 24 ঘণ্টা।

অন্যগুলো কেন নয়:
- **ক:** True: পৃথিবীর ঘূর্ণনের দিকে।
- **গ:** True: আকাশে স্থির মনে হয়।
- **ঘ:** True: পৃথিবীর আহ্নিক গতির সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূস্থির উপগ্রহ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"এর ভর বাড়ালে উচ্চতা বদলাতে হয়।"},{"key":"b","text":"ভূপৃষ্ঠ থেকে এর উচ্চতা প্রায় 36,000 km।"},{"key":"c","text":"এর পর্যায়কাল 12 ঘণ্টা।"},{"key":"d","text":"এটি মেরু অঞ্চলের ওপর দিয়ে ঘোরে।"}]$j$::jsonb, 'engine:HP1.6.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$ভূস্থির উপগ্রহ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.6.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: T = 24 h থেকে হিসাব।

অন্যগুলো কেন নয়:
- **ক:** False: কক্ষপথ ভরের ওপর নির্ভর করে না।
- **গ:** False: 24 ঘণ্টা।
- **ঘ:** False: বিষুবীয় তলে থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূস্থির উপগ্রহ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"এটি বিষুবরেখার ঠিক ওপরে পশ্চিম থেকে পূর্বে ঘোরে।"},{"key":"b","text":"এটি পূর্ব থেকে পশ্চিমে ঘোরে।"},{"key":"c","text":"এটি মেরু অঞ্চলের ওপর দিয়ে ঘোরে।"},{"key":"d","text":"এর পর্যায়কাল 12 ঘণ্টা।"}]$j$::jsonb, 'engine:HP1.6.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$ভূস্থির উপগ্রহ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.6.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: পৃথিবীর ঘূর্ণনের দিকে।

অন্যগুলো কেন নয়:
- **খ:** False: পশ্চিম থেকে পূর্বে।
- **গ:** False: বিষুবীয় তলে থাকে।
- **ঘ:** False: 24 ঘণ্টা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূস্থির উপগ্রহ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"এটি মেরু অঞ্চলের ওপর দিয়ে ঘোরে।"},{"key":"b","text":"এর ভর বাড়ালে উচ্চতা বদলাতে হয়।"},{"key":"c","text":"এটি পূর্ব থেকে পশ্চিমে ঘোরে।"},{"key":"d","text":"এর পর্যায়কাল 24 ঘণ্টা।"}]$j$::jsonb, 'engine:HP1.6.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$ভূস্থির উপগ্রহ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.6.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: পৃথিবীর আহ্নিক গতির সমান।

অন্যগুলো কেন নয়:
- **ক:** False: বিষুবীয় তলে থাকে।
- **খ:** False: কক্ষপথ ভরের ওপর নির্ভর করে না।
- **গ:** False: পশ্চিম থেকে পূর্বে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূস্থির উপগ্রহ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"এটি বিষুবরেখার ঠিক ওপরে পশ্চিম থেকে পূর্বে ঘোরে।"},{"key":"b","text":"ভূপৃষ্ঠ থেকে এর উচ্চতা প্রায় 36,000 km।"},{"key":"c","text":"এর পর্যায়কাল 24 ঘণ্টা।"},{"key":"d","text":"এর ভর বাড়ালে উচ্চতা বদলাতে হয়।"}]$j$::jsonb, 'engine:HP1.6.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$ভূস্থির উপগ্রহ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.6.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: কক্ষপথ ভরের ওপর নির্ভর করে না।

অন্যগুলো কেন নয়:
- **ক:** True: পৃথিবীর ঘূর্ণনের দিকে।
- **খ:** True: T = 24 h থেকে হিসাব।
- **গ:** True: পৃথিবীর আহ্নিক গতির সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূস্থির উপগ্রহ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"যোগাযোগ ও টিভি সম্প্রচারে ব্যবহৃত হয়।"},{"key":"b","text":"এটি মেরু অঞ্চলের ওপর দিয়ে ঘোরে।"},{"key":"c","text":"এর পর্যায়কাল 12 ঘণ্টা।"},{"key":"d","text":"এটি পূর্ব থেকে পশ্চিমে ঘোরে।"}]$j$::jsonb, 'engine:HP1.6.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$ভূস্থির উপগ্রহ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.6.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: আকাশে স্থির মনে হয়।

অন্যগুলো কেন নয়:
- **খ:** False: বিষুবীয় তলে থাকে।
- **গ:** False: 24 ঘণ্টা।
- **ঘ:** False: পশ্চিম থেকে পূর্বে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূস্থির উপগ্রহ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"যোগাযোগ ও টিভি সম্প্রচারে ব্যবহৃত হয়।"},{"key":"b","text":"এটি মেরু অঞ্চলের ওপর দিয়ে ঘোরে।"},{"key":"c","text":"এর ভর বাড়ালে উচ্চতা বদলাতে হয়।"},{"key":"d","text":"এটি পূর্ব থেকে পশ্চিমে ঘোরে।"}]$j$::jsonb, 'engine:HP1.6.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$ভূস্থির উপগ্রহ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.6.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: আকাশে স্থির মনে হয়।

অন্যগুলো কেন নয়:
- **খ:** False: বিষুবীয় তলে থাকে।
- **গ:** False: কক্ষপথ ভরের ওপর নির্ভর করে না।
- **ঘ:** False: পশ্চিম থেকে পূর্বে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূস্থির উপগ্রহ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"এটি মেরু অঞ্চলের ওপর দিয়ে ঘোরে।"},{"key":"b","text":"এর ভর বাড়ালে উচ্চতা বদলাতে হয়।"},{"key":"c","text":"এর পর্যায়কাল 12 ঘণ্টা।"},{"key":"d","text":"যোগাযোগ ও টিভি সম্প্রচারে ব্যবহৃত হয়।"}]$j$::jsonb, 'engine:HP1.6.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$ভূস্থির উপগ্রহ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.6.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: আকাশে স্থির মনে হয়।

অন্যগুলো কেন নয়:
- **ক:** False: বিষুবীয় তলে থাকে।
- **খ:** False: কক্ষপথ ভরের ওপর নির্ভর করে না।
- **গ:** False: 24 ঘণ্টা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূস্থির উপগ্রহ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"এর পর্যায়কাল 12 ঘণ্টা।"},{"key":"b","text":"এর পর্যায়কাল 24 ঘণ্টা।"},{"key":"c","text":"এটি পূর্ব থেকে পশ্চিমে ঘোরে।"},{"key":"d","text":"এর ভর বাড়ালে উচ্চতা বদলাতে হয়।"}]$j$::jsonb, 'engine:HP1.6.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$ভূস্থির উপগ্রহ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.6.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: পৃথিবীর আহ্নিক গতির সমান।

অন্যগুলো কেন নয়:
- **ক:** False: 24 ঘণ্টা।
- **গ:** False: পশ্চিম থেকে পূর্বে।
- **ঘ:** False: কক্ষপথ ভরের ওপর নির্ভর করে না।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.6.6.q001', pg_temp.tid('phy1', 6, 6), 'theory', 1, 'board', 'bn', $j${"kind":"theory","id":"HP1.6.6.q001","topic":6,"level":1,"stems":["কেপলারের দ্বিতীয় সূত্র কোন রাশির সংরক্ষণ থেকে আসে?"],"options":["কৌণিক ভরবেগ","রৈখিক ভরবেগ","গতিশক্তি","ভর"],"answer":0,"why_wrong":{"1":"সূর্যের আকর্ষণ বাহ্যিক বল, রৈখিক ভরবেগ বদলায়।","2":"উপবৃত্তে দ্রুতি বদলায়, গতিশক্তিও।","3":"ভরের সাথে ক্ষেত্রফল-বেগের সম্পর্ক নেই।"},"explanation":["কেন্দ্রীয় বল → টর্ক শূন্য → L ধ্রুব → সমান সময়ে সমান ক্ষেত্রফল।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কেপলারের দ্বিতীয় সূত্র কোন রাশির সংরক্ষণ থেকে আসে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"ভর"},{"key":"b","text":"গতিশক্তি"},{"key":"c","text":"কৌণিক ভরবেগ"},{"key":"d","text":"রৈখিক ভরবেগ"}]$j$::jsonb, 'engine:HP1.6.6.q001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 6) and not exists (select 1 from questions x where x.body = $j$কেপলারের দ্বিতীয় সূত্র কোন রাশির সংরক্ষণ থেকে আসে?$j$ and x.source_note = 'engine:HP1.6.6.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$কেন্দ্রীয় বল → টর্ক শূন্য → L ধ্রুব → সমান সময়ে সমান ক্ষেত্রফল।

অন্যগুলো কেন নয়:
- **ক:** ভরের সাথে ক্ষেত্রফল-বেগের সম্পর্ক নেই।
- **খ:** উপবৃত্তে দ্রুতি বদলায়, গতিশক্তিও।
- **ঘ:** সূর্যের আকর্ষণ বাহ্যিক বল, রৈখিক ভরবেগ বদলায়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.6.3.t001', pg_temp.tid('phy1', 6, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.6.3.t001","topic":3,"level":2,"vars":{"m":{"set":[1,2,5,10]},"k":{"set":[2,3,4]}},"variants":[{"stems":["ভূপৃষ্ঠ থেকে একটি বস্তুকে পৃথিবীর কেন্দ্র থেকে {k}R দূরত্বে নিতে মহাকর্ষীয় বিভব শক্তির পরিবর্তন mgR এর কত গুণ?"],"answer":"(k-1)/k","format":"frac","distractors":[{"expr":"k-1","why":"U = −GMm/r: ΔU = GMm(1/R − 1/{k}R)।"},{"expr":"1/k","why":"ΔU = mgR(1 − 1/{k})।"},{"expr":"(k-1)/(k*k)","why":"U ∝ 1/r, বর্গ নয়।"}],"solution":["ΔU = GMm/R − GMm/({k}R) = mgR(1 − 1/{k})।","= {=(k-1)/k|frac} mgR।"]}],"concept":["মহাকর্ষীয় বিভব শক্তি U = −GMm/r; GM = gR²।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে একটি বস্তুকে পৃথিবীর কেন্দ্র থেকে 3R দূরত্বে নিতে মহাকর্ষীয় বিভব শক্তির পরিবর্তন mgR এর কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{3}$"},{"key":"b","text":"$\\frac{2}{3}$"},{"key":"c","text":"$\\frac{2}{9}$"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HP1.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 3) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে একটি বস্তুকে পৃথিবীর কেন্দ্র থেকে 3R দূরত্বে নিতে মহাকর্ষীয় বিভব শক্তির পরিবর্তন mgR এর কত গুণ?$j$ and x.source_note = 'engine:HP1.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ΔU = GMm/R − GMm/(3R) = mgR(1 − 1/3)।
= $\frac{2}{3}$ mgR।

অন্যগুলো কেন নয়:
- **ক:** ΔU = mgR(1 − 1/3)।
- **গ:** U ∝ 1/r, বর্গ নয়।
- **ঘ:** U = −GMm/r: ΔU = GMm(1/R − 1/3R)।

> মহাকর্ষীয় বিভব শক্তি U = −GMm/r; GM = gR²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে একটি বস্তুকে পৃথিবীর কেন্দ্র থেকে 2R দূরত্বে নিতে মহাকর্ষীয় বিভব শক্তির পরিবর্তন mgR এর কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{4}$"},{"key":"b","text":"1"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"$\\frac{3}{2}$"}]$j$::jsonb, 'engine:HP1.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 3) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে একটি বস্তুকে পৃথিবীর কেন্দ্র থেকে 2R দূরত্বে নিতে মহাকর্ষীয় বিভব শক্তির পরিবর্তন mgR এর কত গুণ?$j$ and x.source_note = 'engine:HP1.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ΔU = GMm/R − GMm/(2R) = mgR(1 − 1/2)।
= $\frac{1}{2}$ mgR।

অন্যগুলো কেন নয়:
- **ক:** U ∝ 1/r, বর্গ নয়।
- **খ:** U = −GMm/r: ΔU = GMm(1/R − 1/2R)।
- **ঘ:** A common slip value — recheck each step.

> মহাকর্ষীয় বিভব শক্তি U = −GMm/r; GM = gR²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে একটি বস্তুকে পৃথিবীর কেন্দ্র থেকে 2R দূরত্বে নিতে মহাকর্ষীয় বিভব শক্তির পরিবর্তন mgR এর কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"$\\frac{1}{4}$"},{"key":"c","text":"$\\frac{3}{2}$"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb, 'engine:HP1.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 3) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে একটি বস্তুকে পৃথিবীর কেন্দ্র থেকে 2R দূরত্বে নিতে মহাকর্ষীয় বিভব শক্তির পরিবর্তন mgR এর কত গুণ?$j$ and x.source_note = 'engine:HP1.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ΔU = GMm/R − GMm/(2R) = mgR(1 − 1/2)।
= $\frac{1}{2}$ mgR।

অন্যগুলো কেন নয়:
- **ক:** U = −GMm/r: ΔU = GMm(1/R − 1/2R)।
- **খ:** U ∝ 1/r, বর্গ নয়।
- **গ:** A common slip value — recheck each step.

> মহাকর্ষীয় বিভব শক্তি U = −GMm/r; GM = gR²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে একটি বস্তুকে পৃথিবীর কেন্দ্র থেকে 3R দূরত্বে নিতে মহাকর্ষীয় বিভব শক্তির পরিবর্তন mgR এর কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"$\\frac{1}{3}$"},{"key":"c","text":"$\\frac{2}{9}$"},{"key":"d","text":"$\\frac{2}{3}$"}]$j$::jsonb, 'engine:HP1.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 3) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে একটি বস্তুকে পৃথিবীর কেন্দ্র থেকে 3R দূরত্বে নিতে মহাকর্ষীয় বিভব শক্তির পরিবর্তন mgR এর কত গুণ?$j$ and x.source_note = 'engine:HP1.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ΔU = GMm/R − GMm/(3R) = mgR(1 − 1/3)।
= $\frac{2}{3}$ mgR।

অন্যগুলো কেন নয়:
- **ক:** U = −GMm/r: ΔU = GMm(1/R − 1/3R)।
- **খ:** ΔU = mgR(1 − 1/3)।
- **গ:** U ∝ 1/r, বর্গ নয়।

> মহাকর্ষীয় বিভব শক্তি U = −GMm/r; GM = gR²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে একটি বস্তুকে পৃথিবীর কেন্দ্র থেকে 4R দূরত্বে নিতে মহাকর্ষীয় বিভব শক্তির পরিবর্তন mgR এর কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"$\\frac{3}{4}$"},{"key":"c","text":"$\\frac{1}{4}$"},{"key":"d","text":"$\\frac{3}{2}$"}]$j$::jsonb, 'engine:HP1.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 3) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে একটি বস্তুকে পৃথিবীর কেন্দ্র থেকে 4R দূরত্বে নিতে মহাকর্ষীয় বিভব শক্তির পরিবর্তন mgR এর কত গুণ?$j$ and x.source_note = 'engine:HP1.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ΔU = GMm/R − GMm/(4R) = mgR(1 − 1/4)।
= $\frac{3}{4}$ mgR।

অন্যগুলো কেন নয়:
- **ক:** U = −GMm/r: ΔU = GMm(1/R − 1/4R)।
- **গ:** ΔU = mgR(1 − 1/4)।
- **ঘ:** A common slip value — recheck each step.

> মহাকর্ষীয় বিভব শক্তি U = −GMm/r; GM = gR²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে একটি বস্তুকে পৃথিবীর কেন্দ্র থেকে 4R দূরত্বে নিতে মহাকর্ষীয় বিভব শক্তির পরিবর্তন mgR এর কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"$\\frac{1}{4}$"},{"key":"c","text":"$\\frac{3}{4}$"},{"key":"d","text":"$\\frac{3}{2}$"}]$j$::jsonb, 'engine:HP1.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 3) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে একটি বস্তুকে পৃথিবীর কেন্দ্র থেকে 4R দূরত্বে নিতে মহাকর্ষীয় বিভব শক্তির পরিবর্তন mgR এর কত গুণ?$j$ and x.source_note = 'engine:HP1.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ΔU = GMm/R − GMm/(4R) = mgR(1 − 1/4)।
= $\frac{3}{4}$ mgR।

অন্যগুলো কেন নয়:
- **ক:** U = −GMm/r: ΔU = GMm(1/R − 1/4R)।
- **খ:** ΔU = mgR(1 − 1/4)।
- **ঘ:** A common slip value — recheck each step.

> মহাকর্ষীয় বিভব শক্তি U = −GMm/r; GM = gR²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে একটি বস্তুকে পৃথিবীর কেন্দ্র থেকে 2R দূরত্বে নিতে মহাকর্ষীয় বিভব শক্তির পরিবর্তন mgR এর কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{3}{2}$"},{"key":"b","text":"1"},{"key":"c","text":"$\\frac{1}{4}$"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb, 'engine:HP1.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 3) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে একটি বস্তুকে পৃথিবীর কেন্দ্র থেকে 2R দূরত্বে নিতে মহাকর্ষীয় বিভব শক্তির পরিবর্তন mgR এর কত গুণ?$j$ and x.source_note = 'engine:HP1.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ΔU = GMm/R − GMm/(2R) = mgR(1 − 1/2)।
= $\frac{1}{2}$ mgR।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** U = −GMm/r: ΔU = GMm(1/R − 1/2R)।
- **গ:** U ∝ 1/r, বর্গ নয়।

> মহাকর্ষীয় বিভব শক্তি U = −GMm/r; GM = gR²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে একটি বস্তুকে পৃথিবীর কেন্দ্র থেকে 3R দূরত্বে নিতে মহাকর্ষীয় বিভব শক্তির পরিবর্তন mgR এর কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{2}{3}$"},{"key":"b","text":"$\\frac{1}{3}$"},{"key":"c","text":"$\\frac{2}{9}$"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HP1.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 3) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে একটি বস্তুকে পৃথিবীর কেন্দ্র থেকে 3R দূরত্বে নিতে মহাকর্ষীয় বিভব শক্তির পরিবর্তন mgR এর কত গুণ?$j$ and x.source_note = 'engine:HP1.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ΔU = GMm/R − GMm/(3R) = mgR(1 − 1/3)।
= $\frac{2}{3}$ mgR।

অন্যগুলো কেন নয়:
- **খ:** ΔU = mgR(1 − 1/3)।
- **গ:** U ∝ 1/r, বর্গ নয়।
- **ঘ:** U = −GMm/r: ΔU = GMm(1/R − 1/3R)।

> মহাকর্ষীয় বিভব শক্তি U = −GMm/r; GM = gR²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে একটি বস্তুকে পৃথিবীর কেন্দ্র থেকে 4R দূরত্বে নিতে মহাকর্ষীয় বিভব শক্তির পরিবর্তন mgR এর কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"$\\frac{3}{2}$"},{"key":"c","text":"$\\frac{3}{4}$"},{"key":"d","text":"$\\frac{1}{4}$"}]$j$::jsonb, 'engine:HP1.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 3) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে একটি বস্তুকে পৃথিবীর কেন্দ্র থেকে 4R দূরত্বে নিতে মহাকর্ষীয় বিভব শক্তির পরিবর্তন mgR এর কত গুণ?$j$ and x.source_note = 'engine:HP1.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ΔU = GMm/R − GMm/(4R) = mgR(1 − 1/4)।
= $\frac{3}{4}$ mgR।

অন্যগুলো কেন নয়:
- **ক:** U = −GMm/r: ΔU = GMm(1/R − 1/4R)।
- **খ:** A common slip value — recheck each step.
- **ঘ:** ΔU = mgR(1 − 1/4)।

> মহাকর্ষীয় বিভব শক্তি U = −GMm/r; GM = gR²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে একটি বস্তুকে পৃথিবীর কেন্দ্র থেকে 4R দূরত্বে নিতে মহাকর্ষীয় বিভব শক্তির পরিবর্তন mgR এর কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{3}{2}$"},{"key":"b","text":"3"},{"key":"c","text":"$\\frac{3}{4}$"},{"key":"d","text":"$\\frac{1}{4}$"}]$j$::jsonb, 'engine:HP1.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 3) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে একটি বস্তুকে পৃথিবীর কেন্দ্র থেকে 4R দূরত্বে নিতে মহাকর্ষীয় বিভব শক্তির পরিবর্তন mgR এর কত গুণ?$j$ and x.source_note = 'engine:HP1.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ΔU = GMm/R − GMm/(4R) = mgR(1 − 1/4)।
= $\frac{3}{4}$ mgR।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** U = −GMm/r: ΔU = GMm(1/R − 1/4R)।
- **ঘ:** ΔU = mgR(1 − 1/4)।

> মহাকর্ষীয় বিভব শক্তি U = −GMm/r; GM = gR²।$j$ from q;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy1', 6, 5); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$পৃথিবীর ব্যাসার্ধ 6400 km ও ভূপৃষ্ঠে g = 9.8 m/s²। একটি কৃত্রিম উপগ্রহ ভূপৃষ্ঠ থেকে 6400 km উচ্চতায় বৃত্তাকার কক্ষপথে ঘুরছে।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$পৃথিবীর ব্যাসার্ধ 6400 km ও ভূপৃষ্ঠে g = 9.8 m/s²। একটি কৃত্রিম উপগ্রহ ভূপৃষ্ঠ থেকে 6400 km উচ্চতায় বৃত্তাকার কক্ষপথে ঘুরছে।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy1', 6, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$মুক্তিবেগ কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ন্যূনতম যে বেগে কোনো বস্তুকে ছুড়লে তা আর পৃথিবীতে ফিরে আসে না।$s$::text), null);
  tid := pg_temp.tid('phy1', 6, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$উপগ্রহের ভেতরে নভোচারী ভরশূন্যতা অনুভব করেন কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$নভোচারী ও উপগ্রহ একই ত্বরণে মুক্তভাবে পড়ছে, তাই মেঝের প্রতিক্রিয়া শূন্য।$s$::text), null);
  tid := pg_temp.tid('phy1', 6, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$ওই উচ্চতায় অভিকর্ষজ ত্বরণ নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$g′ = gR²/(R+h)² = 9.8/4 = 2.45 m/s²।$s$::text), null);
  tid := pg_temp.tid('phy1', 6, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$উপগ্রহটির কক্ষীয় বেগ ও পর্যায়কাল নির্ণয় করে দেখাও এটি ভূস্থির কি না।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$v = √(gR²/(R+h)) = 5.6 km/s; T = 2π(R+h)/v = 3.99 h ≠ 24 h → ভূস্থির নয়।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy1', 6, 2); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একজন নভোচারীর পৃথিবীতে ওজন 600 N। তিনি এমন একটি গ্রহে গেলেন যার ভর পৃথিবীর 2 গুণ ও ব্যাসার্ধ পৃথিবীর অর্ধেক।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একজন নভোচারীর পৃথিবীতে ওজন 600 N। তিনি এমন একটি গ্রহে গেলেন যার ভর পৃথিবীর 2 গুণ ও ব্যাসার্ধ পৃথিবীর অর্ধেক।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy1', 6, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$মহাকর্ষীয় ধ্রুবক G কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$একক দূরত্বে রাখা একক ভরের দুটি বস্তুর মধ্যকার আকর্ষণ বলের মান; G = 6.67×10⁻¹¹ N·m²/kg²।$s$::text), null);
  tid := pg_temp.tid('phy1', 6, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$মেরু অঞ্চলে g এর মান বিষুবীয় অঞ্চলের চেয়ে বেশি কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$মেরুতে ব্যাসার্ধ কম এবং আহ্নিক গতির কেন্দ্রবিমুখী প্রভাব নেই।$s$::text), null);
  tid := pg_temp.tid('phy1', 6, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$গ্রহটিতে নভোচারীর ওজন কত হবে?$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$g ∝ M/R² → 2/(½)² = 8 গুণ → ওজন 4800 N।$s$::text), null);
  tid := pg_temp.tid('phy1', 6, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$গ্রহটির মুক্তিবেগ পৃথিবীর মুক্তিবেগের কত গুণ — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$vₑ ∝ √(M/R) = √(2/½) = 2 গুণ (≈ 22.4 km/s)।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy1', 6, 6); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$সূর্যের চারদিকে পৃথিবীর কক্ষপথের গড় ব্যাসার্ধ 1.5×10¹¹ m ও পর্যায়কাল 1 বছর। মঙ্গল গ্রহের কক্ষপথের গড় ব্যাসার্ধ পৃথিবীর 1.52 গুণ।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$সূর্যের চারদিকে পৃথিবীর কক্ষপথের গড় ব্যাসার্ধ 1.5×10¹¹ m ও পর্যায়কাল 1 বছর। মঙ্গল গ্রহের কক্ষপথের গড় ব্যাসার্ধ পৃথিবীর 1.52 গুণ।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy1', 6, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$কেপলারের তৃতীয় সূত্রটি লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$গ্রহের পর্যায়কালের বর্গ সূর্য থেকে গড় দূরত্বের ঘনের সমানুপাতিক (T² ∝ r³)।$s$::text), null);
  tid := pg_temp.tid('phy1', 6, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$সূর্যের কাছে এলে গ্রহের দ্রুতি বাড়ে কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$কৌণিক ভরবেগ mvr ধ্রুব; r কমলে v বাড়ে।$s$::text), null);
  tid := pg_temp.tid('phy1', 6, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$মঙ্গলের পর্যায়কাল নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$T = 1.52^(3/2) বছর = 1.87 বছর।$s$::text), null);
  tid := pg_temp.tid('phy1', 6, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$পৃথিবী ও মঙ্গলের কক্ষীয় বেগের তুলনা করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$v ∝ 1/√r → v_মঙ্গল/v_পৃথিবী = 1/√1.52 = 0.81 → মঙ্গল ধীরে চলে।$s$::text), null);
end $do$;
