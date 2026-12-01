-- HSC Physics 2nd paper ch3 (current electricity) + ch4 (magnetic effect of current, magnetism): engine items, snapshots, board CQs
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.3.1.t001', pg_temp.tid('phy2', 3, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.3.1.t001","topic":1,"level":2,"vars":{"L":{"set":[1,2,5,10]},"A":{"set":[1,2,0.5]},"rho":{"set":[1.7,2.8,5.6]}},"variants":[{"stems":["{L} m লম্বা ও {A} mm² প্রস্থচ্ছেদের একটি তারের রোধকত্ব {rho}×10⁻⁸ Ω·m। তারের রোধ কত Ω?"],"answer":"rho*1e-8*L/(A*1e-6)","format":"sig3","positive":true,"distractors":[{"expr":"rho*1e-8*L/A","why":"mm² → 10⁻⁶ m²।"},{"expr":"rho*1e-8*A*1e-6/L","why":"R = ρL/A।"},{"expr":"rho*1e-8*L/(A*1e-3)","why":"mm² = 10⁻⁶ m²।"}],"solution":["R = ρL/A = {rho}×10⁻⁸ × {L}/({A}×10⁻⁶)।","≈ {=rho*1e-8*L/(A*1e-6)|sig3} Ω।"],"unit":"Ω"}],"concept":["রোধ দৈর্ঘ্যের সমানুপাতিক, প্রস্থচ্ছেদের ব্যস্তানুপাতিক।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 m লম্বা ও 0.5 mm² প্রস্থচ্ছেদের একটি তারের রোধকত্ব 5.6×10⁻⁸ Ω·m। তারের রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.56 Ω"},{"key":"b","text":"$5.6\\times10^{-15}$ Ω"},{"key":"c","text":"$5.6\\times10^{-7}$ Ω"},{"key":"d","text":"$5.6\\times10^{-4}$ Ω"}]$j$::jsonb, 'engine:HP2.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 1) and not exists (select 1 from questions x where x.body = $j$5 m লম্বা ও 0.5 mm² প্রস্থচ্ছেদের একটি তারের রোধকত্ব 5.6×10⁻⁸ Ω·m। তারের রোধ কত Ω?$j$ and x.source_note = 'engine:HP2.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R = ρL/A = 5.6×10⁻⁸ × 5/(0.5×10⁻⁶)।
≈ 0.56 Ω।

অন্যগুলো কেন নয়:
- **খ:** R = ρL/A।
- **গ:** mm² → 10⁻⁶ m²।
- **ঘ:** mm² = 10⁻⁶ m²।

> রোধ দৈর্ঘ্যের সমানুপাতিক, প্রস্থচ্ছেদের ব্যস্তানুপাতিক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 m লম্বা ও 1 mm² প্রস্থচ্ছেদের একটি তারের রোধকত্ব 1.7×10⁻⁸ Ω·m। তারের রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$1.7\\times10^{-7}$ Ω"},{"key":"b","text":"$1.7\\times10^{-15}$ Ω"},{"key":"c","text":"$1.7\\times10^{-4}$ Ω"},{"key":"d","text":"0.17 Ω"}]$j$::jsonb, 'engine:HP2.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 1) and not exists (select 1 from questions x where x.body = $j$10 m লম্বা ও 1 mm² প্রস্থচ্ছেদের একটি তারের রোধকত্ব 1.7×10⁻⁸ Ω·m। তারের রোধ কত Ω?$j$ and x.source_note = 'engine:HP2.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$R = ρL/A = 1.7×10⁻⁸ × 10/(1×10⁻⁶)।
≈ 0.17 Ω।

অন্যগুলো কেন নয়:
- **ক:** mm² → 10⁻⁶ m²।
- **খ:** R = ρL/A।
- **গ:** mm² = 10⁻⁶ m²।

> রোধ দৈর্ঘ্যের সমানুপাতিক, প্রস্থচ্ছেদের ব্যস্তানুপাতিক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 m লম্বা ও 1 mm² প্রস্থচ্ছেদের একটি তারের রোধকত্ব 5.6×10⁻⁸ Ω·m। তারের রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$2.8\\times10^{-7}$ Ω"},{"key":"b","text":"$2.8\\times10^{-4}$ Ω"},{"key":"c","text":"0.28 Ω"},{"key":"d","text":"$1.12\\times10^{-14}$ Ω"}]$j$::jsonb, 'engine:HP2.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 1) and not exists (select 1 from questions x where x.body = $j$5 m লম্বা ও 1 mm² প্রস্থচ্ছেদের একটি তারের রোধকত্ব 5.6×10⁻⁸ Ω·m। তারের রোধ কত Ω?$j$ and x.source_note = 'engine:HP2.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R = ρL/A = 5.6×10⁻⁸ × 5/(1×10⁻⁶)।
≈ 0.28 Ω।

অন্যগুলো কেন নয়:
- **ক:** mm² → 10⁻⁶ m²।
- **খ:** mm² = 10⁻⁶ m²।
- **ঘ:** R = ρL/A।

> রোধ দৈর্ঘ্যের সমানুপাতিক, প্রস্থচ্ছেদের ব্যস্তানুপাতিক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 m লম্বা ও 2 mm² প্রস্থচ্ছেদের একটি তারের রোধকত্ব 1.7×10⁻⁸ Ω·m। তারের রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$8.5\\times10^{-6}$ Ω"},{"key":"b","text":"0.0085 Ω"},{"key":"c","text":"$3.4\\times10^{-14}$ Ω"},{"key":"d","text":"$8.5\\times10^{-9}$ Ω"}]$j$::jsonb, 'engine:HP2.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 1) and not exists (select 1 from questions x where x.body = $j$1 m লম্বা ও 2 mm² প্রস্থচ্ছেদের একটি তারের রোধকত্ব 1.7×10⁻⁸ Ω·m। তারের রোধ কত Ω?$j$ and x.source_note = 'engine:HP2.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R = ρL/A = 1.7×10⁻⁸ × 1/(2×10⁻⁶)।
≈ 0.0085 Ω।

অন্যগুলো কেন নয়:
- **ক:** mm² = 10⁻⁶ m²।
- **গ:** R = ρL/A।
- **ঘ:** mm² → 10⁻⁶ m²।

> রোধ দৈর্ঘ্যের সমানুপাতিক, প্রস্থচ্ছেদের ব্যস্তানুপাতিক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 m লম্বা ও 2 mm² প্রস্থচ্ছেদের একটি তারের রোধকত্ব 2.8×10⁻⁸ Ω·m। তারের রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.014 Ω"},{"key":"b","text":"$1.4\\times10^{-5}$ Ω"},{"key":"c","text":"$1.4\\times10^{-8}$ Ω"},{"key":"d","text":"$5.6\\times10^{-14}$ Ω"}]$j$::jsonb, 'engine:HP2.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 1) and not exists (select 1 from questions x where x.body = $j$1 m লম্বা ও 2 mm² প্রস্থচ্ছেদের একটি তারের রোধকত্ব 2.8×10⁻⁸ Ω·m। তারের রোধ কত Ω?$j$ and x.source_note = 'engine:HP2.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R = ρL/A = 2.8×10⁻⁸ × 1/(2×10⁻⁶)।
≈ 0.014 Ω।

অন্যগুলো কেন নয়:
- **খ:** mm² = 10⁻⁶ m²।
- **গ:** mm² → 10⁻⁶ m²।
- **ঘ:** R = ρL/A।

> রোধ দৈর্ঘ্যের সমানুপাতিক, প্রস্থচ্ছেদের ব্যস্তানুপাতিক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 m লম্বা ও 2 mm² প্রস্থচ্ছেদের একটি তারের রোধকত্ব 5.6×10⁻⁸ Ω·m। তারের রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$2.8\\times10^{-8}$ Ω"},{"key":"b","text":"$2.8\\times10^{-5}$ Ω"},{"key":"c","text":"0.028 Ω"},{"key":"d","text":"$1.12\\times10^{-13}$ Ω"}]$j$::jsonb, 'engine:HP2.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 1) and not exists (select 1 from questions x where x.body = $j$1 m লম্বা ও 2 mm² প্রস্থচ্ছেদের একটি তারের রোধকত্ব 5.6×10⁻⁸ Ω·m। তারের রোধ কত Ω?$j$ and x.source_note = 'engine:HP2.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R = ρL/A = 5.6×10⁻⁸ × 1/(2×10⁻⁶)।
≈ 0.028 Ω।

অন্যগুলো কেন নয়:
- **ক:** mm² → 10⁻⁶ m²।
- **খ:** mm² = 10⁻⁶ m²।
- **ঘ:** R = ρL/A।

> রোধ দৈর্ঘ্যের সমানুপাতিক, প্রস্থচ্ছেদের ব্যস্তানুপাতিক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 m লম্বা ও 0.5 mm² প্রস্থচ্ছেদের একটি তারের রোধকত্ব 1.7×10⁻⁸ Ω·m। তারের রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.034 Ω"},{"key":"b","text":"$3.4\\times10^{-8}$ Ω"},{"key":"c","text":"$3.4\\times10^{-5}$ Ω"},{"key":"d","text":"$8.5\\times10^{-15}$ Ω"}]$j$::jsonb, 'engine:HP2.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 1) and not exists (select 1 from questions x where x.body = $j$1 m লম্বা ও 0.5 mm² প্রস্থচ্ছেদের একটি তারের রোধকত্ব 1.7×10⁻⁸ Ω·m। তারের রোধ কত Ω?$j$ and x.source_note = 'engine:HP2.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R = ρL/A = 1.7×10⁻⁸ × 1/(0.5×10⁻⁶)।
≈ 0.034 Ω।

অন্যগুলো কেন নয়:
- **খ:** mm² → 10⁻⁶ m²।
- **গ:** mm² = 10⁻⁶ m²।
- **ঘ:** R = ρL/A।

> রোধ দৈর্ঘ্যের সমানুপাতিক, প্রস্থচ্ছেদের ব্যস্তানুপাতিক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 m লম্বা ও 0.5 mm² প্রস্থচ্ছেদের একটি তারের রোধকত্ব 1.7×10⁻⁸ Ω·m। তারের রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$6.8\\times10^{-5}$ Ω"},{"key":"b","text":"0.068 Ω"},{"key":"c","text":"$4.25\\times10^{-15}$ Ω"},{"key":"d","text":"$6.8\\times10^{-8}$ Ω"}]$j$::jsonb, 'engine:HP2.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 1) and not exists (select 1 from questions x where x.body = $j$2 m লম্বা ও 0.5 mm² প্রস্থচ্ছেদের একটি তারের রোধকত্ব 1.7×10⁻⁸ Ω·m। তারের রোধ কত Ω?$j$ and x.source_note = 'engine:HP2.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R = ρL/A = 1.7×10⁻⁸ × 2/(0.5×10⁻⁶)।
≈ 0.068 Ω।

অন্যগুলো কেন নয়:
- **ক:** mm² = 10⁻⁶ m²।
- **গ:** R = ρL/A।
- **ঘ:** mm² → 10⁻⁶ m²।

> রোধ দৈর্ঘ্যের সমানুপাতিক, প্রস্থচ্ছেদের ব্যস্তানুপাতিক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 m লম্বা ও 0.5 mm² প্রস্থচ্ছেদের একটি তারের রোধকত্ব 2.8×10⁻⁸ Ω·m। তারের রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$2.8\\times10^{-4}$ Ω"},{"key":"b","text":"0.28 Ω"},{"key":"c","text":"$2.8\\times10^{-15}$ Ω"},{"key":"d","text":"$2.8\\times10^{-7}$ Ω"}]$j$::jsonb, 'engine:HP2.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 1) and not exists (select 1 from questions x where x.body = $j$5 m লম্বা ও 0.5 mm² প্রস্থচ্ছেদের একটি তারের রোধকত্ব 2.8×10⁻⁸ Ω·m। তারের রোধ কত Ω?$j$ and x.source_note = 'engine:HP2.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R = ρL/A = 2.8×10⁻⁸ × 5/(0.5×10⁻⁶)।
≈ 0.28 Ω।

অন্যগুলো কেন নয়:
- **ক:** mm² = 10⁻⁶ m²।
- **গ:** R = ρL/A।
- **ঘ:** mm² → 10⁻⁶ m²।

> রোধ দৈর্ঘ্যের সমানুপাতিক, প্রস্থচ্ছেদের ব্যস্তানুপাতিক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 m লম্বা ও 1 mm² প্রস্থচ্ছেদের একটি তারের রোধকত্ব 2.8×10⁻⁸ Ω·m। তারের রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$1.4\\times10^{-4}$ Ω"},{"key":"b","text":"$5.6\\times10^{-15}$ Ω"},{"key":"c","text":"$1.4\\times10^{-7}$ Ω"},{"key":"d","text":"0.14 Ω"}]$j$::jsonb, 'engine:HP2.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 1) and not exists (select 1 from questions x where x.body = $j$5 m লম্বা ও 1 mm² প্রস্থচ্ছেদের একটি তারের রোধকত্ব 2.8×10⁻⁸ Ω·m। তারের রোধ কত Ω?$j$ and x.source_note = 'engine:HP2.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$R = ρL/A = 2.8×10⁻⁸ × 5/(1×10⁻⁶)।
≈ 0.14 Ω।

অন্যগুলো কেন নয়:
- **ক:** mm² = 10⁻⁶ m²।
- **খ:** R = ρL/A।
- **গ:** mm² → 10⁻⁶ m²।

> রোধ দৈর্ঘ্যের সমানুপাতিক, প্রস্থচ্ছেদের ব্যস্তানুপাতিক।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.3.1.t002', pg_temp.tid('phy2', 3, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.3.1.t002","topic":1,"level":2,"vars":{"k":{"set":[2,3,4]}},"variants":[{"stems":["একটি তারকে টেনে দৈর্ঘ্য {k} গুণ করা হলো (আয়তন অপরিবর্তিত)। নতুন রোধ আগের কত গুণ?"],"answer":"k*k","format":"int","positive":true,"distractors":[{"expr":"k","why":"A ও কমে যায় → k² গুণ।"},{"expr":"1/k","why":"লম্বা হলে রোধ বাড়ে।"},{"expr":"k*k*k","why":"R ∝ L²।"}],"solution":["আয়তন ধ্রুব → A ∝ 1/L।","R = ρL/A ∝ L² → {=k*k} গুণ।"]}],"concept":["টেনে লম্বা করলে R ∝ L²।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারকে টেনে দৈর্ঘ্য 3 গুণ করা হলো (আয়তন অপরিবর্তিত)। নতুন রোধ আগের কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"27"},{"key":"c","text":"18"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:HP2.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 1) and not exists (select 1 from questions x where x.body = $j$একটি তারকে টেনে দৈর্ঘ্য 3 গুণ করা হলো (আয়তন অপরিবর্তিত)। নতুন রোধ আগের কত গুণ?$j$ and x.source_note = 'engine:HP2.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$আয়তন ধ্রুব → A ∝ 1/L।
R = ρL/A ∝ L² → 9 গুণ।

অন্যগুলো কেন নয়:
- **ক:** A ও কমে যায় → k² গুণ।
- **খ:** R ∝ L²।
- **গ:** A common slip value — recheck each step.

> টেনে লম্বা করলে R ∝ L²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারকে টেনে দৈর্ঘ্য 3 গুণ করা হলো (আয়তন অপরিবর্তিত)। নতুন রোধ আগের কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"27"},{"key":"b","text":"9"},{"key":"c","text":"3"},{"key":"d","text":"18"}]$j$::jsonb, 'engine:HP2.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 1) and not exists (select 1 from questions x where x.body = $j$একটি তারকে টেনে দৈর্ঘ্য 3 গুণ করা হলো (আয়তন অপরিবর্তিত)। নতুন রোধ আগের কত গুণ?$j$ and x.source_note = 'engine:HP2.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$আয়তন ধ্রুব → A ∝ 1/L।
R = ρL/A ∝ L² → 9 গুণ।

অন্যগুলো কেন নয়:
- **ক:** R ∝ L²।
- **গ:** A ও কমে যায় → k² গুণ।
- **ঘ:** A common slip value — recheck each step.

> টেনে লম্বা করলে R ∝ L²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারকে টেনে দৈর্ঘ্য 3 গুণ করা হলো (আয়তন অপরিবর্তিত)। নতুন রোধ আগের কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"18"},{"key":"c","text":"27"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:HP2.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 1) and not exists (select 1 from questions x where x.body = $j$একটি তারকে টেনে দৈর্ঘ্য 3 গুণ করা হলো (আয়তন অপরিবর্তিত)। নতুন রোধ আগের কত গুণ?$j$ and x.source_note = 'engine:HP2.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$আয়তন ধ্রুব → A ∝ 1/L।
R = ρL/A ∝ L² → 9 গুণ।

অন্যগুলো কেন নয়:
- **ক:** A ও কমে যায় → k² গুণ।
- **খ:** A common slip value — recheck each step.
- **গ:** R ∝ L²।

> টেনে লম্বা করলে R ∝ L²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারকে টেনে দৈর্ঘ্য 4 গুণ করা হলো (আয়তন অপরিবর্তিত)। নতুন রোধ আগের কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"64"},{"key":"c","text":"32"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:HP2.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 1) and not exists (select 1 from questions x where x.body = $j$একটি তারকে টেনে দৈর্ঘ্য 4 গুণ করা হলো (আয়তন অপরিবর্তিত)। নতুন রোধ আগের কত গুণ?$j$ and x.source_note = 'engine:HP2.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$আয়তন ধ্রুব → A ∝ 1/L।
R = ρL/A ∝ L² → 16 গুণ।

অন্যগুলো কেন নয়:
- **ক:** A ও কমে যায় → k² গুণ।
- **খ:** R ∝ L²।
- **গ:** A common slip value — recheck each step.

> টেনে লম্বা করলে R ∝ L²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারকে টেনে দৈর্ঘ্য 2 গুণ করা হলো (আয়তন অপরিবর্তিত)। নতুন রোধ আগের কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"5"},{"key":"c","text":"2"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HP2.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 1) and not exists (select 1 from questions x where x.body = $j$একটি তারকে টেনে দৈর্ঘ্য 2 গুণ করা হলো (আয়তন অপরিবর্তিত)। নতুন রোধ আগের কত গুণ?$j$ and x.source_note = 'engine:HP2.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$আয়তন ধ্রুব → A ∝ 1/L।
R = ρL/A ∝ L² → 4 গুণ।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** A ও কমে যায় → k² গুণ।
- **ঘ:** R ∝ L²।

> টেনে লম্বা করলে R ∝ L²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারকে টেনে দৈর্ঘ্য 3 গুণ করা হলো (আয়তন অপরিবর্তিত)। নতুন রোধ আগের কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"18"},{"key":"c","text":"9"},{"key":"d","text":"27"}]$j$::jsonb, 'engine:HP2.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 1) and not exists (select 1 from questions x where x.body = $j$একটি তারকে টেনে দৈর্ঘ্য 3 গুণ করা হলো (আয়তন অপরিবর্তিত)। নতুন রোধ আগের কত গুণ?$j$ and x.source_note = 'engine:HP2.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$আয়তন ধ্রুব → A ∝ 1/L।
R = ρL/A ∝ L² → 9 গুণ।

অন্যগুলো কেন নয়:
- **ক:** A ও কমে যায় → k² গুণ।
- **খ:** A common slip value — recheck each step.
- **ঘ:** R ∝ L²।

> টেনে লম্বা করলে R ∝ L²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারকে টেনে দৈর্ঘ্য 3 গুণ করা হলো (আয়তন অপরিবর্তিত)। নতুন রোধ আগের কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"18"},{"key":"b","text":"9"},{"key":"c","text":"27"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HP2.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 1) and not exists (select 1 from questions x where x.body = $j$একটি তারকে টেনে দৈর্ঘ্য 3 গুণ করা হলো (আয়তন অপরিবর্তিত)। নতুন রোধ আগের কত গুণ?$j$ and x.source_note = 'engine:HP2.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$আয়তন ধ্রুব → A ∝ 1/L।
R = ρL/A ∝ L² → 9 গুণ।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** R ∝ L²।
- **ঘ:** A ও কমে যায় → k² গুণ।

> টেনে লম্বা করলে R ∝ L²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারকে টেনে দৈর্ঘ্য 4 গুণ করা হলো (আয়তন অপরিবর্তিত)। নতুন রোধ আগের কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"4"},{"key":"c","text":"64"},{"key":"d","text":"32"}]$j$::jsonb, 'engine:HP2.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 1) and not exists (select 1 from questions x where x.body = $j$একটি তারকে টেনে দৈর্ঘ্য 4 গুণ করা হলো (আয়তন অপরিবর্তিত)। নতুন রোধ আগের কত গুণ?$j$ and x.source_note = 'engine:HP2.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$আয়তন ধ্রুব → A ∝ 1/L।
R = ρL/A ∝ L² → 16 গুণ।

অন্যগুলো কেন নয়:
- **খ:** A ও কমে যায় → k² গুণ।
- **গ:** R ∝ L²।
- **ঘ:** A common slip value — recheck each step.

> টেনে লম্বা করলে R ∝ L²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারকে টেনে দৈর্ঘ্য 3 গুণ করা হলো (আয়তন অপরিবর্তিত)। নতুন রোধ আগের কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"27"},{"key":"b","text":"18"},{"key":"c","text":"3"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:HP2.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 1) and not exists (select 1 from questions x where x.body = $j$একটি তারকে টেনে দৈর্ঘ্য 3 গুণ করা হলো (আয়তন অপরিবর্তিত)। নতুন রোধ আগের কত গুণ?$j$ and x.source_note = 'engine:HP2.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$আয়তন ধ্রুব → A ∝ 1/L।
R = ρL/A ∝ L² → 9 গুণ।

অন্যগুলো কেন নয়:
- **ক:** R ∝ L²।
- **খ:** A common slip value — recheck each step.
- **গ:** A ও কমে যায় → k² গুণ।

> টেনে লম্বা করলে R ∝ L²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারকে টেনে দৈর্ঘ্য 3 গুণ করা হলো (আয়তন অপরিবর্তিত)। নতুন রোধ আগের কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9"},{"key":"b","text":"18"},{"key":"c","text":"3"},{"key":"d","text":"27"}]$j$::jsonb, 'engine:HP2.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 1) and not exists (select 1 from questions x where x.body = $j$একটি তারকে টেনে দৈর্ঘ্য 3 গুণ করা হলো (আয়তন অপরিবর্তিত)। নতুন রোধ আগের কত গুণ?$j$ and x.source_note = 'engine:HP2.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$আয়তন ধ্রুব → A ∝ 1/L।
R = ρL/A ∝ L² → 9 গুণ।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** A ও কমে যায় → k² গুণ।
- **ঘ:** R ∝ L²।

> টেনে লম্বা করলে R ∝ L²।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.3.2.t001', pg_temp.tid('phy2', 3, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.3.2.t001","topic":2,"level":2,"vars":{"a":{"set":[2,3,4,6]},"b":{"set":[3,6,12]}},"variants":[{"stems":["{a} Ω ও {b} Ω রোধ সমান্তরালে যুক্ত। তুল্য রোধ কত Ω?"],"answer":"a*b/(a+b)","format":"r2","positive":true,"distractors":[{"expr":"a+b","why":"এটা শ্রেণি।"},{"expr":"(a+b)/2","why":"গড় নয়।"},{"expr":"a*b","why":"1/R = 1/R₁ + 1/R₂।"}],"solution":["1/R = 1/{a} + 1/{b}।","R = {=a*b/(a+b)|r2} Ω।"],"unit":"Ω"}],"concept":["সমান্তরাল তুল্য রোধ ক্ষুদ্রতমটির চেয়েও কম।"],"constraints":["a != b"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 Ω ও 12 Ω রোধ সমান্তরালে যুক্ত। তুল্য রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"36 Ω"},{"key":"b","text":"2.4 Ω"},{"key":"c","text":"15 Ω"},{"key":"d","text":"7.5 Ω"}]$j$::jsonb, 'engine:HP2.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 2) and not exists (select 1 from questions x where x.body = $j$3 Ω ও 12 Ω রোধ সমান্তরালে যুক্ত। তুল্য রোধ কত Ω?$j$ and x.source_note = 'engine:HP2.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$1/R = 1/3 + 1/12।
R = 2.4 Ω।

অন্যগুলো কেন নয়:
- **ক:** 1/R = 1/R₁ + 1/R₂।
- **গ:** এটা শ্রেণি।
- **ঘ:** গড় নয়।

> সমান্তরাল তুল্য রোধ ক্ষুদ্রতমটির চেয়েও কম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 Ω ও 12 Ω রোধ সমান্তরালে যুক্ত। তুল্য রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9 Ω"},{"key":"b","text":"18 Ω"},{"key":"c","text":"4 Ω"},{"key":"d","text":"72 Ω"}]$j$::jsonb, 'engine:HP2.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 2) and not exists (select 1 from questions x where x.body = $j$6 Ω ও 12 Ω রোধ সমান্তরালে যুক্ত। তুল্য রোধ কত Ω?$j$ and x.source_note = 'engine:HP2.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$1/R = 1/6 + 1/12।
R = 4 Ω।

অন্যগুলো কেন নয়:
- **ক:** গড় নয়।
- **খ:** এটা শ্রেণি।
- **ঘ:** 1/R = 1/R₁ + 1/R₂।

> সমান্তরাল তুল্য রোধ ক্ষুদ্রতমটির চেয়েও কম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 Ω ও 12 Ω রোধ সমান্তরালে যুক্ত। তুল্য রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7 Ω"},{"key":"b","text":"14 Ω"},{"key":"c","text":"1.71 Ω"},{"key":"d","text":"24 Ω"}]$j$::jsonb, 'engine:HP2.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 2) and not exists (select 1 from questions x where x.body = $j$2 Ω ও 12 Ω রোধ সমান্তরালে যুক্ত। তুল্য রোধ কত Ω?$j$ and x.source_note = 'engine:HP2.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$1/R = 1/2 + 1/12।
R = 1.71 Ω।

অন্যগুলো কেন নয়:
- **ক:** গড় নয়।
- **খ:** এটা শ্রেণি।
- **ঘ:** 1/R = 1/R₁ + 1/R₂।

> সমান্তরাল তুল্য রোধ ক্ষুদ্রতমটির চেয়েও কম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 Ω ও 3 Ω রোধ সমান্তরালে যুক্ত। তুল্য রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9 Ω"},{"key":"b","text":"2 Ω"},{"key":"c","text":"4.5 Ω"},{"key":"d","text":"18 Ω"}]$j$::jsonb, 'engine:HP2.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 2) and not exists (select 1 from questions x where x.body = $j$6 Ω ও 3 Ω রোধ সমান্তরালে যুক্ত। তুল্য রোধ কত Ω?$j$ and x.source_note = 'engine:HP2.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$1/R = 1/6 + 1/3।
R = 2 Ω।

অন্যগুলো কেন নয়:
- **ক:** এটা শ্রেণি।
- **গ:** গড় নয়।
- **ঘ:** 1/R = 1/R₁ + 1/R₂।

> সমান্তরাল তুল্য রোধ ক্ষুদ্রতমটির চেয়েও কম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 Ω ও 6 Ω রোধ সমান্তরালে যুক্ত। তুল্য রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 Ω"},{"key":"b","text":"4.5 Ω"},{"key":"c","text":"9 Ω"},{"key":"d","text":"18 Ω"}]$j$::jsonb, 'engine:HP2.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 2) and not exists (select 1 from questions x where x.body = $j$3 Ω ও 6 Ω রোধ সমান্তরালে যুক্ত। তুল্য রোধ কত Ω?$j$ and x.source_note = 'engine:HP2.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$1/R = 1/3 + 1/6।
R = 2 Ω।

অন্যগুলো কেন নয়:
- **খ:** গড় নয়।
- **গ:** এটা শ্রেণি।
- **ঘ:** 1/R = 1/R₁ + 1/R₂।

> সমান্তরাল তুল্য রোধ ক্ষুদ্রতমটির চেয়েও কম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 Ω ও 6 Ω রোধ সমান্তরালে যুক্ত। তুল্য রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 Ω"},{"key":"b","text":"4.5 Ω"},{"key":"c","text":"18 Ω"},{"key":"d","text":"9 Ω"}]$j$::jsonb, 'engine:HP2.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 2) and not exists (select 1 from questions x where x.body = $j$3 Ω ও 6 Ω রোধ সমান্তরালে যুক্ত। তুল্য রোধ কত Ω?$j$ and x.source_note = 'engine:HP2.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$1/R = 1/3 + 1/6।
R = 2 Ω।

অন্যগুলো কেন নয়:
- **খ:** গড় নয়।
- **গ:** 1/R = 1/R₁ + 1/R₂।
- **ঘ:** এটা শ্রেণি।

> সমান্তরাল তুল্য রোধ ক্ষুদ্রতমটির চেয়েও কম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 Ω ও 6 Ω রোধ সমান্তরালে যুক্ত। তুল্য রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 Ω"},{"key":"b","text":"9 Ω"},{"key":"c","text":"4.5 Ω"},{"key":"d","text":"18 Ω"}]$j$::jsonb, 'engine:HP2.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 2) and not exists (select 1 from questions x where x.body = $j$3 Ω ও 6 Ω রোধ সমান্তরালে যুক্ত। তুল্য রোধ কত Ω?$j$ and x.source_note = 'engine:HP2.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$1/R = 1/3 + 1/6।
R = 2 Ω।

অন্যগুলো কেন নয়:
- **খ:** এটা শ্রেণি।
- **গ:** গড় নয়।
- **ঘ:** 1/R = 1/R₁ + 1/R₂।

> সমান্তরাল তুল্য রোধ ক্ষুদ্রতমটির চেয়েও কম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 Ω ও 6 Ω রোধ সমান্তরালে যুক্ত। তুল্য রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8 Ω"},{"key":"b","text":"1.5 Ω"},{"key":"c","text":"12 Ω"},{"key":"d","text":"4 Ω"}]$j$::jsonb, 'engine:HP2.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 2) and not exists (select 1 from questions x where x.body = $j$2 Ω ও 6 Ω রোধ সমান্তরালে যুক্ত। তুল্য রোধ কত Ω?$j$ and x.source_note = 'engine:HP2.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$1/R = 1/2 + 1/6।
R = 1.5 Ω।

অন্যগুলো কেন নয়:
- **ক:** এটা শ্রেণি।
- **গ:** 1/R = 1/R₁ + 1/R₂।
- **ঘ:** গড় নয়।

> সমান্তরাল তুল্য রোধ ক্ষুদ্রতমটির চেয়েও কম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 Ω ও 12 Ω রোধ সমান্তরালে যুক্ত। তুল্য রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.4 Ω"},{"key":"b","text":"36 Ω"},{"key":"c","text":"7.5 Ω"},{"key":"d","text":"15 Ω"}]$j$::jsonb, 'engine:HP2.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 2) and not exists (select 1 from questions x where x.body = $j$3 Ω ও 12 Ω রোধ সমান্তরালে যুক্ত। তুল্য রোধ কত Ω?$j$ and x.source_note = 'engine:HP2.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$1/R = 1/3 + 1/12।
R = 2.4 Ω।

অন্যগুলো কেন নয়:
- **খ:** 1/R = 1/R₁ + 1/R₂।
- **গ:** গড় নয়।
- **ঘ:** এটা শ্রেণি।

> সমান্তরাল তুল্য রোধ ক্ষুদ্রতমটির চেয়েও কম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 Ω ও 6 Ω রোধ সমান্তরালে যুক্ত। তুল্য রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.4 Ω"},{"key":"b","text":"5 Ω"},{"key":"c","text":"10 Ω"},{"key":"d","text":"24 Ω"}]$j$::jsonb, 'engine:HP2.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 2) and not exists (select 1 from questions x where x.body = $j$4 Ω ও 6 Ω রোধ সমান্তরালে যুক্ত। তুল্য রোধ কত Ω?$j$ and x.source_note = 'engine:HP2.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$1/R = 1/4 + 1/6।
R = 2.4 Ω।

অন্যগুলো কেন নয়:
- **খ:** গড় নয়।
- **গ:** এটা শ্রেণি।
- **ঘ:** 1/R = 1/R₁ + 1/R₂।

> সমান্তরাল তুল্য রোধ ক্ষুদ্রতমটির চেয়েও কম।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.3.2.t002', pg_temp.tid('phy2', 3, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.3.2.t002","topic":2,"level":2,"vars":{"R":{"set":[4,6,12]},"n":{"set":[2,3,4]}},"variants":[{"stems":["{R} Ω এর {n}টি রোধ প্রথমে শ্রেণিতে, পরে সমান্তরালে যুক্ত করা হলো। শ্রেণি তুল্য রোধ ও সমান্তরাল তুল্য রোধের অনুপাত কত?"],"answer":"n*n","format":"int","positive":true,"distractors":[{"expr":"n","why":"Rs = nR, Rp = R/n।"},{"expr":"1/(n*n)","why":"উল্টো অনুপাত।"},{"expr":"2*n","why":"n × n।"}],"solution":["Rs = {n}×{R}, Rp = {R}/{n}।","Rs/Rp = {=n*n}।"]}],"concept":["n টি সমান রোধে Rs/Rp = n²।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$12 Ω এর 3টি রোধ প্রথমে শ্রেণিতে, পরে সমান্তরালে যুক্ত করা হলো। শ্রেণি তুল্য রোধ ও সমান্তরাল তুল্য রোধের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9"},{"key":"b","text":"18"},{"key":"c","text":"3"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HP2.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 2) and not exists (select 1 from questions x where x.body = $j$12 Ω এর 3টি রোধ প্রথমে শ্রেণিতে, পরে সমান্তরালে যুক্ত করা হলো। শ্রেণি তুল্য রোধ ও সমান্তরাল তুল্য রোধের অনুপাত কত?$j$ and x.source_note = 'engine:HP2.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Rs = 3×12, Rp = 12/3।
Rs/Rp = 9।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** Rs = nR, Rp = R/n।
- **ঘ:** n × n।

> n টি সমান রোধে Rs/Rp = n²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 Ω এর 3টি রোধ প্রথমে শ্রেণিতে, পরে সমান্তরালে যুক্ত করা হলো। শ্রেণি তুল্য রোধ ও সমান্তরাল তুল্য রোধের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"18"},{"key":"b","text":"9"},{"key":"c","text":"3"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HP2.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 2) and not exists (select 1 from questions x where x.body = $j$4 Ω এর 3টি রোধ প্রথমে শ্রেণিতে, পরে সমান্তরালে যুক্ত করা হলো। শ্রেণি তুল্য রোধ ও সমান্তরাল তুল্য রোধের অনুপাত কত?$j$ and x.source_note = 'engine:HP2.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Rs = 3×4, Rp = 4/3।
Rs/Rp = 9।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** Rs = nR, Rp = R/n।
- **ঘ:** n × n।

> n টি সমান রোধে Rs/Rp = n²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$12 Ω এর 3টি রোধ প্রথমে শ্রেণিতে, পরে সমান্তরালে যুক্ত করা হলো। শ্রেণি তুল্য রোধ ও সমান্তরাল তুল্য রোধের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"18"},{"key":"b","text":"3"},{"key":"c","text":"6"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:HP2.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 2) and not exists (select 1 from questions x where x.body = $j$12 Ω এর 3টি রোধ প্রথমে শ্রেণিতে, পরে সমান্তরালে যুক্ত করা হলো। শ্রেণি তুল্য রোধ ও সমান্তরাল তুল্য রোধের অনুপাত কত?$j$ and x.source_note = 'engine:HP2.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Rs = 3×12, Rp = 12/3।
Rs/Rp = 9।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** Rs = nR, Rp = R/n।
- **গ:** n × n।

> n টি সমান রোধে Rs/Rp = n²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$12 Ω এর 4টি রোধ প্রথমে শ্রেণিতে, পরে সমান্তরালে যুক্ত করা হলো। শ্রেণি তুল্য রোধ ও সমান্তরাল তুল্য রোধের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"16"},{"key":"c","text":"8"},{"key":"d","text":"32"}]$j$::jsonb, 'engine:HP2.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 2) and not exists (select 1 from questions x where x.body = $j$12 Ω এর 4টি রোধ প্রথমে শ্রেণিতে, পরে সমান্তরালে যুক্ত করা হলো। শ্রেণি তুল্য রোধ ও সমান্তরাল তুল্য রোধের অনুপাত কত?$j$ and x.source_note = 'engine:HP2.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Rs = 4×12, Rp = 12/4।
Rs/Rp = 16।

অন্যগুলো কেন নয়:
- **ক:** Rs = nR, Rp = R/n।
- **গ:** n × n।
- **ঘ:** A common slip value — recheck each step.

> n টি সমান রোধে Rs/Rp = n²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$12 Ω এর 3টি রোধ প্রথমে শ্রেণিতে, পরে সমান্তরালে যুক্ত করা হলো। শ্রেণি তুল্য রোধ ও সমান্তরাল তুল্য রোধের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"3"},{"key":"c","text":"9"},{"key":"d","text":"18"}]$j$::jsonb, 'engine:HP2.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 2) and not exists (select 1 from questions x where x.body = $j$12 Ω এর 3টি রোধ প্রথমে শ্রেণিতে, পরে সমান্তরালে যুক্ত করা হলো। শ্রেণি তুল্য রোধ ও সমান্তরাল তুল্য রোধের অনুপাত কত?$j$ and x.source_note = 'engine:HP2.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Rs = 3×12, Rp = 12/3।
Rs/Rp = 9।

অন্যগুলো কেন নয়:
- **ক:** n × n।
- **খ:** Rs = nR, Rp = R/n।
- **ঘ:** A common slip value — recheck each step.

> n টি সমান রোধে Rs/Rp = n²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 Ω এর 2টি রোধ প্রথমে শ্রেণিতে, পরে সমান্তরালে যুক্ত করা হলো। শ্রেণি তুল্য রোধ ও সমান্তরাল তুল্য রোধের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"4"},{"key":"c","text":"8"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HP2.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 2) and not exists (select 1 from questions x where x.body = $j$6 Ω এর 2টি রোধ প্রথমে শ্রেণিতে, পরে সমান্তরালে যুক্ত করা হলো। শ্রেণি তুল্য রোধ ও সমান্তরাল তুল্য রোধের অনুপাত কত?$j$ and x.source_note = 'engine:HP2.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Rs = 2×6, Rp = 6/2।
Rs/Rp = 4।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** Rs = nR, Rp = R/n।

> n টি সমান রোধে Rs/Rp = n²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$12 Ω এর 2টি রোধ প্রথমে শ্রেণিতে, পরে সমান্তরালে যুক্ত করা হলো। শ্রেণি তুল্য রোধ ও সমান্তরাল তুল্য রোধের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"5"},{"key":"c","text":"4"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HP2.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 2) and not exists (select 1 from questions x where x.body = $j$12 Ω এর 2টি রোধ প্রথমে শ্রেণিতে, পরে সমান্তরালে যুক্ত করা হলো। শ্রেণি তুল্য রোধ ও সমান্তরাল তুল্য রোধের অনুপাত কত?$j$ and x.source_note = 'engine:HP2.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Rs = 2×12, Rp = 12/2।
Rs/Rp = 4।

অন্যগুলো কেন নয়:
- **ক:** Rs = nR, Rp = R/n।
- **খ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> n টি সমান রোধে Rs/Rp = n²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$12 Ω এর 2টি রোধ প্রথমে শ্রেণিতে, পরে সমান্তরালে যুক্ত করা হলো। শ্রেণি তুল্য রোধ ও সমান্তরাল তুল্য রোধের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"5"},{"key":"c","text":"8"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HP2.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 2) and not exists (select 1 from questions x where x.body = $j$12 Ω এর 2টি রোধ প্রথমে শ্রেণিতে, পরে সমান্তরালে যুক্ত করা হলো। শ্রেণি তুল্য রোধ ও সমান্তরাল তুল্য রোধের অনুপাত কত?$j$ and x.source_note = 'engine:HP2.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Rs = 2×12, Rp = 12/2।
Rs/Rp = 4।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** Rs = nR, Rp = R/n।

> n টি সমান রোধে Rs/Rp = n²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 Ω এর 2টি রোধ প্রথমে শ্রেণিতে, পরে সমান্তরালে যুক্ত করা হলো। শ্রেণি তুল্য রোধ ও সমান্তরাল তুল্য রোধের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"5"},{"key":"c","text":"4"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HP2.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 2) and not exists (select 1 from questions x where x.body = $j$6 Ω এর 2টি রোধ প্রথমে শ্রেণিতে, পরে সমান্তরালে যুক্ত করা হলো। শ্রেণি তুল্য রোধ ও সমান্তরাল তুল্য রোধের অনুপাত কত?$j$ and x.source_note = 'engine:HP2.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Rs = 2×6, Rp = 6/2।
Rs/Rp = 4।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **ঘ:** Rs = nR, Rp = R/n।

> n টি সমান রোধে Rs/Rp = n²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 Ω এর 4টি রোধ প্রথমে শ্রেণিতে, পরে সমান্তরালে যুক্ত করা হলো। শ্রেণি তুল্য রোধ ও সমান্তরাল তুল্য রোধের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"8"},{"key":"c","text":"16"},{"key":"d","text":"32"}]$j$::jsonb, 'engine:HP2.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 2) and not exists (select 1 from questions x where x.body = $j$6 Ω এর 4টি রোধ প্রথমে শ্রেণিতে, পরে সমান্তরালে যুক্ত করা হলো। শ্রেণি তুল্য রোধ ও সমান্তরাল তুল্য রোধের অনুপাত কত?$j$ and x.source_note = 'engine:HP2.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Rs = 4×6, Rp = 6/4।
Rs/Rp = 16।

অন্যগুলো কেন নয়:
- **ক:** Rs = nR, Rp = R/n।
- **খ:** n × n।
- **ঘ:** A common slip value — recheck each step.

> n টি সমান রোধে Rs/Rp = n²।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.3.3.t001', pg_temp.tid('phy2', 3, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.3.3.t001","topic":3,"level":2,"vars":{"E":{"set":[6,9,12]},"r":{"set":[0.5,1,2]},"R":{"set":[2,4,5,10]}},"variants":[{"stems":["তড়িচ্চালক শক্তি {E} V ও অভ্যন্তরীণ রোধ {r} Ω এর একটি কোষকে {R} Ω রোধের সাথে যুক্ত করা হলো। বর্তনীর প্রবাহ কত A?"],"answer":"E/(R+r)","format":"r2","positive":true,"distractors":[{"expr":"E/R","why":"অভ্যন্তরীণ রোধও যোগ হবে।"},{"expr":"E/r","why":"বাহ্যিক রোধ বাদ পড়েছে।"},{"expr":"E*(R+r)","why":"I = E/(R + r)।"}],"solution":["I = E/(R + r) = {E}/({R} + {r})।","≈ {=E/(R+r)|r2} A।"],"unit":"A"}],"concept":["কোষের প্রান্তীয় বিভব V = E − Ir।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িচ্চালক শক্তি 6 V ও অভ্যন্তরীণ রোধ 1 Ω এর একটি কোষকে 10 Ω রোধের সাথে যুক্ত করা হলো। বর্তনীর প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.6 A"},{"key":"b","text":"0.55 A"},{"key":"c","text":"66 A"},{"key":"d","text":"6 A"}]$j$::jsonb, 'engine:HP2.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 3) and not exists (select 1 from questions x where x.body = $j$তড়িচ্চালক শক্তি 6 V ও অভ্যন্তরীণ রোধ 1 Ω এর একটি কোষকে 10 Ω রোধের সাথে যুক্ত করা হলো। বর্তনীর প্রবাহ কত A?$j$ and x.source_note = 'engine:HP2.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$I = E/(R + r) = 6/(10 + 1)।
≈ 0.55 A।

অন্যগুলো কেন নয়:
- **ক:** অভ্যন্তরীণ রোধও যোগ হবে।
- **গ:** I = E/(R + r)।
- **ঘ:** বাহ্যিক রোধ বাদ পড়েছে।

> কোষের প্রান্তীয় বিভব V = E − Ir।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িচ্চালক শক্তি 6 V ও অভ্যন্তরীণ রোধ 1 Ω এর একটি কোষকে 4 Ω রোধের সাথে যুক্ত করা হলো। বর্তনীর প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.5 A"},{"key":"b","text":"6 A"},{"key":"c","text":"30 A"},{"key":"d","text":"1.2 A"}]$j$::jsonb, 'engine:HP2.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 3) and not exists (select 1 from questions x where x.body = $j$তড়িচ্চালক শক্তি 6 V ও অভ্যন্তরীণ রোধ 1 Ω এর একটি কোষকে 4 Ω রোধের সাথে যুক্ত করা হলো। বর্তনীর প্রবাহ কত A?$j$ and x.source_note = 'engine:HP2.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$I = E/(R + r) = 6/(4 + 1)।
≈ 1.2 A।

অন্যগুলো কেন নয়:
- **ক:** অভ্যন্তরীণ রোধও যোগ হবে।
- **খ:** বাহ্যিক রোধ বাদ পড়েছে।
- **গ:** I = E/(R + r)।

> কোষের প্রান্তীয় বিভব V = E − Ir।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িচ্চালক শক্তি 9 V ও অভ্যন্তরীণ রোধ 2 Ω এর একটি কোষকে 2 Ω রোধের সাথে যুক্ত করা হলো। বর্তনীর প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4.5 A"},{"key":"b","text":"1.13 A"},{"key":"c","text":"36 A"},{"key":"d","text":"2.25 A"}]$j$::jsonb, 'engine:HP2.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 3) and not exists (select 1 from questions x where x.body = $j$তড়িচ্চালক শক্তি 9 V ও অভ্যন্তরীণ রোধ 2 Ω এর একটি কোষকে 2 Ω রোধের সাথে যুক্ত করা হলো। বর্তনীর প্রবাহ কত A?$j$ and x.source_note = 'engine:HP2.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$I = E/(R + r) = 9/(2 + 2)।
≈ 2.25 A।

অন্যগুলো কেন নয়:
- **ক:** অভ্যন্তরীণ রোধও যোগ হবে।
- **খ:** A common slip value — recheck each step.
- **গ:** I = E/(R + r)।

> কোষের প্রান্তীয় বিভব V = E − Ir।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িচ্চালক শক্তি 12 V ও অভ্যন্তরীণ রোধ 0.5 Ω এর একটি কোষকে 2 Ω রোধের সাথে যুক্ত করা হলো। বর্তনীর প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"30 A"},{"key":"b","text":"24 A"},{"key":"c","text":"6 A"},{"key":"d","text":"4.8 A"}]$j$::jsonb, 'engine:HP2.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 3) and not exists (select 1 from questions x where x.body = $j$তড়িচ্চালক শক্তি 12 V ও অভ্যন্তরীণ রোধ 0.5 Ω এর একটি কোষকে 2 Ω রোধের সাথে যুক্ত করা হলো। বর্তনীর প্রবাহ কত A?$j$ and x.source_note = 'engine:HP2.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$I = E/(R + r) = 12/(2 + 0.5)।
≈ 4.8 A।

অন্যগুলো কেন নয়:
- **ক:** I = E/(R + r)।
- **খ:** বাহ্যিক রোধ বাদ পড়েছে।
- **গ:** অভ্যন্তরীণ রোধও যোগ হবে।

> কোষের প্রান্তীয় বিভব V = E − Ir।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িচ্চালক শক্তি 9 V ও অভ্যন্তরীণ রোধ 0.5 Ω এর একটি কোষকে 5 Ω রোধের সাথে যুক্ত করা হলো। বর্তনীর প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"49.5 A"},{"key":"b","text":"1.8 A"},{"key":"c","text":"1.64 A"},{"key":"d","text":"18 A"}]$j$::jsonb, 'engine:HP2.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 3) and not exists (select 1 from questions x where x.body = $j$তড়িচ্চালক শক্তি 9 V ও অভ্যন্তরীণ রোধ 0.5 Ω এর একটি কোষকে 5 Ω রোধের সাথে যুক্ত করা হলো। বর্তনীর প্রবাহ কত A?$j$ and x.source_note = 'engine:HP2.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$I = E/(R + r) = 9/(5 + 0.5)।
≈ 1.64 A।

অন্যগুলো কেন নয়:
- **ক:** I = E/(R + r)।
- **খ:** অভ্যন্তরীণ রোধও যোগ হবে।
- **ঘ:** বাহ্যিক রোধ বাদ পড়েছে।

> কোষের প্রান্তীয় বিভব V = E − Ir।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িচ্চালক শক্তি 12 V ও অভ্যন্তরীণ রোধ 1 Ω এর একটি কোষকে 5 Ω রোধের সাথে যুক্ত করা হলো। বর্তনীর প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"72 A"},{"key":"b","text":"2 A"},{"key":"c","text":"2.4 A"},{"key":"d","text":"12 A"}]$j$::jsonb, 'engine:HP2.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 3) and not exists (select 1 from questions x where x.body = $j$তড়িচ্চালক শক্তি 12 V ও অভ্যন্তরীণ রোধ 1 Ω এর একটি কোষকে 5 Ω রোধের সাথে যুক্ত করা হলো। বর্তনীর প্রবাহ কত A?$j$ and x.source_note = 'engine:HP2.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$I = E/(R + r) = 12/(5 + 1)।
≈ 2 A।

অন্যগুলো কেন নয়:
- **ক:** I = E/(R + r)।
- **গ:** অভ্যন্তরীণ রোধও যোগ হবে।
- **ঘ:** বাহ্যিক রোধ বাদ পড়েছে।

> কোষের প্রান্তীয় বিভব V = E − Ir।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িচ্চালক শক্তি 6 V ও অভ্যন্তরীণ রোধ 2 Ω এর একটি কোষকে 2 Ω রোধের সাথে যুক্ত করা হলো। বর্তনীর প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.75 A"},{"key":"b","text":"3 A"},{"key":"c","text":"24 A"},{"key":"d","text":"1.5 A"}]$j$::jsonb, 'engine:HP2.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 3) and not exists (select 1 from questions x where x.body = $j$তড়িচ্চালক শক্তি 6 V ও অভ্যন্তরীণ রোধ 2 Ω এর একটি কোষকে 2 Ω রোধের সাথে যুক্ত করা হলো। বর্তনীর প্রবাহ কত A?$j$ and x.source_note = 'engine:HP2.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$I = E/(R + r) = 6/(2 + 2)।
≈ 1.5 A।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** অভ্যন্তরীণ রোধও যোগ হবে।
- **গ:** I = E/(R + r)।

> কোষের প্রান্তীয় বিভব V = E − Ir।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িচ্চালক শক্তি 12 V ও অভ্যন্তরীণ রোধ 2 Ω এর একটি কোষকে 5 Ω রোধের সাথে যুক্ত করা হলো। বর্তনীর প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.4 A"},{"key":"b","text":"1.71 A"},{"key":"c","text":"84 A"},{"key":"d","text":"6 A"}]$j$::jsonb, 'engine:HP2.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 3) and not exists (select 1 from questions x where x.body = $j$তড়িচ্চালক শক্তি 12 V ও অভ্যন্তরীণ রোধ 2 Ω এর একটি কোষকে 5 Ω রোধের সাথে যুক্ত করা হলো। বর্তনীর প্রবাহ কত A?$j$ and x.source_note = 'engine:HP2.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$I = E/(R + r) = 12/(5 + 2)।
≈ 1.71 A।

অন্যগুলো কেন নয়:
- **ক:** অভ্যন্তরীণ রোধও যোগ হবে।
- **গ:** I = E/(R + r)।
- **ঘ:** বাহ্যিক রোধ বাদ পড়েছে।

> কোষের প্রান্তীয় বিভব V = E − Ir।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িচ্চালক শক্তি 9 V ও অভ্যন্তরীণ রোধ 0.5 Ω এর একটি কোষকে 2 Ω রোধের সাথে যুক্ত করা হলো। বর্তনীর প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4.5 A"},{"key":"b","text":"18 A"},{"key":"c","text":"3.6 A"},{"key":"d","text":"22.5 A"}]$j$::jsonb, 'engine:HP2.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 3) and not exists (select 1 from questions x where x.body = $j$তড়িচ্চালক শক্তি 9 V ও অভ্যন্তরীণ রোধ 0.5 Ω এর একটি কোষকে 2 Ω রোধের সাথে যুক্ত করা হলো। বর্তনীর প্রবাহ কত A?$j$ and x.source_note = 'engine:HP2.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$I = E/(R + r) = 9/(2 + 0.5)।
≈ 3.6 A।

অন্যগুলো কেন নয়:
- **ক:** অভ্যন্তরীণ রোধও যোগ হবে।
- **খ:** বাহ্যিক রোধ বাদ পড়েছে।
- **ঘ:** I = E/(R + r)।

> কোষের প্রান্তীয় বিভব V = E − Ir।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িচ্চালক শক্তি 6 V ও অভ্যন্তরীণ রোধ 1 Ω এর একটি কোষকে 4 Ω রোধের সাথে যুক্ত করা হলো। বর্তনীর প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.2 A"},{"key":"b","text":"1.5 A"},{"key":"c","text":"6 A"},{"key":"d","text":"30 A"}]$j$::jsonb, 'engine:HP2.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 3) and not exists (select 1 from questions x where x.body = $j$তড়িচ্চালক শক্তি 6 V ও অভ্যন্তরীণ রোধ 1 Ω এর একটি কোষকে 4 Ω রোধের সাথে যুক্ত করা হলো। বর্তনীর প্রবাহ কত A?$j$ and x.source_note = 'engine:HP2.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$I = E/(R + r) = 6/(4 + 1)।
≈ 1.2 A।

অন্যগুলো কেন নয়:
- **খ:** অভ্যন্তরীণ রোধও যোগ হবে।
- **গ:** বাহ্যিক রোধ বাদ পড়েছে।
- **ঘ:** I = E/(R + r)।

> কোষের প্রান্তীয় বিভব V = E − Ir।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.3.3.t002', pg_temp.tid('phy2', 3, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.3.3.t002","topic":3,"level":2,"vars":{"E":{"set":[6,9,12]},"r":{"set":[0.5,1,2]},"R":{"set":[4,5,10]}},"variants":[{"stems":["E = {E} V, r = {r} Ω এর একটি কোষ {R} Ω বাহ্যিক রোধে যুক্ত। কোষের প্রান্তীয় বিভব পার্থক্য কত V?"],"answer":"E*R/(R+r)","format":"r2","positive":true,"distractors":[{"expr":"E","why":"অভ্যন্তরীণ রোধে বিভব পতন হয়।"},{"expr":"E*r/(R+r)","why":"এটা অভ্যন্তরীণ পতন।"},{"expr":"E - r","why":"V = E − Ir।"}],"solution":["I = {E}/({R}+{r}), V = IR।","≈ {=E*R/(R+r)|r2} V।"],"unit":"V"}],"concept":["খোলা বর্তনীতে প্রান্তীয় বিভব = তড়িচ্চালক শক্তি।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$E = 12 V, r = 2 Ω এর একটি কোষ 4 Ω বাহ্যিক রোধে যুক্ত। কোষের প্রান্তীয় বিভব পার্থক্য কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 V"},{"key":"b","text":"10 V"},{"key":"c","text":"8 V"},{"key":"d","text":"12 V"}]$j$::jsonb, 'engine:HP2.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 3) and not exists (select 1 from questions x where x.body = $j$E = 12 V, r = 2 Ω এর একটি কোষ 4 Ω বাহ্যিক রোধে যুক্ত। কোষের প্রান্তীয় বিভব পার্থক্য কত V?$j$ and x.source_note = 'engine:HP2.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$I = 12/(4+2), V = IR।
≈ 8 V।

অন্যগুলো কেন নয়:
- **ক:** এটা অভ্যন্তরীণ পতন।
- **খ:** V = E − Ir।
- **ঘ:** অভ্যন্তরীণ রোধে বিভব পতন হয়।

> খোলা বর্তনীতে প্রান্তীয় বিভব = তড়িচ্চালক শক্তি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$E = 6 V, r = 1 Ω এর একটি কোষ 4 Ω বাহ্যিক রোধে যুক্ত। কোষের প্রান্তীয় বিভব পার্থক্য কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6 V"},{"key":"b","text":"5 V"},{"key":"c","text":"1.2 V"},{"key":"d","text":"4.8 V"}]$j$::jsonb, 'engine:HP2.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 3) and not exists (select 1 from questions x where x.body = $j$E = 6 V, r = 1 Ω এর একটি কোষ 4 Ω বাহ্যিক রোধে যুক্ত। কোষের প্রান্তীয় বিভব পার্থক্য কত V?$j$ and x.source_note = 'engine:HP2.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$I = 6/(4+1), V = IR।
≈ 4.8 V।

অন্যগুলো কেন নয়:
- **ক:** অভ্যন্তরীণ রোধে বিভব পতন হয়।
- **খ:** V = E − Ir।
- **গ:** এটা অভ্যন্তরীণ পতন।

> খোলা বর্তনীতে প্রান্তীয় বিভব = তড়িচ্চালক শক্তি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$E = 6 V, r = 1 Ω এর একটি কোষ 4 Ω বাহ্যিক রোধে যুক্ত। কোষের প্রান্তীয় বিভব পার্থক্য কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 V"},{"key":"b","text":"1.2 V"},{"key":"c","text":"6 V"},{"key":"d","text":"4.8 V"}]$j$::jsonb, 'engine:HP2.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 3) and not exists (select 1 from questions x where x.body = $j$E = 6 V, r = 1 Ω এর একটি কোষ 4 Ω বাহ্যিক রোধে যুক্ত। কোষের প্রান্তীয় বিভব পার্থক্য কত V?$j$ and x.source_note = 'engine:HP2.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$I = 6/(4+1), V = IR।
≈ 4.8 V।

অন্যগুলো কেন নয়:
- **ক:** V = E − Ir।
- **খ:** এটা অভ্যন্তরীণ পতন।
- **গ:** অভ্যন্তরীণ রোধে বিভব পতন হয়।

> খোলা বর্তনীতে প্রান্তীয় বিভব = তড়িচ্চালক শক্তি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$E = 6 V, r = 0.5 Ω এর একটি কোষ 4 Ω বাহ্যিক রোধে যুক্ত। কোষের প্রান্তীয় বিভব পার্থক্য কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6 V"},{"key":"b","text":"5.33 V"},{"key":"c","text":"5.5 V"},{"key":"d","text":"0.67 V"}]$j$::jsonb, 'engine:HP2.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 3) and not exists (select 1 from questions x where x.body = $j$E = 6 V, r = 0.5 Ω এর একটি কোষ 4 Ω বাহ্যিক রোধে যুক্ত। কোষের প্রান্তীয় বিভব পার্থক্য কত V?$j$ and x.source_note = 'engine:HP2.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$I = 6/(4+0.5), V = IR।
≈ 5.33 V।

অন্যগুলো কেন নয়:
- **ক:** অভ্যন্তরীণ রোধে বিভব পতন হয়।
- **গ:** V = E − Ir।
- **ঘ:** এটা অভ্যন্তরীণ পতন।

> খোলা বর্তনীতে প্রান্তীয় বিভব = তড়িচ্চালক শক্তি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$E = 6 V, r = 2 Ω এর একটি কোষ 5 Ω বাহ্যিক রোধে যুক্ত। কোষের প্রান্তীয় বিভব পার্থক্য কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 V"},{"key":"b","text":"1.71 V"},{"key":"c","text":"4.29 V"},{"key":"d","text":"6 V"}]$j$::jsonb, 'engine:HP2.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 3) and not exists (select 1 from questions x where x.body = $j$E = 6 V, r = 2 Ω এর একটি কোষ 5 Ω বাহ্যিক রোধে যুক্ত। কোষের প্রান্তীয় বিভব পার্থক্য কত V?$j$ and x.source_note = 'engine:HP2.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$I = 6/(5+2), V = IR।
≈ 4.29 V।

অন্যগুলো কেন নয়:
- **ক:** V = E − Ir।
- **খ:** এটা অভ্যন্তরীণ পতন।
- **ঘ:** অভ্যন্তরীণ রোধে বিভব পতন হয়।

> খোলা বর্তনীতে প্রান্তীয় বিভব = তড়িচ্চালক শক্তি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$E = 6 V, r = 1 Ω এর একটি কোষ 5 Ω বাহ্যিক রোধে যুক্ত। কোষের প্রান্তীয় বিভব পার্থক্য কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 V"},{"key":"b","text":"6 V"},{"key":"c","text":"1 V"},{"key":"d","text":"5 V"}]$j$::jsonb, 'engine:HP2.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 3) and not exists (select 1 from questions x where x.body = $j$E = 6 V, r = 1 Ω এর একটি কোষ 5 Ω বাহ্যিক রোধে যুক্ত। কোষের প্রান্তীয় বিভব পার্থক্য কত V?$j$ and x.source_note = 'engine:HP2.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$I = 6/(5+1), V = IR।
≈ 5 V।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** অভ্যন্তরীণ রোধে বিভব পতন হয়।
- **গ:** এটা অভ্যন্তরীণ পতন।

> খোলা বর্তনীতে প্রান্তীয় বিভব = তড়িচ্চালক শক্তি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$E = 9 V, r = 0.5 Ω এর একটি কোষ 5 Ω বাহ্যিক রোধে যুক্ত। কোষের প্রান্তীয় বিভব পার্থক্য কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9 V"},{"key":"b","text":"8.18 V"},{"key":"c","text":"8.5 V"},{"key":"d","text":"0.82 V"}]$j$::jsonb, 'engine:HP2.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 3) and not exists (select 1 from questions x where x.body = $j$E = 9 V, r = 0.5 Ω এর একটি কোষ 5 Ω বাহ্যিক রোধে যুক্ত। কোষের প্রান্তীয় বিভব পার্থক্য কত V?$j$ and x.source_note = 'engine:HP2.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$I = 9/(5+0.5), V = IR।
≈ 8.18 V।

অন্যগুলো কেন নয়:
- **ক:** অভ্যন্তরীণ রোধে বিভব পতন হয়।
- **গ:** V = E − Ir।
- **ঘ:** এটা অভ্যন্তরীণ পতন।

> খোলা বর্তনীতে প্রান্তীয় বিভব = তড়িচ্চালক শক্তি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$E = 9 V, r = 1 Ω এর একটি কোষ 4 Ω বাহ্যিক রোধে যুক্ত। কোষের প্রান্তীয় বিভব পার্থক্য কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.8 V"},{"key":"b","text":"8 V"},{"key":"c","text":"9 V"},{"key":"d","text":"7.2 V"}]$j$::jsonb, 'engine:HP2.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 3) and not exists (select 1 from questions x where x.body = $j$E = 9 V, r = 1 Ω এর একটি কোষ 4 Ω বাহ্যিক রোধে যুক্ত। কোষের প্রান্তীয় বিভব পার্থক্য কত V?$j$ and x.source_note = 'engine:HP2.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$I = 9/(4+1), V = IR।
≈ 7.2 V।

অন্যগুলো কেন নয়:
- **ক:** এটা অভ্যন্তরীণ পতন।
- **খ:** V = E − Ir।
- **গ:** অভ্যন্তরীণ রোধে বিভব পতন হয়।

> খোলা বর্তনীতে প্রান্তীয় বিভব = তড়িচ্চালক শক্তি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$E = 6 V, r = 1 Ω এর একটি কোষ 5 Ω বাহ্যিক রোধে যুক্ত। কোষের প্রান্তীয় বিভব পার্থক্য কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6 V"},{"key":"b","text":"1 V"},{"key":"c","text":"5 V"},{"key":"d","text":"10 V"}]$j$::jsonb, 'engine:HP2.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 3) and not exists (select 1 from questions x where x.body = $j$E = 6 V, r = 1 Ω এর একটি কোষ 5 Ω বাহ্যিক রোধে যুক্ত। কোষের প্রান্তীয় বিভব পার্থক্য কত V?$j$ and x.source_note = 'engine:HP2.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$I = 6/(5+1), V = IR।
≈ 5 V।

অন্যগুলো কেন নয়:
- **ক:** অভ্যন্তরীণ রোধে বিভব পতন হয়।
- **খ:** এটা অভ্যন্তরীণ পতন।
- **ঘ:** A common slip value — recheck each step.

> খোলা বর্তনীতে প্রান্তীয় বিভব = তড়িচ্চালক শক্তি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$E = 6 V, r = 0.5 Ω এর একটি কোষ 4 Ω বাহ্যিক রোধে যুক্ত। কোষের প্রান্তীয় বিভব পার্থক্য কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6 V"},{"key":"b","text":"5.5 V"},{"key":"c","text":"0.67 V"},{"key":"d","text":"5.33 V"}]$j$::jsonb, 'engine:HP2.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 3) and not exists (select 1 from questions x where x.body = $j$E = 6 V, r = 0.5 Ω এর একটি কোষ 4 Ω বাহ্যিক রোধে যুক্ত। কোষের প্রান্তীয় বিভব পার্থক্য কত V?$j$ and x.source_note = 'engine:HP2.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$I = 6/(4+0.5), V = IR।
≈ 5.33 V।

অন্যগুলো কেন নয়:
- **ক:** অভ্যন্তরীণ রোধে বিভব পতন হয়।
- **খ:** V = E − Ir।
- **গ:** এটা অভ্যন্তরীণ পতন।

> খোলা বর্তনীতে প্রান্তীয় বিভব = তড়িচ্চালক শক্তি।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.3.6.t001', pg_temp.tid('phy2', 3, 6), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.3.6.t001","topic":6,"level":2,"vars":{"P":{"set":[40,60,100]},"V":{"set":[220]}},"variants":[{"stems":["{V} V − {P} W একটি বাল্বের রোধ কত Ω?"],"answer":"V*V/P","format":"r0","positive":true,"distractors":[{"expr":"V/P","why":"R = V²/P।"},{"expr":"P/V","why":"এটা প্রবাহ।"},{"expr":"P*V","why":"এককে মেলে না।"}],"solution":["R = V²/P = {V}²/{P}।","= {=V*V/P|r0} Ω।"],"unit":"Ω"}],"concept":["P = VI = V²/R = I²R।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$220 V − 40 W একটি বাল্বের রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8800 Ω"},{"key":"b","text":"6 Ω"},{"key":"c","text":"1210 Ω"},{"key":"d","text":"2420 Ω"}]$j$::jsonb, 'engine:HP2.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 6) and not exists (select 1 from questions x where x.body = $j$220 V − 40 W একটি বাল্বের রোধ কত Ω?$j$ and x.source_note = 'engine:HP2.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R = V²/P = 220²/40।
= 1210 Ω।

অন্যগুলো কেন নয়:
- **ক:** এককে মেলে না।
- **খ:** R = V²/P।
- **ঘ:** A common slip value — recheck each step.

> P = VI = V²/R = I²R।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$220 V − 60 W একটি বাল্বের রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"13200 Ω"},{"key":"b","text":"4 Ω"},{"key":"c","text":"1613 Ω"},{"key":"d","text":"807 Ω"}]$j$::jsonb, 'engine:HP2.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 6) and not exists (select 1 from questions x where x.body = $j$220 V − 60 W একটি বাল্বের রোধ কত Ω?$j$ and x.source_note = 'engine:HP2.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$R = V²/P = 220²/60।
= 807 Ω।

অন্যগুলো কেন নয়:
- **ক:** এককে মেলে না।
- **খ:** R = V²/P।
- **গ:** A common slip value — recheck each step.

> P = VI = V²/R = I²R।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$220 V − 40 W একটি বাল্বের রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2420 Ω"},{"key":"b","text":"8800 Ω"},{"key":"c","text":"1210 Ω"},{"key":"d","text":"6 Ω"}]$j$::jsonb, 'engine:HP2.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 6) and not exists (select 1 from questions x where x.body = $j$220 V − 40 W একটি বাল্বের রোধ কত Ω?$j$ and x.source_note = 'engine:HP2.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R = V²/P = 220²/40।
= 1210 Ω।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** এককে মেলে না।
- **ঘ:** R = V²/P।

> P = VI = V²/R = I²R।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$220 V − 60 W একটি বাল্বের রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"807 Ω"},{"key":"b","text":"4 Ω"},{"key":"c","text":"1613 Ω"},{"key":"d","text":"13200 Ω"}]$j$::jsonb, 'engine:HP2.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 6) and not exists (select 1 from questions x where x.body = $j$220 V − 60 W একটি বাল্বের রোধ কত Ω?$j$ and x.source_note = 'engine:HP2.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R = V²/P = 220²/60।
= 807 Ω।

অন্যগুলো কেন নয়:
- **খ:** R = V²/P।
- **গ:** A common slip value — recheck each step.
- **ঘ:** এককে মেলে না।

> P = VI = V²/R = I²R।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$220 V − 100 W একটি বাল্বের রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"484 Ω"},{"key":"b","text":"968 Ω"},{"key":"c","text":"2 Ω"},{"key":"d","text":"22000 Ω"}]$j$::jsonb, 'engine:HP2.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 6) and not exists (select 1 from questions x where x.body = $j$220 V − 100 W একটি বাল্বের রোধ কত Ω?$j$ and x.source_note = 'engine:HP2.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R = V²/P = 220²/100।
= 484 Ω।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** R = V²/P।
- **ঘ:** এককে মেলে না।

> P = VI = V²/R = I²R।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$220 V − 60 W একটি বাল্বের রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"807 Ω"},{"key":"b","text":"13200 Ω"},{"key":"c","text":"1613 Ω"},{"key":"d","text":"4 Ω"}]$j$::jsonb, 'engine:HP2.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 6) and not exists (select 1 from questions x where x.body = $j$220 V − 60 W একটি বাল্বের রোধ কত Ω?$j$ and x.source_note = 'engine:HP2.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R = V²/P = 220²/60।
= 807 Ω।

অন্যগুলো কেন নয়:
- **খ:** এককে মেলে না।
- **গ:** A common slip value — recheck each step.
- **ঘ:** R = V²/P।

> P = VI = V²/R = I²R।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$220 V − 60 W একটি বাল্বের রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1613 Ω"},{"key":"b","text":"13200 Ω"},{"key":"c","text":"807 Ω"},{"key":"d","text":"4 Ω"}]$j$::jsonb, 'engine:HP2.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 6) and not exists (select 1 from questions x where x.body = $j$220 V − 60 W একটি বাল্বের রোধ কত Ω?$j$ and x.source_note = 'engine:HP2.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R = V²/P = 220²/60।
= 807 Ω।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** এককে মেলে না।
- **ঘ:** R = V²/P।

> P = VI = V²/R = I²R।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$220 V − 100 W একটি বাল্বের রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 Ω"},{"key":"b","text":"22000 Ω"},{"key":"c","text":"484 Ω"},{"key":"d","text":"968 Ω"}]$j$::jsonb, 'engine:HP2.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 6) and not exists (select 1 from questions x where x.body = $j$220 V − 100 W একটি বাল্বের রোধ কত Ω?$j$ and x.source_note = 'engine:HP2.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R = V²/P = 220²/100।
= 484 Ω।

অন্যগুলো কেন নয়:
- **ক:** R = V²/P।
- **খ:** এককে মেলে না।
- **ঘ:** A common slip value — recheck each step.

> P = VI = V²/R = I²R।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$220 V − 60 W একটি বাল্বের রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 Ω"},{"key":"b","text":"807 Ω"},{"key":"c","text":"1613 Ω"},{"key":"d","text":"13200 Ω"}]$j$::jsonb, 'engine:HP2.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 6) and not exists (select 1 from questions x where x.body = $j$220 V − 60 W একটি বাল্বের রোধ কত Ω?$j$ and x.source_note = 'engine:HP2.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R = V²/P = 220²/60।
= 807 Ω।

অন্যগুলো কেন নয়:
- **ক:** R = V²/P।
- **গ:** A common slip value — recheck each step.
- **ঘ:** এককে মেলে না।

> P = VI = V²/R = I²R।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$220 V − 40 W একটি বাল্বের রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6 Ω"},{"key":"b","text":"8800 Ω"},{"key":"c","text":"1210 Ω"},{"key":"d","text":"2420 Ω"}]$j$::jsonb, 'engine:HP2.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 6) and not exists (select 1 from questions x where x.body = $j$220 V − 40 W একটি বাল্বের রোধ কত Ω?$j$ and x.source_note = 'engine:HP2.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R = V²/P = 220²/40।
= 1210 Ω।

অন্যগুলো কেন নয়:
- **ক:** R = V²/P।
- **খ:** এককে মেলে না।
- **ঘ:** A common slip value — recheck each step.

> P = VI = V²/R = I²R।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.3.6.t002', pg_temp.tid('phy2', 3, 6), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.3.6.t002","topic":6,"level":2,"vars":{"P":{"set":[100,500,1000,1500]},"h":{"set":[2,4,5,8]},"d":{"set":[30]}},"variants":[{"stems":["{P} W এর একটি যন্ত্র প্রতিদিন {h} ঘণ্টা চলে। {d} দিনে কত ইউনিট (kWh) বিদ্যুৎ খরচ হবে?"],"answer":"P*h*d/1000","format":"r1","positive":true,"distractors":[{"expr":"P*h*d","why":"W → kW: ÷ 1000।"},{"expr":"P*h/1000","why":"মাসের দিন গুণ বাকি।"},{"expr":"P*h*d/100","why":"1 kW = 1000 W।"}],"solution":["শক্তি = {P}/1000 kW × {h} h × {d}।","= {=P*h*d/1000|r1} kWh।"],"unit":"kWh"}],"concept":["1 ইউনিট = 1 kWh = 3.6×10⁶ J।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1500 W এর একটি যন্ত্র প্রতিদিন 2 ঘণ্টা চলে। 30 দিনে কত ইউনিট (kWh) বিদ্যুৎ খরচ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"90000 kWh"},{"key":"b","text":"90 kWh"},{"key":"c","text":"900 kWh"},{"key":"d","text":"3 kWh"}]$j$::jsonb, 'engine:HP2.3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 6) and not exists (select 1 from questions x where x.body = $j$1500 W এর একটি যন্ত্র প্রতিদিন 2 ঘণ্টা চলে। 30 দিনে কত ইউনিট (kWh) বিদ্যুৎ খরচ হবে?$j$ and x.source_note = 'engine:HP2.3.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$শক্তি = 1500/1000 kW × 2 h × 30।
= 90 kWh।

অন্যগুলো কেন নয়:
- **ক:** W → kW: ÷ 1000।
- **গ:** 1 kW = 1000 W।
- **ঘ:** মাসের দিন গুণ বাকি।

> 1 ইউনিট = 1 kWh = 3.6×10⁶ J।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$500 W এর একটি যন্ত্র প্রতিদিন 4 ঘণ্টা চলে। 30 দিনে কত ইউনিট (kWh) বিদ্যুৎ খরচ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"60000 kWh"},{"key":"b","text":"600 kWh"},{"key":"c","text":"2 kWh"},{"key":"d","text":"60 kWh"}]$j$::jsonb, 'engine:HP2.3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 6) and not exists (select 1 from questions x where x.body = $j$500 W এর একটি যন্ত্র প্রতিদিন 4 ঘণ্টা চলে। 30 দিনে কত ইউনিট (kWh) বিদ্যুৎ খরচ হবে?$j$ and x.source_note = 'engine:HP2.3.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$শক্তি = 500/1000 kW × 4 h × 30।
= 60 kWh।

অন্যগুলো কেন নয়:
- **ক:** W → kW: ÷ 1000।
- **খ:** 1 kW = 1000 W।
- **গ:** মাসের দিন গুণ বাকি।

> 1 ইউনিট = 1 kWh = 3.6×10⁶ J।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1500 W এর একটি যন্ত্র প্রতিদিন 2 ঘণ্টা চলে। 30 দিনে কত ইউনিট (kWh) বিদ্যুৎ খরচ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"900 kWh"},{"key":"b","text":"3 kWh"},{"key":"c","text":"90000 kWh"},{"key":"d","text":"90 kWh"}]$j$::jsonb, 'engine:HP2.3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 6) and not exists (select 1 from questions x where x.body = $j$1500 W এর একটি যন্ত্র প্রতিদিন 2 ঘণ্টা চলে। 30 দিনে কত ইউনিট (kWh) বিদ্যুৎ খরচ হবে?$j$ and x.source_note = 'engine:HP2.3.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$শক্তি = 1500/1000 kW × 2 h × 30।
= 90 kWh।

অন্যগুলো কেন নয়:
- **ক:** 1 kW = 1000 W।
- **খ:** মাসের দিন গুণ বাকি।
- **গ:** W → kW: ÷ 1000।

> 1 ইউনিট = 1 kWh = 3.6×10⁶ J।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$500 W এর একটি যন্ত্র প্রতিদিন 2 ঘণ্টা চলে। 30 দিনে কত ইউনিট (kWh) বিদ্যুৎ খরচ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"30000 kWh"},{"key":"b","text":"30 kWh"},{"key":"c","text":"300 kWh"},{"key":"d","text":"1 kWh"}]$j$::jsonb, 'engine:HP2.3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 6) and not exists (select 1 from questions x where x.body = $j$500 W এর একটি যন্ত্র প্রতিদিন 2 ঘণ্টা চলে। 30 দিনে কত ইউনিট (kWh) বিদ্যুৎ খরচ হবে?$j$ and x.source_note = 'engine:HP2.3.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$শক্তি = 500/1000 kW × 2 h × 30।
= 30 kWh।

অন্যগুলো কেন নয়:
- **ক:** W → kW: ÷ 1000।
- **গ:** 1 kW = 1000 W।
- **ঘ:** মাসের দিন গুণ বাকি।

> 1 ইউনিট = 1 kWh = 3.6×10⁶ J।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1000 W এর একটি যন্ত্র প্রতিদিন 5 ঘণ্টা চলে। 30 দিনে কত ইউনিট (kWh) বিদ্যুৎ খরচ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 kWh"},{"key":"b","text":"150000 kWh"},{"key":"c","text":"1500 kWh"},{"key":"d","text":"150 kWh"}]$j$::jsonb, 'engine:HP2.3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 6) and not exists (select 1 from questions x where x.body = $j$1000 W এর একটি যন্ত্র প্রতিদিন 5 ঘণ্টা চলে। 30 দিনে কত ইউনিট (kWh) বিদ্যুৎ খরচ হবে?$j$ and x.source_note = 'engine:HP2.3.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$শক্তি = 1000/1000 kW × 5 h × 30।
= 150 kWh।

অন্যগুলো কেন নয়:
- **ক:** মাসের দিন গুণ বাকি।
- **খ:** W → kW: ÷ 1000।
- **গ:** 1 kW = 1000 W।

> 1 ইউনিট = 1 kWh = 3.6×10⁶ J।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$500 W এর একটি যন্ত্র প্রতিদিন 8 ঘণ্টা চলে। 30 দিনে কত ইউনিট (kWh) বিদ্যুৎ খরচ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"120000 kWh"},{"key":"b","text":"4 kWh"},{"key":"c","text":"120 kWh"},{"key":"d","text":"1200 kWh"}]$j$::jsonb, 'engine:HP2.3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 6) and not exists (select 1 from questions x where x.body = $j$500 W এর একটি যন্ত্র প্রতিদিন 8 ঘণ্টা চলে। 30 দিনে কত ইউনিট (kWh) বিদ্যুৎ খরচ হবে?$j$ and x.source_note = 'engine:HP2.3.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$শক্তি = 500/1000 kW × 8 h × 30।
= 120 kWh।

অন্যগুলো কেন নয়:
- **ক:** W → kW: ÷ 1000।
- **খ:** মাসের দিন গুণ বাকি।
- **ঘ:** 1 kW = 1000 W।

> 1 ইউনিট = 1 kWh = 3.6×10⁶ J।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$500 W এর একটি যন্ত্র প্রতিদিন 4 ঘণ্টা চলে। 30 দিনে কত ইউনিট (kWh) বিদ্যুৎ খরচ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"60000 kWh"},{"key":"b","text":"60 kWh"},{"key":"c","text":"600 kWh"},{"key":"d","text":"2 kWh"}]$j$::jsonb, 'engine:HP2.3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 6) and not exists (select 1 from questions x where x.body = $j$500 W এর একটি যন্ত্র প্রতিদিন 4 ঘণ্টা চলে। 30 দিনে কত ইউনিট (kWh) বিদ্যুৎ খরচ হবে?$j$ and x.source_note = 'engine:HP2.3.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$শক্তি = 500/1000 kW × 4 h × 30।
= 60 kWh।

অন্যগুলো কেন নয়:
- **ক:** W → kW: ÷ 1000।
- **গ:** 1 kW = 1000 W।
- **ঘ:** মাসের দিন গুণ বাকি।

> 1 ইউনিট = 1 kWh = 3.6×10⁶ J।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1500 W এর একটি যন্ত্র প্রতিদিন 8 ঘণ্টা চলে। 30 দিনে কত ইউনিট (kWh) বিদ্যুৎ খরচ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"360000 kWh"},{"key":"b","text":"12 kWh"},{"key":"c","text":"360 kWh"},{"key":"d","text":"3600 kWh"}]$j$::jsonb, 'engine:HP2.3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 6) and not exists (select 1 from questions x where x.body = $j$1500 W এর একটি যন্ত্র প্রতিদিন 8 ঘণ্টা চলে। 30 দিনে কত ইউনিট (kWh) বিদ্যুৎ খরচ হবে?$j$ and x.source_note = 'engine:HP2.3.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$শক্তি = 1500/1000 kW × 8 h × 30।
= 360 kWh।

অন্যগুলো কেন নয়:
- **ক:** W → kW: ÷ 1000।
- **খ:** মাসের দিন গুণ বাকি।
- **ঘ:** 1 kW = 1000 W।

> 1 ইউনিট = 1 kWh = 3.6×10⁶ J।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1500 W এর একটি যন্ত্র প্রতিদিন 8 ঘণ্টা চলে। 30 দিনে কত ইউনিট (kWh) বিদ্যুৎ খরচ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12 kWh"},{"key":"b","text":"360000 kWh"},{"key":"c","text":"3600 kWh"},{"key":"d","text":"360 kWh"}]$j$::jsonb, 'engine:HP2.3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 6) and not exists (select 1 from questions x where x.body = $j$1500 W এর একটি যন্ত্র প্রতিদিন 8 ঘণ্টা চলে। 30 দিনে কত ইউনিট (kWh) বিদ্যুৎ খরচ হবে?$j$ and x.source_note = 'engine:HP2.3.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$শক্তি = 1500/1000 kW × 8 h × 30।
= 360 kWh।

অন্যগুলো কেন নয়:
- **ক:** মাসের দিন গুণ বাকি।
- **খ:** W → kW: ÷ 1000।
- **গ:** 1 kW = 1000 W।

> 1 ইউনিট = 1 kWh = 3.6×10⁶ J।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1500 W এর একটি যন্ত্র প্রতিদিন 8 ঘণ্টা চলে। 30 দিনে কত ইউনিট (kWh) বিদ্যুৎ খরচ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12 kWh"},{"key":"b","text":"360 kWh"},{"key":"c","text":"360000 kWh"},{"key":"d","text":"3600 kWh"}]$j$::jsonb, 'engine:HP2.3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 6) and not exists (select 1 from questions x where x.body = $j$1500 W এর একটি যন্ত্র প্রতিদিন 8 ঘণ্টা চলে। 30 দিনে কত ইউনিট (kWh) বিদ্যুৎ খরচ হবে?$j$ and x.source_note = 'engine:HP2.3.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$শক্তি = 1500/1000 kW × 8 h × 30।
= 360 kWh।

অন্যগুলো কেন নয়:
- **ক:** মাসের দিন গুণ বাকি।
- **গ:** W → kW: ÷ 1000।
- **ঘ:** 1 kW = 1000 W।

> 1 ইউনিট = 1 kWh = 3.6×10⁶ J।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.3.5.t001', pg_temp.tid('phy2', 3, 5), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.3.5.t001","topic":5,"level":2,"vars":{"P":{"set":[2,4,5,10]},"Q":{"set":[4,8,10,20]},"R":{"set":[3,6,12]}},"variants":[{"stems":["একটি হুইটস্টোন ব্রিজের তিন বাহুর রোধ P = {P} Ω, Q = {Q} Ω, R = {R} Ω। ব্রিজ সাম্যে থাকলে চতুর্থ রোধ S কত Ω?"],"answer":"Q*R/P","format":"r2","positive":true,"distractors":[{"expr":"P*R/Q","why":"P/Q = R/S।"},{"expr":"P*Q/R","why":"অনুপাত মিলাও।"},{"expr":"P+Q-R","why":"অনুপাতের সূত্র।"}],"solution":["সাম্যে P/Q = R/S → S = QR/P।","= {Q}×{R}/{P} = {=Q*R/P|r2} Ω।"],"unit":"Ω"}],"concept":["সাম্যে গ্যালভানোমিটারে প্রবাহ শূন্য।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হুইটস্টোন ব্রিজের তিন বাহুর রোধ P = 2 Ω, Q = 4 Ω, R = 3 Ω। ব্রিজ সাম্যে থাকলে চতুর্থ রোধ S কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.5 Ω"},{"key":"b","text":"2.67 Ω"},{"key":"c","text":"3 Ω"},{"key":"d","text":"6 Ω"}]$j$::jsonb, 'engine:HP2.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি হুইটস্টোন ব্রিজের তিন বাহুর রোধ P = 2 Ω, Q = 4 Ω, R = 3 Ω। ব্রিজ সাম্যে থাকলে চতুর্থ রোধ S কত Ω?$j$ and x.source_note = 'engine:HP2.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সাম্যে P/Q = R/S → S = QR/P।
= 4×3/2 = 6 Ω।

অন্যগুলো কেন নয়:
- **ক:** P/Q = R/S।
- **খ:** অনুপাত মিলাও।
- **গ:** অনুপাতের সূত্র।

> সাম্যে গ্যালভানোমিটারে প্রবাহ শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হুইটস্টোন ব্রিজের তিন বাহুর রোধ P = 10 Ω, Q = 20 Ω, R = 6 Ω। ব্রিজ সাম্যে থাকলে চতুর্থ রোধ S কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"33.33 Ω"},{"key":"b","text":"3 Ω"},{"key":"c","text":"12 Ω"},{"key":"d","text":"24 Ω"}]$j$::jsonb, 'engine:HP2.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি হুইটস্টোন ব্রিজের তিন বাহুর রোধ P = 10 Ω, Q = 20 Ω, R = 6 Ω। ব্রিজ সাম্যে থাকলে চতুর্থ রোধ S কত Ω?$j$ and x.source_note = 'engine:HP2.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সাম্যে P/Q = R/S → S = QR/P।
= 20×6/10 = 12 Ω।

অন্যগুলো কেন নয়:
- **ক:** অনুপাত মিলাও।
- **খ:** P/Q = R/S।
- **ঘ:** অনুপাতের সূত্র।

> সাম্যে গ্যালভানোমিটারে প্রবাহ শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হুইটস্টোন ব্রিজের তিন বাহুর রোধ P = 4 Ω, Q = 8 Ω, R = 12 Ω। ব্রিজ সাম্যে থাকলে চতুর্থ রোধ S কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0 Ω"},{"key":"b","text":"6 Ω"},{"key":"c","text":"24 Ω"},{"key":"d","text":"2.67 Ω"}]$j$::jsonb, 'engine:HP2.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি হুইটস্টোন ব্রিজের তিন বাহুর রোধ P = 4 Ω, Q = 8 Ω, R = 12 Ω। ব্রিজ সাম্যে থাকলে চতুর্থ রোধ S কত Ω?$j$ and x.source_note = 'engine:HP2.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সাম্যে P/Q = R/S → S = QR/P।
= 8×12/4 = 24 Ω।

অন্যগুলো কেন নয়:
- **ক:** অনুপাতের সূত্র।
- **খ:** P/Q = R/S।
- **ঘ:** অনুপাত মিলাও।

> সাম্যে গ্যালভানোমিটারে প্রবাহ শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হুইটস্টোন ব্রিজের তিন বাহুর রোধ P = 5 Ω, Q = 8 Ω, R = 3 Ω। ব্রিজ সাম্যে থাকলে চতুর্থ রোধ S কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.88 Ω"},{"key":"b","text":"13.33 Ω"},{"key":"c","text":"4.8 Ω"},{"key":"d","text":"10 Ω"}]$j$::jsonb, 'engine:HP2.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি হুইটস্টোন ব্রিজের তিন বাহুর রোধ P = 5 Ω, Q = 8 Ω, R = 3 Ω। ব্রিজ সাম্যে থাকলে চতুর্থ রোধ S কত Ω?$j$ and x.source_note = 'engine:HP2.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সাম্যে P/Q = R/S → S = QR/P।
= 8×3/5 = 4.8 Ω।

অন্যগুলো কেন নয়:
- **ক:** P/Q = R/S।
- **খ:** অনুপাত মিলাও।
- **ঘ:** অনুপাতের সূত্র।

> সাম্যে গ্যালভানোমিটারে প্রবাহ শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হুইটস্টোন ব্রিজের তিন বাহুর রোধ P = 10 Ω, Q = 8 Ω, R = 6 Ω। ব্রিজ সাম্যে থাকলে চতুর্থ রোধ S কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12 Ω"},{"key":"b","text":"13.33 Ω"},{"key":"c","text":"7.5 Ω"},{"key":"d","text":"4.8 Ω"}]$j$::jsonb, 'engine:HP2.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি হুইটস্টোন ব্রিজের তিন বাহুর রোধ P = 10 Ω, Q = 8 Ω, R = 6 Ω। ব্রিজ সাম্যে থাকলে চতুর্থ রোধ S কত Ω?$j$ and x.source_note = 'engine:HP2.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সাম্যে P/Q = R/S → S = QR/P।
= 8×6/10 = 4.8 Ω।

অন্যগুলো কেন নয়:
- **ক:** অনুপাতের সূত্র।
- **খ:** অনুপাত মিলাও।
- **গ:** P/Q = R/S।

> সাম্যে গ্যালভানোমিটারে প্রবাহ শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হুইটস্টোন ব্রিজের তিন বাহুর রোধ P = 10 Ω, Q = 20 Ω, R = 6 Ω। ব্রিজ সাম্যে থাকলে চতুর্থ রোধ S কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3 Ω"},{"key":"b","text":"12 Ω"},{"key":"c","text":"33.33 Ω"},{"key":"d","text":"24 Ω"}]$j$::jsonb, 'engine:HP2.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি হুইটস্টোন ব্রিজের তিন বাহুর রোধ P = 10 Ω, Q = 20 Ω, R = 6 Ω। ব্রিজ সাম্যে থাকলে চতুর্থ রোধ S কত Ω?$j$ and x.source_note = 'engine:HP2.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সাম্যে P/Q = R/S → S = QR/P।
= 20×6/10 = 12 Ω।

অন্যগুলো কেন নয়:
- **ক:** P/Q = R/S।
- **গ:** অনুপাত মিলাও।
- **ঘ:** অনুপাতের সূত্র।

> সাম্যে গ্যালভানোমিটারে প্রবাহ শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হুইটস্টোন ব্রিজের তিন বাহুর রোধ P = 4 Ω, Q = 20 Ω, R = 6 Ω। ব্রিজ সাম্যে থাকলে চতুর্থ রোধ S কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"30 Ω"},{"key":"b","text":"13.33 Ω"},{"key":"c","text":"1.2 Ω"},{"key":"d","text":"18 Ω"}]$j$::jsonb, 'engine:HP2.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি হুইটস্টোন ব্রিজের তিন বাহুর রোধ P = 4 Ω, Q = 20 Ω, R = 6 Ω। ব্রিজ সাম্যে থাকলে চতুর্থ রোধ S কত Ω?$j$ and x.source_note = 'engine:HP2.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সাম্যে P/Q = R/S → S = QR/P।
= 20×6/4 = 30 Ω।

অন্যগুলো কেন নয়:
- **খ:** অনুপাত মিলাও।
- **গ:** P/Q = R/S।
- **ঘ:** অনুপাতের সূত্র।

> সাম্যে গ্যালভানোমিটারে প্রবাহ শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হুইটস্টোন ব্রিজের তিন বাহুর রোধ P = 2 Ω, Q = 20 Ω, R = 12 Ω। ব্রিজ সাম্যে থাকলে চতুর্থ রোধ S কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3.33 Ω"},{"key":"b","text":"10 Ω"},{"key":"c","text":"120 Ω"},{"key":"d","text":"1.2 Ω"}]$j$::jsonb, 'engine:HP2.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি হুইটস্টোন ব্রিজের তিন বাহুর রোধ P = 2 Ω, Q = 20 Ω, R = 12 Ω। ব্রিজ সাম্যে থাকলে চতুর্থ রোধ S কত Ω?$j$ and x.source_note = 'engine:HP2.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সাম্যে P/Q = R/S → S = QR/P।
= 20×12/2 = 120 Ω।

অন্যগুলো কেন নয়:
- **ক:** অনুপাত মিলাও।
- **খ:** অনুপাতের সূত্র।
- **ঘ:** P/Q = R/S।

> সাম্যে গ্যালভানোমিটারে প্রবাহ শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হুইটস্টোন ব্রিজের তিন বাহুর রোধ P = 10 Ω, Q = 10 Ω, R = 6 Ω। ব্রিজ সাম্যে থাকলে চতুর্থ রোধ S কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12 Ω"},{"key":"b","text":"14 Ω"},{"key":"c","text":"6 Ω"},{"key":"d","text":"16.67 Ω"}]$j$::jsonb, 'engine:HP2.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি হুইটস্টোন ব্রিজের তিন বাহুর রোধ P = 10 Ω, Q = 10 Ω, R = 6 Ω। ব্রিজ সাম্যে থাকলে চতুর্থ রোধ S কত Ω?$j$ and x.source_note = 'engine:HP2.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সাম্যে P/Q = R/S → S = QR/P।
= 10×6/10 = 6 Ω।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** অনুপাতের সূত্র।
- **ঘ:** অনুপাত মিলাও।

> সাম্যে গ্যালভানোমিটারে প্রবাহ শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হুইটস্টোন ব্রিজের তিন বাহুর রোধ P = 5 Ω, Q = 4 Ω, R = 6 Ω। ব্রিজ সাম্যে থাকলে চতুর্থ রোধ S কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7.5 Ω"},{"key":"b","text":"3.33 Ω"},{"key":"c","text":"3 Ω"},{"key":"d","text":"4.8 Ω"}]$j$::jsonb, 'engine:HP2.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি হুইটস্টোন ব্রিজের তিন বাহুর রোধ P = 5 Ω, Q = 4 Ω, R = 6 Ω। ব্রিজ সাম্যে থাকলে চতুর্থ রোধ S কত Ω?$j$ and x.source_note = 'engine:HP2.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সাম্যে P/Q = R/S → S = QR/P।
= 4×6/5 = 4.8 Ω।

অন্যগুলো কেন নয়:
- **ক:** P/Q = R/S।
- **খ:** অনুপাত মিলাও।
- **গ:** অনুপাতের সূত্র।

> সাম্যে গ্যালভানোমিটারে প্রবাহ শূন্য।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.3.5.t002', pg_temp.tid('phy2', 3, 5), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.3.5.t002","topic":5,"level":2,"vars":{"l":{"set":[40,50,60,75]},"R":{"set":[2,4,6]}},"variants":[{"stems":["একটি মিটার ব্রিজে অজানা রোধ X বাম ফাঁকে এবং {R} Ω জানা রোধ ডান ফাঁকে। বাম প্রান্ত থেকে {l} cm এ নিস্পন্দ বিন্দু পাওয়া গেল। X কত Ω?"],"answer":"R*l/(100-l)","format":"r2","positive":true,"distractors":[{"expr":"R*(100-l)/l","why":"X/R = l/(100 − l)।"},{"expr":"R*l/100","why":"অপর বাহু 100 − l।"},{"expr":"R","why":"অনুপাত লাগবে।"}],"solution":["X/R = l/(100 − l) = {l}/{=100-l}।","X ≈ {=R*l/(100-l)|r2} Ω।"],"unit":"Ω"}],"concept":["মিটার ব্রিজ হুইটস্টোন ব্রিজের নীতিতে কাজ করে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মিটার ব্রিজে অজানা রোধ X বাম ফাঁকে এবং 6 Ω জানা রোধ ডান ফাঁকে। বাম প্রান্ত থেকে 50 cm এ নিস্পন্দ বিন্দু পাওয়া গেল। X কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12 Ω"},{"key":"b","text":"3 Ω"},{"key":"c","text":"6 Ω"},{"key":"d","text":"6.01 Ω"}]$j$::jsonb, 'engine:HP2.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি মিটার ব্রিজে অজানা রোধ X বাম ফাঁকে এবং 6 Ω জানা রোধ ডান ফাঁকে। বাম প্রান্ত থেকে 50 cm এ নিস্পন্দ বিন্দু পাওয়া গেল। X কত Ω?$j$ and x.source_note = 'engine:HP2.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$X/R = l/(100 − l) = 50/50।
X ≈ 6 Ω।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** অপর বাহু 100 − l।
- **ঘ:** A common slip value — recheck each step.

> মিটার ব্রিজ হুইটস্টোন ব্রিজের নীতিতে কাজ করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মিটার ব্রিজে অজানা রোধ X বাম ফাঁকে এবং 2 Ω জানা রোধ ডান ফাঁকে। বাম প্রান্ত থেকে 50 cm এ নিস্পন্দ বিন্দু পাওয়া গেল। X কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 Ω"},{"key":"b","text":"2.01 Ω"},{"key":"c","text":"4 Ω"},{"key":"d","text":"2 Ω"}]$j$::jsonb, 'engine:HP2.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি মিটার ব্রিজে অজানা রোধ X বাম ফাঁকে এবং 2 Ω জানা রোধ ডান ফাঁকে। বাম প্রান্ত থেকে 50 cm এ নিস্পন্দ বিন্দু পাওয়া গেল। X কত Ω?$j$ and x.source_note = 'engine:HP2.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$X/R = l/(100 − l) = 50/50।
X ≈ 2 Ω।

অন্যগুলো কেন নয়:
- **ক:** অপর বাহু 100 − l।
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> মিটার ব্রিজ হুইটস্টোন ব্রিজের নীতিতে কাজ করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মিটার ব্রিজে অজানা রোধ X বাম ফাঁকে এবং 4 Ω জানা রোধ ডান ফাঁকে। বাম প্রান্ত থেকে 60 cm এ নিস্পন্দ বিন্দু পাওয়া গেল। X কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.67 Ω"},{"key":"b","text":"4 Ω"},{"key":"c","text":"2.4 Ω"},{"key":"d","text":"6 Ω"}]$j$::jsonb, 'engine:HP2.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি মিটার ব্রিজে অজানা রোধ X বাম ফাঁকে এবং 4 Ω জানা রোধ ডান ফাঁকে। বাম প্রান্ত থেকে 60 cm এ নিস্পন্দ বিন্দু পাওয়া গেল। X কত Ω?$j$ and x.source_note = 'engine:HP2.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$X/R = l/(100 − l) = 60/40।
X ≈ 6 Ω।

অন্যগুলো কেন নয়:
- **ক:** X/R = l/(100 − l)।
- **খ:** অনুপাত লাগবে।
- **গ:** অপর বাহু 100 − l।

> মিটার ব্রিজ হুইটস্টোন ব্রিজের নীতিতে কাজ করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মিটার ব্রিজে অজানা রোধ X বাম ফাঁকে এবং 4 Ω জানা রোধ ডান ফাঁকে। বাম প্রান্ত থেকে 75 cm এ নিস্পন্দ বিন্দু পাওয়া গেল। X কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3 Ω"},{"key":"b","text":"4 Ω"},{"key":"c","text":"12 Ω"},{"key":"d","text":"1.33 Ω"}]$j$::jsonb, 'engine:HP2.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি মিটার ব্রিজে অজানা রোধ X বাম ফাঁকে এবং 4 Ω জানা রোধ ডান ফাঁকে। বাম প্রান্ত থেকে 75 cm এ নিস্পন্দ বিন্দু পাওয়া গেল। X কত Ω?$j$ and x.source_note = 'engine:HP2.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$X/R = l/(100 − l) = 75/25।
X ≈ 12 Ω।

অন্যগুলো কেন নয়:
- **ক:** অপর বাহু 100 − l।
- **খ:** অনুপাত লাগবে।
- **ঘ:** X/R = l/(100 − l)।

> মিটার ব্রিজ হুইটস্টোন ব্রিজের নীতিতে কাজ করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মিটার ব্রিজে অজানা রোধ X বাম ফাঁকে এবং 2 Ω জানা রোধ ডান ফাঁকে। বাম প্রান্ত থেকে 40 cm এ নিস্পন্দ বিন্দু পাওয়া গেল। X কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3 Ω"},{"key":"b","text":"1.33 Ω"},{"key":"c","text":"2 Ω"},{"key":"d","text":"0.8 Ω"}]$j$::jsonb, 'engine:HP2.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি মিটার ব্রিজে অজানা রোধ X বাম ফাঁকে এবং 2 Ω জানা রোধ ডান ফাঁকে। বাম প্রান্ত থেকে 40 cm এ নিস্পন্দ বিন্দু পাওয়া গেল। X কত Ω?$j$ and x.source_note = 'engine:HP2.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$X/R = l/(100 − l) = 40/60।
X ≈ 1.33 Ω।

অন্যগুলো কেন নয়:
- **ক:** X/R = l/(100 − l)।
- **গ:** অনুপাত লাগবে।
- **ঘ:** অপর বাহু 100 − l।

> মিটার ব্রিজ হুইটস্টোন ব্রিজের নীতিতে কাজ করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মিটার ব্রিজে অজানা রোধ X বাম ফাঁকে এবং 2 Ω জানা রোধ ডান ফাঁকে। বাম প্রান্ত থেকে 75 cm এ নিস্পন্দ বিন্দু পাওয়া গেল। X কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.5 Ω"},{"key":"b","text":"6 Ω"},{"key":"c","text":"0.67 Ω"},{"key":"d","text":"2 Ω"}]$j$::jsonb, 'engine:HP2.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি মিটার ব্রিজে অজানা রোধ X বাম ফাঁকে এবং 2 Ω জানা রোধ ডান ফাঁকে। বাম প্রান্ত থেকে 75 cm এ নিস্পন্দ বিন্দু পাওয়া গেল। X কত Ω?$j$ and x.source_note = 'engine:HP2.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$X/R = l/(100 − l) = 75/25।
X ≈ 6 Ω।

অন্যগুলো কেন নয়:
- **ক:** অপর বাহু 100 − l।
- **গ:** X/R = l/(100 − l)।
- **ঘ:** অনুপাত লাগবে।

> মিটার ব্রিজ হুইটস্টোন ব্রিজের নীতিতে কাজ করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মিটার ব্রিজে অজানা রোধ X বাম ফাঁকে এবং 2 Ω জানা রোধ ডান ফাঁকে। বাম প্রান্ত থেকে 75 cm এ নিস্পন্দ বিন্দু পাওয়া গেল। X কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.67 Ω"},{"key":"b","text":"6 Ω"},{"key":"c","text":"1.5 Ω"},{"key":"d","text":"2 Ω"}]$j$::jsonb, 'engine:HP2.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি মিটার ব্রিজে অজানা রোধ X বাম ফাঁকে এবং 2 Ω জানা রোধ ডান ফাঁকে। বাম প্রান্ত থেকে 75 cm এ নিস্পন্দ বিন্দু পাওয়া গেল। X কত Ω?$j$ and x.source_note = 'engine:HP2.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$X/R = l/(100 − l) = 75/25।
X ≈ 6 Ω।

অন্যগুলো কেন নয়:
- **ক:** X/R = l/(100 − l)।
- **গ:** অপর বাহু 100 − l।
- **ঘ:** অনুপাত লাগবে।

> মিটার ব্রিজ হুইটস্টোন ব্রিজের নীতিতে কাজ করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মিটার ব্রিজে অজানা রোধ X বাম ফাঁকে এবং 4 Ω জানা রোধ ডান ফাঁকে। বাম প্রান্ত থেকে 60 cm এ নিস্পন্দ বিন্দু পাওয়া গেল। X কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.4 Ω"},{"key":"b","text":"4 Ω"},{"key":"c","text":"6 Ω"},{"key":"d","text":"2.67 Ω"}]$j$::jsonb, 'engine:HP2.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি মিটার ব্রিজে অজানা রোধ X বাম ফাঁকে এবং 4 Ω জানা রোধ ডান ফাঁকে। বাম প্রান্ত থেকে 60 cm এ নিস্পন্দ বিন্দু পাওয়া গেল। X কত Ω?$j$ and x.source_note = 'engine:HP2.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$X/R = l/(100 − l) = 60/40।
X ≈ 6 Ω।

অন্যগুলো কেন নয়:
- **ক:** অপর বাহু 100 − l।
- **খ:** অনুপাত লাগবে।
- **ঘ:** X/R = l/(100 − l)।

> মিটার ব্রিজ হুইটস্টোন ব্রিজের নীতিতে কাজ করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মিটার ব্রিজে অজানা রোধ X বাম ফাঁকে এবং 4 Ω জানা রোধ ডান ফাঁকে। বাম প্রান্ত থেকে 40 cm এ নিস্পন্দ বিন্দু পাওয়া গেল। X কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.6 Ω"},{"key":"b","text":"6 Ω"},{"key":"c","text":"4 Ω"},{"key":"d","text":"2.67 Ω"}]$j$::jsonb, 'engine:HP2.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি মিটার ব্রিজে অজানা রোধ X বাম ফাঁকে এবং 4 Ω জানা রোধ ডান ফাঁকে। বাম প্রান্ত থেকে 40 cm এ নিস্পন্দ বিন্দু পাওয়া গেল। X কত Ω?$j$ and x.source_note = 'engine:HP2.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$X/R = l/(100 − l) = 40/60।
X ≈ 2.67 Ω।

অন্যগুলো কেন নয়:
- **ক:** অপর বাহু 100 − l।
- **খ:** X/R = l/(100 − l)।
- **গ:** অনুপাত লাগবে।

> মিটার ব্রিজ হুইটস্টোন ব্রিজের নীতিতে কাজ করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মিটার ব্রিজে অজানা রোধ X বাম ফাঁকে এবং 4 Ω জানা রোধ ডান ফাঁকে। বাম প্রান্ত থেকে 50 cm এ নিস্পন্দ বিন্দু পাওয়া গেল। X কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 Ω"},{"key":"b","text":"2 Ω"},{"key":"c","text":"4.01 Ω"},{"key":"d","text":"8 Ω"}]$j$::jsonb, 'engine:HP2.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি মিটার ব্রিজে অজানা রোধ X বাম ফাঁকে এবং 4 Ω জানা রোধ ডান ফাঁকে। বাম প্রান্ত থেকে 50 cm এ নিস্পন্দ বিন্দু পাওয়া গেল। X কত Ω?$j$ and x.source_note = 'engine:HP2.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$X/R = l/(100 − l) = 50/50।
X ≈ 4 Ω।

অন্যগুলো কেন নয়:
- **খ:** অপর বাহু 100 − l।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> মিটার ব্রিজ হুইটস্টোন ব্রিজের নীতিতে কাজ করে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.3.4.t001', pg_temp.tid('phy2', 3, 4), 'template', 3, 'board', 'bn', $j${"kind":"template","id":"HP2.3.4.t001","topic":4,"level":3,"vars":{"E1":{"set":[6,12]},"E2":{"set":[2,4]},"R":{"set":[2,4]}},"variants":[{"stems":["E₁ = {E1} V ও E₂ = {E2} V এর দুটি কোষ (অভ্যন্তরীণ রোধ নগণ্য) বিপরীতমুখী করে শ্রেণিতে {R} Ω রোধের সাথে যুক্ত। প্রবাহ কত A?"],"answer":"(E1-E2)/R","format":"r2","positive":true,"distractors":[{"expr":"(E1+E2)/R","why":"বিপরীতমুখী — বিয়োগ হবে।"},{"expr":"E1/R","why":"দুটি কোষই হিসাব করো।"},{"expr":"(E1-E2)*R","why":"I = ΣE/R।"}],"solution":["কির্শফের লুপ সূত্র: E₁ − E₂ = IR।","I = ({E1} − {E2})/{R} = {=(E1-E2)/R|r2} A।"],"unit":"A"}],"concept":["লুপে তড়িচ্চালক শক্তির বীজগাণিতিক যোগফল = বিভব পতনের যোগফল।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$E₁ = 6 V ও E₂ = 2 V এর দুটি কোষ (অভ্যন্তরীণ রোধ নগণ্য) বিপরীতমুখী করে শ্রেণিতে 2 Ω রোধের সাথে যুক্ত। প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"4 A"},{"key":"b","text":"3 A"},{"key":"c","text":"2 A"},{"key":"d","text":"8 A"}]$j$::jsonb, 'engine:HP2.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 4) and not exists (select 1 from questions x where x.body = $j$E₁ = 6 V ও E₂ = 2 V এর দুটি কোষ (অভ্যন্তরীণ রোধ নগণ্য) বিপরীতমুখী করে শ্রেণিতে 2 Ω রোধের সাথে যুক্ত। প্রবাহ কত A?$j$ and x.source_note = 'engine:HP2.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$কির্শফের লুপ সূত্র: E₁ − E₂ = IR।
I = (6 − 2)/2 = 2 A।

অন্যগুলো কেন নয়:
- **ক:** বিপরীতমুখী — বিয়োগ হবে।
- **খ:** দুটি কোষই হিসাব করো।
- **ঘ:** I = ΣE/R।

> লুপে তড়িচ্চালক শক্তির বীজগাণিতিক যোগফল = বিভব পতনের যোগফল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$E₁ = 6 V ও E₂ = 2 V এর দুটি কোষ (অভ্যন্তরীণ রোধ নগণ্য) বিপরীতমুখী করে শ্রেণিতে 2 Ω রোধের সাথে যুক্ত। প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"8 A"},{"key":"b","text":"4 A"},{"key":"c","text":"3 A"},{"key":"d","text":"2 A"}]$j$::jsonb, 'engine:HP2.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 4) and not exists (select 1 from questions x where x.body = $j$E₁ = 6 V ও E₂ = 2 V এর দুটি কোষ (অভ্যন্তরীণ রোধ নগণ্য) বিপরীতমুখী করে শ্রেণিতে 2 Ω রোধের সাথে যুক্ত। প্রবাহ কত A?$j$ and x.source_note = 'engine:HP2.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$কির্শফের লুপ সূত্র: E₁ − E₂ = IR।
I = (6 − 2)/2 = 2 A।

অন্যগুলো কেন নয়:
- **ক:** I = ΣE/R।
- **খ:** বিপরীতমুখী — বিয়োগ হবে।
- **গ:** দুটি কোষই হিসাব করো।

> লুপে তড়িচ্চালক শক্তির বীজগাণিতিক যোগফল = বিভব পতনের যোগফল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$E₁ = 12 V ও E₂ = 2 V এর দুটি কোষ (অভ্যন্তরীণ রোধ নগণ্য) বিপরীতমুখী করে শ্রেণিতে 2 Ω রোধের সাথে যুক্ত। প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"6 A"},{"key":"b","text":"7 A"},{"key":"c","text":"20 A"},{"key":"d","text":"5 A"}]$j$::jsonb, 'engine:HP2.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 4) and not exists (select 1 from questions x where x.body = $j$E₁ = 12 V ও E₂ = 2 V এর দুটি কোষ (অভ্যন্তরীণ রোধ নগণ্য) বিপরীতমুখী করে শ্রেণিতে 2 Ω রোধের সাথে যুক্ত। প্রবাহ কত A?$j$ and x.source_note = 'engine:HP2.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$কির্শফের লুপ সূত্র: E₁ − E₂ = IR।
I = (12 − 2)/2 = 5 A।

অন্যগুলো কেন নয়:
- **ক:** দুটি কোষই হিসাব করো।
- **খ:** বিপরীতমুখী — বিয়োগ হবে।
- **গ:** I = ΣE/R।

> লুপে তড়িচ্চালক শক্তির বীজগাণিতিক যোগফল = বিভব পতনের যোগফল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$E₁ = 6 V ও E₂ = 2 V এর দুটি কোষ (অভ্যন্তরীণ রোধ নগণ্য) বিপরীতমুখী করে শ্রেণিতে 4 Ω রোধের সাথে যুক্ত। প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"1.5 A"},{"key":"b","text":"16 A"},{"key":"c","text":"1 A"},{"key":"d","text":"2 A"}]$j$::jsonb, 'engine:HP2.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 4) and not exists (select 1 from questions x where x.body = $j$E₁ = 6 V ও E₂ = 2 V এর দুটি কোষ (অভ্যন্তরীণ রোধ নগণ্য) বিপরীতমুখী করে শ্রেণিতে 4 Ω রোধের সাথে যুক্ত। প্রবাহ কত A?$j$ and x.source_note = 'engine:HP2.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$কির্শফের লুপ সূত্র: E₁ − E₂ = IR।
I = (6 − 2)/4 = 1 A।

অন্যগুলো কেন নয়:
- **ক:** দুটি কোষই হিসাব করো।
- **খ:** I = ΣE/R।
- **ঘ:** বিপরীতমুখী — বিয়োগ হবে।

> লুপে তড়িচ্চালক শক্তির বীজগাণিতিক যোগফল = বিভব পতনের যোগফল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$E₁ = 6 V ও E₂ = 2 V এর দুটি কোষ (অভ্যন্তরীণ রোধ নগণ্য) বিপরীতমুখী করে শ্রেণিতে 4 Ω রোধের সাথে যুক্ত। প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"1 A"},{"key":"b","text":"16 A"},{"key":"c","text":"2 A"},{"key":"d","text":"1.5 A"}]$j$::jsonb, 'engine:HP2.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 4) and not exists (select 1 from questions x where x.body = $j$E₁ = 6 V ও E₂ = 2 V এর দুটি কোষ (অভ্যন্তরীণ রোধ নগণ্য) বিপরীতমুখী করে শ্রেণিতে 4 Ω রোধের সাথে যুক্ত। প্রবাহ কত A?$j$ and x.source_note = 'engine:HP2.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$কির্শফের লুপ সূত্র: E₁ − E₂ = IR।
I = (6 − 2)/4 = 1 A।

অন্যগুলো কেন নয়:
- **খ:** I = ΣE/R।
- **গ:** বিপরীতমুখী — বিয়োগ হবে।
- **ঘ:** দুটি কোষই হিসাব করো।

> লুপে তড়িচ্চালক শক্তির বীজগাণিতিক যোগফল = বিভব পতনের যোগফল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$E₁ = 12 V ও E₂ = 2 V এর দুটি কোষ (অভ্যন্তরীণ রোধ নগণ্য) বিপরীতমুখী করে শ্রেণিতে 2 Ω রোধের সাথে যুক্ত। প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"5 A"},{"key":"b","text":"20 A"},{"key":"c","text":"7 A"},{"key":"d","text":"6 A"}]$j$::jsonb, 'engine:HP2.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 4) and not exists (select 1 from questions x where x.body = $j$E₁ = 12 V ও E₂ = 2 V এর দুটি কোষ (অভ্যন্তরীণ রোধ নগণ্য) বিপরীতমুখী করে শ্রেণিতে 2 Ω রোধের সাথে যুক্ত। প্রবাহ কত A?$j$ and x.source_note = 'engine:HP2.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$কির্শফের লুপ সূত্র: E₁ − E₂ = IR।
I = (12 − 2)/2 = 5 A।

অন্যগুলো কেন নয়:
- **খ:** I = ΣE/R।
- **গ:** বিপরীতমুখী — বিয়োগ হবে।
- **ঘ:** দুটি কোষই হিসাব করো।

> লুপে তড়িচ্চালক শক্তির বীজগাণিতিক যোগফল = বিভব পতনের যোগফল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$E₁ = 6 V ও E₂ = 4 V এর দুটি কোষ (অভ্যন্তরীণ রোধ নগণ্য) বিপরীতমুখী করে শ্রেণিতে 4 Ω রোধের সাথে যুক্ত। প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"8 A"},{"key":"b","text":"2.5 A"},{"key":"c","text":"1.5 A"},{"key":"d","text":"0.5 A"}]$j$::jsonb, 'engine:HP2.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 4) and not exists (select 1 from questions x where x.body = $j$E₁ = 6 V ও E₂ = 4 V এর দুটি কোষ (অভ্যন্তরীণ রোধ নগণ্য) বিপরীতমুখী করে শ্রেণিতে 4 Ω রোধের সাথে যুক্ত। প্রবাহ কত A?$j$ and x.source_note = 'engine:HP2.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$কির্শফের লুপ সূত্র: E₁ − E₂ = IR।
I = (6 − 4)/4 = 0.5 A।

অন্যগুলো কেন নয়:
- **ক:** I = ΣE/R।
- **খ:** বিপরীতমুখী — বিয়োগ হবে।
- **গ:** দুটি কোষই হিসাব করো।

> লুপে তড়িচ্চালক শক্তির বীজগাণিতিক যোগফল = বিভব পতনের যোগফল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$E₁ = 6 V ও E₂ = 2 V এর দুটি কোষ (অভ্যন্তরীণ রোধ নগণ্য) বিপরীতমুখী করে শ্রেণিতে 4 Ω রোধের সাথে যুক্ত। প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"2 A"},{"key":"b","text":"16 A"},{"key":"c","text":"1.5 A"},{"key":"d","text":"1 A"}]$j$::jsonb, 'engine:HP2.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 4) and not exists (select 1 from questions x where x.body = $j$E₁ = 6 V ও E₂ = 2 V এর দুটি কোষ (অভ্যন্তরীণ রোধ নগণ্য) বিপরীতমুখী করে শ্রেণিতে 4 Ω রোধের সাথে যুক্ত। প্রবাহ কত A?$j$ and x.source_note = 'engine:HP2.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$কির্শফের লুপ সূত্র: E₁ − E₂ = IR।
I = (6 − 2)/4 = 1 A।

অন্যগুলো কেন নয়:
- **ক:** বিপরীতমুখী — বিয়োগ হবে।
- **খ:** I = ΣE/R।
- **গ:** দুটি কোষই হিসাব করো।

> লুপে তড়িচ্চালক শক্তির বীজগাণিতিক যোগফল = বিভব পতনের যোগফল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$E₁ = 12 V ও E₂ = 2 V এর দুটি কোষ (অভ্যন্তরীণ রোধ নগণ্য) বিপরীতমুখী করে শ্রেণিতে 4 Ω রোধের সাথে যুক্ত। প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"3.5 A"},{"key":"b","text":"40 A"},{"key":"c","text":"3 A"},{"key":"d","text":"2.5 A"}]$j$::jsonb, 'engine:HP2.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 4) and not exists (select 1 from questions x where x.body = $j$E₁ = 12 V ও E₂ = 2 V এর দুটি কোষ (অভ্যন্তরীণ রোধ নগণ্য) বিপরীতমুখী করে শ্রেণিতে 4 Ω রোধের সাথে যুক্ত। প্রবাহ কত A?$j$ and x.source_note = 'engine:HP2.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$কির্শফের লুপ সূত্র: E₁ − E₂ = IR।
I = (12 − 2)/4 = 2.5 A।

অন্যগুলো কেন নয়:
- **ক:** বিপরীতমুখী — বিয়োগ হবে।
- **খ:** I = ΣE/R।
- **গ:** দুটি কোষই হিসাব করো।

> লুপে তড়িচ্চালক শক্তির বীজগাণিতিক যোগফল = বিভব পতনের যোগফল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$E₁ = 6 V ও E₂ = 4 V এর দুটি কোষ (অভ্যন্তরীণ রোধ নগণ্য) বিপরীতমুখী করে শ্রেণিতে 2 Ω রোধের সাথে যুক্ত। প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"1 A"},{"key":"b","text":"5 A"},{"key":"c","text":"4 A"},{"key":"d","text":"3 A"}]$j$::jsonb, 'engine:HP2.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 4) and not exists (select 1 from questions x where x.body = $j$E₁ = 6 V ও E₂ = 4 V এর দুটি কোষ (অভ্যন্তরীণ রোধ নগণ্য) বিপরীতমুখী করে শ্রেণিতে 2 Ω রোধের সাথে যুক্ত। প্রবাহ কত A?$j$ and x.source_note = 'engine:HP2.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$কির্শফের লুপ সূত্র: E₁ − E₂ = IR।
I = (6 − 4)/2 = 1 A।

অন্যগুলো কেন নয়:
- **খ:** বিপরীতমুখী — বিয়োগ হবে।
- **গ:** I = ΣE/R।
- **ঘ:** দুটি কোষই হিসাব করো।

> লুপে তড়িচ্চালক শক্তির বীজগাণিতিক যোগফল = বিভব পতনের যোগফল।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.3.4.p001', pg_temp.tid('phy2', 3, 4), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HP2.3.4.p001","topic":4,"level":2,"stems":{"pick_true":["কির্শফের সূত্র সম্পর্কে কোনটি সঠিক?"],"pick_false":["কির্শফের সূত্র সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"প্রথম সূত্র (জংশন) আধানের সংরক্ষণশীলতা থেকে আসে।","why":"ΣI = 0।"},{"text":"দ্বিতীয় সূত্র (লুপ) শক্তির সংরক্ষণশীলতা থেকে আসে।","why":"ΣE = ΣIR।"},{"text":"কোনো সংযোগ বিন্দুতে আগত ও নির্গত প্রবাহের যোগফল সমান।","why":"জংশন সূত্র।"},{"text":"বদ্ধ লুপে বিভব পার্থক্যের বীজগাণিতিক যোগফল শূন্য।","why":"লুপ সূত্র।"}],"false":[{"text":"প্রথম সূত্র শক্তির সংরক্ষণ থেকে আসে।","why":"আধানের সংরক্ষণ।"},{"text":"লুপ সূত্র শুধু শ্রেণি বর্তনীতে প্রযোজ্য।","why":"যেকোনো বদ্ধ লুপে।"},{"text":"সংযোগ বিন্দুতে প্রবাহ জমা হতে পারে।","why":"জমা হয় না।"},{"text":"দ্বিতীয় সূত্র আধানের সংরক্ষণ থেকে আসে।","why":"শক্তির সংরক্ষণ।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কির্শফের সূত্র সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সংযোগ বিন্দুতে প্রবাহ জমা হতে পারে।"},{"key":"b","text":"দ্বিতীয় সূত্র (লুপ) শক্তির সংরক্ষণশীলতা থেকে আসে।"},{"key":"c","text":"বদ্ধ লুপে বিভব পার্থক্যের বীজগাণিতিক যোগফল শূন্য।"},{"key":"d","text":"কোনো সংযোগ বিন্দুতে আগত ও নির্গত প্রবাহের যোগফল সমান।"}]$j$::jsonb, 'engine:HP2.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 4) and not exists (select 1 from questions x where x.body = $j$কির্শফের সূত্র সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: জমা হয় না।

অন্যগুলো কেন নয়:
- **খ:** True: ΣE = ΣIR।
- **গ:** True: লুপ সূত্র।
- **ঘ:** True: জংশন সূত্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কির্শফের সূত্র সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"প্রথম সূত্র শক্তির সংরক্ষণ থেকে আসে।"},{"key":"b","text":"দ্বিতীয় সূত্র (লুপ) শক্তির সংরক্ষণশীলতা থেকে আসে।"},{"key":"c","text":"কোনো সংযোগ বিন্দুতে আগত ও নির্গত প্রবাহের যোগফল সমান।"},{"key":"d","text":"প্রথম সূত্র (জংশন) আধানের সংরক্ষণশীলতা থেকে আসে।"}]$j$::jsonb, 'engine:HP2.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 4) and not exists (select 1 from questions x where x.body = $j$কির্শফের সূত্র সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: আধানের সংরক্ষণ।

অন্যগুলো কেন নয়:
- **খ:** True: ΣE = ΣIR।
- **গ:** True: জংশন সূত্র।
- **ঘ:** True: ΣI = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কির্শফের সূত্র সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সংযোগ বিন্দুতে প্রবাহ জমা হতে পারে।"},{"key":"b","text":"বদ্ধ লুপে বিভব পার্থক্যের বীজগাণিতিক যোগফল শূন্য।"},{"key":"c","text":"দ্বিতীয় সূত্র (লুপ) শক্তির সংরক্ষণশীলতা থেকে আসে।"},{"key":"d","text":"কোনো সংযোগ বিন্দুতে আগত ও নির্গত প্রবাহের যোগফল সমান।"}]$j$::jsonb, 'engine:HP2.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 4) and not exists (select 1 from questions x where x.body = $j$কির্শফের সূত্র সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: জমা হয় না।

অন্যগুলো কেন নয়:
- **খ:** True: লুপ সূত্র।
- **গ:** True: ΣE = ΣIR।
- **ঘ:** True: জংশন সূত্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কির্শফের সূত্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দ্বিতীয় সূত্র আধানের সংরক্ষণ থেকে আসে।"},{"key":"b","text":"প্রথম সূত্র শক্তির সংরক্ষণ থেকে আসে।"},{"key":"c","text":"দ্বিতীয় সূত্র (লুপ) শক্তির সংরক্ষণশীলতা থেকে আসে।"},{"key":"d","text":"লুপ সূত্র শুধু শ্রেণি বর্তনীতে প্রযোজ্য।"}]$j$::jsonb, 'engine:HP2.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 4) and not exists (select 1 from questions x where x.body = $j$কির্শফের সূত্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: ΣE = ΣIR।

অন্যগুলো কেন নয়:
- **ক:** False: শক্তির সংরক্ষণ।
- **খ:** False: আধানের সংরক্ষণ।
- **ঘ:** False: যেকোনো বদ্ধ লুপে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কির্শফের সূত্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"লুপ সূত্র শুধু শ্রেণি বর্তনীতে প্রযোজ্য।"},{"key":"b","text":"সংযোগ বিন্দুতে প্রবাহ জমা হতে পারে।"},{"key":"c","text":"প্রথম সূত্র শক্তির সংরক্ষণ থেকে আসে।"},{"key":"d","text":"কোনো সংযোগ বিন্দুতে আগত ও নির্গত প্রবাহের যোগফল সমান।"}]$j$::jsonb, 'engine:HP2.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 4) and not exists (select 1 from questions x where x.body = $j$কির্শফের সূত্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: জংশন সূত্র।

অন্যগুলো কেন নয়:
- **ক:** False: যেকোনো বদ্ধ লুপে।
- **খ:** False: জমা হয় না।
- **গ:** False: আধানের সংরক্ষণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কির্শফের সূত্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"লুপ সূত্র শুধু শ্রেণি বর্তনীতে প্রযোজ্য।"},{"key":"b","text":"প্রথম সূত্র শক্তির সংরক্ষণ থেকে আসে।"},{"key":"c","text":"সংযোগ বিন্দুতে প্রবাহ জমা হতে পারে।"},{"key":"d","text":"বদ্ধ লুপে বিভব পার্থক্যের বীজগাণিতিক যোগফল শূন্য।"}]$j$::jsonb, 'engine:HP2.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 4) and not exists (select 1 from questions x where x.body = $j$কির্শফের সূত্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: লুপ সূত্র।

অন্যগুলো কেন নয়:
- **ক:** False: যেকোনো বদ্ধ লুপে।
- **খ:** False: আধানের সংরক্ষণ।
- **গ:** False: জমা হয় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কির্শফের সূত্র সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দ্বিতীয় সূত্র (লুপ) শক্তির সংরক্ষণশীলতা থেকে আসে।"},{"key":"b","text":"প্রথম সূত্র শক্তির সংরক্ষণ থেকে আসে।"},{"key":"c","text":"কোনো সংযোগ বিন্দুতে আগত ও নির্গত প্রবাহের যোগফল সমান।"},{"key":"d","text":"প্রথম সূত্র (জংশন) আধানের সংরক্ষণশীলতা থেকে আসে।"}]$j$::jsonb, 'engine:HP2.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 4) and not exists (select 1 from questions x where x.body = $j$কির্শফের সূত্র সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: আধানের সংরক্ষণ।

অন্যগুলো কেন নয়:
- **ক:** True: ΣE = ΣIR।
- **গ:** True: জংশন সূত্র।
- **ঘ:** True: ΣI = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কির্শফের সূত্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বদ্ধ লুপে বিভব পার্থক্যের বীজগাণিতিক যোগফল শূন্য।"},{"key":"b","text":"প্রথম সূত্র শক্তির সংরক্ষণ থেকে আসে।"},{"key":"c","text":"সংযোগ বিন্দুতে প্রবাহ জমা হতে পারে।"},{"key":"d","text":"দ্বিতীয় সূত্র আধানের সংরক্ষণ থেকে আসে।"}]$j$::jsonb, 'engine:HP2.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 4) and not exists (select 1 from questions x where x.body = $j$কির্শফের সূত্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: লুপ সূত্র।

অন্যগুলো কেন নয়:
- **খ:** False: আধানের সংরক্ষণ।
- **গ:** False: জমা হয় না।
- **ঘ:** False: শক্তির সংরক্ষণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কির্শফের সূত্র সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"প্রথম সূত্র (জংশন) আধানের সংরক্ষণশীলতা থেকে আসে।"},{"key":"b","text":"বদ্ধ লুপে বিভব পার্থক্যের বীজগাণিতিক যোগফল শূন্য।"},{"key":"c","text":"কোনো সংযোগ বিন্দুতে আগত ও নির্গত প্রবাহের যোগফল সমান।"},{"key":"d","text":"লুপ সূত্র শুধু শ্রেণি বর্তনীতে প্রযোজ্য।"}]$j$::jsonb, 'engine:HP2.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 4) and not exists (select 1 from questions x where x.body = $j$কির্শফের সূত্র সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: যেকোনো বদ্ধ লুপে।

অন্যগুলো কেন নয়:
- **ক:** True: ΣI = 0।
- **খ:** True: লুপ সূত্র।
- **গ:** True: জংশন সূত্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কির্শফের সূত্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সংযোগ বিন্দুতে প্রবাহ জমা হতে পারে।"},{"key":"b","text":"প্রথম সূত্র শক্তির সংরক্ষণ থেকে আসে।"},{"key":"c","text":"প্রথম সূত্র (জংশন) আধানের সংরক্ষণশীলতা থেকে আসে।"},{"key":"d","text":"লুপ সূত্র শুধু শ্রেণি বর্তনীতে প্রযোজ্য।"}]$j$::jsonb, 'engine:HP2.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 4) and not exists (select 1 from questions x where x.body = $j$কির্শফের সূত্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: ΣI = 0।

অন্যগুলো কেন নয়:
- **ক:** False: জমা হয় না।
- **খ:** False: আধানের সংরক্ষণ।
- **ঘ:** False: যেকোনো বদ্ধ লুপে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কির্শফের সূত্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দ্বিতীয় সূত্র আধানের সংরক্ষণ থেকে আসে।"},{"key":"b","text":"সংযোগ বিন্দুতে প্রবাহ জমা হতে পারে।"},{"key":"c","text":"প্রথম সূত্র শক্তির সংরক্ষণ থেকে আসে।"},{"key":"d","text":"কোনো সংযোগ বিন্দুতে আগত ও নির্গত প্রবাহের যোগফল সমান।"}]$j$::jsonb, 'engine:HP2.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 4) and not exists (select 1 from questions x where x.body = $j$কির্শফের সূত্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: জংশন সূত্র।

অন্যগুলো কেন নয়:
- **ক:** False: শক্তির সংরক্ষণ।
- **খ:** False: জমা হয় না।
- **গ:** False: আধানের সংরক্ষণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কির্শফের সূত্র সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দ্বিতীয় সূত্র (লুপ) শক্তির সংরক্ষণশীলতা থেকে আসে।"},{"key":"b","text":"কোনো সংযোগ বিন্দুতে আগত ও নির্গত প্রবাহের যোগফল সমান।"},{"key":"c","text":"প্রথম সূত্র (জংশন) আধানের সংরক্ষণশীলতা থেকে আসে।"},{"key":"d","text":"প্রথম সূত্র শক্তির সংরক্ষণ থেকে আসে।"}]$j$::jsonb, 'engine:HP2.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 4) and not exists (select 1 from questions x where x.body = $j$কির্শফের সূত্র সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: আধানের সংরক্ষণ।

অন্যগুলো কেন নয়:
- **ক:** True: ΣE = ΣIR।
- **খ:** True: জংশন সূত্র।
- **গ:** True: ΣI = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কির্শফের সূত্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সংযোগ বিন্দুতে প্রবাহ জমা হতে পারে।"},{"key":"b","text":"কোনো সংযোগ বিন্দুতে আগত ও নির্গত প্রবাহের যোগফল সমান।"},{"key":"c","text":"দ্বিতীয় সূত্র আধানের সংরক্ষণ থেকে আসে।"},{"key":"d","text":"প্রথম সূত্র শক্তির সংরক্ষণ থেকে আসে।"}]$j$::jsonb, 'engine:HP2.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 4) and not exists (select 1 from questions x where x.body = $j$কির্শফের সূত্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: জংশন সূত্র।

অন্যগুলো কেন নয়:
- **ক:** False: জমা হয় না।
- **গ:** False: শক্তির সংরক্ষণ।
- **ঘ:** False: আধানের সংরক্ষণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কির্শফের সূত্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দ্বিতীয় সূত্র আধানের সংরক্ষণ থেকে আসে।"},{"key":"b","text":"প্রথম সূত্র শক্তির সংরক্ষণ থেকে আসে।"},{"key":"c","text":"দ্বিতীয় সূত্র (লুপ) শক্তির সংরক্ষণশীলতা থেকে আসে।"},{"key":"d","text":"সংযোগ বিন্দুতে প্রবাহ জমা হতে পারে।"}]$j$::jsonb, 'engine:HP2.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 4) and not exists (select 1 from questions x where x.body = $j$কির্শফের সূত্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: ΣE = ΣIR।

অন্যগুলো কেন নয়:
- **ক:** False: শক্তির সংরক্ষণ।
- **খ:** False: আধানের সংরক্ষণ।
- **ঘ:** False: জমা হয় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কির্শফের সূত্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দ্বিতীয় সূত্র আধানের সংরক্ষণ থেকে আসে।"},{"key":"b","text":"দ্বিতীয় সূত্র (লুপ) শক্তির সংরক্ষণশীলতা থেকে আসে।"},{"key":"c","text":"প্রথম সূত্র শক্তির সংরক্ষণ থেকে আসে।"},{"key":"d","text":"লুপ সূত্র শুধু শ্রেণি বর্তনীতে প্রযোজ্য।"}]$j$::jsonb, 'engine:HP2.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 4) and not exists (select 1 from questions x where x.body = $j$কির্শফের সূত্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: ΣE = ΣIR।

অন্যগুলো কেন নয়:
- **ক:** False: শক্তির সংরক্ষণ।
- **গ:** False: আধানের সংরক্ষণ।
- **ঘ:** False: যেকোনো বদ্ধ লুপে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কির্শফের সূত্র সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বদ্ধ লুপে বিভব পার্থক্যের বীজগাণিতিক যোগফল শূন্য।"},{"key":"b","text":"প্রথম সূত্র (জংশন) আধানের সংরক্ষণশীলতা থেকে আসে।"},{"key":"c","text":"প্রথম সূত্র শক্তির সংরক্ষণ থেকে আসে।"},{"key":"d","text":"দ্বিতীয় সূত্র (লুপ) শক্তির সংরক্ষণশীলতা থেকে আসে।"}]$j$::jsonb, 'engine:HP2.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 4) and not exists (select 1 from questions x where x.body = $j$কির্শফের সূত্র সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: আধানের সংরক্ষণ।

অন্যগুলো কেন নয়:
- **ক:** True: লুপ সূত্র।
- **খ:** True: ΣI = 0।
- **ঘ:** True: ΣE = ΣIR।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কির্শফের সূত্র সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"কোনো সংযোগ বিন্দুতে আগত ও নির্গত প্রবাহের যোগফল সমান।"},{"key":"b","text":"বদ্ধ লুপে বিভব পার্থক্যের বীজগাণিতিক যোগফল শূন্য।"},{"key":"c","text":"দ্বিতীয় সূত্র আধানের সংরক্ষণ থেকে আসে।"},{"key":"d","text":"প্রথম সূত্র (জংশন) আধানের সংরক্ষণশীলতা থেকে আসে।"}]$j$::jsonb, 'engine:HP2.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 4) and not exists (select 1 from questions x where x.body = $j$কির্শফের সূত্র সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: শক্তির সংরক্ষণ।

অন্যগুলো কেন নয়:
- **ক:** True: জংশন সূত্র।
- **খ:** True: লুপ সূত্র।
- **ঘ:** True: ΣI = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কির্শফের সূত্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"লুপ সূত্র শুধু শ্রেণি বর্তনীতে প্রযোজ্য।"},{"key":"b","text":"প্রথম সূত্র শক্তির সংরক্ষণ থেকে আসে।"},{"key":"c","text":"দ্বিতীয় সূত্র আধানের সংরক্ষণ থেকে আসে।"},{"key":"d","text":"প্রথম সূত্র (জংশন) আধানের সংরক্ষণশীলতা থেকে আসে।"}]$j$::jsonb, 'engine:HP2.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 4) and not exists (select 1 from questions x where x.body = $j$কির্শফের সূত্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: ΣI = 0।

অন্যগুলো কেন নয়:
- **ক:** False: যেকোনো বদ্ধ লুপে।
- **খ:** False: আধানের সংরক্ষণ।
- **গ:** False: শক্তির সংরক্ষণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কির্শফের সূত্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"কোনো সংযোগ বিন্দুতে আগত ও নির্গত প্রবাহের যোগফল সমান।"},{"key":"b","text":"লুপ সূত্র শুধু শ্রেণি বর্তনীতে প্রযোজ্য।"},{"key":"c","text":"প্রথম সূত্র শক্তির সংরক্ষণ থেকে আসে।"},{"key":"d","text":"দ্বিতীয় সূত্র আধানের সংরক্ষণ থেকে আসে।"}]$j$::jsonb, 'engine:HP2.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 4) and not exists (select 1 from questions x where x.body = $j$কির্শফের সূত্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: জংশন সূত্র।

অন্যগুলো কেন নয়:
- **খ:** False: যেকোনো বদ্ধ লুপে।
- **গ:** False: আধানের সংরক্ষণ।
- **ঘ:** False: শক্তির সংরক্ষণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কির্শফের সূত্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দ্বিতীয় সূত্র (লুপ) শক্তির সংরক্ষণশীলতা থেকে আসে।"},{"key":"b","text":"সংযোগ বিন্দুতে প্রবাহ জমা হতে পারে।"},{"key":"c","text":"প্রথম সূত্র শক্তির সংরক্ষণ থেকে আসে।"},{"key":"d","text":"লুপ সূত্র শুধু শ্রেণি বর্তনীতে প্রযোজ্য।"}]$j$::jsonb, 'engine:HP2.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 4) and not exists (select 1 from questions x where x.body = $j$কির্শফের সূত্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: ΣE = ΣIR।

অন্যগুলো কেন নয়:
- **খ:** False: জমা হয় না।
- **গ:** False: আধানের সংরক্ষণ।
- **ঘ:** False: যেকোনো বদ্ধ লুপে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.3.1.q001', pg_temp.tid('phy2', 3, 1), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"HP2.3.1.q001","topic":1,"level":2,"stems":["তাপমাত্রা বাড়ালে ধাতব পরিবাহীর রোধ —"],"options":["বাড়ে","কমে","অপরিবর্তিত থাকে","শূন্য হয়"],"answer":0,"why_wrong":{"1":"এটা অর্ধপরিবাহীর ক্ষেত্রে।","2":"রোধের উষ্ণতা সহগ ধনাত্মক।","3":"অতিপরিবাহীর বিশেষ ক্ষেত্রে।"},"explanation":["তাপে আয়নের কম্পন বাড়ে, ইলেকট্রনের সংঘর্ষ বাড়ে → রোধ বাড়ে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তাপমাত্রা বাড়ালে ধাতব পরিবাহীর রোধ —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বাড়ে"},{"key":"b","text":"শূন্য হয়"},{"key":"c","text":"কমে"},{"key":"d","text":"অপরিবর্তিত থাকে"}]$j$::jsonb, 'engine:HP2.3.1.q001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 1) and not exists (select 1 from questions x where x.body = $j$তাপমাত্রা বাড়ালে ধাতব পরিবাহীর রোধ —$j$ and x.source_note = 'engine:HP2.3.1.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$তাপে আয়নের কম্পন বাড়ে, ইলেকট্রনের সংঘর্ষ বাড়ে → রোধ বাড়ে।

অন্যগুলো কেন নয়:
- **খ:** অতিপরিবাহীর বিশেষ ক্ষেত্রে।
- **গ:** এটা অর্ধপরিবাহীর ক্ষেত্রে।
- **ঘ:** রোধের উষ্ণতা সহগ ধনাত্মক।$j$ from q;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 3, 2); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি বর্তনীতে 12 V তড়িচ্চালক শক্তি ও 1 Ω অভ্যন্তরীণ রোধের একটি ব্যাটারির সাথে 3 Ω রোধ শ্রেণিতে এবং এর পরে 6 Ω ও 12 Ω রোধ পরস্পর সমান্তরালে যুক্ত।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি বর্তনীতে 12 V তড়িচ্চালক শক্তি ও 1 Ω অভ্যন্তরীণ রোধের একটি ব্যাটারির সাথে 3 Ω রোধ শ্রেণিতে এবং এর পরে 6 Ω ও 12 Ω রোধ পরস্পর সমান্তরালে যুক্ত।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 3, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$তড়িচ্চালক শক্তি কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$একক ধনাত্মক আধানকে কোষসহ সম্পূর্ণ বর্তনী একবার ঘুরিয়ে আনতে কোষ যে কাজ করে।$s$::text), null);
  tid := pg_temp.tid('phy2', 3, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$বাড়ির বৈদ্যুতিক যন্ত্রগুলো সমান্তরালে যুক্ত থাকে কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$প্রতিটি যন্ত্র একই 220 V পায় এবং একটি বন্ধ বা নষ্ট হলেও অন্যগুলো চলে।$s$::text), null);
  tid := pg_temp.tid('phy2', 3, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$বর্তনীর মূল প্রবাহ নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$সমান্তরাল অংশ = 6×12/18 = 4 Ω; মোট = 3 + 4 + 1 = 8 Ω; I = 12/8 = 1.5 A।$s$::text), null);
  tid := pg_temp.tid('phy2', 3, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$12 Ω রোধে কত ক্ষমতা ব্যয় হয় এবং 6 Ω রোধটি খুলে ফেললে 12 Ω এর ক্ষমতা বাড়বে না কমবে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$সমান্তরাল অংশে V = 1.5×4 = 6 V; P₁₂ = 36/12 = 3 W। 6 Ω খুললে মোট = 16 Ω, I = 0.75 A, V₁₂ = 9 V, P = 81/12 = 6.75 W — বাড়বে।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 3, 3); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি ব্যাটারির প্রান্তে 10 Ω রোধ যুক্ত করলে প্রবাহ 1 A এবং 4 Ω রোধ যুক্ত করলে প্রবাহ 2 A পাওয়া যায়।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি ব্যাটারির প্রান্তে 10 Ω রোধ যুক্ত করলে প্রবাহ 1 A এবং 4 Ω রোধ যুক্ত করলে প্রবাহ 2 A পাওয়া যায়।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 3, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$অভ্যন্তরীণ রোধ কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$কোষের ভেতরের তড়িৎ বিশ্লেষ্য ও তড়িৎদ্বার প্রবাহের পথে যে বাধা দেয়।$s$::text), null);
  tid := pg_temp.tid('phy2', 3, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$পুরোনো ব্যাটারিতে বাতি টিমটিমে জ্বলে কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ব্যবহারে অভ্যন্তরীণ রোধ বাড়ে; প্রবাহ লাগলে বেশি বিভব কোষের ভেতরে পড়ে যায়, প্রান্তীয় বিভব কমে।$s$::text), null);
  tid := pg_temp.tid('phy2', 3, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$ব্যাটারির তড়িচ্চালক শক্তি ও অভ্যন্তরীণ রোধ নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$E = 1(10 + r) = 2(4 + r) → 10 + r = 8 + 2r → r = 2 Ω, E = 12 V।$s$::text), null);
  tid := pg_temp.tid('phy2', 3, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$বাহ্যিক রোধ কত হলে ব্যাটারি সর্বোচ্চ ক্ষমতা দেবে এবং সেই ক্ষমতা কত — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$সর্বোচ্চ ক্ষমতা স্থানান্তর উপপাদ্য: R = r = 2 Ω; I = 12/4 = 3 A; P = I²R = 18 W।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 3, 5); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি মিটার ব্রিজের বাম ফাঁকে একটি অজানা রোধের তার X এবং ডান ফাঁকে 10 Ω রোধ রাখলে বাম প্রান্ত থেকে 40 cm দূরে নিস্পন্দ বিন্দু পাওয়া যায়। তারটির দৈর্ঘ্য 1.5 m এবং ব্যাস 0.4 mm।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি মিটার ব্রিজের বাম ফাঁকে একটি অজানা রোধের তার X এবং ডান ফাঁকে 10 Ω রোধ রাখলে বাম প্রান্ত থেকে 40 cm দূরে নিস্পন্দ বিন্দু পাওয়া যায়। তারটির দৈর্ঘ্য 1.5 m এবং ব্যাস 0.4 mm।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 3, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$হুইটস্টোন ব্রিজ নীতি লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$চারটি রোধ P, Q, R, S দিয়ে তৈরি ব্রিজে P/Q = R/S হলে গ্যালভানোমিটারে প্রবাহ শূন্য হয়।$s$::text), null);
  tid := pg_temp.tid('phy2', 3, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$মিটার ব্রিজে নিস্পন্দ বিন্দু তারের মাঝামাঝি পাওয়া ভালো কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$মাঝামাঝি হলে প্রান্তীয় ত্রুটির প্রভাব ও আপেক্ষিক পরিমাপ-ত্রুটি সবচেয়ে কম হয়।$s$::text), null);
  tid := pg_temp.tid('phy2', 3, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$অজানা রোধের মান নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$X = 10 × 40/60 = 6.67 Ω।$s$::text), null);
  tid := pg_temp.tid('phy2', 3, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$তারটির উপাদানের রোধকত্ব নির্ণয় করো এবং এটি তামা (1.7×10⁻⁸ Ω·m) না নাইক্রোম (1.1×10⁻⁶ Ω·m) — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$A = π(0.2×10⁻³)² = 0.1257×10⁻⁶ m²; ρ = RA/L = 6.67 × 1.257×10⁻⁷/1.5 ≈ 5.59×10⁻⁷ Ω·m ≈ 5.6×10⁻⁷ Ω·m। তামার চেয়ে অনেক বেশি, নাইক্রোমের কাছাকাছি — তারটি সংকর ধাতুর (যেমন কনস্ট্যান্টান/নাইক্রোম শ্রেণির)।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 3, 6); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি বাসায় 220 V লাইনে প্রতিদিন 1000 W এর একটি ইস্ত্রি 1 ঘণ্টা, 100 W এর 4টি বাল্ব 6 ঘণ্টা এবং 1500 W এর একটি এসি 8 ঘণ্টা চলে। প্রতি ইউনিট বিদ্যুতের দাম 8 টাকা। বাসার মেইন লাইনে 10 A এর ফিউজ লাগানো।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি বাসায় 220 V লাইনে প্রতিদিন 1000 W এর একটি ইস্ত্রি 1 ঘণ্টা, 100 W এর 4টি বাল্ব 6 ঘণ্টা এবং 1500 W এর একটি এসি 8 ঘণ্টা চলে। প্রতি ইউনিট বিদ্যুতের দাম 8 টাকা। বাসার মেইন লাইনে 10 A এর ফিউজ লাগানো।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 3, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$কিলোওয়াট-ঘণ্টা কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$1 kW ক্ষমতার যন্ত্র 1 ঘণ্টা চললে যে শক্তি খরচ হয় (= 3.6×10⁶ J)।$s$::text), null);
  tid := pg_temp.tid('phy2', 3, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$ফিউজ তার সাধারণত কম গলনাঙ্ক ও উচ্চ রোধের হয় কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$নির্দিষ্ট মাত্রার বেশি প্রবাহে দ্রুত গরম হয়ে গলে বর্তনী বিচ্ছিন্ন করে যন্ত্রকে রক্ষা করার জন্য।$s$::text), null);
  tid := pg_temp.tid('phy2', 3, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$30 দিনের বিদ্যুৎ বিল নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$দৈনিক = 1 + 2.4 + 12 = 15.4 kWh; মাসে 462 kWh; বিল = 462 × 8 = 3696 টাকা।$s$::text), null);
  tid := pg_temp.tid('phy2', 3, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$সবগুলো যন্ত্র একসাথে চালালে ফিউজটি টিকবে কি না — গাণিতিকভাবে বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$মোট ক্ষমতা = 1000 + 400 + 1500 = 2900 W; I = 2900/220 ≈ 13.18 A > 10 A — ফিউজ গলে যাবে; 15 A ফিউজ বা ভার কমানো দরকার।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 3, 4); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$চিত্রের বর্তনীতে দুটি কোষ E₁ = 10 V ও E₂ = 4 V (অভ্যন্তরীণ রোধ নগণ্য) একই দিকে মুখ করে দুটি সমান্তরাল শাখায় যুক্ত। E₁ এর সাথে 2 Ω, E₂ এর সাথে 1 Ω রোধ এবং তৃতীয় শাখায় 4 Ω রোধ আছে; তিনটি শাখা একই দুই সংযোগ বিন্দুর মধ্যে।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$চিত্রের বর্তনীতে দুটি কোষ E₁ = 10 V ও E₂ = 4 V (অভ্যন্তরীণ রোধ নগণ্য) একই দিকে মুখ করে দুটি সমান্তরাল শাখায় যুক্ত। E₁ এর সাথে 2 Ω, E₂ এর সাথে 1 Ω রোধ এবং তৃতীয় শাখায় 4 Ω রোধ আছে; তিনটি শাখা একই দুই সংযোগ বিন্দুর মধ্যে।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 3, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$কির্শফের প্রথম সূত্রটি লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$বর্তনীর কোনো সংযোগ বিন্দুতে মিলিত প্রবাহগুলোর বীজগাণিতিক যোগফল শূন্য।$s$::text), null);
  tid := pg_temp.tid('phy2', 3, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$কির্শফের দ্বিতীয় সূত্র শক্তির সংরক্ষণ নীতি মেনে চলে — ব্যাখ্যা করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$বদ্ধ লুপে একক আধান ঘুরে এলে কোষ যে শক্তি দেয় তা রোধগুলোতে ব্যয় হয়; ΣE = ΣIR।$s$::text), null);
  tid := pg_temp.tid('phy2', 3, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$সংযোগ বিন্দুদ্বয়ের বিভব পার্থক্য নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$নোড পদ্ধতি: (10 − V)/2 + (4 − V)/1 = V/4 → 5 − V/2 + 4 − V = V/4 → V = 9/1.75 ≈ 5.14 V।$s$::text), null);
  tid := pg_temp.tid('phy2', 3, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$কোন কোষটি চার্জ হচ্ছে এবং কেন — প্রতিটি শাখার প্রবাহ নির্ণয় করে বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$I₁ = (10 − 5.14)/2 = 2.43 A (E₁ থেকে বের), I₂ = (4 − 5.14)/1 = −1.14 A অর্থাৎ E₂ তে উল্টো দিকে প্রবেশ করছে — E₂ চার্জ হচ্ছে; I₃ = 5.14/4 = 1.29 A। পরীক্ষা: 2.43 = 1.14 + 1.29 ✓।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 3, 1); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$ঘরের তাপমাত্রায় (20 °C) একটি তামার তারের রোধ 50 Ω। তারটিকে 120 °C পর্যন্ত উত্তপ্ত করা হলো। তামার রোধের উষ্ণতা সহগ 4×10⁻³ /°C। অন্যদিকে একই রোধের একটি সিলিকন নমুনা একইভাবে উত্তপ্ত করা হলো।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$ঘরের তাপমাত্রায় (20 °C) একটি তামার তারের রোধ 50 Ω। তারটিকে 120 °C পর্যন্ত উত্তপ্ত করা হলো। তামার রোধের উষ্ণতা সহগ 4×10⁻³ /°C। অন্যদিকে একই রোধের একটি সিলিকন নমুনা একইভাবে উত্তপ্ত করা হলো।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 3, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$রোধকত্ব কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$একক দৈর্ঘ্য ও একক প্রস্থচ্ছেদের পরিবাহীর রোধ।$s$::text), null);
  tid := pg_temp.tid('phy2', 3, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$রোধকত্ব পরিবাহীর দৈর্ঘ্যের উপর নির্ভর করে না কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$রোধকত্ব উপাদান ও তাপমাত্রার বৈশিষ্ট্য; দৈর্ঘ্য বা ক্ষেত্রফল বদলালে R বদলায়, ρ নয়।$s$::text), null);
  tid := pg_temp.tid('phy2', 3, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$120 °C এ তামার তারের রোধ নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$R = R₀(1 + αΔθ) = 50(1 + 4×10⁻³ × 100) = 70 Ω।$s$::text), null);
  tid := pg_temp.tid('phy2', 3, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$সিলিকন নমুনার রোধের পরিবর্তন তামার বিপরীত হবে — যুক্তিসহ বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$অর্ধপরিবাহীতে তাপে বেশি ইলেকট্রন যোজন ব্যান্ড থেকে পরিবহন ব্যান্ডে যায়, বাহক সংখ্যা বাড়ে, রোধ কমে (ঋণাত্মক উষ্ণতা সহগ); তামায় বাহক সংখ্যা স্থির, সংঘর্ষ বাড়ে বলে রোধ বাড়ে।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 3, 5); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি পোটেনশিওমিটারের তারের দৈর্ঘ্য 10 m এবং এর সাথে 2 V এর একটি চালক কোষ যুক্ত। একটি পরীক্ষাধীন কোষের জন্য নিস্পন্দ দৈর্ঘ্য 6.5 m এবং 1.08 V এর একটি প্রমাণ কোষের জন্য নিস্পন্দ দৈর্ঘ্য 5.4 m পাওয়া গেল।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি পোটেনশিওমিটারের তারের দৈর্ঘ্য 10 m এবং এর সাথে 2 V এর একটি চালক কোষ যুক্ত। একটি পরীক্ষাধীন কোষের জন্য নিস্পন্দ দৈর্ঘ্য 6.5 m এবং 1.08 V এর একটি প্রমাণ কোষের জন্য নিস্পন্দ দৈর্ঘ্য 5.4 m পাওয়া গেল।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 3, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$বিভব নতি কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$পোটেনশিওমিটার তারের একক দৈর্ঘ্যে বিভব পতন।$s$::text), null);
  tid := pg_temp.tid('phy2', 3, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$ভোল্টমিটারের চেয়ে পোটেনশিওমিটারে তড়িচ্চালক শক্তি নিখুঁতভাবে মাপা যায় কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$নিস্পন্দ অবস্থায় পরীক্ষাধীন কোষ থেকে কোনো প্রবাহ নেওয়া হয় না, তাই অভ্যন্তরীণ রোধে বিভব পতন হয় না।$s$::text), null);
  tid := pg_temp.tid('phy2', 3, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$পরীক্ষাধীন কোষের তড়িচ্চালক শক্তি নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$E₁/E₂ = l₁/l₂ → E = 1.08 × 6.5/5.4 = 1.3 V।$s$::text), null);
  tid := pg_temp.tid('phy2', 3, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$পরীক্ষাধীন কোষের তড়িচ্চালক শক্তি 2.2 V হলে এই ব্যবস্থায় তা মাপা সম্ভব হতো কি না — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$তারের দুই প্রান্তের মোট বিভব পার্থক্য চালক কোষের 2 V এর বেশি হতে পারে না; 2.2 V > 2 V হওয়ায় নিস্পন্দ বিন্দু পাওয়া যাবে না। চালক কোষের বিভব বেশি হতে হবে।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 3, 6); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি বৈদ্যুতিক কেটলির কুণ্ডলীর রোধ 40 Ω এবং এটি 220 V লাইনে চলে। কেটলিতে 25 °C তাপমাত্রার 1 kg পানি আছে। পানির আপেক্ষিক তাপ 4200 J/kg·K এবং কেটলির কর্মদক্ষতা 80%।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি বৈদ্যুতিক কেটলির কুণ্ডলীর রোধ 40 Ω এবং এটি 220 V লাইনে চলে। কেটলিতে 25 °C তাপমাত্রার 1 kg পানি আছে। পানির আপেক্ষিক তাপ 4200 J/kg·K এবং কেটলির কর্মদক্ষতা 80%।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 3, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$জুলের তাপীয় ক্রিয়ার সূত্রটি লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$পরিবাহীতে উৎপন্ন তাপ H = I²Rt; প্রবাহের বর্গ, রোধ ও সময়ের সমানুপাতিক।$s$::text), null);
  tid := pg_temp.tid('phy2', 3, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$বৈদ্যুতিক হিটারের কুণ্ডলীতে নাইক্রোম ব্যবহার করা হয় কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$নাইক্রোমের রোধকত্ব ও গলনাঙ্ক উচ্চ এবং উচ্চ তাপমাত্রায় জারিত হয় না।$s$::text), null);
  tid := pg_temp.tid('phy2', 3, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$কেটলির ক্ষমতা নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$P = V²/R = 220²/40 = 1210 W।$s$::text), null);
  tid := pg_temp.tid('phy2', 3, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$পানি ফুটতে কত সময় লাগবে এবং কুণ্ডলীর রোধ অর্ধেক করলে সময় কত হবে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$প্রয়োজনীয় তাপ = 1 × 4200 × 75 = 315000 J; কার্যকর ক্ষমতা = 0.8 × 1210 = 968 W; t ≈ 325 s ≈ 5.4 min। R অর্ধেক হলে P দ্বিগুণ (2420 W), সময় অর্ধেক ≈ 163 s।$s$::text), null);
end $do$;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.4.1.t001', pg_temp.tid('phy2', 4, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.4.1.t001","topic":1,"level":2,"vars":{"I":{"set":[2,5,10]},"r":{"set":[2,5,10]}},"variants":[{"stems":["একটি দীর্ঘ সোজা তারে {I} A প্রবাহ চলছে। তার থেকে {r} cm দূরে চৌম্বক ক্ষেত্র কত μT? (μ₀ = 4π×10⁻⁷ T·m/A)"],"answer":"2e-7*I/(r*1e-2)*1e6","format":"r1","positive":true,"distractors":[{"expr":"2e-7*I/r*1e6","why":"cm → m।"},{"expr":"4*3.1416e-7*I/(r*1e-2)*1e6","why":"B = μ₀I/2πr।"},{"expr":"2e-7*I/(r*r*1e-4)*1e6","why":"B ∝ 1/r।"}],"solution":["B = μ₀I/(2πr) = 2×10⁻⁷ × {I}/({r}×10⁻²)।","= {=2e-7*I/(r*1e-2)*1e6|r1} μT।"],"unit":"μT"}],"concept":["দীর্ঘ সোজা তারে B ∝ I/r।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দীর্ঘ সোজা তারে 2 A প্রবাহ চলছে। তার থেকে 5 cm দূরে চৌম্বক ক্ষেত্র কত μT? (μ₀ = 4π×10⁻⁷ T·m/A)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"160 μT"},{"key":"b","text":"50.3 μT"},{"key":"c","text":"0.1 μT"},{"key":"d","text":"8 μT"}]$j$::jsonb, 'engine:HP2.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 1) and not exists (select 1 from questions x where x.body = $j$একটি দীর্ঘ সোজা তারে 2 A প্রবাহ চলছে। তার থেকে 5 cm দূরে চৌম্বক ক্ষেত্র কত μT? (μ₀ = 4π×10⁻⁷ T·m/A)$j$ and x.source_note = 'engine:HP2.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$B = μ₀I/(2πr) = 2×10⁻⁷ × 2/(5×10⁻²)।
= 8 μT।

অন্যগুলো কেন নয়:
- **ক:** B ∝ 1/r।
- **খ:** B = μ₀I/2πr।
- **গ:** cm → m।

> দীর্ঘ সোজা তারে B ∝ I/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দীর্ঘ সোজা তারে 5 A প্রবাহ চলছে। তার থেকে 10 cm দূরে চৌম্বক ক্ষেত্র কত μT? (μ₀ = 4π×10⁻⁷ T·m/A)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.1 μT"},{"key":"b","text":"10 μT"},{"key":"c","text":"62.8 μT"},{"key":"d","text":"100 μT"}]$j$::jsonb, 'engine:HP2.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 1) and not exists (select 1 from questions x where x.body = $j$একটি দীর্ঘ সোজা তারে 5 A প্রবাহ চলছে। তার থেকে 10 cm দূরে চৌম্বক ক্ষেত্র কত μT? (μ₀ = 4π×10⁻⁷ T·m/A)$j$ and x.source_note = 'engine:HP2.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$B = μ₀I/(2πr) = 2×10⁻⁷ × 5/(10×10⁻²)।
= 10 μT।

অন্যগুলো কেন নয়:
- **ক:** cm → m।
- **গ:** B = μ₀I/2πr।
- **ঘ:** B ∝ 1/r।

> দীর্ঘ সোজা তারে B ∝ I/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দীর্ঘ সোজা তারে 2 A প্রবাহ চলছে। তার থেকে 10 cm দূরে চৌম্বক ক্ষেত্র কত μT? (μ₀ = 4π×10⁻⁷ T·m/A)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8 μT"},{"key":"b","text":"4 μT"},{"key":"c","text":"40 μT"},{"key":"d","text":"25.1 μT"}]$j$::jsonb, 'engine:HP2.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 1) and not exists (select 1 from questions x where x.body = $j$একটি দীর্ঘ সোজা তারে 2 A প্রবাহ চলছে। তার থেকে 10 cm দূরে চৌম্বক ক্ষেত্র কত μT? (μ₀ = 4π×10⁻⁷ T·m/A)$j$ and x.source_note = 'engine:HP2.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$B = μ₀I/(2πr) = 2×10⁻⁷ × 2/(10×10⁻²)।
= 4 μT।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** B ∝ 1/r।
- **ঘ:** B = μ₀I/2πr।

> দীর্ঘ সোজা তারে B ∝ I/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দীর্ঘ সোজা তারে 5 A প্রবাহ চলছে। তার থেকে 10 cm দূরে চৌম্বক ক্ষেত্র কত μT? (μ₀ = 4π×10⁻⁷ T·m/A)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"62.8 μT"},{"key":"b","text":"10 μT"},{"key":"c","text":"100 μT"},{"key":"d","text":"0.1 μT"}]$j$::jsonb, 'engine:HP2.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 1) and not exists (select 1 from questions x where x.body = $j$একটি দীর্ঘ সোজা তারে 5 A প্রবাহ চলছে। তার থেকে 10 cm দূরে চৌম্বক ক্ষেত্র কত μT? (μ₀ = 4π×10⁻⁷ T·m/A)$j$ and x.source_note = 'engine:HP2.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$B = μ₀I/(2πr) = 2×10⁻⁷ × 5/(10×10⁻²)।
= 10 μT।

অন্যগুলো কেন নয়:
- **ক:** B = μ₀I/2πr।
- **গ:** B ∝ 1/r।
- **ঘ:** cm → m।

> দীর্ঘ সোজা তারে B ∝ I/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দীর্ঘ সোজা তারে 2 A প্রবাহ চলছে। তার থেকে 5 cm দূরে চৌম্বক ক্ষেত্র কত μT? (μ₀ = 4π×10⁻⁷ T·m/A)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8 μT"},{"key":"b","text":"50.3 μT"},{"key":"c","text":"160 μT"},{"key":"d","text":"0.1 μT"}]$j$::jsonb, 'engine:HP2.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 1) and not exists (select 1 from questions x where x.body = $j$একটি দীর্ঘ সোজা তারে 2 A প্রবাহ চলছে। তার থেকে 5 cm দূরে চৌম্বক ক্ষেত্র কত μT? (μ₀ = 4π×10⁻⁷ T·m/A)$j$ and x.source_note = 'engine:HP2.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$B = μ₀I/(2πr) = 2×10⁻⁷ × 2/(5×10⁻²)।
= 8 μT।

অন্যগুলো কেন নয়:
- **খ:** B = μ₀I/2πr।
- **গ:** B ∝ 1/r।
- **ঘ:** cm → m।

> দীর্ঘ সোজা তারে B ∝ I/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দীর্ঘ সোজা তারে 2 A প্রবাহ চলছে। তার থেকে 10 cm দূরে চৌম্বক ক্ষেত্র কত μT? (μ₀ = 4π×10⁻⁷ T·m/A)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"40 μT"},{"key":"b","text":"25.1 μT"},{"key":"c","text":"4 μT"},{"key":"d","text":"8 μT"}]$j$::jsonb, 'engine:HP2.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 1) and not exists (select 1 from questions x where x.body = $j$একটি দীর্ঘ সোজা তারে 2 A প্রবাহ চলছে। তার থেকে 10 cm দূরে চৌম্বক ক্ষেত্র কত μT? (μ₀ = 4π×10⁻⁷ T·m/A)$j$ and x.source_note = 'engine:HP2.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$B = μ₀I/(2πr) = 2×10⁻⁷ × 2/(10×10⁻²)।
= 4 μT।

অন্যগুলো কেন নয়:
- **ক:** B ∝ 1/r।
- **খ:** B = μ₀I/2πr।
- **ঘ:** A common slip value — recheck each step.

> দীর্ঘ সোজা তারে B ∝ I/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দীর্ঘ সোজা তারে 10 A প্রবাহ চলছে। তার থেকে 5 cm দূরে চৌম্বক ক্ষেত্র কত μT? (μ₀ = 4π×10⁻⁷ T·m/A)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"40 μT"},{"key":"b","text":"251.3 μT"},{"key":"c","text":"800 μT"},{"key":"d","text":"0.4 μT"}]$j$::jsonb, 'engine:HP2.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 1) and not exists (select 1 from questions x where x.body = $j$একটি দীর্ঘ সোজা তারে 10 A প্রবাহ চলছে। তার থেকে 5 cm দূরে চৌম্বক ক্ষেত্র কত μT? (μ₀ = 4π×10⁻⁷ T·m/A)$j$ and x.source_note = 'engine:HP2.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$B = μ₀I/(2πr) = 2×10⁻⁷ × 10/(5×10⁻²)।
= 40 μT।

অন্যগুলো কেন নয়:
- **খ:** B = μ₀I/2πr।
- **গ:** B ∝ 1/r।
- **ঘ:** cm → m।

> দীর্ঘ সোজা তারে B ∝ I/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দীর্ঘ সোজা তারে 2 A প্রবাহ চলছে। তার থেকে 10 cm দূরে চৌম্বক ক্ষেত্র কত μT? (μ₀ = 4π×10⁻⁷ T·m/A)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"25.1 μT"},{"key":"b","text":"40 μT"},{"key":"c","text":"8 μT"},{"key":"d","text":"4 μT"}]$j$::jsonb, 'engine:HP2.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 1) and not exists (select 1 from questions x where x.body = $j$একটি দীর্ঘ সোজা তারে 2 A প্রবাহ চলছে। তার থেকে 10 cm দূরে চৌম্বক ক্ষেত্র কত μT? (μ₀ = 4π×10⁻⁷ T·m/A)$j$ and x.source_note = 'engine:HP2.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$B = μ₀I/(2πr) = 2×10⁻⁷ × 2/(10×10⁻²)।
= 4 μT।

অন্যগুলো কেন নয়:
- **ক:** B = μ₀I/2πr।
- **খ:** B ∝ 1/r।
- **গ:** A common slip value — recheck each step.

> দীর্ঘ সোজা তারে B ∝ I/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দীর্ঘ সোজা তারে 2 A প্রবাহ চলছে। তার থেকে 10 cm দূরে চৌম্বক ক্ষেত্র কত μT? (μ₀ = 4π×10⁻⁷ T·m/A)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8 μT"},{"key":"b","text":"40 μT"},{"key":"c","text":"4 μT"},{"key":"d","text":"25.1 μT"}]$j$::jsonb, 'engine:HP2.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 1) and not exists (select 1 from questions x where x.body = $j$একটি দীর্ঘ সোজা তারে 2 A প্রবাহ চলছে। তার থেকে 10 cm দূরে চৌম্বক ক্ষেত্র কত μT? (μ₀ = 4π×10⁻⁷ T·m/A)$j$ and x.source_note = 'engine:HP2.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$B = μ₀I/(2πr) = 2×10⁻⁷ × 2/(10×10⁻²)।
= 4 μT।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** B ∝ 1/r।
- **ঘ:** B = μ₀I/2πr।

> দীর্ঘ সোজা তারে B ∝ I/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি দীর্ঘ সোজা তারে 10 A প্রবাহ চলছে। তার থেকে 2 cm দূরে চৌম্বক ক্ষেত্র কত μT? (μ₀ = 4π×10⁻⁷ T·m/A)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"628.3 μT"},{"key":"b","text":"1 μT"},{"key":"c","text":"5000 μT"},{"key":"d","text":"100 μT"}]$j$::jsonb, 'engine:HP2.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 1) and not exists (select 1 from questions x where x.body = $j$একটি দীর্ঘ সোজা তারে 10 A প্রবাহ চলছে। তার থেকে 2 cm দূরে চৌম্বক ক্ষেত্র কত μT? (μ₀ = 4π×10⁻⁷ T·m/A)$j$ and x.source_note = 'engine:HP2.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$B = μ₀I/(2πr) = 2×10⁻⁷ × 10/(2×10⁻²)।
= 100 μT।

অন্যগুলো কেন নয়:
- **ক:** B = μ₀I/2πr।
- **খ:** cm → m।
- **গ:** B ∝ 1/r।

> দীর্ঘ সোজা তারে B ∝ I/r।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.4.1.t002', pg_temp.tid('phy2', 4, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.4.1.t002","topic":1,"level":2,"vars":{"N":{"set":[10,50,100]},"I":{"set":[1,2,5]},"R":{"set":[5,10]}},"variants":[{"stems":["{R} cm ব্যাসার্ধের {N} পাকের একটি বৃত্তাকার কুণ্ডলীতে {I} A প্রবাহ। কেন্দ্রে চৌম্বক ক্ষেত্র কত mT? (μ₀ = 4π×10⁻⁷)"],"answer":"4*3.1416e-7*N*I/(2*R*1e-2)*1e3","format":"r2","positive":true,"distractors":[{"expr":"4*3.1416e-7*N*I/(R*1e-2)*1e3","why":"B = μ₀NI/2R।"},{"expr":"4*3.1416e-7*I/(2*R*1e-2)*1e3","why":"পাকসংখ্যা গুণ।"},{"expr":"2e-7*N*I/(R*1e-2)*1e3","why":"বৃত্তাকার কুণ্ডলী, সোজা তার নয়।"}],"solution":["B = μ₀NI/(2R) = 4π×10⁻⁷ × {N} × {I}/(2 × {R}×10⁻²)।","≈ {=4*3.1416e-7*N*I/(2*R*1e-2)*1e3|r2} mT।"],"unit":"mT"}],"concept":["বৃত্তাকার কুণ্ডলীর কেন্দ্রে B = μ₀NI/2R।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 cm ব্যাসার্ধের 100 পাকের একটি বৃত্তাকার কুণ্ডলীতে 5 A প্রবাহ। কেন্দ্রে চৌম্বক ক্ষেত্র কত mT? (μ₀ = 4π×10⁻⁷)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6.28 mT"},{"key":"b","text":"3.14 mT"},{"key":"c","text":"0.03 mT"},{"key":"d","text":"1 mT"}]$j$::jsonb, 'engine:HP2.4.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 1) and not exists (select 1 from questions x where x.body = $j$10 cm ব্যাসার্ধের 100 পাকের একটি বৃত্তাকার কুণ্ডলীতে 5 A প্রবাহ। কেন্দ্রে চৌম্বক ক্ষেত্র কত mT? (μ₀ = 4π×10⁻⁷)$j$ and x.source_note = 'engine:HP2.4.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$B = μ₀NI/(2R) = 4π×10⁻⁷ × 100 × 5/(2 × 10×10⁻²)।
≈ 3.14 mT।

অন্যগুলো কেন নয়:
- **ক:** B = μ₀NI/2R।
- **গ:** পাকসংখ্যা গুণ।
- **ঘ:** বৃত্তাকার কুণ্ডলী, সোজা তার নয়।

> বৃত্তাকার কুণ্ডলীর কেন্দ্রে B = μ₀NI/2R।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 cm ব্যাসার্ধের 100 পাকের একটি বৃত্তাকার কুণ্ডলীতে 1 A প্রবাহ। কেন্দ্রে চৌম্বক ক্ষেত্র কত mT? (μ₀ = 4π×10⁻⁷)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.26 mT"},{"key":"b","text":"2.51 mT"},{"key":"c","text":"0.4 mT"},{"key":"d","text":"0.01 mT"}]$j$::jsonb, 'engine:HP2.4.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 1) and not exists (select 1 from questions x where x.body = $j$5 cm ব্যাসার্ধের 100 পাকের একটি বৃত্তাকার কুণ্ডলীতে 1 A প্রবাহ। কেন্দ্রে চৌম্বক ক্ষেত্র কত mT? (μ₀ = 4π×10⁻⁷)$j$ and x.source_note = 'engine:HP2.4.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$B = μ₀NI/(2R) = 4π×10⁻⁷ × 100 × 1/(2 × 5×10⁻²)।
≈ 1.26 mT।

অন্যগুলো কেন নয়:
- **খ:** B = μ₀NI/2R।
- **গ:** বৃত্তাকার কুণ্ডলী, সোজা তার নয়।
- **ঘ:** পাকসংখ্যা গুণ।

> বৃত্তাকার কুণ্ডলীর কেন্দ্রে B = μ₀NI/2R।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 cm ব্যাসার্ধের 10 পাকের একটি বৃত্তাকার কুণ্ডলীতে 2 A প্রবাহ। কেন্দ্রে চৌম্বক ক্ষেত্র কত mT? (μ₀ = 4π×10⁻⁷)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.01 mT"},{"key":"b","text":"0.25 mT"},{"key":"c","text":"0.04 mT"},{"key":"d","text":"0.13 mT"}]$j$::jsonb, 'engine:HP2.4.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 1) and not exists (select 1 from questions x where x.body = $j$10 cm ব্যাসার্ধের 10 পাকের একটি বৃত্তাকার কুণ্ডলীতে 2 A প্রবাহ। কেন্দ্রে চৌম্বক ক্ষেত্র কত mT? (μ₀ = 4π×10⁻⁷)$j$ and x.source_note = 'engine:HP2.4.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$B = μ₀NI/(2R) = 4π×10⁻⁷ × 10 × 2/(2 × 10×10⁻²)।
≈ 0.13 mT।

অন্যগুলো কেন নয়:
- **ক:** পাকসংখ্যা গুণ।
- **খ:** B = μ₀NI/2R।
- **গ:** বৃত্তাকার কুণ্ডলী, সোজা তার নয়।

> বৃত্তাকার কুণ্ডলীর কেন্দ্রে B = μ₀NI/2R।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 cm ব্যাসার্ধের 50 পাকের একটি বৃত্তাকার কুণ্ডলীতে 2 A প্রবাহ। কেন্দ্রে চৌম্বক ক্ষেত্র কত mT? (μ₀ = 4π×10⁻⁷)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.63 mT"},{"key":"b","text":"1.26 mT"},{"key":"c","text":"0.2 mT"},{"key":"d","text":"0.01 mT"}]$j$::jsonb, 'engine:HP2.4.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 1) and not exists (select 1 from questions x where x.body = $j$10 cm ব্যাসার্ধের 50 পাকের একটি বৃত্তাকার কুণ্ডলীতে 2 A প্রবাহ। কেন্দ্রে চৌম্বক ক্ষেত্র কত mT? (μ₀ = 4π×10⁻⁷)$j$ and x.source_note = 'engine:HP2.4.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$B = μ₀NI/(2R) = 4π×10⁻⁷ × 50 × 2/(2 × 10×10⁻²)।
≈ 0.63 mT।

অন্যগুলো কেন নয়:
- **খ:** B = μ₀NI/2R।
- **গ:** বৃত্তাকার কুণ্ডলী, সোজা তার নয়।
- **ঘ:** পাকসংখ্যা গুণ।

> বৃত্তাকার কুণ্ডলীর কেন্দ্রে B = μ₀NI/2R।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 cm ব্যাসার্ধের 50 পাকের একটি বৃত্তাকার কুণ্ডলীতে 5 A প্রবাহ। কেন্দ্রে চৌম্বক ক্ষেত্র কত mT? (μ₀ = 4π×10⁻⁷)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.5 mT"},{"key":"b","text":"1.57 mT"},{"key":"c","text":"0.03 mT"},{"key":"d","text":"3.14 mT"}]$j$::jsonb, 'engine:HP2.4.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 1) and not exists (select 1 from questions x where x.body = $j$10 cm ব্যাসার্ধের 50 পাকের একটি বৃত্তাকার কুণ্ডলীতে 5 A প্রবাহ। কেন্দ্রে চৌম্বক ক্ষেত্র কত mT? (μ₀ = 4π×10⁻⁷)$j$ and x.source_note = 'engine:HP2.4.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$B = μ₀NI/(2R) = 4π×10⁻⁷ × 50 × 5/(2 × 10×10⁻²)।
≈ 1.57 mT।

অন্যগুলো কেন নয়:
- **ক:** বৃত্তাকার কুণ্ডলী, সোজা তার নয়।
- **গ:** পাকসংখ্যা গুণ।
- **ঘ:** B = μ₀NI/2R।

> বৃত্তাকার কুণ্ডলীর কেন্দ্রে B = μ₀NI/2R।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 cm ব্যাসার্ধের 50 পাকের একটি বৃত্তাকার কুণ্ডলীতে 2 A প্রবাহ। কেন্দ্রে চৌম্বক ক্ষেত্র কত mT? (μ₀ = 4π×10⁻⁷)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.63 mT"},{"key":"b","text":"0.01 mT"},{"key":"c","text":"1.26 mT"},{"key":"d","text":"0.2 mT"}]$j$::jsonb, 'engine:HP2.4.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 1) and not exists (select 1 from questions x where x.body = $j$10 cm ব্যাসার্ধের 50 পাকের একটি বৃত্তাকার কুণ্ডলীতে 2 A প্রবাহ। কেন্দ্রে চৌম্বক ক্ষেত্র কত mT? (μ₀ = 4π×10⁻⁷)$j$ and x.source_note = 'engine:HP2.4.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$B = μ₀NI/(2R) = 4π×10⁻⁷ × 50 × 2/(2 × 10×10⁻²)।
≈ 0.63 mT।

অন্যগুলো কেন নয়:
- **খ:** পাকসংখ্যা গুণ।
- **গ:** B = μ₀NI/2R।
- **ঘ:** বৃত্তাকার কুণ্ডলী, সোজা তার নয়।

> বৃত্তাকার কুণ্ডলীর কেন্দ্রে B = μ₀NI/2R।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 cm ব্যাসার্ধের 100 পাকের একটি বৃত্তাকার কুণ্ডলীতে 5 A প্রবাহ। কেন্দ্রে চৌম্বক ক্ষেত্র কত mT? (μ₀ = 4π×10⁻⁷)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 mT"},{"key":"b","text":"3.14 mT"},{"key":"c","text":"6.28 mT"},{"key":"d","text":"0.03 mT"}]$j$::jsonb, 'engine:HP2.4.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 1) and not exists (select 1 from questions x where x.body = $j$10 cm ব্যাসার্ধের 100 পাকের একটি বৃত্তাকার কুণ্ডলীতে 5 A প্রবাহ। কেন্দ্রে চৌম্বক ক্ষেত্র কত mT? (μ₀ = 4π×10⁻⁷)$j$ and x.source_note = 'engine:HP2.4.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$B = μ₀NI/(2R) = 4π×10⁻⁷ × 100 × 5/(2 × 10×10⁻²)।
≈ 3.14 mT।

অন্যগুলো কেন নয়:
- **ক:** বৃত্তাকার কুণ্ডলী, সোজা তার নয়।
- **গ:** B = μ₀NI/2R।
- **ঘ:** পাকসংখ্যা গুণ।

> বৃত্তাকার কুণ্ডলীর কেন্দ্রে B = μ₀NI/2R।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 cm ব্যাসার্ধের 50 পাকের একটি বৃত্তাকার কুণ্ডলীতে 5 A প্রবাহ। কেন্দ্রে চৌম্বক ক্ষেত্র কত mT? (μ₀ = 4π×10⁻⁷)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3.14 mT"},{"key":"b","text":"1 mT"},{"key":"c","text":"6.28 mT"},{"key":"d","text":"0.06 mT"}]$j$::jsonb, 'engine:HP2.4.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 1) and not exists (select 1 from questions x where x.body = $j$5 cm ব্যাসার্ধের 50 পাকের একটি বৃত্তাকার কুণ্ডলীতে 5 A প্রবাহ। কেন্দ্রে চৌম্বক ক্ষেত্র কত mT? (μ₀ = 4π×10⁻⁷)$j$ and x.source_note = 'engine:HP2.4.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$B = μ₀NI/(2R) = 4π×10⁻⁷ × 50 × 5/(2 × 5×10⁻²)।
≈ 3.14 mT।

অন্যগুলো কেন নয়:
- **খ:** বৃত্তাকার কুণ্ডলী, সোজা তার নয়।
- **গ:** B = μ₀NI/2R।
- **ঘ:** পাকসংখ্যা গুণ।

> বৃত্তাকার কুণ্ডলীর কেন্দ্রে B = μ₀NI/2R।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 cm ব্যাসার্ধের 10 পাকের একটি বৃত্তাকার কুণ্ডলীতে 5 A প্রবাহ। কেন্দ্রে চৌম্বক ক্ষেত্র কত mT? (μ₀ = 4π×10⁻⁷)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.63 mT"},{"key":"b","text":"1.26 mT"},{"key":"c","text":"0.2 mT"},{"key":"d","text":"0.06 mT"}]$j$::jsonb, 'engine:HP2.4.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 1) and not exists (select 1 from questions x where x.body = $j$5 cm ব্যাসার্ধের 10 পাকের একটি বৃত্তাকার কুণ্ডলীতে 5 A প্রবাহ। কেন্দ্রে চৌম্বক ক্ষেত্র কত mT? (μ₀ = 4π×10⁻⁷)$j$ and x.source_note = 'engine:HP2.4.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$B = μ₀NI/(2R) = 4π×10⁻⁷ × 10 × 5/(2 × 5×10⁻²)।
≈ 0.63 mT।

অন্যগুলো কেন নয়:
- **খ:** B = μ₀NI/2R।
- **গ:** বৃত্তাকার কুণ্ডলী, সোজা তার নয়।
- **ঘ:** পাকসংখ্যা গুণ।

> বৃত্তাকার কুণ্ডলীর কেন্দ্রে B = μ₀NI/2R।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 cm ব্যাসার্ধের 50 পাকের একটি বৃত্তাকার কুণ্ডলীতে 5 A প্রবাহ। কেন্দ্রে চৌম্বক ক্ষেত্র কত mT? (μ₀ = 4π×10⁻⁷)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3.14 mT"},{"key":"b","text":"1.57 mT"},{"key":"c","text":"0.03 mT"},{"key":"d","text":"0.5 mT"}]$j$::jsonb, 'engine:HP2.4.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 1) and not exists (select 1 from questions x where x.body = $j$10 cm ব্যাসার্ধের 50 পাকের একটি বৃত্তাকার কুণ্ডলীতে 5 A প্রবাহ। কেন্দ্রে চৌম্বক ক্ষেত্র কত mT? (μ₀ = 4π×10⁻⁷)$j$ and x.source_note = 'engine:HP2.4.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$B = μ₀NI/(2R) = 4π×10⁻⁷ × 50 × 5/(2 × 10×10⁻²)।
≈ 1.57 mT।

অন্যগুলো কেন নয়:
- **ক:** B = μ₀NI/2R।
- **গ:** পাকসংখ্যা গুণ।
- **ঘ:** বৃত্তাকার কুণ্ডলী, সোজা তার নয়।

> বৃত্তাকার কুণ্ডলীর কেন্দ্রে B = μ₀NI/2R।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.4.2.t001', pg_temp.tid('phy2', 4, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.4.2.t001","topic":2,"level":2,"vars":{"n":{"set":[500,1000,2000]},"I":{"set":[1,2,3]}},"variants":[{"stems":["প্রতি মিটারে {n} পাকের একটি দীর্ঘ সলিনয়েডে {I} A প্রবাহ। ভেতরে চৌম্বক ক্ষেত্র কত mT? (μ₀ = 4π×10⁻⁷)"],"answer":"4*3.1416e-7*n*I*1e3","format":"r2","positive":true,"distractors":[{"expr":"2e-7*n*I*1e3","why":"B = μ₀nI।"},{"expr":"4*3.1416e-7*I*1e3","why":"n গুণ।"},{"expr":"4*3.1416e-7*n*I*1e3/2","why":"প্রান্তে অর্ধেক, ভেতরে পূর্ণ।"}],"solution":["B = μ₀nI = 4π×10⁻⁷ × {n} × {I}।","≈ {=4*3.1416e-7*n*I*1e3|r2} mT।"],"unit":"mT"}],"concept":["সলিনয়েডের ভেতরে ক্ষেত্র প্রায় সুষম; প্রান্তে অর্ধেক।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতি মিটারে 500 পাকের একটি দীর্ঘ সলিনয়েডে 3 A প্রবাহ। ভেতরে চৌম্বক ক্ষেত্র কত mT? (μ₀ = 4π×10⁻⁷)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.88 mT"},{"key":"b","text":"3.77 mT"},{"key":"c","text":"0.3 mT"},{"key":"d","text":"0.94 mT"}]$j$::jsonb, 'engine:HP2.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 2) and not exists (select 1 from questions x where x.body = $j$প্রতি মিটারে 500 পাকের একটি দীর্ঘ সলিনয়েডে 3 A প্রবাহ। ভেতরে চৌম্বক ক্ষেত্র কত mT? (μ₀ = 4π×10⁻⁷)$j$ and x.source_note = 'engine:HP2.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$B = μ₀nI = 4π×10⁻⁷ × 500 × 3।
≈ 1.88 mT।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** B = μ₀nI।
- **ঘ:** প্রান্তে অর্ধেক, ভেতরে পূর্ণ।

> সলিনয়েডের ভেতরে ক্ষেত্র প্রায় সুষম; প্রান্তে অর্ধেক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতি মিটারে 500 পাকের একটি দীর্ঘ সলিনয়েডে 2 A প্রবাহ। ভেতরে চৌম্বক ক্ষেত্র কত mT? (μ₀ = 4π×10⁻⁷)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.51 mT"},{"key":"b","text":"0.2 mT"},{"key":"c","text":"0.63 mT"},{"key":"d","text":"1.26 mT"}]$j$::jsonb, 'engine:HP2.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 2) and not exists (select 1 from questions x where x.body = $j$প্রতি মিটারে 500 পাকের একটি দীর্ঘ সলিনয়েডে 2 A প্রবাহ। ভেতরে চৌম্বক ক্ষেত্র কত mT? (μ₀ = 4π×10⁻⁷)$j$ and x.source_note = 'engine:HP2.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$B = μ₀nI = 4π×10⁻⁷ × 500 × 2।
≈ 1.26 mT।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** B = μ₀nI।
- **গ:** প্রান্তে অর্ধেক, ভেতরে পূর্ণ।

> সলিনয়েডের ভেতরে ক্ষেত্র প্রায় সুষম; প্রান্তে অর্ধেক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতি মিটারে 1000 পাকের একটি দীর্ঘ সলিনয়েডে 2 A প্রবাহ। ভেতরে চৌম্বক ক্ষেত্র কত mT? (μ₀ = 4π×10⁻⁷)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5.03 mT"},{"key":"b","text":"0.4 mT"},{"key":"c","text":"1.26 mT"},{"key":"d","text":"2.51 mT"}]$j$::jsonb, 'engine:HP2.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 2) and not exists (select 1 from questions x where x.body = $j$প্রতি মিটারে 1000 পাকের একটি দীর্ঘ সলিনয়েডে 2 A প্রবাহ। ভেতরে চৌম্বক ক্ষেত্র কত mT? (μ₀ = 4π×10⁻⁷)$j$ and x.source_note = 'engine:HP2.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$B = μ₀nI = 4π×10⁻⁷ × 1000 × 2।
≈ 2.51 mT।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** B = μ₀nI।
- **গ:** প্রান্তে অর্ধেক, ভেতরে পূর্ণ।

> সলিনয়েডের ভেতরে ক্ষেত্র প্রায় সুষম; প্রান্তে অর্ধেক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতি মিটারে 500 পাকের একটি দীর্ঘ সলিনয়েডে 2 A প্রবাহ। ভেতরে চৌম্বক ক্ষেত্র কত mT? (μ₀ = 4π×10⁻⁷)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.63 mT"},{"key":"b","text":"0.2 mT"},{"key":"c","text":"2.51 mT"},{"key":"d","text":"1.26 mT"}]$j$::jsonb, 'engine:HP2.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 2) and not exists (select 1 from questions x where x.body = $j$প্রতি মিটারে 500 পাকের একটি দীর্ঘ সলিনয়েডে 2 A প্রবাহ। ভেতরে চৌম্বক ক্ষেত্র কত mT? (μ₀ = 4π×10⁻⁷)$j$ and x.source_note = 'engine:HP2.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$B = μ₀nI = 4π×10⁻⁷ × 500 × 2।
≈ 1.26 mT।

অন্যগুলো কেন নয়:
- **ক:** প্রান্তে অর্ধেক, ভেতরে পূর্ণ।
- **খ:** B = μ₀nI।
- **গ:** A common slip value — recheck each step.

> সলিনয়েডের ভেতরে ক্ষেত্র প্রায় সুষম; প্রান্তে অর্ধেক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতি মিটারে 2000 পাকের একটি দীর্ঘ সলিনয়েডে 1 A প্রবাহ। ভেতরে চৌম্বক ক্ষেত্র কত mT? (μ₀ = 4π×10⁻⁷)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5.03 mT"},{"key":"b","text":"0.4 mT"},{"key":"c","text":"1.26 mT"},{"key":"d","text":"2.51 mT"}]$j$::jsonb, 'engine:HP2.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 2) and not exists (select 1 from questions x where x.body = $j$প্রতি মিটারে 2000 পাকের একটি দীর্ঘ সলিনয়েডে 1 A প্রবাহ। ভেতরে চৌম্বক ক্ষেত্র কত mT? (μ₀ = 4π×10⁻⁷)$j$ and x.source_note = 'engine:HP2.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$B = μ₀nI = 4π×10⁻⁷ × 2000 × 1।
≈ 2.51 mT।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** B = μ₀nI।
- **গ:** প্রান্তে অর্ধেক, ভেতরে পূর্ণ।

> সলিনয়েডের ভেতরে ক্ষেত্র প্রায় সুষম; প্রান্তে অর্ধেক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতি মিটারে 500 পাকের একটি দীর্ঘ সলিনয়েডে 2 A প্রবাহ। ভেতরে চৌম্বক ক্ষেত্র কত mT? (μ₀ = 4π×10⁻⁷)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.26 mT"},{"key":"b","text":"0.2 mT"},{"key":"c","text":"0.63 mT"},{"key":"d","text":"2.51 mT"}]$j$::jsonb, 'engine:HP2.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 2) and not exists (select 1 from questions x where x.body = $j$প্রতি মিটারে 500 পাকের একটি দীর্ঘ সলিনয়েডে 2 A প্রবাহ। ভেতরে চৌম্বক ক্ষেত্র কত mT? (μ₀ = 4π×10⁻⁷)$j$ and x.source_note = 'engine:HP2.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$B = μ₀nI = 4π×10⁻⁷ × 500 × 2।
≈ 1.26 mT।

অন্যগুলো কেন নয়:
- **খ:** B = μ₀nI।
- **গ:** প্রান্তে অর্ধেক, ভেতরে পূর্ণ।
- **ঘ:** A common slip value — recheck each step.

> সলিনয়েডের ভেতরে ক্ষেত্র প্রায় সুষম; প্রান্তে অর্ধেক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতি মিটারে 2000 পাকের একটি দীর্ঘ সলিনয়েডে 3 A প্রবাহ। ভেতরে চৌম্বক ক্ষেত্র কত mT? (μ₀ = 4π×10⁻⁷)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7.54 mT"},{"key":"b","text":"1.2 mT"},{"key":"c","text":"3.77 mT"},{"key":"d","text":"15.08 mT"}]$j$::jsonb, 'engine:HP2.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 2) and not exists (select 1 from questions x where x.body = $j$প্রতি মিটারে 2000 পাকের একটি দীর্ঘ সলিনয়েডে 3 A প্রবাহ। ভেতরে চৌম্বক ক্ষেত্র কত mT? (μ₀ = 4π×10⁻⁷)$j$ and x.source_note = 'engine:HP2.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$B = μ₀nI = 4π×10⁻⁷ × 2000 × 3।
≈ 7.54 mT।

অন্যগুলো কেন নয়:
- **খ:** B = μ₀nI।
- **গ:** প্রান্তে অর্ধেক, ভেতরে পূর্ণ।
- **ঘ:** A common slip value — recheck each step.

> সলিনয়েডের ভেতরে ক্ষেত্র প্রায় সুষম; প্রান্তে অর্ধেক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতি মিটারে 1000 পাকের একটি দীর্ঘ সলিনয়েডে 3 A প্রবাহ। ভেতরে চৌম্বক ক্ষেত্র কত mT? (μ₀ = 4π×10⁻⁷)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.6 mT"},{"key":"b","text":"7.54 mT"},{"key":"c","text":"3.77 mT"},{"key":"d","text":"1.88 mT"}]$j$::jsonb, 'engine:HP2.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 2) and not exists (select 1 from questions x where x.body = $j$প্রতি মিটারে 1000 পাকের একটি দীর্ঘ সলিনয়েডে 3 A প্রবাহ। ভেতরে চৌম্বক ক্ষেত্র কত mT? (μ₀ = 4π×10⁻⁷)$j$ and x.source_note = 'engine:HP2.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$B = μ₀nI = 4π×10⁻⁷ × 1000 × 3।
≈ 3.77 mT।

অন্যগুলো কেন নয়:
- **ক:** B = μ₀nI।
- **খ:** A common slip value — recheck each step.
- **ঘ:** প্রান্তে অর্ধেক, ভেতরে পূর্ণ।

> সলিনয়েডের ভেতরে ক্ষেত্র প্রায় সুষম; প্রান্তে অর্ধেক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতি মিটারে 500 পাকের একটি দীর্ঘ সলিনয়েডে 1 A প্রবাহ। ভেতরে চৌম্বক ক্ষেত্র কত mT? (μ₀ = 4π×10⁻⁷)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.26 mT"},{"key":"b","text":"0.63 mT"},{"key":"c","text":"0.31 mT"},{"key":"d","text":"0.1 mT"}]$j$::jsonb, 'engine:HP2.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 2) and not exists (select 1 from questions x where x.body = $j$প্রতি মিটারে 500 পাকের একটি দীর্ঘ সলিনয়েডে 1 A প্রবাহ। ভেতরে চৌম্বক ক্ষেত্র কত mT? (μ₀ = 4π×10⁻⁷)$j$ and x.source_note = 'engine:HP2.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$B = μ₀nI = 4π×10⁻⁷ × 500 × 1।
≈ 0.63 mT।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** প্রান্তে অর্ধেক, ভেতরে পূর্ণ।
- **ঘ:** B = μ₀nI।

> সলিনয়েডের ভেতরে ক্ষেত্র প্রায় সুষম; প্রান্তে অর্ধেক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতি মিটারে 1000 পাকের একটি দীর্ঘ সলিনয়েডে 1 A প্রবাহ। ভেতরে চৌম্বক ক্ষেত্র কত mT? (μ₀ = 4π×10⁻⁷)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.51 mT"},{"key":"b","text":"0.63 mT"},{"key":"c","text":"1.26 mT"},{"key":"d","text":"0.2 mT"}]$j$::jsonb, 'engine:HP2.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 2) and not exists (select 1 from questions x where x.body = $j$প্রতি মিটারে 1000 পাকের একটি দীর্ঘ সলিনয়েডে 1 A প্রবাহ। ভেতরে চৌম্বক ক্ষেত্র কত mT? (μ₀ = 4π×10⁻⁷)$j$ and x.source_note = 'engine:HP2.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$B = μ₀nI = 4π×10⁻⁷ × 1000 × 1।
≈ 1.26 mT।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** প্রান্তে অর্ধেক, ভেতরে পূর্ণ।
- **ঘ:** B = μ₀nI।

> সলিনয়েডের ভেতরে ক্ষেত্র প্রায় সুষম; প্রান্তে অর্ধেক।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.4.3.t001', pg_temp.tid('phy2', 4, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.4.3.t001","topic":3,"level":2,"vars":{"q":{"set":[1.6]},"v":{"set":[1,2,5]},"B":{"set":[0.1,0.2,0.5]}},"variants":[{"stems":["একটি প্রোটন (q = 1.6×10⁻¹⁹ C) {v}×10⁶ m/s বেগে {B} T চৌম্বক ক্ষেত্রের সাথে লম্বভাবে প্রবেশ করল। প্রোটনের উপর বল কত ×10⁻¹⁴ N?"],"answer":"1.6*v*B*1e-13/1e-14","format":"r2","positive":true,"distractors":[{"expr":"1.6*v*B*1e-13/1e-14/2","why":"F = qvB, θ = 90°।"},{"expr":"1.6*v*1e-13/1e-14","why":"B গুণ বাকি।"},{"expr":"1.6*B*1e-19/1e-14","why":"বেগ গুণ বাকি।"}],"solution":["F = qvB sin90° = 1.6×10⁻¹⁹ × {v}×10⁶ × {B}।","≈ {=1.6*v*B*10|r2}×10⁻¹⁴ N।"]}],"concept":["লরেঞ্জ বল বেগের লম্ব, তাই কাজ করে না — গতিশক্তি অপরিবর্তিত।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রোটন (q = 1.6×10⁻¹⁹ C) 5×10⁶ m/s বেগে 0.5 T চৌম্বক ক্ষেত্রের সাথে লম্বভাবে প্রবেশ করল। প্রোটনের উপর বল কত ×10⁻¹⁴ N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"40"},{"key":"b","text":"20"},{"key":"c","text":"80"},{"key":"d","text":"40.01"}]$j$::jsonb, 'engine:HP2.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি প্রোটন (q = 1.6×10⁻¹⁹ C) 5×10⁶ m/s বেগে 0.5 T চৌম্বক ক্ষেত্রের সাথে লম্বভাবে প্রবেশ করল। প্রোটনের উপর বল কত ×10⁻¹⁴ N?$j$ and x.source_note = 'engine:HP2.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F = qvB sin90° = 1.6×10⁻¹⁹ × 5×10⁶ × 0.5।
≈ 40×10⁻¹⁴ N।

অন্যগুলো কেন নয়:
- **খ:** F = qvB, θ = 90°।
- **গ:** B গুণ বাকি।
- **ঘ:** A common slip value — recheck each step.

> লরেঞ্জ বল বেগের লম্ব, তাই কাজ করে না — গতিশক্তি অপরিবর্তিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রোটন (q = 1.6×10⁻¹⁹ C) 5×10⁶ m/s বেগে 0.2 T চৌম্বক ক্ষেত্রের সাথে লম্বভাবে প্রবেশ করল। প্রোটনের উপর বল কত ×10⁻¹⁴ N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"32"},{"key":"b","text":"80"},{"key":"c","text":"8"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:HP2.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি প্রোটন (q = 1.6×10⁻¹⁹ C) 5×10⁶ m/s বেগে 0.2 T চৌম্বক ক্ষেত্রের সাথে লম্বভাবে প্রবেশ করল। প্রোটনের উপর বল কত ×10⁻¹⁴ N?$j$ and x.source_note = 'engine:HP2.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F = qvB sin90° = 1.6×10⁻¹⁹ × 5×10⁶ × 0.2।
≈ 16×10⁻¹⁴ N।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** B গুণ বাকি।
- **গ:** F = qvB, θ = 90°।

> লরেঞ্জ বল বেগের লম্ব, তাই কাজ করে না — গতিশক্তি অপরিবর্তিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রোটন (q = 1.6×10⁻¹⁹ C) 2×10⁶ m/s বেগে 0.1 T চৌম্বক ক্ষেত্রের সাথে লম্বভাবে প্রবেশ করল। প্রোটনের উপর বল কত ×10⁻¹⁴ N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6.4"},{"key":"b","text":"3.2"},{"key":"c","text":"32"},{"key":"d","text":"1.6"}]$j$::jsonb, 'engine:HP2.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি প্রোটন (q = 1.6×10⁻¹⁹ C) 2×10⁶ m/s বেগে 0.1 T চৌম্বক ক্ষেত্রের সাথে লম্বভাবে প্রবেশ করল। প্রোটনের উপর বল কত ×10⁻¹⁴ N?$j$ and x.source_note = 'engine:HP2.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F = qvB sin90° = 1.6×10⁻¹⁹ × 2×10⁶ × 0.1।
≈ 3.2×10⁻¹⁴ N।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** B গুণ বাকি।
- **ঘ:** F = qvB, θ = 90°।

> লরেঞ্জ বল বেগের লম্ব, তাই কাজ করে না — গতিশক্তি অপরিবর্তিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রোটন (q = 1.6×10⁻¹⁹ C) 5×10⁶ m/s বেগে 0.2 T চৌম্বক ক্ষেত্রের সাথে লম্বভাবে প্রবেশ করল। প্রোটনের উপর বল কত ×10⁻¹⁴ N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"16"},{"key":"c","text":"80"},{"key":"d","text":"32"}]$j$::jsonb, 'engine:HP2.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি প্রোটন (q = 1.6×10⁻¹⁹ C) 5×10⁶ m/s বেগে 0.2 T চৌম্বক ক্ষেত্রের সাথে লম্বভাবে প্রবেশ করল। প্রোটনের উপর বল কত ×10⁻¹⁴ N?$j$ and x.source_note = 'engine:HP2.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F = qvB sin90° = 1.6×10⁻¹⁹ × 5×10⁶ × 0.2।
≈ 16×10⁻¹⁴ N।

অন্যগুলো কেন নয়:
- **ক:** F = qvB, θ = 90°।
- **গ:** B গুণ বাকি।
- **ঘ:** A common slip value — recheck each step.

> লরেঞ্জ বল বেগের লম্ব, তাই কাজ করে না — গতিশক্তি অপরিবর্তিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রোটন (q = 1.6×10⁻¹⁹ C) 1×10⁶ m/s বেগে 0.2 T চৌম্বক ক্ষেত্রের সাথে লম্বভাবে প্রবেশ করল। প্রোটনের উপর বল কত ×10⁻¹⁴ N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"3.2"},{"key":"c","text":"1.6"},{"key":"d","text":"6.4"}]$j$::jsonb, 'engine:HP2.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি প্রোটন (q = 1.6×10⁻¹⁹ C) 1×10⁶ m/s বেগে 0.2 T চৌম্বক ক্ষেত্রের সাথে লম্বভাবে প্রবেশ করল। প্রোটনের উপর বল কত ×10⁻¹⁴ N?$j$ and x.source_note = 'engine:HP2.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F = qvB sin90° = 1.6×10⁻¹⁹ × 1×10⁶ × 0.2।
≈ 3.2×10⁻¹⁴ N।

অন্যগুলো কেন নয়:
- **ক:** B গুণ বাকি।
- **গ:** F = qvB, θ = 90°।
- **ঘ:** A common slip value — recheck each step.

> লরেঞ্জ বল বেগের লম্ব, তাই কাজ করে না — গতিশক্তি অপরিবর্তিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রোটন (q = 1.6×10⁻¹⁹ C) 2×10⁶ m/s বেগে 0.2 T চৌম্বক ক্ষেত্রের সাথে লম্বভাবে প্রবেশ করল। প্রোটনের উপর বল কত ×10⁻¹⁴ N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3.2"},{"key":"b","text":"6.4"},{"key":"c","text":"12.8"},{"key":"d","text":"32"}]$j$::jsonb, 'engine:HP2.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি প্রোটন (q = 1.6×10⁻¹⁹ C) 2×10⁶ m/s বেগে 0.2 T চৌম্বক ক্ষেত্রের সাথে লম্বভাবে প্রবেশ করল। প্রোটনের উপর বল কত ×10⁻¹⁴ N?$j$ and x.source_note = 'engine:HP2.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F = qvB sin90° = 1.6×10⁻¹⁹ × 2×10⁶ × 0.2।
≈ 6.4×10⁻¹⁴ N।

অন্যগুলো কেন নয়:
- **ক:** F = qvB, θ = 90°।
- **গ:** A common slip value — recheck each step.
- **ঘ:** B গুণ বাকি।

> লরেঞ্জ বল বেগের লম্ব, তাই কাজ করে না — গতিশক্তি অপরিবর্তিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রোটন (q = 1.6×10⁻¹⁹ C) 2×10⁶ m/s বেগে 0.2 T চৌম্বক ক্ষেত্রের সাথে লম্বভাবে প্রবেশ করল। প্রোটনের উপর বল কত ×10⁻¹⁴ N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6.4"},{"key":"b","text":"32"},{"key":"c","text":"12.8"},{"key":"d","text":"3.2"}]$j$::jsonb, 'engine:HP2.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি প্রোটন (q = 1.6×10⁻¹⁹ C) 2×10⁶ m/s বেগে 0.2 T চৌম্বক ক্ষেত্রের সাথে লম্বভাবে প্রবেশ করল। প্রোটনের উপর বল কত ×10⁻¹⁴ N?$j$ and x.source_note = 'engine:HP2.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F = qvB sin90° = 1.6×10⁻¹⁹ × 2×10⁶ × 0.2।
≈ 6.4×10⁻¹⁴ N।

অন্যগুলো কেন নয়:
- **খ:** B গুণ বাকি।
- **গ:** A common slip value — recheck each step.
- **ঘ:** F = qvB, θ = 90°।

> লরেঞ্জ বল বেগের লম্ব, তাই কাজ করে না — গতিশক্তি অপরিবর্তিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রোটন (q = 1.6×10⁻¹⁹ C) 5×10⁶ m/s বেগে 0.1 T চৌম্বক ক্ষেত্রের সাথে লম্বভাবে প্রবেশ করল। প্রোটনের উপর বল কত ×10⁻¹⁴ N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"80"},{"key":"c","text":"4"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:HP2.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি প্রোটন (q = 1.6×10⁻¹⁹ C) 5×10⁶ m/s বেগে 0.1 T চৌম্বক ক্ষেত্রের সাথে লম্বভাবে প্রবেশ করল। প্রোটনের উপর বল কত ×10⁻¹⁴ N?$j$ and x.source_note = 'engine:HP2.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F = qvB sin90° = 1.6×10⁻¹⁹ × 5×10⁶ × 0.1।
≈ 8×10⁻¹⁴ N।

অন্যগুলো কেন নয়:
- **খ:** B গুণ বাকি।
- **গ:** F = qvB, θ = 90°।
- **ঘ:** A common slip value — recheck each step.

> লরেঞ্জ বল বেগের লম্ব, তাই কাজ করে না — গতিশক্তি অপরিবর্তিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রোটন (q = 1.6×10⁻¹⁹ C) 1×10⁶ m/s বেগে 0.1 T চৌম্বক ক্ষেত্রের সাথে লম্বভাবে প্রবেশ করল। প্রোটনের উপর বল কত ×10⁻¹⁴ N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.8"},{"key":"b","text":"3.2"},{"key":"c","text":"16"},{"key":"d","text":"1.6"}]$j$::jsonb, 'engine:HP2.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি প্রোটন (q = 1.6×10⁻¹⁹ C) 1×10⁶ m/s বেগে 0.1 T চৌম্বক ক্ষেত্রের সাথে লম্বভাবে প্রবেশ করল। প্রোটনের উপর বল কত ×10⁻¹⁴ N?$j$ and x.source_note = 'engine:HP2.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F = qvB sin90° = 1.6×10⁻¹⁹ × 1×10⁶ × 0.1।
≈ 1.6×10⁻¹⁴ N।

অন্যগুলো কেন নয়:
- **ক:** F = qvB, θ = 90°।
- **খ:** A common slip value — recheck each step.
- **গ:** B গুণ বাকি।

> লরেঞ্জ বল বেগের লম্ব, তাই কাজ করে না — গতিশক্তি অপরিবর্তিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রোটন (q = 1.6×10⁻¹⁹ C) 5×10⁶ m/s বেগে 0.1 T চৌম্বক ক্ষেত্রের সাথে লম্বভাবে প্রবেশ করল। প্রোটনের উপর বল কত ×10⁻¹⁴ N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"4"},{"key":"c","text":"80"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HP2.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি প্রোটন (q = 1.6×10⁻¹⁹ C) 5×10⁶ m/s বেগে 0.1 T চৌম্বক ক্ষেত্রের সাথে লম্বভাবে প্রবেশ করল। প্রোটনের উপর বল কত ×10⁻¹⁴ N?$j$ and x.source_note = 'engine:HP2.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F = qvB sin90° = 1.6×10⁻¹⁹ × 5×10⁶ × 0.1।
≈ 8×10⁻¹⁴ N।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** F = qvB, θ = 90°।
- **গ:** B গুণ বাকি।

> লরেঞ্জ বল বেগের লম্ব, তাই কাজ করে না — গতিশক্তি অপরিবর্তিত।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.4.3.t002', pg_temp.tid('phy2', 4, 3), 'template', 3, 'board', 'bn', $j${"kind":"template","id":"HP2.4.3.t002","topic":3,"level":3,"vars":{"v":{"set":[1,2,4]},"B":{"set":[0.1,0.2,0.5]}},"variants":[{"stems":["একটি প্রোটন {v}×10⁶ m/s বেগে {B} T সুষম চৌম্বক ক্ষেত্রের লম্বভাবে প্রবেশ করে বৃত্তপথে ঘোরে। বৃত্তের ব্যাসার্ধ কত cm? (m = 1.67×10⁻²⁷ kg, q = 1.6×10⁻¹⁹ C)"],"answer":"1.67e-27*v*1e6/(1.6e-19*B)*100","format":"r2","positive":true,"distractors":[{"expr":"1.67e-27*v*1e6/(1.6e-19*B)","why":"m → cm।"},{"expr":"1.6e-19*B/(1.67e-27*v*1e6)","why":"r = mv/qB।"},{"expr":"1.67e-27*v*1e6*1.6e-19*B","why":"ভাগ হবে।"}],"solution":["r = mv/(qB) = 1.67×10⁻²⁷ × {v}×10⁶/(1.6×10⁻¹⁹ × {B})।","≈ {=1.67e-27*v*1e6/(1.6e-19*B)*100|r2} cm।"],"unit":"cm"}],"concept":["চৌম্বক বল কেন্দ্রমুখী বল যোগায়: qvB = mv²/r।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রোটন 1×10⁶ m/s বেগে 0.2 T সুষম চৌম্বক ক্ষেত্রের লম্বভাবে প্রবেশ করে বৃত্তপথে ঘোরে। বৃত্তের ব্যাসার্ধ কত cm? (m = 1.67×10⁻²⁷ kg, q = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"0.05 cm"},{"key":"b","text":"5.22 cm"},{"key":"c","text":"10.44 cm"},{"key":"d","text":"19.16 cm"}]$j$::jsonb, 'engine:HP2.4.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি প্রোটন 1×10⁶ m/s বেগে 0.2 T সুষম চৌম্বক ক্ষেত্রের লম্বভাবে প্রবেশ করে বৃত্তপথে ঘোরে। বৃত্তের ব্যাসার্ধ কত cm? (m = 1.67×10⁻²⁷ kg, q = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:HP2.4.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$r = mv/(qB) = 1.67×10⁻²⁷ × 1×10⁶/(1.6×10⁻¹⁹ × 0.2)।
≈ 5.22 cm।

অন্যগুলো কেন নয়:
- **ক:** m → cm।
- **গ:** A common slip value — recheck each step.
- **ঘ:** r = mv/qB।

> চৌম্বক বল কেন্দ্রমুখী বল যোগায়: qvB = mv²/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রোটন 1×10⁶ m/s বেগে 0.2 T সুষম চৌম্বক ক্ষেত্রের লম্বভাবে প্রবেশ করে বৃত্তপথে ঘোরে। বৃত্তের ব্যাসার্ধ কত cm? (m = 1.67×10⁻²⁷ kg, q = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"5.22 cm"},{"key":"b","text":"10.44 cm"},{"key":"c","text":"19.16 cm"},{"key":"d","text":"0.05 cm"}]$j$::jsonb, 'engine:HP2.4.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি প্রোটন 1×10⁶ m/s বেগে 0.2 T সুষম চৌম্বক ক্ষেত্রের লম্বভাবে প্রবেশ করে বৃত্তপথে ঘোরে। বৃত্তের ব্যাসার্ধ কত cm? (m = 1.67×10⁻²⁷ kg, q = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:HP2.4.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$r = mv/(qB) = 1.67×10⁻²⁷ × 1×10⁶/(1.6×10⁻¹⁹ × 0.2)।
≈ 5.22 cm।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** r = mv/qB।
- **ঘ:** m → cm।

> চৌম্বক বল কেন্দ্রমুখী বল যোগায়: qvB = mv²/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রোটন 2×10⁶ m/s বেগে 0.5 T সুষম চৌম্বক ক্ষেত্রের লম্বভাবে প্রবেশ করে বৃত্তপথে ঘোরে। বৃত্তের ব্যাসার্ধ কত cm? (m = 1.67×10⁻²⁷ kg, q = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"0.04 cm"},{"key":"b","text":"8.35 cm"},{"key":"c","text":"23.95 cm"},{"key":"d","text":"4.18 cm"}]$j$::jsonb, 'engine:HP2.4.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি প্রোটন 2×10⁶ m/s বেগে 0.5 T সুষম চৌম্বক ক্ষেত্রের লম্বভাবে প্রবেশ করে বৃত্তপথে ঘোরে। বৃত্তের ব্যাসার্ধ কত cm? (m = 1.67×10⁻²⁷ kg, q = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:HP2.4.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$r = mv/(qB) = 1.67×10⁻²⁷ × 2×10⁶/(1.6×10⁻¹⁹ × 0.5)।
≈ 4.18 cm।

অন্যগুলো কেন নয়:
- **ক:** m → cm।
- **খ:** A common slip value — recheck each step.
- **গ:** r = mv/qB।

> চৌম্বক বল কেন্দ্রমুখী বল যোগায়: qvB = mv²/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রোটন 4×10⁶ m/s বেগে 0.5 T সুষম চৌম্বক ক্ষেত্রের লম্বভাবে প্রবেশ করে বৃত্তপথে ঘোরে। বৃত্তের ব্যাসার্ধ কত cm? (m = 1.67×10⁻²⁷ kg, q = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"16.7 cm"},{"key":"b","text":"11.98 cm"},{"key":"c","text":"0.08 cm"},{"key":"d","text":"8.35 cm"}]$j$::jsonb, 'engine:HP2.4.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি প্রোটন 4×10⁶ m/s বেগে 0.5 T সুষম চৌম্বক ক্ষেত্রের লম্বভাবে প্রবেশ করে বৃত্তপথে ঘোরে। বৃত্তের ব্যাসার্ধ কত cm? (m = 1.67×10⁻²⁷ kg, q = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:HP2.4.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$r = mv/(qB) = 1.67×10⁻²⁷ × 4×10⁶/(1.6×10⁻¹⁹ × 0.5)।
≈ 8.35 cm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** r = mv/qB।
- **গ:** m → cm।

> চৌম্বক বল কেন্দ্রমুখী বল যোগায়: qvB = mv²/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রোটন 2×10⁶ m/s বেগে 0.5 T সুষম চৌম্বক ক্ষেত্রের লম্বভাবে প্রবেশ করে বৃত্তপথে ঘোরে। বৃত্তের ব্যাসার্ধ কত cm? (m = 1.67×10⁻²⁷ kg, q = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"0.04 cm"},{"key":"b","text":"8.35 cm"},{"key":"c","text":"4.18 cm"},{"key":"d","text":"23.95 cm"}]$j$::jsonb, 'engine:HP2.4.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি প্রোটন 2×10⁶ m/s বেগে 0.5 T সুষম চৌম্বক ক্ষেত্রের লম্বভাবে প্রবেশ করে বৃত্তপথে ঘোরে। বৃত্তের ব্যাসার্ধ কত cm? (m = 1.67×10⁻²⁷ kg, q = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:HP2.4.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$r = mv/(qB) = 1.67×10⁻²⁷ × 2×10⁶/(1.6×10⁻¹⁹ × 0.5)।
≈ 4.18 cm।

অন্যগুলো কেন নয়:
- **ক:** m → cm।
- **খ:** A common slip value — recheck each step.
- **ঘ:** r = mv/qB।

> চৌম্বক বল কেন্দ্রমুখী বল যোগায়: qvB = mv²/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রোটন 4×10⁶ m/s বেগে 0.5 T সুষম চৌম্বক ক্ষেত্রের লম্বভাবে প্রবেশ করে বৃত্তপথে ঘোরে। বৃত্তের ব্যাসার্ধ কত cm? (m = 1.67×10⁻²⁷ kg, q = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"16.7 cm"},{"key":"b","text":"8.35 cm"},{"key":"c","text":"0.08 cm"},{"key":"d","text":"11.98 cm"}]$j$::jsonb, 'engine:HP2.4.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি প্রোটন 4×10⁶ m/s বেগে 0.5 T সুষম চৌম্বক ক্ষেত্রের লম্বভাবে প্রবেশ করে বৃত্তপথে ঘোরে। বৃত্তের ব্যাসার্ধ কত cm? (m = 1.67×10⁻²⁷ kg, q = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:HP2.4.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$r = mv/(qB) = 1.67×10⁻²⁷ × 4×10⁶/(1.6×10⁻¹⁹ × 0.5)।
≈ 8.35 cm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** m → cm।
- **ঘ:** r = mv/qB।

> চৌম্বক বল কেন্দ্রমুখী বল যোগায়: qvB = mv²/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রোটন 4×10⁶ m/s বেগে 0.1 T সুষম চৌম্বক ক্ষেত্রের লম্বভাবে প্রবেশ করে বৃত্তপথে ঘোরে। বৃত্তের ব্যাসার্ধ কত cm? (m = 1.67×10⁻²⁷ kg, q = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"2.4 cm"},{"key":"b","text":"0.42 cm"},{"key":"c","text":"41.75 cm"},{"key":"d","text":"83.5 cm"}]$j$::jsonb, 'engine:HP2.4.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি প্রোটন 4×10⁶ m/s বেগে 0.1 T সুষম চৌম্বক ক্ষেত্রের লম্বভাবে প্রবেশ করে বৃত্তপথে ঘোরে। বৃত্তের ব্যাসার্ধ কত cm? (m = 1.67×10⁻²⁷ kg, q = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:HP2.4.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$r = mv/(qB) = 1.67×10⁻²⁷ × 4×10⁶/(1.6×10⁻¹⁹ × 0.1)।
≈ 41.75 cm।

অন্যগুলো কেন নয়:
- **ক:** r = mv/qB।
- **খ:** m → cm।
- **ঘ:** A common slip value — recheck each step.

> চৌম্বক বল কেন্দ্রমুখী বল যোগায়: qvB = mv²/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রোটন 1×10⁶ m/s বেগে 0.1 T সুষম চৌম্বক ক্ষেত্রের লম্বভাবে প্রবেশ করে বৃত্তপথে ঘোরে। বৃত্তের ব্যাসার্ধ কত cm? (m = 1.67×10⁻²⁷ kg, q = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"20.88 cm"},{"key":"b","text":"10.44 cm"},{"key":"c","text":"9.58 cm"},{"key":"d","text":"0.1 cm"}]$j$::jsonb, 'engine:HP2.4.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি প্রোটন 1×10⁶ m/s বেগে 0.1 T সুষম চৌম্বক ক্ষেত্রের লম্বভাবে প্রবেশ করে বৃত্তপথে ঘোরে। বৃত্তের ব্যাসার্ধ কত cm? (m = 1.67×10⁻²⁷ kg, q = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:HP2.4.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$r = mv/(qB) = 1.67×10⁻²⁷ × 1×10⁶/(1.6×10⁻¹⁹ × 0.1)।
≈ 10.44 cm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** r = mv/qB।
- **ঘ:** m → cm।

> চৌম্বক বল কেন্দ্রমুখী বল যোগায়: qvB = mv²/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রোটন 4×10⁶ m/s বেগে 0.5 T সুষম চৌম্বক ক্ষেত্রের লম্বভাবে প্রবেশ করে বৃত্তপথে ঘোরে। বৃত্তের ব্যাসার্ধ কত cm? (m = 1.67×10⁻²⁷ kg, q = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"16.7 cm"},{"key":"b","text":"8.35 cm"},{"key":"c","text":"11.98 cm"},{"key":"d","text":"0.08 cm"}]$j$::jsonb, 'engine:HP2.4.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি প্রোটন 4×10⁶ m/s বেগে 0.5 T সুষম চৌম্বক ক্ষেত্রের লম্বভাবে প্রবেশ করে বৃত্তপথে ঘোরে। বৃত্তের ব্যাসার্ধ কত cm? (m = 1.67×10⁻²⁷ kg, q = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:HP2.4.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$r = mv/(qB) = 1.67×10⁻²⁷ × 4×10⁶/(1.6×10⁻¹⁹ × 0.5)।
≈ 8.35 cm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** r = mv/qB।
- **ঘ:** m → cm।

> চৌম্বক বল কেন্দ্রমুখী বল যোগায়: qvB = mv²/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রোটন 4×10⁶ m/s বেগে 0.2 T সুষম চৌম্বক ক্ষেত্রের লম্বভাবে প্রবেশ করে বৃত্তপথে ঘোরে। বৃত্তের ব্যাসার্ধ কত cm? (m = 1.67×10⁻²⁷ kg, q = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"4.79 cm"},{"key":"b","text":"20.88 cm"},{"key":"c","text":"41.75 cm"},{"key":"d","text":"0.21 cm"}]$j$::jsonb, 'engine:HP2.4.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি প্রোটন 4×10⁶ m/s বেগে 0.2 T সুষম চৌম্বক ক্ষেত্রের লম্বভাবে প্রবেশ করে বৃত্তপথে ঘোরে। বৃত্তের ব্যাসার্ধ কত cm? (m = 1.67×10⁻²⁷ kg, q = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:HP2.4.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$r = mv/(qB) = 1.67×10⁻²⁷ × 4×10⁶/(1.6×10⁻¹⁹ × 0.2)।
≈ 20.88 cm।

অন্যগুলো কেন নয়:
- **ক:** r = mv/qB।
- **গ:** A common slip value — recheck each step.
- **ঘ:** m → cm।

> চৌম্বক বল কেন্দ্রমুখী বল যোগায়: qvB = mv²/r।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.4.4.t001', pg_temp.tid('phy2', 4, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.4.4.t001","topic":4,"level":2,"vars":{"I":{"set":[2,5,10]},"L":{"set":[0.2,0.5,1]},"B":{"set":[0.2,0.4,0.5]}},"variants":[{"stems":["{L} m লম্বা একটি তারে {I} A প্রবাহ চলছে এবং তারটি {B} T চৌম্বক ক্ষেত্রের সাথে লম্বভাবে আছে। তারের উপর বল কত N?"],"answer":"I*L*B","format":"r2","positive":true,"distractors":[{"expr":"I*B","why":"দৈর্ঘ্য গুণ।"},{"expr":"I*L*B/2","why":"sin90° = 1।"},{"expr":"L*B/I","why":"F = BIL।"}],"solution":["F = BIL sinθ = {B} × {I} × {L}।","= {=I*L*B|r2} N।"],"unit":"N"}],"concept":["প্রবাহ ও ক্ষেত্র সমান্তরাল হলে বল শূন্য।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 m লম্বা একটি তারে 5 A প্রবাহ চলছে এবং তারটি 0.2 T চৌম্বক ক্ষেত্রের সাথে লম্বভাবে আছে। তারের উপর বল কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.25 N"},{"key":"b","text":"1 N"},{"key":"c","text":"0.5 N"},{"key":"d","text":"0.02 N"}]$j$::jsonb, 'engine:HP2.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 4) and not exists (select 1 from questions x where x.body = $j$0.5 m লম্বা একটি তারে 5 A প্রবাহ চলছে এবং তারটি 0.2 T চৌম্বক ক্ষেত্রের সাথে লম্বভাবে আছে। তারের উপর বল কত N?$j$ and x.source_note = 'engine:HP2.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$F = BIL sinθ = 0.2 × 5 × 0.5।
= 0.5 N।

অন্যগুলো কেন নয়:
- **ক:** sin90° = 1।
- **খ:** দৈর্ঘ্য গুণ।
- **ঘ:** F = BIL।

> প্রবাহ ও ক্ষেত্র সমান্তরাল হলে বল শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.2 m লম্বা একটি তারে 10 A প্রবাহ চলছে এবং তারটি 0.4 T চৌম্বক ক্ষেত্রের সাথে লম্বভাবে আছে। তারের উপর বল কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 N"},{"key":"b","text":"0.01 N"},{"key":"c","text":"0.8 N"},{"key":"d","text":"0.4 N"}]$j$::jsonb, 'engine:HP2.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 4) and not exists (select 1 from questions x where x.body = $j$0.2 m লম্বা একটি তারে 10 A প্রবাহ চলছে এবং তারটি 0.4 T চৌম্বক ক্ষেত্রের সাথে লম্বভাবে আছে। তারের উপর বল কত N?$j$ and x.source_note = 'engine:HP2.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$F = BIL sinθ = 0.4 × 10 × 0.2।
= 0.8 N।

অন্যগুলো কেন নয়:
- **ক:** দৈর্ঘ্য গুণ।
- **খ:** F = BIL।
- **ঘ:** sin90° = 1।

> প্রবাহ ও ক্ষেত্র সমান্তরাল হলে বল শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 m লম্বা একটি তারে 2 A প্রবাহ চলছে এবং তারটি 0.2 T চৌম্বক ক্ষেত্রের সাথে লম্বভাবে আছে। তারের উপর বল কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.8 N"},{"key":"b","text":"0.4 N"},{"key":"c","text":"0.2 N"},{"key":"d","text":"0.1 N"}]$j$::jsonb, 'engine:HP2.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 4) and not exists (select 1 from questions x where x.body = $j$1 m লম্বা একটি তারে 2 A প্রবাহ চলছে এবং তারটি 0.2 T চৌম্বক ক্ষেত্রের সাথে লম্বভাবে আছে। তারের উপর বল কত N?$j$ and x.source_note = 'engine:HP2.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F = BIL sinθ = 0.2 × 2 × 1।
= 0.4 N।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** sin90° = 1।
- **ঘ:** F = BIL।

> প্রবাহ ও ক্ষেত্র সমান্তরাল হলে বল শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 m লম্বা একটি তারে 2 A প্রবাহ চলছে এবং তারটি 0.2 T চৌম্বক ক্ষেত্রের সাথে লম্বভাবে আছে। তারের উপর বল কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.05 N"},{"key":"b","text":"0.1 N"},{"key":"c","text":"0.2 N"},{"key":"d","text":"0.4 N"}]$j$::jsonb, 'engine:HP2.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 4) and not exists (select 1 from questions x where x.body = $j$0.5 m লম্বা একটি তারে 2 A প্রবাহ চলছে এবং তারটি 0.2 T চৌম্বক ক্ষেত্রের সাথে লম্বভাবে আছে। তারের উপর বল কত N?$j$ and x.source_note = 'engine:HP2.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$F = BIL sinθ = 0.2 × 2 × 0.5।
= 0.2 N।

অন্যগুলো কেন নয়:
- **ক:** F = BIL।
- **খ:** sin90° = 1।
- **ঘ:** দৈর্ঘ্য গুণ।

> প্রবাহ ও ক্ষেত্র সমান্তরাল হলে বল শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.2 m লম্বা একটি তারে 5 A প্রবাহ চলছে এবং তারটি 0.4 T চৌম্বক ক্ষেত্রের সাথে লম্বভাবে আছে। তারের উপর বল কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.2 N"},{"key":"b","text":"2 N"},{"key":"c","text":"0.02 N"},{"key":"d","text":"0.4 N"}]$j$::jsonb, 'engine:HP2.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 4) and not exists (select 1 from questions x where x.body = $j$0.2 m লম্বা একটি তারে 5 A প্রবাহ চলছে এবং তারটি 0.4 T চৌম্বক ক্ষেত্রের সাথে লম্বভাবে আছে। তারের উপর বল কত N?$j$ and x.source_note = 'engine:HP2.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F = BIL sinθ = 0.4 × 5 × 0.2।
= 0.4 N।

অন্যগুলো কেন নয়:
- **ক:** sin90° = 1।
- **খ:** দৈর্ঘ্য গুণ।
- **গ:** F = BIL।

> প্রবাহ ও ক্ষেত্র সমান্তরাল হলে বল শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 m লম্বা একটি তারে 2 A প্রবাহ চলছে এবং তারটি 0.2 T চৌম্বক ক্ষেত্রের সাথে লম্বভাবে আছে। তারের উপর বল কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.1 N"},{"key":"b","text":"0.2 N"},{"key":"c","text":"0.05 N"},{"key":"d","text":"0.4 N"}]$j$::jsonb, 'engine:HP2.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 4) and not exists (select 1 from questions x where x.body = $j$0.5 m লম্বা একটি তারে 2 A প্রবাহ চলছে এবং তারটি 0.2 T চৌম্বক ক্ষেত্রের সাথে লম্বভাবে আছে। তারের উপর বল কত N?$j$ and x.source_note = 'engine:HP2.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F = BIL sinθ = 0.2 × 2 × 0.5।
= 0.2 N।

অন্যগুলো কেন নয়:
- **ক:** sin90° = 1।
- **গ:** F = BIL।
- **ঘ:** দৈর্ঘ্য গুণ।

> প্রবাহ ও ক্ষেত্র সমান্তরাল হলে বল শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 m লম্বা একটি তারে 10 A প্রবাহ চলছে এবং তারটি 0.5 T চৌম্বক ক্ষেত্রের সাথে লম্বভাবে আছে। তারের উপর বল কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.5 N"},{"key":"b","text":"0.03 N"},{"key":"c","text":"5 N"},{"key":"d","text":"1.25 N"}]$j$::jsonb, 'engine:HP2.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 4) and not exists (select 1 from questions x where x.body = $j$0.5 m লম্বা একটি তারে 10 A প্রবাহ চলছে এবং তারটি 0.5 T চৌম্বক ক্ষেত্রের সাথে লম্বভাবে আছে। তারের উপর বল কত N?$j$ and x.source_note = 'engine:HP2.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F = BIL sinθ = 0.5 × 10 × 0.5।
= 2.5 N।

অন্যগুলো কেন নয়:
- **খ:** F = BIL।
- **গ:** দৈর্ঘ্য গুণ।
- **ঘ:** sin90° = 1।

> প্রবাহ ও ক্ষেত্র সমান্তরাল হলে বল শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.2 m লম্বা একটি তারে 2 A প্রবাহ চলছে এবং তারটি 0.5 T চৌম্বক ক্ষেত্রের সাথে লম্বভাবে আছে। তারের উপর বল কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 N"},{"key":"b","text":"0.05 N"},{"key":"c","text":"0.1 N"},{"key":"d","text":"0.2 N"}]$j$::jsonb, 'engine:HP2.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 4) and not exists (select 1 from questions x where x.body = $j$0.2 m লম্বা একটি তারে 2 A প্রবাহ চলছে এবং তারটি 0.5 T চৌম্বক ক্ষেত্রের সাথে লম্বভাবে আছে। তারের উপর বল কত N?$j$ and x.source_note = 'engine:HP2.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F = BIL sinθ = 0.5 × 2 × 0.2।
= 0.2 N।

অন্যগুলো কেন নয়:
- **ক:** দৈর্ঘ্য গুণ।
- **খ:** F = BIL।
- **গ:** sin90° = 1।

> প্রবাহ ও ক্ষেত্র সমান্তরাল হলে বল শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 m লম্বা একটি তারে 2 A প্রবাহ চলছে এবং তারটি 0.4 T চৌম্বক ক্ষেত্রের সাথে লম্বভাবে আছে। তারের উপর বল কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.4 N"},{"key":"b","text":"0.2 N"},{"key":"c","text":"1.6 N"},{"key":"d","text":"0.8 N"}]$j$::jsonb, 'engine:HP2.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 4) and not exists (select 1 from questions x where x.body = $j$1 m লম্বা একটি তারে 2 A প্রবাহ চলছে এবং তারটি 0.4 T চৌম্বক ক্ষেত্রের সাথে লম্বভাবে আছে। তারের উপর বল কত N?$j$ and x.source_note = 'engine:HP2.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F = BIL sinθ = 0.4 × 2 × 1।
= 0.8 N।

অন্যগুলো কেন নয়:
- **ক:** sin90° = 1।
- **খ:** F = BIL।
- **গ:** A common slip value — recheck each step.

> প্রবাহ ও ক্ষেত্র সমান্তরাল হলে বল শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.2 m লম্বা একটি তারে 2 A প্রবাহ চলছে এবং তারটি 0.2 T চৌম্বক ক্ষেত্রের সাথে লম্বভাবে আছে। তারের উপর বল কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.08 N"},{"key":"b","text":"0.02 N"},{"key":"c","text":"0.4 N"},{"key":"d","text":"0.04 N"}]$j$::jsonb, 'engine:HP2.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 4) and not exists (select 1 from questions x where x.body = $j$0.2 m লম্বা একটি তারে 2 A প্রবাহ চলছে এবং তারটি 0.2 T চৌম্বক ক্ষেত্রের সাথে লম্বভাবে আছে। তারের উপর বল কত N?$j$ and x.source_note = 'engine:HP2.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F = BIL sinθ = 0.2 × 2 × 0.2।
= 0.08 N।

অন্যগুলো কেন নয়:
- **খ:** F = BIL।
- **গ:** দৈর্ঘ্য গুণ।
- **ঘ:** sin90° = 1।

> প্রবাহ ও ক্ষেত্র সমান্তরাল হলে বল শূন্য।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.4.4.t002', pg_temp.tid('phy2', 4, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.4.4.t002","topic":4,"level":2,"vars":{"I1":{"set":[2,5,10]},"I2":{"set":[2,4,5]},"d":{"set":[2,5,10]}},"variants":[{"stems":["দুটি দীর্ঘ সমান্তরাল তারে একই দিকে {I1} A ও {I2} A প্রবাহ। তারদ্বয়ের দূরত্ব {d} cm। প্রতি মিটার দৈর্ঘ্যে বল কত ×10⁻⁵ N?"],"answer":"2e-7*I1*I2/(d*1e-2)/1e-5","format":"r2","positive":true,"distractors":[{"expr":"2e-7*I1*I2/d/1e-5","why":"cm → m।"},{"expr":"2e-7*I1*I2/(d*d*1e-4)/1e-5","why":"F/L ∝ 1/d।"},{"expr":"4e-7*I1*I2/(d*1e-2)/1e-5","why":"μ₀/2π = 2×10⁻⁷।"}],"solution":["F/L = μ₀I₁I₂/(2πd) = 2×10⁻⁷ × {I1} × {I2}/({d}×10⁻²)।","≈ {=2e-7*I1*I2/(d*1e-2)/1e-5|r2}×10⁻⁵ N/m (আকর্ষণ)।"]}],"concept":["একমুখী প্রবাহে আকর্ষণ, বিপরীতমুখী প্রবাহে বিকর্ষণ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি দীর্ঘ সমান্তরাল তারে একই দিকে 10 A ও 2 A প্রবাহ। তারদ্বয়ের দূরত্ব 5 cm। প্রতি মিটার দৈর্ঘ্যে বল কত ×10⁻⁵ N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"160"},{"key":"b","text":"0.08"},{"key":"c","text":"16"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HP2.4.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 4) and not exists (select 1 from questions x where x.body = $j$দুটি দীর্ঘ সমান্তরাল তারে একই দিকে 10 A ও 2 A প্রবাহ। তারদ্বয়ের দূরত্ব 5 cm। প্রতি মিটার দৈর্ঘ্যে বল কত ×10⁻⁵ N?$j$ and x.source_note = 'engine:HP2.4.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F/L = μ₀I₁I₂/(2πd) = 2×10⁻⁷ × 10 × 2/(5×10⁻²)।
≈ 8×10⁻⁵ N/m (আকর্ষণ)।

অন্যগুলো কেন নয়:
- **ক:** F/L ∝ 1/d।
- **খ:** cm → m।
- **গ:** μ₀/2π = 2×10⁻⁷।

> একমুখী প্রবাহে আকর্ষণ, বিপরীতমুখী প্রবাহে বিকর্ষণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি দীর্ঘ সমান্তরাল তারে একই দিকে 5 A ও 5 A প্রবাহ। তারদ্বয়ের দূরত্ব 5 cm। প্রতি মিটার দৈর্ঘ্যে বল কত ×10⁻⁵ N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"200"},{"key":"b","text":"0.1"},{"key":"c","text":"20"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:HP2.4.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 4) and not exists (select 1 from questions x where x.body = $j$দুটি দীর্ঘ সমান্তরাল তারে একই দিকে 5 A ও 5 A প্রবাহ। তারদ্বয়ের দূরত্ব 5 cm। প্রতি মিটার দৈর্ঘ্যে বল কত ×10⁻⁵ N?$j$ and x.source_note = 'engine:HP2.4.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F/L = μ₀I₁I₂/(2πd) = 2×10⁻⁷ × 5 × 5/(5×10⁻²)।
≈ 10×10⁻⁵ N/m (আকর্ষণ)।

অন্যগুলো কেন নয়:
- **ক:** F/L ∝ 1/d।
- **খ:** cm → m।
- **গ:** μ₀/2π = 2×10⁻⁷।

> একমুখী প্রবাহে আকর্ষণ, বিপরীতমুখী প্রবাহে বিকর্ষণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি দীর্ঘ সমান্তরাল তারে একই দিকে 10 A ও 5 A প্রবাহ। তারদ্বয়ের দূরত্ব 2 cm। প্রতি মিটার দৈর্ঘ্যে বল কত ×10⁻⁵ N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.5"},{"key":"b","text":"100"},{"key":"c","text":"50"},{"key":"d","text":"2500"}]$j$::jsonb, 'engine:HP2.4.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 4) and not exists (select 1 from questions x where x.body = $j$দুটি দীর্ঘ সমান্তরাল তারে একই দিকে 10 A ও 5 A প্রবাহ। তারদ্বয়ের দূরত্ব 2 cm। প্রতি মিটার দৈর্ঘ্যে বল কত ×10⁻⁵ N?$j$ and x.source_note = 'engine:HP2.4.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$F/L = μ₀I₁I₂/(2πd) = 2×10⁻⁷ × 10 × 5/(2×10⁻²)।
≈ 50×10⁻⁵ N/m (আকর্ষণ)।

অন্যগুলো কেন নয়:
- **ক:** cm → m।
- **খ:** μ₀/2π = 2×10⁻⁷।
- **ঘ:** F/L ∝ 1/d।

> একমুখী প্রবাহে আকর্ষণ, বিপরীতমুখী প্রবাহে বিকর্ষণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি দীর্ঘ সমান্তরাল তারে একই দিকে 5 A ও 2 A প্রবাহ। তারদ্বয়ের দূরত্ব 5 cm। প্রতি মিটার দৈর্ঘ্যে বল কত ×10⁻⁵ N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.04"},{"key":"b","text":"80"},{"key":"c","text":"4"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HP2.4.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 4) and not exists (select 1 from questions x where x.body = $j$দুটি দীর্ঘ সমান্তরাল তারে একই দিকে 5 A ও 2 A প্রবাহ। তারদ্বয়ের দূরত্ব 5 cm। প্রতি মিটার দৈর্ঘ্যে বল কত ×10⁻⁵ N?$j$ and x.source_note = 'engine:HP2.4.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$F/L = μ₀I₁I₂/(2πd) = 2×10⁻⁷ × 5 × 2/(5×10⁻²)।
≈ 4×10⁻⁵ N/m (আকর্ষণ)।

অন্যগুলো কেন নয়:
- **ক:** cm → m।
- **খ:** F/L ∝ 1/d।
- **ঘ:** μ₀/2π = 2×10⁻⁷।

> একমুখী প্রবাহে আকর্ষণ, বিপরীতমুখী প্রবাহে বিকর্ষণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি দীর্ঘ সমান্তরাল তারে একই দিকে 10 A ও 4 A প্রবাহ। তারদ্বয়ের দূরত্ব 5 cm। প্রতি মিটার দৈর্ঘ্যে বল কত ×10⁻⁵ N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"320"},{"key":"b","text":"0.16"},{"key":"c","text":"16"},{"key":"d","text":"32"}]$j$::jsonb, 'engine:HP2.4.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 4) and not exists (select 1 from questions x where x.body = $j$দুটি দীর্ঘ সমান্তরাল তারে একই দিকে 10 A ও 4 A প্রবাহ। তারদ্বয়ের দূরত্ব 5 cm। প্রতি মিটার দৈর্ঘ্যে বল কত ×10⁻⁵ N?$j$ and x.source_note = 'engine:HP2.4.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$F/L = μ₀I₁I₂/(2πd) = 2×10⁻⁷ × 10 × 4/(5×10⁻²)।
≈ 16×10⁻⁵ N/m (আকর্ষণ)।

অন্যগুলো কেন নয়:
- **ক:** F/L ∝ 1/d।
- **খ:** cm → m।
- **ঘ:** μ₀/2π = 2×10⁻⁷।

> একমুখী প্রবাহে আকর্ষণ, বিপরীতমুখী প্রবাহে বিকর্ষণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি দীর্ঘ সমান্তরাল তারে একই দিকে 10 A ও 4 A প্রবাহ। তারদ্বয়ের দূরত্ব 2 cm। প্রতি মিটার দৈর্ঘ্যে বল কত ×10⁻⁵ N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"40"},{"key":"b","text":"80"},{"key":"c","text":"2000"},{"key":"d","text":"0.4"}]$j$::jsonb, 'engine:HP2.4.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 4) and not exists (select 1 from questions x where x.body = $j$দুটি দীর্ঘ সমান্তরাল তারে একই দিকে 10 A ও 4 A প্রবাহ। তারদ্বয়ের দূরত্ব 2 cm। প্রতি মিটার দৈর্ঘ্যে বল কত ×10⁻⁵ N?$j$ and x.source_note = 'engine:HP2.4.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F/L = μ₀I₁I₂/(2πd) = 2×10⁻⁷ × 10 × 4/(2×10⁻²)।
≈ 40×10⁻⁵ N/m (আকর্ষণ)।

অন্যগুলো কেন নয়:
- **খ:** μ₀/2π = 2×10⁻⁷।
- **গ:** F/L ∝ 1/d।
- **ঘ:** cm → m।

> একমুখী প্রবাহে আকর্ষণ, বিপরীতমুখী প্রবাহে বিকর্ষণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি দীর্ঘ সমান্তরাল তারে একই দিকে 10 A ও 4 A প্রবাহ। তারদ্বয়ের দূরত্ব 2 cm। প্রতি মিটার দৈর্ঘ্যে বল কত ×10⁻⁵ N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"40"},{"key":"b","text":"0.4"},{"key":"c","text":"80"},{"key":"d","text":"2000"}]$j$::jsonb, 'engine:HP2.4.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 4) and not exists (select 1 from questions x where x.body = $j$দুটি দীর্ঘ সমান্তরাল তারে একই দিকে 10 A ও 4 A প্রবাহ। তারদ্বয়ের দূরত্ব 2 cm। প্রতি মিটার দৈর্ঘ্যে বল কত ×10⁻⁵ N?$j$ and x.source_note = 'engine:HP2.4.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F/L = μ₀I₁I₂/(2πd) = 2×10⁻⁷ × 10 × 4/(2×10⁻²)।
≈ 40×10⁻⁵ N/m (আকর্ষণ)।

অন্যগুলো কেন নয়:
- **খ:** cm → m।
- **গ:** μ₀/2π = 2×10⁻⁷।
- **ঘ:** F/L ∝ 1/d।

> একমুখী প্রবাহে আকর্ষণ, বিপরীতমুখী প্রবাহে বিকর্ষণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি দীর্ঘ সমান্তরাল তারে একই দিকে 5 A ও 5 A প্রবাহ। তারদ্বয়ের দূরত্ব 5 cm। প্রতি মিটার দৈর্ঘ্যে বল কত ×10⁻⁵ N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"0.1"},{"key":"c","text":"200"},{"key":"d","text":"20"}]$j$::jsonb, 'engine:HP2.4.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 4) and not exists (select 1 from questions x where x.body = $j$দুটি দীর্ঘ সমান্তরাল তারে একই দিকে 5 A ও 5 A প্রবাহ। তারদ্বয়ের দূরত্ব 5 cm। প্রতি মিটার দৈর্ঘ্যে বল কত ×10⁻⁵ N?$j$ and x.source_note = 'engine:HP2.4.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F/L = μ₀I₁I₂/(2πd) = 2×10⁻⁷ × 5 × 5/(5×10⁻²)।
≈ 10×10⁻⁵ N/m (আকর্ষণ)।

অন্যগুলো কেন নয়:
- **খ:** cm → m।
- **গ:** F/L ∝ 1/d।
- **ঘ:** μ₀/2π = 2×10⁻⁷।

> একমুখী প্রবাহে আকর্ষণ, বিপরীতমুখী প্রবাহে বিকর্ষণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি দীর্ঘ সমান্তরাল তারে একই দিকে 10 A ও 4 A প্রবাহ। তারদ্বয়ের দূরত্ব 5 cm। প্রতি মিটার দৈর্ঘ্যে বল কত ×10⁻⁵ N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.16"},{"key":"b","text":"320"},{"key":"c","text":"32"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:HP2.4.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 4) and not exists (select 1 from questions x where x.body = $j$দুটি দীর্ঘ সমান্তরাল তারে একই দিকে 10 A ও 4 A প্রবাহ। তারদ্বয়ের দূরত্ব 5 cm। প্রতি মিটার দৈর্ঘ্যে বল কত ×10⁻⁵ N?$j$ and x.source_note = 'engine:HP2.4.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F/L = μ₀I₁I₂/(2πd) = 2×10⁻⁷ × 10 × 4/(5×10⁻²)।
≈ 16×10⁻⁵ N/m (আকর্ষণ)।

অন্যগুলো কেন নয়:
- **ক:** cm → m।
- **খ:** F/L ∝ 1/d।
- **গ:** μ₀/2π = 2×10⁻⁷।

> একমুখী প্রবাহে আকর্ষণ, বিপরীতমুখী প্রবাহে বিকর্ষণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি দীর্ঘ সমান্তরাল তারে একই দিকে 10 A ও 4 A প্রবাহ। তারদ্বয়ের দূরত্ব 5 cm। প্রতি মিটার দৈর্ঘ্যে বল কত ×10⁻⁵ N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"320"},{"key":"b","text":"32"},{"key":"c","text":"16"},{"key":"d","text":"0.16"}]$j$::jsonb, 'engine:HP2.4.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 4) and not exists (select 1 from questions x where x.body = $j$দুটি দীর্ঘ সমান্তরাল তারে একই দিকে 10 A ও 4 A প্রবাহ। তারদ্বয়ের দূরত্ব 5 cm। প্রতি মিটার দৈর্ঘ্যে বল কত ×10⁻⁵ N?$j$ and x.source_note = 'engine:HP2.4.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$F/L = μ₀I₁I₂/(2πd) = 2×10⁻⁷ × 10 × 4/(5×10⁻²)।
≈ 16×10⁻⁵ N/m (আকর্ষণ)।

অন্যগুলো কেন নয়:
- **ক:** F/L ∝ 1/d।
- **খ:** μ₀/2π = 2×10⁻⁷।
- **ঘ:** cm → m।

> একমুখী প্রবাহে আকর্ষণ, বিপরীতমুখী প্রবাহে বিকর্ষণ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.4.5.t001', pg_temp.tid('phy2', 4, 5), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.4.5.t001","topic":5,"level":2,"vars":{"G":{"set":[10,20,50,100]},"Ig":{"set":[1,2,5]},"I":{"set":[1,2,5]}},"variants":[{"stems":["{G} Ω রোধের একটি গ্যালভানোমিটার {Ig} mA প্রবাহে পূর্ণ বিক্ষেপ দেয়। একে {I} A পাল্লার অ্যামিটারে রূপান্তর করতে কত Ω শান্ট লাগবে?"],"answer":"Ig*1e-3*G/(I - Ig*1e-3)","format":"sig3","positive":true,"distractors":[{"expr":"Ig*1e-3*G/I","why":"শান্টে প্রবাহ I − Ig।"},{"expr":"G*(I/(Ig*1e-3) - 1)","why":"এটা ভোল্টমিটারের শ্রেণি রোধের মতো।"},{"expr":"Ig*G/(I - Ig)","why":"mA → A।"}],"solution":["S = IgG/(I − Ig) = {Ig}×10⁻³ × {G}/({I} − {Ig}×10⁻³)।","≈ {=Ig*1e-3*G/(I-Ig*1e-3)|sig3} Ω।"],"unit":"Ω"}],"concept":["অ্যামিটার = গ্যালভানোমিটার + সমান্তরালে ক্ষুদ্র শান্ট।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 Ω রোধের একটি গ্যালভানোমিটার 1 mA প্রবাহে পূর্ণ বিক্ষেপ দেয়। একে 1 A পাল্লার অ্যামিটারে রূপান্তর করতে কত Ω শান্ট লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.01 Ω"},{"key":"b","text":"0.04 Ω"},{"key":"c","text":"0.02 Ω"},{"key":"d","text":"20000 Ω"}]$j$::jsonb, 'engine:HP2.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 5) and not exists (select 1 from questions x where x.body = $j$20 Ω রোধের একটি গ্যালভানোমিটার 1 mA প্রবাহে পূর্ণ বিক্ষেপ দেয়। একে 1 A পাল্লার অ্যামিটারে রূপান্তর করতে কত Ω শান্ট লাগবে?$j$ and x.source_note = 'engine:HP2.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$S = IgG/(I − Ig) = 1×10⁻³ × 20/(1 − 1×10⁻³)।
≈ 0.02 Ω।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **ঘ:** এটা ভোল্টমিটারের শ্রেণি রোধের মতো।

> অ্যামিটার = গ্যালভানোমিটার + সমান্তরালে ক্ষুদ্র শান্ট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 Ω রোধের একটি গ্যালভানোমিটার 5 mA প্রবাহে পূর্ণ বিক্ষেপ দেয়। একে 2 A পাল্লার অ্যামিটারে রূপান্তর করতে কত Ω শান্ট লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20000 Ω"},{"key":"b","text":"0.125 Ω"},{"key":"c","text":"0.0627 Ω"},{"key":"d","text":"0.251 Ω"}]$j$::jsonb, 'engine:HP2.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 5) and not exists (select 1 from questions x where x.body = $j$50 Ω রোধের একটি গ্যালভানোমিটার 5 mA প্রবাহে পূর্ণ বিক্ষেপ দেয়। একে 2 A পাল্লার অ্যামিটারে রূপান্তর করতে কত Ω শান্ট লাগবে?$j$ and x.source_note = 'engine:HP2.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$S = IgG/(I − Ig) = 5×10⁻³ × 50/(2 − 5×10⁻³)।
≈ 0.125 Ω।

অন্যগুলো কেন নয়:
- **ক:** এটা ভোল্টমিটারের শ্রেণি রোধের মতো।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> অ্যামিটার = গ্যালভানোমিটার + সমান্তরালে ক্ষুদ্র শান্ট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 Ω রোধের একটি গ্যালভানোমিটার 1 mA প্রবাহে পূর্ণ বিক্ষেপ দেয়। একে 1 A পাল্লার অ্যামিটারে রূপান্তর করতে কত Ω শান্ট লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"99900 Ω"},{"key":"b","text":"0.1 Ω"},{"key":"c","text":"0.2 Ω"},{"key":"d","text":"0.0501 Ω"}]$j$::jsonb, 'engine:HP2.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 5) and not exists (select 1 from questions x where x.body = $j$100 Ω রোধের একটি গ্যালভানোমিটার 1 mA প্রবাহে পূর্ণ বিক্ষেপ দেয়। একে 1 A পাল্লার অ্যামিটারে রূপান্তর করতে কত Ω শান্ট লাগবে?$j$ and x.source_note = 'engine:HP2.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$S = IgG/(I − Ig) = 1×10⁻³ × 100/(1 − 1×10⁻³)।
≈ 0.1 Ω।

অন্যগুলো কেন নয়:
- **ক:** এটা ভোল্টমিটারের শ্রেণি রোধের মতো।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> অ্যামিটার = গ্যালভানোমিটার + সমান্তরালে ক্ষুদ্র শান্ট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 Ω রোধের একটি গ্যালভানোমিটার 2 mA প্রবাহে পূর্ণ বিক্ষেপ দেয়। একে 1 A পাল্লার অ্যামিটারে রূপান্তর করতে কত Ω শান্ট লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.401 Ω"},{"key":"b","text":"49900 Ω"},{"key":"c","text":"0.2 Ω"},{"key":"d","text":"0.1 Ω"}]$j$::jsonb, 'engine:HP2.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 5) and not exists (select 1 from questions x where x.body = $j$100 Ω রোধের একটি গ্যালভানোমিটার 2 mA প্রবাহে পূর্ণ বিক্ষেপ দেয়। একে 1 A পাল্লার অ্যামিটারে রূপান্তর করতে কত Ω শান্ট লাগবে?$j$ and x.source_note = 'engine:HP2.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$S = IgG/(I − Ig) = 2×10⁻³ × 100/(1 − 2×10⁻³)।
≈ 0.2 Ω।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** এটা ভোল্টমিটারের শ্রেণি রোধের মতো।
- **ঘ:** A common slip value — recheck each step.

> অ্যামিটার = গ্যালভানোমিটার + সমান্তরালে ক্ষুদ্র শান্ট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 Ω রোধের একটি গ্যালভানোমিটার 2 mA প্রবাহে পূর্ণ বিক্ষেপ দেয়। একে 2 A পাল্লার অ্যামিটারে রূপান্তর করতে কত Ω শান্ট লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.05 Ω"},{"key":"b","text":"0.0501 Ω"},{"key":"c","text":"50000 Ω"},{"key":"d","text":"0.1 Ω"}]$j$::jsonb, 'engine:HP2.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 5) and not exists (select 1 from questions x where x.body = $j$50 Ω রোধের একটি গ্যালভানোমিটার 2 mA প্রবাহে পূর্ণ বিক্ষেপ দেয়। একে 2 A পাল্লার অ্যামিটারে রূপান্তর করতে কত Ω শান্ট লাগবে?$j$ and x.source_note = 'engine:HP2.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$S = IgG/(I − Ig) = 2×10⁻³ × 50/(2 − 2×10⁻³)।
≈ 0.0501 Ω।

অন্যগুলো কেন নয়:
- **ক:** শান্টে প্রবাহ I − Ig।
- **গ:** এটা ভোল্টমিটারের শ্রেণি রোধের মতো।
- **ঘ:** A common slip value — recheck each step.

> অ্যামিটার = গ্যালভানোমিটার + সমান্তরালে ক্ষুদ্র শান্ট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 Ω রোধের একটি গ্যালভানোমিটার 2 mA প্রবাহে পূর্ণ বিক্ষেপ দেয়। একে 5 A পাল্লার অ্যামিটারে রূপান্তর করতে কত Ω শান্ট লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"66.7 Ω"},{"key":"b","text":"0.04 Ω"},{"key":"c","text":"0.08 Ω"},{"key":"d","text":"$2.5\\times10^{5}$ Ω"}]$j$::jsonb, 'engine:HP2.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 5) and not exists (select 1 from questions x where x.body = $j$100 Ω রোধের একটি গ্যালভানোমিটার 2 mA প্রবাহে পূর্ণ বিক্ষেপ দেয়। একে 5 A পাল্লার অ্যামিটারে রূপান্তর করতে কত Ω শান্ট লাগবে?$j$ and x.source_note = 'engine:HP2.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$S = IgG/(I − Ig) = 2×10⁻³ × 100/(5 − 2×10⁻³)।
≈ 0.04 Ω।

অন্যগুলো কেন নয়:
- **ক:** mA → A।
- **গ:** A common slip value — recheck each step.
- **ঘ:** এটা ভোল্টমিটারের শ্রেণি রোধের মতো।

> অ্যামিটার = গ্যালভানোমিটার + সমান্তরালে ক্ষুদ্র শান্ট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 Ω রোধের একটি গ্যালভানোমিটার 1 mA প্রবাহে পূর্ণ বিক্ষেপ দেয়। একে 1 A পাল্লার অ্যামিটারে রূপান্তর করতে কত Ω শান্ট লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50000 Ω"},{"key":"b","text":"0.05 Ω"},{"key":"c","text":"0.0501 Ω"},{"key":"d","text":"0.1 Ω"}]$j$::jsonb, 'engine:HP2.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 5) and not exists (select 1 from questions x where x.body = $j$50 Ω রোধের একটি গ্যালভানোমিটার 1 mA প্রবাহে পূর্ণ বিক্ষেপ দেয়। একে 1 A পাল্লার অ্যামিটারে রূপান্তর করতে কত Ω শান্ট লাগবে?$j$ and x.source_note = 'engine:HP2.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$S = IgG/(I − Ig) = 1×10⁻³ × 50/(1 − 1×10⁻³)।
≈ 0.0501 Ω।

অন্যগুলো কেন নয়:
- **ক:** এটা ভোল্টমিটারের শ্রেণি রোধের মতো।
- **খ:** শান্টে প্রবাহ I − Ig।
- **ঘ:** A common slip value — recheck each step.

> অ্যামিটার = গ্যালভানোমিটার + সমান্তরালে ক্ষুদ্র শান্ট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 Ω রোধের একটি গ্যালভানোমিটার 1 mA প্রবাহে পূর্ণ বিক্ষেপ দেয়। একে 5 A পাল্লার অ্যামিটারে রূপান্তর করতে কত Ω শান্ট লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.01 Ω"},{"key":"b","text":"12.5 Ω"},{"key":"c","text":"$2.5\\times10^{5}$ Ω"},{"key":"d","text":"0.02 Ω"}]$j$::jsonb, 'engine:HP2.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 5) and not exists (select 1 from questions x where x.body = $j$50 Ω রোধের একটি গ্যালভানোমিটার 1 mA প্রবাহে পূর্ণ বিক্ষেপ দেয়। একে 5 A পাল্লার অ্যামিটারে রূপান্তর করতে কত Ω শান্ট লাগবে?$j$ and x.source_note = 'engine:HP2.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$S = IgG/(I − Ig) = 1×10⁻³ × 50/(5 − 1×10⁻³)।
≈ 0.01 Ω।

অন্যগুলো কেন নয়:
- **খ:** mA → A।
- **গ:** এটা ভোল্টমিটারের শ্রেণি রোধের মতো।
- **ঘ:** A common slip value — recheck each step.

> অ্যামিটার = গ্যালভানোমিটার + সমান্তরালে ক্ষুদ্র শান্ট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 Ω রোধের একটি গ্যালভানোমিটার 5 mA প্রবাহে পূর্ণ বিক্ষেপ দেয়। একে 2 A পাল্লার অ্যামিটারে রূপান্তর করতে কত Ω শান্ট লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.0251 Ω"},{"key":"b","text":"0.025 Ω"},{"key":"c","text":"3990 Ω"},{"key":"d","text":"0.0501 Ω"}]$j$::jsonb, 'engine:HP2.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 5) and not exists (select 1 from questions x where x.body = $j$10 Ω রোধের একটি গ্যালভানোমিটার 5 mA প্রবাহে পূর্ণ বিক্ষেপ দেয়। একে 2 A পাল্লার অ্যামিটারে রূপান্তর করতে কত Ω শান্ট লাগবে?$j$ and x.source_note = 'engine:HP2.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$S = IgG/(I − Ig) = 5×10⁻³ × 10/(2 − 5×10⁻³)।
≈ 0.0251 Ω।

অন্যগুলো কেন নয়:
- **খ:** শান্টে প্রবাহ I − Ig।
- **গ:** এটা ভোল্টমিটারের শ্রেণি রোধের মতো।
- **ঘ:** A common slip value — recheck each step.

> অ্যামিটার = গ্যালভানোমিটার + সমান্তরালে ক্ষুদ্র শান্ট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 Ω রোধের একটি গ্যালভানোমিটার 1 mA প্রবাহে পূর্ণ বিক্ষেপ দেয়। একে 5 A পাল্লার অ্যামিটারে রূপান্তর করতে কত Ω শান্ট লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.004 Ω"},{"key":"b","text":"0.002 Ω"},{"key":"c","text":"50000 Ω"},{"key":"d","text":"2.5 Ω"}]$j$::jsonb, 'engine:HP2.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 5) and not exists (select 1 from questions x where x.body = $j$10 Ω রোধের একটি গ্যালভানোমিটার 1 mA প্রবাহে পূর্ণ বিক্ষেপ দেয়। একে 5 A পাল্লার অ্যামিটারে রূপান্তর করতে কত Ω শান্ট লাগবে?$j$ and x.source_note = 'engine:HP2.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$S = IgG/(I − Ig) = 1×10⁻³ × 10/(5 − 1×10⁻³)।
≈ 0.002 Ω।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** এটা ভোল্টমিটারের শ্রেণি রোধের মতো।
- **ঘ:** mA → A।

> অ্যামিটার = গ্যালভানোমিটার + সমান্তরালে ক্ষুদ্র শান্ট।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.4.5.t002', pg_temp.tid('phy2', 4, 5), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.4.5.t002","topic":5,"level":2,"vars":{"G":{"set":[10,50,100]},"Ig":{"set":[1,2,5]},"V":{"set":[5,10,50]}},"variants":[{"stems":["{G} Ω এর একটি গ্যালভানোমিটার {Ig} mA এ পূর্ণ বিক্ষেপ দেয়। {V} V পাল্লার ভোল্টমিটার বানাতে শ্রেণিতে কত Ω রোধ লাগবে?"],"answer":"V/(Ig*1e-3) - G","format":"r0","positive":true,"distractors":[{"expr":"V/(Ig*1e-3)","why":"গ্যালভানোমিটারের রোধ বাদ দাও।"},{"expr":"V/(Ig*1e-3) + G","why":"R = V/Ig − G।"},{"expr":"V/Ig - G","why":"mA → A।"}],"solution":["R = V/Ig − G = {V}/({Ig}×10⁻³) − {G}।","= {=V/(Ig*1e-3)-G|r0} Ω।"],"unit":"Ω"}],"concept":["ভোল্টমিটার = গ্যালভানোমিটার + শ্রেণিতে বড় রোধ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 Ω এর একটি গ্যালভানোমিটার 5 mA এ পূর্ণ বিক্ষেপ দেয়। 50 V পাল্লার ভোল্টমিটার বানাতে শ্রেণিতে কত Ω রোধ লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"19800 Ω"},{"key":"b","text":"10100 Ω"},{"key":"c","text":"9900 Ω"},{"key":"d","text":"10000 Ω"}]$j$::jsonb, 'engine:HP2.4.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 5) and not exists (select 1 from questions x where x.body = $j$100 Ω এর একটি গ্যালভানোমিটার 5 mA এ পূর্ণ বিক্ষেপ দেয়। 50 V পাল্লার ভোল্টমিটার বানাতে শ্রেণিতে কত Ω রোধ লাগবে?$j$ and x.source_note = 'engine:HP2.4.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R = V/Ig − G = 50/(5×10⁻³) − 100।
= 9900 Ω।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** R = V/Ig − G।
- **ঘ:** গ্যালভানোমিটারের রোধ বাদ দাও।

> ভোল্টমিটার = গ্যালভানোমিটার + শ্রেণিতে বড় রোধ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 Ω এর একটি গ্যালভানোমিটার 5 mA এ পূর্ণ বিক্ষেপ দেয়। 50 V পাল্লার ভোল্টমিটার বানাতে শ্রেণিতে কত Ω রোধ লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9950 Ω"},{"key":"b","text":"10000 Ω"},{"key":"c","text":"10050 Ω"},{"key":"d","text":"19900 Ω"}]$j$::jsonb, 'engine:HP2.4.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 5) and not exists (select 1 from questions x where x.body = $j$50 Ω এর একটি গ্যালভানোমিটার 5 mA এ পূর্ণ বিক্ষেপ দেয়। 50 V পাল্লার ভোল্টমিটার বানাতে শ্রেণিতে কত Ω রোধ লাগবে?$j$ and x.source_note = 'engine:HP2.4.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R = V/Ig − G = 50/(5×10⁻³) − 50।
= 9950 Ω।

অন্যগুলো কেন নয়:
- **খ:** গ্যালভানোমিটারের রোধ বাদ দাও।
- **গ:** R = V/Ig − G।
- **ঘ:** A common slip value — recheck each step.

> ভোল্টমিটার = গ্যালভানোমিটার + শ্রেণিতে বড় রোধ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 Ω এর একটি গ্যালভানোমিটার 5 mA এ পূর্ণ বিক্ষেপ দেয়। 50 V পাল্লার ভোল্টমিটার বানাতে শ্রেণিতে কত Ω রোধ লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10000 Ω"},{"key":"b","text":"9990 Ω"},{"key":"c","text":"0 Ω"},{"key":"d","text":"10010 Ω"}]$j$::jsonb, 'engine:HP2.4.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 5) and not exists (select 1 from questions x where x.body = $j$10 Ω এর একটি গ্যালভানোমিটার 5 mA এ পূর্ণ বিক্ষেপ দেয়। 50 V পাল্লার ভোল্টমিটার বানাতে শ্রেণিতে কত Ω রোধ লাগবে?$j$ and x.source_note = 'engine:HP2.4.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R = V/Ig − G = 50/(5×10⁻³) − 10।
= 9990 Ω।

অন্যগুলো কেন নয়:
- **ক:** গ্যালভানোমিটারের রোধ বাদ দাও।
- **গ:** mA → A।
- **ঘ:** R = V/Ig − G।

> ভোল্টমিটার = গ্যালভানোমিটার + শ্রেণিতে বড় রোধ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 Ω এর একটি গ্যালভানোমিটার 2 mA এ পূর্ণ বিক্ষেপ দেয়। 5 V পাল্লার ভোল্টমিটার বানাতে শ্রেণিতে কত Ω রোধ লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2510 Ω"},{"key":"b","text":"2500 Ω"},{"key":"c","text":"2490 Ω"},{"key":"d","text":"4980 Ω"}]$j$::jsonb, 'engine:HP2.4.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 5) and not exists (select 1 from questions x where x.body = $j$10 Ω এর একটি গ্যালভানোমিটার 2 mA এ পূর্ণ বিক্ষেপ দেয়। 5 V পাল্লার ভোল্টমিটার বানাতে শ্রেণিতে কত Ω রোধ লাগবে?$j$ and x.source_note = 'engine:HP2.4.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R = V/Ig − G = 5/(2×10⁻³) − 10।
= 2490 Ω।

অন্যগুলো কেন নয়:
- **ক:** R = V/Ig − G।
- **খ:** গ্যালভানোমিটারের রোধ বাদ দাও।
- **ঘ:** A common slip value — recheck each step.

> ভোল্টমিটার = গ্যালভানোমিটার + শ্রেণিতে বড় রোধ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 Ω এর একটি গ্যালভানোমিটার 1 mA এ পূর্ণ বিক্ষেপ দেয়। 5 V পাল্লার ভোল্টমিটার বানাতে শ্রেণিতে কত Ω রোধ লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9800 Ω"},{"key":"b","text":"5100 Ω"},{"key":"c","text":"4900 Ω"},{"key":"d","text":"5000 Ω"}]$j$::jsonb, 'engine:HP2.4.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 5) and not exists (select 1 from questions x where x.body = $j$100 Ω এর একটি গ্যালভানোমিটার 1 mA এ পূর্ণ বিক্ষেপ দেয়। 5 V পাল্লার ভোল্টমিটার বানাতে শ্রেণিতে কত Ω রোধ লাগবে?$j$ and x.source_note = 'engine:HP2.4.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R = V/Ig − G = 5/(1×10⁻³) − 100।
= 4900 Ω।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** R = V/Ig − G।
- **ঘ:** গ্যালভানোমিটারের রোধ বাদ দাও।

> ভোল্টমিটার = গ্যালভানোমিটার + শ্রেণিতে বড় রোধ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 Ω এর একটি গ্যালভানোমিটার 1 mA এ পূর্ণ বিক্ষেপ দেয়। 5 V পাল্লার ভোল্টমিটার বানাতে শ্রেণিতে কত Ω রোধ লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9980 Ω"},{"key":"b","text":"5000 Ω"},{"key":"c","text":"4990 Ω"},{"key":"d","text":"5010 Ω"}]$j$::jsonb, 'engine:HP2.4.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 5) and not exists (select 1 from questions x where x.body = $j$10 Ω এর একটি গ্যালভানোমিটার 1 mA এ পূর্ণ বিক্ষেপ দেয়। 5 V পাল্লার ভোল্টমিটার বানাতে শ্রেণিতে কত Ω রোধ লাগবে?$j$ and x.source_note = 'engine:HP2.4.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R = V/Ig − G = 5/(1×10⁻³) − 10।
= 4990 Ω।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** গ্যালভানোমিটারের রোধ বাদ দাও।
- **ঘ:** R = V/Ig − G।

> ভোল্টমিটার = গ্যালভানোমিটার + শ্রেণিতে বড় রোধ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 Ω এর একটি গ্যালভানোমিটার 1 mA এ পূর্ণ বিক্ষেপ দেয়। 5 V পাল্লার ভোল্টমিটার বানাতে শ্রেণিতে কত Ω রোধ লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9800 Ω"},{"key":"b","text":"5100 Ω"},{"key":"c","text":"5000 Ω"},{"key":"d","text":"4900 Ω"}]$j$::jsonb, 'engine:HP2.4.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 5) and not exists (select 1 from questions x where x.body = $j$100 Ω এর একটি গ্যালভানোমিটার 1 mA এ পূর্ণ বিক্ষেপ দেয়। 5 V পাল্লার ভোল্টমিটার বানাতে শ্রেণিতে কত Ω রোধ লাগবে?$j$ and x.source_note = 'engine:HP2.4.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$R = V/Ig − G = 5/(1×10⁻³) − 100।
= 4900 Ω।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** R = V/Ig − G।
- **গ:** গ্যালভানোমিটারের রোধ বাদ দাও।

> ভোল্টমিটার = গ্যালভানোমিটার + শ্রেণিতে বড় রোধ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 Ω এর একটি গ্যালভানোমিটার 2 mA এ পূর্ণ বিক্ষেপ দেয়। 5 V পাল্লার ভোল্টমিটার বানাতে শ্রেণিতে কত Ω রোধ লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4980 Ω"},{"key":"b","text":"2500 Ω"},{"key":"c","text":"2490 Ω"},{"key":"d","text":"2510 Ω"}]$j$::jsonb, 'engine:HP2.4.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 5) and not exists (select 1 from questions x where x.body = $j$10 Ω এর একটি গ্যালভানোমিটার 2 mA এ পূর্ণ বিক্ষেপ দেয়। 5 V পাল্লার ভোল্টমিটার বানাতে শ্রেণিতে কত Ω রোধ লাগবে?$j$ and x.source_note = 'engine:HP2.4.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R = V/Ig − G = 5/(2×10⁻³) − 10।
= 2490 Ω।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** গ্যালভানোমিটারের রোধ বাদ দাও।
- **ঘ:** R = V/Ig − G।

> ভোল্টমিটার = গ্যালভানোমিটার + শ্রেণিতে বড় রোধ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 Ω এর একটি গ্যালভানোমিটার 5 mA এ পূর্ণ বিক্ষেপ দেয়। 10 V পাল্লার ভোল্টমিটার বানাতে শ্রেণিতে কত Ω রোধ লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2000 Ω"},{"key":"b","text":"3980 Ω"},{"key":"c","text":"1990 Ω"},{"key":"d","text":"2010 Ω"}]$j$::jsonb, 'engine:HP2.4.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 5) and not exists (select 1 from questions x where x.body = $j$10 Ω এর একটি গ্যালভানোমিটার 5 mA এ পূর্ণ বিক্ষেপ দেয়। 10 V পাল্লার ভোল্টমিটার বানাতে শ্রেণিতে কত Ω রোধ লাগবে?$j$ and x.source_note = 'engine:HP2.4.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R = V/Ig − G = 10/(5×10⁻³) − 10।
= 1990 Ω।

অন্যগুলো কেন নয়:
- **ক:** গ্যালভানোমিটারের রোধ বাদ দাও।
- **খ:** A common slip value — recheck each step.
- **ঘ:** R = V/Ig − G।

> ভোল্টমিটার = গ্যালভানোমিটার + শ্রেণিতে বড় রোধ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 Ω এর একটি গ্যালভানোমিটার 2 mA এ পূর্ণ বিক্ষেপ দেয়। 5 V পাল্লার ভোল্টমিটার বানাতে শ্রেণিতে কত Ω রোধ লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2450 Ω"},{"key":"b","text":"2500 Ω"},{"key":"c","text":"4900 Ω"},{"key":"d","text":"2550 Ω"}]$j$::jsonb, 'engine:HP2.4.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 5) and not exists (select 1 from questions x where x.body = $j$50 Ω এর একটি গ্যালভানোমিটার 2 mA এ পূর্ণ বিক্ষেপ দেয়। 5 V পাল্লার ভোল্টমিটার বানাতে শ্রেণিতে কত Ω রোধ লাগবে?$j$ and x.source_note = 'engine:HP2.4.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R = V/Ig − G = 5/(2×10⁻³) − 50।
= 2450 Ω।

অন্যগুলো কেন নয়:
- **খ:** গ্যালভানোমিটারের রোধ বাদ দাও।
- **গ:** A common slip value — recheck each step.
- **ঘ:** R = V/Ig − G।

> ভোল্টমিটার = গ্যালভানোমিটার + শ্রেণিতে বড় রোধ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.4.6.p001', pg_temp.tid('phy2', 4, 6), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HP2.4.6.p001","topic":6,"level":2,"stems":{"pick_true":["চুম্বকত্ব সম্পর্কে কোনটি সঠিক?"],"pick_false":["চুম্বকত্ব সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"লোহা ফেরোচৌম্বক পদার্থ।","why":"প্রবল চুম্বকায়ন।"},{"text":"বিষুবরেখায় বিনতি কোণ 0°।","why":"ভূচৌম্বক ক্ষেত্র অনুভূমিক।"},{"text":"কুরি তাপমাত্রার উপরে ফেরোচুম্বক প্যারাচুম্বক হয়ে যায়।","why":"ডোমেইন ভেঙে যায়।"},{"text":"ডায়াচৌম্বক পদার্থ চৌম্বক ক্ষেত্র দ্বারা দুর্বলভাবে বিকর্ষিত হয়।","why":"যেমন বিসমাথ, তামা।"}],"false":[{"text":"চৌম্বক মেরুতে বিনতি কোণ 0°।","why":"90°।"},{"text":"তামা ফেরোচৌম্বক পদার্থ।","why":"ডায়াচৌম্বক।"},{"text":"এককভাবে চৌম্বক মেরু পাওয়া যায়।","why":"মেরু সর্বদা জোড়ায়।"},{"text":"ডায়াচৌম্বক পদার্থ প্রবলভাবে আকর্ষিত হয়।","why":"দুর্বল বিকর্ষণ।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$চুম্বকত্ব সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"এককভাবে চৌম্বক মেরু পাওয়া যায়।"},{"key":"b","text":"চৌম্বক মেরুতে বিনতি কোণ 0°।"},{"key":"c","text":"তামা ফেরোচৌম্বক পদার্থ।"},{"key":"d","text":"কুরি তাপমাত্রার উপরে ফেরোচুম্বক প্যারাচুম্বক হয়ে যায়।"}]$j$::jsonb, 'engine:HP2.4.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 6) and not exists (select 1 from questions x where x.body = $j$চুম্বকত্ব সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.4.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: ডোমেইন ভেঙে যায়।

অন্যগুলো কেন নয়:
- **ক:** False: মেরু সর্বদা জোড়ায়।
- **খ:** False: 90°।
- **গ:** False: ডায়াচৌম্বক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$চুম্বকত্ব সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"চৌম্বক মেরুতে বিনতি কোণ 0°।"},{"key":"b","text":"কুরি তাপমাত্রার উপরে ফেরোচুম্বক প্যারাচুম্বক হয়ে যায়।"},{"key":"c","text":"এককভাবে চৌম্বক মেরু পাওয়া যায়।"},{"key":"d","text":"ডায়াচৌম্বক পদার্থ প্রবলভাবে আকর্ষিত হয়।"}]$j$::jsonb, 'engine:HP2.4.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 6) and not exists (select 1 from questions x where x.body = $j$চুম্বকত্ব সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.4.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: ডোমেইন ভেঙে যায়।

অন্যগুলো কেন নয়:
- **ক:** False: 90°।
- **গ:** False: মেরু সর্বদা জোড়ায়।
- **ঘ:** False: দুর্বল বিকর্ষণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$চুম্বকত্ব সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"লোহা ফেরোচৌম্বক পদার্থ।"},{"key":"b","text":"এককভাবে চৌম্বক মেরু পাওয়া যায়।"},{"key":"c","text":"তামা ফেরোচৌম্বক পদার্থ।"},{"key":"d","text":"চৌম্বক মেরুতে বিনতি কোণ 0°।"}]$j$::jsonb, 'engine:HP2.4.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 6) and not exists (select 1 from questions x where x.body = $j$চুম্বকত্ব সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.4.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: প্রবল চুম্বকায়ন।

অন্যগুলো কেন নয়:
- **খ:** False: মেরু সর্বদা জোড়ায়।
- **গ:** False: ডায়াচৌম্বক।
- **ঘ:** False: 90°।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$চুম্বকত্ব সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বিষুবরেখায় বিনতি কোণ 0°।"},{"key":"b","text":"ডায়াচৌম্বক পদার্থ চৌম্বক ক্ষেত্র দ্বারা দুর্বলভাবে বিকর্ষিত হয়।"},{"key":"c","text":"এককভাবে চৌম্বক মেরু পাওয়া যায়।"},{"key":"d","text":"লোহা ফেরোচৌম্বক পদার্থ।"}]$j$::jsonb, 'engine:HP2.4.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 6) and not exists (select 1 from questions x where x.body = $j$চুম্বকত্ব সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.4.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: মেরু সর্বদা জোড়ায়।

অন্যগুলো কেন নয়:
- **ক:** True: ভূচৌম্বক ক্ষেত্র অনুভূমিক।
- **খ:** True: যেমন বিসমাথ, তামা।
- **ঘ:** True: প্রবল চুম্বকায়ন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$চুম্বকত্ব সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"কুরি তাপমাত্রার উপরে ফেরোচুম্বক প্যারাচুম্বক হয়ে যায়।"},{"key":"b","text":"বিষুবরেখায় বিনতি কোণ 0°।"},{"key":"c","text":"এককভাবে চৌম্বক মেরু পাওয়া যায়।"},{"key":"d","text":"লোহা ফেরোচৌম্বক পদার্থ।"}]$j$::jsonb, 'engine:HP2.4.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 6) and not exists (select 1 from questions x where x.body = $j$চুম্বকত্ব সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.4.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: মেরু সর্বদা জোড়ায়।

অন্যগুলো কেন নয়:
- **ক:** True: ডোমেইন ভেঙে যায়।
- **খ:** True: ভূচৌম্বক ক্ষেত্র অনুভূমিক।
- **ঘ:** True: প্রবল চুম্বকায়ন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$চুম্বকত্ব সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ডায়াচৌম্বক পদার্থ চৌম্বক ক্ষেত্র দ্বারা দুর্বলভাবে বিকর্ষিত হয়।"},{"key":"b","text":"লোহা ফেরোচৌম্বক পদার্থ।"},{"key":"c","text":"ডায়াচৌম্বক পদার্থ প্রবলভাবে আকর্ষিত হয়।"},{"key":"d","text":"কুরি তাপমাত্রার উপরে ফেরোচুম্বক প্যারাচুম্বক হয়ে যায়।"}]$j$::jsonb, 'engine:HP2.4.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 6) and not exists (select 1 from questions x where x.body = $j$চুম্বকত্ব সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.4.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: দুর্বল বিকর্ষণ।

অন্যগুলো কেন নয়:
- **ক:** True: যেমন বিসমাথ, তামা।
- **খ:** True: প্রবল চুম্বকায়ন।
- **ঘ:** True: ডোমেইন ভেঙে যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$চুম্বকত্ব সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"তামা ফেরোচৌম্বক পদার্থ।"},{"key":"b","text":"লোহা ফেরোচৌম্বক পদার্থ।"},{"key":"c","text":"ডায়াচৌম্বক পদার্থ প্রবলভাবে আকর্ষিত হয়।"},{"key":"d","text":"চৌম্বক মেরুতে বিনতি কোণ 0°।"}]$j$::jsonb, 'engine:HP2.4.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 6) and not exists (select 1 from questions x where x.body = $j$চুম্বকত্ব সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.4.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: প্রবল চুম্বকায়ন।

অন্যগুলো কেন নয়:
- **ক:** False: ডায়াচৌম্বক।
- **গ:** False: দুর্বল বিকর্ষণ।
- **ঘ:** False: 90°।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$চুম্বকত্ব সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বিষুবরেখায় বিনতি কোণ 0°।"},{"key":"b","text":"তামা ফেরোচৌম্বক পদার্থ।"},{"key":"c","text":"চৌম্বক মেরুতে বিনতি কোণ 0°।"},{"key":"d","text":"ডায়াচৌম্বক পদার্থ প্রবলভাবে আকর্ষিত হয়।"}]$j$::jsonb, 'engine:HP2.4.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 6) and not exists (select 1 from questions x where x.body = $j$চুম্বকত্ব সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.4.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: ভূচৌম্বক ক্ষেত্র অনুভূমিক।

অন্যগুলো কেন নয়:
- **খ:** False: ডায়াচৌম্বক।
- **গ:** False: 90°।
- **ঘ:** False: দুর্বল বিকর্ষণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$চুম্বকত্ব সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"চৌম্বক মেরুতে বিনতি কোণ 0°।"},{"key":"b","text":"বিষুবরেখায় বিনতি কোণ 0°।"},{"key":"c","text":"লোহা ফেরোচৌম্বক পদার্থ।"},{"key":"d","text":"ডায়াচৌম্বক পদার্থ চৌম্বক ক্ষেত্র দ্বারা দুর্বলভাবে বিকর্ষিত হয়।"}]$j$::jsonb, 'engine:HP2.4.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 6) and not exists (select 1 from questions x where x.body = $j$চুম্বকত্ব সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.4.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: 90°।

অন্যগুলো কেন নয়:
- **খ:** True: ভূচৌম্বক ক্ষেত্র অনুভূমিক।
- **গ:** True: প্রবল চুম্বকায়ন।
- **ঘ:** True: যেমন বিসমাথ, তামা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$চুম্বকত্ব সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বিষুবরেখায় বিনতি কোণ 0°।"},{"key":"b","text":"ডায়াচৌম্বক পদার্থ চৌম্বক ক্ষেত্র দ্বারা দুর্বলভাবে বিকর্ষিত হয়।"},{"key":"c","text":"চৌম্বক মেরুতে বিনতি কোণ 0°।"},{"key":"d","text":"লোহা ফেরোচৌম্বক পদার্থ।"}]$j$::jsonb, 'engine:HP2.4.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 6) and not exists (select 1 from questions x where x.body = $j$চুম্বকত্ব সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.4.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: 90°।

অন্যগুলো কেন নয়:
- **ক:** True: ভূচৌম্বক ক্ষেত্র অনুভূমিক।
- **খ:** True: যেমন বিসমাথ, তামা।
- **ঘ:** True: প্রবল চুম্বকায়ন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$চুম্বকত্ব সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"তামা ফেরোচৌম্বক পদার্থ।"},{"key":"b","text":"এককভাবে চৌম্বক মেরু পাওয়া যায়।"},{"key":"c","text":"কুরি তাপমাত্রার উপরে ফেরোচুম্বক প্যারাচুম্বক হয়ে যায়।"},{"key":"d","text":"চৌম্বক মেরুতে বিনতি কোণ 0°।"}]$j$::jsonb, 'engine:HP2.4.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 6) and not exists (select 1 from questions x where x.body = $j$চুম্বকত্ব সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.4.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: ডোমেইন ভেঙে যায়।

অন্যগুলো কেন নয়:
- **ক:** False: ডায়াচৌম্বক।
- **খ:** False: মেরু সর্বদা জোড়ায়।
- **ঘ:** False: 90°।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$চুম্বকত্ব সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"তামা ফেরোচৌম্বক পদার্থ।"},{"key":"b","text":"এককভাবে চৌম্বক মেরু পাওয়া যায়।"},{"key":"c","text":"লোহা ফেরোচৌম্বক পদার্থ।"},{"key":"d","text":"ডায়াচৌম্বক পদার্থ প্রবলভাবে আকর্ষিত হয়।"}]$j$::jsonb, 'engine:HP2.4.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 6) and not exists (select 1 from questions x where x.body = $j$চুম্বকত্ব সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.4.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: প্রবল চুম্বকায়ন।

অন্যগুলো কেন নয়:
- **ক:** False: ডায়াচৌম্বক।
- **খ:** False: মেরু সর্বদা জোড়ায়।
- **ঘ:** False: দুর্বল বিকর্ষণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$চুম্বকত্ব সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"লোহা ফেরোচৌম্বক পদার্থ।"},{"key":"b","text":"ডায়াচৌম্বক পদার্থ প্রবলভাবে আকর্ষিত হয়।"},{"key":"c","text":"চৌম্বক মেরুতে বিনতি কোণ 0°।"},{"key":"d","text":"তামা ফেরোচৌম্বক পদার্থ।"}]$j$::jsonb, 'engine:HP2.4.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 6) and not exists (select 1 from questions x where x.body = $j$চুম্বকত্ব সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.4.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: প্রবল চুম্বকায়ন।

অন্যগুলো কেন নয়:
- **খ:** False: দুর্বল বিকর্ষণ।
- **গ:** False: 90°।
- **ঘ:** False: ডায়াচৌম্বক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$চুম্বকত্ব সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"লোহা ফেরোচৌম্বক পদার্থ।"},{"key":"b","text":"ডায়াচৌম্বক পদার্থ চৌম্বক ক্ষেত্র দ্বারা দুর্বলভাবে বিকর্ষিত হয়।"},{"key":"c","text":"বিষুবরেখায় বিনতি কোণ 0°।"},{"key":"d","text":"ডায়াচৌম্বক পদার্থ প্রবলভাবে আকর্ষিত হয়।"}]$j$::jsonb, 'engine:HP2.4.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 6) and not exists (select 1 from questions x where x.body = $j$চুম্বকত্ব সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.4.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: দুর্বল বিকর্ষণ।

অন্যগুলো কেন নয়:
- **ক:** True: প্রবল চুম্বকায়ন।
- **খ:** True: যেমন বিসমাথ, তামা।
- **গ:** True: ভূচৌম্বক ক্ষেত্র অনুভূমিক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$চুম্বকত্ব সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"তামা ফেরোচৌম্বক পদার্থ।"},{"key":"b","text":"এককভাবে চৌম্বক মেরু পাওয়া যায়।"},{"key":"c","text":"ডায়াচৌম্বক পদার্থ চৌম্বক ক্ষেত্র দ্বারা দুর্বলভাবে বিকর্ষিত হয়।"},{"key":"d","text":"চৌম্বক মেরুতে বিনতি কোণ 0°।"}]$j$::jsonb, 'engine:HP2.4.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 6) and not exists (select 1 from questions x where x.body = $j$চুম্বকত্ব সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.4.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: যেমন বিসমাথ, তামা।

অন্যগুলো কেন নয়:
- **ক:** False: ডায়াচৌম্বক।
- **খ:** False: মেরু সর্বদা জোড়ায়।
- **ঘ:** False: 90°।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$চুম্বকত্ব সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ডায়াচৌম্বক পদার্থ প্রবলভাবে আকর্ষিত হয়।"},{"key":"b","text":"কুরি তাপমাত্রার উপরে ফেরোচুম্বক প্যারাচুম্বক হয়ে যায়।"},{"key":"c","text":"লোহা ফেরোচৌম্বক পদার্থ।"},{"key":"d","text":"ডায়াচৌম্বক পদার্থ চৌম্বক ক্ষেত্র দ্বারা দুর্বলভাবে বিকর্ষিত হয়।"}]$j$::jsonb, 'engine:HP2.4.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 6) and not exists (select 1 from questions x where x.body = $j$চুম্বকত্ব সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.4.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: দুর্বল বিকর্ষণ।

অন্যগুলো কেন নয়:
- **খ:** True: ডোমেইন ভেঙে যায়।
- **গ:** True: প্রবল চুম্বকায়ন।
- **ঘ:** True: যেমন বিসমাথ, তামা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$চুম্বকত্ব সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"চৌম্বক মেরুতে বিনতি কোণ 0°।"},{"key":"b","text":"তামা ফেরোচৌম্বক পদার্থ।"},{"key":"c","text":"বিষুবরেখায় বিনতি কোণ 0°।"},{"key":"d","text":"ডায়াচৌম্বক পদার্থ প্রবলভাবে আকর্ষিত হয়।"}]$j$::jsonb, 'engine:HP2.4.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 6) and not exists (select 1 from questions x where x.body = $j$চুম্বকত্ব সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.4.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: ভূচৌম্বক ক্ষেত্র অনুভূমিক।

অন্যগুলো কেন নয়:
- **ক:** False: 90°।
- **খ:** False: ডায়াচৌম্বক।
- **ঘ:** False: দুর্বল বিকর্ষণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$চুম্বকত্ব সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"লোহা ফেরোচৌম্বক পদার্থ।"},{"key":"b","text":"এককভাবে চৌম্বক মেরু পাওয়া যায়।"},{"key":"c","text":"তামা ফেরোচৌম্বক পদার্থ।"},{"key":"d","text":"ডায়াচৌম্বক পদার্থ প্রবলভাবে আকর্ষিত হয়।"}]$j$::jsonb, 'engine:HP2.4.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 6) and not exists (select 1 from questions x where x.body = $j$চুম্বকত্ব সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.4.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: প্রবল চুম্বকায়ন।

অন্যগুলো কেন নয়:
- **খ:** False: মেরু সর্বদা জোড়ায়।
- **গ:** False: ডায়াচৌম্বক।
- **ঘ:** False: দুর্বল বিকর্ষণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$চুম্বকত্ব সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"চৌম্বক মেরুতে বিনতি কোণ 0°।"},{"key":"b","text":"ডায়াচৌম্বক পদার্থ চৌম্বক ক্ষেত্র দ্বারা দুর্বলভাবে বিকর্ষিত হয়।"},{"key":"c","text":"লোহা ফেরোচৌম্বক পদার্থ।"},{"key":"d","text":"কুরি তাপমাত্রার উপরে ফেরোচুম্বক প্যারাচুম্বক হয়ে যায়।"}]$j$::jsonb, 'engine:HP2.4.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 6) and not exists (select 1 from questions x where x.body = $j$চুম্বকত্ব সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.4.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: 90°।

অন্যগুলো কেন নয়:
- **খ:** True: যেমন বিসমাথ, তামা।
- **গ:** True: প্রবল চুম্বকায়ন।
- **ঘ:** True: ডোমেইন ভেঙে যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$চুম্বকত্ব সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"এককভাবে চৌম্বক মেরু পাওয়া যায়।"},{"key":"b","text":"ডায়াচৌম্বক পদার্থ চৌম্বক ক্ষেত্র দ্বারা দুর্বলভাবে বিকর্ষিত হয়।"},{"key":"c","text":"চৌম্বক মেরুতে বিনতি কোণ 0°।"},{"key":"d","text":"তামা ফেরোচৌম্বক পদার্থ।"}]$j$::jsonb, 'engine:HP2.4.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 6) and not exists (select 1 from questions x where x.body = $j$চুম্বকত্ব সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.4.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: যেমন বিসমাথ, তামা।

অন্যগুলো কেন নয়:
- **ক:** False: মেরু সর্বদা জোড়ায়।
- **গ:** False: 90°।
- **ঘ:** False: ডায়াচৌম্বক।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.4.3.q001', pg_temp.tid('phy2', 4, 3), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"HP2.4.3.q001","topic":3,"level":2,"stems":["সুষম চৌম্বক ক্ষেত্রে ক্ষেত্রের সাথে লম্বভাবে প্রবেশকারী আধানের গতিপথ —"],"options":["বৃত্তাকার","সরলরৈখিক","সর্পিল","অধিবৃত্তাকার"],"answer":0,"why_wrong":{"1":"সমান্তরালে প্রবেশ করলে সরলরেখা।","2":"কোণ করে প্রবেশ করলে সর্পিল।","3":"তড়িৎ ক্ষেত্রে অধিবৃত্ত।"},"explanation":["চৌম্বক বল সর্বদা বেগের লম্ব → সুষম বৃত্তীয় গতি।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সুষম চৌম্বক ক্ষেত্রে ক্ষেত্রের সাথে লম্বভাবে প্রবেশকারী আধানের গতিপথ —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"অধিবৃত্তাকার"},{"key":"b","text":"বৃত্তাকার"},{"key":"c","text":"সরলরৈখিক"},{"key":"d","text":"সর্পিল"}]$j$::jsonb, 'engine:HP2.4.3.q001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$সুষম চৌম্বক ক্ষেত্রে ক্ষেত্রের সাথে লম্বভাবে প্রবেশকারী আধানের গতিপথ —$j$ and x.source_note = 'engine:HP2.4.3.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$চৌম্বক বল সর্বদা বেগের লম্ব → সুষম বৃত্তীয় গতি।

অন্যগুলো কেন নয়:
- **ক:** তড়িৎ ক্ষেত্রে অধিবৃত্ত।
- **গ:** সমান্তরালে প্রবেশ করলে সরলরেখা।
- **ঘ:** কোণ করে প্রবেশ করলে সর্পিল।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.4.1.q001', pg_temp.tid('phy2', 4, 1), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"HP2.4.1.q001","topic":1,"level":2,"stems":["প্রবাহবাহী সোজা তারের চারদিকে চৌম্বক বলরেখার দিক নির্ণয় করা হয় —"],"options":["ডান হাতের মুষ্টি নিয়মে","ফ্লেমিংয়ের বাম হাতের নিয়মে","লেঞ্জের সূত্রে","ফ্লেমিংয়ের ডান হাতের নিয়মে"],"answer":0,"why_wrong":{"1":"এটা বলের দিক (মোটর)।","2":"এটা আবিষ্ট প্রবাহের দিক।","3":"এটা জেনারেটরের জন্য।"},"explanation":["বুড়ো আঙুল প্রবাহের দিকে রাখলে মুষ্টিবদ্ধ আঙুল বলরেখার দিক দেখায়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রবাহবাহী সোজা তারের চারদিকে চৌম্বক বলরেখার দিক নির্ণয় করা হয় —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ফ্লেমিংয়ের ডান হাতের নিয়মে"},{"key":"b","text":"ডান হাতের মুষ্টি নিয়মে"},{"key":"c","text":"লেঞ্জের সূত্রে"},{"key":"d","text":"ফ্লেমিংয়ের বাম হাতের নিয়মে"}]$j$::jsonb, 'engine:HP2.4.1.q001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 1) and not exists (select 1 from questions x where x.body = $j$প্রবাহবাহী সোজা তারের চারদিকে চৌম্বক বলরেখার দিক নির্ণয় করা হয় —$j$ and x.source_note = 'engine:HP2.4.1.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$বুড়ো আঙুল প্রবাহের দিকে রাখলে মুষ্টিবদ্ধ আঙুল বলরেখার দিক দেখায়।

অন্যগুলো কেন নয়:
- **ক:** এটা জেনারেটরের জন্য।
- **গ:** এটা আবিষ্ট প্রবাহের দিক।
- **ঘ:** এটা বলের দিক (মোটর)।$j$ from q;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 4, 1); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$দুটি দীর্ঘ সমান্তরাল সোজা তার P ও Q পরস্পর থেকে 10 cm দূরে আছে। P তে 6 A ও Q তে 4 A প্রবাহ একই দিকে চলছে। (μ₀ = 4π×10⁻⁷ T·m/A)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$দুটি দীর্ঘ সমান্তরাল সোজা তার P ও Q পরস্পর থেকে 10 cm দূরে আছে। P তে 6 A ও Q তে 4 A প্রবাহ একই দিকে চলছে। (μ₀ = 4π×10⁻⁷ T·m/A)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 4, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$চৌম্বক ফ্লাক্স ঘনত্বের একক কী?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$টেসলা (T) = Wb/m²।$s$::text), null);
  tid := pg_temp.tid('phy2', 4, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$একই দিকে প্রবাহবাহী দুটি সমান্তরাল তার পরস্পরকে আকর্ষণ করে কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$প্রতিটি তার অপরটির চৌম্বক ক্ষেত্রে বল অনুভব করে; ফ্লেমিংয়ের বাম হাতের নিয়মে একমুখী প্রবাহে বল পরস্পরের দিকে।$s$::text), null);
  tid := pg_temp.tid('phy2', 4, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$তারদ্বয়ের মধ্যে প্রতি মিটারে বল নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$F/L = 2×10⁻⁷ × 6 × 4/0.1 = 4.8×10⁻⁵ N/m (আকর্ষণ)।$s$::text), null);
  tid := pg_temp.tid('phy2', 4, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$তারদ্বয়ের মাঝে কোন বিন্দুতে লব্ধি চৌম্বক ক্ষেত্র শূন্য হবে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$মাঝে ক্ষেত্রদ্বয় বিপরীতমুখী: 6/x = 4/(10 − x) → x = 6 cm (P থেকে)। প্রবাহ বিপরীতমুখী হলে মাঝে কোথাও শূন্য হতো না।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 4, 3); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি ভর বর্ণালীবীক্ষণ যন্ত্রে একটি ¹²C⁺ আয়ন (ভর 2×10⁻²⁶ kg, আধান 1.6×10⁻¹⁹ C) 1000 V বিভব পার্থক্যে ত্বরিত হয়ে 0.5 T সুষম চৌম্বক ক্ষেত্রে লম্বভাবে প্রবেশ করল।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি ভর বর্ণালীবীক্ষণ যন্ত্রে একটি ¹²C⁺ আয়ন (ভর 2×10⁻²⁶ kg, আধান 1.6×10⁻¹⁹ C) 1000 V বিভব পার্থক্যে ত্বরিত হয়ে 0.5 T সুষম চৌম্বক ক্ষেত্রে লম্বভাবে প্রবেশ করল।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 4, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$লরেঞ্জ বল কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$তড়িৎ ও চৌম্বক ক্ষেত্রে গতিশীল আধানের উপর ক্রিয়াশীল মোট বল F = q(E + v × B)।$s$::text), null);
  tid := pg_temp.tid('phy2', 4, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$চৌম্বক বল আধানের উপর কোনো কাজ করে না কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$চৌম্বক বল সর্বদা বেগের লম্ব; তাই সরণের দিকে বলের উপাংশ শূন্য, কাজ শূন্য, গতিশক্তি অপরিবর্তিত।$s$::text), null);
  tid := pg_temp.tid('phy2', 4, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$চৌম্বক ক্ষেত্রে প্রবেশের সময় আয়নের বেগ নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$v = √(2qV/m) = √(2 × 1.6×10⁻¹⁹ × 1000/2×10⁻²⁶) ≈ 1.26×10⁵ m/s।$s$::text), null);
  tid := pg_temp.tid('phy2', 4, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$আয়নটির বৃত্তপথের ব্যাসার্ধ নির্ণয় করো এবং ¹⁴C⁺ আয়ন একই অবস্থায় কোথায় পড়বে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$r = mv/qB = 2×10⁻²⁶ × 1.26×10⁵/(1.6×10⁻¹⁹ × 0.5) ≈ 3.16 cm। r ∝ √m, তাই ¹⁴C⁺ এর r = 3.16 × √(14/12) ≈ 3.42 cm — একটু দূরে পড়বে, এভাবেই আইসোটোপ আলাদা হয়।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 4, 5); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি গ্যালভানোমিটারের কুণ্ডলীর রোধ 50 Ω এবং 10 mA প্রবাহে পূর্ণ স্কেল বিক্ষেপ দেয়। ল্যাবে একজন শিক্ষার্থী একে 0–5 A এর অ্যামিটার এবং অন্যজন 0–10 V এর ভোল্টমিটারে রূপান্তর করতে চায়।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি গ্যালভানোমিটারের কুণ্ডলীর রোধ 50 Ω এবং 10 mA প্রবাহে পূর্ণ স্কেল বিক্ষেপ দেয়। ল্যাবে একজন শিক্ষার্থী একে 0–5 A এর অ্যামিটার এবং অন্যজন 0–10 V এর ভোল্টমিটারে রূপান্তর করতে চায়।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 4, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$শান্ট কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$গ্যালভানোমিটারের সাথে সমান্তরালে যুক্ত অল্প মানের রোধ, যা প্রবাহের বেশিরভাগ অংশ অন্য পথে পাঠায়।$s$::text), null);
  tid := pg_temp.tid('phy2', 4, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$আদর্শ অ্যামিটারের রোধ শূন্য ও আদর্শ ভোল্টমিটারের রোধ অসীম হওয়া উচিত কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$অ্যামিটার শ্রেণিতে যুক্ত হয়ে বর্তনীর প্রবাহ বদলানো উচিত নয়; ভোল্টমিটার সমান্তরালে যুক্ত হয়ে কোনো প্রবাহ টানা উচিত নয়।$s$::text), null);
  tid := pg_temp.tid('phy2', 4, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$অ্যামিটার বানাতে প্রয়োজনীয় শান্টের মান নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$S = IgG/(I − Ig) = 0.01 × 50/4.99 ≈ 0.1002 Ω।$s$::text), null);
  tid := pg_temp.tid('phy2', 4, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$দুটি রূপান্তরিত যন্ত্রের মোট রোধ তুলনা করে দেখাও কোনটি কীভাবে বর্তনীতে যুক্ত করতে হবে।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ভোল্টমিটার: R = V/Ig − G = 1000 − 50 = 950 Ω শ্রেণিতে; মোট 1000 Ω (উচ্চ) → সমান্তরালে যুক্ত হবে। অ্যামিটার: মোট ≈ 0.1 Ω (নগণ্য) → শ্রেণিতে যুক্ত হবে।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 4, 2); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি সলিনয়েডের দৈর্ঘ্য 50 cm, পাকসংখ্যা 1000 এবং এতে 2 A প্রবাহ চলছে। সলিনয়েডের ভেতরে একটি নরম লোহার দণ্ড ঢোকানো হলো, যার আপেক্ষিক চৌম্বক প্রবেশ্যতা 500। (μ₀ = 4π×10⁻⁷ T·m/A)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি সলিনয়েডের দৈর্ঘ্য 50 cm, পাকসংখ্যা 1000 এবং এতে 2 A প্রবাহ চলছে। সলিনয়েডের ভেতরে একটি নরম লোহার দণ্ড ঢোকানো হলো, যার আপেক্ষিক চৌম্বক প্রবেশ্যতা 500। (μ₀ = 4π×10⁻⁷ T·m/A)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 4, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$অ্যাম্পিয়ারের সূত্রটি লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$যেকোনো বদ্ধ পথ বরাবর B এর রৈখিক সমাকলন পথের আবদ্ধ মোট প্রবাহের μ₀ গুণ: ∮B·dl = μ₀I।$s$::text), null);
  tid := pg_temp.tid('phy2', 4, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$তড়িৎ চুম্বকের কোর নরম লোহার তৈরি হয় কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$নরম লোহার প্রবেশ্যতা বেশি এবং প্রবাহ বন্ধ করলে চুম্বকত্ব দ্রুত হারিয়ে ফেলে (কম ধারণক্ষমতা)।$s$::text), null);
  tid := pg_temp.tid('phy2', 4, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$লোহার দণ্ড ছাড়া সলিনয়েডের ভেতরে চৌম্বক ক্ষেত্র নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$n = 1000/0.5 = 2000 /m; B = μ₀nI = 4π×10⁻⁷ × 2000 × 2 ≈ 5.03 mT।$s$::text), null);
  tid := pg_temp.tid('phy2', 4, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$লোহার দণ্ড ঢোকানোর পর একই ক্ষেত্র পেতে প্রবাহ কত কমানো যাবে এবং এর ব্যবহারিক সুবিধা বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$B = μᵣμ₀nI; একই B এর জন্য I' = 2/500 = 4 mA। খুব কম প্রবাহে শক্তিশালী চুম্বক — কম তাপ ও কম বিদ্যুৎ খরচ (যেমন রিলে, বৈদ্যুতিক ঘণ্টা)।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 4, 4); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি 20 cm লম্বা ও 0.05 kg ভরের অনুভূমিক পরিবাহী তার দুটি নমনীয় তার দিয়ে ঝুলছে। তারটি 0.5 T অনুভূমিক চৌম্বক ক্ষেত্রের সাথে লম্বভাবে অবস্থিত। (g = 9.8 m/s²)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি 20 cm লম্বা ও 0.05 kg ভরের অনুভূমিক পরিবাহী তার দুটি নমনীয় তার দিয়ে ঝুলছে। তারটি 0.5 T অনুভূমিক চৌম্বক ক্ষেত্রের সাথে লম্বভাবে অবস্থিত। (g = 9.8 m/s²)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 4, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$ফ্লেমিংয়ের বাম হাতের নিয়মটি লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$বাম হাতের তর্জনী, মধ্যমা ও বৃদ্ধাঙ্গুলি পরস্পর লম্ব রেখে তর্জনী ক্ষেত্রের ও মধ্যমা প্রবাহের দিকে রাখলে বৃদ্ধাঙ্গুলি বলের দিক নির্দেশ করে।$s$::text), null);
  tid := pg_temp.tid('phy2', 4, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$বৈদ্যুতিক মোটর ফ্লেমিংয়ের বাম হাতের নিয়মে কাজ করে — ব্যাখ্যা করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$চৌম্বক ক্ষেত্রে প্রবাহবাহী কুণ্ডলীর দুই বাহুতে বিপরীতমুখী বল ক্রিয়া করে টর্ক সৃষ্টি করে, ফলে কুণ্ডলী ঘোরে।$s$::text), null);
  tid := pg_temp.tid('phy2', 4, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$তারে 2 A প্রবাহ চললে চৌম্বক বল নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$F = BIL = 0.5 × 2 × 0.2 = 0.2 N।$s$::text), null);
  tid := pg_temp.tid('phy2', 4, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$কত প্রবাহে ঝুলন্ত তারগুলোর টান শূন্য হবে এবং প্রবাহের দিক কেমন হতে হবে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$BIL = mg → I = 0.05 × 9.8/(0.5 × 0.2) = 4.9 A। প্রবাহের দিক এমন হতে হবে যাতে বাম হাতের নিয়মে বল উপরের দিকে হয়।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 4, 6); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$ঢাকায় পৃথিবীর চৌম্বক ক্ষেত্রের অনুভূমিক উপাংশ 3.6×10⁻⁵ T এবং বিনতি কোণ 30°। একটি চুম্বক শলাকা সেখানে অনুভূমিক তলে মুক্তভাবে ঘুরতে পারে।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$ঢাকায় পৃথিবীর চৌম্বক ক্ষেত্রের অনুভূমিক উপাংশ 3.6×10⁻⁵ T এবং বিনতি কোণ 30°। একটি চুম্বক শলাকা সেখানে অনুভূমিক তলে মুক্তভাবে ঘুরতে পারে।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 4, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$বিনতি কোণ কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$কোনো স্থানে পৃথিবীর মোট চৌম্বক ক্ষেত্র অনুভূমিকের সাথে যে কোণ উৎপন্ন করে।$s$::text), null);
  tid := pg_temp.tid('phy2', 4, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$চৌম্বক বিষুবরেখায় বিনতি কোণ শূন্য কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$সেখানে পৃথিবীর চৌম্বক ক্ষেত্র সম্পূর্ণ অনুভূমিক, উল্লম্ব উপাংশ শূন্য।$s$::text), null);
  tid := pg_temp.tid('phy2', 4, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$ঢাকায় পৃথিবীর মোট চৌম্বক ক্ষেত্র নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$B = H/cos30° = 3.6×10⁻⁵/0.866 ≈ 4.16×10⁻⁵ T।$s$::text), null);
  tid := pg_temp.tid('phy2', 4, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$উল্লম্ব উপাংশ নির্ণয় করো এবং উত্তর মেরুর দিকে গেলে বিনতি কোণ ও শলাকার আচরণ কেমন হবে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$V = H tan30° = 3.6×10⁻⁵ × 0.577 ≈ 2.08×10⁻⁵ T। মেরুর দিকে বিনতি বাড়ে, চৌম্বক মেরুতে 90° — অনুভূমিক শলাকা যেকোনো দিকে থাকতে পারে, দিক নির্দেশ করে না।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 4, 1); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি বৃত্তাকার কুণ্ডলীর ব্যাসার্ধ 10 cm এবং পাকসংখ্যা 100। কুণ্ডলীটি এমনভাবে রাখা যে এর তল চৌম্বক মধ্যতলে, এবং কেন্দ্রে একটি কম্পাস রাখা আছে। কুণ্ডলীতে 0.5 A প্রবাহ চালানো হলো। (μ₀ = 4π×10⁻⁷, পৃথিবীর অনুভূমিক ক্ষেত্র H = 3.6×10⁻⁵ T)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি বৃত্তাকার কুণ্ডলীর ব্যাসার্ধ 10 cm এবং পাকসংখ্যা 100। কুণ্ডলীটি এমনভাবে রাখা যে এর তল চৌম্বক মধ্যতলে, এবং কেন্দ্রে একটি কম্পাস রাখা আছে। কুণ্ডলীতে 0.5 A প্রবাহ চালানো হলো। (μ₀ = 4π×10⁻⁷, পৃথিবীর অনুভূমিক ক্ষেত্র H = 3.6×10⁻⁵ T)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 4, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$বায়োট-স্যাভার্টের সূত্র লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$প্রবাহবাহী ক্ষুদ্র অংশ dl এর জন্য dB = (μ₀/4π)(I dl sinθ/r²)।$s$::text), null);
  tid := pg_temp.tid('phy2', 4, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$কুণ্ডলীর কেন্দ্রে চৌম্বক ক্ষেত্র পাকসংখ্যার সমানুপাতিক কেন — ব্যাখ্যা করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$প্রতিটি পাক কেন্দ্রে একই দিকে সমান ক্ষেত্র দেয়; তাই N পাকে ক্ষেত্র N গুণ যোগ হয়।$s$::text), null);
  tid := pg_temp.tid('phy2', 4, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$কুণ্ডলীর কেন্দ্রে চৌম্বক ক্ষেত্র নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$B = μ₀NI/2R = 4π×10⁻⁷ × 100 × 0.5/0.2 ≈ 31.42×10⁻⁵ T।$s$::text), null);
  tid := pg_temp.tid('phy2', 4, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$কম্পাসের কাঁটা কত কোণে বিক্ষিপ্ত হবে এবং কাঁটা 45° বিক্ষিপ্ত করতে কত প্রবাহ লাগবে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$tanθ = B/H = 31.42/3.6 → θ ≈ 83.5°। 45° এর জন্য B = H → I = 3.6×10⁻⁵ × 0.2/(4π×10⁻⁷ × 100) ≈ 0.057 A।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 4, 3); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি ইলেকট্রন 2×10⁷ m/s বেগে এমন একটি অঞ্চলে প্রবেশ করল যেখানে পরস্পর লম্ব একটি তড়িৎ ক্ষেত্র E ও 0.01 T চৌম্বক ক্ষেত্র আছে, এবং উভয়ই ইলেকট্রনের বেগের লম্ব। ইলেকট্রনটি বিক্ষিপ্ত না হয়ে সোজা পথে চলে গেল। (e/m = 1.76×10¹¹ C/kg)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি ইলেকট্রন 2×10⁷ m/s বেগে এমন একটি অঞ্চলে প্রবেশ করল যেখানে পরস্পর লম্ব একটি তড়িৎ ক্ষেত্র E ও 0.01 T চৌম্বক ক্ষেত্র আছে, এবং উভয়ই ইলেকট্রনের বেগের লম্ব। ইলেকট্রনটি বিক্ষিপ্ত না হয়ে সোজা পথে চলে গেল। (e/m = 1.76×10¹¹ C/kg)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 4, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$বেগ নির্বাচক কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$পরস্পর লম্ব তড়িৎ ও চৌম্বক ক্ষেত্রের ব্যবস্থা, যা শুধু v = E/B বেগের কণাকে অবিক্ষিপ্তভাবে যেতে দেয়।$s$::text), null);
  tid := pg_temp.tid('phy2', 4, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$চৌম্বক ক্ষেত্রে স্থির আধান কোনো বল অনুভব করে না কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$F = qvB sinθ; v = 0 হলে বল শূন্য।$s$::text), null);
  tid := pg_temp.tid('phy2', 4, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$তড়িৎ ক্ষেত্রের মান নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$qE = qvB → E = vB = 2×10⁷ × 0.01 = 2×10⁵ V/m।$s$::text), null);
  tid := pg_temp.tid('phy2', 4, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$তড়িৎ ক্ষেত্র সরিয়ে নিলে ইলেকট্রনটি কত ব্যাসার্ধের বৃত্তে ঘুরবে এবং একটি ধীরগতির ইলেকট্রন মূল ব্যবস্থায় কোন দিকে বাঁকবে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$r = v/((e/m)B) = 2×10⁷/(1.76×10¹¹ × 0.01) ≈ 1.14 cm। ধীরগতির ইলেকট্রনে qvB < qE, তাই তড়িৎ বলের দিকে বাঁকবে।$s$::text), null);
end $do$;
