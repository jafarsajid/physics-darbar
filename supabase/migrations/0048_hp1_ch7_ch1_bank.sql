-- HSC Physics 1st paper ch.7: board-standard engine MCQs (bn) + bank snapshots + board-pattern CQs with answers. Numbers checked by code.
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.7.2.t001', pg_temp.tid('phy1', 7, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.7.2.t001","topic":2,"level":2,"vars":{"F":{"set":[100,200,400,500]},"A":{"set":[1,2,5]},"L":{"set":[1,2]},"e":{"set":[0.5,1,2]}},"derived":{"Y":"(F/(A*1e-6))/((e*1e-3)/L)"},"variants":[{"stems":["{L} m লম্বা ও {A} mm² প্রস্থচ্ছেদের একটি তারে {F} N বল প্রয়োগে দৈর্ঘ্য {e} mm বাড়ে। ইয়ং গুণাঙ্ক কত?"],"answer":"Y","unit":"N/m²","format":"sci","distractors":[{"expr":"Y/1000","why":"mm → m: × 10⁻³, mm² → m²: × 10⁻⁶।"},{"expr":"Y*1000","why":"একক রূপান্তর আবার দেখো।"},{"expr":"F/(A*1e-6)","why":"এটা পীড়ন; ÷ বিকৃতি।"}],"solution":["পীড়ন = F/A = {F}/({A}×10⁻⁶) Pa; বিকৃতি = {e}×10⁻³/{L}।","Y = পীড়ন/বিকৃতি = {=Y|sci} N/m²।"]}],"concept":["Y = (F/A)/(l/L) = FL/(Al)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 m লম্বা ও 2 mm² প্রস্থচ্ছেদের একটি তারে 100 N বল প্রয়োগে দৈর্ঘ্য 1 mm বাড়ে। ইয়ং গুণাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$1\\times10^{11}$ N/m²"},{"key":"b","text":"$5\\times10^{10}$ N/m²"},{"key":"c","text":"$5\\times10^{13}$ N/m²"},{"key":"d","text":"$5\\times10^{7}$ N/m²"}]$j$::jsonb, 'engine:HP1.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 2) and not exists (select 1 from questions x where x.body = $j$1 m লম্বা ও 2 mm² প্রস্থচ্ছেদের একটি তারে 100 N বল প্রয়োগে দৈর্ঘ্য 1 mm বাড়ে। ইয়ং গুণাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$পীড়ন = F/A = 100/(2×10⁻⁶) Pa; বিকৃতি = 1×10⁻³/1।
Y = পীড়ন/বিকৃতি = $5\times10^{10}$ N/m²।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** একক রূপান্তর আবার দেখো।
- **ঘ:** mm → m: × 10⁻³, mm² → m²: × 10⁻⁶।

> Y = (F/A)/(l/L) = FL/(Al)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 m লম্বা ও 1 mm² প্রস্থচ্ছেদের একটি তারে 200 N বল প্রয়োগে দৈর্ঘ্য 2 mm বাড়ে। ইয়ং গুণাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$1\\times10^{8}$ N/m²"},{"key":"b","text":"$1\\times10^{14}$ N/m²"},{"key":"c","text":"$1\\times10^{11}$ N/m²"},{"key":"d","text":"$2\\times10^{8}$ N/m²"}]$j$::jsonb, 'engine:HP1.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 2) and not exists (select 1 from questions x where x.body = $j$1 m লম্বা ও 1 mm² প্রস্থচ্ছেদের একটি তারে 200 N বল প্রয়োগে দৈর্ঘ্য 2 mm বাড়ে। ইয়ং গুণাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$পীড়ন = F/A = 200/(1×10⁻⁶) Pa; বিকৃতি = 2×10⁻³/1।
Y = পীড়ন/বিকৃতি = $1\times10^{11}$ N/m²।

অন্যগুলো কেন নয়:
- **ক:** mm → m: × 10⁻³, mm² → m²: × 10⁻⁶।
- **খ:** একক রূপান্তর আবার দেখো।
- **ঘ:** এটা পীড়ন; ÷ বিকৃতি।

> Y = (F/A)/(l/L) = FL/(Al)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 m লম্বা ও 5 mm² প্রস্থচ্ছেদের একটি তারে 100 N বল প্রয়োগে দৈর্ঘ্য 1 mm বাড়ে। ইয়ং গুণাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$4\\times10^{7}$ N/m²"},{"key":"b","text":"$2\\times10^{7}$ N/m²"},{"key":"c","text":"$4\\times10^{13}$ N/m²"},{"key":"d","text":"$4\\times10^{10}$ N/m²"}]$j$::jsonb, 'engine:HP1.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 2) and not exists (select 1 from questions x where x.body = $j$2 m লম্বা ও 5 mm² প্রস্থচ্ছেদের একটি তারে 100 N বল প্রয়োগে দৈর্ঘ্য 1 mm বাড়ে। ইয়ং গুণাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$পীড়ন = F/A = 100/(5×10⁻⁶) Pa; বিকৃতি = 1×10⁻³/2।
Y = পীড়ন/বিকৃতি = $4\times10^{10}$ N/m²।

অন্যগুলো কেন নয়:
- **ক:** mm → m: × 10⁻³, mm² → m²: × 10⁻⁶।
- **খ:** এটা পীড়ন; ÷ বিকৃতি।
- **গ:** একক রূপান্তর আবার দেখো।

> Y = (F/A)/(l/L) = FL/(Al)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 m লম্বা ও 2 mm² প্রস্থচ্ছেদের একটি তারে 500 N বল প্রয়োগে দৈর্ঘ্য 1 mm বাড়ে। ইয়ং গুণাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$5\\times10^{11}$ N/m²"},{"key":"b","text":"$2.5\\times10^{14}$ N/m²"},{"key":"c","text":"$2.5\\times10^{8}$ N/m²"},{"key":"d","text":"$2.5\\times10^{11}$ N/m²"}]$j$::jsonb, 'engine:HP1.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 2) and not exists (select 1 from questions x where x.body = $j$1 m লম্বা ও 2 mm² প্রস্থচ্ছেদের একটি তারে 500 N বল প্রয়োগে দৈর্ঘ্য 1 mm বাড়ে। ইয়ং গুণাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$পীড়ন = F/A = 500/(2×10⁻⁶) Pa; বিকৃতি = 1×10⁻³/1।
Y = পীড়ন/বিকৃতি = $2.5\times10^{11}$ N/m²।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** একক রূপান্তর আবার দেখো।
- **গ:** mm → m: × 10⁻³, mm² → m²: × 10⁻⁶।

> Y = (F/A)/(l/L) = FL/(Al)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 m লম্বা ও 2 mm² প্রস্থচ্ছেদের একটি তারে 500 N বল প্রয়োগে দৈর্ঘ্য 1 mm বাড়ে। ইয়ং গুণাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$2.5\\times10^{14}$ N/m²"},{"key":"b","text":"$5\\times10^{11}$ N/m²"},{"key":"c","text":"$2.5\\times10^{8}$ N/m²"},{"key":"d","text":"$2.5\\times10^{11}$ N/m²"}]$j$::jsonb, 'engine:HP1.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 2) and not exists (select 1 from questions x where x.body = $j$1 m লম্বা ও 2 mm² প্রস্থচ্ছেদের একটি তারে 500 N বল প্রয়োগে দৈর্ঘ্য 1 mm বাড়ে। ইয়ং গুণাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$পীড়ন = F/A = 500/(2×10⁻⁶) Pa; বিকৃতি = 1×10⁻³/1।
Y = পীড়ন/বিকৃতি = $2.5\times10^{11}$ N/m²।

অন্যগুলো কেন নয়:
- **ক:** একক রূপান্তর আবার দেখো।
- **খ:** A common slip value — recheck each step.
- **গ:** mm → m: × 10⁻³, mm² → m²: × 10⁻⁶।

> Y = (F/A)/(l/L) = FL/(Al)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 m লম্বা ও 1 mm² প্রস্থচ্ছেদের একটি তারে 200 N বল প্রয়োগে দৈর্ঘ্য 0.5 mm বাড়ে। ইয়ং গুণাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$8\\times10^{8}$ N/m²"},{"key":"b","text":"$8\\times10^{11}$ N/m²"},{"key":"c","text":"$8\\times10^{14}$ N/m²"},{"key":"d","text":"$2\\times10^{8}$ N/m²"}]$j$::jsonb, 'engine:HP1.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 2) and not exists (select 1 from questions x where x.body = $j$2 m লম্বা ও 1 mm² প্রস্থচ্ছেদের একটি তারে 200 N বল প্রয়োগে দৈর্ঘ্য 0.5 mm বাড়ে। ইয়ং গুণাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$পীড়ন = F/A = 200/(1×10⁻⁶) Pa; বিকৃতি = 0.5×10⁻³/2।
Y = পীড়ন/বিকৃতি = $8\times10^{11}$ N/m²।

অন্যগুলো কেন নয়:
- **ক:** mm → m: × 10⁻³, mm² → m²: × 10⁻⁶।
- **গ:** একক রূপান্তর আবার দেখো।
- **ঘ:** এটা পীড়ন; ÷ বিকৃতি।

> Y = (F/A)/(l/L) = FL/(Al)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 m লম্বা ও 2 mm² প্রস্থচ্ছেদের একটি তারে 400 N বল প্রয়োগে দৈর্ঘ্য 1 mm বাড়ে। ইয়ং গুণাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$4\\times10^{8}$ N/m²"},{"key":"b","text":"$2\\times10^{8}$ N/m²"},{"key":"c","text":"$4\\times10^{14}$ N/m²"},{"key":"d","text":"$4\\times10^{11}$ N/m²"}]$j$::jsonb, 'engine:HP1.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 2) and not exists (select 1 from questions x where x.body = $j$2 m লম্বা ও 2 mm² প্রস্থচ্ছেদের একটি তারে 400 N বল প্রয়োগে দৈর্ঘ্য 1 mm বাড়ে। ইয়ং গুণাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$পীড়ন = F/A = 400/(2×10⁻⁶) Pa; বিকৃতি = 1×10⁻³/2।
Y = পীড়ন/বিকৃতি = $4\times10^{11}$ N/m²।

অন্যগুলো কেন নয়:
- **ক:** mm → m: × 10⁻³, mm² → m²: × 10⁻⁶।
- **খ:** এটা পীড়ন; ÷ বিকৃতি।
- **গ:** একক রূপান্তর আবার দেখো।

> Y = (F/A)/(l/L) = FL/(Al)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 m লম্বা ও 5 mm² প্রস্থচ্ছেদের একটি তারে 500 N বল প্রয়োগে দৈর্ঘ্য 2 mm বাড়ে। ইয়ং গুণাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$5\\times10^{7}$ N/m²"},{"key":"b","text":"$5\\times10^{10}$ N/m²"},{"key":"c","text":"$5\\times10^{13}$ N/m²"},{"key":"d","text":"$1\\times10^{8}$ N/m²"}]$j$::jsonb, 'engine:HP1.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 2) and not exists (select 1 from questions x where x.body = $j$1 m লম্বা ও 5 mm² প্রস্থচ্ছেদের একটি তারে 500 N বল প্রয়োগে দৈর্ঘ্য 2 mm বাড়ে। ইয়ং গুণাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$পীড়ন = F/A = 500/(5×10⁻⁶) Pa; বিকৃতি = 2×10⁻³/1।
Y = পীড়ন/বিকৃতি = $5\times10^{10}$ N/m²।

অন্যগুলো কেন নয়:
- **ক:** mm → m: × 10⁻³, mm² → m²: × 10⁻⁶।
- **গ:** একক রূপান্তর আবার দেখো।
- **ঘ:** এটা পীড়ন; ÷ বিকৃতি।

> Y = (F/A)/(l/L) = FL/(Al)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 m লম্বা ও 1 mm² প্রস্থচ্ছেদের একটি তারে 500 N বল প্রয়োগে দৈর্ঘ্য 1 mm বাড়ে। ইয়ং গুণাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$5\\times10^{8}$ N/m²"},{"key":"b","text":"$1\\times10^{12}$ N/m²"},{"key":"c","text":"$1\\times10^{9}$ N/m²"},{"key":"d","text":"$1\\times10^{15}$ N/m²"}]$j$::jsonb, 'engine:HP1.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 2) and not exists (select 1 from questions x where x.body = $j$2 m লম্বা ও 1 mm² প্রস্থচ্ছেদের একটি তারে 500 N বল প্রয়োগে দৈর্ঘ্য 1 mm বাড়ে। ইয়ং গুণাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$পীড়ন = F/A = 500/(1×10⁻⁶) Pa; বিকৃতি = 1×10⁻³/2।
Y = পীড়ন/বিকৃতি = $1\times10^{12}$ N/m²।

অন্যগুলো কেন নয়:
- **ক:** এটা পীড়ন; ÷ বিকৃতি।
- **গ:** mm → m: × 10⁻³, mm² → m²: × 10⁻⁶।
- **ঘ:** একক রূপান্তর আবার দেখো।

> Y = (F/A)/(l/L) = FL/(Al)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 m লম্বা ও 1 mm² প্রস্থচ্ছেদের একটি তারে 200 N বল প্রয়োগে দৈর্ঘ্য 1 mm বাড়ে। ইয়ং গুণাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$2\\times10^{8}$ N/m²"},{"key":"b","text":"$2\\times10^{14}$ N/m²"},{"key":"c","text":"$4\\times10^{11}$ N/m²"},{"key":"d","text":"$2\\times10^{11}$ N/m²"}]$j$::jsonb, 'engine:HP1.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 2) and not exists (select 1 from questions x where x.body = $j$1 m লম্বা ও 1 mm² প্রস্থচ্ছেদের একটি তারে 200 N বল প্রয়োগে দৈর্ঘ্য 1 mm বাড়ে। ইয়ং গুণাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$পীড়ন = F/A = 200/(1×10⁻⁶) Pa; বিকৃতি = 1×10⁻³/1।
Y = পীড়ন/বিকৃতি = $2\times10^{11}$ N/m²।

অন্যগুলো কেন নয়:
- **ক:** mm → m: × 10⁻³, mm² → m²: × 10⁻⁶।
- **খ:** একক রূপান্তর আবার দেখো।
- **গ:** A common slip value — recheck each step.

> Y = (F/A)/(l/L) = FL/(Al)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.7.2.t002', pg_temp.tid('phy1', 7, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.7.2.t002","topic":2,"level":2,"vars":{"k":{"set":[2,3,4]}},"variants":[{"stems":["একই উপাদানের দুটি তারের দৈর্ঘ্য সমান, কিন্তু দ্বিতীয়টির ব্যাসার্ধ প্রথমটির {k} গুণ। একই বলে দ্বিতীয়টির দৈর্ঘ্য বৃদ্ধি প্রথমটির কত গুণ?"],"answer":"1/k^2","format":"frac","distractors":[{"expr":"1/k","why":"l ∝ 1/A ∝ 1/r²।"},{"expr":"k^2","why":"মোটা তার কম প্রসারিত হয়।"},{"expr":"k","why":"l = FL/(AY), A ∝ r²।"}],"solution":["l = FL/(πr²Y) ∝ 1/r²।","→ 1/{=k*k} গুণ।"]}],"concept":["একই বল ও উপাদানে l ∝ L/r²।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একই উপাদানের দুটি তারের দৈর্ঘ্য সমান, কিন্তু দ্বিতীয়টির ব্যাসার্ধ প্রথমটির 3 গুণ। একই বলে দ্বিতীয়টির দৈর্ঘ্য বৃদ্ধি প্রথমটির কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{3}$"},{"key":"b","text":"$\\frac{1}{9}$"},{"key":"c","text":"3"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:HP1.7.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 2) and not exists (select 1 from questions x where x.body = $j$একই উপাদানের দুটি তারের দৈর্ঘ্য সমান, কিন্তু দ্বিতীয়টির ব্যাসার্ধ প্রথমটির 3 গুণ। একই বলে দ্বিতীয়টির দৈর্ঘ্য বৃদ্ধি প্রথমটির কত গুণ?$j$ and x.source_note = 'engine:HP1.7.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$l = FL/(πr²Y) ∝ 1/r²।
→ 1/9 গুণ।

অন্যগুলো কেন নয়:
- **ক:** l ∝ 1/A ∝ 1/r²।
- **গ:** l = FL/(AY), A ∝ r²।
- **ঘ:** মোটা তার কম প্রসারিত হয়।

> একই বল ও উপাদানে l ∝ L/r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একই উপাদানের দুটি তারের দৈর্ঘ্য সমান, কিন্তু দ্বিতীয়টির ব্যাসার্ধ প্রথমটির 2 গুণ। একই বলে দ্বিতীয়টির দৈর্ঘ্য বৃদ্ধি প্রথমটির কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{4}$"},{"key":"b","text":"4"},{"key":"c","text":"2"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb, 'engine:HP1.7.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 2) and not exists (select 1 from questions x where x.body = $j$একই উপাদানের দুটি তারের দৈর্ঘ্য সমান, কিন্তু দ্বিতীয়টির ব্যাসার্ধ প্রথমটির 2 গুণ। একই বলে দ্বিতীয়টির দৈর্ঘ্য বৃদ্ধি প্রথমটির কত গুণ?$j$ and x.source_note = 'engine:HP1.7.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$l = FL/(πr²Y) ∝ 1/r²।
→ 1/4 গুণ।

অন্যগুলো কেন নয়:
- **খ:** মোটা তার কম প্রসারিত হয়।
- **গ:** l = FL/(AY), A ∝ r²।
- **ঘ:** l ∝ 1/A ∝ 1/r²।

> একই বল ও উপাদানে l ∝ L/r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একই উপাদানের দুটি তারের দৈর্ঘ্য সমান, কিন্তু দ্বিতীয়টির ব্যাসার্ধ প্রথমটির 2 গুণ। একই বলে দ্বিতীয়টির দৈর্ঘ্য বৃদ্ধি প্রথমটির কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"2"},{"key":"d","text":"$\\frac{1}{4}$"}]$j$::jsonb, 'engine:HP1.7.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 2) and not exists (select 1 from questions x where x.body = $j$একই উপাদানের দুটি তারের দৈর্ঘ্য সমান, কিন্তু দ্বিতীয়টির ব্যাসার্ধ প্রথমটির 2 গুণ। একই বলে দ্বিতীয়টির দৈর্ঘ্য বৃদ্ধি প্রথমটির কত গুণ?$j$ and x.source_note = 'engine:HP1.7.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$l = FL/(πr²Y) ∝ 1/r²।
→ 1/4 গুণ।

অন্যগুলো কেন নয়:
- **ক:** মোটা তার কম প্রসারিত হয়।
- **খ:** l ∝ 1/A ∝ 1/r²।
- **গ:** l = FL/(AY), A ∝ r²।

> একই বল ও উপাদানে l ∝ L/r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একই উপাদানের দুটি তারের দৈর্ঘ্য সমান, কিন্তু দ্বিতীয়টির ব্যাসার্ধ প্রথমটির 3 গুণ। একই বলে দ্বিতীয়টির দৈর্ঘ্য বৃদ্ধি প্রথমটির কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9"},{"key":"b","text":"$\\frac{1}{9}$"},{"key":"c","text":"3"},{"key":"d","text":"$\\frac{1}{3}$"}]$j$::jsonb, 'engine:HP1.7.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 2) and not exists (select 1 from questions x where x.body = $j$একই উপাদানের দুটি তারের দৈর্ঘ্য সমান, কিন্তু দ্বিতীয়টির ব্যাসার্ধ প্রথমটির 3 গুণ। একই বলে দ্বিতীয়টির দৈর্ঘ্য বৃদ্ধি প্রথমটির কত গুণ?$j$ and x.source_note = 'engine:HP1.7.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$l = FL/(πr²Y) ∝ 1/r²।
→ 1/9 গুণ।

অন্যগুলো কেন নয়:
- **ক:** মোটা তার কম প্রসারিত হয়।
- **গ:** l = FL/(AY), A ∝ r²।
- **ঘ:** l ∝ 1/A ∝ 1/r²।

> একই বল ও উপাদানে l ∝ L/r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একই উপাদানের দুটি তারের দৈর্ঘ্য সমান, কিন্তু দ্বিতীয়টির ব্যাসার্ধ প্রথমটির 2 গুণ। একই বলে দ্বিতীয়টির দৈর্ঘ্য বৃদ্ধি প্রথমটির কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"$\\frac{1}{4}$"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HP1.7.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 2) and not exists (select 1 from questions x where x.body = $j$একই উপাদানের দুটি তারের দৈর্ঘ্য সমান, কিন্তু দ্বিতীয়টির ব্যাসার্ধ প্রথমটির 2 গুণ। একই বলে দ্বিতীয়টির দৈর্ঘ্য বৃদ্ধি প্রথমটির কত গুণ?$j$ and x.source_note = 'engine:HP1.7.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$l = FL/(πr²Y) ∝ 1/r²।
→ 1/4 গুণ।

অন্যগুলো কেন নয়:
- **ক:** মোটা তার কম প্রসারিত হয়।
- **খ:** l ∝ 1/A ∝ 1/r²।
- **ঘ:** l = FL/(AY), A ∝ r²।

> একই বল ও উপাদানে l ∝ L/r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একই উপাদানের দুটি তারের দৈর্ঘ্য সমান, কিন্তু দ্বিতীয়টির ব্যাসার্ধ প্রথমটির 2 গুণ। একই বলে দ্বিতীয়টির দৈর্ঘ্য বৃদ্ধি প্রথমটির কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"$\\frac{1}{4}$"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HP1.7.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 2) and not exists (select 1 from questions x where x.body = $j$একই উপাদানের দুটি তারের দৈর্ঘ্য সমান, কিন্তু দ্বিতীয়টির ব্যাসার্ধ প্রথমটির 2 গুণ। একই বলে দ্বিতীয়টির দৈর্ঘ্য বৃদ্ধি প্রথমটির কত গুণ?$j$ and x.source_note = 'engine:HP1.7.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$l = FL/(πr²Y) ∝ 1/r²।
→ 1/4 গুণ।

অন্যগুলো কেন নয়:
- **ক:** l = FL/(AY), A ∝ r²।
- **খ:** l ∝ 1/A ∝ 1/r²।
- **ঘ:** মোটা তার কম প্রসারিত হয়।

> একই বল ও উপাদানে l ∝ L/r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একই উপাদানের দুটি তারের দৈর্ঘ্য সমান, কিন্তু দ্বিতীয়টির ব্যাসার্ধ প্রথমটির 3 গুণ। একই বলে দ্বিতীয়টির দৈর্ঘ্য বৃদ্ধি প্রথমটির কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9"},{"key":"b","text":"3"},{"key":"c","text":"$\\frac{1}{9}$"},{"key":"d","text":"$\\frac{1}{3}$"}]$j$::jsonb, 'engine:HP1.7.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 2) and not exists (select 1 from questions x where x.body = $j$একই উপাদানের দুটি তারের দৈর্ঘ্য সমান, কিন্তু দ্বিতীয়টির ব্যাসার্ধ প্রথমটির 3 গুণ। একই বলে দ্বিতীয়টির দৈর্ঘ্য বৃদ্ধি প্রথমটির কত গুণ?$j$ and x.source_note = 'engine:HP1.7.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$l = FL/(πr²Y) ∝ 1/r²।
→ 1/9 গুণ।

অন্যগুলো কেন নয়:
- **ক:** মোটা তার কম প্রসারিত হয়।
- **খ:** l = FL/(AY), A ∝ r²।
- **ঘ:** l ∝ 1/A ∝ 1/r²।

> একই বল ও উপাদানে l ∝ L/r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একই উপাদানের দুটি তারের দৈর্ঘ্য সমান, কিন্তু দ্বিতীয়টির ব্যাসার্ধ প্রথমটির 2 গুণ। একই বলে দ্বিতীয়টির দৈর্ঘ্য বৃদ্ধি প্রথমটির কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{2}$"},{"key":"b","text":"2"},{"key":"c","text":"$\\frac{1}{4}$"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HP1.7.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 2) and not exists (select 1 from questions x where x.body = $j$একই উপাদানের দুটি তারের দৈর্ঘ্য সমান, কিন্তু দ্বিতীয়টির ব্যাসার্ধ প্রথমটির 2 গুণ। একই বলে দ্বিতীয়টির দৈর্ঘ্য বৃদ্ধি প্রথমটির কত গুণ?$j$ and x.source_note = 'engine:HP1.7.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$l = FL/(πr²Y) ∝ 1/r²।
→ 1/4 গুণ।

অন্যগুলো কেন নয়:
- **ক:** l ∝ 1/A ∝ 1/r²।
- **খ:** l = FL/(AY), A ∝ r²।
- **ঘ:** মোটা তার কম প্রসারিত হয়।

> একই বল ও উপাদানে l ∝ L/r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একই উপাদানের দুটি তারের দৈর্ঘ্য সমান, কিন্তু দ্বিতীয়টির ব্যাসার্ধ প্রথমটির 2 গুণ। একই বলে দ্বিতীয়টির দৈর্ঘ্য বৃদ্ধি প্রথমটির কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{4}$"},{"key":"b","text":"2"},{"key":"c","text":"4"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb, 'engine:HP1.7.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 2) and not exists (select 1 from questions x where x.body = $j$একই উপাদানের দুটি তারের দৈর্ঘ্য সমান, কিন্তু দ্বিতীয়টির ব্যাসার্ধ প্রথমটির 2 গুণ। একই বলে দ্বিতীয়টির দৈর্ঘ্য বৃদ্ধি প্রথমটির কত গুণ?$j$ and x.source_note = 'engine:HP1.7.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$l = FL/(πr²Y) ∝ 1/r²।
→ 1/4 গুণ।

অন্যগুলো কেন নয়:
- **খ:** l = FL/(AY), A ∝ r²।
- **গ:** মোটা তার কম প্রসারিত হয়।
- **ঘ:** l ∝ 1/A ∝ 1/r²।

> একই বল ও উপাদানে l ∝ L/r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একই উপাদানের দুটি তারের দৈর্ঘ্য সমান, কিন্তু দ্বিতীয়টির ব্যাসার্ধ প্রথমটির 2 গুণ। একই বলে দ্বিতীয়টির দৈর্ঘ্য বৃদ্ধি প্রথমটির কত গুণ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"$\\frac{1}{4}$"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HP1.7.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 2) and not exists (select 1 from questions x where x.body = $j$একই উপাদানের দুটি তারের দৈর্ঘ্য সমান, কিন্তু দ্বিতীয়টির ব্যাসার্ধ প্রথমটির 2 গুণ। একই বলে দ্বিতীয়টির দৈর্ঘ্য বৃদ্ধি প্রথমটির কত গুণ?$j$ and x.source_note = 'engine:HP1.7.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$l = FL/(πr²Y) ∝ 1/r²।
→ 1/4 গুণ।

অন্যগুলো কেন নয়:
- **ক:** মোটা তার কম প্রসারিত হয়।
- **গ:** l ∝ 1/A ∝ 1/r²।
- **ঘ:** l = FL/(AY), A ∝ r²।

> একই বল ও উপাদানে l ∝ L/r²।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.7.3.t001', pg_temp.tid('phy1', 7, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.7.3.t001","topic":3,"level":2,"vars":{"F":{"set":[50,100,200,400]},"e":{"set":[1,2,4,5]}},"variants":[{"stems":["একটি তারে {F} N বল প্রয়োগে দৈর্ঘ্য {e} mm বাড়ল। তারে সঞ্চিত স্থিতিস্থাপক বিভব শক্তি কত?"],"answer":"F*e/2000","unit":"J","format":"auto","distractors":[{"expr":"F*e/1000","why":"W = ½Fl।"},{"expr":"F*e/2","why":"mm → m।"},{"expr":"F*e/4000","why":"½ একবারই।"}],"solution":["W = ½ × বল × দৈর্ঘ্য বৃদ্ধি = ½ × {F} × {e}×10⁻³।","= {=F*e/2000} J।"]}],"concept":["স্থিতিস্থাপক বিভব শক্তি = ½Fl = ½ × পীড়ন × বিকৃতি × আয়তন।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারে 100 N বল প্রয়োগে দৈর্ঘ্য 4 mm বাড়ল। তারে সঞ্চিত স্থিতিস্থাপক বিভব শক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.4 J"},{"key":"b","text":"0.2 J"},{"key":"c","text":"200 J"},{"key":"d","text":"0.1 J"}]$j$::jsonb, 'engine:HP1.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 3) and not exists (select 1 from questions x where x.body = $j$একটি তারে 100 N বল প্রয়োগে দৈর্ঘ্য 4 mm বাড়ল। তারে সঞ্চিত স্থিতিস্থাপক বিভব শক্তি কত?$j$ and x.source_note = 'engine:HP1.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$W = ½ × বল × দৈর্ঘ্য বৃদ্ধি = ½ × 100 × 4×10⁻³।
= 0.2 J।

অন্যগুলো কেন নয়:
- **ক:** W = ½Fl।
- **গ:** mm → m।
- **ঘ:** ½ একবারই।

> স্থিতিস্থাপক বিভব শক্তি = ½Fl = ½ × পীড়ন × বিকৃতি × আয়তন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারে 400 N বল প্রয়োগে দৈর্ঘ্য 4 mm বাড়ল। তারে সঞ্চিত স্থিতিস্থাপক বিভব শক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.8 J"},{"key":"b","text":"800 J"},{"key":"c","text":"1.6 J"},{"key":"d","text":"0.4 J"}]$j$::jsonb, 'engine:HP1.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 3) and not exists (select 1 from questions x where x.body = $j$একটি তারে 400 N বল প্রয়োগে দৈর্ঘ্য 4 mm বাড়ল। তারে সঞ্চিত স্থিতিস্থাপক বিভব শক্তি কত?$j$ and x.source_note = 'engine:HP1.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$W = ½ × বল × দৈর্ঘ্য বৃদ্ধি = ½ × 400 × 4×10⁻³।
= 0.8 J।

অন্যগুলো কেন নয়:
- **খ:** mm → m।
- **গ:** W = ½Fl।
- **ঘ:** ½ একবারই।

> স্থিতিস্থাপক বিভব শক্তি = ½Fl = ½ × পীড়ন × বিকৃতি × আয়তন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারে 200 N বল প্রয়োগে দৈর্ঘ্য 1 mm বাড়ল। তারে সঞ্চিত স্থিতিস্থাপক বিভব শক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.2 J"},{"key":"b","text":"0.1 J"},{"key":"c","text":"0.05 J"},{"key":"d","text":"100 J"}]$j$::jsonb, 'engine:HP1.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 3) and not exists (select 1 from questions x where x.body = $j$একটি তারে 200 N বল প্রয়োগে দৈর্ঘ্য 1 mm বাড়ল। তারে সঞ্চিত স্থিতিস্থাপক বিভব শক্তি কত?$j$ and x.source_note = 'engine:HP1.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$W = ½ × বল × দৈর্ঘ্য বৃদ্ধি = ½ × 200 × 1×10⁻³।
= 0.1 J।

অন্যগুলো কেন নয়:
- **ক:** W = ½Fl।
- **গ:** ½ একবারই।
- **ঘ:** mm → m।

> স্থিতিস্থাপক বিভব শক্তি = ½Fl = ½ × পীড়ন × বিকৃতি × আয়তন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারে 400 N বল প্রয়োগে দৈর্ঘ্য 5 mm বাড়ল। তারে সঞ্চিত স্থিতিস্থাপক বিভব শক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 J"},{"key":"b","text":"1 J"},{"key":"c","text":"0.5 J"},{"key":"d","text":"1000 J"}]$j$::jsonb, 'engine:HP1.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 3) and not exists (select 1 from questions x where x.body = $j$একটি তারে 400 N বল প্রয়োগে দৈর্ঘ্য 5 mm বাড়ল। তারে সঞ্চিত স্থিতিস্থাপক বিভব শক্তি কত?$j$ and x.source_note = 'engine:HP1.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$W = ½ × বল × দৈর্ঘ্য বৃদ্ধি = ½ × 400 × 5×10⁻³।
= 1 J।

অন্যগুলো কেন নয়:
- **ক:** W = ½Fl।
- **গ:** ½ একবারই।
- **ঘ:** mm → m।

> স্থিতিস্থাপক বিভব শক্তি = ½Fl = ½ × পীড়ন × বিকৃতি × আয়তন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারে 200 N বল প্রয়োগে দৈর্ঘ্য 5 mm বাড়ল। তারে সঞ্চিত স্থিতিস্থাপক বিভব শক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"500 J"},{"key":"b","text":"1 J"},{"key":"c","text":"0.5 J"},{"key":"d","text":"0.25 J"}]$j$::jsonb, 'engine:HP1.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 3) and not exists (select 1 from questions x where x.body = $j$একটি তারে 200 N বল প্রয়োগে দৈর্ঘ্য 5 mm বাড়ল। তারে সঞ্চিত স্থিতিস্থাপক বিভব শক্তি কত?$j$ and x.source_note = 'engine:HP1.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$W = ½ × বল × দৈর্ঘ্য বৃদ্ধি = ½ × 200 × 5×10⁻³।
= 0.5 J।

অন্যগুলো কেন নয়:
- **ক:** mm → m।
- **খ:** W = ½Fl।
- **ঘ:** ½ একবারই।

> স্থিতিস্থাপক বিভব শক্তি = ½Fl = ½ × পীড়ন × বিকৃতি × আয়তন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারে 50 N বল প্রয়োগে দৈর্ঘ্য 5 mm বাড়ল। তারে সঞ্চিত স্থিতিস্থাপক বিভব শক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"125 J"},{"key":"b","text":"0.25 J"},{"key":"c","text":"$\\frac{9}{8}$ J"},{"key":"d","text":"$\\frac{1}{8}$ J"}]$j$::jsonb, 'engine:HP1.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 3) and not exists (select 1 from questions x where x.body = $j$একটি তারে 50 N বল প্রয়োগে দৈর্ঘ্য 5 mm বাড়ল। তারে সঞ্চিত স্থিতিস্থাপক বিভব শক্তি কত?$j$ and x.source_note = 'engine:HP1.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$W = ½ × বল × দৈর্ঘ্য বৃদ্ধি = ½ × 50 × 5×10⁻³।
= $\frac{1}{8}$ J।

অন্যগুলো কেন নয়:
- **ক:** mm → m।
- **খ:** W = ½Fl।
- **গ:** A common slip value — recheck each step.

> স্থিতিস্থাপক বিভব শক্তি = ½Fl = ½ × পীড়ন × বিকৃতি × আয়তন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারে 100 N বল প্রয়োগে দৈর্ঘ্য 5 mm বাড়ল। তারে সঞ্চিত স্থিতিস্থাপক বিভব শক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.25 J"},{"key":"b","text":"$\\frac{1}{8}$ J"},{"key":"c","text":"0.5 J"},{"key":"d","text":"250 J"}]$j$::jsonb, 'engine:HP1.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 3) and not exists (select 1 from questions x where x.body = $j$একটি তারে 100 N বল প্রয়োগে দৈর্ঘ্য 5 mm বাড়ল। তারে সঞ্চিত স্থিতিস্থাপক বিভব শক্তি কত?$j$ and x.source_note = 'engine:HP1.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$W = ½ × বল × দৈর্ঘ্য বৃদ্ধি = ½ × 100 × 5×10⁻³।
= 0.25 J।

অন্যগুলো কেন নয়:
- **খ:** ½ একবারই।
- **গ:** W = ½Fl।
- **ঘ:** mm → m।

> স্থিতিস্থাপক বিভব শক্তি = ½Fl = ½ × পীড়ন × বিকৃতি × আয়তন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারে 200 N বল প্রয়োগে দৈর্ঘ্য 5 mm বাড়ল। তারে সঞ্চিত স্থিতিস্থাপক বিভব শক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.25 J"},{"key":"b","text":"1 J"},{"key":"c","text":"0.5 J"},{"key":"d","text":"500 J"}]$j$::jsonb, 'engine:HP1.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 3) and not exists (select 1 from questions x where x.body = $j$একটি তারে 200 N বল প্রয়োগে দৈর্ঘ্য 5 mm বাড়ল। তারে সঞ্চিত স্থিতিস্থাপক বিভব শক্তি কত?$j$ and x.source_note = 'engine:HP1.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$W = ½ × বল × দৈর্ঘ্য বৃদ্ধি = ½ × 200 × 5×10⁻³।
= 0.5 J।

অন্যগুলো কেন নয়:
- **ক:** ½ একবারই।
- **খ:** W = ½Fl।
- **ঘ:** mm → m।

> স্থিতিস্থাপক বিভব শক্তি = ½Fl = ½ × পীড়ন × বিকৃতি × আয়তন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারে 200 N বল প্রয়োগে দৈর্ঘ্য 4 mm বাড়ল। তারে সঞ্চিত স্থিতিস্থাপক বিভব শক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.4 J"},{"key":"b","text":"0.2 J"},{"key":"c","text":"400 J"},{"key":"d","text":"0.8 J"}]$j$::jsonb, 'engine:HP1.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 3) and not exists (select 1 from questions x where x.body = $j$একটি তারে 200 N বল প্রয়োগে দৈর্ঘ্য 4 mm বাড়ল। তারে সঞ্চিত স্থিতিস্থাপক বিভব শক্তি কত?$j$ and x.source_note = 'engine:HP1.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$W = ½ × বল × দৈর্ঘ্য বৃদ্ধি = ½ × 200 × 4×10⁻³।
= 0.4 J।

অন্যগুলো কেন নয়:
- **খ:** ½ একবারই।
- **গ:** mm → m।
- **ঘ:** W = ½Fl।

> স্থিতিস্থাপক বিভব শক্তি = ½Fl = ½ × পীড়ন × বিকৃতি × আয়তন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারে 50 N বল প্রয়োগে দৈর্ঘ্য 1 mm বাড়ল। তারে সঞ্চিত স্থিতিস্থাপক বিভব শক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$2.5\\times10^{-2}$ J"},{"key":"b","text":"25 J"},{"key":"c","text":"$7.5\\times10^{-2}$ J"},{"key":"d","text":"0.05 J"}]$j$::jsonb, 'engine:HP1.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 3) and not exists (select 1 from questions x where x.body = $j$একটি তারে 50 N বল প্রয়োগে দৈর্ঘ্য 1 mm বাড়ল। তারে সঞ্চিত স্থিতিস্থাপক বিভব শক্তি কত?$j$ and x.source_note = 'engine:HP1.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$W = ½ × বল × দৈর্ঘ্য বৃদ্ধি = ½ × 50 × 1×10⁻³।
= $2.5\times10^{-2}$ J।

অন্যগুলো কেন নয়:
- **খ:** mm → m।
- **গ:** A common slip value — recheck each step.
- **ঘ:** W = ½Fl।

> স্থিতিস্থাপক বিভব শক্তি = ½Fl = ½ × পীড়ন × বিকৃতি × আয়তন।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.7.4.t001', pg_temp.tid('phy1', 7, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.7.4.t001","topic":4,"level":2,"vars":{"k":{"set":[2,3,4]}},"variants":[{"stems":["সান্দ্র তরলে পড়ন্ত একটি গোলকের ব্যাসার্ধ {k} গুণ করলে প্রান্তিক বেগ কত গুণ হবে?"],"answer":"k*k","format":"int","distractors":[{"expr":"k","why":"v ∝ r²।"},{"expr":"k*k*k","why":"v = 2r²(ρ − σ)g/9η।"},{"expr":"1/k","why":"বড় গোলক দ্রুত পড়ে।"}],"solution":["v = 2r²(ρ − σ)g/(9η) ∝ r²।","→ {=k*k} গুণ।"]}],"concept":["স্টোকস: F = 6πηrv; প্রান্তিক বেগ ∝ r²।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সান্দ্র তরলে পড়ন্ত একটি গোলকের ব্যাসার্ধ 3 গুণ করলে প্রান্তিক বেগ কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"27"},{"key":"b","text":"9"},{"key":"c","text":"18"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HP1.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 4) and not exists (select 1 from questions x where x.body = $j$সান্দ্র তরলে পড়ন্ত একটি গোলকের ব্যাসার্ধ 3 গুণ করলে প্রান্তিক বেগ কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v = 2r²(ρ − σ)g/(9η) ∝ r²।
→ 9 গুণ।

অন্যগুলো কেন নয়:
- **ক:** v = 2r²(ρ − σ)g/9η।
- **গ:** A common slip value — recheck each step.
- **ঘ:** v ∝ r²।

> স্টোকস: F = 6πηrv; প্রান্তিক বেগ ∝ r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সান্দ্র তরলে পড়ন্ত একটি গোলকের ব্যাসার্ধ 2 গুণ করলে প্রান্তিক বেগ কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"2"},{"key":"c","text":"8"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HP1.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 4) and not exists (select 1 from questions x where x.body = $j$সান্দ্র তরলে পড়ন্ত একটি গোলকের ব্যাসার্ধ 2 গুণ করলে প্রান্তিক বেগ কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = 2r²(ρ − σ)g/(9η) ∝ r²।
→ 4 গুণ।

অন্যগুলো কেন নয়:
- **খ:** v ∝ r²।
- **গ:** v = 2r²(ρ − σ)g/9η।
- **ঘ:** A common slip value — recheck each step.

> স্টোকস: F = 6πηrv; প্রান্তিক বেগ ∝ r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সান্দ্র তরলে পড়ন্ত একটি গোলকের ব্যাসার্ধ 3 গুণ করলে প্রান্তিক বেগ কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"18"},{"key":"b","text":"27"},{"key":"c","text":"9"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HP1.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 4) and not exists (select 1 from questions x where x.body = $j$সান্দ্র তরলে পড়ন্ত একটি গোলকের ব্যাসার্ধ 3 গুণ করলে প্রান্তিক বেগ কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = 2r²(ρ − σ)g/(9η) ∝ r²।
→ 9 গুণ।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** v = 2r²(ρ − σ)g/9η।
- **ঘ:** v ∝ r²।

> স্টোকস: F = 6πηrv; প্রান্তিক বেগ ∝ r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সান্দ্র তরলে পড়ন্ত একটি গোলকের ব্যাসার্ধ 2 গুণ করলে প্রান্তিক বেগ কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"4"},{"key":"c","text":"8"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HP1.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 4) and not exists (select 1 from questions x where x.body = $j$সান্দ্র তরলে পড়ন্ত একটি গোলকের ব্যাসার্ধ 2 গুণ করলে প্রান্তিক বেগ কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v = 2r²(ρ − σ)g/(9η) ∝ r²।
→ 4 গুণ।

অন্যগুলো কেন নয়:
- **ক:** v ∝ r²।
- **গ:** v = 2r²(ρ − σ)g/9η।
- **ঘ:** A common slip value — recheck each step.

> স্টোকস: F = 6πηrv; প্রান্তিক বেগ ∝ r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সান্দ্র তরলে পড়ন্ত একটি গোলকের ব্যাসার্ধ 2 গুণ করলে প্রান্তিক বেগ কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"5"},{"key":"c","text":"8"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HP1.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 4) and not exists (select 1 from questions x where x.body = $j$সান্দ্র তরলে পড়ন্ত একটি গোলকের ব্যাসার্ধ 2 গুণ করলে প্রান্তিক বেগ কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = 2r²(ρ − σ)g/(9η) ∝ r²।
→ 4 গুণ।

অন্যগুলো কেন নয়:
- **ক:** v ∝ r²।
- **খ:** A common slip value — recheck each step.
- **গ:** v = 2r²(ρ − σ)g/9η।

> স্টোকস: F = 6πηrv; প্রান্তিক বেগ ∝ r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সান্দ্র তরলে পড়ন্ত একটি গোলকের ব্যাসার্ধ 4 গুণ করলে প্রান্তিক বেগ কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"64"},{"key":"b","text":"32"},{"key":"c","text":"4"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:HP1.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 4) and not exists (select 1 from questions x where x.body = $j$সান্দ্র তরলে পড়ন্ত একটি গোলকের ব্যাসার্ধ 4 গুণ করলে প্রান্তিক বেগ কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = 2r²(ρ − σ)g/(9η) ∝ r²।
→ 16 গুণ।

অন্যগুলো কেন নয়:
- **ক:** v = 2r²(ρ − σ)g/9η।
- **খ:** A common slip value — recheck each step.
- **গ:** v ∝ r²।

> স্টোকস: F = 6πηrv; প্রান্তিক বেগ ∝ r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সান্দ্র তরলে পড়ন্ত একটি গোলকের ব্যাসার্ধ 3 গুণ করলে প্রান্তিক বেগ কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"27"},{"key":"b","text":"3"},{"key":"c","text":"9"},{"key":"d","text":"18"}]$j$::jsonb, 'engine:HP1.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 4) and not exists (select 1 from questions x where x.body = $j$সান্দ্র তরলে পড়ন্ত একটি গোলকের ব্যাসার্ধ 3 গুণ করলে প্রান্তিক বেগ কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = 2r²(ρ − σ)g/(9η) ∝ r²।
→ 9 গুণ।

অন্যগুলো কেন নয়:
- **ক:** v = 2r²(ρ − σ)g/9η।
- **খ:** v ∝ r²।
- **ঘ:** A common slip value — recheck each step.

> স্টোকস: F = 6πηrv; প্রান্তিক বেগ ∝ r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সান্দ্র তরলে পড়ন্ত একটি গোলকের ব্যাসার্ধ 2 গুণ করলে প্রান্তিক বেগ কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"5"},{"key":"c","text":"4"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HP1.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 4) and not exists (select 1 from questions x where x.body = $j$সান্দ্র তরলে পড়ন্ত একটি গোলকের ব্যাসার্ধ 2 গুণ করলে প্রান্তিক বেগ কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = 2r²(ρ − σ)g/(9η) ∝ r²।
→ 4 গুণ।

অন্যগুলো কেন নয়:
- **ক:** v = 2r²(ρ − σ)g/9η।
- **খ:** A common slip value — recheck each step.
- **ঘ:** v ∝ r²।

> স্টোকস: F = 6πηrv; প্রান্তিক বেগ ∝ r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সান্দ্র তরলে পড়ন্ত একটি গোলকের ব্যাসার্ধ 4 গুণ করলে প্রান্তিক বেগ কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"16"},{"key":"c","text":"64"},{"key":"d","text":"32"}]$j$::jsonb, 'engine:HP1.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 4) and not exists (select 1 from questions x where x.body = $j$সান্দ্র তরলে পড়ন্ত একটি গোলকের ব্যাসার্ধ 4 গুণ করলে প্রান্তিক বেগ কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v = 2r²(ρ − σ)g/(9η) ∝ r²।
→ 16 গুণ।

অন্যগুলো কেন নয়:
- **ক:** v ∝ r²।
- **গ:** v = 2r²(ρ − σ)g/9η।
- **ঘ:** A common slip value — recheck each step.

> স্টোকস: F = 6πηrv; প্রান্তিক বেগ ∝ r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সান্দ্র তরলে পড়ন্ত একটি গোলকের ব্যাসার্ধ 2 গুণ করলে প্রান্তিক বেগ কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"8"},{"key":"c","text":"4"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HP1.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 4) and not exists (select 1 from questions x where x.body = $j$সান্দ্র তরলে পড়ন্ত একটি গোলকের ব্যাসার্ধ 2 গুণ করলে প্রান্তিক বেগ কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = 2r²(ρ − σ)g/(9η) ∝ r²।
→ 4 গুণ।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** v = 2r²(ρ − σ)g/9η।
- **ঘ:** v ∝ r²।

> স্টোকস: F = 6πηrv; প্রান্তিক বেগ ∝ r²।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.7.5.t001', pg_temp.tid('phy1', 7, 5), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.7.5.t001","topic":5,"level":2,"vars":{"k":{"set":[2,3,4]}},"variants":[{"stems":["কৈশিক নলের ব্যাসার্ধ {k} গুণ করলে পানির উত্থানের উচ্চতা কত গুণ হবে?"],"answer":"1/k","format":"frac","distractors":[{"expr":"k","why":"h ∝ 1/r — সরু নলে বেশি ওঠে।"},{"expr":"1/k^2","why":"h = 2T cosθ/(rρg) ∝ 1/r।"},{"expr":"1","why":"h, r এর ওপর নির্ভর করে।"}],"solution":["h = 2T cosθ/(rρg) ∝ 1/r।","→ 1/{k} গুণ।"]}],"concept":["জুরিনের সূত্র: h ∝ 1/r।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কৈশিক নলের ব্যাসার্ধ 2 গুণ করলে পানির উত্থানের উচ্চতা কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"$\\frac{1}{4}$"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HP1.7.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$কৈশিক নলের ব্যাসার্ধ 2 গুণ করলে পানির উত্থানের উচ্চতা কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.7.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$h = 2T cosθ/(rρg) ∝ 1/r।
→ 1/2 গুণ।

অন্যগুলো কেন নয়:
- **ক:** h, r এর ওপর নির্ভর করে।
- **খ:** h = 2T cosθ/(rρg) ∝ 1/r।
- **ঘ:** h ∝ 1/r — সরু নলে বেশি ওঠে।

> জুরিনের সূত্র: h ∝ 1/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কৈশিক নলের ব্যাসার্ধ 4 গুণ করলে পানির উত্থানের উচ্চতা কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{4}$"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"4"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HP1.7.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$কৈশিক নলের ব্যাসার্ধ 4 গুণ করলে পানির উত্থানের উচ্চতা কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.7.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$h = 2T cosθ/(rρg) ∝ 1/r।
→ 1/4 গুণ।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** h ∝ 1/r — সরু নলে বেশি ওঠে।
- **ঘ:** h, r এর ওপর নির্ভর করে।

> জুরিনের সূত্র: h ∝ 1/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কৈশিক নলের ব্যাসার্ধ 2 গুণ করলে পানির উত্থানের উচ্চতা কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"2"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"$\\frac{1}{4}$"}]$j$::jsonb, 'engine:HP1.7.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$কৈশিক নলের ব্যাসার্ধ 2 গুণ করলে পানির উত্থানের উচ্চতা কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.7.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$h = 2T cosθ/(rρg) ∝ 1/r।
→ 1/2 গুণ।

অন্যগুলো কেন নয়:
- **ক:** h, r এর ওপর নির্ভর করে।
- **খ:** h ∝ 1/r — সরু নলে বেশি ওঠে।
- **ঘ:** h = 2T cosθ/(rρg) ∝ 1/r।

> জুরিনের সূত্র: h ∝ 1/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কৈশিক নলের ব্যাসার্ধ 4 গুণ করলে পানির উত্থানের উচ্চতা কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{4}$"},{"key":"b","text":"4"},{"key":"c","text":"1"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb, 'engine:HP1.7.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$কৈশিক নলের ব্যাসার্ধ 4 গুণ করলে পানির উত্থানের উচ্চতা কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.7.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$h = 2T cosθ/(rρg) ∝ 1/r।
→ 1/4 গুণ।

অন্যগুলো কেন নয়:
- **খ:** h ∝ 1/r — সরু নলে বেশি ওঠে।
- **গ:** h, r এর ওপর নির্ভর করে।
- **ঘ:** A common slip value — recheck each step.

> জুরিনের সূত্র: h ∝ 1/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কৈশিক নলের ব্যাসার্ধ 3 গুণ করলে পানির উত্থানের উচ্চতা কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"$\\frac{1}{9}$"},{"key":"c","text":"$\\frac{1}{3}$"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HP1.7.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$কৈশিক নলের ব্যাসার্ধ 3 গুণ করলে পানির উত্থানের উচ্চতা কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.7.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$h = 2T cosθ/(rρg) ∝ 1/r।
→ 1/3 গুণ।

অন্যগুলো কেন নয়:
- **ক:** h ∝ 1/r — সরু নলে বেশি ওঠে।
- **খ:** h = 2T cosθ/(rρg) ∝ 1/r।
- **ঘ:** h, r এর ওপর নির্ভর করে।

> জুরিনের সূত্র: h ∝ 1/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কৈশিক নলের ব্যাসার্ধ 3 গুণ করলে পানির উত্থানের উচ্চতা কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{9}$"},{"key":"b","text":"1"},{"key":"c","text":"$\\frac{1}{3}$"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HP1.7.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$কৈশিক নলের ব্যাসার্ধ 3 গুণ করলে পানির উত্থানের উচ্চতা কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.7.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$h = 2T cosθ/(rρg) ∝ 1/r।
→ 1/3 গুণ।

অন্যগুলো কেন নয়:
- **ক:** h = 2T cosθ/(rρg) ∝ 1/r।
- **খ:** h, r এর ওপর নির্ভর করে।
- **ঘ:** h ∝ 1/r — সরু নলে বেশি ওঠে।

> জুরিনের সূত্র: h ∝ 1/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কৈশিক নলের ব্যাসার্ধ 2 গুণ করলে পানির উত্থানের উচ্চতা কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"$\\frac{1}{4}$"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HP1.7.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$কৈশিক নলের ব্যাসার্ধ 2 গুণ করলে পানির উত্থানের উচ্চতা কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.7.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$h = 2T cosθ/(rρg) ∝ 1/r।
→ 1/2 গুণ।

অন্যগুলো কেন নয়:
- **ক:** h ∝ 1/r — সরু নলে বেশি ওঠে।
- **গ:** h = 2T cosθ/(rρg) ∝ 1/r।
- **ঘ:** h, r এর ওপর নির্ভর করে।

> জুরিনের সূত্র: h ∝ 1/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কৈশিক নলের ব্যাসার্ধ 4 গুণ করলে পানির উত্থানের উচ্চতা কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{2}$"},{"key":"b","text":"4"},{"key":"c","text":"$\\frac{1}{4}$"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HP1.7.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$কৈশিক নলের ব্যাসার্ধ 4 গুণ করলে পানির উত্থানের উচ্চতা কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.7.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$h = 2T cosθ/(rρg) ∝ 1/r।
→ 1/4 গুণ।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** h ∝ 1/r — সরু নলে বেশি ওঠে।
- **ঘ:** h, r এর ওপর নির্ভর করে।

> জুরিনের সূত্র: h ∝ 1/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কৈশিক নলের ব্যাসার্ধ 4 গুণ করলে পানির উত্থানের উচ্চতা কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{4}$"},{"key":"b","text":"1"},{"key":"c","text":"4"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb, 'engine:HP1.7.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$কৈশিক নলের ব্যাসার্ধ 4 গুণ করলে পানির উত্থানের উচ্চতা কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.7.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$h = 2T cosθ/(rρg) ∝ 1/r।
→ 1/4 গুণ।

অন্যগুলো কেন নয়:
- **খ:** h, r এর ওপর নির্ভর করে।
- **গ:** h ∝ 1/r — সরু নলে বেশি ওঠে।
- **ঘ:** A common slip value — recheck each step.

> জুরিনের সূত্র: h ∝ 1/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কৈশিক নলের ব্যাসার্ধ 3 গুণ করলে পানির উত্থানের উচ্চতা কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"3"},{"key":"c","text":"$\\frac{1}{3}$"},{"key":"d","text":"$\\frac{1}{9}$"}]$j$::jsonb, 'engine:HP1.7.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$কৈশিক নলের ব্যাসার্ধ 3 গুণ করলে পানির উত্থানের উচ্চতা কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.7.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$h = 2T cosθ/(rρg) ∝ 1/r।
→ 1/3 গুণ।

অন্যগুলো কেন নয়:
- **ক:** h, r এর ওপর নির্ভর করে।
- **খ:** h ∝ 1/r — সরু নলে বেশি ওঠে।
- **ঘ:** h = 2T cosθ/(rρg) ∝ 1/r।

> জুরিনের সূত্র: h ∝ 1/r।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.7.5.p001', pg_temp.tid('phy1', 7, 5), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HP1.7.5.p001","topic":5,"level":2,"stems":{"pick_true":["পৃষ্ঠটান ও সান্দ্রতা সম্পর্কে কোনটি সঠিক?"],"pick_false":["কোনটি সঠিক নয়?"]},"true":[{"text":"তাপমাত্রা বাড়লে তরলের পৃষ্ঠটান কমে।","why":"আন্তঃআণবিক বল দুর্বল হয়।"},{"text":"সাবান মেশালে পানির পৃষ্ঠটান কমে।","why":"তাই ময়লা ধোয়া সহজ।"},{"text":"পারদ কাচের কৈশিক নলে নেমে যায়।","why":"স্পর্শ কোণ স্থূলকোণ।"},{"text":"তাপমাত্রা বাড়লে তরলের সান্দ্রতা কমে।","why":"মধু গরম করলে পাতলা হয়।"},{"text":"বৃষ্টির ফোঁটা গোলাকার হয় পৃষ্ঠটানের কারণে।","why":"ন্যূনতম পৃষ্ঠক্ষেত্র।"}],"false":[{"text":"তাপমাত্রা বাড়লে তরলের সান্দ্রতা বাড়ে।","why":"তরলে কমে (গ্যাসে বাড়ে)।"},{"text":"পারদ কাচের নলে উপরে ওঠে।","why":"নেমে যায়।"},{"text":"সাবান মেশালে পৃষ্ঠটান বাড়ে।","why":"কমে।"},{"text":"সরু নলে পানি কম ওঠে।","why":"বেশি ওঠে।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পৃষ্ঠটান ও সান্দ্রতা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"পারদ কাচের নলে উপরে ওঠে।"},{"key":"b","text":"তাপমাত্রা বাড়লে তরলের সান্দ্রতা বাড়ে।"},{"key":"c","text":"সাবান মেশালে পানির পৃষ্ঠটান কমে।"},{"key":"d","text":"সরু নলে পানি কম ওঠে।"}]$j$::jsonb, 'engine:HP1.7.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$পৃষ্ঠটান ও সান্দ্রতা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.7.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: তাই ময়লা ধোয়া সহজ।

অন্যগুলো কেন নয়:
- **ক:** False: নেমে যায়।
- **খ:** False: তরলে কমে (গ্যাসে বাড়ে)।
- **ঘ:** False: বেশি ওঠে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বৃষ্টির ফোঁটা গোলাকার হয় পৃষ্ঠটানের কারণে।"},{"key":"b","text":"পারদ কাচের কৈশিক নলে নেমে যায়।"},{"key":"c","text":"পারদ কাচের নলে উপরে ওঠে।"},{"key":"d","text":"তাপমাত্রা বাড়লে তরলের পৃষ্ঠটান কমে।"}]$j$::jsonb, 'engine:HP1.7.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.7.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: নেমে যায়।

অন্যগুলো কেন নয়:
- **ক:** True: ন্যূনতম পৃষ্ঠক্ষেত্র।
- **খ:** True: স্পর্শ কোণ স্থূলকোণ।
- **ঘ:** True: আন্তঃআণবিক বল দুর্বল হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বৃষ্টির ফোঁটা গোলাকার হয় পৃষ্ঠটানের কারণে।"},{"key":"b","text":"তাপমাত্রা বাড়লে তরলের পৃষ্ঠটান কমে।"},{"key":"c","text":"পারদ কাচের নলে উপরে ওঠে।"},{"key":"d","text":"পারদ কাচের কৈশিক নলে নেমে যায়।"}]$j$::jsonb, 'engine:HP1.7.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.7.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: নেমে যায়।

অন্যগুলো কেন নয়:
- **ক:** True: ন্যূনতম পৃষ্ঠক্ষেত্র।
- **খ:** True: আন্তঃআণবিক বল দুর্বল হয়।
- **ঘ:** True: স্পর্শ কোণ স্থূলকোণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"তাপমাত্রা বাড়লে তরলের সান্দ্রতা বাড়ে।"},{"key":"b","text":"তাপমাত্রা বাড়লে তরলের পৃষ্ঠটান কমে।"},{"key":"c","text":"সাবান মেশালে পানির পৃষ্ঠটান কমে।"},{"key":"d","text":"তাপমাত্রা বাড়লে তরলের সান্দ্রতা কমে।"}]$j$::jsonb, 'engine:HP1.7.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.7.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: তরলে কমে (গ্যাসে বাড়ে)।

অন্যগুলো কেন নয়:
- **খ:** True: আন্তঃআণবিক বল দুর্বল হয়।
- **গ:** True: তাই ময়লা ধোয়া সহজ।
- **ঘ:** True: মধু গরম করলে পাতলা হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সাবান মেশালে পানির পৃষ্ঠটান কমে।"},{"key":"b","text":"তাপমাত্রা বাড়লে তরলের সান্দ্রতা বাড়ে।"},{"key":"c","text":"পারদ কাচের কৈশিক নলে নেমে যায়।"},{"key":"d","text":"বৃষ্টির ফোঁটা গোলাকার হয় পৃষ্ঠটানের কারণে।"}]$j$::jsonb, 'engine:HP1.7.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.7.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: তরলে কমে (গ্যাসে বাড়ে)।

অন্যগুলো কেন নয়:
- **ক:** True: তাই ময়লা ধোয়া সহজ।
- **গ:** True: স্পর্শ কোণ স্থূলকোণ।
- **ঘ:** True: ন্যূনতম পৃষ্ঠক্ষেত্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পৃষ্ঠটান ও সান্দ্রতা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সাবান মেশালে পৃষ্ঠটান বাড়ে।"},{"key":"b","text":"পারদ কাচের কৈশিক নলে নেমে যায়।"},{"key":"c","text":"পারদ কাচের নলে উপরে ওঠে।"},{"key":"d","text":"তাপমাত্রা বাড়লে তরলের সান্দ্রতা বাড়ে।"}]$j$::jsonb, 'engine:HP1.7.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$পৃষ্ঠটান ও সান্দ্রতা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.7.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: স্পর্শ কোণ স্থূলকোণ।

অন্যগুলো কেন নয়:
- **ক:** False: কমে।
- **গ:** False: নেমে যায়।
- **ঘ:** False: তরলে কমে (গ্যাসে বাড়ে)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"পারদ কাচের কৈশিক নলে নেমে যায়।"},{"key":"b","text":"সাবান মেশালে পানির পৃষ্ঠটান কমে।"},{"key":"c","text":"সরু নলে পানি কম ওঠে।"},{"key":"d","text":"বৃষ্টির ফোঁটা গোলাকার হয় পৃষ্ঠটানের কারণে।"}]$j$::jsonb, 'engine:HP1.7.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.7.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: বেশি ওঠে।

অন্যগুলো কেন নয়:
- **ক:** True: স্পর্শ কোণ স্থূলকোণ।
- **খ:** True: তাই ময়লা ধোয়া সহজ।
- **ঘ:** True: ন্যূনতম পৃষ্ঠক্ষেত্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"তাপমাত্রা বাড়লে তরলের সান্দ্রতা কমে।"},{"key":"b","text":"সাবান মেশালে পানির পৃষ্ঠটান কমে।"},{"key":"c","text":"তাপমাত্রা বাড়লে তরলের সান্দ্রতা বাড়ে।"},{"key":"d","text":"বৃষ্টির ফোঁটা গোলাকার হয় পৃষ্ঠটানের কারণে।"}]$j$::jsonb, 'engine:HP1.7.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.7.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: তরলে কমে (গ্যাসে বাড়ে)।

অন্যগুলো কেন নয়:
- **ক:** True: মধু গরম করলে পাতলা হয়।
- **খ:** True: তাই ময়লা ধোয়া সহজ।
- **ঘ:** True: ন্যূনতম পৃষ্ঠক্ষেত্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পৃষ্ঠটান ও সান্দ্রতা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"তাপমাত্রা বাড়লে তরলের সান্দ্রতা বাড়ে।"},{"key":"b","text":"পারদ কাচের কৈশিক নলে নেমে যায়।"},{"key":"c","text":"সাবান মেশালে পৃষ্ঠটান বাড়ে।"},{"key":"d","text":"পারদ কাচের নলে উপরে ওঠে।"}]$j$::jsonb, 'engine:HP1.7.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$পৃষ্ঠটান ও সান্দ্রতা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.7.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: স্পর্শ কোণ স্থূলকোণ।

অন্যগুলো কেন নয়:
- **ক:** False: তরলে কমে (গ্যাসে বাড়ে)।
- **গ:** False: কমে।
- **ঘ:** False: নেমে যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পৃষ্ঠটান ও সান্দ্রতা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"তাপমাত্রা বাড়লে তরলের সান্দ্রতা বাড়ে।"},{"key":"b","text":"তাপমাত্রা বাড়লে তরলের পৃষ্ঠটান কমে।"},{"key":"c","text":"সরু নলে পানি কম ওঠে।"},{"key":"d","text":"সাবান মেশালে পৃষ্ঠটান বাড়ে।"}]$j$::jsonb, 'engine:HP1.7.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$পৃষ্ঠটান ও সান্দ্রতা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.7.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: আন্তঃআণবিক বল দুর্বল হয়।

অন্যগুলো কেন নয়:
- **ক:** False: তরলে কমে (গ্যাসে বাড়ে)।
- **গ:** False: বেশি ওঠে।
- **ঘ:** False: কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সাবান মেশালে পানির পৃষ্ঠটান কমে।"},{"key":"b","text":"বৃষ্টির ফোঁটা গোলাকার হয় পৃষ্ঠটানের কারণে।"},{"key":"c","text":"তাপমাত্রা বাড়লে তরলের সান্দ্রতা কমে।"},{"key":"d","text":"পারদ কাচের নলে উপরে ওঠে।"}]$j$::jsonb, 'engine:HP1.7.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.7.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: নেমে যায়।

অন্যগুলো কেন নয়:
- **ক:** True: তাই ময়লা ধোয়া সহজ।
- **খ:** True: ন্যূনতম পৃষ্ঠক্ষেত্র।
- **গ:** True: মধু গরম করলে পাতলা হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পৃষ্ঠটান ও সান্দ্রতা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"পারদ কাচের কৈশিক নলে নেমে যায়।"},{"key":"b","text":"সাবান মেশালে পৃষ্ঠটান বাড়ে।"},{"key":"c","text":"সরু নলে পানি কম ওঠে।"},{"key":"d","text":"তাপমাত্রা বাড়লে তরলের সান্দ্রতা বাড়ে।"}]$j$::jsonb, 'engine:HP1.7.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$পৃষ্ঠটান ও সান্দ্রতা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.7.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: স্পর্শ কোণ স্থূলকোণ।

অন্যগুলো কেন নয়:
- **খ:** False: কমে।
- **গ:** False: বেশি ওঠে।
- **ঘ:** False: তরলে কমে (গ্যাসে বাড়ে)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পৃষ্ঠটান ও সান্দ্রতা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"পারদ কাচের নলে উপরে ওঠে।"},{"key":"b","text":"সাবান মেশালে পৃষ্ঠটান বাড়ে।"},{"key":"c","text":"তাপমাত্রা বাড়লে তরলের সান্দ্রতা বাড়ে।"},{"key":"d","text":"পারদ কাচের কৈশিক নলে নেমে যায়।"}]$j$::jsonb, 'engine:HP1.7.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$পৃষ্ঠটান ও সান্দ্রতা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.7.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: স্পর্শ কোণ স্থূলকোণ।

অন্যগুলো কেন নয়:
- **ক:** False: নেমে যায়।
- **খ:** False: কমে।
- **গ:** False: তরলে কমে (গ্যাসে বাড়ে)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"তাপমাত্রা বাড়লে তরলের পৃষ্ঠটান কমে।"},{"key":"b","text":"সাবান মেশালে পৃষ্ঠটান বাড়ে।"},{"key":"c","text":"পারদ কাচের কৈশিক নলে নেমে যায়।"},{"key":"d","text":"তাপমাত্রা বাড়লে তরলের সান্দ্রতা কমে।"}]$j$::jsonb, 'engine:HP1.7.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.7.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: কমে।

অন্যগুলো কেন নয়:
- **ক:** True: আন্তঃআণবিক বল দুর্বল হয়।
- **গ:** True: স্পর্শ কোণ স্থূলকোণ।
- **ঘ:** True: মধু গরম করলে পাতলা হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"তাপমাত্রা বাড়লে তরলের পৃষ্ঠটান কমে।"},{"key":"b","text":"তাপমাত্রা বাড়লে তরলের সান্দ্রতা কমে।"},{"key":"c","text":"বৃষ্টির ফোঁটা গোলাকার হয় পৃষ্ঠটানের কারণে।"},{"key":"d","text":"সরু নলে পানি কম ওঠে।"}]$j$::jsonb, 'engine:HP1.7.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.7.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: বেশি ওঠে।

অন্যগুলো কেন নয়:
- **ক:** True: আন্তঃআণবিক বল দুর্বল হয়।
- **খ:** True: মধু গরম করলে পাতলা হয়।
- **গ:** True: ন্যূনতম পৃষ্ঠক্ষেত্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পৃষ্ঠটান ও সান্দ্রতা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"পারদ কাচের নলে উপরে ওঠে।"},{"key":"b","text":"পারদ কাচের কৈশিক নলে নেমে যায়।"},{"key":"c","text":"সরু নলে পানি কম ওঠে।"},{"key":"d","text":"সাবান মেশালে পৃষ্ঠটান বাড়ে।"}]$j$::jsonb, 'engine:HP1.7.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$পৃষ্ঠটান ও সান্দ্রতা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.7.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: স্পর্শ কোণ স্থূলকোণ।

অন্যগুলো কেন নয়:
- **ক:** False: নেমে যায়।
- **গ:** False: বেশি ওঠে।
- **ঘ:** False: কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পৃষ্ঠটান ও সান্দ্রতা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সাবান মেশালে পৃষ্ঠটান বাড়ে।"},{"key":"b","text":"পারদ কাচের নলে উপরে ওঠে।"},{"key":"c","text":"সরু নলে পানি কম ওঠে।"},{"key":"d","text":"পারদ কাচের কৈশিক নলে নেমে যায়।"}]$j$::jsonb, 'engine:HP1.7.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$পৃষ্ঠটান ও সান্দ্রতা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.7.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: স্পর্শ কোণ স্থূলকোণ।

অন্যগুলো কেন নয়:
- **ক:** False: কমে।
- **খ:** False: নেমে যায়।
- **গ:** False: বেশি ওঠে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"তাপমাত্রা বাড়লে তরলের পৃষ্ঠটান কমে।"},{"key":"b","text":"সাবান মেশালে পৃষ্ঠটান বাড়ে।"},{"key":"c","text":"পারদ কাচের কৈশিক নলে নেমে যায়।"},{"key":"d","text":"সাবান মেশালে পানির পৃষ্ঠটান কমে।"}]$j$::jsonb, 'engine:HP1.7.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.7.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: কমে।

অন্যগুলো কেন নয়:
- **ক:** True: আন্তঃআণবিক বল দুর্বল হয়।
- **গ:** True: স্পর্শ কোণ স্থূলকোণ।
- **ঘ:** True: তাই ময়লা ধোয়া সহজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পৃষ্ঠটান ও সান্দ্রতা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"পারদ কাচের নলে উপরে ওঠে।"},{"key":"b","text":"সরু নলে পানি কম ওঠে।"},{"key":"c","text":"সাবান মেশালে পানির পৃষ্ঠটান কমে।"},{"key":"d","text":"সাবান মেশালে পৃষ্ঠটান বাড়ে।"}]$j$::jsonb, 'engine:HP1.7.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$পৃষ্ঠটান ও সান্দ্রতা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.7.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: তাই ময়লা ধোয়া সহজ।

অন্যগুলো কেন নয়:
- **ক:** False: নেমে যায়।
- **খ:** False: বেশি ওঠে।
- **ঘ:** False: কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পৃষ্ঠটান ও সান্দ্রতা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সাবান মেশালে পৃষ্ঠটান বাড়ে।"},{"key":"b","text":"সাবান মেশালে পানির পৃষ্ঠটান কমে।"},{"key":"c","text":"পারদ কাচের নলে উপরে ওঠে।"},{"key":"d","text":"তাপমাত্রা বাড়লে তরলের সান্দ্রতা বাড়ে।"}]$j$::jsonb, 'engine:HP1.7.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$পৃষ্ঠটান ও সান্দ্রতা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.7.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: তাই ময়লা ধোয়া সহজ।

অন্যগুলো কেন নয়:
- **ক:** False: কমে।
- **গ:** False: নেমে যায়।
- **ঘ:** False: তরলে কমে (গ্যাসে বাড়ে)।$j$ from q;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy1', 7, 2); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$2 m লম্বা ও 1 mm² প্রস্থচ্ছেদের একটি ইস্পাতের তার থেকে 10 kg ভর ঝুলানো হলো। ইস্পাতের ইয়ং গুণাঙ্ক 2×10¹¹ N/m²। (g = 9.8 m/s²)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$2 m লম্বা ও 1 mm² প্রস্থচ্ছেদের একটি ইস্পাতের তার থেকে 10 kg ভর ঝুলানো হলো। ইস্পাতের ইয়ং গুণাঙ্ক 2×10¹¹ N/m²। (g = 9.8 m/s²)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy1', 7, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$পীড়ন কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$বিকৃত বস্তুর একক ক্ষেত্রফলে প্রতিক্রিয়াজনিত অভ্যন্তরীণ বল।$s$::text), null);
  tid := pg_temp.tid('phy1', 7, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$রাবারের চেয়ে ইস্পাত বেশি স্থিতিস্থাপক — ব্যাখ্যা করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$একই পীড়নে ইস্পাতের বিকৃতি অনেক কম; ইয়ং গুণাঙ্ক বেশি, তাই আকার ফিরে পাওয়ার প্রবণতা বেশি।$s$::text), null);
  tid := pg_temp.tid('phy1', 7, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$তারের দৈর্ঘ্য বৃদ্ধি নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$l = FL/(AY) = 98×2/(10⁻⁶×2×10¹¹) = 0.98 mm।$s$::text), null);
  tid := pg_temp.tid('phy1', 7, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$একই উপাদানের অর্ধেক ব্যাসার্ধের তার ব্যবহার করলে দৈর্ঘ্য বৃদ্ধি ও সঞ্চিত শক্তির কী পরিবর্তন হবে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$A এক-চতুর্থাংশ → l চার গুণ (3.92 mm); শক্তি = ½Fl, F একই → শক্তিও চার গুণ (0.048 J থেকে 0.1921 J)।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy1', 7, 4); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$2 mm ব্যাসার্ধের একটি ইস্পাতের বল গ্লিসারিনে পড়ছে। ইস্পাতের ঘনত্ব 7800 kg/m³, গ্লিসারিনের ঘনত্ব 1260 kg/m³ ও সান্দ্রতাংক 1.5 Pa·s। (g = 9.8 m/s²)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$2 mm ব্যাসার্ধের একটি ইস্পাতের বল গ্লিসারিনে পড়ছে। ইস্পাতের ঘনত্ব 7800 kg/m³, গ্লিসারিনের ঘনত্ব 1260 kg/m³ ও সান্দ্রতাংক 1.5 Pa·s। (g = 9.8 m/s²)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy1', 7, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$প্রান্তিক বেগ কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$সান্দ্র মাধ্যমে পড়ন্ত বস্তুর ওপর লব্ধি বল শূন্য হলে যে ধ্রুব বেগ অর্জিত হয়।$s$::text), null);
  tid := pg_temp.tid('phy1', 7, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$বৃষ্টির ফোঁটা প্রচণ্ড বেগে মাটিতে আঘাত করে না কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$বায়ুর সান্দ্র বাধা বাড়তে বাড়তে ওজনের সমান হয়; ফোঁটা ছোট প্রান্তিক বেগে পড়ে।$s$::text), null);
  tid := pg_temp.tid('phy1', 7, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$বলটির প্রান্তিক বেগ নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$v = 2r²(ρ − σ)g/(9η) = 2×(0.002)²×6540×9.8/(9×1.5) = 0.038 m/s।$s$::text), null);
  tid := pg_temp.tid('phy1', 7, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$একই উপাদানের দ্বিগুণ ব্যাসার্ধের বল একই দূরত্ব প্রান্তিক বেগে অতিক্রম করতে কত সময় নেবে — তুলনা করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$v ∝ r² → চার গুণ বেগ → একই দূরত্বে সময় এক-চতুর্থাংশ।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy1', 7, 5); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$0.2 mm ব্যাসার্ধের একটি কাচের কৈশিক নল পানিতে খাড়াভাবে ডোবানো হলো। পানির পৃষ্ঠটান 0.072 N/m, স্পর্শ কোণ 0°। (g = 9.8 m/s², পানির ঘনত্ব 1000 kg/m³)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$0.2 mm ব্যাসার্ধের একটি কাচের কৈশিক নল পানিতে খাড়াভাবে ডোবানো হলো। পানির পৃষ্ঠটান 0.072 N/m, স্পর্শ কোণ 0°। (g = 9.8 m/s², পানির ঘনত্ব 1000 kg/m³)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy1', 7, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$পৃষ্ঠটান কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$তরলের পৃষ্ঠে কল্পিত রেখার একক দৈর্ঘ্যে রেখার লম্বভাবে পৃষ্ঠ বরাবর ক্রিয়ারত বল।$s$::text), null);
  tid := pg_temp.tid('phy1', 7, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$কৈশিক নলে পারদ নেমে যায় কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$পারদ-কাচ স্পর্শ কোণ স্থূলকোণ (cosθ < 0); সংসক্তি বল আসঞ্জনের চেয়ে বেশি।$s$::text), null);
  tid := pg_temp.tid('phy1', 7, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$নলে পানি কত উচ্চতায় উঠবে?$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$h = 2T cosθ/(rρg) = 2×0.072/(0.0002×1000×9.8) = 7.3 cm।$s$::text), null);
  tid := pg_temp.tid('phy1', 7, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$নলটির মাত্র 5 cm পানির ওপরে রাখলে পানি কি উপচে পড়বে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$না। পানি নলের মাথা পর্যন্ত উঠে থামবে; মেনিসকাসের বক্রতা ব্যাসার্ধ বেড়ে যায় (R·h ধ্রুব) — উপচে পড়ে না, তাই চিরস্থায়ী ঝর্ণা অসম্ভব।$s$::text), null);
end $do$;

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.1.3.t001', pg_temp.tid('phy1', 1, 3), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HP1.1.3.t001","topic":3,"level":1,"contexts":[{"q":"বল","d":"MLT⁻²","w1":"ML²T⁻²","w2":"MLT⁻¹","w3":"MT⁻²"},{"q":"কাজ","d":"ML²T⁻²","w1":"MLT⁻²","w2":"ML²T⁻³","w3":"ML⁻¹T⁻²"},{"q":"ক্ষমতা","d":"ML²T⁻³","w1":"ML²T⁻²","w2":"MLT⁻³","w3":"ML²T⁻¹"},{"q":"চাপ","d":"ML⁻¹T⁻²","w1":"MLT⁻²","w2":"ML²T⁻²","w3":"MT⁻²"},{"q":"ভরবেগ","d":"MLT⁻¹","w1":"MLT⁻²","w2":"ML²T⁻¹","w3":"MT⁻¹"},{"q":"ঘাত","d":"MLT⁻¹","w1":"MLT⁻²","w2":"ML²T⁻²","w3":"MT⁻¹"},{"q":"পৃষ্ঠটান","d":"MT⁻²","w1":"MLT⁻²","w2":"ML⁻¹T⁻²","w3":"MT⁻¹"},{"q":"সান্দ্রতাংক","d":"ML⁻¹T⁻¹","w1":"ML⁻¹T⁻²","w2":"MLT⁻¹","w3":"ML⁻²T⁻¹"},{"q":"মহাকর্ষীয় ধ্রুবক G","d":"M⁻¹L³T⁻²","w1":"ML³T⁻²","w2":"M⁻¹L²T⁻²","w3":"M⁻²L³T⁻²"},{"q":"টর্ক","d":"ML²T⁻²","w1":"MLT⁻²","w2":"ML²T⁻³","w3":"ML⁻¹T⁻²"}],"variants":[{"stems":["{q} এর মাত্রা কোনটি?"],"answer_text":"{d}","distractors":[{"text":"{w1}","why":"সংজ্ঞা থেকে সূত্র লিখে মাত্রা বসাও।"},{"text":"{w2}","why":"সময়ের ঘাত আবার মিলাও।"},{"text":"{w3}","why":"L এর ঘাত মিলাও।"}],"solution":["সংজ্ঞাসূত্রে মৌলিক রাশির মাত্রা বসিয়ে → {d}।"]}],"concept":["মাত্রা: সংজ্ঞাসূত্রে M, L, T বসাও।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$মহাকর্ষীয় ধ্রুবক G এর মাত্রা কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"M⁻¹L³T⁻²"},{"key":"b","text":"ML³T⁻²"},{"key":"c","text":"M⁻²L³T⁻²"},{"key":"d","text":"M⁻¹L²T⁻²"}]$j$::jsonb, 'engine:HP1.1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 3) and not exists (select 1 from questions x where x.body = $j$মহাকর্ষীয় ধ্রুবক G এর মাত্রা কোনটি?$j$ and x.source_note = 'engine:HP1.1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সংজ্ঞাসূত্রে মৌলিক রাশির মাত্রা বসিয়ে → M⁻¹L³T⁻²।

অন্যগুলো কেন নয়:
- **খ:** সংজ্ঞা থেকে সূত্র লিখে মাত্রা বসাও।
- **গ:** L এর ঘাত মিলাও।
- **ঘ:** সময়ের ঘাত আবার মিলাও।

> মাত্রা: সংজ্ঞাসূত্রে M, L, T বসাও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কাজ এর মাত্রা কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"ML²T⁻³"},{"key":"b","text":"ML²T⁻²"},{"key":"c","text":"ML⁻¹T⁻²"},{"key":"d","text":"MLT⁻²"}]$j$::jsonb, 'engine:HP1.1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 3) and not exists (select 1 from questions x where x.body = $j$কাজ এর মাত্রা কোনটি?$j$ and x.source_note = 'engine:HP1.1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সংজ্ঞাসূত্রে মৌলিক রাশির মাত্রা বসিয়ে → ML²T⁻²।

অন্যগুলো কেন নয়:
- **ক:** সময়ের ঘাত আবার মিলাও।
- **গ:** L এর ঘাত মিলাও।
- **ঘ:** সংজ্ঞা থেকে সূত্র লিখে মাত্রা বসাও।

> মাত্রা: সংজ্ঞাসূত্রে M, L, T বসাও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ক্ষমতা এর মাত্রা কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"ML²T⁻²"},{"key":"b","text":"ML²T⁻¹"},{"key":"c","text":"ML²T⁻³"},{"key":"d","text":"MLT⁻³"}]$j$::jsonb, 'engine:HP1.1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 3) and not exists (select 1 from questions x where x.body = $j$ক্ষমতা এর মাত্রা কোনটি?$j$ and x.source_note = 'engine:HP1.1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সংজ্ঞাসূত্রে মৌলিক রাশির মাত্রা বসিয়ে → ML²T⁻³।

অন্যগুলো কেন নয়:
- **ক:** সংজ্ঞা থেকে সূত্র লিখে মাত্রা বসাও।
- **খ:** L এর ঘাত মিলাও।
- **ঘ:** সময়ের ঘাত আবার মিলাও।

> মাত্রা: সংজ্ঞাসূত্রে M, L, T বসাও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ঘাত এর মাত্রা কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"MLT⁻²"},{"key":"b","text":"MLT⁻¹"},{"key":"c","text":"ML²T⁻²"},{"key":"d","text":"MT⁻¹"}]$j$::jsonb, 'engine:HP1.1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 3) and not exists (select 1 from questions x where x.body = $j$ঘাত এর মাত্রা কোনটি?$j$ and x.source_note = 'engine:HP1.1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সংজ্ঞাসূত্রে মৌলিক রাশির মাত্রা বসিয়ে → MLT⁻¹।

অন্যগুলো কেন নয়:
- **ক:** সংজ্ঞা থেকে সূত্র লিখে মাত্রা বসাও।
- **গ:** সময়ের ঘাত আবার মিলাও।
- **ঘ:** L এর ঘাত মিলাও।

> মাত্রা: সংজ্ঞাসূত্রে M, L, T বসাও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পৃষ্ঠটান এর মাত্রা কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"MT⁻²"},{"key":"b","text":"ML⁻¹T⁻²"},{"key":"c","text":"MT⁻¹"},{"key":"d","text":"MLT⁻²"}]$j$::jsonb, 'engine:HP1.1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 3) and not exists (select 1 from questions x where x.body = $j$পৃষ্ঠটান এর মাত্রা কোনটি?$j$ and x.source_note = 'engine:HP1.1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সংজ্ঞাসূত্রে মৌলিক রাশির মাত্রা বসিয়ে → MT⁻²।

অন্যগুলো কেন নয়:
- **খ:** সময়ের ঘাত আবার মিলাও।
- **গ:** L এর ঘাত মিলাও।
- **ঘ:** সংজ্ঞা থেকে সূত্র লিখে মাত্রা বসাও।

> মাত্রা: সংজ্ঞাসূত্রে M, L, T বসাও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সান্দ্রতাংক এর মাত্রা কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"ML⁻¹T⁻²"},{"key":"b","text":"MLT⁻¹"},{"key":"c","text":"ML⁻¹T⁻¹"},{"key":"d","text":"ML⁻²T⁻¹"}]$j$::jsonb, 'engine:HP1.1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 3) and not exists (select 1 from questions x where x.body = $j$সান্দ্রতাংক এর মাত্রা কোনটি?$j$ and x.source_note = 'engine:HP1.1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সংজ্ঞাসূত্রে মৌলিক রাশির মাত্রা বসিয়ে → ML⁻¹T⁻¹।

অন্যগুলো কেন নয়:
- **ক:** সংজ্ঞা থেকে সূত্র লিখে মাত্রা বসাও।
- **খ:** সময়ের ঘাত আবার মিলাও।
- **ঘ:** L এর ঘাত মিলাও।

> মাত্রা: সংজ্ঞাসূত্রে M, L, T বসাও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বল এর মাত্রা কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"ML²T⁻²"},{"key":"b","text":"MT⁻²"},{"key":"c","text":"MLT⁻²"},{"key":"d","text":"MLT⁻¹"}]$j$::jsonb, 'engine:HP1.1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 3) and not exists (select 1 from questions x where x.body = $j$বল এর মাত্রা কোনটি?$j$ and x.source_note = 'engine:HP1.1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সংজ্ঞাসূত্রে মৌলিক রাশির মাত্রা বসিয়ে → MLT⁻²।

অন্যগুলো কেন নয়:
- **ক:** সংজ্ঞা থেকে সূত্র লিখে মাত্রা বসাও।
- **খ:** L এর ঘাত মিলাও।
- **ঘ:** সময়ের ঘাত আবার মিলাও।

> মাত্রা: সংজ্ঞাসূত্রে M, L, T বসাও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভরবেগ এর মাত্রা কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"MLT⁻²"},{"key":"b","text":"MT⁻¹"},{"key":"c","text":"MLT⁻¹"},{"key":"d","text":"ML²T⁻¹"}]$j$::jsonb, 'engine:HP1.1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 3) and not exists (select 1 from questions x where x.body = $j$ভরবেগ এর মাত্রা কোনটি?$j$ and x.source_note = 'engine:HP1.1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সংজ্ঞাসূত্রে মৌলিক রাশির মাত্রা বসিয়ে → MLT⁻¹।

অন্যগুলো কেন নয়:
- **ক:** সংজ্ঞা থেকে সূত্র লিখে মাত্রা বসাও।
- **খ:** L এর ঘাত মিলাও।
- **ঘ:** সময়ের ঘাত আবার মিলাও।

> মাত্রা: সংজ্ঞাসূত্রে M, L, T বসাও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সান্দ্রতাংক এর মাত্রা কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"MLT⁻¹"},{"key":"b","text":"ML⁻¹T⁻²"},{"key":"c","text":"ML⁻¹T⁻¹"},{"key":"d","text":"ML⁻²T⁻¹"}]$j$::jsonb, 'engine:HP1.1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 3) and not exists (select 1 from questions x where x.body = $j$সান্দ্রতাংক এর মাত্রা কোনটি?$j$ and x.source_note = 'engine:HP1.1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সংজ্ঞাসূত্রে মৌলিক রাশির মাত্রা বসিয়ে → ML⁻¹T⁻¹।

অন্যগুলো কেন নয়:
- **ক:** সময়ের ঘাত আবার মিলাও।
- **খ:** সংজ্ঞা থেকে সূত্র লিখে মাত্রা বসাও।
- **ঘ:** L এর ঘাত মিলাও।

> মাত্রা: সংজ্ঞাসূত্রে M, L, T বসাও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ক্ষমতা এর মাত্রা কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"ML²T⁻²"},{"key":"b","text":"MLT⁻³"},{"key":"c","text":"ML²T⁻³"},{"key":"d","text":"ML²T⁻¹"}]$j$::jsonb, 'engine:HP1.1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 3) and not exists (select 1 from questions x where x.body = $j$ক্ষমতা এর মাত্রা কোনটি?$j$ and x.source_note = 'engine:HP1.1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সংজ্ঞাসূত্রে মৌলিক রাশির মাত্রা বসিয়ে → ML²T⁻³।

অন্যগুলো কেন নয়:
- **ক:** সংজ্ঞা থেকে সূত্র লিখে মাত্রা বসাও।
- **খ:** সময়ের ঘাত আবার মিলাও।
- **ঘ:** L এর ঘাত মিলাও।

> মাত্রা: সংজ্ঞাসূত্রে M, L, T বসাও।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.1.3.p001', pg_temp.tid('phy1', 1, 3), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HP1.1.3.p001","topic":3,"level":2,"stems":{"pick_true":["কোন জোড়া রাশির মাত্রা একই?"],"pick_false":["কোন জোড়া রাশির মাত্রা একই নয়?"]},"true":[{"text":"কাজ ও টর্ক","why":"দুটোই ML²T⁻²।"},{"text":"ভরবেগ ও ঘাত","why":"MLT⁻¹।"},{"text":"চাপ ও পীড়ন","why":"ML⁻¹T⁻²।"},{"text":"পৃষ্ঠটান ও স্প্রিং ধ্রুবক","why":"MT⁻²।"},{"text":"কম্পাঙ্ক ও কৌণিক বেগ","why":"T⁻¹।"}],"false":[{"text":"বল ও ঘাত","why":"MLT⁻² বনাম MLT⁻¹।"},{"text":"কাজ ও ক্ষমতা","why":"ক্ষমতা = কাজ/সময়।"},{"text":"চাপ ও বল","why":"চাপ = বল/ক্ষেত্রফল।"},{"text":"ভরবেগ ও বল","why":"বল = ভরবেগ/সময়।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন জোড়া রাশির মাত্রা একই নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"পৃষ্ঠটান ও স্প্রিং ধ্রুবক"},{"key":"b","text":"কাজ ও টর্ক"},{"key":"c","text":"চাপ ও বল"},{"key":"d","text":"কম্পাঙ্ক ও কৌণিক বেগ"}]$j$::jsonb, 'engine:HP1.1.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 3) and not exists (select 1 from questions x where x.body = $j$কোন জোড়া রাশির মাত্রা একই নয়?$j$ and x.source_note = 'engine:HP1.1.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: চাপ = বল/ক্ষেত্রফল।

অন্যগুলো কেন নয়:
- **ক:** True: MT⁻²।
- **খ:** True: দুটোই ML²T⁻²।
- **ঘ:** True: T⁻¹।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন জোড়া রাশির মাত্রা একই নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বল ও ঘাত"},{"key":"b","text":"কাজ ও টর্ক"},{"key":"c","text":"পৃষ্ঠটান ও স্প্রিং ধ্রুবক"},{"key":"d","text":"ভরবেগ ও ঘাত"}]$j$::jsonb, 'engine:HP1.1.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 3) and not exists (select 1 from questions x where x.body = $j$কোন জোড়া রাশির মাত্রা একই নয়?$j$ and x.source_note = 'engine:HP1.1.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: MLT⁻² বনাম MLT⁻¹।

অন্যগুলো কেন নয়:
- **খ:** True: দুটোই ML²T⁻²।
- **গ:** True: MT⁻²।
- **ঘ:** True: MLT⁻¹।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন জোড়া রাশির মাত্রা একই?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"কম্পাঙ্ক ও কৌণিক বেগ"},{"key":"b","text":"বল ও ঘাত"},{"key":"c","text":"ভরবেগ ও বল"},{"key":"d","text":"কাজ ও ক্ষমতা"}]$j$::jsonb, 'engine:HP1.1.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 3) and not exists (select 1 from questions x where x.body = $j$কোন জোড়া রাশির মাত্রা একই?$j$ and x.source_note = 'engine:HP1.1.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: T⁻¹।

অন্যগুলো কেন নয়:
- **খ:** False: MLT⁻² বনাম MLT⁻¹।
- **গ:** False: বল = ভরবেগ/সময়।
- **ঘ:** False: ক্ষমতা = কাজ/সময়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন জোড়া রাশির মাত্রা একই নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বল ও ঘাত"},{"key":"b","text":"কম্পাঙ্ক ও কৌণিক বেগ"},{"key":"c","text":"কাজ ও টর্ক"},{"key":"d","text":"চাপ ও পীড়ন"}]$j$::jsonb, 'engine:HP1.1.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 3) and not exists (select 1 from questions x where x.body = $j$কোন জোড়া রাশির মাত্রা একই নয়?$j$ and x.source_note = 'engine:HP1.1.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: MLT⁻² বনাম MLT⁻¹।

অন্যগুলো কেন নয়:
- **খ:** True: T⁻¹।
- **গ:** True: দুটোই ML²T⁻²।
- **ঘ:** True: ML⁻¹T⁻²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন জোড়া রাশির মাত্রা একই নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"চাপ ও পীড়ন"},{"key":"b","text":"কাজ ও টর্ক"},{"key":"c","text":"ভরবেগ ও বল"},{"key":"d","text":"ভরবেগ ও ঘাত"}]$j$::jsonb, 'engine:HP1.1.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 3) and not exists (select 1 from questions x where x.body = $j$কোন জোড়া রাশির মাত্রা একই নয়?$j$ and x.source_note = 'engine:HP1.1.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: বল = ভরবেগ/সময়।

অন্যগুলো কেন নয়:
- **ক:** True: ML⁻¹T⁻²।
- **খ:** True: দুটোই ML²T⁻²।
- **ঘ:** True: MLT⁻¹।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন জোড়া রাশির মাত্রা একই নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"পৃষ্ঠটান ও স্প্রিং ধ্রুবক"},{"key":"b","text":"বল ও ঘাত"},{"key":"c","text":"কাজ ও টর্ক"},{"key":"d","text":"কম্পাঙ্ক ও কৌণিক বেগ"}]$j$::jsonb, 'engine:HP1.1.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 3) and not exists (select 1 from questions x where x.body = $j$কোন জোড়া রাশির মাত্রা একই নয়?$j$ and x.source_note = 'engine:HP1.1.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: MLT⁻² বনাম MLT⁻¹।

অন্যগুলো কেন নয়:
- **ক:** True: MT⁻²।
- **গ:** True: দুটোই ML²T⁻²।
- **ঘ:** True: T⁻¹।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন জোড়া রাশির মাত্রা একই?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"কাজ ও ক্ষমতা"},{"key":"b","text":"চাপ ও পীড়ন"},{"key":"c","text":"বল ও ঘাত"},{"key":"d","text":"ভরবেগ ও বল"}]$j$::jsonb, 'engine:HP1.1.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 3) and not exists (select 1 from questions x where x.body = $j$কোন জোড়া রাশির মাত্রা একই?$j$ and x.source_note = 'engine:HP1.1.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: ML⁻¹T⁻²।

অন্যগুলো কেন নয়:
- **ক:** False: ক্ষমতা = কাজ/সময়।
- **গ:** False: MLT⁻² বনাম MLT⁻¹।
- **ঘ:** False: বল = ভরবেগ/সময়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন জোড়া রাশির মাত্রা একই?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"কাজ ও টর্ক"},{"key":"b","text":"কাজ ও ক্ষমতা"},{"key":"c","text":"চাপ ও বল"},{"key":"d","text":"ভরবেগ ও বল"}]$j$::jsonb, 'engine:HP1.1.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 3) and not exists (select 1 from questions x where x.body = $j$কোন জোড়া রাশির মাত্রা একই?$j$ and x.source_note = 'engine:HP1.1.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: দুটোই ML²T⁻²।

অন্যগুলো কেন নয়:
- **খ:** False: ক্ষমতা = কাজ/সময়।
- **গ:** False: চাপ = বল/ক্ষেত্রফল।
- **ঘ:** False: বল = ভরবেগ/সময়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন জোড়া রাশির মাত্রা একই নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"পৃষ্ঠটান ও স্প্রিং ধ্রুবক"},{"key":"b","text":"ভরবেগ ও ঘাত"},{"key":"c","text":"ভরবেগ ও বল"},{"key":"d","text":"কাজ ও টর্ক"}]$j$::jsonb, 'engine:HP1.1.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 3) and not exists (select 1 from questions x where x.body = $j$কোন জোড়া রাশির মাত্রা একই নয়?$j$ and x.source_note = 'engine:HP1.1.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: বল = ভরবেগ/সময়।

অন্যগুলো কেন নয়:
- **ক:** True: MT⁻²।
- **খ:** True: MLT⁻¹।
- **ঘ:** True: দুটোই ML²T⁻²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন জোড়া রাশির মাত্রা একই?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"চাপ ও পীড়ন"},{"key":"b","text":"ভরবেগ ও বল"},{"key":"c","text":"বল ও ঘাত"},{"key":"d","text":"কাজ ও ক্ষমতা"}]$j$::jsonb, 'engine:HP1.1.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 3) and not exists (select 1 from questions x where x.body = $j$কোন জোড়া রাশির মাত্রা একই?$j$ and x.source_note = 'engine:HP1.1.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: ML⁻¹T⁻²।

অন্যগুলো কেন নয়:
- **খ:** False: বল = ভরবেগ/সময়।
- **গ:** False: MLT⁻² বনাম MLT⁻¹।
- **ঘ:** False: ক্ষমতা = কাজ/সময়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন জোড়া রাশির মাত্রা একই নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"চাপ ও পীড়ন"},{"key":"b","text":"ভরবেগ ও ঘাত"},{"key":"c","text":"কম্পাঙ্ক ও কৌণিক বেগ"},{"key":"d","text":"বল ও ঘাত"}]$j$::jsonb, 'engine:HP1.1.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 3) and not exists (select 1 from questions x where x.body = $j$কোন জোড়া রাশির মাত্রা একই নয়?$j$ and x.source_note = 'engine:HP1.1.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: MLT⁻² বনাম MLT⁻¹।

অন্যগুলো কেন নয়:
- **ক:** True: ML⁻¹T⁻²।
- **খ:** True: MLT⁻¹।
- **গ:** True: T⁻¹।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন জোড়া রাশির মাত্রা একই নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ভরবেগ ও বল"},{"key":"b","text":"পৃষ্ঠটান ও স্প্রিং ধ্রুবক"},{"key":"c","text":"ভরবেগ ও ঘাত"},{"key":"d","text":"চাপ ও পীড়ন"}]$j$::jsonb, 'engine:HP1.1.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 3) and not exists (select 1 from questions x where x.body = $j$কোন জোড়া রাশির মাত্রা একই নয়?$j$ and x.source_note = 'engine:HP1.1.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: বল = ভরবেগ/সময়।

অন্যগুলো কেন নয়:
- **খ:** True: MT⁻²।
- **গ:** True: MLT⁻¹।
- **ঘ:** True: ML⁻¹T⁻²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন জোড়া রাশির মাত্রা একই নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"চাপ ও পীড়ন"},{"key":"b","text":"পৃষ্ঠটান ও স্প্রিং ধ্রুবক"},{"key":"c","text":"ভরবেগ ও ঘাত"},{"key":"d","text":"ভরবেগ ও বল"}]$j$::jsonb, 'engine:HP1.1.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 3) and not exists (select 1 from questions x where x.body = $j$কোন জোড়া রাশির মাত্রা একই নয়?$j$ and x.source_note = 'engine:HP1.1.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: বল = ভরবেগ/সময়।

অন্যগুলো কেন নয়:
- **ক:** True: ML⁻¹T⁻²।
- **খ:** True: MT⁻²।
- **গ:** True: MLT⁻¹।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন জোড়া রাশির মাত্রা একই?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"কাজ ও ক্ষমতা"},{"key":"b","text":"পৃষ্ঠটান ও স্প্রিং ধ্রুবক"},{"key":"c","text":"ভরবেগ ও বল"},{"key":"d","text":"চাপ ও বল"}]$j$::jsonb, 'engine:HP1.1.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 3) and not exists (select 1 from questions x where x.body = $j$কোন জোড়া রাশির মাত্রা একই?$j$ and x.source_note = 'engine:HP1.1.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: MT⁻²।

অন্যগুলো কেন নয়:
- **ক:** False: ক্ষমতা = কাজ/সময়।
- **গ:** False: বল = ভরবেগ/সময়।
- **ঘ:** False: চাপ = বল/ক্ষেত্রফল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন জোড়া রাশির মাত্রা একই?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"কাজ ও ক্ষমতা"},{"key":"b","text":"চাপ ও বল"},{"key":"c","text":"পৃষ্ঠটান ও স্প্রিং ধ্রুবক"},{"key":"d","text":"ভরবেগ ও বল"}]$j$::jsonb, 'engine:HP1.1.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 3) and not exists (select 1 from questions x where x.body = $j$কোন জোড়া রাশির মাত্রা একই?$j$ and x.source_note = 'engine:HP1.1.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: MT⁻²।

অন্যগুলো কেন নয়:
- **ক:** False: ক্ষমতা = কাজ/সময়।
- **খ:** False: চাপ = বল/ক্ষেত্রফল।
- **ঘ:** False: বল = ভরবেগ/সময়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন জোড়া রাশির মাত্রা একই?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"কাজ ও ক্ষমতা"},{"key":"b","text":"পৃষ্ঠটান ও স্প্রিং ধ্রুবক"},{"key":"c","text":"ভরবেগ ও বল"},{"key":"d","text":"বল ও ঘাত"}]$j$::jsonb, 'engine:HP1.1.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 3) and not exists (select 1 from questions x where x.body = $j$কোন জোড়া রাশির মাত্রা একই?$j$ and x.source_note = 'engine:HP1.1.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: MT⁻²।

অন্যগুলো কেন নয়:
- **ক:** False: ক্ষমতা = কাজ/সময়।
- **গ:** False: বল = ভরবেগ/সময়।
- **ঘ:** False: MLT⁻² বনাম MLT⁻¹।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন জোড়া রাশির মাত্রা একই?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ভরবেগ ও বল"},{"key":"b","text":"বল ও ঘাত"},{"key":"c","text":"কম্পাঙ্ক ও কৌণিক বেগ"},{"key":"d","text":"চাপ ও বল"}]$j$::jsonb, 'engine:HP1.1.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 3) and not exists (select 1 from questions x where x.body = $j$কোন জোড়া রাশির মাত্রা একই?$j$ and x.source_note = 'engine:HP1.1.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: T⁻¹।

অন্যগুলো কেন নয়:
- **ক:** False: বল = ভরবেগ/সময়।
- **খ:** False: MLT⁻² বনাম MLT⁻¹।
- **ঘ:** False: চাপ = বল/ক্ষেত্রফল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন জোড়া রাশির মাত্রা একই নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"চাপ ও বল"},{"key":"b","text":"চাপ ও পীড়ন"},{"key":"c","text":"ভরবেগ ও ঘাত"},{"key":"d","text":"কম্পাঙ্ক ও কৌণিক বেগ"}]$j$::jsonb, 'engine:HP1.1.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 3) and not exists (select 1 from questions x where x.body = $j$কোন জোড়া রাশির মাত্রা একই নয়?$j$ and x.source_note = 'engine:HP1.1.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: চাপ = বল/ক্ষেত্রফল।

অন্যগুলো কেন নয়:
- **খ:** True: ML⁻¹T⁻²।
- **গ:** True: MLT⁻¹।
- **ঘ:** True: T⁻¹।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন জোড়া রাশির মাত্রা একই?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"কাজ ও ক্ষমতা"},{"key":"b","text":"কম্পাঙ্ক ও কৌণিক বেগ"},{"key":"c","text":"ভরবেগ ও বল"},{"key":"d","text":"বল ও ঘাত"}]$j$::jsonb, 'engine:HP1.1.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 3) and not exists (select 1 from questions x where x.body = $j$কোন জোড়া রাশির মাত্রা একই?$j$ and x.source_note = 'engine:HP1.1.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: T⁻¹।

অন্যগুলো কেন নয়:
- **ক:** False: ক্ষমতা = কাজ/সময়।
- **গ:** False: বল = ভরবেগ/সময়।
- **ঘ:** False: MLT⁻² বনাম MLT⁻¹।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন জোড়া রাশির মাত্রা একই নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"পৃষ্ঠটান ও স্প্রিং ধ্রুবক"},{"key":"b","text":"ভরবেগ ও বল"},{"key":"c","text":"ভরবেগ ও ঘাত"},{"key":"d","text":"চাপ ও পীড়ন"}]$j$::jsonb, 'engine:HP1.1.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 3) and not exists (select 1 from questions x where x.body = $j$কোন জোড়া রাশির মাত্রা একই নয়?$j$ and x.source_note = 'engine:HP1.1.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: বল = ভরবেগ/সময়।

অন্যগুলো কেন নয়:
- **ক:** True: MT⁻²।
- **গ:** True: MLT⁻¹।
- **ঘ:** True: ML⁻¹T⁻²।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.1.4.t001', pg_temp.tid('phy1', 1, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.1.4.t001","topic":4,"level":2,"vars":{"m":{"int":[2,9]},"v":{"int":[12,87]},"n":{"set":[10,20,50]}},"derived":{"lc":"0.1/n"},"variants":[{"stems":["একটি ভার্নিয়ার স্কেলের প্রধান স্কেলের ক্ষুদ্রতম ঘর 1 mm এবং ভার্নিয়ারের {n} ঘর প্রধান স্কেলের {=n-1} ঘরের সমান। ভার্নিয়ার ধ্রুবক কত?"],"answer":"1/n","unit":"mm","format":"auto","distractors":[{"expr":"(n-1)/n","why":"VC = s − v = 1 − ({=n-1}/{n}) = 1/{n} mm।"},{"expr":"n","why":"VC = s/n।"},{"expr":"0.1","why":"সেটা n = 10 হলে।"}],"solution":["VC = s/n = 1/{n} mm = {=1/n} mm।"]},{"stems":["একটি স্ক্রু গজের পিচ 1 mm এবং বৃত্তাকার স্কেলে 100 ঘর। রৈখিক স্কেল পাঠ {m} mm ও বৃত্তাকার স্কেল পাঠ {v} হলে মোট পাঠ কত?"],"answer":"m+v/100","unit":"mm","format":"auto","distractors":[{"expr":"m+v/10","why":"লঘিষ্ঠ গণন = পিচ/ঘর = 0.01 mm।"},{"expr":"m+v","why":"বৃত্তাকার পাঠ × 0.01।"},{"expr":"v/100","why":"রৈখিক পাঠ যোগ করো।"}],"solution":["LC = 1/100 = 0.01 mm।","পাঠ = {m} + {v} × 0.01 = {=m+v/100} mm।"]}],"concept":["ভার্নিয়ার ধ্রুবক = s/n; স্ক্রু গজের লঘিষ্ঠ গণন = পিচ/বৃত্তাকার ঘর।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্ক্রু গজের পিচ 1 mm এবং বৃত্তাকার স্কেলে 100 ঘর। রৈখিক স্কেল পাঠ 8 mm ও বৃত্তাকার স্কেল পাঠ 45 হলে মোট পাঠ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.45 mm"},{"key":"b","text":"8.45 mm"},{"key":"c","text":"53 mm"},{"key":"d","text":"12.5 mm"}]$j$::jsonb, 'engine:HP1.1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি স্ক্রু গজের পিচ 1 mm এবং বৃত্তাকার স্কেলে 100 ঘর। রৈখিক স্কেল পাঠ 8 mm ও বৃত্তাকার স্কেল পাঠ 45 হলে মোট পাঠ কত?$j$ and x.source_note = 'engine:HP1.1.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$LC = 1/100 = 0.01 mm।
পাঠ = 8 + 45 × 0.01 = 8.45 mm।

অন্যগুলো কেন নয়:
- **ক:** রৈখিক পাঠ যোগ করো।
- **গ:** বৃত্তাকার পাঠ × 0.01।
- **ঘ:** লঘিষ্ঠ গণন = পিচ/ঘর = 0.01 mm।

> ভার্নিয়ার ধ্রুবক = s/n; স্ক্রু গজের লঘিষ্ঠ গণন = পিচ/বৃত্তাকার ঘর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ভার্নিয়ার স্কেলের প্রধান স্কেলের ক্ষুদ্রতম ঘর 1 mm এবং ভার্নিয়ারের 10 ঘর প্রধান স্কেলের 9 ঘরের সমান। ভার্নিয়ার ধ্রুবক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.9 mm"},{"key":"b","text":"10 mm"},{"key":"c","text":"0.1 mm"},{"key":"d","text":"0.2 mm"}]$j$::jsonb, 'engine:HP1.1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি ভার্নিয়ার স্কেলের প্রধান স্কেলের ক্ষুদ্রতম ঘর 1 mm এবং ভার্নিয়ারের 10 ঘর প্রধান স্কেলের 9 ঘরের সমান। ভার্নিয়ার ধ্রুবক কত?$j$ and x.source_note = 'engine:HP1.1.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$VC = s/n = 1/10 mm = 0.1 mm।

অন্যগুলো কেন নয়:
- **ক:** VC = s − v = 1 − (9/10) = 1/10 mm।
- **খ:** VC = s/n।
- **ঘ:** A common slip value — recheck each step.

> ভার্নিয়ার ধ্রুবক = s/n; স্ক্রু গজের লঘিষ্ঠ গণন = পিচ/বৃত্তাকার ঘর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্ক্রু গজের পিচ 1 mm এবং বৃত্তাকার স্কেলে 100 ঘর। রৈখিক স্কেল পাঠ 7 mm ও বৃত্তাকার স্কেল পাঠ 46 হলে মোট পাঠ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"11.6 mm"},{"key":"b","text":"0.46 mm"},{"key":"c","text":"7.46 mm"},{"key":"d","text":"53 mm"}]$j$::jsonb, 'engine:HP1.1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি স্ক্রু গজের পিচ 1 mm এবং বৃত্তাকার স্কেলে 100 ঘর। রৈখিক স্কেল পাঠ 7 mm ও বৃত্তাকার স্কেল পাঠ 46 হলে মোট পাঠ কত?$j$ and x.source_note = 'engine:HP1.1.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$LC = 1/100 = 0.01 mm।
পাঠ = 7 + 46 × 0.01 = 7.46 mm।

অন্যগুলো কেন নয়:
- **ক:** লঘিষ্ঠ গণন = পিচ/ঘর = 0.01 mm।
- **খ:** রৈখিক পাঠ যোগ করো।
- **ঘ:** বৃত্তাকার পাঠ × 0.01।

> ভার্নিয়ার ধ্রুবক = s/n; স্ক্রু গজের লঘিষ্ঠ গণন = পিচ/বৃত্তাকার ঘর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ভার্নিয়ার স্কেলের প্রধান স্কেলের ক্ষুদ্রতম ঘর 1 mm এবং ভার্নিয়ারের 20 ঘর প্রধান স্কেলের 19 ঘরের সমান। ভার্নিয়ার ধ্রুবক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.1 mm"},{"key":"b","text":"0.05 mm"},{"key":"c","text":"20 mm"},{"key":"d","text":"0.95 mm"}]$j$::jsonb, 'engine:HP1.1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি ভার্নিয়ার স্কেলের প্রধান স্কেলের ক্ষুদ্রতম ঘর 1 mm এবং ভার্নিয়ারের 20 ঘর প্রধান স্কেলের 19 ঘরের সমান। ভার্নিয়ার ধ্রুবক কত?$j$ and x.source_note = 'engine:HP1.1.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$VC = s/n = 1/20 mm = 0.05 mm।

অন্যগুলো কেন নয়:
- **ক:** সেটা n = 10 হলে।
- **গ:** VC = s/n।
- **ঘ:** VC = s − v = 1 − (19/20) = 1/20 mm।

> ভার্নিয়ার ধ্রুবক = s/n; স্ক্রু গজের লঘিষ্ঠ গণন = পিচ/বৃত্তাকার ঘর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্ক্রু গজের পিচ 1 mm এবং বৃত্তাকার স্কেলে 100 ঘর। রৈখিক স্কেল পাঠ 6 mm ও বৃত্তাকার স্কেল পাঠ 70 হলে মোট পাঠ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.7 mm"},{"key":"b","text":"76 mm"},{"key":"c","text":"13 mm"},{"key":"d","text":"6.7 mm"}]$j$::jsonb, 'engine:HP1.1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি স্ক্রু গজের পিচ 1 mm এবং বৃত্তাকার স্কেলে 100 ঘর। রৈখিক স্কেল পাঠ 6 mm ও বৃত্তাকার স্কেল পাঠ 70 হলে মোট পাঠ কত?$j$ and x.source_note = 'engine:HP1.1.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$LC = 1/100 = 0.01 mm।
পাঠ = 6 + 70 × 0.01 = 6.7 mm।

অন্যগুলো কেন নয়:
- **ক:** রৈখিক পাঠ যোগ করো।
- **খ:** বৃত্তাকার পাঠ × 0.01।
- **গ:** লঘিষ্ঠ গণন = পিচ/ঘর = 0.01 mm।

> ভার্নিয়ার ধ্রুবক = s/n; স্ক্রু গজের লঘিষ্ঠ গণন = পিচ/বৃত্তাকার ঘর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্ক্রু গজের পিচ 1 mm এবং বৃত্তাকার স্কেলে 100 ঘর। রৈখিক স্কেল পাঠ 3 mm ও বৃত্তাকার স্কেল পাঠ 63 হলে মোট পাঠ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3.63 mm"},{"key":"b","text":"9.3 mm"},{"key":"c","text":"66 mm"},{"key":"d","text":"0.63 mm"}]$j$::jsonb, 'engine:HP1.1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি স্ক্রু গজের পিচ 1 mm এবং বৃত্তাকার স্কেলে 100 ঘর। রৈখিক স্কেল পাঠ 3 mm ও বৃত্তাকার স্কেল পাঠ 63 হলে মোট পাঠ কত?$j$ and x.source_note = 'engine:HP1.1.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$LC = 1/100 = 0.01 mm।
পাঠ = 3 + 63 × 0.01 = 3.63 mm।

অন্যগুলো কেন নয়:
- **খ:** লঘিষ্ঠ গণন = পিচ/ঘর = 0.01 mm।
- **গ:** বৃত্তাকার পাঠ × 0.01।
- **ঘ:** রৈখিক পাঠ যোগ করো।

> ভার্নিয়ার ধ্রুবক = s/n; স্ক্রু গজের লঘিষ্ঠ গণন = পিচ/বৃত্তাকার ঘর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ভার্নিয়ার স্কেলের প্রধান স্কেলের ক্ষুদ্রতম ঘর 1 mm এবং ভার্নিয়ারের 10 ঘর প্রধান স্কেলের 9 ঘরের সমান। ভার্নিয়ার ধ্রুবক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 mm"},{"key":"b","text":"0.1 mm"},{"key":"c","text":"0.9 mm"},{"key":"d","text":"0.2 mm"}]$j$::jsonb, 'engine:HP1.1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি ভার্নিয়ার স্কেলের প্রধান স্কেলের ক্ষুদ্রতম ঘর 1 mm এবং ভার্নিয়ারের 10 ঘর প্রধান স্কেলের 9 ঘরের সমান। ভার্নিয়ার ধ্রুবক কত?$j$ and x.source_note = 'engine:HP1.1.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$VC = s/n = 1/10 mm = 0.1 mm।

অন্যগুলো কেন নয়:
- **ক:** VC = s/n।
- **গ:** VC = s − v = 1 − (9/10) = 1/10 mm।
- **ঘ:** A common slip value — recheck each step.

> ভার্নিয়ার ধ্রুবক = s/n; স্ক্রু গজের লঘিষ্ঠ গণন = পিচ/বৃত্তাকার ঘর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্ক্রু গজের পিচ 1 mm এবং বৃত্তাকার স্কেলে 100 ঘর। রৈখিক স্কেল পাঠ 7 mm ও বৃত্তাকার স্কেল পাঠ 55 হলে মোট পাঠ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12.5 mm"},{"key":"b","text":"7.55 mm"},{"key":"c","text":"62 mm"},{"key":"d","text":"0.55 mm"}]$j$::jsonb, 'engine:HP1.1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি স্ক্রু গজের পিচ 1 mm এবং বৃত্তাকার স্কেলে 100 ঘর। রৈখিক স্কেল পাঠ 7 mm ও বৃত্তাকার স্কেল পাঠ 55 হলে মোট পাঠ কত?$j$ and x.source_note = 'engine:HP1.1.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$LC = 1/100 = 0.01 mm।
পাঠ = 7 + 55 × 0.01 = 7.55 mm।

অন্যগুলো কেন নয়:
- **ক:** লঘিষ্ঠ গণন = পিচ/ঘর = 0.01 mm।
- **গ:** বৃত্তাকার পাঠ × 0.01।
- **ঘ:** রৈখিক পাঠ যোগ করো।

> ভার্নিয়ার ধ্রুবক = s/n; স্ক্রু গজের লঘিষ্ঠ গণন = পিচ/বৃত্তাকার ঘর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ভার্নিয়ার স্কেলের প্রধান স্কেলের ক্ষুদ্রতম ঘর 1 mm এবং ভার্নিয়ারের 20 ঘর প্রধান স্কেলের 19 ঘরের সমান। ভার্নিয়ার ধ্রুবক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.95 mm"},{"key":"b","text":"0.05 mm"},{"key":"c","text":"20 mm"},{"key":"d","text":"0.1 mm"}]$j$::jsonb, 'engine:HP1.1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি ভার্নিয়ার স্কেলের প্রধান স্কেলের ক্ষুদ্রতম ঘর 1 mm এবং ভার্নিয়ারের 20 ঘর প্রধান স্কেলের 19 ঘরের সমান। ভার্নিয়ার ধ্রুবক কত?$j$ and x.source_note = 'engine:HP1.1.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$VC = s/n = 1/20 mm = 0.05 mm।

অন্যগুলো কেন নয়:
- **ক:** VC = s − v = 1 − (19/20) = 1/20 mm।
- **গ:** VC = s/n।
- **ঘ:** সেটা n = 10 হলে।

> ভার্নিয়ার ধ্রুবক = s/n; স্ক্রু গজের লঘিষ্ঠ গণন = পিচ/বৃত্তাকার ঘর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ভার্নিয়ার স্কেলের প্রধান স্কেলের ক্ষুদ্রতম ঘর 1 mm এবং ভার্নিয়ারের 20 ঘর প্রধান স্কেলের 19 ঘরের সমান। ভার্নিয়ার ধ্রুবক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.05 mm"},{"key":"b","text":"0.95 mm"},{"key":"c","text":"20 mm"},{"key":"d","text":"0.1 mm"}]$j$::jsonb, 'engine:HP1.1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি ভার্নিয়ার স্কেলের প্রধান স্কেলের ক্ষুদ্রতম ঘর 1 mm এবং ভার্নিয়ারের 20 ঘর প্রধান স্কেলের 19 ঘরের সমান। ভার্নিয়ার ধ্রুবক কত?$j$ and x.source_note = 'engine:HP1.1.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$VC = s/n = 1/20 mm = 0.05 mm।

অন্যগুলো কেন নয়:
- **খ:** VC = s − v = 1 − (19/20) = 1/20 mm।
- **গ:** VC = s/n।
- **ঘ:** সেটা n = 10 হলে।

> ভার্নিয়ার ধ্রুবক = s/n; স্ক্রু গজের লঘিষ্ঠ গণন = পিচ/বৃত্তাকার ঘর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ভার্নিয়ার স্কেলের প্রধান স্কেলের ক্ষুদ্রতম ঘর 1 mm এবং ভার্নিয়ারের 10 ঘর প্রধান স্কেলের 9 ঘরের সমান। ভার্নিয়ার ধ্রুবক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.9 mm"},{"key":"b","text":"0.2 mm"},{"key":"c","text":"0.1 mm"},{"key":"d","text":"10 mm"}]$j$::jsonb, 'engine:HP1.1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি ভার্নিয়ার স্কেলের প্রধান স্কেলের ক্ষুদ্রতম ঘর 1 mm এবং ভার্নিয়ারের 10 ঘর প্রধান স্কেলের 9 ঘরের সমান। ভার্নিয়ার ধ্রুবক কত?$j$ and x.source_note = 'engine:HP1.1.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$VC = s/n = 1/10 mm = 0.1 mm।

অন্যগুলো কেন নয়:
- **ক:** VC = s − v = 1 − (9/10) = 1/10 mm।
- **খ:** A common slip value — recheck each step.
- **ঘ:** VC = s/n।

> ভার্নিয়ার ধ্রুবক = s/n; স্ক্রু গজের লঘিষ্ঠ গণন = পিচ/বৃত্তাকার ঘর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ভার্নিয়ার স্কেলের প্রধান স্কেলের ক্ষুদ্রতম ঘর 1 mm এবং ভার্নিয়ারের 20 ঘর প্রধান স্কেলের 19 ঘরের সমান। ভার্নিয়ার ধ্রুবক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.1 mm"},{"key":"b","text":"0.95 mm"},{"key":"c","text":"0.05 mm"},{"key":"d","text":"20 mm"}]$j$::jsonb, 'engine:HP1.1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি ভার্নিয়ার স্কেলের প্রধান স্কেলের ক্ষুদ্রতম ঘর 1 mm এবং ভার্নিয়ারের 20 ঘর প্রধান স্কেলের 19 ঘরের সমান। ভার্নিয়ার ধ্রুবক কত?$j$ and x.source_note = 'engine:HP1.1.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$VC = s/n = 1/20 mm = 0.05 mm।

অন্যগুলো কেন নয়:
- **ক:** সেটা n = 10 হলে।
- **খ:** VC = s − v = 1 − (19/20) = 1/20 mm।
- **ঘ:** VC = s/n।

> ভার্নিয়ার ধ্রুবক = s/n; স্ক্রু গজের লঘিষ্ঠ গণন = পিচ/বৃত্তাকার ঘর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্ক্রু গজের পিচ 1 mm এবং বৃত্তাকার স্কেলে 100 ঘর। রৈখিক স্কেল পাঠ 9 mm ও বৃত্তাকার স্কেল পাঠ 76 হলে মোট পাঠ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"85 mm"},{"key":"b","text":"9.76 mm"},{"key":"c","text":"16.6 mm"},{"key":"d","text":"0.76 mm"}]$j$::jsonb, 'engine:HP1.1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি স্ক্রু গজের পিচ 1 mm এবং বৃত্তাকার স্কেলে 100 ঘর। রৈখিক স্কেল পাঠ 9 mm ও বৃত্তাকার স্কেল পাঠ 76 হলে মোট পাঠ কত?$j$ and x.source_note = 'engine:HP1.1.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$LC = 1/100 = 0.01 mm।
পাঠ = 9 + 76 × 0.01 = 9.76 mm।

অন্যগুলো কেন নয়:
- **ক:** বৃত্তাকার পাঠ × 0.01।
- **গ:** লঘিষ্ঠ গণন = পিচ/ঘর = 0.01 mm।
- **ঘ:** রৈখিক পাঠ যোগ করো।

> ভার্নিয়ার ধ্রুবক = s/n; স্ক্রু গজের লঘিষ্ঠ গণন = পিচ/বৃত্তাকার ঘর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্ক্রু গজের পিচ 1 mm এবং বৃত্তাকার স্কেলে 100 ঘর। রৈখিক স্কেল পাঠ 4 mm ও বৃত্তাকার স্কেল পাঠ 22 হলে মোট পাঠ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"26 mm"},{"key":"b","text":"0.22 mm"},{"key":"c","text":"6.2 mm"},{"key":"d","text":"4.22 mm"}]$j$::jsonb, 'engine:HP1.1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি স্ক্রু গজের পিচ 1 mm এবং বৃত্তাকার স্কেলে 100 ঘর। রৈখিক স্কেল পাঠ 4 mm ও বৃত্তাকার স্কেল পাঠ 22 হলে মোট পাঠ কত?$j$ and x.source_note = 'engine:HP1.1.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$LC = 1/100 = 0.01 mm।
পাঠ = 4 + 22 × 0.01 = 4.22 mm।

অন্যগুলো কেন নয়:
- **ক:** বৃত্তাকার পাঠ × 0.01।
- **খ:** রৈখিক পাঠ যোগ করো।
- **গ:** লঘিষ্ঠ গণন = পিচ/ঘর = 0.01 mm।

> ভার্নিয়ার ধ্রুবক = s/n; স্ক্রু গজের লঘিষ্ঠ গণন = পিচ/বৃত্তাকার ঘর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্ক্রু গজের পিচ 1 mm এবং বৃত্তাকার স্কেলে 100 ঘর। রৈখিক স্কেল পাঠ 9 mm ও বৃত্তাকার স্কেল পাঠ 12 হলে মোট পাঠ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.12 mm"},{"key":"b","text":"21 mm"},{"key":"c","text":"10.2 mm"},{"key":"d","text":"9.12 mm"}]$j$::jsonb, 'engine:HP1.1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি স্ক্রু গজের পিচ 1 mm এবং বৃত্তাকার স্কেলে 100 ঘর। রৈখিক স্কেল পাঠ 9 mm ও বৃত্তাকার স্কেল পাঠ 12 হলে মোট পাঠ কত?$j$ and x.source_note = 'engine:HP1.1.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$LC = 1/100 = 0.01 mm।
পাঠ = 9 + 12 × 0.01 = 9.12 mm।

অন্যগুলো কেন নয়:
- **ক:** রৈখিক পাঠ যোগ করো।
- **খ:** বৃত্তাকার পাঠ × 0.01।
- **গ:** লঘিষ্ঠ গণন = পিচ/ঘর = 0.01 mm।

> ভার্নিয়ার ধ্রুবক = s/n; স্ক্রু গজের লঘিষ্ঠ গণন = পিচ/বৃত্তাকার ঘর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ভার্নিয়ার স্কেলের প্রধান স্কেলের ক্ষুদ্রতম ঘর 1 mm এবং ভার্নিয়ারের 10 ঘর প্রধান স্কেলের 9 ঘরের সমান। ভার্নিয়ার ধ্রুবক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 mm"},{"key":"b","text":"0.2 mm"},{"key":"c","text":"0.9 mm"},{"key":"d","text":"0.1 mm"}]$j$::jsonb, 'engine:HP1.1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি ভার্নিয়ার স্কেলের প্রধান স্কেলের ক্ষুদ্রতম ঘর 1 mm এবং ভার্নিয়ারের 10 ঘর প্রধান স্কেলের 9 ঘরের সমান। ভার্নিয়ার ধ্রুবক কত?$j$ and x.source_note = 'engine:HP1.1.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$VC = s/n = 1/10 mm = 0.1 mm।

অন্যগুলো কেন নয়:
- **ক:** VC = s/n।
- **খ:** A common slip value — recheck each step.
- **গ:** VC = s − v = 1 − (9/10) = 1/10 mm।

> ভার্নিয়ার ধ্রুবক = s/n; স্ক্রু গজের লঘিষ্ঠ গণন = পিচ/বৃত্তাকার ঘর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্ক্রু গজের পিচ 1 mm এবং বৃত্তাকার স্কেলে 100 ঘর। রৈখিক স্কেল পাঠ 9 mm ও বৃত্তাকার স্কেল পাঠ 86 হলে মোট পাঠ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"17.6 mm"},{"key":"b","text":"95 mm"},{"key":"c","text":"9.86 mm"},{"key":"d","text":"0.86 mm"}]$j$::jsonb, 'engine:HP1.1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি স্ক্রু গজের পিচ 1 mm এবং বৃত্তাকার স্কেলে 100 ঘর। রৈখিক স্কেল পাঠ 9 mm ও বৃত্তাকার স্কেল পাঠ 86 হলে মোট পাঠ কত?$j$ and x.source_note = 'engine:HP1.1.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$LC = 1/100 = 0.01 mm।
পাঠ = 9 + 86 × 0.01 = 9.86 mm।

অন্যগুলো কেন নয়:
- **ক:** লঘিষ্ঠ গণন = পিচ/ঘর = 0.01 mm।
- **খ:** বৃত্তাকার পাঠ × 0.01।
- **ঘ:** রৈখিক পাঠ যোগ করো।

> ভার্নিয়ার ধ্রুবক = s/n; স্ক্রু গজের লঘিষ্ঠ গণন = পিচ/বৃত্তাকার ঘর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ভার্নিয়ার স্কেলের প্রধান স্কেলের ক্ষুদ্রতম ঘর 1 mm এবং ভার্নিয়ারের 20 ঘর প্রধান স্কেলের 19 ঘরের সমান। ভার্নিয়ার ধ্রুবক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.95 mm"},{"key":"b","text":"0.1 mm"},{"key":"c","text":"20 mm"},{"key":"d","text":"0.05 mm"}]$j$::jsonb, 'engine:HP1.1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি ভার্নিয়ার স্কেলের প্রধান স্কেলের ক্ষুদ্রতম ঘর 1 mm এবং ভার্নিয়ারের 20 ঘর প্রধান স্কেলের 19 ঘরের সমান। ভার্নিয়ার ধ্রুবক কত?$j$ and x.source_note = 'engine:HP1.1.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$VC = s/n = 1/20 mm = 0.05 mm।

অন্যগুলো কেন নয়:
- **ক:** VC = s − v = 1 − (19/20) = 1/20 mm।
- **খ:** সেটা n = 10 হলে।
- **গ:** VC = s/n।

> ভার্নিয়ার ধ্রুবক = s/n; স্ক্রু গজের লঘিষ্ঠ গণন = পিচ/বৃত্তাকার ঘর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্ক্রু গজের পিচ 1 mm এবং বৃত্তাকার স্কেলে 100 ঘর। রৈখিক স্কেল পাঠ 3 mm ও বৃত্তাকার স্কেল পাঠ 34 হলে মোট পাঠ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6.4 mm"},{"key":"b","text":"3.34 mm"},{"key":"c","text":"37 mm"},{"key":"d","text":"0.34 mm"}]$j$::jsonb, 'engine:HP1.1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি স্ক্রু গজের পিচ 1 mm এবং বৃত্তাকার স্কেলে 100 ঘর। রৈখিক স্কেল পাঠ 3 mm ও বৃত্তাকার স্কেল পাঠ 34 হলে মোট পাঠ কত?$j$ and x.source_note = 'engine:HP1.1.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$LC = 1/100 = 0.01 mm।
পাঠ = 3 + 34 × 0.01 = 3.34 mm।

অন্যগুলো কেন নয়:
- **ক:** লঘিষ্ঠ গণন = পিচ/ঘর = 0.01 mm।
- **গ:** বৃত্তাকার পাঠ × 0.01।
- **ঘ:** রৈখিক পাঠ যোগ করো।

> ভার্নিয়ার ধ্রুবক = s/n; স্ক্রু গজের লঘিষ্ঠ গণন = পিচ/বৃত্তাকার ঘর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ভার্নিয়ার স্কেলের প্রধান স্কেলের ক্ষুদ্রতম ঘর 1 mm এবং ভার্নিয়ারের 50 ঘর প্রধান স্কেলের 49 ঘরের সমান। ভার্নিয়ার ধ্রুবক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.02 mm"},{"key":"b","text":"50 mm"},{"key":"c","text":"0.1 mm"},{"key":"d","text":"0.98 mm"}]$j$::jsonb, 'engine:HP1.1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 4) and not exists (select 1 from questions x where x.body = $j$একটি ভার্নিয়ার স্কেলের প্রধান স্কেলের ক্ষুদ্রতম ঘর 1 mm এবং ভার্নিয়ারের 50 ঘর প্রধান স্কেলের 49 ঘরের সমান। ভার্নিয়ার ধ্রুবক কত?$j$ and x.source_note = 'engine:HP1.1.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$VC = s/n = 1/50 mm = 0.02 mm।

অন্যগুলো কেন নয়:
- **খ:** VC = s/n।
- **গ:** সেটা n = 10 হলে।
- **ঘ:** VC = s − v = 1 − (49/50) = 1/50 mm।

> ভার্নিয়ার ধ্রুবক = s/n; স্ক্রু গজের লঘিষ্ঠ গণন = পিচ/বৃত্তাকার ঘর।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.1.5.t001', pg_temp.tid('phy1', 1, 5), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.1.5.t001","topic":5,"level":2,"vars":{"a":{"set":[1,2,3,4]},"b":{"set":[1,2,3]}},"variants":[{"stems":["$P = \\dfrac{a^3 b^2}{c}$। a, b, c পরিমাপে আপেক্ষিক ত্রুটি যথাক্রমে {a}%, {b}% ও 1% হলে P তে সর্বোচ্চ আপেক্ষিক ত্রুটি কত?"],"answer":"3*a+2*b+1","unit":"%","format":"int","distractors":[{"expr":"a+b+1","why":"ঘাত দিয়ে গুণ করো।"},{"expr":"3*a+2*b-1","why":"ভাগের ত্রুটিও যোগ হয়।"},{"expr":"a*b","why":"ঘাত × আপেক্ষিক ত্রুটি যোগ।"}],"solution":["ΔP/P = 3(Δa/a) + 2(Δb/b) + Δc/c।","= {=3*a} + {=2*b} + 1 = {=3*a+2*b+1}%।"]}],"concept":["গুণ-ভাগ-ঘাতে আপেক্ষিক ত্রুটি: ঘাত × ত্রুটি, সব যোগ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$P = \dfrac{a^3 b^2}{c}$। a, b, c পরিমাপে আপেক্ষিক ত্রুটি যথাক্রমে 3%, 1% ও 1% হলে P তে সর্বোচ্চ আপেক্ষিক ত্রুটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 %"},{"key":"b","text":"12 %"},{"key":"c","text":"5 %"},{"key":"d","text":"3 %"}]$j$::jsonb, 'engine:HP1.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$$P = \dfrac{a^3 b^2}{c}$। a, b, c পরিমাপে আপেক্ষিক ত্রুটি যথাক্রমে 3%, 1% ও 1% হলে P তে সর্বোচ্চ আপেক্ষিক ত্রুটি কত?$j$ and x.source_note = 'engine:HP1.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ΔP/P = 3(Δa/a) + 2(Δb/b) + Δc/c।
= 9 + 2 + 1 = 12%।

অন্যগুলো কেন নয়:
- **ক:** ভাগের ত্রুটিও যোগ হয়।
- **গ:** ঘাত দিয়ে গুণ করো।
- **ঘ:** ঘাত × আপেক্ষিক ত্রুটি যোগ।

> গুণ-ভাগ-ঘাতে আপেক্ষিক ত্রুটি: ঘাত × ত্রুটি, সব যোগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$P = \dfrac{a^3 b^2}{c}$। a, b, c পরিমাপে আপেক্ষিক ত্রুটি যথাক্রমে 1%, 1% ও 1% হলে P তে সর্বোচ্চ আপেক্ষিক ত্রুটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 %"},{"key":"b","text":"3 %"},{"key":"c","text":"6 %"},{"key":"d","text":"4 %"}]$j$::jsonb, 'engine:HP1.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$$P = \dfrac{a^3 b^2}{c}$। a, b, c পরিমাপে আপেক্ষিক ত্রুটি যথাক্রমে 1%, 1% ও 1% হলে P তে সর্বোচ্চ আপেক্ষিক ত্রুটি কত?$j$ and x.source_note = 'engine:HP1.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ΔP/P = 3(Δa/a) + 2(Δb/b) + Δc/c।
= 3 + 2 + 1 = 6%।

অন্যগুলো কেন নয়:
- **ক:** ঘাত × আপেক্ষিক ত্রুটি যোগ।
- **খ:** ঘাত দিয়ে গুণ করো।
- **ঘ:** ভাগের ত্রুটিও যোগ হয়।

> গুণ-ভাগ-ঘাতে আপেক্ষিক ত্রুটি: ঘাত × ত্রুটি, সব যোগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$P = \dfrac{a^3 b^2}{c}$। a, b, c পরিমাপে আপেক্ষিক ত্রুটি যথাক্রমে 1%, 1% ও 1% হলে P তে সর্বোচ্চ আপেক্ষিক ত্রুটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 %"},{"key":"b","text":"3 %"},{"key":"c","text":"6 %"},{"key":"d","text":"1 %"}]$j$::jsonb, 'engine:HP1.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$$P = \dfrac{a^3 b^2}{c}$। a, b, c পরিমাপে আপেক্ষিক ত্রুটি যথাক্রমে 1%, 1% ও 1% হলে P তে সর্বোচ্চ আপেক্ষিক ত্রুটি কত?$j$ and x.source_note = 'engine:HP1.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ΔP/P = 3(Δa/a) + 2(Δb/b) + Δc/c।
= 3 + 2 + 1 = 6%।

অন্যগুলো কেন নয়:
- **ক:** ভাগের ত্রুটিও যোগ হয়।
- **খ:** ঘাত দিয়ে গুণ করো।
- **ঘ:** ঘাত × আপেক্ষিক ত্রুটি যোগ।

> গুণ-ভাগ-ঘাতে আপেক্ষিক ত্রুটি: ঘাত × ত্রুটি, সব যোগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$P = \dfrac{a^3 b^2}{c}$। a, b, c পরিমাপে আপেক্ষিক ত্রুটি যথাক্রমে 4%, 3% ও 1% হলে P তে সর্বোচ্চ আপেক্ষিক ত্রুটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8 %"},{"key":"b","text":"19 %"},{"key":"c","text":"12 %"},{"key":"d","text":"17 %"}]$j$::jsonb, 'engine:HP1.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$$P = \dfrac{a^3 b^2}{c}$। a, b, c পরিমাপে আপেক্ষিক ত্রুটি যথাক্রমে 4%, 3% ও 1% হলে P তে সর্বোচ্চ আপেক্ষিক ত্রুটি কত?$j$ and x.source_note = 'engine:HP1.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ΔP/P = 3(Δa/a) + 2(Δb/b) + Δc/c।
= 12 + 6 + 1 = 19%।

অন্যগুলো কেন নয়:
- **ক:** ঘাত দিয়ে গুণ করো।
- **গ:** ঘাত × আপেক্ষিক ত্রুটি যোগ।
- **ঘ:** ভাগের ত্রুটিও যোগ হয়।

> গুণ-ভাগ-ঘাতে আপেক্ষিক ত্রুটি: ঘাত × ত্রুটি, সব যোগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$P = \dfrac{a^3 b^2}{c}$। a, b, c পরিমাপে আপেক্ষিক ত্রুটি যথাক্রমে 2%, 3% ও 1% হলে P তে সর্বোচ্চ আপেক্ষিক ত্রুটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6 %"},{"key":"b","text":"26 %"},{"key":"c","text":"11 %"},{"key":"d","text":"13 %"}]$j$::jsonb, 'engine:HP1.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$$P = \dfrac{a^3 b^2}{c}$। a, b, c পরিমাপে আপেক্ষিক ত্রুটি যথাক্রমে 2%, 3% ও 1% হলে P তে সর্বোচ্চ আপেক্ষিক ত্রুটি কত?$j$ and x.source_note = 'engine:HP1.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ΔP/P = 3(Δa/a) + 2(Δb/b) + Δc/c।
= 6 + 6 + 1 = 13%।

অন্যগুলো কেন নয়:
- **ক:** ঘাত দিয়ে গুণ করো।
- **খ:** A common slip value — recheck each step.
- **গ:** ভাগের ত্রুটিও যোগ হয়।

> গুণ-ভাগ-ঘাতে আপেক্ষিক ত্রুটি: ঘাত × ত্রুটি, সব যোগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$P = \dfrac{a^3 b^2}{c}$। a, b, c পরিমাপে আপেক্ষিক ত্রুটি যথাক্রমে 2%, 2% ও 1% হলে P তে সর্বোচ্চ আপেক্ষিক ত্রুটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 %"},{"key":"b","text":"11 %"},{"key":"c","text":"9 %"},{"key":"d","text":"4 %"}]$j$::jsonb, 'engine:HP1.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$$P = \dfrac{a^3 b^2}{c}$। a, b, c পরিমাপে আপেক্ষিক ত্রুটি যথাক্রমে 2%, 2% ও 1% হলে P তে সর্বোচ্চ আপেক্ষিক ত্রুটি কত?$j$ and x.source_note = 'engine:HP1.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ΔP/P = 3(Δa/a) + 2(Δb/b) + Δc/c।
= 6 + 4 + 1 = 11%।

অন্যগুলো কেন নয়:
- **ক:** ঘাত দিয়ে গুণ করো।
- **গ:** ভাগের ত্রুটিও যোগ হয়।
- **ঘ:** ঘাত × আপেক্ষিক ত্রুটি যোগ।

> গুণ-ভাগ-ঘাতে আপেক্ষিক ত্রুটি: ঘাত × ত্রুটি, সব যোগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$P = \dfrac{a^3 b^2}{c}$। a, b, c পরিমাপে আপেক্ষিক ত্রুটি যথাক্রমে 1%, 3% ও 1% হলে P তে সর্বোচ্চ আপেক্ষিক ত্রুটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8 %"},{"key":"b","text":"5 %"},{"key":"c","text":"10 %"},{"key":"d","text":"3 %"}]$j$::jsonb, 'engine:HP1.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$$P = \dfrac{a^3 b^2}{c}$। a, b, c পরিমাপে আপেক্ষিক ত্রুটি যথাক্রমে 1%, 3% ও 1% হলে P তে সর্বোচ্চ আপেক্ষিক ত্রুটি কত?$j$ and x.source_note = 'engine:HP1.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ΔP/P = 3(Δa/a) + 2(Δb/b) + Δc/c।
= 3 + 6 + 1 = 10%।

অন্যগুলো কেন নয়:
- **ক:** ভাগের ত্রুটিও যোগ হয়।
- **খ:** ঘাত দিয়ে গুণ করো।
- **ঘ:** ঘাত × আপেক্ষিক ত্রুটি যোগ।

> গুণ-ভাগ-ঘাতে আপেক্ষিক ত্রুটি: ঘাত × ত্রুটি, সব যোগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$P = \dfrac{a^3 b^2}{c}$। a, b, c পরিমাপে আপেক্ষিক ত্রুটি যথাক্রমে 4%, 1% ও 1% হলে P তে সর্বোচ্চ আপেক্ষিক ত্রুটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 %"},{"key":"b","text":"13 %"},{"key":"c","text":"6 %"},{"key":"d","text":"15 %"}]$j$::jsonb, 'engine:HP1.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$$P = \dfrac{a^3 b^2}{c}$। a, b, c পরিমাপে আপেক্ষিক ত্রুটি যথাক্রমে 4%, 1% ও 1% হলে P তে সর্বোচ্চ আপেক্ষিক ত্রুটি কত?$j$ and x.source_note = 'engine:HP1.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ΔP/P = 3(Δa/a) + 2(Δb/b) + Δc/c।
= 12 + 2 + 1 = 15%।

অন্যগুলো কেন নয়:
- **ক:** ঘাত × আপেক্ষিক ত্রুটি যোগ।
- **খ:** ভাগের ত্রুটিও যোগ হয়।
- **গ:** ঘাত দিয়ে গুণ করো।

> গুণ-ভাগ-ঘাতে আপেক্ষিক ত্রুটি: ঘাত × ত্রুটি, সব যোগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$P = \dfrac{a^3 b^2}{c}$। a, b, c পরিমাপে আপেক্ষিক ত্রুটি যথাক্রমে 3%, 2% ও 1% হলে P তে সর্বোচ্চ আপেক্ষিক ত্রুটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6 %"},{"key":"b","text":"12 %"},{"key":"c","text":"28 %"},{"key":"d","text":"14 %"}]$j$::jsonb, 'engine:HP1.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$$P = \dfrac{a^3 b^2}{c}$। a, b, c পরিমাপে আপেক্ষিক ত্রুটি যথাক্রমে 3%, 2% ও 1% হলে P তে সর্বোচ্চ আপেক্ষিক ত্রুটি কত?$j$ and x.source_note = 'engine:HP1.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ΔP/P = 3(Δa/a) + 2(Δb/b) + Δc/c।
= 9 + 4 + 1 = 14%।

অন্যগুলো কেন নয়:
- **ক:** ঘাত দিয়ে গুণ করো।
- **খ:** ভাগের ত্রুটিও যোগ হয়।
- **গ:** A common slip value — recheck each step.

> গুণ-ভাগ-ঘাতে আপেক্ষিক ত্রুটি: ঘাত × ত্রুটি, সব যোগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$P = \dfrac{a^3 b^2}{c}$। a, b, c পরিমাপে আপেক্ষিক ত্রুটি যথাক্রমে 3%, 3% ও 1% হলে P তে সর্বোচ্চ আপেক্ষিক ত্রুটি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7 %"},{"key":"b","text":"14 %"},{"key":"c","text":"9 %"},{"key":"d","text":"16 %"}]$j$::jsonb, 'engine:HP1.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$$P = \dfrac{a^3 b^2}{c}$। a, b, c পরিমাপে আপেক্ষিক ত্রুটি যথাক্রমে 3%, 3% ও 1% হলে P তে সর্বোচ্চ আপেক্ষিক ত্রুটি কত?$j$ and x.source_note = 'engine:HP1.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ΔP/P = 3(Δa/a) + 2(Δb/b) + Δc/c।
= 9 + 6 + 1 = 16%।

অন্যগুলো কেন নয়:
- **ক:** ঘাত দিয়ে গুণ করো।
- **খ:** ভাগের ত্রুটিও যোগ হয়।
- **গ:** ঘাত × আপেক্ষিক ত্রুটি যোগ।

> গুণ-ভাগ-ঘাতে আপেক্ষিক ত্রুটি: ঘাত × ত্রুটি, সব যোগ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.1.5.p001', pg_temp.tid('phy1', 1, 5), 'statement_pool', 1, 'board', 'bn', $j${"kind":"statement_pool","id":"HP1.1.5.p001","topic":5,"level":1,"stems":{"pick_true":["কোন সংখ্যায় তাৎপর্যপূর্ণ অঙ্ক 3টি?"],"pick_false":["কোন সংখ্যায় তাৎপর্যপূর্ণ অঙ্ক 3টি নয়?"]},"true":[{"text":"0.00250","why":"2, 5 ও শেষের 0।"},{"text":"3.08","why":"মাঝের শূন্য গোনা হয়।"},{"text":"4.50×10³","why":"সূচক রূপে 4, 5, 0।"},{"text":"1.20","why":"শেষের শূন্য দশমিকের পরে।"}],"false":[{"text":"0.0025","why":"শুধু 2, 5 — দুটি।"},{"text":"3.080","why":"চারটি।"},{"text":"4.5×10³","why":"দুটি।"},{"text":"12.30","why":"চারটি।"},{"text":"1002","why":"চারটি।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন সংখ্যায় তাৎপর্যপূর্ণ অঙ্ক 3টি নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"3.08"},{"key":"b","text":"12.30"},{"key":"c","text":"0.00250"},{"key":"d","text":"4.50×10³"}]$j$::jsonb, 'engine:HP1.1.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$কোন সংখ্যায় তাৎপর্যপূর্ণ অঙ্ক 3টি নয়?$j$ and x.source_note = 'engine:HP1.1.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: চারটি।

অন্যগুলো কেন নয়:
- **ক:** True: মাঝের শূন্য গোনা হয়।
- **গ:** True: 2, 5 ও শেষের 0।
- **ঘ:** True: সূচক রূপে 4, 5, 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন সংখ্যায় তাৎপর্যপূর্ণ অঙ্ক 3টি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"3.08"},{"key":"b","text":"4.5×10³"},{"key":"c","text":"1002"},{"key":"d","text":"12.30"}]$j$::jsonb, 'engine:HP1.1.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$কোন সংখ্যায় তাৎপর্যপূর্ণ অঙ্ক 3টি?$j$ and x.source_note = 'engine:HP1.1.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: মাঝের শূন্য গোনা হয়।

অন্যগুলো কেন নয়:
- **খ:** False: দুটি।
- **গ:** False: চারটি।
- **ঘ:** False: চারটি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন সংখ্যায় তাৎপর্যপূর্ণ অঙ্ক 3টি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"4.5×10³"},{"key":"b","text":"3.08"},{"key":"c","text":"1002"},{"key":"d","text":"3.080"}]$j$::jsonb, 'engine:HP1.1.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$কোন সংখ্যায় তাৎপর্যপূর্ণ অঙ্ক 3টি?$j$ and x.source_note = 'engine:HP1.1.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: মাঝের শূন্য গোনা হয়।

অন্যগুলো কেন নয়:
- **ক:** False: দুটি।
- **গ:** False: চারটি।
- **ঘ:** False: চারটি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন সংখ্যায় তাৎপর্যপূর্ণ অঙ্ক 3টি নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"1.20"},{"key":"b","text":"4.50×10³"},{"key":"c","text":"0.00250"},{"key":"d","text":"4.5×10³"}]$j$::jsonb, 'engine:HP1.1.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$কোন সংখ্যায় তাৎপর্যপূর্ণ অঙ্ক 3টি নয়?$j$ and x.source_note = 'engine:HP1.1.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: দুটি।

অন্যগুলো কেন নয়:
- **ক:** True: শেষের শূন্য দশমিকের পরে।
- **খ:** True: সূচক রূপে 4, 5, 0।
- **গ:** True: 2, 5 ও শেষের 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন সংখ্যায় তাৎপর্যপূর্ণ অঙ্ক 3টি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"12.30"},{"key":"b","text":"3.08"},{"key":"c","text":"0.0025"},{"key":"d","text":"3.080"}]$j$::jsonb, 'engine:HP1.1.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$কোন সংখ্যায় তাৎপর্যপূর্ণ অঙ্ক 3টি?$j$ and x.source_note = 'engine:HP1.1.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: মাঝের শূন্য গোনা হয়।

অন্যগুলো কেন নয়:
- **ক:** False: চারটি।
- **গ:** False: শুধু 2, 5 — দুটি।
- **ঘ:** False: চারটি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন সংখ্যায় তাৎপর্যপূর্ণ অঙ্ক 3টি নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"4.5×10³"},{"key":"b","text":"1.20"},{"key":"c","text":"0.00250"},{"key":"d","text":"4.50×10³"}]$j$::jsonb, 'engine:HP1.1.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$কোন সংখ্যায় তাৎপর্যপূর্ণ অঙ্ক 3টি নয়?$j$ and x.source_note = 'engine:HP1.1.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: দুটি।

অন্যগুলো কেন নয়:
- **খ:** True: শেষের শূন্য দশমিকের পরে।
- **গ:** True: 2, 5 ও শেষের 0।
- **ঘ:** True: সূচক রূপে 4, 5, 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন সংখ্যায় তাৎপর্যপূর্ণ অঙ্ক 3টি নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"0.00250"},{"key":"b","text":"3.080"},{"key":"c","text":"1.20"},{"key":"d","text":"4.50×10³"}]$j$::jsonb, 'engine:HP1.1.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$কোন সংখ্যায় তাৎপর্যপূর্ণ অঙ্ক 3টি নয়?$j$ and x.source_note = 'engine:HP1.1.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: চারটি।

অন্যগুলো কেন নয়:
- **ক:** True: 2, 5 ও শেষের 0।
- **গ:** True: শেষের শূন্য দশমিকের পরে।
- **ঘ:** True: সূচক রূপে 4, 5, 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন সংখ্যায় তাৎপর্যপূর্ণ অঙ্ক 3টি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"4.5×10³"},{"key":"b","text":"0.0025"},{"key":"c","text":"3.080"},{"key":"d","text":"3.08"}]$j$::jsonb, 'engine:HP1.1.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$কোন সংখ্যায় তাৎপর্যপূর্ণ অঙ্ক 3টি?$j$ and x.source_note = 'engine:HP1.1.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: মাঝের শূন্য গোনা হয়।

অন্যগুলো কেন নয়:
- **ক:** False: দুটি।
- **খ:** False: শুধু 2, 5 — দুটি।
- **গ:** False: চারটি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন সংখ্যায় তাৎপর্যপূর্ণ অঙ্ক 3টি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"12.30"},{"key":"b","text":"4.5×10³"},{"key":"c","text":"3.08"},{"key":"d","text":"0.0025"}]$j$::jsonb, 'engine:HP1.1.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$কোন সংখ্যায় তাৎপর্যপূর্ণ অঙ্ক 3টি?$j$ and x.source_note = 'engine:HP1.1.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: মাঝের শূন্য গোনা হয়।

অন্যগুলো কেন নয়:
- **ক:** False: চারটি।
- **খ:** False: দুটি।
- **ঘ:** False: শুধু 2, 5 — দুটি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন সংখ্যায় তাৎপর্যপূর্ণ অঙ্ক 3টি নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"1002"},{"key":"b","text":"4.50×10³"},{"key":"c","text":"1.20"},{"key":"d","text":"0.00250"}]$j$::jsonb, 'engine:HP1.1.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$কোন সংখ্যায় তাৎপর্যপূর্ণ অঙ্ক 3টি নয়?$j$ and x.source_note = 'engine:HP1.1.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: চারটি।

অন্যগুলো কেন নয়:
- **খ:** True: সূচক রূপে 4, 5, 0।
- **গ:** True: শেষের শূন্য দশমিকের পরে।
- **ঘ:** True: 2, 5 ও শেষের 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন সংখ্যায় তাৎপর্যপূর্ণ অঙ্ক 3টি নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"3.080"},{"key":"b","text":"0.00250"},{"key":"c","text":"4.50×10³"},{"key":"d","text":"1.20"}]$j$::jsonb, 'engine:HP1.1.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$কোন সংখ্যায় তাৎপর্যপূর্ণ অঙ্ক 3টি নয়?$j$ and x.source_note = 'engine:HP1.1.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: চারটি।

অন্যগুলো কেন নয়:
- **খ:** True: 2, 5 ও শেষের 0।
- **গ:** True: সূচক রূপে 4, 5, 0।
- **ঘ:** True: শেষের শূন্য দশমিকের পরে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন সংখ্যায় তাৎপর্যপূর্ণ অঙ্ক 3টি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"4.5×10³"},{"key":"b","text":"1002"},{"key":"c","text":"3.08"},{"key":"d","text":"12.30"}]$j$::jsonb, 'engine:HP1.1.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$কোন সংখ্যায় তাৎপর্যপূর্ণ অঙ্ক 3টি?$j$ and x.source_note = 'engine:HP1.1.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: মাঝের শূন্য গোনা হয়।

অন্যগুলো কেন নয়:
- **ক:** False: দুটি।
- **খ:** False: চারটি।
- **ঘ:** False: চারটি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন সংখ্যায় তাৎপর্যপূর্ণ অঙ্ক 3টি নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"3.08"},{"key":"b","text":"0.0025"},{"key":"c","text":"0.00250"},{"key":"d","text":"1.20"}]$j$::jsonb, 'engine:HP1.1.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$কোন সংখ্যায় তাৎপর্যপূর্ণ অঙ্ক 3টি নয়?$j$ and x.source_note = 'engine:HP1.1.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: শুধু 2, 5 — দুটি।

অন্যগুলো কেন নয়:
- **ক:** True: মাঝের শূন্য গোনা হয়।
- **গ:** True: 2, 5 ও শেষের 0।
- **ঘ:** True: শেষের শূন্য দশমিকের পরে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন সংখ্যায় তাৎপর্যপূর্ণ অঙ্ক 3টি নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"0.0025"},{"key":"b","text":"4.50×10³"},{"key":"c","text":"3.08"},{"key":"d","text":"0.00250"}]$j$::jsonb, 'engine:HP1.1.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$কোন সংখ্যায় তাৎপর্যপূর্ণ অঙ্ক 3টি নয়?$j$ and x.source_note = 'engine:HP1.1.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: শুধু 2, 5 — দুটি।

অন্যগুলো কেন নয়:
- **খ:** True: সূচক রূপে 4, 5, 0।
- **গ:** True: মাঝের শূন্য গোনা হয়।
- **ঘ:** True: 2, 5 ও শেষের 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন সংখ্যায় তাৎপর্যপূর্ণ অঙ্ক 3টি নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"4.5×10³"},{"key":"b","text":"0.00250"},{"key":"c","text":"4.50×10³"},{"key":"d","text":"1.20"}]$j$::jsonb, 'engine:HP1.1.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$কোন সংখ্যায় তাৎপর্যপূর্ণ অঙ্ক 3টি নয়?$j$ and x.source_note = 'engine:HP1.1.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: দুটি।

অন্যগুলো কেন নয়:
- **খ:** True: 2, 5 ও শেষের 0।
- **গ:** True: সূচক রূপে 4, 5, 0।
- **ঘ:** True: শেষের শূন্য দশমিকের পরে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন সংখ্যায় তাৎপর্যপূর্ণ অঙ্ক 3টি নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"12.30"},{"key":"b","text":"3.08"},{"key":"c","text":"1.20"},{"key":"d","text":"4.50×10³"}]$j$::jsonb, 'engine:HP1.1.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$কোন সংখ্যায় তাৎপর্যপূর্ণ অঙ্ক 3টি নয়?$j$ and x.source_note = 'engine:HP1.1.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: চারটি।

অন্যগুলো কেন নয়:
- **খ:** True: মাঝের শূন্য গোনা হয়।
- **গ:** True: শেষের শূন্য দশমিকের পরে।
- **ঘ:** True: সূচক রূপে 4, 5, 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন সংখ্যায় তাৎপর্যপূর্ণ অঙ্ক 3টি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"3.080"},{"key":"b","text":"4.5×10³"},{"key":"c","text":"3.08"},{"key":"d","text":"12.30"}]$j$::jsonb, 'engine:HP1.1.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$কোন সংখ্যায় তাৎপর্যপূর্ণ অঙ্ক 3টি?$j$ and x.source_note = 'engine:HP1.1.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: মাঝের শূন্য গোনা হয়।

অন্যগুলো কেন নয়:
- **ক:** False: চারটি।
- **খ:** False: দুটি।
- **ঘ:** False: চারটি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন সংখ্যায় তাৎপর্যপূর্ণ অঙ্ক 3টি নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"0.00250"},{"key":"b","text":"3.08"},{"key":"c","text":"1002"},{"key":"d","text":"1.20"}]$j$::jsonb, 'engine:HP1.1.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$কোন সংখ্যায় তাৎপর্যপূর্ণ অঙ্ক 3টি নয়?$j$ and x.source_note = 'engine:HP1.1.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: চারটি।

অন্যগুলো কেন নয়:
- **ক:** True: 2, 5 ও শেষের 0।
- **খ:** True: মাঝের শূন্য গোনা হয়।
- **ঘ:** True: শেষের শূন্য দশমিকের পরে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন সংখ্যায় তাৎপর্যপূর্ণ অঙ্ক 3টি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"3.080"},{"key":"b","text":"0.0025"},{"key":"c","text":"0.00250"},{"key":"d","text":"4.5×10³"}]$j$::jsonb, 'engine:HP1.1.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$কোন সংখ্যায় তাৎপর্যপূর্ণ অঙ্ক 3টি?$j$ and x.source_note = 'engine:HP1.1.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: 2, 5 ও শেষের 0।

অন্যগুলো কেন নয়:
- **ক:** False: চারটি।
- **খ:** False: শুধু 2, 5 — দুটি।
- **ঘ:** False: দুটি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন সংখ্যায় তাৎপর্যপূর্ণ অঙ্ক 3টি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"1002"},{"key":"b","text":"4.5×10³"},{"key":"c","text":"1.20"},{"key":"d","text":"12.30"}]$j$::jsonb, 'engine:HP1.1.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 5) and not exists (select 1 from questions x where x.body = $j$কোন সংখ্যায় তাৎপর্যপূর্ণ অঙ্ক 3টি?$j$ and x.source_note = 'engine:HP1.1.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: শেষের শূন্য দশমিকের পরে।

অন্যগুলো কেন নয়:
- **ক:** False: চারটি।
- **খ:** False: দুটি।
- **ঘ:** False: চারটি।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.1.2.p001', pg_temp.tid('phy1', 1, 2), 'statement_pool', 1, 'board', 'bn', $j${"kind":"statement_pool","id":"HP1.1.2.p001","topic":2,"level":1,"stems":{"pick_true":["কোনটি মৌলিক (SI মূল) রাশি?"],"pick_false":["কোনটি লব্ধ রাশি?"]},"true":[{"text":"দীপন তীব্রতা","why":"একক ক্যান্ডেলা।"},{"text":"তড়িৎ প্রবাহ","why":"একক অ্যাম্পিয়ার।"},{"text":"পদার্থের পরিমাণ","why":"একক মোল।"},{"text":"তাপমাত্রা","why":"একক কেলভিন।"},{"text":"ভর","why":"একক কিলোগ্রাম।"}],"false":[{"text":"বল","why":"kg·m/s²।"},{"text":"আধান","why":"A·s।"},{"text":"আয়তন","why":"m³।"},{"text":"বেগ","why":"m/s।"},{"text":"শক্তি","why":"kg·m²/s²।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি লব্ধ রাশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"ভর"},{"key":"b","text":"দীপন তীব্রতা"},{"key":"c","text":"তড়িৎ প্রবাহ"},{"key":"d","text":"বেগ"}]$j$::jsonb, 'engine:HP1.1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 2) and not exists (select 1 from questions x where x.body = $j$কোনটি লব্ধ রাশি?$j$ and x.source_note = 'engine:HP1.1.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: m/s।

অন্যগুলো কেন নয়:
- **ক:** True: একক কিলোগ্রাম।
- **খ:** True: একক ক্যান্ডেলা।
- **গ:** True: একক অ্যাম্পিয়ার।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি মৌলিক (SI মূল) রাশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"বেগ"},{"key":"b","text":"আধান"},{"key":"c","text":"পদার্থের পরিমাণ"},{"key":"d","text":"বল"}]$j$::jsonb, 'engine:HP1.1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 2) and not exists (select 1 from questions x where x.body = $j$কোনটি মৌলিক (SI মূল) রাশি?$j$ and x.source_note = 'engine:HP1.1.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: একক মোল।

অন্যগুলো কেন নয়:
- **ক:** False: m/s।
- **খ:** False: A·s।
- **ঘ:** False: kg·m/s²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি লব্ধ রাশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"ভর"},{"key":"b","text":"তড়িৎ প্রবাহ"},{"key":"c","text":"পদার্থের পরিমাণ"},{"key":"d","text":"আয়তন"}]$j$::jsonb, 'engine:HP1.1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 2) and not exists (select 1 from questions x where x.body = $j$কোনটি লব্ধ রাশি?$j$ and x.source_note = 'engine:HP1.1.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: m³।

অন্যগুলো কেন নয়:
- **ক:** True: একক কিলোগ্রাম।
- **খ:** True: একক অ্যাম্পিয়ার।
- **গ:** True: একক মোল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি লব্ধ রাশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"ভর"},{"key":"b","text":"তাপমাত্রা"},{"key":"c","text":"পদার্থের পরিমাণ"},{"key":"d","text":"শক্তি"}]$j$::jsonb, 'engine:HP1.1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 2) and not exists (select 1 from questions x where x.body = $j$কোনটি লব্ধ রাশি?$j$ and x.source_note = 'engine:HP1.1.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: kg·m²/s²।

অন্যগুলো কেন নয়:
- **ক:** True: একক কিলোগ্রাম।
- **খ:** True: একক কেলভিন।
- **গ:** True: একক মোল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি মৌলিক (SI মূল) রাশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"শক্তি"},{"key":"b","text":"পদার্থের পরিমাণ"},{"key":"c","text":"আয়তন"},{"key":"d","text":"বেগ"}]$j$::jsonb, 'engine:HP1.1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 2) and not exists (select 1 from questions x where x.body = $j$কোনটি মৌলিক (SI মূল) রাশি?$j$ and x.source_note = 'engine:HP1.1.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: একক মোল।

অন্যগুলো কেন নয়:
- **ক:** False: kg·m²/s²।
- **গ:** False: m³।
- **ঘ:** False: m/s।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি লব্ধ রাশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"বেগ"},{"key":"b","text":"দীপন তীব্রতা"},{"key":"c","text":"তড়িৎ প্রবাহ"},{"key":"d","text":"ভর"}]$j$::jsonb, 'engine:HP1.1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 2) and not exists (select 1 from questions x where x.body = $j$কোনটি লব্ধ রাশি?$j$ and x.source_note = 'engine:HP1.1.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: m/s।

অন্যগুলো কেন নয়:
- **খ:** True: একক ক্যান্ডেলা।
- **গ:** True: একক অ্যাম্পিয়ার।
- **ঘ:** True: একক কিলোগ্রাম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি মৌলিক (SI মূল) রাশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"ভর"},{"key":"b","text":"বল"},{"key":"c","text":"আয়তন"},{"key":"d","text":"আধান"}]$j$::jsonb, 'engine:HP1.1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 2) and not exists (select 1 from questions x where x.body = $j$কোনটি মৌলিক (SI মূল) রাশি?$j$ and x.source_note = 'engine:HP1.1.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: একক কিলোগ্রাম।

অন্যগুলো কেন নয়:
- **খ:** False: kg·m/s²।
- **গ:** False: m³।
- **ঘ:** False: A·s।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি লব্ধ রাশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"তড়িৎ প্রবাহ"},{"key":"b","text":"তাপমাত্রা"},{"key":"c","text":"বেগ"},{"key":"d","text":"ভর"}]$j$::jsonb, 'engine:HP1.1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 2) and not exists (select 1 from questions x where x.body = $j$কোনটি লব্ধ রাশি?$j$ and x.source_note = 'engine:HP1.1.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: m/s।

অন্যগুলো কেন নয়:
- **ক:** True: একক অ্যাম্পিয়ার।
- **খ:** True: একক কেলভিন।
- **ঘ:** True: একক কিলোগ্রাম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি মৌলিক (SI মূল) রাশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"বেগ"},{"key":"b","text":"বল"},{"key":"c","text":"তড়িৎ প্রবাহ"},{"key":"d","text":"শক্তি"}]$j$::jsonb, 'engine:HP1.1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 2) and not exists (select 1 from questions x where x.body = $j$কোনটি মৌলিক (SI মূল) রাশি?$j$ and x.source_note = 'engine:HP1.1.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: একক অ্যাম্পিয়ার।

অন্যগুলো কেন নয়:
- **ক:** False: m/s।
- **খ:** False: kg·m/s²।
- **ঘ:** False: kg·m²/s²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি মৌলিক (SI মূল) রাশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"বেগ"},{"key":"b","text":"আধান"},{"key":"c","text":"বল"},{"key":"d","text":"দীপন তীব্রতা"}]$j$::jsonb, 'engine:HP1.1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 2) and not exists (select 1 from questions x where x.body = $j$কোনটি মৌলিক (SI মূল) রাশি?$j$ and x.source_note = 'engine:HP1.1.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: একক ক্যান্ডেলা।

অন্যগুলো কেন নয়:
- **ক:** False: m/s।
- **খ:** False: A·s।
- **গ:** False: kg·m/s²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি মৌলিক (SI মূল) রাশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"তাপমাত্রা"},{"key":"b","text":"বল"},{"key":"c","text":"শক্তি"},{"key":"d","text":"আয়তন"}]$j$::jsonb, 'engine:HP1.1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 2) and not exists (select 1 from questions x where x.body = $j$কোনটি মৌলিক (SI মূল) রাশি?$j$ and x.source_note = 'engine:HP1.1.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: একক কেলভিন।

অন্যগুলো কেন নয়:
- **খ:** False: kg·m/s²।
- **গ:** False: kg·m²/s²।
- **ঘ:** False: m³।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি লব্ধ রাশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"তাপমাত্রা"},{"key":"b","text":"দীপন তীব্রতা"},{"key":"c","text":"বেগ"},{"key":"d","text":"ভর"}]$j$::jsonb, 'engine:HP1.1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 2) and not exists (select 1 from questions x where x.body = $j$কোনটি লব্ধ রাশি?$j$ and x.source_note = 'engine:HP1.1.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: m/s।

অন্যগুলো কেন নয়:
- **ক:** True: একক কেলভিন।
- **খ:** True: একক ক্যান্ডেলা।
- **ঘ:** True: একক কিলোগ্রাম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি মৌলিক (SI মূল) রাশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"তড়িৎ প্রবাহ"},{"key":"b","text":"বল"},{"key":"c","text":"বেগ"},{"key":"d","text":"আধান"}]$j$::jsonb, 'engine:HP1.1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 2) and not exists (select 1 from questions x where x.body = $j$কোনটি মৌলিক (SI মূল) রাশি?$j$ and x.source_note = 'engine:HP1.1.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: একক অ্যাম্পিয়ার।

অন্যগুলো কেন নয়:
- **খ:** False: kg·m/s²।
- **গ:** False: m/s।
- **ঘ:** False: A·s।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি মৌলিক (SI মূল) রাশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"আয়তন"},{"key":"b","text":"শক্তি"},{"key":"c","text":"আধান"},{"key":"d","text":"পদার্থের পরিমাণ"}]$j$::jsonb, 'engine:HP1.1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 2) and not exists (select 1 from questions x where x.body = $j$কোনটি মৌলিক (SI মূল) রাশি?$j$ and x.source_note = 'engine:HP1.1.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: একক মোল।

অন্যগুলো কেন নয়:
- **ক:** False: m³।
- **খ:** False: kg·m²/s²।
- **গ:** False: A·s।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি লব্ধ রাশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"দীপন তীব্রতা"},{"key":"b","text":"তড়িৎ প্রবাহ"},{"key":"c","text":"আধান"},{"key":"d","text":"ভর"}]$j$::jsonb, 'engine:HP1.1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 2) and not exists (select 1 from questions x where x.body = $j$কোনটি লব্ধ রাশি?$j$ and x.source_note = 'engine:HP1.1.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: A·s।

অন্যগুলো কেন নয়:
- **ক:** True: একক ক্যান্ডেলা।
- **খ:** True: একক অ্যাম্পিয়ার।
- **ঘ:** True: একক কিলোগ্রাম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি মৌলিক (SI মূল) রাশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"শক্তি"},{"key":"b","text":"পদার্থের পরিমাণ"},{"key":"c","text":"আধান"},{"key":"d","text":"বেগ"}]$j$::jsonb, 'engine:HP1.1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 2) and not exists (select 1 from questions x where x.body = $j$কোনটি মৌলিক (SI মূল) রাশি?$j$ and x.source_note = 'engine:HP1.1.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: একক মোল।

অন্যগুলো কেন নয়:
- **ক:** False: kg·m²/s²।
- **গ:** False: A·s।
- **ঘ:** False: m/s।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি লব্ধ রাশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"তাপমাত্রা"},{"key":"b","text":"ভর"},{"key":"c","text":"আয়তন"},{"key":"d","text":"দীপন তীব্রতা"}]$j$::jsonb, 'engine:HP1.1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 2) and not exists (select 1 from questions x where x.body = $j$কোনটি লব্ধ রাশি?$j$ and x.source_note = 'engine:HP1.1.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: m³।

অন্যগুলো কেন নয়:
- **ক:** True: একক কেলভিন।
- **খ:** True: একক কিলোগ্রাম।
- **ঘ:** True: একক ক্যান্ডেলা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি লব্ধ রাশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"তড়িৎ প্রবাহ"},{"key":"b","text":"ভর"},{"key":"c","text":"পদার্থের পরিমাণ"},{"key":"d","text":"শক্তি"}]$j$::jsonb, 'engine:HP1.1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 2) and not exists (select 1 from questions x where x.body = $j$কোনটি লব্ধ রাশি?$j$ and x.source_note = 'engine:HP1.1.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: kg·m²/s²।

অন্যগুলো কেন নয়:
- **ক:** True: একক অ্যাম্পিয়ার।
- **খ:** True: একক কিলোগ্রাম।
- **গ:** True: একক মোল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি লব্ধ রাশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"তড়িৎ প্রবাহ"},{"key":"b","text":"আয়তন"},{"key":"c","text":"দীপন তীব্রতা"},{"key":"d","text":"ভর"}]$j$::jsonb, 'engine:HP1.1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 2) and not exists (select 1 from questions x where x.body = $j$কোনটি লব্ধ রাশি?$j$ and x.source_note = 'engine:HP1.1.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: m³।

অন্যগুলো কেন নয়:
- **ক:** True: একক অ্যাম্পিয়ার।
- **গ:** True: একক ক্যান্ডেলা।
- **ঘ:** True: একক কিলোগ্রাম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি লব্ধ রাশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"দীপন তীব্রতা"},{"key":"b","text":"বেগ"},{"key":"c","text":"ভর"},{"key":"d","text":"পদার্থের পরিমাণ"}]$j$::jsonb, 'engine:HP1.1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 1, 2) and not exists (select 1 from questions x where x.body = $j$কোনটি লব্ধ রাশি?$j$ and x.source_note = 'engine:HP1.1.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: m/s।

অন্যগুলো কেন নয়:
- **ক:** True: একক ক্যান্ডেলা।
- **গ:** True: একক কিলোগ্রাম।
- **ঘ:** True: একক মোল।$j$ from q;
