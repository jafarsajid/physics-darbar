-- HSC Physics 1st paper ch.10: board-standard engine MCQs (bn) + bank snapshots + board-pattern CQs with answers. Numbers checked by code.
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.10.1.t001', pg_temp.tid('phy1', 10, 1), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HP1.10.1.t001","topic":1,"level":1,"vars":{"V":{"set":[2,3,4,6]},"t1":{"set":[27,127]},"k":{"set":[2,3]}},"derived":{"T1":"t1+273","T2":"(t1+273)*k"},"variants":[{"stems":["স্থির চাপে {t1} °C তাপমাত্রায় কোনো গ্যাসের আয়তন {V} L। তাপমাত্রা কত °C করলে আয়তন {k} গুণ হবে?"],"answer":"T2-273","unit":"°C","format":"int","distractors":[{"expr":"t1*k","why":"চার্লসের সূত্রে কেলভিন লাগে।"},{"expr":"T2","why":"এটা কেলভিনে; °C এ রূপান্তর করো।"},{"expr":"t1+k*273","why":"T₂ = {k} × {T1} K।"}],"solution":["V ∝ T (কেলভিন): T₂ = {k} × {T1} = {T2} K।","t₂ = {T2} − 273 = {=T2-273} °C।"]}],"concept":["চার্লস: V/T ধ্রুব (T কেলভিনে)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির চাপে 27 °C তাপমাত্রায় কোনো গ্যাসের আয়তন 3 L। তাপমাত্রা কত °C করলে আয়তন 2 গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"327 °C"},{"key":"b","text":"600 °C"},{"key":"c","text":"54 °C"},{"key":"d","text":"573 °C"}]$j$::jsonb, 'engine:HP1.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$স্থির চাপে 27 °C তাপমাত্রায় কোনো গ্যাসের আয়তন 3 L। তাপমাত্রা কত °C করলে আয়তন 2 গুণ হবে?$j$ and x.source_note = 'engine:HP1.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$V ∝ T (কেলভিন): T₂ = 2 × 300 = 600 K।
t₂ = 600 − 273 = 327 °C।

অন্যগুলো কেন নয়:
- **খ:** এটা কেলভিনে; °C এ রূপান্তর করো।
- **গ:** চার্লসের সূত্রে কেলভিন লাগে।
- **ঘ:** T₂ = 2 × 300 K।

> চার্লস: V/T ধ্রুব (T কেলভিনে)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির চাপে 27 °C তাপমাত্রায় কোনো গ্যাসের আয়তন 4 L। তাপমাত্রা কত °C করলে আয়তন 3 গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"846 °C"},{"key":"b","text":"81 °C"},{"key":"c","text":"900 °C"},{"key":"d","text":"627 °C"}]$j$::jsonb, 'engine:HP1.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$স্থির চাপে 27 °C তাপমাত্রায় কোনো গ্যাসের আয়তন 4 L। তাপমাত্রা কত °C করলে আয়তন 3 গুণ হবে?$j$ and x.source_note = 'engine:HP1.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$V ∝ T (কেলভিন): T₂ = 3 × 300 = 900 K।
t₂ = 900 − 273 = 627 °C।

অন্যগুলো কেন নয়:
- **ক:** T₂ = 3 × 300 K।
- **খ:** চার্লসের সূত্রে কেলভিন লাগে।
- **গ:** এটা কেলভিনে; °C এ রূপান্তর করো।

> চার্লস: V/T ধ্রুব (T কেলভিনে)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির চাপে 127 °C তাপমাত্রায় কোনো গ্যাসের আয়তন 2 L। তাপমাত্রা কত °C করলে আয়তন 3 গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"946 °C"},{"key":"b","text":"381 °C"},{"key":"c","text":"1200 °C"},{"key":"d","text":"927 °C"}]$j$::jsonb, 'engine:HP1.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$স্থির চাপে 127 °C তাপমাত্রায় কোনো গ্যাসের আয়তন 2 L। তাপমাত্রা কত °C করলে আয়তন 3 গুণ হবে?$j$ and x.source_note = 'engine:HP1.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$V ∝ T (কেলভিন): T₂ = 3 × 400 = 1200 K।
t₂ = 1200 − 273 = 927 °C।

অন্যগুলো কেন নয়:
- **ক:** T₂ = 3 × 400 K।
- **খ:** চার্লসের সূত্রে কেলভিন লাগে।
- **গ:** এটা কেলভিনে; °C এ রূপান্তর করো।

> চার্লস: V/T ধ্রুব (T কেলভিনে)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির চাপে 127 °C তাপমাত্রায় কোনো গ্যাসের আয়তন 6 L। তাপমাত্রা কত °C করলে আয়তন 3 গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"927 °C"},{"key":"b","text":"1200 °C"},{"key":"c","text":"946 °C"},{"key":"d","text":"381 °C"}]$j$::jsonb, 'engine:HP1.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$স্থির চাপে 127 °C তাপমাত্রায় কোনো গ্যাসের আয়তন 6 L। তাপমাত্রা কত °C করলে আয়তন 3 গুণ হবে?$j$ and x.source_note = 'engine:HP1.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$V ∝ T (কেলভিন): T₂ = 3 × 400 = 1200 K।
t₂ = 1200 − 273 = 927 °C।

অন্যগুলো কেন নয়:
- **খ:** এটা কেলভিনে; °C এ রূপান্তর করো।
- **গ:** T₂ = 3 × 400 K।
- **ঘ:** চার্লসের সূত্রে কেলভিন লাগে।

> চার্লস: V/T ধ্রুব (T কেলভিনে)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির চাপে 127 °C তাপমাত্রায় কোনো গ্যাসের আয়তন 2 L। তাপমাত্রা কত °C করলে আয়তন 3 গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"381 °C"},{"key":"b","text":"946 °C"},{"key":"c","text":"1200 °C"},{"key":"d","text":"927 °C"}]$j$::jsonb, 'engine:HP1.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$স্থির চাপে 127 °C তাপমাত্রায় কোনো গ্যাসের আয়তন 2 L। তাপমাত্রা কত °C করলে আয়তন 3 গুণ হবে?$j$ and x.source_note = 'engine:HP1.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$V ∝ T (কেলভিন): T₂ = 3 × 400 = 1200 K।
t₂ = 1200 − 273 = 927 °C।

অন্যগুলো কেন নয়:
- **ক:** চার্লসের সূত্রে কেলভিন লাগে।
- **খ:** T₂ = 3 × 400 K।
- **গ:** এটা কেলভিনে; °C এ রূপান্তর করো।

> চার্লস: V/T ধ্রুব (T কেলভিনে)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির চাপে 127 °C তাপমাত্রায় কোনো গ্যাসের আয়তন 3 L। তাপমাত্রা কত °C করলে আয়তন 2 গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"254 °C"},{"key":"b","text":"800 °C"},{"key":"c","text":"673 °C"},{"key":"d","text":"527 °C"}]$j$::jsonb, 'engine:HP1.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$স্থির চাপে 127 °C তাপমাত্রায় কোনো গ্যাসের আয়তন 3 L। তাপমাত্রা কত °C করলে আয়তন 2 গুণ হবে?$j$ and x.source_note = 'engine:HP1.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$V ∝ T (কেলভিন): T₂ = 2 × 400 = 800 K।
t₂ = 800 − 273 = 527 °C।

অন্যগুলো কেন নয়:
- **ক:** চার্লসের সূত্রে কেলভিন লাগে।
- **খ:** এটা কেলভিনে; °C এ রূপান্তর করো।
- **গ:** T₂ = 2 × 400 K।

> চার্লস: V/T ধ্রুব (T কেলভিনে)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির চাপে 27 °C তাপমাত্রায় কোনো গ্যাসের আয়তন 4 L। তাপমাত্রা কত °C করলে আয়তন 3 গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"846 °C"},{"key":"b","text":"900 °C"},{"key":"c","text":"81 °C"},{"key":"d","text":"627 °C"}]$j$::jsonb, 'engine:HP1.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$স্থির চাপে 27 °C তাপমাত্রায় কোনো গ্যাসের আয়তন 4 L। তাপমাত্রা কত °C করলে আয়তন 3 গুণ হবে?$j$ and x.source_note = 'engine:HP1.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$V ∝ T (কেলভিন): T₂ = 3 × 300 = 900 K।
t₂ = 900 − 273 = 627 °C।

অন্যগুলো কেন নয়:
- **ক:** T₂ = 3 × 300 K।
- **খ:** এটা কেলভিনে; °C এ রূপান্তর করো।
- **গ:** চার্লসের সূত্রে কেলভিন লাগে।

> চার্লস: V/T ধ্রুব (T কেলভিনে)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির চাপে 27 °C তাপমাত্রায় কোনো গ্যাসের আয়তন 6 L। তাপমাত্রা কত °C করলে আয়তন 3 গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"900 °C"},{"key":"b","text":"81 °C"},{"key":"c","text":"627 °C"},{"key":"d","text":"846 °C"}]$j$::jsonb, 'engine:HP1.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$স্থির চাপে 27 °C তাপমাত্রায় কোনো গ্যাসের আয়তন 6 L। তাপমাত্রা কত °C করলে আয়তন 3 গুণ হবে?$j$ and x.source_note = 'engine:HP1.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$V ∝ T (কেলভিন): T₂ = 3 × 300 = 900 K।
t₂ = 900 − 273 = 627 °C।

অন্যগুলো কেন নয়:
- **ক:** এটা কেলভিনে; °C এ রূপান্তর করো।
- **খ:** চার্লসের সূত্রে কেলভিন লাগে।
- **ঘ:** T₂ = 3 × 300 K।

> চার্লস: V/T ধ্রুব (T কেলভিনে)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির চাপে 27 °C তাপমাত্রায় কোনো গ্যাসের আয়তন 3 L। তাপমাত্রা কত °C করলে আয়তন 3 গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"846 °C"},{"key":"b","text":"81 °C"},{"key":"c","text":"900 °C"},{"key":"d","text":"627 °C"}]$j$::jsonb, 'engine:HP1.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$স্থির চাপে 27 °C তাপমাত্রায় কোনো গ্যাসের আয়তন 3 L। তাপমাত্রা কত °C করলে আয়তন 3 গুণ হবে?$j$ and x.source_note = 'engine:HP1.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$V ∝ T (কেলভিন): T₂ = 3 × 300 = 900 K।
t₂ = 900 − 273 = 627 °C।

অন্যগুলো কেন নয়:
- **ক:** T₂ = 3 × 300 K।
- **খ:** চার্লসের সূত্রে কেলভিন লাগে।
- **গ:** এটা কেলভিনে; °C এ রূপান্তর করো।

> চার্লস: V/T ধ্রুব (T কেলভিনে)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির চাপে 127 °C তাপমাত্রায় কোনো গ্যাসের আয়তন 3 L। তাপমাত্রা কত °C করলে আয়তন 3 গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"1200 °C"},{"key":"b","text":"946 °C"},{"key":"c","text":"927 °C"},{"key":"d","text":"381 °C"}]$j$::jsonb, 'engine:HP1.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$স্থির চাপে 127 °C তাপমাত্রায় কোনো গ্যাসের আয়তন 3 L। তাপমাত্রা কত °C করলে আয়তন 3 গুণ হবে?$j$ and x.source_note = 'engine:HP1.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$V ∝ T (কেলভিন): T₂ = 3 × 400 = 1200 K।
t₂ = 1200 − 273 = 927 °C।

অন্যগুলো কেন নয়:
- **ক:** এটা কেলভিনে; °C এ রূপান্তর করো।
- **খ:** T₂ = 3 × 400 K।
- **ঘ:** চার্লসের সূত্রে কেলভিন লাগে।

> চার্লস: V/T ধ্রুব (T কেলভিনে)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.10.1.t002', pg_temp.tid('phy1', 10, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.10.1.t002","topic":1,"level":2,"vars":{"P":{"set":[100,150,200]},"V":{"set":[4,6,8]},"k":{"set":[2,4]}},"variants":[{"stems":["স্থির তাপমাত্রায় {P} kPa চাপে কোনো গ্যাসের আয়তন {V} L। চাপ {k} গুণ করলে আয়তন কত হবে?"],"answer":"V/k","unit":"L","format":"auto","distractors":[{"expr":"V*k","why":"বয়েল: চাপ বাড়লে আয়তন কমে।"},{"expr":"V","why":"PV ধ্রুব।"},{"expr":"V/k/k","why":"V ∝ 1/P।"}],"solution":["P₁V₁ = P₂V₂।","V₂ = {V}/{k} = {=V/k} L।"]}],"concept":["বয়েল: PV ধ্রুব (T স্থির)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির তাপমাত্রায় 200 kPa চাপে কোনো গ্যাসের আয়তন 4 L। চাপ 4 গুণ করলে আয়তন কত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.25 L"},{"key":"b","text":"1 L"},{"key":"c","text":"16 L"},{"key":"d","text":"4 L"}]$j$::jsonb, 'engine:HP1.10.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$স্থির তাপমাত্রায় 200 kPa চাপে কোনো গ্যাসের আয়তন 4 L। চাপ 4 গুণ করলে আয়তন কত হবে?$j$ and x.source_note = 'engine:HP1.10.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P₁V₁ = P₂V₂।
V₂ = 4/4 = 1 L।

অন্যগুলো কেন নয়:
- **ক:** V ∝ 1/P।
- **গ:** বয়েল: চাপ বাড়লে আয়তন কমে।
- **ঘ:** PV ধ্রুব।

> বয়েল: PV ধ্রুব (T স্থির)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির তাপমাত্রায় 100 kPa চাপে কোনো গ্যাসের আয়তন 6 L। চাপ 2 গুণ করলে আয়তন কত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.5 L"},{"key":"b","text":"3 L"},{"key":"c","text":"6 L"},{"key":"d","text":"12 L"}]$j$::jsonb, 'engine:HP1.10.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$স্থির তাপমাত্রায় 100 kPa চাপে কোনো গ্যাসের আয়তন 6 L। চাপ 2 গুণ করলে আয়তন কত হবে?$j$ and x.source_note = 'engine:HP1.10.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P₁V₁ = P₂V₂।
V₂ = 6/2 = 3 L।

অন্যগুলো কেন নয়:
- **ক:** V ∝ 1/P।
- **গ:** PV ধ্রুব।
- **ঘ:** বয়েল: চাপ বাড়লে আয়তন কমে।

> বয়েল: PV ধ্রুব (T স্থির)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির তাপমাত্রায় 100 kPa চাপে কোনো গ্যাসের আয়তন 8 L। চাপ 4 গুণ করলে আয়তন কত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 L"},{"key":"b","text":"0.5 L"},{"key":"c","text":"8 L"},{"key":"d","text":"32 L"}]$j$::jsonb, 'engine:HP1.10.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$স্থির তাপমাত্রায় 100 kPa চাপে কোনো গ্যাসের আয়তন 8 L। চাপ 4 গুণ করলে আয়তন কত হবে?$j$ and x.source_note = 'engine:HP1.10.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P₁V₁ = P₂V₂।
V₂ = 8/4 = 2 L।

অন্যগুলো কেন নয়:
- **খ:** V ∝ 1/P।
- **গ:** PV ধ্রুব।
- **ঘ:** বয়েল: চাপ বাড়লে আয়তন কমে।

> বয়েল: PV ধ্রুব (T স্থির)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির তাপমাত্রায় 150 kPa চাপে কোনো গ্যাসের আয়তন 4 L। চাপ 4 গুণ করলে আয়তন কত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 L"},{"key":"b","text":"16 L"},{"key":"c","text":"1 L"},{"key":"d","text":"0.25 L"}]$j$::jsonb, 'engine:HP1.10.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$স্থির তাপমাত্রায় 150 kPa চাপে কোনো গ্যাসের আয়তন 4 L। চাপ 4 গুণ করলে আয়তন কত হবে?$j$ and x.source_note = 'engine:HP1.10.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P₁V₁ = P₂V₂।
V₂ = 4/4 = 1 L।

অন্যগুলো কেন নয়:
- **ক:** PV ধ্রুব।
- **খ:** বয়েল: চাপ বাড়লে আয়তন কমে।
- **ঘ:** V ∝ 1/P।

> বয়েল: PV ধ্রুব (T স্থির)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির তাপমাত্রায় 150 kPa চাপে কোনো গ্যাসের আয়তন 6 L। চাপ 4 গুণ করলে আয়তন কত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{3}{8}$ L"},{"key":"b","text":"24 L"},{"key":"c","text":"1.5 L"},{"key":"d","text":"6 L"}]$j$::jsonb, 'engine:HP1.10.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$স্থির তাপমাত্রায় 150 kPa চাপে কোনো গ্যাসের আয়তন 6 L। চাপ 4 গুণ করলে আয়তন কত হবে?$j$ and x.source_note = 'engine:HP1.10.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P₁V₁ = P₂V₂।
V₂ = 6/4 = 1.5 L।

অন্যগুলো কেন নয়:
- **ক:** V ∝ 1/P।
- **খ:** বয়েল: চাপ বাড়লে আয়তন কমে।
- **ঘ:** PV ধ্রুব।

> বয়েল: PV ধ্রুব (T স্থির)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির তাপমাত্রায় 150 kPa চাপে কোনো গ্যাসের আয়তন 4 L। চাপ 2 গুণ করলে আয়তন কত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 L"},{"key":"b","text":"2 L"},{"key":"c","text":"8 L"},{"key":"d","text":"4 L"}]$j$::jsonb, 'engine:HP1.10.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$স্থির তাপমাত্রায় 150 kPa চাপে কোনো গ্যাসের আয়তন 4 L। চাপ 2 গুণ করলে আয়তন কত হবে?$j$ and x.source_note = 'engine:HP1.10.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P₁V₁ = P₂V₂।
V₂ = 4/2 = 2 L।

অন্যগুলো কেন নয়:
- **ক:** V ∝ 1/P।
- **গ:** বয়েল: চাপ বাড়লে আয়তন কমে।
- **ঘ:** PV ধ্রুব।

> বয়েল: PV ধ্রুব (T স্থির)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির তাপমাত্রায় 200 kPa চাপে কোনো গ্যাসের আয়তন 8 L। চাপ 4 গুণ করলে আয়তন কত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8 L"},{"key":"b","text":"0.5 L"},{"key":"c","text":"32 L"},{"key":"d","text":"2 L"}]$j$::jsonb, 'engine:HP1.10.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$স্থির তাপমাত্রায় 200 kPa চাপে কোনো গ্যাসের আয়তন 8 L। চাপ 4 গুণ করলে আয়তন কত হবে?$j$ and x.source_note = 'engine:HP1.10.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P₁V₁ = P₂V₂।
V₂ = 8/4 = 2 L।

অন্যগুলো কেন নয়:
- **ক:** PV ধ্রুব।
- **খ:** V ∝ 1/P।
- **গ:** বয়েল: চাপ বাড়লে আয়তন কমে।

> বয়েল: PV ধ্রুব (T স্থির)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির তাপমাত্রায় 100 kPa চাপে কোনো গ্যাসের আয়তন 8 L। চাপ 4 গুণ করলে আয়তন কত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.5 L"},{"key":"b","text":"8 L"},{"key":"c","text":"32 L"},{"key":"d","text":"2 L"}]$j$::jsonb, 'engine:HP1.10.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$স্থির তাপমাত্রায় 100 kPa চাপে কোনো গ্যাসের আয়তন 8 L। চাপ 4 গুণ করলে আয়তন কত হবে?$j$ and x.source_note = 'engine:HP1.10.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P₁V₁ = P₂V₂।
V₂ = 8/4 = 2 L।

অন্যগুলো কেন নয়:
- **ক:** V ∝ 1/P।
- **খ:** PV ধ্রুব।
- **গ:** বয়েল: চাপ বাড়লে আয়তন কমে।

> বয়েল: PV ধ্রুব (T স্থির)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির তাপমাত্রায় 200 kPa চাপে কোনো গ্যাসের আয়তন 8 L। চাপ 4 গুণ করলে আয়তন কত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"32 L"},{"key":"b","text":"2 L"},{"key":"c","text":"0.5 L"},{"key":"d","text":"8 L"}]$j$::jsonb, 'engine:HP1.10.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$স্থির তাপমাত্রায় 200 kPa চাপে কোনো গ্যাসের আয়তন 8 L। চাপ 4 গুণ করলে আয়তন কত হবে?$j$ and x.source_note = 'engine:HP1.10.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P₁V₁ = P₂V₂।
V₂ = 8/4 = 2 L।

অন্যগুলো কেন নয়:
- **ক:** বয়েল: চাপ বাড়লে আয়তন কমে।
- **গ:** V ∝ 1/P।
- **ঘ:** PV ধ্রুব।

> বয়েল: PV ধ্রুব (T স্থির)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির তাপমাত্রায় 150 kPa চাপে কোনো গ্যাসের আয়তন 8 L। চাপ 2 গুণ করলে আয়তন কত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8 L"},{"key":"b","text":"2 L"},{"key":"c","text":"4 L"},{"key":"d","text":"16 L"}]$j$::jsonb, 'engine:HP1.10.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$স্থির তাপমাত্রায় 150 kPa চাপে কোনো গ্যাসের আয়তন 8 L। চাপ 2 গুণ করলে আয়তন কত হবে?$j$ and x.source_note = 'engine:HP1.10.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P₁V₁ = P₂V₂।
V₂ = 8/2 = 4 L।

অন্যগুলো কেন নয়:
- **ক:** PV ধ্রুব।
- **খ:** V ∝ 1/P।
- **ঘ:** বয়েল: চাপ বাড়লে আয়তন কমে।

> বয়েল: PV ধ্রুব (T স্থির)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.10.3.t001', pg_temp.tid('phy1', 10, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.10.3.t001","topic":3,"level":2,"vars":{"k":{"set":[4,9,16]}},"variants":[{"stems":["কোনো গ্যাসের পরম তাপমাত্রা {k} গুণ করলে অণুর মূল গড় বর্গবেগ (rms) কত গুণ হবে?"],"answer":"sqrt(k)","format":"int","distractors":[{"expr":"k","why":"c_rms ∝ √T।"},{"expr":"k*k","why":"√ নাও।"},{"expr":"1","why":"তাপমাত্রায় নির্ভর করে।"}],"solution":["c_rms = √(3RT/M) ∝ √T।","→ √{k} = {=sqrt(k)} গুণ।"]},{"stems":["একই তাপমাত্রায় হাইড্রোজেন (M = 2) ও অক্সিজেন (M = 32) অণুর rms বেগের অনুপাত কত?"],"answer_text":"4 : 1","distractors":[{"text":"1 : 4","why":"হালকা অণু দ্রুত: c ∝ 1/√M।"},{"text":"16 : 1","why":"বর্গমূল নাও।"},{"text":"1 : 1","why":"গড় গতিশক্তি সমান, বেগ নয়।"}],"solution":["c ∝ 1/√M → √(32/2) = 4।","H₂ : O₂ = 4 : 1।"]}],"concept":["c_rms = √(3RT/M) = √(3P/ρ)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্যাসের পরম তাপমাত্রা 9 গুণ করলে অণুর মূল গড় বর্গবেগ (rms) কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"81"},{"key":"b","text":"9"},{"key":"c","text":"3"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HP1.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$কোনো গ্যাসের পরম তাপমাত্রা 9 গুণ করলে অণুর মূল গড় বর্গবেগ (rms) কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$c_rms = √(3RT/M) ∝ √T।
→ √9 = 3 গুণ।

অন্যগুলো কেন নয়:
- **ক:** √ নাও।
- **খ:** c_rms ∝ √T।
- **ঘ:** তাপমাত্রায় নির্ভর করে।

> c_rms = √(3RT/M) = √(3P/ρ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একই তাপমাত্রায় হাইড্রোজেন (M = 2) ও অক্সিজেন (M = 32) অণুর rms বেগের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 : 1"},{"key":"b","text":"16 : 1"},{"key":"c","text":"4 : 1"},{"key":"d","text":"1 : 4"}]$j$::jsonb, 'engine:HP1.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$একই তাপমাত্রায় হাইড্রোজেন (M = 2) ও অক্সিজেন (M = 32) অণুর rms বেগের অনুপাত কত?$j$ and x.source_note = 'engine:HP1.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$c ∝ 1/√M → √(32/2) = 4।
H₂ : O₂ = 4 : 1।

অন্যগুলো কেন নয়:
- **ক:** গড় গতিশক্তি সমান, বেগ নয়।
- **খ:** বর্গমূল নাও।
- **ঘ:** হালকা অণু দ্রুত: c ∝ 1/√M।

> c_rms = √(3RT/M) = √(3P/ρ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একই তাপমাত্রায় হাইড্রোজেন (M = 2) ও অক্সিজেন (M = 32) অণুর rms বেগের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16 : 1"},{"key":"b","text":"1 : 4"},{"key":"c","text":"4 : 1"},{"key":"d","text":"1 : 1"}]$j$::jsonb, 'engine:HP1.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$একই তাপমাত্রায় হাইড্রোজেন (M = 2) ও অক্সিজেন (M = 32) অণুর rms বেগের অনুপাত কত?$j$ and x.source_note = 'engine:HP1.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$c ∝ 1/√M → √(32/2) = 4।
H₂ : O₂ = 4 : 1।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নাও।
- **খ:** হালকা অণু দ্রুত: c ∝ 1/√M।
- **ঘ:** গড় গতিশক্তি সমান, বেগ নয়।

> c_rms = √(3RT/M) = √(3P/ρ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একই তাপমাত্রায় হাইড্রোজেন (M = 2) ও অক্সিজেন (M = 32) অণুর rms বেগের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 : 1"},{"key":"b","text":"16 : 1"},{"key":"c","text":"1 : 1"},{"key":"d","text":"1 : 4"}]$j$::jsonb, 'engine:HP1.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$একই তাপমাত্রায় হাইড্রোজেন (M = 2) ও অক্সিজেন (M = 32) অণুর rms বেগের অনুপাত কত?$j$ and x.source_note = 'engine:HP1.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$c ∝ 1/√M → √(32/2) = 4।
H₂ : O₂ = 4 : 1।

অন্যগুলো কেন নয়:
- **খ:** বর্গমূল নাও।
- **গ:** গড় গতিশক্তি সমান, বেগ নয়।
- **ঘ:** হালকা অণু দ্রুত: c ∝ 1/√M।

> c_rms = √(3RT/M) = √(3P/ρ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্যাসের পরম তাপমাত্রা 4 গুণ করলে অণুর মূল গড় বর্গবেগ (rms) কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"2"},{"key":"c","text":"16"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HP1.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$কোনো গ্যাসের পরম তাপমাত্রা 4 গুণ করলে অণুর মূল গড় বর্গবেগ (rms) কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$c_rms = √(3RT/M) ∝ √T।
→ √4 = 2 গুণ।

অন্যগুলো কেন নয়:
- **ক:** c_rms ∝ √T।
- **গ:** √ নাও।
- **ঘ:** তাপমাত্রায় নির্ভর করে।

> c_rms = √(3RT/M) = √(3P/ρ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একই তাপমাত্রায় হাইড্রোজেন (M = 2) ও অক্সিজেন (M = 32) অণুর rms বেগের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 : 4"},{"key":"b","text":"4 : 1"},{"key":"c","text":"1 : 1"},{"key":"d","text":"16 : 1"}]$j$::jsonb, 'engine:HP1.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$একই তাপমাত্রায় হাইড্রোজেন (M = 2) ও অক্সিজেন (M = 32) অণুর rms বেগের অনুপাত কত?$j$ and x.source_note = 'engine:HP1.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$c ∝ 1/√M → √(32/2) = 4।
H₂ : O₂ = 4 : 1।

অন্যগুলো কেন নয়:
- **ক:** হালকা অণু দ্রুত: c ∝ 1/√M।
- **গ:** গড় গতিশক্তি সমান, বেগ নয়।
- **ঘ:** বর্গমূল নাও।

> c_rms = √(3RT/M) = √(3P/ρ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একই তাপমাত্রায় হাইড্রোজেন (M = 2) ও অক্সিজেন (M = 32) অণুর rms বেগের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 : 1"},{"key":"b","text":"4 : 1"},{"key":"c","text":"1 : 4"},{"key":"d","text":"16 : 1"}]$j$::jsonb, 'engine:HP1.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$একই তাপমাত্রায় হাইড্রোজেন (M = 2) ও অক্সিজেন (M = 32) অণুর rms বেগের অনুপাত কত?$j$ and x.source_note = 'engine:HP1.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$c ∝ 1/√M → √(32/2) = 4।
H₂ : O₂ = 4 : 1।

অন্যগুলো কেন নয়:
- **ক:** গড় গতিশক্তি সমান, বেগ নয়।
- **গ:** হালকা অণু দ্রুত: c ∝ 1/√M।
- **ঘ:** বর্গমূল নাও।

> c_rms = √(3RT/M) = √(3P/ρ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একই তাপমাত্রায় হাইড্রোজেন (M = 2) ও অক্সিজেন (M = 32) অণুর rms বেগের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 : 1"},{"key":"b","text":"1 : 4"},{"key":"c","text":"16 : 1"},{"key":"d","text":"4 : 1"}]$j$::jsonb, 'engine:HP1.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$একই তাপমাত্রায় হাইড্রোজেন (M = 2) ও অক্সিজেন (M = 32) অণুর rms বেগের অনুপাত কত?$j$ and x.source_note = 'engine:HP1.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$c ∝ 1/√M → √(32/2) = 4।
H₂ : O₂ = 4 : 1।

অন্যগুলো কেন নয়:
- **ক:** গড় গতিশক্তি সমান, বেগ নয়।
- **খ:** হালকা অণু দ্রুত: c ∝ 1/√M।
- **গ:** বর্গমূল নাও।

> c_rms = √(3RT/M) = √(3P/ρ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একই তাপমাত্রায় হাইড্রোজেন (M = 2) ও অক্সিজেন (M = 32) অণুর rms বেগের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 : 4"},{"key":"b","text":"1 : 1"},{"key":"c","text":"4 : 1"},{"key":"d","text":"16 : 1"}]$j$::jsonb, 'engine:HP1.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$একই তাপমাত্রায় হাইড্রোজেন (M = 2) ও অক্সিজেন (M = 32) অণুর rms বেগের অনুপাত কত?$j$ and x.source_note = 'engine:HP1.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$c ∝ 1/√M → √(32/2) = 4।
H₂ : O₂ = 4 : 1।

অন্যগুলো কেন নয়:
- **ক:** হালকা অণু দ্রুত: c ∝ 1/√M।
- **খ:** গড় গতিশক্তি সমান, বেগ নয়।
- **ঘ:** বর্গমূল নাও।

> c_rms = √(3RT/M) = √(3P/ρ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্যাসের পরম তাপমাত্রা 9 গুণ করলে অণুর মূল গড় বর্গবেগ (rms) কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"81"},{"key":"b","text":"3"},{"key":"c","text":"1"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:HP1.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$কোনো গ্যাসের পরম তাপমাত্রা 9 গুণ করলে অণুর মূল গড় বর্গবেগ (rms) কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$c_rms = √(3RT/M) ∝ √T।
→ √9 = 3 গুণ।

অন্যগুলো কেন নয়:
- **ক:** √ নাও।
- **গ:** তাপমাত্রায় নির্ভর করে।
- **ঘ:** c_rms ∝ √T।

> c_rms = √(3RT/M) = √(3P/ρ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একই তাপমাত্রায় হাইড্রোজেন (M = 2) ও অক্সিজেন (M = 32) অণুর rms বেগের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 : 1"},{"key":"b","text":"1 : 1"},{"key":"c","text":"1 : 4"},{"key":"d","text":"16 : 1"}]$j$::jsonb, 'engine:HP1.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$একই তাপমাত্রায় হাইড্রোজেন (M = 2) ও অক্সিজেন (M = 32) অণুর rms বেগের অনুপাত কত?$j$ and x.source_note = 'engine:HP1.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$c ∝ 1/√M → √(32/2) = 4।
H₂ : O₂ = 4 : 1।

অন্যগুলো কেন নয়:
- **খ:** গড় গতিশক্তি সমান, বেগ নয়।
- **গ:** হালকা অণু দ্রুত: c ∝ 1/√M।
- **ঘ:** বর্গমূল নাও।

> c_rms = √(3RT/M) = √(3P/ρ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একই তাপমাত্রায় হাইড্রোজেন (M = 2) ও অক্সিজেন (M = 32) অণুর rms বেগের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 : 4"},{"key":"b","text":"16 : 1"},{"key":"c","text":"1 : 1"},{"key":"d","text":"4 : 1"}]$j$::jsonb, 'engine:HP1.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$একই তাপমাত্রায় হাইড্রোজেন (M = 2) ও অক্সিজেন (M = 32) অণুর rms বেগের অনুপাত কত?$j$ and x.source_note = 'engine:HP1.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$c ∝ 1/√M → √(32/2) = 4।
H₂ : O₂ = 4 : 1।

অন্যগুলো কেন নয়:
- **ক:** হালকা অণু দ্রুত: c ∝ 1/√M।
- **খ:** বর্গমূল নাও।
- **গ:** গড় গতিশক্তি সমান, বেগ নয়।

> c_rms = √(3RT/M) = √(3P/ρ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একই তাপমাত্রায় হাইড্রোজেন (M = 2) ও অক্সিজেন (M = 32) অণুর rms বেগের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 : 1"},{"key":"b","text":"1 : 4"},{"key":"c","text":"4 : 1"},{"key":"d","text":"16 : 1"}]$j$::jsonb, 'engine:HP1.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$একই তাপমাত্রায় হাইড্রোজেন (M = 2) ও অক্সিজেন (M = 32) অণুর rms বেগের অনুপাত কত?$j$ and x.source_note = 'engine:HP1.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$c ∝ 1/√M → √(32/2) = 4।
H₂ : O₂ = 4 : 1।

অন্যগুলো কেন নয়:
- **ক:** গড় গতিশক্তি সমান, বেগ নয়।
- **খ:** হালকা অণু দ্রুত: c ∝ 1/√M।
- **ঘ:** বর্গমূল নাও।

> c_rms = √(3RT/M) = √(3P/ρ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্যাসের পরম তাপমাত্রা 16 গুণ করলে অণুর মূল গড় বর্গবেগ (rms) কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"256"},{"key":"c","text":"1"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:HP1.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$কোনো গ্যাসের পরম তাপমাত্রা 16 গুণ করলে অণুর মূল গড় বর্গবেগ (rms) কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$c_rms = √(3RT/M) ∝ √T।
→ √16 = 4 গুণ।

অন্যগুলো কেন নয়:
- **খ:** √ নাও।
- **গ:** তাপমাত্রায় নির্ভর করে।
- **ঘ:** c_rms ∝ √T।

> c_rms = √(3RT/M) = √(3P/ρ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্যাসের পরম তাপমাত্রা 9 গুণ করলে অণুর মূল গড় বর্গবেগ (rms) কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9"},{"key":"b","text":"81"},{"key":"c","text":"1"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HP1.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$কোনো গ্যাসের পরম তাপমাত্রা 9 গুণ করলে অণুর মূল গড় বর্গবেগ (rms) কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$c_rms = √(3RT/M) ∝ √T।
→ √9 = 3 গুণ।

অন্যগুলো কেন নয়:
- **ক:** c_rms ∝ √T।
- **খ:** √ নাও।
- **গ:** তাপমাত্রায় নির্ভর করে।

> c_rms = √(3RT/M) = √(3P/ρ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্যাসের পরম তাপমাত্রা 9 গুণ করলে অণুর মূল গড় বর্গবেগ (rms) কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"9"},{"key":"c","text":"1"},{"key":"d","text":"81"}]$j$::jsonb, 'engine:HP1.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$কোনো গ্যাসের পরম তাপমাত্রা 9 গুণ করলে অণুর মূল গড় বর্গবেগ (rms) কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$c_rms = √(3RT/M) ∝ √T।
→ √9 = 3 গুণ।

অন্যগুলো কেন নয়:
- **খ:** c_rms ∝ √T।
- **গ:** তাপমাত্রায় নির্ভর করে।
- **ঘ:** √ নাও।

> c_rms = √(3RT/M) = √(3P/ρ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্যাসের পরম তাপমাত্রা 4 গুণ করলে অণুর মূল গড় বর্গবেগ (rms) কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"4"},{"key":"c","text":"1"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HP1.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$কোনো গ্যাসের পরম তাপমাত্রা 4 গুণ করলে অণুর মূল গড় বর্গবেগ (rms) কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$c_rms = √(3RT/M) ∝ √T।
→ √4 = 2 গুণ।

অন্যগুলো কেন নয়:
- **ক:** √ নাও।
- **খ:** c_rms ∝ √T।
- **গ:** তাপমাত্রায় নির্ভর করে।

> c_rms = √(3RT/M) = √(3P/ρ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একই তাপমাত্রায় হাইড্রোজেন (M = 2) ও অক্সিজেন (M = 32) অণুর rms বেগের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16 : 1"},{"key":"b","text":"4 : 1"},{"key":"c","text":"1 : 1"},{"key":"d","text":"1 : 4"}]$j$::jsonb, 'engine:HP1.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$একই তাপমাত্রায় হাইড্রোজেন (M = 2) ও অক্সিজেন (M = 32) অণুর rms বেগের অনুপাত কত?$j$ and x.source_note = 'engine:HP1.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$c ∝ 1/√M → √(32/2) = 4।
H₂ : O₂ = 4 : 1।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নাও।
- **গ:** গড় গতিশক্তি সমান, বেগ নয়।
- **ঘ:** হালকা অণু দ্রুত: c ∝ 1/√M।

> c_rms = √(3RT/M) = √(3P/ρ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্যাসের পরম তাপমাত্রা 4 গুণ করলে অণুর মূল গড় বর্গবেগ (rms) কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"4"},{"key":"c","text":"16"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HP1.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$কোনো গ্যাসের পরম তাপমাত্রা 4 গুণ করলে অণুর মূল গড় বর্গবেগ (rms) কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$c_rms = √(3RT/M) ∝ √T।
→ √4 = 2 গুণ।

অন্যগুলো কেন নয়:
- **ক:** তাপমাত্রায় নির্ভর করে।
- **খ:** c_rms ∝ √T।
- **গ:** √ নাও।

> c_rms = √(3RT/M) = √(3P/ρ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একই তাপমাত্রায় হাইড্রোজেন (M = 2) ও অক্সিজেন (M = 32) অণুর rms বেগের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16 : 1"},{"key":"b","text":"1 : 4"},{"key":"c","text":"1 : 1"},{"key":"d","text":"4 : 1"}]$j$::jsonb, 'engine:HP1.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$একই তাপমাত্রায় হাইড্রোজেন (M = 2) ও অক্সিজেন (M = 32) অণুর rms বেগের অনুপাত কত?$j$ and x.source_note = 'engine:HP1.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$c ∝ 1/√M → √(32/2) = 4।
H₂ : O₂ = 4 : 1।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নাও।
- **খ:** হালকা অণু দ্রুত: c ∝ 1/√M।
- **গ:** গড় গতিশক্তি সমান, বেগ নয়।

> c_rms = √(3RT/M) = √(3P/ρ)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.10.2.t001', pg_temp.tid('phy1', 10, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.10.2.t001","topic":2,"level":2,"contexts":[{"t":27,"T":300,"a":"6.21\\times10^{-21}","b":"4.14\\times10^{-21}","c":"5.59\\times10^{-22}","d":"2.07\\times10^{-21}"},{"t":127,"T":400,"a":"8.28\\times10^{-21}","b":"5.52\\times10^{-21}","c":"2.63\\times10^{-21}","d":"2.76\\times10^{-21}"},{"t":227,"T":500,"a":"1.03\\times10^{-20}","b":"6.90\\times10^{-21}","c":"4.70\\times10^{-21}","d":"3.45\\times10^{-21}"},{"t":327,"T":600,"a":"1.24\\times10^{-20}","b":"8.28\\times10^{-21}","c":"6.77\\times10^{-21}","d":"4.14\\times10^{-21}"}],"variants":[{"stems":["{t} °C তাপমাত্রায় কোনো গ্যাসের একটি অণুর গড় গতিশক্তি কত? (k_B = 1.38×10⁻²³ J/K)"],"answer_text":"${a}$ J","distractors":[{"text":"${b}$ J","why":"E = (3/2)k_BT।"},{"text":"${c}$ J","why":"কেলভিন ব্যবহার করো।"},{"text":"${d}$ J","why":"প্রতি স্বাধীনতার মাত্রায় ½k_BT; চলনের মাত্রা তিনটি।"}],"solution":["E = (3/2)k_BT, T = {T} K।","= ${a}$ J।"]}],"concept":["গড় চলন গতিশক্তি (3/2)k_BT — শুধু তাপমাত্রার ওপর নির্ভর করে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$27 °C তাপমাত্রায় কোনো গ্যাসের একটি অণুর গড় গতিশক্তি কত? (k_B = 1.38×10⁻²³ J/K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$6.21\\times10^{-21}$ J"},{"key":"b","text":"$2.07\\times10^{-21}$ J"},{"key":"c","text":"$5.59\\times10^{-22}$ J"},{"key":"d","text":"$4.14\\times10^{-21}$ J"}]$j$::jsonb, 'engine:HP1.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 2) and not exists (select 1 from questions x where x.body = $j$27 °C তাপমাত্রায় কোনো গ্যাসের একটি অণুর গড় গতিশক্তি কত? (k_B = 1.38×10⁻²³ J/K)$j$ and x.source_note = 'engine:HP1.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E = (3/2)k_BT, T = 300 K।
= $6.21\times10^{-21}$ J।

অন্যগুলো কেন নয়:
- **খ:** প্রতি স্বাধীনতার মাত্রায় ½k_BT; চলনের মাত্রা তিনটি।
- **গ:** কেলভিন ব্যবহার করো।
- **ঘ:** E = (3/2)k_BT।

> গড় চলন গতিশক্তি (3/2)k_BT — শুধু তাপমাত্রার ওপর নির্ভর করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$127 °C তাপমাত্রায় কোনো গ্যাসের একটি অণুর গড় গতিশক্তি কত? (k_B = 1.38×10⁻²³ J/K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$8.28\\times10^{-21}$ J"},{"key":"b","text":"$2.76\\times10^{-21}$ J"},{"key":"c","text":"$5.52\\times10^{-21}$ J"},{"key":"d","text":"$2.63\\times10^{-21}$ J"}]$j$::jsonb, 'engine:HP1.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 2) and not exists (select 1 from questions x where x.body = $j$127 °C তাপমাত্রায় কোনো গ্যাসের একটি অণুর গড় গতিশক্তি কত? (k_B = 1.38×10⁻²³ J/K)$j$ and x.source_note = 'engine:HP1.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E = (3/2)k_BT, T = 400 K।
= $8.28\times10^{-21}$ J।

অন্যগুলো কেন নয়:
- **খ:** প্রতি স্বাধীনতার মাত্রায় ½k_BT; চলনের মাত্রা তিনটি।
- **গ:** E = (3/2)k_BT।
- **ঘ:** কেলভিন ব্যবহার করো।

> গড় চলন গতিশক্তি (3/2)k_BT — শুধু তাপমাত্রার ওপর নির্ভর করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$327 °C তাপমাত্রায় কোনো গ্যাসের একটি অণুর গড় গতিশক্তি কত? (k_B = 1.38×10⁻²³ J/K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$4.14\\times10^{-21}$ J"},{"key":"b","text":"$1.24\\times10^{-20}$ J"},{"key":"c","text":"$8.28\\times10^{-21}$ J"},{"key":"d","text":"$6.77\\times10^{-21}$ J"}]$j$::jsonb, 'engine:HP1.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 2) and not exists (select 1 from questions x where x.body = $j$327 °C তাপমাত্রায় কোনো গ্যাসের একটি অণুর গড় গতিশক্তি কত? (k_B = 1.38×10⁻²³ J/K)$j$ and x.source_note = 'engine:HP1.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E = (3/2)k_BT, T = 600 K।
= $1.24\times10^{-20}$ J।

অন্যগুলো কেন নয়:
- **ক:** প্রতি স্বাধীনতার মাত্রায় ½k_BT; চলনের মাত্রা তিনটি।
- **গ:** E = (3/2)k_BT।
- **ঘ:** কেলভিন ব্যবহার করো।

> গড় চলন গতিশক্তি (3/2)k_BT — শুধু তাপমাত্রার ওপর নির্ভর করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$27 °C তাপমাত্রায় কোনো গ্যাসের একটি অণুর গড় গতিশক্তি কত? (k_B = 1.38×10⁻²³ J/K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$4.14\\times10^{-21}$ J"},{"key":"b","text":"$6.21\\times10^{-21}$ J"},{"key":"c","text":"$5.59\\times10^{-22}$ J"},{"key":"d","text":"$2.07\\times10^{-21}$ J"}]$j$::jsonb, 'engine:HP1.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 2) and not exists (select 1 from questions x where x.body = $j$27 °C তাপমাত্রায় কোনো গ্যাসের একটি অণুর গড় গতিশক্তি কত? (k_B = 1.38×10⁻²³ J/K)$j$ and x.source_note = 'engine:HP1.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E = (3/2)k_BT, T = 300 K।
= $6.21\times10^{-21}$ J।

অন্যগুলো কেন নয়:
- **ক:** E = (3/2)k_BT।
- **গ:** কেলভিন ব্যবহার করো।
- **ঘ:** প্রতি স্বাধীনতার মাত্রায় ½k_BT; চলনের মাত্রা তিনটি।

> গড় চলন গতিশক্তি (3/2)k_BT — শুধু তাপমাত্রার ওপর নির্ভর করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$227 °C তাপমাত্রায় কোনো গ্যাসের একটি অণুর গড় গতিশক্তি কত? (k_B = 1.38×10⁻²³ J/K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$6.90\\times10^{-21}$ J"},{"key":"b","text":"$3.45\\times10^{-21}$ J"},{"key":"c","text":"$1.03\\times10^{-20}$ J"},{"key":"d","text":"$4.70\\times10^{-21}$ J"}]$j$::jsonb, 'engine:HP1.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 2) and not exists (select 1 from questions x where x.body = $j$227 °C তাপমাত্রায় কোনো গ্যাসের একটি অণুর গড় গতিশক্তি কত? (k_B = 1.38×10⁻²³ J/K)$j$ and x.source_note = 'engine:HP1.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E = (3/2)k_BT, T = 500 K।
= $1.03\times10^{-20}$ J।

অন্যগুলো কেন নয়:
- **ক:** E = (3/2)k_BT।
- **খ:** প্রতি স্বাধীনতার মাত্রায় ½k_BT; চলনের মাত্রা তিনটি।
- **ঘ:** কেলভিন ব্যবহার করো।

> গড় চলন গতিশক্তি (3/2)k_BT — শুধু তাপমাত্রার ওপর নির্ভর করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$27 °C তাপমাত্রায় কোনো গ্যাসের একটি অণুর গড় গতিশক্তি কত? (k_B = 1.38×10⁻²³ J/K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$2.07\\times10^{-21}$ J"},{"key":"b","text":"$4.14\\times10^{-21}$ J"},{"key":"c","text":"$5.59\\times10^{-22}$ J"},{"key":"d","text":"$6.21\\times10^{-21}$ J"}]$j$::jsonb, 'engine:HP1.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 2) and not exists (select 1 from questions x where x.body = $j$27 °C তাপমাত্রায় কোনো গ্যাসের একটি অণুর গড় গতিশক্তি কত? (k_B = 1.38×10⁻²³ J/K)$j$ and x.source_note = 'engine:HP1.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E = (3/2)k_BT, T = 300 K।
= $6.21\times10^{-21}$ J।

অন্যগুলো কেন নয়:
- **ক:** প্রতি স্বাধীনতার মাত্রায় ½k_BT; চলনের মাত্রা তিনটি।
- **খ:** E = (3/2)k_BT।
- **গ:** কেলভিন ব্যবহার করো।

> গড় চলন গতিশক্তি (3/2)k_BT — শুধু তাপমাত্রার ওপর নির্ভর করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$27 °C তাপমাত্রায় কোনো গ্যাসের একটি অণুর গড় গতিশক্তি কত? (k_B = 1.38×10⁻²³ J/K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$4.14\\times10^{-21}$ J"},{"key":"b","text":"$6.21\\times10^{-21}$ J"},{"key":"c","text":"$2.07\\times10^{-21}$ J"},{"key":"d","text":"$5.59\\times10^{-22}$ J"}]$j$::jsonb, 'engine:HP1.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 2) and not exists (select 1 from questions x where x.body = $j$27 °C তাপমাত্রায় কোনো গ্যাসের একটি অণুর গড় গতিশক্তি কত? (k_B = 1.38×10⁻²³ J/K)$j$ and x.source_note = 'engine:HP1.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E = (3/2)k_BT, T = 300 K।
= $6.21\times10^{-21}$ J।

অন্যগুলো কেন নয়:
- **ক:** E = (3/2)k_BT।
- **গ:** প্রতি স্বাধীনতার মাত্রায় ½k_BT; চলনের মাত্রা তিনটি।
- **ঘ:** কেলভিন ব্যবহার করো।

> গড় চলন গতিশক্তি (3/2)k_BT — শুধু তাপমাত্রার ওপর নির্ভর করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$27 °C তাপমাত্রায় কোনো গ্যাসের একটি অণুর গড় গতিশক্তি কত? (k_B = 1.38×10⁻²³ J/K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$6.21\\times10^{-21}$ J"},{"key":"b","text":"$5.59\\times10^{-22}$ J"},{"key":"c","text":"$2.07\\times10^{-21}$ J"},{"key":"d","text":"$4.14\\times10^{-21}$ J"}]$j$::jsonb, 'engine:HP1.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 2) and not exists (select 1 from questions x where x.body = $j$27 °C তাপমাত্রায় কোনো গ্যাসের একটি অণুর গড় গতিশক্তি কত? (k_B = 1.38×10⁻²³ J/K)$j$ and x.source_note = 'engine:HP1.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E = (3/2)k_BT, T = 300 K।
= $6.21\times10^{-21}$ J।

অন্যগুলো কেন নয়:
- **খ:** কেলভিন ব্যবহার করো।
- **গ:** প্রতি স্বাধীনতার মাত্রায় ½k_BT; চলনের মাত্রা তিনটি।
- **ঘ:** E = (3/2)k_BT।

> গড় চলন গতিশক্তি (3/2)k_BT — শুধু তাপমাত্রার ওপর নির্ভর করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$227 °C তাপমাত্রায় কোনো গ্যাসের একটি অণুর গড় গতিশক্তি কত? (k_B = 1.38×10⁻²³ J/K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$6.90\\times10^{-21}$ J"},{"key":"b","text":"$4.70\\times10^{-21}$ J"},{"key":"c","text":"$1.03\\times10^{-20}$ J"},{"key":"d","text":"$3.45\\times10^{-21}$ J"}]$j$::jsonb, 'engine:HP1.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 2) and not exists (select 1 from questions x where x.body = $j$227 °C তাপমাত্রায় কোনো গ্যাসের একটি অণুর গড় গতিশক্তি কত? (k_B = 1.38×10⁻²³ J/K)$j$ and x.source_note = 'engine:HP1.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E = (3/2)k_BT, T = 500 K।
= $1.03\times10^{-20}$ J।

অন্যগুলো কেন নয়:
- **ক:** E = (3/2)k_BT।
- **খ:** কেলভিন ব্যবহার করো।
- **ঘ:** প্রতি স্বাধীনতার মাত্রায় ½k_BT; চলনের মাত্রা তিনটি।

> গড় চলন গতিশক্তি (3/2)k_BT — শুধু তাপমাত্রার ওপর নির্ভর করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$227 °C তাপমাত্রায় কোনো গ্যাসের একটি অণুর গড় গতিশক্তি কত? (k_B = 1.38×10⁻²³ J/K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$6.90\\times10^{-21}$ J"},{"key":"b","text":"$3.45\\times10^{-21}$ J"},{"key":"c","text":"$4.70\\times10^{-21}$ J"},{"key":"d","text":"$1.03\\times10^{-20}$ J"}]$j$::jsonb, 'engine:HP1.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 2) and not exists (select 1 from questions x where x.body = $j$227 °C তাপমাত্রায় কোনো গ্যাসের একটি অণুর গড় গতিশক্তি কত? (k_B = 1.38×10⁻²³ J/K)$j$ and x.source_note = 'engine:HP1.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E = (3/2)k_BT, T = 500 K।
= $1.03\times10^{-20}$ J।

অন্যগুলো কেন নয়:
- **ক:** E = (3/2)k_BT।
- **খ:** প্রতি স্বাধীনতার মাত্রায় ½k_BT; চলনের মাত্রা তিনটি।
- **গ:** কেলভিন ব্যবহার করো।

> গড় চলন গতিশক্তি (3/2)k_BT — শুধু তাপমাত্রার ওপর নির্ভর করে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.10.4.t001', pg_temp.tid('phy1', 10, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.10.4.t001","topic":4,"level":2,"contexts":[{"g":"এক-পরমাণুক (He)","f":3,"y":"\\dfrac{5}{3}"},{"g":"দ্বি-পরমাণুক (O₂, সাধারণ তাপমাত্রায়)","f":5,"y":"\\dfrac{7}{5}"},{"g":"ত্রি-পরমাণুক অরৈখিক (H₂O)","f":6,"y":"\\dfrac{4}{3}"}],"variants":[{"stems":["{g} গ্যাসের অণুর স্বাধীনতার মাত্রা কত?"],"answer":"f","format":"int","distractors":[{"expr":"f+1","why":"এক-পরমাণুক 3, দ্বি-পরমাণুক 5, অরৈখিক বহু-পরমাণুক 6।"},{"expr":"f-1","why":"চলন 3 + ঘূর্ণন (0, 2 বা 3)।"},{"expr":"2*f","why":"সাধারণ তাপমাত্রায় কম্পন ধরা হয় না।"}],"solution":["{g}: f = {f}।"]},{"stems":["{g} গ্যাসের $\\gamma = C_P/C_V$ কত?"],"answer_text":"${y}$","distractors":[{"text":"$1$","why":"γ = 1 + 2/f > 1।"},{"text":"$\\dfrac{3}{2}$","why":"γ = 1 + 2/f।"},{"text":"$2$","why":"γ = 1 + 2/f, f = {f}।"}],"solution":["γ = 1 + 2/f = 1 + 2/{f} = ${y}$।"]}],"concept":["শক্তির সমবিভাজন: প্রতি মাত্রায় ½k_BT; γ = 1 + 2/f।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$এক-পরমাণুক (He) গ্যাসের অণুর স্বাধীনতার মাত্রা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"2"},{"key":"c","text":"4"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HP1.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 4) and not exists (select 1 from questions x where x.body = $j$এক-পরমাণুক (He) গ্যাসের অণুর স্বাধীনতার মাত্রা কত?$j$ and x.source_note = 'engine:HP1.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$এক-পরমাণুক (He): f = 3।

অন্যগুলো কেন নয়:
- **খ:** চলন 3 + ঘূর্ণন (0, 2 বা 3)।
- **গ:** এক-পরমাণুক 3, দ্বি-পরমাণুক 5, অরৈখিক বহু-পরমাণুক 6।
- **ঘ:** সাধারণ তাপমাত্রায় কম্পন ধরা হয় না।

> শক্তির সমবিভাজন: প্রতি মাত্রায় ½k_BT; γ = 1 + 2/f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ত্রি-পরমাণুক অরৈখিক (H₂O) গ্যাসের অণুর স্বাধীনতার মাত্রা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7"},{"key":"b","text":"12"},{"key":"c","text":"6"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HP1.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 4) and not exists (select 1 from questions x where x.body = $j$ত্রি-পরমাণুক অরৈখিক (H₂O) গ্যাসের অণুর স্বাধীনতার মাত্রা কত?$j$ and x.source_note = 'engine:HP1.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ত্রি-পরমাণুক অরৈখিক (H₂O): f = 6।

অন্যগুলো কেন নয়:
- **ক:** এক-পরমাণুক 3, দ্বি-পরমাণুক 5, অরৈখিক বহু-পরমাণুক 6।
- **খ:** সাধারণ তাপমাত্রায় কম্পন ধরা হয় না।
- **ঘ:** চলন 3 + ঘূর্ণন (0, 2 বা 3)।

> শক্তির সমবিভাজন: প্রতি মাত্রায় ½k_BT; γ = 1 + 2/f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$এক-পরমাণুক (He) গ্যাসের $\gamma = C_P/C_V$ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\dfrac{3}{2}$"},{"key":"b","text":"$1$"},{"key":"c","text":"$\\dfrac{5}{3}$"},{"key":"d","text":"$2$"}]$j$::jsonb, 'engine:HP1.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 4) and not exists (select 1 from questions x where x.body = $j$এক-পরমাণুক (He) গ্যাসের $\gamma = C_P/C_V$ কত?$j$ and x.source_note = 'engine:HP1.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$γ = 1 + 2/f = 1 + 2/3 = $\dfrac{5}{3}$।

অন্যগুলো কেন নয়:
- **ক:** γ = 1 + 2/f।
- **খ:** γ = 1 + 2/f > 1।
- **ঘ:** γ = 1 + 2/f, f = 3।

> শক্তির সমবিভাজন: প্রতি মাত্রায় ½k_BT; γ = 1 + 2/f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ত্রি-পরমাণুক অরৈখিক (H₂O) গ্যাসের $\gamma = C_P/C_V$ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$2$"},{"key":"b","text":"$\\dfrac{4}{3}$"},{"key":"c","text":"$1$"},{"key":"d","text":"$\\dfrac{3}{2}$"}]$j$::jsonb, 'engine:HP1.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 4) and not exists (select 1 from questions x where x.body = $j$ত্রি-পরমাণুক অরৈখিক (H₂O) গ্যাসের $\gamma = C_P/C_V$ কত?$j$ and x.source_note = 'engine:HP1.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$γ = 1 + 2/f = 1 + 2/6 = $\dfrac{4}{3}$।

অন্যগুলো কেন নয়:
- **ক:** γ = 1 + 2/f, f = 6।
- **গ:** γ = 1 + 2/f > 1।
- **ঘ:** γ = 1 + 2/f।

> শক্তির সমবিভাজন: প্রতি মাত্রায় ½k_BT; γ = 1 + 2/f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বি-পরমাণুক (O₂, সাধারণ তাপমাত্রায়) গ্যাসের $\gamma = C_P/C_V$ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\dfrac{7}{5}$"},{"key":"b","text":"$2$"},{"key":"c","text":"$1$"},{"key":"d","text":"$\\dfrac{3}{2}$"}]$j$::jsonb, 'engine:HP1.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 4) and not exists (select 1 from questions x where x.body = $j$দ্বি-পরমাণুক (O₂, সাধারণ তাপমাত্রায়) গ্যাসের $\gamma = C_P/C_V$ কত?$j$ and x.source_note = 'engine:HP1.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$γ = 1 + 2/f = 1 + 2/5 = $\dfrac{7}{5}$।

অন্যগুলো কেন নয়:
- **খ:** γ = 1 + 2/f, f = 5।
- **গ:** γ = 1 + 2/f > 1।
- **ঘ:** γ = 1 + 2/f।

> শক্তির সমবিভাজন: প্রতি মাত্রায় ½k_BT; γ = 1 + 2/f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$এক-পরমাণুক (He) গ্যাসের অণুর স্বাধীনতার মাত্রা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"3"},{"key":"c","text":"2"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HP1.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 4) and not exists (select 1 from questions x where x.body = $j$এক-পরমাণুক (He) গ্যাসের অণুর স্বাধীনতার মাত্রা কত?$j$ and x.source_note = 'engine:HP1.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$এক-পরমাণুক (He): f = 3।

অন্যগুলো কেন নয়:
- **ক:** সাধারণ তাপমাত্রায় কম্পন ধরা হয় না।
- **গ:** চলন 3 + ঘূর্ণন (0, 2 বা 3)।
- **ঘ:** এক-পরমাণুক 3, দ্বি-পরমাণুক 5, অরৈখিক বহু-পরমাণুক 6।

> শক্তির সমবিভাজন: প্রতি মাত্রায় ½k_BT; γ = 1 + 2/f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$এক-পরমাণুক (He) গ্যাসের $\gamma = C_P/C_V$ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\dfrac{5}{3}$"},{"key":"b","text":"$\\dfrac{3}{2}$"},{"key":"c","text":"$1$"},{"key":"d","text":"$2$"}]$j$::jsonb, 'engine:HP1.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 4) and not exists (select 1 from questions x where x.body = $j$এক-পরমাণুক (He) গ্যাসের $\gamma = C_P/C_V$ কত?$j$ and x.source_note = 'engine:HP1.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$γ = 1 + 2/f = 1 + 2/3 = $\dfrac{5}{3}$।

অন্যগুলো কেন নয়:
- **খ:** γ = 1 + 2/f।
- **গ:** γ = 1 + 2/f > 1।
- **ঘ:** γ = 1 + 2/f, f = 3।

> শক্তির সমবিভাজন: প্রতি মাত্রায় ½k_BT; γ = 1 + 2/f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$এক-পরমাণুক (He) গ্যাসের অণুর স্বাধীনতার মাত্রা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"3"},{"key":"c","text":"4"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HP1.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 4) and not exists (select 1 from questions x where x.body = $j$এক-পরমাণুক (He) গ্যাসের অণুর স্বাধীনতার মাত্রা কত?$j$ and x.source_note = 'engine:HP1.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$এক-পরমাণুক (He): f = 3।

অন্যগুলো কেন নয়:
- **ক:** চলন 3 + ঘূর্ণন (0, 2 বা 3)।
- **গ:** এক-পরমাণুক 3, দ্বি-পরমাণুক 5, অরৈখিক বহু-পরমাণুক 6।
- **ঘ:** সাধারণ তাপমাত্রায় কম্পন ধরা হয় না।

> শক্তির সমবিভাজন: প্রতি মাত্রায় ½k_BT; γ = 1 + 2/f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বি-পরমাণুক (O₂, সাধারণ তাপমাত্রায়) গ্যাসের অণুর স্বাধীনতার মাত্রা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"10"},{"key":"c","text":"6"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HP1.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 4) and not exists (select 1 from questions x where x.body = $j$দ্বি-পরমাণুক (O₂, সাধারণ তাপমাত্রায়) গ্যাসের অণুর স্বাধীনতার মাত্রা কত?$j$ and x.source_note = 'engine:HP1.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$দ্বি-পরমাণুক (O₂, সাধারণ তাপমাত্রায়): f = 5।

অন্যগুলো কেন নয়:
- **খ:** সাধারণ তাপমাত্রায় কম্পন ধরা হয় না।
- **গ:** এক-পরমাণুক 3, দ্বি-পরমাণুক 5, অরৈখিক বহু-পরমাণুক 6।
- **ঘ:** চলন 3 + ঘূর্ণন (0, 2 বা 3)।

> শক্তির সমবিভাজন: প্রতি মাত্রায় ½k_BT; γ = 1 + 2/f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$এক-পরমাণুক (He) গ্যাসের $\gamma = C_P/C_V$ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\dfrac{5}{3}$"},{"key":"b","text":"$1$"},{"key":"c","text":"$\\dfrac{3}{2}$"},{"key":"d","text":"$2$"}]$j$::jsonb, 'engine:HP1.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 4) and not exists (select 1 from questions x where x.body = $j$এক-পরমাণুক (He) গ্যাসের $\gamma = C_P/C_V$ কত?$j$ and x.source_note = 'engine:HP1.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$γ = 1 + 2/f = 1 + 2/3 = $\dfrac{5}{3}$।

অন্যগুলো কেন নয়:
- **খ:** γ = 1 + 2/f > 1।
- **গ:** γ = 1 + 2/f।
- **ঘ:** γ = 1 + 2/f, f = 3।

> শক্তির সমবিভাজন: প্রতি মাত্রায় ½k_BT; γ = 1 + 2/f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$এক-পরমাণুক (He) গ্যাসের অণুর স্বাধীনতার মাত্রা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"4"},{"key":"c","text":"2"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HP1.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 4) and not exists (select 1 from questions x where x.body = $j$এক-পরমাণুক (He) গ্যাসের অণুর স্বাধীনতার মাত্রা কত?$j$ and x.source_note = 'engine:HP1.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$এক-পরমাণুক (He): f = 3।

অন্যগুলো কেন নয়:
- **ক:** সাধারণ তাপমাত্রায় কম্পন ধরা হয় না।
- **খ:** এক-পরমাণুক 3, দ্বি-পরমাণুক 5, অরৈখিক বহু-পরমাণুক 6।
- **গ:** চলন 3 + ঘূর্ণন (0, 2 বা 3)।

> শক্তির সমবিভাজন: প্রতি মাত্রায় ½k_BT; γ = 1 + 2/f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বি-পরমাণুক (O₂, সাধারণ তাপমাত্রায়) গ্যাসের অণুর স্বাধীনতার মাত্রা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"4"},{"key":"c","text":"5"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:HP1.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 4) and not exists (select 1 from questions x where x.body = $j$দ্বি-পরমাণুক (O₂, সাধারণ তাপমাত্রায়) গ্যাসের অণুর স্বাধীনতার মাত্রা কত?$j$ and x.source_note = 'engine:HP1.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$দ্বি-পরমাণুক (O₂, সাধারণ তাপমাত্রায়): f = 5।

অন্যগুলো কেন নয়:
- **ক:** এক-পরমাণুক 3, দ্বি-পরমাণুক 5, অরৈখিক বহু-পরমাণুক 6।
- **খ:** চলন 3 + ঘূর্ণন (0, 2 বা 3)।
- **ঘ:** সাধারণ তাপমাত্রায় কম্পন ধরা হয় না।

> শক্তির সমবিভাজন: প্রতি মাত্রায় ½k_BT; γ = 1 + 2/f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$এক-পরমাণুক (He) গ্যাসের $\gamma = C_P/C_V$ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$1$"},{"key":"b","text":"$\\dfrac{5}{3}$"},{"key":"c","text":"$\\dfrac{3}{2}$"},{"key":"d","text":"$2$"}]$j$::jsonb, 'engine:HP1.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 4) and not exists (select 1 from questions x where x.body = $j$এক-পরমাণুক (He) গ্যাসের $\gamma = C_P/C_V$ কত?$j$ and x.source_note = 'engine:HP1.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$γ = 1 + 2/f = 1 + 2/3 = $\dfrac{5}{3}$।

অন্যগুলো কেন নয়:
- **ক:** γ = 1 + 2/f > 1।
- **গ:** γ = 1 + 2/f।
- **ঘ:** γ = 1 + 2/f, f = 3।

> শক্তির সমবিভাজন: প্রতি মাত্রায় ½k_BT; γ = 1 + 2/f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$এক-পরমাণুক (He) গ্যাসের অণুর স্বাধীনতার মাত্রা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"3"},{"key":"c","text":"6"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HP1.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 4) and not exists (select 1 from questions x where x.body = $j$এক-পরমাণুক (He) গ্যাসের অণুর স্বাধীনতার মাত্রা কত?$j$ and x.source_note = 'engine:HP1.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$এক-পরমাণুক (He): f = 3।

অন্যগুলো কেন নয়:
- **ক:** এক-পরমাণুক 3, দ্বি-পরমাণুক 5, অরৈখিক বহু-পরমাণুক 6।
- **গ:** সাধারণ তাপমাত্রায় কম্পন ধরা হয় না।
- **ঘ:** চলন 3 + ঘূর্ণন (0, 2 বা 3)।

> শক্তির সমবিভাজন: প্রতি মাত্রায় ½k_BT; γ = 1 + 2/f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$এক-পরমাণুক (He) গ্যাসের অণুর স্বাধীনতার মাত্রা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"4"},{"key":"c","text":"2"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HP1.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 4) and not exists (select 1 from questions x where x.body = $j$এক-পরমাণুক (He) গ্যাসের অণুর স্বাধীনতার মাত্রা কত?$j$ and x.source_note = 'engine:HP1.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$এক-পরমাণুক (He): f = 3।

অন্যগুলো কেন নয়:
- **খ:** এক-পরমাণুক 3, দ্বি-পরমাণুক 5, অরৈখিক বহু-পরমাণুক 6।
- **গ:** চলন 3 + ঘূর্ণন (0, 2 বা 3)।
- **ঘ:** সাধারণ তাপমাত্রায় কম্পন ধরা হয় না।

> শক্তির সমবিভাজন: প্রতি মাত্রায় ½k_BT; γ = 1 + 2/f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ত্রি-পরমাণুক অরৈখিক (H₂O) গ্যাসের $\gamma = C_P/C_V$ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$2$"},{"key":"b","text":"$\\dfrac{4}{3}$"},{"key":"c","text":"$\\dfrac{3}{2}$"},{"key":"d","text":"$1$"}]$j$::jsonb, 'engine:HP1.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 4) and not exists (select 1 from questions x where x.body = $j$ত্রি-পরমাণুক অরৈখিক (H₂O) গ্যাসের $\gamma = C_P/C_V$ কত?$j$ and x.source_note = 'engine:HP1.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$γ = 1 + 2/f = 1 + 2/6 = $\dfrac{4}{3}$।

অন্যগুলো কেন নয়:
- **ক:** γ = 1 + 2/f, f = 6।
- **গ:** γ = 1 + 2/f।
- **ঘ:** γ = 1 + 2/f > 1।

> শক্তির সমবিভাজন: প্রতি মাত্রায় ½k_BT; γ = 1 + 2/f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ত্রি-পরমাণুক অরৈখিক (H₂O) গ্যাসের অণুর স্বাধীনতার মাত্রা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"12"},{"key":"c","text":"7"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HP1.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 4) and not exists (select 1 from questions x where x.body = $j$ত্রি-পরমাণুক অরৈখিক (H₂O) গ্যাসের অণুর স্বাধীনতার মাত্রা কত?$j$ and x.source_note = 'engine:HP1.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ত্রি-পরমাণুক অরৈখিক (H₂O): f = 6।

অন্যগুলো কেন নয়:
- **খ:** সাধারণ তাপমাত্রায় কম্পন ধরা হয় না।
- **গ:** এক-পরমাণুক 3, দ্বি-পরমাণুক 5, অরৈখিক বহু-পরমাণুক 6।
- **ঘ:** চলন 3 + ঘূর্ণন (0, 2 বা 3)।

> শক্তির সমবিভাজন: প্রতি মাত্রায় ½k_BT; γ = 1 + 2/f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$এক-পরমাণুক (He) গ্যাসের $\gamma = C_P/C_V$ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\dfrac{3}{2}$"},{"key":"b","text":"$\\dfrac{5}{3}$"},{"key":"c","text":"$2$"},{"key":"d","text":"$1$"}]$j$::jsonb, 'engine:HP1.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 4) and not exists (select 1 from questions x where x.body = $j$এক-পরমাণুক (He) গ্যাসের $\gamma = C_P/C_V$ কত?$j$ and x.source_note = 'engine:HP1.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$γ = 1 + 2/f = 1 + 2/3 = $\dfrac{5}{3}$।

অন্যগুলো কেন নয়:
- **ক:** γ = 1 + 2/f।
- **গ:** γ = 1 + 2/f, f = 3।
- **ঘ:** γ = 1 + 2/f > 1।

> শক্তির সমবিভাজন: প্রতি মাত্রায় ½k_BT; γ = 1 + 2/f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ত্রি-পরমাণুক অরৈখিক (H₂O) গ্যাসের $\gamma = C_P/C_V$ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$1$"},{"key":"b","text":"$\\dfrac{3}{2}$"},{"key":"c","text":"$\\dfrac{4}{3}$"},{"key":"d","text":"$2$"}]$j$::jsonb, 'engine:HP1.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 4) and not exists (select 1 from questions x where x.body = $j$ত্রি-পরমাণুক অরৈখিক (H₂O) গ্যাসের $\gamma = C_P/C_V$ কত?$j$ and x.source_note = 'engine:HP1.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$γ = 1 + 2/f = 1 + 2/6 = $\dfrac{4}{3}$।

অন্যগুলো কেন নয়:
- **ক:** γ = 1 + 2/f > 1।
- **খ:** γ = 1 + 2/f।
- **ঘ:** γ = 1 + 2/f, f = 6।

> শক্তির সমবিভাজন: প্রতি মাত্রায় ½k_BT; γ = 1 + 2/f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ত্রি-পরমাণুক অরৈখিক (H₂O) গ্যাসের $\gamma = C_P/C_V$ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\dfrac{3}{2}$"},{"key":"b","text":"$\\dfrac{4}{3}$"},{"key":"c","text":"$2$"},{"key":"d","text":"$1$"}]$j$::jsonb, 'engine:HP1.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 4) and not exists (select 1 from questions x where x.body = $j$ত্রি-পরমাণুক অরৈখিক (H₂O) গ্যাসের $\gamma = C_P/C_V$ কত?$j$ and x.source_note = 'engine:HP1.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$γ = 1 + 2/f = 1 + 2/6 = $\dfrac{4}{3}$।

অন্যগুলো কেন নয়:
- **ক:** γ = 1 + 2/f।
- **গ:** γ = 1 + 2/f, f = 6।
- **ঘ:** γ = 1 + 2/f > 1।

> শক্তির সমবিভাজন: প্রতি মাত্রায় ½k_BT; γ = 1 + 2/f।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.10.6.p001', pg_temp.tid('phy1', 10, 6), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HP1.10.6.p001","topic":6,"level":2,"stems":{"pick_true":["আর্দ্রতা সম্পর্কে কোনটি সঠিক?"],"pick_false":["আর্দ্রতা সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"শিশিরাঙ্কে বাতাস জলীয় বাষ্পে সম্পৃক্ত হয়।","why":"সংজ্ঞা।"},{"text":"আপেক্ষিক আর্দ্রতা = শিশিরাঙ্কে সম্পৃক্ত বাষ্পচাপ ÷ বায়ুর তাপমাত্রায় সম্পৃক্ত বাষ্পচাপ।","why":"f/F।"},{"text":"শিশিরাঙ্ক ও বায়ুর তাপমাত্রা সমান হলে আপেক্ষিক আর্দ্রতা 100%।","why":"সম্পৃক্ত।"},{"text":"আর্দ্রতা বেশি হলে ঘাম শুকাতে দেরি হয়।","why":"বাষ্পীভবন কম।"}],"false":[{"text":"আপেক্ষিক আর্দ্রতা 100% এর বেশি হতে পারে স্বাভাবিক অবস্থায়।","why":"সম্পৃক্ত বাতাস সর্বোচ্চ 100%।"},{"text":"শিশিরাঙ্ক সর্বদা বায়ুর তাপমাত্রার চেয়ে বেশি।","why":"সমান বা কম।"},{"text":"শুকনো আবহাওয়ায় ঘাম দেরিতে শুকায়।","why":"দ্রুত শুকায়।"},{"text":"পরম আর্দ্রতা মানে শতকরা হার।","why":"পরম আর্দ্রতা = একক আয়তনে জলীয় বাষ্পের ভর।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আর্দ্রতা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"শিশিরাঙ্কে বাতাস জলীয় বাষ্পে সম্পৃক্ত হয়।"},{"key":"b","text":"আর্দ্রতা বেশি হলে ঘাম শুকাতে দেরি হয়।"},{"key":"c","text":"শিশিরাঙ্ক ও বায়ুর তাপমাত্রা সমান হলে আপেক্ষিক আর্দ্রতা 100%।"},{"key":"d","text":"শুকনো আবহাওয়ায় ঘাম দেরিতে শুকায়।"}]$j$::jsonb, 'engine:HP1.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 6) and not exists (select 1 from questions x where x.body = $j$আর্দ্রতা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: দ্রুত শুকায়।

অন্যগুলো কেন নয়:
- **ক:** True: সংজ্ঞা।
- **খ:** True: বাষ্পীভবন কম।
- **গ:** True: সম্পৃক্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আর্দ্রতা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"শিশিরাঙ্ক ও বায়ুর তাপমাত্রা সমান হলে আপেক্ষিক আর্দ্রতা 100%।"},{"key":"b","text":"পরম আর্দ্রতা মানে শতকরা হার।"},{"key":"c","text":"আর্দ্রতা বেশি হলে ঘাম শুকাতে দেরি হয়।"},{"key":"d","text":"শিশিরাঙ্কে বাতাস জলীয় বাষ্পে সম্পৃক্ত হয়।"}]$j$::jsonb, 'engine:HP1.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 6) and not exists (select 1 from questions x where x.body = $j$আর্দ্রতা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: পরম আর্দ্রতা = একক আয়তনে জলীয় বাষ্পের ভর।

অন্যগুলো কেন নয়:
- **ক:** True: সম্পৃক্ত।
- **গ:** True: বাষ্পীভবন কম।
- **ঘ:** True: সংজ্ঞা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আর্দ্রতা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"আপেক্ষিক আর্দ্রতা 100% এর বেশি হতে পারে স্বাভাবিক অবস্থায়।"},{"key":"b","text":"আর্দ্রতা বেশি হলে ঘাম শুকাতে দেরি হয়।"},{"key":"c","text":"শিশিরাঙ্ক সর্বদা বায়ুর তাপমাত্রার চেয়ে বেশি।"},{"key":"d","text":"পরম আর্দ্রতা মানে শতকরা হার।"}]$j$::jsonb, 'engine:HP1.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 6) and not exists (select 1 from questions x where x.body = $j$আর্দ্রতা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: বাষ্পীভবন কম।

অন্যগুলো কেন নয়:
- **ক:** False: সম্পৃক্ত বাতাস সর্বোচ্চ 100%।
- **গ:** False: সমান বা কম।
- **ঘ:** False: পরম আর্দ্রতা = একক আয়তনে জলীয় বাষ্পের ভর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আর্দ্রতা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"শিশিরাঙ্কে বাতাস জলীয় বাষ্পে সম্পৃক্ত হয়।"},{"key":"b","text":"শিশিরাঙ্ক ও বায়ুর তাপমাত্রা সমান হলে আপেক্ষিক আর্দ্রতা 100%।"},{"key":"c","text":"আর্দ্রতা বেশি হলে ঘাম শুকাতে দেরি হয়।"},{"key":"d","text":"শুকনো আবহাওয়ায় ঘাম দেরিতে শুকায়।"}]$j$::jsonb, 'engine:HP1.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 6) and not exists (select 1 from questions x where x.body = $j$আর্দ্রতা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: দ্রুত শুকায়।

অন্যগুলো কেন নয়:
- **ক:** True: সংজ্ঞা।
- **খ:** True: সম্পৃক্ত।
- **গ:** True: বাষ্পীভবন কম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আর্দ্রতা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"আপেক্ষিক আর্দ্রতা 100% এর বেশি হতে পারে স্বাভাবিক অবস্থায়।"},{"key":"b","text":"শিশিরাঙ্ক ও বায়ুর তাপমাত্রা সমান হলে আপেক্ষিক আর্দ্রতা 100%।"},{"key":"c","text":"আপেক্ষিক আর্দ্রতা = শিশিরাঙ্কে সম্পৃক্ত বাষ্পচাপ ÷ বায়ুর তাপমাত্রায় সম্পৃক্ত বাষ্পচাপ।"},{"key":"d","text":"শিশিরাঙ্কে বাতাস জলীয় বাষ্পে সম্পৃক্ত হয়।"}]$j$::jsonb, 'engine:HP1.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 6) and not exists (select 1 from questions x where x.body = $j$আর্দ্রতা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: সম্পৃক্ত বাতাস সর্বোচ্চ 100%।

অন্যগুলো কেন নয়:
- **খ:** True: সম্পৃক্ত।
- **গ:** True: f/F।
- **ঘ:** True: সংজ্ঞা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আর্দ্রতা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"শুকনো আবহাওয়ায় ঘাম দেরিতে শুকায়।"},{"key":"b","text":"শিশিরাঙ্ক ও বায়ুর তাপমাত্রা সমান হলে আপেক্ষিক আর্দ্রতা 100%।"},{"key":"c","text":"আপেক্ষিক আর্দ্রতা = শিশিরাঙ্কে সম্পৃক্ত বাষ্পচাপ ÷ বায়ুর তাপমাত্রায় সম্পৃক্ত বাষ্পচাপ।"},{"key":"d","text":"শিশিরাঙ্কে বাতাস জলীয় বাষ্পে সম্পৃক্ত হয়।"}]$j$::jsonb, 'engine:HP1.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 6) and not exists (select 1 from questions x where x.body = $j$আর্দ্রতা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: দ্রুত শুকায়।

অন্যগুলো কেন নয়:
- **খ:** True: সম্পৃক্ত।
- **গ:** True: f/F।
- **ঘ:** True: সংজ্ঞা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আর্দ্রতা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"শিশিরাঙ্কে বাতাস জলীয় বাষ্পে সম্পৃক্ত হয়।"},{"key":"b","text":"আপেক্ষিক আর্দ্রতা = শিশিরাঙ্কে সম্পৃক্ত বাষ্পচাপ ÷ বায়ুর তাপমাত্রায় সম্পৃক্ত বাষ্পচাপ।"},{"key":"c","text":"শুকনো আবহাওয়ায় ঘাম দেরিতে শুকায়।"},{"key":"d","text":"আর্দ্রতা বেশি হলে ঘাম শুকাতে দেরি হয়।"}]$j$::jsonb, 'engine:HP1.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 6) and not exists (select 1 from questions x where x.body = $j$আর্দ্রতা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: দ্রুত শুকায়।

অন্যগুলো কেন নয়:
- **ক:** True: সংজ্ঞা।
- **খ:** True: f/F।
- **ঘ:** True: বাষ্পীভবন কম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আর্দ্রতা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"আর্দ্রতা বেশি হলে ঘাম শুকাতে দেরি হয়।"},{"key":"b","text":"আপেক্ষিক আর্দ্রতা = শিশিরাঙ্কে সম্পৃক্ত বাষ্পচাপ ÷ বায়ুর তাপমাত্রায় সম্পৃক্ত বাষ্পচাপ।"},{"key":"c","text":"শিশিরাঙ্কে বাতাস জলীয় বাষ্পে সম্পৃক্ত হয়।"},{"key":"d","text":"পরম আর্দ্রতা মানে শতকরা হার।"}]$j$::jsonb, 'engine:HP1.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 6) and not exists (select 1 from questions x where x.body = $j$আর্দ্রতা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: পরম আর্দ্রতা = একক আয়তনে জলীয় বাষ্পের ভর।

অন্যগুলো কেন নয়:
- **ক:** True: বাষ্পীভবন কম।
- **খ:** True: f/F।
- **গ:** True: সংজ্ঞা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আর্দ্রতা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"শিশিরাঙ্কে বাতাস জলীয় বাষ্পে সম্পৃক্ত হয়।"},{"key":"b","text":"পরম আর্দ্রতা মানে শতকরা হার।"},{"key":"c","text":"আপেক্ষিক আর্দ্রতা 100% এর বেশি হতে পারে স্বাভাবিক অবস্থায়।"},{"key":"d","text":"শুকনো আবহাওয়ায় ঘাম দেরিতে শুকায়।"}]$j$::jsonb, 'engine:HP1.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 6) and not exists (select 1 from questions x where x.body = $j$আর্দ্রতা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: সংজ্ঞা।

অন্যগুলো কেন নয়:
- **খ:** False: পরম আর্দ্রতা = একক আয়তনে জলীয় বাষ্পের ভর।
- **গ:** False: সম্পৃক্ত বাতাস সর্বোচ্চ 100%।
- **ঘ:** False: দ্রুত শুকায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আর্দ্রতা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"শুকনো আবহাওয়ায় ঘাম দেরিতে শুকায়।"},{"key":"b","text":"শিশিরাঙ্কে বাতাস জলীয় বাষ্পে সম্পৃক্ত হয়।"},{"key":"c","text":"শিশিরাঙ্ক সর্বদা বায়ুর তাপমাত্রার চেয়ে বেশি।"},{"key":"d","text":"আপেক্ষিক আর্দ্রতা 100% এর বেশি হতে পারে স্বাভাবিক অবস্থায়।"}]$j$::jsonb, 'engine:HP1.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 6) and not exists (select 1 from questions x where x.body = $j$আর্দ্রতা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: সংজ্ঞা।

অন্যগুলো কেন নয়:
- **ক:** False: দ্রুত শুকায়।
- **গ:** False: সমান বা কম।
- **ঘ:** False: সম্পৃক্ত বাতাস সর্বোচ্চ 100%।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আর্দ্রতা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"আপেক্ষিক আর্দ্রতা 100% এর বেশি হতে পারে স্বাভাবিক অবস্থায়।"},{"key":"b","text":"শিশিরাঙ্কে বাতাস জলীয় বাষ্পে সম্পৃক্ত হয়।"},{"key":"c","text":"আর্দ্রতা বেশি হলে ঘাম শুকাতে দেরি হয়।"},{"key":"d","text":"আপেক্ষিক আর্দ্রতা = শিশিরাঙ্কে সম্পৃক্ত বাষ্পচাপ ÷ বায়ুর তাপমাত্রায় সম্পৃক্ত বাষ্পচাপ।"}]$j$::jsonb, 'engine:HP1.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 6) and not exists (select 1 from questions x where x.body = $j$আর্দ্রতা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: সম্পৃক্ত বাতাস সর্বোচ্চ 100%।

অন্যগুলো কেন নয়:
- **খ:** True: সংজ্ঞা।
- **গ:** True: বাষ্পীভবন কম।
- **ঘ:** True: f/F।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আর্দ্রতা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"শিশিরাঙ্কে বাতাস জলীয় বাষ্পে সম্পৃক্ত হয়।"},{"key":"b","text":"আপেক্ষিক আর্দ্রতা 100% এর বেশি হতে পারে স্বাভাবিক অবস্থায়।"},{"key":"c","text":"আর্দ্রতা বেশি হলে ঘাম শুকাতে দেরি হয়।"},{"key":"d","text":"শিশিরাঙ্ক ও বায়ুর তাপমাত্রা সমান হলে আপেক্ষিক আর্দ্রতা 100%।"}]$j$::jsonb, 'engine:HP1.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 6) and not exists (select 1 from questions x where x.body = $j$আর্দ্রতা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: সম্পৃক্ত বাতাস সর্বোচ্চ 100%।

অন্যগুলো কেন নয়:
- **ক:** True: সংজ্ঞা।
- **গ:** True: বাষ্পীভবন কম।
- **ঘ:** True: সম্পৃক্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আর্দ্রতা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"পরম আর্দ্রতা মানে শতকরা হার।"},{"key":"b","text":"আপেক্ষিক আর্দ্রতা = শিশিরাঙ্কে সম্পৃক্ত বাষ্পচাপ ÷ বায়ুর তাপমাত্রায় সম্পৃক্ত বাষ্পচাপ।"},{"key":"c","text":"শিশিরাঙ্কে বাতাস জলীয় বাষ্পে সম্পৃক্ত হয়।"},{"key":"d","text":"শিশিরাঙ্ক ও বায়ুর তাপমাত্রা সমান হলে আপেক্ষিক আর্দ্রতা 100%।"}]$j$::jsonb, 'engine:HP1.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 6) and not exists (select 1 from questions x where x.body = $j$আর্দ্রতা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: পরম আর্দ্রতা = একক আয়তনে জলীয় বাষ্পের ভর।

অন্যগুলো কেন নয়:
- **খ:** True: f/F।
- **গ:** True: সংজ্ঞা।
- **ঘ:** True: সম্পৃক্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আর্দ্রতা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"আপেক্ষিক আর্দ্রতা 100% এর বেশি হতে পারে স্বাভাবিক অবস্থায়।"},{"key":"b","text":"শুকনো আবহাওয়ায় ঘাম দেরিতে শুকায়।"},{"key":"c","text":"পরম আর্দ্রতা মানে শতকরা হার।"},{"key":"d","text":"আর্দ্রতা বেশি হলে ঘাম শুকাতে দেরি হয়।"}]$j$::jsonb, 'engine:HP1.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 6) and not exists (select 1 from questions x where x.body = $j$আর্দ্রতা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: বাষ্পীভবন কম।

অন্যগুলো কেন নয়:
- **ক:** False: সম্পৃক্ত বাতাস সর্বোচ্চ 100%।
- **খ:** False: দ্রুত শুকায়।
- **গ:** False: পরম আর্দ্রতা = একক আয়তনে জলীয় বাষ্পের ভর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আর্দ্রতা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"শুকনো আবহাওয়ায় ঘাম দেরিতে শুকায়।"},{"key":"b","text":"শিশিরাঙ্কে বাতাস জলীয় বাষ্পে সম্পৃক্ত হয়।"},{"key":"c","text":"পরম আর্দ্রতা মানে শতকরা হার।"},{"key":"d","text":"আপেক্ষিক আর্দ্রতা 100% এর বেশি হতে পারে স্বাভাবিক অবস্থায়।"}]$j$::jsonb, 'engine:HP1.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 6) and not exists (select 1 from questions x where x.body = $j$আর্দ্রতা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: সংজ্ঞা।

অন্যগুলো কেন নয়:
- **ক:** False: দ্রুত শুকায়।
- **গ:** False: পরম আর্দ্রতা = একক আয়তনে জলীয় বাষ্পের ভর।
- **ঘ:** False: সম্পৃক্ত বাতাস সর্বোচ্চ 100%।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আর্দ্রতা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"পরম আর্দ্রতা মানে শতকরা হার।"},{"key":"b","text":"শিশিরাঙ্ক ও বায়ুর তাপমাত্রা সমান হলে আপেক্ষিক আর্দ্রতা 100%।"},{"key":"c","text":"আপেক্ষিক আর্দ্রতা 100% এর বেশি হতে পারে স্বাভাবিক অবস্থায়।"},{"key":"d","text":"শুকনো আবহাওয়ায় ঘাম দেরিতে শুকায়।"}]$j$::jsonb, 'engine:HP1.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 6) and not exists (select 1 from questions x where x.body = $j$আর্দ্রতা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: সম্পৃক্ত।

অন্যগুলো কেন নয়:
- **ক:** False: পরম আর্দ্রতা = একক আয়তনে জলীয় বাষ্পের ভর।
- **গ:** False: সম্পৃক্ত বাতাস সর্বোচ্চ 100%।
- **ঘ:** False: দ্রুত শুকায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আর্দ্রতা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"শিশিরাঙ্ক ও বায়ুর তাপমাত্রা সমান হলে আপেক্ষিক আর্দ্রতা 100%।"},{"key":"b","text":"পরম আর্দ্রতা মানে শতকরা হার।"},{"key":"c","text":"আপেক্ষিক আর্দ্রতা = শিশিরাঙ্কে সম্পৃক্ত বাষ্পচাপ ÷ বায়ুর তাপমাত্রায় সম্পৃক্ত বাষ্পচাপ।"},{"key":"d","text":"শিশিরাঙ্কে বাতাস জলীয় বাষ্পে সম্পৃক্ত হয়।"}]$j$::jsonb, 'engine:HP1.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 6) and not exists (select 1 from questions x where x.body = $j$আর্দ্রতা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: পরম আর্দ্রতা = একক আয়তনে জলীয় বাষ্পের ভর।

অন্যগুলো কেন নয়:
- **ক:** True: সম্পৃক্ত।
- **গ:** True: f/F।
- **ঘ:** True: সংজ্ঞা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আর্দ্রতা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"আর্দ্রতা বেশি হলে ঘাম শুকাতে দেরি হয়।"},{"key":"b","text":"আপেক্ষিক আর্দ্রতা = শিশিরাঙ্কে সম্পৃক্ত বাষ্পচাপ ÷ বায়ুর তাপমাত্রায় সম্পৃক্ত বাষ্পচাপ।"},{"key":"c","text":"আপেক্ষিক আর্দ্রতা 100% এর বেশি হতে পারে স্বাভাবিক অবস্থায়।"},{"key":"d","text":"শিশিরাঙ্ক ও বায়ুর তাপমাত্রা সমান হলে আপেক্ষিক আর্দ্রতা 100%।"}]$j$::jsonb, 'engine:HP1.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 6) and not exists (select 1 from questions x where x.body = $j$আর্দ্রতা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: সম্পৃক্ত বাতাস সর্বোচ্চ 100%।

অন্যগুলো কেন নয়:
- **ক:** True: বাষ্পীভবন কম।
- **খ:** True: f/F।
- **ঘ:** True: সম্পৃক্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আর্দ্রতা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"আপেক্ষিক আর্দ্রতা 100% এর বেশি হতে পারে স্বাভাবিক অবস্থায়।"},{"key":"b","text":"পরম আর্দ্রতা মানে শতকরা হার।"},{"key":"c","text":"আপেক্ষিক আর্দ্রতা = শিশিরাঙ্কে সম্পৃক্ত বাষ্পচাপ ÷ বায়ুর তাপমাত্রায় সম্পৃক্ত বাষ্পচাপ।"},{"key":"d","text":"শিশিরাঙ্ক সর্বদা বায়ুর তাপমাত্রার চেয়ে বেশি।"}]$j$::jsonb, 'engine:HP1.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 6) and not exists (select 1 from questions x where x.body = $j$আর্দ্রতা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: f/F।

অন্যগুলো কেন নয়:
- **ক:** False: সম্পৃক্ত বাতাস সর্বোচ্চ 100%।
- **খ:** False: পরম আর্দ্রতা = একক আয়তনে জলীয় বাষ্পের ভর।
- **ঘ:** False: সমান বা কম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আর্দ্রতা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"আর্দ্রতা বেশি হলে ঘাম শুকাতে দেরি হয়।"},{"key":"b","text":"শিশিরাঙ্ক সর্বদা বায়ুর তাপমাত্রার চেয়ে বেশি।"},{"key":"c","text":"আপেক্ষিক আর্দ্রতা = শিশিরাঙ্কে সম্পৃক্ত বাষ্পচাপ ÷ বায়ুর তাপমাত্রায় সম্পৃক্ত বাষ্পচাপ।"},{"key":"d","text":"শিশিরাঙ্কে বাতাস জলীয় বাষ্পে সম্পৃক্ত হয়।"}]$j$::jsonb, 'engine:HP1.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 6) and not exists (select 1 from questions x where x.body = $j$আর্দ্রতা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: সমান বা কম।

অন্যগুলো কেন নয়:
- **ক:** True: বাষ্পীভবন কম।
- **গ:** True: f/F।
- **ঘ:** True: সংজ্ঞা।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.10.5.q001', pg_temp.tid('phy1', 10, 5), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"HP1.10.5.q001","topic":5,"level":2,"stems":["গ্যাসের চাপ কমালে (তাপমাত্রা স্থির) অণুর গড় মুক্ত পথ —"],"options":["বাড়ে","কমে","অপরিবর্তিত থাকে","শূন্য হয়"],"answer":0,"why_wrong":{"1":"λ ∝ 1/n — অণুর ঘনত্ব কমলে সংঘর্ষ কম।","2":"চাপ কমলে অণু ঘনত্ব কমে।","3":"অণু থাকলে মুক্ত পথ সসীম।"},"explanation":["λ = 1/(√2 π d² n), n ∝ P/T → P কমলে λ বাড়ে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$গ্যাসের চাপ কমালে (তাপমাত্রা স্থির) অণুর গড় মুক্ত পথ —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বাড়ে"},{"key":"b","text":"অপরিবর্তিত থাকে"},{"key":"c","text":"শূন্য হয়"},{"key":"d","text":"কমে"}]$j$::jsonb, 'engine:HP1.10.5.q001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 5) and not exists (select 1 from questions x where x.body = $j$গ্যাসের চাপ কমালে (তাপমাত্রা স্থির) অণুর গড় মুক্ত পথ —$j$ and x.source_note = 'engine:HP1.10.5.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$λ = 1/(√2 π d² n), n ∝ P/T → P কমলে λ বাড়ে।

অন্যগুলো কেন নয়:
- **খ:** চাপ কমলে অণু ঘনত্ব কমে।
- **গ:** অণু থাকলে মুক্ত পথ সসীম।
- **ঘ:** λ ∝ 1/n — অণুর ঘনত্ব কমলে সংঘর্ষ কম।$j$ from q;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy1', 10, 3); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি সিলিন্ডারে 27 °C তাপমাত্রায় অক্সিজেন গ্যাস রাখা আছে। (R = 8.31 J mol⁻¹ K⁻¹, O₂ এর আণবিক ভর 0.032 kg/mol)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি সিলিন্ডারে 27 °C তাপমাত্রায় অক্সিজেন গ্যাস রাখা আছে। (R = 8.31 J mol⁻¹ K⁻¹, O₂ এর আণবিক ভর 0.032 kg/mol)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy1', 10, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$পরম শূন্য তাপমাত্রা কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$যে তাপমাত্রায় আদর্শ গ্যাসের অণুর গড় গতিশক্তি শূন্য হয়: 0 K = −273 °C।$s$::text), null);
  tid := pg_temp.tid('phy1', 10, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$একই তাপমাত্রায় সব গ্যাসের অণুর গড় গতিশক্তি সমান কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$গড় গতিশক্তি = (3/2)k_BT, যা শুধু তাপমাত্রার ওপর নির্ভর করে, ভরের ওপর নয়।$s$::text), null);
  tid := pg_temp.tid('phy1', 10, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$অক্সিজেন অণুর rms বেগ নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$c = √(3RT/M) = √(3×8.31×300/0.032) = 483.4 m/s।$s$::text), null);
  tid := pg_temp.tid('phy1', 10, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$কোন তাপমাত্রায় অক্সিজেন অণুর rms বেগ 27 °C এর দ্বিগুণ হবে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$c ∝ √T → T চার গুণ: 1200 K = 927 °C।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy1', 10, 1); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি বায়ুপূর্ণ বেলুনের আয়তন 27 °C তাপমাত্রা ও 1 atm চাপে 3 L। বেলুনটি পাহাড়ের চূড়ায় নেওয়া হলো যেখানে চাপ 0.75 atm ও তাপমাত্রা 7 °C।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি বায়ুপূর্ণ বেলুনের আয়তন 27 °C তাপমাত্রা ও 1 atm চাপে 3 L। বেলুনটি পাহাড়ের চূড়ায় নেওয়া হলো যেখানে চাপ 0.75 atm ও তাপমাত্রা 7 °C।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy1', 10, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$আদর্শ গ্যাস কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$যে গ্যাস সব তাপমাত্রা ও চাপে PV = nRT মেনে চলে; অণুর আয়তন ও আন্তঃআণবিক বল নগণ্য।$s$::text), null);
  tid := pg_temp.tid('phy1', 10, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$বাস্তব গ্যাস উচ্চ চাপ ও নিম্ন তাপমাত্রায় আদর্শ আচরণ থেকে বিচ্যুত হয় কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$তখন অণুগুলো কাছাকাছি থাকে; অণুর আয়তন ও আকর্ষণ বল আর নগণ্য থাকে না।$s$::text), null);
  tid := pg_temp.tid('phy1', 10, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$চূড়ায় বেলুনের আয়তন নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$P₁V₁/T₁ = P₂V₂/T₂ → V₂ = 1×3×280/(300×0.75) = 3.73 L।$s$::text), null);
  tid := pg_temp.tid('phy1', 10, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$বেলুনটি যদি সর্বোচ্চ 3.5 L পর্যন্ত ফুলতে পারে, তবে কত চাপে (7 °C এ) ফেটে যাবে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$P = P₁V₁T₂/(V T₁) = 1×3×280/(3.5×300) = 0.8 atm এর নিচে নামলে ফাটবে; চূড়ার 0.75 atm এ আয়তন 3.73 L > 3.5 L → চূড়ায় ফেটে যাবে।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy1', 10, 6); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$এক দিনে বায়ুর তাপমাত্রা 30 °C এবং শিশিরাঙ্ক 20 °C। 30 °C ও 20 °C এ সম্পৃক্ত জলীয় বাষ্পচাপ যথাক্রমে 31.8 mm ও 17.5 mm (Hg)।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$এক দিনে বায়ুর তাপমাত্রা 30 °C এবং শিশিরাঙ্ক 20 °C। 30 °C ও 20 °C এ সম্পৃক্ত জলীয় বাষ্পচাপ যথাক্রমে 31.8 mm ও 17.5 mm (Hg)।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy1', 10, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$শিশিরাঙ্ক কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$যে তাপমাত্রায় বায়ু তার মধ্যকার জলীয় বাষ্প দিয়ে সম্পৃক্ত হয় এবং শিশির জমতে শুরু করে।$s$::text), null);
  tid := pg_temp.tid('phy1', 10, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$শীতের সকালে ঘাসে শিশির জমে কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$রাতে ঘাস দ্রুত তাপ বিকিরণ করে শিশিরাঙ্কের নিচে ঠান্ডা হয়; সংলগ্ন বায়ুর বাষ্প ঘনীভূত হয়।$s$::text), null);
  tid := pg_temp.tid('phy1', 10, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$ওই দিনের আপেক্ষিক আর্দ্রতা নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$R = f/F × 100% = 17.5/31.8 × 100% = 55%।$s$::text), null);
  tid := pg_temp.tid('phy1', 10, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$সন্ধ্যায় তাপমাত্রা 25 °C (সম্পৃক্ত বাষ্পচাপ 23.8 mm) হলে আপেক্ষিক আর্দ্রতার কী পরিবর্তন হবে ও কেন — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$বাষ্পের পরিমাণ একই (f = 17.5 mm): R = 17.5/23.8 × 100% = 73.5% → বাড়বে, কারণ ঠান্ডা বায়ুর সম্পৃক্ত বাষ্পচাপ কম।$s$::text), null);
end $do$;
