-- HSC Higher Math 1st paper: admission-standard MCQs
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.1.5.t001', pg_temp.tid('hmath1', 1, 5), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM1.1.5.t001","topic":5,"level":3,"vars":{"a":{"set":[1,2,3]},"b":{"set":[2,3,4]},"c":{"set":[1,4,5]},"d":{"set":[2,3]},"e":{"set":[1,2]},"f":{"set":[3,4]}},"variants":[{"stems":["$A = \\begin{pmatrix} {a} & {b} & 1 \\\\ {c} & {d} & 2 \\\\ 1 & {e} & {f} \\end{pmatrix}$ হলে $|A|$ এর মান কত?"],"answer":"a*(d*f - 2*e) - b*(c*f - 2) + (c*e - d)","format":"int","positive":false,"distractors":[{"expr":"a*(d*f - 2*e) + b*(c*f - 2) + (c*e - d)","why":"দ্বিতীয় পদে ঋণাত্মক চিহ্ন।"},{"expr":"a*d*f + b*2*1 + 1*c*e","why":"এটা শুধু তিন কর্ণের গুণফলের যোগ।"},{"expr":"a*(d*f - 2*e) - b*(c*f - 2) - (c*e - d)","why":"তৃতীয় পদের চিহ্ন ধনাত্মক।"}],"solution":["প্রথম সারি বরাবর বিস্তার: {a}({d}·{f} − 2·{e}) − {b}({c}·{f} − 2) + 1({c}·{e} − {d})।","= {=a*(d*f - 2*e) - b*(c*f - 2) + (c*e - d)|int}।"]}],"concept":["চিহ্নের ক্রম + − +।"],"constraints":["a*(d*f - 2*e) - b*(c*f - 2) + (c*e - d) != 0"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A = \begin{pmatrix} 2 & 4 & 1 \\ 1 & 3 & 2 \\ 1 & 1 & 4 \end{pmatrix}$ হলে $|A|$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"26"},{"key":"b","text":"14"},{"key":"c","text":"33"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:AM1.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 5) and not exists (select 1 from questions x where x.body = $j$$A = \begin{pmatrix} 2 & 4 & 1 \\ 1 & 3 & 2 \\ 1 & 1 & 4 \end{pmatrix}$ হলে $|A|$ এর মান কত?$j$ and x.source_note = 'engine:AM1.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$প্রথম সারি বরাবর বিস্তার: 2(3·4 − 2·1) − 4(1·4 − 2) + 1(1·1 − 3)।
= 10।

অন্যগুলো কেন নয়:
- **ক:** দ্বিতীয় পদে ঋণাত্মক চিহ্ন।
- **খ:** তৃতীয় পদের চিহ্ন ধনাত্মক।
- **গ:** এটা শুধু তিন কর্ণের গুণফলের যোগ।

> চিহ্নের ক্রম + − +।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A = \begin{pmatrix} 2 & 3 & 1 \\ 4 & 2 & 2 \\ 1 & 1 & 3 \end{pmatrix}$ হলে $|A|$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"40"},{"key":"b","text":"−24"},{"key":"c","text":"−20"},{"key":"d","text":"22"}]$j$::jsonb, 'engine:AM1.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 5) and not exists (select 1 from questions x where x.body = $j$$A = \begin{pmatrix} 2 & 3 & 1 \\ 4 & 2 & 2 \\ 1 & 1 & 3 \end{pmatrix}$ হলে $|A|$ এর মান কত?$j$ and x.source_note = 'engine:AM1.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্রথম সারি বরাবর বিস্তার: 2(2·3 − 2·1) − 3(4·3 − 2) + 1(4·1 − 2)।
= −20।

অন্যগুলো কেন নয়:
- **ক:** দ্বিতীয় পদে ঋণাত্মক চিহ্ন।
- **খ:** তৃতীয় পদের চিহ্ন ধনাত্মক।
- **ঘ:** এটা শুধু তিন কর্ণের গুণফলের যোগ।

> চিহ্নের ক্রম + − +।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A = \begin{pmatrix} 2 & 2 & 1 \\ 5 & 3 & 2 \\ 1 & 1 & 4 \end{pmatrix}$ হলে $|A|$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"58"},{"key":"b","text":"−14"},{"key":"c","text":"−18"},{"key":"d","text":"33"}]$j$::jsonb, 'engine:AM1.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 5) and not exists (select 1 from questions x where x.body = $j$$A = \begin{pmatrix} 2 & 2 & 1 \\ 5 & 3 & 2 \\ 1 & 1 & 4 \end{pmatrix}$ হলে $|A|$ এর মান কত?$j$ and x.source_note = 'engine:AM1.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$প্রথম সারি বরাবর বিস্তার: 2(3·4 − 2·1) − 2(5·4 − 2) + 1(5·1 − 3)।
= −14।

অন্যগুলো কেন নয়:
- **ক:** দ্বিতীয় পদে ঋণাত্মক চিহ্ন।
- **গ:** তৃতীয় পদের চিহ্ন ধনাত্মক।
- **ঘ:** এটা শুধু তিন কর্ণের গুণফলের যোগ।

> চিহ্নের ক্রম + − +।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A = \begin{pmatrix} 2 & 2 & 1 \\ 4 & 3 & 2 \\ 1 & 1 & 3 \end{pmatrix}$ হলে $|A|$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"26"},{"key":"b","text":"−7"},{"key":"c","text":"−5"},{"key":"d","text":"35"}]$j$::jsonb, 'engine:AM1.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 5) and not exists (select 1 from questions x where x.body = $j$$A = \begin{pmatrix} 2 & 2 & 1 \\ 4 & 3 & 2 \\ 1 & 1 & 3 \end{pmatrix}$ হলে $|A|$ এর মান কত?$j$ and x.source_note = 'engine:AM1.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্রথম সারি বরাবর বিস্তার: 2(3·3 − 2·1) − 2(4·3 − 2) + 1(4·1 − 3)।
= −5।

অন্যগুলো কেন নয়:
- **ক:** এটা শুধু তিন কর্ণের গুণফলের যোগ।
- **খ:** তৃতীয় পদের চিহ্ন ধনাত্মক।
- **ঘ:** দ্বিতীয় পদে ঋণাত্মক চিহ্ন।

> চিহ্নের ক্রম + − +।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A = \begin{pmatrix} 2 & 2 & 1 \\ 4 & 2 & 2 \\ 1 & 2 & 3 \end{pmatrix}$ হলে $|A|$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−10"},{"key":"b","text":"−22"},{"key":"c","text":"30"},{"key":"d","text":"24"}]$j$::jsonb, 'engine:AM1.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 5) and not exists (select 1 from questions x where x.body = $j$$A = \begin{pmatrix} 2 & 2 & 1 \\ 4 & 2 & 2 \\ 1 & 2 & 3 \end{pmatrix}$ হলে $|A|$ এর মান কত?$j$ and x.source_note = 'engine:AM1.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$প্রথম সারি বরাবর বিস্তার: 2(2·3 − 2·2) − 2(4·3 − 2) + 1(4·2 − 2)।
= −10।

অন্যগুলো কেন নয়:
- **খ:** তৃতীয় পদের চিহ্ন ধনাত্মক।
- **গ:** দ্বিতীয় পদে ঋণাত্মক চিহ্ন।
- **ঘ:** এটা শুধু তিন কর্ণের গুণফলের যোগ।

> চিহ্নের ক্রম + − +।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A = \begin{pmatrix} 2 & 2 & 1 \\ 4 & 3 & 2 \\ 1 & 1 & 3 \end{pmatrix}$ হলে $|A|$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"35"},{"key":"b","text":"−5"},{"key":"c","text":"26"},{"key":"d","text":"−7"}]$j$::jsonb, 'engine:AM1.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 5) and not exists (select 1 from questions x where x.body = $j$$A = \begin{pmatrix} 2 & 2 & 1 \\ 4 & 3 & 2 \\ 1 & 1 & 3 \end{pmatrix}$ হলে $|A|$ এর মান কত?$j$ and x.source_note = 'engine:AM1.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$প্রথম সারি বরাবর বিস্তার: 2(3·3 − 2·1) − 2(4·3 − 2) + 1(4·1 − 3)।
= −5।

অন্যগুলো কেন নয়:
- **ক:** দ্বিতীয় পদে ঋণাত্মক চিহ্ন।
- **গ:** এটা শুধু তিন কর্ণের গুণফলের যোগ।
- **ঘ:** তৃতীয় পদের চিহ্ন ধনাত্মক।

> চিহ্নের ক্রম + − +।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A = \begin{pmatrix} 2 & 2 & 1 \\ 1 & 2 & 2 \\ 1 & 2 & 4 \end{pmatrix}$ হলে $|A|$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"12"},{"key":"b","text":"4"},{"key":"c","text":"22"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:AM1.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 5) and not exists (select 1 from questions x where x.body = $j$$A = \begin{pmatrix} 2 & 2 & 1 \\ 1 & 2 & 2 \\ 1 & 2 & 4 \end{pmatrix}$ হলে $|A|$ এর মান কত?$j$ and x.source_note = 'engine:AM1.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$প্রথম সারি বরাবর বিস্তার: 2(2·4 − 2·2) − 2(1·4 − 2) + 1(1·2 − 2)।
= 4।

অন্যগুলো কেন নয়:
- **ক:** দ্বিতীয় পদে ঋণাত্মক চিহ্ন।
- **গ:** এটা শুধু তিন কর্ণের গুণফলের যোগ।
- **ঘ:** A common slip value — recheck each step.

> চিহ্নের ক্রম + − +।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A = \begin{pmatrix} 1 & 4 & 1 \\ 4 & 3 & 2 \\ 1 & 1 & 3 \end{pmatrix}$ হলে $|A|$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−32"},{"key":"b","text":"−34"},{"key":"c","text":"21"},{"key":"d","text":"48"}]$j$::jsonb, 'engine:AM1.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 5) and not exists (select 1 from questions x where x.body = $j$$A = \begin{pmatrix} 1 & 4 & 1 \\ 4 & 3 & 2 \\ 1 & 1 & 3 \end{pmatrix}$ হলে $|A|$ এর মান কত?$j$ and x.source_note = 'engine:AM1.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$প্রথম সারি বরাবর বিস্তার: 1(3·3 − 2·1) − 4(4·3 − 2) + 1(4·1 − 3)।
= −32।

অন্যগুলো কেন নয়:
- **খ:** তৃতীয় পদের চিহ্ন ধনাত্মক।
- **গ:** এটা শুধু তিন কর্ণের গুণফলের যোগ।
- **ঘ:** দ্বিতীয় পদে ঋণাত্মক চিহ্ন।

> চিহ্নের ক্রম + − +।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A = \begin{pmatrix} 3 & 3 & 1 \\ 5 & 3 & 2 \\ 1 & 2 & 4 \end{pmatrix}$ হলে $|A|$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"85"},{"key":"b","text":"52"},{"key":"c","text":"−23"},{"key":"d","text":"−37"}]$j$::jsonb, 'engine:AM1.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 5) and not exists (select 1 from questions x where x.body = $j$$A = \begin{pmatrix} 3 & 3 & 1 \\ 5 & 3 & 2 \\ 1 & 2 & 4 \end{pmatrix}$ হলে $|A|$ এর মান কত?$j$ and x.source_note = 'engine:AM1.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্রথম সারি বরাবর বিস্তার: 3(3·4 − 2·2) − 3(5·4 − 2) + 1(5·2 − 3)।
= −23।

অন্যগুলো কেন নয়:
- **ক:** দ্বিতীয় পদে ঋণাত্মক চিহ্ন।
- **খ:** এটা শুধু তিন কর্ণের গুণফলের যোগ।
- **ঘ:** তৃতীয় পদের চিহ্ন ধনাত্মক।

> চিহ্নের ক্রম + − +।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A = \begin{pmatrix} 3 & 2 & 1 \\ 4 & 2 & 2 \\ 1 & 2 & 4 \end{pmatrix}$ হলে $|A|$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−22"},{"key":"b","text":"−10"},{"key":"c","text":"36"},{"key":"d","text":"46"}]$j$::jsonb, 'engine:AM1.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 5) and not exists (select 1 from questions x where x.body = $j$$A = \begin{pmatrix} 3 & 2 & 1 \\ 4 & 2 & 2 \\ 1 & 2 & 4 \end{pmatrix}$ হলে $|A|$ এর মান কত?$j$ and x.source_note = 'engine:AM1.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$প্রথম সারি বরাবর বিস্তার: 3(2·4 − 2·2) − 2(4·4 − 2) + 1(4·2 − 2)।
= −10।

অন্যগুলো কেন নয়:
- **ক:** তৃতীয় পদের চিহ্ন ধনাত্মক।
- **গ:** এটা শুধু তিন কর্ণের গুণফলের যোগ।
- **ঘ:** দ্বিতীয় পদে ঋণাত্মক চিহ্ন।

> চিহ্নের ক্রম + − +।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.1.5.t002', pg_temp.tid('hmath1', 1, 5), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM1.1.5.t002","topic":5,"level":3,"vars":{"a":{"set":[2,3,4,6]},"b":{"set":[1,2,3]},"c":{"set":[1,2,5]}},"variants":[{"stems":["$\\begin{vmatrix} x & {a} \\\\ {b} & x + {c} \\end{vmatrix} = 0$ হলে x এর ধনাত্মক মান কত?"],"answer":"(-c + sqrt(c*c + 4*a*b))/2","format":"r2","positive":true,"distractors":[{"expr":"(c + sqrt(c*c + 4*a*b))/2","why":"x² + cx − ab = 0 → (−c + √…)/2।"},{"expr":"sqrt(a*b)","why":"cx পদ বাদ পড়েছে।"},{"expr":"(-c + sqrt(c*c - 4*a*b + 100))/2","why":"নিরূপক c² + 4ab।"}],"solution":["x(x + {c}) − {=a*b|int} = 0 → x² + {c}x − {=a*b|int} = 0।","x = [−{c} + √({=c*c + 4*a*b|int})]/2 ≈ {=(-c + sqrt(c*c + 4*a*b))/2|r2}।"]}],"concept":["নির্ণায়ক শূন্য হলে ম্যাট্রিক্স ব্যতিক্রমী (বিপরীত নেই)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\begin{vmatrix} x & 2 \\ 2 & x + 2 \end{vmatrix} = 0$ হলে x এর ধনাত্মক মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.24"},{"key":"b","text":"3.24"},{"key":"c","text":"2"},{"key":"d","text":"3.69"}]$j$::jsonb, 'engine:AM1.1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 5) and not exists (select 1 from questions x where x.body = $j$$\begin{vmatrix} x & 2 \\ 2 & x + 2 \end{vmatrix} = 0$ হলে x এর ধনাত্মক মান কত?$j$ and x.source_note = 'engine:AM1.1.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$x(x + 2) − 4 = 0 → x² + 2x − 4 = 0।
x = [−2 + √(20)]/2 ≈ 1.24।

অন্যগুলো কেন নয়:
- **খ:** x² + cx − ab = 0 → (−c + √…)/2।
- **গ:** cx পদ বাদ পড়েছে।
- **ঘ:** নিরূপক c² + 4ab।

> নির্ণায়ক শূন্য হলে ম্যাট্রিক্স ব্যতিক্রমী (বিপরীত নেই)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\begin{vmatrix} x & 4 \\ 2 & x + 1 \end{vmatrix} = 0$ হলে x এর ধনাত্মক মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.83"},{"key":"b","text":"3.65"},{"key":"c","text":"3.37"},{"key":"d","text":"2.37"}]$j$::jsonb, 'engine:AM1.1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 5) and not exists (select 1 from questions x where x.body = $j$$\begin{vmatrix} x & 4 \\ 2 & x + 1 \end{vmatrix} = 0$ হলে x এর ধনাত্মক মান কত?$j$ and x.source_note = 'engine:AM1.1.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$x(x + 1) − 8 = 0 → x² + 1x − 8 = 0।
x = [−1 + √(33)]/2 ≈ 2.37।

অন্যগুলো কেন নয়:
- **ক:** cx পদ বাদ পড়েছে।
- **খ:** নিরূপক c² + 4ab।
- **গ:** x² + cx − ab = 0 → (−c + √…)/2।

> নির্ণায়ক শূন্য হলে ম্যাট্রিক্স ব্যতিক্রমী (বিপরীত নেই)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\begin{vmatrix} x & 3 \\ 2 & x + 2 \end{vmatrix} = 0$ হলে x এর ধনাত্মক মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.65"},{"key":"b","text":"1.65"},{"key":"c","text":"2.45"},{"key":"d","text":"3.47"}]$j$::jsonb, 'engine:AM1.1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 5) and not exists (select 1 from questions x where x.body = $j$$\begin{vmatrix} x & 3 \\ 2 & x + 2 \end{vmatrix} = 0$ হলে x এর ধনাত্মক মান কত?$j$ and x.source_note = 'engine:AM1.1.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$x(x + 2) − 6 = 0 → x² + 2x − 6 = 0।
x = [−2 + √(28)]/2 ≈ 1.65।

অন্যগুলো কেন নয়:
- **ক:** x² + cx − ab = 0 → (−c + √…)/2।
- **গ:** cx পদ বাদ পড়েছে।
- **ঘ:** নিরূপক c² + 4ab।

> নির্ণায়ক শূন্য হলে ম্যাট্রিক্স ব্যতিক্রমী (বিপরীত নেই)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\begin{vmatrix} x & 2 \\ 3 & x + 2 \end{vmatrix} = 0$ হলে x এর ধনাত্মক মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.47"},{"key":"b","text":"1.65"},{"key":"c","text":"3.65"},{"key":"d","text":"2.45"}]$j$::jsonb, 'engine:AM1.1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 5) and not exists (select 1 from questions x where x.body = $j$$\begin{vmatrix} x & 2 \\ 3 & x + 2 \end{vmatrix} = 0$ হলে x এর ধনাত্মক মান কত?$j$ and x.source_note = 'engine:AM1.1.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$x(x + 2) − 6 = 0 → x² + 2x − 6 = 0।
x = [−2 + √(28)]/2 ≈ 1.65।

অন্যগুলো কেন নয়:
- **ক:** নিরূপক c² + 4ab।
- **গ:** x² + cx − ab = 0 → (−c + √…)/2।
- **ঘ:** cx পদ বাদ পড়েছে।

> নির্ণায়ক শূন্য হলে ম্যাট্রিক্স ব্যতিক্রমী (বিপরীত নেই)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\begin{vmatrix} x & 3 \\ 3 & x + 2 \end{vmatrix} = 0$ হলে x এর ধনাত্মক মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3"},{"key":"b","text":"2.16"},{"key":"c","text":"4.16"},{"key":"d","text":"3.12"}]$j$::jsonb, 'engine:AM1.1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 5) and not exists (select 1 from questions x where x.body = $j$$\begin{vmatrix} x & 3 \\ 3 & x + 2 \end{vmatrix} = 0$ হলে x এর ধনাত্মক মান কত?$j$ and x.source_note = 'engine:AM1.1.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$x(x + 2) − 9 = 0 → x² + 2x − 9 = 0।
x = [−2 + √(40)]/2 ≈ 2.16।

অন্যগুলো কেন নয়:
- **ক:** cx পদ বাদ পড়েছে।
- **গ:** x² + cx − ab = 0 → (−c + √…)/2।
- **ঘ:** নিরূপক c² + 4ab।

> নির্ণায়ক শূন্য হলে ম্যাট্রিক্স ব্যতিক্রমী (বিপরীত নেই)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\begin{vmatrix} x & 6 \\ 2 & x + 5 \end{vmatrix} = 0$ হলে x এর ধনাত্মক মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.89"},{"key":"b","text":"6.77"},{"key":"c","text":"1.77"},{"key":"d","text":"3.46"}]$j$::jsonb, 'engine:AM1.1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 5) and not exists (select 1 from questions x where x.body = $j$$\begin{vmatrix} x & 6 \\ 2 & x + 5 \end{vmatrix} = 0$ হলে x এর ধনাত্মক মান কত?$j$ and x.source_note = 'engine:AM1.1.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$x(x + 5) − 12 = 0 → x² + 5x − 12 = 0।
x = [−5 + √(73)]/2 ≈ 1.77।

অন্যগুলো কেন নয়:
- **ক:** নিরূপক c² + 4ab।
- **খ:** x² + cx − ab = 0 → (−c + √…)/2।
- **ঘ:** cx পদ বাদ পড়েছে।

> নির্ণায়ক শূন্য হলে ম্যাট্রিক্স ব্যতিক্রমী (বিপরীত নেই)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\begin{vmatrix} x & 4 \\ 3 & x + 1 \end{vmatrix} = 0$ হলে x এর ধনাত্মক মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.14"},{"key":"b","text":"3"},{"key":"c","text":"3.46"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:AM1.1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 5) and not exists (select 1 from questions x where x.body = $j$$\begin{vmatrix} x & 4 \\ 3 & x + 1 \end{vmatrix} = 0$ হলে x এর ধনাত্মক মান কত?$j$ and x.source_note = 'engine:AM1.1.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$x(x + 1) − 12 = 0 → x² + 1x − 12 = 0।
x = [−1 + √(49)]/2 ≈ 3।

অন্যগুলো কেন নয়:
- **ক:** নিরূপক c² + 4ab।
- **গ:** cx পদ বাদ পড়েছে।
- **ঘ:** x² + cx − ab = 0 → (−c + √…)/2।

> নির্ণায়ক শূন্য হলে ম্যাট্রিক্স ব্যতিক্রমী (বিপরীত নেই)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\begin{vmatrix} x & 2 \\ 2 & x + 5 \end{vmatrix} = 0$ হলে x এর ধনাত্মক মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2"},{"key":"b","text":"2.72"},{"key":"c","text":"0.7"},{"key":"d","text":"5.7"}]$j$::jsonb, 'engine:AM1.1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 5) and not exists (select 1 from questions x where x.body = $j$$\begin{vmatrix} x & 2 \\ 2 & x + 5 \end{vmatrix} = 0$ হলে x এর ধনাত্মক মান কত?$j$ and x.source_note = 'engine:AM1.1.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$x(x + 5) − 4 = 0 → x² + 5x − 4 = 0।
x = [−5 + √(41)]/2 ≈ 0.7।

অন্যগুলো কেন নয়:
- **ক:** cx পদ বাদ পড়েছে।
- **খ:** নিরূপক c² + 4ab।
- **ঘ:** x² + cx − ab = 0 → (−c + √…)/2।

> নির্ণায়ক শূন্য হলে ম্যাট্রিক্স ব্যতিক্রমী (বিপরীত নেই)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\begin{vmatrix} x & 4 \\ 1 & x + 2 \end{vmatrix} = 0$ হলে x এর ধনাত্মক মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.24"},{"key":"b","text":"3.69"},{"key":"c","text":"2"},{"key":"d","text":"3.24"}]$j$::jsonb, 'engine:AM1.1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 5) and not exists (select 1 from questions x where x.body = $j$$\begin{vmatrix} x & 4 \\ 1 & x + 2 \end{vmatrix} = 0$ হলে x এর ধনাত্মক মান কত?$j$ and x.source_note = 'engine:AM1.1.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$x(x + 2) − 4 = 0 → x² + 2x − 4 = 0।
x = [−2 + √(20)]/2 ≈ 1.24।

অন্যগুলো কেন নয়:
- **খ:** নিরূপক c² + 4ab।
- **গ:** cx পদ বাদ পড়েছে।
- **ঘ:** x² + cx − ab = 0 → (−c + √…)/2।

> নির্ণায়ক শূন্য হলে ম্যাট্রিক্স ব্যতিক্রমী (বিপরীত নেই)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\begin{vmatrix} x & 4 \\ 2 & x + 5 \end{vmatrix} = 0$ হলে x এর ধনাত্মক মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.27"},{"key":"b","text":"6.27"},{"key":"c","text":"2.83"},{"key":"d","text":"2.32"}]$j$::jsonb, 'engine:AM1.1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 5) and not exists (select 1 from questions x where x.body = $j$$\begin{vmatrix} x & 4 \\ 2 & x + 5 \end{vmatrix} = 0$ হলে x এর ধনাত্মক মান কত?$j$ and x.source_note = 'engine:AM1.1.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$x(x + 5) − 8 = 0 → x² + 5x − 8 = 0।
x = [−5 + √(57)]/2 ≈ 1.27।

অন্যগুলো কেন নয়:
- **খ:** x² + cx − ab = 0 → (−c + √…)/2।
- **গ:** cx পদ বাদ পড়েছে।
- **ঘ:** নিরূপক c² + 4ab।

> নির্ণায়ক শূন্য হলে ম্যাট্রিক্স ব্যতিক্রমী (বিপরীত নেই)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.1.8.t001', pg_temp.tid('hmath1', 1, 8), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM1.1.8.t001","topic":8,"level":3,"vars":{"a":{"set":[2,3,5]},"b":{"set":[1,2,4]},"c":{"set":[1,3]},"d":{"set":[2,4,5]}},"variants":[{"stems":["$A = \\begin{pmatrix} {a} & {b} \\\\ {c} & {d} \\end{pmatrix}$ হলে $A^{-1}$ এর প্রথম সারির দ্বিতীয় ভুক্তি কত?"],"answer":"-b/(a*d - b*c)","format":"r2","positive":false,"distractors":[{"expr":"b/(a*d - b*c)","why":"কর্ণের বাইরের ভুক্তির চিহ্ন উল্টায়।"},{"expr":"-c/(a*d - b*c)","why":"ট্রান্সপোজ — (1,2) স্থানে −b।"},{"expr":"d/(a*d - b*c)","why":"এটা (1,1) ভুক্তি।"}],"solution":["|A| = {a}·{d} − {b}·{c} = {=a*d - b*c|int}।","A⁻¹ = (1/|A|)[[d, −b], [−c, a]] → (1,2) ভুক্তি = −{b}/{=a*d - b*c|int} ≈ {=-b/(a*d - b*c)|r2}।"]}],"concept":["২×২ শর্টকাট: কর্ণ অদলবদল, অন্য দুটির চিহ্ন উল্টাও, |A| দিয়ে ভাগ।"],"constraints":["a*d - b*c != 0","b != c"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A = \begin{pmatrix} 2 & 4 \\ 1 & 4 \end{pmatrix}$ হলে $A^{-1}$ এর প্রথম সারির দ্বিতীয় ভুক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−2"},{"key":"b","text":"1"},{"key":"c","text":"−1"},{"key":"d","text":"−0.25"}]$j$::jsonb, 'engine:AM1.1.8.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 8) and not exists (select 1 from questions x where x.body = $j$$A = \begin{pmatrix} 2 & 4 \\ 1 & 4 \end{pmatrix}$ হলে $A^{-1}$ এর প্রথম সারির দ্বিতীয় ভুক্তি কত?$j$ and x.source_note = 'engine:AM1.1.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$|A| = 2·4 − 4·1 = 4।
A⁻¹ = (1/|A|)[[d, −b], [−c, a]] → (1,2) ভুক্তি = −4/4 ≈ −1।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** কর্ণের বাইরের ভুক্তির চিহ্ন উল্টায়।
- **ঘ:** ট্রান্সপোজ — (1,2) স্থানে −b।

> ২×২ শর্টকাট: কর্ণ অদলবদল, অন্য দুটির চিহ্ন উল্টাও, |A| দিয়ে ভাগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A = \begin{pmatrix} 5 & 2 \\ 3 & 5 \end{pmatrix}$ হলে $A^{-1}$ এর প্রথম সারির দ্বিতীয় ভুক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−0.16"},{"key":"b","text":"0.26"},{"key":"c","text":"0.11"},{"key":"d","text":"−0.11"}]$j$::jsonb, 'engine:AM1.1.8.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 8) and not exists (select 1 from questions x where x.body = $j$$A = \begin{pmatrix} 5 & 2 \\ 3 & 5 \end{pmatrix}$ হলে $A^{-1}$ এর প্রথম সারির দ্বিতীয় ভুক্তি কত?$j$ and x.source_note = 'engine:AM1.1.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$|A| = 5·5 − 2·3 = 19।
A⁻¹ = (1/|A|)[[d, −b], [−c, a]] → (1,2) ভুক্তি = −2/19 ≈ −0.11।

অন্যগুলো কেন নয়:
- **ক:** ট্রান্সপোজ — (1,2) স্থানে −b।
- **খ:** এটা (1,1) ভুক্তি।
- **গ:** কর্ণের বাইরের ভুক্তির চিহ্ন উল্টায়।

> ২×২ শর্টকাট: কর্ণ অদলবদল, অন্য দুটির চিহ্ন উল্টাও, |A| দিয়ে ভাগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A = \begin{pmatrix} 2 & 1 \\ 3 & 4 \end{pmatrix}$ হলে $A^{-1}$ এর প্রথম সারির দ্বিতীয় ভুক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−0.6"},{"key":"b","text":"−0.2"},{"key":"c","text":"0.8"},{"key":"d","text":"0.2"}]$j$::jsonb, 'engine:AM1.1.8.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 8) and not exists (select 1 from questions x where x.body = $j$$A = \begin{pmatrix} 2 & 1 \\ 3 & 4 \end{pmatrix}$ হলে $A^{-1}$ এর প্রথম সারির দ্বিতীয় ভুক্তি কত?$j$ and x.source_note = 'engine:AM1.1.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$|A| = 2·4 − 1·3 = 5।
A⁻¹ = (1/|A|)[[d, −b], [−c, a]] → (1,2) ভুক্তি = −1/5 ≈ −0.2।

অন্যগুলো কেন নয়:
- **ক:** ট্রান্সপোজ — (1,2) স্থানে −b।
- **গ:** এটা (1,1) ভুক্তি।
- **ঘ:** কর্ণের বাইরের ভুক্তির চিহ্ন উল্টায়।

> ২×২ শর্টকাট: কর্ণ অদলবদল, অন্য দুটির চিহ্ন উল্টাও, |A| দিয়ে ভাগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A = \begin{pmatrix} 5 & 4 \\ 3 & 2 \end{pmatrix}$ হলে $A^{-1}$ এর প্রথম সারির দ্বিতীয় ভুক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−1"},{"key":"b","text":"2"},{"key":"c","text":"1.5"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:AM1.1.8.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 8) and not exists (select 1 from questions x where x.body = $j$$A = \begin{pmatrix} 5 & 4 \\ 3 & 2 \end{pmatrix}$ হলে $A^{-1}$ এর প্রথম সারির দ্বিতীয় ভুক্তি কত?$j$ and x.source_note = 'engine:AM1.1.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$|A| = 5·2 − 4·3 = −2।
A⁻¹ = (1/|A|)[[d, −b], [−c, a]] → (1,2) ভুক্তি = −4/−2 ≈ 2।

অন্যগুলো কেন নয়:
- **ক:** এটা (1,1) ভুক্তি।
- **গ:** ট্রান্সপোজ — (1,2) স্থানে −b।
- **ঘ:** কর্ণের বাইরের ভুক্তির চিহ্ন উল্টায়।

> ২×২ শর্টকাট: কর্ণ অদলবদল, অন্য দুটির চিহ্ন উল্টাও, |A| দিয়ে ভাগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A = \begin{pmatrix} 5 & 1 \\ 3 & 2 \end{pmatrix}$ হলে $A^{-1}$ এর প্রথম সারির দ্বিতীয় ভুক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−0.43"},{"key":"b","text":"0.29"},{"key":"c","text":"0.14"},{"key":"d","text":"−0.14"}]$j$::jsonb, 'engine:AM1.1.8.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 8) and not exists (select 1 from questions x where x.body = $j$$A = \begin{pmatrix} 5 & 1 \\ 3 & 2 \end{pmatrix}$ হলে $A^{-1}$ এর প্রথম সারির দ্বিতীয় ভুক্তি কত?$j$ and x.source_note = 'engine:AM1.1.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$|A| = 5·2 − 1·3 = 7।
A⁻¹ = (1/|A|)[[d, −b], [−c, a]] → (1,2) ভুক্তি = −1/7 ≈ −0.14।

অন্যগুলো কেন নয়:
- **ক:** ট্রান্সপোজ — (1,2) স্থানে −b।
- **খ:** এটা (1,1) ভুক্তি।
- **গ:** কর্ণের বাইরের ভুক্তির চিহ্ন উল্টায়।

> ২×২ শর্টকাট: কর্ণ অদলবদল, অন্য দুটির চিহ্ন উল্টাও, |A| দিয়ে ভাগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A = \begin{pmatrix} 2 & 2 \\ 3 & 4 \end{pmatrix}$ হলে $A^{-1}$ এর প্রথম সারির দ্বিতীয় ভুক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−1"},{"key":"b","text":"−1.5"},{"key":"c","text":"2"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:AM1.1.8.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 8) and not exists (select 1 from questions x where x.body = $j$$A = \begin{pmatrix} 2 & 2 \\ 3 & 4 \end{pmatrix}$ হলে $A^{-1}$ এর প্রথম সারির দ্বিতীয় ভুক্তি কত?$j$ and x.source_note = 'engine:AM1.1.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$|A| = 2·4 − 2·3 = 2।
A⁻¹ = (1/|A|)[[d, −b], [−c, a]] → (1,2) ভুক্তি = −2/2 ≈ −1।

অন্যগুলো কেন নয়:
- **খ:** ট্রান্সপোজ — (1,2) স্থানে −b।
- **গ:** এটা (1,1) ভুক্তি।
- **ঘ:** কর্ণের বাইরের ভুক্তির চিহ্ন উল্টায়।

> ২×২ শর্টকাট: কর্ণ অদলবদল, অন্য দুটির চিহ্ন উল্টাও, |A| দিয়ে ভাগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A = \begin{pmatrix} 2 & 1 \\ 3 & 4 \end{pmatrix}$ হলে $A^{-1}$ এর প্রথম সারির দ্বিতীয় ভুক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.8"},{"key":"b","text":"−0.2"},{"key":"c","text":"0.2"},{"key":"d","text":"−0.6"}]$j$::jsonb, 'engine:AM1.1.8.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 8) and not exists (select 1 from questions x where x.body = $j$$A = \begin{pmatrix} 2 & 1 \\ 3 & 4 \end{pmatrix}$ হলে $A^{-1}$ এর প্রথম সারির দ্বিতীয় ভুক্তি কত?$j$ and x.source_note = 'engine:AM1.1.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$|A| = 2·4 − 1·3 = 5।
A⁻¹ = (1/|A|)[[d, −b], [−c, a]] → (1,2) ভুক্তি = −1/5 ≈ −0.2।

অন্যগুলো কেন নয়:
- **ক:** এটা (1,1) ভুক্তি।
- **গ:** কর্ণের বাইরের ভুক্তির চিহ্ন উল্টায়।
- **ঘ:** ট্রান্সপোজ — (1,2) স্থানে −b।

> ২×২ শর্টকাট: কর্ণ অদলবদল, অন্য দুটির চিহ্ন উল্টাও, |A| দিয়ে ভাগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A = \begin{pmatrix} 5 & 1 \\ 3 & 2 \end{pmatrix}$ হলে $A^{-1}$ এর প্রথম সারির দ্বিতীয় ভুক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.14"},{"key":"b","text":"−0.14"},{"key":"c","text":"−0.43"},{"key":"d","text":"0.29"}]$j$::jsonb, 'engine:AM1.1.8.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 8) and not exists (select 1 from questions x where x.body = $j$$A = \begin{pmatrix} 5 & 1 \\ 3 & 2 \end{pmatrix}$ হলে $A^{-1}$ এর প্রথম সারির দ্বিতীয় ভুক্তি কত?$j$ and x.source_note = 'engine:AM1.1.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$|A| = 5·2 − 1·3 = 7।
A⁻¹ = (1/|A|)[[d, −b], [−c, a]] → (1,2) ভুক্তি = −1/7 ≈ −0.14।

অন্যগুলো কেন নয়:
- **ক:** কর্ণের বাইরের ভুক্তির চিহ্ন উল্টায়।
- **গ:** ট্রান্সপোজ — (1,2) স্থানে −b।
- **ঘ:** এটা (1,1) ভুক্তি।

> ২×২ শর্টকাট: কর্ণ অদলবদল, অন্য দুটির চিহ্ন উল্টাও, |A| দিয়ে ভাগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A = \begin{pmatrix} 3 & 4 \\ 3 & 2 \end{pmatrix}$ হলে $A^{-1}$ এর প্রথম সারির দ্বিতীয় ভুক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.67"},{"key":"b","text":"−0.67"},{"key":"c","text":"−0.33"},{"key":"d","text":"0.5"}]$j$::jsonb, 'engine:AM1.1.8.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 8) and not exists (select 1 from questions x where x.body = $j$$A = \begin{pmatrix} 3 & 4 \\ 3 & 2 \end{pmatrix}$ হলে $A^{-1}$ এর প্রথম সারির দ্বিতীয় ভুক্তি কত?$j$ and x.source_note = 'engine:AM1.1.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$|A| = 3·2 − 4·3 = −6।
A⁻¹ = (1/|A|)[[d, −b], [−c, a]] → (1,2) ভুক্তি = −4/−6 ≈ 0.67।

অন্যগুলো কেন নয়:
- **খ:** কর্ণের বাইরের ভুক্তির চিহ্ন উল্টায়।
- **গ:** এটা (1,1) ভুক্তি।
- **ঘ:** ট্রান্সপোজ — (1,2) স্থানে −b।

> ২×২ শর্টকাট: কর্ণ অদলবদল, অন্য দুটির চিহ্ন উল্টাও, |A| দিয়ে ভাগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A = \begin{pmatrix} 2 & 1 \\ 3 & 5 \end{pmatrix}$ হলে $A^{-1}$ এর প্রথম সারির দ্বিতীয় ভুক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.14"},{"key":"b","text":"0.71"},{"key":"c","text":"−0.14"},{"key":"d","text":"−0.43"}]$j$::jsonb, 'engine:AM1.1.8.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 8) and not exists (select 1 from questions x where x.body = $j$$A = \begin{pmatrix} 2 & 1 \\ 3 & 5 \end{pmatrix}$ হলে $A^{-1}$ এর প্রথম সারির দ্বিতীয় ভুক্তি কত?$j$ and x.source_note = 'engine:AM1.1.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$|A| = 2·5 − 1·3 = 7।
A⁻¹ = (1/|A|)[[d, −b], [−c, a]] → (1,2) ভুক্তি = −1/7 ≈ −0.14।

অন্যগুলো কেন নয়:
- **ক:** কর্ণের বাইরের ভুক্তির চিহ্ন উল্টায়।
- **খ:** এটা (1,1) ভুক্তি।
- **ঘ:** ট্রান্সপোজ — (1,2) স্থানে −b।

> ২×২ শর্টকাট: কর্ণ অদলবদল, অন্য দুটির চিহ্ন উল্টাও, |A| দিয়ে ভাগ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.1.9.t001', pg_temp.tid('hmath1', 1, 9), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM1.1.9.t001","topic":9,"level":3,"vars":{"a":{"set":[2,3]},"b":{"set":[1,4]},"c":{"set":[1,5]},"d":{"set":[2,3]},"e":{"set":[7,10,12]},"f":{"set":[4,8,9]}},"variants":[{"stems":["ক্রেমারের নিয়মে {a}x + {b}y = {e}, {c}x + {d}y = {f} সমীকরণ জোটের x এর মান কত?"],"answer":"(e*d - b*f)/(a*d - b*c)","format":"r2","positive":false,"distractors":[{"expr":"(a*f - c*e)/(a*d - b*c)","why":"এটা y এর মান।"},{"expr":"(e*d + b*f)/(a*d - b*c)","why":"Dₓ = ed − bf।"},{"expr":"(e*d - b*f)/(a*d + b*c)","why":"D = ad − bc।"}],"solution":["D = {=a*d - b*c|int}, Dₓ = {e}·{d} − {b}·{f} = {=e*d - b*f|int}।","x = Dₓ/D ≈ {=(e*d - b*f)/(a*d - b*c)|r2}।"]}],"concept":["D = 0 হলে অনন্য সমাধান নেই।"],"constraints":["a*d - b*c != 0","e*d - b*f != 0"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ক্রেমারের নিয়মে 3x + 1y = 10, 5x + 2y = 9 সমীকরণ জোটের x এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"11"},{"key":"b","text":"1"},{"key":"c","text":"29"},{"key":"d","text":"−23"}]$j$::jsonb, 'engine:AM1.1.9.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 9) and not exists (select 1 from questions x where x.body = $j$ক্রেমারের নিয়মে 3x + 1y = 10, 5x + 2y = 9 সমীকরণ জোটের x এর মান কত?$j$ and x.source_note = 'engine:AM1.1.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$D = 1, Dₓ = 10·2 − 1·9 = 11।
x = Dₓ/D ≈ 11।

অন্যগুলো কেন নয়:
- **খ:** D = ad − bc।
- **গ:** Dₓ = ed − bf।
- **ঘ:** এটা y এর মান।

> D = 0 হলে অনন্য সমাধান নেই।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ক্রেমারের নিয়মে 2x + 1y = 12, 5x + 2y = 9 সমীকরণ জোটের x এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.67"},{"key":"b","text":"−33"},{"key":"c","text":"−15"},{"key":"d","text":"42"}]$j$::jsonb, 'engine:AM1.1.9.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 9) and not exists (select 1 from questions x where x.body = $j$ক্রেমারের নিয়মে 2x + 1y = 12, 5x + 2y = 9 সমীকরণ জোটের x এর মান কত?$j$ and x.source_note = 'engine:AM1.1.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$D = −1, Dₓ = 12·2 − 1·9 = 15।
x = Dₓ/D ≈ −15।

অন্যগুলো কেন নয়:
- **ক:** D = ad − bc।
- **খ:** Dₓ = ed − bf।
- **ঘ:** এটা y এর মান।

> D = 0 হলে অনন্য সমাধান নেই।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ক্রেমারের নিয়মে 3x + 4y = 7, 1x + 3y = 4 সমীকরণ জোটের x এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7.4"},{"key":"b","text":"1"},{"key":"c","text":"0.38"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:AM1.1.9.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 9) and not exists (select 1 from questions x where x.body = $j$ক্রেমারের নিয়মে 3x + 4y = 7, 1x + 3y = 4 সমীকরণ জোটের x এর মান কত?$j$ and x.source_note = 'engine:AM1.1.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$D = 5, Dₓ = 7·3 − 4·4 = 5।
x = Dₓ/D ≈ 1।

অন্যগুলো কেন নয়:
- **ক:** Dₓ = ed − bf।
- **গ:** D = ad − bc।
- **ঘ:** A common slip value — recheck each step.

> D = 0 হলে অনন্য সমাধান নেই।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ক্রেমারের নিয়মে 3x + 4y = 10, 5x + 3y = 9 সমীকরণ জোটের x এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.09"},{"key":"b","text":"−6"},{"key":"c","text":"−0.21"},{"key":"d","text":"0.55"}]$j$::jsonb, 'engine:AM1.1.9.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 9) and not exists (select 1 from questions x where x.body = $j$ক্রেমারের নিয়মে 3x + 4y = 10, 5x + 3y = 9 সমীকরণ জোটের x এর মান কত?$j$ and x.source_note = 'engine:AM1.1.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$D = −11, Dₓ = 10·3 − 4·9 = −6।
x = Dₓ/D ≈ 0.55।

অন্যগুলো কেন নয়:
- **ক:** এটা y এর মান।
- **খ:** Dₓ = ed − bf।
- **গ:** D = ad − bc।

> D = 0 হলে অনন্য সমাধান নেই।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ক্রেমারের নিয়মে 2x + 1y = 12, 1x + 3y = 9 সমীকরণ জোটের x এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5.4"},{"key":"b","text":"3.86"},{"key":"c","text":"9"},{"key":"d","text":"1.2"}]$j$::jsonb, 'engine:AM1.1.9.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 9) and not exists (select 1 from questions x where x.body = $j$ক্রেমারের নিয়মে 2x + 1y = 12, 1x + 3y = 9 সমীকরণ জোটের x এর মান কত?$j$ and x.source_note = 'engine:AM1.1.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$D = 5, Dₓ = 12·3 − 1·9 = 27।
x = Dₓ/D ≈ 5.4।

অন্যগুলো কেন নয়:
- **খ:** D = ad − bc।
- **গ:** Dₓ = ed − bf।
- **ঘ:** এটা y এর মান।

> D = 0 হলে অনন্য সমাধান নেই।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ক্রেমারের নিয়মে 3x + 4y = 7, 5x + 3y = 8 সমীকরণ জোটের x এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−4.82"},{"key":"b","text":"−0.38"},{"key":"c","text":"1"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:AM1.1.9.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 9) and not exists (select 1 from questions x where x.body = $j$ক্রেমারের নিয়মে 3x + 4y = 7, 5x + 3y = 8 সমীকরণ জোটের x এর মান কত?$j$ and x.source_note = 'engine:AM1.1.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$D = −11, Dₓ = 7·3 − 4·8 = −11।
x = Dₓ/D ≈ 1।

অন্যগুলো কেন নয়:
- **ক:** Dₓ = ed − bf।
- **খ:** D = ad − bc।
- **ঘ:** A common slip value — recheck each step.

> D = 0 হলে অনন্য সমাধান নেই।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ক্রেমারের নিয়মে 2x + 4y = 10, 5x + 2y = 9 সমীকরণ জোটের x এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−3.5"},{"key":"b","text":"2"},{"key":"c","text":"1"},{"key":"d","text":"−0.67"}]$j$::jsonb, 'engine:AM1.1.9.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 9) and not exists (select 1 from questions x where x.body = $j$ক্রেমারের নিয়মে 2x + 4y = 10, 5x + 2y = 9 সমীকরণ জোটের x এর মান কত?$j$ and x.source_note = 'engine:AM1.1.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$D = −16, Dₓ = 10·2 − 4·9 = −16।
x = Dₓ/D ≈ 1।

অন্যগুলো কেন নয়:
- **ক:** Dₓ = ed − bf।
- **খ:** এটা y এর মান।
- **ঘ:** D = ad − bc।

> D = 0 হলে অনন্য সমাধান নেই।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ক্রেমারের নিয়মে 2x + 1y = 10, 1x + 3y = 9 সমীকরণ জোটের x এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.6"},{"key":"b","text":"3"},{"key":"c","text":"7.8"},{"key":"d","text":"4.2"}]$j$::jsonb, 'engine:AM1.1.9.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 9) and not exists (select 1 from questions x where x.body = $j$ক্রেমারের নিয়মে 2x + 1y = 10, 1x + 3y = 9 সমীকরণ জোটের x এর মান কত?$j$ and x.source_note = 'engine:AM1.1.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$D = 5, Dₓ = 10·3 − 1·9 = 21।
x = Dₓ/D ≈ 4.2।

অন্যগুলো কেন নয়:
- **ক:** এটা y এর মান।
- **খ:** D = ad − bc।
- **গ:** Dₓ = ed − bf।

> D = 0 হলে অনন্য সমাধান নেই।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ক্রেমারের নিয়মে 3x + 4y = 10, 1x + 3y = 8 সমীকরণ জোটের x এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.8"},{"key":"b","text":"−0.15"},{"key":"c","text":"−0.4"},{"key":"d","text":"12.4"}]$j$::jsonb, 'engine:AM1.1.9.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 9) and not exists (select 1 from questions x where x.body = $j$ক্রেমারের নিয়মে 3x + 4y = 10, 1x + 3y = 8 সমীকরণ জোটের x এর মান কত?$j$ and x.source_note = 'engine:AM1.1.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$D = 5, Dₓ = 10·3 − 4·8 = −2।
x = Dₓ/D ≈ −0.4।

অন্যগুলো কেন নয়:
- **ক:** এটা y এর মান।
- **খ:** D = ad − bc।
- **ঘ:** Dₓ = ed − bf।

> D = 0 হলে অনন্য সমাধান নেই।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ক্রেমারের নিয়মে 3x + 1y = 7, 5x + 2y = 8 সমীকরণ জোটের x এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.55"},{"key":"b","text":"6"},{"key":"c","text":"22"},{"key":"d","text":"−11"}]$j$::jsonb, 'engine:AM1.1.9.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 9) and not exists (select 1 from questions x where x.body = $j$ক্রেমারের নিয়মে 3x + 1y = 7, 5x + 2y = 8 সমীকরণ জোটের x এর মান কত?$j$ and x.source_note = 'engine:AM1.1.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$D = 1, Dₓ = 7·2 − 1·8 = 6।
x = Dₓ/D ≈ 6।

অন্যগুলো কেন নয়:
- **ক:** D = ad − bc।
- **গ:** Dₓ = ed − bf।
- **ঘ:** এটা y এর মান।

> D = 0 হলে অনন্য সমাধান নেই।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.2.4.t001', pg_temp.tid('hmath1', 2, 4), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM1.2.4.t001","topic":4,"level":3,"vars":{"a":{"set":[1,2]},"b":{"set":[1,3]},"c":{"set":[2,4]},"d":{"set":[1,2]},"e":{"set":[3,5]}},"variants":[{"stems":["$\\vec a = {a}\\hat i + \\hat j$, $\\vec b = \\hat i + {b}\\hat j + {c}\\hat k$, $\\vec c = {d}\\hat j + {e}\\hat k$ দ্বারা গঠিত সামান্তরিক ঘনবস্তুর আয়তন কত ঘন একক?"],"answer":"abs(a*(b*e - c*d) - 1*(1*e - 0) + 0)","format":"int","positive":true,"distractors":[{"expr":"abs(a*(b*e - c*d) + 1*(1*e))","why":"দ্বিতীয় পদে ঋণাত্মক চিহ্ন।"},{"expr":"abs(a*b*e)","why":"পূর্ণ নির্ণায়ক লাগবে।"},{"expr":"abs(a*(b*e - c*d) - 1*(1*e)) + 1","why":"আয়তন = |a·(b×c)|।"}],"solution":["আয়তন = |a·(b × c)| = |det[[{a}, 1, 0], [1, {b}, {c}], [0, {d}, {e}]]|।","= |{a}({b}·{e} − {c}·{d}) − 1·({e})| = {=abs(a*(b*e - c*d) - 1*(1*e - 0) + 0)|int}।"],"unit":"ঘন একক"}],"concept":["আয়তন শূন্য হলে তিন ভেক্টর সমতলীয়।"],"constraints":["a*(b*e - c*d) - e != 0","abs(a*(b*e - c*d) - e) != abs(a*(b*e - c*d) + e)"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = 2\hat i + \hat j$, $\vec b = \hat i + 3\hat j + 4\hat k$, $\vec c = 2\hat j + 3\hat k$ দ্বারা গঠিত সামান্তরিক ঘনবস্তুর আয়তন কত ঘন একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5 ঘন একক"},{"key":"b","text":"18 ঘন একক"},{"key":"c","text":"1 ঘন একক"},{"key":"d","text":"2 ঘন একক"}]$j$::jsonb, 'engine:AM1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 4) and not exists (select 1 from questions x where x.body = $j$$\vec a = 2\hat i + \hat j$, $\vec b = \hat i + 3\hat j + 4\hat k$, $\vec c = 2\hat j + 3\hat k$ দ্বারা গঠিত সামান্তরিক ঘনবস্তুর আয়তন কত ঘন একক?$j$ and x.source_note = 'engine:AM1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$আয়তন = |a·(b × c)| = |det[[2, 1, 0], [1, 3, 4], [0, 2, 3]]|।
= |2(3·3 − 4·2) − 1·(3)| = 1।

অন্যগুলো কেন নয়:
- **ক:** দ্বিতীয় পদে ঋণাত্মক চিহ্ন।
- **খ:** পূর্ণ নির্ণায়ক লাগবে।
- **ঘ:** আয়তন = |a·(b×c)|।

> আয়তন শূন্য হলে তিন ভেক্টর সমতলীয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = 2\hat i + \hat j$, $\vec b = \hat i + 1\hat j + 2\hat k$, $\vec c = 1\hat j + 5\hat k$ দ্বারা গঠিত সামান্তরিক ঘনবস্তুর আয়তন কত ঘন একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1 ঘন একক"},{"key":"b","text":"2 ঘন একক"},{"key":"c","text":"11 ঘন একক"},{"key":"d","text":"10 ঘন একক"}]$j$::jsonb, 'engine:AM1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 4) and not exists (select 1 from questions x where x.body = $j$$\vec a = 2\hat i + \hat j$, $\vec b = \hat i + 1\hat j + 2\hat k$, $\vec c = 1\hat j + 5\hat k$ দ্বারা গঠিত সামান্তরিক ঘনবস্তুর আয়তন কত ঘন একক?$j$ and x.source_note = 'engine:AM1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$আয়তন = |a·(b × c)| = |det[[2, 1, 0], [1, 1, 2], [0, 1, 5]]|।
= |2(1·5 − 2·1) − 1·(5)| = 1।

অন্যগুলো কেন নয়:
- **খ:** আয়তন = |a·(b×c)|।
- **গ:** দ্বিতীয় পদে ঋণাত্মক চিহ্ন।
- **ঘ:** পূর্ণ নির্ণায়ক লাগবে।

> আয়তন শূন্য হলে তিন ভেক্টর সমতলীয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = 1\hat i + \hat j$, $\vec b = \hat i + 3\hat j + 4\hat k$, $\vec c = 2\hat j + 3\hat k$ দ্বারা গঠিত সামান্তরিক ঘনবস্তুর আয়তন কত ঘন একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4 ঘন একক"},{"key":"b","text":"9 ঘন একক"},{"key":"c","text":"2 ঘন একক"},{"key":"d","text":"3 ঘন একক"}]$j$::jsonb, 'engine:AM1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 4) and not exists (select 1 from questions x where x.body = $j$$\vec a = 1\hat i + \hat j$, $\vec b = \hat i + 3\hat j + 4\hat k$, $\vec c = 2\hat j + 3\hat k$ দ্বারা গঠিত সামান্তরিক ঘনবস্তুর আয়তন কত ঘন একক?$j$ and x.source_note = 'engine:AM1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$আয়তন = |a·(b × c)| = |det[[1, 1, 0], [1, 3, 4], [0, 2, 3]]|।
= |1(3·3 − 4·2) − 1·(3)| = 2।

অন্যগুলো কেন নয়:
- **ক:** দ্বিতীয় পদে ঋণাত্মক চিহ্ন।
- **খ:** পূর্ণ নির্ণায়ক লাগবে।
- **ঘ:** আয়তন = |a·(b×c)|।

> আয়তন শূন্য হলে তিন ভেক্টর সমতলীয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = 1\hat i + \hat j$, $\vec b = \hat i + 1\hat j + 2\hat k$, $\vec c = 2\hat j + 3\hat k$ দ্বারা গঠিত সামান্তরিক ঘনবস্তুর আয়তন কত ঘন একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5 ঘন একক"},{"key":"b","text":"4 ঘন একক"},{"key":"c","text":"2 ঘন একক"},{"key":"d","text":"3 ঘন একক"}]$j$::jsonb, 'engine:AM1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 4) and not exists (select 1 from questions x where x.body = $j$$\vec a = 1\hat i + \hat j$, $\vec b = \hat i + 1\hat j + 2\hat k$, $\vec c = 2\hat j + 3\hat k$ দ্বারা গঠিত সামান্তরিক ঘনবস্তুর আয়তন কত ঘন একক?$j$ and x.source_note = 'engine:AM1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$আয়তন = |a·(b × c)| = |det[[1, 1, 0], [1, 1, 2], [0, 2, 3]]|।
= |1(1·3 − 2·2) − 1·(3)| = 4।

অন্যগুলো কেন নয়:
- **ক:** আয়তন = |a·(b×c)|।
- **গ:** দ্বিতীয় পদে ঋণাত্মক চিহ্ন।
- **ঘ:** পূর্ণ নির্ণায়ক লাগবে।

> আয়তন শূন্য হলে তিন ভেক্টর সমতলীয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = 1\hat i + \hat j$, $\vec b = \hat i + 1\hat j + 4\hat k$, $\vec c = 2\hat j + 5\hat k$ দ্বারা গঠিত সামান্তরিক ঘনবস্তুর আয়তন কত ঘন একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5 ঘন একক"},{"key":"b","text":"9 ঘন একক"},{"key":"c","text":"8 ঘন একক"},{"key":"d","text":"2 ঘন একক"}]$j$::jsonb, 'engine:AM1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 4) and not exists (select 1 from questions x where x.body = $j$$\vec a = 1\hat i + \hat j$, $\vec b = \hat i + 1\hat j + 4\hat k$, $\vec c = 2\hat j + 5\hat k$ দ্বারা গঠিত সামান্তরিক ঘনবস্তুর আয়তন কত ঘন একক?$j$ and x.source_note = 'engine:AM1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$আয়তন = |a·(b × c)| = |det[[1, 1, 0], [1, 1, 4], [0, 2, 5]]|।
= |1(1·5 − 4·2) − 1·(5)| = 8।

অন্যগুলো কেন নয়:
- **ক:** পূর্ণ নির্ণায়ক লাগবে।
- **খ:** আয়তন = |a·(b×c)|।
- **ঘ:** দ্বিতীয় পদে ঋণাত্মক চিহ্ন।

> আয়তন শূন্য হলে তিন ভেক্টর সমতলীয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = 2\hat i + \hat j$, $\vec b = \hat i + 3\hat j + 2\hat k$, $\vec c = 2\hat j + 3\hat k$ দ্বারা গঠিত সামান্তরিক ঘনবস্তুর আয়তন কত ঘন একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"13 ঘন একক"},{"key":"b","text":"18 ঘন একক"},{"key":"c","text":"8 ঘন একক"},{"key":"d","text":"7 ঘন একক"}]$j$::jsonb, 'engine:AM1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 4) and not exists (select 1 from questions x where x.body = $j$$\vec a = 2\hat i + \hat j$, $\vec b = \hat i + 3\hat j + 2\hat k$, $\vec c = 2\hat j + 3\hat k$ দ্বারা গঠিত সামান্তরিক ঘনবস্তুর আয়তন কত ঘন একক?$j$ and x.source_note = 'engine:AM1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$আয়তন = |a·(b × c)| = |det[[2, 1, 0], [1, 3, 2], [0, 2, 3]]|।
= |2(3·3 − 2·2) − 1·(3)| = 7।

অন্যগুলো কেন নয়:
- **ক:** দ্বিতীয় পদে ঋণাত্মক চিহ্ন।
- **খ:** পূর্ণ নির্ণায়ক লাগবে।
- **গ:** আয়তন = |a·(b×c)|।

> আয়তন শূন্য হলে তিন ভেক্টর সমতলীয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = 1\hat i + \hat j$, $\vec b = \hat i + 1\hat j + 2\hat k$, $\vec c = 2\hat j + 5\hat k$ দ্বারা গঠিত সামান্তরিক ঘনবস্তুর আয়তন কত ঘন একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6 ঘন একক"},{"key":"b","text":"8 ঘন একক"},{"key":"c","text":"4 ঘন একক"},{"key":"d","text":"5 ঘন একক"}]$j$::jsonb, 'engine:AM1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 4) and not exists (select 1 from questions x where x.body = $j$$\vec a = 1\hat i + \hat j$, $\vec b = \hat i + 1\hat j + 2\hat k$, $\vec c = 2\hat j + 5\hat k$ দ্বারা গঠিত সামান্তরিক ঘনবস্তুর আয়তন কত ঘন একক?$j$ and x.source_note = 'engine:AM1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$আয়তন = |a·(b × c)| = |det[[1, 1, 0], [1, 1, 2], [0, 2, 5]]|।
= |1(1·5 − 2·2) − 1·(5)| = 4।

অন্যগুলো কেন নয়:
- **ক:** দ্বিতীয় পদে ঋণাত্মক চিহ্ন।
- **খ:** A common slip value — recheck each step.
- **ঘ:** পূর্ণ নির্ণায়ক লাগবে।

> আয়তন শূন্য হলে তিন ভেক্টর সমতলীয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = 1\hat i + \hat j$, $\vec b = \hat i + 3\hat j + 4\hat k$, $\vec c = 1\hat j + 3\hat k$ দ্বারা গঠিত সামান্তরিক ঘনবস্তুর আয়তন কত ঘন একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3 ঘন একক"},{"key":"b","text":"2 ঘন একক"},{"key":"c","text":"9 ঘন একক"},{"key":"d","text":"8 ঘন একক"}]$j$::jsonb, 'engine:AM1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 4) and not exists (select 1 from questions x where x.body = $j$$\vec a = 1\hat i + \hat j$, $\vec b = \hat i + 3\hat j + 4\hat k$, $\vec c = 1\hat j + 3\hat k$ দ্বারা গঠিত সামান্তরিক ঘনবস্তুর আয়তন কত ঘন একক?$j$ and x.source_note = 'engine:AM1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$আয়তন = |a·(b × c)| = |det[[1, 1, 0], [1, 3, 4], [0, 1, 3]]|।
= |1(3·3 − 4·1) − 1·(3)| = 2।

অন্যগুলো কেন নয়:
- **ক:** আয়তন = |a·(b×c)|।
- **গ:** পূর্ণ নির্ণায়ক লাগবে।
- **ঘ:** দ্বিতীয় পদে ঋণাত্মক চিহ্ন।

> আয়তন শূন্য হলে তিন ভেক্টর সমতলীয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = 2\hat i + \hat j$, $\vec b = \hat i + 1\hat j + 2\hat k$, $\vec c = 1\hat j + 5\hat k$ দ্বারা গঠিত সামান্তরিক ঘনবস্তুর আয়তন কত ঘন একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"11 ঘন একক"},{"key":"b","text":"2 ঘন একক"},{"key":"c","text":"1 ঘন একক"},{"key":"d","text":"10 ঘন একক"}]$j$::jsonb, 'engine:AM1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 4) and not exists (select 1 from questions x where x.body = $j$$\vec a = 2\hat i + \hat j$, $\vec b = \hat i + 1\hat j + 2\hat k$, $\vec c = 1\hat j + 5\hat k$ দ্বারা গঠিত সামান্তরিক ঘনবস্তুর আয়তন কত ঘন একক?$j$ and x.source_note = 'engine:AM1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$আয়তন = |a·(b × c)| = |det[[2, 1, 0], [1, 1, 2], [0, 1, 5]]|।
= |2(1·5 − 2·1) − 1·(5)| = 1।

অন্যগুলো কেন নয়:
- **ক:** দ্বিতীয় পদে ঋণাত্মক চিহ্ন।
- **খ:** আয়তন = |a·(b×c)|।
- **ঘ:** পূর্ণ নির্ণায়ক লাগবে।

> আয়তন শূন্য হলে তিন ভেক্টর সমতলীয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = 1\hat i + \hat j$, $\vec b = \hat i + 1\hat j + 4\hat k$, $\vec c = 2\hat j + 5\hat k$ দ্বারা গঠিত সামান্তরিক ঘনবস্তুর আয়তন কত ঘন একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8 ঘন একক"},{"key":"b","text":"2 ঘন একক"},{"key":"c","text":"9 ঘন একক"},{"key":"d","text":"5 ঘন একক"}]$j$::jsonb, 'engine:AM1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 4) and not exists (select 1 from questions x where x.body = $j$$\vec a = 1\hat i + \hat j$, $\vec b = \hat i + 1\hat j + 4\hat k$, $\vec c = 2\hat j + 5\hat k$ দ্বারা গঠিত সামান্তরিক ঘনবস্তুর আয়তন কত ঘন একক?$j$ and x.source_note = 'engine:AM1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$আয়তন = |a·(b × c)| = |det[[1, 1, 0], [1, 1, 4], [0, 2, 5]]|।
= |1(1·5 − 4·2) − 1·(5)| = 8।

অন্যগুলো কেন নয়:
- **খ:** দ্বিতীয় পদে ঋণাত্মক চিহ্ন।
- **গ:** আয়তন = |a·(b×c)|।
- **ঘ:** পূর্ণ নির্ণায়ক লাগবে।

> আয়তন শূন্য হলে তিন ভেক্টর সমতলীয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.2.3.t001', pg_temp.tid('hmath1', 2, 3), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM1.2.3.t001","topic":3,"level":3,"vars":{"p":{"set":[2,3,4]},"q":{"set":[1,2,3]},"r":{"set":[1,2]},"s":{"set":[3,5]}},"variants":[{"stems":["$\\vec a = {p}\\hat i + {q}\\hat j$ এবং $\\vec b = {r}\\hat i + m\\hat j$ লম্ব হলে এবং $\\vec c = \\hat i + {s}\\hat j$ হলে $\\vec b\\cdot\\vec c$ কত?"],"answer":"r - s*p*r/q","format":"r2","positive":false,"distractors":[{"expr":"r + s*p*r/q","why":"m = −pr/q, ঋণাত্মক।"},{"expr":"-p*r/q","why":"এটা শুধু m।"},{"expr":"r*s - p*r/q","why":"b·c = r·1 + m·s।"}],"solution":["লম্ব: {p}·{r} + {q}m = 0 → m = {=-p*r/q|r2}।","b·c = {r} + {s}m ≈ {=r - s*p*r/q|r2}।"]}],"concept":["লম্ব হওয়ার শর্ত a·b = 0 আগে ব্যবহার করো।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = 2\hat i + 2\hat j$ এবং $\vec b = 1\hat i + m\hat j$ লম্ব হলে এবং $\vec c = \hat i + 3\hat j$ হলে $\vec b\cdot\vec c$ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2"},{"key":"b","text":"−2"},{"key":"c","text":"4"},{"key":"d","text":"−1"}]$j$::jsonb, 'engine:AM1.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$$\vec a = 2\hat i + 2\hat j$ এবং $\vec b = 1\hat i + m\hat j$ লম্ব হলে এবং $\vec c = \hat i + 3\hat j$ হলে $\vec b\cdot\vec c$ কত?$j$ and x.source_note = 'engine:AM1.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$লম্ব: 2·1 + 2m = 0 → m = −1।
b·c = 1 + 3m ≈ −2।

অন্যগুলো কেন নয়:
- **ক:** b·c = r·1 + m·s।
- **গ:** m = −pr/q, ঋণাত্মক।
- **ঘ:** এটা শুধু m।

> লম্ব হওয়ার শর্ত a·b = 0 আগে ব্যবহার করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = 2\hat i + 3\hat j$ এবং $\vec b = 2\hat i + m\hat j$ লম্ব হলে এবং $\vec c = \hat i + 3\hat j$ হলে $\vec b\cdot\vec c$ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.67"},{"key":"b","text":"−1.33"},{"key":"c","text":"−2"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:AM1.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$$\vec a = 2\hat i + 3\hat j$ এবং $\vec b = 2\hat i + m\hat j$ লম্ব হলে এবং $\vec c = \hat i + 3\hat j$ হলে $\vec b\cdot\vec c$ কত?$j$ and x.source_note = 'engine:AM1.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$লম্ব: 2·2 + 3m = 0 → m = −1.33।
b·c = 2 + 3m ≈ −2।

অন্যগুলো কেন নয়:
- **ক:** b·c = r·1 + m·s।
- **খ:** এটা শুধু m।
- **ঘ:** m = −pr/q, ঋণাত্মক।

> লম্ব হওয়ার শর্ত a·b = 0 আগে ব্যবহার করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = 2\hat i + 1\hat j$ এবং $\vec b = 2\hat i + m\hat j$ লম্ব হলে এবং $\vec c = \hat i + 3\hat j$ হলে $\vec b\cdot\vec c$ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−4"},{"key":"b","text":"14"},{"key":"c","text":"−10"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:AM1.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$$\vec a = 2\hat i + 1\hat j$ এবং $\vec b = 2\hat i + m\hat j$ লম্ব হলে এবং $\vec c = \hat i + 3\hat j$ হলে $\vec b\cdot\vec c$ কত?$j$ and x.source_note = 'engine:AM1.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$লম্ব: 2·2 + 1m = 0 → m = −4।
b·c = 2 + 3m ≈ −10।

অন্যগুলো কেন নয়:
- **ক:** এটা শুধু m।
- **খ:** m = −pr/q, ঋণাত্মক।
- **ঘ:** b·c = r·1 + m·s।

> লম্ব হওয়ার শর্ত a·b = 0 আগে ব্যবহার করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = 3\hat i + 3\hat j$ এবং $\vec b = 2\hat i + m\hat j$ লম্ব হলে এবং $\vec c = \hat i + 5\hat j$ হলে $\vec b\cdot\vec c$ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"12"},{"key":"b","text":"−2"},{"key":"c","text":"8"},{"key":"d","text":"−8"}]$j$::jsonb, 'engine:AM1.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$$\vec a = 3\hat i + 3\hat j$ এবং $\vec b = 2\hat i + m\hat j$ লম্ব হলে এবং $\vec c = \hat i + 5\hat j$ হলে $\vec b\cdot\vec c$ কত?$j$ and x.source_note = 'engine:AM1.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$লম্ব: 3·2 + 3m = 0 → m = −2।
b·c = 2 + 5m ≈ −8।

অন্যগুলো কেন নয়:
- **ক:** m = −pr/q, ঋণাত্মক।
- **খ:** এটা শুধু m।
- **গ:** b·c = r·1 + m·s।

> লম্ব হওয়ার শর্ত a·b = 0 আগে ব্যবহার করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = 2\hat i + 3\hat j$ এবং $\vec b = 2\hat i + m\hat j$ লম্ব হলে এবং $\vec c = \hat i + 5\hat j$ হলে $\vec b\cdot\vec c$ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8.67"},{"key":"b","text":"−4.67"},{"key":"c","text":"−9.33"},{"key":"d","text":"−1.33"}]$j$::jsonb, 'engine:AM1.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$$\vec a = 2\hat i + 3\hat j$ এবং $\vec b = 2\hat i + m\hat j$ লম্ব হলে এবং $\vec c = \hat i + 5\hat j$ হলে $\vec b\cdot\vec c$ কত?$j$ and x.source_note = 'engine:AM1.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$লম্ব: 2·2 + 3m = 0 → m = −1.33।
b·c = 2 + 5m ≈ −4.67।

অন্যগুলো কেন নয়:
- **ক:** m = −pr/q, ঋণাত্মক।
- **গ:** A common slip value — recheck each step.
- **ঘ:** এটা শুধু m।

> লম্ব হওয়ার শর্ত a·b = 0 আগে ব্যবহার করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = 2\hat i + 3\hat j$ এবং $\vec b = 1\hat i + m\hat j$ লম্ব হলে এবং $\vec c = \hat i + 3\hat j$ হলে $\vec b\cdot\vec c$ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.33"},{"key":"b","text":"3"},{"key":"c","text":"−0.67"},{"key":"d","text":"−1"}]$j$::jsonb, 'engine:AM1.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$$\vec a = 2\hat i + 3\hat j$ এবং $\vec b = 1\hat i + m\hat j$ লম্ব হলে এবং $\vec c = \hat i + 3\hat j$ হলে $\vec b\cdot\vec c$ কত?$j$ and x.source_note = 'engine:AM1.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$লম্ব: 2·1 + 3m = 0 → m = −0.67।
b·c = 1 + 3m ≈ −1।

অন্যগুলো কেন নয়:
- **ক:** b·c = r·1 + m·s।
- **খ:** m = −pr/q, ঋণাত্মক।
- **গ:** এটা শুধু m।

> লম্ব হওয়ার শর্ত a·b = 0 আগে ব্যবহার করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = 2\hat i + 3\hat j$ এবং $\vec b = 1\hat i + m\hat j$ লম্ব হলে এবং $\vec c = \hat i + 3\hat j$ হলে $\vec b\cdot\vec c$ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−0.67"},{"key":"b","text":"3"},{"key":"c","text":"−1"},{"key":"d","text":"2.33"}]$j$::jsonb, 'engine:AM1.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$$\vec a = 2\hat i + 3\hat j$ এবং $\vec b = 1\hat i + m\hat j$ লম্ব হলে এবং $\vec c = \hat i + 3\hat j$ হলে $\vec b\cdot\vec c$ কত?$j$ and x.source_note = 'engine:AM1.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$লম্ব: 2·1 + 3m = 0 → m = −0.67।
b·c = 1 + 3m ≈ −1।

অন্যগুলো কেন নয়:
- **ক:** এটা শুধু m।
- **খ:** m = −pr/q, ঋণাত্মক।
- **ঘ:** b·c = r·1 + m·s।

> লম্ব হওয়ার শর্ত a·b = 0 আগে ব্যবহার করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = 4\hat i + 1\hat j$ এবং $\vec b = 1\hat i + m\hat j$ লম্ব হলে এবং $\vec c = \hat i + 5\hat j$ হলে $\vec b\cdot\vec c$ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−4"},{"key":"b","text":"1"},{"key":"c","text":"−19"},{"key":"d","text":"21"}]$j$::jsonb, 'engine:AM1.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$$\vec a = 4\hat i + 1\hat j$ এবং $\vec b = 1\hat i + m\hat j$ লম্ব হলে এবং $\vec c = \hat i + 5\hat j$ হলে $\vec b\cdot\vec c$ কত?$j$ and x.source_note = 'engine:AM1.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$লম্ব: 4·1 + 1m = 0 → m = −4।
b·c = 1 + 5m ≈ −19।

অন্যগুলো কেন নয়:
- **ক:** এটা শুধু m।
- **খ:** b·c = r·1 + m·s।
- **ঘ:** m = −pr/q, ঋণাত্মক।

> লম্ব হওয়ার শর্ত a·b = 0 আগে ব্যবহার করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = 4\hat i + 1\hat j$ এবং $\vec b = 2\hat i + m\hat j$ লম্ব হলে এবং $\vec c = \hat i + 5\hat j$ হলে $\vec b\cdot\vec c$ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"42"},{"key":"b","text":"−8"},{"key":"c","text":"2"},{"key":"d","text":"−38"}]$j$::jsonb, 'engine:AM1.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$$\vec a = 4\hat i + 1\hat j$ এবং $\vec b = 2\hat i + m\hat j$ লম্ব হলে এবং $\vec c = \hat i + 5\hat j$ হলে $\vec b\cdot\vec c$ কত?$j$ and x.source_note = 'engine:AM1.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$লম্ব: 4·2 + 1m = 0 → m = −8।
b·c = 2 + 5m ≈ −38।

অন্যগুলো কেন নয়:
- **ক:** m = −pr/q, ঋণাত্মক।
- **খ:** এটা শুধু m।
- **গ:** b·c = r·1 + m·s।

> লম্ব হওয়ার শর্ত a·b = 0 আগে ব্যবহার করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = 3\hat i + 3\hat j$ এবং $\vec b = 2\hat i + m\hat j$ লম্ব হলে এবং $\vec c = \hat i + 5\hat j$ হলে $\vec b\cdot\vec c$ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"12"},{"key":"b","text":"−2"},{"key":"c","text":"−8"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:AM1.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 3) and not exists (select 1 from questions x where x.body = $j$$\vec a = 3\hat i + 3\hat j$ এবং $\vec b = 2\hat i + m\hat j$ লম্ব হলে এবং $\vec c = \hat i + 5\hat j$ হলে $\vec b\cdot\vec c$ কত?$j$ and x.source_note = 'engine:AM1.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$লম্ব: 3·2 + 3m = 0 → m = −2।
b·c = 2 + 5m ≈ −8।

অন্যগুলো কেন নয়:
- **ক:** m = −pr/q, ঋণাত্মক।
- **খ:** এটা শুধু m।
- **ঘ:** b·c = r·1 + m·s।

> লম্ব হওয়ার শর্ত a·b = 0 আগে ব্যবহার করো।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.2.2.t001', pg_temp.tid('hmath1', 2, 2), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM1.2.2.t001","topic":2,"level":3,"vars":{"x":{"set":[1,2,3]},"y":{"set":[2,4]},"z":{"set":[2,4,6]}},"variants":[{"stems":["$\\vec r = {x}\\hat i - {y}\\hat j + {z}\\hat k$ ভেক্টরটি z অক্ষের সাথে কত ডিগ্রি কোণ উৎপন্ন করে?"],"answer":"acos(z/sqrt(x*x + y*y + z*z))","format":"r1","positive":true,"distractors":[{"expr":"acos(x/sqrt(x*x + y*y + z*z))","why":"এটা x অক্ষের সাথে কোণ।"},{"expr":"asin(z/sqrt(x*x + y*y + z*z))","why":"দিক কোসাইন cos γ = z/|r|।"},{"expr":"atan(z/x)","why":"ত্রিমাত্রিক — |r| দিয়ে ভাগ।"}],"solution":["|r| = √({x}² + {y}² + {z}²) ≈ {=sqrt(x*x + y*y + z*z)|r2}।","cos γ = {z}/|r| → γ ≈ {=acos(z/sqrt(x*x + y*y + z*z))|r1}°।"],"unit":"°"}],"concept":["l² + m² + n² = 1।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec r = 3\hat i - 4\hat j + 6\hat k$ ভেক্টরটি z অক্ষের সাথে কত ডিগ্রি কোণ উৎপন্ন করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"67.4 °"},{"key":"b","text":"39.8 °"},{"key":"c","text":"63.4 °"},{"key":"d","text":"50.2 °"}]$j$::jsonb, 'engine:AM1.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 2) and not exists (select 1 from questions x where x.body = $j$$\vec r = 3\hat i - 4\hat j + 6\hat k$ ভেক্টরটি z অক্ষের সাথে কত ডিগ্রি কোণ উৎপন্ন করে?$j$ and x.source_note = 'engine:AM1.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$|r| = √(3² + 4² + 6²) ≈ 7.81।
cos γ = 6/|r| → γ ≈ 39.8°।

অন্যগুলো কেন নয়:
- **ক:** এটা x অক্ষের সাথে কোণ।
- **গ:** ত্রিমাত্রিক — |r| দিয়ে ভাগ।
- **ঘ:** দিক কোসাইন cos γ = z/|r|।

> l² + m² + n² = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec r = 1\hat i - 2\hat j + 6\hat k$ ভেক্টরটি z অক্ষের সাথে কত ডিগ্রি কোণ উৎপন্ন করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"80.5 °"},{"key":"b","text":"20.4 °"},{"key":"c","text":"81 °"},{"key":"d","text":"69.6 °"}]$j$::jsonb, 'engine:AM1.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 2) and not exists (select 1 from questions x where x.body = $j$$\vec r = 1\hat i - 2\hat j + 6\hat k$ ভেক্টরটি z অক্ষের সাথে কত ডিগ্রি কোণ উৎপন্ন করে?$j$ and x.source_note = 'engine:AM1.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$|r| = √(1² + 2² + 6²) ≈ 6.4।
cos γ = 6/|r| → γ ≈ 20.4°।

অন্যগুলো কেন নয়:
- **ক:** ত্রিমাত্রিক — |r| দিয়ে ভাগ।
- **গ:** এটা x অক্ষের সাথে কোণ।
- **ঘ:** দিক কোসাইন cos γ = z/|r|।

> l² + m² + n² = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec r = 1\hat i - 4\hat j + 4\hat k$ ভেক্টরটি z অক্ষের সাথে কত ডিগ্রি কোণ উৎপন্ন করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"45.9 °"},{"key":"b","text":"76 °"},{"key":"c","text":"44.1 °"},{"key":"d","text":"80 °"}]$j$::jsonb, 'engine:AM1.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 2) and not exists (select 1 from questions x where x.body = $j$$\vec r = 1\hat i - 4\hat j + 4\hat k$ ভেক্টরটি z অক্ষের সাথে কত ডিগ্রি কোণ উৎপন্ন করে?$j$ and x.source_note = 'engine:AM1.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$|r| = √(1² + 4² + 4²) ≈ 5.74।
cos γ = 4/|r| → γ ≈ 45.9°।

অন্যগুলো কেন নয়:
- **খ:** ত্রিমাত্রিক — |r| দিয়ে ভাগ।
- **গ:** দিক কোসাইন cos γ = z/|r|।
- **ঘ:** এটা x অক্ষের সাথে কোণ।

> l² + m² + n² = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec r = 1\hat i - 2\hat j + 4\hat k$ ভেক্টরটি z অক্ষের সাথে কত ডিগ্রি কোণ উৎপন্ন করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"60.8 °"},{"key":"b","text":"29.2 °"},{"key":"c","text":"77.4 °"},{"key":"d","text":"76 °"}]$j$::jsonb, 'engine:AM1.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 2) and not exists (select 1 from questions x where x.body = $j$$\vec r = 1\hat i - 2\hat j + 4\hat k$ ভেক্টরটি z অক্ষের সাথে কত ডিগ্রি কোণ উৎপন্ন করে?$j$ and x.source_note = 'engine:AM1.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$|r| = √(1² + 2² + 4²) ≈ 4.58।
cos γ = 4/|r| → γ ≈ 29.2°।

অন্যগুলো কেন নয়:
- **ক:** দিক কোসাইন cos γ = z/|r|।
- **গ:** এটা x অক্ষের সাথে কোণ।
- **ঘ:** ত্রিমাত্রিক — |r| দিয়ে ভাগ।

> l² + m² + n² = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec r = 1\hat i - 2\hat j + 2\hat k$ ভেক্টরটি z অক্ষের সাথে কত ডিগ্রি কোণ উৎপন্ন করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"63.4 °"},{"key":"b","text":"41.8 °"},{"key":"c","text":"70.5 °"},{"key":"d","text":"48.2 °"}]$j$::jsonb, 'engine:AM1.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 2) and not exists (select 1 from questions x where x.body = $j$$\vec r = 1\hat i - 2\hat j + 2\hat k$ ভেক্টরটি z অক্ষের সাথে কত ডিগ্রি কোণ উৎপন্ন করে?$j$ and x.source_note = 'engine:AM1.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$|r| = √(1² + 2² + 2²) ≈ 3।
cos γ = 2/|r| → γ ≈ 48.2°।

অন্যগুলো কেন নয়:
- **ক:** ত্রিমাত্রিক — |r| দিয়ে ভাগ।
- **খ:** দিক কোসাইন cos γ = z/|r|।
- **গ:** এটা x অক্ষের সাথে কোণ।

> l² + m² + n² = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec r = 2\hat i - 4\hat j + 6\hat k$ ভেক্টরটি z অক্ষের সাথে কত ডিগ্রি কোণ উৎপন্ন করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"36.7 °"},{"key":"b","text":"71.6 °"},{"key":"c","text":"53.3 °"},{"key":"d","text":"74.5 °"}]$j$::jsonb, 'engine:AM1.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 2) and not exists (select 1 from questions x where x.body = $j$$\vec r = 2\hat i - 4\hat j + 6\hat k$ ভেক্টরটি z অক্ষের সাথে কত ডিগ্রি কোণ উৎপন্ন করে?$j$ and x.source_note = 'engine:AM1.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$|r| = √(2² + 4² + 6²) ≈ 7.48।
cos γ = 6/|r| → γ ≈ 36.7°।

অন্যগুলো কেন নয়:
- **খ:** ত্রিমাত্রিক — |r| দিয়ে ভাগ।
- **গ:** দিক কোসাইন cos γ = z/|r|।
- **ঘ:** এটা x অক্ষের সাথে কোণ।

> l² + m² + n² = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec r = 1\hat i - 2\hat j + 4\hat k$ ভেক্টরটি z অক্ষের সাথে কত ডিগ্রি কোণ উৎপন্ন করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"29.2 °"},{"key":"b","text":"77.4 °"},{"key":"c","text":"60.8 °"},{"key":"d","text":"76 °"}]$j$::jsonb, 'engine:AM1.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 2) and not exists (select 1 from questions x where x.body = $j$$\vec r = 1\hat i - 2\hat j + 4\hat k$ ভেক্টরটি z অক্ষের সাথে কত ডিগ্রি কোণ উৎপন্ন করে?$j$ and x.source_note = 'engine:AM1.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$|r| = √(1² + 2² + 4²) ≈ 4.58।
cos γ = 4/|r| → γ ≈ 29.2°।

অন্যগুলো কেন নয়:
- **খ:** এটা x অক্ষের সাথে কোণ।
- **গ:** দিক কোসাইন cos γ = z/|r|।
- **ঘ:** ত্রিমাত্রিক — |r| দিয়ে ভাগ।

> l² + m² + n² = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec r = 2\hat i - 2\hat j + 6\hat k$ ভেক্টরটি z অক্ষের সাথে কত ডিগ্রি কোণ উৎপন্ন করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"25.2 °"},{"key":"b","text":"72.5 °"},{"key":"c","text":"71.6 °"},{"key":"d","text":"64.8 °"}]$j$::jsonb, 'engine:AM1.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 2) and not exists (select 1 from questions x where x.body = $j$$\vec r = 2\hat i - 2\hat j + 6\hat k$ ভেক্টরটি z অক্ষের সাথে কত ডিগ্রি কোণ উৎপন্ন করে?$j$ and x.source_note = 'engine:AM1.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$|r| = √(2² + 2² + 6²) ≈ 6.63।
cos γ = 6/|r| → γ ≈ 25.2°।

অন্যগুলো কেন নয়:
- **খ:** এটা x অক্ষের সাথে কোণ।
- **গ:** ত্রিমাত্রিক — |r| দিয়ে ভাগ।
- **ঘ:** দিক কোসাইন cos γ = z/|r|।

> l² + m² + n² = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec r = 3\hat i - 4\hat j + 6\hat k$ ভেক্টরটি z অক্ষের সাথে কত ডিগ্রি কোণ উৎপন্ন করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"67.4 °"},{"key":"b","text":"39.8 °"},{"key":"c","text":"50.2 °"},{"key":"d","text":"63.4 °"}]$j$::jsonb, 'engine:AM1.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 2) and not exists (select 1 from questions x where x.body = $j$$\vec r = 3\hat i - 4\hat j + 6\hat k$ ভেক্টরটি z অক্ষের সাথে কত ডিগ্রি কোণ উৎপন্ন করে?$j$ and x.source_note = 'engine:AM1.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$|r| = √(3² + 4² + 6²) ≈ 7.81।
cos γ = 6/|r| → γ ≈ 39.8°।

অন্যগুলো কেন নয়:
- **ক:** এটা x অক্ষের সাথে কোণ।
- **গ:** দিক কোসাইন cos γ = z/|r|।
- **ঘ:** ত্রিমাত্রিক — |r| দিয়ে ভাগ।

> l² + m² + n² = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec r = 1\hat i - 4\hat j + 6\hat k$ ভেক্টরটি z অক্ষের সাথে কত ডিগ্রি কোণ উৎপন্ন করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"55.5 °"},{"key":"b","text":"82.1 °"},{"key":"c","text":"80.5 °"},{"key":"d","text":"34.5 °"}]$j$::jsonb, 'engine:AM1.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 2) and not exists (select 1 from questions x where x.body = $j$$\vec r = 1\hat i - 4\hat j + 6\hat k$ ভেক্টরটি z অক্ষের সাথে কত ডিগ্রি কোণ উৎপন্ন করে?$j$ and x.source_note = 'engine:AM1.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$|r| = √(1² + 4² + 6²) ≈ 7.28।
cos γ = 6/|r| → γ ≈ 34.5°।

অন্যগুলো কেন নয়:
- **ক:** দিক কোসাইন cos γ = z/|r|।
- **খ:** এটা x অক্ষের সাথে কোণ।
- **গ:** ত্রিমাত্রিক — |r| দিয়ে ভাগ।

> l² + m² + n² = 1।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.2.5.t001', pg_temp.tid('hmath1', 2, 5), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM1.2.5.t001","topic":5,"level":3,"vars":{"a":{"set":[1,2]},"b":{"set":[2,3]},"c":{"set":[1,4]},"n1":{"set":[2,3]},"n2":{"set":[1,2]},"n3":{"set":[2,6]}},"variants":[{"stems":["({a}, {b}, {c}) বিন্দুগামী এবং ${n1}\\hat i + {n2}\\hat j + {n3}\\hat k$ অভিলম্ববিশিষ্ট তলটি মূলবিন্দু থেকে কত দূরে?"],"answer":"abs(a*n1 + b*n2 + c*n3)/sqrt(n1*n1 + n2*n2 + n3*n3)","format":"r2","positive":true,"distractors":[{"expr":"abs(a*n1 + b*n2 + c*n3)","why":"অভিলম্বের মান দিয়ে ভাগ।"},{"expr":"sqrt(a*a + b*b + c*c)","why":"এটা বিন্দুর দূরত্ব, তলের নয়।"},{"expr":"abs(a*n1 + b*n2 + c*n3)/(n1*n1 + n2*n2 + n3*n3)","why":"|n| দিয়ে ভাগ, |n|² নয়।"}],"solution":["তল: {n1}x + {n2}y + {n3}z = {=a*n1 + b*n2 + c*n3|int}।","দূরত্ব = {=a*n1 + b*n2 + c*n3|int}/√{=n1*n1 + n2*n2 + n3*n3|int} ≈ {=abs(a*n1 + b*n2 + c*n3)/sqrt(n1*n1 + n2*n2 + n3*n3)|r2}।"]}],"concept":["r·n̂ = d — d হলো মূলবিন্দু থেকে লম্ব দূরত্ব।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(2, 3, 1) বিন্দুগামী এবং $2\hat i + 1\hat j + 2\hat k$ অভিলম্ববিশিষ্ট তলটি মূলবিন্দু থেকে কত দূরে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1"},{"key":"b","text":"9"},{"key":"c","text":"3.74"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:AM1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 5) and not exists (select 1 from questions x where x.body = $j$(2, 3, 1) বিন্দুগামী এবং $2\hat i + 1\hat j + 2\hat k$ অভিলম্ববিশিষ্ট তলটি মূলবিন্দু থেকে কত দূরে?$j$ and x.source_note = 'engine:AM1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$তল: 2x + 1y + 2z = 9।
দূরত্ব = 9/√9 ≈ 3।

অন্যগুলো কেন নয়:
- **ক:** |n| দিয়ে ভাগ, |n|² নয়।
- **খ:** অভিলম্বের মান দিয়ে ভাগ।
- **গ:** এটা বিন্দুর দূরত্ব, তলের নয়।

> r·n̂ = d — d হলো মূলবিন্দু থেকে লম্ব দূরত্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(2, 2, 1) বিন্দুগামী এবং $3\hat i + 1\hat j + 6\hat k$ অভিলম্ববিশিষ্ট তলটি মূলবিন্দু থেকে কত দূরে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"14"},{"key":"b","text":"3"},{"key":"c","text":"2.06"},{"key":"d","text":"0.3"}]$j$::jsonb, 'engine:AM1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 5) and not exists (select 1 from questions x where x.body = $j$(2, 2, 1) বিন্দুগামী এবং $3\hat i + 1\hat j + 6\hat k$ অভিলম্ববিশিষ্ট তলটি মূলবিন্দু থেকে কত দূরে?$j$ and x.source_note = 'engine:AM1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$তল: 3x + 1y + 6z = 14।
দূরত্ব = 14/√46 ≈ 2.06।

অন্যগুলো কেন নয়:
- **ক:** অভিলম্বের মান দিয়ে ভাগ।
- **খ:** এটা বিন্দুর দূরত্ব, তলের নয়।
- **ঘ:** |n| দিয়ে ভাগ, |n|² নয়।

> r·n̂ = d — d হলো মূলবিন্দু থেকে লম্ব দূরত্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(2, 3, 1) বিন্দুগামী এবং $2\hat i + 2\hat j + 2\hat k$ অভিলম্ববিশিষ্ট তলটি মূলবিন্দু থেকে কত দূরে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1"},{"key":"b","text":"3.74"},{"key":"c","text":"3.46"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:AM1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 5) and not exists (select 1 from questions x where x.body = $j$(2, 3, 1) বিন্দুগামী এবং $2\hat i + 2\hat j + 2\hat k$ অভিলম্ববিশিষ্ট তলটি মূলবিন্দু থেকে কত দূরে?$j$ and x.source_note = 'engine:AM1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$তল: 2x + 2y + 2z = 12।
দূরত্ব = 12/√12 ≈ 3.46।

অন্যগুলো কেন নয়:
- **ক:** |n| দিয়ে ভাগ, |n|² নয়।
- **খ:** এটা বিন্দুর দূরত্ব, তলের নয়।
- **ঘ:** অভিলম্বের মান দিয়ে ভাগ।

> r·n̂ = d — d হলো মূলবিন্দু থেকে লম্ব দূরত্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(2, 3, 1) বিন্দুগামী এবং $2\hat i + 2\hat j + 2\hat k$ অভিলম্ববিশিষ্ট তলটি মূলবিন্দু থেকে কত দূরে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.74"},{"key":"b","text":"1"},{"key":"c","text":"3.46"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:AM1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 5) and not exists (select 1 from questions x where x.body = $j$(2, 3, 1) বিন্দুগামী এবং $2\hat i + 2\hat j + 2\hat k$ অভিলম্ববিশিষ্ট তলটি মূলবিন্দু থেকে কত দূরে?$j$ and x.source_note = 'engine:AM1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$তল: 2x + 2y + 2z = 12।
দূরত্ব = 12/√12 ≈ 3.46।

অন্যগুলো কেন নয়:
- **ক:** এটা বিন্দুর দূরত্ব, তলের নয়।
- **খ:** |n| দিয়ে ভাগ, |n|² নয়।
- **ঘ:** অভিলম্বের মান দিয়ে ভাগ।

> r·n̂ = d — d হলো মূলবিন্দু থেকে লম্ব দূরত্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(2, 3, 4) বিন্দুগামী এবং $3\hat i + 2\hat j + 2\hat k$ অভিলম্ববিশিষ্ট তলটি মূলবিন্দু থেকে কত দূরে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"20"},{"key":"b","text":"5.39"},{"key":"c","text":"4.85"},{"key":"d","text":"1.18"}]$j$::jsonb, 'engine:AM1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 5) and not exists (select 1 from questions x where x.body = $j$(2, 3, 4) বিন্দুগামী এবং $3\hat i + 2\hat j + 2\hat k$ অভিলম্ববিশিষ্ট তলটি মূলবিন্দু থেকে কত দূরে?$j$ and x.source_note = 'engine:AM1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$তল: 3x + 2y + 2z = 20।
দূরত্ব = 20/√17 ≈ 4.85।

অন্যগুলো কেন নয়:
- **ক:** অভিলম্বের মান দিয়ে ভাগ।
- **খ:** এটা বিন্দুর দূরত্ব, তলের নয়।
- **ঘ:** |n| দিয়ে ভাগ, |n|² নয়।

> r·n̂ = d — d হলো মূলবিন্দু থেকে লম্ব দূরত্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(2, 3, 1) বিন্দুগামী এবং $3\hat i + 1\hat j + 2\hat k$ অভিলম্ববিশিষ্ট তলটি মূলবিন্দু থেকে কত দূরে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.79"},{"key":"b","text":"3.74"},{"key":"c","text":"2.94"},{"key":"d","text":"11"}]$j$::jsonb, 'engine:AM1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 5) and not exists (select 1 from questions x where x.body = $j$(2, 3, 1) বিন্দুগামী এবং $3\hat i + 1\hat j + 2\hat k$ অভিলম্ববিশিষ্ট তলটি মূলবিন্দু থেকে কত দূরে?$j$ and x.source_note = 'engine:AM1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$তল: 3x + 1y + 2z = 11।
দূরত্ব = 11/√14 ≈ 2.94।

অন্যগুলো কেন নয়:
- **ক:** |n| দিয়ে ভাগ, |n|² নয়।
- **খ:** এটা বিন্দুর দূরত্ব, তলের নয়।
- **ঘ:** অভিলম্বের মান দিয়ে ভাগ।

> r·n̂ = d — d হলো মূলবিন্দু থেকে লম্ব দূরত্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(2, 2, 4) বিন্দুগামী এবং $3\hat i + 2\hat j + 2\hat k$ অভিলম্ববিশিষ্ট তলটি মূলবিন্দু থেকে কত দূরে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"18"},{"key":"b","text":"1.06"},{"key":"c","text":"4.9"},{"key":"d","text":"4.37"}]$j$::jsonb, 'engine:AM1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 5) and not exists (select 1 from questions x where x.body = $j$(2, 2, 4) বিন্দুগামী এবং $3\hat i + 2\hat j + 2\hat k$ অভিলম্ববিশিষ্ট তলটি মূলবিন্দু থেকে কত দূরে?$j$ and x.source_note = 'engine:AM1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$তল: 3x + 2y + 2z = 18।
দূরত্ব = 18/√17 ≈ 4.37।

অন্যগুলো কেন নয়:
- **ক:** অভিলম্বের মান দিয়ে ভাগ।
- **খ:** |n| দিয়ে ভাগ, |n|² নয়।
- **গ:** এটা বিন্দুর দূরত্ব, তলের নয়।

> r·n̂ = d — d হলো মূলবিন্দু থেকে লম্ব দূরত্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(2, 2, 4) বিন্দুগামী এবং $2\hat i + 2\hat j + 2\hat k$ অভিলম্ববিশিষ্ট তলটি মূলবিন্দু থেকে কত দূরে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"16"},{"key":"b","text":"4.9"},{"key":"c","text":"1.33"},{"key":"d","text":"4.62"}]$j$::jsonb, 'engine:AM1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 5) and not exists (select 1 from questions x where x.body = $j$(2, 2, 4) বিন্দুগামী এবং $2\hat i + 2\hat j + 2\hat k$ অভিলম্ববিশিষ্ট তলটি মূলবিন্দু থেকে কত দূরে?$j$ and x.source_note = 'engine:AM1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$তল: 2x + 2y + 2z = 16।
দূরত্ব = 16/√12 ≈ 4.62।

অন্যগুলো কেন নয়:
- **ক:** অভিলম্বের মান দিয়ে ভাগ।
- **খ:** এটা বিন্দুর দূরত্ব, তলের নয়।
- **গ:** |n| দিয়ে ভাগ, |n|² নয়।

> r·n̂ = d — d হলো মূলবিন্দু থেকে লম্ব দূরত্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(2, 2, 1) বিন্দুগামী এবং $2\hat i + 2\hat j + 2\hat k$ অভিলম্ববিশিষ্ট তলটি মূলবিন্দু থেকে কত দূরে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10"},{"key":"b","text":"0.83"},{"key":"c","text":"3"},{"key":"d","text":"2.89"}]$j$::jsonb, 'engine:AM1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 5) and not exists (select 1 from questions x where x.body = $j$(2, 2, 1) বিন্দুগামী এবং $2\hat i + 2\hat j + 2\hat k$ অভিলম্ববিশিষ্ট তলটি মূলবিন্দু থেকে কত দূরে?$j$ and x.source_note = 'engine:AM1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$তল: 2x + 2y + 2z = 10।
দূরত্ব = 10/√12 ≈ 2.89।

অন্যগুলো কেন নয়:
- **ক:** অভিলম্বের মান দিয়ে ভাগ।
- **খ:** |n| দিয়ে ভাগ, |n|² নয়।
- **গ:** এটা বিন্দুর দূরত্ব, তলের নয়।

> r·n̂ = d — d হলো মূলবিন্দু থেকে লম্ব দূরত্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(2, 2, 4) বিন্দুগামী এবং $2\hat i + 1\hat j + 6\hat k$ অভিলম্ববিশিষ্ট তলটি মূলবিন্দু থেকে কত দূরে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.69"},{"key":"b","text":"4.9"},{"key":"c","text":"30"},{"key":"d","text":"0.73"}]$j$::jsonb, 'engine:AM1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 2, 5) and not exists (select 1 from questions x where x.body = $j$(2, 2, 4) বিন্দুগামী এবং $2\hat i + 1\hat j + 6\hat k$ অভিলম্ববিশিষ্ট তলটি মূলবিন্দু থেকে কত দূরে?$j$ and x.source_note = 'engine:AM1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$তল: 2x + 1y + 6z = 30।
দূরত্ব = 30/√41 ≈ 4.69।

অন্যগুলো কেন নয়:
- **খ:** এটা বিন্দুর দূরত্ব, তলের নয়।
- **গ:** অভিলম্বের মান দিয়ে ভাগ।
- **ঘ:** |n| দিয়ে ভাগ, |n|² নয়।

> r·n̂ = d — d হলো মূলবিন্দু থেকে লম্ব দূরত্ব।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.3.5.t001', pg_temp.tid('hmath1', 3, 5), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM1.3.5.t001","topic":5,"level":3,"vars":{"a":{"set":[3,5,8]},"b":{"set":[4,12,6]},"c":{"set":[2,5,10]},"x":{"set":[1,2,3]},"y":{"set":[2,4,5]}},"variants":[{"stems":["({x}, {y}) বিন্দু থেকে {a}x + {b}y − {c} = 0 রেখার লম্ব দূরত্ব কত?"],"answer":"abs(a*x + b*y - c)/sqrt(a*a + b*b)","format":"r2","positive":true,"distractors":[{"expr":"abs(a*x + b*y - c)/(a*a + b*b)","why":"হরে বর্গমূল।"},{"expr":"abs(a*x + b*y + c)/sqrt(a*a + b*b)","why":"c এর চিহ্ন ঋণাত্মক।"},{"expr":"abs(a*x + b*y - c)/(a + b)","why":"√(a² + b²)।"}],"solution":["d = |{a}·{x} + {b}·{y} − {c}|/√({a}² + {b}²) = {=abs(a*x + b*y - c)|int}/{=sqrt(a*a + b*b)|r2}।","≈ {=abs(a*x + b*y - c)/sqrt(a*a + b*b)|r2}।"]}],"concept":["দূরত্ব সবসময় ধনাত্মক — পরম মান।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(2, 4) বিন্দু থেকে 5x + 4y − 10 = 0 রেখার লম্ব দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.78"},{"key":"b","text":"0.39"},{"key":"c","text":"5.62"},{"key":"d","text":"2.5"}]$j$::jsonb, 'engine:AM1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 5) and not exists (select 1 from questions x where x.body = $j$(2, 4) বিন্দু থেকে 5x + 4y − 10 = 0 রেখার লম্ব দূরত্ব কত?$j$ and x.source_note = 'engine:AM1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$d = |5·2 + 4·4 − 10|/√(5² + 4²) = 16/6.4।
≈ 2.5।

অন্যগুলো কেন নয়:
- **ক:** √(a² + b²)।
- **খ:** হরে বর্গমূল।
- **গ:** c এর চিহ্ন ঋণাত্মক।

> দূরত্ব সবসময় ধনাত্মক — পরম মান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(3, 2) বিন্দু থেকে 5x + 4y − 2 = 0 রেখার লম্ব দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.51"},{"key":"b","text":"3.28"},{"key":"c","text":"2.33"},{"key":"d","text":"3.9"}]$j$::jsonb, 'engine:AM1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 5) and not exists (select 1 from questions x where x.body = $j$(3, 2) বিন্দু থেকে 5x + 4y − 2 = 0 রেখার লম্ব দূরত্ব কত?$j$ and x.source_note = 'engine:AM1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$d = |5·3 + 4·2 − 2|/√(5² + 4²) = 21/6.4।
≈ 3.28।

অন্যগুলো কেন নয়:
- **ক:** হরে বর্গমূল।
- **গ:** √(a² + b²)।
- **ঘ:** c এর চিহ্ন ঋণাত্মক।

> দূরত্ব সবসময় ধনাত্মক — পরম মান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(2, 5) বিন্দু থেকে 5x + 4y − 10 = 0 রেখার লম্ব দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.12"},{"key":"b","text":"2.22"},{"key":"c","text":"6.25"},{"key":"d","text":"0.49"}]$j$::jsonb, 'engine:AM1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 5) and not exists (select 1 from questions x where x.body = $j$(2, 5) বিন্দু থেকে 5x + 4y − 10 = 0 রেখার লম্ব দূরত্ব কত?$j$ and x.source_note = 'engine:AM1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$d = |5·2 + 4·5 − 10|/√(5² + 4²) = 20/6.4।
≈ 3.12।

অন্যগুলো কেন নয়:
- **খ:** √(a² + b²)।
- **গ:** c এর চিহ্ন ঋণাত্মক।
- **ঘ:** হরে বর্গমূল।

> দূরত্ব সবসময় ধনাত্মক — পরম মান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(3, 5) বিন্দু থেকে 8x + 4y − 5 = 0 রেখার লম্ব দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.36"},{"key":"b","text":"0.49"},{"key":"c","text":"5.48"},{"key":"d","text":"3.25"}]$j$::jsonb, 'engine:AM1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 5) and not exists (select 1 from questions x where x.body = $j$(3, 5) বিন্দু থেকে 8x + 4y − 5 = 0 রেখার লম্ব দূরত্ব কত?$j$ and x.source_note = 'engine:AM1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$d = |8·3 + 4·5 − 5|/√(8² + 4²) = 39/8.94।
≈ 4.36।

অন্যগুলো কেন নয়:
- **খ:** হরে বর্গমূল।
- **গ:** c এর চিহ্ন ঋণাত্মক।
- **ঘ:** √(a² + b²)।

> দূরত্ব সবসময় ধনাত্মক — পরম মান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(1, 5) বিন্দু থেকে 3x + 6y − 10 = 0 রেখার লম্ব দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.51"},{"key":"b","text":"2.56"},{"key":"c","text":"6.41"},{"key":"d","text":"3.43"}]$j$::jsonb, 'engine:AM1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 5) and not exists (select 1 from questions x where x.body = $j$(1, 5) বিন্দু থেকে 3x + 6y − 10 = 0 রেখার লম্ব দূরত্ব কত?$j$ and x.source_note = 'engine:AM1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$d = |3·1 + 6·5 − 10|/√(3² + 6²) = 23/6.71।
≈ 3.43।

অন্যগুলো কেন নয়:
- **ক:** হরে বর্গমূল।
- **খ:** √(a² + b²)।
- **গ:** c এর চিহ্ন ঋণাত্মক।

> দূরত্ব সবসময় ধনাত্মক — পরম মান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(3, 5) বিন্দু থেকে 8x + 12y − 10 = 0 রেখার লম্ব দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.36"},{"key":"b","text":"6.52"},{"key":"c","text":"3.7"},{"key":"d","text":"5.13"}]$j$::jsonb, 'engine:AM1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 5) and not exists (select 1 from questions x where x.body = $j$(3, 5) বিন্দু থেকে 8x + 12y − 10 = 0 রেখার লম্ব দূরত্ব কত?$j$ and x.source_note = 'engine:AM1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$d = |8·3 + 12·5 − 10|/√(8² + 12²) = 74/14.42।
≈ 5.13।

অন্যগুলো কেন নয়:
- **ক:** হরে বর্গমূল।
- **খ:** c এর চিহ্ন ঋণাত্মক।
- **গ:** √(a² + b²)।

> দূরত্ব সবসময় ধনাত্মক — পরম মান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(3, 4) বিন্দু থেকে 3x + 12y − 10 = 0 রেখার লম্ব দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5.42"},{"key":"b","text":"0.31"},{"key":"c","text":"3.13"},{"key":"d","text":"3.8"}]$j$::jsonb, 'engine:AM1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 5) and not exists (select 1 from questions x where x.body = $j$(3, 4) বিন্দু থেকে 3x + 12y − 10 = 0 রেখার লম্ব দূরত্ব কত?$j$ and x.source_note = 'engine:AM1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$d = |3·3 + 12·4 − 10|/√(3² + 12²) = 47/12.37।
≈ 3.8।

অন্যগুলো কেন নয়:
- **ক:** c এর চিহ্ন ঋণাত্মক।
- **খ:** হরে বর্গমূল।
- **গ:** √(a² + b²)।

> দূরত্ব সবসময় ধনাত্মক — পরম মান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(3, 5) বিন্দু থেকে 5x + 6y − 10 = 0 রেখার লম্ব দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.48"},{"key":"b","text":"0.57"},{"key":"c","text":"3.18"},{"key":"d","text":"7.04"}]$j$::jsonb, 'engine:AM1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 5) and not exists (select 1 from questions x where x.body = $j$(3, 5) বিন্দু থেকে 5x + 6y − 10 = 0 রেখার লম্ব দূরত্ব কত?$j$ and x.source_note = 'engine:AM1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$d = |5·3 + 6·5 − 10|/√(5² + 6²) = 35/7.81।
≈ 4.48।

অন্যগুলো কেন নয়:
- **খ:** হরে বর্গমূল।
- **গ:** √(a² + b²)।
- **ঘ:** c এর চিহ্ন ঋণাত্মক।

> দূরত্ব সবসময় ধনাত্মক — পরম মান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(3, 2) বিন্দু থেকে 3x + 6y − 2 = 0 রেখার লম্ব দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.43"},{"key":"b","text":"2.83"},{"key":"c","text":"2.11"},{"key":"d","text":"0.42"}]$j$::jsonb, 'engine:AM1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 5) and not exists (select 1 from questions x where x.body = $j$(3, 2) বিন্দু থেকে 3x + 6y − 2 = 0 রেখার লম্ব দূরত্ব কত?$j$ and x.source_note = 'engine:AM1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$d = |3·3 + 6·2 − 2|/√(3² + 6²) = 19/6.71।
≈ 2.83।

অন্যগুলো কেন নয়:
- **ক:** c এর চিহ্ন ঋণাত্মক।
- **গ:** √(a² + b²)।
- **ঘ:** হরে বর্গমূল।

> দূরত্ব সবসময় ধনাত্মক — পরম মান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(3, 2) বিন্দু থেকে 3x + 12y − 2 = 0 রেখার লম্ব দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.2"},{"key":"b","text":"2.83"},{"key":"c","text":"2.51"},{"key":"d","text":"2.07"}]$j$::jsonb, 'engine:AM1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 5) and not exists (select 1 from questions x where x.body = $j$(3, 2) বিন্দু থেকে 3x + 12y − 2 = 0 রেখার লম্ব দূরত্ব কত?$j$ and x.source_note = 'engine:AM1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$d = |3·3 + 12·2 − 2|/√(3² + 12²) = 31/12.37।
≈ 2.51।

অন্যগুলো কেন নয়:
- **ক:** হরে বর্গমূল।
- **খ:** c এর চিহ্ন ঋণাত্মক।
- **ঘ:** √(a² + b²)।

> দূরত্ব সবসময় ধনাত্মক — পরম মান।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.3.4.t001', pg_temp.tid('hmath1', 3, 4), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM1.3.4.t001","topic":4,"level":3,"vars":{"m1":{"set":[1,2,3]},"m2":{"set":[-1,-2,4]}},"variants":[{"stems":["y = {m1}x + 1 ও y = {m2}x + 5 রেখাদ্বয়ের অন্তর্ভুক্ত সূক্ষ্মকোণ কত ডিগ্রি?"],"answer":"atan(abs((m1 - m2)/(1 + m1*m2)))","format":"r1","positive":true,"distractors":[{"expr":"atan(abs((m1 - m2)/(1 - m1*m2)))","why":"হরে 1 + m₁m₂।"},{"expr":"atan(abs(m1 - m2))","why":"হর বাদ পড়েছে।"},{"expr":"180 - atan(abs((m1 - m2)/(1 + m1*m2)))","why":"সূক্ষ্মকোণ চাওয়া হয়েছে।"}],"solution":["tanθ = |(m₁ − m₂)/(1 + m₁m₂)| = |({m1} − ({m2}))/(1 + {=m1*m2|int})|।","θ ≈ {=atan(abs((m1 - m2)/(1 + m1*m2)))|r1}°।"],"unit":"°"}],"concept":["m₁m₂ = −1 হলে লম্ব।"],"constraints":["1 + m1*m2 != 0","m1 != m2"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = 2x + 1 ও y = −2x + 5 রেখাদ্বয়ের অন্তর্ভুক্ত সূক্ষ্মকোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"38.7 °"},{"key":"b","text":"127 °"},{"key":"c","text":"53 °"},{"key":"d","text":"76 °"}]$j$::jsonb, 'engine:AM1.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$y = 2x + 1 ও y = −2x + 5 রেখাদ্বয়ের অন্তর্ভুক্ত সূক্ষ্মকোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AM1.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$tanθ = |(m₁ − m₂)/(1 + m₁m₂)| = |(2 − (−2))/(1 + −4)|।
θ ≈ 53°।

অন্যগুলো কেন নয়:
- **ক:** হরে 1 + m₁m₂।
- **খ:** সূক্ষ্মকোণ চাওয়া হয়েছে।
- **ঘ:** হর বাদ পড়েছে।

> m₁m₂ = −1 হলে লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = 3x + 1 ও y = 4x + 5 রেখাদ্বয়ের অন্তর্ভুক্ত সূক্ষ্মকোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5.2 °"},{"key":"b","text":"175.6 °"},{"key":"c","text":"4.4 °"},{"key":"d","text":"45 °"}]$j$::jsonb, 'engine:AM1.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$y = 3x + 1 ও y = 4x + 5 রেখাদ্বয়ের অন্তর্ভুক্ত সূক্ষ্মকোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AM1.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$tanθ = |(m₁ − m₂)/(1 + m₁m₂)| = |(3 − (4))/(1 + 12)|।
θ ≈ 4.4°।

অন্যগুলো কেন নয়:
- **ক:** হরে 1 + m₁m₂।
- **খ:** সূক্ষ্মকোণ চাওয়া হয়েছে।
- **ঘ:** হর বাদ পড়েছে।

> m₁m₂ = −1 হলে লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = 1x + 1 ও y = 4x + 5 রেখাদ্বয়ের অন্তর্ভুক্ত সূক্ষ্মকোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"31 °"},{"key":"b","text":"149 °"},{"key":"c","text":"71.6 °"},{"key":"d","text":"45 °"}]$j$::jsonb, 'engine:AM1.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$y = 1x + 1 ও y = 4x + 5 রেখাদ্বয়ের অন্তর্ভুক্ত সূক্ষ্মকোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AM1.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$tanθ = |(m₁ − m₂)/(1 + m₁m₂)| = |(1 − (4))/(1 + 4)|।
θ ≈ 31°।

অন্যগুলো কেন নয়:
- **খ:** সূক্ষ্মকোণ চাওয়া হয়েছে।
- **গ:** হর বাদ পড়েছে।
- **ঘ:** হরে 1 + m₁m₂।

> m₁m₂ = −1 হলে লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = 3x + 1 ও y = −1x + 5 রেখাদ্বয়ের অন্তর্ভুক্ত সূক্ষ্মকোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"45 °"},{"key":"b","text":"76 °"},{"key":"c","text":"63.4 °"},{"key":"d","text":"116.6 °"}]$j$::jsonb, 'engine:AM1.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$y = 3x + 1 ও y = −1x + 5 রেখাদ্বয়ের অন্তর্ভুক্ত সূক্ষ্মকোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AM1.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$tanθ = |(m₁ − m₂)/(1 + m₁m₂)| = |(3 − (−1))/(1 + −3)|।
θ ≈ 63.4°।

অন্যগুলো কেন নয়:
- **ক:** হরে 1 + m₁m₂।
- **খ:** হর বাদ পড়েছে।
- **ঘ:** সূক্ষ্মকোণ চাওয়া হয়েছে।

> m₁m₂ = −1 হলে লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = 3x + 1 ও y = −1x + 5 রেখাদ্বয়ের অন্তর্ভুক্ত সূক্ষ্মকোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"116.6 °"},{"key":"b","text":"45 °"},{"key":"c","text":"76 °"},{"key":"d","text":"63.4 °"}]$j$::jsonb, 'engine:AM1.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$y = 3x + 1 ও y = −1x + 5 রেখাদ্বয়ের অন্তর্ভুক্ত সূক্ষ্মকোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AM1.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$tanθ = |(m₁ − m₂)/(1 + m₁m₂)| = |(3 − (−1))/(1 + −3)|।
θ ≈ 63.4°।

অন্যগুলো কেন নয়:
- **ক:** সূক্ষ্মকোণ চাওয়া হয়েছে।
- **খ:** হরে 1 + m₁m₂।
- **গ:** হর বাদ পড়েছে।

> m₁m₂ = −1 হলে লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = 2x + 1 ও y = −2x + 5 রেখাদ্বয়ের অন্তর্ভুক্ত সূক্ষ্মকোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"53 °"},{"key":"b","text":"38.7 °"},{"key":"c","text":"76 °"},{"key":"d","text":"127 °"}]$j$::jsonb, 'engine:AM1.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$y = 2x + 1 ও y = −2x + 5 রেখাদ্বয়ের অন্তর্ভুক্ত সূক্ষ্মকোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AM1.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$tanθ = |(m₁ − m₂)/(1 + m₁m₂)| = |(2 − (−2))/(1 + −4)|।
θ ≈ 53°।

অন্যগুলো কেন নয়:
- **খ:** হরে 1 + m₁m₂।
- **গ:** হর বাদ পড়েছে।
- **ঘ:** সূক্ষ্মকোণ চাওয়া হয়েছে।

> m₁m₂ = −1 হলে লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = 3x + 1 ও y = 4x + 5 রেখাদ্বয়ের অন্তর্ভুক্ত সূক্ষ্মকোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.4 °"},{"key":"b","text":"5.2 °"},{"key":"c","text":"175.6 °"},{"key":"d","text":"45 °"}]$j$::jsonb, 'engine:AM1.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$y = 3x + 1 ও y = 4x + 5 রেখাদ্বয়ের অন্তর্ভুক্ত সূক্ষ্মকোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AM1.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$tanθ = |(m₁ − m₂)/(1 + m₁m₂)| = |(3 − (4))/(1 + 12)|।
θ ≈ 4.4°।

অন্যগুলো কেন নয়:
- **খ:** হরে 1 + m₁m₂।
- **গ:** সূক্ষ্মকোণ চাওয়া হয়েছে।
- **ঘ:** হর বাদ পড়েছে।

> m₁m₂ = −1 হলে লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = 2x + 1 ও y = −2x + 5 রেখাদ্বয়ের অন্তর্ভুক্ত সূক্ষ্মকোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"127 °"},{"key":"b","text":"53 °"},{"key":"c","text":"38.7 °"},{"key":"d","text":"76 °"}]$j$::jsonb, 'engine:AM1.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$y = 2x + 1 ও y = −2x + 5 রেখাদ্বয়ের অন্তর্ভুক্ত সূক্ষ্মকোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AM1.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$tanθ = |(m₁ − m₂)/(1 + m₁m₂)| = |(2 − (−2))/(1 + −4)|।
θ ≈ 53°।

অন্যগুলো কেন নয়:
- **ক:** সূক্ষ্মকোণ চাওয়া হয়েছে।
- **গ:** হরে 1 + m₁m₂।
- **ঘ:** হর বাদ পড়েছে।

> m₁m₂ = −1 হলে লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = 1x + 1 ও y = 4x + 5 রেখাদ্বয়ের অন্তর্ভুক্ত সূক্ষ্মকোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"149 °"},{"key":"b","text":"45 °"},{"key":"c","text":"31 °"},{"key":"d","text":"71.6 °"}]$j$::jsonb, 'engine:AM1.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$y = 1x + 1 ও y = 4x + 5 রেখাদ্বয়ের অন্তর্ভুক্ত সূক্ষ্মকোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AM1.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$tanθ = |(m₁ − m₂)/(1 + m₁m₂)| = |(1 − (4))/(1 + 4)|।
θ ≈ 31°।

অন্যগুলো কেন নয়:
- **ক:** সূক্ষ্মকোণ চাওয়া হয়েছে।
- **খ:** হরে 1 + m₁m₂।
- **ঘ:** হর বাদ পড়েছে।

> m₁m₂ = −1 হলে লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = 2x + 1 ও y = 4x + 5 রেখাদ্বয়ের অন্তর্ভুক্ত সূক্ষ্মকোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"167.5 °"},{"key":"b","text":"15.9 °"},{"key":"c","text":"63.4 °"},{"key":"d","text":"12.5 °"}]$j$::jsonb, 'engine:AM1.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 4) and not exists (select 1 from questions x where x.body = $j$y = 2x + 1 ও y = 4x + 5 রেখাদ্বয়ের অন্তর্ভুক্ত সূক্ষ্মকোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AM1.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$tanθ = |(m₁ − m₂)/(1 + m₁m₂)| = |(2 − (4))/(1 + 8)|।
θ ≈ 12.5°।

অন্যগুলো কেন নয়:
- **ক:** সূক্ষ্মকোণ চাওয়া হয়েছে।
- **খ:** হরে 1 + m₁m₂।
- **গ:** হর বাদ পড়েছে।

> m₁m₂ = −1 হলে লম্ব।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.3.2.t001', pg_temp.tid('hmath1', 3, 2), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM1.3.2.t001","topic":2,"level":3,"vars":{"x1":{"set":[1,2]},"y1":{"set":[1,3]},"x2":{"set":[5,6]},"y2":{"set":[2,7]},"x3":{"set":[3,4]},"y3":{"set":[6,9]}},"variants":[{"stems":["({x1}, {y1}), ({x2}, {y2}) ও ({x3}, {y3}) শীর্ষবিশিষ্ট ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?"],"answer":"abs(x1*(y2 - y3) + x2*(y3 - y1) + x3*(y1 - y2))/2","format":"r1","positive":true,"distractors":[{"expr":"abs(x1*(y2 - y3) + x2*(y3 - y1) + x3*(y1 - y2))","why":"½ বাদ পড়েছে।"},{"expr":"abs(x1*y2 + x2*y3 + x3*y1)/2","why":"পূর্ণ সূত্র লাগবে।"},{"expr":"abs(x1*(y2 - y3) - x2*(y3 - y1) + x3*(y1 - y2))/2","why":"চক্রাকারে সব পদ যোগ।"}],"solution":["Δ = ½|{x1}({y2} − {y3}) + {x2}({y3} − {y1}) + {x3}({y1} − {y2})|।","= {=abs(x1*(y2 - y3) + x2*(y3 - y1) + x3*(y1 - y2))/2|r1} বর্গ একক।"],"unit":"বর্গ একক"}],"concept":["ক্ষেত্রফল শূন্য হলে বিন্দুগুলো সমরেখ।"],"constraints":["x1*(y2 - y3) + x2*(y3 - y1) + x3*(y1 - y2) != 0"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(2, 3), (6, 2) ও (3, 6) শীর্ষবিশিষ্ট ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6.5 বর্গ একক"},{"key":"b","text":"24.5 বর্গ একক"},{"key":"c","text":"13 বর্গ একক"},{"key":"d","text":"11.5 বর্গ একক"}]$j$::jsonb, 'engine:AM1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 2) and not exists (select 1 from questions x where x.body = $j$(2, 3), (6, 2) ও (3, 6) শীর্ষবিশিষ্ট ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:AM1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Δ = ½|2(2 − 6) + 6(6 − 3) + 3(3 − 2)|।
= 6.5 বর্গ একক।

অন্যগুলো কেন নয়:
- **খ:** পূর্ণ সূত্র লাগবে।
- **গ:** ½ বাদ পড়েছে।
- **ঘ:** চক্রাকারে সব পদ যোগ।

> ক্ষেত্রফল শূন্য হলে বিন্দুগুলো সমরেখ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(1, 3), (5, 2) ও (4, 9) শীর্ষবিশিষ্ট ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"13.5 বর্গ একক"},{"key":"b","text":"27 বর্গ একক"},{"key":"c","text":"29.5 বর্গ একক"},{"key":"d","text":"16.5 বর্গ একক"}]$j$::jsonb, 'engine:AM1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 2) and not exists (select 1 from questions x where x.body = $j$(1, 3), (5, 2) ও (4, 9) শীর্ষবিশিষ্ট ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:AM1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Δ = ½|1(2 − 9) + 5(9 − 3) + 4(3 − 2)|।
= 13.5 বর্গ একক।

অন্যগুলো কেন নয়:
- **খ:** ½ বাদ পড়েছে।
- **গ:** পূর্ণ সূত্র লাগবে।
- **ঘ:** চক্রাকারে সব পদ যোগ।

> ক্ষেত্রফল শূন্য হলে বিন্দুগুলো সমরেখ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(1, 1), (6, 7) ও (3, 9) শীর্ষবিশিষ্ট ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"32 বর্গ একক"},{"key":"b","text":"34 বর্গ একক"},{"key":"c","text":"28 বর্গ একক"},{"key":"d","text":"14 বর্গ একক"}]$j$::jsonb, 'engine:AM1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 2) and not exists (select 1 from questions x where x.body = $j$(1, 1), (6, 7) ও (3, 9) শীর্ষবিশিষ্ট ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:AM1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Δ = ½|1(7 − 9) + 6(9 − 1) + 3(1 − 7)|।
= 14 বর্গ একক।

অন্যগুলো কেন নয়:
- **ক:** পূর্ণ সূত্র লাগবে।
- **খ:** চক্রাকারে সব পদ যোগ।
- **গ:** ½ বাদ পড়েছে।

> ক্ষেত্রফল শূন্য হলে বিন্দুগুলো সমরেখ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(1, 3), (5, 2) ও (3, 6) শীর্ষবিশিষ্ট ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"14 বর্গ একক"},{"key":"b","text":"20.5 বর্গ একক"},{"key":"c","text":"8 বর্গ একক"},{"key":"d","text":"7 বর্গ একক"}]$j$::jsonb, 'engine:AM1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 2) and not exists (select 1 from questions x where x.body = $j$(1, 3), (5, 2) ও (3, 6) শীর্ষবিশিষ্ট ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:AM1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Δ = ½|1(2 − 6) + 5(6 − 3) + 3(3 − 2)|।
= 7 বর্গ একক।

অন্যগুলো কেন নয়:
- **ক:** ½ বাদ পড়েছে।
- **খ:** পূর্ণ সূত্র লাগবে।
- **গ:** চক্রাকারে সব পদ যোগ।

> ক্ষেত্রফল শূন্য হলে বিন্দুগুলো সমরেখ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(2, 3), (5, 2) ও (3, 6) শীর্ষবিশিষ্ট ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5 বর্গ একক"},{"key":"b","text":"2.5 বর্গ একক"},{"key":"c","text":"10 বর্গ একক"},{"key":"d","text":"21.5 বর্গ একক"}]$j$::jsonb, 'engine:AM1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 2) and not exists (select 1 from questions x where x.body = $j$(2, 3), (5, 2) ও (3, 6) শীর্ষবিশিষ্ট ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:AM1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Δ = ½|2(2 − 6) + 5(6 − 3) + 3(3 − 2)|।
= 5 বর্গ একক।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** ½ বাদ পড়েছে।
- **ঘ:** পূর্ণ সূত্র লাগবে।

> ক্ষেত্রফল শূন্য হলে বিন্দুগুলো সমরেখ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(2, 1), (6, 7) ও (3, 6) শীর্ষবিশিষ্ট ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7 বর্গ একক"},{"key":"b","text":"23 বর্গ একক"},{"key":"c","text":"14 বর্গ একক"},{"key":"d","text":"26.5 বর্গ একক"}]$j$::jsonb, 'engine:AM1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 2) and not exists (select 1 from questions x where x.body = $j$(2, 1), (6, 7) ও (3, 6) শীর্ষবিশিষ্ট ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:AM1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Δ = ½|2(7 − 6) + 6(6 − 1) + 3(1 − 7)|।
= 7 বর্গ একক।

অন্যগুলো কেন নয়:
- **খ:** চক্রাকারে সব পদ যোগ।
- **গ:** ½ বাদ পড়েছে।
- **ঘ:** পূর্ণ সূত্র লাগবে।

> ক্ষেত্রফল শূন্য হলে বিন্দুগুলো সমরেখ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(2, 3), (6, 7) ও (3, 6) শীর্ষবিশিষ্ট ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4 বর্গ একক"},{"key":"b","text":"8 বর্গ একক"},{"key":"c","text":"29.5 বর্গ একক"},{"key":"d","text":"14 বর্গ একক"}]$j$::jsonb, 'engine:AM1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 2) and not exists (select 1 from questions x where x.body = $j$(2, 3), (6, 7) ও (3, 6) শীর্ষবিশিষ্ট ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:AM1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Δ = ½|2(7 − 6) + 6(6 − 3) + 3(3 − 7)|।
= 4 বর্গ একক।

অন্যগুলো কেন নয়:
- **খ:** ½ বাদ পড়েছে।
- **গ:** পূর্ণ সূত্র লাগবে।
- **ঘ:** চক্রাকারে সব পদ যোগ।

> ক্ষেত্রফল শূন্য হলে বিন্দুগুলো সমরেখ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(2, 3), (6, 7) ও (3, 9) শীর্ষবিশিষ্ট ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"38.5 বর্গ একক"},{"key":"b","text":"26 বর্গ একক"},{"key":"c","text":"20 বর্গ একক"},{"key":"d","text":"10 বর্গ একক"}]$j$::jsonb, 'engine:AM1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 2) and not exists (select 1 from questions x where x.body = $j$(2, 3), (6, 7) ও (3, 9) শীর্ষবিশিষ্ট ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:AM1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Δ = ½|2(7 − 9) + 6(9 − 3) + 3(3 − 7)|।
= 10 বর্গ একক।

অন্যগুলো কেন নয়:
- **ক:** পূর্ণ সূত্র লাগবে।
- **খ:** চক্রাকারে সব পদ যোগ।
- **গ:** ½ বাদ পড়েছে।

> ক্ষেত্রফল শূন্য হলে বিন্দুগুলো সমরেখ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(2, 3), (6, 7) ও (4, 6) শীর্ষবিশিষ্ট ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4 বর্গ একক"},{"key":"b","text":"31 বর্গ একক"},{"key":"c","text":"2 বর্গ একক"},{"key":"d","text":"16 বর্গ একক"}]$j$::jsonb, 'engine:AM1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 2) and not exists (select 1 from questions x where x.body = $j$(2, 3), (6, 7) ও (4, 6) শীর্ষবিশিষ্ট ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:AM1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Δ = ½|2(7 − 6) + 6(6 − 3) + 4(3 − 7)|।
= 2 বর্গ একক।

অন্যগুলো কেন নয়:
- **ক:** ½ বাদ পড়েছে।
- **খ:** পূর্ণ সূত্র লাগবে।
- **ঘ:** চক্রাকারে সব পদ যোগ।

> ক্ষেত্রফল শূন্য হলে বিন্দুগুলো সমরেখ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(1, 3), (6, 7) ও (3, 6) শীর্ষবিশিষ্ট ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"14.5 বর্গ একক"},{"key":"b","text":"3.5 বর্গ একক"},{"key":"c","text":"26 বর্গ একক"},{"key":"d","text":"7 বর্গ একক"}]$j$::jsonb, 'engine:AM1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 2) and not exists (select 1 from questions x where x.body = $j$(1, 3), (6, 7) ও (3, 6) শীর্ষবিশিষ্ট ত্রিভুজের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:AM1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Δ = ½|1(7 − 6) + 6(6 − 3) + 3(3 − 7)|।
= 3.5 বর্গ একক।

অন্যগুলো কেন নয়:
- **ক:** চক্রাকারে সব পদ যোগ।
- **গ:** পূর্ণ সূত্র লাগবে।
- **ঘ:** ½ বাদ পড়েছে।

> ক্ষেত্রফল শূন্য হলে বিন্দুগুলো সমরেখ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.3.5.t002', pg_temp.tid('hmath1', 3, 5), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM1.3.5.t002","topic":5,"level":3,"vars":{"a":{"set":[3,5,12]},"b":{"set":[4,12,5]},"c1":{"set":[2,5,7]},"c2":{"set":[-8,-6,20]}},"variants":[{"stems":["{a}x + {b}y + {c1} = 0 ও {a}x + {b}y + ({c2}) = 0 সমান্তরাল রেখাদ্বয়ের মধ্যবর্তী দূরত্ব কত?"],"answer":"abs(c1 - c2)/sqrt(a*a + b*b)","format":"r2","positive":true,"distractors":[{"expr":"abs(c1 + c2)/sqrt(a*a + b*b)","why":"|c₁ − c₂|।"},{"expr":"abs(c1 - c2)/(a + b)","why":"√(a² + b²)।"},{"expr":"abs(c1 - c2)","why":"√(a² + b²) দিয়ে ভাগ।"}],"solution":["d = |c₁ − c₂|/√(a² + b²) = |{c1} − ({c2})|/{=sqrt(a*a + b*b)|r2}।","≈ {=abs(c1 - c2)/sqrt(a*a + b*b)|r2}।"]}],"concept":["সহগ একই না হলে আগে একই করো।"],"constraints":["c1 != c2"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3x + 12y + 2 = 0 ও 3x + 12y + (−6) = 0 সমান্তরাল রেখাদ্বয়ের মধ্যবর্তী দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.53"},{"key":"b","text":"0.65"},{"key":"c","text":"0.32"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:AM1.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 5) and not exists (select 1 from questions x where x.body = $j$3x + 12y + 2 = 0 ও 3x + 12y + (−6) = 0 সমান্তরাল রেখাদ্বয়ের মধ্যবর্তী দূরত্ব কত?$j$ and x.source_note = 'engine:AM1.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$d = |c₁ − c₂|/√(a² + b²) = |2 − (−6)|/12.37।
≈ 0.65।

অন্যগুলো কেন নয়:
- **ক:** √(a² + b²)।
- **গ:** |c₁ − c₂|।
- **ঘ:** √(a² + b²) দিয়ে ভাগ।

> সহগ একই না হলে আগে একই করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3x + 4y + 2 = 0 ও 3x + 4y + (−8) = 0 সমান্তরাল রেখাদ্বয়ের মধ্যবর্তী দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2"},{"key":"b","text":"1.43"},{"key":"c","text":"1.2"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:AM1.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 5) and not exists (select 1 from questions x where x.body = $j$3x + 4y + 2 = 0 ও 3x + 4y + (−8) = 0 সমান্তরাল রেখাদ্বয়ের মধ্যবর্তী দূরত্ব কত?$j$ and x.source_note = 'engine:AM1.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$d = |c₁ − c₂|/√(a² + b²) = |2 − (−8)|/5।
≈ 2।

অন্যগুলো কেন নয়:
- **খ:** √(a² + b²)।
- **গ:** |c₁ − c₂|।
- **ঘ:** √(a² + b²) দিয়ে ভাগ।

> সহগ একই না হলে আগে একই করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5x + 12y + 7 = 0 ও 5x + 12y + (20) = 0 সমান্তরাল রেখাদ্বয়ের মধ্যবর্তী দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.08"},{"key":"b","text":"0.76"},{"key":"c","text":"13"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:AM1.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 5) and not exists (select 1 from questions x where x.body = $j$5x + 12y + 7 = 0 ও 5x + 12y + (20) = 0 সমান্তরাল রেখাদ্বয়ের মধ্যবর্তী দূরত্ব কত?$j$ and x.source_note = 'engine:AM1.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$d = |c₁ − c₂|/√(a² + b²) = |7 − (20)|/13।
≈ 1।

অন্যগুলো কেন নয়:
- **ক:** |c₁ − c₂|।
- **খ:** √(a² + b²)।
- **গ:** √(a² + b²) দিয়ে ভাগ।

> সহগ একই না হলে আগে একই করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$12x + 12y + 7 = 0 ও 12x + 12y + (−8) = 0 সমান্তরাল রেখাদ্বয়ের মধ্যবর্তী দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.88"},{"key":"b","text":"0.63"},{"key":"c","text":"0.06"},{"key":"d","text":"15"}]$j$::jsonb, 'engine:AM1.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 5) and not exists (select 1 from questions x where x.body = $j$12x + 12y + 7 = 0 ও 12x + 12y + (−8) = 0 সমান্তরাল রেখাদ্বয়ের মধ্যবর্তী দূরত্ব কত?$j$ and x.source_note = 'engine:AM1.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$d = |c₁ − c₂|/√(a² + b²) = |7 − (−8)|/16.97।
≈ 0.88।

অন্যগুলো কেন নয়:
- **খ:** √(a² + b²)।
- **গ:** |c₁ − c₂|।
- **ঘ:** √(a² + b²) দিয়ে ভাগ।

> সহগ একই না হলে আগে একই করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3x + 12y + 5 = 0 ও 3x + 12y + (20) = 0 সমান্তরাল রেখাদ্বয়ের মধ্যবর্তী দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1"},{"key":"b","text":"2.02"},{"key":"c","text":"1.21"},{"key":"d","text":"15"}]$j$::jsonb, 'engine:AM1.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 5) and not exists (select 1 from questions x where x.body = $j$3x + 12y + 5 = 0 ও 3x + 12y + (20) = 0 সমান্তরাল রেখাদ্বয়ের মধ্যবর্তী দূরত্ব কত?$j$ and x.source_note = 'engine:AM1.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$d = |c₁ − c₂|/√(a² + b²) = |5 − (20)|/12.37।
≈ 1.21।

অন্যগুলো কেন নয়:
- **ক:** √(a² + b²)।
- **খ:** |c₁ − c₂|।
- **ঘ:** √(a² + b²) দিয়ে ভাগ।

> সহগ একই না হলে আগে একই করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$12x + 5y + 2 = 0 ও 12x + 5y + (−6) = 0 সমান্তরাল রেখাদ্বয়ের মধ্যবর্তী দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.47"},{"key":"b","text":"0.31"},{"key":"c","text":"8"},{"key":"d","text":"0.62"}]$j$::jsonb, 'engine:AM1.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 5) and not exists (select 1 from questions x where x.body = $j$12x + 5y + 2 = 0 ও 12x + 5y + (−6) = 0 সমান্তরাল রেখাদ্বয়ের মধ্যবর্তী দূরত্ব কত?$j$ and x.source_note = 'engine:AM1.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$d = |c₁ − c₂|/√(a² + b²) = |2 − (−6)|/13।
≈ 0.62।

অন্যগুলো কেন নয়:
- **ক:** √(a² + b²)।
- **খ:** |c₁ − c₂|।
- **গ:** √(a² + b²) দিয়ে ভাগ।

> সহগ একই না হলে আগে একই করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5x + 12y + 7 = 0 ও 5x + 12y + (−6) = 0 সমান্তরাল রেখাদ্বয়ের মধ্যবর্তী দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.76"},{"key":"b","text":"13"},{"key":"c","text":"1"},{"key":"d","text":"0.08"}]$j$::jsonb, 'engine:AM1.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 5) and not exists (select 1 from questions x where x.body = $j$5x + 12y + 7 = 0 ও 5x + 12y + (−6) = 0 সমান্তরাল রেখাদ্বয়ের মধ্যবর্তী দূরত্ব কত?$j$ and x.source_note = 'engine:AM1.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$d = |c₁ − c₂|/√(a² + b²) = |7 − (−6)|/13।
≈ 1।

অন্যগুলো কেন নয়:
- **ক:** √(a² + b²)।
- **খ:** √(a² + b²) দিয়ে ভাগ।
- **ঘ:** |c₁ − c₂|।

> সহগ একই না হলে আগে একই করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3x + 5y + 5 = 0 ও 3x + 5y + (20) = 0 সমান্তরাল রেখাদ্বয়ের মধ্যবর্তী দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"15"},{"key":"b","text":"2.57"},{"key":"c","text":"1.88"},{"key":"d","text":"4.29"}]$j$::jsonb, 'engine:AM1.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 5) and not exists (select 1 from questions x where x.body = $j$3x + 5y + 5 = 0 ও 3x + 5y + (20) = 0 সমান্তরাল রেখাদ্বয়ের মধ্যবর্তী দূরত্ব কত?$j$ and x.source_note = 'engine:AM1.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$d = |c₁ − c₂|/√(a² + b²) = |5 − (20)|/5.83।
≈ 2.57।

অন্যগুলো কেন নয়:
- **ক:** √(a² + b²) দিয়ে ভাগ।
- **গ:** √(a² + b²)।
- **ঘ:** |c₁ − c₂|।

> সহগ একই না হলে আগে একই করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$12x + 12y + 2 = 0 ও 12x + 12y + (−6) = 0 সমান্তরাল রেখাদ্বয়ের মধ্যবর্তী দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.33"},{"key":"b","text":"0.47"},{"key":"c","text":"0.24"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:AM1.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 5) and not exists (select 1 from questions x where x.body = $j$12x + 12y + 2 = 0 ও 12x + 12y + (−6) = 0 সমান্তরাল রেখাদ্বয়ের মধ্যবর্তী দূরত্ব কত?$j$ and x.source_note = 'engine:AM1.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$d = |c₁ − c₂|/√(a² + b²) = |2 − (−6)|/16.97।
≈ 0.47।

অন্যগুলো কেন নয়:
- **ক:** √(a² + b²)।
- **গ:** |c₁ − c₂|।
- **ঘ:** √(a² + b²) দিয়ে ভাগ।

> সহগ একই না হলে আগে একই করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5x + 12y + 2 = 0 ও 5x + 12y + (−6) = 0 সমান্তরাল রেখাদ্বয়ের মধ্যবর্তী দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8"},{"key":"b","text":"0.47"},{"key":"c","text":"0.31"},{"key":"d","text":"0.62"}]$j$::jsonb, 'engine:AM1.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 5) and not exists (select 1 from questions x where x.body = $j$5x + 12y + 2 = 0 ও 5x + 12y + (−6) = 0 সমান্তরাল রেখাদ্বয়ের মধ্যবর্তী দূরত্ব কত?$j$ and x.source_note = 'engine:AM1.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$d = |c₁ − c₂|/√(a² + b²) = |2 − (−6)|/13।
≈ 0.62।

অন্যগুলো কেন নয়:
- **ক:** √(a² + b²) দিয়ে ভাগ।
- **খ:** √(a² + b²)।
- **গ:** |c₁ − c₂|।

> সহগ একই না হলে আগে একই করো।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.3.2.t002', pg_temp.tid('hmath1', 3, 2), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM1.3.2.t002","topic":2,"level":3,"vars":{"x1":{"set":[-2,1,2]},"y1":{"set":[3,5]},"x2":{"set":[4,6,8]},"y2":{"set":[-1,1,9]},"m":{"set":[1,2,3]},"n":{"set":[1,2]}},"variants":[{"stems":["A({x1}, {y1}) ও B({x2}, {y2}) সংযোগকারী রেখাংশকে {m} : {n} অনুপাতে অন্তর্বিভক্তকারী বিন্দুর ভুজ ও কোটির যোগফল কত?"],"answer":"(m*x2 + n*x1)/(m + n) + (m*y2 + n*y1)/(m + n)","format":"r2","positive":false,"distractors":[{"expr":"(m*x1 + n*x2)/(m + n) + (m*y1 + n*y2)/(m + n)","why":"m গুণ হয় দ্বিতীয় বিন্দুর সাথে।"},{"expr":"(x1 + x2 + y1 + y2)/2","why":"এটা মধ্যবিন্দু।"},{"expr":"(m*x2 - n*x1)/(m - n) + (m*y2 - n*y1)/(m - n)","why":"এটা বহির্বিভক্তি।"}],"solution":["x = ({m}·{x2} + {n}·{x1})/{=m+n|int} ≈ {=(m*x2 + n*x1)/(m + n)|r2}, y ≈ {=(m*y2 + n*y1)/(m + n)|r2}।","যোগফল ≈ {=(m*x2 + n*x1)/(m + n) + (m*y2 + n*y1)/(m + n)|r2}।"]}],"concept":["অন্তর্বিভক্তি: (mx₂ + nx₁)/(m + n)।"],"constraints":["m != n"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A(2, 5) ও B(6, 9) সংযোগকারী রেখাংশকে 3 : 2 অনুপাতে অন্তর্বিভক্তকারী বিন্দুর ভুজ ও কোটির যোগফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"31"},{"key":"b","text":"10.2"},{"key":"c","text":"11.8"},{"key":"d","text":"11"}]$j$::jsonb, 'engine:AM1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 2) and not exists (select 1 from questions x where x.body = $j$A(2, 5) ও B(6, 9) সংযোগকারী রেখাংশকে 3 : 2 অনুপাতে অন্তর্বিভক্তকারী বিন্দুর ভুজ ও কোটির যোগফল কত?$j$ and x.source_note = 'engine:AM1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$x = (3·6 + 2·2)/5 ≈ 4.4, y ≈ 7.4।
যোগফল ≈ 11.8।

অন্যগুলো কেন নয়:
- **ক:** এটা বহির্বিভক্তি।
- **খ:** m গুণ হয় দ্বিতীয় বিন্দুর সাথে।
- **ঘ:** এটা মধ্যবিন্দু।

> অন্তর্বিভক্তি: (mx₂ + nx₁)/(m + n)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A(−2, 3) ও B(4, 1) সংযোগকারী রেখাংশকে 3 : 1 অনুপাতে অন্তর্বিভক্তকারী বিন্দুর ভুজ ও কোটির যোগফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2"},{"key":"b","text":"3"},{"key":"c","text":"7"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:AM1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 2) and not exists (select 1 from questions x where x.body = $j$A(−2, 3) ও B(4, 1) সংযোগকারী রেখাংশকে 3 : 1 অনুপাতে অন্তর্বিভক্তকারী বিন্দুর ভুজ ও কোটির যোগফল কত?$j$ and x.source_note = 'engine:AM1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$x = (3·4 + 1·−2)/4 ≈ 2.5, y ≈ 1.5।
যোগফল ≈ 4।

অন্যগুলো কেন নয়:
- **ক:** m গুণ হয় দ্বিতীয় বিন্দুর সাথে।
- **খ:** এটা মধ্যবিন্দু।
- **গ:** এটা বহির্বিভক্তি।

> অন্তর্বিভক্তি: (mx₂ + nx₁)/(m + n)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A(2, 3) ও B(6, 9) সংযোগকারী রেখাংশকে 1 : 2 অনুপাতে অন্তর্বিভক্তকারী বিন্দুর ভুজ ও কোটির যোগফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"11.67"},{"key":"b","text":"10"},{"key":"c","text":"−5"},{"key":"d","text":"8.33"}]$j$::jsonb, 'engine:AM1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 2) and not exists (select 1 from questions x where x.body = $j$A(2, 3) ও B(6, 9) সংযোগকারী রেখাংশকে 1 : 2 অনুপাতে অন্তর্বিভক্তকারী বিন্দুর ভুজ ও কোটির যোগফল কত?$j$ and x.source_note = 'engine:AM1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$x = (1·6 + 2·2)/3 ≈ 3.33, y ≈ 5।
যোগফল ≈ 8.33।

অন্যগুলো কেন নয়:
- **ক:** m গুণ হয় দ্বিতীয় বিন্দুর সাথে।
- **খ:** এটা মধ্যবিন্দু।
- **গ:** এটা বহির্বিভক্তি।

> অন্তর্বিভক্তি: (mx₂ + nx₁)/(m + n)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A(2, 5) ও B(8, 1) সংযোগকারী রেখাংশকে 3 : 1 অনুপাতে অন্তর্বিভক্তকারী বিন্দুর ভুজ ও কোটির যোগফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7.5"},{"key":"b","text":"10"},{"key":"c","text":"8.5"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:AM1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 2) and not exists (select 1 from questions x where x.body = $j$A(2, 5) ও B(8, 1) সংযোগকারী রেখাংশকে 3 : 1 অনুপাতে অন্তর্বিভক্তকারী বিন্দুর ভুজ ও কোটির যোগফল কত?$j$ and x.source_note = 'engine:AM1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$x = (3·8 + 1·2)/4 ≈ 6.5, y ≈ 2।
যোগফল ≈ 8.5।

অন্যগুলো কেন নয়:
- **ক:** m গুণ হয় দ্বিতীয় বিন্দুর সাথে।
- **খ:** এটা বহির্বিভক্তি।
- **ঘ:** এটা মধ্যবিন্দু।

> অন্তর্বিভক্তি: (mx₂ + nx₁)/(m + n)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A(1, 3) ও B(4, 9) সংযোগকারী রেখাংশকে 3 : 1 অনুপাতে অন্তর্বিভক্তকারী বিন্দুর ভুজ ও কোটির যোগফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"17.5"},{"key":"b","text":"6.25"},{"key":"c","text":"8.5"},{"key":"d","text":"10.75"}]$j$::jsonb, 'engine:AM1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 2) and not exists (select 1 from questions x where x.body = $j$A(1, 3) ও B(4, 9) সংযোগকারী রেখাংশকে 3 : 1 অনুপাতে অন্তর্বিভক্তকারী বিন্দুর ভুজ ও কোটির যোগফল কত?$j$ and x.source_note = 'engine:AM1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$x = (3·4 + 1·1)/4 ≈ 3.25, y ≈ 7.5।
যোগফল ≈ 10.75।

অন্যগুলো কেন নয়:
- **ক:** এটা বহির্বিভক্তি।
- **খ:** m গুণ হয় দ্বিতীয় বিন্দুর সাথে।
- **গ:** এটা মধ্যবিন্দু।

> অন্তর্বিভক্তি: (mx₂ + nx₁)/(m + n)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A(1, 5) ও B(8, −1) সংযোগকারী রেখাংশকে 3 : 2 অনুপাতে অন্তর্বিভক্তকারী বিন্দুর ভুজ ও কোটির যোগফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6.6"},{"key":"b","text":"9"},{"key":"c","text":"6.4"},{"key":"d","text":"6.5"}]$j$::jsonb, 'engine:AM1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 2) and not exists (select 1 from questions x where x.body = $j$A(1, 5) ও B(8, −1) সংযোগকারী রেখাংশকে 3 : 2 অনুপাতে অন্তর্বিভক্তকারী বিন্দুর ভুজ ও কোটির যোগফল কত?$j$ and x.source_note = 'engine:AM1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$x = (3·8 + 2·1)/5 ≈ 5.2, y ≈ 1.4।
যোগফল ≈ 6.6।

অন্যগুলো কেন নয়:
- **খ:** এটা বহির্বিভক্তি।
- **গ:** m গুণ হয় দ্বিতীয় বিন্দুর সাথে।
- **ঘ:** এটা মধ্যবিন্দু।

> অন্তর্বিভক্তি: (mx₂ + nx₁)/(m + n)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A(2, 3) ও B(6, 1) সংযোগকারী রেখাংশকে 2 : 1 অনুপাতে অন্তর্বিভক্তকারী বিন্দুর ভুজ ও কোটির যোগফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6"},{"key":"b","text":"5.67"},{"key":"c","text":"6.33"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:AM1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 2) and not exists (select 1 from questions x where x.body = $j$A(2, 3) ও B(6, 1) সংযোগকারী রেখাংশকে 2 : 1 অনুপাতে অন্তর্বিভক্তকারী বিন্দুর ভুজ ও কোটির যোগফল কত?$j$ and x.source_note = 'engine:AM1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$x = (2·6 + 1·2)/3 ≈ 4.67, y ≈ 1.67।
যোগফল ≈ 6.33।

অন্যগুলো কেন নয়:
- **ক:** এটা মধ্যবিন্দু।
- **খ:** m গুণ হয় দ্বিতীয় বিন্দুর সাথে।
- **ঘ:** এটা বহির্বিভক্তি।

> অন্তর্বিভক্তি: (mx₂ + nx₁)/(m + n)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A(1, 5) ও B(6, −1) সংযোগকারী রেখাংশকে 3 : 1 অনুপাতে অন্তর্বিভক্তকারী বিন্দুর ভুজ ও কোটির যোগফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5.25"},{"key":"b","text":"5.5"},{"key":"c","text":"5.75"},{"key":"d","text":"4.5"}]$j$::jsonb, 'engine:AM1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 2) and not exists (select 1 from questions x where x.body = $j$A(1, 5) ও B(6, −1) সংযোগকারী রেখাংশকে 3 : 1 অনুপাতে অন্তর্বিভক্তকারী বিন্দুর ভুজ ও কোটির যোগফল কত?$j$ and x.source_note = 'engine:AM1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$x = (3·6 + 1·1)/4 ≈ 4.75, y ≈ 0.5।
যোগফল ≈ 5.25।

অন্যগুলো কেন নয়:
- **খ:** এটা মধ্যবিন্দু।
- **গ:** m গুণ হয় দ্বিতীয় বিন্দুর সাথে।
- **ঘ:** এটা বহির্বিভক্তি।

> অন্তর্বিভক্তি: (mx₂ + nx₁)/(m + n)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A(2, 5) ও B(4, −1) সংযোগকারী রেখাংশকে 1 : 2 অনুপাতে অন্তর্বিভক্তকারী বিন্দুর ভুজ ও কোটির যোগফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5"},{"key":"b","text":"4.33"},{"key":"c","text":"5.67"},{"key":"d","text":"11"}]$j$::jsonb, 'engine:AM1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 2) and not exists (select 1 from questions x where x.body = $j$A(2, 5) ও B(4, −1) সংযোগকারী রেখাংশকে 1 : 2 অনুপাতে অন্তর্বিভক্তকারী বিন্দুর ভুজ ও কোটির যোগফল কত?$j$ and x.source_note = 'engine:AM1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$x = (1·4 + 2·2)/3 ≈ 2.67, y ≈ 3।
যোগফল ≈ 5.67।

অন্যগুলো কেন নয়:
- **ক:** এটা মধ্যবিন্দু।
- **খ:** m গুণ হয় দ্বিতীয় বিন্দুর সাথে।
- **ঘ:** এটা বহির্বিভক্তি।

> অন্তর্বিভক্তি: (mx₂ + nx₁)/(m + n)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A(1, 5) ও B(8, 9) সংযোগকারী রেখাংশকে 1 : 2 অনুপাতে অন্তর্বিভক্তকারী বিন্দুর ভুজ ও কোটির যোগফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−5"},{"key":"b","text":"9.67"},{"key":"c","text":"11.5"},{"key":"d","text":"13.33"}]$j$::jsonb, 'engine:AM1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 3, 2) and not exists (select 1 from questions x where x.body = $j$A(1, 5) ও B(8, 9) সংযোগকারী রেখাংশকে 1 : 2 অনুপাতে অন্তর্বিভক্তকারী বিন্দুর ভুজ ও কোটির যোগফল কত?$j$ and x.source_note = 'engine:AM1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$x = (1·8 + 2·1)/3 ≈ 3.33, y ≈ 6.33।
যোগফল ≈ 9.67।

অন্যগুলো কেন নয়:
- **ক:** এটা বহির্বিভক্তি।
- **গ:** এটা মধ্যবিন্দু।
- **ঘ:** m গুণ হয় দ্বিতীয় বিন্দুর সাথে।

> অন্তর্বিভক্তি: (mx₂ + nx₁)/(m + n)।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.4.2.t001', pg_temp.tid('hmath1', 4, 2), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM1.4.2.t001","topic":2,"level":3,"vars":{"g":{"set":[2,3,4]},"f":{"set":[1,2,5]},"c":{"set":[-12,-4,3]}},"variants":[{"stems":["$x^2 + y^2 - {=2*g|int}x + {=2*f|int}y + ({c}) = 0$ বৃত্তের ব্যাসার্ধ কত?"],"answer":"sqrt(g*g + f*f - c)","format":"r2","positive":true,"distractors":[{"expr":"sqrt(4*g*g + 4*f*f - c)","why":"2g ও 2f এর অর্ধেক নাও।"},{"expr":"sqrt(g*g + f*f + c)","why":"r = √(g² + f² − c)।"},{"expr":"g*g + f*f - c","why":"বর্গমূল নাও।"}],"solution":["কেন্দ্র ({g}, {=-f|int}), r = √({g}² + {f}² − ({c}))।","≈ {=sqrt(g*g + f*f - c)|r2}।"]}],"concept":["x², y² এর সহগ 1 না হলে আগে ভাগ করে নাও।"],"constraints":["g*g + f*f - c > 0"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 - 4x + 2y + (-4) = 0$ বৃত্তের ব্যাসার্ধ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.9"},{"key":"b","text":"9"},{"key":"c","text":"3"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:AM1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 - 4x + 2y + (-4) = 0$ বৃত্তের ব্যাসার্ধ কত?$j$ and x.source_note = 'engine:AM1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$কেন্দ্র (2, −1), r = √(2² + 1² − (−4))।
≈ 3।

অন্যগুলো কেন নয়:
- **ক:** 2g ও 2f এর অর্ধেক নাও।
- **খ:** বর্গমূল নাও।
- **ঘ:** r = √(g² + f² − c)।

> x², y² এর সহগ 1 না হলে আগে ভাগ করে নাও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 - 4x + 4y + (3) = 0$ বৃত্তের ব্যাসার্ধ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.32"},{"key":"b","text":"2.24"},{"key":"c","text":"5.39"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:AM1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 - 4x + 4y + (3) = 0$ বৃত্তের ব্যাসার্ধ কত?$j$ and x.source_note = 'engine:AM1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$কেন্দ্র (2, −2), r = √(2² + 2² − (3))।
≈ 2.24।

অন্যগুলো কেন নয়:
- **ক:** r = √(g² + f² − c)।
- **গ:** 2g ও 2f এর অর্ধেক নাও।
- **ঘ:** বর্গমূল নাও।

> x², y² এর সহগ 1 না হলে আগে ভাগ করে নাও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 - 8x + 2y + (-4) = 0$ বৃত্তের ব্যাসার্ধ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.58"},{"key":"b","text":"3.61"},{"key":"c","text":"8.49"},{"key":"d","text":"21"}]$j$::jsonb, 'engine:AM1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 - 8x + 2y + (-4) = 0$ বৃত্তের ব্যাসার্ধ কত?$j$ and x.source_note = 'engine:AM1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$কেন্দ্র (4, −1), r = √(4² + 1² − (−4))।
≈ 4.58।

অন্যগুলো কেন নয়:
- **খ:** r = √(g² + f² − c)।
- **গ:** 2g ও 2f এর অর্ধেক নাও।
- **ঘ:** বর্গমূল নাও।

> x², y² এর সহগ 1 না হলে আগে ভাগ করে নাও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 - 6x + 2y + (-4) = 0$ বৃত্তের ব্যাসার্ধ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.45"},{"key":"b","text":"6.63"},{"key":"c","text":"14"},{"key":"d","text":"3.74"}]$j$::jsonb, 'engine:AM1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 - 6x + 2y + (-4) = 0$ বৃত্তের ব্যাসার্ধ কত?$j$ and x.source_note = 'engine:AM1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$কেন্দ্র (3, −1), r = √(3² + 1² − (−4))।
≈ 3.74।

অন্যগুলো কেন নয়:
- **ক:** r = √(g² + f² − c)।
- **খ:** 2g ও 2f এর অর্ধেক নাও।
- **গ:** বর্গমূল নাও।

> x², y² এর সহগ 1 না হলে আগে ভাগ করে নাও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 - 8x + 10y + (-12) = 0$ বৃত্তের ব্যাসার্ধ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"53"},{"key":"b","text":"5.39"},{"key":"c","text":"7.28"},{"key":"d","text":"13.27"}]$j$::jsonb, 'engine:AM1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 - 8x + 10y + (-12) = 0$ বৃত্তের ব্যাসার্ধ কত?$j$ and x.source_note = 'engine:AM1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$কেন্দ্র (4, −5), r = √(4² + 5² − (−12))।
≈ 7.28।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নাও।
- **খ:** r = √(g² + f² − c)।
- **ঘ:** 2g ও 2f এর অর্ধেক নাও।

> x², y² এর সহগ 1 না হলে আগে ভাগ করে নাও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 - 6x + 4y + (-12) = 0$ বৃত্তের ব্যাসার্ধ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8"},{"key":"b","text":"25"},{"key":"c","text":"1"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:AM1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 - 6x + 4y + (-12) = 0$ বৃত্তের ব্যাসার্ধ কত?$j$ and x.source_note = 'engine:AM1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$কেন্দ্র (3, −2), r = √(3² + 2² − (−12))।
≈ 5।

অন্যগুলো কেন নয়:
- **ক:** 2g ও 2f এর অর্ধেক নাও।
- **খ:** বর্গমূল নাও।
- **গ:** r = √(g² + f² − c)।

> x², y² এর সহগ 1 না হলে আগে ভাগ করে নাও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 - 6x + 2y + (-12) = 0$ বৃত্তের ব্যাসার্ধ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"22"},{"key":"b","text":"7.21"},{"key":"c","text":"9.38"},{"key":"d","text":"4.69"}]$j$::jsonb, 'engine:AM1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 - 6x + 2y + (-12) = 0$ বৃত্তের ব্যাসার্ধ কত?$j$ and x.source_note = 'engine:AM1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$কেন্দ্র (3, −1), r = √(3² + 1² − (−12))।
≈ 4.69।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নাও।
- **খ:** 2g ও 2f এর অর্ধেক নাও।
- **গ:** A common slip value — recheck each step.

> x², y² এর সহগ 1 না হলে আগে ভাগ করে নাও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 - 4x + 2y + (-12) = 0$ বৃত্তের ব্যাসার্ধ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8.25"},{"key":"b","text":"5.66"},{"key":"c","text":"17"},{"key":"d","text":"4.12"}]$j$::jsonb, 'engine:AM1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 - 4x + 2y + (-12) = 0$ বৃত্তের ব্যাসার্ধ কত?$j$ and x.source_note = 'engine:AM1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$কেন্দ্র (2, −1), r = √(2² + 1² − (−12))।
≈ 4.12।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** 2g ও 2f এর অর্ধেক নাও।
- **গ:** বর্গমূল নাও।

> x², y² এর সহগ 1 না হলে আগে ভাগ করে নাও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 - 4x + 10y + (3) = 0$ বৃত্তের ব্যাসার্ধ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10.63"},{"key":"b","text":"5.66"},{"key":"c","text":"26"},{"key":"d","text":"5.1"}]$j$::jsonb, 'engine:AM1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 - 4x + 10y + (3) = 0$ বৃত্তের ব্যাসার্ধ কত?$j$ and x.source_note = 'engine:AM1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$কেন্দ্র (2, −5), r = √(2² + 5² − (3))।
≈ 5.1।

অন্যগুলো কেন নয়:
- **ক:** 2g ও 2f এর অর্ধেক নাও।
- **খ:** r = √(g² + f² − c)।
- **গ:** বর্গমূল নাও।

> x², y² এর সহগ 1 না হলে আগে ভাগ করে নাও।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 - 4x + 2y + (-12) = 0$ বৃত্তের ব্যাসার্ধ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"17"},{"key":"b","text":"8.25"},{"key":"c","text":"4.12"},{"key":"d","text":"5.66"}]$j$::jsonb, 'engine:AM1.4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 2) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 - 4x + 2y + (-12) = 0$ বৃত্তের ব্যাসার্ধ কত?$j$ and x.source_note = 'engine:AM1.4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$কেন্দ্র (2, −1), r = √(2² + 1² − (−12))।
≈ 4.12।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নাও।
- **খ:** A common slip value — recheck each step.
- **ঘ:** 2g ও 2f এর অর্ধেক নাও।

> x², y² এর সহগ 1 না হলে আগে ভাগ করে নাও।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.4.5.t001', pg_temp.tid('hmath1', 4, 5), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM1.4.5.t001","topic":5,"level":3,"vars":{"x":{"set":[4,5,6]},"y":{"set":[3,5,7]},"g":{"set":[1,2]},"f":{"set":[1,3]},"c":{"set":[-4,1]}},"variants":[{"stems":["({x}, {y}) বিন্দু থেকে $x^2 + y^2 - {=2*g|int}x - {=2*f|int}y + ({c}) = 0$ বৃত্তে অঙ্কিত স্পর্শকের দৈর্ঘ্য কত?"],"answer":"sqrt(x*x + y*y - 2*g*x - 2*f*y + c)","format":"r2","positive":true,"distractors":[{"expr":"x*x + y*y - 2*g*x - 2*f*y + c","why":"বর্গমূল নাও।"},{"expr":"sqrt(x*x + y*y)","why":"বৃত্তের সমীকরণে বিন্দু বসাও।"},{"expr":"sqrt(x*x + y*y - g*x - f*y + c)","why":"সহগ 2g, 2f।"}],"solution":["দৈর্ঘ্য = √S₁ = √({x}² + {y}² − {=2*g|int}·{x} − {=2*f|int}·{y} + ({c}))।","≈ {=sqrt(x*x + y*y - 2*g*x - 2*f*y + c)|r2}।"]}],"concept":["S₁ < 0 হলে বিন্দু বৃত্তের ভিতরে — স্পর্শক নেই।"],"constraints":["x*x + y*y - 2*g*x - 2*f*y + c > 0"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(4, 7) বিন্দু থেকে $x^2 + y^2 - 4x - 6y + (-4) = 0$ বৃত্তে অঙ্কিত স্পর্শকের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5.66"},{"key":"b","text":"1.73"},{"key":"c","text":"3"},{"key":"d","text":"8.06"}]$j$::jsonb, 'engine:AM1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 5) and not exists (select 1 from questions x where x.body = $j$(4, 7) বিন্দু থেকে $x^2 + y^2 - 4x - 6y + (-4) = 0$ বৃত্তে অঙ্কিত স্পর্শকের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:AM1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$দৈর্ঘ্য = √S₁ = √(4² + 7² − 4·4 − 6·7 + (−4))।
≈ 1.73।

অন্যগুলো কেন নয়:
- **ক:** সহগ 2g, 2f।
- **গ:** বর্গমূল নাও।
- **ঘ:** বৃত্তের সমীকরণে বিন্দু বসাও।

> S₁ < 0 হলে বিন্দু বৃত্তের ভিতরে — স্পর্শক নেই।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(4, 3) বিন্দু থেকে $x^2 + y^2 - 2x - 2y + (-4) = 0$ বৃত্তে অঙ্কিত স্পর্শকের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.65"},{"key":"b","text":"7"},{"key":"c","text":"5"},{"key":"d","text":"3.74"}]$j$::jsonb, 'engine:AM1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 5) and not exists (select 1 from questions x where x.body = $j$(4, 3) বিন্দু থেকে $x^2 + y^2 - 2x - 2y + (-4) = 0$ বৃত্তে অঙ্কিত স্পর্শকের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:AM1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$দৈর্ঘ্য = √S₁ = √(4² + 3² − 2·4 − 2·3 + (−4))।
≈ 2.65।

অন্যগুলো কেন নয়:
- **খ:** বর্গমূল নাও।
- **গ:** বৃত্তের সমীকরণে বিন্দু বসাও।
- **ঘ:** সহগ 2g, 2f।

> S₁ < 0 হলে বিন্দু বৃত্তের ভিতরে — স্পর্শক নেই।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(6, 5) বিন্দু থেকে $x^2 + y^2 - 2x - 2y + (-4) = 0$ বৃত্তে অঙ্কিত স্পর্শকের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7.81"},{"key":"b","text":"35"},{"key":"c","text":"5.92"},{"key":"d","text":"6.78"}]$j$::jsonb, 'engine:AM1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 5) and not exists (select 1 from questions x where x.body = $j$(6, 5) বিন্দু থেকে $x^2 + y^2 - 2x - 2y + (-4) = 0$ বৃত্তে অঙ্কিত স্পর্শকের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:AM1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$দৈর্ঘ্য = √S₁ = √(6² + 5² − 2·6 − 2·5 + (−4))।
≈ 5.92।

অন্যগুলো কেন নয়:
- **ক:** বৃত্তের সমীকরণে বিন্দু বসাও।
- **খ:** বর্গমূল নাও।
- **ঘ:** সহগ 2g, 2f।

> S₁ < 0 হলে বিন্দু বৃত্তের ভিতরে — স্পর্শক নেই।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(6, 3) বিন্দু থেকে $x^2 + y^2 - 2x - 6y + (1) = 0$ বৃত্তে অঙ্কিত স্পর্শকের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5.57"},{"key":"b","text":"4"},{"key":"c","text":"16"},{"key":"d","text":"6.71"}]$j$::jsonb, 'engine:AM1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 5) and not exists (select 1 from questions x where x.body = $j$(6, 3) বিন্দু থেকে $x^2 + y^2 - 2x - 6y + (1) = 0$ বৃত্তে অঙ্কিত স্পর্শকের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:AM1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$দৈর্ঘ্য = √S₁ = √(6² + 3² − 2·6 − 6·3 + (1))।
≈ 4।

অন্যগুলো কেন নয়:
- **ক:** সহগ 2g, 2f।
- **গ:** বর্গমূল নাও।
- **ঘ:** বৃত্তের সমীকরণে বিন্দু বসাও।

> S₁ < 0 হলে বিন্দু বৃত্তের ভিতরে — স্পর্শক নেই।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(6, 5) বিন্দু থেকে $x^2 + y^2 - 4x - 6y + (1) = 0$ বৃত্তে অঙ্কিত স্পর্শকের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.83"},{"key":"b","text":"8"},{"key":"c","text":"7.81"},{"key":"d","text":"5.92"}]$j$::jsonb, 'engine:AM1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 5) and not exists (select 1 from questions x where x.body = $j$(6, 5) বিন্দু থেকে $x^2 + y^2 - 4x - 6y + (1) = 0$ বৃত্তে অঙ্কিত স্পর্শকের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:AM1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$দৈর্ঘ্য = √S₁ = √(6² + 5² − 4·6 − 6·5 + (1))।
≈ 2.83।

অন্যগুলো কেন নয়:
- **খ:** বর্গমূল নাও।
- **গ:** বৃত্তের সমীকরণে বিন্দু বসাও।
- **ঘ:** সহগ 2g, 2f।

> S₁ < 0 হলে বিন্দু বৃত্তের ভিতরে — স্পর্শক নেই।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(4, 7) বিন্দু থেকে $x^2 + y^2 - 2x - 2y + (1) = 0$ বৃত্তে অঙ্কিত স্পর্শকের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"44"},{"key":"b","text":"6.63"},{"key":"c","text":"8.06"},{"key":"d","text":"7.42"}]$j$::jsonb, 'engine:AM1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 5) and not exists (select 1 from questions x where x.body = $j$(4, 7) বিন্দু থেকে $x^2 + y^2 - 2x - 2y + (1) = 0$ বৃত্তে অঙ্কিত স্পর্শকের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:AM1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$দৈর্ঘ্য = √S₁ = √(4² + 7² − 2·4 − 2·7 + (1))।
≈ 6.63।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নাও।
- **গ:** বৃত্তের সমীকরণে বিন্দু বসাও।
- **ঘ:** সহগ 2g, 2f।

> S₁ < 0 হলে বিন্দু বৃত্তের ভিতরে — স্পর্শক নেই।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(6, 5) বিন্দু থেকে $x^2 + y^2 - 2x - 2y + (1) = 0$ বৃত্তে অঙ্কিত স্পর্শকের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7.14"},{"key":"b","text":"6.32"},{"key":"c","text":"7.81"},{"key":"d","text":"40"}]$j$::jsonb, 'engine:AM1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 5) and not exists (select 1 from questions x where x.body = $j$(6, 5) বিন্দু থেকে $x^2 + y^2 - 2x - 2y + (1) = 0$ বৃত্তে অঙ্কিত স্পর্শকের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:AM1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$দৈর্ঘ্য = √S₁ = √(6² + 5² − 2·6 − 2·5 + (1))।
≈ 6.32।

অন্যগুলো কেন নয়:
- **ক:** সহগ 2g, 2f।
- **গ:** বৃত্তের সমীকরণে বিন্দু বসাও।
- **ঘ:** বর্গমূল নাও।

> S₁ < 0 হলে বিন্দু বৃত্তের ভিতরে — স্পর্শক নেই।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(6, 3) বিন্দু থেকে $x^2 + y^2 - 4x - 6y + (1) = 0$ বৃত্তে অঙ্কিত স্পর্শকের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6.71"},{"key":"b","text":"2"},{"key":"c","text":"5"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:AM1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 5) and not exists (select 1 from questions x where x.body = $j$(6, 3) বিন্দু থেকে $x^2 + y^2 - 4x - 6y + (1) = 0$ বৃত্তে অঙ্কিত স্পর্শকের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:AM1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$দৈর্ঘ্য = √S₁ = √(6² + 3² − 4·6 − 6·3 + (1))।
≈ 2।

অন্যগুলো কেন নয়:
- **ক:** বৃত্তের সমীকরণে বিন্দু বসাও।
- **গ:** সহগ 2g, 2f।
- **ঘ:** বর্গমূল নাও।

> S₁ < 0 হলে বিন্দু বৃত্তের ভিতরে — স্পর্শক নেই।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(4, 3) বিন্দু থেকে $x^2 + y^2 - 2x - 2y + (-4) = 0$ বৃত্তে অঙ্কিত স্পর্শকের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5"},{"key":"b","text":"7"},{"key":"c","text":"3.74"},{"key":"d","text":"2.65"}]$j$::jsonb, 'engine:AM1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 5) and not exists (select 1 from questions x where x.body = $j$(4, 3) বিন্দু থেকে $x^2 + y^2 - 2x - 2y + (-4) = 0$ বৃত্তে অঙ্কিত স্পর্শকের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:AM1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$দৈর্ঘ্য = √S₁ = √(4² + 3² − 2·4 − 2·3 + (−4))।
≈ 2.65।

অন্যগুলো কেন নয়:
- **ক:** বৃত্তের সমীকরণে বিন্দু বসাও।
- **খ:** বর্গমূল নাও।
- **গ:** সহগ 2g, 2f।

> S₁ < 0 হলে বিন্দু বৃত্তের ভিতরে — স্পর্শক নেই।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(5, 3) বিন্দু থেকে $x^2 + y^2 - 2x - 6y + (-4) = 0$ বৃত্তে অঙ্কিত স্পর্শকের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.41"},{"key":"b","text":"2"},{"key":"c","text":"4"},{"key":"d","text":"5.83"}]$j$::jsonb, 'engine:AM1.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 5) and not exists (select 1 from questions x where x.body = $j$(5, 3) বিন্দু থেকে $x^2 + y^2 - 2x - 6y + (-4) = 0$ বৃত্তে অঙ্কিত স্পর্শকের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:AM1.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$দৈর্ঘ্য = √S₁ = √(5² + 3² − 2·5 − 6·3 + (−4))।
≈ 1.41।

অন্যগুলো কেন নয়:
- **খ:** বর্গমূল নাও।
- **গ:** সহগ 2g, 2f।
- **ঘ:** বৃত্তের সমীকরণে বিন্দু বসাও।

> S₁ < 0 হলে বিন্দু বৃত্তের ভিতরে — স্পর্শক নেই।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.4.3.t001', pg_temp.tid('hmath1', 4, 3), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM1.4.3.t001","topic":3,"level":3,"vars":{"g":{"set":[3,4,5]},"f":{"set":[1,2,6]},"c":{"set":[5,7,8]}},"variants":[{"stems":["$x^2 + y^2 - {=2*g|int}x - {=2*f|int}y + {c} = 0$ বৃত্ত x অক্ষ থেকে যে জ্যা ছেদ করে তার দৈর্ঘ্য কত?"],"answer":"2*sqrt(g*g - c)","format":"r2","positive":true,"distractors":[{"expr":"sqrt(g*g - c)","why":"জ্যার দৈর্ঘ্য 2√(g² − c)।"},{"expr":"2*sqrt(f*f - c)","why":"এটা y অক্ষের জ্যা।"},{"expr":"2*sqrt(g*g + c)","why":"√(g² − c)।"}],"solution":["y = 0 বসালে x² − {=2*g|int}x + {c} = 0; মূলদ্বয়ের পার্থক্য 2√(g² − c)।","= 2√({=g*g - c|int}) ≈ {=2*sqrt(g*g - c)|r2}।"]}],"concept":["g² = c হলে বৃত্ত x অক্ষকে স্পর্শ করে।"],"constraints":["g*g > c","f*f != g*g"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 - 8x - 4y + 5 = 0$ বৃত্ত x অক্ষ থেকে যে জ্যা ছেদ করে তার দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"13.27"},{"key":"b","text":"3.32"},{"key":"c","text":"6.63"},{"key":"d","text":"9.17"}]$j$::jsonb, 'engine:AM1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 3) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 - 8x - 4y + 5 = 0$ বৃত্ত x অক্ষ থেকে যে জ্যা ছেদ করে তার দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:AM1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$y = 0 বসালে x² − 8x + 5 = 0; মূলদ্বয়ের পার্থক্য 2√(g² − c)।
= 2√(11) ≈ 6.63।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** জ্যার দৈর্ঘ্য 2√(g² − c)।
- **ঘ:** √(g² − c)।

> g² = c হলে বৃত্ত x অক্ষকে স্পর্শ করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 - 8x - 2y + 7 = 0$ বৃত্ত x অক্ষ থেকে যে জ্যা ছেদ করে তার দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6"},{"key":"b","text":"12"},{"key":"c","text":"3"},{"key":"d","text":"9.59"}]$j$::jsonb, 'engine:AM1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 3) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 - 8x - 2y + 7 = 0$ বৃত্ত x অক্ষ থেকে যে জ্যা ছেদ করে তার দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:AM1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$y = 0 বসালে x² − 8x + 7 = 0; মূলদ্বয়ের পার্থক্য 2√(g² − c)।
= 2√(9) ≈ 6।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** জ্যার দৈর্ঘ্য 2√(g² − c)।
- **ঘ:** √(g² − c)।

> g² = c হলে বৃত্ত x অক্ষকে স্পর্শ করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 - 10x - 2y + 7 = 0$ বৃত্ত x অক্ষ থেকে যে জ্যা ছেদ করে তার দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"16.97"},{"key":"b","text":"11.31"},{"key":"c","text":"8.49"},{"key":"d","text":"4.24"}]$j$::jsonb, 'engine:AM1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 3) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 - 10x - 2y + 7 = 0$ বৃত্ত x অক্ষ থেকে যে জ্যা ছেদ করে তার দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:AM1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$y = 0 বসালে x² − 10x + 7 = 0; মূলদ্বয়ের পার্থক্য 2√(g² − c)।
= 2√(18) ≈ 8.49।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** √(g² − c)।
- **ঘ:** জ্যার দৈর্ঘ্য 2√(g² − c)।

> g² = c হলে বৃত্ত x অক্ষকে স্পর্শ করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 - 6x - 2y + 5 = 0$ বৃত্ত x অক্ষ থেকে যে জ্যা ছেদ করে তার দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8"},{"key":"b","text":"2"},{"key":"c","text":"7.48"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:AM1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 3) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 - 6x - 2y + 5 = 0$ বৃত্ত x অক্ষ থেকে যে জ্যা ছেদ করে তার দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:AM1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$y = 0 বসালে x² − 6x + 5 = 0; মূলদ্বয়ের পার্থক্য 2√(g² − c)।
= 2√(4) ≈ 4।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** জ্যার দৈর্ঘ্য 2√(g² − c)।
- **গ:** √(g² − c)।

> g² = c হলে বৃত্ত x অক্ষকে স্পর্শ করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 - 10x - 12y + 5 = 0$ বৃত্ত x অক্ষ থেকে যে জ্যা ছেদ করে তার দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"11.14"},{"key":"b","text":"4.47"},{"key":"c","text":"10.95"},{"key":"d","text":"8.94"}]$j$::jsonb, 'engine:AM1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 3) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 - 10x - 12y + 5 = 0$ বৃত্ত x অক্ষ থেকে যে জ্যা ছেদ করে তার দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:AM1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$y = 0 বসালে x² − 10x + 5 = 0; মূলদ্বয়ের পার্থক্য 2√(g² − c)।
= 2√(20) ≈ 8.94।

অন্যগুলো কেন নয়:
- **ক:** এটা y অক্ষের জ্যা।
- **খ:** জ্যার দৈর্ঘ্য 2√(g² − c)।
- **গ:** √(g² − c)।

> g² = c হলে বৃত্ত x অক্ষকে স্পর্শ করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 - 6x - 2y + 8 = 0$ বৃত্ত x অক্ষ থেকে যে জ্যা ছেদ করে তার দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4"},{"key":"b","text":"8.25"},{"key":"c","text":"2"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:AM1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 3) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 - 6x - 2y + 8 = 0$ বৃত্ত x অক্ষ থেকে যে জ্যা ছেদ করে তার দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:AM1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$y = 0 বসালে x² − 6x + 8 = 0; মূলদ্বয়ের পার্থক্য 2√(g² − c)।
= 2√(1) ≈ 2।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** √(g² − c)।
- **ঘ:** জ্যার দৈর্ঘ্য 2√(g² − c)।

> g² = c হলে বৃত্ত x অক্ষকে স্পর্শ করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 - 8x - 2y + 7 = 0$ বৃত্ত x অক্ষ থেকে যে জ্যা ছেদ করে তার দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6"},{"key":"b","text":"3"},{"key":"c","text":"12"},{"key":"d","text":"9.59"}]$j$::jsonb, 'engine:AM1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 3) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 - 8x - 2y + 7 = 0$ বৃত্ত x অক্ষ থেকে যে জ্যা ছেদ করে তার দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:AM1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$y = 0 বসালে x² − 8x + 7 = 0; মূলদ্বয়ের পার্থক্য 2√(g² − c)।
= 2√(9) ≈ 6।

অন্যগুলো কেন নয়:
- **খ:** জ্যার দৈর্ঘ্য 2√(g² − c)।
- **গ:** A common slip value — recheck each step.
- **ঘ:** √(g² − c)।

> g² = c হলে বৃত্ত x অক্ষকে স্পর্শ করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 - 10x - 2y + 5 = 0$ বৃত্ত x অক্ষ থেকে যে জ্যা ছেদ করে তার দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"17.89"},{"key":"b","text":"4.47"},{"key":"c","text":"10.95"},{"key":"d","text":"8.94"}]$j$::jsonb, 'engine:AM1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 3) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 - 10x - 2y + 5 = 0$ বৃত্ত x অক্ষ থেকে যে জ্যা ছেদ করে তার দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:AM1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$y = 0 বসালে x² − 10x + 5 = 0; মূলদ্বয়ের পার্থক্য 2√(g² − c)।
= 2√(20) ≈ 8.94।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** জ্যার দৈর্ঘ্য 2√(g² − c)।
- **গ:** √(g² − c)।

> g² = c হলে বৃত্ত x অক্ষকে স্পর্শ করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 - 10x - 4y + 5 = 0$ বৃত্ত x অক্ষ থেকে যে জ্যা ছেদ করে তার দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10.95"},{"key":"b","text":"8.94"},{"key":"c","text":"4.47"},{"key":"d","text":"17.89"}]$j$::jsonb, 'engine:AM1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 3) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 - 10x - 4y + 5 = 0$ বৃত্ত x অক্ষ থেকে যে জ্যা ছেদ করে তার দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:AM1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$y = 0 বসালে x² − 10x + 5 = 0; মূলদ্বয়ের পার্থক্য 2√(g² − c)।
= 2√(20) ≈ 8.94।

অন্যগুলো কেন নয়:
- **ক:** √(g² − c)।
- **গ:** জ্যার দৈর্ঘ্য 2√(g² − c)।
- **ঘ:** A common slip value — recheck each step.

> g² = c হলে বৃত্ত x অক্ষকে স্পর্শ করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 - 10x - 12y + 5 = 0$ বৃত্ত x অক্ষ থেকে যে জ্যা ছেদ করে তার দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.47"},{"key":"b","text":"8.94"},{"key":"c","text":"10.95"},{"key":"d","text":"11.14"}]$j$::jsonb, 'engine:AM1.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 3) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 - 10x - 12y + 5 = 0$ বৃত্ত x অক্ষ থেকে যে জ্যা ছেদ করে তার দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:AM1.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$y = 0 বসালে x² − 10x + 5 = 0; মূলদ্বয়ের পার্থক্য 2√(g² − c)।
= 2√(20) ≈ 8.94।

অন্যগুলো কেন নয়:
- **ক:** জ্যার দৈর্ঘ্য 2√(g² − c)।
- **গ:** √(g² − c)।
- **ঘ:** এটা y অক্ষের জ্যা।

> g² = c হলে বৃত্ত x অক্ষকে স্পর্শ করে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.4.4.t001', pg_temp.tid('hmath1', 4, 4), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM1.4.4.t001","topic":4,"level":3,"vars":{"a":{"set":[3,5,6]},"m":{"set":[1,2,3]}},"variants":[{"stems":["$x^2 + y^2 = {=a*a|int}$ বৃত্তের যে স্পর্শকের ঢাল {m}, তার y-ছেদক (ধনাত্মক) কত?"],"answer":"a*sqrt(1 + m*m)","format":"r2","positive":true,"distractors":[{"expr":"a*sqrt(1 - m*m + 10)","why":"c² = a²(1 + m²)।"},{"expr":"a*(1 + m*m)","why":"বর্গমূল নাও।"},{"expr":"a*m","why":"c = a√(1 + m²)।"}],"solution":["শর্ত c² = a²(1 + m²) = {=a*a|int}(1 + {=m*m|int})।","c = {=a*sqrt(1 + m*m)|r2}।"]}],"concept":["y = mx ± a√(1 + m²) সবসময় x² + y² = a² এর স্পর্শক।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 = 9$ বৃত্তের যে স্পর্শকের ঢাল 3, তার y-ছেদক (ধনাত্মক) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"30"},{"key":"b","text":"9"},{"key":"c","text":"9.49"},{"key":"d","text":"4.24"}]$j$::jsonb, 'engine:AM1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 4) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 = 9$ বৃত্তের যে স্পর্শকের ঢাল 3, তার y-ছেদক (ধনাত্মক) কত?$j$ and x.source_note = 'engine:AM1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$শর্ত c² = a²(1 + m²) = 9(1 + 9)।
c = 9.49।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নাও।
- **খ:** c = a√(1 + m²)।
- **ঘ:** c² = a²(1 + m²)।

> y = mx ± a√(1 + m²) সবসময় x² + y² = a² এর স্পর্শক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 = 25$ বৃত্তের যে স্পর্শকের ঢাল 1, তার y-ছেদক (ধনাত্মক) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7.07"},{"key":"b","text":"5"},{"key":"c","text":"10"},{"key":"d","text":"15.81"}]$j$::jsonb, 'engine:AM1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 4) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 = 25$ বৃত্তের যে স্পর্শকের ঢাল 1, তার y-ছেদক (ধনাত্মক) কত?$j$ and x.source_note = 'engine:AM1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$শর্ত c² = a²(1 + m²) = 25(1 + 1)।
c = 7.07।

অন্যগুলো কেন নয়:
- **খ:** c = a√(1 + m²)।
- **গ:** বর্গমূল নাও।
- **ঘ:** c² = a²(1 + m²)।

> y = mx ± a√(1 + m²) সবসময় x² + y² = a² এর স্পর্শক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 = 36$ বৃত্তের যে স্পর্শকের ঢাল 1, তার y-ছেদক (ধনাত্মক) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8.49"},{"key":"b","text":"6"},{"key":"c","text":"12"},{"key":"d","text":"18.97"}]$j$::jsonb, 'engine:AM1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 4) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 = 36$ বৃত্তের যে স্পর্শকের ঢাল 1, তার y-ছেদক (ধনাত্মক) কত?$j$ and x.source_note = 'engine:AM1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$শর্ত c² = a²(1 + m²) = 36(1 + 1)।
c = 8.49।

অন্যগুলো কেন নয়:
- **খ:** c = a√(1 + m²)।
- **গ:** বর্গমূল নাও।
- **ঘ:** c² = a²(1 + m²)।

> y = mx ± a√(1 + m²) সবসময় x² + y² = a² এর স্পর্শক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 = 9$ বৃত্তের যে স্পর্শকের ঢাল 1, তার y-ছেদক (ধনাত্মক) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.24"},{"key":"b","text":"3"},{"key":"c","text":"6"},{"key":"d","text":"9.49"}]$j$::jsonb, 'engine:AM1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 4) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 = 9$ বৃত্তের যে স্পর্শকের ঢাল 1, তার y-ছেদক (ধনাত্মক) কত?$j$ and x.source_note = 'engine:AM1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$শর্ত c² = a²(1 + m²) = 9(1 + 1)।
c = 4.24।

অন্যগুলো কেন নয়:
- **খ:** c = a√(1 + m²)।
- **গ:** বর্গমূল নাও।
- **ঘ:** c² = a²(1 + m²)।

> y = mx ± a√(1 + m²) সবসময় x² + y² = a² এর স্পর্শক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 = 25$ বৃত্তের যে স্পর্শকের ঢাল 2, তার y-ছেদক (ধনাত্মক) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"11.18"},{"key":"b","text":"13.23"},{"key":"c","text":"10"},{"key":"d","text":"25"}]$j$::jsonb, 'engine:AM1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 4) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 = 25$ বৃত্তের যে স্পর্শকের ঢাল 2, তার y-ছেদক (ধনাত্মক) কত?$j$ and x.source_note = 'engine:AM1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$শর্ত c² = a²(1 + m²) = 25(1 + 4)।
c = 11.18।

অন্যগুলো কেন নয়:
- **খ:** c² = a²(1 + m²)।
- **গ:** c = a√(1 + m²)।
- **ঘ:** বর্গমূল নাও।

> y = mx ± a√(1 + m²) সবসময় x² + y² = a² এর স্পর্শক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 = 36$ বৃত্তের যে স্পর্শকের ঢাল 2, তার y-ছেদক (ধনাত্মক) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"13.42"},{"key":"b","text":"15.87"},{"key":"c","text":"12"},{"key":"d","text":"30"}]$j$::jsonb, 'engine:AM1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 4) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 = 36$ বৃত্তের যে স্পর্শকের ঢাল 2, তার y-ছেদক (ধনাত্মক) কত?$j$ and x.source_note = 'engine:AM1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$শর্ত c² = a²(1 + m²) = 36(1 + 4)।
c = 13.42।

অন্যগুলো কেন নয়:
- **খ:** c² = a²(1 + m²)।
- **গ:** c = a√(1 + m²)।
- **ঘ:** বর্গমূল নাও।

> y = mx ± a√(1 + m²) সবসময় x² + y² = a² এর স্পর্শক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 = 36$ বৃত্তের যে স্পর্শকের ঢাল 3, তার y-ছেদক (ধনাত্মক) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"18"},{"key":"b","text":"18.97"},{"key":"c","text":"8.49"},{"key":"d","text":"60"}]$j$::jsonb, 'engine:AM1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 4) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 = 36$ বৃত্তের যে স্পর্শকের ঢাল 3, তার y-ছেদক (ধনাত্মক) কত?$j$ and x.source_note = 'engine:AM1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$শর্ত c² = a²(1 + m²) = 36(1 + 9)।
c = 18.97।

অন্যগুলো কেন নয়:
- **ক:** c = a√(1 + m²)।
- **গ:** c² = a²(1 + m²)।
- **ঘ:** বর্গমূল নাও।

> y = mx ± a√(1 + m²) সবসময় x² + y² = a² এর স্পর্শক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 = 36$ বৃত্তের যে স্পর্শকের ঢাল 2, তার y-ছেদক (ধনাত্মক) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"12"},{"key":"b","text":"15.87"},{"key":"c","text":"30"},{"key":"d","text":"13.42"}]$j$::jsonb, 'engine:AM1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 4) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 = 36$ বৃত্তের যে স্পর্শকের ঢাল 2, তার y-ছেদক (ধনাত্মক) কত?$j$ and x.source_note = 'engine:AM1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$শর্ত c² = a²(1 + m²) = 36(1 + 4)।
c = 13.42।

অন্যগুলো কেন নয়:
- **ক:** c = a√(1 + m²)।
- **খ:** c² = a²(1 + m²)।
- **গ:** বর্গমূল নাও।

> y = mx ± a√(1 + m²) সবসময় x² + y² = a² এর স্পর্শক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 = 36$ বৃত্তের যে স্পর্শকের ঢাল 3, তার y-ছেদক (ধনাত্মক) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"60"},{"key":"b","text":"8.49"},{"key":"c","text":"18.97"},{"key":"d","text":"18"}]$j$::jsonb, 'engine:AM1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 4) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 = 36$ বৃত্তের যে স্পর্শকের ঢাল 3, তার y-ছেদক (ধনাত্মক) কত?$j$ and x.source_note = 'engine:AM1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$শর্ত c² = a²(1 + m²) = 36(1 + 9)।
c = 18.97।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নাও।
- **খ:** c² = a²(1 + m²)।
- **ঘ:** c = a√(1 + m²)।

> y = mx ± a√(1 + m²) সবসময় x² + y² = a² এর স্পর্শক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$x^2 + y^2 = 36$ বৃত্তের যে স্পর্শকের ঢাল 3, তার y-ছেদক (ধনাত্মক) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8.49"},{"key":"b","text":"18.97"},{"key":"c","text":"18"},{"key":"d","text":"60"}]$j$::jsonb, 'engine:AM1.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 4) and not exists (select 1 from questions x where x.body = $j$$x^2 + y^2 = 36$ বৃত্তের যে স্পর্শকের ঢাল 3, তার y-ছেদক (ধনাত্মক) কত?$j$ and x.source_note = 'engine:AM1.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$শর্ত c² = a²(1 + m²) = 36(1 + 9)।
c = 18.97।

অন্যগুলো কেন নয়:
- **ক:** c² = a²(1 + m²)।
- **গ:** c = a√(1 + m²)।
- **ঘ:** বর্গমূল নাও।

> y = mx ± a√(1 + m²) সবসময় x² + y² = a² এর স্পর্শক।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.4.5.t002', pg_temp.tid('hmath1', 4, 5), 'template', 4, 'admission', 'bn', $j${"kind":"template","id":"AM1.4.5.t002","topic":5,"level":4,"vars":{"r1":{"set":[2,3,4]},"r2":{"set":[1,2,5]},"d":{"set":[3,5,7,9]}},"variants":[{"stems":["দুটি বৃত্তের ব্যাসার্ধ {r1} ও {r2} এবং কেন্দ্রদ্বয়ের দূরত্ব {d}। বৃত্ত দুটির সাধারণ স্পর্শকের সংখ্যা কত?"],"answer":"4*(d > r1 + r2) + 3*(d == r1 + r2) + 2*(d < r1 + r2)*(d > abs(r1 - r2)) + 1*(d == abs(r1 - r2))","format":"int","positive":true,"distractors":[{"expr":"4*(d > r1 + r2) + 3*(d == r1 + r2) + 2*(d < r1 + r2)*(d > abs(r1 - r2)) + 1*(d == abs(r1 - r2)) + 1","why":"d ও r₁ ± r₂ তুলনা করো।"},{"expr":"2","why":"সবসময় 2 নয়।"},{"expr":"4*(d > r1 + r2) + 3*(d == r1 + r2) + 2*(d < r1 + r2)*(d > abs(r1 - r2)) + 1*(d == abs(r1 - r2)) - 1","why":"বাইরে স্পর্শে 3টি।"}],"solution":["r₁ + r₂ = {=r1 + r2|int}, |r₁ − r₂| = {=abs(r1 - r2)|int}, d = {d}।","সাধারণ স্পর্শক = {=4*(d > r1 + r2) + 3*(d == r1 + r2) + 2*(d < r1 + r2)*(d > abs(r1 - r2)) + 1*(d == abs(r1 - r2))|int}টি।"]}],"concept":["পৃথক: 4, বহিঃস্পর্শ: 3, ছেদ: 2, অন্তঃস্পর্শ: 1, একটি অপরটির ভিতরে: 0।"],"constraints":["d > abs(r1 - r2) - 0.5","4*(d > r1 + r2) + 3*(d == r1 + r2) + 2*(d < r1 + r2)*(d > abs(r1 - r2)) + 1*(d == abs(r1 - r2)) != 2"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বৃত্তের ব্যাসার্ধ 3 ও 1 এবং কেন্দ্রদ্বয়ের দূরত্ব 7। বৃত্ত দুটির সাধারণ স্পর্শকের সংখ্যা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"4"},{"key":"b","text":"2"},{"key":"c","text":"3"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:AM1.4.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 5) and not exists (select 1 from questions x where x.body = $j$দুটি বৃত্তের ব্যাসার্ধ 3 ও 1 এবং কেন্দ্রদ্বয়ের দূরত্ব 7। বৃত্ত দুটির সাধারণ স্পর্শকের সংখ্যা কত?$j$ and x.source_note = 'engine:AM1.4.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$r₁ + r₂ = 4, |r₁ − r₂| = 2, d = 7।
সাধারণ স্পর্শক = 4টি।

অন্যগুলো কেন নয়:
- **খ:** সবসময় 2 নয়।
- **গ:** বাইরে স্পর্শে 3টি।
- **ঘ:** d ও r₁ ± r₂ তুলনা করো।

> পৃথক: 4, বহিঃস্পর্শ: 3, ছেদ: 2, অন্তঃস্পর্শ: 1, একটি অপরটির ভিতরে: 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বৃত্তের ব্যাসার্ধ 2 ও 2 এবং কেন্দ্রদ্বয়ের দূরত্ব 7। বৃত্ত দুটির সাধারণ স্পর্শকের সংখ্যা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"4"},{"key":"b","text":"5"},{"key":"c","text":"3"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:AM1.4.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 5) and not exists (select 1 from questions x where x.body = $j$দুটি বৃত্তের ব্যাসার্ধ 2 ও 2 এবং কেন্দ্রদ্বয়ের দূরত্ব 7। বৃত্ত দুটির সাধারণ স্পর্শকের সংখ্যা কত?$j$ and x.source_note = 'engine:AM1.4.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$r₁ + r₂ = 4, |r₁ − r₂| = 0, d = 7।
সাধারণ স্পর্শক = 4টি।

অন্যগুলো কেন নয়:
- **খ:** d ও r₁ ± r₂ তুলনা করো।
- **গ:** বাইরে স্পর্শে 3টি।
- **ঘ:** সবসময় 2 নয়।

> পৃথক: 4, বহিঃস্পর্শ: 3, ছেদ: 2, অন্তঃস্পর্শ: 1, একটি অপরটির ভিতরে: 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বৃত্তের ব্যাসার্ধ 3 ও 1 এবং কেন্দ্রদ্বয়ের দূরত্ব 7। বৃত্ত দুটির সাধারণ স্পর্শকের সংখ্যা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"2"},{"key":"b","text":"3"},{"key":"c","text":"5"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:AM1.4.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 5) and not exists (select 1 from questions x where x.body = $j$দুটি বৃত্তের ব্যাসার্ধ 3 ও 1 এবং কেন্দ্রদ্বয়ের দূরত্ব 7। বৃত্ত দুটির সাধারণ স্পর্শকের সংখ্যা কত?$j$ and x.source_note = 'engine:AM1.4.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$r₁ + r₂ = 4, |r₁ − r₂| = 2, d = 7।
সাধারণ স্পর্শক = 4টি।

অন্যগুলো কেন নয়:
- **ক:** সবসময় 2 নয়।
- **খ:** বাইরে স্পর্শে 3টি।
- **গ:** d ও r₁ ± r₂ তুলনা করো।

> পৃথক: 4, বহিঃস্পর্শ: 3, ছেদ: 2, অন্তঃস্পর্শ: 1, একটি অপরটির ভিতরে: 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বৃত্তের ব্যাসার্ধ 4 ও 2 এবং কেন্দ্রদ্বয়ের দূরত্ব 9। বৃত্ত দুটির সাধারণ স্পর্শকের সংখ্যা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"4"},{"key":"b","text":"2"},{"key":"c","text":"5"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:AM1.4.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 5) and not exists (select 1 from questions x where x.body = $j$দুটি বৃত্তের ব্যাসার্ধ 4 ও 2 এবং কেন্দ্রদ্বয়ের দূরত্ব 9। বৃত্ত দুটির সাধারণ স্পর্শকের সংখ্যা কত?$j$ and x.source_note = 'engine:AM1.4.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$r₁ + r₂ = 6, |r₁ − r₂| = 2, d = 9।
সাধারণ স্পর্শক = 4টি।

অন্যগুলো কেন নয়:
- **খ:** সবসময় 2 নয়।
- **গ:** d ও r₁ ± r₂ তুলনা করো।
- **ঘ:** বাইরে স্পর্শে 3টি।

> পৃথক: 4, বহিঃস্পর্শ: 3, ছেদ: 2, অন্তঃস্পর্শ: 1, একটি অপরটির ভিতরে: 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বৃত্তের ব্যাসার্ধ 2 ও 5 এবং কেন্দ্রদ্বয়ের দূরত্ব 3। বৃত্ত দুটির সাধারণ স্পর্শকের সংখ্যা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"2"},{"key":"b","text":"3"},{"key":"c","text":"1"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:AM1.4.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 5) and not exists (select 1 from questions x where x.body = $j$দুটি বৃত্তের ব্যাসার্ধ 2 ও 5 এবং কেন্দ্রদ্বয়ের দূরত্ব 3। বৃত্ত দুটির সাধারণ স্পর্শকের সংখ্যা কত?$j$ and x.source_note = 'engine:AM1.4.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$r₁ + r₂ = 7, |r₁ − r₂| = 3, d = 3।
সাধারণ স্পর্শক = 1টি।

অন্যগুলো কেন নয়:
- **ক:** d ও r₁ ± r₂ তুলনা করো।
- **খ:** A common slip value — recheck each step.
- **ঘ:** বাইরে স্পর্শে 3টি।

> পৃথক: 4, বহিঃস্পর্শ: 3, ছেদ: 2, অন্তঃস্পর্শ: 1, একটি অপরটির ভিতরে: 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বৃত্তের ব্যাসার্ধ 2 ও 2 এবং কেন্দ্রদ্বয়ের দূরত্ব 5। বৃত্ত দুটির সাধারণ স্পর্শকের সংখ্যা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"3"},{"key":"b","text":"2"},{"key":"c","text":"4"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:AM1.4.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 5) and not exists (select 1 from questions x where x.body = $j$দুটি বৃত্তের ব্যাসার্ধ 2 ও 2 এবং কেন্দ্রদ্বয়ের দূরত্ব 5। বৃত্ত দুটির সাধারণ স্পর্শকের সংখ্যা কত?$j$ and x.source_note = 'engine:AM1.4.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$r₁ + r₂ = 4, |r₁ − r₂| = 0, d = 5।
সাধারণ স্পর্শক = 4টি।

অন্যগুলো কেন নয়:
- **ক:** বাইরে স্পর্শে 3টি।
- **খ:** সবসময় 2 নয়।
- **ঘ:** d ও r₁ ± r₂ তুলনা করো।

> পৃথক: 4, বহিঃস্পর্শ: 3, ছেদ: 2, অন্তঃস্পর্শ: 1, একটি অপরটির ভিতরে: 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বৃত্তের ব্যাসার্ধ 3 ও 5 এবং কেন্দ্রদ্বয়ের দূরত্ব 9। বৃত্ত দুটির সাধারণ স্পর্শকের সংখ্যা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"2"},{"key":"b","text":"4"},{"key":"c","text":"3"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:AM1.4.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 5) and not exists (select 1 from questions x where x.body = $j$দুটি বৃত্তের ব্যাসার্ধ 3 ও 5 এবং কেন্দ্রদ্বয়ের দূরত্ব 9। বৃত্ত দুটির সাধারণ স্পর্শকের সংখ্যা কত?$j$ and x.source_note = 'engine:AM1.4.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$r₁ + r₂ = 8, |r₁ − r₂| = 2, d = 9।
সাধারণ স্পর্শক = 4টি।

অন্যগুলো কেন নয়:
- **ক:** সবসময় 2 নয়।
- **গ:** বাইরে স্পর্শে 3টি।
- **ঘ:** d ও r₁ ± r₂ তুলনা করো।

> পৃথক: 4, বহিঃস্পর্শ: 3, ছেদ: 2, অন্তঃস্পর্শ: 1, একটি অপরটির ভিতরে: 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বৃত্তের ব্যাসার্ধ 3 ও 2 এবং কেন্দ্রদ্বয়ের দূরত্ব 5। বৃত্ত দুটির সাধারণ স্পর্শকের সংখ্যা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"6"},{"key":"b","text":"3"},{"key":"c","text":"2"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:AM1.4.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 5) and not exists (select 1 from questions x where x.body = $j$দুটি বৃত্তের ব্যাসার্ধ 3 ও 2 এবং কেন্দ্রদ্বয়ের দূরত্ব 5। বৃত্ত দুটির সাধারণ স্পর্শকের সংখ্যা কত?$j$ and x.source_note = 'engine:AM1.4.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$r₁ + r₂ = 5, |r₁ − r₂| = 1, d = 5।
সাধারণ স্পর্শক = 3টি।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** সবসময় 2 নয়।
- **ঘ:** d ও r₁ ± r₂ তুলনা করো।

> পৃথক: 4, বহিঃস্পর্শ: 3, ছেদ: 2, অন্তঃস্পর্শ: 1, একটি অপরটির ভিতরে: 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বৃত্তের ব্যাসার্ধ 2 ও 5 এবং কেন্দ্রদ্বয়ের দূরত্ব 3। বৃত্ত দুটির সাধারণ স্পর্শকের সংখ্যা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"1"},{"key":"b","text":"3"},{"key":"c","text":"0"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:AM1.4.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 5) and not exists (select 1 from questions x where x.body = $j$দুটি বৃত্তের ব্যাসার্ধ 2 ও 5 এবং কেন্দ্রদ্বয়ের দূরত্ব 3। বৃত্ত দুটির সাধারণ স্পর্শকের সংখ্যা কত?$j$ and x.source_note = 'engine:AM1.4.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$r₁ + r₂ = 7, |r₁ − r₂| = 3, d = 3।
সাধারণ স্পর্শক = 1টি।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** বাইরে স্পর্শে 3টি।
- **ঘ:** d ও r₁ ± r₂ তুলনা করো।

> পৃথক: 4, বহিঃস্পর্শ: 3, ছেদ: 2, অন্তঃস্পর্শ: 1, একটি অপরটির ভিতরে: 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি বৃত্তের ব্যাসার্ধ 3 ও 2 এবং কেন্দ্রদ্বয়ের দূরত্ব 5। বৃত্ত দুটির সাধারণ স্পর্শকের সংখ্যা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"2"},{"key":"b","text":"3"},{"key":"c","text":"6"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:AM1.4.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 4, 5) and not exists (select 1 from questions x where x.body = $j$দুটি বৃত্তের ব্যাসার্ধ 3 ও 2 এবং কেন্দ্রদ্বয়ের দূরত্ব 5। বৃত্ত দুটির সাধারণ স্পর্শকের সংখ্যা কত?$j$ and x.source_note = 'engine:AM1.4.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$r₁ + r₂ = 5, |r₁ − r₂| = 1, d = 5।
সাধারণ স্পর্শক = 3টি।

অন্যগুলো কেন নয়:
- **ক:** সবসময় 2 নয়।
- **গ:** A common slip value — recheck each step.
- **ঘ:** d ও r₁ ± r₂ তুলনা করো।

> পৃথক: 4, বহিঃস্পর্শ: 3, ছেদ: 2, অন্তঃস্পর্শ: 1, একটি অপরটির ভিতরে: 0।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.5.5.t001', pg_temp.tid('hmath1', 5, 5), 'template', 4, 'admission', 'bn', $j${"kind":"template","id":"AM1.5.5.t001","topic":5,"level":4,"vars":{"m":{"set":[5,6,7]},"w":{"set":[4,5]},"r":{"set":[4,5]},"k":{"set":[2,3]}},"variants":[{"stems":["{m} জন পুরুষ ও {w} জন মহিলা থেকে {r} জনের একটি কমিটি গঠন করতে হবে যাতে অন্তত {k} জন মহিলা থাকেন। কত উপায়ে কমিটি গঠন করা যায়?"],"answer":"nCr(m + w, r) - nCr(m, r) - nCr(m, r - 1)*nCr(w, 1) - (k == 3)*nCr(m, r - 2)*nCr(w, 2)","format":"int","positive":true,"distractors":[{"expr":"nCr(w, k)*nCr(m + w - k, r - k)","why":"এভাবে একই কমিটি একাধিকবার গোনা হয়।"},{"expr":"nCr(m + w, r)","why":"শর্ত বাদ পড়েছে।"},{"expr":"nCr(w, k)*nCr(m, r - k)","why":"এটা ঠিক k জন মহিলা — বেশিও হতে পারে।"}],"solution":["মোট − (কম মহিলাওয়ালা কমিটি)।","= {=nCr(m + w, r)|int} − … = {=nCr(m + w, r) - nCr(m, r) - nCr(m, r - 1)*nCr(w, 1) - (k == 3)*nCr(m, r - 2)*nCr(w, 2)|int}।"]}],"concept":["\"অন্তত\" থাকলে উল্টো দিক থেকে (মোট − অনাকাঙ্ক্ষিত) গোনা সহজ।"],"constraints":["k <= w","r - k >= 0"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 জন পুরুষ ও 4 জন মহিলা থেকে 5 জনের একটি কমিটি গঠন করতে হবে যাতে অন্তত 3 জন মহিলা থাকেন। কত উপায়ে কমিটি গঠন করা যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"60"},{"key":"b","text":"252"},{"key":"c","text":"66"},{"key":"d","text":"84"}]$j$::jsonb, 'engine:AM1.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 5) and not exists (select 1 from questions x where x.body = $j$6 জন পুরুষ ও 4 জন মহিলা থেকে 5 জনের একটি কমিটি গঠন করতে হবে যাতে অন্তত 3 জন মহিলা থাকেন। কত উপায়ে কমিটি গঠন করা যায়?$j$ and x.source_note = 'engine:AM1.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$মোট − (কম মহিলাওয়ালা কমিটি)।
= 252 − … = 66।

অন্যগুলো কেন নয়:
- **ক:** এটা ঠিক k জন মহিলা — বেশিও হতে পারে।
- **খ:** শর্ত বাদ পড়েছে।
- **ঘ:** এভাবে একই কমিটি একাধিকবার গোনা হয়।

> "অন্তত" থাকলে উল্টো দিক থেকে (মোট − অনাকাঙ্ক্ষিত) গোনা সহজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 জন পুরুষ ও 4 জন মহিলা থেকে 4 জনের একটি কমিটি গঠন করতে হবে যাতে অন্তত 2 জন মহিলা থাকেন। কত উপায়ে কমিটি গঠন করা যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"126"},{"key":"b","text":"81"},{"key":"c","text":"60"},{"key":"d","text":"162"}]$j$::jsonb, 'engine:AM1.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 5) and not exists (select 1 from questions x where x.body = $j$5 জন পুরুষ ও 4 জন মহিলা থেকে 4 জনের একটি কমিটি গঠন করতে হবে যাতে অন্তত 2 জন মহিলা থাকেন। কত উপায়ে কমিটি গঠন করা যায়?$j$ and x.source_note = 'engine:AM1.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$মোট − (কম মহিলাওয়ালা কমিটি)।
= 126 − … = 81।

অন্যগুলো কেন নয়:
- **ক:** এভাবে একই কমিটি একাধিকবার গোনা হয়।
- **গ:** এটা ঠিক k জন মহিলা — বেশিও হতে পারে।
- **ঘ:** A common slip value — recheck each step.

> "অন্তত" থাকলে উল্টো দিক থেকে (মোট − অনাকাঙ্ক্ষিত) গোনা সহজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 জন পুরুষ ও 4 জন মহিলা থেকে 4 জনের একটি কমিটি গঠন করতে হবে যাতে অন্তত 2 জন মহিলা থাকেন। কত উপায়ে কমিটি গঠন করা যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"210"},{"key":"b","text":"115"},{"key":"c","text":"90"},{"key":"d","text":"168"}]$j$::jsonb, 'engine:AM1.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 5) and not exists (select 1 from questions x where x.body = $j$6 জন পুরুষ ও 4 জন মহিলা থেকে 4 জনের একটি কমিটি গঠন করতে হবে যাতে অন্তত 2 জন মহিলা থাকেন। কত উপায়ে কমিটি গঠন করা যায়?$j$ and x.source_note = 'engine:AM1.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$মোট − (কম মহিলাওয়ালা কমিটি)।
= 210 − … = 115।

অন্যগুলো কেন নয়:
- **ক:** শর্ত বাদ পড়েছে।
- **গ:** এটা ঠিক k জন মহিলা — বেশিও হতে পারে।
- **ঘ:** এভাবে একই কমিটি একাধিকবার গোনা হয়।

> "অন্তত" থাকলে উল্টো দিক থেকে (মোট − অনাকাঙ্ক্ষিত) গোনা সহজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 জন পুরুষ ও 5 জন মহিলা থেকে 5 জনের একটি কমিটি গঠন করতে হবে যাতে অন্তত 2 জন মহিলা থাকেন। কত উপায়ে কমিটি গঠন করা যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"462"},{"key":"b","text":"840"},{"key":"c","text":"200"},{"key":"d","text":"381"}]$j$::jsonb, 'engine:AM1.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 5) and not exists (select 1 from questions x where x.body = $j$6 জন পুরুষ ও 5 জন মহিলা থেকে 5 জনের একটি কমিটি গঠন করতে হবে যাতে অন্তত 2 জন মহিলা থাকেন। কত উপায়ে কমিটি গঠন করা যায়?$j$ and x.source_note = 'engine:AM1.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$মোট − (কম মহিলাওয়ালা কমিটি)।
= 462 − … = 381।

অন্যগুলো কেন নয়:
- **ক:** শর্ত বাদ পড়েছে।
- **খ:** এভাবে একই কমিটি একাধিকবার গোনা হয়।
- **গ:** এটা ঠিক k জন মহিলা — বেশিও হতে পারে।

> "অন্তত" থাকলে উল্টো দিক থেকে (মোট − অনাকাঙ্ক্ষিত) গোনা সহজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 জন পুরুষ ও 4 জন মহিলা থেকে 4 জনের একটি কমিটি গঠন করতে হবে যাতে অন্তত 2 জন মহিলা থাকেন। কত উপায়ে কমিটি গঠন করা যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"126"},{"key":"b","text":"162"},{"key":"c","text":"60"},{"key":"d","text":"81"}]$j$::jsonb, 'engine:AM1.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 5) and not exists (select 1 from questions x where x.body = $j$5 জন পুরুষ ও 4 জন মহিলা থেকে 4 জনের একটি কমিটি গঠন করতে হবে যাতে অন্তত 2 জন মহিলা থাকেন। কত উপায়ে কমিটি গঠন করা যায়?$j$ and x.source_note = 'engine:AM1.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$মোট − (কম মহিলাওয়ালা কমিটি)।
= 126 − … = 81।

অন্যগুলো কেন নয়:
- **ক:** এভাবে একই কমিটি একাধিকবার গোনা হয়।
- **খ:** A common slip value — recheck each step.
- **গ:** এটা ঠিক k জন মহিলা — বেশিও হতে পারে।

> "অন্তত" থাকলে উল্টো দিক থেকে (মোট − অনাকাঙ্ক্ষিত) গোনা সহজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$7 জন পুরুষ ও 4 জন মহিলা থেকে 5 জনের একটি কমিটি গঠন করতে হবে যাতে অন্তত 3 জন মহিলা থাকেন। কত উপায়ে কমিটি গঠন করা যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"91"},{"key":"b","text":"462"},{"key":"c","text":"84"},{"key":"d","text":"112"}]$j$::jsonb, 'engine:AM1.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 5) and not exists (select 1 from questions x where x.body = $j$7 জন পুরুষ ও 4 জন মহিলা থেকে 5 জনের একটি কমিটি গঠন করতে হবে যাতে অন্তত 3 জন মহিলা থাকেন। কত উপায়ে কমিটি গঠন করা যায়?$j$ and x.source_note = 'engine:AM1.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$মোট − (কম মহিলাওয়ালা কমিটি)।
= 462 − … = 91।

অন্যগুলো কেন নয়:
- **খ:** শর্ত বাদ পড়েছে।
- **গ:** এটা ঠিক k জন মহিলা — বেশিও হতে পারে।
- **ঘ:** এভাবে একই কমিটি একাধিকবার গোনা হয়।

> "অন্তত" থাকলে উল্টো দিক থেকে (মোট − অনাকাঙ্ক্ষিত) গোনা সহজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 জন পুরুষ ও 5 জন মহিলা থেকে 4 জনের একটি কমিটি গঠন করতে হবে যাতে অন্তত 3 জন মহিলা থাকেন। কত উপায়ে কমিটি গঠন করা যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"50"},{"key":"b","text":"70"},{"key":"c","text":"210"},{"key":"d","text":"55"}]$j$::jsonb, 'engine:AM1.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 5) and not exists (select 1 from questions x where x.body = $j$5 জন পুরুষ ও 5 জন মহিলা থেকে 4 জনের একটি কমিটি গঠন করতে হবে যাতে অন্তত 3 জন মহিলা থাকেন। কত উপায়ে কমিটি গঠন করা যায়?$j$ and x.source_note = 'engine:AM1.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$মোট − (কম মহিলাওয়ালা কমিটি)।
= 210 − … = 55।

অন্যগুলো কেন নয়:
- **ক:** এটা ঠিক k জন মহিলা — বেশিও হতে পারে।
- **খ:** এভাবে একই কমিটি একাধিকবার গোনা হয়।
- **গ:** শর্ত বাদ পড়েছে।

> "অন্তত" থাকলে উল্টো দিক থেকে (মোট − অনাকাঙ্ক্ষিত) গোনা সহজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 জন পুরুষ ও 5 জন মহিলা থেকে 5 জনের একটি কমিটি গঠন করতে হবে যাতে অন্তত 3 জন মহিলা থাকেন। কত উপায়ে কমিটি গঠন করা যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"126"},{"key":"b","text":"252"},{"key":"c","text":"210"},{"key":"d","text":"100"}]$j$::jsonb, 'engine:AM1.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 5) and not exists (select 1 from questions x where x.body = $j$5 জন পুরুষ ও 5 জন মহিলা থেকে 5 জনের একটি কমিটি গঠন করতে হবে যাতে অন্তত 3 জন মহিলা থাকেন। কত উপায়ে কমিটি গঠন করা যায়?$j$ and x.source_note = 'engine:AM1.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$মোট − (কম মহিলাওয়ালা কমিটি)।
= 252 − … = 126।

অন্যগুলো কেন নয়:
- **খ:** শর্ত বাদ পড়েছে।
- **গ:** এভাবে একই কমিটি একাধিকবার গোনা হয়।
- **ঘ:** এটা ঠিক k জন মহিলা — বেশিও হতে পারে।

> "অন্তত" থাকলে উল্টো দিক থেকে (মোট − অনাকাঙ্ক্ষিত) গোনা সহজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 জন পুরুষ ও 4 জন মহিলা থেকে 5 জনের একটি কমিটি গঠন করতে হবে যাতে অন্তত 2 জন মহিলা থাকেন। কত উপায়ে কমিটি গঠন করা যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"336"},{"key":"b","text":"186"},{"key":"c","text":"252"},{"key":"d","text":"120"}]$j$::jsonb, 'engine:AM1.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 5) and not exists (select 1 from questions x where x.body = $j$6 জন পুরুষ ও 4 জন মহিলা থেকে 5 জনের একটি কমিটি গঠন করতে হবে যাতে অন্তত 2 জন মহিলা থাকেন। কত উপায়ে কমিটি গঠন করা যায়?$j$ and x.source_note = 'engine:AM1.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$মোট − (কম মহিলাওয়ালা কমিটি)।
= 252 − … = 186।

অন্যগুলো কেন নয়:
- **ক:** এভাবে একই কমিটি একাধিকবার গোনা হয়।
- **গ:** শর্ত বাদ পড়েছে।
- **ঘ:** এটা ঠিক k জন মহিলা — বেশিও হতে পারে।

> "অন্তত" থাকলে উল্টো দিক থেকে (মোট − অনাকাঙ্ক্ষিত) গোনা সহজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$7 জন পুরুষ ও 4 জন মহিলা থেকে 5 জনের একটি কমিটি গঠন করতে হবে যাতে অন্তত 2 জন মহিলা থাকেন। কত উপায়ে কমিটি গঠন করা যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"462"},{"key":"b","text":"210"},{"key":"c","text":"301"},{"key":"d","text":"504"}]$j$::jsonb, 'engine:AM1.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 5) and not exists (select 1 from questions x where x.body = $j$7 জন পুরুষ ও 4 জন মহিলা থেকে 5 জনের একটি কমিটি গঠন করতে হবে যাতে অন্তত 2 জন মহিলা থাকেন। কত উপায়ে কমিটি গঠন করা যায়?$j$ and x.source_note = 'engine:AM1.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$মোট − (কম মহিলাওয়ালা কমিটি)।
= 462 − … = 301।

অন্যগুলো কেন নয়:
- **ক:** শর্ত বাদ পড়েছে।
- **খ:** এটা ঠিক k জন মহিলা — বেশিও হতে পারে।
- **ঘ:** এভাবে একই কমিটি একাধিকবার গোনা হয়।

> "অন্তত" থাকলে উল্টো দিক থেকে (মোট − অনাকাঙ্ক্ষিত) গোনা সহজ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.5.3.t001', pg_temp.tid('hmath1', 5, 3), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM1.5.3.t001","topic":3,"level":3,"vars":{"n":{"set":[6,7,8]}},"variants":[{"stems":["{n} জন লোককে একটি গোল টেবিলে কত উপায়ে বসানো যায় যাতে নির্দিষ্ট দুজন সবসময় পাশাপাশি বসেন?"],"answer":"2*fact(n - 2)","format":"int","positive":true,"distractors":[{"expr":"fact(n - 1)","why":"এটা কোনো শর্ত ছাড়া।"},{"expr":"2*fact(n - 1)","why":"দুজনকে এক ধরলে n − 1 একক, বৃত্তে (n − 2)!।"},{"expr":"fact(n - 2)","why":"দুজন নিজেরা 2! উপায়ে বসেন।"}],"solution":["দুজনকে এক একক ধরলে {=n-1|int} একক → বৃত্তে ({=n-2|int})! উপায়।","× 2! = {=2*fact(n - 2)|int}।"]}],"concept":["বৃত্তাকার বিন্যাসে একজনকে স্থির ধরে (n − 1)!।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$8 জন লোককে একটি গোল টেবিলে কত উপায়ে বসানো যায় যাতে নির্দিষ্ট দুজন সবসময় পাশাপাশি বসেন?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1440"},{"key":"b","text":"720"},{"key":"c","text":"2880"},{"key":"d","text":"5040"}]$j$::jsonb, 'engine:AM1.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$8 জন লোককে একটি গোল টেবিলে কত উপায়ে বসানো যায় যাতে নির্দিষ্ট দুজন সবসময় পাশাপাশি বসেন?$j$ and x.source_note = 'engine:AM1.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$দুজনকে এক একক ধরলে 7 একক → বৃত্তে (6)! উপায়।
× 2! = 1440।

অন্যগুলো কেন নয়:
- **খ:** দুজন নিজেরা 2! উপায়ে বসেন।
- **গ:** A common slip value — recheck each step.
- **ঘ:** এটা কোনো শর্ত ছাড়া।

> বৃত্তাকার বিন্যাসে একজনকে স্থির ধরে (n − 1)!।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$7 জন লোককে একটি গোল টেবিলে কত উপায়ে বসানো যায় যাতে নির্দিষ্ট দুজন সবসময় পাশাপাশি বসেন?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"240"},{"key":"b","text":"720"},{"key":"c","text":"120"},{"key":"d","text":"1440"}]$j$::jsonb, 'engine:AM1.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$7 জন লোককে একটি গোল টেবিলে কত উপায়ে বসানো যায় যাতে নির্দিষ্ট দুজন সবসময় পাশাপাশি বসেন?$j$ and x.source_note = 'engine:AM1.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$দুজনকে এক একক ধরলে 6 একক → বৃত্তে (5)! উপায়।
× 2! = 240।

অন্যগুলো কেন নয়:
- **খ:** এটা কোনো শর্ত ছাড়া।
- **গ:** দুজন নিজেরা 2! উপায়ে বসেন।
- **ঘ:** দুজনকে এক ধরলে n − 1 একক, বৃত্তে (n − 2)!।

> বৃত্তাকার বিন্যাসে একজনকে স্থির ধরে (n − 1)!।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$7 জন লোককে একটি গোল টেবিলে কত উপায়ে বসানো যায় যাতে নির্দিষ্ট দুজন সবসময় পাশাপাশি বসেন?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"240"},{"key":"b","text":"1440"},{"key":"c","text":"120"},{"key":"d","text":"720"}]$j$::jsonb, 'engine:AM1.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$7 জন লোককে একটি গোল টেবিলে কত উপায়ে বসানো যায় যাতে নির্দিষ্ট দুজন সবসময় পাশাপাশি বসেন?$j$ and x.source_note = 'engine:AM1.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$দুজনকে এক একক ধরলে 6 একক → বৃত্তে (5)! উপায়।
× 2! = 240।

অন্যগুলো কেন নয়:
- **খ:** দুজনকে এক ধরলে n − 1 একক, বৃত্তে (n − 2)!।
- **গ:** দুজন নিজেরা 2! উপায়ে বসেন।
- **ঘ:** এটা কোনো শর্ত ছাড়া।

> বৃত্তাকার বিন্যাসে একজনকে স্থির ধরে (n − 1)!।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$7 জন লোককে একটি গোল টেবিলে কত উপায়ে বসানো যায় যাতে নির্দিষ্ট দুজন সবসময় পাশাপাশি বসেন?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"240"},{"key":"b","text":"120"},{"key":"c","text":"720"},{"key":"d","text":"1440"}]$j$::jsonb, 'engine:AM1.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$7 জন লোককে একটি গোল টেবিলে কত উপায়ে বসানো যায় যাতে নির্দিষ্ট দুজন সবসময় পাশাপাশি বসেন?$j$ and x.source_note = 'engine:AM1.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$দুজনকে এক একক ধরলে 6 একক → বৃত্তে (5)! উপায়।
× 2! = 240।

অন্যগুলো কেন নয়:
- **খ:** দুজন নিজেরা 2! উপায়ে বসেন।
- **গ:** এটা কোনো শর্ত ছাড়া।
- **ঘ:** দুজনকে এক ধরলে n − 1 একক, বৃত্তে (n − 2)!।

> বৃত্তাকার বিন্যাসে একজনকে স্থির ধরে (n − 1)!।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$8 জন লোককে একটি গোল টেবিলে কত উপায়ে বসানো যায় যাতে নির্দিষ্ট দুজন সবসময় পাশাপাশি বসেন?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2880"},{"key":"b","text":"720"},{"key":"c","text":"1440"},{"key":"d","text":"5040"}]$j$::jsonb, 'engine:AM1.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$8 জন লোককে একটি গোল টেবিলে কত উপায়ে বসানো যায় যাতে নির্দিষ্ট দুজন সবসময় পাশাপাশি বসেন?$j$ and x.source_note = 'engine:AM1.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$দুজনকে এক একক ধরলে 7 একক → বৃত্তে (6)! উপায়।
× 2! = 1440।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** দুজন নিজেরা 2! উপায়ে বসেন।
- **ঘ:** এটা কোনো শর্ত ছাড়া।

> বৃত্তাকার বিন্যাসে একজনকে স্থির ধরে (n − 1)!।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 জন লোককে একটি গোল টেবিলে কত উপায়ে বসানো যায় যাতে নির্দিষ্ট দুজন সবসময় পাশাপাশি বসেন?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"24"},{"key":"b","text":"120"},{"key":"c","text":"48"},{"key":"d","text":"240"}]$j$::jsonb, 'engine:AM1.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$6 জন লোককে একটি গোল টেবিলে কত উপায়ে বসানো যায় যাতে নির্দিষ্ট দুজন সবসময় পাশাপাশি বসেন?$j$ and x.source_note = 'engine:AM1.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$দুজনকে এক একক ধরলে 5 একক → বৃত্তে (4)! উপায়।
× 2! = 48।

অন্যগুলো কেন নয়:
- **ক:** দুজন নিজেরা 2! উপায়ে বসেন।
- **খ:** এটা কোনো শর্ত ছাড়া।
- **ঘ:** দুজনকে এক ধরলে n − 1 একক, বৃত্তে (n − 2)!।

> বৃত্তাকার বিন্যাসে একজনকে স্থির ধরে (n − 1)!।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 জন লোককে একটি গোল টেবিলে কত উপায়ে বসানো যায় যাতে নির্দিষ্ট দুজন সবসময় পাশাপাশি বসেন?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"24"},{"key":"b","text":"48"},{"key":"c","text":"120"},{"key":"d","text":"240"}]$j$::jsonb, 'engine:AM1.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$6 জন লোককে একটি গোল টেবিলে কত উপায়ে বসানো যায় যাতে নির্দিষ্ট দুজন সবসময় পাশাপাশি বসেন?$j$ and x.source_note = 'engine:AM1.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$দুজনকে এক একক ধরলে 5 একক → বৃত্তে (4)! উপায়।
× 2! = 48।

অন্যগুলো কেন নয়:
- **ক:** দুজন নিজেরা 2! উপায়ে বসেন।
- **গ:** এটা কোনো শর্ত ছাড়া।
- **ঘ:** দুজনকে এক ধরলে n − 1 একক, বৃত্তে (n − 2)!।

> বৃত্তাকার বিন্যাসে একজনকে স্থির ধরে (n − 1)!।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$7 জন লোককে একটি গোল টেবিলে কত উপায়ে বসানো যায় যাতে নির্দিষ্ট দুজন সবসময় পাশাপাশি বসেন?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"720"},{"key":"b","text":"120"},{"key":"c","text":"240"},{"key":"d","text":"1440"}]$j$::jsonb, 'engine:AM1.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$7 জন লোককে একটি গোল টেবিলে কত উপায়ে বসানো যায় যাতে নির্দিষ্ট দুজন সবসময় পাশাপাশি বসেন?$j$ and x.source_note = 'engine:AM1.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$দুজনকে এক একক ধরলে 6 একক → বৃত্তে (5)! উপায়।
× 2! = 240।

অন্যগুলো কেন নয়:
- **ক:** এটা কোনো শর্ত ছাড়া।
- **খ:** দুজন নিজেরা 2! উপায়ে বসেন।
- **ঘ:** দুজনকে এক ধরলে n − 1 একক, বৃত্তে (n − 2)!।

> বৃত্তাকার বিন্যাসে একজনকে স্থির ধরে (n − 1)!।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$8 জন লোককে একটি গোল টেবিলে কত উপায়ে বসানো যায় যাতে নির্দিষ্ট দুজন সবসময় পাশাপাশি বসেন?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1440"},{"key":"b","text":"720"},{"key":"c","text":"5040"},{"key":"d","text":"2880"}]$j$::jsonb, 'engine:AM1.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$8 জন লোককে একটি গোল টেবিলে কত উপায়ে বসানো যায় যাতে নির্দিষ্ট দুজন সবসময় পাশাপাশি বসেন?$j$ and x.source_note = 'engine:AM1.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$দুজনকে এক একক ধরলে 7 একক → বৃত্তে (6)! উপায়।
× 2! = 1440।

অন্যগুলো কেন নয়:
- **খ:** দুজন নিজেরা 2! উপায়ে বসেন।
- **গ:** এটা কোনো শর্ত ছাড়া।
- **ঘ:** A common slip value — recheck each step.

> বৃত্তাকার বিন্যাসে একজনকে স্থির ধরে (n − 1)!।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 জন লোককে একটি গোল টেবিলে কত উপায়ে বসানো যায় যাতে নির্দিষ্ট দুজন সবসময় পাশাপাশি বসেন?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"120"},{"key":"b","text":"48"},{"key":"c","text":"240"},{"key":"d","text":"24"}]$j$::jsonb, 'engine:AM1.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$6 জন লোককে একটি গোল টেবিলে কত উপায়ে বসানো যায় যাতে নির্দিষ্ট দুজন সবসময় পাশাপাশি বসেন?$j$ and x.source_note = 'engine:AM1.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$দুজনকে এক একক ধরলে 5 একক → বৃত্তে (4)! উপায়।
× 2! = 48।

অন্যগুলো কেন নয়:
- **ক:** এটা কোনো শর্ত ছাড়া।
- **গ:** দুজনকে এক ধরলে n − 1 একক, বৃত্তে (n − 2)!।
- **ঘ:** দুজন নিজেরা 2! উপায়ে বসেন।

> বৃত্তাকার বিন্যাসে একজনকে স্থির ধরে (n − 1)!।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.5.4.t001', pg_temp.tid('hmath1', 5, 4), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM1.5.4.t001","topic":4,"level":3,"vars":{"n":{"set":[8,10,12,15]}},"variants":[{"stems":["{n} বাহুবিশিষ্ট একটি বহুভুজের কর্ণের সংখ্যা কত?"],"answer":"nCr(n, 2) - n","format":"int","positive":true,"distractors":[{"expr":"nCr(n, 2)","why":"বাহুগুলোও গোনা হয়ে গেছে — বাদ দাও।"},{"expr":"n*(n - 3)","why":"প্রতিটি কর্ণ দুবার গোনা — ভাগ 2।"},{"expr":"nCr(n, 2) - 2*n","why":"বাহু n টি।"}],"solution":["যেকোনো দুই শীর্ষ যোগ: ⁿC₂ = {=nCr(n, 2)|int}।","বাহু বাদ: {=nCr(n, 2)|int} − {n} = {=nCr(n, 2) - n|int}।"]}],"concept":["কর্ণ = n(n − 3)/2।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$12 বাহুবিশিষ্ট একটি বহুভুজের কর্ণের সংখ্যা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"108"},{"key":"b","text":"54"},{"key":"c","text":"42"},{"key":"d","text":"66"}]$j$::jsonb, 'engine:AM1.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$12 বাহুবিশিষ্ট একটি বহুভুজের কর্ণের সংখ্যা কত?$j$ and x.source_note = 'engine:AM1.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$যেকোনো দুই শীর্ষ যোগ: ⁿC₂ = 66।
বাহু বাদ: 66 − 12 = 54।

অন্যগুলো কেন নয়:
- **ক:** প্রতিটি কর্ণ দুবার গোনা — ভাগ 2।
- **গ:** বাহু n টি।
- **ঘ:** বাহুগুলোও গোনা হয়ে গেছে — বাদ দাও।

> কর্ণ = n(n − 3)/2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$12 বাহুবিশিষ্ট একটি বহুভুজের কর্ণের সংখ্যা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"42"},{"key":"b","text":"108"},{"key":"c","text":"66"},{"key":"d","text":"54"}]$j$::jsonb, 'engine:AM1.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$12 বাহুবিশিষ্ট একটি বহুভুজের কর্ণের সংখ্যা কত?$j$ and x.source_note = 'engine:AM1.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$যেকোনো দুই শীর্ষ যোগ: ⁿC₂ = 66।
বাহু বাদ: 66 − 12 = 54।

অন্যগুলো কেন নয়:
- **ক:** বাহু n টি।
- **খ:** প্রতিটি কর্ণ দুবার গোনা — ভাগ 2।
- **গ:** বাহুগুলোও গোনা হয়ে গেছে — বাদ দাও।

> কর্ণ = n(n − 3)/2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 বাহুবিশিষ্ট একটি বহুভুজের কর্ণের সংখ্যা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"35"},{"key":"b","text":"70"},{"key":"c","text":"45"},{"key":"d","text":"25"}]$j$::jsonb, 'engine:AM1.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$10 বাহুবিশিষ্ট একটি বহুভুজের কর্ণের সংখ্যা কত?$j$ and x.source_note = 'engine:AM1.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$যেকোনো দুই শীর্ষ যোগ: ⁿC₂ = 45।
বাহু বাদ: 45 − 10 = 35।

অন্যগুলো কেন নয়:
- **খ:** প্রতিটি কর্ণ দুবার গোনা — ভাগ 2।
- **গ:** বাহুগুলোও গোনা হয়ে গেছে — বাদ দাও।
- **ঘ:** বাহু n টি।

> কর্ণ = n(n − 3)/2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$15 বাহুবিশিষ্ট একটি বহুভুজের কর্ণের সংখ্যা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"90"},{"key":"b","text":"180"},{"key":"c","text":"105"},{"key":"d","text":"75"}]$j$::jsonb, 'engine:AM1.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$15 বাহুবিশিষ্ট একটি বহুভুজের কর্ণের সংখ্যা কত?$j$ and x.source_note = 'engine:AM1.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$যেকোনো দুই শীর্ষ যোগ: ⁿC₂ = 105।
বাহু বাদ: 105 − 15 = 90।

অন্যগুলো কেন নয়:
- **খ:** প্রতিটি কর্ণ দুবার গোনা — ভাগ 2।
- **গ:** বাহুগুলোও গোনা হয়ে গেছে — বাদ দাও।
- **ঘ:** বাহু n টি।

> কর্ণ = n(n − 3)/2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$12 বাহুবিশিষ্ট একটি বহুভুজের কর্ণের সংখ্যা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"108"},{"key":"b","text":"42"},{"key":"c","text":"54"},{"key":"d","text":"66"}]$j$::jsonb, 'engine:AM1.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$12 বাহুবিশিষ্ট একটি বহুভুজের কর্ণের সংখ্যা কত?$j$ and x.source_note = 'engine:AM1.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$যেকোনো দুই শীর্ষ যোগ: ⁿC₂ = 66।
বাহু বাদ: 66 − 12 = 54।

অন্যগুলো কেন নয়:
- **ক:** প্রতিটি কর্ণ দুবার গোনা — ভাগ 2।
- **খ:** বাহু n টি।
- **ঘ:** বাহুগুলোও গোনা হয়ে গেছে — বাদ দাও।

> কর্ণ = n(n − 3)/2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$15 বাহুবিশিষ্ট একটি বহুভুজের কর্ণের সংখ্যা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"180"},{"key":"b","text":"90"},{"key":"c","text":"75"},{"key":"d","text":"105"}]$j$::jsonb, 'engine:AM1.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$15 বাহুবিশিষ্ট একটি বহুভুজের কর্ণের সংখ্যা কত?$j$ and x.source_note = 'engine:AM1.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$যেকোনো দুই শীর্ষ যোগ: ⁿC₂ = 105।
বাহু বাদ: 105 − 15 = 90।

অন্যগুলো কেন নয়:
- **ক:** প্রতিটি কর্ণ দুবার গোনা — ভাগ 2।
- **গ:** বাহু n টি।
- **ঘ:** বাহুগুলোও গোনা হয়ে গেছে — বাদ দাও।

> কর্ণ = n(n − 3)/2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 বাহুবিশিষ্ট একটি বহুভুজের কর্ণের সংখ্যা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"35"},{"key":"b","text":"25"},{"key":"c","text":"45"},{"key":"d","text":"70"}]$j$::jsonb, 'engine:AM1.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$10 বাহুবিশিষ্ট একটি বহুভুজের কর্ণের সংখ্যা কত?$j$ and x.source_note = 'engine:AM1.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$যেকোনো দুই শীর্ষ যোগ: ⁿC₂ = 45।
বাহু বাদ: 45 − 10 = 35।

অন্যগুলো কেন নয়:
- **খ:** বাহু n টি।
- **গ:** বাহুগুলোও গোনা হয়ে গেছে — বাদ দাও।
- **ঘ:** প্রতিটি কর্ণ দুবার গোনা — ভাগ 2।

> কর্ণ = n(n − 3)/2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 বাহুবিশিষ্ট একটি বহুভুজের কর্ণের সংখ্যা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"70"},{"key":"b","text":"25"},{"key":"c","text":"35"},{"key":"d","text":"45"}]$j$::jsonb, 'engine:AM1.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$10 বাহুবিশিষ্ট একটি বহুভুজের কর্ণের সংখ্যা কত?$j$ and x.source_note = 'engine:AM1.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$যেকোনো দুই শীর্ষ যোগ: ⁿC₂ = 45।
বাহু বাদ: 45 − 10 = 35।

অন্যগুলো কেন নয়:
- **ক:** প্রতিটি কর্ণ দুবার গোনা — ভাগ 2।
- **খ:** বাহু n টি।
- **ঘ:** বাহুগুলোও গোনা হয়ে গেছে — বাদ দাও।

> কর্ণ = n(n − 3)/2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 বাহুবিশিষ্ট একটি বহুভুজের কর্ণের সংখ্যা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"25"},{"key":"b","text":"70"},{"key":"c","text":"45"},{"key":"d","text":"35"}]$j$::jsonb, 'engine:AM1.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$10 বাহুবিশিষ্ট একটি বহুভুজের কর্ণের সংখ্যা কত?$j$ and x.source_note = 'engine:AM1.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$যেকোনো দুই শীর্ষ যোগ: ⁿC₂ = 45।
বাহু বাদ: 45 − 10 = 35।

অন্যগুলো কেন নয়:
- **ক:** বাহু n টি।
- **খ:** প্রতিটি কর্ণ দুবার গোনা — ভাগ 2।
- **গ:** বাহুগুলোও গোনা হয়ে গেছে — বাদ দাও।

> কর্ণ = n(n − 3)/2।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$15 বাহুবিশিষ্ট একটি বহুভুজের কর্ণের সংখ্যা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"75"},{"key":"b","text":"180"},{"key":"c","text":"105"},{"key":"d","text":"90"}]$j$::jsonb, 'engine:AM1.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 4) and not exists (select 1 from questions x where x.body = $j$15 বাহুবিশিষ্ট একটি বহুভুজের কর্ণের সংখ্যা কত?$j$ and x.source_note = 'engine:AM1.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$যেকোনো দুই শীর্ষ যোগ: ⁿC₂ = 105।
বাহু বাদ: 105 − 15 = 90।

অন্যগুলো কেন নয়:
- **ক:** বাহু n টি।
- **খ:** প্রতিটি কর্ণ দুবার গোনা — ভাগ 2।
- **গ:** বাহুগুলোও গোনা হয়ে গেছে — বাদ দাও।

> কর্ণ = n(n − 3)/2।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.5.3.t002', pg_temp.tid('hmath1', 5, 3), 'template', 4, 'admission', 'bn', $j${"kind":"template","id":"AM1.5.3.t002","topic":3,"level":4,"vars":{"n":{"set":[5,6,7]},"v":{"set":[2,3]}},"variants":[{"stems":["{n}টি ভিন্ন বর্ণের একটি শব্দে {v}টি স্বরবর্ণ আছে। স্বরবর্ণগুলোকে সবসময় একসাথে রেখে বর্ণগুলো কত উপায়ে সাজানো যায়?"],"answer":"fact(n - v + 1)*fact(v)","format":"int","positive":true,"distractors":[{"expr":"fact(n - v + 1)","why":"স্বরবর্ণগুলো নিজেদের মধ্যে v! উপায়ে সাজে।"},{"expr":"fact(n)","why":"শর্ত বাদ পড়েছে।"},{"expr":"fact(n - v)*fact(v)","why":"স্বরবর্ণের দলটিও একটি একক।"}],"solution":["স্বরবর্ণের দলকে এক একক ধরলে {=n-v+1|int} একক → ({=n-v+1|int})!।","× {v}! = {=fact(n - v + 1)*fact(v)|int}।"]}],"concept":["\"একসাথে\" → দল বানাও; \"একসাথে নয়\" → মোট − একসাথে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$7টি ভিন্ন বর্ণের একটি শব্দে 3টি স্বরবর্ণ আছে। স্বরবর্ণগুলোকে সবসময় একসাথে রেখে বর্ণগুলো কত উপায়ে সাজানো যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"720"},{"key":"b","text":"120"},{"key":"c","text":"144"},{"key":"d","text":"5040"}]$j$::jsonb, 'engine:AM1.5.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$7টি ভিন্ন বর্ণের একটি শব্দে 3টি স্বরবর্ণ আছে। স্বরবর্ণগুলোকে সবসময় একসাথে রেখে বর্ণগুলো কত উপায়ে সাজানো যায়?$j$ and x.source_note = 'engine:AM1.5.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$স্বরবর্ণের দলকে এক একক ধরলে 5 একক → (5)!।
× 3! = 720।

অন্যগুলো কেন নয়:
- **খ:** স্বরবর্ণগুলো নিজেদের মধ্যে v! উপায়ে সাজে।
- **গ:** স্বরবর্ণের দলটিও একটি একক।
- **ঘ:** শর্ত বাদ পড়েছে।

> "একসাথে" → দল বানাও; "একসাথে নয়" → মোট − একসাথে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6টি ভিন্ন বর্ণের একটি শব্দে 2টি স্বরবর্ণ আছে। স্বরবর্ণগুলোকে সবসময় একসাথে রেখে বর্ণগুলো কত উপায়ে সাজানো যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"120"},{"key":"b","text":"48"},{"key":"c","text":"720"},{"key":"d","text":"240"}]$j$::jsonb, 'engine:AM1.5.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$6টি ভিন্ন বর্ণের একটি শব্দে 2টি স্বরবর্ণ আছে। স্বরবর্ণগুলোকে সবসময় একসাথে রেখে বর্ণগুলো কত উপায়ে সাজানো যায়?$j$ and x.source_note = 'engine:AM1.5.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$স্বরবর্ণের দলকে এক একক ধরলে 5 একক → (5)!।
× 2! = 240।

অন্যগুলো কেন নয়:
- **ক:** স্বরবর্ণগুলো নিজেদের মধ্যে v! উপায়ে সাজে।
- **খ:** স্বরবর্ণের দলটিও একটি একক।
- **গ:** শর্ত বাদ পড়েছে।

> "একসাথে" → দল বানাও; "একসাথে নয়" → মোট − একসাথে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5টি ভিন্ন বর্ণের একটি শব্দে 2টি স্বরবর্ণ আছে। স্বরবর্ণগুলোকে সবসময় একসাথে রেখে বর্ণগুলো কত উপায়ে সাজানো যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"12"},{"key":"b","text":"120"},{"key":"c","text":"24"},{"key":"d","text":"48"}]$j$::jsonb, 'engine:AM1.5.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$5টি ভিন্ন বর্ণের একটি শব্দে 2টি স্বরবর্ণ আছে। স্বরবর্ণগুলোকে সবসময় একসাথে রেখে বর্ণগুলো কত উপায়ে সাজানো যায়?$j$ and x.source_note = 'engine:AM1.5.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$স্বরবর্ণের দলকে এক একক ধরলে 4 একক → (4)!।
× 2! = 48।

অন্যগুলো কেন নয়:
- **ক:** স্বরবর্ণের দলটিও একটি একক।
- **খ:** শর্ত বাদ পড়েছে।
- **গ:** স্বরবর্ণগুলো নিজেদের মধ্যে v! উপায়ে সাজে।

> "একসাথে" → দল বানাও; "একসাথে নয়" → মোট − একসাথে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5টি ভিন্ন বর্ণের একটি শব্দে 3টি স্বরবর্ণ আছে। স্বরবর্ণগুলোকে সবসময় একসাথে রেখে বর্ণগুলো কত উপায়ে সাজানো যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"6"},{"key":"b","text":"36"},{"key":"c","text":"120"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:AM1.5.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$5টি ভিন্ন বর্ণের একটি শব্দে 3টি স্বরবর্ণ আছে। স্বরবর্ণগুলোকে সবসময় একসাথে রেখে বর্ণগুলো কত উপায়ে সাজানো যায়?$j$ and x.source_note = 'engine:AM1.5.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$স্বরবর্ণের দলকে এক একক ধরলে 3 একক → (3)!।
× 3! = 36।

অন্যগুলো কেন নয়:
- **ক:** স্বরবর্ণগুলো নিজেদের মধ্যে v! উপায়ে সাজে।
- **গ:** শর্ত বাদ পড়েছে।
- **ঘ:** স্বরবর্ণের দলটিও একটি একক।

> "একসাথে" → দল বানাও; "একসাথে নয়" → মোট − একসাথে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5টি ভিন্ন বর্ণের একটি শব্দে 2টি স্বরবর্ণ আছে। স্বরবর্ণগুলোকে সবসময় একসাথে রেখে বর্ণগুলো কত উপায়ে সাজানো যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"120"},{"key":"b","text":"12"},{"key":"c","text":"48"},{"key":"d","text":"24"}]$j$::jsonb, 'engine:AM1.5.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$5টি ভিন্ন বর্ণের একটি শব্দে 2টি স্বরবর্ণ আছে। স্বরবর্ণগুলোকে সবসময় একসাথে রেখে বর্ণগুলো কত উপায়ে সাজানো যায়?$j$ and x.source_note = 'engine:AM1.5.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$স্বরবর্ণের দলকে এক একক ধরলে 4 একক → (4)!।
× 2! = 48।

অন্যগুলো কেন নয়:
- **ক:** শর্ত বাদ পড়েছে।
- **খ:** স্বরবর্ণের দলটিও একটি একক।
- **ঘ:** স্বরবর্ণগুলো নিজেদের মধ্যে v! উপায়ে সাজে।

> "একসাথে" → দল বানাও; "একসাথে নয়" → মোট − একসাথে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$7টি ভিন্ন বর্ণের একটি শব্দে 2টি স্বরবর্ণ আছে। স্বরবর্ণগুলোকে সবসময় একসাথে রেখে বর্ণগুলো কত উপায়ে সাজানো যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"720"},{"key":"b","text":"240"},{"key":"c","text":"1440"},{"key":"d","text":"5040"}]$j$::jsonb, 'engine:AM1.5.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$7টি ভিন্ন বর্ণের একটি শব্দে 2টি স্বরবর্ণ আছে। স্বরবর্ণগুলোকে সবসময় একসাথে রেখে বর্ণগুলো কত উপায়ে সাজানো যায়?$j$ and x.source_note = 'engine:AM1.5.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$স্বরবর্ণের দলকে এক একক ধরলে 6 একক → (6)!।
× 2! = 1440।

অন্যগুলো কেন নয়:
- **ক:** স্বরবর্ণগুলো নিজেদের মধ্যে v! উপায়ে সাজে।
- **খ:** স্বরবর্ণের দলটিও একটি একক।
- **ঘ:** শর্ত বাদ পড়েছে।

> "একসাথে" → দল বানাও; "একসাথে নয়" → মোট − একসাথে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$7টি ভিন্ন বর্ণের একটি শব্দে 2টি স্বরবর্ণ আছে। স্বরবর্ণগুলোকে সবসময় একসাথে রেখে বর্ণগুলো কত উপায়ে সাজানো যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"1440"},{"key":"b","text":"240"},{"key":"c","text":"5040"},{"key":"d","text":"720"}]$j$::jsonb, 'engine:AM1.5.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$7টি ভিন্ন বর্ণের একটি শব্দে 2টি স্বরবর্ণ আছে। স্বরবর্ণগুলোকে সবসময় একসাথে রেখে বর্ণগুলো কত উপায়ে সাজানো যায়?$j$ and x.source_note = 'engine:AM1.5.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$স্বরবর্ণের দলকে এক একক ধরলে 6 একক → (6)!।
× 2! = 1440।

অন্যগুলো কেন নয়:
- **খ:** স্বরবর্ণের দলটিও একটি একক।
- **গ:** শর্ত বাদ পড়েছে।
- **ঘ:** স্বরবর্ণগুলো নিজেদের মধ্যে v! উপায়ে সাজে।

> "একসাথে" → দল বানাও; "একসাথে নয়" → মোট − একসাথে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6টি ভিন্ন বর্ণের একটি শব্দে 3টি স্বরবর্ণ আছে। স্বরবর্ণগুলোকে সবসময় একসাথে রেখে বর্ণগুলো কত উপায়ে সাজানো যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"36"},{"key":"b","text":"720"},{"key":"c","text":"144"},{"key":"d","text":"24"}]$j$::jsonb, 'engine:AM1.5.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$6টি ভিন্ন বর্ণের একটি শব্দে 3টি স্বরবর্ণ আছে। স্বরবর্ণগুলোকে সবসময় একসাথে রেখে বর্ণগুলো কত উপায়ে সাজানো যায়?$j$ and x.source_note = 'engine:AM1.5.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$স্বরবর্ণের দলকে এক একক ধরলে 4 একক → (4)!।
× 3! = 144।

অন্যগুলো কেন নয়:
- **ক:** স্বরবর্ণের দলটিও একটি একক।
- **খ:** শর্ত বাদ পড়েছে।
- **ঘ:** স্বরবর্ণগুলো নিজেদের মধ্যে v! উপায়ে সাজে।

> "একসাথে" → দল বানাও; "একসাথে নয়" → মোট − একসাথে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5টি ভিন্ন বর্ণের একটি শব্দে 2টি স্বরবর্ণ আছে। স্বরবর্ণগুলোকে সবসময় একসাথে রেখে বর্ণগুলো কত উপায়ে সাজানো যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"120"},{"key":"b","text":"24"},{"key":"c","text":"48"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:AM1.5.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$5টি ভিন্ন বর্ণের একটি শব্দে 2টি স্বরবর্ণ আছে। স্বরবর্ণগুলোকে সবসময় একসাথে রেখে বর্ণগুলো কত উপায়ে সাজানো যায়?$j$ and x.source_note = 'engine:AM1.5.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$স্বরবর্ণের দলকে এক একক ধরলে 4 একক → (4)!।
× 2! = 48।

অন্যগুলো কেন নয়:
- **ক:** শর্ত বাদ পড়েছে।
- **খ:** স্বরবর্ণগুলো নিজেদের মধ্যে v! উপায়ে সাজে।
- **ঘ:** স্বরবর্ণের দলটিও একটি একক।

> "একসাথে" → দল বানাও; "একসাথে নয়" → মোট − একসাথে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$7টি ভিন্ন বর্ণের একটি শব্দে 3টি স্বরবর্ণ আছে। স্বরবর্ণগুলোকে সবসময় একসাথে রেখে বর্ণগুলো কত উপায়ে সাজানো যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"120"},{"key":"b","text":"144"},{"key":"c","text":"5040"},{"key":"d","text":"720"}]$j$::jsonb, 'engine:AM1.5.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 3) and not exists (select 1 from questions x where x.body = $j$7টি ভিন্ন বর্ণের একটি শব্দে 3টি স্বরবর্ণ আছে। স্বরবর্ণগুলোকে সবসময় একসাথে রেখে বর্ণগুলো কত উপায়ে সাজানো যায়?$j$ and x.source_note = 'engine:AM1.5.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$স্বরবর্ণের দলকে এক একক ধরলে 5 একক → (5)!।
× 3! = 720।

অন্যগুলো কেন নয়:
- **ক:** স্বরবর্ণগুলো নিজেদের মধ্যে v! উপায়ে সাজে।
- **খ:** স্বরবর্ণের দলটিও একটি একক।
- **গ:** শর্ত বাদ পড়েছে।

> "একসাথে" → দল বানাও; "একসাথে নয়" → মোট − একসাথে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.5.2.t001', pg_temp.tid('hmath1', 5, 2), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM1.5.2.t001","topic":2,"level":3,"vars":{"n":{"set":[5,6,7]}},"variants":[{"stems":["0 ছাড়া 1 থেকে {=n|int} অঙ্কগুলো দিয়ে (পুনরাবৃত্তি ছাড়া) কতগুলো 4 অঙ্কের জোড় সংখ্যা গঠন করা যায়?"],"answer":"floor(n/2)*(n - 1)*(n - 2)*(n - 3)","format":"int","positive":true,"distractors":[{"expr":"n*(n - 1)*(n - 2)*(n - 3)","why":"শেষ অঙ্ক জোড় হতে হবে।"},{"expr":"floor(n/2)*n*n*n","why":"পুনরাবৃত্তি নিষেধ।"},{"expr":"floor(n/2)*(n - 1)*(n - 2)","why":"চার অঙ্ক।"}],"solution":["এককের ঘরে জোড় অঙ্ক: {=floor(n/2)|int} উপায়।","বাকি তিন ঘর: {=n-1|int}×{=n-2|int}×{=n-3|int} → মোট {=floor(n/2)*(n - 1)*(n - 2)*(n - 3)|int}।"]}],"concept":["শর্তযুক্ত ঘর আগে পূরণ করো।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 ছাড়া 1 থেকে 5 অঙ্কগুলো দিয়ে (পুনরাবৃত্তি ছাড়া) কতগুলো 4 অঙ্কের জোড় সংখ্যা গঠন করা যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"48"},{"key":"b","text":"250"},{"key":"c","text":"24"},{"key":"d","text":"120"}]$j$::jsonb, 'engine:AM1.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 2) and not exists (select 1 from questions x where x.body = $j$0 ছাড়া 1 থেকে 5 অঙ্কগুলো দিয়ে (পুনরাবৃত্তি ছাড়া) কতগুলো 4 অঙ্কের জোড় সংখ্যা গঠন করা যায়?$j$ and x.source_note = 'engine:AM1.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$এককের ঘরে জোড় অঙ্ক: 2 উপায়।
বাকি তিন ঘর: 4×3×2 → মোট 48।

অন্যগুলো কেন নয়:
- **খ:** পুনরাবৃত্তি নিষেধ।
- **গ:** চার অঙ্ক।
- **ঘ:** শেষ অঙ্ক জোড় হতে হবে।

> শর্তযুক্ত ঘর আগে পূরণ করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 ছাড়া 1 থেকে 6 অঙ্কগুলো দিয়ে (পুনরাবৃত্তি ছাড়া) কতগুলো 4 অঙ্কের জোড় সংখ্যা গঠন করা যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"180"},{"key":"b","text":"648"},{"key":"c","text":"60"},{"key":"d","text":"360"}]$j$::jsonb, 'engine:AM1.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 2) and not exists (select 1 from questions x where x.body = $j$0 ছাড়া 1 থেকে 6 অঙ্কগুলো দিয়ে (পুনরাবৃত্তি ছাড়া) কতগুলো 4 অঙ্কের জোড় সংখ্যা গঠন করা যায়?$j$ and x.source_note = 'engine:AM1.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$এককের ঘরে জোড় অঙ্ক: 3 উপায়।
বাকি তিন ঘর: 5×4×3 → মোট 180।

অন্যগুলো কেন নয়:
- **খ:** পুনরাবৃত্তি নিষেধ।
- **গ:** চার অঙ্ক।
- **ঘ:** শেষ অঙ্ক জোড় হতে হবে।

> শর্তযুক্ত ঘর আগে পূরণ করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 ছাড়া 1 থেকে 6 অঙ্কগুলো দিয়ে (পুনরাবৃত্তি ছাড়া) কতগুলো 4 অঙ্কের জোড় সংখ্যা গঠন করা যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"648"},{"key":"b","text":"60"},{"key":"c","text":"360"},{"key":"d","text":"180"}]$j$::jsonb, 'engine:AM1.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 2) and not exists (select 1 from questions x where x.body = $j$0 ছাড়া 1 থেকে 6 অঙ্কগুলো দিয়ে (পুনরাবৃত্তি ছাড়া) কতগুলো 4 অঙ্কের জোড় সংখ্যা গঠন করা যায়?$j$ and x.source_note = 'engine:AM1.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$এককের ঘরে জোড় অঙ্ক: 3 উপায়।
বাকি তিন ঘর: 5×4×3 → মোট 180।

অন্যগুলো কেন নয়:
- **ক:** পুনরাবৃত্তি নিষেধ।
- **খ:** চার অঙ্ক।
- **গ:** শেষ অঙ্ক জোড় হতে হবে।

> শর্তযুক্ত ঘর আগে পূরণ করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 ছাড়া 1 থেকে 7 অঙ্কগুলো দিয়ে (পুনরাবৃত্তি ছাড়া) কতগুলো 4 অঙ্কের জোড় সংখ্যা গঠন করা যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"90"},{"key":"b","text":"840"},{"key":"c","text":"1029"},{"key":"d","text":"360"}]$j$::jsonb, 'engine:AM1.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 2) and not exists (select 1 from questions x where x.body = $j$0 ছাড়া 1 থেকে 7 অঙ্কগুলো দিয়ে (পুনরাবৃত্তি ছাড়া) কতগুলো 4 অঙ্কের জোড় সংখ্যা গঠন করা যায়?$j$ and x.source_note = 'engine:AM1.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$এককের ঘরে জোড় অঙ্ক: 3 উপায়।
বাকি তিন ঘর: 6×5×4 → মোট 360।

অন্যগুলো কেন নয়:
- **ক:** চার অঙ্ক।
- **খ:** শেষ অঙ্ক জোড় হতে হবে।
- **গ:** পুনরাবৃত্তি নিষেধ।

> শর্তযুক্ত ঘর আগে পূরণ করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 ছাড়া 1 থেকে 7 অঙ্কগুলো দিয়ে (পুনরাবৃত্তি ছাড়া) কতগুলো 4 অঙ্কের জোড় সংখ্যা গঠন করা যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"90"},{"key":"b","text":"840"},{"key":"c","text":"360"},{"key":"d","text":"1029"}]$j$::jsonb, 'engine:AM1.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 2) and not exists (select 1 from questions x where x.body = $j$0 ছাড়া 1 থেকে 7 অঙ্কগুলো দিয়ে (পুনরাবৃত্তি ছাড়া) কতগুলো 4 অঙ্কের জোড় সংখ্যা গঠন করা যায়?$j$ and x.source_note = 'engine:AM1.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$এককের ঘরে জোড় অঙ্ক: 3 উপায়।
বাকি তিন ঘর: 6×5×4 → মোট 360।

অন্যগুলো কেন নয়:
- **ক:** চার অঙ্ক।
- **খ:** শেষ অঙ্ক জোড় হতে হবে।
- **ঘ:** পুনরাবৃত্তি নিষেধ।

> শর্তযুক্ত ঘর আগে পূরণ করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 ছাড়া 1 থেকে 5 অঙ্কগুলো দিয়ে (পুনরাবৃত্তি ছাড়া) কতগুলো 4 অঙ্কের জোড় সংখ্যা গঠন করা যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"250"},{"key":"b","text":"24"},{"key":"c","text":"120"},{"key":"d","text":"48"}]$j$::jsonb, 'engine:AM1.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 2) and not exists (select 1 from questions x where x.body = $j$0 ছাড়া 1 থেকে 5 অঙ্কগুলো দিয়ে (পুনরাবৃত্তি ছাড়া) কতগুলো 4 অঙ্কের জোড় সংখ্যা গঠন করা যায়?$j$ and x.source_note = 'engine:AM1.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$এককের ঘরে জোড় অঙ্ক: 2 উপায়।
বাকি তিন ঘর: 4×3×2 → মোট 48।

অন্যগুলো কেন নয়:
- **ক:** পুনরাবৃত্তি নিষেধ।
- **খ:** চার অঙ্ক।
- **গ:** শেষ অঙ্ক জোড় হতে হবে।

> শর্তযুক্ত ঘর আগে পূরণ করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 ছাড়া 1 থেকে 5 অঙ্কগুলো দিয়ে (পুনরাবৃত্তি ছাড়া) কতগুলো 4 অঙ্কের জোড় সংখ্যা গঠন করা যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"24"},{"key":"b","text":"250"},{"key":"c","text":"48"},{"key":"d","text":"120"}]$j$::jsonb, 'engine:AM1.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 2) and not exists (select 1 from questions x where x.body = $j$0 ছাড়া 1 থেকে 5 অঙ্কগুলো দিয়ে (পুনরাবৃত্তি ছাড়া) কতগুলো 4 অঙ্কের জোড় সংখ্যা গঠন করা যায়?$j$ and x.source_note = 'engine:AM1.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$এককের ঘরে জোড় অঙ্ক: 2 উপায়।
বাকি তিন ঘর: 4×3×2 → মোট 48।

অন্যগুলো কেন নয়:
- **ক:** চার অঙ্ক।
- **খ:** পুনরাবৃত্তি নিষেধ।
- **ঘ:** শেষ অঙ্ক জোড় হতে হবে।

> শর্তযুক্ত ঘর আগে পূরণ করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 ছাড়া 1 থেকে 5 অঙ্কগুলো দিয়ে (পুনরাবৃত্তি ছাড়া) কতগুলো 4 অঙ্কের জোড় সংখ্যা গঠন করা যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"24"},{"key":"b","text":"120"},{"key":"c","text":"48"},{"key":"d","text":"250"}]$j$::jsonb, 'engine:AM1.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 2) and not exists (select 1 from questions x where x.body = $j$0 ছাড়া 1 থেকে 5 অঙ্কগুলো দিয়ে (পুনরাবৃত্তি ছাড়া) কতগুলো 4 অঙ্কের জোড় সংখ্যা গঠন করা যায়?$j$ and x.source_note = 'engine:AM1.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$এককের ঘরে জোড় অঙ্ক: 2 উপায়।
বাকি তিন ঘর: 4×3×2 → মোট 48।

অন্যগুলো কেন নয়:
- **ক:** চার অঙ্ক।
- **খ:** শেষ অঙ্ক জোড় হতে হবে।
- **ঘ:** পুনরাবৃত্তি নিষেধ।

> শর্তযুক্ত ঘর আগে পূরণ করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 ছাড়া 1 থেকে 5 অঙ্কগুলো দিয়ে (পুনরাবৃত্তি ছাড়া) কতগুলো 4 অঙ্কের জোড় সংখ্যা গঠন করা যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"250"},{"key":"b","text":"24"},{"key":"c","text":"48"},{"key":"d","text":"120"}]$j$::jsonb, 'engine:AM1.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 2) and not exists (select 1 from questions x where x.body = $j$0 ছাড়া 1 থেকে 5 অঙ্কগুলো দিয়ে (পুনরাবৃত্তি ছাড়া) কতগুলো 4 অঙ্কের জোড় সংখ্যা গঠন করা যায়?$j$ and x.source_note = 'engine:AM1.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$এককের ঘরে জোড় অঙ্ক: 2 উপায়।
বাকি তিন ঘর: 4×3×2 → মোট 48।

অন্যগুলো কেন নয়:
- **ক:** পুনরাবৃত্তি নিষেধ।
- **খ:** চার অঙ্ক।
- **ঘ:** শেষ অঙ্ক জোড় হতে হবে।

> শর্তযুক্ত ঘর আগে পূরণ করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0 ছাড়া 1 থেকে 5 অঙ্কগুলো দিয়ে (পুনরাবৃত্তি ছাড়া) কতগুলো 4 অঙ্কের জোড় সংখ্যা গঠন করা যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"120"},{"key":"b","text":"48"},{"key":"c","text":"250"},{"key":"d","text":"24"}]$j$::jsonb, 'engine:AM1.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 5, 2) and not exists (select 1 from questions x where x.body = $j$0 ছাড়া 1 থেকে 5 অঙ্কগুলো দিয়ে (পুনরাবৃত্তি ছাড়া) কতগুলো 4 অঙ্কের জোড় সংখ্যা গঠন করা যায়?$j$ and x.source_note = 'engine:AM1.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$এককের ঘরে জোড় অঙ্ক: 2 উপায়।
বাকি তিন ঘর: 4×3×2 → মোট 48।

অন্যগুলো কেন নয়:
- **ক:** শেষ অঙ্ক জোড় হতে হবে।
- **গ:** পুনরাবৃত্তি নিষেধ।
- **ঘ:** চার অঙ্ক।

> শর্তযুক্ত ঘর আগে পূরণ করো।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.6.1.t001', pg_temp.tid('hmath1', 6, 1), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM1.6.1.t001","topic":1,"level":3,"vars":{"r":{"set":[5,10,14,21]},"th":{"set":[30,45,60,72]}},"variants":[{"stems":["{r} cm ব্যাসার্ধের একটি বৃত্তে কেন্দ্রে {th}° কোণ উৎপন্নকারী চাপের দৈর্ঘ্য কত cm?"],"answer":"r*th*pi/180","format":"r2","positive":true,"distractors":[{"expr":"r*th","why":"কোণ রেডিয়ানে নিতে হবে।"},{"expr":"r*th/180","why":"π দিয়ে গুণ বাদ পড়েছে।"},{"expr":"2*r*th*pi/180","why":"s = rθ।"}],"solution":["θ = {th} × π/180 ≈ {=th*pi/180|r2} rad।","s = rθ ≈ {=r*th*pi/180|r2} cm।"],"unit":"cm"}],"concept":["s = rθ সূত্রে θ অবশ্যই রেডিয়ানে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$14 cm ব্যাসার্ধের একটি বৃত্তে কেন্দ্রে 30° কোণ উৎপন্নকারী চাপের দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.33 cm"},{"key":"b","text":"420 cm"},{"key":"c","text":"14.66 cm"},{"key":"d","text":"7.33 cm"}]$j$::jsonb, 'engine:AM1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 1) and not exists (select 1 from questions x where x.body = $j$14 cm ব্যাসার্ধের একটি বৃত্তে কেন্দ্রে 30° কোণ উৎপন্নকারী চাপের দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:AM1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$θ = 30 × π/180 ≈ 0.52 rad।
s = rθ ≈ 7.33 cm।

অন্যগুলো কেন নয়:
- **ক:** π দিয়ে গুণ বাদ পড়েছে।
- **খ:** কোণ রেডিয়ানে নিতে হবে।
- **গ:** s = rθ।

> s = rθ সূত্রে θ অবশ্যই রেডিয়ানে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$21 cm ব্যাসার্ধের একটি বৃত্তে কেন্দ্রে 30° কোণ উৎপন্নকারী চাপের দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"21.99 cm"},{"key":"b","text":"3.5 cm"},{"key":"c","text":"11 cm"},{"key":"d","text":"630 cm"}]$j$::jsonb, 'engine:AM1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 1) and not exists (select 1 from questions x where x.body = $j$21 cm ব্যাসার্ধের একটি বৃত্তে কেন্দ্রে 30° কোণ উৎপন্নকারী চাপের দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:AM1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$θ = 30 × π/180 ≈ 0.52 rad।
s = rθ ≈ 11 cm।

অন্যগুলো কেন নয়:
- **ক:** s = rθ।
- **খ:** π দিয়ে গুণ বাদ পড়েছে।
- **ঘ:** কোণ রেডিয়ানে নিতে হবে।

> s = rθ সূত্রে θ অবশ্যই রেডিয়ানে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 cm ব্যাসার্ধের একটি বৃত্তে কেন্দ্রে 30° কোণ উৎপন্নকারী চাপের দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5.24 cm"},{"key":"b","text":"2.62 cm"},{"key":"c","text":"150 cm"},{"key":"d","text":"0.83 cm"}]$j$::jsonb, 'engine:AM1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 1) and not exists (select 1 from questions x where x.body = $j$5 cm ব্যাসার্ধের একটি বৃত্তে কেন্দ্রে 30° কোণ উৎপন্নকারী চাপের দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:AM1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$θ = 30 × π/180 ≈ 0.52 rad।
s = rθ ≈ 2.62 cm।

অন্যগুলো কেন নয়:
- **ক:** s = rθ।
- **গ:** কোণ রেডিয়ানে নিতে হবে।
- **ঘ:** π দিয়ে গুণ বাদ পড়েছে।

> s = rθ সূত্রে θ অবশ্যই রেডিয়ানে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$14 cm ব্যাসার্ধের একটি বৃত্তে কেন্দ্রে 72° কোণ উৎপন্নকারী চাপের দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5.6 cm"},{"key":"b","text":"17.59 cm"},{"key":"c","text":"1008 cm"},{"key":"d","text":"35.19 cm"}]$j$::jsonb, 'engine:AM1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 1) and not exists (select 1 from questions x where x.body = $j$14 cm ব্যাসার্ধের একটি বৃত্তে কেন্দ্রে 72° কোণ উৎপন্নকারী চাপের দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:AM1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$θ = 72 × π/180 ≈ 1.26 rad।
s = rθ ≈ 17.59 cm।

অন্যগুলো কেন নয়:
- **ক:** π দিয়ে গুণ বাদ পড়েছে।
- **গ:** কোণ রেডিয়ানে নিতে হবে।
- **ঘ:** s = rθ।

> s = rθ সূত্রে θ অবশ্যই রেডিয়ানে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$21 cm ব্যাসার্ধের একটি বৃত্তে কেন্দ্রে 60° কোণ উৎপন্নকারী চাপের দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1260 cm"},{"key":"b","text":"7 cm"},{"key":"c","text":"21.99 cm"},{"key":"d","text":"43.98 cm"}]$j$::jsonb, 'engine:AM1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 1) and not exists (select 1 from questions x where x.body = $j$21 cm ব্যাসার্ধের একটি বৃত্তে কেন্দ্রে 60° কোণ উৎপন্নকারী চাপের দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:AM1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$θ = 60 × π/180 ≈ 1.05 rad।
s = rθ ≈ 21.99 cm।

অন্যগুলো কেন নয়:
- **ক:** কোণ রেডিয়ানে নিতে হবে।
- **খ:** π দিয়ে গুণ বাদ পড়েছে।
- **ঘ:** s = rθ।

> s = rθ সূত্রে θ অবশ্যই রেডিয়ানে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 cm ব্যাসার্ধের একটি বৃত্তে কেন্দ্রে 30° কোণ উৎপন্নকারী চাপের দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.67 cm"},{"key":"b","text":"300 cm"},{"key":"c","text":"10.47 cm"},{"key":"d","text":"5.24 cm"}]$j$::jsonb, 'engine:AM1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 1) and not exists (select 1 from questions x where x.body = $j$10 cm ব্যাসার্ধের একটি বৃত্তে কেন্দ্রে 30° কোণ উৎপন্নকারী চাপের দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:AM1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$θ = 30 × π/180 ≈ 0.52 rad।
s = rθ ≈ 5.24 cm।

অন্যগুলো কেন নয়:
- **ক:** π দিয়ে গুণ বাদ পড়েছে।
- **খ:** কোণ রেডিয়ানে নিতে হবে।
- **গ:** s = rθ।

> s = rθ সূত্রে θ অবশ্যই রেডিয়ানে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$14 cm ব্যাসার্ধের একটি বৃত্তে কেন্দ্রে 30° কোণ উৎপন্নকারী চাপের দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7.33 cm"},{"key":"b","text":"14.66 cm"},{"key":"c","text":"2.33 cm"},{"key":"d","text":"420 cm"}]$j$::jsonb, 'engine:AM1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 1) and not exists (select 1 from questions x where x.body = $j$14 cm ব্যাসার্ধের একটি বৃত্তে কেন্দ্রে 30° কোণ উৎপন্নকারী চাপের দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:AM1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$θ = 30 × π/180 ≈ 0.52 rad।
s = rθ ≈ 7.33 cm।

অন্যগুলো কেন নয়:
- **খ:** s = rθ।
- **গ:** π দিয়ে গুণ বাদ পড়েছে।
- **ঘ:** কোণ রেডিয়ানে নিতে হবে।

> s = rθ সূত্রে θ অবশ্যই রেডিয়ানে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 cm ব্যাসার্ধের একটি বৃত্তে কেন্দ্রে 60° কোণ উৎপন্নকারী চাপের দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"300 cm"},{"key":"b","text":"1.67 cm"},{"key":"c","text":"10.47 cm"},{"key":"d","text":"5.24 cm"}]$j$::jsonb, 'engine:AM1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 1) and not exists (select 1 from questions x where x.body = $j$5 cm ব্যাসার্ধের একটি বৃত্তে কেন্দ্রে 60° কোণ উৎপন্নকারী চাপের দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:AM1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$θ = 60 × π/180 ≈ 1.05 rad।
s = rθ ≈ 5.24 cm।

অন্যগুলো কেন নয়:
- **ক:** কোণ রেডিয়ানে নিতে হবে।
- **খ:** π দিয়ে গুণ বাদ পড়েছে।
- **গ:** s = rθ।

> s = rθ সূত্রে θ অবশ্যই রেডিয়ানে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$21 cm ব্যাসার্ধের একটি বৃত্তে কেন্দ্রে 60° কোণ উৎপন্নকারী চাপের দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7 cm"},{"key":"b","text":"1260 cm"},{"key":"c","text":"43.98 cm"},{"key":"d","text":"21.99 cm"}]$j$::jsonb, 'engine:AM1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 1) and not exists (select 1 from questions x where x.body = $j$21 cm ব্যাসার্ধের একটি বৃত্তে কেন্দ্রে 60° কোণ উৎপন্নকারী চাপের দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:AM1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$θ = 60 × π/180 ≈ 1.05 rad।
s = rθ ≈ 21.99 cm।

অন্যগুলো কেন নয়:
- **ক:** π দিয়ে গুণ বাদ পড়েছে।
- **খ:** কোণ রেডিয়ানে নিতে হবে।
- **গ:** s = rθ।

> s = rθ সূত্রে θ অবশ্যই রেডিয়ানে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$14 cm ব্যাসার্ধের একটি বৃত্তে কেন্দ্রে 45° কোণ উৎপন্নকারী চাপের দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"630 cm"},{"key":"b","text":"11 cm"},{"key":"c","text":"21.99 cm"},{"key":"d","text":"3.5 cm"}]$j$::jsonb, 'engine:AM1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 1) and not exists (select 1 from questions x where x.body = $j$14 cm ব্যাসার্ধের একটি বৃত্তে কেন্দ্রে 45° কোণ উৎপন্নকারী চাপের দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:AM1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$θ = 45 × π/180 ≈ 0.79 rad।
s = rθ ≈ 11 cm।

অন্যগুলো কেন নয়:
- **ক:** কোণ রেডিয়ানে নিতে হবে।
- **গ:** s = rθ।
- **ঘ:** π দিয়ে গুণ বাদ পড়েছে।

> s = rθ সূত্রে θ অবশ্যই রেডিয়ানে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.6.4.t001', pg_temp.tid('hmath1', 6, 4), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM1.6.4.t001","topic":4,"level":3,"vars":{"a":{"set":[3,5,8]},"b":{"set":[4,12,15]}},"variants":[{"stems":["tanθ = {a}/{b} এবং θ সূক্ষ্মকোণ হলে sinθ·cosθ এর মান কত?"],"answer":"a*b/(a*a + b*b)","format":"exact","positive":true,"distractors":[{"expr":"a/b","why":"এটা tanθ।"},{"expr":"a*b/(a + b)^2","why":"অতিভুজ² = a² + b²।"},{"expr":"(a*a - b*b)/(a*a + b*b)","why":"sinθ cosθ = ab/(a² + b²)।"}],"solution":["অতিভুজ = √({a}² + {b}²) = √{=a*a + b*b|int}।","sinθ cosθ = {a}·{b}/{=a*a + b*b|int}।"]}],"concept":["tanθ দেওয়া থাকলে সমকোণী ত্রিভুজ আঁকো।"],"constraints":["a*a + b*b <= 400"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$tanθ = 5/4 এবং θ সূক্ষ্মকোণ হলে sinθ·cosθ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{20}{41}$"},{"key":"b","text":"$\\frac{5}{4}$"},{"key":"c","text":"$\\frac{20}{81}$"},{"key":"d","text":"$\\frac{9}{41}$"}]$j$::jsonb, 'engine:AM1.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 4) and not exists (select 1 from questions x where x.body = $j$tanθ = 5/4 এবং θ সূক্ষ্মকোণ হলে sinθ·cosθ এর মান কত?$j$ and x.source_note = 'engine:AM1.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অতিভুজ = √(5² + 4²) = √41।
sinθ cosθ = 5·4/41।

অন্যগুলো কেন নয়:
- **খ:** এটা tanθ।
- **গ:** অতিভুজ² = a² + b²।
- **ঘ:** sinθ cosθ = ab/(a² + b²)।

> tanθ দেওয়া থাকলে সমকোণী ত্রিভুজ আঁকো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$tanθ = 5/15 এবং θ সূক্ষ্মকোণ হলে sinθ·cosθ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{3}{16}$"},{"key":"b","text":"$\\frac{3}{5}$"},{"key":"c","text":"$\\frac{1}{3}$"},{"key":"d","text":"$\\frac{3}{10}$"}]$j$::jsonb, 'engine:AM1.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 4) and not exists (select 1 from questions x where x.body = $j$tanθ = 5/15 এবং θ সূক্ষ্মকোণ হলে sinθ·cosθ এর মান কত?$j$ and x.source_note = 'engine:AM1.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$অতিভুজ = √(5² + 15²) = √250।
sinθ cosθ = 5·15/250।

অন্যগুলো কেন নয়:
- **ক:** অতিভুজ² = a² + b²।
- **খ:** A common slip value — recheck each step.
- **গ:** এটা tanθ।

> tanθ দেওয়া থাকলে সমকোণী ত্রিভুজ আঁকো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$tanθ = 3/4 এবং θ সূক্ষ্মকোণ হলে sinθ·cosθ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{24}{25}$"},{"key":"b","text":"$\\frac{12}{49}$"},{"key":"c","text":"$\\frac{12}{25}$"},{"key":"d","text":"$\\frac{3}{4}$"}]$j$::jsonb, 'engine:AM1.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 4) and not exists (select 1 from questions x where x.body = $j$tanθ = 3/4 এবং θ সূক্ষ্মকোণ হলে sinθ·cosθ এর মান কত?$j$ and x.source_note = 'engine:AM1.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$অতিভুজ = √(3² + 4²) = √25।
sinθ cosθ = 3·4/25।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** অতিভুজ² = a² + b²।
- **ঘ:** এটা tanθ।

> tanθ দেওয়া থাকলে সমকোণী ত্রিভুজ আঁকো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$tanθ = 5/15 এবং θ সূক্ষ্মকোণ হলে sinθ·cosθ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{3}{10}$"},{"key":"b","text":"$\\frac{1}{3}$"},{"key":"c","text":"$\\frac{3}{16}$"},{"key":"d","text":"$\\frac{3}{5}$"}]$j$::jsonb, 'engine:AM1.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 4) and not exists (select 1 from questions x where x.body = $j$tanθ = 5/15 এবং θ সূক্ষ্মকোণ হলে sinθ·cosθ এর মান কত?$j$ and x.source_note = 'engine:AM1.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অতিভুজ = √(5² + 15²) = √250।
sinθ cosθ = 5·15/250।

অন্যগুলো কেন নয়:
- **খ:** এটা tanθ।
- **গ:** অতিভুজ² = a² + b²।
- **ঘ:** A common slip value — recheck each step.

> tanθ দেওয়া থাকলে সমকোণী ত্রিভুজ আঁকো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$tanθ = 5/15 এবং θ সূক্ষ্মকোণ হলে sinθ·cosθ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{3}{16}$"},{"key":"b","text":"$\\frac{1}{3}$"},{"key":"c","text":"$\\frac{3}{10}$"},{"key":"d","text":"$\\frac{3}{5}$"}]$j$::jsonb, 'engine:AM1.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 4) and not exists (select 1 from questions x where x.body = $j$tanθ = 5/15 এবং θ সূক্ষ্মকোণ হলে sinθ·cosθ এর মান কত?$j$ and x.source_note = 'engine:AM1.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$অতিভুজ = √(5² + 15²) = √250।
sinθ cosθ = 5·15/250।

অন্যগুলো কেন নয়:
- **ক:** অতিভুজ² = a² + b²।
- **খ:** এটা tanθ।
- **ঘ:** A common slip value — recheck each step.

> tanθ দেওয়া থাকলে সমকোণী ত্রিভুজ আঁকো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$tanθ = 8/4 এবং θ সূক্ষ্মকোণ হলে sinθ·cosθ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2"},{"key":"b","text":"$\\frac{3}{5}$"},{"key":"c","text":"$\\frac{2}{5}$"},{"key":"d","text":"$\\frac{2}{9}$"}]$j$::jsonb, 'engine:AM1.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 4) and not exists (select 1 from questions x where x.body = $j$tanθ = 8/4 এবং θ সূক্ষ্মকোণ হলে sinθ·cosθ এর মান কত?$j$ and x.source_note = 'engine:AM1.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$অতিভুজ = √(8² + 4²) = √80।
sinθ cosθ = 8·4/80।

অন্যগুলো কেন নয়:
- **ক:** এটা tanθ।
- **খ:** sinθ cosθ = ab/(a² + b²)।
- **ঘ:** অতিভুজ² = a² + b²।

> tanθ দেওয়া থাকলে সমকোণী ত্রিভুজ আঁকো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$tanθ = 3/15 এবং θ সূক্ষ্মকোণ হলে sinθ·cosθ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{5}{13}$"},{"key":"b","text":"$\\frac{5}{36}$"},{"key":"c","text":"$\\frac{5}{26}$"},{"key":"d","text":"$\\frac{1}{5}$"}]$j$::jsonb, 'engine:AM1.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 4) and not exists (select 1 from questions x where x.body = $j$tanθ = 3/15 এবং θ সূক্ষ্মকোণ হলে sinθ·cosθ এর মান কত?$j$ and x.source_note = 'engine:AM1.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$অতিভুজ = √(3² + 15²) = √234।
sinθ cosθ = 3·15/234।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** অতিভুজ² = a² + b²।
- **ঘ:** এটা tanθ।

> tanθ দেওয়া থাকলে সমকোণী ত্রিভুজ আঁকো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$tanθ = 3/12 এবং θ সূক্ষ্মকোণ হলে sinθ·cosθ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{1}{4}$"},{"key":"b","text":"$\\frac{4}{17}$"},{"key":"c","text":"$\\frac{4}{25}$"},{"key":"d","text":"$\\frac{8}{17}$"}]$j$::jsonb, 'engine:AM1.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 4) and not exists (select 1 from questions x where x.body = $j$tanθ = 3/12 এবং θ সূক্ষ্মকোণ হলে sinθ·cosθ এর মান কত?$j$ and x.source_note = 'engine:AM1.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$অতিভুজ = √(3² + 12²) = √153।
sinθ cosθ = 3·12/153।

অন্যগুলো কেন নয়:
- **ক:** এটা tanθ।
- **গ:** অতিভুজ² = a² + b²।
- **ঘ:** A common slip value — recheck each step.

> tanθ দেওয়া থাকলে সমকোণী ত্রিভুজ আঁকো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$tanθ = 5/12 এবং θ সূক্ষ্মকোণ হলে sinθ·cosθ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{120}{169}$"},{"key":"b","text":"$\\frac{60}{169}$"},{"key":"c","text":"$\\frac{60}{289}$"},{"key":"d","text":"$\\frac{5}{12}$"}]$j$::jsonb, 'engine:AM1.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 4) and not exists (select 1 from questions x where x.body = $j$tanθ = 5/12 এবং θ সূক্ষ্মকোণ হলে sinθ·cosθ এর মান কত?$j$ and x.source_note = 'engine:AM1.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$অতিভুজ = √(5² + 12²) = √169।
sinθ cosθ = 5·12/169।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** অতিভুজ² = a² + b²।
- **ঘ:** এটা tanθ।

> tanθ দেওয়া থাকলে সমকোণী ত্রিভুজ আঁকো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$tanθ = 3/4 এবং θ সূক্ষ্মকোণ হলে sinθ·cosθ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{12}{25}$"},{"key":"b","text":"$\\frac{24}{25}$"},{"key":"c","text":"$\\frac{12}{49}$"},{"key":"d","text":"$\\frac{3}{4}$"}]$j$::jsonb, 'engine:AM1.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 4) and not exists (select 1 from questions x where x.body = $j$tanθ = 3/4 এবং θ সূক্ষ্মকোণ হলে sinθ·cosθ এর মান কত?$j$ and x.source_note = 'engine:AM1.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অতিভুজ = √(3² + 4²) = √25।
sinθ cosθ = 3·4/25।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** অতিভুজ² = a² + b²।
- **ঘ:** এটা tanθ।

> tanθ দেওয়া থাকলে সমকোণী ত্রিভুজ আঁকো।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.6.2.t001', pg_temp.tid('hmath1', 6, 2), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM1.6.2.t001","topic":2,"level":3,"vars":{"k":{"set":[2,3,4,5]}},"variants":[{"stems":["secθ + tanθ = {k} হলে sinθ এর মান কত?"],"answer":"(k*k - 1)/(k*k + 1)","format":"exact","positive":true,"distractors":[{"expr":"(k*k + 1)/(k*k - 1)","why":"উল্টে গেছে; sinθ ≤ 1।"},{"expr":"2*k/(k*k + 1)","why":"এটা cosθ।"},{"expr":"(k*k - 1)/(2*k)","why":"এটা tanθ।"}],"solution":["secθ − tanθ = 1/{k} (কারণ sec² − tan² = 1)।","যোগ-বিয়োগ করে secθ ও tanθ → sinθ = tanθ/secθ = ({=k*k - 1|int})/({=k*k + 1|int})।"]}],"concept":["sec²θ − tan²θ = 1 → (secθ + tanθ)(secθ − tanθ) = 1।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$secθ + tanθ = 4 হলে sinθ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{17}{15}$"},{"key":"b","text":"$\\frac{15}{8}$"},{"key":"c","text":"$\\frac{15}{17}$"},{"key":"d","text":"$\\frac{8}{17}$"}]$j$::jsonb, 'engine:AM1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 2) and not exists (select 1 from questions x where x.body = $j$secθ + tanθ = 4 হলে sinθ এর মান কত?$j$ and x.source_note = 'engine:AM1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$secθ − tanθ = 1/4 (কারণ sec² − tan² = 1)।
যোগ-বিয়োগ করে secθ ও tanθ → sinθ = tanθ/secθ = (15)/(17)।

অন্যগুলো কেন নয়:
- **ক:** উল্টে গেছে; sinθ ≤ 1।
- **খ:** এটা tanθ।
- **ঘ:** এটা cosθ।

> sec²θ − tan²θ = 1 → (secθ + tanθ)(secθ − tanθ) = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$secθ + tanθ = 3 হলে sinθ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{4}{3}$"},{"key":"b","text":"$\\frac{4}{5}$"},{"key":"c","text":"$\\frac{3}{5}$"},{"key":"d","text":"$\\frac{5}{4}$"}]$j$::jsonb, 'engine:AM1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 2) and not exists (select 1 from questions x where x.body = $j$secθ + tanθ = 3 হলে sinθ এর মান কত?$j$ and x.source_note = 'engine:AM1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$secθ − tanθ = 1/3 (কারণ sec² − tan² = 1)।
যোগ-বিয়োগ করে secθ ও tanθ → sinθ = tanθ/secθ = (8)/(10)।

অন্যগুলো কেন নয়:
- **ক:** এটা tanθ।
- **গ:** এটা cosθ।
- **ঘ:** উল্টে গেছে; sinθ ≤ 1।

> sec²θ − tan²θ = 1 → (secθ + tanθ)(secθ − tanθ) = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$secθ + tanθ = 5 হলে sinθ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{13}{12}$"},{"key":"b","text":"$\\frac{12}{5}$"},{"key":"c","text":"$\\frac{5}{13}$"},{"key":"d","text":"$\\frac{12}{13}$"}]$j$::jsonb, 'engine:AM1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 2) and not exists (select 1 from questions x where x.body = $j$secθ + tanθ = 5 হলে sinθ এর মান কত?$j$ and x.source_note = 'engine:AM1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$secθ − tanθ = 1/5 (কারণ sec² − tan² = 1)।
যোগ-বিয়োগ করে secθ ও tanθ → sinθ = tanθ/secθ = (24)/(26)।

অন্যগুলো কেন নয়:
- **ক:** উল্টে গেছে; sinθ ≤ 1।
- **খ:** এটা tanθ।
- **গ:** এটা cosθ।

> sec²θ − tan²θ = 1 → (secθ + tanθ)(secθ − tanθ) = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$secθ + tanθ = 2 হলে sinθ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{3}{4}$"},{"key":"b","text":"$\\frac{4}{5}$"},{"key":"c","text":"$\\frac{3}{5}$"},{"key":"d","text":"$\\frac{5}{3}$"}]$j$::jsonb, 'engine:AM1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 2) and not exists (select 1 from questions x where x.body = $j$secθ + tanθ = 2 হলে sinθ এর মান কত?$j$ and x.source_note = 'engine:AM1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$secθ − tanθ = 1/2 (কারণ sec² − tan² = 1)।
যোগ-বিয়োগ করে secθ ও tanθ → sinθ = tanθ/secθ = (3)/(5)।

অন্যগুলো কেন নয়:
- **ক:** এটা tanθ।
- **খ:** এটা cosθ।
- **ঘ:** উল্টে গেছে; sinθ ≤ 1।

> sec²θ − tan²θ = 1 → (secθ + tanθ)(secθ − tanθ) = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$secθ + tanθ = 3 হলে sinθ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{3}{5}$"},{"key":"b","text":"$\\frac{4}{5}$"},{"key":"c","text":"$\\frac{4}{3}$"},{"key":"d","text":"$\\frac{5}{4}$"}]$j$::jsonb, 'engine:AM1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 2) and not exists (select 1 from questions x where x.body = $j$secθ + tanθ = 3 হলে sinθ এর মান কত?$j$ and x.source_note = 'engine:AM1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$secθ − tanθ = 1/3 (কারণ sec² − tan² = 1)।
যোগ-বিয়োগ করে secθ ও tanθ → sinθ = tanθ/secθ = (8)/(10)।

অন্যগুলো কেন নয়:
- **ক:** এটা cosθ।
- **গ:** এটা tanθ।
- **ঘ:** উল্টে গেছে; sinθ ≤ 1।

> sec²θ − tan²θ = 1 → (secθ + tanθ)(secθ − tanθ) = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$secθ + tanθ = 3 হলে sinθ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{5}{4}$"},{"key":"b","text":"$\\frac{3}{5}$"},{"key":"c","text":"$\\frac{4}{3}$"},{"key":"d","text":"$\\frac{4}{5}$"}]$j$::jsonb, 'engine:AM1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 2) and not exists (select 1 from questions x where x.body = $j$secθ + tanθ = 3 হলে sinθ এর মান কত?$j$ and x.source_note = 'engine:AM1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$secθ − tanθ = 1/3 (কারণ sec² − tan² = 1)।
যোগ-বিয়োগ করে secθ ও tanθ → sinθ = tanθ/secθ = (8)/(10)।

অন্যগুলো কেন নয়:
- **ক:** উল্টে গেছে; sinθ ≤ 1।
- **খ:** এটা cosθ।
- **গ:** এটা tanθ।

> sec²θ − tan²θ = 1 → (secθ + tanθ)(secθ − tanθ) = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$secθ + tanθ = 4 হলে sinθ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{8}{17}$"},{"key":"b","text":"$\\frac{15}{17}$"},{"key":"c","text":"$\\frac{15}{8}$"},{"key":"d","text":"$\\frac{17}{15}$"}]$j$::jsonb, 'engine:AM1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 2) and not exists (select 1 from questions x where x.body = $j$secθ + tanθ = 4 হলে sinθ এর মান কত?$j$ and x.source_note = 'engine:AM1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$secθ − tanθ = 1/4 (কারণ sec² − tan² = 1)।
যোগ-বিয়োগ করে secθ ও tanθ → sinθ = tanθ/secθ = (15)/(17)।

অন্যগুলো কেন নয়:
- **ক:** এটা cosθ।
- **গ:** এটা tanθ।
- **ঘ:** উল্টে গেছে; sinθ ≤ 1।

> sec²θ − tan²θ = 1 → (secθ + tanθ)(secθ − tanθ) = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$secθ + tanθ = 4 হলে sinθ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{15}{17}$"},{"key":"b","text":"$\\frac{8}{17}$"},{"key":"c","text":"$\\frac{15}{8}$"},{"key":"d","text":"$\\frac{17}{15}$"}]$j$::jsonb, 'engine:AM1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 2) and not exists (select 1 from questions x where x.body = $j$secθ + tanθ = 4 হলে sinθ এর মান কত?$j$ and x.source_note = 'engine:AM1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$secθ − tanθ = 1/4 (কারণ sec² − tan² = 1)।
যোগ-বিয়োগ করে secθ ও tanθ → sinθ = tanθ/secθ = (15)/(17)।

অন্যগুলো কেন নয়:
- **খ:** এটা cosθ।
- **গ:** এটা tanθ।
- **ঘ:** উল্টে গেছে; sinθ ≤ 1।

> sec²θ − tan²θ = 1 → (secθ + tanθ)(secθ − tanθ) = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$secθ + tanθ = 3 হলে sinθ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{4}{5}$"},{"key":"b","text":"$\\frac{5}{4}$"},{"key":"c","text":"$\\frac{4}{3}$"},{"key":"d","text":"$\\frac{3}{5}$"}]$j$::jsonb, 'engine:AM1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 2) and not exists (select 1 from questions x where x.body = $j$secθ + tanθ = 3 হলে sinθ এর মান কত?$j$ and x.source_note = 'engine:AM1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$secθ − tanθ = 1/3 (কারণ sec² − tan² = 1)।
যোগ-বিয়োগ করে secθ ও tanθ → sinθ = tanθ/secθ = (8)/(10)।

অন্যগুলো কেন নয়:
- **খ:** উল্টে গেছে; sinθ ≤ 1।
- **গ:** এটা tanθ।
- **ঘ:** এটা cosθ।

> sec²θ − tan²θ = 1 → (secθ + tanθ)(secθ − tanθ) = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$secθ + tanθ = 4 হলে sinθ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{15}{17}$"},{"key":"b","text":"$\\frac{17}{15}$"},{"key":"c","text":"$\\frac{8}{17}$"},{"key":"d","text":"$\\frac{15}{8}$"}]$j$::jsonb, 'engine:AM1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 2) and not exists (select 1 from questions x where x.body = $j$secθ + tanθ = 4 হলে sinθ এর মান কত?$j$ and x.source_note = 'engine:AM1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$secθ − tanθ = 1/4 (কারণ sec² − tan² = 1)।
যোগ-বিয়োগ করে secθ ও tanθ → sinθ = tanθ/secθ = (15)/(17)।

অন্যগুলো কেন নয়:
- **খ:** উল্টে গেছে; sinθ ≤ 1।
- **গ:** এটা cosθ।
- **ঘ:** এটা tanθ।

> sec²θ − tan²θ = 1 → (secθ + tanθ)(secθ − tanθ) = 1।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.6.3.t001', pg_temp.tid('hmath1', 6, 3), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM1.6.3.t001","topic":3,"level":3,"vars":{"a":{"set":[120,135,150,210,225,240,300,315,330]}},"variants":[{"stems":["sin {a}° + cos {a}° এর মান কত (দুই দশমিক পর্যন্ত)?"],"answer":"sin(a) + cos(a)","format":"r2","positive":false,"distractors":[{"expr":"abs(sin(a)) + abs(cos(a))","why":"চতুর্ভাগ অনুযায়ী চিহ্ন বিবেচনা করো।"},{"expr":"sin(a) - cos(a)","why":"যোগফল চাওয়া হয়েছে।"},{"expr":"-(sin(a) + cos(a))","why":"চিহ্ন উল্টে গেছে।"}],"solution":["sin{a}° ≈ {=sin(a)|r2}, cos{a}° ≈ {=cos(a)|r2}।","যোগফল ≈ {=sin(a) + cos(a)|r2}।"]}],"concept":["সব-সিন-ট্যান-কস (ASTC) নিয়মে চিহ্ন ঠিক করো।"],"constraints":["abs(sin(a) + cos(a)) > 0.05","abs(sin(a) - cos(a)) > 0.05"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$sin 330° + cos 330° এর মান কত (দুই দশমিক পর্যন্ত)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−0.37"},{"key":"b","text":"1.37"},{"key":"c","text":"0.37"},{"key":"d","text":"−1.37"}]$j$::jsonb, 'engine:AM1.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 3) and not exists (select 1 from questions x where x.body = $j$sin 330° + cos 330° এর মান কত (দুই দশমিক পর্যন্ত)?$j$ and x.source_note = 'engine:AM1.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sin330° ≈ −0.5, cos330° ≈ 0.87।
যোগফল ≈ 0.37।

অন্যগুলো কেন নয়:
- **ক:** চিহ্ন উল্টে গেছে।
- **খ:** চতুর্ভাগ অনুযায়ী চিহ্ন বিবেচনা করো।
- **ঘ:** যোগফল চাওয়া হয়েছে।

> সব-সিন-ট্যান-কস (ASTC) নিয়মে চিহ্ন ঠিক করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$sin 120° + cos 120° এর মান কত (দুই দশমিক পর্যন্ত)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.37"},{"key":"b","text":"−0.37"},{"key":"c","text":"1.37"},{"key":"d","text":"0.73"}]$j$::jsonb, 'engine:AM1.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 3) and not exists (select 1 from questions x where x.body = $j$sin 120° + cos 120° এর মান কত (দুই দশমিক পর্যন্ত)?$j$ and x.source_note = 'engine:AM1.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$sin120° ≈ 0.87, cos120° ≈ −0.5।
যোগফল ≈ 0.37।

অন্যগুলো কেন নয়:
- **খ:** চিহ্ন উল্টে গেছে।
- **গ:** চতুর্ভাগ অনুযায়ী চিহ্ন বিবেচনা করো।
- **ঘ:** A common slip value — recheck each step.

> সব-সিন-ট্যান-কস (ASTC) নিয়মে চিহ্ন ঠিক করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$sin 330° + cos 330° এর মান কত (দুই দশমিক পর্যন্ত)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.37"},{"key":"b","text":"−1.37"},{"key":"c","text":"1.37"},{"key":"d","text":"−0.37"}]$j$::jsonb, 'engine:AM1.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 3) and not exists (select 1 from questions x where x.body = $j$sin 330° + cos 330° এর মান কত (দুই দশমিক পর্যন্ত)?$j$ and x.source_note = 'engine:AM1.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$sin330° ≈ −0.5, cos330° ≈ 0.87।
যোগফল ≈ 0.37।

অন্যগুলো কেন নয়:
- **খ:** যোগফল চাওয়া হয়েছে।
- **গ:** চতুর্ভাগ অনুযায়ী চিহ্ন বিবেচনা করো।
- **ঘ:** চিহ্ন উল্টে গেছে।

> সব-সিন-ট্যান-কস (ASTC) নিয়মে চিহ্ন ঠিক করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$sin 300° + cos 300° এর মান কত (দুই দশমিক পর্যন্ত)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−1.37"},{"key":"b","text":"0.37"},{"key":"c","text":"−0.37"},{"key":"d","text":"1.37"}]$j$::jsonb, 'engine:AM1.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 3) and not exists (select 1 from questions x where x.body = $j$sin 300° + cos 300° এর মান কত (দুই দশমিক পর্যন্ত)?$j$ and x.source_note = 'engine:AM1.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sin300° ≈ −0.87, cos300° ≈ 0.5।
যোগফল ≈ −0.37।

অন্যগুলো কেন নয়:
- **ক:** যোগফল চাওয়া হয়েছে।
- **খ:** চিহ্ন উল্টে গেছে।
- **ঘ:** চতুর্ভাগ অনুযায়ী চিহ্ন বিবেচনা করো।

> সব-সিন-ট্যান-কস (ASTC) নিয়মে চিহ্ন ঠিক করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$sin 240° + cos 240° এর মান কত (দুই দশমিক পর্যন্ত)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−0.37"},{"key":"b","text":"−2.73"},{"key":"c","text":"1.37"},{"key":"d","text":"−1.37"}]$j$::jsonb, 'engine:AM1.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 3) and not exists (select 1 from questions x where x.body = $j$sin 240° + cos 240° এর মান কত (দুই দশমিক পর্যন্ত)?$j$ and x.source_note = 'engine:AM1.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$sin240° ≈ −0.87, cos240° ≈ −0.5।
যোগফল ≈ −1.37।

অন্যগুলো কেন নয়:
- **ক:** যোগফল চাওয়া হয়েছে।
- **খ:** A common slip value — recheck each step.
- **গ:** চতুর্ভাগ অনুযায়ী চিহ্ন বিবেচনা করো।

> সব-সিন-ট্যান-কস (ASTC) নিয়মে চিহ্ন ঠিক করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$sin 210° + cos 210° এর মান কত (দুই দশমিক পর্যন্ত)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−2.73"},{"key":"b","text":"−1.37"},{"key":"c","text":"0.37"},{"key":"d","text":"1.37"}]$j$::jsonb, 'engine:AM1.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 3) and not exists (select 1 from questions x where x.body = $j$sin 210° + cos 210° এর মান কত (দুই দশমিক পর্যন্ত)?$j$ and x.source_note = 'engine:AM1.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$sin210° ≈ −0.5, cos210° ≈ −0.87।
যোগফল ≈ −1.37।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** যোগফল চাওয়া হয়েছে।
- **ঘ:** চতুর্ভাগ অনুযায়ী চিহ্ন বিবেচনা করো।

> সব-সিন-ট্যান-কস (ASTC) নিয়মে চিহ্ন ঠিক করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$sin 120° + cos 120° এর মান কত (দুই দশমিক পর্যন্ত)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.37"},{"key":"b","text":"0.37"},{"key":"c","text":"0.73"},{"key":"d","text":"−0.37"}]$j$::jsonb, 'engine:AM1.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 3) and not exists (select 1 from questions x where x.body = $j$sin 120° + cos 120° এর মান কত (দুই দশমিক পর্যন্ত)?$j$ and x.source_note = 'engine:AM1.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$sin120° ≈ 0.87, cos120° ≈ −0.5।
যোগফল ≈ 0.37।

অন্যগুলো কেন নয়:
- **ক:** চতুর্ভাগ অনুযায়ী চিহ্ন বিবেচনা করো।
- **গ:** A common slip value — recheck each step.
- **ঘ:** চিহ্ন উল্টে গেছে।

> সব-সিন-ট্যান-কস (ASTC) নিয়মে চিহ্ন ঠিক করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$sin 240° + cos 240° এর মান কত (দুই দশমিক পর্যন্ত)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−2.73"},{"key":"b","text":"−0.37"},{"key":"c","text":"1.37"},{"key":"d","text":"−1.37"}]$j$::jsonb, 'engine:AM1.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 3) and not exists (select 1 from questions x where x.body = $j$sin 240° + cos 240° এর মান কত (দুই দশমিক পর্যন্ত)?$j$ and x.source_note = 'engine:AM1.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$sin240° ≈ −0.87, cos240° ≈ −0.5।
যোগফল ≈ −1.37।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** যোগফল চাওয়া হয়েছে।
- **গ:** চতুর্ভাগ অনুযায়ী চিহ্ন বিবেচনা করো।

> সব-সিন-ট্যান-কস (ASTC) নিয়মে চিহ্ন ঠিক করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$sin 150° + cos 150° এর মান কত (দুই দশমিক পর্যন্ত)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.37"},{"key":"b","text":"−0.73"},{"key":"c","text":"−0.37"},{"key":"d","text":"1.37"}]$j$::jsonb, 'engine:AM1.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 3) and not exists (select 1 from questions x where x.body = $j$sin 150° + cos 150° এর মান কত (দুই দশমিক পর্যন্ত)?$j$ and x.source_note = 'engine:AM1.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sin150° ≈ 0.5, cos150° ≈ −0.87।
যোগফল ≈ −0.37।

অন্যগুলো কেন নয়:
- **ক:** চিহ্ন উল্টে গেছে।
- **খ:** A common slip value — recheck each step.
- **ঘ:** চতুর্ভাগ অনুযায়ী চিহ্ন বিবেচনা করো।

> সব-সিন-ট্যান-কস (ASTC) নিয়মে চিহ্ন ঠিক করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$sin 210° + cos 210° এর মান কত (দুই দশমিক পর্যন্ত)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.37"},{"key":"b","text":"1.37"},{"key":"c","text":"−1.37"},{"key":"d","text":"−2.73"}]$j$::jsonb, 'engine:AM1.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 6, 3) and not exists (select 1 from questions x where x.body = $j$sin 210° + cos 210° এর মান কত (দুই দশমিক পর্যন্ত)?$j$ and x.source_note = 'engine:AM1.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sin210° ≈ −0.5, cos210° ≈ −0.87।
যোগফল ≈ −1.37।

অন্যগুলো কেন নয়:
- **ক:** যোগফল চাওয়া হয়েছে।
- **খ:** চতুর্ভাগ অনুযায়ী চিহ্ন বিবেচনা করো।
- **ঘ:** A common slip value — recheck each step.

> সব-সিন-ট্যান-কস (ASTC) নিয়মে চিহ্ন ঠিক করো।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.7.2.t001', pg_temp.tid('hmath1', 7, 2), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM1.7.2.t001","topic":2,"level":3,"vars":{"p":{"set":[3,5,8]},"q":{"set":[4,12,15]},"r":{"set":[5,7]},"s":{"set":[12,24]}},"variants":[{"stems":["A ও B সূক্ষ্মকোণ; sinA = {p}/{=sqrt(p*p + q*q)|int} এবং cosB = {r}/{=sqrt(r*r + s*s)|int}। sin(A + B) এর মান কত?"],"answer":"(p*r + q*s)/(sqrt(p*p + q*q)*sqrt(r*r + s*s))","format":"exact","positive":true,"distractors":[{"expr":"(p*r - q*s)/(sqrt(p*p + q*q)*sqrt(r*r + s*s))","why":"sin(A + B) = sinA cosB + cosA sinB — দুটোই যোগ।"},{"expr":"(q*r - p*s)/(sqrt(p*p + q*q)*sqrt(r*r + s*s))","why":"এটা cos(A + B)।"},{"expr":"(p*s + q*r)/(sqrt(p*p + q*q)*sqrt(r*r + s*s))","why":"cosB আর sinB এর মান উল্টে গেছে।"}],"solution":["cosA = {q}/{=sqrt(p*p + q*q)|int}, sinB = {s}/{=sqrt(r*r + s*s)|int}।","sin(A + B) = ({p}·{r} + {q}·{s})/({=sqrt(p*p + q*q)*sqrt(r*r + s*s)|int}) = {=p*r + q*s|int}/{=sqrt(p*p + q*q)*sqrt(r*r + s*s)|int}।"]}],"concept":["পিথাগোরীয় ত্রয়ী (3,4,5), (5,12,13), (7,24,25), (8,15,17) মনে রাখো।"],"constraints":["isInt(sqrt(p*p + q*q))","isInt(sqrt(r*r + s*s))"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A ও B সূক্ষ্মকোণ; sinA = 5/13 এবং cosB = 5/13। sin(A + B) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2"},{"key":"b","text":"0"},{"key":"c","text":"$\\frac{120}{169}$"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:AM1.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 2) and not exists (select 1 from questions x where x.body = $j$A ও B সূক্ষ্মকোণ; sinA = 5/13 এবং cosB = 5/13। sin(A + B) এর মান কত?$j$ and x.source_note = 'engine:AM1.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$cosA = 12/13, sinB = 12/13।
sin(A + B) = (5·5 + 12·12)/(169) = 169/169।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** এটা cos(A + B)।
- **গ:** cosB আর sinB এর মান উল্টে গেছে।

> পিথাগোরীয় ত্রয়ী (3,4,5), (5,12,13), (7,24,25), (8,15,17) মনে রাখো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A ও B সূক্ষ্মকোণ; sinA = 5/13 এবং cosB = 7/25। sin(A + B) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{646}{325}$"},{"key":"b","text":"$\\frac{648}{325}$"},{"key":"c","text":"$\\frac{323}{325}$"},{"key":"d","text":"$\\frac{204}{325}$"}]$j$::jsonb, 'engine:AM1.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 2) and not exists (select 1 from questions x where x.body = $j$A ও B সূক্ষ্মকোণ; sinA = 5/13 এবং cosB = 7/25। sin(A + B) এর মান কত?$j$ and x.source_note = 'engine:AM1.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$cosA = 12/13, sinB = 24/25।
sin(A + B) = (5·7 + 12·24)/(325) = 323/325।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **ঘ:** cosB আর sinB এর মান উল্টে গেছে।

> পিথাগোরীয় ত্রয়ী (3,4,5), (5,12,13), (7,24,25), (8,15,17) মনে রাখো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A ও B সূক্ষ্মকোণ; sinA = 8/17 এবং cosB = 5/13। sin(A + B) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{220}{221}$"},{"key":"b","text":"$\\frac{171}{221}$"},{"key":"c","text":"$\\frac{440}{221}$"},{"key":"d","text":"$\\frac{110}{221}$"}]$j$::jsonb, 'engine:AM1.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 2) and not exists (select 1 from questions x where x.body = $j$A ও B সূক্ষ্মকোণ; sinA = 8/17 এবং cosB = 5/13। sin(A + B) এর মান কত?$j$ and x.source_note = 'engine:AM1.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$cosA = 15/17, sinB = 12/13।
sin(A + B) = (8·5 + 15·12)/(221) = 220/221।

অন্যগুলো কেন নয়:
- **খ:** cosB আর sinB এর মান উল্টে গেছে।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> পিথাগোরীয় ত্রয়ী (3,4,5), (5,12,13), (7,24,25), (8,15,17) মনে রাখো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A ও B সূক্ষ্মকোণ; sinA = 3/5 এবং cosB = 5/13। sin(A + B) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{63}{130}$"},{"key":"b","text":"$\\frac{126}{65}$"},{"key":"c","text":"$\\frac{63}{65}$"},{"key":"d","text":"$\\frac{56}{65}$"}]$j$::jsonb, 'engine:AM1.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 2) and not exists (select 1 from questions x where x.body = $j$A ও B সূক্ষ্মকোণ; sinA = 3/5 এবং cosB = 5/13। sin(A + B) এর মান কত?$j$ and x.source_note = 'engine:AM1.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$cosA = 4/5, sinB = 12/13।
sin(A + B) = (3·5 + 4·12)/(65) = 63/65।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **ঘ:** cosB আর sinB এর মান উল্টে গেছে।

> পিথাগোরীয় ত্রয়ী (3,4,5), (5,12,13), (7,24,25), (8,15,17) মনে রাখো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A ও B সূক্ষ্মকোণ; sinA = 5/13 এবং cosB = 5/13। sin(A + B) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2"},{"key":"b","text":"$\\frac{120}{169}$"},{"key":"c","text":"1"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:AM1.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 2) and not exists (select 1 from questions x where x.body = $j$A ও B সূক্ষ্মকোণ; sinA = 5/13 এবং cosB = 5/13। sin(A + B) এর মান কত?$j$ and x.source_note = 'engine:AM1.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$cosA = 12/13, sinB = 12/13।
sin(A + B) = (5·5 + 12·12)/(169) = 169/169।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** cosB আর sinB এর মান উল্টে গেছে।
- **ঘ:** এটা cos(A + B)।

> পিথাগোরীয় ত্রয়ী (3,4,5), (5,12,13), (7,24,25), (8,15,17) মনে রাখো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A ও B সূক্ষ্মকোণ; sinA = 3/5 এবং cosB = 7/25। sin(A + B) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{4}{5}$"},{"key":"b","text":"$\\frac{117}{250}$"},{"key":"c","text":"$\\frac{234}{125}$"},{"key":"d","text":"$\\frac{117}{125}$"}]$j$::jsonb, 'engine:AM1.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 2) and not exists (select 1 from questions x where x.body = $j$A ও B সূক্ষ্মকোণ; sinA = 3/5 এবং cosB = 7/25। sin(A + B) এর মান কত?$j$ and x.source_note = 'engine:AM1.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$cosA = 4/5, sinB = 24/25।
sin(A + B) = (3·7 + 4·24)/(125) = 117/125।

অন্যগুলো কেন নয়:
- **ক:** cosB আর sinB এর মান উল্টে গেছে।
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> পিথাগোরীয় ত্রয়ী (3,4,5), (5,12,13), (7,24,25), (8,15,17) মনে রাখো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A ও B সূক্ষ্মকোণ; sinA = 5/13 এবং cosB = 7/25। sin(A + B) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{648}{325}$"},{"key":"b","text":"$\\frac{204}{325}$"},{"key":"c","text":"$\\frac{323}{325}$"},{"key":"d","text":"$\\frac{646}{325}$"}]$j$::jsonb, 'engine:AM1.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 2) and not exists (select 1 from questions x where x.body = $j$A ও B সূক্ষ্মকোণ; sinA = 5/13 এবং cosB = 7/25। sin(A + B) এর মান কত?$j$ and x.source_note = 'engine:AM1.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$cosA = 12/13, sinB = 24/25।
sin(A + B) = (5·7 + 12·24)/(325) = 323/325।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** cosB আর sinB এর মান উল্টে গেছে।
- **ঘ:** A common slip value — recheck each step.

> পিথাগোরীয় ত্রয়ী (3,4,5), (5,12,13), (7,24,25), (8,15,17) মনে রাখো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A ও B সূক্ষ্মকোণ; sinA = 8/17 এবং cosB = 5/13। sin(A + B) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{171}{221}$"},{"key":"b","text":"$\\frac{440}{221}$"},{"key":"c","text":"$\\frac{220}{221}$"},{"key":"d","text":"$\\frac{110}{221}$"}]$j$::jsonb, 'engine:AM1.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 2) and not exists (select 1 from questions x where x.body = $j$A ও B সূক্ষ্মকোণ; sinA = 8/17 এবং cosB = 5/13। sin(A + B) এর মান কত?$j$ and x.source_note = 'engine:AM1.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$cosA = 15/17, sinB = 12/13।
sin(A + B) = (8·5 + 15·12)/(221) = 220/221।

অন্যগুলো কেন নয়:
- **ক:** cosB আর sinB এর মান উল্টে গেছে।
- **খ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> পিথাগোরীয় ত্রয়ী (3,4,5), (5,12,13), (7,24,25), (8,15,17) মনে রাখো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A ও B সূক্ষ্মকোণ; sinA = 3/5 এবং cosB = 7/25। sin(A + B) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{117}{125}$"},{"key":"b","text":"$\\frac{117}{250}$"},{"key":"c","text":"$\\frac{234}{125}$"},{"key":"d","text":"$\\frac{4}{5}$"}]$j$::jsonb, 'engine:AM1.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 2) and not exists (select 1 from questions x where x.body = $j$A ও B সূক্ষ্মকোণ; sinA = 3/5 এবং cosB = 7/25। sin(A + B) এর মান কত?$j$ and x.source_note = 'engine:AM1.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$cosA = 4/5, sinB = 24/25।
sin(A + B) = (3·7 + 4·24)/(125) = 117/125।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** cosB আর sinB এর মান উল্টে গেছে।

> পিথাগোরীয় ত্রয়ী (3,4,5), (5,12,13), (7,24,25), (8,15,17) মনে রাখো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A ও B সূক্ষ্মকোণ; sinA = 3/5 এবং cosB = 5/13। sin(A + B) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{126}{65}$"},{"key":"b","text":"$\\frac{63}{65}$"},{"key":"c","text":"$\\frac{63}{130}$"},{"key":"d","text":"$\\frac{56}{65}$"}]$j$::jsonb, 'engine:AM1.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 2) and not exists (select 1 from questions x where x.body = $j$A ও B সূক্ষ্মকোণ; sinA = 3/5 এবং cosB = 5/13। sin(A + B) এর মান কত?$j$ and x.source_note = 'engine:AM1.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$cosA = 4/5, sinB = 12/13।
sin(A + B) = (3·5 + 4·12)/(65) = 63/65।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** cosB আর sinB এর মান উল্টে গেছে।

> পিথাগোরীয় ত্রয়ী (3,4,5), (5,12,13), (7,24,25), (8,15,17) মনে রাখো।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.7.5.t001', pg_temp.tid('hmath1', 7, 5), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM1.7.5.t001","topic":5,"level":3,"vars":{"b":{"set":[5,6,8]},"c":{"set":[7,9,10]},"A":{"set":[60,120]}},"variants":[{"stems":["ABC ত্রিভুজে b = {b} cm, c = {c} cm এবং ∠A = {A}°। a এর দৈর্ঘ্য কত cm?"],"answer":"sqrt(b*b + c*c - 2*b*c*cos(A))","format":"r2","positive":true,"distractors":[{"expr":"sqrt(b*b + c*c + 2*b*c*cos(A))","why":"কোসাইন সূত্রে −2bc cosA।"},{"expr":"sqrt(b*b + c*c)","why":"A = 90° নয়।"},{"expr":"b + c - 2*cos(A)","why":"a² = b² + c² − 2bc cosA।"}],"solution":["a² = {b}² + {c}² − 2·{b}·{c}·cos{A}° = {=b*b + c*c - 2*b*c*cos(A)|r1}।","a ≈ {=sqrt(b*b + c*c - 2*b*c*cos(A))|r2} cm।"],"unit":"cm"}],"concept":["দুই বাহু ও অন্তর্ভুক্ত কোণ জানা থাকলে কোসাইন সূত্র।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ABC ত্রিভুজে b = 6 cm, c = 9 cm এবং ∠A = 120°। a এর দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"16 cm"},{"key":"b","text":"13.08 cm"},{"key":"c","text":"7.94 cm"},{"key":"d","text":"10.82 cm"}]$j$::jsonb, 'engine:AM1.7.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 5) and not exists (select 1 from questions x where x.body = $j$ABC ত্রিভুজে b = 6 cm, c = 9 cm এবং ∠A = 120°। a এর দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:AM1.7.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a² = 6² + 9² − 2·6·9·cos120° = 171।
a ≈ 13.08 cm।

অন্যগুলো কেন নয়:
- **ক:** a² = b² + c² − 2bc cosA।
- **গ:** কোসাইন সূত্রে −2bc cosA।
- **ঘ:** A = 90° নয়।

> দুই বাহু ও অন্তর্ভুক্ত কোণ জানা থাকলে কোসাইন সূত্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ABC ত্রিভুজে b = 6 cm, c = 9 cm এবং ∠A = 60°। a এর দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7.94 cm"},{"key":"b","text":"14 cm"},{"key":"c","text":"10.82 cm"},{"key":"d","text":"13.08 cm"}]$j$::jsonb, 'engine:AM1.7.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 5) and not exists (select 1 from questions x where x.body = $j$ABC ত্রিভুজে b = 6 cm, c = 9 cm এবং ∠A = 60°। a এর দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:AM1.7.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a² = 6² + 9² − 2·6·9·cos60° = 63।
a ≈ 7.94 cm।

অন্যগুলো কেন নয়:
- **খ:** a² = b² + c² − 2bc cosA।
- **গ:** A = 90° নয়।
- **ঘ:** কোসাইন সূত্রে −2bc cosA।

> দুই বাহু ও অন্তর্ভুক্ত কোণ জানা থাকলে কোসাইন সূত্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ABC ত্রিভুজে b = 6 cm, c = 7 cm এবং ∠A = 120°। a এর দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"9.22 cm"},{"key":"b","text":"11.27 cm"},{"key":"c","text":"14 cm"},{"key":"d","text":"6.56 cm"}]$j$::jsonb, 'engine:AM1.7.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 5) and not exists (select 1 from questions x where x.body = $j$ABC ত্রিভুজে b = 6 cm, c = 7 cm এবং ∠A = 120°। a এর দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:AM1.7.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a² = 6² + 7² − 2·6·7·cos120° = 127।
a ≈ 11.27 cm।

অন্যগুলো কেন নয়:
- **ক:** A = 90° নয়।
- **গ:** a² = b² + c² − 2bc cosA।
- **ঘ:** কোসাইন সূত্রে −2bc cosA।

> দুই বাহু ও অন্তর্ভুক্ত কোণ জানা থাকলে কোসাইন সূত্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ABC ত্রিভুজে b = 8 cm, c = 7 cm এবং ∠A = 60°। a এর দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"13 cm"},{"key":"b","text":"10.63 cm"},{"key":"c","text":"14 cm"},{"key":"d","text":"7.55 cm"}]$j$::jsonb, 'engine:AM1.7.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 5) and not exists (select 1 from questions x where x.body = $j$ABC ত্রিভুজে b = 8 cm, c = 7 cm এবং ∠A = 60°। a এর দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:AM1.7.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a² = 8² + 7² − 2·8·7·cos60° = 57।
a ≈ 7.55 cm।

অন্যগুলো কেন নয়:
- **ক:** কোসাইন সূত্রে −2bc cosA।
- **খ:** A = 90° নয়।
- **গ:** a² = b² + c² − 2bc cosA।

> দুই বাহু ও অন্তর্ভুক্ত কোণ জানা থাকলে কোসাইন সূত্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ABC ত্রিভুজে b = 8 cm, c = 10 cm এবং ∠A = 120°। a এর দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"12.81 cm"},{"key":"b","text":"9.17 cm"},{"key":"c","text":"19 cm"},{"key":"d","text":"15.62 cm"}]$j$::jsonb, 'engine:AM1.7.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 5) and not exists (select 1 from questions x where x.body = $j$ABC ত্রিভুজে b = 8 cm, c = 10 cm এবং ∠A = 120°। a এর দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:AM1.7.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a² = 8² + 10² − 2·8·10·cos120° = 244।
a ≈ 15.62 cm।

অন্যগুলো কেন নয়:
- **ক:** A = 90° নয়।
- **খ:** কোসাইন সূত্রে −2bc cosA।
- **গ:** a² = b² + c² − 2bc cosA।

> দুই বাহু ও অন্তর্ভুক্ত কোণ জানা থাকলে কোসাইন সূত্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ABC ত্রিভুজে b = 8 cm, c = 9 cm এবং ∠A = 60°। a এর দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8.54 cm"},{"key":"b","text":"14.73 cm"},{"key":"c","text":"12.04 cm"},{"key":"d","text":"16 cm"}]$j$::jsonb, 'engine:AM1.7.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 5) and not exists (select 1 from questions x where x.body = $j$ABC ত্রিভুজে b = 8 cm, c = 9 cm এবং ∠A = 60°। a এর দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:AM1.7.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a² = 8² + 9² − 2·8·9·cos60° = 73।
a ≈ 8.54 cm।

অন্যগুলো কেন নয়:
- **খ:** কোসাইন সূত্রে −2bc cosA।
- **গ:** A = 90° নয়।
- **ঘ:** a² = b² + c² − 2bc cosA।

> দুই বাহু ও অন্তর্ভুক্ত কোণ জানা থাকলে কোসাইন সূত্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ABC ত্রিভুজে b = 5 cm, c = 7 cm এবং ∠A = 60°। a এর দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10.44 cm"},{"key":"b","text":"11 cm"},{"key":"c","text":"8.6 cm"},{"key":"d","text":"6.24 cm"}]$j$::jsonb, 'engine:AM1.7.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 5) and not exists (select 1 from questions x where x.body = $j$ABC ত্রিভুজে b = 5 cm, c = 7 cm এবং ∠A = 60°। a এর দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:AM1.7.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a² = 5² + 7² − 2·5·7·cos60° = 39।
a ≈ 6.24 cm।

অন্যগুলো কেন নয়:
- **ক:** কোসাইন সূত্রে −2bc cosA।
- **খ:** a² = b² + c² − 2bc cosA।
- **গ:** A = 90° নয়।

> দুই বাহু ও অন্তর্ভুক্ত কোণ জানা থাকলে কোসাইন সূত্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ABC ত্রিভুজে b = 6 cm, c = 9 cm এবং ∠A = 120°। a এর দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"16 cm"},{"key":"b","text":"7.94 cm"},{"key":"c","text":"13.08 cm"},{"key":"d","text":"10.82 cm"}]$j$::jsonb, 'engine:AM1.7.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 5) and not exists (select 1 from questions x where x.body = $j$ABC ত্রিভুজে b = 6 cm, c = 9 cm এবং ∠A = 120°। a এর দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:AM1.7.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$a² = 6² + 9² − 2·6·9·cos120° = 171।
a ≈ 13.08 cm।

অন্যগুলো কেন নয়:
- **ক:** a² = b² + c² − 2bc cosA।
- **খ:** কোসাইন সূত্রে −2bc cosA।
- **ঘ:** A = 90° নয়।

> দুই বাহু ও অন্তর্ভুক্ত কোণ জানা থাকলে কোসাইন সূত্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ABC ত্রিভুজে b = 8 cm, c = 7 cm এবং ∠A = 120°। a এর দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10.63 cm"},{"key":"b","text":"13 cm"},{"key":"c","text":"7.55 cm"},{"key":"d","text":"16 cm"}]$j$::jsonb, 'engine:AM1.7.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 5) and not exists (select 1 from questions x where x.body = $j$ABC ত্রিভুজে b = 8 cm, c = 7 cm এবং ∠A = 120°। a এর দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:AM1.7.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a² = 8² + 7² − 2·8·7·cos120° = 169।
a ≈ 13 cm।

অন্যগুলো কেন নয়:
- **ক:** A = 90° নয়।
- **গ:** কোসাইন সূত্রে −2bc cosA।
- **ঘ:** a² = b² + c² − 2bc cosA।

> দুই বাহু ও অন্তর্ভুক্ত কোণ জানা থাকলে কোসাইন সূত্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ABC ত্রিভুজে b = 5 cm, c = 10 cm এবং ∠A = 60°। a এর দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"13.23 cm"},{"key":"b","text":"11.18 cm"},{"key":"c","text":"8.66 cm"},{"key":"d","text":"14 cm"}]$j$::jsonb, 'engine:AM1.7.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 5) and not exists (select 1 from questions x where x.body = $j$ABC ত্রিভুজে b = 5 cm, c = 10 cm এবং ∠A = 60°। a এর দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:AM1.7.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$a² = 5² + 10² − 2·5·10·cos60° = 75।
a ≈ 8.66 cm।

অন্যগুলো কেন নয়:
- **ক:** কোসাইন সূত্রে −2bc cosA।
- **খ:** A = 90° নয়।
- **ঘ:** a² = b² + c² − 2bc cosA।

> দুই বাহু ও অন্তর্ভুক্ত কোণ জানা থাকলে কোসাইন সূত্র।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.7.5.t002', pg_temp.tid('hmath1', 7, 5), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM1.7.5.t002","topic":5,"level":3,"vars":{"a":{"set":[6,8,10]},"A":{"set":[30,45]},"B":{"set":[60,75]}},"variants":[{"stems":["ABC ত্রিভুজে a = {a} cm, ∠A = {A}° ও ∠B = {B}°। b এর দৈর্ঘ্য কত cm?"],"answer":"a*sin(B)/sin(A)","format":"r2","positive":true,"distractors":[{"expr":"a*sin(A)/sin(B)","why":"a/sinA = b/sinB → b = a sinB/sinA।"},{"expr":"a*B/A","why":"কোণের অনুপাতে বাহু নয়, sine-এর অনুপাতে।"},{"expr":"a*sin(180 - A - B)/sin(A)","why":"এটা c।"}],"solution":["সাইন সূত্র: b = a sinB/sinA = {a}·sin{B}°/sin{A}°।","≈ {=a*sin(B)/sin(A)|r2} cm।"],"unit":"cm"}],"concept":["a/sinA = b/sinB = c/sinC = 2R।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ABC ত্রিভুজে a = 8 cm, ∠A = 30° ও ∠B = 75°। b এর দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.14 cm"},{"key":"b","text":"15.45 cm"},{"key":"c","text":"20 cm"},{"key":"d","text":"30.91 cm"}]$j$::jsonb, 'engine:AM1.7.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 5) and not exists (select 1 from questions x where x.body = $j$ABC ত্রিভুজে a = 8 cm, ∠A = 30° ও ∠B = 75°। b এর দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:AM1.7.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সাইন সূত্র: b = a sinB/sinA = 8·sin75°/sin30°।
≈ 15.45 cm।

অন্যগুলো কেন নয়:
- **ক:** a/sinA = b/sinB → b = a sinB/sinA।
- **গ:** কোণের অনুপাতে বাহু নয়, sine-এর অনুপাতে।
- **ঘ:** A common slip value — recheck each step.

> a/sinA = b/sinB = c/sinC = 2R।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ABC ত্রিভুজে a = 8 cm, ∠A = 45° ও ∠B = 75°। b এর দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5.86 cm"},{"key":"b","text":"9.8 cm"},{"key":"c","text":"13.33 cm"},{"key":"d","text":"10.93 cm"}]$j$::jsonb, 'engine:AM1.7.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 5) and not exists (select 1 from questions x where x.body = $j$ABC ত্রিভুজে a = 8 cm, ∠A = 45° ও ∠B = 75°। b এর দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:AM1.7.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সাইন সূত্র: b = a sinB/sinA = 8·sin75°/sin45°।
≈ 10.93 cm।

অন্যগুলো কেন নয়:
- **ক:** a/sinA = b/sinB → b = a sinB/sinA।
- **খ:** এটা c।
- **গ:** কোণের অনুপাতে বাহু নয়, sine-এর অনুপাতে।

> a/sinA = b/sinB = c/sinC = 2R।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ABC ত্রিভুজে a = 6 cm, ∠A = 30° ও ∠B = 60°। b এর দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.46 cm"},{"key":"b","text":"12 cm"},{"key":"c","text":"10.39 cm"},{"key":"d","text":"20.78 cm"}]$j$::jsonb, 'engine:AM1.7.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 5) and not exists (select 1 from questions x where x.body = $j$ABC ত্রিভুজে a = 6 cm, ∠A = 30° ও ∠B = 60°। b এর দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:AM1.7.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সাইন সূত্র: b = a sinB/sinA = 6·sin60°/sin30°।
≈ 10.39 cm।

অন্যগুলো কেন নয়:
- **ক:** a/sinA = b/sinB → b = a sinB/sinA।
- **খ:** কোণের অনুপাতে বাহু নয়, sine-এর অনুপাতে।
- **ঘ:** A common slip value — recheck each step.

> a/sinA = b/sinB = c/sinC = 2R।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ABC ত্রিভুজে a = 6 cm, ∠A = 45° ও ∠B = 75°। b এর দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.39 cm"},{"key":"b","text":"8.2 cm"},{"key":"c","text":"7.35 cm"},{"key":"d","text":"10 cm"}]$j$::jsonb, 'engine:AM1.7.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 5) and not exists (select 1 from questions x where x.body = $j$ABC ত্রিভুজে a = 6 cm, ∠A = 45° ও ∠B = 75°। b এর দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:AM1.7.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সাইন সূত্র: b = a sinB/sinA = 6·sin75°/sin45°।
≈ 8.2 cm।

অন্যগুলো কেন নয়:
- **ক:** a/sinA = b/sinB → b = a sinB/sinA।
- **গ:** এটা c।
- **ঘ:** কোণের অনুপাতে বাহু নয়, sine-এর অনুপাতে।

> a/sinA = b/sinB = c/sinC = 2R।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ABC ত্রিভুজে a = 8 cm, ∠A = 30° ও ∠B = 60°। b এর দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"16 cm"},{"key":"b","text":"13.86 cm"},{"key":"c","text":"27.71 cm"},{"key":"d","text":"4.62 cm"}]$j$::jsonb, 'engine:AM1.7.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 5) and not exists (select 1 from questions x where x.body = $j$ABC ত্রিভুজে a = 8 cm, ∠A = 30° ও ∠B = 60°। b এর দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:AM1.7.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সাইন সূত্র: b = a sinB/sinA = 8·sin60°/sin30°।
≈ 13.86 cm।

অন্যগুলো কেন নয়:
- **ক:** কোণের অনুপাতে বাহু নয়, sine-এর অনুপাতে।
- **গ:** A common slip value — recheck each step.
- **ঘ:** a/sinA = b/sinB → b = a sinB/sinA।

> a/sinA = b/sinB = c/sinC = 2R।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ABC ত্রিভুজে a = 8 cm, ∠A = 30° ও ∠B = 75°। b এর দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.14 cm"},{"key":"b","text":"20 cm"},{"key":"c","text":"30.91 cm"},{"key":"d","text":"15.45 cm"}]$j$::jsonb, 'engine:AM1.7.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 5) and not exists (select 1 from questions x where x.body = $j$ABC ত্রিভুজে a = 8 cm, ∠A = 30° ও ∠B = 75°। b এর দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:AM1.7.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সাইন সূত্র: b = a sinB/sinA = 8·sin75°/sin30°।
≈ 15.45 cm।

অন্যগুলো কেন নয়:
- **ক:** a/sinA = b/sinB → b = a sinB/sinA।
- **খ:** কোণের অনুপাতে বাহু নয়, sine-এর অনুপাতে।
- **গ:** A common slip value — recheck each step.

> a/sinA = b/sinB = c/sinC = 2R।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ABC ত্রিভুজে a = 10 cm, ∠A = 45° ও ∠B = 75°। b এর দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"16.67 cm"},{"key":"b","text":"13.66 cm"},{"key":"c","text":"7.32 cm"},{"key":"d","text":"12.25 cm"}]$j$::jsonb, 'engine:AM1.7.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 5) and not exists (select 1 from questions x where x.body = $j$ABC ত্রিভুজে a = 10 cm, ∠A = 45° ও ∠B = 75°। b এর দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:AM1.7.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সাইন সূত্র: b = a sinB/sinA = 10·sin75°/sin45°।
≈ 13.66 cm।

অন্যগুলো কেন নয়:
- **ক:** কোণের অনুপাতে বাহু নয়, sine-এর অনুপাতে।
- **গ:** a/sinA = b/sinB → b = a sinB/sinA।
- **ঘ:** এটা c।

> a/sinA = b/sinB = c/sinC = 2R।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ABC ত্রিভুজে a = 10 cm, ∠A = 30° ও ∠B = 75°। b এর দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5.18 cm"},{"key":"b","text":"25 cm"},{"key":"c","text":"38.64 cm"},{"key":"d","text":"19.32 cm"}]$j$::jsonb, 'engine:AM1.7.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 5) and not exists (select 1 from questions x where x.body = $j$ABC ত্রিভুজে a = 10 cm, ∠A = 30° ও ∠B = 75°। b এর দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:AM1.7.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সাইন সূত্র: b = a sinB/sinA = 10·sin75°/sin30°।
≈ 19.32 cm।

অন্যগুলো কেন নয়:
- **ক:** a/sinA = b/sinB → b = a sinB/sinA।
- **খ:** কোণের অনুপাতে বাহু নয়, sine-এর অনুপাতে।
- **গ:** A common slip value — recheck each step.

> a/sinA = b/sinB = c/sinC = 2R।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ABC ত্রিভুজে a = 10 cm, ∠A = 45° ও ∠B = 75°। b এর দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"13.66 cm"},{"key":"b","text":"7.32 cm"},{"key":"c","text":"12.25 cm"},{"key":"d","text":"16.67 cm"}]$j$::jsonb, 'engine:AM1.7.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 5) and not exists (select 1 from questions x where x.body = $j$ABC ত্রিভুজে a = 10 cm, ∠A = 45° ও ∠B = 75°। b এর দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:AM1.7.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সাইন সূত্র: b = a sinB/sinA = 10·sin75°/sin45°।
≈ 13.66 cm।

অন্যগুলো কেন নয়:
- **খ:** a/sinA = b/sinB → b = a sinB/sinA।
- **গ:** এটা c।
- **ঘ:** কোণের অনুপাতে বাহু নয়, sine-এর অনুপাতে।

> a/sinA = b/sinB = c/sinC = 2R।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ABC ত্রিভুজে a = 8 cm, ∠A = 30° ও ∠B = 60°। b এর দৈর্ঘ্য কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"16 cm"},{"key":"b","text":"4.62 cm"},{"key":"c","text":"27.71 cm"},{"key":"d","text":"13.86 cm"}]$j$::jsonb, 'engine:AM1.7.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 5) and not exists (select 1 from questions x where x.body = $j$ABC ত্রিভুজে a = 8 cm, ∠A = 30° ও ∠B = 60°। b এর দৈর্ঘ্য কত cm?$j$ and x.source_note = 'engine:AM1.7.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সাইন সূত্র: b = a sinB/sinA = 8·sin60°/sin30°।
≈ 13.86 cm।

অন্যগুলো কেন নয়:
- **ক:** কোণের অনুপাতে বাহু নয়, sine-এর অনুপাতে।
- **খ:** a/sinA = b/sinB → b = a sinB/sinA।
- **গ:** A common slip value — recheck each step.

> a/sinA = b/sinB = c/sinC = 2R।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.7.3.t001', pg_temp.tid('hmath1', 7, 3), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM1.7.3.t001","topic":3,"level":3,"vars":{"t":{"set":[2,3,4]}},"variants":[{"stems":["tanθ = 1/{t} হলে tan2θ এর মান কত?"],"answer":"2*t/(t*t - 1)","format":"exact","positive":true,"distractors":[{"expr":"2/t","why":"tan2θ ≠ 2tanθ।"},{"expr":"2*t/(t*t + 1)","why":"এটা sin2θ।"},{"expr":"(t*t - 1)/(t*t + 1)","why":"এটা cos2θ।"}],"solution":["tan2θ = 2tanθ/(1 − tan²θ) = (2/{t})/(1 − 1/{=t*t|int})।","= {=2*t|int}/{=t*t - 1|int}।"]}],"concept":["tanθ থেকে sin2θ, cos2θ, tan2θ — তিনটিই সহজে বের হয়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$tanθ = 1/3 হলে tan2θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{3}{5}$"},{"key":"b","text":"$\\frac{3}{4}$"},{"key":"c","text":"$\\frac{2}{3}$"},{"key":"d","text":"$\\frac{4}{5}$"}]$j$::jsonb, 'engine:AM1.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$tanθ = 1/3 হলে tan2θ এর মান কত?$j$ and x.source_note = 'engine:AM1.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$tan2θ = 2tanθ/(1 − tan²θ) = (2/3)/(1 − 1/9)।
= 6/8।

অন্যগুলো কেন নয়:
- **ক:** এটা sin2θ।
- **গ:** tan2θ ≠ 2tanθ।
- **ঘ:** এটা cos2θ।

> tanθ থেকে sin2θ, cos2θ, tan2θ — তিনটিই সহজে বের হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$tanθ = 1/4 হলে tan2θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{8}{15}$"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"$\\frac{8}{17}$"},{"key":"d","text":"$\\frac{15}{17}$"}]$j$::jsonb, 'engine:AM1.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$tanθ = 1/4 হলে tan2θ এর মান কত?$j$ and x.source_note = 'engine:AM1.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$tan2θ = 2tanθ/(1 − tan²θ) = (2/4)/(1 − 1/16)।
= 8/15।

অন্যগুলো কেন নয়:
- **খ:** tan2θ ≠ 2tanθ।
- **গ:** এটা sin2θ।
- **ঘ:** এটা cos2θ।

> tanθ থেকে sin2θ, cos2θ, tan2θ — তিনটিই সহজে বের হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$tanθ = 1/4 হলে tan2θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{15}{17}$"},{"key":"b","text":"$\\frac{8}{15}$"},{"key":"c","text":"$\\frac{8}{17}$"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb, 'engine:AM1.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$tanθ = 1/4 হলে tan2θ এর মান কত?$j$ and x.source_note = 'engine:AM1.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$tan2θ = 2tanθ/(1 − tan²θ) = (2/4)/(1 − 1/16)।
= 8/15।

অন্যগুলো কেন নয়:
- **ক:** এটা cos2θ।
- **গ:** এটা sin2θ।
- **ঘ:** tan2θ ≠ 2tanθ।

> tanθ থেকে sin2θ, cos2θ, tan2θ — তিনটিই সহজে বের হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$tanθ = 1/3 হলে tan2θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{4}{5}$"},{"key":"b","text":"$\\frac{2}{3}$"},{"key":"c","text":"$\\frac{3}{4}$"},{"key":"d","text":"$\\frac{3}{5}$"}]$j$::jsonb, 'engine:AM1.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$tanθ = 1/3 হলে tan2θ এর মান কত?$j$ and x.source_note = 'engine:AM1.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$tan2θ = 2tanθ/(1 − tan²θ) = (2/3)/(1 − 1/9)।
= 6/8।

অন্যগুলো কেন নয়:
- **ক:** এটা cos2θ।
- **খ:** tan2θ ≠ 2tanθ।
- **ঘ:** এটা sin2θ।

> tanθ থেকে sin2θ, cos2θ, tan2θ — তিনটিই সহজে বের হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$tanθ = 1/3 হলে tan2θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{3}{4}$"},{"key":"b","text":"$\\frac{2}{3}$"},{"key":"c","text":"$\\frac{3}{5}$"},{"key":"d","text":"$\\frac{4}{5}$"}]$j$::jsonb, 'engine:AM1.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$tanθ = 1/3 হলে tan2θ এর মান কত?$j$ and x.source_note = 'engine:AM1.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$tan2θ = 2tanθ/(1 − tan²θ) = (2/3)/(1 − 1/9)।
= 6/8।

অন্যগুলো কেন নয়:
- **খ:** tan2θ ≠ 2tanθ।
- **গ:** এটা sin2θ।
- **ঘ:** এটা cos2θ।

> tanθ থেকে sin2θ, cos2θ, tan2θ — তিনটিই সহজে বের হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$tanθ = 1/4 হলে tan2θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{8}{17}$"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"$\\frac{8}{15}$"},{"key":"d","text":"$\\frac{15}{17}$"}]$j$::jsonb, 'engine:AM1.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$tanθ = 1/4 হলে tan2θ এর মান কত?$j$ and x.source_note = 'engine:AM1.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$tan2θ = 2tanθ/(1 − tan²θ) = (2/4)/(1 − 1/16)।
= 8/15।

অন্যগুলো কেন নয়:
- **ক:** এটা sin2θ।
- **খ:** tan2θ ≠ 2tanθ।
- **ঘ:** এটা cos2θ।

> tanθ থেকে sin2θ, cos2θ, tan2θ — তিনটিই সহজে বের হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$tanθ = 1/4 হলে tan2θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{1}{2}$"},{"key":"b","text":"$\\frac{15}{17}$"},{"key":"c","text":"$\\frac{8}{17}$"},{"key":"d","text":"$\\frac{8}{15}$"}]$j$::jsonb, 'engine:AM1.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$tanθ = 1/4 হলে tan2θ এর মান কত?$j$ and x.source_note = 'engine:AM1.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$tan2θ = 2tanθ/(1 − tan²θ) = (2/4)/(1 − 1/16)।
= 8/15।

অন্যগুলো কেন নয়:
- **ক:** tan2θ ≠ 2tanθ।
- **খ:** এটা cos2θ।
- **গ:** এটা sin2θ।

> tanθ থেকে sin2θ, cos2θ, tan2θ — তিনটিই সহজে বের হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$tanθ = 1/4 হলে tan2θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{8}{15}$"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"$\\frac{15}{17}$"},{"key":"d","text":"$\\frac{8}{17}$"}]$j$::jsonb, 'engine:AM1.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$tanθ = 1/4 হলে tan2θ এর মান কত?$j$ and x.source_note = 'engine:AM1.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$tan2θ = 2tanθ/(1 − tan²θ) = (2/4)/(1 − 1/16)।
= 8/15।

অন্যগুলো কেন নয়:
- **খ:** tan2θ ≠ 2tanθ।
- **গ:** এটা cos2θ।
- **ঘ:** এটা sin2θ।

> tanθ থেকে sin2θ, cos2θ, tan2θ — তিনটিই সহজে বের হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$tanθ = 1/4 হলে tan2θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{15}{17}$"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"$\\frac{8}{17}$"},{"key":"d","text":"$\\frac{8}{15}$"}]$j$::jsonb, 'engine:AM1.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$tanθ = 1/4 হলে tan2θ এর মান কত?$j$ and x.source_note = 'engine:AM1.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$tan2θ = 2tanθ/(1 − tan²θ) = (2/4)/(1 − 1/16)।
= 8/15।

অন্যগুলো কেন নয়:
- **ক:** এটা cos2θ।
- **খ:** tan2θ ≠ 2tanθ।
- **গ:** এটা sin2θ।

> tanθ থেকে sin2θ, cos2θ, tan2θ — তিনটিই সহজে বের হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$tanθ = 1/4 হলে tan2θ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{8}{17}$"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"$\\frac{15}{17}$"},{"key":"d","text":"$\\frac{8}{15}$"}]$j$::jsonb, 'engine:AM1.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 3) and not exists (select 1 from questions x where x.body = $j$tanθ = 1/4 হলে tan2θ এর মান কত?$j$ and x.source_note = 'engine:AM1.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$tan2θ = 2tanθ/(1 − tan²θ) = (2/4)/(1 − 1/16)।
= 8/15।

অন্যগুলো কেন নয়:
- **ক:** এটা sin2θ।
- **খ:** tan2θ ≠ 2tanθ।
- **গ:** এটা cos2θ।

> tanθ থেকে sin2θ, cos2θ, tan2θ — তিনটিই সহজে বের হয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.7.4.t001', pg_temp.tid('hmath1', 7, 4), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM1.7.4.t001","topic":4,"level":3,"vars":{"a":{"set":[75,105]},"b":{"set":[15]}},"variants":[{"stems":["sin {a}° + sin {b}° এর মান (দুই দশমিক পর্যন্ত) কত?"],"answer":"sin(a) + sin(b)","format":"r2","positive":true,"distractors":[{"expr":"2*sin((a + b)/2)","why":"রূপান্তর সূত্রে cos((A − B)/2) গুণ হয়।"},{"expr":"sin(a + b)","why":"sinA + sinB ≠ sin(A + B)।"},{"expr":"2*cos((a + b)/2)*sin((a - b)/2)","why":"এটা sinA − sinB।"}],"solution":["sinA + sinB = 2sin((A + B)/2)cos((A − B)/2) = 2sin{=(a + b)/2|int}°cos{=(a - b)/2|int}°।","≈ {=sin(a) + sin(b)|r2}।"]}],"concept":["যোগ ↔ গুণ রূপান্তরে বিশেষ কোণ বেরিয়ে আসে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$sin 75° + sin 15° এর মান (দুই দশমিক পর্যন্ত) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.41"},{"key":"b","text":"1"},{"key":"c","text":"1.22"},{"key":"d","text":"0.71"}]$j$::jsonb, 'engine:AM1.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 4) and not exists (select 1 from questions x where x.body = $j$sin 75° + sin 15° এর মান (দুই দশমিক পর্যন্ত) কত?$j$ and x.source_note = 'engine:AM1.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sinA + sinB = 2sin((A + B)/2)cos((A − B)/2) = 2sin45°cos30°।
≈ 1.22।

অন্যগুলো কেন নয়:
- **ক:** রূপান্তর সূত্রে cos((A − B)/2) গুণ হয়।
- **খ:** sinA + sinB ≠ sin(A + B)।
- **ঘ:** এটা sinA − sinB।

> যোগ ↔ গুণ রূপান্তরে বিশেষ কোণ বেরিয়ে আসে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$sin 105° + sin 15° এর মান (দুই দশমিক পর্যন্ত) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.73"},{"key":"b","text":"0.71"},{"key":"c","text":"0.87"},{"key":"d","text":"1.22"}]$j$::jsonb, 'engine:AM1.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 4) and not exists (select 1 from questions x where x.body = $j$sin 105° + sin 15° এর মান (দুই দশমিক পর্যন্ত) কত?$j$ and x.source_note = 'engine:AM1.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$sinA + sinB = 2sin((A + B)/2)cos((A − B)/2) = 2sin60°cos45°।
≈ 1.22।

অন্যগুলো কেন নয়:
- **ক:** রূপান্তর সূত্রে cos((A − B)/2) গুণ হয়।
- **খ:** এটা sinA − sinB।
- **গ:** sinA + sinB ≠ sin(A + B)।

> যোগ ↔ গুণ রূপান্তরে বিশেষ কোণ বেরিয়ে আসে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$sin 75° + sin 15° এর মান (দুই দশমিক পর্যন্ত) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1"},{"key":"b","text":"1.41"},{"key":"c","text":"0.71"},{"key":"d","text":"1.22"}]$j$::jsonb, 'engine:AM1.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 4) and not exists (select 1 from questions x where x.body = $j$sin 75° + sin 15° এর মান (দুই দশমিক পর্যন্ত) কত?$j$ and x.source_note = 'engine:AM1.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$sinA + sinB = 2sin((A + B)/2)cos((A − B)/2) = 2sin45°cos30°।
≈ 1.22।

অন্যগুলো কেন নয়:
- **ক:** sinA + sinB ≠ sin(A + B)।
- **খ:** রূপান্তর সূত্রে cos((A − B)/2) গুণ হয়।
- **গ:** এটা sinA − sinB।

> যোগ ↔ গুণ রূপান্তরে বিশেষ কোণ বেরিয়ে আসে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$sin 105° + sin 15° এর মান (দুই দশমিক পর্যন্ত) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.87"},{"key":"b","text":"0.71"},{"key":"c","text":"1.22"},{"key":"d","text":"1.73"}]$j$::jsonb, 'engine:AM1.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 4) and not exists (select 1 from questions x where x.body = $j$sin 105° + sin 15° এর মান (দুই দশমিক পর্যন্ত) কত?$j$ and x.source_note = 'engine:AM1.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sinA + sinB = 2sin((A + B)/2)cos((A − B)/2) = 2sin60°cos45°।
≈ 1.22।

অন্যগুলো কেন নয়:
- **ক:** sinA + sinB ≠ sin(A + B)।
- **খ:** এটা sinA − sinB।
- **ঘ:** রূপান্তর সূত্রে cos((A − B)/2) গুণ হয়।

> যোগ ↔ গুণ রূপান্তরে বিশেষ কোণ বেরিয়ে আসে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$sin 75° + sin 15° এর মান (দুই দশমিক পর্যন্ত) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.71"},{"key":"b","text":"1.22"},{"key":"c","text":"1.41"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:AM1.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 4) and not exists (select 1 from questions x where x.body = $j$sin 75° + sin 15° এর মান (দুই দশমিক পর্যন্ত) কত?$j$ and x.source_note = 'engine:AM1.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$sinA + sinB = 2sin((A + B)/2)cos((A − B)/2) = 2sin45°cos30°।
≈ 1.22।

অন্যগুলো কেন নয়:
- **ক:** এটা sinA − sinB।
- **গ:** রূপান্তর সূত্রে cos((A − B)/2) গুণ হয়।
- **ঘ:** sinA + sinB ≠ sin(A + B)।

> যোগ ↔ গুণ রূপান্তরে বিশেষ কোণ বেরিয়ে আসে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$sin 75° + sin 15° এর মান (দুই দশমিক পর্যন্ত) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.71"},{"key":"b","text":"1.41"},{"key":"c","text":"1.22"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:AM1.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 4) and not exists (select 1 from questions x where x.body = $j$sin 75° + sin 15° এর মান (দুই দশমিক পর্যন্ত) কত?$j$ and x.source_note = 'engine:AM1.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sinA + sinB = 2sin((A + B)/2)cos((A − B)/2) = 2sin45°cos30°।
≈ 1.22।

অন্যগুলো কেন নয়:
- **ক:** এটা sinA − sinB।
- **খ:** রূপান্তর সূত্রে cos((A − B)/2) গুণ হয়।
- **ঘ:** sinA + sinB ≠ sin(A + B)।

> যোগ ↔ গুণ রূপান্তরে বিশেষ কোণ বেরিয়ে আসে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$sin 75° + sin 15° এর মান (দুই দশমিক পর্যন্ত) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.71"},{"key":"b","text":"1.22"},{"key":"c","text":"1"},{"key":"d","text":"1.41"}]$j$::jsonb, 'engine:AM1.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 4) and not exists (select 1 from questions x where x.body = $j$sin 75° + sin 15° এর মান (দুই দশমিক পর্যন্ত) কত?$j$ and x.source_note = 'engine:AM1.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$sinA + sinB = 2sin((A + B)/2)cos((A − B)/2) = 2sin45°cos30°।
≈ 1.22।

অন্যগুলো কেন নয়:
- **ক:** এটা sinA − sinB।
- **গ:** sinA + sinB ≠ sin(A + B)।
- **ঘ:** রূপান্তর সূত্রে cos((A − B)/2) গুণ হয়।

> যোগ ↔ গুণ রূপান্তরে বিশেষ কোণ বেরিয়ে আসে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$sin 105° + sin 15° এর মান (দুই দশমিক পর্যন্ত) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.87"},{"key":"b","text":"0.71"},{"key":"c","text":"1.73"},{"key":"d","text":"1.22"}]$j$::jsonb, 'engine:AM1.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 4) and not exists (select 1 from questions x where x.body = $j$sin 105° + sin 15° এর মান (দুই দশমিক পর্যন্ত) কত?$j$ and x.source_note = 'engine:AM1.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$sinA + sinB = 2sin((A + B)/2)cos((A − B)/2) = 2sin60°cos45°।
≈ 1.22।

অন্যগুলো কেন নয়:
- **ক:** sinA + sinB ≠ sin(A + B)।
- **খ:** এটা sinA − sinB।
- **গ:** রূপান্তর সূত্রে cos((A − B)/2) গুণ হয়।

> যোগ ↔ গুণ রূপান্তরে বিশেষ কোণ বেরিয়ে আসে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$sin 75° + sin 15° এর মান (দুই দশমিক পর্যন্ত) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.41"},{"key":"b","text":"1"},{"key":"c","text":"0.71"},{"key":"d","text":"1.22"}]$j$::jsonb, 'engine:AM1.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 4) and not exists (select 1 from questions x where x.body = $j$sin 75° + sin 15° এর মান (দুই দশমিক পর্যন্ত) কত?$j$ and x.source_note = 'engine:AM1.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$sinA + sinB = 2sin((A + B)/2)cos((A − B)/2) = 2sin45°cos30°।
≈ 1.22।

অন্যগুলো কেন নয়:
- **ক:** রূপান্তর সূত্রে cos((A − B)/2) গুণ হয়।
- **খ:** sinA + sinB ≠ sin(A + B)।
- **গ:** এটা sinA − sinB।

> যোগ ↔ গুণ রূপান্তরে বিশেষ কোণ বেরিয়ে আসে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$sin 105° + sin 15° এর মান (দুই দশমিক পর্যন্ত) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.22"},{"key":"b","text":"0.71"},{"key":"c","text":"1.73"},{"key":"d","text":"0.87"}]$j$::jsonb, 'engine:AM1.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 7, 4) and not exists (select 1 from questions x where x.body = $j$sin 105° + sin 15° এর মান (দুই দশমিক পর্যন্ত) কত?$j$ and x.source_note = 'engine:AM1.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$sinA + sinB = 2sin((A + B)/2)cos((A − B)/2) = 2sin60°cos45°।
≈ 1.22।

অন্যগুলো কেন নয়:
- **খ:** এটা sinA − sinB।
- **গ:** রূপান্তর সূত্রে cos((A − B)/2) গুণ হয়।
- **ঘ:** sinA + sinB ≠ sin(A + B)।

> যোগ ↔ গুণ রূপান্তরে বিশেষ কোণ বেরিয়ে আসে।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.8.2.t001', pg_temp.tid('hmath1', 8, 2), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM1.8.2.t001","topic":2,"level":3,"vars":{"a":{"set":[2,3,5]},"b":{"set":[1,4,7]},"c":{"set":[1,2]},"d":{"set":[3,5]},"k":{"set":[2,4,6]}},"variants":[{"stems":["f(x) = ({a}x + {b})/({c}x − {d}) হলে $f^{-1}({k})$ এর মান কত?"],"answer":"(d*k + b)/(c*k - a)","format":"r2","positive":false,"distractors":[{"expr":"(a*k + b)/(c*k - d)","why":"এটা f({k}), বিপরীত নয়।"},{"expr":"(d*k - b)/(a - c*k)","why":"y = (ax + b)/(cx − d) থেকে x বের করো।"},{"expr":"(c*k - a)/(d*k + b)","why":"উল্টে গেছে।"}],"solution":["y = ({a}x + {b})/({c}x − {d}) → x(cy − a) = dy + b।","f⁻¹({k}) = ({d}·{k} + {b})/({c}·{k} − {a}) ≈ {=(d*k + b)/(c*k - a)|r2}।"]}],"concept":["f⁻¹(k) = যে x-এর জন্য f(x) = k।"],"constraints":["c*k != a","a*d + b*c != 0"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = (5x + 7)/(1x − 5) হলে $f^{-1}(2)$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−5.67"},{"key":"b","text":"−11.33"},{"key":"c","text":"−0.18"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:AM1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$f(x) = (5x + 7)/(1x − 5) হলে $f^{-1}(2)$ এর মান কত?$j$ and x.source_note = 'engine:AM1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$y = (5x + 7)/(1x − 5) → x(cy − a) = dy + b।
f⁻¹(2) = (5·2 + 7)/(1·2 − 5) ≈ −5.67।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** উল্টে গেছে।
- **ঘ:** y = (ax + b)/(cx − d) থেকে x বের করো।

> f⁻¹(k) = যে x-এর জন্য f(x) = k।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = (5x + 4)/(2x − 3) হলে $f^{-1}(4)$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.8"},{"key":"b","text":"0.19"},{"key":"c","text":"−2.67"},{"key":"d","text":"5.33"}]$j$::jsonb, 'engine:AM1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$f(x) = (5x + 4)/(2x − 3) হলে $f^{-1}(4)$ এর মান কত?$j$ and x.source_note = 'engine:AM1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$y = (5x + 4)/(2x − 3) → x(cy − a) = dy + b।
f⁻¹(4) = (3·4 + 4)/(2·4 − 5) ≈ 5.33।

অন্যগুলো কেন নয়:
- **ক:** এটা f(4), বিপরীত নয়।
- **খ:** উল্টে গেছে।
- **গ:** y = (ax + b)/(cx − d) থেকে x বের করো।

> f⁻¹(k) = যে x-এর জন্য f(x) = k।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = (2x + 1)/(2x − 5) হলে $f^{-1}(6)$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.86"},{"key":"b","text":"0.32"},{"key":"c","text":"−2.9"},{"key":"d","text":"3.1"}]$j$::jsonb, 'engine:AM1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$f(x) = (2x + 1)/(2x − 5) হলে $f^{-1}(6)$ এর মান কত?$j$ and x.source_note = 'engine:AM1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$y = (2x + 1)/(2x − 5) → x(cy − a) = dy + b।
f⁻¹(6) = (5·6 + 1)/(2·6 − 2) ≈ 3.1।

অন্যগুলো কেন নয়:
- **ক:** এটা f(6), বিপরীত নয়।
- **খ:** উল্টে গেছে।
- **গ:** y = (ax + b)/(cx − d) থেকে x বের করো।

> f⁻¹(k) = যে x-এর জন্য f(x) = k।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = (5x + 1)/(2x − 5) হলে $f^{-1}(2)$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−22"},{"key":"b","text":"−0.09"},{"key":"c","text":"9"},{"key":"d","text":"−11"}]$j$::jsonb, 'engine:AM1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$f(x) = (5x + 1)/(2x − 5) হলে $f^{-1}(2)$ এর মান কত?$j$ and x.source_note = 'engine:AM1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$y = (5x + 1)/(2x − 5) → x(cy − a) = dy + b।
f⁻¹(2) = (5·2 + 1)/(2·2 − 5) ≈ −11।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** উল্টে গেছে।
- **গ:** y = (ax + b)/(cx − d) থেকে x বের করো।

> f⁻¹(k) = যে x-এর জন্য f(x) = k।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = (5x + 7)/(1x − 5) হলে $f^{-1}(2)$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−11.33"},{"key":"b","text":"1"},{"key":"c","text":"−0.18"},{"key":"d","text":"−5.67"}]$j$::jsonb, 'engine:AM1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$f(x) = (5x + 7)/(1x − 5) হলে $f^{-1}(2)$ এর মান কত?$j$ and x.source_note = 'engine:AM1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$y = (5x + 7)/(1x − 5) → x(cy − a) = dy + b।
f⁻¹(2) = (5·2 + 7)/(1·2 − 5) ≈ −5.67।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** y = (ax + b)/(cx − d) থেকে x বের করো।
- **গ:** উল্টে গেছে।

> f⁻¹(k) = যে x-এর জন্য f(x) = k।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = (3x + 1)/(1x − 5) হলে $f^{-1}(4)$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−13"},{"key":"b","text":"0.05"},{"key":"c","text":"−19"},{"key":"d","text":"21"}]$j$::jsonb, 'engine:AM1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$f(x) = (3x + 1)/(1x − 5) হলে $f^{-1}(4)$ এর মান কত?$j$ and x.source_note = 'engine:AM1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$y = (3x + 1)/(1x − 5) → x(cy − a) = dy + b।
f⁻¹(4) = (5·4 + 1)/(1·4 − 3) ≈ 21।

অন্যগুলো কেন নয়:
- **ক:** এটা f(4), বিপরীত নয়।
- **খ:** উল্টে গেছে।
- **গ:** y = (ax + b)/(cx − d) থেকে x বের করো।

> f⁻¹(k) = যে x-এর জন্য f(x) = k।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = (3x + 7)/(2x − 5) হলে $f^{-1}(4)$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−2.6"},{"key":"b","text":"6.33"},{"key":"c","text":"5.4"},{"key":"d","text":"0.19"}]$j$::jsonb, 'engine:AM1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$f(x) = (3x + 7)/(2x − 5) হলে $f^{-1}(4)$ এর মান কত?$j$ and x.source_note = 'engine:AM1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$y = (3x + 7)/(2x − 5) → x(cy − a) = dy + b।
f⁻¹(4) = (5·4 + 7)/(2·4 − 3) ≈ 5.4।

অন্যগুলো কেন নয়:
- **ক:** y = (ax + b)/(cx − d) থেকে x বের করো।
- **খ:** এটা f(4), বিপরীত নয়।
- **ঘ:** উল্টে গেছে।

> f⁻¹(k) = যে x-এর জন্য f(x) = k।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = (2x + 4)/(1x − 5) হলে $f^{-1}(4)$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"12"},{"key":"b","text":"−8"},{"key":"c","text":"−12"},{"key":"d","text":"0.08"}]$j$::jsonb, 'engine:AM1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$f(x) = (2x + 4)/(1x − 5) হলে $f^{-1}(4)$ এর মান কত?$j$ and x.source_note = 'engine:AM1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$y = (2x + 4)/(1x − 5) → x(cy − a) = dy + b।
f⁻¹(4) = (5·4 + 4)/(1·4 − 2) ≈ 12।

অন্যগুলো কেন নয়:
- **খ:** y = (ax + b)/(cx − d) থেকে x বের করো।
- **গ:** এটা f(4), বিপরীত নয়।
- **ঘ:** উল্টে গেছে।

> f⁻¹(k) = যে x-এর জন্য f(x) = k।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = (5x + 1)/(2x − 5) হলে $f^{-1}(2)$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−11"},{"key":"b","text":"9"},{"key":"c","text":"−0.09"},{"key":"d","text":"−22"}]$j$::jsonb, 'engine:AM1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$f(x) = (5x + 1)/(2x − 5) হলে $f^{-1}(2)$ এর মান কত?$j$ and x.source_note = 'engine:AM1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$y = (5x + 1)/(2x − 5) → x(cy − a) = dy + b।
f⁻¹(2) = (5·2 + 1)/(2·2 − 5) ≈ −11।

অন্যগুলো কেন নয়:
- **খ:** y = (ax + b)/(cx − d) থেকে x বের করো।
- **গ:** উল্টে গেছে।
- **ঘ:** A common slip value — recheck each step.

> f⁻¹(k) = যে x-এর জন্য f(x) = k।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = (3x + 4)/(1x − 3) হলে $f^{-1}(4)$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"32"},{"key":"b","text":"16"},{"key":"c","text":"−8"},{"key":"d","text":"0.06"}]$j$::jsonb, 'engine:AM1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$f(x) = (3x + 4)/(1x − 3) হলে $f^{-1}(4)$ এর মান কত?$j$ and x.source_note = 'engine:AM1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$y = (3x + 4)/(1x − 3) → x(cy − a) = dy + b।
f⁻¹(4) = (3·4 + 4)/(1·4 − 3) ≈ 16।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** y = (ax + b)/(cx − d) থেকে x বের করো।
- **ঘ:** উল্টে গেছে।

> f⁻¹(k) = যে x-এর জন্য f(x) = k।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.8.3.t001', pg_temp.tid('hmath1', 8, 3), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM1.8.3.t001","topic":3,"level":3,"vars":{"a":{"set":[2,3]},"b":{"set":[1,-1,5]},"x":{"set":[1,2,3]}},"variants":[{"stems":["f(x) = {a}x + ({b}) ও g(x) = x² + 1 হলে (f∘g)({x}) − (g∘f)({x}) এর মান কত?"],"answer":"(a*(x*x + 1) + b) - ((a*x + b)^2 + 1)","format":"int","positive":false,"distractors":[{"expr":"((a*x + b)^2 + 1) - (a*(x*x + 1) + b)","why":"বিয়োগের ক্রম উল্টে গেছে।"},{"expr":"0","why":"সংযোজিত ফাংশন বিনিময়যোগ্য নয়।"},{"expr":"(a*(x*x + 1) + b) + ((a*x + b)^2 + 1)","why":"বিয়োগ চাওয়া হয়েছে।"}],"solution":["f(g({x})) = {a}·{=x*x + 1|int} + ({b}) = {=a*(x*x + 1) + b|int}; g(f({x})) = {=(a*x + b)^2 + 1|int}।","পার্থক্য = {=(a*(x*x + 1) + b) - ((a*x + b)^2 + 1)|int}।"]}],"concept":["সাধারণত f∘g ≠ g∘f।"],"constraints":["(a*(x*x + 1) + b) - ((a*x + b)^2 + 1) != 0"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = 2x + (5) ও g(x) = x² + 1 হলে (f∘g)(1) − (g∘f)(1) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"59"},{"key":"b","text":"−41"},{"key":"c","text":"41"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:AM1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 3) and not exists (select 1 from questions x where x.body = $j$f(x) = 2x + (5) ও g(x) = x² + 1 হলে (f∘g)(1) − (g∘f)(1) এর মান কত?$j$ and x.source_note = 'engine:AM1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$f(g(1)) = 2·2 + (5) = 9; g(f(1)) = 50।
পার্থক্য = −41।

অন্যগুলো কেন নয়:
- **ক:** বিয়োগ চাওয়া হয়েছে।
- **গ:** বিয়োগের ক্রম উল্টে গেছে।
- **ঘ:** সংযোজিত ফাংশন বিনিময়যোগ্য নয়।

> সাধারণত f∘g ≠ g∘f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = 2x + (1) ও g(x) = x² + 1 হলে (f∘g)(3) − (g∘f)(3) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"71"},{"key":"b","text":"29"},{"key":"c","text":"0"},{"key":"d","text":"−29"}]$j$::jsonb, 'engine:AM1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 3) and not exists (select 1 from questions x where x.body = $j$f(x) = 2x + (1) ও g(x) = x² + 1 হলে (f∘g)(3) − (g∘f)(3) এর মান কত?$j$ and x.source_note = 'engine:AM1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$f(g(3)) = 2·10 + (1) = 21; g(f(3)) = 50।
পার্থক্য = −29।

অন্যগুলো কেন নয়:
- **ক:** বিয়োগ চাওয়া হয়েছে।
- **খ:** বিয়োগের ক্রম উল্টে গেছে।
- **গ:** সংযোজিত ফাংশন বিনিময়যোগ্য নয়।

> সাধারণত f∘g ≠ g∘f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = 3x + (5) ও g(x) = x² + 1 হলে (f∘g)(3) − (g∘f)(3) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"162"},{"key":"b","text":"232"},{"key":"c","text":"−162"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:AM1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 3) and not exists (select 1 from questions x where x.body = $j$f(x) = 3x + (5) ও g(x) = x² + 1 হলে (f∘g)(3) − (g∘f)(3) এর মান কত?$j$ and x.source_note = 'engine:AM1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$f(g(3)) = 3·10 + (5) = 35; g(f(3)) = 197।
পার্থক্য = −162।

অন্যগুলো কেন নয়:
- **ক:** বিয়োগের ক্রম উল্টে গেছে।
- **খ:** বিয়োগ চাওয়া হয়েছে।
- **ঘ:** সংযোজিত ফাংশন বিনিময়যোগ্য নয়।

> সাধারণত f∘g ≠ g∘f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = 2x + (5) ও g(x) = x² + 1 হলে (f∘g)(2) − (g∘f)(2) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"67"},{"key":"b","text":"−67"},{"key":"c","text":"97"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:AM1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 3) and not exists (select 1 from questions x where x.body = $j$f(x) = 2x + (5) ও g(x) = x² + 1 হলে (f∘g)(2) − (g∘f)(2) এর মান কত?$j$ and x.source_note = 'engine:AM1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$f(g(2)) = 2·5 + (5) = 15; g(f(2)) = 82।
পার্থক্য = −67।

অন্যগুলো কেন নয়:
- **ক:** বিয়োগের ক্রম উল্টে গেছে।
- **গ:** বিয়োগ চাওয়া হয়েছে।
- **ঘ:** সংযোজিত ফাংশন বিনিময়যোগ্য নয়।

> সাধারণত f∘g ≠ g∘f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = 2x + (−1) ও g(x) = x² + 1 হলে (f∘g)(3) − (g∘f)(3) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7"},{"key":"b","text":"−7"},{"key":"c","text":"0"},{"key":"d","text":"45"}]$j$::jsonb, 'engine:AM1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 3) and not exists (select 1 from questions x where x.body = $j$f(x) = 2x + (−1) ও g(x) = x² + 1 হলে (f∘g)(3) − (g∘f)(3) এর মান কত?$j$ and x.source_note = 'engine:AM1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$f(g(3)) = 2·10 + (−1) = 19; g(f(3)) = 26।
পার্থক্য = −7।

অন্যগুলো কেন নয়:
- **ক:** বিয়োগের ক্রম উল্টে গেছে।
- **গ:** সংযোজিত ফাংশন বিনিময়যোগ্য নয়।
- **ঘ:** বিয়োগ চাওয়া হয়েছে।

> সাধারণত f∘g ≠ g∘f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = 2x + (5) ও g(x) = x² + 1 হলে (f∘g)(3) − (g∘f)(3) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0"},{"key":"b","text":"−97"},{"key":"c","text":"147"},{"key":"d","text":"97"}]$j$::jsonb, 'engine:AM1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 3) and not exists (select 1 from questions x where x.body = $j$f(x) = 2x + (5) ও g(x) = x² + 1 হলে (f∘g)(3) − (g∘f)(3) এর মান কত?$j$ and x.source_note = 'engine:AM1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$f(g(3)) = 2·10 + (5) = 25; g(f(3)) = 122।
পার্থক্য = −97।

অন্যগুলো কেন নয়:
- **ক:** সংযোজিত ফাংশন বিনিময়যোগ্য নয়।
- **গ:** বিয়োগ চাওয়া হয়েছে।
- **ঘ:** বিয়োগের ক্রম উল্টে গেছে।

> সাধারণত f∘g ≠ g∘f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = 2x + (5) ও g(x) = x² + 1 হলে (f∘g)(3) − (g∘f)(3) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"147"},{"key":"b","text":"−97"},{"key":"c","text":"97"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:AM1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 3) and not exists (select 1 from questions x where x.body = $j$f(x) = 2x + (5) ও g(x) = x² + 1 হলে (f∘g)(3) − (g∘f)(3) এর মান কত?$j$ and x.source_note = 'engine:AM1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$f(g(3)) = 2·10 + (5) = 25; g(f(3)) = 122।
পার্থক্য = −97।

অন্যগুলো কেন নয়:
- **ক:** বিয়োগ চাওয়া হয়েছে।
- **গ:** বিয়োগের ক্রম উল্টে গেছে।
- **ঘ:** সংযোজিত ফাংশন বিনিময়যোগ্য নয়।

> সাধারণত f∘g ≠ g∘f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = 2x + (1) ও g(x) = x² + 1 হলে (f∘g)(3) − (g∘f)(3) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0"},{"key":"b","text":"−29"},{"key":"c","text":"29"},{"key":"d","text":"71"}]$j$::jsonb, 'engine:AM1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 3) and not exists (select 1 from questions x where x.body = $j$f(x) = 2x + (1) ও g(x) = x² + 1 হলে (f∘g)(3) − (g∘f)(3) এর মান কত?$j$ and x.source_note = 'engine:AM1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$f(g(3)) = 2·10 + (1) = 21; g(f(3)) = 50।
পার্থক্য = −29।

অন্যগুলো কেন নয়:
- **ক:** সংযোজিত ফাংশন বিনিময়যোগ্য নয়।
- **গ:** বিয়োগের ক্রম উল্টে গেছে।
- **ঘ:** বিয়োগ চাওয়া হয়েছে।

> সাধারণত f∘g ≠ g∘f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = 3x + (1) ও g(x) = x² + 1 হলে (f∘g)(2) − (g∘f)(2) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0"},{"key":"b","text":"34"},{"key":"c","text":"−34"},{"key":"d","text":"66"}]$j$::jsonb, 'engine:AM1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 3) and not exists (select 1 from questions x where x.body = $j$f(x) = 3x + (1) ও g(x) = x² + 1 হলে (f∘g)(2) − (g∘f)(2) এর মান কত?$j$ and x.source_note = 'engine:AM1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$f(g(2)) = 3·5 + (1) = 16; g(f(2)) = 50।
পার্থক্য = −34।

অন্যগুলো কেন নয়:
- **ক:** সংযোজিত ফাংশন বিনিময়যোগ্য নয়।
- **খ:** বিয়োগের ক্রম উল্টে গেছে।
- **ঘ:** বিয়োগ চাওয়া হয়েছে।

> সাধারণত f∘g ≠ g∘f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = 3x + (1) ও g(x) = x² + 1 হলে (f∘g)(2) − (g∘f)(2) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0"},{"key":"b","text":"34"},{"key":"c","text":"66"},{"key":"d","text":"−34"}]$j$::jsonb, 'engine:AM1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 3) and not exists (select 1 from questions x where x.body = $j$f(x) = 3x + (1) ও g(x) = x² + 1 হলে (f∘g)(2) − (g∘f)(2) এর মান কত?$j$ and x.source_note = 'engine:AM1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$f(g(2)) = 3·5 + (1) = 16; g(f(2)) = 50।
পার্থক্য = −34।

অন্যগুলো কেন নয়:
- **ক:** সংযোজিত ফাংশন বিনিময়যোগ্য নয়।
- **খ:** বিয়োগের ক্রম উল্টে গেছে।
- **গ:** বিয়োগ চাওয়া হয়েছে।

> সাধারণত f∘g ≠ g∘f।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.8.1.t001', pg_temp.tid('hmath1', 8, 1), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM1.8.1.t001","topic":1,"level":3,"vars":{"a":{"set":[4,9,16,25]}},"variants":[{"stems":["f(x) = √({a} − x²) ফাংশনের ডোমেনে কতটি পূর্ণসংখ্যা আছে?"],"answer":"2*sqrt(a) + 1","format":"int","positive":true,"distractors":[{"expr":"2*sqrt(a)","why":"শূন্যও অন্তর্ভুক্ত।"},{"expr":"sqrt(a) + 1","why":"ঋণাত্মক মানও আছে।"},{"expr":"2*sqrt(a) - 1","why":"প্রান্তবিন্দু ±√a অন্তর্ভুক্ত।"}],"solution":["{a} − x² ≥ 0 → −{=sqrt(a)|int} ≤ x ≤ {=sqrt(a)|int}।","পূর্ণসংখ্যা = {=2*sqrt(a) + 1|int}টি।"]}],"concept":["বর্গমূলের ভিতর ঋণাত্মক হতে পারবে না।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = √(4 − x²) ফাংশনের ডোমেনে কতটি পূর্ণসংখ্যা আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5"},{"key":"b","text":"3"},{"key":"c","text":"10"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:AM1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 1) and not exists (select 1 from questions x where x.body = $j$f(x) = √(4 − x²) ফাংশনের ডোমেনে কতটি পূর্ণসংখ্যা আছে?$j$ and x.source_note = 'engine:AM1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$4 − x² ≥ 0 → −2 ≤ x ≤ 2।
পূর্ণসংখ্যা = 5টি।

অন্যগুলো কেন নয়:
- **খ:** ঋণাত্মক মানও আছে।
- **গ:** A common slip value — recheck each step.
- **ঘ:** শূন্যও অন্তর্ভুক্ত।

> বর্গমূলের ভিতর ঋণাত্মক হতে পারবে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = √(16 − x²) ফাংশনের ডোমেনে কতটি পূর্ণসংখ্যা আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8"},{"key":"b","text":"9"},{"key":"c","text":"5"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:AM1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 1) and not exists (select 1 from questions x where x.body = $j$f(x) = √(16 − x²) ফাংশনের ডোমেনে কতটি পূর্ণসংখ্যা আছে?$j$ and x.source_note = 'engine:AM1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$16 − x² ≥ 0 → −4 ≤ x ≤ 4।
পূর্ণসংখ্যা = 9টি।

অন্যগুলো কেন নয়:
- **ক:** শূন্যও অন্তর্ভুক্ত।
- **গ:** ঋণাত্মক মানও আছে।
- **ঘ:** প্রান্তবিন্দু ±√a অন্তর্ভুক্ত।

> বর্গমূলের ভিতর ঋণাত্মক হতে পারবে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = √(16 − x²) ফাংশনের ডোমেনে কতটি পূর্ণসংখ্যা আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8"},{"key":"b","text":"5"},{"key":"c","text":"7"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:AM1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 1) and not exists (select 1 from questions x where x.body = $j$f(x) = √(16 − x²) ফাংশনের ডোমেনে কতটি পূর্ণসংখ্যা আছে?$j$ and x.source_note = 'engine:AM1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$16 − x² ≥ 0 → −4 ≤ x ≤ 4।
পূর্ণসংখ্যা = 9টি।

অন্যগুলো কেন নয়:
- **ক:** শূন্যও অন্তর্ভুক্ত।
- **খ:** ঋণাত্মক মানও আছে।
- **গ:** প্রান্তবিন্দু ±√a অন্তর্ভুক্ত।

> বর্গমূলের ভিতর ঋণাত্মক হতে পারবে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = √(25 − x²) ফাংশনের ডোমেনে কতটি পূর্ণসংখ্যা আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6"},{"key":"b","text":"9"},{"key":"c","text":"11"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:AM1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 1) and not exists (select 1 from questions x where x.body = $j$f(x) = √(25 − x²) ফাংশনের ডোমেনে কতটি পূর্ণসংখ্যা আছে?$j$ and x.source_note = 'engine:AM1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$25 − x² ≥ 0 → −5 ≤ x ≤ 5।
পূর্ণসংখ্যা = 11টি।

অন্যগুলো কেন নয়:
- **ক:** ঋণাত্মক মানও আছে।
- **খ:** প্রান্তবিন্দু ±√a অন্তর্ভুক্ত।
- **ঘ:** শূন্যও অন্তর্ভুক্ত।

> বর্গমূলের ভিতর ঋণাত্মক হতে পারবে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = √(25 − x²) ফাংশনের ডোমেনে কতটি পূর্ণসংখ্যা আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6"},{"key":"b","text":"10"},{"key":"c","text":"11"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:AM1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 1) and not exists (select 1 from questions x where x.body = $j$f(x) = √(25 − x²) ফাংশনের ডোমেনে কতটি পূর্ণসংখ্যা আছে?$j$ and x.source_note = 'engine:AM1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$25 − x² ≥ 0 → −5 ≤ x ≤ 5।
পূর্ণসংখ্যা = 11টি।

অন্যগুলো কেন নয়:
- **ক:** ঋণাত্মক মানও আছে।
- **খ:** শূন্যও অন্তর্ভুক্ত।
- **ঘ:** প্রান্তবিন্দু ±√a অন্তর্ভুক্ত।

> বর্গমূলের ভিতর ঋণাত্মক হতে পারবে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = √(25 − x²) ফাংশনের ডোমেনে কতটি পূর্ণসংখ্যা আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"9"},{"key":"b","text":"6"},{"key":"c","text":"11"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:AM1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 1) and not exists (select 1 from questions x where x.body = $j$f(x) = √(25 − x²) ফাংশনের ডোমেনে কতটি পূর্ণসংখ্যা আছে?$j$ and x.source_note = 'engine:AM1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$25 − x² ≥ 0 → −5 ≤ x ≤ 5।
পূর্ণসংখ্যা = 11টি।

অন্যগুলো কেন নয়:
- **ক:** প্রান্তবিন্দু ±√a অন্তর্ভুক্ত।
- **খ:** ঋণাত্মক মানও আছে।
- **ঘ:** শূন্যও অন্তর্ভুক্ত।

> বর্গমূলের ভিতর ঋণাত্মক হতে পারবে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = √(16 − x²) ফাংশনের ডোমেনে কতটি পূর্ণসংখ্যা আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"9"},{"key":"b","text":"8"},{"key":"c","text":"5"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:AM1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 1) and not exists (select 1 from questions x where x.body = $j$f(x) = √(16 − x²) ফাংশনের ডোমেনে কতটি পূর্ণসংখ্যা আছে?$j$ and x.source_note = 'engine:AM1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$16 − x² ≥ 0 → −4 ≤ x ≤ 4।
পূর্ণসংখ্যা = 9টি।

অন্যগুলো কেন নয়:
- **খ:** শূন্যও অন্তর্ভুক্ত।
- **গ:** ঋণাত্মক মানও আছে।
- **ঘ:** প্রান্তবিন্দু ±√a অন্তর্ভুক্ত।

> বর্গমূলের ভিতর ঋণাত্মক হতে পারবে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = √(16 − x²) ফাংশনের ডোমেনে কতটি পূর্ণসংখ্যা আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8"},{"key":"b","text":"7"},{"key":"c","text":"9"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:AM1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 1) and not exists (select 1 from questions x where x.body = $j$f(x) = √(16 − x²) ফাংশনের ডোমেনে কতটি পূর্ণসংখ্যা আছে?$j$ and x.source_note = 'engine:AM1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$16 − x² ≥ 0 → −4 ≤ x ≤ 4।
পূর্ণসংখ্যা = 9টি।

অন্যগুলো কেন নয়:
- **ক:** শূন্যও অন্তর্ভুক্ত।
- **খ:** প্রান্তবিন্দু ±√a অন্তর্ভুক্ত।
- **ঘ:** ঋণাত্মক মানও আছে।

> বর্গমূলের ভিতর ঋণাত্মক হতে পারবে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = √(16 − x²) ফাংশনের ডোমেনে কতটি পূর্ণসংখ্যা আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8"},{"key":"b","text":"7"},{"key":"c","text":"5"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:AM1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 1) and not exists (select 1 from questions x where x.body = $j$f(x) = √(16 − x²) ফাংশনের ডোমেনে কতটি পূর্ণসংখ্যা আছে?$j$ and x.source_note = 'engine:AM1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$16 − x² ≥ 0 → −4 ≤ x ≤ 4।
পূর্ণসংখ্যা = 9টি।

অন্যগুলো কেন নয়:
- **ক:** শূন্যও অন্তর্ভুক্ত।
- **খ:** প্রান্তবিন্দু ±√a অন্তর্ভুক্ত।
- **গ:** ঋণাত্মক মানও আছে।

> বর্গমূলের ভিতর ঋণাত্মক হতে পারবে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = √(16 − x²) ফাংশনের ডোমেনে কতটি পূর্ণসংখ্যা আছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7"},{"key":"b","text":"9"},{"key":"c","text":"8"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:AM1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 1) and not exists (select 1 from questions x where x.body = $j$f(x) = √(16 − x²) ফাংশনের ডোমেনে কতটি পূর্ণসংখ্যা আছে?$j$ and x.source_note = 'engine:AM1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$16 − x² ≥ 0 → −4 ≤ x ≤ 4।
পূর্ণসংখ্যা = 9টি।

অন্যগুলো কেন নয়:
- **ক:** প্রান্তবিন্দু ±√a অন্তর্ভুক্ত।
- **গ:** শূন্যও অন্তর্ভুক্ত।
- **ঘ:** ঋণাত্মক মানও আছে।

> বর্গমূলের ভিতর ঋণাত্মক হতে পারবে না।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.8.4.t001', pg_temp.tid('hmath1', 8, 4), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM1.8.4.t001","topic":4,"level":3,"vars":{"a":{"set":[2,3,5]},"b":{"set":[4,8,27]}},"variants":[{"stems":["{a} ভিত্তিতে x এর লগারিদম 2 এবং {b} ভিত্তিতে y এর লগারিদম 1/3 হলে x + y এর মান কত?"],"answer":"a*a + b^(1/3)","format":"r2","positive":true,"distractors":[{"expr":"2*a + b/3","why":"logₐx = 2 → x = a²।"},{"expr":"a*a + b/3","why":"y = b^(1/3)।"},{"expr":"a^0.5 + b^3","why":"সূচক ও লগ উল্টে গেছে।"}],"solution":["x = {a}² = {=a*a|int}, y = {b}^(1/3) ≈ {=b^(1/3)|r2}।","x + y ≈ {=a*a + b^(1/3)|r2}।"]}],"concept":["logₐx = n ⇔ x = aⁿ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 ভিত্তিতে x এর লগারিদম 2 এবং 27 ভিত্তিতে y এর লগারিদম 1/3 হলে x + y এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"34"},{"key":"b","text":"19685.24"},{"key":"c","text":"28"},{"key":"d","text":"19"}]$j$::jsonb, 'engine:AM1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 4) and not exists (select 1 from questions x where x.body = $j$5 ভিত্তিতে x এর লগারিদম 2 এবং 27 ভিত্তিতে y এর লগারিদম 1/3 হলে x + y এর মান কত?$j$ and x.source_note = 'engine:AM1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$x = 5² = 25, y = 27^(1/3) ≈ 3।
x + y ≈ 28।

অন্যগুলো কেন নয়:
- **ক:** y = b^(1/3)।
- **খ:** সূচক ও লগ উল্টে গেছে।
- **ঘ:** logₐx = 2 → x = a²।

> logₐx = n ⇔ x = aⁿ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 ভিত্তিতে x এর লগারিদম 2 এবং 4 ভিত্তিতে y এর লগারিদম 1/3 হলে x + y এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5.33"},{"key":"b","text":"11.17"},{"key":"c","text":"65.41"},{"key":"d","text":"5.59"}]$j$::jsonb, 'engine:AM1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 4) and not exists (select 1 from questions x where x.body = $j$2 ভিত্তিতে x এর লগারিদম 2 এবং 4 ভিত্তিতে y এর লগারিদম 1/3 হলে x + y এর মান কত?$j$ and x.source_note = 'engine:AM1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$x = 2² = 4, y = 4^(1/3) ≈ 1.59।
x + y ≈ 5.59।

অন্যগুলো কেন নয়:
- **ক:** logₐx = 2 → x = a²।
- **খ:** A common slip value — recheck each step.
- **গ:** সূচক ও লগ উল্টে গেছে।

> logₐx = n ⇔ x = aⁿ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 ভিত্তিতে x এর লগারিদম 2 এবং 8 ভিত্তিতে y এর লগারিদম 1/3 হলে x + y এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"514.24"},{"key":"b","text":"12.67"},{"key":"c","text":"27.67"},{"key":"d","text":"27"}]$j$::jsonb, 'engine:AM1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 4) and not exists (select 1 from questions x where x.body = $j$5 ভিত্তিতে x এর লগারিদম 2 এবং 8 ভিত্তিতে y এর লগারিদম 1/3 হলে x + y এর মান কত?$j$ and x.source_note = 'engine:AM1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$x = 5² = 25, y = 8^(1/3) ≈ 2।
x + y ≈ 27।

অন্যগুলো কেন নয়:
- **ক:** সূচক ও লগ উল্টে গেছে।
- **খ:** logₐx = 2 → x = a²।
- **গ:** y = b^(1/3)।

> logₐx = n ⇔ x = aⁿ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 ভিত্তিতে x এর লগারিদম 2 এবং 27 ভিত্তিতে y এর লগারিদম 1/3 হলে x + y এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"19685.24"},{"key":"b","text":"34"},{"key":"c","text":"28"},{"key":"d","text":"19"}]$j$::jsonb, 'engine:AM1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 4) and not exists (select 1 from questions x where x.body = $j$5 ভিত্তিতে x এর লগারিদম 2 এবং 27 ভিত্তিতে y এর লগারিদম 1/3 হলে x + y এর মান কত?$j$ and x.source_note = 'engine:AM1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$x = 5² = 25, y = 27^(1/3) ≈ 3।
x + y ≈ 28।

অন্যগুলো কেন নয়:
- **ক:** সূচক ও লগ উল্টে গেছে।
- **খ:** y = b^(1/3)।
- **ঘ:** logₐx = 2 → x = a²।

> logₐx = n ⇔ x = aⁿ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 ভিত্তিতে x এর লগারিদম 2 এবং 8 ভিত্তিতে y এর লগারিদম 1/3 হলে x + y এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6"},{"key":"b","text":"513.41"},{"key":"c","text":"12"},{"key":"d","text":"6.67"}]$j$::jsonb, 'engine:AM1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 4) and not exists (select 1 from questions x where x.body = $j$2 ভিত্তিতে x এর লগারিদম 2 এবং 8 ভিত্তিতে y এর লগারিদম 1/3 হলে x + y এর মান কত?$j$ and x.source_note = 'engine:AM1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$x = 2² = 4, y = 8^(1/3) ≈ 2।
x + y ≈ 6।

অন্যগুলো কেন নয়:
- **খ:** সূচক ও লগ উল্টে গেছে।
- **গ:** A common slip value — recheck each step.
- **ঘ:** logₐx = 2 → x = a²।

> logₐx = n ⇔ x = aⁿ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 ভিত্তিতে x এর লগারিদম 2 এবং 27 ভিত্তিতে y এর লগারিদম 1/3 হলে x + y এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"19"},{"key":"b","text":"34"},{"key":"c","text":"19685.24"},{"key":"d","text":"28"}]$j$::jsonb, 'engine:AM1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 4) and not exists (select 1 from questions x where x.body = $j$5 ভিত্তিতে x এর লগারিদম 2 এবং 27 ভিত্তিতে y এর লগারিদম 1/3 হলে x + y এর মান কত?$j$ and x.source_note = 'engine:AM1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$x = 5² = 25, y = 27^(1/3) ≈ 3।
x + y ≈ 28।

অন্যগুলো কেন নয়:
- **ক:** logₐx = 2 → x = a²।
- **খ:** y = b^(1/3)।
- **গ:** সূচক ও লগ উল্টে গেছে।

> logₐx = n ⇔ x = aⁿ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 ভিত্তিতে x এর লগারিদম 2 এবং 27 ভিত্তিতে y এর লগারিদম 1/3 হলে x + y এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"19685.24"},{"key":"b","text":"19"},{"key":"c","text":"34"},{"key":"d","text":"28"}]$j$::jsonb, 'engine:AM1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 4) and not exists (select 1 from questions x where x.body = $j$5 ভিত্তিতে x এর লগারিদম 2 এবং 27 ভিত্তিতে y এর লগারিদম 1/3 হলে x + y এর মান কত?$j$ and x.source_note = 'engine:AM1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$x = 5² = 25, y = 27^(1/3) ≈ 3।
x + y ≈ 28।

অন্যগুলো কেন নয়:
- **ক:** সূচক ও লগ উল্টে গেছে।
- **খ:** logₐx = 2 → x = a²।
- **গ:** y = b^(1/3)।

> logₐx = n ⇔ x = aⁿ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 ভিত্তিতে x এর লগারিদম 2 এবং 8 ভিত্তিতে y এর লগারিদম 1/3 হলে x + y এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"12.67"},{"key":"b","text":"514.24"},{"key":"c","text":"27.67"},{"key":"d","text":"27"}]$j$::jsonb, 'engine:AM1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 4) and not exists (select 1 from questions x where x.body = $j$5 ভিত্তিতে x এর লগারিদম 2 এবং 8 ভিত্তিতে y এর লগারিদম 1/3 হলে x + y এর মান কত?$j$ and x.source_note = 'engine:AM1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$x = 5² = 25, y = 8^(1/3) ≈ 2।
x + y ≈ 27।

অন্যগুলো কেন নয়:
- **ক:** logₐx = 2 → x = a²।
- **খ:** সূচক ও লগ উল্টে গেছে।
- **গ:** y = b^(1/3)।

> logₐx = n ⇔ x = aⁿ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 ভিত্তিতে x এর লগারিদম 2 এবং 4 ভিত্তিতে y এর লগারিদম 1/3 হলে x + y এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"11.33"},{"key":"b","text":"66.24"},{"key":"c","text":"26.59"},{"key":"d","text":"26.33"}]$j$::jsonb, 'engine:AM1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 4) and not exists (select 1 from questions x where x.body = $j$5 ভিত্তিতে x এর লগারিদম 2 এবং 4 ভিত্তিতে y এর লগারিদম 1/3 হলে x + y এর মান কত?$j$ and x.source_note = 'engine:AM1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$x = 5² = 25, y = 4^(1/3) ≈ 1.59।
x + y ≈ 26.59।

অন্যগুলো কেন নয়:
- **ক:** logₐx = 2 → x = a²।
- **খ:** সূচক ও লগ উল্টে গেছে।
- **ঘ:** y = b^(1/3)।

> logₐx = n ⇔ x = aⁿ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 ভিত্তিতে x এর লগারিদম 2 এবং 27 ভিত্তিতে y এর লগারিদম 1/3 হলে x + y এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"19"},{"key":"b","text":"19685.24"},{"key":"c","text":"28"},{"key":"d","text":"34"}]$j$::jsonb, 'engine:AM1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 4) and not exists (select 1 from questions x where x.body = $j$5 ভিত্তিতে x এর লগারিদম 2 এবং 27 ভিত্তিতে y এর লগারিদম 1/3 হলে x + y এর মান কত?$j$ and x.source_note = 'engine:AM1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$x = 5² = 25, y = 27^(1/3) ≈ 3।
x + y ≈ 28।

অন্যগুলো কেন নয়:
- **ক:** logₐx = 2 → x = a²।
- **খ:** সূচক ও লগ উল্টে গেছে।
- **ঘ:** y = b^(1/3)।

> logₐx = n ⇔ x = aⁿ।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.9.1.t001', pg_temp.tid('hmath1', 9, 1), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM1.9.1.t001","topic":1,"level":3,"vars":{"a":{"set":[2,3,5,7]},"b":{"set":[3,4,6]}},"variants":[{"stems":["$\\lim_{x \\to 0} \\dfrac{\\sin {a}x}{\\tan {b}x}$ এর মান কত?"],"answer":"a/b","format":"exact","positive":true,"distractors":[{"expr":"b/a","why":"উল্টে গেছে।"},{"expr":"1","why":"a ও b সমান নয়।"},{"expr":"a*b","why":"অনুপাত, গুণফল নয়।"}],"solution":["sin ax ≈ ax, tan bx ≈ bx (x → 0)।","সীমা = {a}/{b}।"]}],"concept":["lim sin x / x = 1 — মূল কৌশল।"],"constraints":["a != b"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\lim_{x \to 0} \dfrac{\sin 7x}{\tan 4x}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1"},{"key":"b","text":"28"},{"key":"c","text":"$\\frac{4}{7}$"},{"key":"d","text":"$\\frac{7}{4}$"}]$j$::jsonb, 'engine:AM1.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 1) and not exists (select 1 from questions x where x.body = $j$$\lim_{x \to 0} \dfrac{\sin 7x}{\tan 4x}$ এর মান কত?$j$ and x.source_note = 'engine:AM1.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$sin ax ≈ ax, tan bx ≈ bx (x → 0)।
সীমা = 7/4।

অন্যগুলো কেন নয়:
- **ক:** a ও b সমান নয়।
- **খ:** অনুপাত, গুণফল নয়।
- **গ:** উল্টে গেছে।

> lim sin x / x = 1 — মূল কৌশল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\lim_{x \to 0} \dfrac{\sin 7x}{\tan 6x}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"42"},{"key":"b","text":"1"},{"key":"c","text":"$\\frac{6}{7}$"},{"key":"d","text":"$\\frac{7}{6}$"}]$j$::jsonb, 'engine:AM1.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 1) and not exists (select 1 from questions x where x.body = $j$$\lim_{x \to 0} \dfrac{\sin 7x}{\tan 6x}$ এর মান কত?$j$ and x.source_note = 'engine:AM1.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$sin ax ≈ ax, tan bx ≈ bx (x → 0)।
সীমা = 7/6।

অন্যগুলো কেন নয়:
- **ক:** অনুপাত, গুণফল নয়।
- **খ:** a ও b সমান নয়।
- **গ:** উল্টে গেছে।

> lim sin x / x = 1 — মূল কৌশল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\lim_{x \to 0} \dfrac{\sin 2x}{\tan 6x}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{1}{3}$"},{"key":"b","text":"1"},{"key":"c","text":"3"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:AM1.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 1) and not exists (select 1 from questions x where x.body = $j$$\lim_{x \to 0} \dfrac{\sin 2x}{\tan 6x}$ এর মান কত?$j$ and x.source_note = 'engine:AM1.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$sin ax ≈ ax, tan bx ≈ bx (x → 0)।
সীমা = 2/6।

অন্যগুলো কেন নয়:
- **খ:** a ও b সমান নয়।
- **গ:** উল্টে গেছে।
- **ঘ:** অনুপাত, গুণফল নয়।

> lim sin x / x = 1 — মূল কৌশল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\lim_{x \to 0} \dfrac{\sin 2x}{\tan 6x}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{1}{3}$"},{"key":"b","text":"1"},{"key":"c","text":"12"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:AM1.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 1) and not exists (select 1 from questions x where x.body = $j$$\lim_{x \to 0} \dfrac{\sin 2x}{\tan 6x}$ এর মান কত?$j$ and x.source_note = 'engine:AM1.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$sin ax ≈ ax, tan bx ≈ bx (x → 0)।
সীমা = 2/6।

অন্যগুলো কেন নয়:
- **খ:** a ও b সমান নয়।
- **গ:** অনুপাত, গুণফল নয়।
- **ঘ:** উল্টে গেছে।

> lim sin x / x = 1 — মূল কৌশল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\lim_{x \to 0} \dfrac{\sin 7x}{\tan 4x}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{7}{4}$"},{"key":"b","text":"28"},{"key":"c","text":"$\\frac{4}{7}$"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:AM1.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 1) and not exists (select 1 from questions x where x.body = $j$$\lim_{x \to 0} \dfrac{\sin 7x}{\tan 4x}$ এর মান কত?$j$ and x.source_note = 'engine:AM1.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$sin ax ≈ ax, tan bx ≈ bx (x → 0)।
সীমা = 7/4।

অন্যগুলো কেন নয়:
- **খ:** অনুপাত, গুণফল নয়।
- **গ:** উল্টে গেছে।
- **ঘ:** a ও b সমান নয়।

> lim sin x / x = 1 — মূল কৌশল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\lim_{x \to 0} \dfrac{\sin 3x}{\tan 4x}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"12"},{"key":"b","text":"1"},{"key":"c","text":"$\\frac{3}{4}$"},{"key":"d","text":"$\\frac{4}{3}$"}]$j$::jsonb, 'engine:AM1.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 1) and not exists (select 1 from questions x where x.body = $j$$\lim_{x \to 0} \dfrac{\sin 3x}{\tan 4x}$ এর মান কত?$j$ and x.source_note = 'engine:AM1.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sin ax ≈ ax, tan bx ≈ bx (x → 0)।
সীমা = 3/4।

অন্যগুলো কেন নয়:
- **ক:** অনুপাত, গুণফল নয়।
- **খ:** a ও b সমান নয়।
- **ঘ:** উল্টে গেছে।

> lim sin x / x = 1 — মূল কৌশল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\lim_{x \to 0} \dfrac{\sin 5x}{\tan 3x}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{3}{5}$"},{"key":"b","text":"$\\frac{5}{3}$"},{"key":"c","text":"15"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:AM1.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 1) and not exists (select 1 from questions x where x.body = $j$$\lim_{x \to 0} \dfrac{\sin 5x}{\tan 3x}$ এর মান কত?$j$ and x.source_note = 'engine:AM1.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$sin ax ≈ ax, tan bx ≈ bx (x → 0)।
সীমা = 5/3।

অন্যগুলো কেন নয়:
- **ক:** উল্টে গেছে।
- **গ:** অনুপাত, গুণফল নয়।
- **ঘ:** a ও b সমান নয়।

> lim sin x / x = 1 — মূল কৌশল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\lim_{x \to 0} \dfrac{\sin 3x}{\tan 6x}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{1}{2}$"},{"key":"b","text":"1"},{"key":"c","text":"2"},{"key":"d","text":"18"}]$j$::jsonb, 'engine:AM1.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 1) and not exists (select 1 from questions x where x.body = $j$$\lim_{x \to 0} \dfrac{\sin 3x}{\tan 6x}$ এর মান কত?$j$ and x.source_note = 'engine:AM1.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$sin ax ≈ ax, tan bx ≈ bx (x → 0)।
সীমা = 3/6।

অন্যগুলো কেন নয়:
- **খ:** a ও b সমান নয়।
- **গ:** উল্টে গেছে।
- **ঘ:** অনুপাত, গুণফল নয়।

> lim sin x / x = 1 — মূল কৌশল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\lim_{x \to 0} \dfrac{\sin 2x}{\tan 3x}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1"},{"key":"b","text":"6"},{"key":"c","text":"$\\frac{2}{3}$"},{"key":"d","text":"$\\frac{3}{2}$"}]$j$::jsonb, 'engine:AM1.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 1) and not exists (select 1 from questions x where x.body = $j$$\lim_{x \to 0} \dfrac{\sin 2x}{\tan 3x}$ এর মান কত?$j$ and x.source_note = 'engine:AM1.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sin ax ≈ ax, tan bx ≈ bx (x → 0)।
সীমা = 2/3।

অন্যগুলো কেন নয়:
- **ক:** a ও b সমান নয়।
- **খ:** অনুপাত, গুণফল নয়।
- **ঘ:** উল্টে গেছে।

> lim sin x / x = 1 — মূল কৌশল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\lim_{x \to 0} \dfrac{\sin 7x}{\tan 6x}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{6}{7}$"},{"key":"b","text":"42"},{"key":"c","text":"$\\frac{7}{6}$"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:AM1.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 1) and not exists (select 1 from questions x where x.body = $j$$\lim_{x \to 0} \dfrac{\sin 7x}{\tan 6x}$ এর মান কত?$j$ and x.source_note = 'engine:AM1.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sin ax ≈ ax, tan bx ≈ bx (x → 0)।
সীমা = 7/6।

অন্যগুলো কেন নয়:
- **ক:** উল্টে গেছে।
- **খ:** অনুপাত, গুণফল নয়।
- **ঘ:** a ও b সমান নয়।

> lim sin x / x = 1 — মূল কৌশল।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.9.1.t002', pg_temp.tid('hmath1', 9, 1), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM1.9.1.t002","topic":1,"level":3,"vars":{"n":{"set":[3,4,5]},"a":{"set":[2,3]}},"variants":[{"stems":["$\\lim_{x \\to {a}} \\dfrac{x^{n} - {=a^n|int}}{x - {a}}$ এর মান কত? (n = {n})"],"answer":"n*a^(n - 1)","format":"int","positive":true,"distractors":[{"expr":"a^(n - 1)","why":"সূত্রে n গুণ।"},{"expr":"n*a^n","why":"ঘাত n − 1।"},{"expr":"(n - 1)*a^(n - 1)","why":"lim (xⁿ − aⁿ)/(x − a) = naⁿ⁻¹।"}],"solution":["lim (xⁿ − aⁿ)/(x − a) = n·aⁿ⁻¹।","= {n} × {a} এর ঘাত {=n-1|int} = {=n*a^(n - 1)|int}।"]}],"concept":["এটা আসলে xⁿ এর অন্তরজ x = a বিন্দুতে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\lim_{x \to 3} \dfrac{x^{n} - 27}{x - 3}$ এর মান কত? (n = 3)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"9"},{"key":"b","text":"18"},{"key":"c","text":"27"},{"key":"d","text":"81"}]$j$::jsonb, 'engine:AM1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 1) and not exists (select 1 from questions x where x.body = $j$$\lim_{x \to 3} \dfrac{x^{n} - 27}{x - 3}$ এর মান কত? (n = 3)$j$ and x.source_note = 'engine:AM1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$lim (xⁿ − aⁿ)/(x − a) = n·aⁿ⁻¹।
= 3 × 3 এর ঘাত 2 = 27।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে n গুণ।
- **খ:** lim (xⁿ − aⁿ)/(x − a) = naⁿ⁻¹।
- **ঘ:** ঘাত n − 1।

> এটা আসলে xⁿ এর অন্তরজ x = a বিন্দুতে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\lim_{x \to 3} \dfrac{x^{n} - 243}{x - 3}$ এর মান কত? (n = 5)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"81"},{"key":"b","text":"1215"},{"key":"c","text":"405"},{"key":"d","text":"324"}]$j$::jsonb, 'engine:AM1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 1) and not exists (select 1 from questions x where x.body = $j$$\lim_{x \to 3} \dfrac{x^{n} - 243}{x - 3}$ এর মান কত? (n = 5)$j$ and x.source_note = 'engine:AM1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$lim (xⁿ − aⁿ)/(x − a) = n·aⁿ⁻¹।
= 5 × 3 এর ঘাত 4 = 405।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে n গুণ।
- **খ:** ঘাত n − 1।
- **ঘ:** lim (xⁿ − aⁿ)/(x − a) = naⁿ⁻¹।

> এটা আসলে xⁿ এর অন্তরজ x = a বিন্দুতে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\lim_{x \to 3} \dfrac{x^{n} - 243}{x - 3}$ এর মান কত? (n = 5)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"405"},{"key":"b","text":"81"},{"key":"c","text":"1215"},{"key":"d","text":"324"}]$j$::jsonb, 'engine:AM1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 1) and not exists (select 1 from questions x where x.body = $j$$\lim_{x \to 3} \dfrac{x^{n} - 243}{x - 3}$ এর মান কত? (n = 5)$j$ and x.source_note = 'engine:AM1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$lim (xⁿ − aⁿ)/(x − a) = n·aⁿ⁻¹।
= 5 × 3 এর ঘাত 4 = 405।

অন্যগুলো কেন নয়:
- **খ:** সূত্রে n গুণ।
- **গ:** ঘাত n − 1।
- **ঘ:** lim (xⁿ − aⁿ)/(x − a) = naⁿ⁻¹।

> এটা আসলে xⁿ এর অন্তরজ x = a বিন্দুতে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\lim_{x \to 3} \dfrac{x^{n} - 81}{x - 3}$ এর মান কত? (n = 4)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"27"},{"key":"b","text":"108"},{"key":"c","text":"324"},{"key":"d","text":"81"}]$j$::jsonb, 'engine:AM1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 1) and not exists (select 1 from questions x where x.body = $j$$\lim_{x \to 3} \dfrac{x^{n} - 81}{x - 3}$ এর মান কত? (n = 4)$j$ and x.source_note = 'engine:AM1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$lim (xⁿ − aⁿ)/(x − a) = n·aⁿ⁻¹।
= 4 × 3 এর ঘাত 3 = 108।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে n গুণ।
- **গ:** ঘাত n − 1।
- **ঘ:** lim (xⁿ − aⁿ)/(x − a) = naⁿ⁻¹।

> এটা আসলে xⁿ এর অন্তরজ x = a বিন্দুতে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\lim_{x \to 2} \dfrac{x^{n} - 8}{x - 2}$ এর মান কত? (n = 3)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"24"},{"key":"b","text":"12"},{"key":"c","text":"4"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:AM1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 1) and not exists (select 1 from questions x where x.body = $j$$\lim_{x \to 2} \dfrac{x^{n} - 8}{x - 2}$ এর মান কত? (n = 3)$j$ and x.source_note = 'engine:AM1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$lim (xⁿ − aⁿ)/(x − a) = n·aⁿ⁻¹।
= 3 × 2 এর ঘাত 2 = 12।

অন্যগুলো কেন নয়:
- **ক:** ঘাত n − 1।
- **গ:** সূত্রে n গুণ।
- **ঘ:** lim (xⁿ − aⁿ)/(x − a) = naⁿ⁻¹।

> এটা আসলে xⁿ এর অন্তরজ x = a বিন্দুতে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\lim_{x \to 3} \dfrac{x^{n} - 27}{x - 3}$ এর মান কত? (n = 3)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"81"},{"key":"b","text":"9"},{"key":"c","text":"18"},{"key":"d","text":"27"}]$j$::jsonb, 'engine:AM1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 1) and not exists (select 1 from questions x where x.body = $j$$\lim_{x \to 3} \dfrac{x^{n} - 27}{x - 3}$ এর মান কত? (n = 3)$j$ and x.source_note = 'engine:AM1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$lim (xⁿ − aⁿ)/(x − a) = n·aⁿ⁻¹।
= 3 × 3 এর ঘাত 2 = 27।

অন্যগুলো কেন নয়:
- **ক:** ঘাত n − 1।
- **খ:** সূত্রে n গুণ।
- **গ:** lim (xⁿ − aⁿ)/(x − a) = naⁿ⁻¹।

> এটা আসলে xⁿ এর অন্তরজ x = a বিন্দুতে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\lim_{x \to 2} \dfrac{x^{n} - 16}{x - 2}$ এর মান কত? (n = 4)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"32"},{"key":"b","text":"24"},{"key":"c","text":"8"},{"key":"d","text":"64"}]$j$::jsonb, 'engine:AM1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 1) and not exists (select 1 from questions x where x.body = $j$$\lim_{x \to 2} \dfrac{x^{n} - 16}{x - 2}$ এর মান কত? (n = 4)$j$ and x.source_note = 'engine:AM1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$lim (xⁿ − aⁿ)/(x − a) = n·aⁿ⁻¹।
= 4 × 2 এর ঘাত 3 = 32।

অন্যগুলো কেন নয়:
- **খ:** lim (xⁿ − aⁿ)/(x − a) = naⁿ⁻¹।
- **গ:** সূত্রে n গুণ।
- **ঘ:** ঘাত n − 1।

> এটা আসলে xⁿ এর অন্তরজ x = a বিন্দুতে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\lim_{x \to 3} \dfrac{x^{n} - 81}{x - 3}$ এর মান কত? (n = 4)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"108"},{"key":"b","text":"81"},{"key":"c","text":"324"},{"key":"d","text":"27"}]$j$::jsonb, 'engine:AM1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 1) and not exists (select 1 from questions x where x.body = $j$$\lim_{x \to 3} \dfrac{x^{n} - 81}{x - 3}$ এর মান কত? (n = 4)$j$ and x.source_note = 'engine:AM1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$lim (xⁿ − aⁿ)/(x − a) = n·aⁿ⁻¹।
= 4 × 3 এর ঘাত 3 = 108।

অন্যগুলো কেন নয়:
- **খ:** lim (xⁿ − aⁿ)/(x − a) = naⁿ⁻¹।
- **গ:** ঘাত n − 1।
- **ঘ:** সূত্রে n গুণ।

> এটা আসলে xⁿ এর অন্তরজ x = a বিন্দুতে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\lim_{x \to 3} \dfrac{x^{n} - 81}{x - 3}$ এর মান কত? (n = 4)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"108"},{"key":"b","text":"27"},{"key":"c","text":"81"},{"key":"d","text":"324"}]$j$::jsonb, 'engine:AM1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 1) and not exists (select 1 from questions x where x.body = $j$$\lim_{x \to 3} \dfrac{x^{n} - 81}{x - 3}$ এর মান কত? (n = 4)$j$ and x.source_note = 'engine:AM1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$lim (xⁿ − aⁿ)/(x − a) = n·aⁿ⁻¹।
= 4 × 3 এর ঘাত 3 = 108।

অন্যগুলো কেন নয়:
- **খ:** সূত্রে n গুণ।
- **গ:** lim (xⁿ − aⁿ)/(x − a) = naⁿ⁻¹।
- **ঘ:** ঘাত n − 1।

> এটা আসলে xⁿ এর অন্তরজ x = a বিন্দুতে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\lim_{x \to 3} \dfrac{x^{n} - 27}{x - 3}$ এর মান কত? (n = 3)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"27"},{"key":"b","text":"81"},{"key":"c","text":"18"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:AM1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 1) and not exists (select 1 from questions x where x.body = $j$$\lim_{x \to 3} \dfrac{x^{n} - 27}{x - 3}$ এর মান কত? (n = 3)$j$ and x.source_note = 'engine:AM1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$lim (xⁿ − aⁿ)/(x − a) = n·aⁿ⁻¹।
= 3 × 3 এর ঘাত 2 = 27।

অন্যগুলো কেন নয়:
- **খ:** ঘাত n − 1।
- **গ:** lim (xⁿ − aⁿ)/(x − a) = naⁿ⁻¹।
- **ঘ:** সূত্রে n গুণ।

> এটা আসলে xⁿ এর অন্তরজ x = a বিন্দুতে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.9.3.t001', pg_temp.tid('hmath1', 9, 3), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM1.9.3.t001","topic":3,"level":3,"vars":{"a":{"set":[2,3]},"b":{"set":[1,5]},"x":{"set":[1,2]}},"variants":[{"stems":["y = (x² + {a})(x³ − {b}) হলে x = {x} বিন্দুতে dy/dx এর মান কত?"],"answer":"2*x*(x^3 - b) + (x*x + a)*3*x*x","format":"int","positive":false,"distractors":[{"expr":"2*x*3*x*x","why":"গুণফলের অন্তরজ = u'v + uv'।"},{"expr":"2*x*(x^3 - b)","why":"দ্বিতীয় পদ বাদ পড়েছে।"},{"expr":"(x*x + a)*3*x*x","why":"প্রথম পদ বাদ পড়েছে।"}],"solution":["dy/dx = 2x(x³ − {b}) + (x² + {a})·3x²।","x = {x}: {=2*x*(x^3 - b)|int} + {=(x*x + a)*3*x*x|int} = {=2*x*(x^3 - b) + (x*x + a)*3*x*x|int}।"]}],"concept":["গুণফলের নিয়ম: (uv)' = u'v + uv'।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = (x² + 3)(x³ − 5) হলে x = 1 বিন্দুতে dy/dx এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"12"},{"key":"b","text":"6"},{"key":"c","text":"4"},{"key":"d","text":"−8"}]$j$::jsonb, 'engine:AM1.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 3) and not exists (select 1 from questions x where x.body = $j$y = (x² + 3)(x³ − 5) হলে x = 1 বিন্দুতে dy/dx এর মান কত?$j$ and x.source_note = 'engine:AM1.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$dy/dx = 2x(x³ − 5) + (x² + 3)·3x²।
x = 1: −8 + 12 = 4।

অন্যগুলো কেন নয়:
- **ক:** প্রথম পদ বাদ পড়েছে।
- **খ:** গুণফলের অন্তরজ = u'v + uv'।
- **ঘ:** দ্বিতীয় পদ বাদ পড়েছে।

> গুণফলের নিয়ম: (uv)' = u'v + uv'।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = (x² + 2)(x³ − 1) হলে x = 2 বিন্দুতে dy/dx এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"48"},{"key":"b","text":"72"},{"key":"c","text":"28"},{"key":"d","text":"100"}]$j$::jsonb, 'engine:AM1.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 3) and not exists (select 1 from questions x where x.body = $j$y = (x² + 2)(x³ − 1) হলে x = 2 বিন্দুতে dy/dx এর মান কত?$j$ and x.source_note = 'engine:AM1.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$dy/dx = 2x(x³ − 1) + (x² + 2)·3x²।
x = 2: 28 + 72 = 100।

অন্যগুলো কেন নয়:
- **ক:** গুণফলের অন্তরজ = u'v + uv'।
- **খ:** প্রথম পদ বাদ পড়েছে।
- **গ:** দ্বিতীয় পদ বাদ পড়েছে।

> গুণফলের নিয়ম: (uv)' = u'v + uv'।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = (x² + 3)(x³ − 1) হলে x = 1 বিন্দুতে dy/dx এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"24"},{"key":"b","text":"0"},{"key":"c","text":"6"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:AM1.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 3) and not exists (select 1 from questions x where x.body = $j$y = (x² + 3)(x³ − 1) হলে x = 1 বিন্দুতে dy/dx এর মান কত?$j$ and x.source_note = 'engine:AM1.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$dy/dx = 2x(x³ − 1) + (x² + 3)·3x²।
x = 1: 0 + 12 = 12।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** দ্বিতীয় পদ বাদ পড়েছে।
- **গ:** গুণফলের অন্তরজ = u'v + uv'।

> গুণফলের নিয়ম: (uv)' = u'v + uv'।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = (x² + 3)(x³ − 1) হলে x = 2 বিন্দুতে dy/dx এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"84"},{"key":"b","text":"112"},{"key":"c","text":"48"},{"key":"d","text":"28"}]$j$::jsonb, 'engine:AM1.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 3) and not exists (select 1 from questions x where x.body = $j$y = (x² + 3)(x³ − 1) হলে x = 2 বিন্দুতে dy/dx এর মান কত?$j$ and x.source_note = 'engine:AM1.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$dy/dx = 2x(x³ − 1) + (x² + 3)·3x²।
x = 2: 28 + 84 = 112।

অন্যগুলো কেন নয়:
- **ক:** প্রথম পদ বাদ পড়েছে।
- **গ:** গুণফলের অন্তরজ = u'v + uv'।
- **ঘ:** দ্বিতীয় পদ বাদ পড়েছে।

> গুণফলের নিয়ম: (uv)' = u'v + uv'।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = (x² + 3)(x³ − 5) হলে x = 2 বিন্দুতে dy/dx এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"48"},{"key":"b","text":"96"},{"key":"c","text":"12"},{"key":"d","text":"84"}]$j$::jsonb, 'engine:AM1.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 3) and not exists (select 1 from questions x where x.body = $j$y = (x² + 3)(x³ − 5) হলে x = 2 বিন্দুতে dy/dx এর মান কত?$j$ and x.source_note = 'engine:AM1.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$dy/dx = 2x(x³ − 5) + (x² + 3)·3x²।
x = 2: 12 + 84 = 96।

অন্যগুলো কেন নয়:
- **ক:** গুণফলের অন্তরজ = u'v + uv'।
- **গ:** দ্বিতীয় পদ বাদ পড়েছে।
- **ঘ:** প্রথম পদ বাদ পড়েছে।

> গুণফলের নিয়ম: (uv)' = u'v + uv'।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = (x² + 2)(x³ − 5) হলে x = 1 বিন্দুতে dy/dx এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1"},{"key":"b","text":"6"},{"key":"c","text":"9"},{"key":"d","text":"−8"}]$j$::jsonb, 'engine:AM1.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 3) and not exists (select 1 from questions x where x.body = $j$y = (x² + 2)(x³ − 5) হলে x = 1 বিন্দুতে dy/dx এর মান কত?$j$ and x.source_note = 'engine:AM1.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$dy/dx = 2x(x³ − 5) + (x² + 2)·3x²।
x = 1: −8 + 9 = 1।

অন্যগুলো কেন নয়:
- **খ:** গুণফলের অন্তরজ = u'v + uv'।
- **গ:** প্রথম পদ বাদ পড়েছে।
- **ঘ:** দ্বিতীয় পদ বাদ পড়েছে।

> গুণফলের নিয়ম: (uv)' = u'v + uv'।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = (x² + 3)(x³ − 1) হলে x = 2 বিন্দুতে dy/dx এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"84"},{"key":"b","text":"28"},{"key":"c","text":"112"},{"key":"d","text":"48"}]$j$::jsonb, 'engine:AM1.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 3) and not exists (select 1 from questions x where x.body = $j$y = (x² + 3)(x³ − 1) হলে x = 2 বিন্দুতে dy/dx এর মান কত?$j$ and x.source_note = 'engine:AM1.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$dy/dx = 2x(x³ − 1) + (x² + 3)·3x²।
x = 2: 28 + 84 = 112।

অন্যগুলো কেন নয়:
- **ক:** প্রথম পদ বাদ পড়েছে।
- **খ:** দ্বিতীয় পদ বাদ পড়েছে।
- **ঘ:** গুণফলের অন্তরজ = u'v + uv'।

> গুণফলের নিয়ম: (uv)' = u'v + uv'।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = (x² + 3)(x³ − 1) হলে x = 2 বিন্দুতে dy/dx এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"112"},{"key":"b","text":"28"},{"key":"c","text":"48"},{"key":"d","text":"84"}]$j$::jsonb, 'engine:AM1.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 3) and not exists (select 1 from questions x where x.body = $j$y = (x² + 3)(x³ − 1) হলে x = 2 বিন্দুতে dy/dx এর মান কত?$j$ and x.source_note = 'engine:AM1.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$dy/dx = 2x(x³ − 1) + (x² + 3)·3x²।
x = 2: 28 + 84 = 112।

অন্যগুলো কেন নয়:
- **খ:** দ্বিতীয় পদ বাদ পড়েছে।
- **গ:** গুণফলের অন্তরজ = u'v + uv'।
- **ঘ:** প্রথম পদ বাদ পড়েছে।

> গুণফলের নিয়ম: (uv)' = u'v + uv'।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = (x² + 2)(x³ − 1) হলে x = 1 বিন্দুতে dy/dx এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"18"},{"key":"b","text":"9"},{"key":"c","text":"0"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:AM1.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 3) and not exists (select 1 from questions x where x.body = $j$y = (x² + 2)(x³ − 1) হলে x = 1 বিন্দুতে dy/dx এর মান কত?$j$ and x.source_note = 'engine:AM1.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$dy/dx = 2x(x³ − 1) + (x² + 2)·3x²।
x = 1: 0 + 9 = 9।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** দ্বিতীয় পদ বাদ পড়েছে।
- **ঘ:** গুণফলের অন্তরজ = u'v + uv'।

> গুণফলের নিয়ম: (uv)' = u'v + uv'।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = (x² + 3)(x³ − 5) হলে x = 1 বিন্দুতে dy/dx এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−8"},{"key":"b","text":"4"},{"key":"c","text":"6"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:AM1.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 3) and not exists (select 1 from questions x where x.body = $j$y = (x² + 3)(x³ − 5) হলে x = 1 বিন্দুতে dy/dx এর মান কত?$j$ and x.source_note = 'engine:AM1.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$dy/dx = 2x(x³ − 5) + (x² + 3)·3x²।
x = 1: −8 + 12 = 4।

অন্যগুলো কেন নয়:
- **ক:** দ্বিতীয় পদ বাদ পড়েছে।
- **গ:** গুণফলের অন্তরজ = u'v + uv'।
- **ঘ:** প্রথম পদ বাদ পড়েছে।

> গুণফলের নিয়ম: (uv)' = u'v + uv'।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.9.6.t001', pg_temp.tid('hmath1', 9, 6), 'template', 4, 'admission', 'bn', $j${"kind":"template","id":"AM1.9.6.t001","topic":6,"level":4,"vars":{"a":{"set":[3,6,9]},"b":{"set":[9,24,45]}},"variants":[{"stems":["f(x) = x³ − {a}x² + {b}x এর স্থানীয় গুরুমান কোন x বিন্দুতে?"],"answer":"(2*a - sqrt(4*a*a - 12*b))/6","format":"r2","positive":true,"distractors":[{"expr":"(2*a + sqrt(4*a*a - 12*b))/6","why":"বড় মূলে লঘুমান (f'' > 0)।"},{"expr":"a/3","why":"এটা বিভক্তি বিন্দু।"},{"expr":"b/a","why":"f'(x) = 3x² − 2ax + b = 0 সমাধান করো।"}],"solution":["f'(x) = 3x² − {=2*a|int}x + {b} = 0 → x = [{=2*a|int} ± √({=4*a*a - 12*b|int})]/6।","f''(x) = 6x − {=2*a|int} < 0 ছোট মূলে → গুরুমান x ≈ {=(2*a - sqrt(4*a*a - 12*b))/6|r2}।"]}],"concept":["f' = 0 ও f'' < 0 হলে গুরুমান।"],"constraints":["4*a*a - 12*b > 0"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = x³ − 9x² + 9x এর স্থানীয় গুরুমান কোন x বিন্দুতে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.55"},{"key":"b","text":"3"},{"key":"c","text":"5.45"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:AM1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$f(x) = x³ − 9x² + 9x এর স্থানীয় গুরুমান কোন x বিন্দুতে?$j$ and x.source_note = 'engine:AM1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f'(x) = 3x² − 18x + 9 = 0 → x = [18 ± √(216)]/6।
f''(x) = 6x − 18 < 0 ছোট মূলে → গুরুমান x ≈ 0.55।

অন্যগুলো কেন নয়:
- **খ:** এটা বিভক্তি বিন্দু।
- **গ:** বড় মূলে লঘুমান (f'' > 0)।
- **ঘ:** f'(x) = 3x² − 2ax + b = 0 সমাধান করো।

> f' = 0 ও f'' < 0 হলে গুরুমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = x³ − 9x² + 24x এর স্থানীয় গুরুমান কোন x বিন্দুতে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"2"},{"key":"b","text":"2.67"},{"key":"c","text":"3"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:AM1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$f(x) = x³ − 9x² + 24x এর স্থানীয় গুরুমান কোন x বিন্দুতে?$j$ and x.source_note = 'engine:AM1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f'(x) = 3x² − 18x + 24 = 0 → x = [18 ± √(36)]/6।
f''(x) = 6x − 18 < 0 ছোট মূলে → গুরুমান x ≈ 2।

অন্যগুলো কেন নয়:
- **খ:** f'(x) = 3x² − 2ax + b = 0 সমাধান করো।
- **গ:** এটা বিভক্তি বিন্দু।
- **ঘ:** বড় মূলে লঘুমান (f'' > 0)।

> f' = 0 ও f'' < 0 হলে গুরুমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = x³ − 9x² + 24x এর স্থানীয় গুরুমান কোন x বিন্দুতে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"2"},{"key":"b","text":"3"},{"key":"c","text":"4"},{"key":"d","text":"2.67"}]$j$::jsonb, 'engine:AM1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$f(x) = x³ − 9x² + 24x এর স্থানীয় গুরুমান কোন x বিন্দুতে?$j$ and x.source_note = 'engine:AM1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f'(x) = 3x² − 18x + 24 = 0 → x = [18 ± √(36)]/6।
f''(x) = 6x − 18 < 0 ছোট মূলে → গুরুমান x ≈ 2।

অন্যগুলো কেন নয়:
- **খ:** এটা বিভক্তি বিন্দু।
- **গ:** বড় মূলে লঘুমান (f'' > 0)।
- **ঘ:** f'(x) = 3x² − 2ax + b = 0 সমাধান করো।

> f' = 0 ও f'' < 0 হলে গুরুমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = x³ − 9x² + 9x এর স্থানীয় গুরুমান কোন x বিন্দুতে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.55"},{"key":"b","text":"5.45"},{"key":"c","text":"3"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:AM1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$f(x) = x³ − 9x² + 9x এর স্থানীয় গুরুমান কোন x বিন্দুতে?$j$ and x.source_note = 'engine:AM1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f'(x) = 3x² − 18x + 9 = 0 → x = [18 ± √(216)]/6।
f''(x) = 6x − 18 < 0 ছোট মূলে → গুরুমান x ≈ 0.55।

অন্যগুলো কেন নয়:
- **খ:** বড় মূলে লঘুমান (f'' > 0)।
- **গ:** এটা বিভক্তি বিন্দু।
- **ঘ:** f'(x) = 3x² − 2ax + b = 0 সমাধান করো।

> f' = 0 ও f'' < 0 হলে গুরুমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = x³ − 9x² + 9x এর স্থানীয় গুরুমান কোন x বিন্দুতে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"1"},{"key":"b","text":"3"},{"key":"c","text":"0.55"},{"key":"d","text":"5.45"}]$j$::jsonb, 'engine:AM1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$f(x) = x³ − 9x² + 9x এর স্থানীয় গুরুমান কোন x বিন্দুতে?$j$ and x.source_note = 'engine:AM1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$f'(x) = 3x² − 18x + 9 = 0 → x = [18 ± √(216)]/6।
f''(x) = 6x − 18 < 0 ছোট মূলে → গুরুমান x ≈ 0.55।

অন্যগুলো কেন নয়:
- **ক:** f'(x) = 3x² − 2ax + b = 0 সমাধান করো।
- **খ:** এটা বিভক্তি বিন্দু।
- **ঘ:** বড় মূলে লঘুমান (f'' > 0)।

> f' = 0 ও f'' < 0 হলে গুরুমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = x³ − 6x² + 9x এর স্থানীয় গুরুমান কোন x বিন্দুতে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"3"},{"key":"b","text":"1"},{"key":"c","text":"2"},{"key":"d","text":"1.5"}]$j$::jsonb, 'engine:AM1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$f(x) = x³ − 6x² + 9x এর স্থানীয় গুরুমান কোন x বিন্দুতে?$j$ and x.source_note = 'engine:AM1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$f'(x) = 3x² − 12x + 9 = 0 → x = [12 ± √(36)]/6।
f''(x) = 6x − 12 < 0 ছোট মূলে → গুরুমান x ≈ 1।

অন্যগুলো কেন নয়:
- **ক:** বড় মূলে লঘুমান (f'' > 0)।
- **গ:** এটা বিভক্তি বিন্দু।
- **ঘ:** f'(x) = 3x² − 2ax + b = 0 সমাধান করো।

> f' = 0 ও f'' < 0 হলে গুরুমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = x³ − 9x² + 9x এর স্থানীয় গুরুমান কোন x বিন্দুতে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"5.45"},{"key":"b","text":"3"},{"key":"c","text":"1"},{"key":"d","text":"0.55"}]$j$::jsonb, 'engine:AM1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$f(x) = x³ − 9x² + 9x এর স্থানীয় গুরুমান কোন x বিন্দুতে?$j$ and x.source_note = 'engine:AM1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$f'(x) = 3x² − 18x + 9 = 0 → x = [18 ± √(216)]/6।
f''(x) = 6x − 18 < 0 ছোট মূলে → গুরুমান x ≈ 0.55।

অন্যগুলো কেন নয়:
- **ক:** বড় মূলে লঘুমান (f'' > 0)।
- **খ:** এটা বিভক্তি বিন্দু।
- **গ:** f'(x) = 3x² − 2ax + b = 0 সমাধান করো।

> f' = 0 ও f'' < 0 হলে গুরুমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = x³ − 9x² + 24x এর স্থানীয় গুরুমান কোন x বিন্দুতে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"2"},{"key":"b","text":"3"},{"key":"c","text":"2.67"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:AM1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$f(x) = x³ − 9x² + 24x এর স্থানীয় গুরুমান কোন x বিন্দুতে?$j$ and x.source_note = 'engine:AM1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f'(x) = 3x² − 18x + 24 = 0 → x = [18 ± √(36)]/6।
f''(x) = 6x − 18 < 0 ছোট মূলে → গুরুমান x ≈ 2।

অন্যগুলো কেন নয়:
- **খ:** এটা বিভক্তি বিন্দু।
- **গ:** f'(x) = 3x² − 2ax + b = 0 সমাধান করো।
- **ঘ:** বড় মূলে লঘুমান (f'' > 0)।

> f' = 0 ও f'' < 0 হলে গুরুমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = x³ − 9x² + 24x এর স্থানীয় গুরুমান কোন x বিন্দুতে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"4"},{"key":"b","text":"2"},{"key":"c","text":"3"},{"key":"d","text":"2.67"}]$j$::jsonb, 'engine:AM1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$f(x) = x³ − 9x² + 24x এর স্থানীয় গুরুমান কোন x বিন্দুতে?$j$ and x.source_note = 'engine:AM1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$f'(x) = 3x² − 18x + 24 = 0 → x = [18 ± √(36)]/6।
f''(x) = 6x − 18 < 0 ছোট মূলে → গুরুমান x ≈ 2।

অন্যগুলো কেন নয়:
- **ক:** বড় মূলে লঘুমান (f'' > 0)।
- **গ:** এটা বিভক্তি বিন্দু।
- **ঘ:** f'(x) = 3x² − 2ax + b = 0 সমাধান করো।

> f' = 0 ও f'' < 0 হলে গুরুমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = x³ − 9x² + 24x এর স্থানীয় গুরুমান কোন x বিন্দুতে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"4"},{"key":"b","text":"2"},{"key":"c","text":"2.67"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:AM1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$f(x) = x³ − 9x² + 24x এর স্থানীয় গুরুমান কোন x বিন্দুতে?$j$ and x.source_note = 'engine:AM1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$f'(x) = 3x² − 18x + 24 = 0 → x = [18 ± √(36)]/6।
f''(x) = 6x − 18 < 0 ছোট মূলে → গুরুমান x ≈ 2।

অন্যগুলো কেন নয়:
- **ক:** বড় মূলে লঘুমান (f'' > 0)।
- **গ:** f'(x) = 3x² − 2ax + b = 0 সমাধান করো।
- **ঘ:** এটা বিভক্তি বিন্দু।

> f' = 0 ও f'' < 0 হলে গুরুমান।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.9.6.t002', pg_temp.tid('hmath1', 9, 6), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM1.9.6.t002","topic":6,"level":3,"vars":{"x":{"set":[1,2,3]},"a":{"set":[2,3]},"b":{"set":[1,4]}},"variants":[{"stems":["y = {a}x² − {b}x + 1 বক্ররেখার x = {x} বিন্দুতে স্পর্শকের ঢাল কত?"],"answer":"2*a*x - b","format":"int","positive":false,"distractors":[{"expr":"a*x*x - b*x + 1","why":"এটা y এর মান।"},{"expr":"2*a*x + b","why":"চিহ্ন: −b।"},{"expr":"a*x - b","why":"x² এর অন্তরজ 2x।"}],"solution":["dy/dx = {=2*a|int}x − {b}।","x = {x}: ঢাল = {=2*a*x - b|int}।"]}],"concept":["স্পর্শকের ঢাল = ঐ বিন্দুতে অন্তরজ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = 3x² − 1x + 1 বক্ররেখার x = 3 বিন্দুতে স্পর্শকের ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"17"},{"key":"b","text":"19"},{"key":"c","text":"8"},{"key":"d","text":"25"}]$j$::jsonb, 'engine:AM1.9.6.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$y = 3x² − 1x + 1 বক্ররেখার x = 3 বিন্দুতে স্পর্শকের ঢাল কত?$j$ and x.source_note = 'engine:AM1.9.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$dy/dx = 6x − 1।
x = 3: ঢাল = 17।

অন্যগুলো কেন নয়:
- **খ:** চিহ্ন: −b।
- **গ:** x² এর অন্তরজ 2x।
- **ঘ:** এটা y এর মান।

> স্পর্শকের ঢাল = ঐ বিন্দুতে অন্তরজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = 2x² − 4x + 1 বক্ররেখার x = 2 বিন্দুতে স্পর্শকের ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1"},{"key":"b","text":"12"},{"key":"c","text":"4"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:AM1.9.6.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$y = 2x² − 4x + 1 বক্ররেখার x = 2 বিন্দুতে স্পর্শকের ঢাল কত?$j$ and x.source_note = 'engine:AM1.9.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$dy/dx = 4x − 4।
x = 2: ঢাল = 4।

অন্যগুলো কেন নয়:
- **ক:** এটা y এর মান।
- **খ:** চিহ্ন: −b।
- **ঘ:** x² এর অন্তরজ 2x।

> স্পর্শকের ঢাল = ঐ বিন্দুতে অন্তরজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = 2x² − 1x + 1 বক্ররেখার x = 1 বিন্দুতে স্পর্শকের ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1"},{"key":"b","text":"3"},{"key":"c","text":"2"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:AM1.9.6.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$y = 2x² − 1x + 1 বক্ররেখার x = 1 বিন্দুতে স্পর্শকের ঢাল কত?$j$ and x.source_note = 'engine:AM1.9.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$dy/dx = 4x − 1।
x = 1: ঢাল = 3।

অন্যগুলো কেন নয়:
- **ক:** x² এর অন্তরজ 2x।
- **গ:** এটা y এর মান।
- **ঘ:** চিহ্ন: −b।

> স্পর্শকের ঢাল = ঐ বিন্দুতে অন্তরজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = 3x² − 4x + 1 বক্ররেখার x = 3 বিন্দুতে স্পর্শকের ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"16"},{"key":"b","text":"14"},{"key":"c","text":"22"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:AM1.9.6.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$y = 3x² − 4x + 1 বক্ররেখার x = 3 বিন্দুতে স্পর্শকের ঢাল কত?$j$ and x.source_note = 'engine:AM1.9.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$dy/dx = 6x − 4।
x = 3: ঢাল = 14।

অন্যগুলো কেন নয়:
- **ক:** এটা y এর মান।
- **গ:** চিহ্ন: −b।
- **ঘ:** x² এর অন্তরজ 2x।

> স্পর্শকের ঢাল = ঐ বিন্দুতে অন্তরজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = 3x² − 1x + 1 বক্ররেখার x = 2 বিন্দুতে স্পর্শকের ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"11"},{"key":"b","text":"5"},{"key":"c","text":"22"},{"key":"d","text":"13"}]$j$::jsonb, 'engine:AM1.9.6.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$y = 3x² − 1x + 1 বক্ররেখার x = 2 বিন্দুতে স্পর্শকের ঢাল কত?$j$ and x.source_note = 'engine:AM1.9.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$dy/dx = 6x − 1।
x = 2: ঢাল = 11।

অন্যগুলো কেন নয়:
- **খ:** x² এর অন্তরজ 2x।
- **গ:** A common slip value — recheck each step.
- **ঘ:** চিহ্ন: −b।

> স্পর্শকের ঢাল = ঐ বিন্দুতে অন্তরজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = 2x² − 1x + 1 বক্ররেখার x = 2 বিন্দুতে স্পর্শকের ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"14"},{"key":"b","text":"7"},{"key":"c","text":"9"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:AM1.9.6.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$y = 2x² − 1x + 1 বক্ররেখার x = 2 বিন্দুতে স্পর্শকের ঢাল কত?$j$ and x.source_note = 'engine:AM1.9.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$dy/dx = 4x − 1।
x = 2: ঢাল = 7।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** চিহ্ন: −b।
- **ঘ:** x² এর অন্তরজ 2x।

> স্পর্শকের ঢাল = ঐ বিন্দুতে অন্তরজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = 2x² − 4x + 1 বক্ররেখার x = 1 বিন্দুতে স্পর্শকের ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−1"},{"key":"b","text":"0"},{"key":"c","text":"8"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:AM1.9.6.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$y = 2x² − 4x + 1 বক্ররেখার x = 1 বিন্দুতে স্পর্শকের ঢাল কত?$j$ and x.source_note = 'engine:AM1.9.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$dy/dx = 4x − 4।
x = 1: ঢাল = 0।

অন্যগুলো কেন নয়:
- **ক:** এটা y এর মান।
- **গ:** চিহ্ন: −b।
- **ঘ:** x² এর অন্তরজ 2x।

> স্পর্শকের ঢাল = ঐ বিন্দুতে অন্তরজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = 3x² − 4x + 1 বক্ররেখার x = 2 বিন্দুতে স্পর্শকের ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2"},{"key":"b","text":"16"},{"key":"c","text":"5"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:AM1.9.6.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$y = 3x² − 4x + 1 বক্ররেখার x = 2 বিন্দুতে স্পর্শকের ঢাল কত?$j$ and x.source_note = 'engine:AM1.9.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$dy/dx = 6x − 4।
x = 2: ঢাল = 8।

অন্যগুলো কেন নয়:
- **ক:** x² এর অন্তরজ 2x।
- **খ:** চিহ্ন: −b।
- **গ:** এটা y এর মান।

> স্পর্শকের ঢাল = ঐ বিন্দুতে অন্তরজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = 3x² − 4x + 1 বক্ররেখার x = 2 বিন্দুতে স্পর্শকের ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5"},{"key":"b","text":"2"},{"key":"c","text":"8"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:AM1.9.6.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$y = 3x² − 4x + 1 বক্ররেখার x = 2 বিন্দুতে স্পর্শকের ঢাল কত?$j$ and x.source_note = 'engine:AM1.9.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$dy/dx = 6x − 4।
x = 2: ঢাল = 8।

অন্যগুলো কেন নয়:
- **ক:** এটা y এর মান।
- **খ:** x² এর অন্তরজ 2x।
- **ঘ:** চিহ্ন: −b।

> স্পর্শকের ঢাল = ঐ বিন্দুতে অন্তরজ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = 3x² − 1x + 1 বক্ররেখার x = 3 বিন্দুতে স্পর্শকের ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8"},{"key":"b","text":"25"},{"key":"c","text":"17"},{"key":"d","text":"19"}]$j$::jsonb, 'engine:AM1.9.6.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$y = 3x² − 1x + 1 বক্ররেখার x = 3 বিন্দুতে স্পর্শকের ঢাল কত?$j$ and x.source_note = 'engine:AM1.9.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$dy/dx = 6x − 1।
x = 3: ঢাল = 17।

অন্যগুলো কেন নয়:
- **ক:** x² এর অন্তরজ 2x।
- **খ:** এটা y এর মান।
- **ঘ:** চিহ্ন: −b।

> স্পর্শকের ঢাল = ঐ বিন্দুতে অন্তরজ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.9.5.t001', pg_temp.tid('hmath1', 9, 5), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM1.9.5.t001","topic":5,"level":3,"vars":{"a":{"set":[2,3,4]},"x":{"set":[1,2]}},"variants":[{"stems":["x² + y² = {=a*a + x*x|int} বৃত্তের ({x}, {a}) বিন্দুতে dy/dx এর মান কত?"],"answer":"-x/a","format":"exact","positive":false,"distractors":[{"expr":"x/a","why":"2x + 2y y' = 0 → y' = −x/y।"},{"expr":"-a/x","why":"y' = −x/y।"},{"expr":"a/x","why":"অব্যক্ত অন্তরজে উভয়পক্ষ x দিয়ে অন্তরীকরণ।"}],"solution":["2x + 2y(dy/dx) = 0 → dy/dx = −x/y।","= −{x}/{a}।"]}],"concept":["অব্যক্ত ফাংশনে y এর অন্তরজে dy/dx গুণ হয়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x² + y² = 5 বৃত্তের (1, 2) বিন্দুতে dy/dx এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−2"},{"key":"b","text":"$-\\frac{1}{2}$"},{"key":"c","text":"2"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb, 'engine:AM1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 5) and not exists (select 1 from questions x where x.body = $j$x² + y² = 5 বৃত্তের (1, 2) বিন্দুতে dy/dx এর মান কত?$j$ and x.source_note = 'engine:AM1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$2x + 2y(dy/dx) = 0 → dy/dx = −x/y।
= −1/2।

অন্যগুলো কেন নয়:
- **ক:** y' = −x/y।
- **গ:** অব্যক্ত অন্তরজে উভয়পক্ষ x দিয়ে অন্তরীকরণ।
- **ঘ:** 2x + 2y y' = 0 → y' = −x/y।

> অব্যক্ত ফাংশনে y এর অন্তরজে dy/dx গুণ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x² + y² = 8 বৃত্তের (2, 2) বিন্দুতে dy/dx এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−1"},{"key":"b","text":"−2"},{"key":"c","text":"1"},{"key":"d","text":"$-\\frac{1}{2}$"}]$j$::jsonb, 'engine:AM1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 5) and not exists (select 1 from questions x where x.body = $j$x² + y² = 8 বৃত্তের (2, 2) বিন্দুতে dy/dx এর মান কত?$j$ and x.source_note = 'engine:AM1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$2x + 2y(dy/dx) = 0 → dy/dx = −x/y।
= −2/2।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** 2x + 2y y' = 0 → y' = −x/y।
- **ঘ:** A common slip value — recheck each step.

> অব্যক্ত ফাংশনে y এর অন্তরজে dy/dx গুণ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x² + y² = 17 বৃত্তের (1, 4) বিন্দুতে dy/dx এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4"},{"key":"b","text":"$-\\frac{1}{4}$"},{"key":"c","text":"$\\frac{1}{4}$"},{"key":"d","text":"−4"}]$j$::jsonb, 'engine:AM1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 5) and not exists (select 1 from questions x where x.body = $j$x² + y² = 17 বৃত্তের (1, 4) বিন্দুতে dy/dx এর মান কত?$j$ and x.source_note = 'engine:AM1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$2x + 2y(dy/dx) = 0 → dy/dx = −x/y।
= −1/4।

অন্যগুলো কেন নয়:
- **ক:** অব্যক্ত অন্তরজে উভয়পক্ষ x দিয়ে অন্তরীকরণ।
- **গ:** 2x + 2y y' = 0 → y' = −x/y।
- **ঘ:** y' = −x/y।

> অব্যক্ত ফাংশনে y এর অন্তরজে dy/dx গুণ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x² + y² = 8 বৃত্তের (2, 2) বিন্দুতে dy/dx এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−2"},{"key":"b","text":"$-\\frac{1}{2}$"},{"key":"c","text":"1"},{"key":"d","text":"−1"}]$j$::jsonb, 'engine:AM1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 5) and not exists (select 1 from questions x where x.body = $j$x² + y² = 8 বৃত্তের (2, 2) বিন্দুতে dy/dx এর মান কত?$j$ and x.source_note = 'engine:AM1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$2x + 2y(dy/dx) = 0 → dy/dx = −x/y।
= −2/2।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **গ:** 2x + 2y y' = 0 → y' = −x/y।

> অব্যক্ত ফাংশনে y এর অন্তরজে dy/dx গুণ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x² + y² = 5 বৃত্তের (1, 2) বিন্দুতে dy/dx এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"$-\\frac{1}{2}$"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:AM1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 5) and not exists (select 1 from questions x where x.body = $j$x² + y² = 5 বৃত্তের (1, 2) বিন্দুতে dy/dx এর মান কত?$j$ and x.source_note = 'engine:AM1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$2x + 2y(dy/dx) = 0 → dy/dx = −x/y।
= −1/2।

অন্যগুলো কেন নয়:
- **ক:** অব্যক্ত অন্তরজে উভয়পক্ষ x দিয়ে অন্তরীকরণ।
- **খ:** 2x + 2y y' = 0 → y' = −x/y।
- **ঘ:** y' = −x/y।

> অব্যক্ত ফাংশনে y এর অন্তরজে dy/dx গুণ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x² + y² = 20 বৃত্তের (2, 4) বিন্দুতে dy/dx এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−2"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"2"},{"key":"d","text":"$-\\frac{1}{2}$"}]$j$::jsonb, 'engine:AM1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 5) and not exists (select 1 from questions x where x.body = $j$x² + y² = 20 বৃত্তের (2, 4) বিন্দুতে dy/dx এর মান কত?$j$ and x.source_note = 'engine:AM1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$2x + 2y(dy/dx) = 0 → dy/dx = −x/y।
= −2/4।

অন্যগুলো কেন নয়:
- **ক:** y' = −x/y।
- **খ:** 2x + 2y y' = 0 → y' = −x/y।
- **গ:** অব্যক্ত অন্তরজে উভয়পক্ষ x দিয়ে অন্তরীকরণ।

> অব্যক্ত ফাংশনে y এর অন্তরজে dy/dx গুণ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x² + y² = 13 বৃত্তের (2, 3) বিন্দুতে dy/dx এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{3}{2}$"},{"key":"b","text":"$\\frac{2}{3}$"},{"key":"c","text":"$-\\frac{2}{3}$"},{"key":"d","text":"$-\\frac{3}{2}$"}]$j$::jsonb, 'engine:AM1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 5) and not exists (select 1 from questions x where x.body = $j$x² + y² = 13 বৃত্তের (2, 3) বিন্দুতে dy/dx এর মান কত?$j$ and x.source_note = 'engine:AM1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$2x + 2y(dy/dx) = 0 → dy/dx = −x/y।
= −2/3।

অন্যগুলো কেন নয়:
- **ক:** অব্যক্ত অন্তরজে উভয়পক্ষ x দিয়ে অন্তরীকরণ।
- **খ:** 2x + 2y y' = 0 → y' = −x/y।
- **ঘ:** y' = −x/y।

> অব্যক্ত ফাংশনে y এর অন্তরজে dy/dx গুণ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x² + y² = 8 বৃত্তের (2, 2) বিন্দুতে dy/dx এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1"},{"key":"b","text":"−1"},{"key":"c","text":"$-\\frac{1}{2}$"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:AM1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 5) and not exists (select 1 from questions x where x.body = $j$x² + y² = 8 বৃত্তের (2, 2) বিন্দুতে dy/dx এর মান কত?$j$ and x.source_note = 'engine:AM1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$2x + 2y(dy/dx) = 0 → dy/dx = −x/y।
= −2/2।

অন্যগুলো কেন নয়:
- **ক:** 2x + 2y y' = 0 → y' = −x/y।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> অব্যক্ত ফাংশনে y এর অন্তরজে dy/dx গুণ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x² + y² = 10 বৃত্তের (1, 3) বিন্দুতে dy/dx এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{1}{3}$"},{"key":"b","text":"3"},{"key":"c","text":"−3"},{"key":"d","text":"$-\\frac{1}{3}$"}]$j$::jsonb, 'engine:AM1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 5) and not exists (select 1 from questions x where x.body = $j$x² + y² = 10 বৃত্তের (1, 3) বিন্দুতে dy/dx এর মান কত?$j$ and x.source_note = 'engine:AM1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$2x + 2y(dy/dx) = 0 → dy/dx = −x/y।
= −1/3।

অন্যগুলো কেন নয়:
- **ক:** 2x + 2y y' = 0 → y' = −x/y।
- **খ:** অব্যক্ত অন্তরজে উভয়পক্ষ x দিয়ে অন্তরীকরণ।
- **গ:** y' = −x/y।

> অব্যক্ত ফাংশনে y এর অন্তরজে dy/dx গুণ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x² + y² = 8 বৃত্তের (2, 2) বিন্দুতে dy/dx এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1"},{"key":"b","text":"−2"},{"key":"c","text":"−1"},{"key":"d","text":"$-\\frac{1}{2}$"}]$j$::jsonb, 'engine:AM1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 5) and not exists (select 1 from questions x where x.body = $j$x² + y² = 8 বৃত্তের (2, 2) বিন্দুতে dy/dx এর মান কত?$j$ and x.source_note = 'engine:AM1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$2x + 2y(dy/dx) = 0 → dy/dx = −x/y।
= −2/2।

অন্যগুলো কেন নয়:
- **ক:** 2x + 2y y' = 0 → y' = −x/y।
- **খ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> অব্যক্ত ফাংশনে y এর অন্তরজে dy/dx গুণ হয়।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.10.6.t001', pg_temp.tid('hmath1', 10, 6), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM1.10.6.t001","topic":6,"level":3,"vars":{"k":{"set":[2,3,4,6]}},"variants":[{"stems":["y = x² বক্ররেখা ও y = {k}x সরলরেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক?"],"answer":"k^3/6","format":"exact","positive":true,"distractors":[{"expr":"k^3/3","why":"∫(kx − x²)dx = k³/2 − k³/3।"},{"expr":"k^2/2","why":"সীমা 0 থেকে k।"},{"expr":"k^3/2","why":"রেখার নিচের ক্ষেত্রফল থেকে বক্ররেখার নিচেরটা বাদ দাও।"}],"solution":["ছেদবিন্দু x = 0, {k}।","A = 0 থেকে {k} পর্যন্ত ∫({k}x − x²)dx = {=k^3/2|r2} − {=k^3/3|r2} = {=k^3/6|r2}।"],"unit":"বর্গ একক"}],"concept":["দুই বক্ররেখার মাঝের ক্ষেত্রফল = ∫(উপরেরটি − নিচেরটি)dx।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = x² বক্ররেখা ও y = 6x সরলরেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"72 বর্গ একক"},{"key":"b","text":"18 বর্গ একক"},{"key":"c","text":"36 বর্গ একক"},{"key":"d","text":"108 বর্গ একক"}]$j$::jsonb, 'engine:AM1.10.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 6) and not exists (select 1 from questions x where x.body = $j$y = x² বক্ররেখা ও y = 6x সরলরেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:AM1.10.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ছেদবিন্দু x = 0, 6।
A = 0 থেকে 6 পর্যন্ত ∫(6x − x²)dx = 108 − 72 = 36।

অন্যগুলো কেন নয়:
- **ক:** ∫(kx − x²)dx = k³/2 − k³/3।
- **খ:** সীমা 0 থেকে k।
- **ঘ:** রেখার নিচের ক্ষেত্রফল থেকে বক্ররেখার নিচেরটা বাদ দাও।

> দুই বক্ররেখার মাঝের ক্ষেত্রফল = ∫(উপরেরটি − নিচেরটি)dx।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = x² বক্ররেখা ও y = 4x সরলরেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{32}{3}$ বর্গ একক"},{"key":"b","text":"$\\frac{64}{3}$ বর্গ একক"},{"key":"c","text":"32 বর্গ একক"},{"key":"d","text":"8 বর্গ একক"}]$j$::jsonb, 'engine:AM1.10.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 6) and not exists (select 1 from questions x where x.body = $j$y = x² বক্ররেখা ও y = 4x সরলরেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:AM1.10.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ছেদবিন্দু x = 0, 4।
A = 0 থেকে 4 পর্যন্ত ∫(4x − x²)dx = 32 − 21.33 = 10.67।

অন্যগুলো কেন নয়:
- **খ:** ∫(kx − x²)dx = k³/2 − k³/3।
- **গ:** রেখার নিচের ক্ষেত্রফল থেকে বক্ররেখার নিচেরটা বাদ দাও।
- **ঘ:** সীমা 0 থেকে k।

> দুই বক্ররেখার মাঝের ক্ষেত্রফল = ∫(উপরেরটি − নিচেরটি)dx।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = x² বক্ররেখা ও y = 6x সরলরেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"36 বর্গ একক"},{"key":"b","text":"72 বর্গ একক"},{"key":"c","text":"108 বর্গ একক"},{"key":"d","text":"18 বর্গ একক"}]$j$::jsonb, 'engine:AM1.10.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 6) and not exists (select 1 from questions x where x.body = $j$y = x² বক্ররেখা ও y = 6x সরলরেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:AM1.10.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ছেদবিন্দু x = 0, 6।
A = 0 থেকে 6 পর্যন্ত ∫(6x − x²)dx = 108 − 72 = 36।

অন্যগুলো কেন নয়:
- **খ:** ∫(kx − x²)dx = k³/2 − k³/3।
- **গ:** রেখার নিচের ক্ষেত্রফল থেকে বক্ররেখার নিচেরটা বাদ দাও।
- **ঘ:** সীমা 0 থেকে k।

> দুই বক্ররেখার মাঝের ক্ষেত্রফল = ∫(উপরেরটি − নিচেরটি)dx।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = x² বক্ররেখা ও y = 6x সরলরেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"36 বর্গ একক"},{"key":"b","text":"108 বর্গ একক"},{"key":"c","text":"18 বর্গ একক"},{"key":"d","text":"72 বর্গ একক"}]$j$::jsonb, 'engine:AM1.10.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 6) and not exists (select 1 from questions x where x.body = $j$y = x² বক্ররেখা ও y = 6x সরলরেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:AM1.10.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ছেদবিন্দু x = 0, 6।
A = 0 থেকে 6 পর্যন্ত ∫(6x − x²)dx = 108 − 72 = 36।

অন্যগুলো কেন নয়:
- **খ:** রেখার নিচের ক্ষেত্রফল থেকে বক্ররেখার নিচেরটা বাদ দাও।
- **গ:** সীমা 0 থেকে k।
- **ঘ:** ∫(kx − x²)dx = k³/2 − k³/3।

> দুই বক্ররেখার মাঝের ক্ষেত্রফল = ∫(উপরেরটি − নিচেরটি)dx।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = x² বক্ররেখা ও y = 3x সরলরেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{27}{2}$ বর্গ একক"},{"key":"b","text":"$\\frac{9}{2}$ বর্গ একক"},{"key":"c","text":"9 বর্গ একক"},{"key":"d","text":"$\\frac{9}{4}$ বর্গ একক"}]$j$::jsonb, 'engine:AM1.10.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 6) and not exists (select 1 from questions x where x.body = $j$y = x² বক্ররেখা ও y = 3x সরলরেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:AM1.10.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ছেদবিন্দু x = 0, 3।
A = 0 থেকে 3 পর্যন্ত ∫(3x − x²)dx = 13.5 − 9 = 4.5।

অন্যগুলো কেন নয়:
- **ক:** রেখার নিচের ক্ষেত্রফল থেকে বক্ররেখার নিচেরটা বাদ দাও।
- **গ:** ∫(kx − x²)dx = k³/2 − k³/3।
- **ঘ:** A common slip value — recheck each step.

> দুই বক্ররেখার মাঝের ক্ষেত্রফল = ∫(উপরেরটি − নিচেরটি)dx।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = x² বক্ররেখা ও y = 2x সরলরেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{8}{3}$ বর্গ একক"},{"key":"b","text":"2 বর্গ একক"},{"key":"c","text":"4 বর্গ একক"},{"key":"d","text":"$\\frac{4}{3}$ বর্গ একক"}]$j$::jsonb, 'engine:AM1.10.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 6) and not exists (select 1 from questions x where x.body = $j$y = x² বক্ররেখা ও y = 2x সরলরেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:AM1.10.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ছেদবিন্দু x = 0, 2।
A = 0 থেকে 2 পর্যন্ত ∫(2x − x²)dx = 4 − 2.67 = 1.33।

অন্যগুলো কেন নয়:
- **ক:** ∫(kx − x²)dx = k³/2 − k³/3।
- **খ:** সীমা 0 থেকে k।
- **গ:** রেখার নিচের ক্ষেত্রফল থেকে বক্ররেখার নিচেরটা বাদ দাও।

> দুই বক্ররেখার মাঝের ক্ষেত্রফল = ∫(উপরেরটি − নিচেরটি)dx।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = x² বক্ররেখা ও y = 6x সরলরেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"108 বর্গ একক"},{"key":"b","text":"72 বর্গ একক"},{"key":"c","text":"36 বর্গ একক"},{"key":"d","text":"18 বর্গ একক"}]$j$::jsonb, 'engine:AM1.10.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 6) and not exists (select 1 from questions x where x.body = $j$y = x² বক্ররেখা ও y = 6x সরলরেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:AM1.10.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ছেদবিন্দু x = 0, 6।
A = 0 থেকে 6 পর্যন্ত ∫(6x − x²)dx = 108 − 72 = 36।

অন্যগুলো কেন নয়:
- **ক:** রেখার নিচের ক্ষেত্রফল থেকে বক্ররেখার নিচেরটা বাদ দাও।
- **খ:** ∫(kx − x²)dx = k³/2 − k³/3।
- **ঘ:** সীমা 0 থেকে k।

> দুই বক্ররেখার মাঝের ক্ষেত্রফল = ∫(উপরেরটি − নিচেরটি)dx।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = x² বক্ররেখা ও y = 2x সরলরেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2 বর্গ একক"},{"key":"b","text":"4 বর্গ একক"},{"key":"c","text":"$\\frac{8}{3}$ বর্গ একক"},{"key":"d","text":"$\\frac{4}{3}$ বর্গ একক"}]$j$::jsonb, 'engine:AM1.10.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 6) and not exists (select 1 from questions x where x.body = $j$y = x² বক্ররেখা ও y = 2x সরলরেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:AM1.10.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ছেদবিন্দু x = 0, 2।
A = 0 থেকে 2 পর্যন্ত ∫(2x − x²)dx = 4 − 2.67 = 1.33।

অন্যগুলো কেন নয়:
- **ক:** সীমা 0 থেকে k।
- **খ:** রেখার নিচের ক্ষেত্রফল থেকে বক্ররেখার নিচেরটা বাদ দাও।
- **গ:** ∫(kx − x²)dx = k³/2 − k³/3।

> দুই বক্ররেখার মাঝের ক্ষেত্রফল = ∫(উপরেরটি − নিচেরটি)dx।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = x² বক্ররেখা ও y = 6x সরলরেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"108 বর্গ একক"},{"key":"b","text":"72 বর্গ একক"},{"key":"c","text":"18 বর্গ একক"},{"key":"d","text":"36 বর্গ একক"}]$j$::jsonb, 'engine:AM1.10.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 6) and not exists (select 1 from questions x where x.body = $j$y = x² বক্ররেখা ও y = 6x সরলরেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:AM1.10.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ছেদবিন্দু x = 0, 6।
A = 0 থেকে 6 পর্যন্ত ∫(6x − x²)dx = 108 − 72 = 36।

অন্যগুলো কেন নয়:
- **ক:** রেখার নিচের ক্ষেত্রফল থেকে বক্ররেখার নিচেরটা বাদ দাও।
- **খ:** ∫(kx − x²)dx = k³/2 − k³/3।
- **গ:** সীমা 0 থেকে k।

> দুই বক্ররেখার মাঝের ক্ষেত্রফল = ∫(উপরেরটি − নিচেরটি)dx।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = x² বক্ররেখা ও y = 2x সরলরেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4 বর্গ একক"},{"key":"b","text":"$\\frac{4}{3}$ বর্গ একক"},{"key":"c","text":"$\\frac{8}{3}$ বর্গ একক"},{"key":"d","text":"2 বর্গ একক"}]$j$::jsonb, 'engine:AM1.10.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 6) and not exists (select 1 from questions x where x.body = $j$y = x² বক্ররেখা ও y = 2x সরলরেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:AM1.10.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ছেদবিন্দু x = 0, 2।
A = 0 থেকে 2 পর্যন্ত ∫(2x − x²)dx = 4 − 2.67 = 1.33।

অন্যগুলো কেন নয়:
- **ক:** রেখার নিচের ক্ষেত্রফল থেকে বক্ররেখার নিচেরটা বাদ দাও।
- **গ:** ∫(kx − x²)dx = k³/2 − k³/3।
- **ঘ:** সীমা 0 থেকে k।

> দুই বক্ররেখার মাঝের ক্ষেত্রফল = ∫(উপরেরটি − নিচেরটি)dx।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.10.5.t001', pg_temp.tid('hmath1', 10, 5), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM1.10.5.t001","topic":5,"level":3,"vars":{"n":{"set":[2,3,4]},"a":{"set":[1,2,3]}},"variants":[{"stems":["$\\int_0^{a} x^{n}\\,dx$ এর মান কত? (a = {a}, n = {n})"],"answer":"a^(n + 1)/(n + 1)","format":"exact","positive":true,"distractors":[{"expr":"a^n/n","why":"ঘাত এক বাড়ে, ঐ সংখ্যা দিয়ে ভাগ।"},{"expr":"n*a^(n - 1)","why":"এটা অন্তরজ।"},{"expr":"a^(n + 1)/n","why":"n + 1 দিয়ে ভাগ।"}],"solution":["∫xⁿdx = xⁿ⁺¹/(n + 1)।","= ({a} এর ঘাত {=n+1|int})/{=n+1|int} = {=a^(n + 1)/(n + 1)|r2}।"]}],"concept":["নির্দিষ্ট যোগজে উপরের সীমা বসিয়ে নিচেরটা বিয়োগ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_0^{a} x^{n}\,dx$ এর মান কত? (a = 1, n = 2)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2"},{"key":"b","text":"$\\frac{2}{3}$"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"$\\frac{1}{3}$"}]$j$::jsonb, 'engine:AM1.10.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$$\int_0^{a} x^{n}\,dx$ এর মান কত? (a = 1, n = 2)$j$ and x.source_note = 'engine:AM1.10.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$∫xⁿdx = xⁿ⁺¹/(n + 1)।
= (1 এর ঘাত 3)/3 = 0.33।

অন্যগুলো কেন নয়:
- **ক:** এটা অন্তরজ।
- **খ:** A common slip value — recheck each step.
- **গ:** ঘাত এক বাড়ে, ঐ সংখ্যা দিয়ে ভাগ।

> নির্দিষ্ট যোগজে উপরের সীমা বসিয়ে নিচেরটা বিয়োগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_0^{a} x^{n}\,dx$ এর মান কত? (a = 2, n = 4)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8"},{"key":"b","text":"4"},{"key":"c","text":"32"},{"key":"d","text":"$\\frac{32}{5}$"}]$j$::jsonb, 'engine:AM1.10.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$$\int_0^{a} x^{n}\,dx$ এর মান কত? (a = 2, n = 4)$j$ and x.source_note = 'engine:AM1.10.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$∫xⁿdx = xⁿ⁺¹/(n + 1)।
= (2 এর ঘাত 5)/5 = 6.4।

অন্যগুলো কেন নয়:
- **ক:** n + 1 দিয়ে ভাগ।
- **খ:** ঘাত এক বাড়ে, ঐ সংখ্যা দিয়ে ভাগ।
- **গ:** এটা অন্তরজ।

> নির্দিষ্ট যোগজে উপরের সীমা বসিয়ে নিচেরটা বিয়োগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_0^{a} x^{n}\,dx$ এর মান কত? (a = 3, n = 4)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"108"},{"key":"b","text":"$\\frac{243}{4}$"},{"key":"c","text":"$\\frac{243}{5}$"},{"key":"d","text":"$\\frac{81}{4}$"}]$j$::jsonb, 'engine:AM1.10.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$$\int_0^{a} x^{n}\,dx$ এর মান কত? (a = 3, n = 4)$j$ and x.source_note = 'engine:AM1.10.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$∫xⁿdx = xⁿ⁺¹/(n + 1)।
= (3 এর ঘাত 5)/5 = 48.6।

অন্যগুলো কেন নয়:
- **ক:** এটা অন্তরজ।
- **খ:** n + 1 দিয়ে ভাগ।
- **ঘ:** ঘাত এক বাড়ে, ঐ সংখ্যা দিয়ে ভাগ।

> নির্দিষ্ট যোগজে উপরের সীমা বসিয়ে নিচেরটা বিয়োগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_0^{a} x^{n}\,dx$ এর মান কত? (a = 2, n = 4)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4"},{"key":"b","text":"32"},{"key":"c","text":"8"},{"key":"d","text":"$\\frac{32}{5}$"}]$j$::jsonb, 'engine:AM1.10.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$$\int_0^{a} x^{n}\,dx$ এর মান কত? (a = 2, n = 4)$j$ and x.source_note = 'engine:AM1.10.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$∫xⁿdx = xⁿ⁺¹/(n + 1)।
= (2 এর ঘাত 5)/5 = 6.4।

অন্যগুলো কেন নয়:
- **ক:** ঘাত এক বাড়ে, ঐ সংখ্যা দিয়ে ভাগ।
- **খ:** এটা অন্তরজ।
- **গ:** n + 1 দিয়ে ভাগ।

> নির্দিষ্ট যোগজে উপরের সীমা বসিয়ে নিচেরটা বিয়োগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_0^{a} x^{n}\,dx$ এর মান কত? (a = 2, n = 2)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{16}{3}$"},{"key":"b","text":"$\\frac{8}{3}$"},{"key":"c","text":"4"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:AM1.10.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$$\int_0^{a} x^{n}\,dx$ এর মান কত? (a = 2, n = 2)$j$ and x.source_note = 'engine:AM1.10.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$∫xⁿdx = xⁿ⁺¹/(n + 1)।
= (2 এর ঘাত 3)/3 = 2.67।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** এটা অন্তরজ।
- **ঘ:** ঘাত এক বাড়ে, ঐ সংখ্যা দিয়ে ভাগ।

> নির্দিষ্ট যোগজে উপরের সীমা বসিয়ে নিচেরটা বিয়োগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_0^{a} x^{n}\,dx$ এর মান কত? (a = 1, n = 4)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4"},{"key":"b","text":"$\\frac{1}{5}$"},{"key":"c","text":"$\\frac{2}{5}$"},{"key":"d","text":"$\\frac{1}{4}$"}]$j$::jsonb, 'engine:AM1.10.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$$\int_0^{a} x^{n}\,dx$ এর মান কত? (a = 1, n = 4)$j$ and x.source_note = 'engine:AM1.10.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$∫xⁿdx = xⁿ⁺¹/(n + 1)।
= (1 এর ঘাত 5)/5 = 0.2।

অন্যগুলো কেন নয়:
- **ক:** এটা অন্তরজ।
- **গ:** A common slip value — recheck each step.
- **ঘ:** ঘাত এক বাড়ে, ঐ সংখ্যা দিয়ে ভাগ।

> নির্দিষ্ট যোগজে উপরের সীমা বসিয়ে নিচেরটা বিয়োগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_0^{a} x^{n}\,dx$ এর মান কত? (a = 1, n = 3)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{1}{3}$"},{"key":"b","text":"3"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"$\\frac{1}{4}$"}]$j$::jsonb, 'engine:AM1.10.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$$\int_0^{a} x^{n}\,dx$ এর মান কত? (a = 1, n = 3)$j$ and x.source_note = 'engine:AM1.10.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$∫xⁿdx = xⁿ⁺¹/(n + 1)।
= (1 এর ঘাত 4)/4 = 0.25।

অন্যগুলো কেন নয়:
- **ক:** ঘাত এক বাড়ে, ঐ সংখ্যা দিয়ে ভাগ।
- **খ:** এটা অন্তরজ।
- **গ:** A common slip value — recheck each step.

> নির্দিষ্ট যোগজে উপরের সীমা বসিয়ে নিচেরটা বিয়োগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_0^{a} x^{n}\,dx$ এর মান কত? (a = 3, n = 3)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{81}{2}$"},{"key":"b","text":"9"},{"key":"c","text":"$\\frac{81}{4}$"},{"key":"d","text":"27"}]$j$::jsonb, 'engine:AM1.10.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$$\int_0^{a} x^{n}\,dx$ এর মান কত? (a = 3, n = 3)$j$ and x.source_note = 'engine:AM1.10.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$∫xⁿdx = xⁿ⁺¹/(n + 1)।
= (3 এর ঘাত 4)/4 = 20.25।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** ঘাত এক বাড়ে, ঐ সংখ্যা দিয়ে ভাগ।
- **ঘ:** এটা অন্তরজ।

> নির্দিষ্ট যোগজে উপরের সীমা বসিয়ে নিচেরটা বিয়োগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_0^{a} x^{n}\,dx$ এর মান কত? (a = 1, n = 3)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{1}{3}$"},{"key":"b","text":"$\\frac{1}{4}$"},{"key":"c","text":"3"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb, 'engine:AM1.10.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$$\int_0^{a} x^{n}\,dx$ এর মান কত? (a = 1, n = 3)$j$ and x.source_note = 'engine:AM1.10.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$∫xⁿdx = xⁿ⁺¹/(n + 1)।
= (1 এর ঘাত 4)/4 = 0.25।

অন্যগুলো কেন নয়:
- **ক:** ঘাত এক বাড়ে, ঐ সংখ্যা দিয়ে ভাগ।
- **গ:** এটা অন্তরজ।
- **ঘ:** A common slip value — recheck each step.

> নির্দিষ্ট যোগজে উপরের সীমা বসিয়ে নিচেরটা বিয়োগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_0^{a} x^{n}\,dx$ এর মান কত? (a = 1, n = 3)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$\\frac{1}{2}$"},{"key":"b","text":"3"},{"key":"c","text":"$\\frac{1}{3}$"},{"key":"d","text":"$\\frac{1}{4}$"}]$j$::jsonb, 'engine:AM1.10.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$$\int_0^{a} x^{n}\,dx$ এর মান কত? (a = 1, n = 3)$j$ and x.source_note = 'engine:AM1.10.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$∫xⁿdx = xⁿ⁺¹/(n + 1)।
= (1 এর ঘাত 4)/4 = 0.25।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** এটা অন্তরজ।
- **গ:** ঘাত এক বাড়ে, ঐ সংখ্যা দিয়ে ভাগ।

> নির্দিষ্ট যোগজে উপরের সীমা বসিয়ে নিচেরটা বিয়োগ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.10.5.t002', pg_temp.tid('hmath1', 10, 5), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AM1.10.5.t002","topic":5,"level":3,"vars":{"k":{"set":[1,2,3]}},"variants":[{"stems":["$\\int_0^1 e^{kx}\\,dx$ এর মান (দুই দশমিক পর্যন্ত) কত? (k = {k})"],"answer":"(exp(k) - 1)/k","format":"r2","positive":true,"distractors":[{"expr":"exp(k) - 1","why":"k দিয়ে ভাগ।"},{"expr":"k*(exp(k) - 1)","why":"∫e^(kx) dx = e^(kx)/k।"},{"expr":"exp(k)/k","why":"নিচের সীমা বিয়োগ করো।"}],"solution":["∫e^(kx)dx = e^(kx)/k।","= (e এর ঘাত {k} − 1)/{k} ≈ {=(exp(k) - 1)/k|r2}।"]}],"concept":["সূচকীয় ফাংশনের যোগজ প্রায় নিজের মতোই থাকে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_0^1 e^{kx}\,dx$ এর মান (দুই দশমিক পর্যন্ত) কত? (k = 2)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.69"},{"key":"b","text":"6.39"},{"key":"c","text":"12.78"},{"key":"d","text":"3.19"}]$j$::jsonb, 'engine:AM1.10.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$$\int_0^1 e^{kx}\,dx$ এর মান (দুই দশমিক পর্যন্ত) কত? (k = 2)$j$ and x.source_note = 'engine:AM1.10.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$∫e^(kx)dx = e^(kx)/k।
= (e এর ঘাত 2 − 1)/2 ≈ 3.19।

অন্যগুলো কেন নয়:
- **ক:** নিচের সীমা বিয়োগ করো।
- **খ:** k দিয়ে ভাগ।
- **গ:** ∫e^(kx) dx = e^(kx)/k।

> সূচকীয় ফাংশনের যোগজ প্রায় নিজের মতোই থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_0^1 e^{kx}\,dx$ এর মান (দুই দশমিক পর্যন্ত) কত? (k = 1)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.44"},{"key":"b","text":"1.72"},{"key":"c","text":"2.72"},{"key":"d","text":"0.86"}]$j$::jsonb, 'engine:AM1.10.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$$\int_0^1 e^{kx}\,dx$ এর মান (দুই দশমিক পর্যন্ত) কত? (k = 1)$j$ and x.source_note = 'engine:AM1.10.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$∫e^(kx)dx = e^(kx)/k।
= (e এর ঘাত 1 − 1)/1 ≈ 1.72।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** নিচের সীমা বিয়োগ করো।
- **ঘ:** A common slip value — recheck each step.

> সূচকীয় ফাংশনের যোগজ প্রায় নিজের মতোই থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_0^1 e^{kx}\,dx$ এর মান (দুই দশমিক পর্যন্ত) কত? (k = 3)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"19.09"},{"key":"b","text":"6.36"},{"key":"c","text":"6.7"},{"key":"d","text":"57.26"}]$j$::jsonb, 'engine:AM1.10.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$$\int_0^1 e^{kx}\,dx$ এর মান (দুই দশমিক পর্যন্ত) কত? (k = 3)$j$ and x.source_note = 'engine:AM1.10.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$∫e^(kx)dx = e^(kx)/k।
= (e এর ঘাত 3 − 1)/3 ≈ 6.36।

অন্যগুলো কেন নয়:
- **ক:** k দিয়ে ভাগ।
- **গ:** নিচের সীমা বিয়োগ করো।
- **ঘ:** ∫e^(kx) dx = e^(kx)/k।

> সূচকীয় ফাংশনের যোগজ প্রায় নিজের মতোই থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_0^1 e^{kx}\,dx$ এর মান (দুই দশমিক পর্যন্ত) কত? (k = 2)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.19"},{"key":"b","text":"12.78"},{"key":"c","text":"6.39"},{"key":"d","text":"3.69"}]$j$::jsonb, 'engine:AM1.10.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$$\int_0^1 e^{kx}\,dx$ এর মান (দুই দশমিক পর্যন্ত) কত? (k = 2)$j$ and x.source_note = 'engine:AM1.10.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$∫e^(kx)dx = e^(kx)/k।
= (e এর ঘাত 2 − 1)/2 ≈ 3.19।

অন্যগুলো কেন নয়:
- **খ:** ∫e^(kx) dx = e^(kx)/k।
- **গ:** k দিয়ে ভাগ।
- **ঘ:** নিচের সীমা বিয়োগ করো।

> সূচকীয় ফাংশনের যোগজ প্রায় নিজের মতোই থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_0^1 e^{kx}\,dx$ এর মান (দুই দশমিক পর্যন্ত) কত? (k = 1)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.72"},{"key":"b","text":"2.72"},{"key":"c","text":"0.86"},{"key":"d","text":"3.44"}]$j$::jsonb, 'engine:AM1.10.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$$\int_0^1 e^{kx}\,dx$ এর মান (দুই দশমিক পর্যন্ত) কত? (k = 1)$j$ and x.source_note = 'engine:AM1.10.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$∫e^(kx)dx = e^(kx)/k।
= (e এর ঘাত 1 − 1)/1 ≈ 1.72।

অন্যগুলো কেন নয়:
- **খ:** নিচের সীমা বিয়োগ করো।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> সূচকীয় ফাংশনের যোগজ প্রায় নিজের মতোই থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_0^1 e^{kx}\,dx$ এর মান (দুই দশমিক পর্যন্ত) কত? (k = 2)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6.39"},{"key":"b","text":"12.78"},{"key":"c","text":"3.69"},{"key":"d","text":"3.19"}]$j$::jsonb, 'engine:AM1.10.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$$\int_0^1 e^{kx}\,dx$ এর মান (দুই দশমিক পর্যন্ত) কত? (k = 2)$j$ and x.source_note = 'engine:AM1.10.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$∫e^(kx)dx = e^(kx)/k।
= (e এর ঘাত 2 − 1)/2 ≈ 3.19।

অন্যগুলো কেন নয়:
- **ক:** k দিয়ে ভাগ।
- **খ:** ∫e^(kx) dx = e^(kx)/k।
- **গ:** নিচের সীমা বিয়োগ করো।

> সূচকীয় ফাংশনের যোগজ প্রায় নিজের মতোই থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_0^1 e^{kx}\,dx$ এর মান (দুই দশমিক পর্যন্ত) কত? (k = 3)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"57.26"},{"key":"b","text":"6.36"},{"key":"c","text":"6.7"},{"key":"d","text":"19.09"}]$j$::jsonb, 'engine:AM1.10.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$$\int_0^1 e^{kx}\,dx$ এর মান (দুই দশমিক পর্যন্ত) কত? (k = 3)$j$ and x.source_note = 'engine:AM1.10.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$∫e^(kx)dx = e^(kx)/k।
= (e এর ঘাত 3 − 1)/3 ≈ 6.36।

অন্যগুলো কেন নয়:
- **ক:** ∫e^(kx) dx = e^(kx)/k।
- **গ:** নিচের সীমা বিয়োগ করো।
- **ঘ:** k দিয়ে ভাগ।

> সূচকীয় ফাংশনের যোগজ প্রায় নিজের মতোই থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_0^1 e^{kx}\,dx$ এর মান (দুই দশমিক পর্যন্ত) কত? (k = 2)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.69"},{"key":"b","text":"3.19"},{"key":"c","text":"6.39"},{"key":"d","text":"12.78"}]$j$::jsonb, 'engine:AM1.10.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$$\int_0^1 e^{kx}\,dx$ এর মান (দুই দশমিক পর্যন্ত) কত? (k = 2)$j$ and x.source_note = 'engine:AM1.10.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$∫e^(kx)dx = e^(kx)/k।
= (e এর ঘাত 2 − 1)/2 ≈ 3.19।

অন্যগুলো কেন নয়:
- **ক:** নিচের সীমা বিয়োগ করো।
- **গ:** k দিয়ে ভাগ।
- **ঘ:** ∫e^(kx) dx = e^(kx)/k।

> সূচকীয় ফাংশনের যোগজ প্রায় নিজের মতোই থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_0^1 e^{kx}\,dx$ এর মান (দুই দশমিক পর্যন্ত) কত? (k = 1)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.86"},{"key":"b","text":"2.72"},{"key":"c","text":"1.72"},{"key":"d","text":"3.44"}]$j$::jsonb, 'engine:AM1.10.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$$\int_0^1 e^{kx}\,dx$ এর মান (দুই দশমিক পর্যন্ত) কত? (k = 1)$j$ and x.source_note = 'engine:AM1.10.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$∫e^(kx)dx = e^(kx)/k।
= (e এর ঘাত 1 − 1)/1 ≈ 1.72।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** নিচের সীমা বিয়োগ করো।
- **ঘ:** A common slip value — recheck each step.

> সূচকীয় ফাংশনের যোগজ প্রায় নিজের মতোই থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_0^1 e^{kx}\,dx$ এর মান (দুই দশমিক পর্যন্ত) কত? (k = 1)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.72"},{"key":"b","text":"0.86"},{"key":"c","text":"2.72"},{"key":"d","text":"3.44"}]$j$::jsonb, 'engine:AM1.10.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$$\int_0^1 e^{kx}\,dx$ এর মান (দুই দশমিক পর্যন্ত) কত? (k = 1)$j$ and x.source_note = 'engine:AM1.10.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$∫e^(kx)dx = e^(kx)/k।
= (e এর ঘাত 1 − 1)/1 ≈ 1.72।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** নিচের সীমা বিয়োগ করো।
- **ঘ:** A common slip value — recheck each step.

> সূচকীয় ফাংশনের যোগজ প্রায় নিজের মতোই থাকে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.10.4.t001', pg_temp.tid('hmath1', 10, 4), 'template', 4, 'admission', 'bn', $j${"kind":"template","id":"AM1.10.4.t001","topic":4,"level":4,"vars":{"a":{"set":[1,2,3]},"b":{"set":[4,5]}},"variants":[{"stems":["$\\int_{a}^{b} \\dfrac{dx}{x}$ এর মান (দুই দশমিক পর্যন্ত) কত? (a = {a}, b = {b})"],"answer":"ln(b/a)","format":"r2","positive":true,"distractors":[{"expr":"lg(b/a)","why":"স্বাভাবিক লগ (ln)।"},{"expr":"1/a - 1/b","why":"∫dx/x = ln x।"},{"expr":"ln(b) + ln(a)","why":"ln b − ln a।"}],"solution":["∫dx/x = ln|x|।","= ln{b} − ln{a} = ln({b}/{a}) ≈ {=ln(b/a)|r2}।"]}],"concept":["ln b − ln a = ln(b/a)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_{a}^{b} \dfrac{dx}{x}$ এর মান (দুই দশমিক পর্যন্ত) কত? (a = 1, b = 5)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"1.61"},{"key":"b","text":"0.8"},{"key":"c","text":"0.7"},{"key":"d","text":"3.22"}]$j$::jsonb, 'engine:AM1.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 4) and not exists (select 1 from questions x where x.body = $j$$\int_{a}^{b} \dfrac{dx}{x}$ এর মান (দুই দশমিক পর্যন্ত) কত? (a = 1, b = 5)$j$ and x.source_note = 'engine:AM1.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$∫dx/x = ln|x|।
= ln5 − ln1 = ln(5/1) ≈ 1.61।

অন্যগুলো কেন নয়:
- **খ:** ∫dx/x = ln x।
- **গ:** স্বাভাবিক লগ (ln)।
- **ঘ:** A common slip value — recheck each step.

> ln b − ln a = ln(b/a)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_{a}^{b} \dfrac{dx}{x}$ এর মান (দুই দশমিক পর্যন্ত) কত? (a = 1, b = 4)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"2.77"},{"key":"b","text":"0.75"},{"key":"c","text":"0.6"},{"key":"d","text":"1.39"}]$j$::jsonb, 'engine:AM1.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 4) and not exists (select 1 from questions x where x.body = $j$$\int_{a}^{b} \dfrac{dx}{x}$ এর মান (দুই দশমিক পর্যন্ত) কত? (a = 1, b = 4)$j$ and x.source_note = 'engine:AM1.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$∫dx/x = ln|x|।
= ln4 − ln1 = ln(4/1) ≈ 1.39।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** ∫dx/x = ln x।
- **গ:** স্বাভাবিক লগ (ln)।

> ln b − ln a = ln(b/a)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_{a}^{b} \dfrac{dx}{x}$ এর মান (দুই দশমিক পর্যন্ত) কত? (a = 3, b = 4)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.12"},{"key":"b","text":"0.29"},{"key":"c","text":"0.08"},{"key":"d","text":"2.48"}]$j$::jsonb, 'engine:AM1.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 4) and not exists (select 1 from questions x where x.body = $j$$\int_{a}^{b} \dfrac{dx}{x}$ এর মান (দুই দশমিক পর্যন্ত) কত? (a = 3, b = 4)$j$ and x.source_note = 'engine:AM1.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$∫dx/x = ln|x|।
= ln4 − ln3 = ln(4/3) ≈ 0.29।

অন্যগুলো কেন নয়:
- **ক:** স্বাভাবিক লগ (ln)।
- **গ:** ∫dx/x = ln x।
- **ঘ:** ln b − ln a।

> ln b − ln a = ln(b/a)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_{a}^{b} \dfrac{dx}{x}$ এর মান (দুই দশমিক পর্যন্ত) কত? (a = 3, b = 4)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.12"},{"key":"b","text":"0.08"},{"key":"c","text":"2.48"},{"key":"d","text":"0.29"}]$j$::jsonb, 'engine:AM1.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 4) and not exists (select 1 from questions x where x.body = $j$$\int_{a}^{b} \dfrac{dx}{x}$ এর মান (দুই দশমিক পর্যন্ত) কত? (a = 3, b = 4)$j$ and x.source_note = 'engine:AM1.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$∫dx/x = ln|x|।
= ln4 − ln3 = ln(4/3) ≈ 0.29।

অন্যগুলো কেন নয়:
- **ক:** স্বাভাবিক লগ (ln)।
- **খ:** ∫dx/x = ln x।
- **গ:** ln b − ln a।

> ln b − ln a = ln(b/a)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_{a}^{b} \dfrac{dx}{x}$ এর মান (দুই দশমিক পর্যন্ত) কত? (a = 3, b = 4)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.12"},{"key":"b","text":"2.48"},{"key":"c","text":"0.29"},{"key":"d","text":"0.08"}]$j$::jsonb, 'engine:AM1.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 4) and not exists (select 1 from questions x where x.body = $j$$\int_{a}^{b} \dfrac{dx}{x}$ এর মান (দুই দশমিক পর্যন্ত) কত? (a = 3, b = 4)$j$ and x.source_note = 'engine:AM1.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$∫dx/x = ln|x|।
= ln4 − ln3 = ln(4/3) ≈ 0.29।

অন্যগুলো কেন নয়:
- **ক:** স্বাভাবিক লগ (ln)।
- **খ:** ln b − ln a।
- **ঘ:** ∫dx/x = ln x।

> ln b − ln a = ln(b/a)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_{a}^{b} \dfrac{dx}{x}$ এর মান (দুই দশমিক পর্যন্ত) কত? (a = 1, b = 4)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.6"},{"key":"b","text":"2.77"},{"key":"c","text":"1.39"},{"key":"d","text":"0.75"}]$j$::jsonb, 'engine:AM1.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 4) and not exists (select 1 from questions x where x.body = $j$$\int_{a}^{b} \dfrac{dx}{x}$ এর মান (দুই দশমিক পর্যন্ত) কত? (a = 1, b = 4)$j$ and x.source_note = 'engine:AM1.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$∫dx/x = ln|x|।
= ln4 − ln1 = ln(4/1) ≈ 1.39।

অন্যগুলো কেন নয়:
- **ক:** স্বাভাবিক লগ (ln)।
- **খ:** A common slip value — recheck each step.
- **ঘ:** ∫dx/x = ln x।

> ln b − ln a = ln(b/a)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_{a}^{b} \dfrac{dx}{x}$ এর মান (দুই দশমিক পর্যন্ত) কত? (a = 3, b = 5)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.22"},{"key":"b","text":"0.51"},{"key":"c","text":"2.71"},{"key":"d","text":"0.13"}]$j$::jsonb, 'engine:AM1.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 4) and not exists (select 1 from questions x where x.body = $j$$\int_{a}^{b} \dfrac{dx}{x}$ এর মান (দুই দশমিক পর্যন্ত) কত? (a = 3, b = 5)$j$ and x.source_note = 'engine:AM1.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$∫dx/x = ln|x|।
= ln5 − ln3 = ln(5/3) ≈ 0.51।

অন্যগুলো কেন নয়:
- **ক:** স্বাভাবিক লগ (ln)।
- **গ:** ln b − ln a।
- **ঘ:** ∫dx/x = ln x।

> ln b − ln a = ln(b/a)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_{a}^{b} \dfrac{dx}{x}$ এর মান (দুই দশমিক পর্যন্ত) কত? (a = 2, b = 5)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"2.3"},{"key":"b","text":"0.92"},{"key":"c","text":"0.3"},{"key":"d","text":"0.4"}]$j$::jsonb, 'engine:AM1.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 4) and not exists (select 1 from questions x where x.body = $j$$\int_{a}^{b} \dfrac{dx}{x}$ এর মান (দুই দশমিক পর্যন্ত) কত? (a = 2, b = 5)$j$ and x.source_note = 'engine:AM1.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$∫dx/x = ln|x|।
= ln5 − ln2 = ln(5/2) ≈ 0.92।

অন্যগুলো কেন নয়:
- **ক:** ln b − ln a।
- **গ:** ∫dx/x = ln x।
- **ঘ:** স্বাভাবিক লগ (ln)।

> ln b − ln a = ln(b/a)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_{a}^{b} \dfrac{dx}{x}$ এর মান (দুই দশমিক পর্যন্ত) কত? (a = 1, b = 5)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.8"},{"key":"b","text":"1.61"},{"key":"c","text":"3.22"},{"key":"d","text":"0.7"}]$j$::jsonb, 'engine:AM1.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 4) and not exists (select 1 from questions x where x.body = $j$$\int_{a}^{b} \dfrac{dx}{x}$ এর মান (দুই দশমিক পর্যন্ত) কত? (a = 1, b = 5)$j$ and x.source_note = 'engine:AM1.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$∫dx/x = ln|x|।
= ln5 − ln1 = ln(5/1) ≈ 1.61।

অন্যগুলো কেন নয়:
- **ক:** ∫dx/x = ln x।
- **গ:** A common slip value — recheck each step.
- **ঘ:** স্বাভাবিক লগ (ln)।

> ln b − ln a = ln(b/a)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_{a}^{b} \dfrac{dx}{x}$ এর মান (দুই দশমিক পর্যন্ত) কত? (a = 1, b = 4)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"2.77"},{"key":"b","text":"1.39"},{"key":"c","text":"0.75"},{"key":"d","text":"0.6"}]$j$::jsonb, 'engine:AM1.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 4) and not exists (select 1 from questions x where x.body = $j$$\int_{a}^{b} \dfrac{dx}{x}$ এর মান (দুই দশমিক পর্যন্ত) কত? (a = 1, b = 4)$j$ and x.source_note = 'engine:AM1.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$∫dx/x = ln|x|।
= ln4 − ln1 = ln(4/1) ≈ 1.39।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** ∫dx/x = ln x।
- **ঘ:** স্বাভাবিক লগ (ln)।

> ln b − ln a = ln(b/a)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AM1.10.3.q001', pg_temp.tid('hmath1', 10, 3), 'theory', 4, 'admission', 'bn', $j${"kind":"theory","id":"AM1.10.3.q001","topic":3,"level":4,"stems":["$\\int_0^1 x e^{x}\\,dx$ এর মান কত?"],"options":["1","e − 1","e","2"],"answer":0,"why_wrong":{"1":"অংশায়নে xeˣ − eˣ, নিচের সীমাও বসাও।","2":"নিচের সীমা বিয়োগ করো।","3":"(e − e) − (0 − 1) = 1।"},"explanation":["অংশায়ন: ∫xeˣdx = xeˣ − eˣ → [xeˣ − eˣ]₀¹ = (e − e) − (0 − 1) = 1।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_0^1 x e^{x}\,dx$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"e"},{"key":"b","text":"1"},{"key":"c","text":"e − 1"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:AM1.10.3.q001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 3) and not exists (select 1 from questions x where x.body = $j$$\int_0^1 x e^{x}\,dx$ এর মান কত?$j$ and x.source_note = 'engine:AM1.10.3.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$অংশায়ন: ∫xeˣdx = xeˣ − eˣ → [xeˣ − eˣ]₀¹ = (e − e) − (0 − 1) = 1।

অন্যগুলো কেন নয়:
- **ক:** নিচের সীমা বিয়োগ করো।
- **গ:** অংশায়নে xeˣ − eˣ, নিচের সীমাও বসাও।
- **ঘ:** (e − e) − (0 − 1) = 1।$j$ from q;
