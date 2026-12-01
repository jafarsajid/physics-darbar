-- HSC Higher Math 2nd paper ch5 (binomial expansion) + ch6 (conics): engine items, snapshots, board CQs
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.5.2.t001', pg_temp.tid('hmath2', 5, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.5.2.t001","topic":2,"level":2,"vars":{"n":{"set":[5,6,7,8]},"r":{"set":[2,3]},"a":{"set":[2,3]}},"variants":[{"stems":["$(1 + {a}x)^n$ এর বিস্তৃতিতে $x^r$ এর সহগ কত, যখন n = {n} ও r = {r}?"],"answer":"fact(n)/(fact(r)*fact(n-r))*a^r","format":"int","positive":true,"distractors":[{"expr":"fact(n)/(fact(r)*fact(n-r))","why":"a এর ঘাতও গুণ হবে।"},{"expr":"fact(n)/(fact(r)*fact(n-r))*a","why":"a এর ঘাত r।"},{"expr":"fact(n)/(fact(r+1)*fact(n-r-1))*a^r","why":"T(r+1) এ nCr।"}],"solution":["T(r+1) = nCr (ax)ʳ।","সহগ = {n}C{r} × {a} এর ঘাত {r} = {=fact(n)/(fact(r)*fact(n-r))} × {=a^r} = {=fact(n)/(fact(r)*fact(n-r))*a^r}।"]}],"concept":["সাধারণ পদ: T(r+1) = nCr aⁿ⁻ʳ bʳ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 + 2x)^n$ এর বিস্তৃতিতে $x^r$ এর সহগ কত, যখন n = 8 ও r = 3?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"448"},{"key":"b","text":"560"},{"key":"c","text":"56"},{"key":"d","text":"112"}]$j$::jsonb, 'engine:HM2.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 2) and not exists (select 1 from questions x where x.body = $j$$(1 + 2x)^n$ এর বিস্তৃতিতে $x^r$ এর সহগ কত, যখন n = 8 ও r = 3?$j$ and x.source_note = 'engine:HM2.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T(r+1) = nCr (ax)ʳ।
সহগ = 8C3 × 2 এর ঘাত 3 = 56 × 8 = 448।

অন্যগুলো কেন নয়:
- **খ:** T(r+1) এ nCr।
- **গ:** a এর ঘাতও গুণ হবে।
- **ঘ:** a এর ঘাত r।

> সাধারণ পদ: T(r+1) = nCr aⁿ⁻ʳ bʳ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 + 3x)^n$ এর বিস্তৃতিতে $x^r$ এর সহগ কত, যখন n = 5 ও r = 2?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"180"},{"key":"b","text":"10"},{"key":"c","text":"30"},{"key":"d","text":"90"}]$j$::jsonb, 'engine:HM2.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 2) and not exists (select 1 from questions x where x.body = $j$$(1 + 3x)^n$ এর বিস্তৃতিতে $x^r$ এর সহগ কত, যখন n = 5 ও r = 2?$j$ and x.source_note = 'engine:HM2.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T(r+1) = nCr (ax)ʳ।
সহগ = 5C2 × 3 এর ঘাত 2 = 10 × 9 = 90।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** a এর ঘাতও গুণ হবে।
- **গ:** a এর ঘাত r।

> সাধারণ পদ: T(r+1) = nCr aⁿ⁻ʳ bʳ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 + 2x)^n$ এর বিস্তৃতিতে $x^r$ এর সহগ কত, যখন n = 5 ও r = 3?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"20"},{"key":"c","text":"40"},{"key":"d","text":"80"}]$j$::jsonb, 'engine:HM2.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 2) and not exists (select 1 from questions x where x.body = $j$$(1 + 2x)^n$ এর বিস্তৃতিতে $x^r$ এর সহগ কত, যখন n = 5 ও r = 3?$j$ and x.source_note = 'engine:HM2.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T(r+1) = nCr (ax)ʳ।
সহগ = 5C3 × 2 এর ঘাত 3 = 10 × 8 = 80।

অন্যগুলো কেন নয়:
- **ক:** a এর ঘাতও গুণ হবে।
- **খ:** a এর ঘাত r।
- **গ:** T(r+1) এ nCr।

> সাধারণ পদ: T(r+1) = nCr aⁿ⁻ʳ bʳ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 + 3x)^n$ এর বিস্তৃতিতে $x^r$ এর সহগ কত, যখন n = 5 ও r = 3?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"30"},{"key":"b","text":"135"},{"key":"c","text":"10"},{"key":"d","text":"270"}]$j$::jsonb, 'engine:HM2.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 2) and not exists (select 1 from questions x where x.body = $j$$(1 + 3x)^n$ এর বিস্তৃতিতে $x^r$ এর সহগ কত, যখন n = 5 ও r = 3?$j$ and x.source_note = 'engine:HM2.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T(r+1) = nCr (ax)ʳ।
সহগ = 5C3 × 3 এর ঘাত 3 = 10 × 27 = 270।

অন্যগুলো কেন নয়:
- **ক:** a এর ঘাত r।
- **খ:** T(r+1) এ nCr।
- **গ:** a এর ঘাতও গুণ হবে।

> সাধারণ পদ: T(r+1) = nCr aⁿ⁻ʳ bʳ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 + 3x)^n$ এর বিস্তৃতিতে $x^r$ এর সহগ কত, যখন n = 6 ও r = 3?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"540"},{"key":"b","text":"60"},{"key":"c","text":"20"},{"key":"d","text":"405"}]$j$::jsonb, 'engine:HM2.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 2) and not exists (select 1 from questions x where x.body = $j$$(1 + 3x)^n$ এর বিস্তৃতিতে $x^r$ এর সহগ কত, যখন n = 6 ও r = 3?$j$ and x.source_note = 'engine:HM2.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T(r+1) = nCr (ax)ʳ।
সহগ = 6C3 × 3 এর ঘাত 3 = 20 × 27 = 540।

অন্যগুলো কেন নয়:
- **খ:** a এর ঘাত r।
- **গ:** a এর ঘাতও গুণ হবে।
- **ঘ:** T(r+1) এ nCr।

> সাধারণ পদ: T(r+1) = nCr aⁿ⁻ʳ bʳ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 + 2x)^n$ এর বিস্তৃতিতে $x^r$ এর সহগ কত, যখন n = 7 ও r = 2?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"140"},{"key":"b","text":"21"},{"key":"c","text":"84"},{"key":"d","text":"42"}]$j$::jsonb, 'engine:HM2.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 2) and not exists (select 1 from questions x where x.body = $j$$(1 + 2x)^n$ এর বিস্তৃতিতে $x^r$ এর সহগ কত, যখন n = 7 ও r = 2?$j$ and x.source_note = 'engine:HM2.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T(r+1) = nCr (ax)ʳ।
সহগ = 7C2 × 2 এর ঘাত 2 = 21 × 4 = 84।

অন্যগুলো কেন নয়:
- **ক:** T(r+1) এ nCr।
- **খ:** a এর ঘাতও গুণ হবে।
- **ঘ:** a এর ঘাত r।

> সাধারণ পদ: T(r+1) = nCr aⁿ⁻ʳ bʳ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 + 3x)^n$ এর বিস্তৃতিতে $x^r$ এর সহগ কত, যখন n = 5 ও r = 3?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"135"},{"key":"b","text":"10"},{"key":"c","text":"270"},{"key":"d","text":"30"}]$j$::jsonb, 'engine:HM2.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 2) and not exists (select 1 from questions x where x.body = $j$$(1 + 3x)^n$ এর বিস্তৃতিতে $x^r$ এর সহগ কত, যখন n = 5 ও r = 3?$j$ and x.source_note = 'engine:HM2.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T(r+1) = nCr (ax)ʳ।
সহগ = 5C3 × 3 এর ঘাত 3 = 10 × 27 = 270।

অন্যগুলো কেন নয়:
- **ক:** T(r+1) এ nCr।
- **খ:** a এর ঘাতও গুণ হবে।
- **ঘ:** a এর ঘাত r।

> সাধারণ পদ: T(r+1) = nCr aⁿ⁻ʳ bʳ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 + 3x)^n$ এর বিস্তৃতিতে $x^r$ এর সহগ কত, যখন n = 5 ও r = 3?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"135"},{"key":"c","text":"30"},{"key":"d","text":"270"}]$j$::jsonb, 'engine:HM2.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 2) and not exists (select 1 from questions x where x.body = $j$$(1 + 3x)^n$ এর বিস্তৃতিতে $x^r$ এর সহগ কত, যখন n = 5 ও r = 3?$j$ and x.source_note = 'engine:HM2.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T(r+1) = nCr (ax)ʳ।
সহগ = 5C3 × 3 এর ঘাত 3 = 10 × 27 = 270।

অন্যগুলো কেন নয়:
- **ক:** a এর ঘাতও গুণ হবে।
- **খ:** T(r+1) এ nCr।
- **গ:** a এর ঘাত r।

> সাধারণ পদ: T(r+1) = nCr aⁿ⁻ʳ bʳ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 + 3x)^n$ এর বিস্তৃতিতে $x^r$ এর সহগ কত, যখন n = 7 ও r = 2?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"63"},{"key":"b","text":"21"},{"key":"c","text":"315"},{"key":"d","text":"189"}]$j$::jsonb, 'engine:HM2.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 2) and not exists (select 1 from questions x where x.body = $j$$(1 + 3x)^n$ এর বিস্তৃতিতে $x^r$ এর সহগ কত, যখন n = 7 ও r = 2?$j$ and x.source_note = 'engine:HM2.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T(r+1) = nCr (ax)ʳ।
সহগ = 7C2 × 3 এর ঘাত 2 = 21 × 9 = 189।

অন্যগুলো কেন নয়:
- **ক:** a এর ঘাত r।
- **খ:** a এর ঘাতও গুণ হবে।
- **গ:** T(r+1) এ nCr।

> সাধারণ পদ: T(r+1) = nCr aⁿ⁻ʳ bʳ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 + 3x)^n$ এর বিস্তৃতিতে $x^r$ এর সহগ কত, যখন n = 8 ও r = 3?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"168"},{"key":"b","text":"1512"},{"key":"c","text":"56"},{"key":"d","text":"1890"}]$j$::jsonb, 'engine:HM2.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 2) and not exists (select 1 from questions x where x.body = $j$$(1 + 3x)^n$ এর বিস্তৃতিতে $x^r$ এর সহগ কত, যখন n = 8 ও r = 3?$j$ and x.source_note = 'engine:HM2.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T(r+1) = nCr (ax)ʳ।
সহগ = 8C3 × 3 এর ঘাত 3 = 56 × 27 = 1512।

অন্যগুলো কেন নয়:
- **ক:** a এর ঘাত r।
- **গ:** a এর ঘাতও গুণ হবে।
- **ঘ:** T(r+1) এ nCr।

> সাধারণ পদ: T(r+1) = nCr aⁿ⁻ʳ bʳ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.5.2.t002', pg_temp.tid('hmath2', 5, 2), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HM2.5.2.t002","topic":2,"level":1,"vars":{"n":{"set":[6,8,10,12]}},"variants":[{"stems":["$(a + b)^n$ এর বিস্তৃতিতে মোট পদসংখ্যা কত এবং মধ্যপদ কততম, যখন n = {n}? (মধ্যপদের ক্রম লেখো)"],"answer":"n/2 + 1","format":"int","positive":true,"distractors":[{"expr":"n/2","why":"পদসংখ্যা n + 1, মধ্যপদ (n/2 + 1)তম।"},{"expr":"n+1","why":"এটা পদসংখ্যা।"},{"expr":"(n+1)/2","why":"n জোড় হলে একটি মধ্যপদ।"}],"solution":["পদসংখ্যা = {=n+1}।","মধ্যপদ = ({n}/2 + 1) = {=n/2+1}তম।"]}],"concept":["n বিজোড় হলে দুটি মধ্যপদ: (n+1)/2 ও (n+3)/2 তম।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(a + b)^n$ এর বিস্তৃতিতে মোট পদসংখ্যা কত এবং মধ্যপদ কততম, যখন n = 12? (মধ্যপদের ক্রম লেখো)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"7"},{"key":"b","text":"6"},{"key":"c","text":"13"},{"key":"d","text":"14"}]$j$::jsonb, 'engine:HM2.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 2) and not exists (select 1 from questions x where x.body = $j$$(a + b)^n$ এর বিস্তৃতিতে মোট পদসংখ্যা কত এবং মধ্যপদ কততম, যখন n = 12? (মধ্যপদের ক্রম লেখো)$j$ and x.source_note = 'engine:HM2.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$পদসংখ্যা = 13।
মধ্যপদ = (12/2 + 1) = 7তম।

অন্যগুলো কেন নয়:
- **খ:** পদসংখ্যা n + 1, মধ্যপদ (n/2 + 1)তম।
- **গ:** এটা পদসংখ্যা।
- **ঘ:** A common slip value — recheck each step.

> n বিজোড় হলে দুটি মধ্যপদ: (n+1)/2 ও (n+3)/2 তম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(a + b)^n$ এর বিস্তৃতিতে মোট পদসংখ্যা কত এবং মধ্যপদ কততম, যখন n = 6? (মধ্যপদের ক্রম লেখো)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"7"},{"key":"b","text":"4"},{"key":"c","text":"8"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM2.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 2) and not exists (select 1 from questions x where x.body = $j$$(a + b)^n$ এর বিস্তৃতিতে মোট পদসংখ্যা কত এবং মধ্যপদ কততম, যখন n = 6? (মধ্যপদের ক্রম লেখো)$j$ and x.source_note = 'engine:HM2.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$পদসংখ্যা = 7।
মধ্যপদ = (6/2 + 1) = 4তম।

অন্যগুলো কেন নয়:
- **ক:** এটা পদসংখ্যা।
- **গ:** A common slip value — recheck each step.
- **ঘ:** পদসংখ্যা n + 1, মধ্যপদ (n/2 + 1)তম।

> n বিজোড় হলে দুটি মধ্যপদ: (n+1)/2 ও (n+3)/2 তম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(a + b)^n$ এর বিস্তৃতিতে মোট পদসংখ্যা কত এবং মধ্যপদ কততম, যখন n = 6? (মধ্যপদের ক্রম লেখো)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"4"},{"key":"b","text":"3"},{"key":"c","text":"8"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:HM2.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 2) and not exists (select 1 from questions x where x.body = $j$$(a + b)^n$ এর বিস্তৃতিতে মোট পদসংখ্যা কত এবং মধ্যপদ কততম, যখন n = 6? (মধ্যপদের ক্রম লেখো)$j$ and x.source_note = 'engine:HM2.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$পদসংখ্যা = 7।
মধ্যপদ = (6/2 + 1) = 4তম।

অন্যগুলো কেন নয়:
- **খ:** পদসংখ্যা n + 1, মধ্যপদ (n/2 + 1)তম।
- **গ:** A common slip value — recheck each step.
- **ঘ:** এটা পদসংখ্যা।

> n বিজোড় হলে দুটি মধ্যপদ: (n+1)/2 ও (n+3)/2 তম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(a + b)^n$ এর বিস্তৃতিতে মোট পদসংখ্যা কত এবং মধ্যপদ কততম, যখন n = 12? (মধ্যপদের ক্রম লেখো)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"6"},{"key":"b","text":"7"},{"key":"c","text":"14"},{"key":"d","text":"13"}]$j$::jsonb, 'engine:HM2.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 2) and not exists (select 1 from questions x where x.body = $j$$(a + b)^n$ এর বিস্তৃতিতে মোট পদসংখ্যা কত এবং মধ্যপদ কততম, যখন n = 12? (মধ্যপদের ক্রম লেখো)$j$ and x.source_note = 'engine:HM2.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$পদসংখ্যা = 13।
মধ্যপদ = (12/2 + 1) = 7তম।

অন্যগুলো কেন নয়:
- **ক:** পদসংখ্যা n + 1, মধ্যপদ (n/2 + 1)তম।
- **গ:** A common slip value — recheck each step.
- **ঘ:** এটা পদসংখ্যা।

> n বিজোড় হলে দুটি মধ্যপদ: (n+1)/2 ও (n+3)/2 তম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(a + b)^n$ এর বিস্তৃতিতে মোট পদসংখ্যা কত এবং মধ্যপদ কততম, যখন n = 6? (মধ্যপদের ক্রম লেখো)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"4"},{"key":"b","text":"8"},{"key":"c","text":"7"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM2.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 2) and not exists (select 1 from questions x where x.body = $j$$(a + b)^n$ এর বিস্তৃতিতে মোট পদসংখ্যা কত এবং মধ্যপদ কততম, যখন n = 6? (মধ্যপদের ক্রম লেখো)$j$ and x.source_note = 'engine:HM2.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$পদসংখ্যা = 7।
মধ্যপদ = (6/2 + 1) = 4তম।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** এটা পদসংখ্যা।
- **ঘ:** পদসংখ্যা n + 1, মধ্যপদ (n/2 + 1)তম।

> n বিজোড় হলে দুটি মধ্যপদ: (n+1)/2 ও (n+3)/2 তম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(a + b)^n$ এর বিস্তৃতিতে মোট পদসংখ্যা কত এবং মধ্যপদ কততম, যখন n = 6? (মধ্যপদের ক্রম লেখো)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"4"},{"key":"b","text":"8"},{"key":"c","text":"3"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:HM2.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 2) and not exists (select 1 from questions x where x.body = $j$$(a + b)^n$ এর বিস্তৃতিতে মোট পদসংখ্যা কত এবং মধ্যপদ কততম, যখন n = 6? (মধ্যপদের ক্রম লেখো)$j$ and x.source_note = 'engine:HM2.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$পদসংখ্যা = 7।
মধ্যপদ = (6/2 + 1) = 4তম।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** পদসংখ্যা n + 1, মধ্যপদ (n/2 + 1)তম।
- **ঘ:** এটা পদসংখ্যা।

> n বিজোড় হলে দুটি মধ্যপদ: (n+1)/2 ও (n+3)/2 তম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(a + b)^n$ এর বিস্তৃতিতে মোট পদসংখ্যা কত এবং মধ্যপদ কততম, যখন n = 10? (মধ্যপদের ক্রম লেখো)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"12"},{"key":"b","text":"11"},{"key":"c","text":"5"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM2.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 2) and not exists (select 1 from questions x where x.body = $j$$(a + b)^n$ এর বিস্তৃতিতে মোট পদসংখ্যা কত এবং মধ্যপদ কততম, যখন n = 10? (মধ্যপদের ক্রম লেখো)$j$ and x.source_note = 'engine:HM2.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$পদসংখ্যা = 11।
মধ্যপদ = (10/2 + 1) = 6তম।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** এটা পদসংখ্যা।
- **গ:** পদসংখ্যা n + 1, মধ্যপদ (n/2 + 1)তম।

> n বিজোড় হলে দুটি মধ্যপদ: (n+1)/2 ও (n+3)/2 তম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(a + b)^n$ এর বিস্তৃতিতে মোট পদসংখ্যা কত এবং মধ্যপদ কততম, যখন n = 8? (মধ্যপদের ক্রম লেখো)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"10"},{"key":"b","text":"4"},{"key":"c","text":"9"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM2.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 2) and not exists (select 1 from questions x where x.body = $j$$(a + b)^n$ এর বিস্তৃতিতে মোট পদসংখ্যা কত এবং মধ্যপদ কততম, যখন n = 8? (মধ্যপদের ক্রম লেখো)$j$ and x.source_note = 'engine:HM2.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$পদসংখ্যা = 9।
মধ্যপদ = (8/2 + 1) = 5তম।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** পদসংখ্যা n + 1, মধ্যপদ (n/2 + 1)তম।
- **গ:** এটা পদসংখ্যা।

> n বিজোড় হলে দুটি মধ্যপদ: (n+1)/2 ও (n+3)/2 তম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(a + b)^n$ এর বিস্তৃতিতে মোট পদসংখ্যা কত এবং মধ্যপদ কততম, যখন n = 12? (মধ্যপদের ক্রম লেখো)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"13"},{"key":"b","text":"6"},{"key":"c","text":"14"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:HM2.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 2) and not exists (select 1 from questions x where x.body = $j$$(a + b)^n$ এর বিস্তৃতিতে মোট পদসংখ্যা কত এবং মধ্যপদ কততম, যখন n = 12? (মধ্যপদের ক্রম লেখো)$j$ and x.source_note = 'engine:HM2.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$পদসংখ্যা = 13।
মধ্যপদ = (12/2 + 1) = 7তম।

অন্যগুলো কেন নয়:
- **ক:** এটা পদসংখ্যা।
- **খ:** পদসংখ্যা n + 1, মধ্যপদ (n/2 + 1)তম।
- **গ:** A common slip value — recheck each step.

> n বিজোড় হলে দুটি মধ্যপদ: (n+1)/2 ও (n+3)/2 তম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(a + b)^n$ এর বিস্তৃতিতে মোট পদসংখ্যা কত এবং মধ্যপদ কততম, যখন n = 12? (মধ্যপদের ক্রম লেখো)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"14"},{"key":"b","text":"7"},{"key":"c","text":"6"},{"key":"d","text":"13"}]$j$::jsonb, 'engine:HM2.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 2) and not exists (select 1 from questions x where x.body = $j$$(a + b)^n$ এর বিস্তৃতিতে মোট পদসংখ্যা কত এবং মধ্যপদ কততম, যখন n = 12? (মধ্যপদের ক্রম লেখো)$j$ and x.source_note = 'engine:HM2.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$পদসংখ্যা = 13।
মধ্যপদ = (12/2 + 1) = 7তম।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** পদসংখ্যা n + 1, মধ্যপদ (n/2 + 1)তম।
- **ঘ:** এটা পদসংখ্যা।

> n বিজোড় হলে দুটি মধ্যপদ: (n+1)/2 ও (n+3)/2 তম।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.5.3.t001', pg_temp.tid('hmath2', 5, 3), 'template', 3, 'board', 'bn', $j${"kind":"template","id":"HM2.5.3.t001","topic":3,"level":3,"vars":{"z":{"set":[1]}},"contexts":[{"e":"\\left(x^2 + \\frac{1}{x}\\right)^6","v":"15","w1":"20","w2":"6","w3":"1"},{"e":"\\left(x + \\frac{1}{x}\\right)^8","v":"70","w1":"56","w2":"28","w3":"1"},{"e":"\\left(2x - \\frac{1}{x}\\right)^6","v":"-160","w1":"160","w2":"-20","w3":"240"},{"e":"\\left(x^2 - \\frac{2}{x}\\right)^6","v":"240","w1":"-240","w2":"15","w3":"60"},{"e":"\\left(x - \\frac{1}{x^2}\\right)^9","v":"-84","w1":"84","w2":"126","w3":"-126"}],"variants":[{"stems":["${e}$ এর বিস্তৃতিতে x-বর্জিত পদের মান কত?"],"answer_text":"{v}","distractors":[{"text":"{w1}","why":"সাধারণ পদে x এর ঘাত শূন্য বসিয়ে r বের করো।"},{"text":"{w2}","why":"সহগের চিহ্ন ও ঘাত দেখো।"},{"text":"{w3}","why":"nCr ভালো করে হিসাব করো।"}],"solution":["T(r+1) এ x এর ঘাত = 0 থেকে r নির্ণয়।","x-বর্জিত পদ = {v}।"]}],"concept":["x-বর্জিত পদ: সাধারণ পদে x এর মোট ঘাত শূন্য।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\left(x^2 - \frac{2}{x}\right)^6$ এর বিস্তৃতিতে x-বর্জিত পদের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"60"},{"key":"b","text":"15"},{"key":"c","text":"240"},{"key":"d","text":"-240"}]$j$::jsonb, 'engine:HM2.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 3) and not exists (select 1 from questions x where x.body = $j$$\left(x^2 - \frac{2}{x}\right)^6$ এর বিস্তৃতিতে x-বর্জিত পদের মান কত?$j$ and x.source_note = 'engine:HM2.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T(r+1) এ x এর ঘাত = 0 থেকে r নির্ণয়।
x-বর্জিত পদ = 240।

অন্যগুলো কেন নয়:
- **ক:** nCr ভালো করে হিসাব করো।
- **খ:** সহগের চিহ্ন ও ঘাত দেখো।
- **ঘ:** সাধারণ পদে x এর ঘাত শূন্য বসিয়ে r বের করো।

> x-বর্জিত পদ: সাধারণ পদে x এর মোট ঘাত শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\left(x + \frac{1}{x}\right)^8$ এর বিস্তৃতিতে x-বর্জিত পদের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"70"},{"key":"b","text":"56"},{"key":"c","text":"28"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM2.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 3) and not exists (select 1 from questions x where x.body = $j$$\left(x + \frac{1}{x}\right)^8$ এর বিস্তৃতিতে x-বর্জিত পদের মান কত?$j$ and x.source_note = 'engine:HM2.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T(r+1) এ x এর ঘাত = 0 থেকে r নির্ণয়।
x-বর্জিত পদ = 70।

অন্যগুলো কেন নয়:
- **খ:** সাধারণ পদে x এর ঘাত শূন্য বসিয়ে r বের করো।
- **গ:** সহগের চিহ্ন ও ঘাত দেখো।
- **ঘ:** nCr ভালো করে হিসাব করো।

> x-বর্জিত পদ: সাধারণ পদে x এর মোট ঘাত শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\left(x - \frac{1}{x^2}\right)^9$ এর বিস্তৃতিতে x-বর্জিত পদের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"-126"},{"key":"b","text":"84"},{"key":"c","text":"-84"},{"key":"d","text":"126"}]$j$::jsonb, 'engine:HM2.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 3) and not exists (select 1 from questions x where x.body = $j$$\left(x - \frac{1}{x^2}\right)^9$ এর বিস্তৃতিতে x-বর্জিত পদের মান কত?$j$ and x.source_note = 'engine:HM2.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T(r+1) এ x এর ঘাত = 0 থেকে r নির্ণয়।
x-বর্জিত পদ = -84।

অন্যগুলো কেন নয়:
- **ক:** nCr ভালো করে হিসাব করো।
- **খ:** সাধারণ পদে x এর ঘাত শূন্য বসিয়ে r বের করো।
- **ঘ:** সহগের চিহ্ন ও ঘাত দেখো।

> x-বর্জিত পদ: সাধারণ পদে x এর মোট ঘাত শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\left(x^2 + \frac{1}{x}\right)^6$ এর বিস্তৃতিতে x-বর্জিত পদের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"1"},{"key":"b","text":"6"},{"key":"c","text":"15"},{"key":"d","text":"20"}]$j$::jsonb, 'engine:HM2.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 3) and not exists (select 1 from questions x where x.body = $j$$\left(x^2 + \frac{1}{x}\right)^6$ এর বিস্তৃতিতে x-বর্জিত পদের মান কত?$j$ and x.source_note = 'engine:HM2.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T(r+1) এ x এর ঘাত = 0 থেকে r নির্ণয়।
x-বর্জিত পদ = 15।

অন্যগুলো কেন নয়:
- **ক:** nCr ভালো করে হিসাব করো।
- **খ:** সহগের চিহ্ন ও ঘাত দেখো।
- **ঘ:** সাধারণ পদে x এর ঘাত শূন্য বসিয়ে r বের করো।

> x-বর্জিত পদ: সাধারণ পদে x এর মোট ঘাত শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\left(x - \frac{1}{x^2}\right)^9$ এর বিস্তৃতিতে x-বর্জিত পদের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"-84"},{"key":"b","text":"-126"},{"key":"c","text":"84"},{"key":"d","text":"126"}]$j$::jsonb, 'engine:HM2.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 3) and not exists (select 1 from questions x where x.body = $j$$\left(x - \frac{1}{x^2}\right)^9$ এর বিস্তৃতিতে x-বর্জিত পদের মান কত?$j$ and x.source_note = 'engine:HM2.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T(r+1) এ x এর ঘাত = 0 থেকে r নির্ণয়।
x-বর্জিত পদ = -84।

অন্যগুলো কেন নয়:
- **খ:** nCr ভালো করে হিসাব করো।
- **গ:** সাধারণ পদে x এর ঘাত শূন্য বসিয়ে r বের করো।
- **ঘ:** সহগের চিহ্ন ও ঘাত দেখো।

> x-বর্জিত পদ: সাধারণ পদে x এর মোট ঘাত শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\left(x^2 + \frac{1}{x}\right)^6$ এর বিস্তৃতিতে x-বর্জিত পদের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"1"},{"key":"b","text":"20"},{"key":"c","text":"15"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM2.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 3) and not exists (select 1 from questions x where x.body = $j$$\left(x^2 + \frac{1}{x}\right)^6$ এর বিস্তৃতিতে x-বর্জিত পদের মান কত?$j$ and x.source_note = 'engine:HM2.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T(r+1) এ x এর ঘাত = 0 থেকে r নির্ণয়।
x-বর্জিত পদ = 15।

অন্যগুলো কেন নয়:
- **ক:** nCr ভালো করে হিসাব করো।
- **খ:** সাধারণ পদে x এর ঘাত শূন্য বসিয়ে r বের করো।
- **ঘ:** সহগের চিহ্ন ও ঘাত দেখো।

> x-বর্জিত পদ: সাধারণ পদে x এর মোট ঘাত শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\left(2x - \frac{1}{x}\right)^6$ এর বিস্তৃতিতে x-বর্জিত পদের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"240"},{"key":"b","text":"-20"},{"key":"c","text":"-160"},{"key":"d","text":"160"}]$j$::jsonb, 'engine:HM2.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 3) and not exists (select 1 from questions x where x.body = $j$$\left(2x - \frac{1}{x}\right)^6$ এর বিস্তৃতিতে x-বর্জিত পদের মান কত?$j$ and x.source_note = 'engine:HM2.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T(r+1) এ x এর ঘাত = 0 থেকে r নির্ণয়।
x-বর্জিত পদ = -160।

অন্যগুলো কেন নয়:
- **ক:** nCr ভালো করে হিসাব করো।
- **খ:** সহগের চিহ্ন ও ঘাত দেখো।
- **ঘ:** সাধারণ পদে x এর ঘাত শূন্য বসিয়ে r বের করো।

> x-বর্জিত পদ: সাধারণ পদে x এর মোট ঘাত শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\left(x^2 - \frac{2}{x}\right)^6$ এর বিস্তৃতিতে x-বর্জিত পদের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"-240"},{"key":"b","text":"15"},{"key":"c","text":"60"},{"key":"d","text":"240"}]$j$::jsonb, 'engine:HM2.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 3) and not exists (select 1 from questions x where x.body = $j$$\left(x^2 - \frac{2}{x}\right)^6$ এর বিস্তৃতিতে x-বর্জিত পদের মান কত?$j$ and x.source_note = 'engine:HM2.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T(r+1) এ x এর ঘাত = 0 থেকে r নির্ণয়।
x-বর্জিত পদ = 240।

অন্যগুলো কেন নয়:
- **ক:** সাধারণ পদে x এর ঘাত শূন্য বসিয়ে r বের করো।
- **খ:** সহগের চিহ্ন ও ঘাত দেখো।
- **গ:** nCr ভালো করে হিসাব করো।

> x-বর্জিত পদ: সাধারণ পদে x এর মোট ঘাত শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\left(x^2 - \frac{2}{x}\right)^6$ এর বিস্তৃতিতে x-বর্জিত পদের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"60"},{"key":"b","text":"-240"},{"key":"c","text":"240"},{"key":"d","text":"15"}]$j$::jsonb, 'engine:HM2.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 3) and not exists (select 1 from questions x where x.body = $j$$\left(x^2 - \frac{2}{x}\right)^6$ এর বিস্তৃতিতে x-বর্জিত পদের মান কত?$j$ and x.source_note = 'engine:HM2.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T(r+1) এ x এর ঘাত = 0 থেকে r নির্ণয়।
x-বর্জিত পদ = 240।

অন্যগুলো কেন নয়:
- **ক:** nCr ভালো করে হিসাব করো।
- **খ:** সাধারণ পদে x এর ঘাত শূন্য বসিয়ে r বের করো।
- **ঘ:** সহগের চিহ্ন ও ঘাত দেখো।

> x-বর্জিত পদ: সাধারণ পদে x এর মোট ঘাত শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\left(2x - \frac{1}{x}\right)^6$ এর বিস্তৃতিতে x-বর্জিত পদের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"-160"},{"key":"b","text":"240"},{"key":"c","text":"-20"},{"key":"d","text":"160"}]$j$::jsonb, 'engine:HM2.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 3) and not exists (select 1 from questions x where x.body = $j$$\left(2x - \frac{1}{x}\right)^6$ এর বিস্তৃতিতে x-বর্জিত পদের মান কত?$j$ and x.source_note = 'engine:HM2.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T(r+1) এ x এর ঘাত = 0 থেকে r নির্ণয়।
x-বর্জিত পদ = -160।

অন্যগুলো কেন নয়:
- **খ:** nCr ভালো করে হিসাব করো।
- **গ:** সহগের চিহ্ন ও ঘাত দেখো।
- **ঘ:** সাধারণ পদে x এর ঘাত শূন্য বসিয়ে r বের করো।

> x-বর্জিত পদ: সাধারণ পদে x এর মোট ঘাত শূন্য।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.5.1.t001', pg_temp.tid('hmath2', 5, 1), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HM2.5.1.t001","topic":1,"level":1,"vars":{"n":{"set":[4,5,6,7,8,10]}},"variants":[{"stems":["$(1 + x)^n$ এর বিস্তৃতিতে সবগুলো সহগের যোগফল কত, যখন n = {n}?"],"answer":"2^n","format":"int","positive":true,"distractors":[{"expr":"n+1","why":"পদসংখ্যা নয়; x = 1 বসাও।"},{"expr":"2^(n-1)","why":"এটা জোড় বা বিজোড় স্থানের সহগের যোগফল।"},{"expr":"n*n","why":"x = 1 বসালে 2ⁿ।"}],"solution":["x = 1 বসালে: (1 + 1)ⁿ = 2ⁿ।","= {=2^n}।"]}],"concept":["জোড় স্থানের সহগের যোগফল = বিজোড় স্থানের = 2ⁿ⁻¹।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 + x)^n$ এর বিস্তৃতিতে সবগুলো সহগের যোগফল কত, যখন n = 10?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"1024"},{"key":"b","text":"11"},{"key":"c","text":"512"},{"key":"d","text":"100"}]$j$::jsonb, 'engine:HM2.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$$(1 + x)^n$ এর বিস্তৃতিতে সবগুলো সহগের যোগফল কত, যখন n = 10?$j$ and x.source_note = 'engine:HM2.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$x = 1 বসালে: (1 + 1)ⁿ = 2ⁿ।
= 1024।

অন্যগুলো কেন নয়:
- **খ:** পদসংখ্যা নয়; x = 1 বসাও।
- **গ:** এটা জোড় বা বিজোড় স্থানের সহগের যোগফল।
- **ঘ:** x = 1 বসালে 2ⁿ।

> জোড় স্থানের সহগের যোগফল = বিজোড় স্থানের = 2ⁿ⁻¹।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 + x)^n$ এর বিস্তৃতিতে সবগুলো সহগের যোগফল কত, যখন n = 4?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"16"},{"key":"b","text":"8"},{"key":"c","text":"32"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM2.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$$(1 + x)^n$ এর বিস্তৃতিতে সবগুলো সহগের যোগফল কত, যখন n = 4?$j$ and x.source_note = 'engine:HM2.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$x = 1 বসালে: (1 + 1)ⁿ = 2ⁿ।
= 16।

অন্যগুলো কেন নয়:
- **খ:** এটা জোড় বা বিজোড় স্থানের সহগের যোগফল।
- **গ:** A common slip value — recheck each step.
- **ঘ:** পদসংখ্যা নয়; x = 1 বসাও।

> জোড় স্থানের সহগের যোগফল = বিজোড় স্থানের = 2ⁿ⁻¹।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 + x)^n$ এর বিস্তৃতিতে সবগুলো সহগের যোগফল কত, যখন n = 4?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"5"},{"key":"b","text":"32"},{"key":"c","text":"16"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HM2.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$$(1 + x)^n$ এর বিস্তৃতিতে সবগুলো সহগের যোগফল কত, যখন n = 4?$j$ and x.source_note = 'engine:HM2.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$x = 1 বসালে: (1 + 1)ⁿ = 2ⁿ।
= 16।

অন্যগুলো কেন নয়:
- **ক:** পদসংখ্যা নয়; x = 1 বসাও।
- **খ:** A common slip value — recheck each step.
- **ঘ:** এটা জোড় বা বিজোড় স্থানের সহগের যোগফল।

> জোড় স্থানের সহগের যোগফল = বিজোড় স্থানের = 2ⁿ⁻¹।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 + x)^n$ এর বিস্তৃতিতে সবগুলো সহগের যোগফল কত, যখন n = 7?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"64"},{"key":"b","text":"49"},{"key":"c","text":"128"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HM2.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$$(1 + x)^n$ এর বিস্তৃতিতে সবগুলো সহগের যোগফল কত, যখন n = 7?$j$ and x.source_note = 'engine:HM2.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$x = 1 বসালে: (1 + 1)ⁿ = 2ⁿ।
= 128।

অন্যগুলো কেন নয়:
- **ক:** এটা জোড় বা বিজোড় স্থানের সহগের যোগফল।
- **খ:** x = 1 বসালে 2ⁿ।
- **ঘ:** পদসংখ্যা নয়; x = 1 বসাও।

> জোড় স্থানের সহগের যোগফল = বিজোড় স্থানের = 2ⁿ⁻¹।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 + x)^n$ এর বিস্তৃতিতে সবগুলো সহগের যোগফল কত, যখন n = 8?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"9"},{"key":"b","text":"128"},{"key":"c","text":"64"},{"key":"d","text":"256"}]$j$::jsonb, 'engine:HM2.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$$(1 + x)^n$ এর বিস্তৃতিতে সবগুলো সহগের যোগফল কত, যখন n = 8?$j$ and x.source_note = 'engine:HM2.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$x = 1 বসালে: (1 + 1)ⁿ = 2ⁿ।
= 256।

অন্যগুলো কেন নয়:
- **ক:** পদসংখ্যা নয়; x = 1 বসাও।
- **খ:** এটা জোড় বা বিজোড় স্থানের সহগের যোগফল।
- **গ:** x = 1 বসালে 2ⁿ।

> জোড় স্থানের সহগের যোগফল = বিজোড় স্থানের = 2ⁿ⁻¹।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 + x)^n$ এর বিস্তৃতিতে সবগুলো সহগের যোগফল কত, যখন n = 8?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"256"},{"key":"b","text":"64"},{"key":"c","text":"9"},{"key":"d","text":"128"}]$j$::jsonb, 'engine:HM2.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$$(1 + x)^n$ এর বিস্তৃতিতে সবগুলো সহগের যোগফল কত, যখন n = 8?$j$ and x.source_note = 'engine:HM2.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$x = 1 বসালে: (1 + 1)ⁿ = 2ⁿ।
= 256।

অন্যগুলো কেন নয়:
- **খ:** x = 1 বসালে 2ⁿ।
- **গ:** পদসংখ্যা নয়; x = 1 বসাও।
- **ঘ:** এটা জোড় বা বিজোড় স্থানের সহগের যোগফল।

> জোড় স্থানের সহগের যোগফল = বিজোড় স্থানের = 2ⁿ⁻¹।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 + x)^n$ এর বিস্তৃতিতে সবগুলো সহগের যোগফল কত, যখন n = 6?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"7"},{"key":"b","text":"64"},{"key":"c","text":"36"},{"key":"d","text":"32"}]$j$::jsonb, 'engine:HM2.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$$(1 + x)^n$ এর বিস্তৃতিতে সবগুলো সহগের যোগফল কত, যখন n = 6?$j$ and x.source_note = 'engine:HM2.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$x = 1 বসালে: (1 + 1)ⁿ = 2ⁿ।
= 64।

অন্যগুলো কেন নয়:
- **ক:** পদসংখ্যা নয়; x = 1 বসাও।
- **গ:** x = 1 বসালে 2ⁿ।
- **ঘ:** এটা জোড় বা বিজোড় স্থানের সহগের যোগফল।

> জোড় স্থানের সহগের যোগফল = বিজোড় স্থানের = 2ⁿ⁻¹।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 + x)^n$ এর বিস্তৃতিতে সবগুলো সহগের যোগফল কত, যখন n = 6?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"7"},{"key":"b","text":"64"},{"key":"c","text":"32"},{"key":"d","text":"36"}]$j$::jsonb, 'engine:HM2.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$$(1 + x)^n$ এর বিস্তৃতিতে সবগুলো সহগের যোগফল কত, যখন n = 6?$j$ and x.source_note = 'engine:HM2.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$x = 1 বসালে: (1 + 1)ⁿ = 2ⁿ।
= 64।

অন্যগুলো কেন নয়:
- **ক:** পদসংখ্যা নয়; x = 1 বসাও।
- **গ:** এটা জোড় বা বিজোড় স্থানের সহগের যোগফল।
- **ঘ:** x = 1 বসালে 2ⁿ।

> জোড় স্থানের সহগের যোগফল = বিজোড় স্থানের = 2ⁿ⁻¹।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 + x)^n$ এর বিস্তৃতিতে সবগুলো সহগের যোগফল কত, যখন n = 7?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"128"},{"key":"b","text":"64"},{"key":"c","text":"49"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HM2.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$$(1 + x)^n$ এর বিস্তৃতিতে সবগুলো সহগের যোগফল কত, যখন n = 7?$j$ and x.source_note = 'engine:HM2.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$x = 1 বসালে: (1 + 1)ⁿ = 2ⁿ।
= 128।

অন্যগুলো কেন নয়:
- **খ:** এটা জোড় বা বিজোড় স্থানের সহগের যোগফল।
- **গ:** x = 1 বসালে 2ⁿ।
- **ঘ:** পদসংখ্যা নয়; x = 1 বসাও।

> জোড় স্থানের সহগের যোগফল = বিজোড় স্থানের = 2ⁿ⁻¹।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(1 + x)^n$ এর বিস্তৃতিতে সবগুলো সহগের যোগফল কত, যখন n = 10?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"512"},{"key":"b","text":"1024"},{"key":"c","text":"100"},{"key":"d","text":"11"}]$j$::jsonb, 'engine:HM2.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$$(1 + x)^n$ এর বিস্তৃতিতে সবগুলো সহগের যোগফল কত, যখন n = 10?$j$ and x.source_note = 'engine:HM2.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$x = 1 বসালে: (1 + 1)ⁿ = 2ⁿ।
= 1024।

অন্যগুলো কেন নয়:
- **ক:** এটা জোড় বা বিজোড় স্থানের সহগের যোগফল।
- **গ:** x = 1 বসালে 2ⁿ।
- **ঘ:** পদসংখ্যা নয়; x = 1 বসাও।

> জোড় স্থানের সহগের যোগফল = বিজোড় স্থানের = 2ⁿ⁻¹।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.5.4.t001', pg_temp.tid('hmath2', 5, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.5.4.t001","topic":4,"level":2,"vars":{"k":{"set":[2,3,4]}},"variants":[{"stems":["x এর ক্ষুদ্র মানের জন্য $(1 + x)^{-k}$ এর বিস্তৃতিতে $x^2$ এর সহগ কত, যখন k = {k}?"],"answer":"k*(k+1)/2","format":"int","positive":true,"distractors":[{"expr":"-k*(k+1)/2","why":"(−k)(−k − 1)/2! = k(k + 1)/2, ধনাত্মক।"},{"expr":"k*(k-1)/2","why":"n = −k বসাও: n(n − 1)/2।"},{"expr":"k","why":"এটা x এর সহগের মান (চিহ্ন ছাড়া)।"}],"solution":["n = −{k}: সহগ = n(n − 1)/2! = (−{k})(−{=k+1})/2।","= {=k*(k+1)/2}।"]}],"concept":["যেকোনো সূচকের বিস্তৃতি |x| < 1 এ বৈধ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x এর ক্ষুদ্র মানের জন্য $(1 + x)^{-k}$ এর বিস্তৃতিতে $x^2$ এর সহগ কত, যখন k = 4?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"20"},{"key":"c","text":"10"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM2.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 4) and not exists (select 1 from questions x where x.body = $j$x এর ক্ষুদ্র মানের জন্য $(1 + x)^{-k}$ এর বিস্তৃতিতে $x^2$ এর সহগ কত, যখন k = 4?$j$ and x.source_note = 'engine:HM2.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$n = −4: সহগ = n(n − 1)/2! = (−4)(−5)/2।
= 10।

অন্যগুলো কেন নয়:
- **ক:** এটা x এর সহগের মান (চিহ্ন ছাড়া)।
- **খ:** A common slip value — recheck each step.
- **ঘ:** n = −k বসাও: n(n − 1)/2।

> যেকোনো সূচকের বিস্তৃতি |x| < 1 এ বৈধ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x এর ক্ষুদ্র মানের জন্য $(1 + x)^{-k}$ এর বিস্তৃতিতে $x^2$ এর সহগ কত, যখন k = 3?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7"},{"key":"b","text":"3"},{"key":"c","text":"12"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM2.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 4) and not exists (select 1 from questions x where x.body = $j$x এর ক্ষুদ্র মানের জন্য $(1 + x)^{-k}$ এর বিস্তৃতিতে $x^2$ এর সহগ কত, যখন k = 3?$j$ and x.source_note = 'engine:HM2.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$n = −3: সহগ = n(n − 1)/2! = (−3)(−4)/2।
= 6।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** n = −k বসাও: n(n − 1)/2।
- **গ:** A common slip value — recheck each step.

> যেকোনো সূচকের বিস্তৃতি |x| < 1 এ বৈধ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x এর ক্ষুদ্র মানের জন্য $(1 + x)^{-k}$ এর বিস্তৃতিতে $x^2$ এর সহগ কত, যখন k = 3?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7"},{"key":"b","text":"6"},{"key":"c","text":"3"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:HM2.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 4) and not exists (select 1 from questions x where x.body = $j$x এর ক্ষুদ্র মানের জন্য $(1 + x)^{-k}$ এর বিস্তৃতিতে $x^2$ এর সহগ কত, যখন k = 3?$j$ and x.source_note = 'engine:HM2.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$n = −3: সহগ = n(n − 1)/2! = (−3)(−4)/2।
= 6।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** n = −k বসাও: n(n − 1)/2।
- **ঘ:** A common slip value — recheck each step.

> যেকোনো সূচকের বিস্তৃতি |x| < 1 এ বৈধ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x এর ক্ষুদ্র মানের জন্য $(1 + x)^{-k}$ এর বিস্তৃতিতে $x^2$ এর সহগ কত, যখন k = 3?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12"},{"key":"b","text":"7"},{"key":"c","text":"6"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM2.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 4) and not exists (select 1 from questions x where x.body = $j$x এর ক্ষুদ্র মানের জন্য $(1 + x)^{-k}$ এর বিস্তৃতিতে $x^2$ এর সহগ কত, যখন k = 3?$j$ and x.source_note = 'engine:HM2.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$n = −3: সহগ = n(n − 1)/2! = (−3)(−4)/2।
= 6।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **ঘ:** n = −k বসাও: n(n − 1)/2।

> যেকোনো সূচকের বিস্তৃতি |x| < 1 এ বৈধ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x এর ক্ষুদ্র মানের জন্য $(1 + x)^{-k}$ এর বিস্তৃতিতে $x^2$ এর সহগ কত, যখন k = 2?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"1"},{"key":"c","text":"3"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM2.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 4) and not exists (select 1 from questions x where x.body = $j$x এর ক্ষুদ্র মানের জন্য $(1 + x)^{-k}$ এর বিস্তৃতিতে $x^2$ এর সহগ কত, যখন k = 2?$j$ and x.source_note = 'engine:HM2.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$n = −2: সহগ = n(n − 1)/2! = (−2)(−3)/2।
= 3।

অন্যগুলো কেন নয়:
- **ক:** এটা x এর সহগের মান (চিহ্ন ছাড়া)।
- **খ:** n = −k বসাও: n(n − 1)/2।
- **ঘ:** A common slip value — recheck each step.

> যেকোনো সূচকের বিস্তৃতি |x| < 1 এ বৈধ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x এর ক্ষুদ্র মানের জন্য $(1 + x)^{-k}$ এর বিস্তৃতিতে $x^2$ এর সহগ কত, যখন k = 3?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"12"},{"key":"c","text":"7"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM2.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 4) and not exists (select 1 from questions x where x.body = $j$x এর ক্ষুদ্র মানের জন্য $(1 + x)^{-k}$ এর বিস্তৃতিতে $x^2$ এর সহগ কত, যখন k = 3?$j$ and x.source_note = 'engine:HM2.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$n = −3: সহগ = n(n − 1)/2! = (−3)(−4)/2।
= 6।

অন্যগুলো কেন নয়:
- **ক:** n = −k বসাও: n(n − 1)/2।
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> যেকোনো সূচকের বিস্তৃতি |x| < 1 এ বৈধ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x এর ক্ষুদ্র মানের জন্য $(1 + x)^{-k}$ এর বিস্তৃতিতে $x^2$ এর সহগ কত, যখন k = 3?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7"},{"key":"b","text":"3"},{"key":"c","text":"6"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:HM2.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 4) and not exists (select 1 from questions x where x.body = $j$x এর ক্ষুদ্র মানের জন্য $(1 + x)^{-k}$ এর বিস্তৃতিতে $x^2$ এর সহগ কত, যখন k = 3?$j$ and x.source_note = 'engine:HM2.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$n = −3: সহগ = n(n − 1)/2! = (−3)(−4)/2।
= 6।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** n = −k বসাও: n(n − 1)/2।
- **ঘ:** A common slip value — recheck each step.

> যেকোনো সূচকের বিস্তৃতি |x| < 1 এ বৈধ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x এর ক্ষুদ্র মানের জন্য $(1 + x)^{-k}$ এর বিস্তৃতিতে $x^2$ এর সহগ কত, যখন k = 4?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"20"},{"key":"c","text":"6"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:HM2.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 4) and not exists (select 1 from questions x where x.body = $j$x এর ক্ষুদ্র মানের জন্য $(1 + x)^{-k}$ এর বিস্তৃতিতে $x^2$ এর সহগ কত, যখন k = 4?$j$ and x.source_note = 'engine:HM2.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$n = −4: সহগ = n(n − 1)/2! = (−4)(−5)/2।
= 10।

অন্যগুলো কেন নয়:
- **ক:** এটা x এর সহগের মান (চিহ্ন ছাড়া)।
- **খ:** A common slip value — recheck each step.
- **গ:** n = −k বসাও: n(n − 1)/2।

> যেকোনো সূচকের বিস্তৃতি |x| < 1 এ বৈধ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x এর ক্ষুদ্র মানের জন্য $(1 + x)^{-k}$ এর বিস্তৃতিতে $x^2$ এর সহগ কত, যখন k = 2?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"1"},{"key":"c","text":"2"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM2.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 4) and not exists (select 1 from questions x where x.body = $j$x এর ক্ষুদ্র মানের জন্য $(1 + x)^{-k}$ এর বিস্তৃতিতে $x^2$ এর সহগ কত, যখন k = 2?$j$ and x.source_note = 'engine:HM2.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$n = −2: সহগ = n(n − 1)/2! = (−2)(−3)/2।
= 3।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** n = −k বসাও: n(n − 1)/2।
- **গ:** এটা x এর সহগের মান (চিহ্ন ছাড়া)।

> যেকোনো সূচকের বিস্তৃতি |x| < 1 এ বৈধ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x এর ক্ষুদ্র মানের জন্য $(1 + x)^{-k}$ এর বিস্তৃতিতে $x^2$ এর সহগ কত, যখন k = 4?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"10"},{"key":"c","text":"20"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM2.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 4) and not exists (select 1 from questions x where x.body = $j$x এর ক্ষুদ্র মানের জন্য $(1 + x)^{-k}$ এর বিস্তৃতিতে $x^2$ এর সহগ কত, যখন k = 4?$j$ and x.source_note = 'engine:HM2.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$n = −4: সহগ = n(n − 1)/2! = (−4)(−5)/2।
= 10।

অন্যগুলো কেন নয়:
- **ক:** এটা x এর সহগের মান (চিহ্ন ছাড়া)।
- **গ:** A common slip value — recheck each step.
- **ঘ:** n = −k বসাও: n(n − 1)/2।

> যেকোনো সূচকের বিস্তৃতি |x| < 1 এ বৈধ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.5.4.t002', pg_temp.tid('hmath2', 5, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.5.4.t002","topic":4,"level":2,"vars":{"a":{"set":[4,9,16,25]}},"variants":[{"stems":["দ্বিপদী বিস্তৃতির প্রথম দুটি পদ ব্যবহার করে $\\sqrt{x}$ এর আসন্ন মান বের করো, যখন x = {a}.2 (দুই দশমিক স্থান পর্যন্ত)।"],"answer":"sqrt(a) + 0.2/(2*sqrt(a))","format":"r2","positive":true,"distractors":[{"expr":"sqrt(a) + 0.2/sqrt(a)","why":"(1 + h)^½ ≈ 1 + h/2।"},{"expr":"sqrt(a) + 0.2","why":"√a বের করে নিয়ে বিস্তার করো।"},{"expr":"sqrt(a) - 0.2/(2*sqrt(a))","why":"চিহ্ন।"}],"solution":["√({a} + 0.2) = √{a} × (1 + 0.2/{a}) এর ঘাত ½ ≈ √{a}(1 + 0.1/{a})।","≈ {=sqrt(a) + 0.2/(2*sqrt(a))|r2}।"]}],"concept":["(1 + x)ⁿ ≈ 1 + nx যখন x ক্ষুদ্র।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিপদী বিস্তৃতির প্রথম দুটি পদ ব্যবহার করে $\sqrt{x}$ এর আসন্ন মান বের করো, যখন x = 25.2 (দুই দশমিক স্থান পর্যন্ত)।$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5.04"},{"key":"b","text":"4.98"},{"key":"c","text":"5.02"},{"key":"d","text":"5.2"}]$j$::jsonb, 'engine:HM2.5.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 4) and not exists (select 1 from questions x where x.body = $j$দ্বিপদী বিস্তৃতির প্রথম দুটি পদ ব্যবহার করে $\sqrt{x}$ এর আসন্ন মান বের করো, যখন x = 25.2 (দুই দশমিক স্থান পর্যন্ত)।$j$ and x.source_note = 'engine:HM2.5.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$√(25 + 0.2) = √25 × (1 + 0.2/25) এর ঘাত ½ ≈ √25(1 + 0.1/25)।
≈ 5.02।

অন্যগুলো কেন নয়:
- **ক:** (1 + h)^½ ≈ 1 + h/2।
- **খ:** চিহ্ন।
- **ঘ:** √a বের করে নিয়ে বিস্তার করো।

> (1 + x)ⁿ ≈ 1 + nx যখন x ক্ষুদ্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিপদী বিস্তৃতির প্রথম দুটি পদ ব্যবহার করে $\sqrt{x}$ এর আসন্ন মান বের করো, যখন x = 25.2 (দুই দশমিক স্থান পর্যন্ত)।$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5.02"},{"key":"b","text":"4.98"},{"key":"c","text":"5.04"},{"key":"d","text":"5.2"}]$j$::jsonb, 'engine:HM2.5.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 4) and not exists (select 1 from questions x where x.body = $j$দ্বিপদী বিস্তৃতির প্রথম দুটি পদ ব্যবহার করে $\sqrt{x}$ এর আসন্ন মান বের করো, যখন x = 25.2 (দুই দশমিক স্থান পর্যন্ত)।$j$ and x.source_note = 'engine:HM2.5.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$√(25 + 0.2) = √25 × (1 + 0.2/25) এর ঘাত ½ ≈ √25(1 + 0.1/25)।
≈ 5.02।

অন্যগুলো কেন নয়:
- **খ:** চিহ্ন।
- **গ:** (1 + h)^½ ≈ 1 + h/2।
- **ঘ:** √a বের করে নিয়ে বিস্তার করো।

> (1 + x)ⁿ ≈ 1 + nx যখন x ক্ষুদ্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিপদী বিস্তৃতির প্রথম দুটি পদ ব্যবহার করে $\sqrt{x}$ এর আসন্ন মান বের করো, যখন x = 9.2 (দুই দশমিক স্থান পর্যন্ত)।$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.97"},{"key":"b","text":"3.2"},{"key":"c","text":"3.07"},{"key":"d","text":"3.03"}]$j$::jsonb, 'engine:HM2.5.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 4) and not exists (select 1 from questions x where x.body = $j$দ্বিপদী বিস্তৃতির প্রথম দুটি পদ ব্যবহার করে $\sqrt{x}$ এর আসন্ন মান বের করো, যখন x = 9.2 (দুই দশমিক স্থান পর্যন্ত)।$j$ and x.source_note = 'engine:HM2.5.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$√(9 + 0.2) = √9 × (1 + 0.2/9) এর ঘাত ½ ≈ √9(1 + 0.1/9)।
≈ 3.03।

অন্যগুলো কেন নয়:
- **ক:** চিহ্ন।
- **খ:** √a বের করে নিয়ে বিস্তার করো।
- **গ:** (1 + h)^½ ≈ 1 + h/2।

> (1 + x)ⁿ ≈ 1 + nx যখন x ক্ষুদ্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিপদী বিস্তৃতির প্রথম দুটি পদ ব্যবহার করে $\sqrt{x}$ এর আসন্ন মান বের করো, যখন x = 16.2 (দুই দশমিক স্থান পর্যন্ত)।$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4.05"},{"key":"b","text":"4.2"},{"key":"c","text":"3.98"},{"key":"d","text":"4.03"}]$j$::jsonb, 'engine:HM2.5.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 4) and not exists (select 1 from questions x where x.body = $j$দ্বিপদী বিস্তৃতির প্রথম দুটি পদ ব্যবহার করে $\sqrt{x}$ এর আসন্ন মান বের করো, যখন x = 16.2 (দুই দশমিক স্থান পর্যন্ত)।$j$ and x.source_note = 'engine:HM2.5.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$√(16 + 0.2) = √16 × (1 + 0.2/16) এর ঘাত ½ ≈ √16(1 + 0.1/16)।
≈ 4.03।

অন্যগুলো কেন নয়:
- **ক:** (1 + h)^½ ≈ 1 + h/2।
- **খ:** √a বের করে নিয়ে বিস্তার করো।
- **গ:** চিহ্ন।

> (1 + x)ⁿ ≈ 1 + nx যখন x ক্ষুদ্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিপদী বিস্তৃতির প্রথম দুটি পদ ব্যবহার করে $\sqrt{x}$ এর আসন্ন মান বের করো, যখন x = 4.2 (দুই দশমিক স্থান পর্যন্ত)।$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.05"},{"key":"b","text":"2.2"},{"key":"c","text":"1.95"},{"key":"d","text":"2.1"}]$j$::jsonb, 'engine:HM2.5.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 4) and not exists (select 1 from questions x where x.body = $j$দ্বিপদী বিস্তৃতির প্রথম দুটি পদ ব্যবহার করে $\sqrt{x}$ এর আসন্ন মান বের করো, যখন x = 4.2 (দুই দশমিক স্থান পর্যন্ত)।$j$ and x.source_note = 'engine:HM2.5.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$√(4 + 0.2) = √4 × (1 + 0.2/4) এর ঘাত ½ ≈ √4(1 + 0.1/4)।
≈ 2.05।

অন্যগুলো কেন নয়:
- **খ:** √a বের করে নিয়ে বিস্তার করো।
- **গ:** চিহ্ন।
- **ঘ:** (1 + h)^½ ≈ 1 + h/2।

> (1 + x)ⁿ ≈ 1 + nx যখন x ক্ষুদ্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিপদী বিস্তৃতির প্রথম দুটি পদ ব্যবহার করে $\sqrt{x}$ এর আসন্ন মান বের করো, যখন x = 9.2 (দুই দশমিক স্থান পর্যন্ত)।$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3.03"},{"key":"b","text":"3.2"},{"key":"c","text":"2.97"},{"key":"d","text":"3.07"}]$j$::jsonb, 'engine:HM2.5.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 4) and not exists (select 1 from questions x where x.body = $j$দ্বিপদী বিস্তৃতির প্রথম দুটি পদ ব্যবহার করে $\sqrt{x}$ এর আসন্ন মান বের করো, যখন x = 9.2 (দুই দশমিক স্থান পর্যন্ত)।$j$ and x.source_note = 'engine:HM2.5.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$√(9 + 0.2) = √9 × (1 + 0.2/9) এর ঘাত ½ ≈ √9(1 + 0.1/9)।
≈ 3.03।

অন্যগুলো কেন নয়:
- **খ:** √a বের করে নিয়ে বিস্তার করো।
- **গ:** চিহ্ন।
- **ঘ:** (1 + h)^½ ≈ 1 + h/2।

> (1 + x)ⁿ ≈ 1 + nx যখন x ক্ষুদ্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিপদী বিস্তৃতির প্রথম দুটি পদ ব্যবহার করে $\sqrt{x}$ এর আসন্ন মান বের করো, যখন x = 4.2 (দুই দশমিক স্থান পর্যন্ত)।$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.2"},{"key":"b","text":"2.05"},{"key":"c","text":"1.95"},{"key":"d","text":"2.1"}]$j$::jsonb, 'engine:HM2.5.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 4) and not exists (select 1 from questions x where x.body = $j$দ্বিপদী বিস্তৃতির প্রথম দুটি পদ ব্যবহার করে $\sqrt{x}$ এর আসন্ন মান বের করো, যখন x = 4.2 (দুই দশমিক স্থান পর্যন্ত)।$j$ and x.source_note = 'engine:HM2.5.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$√(4 + 0.2) = √4 × (1 + 0.2/4) এর ঘাত ½ ≈ √4(1 + 0.1/4)।
≈ 2.05।

অন্যগুলো কেন নয়:
- **ক:** √a বের করে নিয়ে বিস্তার করো।
- **গ:** চিহ্ন।
- **ঘ:** (1 + h)^½ ≈ 1 + h/2।

> (1 + x)ⁿ ≈ 1 + nx যখন x ক্ষুদ্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিপদী বিস্তৃতির প্রথম দুটি পদ ব্যবহার করে $\sqrt{x}$ এর আসন্ন মান বের করো, যখন x = 16.2 (দুই দশমিক স্থান পর্যন্ত)।$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4.2"},{"key":"b","text":"3.98"},{"key":"c","text":"4.03"},{"key":"d","text":"4.05"}]$j$::jsonb, 'engine:HM2.5.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 4) and not exists (select 1 from questions x where x.body = $j$দ্বিপদী বিস্তৃতির প্রথম দুটি পদ ব্যবহার করে $\sqrt{x}$ এর আসন্ন মান বের করো, যখন x = 16.2 (দুই দশমিক স্থান পর্যন্ত)।$j$ and x.source_note = 'engine:HM2.5.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$√(16 + 0.2) = √16 × (1 + 0.2/16) এর ঘাত ½ ≈ √16(1 + 0.1/16)।
≈ 4.03।

অন্যগুলো কেন নয়:
- **ক:** √a বের করে নিয়ে বিস্তার করো।
- **খ:** চিহ্ন।
- **ঘ:** (1 + h)^½ ≈ 1 + h/2।

> (1 + x)ⁿ ≈ 1 + nx যখন x ক্ষুদ্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিপদী বিস্তৃতির প্রথম দুটি পদ ব্যবহার করে $\sqrt{x}$ এর আসন্ন মান বের করো, যখন x = 4.2 (দুই দশমিক স্থান পর্যন্ত)।$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.95"},{"key":"b","text":"2.2"},{"key":"c","text":"2.1"},{"key":"d","text":"2.05"}]$j$::jsonb, 'engine:HM2.5.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 4) and not exists (select 1 from questions x where x.body = $j$দ্বিপদী বিস্তৃতির প্রথম দুটি পদ ব্যবহার করে $\sqrt{x}$ এর আসন্ন মান বের করো, যখন x = 4.2 (দুই দশমিক স্থান পর্যন্ত)।$j$ and x.source_note = 'engine:HM2.5.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$√(4 + 0.2) = √4 × (1 + 0.2/4) এর ঘাত ½ ≈ √4(1 + 0.1/4)।
≈ 2.05।

অন্যগুলো কেন নয়:
- **ক:** চিহ্ন।
- **খ:** √a বের করে নিয়ে বিস্তার করো।
- **গ:** (1 + h)^½ ≈ 1 + h/2।

> (1 + x)ⁿ ≈ 1 + nx যখন x ক্ষুদ্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিপদী বিস্তৃতির প্রথম দুটি পদ ব্যবহার করে $\sqrt{x}$ এর আসন্ন মান বের করো, যখন x = 9.2 (দুই দশমিক স্থান পর্যন্ত)।$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.97"},{"key":"b","text":"3.2"},{"key":"c","text":"3.03"},{"key":"d","text":"3.07"}]$j$::jsonb, 'engine:HM2.5.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 4) and not exists (select 1 from questions x where x.body = $j$দ্বিপদী বিস্তৃতির প্রথম দুটি পদ ব্যবহার করে $\sqrt{x}$ এর আসন্ন মান বের করো, যখন x = 9.2 (দুই দশমিক স্থান পর্যন্ত)।$j$ and x.source_note = 'engine:HM2.5.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$√(9 + 0.2) = √9 × (1 + 0.2/9) এর ঘাত ½ ≈ √9(1 + 0.1/9)।
≈ 3.03।

অন্যগুলো কেন নয়:
- **ক:** চিহ্ন।
- **খ:** √a বের করে নিয়ে বিস্তার করো।
- **ঘ:** (1 + h)^½ ≈ 1 + h/2।

> (1 + x)ⁿ ≈ 1 + nx যখন x ক্ষুদ্র।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.5.1.p001', pg_temp.tid('hmath2', 5, 1), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HM2.5.1.p001","topic":1,"level":2,"stems":{"pick_true":["দ্বিপদী বিস্তৃতি সম্পর্কে কোনটি সঠিক?"],"pick_false":["দ্বিপদী বিস্তৃতি সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"$(a + b)^n$ এ পদসংখ্যা n + 1।","why":"ধনাত্মক পূর্ণসংখ্যা n।"},{"text":"প্রান্ত থেকে সমদূরবর্তী পদের সহগ সমান।","why":"nCr = nC(n − r)।"},{"text":"ঋণাত্মক বা ভগ্নাংশ সূচকে বিস্তৃতি অসীম।","why":"অসীম ধারা।"},{"text":"$(1 + x)^{-1}$ এর বিস্তৃতি |x| < 1 এ বৈধ।","why":"অভিসারী শর্ত।"}],"false":[{"text":"$(a + b)^n$ এ পদসংখ্যা n।","why":"n + 1।"},{"text":"সাধারণ পদ $T_r = {}^nC_r a^{n-r} b^r$।","why":"T(r+1)।"},{"text":"ঋণাত্মক সূচকের বিস্তৃতি সব x এর জন্য বৈধ।","why":"|x| < 1।"},{"text":"মধ্যপদের সহগ সবচেয়ে ছোট।","why":"সবচেয়ে বড়।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিপদী বিস্তৃতি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ঋণাত্মক সূচকের বিস্তৃতি সব x এর জন্য বৈধ।"},{"key":"b","text":"ঋণাত্মক বা ভগ্নাংশ সূচকে বিস্তৃতি অসীম।"},{"key":"c","text":"মধ্যপদের সহগ সবচেয়ে ছোট।"},{"key":"d","text":"সাধারণ পদ $T_r = {}^nC_r a^{n-r} b^r$।"}]$j$::jsonb, 'engine:HM2.5.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$দ্বিপদী বিস্তৃতি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.5.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: অসীম ধারা।

অন্যগুলো কেন নয়:
- **ক:** False: |x| < 1।
- **গ:** False: সবচেয়ে বড়।
- **ঘ:** False: T(r+1)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিপদী বিস্তৃতি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ঋণাত্মক সূচকের বিস্তৃতি সব x এর জন্য বৈধ।"},{"key":"b","text":"$(1 + x)^{-1}$ এর বিস্তৃতি |x| < 1 এ বৈধ।"},{"key":"c","text":"$(a + b)^n$ এ পদসংখ্যা n।"},{"key":"d","text":"সাধারণ পদ $T_r = {}^nC_r a^{n-r} b^r$।"}]$j$::jsonb, 'engine:HM2.5.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$দ্বিপদী বিস্তৃতি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.5.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: অভিসারী শর্ত।

অন্যগুলো কেন নয়:
- **ক:** False: |x| < 1।
- **গ:** False: n + 1।
- **ঘ:** False: T(r+1)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিপদী বিস্তৃতি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সাধারণ পদ $T_r = {}^nC_r a^{n-r} b^r$।"},{"key":"b","text":"প্রান্ত থেকে সমদূরবর্তী পদের সহগ সমান।"},{"key":"c","text":"ঋণাত্মক সূচকের বিস্তৃতি সব x এর জন্য বৈধ।"},{"key":"d","text":"মধ্যপদের সহগ সবচেয়ে ছোট।"}]$j$::jsonb, 'engine:HM2.5.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$দ্বিপদী বিস্তৃতি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.5.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: nCr = nC(n − r)।

অন্যগুলো কেন নয়:
- **ক:** False: T(r+1)।
- **গ:** False: |x| < 1।
- **ঘ:** False: সবচেয়ে বড়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিপদী বিস্তৃতি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"মধ্যপদের সহগ সবচেয়ে ছোট।"},{"key":"b","text":"প্রান্ত থেকে সমদূরবর্তী পদের সহগ সমান।"},{"key":"c","text":"$(a + b)^n$ এ পদসংখ্যা n।"},{"key":"d","text":"সাধারণ পদ $T_r = {}^nC_r a^{n-r} b^r$।"}]$j$::jsonb, 'engine:HM2.5.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$দ্বিপদী বিস্তৃতি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.5.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: nCr = nC(n − r)।

অন্যগুলো কেন নয়:
- **ক:** False: সবচেয়ে বড়।
- **গ:** False: n + 1।
- **ঘ:** False: T(r+1)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিপদী বিস্তৃতি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"মধ্যপদের সহগ সবচেয়ে ছোট।"},{"key":"b","text":"ঋণাত্মক বা ভগ্নাংশ সূচকে বিস্তৃতি অসীম।"},{"key":"c","text":"সাধারণ পদ $T_r = {}^nC_r a^{n-r} b^r$।"},{"key":"d","text":"$(a + b)^n$ এ পদসংখ্যা n।"}]$j$::jsonb, 'engine:HM2.5.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$দ্বিপদী বিস্তৃতি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.5.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: অসীম ধারা।

অন্যগুলো কেন নয়:
- **ক:** False: সবচেয়ে বড়।
- **গ:** False: T(r+1)।
- **ঘ:** False: n + 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিপদী বিস্তৃতি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$(a + b)^n$ এ পদসংখ্যা n।"},{"key":"b","text":"সাধারণ পদ $T_r = {}^nC_r a^{n-r} b^r$।"},{"key":"c","text":"ঋণাত্মক বা ভগ্নাংশ সূচকে বিস্তৃতি অসীম।"},{"key":"d","text":"মধ্যপদের সহগ সবচেয়ে ছোট।"}]$j$::jsonb, 'engine:HM2.5.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$দ্বিপদী বিস্তৃতি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.5.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: অসীম ধারা।

অন্যগুলো কেন নয়:
- **ক:** False: n + 1।
- **খ:** False: T(r+1)।
- **ঘ:** False: সবচেয়ে বড়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিপদী বিস্তৃতি সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$(1 + x)^{-1}$ এর বিস্তৃতি |x| < 1 এ বৈধ।"},{"key":"b","text":"$(a + b)^n$ এ পদসংখ্যা n + 1।"},{"key":"c","text":"সাধারণ পদ $T_r = {}^nC_r a^{n-r} b^r$।"},{"key":"d","text":"ঋণাত্মক বা ভগ্নাংশ সূচকে বিস্তৃতি অসীম।"}]$j$::jsonb, 'engine:HM2.5.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$দ্বিপদী বিস্তৃতি সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.5.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: T(r+1)।

অন্যগুলো কেন নয়:
- **ক:** True: অভিসারী শর্ত।
- **খ:** True: ধনাত্মক পূর্ণসংখ্যা n।
- **ঘ:** True: অসীম ধারা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিপদী বিস্তৃতি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ঋণাত্মক সূচকের বিস্তৃতি সব x এর জন্য বৈধ।"},{"key":"b","text":"মধ্যপদের সহগ সবচেয়ে ছোট।"},{"key":"c","text":"ঋণাত্মক বা ভগ্নাংশ সূচকে বিস্তৃতি অসীম।"},{"key":"d","text":"$(a + b)^n$ এ পদসংখ্যা n।"}]$j$::jsonb, 'engine:HM2.5.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$দ্বিপদী বিস্তৃতি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.5.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: অসীম ধারা।

অন্যগুলো কেন নয়:
- **ক:** False: |x| < 1।
- **খ:** False: সবচেয়ে বড়।
- **ঘ:** False: n + 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিপদী বিস্তৃতি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"মধ্যপদের সহগ সবচেয়ে ছোট।"},{"key":"b","text":"ঋণাত্মক সূচকের বিস্তৃতি সব x এর জন্য বৈধ।"},{"key":"c","text":"$(a + b)^n$ এ পদসংখ্যা n।"},{"key":"d","text":"$(1 + x)^{-1}$ এর বিস্তৃতি |x| < 1 এ বৈধ।"}]$j$::jsonb, 'engine:HM2.5.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$দ্বিপদী বিস্তৃতি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.5.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: অভিসারী শর্ত।

অন্যগুলো কেন নয়:
- **ক:** False: সবচেয়ে বড়।
- **খ:** False: |x| < 1।
- **গ:** False: n + 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিপদী বিস্তৃতি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ঋণাত্মক বা ভগ্নাংশ সূচকে বিস্তৃতি অসীম।"},{"key":"b","text":"মধ্যপদের সহগ সবচেয়ে ছোট।"},{"key":"c","text":"সাধারণ পদ $T_r = {}^nC_r a^{n-r} b^r$।"},{"key":"d","text":"ঋণাত্মক সূচকের বিস্তৃতি সব x এর জন্য বৈধ।"}]$j$::jsonb, 'engine:HM2.5.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$দ্বিপদী বিস্তৃতি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.5.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: অসীম ধারা।

অন্যগুলো কেন নয়:
- **খ:** False: সবচেয়ে বড়।
- **গ:** False: T(r+1)।
- **ঘ:** False: |x| < 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিপদী বিস্তৃতি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ঋণাত্মক বা ভগ্নাংশ সূচকে বিস্তৃতি অসীম।"},{"key":"b","text":"মধ্যপদের সহগ সবচেয়ে ছোট।"},{"key":"c","text":"ঋণাত্মক সূচকের বিস্তৃতি সব x এর জন্য বৈধ।"},{"key":"d","text":"সাধারণ পদ $T_r = {}^nC_r a^{n-r} b^r$।"}]$j$::jsonb, 'engine:HM2.5.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$দ্বিপদী বিস্তৃতি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.5.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: অসীম ধারা।

অন্যগুলো কেন নয়:
- **খ:** False: সবচেয়ে বড়।
- **গ:** False: |x| < 1।
- **ঘ:** False: T(r+1)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিপদী বিস্তৃতি সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$(1 + x)^{-1}$ এর বিস্তৃতি |x| < 1 এ বৈধ।"},{"key":"b","text":"$(a + b)^n$ এ পদসংখ্যা n।"},{"key":"c","text":"ঋণাত্মক বা ভগ্নাংশ সূচকে বিস্তৃতি অসীম।"},{"key":"d","text":"প্রান্ত থেকে সমদূরবর্তী পদের সহগ সমান।"}]$j$::jsonb, 'engine:HM2.5.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$দ্বিপদী বিস্তৃতি সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.5.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: n + 1।

অন্যগুলো কেন নয়:
- **ক:** True: অভিসারী শর্ত।
- **গ:** True: অসীম ধারা।
- **ঘ:** True: nCr = nC(n − r)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিপদী বিস্তৃতি সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"প্রান্ত থেকে সমদূরবর্তী পদের সহগ সমান।"},{"key":"b","text":"$(a + b)^n$ এ পদসংখ্যা n + 1।"},{"key":"c","text":"সাধারণ পদ $T_r = {}^nC_r a^{n-r} b^r$।"},{"key":"d","text":"$(1 + x)^{-1}$ এর বিস্তৃতি |x| < 1 এ বৈধ।"}]$j$::jsonb, 'engine:HM2.5.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$দ্বিপদী বিস্তৃতি সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.5.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: T(r+1)।

অন্যগুলো কেন নয়:
- **ক:** True: nCr = nC(n − r)।
- **খ:** True: ধনাত্মক পূর্ণসংখ্যা n।
- **ঘ:** True: অভিসারী শর্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিপদী বিস্তৃতি সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$(a + b)^n$ এ পদসংখ্যা n + 1।"},{"key":"b","text":"মধ্যপদের সহগ সবচেয়ে ছোট।"},{"key":"c","text":"$(1 + x)^{-1}$ এর বিস্তৃতি |x| < 1 এ বৈধ।"},{"key":"d","text":"ঋণাত্মক বা ভগ্নাংশ সূচকে বিস্তৃতি অসীম।"}]$j$::jsonb, 'engine:HM2.5.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$দ্বিপদী বিস্তৃতি সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.5.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: সবচেয়ে বড়।

অন্যগুলো কেন নয়:
- **ক:** True: ধনাত্মক পূর্ণসংখ্যা n।
- **গ:** True: অভিসারী শর্ত।
- **ঘ:** True: অসীম ধারা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিপদী বিস্তৃতি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$(a + b)^n$ এ পদসংখ্যা n + 1।"},{"key":"b","text":"$(a + b)^n$ এ পদসংখ্যা n।"},{"key":"c","text":"ঋণাত্মক সূচকের বিস্তৃতি সব x এর জন্য বৈধ।"},{"key":"d","text":"সাধারণ পদ $T_r = {}^nC_r a^{n-r} b^r$।"}]$j$::jsonb, 'engine:HM2.5.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$দ্বিপদী বিস্তৃতি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.5.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: ধনাত্মক পূর্ণসংখ্যা n।

অন্যগুলো কেন নয়:
- **খ:** False: n + 1।
- **গ:** False: |x| < 1।
- **ঘ:** False: T(r+1)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিপদী বিস্তৃতি সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$(1 + x)^{-1}$ এর বিস্তৃতি |x| < 1 এ বৈধ।"},{"key":"b","text":"সাধারণ পদ $T_r = {}^nC_r a^{n-r} b^r$।"},{"key":"c","text":"ঋণাত্মক বা ভগ্নাংশ সূচকে বিস্তৃতি অসীম।"},{"key":"d","text":"$(a + b)^n$ এ পদসংখ্যা n + 1।"}]$j$::jsonb, 'engine:HM2.5.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$দ্বিপদী বিস্তৃতি সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.5.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: T(r+1)।

অন্যগুলো কেন নয়:
- **ক:** True: অভিসারী শর্ত।
- **গ:** True: অসীম ধারা।
- **ঘ:** True: ধনাত্মক পূর্ণসংখ্যা n।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিপদী বিস্তৃতি সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"প্রান্ত থেকে সমদূরবর্তী পদের সহগ সমান।"},{"key":"b","text":"মধ্যপদের সহগ সবচেয়ে ছোট।"},{"key":"c","text":"$(1 + x)^{-1}$ এর বিস্তৃতি |x| < 1 এ বৈধ।"},{"key":"d","text":"ঋণাত্মক বা ভগ্নাংশ সূচকে বিস্তৃতি অসীম।"}]$j$::jsonb, 'engine:HM2.5.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$দ্বিপদী বিস্তৃতি সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.5.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: সবচেয়ে বড়।

অন্যগুলো কেন নয়:
- **ক:** True: nCr = nC(n − r)।
- **গ:** True: অভিসারী শর্ত।
- **ঘ:** True: অসীম ধারা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিপদী বিস্তৃতি সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ঋণাত্মক সূচকের বিস্তৃতি সব x এর জন্য বৈধ।"},{"key":"b","text":"$(1 + x)^{-1}$ এর বিস্তৃতি |x| < 1 এ বৈধ।"},{"key":"c","text":"প্রান্ত থেকে সমদূরবর্তী পদের সহগ সমান।"},{"key":"d","text":"$(a + b)^n$ এ পদসংখ্যা n + 1।"}]$j$::jsonb, 'engine:HM2.5.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$দ্বিপদী বিস্তৃতি সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.5.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: |x| < 1।

অন্যগুলো কেন নয়:
- **খ:** True: অভিসারী শর্ত।
- **গ:** True: nCr = nC(n − r)।
- **ঘ:** True: ধনাত্মক পূর্ণসংখ্যা n।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিপদী বিস্তৃতি সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ঋণাত্মক বা ভগ্নাংশ সূচকে বিস্তৃতি অসীম।"},{"key":"b","text":"$(1 + x)^{-1}$ এর বিস্তৃতি |x| < 1 এ বৈধ।"},{"key":"c","text":"সাধারণ পদ $T_r = {}^nC_r a^{n-r} b^r$।"},{"key":"d","text":"$(a + b)^n$ এ পদসংখ্যা n + 1।"}]$j$::jsonb, 'engine:HM2.5.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$দ্বিপদী বিস্তৃতি সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.5.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: T(r+1)।

অন্যগুলো কেন নয়:
- **ক:** True: অসীম ধারা।
- **খ:** True: অভিসারী শর্ত।
- **ঘ:** True: ধনাত্মক পূর্ণসংখ্যা n।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিপদী বিস্তৃতি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"মধ্যপদের সহগ সবচেয়ে ছোট।"},{"key":"b","text":"ঋণাত্মক সূচকের বিস্তৃতি সব x এর জন্য বৈধ।"},{"key":"c","text":"$(a + b)^n$ এ পদসংখ্যা n।"},{"key":"d","text":"$(a + b)^n$ এ পদসংখ্যা n + 1।"}]$j$::jsonb, 'engine:HM2.5.1.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 5, 1) and not exists (select 1 from questions x where x.body = $j$দ্বিপদী বিস্তৃতি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.5.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: ধনাত্মক পূর্ণসংখ্যা n।

অন্যগুলো কেন নয়:
- **ক:** False: সবচেয়ে বড়।
- **খ:** False: |x| < 1।
- **গ:** False: n + 1।$j$ from q;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath2', 5, 2); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$$\left(2x^2 - \frac{1}{x}\right)^9$ একটি দ্বিপদী রাশি।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$$\left(2x^2 - \frac{1}{x}\right)^9$ একটি দ্বিপদী রাশি।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath2', 5, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$বিস্তৃতিতে মোট পদসংখ্যা কত?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$9 + 1 = 10।$s$::text), null);
  tid := pg_temp.tid('hmath2', 5, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$সাধারণ পদটি লেখো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$T(r+1) = 9Cr (2x²)⁹⁻ʳ (−1/x)ʳ = (−1)ʳ 9Cr 2⁹⁻ʳ x^(18 − 3r)।$s$::text), null);
  tid := pg_temp.tid('hmath2', 5, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$x-বর্জিত পদটি নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$18 − 3r = 0 → r = 6: T₇ = 9C6 × 2³ × (+1) = 84 × 8 = 672।$s$::text), null);
  tid := pg_temp.tid('hmath2', 5, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$মধ্যপদ দুটি নির্ণয় করো এবং এদের সহগের অনুপাত বের করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$n = 9 বিজোড়, মধ্যপদ T₅ ও T₆। T₅ (r = 4) = 9C4 × 2⁵ x⁶ = 4032x⁶; T₆ (r = 5) = −9C5 × 2⁴ x³ = −2016x³। অনুপাত = 4032 : −2016 = −2 : 1।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath2', 5, 1); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$$(1 + x)^{10}$ এর বিস্তৃতি বিবেচনা করো।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$$(1 + x)^{10}$ এর বিস্তৃতি বিবেচনা করো।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath2', 5, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$দ্বিপদী সহগের প্রতিসাম্য ধর্ম লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$nCr = nC(n − r)।$s$::text), null);
  tid := pg_temp.tid('hmath2', 5, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$বিস্তৃতির প্রথম চারটি পদ লেখো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$1 + 10x + 45x² + 120x³ + …$s$::text), null);
  tid := pg_temp.tid('hmath2', 5, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$বিস্তৃতি ব্যবহার করে (1.01)¹⁰ এর আসন্ন মান চার দশমিক স্থান পর্যন্ত নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$1 + 0.1 + 0.0045 + 0.00012 + … ≈ 1.1046।$s$::text), null);
  tid := pg_temp.tid('hmath2', 5, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$দেখাও যে সবগুলো সহগের যোগফল 1024 এবং জোড় স্থানের সহগের যোগফল বিজোড় স্থানের সহগের যোগফলের সমান।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$x = 1 বসিয়ে 2¹⁰ = 1024। x = −1 বসিয়ে 0 = (বিজোড় স্থানের যোগফল) − (জোড় স্থানের যোগফল) → উভয় 512।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath2', 5, 4); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$x এর ক্ষুদ্র মানের জন্য $(1 - 2x)^{-1/2}$ রাশিটি বিস্তার করা হবে।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$x এর ক্ষুদ্র মানের জন্য $(1 - 2x)^{-1/2}$ রাশিটি বিস্তার করা হবে।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath2', 5, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$যেকোনো সূচকের দ্বিপদী বিস্তৃতি কখন বৈধ?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$|x| < 1 (এখানে |2x| < 1)।$s$::text), null);
  tid := pg_temp.tid('hmath2', 5, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$বিস্তৃতির প্রথম তিনটি পদ নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$1 + (−½)(−2x) + (−½)(−3/2)(4x²)/2 = 1 + x + (3/2)x²।$s$::text), null);
  tid := pg_temp.tid('hmath2', 5, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$x এর কোন মানগুলোর জন্য বিস্তৃতি বৈধ?$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$|2x| < 1 → −½ < x < ½।$s$::text), null);
  tid := pg_temp.tid('hmath2', 5, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$বিস্তৃতি ব্যবহার করে 1/√0.98 এর আসন্ন মান নির্ণয় করো এবং প্রকৃত মানের সাথে তুলনা করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$1 − 2x = 0.98 → x = 0.01: 1 + 0.01 + 0.00015 = 1.01015। প্রকৃত মান ≈ 1.01015 — পার্থক্য খুব সামান্য।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath2', 5, 3); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$$\left(x^2 + \frac{k}{x}\right)^6$ এর বিস্তৃতিতে x-বর্জিত পদের মান 240।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$$\left(x^2 + \frac{k}{x}\right)^6$ এর বিস্তৃতিতে x-বর্জিত পদের মান 240।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath2', 5, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$x-বর্জিত পদ কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$বিস্তৃতির যে পদে x এর ঘাত শূন্য।$s$::text), null);
  tid := pg_temp.tid('hmath2', 5, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$সাধারণ পদে x এর ঘাত নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$T(r+1) = 6Cr x^(12 − 2r) kʳ x⁻ʳ → ঘাত 12 − 3r।$s$::text), null);
  tid := pg_temp.tid('hmath2', 5, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$k এর মান নির্ণয় করো (k > 0)।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$12 − 3r = 0 → r = 4: 6C4 k⁴ = 15k⁴ = 240 → k⁴ = 16 → k = 2।$s$::text), null);
  tid := pg_temp.tid('hmath2', 5, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$k = 2 হলে x³ এর সহগ নির্ণয় করো এবং বিস্তৃতিতে x⁶ আছে কি না যাচাই করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$12 − 3r = 3 → r = 3: 6C3 × 2³ = 20 × 8 = 160। 12 − 3r = 6 → r = 2: 6C2 × 4 = 60 — x⁶ আছে, সহগ 60।$s$::text), null);
end $do$;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.6.1.t001', pg_temp.tid('hmath2', 6, 1), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HM2.6.1.t001","topic":1,"level":1,"vars":{"a":{"set":[1,2,3,4,5]}},"variants":[{"stems":["$y^2 = {=4*a}x$ পরাবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?"],"answer":"4*a","format":"int","positive":true,"distractors":[{"expr":"a","why":"উপকেন্দ্রিক লম্ব = 4a।"},{"expr":"2*a","why":"4a।"},{"expr":"8*a","why":"4a।"}],"solution":["y² = 4ax এর সাথে তুলনা: a = {a}।","উপকেন্দ্রিক লম্ব = 4a = {=4*a}।"]}],"concept":["y² = 4ax: শীর্ষ (0,0), উপকেন্দ্র (a, 0), দিকাক্ষ x = −a।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$y^2 = 4x$ পরাবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"2"},{"key":"b","text":"1"},{"key":"c","text":"8"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM2.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 1) and not exists (select 1 from questions x where x.body = $j$$y^2 = 4x$ পরাবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$y² = 4ax এর সাথে তুলনা: a = 1।
উপকেন্দ্রিক লম্ব = 4a = 4।

অন্যগুলো কেন নয়:
- **ক:** 4a।
- **খ:** উপকেন্দ্রিক লম্ব = 4a।
- **গ:** 4a।

> y² = 4ax: শীর্ষ (0,0), উপকেন্দ্র (a, 0), দিকাক্ষ x = −a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$y^2 = 16x$ পরাবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"8"},{"key":"b","text":"32"},{"key":"c","text":"4"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:HM2.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 1) and not exists (select 1 from questions x where x.body = $j$$y^2 = 16x$ পরাবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$y² = 4ax এর সাথে তুলনা: a = 4।
উপকেন্দ্রিক লম্ব = 4a = 16।

অন্যগুলো কেন নয়:
- **ক:** 4a।
- **খ:** 4a।
- **গ:** উপকেন্দ্রিক লম্ব = 4a।

> y² = 4ax: শীর্ষ (0,0), উপকেন্দ্র (a, 0), দিকাক্ষ x = −a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$y^2 = 8x$ পরাবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"2"},{"key":"b","text":"16"},{"key":"c","text":"4"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HM2.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 1) and not exists (select 1 from questions x where x.body = $j$$y^2 = 8x$ পরাবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$y² = 4ax এর সাথে তুলনা: a = 2।
উপকেন্দ্রিক লম্ব = 4a = 8।

অন্যগুলো কেন নয়:
- **ক:** উপকেন্দ্রিক লম্ব = 4a।
- **খ:** 4a।
- **গ:** 4a।

> y² = 4ax: শীর্ষ (0,0), উপকেন্দ্র (a, 0), দিকাক্ষ x = −a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$y^2 = 12x$ পরাবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"3"},{"key":"b","text":"24"},{"key":"c","text":"12"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM2.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 1) and not exists (select 1 from questions x where x.body = $j$$y^2 = 12x$ পরাবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$y² = 4ax এর সাথে তুলনা: a = 3।
উপকেন্দ্রিক লম্ব = 4a = 12।

অন্যগুলো কেন নয়:
- **ক:** উপকেন্দ্রিক লম্ব = 4a।
- **খ:** 4a।
- **ঘ:** 4a।

> y² = 4ax: শীর্ষ (0,0), উপকেন্দ্র (a, 0), দিকাক্ষ x = −a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$y^2 = 12x$ পরাবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"12"},{"key":"b","text":"6"},{"key":"c","text":"3"},{"key":"d","text":"24"}]$j$::jsonb, 'engine:HM2.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 1) and not exists (select 1 from questions x where x.body = $j$$y^2 = 12x$ পরাবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$y² = 4ax এর সাথে তুলনা: a = 3।
উপকেন্দ্রিক লম্ব = 4a = 12।

অন্যগুলো কেন নয়:
- **খ:** 4a।
- **গ:** উপকেন্দ্রিক লম্ব = 4a।
- **ঘ:** 4a।

> y² = 4ax: শীর্ষ (0,0), উপকেন্দ্র (a, 0), দিকাক্ষ x = −a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$y^2 = 20x$ পরাবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"10"},{"key":"b","text":"5"},{"key":"c","text":"20"},{"key":"d","text":"40"}]$j$::jsonb, 'engine:HM2.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 1) and not exists (select 1 from questions x where x.body = $j$$y^2 = 20x$ পরাবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$y² = 4ax এর সাথে তুলনা: a = 5।
উপকেন্দ্রিক লম্ব = 4a = 20।

অন্যগুলো কেন নয়:
- **ক:** 4a।
- **খ:** উপকেন্দ্রিক লম্ব = 4a।
- **ঘ:** 4a।

> y² = 4ax: শীর্ষ (0,0), উপকেন্দ্র (a, 0), দিকাক্ষ x = −a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$y^2 = 8x$ পরাবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"16"},{"key":"b","text":"4"},{"key":"c","text":"8"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM2.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 1) and not exists (select 1 from questions x where x.body = $j$$y^2 = 8x$ পরাবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$y² = 4ax এর সাথে তুলনা: a = 2।
উপকেন্দ্রিক লম্ব = 4a = 8।

অন্যগুলো কেন নয়:
- **ক:** 4a।
- **খ:** 4a।
- **ঘ:** উপকেন্দ্রিক লম্ব = 4a।

> y² = 4ax: শীর্ষ (0,0), উপকেন্দ্র (a, 0), দিকাক্ষ x = −a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$y^2 = 8x$ পরাবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"16"},{"key":"b","text":"2"},{"key":"c","text":"4"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HM2.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 1) and not exists (select 1 from questions x where x.body = $j$$y^2 = 8x$ পরাবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$y² = 4ax এর সাথে তুলনা: a = 2।
উপকেন্দ্রিক লম্ব = 4a = 8।

অন্যগুলো কেন নয়:
- **ক:** 4a।
- **খ:** উপকেন্দ্রিক লম্ব = 4a।
- **গ:** 4a।

> y² = 4ax: শীর্ষ (0,0), উপকেন্দ্র (a, 0), দিকাক্ষ x = −a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$y^2 = 16x$ পরাবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"4"},{"key":"b","text":"16"},{"key":"c","text":"8"},{"key":"d","text":"32"}]$j$::jsonb, 'engine:HM2.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 1) and not exists (select 1 from questions x where x.body = $j$$y^2 = 16x$ পরাবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$y² = 4ax এর সাথে তুলনা: a = 4।
উপকেন্দ্রিক লম্ব = 4a = 16।

অন্যগুলো কেন নয়:
- **ক:** উপকেন্দ্রিক লম্ব = 4a।
- **গ:** 4a।
- **ঘ:** 4a।

> y² = 4ax: শীর্ষ (0,0), উপকেন্দ্র (a, 0), দিকাক্ষ x = −a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$y^2 = 8x$ পরাবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"4"},{"key":"b","text":"8"},{"key":"c","text":"2"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:HM2.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 1) and not exists (select 1 from questions x where x.body = $j$$y^2 = 8x$ পরাবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$y² = 4ax এর সাথে তুলনা: a = 2।
উপকেন্দ্রিক লম্ব = 4a = 8।

অন্যগুলো কেন নয়:
- **ক:** 4a।
- **গ:** উপকেন্দ্রিক লম্ব = 4a।
- **ঘ:** 4a।

> y² = 4ax: শীর্ষ (0,0), উপকেন্দ্র (a, 0), দিকাক্ষ x = −a।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.6.1.t002', pg_temp.tid('hmath2', 6, 1), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HM2.6.1.t002","topic":1,"level":1,"vars":{"a":{"set":[1,2,3,4,5]}},"variants":[{"stems":["$y^2 = {=4*a}x$ পরাবৃত্তের উপকেন্দ্রের x-স্থানাঙ্ক কত?"],"answer":"a","format":"int","positive":true,"distractors":[{"expr":"4*a","why":"4a = {=4*a} → a = {a}।"},{"expr":"-a","why":"দিকাক্ষ x = −a।"},{"expr":"2*a","why":"উপকেন্দ্র (a, 0)।"}],"solution":["4a = {=4*a} → a = {a}।","উপকেন্দ্র ({a}, 0)।"]}],"concept":["পরাবৃত্তের যেকোনো বিন্দু থেকে উপকেন্দ্র ও দিকাক্ষের দূরত্ব সমান।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$y^2 = 16x$ পরাবৃত্তের উপকেন্দ্রের x-স্থানাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"8"},{"key":"b","text":"16"},{"key":"c","text":"4"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM2.6.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 1) and not exists (select 1 from questions x where x.body = $j$$y^2 = 16x$ পরাবৃত্তের উপকেন্দ্রের x-স্থানাঙ্ক কত?$j$ and x.source_note = 'engine:HM2.6.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$4a = 16 → a = 4।
উপকেন্দ্র (4, 0)।

অন্যগুলো কেন নয়:
- **ক:** উপকেন্দ্র (a, 0)।
- **খ:** 4a = 16 → a = 4।
- **ঘ:** A common slip value — recheck each step.

> পরাবৃত্তের যেকোনো বিন্দু থেকে উপকেন্দ্র ও দিকাক্ষের দূরত্ব সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$y^2 = 16x$ পরাবৃত্তের উপকেন্দ্রের x-স্থানাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"8"},{"key":"b","text":"16"},{"key":"c","text":"2"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM2.6.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 1) and not exists (select 1 from questions x where x.body = $j$$y^2 = 16x$ পরাবৃত্তের উপকেন্দ্রের x-স্থানাঙ্ক কত?$j$ and x.source_note = 'engine:HM2.6.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$4a = 16 → a = 4।
উপকেন্দ্র (4, 0)।

অন্যগুলো কেন নয়:
- **ক:** উপকেন্দ্র (a, 0)।
- **খ:** 4a = 16 → a = 4।
- **গ:** A common slip value — recheck each step.

> পরাবৃত্তের যেকোনো বিন্দু থেকে উপকেন্দ্র ও দিকাক্ষের দূরত্ব সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$y^2 = 20x$ পরাবৃত্তের উপকেন্দ্রের x-স্থানাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"10"},{"key":"b","text":"6"},{"key":"c","text":"20"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM2.6.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 1) and not exists (select 1 from questions x where x.body = $j$$y^2 = 20x$ পরাবৃত্তের উপকেন্দ্রের x-স্থানাঙ্ক কত?$j$ and x.source_note = 'engine:HM2.6.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$4a = 20 → a = 5।
উপকেন্দ্র (5, 0)।

অন্যগুলো কেন নয়:
- **ক:** উপকেন্দ্র (a, 0)।
- **খ:** A common slip value — recheck each step.
- **গ:** 4a = 20 → a = 5।

> পরাবৃত্তের যেকোনো বিন্দু থেকে উপকেন্দ্র ও দিকাক্ষের দূরত্ব সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$y^2 = 12x$ পরাবৃত্তের উপকেন্দ্রের x-স্থানাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"3"},{"key":"b","text":"4"},{"key":"c","text":"12"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM2.6.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 1) and not exists (select 1 from questions x where x.body = $j$$y^2 = 12x$ পরাবৃত্তের উপকেন্দ্রের x-স্থানাঙ্ক কত?$j$ and x.source_note = 'engine:HM2.6.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$4a = 12 → a = 3।
উপকেন্দ্র (3, 0)।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** 4a = 12 → a = 3।
- **ঘ:** উপকেন্দ্র (a, 0)।

> পরাবৃত্তের যেকোনো বিন্দু থেকে উপকেন্দ্র ও দিকাক্ষের দূরত্ব সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$y^2 = 20x$ পরাবৃত্তের উপকেন্দ্রের x-স্থানাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"6"},{"key":"b","text":"10"},{"key":"c","text":"20"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM2.6.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 1) and not exists (select 1 from questions x where x.body = $j$$y^2 = 20x$ পরাবৃত্তের উপকেন্দ্রের x-স্থানাঙ্ক কত?$j$ and x.source_note = 'engine:HM2.6.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$4a = 20 → a = 5।
উপকেন্দ্র (5, 0)।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** উপকেন্দ্র (a, 0)।
- **গ:** 4a = 20 → a = 5।

> পরাবৃত্তের যেকোনো বিন্দু থেকে উপকেন্দ্র ও দিকাক্ষের দূরত্ব সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$y^2 = 4x$ পরাবৃত্তের উপকেন্দ্রের x-স্থানাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"1"},{"key":"b","text":"0"},{"key":"c","text":"4"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM2.6.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 1) and not exists (select 1 from questions x where x.body = $j$$y^2 = 4x$ পরাবৃত্তের উপকেন্দ্রের x-স্থানাঙ্ক কত?$j$ and x.source_note = 'engine:HM2.6.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$4a = 4 → a = 1।
উপকেন্দ্র (1, 0)।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** 4a = 4 → a = 1।
- **ঘ:** উপকেন্দ্র (a, 0)।

> পরাবৃত্তের যেকোনো বিন্দু থেকে উপকেন্দ্র ও দিকাক্ষের দূরত্ব সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$y^2 = 12x$ পরাবৃত্তের উপকেন্দ্রের x-স্থানাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"4"},{"key":"b","text":"12"},{"key":"c","text":"3"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM2.6.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 1) and not exists (select 1 from questions x where x.body = $j$$y^2 = 12x$ পরাবৃত্তের উপকেন্দ্রের x-স্থানাঙ্ক কত?$j$ and x.source_note = 'engine:HM2.6.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$4a = 12 → a = 3।
উপকেন্দ্র (3, 0)।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** 4a = 12 → a = 3।
- **ঘ:** উপকেন্দ্র (a, 0)।

> পরাবৃত্তের যেকোনো বিন্দু থেকে উপকেন্দ্র ও দিকাক্ষের দূরত্ব সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$y^2 = 20x$ পরাবৃত্তের উপকেন্দ্রের x-স্থানাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"10"},{"key":"b","text":"20"},{"key":"c","text":"5"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM2.6.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 1) and not exists (select 1 from questions x where x.body = $j$$y^2 = 20x$ পরাবৃত্তের উপকেন্দ্রের x-স্থানাঙ্ক কত?$j$ and x.source_note = 'engine:HM2.6.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$4a = 20 → a = 5।
উপকেন্দ্র (5, 0)।

অন্যগুলো কেন নয়:
- **ক:** উপকেন্দ্র (a, 0)।
- **খ:** 4a = 20 → a = 5।
- **ঘ:** A common slip value — recheck each step.

> পরাবৃত্তের যেকোনো বিন্দু থেকে উপকেন্দ্র ও দিকাক্ষের দূরত্ব সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$y^2 = 16x$ পরাবৃত্তের উপকেন্দ্রের x-স্থানাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"8"},{"key":"b","text":"4"},{"key":"c","text":"2"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:HM2.6.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 1) and not exists (select 1 from questions x where x.body = $j$$y^2 = 16x$ পরাবৃত্তের উপকেন্দ্রের x-স্থানাঙ্ক কত?$j$ and x.source_note = 'engine:HM2.6.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$4a = 16 → a = 4।
উপকেন্দ্র (4, 0)।

অন্যগুলো কেন নয়:
- **ক:** উপকেন্দ্র (a, 0)।
- **গ:** A common slip value — recheck each step.
- **ঘ:** 4a = 16 → a = 4।

> পরাবৃত্তের যেকোনো বিন্দু থেকে উপকেন্দ্র ও দিকাক্ষের দূরত্ব সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$y^2 = 4x$ পরাবৃত্তের উপকেন্দ্রের x-স্থানাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"2"},{"key":"b","text":"4"},{"key":"c","text":"0"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM2.6.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 1) and not exists (select 1 from questions x where x.body = $j$$y^2 = 4x$ পরাবৃত্তের উপকেন্দ্রের x-স্থানাঙ্ক কত?$j$ and x.source_note = 'engine:HM2.6.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$4a = 4 → a = 1।
উপকেন্দ্র (1, 0)।

অন্যগুলো কেন নয়:
- **ক:** উপকেন্দ্র (a, 0)।
- **খ:** 4a = 4 → a = 1।
- **গ:** A common slip value — recheck each step.

> পরাবৃত্তের যেকোনো বিন্দু থেকে উপকেন্দ্র ও দিকাক্ষের দূরত্ব সমান।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.6.2.t001', pg_temp.tid('hmath2', 6, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.6.2.t001","topic":2,"level":2,"vars":{"a":{"set":[4,5,13,10]},"b":{"set":[3,4,12,6]}},"variants":[{"stems":["$\\frac{x^2}{{=a*a}} + \\frac{y^2}{{=b*b}} = 1$ উপবৃত্তের উৎকেন্দ্রিকতা কত?"],"answer":"sqrt(a*a-b*b)/a","format":"exact","positive":true,"distractors":[{"expr":"sqrt(a*a+b*b)/a","why":"উপবৃত্তে e² = 1 − b²/a²।"},{"expr":"b/a","why":"e = √(1 − b²/a²)।"},{"expr":"a/sqrt(a*a-b*b)","why":"উল্টো।"}],"solution":["e = √(1 − b²/a²) = √(1 − {=b*b}/{=a*a})।","= {=sqrt(a*a-b*b)/a|exact}।"]}],"concept":["উপবৃত্তে 0 < e < 1।"],"constraints":["a > b"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{25} + \frac{y^2}{16} = 1$ উপবৃত্তের উৎকেন্দ্রিকতা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{5}{3}$"},{"key":"b","text":"$\\frac{\\sqrt{41}}{5}$"},{"key":"c","text":"$\\frac{4}{5}$"},{"key":"d","text":"$\\frac{3}{5}$"}]$j$::jsonb, 'engine:HM2.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{25} + \frac{y^2}{16} = 1$ উপবৃত্তের উৎকেন্দ্রিকতা কত?$j$ and x.source_note = 'engine:HM2.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$e = √(1 − b²/a²) = √(1 − 16/25)।
= $\frac{3}{5}$।

অন্যগুলো কেন নয়:
- **ক:** উল্টো।
- **খ:** উপবৃত্তে e² = 1 − b²/a²।
- **গ:** e = √(1 − b²/a²)।

> উপবৃত্তে 0 < e < 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{169} + \frac{y^2}{16} = 1$ উপবৃত্তের উৎকেন্দ্রিকতা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{4}{13}$"},{"key":"b","text":"$\\frac{6\\sqrt{17}}{13}$"},{"key":"c","text":"$\\frac{13\\sqrt{17}}{51}$"},{"key":"d","text":"$\\frac{3\\sqrt{17}}{13}$"}]$j$::jsonb, 'engine:HM2.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{169} + \frac{y^2}{16} = 1$ উপবৃত্তের উৎকেন্দ্রিকতা কত?$j$ and x.source_note = 'engine:HM2.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$e = √(1 − b²/a²) = √(1 − 16/169)।
= $\frac{3\sqrt{17}}{13}$।

অন্যগুলো কেন নয়:
- **ক:** e = √(1 − b²/a²)।
- **খ:** A common slip value — recheck each step.
- **গ:** উল্টো।

> উপবৃত্তে 0 < e < 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{100} + \frac{y^2}{16} = 1$ উপবৃত্তের উৎকেন্দ্রিকতা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{\\sqrt{21}}{5}$"},{"key":"b","text":"$\\frac{5\\sqrt{21}}{21}$"},{"key":"c","text":"$\\frac{2}{5}$"},{"key":"d","text":"$\\frac{\\sqrt{29}}{5}$"}]$j$::jsonb, 'engine:HM2.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{100} + \frac{y^2}{16} = 1$ উপবৃত্তের উৎকেন্দ্রিকতা কত?$j$ and x.source_note = 'engine:HM2.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$e = √(1 − b²/a²) = √(1 − 16/100)।
= $\frac{\sqrt{21}}{5}$।

অন্যগুলো কেন নয়:
- **খ:** উল্টো।
- **গ:** e = √(1 − b²/a²)।
- **ঘ:** উপবৃত্তে e² = 1 − b²/a²।

> উপবৃত্তে 0 < e < 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{25} + \frac{y^2}{9} = 1$ উপবৃত্তের উৎকেন্দ্রিকতা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{5}{4}$"},{"key":"b","text":"$\\frac{3}{5}$"},{"key":"c","text":"$\\frac{\\sqrt{34}}{5}$"},{"key":"d","text":"$\\frac{4}{5}$"}]$j$::jsonb, 'engine:HM2.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{25} + \frac{y^2}{9} = 1$ উপবৃত্তের উৎকেন্দ্রিকতা কত?$j$ and x.source_note = 'engine:HM2.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$e = √(1 − b²/a²) = √(1 − 9/25)।
= $\frac{4}{5}$।

অন্যগুলো কেন নয়:
- **ক:** উল্টো।
- **খ:** e = √(1 − b²/a²)।
- **গ:** উপবৃত্তে e² = 1 − b²/a²।

> উপবৃত্তে 0 < e < 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{100} + \frac{y^2}{36} = 1$ উপবৃত্তের উৎকেন্দ্রিকতা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{3}{5}$"},{"key":"b","text":"$\\frac{\\sqrt{34}}{5}$"},{"key":"c","text":"$\\frac{5}{4}$"},{"key":"d","text":"$\\frac{4}{5}$"}]$j$::jsonb, 'engine:HM2.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{100} + \frac{y^2}{36} = 1$ উপবৃত্তের উৎকেন্দ্রিকতা কত?$j$ and x.source_note = 'engine:HM2.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$e = √(1 − b²/a²) = √(1 − 36/100)।
= $\frac{4}{5}$।

অন্যগুলো কেন নয়:
- **ক:** e = √(1 − b²/a²)।
- **খ:** উপবৃত্তে e² = 1 − b²/a²।
- **গ:** উল্টো।

> উপবৃত্তে 0 < e < 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{16} + \frac{y^2}{9} = 1$ উপবৃত্তের উৎকেন্দ্রিকতা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{3}{4}$"},{"key":"b","text":"$\\frac{4\\sqrt{7}}{7}$"},{"key":"c","text":"$\\frac{5}{4}$"},{"key":"d","text":"$\\frac{\\sqrt{7}}{4}$"}]$j$::jsonb, 'engine:HM2.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{16} + \frac{y^2}{9} = 1$ উপবৃত্তের উৎকেন্দ্রিকতা কত?$j$ and x.source_note = 'engine:HM2.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$e = √(1 − b²/a²) = √(1 − 9/16)।
= $\frac{\sqrt{7}}{4}$।

অন্যগুলো কেন নয়:
- **ক:** e = √(1 − b²/a²)।
- **খ:** উল্টো।
- **গ:** উপবৃত্তে e² = 1 − b²/a²।

> উপবৃত্তে 0 < e < 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{100} + \frac{y^2}{9} = 1$ উপবৃত্তের উৎকেন্দ্রিকতা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{\\sqrt{91}}{20}$"},{"key":"b","text":"$\\frac{3}{10}$"},{"key":"c","text":"$\\frac{\\sqrt{91}}{5}$"},{"key":"d","text":"$\\frac{\\sqrt{91}}{10}$"}]$j$::jsonb, 'engine:HM2.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{100} + \frac{y^2}{9} = 1$ উপবৃত্তের উৎকেন্দ্রিকতা কত?$j$ and x.source_note = 'engine:HM2.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$e = √(1 − b²/a²) = √(1 − 9/100)।
= $\frac{\sqrt{91}}{10}$।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** e = √(1 − b²/a²)।
- **গ:** A common slip value — recheck each step.

> উপবৃত্তে 0 < e < 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{169} + \frac{y^2}{9} = 1$ উপবৃত্তের উৎকেন্দ্রিকতা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{3}{13}$"},{"key":"b","text":"$\\frac{4\\sqrt{10}}{13}$"},{"key":"c","text":"$\\frac{13\\sqrt{10}}{40}$"},{"key":"d","text":"$\\frac{8\\sqrt{10}}{13}$"}]$j$::jsonb, 'engine:HM2.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{169} + \frac{y^2}{9} = 1$ উপবৃত্তের উৎকেন্দ্রিকতা কত?$j$ and x.source_note = 'engine:HM2.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$e = √(1 − b²/a²) = √(1 − 9/169)।
= $\frac{4\sqrt{10}}{13}$।

অন্যগুলো কেন নয়:
- **ক:** e = √(1 − b²/a²)।
- **গ:** উল্টো।
- **ঘ:** A common slip value — recheck each step.

> উপবৃত্তে 0 < e < 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{169} + \frac{y^2}{16} = 1$ উপবৃত্তের উৎকেন্দ্রিকতা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{3\\sqrt{17}}{13}$"},{"key":"b","text":"$\\frac{6\\sqrt{17}}{13}$"},{"key":"c","text":"$\\frac{4}{13}$"},{"key":"d","text":"$\\frac{13\\sqrt{17}}{51}$"}]$j$::jsonb, 'engine:HM2.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{169} + \frac{y^2}{16} = 1$ উপবৃত্তের উৎকেন্দ্রিকতা কত?$j$ and x.source_note = 'engine:HM2.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$e = √(1 − b²/a²) = √(1 − 16/169)।
= $\frac{3\sqrt{17}}{13}$।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** e = √(1 − b²/a²)।
- **ঘ:** উল্টো।

> উপবৃত্তে 0 < e < 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{169} + \frac{y^2}{16} = 1$ উপবৃত্তের উৎকেন্দ্রিকতা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{4}{13}$"},{"key":"b","text":"$\\frac{13\\sqrt{17}}{51}$"},{"key":"c","text":"$\\frac{6\\sqrt{17}}{13}$"},{"key":"d","text":"$\\frac{3\\sqrt{17}}{13}$"}]$j$::jsonb, 'engine:HM2.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{169} + \frac{y^2}{16} = 1$ উপবৃত্তের উৎকেন্দ্রিকতা কত?$j$ and x.source_note = 'engine:HM2.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$e = √(1 − b²/a²) = √(1 − 16/169)।
= $\frac{3\sqrt{17}}{13}$।

অন্যগুলো কেন নয়:
- **ক:** e = √(1 − b²/a²)।
- **খ:** উল্টো।
- **গ:** A common slip value — recheck each step.

> উপবৃত্তে 0 < e < 1।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.6.2.t002', pg_temp.tid('hmath2', 6, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.6.2.t002","topic":2,"level":2,"vars":{"a":{"set":[3,4,5,6]},"b":{"set":[2,3,4]}},"variants":[{"stems":["$\\frac{x^2}{{=a*a}} + \\frac{y^2}{{=b*b}} = 1$ উপবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?"],"answer":"2*b*b/a","format":"frac","positive":true,"distractors":[{"expr":"2*a*a/b","why":"2b²/a।"},{"expr":"b*b/a","why":"2 গুণ।"},{"expr":"2*b/a","why":"b² নিতে হবে।"}],"solution":["উপকেন্দ্রিক লম্ব = 2b²/a = 2 × {=b*b}/{a}।","= {=2*b*b/a|frac}।"]}],"concept":["বৃহদাক্ষ 2a, ক্ষুদ্রাক্ষ 2b।"],"constraints":["a > b"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{16} + \frac{y^2}{4} = 1$ উপবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"4"},{"key":"c","text":"1"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM2.6.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{16} + \frac{y^2}{4} = 1$ উপবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$উপকেন্দ্রিক লম্ব = 2b²/a = 2 × 4/4।
= 2।

অন্যগুলো কেন নয়:
- **ক:** 2b²/a।
- **খ:** A common slip value — recheck each step.
- **গ:** 2 গুণ।

> বৃহদাক্ষ 2a, ক্ষুদ্রাক্ষ 2b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{9} + \frac{y^2}{4} = 1$ উপবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{16}{3}$"},{"key":"b","text":"$\\frac{8}{3}$"},{"key":"c","text":"9"},{"key":"d","text":"$\\frac{4}{3}$"}]$j$::jsonb, 'engine:HM2.6.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{9} + \frac{y^2}{4} = 1$ উপবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$উপকেন্দ্রিক লম্ব = 2b²/a = 2 × 4/3।
= $\frac{8}{3}$।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** 2b²/a।
- **ঘ:** 2 গুণ।

> বৃহদাক্ষ 2a, ক্ষুদ্রাক্ষ 2b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{25} + \frac{y^2}{4} = 1$ উপবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{4}{5}$"},{"key":"b","text":"$\\frac{8}{5}$"},{"key":"c","text":"$\\frac{16}{5}$"},{"key":"d","text":"25"}]$j$::jsonb, 'engine:HM2.6.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{25} + \frac{y^2}{4} = 1$ উপবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$উপকেন্দ্রিক লম্ব = 2b²/a = 2 × 4/5।
= $\frac{8}{5}$।

অন্যগুলো কেন নয়:
- **ক:** 2 গুণ।
- **গ:** A common slip value — recheck each step.
- **ঘ:** 2b²/a।

> বৃহদাক্ষ 2a, ক্ষুদ্রাক্ষ 2b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{25} + \frac{y^2}{9} = 1$ উপবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{6}{5}$"},{"key":"b","text":"$\\frac{9}{5}$"},{"key":"c","text":"$\\frac{50}{3}$"},{"key":"d","text":"$\\frac{18}{5}$"}]$j$::jsonb, 'engine:HM2.6.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{25} + \frac{y^2}{9} = 1$ উপবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$উপকেন্দ্রিক লম্ব = 2b²/a = 2 × 9/5।
= $\frac{18}{5}$।

অন্যগুলো কেন নয়:
- **ক:** b² নিতে হবে।
- **খ:** 2 গুণ।
- **গ:** 2b²/a।

> বৃহদাক্ষ 2a, ক্ষুদ্রাক্ষ 2b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{25} + \frac{y^2}{9} = 1$ উপবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{50}{3}$"},{"key":"b","text":"$\\frac{9}{5}$"},{"key":"c","text":"$\\frac{18}{5}$"},{"key":"d","text":"$\\frac{6}{5}$"}]$j$::jsonb, 'engine:HM2.6.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{25} + \frac{y^2}{9} = 1$ উপবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$উপকেন্দ্রিক লম্ব = 2b²/a = 2 × 9/5।
= $\frac{18}{5}$।

অন্যগুলো কেন নয়:
- **ক:** 2b²/a।
- **খ:** 2 গুণ।
- **ঘ:** b² নিতে হবে।

> বৃহদাক্ষ 2a, ক্ষুদ্রাক্ষ 2b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{16} + \frac{y^2}{9} = 1$ উপবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{9}{2}$"},{"key":"b","text":"$\\frac{9}{4}$"},{"key":"c","text":"$\\frac{32}{3}$"},{"key":"d","text":"$\\frac{3}{2}$"}]$j$::jsonb, 'engine:HM2.6.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{16} + \frac{y^2}{9} = 1$ উপবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$উপকেন্দ্রিক লম্ব = 2b²/a = 2 × 9/4।
= $\frac{9}{2}$।

অন্যগুলো কেন নয়:
- **খ:** 2 গুণ।
- **গ:** 2b²/a।
- **ঘ:** b² নিতে হবে।

> বৃহদাক্ষ 2a, ক্ষুদ্রাক্ষ 2b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{25} + \frac{y^2}{9} = 1$ উপবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{9}{5}$"},{"key":"b","text":"$\\frac{6}{5}$"},{"key":"c","text":"$\\frac{18}{5}$"},{"key":"d","text":"$\\frac{50}{3}$"}]$j$::jsonb, 'engine:HM2.6.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{25} + \frac{y^2}{9} = 1$ উপবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$উপকেন্দ্রিক লম্ব = 2b²/a = 2 × 9/5।
= $\frac{18}{5}$।

অন্যগুলো কেন নয়:
- **ক:** 2 গুণ।
- **খ:** b² নিতে হবে।
- **ঘ:** 2b²/a।

> বৃহদাক্ষ 2a, ক্ষুদ্রাক্ষ 2b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{25} + \frac{y^2}{4} = 1$ উপবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{16}{5}$"},{"key":"b","text":"$\\frac{4}{5}$"},{"key":"c","text":"25"},{"key":"d","text":"$\\frac{8}{5}$"}]$j$::jsonb, 'engine:HM2.6.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{25} + \frac{y^2}{4} = 1$ উপবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$উপকেন্দ্রিক লম্ব = 2b²/a = 2 × 4/5।
= $\frac{8}{5}$।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** 2 গুণ।
- **গ:** 2b²/a।

> বৃহদাক্ষ 2a, ক্ষুদ্রাক্ষ 2b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{25} + \frac{y^2}{9} = 1$ উপবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{50}{3}$"},{"key":"b","text":"$\\frac{6}{5}$"},{"key":"c","text":"$\\frac{9}{5}$"},{"key":"d","text":"$\\frac{18}{5}$"}]$j$::jsonb, 'engine:HM2.6.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{25} + \frac{y^2}{9} = 1$ উপবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$উপকেন্দ্রিক লম্ব = 2b²/a = 2 × 9/5।
= $\frac{18}{5}$।

অন্যগুলো কেন নয়:
- **ক:** 2b²/a।
- **খ:** b² নিতে হবে।
- **গ:** 2 গুণ।

> বৃহদাক্ষ 2a, ক্ষুদ্রাক্ষ 2b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{25} + \frac{y^2}{16} = 1$ উপবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{25}{2}$"},{"key":"b","text":"$\\frac{8}{5}$"},{"key":"c","text":"$\\frac{32}{5}$"},{"key":"d","text":"$\\frac{16}{5}$"}]$j$::jsonb, 'engine:HM2.6.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{25} + \frac{y^2}{16} = 1$ উপবৃত্তের উপকেন্দ্রিক লম্বের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$উপকেন্দ্রিক লম্ব = 2b²/a = 2 × 16/5।
= $\frac{32}{5}$।

অন্যগুলো কেন নয়:
- **ক:** 2b²/a।
- **খ:** b² নিতে হবে।
- **ঘ:** 2 গুণ।

> বৃহদাক্ষ 2a, ক্ষুদ্রাক্ষ 2b।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.6.3.t001', pg_temp.tid('hmath2', 6, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.6.3.t001","topic":3,"level":2,"vars":{"a":{"set":[3,4,5]},"b":{"set":[4,3,12]}},"variants":[{"stems":["$\\frac{x^2}{{=a*a}} - \\frac{y^2}{{=b*b}} = 1$ অধিবৃত্তের উৎকেন্দ্রিকতা কত?"],"answer":"sqrt(a*a+b*b)/a","format":"exact","positive":true,"distractors":[{"expr":"sqrt(a*a-b*b)/a","why":"অধিবৃত্তে e² = 1 + b²/a²।"},{"expr":"b/a","why":"e = √(1 + b²/a²)।"},{"expr":"a/sqrt(a*a+b*b)","why":"e > 1।"}],"solution":["e = √(1 + b²/a²) = √(1 + {=b*b}/{=a*a})।","= {=sqrt(a*a+b*b)/a|exact}।"]}],"concept":["অধিবৃত্তে e > 1; সমপরাবৃত্তে (a = b) e = √2।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{9} - \frac{y^2}{144} = 1$ অধিবৃত্তের উৎকেন্দ্রিকতা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\sqrt{17}$"},{"key":"b","text":"$\\frac{\\sqrt{17}}{17}$"},{"key":"c","text":"$2\\sqrt{17}$"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM2.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 3) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{9} - \frac{y^2}{144} = 1$ অধিবৃত্তের উৎকেন্দ্রিকতা কত?$j$ and x.source_note = 'engine:HM2.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$e = √(1 + b²/a²) = √(1 + 144/9)।
= $\sqrt{17}$।

অন্যগুলো কেন নয়:
- **খ:** e > 1।
- **গ:** A common slip value — recheck each step.
- **ঘ:** e = √(1 + b²/a²)।

> অধিবৃত্তে e > 1; সমপরাবৃত্তে (a = b) e = √2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{25} - \frac{y^2}{16} = 1$ অধিবৃত্তের উৎকেন্দ্রিকতা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{\\sqrt{41}}{5}$"},{"key":"b","text":"$\\frac{4}{5}$"},{"key":"c","text":"$\\frac{5\\sqrt{41}}{41}$"},{"key":"d","text":"$\\frac{3}{5}$"}]$j$::jsonb, 'engine:HM2.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 3) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{25} - \frac{y^2}{16} = 1$ অধিবৃত্তের উৎকেন্দ্রিকতা কত?$j$ and x.source_note = 'engine:HM2.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$e = √(1 + b²/a²) = √(1 + 16/25)।
= $\frac{\sqrt{41}}{5}$।

অন্যগুলো কেন নয়:
- **খ:** e = √(1 + b²/a²)।
- **গ:** e > 1।
- **ঘ:** অধিবৃত্তে e² = 1 + b²/a²।

> অধিবৃত্তে e > 1; সমপরাবৃত্তে (a = b) e = √2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{9} - \frac{y^2}{9} = 1$ অধিবৃত্তের উৎকেন্দ্রিকতা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\sqrt{2}$"},{"key":"b","text":"1"},{"key":"c","text":"$\\frac{\\sqrt{2}}{2}$"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:HM2.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 3) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{9} - \frac{y^2}{9} = 1$ অধিবৃত্তের উৎকেন্দ্রিকতা কত?$j$ and x.source_note = 'engine:HM2.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$e = √(1 + b²/a²) = √(1 + 9/9)।
= $\sqrt{2}$।

অন্যগুলো কেন নয়:
- **খ:** e = √(1 + b²/a²)।
- **গ:** e > 1।
- **ঘ:** অধিবৃত্তে e² = 1 + b²/a²।

> অধিবৃত্তে e > 1; সমপরাবৃত্তে (a = b) e = √2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{25} - \frac{y^2}{16} = 1$ অধিবৃত্তের উৎকেন্দ্রিকতা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{4}{5}$"},{"key":"b","text":"$\\frac{3}{5}$"},{"key":"c","text":"$\\frac{5\\sqrt{41}}{41}$"},{"key":"d","text":"$\\frac{\\sqrt{41}}{5}$"}]$j$::jsonb, 'engine:HM2.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 3) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{25} - \frac{y^2}{16} = 1$ অধিবৃত্তের উৎকেন্দ্রিকতা কত?$j$ and x.source_note = 'engine:HM2.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$e = √(1 + b²/a²) = √(1 + 16/25)।
= $\frac{\sqrt{41}}{5}$।

অন্যগুলো কেন নয়:
- **ক:** e = √(1 + b²/a²)।
- **খ:** অধিবৃত্তে e² = 1 + b²/a²।
- **গ:** e > 1।

> অধিবৃত্তে e > 1; সমপরাবৃত্তে (a = b) e = √2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{16} - \frac{y^2}{16} = 1$ অধিবৃত্তের উৎকেন্দ্রিকতা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{\\sqrt{2}}{2}$"},{"key":"b","text":"$\\sqrt{2}$"},{"key":"c","text":"0"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM2.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 3) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{16} - \frac{y^2}{16} = 1$ অধিবৃত্তের উৎকেন্দ্রিকতা কত?$j$ and x.source_note = 'engine:HM2.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$e = √(1 + b²/a²) = √(1 + 16/16)।
= $\sqrt{2}$।

অন্যগুলো কেন নয়:
- **ক:** e > 1।
- **গ:** অধিবৃত্তে e² = 1 + b²/a²।
- **ঘ:** e = √(1 + b²/a²)।

> অধিবৃত্তে e > 1; সমপরাবৃত্তে (a = b) e = √2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{16} - \frac{y^2}{16} = 1$ অধিবৃত্তের উৎকেন্দ্রিকতা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0"},{"key":"b","text":"$\\frac{\\sqrt{2}}{2}$"},{"key":"c","text":"1"},{"key":"d","text":"$\\sqrt{2}$"}]$j$::jsonb, 'engine:HM2.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 3) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{16} - \frac{y^2}{16} = 1$ অধিবৃত্তের উৎকেন্দ্রিকতা কত?$j$ and x.source_note = 'engine:HM2.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$e = √(1 + b²/a²) = √(1 + 16/16)।
= $\sqrt{2}$।

অন্যগুলো কেন নয়:
- **ক:** অধিবৃত্তে e² = 1 + b²/a²।
- **খ:** e > 1।
- **গ:** e = √(1 + b²/a²)।

> অধিবৃত্তে e > 1; সমপরাবৃত্তে (a = b) e = √2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{9} - \frac{y^2}{9} = 1$ অধিবৃত্তের উৎকেন্দ্রিকতা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{\\sqrt{2}}{2}$"},{"key":"b","text":"1"},{"key":"c","text":"0"},{"key":"d","text":"$\\sqrt{2}$"}]$j$::jsonb, 'engine:HM2.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 3) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{9} - \frac{y^2}{9} = 1$ অধিবৃত্তের উৎকেন্দ্রিকতা কত?$j$ and x.source_note = 'engine:HM2.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$e = √(1 + b²/a²) = √(1 + 9/9)।
= $\sqrt{2}$।

অন্যগুলো কেন নয়:
- **ক:** e > 1।
- **খ:** e = √(1 + b²/a²)।
- **গ:** অধিবৃত্তে e² = 1 + b²/a²।

> অধিবৃত্তে e > 1; সমপরাবৃত্তে (a = b) e = √2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{25} - \frac{y^2}{16} = 1$ অধিবৃত্তের উৎকেন্দ্রিকতা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{\\sqrt{41}}{5}$"},{"key":"b","text":"$\\frac{5\\sqrt{41}}{41}$"},{"key":"c","text":"$\\frac{4}{5}$"},{"key":"d","text":"$\\frac{3}{5}$"}]$j$::jsonb, 'engine:HM2.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 3) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{25} - \frac{y^2}{16} = 1$ অধিবৃত্তের উৎকেন্দ্রিকতা কত?$j$ and x.source_note = 'engine:HM2.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$e = √(1 + b²/a²) = √(1 + 16/25)।
= $\frac{\sqrt{41}}{5}$।

অন্যগুলো কেন নয়:
- **খ:** e > 1।
- **গ:** e = √(1 + b²/a²)।
- **ঘ:** অধিবৃত্তে e² = 1 + b²/a²।

> অধিবৃত্তে e > 1; সমপরাবৃত্তে (a = b) e = √2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{16} - \frac{y^2}{16} = 1$ অধিবৃত্তের উৎকেন্দ্রিকতা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"$\\sqrt{2}$"},{"key":"c","text":"0"},{"key":"d","text":"$\\frac{\\sqrt{2}}{2}$"}]$j$::jsonb, 'engine:HM2.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 3) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{16} - \frac{y^2}{16} = 1$ অধিবৃত্তের উৎকেন্দ্রিকতা কত?$j$ and x.source_note = 'engine:HM2.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$e = √(1 + b²/a²) = √(1 + 16/16)।
= $\sqrt{2}$।

অন্যগুলো কেন নয়:
- **ক:** e = √(1 + b²/a²)।
- **গ:** অধিবৃত্তে e² = 1 + b²/a²।
- **ঘ:** e > 1।

> অধিবৃত্তে e > 1; সমপরাবৃত্তে (a = b) e = √2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{x^2}{25} - \frac{y^2}{144} = 1$ অধিবৃত্তের উৎকেন্দ্রিকতা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{5}{13}$"},{"key":"b","text":"$\\frac{13}{5}$"},{"key":"c","text":"$\\frac{12}{5}$"},{"key":"d","text":"$\\frac{26}{5}$"}]$j$::jsonb, 'engine:HM2.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 3) and not exists (select 1 from questions x where x.body = $j$$\frac{x^2}{25} - \frac{y^2}{144} = 1$ অধিবৃত্তের উৎকেন্দ্রিকতা কত?$j$ and x.source_note = 'engine:HM2.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$e = √(1 + b²/a²) = √(1 + 144/25)।
= $\frac{13}{5}$।

অন্যগুলো কেন নয়:
- **ক:** e > 1।
- **গ:** e = √(1 + b²/a²)।
- **ঘ:** A common slip value — recheck each step.

> অধিবৃত্তে e > 1; সমপরাবৃত্তে (a = b) e = √2।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.6.2.t003', pg_temp.tid('hmath2', 6, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.6.2.t003","topic":2,"level":2,"vars":{"a":{"set":[5,10,13]},"e":{"set":[3,4]}},"variants":[{"stems":["একটি উপবৃত্তের বৃহদাক্ষের দৈর্ঘ্য {=2*a} এবং উপকেন্দ্রদ্বয়ের দূরত্ব {=2*a*e/5}। ক্ষুদ্রাক্ষের দৈর্ঘ্য কত?"],"answer":"2*sqrt(a*a - (a*e/5)^2)","format":"surd","positive":true,"distractors":[{"expr":"2*sqrt(a*a + (a*e/5)^2)","why":"b² = a² − c²।"},{"expr":"sqrt(a*a - (a*e/5)^2)","why":"দৈর্ঘ্য 2b।"},{"expr":"2*(a - a*e/5)","why":"বর্গ ব্যবহার করো।"}],"solution":["a = {a}, c = {=a*e/5}; b² = a² − c² = {=a*a-(a*e/5)^2}।","ক্ষুদ্রাক্ষ = 2b = {=2*sqrt(a*a-(a*e/5)^2)|surd}।"]}],"concept":["উপবৃত্তে c² = a² − b², যেখানে c = ae।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি উপবৃত্তের বৃহদাক্ষের দৈর্ঘ্য 26 এবং উপকেন্দ্রদ্বয়ের দূরত্ব 15.6। ক্ষুদ্রাক্ষের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{109}{5}$"},{"key":"b","text":"$\\frac{208}{5}$"},{"key":"c","text":"$\\frac{52}{5}$"},{"key":"d","text":"$\\frac{104}{5}$"}]$j$::jsonb, 'engine:HM2.6.2.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$একটি উপবৃত্তের বৃহদাক্ষের দৈর্ঘ্য 26 এবং উপকেন্দ্রদ্বয়ের দূরত্ব 15.6। ক্ষুদ্রাক্ষের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a = 13, c = 7.8; b² = a² − c² = 108.16।
ক্ষুদ্রাক্ষ = 2b = $\frac{104}{5}$।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **গ:** দৈর্ঘ্য 2b।

> উপবৃত্তে c² = a² − b², যেখানে c = ae।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি উপবৃত্তের বৃহদাক্ষের দৈর্ঘ্য 10 এবং উপকেন্দ্রদ্বয়ের দূরত্ব 8। ক্ষুদ্রাক্ষের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12"},{"key":"b","text":"3"},{"key":"c","text":"6"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM2.6.2.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$একটি উপবৃত্তের বৃহদাক্ষের দৈর্ঘ্য 10 এবং উপকেন্দ্রদ্বয়ের দূরত্ব 8। ক্ষুদ্রাক্ষের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$a = 5, c = 4; b² = a² − c² = 9।
ক্ষুদ্রাক্ষ = 2b = 6।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** দৈর্ঘ্য 2b।
- **ঘ:** বর্গ ব্যবহার করো।

> উপবৃত্তে c² = a² − b², যেখানে c = ae।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি উপবৃত্তের বৃহদাক্ষের দৈর্ঘ্য 20 এবং উপকেন্দ্রদ্বয়ের দূরত্ব 16। ক্ষুদ্রাক্ষের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"6"},{"key":"c","text":"24"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:HM2.6.2.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$একটি উপবৃত্তের বৃহদাক্ষের দৈর্ঘ্য 20 এবং উপকেন্দ্রদ্বয়ের দূরত্ব 16। ক্ষুদ্রাক্ষের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a = 10, c = 8; b² = a² − c² = 36।
ক্ষুদ্রাক্ষ = 2b = 12।

অন্যগুলো কেন নয়:
- **ক:** বর্গ ব্যবহার করো।
- **খ:** দৈর্ঘ্য 2b।
- **গ:** A common slip value — recheck each step.

> উপবৃত্তে c² = a² − b², যেখানে c = ae।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি উপবৃত্তের বৃহদাক্ষের দৈর্ঘ্য 20 এবং উপকেন্দ্রদ্বয়ের দূরত্ব 16। ক্ষুদ্রাক্ষের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"24"},{"key":"b","text":"6"},{"key":"c","text":"12"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM2.6.2.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$একটি উপবৃত্তের বৃহদাক্ষের দৈর্ঘ্য 20 এবং উপকেন্দ্রদ্বয়ের দূরত্ব 16। ক্ষুদ্রাক্ষের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$a = 10, c = 8; b² = a² − c² = 36।
ক্ষুদ্রাক্ষ = 2b = 12।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** দৈর্ঘ্য 2b।
- **ঘ:** বর্গ ব্যবহার করো।

> উপবৃত্তে c² = a² − b², যেখানে c = ae।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি উপবৃত্তের বৃহদাক্ষের দৈর্ঘ্য 26 এবং উপকেন্দ্রদ্বয়ের দূরত্ব 20.8। ক্ষুদ্রাক্ষের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{78}{5}$"},{"key":"b","text":"$\\frac{39}{5}$"},{"key":"c","text":"$\\frac{26}{5}$"},{"key":"d","text":"$\\frac{156}{5}$"}]$j$::jsonb, 'engine:HM2.6.2.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$একটি উপবৃত্তের বৃহদাক্ষের দৈর্ঘ্য 26 এবং উপকেন্দ্রদ্বয়ের দূরত্ব 20.8। ক্ষুদ্রাক্ষের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a = 13, c = 10.4; b² = a² − c² = 60.84।
ক্ষুদ্রাক্ষ = 2b = $\frac{78}{5}$।

অন্যগুলো কেন নয়:
- **খ:** দৈর্ঘ্য 2b।
- **গ:** বর্গ ব্যবহার করো।
- **ঘ:** A common slip value — recheck each step.

> উপবৃত্তে c² = a² − b², যেখানে c = ae।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি উপবৃত্তের বৃহদাক্ষের দৈর্ঘ্য 26 এবং উপকেন্দ্রদ্বয়ের দূরত্ব 20.8। ক্ষুদ্রাক্ষের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{78}{5}$"},{"key":"b","text":"$\\frac{156}{5}$"},{"key":"c","text":"$\\frac{26}{5}$"},{"key":"d","text":"$\\frac{39}{5}$"}]$j$::jsonb, 'engine:HM2.6.2.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$একটি উপবৃত্তের বৃহদাক্ষের দৈর্ঘ্য 26 এবং উপকেন্দ্রদ্বয়ের দূরত্ব 20.8। ক্ষুদ্রাক্ষের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a = 13, c = 10.4; b² = a² − c² = 60.84।
ক্ষুদ্রাক্ষ = 2b = $\frac{78}{5}$।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** বর্গ ব্যবহার করো।
- **ঘ:** দৈর্ঘ্য 2b।

> উপবৃত্তে c² = a² − b², যেখানে c = ae।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি উপবৃত্তের বৃহদাক্ষের দৈর্ঘ্য 10 এবং উপকেন্দ্রদ্বয়ের দূরত্ব 6। ক্ষুদ্রাক্ষের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"4"},{"key":"c","text":"9"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HM2.6.2.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$একটি উপবৃত্তের বৃহদাক্ষের দৈর্ঘ্য 10 এবং উপকেন্দ্রদ্বয়ের দূরত্ব 6। ক্ষুদ্রাক্ষের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a = 5, c = 3; b² = a² − c² = 16।
ক্ষুদ্রাক্ষ = 2b = 8।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** দৈর্ঘ্য 2b।
- **গ:** A common slip value — recheck each step.

> উপবৃত্তে c² = a² − b², যেখানে c = ae।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি উপবৃত্তের বৃহদাক্ষের দৈর্ঘ্য 26 এবং উপকেন্দ্রদ্বয়ের দূরত্ব 20.8। ক্ষুদ্রাক্ষের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{26}{5}$"},{"key":"b","text":"$\\frac{39}{5}$"},{"key":"c","text":"$\\frac{156}{5}$"},{"key":"d","text":"$\\frac{78}{5}$"}]$j$::jsonb, 'engine:HM2.6.2.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$একটি উপবৃত্তের বৃহদাক্ষের দৈর্ঘ্য 26 এবং উপকেন্দ্রদ্বয়ের দূরত্ব 20.8। ক্ষুদ্রাক্ষের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a = 13, c = 10.4; b² = a² − c² = 60.84।
ক্ষুদ্রাক্ষ = 2b = $\frac{78}{5}$।

অন্যগুলো কেন নয়:
- **ক:** বর্গ ব্যবহার করো।
- **খ:** দৈর্ঘ্য 2b।
- **গ:** A common slip value — recheck each step.

> উপবৃত্তে c² = a² − b², যেখানে c = ae।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি উপবৃত্তের বৃহদাক্ষের দৈর্ঘ্য 20 এবং উপকেন্দ্রদ্বয়ের দূরত্ব 16। ক্ষুদ্রাক্ষের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"4"},{"key":"c","text":"12"},{"key":"d","text":"24"}]$j$::jsonb, 'engine:HM2.6.2.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$একটি উপবৃত্তের বৃহদাক্ষের দৈর্ঘ্য 20 এবং উপকেন্দ্রদ্বয়ের দূরত্ব 16। ক্ষুদ্রাক্ষের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$a = 10, c = 8; b² = a² − c² = 36।
ক্ষুদ্রাক্ষ = 2b = 12।

অন্যগুলো কেন নয়:
- **ক:** দৈর্ঘ্য 2b।
- **খ:** বর্গ ব্যবহার করো।
- **ঘ:** A common slip value — recheck each step.

> উপবৃত্তে c² = a² − b², যেখানে c = ae।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি উপবৃত্তের বৃহদাক্ষের দৈর্ঘ্য 10 এবং উপকেন্দ্রদ্বয়ের দূরত্ব 6। ক্ষুদ্রাক্ষের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9"},{"key":"b","text":"8"},{"key":"c","text":"16"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM2.6.2.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 2) and not exists (select 1 from questions x where x.body = $j$একটি উপবৃত্তের বৃহদাক্ষের দৈর্ঘ্য 10 এবং উপকেন্দ্রদ্বয়ের দূরত্ব 6। ক্ষুদ্রাক্ষের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HM2.6.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a = 5, c = 3; b² = a² − c² = 16।
ক্ষুদ্রাক্ষ = 2b = 8।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** দৈর্ঘ্য 2b।

> উপবৃত্তে c² = a² − b², যেখানে c = ae।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.6.4.t001', pg_temp.tid('hmath2', 6, 4), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HM2.6.4.t001","topic":4,"level":1,"vars":{"z":{"set":[1]}},"contexts":[{"e":"x^2 + 4y^2 = 4","v":"উপবৃত্ত","w1":"অধিবৃত্ত","w2":"পরাবৃত্ত","w3":"বৃত্ত"},{"e":"x^2 - y^2 = 9","v":"অধিবৃত্ত (সমপরাবৃত্ত)","w1":"উপবৃত্ত","w2":"বৃত্ত","w3":"পরাবৃত্ত"},{"e":"y^2 = 8x","v":"পরাবৃত্ত","w1":"উপবৃত্ত","w2":"অধিবৃত্ত","w3":"বৃত্ত"},{"e":"3x^2 + 3y^2 = 12","v":"বৃত্ত","w1":"উপবৃত্ত","w2":"অধিবৃত্ত","w3":"পরাবৃত্ত"},{"e":"x^2 = -12y","v":"পরাবৃত্ত","w1":"অধিবৃত্ত","w2":"উপবৃত্ত","w3":"বৃত্ত"},{"e":"4x^2 - 9y^2 = 36","v":"অধিবৃত্ত","w1":"উপবৃত্ত","w2":"পরাবৃত্ত","w3":"বৃত্ত"}],"variants":[{"stems":["${e}$ সমীকরণটি কোন কনিক নির্দেশ করে?"],"answer_text":"{v}","distractors":[{"text":"{w1}","why":"x² ও y² এর সহগের চিহ্ন দেখো।"},{"text":"{w2}","why":"একটি চলকের শুধু প্রথম ঘাত থাকলে পরাবৃত্ত।"},{"text":"{w3}","why":"সহগ সমান হলে বৃত্ত।"}],"solution":["x² ও y² এর সহগ: একই চিহ্ন ও অসমান → উপবৃত্ত, সমান → বৃত্ত, বিপরীত চিহ্ন → অধিবৃত্ত; একটির বর্গ না থাকলে পরাবৃত্ত।","উত্তর: {v}।"]}],"concept":["উৎকেন্দ্রিকতা: বৃত্ত 0, উপবৃত্ত < 1, পরাবৃত্ত = 1, অধিবৃত্ত > 1।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$4x^2 - 9y^2 = 36$ সমীকরণটি কোন কনিক নির্দেশ করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"বৃত্ত"},{"key":"b","text":"অধিবৃত্ত"},{"key":"c","text":"উপবৃত্ত"},{"key":"d","text":"পরাবৃত্ত"}]$j$::jsonb, 'engine:HM2.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 4) and not exists (select 1 from questions x where x.body = $j$$4x^2 - 9y^2 = 36$ সমীকরণটি কোন কনিক নির্দেশ করে?$j$ and x.source_note = 'engine:HM2.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$x² ও y² এর সহগ: একই চিহ্ন ও অসমান → উপবৃত্ত, সমান → বৃত্ত, বিপরীত চিহ্ন → অধিবৃত্ত; একটির বর্গ না থাকলে পরাবৃত্ত।
উত্তর: অধিবৃত্ত।

অন্যগুলো কেন নয়:
- **ক:** সহগ সমান হলে বৃত্ত।
- **গ:** x² ও y² এর সহগের চিহ্ন দেখো।
- **ঘ:** একটি চলকের শুধু প্রথম ঘাত থাকলে পরাবৃত্ত।

> উৎকেন্দ্রিকতা: বৃত্ত 0, উপবৃত্ত < 1, পরাবৃত্ত = 1, অধিবৃত্ত > 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$3x^2 + 3y^2 = 12$ সমীকরণটি কোন কনিক নির্দেশ করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"অধিবৃত্ত"},{"key":"b","text":"পরাবৃত্ত"},{"key":"c","text":"উপবৃত্ত"},{"key":"d","text":"বৃত্ত"}]$j$::jsonb, 'engine:HM2.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 4) and not exists (select 1 from questions x where x.body = $j$$3x^2 + 3y^2 = 12$ সমীকরণটি কোন কনিক নির্দেশ করে?$j$ and x.source_note = 'engine:HM2.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$x² ও y² এর সহগ: একই চিহ্ন ও অসমান → উপবৃত্ত, সমান → বৃত্ত, বিপরীত চিহ্ন → অধিবৃত্ত; একটির বর্গ না থাকলে পরাবৃত্ত।
উত্তর: বৃত্ত।

অন্যগুলো কেন নয়:
- **ক:** একটি চলকের শুধু প্রথম ঘাত থাকলে পরাবৃত্ত।
- **খ:** সহগ সমান হলে বৃত্ত।
- **গ:** x² ও y² এর সহগের চিহ্ন দেখো।

> উৎকেন্দ্রিকতা: বৃত্ত 0, উপবৃত্ত < 1, পরাবৃত্ত = 1, অধিবৃত্ত > 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$3x^2 + 3y^2 = 12$ সমীকরণটি কোন কনিক নির্দেশ করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"বৃত্ত"},{"key":"b","text":"অধিবৃত্ত"},{"key":"c","text":"পরাবৃত্ত"},{"key":"d","text":"উপবৃত্ত"}]$j$::jsonb, 'engine:HM2.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 4) and not exists (select 1 from questions x where x.body = $j$$3x^2 + 3y^2 = 12$ সমীকরণটি কোন কনিক নির্দেশ করে?$j$ and x.source_note = 'engine:HM2.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$x² ও y² এর সহগ: একই চিহ্ন ও অসমান → উপবৃত্ত, সমান → বৃত্ত, বিপরীত চিহ্ন → অধিবৃত্ত; একটির বর্গ না থাকলে পরাবৃত্ত।
উত্তর: বৃত্ত।

অন্যগুলো কেন নয়:
- **খ:** একটি চলকের শুধু প্রথম ঘাত থাকলে পরাবৃত্ত।
- **গ:** সহগ সমান হলে বৃত্ত।
- **ঘ:** x² ও y² এর সহগের চিহ্ন দেখো।

> উৎকেন্দ্রিকতা: বৃত্ত 0, উপবৃত্ত < 1, পরাবৃত্ত = 1, অধিবৃত্ত > 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$4x^2 - 9y^2 = 36$ সমীকরণটি কোন কনিক নির্দেশ করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"উপবৃত্ত"},{"key":"b","text":"বৃত্ত"},{"key":"c","text":"অধিবৃত্ত"},{"key":"d","text":"পরাবৃত্ত"}]$j$::jsonb, 'engine:HM2.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 4) and not exists (select 1 from questions x where x.body = $j$$4x^2 - 9y^2 = 36$ সমীকরণটি কোন কনিক নির্দেশ করে?$j$ and x.source_note = 'engine:HM2.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$x² ও y² এর সহগ: একই চিহ্ন ও অসমান → উপবৃত্ত, সমান → বৃত্ত, বিপরীত চিহ্ন → অধিবৃত্ত; একটির বর্গ না থাকলে পরাবৃত্ত।
উত্তর: অধিবৃত্ত।

অন্যগুলো কেন নয়:
- **ক:** x² ও y² এর সহগের চিহ্ন দেখো।
- **খ:** সহগ সমান হলে বৃত্ত।
- **ঘ:** একটি চলকের শুধু প্রথম ঘাত থাকলে পরাবৃত্ত।

> উৎকেন্দ্রিকতা: বৃত্ত 0, উপবৃত্ত < 1, পরাবৃত্ত = 1, অধিবৃত্ত > 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 = -12y$ সমীকরণটি কোন কনিক নির্দেশ করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"উপবৃত্ত"},{"key":"b","text":"বৃত্ত"},{"key":"c","text":"অধিবৃত্ত"},{"key":"d","text":"পরাবৃত্ত"}]$j$::jsonb, 'engine:HM2.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 4) and not exists (select 1 from questions x where x.body = $j$$x^2 = -12y$ সমীকরণটি কোন কনিক নির্দেশ করে?$j$ and x.source_note = 'engine:HM2.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$x² ও y² এর সহগ: একই চিহ্ন ও অসমান → উপবৃত্ত, সমান → বৃত্ত, বিপরীত চিহ্ন → অধিবৃত্ত; একটির বর্গ না থাকলে পরাবৃত্ত।
উত্তর: পরাবৃত্ত।

অন্যগুলো কেন নয়:
- **ক:** একটি চলকের শুধু প্রথম ঘাত থাকলে পরাবৃত্ত।
- **খ:** সহগ সমান হলে বৃত্ত।
- **গ:** x² ও y² এর সহগের চিহ্ন দেখো।

> উৎকেন্দ্রিকতা: বৃত্ত 0, উপবৃত্ত < 1, পরাবৃত্ত = 1, অধিবৃত্ত > 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 = -12y$ সমীকরণটি কোন কনিক নির্দেশ করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"উপবৃত্ত"},{"key":"b","text":"পরাবৃত্ত"},{"key":"c","text":"বৃত্ত"},{"key":"d","text":"অধিবৃত্ত"}]$j$::jsonb, 'engine:HM2.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 4) and not exists (select 1 from questions x where x.body = $j$$x^2 = -12y$ সমীকরণটি কোন কনিক নির্দেশ করে?$j$ and x.source_note = 'engine:HM2.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$x² ও y² এর সহগ: একই চিহ্ন ও অসমান → উপবৃত্ত, সমান → বৃত্ত, বিপরীত চিহ্ন → অধিবৃত্ত; একটির বর্গ না থাকলে পরাবৃত্ত।
উত্তর: পরাবৃত্ত।

অন্যগুলো কেন নয়:
- **ক:** একটি চলকের শুধু প্রথম ঘাত থাকলে পরাবৃত্ত।
- **গ:** সহগ সমান হলে বৃত্ত।
- **ঘ:** x² ও y² এর সহগের চিহ্ন দেখো।

> উৎকেন্দ্রিকতা: বৃত্ত 0, উপবৃত্ত < 1, পরাবৃত্ত = 1, অধিবৃত্ত > 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$y^2 = 8x$ সমীকরণটি কোন কনিক নির্দেশ করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"উপবৃত্ত"},{"key":"b","text":"বৃত্ত"},{"key":"c","text":"অধিবৃত্ত"},{"key":"d","text":"পরাবৃত্ত"}]$j$::jsonb, 'engine:HM2.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 4) and not exists (select 1 from questions x where x.body = $j$$y^2 = 8x$ সমীকরণটি কোন কনিক নির্দেশ করে?$j$ and x.source_note = 'engine:HM2.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$x² ও y² এর সহগ: একই চিহ্ন ও অসমান → উপবৃত্ত, সমান → বৃত্ত, বিপরীত চিহ্ন → অধিবৃত্ত; একটির বর্গ না থাকলে পরাবৃত্ত।
উত্তর: পরাবৃত্ত।

অন্যগুলো কেন নয়:
- **ক:** x² ও y² এর সহগের চিহ্ন দেখো।
- **খ:** সহগ সমান হলে বৃত্ত।
- **গ:** একটি চলকের শুধু প্রথম ঘাত থাকলে পরাবৃত্ত।

> উৎকেন্দ্রিকতা: বৃত্ত 0, উপবৃত্ত < 1, পরাবৃত্ত = 1, অধিবৃত্ত > 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$4x^2 - 9y^2 = 36$ সমীকরণটি কোন কনিক নির্দেশ করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"পরাবৃত্ত"},{"key":"b","text":"বৃত্ত"},{"key":"c","text":"উপবৃত্ত"},{"key":"d","text":"অধিবৃত্ত"}]$j$::jsonb, 'engine:HM2.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 4) and not exists (select 1 from questions x where x.body = $j$$4x^2 - 9y^2 = 36$ সমীকরণটি কোন কনিক নির্দেশ করে?$j$ and x.source_note = 'engine:HM2.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$x² ও y² এর সহগ: একই চিহ্ন ও অসমান → উপবৃত্ত, সমান → বৃত্ত, বিপরীত চিহ্ন → অধিবৃত্ত; একটির বর্গ না থাকলে পরাবৃত্ত।
উত্তর: অধিবৃত্ত।

অন্যগুলো কেন নয়:
- **ক:** একটি চলকের শুধু প্রথম ঘাত থাকলে পরাবৃত্ত।
- **খ:** সহগ সমান হলে বৃত্ত।
- **গ:** x² ও y² এর সহগের চিহ্ন দেখো।

> উৎকেন্দ্রিকতা: বৃত্ত 0, উপবৃত্ত < 1, পরাবৃত্ত = 1, অধিবৃত্ত > 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 - y^2 = 9$ সমীকরণটি কোন কনিক নির্দেশ করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"উপবৃত্ত"},{"key":"b","text":"অধিবৃত্ত (সমপরাবৃত্ত)"},{"key":"c","text":"বৃত্ত"},{"key":"d","text":"পরাবৃত্ত"}]$j$::jsonb, 'engine:HM2.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 4) and not exists (select 1 from questions x where x.body = $j$$x^2 - y^2 = 9$ সমীকরণটি কোন কনিক নির্দেশ করে?$j$ and x.source_note = 'engine:HM2.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$x² ও y² এর সহগ: একই চিহ্ন ও অসমান → উপবৃত্ত, সমান → বৃত্ত, বিপরীত চিহ্ন → অধিবৃত্ত; একটির বর্গ না থাকলে পরাবৃত্ত।
উত্তর: অধিবৃত্ত (সমপরাবৃত্ত)।

অন্যগুলো কেন নয়:
- **ক:** x² ও y² এর সহগের চিহ্ন দেখো।
- **গ:** একটি চলকের শুধু প্রথম ঘাত থাকলে পরাবৃত্ত।
- **ঘ:** সহগ সমান হলে বৃত্ত।

> উৎকেন্দ্রিকতা: বৃত্ত 0, উপবৃত্ত < 1, পরাবৃত্ত = 1, অধিবৃত্ত > 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$y^2 = 8x$ সমীকরণটি কোন কনিক নির্দেশ করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"বৃত্ত"},{"key":"b","text":"অধিবৃত্ত"},{"key":"c","text":"পরাবৃত্ত"},{"key":"d","text":"উপবৃত্ত"}]$j$::jsonb, 'engine:HM2.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 4) and not exists (select 1 from questions x where x.body = $j$$y^2 = 8x$ সমীকরণটি কোন কনিক নির্দেশ করে?$j$ and x.source_note = 'engine:HM2.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$x² ও y² এর সহগ: একই চিহ্ন ও অসমান → উপবৃত্ত, সমান → বৃত্ত, বিপরীত চিহ্ন → অধিবৃত্ত; একটির বর্গ না থাকলে পরাবৃত্ত।
উত্তর: পরাবৃত্ত।

অন্যগুলো কেন নয়:
- **ক:** সহগ সমান হলে বৃত্ত।
- **খ:** একটি চলকের শুধু প্রথম ঘাত থাকলে পরাবৃত্ত।
- **ঘ:** x² ও y² এর সহগের চিহ্ন দেখো।

> উৎকেন্দ্রিকতা: বৃত্ত 0, উপবৃত্ত < 1, পরাবৃত্ত = 1, অধিবৃত্ত > 1।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.6.4.p001', pg_temp.tid('hmath2', 6, 4), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HM2.6.4.p001","topic":4,"level":2,"stems":{"pick_true":["কনিক সম্পর্কে কোনটি সঠিক?"],"pick_false":["কনিক সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"পরাবৃত্তের উৎকেন্দ্রিকতা 1।","why":"e = 1।"},{"text":"উপবৃত্তের যেকোনো বিন্দু থেকে উপকেন্দ্রদ্বয়ের দূরত্বের যোগফল 2a।","why":"সংজ্ঞাগত ধর্ম।"},{"text":"অধিবৃত্তের উপকেন্দ্রদ্বয় থেকে দূরত্বের অন্তর 2a।","why":"ধর্ম।"},{"text":"বৃত্তকে e = 0 এর উপবৃত্ত ধরা যায়।","why":"a = b।"}],"false":[{"text":"উপবৃত্তের উৎকেন্দ্রিকতা 1 এর বেশি।","why":"< 1।"},{"text":"পরাবৃত্তের দুটি উপকেন্দ্র আছে।","why":"একটি।"},{"text":"অধিবৃত্তের e < 1।","why":"> 1।"},{"text":"উপবৃত্তে b² = a² + c²।","why":"b² = a² − c²।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কনিক সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"উপবৃত্তের উৎকেন্দ্রিকতা 1 এর বেশি।"},{"key":"b","text":"উপবৃত্তের যেকোনো বিন্দু থেকে উপকেন্দ্রদ্বয়ের দূরত্বের যোগফল 2a।"},{"key":"c","text":"অধিবৃত্তের উপকেন্দ্রদ্বয় থেকে দূরত্বের অন্তর 2a।"},{"key":"d","text":"বৃত্তকে e = 0 এর উপবৃত্ত ধরা যায়।"}]$j$::jsonb, 'engine:HM2.6.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 4) and not exists (select 1 from questions x where x.body = $j$কনিক সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.6.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: < 1।

অন্যগুলো কেন নয়:
- **খ:** True: সংজ্ঞাগত ধর্ম।
- **গ:** True: ধর্ম।
- **ঘ:** True: a = b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কনিক সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বৃত্তকে e = 0 এর উপবৃত্ত ধরা যায়।"},{"key":"b","text":"অধিবৃত্তের উপকেন্দ্রদ্বয় থেকে দূরত্বের অন্তর 2a।"},{"key":"c","text":"উপবৃত্তের যেকোনো বিন্দু থেকে উপকেন্দ্রদ্বয়ের দূরত্বের যোগফল 2a।"},{"key":"d","text":"অধিবৃত্তের e < 1।"}]$j$::jsonb, 'engine:HM2.6.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 4) and not exists (select 1 from questions x where x.body = $j$কনিক সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.6.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: > 1।

অন্যগুলো কেন নয়:
- **ক:** True: a = b।
- **খ:** True: ধর্ম।
- **গ:** True: সংজ্ঞাগত ধর্ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কনিক সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"উপবৃত্তে b² = a² + c²।"},{"key":"b","text":"পরাবৃত্তের দুটি উপকেন্দ্র আছে।"},{"key":"c","text":"উপবৃত্তের উৎকেন্দ্রিকতা 1 এর বেশি।"},{"key":"d","text":"পরাবৃত্তের উৎকেন্দ্রিকতা 1।"}]$j$::jsonb, 'engine:HM2.6.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 4) and not exists (select 1 from questions x where x.body = $j$কনিক সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.6.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: e = 1।

অন্যগুলো কেন নয়:
- **ক:** False: b² = a² − c²।
- **খ:** False: একটি।
- **গ:** False: < 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কনিক সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"উপবৃত্তের যেকোনো বিন্দু থেকে উপকেন্দ্রদ্বয়ের দূরত্বের যোগফল 2a।"},{"key":"b","text":"অধিবৃত্তের উপকেন্দ্রদ্বয় থেকে দূরত্বের অন্তর 2a।"},{"key":"c","text":"বৃত্তকে e = 0 এর উপবৃত্ত ধরা যায়।"},{"key":"d","text":"পরাবৃত্তের দুটি উপকেন্দ্র আছে।"}]$j$::jsonb, 'engine:HM2.6.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 4) and not exists (select 1 from questions x where x.body = $j$কনিক সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.6.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: একটি।

অন্যগুলো কেন নয়:
- **ক:** True: সংজ্ঞাগত ধর্ম।
- **খ:** True: ধর্ম।
- **গ:** True: a = b।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কনিক সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"উপবৃত্তের উৎকেন্দ্রিকতা 1 এর বেশি।"},{"key":"b","text":"উপবৃত্তে b² = a² + c²।"},{"key":"c","text":"উপবৃত্তের যেকোনো বিন্দু থেকে উপকেন্দ্রদ্বয়ের দূরত্বের যোগফল 2a।"},{"key":"d","text":"অধিবৃত্তের e < 1।"}]$j$::jsonb, 'engine:HM2.6.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 4) and not exists (select 1 from questions x where x.body = $j$কনিক সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.6.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: সংজ্ঞাগত ধর্ম।

অন্যগুলো কেন নয়:
- **ক:** False: < 1।
- **খ:** False: b² = a² − c²।
- **ঘ:** False: > 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কনিক সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বৃত্তকে e = 0 এর উপবৃত্ত ধরা যায়।"},{"key":"b","text":"উপবৃত্তে b² = a² + c²।"},{"key":"c","text":"পরাবৃত্তের উৎকেন্দ্রিকতা 1।"},{"key":"d","text":"উপবৃত্তের যেকোনো বিন্দু থেকে উপকেন্দ্রদ্বয়ের দূরত্বের যোগফল 2a।"}]$j$::jsonb, 'engine:HM2.6.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 4) and not exists (select 1 from questions x where x.body = $j$কনিক সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.6.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: b² = a² − c²।

অন্যগুলো কেন নয়:
- **ক:** True: a = b।
- **গ:** True: e = 1।
- **ঘ:** True: সংজ্ঞাগত ধর্ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কনিক সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"উপবৃত্তে b² = a² + c²।"},{"key":"b","text":"অধিবৃত্তের উপকেন্দ্রদ্বয় থেকে দূরত্বের অন্তর 2a।"},{"key":"c","text":"উপবৃত্তের যেকোনো বিন্দু থেকে উপকেন্দ্রদ্বয়ের দূরত্বের যোগফল 2a।"},{"key":"d","text":"পরাবৃত্তের উৎকেন্দ্রিকতা 1।"}]$j$::jsonb, 'engine:HM2.6.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 4) and not exists (select 1 from questions x where x.body = $j$কনিক সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.6.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: b² = a² − c²।

অন্যগুলো কেন নয়:
- **খ:** True: ধর্ম।
- **গ:** True: সংজ্ঞাগত ধর্ম।
- **ঘ:** True: e = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কনিক সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"অধিবৃত্তের উপকেন্দ্রদ্বয় থেকে দূরত্বের অন্তর 2a।"},{"key":"b","text":"বৃত্তকে e = 0 এর উপবৃত্ত ধরা যায়।"},{"key":"c","text":"অধিবৃত্তের e < 1।"},{"key":"d","text":"পরাবৃত্তের উৎকেন্দ্রিকতা 1।"}]$j$::jsonb, 'engine:HM2.6.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 4) and not exists (select 1 from questions x where x.body = $j$কনিক সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.6.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: > 1।

অন্যগুলো কেন নয়:
- **ক:** True: ধর্ম।
- **খ:** True: a = b।
- **ঘ:** True: e = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কনিক সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"পরাবৃত্তের দুটি উপকেন্দ্র আছে।"},{"key":"b","text":"উপবৃত্তের উৎকেন্দ্রিকতা 1 এর বেশি।"},{"key":"c","text":"উপবৃত্তে b² = a² + c²।"},{"key":"d","text":"অধিবৃত্তের উপকেন্দ্রদ্বয় থেকে দূরত্বের অন্তর 2a।"}]$j$::jsonb, 'engine:HM2.6.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 4) and not exists (select 1 from questions x where x.body = $j$কনিক সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.6.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: ধর্ম।

অন্যগুলো কেন নয়:
- **ক:** False: একটি।
- **খ:** False: < 1।
- **গ:** False: b² = a² − c²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কনিক সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"উপবৃত্তের উৎকেন্দ্রিকতা 1 এর বেশি।"},{"key":"b","text":"বৃত্তকে e = 0 এর উপবৃত্ত ধরা যায়।"},{"key":"c","text":"পরাবৃত্তের দুটি উপকেন্দ্র আছে।"},{"key":"d","text":"উপবৃত্তে b² = a² + c²।"}]$j$::jsonb, 'engine:HM2.6.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 4) and not exists (select 1 from questions x where x.body = $j$কনিক সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.6.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: a = b।

অন্যগুলো কেন নয়:
- **ক:** False: < 1।
- **গ:** False: একটি।
- **ঘ:** False: b² = a² − c²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কনিক সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"পরাবৃত্তের দুটি উপকেন্দ্র আছে।"},{"key":"b","text":"অধিবৃত্তের e < 1।"},{"key":"c","text":"উপবৃত্তের উৎকেন্দ্রিকতা 1 এর বেশি।"},{"key":"d","text":"পরাবৃত্তের উৎকেন্দ্রিকতা 1।"}]$j$::jsonb, 'engine:HM2.6.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 4) and not exists (select 1 from questions x where x.body = $j$কনিক সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.6.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: e = 1।

অন্যগুলো কেন নয়:
- **ক:** False: একটি।
- **খ:** False: > 1।
- **গ:** False: < 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কনিক সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"অধিবৃত্তের e < 1।"},{"key":"b","text":"অধিবৃত্তের উপকেন্দ্রদ্বয় থেকে দূরত্বের অন্তর 2a।"},{"key":"c","text":"উপবৃত্তের যেকোনো বিন্দু থেকে উপকেন্দ্রদ্বয়ের দূরত্বের যোগফল 2a।"},{"key":"d","text":"পরাবৃত্তের উৎকেন্দ্রিকতা 1।"}]$j$::jsonb, 'engine:HM2.6.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 4) and not exists (select 1 from questions x where x.body = $j$কনিক সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.6.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: > 1।

অন্যগুলো কেন নয়:
- **খ:** True: ধর্ম।
- **গ:** True: সংজ্ঞাগত ধর্ম।
- **ঘ:** True: e = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কনিক সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"পরাবৃত্তের দুটি উপকেন্দ্র আছে।"},{"key":"b","text":"বৃত্তকে e = 0 এর উপবৃত্ত ধরা যায়।"},{"key":"c","text":"উপবৃত্তে b² = a² + c²।"},{"key":"d","text":"অধিবৃত্তের e < 1।"}]$j$::jsonb, 'engine:HM2.6.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 4) and not exists (select 1 from questions x where x.body = $j$কনিক সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.6.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: a = b।

অন্যগুলো কেন নয়:
- **ক:** False: একটি।
- **গ:** False: b² = a² − c²।
- **ঘ:** False: > 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কনিক সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"উপবৃত্তে b² = a² + c²।"},{"key":"b","text":"অধিবৃত্তের e < 1।"},{"key":"c","text":"উপবৃত্তের উৎকেন্দ্রিকতা 1 এর বেশি।"},{"key":"d","text":"বৃত্তকে e = 0 এর উপবৃত্ত ধরা যায়।"}]$j$::jsonb, 'engine:HM2.6.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 4) and not exists (select 1 from questions x where x.body = $j$কনিক সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.6.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: a = b।

অন্যগুলো কেন নয়:
- **ক:** False: b² = a² − c²।
- **খ:** False: > 1।
- **গ:** False: < 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কনিক সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"অধিবৃত্তের উপকেন্দ্রদ্বয় থেকে দূরত্বের অন্তর 2a।"},{"key":"b","text":"উপবৃত্তে b² = a² + c²।"},{"key":"c","text":"বৃত্তকে e = 0 এর উপবৃত্ত ধরা যায়।"},{"key":"d","text":"পরাবৃত্তের উৎকেন্দ্রিকতা 1।"}]$j$::jsonb, 'engine:HM2.6.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 4) and not exists (select 1 from questions x where x.body = $j$কনিক সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.6.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: b² = a² − c²।

অন্যগুলো কেন নয়:
- **ক:** True: ধর্ম।
- **গ:** True: a = b।
- **ঘ:** True: e = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কনিক সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"উপবৃত্তের যেকোনো বিন্দু থেকে উপকেন্দ্রদ্বয়ের দূরত্বের যোগফল 2a।"},{"key":"b","text":"উপবৃত্তে b² = a² + c²।"},{"key":"c","text":"বৃত্তকে e = 0 এর উপবৃত্ত ধরা যায়।"},{"key":"d","text":"অধিবৃত্তের উপকেন্দ্রদ্বয় থেকে দূরত্বের অন্তর 2a।"}]$j$::jsonb, 'engine:HM2.6.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 4) and not exists (select 1 from questions x where x.body = $j$কনিক সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.6.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: b² = a² − c²।

অন্যগুলো কেন নয়:
- **ক:** True: সংজ্ঞাগত ধর্ম।
- **গ:** True: a = b।
- **ঘ:** True: ধর্ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কনিক সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"উপবৃত্তে b² = a² + c²।"},{"key":"b","text":"অধিবৃত্তের উপকেন্দ্রদ্বয় থেকে দূরত্বের অন্তর 2a।"},{"key":"c","text":"অধিবৃত্তের e < 1।"},{"key":"d","text":"পরাবৃত্তের দুটি উপকেন্দ্র আছে।"}]$j$::jsonb, 'engine:HM2.6.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 4) and not exists (select 1 from questions x where x.body = $j$কনিক সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.6.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: ধর্ম।

অন্যগুলো কেন নয়:
- **ক:** False: b² = a² − c²।
- **গ:** False: > 1।
- **ঘ:** False: একটি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কনিক সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"উপবৃত্তের যেকোনো বিন্দু থেকে উপকেন্দ্রদ্বয়ের দূরত্বের যোগফল 2a।"},{"key":"b","text":"পরাবৃত্তের দুটি উপকেন্দ্র আছে।"},{"key":"c","text":"উপবৃত্তে b² = a² + c²।"},{"key":"d","text":"অধিবৃত্তের e < 1।"}]$j$::jsonb, 'engine:HM2.6.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 4) and not exists (select 1 from questions x where x.body = $j$কনিক সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.6.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: সংজ্ঞাগত ধর্ম।

অন্যগুলো কেন নয়:
- **খ:** False: একটি।
- **গ:** False: b² = a² − c²।
- **ঘ:** False: > 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কনিক সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"পরাবৃত্তের দুটি উপকেন্দ্র আছে।"},{"key":"b","text":"উপবৃত্তে b² = a² + c²।"},{"key":"c","text":"অধিবৃত্তের e < 1।"},{"key":"d","text":"অধিবৃত্তের উপকেন্দ্রদ্বয় থেকে দূরত্বের অন্তর 2a।"}]$j$::jsonb, 'engine:HM2.6.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 4) and not exists (select 1 from questions x where x.body = $j$কনিক সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.6.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: ধর্ম।

অন্যগুলো কেন নয়:
- **ক:** False: একটি।
- **খ:** False: b² = a² − c²।
- **গ:** False: > 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কনিক সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"পরাবৃত্তের উৎকেন্দ্রিকতা 1।"},{"key":"b","text":"উপবৃত্তের যেকোনো বিন্দু থেকে উপকেন্দ্রদ্বয়ের দূরত্বের যোগফল 2a।"},{"key":"c","text":"অধিবৃত্তের উপকেন্দ্রদ্বয় থেকে দূরত্বের অন্তর 2a।"},{"key":"d","text":"অধিবৃত্তের e < 1।"}]$j$::jsonb, 'engine:HM2.6.4.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 6, 4) and not exists (select 1 from questions x where x.body = $j$কনিক সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.6.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: > 1।

অন্যগুলো কেন নয়:
- **ক:** True: e = 1।
- **খ:** True: সংজ্ঞাগত ধর্ম।
- **গ:** True: ধর্ম।$j$ from q;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath2', 6, 1); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি পরাবৃত্তের শীর্ষবিন্দু মূলবিন্দুতে এবং উপকেন্দ্র (3, 0)। একটি গাড়ির হেডলাইটের প্রতিফলক এই আকৃতির।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি পরাবৃত্তের শীর্ষবিন্দু মূলবিন্দুতে এবং উপকেন্দ্র (3, 0)। একটি গাড়ির হেডলাইটের প্রতিফলক এই আকৃতির।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath2', 6, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$পরাবৃত্তের সংজ্ঞা দাও।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$যে বিন্দুর সঞ্চারপথ একটি নির্দিষ্ট বিন্দু (উপকেন্দ্র) ও একটি নির্দিষ্ট রেখা (দিকাক্ষ) থেকে সমদূরবর্তী।$s$::text), null);
  tid := pg_temp.tid('hmath2', 6, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$পরাবৃত্তের সমীকরণ নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$a = 3: y² = 12x।$s$::text), null);
  tid := pg_temp.tid('hmath2', 6, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$দিকাক্ষের সমীকরণ ও উপকেন্দ্রিক লম্বের দৈর্ঘ্য নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$x = −3; উপকেন্দ্রিক লম্ব = 12।$s$::text), null);
  tid := pg_temp.tid('hmath2', 6, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$পরাবৃত্তের যে বিন্দুর ভুজ 12, তার উপকেন্দ্রিক দূরত্ব নির্ণয় করো এবং হেডলাইটের বাল্ব কোথায় রাখা উচিত ব্যাখ্যা করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$উপকেন্দ্রিক দূরত্ব = x + a = 12 + 3 = 15 (বিন্দু (12, ±12))। বাল্ব উপকেন্দ্রে (3, 0) রাখলে প্রতিফলিত রশ্মি অক্ষের সমান্তরাল হয়ে দূরে যায়।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath2', 6, 2); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি উপবৃত্তের সমীকরণ $9x^2 + 25y^2 = 225$।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি উপবৃত্তের সমীকরণ $9x^2 + 25y^2 = 225$।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath2', 6, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$উপবৃত্তের প্রমিত সমীকরণ লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$x²/a² + y²/b² = 1 (a > b)।$s$::text), null);
  tid := pg_temp.tid('hmath2', 6, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$বৃহদাক্ষ ও ক্ষুদ্রাক্ষের দৈর্ঘ্য নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$x²/25 + y²/9 = 1 → বৃহদাক্ষ 10, ক্ষুদ্রাক্ষ 6।$s$::text), null);
  tid := pg_temp.tid('hmath2', 6, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$উৎকেন্দ্রিকতা ও উপকেন্দ্রদ্বয়ের স্থানাঙ্ক নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$e = √(1 − 9/25) = 4/5; উপকেন্দ্র (±4, 0)।$s$::text), null);
  tid := pg_temp.tid('hmath2', 6, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$উপবৃত্তের উপর P(0, 3) বিন্দুর জন্য PS + PS' নির্ণয় করে দেখাও যে এটি বৃহদাক্ষের সমান।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$PS = √(16 + 9) = 5, PS' = 5; যোগফল 10 = বৃহদাক্ষ ✓।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath2', 6, 3); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি অধিবৃত্তের সমীকরণ $16x^2 - 9y^2 = 144$।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি অধিবৃত্তের সমীকরণ $16x^2 - 9y^2 = 144$।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath2', 6, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$অধিবৃত্তের প্রমিত সমীকরণ লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$x²/a² − y²/b² = 1।$s$::text), null);
  tid := pg_temp.tid('hmath2', 6, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$আড় অক্ষ ও অনুবন্ধী অক্ষের দৈর্ঘ্য নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$x²/9 − y²/16 = 1 → আড় অক্ষ 6, অনুবন্ধী অক্ষ 8।$s$::text), null);
  tid := pg_temp.tid('hmath2', 6, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$উৎকেন্দ্রিকতা ও উপকেন্দ্র নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$e = √(1 + 16/9) = 5/3; উপকেন্দ্র (±5, 0)।$s$::text), null);
  tid := pg_temp.tid('hmath2', 6, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$দিকাক্ষদ্বয়ের সমীকরণ ও উপকেন্দ্রিক লম্বের দৈর্ঘ্য নির্ণয় করো এবং উপবৃত্তের সাথে উৎকেন্দ্রিকতার পার্থক্য ব্যাখ্যা করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$দিকাক্ষ x = ±a/e = ±9/5; উপকেন্দ্রিক লম্ব = 2b²/a = 32/3। অধিবৃত্তে e > 1 কারণ c² = a² + b² > a²; উপবৃত্তে c² = a² − b², তাই e < 1।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath2', 6, 4); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি কনিকের উপকেন্দ্র (1, 0), দিকাক্ষ x = 4 এবং উৎকেন্দ্রিকতা ½।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি কনিকের উপকেন্দ্র (1, 0), দিকাক্ষ x = 4 এবং উৎকেন্দ্রিকতা ½।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath2', 6, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$উৎকেন্দ্রিকতার সংজ্ঞা দাও।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$কনিকের যেকোনো বিন্দু থেকে উপকেন্দ্রের দূরত্ব ও দিকাক্ষের দূরত্বের ধ্রুব অনুপাত।$s$::text), null);
  tid := pg_temp.tid('hmath2', 6, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$কনিকটি কোন প্রকার — কারণসহ লেখো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$e = ½ < 1, তাই উপবৃত্ত।$s$::text), null);
  tid := pg_temp.tid('hmath2', 6, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$কনিকের সমীকরণ নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$√((x − 1)² + y²) = ½|x − 4| → 4(x² − 2x + 1 + y²) = x² − 8x + 16 → 3x² + 4y² = 12 → x²/4 + y²/3 = 1।$s$::text), null);
  tid := pg_temp.tid('hmath2', 6, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$কনিকের কেন্দ্র, বৃহদাক্ষ ও অপর উপকেন্দ্র নির্ণয় করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$কেন্দ্র (0, 0), a = 2, b = √3, বৃহদাক্ষ 4, c = ae = 1; অপর উপকেন্দ্র (−1, 0) (দিকাক্ষ x = −4)।$s$::text), null);
end $do$;
