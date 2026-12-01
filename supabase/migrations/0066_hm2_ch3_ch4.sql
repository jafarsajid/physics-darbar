-- Re-make HM1 ch8/ch9 engine snapshots (polynomials now rendered inside math): drop earlier unused ones.
delete from questions q where (q.source_note like 'engine:HM1.8.%' or q.source_note like 'engine:HM1.9.%') and not exists (select 1 from answers a where a.question_id = q.id) and not exists (select 1 from quiz_questions x where x.question_id = q.id);
-- HSC Higher Math 2nd paper ch3 (complex numbers) + ch4 (polynomials): engine items, snapshots, board CQs
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.3.2.t001', pg_temp.tid('hmath2', 3, 2), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HM2.3.2.t001","topic":2,"level":1,"vars":{"a":{"set":[-4,-3,-2,-1,1,2,3,4]},"b":{"set":[-4,-3,-2,-1,1,2,3,4]}},"variants":[{"stems":["$z = {a} {signed(b)}i$ হলে |z| এর মান কত?"],"answer":"sqrt(a*a+b*b)","format":"surd","positive":true,"distractors":[{"expr":"abs(a)+abs(b)","why":"|z| = √(a² + b²)।"},{"expr":"a*a+b*b","why":"বর্গমূল।"},{"expr":"sqrt(abs(a*a-b*b))","why":"যোগ হবে।"}],"solution":["|z| = √({=a*a} + {=b*b})।","= √{=a*a+b*b}।"]}],"concept":["|z| হলো আর্গান্ড চিত্রে মূলবিন্দু থেকে z এর দূরত্ব।"],"constraints":["a*a != b*b"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$z = -4 - 2i$ হলে |z| এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$2\\sqrt{5}$"},{"key":"b","text":"20"},{"key":"c","text":"$2\\sqrt{3}$"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM2.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$$z = -4 - 2i$ হলে |z| এর মান কত?$j$ and x.source_note = 'engine:HM2.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$|z| = √(16 + 4)।
= √20।

অন্যগুলো কেন নয়:
- **খ:** বর্গমূল।
- **গ:** যোগ হবে।
- **ঘ:** |z| = √(a² + b²)।

> |z| হলো আর্গান্ড চিত্রে মূলবিন্দু থেকে z এর দূরত্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$z = -2 + 1i$ হলে |z| এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\sqrt{5}$"},{"key":"b","text":"$\\sqrt{3}$"},{"key":"c","text":"3"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM2.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$$z = -2 + 1i$ হলে |z| এর মান কত?$j$ and x.source_note = 'engine:HM2.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$|z| = √(4 + 1)।
= √5।

অন্যগুলো কেন নয়:
- **খ:** যোগ হবে।
- **গ:** |z| = √(a² + b²)।
- **ঘ:** বর্গমূল।

> |z| হলো আর্গান্ড চিত্রে মূলবিন্দু থেকে z এর দূরত্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$z = -1 + 2i$ হলে |z| এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"3"},{"key":"b","text":"5"},{"key":"c","text":"$\\sqrt{3}$"},{"key":"d","text":"$\\sqrt{5}$"}]$j$::jsonb, 'engine:HM2.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$$z = -1 + 2i$ হলে |z| এর মান কত?$j$ and x.source_note = 'engine:HM2.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$|z| = √(1 + 4)।
= √5।

অন্যগুলো কেন নয়:
- **ক:** |z| = √(a² + b²)।
- **খ:** বর্গমূল।
- **গ:** যোগ হবে।

> |z| হলো আর্গান্ড চিত্রে মূলবিন্দু থেকে z এর দূরত্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$z = 1 - 3i$ হলে |z| এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\sqrt{10}$"},{"key":"b","text":"4"},{"key":"c","text":"10"},{"key":"d","text":"$2\\sqrt{2}$"}]$j$::jsonb, 'engine:HM2.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$$z = 1 - 3i$ হলে |z| এর মান কত?$j$ and x.source_note = 'engine:HM2.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$|z| = √(1 + 9)।
= √10।

অন্যগুলো কেন নয়:
- **খ:** |z| = √(a² + b²)।
- **গ:** বর্গমূল।
- **ঘ:** যোগ হবে।

> |z| হলো আর্গান্ড চিত্রে মূলবিন্দু থেকে z এর দূরত্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$z = -4 + 2i$ হলে |z| এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"6"},{"key":"b","text":"$2\\sqrt{5}$"},{"key":"c","text":"$2\\sqrt{3}$"},{"key":"d","text":"20"}]$j$::jsonb, 'engine:HM2.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$$z = -4 + 2i$ হলে |z| এর মান কত?$j$ and x.source_note = 'engine:HM2.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$|z| = √(16 + 4)।
= √20।

অন্যগুলো কেন নয়:
- **ক:** |z| = √(a² + b²)।
- **গ:** যোগ হবে।
- **ঘ:** বর্গমূল।

> |z| হলো আর্গান্ড চিত্রে মূলবিন্দু থেকে z এর দূরত্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$z = -1 - 2i$ হলে |z| এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\sqrt{3}$"},{"key":"b","text":"5"},{"key":"c","text":"3"},{"key":"d","text":"$\\sqrt{5}$"}]$j$::jsonb, 'engine:HM2.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$$z = -1 - 2i$ হলে |z| এর মান কত?$j$ and x.source_note = 'engine:HM2.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$|z| = √(1 + 4)।
= √5।

অন্যগুলো কেন নয়:
- **ক:** যোগ হবে।
- **খ:** বর্গমূল।
- **গ:** |z| = √(a² + b²)।

> |z| হলো আর্গান্ড চিত্রে মূলবিন্দু থেকে z এর দূরত্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$z = 4 - 2i$ হলে |z| এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"20"},{"key":"b","text":"6"},{"key":"c","text":"$2\\sqrt{5}$"},{"key":"d","text":"$2\\sqrt{3}$"}]$j$::jsonb, 'engine:HM2.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$$z = 4 - 2i$ হলে |z| এর মান কত?$j$ and x.source_note = 'engine:HM2.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$|z| = √(16 + 4)।
= √20।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল।
- **খ:** |z| = √(a² + b²)।
- **ঘ:** যোগ হবে।

> |z| হলো আর্গান্ড চিত্রে মূলবিন্দু থেকে z এর দূরত্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$z = 3 + 4i$ হলে |z| এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\sqrt{7}$"},{"key":"b","text":"25"},{"key":"c","text":"7"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM2.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$$z = 3 + 4i$ হলে |z| এর মান কত?$j$ and x.source_note = 'engine:HM2.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$|z| = √(9 + 16)।
= √25।

অন্যগুলো কেন নয়:
- **ক:** যোগ হবে।
- **খ:** বর্গমূল।
- **গ:** |z| = √(a² + b²)।

> |z| হলো আর্গান্ড চিত্রে মূলবিন্দু থেকে z এর দূরত্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$z = -3 + 4i$ হলে |z| এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"25"},{"key":"b","text":"$\\sqrt{7}$"},{"key":"c","text":"7"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM2.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$$z = -3 + 4i$ হলে |z| এর মান কত?$j$ and x.source_note = 'engine:HM2.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$|z| = √(9 + 16)।
= √25।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল।
- **খ:** যোগ হবে।
- **গ:** |z| = √(a² + b²)।

> |z| হলো আর্গান্ড চিত্রে মূলবিন্দু থেকে z এর দূরত্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$z = 4 - 3i$ হলে |z| এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"7"},{"key":"b","text":"25"},{"key":"c","text":"$\\sqrt{7}$"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM2.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$$z = 4 - 3i$ হলে |z| এর মান কত?$j$ and x.source_note = 'engine:HM2.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$|z| = √(16 + 9)।
= √25।

অন্যগুলো কেন নয়:
- **ক:** |z| = √(a² + b²)।
- **খ:** বর্গমূল।
- **গ:** যোগ হবে।

> |z| হলো আর্গান্ড চিত্রে মূলবিন্দু থেকে z এর দূরত্ব।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.3.1.t001', pg_temp.tid('hmath2', 3, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.3.1.t001","topic":1,"level":2,"vars":{"a":{"set":[1,2,3]},"b":{"set":[1,2,3]},"c":{"set":[1,2]},"d":{"set":[1,2,3]}},"variants":[{"stems":["({a} + {b}i)({c} − {d}i) এর বাস্তব অংশ কত?"],"answer":"a*c + b*d","format":"int","positive":true,"distractors":[{"expr":"a*c - b*d","why":"i² = −1, তাই (bi)(−di) = +bd।"},{"expr":"a*c","why":"i² পদও বাস্তব।"},{"expr":"b*c - a*d","why":"এটা কাল্পনিক অংশ।"}],"solution":["= {=a*c} − {=a*d}i + {=b*c}i − {=b*d}i²।","বাস্তব অংশ = {=a*c} + {=b*d} = {=a*c+b*d}।"]}],"concept":["i² = −1।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(3 + 1i)(2 − 3i) এর বাস্তব অংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"9"},{"key":"c","text":"6"},{"key":"d","text":"18"}]$j$::jsonb, 'engine:HM2.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$(3 + 1i)(2 − 3i) এর বাস্তব অংশ কত?$j$ and x.source_note = 'engine:HM2.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$= 6 − 9i + 2i − 3i²।
বাস্তব অংশ = 6 + 3 = 9।

অন্যগুলো কেন নয়:
- **ক:** i² = −1, তাই (bi)(−di) = +bd।
- **গ:** i² পদও বাস্তব।
- **ঘ:** A common slip value — recheck each step.

> i² = −1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(1 + 3i)(2 − 1i) এর বাস্তব অংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"10"},{"key":"c","text":"6"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM2.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$(1 + 3i)(2 − 1i) এর বাস্তব অংশ কত?$j$ and x.source_note = 'engine:HM2.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$= 2 − 1i + 6i − 3i²।
বাস্তব অংশ = 2 + 3 = 5।

অন্যগুলো কেন নয়:
- **ক:** i² পদও বাস্তব।
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> i² = −1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(3 + 1i)(1 − 3i) এর বাস্তব অংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"12"},{"key":"c","text":"0"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM2.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$(3 + 1i)(1 − 3i) এর বাস্তব অংশ কত?$j$ and x.source_note = 'engine:HM2.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$= 3 − 9i + 1i − 3i²।
বাস্তব অংশ = 3 + 3 = 6।

অন্যগুলো কেন নয়:
- **ক:** i² পদও বাস্তব।
- **খ:** A common slip value — recheck each step.
- **গ:** i² = −1, তাই (bi)(−di) = +bd।

> i² = −1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(1 + 3i)(1 − 3i) এর বাস্তব অংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0"},{"key":"b","text":"20"},{"key":"c","text":"10"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM2.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$(1 + 3i)(1 − 3i) এর বাস্তব অংশ কত?$j$ and x.source_note = 'engine:HM2.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$= 1 − 3i + 3i − 9i²।
বাস্তব অংশ = 1 + 9 = 10।

অন্যগুলো কেন নয়:
- **ক:** এটা কাল্পনিক অংশ।
- **খ:** A common slip value — recheck each step.
- **ঘ:** i² পদও বাস্তব।

> i² = −1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(3 + 3i)(2 − 2i) এর বাস্তব অংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12"},{"key":"b","text":"0"},{"key":"c","text":"24"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM2.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$(3 + 3i)(2 − 2i) এর বাস্তব অংশ কত?$j$ and x.source_note = 'engine:HM2.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$= 6 − 6i + 6i − 6i²।
বাস্তব অংশ = 6 + 6 = 12।

অন্যগুলো কেন নয়:
- **খ:** i² = −1, তাই (bi)(−di) = +bd।
- **গ:** A common slip value — recheck each step.
- **ঘ:** i² পদও বাস্তব।

> i² = −1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(1 + 2i)(2 − 2i) এর বাস্তব অংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"3"},{"key":"c","text":"12"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM2.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$(1 + 2i)(2 − 2i) এর বাস্তব অংশ কত?$j$ and x.source_note = 'engine:HM2.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$= 2 − 2i + 4i − 4i²।
বাস্তব অংশ = 2 + 4 = 6।

অন্যগুলো কেন নয়:
- **ক:** i² পদও বাস্তব।
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> i² = −1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(1 + 3i)(2 − 2i) এর বাস্তব অংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"8"},{"key":"c","text":"4"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM2.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$(1 + 3i)(2 − 2i) এর বাস্তব অংশ কত?$j$ and x.source_note = 'engine:HM2.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$= 2 − 2i + 6i − 6i²।
বাস্তব অংশ = 2 + 6 = 8।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** এটা কাল্পনিক অংশ।
- **ঘ:** i² পদও বাস্তব।

> i² = −1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(1 + 2i)(2 − 3i) এর বাস্তব অংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"1"},{"key":"c","text":"8"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM2.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$(1 + 2i)(2 − 3i) এর বাস্তব অংশ কত?$j$ and x.source_note = 'engine:HM2.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$= 2 − 3i + 4i − 6i²।
বাস্তব অংশ = 2 + 6 = 8।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** এটা কাল্পনিক অংশ।
- **ঘ:** i² পদও বাস্তব।

> i² = −1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(3 + 2i)(1 − 1i) এর বাস্তব অংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"1"},{"key":"c","text":"3"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:HM2.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$(3 + 2i)(1 − 1i) এর বাস্তব অংশ কত?$j$ and x.source_note = 'engine:HM2.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$= 3 − 3i + 2i − 2i²।
বাস্তব অংশ = 3 + 2 = 5।

অন্যগুলো কেন নয়:
- **খ:** i² = −1, তাই (bi)(−di) = +bd।
- **গ:** i² পদও বাস্তব।
- **ঘ:** A common slip value — recheck each step.

> i² = −1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(3 + 2i)(2 − 2i) এর বাস্তব অংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20"},{"key":"b","text":"6"},{"key":"c","text":"2"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:HM2.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$(3 + 2i)(2 − 2i) এর বাস্তব অংশ কত?$j$ and x.source_note = 'engine:HM2.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$= 6 − 6i + 4i − 4i²।
বাস্তব অংশ = 6 + 4 = 10।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** i² পদও বাস্তব।
- **গ:** i² = −1, তাই (bi)(−di) = +bd।

> i² = −1।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.3.1.t002', pg_temp.tid('hmath2', 3, 1), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HM2.3.1.t002","topic":1,"level":1,"vars":{"z":{"set":[1]}},"contexts":[{"n":"13","v":"i","w1":"-1","w2":"-i","w3":"1"},{"n":"22","v":"-1","w1":"-i","w2":"1","w3":"i"},{"n":"35","v":"-i","w1":"1","w2":"i","w3":"-1"},{"n":"47","v":"-i","w1":"1","w2":"i","w3":"-1"},{"n":"100","v":"1","w1":"i","w2":"-1","w3":"-i"},{"n":"2026","v":"-1","w1":"-i","w2":"1","w3":"i"},{"n":"2027","v":"-i","w1":"1","w2":"i","w3":"-1"},{"n":"58","v":"-1","w1":"-i","w2":"1","w3":"i"}],"variants":[{"stems":["$i^n$ এর মান কত, যখন n = {n}?"],"answer_text":"${v}$","distractors":[{"text":"${w1}$","why":"n কে 4 দিয়ে ভাগ করে ভাগশেষ দেখো।"},{"text":"${w2}$","why":"i এর ঘাত 4 পরপর পুনরাবৃত্ত হয়।"},{"text":"${w3}$","why":"ভাগশেষ 0 → 1, 1 → i, 2 → −1, 3 → −i।"}],"solution":["{n} কে 4 দিয়ে ভাগ করে ভাগশেষ নাও।","উত্তর ${v}$।"]}],"concept":["i⁴ = 1, তাই iⁿ = i^(n mod 4)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$i^n$ এর মান কত, যখন n = 2027?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$1$"},{"key":"b","text":"$-i$"},{"key":"c","text":"$i$"},{"key":"d","text":"$-1$"}]$j$::jsonb, 'engine:HM2.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$$i^n$ এর মান কত, যখন n = 2027?$j$ and x.source_note = 'engine:HM2.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$2027 কে 4 দিয়ে ভাগ করে ভাগশেষ নাও।
উত্তর $-i$।

অন্যগুলো কেন নয়:
- **ক:** n কে 4 দিয়ে ভাগ করে ভাগশেষ দেখো।
- **গ:** i এর ঘাত 4 পরপর পুনরাবৃত্ত হয়।
- **ঘ:** ভাগশেষ 0 → 1, 1 → i, 2 → −1, 3 → −i।

> i⁴ = 1, তাই iⁿ = i^(n mod 4)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$i^n$ এর মান কত, যখন n = 58?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$-1$"},{"key":"b","text":"$i$"},{"key":"c","text":"$-i$"},{"key":"d","text":"$1$"}]$j$::jsonb, 'engine:HM2.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$$i^n$ এর মান কত, যখন n = 58?$j$ and x.source_note = 'engine:HM2.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$58 কে 4 দিয়ে ভাগ করে ভাগশেষ নাও।
উত্তর $-1$।

অন্যগুলো কেন নয়:
- **খ:** ভাগশেষ 0 → 1, 1 → i, 2 → −1, 3 → −i।
- **গ:** n কে 4 দিয়ে ভাগ করে ভাগশেষ দেখো।
- **ঘ:** i এর ঘাত 4 পরপর পুনরাবৃত্ত হয়।

> i⁴ = 1, তাই iⁿ = i^(n mod 4)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$i^n$ এর মান কত, যখন n = 2027?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$1$"},{"key":"b","text":"$-1$"},{"key":"c","text":"$-i$"},{"key":"d","text":"$i$"}]$j$::jsonb, 'engine:HM2.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$$i^n$ এর মান কত, যখন n = 2027?$j$ and x.source_note = 'engine:HM2.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$2027 কে 4 দিয়ে ভাগ করে ভাগশেষ নাও।
উত্তর $-i$।

অন্যগুলো কেন নয়:
- **ক:** n কে 4 দিয়ে ভাগ করে ভাগশেষ দেখো।
- **খ:** ভাগশেষ 0 → 1, 1 → i, 2 → −1, 3 → −i।
- **ঘ:** i এর ঘাত 4 পরপর পুনরাবৃত্ত হয়।

> i⁴ = 1, তাই iⁿ = i^(n mod 4)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$i^n$ এর মান কত, যখন n = 47?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$i$"},{"key":"b","text":"$1$"},{"key":"c","text":"$-1$"},{"key":"d","text":"$-i$"}]$j$::jsonb, 'engine:HM2.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$$i^n$ এর মান কত, যখন n = 47?$j$ and x.source_note = 'engine:HM2.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$47 কে 4 দিয়ে ভাগ করে ভাগশেষ নাও।
উত্তর $-i$।

অন্যগুলো কেন নয়:
- **ক:** i এর ঘাত 4 পরপর পুনরাবৃত্ত হয়।
- **খ:** n কে 4 দিয়ে ভাগ করে ভাগশেষ দেখো।
- **গ:** ভাগশেষ 0 → 1, 1 → i, 2 → −1, 3 → −i।

> i⁴ = 1, তাই iⁿ = i^(n mod 4)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$i^n$ এর মান কত, যখন n = 22?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$1$"},{"key":"b","text":"$-i$"},{"key":"c","text":"$-1$"},{"key":"d","text":"$i$"}]$j$::jsonb, 'engine:HM2.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$$i^n$ এর মান কত, যখন n = 22?$j$ and x.source_note = 'engine:HM2.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$22 কে 4 দিয়ে ভাগ করে ভাগশেষ নাও।
উত্তর $-1$।

অন্যগুলো কেন নয়:
- **ক:** i এর ঘাত 4 পরপর পুনরাবৃত্ত হয়।
- **খ:** n কে 4 দিয়ে ভাগ করে ভাগশেষ দেখো।
- **ঘ:** ভাগশেষ 0 → 1, 1 → i, 2 → −1, 3 → −i।

> i⁴ = 1, তাই iⁿ = i^(n mod 4)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$i^n$ এর মান কত, যখন n = 2027?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$-1$"},{"key":"b","text":"$1$"},{"key":"c","text":"$-i$"},{"key":"d","text":"$i$"}]$j$::jsonb, 'engine:HM2.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$$i^n$ এর মান কত, যখন n = 2027?$j$ and x.source_note = 'engine:HM2.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$2027 কে 4 দিয়ে ভাগ করে ভাগশেষ নাও।
উত্তর $-i$।

অন্যগুলো কেন নয়:
- **ক:** ভাগশেষ 0 → 1, 1 → i, 2 → −1, 3 → −i।
- **খ:** n কে 4 দিয়ে ভাগ করে ভাগশেষ দেখো।
- **ঘ:** i এর ঘাত 4 পরপর পুনরাবৃত্ত হয়।

> i⁴ = 1, তাই iⁿ = i^(n mod 4)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$i^n$ এর মান কত, যখন n = 13?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$-1$"},{"key":"b","text":"$i$"},{"key":"c","text":"$-i$"},{"key":"d","text":"$1$"}]$j$::jsonb, 'engine:HM2.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$$i^n$ এর মান কত, যখন n = 13?$j$ and x.source_note = 'engine:HM2.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$13 কে 4 দিয়ে ভাগ করে ভাগশেষ নাও।
উত্তর $i$।

অন্যগুলো কেন নয়:
- **ক:** n কে 4 দিয়ে ভাগ করে ভাগশেষ দেখো।
- **গ:** i এর ঘাত 4 পরপর পুনরাবৃত্ত হয়।
- **ঘ:** ভাগশেষ 0 → 1, 1 → i, 2 → −1, 3 → −i।

> i⁴ = 1, তাই iⁿ = i^(n mod 4)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$i^n$ এর মান কত, যখন n = 58?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$-1$"},{"key":"b","text":"$1$"},{"key":"c","text":"$-i$"},{"key":"d","text":"$i$"}]$j$::jsonb, 'engine:HM2.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$$i^n$ এর মান কত, যখন n = 58?$j$ and x.source_note = 'engine:HM2.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$58 কে 4 দিয়ে ভাগ করে ভাগশেষ নাও।
উত্তর $-1$।

অন্যগুলো কেন নয়:
- **খ:** i এর ঘাত 4 পরপর পুনরাবৃত্ত হয়।
- **গ:** n কে 4 দিয়ে ভাগ করে ভাগশেষ দেখো।
- **ঘ:** ভাগশেষ 0 → 1, 1 → i, 2 → −1, 3 → −i।

> i⁴ = 1, তাই iⁿ = i^(n mod 4)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$i^n$ এর মান কত, যখন n = 58?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$-i$"},{"key":"b","text":"$i$"},{"key":"c","text":"$-1$"},{"key":"d","text":"$1$"}]$j$::jsonb, 'engine:HM2.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$$i^n$ এর মান কত, যখন n = 58?$j$ and x.source_note = 'engine:HM2.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$58 কে 4 দিয়ে ভাগ করে ভাগশেষ নাও।
উত্তর $-1$।

অন্যগুলো কেন নয়:
- **ক:** n কে 4 দিয়ে ভাগ করে ভাগশেষ দেখো।
- **খ:** ভাগশেষ 0 → 1, 1 → i, 2 → −1, 3 → −i।
- **ঘ:** i এর ঘাত 4 পরপর পুনরাবৃত্ত হয়।

> i⁴ = 1, তাই iⁿ = i^(n mod 4)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$i^n$ এর মান কত, যখন n = 13?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$-1$"},{"key":"b","text":"$i$"},{"key":"c","text":"$1$"},{"key":"d","text":"$-i$"}]$j$::jsonb, 'engine:HM2.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$$i^n$ এর মান কত, যখন n = 13?$j$ and x.source_note = 'engine:HM2.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$13 কে 4 দিয়ে ভাগ করে ভাগশেষ নাও।
উত্তর $i$।

অন্যগুলো কেন নয়:
- **ক:** n কে 4 দিয়ে ভাগ করে ভাগশেষ দেখো।
- **গ:** ভাগশেষ 0 → 1, 1 → i, 2 → −1, 3 → −i।
- **ঘ:** i এর ঘাত 4 পরপর পুনরাবৃত্ত হয়।

> i⁴ = 1, তাই iⁿ = i^(n mod 4)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.3.1.t003', pg_temp.tid('hmath2', 3, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.3.1.t003","topic":1,"level":2,"vars":{"a":{"set":[1,2,3,4]},"b":{"set":[1,2,3]}},"variants":[{"stems":["$\\frac{1}{{a} + {b}i}$ কে x + iy আকারে প্রকাশ করলে x এর মান কত?"],"answer":"a/(a*a+b*b)","format":"exact","positive":true,"distractors":[{"expr":"1/a","why":"অনুবন্ধী দিয়ে গুণ করো।"},{"expr":"-b/(a*a+b*b)","why":"এটা y।"},{"expr":"a/(a*a-b*b)","why":"হরে যোগ।"}],"solution":["লব ও হরকে ({a} − {b}i) দিয়ে গুণ: ({a} − {b}i)/{=a*a+b*b}।","x = {a}/{=a*a+b*b} = {=a/(a*a+b*b)|exact}।"]}],"concept":["z·z̄ = |z|²।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{1}{4 + 2i}$ কে x + iy আকারে প্রকাশ করলে x এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{2}{5}$"},{"key":"b","text":"$\\frac{1}{4}$"},{"key":"c","text":"$\\frac{1}{5}$"},{"key":"d","text":"$\\frac{1}{3}$"}]$j$::jsonb, 'engine:HM2.3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$$\frac{1}{4 + 2i}$ কে x + iy আকারে প্রকাশ করলে x এর মান কত?$j$ and x.source_note = 'engine:HM2.3.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$লব ও হরকে (4 − 2i) দিয়ে গুণ: (4 − 2i)/20।
x = 4/20 = $\frac{1}{5}$।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** অনুবন্ধী দিয়ে গুণ করো।
- **ঘ:** হরে যোগ।

> z·z̄ = |z|²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{1}{4 + 3i}$ কে x + iy আকারে প্রকাশ করলে x এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{4}$"},{"key":"b","text":"$\\frac{4}{7}$"},{"key":"c","text":"$\\frac{8}{25}$"},{"key":"d","text":"$\\frac{4}{25}$"}]$j$::jsonb, 'engine:HM2.3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$$\frac{1}{4 + 3i}$ কে x + iy আকারে প্রকাশ করলে x এর মান কত?$j$ and x.source_note = 'engine:HM2.3.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$লব ও হরকে (4 − 3i) দিয়ে গুণ: (4 − 3i)/25।
x = 4/25 = $\frac{4}{25}$।

অন্যগুলো কেন নয়:
- **ক:** অনুবন্ধী দিয়ে গুণ করো।
- **খ:** হরে যোগ।
- **গ:** A common slip value — recheck each step.

> z·z̄ = |z|²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{1}{2 + 1i}$ কে x + iy আকারে প্রকাশ করলে x এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{2}{5}$"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"$\\frac{2}{3}$"},{"key":"d","text":"$\\frac{4}{5}$"}]$j$::jsonb, 'engine:HM2.3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$$\frac{1}{2 + 1i}$ কে x + iy আকারে প্রকাশ করলে x এর মান কত?$j$ and x.source_note = 'engine:HM2.3.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$লব ও হরকে (2 − 1i) দিয়ে গুণ: (2 − 1i)/5।
x = 2/5 = $\frac{2}{5}$।

অন্যগুলো কেন নয়:
- **খ:** অনুবন্ধী দিয়ে গুণ করো।
- **গ:** হরে যোগ।
- **ঘ:** A common slip value — recheck each step.

> z·z̄ = |z|²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{1}{1 + 2i}$ কে x + iy আকারে প্রকাশ করলে x এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"$\\frac{1}{5}$"},{"key":"c","text":"$\\frac{2}{5}$"},{"key":"d","text":"$\\frac{1}{10}$"}]$j$::jsonb, 'engine:HM2.3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$$\frac{1}{1 + 2i}$ কে x + iy আকারে প্রকাশ করলে x এর মান কত?$j$ and x.source_note = 'engine:HM2.3.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$লব ও হরকে (1 − 2i) দিয়ে গুণ: (1 − 2i)/5।
x = 1/5 = $\frac{1}{5}$।

অন্যগুলো কেন নয়:
- **ক:** অনুবন্ধী দিয়ে গুণ করো।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> z·z̄ = |z|²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{1}{2 + 1i}$ কে x + iy আকারে প্রকাশ করলে x এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{4}{5}$"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"$\\frac{2}{5}$"},{"key":"d","text":"$\\frac{2}{3}$"}]$j$::jsonb, 'engine:HM2.3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$$\frac{1}{2 + 1i}$ কে x + iy আকারে প্রকাশ করলে x এর মান কত?$j$ and x.source_note = 'engine:HM2.3.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$লব ও হরকে (2 − 1i) দিয়ে গুণ: (2 − 1i)/5।
x = 2/5 = $\frac{2}{5}$।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** অনুবন্ধী দিয়ে গুণ করো।
- **ঘ:** হরে যোগ।

> z·z̄ = |z|²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{1}{1 + 1i}$ কে x + iy আকারে প্রকাশ করলে x এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{4}$"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"$\\frac{3}{2}$"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM2.3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$$\frac{1}{1 + 1i}$ কে x + iy আকারে প্রকাশ করলে x এর মান কত?$j$ and x.source_note = 'engine:HM2.3.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$লব ও হরকে (1 − 1i) দিয়ে গুণ: (1 − 1i)/2।
x = 1/2 = $\frac{1}{2}$।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** অনুবন্ধী দিয়ে গুণ করো।

> z·z̄ = |z|²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{1}{1 + 3i}$ কে x + iy আকারে প্রকাশ করলে x এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"$\\frac{1}{10}$"},{"key":"c","text":"$\\frac{1}{5}$"},{"key":"d","text":"$\\frac{1}{20}$"}]$j$::jsonb, 'engine:HM2.3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$$\frac{1}{1 + 3i}$ কে x + iy আকারে প্রকাশ করলে x এর মান কত?$j$ and x.source_note = 'engine:HM2.3.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$লব ও হরকে (1 − 3i) দিয়ে গুণ: (1 − 3i)/10।
x = 1/10 = $\frac{1}{10}$।

অন্যগুলো কেন নয়:
- **ক:** অনুবন্ধী দিয়ে গুণ করো।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> z·z̄ = |z|²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{1}{2 + 1i}$ কে x + iy আকারে প্রকাশ করলে x এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{2}{5}$"},{"key":"b","text":"$\\frac{4}{5}$"},{"key":"c","text":"$\\frac{2}{3}$"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb, 'engine:HM2.3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$$\frac{1}{2 + 1i}$ কে x + iy আকারে প্রকাশ করলে x এর মান কত?$j$ and x.source_note = 'engine:HM2.3.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$লব ও হরকে (2 − 1i) দিয়ে গুণ: (2 − 1i)/5।
x = 2/5 = $\frac{2}{5}$।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** হরে যোগ।
- **ঘ:** অনুবন্ধী দিয়ে গুণ করো।

> z·z̄ = |z|²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{1}{4 + 1i}$ কে x + iy আকারে প্রকাশ করলে x এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{8}{17}$"},{"key":"b","text":"$\\frac{1}{4}$"},{"key":"c","text":"$\\frac{4}{17}$"},{"key":"d","text":"$\\frac{4}{15}$"}]$j$::jsonb, 'engine:HM2.3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$$\frac{1}{4 + 1i}$ কে x + iy আকারে প্রকাশ করলে x এর মান কত?$j$ and x.source_note = 'engine:HM2.3.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$লব ও হরকে (4 − 1i) দিয়ে গুণ: (4 − 1i)/17।
x = 4/17 = $\frac{4}{17}$।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** অনুবন্ধী দিয়ে গুণ করো।
- **ঘ:** হরে যোগ।

> z·z̄ = |z|²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{1}{4 + 1i}$ কে x + iy আকারে প্রকাশ করলে x এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{4}{17}$"},{"key":"b","text":"$\\frac{8}{17}$"},{"key":"c","text":"$\\frac{1}{4}$"},{"key":"d","text":"$\\frac{4}{15}$"}]$j$::jsonb, 'engine:HM2.3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 1) and not exists (select 1 from questions x where x.body = $j$$\frac{1}{4 + 1i}$ কে x + iy আকারে প্রকাশ করলে x এর মান কত?$j$ and x.source_note = 'engine:HM2.3.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$লব ও হরকে (4 − 1i) দিয়ে গুণ: (4 − 1i)/17।
x = 4/17 = $\frac{4}{17}$।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** অনুবন্ধী দিয়ে গুণ করো।
- **ঘ:** হরে যোগ।

> z·z̄ = |z|²।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.3.2.t002', pg_temp.tid('hmath2', 3, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.3.2.t002","topic":2,"level":2,"vars":{"z":{"set":[1]}},"contexts":[{"z":"1 + i","v":"\\frac{\\pi}{4}","w1":"-\\frac{\\pi}{4}","w2":"\\frac{3\\pi}{4}","w3":"\\frac{\\pi}{2}"},{"z":"-1 + i","v":"\\frac{3\\pi}{4}","w1":"-\\frac{\\pi}{4}","w2":"\\frac{\\pi}{4}","w3":"-\\frac{3\\pi}{4}"},{"z":"-1 - i","v":"-\\frac{3\\pi}{4}","w1":"\\frac{\\pi}{4}","w2":"\\frac{3\\pi}{4}","w3":"-\\frac{\\pi}{4}"},{"z":"1 - \\sqrt{3}i","v":"-\\frac{\\pi}{3}","w1":"\\frac{\\pi}{3}","w2":"-\\frac{\\pi}{6}","w3":"\\frac{2\\pi}{3}"},{"z":"-\\sqrt{3} + i","v":"\\frac{5\\pi}{6}","w1":"\\frac{\\pi}{6}","w2":"-\\frac{\\pi}{6}","w3":"\\frac{2\\pi}{3}"},{"z":"\\sqrt{3} + i","v":"\\frac{\\pi}{6}","w1":"\\frac{\\pi}{3}","w2":"-\\frac{\\pi}{6}","w3":"\\frac{5\\pi}{6}"}],"variants":[{"stems":["$z = {z}$ এর মুখ্য আর্গুমেন্ট কত?"],"answer_text":"${v}$","distractors":[{"text":"${w1}$","why":"z কোন চতুর্ভাগে আছে দেখো।"},{"text":"${w2}$","why":"tan⁻¹|y/x| থেকে চতুর্ভাগ অনুযায়ী সংশোধন করো।"},{"text":"${w3}$","why":"মুখ্য আর্গুমেন্ট (−π, π] ব্যবধিতে।"}],"solution":["আর্গান্ড চিত্রে z এর চতুর্ভাগ নির্ণয় করে tan⁻¹|y/x| সংশোধন।","arg z = ${v}$।"]}],"concept":["মুখ্য আর্গুমেন্ট −π < θ ≤ π।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$z = \sqrt{3} + i$ এর মুখ্য আর্গুমেন্ট কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{\\pi}{6}$"},{"key":"b","text":"$\\frac{5\\pi}{6}$"},{"key":"c","text":"$\\frac{\\pi}{6}$"},{"key":"d","text":"$\\frac{\\pi}{3}$"}]$j$::jsonb, 'engine:HM2.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$$z = \sqrt{3} + i$ এর মুখ্য আর্গুমেন্ট কত?$j$ and x.source_note = 'engine:HM2.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$আর্গান্ড চিত্রে z এর চতুর্ভাগ নির্ণয় করে tan⁻¹|y/x| সংশোধন।
arg z = $\frac{\pi}{6}$।

অন্যগুলো কেন নয়:
- **ক:** tan⁻¹|y/x| থেকে চতুর্ভাগ অনুযায়ী সংশোধন করো।
- **খ:** মুখ্য আর্গুমেন্ট (−π, π] ব্যবধিতে।
- **ঘ:** z কোন চতুর্ভাগে আছে দেখো।

> মুখ্য আর্গুমেন্ট −π < θ ≤ π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$z = \sqrt{3} + i$ এর মুখ্য আর্গুমেন্ট কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{\\pi}{6}$"},{"key":"b","text":"$-\\frac{\\pi}{6}$"},{"key":"c","text":"$\\frac{5\\pi}{6}$"},{"key":"d","text":"$\\frac{\\pi}{3}$"}]$j$::jsonb, 'engine:HM2.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$$z = \sqrt{3} + i$ এর মুখ্য আর্গুমেন্ট কত?$j$ and x.source_note = 'engine:HM2.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$আর্গান্ড চিত্রে z এর চতুর্ভাগ নির্ণয় করে tan⁻¹|y/x| সংশোধন।
arg z = $\frac{\pi}{6}$।

অন্যগুলো কেন নয়:
- **খ:** tan⁻¹|y/x| থেকে চতুর্ভাগ অনুযায়ী সংশোধন করো।
- **গ:** মুখ্য আর্গুমেন্ট (−π, π] ব্যবধিতে।
- **ঘ:** z কোন চতুর্ভাগে আছে দেখো।

> মুখ্য আর্গুমেন্ট −π < θ ≤ π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$z = \sqrt{3} + i$ এর মুখ্য আর্গুমেন্ট কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{\\pi}{6}$"},{"key":"b","text":"$\\frac{5\\pi}{6}$"},{"key":"c","text":"$\\frac{\\pi}{3}$"},{"key":"d","text":"$-\\frac{\\pi}{6}$"}]$j$::jsonb, 'engine:HM2.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$$z = \sqrt{3} + i$ এর মুখ্য আর্গুমেন্ট কত?$j$ and x.source_note = 'engine:HM2.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$আর্গান্ড চিত্রে z এর চতুর্ভাগ নির্ণয় করে tan⁻¹|y/x| সংশোধন।
arg z = $\frac{\pi}{6}$।

অন্যগুলো কেন নয়:
- **খ:** মুখ্য আর্গুমেন্ট (−π, π] ব্যবধিতে।
- **গ:** z কোন চতুর্ভাগে আছে দেখো।
- **ঘ:** tan⁻¹|y/x| থেকে চতুর্ভাগ অনুযায়ী সংশোধন করো।

> মুখ্য আর্গুমেন্ট −π < θ ≤ π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$z = 1 + i$ এর মুখ্য আর্গুমেন্ট কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{3\\pi}{4}$"},{"key":"b","text":"$\\frac{\\pi}{4}$"},{"key":"c","text":"$-\\frac{\\pi}{4}$"},{"key":"d","text":"$\\frac{\\pi}{2}$"}]$j$::jsonb, 'engine:HM2.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$$z = 1 + i$ এর মুখ্য আর্গুমেন্ট কত?$j$ and x.source_note = 'engine:HM2.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$আর্গান্ড চিত্রে z এর চতুর্ভাগ নির্ণয় করে tan⁻¹|y/x| সংশোধন।
arg z = $\frac{\pi}{4}$।

অন্যগুলো কেন নয়:
- **ক:** tan⁻¹|y/x| থেকে চতুর্ভাগ অনুযায়ী সংশোধন করো।
- **গ:** z কোন চতুর্ভাগে আছে দেখো।
- **ঘ:** মুখ্য আর্গুমেন্ট (−π, π] ব্যবধিতে।

> মুখ্য আর্গুমেন্ট −π < θ ≤ π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$z = -1 - i$ এর মুখ্য আর্গুমেন্ট কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{\\pi}{4}$"},{"key":"b","text":"$-\\frac{\\pi}{4}$"},{"key":"c","text":"$\\frac{3\\pi}{4}$"},{"key":"d","text":"$-\\frac{3\\pi}{4}$"}]$j$::jsonb, 'engine:HM2.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$$z = -1 - i$ এর মুখ্য আর্গুমেন্ট কত?$j$ and x.source_note = 'engine:HM2.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$আর্গান্ড চিত্রে z এর চতুর্ভাগ নির্ণয় করে tan⁻¹|y/x| সংশোধন।
arg z = $-\frac{3\pi}{4}$।

অন্যগুলো কেন নয়:
- **ক:** z কোন চতুর্ভাগে আছে দেখো।
- **খ:** মুখ্য আর্গুমেন্ট (−π, π] ব্যবধিতে।
- **গ:** tan⁻¹|y/x| থেকে চতুর্ভাগ অনুযায়ী সংশোধন করো।

> মুখ্য আর্গুমেন্ট −π < θ ≤ π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$z = 1 + i$ এর মুখ্য আর্গুমেন্ট কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{\\pi}{4}$"},{"key":"b","text":"$\\frac{\\pi}{2}$"},{"key":"c","text":"$\\frac{\\pi}{4}$"},{"key":"d","text":"$\\frac{3\\pi}{4}$"}]$j$::jsonb, 'engine:HM2.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$$z = 1 + i$ এর মুখ্য আর্গুমেন্ট কত?$j$ and x.source_note = 'engine:HM2.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$আর্গান্ড চিত্রে z এর চতুর্ভাগ নির্ণয় করে tan⁻¹|y/x| সংশোধন।
arg z = $\frac{\pi}{4}$।

অন্যগুলো কেন নয়:
- **ক:** z কোন চতুর্ভাগে আছে দেখো।
- **খ:** মুখ্য আর্গুমেন্ট (−π, π] ব্যবধিতে।
- **ঘ:** tan⁻¹|y/x| থেকে চতুর্ভাগ অনুযায়ী সংশোধন করো।

> মুখ্য আর্গুমেন্ট −π < θ ≤ π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$z = 1 + i$ এর মুখ্য আর্গুমেন্ট কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{\\pi}{4}$"},{"key":"b","text":"$\\frac{3\\pi}{4}$"},{"key":"c","text":"$\\frac{\\pi}{2}$"},{"key":"d","text":"$\\frac{\\pi}{4}$"}]$j$::jsonb, 'engine:HM2.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$$z = 1 + i$ এর মুখ্য আর্গুমেন্ট কত?$j$ and x.source_note = 'engine:HM2.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$আর্গান্ড চিত্রে z এর চতুর্ভাগ নির্ণয় করে tan⁻¹|y/x| সংশোধন।
arg z = $\frac{\pi}{4}$।

অন্যগুলো কেন নয়:
- **ক:** z কোন চতুর্ভাগে আছে দেখো।
- **খ:** tan⁻¹|y/x| থেকে চতুর্ভাগ অনুযায়ী সংশোধন করো।
- **গ:** মুখ্য আর্গুমেন্ট (−π, π] ব্যবধিতে।

> মুখ্য আর্গুমেন্ট −π < θ ≤ π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$z = -1 + i$ এর মুখ্য আর্গুমেন্ট কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{3\\pi}{4}$"},{"key":"b","text":"$\\frac{\\pi}{4}$"},{"key":"c","text":"$-\\frac{\\pi}{4}$"},{"key":"d","text":"$-\\frac{3\\pi}{4}$"}]$j$::jsonb, 'engine:HM2.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$$z = -1 + i$ এর মুখ্য আর্গুমেন্ট কত?$j$ and x.source_note = 'engine:HM2.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$আর্গান্ড চিত্রে z এর চতুর্ভাগ নির্ণয় করে tan⁻¹|y/x| সংশোধন।
arg z = $\frac{3\pi}{4}$।

অন্যগুলো কেন নয়:
- **খ:** tan⁻¹|y/x| থেকে চতুর্ভাগ অনুযায়ী সংশোধন করো।
- **গ:** z কোন চতুর্ভাগে আছে দেখো।
- **ঘ:** মুখ্য আর্গুমেন্ট (−π, π] ব্যবধিতে।

> মুখ্য আর্গুমেন্ট −π < θ ≤ π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$z = -1 + i$ এর মুখ্য আর্গুমেন্ট কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{\\pi}{4}$"},{"key":"b","text":"$\\frac{3\\pi}{4}$"},{"key":"c","text":"$-\\frac{3\\pi}{4}$"},{"key":"d","text":"$-\\frac{\\pi}{4}$"}]$j$::jsonb, 'engine:HM2.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$$z = -1 + i$ এর মুখ্য আর্গুমেন্ট কত?$j$ and x.source_note = 'engine:HM2.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$আর্গান্ড চিত্রে z এর চতুর্ভাগ নির্ণয় করে tan⁻¹|y/x| সংশোধন।
arg z = $\frac{3\pi}{4}$।

অন্যগুলো কেন নয়:
- **ক:** tan⁻¹|y/x| থেকে চতুর্ভাগ অনুযায়ী সংশোধন করো।
- **গ:** মুখ্য আর্গুমেন্ট (−π, π] ব্যবধিতে।
- **ঘ:** z কোন চতুর্ভাগে আছে দেখো।

> মুখ্য আর্গুমেন্ট −π < θ ≤ π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$z = -1 - i$ এর মুখ্য আর্গুমেন্ট কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{3\\pi}{4}$"},{"key":"b","text":"$-\\frac{\\pi}{4}$"},{"key":"c","text":"$\\frac{3\\pi}{4}$"},{"key":"d","text":"$\\frac{\\pi}{4}$"}]$j$::jsonb, 'engine:HM2.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$$z = -1 - i$ এর মুখ্য আর্গুমেন্ট কত?$j$ and x.source_note = 'engine:HM2.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$আর্গান্ড চিত্রে z এর চতুর্ভাগ নির্ণয় করে tan⁻¹|y/x| সংশোধন।
arg z = $-\frac{3\pi}{4}$।

অন্যগুলো কেন নয়:
- **খ:** মুখ্য আর্গুমেন্ট (−π, π] ব্যবধিতে।
- **গ:** tan⁻¹|y/x| থেকে চতুর্ভাগ অনুযায়ী সংশোধন করো।
- **ঘ:** z কোন চতুর্ভাগে আছে দেখো।

> মুখ্য আর্গুমেন্ট −π < θ ≤ π।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.3.3.t001', pg_temp.tid('hmath2', 3, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.3.3.t001","topic":3,"level":2,"vars":{"z":{"set":[1]}},"contexts":[{"p":5,"q":12,"a":3,"b":2},{"p":-3,"q":4,"a":1,"b":2},{"p":3,"q":4,"a":2,"b":1},{"p":-5,"q":12,"a":2,"b":3},{"p":8,"q":6,"a":3,"b":1},{"p":15,"q":8,"a":4,"b":1}],"variants":[{"stems":["${p} + {q}i$ এর বর্গমূল কোনটি?"],"answer_text":"±({a} + {b}i)","distractors":[{"text":"±({b} + {a}i)","why":"(x + iy)² = x² − y² + 2xyi মিলাও।"},{"text":"±({a} − {b}i)","why":"কাল্পনিক অংশ ধনাত্মক বলে x ও y একই চিহ্নের।"},{"text":"±({=a*a} + {=b*b}i)","why":"বর্গ নয়, বর্গমূল।"}],"solution":["(x + iy)² = {p} + {q}i → x² − y² = {p}, 2xy = {q}।","x = {a}, y = {b} → ±({a} + {b}i)।"]}],"concept":["x² + y² = |z| ব্যবহার করে দ্রুত সমাধান।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$-5 + 12i$ এর বর্গমূল কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"±(2 + 3i)"},{"key":"b","text":"±(3 + 2i)"},{"key":"c","text":"±(2 − 3i)"},{"key":"d","text":"±(4 + 9i)"}]$j$::jsonb, 'engine:HM2.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 3) and not exists (select 1 from questions x where x.body = $j$$-5 + 12i$ এর বর্গমূল কোনটি?$j$ and x.source_note = 'engine:HM2.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$(x + iy)² = −5 + 12i → x² − y² = −5, 2xy = 12।
x = 2, y = 3 → ±(2 + 3i)।

অন্যগুলো কেন নয়:
- **খ:** (x + iy)² = x² − y² + 2xyi মিলাও।
- **গ:** কাল্পনিক অংশ ধনাত্মক বলে x ও y একই চিহ্নের।
- **ঘ:** বর্গ নয়, বর্গমূল।

> x² + y² = |z| ব্যবহার করে দ্রুত সমাধান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$5 + 12i$ এর বর্গমূল কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"±(2 + 3i)"},{"key":"b","text":"±(9 + 4i)"},{"key":"c","text":"±(3 − 2i)"},{"key":"d","text":"±(3 + 2i)"}]$j$::jsonb, 'engine:HM2.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 3) and not exists (select 1 from questions x where x.body = $j$$5 + 12i$ এর বর্গমূল কোনটি?$j$ and x.source_note = 'engine:HM2.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$(x + iy)² = 5 + 12i → x² − y² = 5, 2xy = 12।
x = 3, y = 2 → ±(3 + 2i)।

অন্যগুলো কেন নয়:
- **ক:** (x + iy)² = x² − y² + 2xyi মিলাও।
- **খ:** বর্গ নয়, বর্গমূল।
- **গ:** কাল্পনিক অংশ ধনাত্মক বলে x ও y একই চিহ্নের।

> x² + y² = |z| ব্যবহার করে দ্রুত সমাধান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$5 + 12i$ এর বর্গমূল কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"±(2 + 3i)"},{"key":"b","text":"±(9 + 4i)"},{"key":"c","text":"±(3 + 2i)"},{"key":"d","text":"±(3 − 2i)"}]$j$::jsonb, 'engine:HM2.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 3) and not exists (select 1 from questions x where x.body = $j$$5 + 12i$ এর বর্গমূল কোনটি?$j$ and x.source_note = 'engine:HM2.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$(x + iy)² = 5 + 12i → x² − y² = 5, 2xy = 12।
x = 3, y = 2 → ±(3 + 2i)।

অন্যগুলো কেন নয়:
- **ক:** (x + iy)² = x² − y² + 2xyi মিলাও।
- **খ:** বর্গ নয়, বর্গমূল।
- **ঘ:** কাল্পনিক অংশ ধনাত্মক বলে x ও y একই চিহ্নের।

> x² + y² = |z| ব্যবহার করে দ্রুত সমাধান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$-3 + 4i$ এর বর্গমূল কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"±(1 + 4i)"},{"key":"b","text":"±(1 + 2i)"},{"key":"c","text":"±(2 + 1i)"},{"key":"d","text":"±(1 − 2i)"}]$j$::jsonb, 'engine:HM2.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 3) and not exists (select 1 from questions x where x.body = $j$$-3 + 4i$ এর বর্গমূল কোনটি?$j$ and x.source_note = 'engine:HM2.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$(x + iy)² = −3 + 4i → x² − y² = −3, 2xy = 4।
x = 1, y = 2 → ±(1 + 2i)।

অন্যগুলো কেন নয়:
- **ক:** বর্গ নয়, বর্গমূল।
- **গ:** (x + iy)² = x² − y² + 2xyi মিলাও।
- **ঘ:** কাল্পনিক অংশ ধনাত্মক বলে x ও y একই চিহ্নের।

> x² + y² = |z| ব্যবহার করে দ্রুত সমাধান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$8 + 6i$ এর বর্গমূল কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"±(3 − 1i)"},{"key":"b","text":"±(3 + 1i)"},{"key":"c","text":"±(9 + 1i)"},{"key":"d","text":"±(1 + 3i)"}]$j$::jsonb, 'engine:HM2.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 3) and not exists (select 1 from questions x where x.body = $j$$8 + 6i$ এর বর্গমূল কোনটি?$j$ and x.source_note = 'engine:HM2.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$(x + iy)² = 8 + 6i → x² − y² = 8, 2xy = 6।
x = 3, y = 1 → ±(3 + 1i)।

অন্যগুলো কেন নয়:
- **ক:** কাল্পনিক অংশ ধনাত্মক বলে x ও y একই চিহ্নের।
- **গ:** বর্গ নয়, বর্গমূল।
- **ঘ:** (x + iy)² = x² − y² + 2xyi মিলাও।

> x² + y² = |z| ব্যবহার করে দ্রুত সমাধান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$-3 + 4i$ এর বর্গমূল কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"±(1 + 2i)"},{"key":"b","text":"±(1 + 4i)"},{"key":"c","text":"±(1 − 2i)"},{"key":"d","text":"±(2 + 1i)"}]$j$::jsonb, 'engine:HM2.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 3) and not exists (select 1 from questions x where x.body = $j$$-3 + 4i$ এর বর্গমূল কোনটি?$j$ and x.source_note = 'engine:HM2.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$(x + iy)² = −3 + 4i → x² − y² = −3, 2xy = 4।
x = 1, y = 2 → ±(1 + 2i)।

অন্যগুলো কেন নয়:
- **খ:** বর্গ নয়, বর্গমূল।
- **গ:** কাল্পনিক অংশ ধনাত্মক বলে x ও y একই চিহ্নের।
- **ঘ:** (x + iy)² = x² − y² + 2xyi মিলাও।

> x² + y² = |z| ব্যবহার করে দ্রুত সমাধান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$-3 + 4i$ এর বর্গমূল কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"±(1 + 4i)"},{"key":"b","text":"±(1 + 2i)"},{"key":"c","text":"±(1 − 2i)"},{"key":"d","text":"±(2 + 1i)"}]$j$::jsonb, 'engine:HM2.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 3) and not exists (select 1 from questions x where x.body = $j$$-3 + 4i$ এর বর্গমূল কোনটি?$j$ and x.source_note = 'engine:HM2.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$(x + iy)² = −3 + 4i → x² − y² = −3, 2xy = 4।
x = 1, y = 2 → ±(1 + 2i)।

অন্যগুলো কেন নয়:
- **ক:** বর্গ নয়, বর্গমূল।
- **গ:** কাল্পনিক অংশ ধনাত্মক বলে x ও y একই চিহ্নের।
- **ঘ:** (x + iy)² = x² − y² + 2xyi মিলাও।

> x² + y² = |z| ব্যবহার করে দ্রুত সমাধান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$-3 + 4i$ এর বর্গমূল কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"±(1 − 2i)"},{"key":"b","text":"±(2 + 1i)"},{"key":"c","text":"±(1 + 2i)"},{"key":"d","text":"±(1 + 4i)"}]$j$::jsonb, 'engine:HM2.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 3) and not exists (select 1 from questions x where x.body = $j$$-3 + 4i$ এর বর্গমূল কোনটি?$j$ and x.source_note = 'engine:HM2.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$(x + iy)² = −3 + 4i → x² − y² = −3, 2xy = 4।
x = 1, y = 2 → ±(1 + 2i)।

অন্যগুলো কেন নয়:
- **ক:** কাল্পনিক অংশ ধনাত্মক বলে x ও y একই চিহ্নের।
- **খ:** (x + iy)² = x² − y² + 2xyi মিলাও।
- **ঘ:** বর্গ নয়, বর্গমূল।

> x² + y² = |z| ব্যবহার করে দ্রুত সমাধান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$3 + 4i$ এর বর্গমূল কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"±(4 + 1i)"},{"key":"b","text":"±(2 + 1i)"},{"key":"c","text":"±(1 + 2i)"},{"key":"d","text":"±(2 − 1i)"}]$j$::jsonb, 'engine:HM2.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 3) and not exists (select 1 from questions x where x.body = $j$$3 + 4i$ এর বর্গমূল কোনটি?$j$ and x.source_note = 'engine:HM2.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$(x + iy)² = 3 + 4i → x² − y² = 3, 2xy = 4।
x = 2, y = 1 → ±(2 + 1i)।

অন্যগুলো কেন নয়:
- **ক:** বর্গ নয়, বর্গমূল।
- **গ:** (x + iy)² = x² − y² + 2xyi মিলাও।
- **ঘ:** কাল্পনিক অংশ ধনাত্মক বলে x ও y একই চিহ্নের।

> x² + y² = |z| ব্যবহার করে দ্রুত সমাধান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$8 + 6i$ এর বর্গমূল কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"±(9 + 1i)"},{"key":"b","text":"±(3 − 1i)"},{"key":"c","text":"±(3 + 1i)"},{"key":"d","text":"±(1 + 3i)"}]$j$::jsonb, 'engine:HM2.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 3) and not exists (select 1 from questions x where x.body = $j$$8 + 6i$ এর বর্গমূল কোনটি?$j$ and x.source_note = 'engine:HM2.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$(x + iy)² = 8 + 6i → x² − y² = 8, 2xy = 6।
x = 3, y = 1 → ±(3 + 1i)।

অন্যগুলো কেন নয়:
- **ক:** বর্গ নয়, বর্গমূল।
- **খ:** কাল্পনিক অংশ ধনাত্মক বলে x ও y একই চিহ্নের।
- **ঘ:** (x + iy)² = x² − y² + 2xyi মিলাও।

> x² + y² = |z| ব্যবহার করে দ্রুত সমাধান।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.3.4.t001', pg_temp.tid('hmath2', 3, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.3.4.t001","topic":4,"level":2,"vars":{"n":{"set":[4,5,7,8,10,11]}},"variants":[{"stems":["ω এককের একটি কাল্পনিক ঘনমূল হলে $1 + \\omega + \\omega^2$ এর সাথে $\\omega^n$ যোগ করে প্রাপ্ত মান কোনটির সমান হবে, যখন n = 3 এর গুণিতক? (এখানে n = {=3*n})"],"answer":"1","format":"int","positive":true,"distractors":[{"expr":"0","why":"ω³ = 1, তাই ωⁿ = 1।"},{"expr":"-1","why":"1 + ω + ω² = 0।"},{"expr":"3","why":"শুধু ωⁿ যোগ হলো।"}],"solution":["1 + ω + ω² = 0 এবং ω³ = 1।","যোগফল = 0 + 1 = 1।"]}],"concept":["ω = (−1 + √3 i)/2, ω³ = 1, 1 + ω + ω² = 0।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ω এককের একটি কাল্পনিক ঘনমূল হলে $1 + \omega + \omega^2$ এর সাথে $\omega^n$ যোগ করে প্রাপ্ত মান কোনটির সমান হবে, যখন n = 3 এর গুণিতক? (এখানে n = 15)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"3"},{"key":"c","text":"1"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:HM2.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 4) and not exists (select 1 from questions x where x.body = $j$ω এককের একটি কাল্পনিক ঘনমূল হলে $1 + \omega + \omega^2$ এর সাথে $\omega^n$ যোগ করে প্রাপ্ত মান কোনটির সমান হবে, যখন n = 3 এর গুণিতক? (এখানে n = 15)$j$ and x.source_note = 'engine:HM2.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$1 + ω + ω² = 0 এবং ω³ = 1।
যোগফল = 0 + 1 = 1।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** শুধু ωⁿ যোগ হলো।
- **ঘ:** ω³ = 1, তাই ωⁿ = 1।

> ω = (−1 + √3 i)/2, ω³ = 1, 1 + ω + ω² = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ω এককের একটি কাল্পনিক ঘনমূল হলে $1 + \omega + \omega^2$ এর সাথে $\omega^n$ যোগ করে প্রাপ্ত মান কোনটির সমান হবে, যখন n = 3 এর গুণিতক? (এখানে n = 30)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"3"},{"key":"c","text":"0"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM2.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 4) and not exists (select 1 from questions x where x.body = $j$ω এককের একটি কাল্পনিক ঘনমূল হলে $1 + \omega + \omega^2$ এর সাথে $\omega^n$ যোগ করে প্রাপ্ত মান কোনটির সমান হবে, যখন n = 3 এর গুণিতক? (এখানে n = 30)$j$ and x.source_note = 'engine:HM2.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$1 + ω + ω² = 0 এবং ω³ = 1।
যোগফল = 0 + 1 = 1।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** শুধু ωⁿ যোগ হলো।
- **গ:** ω³ = 1, তাই ωⁿ = 1।

> ω = (−1 + √3 i)/2, ω³ = 1, 1 + ω + ω² = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ω এককের একটি কাল্পনিক ঘনমূল হলে $1 + \omega + \omega^2$ এর সাথে $\omega^n$ যোগ করে প্রাপ্ত মান কোনটির সমান হবে, যখন n = 3 এর গুণিতক? (এখানে n = 33)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0"},{"key":"b","text":"3"},{"key":"c","text":"2"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM2.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 4) and not exists (select 1 from questions x where x.body = $j$ω এককের একটি কাল্পনিক ঘনমূল হলে $1 + \omega + \omega^2$ এর সাথে $\omega^n$ যোগ করে প্রাপ্ত মান কোনটির সমান হবে, যখন n = 3 এর গুণিতক? (এখানে n = 33)$j$ and x.source_note = 'engine:HM2.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$1 + ω + ω² = 0 এবং ω³ = 1।
যোগফল = 0 + 1 = 1।

অন্যগুলো কেন নয়:
- **ক:** ω³ = 1, তাই ωⁿ = 1।
- **খ:** শুধু ωⁿ যোগ হলো।
- **গ:** A common slip value — recheck each step.

> ω = (−1 + √3 i)/2, ω³ = 1, 1 + ω + ω² = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ω এককের একটি কাল্পনিক ঘনমূল হলে $1 + \omega + \omega^2$ এর সাথে $\omega^n$ যোগ করে প্রাপ্ত মান কোনটির সমান হবে, যখন n = 3 এর গুণিতক? (এখানে n = 30)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0"},{"key":"b","text":"2"},{"key":"c","text":"1"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM2.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 4) and not exists (select 1 from questions x where x.body = $j$ω এককের একটি কাল্পনিক ঘনমূল হলে $1 + \omega + \omega^2$ এর সাথে $\omega^n$ যোগ করে প্রাপ্ত মান কোনটির সমান হবে, যখন n = 3 এর গুণিতক? (এখানে n = 30)$j$ and x.source_note = 'engine:HM2.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$1 + ω + ω² = 0 এবং ω³ = 1।
যোগফল = 0 + 1 = 1।

অন্যগুলো কেন নয়:
- **ক:** ω³ = 1, তাই ωⁿ = 1।
- **খ:** A common slip value — recheck each step.
- **ঘ:** শুধু ωⁿ যোগ হলো।

> ω = (−1 + √3 i)/2, ω³ = 1, 1 + ω + ω² = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ω এককের একটি কাল্পনিক ঘনমূল হলে $1 + \omega + \omega^2$ এর সাথে $\omega^n$ যোগ করে প্রাপ্ত মান কোনটির সমান হবে, যখন n = 3 এর গুণিতক? (এখানে n = 30)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"3"},{"key":"c","text":"0"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM2.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 4) and not exists (select 1 from questions x where x.body = $j$ω এককের একটি কাল্পনিক ঘনমূল হলে $1 + \omega + \omega^2$ এর সাথে $\omega^n$ যোগ করে প্রাপ্ত মান কোনটির সমান হবে, যখন n = 3 এর গুণিতক? (এখানে n = 30)$j$ and x.source_note = 'engine:HM2.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$1 + ω + ω² = 0 এবং ω³ = 1।
যোগফল = 0 + 1 = 1।

অন্যগুলো কেন নয়:
- **খ:** শুধু ωⁿ যোগ হলো।
- **গ:** ω³ = 1, তাই ωⁿ = 1।
- **ঘ:** A common slip value — recheck each step.

> ω = (−1 + √3 i)/2, ω³ = 1, 1 + ω + ω² = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ω এককের একটি কাল্পনিক ঘনমূল হলে $1 + \omega + \omega^2$ এর সাথে $\omega^n$ যোগ করে প্রাপ্ত মান কোনটির সমান হবে, যখন n = 3 এর গুণিতক? (এখানে n = 24)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"3"},{"key":"c","text":"1"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:HM2.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 4) and not exists (select 1 from questions x where x.body = $j$ω এককের একটি কাল্পনিক ঘনমূল হলে $1 + \omega + \omega^2$ এর সাথে $\omega^n$ যোগ করে প্রাপ্ত মান কোনটির সমান হবে, যখন n = 3 এর গুণিতক? (এখানে n = 24)$j$ and x.source_note = 'engine:HM2.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$1 + ω + ω² = 0 এবং ω³ = 1।
যোগফল = 0 + 1 = 1।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** শুধু ωⁿ যোগ হলো।
- **ঘ:** ω³ = 1, তাই ωⁿ = 1।

> ω = (−1 + √3 i)/2, ω³ = 1, 1 + ω + ω² = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ω এককের একটি কাল্পনিক ঘনমূল হলে $1 + \omega + \omega^2$ এর সাথে $\omega^n$ যোগ করে প্রাপ্ত মান কোনটির সমান হবে, যখন n = 3 এর গুণিতক? (এখানে n = 15)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"0"},{"key":"c","text":"1"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM2.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 4) and not exists (select 1 from questions x where x.body = $j$ω এককের একটি কাল্পনিক ঘনমূল হলে $1 + \omega + \omega^2$ এর সাথে $\omega^n$ যোগ করে প্রাপ্ত মান কোনটির সমান হবে, যখন n = 3 এর গুণিতক? (এখানে n = 15)$j$ and x.source_note = 'engine:HM2.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$1 + ω + ω² = 0 এবং ω³ = 1।
যোগফল = 0 + 1 = 1।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** ω³ = 1, তাই ωⁿ = 1।
- **ঘ:** শুধু ωⁿ যোগ হলো।

> ω = (−1 + √3 i)/2, ω³ = 1, 1 + ω + ω² = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ω এককের একটি কাল্পনিক ঘনমূল হলে $1 + \omega + \omega^2$ এর সাথে $\omega^n$ যোগ করে প্রাপ্ত মান কোনটির সমান হবে, যখন n = 3 এর গুণিতক? (এখানে n = 15)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"3"},{"key":"c","text":"0"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM2.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 4) and not exists (select 1 from questions x where x.body = $j$ω এককের একটি কাল্পনিক ঘনমূল হলে $1 + \omega + \omega^2$ এর সাথে $\omega^n$ যোগ করে প্রাপ্ত মান কোনটির সমান হবে, যখন n = 3 এর গুণিতক? (এখানে n = 15)$j$ and x.source_note = 'engine:HM2.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$1 + ω + ω² = 0 এবং ω³ = 1।
যোগফল = 0 + 1 = 1।

অন্যগুলো কেন নয়:
- **খ:** শুধু ωⁿ যোগ হলো।
- **গ:** ω³ = 1, তাই ωⁿ = 1।
- **ঘ:** A common slip value — recheck each step.

> ω = (−1 + √3 i)/2, ω³ = 1, 1 + ω + ω² = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ω এককের একটি কাল্পনিক ঘনমূল হলে $1 + \omega + \omega^2$ এর সাথে $\omega^n$ যোগ করে প্রাপ্ত মান কোনটির সমান হবে, যখন n = 3 এর গুণিতক? (এখানে n = 21)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"3"},{"key":"c","text":"1"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:HM2.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 4) and not exists (select 1 from questions x where x.body = $j$ω এককের একটি কাল্পনিক ঘনমূল হলে $1 + \omega + \omega^2$ এর সাথে $\omega^n$ যোগ করে প্রাপ্ত মান কোনটির সমান হবে, যখন n = 3 এর গুণিতক? (এখানে n = 21)$j$ and x.source_note = 'engine:HM2.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$1 + ω + ω² = 0 এবং ω³ = 1।
যোগফল = 0 + 1 = 1।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** শুধু ωⁿ যোগ হলো।
- **ঘ:** ω³ = 1, তাই ωⁿ = 1।

> ω = (−1 + √3 i)/2, ω³ = 1, 1 + ω + ω² = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ω এককের একটি কাল্পনিক ঘনমূল হলে $1 + \omega + \omega^2$ এর সাথে $\omega^n$ যোগ করে প্রাপ্ত মান কোনটির সমান হবে, যখন n = 3 এর গুণিতক? (এখানে n = 33)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"0"},{"key":"c","text":"2"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM2.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 4) and not exists (select 1 from questions x where x.body = $j$ω এককের একটি কাল্পনিক ঘনমূল হলে $1 + \omega + \omega^2$ এর সাথে $\omega^n$ যোগ করে প্রাপ্ত মান কোনটির সমান হবে, যখন n = 3 এর গুণিতক? (এখানে n = 33)$j$ and x.source_note = 'engine:HM2.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$1 + ω + ω² = 0 এবং ω³ = 1।
যোগফল = 0 + 1 = 1।

অন্যগুলো কেন নয়:
- **খ:** ω³ = 1, তাই ωⁿ = 1।
- **গ:** A common slip value — recheck each step.
- **ঘ:** শুধু ωⁿ যোগ হলো।

> ω = (−1 + √3 i)/2, ω³ = 1, 1 + ω + ω² = 0।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.3.5.t001', pg_temp.tid('hmath2', 3, 5), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.3.5.t001","topic":5,"level":2,"vars":{"n":{"set":[4,6,8,12]}},"variants":[{"stems":["দ্য ময়ভারের উপপাদ্য অনুযায়ী $(\\cos 15^\\circ + i\\sin 15^\\circ)^n$ এর বাস্তব অংশ কত, যখন n = {n}?"],"answer":"cos(15*n)","format":"exact","positive":false,"distractors":[{"expr":"sin(15*n)","why":"এটা কাল্পনিক অংশ।"},{"expr":"cos(15)*n","why":"কোণ n গুণ হয়।"},{"expr":"cos(15*n)*n","why":"মডুলাস 1।"}],"solution":["(cosθ + i sinθ)ⁿ = cos nθ + i sin nθ।","বাস্তব অংশ = cos {=15*n}° = {=cos(15*n)|exact}।"]}],"concept":["দ্য ময়ভার: (cosθ + i sinθ)ⁿ = cos nθ + i sin nθ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্য ময়ভারের উপপাদ্য অনুযায়ী $(\cos 15^\circ + i\sin 15^\circ)^n$ এর বাস্তব অংশ কত, যখন n = 12?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0"},{"key":"b","text":"−12"},{"key":"c","text":"−1"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:HM2.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 5) and not exists (select 1 from questions x where x.body = $j$দ্য ময়ভারের উপপাদ্য অনুযায়ী $(\cos 15^\circ + i\sin 15^\circ)^n$ এর বাস্তব অংশ কত, যখন n = 12?$j$ and x.source_note = 'engine:HM2.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$(cosθ + i sinθ)ⁿ = cos nθ + i sin nθ।
বাস্তব অংশ = cos 180° = −1।

অন্যগুলো কেন নয়:
- **ক:** এটা কাল্পনিক অংশ।
- **খ:** মডুলাস 1।
- **ঘ:** A common slip value — recheck each step.

> দ্য ময়ভার: (cosθ + i sinθ)ⁿ = cos nθ + i sin nθ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্য ময়ভারের উপপাদ্য অনুযায়ী $(\cos 15^\circ + i\sin 15^\circ)^n$ এর বাস্তব অংশ কত, যখন n = 12?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−1"},{"key":"b","text":"−12"},{"key":"c","text":"−2"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:HM2.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 5) and not exists (select 1 from questions x where x.body = $j$দ্য ময়ভারের উপপাদ্য অনুযায়ী $(\cos 15^\circ + i\sin 15^\circ)^n$ এর বাস্তব অংশ কত, যখন n = 12?$j$ and x.source_note = 'engine:HM2.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$(cosθ + i sinθ)ⁿ = cos nθ + i sin nθ।
বাস্তব অংশ = cos 180° = −1।

অন্যগুলো কেন নয়:
- **খ:** মডুলাস 1।
- **গ:** A common slip value — recheck each step.
- **ঘ:** এটা কাল্পনিক অংশ।

> দ্য ময়ভার: (cosθ + i sinθ)ⁿ = cos nθ + i sin nθ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্য ময়ভারের উপপাদ্য অনুযায়ী $(\cos 15^\circ + i\sin 15^\circ)^n$ এর বাস্তব অংশ কত, যখন n = 4?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"$\\frac{\\sqrt{3}}{2}$"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM2.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 5) and not exists (select 1 from questions x where x.body = $j$দ্য ময়ভারের উপপাদ্য অনুযায়ী $(\cos 15^\circ + i\sin 15^\circ)^n$ এর বাস্তব অংশ কত, যখন n = 4?$j$ and x.source_note = 'engine:HM2.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$(cosθ + i sinθ)ⁿ = cos nθ + i sin nθ।
বাস্তব অংশ = cos 60° = $\frac{1}{2}$।

অন্যগুলো কেন নয়:
- **ক:** মডুলাস 1।
- **খ:** এটা কাল্পনিক অংশ।
- **ঘ:** A common slip value — recheck each step.

> দ্য ময়ভার: (cosθ + i sinθ)ⁿ = cos nθ + i sin nθ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্য ময়ভারের উপপাদ্য অনুযায়ী $(\cos 15^\circ + i\sin 15^\circ)^n$ এর বাস্তব অংশ কত, যখন n = 12?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−1"},{"key":"b","text":"0"},{"key":"c","text":"−12"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:HM2.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 5) and not exists (select 1 from questions x where x.body = $j$দ্য ময়ভারের উপপাদ্য অনুযায়ী $(\cos 15^\circ + i\sin 15^\circ)^n$ এর বাস্তব অংশ কত, যখন n = 12?$j$ and x.source_note = 'engine:HM2.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$(cosθ + i sinθ)ⁿ = cos nθ + i sin nθ।
বাস্তব অংশ = cos 180° = −1।

অন্যগুলো কেন নয়:
- **খ:** এটা কাল্পনিক অংশ।
- **গ:** মডুলাস 1।
- **ঘ:** A common slip value — recheck each step.

> দ্য ময়ভার: (cosθ + i sinθ)ⁿ = cos nθ + i sin nθ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্য ময়ভারের উপপাদ্য অনুযায়ী $(\cos 15^\circ + i\sin 15^\circ)^n$ এর বাস্তব অংশ কত, যখন n = 4?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"1"},{"key":"d","text":"$\\frac{\\sqrt{3}}{2}$"}]$j$::jsonb, 'engine:HM2.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 5) and not exists (select 1 from questions x where x.body = $j$দ্য ময়ভারের উপপাদ্য অনুযায়ী $(\cos 15^\circ + i\sin 15^\circ)^n$ এর বাস্তব অংশ কত, যখন n = 4?$j$ and x.source_note = 'engine:HM2.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$(cosθ + i sinθ)ⁿ = cos nθ + i sin nθ।
বাস্তব অংশ = cos 60° = $\frac{1}{2}$।

অন্যগুলো কেন নয়:
- **ক:** মডুলাস 1।
- **গ:** A common slip value — recheck each step.
- **ঘ:** এটা কাল্পনিক অংশ।

> দ্য ময়ভার: (cosθ + i sinθ)ⁿ = cos nθ + i sin nθ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্য ময়ভারের উপপাদ্য অনুযায়ী $(\cos 15^\circ + i\sin 15^\circ)^n$ এর বাস্তব অংশ কত, যখন n = 8?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−1"},{"key":"b","text":"$\\frac{\\sqrt{3}}{2}$"},{"key":"c","text":"$-\\frac{1}{2}$"},{"key":"d","text":"−4"}]$j$::jsonb, 'engine:HM2.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 5) and not exists (select 1 from questions x where x.body = $j$দ্য ময়ভারের উপপাদ্য অনুযায়ী $(\cos 15^\circ + i\sin 15^\circ)^n$ এর বাস্তব অংশ কত, যখন n = 8?$j$ and x.source_note = 'engine:HM2.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$(cosθ + i sinθ)ⁿ = cos nθ + i sin nθ।
বাস্তব অংশ = cos 120° = $-\frac{1}{2}$।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** এটা কাল্পনিক অংশ।
- **ঘ:** মডুলাস 1।

> দ্য ময়ভার: (cosθ + i sinθ)ⁿ = cos nθ + i sin nθ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্য ময়ভারের উপপাদ্য অনুযায়ী $(\cos 15^\circ + i\sin 15^\circ)^n$ এর বাস্তব অংশ কত, যখন n = 8?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{1}{2}$"},{"key":"b","text":"−1"},{"key":"c","text":"−4"},{"key":"d","text":"$\\frac{\\sqrt{3}}{2}$"}]$j$::jsonb, 'engine:HM2.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 5) and not exists (select 1 from questions x where x.body = $j$দ্য ময়ভারের উপপাদ্য অনুযায়ী $(\cos 15^\circ + i\sin 15^\circ)^n$ এর বাস্তব অংশ কত, যখন n = 8?$j$ and x.source_note = 'engine:HM2.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$(cosθ + i sinθ)ⁿ = cos nθ + i sin nθ।
বাস্তব অংশ = cos 120° = $-\frac{1}{2}$।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** মডুলাস 1।
- **ঘ:** এটা কাল্পনিক অংশ।

> দ্য ময়ভার: (cosθ + i sinθ)ⁿ = cos nθ + i sin nθ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্য ময়ভারের উপপাদ্য অনুযায়ী $(\cos 15^\circ + i\sin 15^\circ)^n$ এর বাস্তব অংশ কত, যখন n = 8?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{\\sqrt{3}}{2}$"},{"key":"b","text":"$-\\frac{1}{2}$"},{"key":"c","text":"−4"},{"key":"d","text":"−1"}]$j$::jsonb, 'engine:HM2.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 5) and not exists (select 1 from questions x where x.body = $j$দ্য ময়ভারের উপপাদ্য অনুযায়ী $(\cos 15^\circ + i\sin 15^\circ)^n$ এর বাস্তব অংশ কত, যখন n = 8?$j$ and x.source_note = 'engine:HM2.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$(cosθ + i sinθ)ⁿ = cos nθ + i sin nθ।
বাস্তব অংশ = cos 120° = $-\frac{1}{2}$।

অন্যগুলো কেন নয়:
- **ক:** এটা কাল্পনিক অংশ।
- **গ:** মডুলাস 1।
- **ঘ:** A common slip value — recheck each step.

> দ্য ময়ভার: (cosθ + i sinθ)ⁿ = cos nθ + i sin nθ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্য ময়ভারের উপপাদ্য অনুযায়ী $(\cos 15^\circ + i\sin 15^\circ)^n$ এর বাস্তব অংশ কত, যখন n = 4?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"2"},{"key":"c","text":"$\\frac{\\sqrt{3}}{2}$"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb, 'engine:HM2.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 5) and not exists (select 1 from questions x where x.body = $j$দ্য ময়ভারের উপপাদ্য অনুযায়ী $(\cos 15^\circ + i\sin 15^\circ)^n$ এর বাস্তব অংশ কত, যখন n = 4?$j$ and x.source_note = 'engine:HM2.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$(cosθ + i sinθ)ⁿ = cos nθ + i sin nθ।
বাস্তব অংশ = cos 60° = $\frac{1}{2}$।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** মডুলাস 1।
- **গ:** এটা কাল্পনিক অংশ।

> দ্য ময়ভার: (cosθ + i sinθ)ⁿ = cos nθ + i sin nθ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্য ময়ভারের উপপাদ্য অনুযায়ী $(\cos 15^\circ + i\sin 15^\circ)^n$ এর বাস্তব অংশ কত, যখন n = 12?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−2"},{"key":"b","text":"−1"},{"key":"c","text":"0"},{"key":"d","text":"−12"}]$j$::jsonb, 'engine:HM2.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 5) and not exists (select 1 from questions x where x.body = $j$দ্য ময়ভারের উপপাদ্য অনুযায়ী $(\cos 15^\circ + i\sin 15^\circ)^n$ এর বাস্তব অংশ কত, যখন n = 12?$j$ and x.source_note = 'engine:HM2.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$(cosθ + i sinθ)ⁿ = cos nθ + i sin nθ।
বাস্তব অংশ = cos 180° = −1।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** এটা কাল্পনিক অংশ।
- **ঘ:** মডুলাস 1।

> দ্য ময়ভার: (cosθ + i sinθ)ⁿ = cos nθ + i sin nθ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.3.2.p001', pg_temp.tid('hmath2', 3, 2), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HM2.3.2.p001","topic":2,"level":2,"stems":{"pick_true":["জটিল সংখ্যা সম্পর্কে কোনটি সঠিক?"],"pick_false":["জটিল সংখ্যা সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"$|z_1 z_2| = |z_1||z_2|$","why":"মডুলাস গুণ হয়।"},{"text":"$z\\bar{z} = |z|^2$","why":"অনুবন্ধী।"},{"text":"$\\arg(z_1 z_2) = \\arg z_1 + \\arg z_2$ (2π পর্যন্ত)","why":"আর্গুমেন্ট যোগ হয়।"},{"text":"$|z_1 + z_2| \\le |z_1| + |z_2|$","why":"ত্রিভুজ অসমতা।"}],"false":[{"text":"$|z_1 + z_2| = |z_1| + |z_2|$ সর্বদা।","why":"≤।"},{"text":"$\\bar{z} = z$ সব z এর জন্য।","why":"শুধু বাস্তব z এর জন্য।"},{"text":"$i^2 = 1$","why":"−1।"},{"text":"$\\arg(z_1 z_2) = \\arg z_1 \\cdot \\arg z_2$","why":"যোগ হয়।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$জটিল সংখ্যা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$z\\bar{z} = |z|^2$"},{"key":"b","text":"$|z_1 + z_2| = |z_1| + |z_2|$ সর্বদা।"},{"key":"c","text":"$\\arg(z_1 z_2) = \\arg z_1 \\cdot \\arg z_2$"},{"key":"d","text":"$\\bar{z} = z$ সব z এর জন্য।"}]$j$::jsonb, 'engine:HM2.3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$জটিল সংখ্যা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.3.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: অনুবন্ধী।

অন্যগুলো কেন নয়:
- **খ:** False: ≤।
- **গ:** False: যোগ হয়।
- **ঘ:** False: শুধু বাস্তব z এর জন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$জটিল সংখ্যা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\arg(z_1 z_2) = \\arg z_1 + \\arg z_2$ (2π পর্যন্ত)"},{"key":"b","text":"$|z_1 + z_2| \\le |z_1| + |z_2|$"},{"key":"c","text":"$|z_1 + z_2| = |z_1| + |z_2|$ সর্বদা।"},{"key":"d","text":"$z\\bar{z} = |z|^2$"}]$j$::jsonb, 'engine:HM2.3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$জটিল সংখ্যা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.3.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: ≤।

অন্যগুলো কেন নয়:
- **ক:** True: আর্গুমেন্ট যোগ হয়।
- **খ:** True: ত্রিভুজ অসমতা।
- **ঘ:** True: অনুবন্ধী।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$জটিল সংখ্যা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\bar{z} = z$ সব z এর জন্য।"},{"key":"b","text":"$\\arg(z_1 z_2) = \\arg z_1 \\cdot \\arg z_2$"},{"key":"c","text":"$i^2 = 1$"},{"key":"d","text":"$\\arg(z_1 z_2) = \\arg z_1 + \\arg z_2$ (2π পর্যন্ত)"}]$j$::jsonb, 'engine:HM2.3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$জটিল সংখ্যা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.3.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: আর্গুমেন্ট যোগ হয়।

অন্যগুলো কেন নয়:
- **ক:** False: শুধু বাস্তব z এর জন্য।
- **খ:** False: যোগ হয়।
- **গ:** False: −1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$জটিল সংখ্যা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\arg(z_1 z_2) = \\arg z_1 \\cdot \\arg z_2$"},{"key":"b","text":"$\\bar{z} = z$ সব z এর জন্য।"},{"key":"c","text":"$z\\bar{z} = |z|^2$"},{"key":"d","text":"$i^2 = 1$"}]$j$::jsonb, 'engine:HM2.3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$জটিল সংখ্যা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.3.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: অনুবন্ধী।

অন্যগুলো কেন নয়:
- **ক:** False: যোগ হয়।
- **খ:** False: শুধু বাস্তব z এর জন্য।
- **ঘ:** False: −1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$জটিল সংখ্যা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$z\\bar{z} = |z|^2$"},{"key":"b","text":"$\\arg(z_1 z_2) = \\arg z_1 \\cdot \\arg z_2$"},{"key":"c","text":"$|z_1 z_2| = |z_1||z_2|$"},{"key":"d","text":"$|z_1 + z_2| \\le |z_1| + |z_2|$"}]$j$::jsonb, 'engine:HM2.3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$জটিল সংখ্যা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.3.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: যোগ হয়।

অন্যগুলো কেন নয়:
- **ক:** True: অনুবন্ধী।
- **গ:** True: মডুলাস গুণ হয়।
- **ঘ:** True: ত্রিভুজ অসমতা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$জটিল সংখ্যা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$i^2 = 1$"},{"key":"b","text":"$\\bar{z} = z$ সব z এর জন্য।"},{"key":"c","text":"$|z_1 + z_2| = |z_1| + |z_2|$ সর্বদা।"},{"key":"d","text":"$|z_1 + z_2| \\le |z_1| + |z_2|$"}]$j$::jsonb, 'engine:HM2.3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$জটিল সংখ্যা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.3.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: ত্রিভুজ অসমতা।

অন্যগুলো কেন নয়:
- **ক:** False: −1।
- **খ:** False: শুধু বাস্তব z এর জন্য।
- **গ:** False: ≤।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$জটিল সংখ্যা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$|z_1 z_2| = |z_1||z_2|$"},{"key":"b","text":"$\\bar{z} = z$ সব z এর জন্য।"},{"key":"c","text":"$|z_1 + z_2| = |z_1| + |z_2|$ সর্বদা।"},{"key":"d","text":"$i^2 = 1$"}]$j$::jsonb, 'engine:HM2.3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$জটিল সংখ্যা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.3.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: মডুলাস গুণ হয়।

অন্যগুলো কেন নয়:
- **খ:** False: শুধু বাস্তব z এর জন্য।
- **গ:** False: ≤।
- **ঘ:** False: −1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$জটিল সংখ্যা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\arg(z_1 z_2) = \\arg z_1 \\cdot \\arg z_2$"},{"key":"b","text":"$\\bar{z} = z$ সব z এর জন্য।"},{"key":"c","text":"$|z_1 z_2| = |z_1||z_2|$"},{"key":"d","text":"$i^2 = 1$"}]$j$::jsonb, 'engine:HM2.3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$জটিল সংখ্যা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.3.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: মডুলাস গুণ হয়।

অন্যগুলো কেন নয়:
- **ক:** False: যোগ হয়।
- **খ:** False: শুধু বাস্তব z এর জন্য।
- **ঘ:** False: −1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$জটিল সংখ্যা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\arg(z_1 z_2) = \\arg z_1 \\cdot \\arg z_2$"},{"key":"b","text":"$\\arg(z_1 z_2) = \\arg z_1 + \\arg z_2$ (2π পর্যন্ত)"},{"key":"c","text":"$|z_1 + z_2| = |z_1| + |z_2|$ সর্বদা।"},{"key":"d","text":"$i^2 = 1$"}]$j$::jsonb, 'engine:HM2.3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$জটিল সংখ্যা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.3.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: আর্গুমেন্ট যোগ হয়।

অন্যগুলো কেন নয়:
- **ক:** False: যোগ হয়।
- **গ:** False: ≤।
- **ঘ:** False: −1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$জটিল সংখ্যা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$i^2 = 1$"},{"key":"b","text":"$\\bar{z} = z$ সব z এর জন্য।"},{"key":"c","text":"$|z_1 z_2| = |z_1||z_2|$"},{"key":"d","text":"$\\arg(z_1 z_2) = \\arg z_1 \\cdot \\arg z_2$"}]$j$::jsonb, 'engine:HM2.3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$জটিল সংখ্যা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.3.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: মডুলাস গুণ হয়।

অন্যগুলো কেন নয়:
- **ক:** False: −1।
- **খ:** False: শুধু বাস্তব z এর জন্য।
- **ঘ:** False: যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$জটিল সংখ্যা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$i^2 = 1$"},{"key":"b","text":"$\\arg(z_1 z_2) = \\arg z_1 + \\arg z_2$ (2π পর্যন্ত)"},{"key":"c","text":"$|z_1 + z_2| = |z_1| + |z_2|$ সর্বদা।"},{"key":"d","text":"$\\arg(z_1 z_2) = \\arg z_1 \\cdot \\arg z_2$"}]$j$::jsonb, 'engine:HM2.3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$জটিল সংখ্যা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.3.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: আর্গুমেন্ট যোগ হয়।

অন্যগুলো কেন নয়:
- **ক:** False: −1।
- **গ:** False: ≤।
- **ঘ:** False: যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$জটিল সংখ্যা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$|z_1 z_2| = |z_1||z_2|$"},{"key":"b","text":"$|z_1 + z_2| \\le |z_1| + |z_2|$"},{"key":"c","text":"$z\\bar{z} = |z|^2$"},{"key":"d","text":"$|z_1 + z_2| = |z_1| + |z_2|$ সর্বদা।"}]$j$::jsonb, 'engine:HM2.3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$জটিল সংখ্যা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.3.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: ≤।

অন্যগুলো কেন নয়:
- **ক:** True: মডুলাস গুণ হয়।
- **খ:** True: ত্রিভুজ অসমতা।
- **গ:** True: অনুবন্ধী।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$জটিল সংখ্যা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\arg(z_1 z_2) = \\arg z_1 + \\arg z_2$ (2π পর্যন্ত)"},{"key":"b","text":"$\\arg(z_1 z_2) = \\arg z_1 \\cdot \\arg z_2$"},{"key":"c","text":"$|z_1 + z_2| \\le |z_1| + |z_2|$"},{"key":"d","text":"$z\\bar{z} = |z|^2$"}]$j$::jsonb, 'engine:HM2.3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$জটিল সংখ্যা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.3.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: যোগ হয়।

অন্যগুলো কেন নয়:
- **ক:** True: আর্গুমেন্ট যোগ হয়।
- **গ:** True: ত্রিভুজ অসমতা।
- **ঘ:** True: অনুবন্ধী।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$জটিল সংখ্যা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\arg(z_1 z_2) = \\arg z_1 \\cdot \\arg z_2$"},{"key":"b","text":"$\\arg(z_1 z_2) = \\arg z_1 + \\arg z_2$ (2π পর্যন্ত)"},{"key":"c","text":"$|z_1 + z_2| \\le |z_1| + |z_2|$"},{"key":"d","text":"$|z_1 z_2| = |z_1||z_2|$"}]$j$::jsonb, 'engine:HM2.3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$জটিল সংখ্যা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.3.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: যোগ হয়।

অন্যগুলো কেন নয়:
- **খ:** True: আর্গুমেন্ট যোগ হয়।
- **গ:** True: ত্রিভুজ অসমতা।
- **ঘ:** True: মডুলাস গুণ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$জটিল সংখ্যা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$|z_1 + z_2| \\le |z_1| + |z_2|$"},{"key":"b","text":"$\\arg(z_1 z_2) = \\arg z_1 + \\arg z_2$ (2π পর্যন্ত)"},{"key":"c","text":"$z\\bar{z} = |z|^2$"},{"key":"d","text":"$\\arg(z_1 z_2) = \\arg z_1 \\cdot \\arg z_2$"}]$j$::jsonb, 'engine:HM2.3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$জটিল সংখ্যা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.3.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: যোগ হয়।

অন্যগুলো কেন নয়:
- **ক:** True: ত্রিভুজ অসমতা।
- **খ:** True: আর্গুমেন্ট যোগ হয়।
- **গ:** True: অনুবন্ধী।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$জটিল সংখ্যা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\arg(z_1 z_2) = \\arg z_1 \\cdot \\arg z_2$"},{"key":"b","text":"$|z_1 + z_2| = |z_1| + |z_2|$ সর্বদা।"},{"key":"c","text":"$\\bar{z} = z$ সব z এর জন্য।"},{"key":"d","text":"$\\arg(z_1 z_2) = \\arg z_1 + \\arg z_2$ (2π পর্যন্ত)"}]$j$::jsonb, 'engine:HM2.3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$জটিল সংখ্যা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.3.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: আর্গুমেন্ট যোগ হয়।

অন্যগুলো কেন নয়:
- **ক:** False: যোগ হয়।
- **খ:** False: ≤।
- **গ:** False: শুধু বাস্তব z এর জন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$জটিল সংখ্যা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$|z_1 + z_2| \\le |z_1| + |z_2|$"},{"key":"b","text":"$|z_1 + z_2| = |z_1| + |z_2|$ সর্বদা।"},{"key":"c","text":"$z\\bar{z} = |z|^2$"},{"key":"d","text":"$\\arg(z_1 z_2) = \\arg z_1 + \\arg z_2$ (2π পর্যন্ত)"}]$j$::jsonb, 'engine:HM2.3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$জটিল সংখ্যা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.3.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: ≤।

অন্যগুলো কেন নয়:
- **ক:** True: ত্রিভুজ অসমতা।
- **গ:** True: অনুবন্ধী।
- **ঘ:** True: আর্গুমেন্ট যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$জটিল সংখ্যা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$z\\bar{z} = |z|^2$"},{"key":"b","text":"$i^2 = 1$"},{"key":"c","text":"$\\bar{z} = z$ সব z এর জন্য।"},{"key":"d","text":"$\\arg(z_1 z_2) = \\arg z_1 \\cdot \\arg z_2$"}]$j$::jsonb, 'engine:HM2.3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$জটিল সংখ্যা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.3.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: অনুবন্ধী।

অন্যগুলো কেন নয়:
- **খ:** False: −1।
- **গ:** False: শুধু বাস্তব z এর জন্য।
- **ঘ:** False: যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$জটিল সংখ্যা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$|z_1 z_2| = |z_1||z_2|$"},{"key":"b","text":"$z\\bar{z} = |z|^2$"},{"key":"c","text":"$|z_1 + z_2| = |z_1| + |z_2|$ সর্বদা।"},{"key":"d","text":"$|z_1 + z_2| \\le |z_1| + |z_2|$"}]$j$::jsonb, 'engine:HM2.3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$জটিল সংখ্যা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.3.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: ≤।

অন্যগুলো কেন নয়:
- **ক:** True: মডুলাস গুণ হয়।
- **খ:** True: অনুবন্ধী।
- **ঘ:** True: ত্রিভুজ অসমতা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$জটিল সংখ্যা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$i^2 = 1$"},{"key":"b","text":"$\\arg(z_1 z_2) = \\arg z_1 \\cdot \\arg z_2$"},{"key":"c","text":"$|z_1 + z_2| = |z_1| + |z_2|$ সর্বদা।"},{"key":"d","text":"$|z_1 z_2| = |z_1||z_2|$"}]$j$::jsonb, 'engine:HM2.3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 3, 2) and not exists (select 1 from questions x where x.body = $j$জটিল সংখ্যা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.3.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: মডুলাস গুণ হয়।

অন্যগুলো কেন নয়:
- **ক:** False: −1।
- **খ:** False: যোগ হয়।
- **গ:** False: ≤।$j$ from q;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath2', 3, 2); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$দুটি জটিল সংখ্যা $z_1 = 1 + i$ এবং $z_2 = \sqrt{3} - i$।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$দুটি জটিল সংখ্যা $z_1 = 1 + i$ এবং $z_2 = \sqrt{3} - i$।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath2', 3, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$$z_1$ এর মডুলাস নির্ণয় করো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$|z₁| = √2।$s$::text), null);
  tid := pg_temp.tid('hmath2', 3, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$$z_1 z_2$ নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$(1 + i)(√3 − i) = √3 − i + √3 i + 1 = (√3 + 1) + (√3 − 1)i।$s$::text), null);
  tid := pg_temp.tid('hmath2', 3, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$$z_1$ ও $z_2$ কে পোলার আকারে প্রকাশ করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$z₁ = √2(cos π/4 + i sin π/4); z₂ = 2(cos(−π/6) + i sin(−π/6))।$s$::text), null);
  tid := pg_temp.tid('hmath2', 3, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$পোলার আকার ব্যবহার করে $z_1 z_2$ এর মডুলাস ও আর্গুমেন্ট নির্ণয় করো এবং এ থেকে cos 15° এর মান বের করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$|z₁z₂| = 2√2, arg = π/4 − π/6 = π/12 (15°)। খ থেকে বাস্তব অংশ √3 + 1 = 2√2 cos 15° → cos 15° = (√3 + 1)/(2√2)।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath2', 3, 4); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$ω হলো এককের একটি কাল্পনিক ঘনমূল।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$ω হলো এককের একটি কাল্পনিক ঘনমূল।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath2', 3, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$ω এর মান লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ω = (−1 + √3 i)/2 (বা এর অনুবন্ধী)।$s$::text), null);
  tid := pg_temp.tid('hmath2', 3, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$প্রমাণ করো যে $1 + \omega + \omega^2 = 0$।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ω³ − 1 = 0 → (ω − 1)(ω² + ω + 1) = 0; ω ≠ 1, তাই ω² + ω + 1 = 0।$s$::text), null);
  tid := pg_temp.tid('hmath2', 3, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$$(1 - \omega + \omega^2)(1 + \omega - \omega^2)$ এর মান নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$1 + ω² = −ω, 1 + ω = −ω² → (−2ω)(−2ω²) = 4ω³ = 4।$s$::text), null);
  tid := pg_temp.tid('hmath2', 3, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$$(1 + \omega)^{2026} + (1 + \omega^2)^{2026}$ এর মান নির্ণয় করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$1 + ω = −ω², 1 + ω² = −ω → (ω²)^2026 + ω^2026 (জোড় ঘাতে চিহ্ন যায়) = ω^4052 + ω^2026। 4052 mod 3 = 2, 2026 mod 3 = 1 → ω² + ω = −1।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath2', 3, 3); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$z = 3 + 4i একটি জটিল সংখ্যা।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$z = 3 + 4i একটি জটিল সংখ্যা।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath2', 3, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$z এর অনুবন্ধী জটিল সংখ্যা লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$z̄ = 3 − 4i।$s$::text), null);
  tid := pg_temp.tid('hmath2', 3, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$$\frac{1}{z}$ কে a + ib আকারে প্রকাশ করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$(3 − 4i)/25 = 3/25 − (4/25)i।$s$::text), null);
  tid := pg_temp.tid('hmath2', 3, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$√z নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$(x + iy)² = 3 + 4i → x² − y² = 3, xy = 2, x² + y² = 5 → x = ±2, y = ±1 → √z = ±(2 + i)।$s$::text), null);
  tid := pg_temp.tid('hmath2', 3, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$z, z̄ ও মূলবিন্দু দ্বারা গঠিত ত্রিভুজের ক্ষেত্রফল নির্ণয় করো এবং আর্গান্ড চিত্রে এর আকৃতি বর্ণনা করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$বিন্দু (3, 4), (3, −4), (0, 0): ক্ষেত্রফল = ½ × ভূমি 8 × উচ্চতা 3 = 12 বর্গ একক। z ও z̄ x-অক্ষের সাপেক্ষে প্রতিবিম্ব, তাই সমদ্বিবাহু ত্রিভুজ (দুই বাহু = |z| = 5)।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath2', 3, 5); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$$z = \cos\theta + i\sin\theta$ এবং θ = 20°।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$$z = \cos\theta + i\sin\theta$ এবং θ = 20°।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath2', 3, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$দ্য ময়ভারের উপপাদ্যটি লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$(cosθ + i sinθ)ⁿ = cos nθ + i sin nθ।$s$::text), null);
  tid := pg_temp.tid('hmath2', 3, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$$z^9$ এর মান নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$cos 180° + i sin 180° = −1।$s$::text), null);
  tid := pg_temp.tid('hmath2', 3, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$দেখাও যে $z + \frac{1}{z} = 2\cos\theta$।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$1/z = cosθ − i sinθ; যোগফল = 2cosθ।$s$::text), null);
  tid := pg_temp.tid('hmath2', 3, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$$z^3 + z^{-3}$ এর মান নির্ণয় করো এবং এর সাহায্যে cos 60° = 4cos³20° − 3cos20° যাচাই করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$z³ + z⁻³ = 2cos 60° = 1। আবার (z + 1/z)³ = z³ + z⁻³ + 3(z + 1/z) → 8cos³θ = 2cos3θ + 6cosθ → cos3θ = 4cos³θ − 3cosθ; θ = 20° এ cos 60° = ½ ✓।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath2', 3, 1); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$দুটি জটিল সংখ্যা $z_1 = 2 + 3i$ এবং $z_2 = 1 - i$।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$দুটি জটিল সংখ্যা $z_1 = 2 + 3i$ এবং $z_2 = 1 - i$।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath2', 3, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$$z_1 + z_2$ নির্ণয় করো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$3 + 2i।$s$::text), null);
  tid := pg_temp.tid('hmath2', 3, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$$\frac{z_1}{z_2}$ নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$(2 + 3i)(1 + i)/2 = (2 + 2i + 3i − 3)/2 = −1/2 + (5/2)i।$s$::text), null);
  tid := pg_temp.tid('hmath2', 3, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$দেখাও যে $|z_1 z_2| = |z_1||z_2|$।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$z₁z₂ = 2 − 2i + 3i + 3 = 5 + i, |5 + i| = √26; |z₁||z₂| = √13 × √2 = √26 ✓।$s$::text), null);
  tid := pg_temp.tid('hmath2', 3, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$$|z - z_1| = |z - z_2|$ শর্ত মেনে চলা z এর সঞ্চারপথ নির্ণয় করো ও জ্যামিতিক অর্থ ব্যাখ্যা করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$z = x + iy: (x − 2)² + (y − 3)² = (x − 1)² + (y + 1)² → −4x − 6y + 13 = −2x + 2y + 2 → 2x + 8y − 11 = 0। এটি z₁ ও z₂ বিন্দুর সংযোগ রেখাংশের লম্বদ্বিখণ্ডক।$s$::text), null);
end $do$;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.4.2.t001', pg_temp.tid('hmath2', 4, 2), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HM2.4.2.t001","topic":2,"level":1,"vars":{"a":{"set":[1,2,3]},"b":{"set":[-7,-5,-4,-3,3,4,5,6,7]},"c":{"set":[-3,-2,-1,1,2,3,4,5]}},"variants":[{"stems":["${a}x^2 {signed(b)}x {signed(c)} = 0$ সমীকরণের নিশ্চায়ক কত?"],"answer":"b*b - 4*a*c","format":"int","positive":false,"distractors":[{"expr":"b*b + 4*a*c","why":"D = b² − 4ac।"},{"expr":"b - 4*a*c","why":"b² নিতে হবে।"},{"expr":"b*b - 2*a*c","why":"4ac।"}],"solution":["D = b² − 4ac = {=b*b} − 4({a})({c})।","= {=b*b-4*a*c}।"]}],"concept":["D > 0: বাস্তব ও অসমান; D = 0: সমান; D < 0: জটিল মূল।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$1x^2 - 3x + 2 = 0$ সমীকরণের নিশ্চায়ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"5"},{"key":"b","text":"17"},{"key":"c","text":"−11"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM2.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 2) and not exists (select 1 from questions x where x.body = $j$$1x^2 - 3x + 2 = 0$ সমীকরণের নিশ্চায়ক কত?$j$ and x.source_note = 'engine:HM2.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$D = b² − 4ac = 9 − 4(1)(2)।
= 1।

অন্যগুলো কেন নয়:
- **ক:** 4ac।
- **খ:** D = b² − 4ac।
- **গ:** b² নিতে হবে।

> D > 0: বাস্তব ও অসমান; D = 0: সমান; D < 0: জটিল মূল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$1x^2 + 4x - 3 = 0$ সমীকরণের নিশ্চায়ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"4"},{"key":"b","text":"28"},{"key":"c","text":"16"},{"key":"d","text":"22"}]$j$::jsonb, 'engine:HM2.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 2) and not exists (select 1 from questions x where x.body = $j$$1x^2 + 4x - 3 = 0$ সমীকরণের নিশ্চায়ক কত?$j$ and x.source_note = 'engine:HM2.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$D = b² − 4ac = 16 − 4(1)(−3)।
= 28।

অন্যগুলো কেন নয়:
- **ক:** D = b² − 4ac।
- **গ:** b² নিতে হবে।
- **ঘ:** 4ac।

> D > 0: বাস্তব ও অসমান; D = 0: সমান; D < 0: জটিল মূল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$1x^2 - 5x + 1 = 0$ সমীকরণের নিশ্চায়ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"−9"},{"key":"b","text":"23"},{"key":"c","text":"21"},{"key":"d","text":"29"}]$j$::jsonb, 'engine:HM2.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 2) and not exists (select 1 from questions x where x.body = $j$$1x^2 - 5x + 1 = 0$ সমীকরণের নিশ্চায়ক কত?$j$ and x.source_note = 'engine:HM2.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$D = b² − 4ac = 25 − 4(1)(1)।
= 21।

অন্যগুলো কেন নয়:
- **ক:** b² নিতে হবে।
- **খ:** 4ac।
- **ঘ:** D = b² − 4ac।

> D > 0: বাস্তব ও অসমান; D = 0: সমান; D < 0: জটিল মূল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$3x^2 + 6x - 1 = 0$ সমীকরণের নিশ্চায়ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"24"},{"key":"b","text":"42"},{"key":"c","text":"48"},{"key":"d","text":"18"}]$j$::jsonb, 'engine:HM2.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 2) and not exists (select 1 from questions x where x.body = $j$$3x^2 + 6x - 1 = 0$ সমীকরণের নিশ্চায়ক কত?$j$ and x.source_note = 'engine:HM2.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$D = b² − 4ac = 36 − 4(3)(−1)।
= 48।

অন্যগুলো কেন নয়:
- **ক:** D = b² − 4ac।
- **খ:** 4ac।
- **ঘ:** b² নিতে হবে।

> D > 0: বাস্তব ও অসমান; D = 0: সমান; D < 0: জটিল মূল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$2x^2 - 5x - 3 = 0$ সমীকরণের নিশ্চায়ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"19"},{"key":"b","text":"49"},{"key":"c","text":"37"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM2.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 2) and not exists (select 1 from questions x where x.body = $j$$2x^2 - 5x - 3 = 0$ সমীকরণের নিশ্চায়ক কত?$j$ and x.source_note = 'engine:HM2.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$D = b² − 4ac = 25 − 4(2)(−3)।
= 49।

অন্যগুলো কেন নয়:
- **ক:** b² নিতে হবে।
- **গ:** 4ac।
- **ঘ:** D = b² − 4ac।

> D > 0: বাস্তব ও অসমান; D = 0: সমান; D < 0: জটিল মূল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$2x^2 + 6x + 5 = 0$ সমীকরণের নিশ্চায়ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"−4"},{"key":"b","text":"−34"},{"key":"c","text":"16"},{"key":"d","text":"76"}]$j$::jsonb, 'engine:HM2.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 2) and not exists (select 1 from questions x where x.body = $j$$2x^2 + 6x + 5 = 0$ সমীকরণের নিশ্চায়ক কত?$j$ and x.source_note = 'engine:HM2.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$D = b² − 4ac = 36 − 4(2)(5)।
= −4।

অন্যগুলো কেন নয়:
- **খ:** b² নিতে হবে।
- **গ:** 4ac।
- **ঘ:** D = b² − 4ac।

> D > 0: বাস্তব ও অসমান; D = 0: সমান; D < 0: জটিল মূল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$3x^2 - 7x - 3 = 0$ সমীকরণের নিশ্চায়ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"85"},{"key":"b","text":"13"},{"key":"c","text":"29"},{"key":"d","text":"67"}]$j$::jsonb, 'engine:HM2.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 2) and not exists (select 1 from questions x where x.body = $j$$3x^2 - 7x - 3 = 0$ সমীকরণের নিশ্চায়ক কত?$j$ and x.source_note = 'engine:HM2.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$D = b² − 4ac = 49 − 4(3)(−3)।
= 85।

অন্যগুলো কেন নয়:
- **খ:** D = b² − 4ac।
- **গ:** b² নিতে হবে।
- **ঘ:** 4ac।

> D > 0: বাস্তব ও অসমান; D = 0: সমান; D < 0: জটিল মূল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$1x^2 + 4x - 2 = 0$ সমীকরণের নিশ্চায়ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"8"},{"key":"b","text":"24"},{"key":"c","text":"12"},{"key":"d","text":"20"}]$j$::jsonb, 'engine:HM2.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 2) and not exists (select 1 from questions x where x.body = $j$$1x^2 + 4x - 2 = 0$ সমীকরণের নিশ্চায়ক কত?$j$ and x.source_note = 'engine:HM2.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$D = b² − 4ac = 16 − 4(1)(−2)।
= 24।

অন্যগুলো কেন নয়:
- **ক:** D = b² − 4ac।
- **গ:** b² নিতে হবে।
- **ঘ:** 4ac।

> D > 0: বাস্তব ও অসমান; D = 0: সমান; D < 0: জটিল মূল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$2x^2 - 5x - 2 = 0$ সমীকরণের নিশ্চায়ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"9"},{"key":"b","text":"41"},{"key":"c","text":"11"},{"key":"d","text":"33"}]$j$::jsonb, 'engine:HM2.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 2) and not exists (select 1 from questions x where x.body = $j$$2x^2 - 5x - 2 = 0$ সমীকরণের নিশ্চায়ক কত?$j$ and x.source_note = 'engine:HM2.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$D = b² − 4ac = 25 − 4(2)(−2)।
= 41।

অন্যগুলো কেন নয়:
- **ক:** D = b² − 4ac।
- **গ:** b² নিতে হবে।
- **ঘ:** 4ac।

> D > 0: বাস্তব ও অসমান; D = 0: সমান; D < 0: জটিল মূল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$3x^2 - 3x - 1 = 0$ সমীকরণের নিশ্চায়ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"21"},{"key":"b","text":"15"},{"key":"c","text":"9"},{"key":"d","text":"−3"}]$j$::jsonb, 'engine:HM2.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 2) and not exists (select 1 from questions x where x.body = $j$$3x^2 - 3x - 1 = 0$ সমীকরণের নিশ্চায়ক কত?$j$ and x.source_note = 'engine:HM2.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$D = b² − 4ac = 9 − 4(3)(−1)।
= 21।

অন্যগুলো কেন নয়:
- **খ:** 4ac।
- **গ:** b² নিতে হবে।
- **ঘ:** D = b² − 4ac।

> D > 0: বাস্তব ও অসমান; D = 0: সমান; D < 0: জটিল মূল।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.4.3.t001', pg_temp.tid('hmath2', 4, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.4.3.t001","topic":3,"level":2,"vars":{"a":{"set":[1,2,3]},"b":{"set":[-7,-5,-4,3,5,6,8]},"c":{"set":[-3,-2,-1,1,2,3,4,5]}},"variants":[{"stems":["${a}x^2 {signed(b)}x {signed(c)} = 0$ সমীকরণের মূলদ্বয় α ও β হলে α + β কত?"],"answer":"-b/a","format":"frac","positive":false,"distractors":[{"expr":"b/a","why":"α + β = −b/a।"},{"expr":"c/a","why":"এটা αβ।"},{"expr":"-c/a","why":"যোগফল চাওয়া হয়েছে।"}],"solution":["α + β = −b/a = −({b})/{a}।","= {=-b/a|frac}।"]}],"concept":["αβ = c/a।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$2x^2 + 3x - 3 = 0$ সমীকরণের মূলদ্বয় α ও β হলে α + β কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−3"},{"key":"b","text":"$\\frac{3}{2}$"},{"key":"c","text":"$-\\frac{3}{4}$"},{"key":"d","text":"$-\\frac{3}{2}$"}]$j$::jsonb, 'engine:HM2.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$$2x^2 + 3x - 3 = 0$ সমীকরণের মূলদ্বয় α ও β হলে α + β কত?$j$ and x.source_note = 'engine:HM2.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$α + β = −b/a = −(3)/2।
= $-\frac{3}{2}$।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** α + β = −b/a।
- **গ:** A common slip value — recheck each step.

> αβ = c/a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$1x^2 - 7x + 5 = 0$ সমীকরণের মূলদ্বয় α ও β হলে α + β কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"−5"},{"key":"c","text":"−7"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:HM2.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$$1x^2 - 7x + 5 = 0$ সমীকরণের মূলদ্বয় α ও β হলে α + β কত?$j$ and x.source_note = 'engine:HM2.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$α + β = −b/a = −(−7)/1।
= 7।

অন্যগুলো কেন নয়:
- **ক:** এটা αβ।
- **খ:** যোগফল চাওয়া হয়েছে।
- **গ:** α + β = −b/a।

> αβ = c/a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$3x^2 - 4x - 3 = 0$ সমীকরণের মূলদ্বয় α ও β হলে α + β কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"$-\\frac{4}{3}$"},{"key":"c","text":"−1"},{"key":"d","text":"$\\frac{4}{3}$"}]$j$::jsonb, 'engine:HM2.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$$3x^2 - 4x - 3 = 0$ সমীকরণের মূলদ্বয় α ও β হলে α + β কত?$j$ and x.source_note = 'engine:HM2.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$α + β = −b/a = −(−4)/3।
= $\frac{4}{3}$।

অন্যগুলো কেন নয়:
- **ক:** যোগফল চাওয়া হয়েছে।
- **খ:** α + β = −b/a।
- **গ:** এটা αβ।

> αβ = c/a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$3x^2 - 5x + 3 = 0$ সমীকরণের মূলদ্বয় α ও β হলে α + β কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{5}{3}$"},{"key":"b","text":"−1"},{"key":"c","text":"$\\frac{5}{3}$"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM2.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$$3x^2 - 5x + 3 = 0$ সমীকরণের মূলদ্বয় α ও β হলে α + β কত?$j$ and x.source_note = 'engine:HM2.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$α + β = −b/a = −(−5)/3।
= $\frac{5}{3}$।

অন্যগুলো কেন নয়:
- **ক:** α + β = −b/a।
- **খ:** যোগফল চাওয়া হয়েছে।
- **ঘ:** এটা αβ।

> αβ = c/a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$2x^2 - 4x + 5 = 0$ সমীকরণের মূলদ্বয় α ও β হলে α + β কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{5}{2}$"},{"key":"b","text":"$-\\frac{5}{2}$"},{"key":"c","text":"−2"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM2.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$$2x^2 - 4x + 5 = 0$ সমীকরণের মূলদ্বয় α ও β হলে α + β কত?$j$ and x.source_note = 'engine:HM2.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$α + β = −b/a = −(−4)/2।
= 2।

অন্যগুলো কেন নয়:
- **ক:** এটা αβ।
- **খ:** যোগফল চাওয়া হয়েছে।
- **গ:** α + β = −b/a।

> αβ = c/a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$2x^2 - 4x + 3 = 0$ সমীকরণের মূলদ্বয় α ও β হলে α + β কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{3}{2}$"},{"key":"b","text":"$-\\frac{3}{2}$"},{"key":"c","text":"−2"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM2.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$$2x^2 - 4x + 3 = 0$ সমীকরণের মূলদ্বয় α ও β হলে α + β কত?$j$ and x.source_note = 'engine:HM2.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$α + β = −b/a = −(−4)/2।
= 2।

অন্যগুলো কেন নয়:
- **ক:** এটা αβ।
- **খ:** যোগফল চাওয়া হয়েছে।
- **গ:** α + β = −b/a।

> αβ = c/a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$3x^2 - 4x - 2 = 0$ সমীকরণের মূলদ্বয় α ও β হলে α + β কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{2}{3}$"},{"key":"b","text":"$\\frac{4}{3}$"},{"key":"c","text":"$\\frac{2}{3}$"},{"key":"d","text":"$-\\frac{4}{3}$"}]$j$::jsonb, 'engine:HM2.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$$3x^2 - 4x - 2 = 0$ সমীকরণের মূলদ্বয় α ও β হলে α + β কত?$j$ and x.source_note = 'engine:HM2.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$α + β = −b/a = −(−4)/3।
= $\frac{4}{3}$।

অন্যগুলো কেন নয়:
- **ক:** এটা αβ।
- **গ:** যোগফল চাওয়া হয়েছে।
- **ঘ:** α + β = −b/a।

> αβ = c/a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$1x^2 + 3x + 1 = 0$ সমীকরণের মূলদ্বয় α ও β হলে α + β কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−3"},{"key":"b","text":"3"},{"key":"c","text":"−1"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM2.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$$1x^2 + 3x + 1 = 0$ সমীকরণের মূলদ্বয় α ও β হলে α + β কত?$j$ and x.source_note = 'engine:HM2.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$α + β = −b/a = −(3)/1।
= −3।

অন্যগুলো কেন নয়:
- **খ:** α + β = −b/a।
- **গ:** যোগফল চাওয়া হয়েছে।
- **ঘ:** এটা αβ।

> αβ = c/a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$3x^2 + 5x - 3 = 0$ সমীকরণের মূলদ্বয় α ও β হলে α + β কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{5}{3}$"},{"key":"b","text":"$\\frac{5}{3}$"},{"key":"c","text":"1"},{"key":"d","text":"−1"}]$j$::jsonb, 'engine:HM2.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$$3x^2 + 5x - 3 = 0$ সমীকরণের মূলদ্বয় α ও β হলে α + β কত?$j$ and x.source_note = 'engine:HM2.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$α + β = −b/a = −(5)/3।
= $-\frac{5}{3}$।

অন্যগুলো কেন নয়:
- **খ:** α + β = −b/a।
- **গ:** যোগফল চাওয়া হয়েছে।
- **ঘ:** এটা αβ।

> αβ = c/a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$2x^2 - 4x + 2 = 0$ সমীকরণের মূলদ্বয় α ও β হলে α + β কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−1"},{"key":"b","text":"1"},{"key":"c","text":"2"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:HM2.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$$2x^2 - 4x + 2 = 0$ সমীকরণের মূলদ্বয় α ও β হলে α + β কত?$j$ and x.source_note = 'engine:HM2.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$α + β = −b/a = −(−4)/2।
= 2।

অন্যগুলো কেন নয়:
- **ক:** যোগফল চাওয়া হয়েছে।
- **খ:** এটা αβ।
- **ঘ:** α + β = −b/a।

> αβ = c/a।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.4.3.t002', pg_temp.tid('hmath2', 4, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.4.3.t002","topic":3,"level":2,"vars":{"s":{"set":[3,4,5,6]},"p":{"set":[1,2,3,-2]}},"variants":[{"stems":["কোনো দ্বিঘাত সমীকরণের মূলদ্বয়ের যোগফল {s} ও গুণফল {p} হলে α² + β² এর মান কত?"],"answer":"s*s - 2*p","format":"int","positive":false,"distractors":[{"expr":"s*s + 2*p","why":"(α + β)² − 2αβ।"},{"expr":"s*s","why":"2αβ বিয়োগ।"},{"expr":"s*s - p","why":"2 গুণ।"}],"solution":["α² + β² = (α + β)² − 2αβ।","= {=s*s} − 2({p}) = {=s*s-2*p}।"]}],"concept":["α³ + β³ = (α + β)³ − 3αβ(α + β)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো দ্বিঘাত সমীকরণের মূলদ্বয়ের যোগফল 4 ও গুণফল 2 হলে α² + β² এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"12"},{"key":"c","text":"20"},{"key":"d","text":"14"}]$j$::jsonb, 'engine:HM2.4.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$কোনো দ্বিঘাত সমীকরণের মূলদ্বয়ের যোগফল 4 ও গুণফল 2 হলে α² + β² এর মান কত?$j$ and x.source_note = 'engine:HM2.4.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$α² + β² = (α + β)² − 2αβ।
= 16 − 2(2) = 12।

অন্যগুলো কেন নয়:
- **ক:** 2αβ বিয়োগ।
- **গ:** (α + β)² − 2αβ।
- **ঘ:** 2 গুণ।

> α³ + β³ = (α + β)³ − 3αβ(α + β)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো দ্বিঘাত সমীকরণের মূলদ্বয়ের যোগফল 6 ও গুণফল 3 হলে α² + β² এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"36"},{"key":"b","text":"33"},{"key":"c","text":"30"},{"key":"d","text":"42"}]$j$::jsonb, 'engine:HM2.4.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$কোনো দ্বিঘাত সমীকরণের মূলদ্বয়ের যোগফল 6 ও গুণফল 3 হলে α² + β² এর মান কত?$j$ and x.source_note = 'engine:HM2.4.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$α² + β² = (α + β)² − 2αβ।
= 36 − 2(3) = 30।

অন্যগুলো কেন নয়:
- **ক:** 2αβ বিয়োগ।
- **খ:** 2 গুণ।
- **ঘ:** (α + β)² − 2αβ।

> α³ + β³ = (α + β)³ − 3αβ(α + β)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো দ্বিঘাত সমীকরণের মূলদ্বয়ের যোগফল 3 ও গুণফল 1 হলে α² + β² এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9"},{"key":"b","text":"8"},{"key":"c","text":"11"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:HM2.4.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$কোনো দ্বিঘাত সমীকরণের মূলদ্বয়ের যোগফল 3 ও গুণফল 1 হলে α² + β² এর মান কত?$j$ and x.source_note = 'engine:HM2.4.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$α² + β² = (α + β)² − 2αβ।
= 9 − 2(1) = 7।

অন্যগুলো কেন নয়:
- **ক:** 2αβ বিয়োগ।
- **খ:** 2 গুণ।
- **গ:** (α + β)² − 2αβ।

> α³ + β³ = (α + β)³ − 3αβ(α + β)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো দ্বিঘাত সমীকরণের মূলদ্বয়ের যোগফল 4 ও গুণফল 1 হলে α² + β² এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"15"},{"key":"b","text":"14"},{"key":"c","text":"18"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:HM2.4.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$কোনো দ্বিঘাত সমীকরণের মূলদ্বয়ের যোগফল 4 ও গুণফল 1 হলে α² + β² এর মান কত?$j$ and x.source_note = 'engine:HM2.4.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$α² + β² = (α + β)² − 2αβ।
= 16 − 2(1) = 14।

অন্যগুলো কেন নয়:
- **ক:** 2 গুণ।
- **গ:** (α + β)² − 2αβ।
- **ঘ:** 2αβ বিয়োগ।

> α³ + β³ = (α + β)³ − 3αβ(α + β)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো দ্বিঘাত সমীকরণের মূলদ্বয়ের যোগফল 6 ও গুণফল −2 হলে α² + β² এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"38"},{"key":"b","text":"32"},{"key":"c","text":"40"},{"key":"d","text":"36"}]$j$::jsonb, 'engine:HM2.4.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$কোনো দ্বিঘাত সমীকরণের মূলদ্বয়ের যোগফল 6 ও গুণফল −2 হলে α² + β² এর মান কত?$j$ and x.source_note = 'engine:HM2.4.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$α² + β² = (α + β)² − 2αβ।
= 36 − 2(−2) = 40।

অন্যগুলো কেন নয়:
- **ক:** 2 গুণ।
- **খ:** (α + β)² − 2αβ।
- **ঘ:** 2αβ বিয়োগ।

> α³ + β³ = (α + β)³ − 3αβ(α + β)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো দ্বিঘাত সমীকরণের মূলদ্বয়ের যোগফল 3 ও গুণফল 1 হলে α² + β² এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9"},{"key":"b","text":"8"},{"key":"c","text":"7"},{"key":"d","text":"11"}]$j$::jsonb, 'engine:HM2.4.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$কোনো দ্বিঘাত সমীকরণের মূলদ্বয়ের যোগফল 3 ও গুণফল 1 হলে α² + β² এর মান কত?$j$ and x.source_note = 'engine:HM2.4.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$α² + β² = (α + β)² − 2αβ।
= 9 − 2(1) = 7।

অন্যগুলো কেন নয়:
- **ক:** 2αβ বিয়োগ।
- **খ:** 2 গুণ।
- **ঘ:** (α + β)² − 2αβ।

> α³ + β³ = (α + β)³ − 3αβ(α + β)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো দ্বিঘাত সমীকরণের মূলদ্বয়ের যোগফল 6 ও গুণফল 2 হলে α² + β² এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"40"},{"key":"b","text":"36"},{"key":"c","text":"32"},{"key":"d","text":"34"}]$j$::jsonb, 'engine:HM2.4.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$কোনো দ্বিঘাত সমীকরণের মূলদ্বয়ের যোগফল 6 ও গুণফল 2 হলে α² + β² এর মান কত?$j$ and x.source_note = 'engine:HM2.4.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$α² + β² = (α + β)² − 2αβ।
= 36 − 2(2) = 32।

অন্যগুলো কেন নয়:
- **ক:** (α + β)² − 2αβ।
- **খ:** 2αβ বিয়োগ।
- **ঘ:** 2 গুণ।

> α³ + β³ = (α + β)³ − 3αβ(α + β)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো দ্বিঘাত সমীকরণের মূলদ্বয়ের যোগফল 3 ও গুণফল 3 হলে α² + β² এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9"},{"key":"b","text":"6"},{"key":"c","text":"3"},{"key":"d","text":"15"}]$j$::jsonb, 'engine:HM2.4.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$কোনো দ্বিঘাত সমীকরণের মূলদ্বয়ের যোগফল 3 ও গুণফল 3 হলে α² + β² এর মান কত?$j$ and x.source_note = 'engine:HM2.4.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$α² + β² = (α + β)² − 2αβ।
= 9 − 2(3) = 3।

অন্যগুলো কেন নয়:
- **ক:** 2αβ বিয়োগ।
- **খ:** 2 গুণ।
- **ঘ:** (α + β)² − 2αβ।

> α³ + β³ = (α + β)³ − 3αβ(α + β)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো দ্বিঘাত সমীকরণের মূলদ্বয়ের যোগফল 3 ও গুণফল 1 হলে α² + β² এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"11"},{"key":"b","text":"8"},{"key":"c","text":"7"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:HM2.4.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$কোনো দ্বিঘাত সমীকরণের মূলদ্বয়ের যোগফল 3 ও গুণফল 1 হলে α² + β² এর মান কত?$j$ and x.source_note = 'engine:HM2.4.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$α² + β² = (α + β)² − 2αβ।
= 9 − 2(1) = 7।

অন্যগুলো কেন নয়:
- **ক:** (α + β)² − 2αβ।
- **খ:** 2 গুণ।
- **ঘ:** 2αβ বিয়োগ।

> α³ + β³ = (α + β)³ − 3αβ(α + β)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো দ্বিঘাত সমীকরণের মূলদ্বয়ের যোগফল 4 ও গুণফল 1 হলে α² + β² এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"18"},{"key":"b","text":"14"},{"key":"c","text":"15"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:HM2.4.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$কোনো দ্বিঘাত সমীকরণের মূলদ্বয়ের যোগফল 4 ও গুণফল 1 হলে α² + β² এর মান কত?$j$ and x.source_note = 'engine:HM2.4.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$α² + β² = (α + β)² − 2αβ।
= 16 − 2(1) = 14।

অন্যগুলো কেন নয়:
- **ক:** (α + β)² − 2αβ।
- **গ:** 2 গুণ।
- **ঘ:** 2αβ বিয়োগ।

> α³ + β³ = (α + β)³ − 3αβ(α + β)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.4.4.t001', pg_temp.tid('hmath2', 4, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.4.4.t001","topic":4,"level":2,"vars":{"a":{"set":[-3,-2,-1,1,2,3,4,5]},"b":{"set":[-3,-2,-1,1,2,3,4,5]}},"variants":[{"stems":["যে দ্বিঘাত সমীকরণের মূলদ্বয় {a} ও {b}, তার x এর সহগ কত (x² এর সহগ 1)?"],"answer":"-(a+b)","format":"int","positive":false,"distractors":[{"expr":"a+b","why":"x² − (α + β)x + αβ = 0।"},{"expr":"a*b","why":"এটা ধ্রুবক পদ।"},{"expr":"-(a*b)","why":"সহগ = −(যোগফল)।"}],"solution":["সমীকরণ: x² − ({a} + ({b}))x + ({a})({b}) = 0।","x এর সহগ = {=-(a+b)}।"]}],"concept":["মূল দেওয়া থাকলে: x² − Sx + P = 0।"],"constraints":["a != b","a+b != 0"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$যে দ্বিঘাত সমীকরণের মূলদ্বয় 5 ও 1, তার x এর সহগ কত (x² এর সহগ 1)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−6"},{"key":"b","text":"6"},{"key":"c","text":"−5"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM2.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 4) and not exists (select 1 from questions x where x.body = $j$যে দ্বিঘাত সমীকরণের মূলদ্বয় 5 ও 1, তার x এর সহগ কত (x² এর সহগ 1)?$j$ and x.source_note = 'engine:HM2.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সমীকরণ: x² − (5 + (1))x + (5)(1) = 0।
x এর সহগ = −6।

অন্যগুলো কেন নয়:
- **খ:** x² − (α + β)x + αβ = 0।
- **গ:** সহগ = −(যোগফল)।
- **ঘ:** এটা ধ্রুবক পদ।

> মূল দেওয়া থাকলে: x² − Sx + P = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$যে দ্বিঘাত সমীকরণের মূলদ্বয় 3 ও −2, তার x এর সহগ কত (x² এর সহগ 1)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"−1"},{"key":"c","text":"−6"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM2.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 4) and not exists (select 1 from questions x where x.body = $j$যে দ্বিঘাত সমীকরণের মূলদ্বয় 3 ও −2, তার x এর সহগ কত (x² এর সহগ 1)?$j$ and x.source_note = 'engine:HM2.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সমীকরণ: x² − (3 + (−2))x + (3)(−2) = 0।
x এর সহগ = −1।

অন্যগুলো কেন নয়:
- **ক:** সহগ = −(যোগফল)।
- **গ:** এটা ধ্রুবক পদ।
- **ঘ:** x² − (α + β)x + αβ = 0।

> মূল দেওয়া থাকলে: x² − Sx + P = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$যে দ্বিঘাত সমীকরণের মূলদ্বয় 5 ও 2, তার x এর সহগ কত (x² এর সহগ 1)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−7"},{"key":"b","text":"10"},{"key":"c","text":"7"},{"key":"d","text":"−10"}]$j$::jsonb, 'engine:HM2.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 4) and not exists (select 1 from questions x where x.body = $j$যে দ্বিঘাত সমীকরণের মূলদ্বয় 5 ও 2, তার x এর সহগ কত (x² এর সহগ 1)?$j$ and x.source_note = 'engine:HM2.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সমীকরণ: x² − (5 + (2))x + (5)(2) = 0।
x এর সহগ = −7।

অন্যগুলো কেন নয়:
- **খ:** এটা ধ্রুবক পদ।
- **গ:** x² − (α + β)x + αβ = 0।
- **ঘ:** সহগ = −(যোগফল)।

> মূল দেওয়া থাকলে: x² − Sx + P = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$যে দ্বিঘাত সমীকরণের মূলদ্বয় −2 ও 5, তার x এর সহগ কত (x² এর সহগ 1)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"−3"},{"key":"c","text":"10"},{"key":"d","text":"−10"}]$j$::jsonb, 'engine:HM2.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 4) and not exists (select 1 from questions x where x.body = $j$যে দ্বিঘাত সমীকরণের মূলদ্বয় −2 ও 5, তার x এর সহগ কত (x² এর সহগ 1)?$j$ and x.source_note = 'engine:HM2.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সমীকরণ: x² − (−2 + (5))x + (−2)(5) = 0।
x এর সহগ = −3।

অন্যগুলো কেন নয়:
- **ক:** x² − (α + β)x + αβ = 0।
- **গ:** সহগ = −(যোগফল)।
- **ঘ:** এটা ধ্রুবক পদ।

> মূল দেওয়া থাকলে: x² − Sx + P = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$যে দ্বিঘাত সমীকরণের মূলদ্বয় −2 ও 4, তার x এর সহগ কত (x² এর সহগ 1)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−2"},{"key":"b","text":"8"},{"key":"c","text":"−8"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM2.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 4) and not exists (select 1 from questions x where x.body = $j$যে দ্বিঘাত সমীকরণের মূলদ্বয় −2 ও 4, তার x এর সহগ কত (x² এর সহগ 1)?$j$ and x.source_note = 'engine:HM2.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সমীকরণ: x² − (−2 + (4))x + (−2)(4) = 0।
x এর সহগ = −2।

অন্যগুলো কেন নয়:
- **খ:** সহগ = −(যোগফল)।
- **গ:** এটা ধ্রুবক পদ।
- **ঘ:** x² − (α + β)x + αβ = 0।

> মূল দেওয়া থাকলে: x² − Sx + P = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$যে দ্বিঘাত সমীকরণের মূলদ্বয় −2 ও −3, তার x এর সহগ কত (x² এর সহগ 1)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−6"},{"key":"b","text":"6"},{"key":"c","text":"−5"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM2.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 4) and not exists (select 1 from questions x where x.body = $j$যে দ্বিঘাত সমীকরণের মূলদ্বয় −2 ও −3, তার x এর সহগ কত (x² এর সহগ 1)?$j$ and x.source_note = 'engine:HM2.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সমীকরণ: x² − (−2 + (−3))x + (−2)(−3) = 0।
x এর সহগ = 5।

অন্যগুলো কেন নয়:
- **ক:** সহগ = −(যোগফল)।
- **খ:** এটা ধ্রুবক পদ।
- **গ:** x² − (α + β)x + αβ = 0।

> মূল দেওয়া থাকলে: x² − Sx + P = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$যে দ্বিঘাত সমীকরণের মূলদ্বয় −3 ও 1, তার x এর সহগ কত (x² এর সহগ 1)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"−3"},{"key":"c","text":"2"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:HM2.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 4) and not exists (select 1 from questions x where x.body = $j$যে দ্বিঘাত সমীকরণের মূলদ্বয় −3 ও 1, তার x এর সহগ কত (x² এর সহগ 1)?$j$ and x.source_note = 'engine:HM2.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সমীকরণ: x² − (−3 + (1))x + (−3)(1) = 0।
x এর সহগ = 2।

অন্যগুলো কেন নয়:
- **ক:** সহগ = −(যোগফল)।
- **খ:** এটা ধ্রুবক পদ।
- **ঘ:** x² − (α + β)x + αβ = 0।

> মূল দেওয়া থাকলে: x² − Sx + P = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$যে দ্বিঘাত সমীকরণের মূলদ্বয় 1 ও 2, তার x এর সহগ কত (x² এর সহগ 1)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"−3"},{"key":"c","text":"2"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:HM2.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 4) and not exists (select 1 from questions x where x.body = $j$যে দ্বিঘাত সমীকরণের মূলদ্বয় 1 ও 2, তার x এর সহগ কত (x² এর সহগ 1)?$j$ and x.source_note = 'engine:HM2.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সমীকরণ: x² − (1 + (2))x + (1)(2) = 0।
x এর সহগ = −3।

অন্যগুলো কেন নয়:
- **ক:** x² − (α + β)x + αβ = 0।
- **গ:** এটা ধ্রুবক পদ।
- **ঘ:** সহগ = −(যোগফল)।

> মূল দেওয়া থাকলে: x² − Sx + P = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$যে দ্বিঘাত সমীকরণের মূলদ্বয় −1 ও −3, তার x এর সহগ কত (x² এর সহগ 1)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"−4"},{"key":"c","text":"4"},{"key":"d","text":"−3"}]$j$::jsonb, 'engine:HM2.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 4) and not exists (select 1 from questions x where x.body = $j$যে দ্বিঘাত সমীকরণের মূলদ্বয় −1 ও −3, তার x এর সহগ কত (x² এর সহগ 1)?$j$ and x.source_note = 'engine:HM2.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সমীকরণ: x² − (−1 + (−3))x + (−1)(−3) = 0।
x এর সহগ = 4।

অন্যগুলো কেন নয়:
- **ক:** এটা ধ্রুবক পদ।
- **খ:** x² − (α + β)x + αβ = 0।
- **ঘ:** সহগ = −(যোগফল)।

> মূল দেওয়া থাকলে: x² − Sx + P = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$যে দ্বিঘাত সমীকরণের মূলদ্বয় −3 ও 1, তার x এর সহগ কত (x² এর সহগ 1)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"−2"},{"key":"c","text":"2"},{"key":"d","text":"−3"}]$j$::jsonb, 'engine:HM2.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 4) and not exists (select 1 from questions x where x.body = $j$যে দ্বিঘাত সমীকরণের মূলদ্বয় −3 ও 1, তার x এর সহগ কত (x² এর সহগ 1)?$j$ and x.source_note = 'engine:HM2.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সমীকরণ: x² − (−3 + (1))x + (−3)(1) = 0।
x এর সহগ = 2।

অন্যগুলো কেন নয়:
- **ক:** সহগ = −(যোগফল)।
- **খ:** x² − (α + β)x + αβ = 0।
- **ঘ:** এটা ধ্রুবক পদ।

> মূল দেওয়া থাকলে: x² − Sx + P = 0।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.4.1.t001', pg_temp.tid('hmath2', 4, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.4.1.t001","topic":1,"level":2,"vars":{"a":{"set":[2,3]},"b":{"set":[-3,-2,-1,1,2,3,4,5]},"c":{"set":[-3,-2,-1,1,2,3,4,5]},"k":{"set":[-3,-2,-1,1,2,3,4,5]}},"variants":[{"stems":["$f(x) = {a}x^3 {signed(b)}x^2 {signed(c)}$ কে $(x {signed(-k)})$ দ্বারা ভাগ করলে ভাগশেষ কত?"],"answer":"a*k^3 + b*k*k + c","format":"int","positive":false,"distractors":[{"expr":"-a*k^3 + b*k*k + c","why":"ভাগশেষ = f(k), f(−k) নয়।"},{"expr":"a*k^3 + b*k*k","why":"ধ্রুবক পদ যোগ করো।"},{"expr":"a*k*k + b*k + c","why":"x³ এর ঘাত দেখো।"}],"solution":["ভাগশেষ উপপাদ্য: ভাগশেষ = f({k})।","= {a}({=k^3}) + ({b})({=k*k}) + ({c}) = {=a*k^3 + b*k*k + c}।"]}],"concept":["f(k) = 0 হলে (x − k) একটি উৎপাদক।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 3x^3 + 1x^2 - 3$ কে $(x - 1)$ দ্বারা ভাগ করলে ভাগশেষ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"4"},{"key":"c","text":"1"},{"key":"d","text":"−5"}]$j$::jsonb, 'engine:HM2.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 1) and not exists (select 1 from questions x where x.body = $j$$f(x) = 3x^3 + 1x^2 - 3$ কে $(x - 1)$ দ্বারা ভাগ করলে ভাগশেষ কত?$j$ and x.source_note = 'engine:HM2.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ভাগশেষ উপপাদ্য: ভাগশেষ = f(1)।
= 3(1) + (1)(1) + (−3) = 1।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** ধ্রুবক পদ যোগ করো।
- **ঘ:** ভাগশেষ = f(k), f(−k) নয়।

> f(k) = 0 হলে (x − k) একটি উৎপাদক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 3x^3 - 2x^2 + 2$ কে $(x - 2)$ দ্বারা ভাগ করলে ভাগশেষ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"10"},{"key":"c","text":"−30"},{"key":"d","text":"18"}]$j$::jsonb, 'engine:HM2.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 1) and not exists (select 1 from questions x where x.body = $j$$f(x) = 3x^3 - 2x^2 + 2$ কে $(x - 2)$ দ্বারা ভাগ করলে ভাগশেষ কত?$j$ and x.source_note = 'engine:HM2.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ভাগশেষ উপপাদ্য: ভাগশেষ = f(2)।
= 3(8) + (−2)(4) + (2) = 18।

অন্যগুলো কেন নয়:
- **ক:** ধ্রুবক পদ যোগ করো।
- **খ:** x³ এর ঘাত দেখো।
- **গ:** ভাগশেষ = f(k), f(−k) নয়।

> f(k) = 0 হলে (x − k) একটি উৎপাদক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 3x^3 + 3x^2 - 3$ কে $(x + 3)$ দ্বারা ভাগ করলে ভাগশেষ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"105"},{"key":"b","text":"15"},{"key":"c","text":"−57"},{"key":"d","text":"−54"}]$j$::jsonb, 'engine:HM2.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 1) and not exists (select 1 from questions x where x.body = $j$$f(x) = 3x^3 + 3x^2 - 3$ কে $(x + 3)$ দ্বারা ভাগ করলে ভাগশেষ কত?$j$ and x.source_note = 'engine:HM2.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ভাগশেষ উপপাদ্য: ভাগশেষ = f(−3)।
= 3(−27) + (3)(9) + (−3) = −57।

অন্যগুলো কেন নয়:
- **ক:** ভাগশেষ = f(k), f(−k) নয়।
- **খ:** x³ এর ঘাত দেখো।
- **ঘ:** ধ্রুবক পদ যোগ করো।

> f(k) = 0 হলে (x − k) একটি উৎপাদক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 3x^3 - 2x^2 + 5$ কে $(x + 1)$ দ্বারা ভাগ করলে ভাগশেষ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"0"},{"key":"c","text":"−5"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:HM2.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 1) and not exists (select 1 from questions x where x.body = $j$$f(x) = 3x^3 - 2x^2 + 5$ কে $(x + 1)$ দ্বারা ভাগ করলে ভাগশেষ কত?$j$ and x.source_note = 'engine:HM2.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ভাগশেষ উপপাদ্য: ভাগশেষ = f(−1)।
= 3(−1) + (−2)(1) + (5) = 0।

অন্যগুলো কেন নয়:
- **ক:** ভাগশেষ = f(k), f(−k) নয়।
- **গ:** ধ্রুবক পদ যোগ করো।
- **ঘ:** x³ এর ঘাত দেখো।

> f(k) = 0 হলে (x − k) একটি উৎপাদক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 3x^3 + 1x^2 + 4$ কে $(x - 4)$ দ্বারা ভাগ করলে ভাগশেষ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"208"},{"key":"b","text":"−172"},{"key":"c","text":"56"},{"key":"d","text":"212"}]$j$::jsonb, 'engine:HM2.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 1) and not exists (select 1 from questions x where x.body = $j$$f(x) = 3x^3 + 1x^2 + 4$ কে $(x - 4)$ দ্বারা ভাগ করলে ভাগশেষ কত?$j$ and x.source_note = 'engine:HM2.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ভাগশেষ উপপাদ্য: ভাগশেষ = f(4)।
= 3(64) + (1)(16) + (4) = 212।

অন্যগুলো কেন নয়:
- **ক:** ধ্রুবক পদ যোগ করো।
- **খ:** ভাগশেষ = f(k), f(−k) নয়।
- **গ:** x³ এর ঘাত দেখো।

> f(k) = 0 হলে (x − k) একটি উৎপাদক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 3x^3 - 3x^2 - 1$ কে $(x + 1)$ দ্বারা ভাগ করলে ভাগশেষ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−6"},{"key":"b","text":"5"},{"key":"c","text":"−1"},{"key":"d","text":"−7"}]$j$::jsonb, 'engine:HM2.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 1) and not exists (select 1 from questions x where x.body = $j$$f(x) = 3x^3 - 3x^2 - 1$ কে $(x + 1)$ দ্বারা ভাগ করলে ভাগশেষ কত?$j$ and x.source_note = 'engine:HM2.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ভাগশেষ উপপাদ্য: ভাগশেষ = f(−1)।
= 3(−1) + (−3)(1) + (−1) = −7।

অন্যগুলো কেন নয়:
- **ক:** ধ্রুবক পদ যোগ করো।
- **খ:** x³ এর ঘাত দেখো।
- **গ:** ভাগশেষ = f(k), f(−k) নয়।

> f(k) = 0 হলে (x − k) একটি উৎপাদক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 2x^3 + 3x^2 + 5$ কে $(x - 4)$ দ্বারা ভাগ করলে ভাগশেষ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"49"},{"key":"b","text":"181"},{"key":"c","text":"−75"},{"key":"d","text":"176"}]$j$::jsonb, 'engine:HM2.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 1) and not exists (select 1 from questions x where x.body = $j$$f(x) = 2x^3 + 3x^2 + 5$ কে $(x - 4)$ দ্বারা ভাগ করলে ভাগশেষ কত?$j$ and x.source_note = 'engine:HM2.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ভাগশেষ উপপাদ্য: ভাগশেষ = f(4)।
= 2(64) + (3)(16) + (5) = 181।

অন্যগুলো কেন নয়:
- **ক:** x³ এর ঘাত দেখো।
- **গ:** ভাগশেষ = f(k), f(−k) নয়।
- **ঘ:** ধ্রুবক পদ যোগ করো।

> f(k) = 0 হলে (x − k) একটি উৎপাদক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 3x^3 + 1x^2 + 5$ কে $(x - 4)$ দ্বারা ভাগ করলে ভাগশেষ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−171"},{"key":"b","text":"57"},{"key":"c","text":"213"},{"key":"d","text":"208"}]$j$::jsonb, 'engine:HM2.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 1) and not exists (select 1 from questions x where x.body = $j$$f(x) = 3x^3 + 1x^2 + 5$ কে $(x - 4)$ দ্বারা ভাগ করলে ভাগশেষ কত?$j$ and x.source_note = 'engine:HM2.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ভাগশেষ উপপাদ্য: ভাগশেষ = f(4)।
= 3(64) + (1)(16) + (5) = 213।

অন্যগুলো কেন নয়:
- **ক:** ভাগশেষ = f(k), f(−k) নয়।
- **খ:** x³ এর ঘাত দেখো।
- **ঘ:** ধ্রুবক পদ যোগ করো।

> f(k) = 0 হলে (x − k) একটি উৎপাদক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 2x^3 - 1x^2 + 5$ কে $(x + 2)$ দ্বারা ভাগ করলে ভাগশেষ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−20"},{"key":"b","text":"17"},{"key":"c","text":"−15"},{"key":"d","text":"15"}]$j$::jsonb, 'engine:HM2.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 1) and not exists (select 1 from questions x where x.body = $j$$f(x) = 2x^3 - 1x^2 + 5$ কে $(x + 2)$ দ্বারা ভাগ করলে ভাগশেষ কত?$j$ and x.source_note = 'engine:HM2.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ভাগশেষ উপপাদ্য: ভাগশেষ = f(−2)।
= 2(−8) + (−1)(4) + (5) = −15।

অন্যগুলো কেন নয়:
- **ক:** ধ্রুবক পদ যোগ করো।
- **খ:** ভাগশেষ = f(k), f(−k) নয়।
- **ঘ:** x³ এর ঘাত দেখো।

> f(k) = 0 হলে (x − k) একটি উৎপাদক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 3x^3 + 1x^2 + 5$ কে $(x - 4)$ দ্বারা ভাগ করলে ভাগশেষ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"208"},{"key":"b","text":"−171"},{"key":"c","text":"57"},{"key":"d","text":"213"}]$j$::jsonb, 'engine:HM2.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 1) and not exists (select 1 from questions x where x.body = $j$$f(x) = 3x^3 + 1x^2 + 5$ কে $(x - 4)$ দ্বারা ভাগ করলে ভাগশেষ কত?$j$ and x.source_note = 'engine:HM2.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ভাগশেষ উপপাদ্য: ভাগশেষ = f(4)।
= 3(64) + (1)(16) + (5) = 213।

অন্যগুলো কেন নয়:
- **ক:** ধ্রুবক পদ যোগ করো।
- **খ:** ভাগশেষ = f(k), f(−k) নয়।
- **গ:** x³ এর ঘাত দেখো।

> f(k) = 0 হলে (x − k) একটি উৎপাদক।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.4.2.t002', pg_temp.tid('hmath2', 4, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.4.2.t002","topic":2,"level":2,"vars":{"a":{"set":[1,2]},"b":{"set":[4,6,8,10]}},"variants":[{"stems":["k এর কোন মানের জন্য ${a}x^2 + {b}x + k = 0$ সমীকরণের মূলদ্বয় সমান হবে?"],"answer":"b*b/(4*a)","format":"frac","positive":true,"distractors":[{"expr":"b*b/(2*a)","why":"D = 0 → b² = 4ak।"},{"expr":"b/(4*a)","why":"b² নিতে হবে।"},{"expr":"4*a/(b*b)","why":"উল্টো।"}],"solution":["মূল সমান → D = 0 → {=b*b} − 4({a})k = 0।","k = {=b*b/(4*a)|frac}।"]}],"concept":["D = 0 হলে মূলদ্বয় −b/2a।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$k এর কোন মানের জন্য $1x^2 + 10x + k = 0$ সমীকরণের মূলদ্বয় সমান হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"25"},{"key":"b","text":"$\\frac{25}{2}$"},{"key":"c","text":"$\\frac{5}{2}$"},{"key":"d","text":"50"}]$j$::jsonb, 'engine:HM2.4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 2) and not exists (select 1 from questions x where x.body = $j$k এর কোন মানের জন্য $1x^2 + 10x + k = 0$ সমীকরণের মূলদ্বয় সমান হবে?$j$ and x.source_note = 'engine:HM2.4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$মূল সমান → D = 0 → 100 − 4(1)k = 0।
k = 25।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** b² নিতে হবে।
- **ঘ:** D = 0 → b² = 4ak।

> D = 0 হলে মূলদ্বয় −b/2a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$k এর কোন মানের জন্য $1x^2 + 10x + k = 0$ সমীকরণের মূলদ্বয় সমান হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{5}{2}$"},{"key":"b","text":"25"},{"key":"c","text":"50"},{"key":"d","text":"$\\frac{25}{2}$"}]$j$::jsonb, 'engine:HM2.4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 2) and not exists (select 1 from questions x where x.body = $j$k এর কোন মানের জন্য $1x^2 + 10x + k = 0$ সমীকরণের মূলদ্বয় সমান হবে?$j$ and x.source_note = 'engine:HM2.4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$মূল সমান → D = 0 → 100 − 4(1)k = 0।
k = 25।

অন্যগুলো কেন নয়:
- **ক:** b² নিতে হবে।
- **গ:** D = 0 → b² = 4ak।
- **ঘ:** A common slip value — recheck each step.

> D = 0 হলে মূলদ্বয় −b/2a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$k এর কোন মানের জন্য $2x^2 + 4x + k = 0$ সমীকরণের মূলদ্বয় সমান হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"4"},{"key":"c","text":"2"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb, 'engine:HM2.4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 2) and not exists (select 1 from questions x where x.body = $j$k এর কোন মানের জন্য $2x^2 + 4x + k = 0$ সমীকরণের মূলদ্বয় সমান হবে?$j$ and x.source_note = 'engine:HM2.4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$মূল সমান → D = 0 → 16 − 4(2)k = 0।
k = 2।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** D = 0 → b² = 4ak।
- **ঘ:** b² নিতে হবে।

> D = 0 হলে মূলদ্বয় −b/2a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$k এর কোন মানের জন্য $2x^2 + 8x + k = 0$ সমীকরণের মূলদ্বয় সমান হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"8"},{"key":"c","text":"$\\frac{1}{8}$"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM2.4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 2) and not exists (select 1 from questions x where x.body = $j$k এর কোন মানের জন্য $2x^2 + 8x + k = 0$ সমীকরণের মূলদ্বয় সমান হবে?$j$ and x.source_note = 'engine:HM2.4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$মূল সমান → D = 0 → 64 − 4(2)k = 0।
k = 8।

অন্যগুলো কেন নয়:
- **ক:** D = 0 → b² = 4ak।
- **গ:** উল্টো।
- **ঘ:** b² নিতে হবে।

> D = 0 হলে মূলদ্বয় −b/2a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$k এর কোন মানের জন্য $2x^2 + 4x + k = 0$ সমীকরণের মূলদ্বয় সমান হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"1"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM2.4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 2) and not exists (select 1 from questions x where x.body = $j$k এর কোন মানের জন্য $2x^2 + 4x + k = 0$ সমীকরণের মূলদ্বয় সমান হবে?$j$ and x.source_note = 'engine:HM2.4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$মূল সমান → D = 0 → 16 − 4(2)k = 0।
k = 2।

অন্যগুলো কেন নয়:
- **ক:** D = 0 → b² = 4ak।
- **খ:** A common slip value — recheck each step.
- **গ:** b² নিতে হবে।

> D = 0 হলে মূলদ্বয় −b/2a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$k এর কোন মানের জন্য $1x^2 + 10x + k = 0$ সমীকরণের মূলদ্বয় সমান হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"25"},{"key":"b","text":"50"},{"key":"c","text":"$\\frac{5}{2}$"},{"key":"d","text":"$\\frac{25}{2}$"}]$j$::jsonb, 'engine:HM2.4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 2) and not exists (select 1 from questions x where x.body = $j$k এর কোন মানের জন্য $1x^2 + 10x + k = 0$ সমীকরণের মূলদ্বয় সমান হবে?$j$ and x.source_note = 'engine:HM2.4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$মূল সমান → D = 0 → 100 − 4(1)k = 0।
k = 25।

অন্যগুলো কেন নয়:
- **খ:** D = 0 → b² = 4ak।
- **গ:** b² নিতে হবে।
- **ঘ:** A common slip value — recheck each step.

> D = 0 হলে মূলদ্বয় −b/2a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$k এর কোন মানের জন্য $1x^2 + 8x + k = 0$ সমীকরণের মূলদ্বয় সমান হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"32"},{"key":"c","text":"2"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:HM2.4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 2) and not exists (select 1 from questions x where x.body = $j$k এর কোন মানের জন্য $1x^2 + 8x + k = 0$ সমীকরণের মূলদ্বয় সমান হবে?$j$ and x.source_note = 'engine:HM2.4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$মূল সমান → D = 0 → 64 − 4(1)k = 0।
k = 16।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** D = 0 → b² = 4ak।
- **গ:** b² নিতে হবে।

> D = 0 হলে মূলদ্বয় −b/2a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$k এর কোন মানের জন্য $2x^2 + 10x + k = 0$ সমীকরণের মূলদ্বয় সমান হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"25"},{"key":"b","text":"$\\frac{25}{2}$"},{"key":"c","text":"$\\frac{5}{4}$"},{"key":"d","text":"$\\frac{25}{4}$"}]$j$::jsonb, 'engine:HM2.4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 2) and not exists (select 1 from questions x where x.body = $j$k এর কোন মানের জন্য $2x^2 + 10x + k = 0$ সমীকরণের মূলদ্বয় সমান হবে?$j$ and x.source_note = 'engine:HM2.4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$মূল সমান → D = 0 → 100 − 4(2)k = 0।
k = $\frac{25}{2}$।

অন্যগুলো কেন নয়:
- **ক:** D = 0 → b² = 4ak।
- **গ:** b² নিতে হবে।
- **ঘ:** A common slip value — recheck each step.

> D = 0 হলে মূলদ্বয় −b/2a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$k এর কোন মানের জন্য $2x^2 + 10x + k = 0$ সমীকরণের মূলদ্বয় সমান হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{25}{2}$"},{"key":"b","text":"$\\frac{25}{4}$"},{"key":"c","text":"25"},{"key":"d","text":"$\\frac{5}{4}$"}]$j$::jsonb, 'engine:HM2.4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 2) and not exists (select 1 from questions x where x.body = $j$k এর কোন মানের জন্য $2x^2 + 10x + k = 0$ সমীকরণের মূলদ্বয় সমান হবে?$j$ and x.source_note = 'engine:HM2.4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$মূল সমান → D = 0 → 100 − 4(2)k = 0।
k = $\frac{25}{2}$।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** D = 0 → b² = 4ak।
- **ঘ:** b² নিতে হবে।

> D = 0 হলে মূলদ্বয় −b/2a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$k এর কোন মানের জন্য $2x^2 + 10x + k = 0$ সমীকরণের মূলদ্বয় সমান হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{5}{4}$"},{"key":"b","text":"$\\frac{25}{4}$"},{"key":"c","text":"25"},{"key":"d","text":"$\\frac{25}{2}$"}]$j$::jsonb, 'engine:HM2.4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 2) and not exists (select 1 from questions x where x.body = $j$k এর কোন মানের জন্য $2x^2 + 10x + k = 0$ সমীকরণের মূলদ্বয় সমান হবে?$j$ and x.source_note = 'engine:HM2.4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$মূল সমান → D = 0 → 100 − 4(2)k = 0।
k = $\frac{25}{2}$।

অন্যগুলো কেন নয়:
- **ক:** b² নিতে হবে।
- **খ:** A common slip value — recheck each step.
- **গ:** D = 0 → b² = 4ak।

> D = 0 হলে মূলদ্বয় −b/2a।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.4.5.t001', pg_temp.tid('hmath2', 4, 5), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.4.5.t001","topic":5,"level":2,"vars":{"a":{"set":[1,2]},"b":{"set":[-3,-2,-1,1,2,3,4,5]},"c":{"set":[-3,-2,-1,1,2,3,4,5]},"d":{"set":[-3,-2,-1,1,2,3,4,5]}},"variants":[{"stems":["${a}x^3 {signed(b)}x^2 {signed(c)}x {signed(d)} = 0$ সমীকরণের মূল তিনটির গুণফল কত?"],"answer":"-d/a","format":"frac","positive":false,"distractors":[{"expr":"d/a","why":"αβγ = −d/a।"},{"expr":"-b/a","why":"এটা যোগফল।"},{"expr":"c/a","why":"এটা দুটি করে গুণফলের যোগফল।"}],"solution":["ত্রিঘাতে αβγ = −d/a।","= −({d})/{a} = {=-d/a|frac}।"]}],"concept":["α + β + γ = −b/a, αβ + βγ + γα = c/a।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$2x^3 + 2x^2 + 4x - 1 = 0$ সমীকরণের মূল তিনটির গুণফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−1"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"2"},{"key":"d","text":"$-\\frac{1}{2}$"}]$j$::jsonb, 'engine:HM2.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 5) and not exists (select 1 from questions x where x.body = $j$$2x^3 + 2x^2 + 4x - 1 = 0$ সমীকরণের মূল তিনটির গুণফল কত?$j$ and x.source_note = 'engine:HM2.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ত্রিঘাতে αβγ = −d/a।
= −(−1)/2 = $\frac{1}{2}$।

অন্যগুলো কেন নয়:
- **ক:** এটা যোগফল।
- **গ:** এটা দুটি করে গুণফলের যোগফল।
- **ঘ:** αβγ = −d/a।

> α + β + γ = −b/a, αβ + βγ + γα = c/a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$1x^3 + 2x^2 + 4x + 3 = 0$ সমীকরণের মূল তিনটির গুণফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−2"},{"key":"b","text":"−3"},{"key":"c","text":"4"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM2.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 5) and not exists (select 1 from questions x where x.body = $j$$1x^3 + 2x^2 + 4x + 3 = 0$ সমীকরণের মূল তিনটির গুণফল কত?$j$ and x.source_note = 'engine:HM2.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ত্রিঘাতে αβγ = −d/a।
= −(3)/1 = −3।

অন্যগুলো কেন নয়:
- **ক:** এটা যোগফল।
- **গ:** এটা দুটি করে গুণফলের যোগফল।
- **ঘ:** αβγ = −d/a।

> α + β + γ = −b/a, αβ + βγ + γα = c/a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$1x^3 + 5x^2 - 3x + 1 = 0$ সমীকরণের মূল তিনটির গুণফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−5"},{"key":"b","text":"−1"},{"key":"c","text":"1"},{"key":"d","text":"−3"}]$j$::jsonb, 'engine:HM2.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 5) and not exists (select 1 from questions x where x.body = $j$$1x^3 + 5x^2 - 3x + 1 = 0$ সমীকরণের মূল তিনটির গুণফল কত?$j$ and x.source_note = 'engine:HM2.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ত্রিঘাতে αβγ = −d/a।
= −(1)/1 = −1।

অন্যগুলো কেন নয়:
- **ক:** এটা যোগফল।
- **গ:** αβγ = −d/a।
- **ঘ:** এটা দুটি করে গুণফলের যোগফল।

> α + β + γ = −b/a, αβ + βγ + γα = c/a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$2x^3 - 2x^2 - 1x + 1 = 0$ সমীকরণের মূল তিনটির গুণফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{1}{2}$"},{"key":"b","text":"−1"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM2.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 5) and not exists (select 1 from questions x where x.body = $j$$2x^3 - 2x^2 - 1x + 1 = 0$ সমীকরণের মূল তিনটির গুণফল কত?$j$ and x.source_note = 'engine:HM2.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ত্রিঘাতে αβγ = −d/a।
= −(1)/2 = $-\frac{1}{2}$।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** αβγ = −d/a।
- **ঘ:** এটা যোগফল।

> α + β + γ = −b/a, αβ + βγ + γα = c/a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$2x^3 + 4x^2 - 3x - 2 = 0$ সমীকরণের মূল তিনটির গুণফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{3}{2}$"},{"key":"b","text":"1"},{"key":"c","text":"−2"},{"key":"d","text":"−1"}]$j$::jsonb, 'engine:HM2.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 5) and not exists (select 1 from questions x where x.body = $j$$2x^3 + 4x^2 - 3x - 2 = 0$ সমীকরণের মূল তিনটির গুণফল কত?$j$ and x.source_note = 'engine:HM2.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ত্রিঘাতে αβγ = −d/a।
= −(−2)/2 = 1।

অন্যগুলো কেন নয়:
- **ক:** এটা দুটি করে গুণফলের যোগফল।
- **গ:** এটা যোগফল।
- **ঘ:** αβγ = −d/a।

> α + β + γ = −b/a, αβ + βγ + γα = c/a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$2x^3 + 3x^2 - 1x - 2 = 0$ সমীকরণের মূল তিনটির গুণফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{1}{2}$"},{"key":"b","text":"$-\\frac{3}{2}$"},{"key":"c","text":"1"},{"key":"d","text":"−1"}]$j$::jsonb, 'engine:HM2.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 5) and not exists (select 1 from questions x where x.body = $j$$2x^3 + 3x^2 - 1x - 2 = 0$ সমীকরণের মূল তিনটির গুণফল কত?$j$ and x.source_note = 'engine:HM2.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ত্রিঘাতে αβγ = −d/a।
= −(−2)/2 = 1।

অন্যগুলো কেন নয়:
- **ক:** এটা দুটি করে গুণফলের যোগফল।
- **খ:** এটা যোগফল।
- **ঘ:** αβγ = −d/a।

> α + β + γ = −b/a, αβ + βγ + γα = c/a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$1x^3 - 3x^2 - 2x - 3 = 0$ সমীকরণের মূল তিনটির গুণফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"−2"},{"key":"c","text":"−3"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM2.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 5) and not exists (select 1 from questions x where x.body = $j$$1x^3 - 3x^2 - 2x - 3 = 0$ সমীকরণের মূল তিনটির গুণফল কত?$j$ and x.source_note = 'engine:HM2.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ত্রিঘাতে αβγ = −d/a।
= −(−3)/1 = 3।

অন্যগুলো কেন নয়:
- **খ:** এটা দুটি করে গুণফলের যোগফল।
- **গ:** αβγ = −d/a।
- **ঘ:** A common slip value — recheck each step.

> α + β + γ = −b/a, αβ + βγ + γα = c/a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$1x^3 + 4x^2 + 1x + 4 = 0$ সমীকরণের মূল তিনটির গুণফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−4"},{"key":"b","text":"4"},{"key":"c","text":"1"},{"key":"d","text":"−8"}]$j$::jsonb, 'engine:HM2.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 5) and not exists (select 1 from questions x where x.body = $j$$1x^3 + 4x^2 + 1x + 4 = 0$ সমীকরণের মূল তিনটির গুণফল কত?$j$ and x.source_note = 'engine:HM2.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ত্রিঘাতে αβγ = −d/a।
= −(4)/1 = −4।

অন্যগুলো কেন নয়:
- **খ:** αβγ = −d/a।
- **গ:** এটা দুটি করে গুণফলের যোগফল।
- **ঘ:** A common slip value — recheck each step.

> α + β + γ = −b/a, αβ + βγ + γα = c/a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$1x^3 - 1x^2 - 2x + 1 = 0$ সমীকরণের মূল তিনটির গুণফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{1}{2}$"},{"key":"b","text":"−1"},{"key":"c","text":"−2"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM2.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 5) and not exists (select 1 from questions x where x.body = $j$$1x^3 - 1x^2 - 2x + 1 = 0$ সমীকরণের মূল তিনটির গুণফল কত?$j$ and x.source_note = 'engine:HM2.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ত্রিঘাতে αβγ = −d/a।
= −(1)/1 = −1।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** এটা দুটি করে গুণফলের যোগফল।
- **ঘ:** αβγ = −d/a।

> α + β + γ = −b/a, αβ + βγ + γα = c/a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$2x^3 + 4x^2 + 2x - 2 = 0$ সমীকরণের মূল তিনটির গুণফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"−2"},{"key":"c","text":"−1"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM2.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 5) and not exists (select 1 from questions x where x.body = $j$$2x^3 + 4x^2 + 2x - 2 = 0$ সমীকরণের মূল তিনটির গুণফল কত?$j$ and x.source_note = 'engine:HM2.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ত্রিঘাতে αβγ = −d/a।
= −(−2)/2 = 1।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** এটা যোগফল।
- **গ:** αβγ = −d/a।

> α + β + γ = −b/a, αβ + βγ + γα = c/a।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.4.2.t003', pg_temp.tid('hmath2', 4, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.4.2.t003","topic":2,"level":2,"vars":{"z":{"set":[1]}},"contexts":[{"e":"x^2 - 6x + 9 = 0","v":"বাস্তব ও সমান","w1":"বাস্তব ও অসমান","w2":"জটিল (অবাস্তব)","w3":"মূলদ ও অসমান"},{"e":"x^2 + 2x + 5 = 0","v":"জটিল (অবাস্তব)","w1":"বাস্তব ও সমান","w2":"বাস্তব ও অসমান","w3":"মূলদ ও অসমান"},{"e":"x^2 - 5x + 6 = 0","v":"বাস্তব, অসমান ও মূলদ","w1":"বাস্তব ও সমান","w2":"জটিল (অবাস্তব)","w3":"বাস্তব, অসমান ও অমূলদ"},{"e":"x^2 - 4x + 1 = 0","v":"বাস্তব, অসমান ও অমূলদ","w1":"বাস্তব, অসমান ও মূলদ","w2":"জটিল (অবাস্তব)","w3":"বাস্তব ও সমান"},{"e":"2x^2 + 3x + 4 = 0","v":"জটিল (অবাস্তব)","w1":"বাস্তব ও সমান","w2":"বাস্তব, অসমান ও মূলদ","w3":"বাস্তব, অসমান ও অমূলদ"}],"variants":[{"stems":["${e}$ সমীকরণের মূলদ্বয়ের প্রকৃতি কেমন?"],"answer_text":"{v}","distractors":[{"text":"{w1}","why":"নিশ্চায়ক D = b² − 4ac হিসাব করো।"},{"text":"{w2}","why":"D এর চিহ্ন দেখো।"},{"text":"{w3}","why":"D পূর্ণবর্গ কি না দেখো।"}],"solution":["D = b² − 4ac নির্ণয় করো।","উত্তর: {v}।"]}],"concept":["D > 0 ও পূর্ণবর্গ → মূলদ ও অসমান; D > 0 কিন্তু পূর্ণবর্গ নয় → অমূলদ; D = 0 → সমান; D < 0 → জটিল।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 - 4x + 1 = 0$ সমীকরণের মূলদ্বয়ের প্রকৃতি কেমন?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বাস্তব ও সমান"},{"key":"b","text":"বাস্তব, অসমান ও মূলদ"},{"key":"c","text":"বাস্তব, অসমান ও অমূলদ"},{"key":"d","text":"জটিল (অবাস্তব)"}]$j$::jsonb, 'engine:HM2.4.2.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 - 4x + 1 = 0$ সমীকরণের মূলদ্বয়ের প্রকৃতি কেমন?$j$ and x.source_note = 'engine:HM2.4.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$D = b² − 4ac নির্ণয় করো।
উত্তর: বাস্তব, অসমান ও অমূলদ।

অন্যগুলো কেন নয়:
- **ক:** D পূর্ণবর্গ কি না দেখো।
- **খ:** নিশ্চায়ক D = b² − 4ac হিসাব করো।
- **ঘ:** D এর চিহ্ন দেখো।

> D > 0 ও পূর্ণবর্গ → মূলদ ও অসমান; D > 0 কিন্তু পূর্ণবর্গ নয় → অমূলদ; D = 0 → সমান; D < 0 → জটিল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + 2x + 5 = 0$ সমীকরণের মূলদ্বয়ের প্রকৃতি কেমন?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"মূলদ ও অসমান"},{"key":"b","text":"বাস্তব ও সমান"},{"key":"c","text":"জটিল (অবাস্তব)"},{"key":"d","text":"বাস্তব ও অসমান"}]$j$::jsonb, 'engine:HM2.4.2.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 + 2x + 5 = 0$ সমীকরণের মূলদ্বয়ের প্রকৃতি কেমন?$j$ and x.source_note = 'engine:HM2.4.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$D = b² − 4ac নির্ণয় করো।
উত্তর: জটিল (অবাস্তব)।

অন্যগুলো কেন নয়:
- **ক:** D পূর্ণবর্গ কি না দেখো।
- **খ:** নিশ্চায়ক D = b² − 4ac হিসাব করো।
- **ঘ:** D এর চিহ্ন দেখো।

> D > 0 ও পূর্ণবর্গ → মূলদ ও অসমান; D > 0 কিন্তু পূর্ণবর্গ নয় → অমূলদ; D = 0 → সমান; D < 0 → জটিল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 - 6x + 9 = 0$ সমীকরণের মূলদ্বয়ের প্রকৃতি কেমন?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বাস্তব ও অসমান"},{"key":"b","text":"মূলদ ও অসমান"},{"key":"c","text":"বাস্তব ও সমান"},{"key":"d","text":"জটিল (অবাস্তব)"}]$j$::jsonb, 'engine:HM2.4.2.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 - 6x + 9 = 0$ সমীকরণের মূলদ্বয়ের প্রকৃতি কেমন?$j$ and x.source_note = 'engine:HM2.4.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$D = b² − 4ac নির্ণয় করো।
উত্তর: বাস্তব ও সমান।

অন্যগুলো কেন নয়:
- **ক:** নিশ্চায়ক D = b² − 4ac হিসাব করো।
- **খ:** D পূর্ণবর্গ কি না দেখো।
- **ঘ:** D এর চিহ্ন দেখো।

> D > 0 ও পূর্ণবর্গ → মূলদ ও অসমান; D > 0 কিন্তু পূর্ণবর্গ নয় → অমূলদ; D = 0 → সমান; D < 0 → জটিল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 - 6x + 9 = 0$ সমীকরণের মূলদ্বয়ের প্রকৃতি কেমন?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"মূলদ ও অসমান"},{"key":"b","text":"বাস্তব ও অসমান"},{"key":"c","text":"জটিল (অবাস্তব)"},{"key":"d","text":"বাস্তব ও সমান"}]$j$::jsonb, 'engine:HM2.4.2.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 - 6x + 9 = 0$ সমীকরণের মূলদ্বয়ের প্রকৃতি কেমন?$j$ and x.source_note = 'engine:HM2.4.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$D = b² − 4ac নির্ণয় করো।
উত্তর: বাস্তব ও সমান।

অন্যগুলো কেন নয়:
- **ক:** D পূর্ণবর্গ কি না দেখো।
- **খ:** নিশ্চায়ক D = b² − 4ac হিসাব করো।
- **গ:** D এর চিহ্ন দেখো।

> D > 0 ও পূর্ণবর্গ → মূলদ ও অসমান; D > 0 কিন্তু পূর্ণবর্গ নয় → অমূলদ; D = 0 → সমান; D < 0 → জটিল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$2x^2 + 3x + 4 = 0$ সমীকরণের মূলদ্বয়ের প্রকৃতি কেমন?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বাস্তব, অসমান ও মূলদ"},{"key":"b","text":"জটিল (অবাস্তব)"},{"key":"c","text":"বাস্তব, অসমান ও অমূলদ"},{"key":"d","text":"বাস্তব ও সমান"}]$j$::jsonb, 'engine:HM2.4.2.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 2) and not exists (select 1 from questions x where x.body = $j$$2x^2 + 3x + 4 = 0$ সমীকরণের মূলদ্বয়ের প্রকৃতি কেমন?$j$ and x.source_note = 'engine:HM2.4.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$D = b² − 4ac নির্ণয় করো।
উত্তর: জটিল (অবাস্তব)।

অন্যগুলো কেন নয়:
- **ক:** D এর চিহ্ন দেখো।
- **গ:** D পূর্ণবর্গ কি না দেখো।
- **ঘ:** নিশ্চায়ক D = b² − 4ac হিসাব করো।

> D > 0 ও পূর্ণবর্গ → মূলদ ও অসমান; D > 0 কিন্তু পূর্ণবর্গ নয় → অমূলদ; D = 0 → সমান; D < 0 → জটিল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + 2x + 5 = 0$ সমীকরণের মূলদ্বয়ের প্রকৃতি কেমন?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বাস্তব ও অসমান"},{"key":"b","text":"বাস্তব ও সমান"},{"key":"c","text":"জটিল (অবাস্তব)"},{"key":"d","text":"মূলদ ও অসমান"}]$j$::jsonb, 'engine:HM2.4.2.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 + 2x + 5 = 0$ সমীকরণের মূলদ্বয়ের প্রকৃতি কেমন?$j$ and x.source_note = 'engine:HM2.4.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$D = b² − 4ac নির্ণয় করো।
উত্তর: জটিল (অবাস্তব)।

অন্যগুলো কেন নয়:
- **ক:** D এর চিহ্ন দেখো।
- **খ:** নিশ্চায়ক D = b² − 4ac হিসাব করো।
- **ঘ:** D পূর্ণবর্গ কি না দেখো।

> D > 0 ও পূর্ণবর্গ → মূলদ ও অসমান; D > 0 কিন্তু পূর্ণবর্গ নয় → অমূলদ; D = 0 → সমান; D < 0 → জটিল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 - 6x + 9 = 0$ সমীকরণের মূলদ্বয়ের প্রকৃতি কেমন?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বাস্তব ও সমান"},{"key":"b","text":"মূলদ ও অসমান"},{"key":"c","text":"বাস্তব ও অসমান"},{"key":"d","text":"জটিল (অবাস্তব)"}]$j$::jsonb, 'engine:HM2.4.2.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 - 6x + 9 = 0$ সমীকরণের মূলদ্বয়ের প্রকৃতি কেমন?$j$ and x.source_note = 'engine:HM2.4.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$D = b² − 4ac নির্ণয় করো।
উত্তর: বাস্তব ও সমান।

অন্যগুলো কেন নয়:
- **খ:** D পূর্ণবর্গ কি না দেখো।
- **গ:** নিশ্চায়ক D = b² − 4ac হিসাব করো।
- **ঘ:** D এর চিহ্ন দেখো।

> D > 0 ও পূর্ণবর্গ → মূলদ ও অসমান; D > 0 কিন্তু পূর্ণবর্গ নয় → অমূলদ; D = 0 → সমান; D < 0 → জটিল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + 2x + 5 = 0$ সমীকরণের মূলদ্বয়ের প্রকৃতি কেমন?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"মূলদ ও অসমান"},{"key":"b","text":"জটিল (অবাস্তব)"},{"key":"c","text":"বাস্তব ও অসমান"},{"key":"d","text":"বাস্তব ও সমান"}]$j$::jsonb, 'engine:HM2.4.2.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 + 2x + 5 = 0$ সমীকরণের মূলদ্বয়ের প্রকৃতি কেমন?$j$ and x.source_note = 'engine:HM2.4.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$D = b² − 4ac নির্ণয় করো।
উত্তর: জটিল (অবাস্তব)।

অন্যগুলো কেন নয়:
- **ক:** D পূর্ণবর্গ কি না দেখো।
- **গ:** D এর চিহ্ন দেখো।
- **ঘ:** নিশ্চায়ক D = b² − 4ac হিসাব করো।

> D > 0 ও পূর্ণবর্গ → মূলদ ও অসমান; D > 0 কিন্তু পূর্ণবর্গ নয় → অমূলদ; D = 0 → সমান; D < 0 → জটিল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 - 4x + 1 = 0$ সমীকরণের মূলদ্বয়ের প্রকৃতি কেমন?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বাস্তব ও সমান"},{"key":"b","text":"বাস্তব, অসমান ও মূলদ"},{"key":"c","text":"জটিল (অবাস্তব)"},{"key":"d","text":"বাস্তব, অসমান ও অমূলদ"}]$j$::jsonb, 'engine:HM2.4.2.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 - 4x + 1 = 0$ সমীকরণের মূলদ্বয়ের প্রকৃতি কেমন?$j$ and x.source_note = 'engine:HM2.4.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$D = b² − 4ac নির্ণয় করো।
উত্তর: বাস্তব, অসমান ও অমূলদ।

অন্যগুলো কেন নয়:
- **ক:** D পূর্ণবর্গ কি না দেখো।
- **খ:** নিশ্চায়ক D = b² − 4ac হিসাব করো।
- **গ:** D এর চিহ্ন দেখো।

> D > 0 ও পূর্ণবর্গ → মূলদ ও অসমান; D > 0 কিন্তু পূর্ণবর্গ নয় → অমূলদ; D = 0 → সমান; D < 0 → জটিল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$2x^2 + 3x + 4 = 0$ সমীকরণের মূলদ্বয়ের প্রকৃতি কেমন?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"জটিল (অবাস্তব)"},{"key":"b","text":"বাস্তব ও সমান"},{"key":"c","text":"বাস্তব, অসমান ও মূলদ"},{"key":"d","text":"বাস্তব, অসমান ও অমূলদ"}]$j$::jsonb, 'engine:HM2.4.2.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 2) and not exists (select 1 from questions x where x.body = $j$$2x^2 + 3x + 4 = 0$ সমীকরণের মূলদ্বয়ের প্রকৃতি কেমন?$j$ and x.source_note = 'engine:HM2.4.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$D = b² − 4ac নির্ণয় করো।
উত্তর: জটিল (অবাস্তব)।

অন্যগুলো কেন নয়:
- **খ:** নিশ্চায়ক D = b² − 4ac হিসাব করো।
- **গ:** D এর চিহ্ন দেখো।
- **ঘ:** D পূর্ণবর্গ কি না দেখো।

> D > 0 ও পূর্ণবর্গ → মূলদ ও অসমান; D > 0 কিন্তু পূর্ণবর্গ নয় → অমূলদ; D = 0 → সমান; D < 0 → জটিল।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.4.3.p001', pg_temp.tid('hmath2', 4, 3), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HM2.4.3.p001","topic":3,"level":2,"stems":{"pick_true":["দ্বিঘাত সমীকরণ সম্পর্কে কোনটি সঠিক?"],"pick_false":["দ্বিঘাত সমীকরণ সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"বাস্তব সহগবিশিষ্ট সমীকরণের জটিল মূল জোড়ায় (অনুবন্ধী) থাকে।","why":"a ± ib।"},{"text":"মূলদ সহগবিশিষ্ট সমীকরণের অমূলদ মূল জোড়ায় থাকে।","why":"p ± √q।"},{"text":"c = 0 হলে একটি মূল শূন্য।","why":"x(ax + b) = 0।"},{"text":"b = 0 হলে মূলদ্বয় সমান ও বিপরীত চিহ্নের।","why":"α + β = 0।"}],"false":[{"text":"D < 0 হলে মূলদ্বয় বাস্তব।","why":"জটিল।"},{"text":"α + β = b/a।","why":"−b/a।"},{"text":"a = c হলে মূলদ্বয় সমান।","why":"পরস্পর অন্যোন্যক।"},{"text":"একটি মূল 2 + i হলে অপরটি −2 + i।","why":"2 − i।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিঘাত সমীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"b = 0 হলে মূলদ্বয় সমান ও বিপরীত চিহ্নের।"},{"key":"b","text":"c = 0 হলে একটি মূল শূন্য।"},{"key":"c","text":"বাস্তব সহগবিশিষ্ট সমীকরণের জটিল মূল জোড়ায় (অনুবন্ধী) থাকে।"},{"key":"d","text":"একটি মূল 2 + i হলে অপরটি −2 + i।"}]$j$::jsonb, 'engine:HM2.4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$দ্বিঘাত সমীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.4.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: 2 − i।

অন্যগুলো কেন নয়:
- **ক:** True: α + β = 0।
- **খ:** True: x(ax + b) = 0।
- **গ:** True: a ± ib।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিঘাত সমীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"a = c হলে মূলদ্বয় সমান।"},{"key":"b","text":"c = 0 হলে একটি মূল শূন্য।"},{"key":"c","text":"b = 0 হলে মূলদ্বয় সমান ও বিপরীত চিহ্নের।"},{"key":"d","text":"মূলদ সহগবিশিষ্ট সমীকরণের অমূলদ মূল জোড়ায় থাকে।"}]$j$::jsonb, 'engine:HM2.4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$দ্বিঘাত সমীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.4.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: পরস্পর অন্যোন্যক।

অন্যগুলো কেন নয়:
- **খ:** True: x(ax + b) = 0।
- **গ:** True: α + β = 0।
- **ঘ:** True: p ± √q।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিঘাত সমীকরণ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"a = c হলে মূলদ্বয় সমান।"},{"key":"b","text":"b = 0 হলে মূলদ্বয় সমান ও বিপরীত চিহ্নের।"},{"key":"c","text":"একটি মূল 2 + i হলে অপরটি −2 + i।"},{"key":"d","text":"α + β = b/a।"}]$j$::jsonb, 'engine:HM2.4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$দ্বিঘাত সমীকরণ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.4.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: α + β = 0।

অন্যগুলো কেন নয়:
- **ক:** False: পরস্পর অন্যোন্যক।
- **গ:** False: 2 − i।
- **ঘ:** False: −b/a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিঘাত সমীকরণ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"a = c হলে মূলদ্বয় সমান।"},{"key":"b","text":"α + β = b/a।"},{"key":"c","text":"b = 0 হলে মূলদ্বয় সমান ও বিপরীত চিহ্নের।"},{"key":"d","text":"D < 0 হলে মূলদ্বয় বাস্তব।"}]$j$::jsonb, 'engine:HM2.4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$দ্বিঘাত সমীকরণ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.4.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: α + β = 0।

অন্যগুলো কেন নয়:
- **ক:** False: পরস্পর অন্যোন্যক।
- **খ:** False: −b/a।
- **ঘ:** False: জটিল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিঘাত সমীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"b = 0 হলে মূলদ্বয় সমান ও বিপরীত চিহ্নের।"},{"key":"b","text":"a = c হলে মূলদ্বয় সমান।"},{"key":"c","text":"c = 0 হলে একটি মূল শূন্য।"},{"key":"d","text":"মূলদ সহগবিশিষ্ট সমীকরণের অমূলদ মূল জোড়ায় থাকে।"}]$j$::jsonb, 'engine:HM2.4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$দ্বিঘাত সমীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.4.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: পরস্পর অন্যোন্যক।

অন্যগুলো কেন নয়:
- **ক:** True: α + β = 0।
- **গ:** True: x(ax + b) = 0।
- **ঘ:** True: p ± √q।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিঘাত সমীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"মূলদ সহগবিশিষ্ট সমীকরণের অমূলদ মূল জোড়ায় থাকে।"},{"key":"b","text":"c = 0 হলে একটি মূল শূন্য।"},{"key":"c","text":"একটি মূল 2 + i হলে অপরটি −2 + i।"},{"key":"d","text":"বাস্তব সহগবিশিষ্ট সমীকরণের জটিল মূল জোড়ায় (অনুবন্ধী) থাকে।"}]$j$::jsonb, 'engine:HM2.4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$দ্বিঘাত সমীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.4.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: 2 − i।

অন্যগুলো কেন নয়:
- **ক:** True: p ± √q।
- **খ:** True: x(ax + b) = 0।
- **ঘ:** True: a ± ib।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিঘাত সমীকরণ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"D < 0 হলে মূলদ্বয় বাস্তব।"},{"key":"b","text":"বাস্তব সহগবিশিষ্ট সমীকরণের জটিল মূল জোড়ায় (অনুবন্ধী) থাকে।"},{"key":"c","text":"α + β = b/a।"},{"key":"d","text":"a = c হলে মূলদ্বয় সমান।"}]$j$::jsonb, 'engine:HM2.4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$দ্বিঘাত সমীকরণ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.4.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: a ± ib।

অন্যগুলো কেন নয়:
- **ক:** False: জটিল।
- **গ:** False: −b/a।
- **ঘ:** False: পরস্পর অন্যোন্যক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিঘাত সমীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"b = 0 হলে মূলদ্বয় সমান ও বিপরীত চিহ্নের।"},{"key":"b","text":"মূলদ সহগবিশিষ্ট সমীকরণের অমূলদ মূল জোড়ায় থাকে।"},{"key":"c","text":"c = 0 হলে একটি মূল শূন্য।"},{"key":"d","text":"D < 0 হলে মূলদ্বয় বাস্তব।"}]$j$::jsonb, 'engine:HM2.4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$দ্বিঘাত সমীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.4.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: জটিল।

অন্যগুলো কেন নয়:
- **ক:** True: α + β = 0।
- **খ:** True: p ± √q।
- **গ:** True: x(ax + b) = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিঘাত সমীকরণ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"b = 0 হলে মূলদ্বয় সমান ও বিপরীত চিহ্নের।"},{"key":"b","text":"a = c হলে মূলদ্বয় সমান।"},{"key":"c","text":"α + β = b/a।"},{"key":"d","text":"একটি মূল 2 + i হলে অপরটি −2 + i।"}]$j$::jsonb, 'engine:HM2.4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$দ্বিঘাত সমীকরণ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.4.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: α + β = 0।

অন্যগুলো কেন নয়:
- **খ:** False: পরস্পর অন্যোন্যক।
- **গ:** False: −b/a।
- **ঘ:** False: 2 − i।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিঘাত সমীকরণ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"a = c হলে মূলদ্বয় সমান।"},{"key":"b","text":"D < 0 হলে মূলদ্বয় বাস্তব।"},{"key":"c","text":"মূলদ সহগবিশিষ্ট সমীকরণের অমূলদ মূল জোড়ায় থাকে।"},{"key":"d","text":"α + β = b/a।"}]$j$::jsonb, 'engine:HM2.4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$দ্বিঘাত সমীকরণ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.4.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: p ± √q।

অন্যগুলো কেন নয়:
- **ক:** False: পরস্পর অন্যোন্যক।
- **খ:** False: জটিল।
- **ঘ:** False: −b/a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিঘাত সমীকরণ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"একটি মূল 2 + i হলে অপরটি −2 + i।"},{"key":"b","text":"α + β = b/a।"},{"key":"c","text":"D < 0 হলে মূলদ্বয় বাস্তব।"},{"key":"d","text":"মূলদ সহগবিশিষ্ট সমীকরণের অমূলদ মূল জোড়ায় থাকে।"}]$j$::jsonb, 'engine:HM2.4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$দ্বিঘাত সমীকরণ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.4.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: p ± √q।

অন্যগুলো কেন নয়:
- **ক:** False: 2 − i।
- **খ:** False: −b/a।
- **গ:** False: জটিল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিঘাত সমীকরণ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"a = c হলে মূলদ্বয় সমান।"},{"key":"b","text":"D < 0 হলে মূলদ্বয় বাস্তব।"},{"key":"c","text":"মূলদ সহগবিশিষ্ট সমীকরণের অমূলদ মূল জোড়ায় থাকে।"},{"key":"d","text":"একটি মূল 2 + i হলে অপরটি −2 + i।"}]$j$::jsonb, 'engine:HM2.4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$দ্বিঘাত সমীকরণ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.4.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: p ± √q।

অন্যগুলো কেন নয়:
- **ক:** False: পরস্পর অন্যোন্যক।
- **খ:** False: জটিল।
- **ঘ:** False: 2 − i।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিঘাত সমীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বাস্তব সহগবিশিষ্ট সমীকরণের জটিল মূল জোড়ায় (অনুবন্ধী) থাকে।"},{"key":"b","text":"c = 0 হলে একটি মূল শূন্য।"},{"key":"c","text":"b = 0 হলে মূলদ্বয় সমান ও বিপরীত চিহ্নের।"},{"key":"d","text":"a = c হলে মূলদ্বয় সমান।"}]$j$::jsonb, 'engine:HM2.4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$দ্বিঘাত সমীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.4.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: পরস্পর অন্যোন্যক।

অন্যগুলো কেন নয়:
- **ক:** True: a ± ib।
- **খ:** True: x(ax + b) = 0।
- **গ:** True: α + β = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিঘাত সমীকরণ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"D < 0 হলে মূলদ্বয় বাস্তব।"},{"key":"b","text":"একটি মূল 2 + i হলে অপরটি −2 + i।"},{"key":"c","text":"বাস্তব সহগবিশিষ্ট সমীকরণের জটিল মূল জোড়ায় (অনুবন্ধী) থাকে।"},{"key":"d","text":"a = c হলে মূলদ্বয় সমান।"}]$j$::jsonb, 'engine:HM2.4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$দ্বিঘাত সমীকরণ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.4.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: a ± ib।

অন্যগুলো কেন নয়:
- **ক:** False: জটিল।
- **খ:** False: 2 − i।
- **ঘ:** False: পরস্পর অন্যোন্যক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিঘাত সমীকরণ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"একটি মূল 2 + i হলে অপরটি −2 + i।"},{"key":"b","text":"বাস্তব সহগবিশিষ্ট সমীকরণের জটিল মূল জোড়ায় (অনুবন্ধী) থাকে।"},{"key":"c","text":"D < 0 হলে মূলদ্বয় বাস্তব।"},{"key":"d","text":"α + β = b/a।"}]$j$::jsonb, 'engine:HM2.4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$দ্বিঘাত সমীকরণ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.4.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: a ± ib।

অন্যগুলো কেন নয়:
- **ক:** False: 2 − i।
- **গ:** False: জটিল।
- **ঘ:** False: −b/a।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিঘাত সমীকরণ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"c = 0 হলে একটি মূল শূন্য।"},{"key":"b","text":"a = c হলে মূলদ্বয় সমান।"},{"key":"c","text":"একটি মূল 2 + i হলে অপরটি −2 + i।"},{"key":"d","text":"D < 0 হলে মূলদ্বয় বাস্তব।"}]$j$::jsonb, 'engine:HM2.4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$দ্বিঘাত সমীকরণ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.4.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: x(ax + b) = 0।

অন্যগুলো কেন নয়:
- **খ:** False: পরস্পর অন্যোন্যক।
- **গ:** False: 2 − i।
- **ঘ:** False: জটিল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিঘাত সমীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বাস্তব সহগবিশিষ্ট সমীকরণের জটিল মূল জোড়ায় (অনুবন্ধী) থাকে।"},{"key":"b","text":"মূলদ সহগবিশিষ্ট সমীকরণের অমূলদ মূল জোড়ায় থাকে।"},{"key":"c","text":"b = 0 হলে মূলদ্বয় সমান ও বিপরীত চিহ্নের।"},{"key":"d","text":"a = c হলে মূলদ্বয় সমান।"}]$j$::jsonb, 'engine:HM2.4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$দ্বিঘাত সমীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.4.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: পরস্পর অন্যোন্যক।

অন্যগুলো কেন নয়:
- **ক:** True: a ± ib।
- **খ:** True: p ± √q।
- **গ:** True: α + β = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিঘাত সমীকরণ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"α + β = b/a।"},{"key":"b","text":"D < 0 হলে মূলদ্বয় বাস্তব।"},{"key":"c","text":"a = c হলে মূলদ্বয় সমান।"},{"key":"d","text":"b = 0 হলে মূলদ্বয় সমান ও বিপরীত চিহ্নের।"}]$j$::jsonb, 'engine:HM2.4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$দ্বিঘাত সমীকরণ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.4.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: α + β = 0।

অন্যগুলো কেন নয়:
- **ক:** False: −b/a।
- **খ:** False: জটিল।
- **গ:** False: পরস্পর অন্যোন্যক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিঘাত সমীকরণ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"α + β = b/a।"},{"key":"b","text":"D < 0 হলে মূলদ্বয় বাস্তব।"},{"key":"c","text":"a = c হলে মূলদ্বয় সমান।"},{"key":"d","text":"বাস্তব সহগবিশিষ্ট সমীকরণের জটিল মূল জোড়ায় (অনুবন্ধী) থাকে।"}]$j$::jsonb, 'engine:HM2.4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$দ্বিঘাত সমীকরণ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.4.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: a ± ib।

অন্যগুলো কেন নয়:
- **ক:** False: −b/a।
- **খ:** False: জটিল।
- **গ:** False: পরস্পর অন্যোন্যক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিঘাত সমীকরণ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বাস্তব সহগবিশিষ্ট সমীকরণের জটিল মূল জোড়ায় (অনুবন্ধী) থাকে।"},{"key":"b","text":"একটি মূল 2 + i হলে অপরটি −2 + i।"},{"key":"c","text":"α + β = b/a।"},{"key":"d","text":"a = c হলে মূলদ্বয় সমান।"}]$j$::jsonb, 'engine:HM2.4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 4, 3) and not exists (select 1 from questions x where x.body = $j$দ্বিঘাত সমীকরণ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.4.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: a ± ib।

অন্যগুলো কেন নয়:
- **খ:** False: 2 − i।
- **গ:** False: −b/a।
- **ঘ:** False: পরস্পর অন্যোন্যক।$j$ from q;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath2', 4, 3); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$$2x^2 - 5x + 1 = 0$ সমীকরণের মূলদ্বয় α ও β।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$$2x^2 - 5x + 1 = 0$ সমীকরণের মূলদ্বয় α ও β।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath2', 4, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$α + β ও αβ এর মান লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$α + β = 5/2, αβ = 1/2।$s$::text), null);
  tid := pg_temp.tid('hmath2', 4, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$α² + β² এর মান নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$(5/2)² − 2(1/2) = 25/4 − 1 = 21/4।$s$::text), null);
  tid := pg_temp.tid('hmath2', 4, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$α³ + β³ এর মান নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$(α + β)³ − 3αβ(α + β) = 125/8 − 15/4 = 95/8।$s$::text), null);
  tid := pg_temp.tid('hmath2', 4, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$যে সমীকরণের মূলদ্বয় 1/α² ও 1/β², তা গঠন করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$যোগফল = (α² + β²)/(αβ)² = (21/4)/(1/4) = 21; গুণফল = 1/(αβ)² = 4। সমীকরণ: x² − 21x + 4 = 0।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath2', 4, 2); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$$x^2 - 2(k + 1)x + k^2 + 3 = 0$ একটি দ্বিঘাত সমীকরণ।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$$x^2 - 2(k + 1)x + k^2 + 3 = 0$ একটি দ্বিঘাত সমীকরণ।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath2', 4, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$সমীকরণটির নিশ্চায়ক নির্ণয় করো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$D = 4(k + 1)² − 4(k² + 3) = 8k − 8।$s$::text), null);
  tid := pg_temp.tid('hmath2', 4, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$k এর কোন মানের জন্য মূলদ্বয় সমান হবে?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$D = 0 → k = 1।$s$::text), null);
  tid := pg_temp.tid('hmath2', 4, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$k = 1 হলে সমান মূলটি নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$x² − 4x + 4 = 0 → x = 2।$s$::text), null);
  tid := pg_temp.tid('hmath2', 4, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$k এর কোন মানগুলোর জন্য মূলদ্বয় বাস্তব ও ধনাত্মক হবে বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$বাস্তব: k ≥ 1। যোগফল 2(k + 1) > 0 ও গুণফল k² + 3 > 0 সর্বদা। তাই k ≥ 1 হলেই মূলদ্বয় বাস্তব ও ধনাত্মক।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath2', 4, 5); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$$x^3 - 6x^2 + 11x - 6 = 0$ একটি ত্রিঘাত সমীকরণ।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$$x^3 - 6x^2 + 11x - 6 = 0$ একটি ত্রিঘাত সমীকরণ।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath2', 4, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$ভাগশেষ উপপাদ্যটি লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$f(x) কে (x − a) দিয়ে ভাগ করলে ভাগশেষ f(a)।$s$::text), null);
  tid := pg_temp.tid('hmath2', 4, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$দেখাও যে x = 1 সমীকরণের একটি মূল।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$1 − 6 + 11 − 6 = 0 ✓।$s$::text), null);
  tid := pg_temp.tid('hmath2', 4, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$সমীকরণটির সব মূল নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$(x − 1)(x² − 5x + 6) = 0 → x = 1, 2, 3।$s$::text), null);
  tid := pg_temp.tid('hmath2', 4, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$মূলগুলো α, β, γ হলে α² + β² + γ² ও 1/α + 1/β + 1/γ এর মান সহগের সম্পর্ক দিয়ে নির্ণয় করে গ এর উত্তরের সাথে যাচাই করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$α + β + γ = 6, Σαβ = 11, αβγ = 6। α² + β² + γ² = 36 − 22 = 14 (1 + 4 + 9 ✓); Σ1/α = 11/6 (1 + 1/2 + 1/3 ✓)।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath2', 4, 4); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি দ্বিঘাত সমীকরণের একটি মূল $2 + \sqrt{3}$ এবং সমীকরণের সহগগুলো মূলদ।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি দ্বিঘাত সমীকরণের একটি মূল $2 + \sqrt{3}$ এবং সমীকরণের সহগগুলো মূলদ।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath2', 4, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$মূলদ সহগের দ্বিঘাত সমীকরণের অমূলদ মূল সম্পর্কে নিয়মটি লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$একটি মূল p + √q হলে অপরটি p − √q।$s$::text), null);
  tid := pg_temp.tid('hmath2', 4, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$অপর মূলটি নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$2 − √3।$s$::text), null);
  tid := pg_temp.tid('hmath2', 4, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$সমীকরণটি গঠন করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$যোগফল 4, গুণফল 4 − 3 = 1 → x² − 4x + 1 = 0।$s$::text), null);
  tid := pg_temp.tid('hmath2', 4, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$যে সমীকরণের মূলগুলো প্রদত্ত সমীকরণের মূলগুলোর বর্গ, তা গঠন করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$α² + β² = 16 − 2 = 14, α²β² = 1 → x² − 14x + 1 = 0।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath2', 4, 1); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$$f(x) = 2x^3 + ax^2 - 7x + b$ বহুপদীকে (x − 1) দ্বারা ভাগ করলে ভাগশেষ 0 এবং (x + 2) দ্বারা ভাগ করলে ভাগশেষ 0।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$$f(x) = 2x^3 + ax^2 - 7x + b$ বহুপদীকে (x − 1) দ্বারা ভাগ করলে ভাগশেষ 0 এবং (x + 2) দ্বারা ভাগ করলে ভাগশেষ 0।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath2', 4, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$উৎপাদক উপপাদ্যটি লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$f(a) = 0 হলে (x − a), f(x) এর একটি উৎপাদক।$s$::text), null);
  tid := pg_temp.tid('hmath2', 4, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$a ও b এর মধ্যে সম্পর্ক নির্ণয় করো (x − 1 থেকে)।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$f(1) = 2 + a − 7 + b = 0 → a + b = 5।$s$::text), null);
  tid := pg_temp.tid('hmath2', 4, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$a ও b এর মান নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$f(−2) = −16 + 4a + 14 + b = 0 → 4a + b = 2। a + b = 5 থেকে 3a = −3 → a = −1, b = 6।$s$::text), null);
  tid := pg_temp.tid('hmath2', 4, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$f(x) কে সম্পূর্ণ উৎপাদকে বিশ্লেষণ করো এবং f(x) = 0 এর মূলগুলোর যোগফল সহগ দিয়ে যাচাই করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch4') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$f(x) = 2x³ − x² − 7x + 6 = (x − 1)(x + 2)(2x − 3)। মূল 1, −2, 3/2; যোগফল = 1/2 = −(−1)/2 ✓।$s$::text), null);
end $do$;
-- HM1 ch8-ch9 snapshots re-made with polynomial terms inside math

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.8.3.t001', pg_temp.tid('hmath1', 8, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.8.3.t001","topic":3,"level":2,"vars":{"a":{"set":[2,3]},"b":{"set":[1,-1,2]},"p":{"set":[1,2,3]},"x":{"set":[1,2,-1]}},"variants":[{"stems":["$f(x) = {a}x {signed(b)}$ এবং $g(x) = x^2 {signed(p)}$ হলে (f∘g)({x}) এর মান কত?"],"answer":"a*(x*x+p)+b","format":"int","positive":false,"distractors":[{"expr":"(a*x+b)^2+p","why":"এটা (g∘f)(x)।"},{"expr":"a*x+b+x*x+p","why":"যোগ নয়, সংযোজন।"},{"expr":"a*(x*x+p)","why":"b যোগ করো।"}],"solution":["g({x}) = {=x*x+p}।","f({=x*x+p}) = {a} × {=x*x+p} + ({b}) = {=a*(x*x+p)+b}।"]}],"concept":["(f∘g)(x) = f(g(x)); সাধারণত f∘g ≠ g∘f।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 3x - 1$ এবং $g(x) = x^2 + 1$ হলে (f∘g)(−1) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"17"},{"key":"b","text":"5"},{"key":"c","text":"−2"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 3) and not exists (select 1 from questions x where x.body = $j$$f(x) = 3x - 1$ এবং $g(x) = x^2 + 1$ হলে (f∘g)(−1) এর মান কত?$j$ and x.source_note = 'engine:HM1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$g(−1) = 2।
f(2) = 3 × 2 + (−1) = 5।

অন্যগুলো কেন নয়:
- **ক:** এটা (g∘f)(x)।
- **গ:** যোগ নয়, সংযোজন।
- **ঘ:** b যোগ করো।

> (f∘g)(x) = f(g(x)); সাধারণত f∘g ≠ g∘f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 3x + 2$ এবং $g(x) = x^2 + 3$ হলে (f∘g)(2) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"15"},{"key":"b","text":"21"},{"key":"c","text":"23"},{"key":"d","text":"67"}]$j$::jsonb, 'engine:HM1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 3) and not exists (select 1 from questions x where x.body = $j$$f(x) = 3x + 2$ এবং $g(x) = x^2 + 3$ হলে (f∘g)(2) এর মান কত?$j$ and x.source_note = 'engine:HM1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$g(2) = 7।
f(7) = 3 × 7 + (2) = 23।

অন্যগুলো কেন নয়:
- **ক:** যোগ নয়, সংযোজন।
- **খ:** b যোগ করো।
- **ঘ:** এটা (g∘f)(x)।

> (f∘g)(x) = f(g(x)); সাধারণত f∘g ≠ g∘f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 3x - 1$ এবং $g(x) = x^2 + 3$ হলে (f∘g)(1) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"12"},{"key":"c","text":"7"},{"key":"d","text":"11"}]$j$::jsonb, 'engine:HM1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 3) and not exists (select 1 from questions x where x.body = $j$$f(x) = 3x - 1$ এবং $g(x) = x^2 + 3$ হলে (f∘g)(1) এর মান কত?$j$ and x.source_note = 'engine:HM1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$g(1) = 4।
f(4) = 3 × 4 + (−1) = 11।

অন্যগুলো কেন নয়:
- **ক:** যোগ নয়, সংযোজন।
- **খ:** b যোগ করো।
- **গ:** এটা (g∘f)(x)।

> (f∘g)(x) = f(g(x)); সাধারণত f∘g ≠ g∘f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 2x + 2$ এবং $g(x) = x^2 + 3$ হলে (f∘g)(−1) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"3"},{"key":"c","text":"8"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 3) and not exists (select 1 from questions x where x.body = $j$$f(x) = 2x + 2$ এবং $g(x) = x^2 + 3$ হলে (f∘g)(−1) এর মান কত?$j$ and x.source_note = 'engine:HM1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$g(−1) = 4।
f(4) = 2 × 4 + (2) = 10।

অন্যগুলো কেন নয়:
- **খ:** এটা (g∘f)(x)।
- **গ:** b যোগ করো।
- **ঘ:** যোগ নয়, সংযোজন।

> (f∘g)(x) = f(g(x)); সাধারণত f∘g ≠ g∘f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 3x + 1$ এবং $g(x) = x^2 + 2$ হলে (f∘g)(−1) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"6"},{"key":"c","text":"9"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:HM1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 3) and not exists (select 1 from questions x where x.body = $j$$f(x) = 3x + 1$ এবং $g(x) = x^2 + 2$ হলে (f∘g)(−1) এর মান কত?$j$ and x.source_note = 'engine:HM1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$g(−1) = 3।
f(3) = 3 × 3 + (1) = 10।

অন্যগুলো কেন নয়:
- **ক:** যোগ নয়, সংযোজন।
- **খ:** এটা (g∘f)(x)।
- **গ:** b যোগ করো।

> (f∘g)(x) = f(g(x)); সাধারণত f∘g ≠ g∘f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 3x + 2$ এবং $g(x) = x^2 + 3$ হলে (f∘g)(2) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"15"},{"key":"b","text":"67"},{"key":"c","text":"21"},{"key":"d","text":"23"}]$j$::jsonb, 'engine:HM1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 3) and not exists (select 1 from questions x where x.body = $j$$f(x) = 3x + 2$ এবং $g(x) = x^2 + 3$ হলে (f∘g)(2) এর মান কত?$j$ and x.source_note = 'engine:HM1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$g(2) = 7।
f(7) = 3 × 7 + (2) = 23।

অন্যগুলো কেন নয়:
- **ক:** যোগ নয়, সংযোজন।
- **খ:** এটা (g∘f)(x)।
- **গ:** b যোগ করো।

> (f∘g)(x) = f(g(x)); সাধারণত f∘g ≠ g∘f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 2x + 1$ এবং $g(x) = x^2 + 3$ হলে (f∘g)(2) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"15"},{"key":"b","text":"12"},{"key":"c","text":"14"},{"key":"d","text":"28"}]$j$::jsonb, 'engine:HM1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 3) and not exists (select 1 from questions x where x.body = $j$$f(x) = 2x + 1$ এবং $g(x) = x^2 + 3$ হলে (f∘g)(2) এর মান কত?$j$ and x.source_note = 'engine:HM1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$g(2) = 7।
f(7) = 2 × 7 + (1) = 15।

অন্যগুলো কেন নয়:
- **খ:** যোগ নয়, সংযোজন।
- **গ:** b যোগ করো।
- **ঘ:** এটা (g∘f)(x)।

> (f∘g)(x) = f(g(x)); সাধারণত f∘g ≠ g∘f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 2x + 1$ এবং $g(x) = x^2 + 2$ হলে (f∘g)(−1) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"7"},{"key":"c","text":"6"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 3) and not exists (select 1 from questions x where x.body = $j$$f(x) = 2x + 1$ এবং $g(x) = x^2 + 2$ হলে (f∘g)(−1) এর মান কত?$j$ and x.source_note = 'engine:HM1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$g(−1) = 3।
f(3) = 2 × 3 + (1) = 7।

অন্যগুলো কেন নয়:
- **ক:** যোগ নয়, সংযোজন।
- **গ:** b যোগ করো।
- **ঘ:** এটা (g∘f)(x)।

> (f∘g)(x) = f(g(x)); সাধারণত f∘g ≠ g∘f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 2x - 1$ এবং $g(x) = x^2 + 1$ হলে (f∘g)(−1) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"10"},{"key":"c","text":"−1"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 3) and not exists (select 1 from questions x where x.body = $j$$f(x) = 2x - 1$ এবং $g(x) = x^2 + 1$ হলে (f∘g)(−1) এর মান কত?$j$ and x.source_note = 'engine:HM1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$g(−1) = 2।
f(2) = 2 × 2 + (−1) = 3।

অন্যগুলো কেন নয়:
- **ক:** b যোগ করো।
- **খ:** এটা (g∘f)(x)।
- **গ:** যোগ নয়, সংযোজন।

> (f∘g)(x) = f(g(x)); সাধারণত f∘g ≠ g∘f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 2x + 1$ এবং $g(x) = x^2 + 1$ হলে (f∘g)(2) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"26"},{"key":"c","text":"11"},{"key":"d","text":"22"}]$j$::jsonb, 'engine:HM1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 3) and not exists (select 1 from questions x where x.body = $j$$f(x) = 2x + 1$ এবং $g(x) = x^2 + 1$ হলে (f∘g)(2) এর মান কত?$j$ and x.source_note = 'engine:HM1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$g(2) = 5।
f(5) = 2 × 5 + (1) = 11।

অন্যগুলো কেন নয়:
- **ক:** যোগ নয়, সংযোজন।
- **খ:** এটা (g∘f)(x)।
- **ঘ:** A common slip value — recheck each step.

> (f∘g)(x) = f(g(x)); সাধারণত f∘g ≠ g∘f।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.8.2.t001', pg_temp.tid('hmath1', 8, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.8.2.t001","topic":2,"level":2,"vars":{"a":{"set":[2,3,5]},"b":{"set":[1,3,4,-2]}},"variants":[{"stems":["$f(x) = {a}x {signed(b)}$ এর বিপরীত ফাংশন $f^{-1}(x)$ এ x = 7 বসালে মান কত?"],"answer":"(7-b)/a","format":"frac","positive":false,"distractors":[{"expr":"(7+b)/a","why":"y = ax + b → x = (y − b)/a।"},{"expr":"a*7+b","why":"এটা f(7)।"},{"expr":"7/a-b","why":"b আগে বিয়োগ, তারপর ভাগ।"}],"solution":["$f^{-1}(x) = \\frac{x - b}{a}$।","f⁻¹(7) = (7 − ({b}))/{a} = {=(7-b)/a|frac}।"]}],"concept":["f(f⁻¹(x)) = x।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 2x + 3$ এর বিপরীত ফাংশন $f^{-1}(x)$ এ x = 7 বসালে মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"5"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"17"}]$j$::jsonb, 'engine:HM1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$$f(x) = 2x + 3$ এর বিপরীত ফাংশন $f^{-1}(x)$ এ x = 7 বসালে মান কত?$j$ and x.source_note = 'engine:HM1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$$f^{-1}(x) = \frac{x - b}{a}$।
f⁻¹(7) = (7 − (3))/2 = 2।

অন্যগুলো কেন নয়:
- **খ:** y = ax + b → x = (y − b)/a।
- **গ:** b আগে বিয়োগ, তারপর ভাগ।
- **ঘ:** এটা f(7)।

> f(f⁻¹(x)) = x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 2x + 4$ এর বিপরীত ফাংশন $f^{-1}(x)$ এ x = 7 বসালে মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{11}{2}$"},{"key":"b","text":"18"},{"key":"c","text":"$-\\frac{1}{2}$"},{"key":"d","text":"$\\frac{3}{2}$"}]$j$::jsonb, 'engine:HM1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$$f(x) = 2x + 4$ এর বিপরীত ফাংশন $f^{-1}(x)$ এ x = 7 বসালে মান কত?$j$ and x.source_note = 'engine:HM1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$$f^{-1}(x) = \frac{x - b}{a}$।
f⁻¹(7) = (7 − (4))/2 = $\frac{3}{2}$।

অন্যগুলো কেন নয়:
- **ক:** y = ax + b → x = (y − b)/a।
- **খ:** এটা f(7)।
- **গ:** b আগে বিয়োগ, তারপর ভাগ।

> f(f⁻¹(x)) = x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 2x - 2$ এর বিপরীত ফাংশন $f^{-1}(x)$ এ x = 7 বসালে মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{11}{2}$"},{"key":"b","text":"12"},{"key":"c","text":"$\\frac{9}{2}$"},{"key":"d","text":"$\\frac{5}{2}$"}]$j$::jsonb, 'engine:HM1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$$f(x) = 2x - 2$ এর বিপরীত ফাংশন $f^{-1}(x)$ এ x = 7 বসালে মান কত?$j$ and x.source_note = 'engine:HM1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$f^{-1}(x) = \frac{x - b}{a}$।
f⁻¹(7) = (7 − (−2))/2 = $\frac{9}{2}$।

অন্যগুলো কেন নয়:
- **ক:** b আগে বিয়োগ, তারপর ভাগ।
- **খ:** এটা f(7)।
- **ঘ:** y = ax + b → x = (y − b)/a।

> f(f⁻¹(x)) = x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 2x + 4$ এর বিপরীত ফাংশন $f^{-1}(x)$ এ x = 7 বসালে মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"18"},{"key":"b","text":"$\\frac{3}{2}$"},{"key":"c","text":"$-\\frac{1}{2}$"},{"key":"d","text":"$\\frac{11}{2}$"}]$j$::jsonb, 'engine:HM1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$$f(x) = 2x + 4$ এর বিপরীত ফাংশন $f^{-1}(x)$ এ x = 7 বসালে মান কত?$j$ and x.source_note = 'engine:HM1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$f^{-1}(x) = \frac{x - b}{a}$।
f⁻¹(7) = (7 − (4))/2 = $\frac{3}{2}$।

অন্যগুলো কেন নয়:
- **ক:** এটা f(7)।
- **গ:** b আগে বিয়োগ, তারপর ভাগ।
- **ঘ:** y = ax + b → x = (y − b)/a।

> f(f⁻¹(x)) = x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 5x + 1$ এর বিপরীত ফাংশন $f^{-1}(x)$ এ x = 7 বসালে মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{2}{5}$"},{"key":"b","text":"$\\frac{8}{5}$"},{"key":"c","text":"36"},{"key":"d","text":"$\\frac{6}{5}$"}]$j$::jsonb, 'engine:HM1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$$f(x) = 5x + 1$ এর বিপরীত ফাংশন $f^{-1}(x)$ এ x = 7 বসালে মান কত?$j$ and x.source_note = 'engine:HM1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$$f^{-1}(x) = \frac{x - b}{a}$।
f⁻¹(7) = (7 − (1))/5 = $\frac{6}{5}$।

অন্যগুলো কেন নয়:
- **ক:** b আগে বিয়োগ, তারপর ভাগ।
- **খ:** y = ax + b → x = (y − b)/a।
- **গ:** এটা f(7)।

> f(f⁻¹(x)) = x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 3x + 3$ এর বিপরীত ফাংশন $f^{-1}(x)$ এ x = 7 বসালে মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{2}{3}$"},{"key":"b","text":"24"},{"key":"c","text":"$\\frac{4}{3}$"},{"key":"d","text":"$\\frac{10}{3}$"}]$j$::jsonb, 'engine:HM1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$$f(x) = 3x + 3$ এর বিপরীত ফাংশন $f^{-1}(x)$ এ x = 7 বসালে মান কত?$j$ and x.source_note = 'engine:HM1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$f^{-1}(x) = \frac{x - b}{a}$।
f⁻¹(7) = (7 − (3))/3 = $\frac{4}{3}$।

অন্যগুলো কেন নয়:
- **ক:** b আগে বিয়োগ, তারপর ভাগ।
- **খ:** এটা f(7)।
- **ঘ:** y = ax + b → x = (y − b)/a।

> f(f⁻¹(x)) = x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 2x + 1$ এর বিপরীত ফাংশন $f^{-1}(x)$ এ x = 7 বসালে মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"3"},{"key":"c","text":"$\\frac{5}{2}$"},{"key":"d","text":"15"}]$j$::jsonb, 'engine:HM1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$$f(x) = 2x + 1$ এর বিপরীত ফাংশন $f^{-1}(x)$ এ x = 7 বসালে মান কত?$j$ and x.source_note = 'engine:HM1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$f^{-1}(x) = \frac{x - b}{a}$।
f⁻¹(7) = (7 − (1))/2 = 3।

অন্যগুলো কেন নয়:
- **ক:** y = ax + b → x = (y − b)/a।
- **গ:** b আগে বিয়োগ, তারপর ভাগ।
- **ঘ:** এটা f(7)।

> f(f⁻¹(x)) = x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 5x - 2$ এর বিপরীত ফাংশন $f^{-1}(x)$ এ x = 7 বসালে মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"$\\frac{9}{5}$"},{"key":"c","text":"33"},{"key":"d","text":"$\\frac{17}{5}$"}]$j$::jsonb, 'engine:HM1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$$f(x) = 5x - 2$ এর বিপরীত ফাংশন $f^{-1}(x)$ এ x = 7 বসালে মান কত?$j$ and x.source_note = 'engine:HM1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$f^{-1}(x) = \frac{x - b}{a}$।
f⁻¹(7) = (7 − (−2))/5 = $\frac{9}{5}$।

অন্যগুলো কেন নয়:
- **ক:** y = ax + b → x = (y − b)/a।
- **গ:** এটা f(7)।
- **ঘ:** b আগে বিয়োগ, তারপর ভাগ।

> f(f⁻¹(x)) = x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 2x - 2$ এর বিপরীত ফাংশন $f^{-1}(x)$ এ x = 7 বসালে মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12"},{"key":"b","text":"$\\frac{5}{2}$"},{"key":"c","text":"$\\frac{9}{2}$"},{"key":"d","text":"$\\frac{11}{2}$"}]$j$::jsonb, 'engine:HM1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$$f(x) = 2x - 2$ এর বিপরীত ফাংশন $f^{-1}(x)$ এ x = 7 বসালে মান কত?$j$ and x.source_note = 'engine:HM1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$f^{-1}(x) = \frac{x - b}{a}$।
f⁻¹(7) = (7 − (−2))/2 = $\frac{9}{2}$।

অন্যগুলো কেন নয়:
- **ক:** এটা f(7)।
- **খ:** y = ax + b → x = (y − b)/a।
- **ঘ:** b আগে বিয়োগ, তারপর ভাগ।

> f(f⁻¹(x)) = x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 5x + 4$ এর বিপরীত ফাংশন $f^{-1}(x)$ এ x = 7 বসালে মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{11}{5}$"},{"key":"b","text":"39"},{"key":"c","text":"$\\frac{3}{5}$"},{"key":"d","text":"$-\\frac{13}{5}$"}]$j$::jsonb, 'engine:HM1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$$f(x) = 5x + 4$ এর বিপরীত ফাংশন $f^{-1}(x)$ এ x = 7 বসালে মান কত?$j$ and x.source_note = 'engine:HM1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$f^{-1}(x) = \frac{x - b}{a}$।
f⁻¹(7) = (7 − (4))/5 = $\frac{3}{5}$।

অন্যগুলো কেন নয়:
- **ক:** y = ax + b → x = (y − b)/a।
- **খ:** এটা f(7)।
- **ঘ:** b আগে বিয়োগ, তারপর ভাগ।

> f(f⁻¹(x)) = x।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.8.1.t001', pg_temp.tid('hmath1', 8, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.8.1.t001","topic":1,"level":2,"vars":{"z":{"set":[1]}},"contexts":[{"f":"\\sqrt{x - 2}","d":"[2, \\infty)","w1":"(2, \\infty)","w2":"(-\\infty, 2]","w3":"\\mathbb{R}"},{"f":"\\frac{1}{x - 3}","d":"\\mathbb{R} - \\{3\\}","w1":"(3, \\infty)","w2":"\\mathbb{R}","w3":"\\mathbb{R} - \\{0\\}"},{"f":"\\sqrt{9 - x^2}","d":"[-3, 3]","w1":"(-3, 3)","w2":"[0, 3]","w3":"\\mathbb{R}"},{"f":"\\ln(x + 1)","d":"(-1, \\infty)","w1":"[-1, \\infty)","w2":"(0, \\infty)","w3":"\\mathbb{R}"},{"f":"\\frac{1}{\\sqrt{4 - x}}","d":"(-\\infty, 4)","w1":"(-\\infty, 4]","w2":"(4, \\infty)","w3":"\\mathbb{R} - \\{4\\}"},{"f":"\\frac{x}{x^2 - 4}","d":"\\mathbb{R} - \\{-2, 2\\}","w1":"\\mathbb{R} - \\{2\\}","w2":"(-2, 2)","w3":"\\mathbb{R}"}],"variants":[{"stems":["$f(x) = {f}$ ফাংশনের ডোমেন কোনটি?"],"answer_text":"${d}$","distractors":[{"text":"${w1}$","why":"প্রান্তবিন্দু অন্তর্ভুক্ত কি না দেখো।"},{"text":"${w2}$","why":"শর্ত থেকে অসমতা আবার সমাধান করো।"},{"text":"${w3}$","why":"বর্গমূলের ভেতরে ঋণাত্মক, হরে শূন্য বা log এ অধনাত্মক চলবে না।"}],"solution":["বর্গমূলের ভেতর ≥ 0, হর ≠ 0, লগারিদমের ভেতর > 0 শর্ত প্রয়োগ করো।","ডোমেন = ${d}$।"]}],"concept":["ডোমেন: যে x মানগুলোর জন্য f(x) বাস্তব ও সংজ্ঞায়িত।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = \frac{x}{x^2 - 4}$ ফাংশনের ডোমেন কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\mathbb{R}$"},{"key":"b","text":"$\\mathbb{R} - \\{-2, 2\\}$"},{"key":"c","text":"$(-2, 2)$"},{"key":"d","text":"$\\mathbb{R} - \\{2\\}$"}]$j$::jsonb, 'engine:HM1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 1) and not exists (select 1 from questions x where x.body = $j$$f(x) = \frac{x}{x^2 - 4}$ ফাংশনের ডোমেন কোনটি?$j$ and x.source_note = 'engine:HM1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$বর্গমূলের ভেতর ≥ 0, হর ≠ 0, লগারিদমের ভেতর > 0 শর্ত প্রয়োগ করো।
ডোমেন = $\mathbb{R} - \{-2, 2\}$।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূলের ভেতরে ঋণাত্মক, হরে শূন্য বা log এ অধনাত্মক চলবে না।
- **গ:** শর্ত থেকে অসমতা আবার সমাধান করো।
- **ঘ:** প্রান্তবিন্দু অন্তর্ভুক্ত কি না দেখো।

> ডোমেন: যে x মানগুলোর জন্য f(x) বাস্তব ও সংজ্ঞায়িত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = \ln(x + 1)$ ফাংশনের ডোমেন কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$[-1, \\infty)$"},{"key":"b","text":"$(0, \\infty)$"},{"key":"c","text":"$(-1, \\infty)$"},{"key":"d","text":"$\\mathbb{R}$"}]$j$::jsonb, 'engine:HM1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 1) and not exists (select 1 from questions x where x.body = $j$$f(x) = \ln(x + 1)$ ফাংশনের ডোমেন কোনটি?$j$ and x.source_note = 'engine:HM1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$বর্গমূলের ভেতর ≥ 0, হর ≠ 0, লগারিদমের ভেতর > 0 শর্ত প্রয়োগ করো।
ডোমেন = $(-1, \infty)$।

অন্যগুলো কেন নয়:
- **ক:** প্রান্তবিন্দু অন্তর্ভুক্ত কি না দেখো।
- **খ:** শর্ত থেকে অসমতা আবার সমাধান করো।
- **ঘ:** বর্গমূলের ভেতরে ঋণাত্মক, হরে শূন্য বা log এ অধনাত্মক চলবে না।

> ডোমেন: যে x মানগুলোর জন্য f(x) বাস্তব ও সংজ্ঞায়িত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = \frac{1}{\sqrt{4 - x}}$ ফাংশনের ডোমেন কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\mathbb{R} - \\{4\\}$"},{"key":"b","text":"$(-\\infty, 4]$"},{"key":"c","text":"$(-\\infty, 4)$"},{"key":"d","text":"$(4, \\infty)$"}]$j$::jsonb, 'engine:HM1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 1) and not exists (select 1 from questions x where x.body = $j$$f(x) = \frac{1}{\sqrt{4 - x}}$ ফাংশনের ডোমেন কোনটি?$j$ and x.source_note = 'engine:HM1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$বর্গমূলের ভেতর ≥ 0, হর ≠ 0, লগারিদমের ভেতর > 0 শর্ত প্রয়োগ করো।
ডোমেন = $(-\infty, 4)$।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূলের ভেতরে ঋণাত্মক, হরে শূন্য বা log এ অধনাত্মক চলবে না।
- **খ:** প্রান্তবিন্দু অন্তর্ভুক্ত কি না দেখো।
- **ঘ:** শর্ত থেকে অসমতা আবার সমাধান করো।

> ডোমেন: যে x মানগুলোর জন্য f(x) বাস্তব ও সংজ্ঞায়িত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = \frac{1}{\sqrt{4 - x}}$ ফাংশনের ডোমেন কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\mathbb{R} - \\{4\\}$"},{"key":"b","text":"$(-\\infty, 4]$"},{"key":"c","text":"$(4, \\infty)$"},{"key":"d","text":"$(-\\infty, 4)$"}]$j$::jsonb, 'engine:HM1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 1) and not exists (select 1 from questions x where x.body = $j$$f(x) = \frac{1}{\sqrt{4 - x}}$ ফাংশনের ডোমেন কোনটি?$j$ and x.source_note = 'engine:HM1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$বর্গমূলের ভেতর ≥ 0, হর ≠ 0, লগারিদমের ভেতর > 0 শর্ত প্রয়োগ করো।
ডোমেন = $(-\infty, 4)$।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূলের ভেতরে ঋণাত্মক, হরে শূন্য বা log এ অধনাত্মক চলবে না।
- **খ:** প্রান্তবিন্দু অন্তর্ভুক্ত কি না দেখো।
- **গ:** শর্ত থেকে অসমতা আবার সমাধান করো।

> ডোমেন: যে x মানগুলোর জন্য f(x) বাস্তব ও সংজ্ঞায়িত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = \sqrt{9 - x^2}$ ফাংশনের ডোমেন কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$[-3, 3]$"},{"key":"b","text":"$(-3, 3)$"},{"key":"c","text":"$\\mathbb{R}$"},{"key":"d","text":"$[0, 3]$"}]$j$::jsonb, 'engine:HM1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 1) and not exists (select 1 from questions x where x.body = $j$$f(x) = \sqrt{9 - x^2}$ ফাংশনের ডোমেন কোনটি?$j$ and x.source_note = 'engine:HM1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$বর্গমূলের ভেতর ≥ 0, হর ≠ 0, লগারিদমের ভেতর > 0 শর্ত প্রয়োগ করো।
ডোমেন = $[-3, 3]$।

অন্যগুলো কেন নয়:
- **খ:** প্রান্তবিন্দু অন্তর্ভুক্ত কি না দেখো।
- **গ:** বর্গমূলের ভেতরে ঋণাত্মক, হরে শূন্য বা log এ অধনাত্মক চলবে না।
- **ঘ:** শর্ত থেকে অসমতা আবার সমাধান করো।

> ডোমেন: যে x মানগুলোর জন্য f(x) বাস্তব ও সংজ্ঞায়িত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = \sqrt{9 - x^2}$ ফাংশনের ডোমেন কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$(-3, 3)$"},{"key":"b","text":"$[0, 3]$"},{"key":"c","text":"$[-3, 3]$"},{"key":"d","text":"$\\mathbb{R}$"}]$j$::jsonb, 'engine:HM1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 1) and not exists (select 1 from questions x where x.body = $j$$f(x) = \sqrt{9 - x^2}$ ফাংশনের ডোমেন কোনটি?$j$ and x.source_note = 'engine:HM1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$বর্গমূলের ভেতর ≥ 0, হর ≠ 0, লগারিদমের ভেতর > 0 শর্ত প্রয়োগ করো।
ডোমেন = $[-3, 3]$।

অন্যগুলো কেন নয়:
- **ক:** প্রান্তবিন্দু অন্তর্ভুক্ত কি না দেখো।
- **খ:** শর্ত থেকে অসমতা আবার সমাধান করো।
- **ঘ:** বর্গমূলের ভেতরে ঋণাত্মক, হরে শূন্য বা log এ অধনাত্মক চলবে না।

> ডোমেন: যে x মানগুলোর জন্য f(x) বাস্তব ও সংজ্ঞায়িত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = \sqrt{9 - x^2}$ ফাংশনের ডোমেন কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\mathbb{R}$"},{"key":"b","text":"$[0, 3]$"},{"key":"c","text":"$[-3, 3]$"},{"key":"d","text":"$(-3, 3)$"}]$j$::jsonb, 'engine:HM1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 1) and not exists (select 1 from questions x where x.body = $j$$f(x) = \sqrt{9 - x^2}$ ফাংশনের ডোমেন কোনটি?$j$ and x.source_note = 'engine:HM1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$বর্গমূলের ভেতর ≥ 0, হর ≠ 0, লগারিদমের ভেতর > 0 শর্ত প্রয়োগ করো।
ডোমেন = $[-3, 3]$।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূলের ভেতরে ঋণাত্মক, হরে শূন্য বা log এ অধনাত্মক চলবে না।
- **খ:** শর্ত থেকে অসমতা আবার সমাধান করো।
- **ঘ:** প্রান্তবিন্দু অন্তর্ভুক্ত কি না দেখো।

> ডোমেন: যে x মানগুলোর জন্য f(x) বাস্তব ও সংজ্ঞায়িত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = \frac{1}{x - 3}$ ফাংশনের ডোমেন কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\mathbb{R}$"},{"key":"b","text":"$(3, \\infty)$"},{"key":"c","text":"$\\mathbb{R} - \\{3\\}$"},{"key":"d","text":"$\\mathbb{R} - \\{0\\}$"}]$j$::jsonb, 'engine:HM1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 1) and not exists (select 1 from questions x where x.body = $j$$f(x) = \frac{1}{x - 3}$ ফাংশনের ডোমেন কোনটি?$j$ and x.source_note = 'engine:HM1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$বর্গমূলের ভেতর ≥ 0, হর ≠ 0, লগারিদমের ভেতর > 0 শর্ত প্রয়োগ করো।
ডোমেন = $\mathbb{R} - \{3\}$।

অন্যগুলো কেন নয়:
- **ক:** শর্ত থেকে অসমতা আবার সমাধান করো।
- **খ:** প্রান্তবিন্দু অন্তর্ভুক্ত কি না দেখো।
- **ঘ:** বর্গমূলের ভেতরে ঋণাত্মক, হরে শূন্য বা log এ অধনাত্মক চলবে না।

> ডোমেন: যে x মানগুলোর জন্য f(x) বাস্তব ও সংজ্ঞায়িত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = \frac{1}{x - 3}$ ফাংশনের ডোমেন কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$(3, \\infty)$"},{"key":"b","text":"$\\mathbb{R}$"},{"key":"c","text":"$\\mathbb{R} - \\{0\\}$"},{"key":"d","text":"$\\mathbb{R} - \\{3\\}$"}]$j$::jsonb, 'engine:HM1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 1) and not exists (select 1 from questions x where x.body = $j$$f(x) = \frac{1}{x - 3}$ ফাংশনের ডোমেন কোনটি?$j$ and x.source_note = 'engine:HM1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$বর্গমূলের ভেতর ≥ 0, হর ≠ 0, লগারিদমের ভেতর > 0 শর্ত প্রয়োগ করো।
ডোমেন = $\mathbb{R} - \{3\}$।

অন্যগুলো কেন নয়:
- **ক:** প্রান্তবিন্দু অন্তর্ভুক্ত কি না দেখো।
- **খ:** শর্ত থেকে অসমতা আবার সমাধান করো।
- **গ:** বর্গমূলের ভেতরে ঋণাত্মক, হরে শূন্য বা log এ অধনাত্মক চলবে না।

> ডোমেন: যে x মানগুলোর জন্য f(x) বাস্তব ও সংজ্ঞায়িত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = \frac{x}{x^2 - 4}$ ফাংশনের ডোমেন কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\mathbb{R} - \\{-2, 2\\}$"},{"key":"b","text":"$(-2, 2)$"},{"key":"c","text":"$\\mathbb{R}$"},{"key":"d","text":"$\\mathbb{R} - \\{2\\}$"}]$j$::jsonb, 'engine:HM1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 1) and not exists (select 1 from questions x where x.body = $j$$f(x) = \frac{x}{x^2 - 4}$ ফাংশনের ডোমেন কোনটি?$j$ and x.source_note = 'engine:HM1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$বর্গমূলের ভেতর ≥ 0, হর ≠ 0, লগারিদমের ভেতর > 0 শর্ত প্রয়োগ করো।
ডোমেন = $\mathbb{R} - \{-2, 2\}$।

অন্যগুলো কেন নয়:
- **খ:** শর্ত থেকে অসমতা আবার সমাধান করো।
- **গ:** বর্গমূলের ভেতরে ঋণাত্মক, হরে শূন্য বা log এ অধনাত্মক চলবে না।
- **ঘ:** প্রান্তবিন্দু অন্তর্ভুক্ত কি না দেখো।

> ডোমেন: যে x মানগুলোর জন্য f(x) বাস্তব ও সংজ্ঞায়িত।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.8.1.t002', pg_temp.tid('hmath1', 8, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.8.1.t002","topic":1,"level":2,"vars":{"z":{"set":[1]}},"contexts":[{"f":"x^2 + 1","r":"[1, \\infty)","w1":"\\mathbb{R}","w2":"(1, \\infty)","w3":"[0, \\infty)"},{"f":"|x| - 2","r":"[-2, \\infty)","w1":"[2, \\infty)","w2":"\\mathbb{R}","w3":"(-2, \\infty)"},{"f":"3\\sin x","r":"[-3, 3]","w1":"[-1, 1]","w2":"[0, 3]","w3":"\\mathbb{R}"},{"f":"e^x","r":"(0, \\infty)","w1":"[0, \\infty)","w2":"\\mathbb{R}","w3":"[1, \\infty)"},{"f":"\\sqrt{4 - x^2}","r":"[0, 2]","w1":"[-2, 2]","w2":"[0, 4]","w3":"(0, 2)"}],"variants":[{"stems":["$f(x) = {f}$ ফাংশনের রেঞ্জ কোনটি?"],"answer_text":"${r}$","distractors":[{"text":"${w1}$","why":"f(x) এর সর্বনিম্ন ও সর্বোচ্চ মান দেখো।"},{"text":"${w2}$","why":"প্রান্তমান অর্জিত হয় কি না দেখো।"},{"text":"${w3}$","why":"ফাংশনের আকৃতি আঁকো।"}],"solution":["f(x) এর সম্ভাব্য সব মান বিবেচনা করো।","রেঞ্জ = ${r}$।"]}],"concept":["রেঞ্জ: ডোমেনের সব x এর জন্য f(x) এর মানগুলোর সেট।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = x^2 + 1$ ফাংশনের রেঞ্জ কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$[1, \\infty)$"},{"key":"b","text":"$\\mathbb{R}$"},{"key":"c","text":"$[0, \\infty)$"},{"key":"d","text":"$(1, \\infty)$"}]$j$::jsonb, 'engine:HM1.8.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 1) and not exists (select 1 from questions x where x.body = $j$$f(x) = x^2 + 1$ ফাংশনের রেঞ্জ কোনটি?$j$ and x.source_note = 'engine:HM1.8.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f(x) এর সম্ভাব্য সব মান বিবেচনা করো।
রেঞ্জ = $[1, \infty)$।

অন্যগুলো কেন নয়:
- **খ:** f(x) এর সর্বনিম্ন ও সর্বোচ্চ মান দেখো।
- **গ:** ফাংশনের আকৃতি আঁকো।
- **ঘ:** প্রান্তমান অর্জিত হয় কি না দেখো।

> রেঞ্জ: ডোমেনের সব x এর জন্য f(x) এর মানগুলোর সেট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = |x| - 2$ ফাংশনের রেঞ্জ কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$[2, \\infty)$"},{"key":"b","text":"$\\mathbb{R}$"},{"key":"c","text":"$(-2, \\infty)$"},{"key":"d","text":"$[-2, \\infty)$"}]$j$::jsonb, 'engine:HM1.8.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 1) and not exists (select 1 from questions x where x.body = $j$$f(x) = |x| - 2$ ফাংশনের রেঞ্জ কোনটি?$j$ and x.source_note = 'engine:HM1.8.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$f(x) এর সম্ভাব্য সব মান বিবেচনা করো।
রেঞ্জ = $[-2, \infty)$।

অন্যগুলো কেন নয়:
- **ক:** f(x) এর সর্বনিম্ন ও সর্বোচ্চ মান দেখো।
- **খ:** প্রান্তমান অর্জিত হয় কি না দেখো।
- **গ:** ফাংশনের আকৃতি আঁকো।

> রেঞ্জ: ডোমেনের সব x এর জন্য f(x) এর মানগুলোর সেট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 3\sin x$ ফাংশনের রেঞ্জ কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$[-3, 3]$"},{"key":"b","text":"$[0, 3]$"},{"key":"c","text":"$\\mathbb{R}$"},{"key":"d","text":"$[-1, 1]$"}]$j$::jsonb, 'engine:HM1.8.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 1) and not exists (select 1 from questions x where x.body = $j$$f(x) = 3\sin x$ ফাংশনের রেঞ্জ কোনটি?$j$ and x.source_note = 'engine:HM1.8.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f(x) এর সম্ভাব্য সব মান বিবেচনা করো।
রেঞ্জ = $[-3, 3]$।

অন্যগুলো কেন নয়:
- **খ:** প্রান্তমান অর্জিত হয় কি না দেখো।
- **গ:** ফাংশনের আকৃতি আঁকো।
- **ঘ:** f(x) এর সর্বনিম্ন ও সর্বোচ্চ মান দেখো।

> রেঞ্জ: ডোমেনের সব x এর জন্য f(x) এর মানগুলোর সেট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = |x| - 2$ ফাংশনের রেঞ্জ কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$[-2, \\infty)$"},{"key":"b","text":"$(-2, \\infty)$"},{"key":"c","text":"$[2, \\infty)$"},{"key":"d","text":"$\\mathbb{R}$"}]$j$::jsonb, 'engine:HM1.8.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 1) and not exists (select 1 from questions x where x.body = $j$$f(x) = |x| - 2$ ফাংশনের রেঞ্জ কোনটি?$j$ and x.source_note = 'engine:HM1.8.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f(x) এর সম্ভাব্য সব মান বিবেচনা করো।
রেঞ্জ = $[-2, \infty)$।

অন্যগুলো কেন নয়:
- **খ:** ফাংশনের আকৃতি আঁকো।
- **গ:** f(x) এর সর্বনিম্ন ও সর্বোচ্চ মান দেখো।
- **ঘ:** প্রান্তমান অর্জিত হয় কি না দেখো।

> রেঞ্জ: ডোমেনের সব x এর জন্য f(x) এর মানগুলোর সেট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = e^x$ ফাংশনের রেঞ্জ কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$[0, \\infty)$"},{"key":"b","text":"$\\mathbb{R}$"},{"key":"c","text":"$[1, \\infty)$"},{"key":"d","text":"$(0, \\infty)$"}]$j$::jsonb, 'engine:HM1.8.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 1) and not exists (select 1 from questions x where x.body = $j$$f(x) = e^x$ ফাংশনের রেঞ্জ কোনটি?$j$ and x.source_note = 'engine:HM1.8.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$f(x) এর সম্ভাব্য সব মান বিবেচনা করো।
রেঞ্জ = $(0, \infty)$।

অন্যগুলো কেন নয়:
- **ক:** f(x) এর সর্বনিম্ন ও সর্বোচ্চ মান দেখো।
- **খ:** প্রান্তমান অর্জিত হয় কি না দেখো।
- **গ:** ফাংশনের আকৃতি আঁকো।

> রেঞ্জ: ডোমেনের সব x এর জন্য f(x) এর মানগুলোর সেট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = e^x$ ফাংশনের রেঞ্জ কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$(0, \\infty)$"},{"key":"b","text":"$[1, \\infty)$"},{"key":"c","text":"$\\mathbb{R}$"},{"key":"d","text":"$[0, \\infty)$"}]$j$::jsonb, 'engine:HM1.8.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 1) and not exists (select 1 from questions x where x.body = $j$$f(x) = e^x$ ফাংশনের রেঞ্জ কোনটি?$j$ and x.source_note = 'engine:HM1.8.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f(x) এর সম্ভাব্য সব মান বিবেচনা করো।
রেঞ্জ = $(0, \infty)$।

অন্যগুলো কেন নয়:
- **খ:** ফাংশনের আকৃতি আঁকো।
- **গ:** প্রান্তমান অর্জিত হয় কি না দেখো।
- **ঘ:** f(x) এর সর্বনিম্ন ও সর্বোচ্চ মান দেখো।

> রেঞ্জ: ডোমেনের সব x এর জন্য f(x) এর মানগুলোর সেট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = |x| - 2$ ফাংশনের রেঞ্জ কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\mathbb{R}$"},{"key":"b","text":"$(-2, \\infty)$"},{"key":"c","text":"$[-2, \\infty)$"},{"key":"d","text":"$[2, \\infty)$"}]$j$::jsonb, 'engine:HM1.8.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 1) and not exists (select 1 from questions x where x.body = $j$$f(x) = |x| - 2$ ফাংশনের রেঞ্জ কোনটি?$j$ and x.source_note = 'engine:HM1.8.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$f(x) এর সম্ভাব্য সব মান বিবেচনা করো।
রেঞ্জ = $[-2, \infty)$।

অন্যগুলো কেন নয়:
- **ক:** প্রান্তমান অর্জিত হয় কি না দেখো।
- **খ:** ফাংশনের আকৃতি আঁকো।
- **ঘ:** f(x) এর সর্বনিম্ন ও সর্বোচ্চ মান দেখো।

> রেঞ্জ: ডোমেনের সব x এর জন্য f(x) এর মানগুলোর সেট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 3\sin x$ ফাংশনের রেঞ্জ কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\mathbb{R}$"},{"key":"b","text":"$[-1, 1]$"},{"key":"c","text":"$[-3, 3]$"},{"key":"d","text":"$[0, 3]$"}]$j$::jsonb, 'engine:HM1.8.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 1) and not exists (select 1 from questions x where x.body = $j$$f(x) = 3\sin x$ ফাংশনের রেঞ্জ কোনটি?$j$ and x.source_note = 'engine:HM1.8.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$f(x) এর সম্ভাব্য সব মান বিবেচনা করো।
রেঞ্জ = $[-3, 3]$।

অন্যগুলো কেন নয়:
- **ক:** ফাংশনের আকৃতি আঁকো।
- **খ:** f(x) এর সর্বনিম্ন ও সর্বোচ্চ মান দেখো।
- **ঘ:** প্রান্তমান অর্জিত হয় কি না দেখো।

> রেঞ্জ: ডোমেনের সব x এর জন্য f(x) এর মানগুলোর সেট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = e^x$ ফাংশনের রেঞ্জ কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\mathbb{R}$"},{"key":"b","text":"$[0, \\infty)$"},{"key":"c","text":"$(0, \\infty)$"},{"key":"d","text":"$[1, \\infty)$"}]$j$::jsonb, 'engine:HM1.8.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 1) and not exists (select 1 from questions x where x.body = $j$$f(x) = e^x$ ফাংশনের রেঞ্জ কোনটি?$j$ and x.source_note = 'engine:HM1.8.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$f(x) এর সম্ভাব্য সব মান বিবেচনা করো।
রেঞ্জ = $(0, \infty)$।

অন্যগুলো কেন নয়:
- **ক:** প্রান্তমান অর্জিত হয় কি না দেখো।
- **খ:** f(x) এর সর্বনিম্ন ও সর্বোচ্চ মান দেখো।
- **ঘ:** ফাংশনের আকৃতি আঁকো।

> রেঞ্জ: ডোমেনের সব x এর জন্য f(x) এর মানগুলোর সেট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = x^2 + 1$ ফাংশনের রেঞ্জ কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\mathbb{R}$"},{"key":"b","text":"$[1, \\infty)$"},{"key":"c","text":"$[0, \\infty)$"},{"key":"d","text":"$(1, \\infty)$"}]$j$::jsonb, 'engine:HM1.8.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 1) and not exists (select 1 from questions x where x.body = $j$$f(x) = x^2 + 1$ ফাংশনের রেঞ্জ কোনটি?$j$ and x.source_note = 'engine:HM1.8.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$f(x) এর সম্ভাব্য সব মান বিবেচনা করো।
রেঞ্জ = $[1, \infty)$।

অন্যগুলো কেন নয়:
- **ক:** f(x) এর সর্বনিম্ন ও সর্বোচ্চ মান দেখো।
- **গ:** ফাংশনের আকৃতি আঁকো।
- **ঘ:** প্রান্তমান অর্জিত হয় কি না দেখো।

> রেঞ্জ: ডোমেনের সব x এর জন্য f(x) এর মানগুলোর সেট।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.8.4.t001', pg_temp.tid('hmath1', 8, 4), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HM1.8.4.t001","topic":4,"level":1,"vars":{"a":{"set":[-5,-3,2,4,-7]},"b":{"set":[1,3,-2]}},"variants":[{"stems":["$f(x) = |x {signed(b)}|$ হলে f({a}) এর মান কত?"],"answer":"abs(a+b)","format":"int","positive":false,"distractors":[{"expr":"a+b","why":"পরম মান অঋণাত্মক।"},{"expr":"abs(a)+abs(b)","why":"আগে যোগ, তারপর পরম মান।"},{"expr":"-(a+b)","why":"পরম মান দেখো।"}],"solution":["f({a}) = |{a} + ({b})| = |{=a+b}|।","= {=abs(a+b)}।"]}],"concept":["|x| = x যদি x ≥ 0, −x যদি x < 0।"],"constraints":["a+b != 0"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = |x - 2|$ হলে f(−3) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"5"},{"key":"b","text":"−5"},{"key":"c","text":"10"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 4) and not exists (select 1 from questions x where x.body = $j$$f(x) = |x - 2|$ হলে f(−3) এর মান কত?$j$ and x.source_note = 'engine:HM1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f(−3) = |−3 + (−2)| = |−5|।
= 5।

অন্যগুলো কেন নয়:
- **খ:** পরম মান অঋণাত্মক।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> |x| = x যদি x ≥ 0, −x যদি x < 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = |x - 2|$ হলে f(−3) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"5"},{"key":"b","text":"10"},{"key":"c","text":"−5"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 4) and not exists (select 1 from questions x where x.body = $j$$f(x) = |x - 2|$ হলে f(−3) এর মান কত?$j$ and x.source_note = 'engine:HM1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f(−3) = |−3 + (−2)| = |−5|।
= 5।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** পরম মান অঋণাত্মক।
- **ঘ:** A common slip value — recheck each step.

> |x| = x যদি x ≥ 0, −x যদি x < 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = |x + 1|$ হলে f(−7) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"−6"},{"key":"b","text":"12"},{"key":"c","text":"8"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 4) and not exists (select 1 from questions x where x.body = $j$$f(x) = |x + 1|$ হলে f(−7) এর মান কত?$j$ and x.source_note = 'engine:HM1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$f(−7) = |−7 + (1)| = |−6|।
= 6।

অন্যগুলো কেন নয়:
- **ক:** পরম মান অঋণাত্মক।
- **খ:** A common slip value — recheck each step.
- **গ:** আগে যোগ, তারপর পরম মান।

> |x| = x যদি x ≥ 0, −x যদি x < 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = |x + 3|$ হলে f(4) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"−7"},{"key":"b","text":"8"},{"key":"c","text":"14"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:HM1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 4) and not exists (select 1 from questions x where x.body = $j$$f(x) = |x + 3|$ হলে f(4) এর মান কত?$j$ and x.source_note = 'engine:HM1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$f(4) = |4 + (3)| = |7|।
= 7।

অন্যগুলো কেন নয়:
- **ক:** পরম মান দেখো।
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> |x| = x যদি x ≥ 0, −x যদি x < 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = |x + 1|$ হলে f(−5) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"−4"},{"key":"b","text":"4"},{"key":"c","text":"8"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 4) and not exists (select 1 from questions x where x.body = $j$$f(x) = |x + 1|$ হলে f(−5) এর মান কত?$j$ and x.source_note = 'engine:HM1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$f(−5) = |−5 + (1)| = |−4|।
= 4।

অন্যগুলো কেন নয়:
- **ক:** পরম মান অঋণাত্মক।
- **গ:** A common slip value — recheck each step.
- **ঘ:** আগে যোগ, তারপর পরম মান।

> |x| = x যদি x ≥ 0, −x যদি x < 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = |x + 3|$ হলে f(−7) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"4"},{"key":"b","text":"−4"},{"key":"c","text":"8"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:HM1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 4) and not exists (select 1 from questions x where x.body = $j$$f(x) = |x + 3|$ হলে f(−7) এর মান কত?$j$ and x.source_note = 'engine:HM1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f(−7) = |−7 + (3)| = |−4|।
= 4।

অন্যগুলো কেন নয়:
- **খ:** পরম মান অঋণাত্মক।
- **গ:** A common slip value — recheck each step.
- **ঘ:** আগে যোগ, তারপর পরম মান।

> |x| = x যদি x ≥ 0, −x যদি x < 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = |x + 1|$ হলে f(−7) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"8"},{"key":"b","text":"12"},{"key":"c","text":"−6"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 4) and not exists (select 1 from questions x where x.body = $j$$f(x) = |x + 1|$ হলে f(−7) এর মান কত?$j$ and x.source_note = 'engine:HM1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$f(−7) = |−7 + (1)| = |−6|।
= 6।

অন্যগুলো কেন নয়:
- **ক:** আগে যোগ, তারপর পরম মান।
- **খ:** A common slip value — recheck each step.
- **গ:** পরম মান অঋণাত্মক।

> |x| = x যদি x ≥ 0, −x যদি x < 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = |x + 1|$ হলে f(−5) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"8"},{"key":"b","text":"−4"},{"key":"c","text":"6"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 4) and not exists (select 1 from questions x where x.body = $j$$f(x) = |x + 1|$ হলে f(−5) এর মান কত?$j$ and x.source_note = 'engine:HM1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$f(−5) = |−5 + (1)| = |−4|।
= 4।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** পরম মান অঋণাত্মক।
- **গ:** আগে যোগ, তারপর পরম মান।

> |x| = x যদি x ≥ 0, −x যদি x < 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = |x + 3|$ হলে f(2) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"10"},{"key":"b","text":"6"},{"key":"c","text":"−5"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 4) and not exists (select 1 from questions x where x.body = $j$$f(x) = |x + 3|$ হলে f(2) এর মান কত?$j$ and x.source_note = 'engine:HM1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$f(2) = |2 + (3)| = |5|।
= 5।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **গ:** পরম মান দেখো।

> |x| = x যদি x ≥ 0, −x যদি x < 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = |x + 1|$ হলে f(2) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"4"},{"key":"b","text":"3"},{"key":"c","text":"6"},{"key":"d","text":"−3"}]$j$::jsonb, 'engine:HM1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 4) and not exists (select 1 from questions x where x.body = $j$$f(x) = |x + 1|$ হলে f(2) এর মান কত?$j$ and x.source_note = 'engine:HM1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$f(2) = |2 + (1)| = |3|।
= 3।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** পরম মান দেখো।

> |x| = x যদি x ≥ 0, −x যদি x < 0।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.8.2.p001', pg_temp.tid('hmath1', 8, 2), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HM1.8.2.p001","topic":2,"level":2,"stems":{"pick_true":["ফাংশন সম্পর্কে কোনটি সঠিক?"],"pick_false":["ফাংশন সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"f(x) = 2x + 3 একটি এক-এক ফাংশন।","why":"রৈখিক, ঢাল ≠ 0।"},{"text":"এক-এক ও সার্বিক ফাংশনের বিপরীত ফাংশন থাকে।","why":"এক-এক অনুরূপী।"},{"text":"f(x) = x² (ℝ → ℝ) এক-এক নয়।","why":"f(2) = f(−2)।"},{"text":"উল্লম্ব রেখা পরীক্ষায় একাধিক বিন্দুতে ছেদ করলে তা ফাংশন নয়।","why":"এক x এর একটি y।"}],"false":[{"text":"f(x) = x² (ℝ → ℝ) এক-এক ফাংশন।","why":"f(2) = f(−2)।"},{"text":"সব সম্পর্কই ফাংশন।","why":"সব নয়।"},{"text":"f(x) = sin x এর রেঞ্জ ℝ।","why":"[−1, 1]।"},{"text":"ধ্রুবক ফাংশনের বিপরীত ফাংশন থাকে।","why":"এক-এক নয়।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ফাংশন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ধ্রুবক ফাংশনের বিপরীত ফাংশন থাকে।"},{"key":"b","text":"সব সম্পর্কই ফাংশন।"},{"key":"c","text":"f(x) = x² (ℝ → ℝ) এক-এক নয়।"},{"key":"d","text":"f(x) = x² (ℝ → ℝ) এক-এক ফাংশন।"}]$j$::jsonb, 'engine:HM1.8.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$ফাংশন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.8.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: f(2) = f(−2)।

অন্যগুলো কেন নয়:
- **ক:** False: এক-এক নয়।
- **খ:** False: সব নয়।
- **ঘ:** False: f(2) = f(−2)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ফাংশন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"f(x) = x² (ℝ → ℝ) এক-এক ফাংশন।"},{"key":"b","text":"f(x) = 2x + 3 একটি এক-এক ফাংশন।"},{"key":"c","text":"সব সম্পর্কই ফাংশন।"},{"key":"d","text":"ধ্রুবক ফাংশনের বিপরীত ফাংশন থাকে।"}]$j$::jsonb, 'engine:HM1.8.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$ফাংশন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.8.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: রৈখিক, ঢাল ≠ 0।

অন্যগুলো কেন নয়:
- **ক:** False: f(2) = f(−2)।
- **গ:** False: সব নয়।
- **ঘ:** False: এক-এক নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"f(x) = sin x এর রেঞ্জ ℝ।"},{"key":"b","text":"এক-এক ও সার্বিক ফাংশনের বিপরীত ফাংশন থাকে।"},{"key":"c","text":"উল্লম্ব রেখা পরীক্ষায় একাধিক বিন্দুতে ছেদ করলে তা ফাংশন নয়।"},{"key":"d","text":"f(x) = 2x + 3 একটি এক-এক ফাংশন।"}]$j$::jsonb, 'engine:HM1.8.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.8.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: [−1, 1]।

অন্যগুলো কেন নয়:
- **খ:** True: এক-এক অনুরূপী।
- **গ:** True: এক x এর একটি y।
- **ঘ:** True: রৈখিক, ঢাল ≠ 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ফাংশন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ধ্রুবক ফাংশনের বিপরীত ফাংশন থাকে।"},{"key":"b","text":"f(x) = sin x এর রেঞ্জ ℝ।"},{"key":"c","text":"সব সম্পর্কই ফাংশন।"},{"key":"d","text":"f(x) = 2x + 3 একটি এক-এক ফাংশন।"}]$j$::jsonb, 'engine:HM1.8.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$ফাংশন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.8.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: রৈখিক, ঢাল ≠ 0।

অন্যগুলো কেন নয়:
- **ক:** False: এক-এক নয়।
- **খ:** False: [−1, 1]।
- **গ:** False: সব নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"f(x) = x² (ℝ → ℝ) এক-এক ফাংশন।"},{"key":"b","text":"উল্লম্ব রেখা পরীক্ষায় একাধিক বিন্দুতে ছেদ করলে তা ফাংশন নয়।"},{"key":"c","text":"f(x) = x² (ℝ → ℝ) এক-এক নয়।"},{"key":"d","text":"এক-এক ও সার্বিক ফাংশনের বিপরীত ফাংশন থাকে।"}]$j$::jsonb, 'engine:HM1.8.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.8.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: f(2) = f(−2)।

অন্যগুলো কেন নয়:
- **খ:** True: এক x এর একটি y।
- **গ:** True: f(2) = f(−2)।
- **ঘ:** True: এক-এক অনুরূপী।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"f(x) = x² (ℝ → ℝ) এক-এক ফাংশন।"},{"key":"b","text":"f(x) = 2x + 3 একটি এক-এক ফাংশন।"},{"key":"c","text":"এক-এক ও সার্বিক ফাংশনের বিপরীত ফাংশন থাকে।"},{"key":"d","text":"f(x) = x² (ℝ → ℝ) এক-এক নয়।"}]$j$::jsonb, 'engine:HM1.8.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.8.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: f(2) = f(−2)।

অন্যগুলো কেন নয়:
- **খ:** True: রৈখিক, ঢাল ≠ 0।
- **গ:** True: এক-এক অনুরূপী।
- **ঘ:** True: f(2) = f(−2)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ফাংশন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"f(x) = 2x + 3 একটি এক-এক ফাংশন।"},{"key":"b","text":"সব সম্পর্কই ফাংশন।"},{"key":"c","text":"f(x) = sin x এর রেঞ্জ ℝ।"},{"key":"d","text":"f(x) = x² (ℝ → ℝ) এক-এক ফাংশন।"}]$j$::jsonb, 'engine:HM1.8.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$ফাংশন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.8.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: রৈখিক, ঢাল ≠ 0।

অন্যগুলো কেন নয়:
- **খ:** False: সব নয়।
- **গ:** False: [−1, 1]।
- **ঘ:** False: f(2) = f(−2)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ফাংশন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সব সম্পর্কই ফাংশন।"},{"key":"b","text":"f(x) = 2x + 3 একটি এক-এক ফাংশন।"},{"key":"c","text":"f(x) = sin x এর রেঞ্জ ℝ।"},{"key":"d","text":"ধ্রুবক ফাংশনের বিপরীত ফাংশন থাকে।"}]$j$::jsonb, 'engine:HM1.8.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$ফাংশন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.8.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: রৈখিক, ঢাল ≠ 0।

অন্যগুলো কেন নয়:
- **ক:** False: সব নয়।
- **গ:** False: [−1, 1]।
- **ঘ:** False: এক-এক নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"উল্লম্ব রেখা পরীক্ষায় একাধিক বিন্দুতে ছেদ করলে তা ফাংশন নয়।"},{"key":"b","text":"f(x) = 2x + 3 একটি এক-এক ফাংশন।"},{"key":"c","text":"এক-এক ও সার্বিক ফাংশনের বিপরীত ফাংশন থাকে।"},{"key":"d","text":"সব সম্পর্কই ফাংশন।"}]$j$::jsonb, 'engine:HM1.8.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.8.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: সব নয়।

অন্যগুলো কেন নয়:
- **ক:** True: এক x এর একটি y।
- **খ:** True: রৈখিক, ঢাল ≠ 0।
- **গ:** True: এক-এক অনুরূপী।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"f(x) = 2x + 3 একটি এক-এক ফাংশন।"},{"key":"b","text":"এক-এক ও সার্বিক ফাংশনের বিপরীত ফাংশন থাকে।"},{"key":"c","text":"উল্লম্ব রেখা পরীক্ষায় একাধিক বিন্দুতে ছেদ করলে তা ফাংশন নয়।"},{"key":"d","text":"ধ্রুবক ফাংশনের বিপরীত ফাংশন থাকে।"}]$j$::jsonb, 'engine:HM1.8.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.8.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: এক-এক নয়।

অন্যগুলো কেন নয়:
- **ক:** True: রৈখিক, ঢাল ≠ 0।
- **খ:** True: এক-এক অনুরূপী।
- **গ:** True: এক x এর একটি y।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"f(x) = x² (ℝ → ℝ) এক-এক নয়।"},{"key":"b","text":"উল্লম্ব রেখা পরীক্ষায় একাধিক বিন্দুতে ছেদ করলে তা ফাংশন নয়।"},{"key":"c","text":"f(x) = 2x + 3 একটি এক-এক ফাংশন।"},{"key":"d","text":"সব সম্পর্কই ফাংশন।"}]$j$::jsonb, 'engine:HM1.8.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.8.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: সব নয়।

অন্যগুলো কেন নয়:
- **ক:** True: f(2) = f(−2)।
- **খ:** True: এক x এর একটি y।
- **গ:** True: রৈখিক, ঢাল ≠ 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ফাংশন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সব সম্পর্কই ফাংশন।"},{"key":"b","text":"f(x) = sin x এর রেঞ্জ ℝ।"},{"key":"c","text":"উল্লম্ব রেখা পরীক্ষায় একাধিক বিন্দুতে ছেদ করলে তা ফাংশন নয়।"},{"key":"d","text":"f(x) = x² (ℝ → ℝ) এক-এক ফাংশন।"}]$j$::jsonb, 'engine:HM1.8.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$ফাংশন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.8.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: এক x এর একটি y।

অন্যগুলো কেন নয়:
- **ক:** False: সব নয়।
- **খ:** False: [−1, 1]।
- **ঘ:** False: f(2) = f(−2)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"f(x) = 2x + 3 একটি এক-এক ফাংশন।"},{"key":"b","text":"ধ্রুবক ফাংশনের বিপরীত ফাংশন থাকে।"},{"key":"c","text":"উল্লম্ব রেখা পরীক্ষায় একাধিক বিন্দুতে ছেদ করলে তা ফাংশন নয়।"},{"key":"d","text":"f(x) = x² (ℝ → ℝ) এক-এক নয়।"}]$j$::jsonb, 'engine:HM1.8.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.8.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: এক-এক নয়।

অন্যগুলো কেন নয়:
- **ক:** True: রৈখিক, ঢাল ≠ 0।
- **গ:** True: এক x এর একটি y।
- **ঘ:** True: f(2) = f(−2)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"এক-এক ও সার্বিক ফাংশনের বিপরীত ফাংশন থাকে।"},{"key":"b","text":"f(x) = x² (ℝ → ℝ) এক-এক নয়।"},{"key":"c","text":"f(x) = 2x + 3 একটি এক-এক ফাংশন।"},{"key":"d","text":"ধ্রুবক ফাংশনের বিপরীত ফাংশন থাকে।"}]$j$::jsonb, 'engine:HM1.8.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.8.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: এক-এক নয়।

অন্যগুলো কেন নয়:
- **ক:** True: এক-এক অনুরূপী।
- **খ:** True: f(2) = f(−2)।
- **গ:** True: রৈখিক, ঢাল ≠ 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ফাংশন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"f(x) = x² (ℝ → ℝ) এক-এক ফাংশন।"},{"key":"b","text":"f(x) = x² (ℝ → ℝ) এক-এক নয়।"},{"key":"c","text":"সব সম্পর্কই ফাংশন।"},{"key":"d","text":"f(x) = sin x এর রেঞ্জ ℝ।"}]$j$::jsonb, 'engine:HM1.8.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$ফাংশন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.8.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: f(2) = f(−2)।

অন্যগুলো কেন নয়:
- **ক:** False: f(2) = f(−2)।
- **গ:** False: সব নয়।
- **ঘ:** False: [−1, 1]।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"উল্লম্ব রেখা পরীক্ষায় একাধিক বিন্দুতে ছেদ করলে তা ফাংশন নয়।"},{"key":"b","text":"সব সম্পর্কই ফাংশন।"},{"key":"c","text":"f(x) = 2x + 3 একটি এক-এক ফাংশন।"},{"key":"d","text":"এক-এক ও সার্বিক ফাংশনের বিপরীত ফাংশন থাকে।"}]$j$::jsonb, 'engine:HM1.8.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.8.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: সব নয়।

অন্যগুলো কেন নয়:
- **ক:** True: এক x এর একটি y।
- **গ:** True: রৈখিক, ঢাল ≠ 0।
- **ঘ:** True: এক-এক অনুরূপী।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"f(x) = x² (ℝ → ℝ) এক-এক ফাংশন।"},{"key":"b","text":"f(x) = x² (ℝ → ℝ) এক-এক নয়।"},{"key":"c","text":"উল্লম্ব রেখা পরীক্ষায় একাধিক বিন্দুতে ছেদ করলে তা ফাংশন নয়।"},{"key":"d","text":"f(x) = 2x + 3 একটি এক-এক ফাংশন।"}]$j$::jsonb, 'engine:HM1.8.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.8.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: f(2) = f(−2)।

অন্যগুলো কেন নয়:
- **খ:** True: f(2) = f(−2)।
- **গ:** True: এক x এর একটি y।
- **ঘ:** True: রৈখিক, ঢাল ≠ 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"f(x) = 2x + 3 একটি এক-এক ফাংশন।"},{"key":"b","text":"এক-এক ও সার্বিক ফাংশনের বিপরীত ফাংশন থাকে।"},{"key":"c","text":"f(x) = x² (ℝ → ℝ) এক-এক নয়।"},{"key":"d","text":"f(x) = sin x এর রেঞ্জ ℝ।"}]$j$::jsonb, 'engine:HM1.8.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.8.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: [−1, 1]।

অন্যগুলো কেন নয়:
- **ক:** True: রৈখিক, ঢাল ≠ 0।
- **খ:** True: এক-এক অনুরূপী।
- **গ:** True: f(2) = f(−2)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ফাংশন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"f(x) = x² (ℝ → ℝ) এক-এক ফাংশন।"},{"key":"b","text":"ধ্রুবক ফাংশনের বিপরীত ফাংশন থাকে।"},{"key":"c","text":"এক-এক ও সার্বিক ফাংশনের বিপরীত ফাংশন থাকে।"},{"key":"d","text":"f(x) = sin x এর রেঞ্জ ℝ।"}]$j$::jsonb, 'engine:HM1.8.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$ফাংশন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.8.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: এক-এক অনুরূপী।

অন্যগুলো কেন নয়:
- **ক:** False: f(2) = f(−2)।
- **খ:** False: এক-এক নয়।
- **ঘ:** False: [−1, 1]।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"f(x) = x² (ℝ → ℝ) এক-এক নয়।"},{"key":"b","text":"এক-এক ও সার্বিক ফাংশনের বিপরীত ফাংশন থাকে।"},{"key":"c","text":"উল্লম্ব রেখা পরীক্ষায় একাধিক বিন্দুতে ছেদ করলে তা ফাংশন নয়।"},{"key":"d","text":"f(x) = x² (ℝ → ℝ) এক-এক ফাংশন।"}]$j$::jsonb, 'engine:HM1.8.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$ফাংশন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.8.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: f(2) = f(−2)।

অন্যগুলো কেন নয়:
- **ক:** True: f(2) = f(−2)।
- **খ:** True: এক-এক অনুরূপী।
- **গ:** True: এক x এর একটি y।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.8.4.q001', pg_temp.tid('hmath1', 8, 4), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"HM1.8.4.q001","topic":4,"level":2,"stems":["y = log x এবং y = eˣ এর লেখচিত্র কোন রেখার সাপেক্ষে প্রতিসম?"],"options":["y = x","x-অক্ষ","y-অক্ষ","y = −x"],"answer":0,"why_wrong":{"1":"পরস্পর বিপরীত ফাংশন।","2":"সম্পর্কিত নয়।","3":"বিপরীত ফাংশনের প্রতিসাম্য y = x।"},"explanation":["বিপরীত ফাংশনের লেখচিত্র y = x রেখার সাপেক্ষে প্রতিবিম্ব।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = log x এবং y = eˣ এর লেখচিত্র কোন রেখার সাপেক্ষে প্রতিসম?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"y = x"},{"key":"b","text":"y = −x"},{"key":"c","text":"x-অক্ষ"},{"key":"d","text":"y-অক্ষ"}]$j$::jsonb, 'engine:HM1.8.4.q001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 4) and not exists (select 1 from questions x where x.body = $j$y = log x এবং y = eˣ এর লেখচিত্র কোন রেখার সাপেক্ষে প্রতিসম?$j$ and x.source_note = 'engine:HM1.8.4.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$বিপরীত ফাংশনের লেখচিত্র y = x রেখার সাপেক্ষে প্রতিবিম্ব।

অন্যগুলো কেন নয়:
- **খ:** বিপরীত ফাংশনের প্রতিসাম্য y = x।
- **গ:** পরস্পর বিপরীত ফাংশন।
- **ঘ:** সম্পর্কিত নয়।$j$ from q;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 8, 2); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$f: ℝ → ℝ, f(x) = 3x − 4 এবং g: ℝ → ℝ, g(x) = x² + 1।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$f: ℝ → ℝ, f(x) = 3x − 4 এবং g: ℝ → ℝ, g(x) = x² + 1।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 8, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$এক-এক ফাংশন কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$যে ফাংশনে ডোমেনের ভিন্ন ভিন্ন উপাদানের প্রতিবিম্ব ভিন্ন হয়: f(a) = f(b) ⇒ a = b।$s$::text), null);
  tid := pg_temp.tid('hmath1', 8, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$দেখাও যে f এক-এক ও সার্বিক।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$3a − 4 = 3b − 4 ⇒ a = b (এক-এক); যেকোনো y এর জন্য x = (y + 4)/3 ∈ ℝ পাওয়া যায় (সার্বিক)।$s$::text), null);
  tid := pg_temp.tid('hmath1', 8, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$(f∘g)(x) ও (g∘f)(x) নির্ণয় করে দেখাও যে এরা সমান নয়।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$(f∘g)(x) = 3(x² + 1) − 4 = 3x² − 1; (g∘f)(x) = (3x − 4)² + 1 = 9x² − 24x + 17 — অসমান।$s$::text), null);
  tid := pg_temp.tid('hmath1', 8, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$f⁻¹(x) নির্ণয় করো এবং g এর বিপরীত ফাংশন ℝ এ কেন নেই ব্যাখ্যা করে ডোমেন সীমিত করে g⁻¹ নির্ণয় করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$f⁻¹(x) = (x + 4)/3। g এক-এক নয় (g(1) = g(−1)) ও সার্বিকও নয় (রেঞ্জ [1, ∞))। ডোমেন [0, ∞) ও কোডোমেন [1, ∞) নিলে g⁻¹(x) = √(x − 1)।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 8, 1); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$$f(x) = \frac{2x + 1}{x - 3}$ একটি ফাংশন।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$$f(x) = \frac{2x + 1}{x - 3}$ একটি ফাংশন।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 8, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$f(4) এর মান নির্ণয় করো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$9/1 = 9।$s$::text), null);
  tid := pg_temp.tid('hmath1', 8, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$f এর ডোমেন নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$x − 3 ≠ 0 → ডোমেন ℝ − {3}।$s$::text), null);
  tid := pg_temp.tid('hmath1', 8, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$f এর রেঞ্জ নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$y = (2x + 1)/(x − 3) → x = (3y + 1)/(y − 2); y ≠ 2 → রেঞ্জ ℝ − {2}।$s$::text), null);
  tid := pg_temp.tid('hmath1', 8, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$f⁻¹(x) নির্ণয় করো এবং দেখাও যে f(f⁻¹(x)) = x।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$f⁻¹(x) = (3x + 1)/(x − 2)। f(f⁻¹(x)) = [2(3x + 1)/(x − 2) + 1]/[(3x + 1)/(x − 2) − 3] = (7x)/(7) = x ✓।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 8, 4); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি ফাংশন f(x) = |x − 2| + |x + 1|।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি ফাংশন f(x) = |x − 2| + |x + 1|।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 8, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$পরম মান ফাংশনের সংজ্ঞা লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$|x| = x যখন x ≥ 0 এবং −x যখন x < 0।$s$::text), null);
  tid := pg_temp.tid('hmath1', 8, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$f(0) ও f(3) এর মান নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$f(0) = 2 + 1 = 3; f(3) = 1 + 4 = 5।$s$::text), null);
  tid := pg_temp.tid('hmath1', 8, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$f(x) কে খণ্ডিত ফাংশন হিসেবে প্রকাশ করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$x < −1: −2x + 1; −1 ≤ x ≤ 2: 3; x > 2: 2x − 1।$s$::text), null);
  tid := pg_temp.tid('hmath1', 8, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$f এর লেখচিত্রের আকৃতি বর্ণনা করো এবং রেঞ্জ নির্ণয় করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$x < −1 এ ঢাল −2 নিয়ে নামছে, [−1, 2] এ অনুভূমিক রেখা y = 3, x > 2 এ ঢাল 2 নিয়ে উঠছে — 'বাটির' মতো। সর্বনিম্ন মান 3, রেঞ্জ [3, ∞)।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 8, 3); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$f(x) = √x এবং g(x) = 4 − x² দুটি বাস্তব ফাংশন।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$f(x) = √x এবং g(x) = 4 − x² দুটি বাস্তব ফাংশন।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 8, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$সংযোজিত ফাংশন কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$একটি ফাংশনের প্রতিবিম্বকে অন্য ফাংশনের ইনপুট হিসেবে ব্যবহার করে গঠিত ফাংশন: (f∘g)(x) = f(g(x))।$s$::text), null);
  tid := pg_temp.tid('hmath1', 8, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$f ও g এর ডোমেন নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$f: [0, ∞); g: ℝ।$s$::text), null);
  tid := pg_temp.tid('hmath1', 8, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$(f∘g)(x) নির্ণয় করে এর ডোমেন বের করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$(f∘g)(x) = √(4 − x²); 4 − x² ≥ 0 → ডোমেন [−2, 2]।$s$::text), null);
  tid := pg_temp.tid('hmath1', 8, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$(f∘g) এর রেঞ্জ নির্ণয় করো এবং এর লেখচিত্র কী বোঝায় ব্যাখ্যা করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$x ∈ [−2, 2] এ 4 − x² ∈ [0, 4], তাই রেঞ্জ [0, 2]। y = √(4 − x²) → x² + y² = 4, y ≥ 0 — মূলবিন্দুকেন্দ্রিক 2 ব্যাসার্ধের বৃত্তের উপরের অর্ধেক।$s$::text), null);
end $do$;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.9.4.t001', pg_temp.tid('hmath1', 9, 4), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HM1.9.4.t001","topic":4,"level":1,"vars":{"z":{"set":[1]}},"contexts":[{"f":"\\sin 3x","d":"3\\cos 3x","w1":"\\cos 3x","w2":"-3\\cos 3x","w3":"3\\sin 3x"},{"f":"e^{2x}","d":"2e^{2x}","w1":"e^{2x}","w2":"2xe^{2x - 1}","w3":"\\frac{1}{2}e^{2x}"},{"f":"\\ln(5x)","d":"\\frac{1}{x}","w1":"\\frac{5}{x}","w2":"\\frac{1}{5x}","w3":"5\\ln x"},{"f":"\\tan x","d":"\\sec^2 x","w1":"\\cot x","w2":"-\\csc^2 x","w3":"\\sec x\\tan x"},{"f":"\\cos^2 x","d":"-\\sin 2x","w1":"\\sin 2x","w2":"2\\cos x","w3":"-2\\cos x"},{"f":"\\sqrt{x}","d":"\\frac{1}{2\\sqrt{x}}","w1":"\\frac{1}{\\sqrt{x}}","w2":"2\\sqrt{x}","w3":"\\frac{\\sqrt{x}}{2}"},{"f":"\\sin^{-1} x","d":"\\frac{1}{\\sqrt{1 - x^2}}","w1":"-\\frac{1}{\\sqrt{1 - x^2}}","w2":"\\frac{1}{1 + x^2}","w3":"\\cos^{-1} x"},{"f":"\\tan^{-1} x","d":"\\frac{1}{1 + x^2}","w1":"\\frac{1}{1 - x^2}","w2":"\\sec^2 x","w3":"-\\frac{1}{1 + x^2}"},{"f":"x^3 e^x","d":"x^2 e^x(x + 3)","w1":"3x^2 e^x","w2":"x^3 e^x","w3":"e^x(3x^2 - x^3)"},{"f":"\\frac{1}{x^2}","d":"-\\frac{2}{x^3}","w1":"\\frac{2}{x^3}","w2":"-\\frac{1}{x^3}","w3":"-\\frac{2}{x}"}],"variants":[{"stems":["$\\frac{d}{dx}\\left({f}\\right)$ = কত?"],"answer_text":"${d}$","distractors":[{"text":"${w1}$","why":"শৃঙ্খল নিয়মে ভেতরের ফাংশনের অন্তরজ গুণ করতে হয়।"},{"text":"${w2}$","why":"মৌলিক সূত্রের চিহ্ন দেখো।"},{"text":"${w3}$","why":"সূত্র আবার মিলাও।"}],"solution":["প্রমিত সূত্র ও শৃঙ্খল/গুণ নিয়ম প্রয়োগ করো।","উত্তর: ${d}$।"]}],"concept":["শৃঙ্খল নিয়ম: d/dx f(g(x)) = f′(g(x)) g′(x)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{d}{dx}\left(\sin 3x\right)$ = কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\cos 3x$"},{"key":"b","text":"$3\\sin 3x$"},{"key":"c","text":"$3\\cos 3x$"},{"key":"d","text":"$-3\\cos 3x$"}]$j$::jsonb, 'engine:HM1.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 4) and not exists (select 1 from questions x where x.body = $j$$\frac{d}{dx}\left(\sin 3x\right)$ = কত?$j$ and x.source_note = 'engine:HM1.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্রমিত সূত্র ও শৃঙ্খল/গুণ নিয়ম প্রয়োগ করো।
উত্তর: $3\cos 3x$।

অন্যগুলো কেন নয়:
- **ক:** শৃঙ্খল নিয়মে ভেতরের ফাংশনের অন্তরজ গুণ করতে হয়।
- **খ:** সূত্র আবার মিলাও।
- **ঘ:** মৌলিক সূত্রের চিহ্ন দেখো।

> শৃঙ্খল নিয়ম: d/dx f(g(x)) = f′(g(x)) g′(x)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{d}{dx}\left(\cos^2 x\right)$ = কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$-2\\cos x$"},{"key":"b","text":"$-\\sin 2x$"},{"key":"c","text":"$\\sin 2x$"},{"key":"d","text":"$2\\cos x$"}]$j$::jsonb, 'engine:HM1.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 4) and not exists (select 1 from questions x where x.body = $j$$\frac{d}{dx}\left(\cos^2 x\right)$ = কত?$j$ and x.source_note = 'engine:HM1.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$প্রমিত সূত্র ও শৃঙ্খল/গুণ নিয়ম প্রয়োগ করো।
উত্তর: $-\sin 2x$।

অন্যগুলো কেন নয়:
- **ক:** সূত্র আবার মিলাও।
- **গ:** শৃঙ্খল নিয়মে ভেতরের ফাংশনের অন্তরজ গুণ করতে হয়।
- **ঘ:** মৌলিক সূত্রের চিহ্ন দেখো।

> শৃঙ্খল নিয়ম: d/dx f(g(x)) = f′(g(x)) g′(x)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{d}{dx}\left(e^{2x}\right)$ = কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$2e^{2x}$"},{"key":"b","text":"$e^{2x}$"},{"key":"c","text":"$2xe^{2x - 1}$"},{"key":"d","text":"$\\frac{1}{2}e^{2x}$"}]$j$::jsonb, 'engine:HM1.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 4) and not exists (select 1 from questions x where x.body = $j$$\frac{d}{dx}\left(e^{2x}\right)$ = কত?$j$ and x.source_note = 'engine:HM1.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$প্রমিত সূত্র ও শৃঙ্খল/গুণ নিয়ম প্রয়োগ করো।
উত্তর: $2e^{2x}$।

অন্যগুলো কেন নয়:
- **খ:** শৃঙ্খল নিয়মে ভেতরের ফাংশনের অন্তরজ গুণ করতে হয়।
- **গ:** মৌলিক সূত্রের চিহ্ন দেখো।
- **ঘ:** সূত্র আবার মিলাও।

> শৃঙ্খল নিয়ম: d/dx f(g(x)) = f′(g(x)) g′(x)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{d}{dx}\left(\cos^2 x\right)$ = কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$-2\\cos x$"},{"key":"b","text":"$2\\cos x$"},{"key":"c","text":"$\\sin 2x$"},{"key":"d","text":"$-\\sin 2x$"}]$j$::jsonb, 'engine:HM1.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 4) and not exists (select 1 from questions x where x.body = $j$$\frac{d}{dx}\left(\cos^2 x\right)$ = কত?$j$ and x.source_note = 'engine:HM1.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$প্রমিত সূত্র ও শৃঙ্খল/গুণ নিয়ম প্রয়োগ করো।
উত্তর: $-\sin 2x$।

অন্যগুলো কেন নয়:
- **ক:** সূত্র আবার মিলাও।
- **খ:** মৌলিক সূত্রের চিহ্ন দেখো।
- **গ:** শৃঙ্খল নিয়মে ভেতরের ফাংশনের অন্তরজ গুণ করতে হয়।

> শৃঙ্খল নিয়ম: d/dx f(g(x)) = f′(g(x)) g′(x)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{d}{dx}\left(\cos^2 x\right)$ = কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$2\\cos x$"},{"key":"b","text":"$-\\sin 2x$"},{"key":"c","text":"$-2\\cos x$"},{"key":"d","text":"$\\sin 2x$"}]$j$::jsonb, 'engine:HM1.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 4) and not exists (select 1 from questions x where x.body = $j$$\frac{d}{dx}\left(\cos^2 x\right)$ = কত?$j$ and x.source_note = 'engine:HM1.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$প্রমিত সূত্র ও শৃঙ্খল/গুণ নিয়ম প্রয়োগ করো।
উত্তর: $-\sin 2x$।

অন্যগুলো কেন নয়:
- **ক:** মৌলিক সূত্রের চিহ্ন দেখো।
- **গ:** সূত্র আবার মিলাও।
- **ঘ:** শৃঙ্খল নিয়মে ভেতরের ফাংশনের অন্তরজ গুণ করতে হয়।

> শৃঙ্খল নিয়ম: d/dx f(g(x)) = f′(g(x)) g′(x)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{d}{dx}\left(\frac{1}{x^2}\right)$ = কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{2}{x^3}$"},{"key":"b","text":"$-\\frac{1}{x^3}$"},{"key":"c","text":"$-\\frac{2}{x}$"},{"key":"d","text":"$-\\frac{2}{x^3}$"}]$j$::jsonb, 'engine:HM1.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 4) and not exists (select 1 from questions x where x.body = $j$$\frac{d}{dx}\left(\frac{1}{x^2}\right)$ = কত?$j$ and x.source_note = 'engine:HM1.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$প্রমিত সূত্র ও শৃঙ্খল/গুণ নিয়ম প্রয়োগ করো।
উত্তর: $-\frac{2}{x^3}$।

অন্যগুলো কেন নয়:
- **ক:** শৃঙ্খল নিয়মে ভেতরের ফাংশনের অন্তরজ গুণ করতে হয়।
- **খ:** মৌলিক সূত্রের চিহ্ন দেখো।
- **গ:** সূত্র আবার মিলাও।

> শৃঙ্খল নিয়ম: d/dx f(g(x)) = f′(g(x)) g′(x)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{d}{dx}\left(x^3 e^x\right)$ = কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$e^x(3x^2 - x^3)$"},{"key":"b","text":"$x^2 e^x(x + 3)$"},{"key":"c","text":"$3x^2 e^x$"},{"key":"d","text":"$x^3 e^x$"}]$j$::jsonb, 'engine:HM1.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 4) and not exists (select 1 from questions x where x.body = $j$$\frac{d}{dx}\left(x^3 e^x\right)$ = কত?$j$ and x.source_note = 'engine:HM1.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$প্রমিত সূত্র ও শৃঙ্খল/গুণ নিয়ম প্রয়োগ করো।
উত্তর: $x^2 e^x(x + 3)$।

অন্যগুলো কেন নয়:
- **ক:** সূত্র আবার মিলাও।
- **গ:** শৃঙ্খল নিয়মে ভেতরের ফাংশনের অন্তরজ গুণ করতে হয়।
- **ঘ:** মৌলিক সূত্রের চিহ্ন দেখো।

> শৃঙ্খল নিয়ম: d/dx f(g(x)) = f′(g(x)) g′(x)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{d}{dx}\left(\frac{1}{x^2}\right)$ = কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$-\\frac{2}{x}$"},{"key":"b","text":"$-\\frac{1}{x^3}$"},{"key":"c","text":"$\\frac{2}{x^3}$"},{"key":"d","text":"$-\\frac{2}{x^3}$"}]$j$::jsonb, 'engine:HM1.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 4) and not exists (select 1 from questions x where x.body = $j$$\frac{d}{dx}\left(\frac{1}{x^2}\right)$ = কত?$j$ and x.source_note = 'engine:HM1.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$প্রমিত সূত্র ও শৃঙ্খল/গুণ নিয়ম প্রয়োগ করো।
উত্তর: $-\frac{2}{x^3}$।

অন্যগুলো কেন নয়:
- **ক:** সূত্র আবার মিলাও।
- **খ:** মৌলিক সূত্রের চিহ্ন দেখো।
- **গ:** শৃঙ্খল নিয়মে ভেতরের ফাংশনের অন্তরজ গুণ করতে হয়।

> শৃঙ্খল নিয়ম: d/dx f(g(x)) = f′(g(x)) g′(x)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{d}{dx}\left(x^3 e^x\right)$ = কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$3x^2 e^x$"},{"key":"b","text":"$e^x(3x^2 - x^3)$"},{"key":"c","text":"$x^3 e^x$"},{"key":"d","text":"$x^2 e^x(x + 3)$"}]$j$::jsonb, 'engine:HM1.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 4) and not exists (select 1 from questions x where x.body = $j$$\frac{d}{dx}\left(x^3 e^x\right)$ = কত?$j$ and x.source_note = 'engine:HM1.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$প্রমিত সূত্র ও শৃঙ্খল/গুণ নিয়ম প্রয়োগ করো।
উত্তর: $x^2 e^x(x + 3)$।

অন্যগুলো কেন নয়:
- **ক:** শৃঙ্খল নিয়মে ভেতরের ফাংশনের অন্তরজ গুণ করতে হয়।
- **খ:** সূত্র আবার মিলাও।
- **গ:** মৌলিক সূত্রের চিহ্ন দেখো।

> শৃঙ্খল নিয়ম: d/dx f(g(x)) = f′(g(x)) g′(x)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\frac{d}{dx}\left(\tan^{-1} x\right)$ = কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\sec^2 x$"},{"key":"b","text":"$\\frac{1}{1 - x^2}$"},{"key":"c","text":"$-\\frac{1}{1 + x^2}$"},{"key":"d","text":"$\\frac{1}{1 + x^2}$"}]$j$::jsonb, 'engine:HM1.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 4) and not exists (select 1 from questions x where x.body = $j$$\frac{d}{dx}\left(\tan^{-1} x\right)$ = কত?$j$ and x.source_note = 'engine:HM1.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$প্রমিত সূত্র ও শৃঙ্খল/গুণ নিয়ম প্রয়োগ করো।
উত্তর: $\frac{1}{1 + x^2}$।

অন্যগুলো কেন নয়:
- **ক:** মৌলিক সূত্রের চিহ্ন দেখো।
- **খ:** শৃঙ্খল নিয়মে ভেতরের ফাংশনের অন্তরজ গুণ করতে হয়।
- **গ:** সূত্র আবার মিলাও।

> শৃঙ্খল নিয়ম: d/dx f(g(x)) = f′(g(x)) g′(x)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.9.1.t001', pg_temp.tid('hmath1', 9, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.9.1.t001","topic":1,"level":2,"vars":{"a":{"set":[2,3,4,5]},"b":{"set":[1,2,3]}},"variants":[{"stems":["$\\lim_{x \\to {a}} \\frac{x^2 - {=a*a}}{x - {a}}$ এর মান কত?"],"answer":"2*a","format":"int","positive":true,"distractors":[{"expr":"a","why":"(x − a)(x + a)/(x − a) = x + a।"},{"expr":"0","why":"0/0 অনির্ণেয় আকার — উৎপাদকে বিশ্লেষণ করো।"},{"expr":"a*a","why":"x + a এ x = a বসাও।"}],"solution":["x² − {=a*a} = (x − {a})(x + {a})।","সীমা = {a} + {a} = {=2*a}।"]}],"concept":["0/0 আকারে উৎপাদকে বিশ্লেষণ বা L'Hôpital।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\lim_{x \to 2} \frac{x^2 - 4}{x - 2}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0"},{"key":"b","text":"8"},{"key":"c","text":"2"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM1.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 1) and not exists (select 1 from questions x where x.body = $j$$\lim_{x \to 2} \frac{x^2 - 4}{x - 2}$ এর মান কত?$j$ and x.source_note = 'engine:HM1.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$x² − 4 = (x − 2)(x + 2)।
সীমা = 2 + 2 = 4।

অন্যগুলো কেন নয়:
- **ক:** 0/0 অনির্ণেয় আকার — উৎপাদকে বিশ্লেষণ করো।
- **খ:** A common slip value — recheck each step.
- **গ:** (x − a)(x + a)/(x − a) = x + a।

> 0/0 আকারে উৎপাদকে বিশ্লেষণ বা L'Hôpital।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\lim_{x \to 3} \frac{x^2 - 9}{x - 3}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0"},{"key":"b","text":"6"},{"key":"c","text":"9"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM1.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 1) and not exists (select 1 from questions x where x.body = $j$$\lim_{x \to 3} \frac{x^2 - 9}{x - 3}$ এর মান কত?$j$ and x.source_note = 'engine:HM1.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$x² − 9 = (x − 3)(x + 3)।
সীমা = 3 + 3 = 6।

অন্যগুলো কেন নয়:
- **ক:** 0/0 অনির্ণেয় আকার — উৎপাদকে বিশ্লেষণ করো।
- **গ:** x + a এ x = a বসাও।
- **ঘ:** (x − a)(x + a)/(x − a) = x + a।

> 0/0 আকারে উৎপাদকে বিশ্লেষণ বা L'Hôpital।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\lim_{x \to 2} \frac{x^2 - 4}{x - 2}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"4"},{"key":"c","text":"0"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM1.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 1) and not exists (select 1 from questions x where x.body = $j$$\lim_{x \to 2} \frac{x^2 - 4}{x - 2}$ এর মান কত?$j$ and x.source_note = 'engine:HM1.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$x² − 4 = (x − 2)(x + 2)।
সীমা = 2 + 2 = 4।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** 0/0 অনির্ণেয় আকার — উৎপাদকে বিশ্লেষণ করো।
- **ঘ:** (x − a)(x + a)/(x − a) = x + a।

> 0/0 আকারে উৎপাদকে বিশ্লেষণ বা L'Hôpital।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\lim_{x \to 2} \frac{x^2 - 4}{x - 2}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"2"},{"key":"c","text":"0"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM1.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 1) and not exists (select 1 from questions x where x.body = $j$$\lim_{x \to 2} \frac{x^2 - 4}{x - 2}$ এর মান কত?$j$ and x.source_note = 'engine:HM1.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$x² − 4 = (x − 2)(x + 2)।
সীমা = 2 + 2 = 4।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** (x − a)(x + a)/(x − a) = x + a।
- **গ:** 0/0 অনির্ণেয় আকার — উৎপাদকে বিশ্লেষণ করো।

> 0/0 আকারে উৎপাদকে বিশ্লেষণ বা L'Hôpital।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\lim_{x \to 3} \frac{x^2 - 9}{x - 3}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0"},{"key":"b","text":"9"},{"key":"c","text":"3"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM1.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 1) and not exists (select 1 from questions x where x.body = $j$$\lim_{x \to 3} \frac{x^2 - 9}{x - 3}$ এর মান কত?$j$ and x.source_note = 'engine:HM1.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$x² − 9 = (x − 3)(x + 3)।
সীমা = 3 + 3 = 6।

অন্যগুলো কেন নয়:
- **ক:** 0/0 অনির্ণেয় আকার — উৎপাদকে বিশ্লেষণ করো।
- **খ:** x + a এ x = a বসাও।
- **গ:** (x − a)(x + a)/(x − a) = x + a।

> 0/0 আকারে উৎপাদকে বিশ্লেষণ বা L'Hôpital।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\lim_{x \to 5} \frac{x^2 - 25}{x - 5}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"0"},{"key":"c","text":"10"},{"key":"d","text":"25"}]$j$::jsonb, 'engine:HM1.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 1) and not exists (select 1 from questions x where x.body = $j$$\lim_{x \to 5} \frac{x^2 - 25}{x - 5}$ এর মান কত?$j$ and x.source_note = 'engine:HM1.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$x² − 25 = (x − 5)(x + 5)।
সীমা = 5 + 5 = 10।

অন্যগুলো কেন নয়:
- **ক:** (x − a)(x + a)/(x − a) = x + a।
- **খ:** 0/0 অনির্ণেয় আকার — উৎপাদকে বিশ্লেষণ করো।
- **ঘ:** x + a এ x = a বসাও।

> 0/0 আকারে উৎপাদকে বিশ্লেষণ বা L'Hôpital।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\lim_{x \to 3} \frac{x^2 - 9}{x - 3}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0"},{"key":"b","text":"3"},{"key":"c","text":"9"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM1.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 1) and not exists (select 1 from questions x where x.body = $j$$\lim_{x \to 3} \frac{x^2 - 9}{x - 3}$ এর মান কত?$j$ and x.source_note = 'engine:HM1.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$x² − 9 = (x − 3)(x + 3)।
সীমা = 3 + 3 = 6।

অন্যগুলো কেন নয়:
- **ক:** 0/0 অনির্ণেয় আকার — উৎপাদকে বিশ্লেষণ করো।
- **খ:** (x − a)(x + a)/(x − a) = x + a।
- **গ:** x + a এ x = a বসাও।

> 0/0 আকারে উৎপাদকে বিশ্লেষণ বা L'Hôpital।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\lim_{x \to 3} \frac{x^2 - 9}{x - 3}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"0"},{"key":"c","text":"6"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:HM1.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 1) and not exists (select 1 from questions x where x.body = $j$$\lim_{x \to 3} \frac{x^2 - 9}{x - 3}$ এর মান কত?$j$ and x.source_note = 'engine:HM1.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$x² − 9 = (x − 3)(x + 3)।
সীমা = 3 + 3 = 6।

অন্যগুলো কেন নয়:
- **ক:** (x − a)(x + a)/(x − a) = x + a।
- **খ:** 0/0 অনির্ণেয় আকার — উৎপাদকে বিশ্লেষণ করো।
- **ঘ:** x + a এ x = a বসাও।

> 0/0 আকারে উৎপাদকে বিশ্লেষণ বা L'Hôpital।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\lim_{x \to 4} \frac{x^2 - 16}{x - 4}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"16"},{"key":"c","text":"0"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM1.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 1) and not exists (select 1 from questions x where x.body = $j$$\lim_{x \to 4} \frac{x^2 - 16}{x - 4}$ এর মান কত?$j$ and x.source_note = 'engine:HM1.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$x² − 16 = (x − 4)(x + 4)।
সীমা = 4 + 4 = 8।

অন্যগুলো কেন নয়:
- **খ:** x + a এ x = a বসাও।
- **গ:** 0/0 অনির্ণেয় আকার — উৎপাদকে বিশ্লেষণ করো।
- **ঘ:** (x − a)(x + a)/(x − a) = x + a।

> 0/0 আকারে উৎপাদকে বিশ্লেষণ বা L'Hôpital।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\lim_{x \to 4} \frac{x^2 - 16}{x - 4}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"16"},{"key":"c","text":"0"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HM1.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 1) and not exists (select 1 from questions x where x.body = $j$$\lim_{x \to 4} \frac{x^2 - 16}{x - 4}$ এর মান কত?$j$ and x.source_note = 'engine:HM1.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$x² − 16 = (x − 4)(x + 4)।
সীমা = 4 + 4 = 8।

অন্যগুলো কেন নয়:
- **ক:** (x − a)(x + a)/(x − a) = x + a।
- **খ:** x + a এ x = a বসাও।
- **গ:** 0/0 অনির্ণেয় আকার — উৎপাদকে বিশ্লেষণ করো।

> 0/0 আকারে উৎপাদকে বিশ্লেষণ বা L'Hôpital।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.9.1.t002', pg_temp.tid('hmath1', 9, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.9.1.t002","topic":1,"level":2,"vars":{"z":{"set":[1]}},"contexts":[{"e":"\\lim_{x \\to 0} \\frac{\\sin 3x}{x}","v":"3","w1":"1","w2":"0","w3":"\\frac{1}{3}"},{"e":"\\lim_{x \\to 0} \\frac{\\sin 5x}{\\sin 2x}","v":"\\frac{5}{2}","w1":"1","w2":"\\frac{2}{5}","w3":"0"},{"e":"\\lim_{x \\to 0} \\frac{1 - \\cos x}{x^2}","v":"\\frac{1}{2}","w1":"0","w2":"1","w3":"2"},{"e":"\\lim_{x \\to 0} \\frac{e^{x} - 1}{x}","v":"1","w1":"0","w2":"e","w3":"\\infty"},{"e":"\\lim_{x \\to \\infty} \\frac{3x^2 + 2}{x^2 - 5}","v":"3","w1":"1","w2":"-\\frac{2}{5}","w3":"\\infty"},{"e":"\\lim_{x \\to 0} \\frac{\\tan 4x}{x}","v":"4","w1":"1","w2":"\\frac{1}{4}","w3":"0"}],"variants":[{"stems":["${e}$ = কত?"],"answer_text":"${v}$","distractors":[{"text":"${w1}$","why":"sin x/x → 1 সূত্রে কোণ মিলিয়ে নাও।"},{"text":"${w2}$","why":"অনির্ণেয় আকার সরলীকরণ করো।"},{"text":"${w3}$","why":"আবার হিসাব করো।"}],"solution":["প্রমিত সীমা: sinx/x → 1, (eˣ − 1)/x → 1, (1 − cosx)/x² → ½।","= ${v}$।"]}],"concept":["x → ∞ এ সর্বোচ্চ ঘাতের সহগের অনুপাত।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\lim_{x \to 0} \frac{\sin 5x}{\sin 2x}$ = কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$1$"},{"key":"b","text":"$\\frac{2}{5}$"},{"key":"c","text":"$0$"},{"key":"d","text":"$\\frac{5}{2}$"}]$j$::jsonb, 'engine:HM1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 1) and not exists (select 1 from questions x where x.body = $j$$\lim_{x \to 0} \frac{\sin 5x}{\sin 2x}$ = কত?$j$ and x.source_note = 'engine:HM1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$প্রমিত সীমা: sinx/x → 1, (eˣ − 1)/x → 1, (1 − cosx)/x² → ½।
= $\frac{5}{2}$।

অন্যগুলো কেন নয়:
- **ক:** sin x/x → 1 সূত্রে কোণ মিলিয়ে নাও।
- **খ:** অনির্ণেয় আকার সরলীকরণ করো।
- **গ:** আবার হিসাব করো।

> x → ∞ এ সর্বোচ্চ ঘাতের সহগের অনুপাত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\lim_{x \to 0} \frac{\sin 3x}{x}$ = কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$1$"},{"key":"b","text":"$\\frac{1}{3}$"},{"key":"c","text":"$0$"},{"key":"d","text":"$3$"}]$j$::jsonb, 'engine:HM1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 1) and not exists (select 1 from questions x where x.body = $j$$\lim_{x \to 0} \frac{\sin 3x}{x}$ = কত?$j$ and x.source_note = 'engine:HM1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$প্রমিত সীমা: sinx/x → 1, (eˣ − 1)/x → 1, (1 − cosx)/x² → ½।
= $3$।

অন্যগুলো কেন নয়:
- **ক:** sin x/x → 1 সূত্রে কোণ মিলিয়ে নাও।
- **খ:** আবার হিসাব করো।
- **গ:** অনির্ণেয় আকার সরলীকরণ করো।

> x → ∞ এ সর্বোচ্চ ঘাতের সহগের অনুপাত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\lim_{x \to 0} \frac{\tan 4x}{x}$ = কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$0$"},{"key":"b","text":"$\\frac{1}{4}$"},{"key":"c","text":"$1$"},{"key":"d","text":"$4$"}]$j$::jsonb, 'engine:HM1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 1) and not exists (select 1 from questions x where x.body = $j$$\lim_{x \to 0} \frac{\tan 4x}{x}$ = কত?$j$ and x.source_note = 'engine:HM1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$প্রমিত সীমা: sinx/x → 1, (eˣ − 1)/x → 1, (1 − cosx)/x² → ½।
= $4$।

অন্যগুলো কেন নয়:
- **ক:** আবার হিসাব করো।
- **খ:** অনির্ণেয় আকার সরলীকরণ করো।
- **গ:** sin x/x → 1 সূত্রে কোণ মিলিয়ে নাও।

> x → ∞ এ সর্বোচ্চ ঘাতের সহগের অনুপাত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\lim_{x \to 0} \frac{e^{x} - 1}{x}$ = কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$0$"},{"key":"b","text":"$1$"},{"key":"c","text":"$e$"},{"key":"d","text":"$\\infty$"}]$j$::jsonb, 'engine:HM1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 1) and not exists (select 1 from questions x where x.body = $j$$\lim_{x \to 0} \frac{e^{x} - 1}{x}$ = কত?$j$ and x.source_note = 'engine:HM1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$প্রমিত সীমা: sinx/x → 1, (eˣ − 1)/x → 1, (1 − cosx)/x² → ½।
= $1$।

অন্যগুলো কেন নয়:
- **ক:** sin x/x → 1 সূত্রে কোণ মিলিয়ে নাও।
- **গ:** অনির্ণেয় আকার সরলীকরণ করো।
- **ঘ:** আবার হিসাব করো।

> x → ∞ এ সর্বোচ্চ ঘাতের সহগের অনুপাত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\lim_{x \to \infty} \frac{3x^2 + 2}{x^2 - 5}$ = কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{2}{5}$"},{"key":"b","text":"$1$"},{"key":"c","text":"$3$"},{"key":"d","text":"$\\infty$"}]$j$::jsonb, 'engine:HM1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 1) and not exists (select 1 from questions x where x.body = $j$$\lim_{x \to \infty} \frac{3x^2 + 2}{x^2 - 5}$ = কত?$j$ and x.source_note = 'engine:HM1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্রমিত সীমা: sinx/x → 1, (eˣ − 1)/x → 1, (1 − cosx)/x² → ½।
= $3$।

অন্যগুলো কেন নয়:
- **ক:** অনির্ণেয় আকার সরলীকরণ করো।
- **খ:** sin x/x → 1 সূত্রে কোণ মিলিয়ে নাও।
- **ঘ:** আবার হিসাব করো।

> x → ∞ এ সর্বোচ্চ ঘাতের সহগের অনুপাত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\lim_{x \to \infty} \frac{3x^2 + 2}{x^2 - 5}$ = কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\infty$"},{"key":"b","text":"$1$"},{"key":"c","text":"$3$"},{"key":"d","text":"$-\\frac{2}{5}$"}]$j$::jsonb, 'engine:HM1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 1) and not exists (select 1 from questions x where x.body = $j$$\lim_{x \to \infty} \frac{3x^2 + 2}{x^2 - 5}$ = কত?$j$ and x.source_note = 'engine:HM1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্রমিত সীমা: sinx/x → 1, (eˣ − 1)/x → 1, (1 − cosx)/x² → ½।
= $3$।

অন্যগুলো কেন নয়:
- **ক:** আবার হিসাব করো।
- **খ:** sin x/x → 1 সূত্রে কোণ মিলিয়ে নাও।
- **ঘ:** অনির্ণেয় আকার সরলীকরণ করো।

> x → ∞ এ সর্বোচ্চ ঘাতের সহগের অনুপাত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\lim_{x \to 0} \frac{\sin 5x}{\sin 2x}$ = কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{2}{5}$"},{"key":"b","text":"$1$"},{"key":"c","text":"$\\frac{5}{2}$"},{"key":"d","text":"$0$"}]$j$::jsonb, 'engine:HM1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 1) and not exists (select 1 from questions x where x.body = $j$$\lim_{x \to 0} \frac{\sin 5x}{\sin 2x}$ = কত?$j$ and x.source_note = 'engine:HM1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্রমিত সীমা: sinx/x → 1, (eˣ − 1)/x → 1, (1 − cosx)/x² → ½।
= $\frac{5}{2}$।

অন্যগুলো কেন নয়:
- **ক:** অনির্ণেয় আকার সরলীকরণ করো।
- **খ:** sin x/x → 1 সূত্রে কোণ মিলিয়ে নাও।
- **ঘ:** আবার হিসাব করো।

> x → ∞ এ সর্বোচ্চ ঘাতের সহগের অনুপাত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\lim_{x \to 0} \frac{1 - \cos x}{x^2}$ = কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$2$"},{"key":"b","text":"$0$"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"$1$"}]$j$::jsonb, 'engine:HM1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 1) and not exists (select 1 from questions x where x.body = $j$$\lim_{x \to 0} \frac{1 - \cos x}{x^2}$ = কত?$j$ and x.source_note = 'engine:HM1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্রমিত সীমা: sinx/x → 1, (eˣ − 1)/x → 1, (1 − cosx)/x² → ½।
= $\frac{1}{2}$।

অন্যগুলো কেন নয়:
- **ক:** আবার হিসাব করো।
- **খ:** sin x/x → 1 সূত্রে কোণ মিলিয়ে নাও।
- **ঘ:** অনির্ণেয় আকার সরলীকরণ করো।

> x → ∞ এ সর্বোচ্চ ঘাতের সহগের অনুপাত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\lim_{x \to 0} \frac{\tan 4x}{x}$ = কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$1$"},{"key":"b","text":"$4$"},{"key":"c","text":"$0$"},{"key":"d","text":"$\\frac{1}{4}$"}]$j$::jsonb, 'engine:HM1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 1) and not exists (select 1 from questions x where x.body = $j$$\lim_{x \to 0} \frac{\tan 4x}{x}$ = কত?$j$ and x.source_note = 'engine:HM1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$প্রমিত সীমা: sinx/x → 1, (eˣ − 1)/x → 1, (1 − cosx)/x² → ½।
= $4$।

অন্যগুলো কেন নয়:
- **ক:** sin x/x → 1 সূত্রে কোণ মিলিয়ে নাও।
- **গ:** আবার হিসাব করো।
- **ঘ:** অনির্ণেয় আকার সরলীকরণ করো।

> x → ∞ এ সর্বোচ্চ ঘাতের সহগের অনুপাত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\lim_{x \to 0} \frac{\sin 5x}{\sin 2x}$ = কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$1$"},{"key":"b","text":"$0$"},{"key":"c","text":"$\\frac{2}{5}$"},{"key":"d","text":"$\\frac{5}{2}$"}]$j$::jsonb, 'engine:HM1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 1) and not exists (select 1 from questions x where x.body = $j$$\lim_{x \to 0} \frac{\sin 5x}{\sin 2x}$ = কত?$j$ and x.source_note = 'engine:HM1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$প্রমিত সীমা: sinx/x → 1, (eˣ − 1)/x → 1, (1 − cosx)/x² → ½।
= $\frac{5}{2}$।

অন্যগুলো কেন নয়:
- **ক:** sin x/x → 1 সূত্রে কোণ মিলিয়ে নাও।
- **খ:** আবার হিসাব করো।
- **গ:** অনির্ণেয় আকার সরলীকরণ করো।

> x → ∞ এ সর্বোচ্চ ঘাতের সহগের অনুপাত।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.9.6.t001', pg_temp.tid('hmath1', 9, 6), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.9.6.t001","topic":6,"level":2,"vars":{"a":{"set":[1,2,3]},"b":{"set":[-1,-2,1,3]},"x":{"set":[1,2,-1]}},"variants":[{"stems":["$y = {a}x^3 {signed(b)}x^2$ বক্ররেখার x = {x} বিন্দুতে স্পর্শকের ঢাল কত?"],"answer":"3*a*x*x + 2*b*x","format":"int","positive":false,"distractors":[{"expr":"a*x*x*x + b*x*x","why":"এটা y এর মান; dy/dx নাও।"},{"expr":"3*a*x + 2*b","why":"ঘাত কমাও কিন্তু x বসাও সঠিকভাবে।"},{"expr":"3*a*x*x + b*x","why":"x² এর অন্তরজ 2x।"}],"solution":["$\\frac{dy}{dx} = {=3*a}x^2 {signed(2*b)}x$।","x = {x} এ = {=3*a*x*x + 2*b*x}।"]}],"concept":["স্পর্শকের ঢাল = dy/dx; অভিলম্বের ঢাল = −1/(dy/dx)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$y = 2x^3 - 1x^2$ বক্ররেখার x = 2 বিন্দুতে স্পর্শকের ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"22"},{"key":"c","text":"12"},{"key":"d","text":"20"}]$j$::jsonb, 'engine:HM1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$$y = 2x^3 - 1x^2$ বক্ররেখার x = 2 বিন্দুতে স্পর্শকের ঢাল কত?$j$ and x.source_note = 'engine:HM1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$$\frac{dy}{dx} = 6x^2 - 2x$।
x = 2 এ = 20।

অন্যগুলো কেন নয়:
- **ক:** ঘাত কমাও কিন্তু x বসাও সঠিকভাবে।
- **খ:** x² এর অন্তরজ 2x।
- **গ:** এটা y এর মান; dy/dx নাও।

> স্পর্শকের ঢাল = dy/dx; অভিলম্বের ঢাল = −1/(dy/dx)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$y = 3x^3 + 1x^2$ বক্ররেখার x = 1 বিন্দুতে স্পর্শকের ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"11"},{"key":"c","text":"4"},{"key":"d","text":"22"}]$j$::jsonb, 'engine:HM1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$$y = 3x^3 + 1x^2$ বক্ররেখার x = 1 বিন্দুতে স্পর্শকের ঢাল কত?$j$ and x.source_note = 'engine:HM1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$\frac{dy}{dx} = 9x^2 + 2x$।
x = 1 এ = 11।

অন্যগুলো কেন নয়:
- **ক:** x² এর অন্তরজ 2x।
- **গ:** এটা y এর মান; dy/dx নাও।
- **ঘ:** A common slip value — recheck each step.

> স্পর্শকের ঢাল = dy/dx; অভিলম্বের ঢাল = −1/(dy/dx)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$y = 3x^3 - 2x^2$ বক্ররেখার x = 1 বিন্দুতে স্পর্শকের ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7"},{"key":"b","text":"10"},{"key":"c","text":"1"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$$y = 3x^3 - 2x^2$ বক্ররেখার x = 1 বিন্দুতে স্পর্শকের ঢাল কত?$j$ and x.source_note = 'engine:HM1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$$\frac{dy}{dx} = 9x^2 - 4x$।
x = 1 এ = 5।

অন্যগুলো কেন নয়:
- **ক:** x² এর অন্তরজ 2x।
- **খ:** A common slip value — recheck each step.
- **গ:** এটা y এর মান; dy/dx নাও।

> স্পর্শকের ঢাল = dy/dx; অভিলম্বের ঢাল = −1/(dy/dx)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$y = 3x^3 + 3x^2$ বক্ররেখার x = 1 বিন্দুতে স্পর্শকের ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"30"},{"key":"b","text":"6"},{"key":"c","text":"15"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:HM1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$$y = 3x^3 + 3x^2$ বক্ররেখার x = 1 বিন্দুতে স্পর্শকের ঢাল কত?$j$ and x.source_note = 'engine:HM1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$\frac{dy}{dx} = 9x^2 + 6x$।
x = 1 এ = 15।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** এটা y এর মান; dy/dx নাও।
- **ঘ:** x² এর অন্তরজ 2x।

> স্পর্শকের ঢাল = dy/dx; অভিলম্বের ঢাল = −1/(dy/dx)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$y = 1x^3 - 1x^2$ বক্ররেখার x = 1 বিন্দুতে স্পর্শকের ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"0"},{"key":"c","text":"1"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$$y = 1x^3 - 1x^2$ বক্ররেখার x = 1 বিন্দুতে স্পর্শকের ঢাল কত?$j$ and x.source_note = 'engine:HM1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$\frac{dy}{dx} = 3x^2 - 2x$।
x = 1 এ = 1।

অন্যগুলো কেন নয়:
- **ক:** x² এর অন্তরজ 2x।
- **খ:** এটা y এর মান; dy/dx নাও।
- **ঘ:** A common slip value — recheck each step.

> স্পর্শকের ঢাল = dy/dx; অভিলম্বের ঢাল = −1/(dy/dx)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$y = 3x^3 + 3x^2$ বক্ররেখার x = 1 বিন্দুতে স্পর্শকের ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"15"},{"key":"b","text":"30"},{"key":"c","text":"12"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$$y = 3x^3 + 3x^2$ বক্ররেখার x = 1 বিন্দুতে স্পর্শকের ঢাল কত?$j$ and x.source_note = 'engine:HM1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$$\frac{dy}{dx} = 9x^2 + 6x$।
x = 1 এ = 15।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** x² এর অন্তরজ 2x।
- **ঘ:** এটা y এর মান; dy/dx নাও।

> স্পর্শকের ঢাল = dy/dx; অভিলম্বের ঢাল = −1/(dy/dx)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$y = 2x^3 + 1x^2$ বক্ররেখার x = −1 বিন্দুতে স্পর্শকের ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−4"},{"key":"b","text":"4"},{"key":"c","text":"−1"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$$y = 2x^3 + 1x^2$ বক্ররেখার x = −1 বিন্দুতে স্পর্শকের ঢাল কত?$j$ and x.source_note = 'engine:HM1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$\frac{dy}{dx} = 6x^2 + 2x$।
x = −1 এ = 4।

অন্যগুলো কেন নয়:
- **ক:** ঘাত কমাও কিন্তু x বসাও সঠিকভাবে।
- **গ:** এটা y এর মান; dy/dx নাও।
- **ঘ:** x² এর অন্তরজ 2x।

> স্পর্শকের ঢাল = dy/dx; অভিলম্বের ঢাল = −1/(dy/dx)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$y = 1x^3 - 1x^2$ বক্ররেখার x = 2 বিন্দুতে স্পর্শকের ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"8"},{"key":"c","text":"4"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:HM1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$$y = 1x^3 - 1x^2$ বক্ররেখার x = 2 বিন্দুতে স্পর্শকের ঢাল কত?$j$ and x.source_note = 'engine:HM1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$\frac{dy}{dx} = 3x^2 - 2x$।
x = 2 এ = 8।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** এটা y এর মান; dy/dx নাও।
- **ঘ:** x² এর অন্তরজ 2x।

> স্পর্শকের ঢাল = dy/dx; অভিলম্বের ঢাল = −1/(dy/dx)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$y = 2x^3 - 2x^2$ বক্ররেখার x = −1 বিন্দুতে স্পর্শকের ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−4"},{"key":"b","text":"10"},{"key":"c","text":"−10"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HM1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$$y = 2x^3 - 2x^2$ বক্ররেখার x = −1 বিন্দুতে স্পর্শকের ঢাল কত?$j$ and x.source_note = 'engine:HM1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$\frac{dy}{dx} = 6x^2 - 4x$।
x = −1 এ = 10।

অন্যগুলো কেন নয়:
- **ক:** এটা y এর মান; dy/dx নাও।
- **গ:** ঘাত কমাও কিন্তু x বসাও সঠিকভাবে।
- **ঘ:** x² এর অন্তরজ 2x।

> স্পর্শকের ঢাল = dy/dx; অভিলম্বের ঢাল = −1/(dy/dx)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$y = 2x^3 - 2x^2$ বক্ররেখার x = 2 বিন্দুতে স্পর্শকের ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"32"},{"key":"b","text":"8"},{"key":"c","text":"20"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:HM1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$$y = 2x^3 - 2x^2$ বক্ররেখার x = 2 বিন্দুতে স্পর্শকের ঢাল কত?$j$ and x.source_note = 'engine:HM1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$$\frac{dy}{dx} = 6x^2 - 4x$।
x = 2 এ = 16।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** এটা y এর মান; dy/dx নাও।
- **গ:** x² এর অন্তরজ 2x।

> স্পর্শকের ঢাল = dy/dx; অভিলম্বের ঢাল = −1/(dy/dx)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.9.6.t002', pg_temp.tid('hmath1', 9, 6), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.9.6.t002","topic":6,"level":2,"vars":{"a":{"set":[2,4,6,8]},"b":{"set":[3,5,7]}},"variants":[{"stems":["$f(x) = x^2 - {a}x {signed(b)}$ এর লঘুমান কত?"],"answer":"b - a*a/4","format":"frac","positive":false,"distractors":[{"expr":"b","why":"x = a/2 এ মান বসাও।"},{"expr":"a/2","why":"এটা লঘুমানের x-বিন্দু।"},{"expr":"b + a*a/4","why":"চিহ্ন।"}],"solution":["f′(x) = 2x − {a} = 0 → x = {=a/2}; f″ = 2 > 0 → লঘু।","লঘুমান = {=(a/2)^2} − {=a*a/2} + {b} = {=b-a*a/4|frac}।"]}],"concept":["f′ = 0 ও f″ > 0 → লঘুমান; f″ < 0 → গুরুমান।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = x^2 - 6x + 3$ এর লঘুমান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−6"},{"key":"b","text":"−12"},{"key":"c","text":"3"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:HM1.9.6.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$$f(x) = x^2 - 6x + 3$ এর লঘুমান কত?$j$ and x.source_note = 'engine:HM1.9.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f′(x) = 2x − 6 = 0 → x = 3; f″ = 2 > 0 → লঘু।
লঘুমান = 9 − 18 + 3 = −6।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** x = a/2 এ মান বসাও।
- **ঘ:** চিহ্ন।

> f′ = 0 ও f″ > 0 → লঘুমান; f″ < 0 → গুরুমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = x^2 - 8x + 3$ এর লঘুমান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"19"},{"key":"c","text":"−13"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM1.9.6.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$$f(x) = x^2 - 8x + 3$ এর লঘুমান কত?$j$ and x.source_note = 'engine:HM1.9.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$f′(x) = 2x − 8 = 0 → x = 4; f″ = 2 > 0 → লঘু।
লঘুমান = 16 − 32 + 3 = −13।

অন্যগুলো কেন নয়:
- **ক:** এটা লঘুমানের x-বিন্দু।
- **খ:** চিহ্ন।
- **ঘ:** x = a/2 এ মান বসাও।

> f′ = 0 ও f″ > 0 → লঘুমান; f″ < 0 → গুরুমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = x^2 - 2x + 7$ এর লঘুমান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"6"},{"key":"c","text":"7"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM1.9.6.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$$f(x) = x^2 - 2x + 7$ এর লঘুমান কত?$j$ and x.source_note = 'engine:HM1.9.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$f′(x) = 2x − 2 = 0 → x = 1; f″ = 2 > 0 → লঘু।
লঘুমান = 1 − 2 + 7 = 6।

অন্যগুলো কেন নয়:
- **ক:** চিহ্ন।
- **গ:** x = a/2 এ মান বসাও।
- **ঘ:** এটা লঘুমানের x-বিন্দু।

> f′ = 0 ও f″ > 0 → লঘুমান; f″ < 0 → গুরুমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = x^2 - 6x + 7$ এর লঘুমান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7"},{"key":"b","text":"16"},{"key":"c","text":"3"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:HM1.9.6.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$$f(x) = x^2 - 6x + 7$ এর লঘুমান কত?$j$ and x.source_note = 'engine:HM1.9.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$f′(x) = 2x − 6 = 0 → x = 3; f″ = 2 > 0 → লঘু।
লঘুমান = 9 − 18 + 7 = −2।

অন্যগুলো কেন নয়:
- **ক:** x = a/2 এ মান বসাও।
- **খ:** চিহ্ন।
- **গ:** এটা লঘুমানের x-বিন্দু।

> f′ = 0 ও f″ > 0 → লঘুমান; f″ < 0 → গুরুমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = x^2 - 8x + 5$ এর লঘুমান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"4"},{"key":"c","text":"21"},{"key":"d","text":"−11"}]$j$::jsonb, 'engine:HM1.9.6.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$$f(x) = x^2 - 8x + 5$ এর লঘুমান কত?$j$ and x.source_note = 'engine:HM1.9.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$f′(x) = 2x − 8 = 0 → x = 4; f″ = 2 > 0 → লঘু।
লঘুমান = 16 − 32 + 5 = −11।

অন্যগুলো কেন নয়:
- **ক:** x = a/2 এ মান বসাও।
- **খ:** এটা লঘুমানের x-বিন্দু।
- **গ:** চিহ্ন।

> f′ = 0 ও f″ > 0 → লঘুমান; f″ < 0 → গুরুমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = x^2 - 4x + 7$ এর লঘুমান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"11"},{"key":"c","text":"7"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM1.9.6.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$$f(x) = x^2 - 4x + 7$ এর লঘুমান কত?$j$ and x.source_note = 'engine:HM1.9.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$f′(x) = 2x − 4 = 0 → x = 2; f″ = 2 > 0 → লঘু।
লঘুমান = 4 − 8 + 7 = 3।

অন্যগুলো কেন নয়:
- **ক:** এটা লঘুমানের x-বিন্দু।
- **খ:** চিহ্ন।
- **গ:** x = a/2 এ মান বসাও।

> f′ = 0 ও f″ > 0 → লঘুমান; f″ < 0 → গুরুমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = x^2 - 4x + 7$ এর লঘুমান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"2"},{"key":"c","text":"7"},{"key":"d","text":"11"}]$j$::jsonb, 'engine:HM1.9.6.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$$f(x) = x^2 - 4x + 7$ এর লঘুমান কত?$j$ and x.source_note = 'engine:HM1.9.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f′(x) = 2x − 4 = 0 → x = 2; f″ = 2 > 0 → লঘু।
লঘুমান = 4 − 8 + 7 = 3।

অন্যগুলো কেন নয়:
- **খ:** এটা লঘুমানের x-বিন্দু।
- **গ:** x = a/2 এ মান বসাও।
- **ঘ:** চিহ্ন।

> f′ = 0 ও f″ > 0 → লঘুমান; f″ < 0 → গুরুমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = x^2 - 4x + 3$ এর লঘুমান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−1"},{"key":"b","text":"2"},{"key":"c","text":"7"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM1.9.6.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$$f(x) = x^2 - 4x + 3$ এর লঘুমান কত?$j$ and x.source_note = 'engine:HM1.9.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f′(x) = 2x − 4 = 0 → x = 2; f″ = 2 > 0 → লঘু।
লঘুমান = 4 − 8 + 3 = −1।

অন্যগুলো কেন নয়:
- **খ:** এটা লঘুমানের x-বিন্দু।
- **গ:** চিহ্ন।
- **ঘ:** x = a/2 এ মান বসাও।

> f′ = 0 ও f″ > 0 → লঘুমান; f″ < 0 → গুরুমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = x^2 - 2x + 3$ এর লঘুমান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"4"},{"key":"c","text":"3"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM1.9.6.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$$f(x) = x^2 - 2x + 3$ এর লঘুমান কত?$j$ and x.source_note = 'engine:HM1.9.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f′(x) = 2x − 2 = 0 → x = 1; f″ = 2 > 0 → লঘু।
লঘুমান = 1 − 2 + 3 = 2।

অন্যগুলো কেন নয়:
- **খ:** চিহ্ন।
- **গ:** x = a/2 এ মান বসাও।
- **ঘ:** এটা লঘুমানের x-বিন্দু।

> f′ = 0 ও f″ > 0 → লঘুমান; f″ < 0 → গুরুমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = x^2 - 2x + 3$ এর লঘুমান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"2"},{"key":"c","text":"4"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM1.9.6.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$$f(x) = x^2 - 2x + 3$ এর লঘুমান কত?$j$ and x.source_note = 'engine:HM1.9.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$f′(x) = 2x − 2 = 0 → x = 1; f″ = 2 > 0 → লঘু।
লঘুমান = 1 − 2 + 3 = 2।

অন্যগুলো কেন নয়:
- **ক:** এটা লঘুমানের x-বিন্দু।
- **গ:** চিহ্ন।
- **ঘ:** x = a/2 এ মান বসাও।

> f′ = 0 ও f″ > 0 → লঘুমান; f″ < 0 → গুরুমান।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.9.5.t001', pg_temp.tid('hmath1', 9, 5), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.9.5.t001","topic":5,"level":2,"vars":{"n":{"set":[3,4,5]},"a":{"set":[2,3]}},"variants":[{"stems":["y = xⁿ হলে $\\frac{d^2y}{dx^2}$ এর মান x = {a} বিন্দুতে কত? (n = {n})"],"answer":"n*(n-1)*a^(n-2)","format":"int","positive":true,"distractors":[{"expr":"n*a^(n-1)","why":"এটা প্রথম অন্তরজ।"},{"expr":"n*(n-1)*a^(n-1)","why":"ঘাত দুবার কমে।"},{"expr":"(n-1)*a^(n-2)","why":"n গুণ বাকি।"}],"solution":["y′ = n xⁿ⁻¹, y″ = n(n − 1) xⁿ⁻²।","= {n} × {=n-1} × {a} এর ঘাত {=n-2} = {=n*(n-1)*a^(n-2)}।"]}],"concept":["পর্যায়ক্রমিক অন্তরজ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = xⁿ হলে $\frac{d^2y}{dx^2}$ এর মান x = 3 বিন্দুতে কত? (n = 3)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"27"},{"key":"b","text":"54"},{"key":"c","text":"18"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 5) and not exists (select 1 from questions x where x.body = $j$y = xⁿ হলে $\frac{d^2y}{dx^2}$ এর মান x = 3 বিন্দুতে কত? (n = 3)$j$ and x.source_note = 'engine:HM1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$y′ = n xⁿ⁻¹, y″ = n(n − 1) xⁿ⁻²।
= 3 × 2 × 3 এর ঘাত 1 = 18।

অন্যগুলো কেন নয়:
- **ক:** এটা প্রথম অন্তরজ।
- **খ:** ঘাত দুবার কমে।
- **ঘ:** n গুণ বাকি।

> পর্যায়ক্রমিক অন্তরজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = xⁿ হলে $\frac{d^2y}{dx^2}$ এর মান x = 2 বিন্দুতে কত? (n = 3)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"12"},{"key":"c","text":"6"},{"key":"d","text":"24"}]$j$::jsonb, 'engine:HM1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 5) and not exists (select 1 from questions x where x.body = $j$y = xⁿ হলে $\frac{d^2y}{dx^2}$ এর মান x = 2 বিন্দুতে কত? (n = 3)$j$ and x.source_note = 'engine:HM1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$y′ = n xⁿ⁻¹, y″ = n(n − 1) xⁿ⁻²।
= 3 × 2 × 2 এর ঘাত 1 = 12।

অন্যগুলো কেন নয়:
- **ক:** n গুণ বাকি।
- **গ:** A common slip value — recheck each step.
- **ঘ:** ঘাত দুবার কমে।

> পর্যায়ক্রমিক অন্তরজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = xⁿ হলে $\frac{d^2y}{dx^2}$ এর মান x = 3 বিন্দুতে কত? (n = 4)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"324"},{"key":"b","text":"27"},{"key":"c","text":"108"},{"key":"d","text":"216"}]$j$::jsonb, 'engine:HM1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 5) and not exists (select 1 from questions x where x.body = $j$y = xⁿ হলে $\frac{d^2y}{dx^2}$ এর মান x = 3 বিন্দুতে কত? (n = 4)$j$ and x.source_note = 'engine:HM1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$y′ = n xⁿ⁻¹, y″ = n(n − 1) xⁿ⁻²।
= 4 × 3 × 3 এর ঘাত 2 = 108।

অন্যগুলো কেন নয়:
- **ক:** ঘাত দুবার কমে।
- **খ:** n গুণ বাকি।
- **ঘ:** A common slip value — recheck each step.

> পর্যায়ক্রমিক অন্তরজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = xⁿ হলে $\frac{d^2y}{dx^2}$ এর মান x = 3 বিন্দুতে কত? (n = 4)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"216"},{"key":"b","text":"324"},{"key":"c","text":"27"},{"key":"d","text":"108"}]$j$::jsonb, 'engine:HM1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 5) and not exists (select 1 from questions x where x.body = $j$y = xⁿ হলে $\frac{d^2y}{dx^2}$ এর মান x = 3 বিন্দুতে কত? (n = 4)$j$ and x.source_note = 'engine:HM1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$y′ = n xⁿ⁻¹, y″ = n(n − 1) xⁿ⁻²।
= 4 × 3 × 3 এর ঘাত 2 = 108।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** ঘাত দুবার কমে।
- **গ:** n গুণ বাকি।

> পর্যায়ক্রমিক অন্তরজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = xⁿ হলে $\frac{d^2y}{dx^2}$ এর মান x = 2 বিন্দুতে কত? (n = 5)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"80"},{"key":"b","text":"320"},{"key":"c","text":"32"},{"key":"d","text":"160"}]$j$::jsonb, 'engine:HM1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 5) and not exists (select 1 from questions x where x.body = $j$y = xⁿ হলে $\frac{d^2y}{dx^2}$ এর মান x = 2 বিন্দুতে কত? (n = 5)$j$ and x.source_note = 'engine:HM1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$y′ = n xⁿ⁻¹, y″ = n(n − 1) xⁿ⁻²।
= 5 × 4 × 2 এর ঘাত 3 = 160।

অন্যগুলো কেন নয়:
- **ক:** এটা প্রথম অন্তরজ।
- **খ:** ঘাত দুবার কমে।
- **গ:** n গুণ বাকি।

> পর্যায়ক্রমিক অন্তরজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = xⁿ হলে $\frac{d^2y}{dx^2}$ এর মান x = 3 বিন্দুতে কত? (n = 5)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1620"},{"key":"b","text":"405"},{"key":"c","text":"540"},{"key":"d","text":"108"}]$j$::jsonb, 'engine:HM1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 5) and not exists (select 1 from questions x where x.body = $j$y = xⁿ হলে $\frac{d^2y}{dx^2}$ এর মান x = 3 বিন্দুতে কত? (n = 5)$j$ and x.source_note = 'engine:HM1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$y′ = n xⁿ⁻¹, y″ = n(n − 1) xⁿ⁻²।
= 5 × 4 × 3 এর ঘাত 3 = 540।

অন্যগুলো কেন নয়:
- **ক:** ঘাত দুবার কমে।
- **খ:** এটা প্রথম অন্তরজ।
- **ঘ:** n গুণ বাকি।

> পর্যায়ক্রমিক অন্তরজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = xⁿ হলে $\frac{d^2y}{dx^2}$ এর মান x = 2 বিন্দুতে কত? (n = 4)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"48"},{"key":"b","text":"32"},{"key":"c","text":"12"},{"key":"d","text":"96"}]$j$::jsonb, 'engine:HM1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 5) and not exists (select 1 from questions x where x.body = $j$y = xⁿ হলে $\frac{d^2y}{dx^2}$ এর মান x = 2 বিন্দুতে কত? (n = 4)$j$ and x.source_note = 'engine:HM1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$y′ = n xⁿ⁻¹, y″ = n(n − 1) xⁿ⁻²।
= 4 × 3 × 2 এর ঘাত 2 = 48।

অন্যগুলো কেন নয়:
- **খ:** এটা প্রথম অন্তরজ।
- **গ:** n গুণ বাকি।
- **ঘ:** ঘাত দুবার কমে।

> পর্যায়ক্রমিক অন্তরজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = xⁿ হলে $\frac{d^2y}{dx^2}$ এর মান x = 3 বিন্দুতে কত? (n = 5)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1620"},{"key":"b","text":"405"},{"key":"c","text":"108"},{"key":"d","text":"540"}]$j$::jsonb, 'engine:HM1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 5) and not exists (select 1 from questions x where x.body = $j$y = xⁿ হলে $\frac{d^2y}{dx^2}$ এর মান x = 3 বিন্দুতে কত? (n = 5)$j$ and x.source_note = 'engine:HM1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$y′ = n xⁿ⁻¹, y″ = n(n − 1) xⁿ⁻²।
= 5 × 4 × 3 এর ঘাত 3 = 540।

অন্যগুলো কেন নয়:
- **ক:** ঘাত দুবার কমে।
- **খ:** এটা প্রথম অন্তরজ।
- **গ:** n গুণ বাকি।

> পর্যায়ক্রমিক অন্তরজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = xⁿ হলে $\frac{d^2y}{dx^2}$ এর মান x = 3 বিন্দুতে কত? (n = 4)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"216"},{"key":"b","text":"27"},{"key":"c","text":"324"},{"key":"d","text":"108"}]$j$::jsonb, 'engine:HM1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 5) and not exists (select 1 from questions x where x.body = $j$y = xⁿ হলে $\frac{d^2y}{dx^2}$ এর মান x = 3 বিন্দুতে কত? (n = 4)$j$ and x.source_note = 'engine:HM1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$y′ = n xⁿ⁻¹, y″ = n(n − 1) xⁿ⁻²।
= 4 × 3 × 3 এর ঘাত 2 = 108।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** n গুণ বাকি।
- **গ:** ঘাত দুবার কমে।

> পর্যায়ক্রমিক অন্তরজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = xⁿ হলে $\frac{d^2y}{dx^2}$ এর মান x = 3 বিন্দুতে কত? (n = 5)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"540"},{"key":"b","text":"405"},{"key":"c","text":"108"},{"key":"d","text":"1620"}]$j$::jsonb, 'engine:HM1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 5) and not exists (select 1 from questions x where x.body = $j$y = xⁿ হলে $\frac{d^2y}{dx^2}$ এর মান x = 3 বিন্দুতে কত? (n = 5)$j$ and x.source_note = 'engine:HM1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$y′ = n xⁿ⁻¹, y″ = n(n − 1) xⁿ⁻²।
= 5 × 4 × 3 এর ঘাত 3 = 540।

অন্যগুলো কেন নয়:
- **খ:** এটা প্রথম অন্তরজ।
- **গ:** n গুণ বাকি।
- **ঘ:** ঘাত দুবার কমে।

> পর্যায়ক্রমিক অন্তরজ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.9.3.p001', pg_temp.tid('hmath1', 9, 3), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HM1.9.3.p001","topic":3,"level":2,"stems":{"pick_true":["অন্তরীকরণ সম্পর্কে কোনটি সঠিক?"],"pick_false":["অন্তরীকরণ সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"$\\frac{d}{dx}(uv) = u\\frac{dv}{dx} + v\\frac{du}{dx}$","why":"গুণের নিয়ম।"},{"text":"ধ্রুবকের অন্তরজ শূন্য।","why":"পরিবর্তন নেই।"},{"text":"$\\frac{d}{dx}(e^x) = e^x$","why":"প্রমিত।"},{"text":"অন্তরীকরণযোগ্য ফাংশন অবিচ্ছিন্ন।","why":"অন্তরজ থাকলে অবিচ্ছিন্নতা নিশ্চিত।"}],"false":[{"text":"$\\frac{d}{dx}(uv) = \\frac{du}{dx}\\cdot\\frac{dv}{dx}$","why":"গুণের নিয়ম ভুল।"},{"text":"অবিচ্ছিন্ন ফাংশন সর্বদা অন্তরীকরণযোগ্য।","why":"|x| এ x = 0।"},{"text":"$\\frac{d}{dx}(\\cos x) = \\sin x$","why":"−sin x।"},{"text":"$\\frac{d}{dx}(\\ln x) = \\ln x$","why":"1/x।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অন্তরীকরণ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ধ্রুবকের অন্তরজ শূন্য।"},{"key":"b","text":"$\\frac{d}{dx}(\\cos x) = \\sin x$"},{"key":"c","text":"$\\frac{d}{dx}(uv) = \\frac{du}{dx}\\cdot\\frac{dv}{dx}$"},{"key":"d","text":"অবিচ্ছিন্ন ফাংশন সর্বদা অন্তরীকরণযোগ্য।"}]$j$::jsonb, 'engine:HM1.9.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 3) and not exists (select 1 from questions x where x.body = $j$অন্তরীকরণ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.9.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: পরিবর্তন নেই।

অন্যগুলো কেন নয়:
- **খ:** False: −sin x।
- **গ:** False: গুণের নিয়ম ভুল।
- **ঘ:** False: |x| এ x = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অন্তরীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{d}{dx}(e^x) = e^x$"},{"key":"b","text":"$\\frac{d}{dx}(\\ln x) = \\ln x$"},{"key":"c","text":"ধ্রুবকের অন্তরজ শূন্য।"},{"key":"d","text":"অন্তরীকরণযোগ্য ফাংশন অবিচ্ছিন্ন।"}]$j$::jsonb, 'engine:HM1.9.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 3) and not exists (select 1 from questions x where x.body = $j$অন্তরীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.9.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: 1/x।

অন্যগুলো কেন নয়:
- **ক:** True: প্রমিত।
- **গ:** True: পরিবর্তন নেই।
- **ঘ:** True: অন্তরজ থাকলে অবিচ্ছিন্নতা নিশ্চিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অন্তরীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{d}{dx}(uv) = u\\frac{dv}{dx} + v\\frac{du}{dx}$"},{"key":"b","text":"অন্তরীকরণযোগ্য ফাংশন অবিচ্ছিন্ন।"},{"key":"c","text":"ধ্রুবকের অন্তরজ শূন্য।"},{"key":"d","text":"$\\frac{d}{dx}(\\cos x) = \\sin x$"}]$j$::jsonb, 'engine:HM1.9.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 3) and not exists (select 1 from questions x where x.body = $j$অন্তরীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.9.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: −sin x।

অন্যগুলো কেন নয়:
- **ক:** True: গুণের নিয়ম।
- **খ:** True: অন্তরজ থাকলে অবিচ্ছিন্নতা নিশ্চিত।
- **গ:** True: পরিবর্তন নেই।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অন্তরীকরণ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{d}{dx}(uv) = \\frac{du}{dx}\\cdot\\frac{dv}{dx}$"},{"key":"b","text":"$\\frac{d}{dx}(e^x) = e^x$"},{"key":"c","text":"$\\frac{d}{dx}(\\cos x) = \\sin x$"},{"key":"d","text":"$\\frac{d}{dx}(\\ln x) = \\ln x$"}]$j$::jsonb, 'engine:HM1.9.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 3) and not exists (select 1 from questions x where x.body = $j$অন্তরীকরণ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.9.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: প্রমিত।

অন্যগুলো কেন নয়:
- **ক:** False: গুণের নিয়ম ভুল।
- **গ:** False: −sin x।
- **ঘ:** False: 1/x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অন্তরীকরণ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ধ্রুবকের অন্তরজ শূন্য।"},{"key":"b","text":"অবিচ্ছিন্ন ফাংশন সর্বদা অন্তরীকরণযোগ্য।"},{"key":"c","text":"$\\frac{d}{dx}(uv) = \\frac{du}{dx}\\cdot\\frac{dv}{dx}$"},{"key":"d","text":"$\\frac{d}{dx}(\\ln x) = \\ln x$"}]$j$::jsonb, 'engine:HM1.9.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 3) and not exists (select 1 from questions x where x.body = $j$অন্তরীকরণ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.9.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: পরিবর্তন নেই।

অন্যগুলো কেন নয়:
- **খ:** False: |x| এ x = 0।
- **গ:** False: গুণের নিয়ম ভুল।
- **ঘ:** False: 1/x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অন্তরীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"অন্তরীকরণযোগ্য ফাংশন অবিচ্ছিন্ন।"},{"key":"b","text":"$\\frac{d}{dx}(e^x) = e^x$"},{"key":"c","text":"ধ্রুবকের অন্তরজ শূন্য।"},{"key":"d","text":"$\\frac{d}{dx}(uv) = \\frac{du}{dx}\\cdot\\frac{dv}{dx}$"}]$j$::jsonb, 'engine:HM1.9.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 3) and not exists (select 1 from questions x where x.body = $j$অন্তরীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.9.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: গুণের নিয়ম ভুল।

অন্যগুলো কেন নয়:
- **ক:** True: অন্তরজ থাকলে অবিচ্ছিন্নতা নিশ্চিত।
- **খ:** True: প্রমিত।
- **গ:** True: পরিবর্তন নেই।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অন্তরীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{d}{dx}(e^x) = e^x$"},{"key":"b","text":"অন্তরীকরণযোগ্য ফাংশন অবিচ্ছিন্ন।"},{"key":"c","text":"$\\frac{d}{dx}(\\cos x) = \\sin x$"},{"key":"d","text":"$\\frac{d}{dx}(uv) = u\\frac{dv}{dx} + v\\frac{du}{dx}$"}]$j$::jsonb, 'engine:HM1.9.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 3) and not exists (select 1 from questions x where x.body = $j$অন্তরীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.9.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: −sin x।

অন্যগুলো কেন নয়:
- **ক:** True: প্রমিত।
- **খ:** True: অন্তরজ থাকলে অবিচ্ছিন্নতা নিশ্চিত।
- **ঘ:** True: গুণের নিয়ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অন্তরীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{d}{dx}(\\ln x) = \\ln x$"},{"key":"b","text":"$\\frac{d}{dx}(uv) = u\\frac{dv}{dx} + v\\frac{du}{dx}$"},{"key":"c","text":"ধ্রুবকের অন্তরজ শূন্য।"},{"key":"d","text":"অন্তরীকরণযোগ্য ফাংশন অবিচ্ছিন্ন।"}]$j$::jsonb, 'engine:HM1.9.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 3) and not exists (select 1 from questions x where x.body = $j$অন্তরীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.9.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: 1/x।

অন্যগুলো কেন নয়:
- **খ:** True: গুণের নিয়ম।
- **গ:** True: পরিবর্তন নেই।
- **ঘ:** True: অন্তরজ থাকলে অবিচ্ছিন্নতা নিশ্চিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অন্তরীকরণ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"অবিচ্ছিন্ন ফাংশন সর্বদা অন্তরীকরণযোগ্য।"},{"key":"b","text":"$\\frac{d}{dx}(uv) = \\frac{du}{dx}\\cdot\\frac{dv}{dx}$"},{"key":"c","text":"ধ্রুবকের অন্তরজ শূন্য।"},{"key":"d","text":"$\\frac{d}{dx}(\\ln x) = \\ln x$"}]$j$::jsonb, 'engine:HM1.9.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 3) and not exists (select 1 from questions x where x.body = $j$অন্তরীকরণ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.9.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: পরিবর্তন নেই।

অন্যগুলো কেন নয়:
- **ক:** False: |x| এ x = 0।
- **খ:** False: গুণের নিয়ম ভুল।
- **ঘ:** False: 1/x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অন্তরীকরণ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{d}{dx}(\\ln x) = \\ln x$"},{"key":"b","text":"$\\frac{d}{dx}(uv) = \\frac{du}{dx}\\cdot\\frac{dv}{dx}$"},{"key":"c","text":"$\\frac{d}{dx}(uv) = u\\frac{dv}{dx} + v\\frac{du}{dx}$"},{"key":"d","text":"অবিচ্ছিন্ন ফাংশন সর্বদা অন্তরীকরণযোগ্য।"}]$j$::jsonb, 'engine:HM1.9.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 3) and not exists (select 1 from questions x where x.body = $j$অন্তরীকরণ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.9.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: গুণের নিয়ম।

অন্যগুলো কেন নয়:
- **ক:** False: 1/x।
- **খ:** False: গুণের নিয়ম ভুল।
- **ঘ:** False: |x| এ x = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অন্তরীকরণ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{d}{dx}(e^x) = e^x$"},{"key":"b","text":"অবিচ্ছিন্ন ফাংশন সর্বদা অন্তরীকরণযোগ্য।"},{"key":"c","text":"$\\frac{d}{dx}(\\ln x) = \\ln x$"},{"key":"d","text":"$\\frac{d}{dx}(uv) = \\frac{du}{dx}\\cdot\\frac{dv}{dx}$"}]$j$::jsonb, 'engine:HM1.9.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 3) and not exists (select 1 from questions x where x.body = $j$অন্তরীকরণ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.9.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: প্রমিত।

অন্যগুলো কেন নয়:
- **খ:** False: |x| এ x = 0।
- **গ:** False: 1/x।
- **ঘ:** False: গুণের নিয়ম ভুল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অন্তরীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ধ্রুবকের অন্তরজ শূন্য।"},{"key":"b","text":"$\\frac{d}{dx}(e^x) = e^x$"},{"key":"c","text":"অবিচ্ছিন্ন ফাংশন সর্বদা অন্তরীকরণযোগ্য।"},{"key":"d","text":"অন্তরীকরণযোগ্য ফাংশন অবিচ্ছিন্ন।"}]$j$::jsonb, 'engine:HM1.9.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 3) and not exists (select 1 from questions x where x.body = $j$অন্তরীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.9.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: |x| এ x = 0।

অন্যগুলো কেন নয়:
- **ক:** True: পরিবর্তন নেই।
- **খ:** True: প্রমিত।
- **ঘ:** True: অন্তরজ থাকলে অবিচ্ছিন্নতা নিশ্চিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অন্তরীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ধ্রুবকের অন্তরজ শূন্য।"},{"key":"b","text":"অবিচ্ছিন্ন ফাংশন সর্বদা অন্তরীকরণযোগ্য।"},{"key":"c","text":"অন্তরীকরণযোগ্য ফাংশন অবিচ্ছিন্ন।"},{"key":"d","text":"$\\frac{d}{dx}(uv) = u\\frac{dv}{dx} + v\\frac{du}{dx}$"}]$j$::jsonb, 'engine:HM1.9.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 3) and not exists (select 1 from questions x where x.body = $j$অন্তরীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.9.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: |x| এ x = 0।

অন্যগুলো কেন নয়:
- **ক:** True: পরিবর্তন নেই।
- **গ:** True: অন্তরজ থাকলে অবিচ্ছিন্নতা নিশ্চিত।
- **ঘ:** True: গুণের নিয়ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অন্তরীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{d}{dx}(\\ln x) = \\ln x$"},{"key":"b","text":"$\\frac{d}{dx}(uv) = u\\frac{dv}{dx} + v\\frac{du}{dx}$"},{"key":"c","text":"$\\frac{d}{dx}(e^x) = e^x$"},{"key":"d","text":"অন্তরীকরণযোগ্য ফাংশন অবিচ্ছিন্ন।"}]$j$::jsonb, 'engine:HM1.9.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 3) and not exists (select 1 from questions x where x.body = $j$অন্তরীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.9.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: 1/x।

অন্যগুলো কেন নয়:
- **খ:** True: গুণের নিয়ম।
- **গ:** True: প্রমিত।
- **ঘ:** True: অন্তরজ থাকলে অবিচ্ছিন্নতা নিশ্চিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অন্তরীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ধ্রুবকের অন্তরজ শূন্য।"},{"key":"b","text":"অন্তরীকরণযোগ্য ফাংশন অবিচ্ছিন্ন।"},{"key":"c","text":"$\\frac{d}{dx}(uv) = \\frac{du}{dx}\\cdot\\frac{dv}{dx}$"},{"key":"d","text":"$\\frac{d}{dx}(e^x) = e^x$"}]$j$::jsonb, 'engine:HM1.9.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 3) and not exists (select 1 from questions x where x.body = $j$অন্তরীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.9.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: গুণের নিয়ম ভুল।

অন্যগুলো কেন নয়:
- **ক:** True: পরিবর্তন নেই।
- **খ:** True: অন্তরজ থাকলে অবিচ্ছিন্নতা নিশ্চিত।
- **ঘ:** True: প্রমিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অন্তরীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{d}{dx}(uv) = \\frac{du}{dx}\\cdot\\frac{dv}{dx}$"},{"key":"b","text":"অন্তরীকরণযোগ্য ফাংশন অবিচ্ছিন্ন।"},{"key":"c","text":"$\\frac{d}{dx}(e^x) = e^x$"},{"key":"d","text":"ধ্রুবকের অন্তরজ শূন্য।"}]$j$::jsonb, 'engine:HM1.9.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 3) and not exists (select 1 from questions x where x.body = $j$অন্তরীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.9.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: গুণের নিয়ম ভুল।

অন্যগুলো কেন নয়:
- **খ:** True: অন্তরজ থাকলে অবিচ্ছিন্নতা নিশ্চিত।
- **গ:** True: প্রমিত।
- **ঘ:** True: পরিবর্তন নেই।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অন্তরীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ধ্রুবকের অন্তরজ শূন্য।"},{"key":"b","text":"$\\frac{d}{dx}(uv) = u\\frac{dv}{dx} + v\\frac{du}{dx}$"},{"key":"c","text":"$\\frac{d}{dx}(\\ln x) = \\ln x$"},{"key":"d","text":"অন্তরীকরণযোগ্য ফাংশন অবিচ্ছিন্ন।"}]$j$::jsonb, 'engine:HM1.9.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 3) and not exists (select 1 from questions x where x.body = $j$অন্তরীকরণ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.9.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: 1/x।

অন্যগুলো কেন নয়:
- **ক:** True: পরিবর্তন নেই।
- **খ:** True: গুণের নিয়ম।
- **ঘ:** True: অন্তরজ থাকলে অবিচ্ছিন্নতা নিশ্চিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অন্তরীকরণ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{d}{dx}(e^x) = e^x$"},{"key":"b","text":"$\\frac{d}{dx}(\\cos x) = \\sin x$"},{"key":"c","text":"অবিচ্ছিন্ন ফাংশন সর্বদা অন্তরীকরণযোগ্য।"},{"key":"d","text":"$\\frac{d}{dx}(\\ln x) = \\ln x$"}]$j$::jsonb, 'engine:HM1.9.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 3) and not exists (select 1 from questions x where x.body = $j$অন্তরীকরণ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.9.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: প্রমিত।

অন্যগুলো কেন নয়:
- **খ:** False: −sin x।
- **গ:** False: |x| এ x = 0।
- **ঘ:** False: 1/x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অন্তরীকরণ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{d}{dx}(uv) = \\frac{du}{dx}\\cdot\\frac{dv}{dx}$"},{"key":"b","text":"$\\frac{d}{dx}(\\cos x) = \\sin x$"},{"key":"c","text":"$\\frac{d}{dx}(e^x) = e^x$"},{"key":"d","text":"অবিচ্ছিন্ন ফাংশন সর্বদা অন্তরীকরণযোগ্য।"}]$j$::jsonb, 'engine:HM1.9.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 3) and not exists (select 1 from questions x where x.body = $j$অন্তরীকরণ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.9.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: প্রমিত।

অন্যগুলো কেন নয়:
- **ক:** False: গুণের নিয়ম ভুল।
- **খ:** False: −sin x।
- **ঘ:** False: |x| এ x = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অন্তরীকরণ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{d}{dx}(e^x) = e^x$"},{"key":"b","text":"$\\frac{d}{dx}(\\ln x) = \\ln x$"},{"key":"c","text":"অবিচ্ছিন্ন ফাংশন সর্বদা অন্তরীকরণযোগ্য।"},{"key":"d","text":"$\\frac{d}{dx}(\\cos x) = \\sin x$"}]$j$::jsonb, 'engine:HM1.9.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 3) and not exists (select 1 from questions x where x.body = $j$অন্তরীকরণ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.9.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: প্রমিত।

অন্যগুলো কেন নয়:
- **খ:** False: 1/x।
- **গ:** False: |x| এ x = 0।
- **ঘ:** False: −sin x।$j$ from q;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 9, 6); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি আয়তাকার বাগানের তিন দিকে বেড়া দেওয়া হবে, চতুর্থ দিকে একটি দেয়াল আছে। মোট 100 m বেড়ার তার আছে।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি আয়তাকার বাগানের তিন দিকে বেড়া দেওয়া হবে, চতুর্থ দিকে একটি দেয়াল আছে। মোট 100 m বেড়ার তার আছে।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 9, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$গুরুমান নির্ণয়ের শর্ত লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$f′(x) = 0 এবং f″(x) < 0।$s$::text), null);
  tid := pg_temp.tid('hmath1', 9, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$দেয়ালের লম্ব দিকের দৈর্ঘ্য x হলে ক্ষেত্রফলকে x এর ফাংশন হিসেবে প্রকাশ করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$অপর দিক = 100 − 2x; A(x) = x(100 − 2x) = 100x − 2x²।$s$::text), null);
  tid := pg_temp.tid('hmath1', 9, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$ক্ষেত্রফল সর্বোচ্চ হওয়ার জন্য x এর মান নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$A′ = 100 − 4x = 0 → x = 25 m; A″ = −4 < 0 — গুরুমান।$s$::text), null);
  tid := pg_temp.tid('hmath1', 9, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$সর্বোচ্চ ক্ষেত্রফল নির্ণয় করো এবং দেয়াল না থাকলে (চার দিকে বেড়া) সর্বোচ্চ ক্ষেত্রফলের সাথে তুলনা করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$সর্বোচ্চ = 25 × 50 = 1250 m²। চার দিকে বেড়া হলে বর্গ: বাহু 25 m, ক্ষেত্রফল 625 m² — দেয়াল ব্যবহারে ক্ষেত্রফল দ্বিগুণ।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 9, 3); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$y = x² sin x এবং z = e^{2x} ln x দুটি ফাংশন।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$y = x² sin x এবং z = e^{2x} ln x দুটি ফাংশন।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 9, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$গুণফলের অন্তরীকরণ সূত্রটি লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$d(uv)/dx = u dv/dx + v du/dx।$s$::text), null);
  tid := pg_temp.tid('hmath1', 9, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$dy/dx নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$dy/dx = 2x sin x + x² cos x।$s$::text), null);
  tid := pg_temp.tid('hmath1', 9, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$dz/dx নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$dz/dx = 2e^{2x} ln x + e^{2x}/x = e^{2x}(2 ln x + 1/x)।$s$::text), null);
  tid := pg_temp.tid('hmath1', 9, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$x = π/2 বিন্দুতে y বক্ররেখার স্পর্শক ও অভিলম্বের সমীকরণ নির্ণয় করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$x = π/2 এ y = π²/4, ঢাল = 2(π/2)(1) + 0 = π। স্পর্শক: y − π²/4 = π(x − π/2) → y = πx − π²/4। অভিলম্ব: y − π²/4 = −(1/π)(x − π/2)।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 9, 5); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$x = a cos t, y = a sin t (a ধ্রুবক) একটি বক্ররেখার পরামিতিক সমীকরণ। অন্যটি অব্যক্ত সমীকরণ x² + xy + y² = 7।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$x = a cos t, y = a sin t (a ধ্রুবক) একটি বক্ররেখার পরামিতিক সমীকরণ। অন্যটি অব্যক্ত সমীকরণ x² + xy + y² = 7।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 9, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$পরামিতিক অন্তরীকরণের সূত্র লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$dy/dx = (dy/dt)/(dx/dt)।$s$::text), null);
  tid := pg_temp.tid('hmath1', 9, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$প্রথম বক্ররেখার জন্য dy/dx নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$dy/dx = (a cos t)/(−a sin t) = −cot t।$s$::text), null);
  tid := pg_temp.tid('hmath1', 9, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$দ্বিতীয় বক্ররেখার জন্য dy/dx নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$2x + y + x dy/dx + 2y dy/dx = 0 → dy/dx = −(2x + y)/(x + 2y)।$s$::text), null);
  tid := pg_temp.tid('hmath1', 9, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$দ্বিতীয় বক্ররেখার (1, 2) বিন্দুতে স্পর্শকের সমীকরণ নির্ণয় করো এবং প্রথম বক্ররেখার জন্য d²y/dx² নির্ণয় করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$(1, 2) বক্ররেখায় আছে (1 + 2 + 4 = 7)। ঢাল = −4/5; স্পর্শক: 4x + 5y = 14। প্রথম বক্ররেখায় d²y/dx² = d(−cot t)/dt ÷ dx/dt = csc²t/(−a sin t) = −1/(a sin³t)।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 9, 1); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$f(x) = (x² − 4)/(x − 2) যখন x ≠ 2 এবং f(2) = k।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$f(x) = (x² − 4)/(x − 2) যখন x ≠ 2 এবং f(2) = k।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 9, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$অবিচ্ছিন্নতার শর্ত লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$x = a বিন্দুতে f অবিচ্ছিন্ন হলে lim(x→a) f(x) = f(a) এবং উভয় পার্শ্বসীমা সমান।$s$::text), null);
  tid := pg_temp.tid('hmath1', 9, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$lim(x→2) f(x) নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$(x − 2)(x + 2)/(x − 2) = x + 2 → সীমা 4।$s$::text), null);
  tid := pg_temp.tid('hmath1', 9, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$k এর মান কত হলে f, x = 2 বিন্দুতে অবিচ্ছিন্ন হবে?$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$k = 4।$s$::text), null);
  tid := pg_temp.tid('hmath1', 9, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$মূল নিয়মে g(x) = x² এর অন্তরজ নির্ণয় করো এবং দেখাও যে h(x) = |x| ফাংশন x = 0 তে অবিচ্ছিন্ন হলেও অন্তরীকরণযোগ্য নয়।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$g′(x) = lim (h→0) [(x + h)² − x²]/h = lim (2x + h) = 2x। |x| এর ক্ষেত্রে ডানদিক থেকে সীমা (|h|/h) = 1, বামদিক থেকে −1 — অসমান, তাই অন্তরজ নেই; কিন্তু lim|x| = 0 = |0|, তাই অবিচ্ছিন্ন।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 9, 6); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি বস্তুকণার সরণ s = t³ − 6t² + 9t + 2 (মিটারে, t সেকেন্ডে)।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি বস্তুকণার সরণ s = t³ − 6t² + 9t + 2 (মিটারে, t সেকেন্ডে)।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 9, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$বেগ ও সরণের সম্পর্ক লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$v = ds/dt।$s$::text), null);
  tid := pg_temp.tid('hmath1', 9, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$t = 2 s এ বেগ নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$v = 3t² − 12t + 9; t = 2 এ v = 12 − 24 + 9 = −3 m/s।$s$::text), null);
  tid := pg_temp.tid('hmath1', 9, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$কখন বস্তুকণাটি মুহূর্তের জন্য থামে?$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$3t² − 12t + 9 = 0 → t² − 4t + 3 = 0 → t = 1 s ও 3 s।$s$::text), null);
  tid := pg_temp.tid('hmath1', 9, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$প্রথম 4 সেকেন্ডে অতিক্রান্ত মোট দূরত্ব নির্ণয় করো এবং ত্বরণ কখন শূন্য হয় বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$s(0) = 2, s(1) = 6, s(3) = 2, s(4) = 6। দূরত্ব = 4 + 4 + 4 = 12 m (সরণ 4 m)। a = 6t − 12 = 0 → t = 2 s (তখন বেগ সর্বনিম্ন −3 m/s)।$s$::text), null);
end $do$;
