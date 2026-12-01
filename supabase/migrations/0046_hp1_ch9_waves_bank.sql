-- HSC Physics 1st paper ch.9: board-standard engine MCQs (bn) + bank snapshots + board-pattern CQs with answers. Numbers checked by code.
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.9.1.t001', pg_temp.tid('phy1', 9, 1), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HP1.9.1.t001","topic":1,"level":1,"vars":{"f":{"set":[170,256,340,512,680]},"v":{"set":[340,330]}},"variants":[{"stems":["{f} Hz কম্পাঙ্কের শব্দ বায়ুতে {v} m/s বেগে চলে। তরঙ্গদৈর্ঘ্য কত?"],"answer":"v/f","unit":"m","format":"auto","distractors":[{"expr":"f/v","why":"λ = v/f।"},{"expr":"v*f","why":"v = fλ → λ = v/f।"},{"expr":"v/f/2","why":"λ = v/f, অর্ধেক নয়।"}],"solution":["λ = v/f = {v}/{f} = {=v/f} m।"]}],"concept":["v = fλ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$170 Hz কম্পাঙ্কের শব্দ বায়ুতে 340 m/s বেগে চলে। তরঙ্গদৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"4 m"},{"key":"b","text":"0.5 m"},{"key":"c","text":"1 m"},{"key":"d","text":"2 m"}]$j$::jsonb, 'engine:HP1.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$170 Hz কম্পাঙ্কের শব্দ বায়ুতে 340 m/s বেগে চলে। তরঙ্গদৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HP1.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$λ = v/f = 340/170 = 2 m।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** λ = v/f।
- **গ:** λ = v/f, অর্ধেক নয়।

> v = fλ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$340 Hz কম্পাঙ্কের শব্দ বায়ুতে 340 m/s বেগে চলে। তরঙ্গদৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"0.5 m"},{"key":"b","text":"0 m"},{"key":"c","text":"2 m"},{"key":"d","text":"1 m"}]$j$::jsonb, 'engine:HP1.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$340 Hz কম্পাঙ্কের শব্দ বায়ুতে 340 m/s বেগে চলে। তরঙ্গদৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HP1.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$λ = v/f = 340/340 = 1 m।

অন্যগুলো কেন নয়:
- **ক:** λ = v/f, অর্ধেক নয়।
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> v = fλ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$340 Hz কম্পাঙ্কের শব্দ বায়ুতে 340 m/s বেগে চলে। তরঙ্গদৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"1 m"},{"key":"b","text":"0.5 m"},{"key":"c","text":"2 m"},{"key":"d","text":"0 m"}]$j$::jsonb, 'engine:HP1.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$340 Hz কম্পাঙ্কের শব্দ বায়ুতে 340 m/s বেগে চলে। তরঙ্গদৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HP1.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$λ = v/f = 340/340 = 1 m।

অন্যগুলো কেন নয়:
- **খ:** λ = v/f, অর্ধেক নয়।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> v = fλ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$340 Hz কম্পাঙ্কের শব্দ বায়ুতে 340 m/s বেগে চলে। তরঙ্গদৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"2 m"},{"key":"b","text":"1 m"},{"key":"c","text":"0 m"},{"key":"d","text":"0.5 m"}]$j$::jsonb, 'engine:HP1.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$340 Hz কম্পাঙ্কের শব্দ বায়ুতে 340 m/s বেগে চলে। তরঙ্গদৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HP1.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$λ = v/f = 340/340 = 1 m।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** λ = v/f, অর্ধেক নয়।

> v = fλ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$340 Hz কম্পাঙ্কের শব্দ বায়ুতে 340 m/s বেগে চলে। তরঙ্গদৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"0 m"},{"key":"b","text":"2 m"},{"key":"c","text":"0.5 m"},{"key":"d","text":"1 m"}]$j$::jsonb, 'engine:HP1.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$340 Hz কম্পাঙ্কের শব্দ বায়ুতে 340 m/s বেগে চলে। তরঙ্গদৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HP1.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$λ = v/f = 340/340 = 1 m।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **গ:** λ = v/f, অর্ধেক নয়।

> v = fλ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$680 Hz কম্পাঙ্কের শব্দ বায়ুতে 340 m/s বেগে চলে। তরঙ্গদৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"0.25 m"},{"key":"b","text":"2 m"},{"key":"c","text":"1 m"},{"key":"d","text":"0.5 m"}]$j$::jsonb, 'engine:HP1.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$680 Hz কম্পাঙ্কের শব্দ বায়ুতে 340 m/s বেগে চলে। তরঙ্গদৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HP1.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$λ = v/f = 340/680 = 0.5 m।

অন্যগুলো কেন নয়:
- **ক:** λ = v/f, অর্ধেক নয়।
- **খ:** λ = v/f।
- **গ:** A common slip value — recheck each step.

> v = fλ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$680 Hz কম্পাঙ্কের শব্দ বায়ুতে 340 m/s বেগে চলে। তরঙ্গদৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"2 m"},{"key":"b","text":"0.5 m"},{"key":"c","text":"1 m"},{"key":"d","text":"0.25 m"}]$j$::jsonb, 'engine:HP1.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$680 Hz কম্পাঙ্কের শব্দ বায়ুতে 340 m/s বেগে চলে। তরঙ্গদৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HP1.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$λ = v/f = 340/680 = 0.5 m।

অন্যগুলো কেন নয়:
- **ক:** λ = v/f।
- **গ:** A common slip value — recheck each step.
- **ঘ:** λ = v/f, অর্ধেক নয়।

> v = fλ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$170 Hz কম্পাঙ্কের শব্দ বায়ুতে 340 m/s বেগে চলে। তরঙ্গদৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"1 m"},{"key":"b","text":"2 m"},{"key":"c","text":"4 m"},{"key":"d","text":"0.5 m"}]$j$::jsonb, 'engine:HP1.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$170 Hz কম্পাঙ্কের শব্দ বায়ুতে 340 m/s বেগে চলে। তরঙ্গদৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HP1.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$λ = v/f = 340/170 = 2 m।

অন্যগুলো কেন নয়:
- **ক:** λ = v/f, অর্ধেক নয়।
- **গ:** A common slip value — recheck each step.
- **ঘ:** λ = v/f।

> v = fλ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$170 Hz কম্পাঙ্কের শব্দ বায়ুতে 340 m/s বেগে চলে। তরঙ্গদৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"0.5 m"},{"key":"b","text":"4 m"},{"key":"c","text":"1 m"},{"key":"d","text":"2 m"}]$j$::jsonb, 'engine:HP1.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$170 Hz কম্পাঙ্কের শব্দ বায়ুতে 340 m/s বেগে চলে। তরঙ্গদৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HP1.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$λ = v/f = 340/170 = 2 m।

অন্যগুলো কেন নয়:
- **ক:** λ = v/f।
- **খ:** A common slip value — recheck each step.
- **গ:** λ = v/f, অর্ধেক নয়।

> v = fλ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$340 Hz কম্পাঙ্কের শব্দ বায়ুতে 340 m/s বেগে চলে। তরঙ্গদৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"1 m"},{"key":"b","text":"0 m"},{"key":"c","text":"0.5 m"},{"key":"d","text":"2 m"}]$j$::jsonb, 'engine:HP1.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$340 Hz কম্পাঙ্কের শব্দ বায়ুতে 340 m/s বেগে চলে। তরঙ্গদৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HP1.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$λ = v/f = 340/340 = 1 m।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** λ = v/f, অর্ধেক নয়।
- **ঘ:** A common slip value — recheck each step.

> v = fλ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.9.1.t002', pg_temp.tid('phy1', 9, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.9.1.t002","topic":1,"level":2,"contexts":[{"A":0.05,"w":200,"k":0.5},{"A":0.02,"w":100,"k":2},{"A":0.1,"w":50,"k":0.25},{"A":0.04,"w":300,"k":3}],"variants":[{"stems":["একটি অগ্রগামী তরঙ্গের সমীকরণ $y = {A}\\sin({w}\\pi t - {k}\\pi x)$ (SI)। তরঙ্গের বেগ কত?"],"answer":"w/k","unit":"m/s","format":"auto","distractors":[{"expr":"k/w","why":"v = ω/k।"},{"expr":"w*k","why":"ভাগ করো।"},{"expr":"w/2","why":"v = ω/k = {w}π/({k}π)।"}],"solution":["ω = {w}π, k = {k}π।","v = ω/k = {=w/k} m/s।"]},{"stems":["একটি অগ্রগামী তরঙ্গের সমীকরণ $y = {A}\\sin({w}\\pi t - {k}\\pi x)$ (SI)। তরঙ্গদৈর্ঘ্য কত?"],"answer":"2/k","unit":"m","format":"auto","distractors":[{"expr":"1/k","why":"k = 2π/λ → λ = 2/{k}।"},{"expr":"k/2","why":"উল্টো।"},{"expr":"2/w","why":"এটা পর্যায়কাল।"}],"solution":["k = 2π/λ = {k}π।","λ = 2/{k} = {=2/k} m।"]},{"stems":["একটি অগ্রগামী তরঙ্গের সমীকরণ $y = {A}\\sin({w}\\pi t - {k}\\pi x)$ (SI)। কম্পাঙ্ক কত?"],"answer":"w/2","unit":"Hz","format":"auto","distractors":[{"expr":"w","why":"ω = 2πf।"},{"expr":"2/w","why":"এটা পর্যায়কাল।"},{"expr":"w/k","why":"এটা তরঙ্গবেগ।"}],"solution":["ω = 2πf = {w}π।","f = {=w/2} Hz।"]}],"concept":["y = A sin(ωt − kx); v = ω/k; λ = 2π/k; f = ω/2π।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.02\sin(100\pi t - 2\pi x)$ (SI)। তরঙ্গের বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100 m/s"},{"key":"b","text":"0.02 m/s"},{"key":"c","text":"200 m/s"},{"key":"d","text":"50 m/s"}]$j$::jsonb, 'engine:HP1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.02\sin(100\pi t - 2\pi x)$ (SI)। তরঙ্গের বেগ কত?$j$ and x.source_note = 'engine:HP1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ω = 100π, k = 2π।
v = ω/k = 50 m/s।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** v = ω/k।
- **গ:** ভাগ করো।

> y = A sin(ωt − kx); v = ω/k; λ = 2π/k; f = ω/2π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.1\sin(50\pi t - 0.25\pi x)$ (SI)। কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50 Hz"},{"key":"b","text":"0.04 Hz"},{"key":"c","text":"200 Hz"},{"key":"d","text":"25 Hz"}]$j$::jsonb, 'engine:HP1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.1\sin(50\pi t - 0.25\pi x)$ (SI)। কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ω = 2πf = 50π।
f = 25 Hz।

অন্যগুলো কেন নয়:
- **ক:** ω = 2πf।
- **খ:** এটা পর্যায়কাল।
- **গ:** এটা তরঙ্গবেগ।

> y = A sin(ωt − kx); v = ω/k; λ = 2π/k; f = ω/2π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.1\sin(50\pi t - 0.25\pi x)$ (SI)। কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50 Hz"},{"key":"b","text":"0.04 Hz"},{"key":"c","text":"25 Hz"},{"key":"d","text":"200 Hz"}]$j$::jsonb, 'engine:HP1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.1\sin(50\pi t - 0.25\pi x)$ (SI)। কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ω = 2πf = 50π।
f = 25 Hz।

অন্যগুলো কেন নয়:
- **ক:** ω = 2πf।
- **খ:** এটা পর্যায়কাল।
- **ঘ:** এটা তরঙ্গবেগ।

> y = A sin(ωt − kx); v = ω/k; λ = 2π/k; f = ω/2π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.04\sin(300\pi t - 3\pi x)$ (SI)। কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"150 Hz"},{"key":"b","text":"300 Hz"},{"key":"c","text":"100 Hz"},{"key":"d","text":"75 Hz"}]$j$::jsonb, 'engine:HP1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.04\sin(300\pi t - 3\pi x)$ (SI)। কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ω = 2πf = 300π।
f = 150 Hz।

অন্যগুলো কেন নয়:
- **খ:** ω = 2πf।
- **গ:** এটা তরঙ্গবেগ।
- **ঘ:** A common slip value — recheck each step.

> y = A sin(ωt − kx); v = ω/k; λ = 2π/k; f = ω/2π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.04\sin(300\pi t - 3\pi x)$ (SI)। তরঙ্গের বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"900 m/s"},{"key":"b","text":"150 m/s"},{"key":"c","text":"0.01 m/s"},{"key":"d","text":"100 m/s"}]$j$::jsonb, 'engine:HP1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.04\sin(300\pi t - 3\pi x)$ (SI)। তরঙ্গের বেগ কত?$j$ and x.source_note = 'engine:HP1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ω = 300π, k = 3π।
v = ω/k = 100 m/s।

অন্যগুলো কেন নয়:
- **ক:** ভাগ করো।
- **খ:** v = ω/k = 300π/(3π)।
- **গ:** v = ω/k।

> y = A sin(ωt − kx); v = ω/k; λ = 2π/k; f = ω/2π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.05\sin(200\pi t - 0.5\pi x)$ (SI)। কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"200 Hz"},{"key":"b","text":"100 Hz"},{"key":"c","text":"0.01 Hz"},{"key":"d","text":"400 Hz"}]$j$::jsonb, 'engine:HP1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.05\sin(200\pi t - 0.5\pi x)$ (SI)। কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ω = 2πf = 200π।
f = 100 Hz।

অন্যগুলো কেন নয়:
- **ক:** ω = 2πf।
- **গ:** এটা পর্যায়কাল।
- **ঘ:** এটা তরঙ্গবেগ।

> y = A sin(ωt − kx); v = ω/k; λ = 2π/k; f = ω/2π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.05\sin(200\pi t - 0.5\pi x)$ (SI)। তরঙ্গের বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$2.5\\times10^{-3}$ m/s"},{"key":"b","text":"800 m/s"},{"key":"c","text":"400 m/s"},{"key":"d","text":"100 m/s"}]$j$::jsonb, 'engine:HP1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.05\sin(200\pi t - 0.5\pi x)$ (SI)। তরঙ্গের বেগ কত?$j$ and x.source_note = 'engine:HP1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ω = 200π, k = 0.5π।
v = ω/k = 400 m/s।

অন্যগুলো কেন নয়:
- **ক:** v = ω/k।
- **খ:** A common slip value — recheck each step.
- **ঘ:** ভাগ করো।

> y = A sin(ωt − kx); v = ω/k; λ = 2π/k; f = ω/2π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.05\sin(200\pi t - 0.5\pi x)$ (SI)। তরঙ্গের বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"400 m/s"},{"key":"b","text":"100 m/s"},{"key":"c","text":"800 m/s"},{"key":"d","text":"$2.5\\times10^{-3}$ m/s"}]$j$::jsonb, 'engine:HP1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.05\sin(200\pi t - 0.5\pi x)$ (SI)। তরঙ্গের বেগ কত?$j$ and x.source_note = 'engine:HP1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ω = 200π, k = 0.5π।
v = ω/k = 400 m/s।

অন্যগুলো কেন নয়:
- **খ:** ভাগ করো।
- **গ:** A common slip value — recheck each step.
- **ঘ:** v = ω/k।

> y = A sin(ωt − kx); v = ω/k; λ = 2π/k; f = ω/2π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.02\sin(100\pi t - 2\pi x)$ (SI)। কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100 Hz"},{"key":"b","text":"25 Hz"},{"key":"c","text":"0.02 Hz"},{"key":"d","text":"50 Hz"}]$j$::jsonb, 'engine:HP1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.02\sin(100\pi t - 2\pi x)$ (SI)। কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ω = 2πf = 100π।
f = 50 Hz।

অন্যগুলো কেন নয়:
- **ক:** ω = 2πf।
- **খ:** A common slip value — recheck each step.
- **গ:** এটা পর্যায়কাল।

> y = A sin(ωt − kx); v = ω/k; λ = 2π/k; f = ω/2π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.04\sin(300\pi t - 3\pi x)$ (SI)। কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"150 Hz"},{"key":"b","text":"75 Hz"},{"key":"c","text":"300 Hz"},{"key":"d","text":"100 Hz"}]$j$::jsonb, 'engine:HP1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.04\sin(300\pi t - 3\pi x)$ (SI)। কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ω = 2πf = 300π।
f = 150 Hz।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** ω = 2πf।
- **ঘ:** এটা তরঙ্গবেগ।

> y = A sin(ωt − kx); v = ω/k; λ = 2π/k; f = ω/2π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.02\sin(100\pi t - 2\pi x)$ (SI)। তরঙ্গের বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50 m/s"},{"key":"b","text":"200 m/s"},{"key":"c","text":"0.02 m/s"},{"key":"d","text":"100 m/s"}]$j$::jsonb, 'engine:HP1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.02\sin(100\pi t - 2\pi x)$ (SI)। তরঙ্গের বেগ কত?$j$ and x.source_note = 'engine:HP1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ω = 100π, k = 2π।
v = ω/k = 50 m/s।

অন্যগুলো কেন নয়:
- **খ:** ভাগ করো।
- **গ:** v = ω/k।
- **ঘ:** A common slip value — recheck each step.

> y = A sin(ωt − kx); v = ω/k; λ = 2π/k; f = ω/2π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.05\sin(200\pi t - 0.5\pi x)$ (SI)। তরঙ্গদৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.25 m"},{"key":"b","text":"0.01 m"},{"key":"c","text":"4 m"},{"key":"d","text":"2 m"}]$j$::jsonb, 'engine:HP1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.05\sin(200\pi t - 0.5\pi x)$ (SI)। তরঙ্গদৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HP1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$k = 2π/λ = 0.5π।
λ = 2/0.5 = 4 m।

অন্যগুলো কেন নয়:
- **ক:** উল্টো।
- **খ:** এটা পর্যায়কাল।
- **ঘ:** k = 2π/λ → λ = 2/0.5।

> y = A sin(ωt − kx); v = ω/k; λ = 2π/k; f = ω/2π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.1\sin(50\pi t - 0.25\pi x)$ (SI)। তরঙ্গদৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 m"},{"key":"b","text":"8 m"},{"key":"c","text":"0.04 m"},{"key":"d","text":"$\\frac{1}{8}$ m"}]$j$::jsonb, 'engine:HP1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.1\sin(50\pi t - 0.25\pi x)$ (SI)। তরঙ্গদৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HP1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$k = 2π/λ = 0.25π।
λ = 2/0.25 = 8 m।

অন্যগুলো কেন নয়:
- **ক:** k = 2π/λ → λ = 2/0.25।
- **গ:** এটা পর্যায়কাল।
- **ঘ:** উল্টো।

> y = A sin(ωt − kx); v = ω/k; λ = 2π/k; f = ω/2π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.04\sin(300\pi t - 3\pi x)$ (SI)। তরঙ্গদৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{3}$ m"},{"key":"b","text":"$\\frac{4}{3}$ m"},{"key":"c","text":"$\\frac{2}{3}$ m"},{"key":"d","text":"1.5 m"}]$j$::jsonb, 'engine:HP1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.04\sin(300\pi t - 3\pi x)$ (SI)। তরঙ্গদৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HP1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$k = 2π/λ = 3π।
λ = 2/3 = $\frac{2}{3}$ m।

অন্যগুলো কেন নয়:
- **ক:** k = 2π/λ → λ = 2/3।
- **খ:** A common slip value — recheck each step.
- **ঘ:** উল্টো।

> y = A sin(ωt − kx); v = ω/k; λ = 2π/k; f = ω/2π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.02\sin(100\pi t - 2\pi x)$ (SI)। তরঙ্গদৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 m"},{"key":"b","text":"0.5 m"},{"key":"c","text":"0.02 m"},{"key":"d","text":"2 m"}]$j$::jsonb, 'engine:HP1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.02\sin(100\pi t - 2\pi x)$ (SI)। তরঙ্গদৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HP1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$k = 2π/λ = 2π।
λ = 2/2 = 1 m।

অন্যগুলো কেন নয়:
- **খ:** k = 2π/λ → λ = 2/2।
- **গ:** এটা পর্যায়কাল।
- **ঘ:** A common slip value — recheck each step.

> y = A sin(ωt − kx); v = ω/k; λ = 2π/k; f = ω/2π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.05\sin(200\pi t - 0.5\pi x)$ (SI)। তরঙ্গের বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"800 m/s"},{"key":"b","text":"400 m/s"},{"key":"c","text":"$2.5\\times10^{-3}$ m/s"},{"key":"d","text":"100 m/s"}]$j$::jsonb, 'engine:HP1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.05\sin(200\pi t - 0.5\pi x)$ (SI)। তরঙ্গের বেগ কত?$j$ and x.source_note = 'engine:HP1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ω = 200π, k = 0.5π।
v = ω/k = 400 m/s।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** v = ω/k।
- **ঘ:** ভাগ করো।

> y = A sin(ωt − kx); v = ω/k; λ = 2π/k; f = ω/2π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.02\sin(100\pi t - 2\pi x)$ (SI)। তরঙ্গের বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50 m/s"},{"key":"b","text":"100 m/s"},{"key":"c","text":"200 m/s"},{"key":"d","text":"0.02 m/s"}]$j$::jsonb, 'engine:HP1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.02\sin(100\pi t - 2\pi x)$ (SI)। তরঙ্গের বেগ কত?$j$ and x.source_note = 'engine:HP1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ω = 100π, k = 2π।
v = ω/k = 50 m/s।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** ভাগ করো।
- **ঘ:** v = ω/k।

> y = A sin(ωt − kx); v = ω/k; λ = 2π/k; f = ω/2π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.02\sin(100\pi t - 2\pi x)$ (SI)। কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100 Hz"},{"key":"b","text":"50 Hz"},{"key":"c","text":"25 Hz"},{"key":"d","text":"0.02 Hz"}]$j$::jsonb, 'engine:HP1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.02\sin(100\pi t - 2\pi x)$ (SI)। কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ω = 2πf = 100π।
f = 50 Hz।

অন্যগুলো কেন নয়:
- **ক:** ω = 2πf।
- **গ:** A common slip value — recheck each step.
- **ঘ:** এটা পর্যায়কাল।

> y = A sin(ωt − kx); v = ω/k; λ = 2π/k; f = ω/2π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.05\sin(200\pi t - 0.5\pi x)$ (SI)। তরঙ্গের বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100 m/s"},{"key":"b","text":"400 m/s"},{"key":"c","text":"800 m/s"},{"key":"d","text":"$2.5\\times10^{-3}$ m/s"}]$j$::jsonb, 'engine:HP1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.05\sin(200\pi t - 0.5\pi x)$ (SI)। তরঙ্গের বেগ কত?$j$ and x.source_note = 'engine:HP1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ω = 200π, k = 0.5π।
v = ω/k = 400 m/s।

অন্যগুলো কেন নয়:
- **ক:** ভাগ করো।
- **গ:** A common slip value — recheck each step.
- **ঘ:** v = ω/k।

> y = A sin(ωt − kx); v = ω/k; λ = 2π/k; f = ω/2π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.05\sin(200\pi t - 0.5\pi x)$ (SI)। তরঙ্গের বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"400 m/s"},{"key":"b","text":"$2.5\\times10^{-3}$ m/s"},{"key":"c","text":"100 m/s"},{"key":"d","text":"800 m/s"}]$j$::jsonb, 'engine:HP1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.05\sin(200\pi t - 0.5\pi x)$ (SI)। তরঙ্গের বেগ কত?$j$ and x.source_note = 'engine:HP1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ω = 200π, k = 0.5π।
v = ω/k = 400 m/s।

অন্যগুলো কেন নয়:
- **খ:** v = ω/k।
- **গ:** ভাগ করো।
- **ঘ:** A common slip value — recheck each step.

> y = A sin(ωt − kx); v = ω/k; λ = 2π/k; f = ω/2π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.04\sin(300\pi t - 3\pi x)$ (SI)। তরঙ্গের বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100 m/s"},{"key":"b","text":"150 m/s"},{"key":"c","text":"900 m/s"},{"key":"d","text":"0.01 m/s"}]$j$::jsonb, 'engine:HP1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.04\sin(300\pi t - 3\pi x)$ (SI)। তরঙ্গের বেগ কত?$j$ and x.source_note = 'engine:HP1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ω = 300π, k = 3π।
v = ω/k = 100 m/s।

অন্যগুলো কেন নয়:
- **খ:** v = ω/k = 300π/(3π)।
- **গ:** ভাগ করো।
- **ঘ:** v = ω/k।

> y = A sin(ωt − kx); v = ω/k; λ = 2π/k; f = ω/2π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.1\sin(50\pi t - 0.25\pi x)$ (SI)। তরঙ্গের বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12.5 m/s"},{"key":"b","text":"$5\\times10^{-3}$ m/s"},{"key":"c","text":"25 m/s"},{"key":"d","text":"200 m/s"}]$j$::jsonb, 'engine:HP1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.1\sin(50\pi t - 0.25\pi x)$ (SI)। তরঙ্গের বেগ কত?$j$ and x.source_note = 'engine:HP1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ω = 50π, k = 0.25π।
v = ω/k = 200 m/s।

অন্যগুলো কেন নয়:
- **ক:** ভাগ করো।
- **খ:** v = ω/k।
- **গ:** v = ω/k = 50π/(0.25π)।

> y = A sin(ωt − kx); v = ω/k; λ = 2π/k; f = ω/2π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.02\sin(100\pi t - 2\pi x)$ (SI)। তরঙ্গের বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100 m/s"},{"key":"b","text":"0.02 m/s"},{"key":"c","text":"50 m/s"},{"key":"d","text":"200 m/s"}]$j$::jsonb, 'engine:HP1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.02\sin(100\pi t - 2\pi x)$ (SI)। তরঙ্গের বেগ কত?$j$ and x.source_note = 'engine:HP1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ω = 100π, k = 2π।
v = ω/k = 50 m/s।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** v = ω/k।
- **ঘ:** ভাগ করো।

> y = A sin(ωt − kx); v = ω/k; λ = 2π/k; f = ω/2π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.05\sin(200\pi t - 0.5\pi x)$ (SI)। তরঙ্গদৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 m"},{"key":"b","text":"4 m"},{"key":"c","text":"0.25 m"},{"key":"d","text":"0.01 m"}]$j$::jsonb, 'engine:HP1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.05\sin(200\pi t - 0.5\pi x)$ (SI)। তরঙ্গদৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HP1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$k = 2π/λ = 0.5π।
λ = 2/0.5 = 4 m।

অন্যগুলো কেন নয়:
- **ক:** k = 2π/λ → λ = 2/0.5।
- **গ:** উল্টো।
- **ঘ:** এটা পর্যায়কাল।

> y = A sin(ωt − kx); v = ω/k; λ = 2π/k; f = ω/2π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.1\sin(50\pi t - 0.25\pi x)$ (SI)। কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"200 Hz"},{"key":"b","text":"50 Hz"},{"key":"c","text":"25 Hz"},{"key":"d","text":"0.04 Hz"}]$j$::jsonb, 'engine:HP1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.1\sin(50\pi t - 0.25\pi x)$ (SI)। কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ω = 2πf = 50π।
f = 25 Hz।

অন্যগুলো কেন নয়:
- **ক:** এটা তরঙ্গবেগ।
- **খ:** ω = 2πf।
- **ঘ:** এটা পর্যায়কাল।

> y = A sin(ωt − kx); v = ω/k; λ = 2π/k; f = ω/2π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.02\sin(100\pi t - 2\pi x)$ (SI)। তরঙ্গের বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.02 m/s"},{"key":"b","text":"200 m/s"},{"key":"c","text":"100 m/s"},{"key":"d","text":"50 m/s"}]$j$::jsonb, 'engine:HP1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.02\sin(100\pi t - 2\pi x)$ (SI)। তরঙ্গের বেগ কত?$j$ and x.source_note = 'engine:HP1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ω = 100π, k = 2π।
v = ω/k = 50 m/s।

অন্যগুলো কেন নয়:
- **ক:** v = ω/k।
- **খ:** ভাগ করো।
- **গ:** A common slip value — recheck each step.

> y = A sin(ωt − kx); v = ω/k; λ = 2π/k; f = ω/2π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.04\sin(300\pi t - 3\pi x)$ (SI)। তরঙ্গের বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"150 m/s"},{"key":"b","text":"0.01 m/s"},{"key":"c","text":"900 m/s"},{"key":"d","text":"100 m/s"}]$j$::jsonb, 'engine:HP1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.04\sin(300\pi t - 3\pi x)$ (SI)। তরঙ্গের বেগ কত?$j$ and x.source_note = 'engine:HP1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ω = 300π, k = 3π।
v = ω/k = 100 m/s।

অন্যগুলো কেন নয়:
- **ক:** v = ω/k = 300π/(3π)।
- **খ:** v = ω/k।
- **গ:** ভাগ করো।

> y = A sin(ωt − kx); v = ω/k; λ = 2π/k; f = ω/2π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.02\sin(100\pi t - 2\pi x)$ (SI)। কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"25 Hz"},{"key":"b","text":"0.02 Hz"},{"key":"c","text":"100 Hz"},{"key":"d","text":"50 Hz"}]$j$::jsonb, 'engine:HP1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.02\sin(100\pi t - 2\pi x)$ (SI)। কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ω = 2πf = 100π।
f = 50 Hz।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** এটা পর্যায়কাল।
- **গ:** ω = 2πf।

> y = A sin(ωt − kx); v = ω/k; λ = 2π/k; f = ω/2π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.04\sin(300\pi t - 3\pi x)$ (SI)। কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"75 Hz"},{"key":"b","text":"300 Hz"},{"key":"c","text":"150 Hz"},{"key":"d","text":"100 Hz"}]$j$::jsonb, 'engine:HP1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.04\sin(300\pi t - 3\pi x)$ (SI)। কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ω = 2πf = 300π।
f = 150 Hz।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** ω = 2πf।
- **ঘ:** এটা তরঙ্গবেগ।

> y = A sin(ωt − kx); v = ω/k; λ = 2π/k; f = ω/2π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.04\sin(300\pi t - 3\pi x)$ (SI)। কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"75 Hz"},{"key":"b","text":"300 Hz"},{"key":"c","text":"100 Hz"},{"key":"d","text":"150 Hz"}]$j$::jsonb, 'engine:HP1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি অগ্রগামী তরঙ্গের সমীকরণ $y = 0.04\sin(300\pi t - 3\pi x)$ (SI)। কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ω = 2πf = 300π।
f = 150 Hz।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** ω = 2πf।
- **গ:** এটা তরঙ্গবেগ।

> y = A sin(ωt − kx); v = ω/k; λ = 2π/k; f = ω/2π।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.9.1.t003', pg_temp.tid('phy1', 9, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.9.1.t003","topic":1,"level":2,"vars":{"l":{"set":[0.5,1,2,4]},"dx":{"set":[0.125,0.25,0.5]}},"variants":[{"stems":["তরঙ্গদৈর্ঘ্য {l} m হলে একই তরঙ্গে {=dx*l} m দূরত্বের দুটি কণার দশা পার্থক্য কত?"],"answer_text":"${=2*dx}\\pi$ rad","distractors":[{"text":"${=dx}\\pi$ rad","why":"δ = (2π/λ)·Δx।"},{"text":"${=4*dx}\\pi$ rad","why":"δ = 2πΔx/λ।"},{"text":"${=dx*l}$ rad","why":"দশা পার্থক্য = (2π/λ) × পথ পার্থক্য।"}],"solution":["δ = (2π/λ)Δx = 2π × {=dx*l}/{l}।","= {=2*dx}π rad।"]}],"concept":["দশা পার্থক্য = (2π/λ) × পথ পার্থক্য।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গদৈর্ঘ্য 0.5 m হলে একই তরঙ্গে $\frac{1}{8}$ m দূরত্বের দুটি কণার দশা পার্থক্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$0.5\\pi$ rad"},{"key":"b","text":"$1\\pi$ rad"},{"key":"c","text":"$\\frac{1}{8}$ rad"},{"key":"d","text":"$0.25\\pi$ rad"}]$j$::jsonb, 'engine:HP1.9.1.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$তরঙ্গদৈর্ঘ্য 0.5 m হলে একই তরঙ্গে $\frac{1}{8}$ m দূরত্বের দুটি কণার দশা পার্থক্য কত?$j$ and x.source_note = 'engine:HP1.9.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$δ = (2π/λ)Δx = 2π × $\frac{1}{8}$/0.5।
= 0.5π rad।

অন্যগুলো কেন নয়:
- **খ:** δ = 2πΔx/λ।
- **গ:** দশা পার্থক্য = (2π/λ) × পথ পার্থক্য।
- **ঘ:** δ = (2π/λ)·Δx।

> দশা পার্থক্য = (2π/λ) × পথ পার্থক্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গদৈর্ঘ্য 1 m হলে একই তরঙ্গে 0.25 m দূরত্বের দুটি কণার দশা পার্থক্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$0.25$ rad"},{"key":"b","text":"$0.25\\pi$ rad"},{"key":"c","text":"$0.5\\pi$ rad"},{"key":"d","text":"$1\\pi$ rad"}]$j$::jsonb, 'engine:HP1.9.1.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$তরঙ্গদৈর্ঘ্য 1 m হলে একই তরঙ্গে 0.25 m দূরত্বের দুটি কণার দশা পার্থক্য কত?$j$ and x.source_note = 'engine:HP1.9.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$δ = (2π/λ)Δx = 2π × 0.25/1।
= 0.5π rad।

অন্যগুলো কেন নয়:
- **ক:** দশা পার্থক্য = (2π/λ) × পথ পার্থক্য।
- **খ:** δ = (2π/λ)·Δx।
- **ঘ:** δ = 2πΔx/λ।

> দশা পার্থক্য = (2π/λ) × পথ পার্থক্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গদৈর্ঘ্য 0.5 m হলে একই তরঙ্গে $\frac{1}{8}$ m দূরত্বের দুটি কণার দশা পার্থক্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$0.25\\pi$ rad"},{"key":"b","text":"$\\frac{1}{8}$ rad"},{"key":"c","text":"$1\\pi$ rad"},{"key":"d","text":"$0.5\\pi$ rad"}]$j$::jsonb, 'engine:HP1.9.1.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$তরঙ্গদৈর্ঘ্য 0.5 m হলে একই তরঙ্গে $\frac{1}{8}$ m দূরত্বের দুটি কণার দশা পার্থক্য কত?$j$ and x.source_note = 'engine:HP1.9.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$δ = (2π/λ)Δx = 2π × $\frac{1}{8}$/0.5।
= 0.5π rad।

অন্যগুলো কেন নয়:
- **ক:** δ = (2π/λ)·Δx।
- **খ:** দশা পার্থক্য = (2π/λ) × পথ পার্থক্য।
- **গ:** δ = 2πΔx/λ।

> দশা পার্থক্য = (2π/λ) × পথ পার্থক্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গদৈর্ঘ্য 2 m হলে একই তরঙ্গে 0.5 m দূরত্বের দুটি কণার দশা পার্থক্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$0.25\\pi$ rad"},{"key":"b","text":"$0.5\\pi$ rad"},{"key":"c","text":"$1\\pi$ rad"},{"key":"d","text":"$0.5$ rad"}]$j$::jsonb, 'engine:HP1.9.1.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$তরঙ্গদৈর্ঘ্য 2 m হলে একই তরঙ্গে 0.5 m দূরত্বের দুটি কণার দশা পার্থক্য কত?$j$ and x.source_note = 'engine:HP1.9.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$δ = (2π/λ)Δx = 2π × 0.5/2।
= 0.5π rad।

অন্যগুলো কেন নয়:
- **ক:** δ = (2π/λ)·Δx।
- **গ:** δ = 2πΔx/λ।
- **ঘ:** দশা পার্থক্য = (2π/λ) × পথ পার্থক্য।

> দশা পার্থক্য = (2π/λ) × পথ পার্থক্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গদৈর্ঘ্য 4 m হলে একই তরঙ্গে 1 m দূরত্বের দুটি কণার দশা পার্থক্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$0.25\\pi$ rad"},{"key":"b","text":"$1\\pi$ rad"},{"key":"c","text":"$1$ rad"},{"key":"d","text":"$0.5\\pi$ rad"}]$j$::jsonb, 'engine:HP1.9.1.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$তরঙ্গদৈর্ঘ্য 4 m হলে একই তরঙ্গে 1 m দূরত্বের দুটি কণার দশা পার্থক্য কত?$j$ and x.source_note = 'engine:HP1.9.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$δ = (2π/λ)Δx = 2π × 1/4।
= 0.5π rad।

অন্যগুলো কেন নয়:
- **ক:** δ = (2π/λ)·Δx।
- **খ:** δ = 2πΔx/λ।
- **গ:** দশা পার্থক্য = (2π/λ) × পথ পার্থক্য।

> দশা পার্থক্য = (2π/λ) × পথ পার্থক্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গদৈর্ঘ্য 2 m হলে একই তরঙ্গে 0.25 m দূরত্বের দুটি কণার দশা পার্থক্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{8}\\pi$ rad"},{"key":"b","text":"$0.5\\pi$ rad"},{"key":"c","text":"$0.25$ rad"},{"key":"d","text":"$0.25\\pi$ rad"}]$j$::jsonb, 'engine:HP1.9.1.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$তরঙ্গদৈর্ঘ্য 2 m হলে একই তরঙ্গে 0.25 m দূরত্বের দুটি কণার দশা পার্থক্য কত?$j$ and x.source_note = 'engine:HP1.9.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$δ = (2π/λ)Δx = 2π × 0.25/2।
= 0.25π rad।

অন্যগুলো কেন নয়:
- **ক:** δ = (2π/λ)·Δx।
- **খ:** δ = 2πΔx/λ।
- **গ:** দশা পার্থক্য = (2π/λ) × পথ পার্থক্য।

> দশা পার্থক্য = (2π/λ) × পথ পার্থক্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গদৈর্ঘ্য 0.5 m হলে একই তরঙ্গে 0.25 m দূরত্বের দুটি কণার দশা পার্থক্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$1\\pi$ rad"},{"key":"b","text":"$0.25$ rad"},{"key":"c","text":"$0.5\\pi$ rad"},{"key":"d","text":"$2\\pi$ rad"}]$j$::jsonb, 'engine:HP1.9.1.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$তরঙ্গদৈর্ঘ্য 0.5 m হলে একই তরঙ্গে 0.25 m দূরত্বের দুটি কণার দশা পার্থক্য কত?$j$ and x.source_note = 'engine:HP1.9.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$δ = (2π/λ)Δx = 2π × 0.25/0.5।
= 1π rad।

অন্যগুলো কেন নয়:
- **খ:** দশা পার্থক্য = (2π/λ) × পথ পার্থক্য।
- **গ:** δ = (2π/λ)·Δx।
- **ঘ:** δ = 2πΔx/λ।

> দশা পার্থক্য = (2π/λ) × পথ পার্থক্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গদৈর্ঘ্য 4 m হলে একই তরঙ্গে 2 m দূরত্বের দুটি কণার দশা পার্থক্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$1\\pi$ rad"},{"key":"b","text":"$0.5\\pi$ rad"},{"key":"c","text":"$2\\pi$ rad"},{"key":"d","text":"$2$ rad"}]$j$::jsonb, 'engine:HP1.9.1.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$তরঙ্গদৈর্ঘ্য 4 m হলে একই তরঙ্গে 2 m দূরত্বের দুটি কণার দশা পার্থক্য কত?$j$ and x.source_note = 'engine:HP1.9.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$δ = (2π/λ)Δx = 2π × 2/4।
= 1π rad।

অন্যগুলো কেন নয়:
- **খ:** δ = (2π/λ)·Δx।
- **গ:** δ = 2πΔx/λ।
- **ঘ:** দশা পার্থক্য = (2π/λ) × পথ পার্থক্য।

> দশা পার্থক্য = (2π/λ) × পথ পার্থক্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গদৈর্ঘ্য 0.5 m হলে একই তরঙ্গে 0.25 m দূরত্বের দুটি কণার দশা পার্থক্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$1\\pi$ rad"},{"key":"b","text":"$0.25$ rad"},{"key":"c","text":"$2\\pi$ rad"},{"key":"d","text":"$0.5\\pi$ rad"}]$j$::jsonb, 'engine:HP1.9.1.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$তরঙ্গদৈর্ঘ্য 0.5 m হলে একই তরঙ্গে 0.25 m দূরত্বের দুটি কণার দশা পার্থক্য কত?$j$ and x.source_note = 'engine:HP1.9.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$δ = (2π/λ)Δx = 2π × 0.25/0.5।
= 1π rad।

অন্যগুলো কেন নয়:
- **খ:** দশা পার্থক্য = (2π/λ) × পথ পার্থক্য।
- **গ:** δ = 2πΔx/λ।
- **ঘ:** δ = (2π/λ)·Δx।

> দশা পার্থক্য = (2π/λ) × পথ পার্থক্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গদৈর্ঘ্য 1 m হলে একই তরঙ্গে $\frac{1}{8}$ m দূরত্বের দুটি কণার দশা পার্থক্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{8}\\pi$ rad"},{"key":"b","text":"$0.5\\pi$ rad"},{"key":"c","text":"$0.25\\pi$ rad"},{"key":"d","text":"$\\frac{1}{8}$ rad"}]$j$::jsonb, 'engine:HP1.9.1.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$তরঙ্গদৈর্ঘ্য 1 m হলে একই তরঙ্গে $\frac{1}{8}$ m দূরত্বের দুটি কণার দশা পার্থক্য কত?$j$ and x.source_note = 'engine:HP1.9.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$δ = (2π/λ)Δx = 2π × $\frac{1}{8}$/1।
= 0.25π rad।

অন্যগুলো কেন নয়:
- **ক:** δ = (2π/λ)·Δx।
- **খ:** δ = 2πΔx/λ।
- **ঘ:** দশা পার্থক্য = (2π/λ) × পথ পার্থক্য।

> দশা পার্থক্য = (2π/λ) × পথ পার্থক্য।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.9.2.p001', pg_temp.tid('phy1', 9, 2), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HP1.9.2.p001","topic":2,"level":2,"stems":{"pick_true":["তরঙ্গ সম্পর্কে কোনটি সঠিক?"],"pick_false":["তরঙ্গ সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"শব্দ বায়ুতে অনুদৈর্ঘ্য তরঙ্গ।","why":"সংকোচন-প্রসারণ।"},{"text":"শব্দ শূন্য মাধ্যমে চলতে পারে না।","why":"মাধ্যম লাগে।"},{"text":"তরঙ্গ শক্তি বহন করে, পদার্থ নয়।","why":"কণা নিজ অবস্থানে কাঁপে।"},{"text":"গঠনমূলক ব্যতিচারে পথ পার্থক্য nλ।","why":"দশা মেলে।"},{"text":"ধ্বংসাত্মক ব্যতিচারে পথ পার্থক্য (2n+1)λ/2।","why":"দশা উল্টো।"}],"false":[{"text":"আলো একটি অনুদৈর্ঘ্য তরঙ্গ।","why":"আলো আড় তরঙ্গ।"},{"text":"তরঙ্গের সাথে মাধ্যমের কণা সামনে এগিয়ে যায়।","why":"কণা শুধু কাঁপে।"},{"text":"শব্দের বেগ শূন্য মাধ্যমে সবচেয়ে বেশি।","why":"শূন্যে শব্দ চলে না।"},{"text":"ধ্বংসাত্মক ব্যতিচারে পথ পার্থক্য nλ।","why":"সেটা গঠনমূলক।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ধ্বংসাত্মক ব্যতিচারে পথ পার্থক্য (2n+1)λ/2।"},{"key":"b","text":"আলো একটি অনুদৈর্ঘ্য তরঙ্গ।"},{"key":"c","text":"ধ্বংসাত্মক ব্যতিচারে পথ পার্থক্য nλ।"},{"key":"d","text":"তরঙ্গের সাথে মাধ্যমের কণা সামনে এগিয়ে যায়।"}]$j$::jsonb, 'engine:HP1.9.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 2) and not exists (select 1 from questions x where x.body = $j$তরঙ্গ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.9.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: দশা উল্টো।

অন্যগুলো কেন নয়:
- **খ:** False: আলো আড় তরঙ্গ।
- **গ:** False: সেটা গঠনমূলক।
- **ঘ:** False: কণা শুধু কাঁপে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ধ্বংসাত্মক ব্যতিচারে পথ পার্থক্য nλ।"},{"key":"b","text":"তরঙ্গের সাথে মাধ্যমের কণা সামনে এগিয়ে যায়।"},{"key":"c","text":"আলো একটি অনুদৈর্ঘ্য তরঙ্গ।"},{"key":"d","text":"ধ্বংসাত্মক ব্যতিচারে পথ পার্থক্য (2n+1)λ/2।"}]$j$::jsonb, 'engine:HP1.9.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 2) and not exists (select 1 from questions x where x.body = $j$তরঙ্গ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.9.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: দশা উল্টো।

অন্যগুলো কেন নয়:
- **ক:** False: সেটা গঠনমূলক।
- **খ:** False: কণা শুধু কাঁপে।
- **গ:** False: আলো আড় তরঙ্গ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"গঠনমূলক ব্যতিচারে পথ পার্থক্য nλ।"},{"key":"b","text":"শব্দ শূন্য মাধ্যমে চলতে পারে না।"},{"key":"c","text":"তরঙ্গের সাথে মাধ্যমের কণা সামনে এগিয়ে যায়।"},{"key":"d","text":"শব্দ বায়ুতে অনুদৈর্ঘ্য তরঙ্গ।"}]$j$::jsonb, 'engine:HP1.9.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 2) and not exists (select 1 from questions x where x.body = $j$তরঙ্গ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.9.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: কণা শুধু কাঁপে।

অন্যগুলো কেন নয়:
- **ক:** True: দশা মেলে।
- **খ:** True: মাধ্যম লাগে।
- **ঘ:** True: সংকোচন-প্রসারণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"তরঙ্গের সাথে মাধ্যমের কণা সামনে এগিয়ে যায়।"},{"key":"b","text":"শব্দের বেগ শূন্য মাধ্যমে সবচেয়ে বেশি।"},{"key":"c","text":"ধ্বংসাত্মক ব্যতিচারে পথ পার্থক্য (2n+1)λ/2।"},{"key":"d","text":"আলো একটি অনুদৈর্ঘ্য তরঙ্গ।"}]$j$::jsonb, 'engine:HP1.9.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 2) and not exists (select 1 from questions x where x.body = $j$তরঙ্গ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.9.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: দশা উল্টো।

অন্যগুলো কেন নয়:
- **ক:** False: কণা শুধু কাঁপে।
- **খ:** False: শূন্যে শব্দ চলে না।
- **ঘ:** False: আলো আড় তরঙ্গ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"তরঙ্গ শক্তি বহন করে, পদার্থ নয়।"},{"key":"b","text":"শব্দ শূন্য মাধ্যমে চলতে পারে না।"},{"key":"c","text":"গঠনমূলক ব্যতিচারে পথ পার্থক্য nλ।"},{"key":"d","text":"ধ্বংসাত্মক ব্যতিচারে পথ পার্থক্য nλ।"}]$j$::jsonb, 'engine:HP1.9.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 2) and not exists (select 1 from questions x where x.body = $j$তরঙ্গ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.9.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: সেটা গঠনমূলক।

অন্যগুলো কেন নয়:
- **ক:** True: কণা নিজ অবস্থানে কাঁপে।
- **খ:** True: মাধ্যম লাগে।
- **গ:** True: দশা মেলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"শব্দ শূন্য মাধ্যমে চলতে পারে না।"},{"key":"b","text":"শব্দের বেগ শূন্য মাধ্যমে সবচেয়ে বেশি।"},{"key":"c","text":"গঠনমূলক ব্যতিচারে পথ পার্থক্য nλ।"},{"key":"d","text":"তরঙ্গ শক্তি বহন করে, পদার্থ নয়।"}]$j$::jsonb, 'engine:HP1.9.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 2) and not exists (select 1 from questions x where x.body = $j$তরঙ্গ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.9.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: শূন্যে শব্দ চলে না।

অন্যগুলো কেন নয়:
- **ক:** True: মাধ্যম লাগে।
- **গ:** True: দশা মেলে।
- **ঘ:** True: কণা নিজ অবস্থানে কাঁপে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"আলো একটি অনুদৈর্ঘ্য তরঙ্গ।"},{"key":"b","text":"তরঙ্গ শক্তি বহন করে, পদার্থ নয়।"},{"key":"c","text":"ধ্বংসাত্মক ব্যতিচারে পথ পার্থক্য (2n+1)λ/2।"},{"key":"d","text":"শব্দ বায়ুতে অনুদৈর্ঘ্য তরঙ্গ।"}]$j$::jsonb, 'engine:HP1.9.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 2) and not exists (select 1 from questions x where x.body = $j$তরঙ্গ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.9.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: আলো আড় তরঙ্গ।

অন্যগুলো কেন নয়:
- **খ:** True: কণা নিজ অবস্থানে কাঁপে।
- **গ:** True: দশা উল্টো।
- **ঘ:** True: সংকোচন-প্রসারণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ধ্বংসাত্মক ব্যতিচারে পথ পার্থক্য (2n+1)λ/2।"},{"key":"b","text":"ধ্বংসাত্মক ব্যতিচারে পথ পার্থক্য nλ।"},{"key":"c","text":"তরঙ্গ শক্তি বহন করে, পদার্থ নয়।"},{"key":"d","text":"শব্দ শূন্য মাধ্যমে চলতে পারে না।"}]$j$::jsonb, 'engine:HP1.9.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 2) and not exists (select 1 from questions x where x.body = $j$তরঙ্গ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.9.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: সেটা গঠনমূলক।

অন্যগুলো কেন নয়:
- **ক:** True: দশা উল্টো।
- **গ:** True: কণা নিজ অবস্থানে কাঁপে।
- **ঘ:** True: মাধ্যম লাগে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"আলো একটি অনুদৈর্ঘ্য তরঙ্গ।"},{"key":"b","text":"গঠনমূলক ব্যতিচারে পথ পার্থক্য nλ।"},{"key":"c","text":"শব্দের বেগ শূন্য মাধ্যমে সবচেয়ে বেশি।"},{"key":"d","text":"ধ্বংসাত্মক ব্যতিচারে পথ পার্থক্য nλ।"}]$j$::jsonb, 'engine:HP1.9.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 2) and not exists (select 1 from questions x where x.body = $j$তরঙ্গ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.9.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: দশা মেলে।

অন্যগুলো কেন নয়:
- **ক:** False: আলো আড় তরঙ্গ।
- **গ:** False: শূন্যে শব্দ চলে না।
- **ঘ:** False: সেটা গঠনমূলক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ধ্বংসাত্মক ব্যতিচারে পথ পার্থক্য (2n+1)λ/2।"},{"key":"b","text":"আলো একটি অনুদৈর্ঘ্য তরঙ্গ।"},{"key":"c","text":"শব্দের বেগ শূন্য মাধ্যমে সবচেয়ে বেশি।"},{"key":"d","text":"ধ্বংসাত্মক ব্যতিচারে পথ পার্থক্য nλ।"}]$j$::jsonb, 'engine:HP1.9.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 2) and not exists (select 1 from questions x where x.body = $j$তরঙ্গ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.9.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: দশা উল্টো।

অন্যগুলো কেন নয়:
- **খ:** False: আলো আড় তরঙ্গ।
- **গ:** False: শূন্যে শব্দ চলে না।
- **ঘ:** False: সেটা গঠনমূলক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ধ্বংসাত্মক ব্যতিচারে পথ পার্থক্য nλ।"},{"key":"b","text":"তরঙ্গের সাথে মাধ্যমের কণা সামনে এগিয়ে যায়।"},{"key":"c","text":"গঠনমূলক ব্যতিচারে পথ পার্থক্য nλ।"},{"key":"d","text":"শব্দের বেগ শূন্য মাধ্যমে সবচেয়ে বেশি।"}]$j$::jsonb, 'engine:HP1.9.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 2) and not exists (select 1 from questions x where x.body = $j$তরঙ্গ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.9.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: দশা মেলে।

অন্যগুলো কেন নয়:
- **ক:** False: সেটা গঠনমূলক।
- **খ:** False: কণা শুধু কাঁপে।
- **ঘ:** False: শূন্যে শব্দ চলে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"শব্দের বেগ শূন্য মাধ্যমে সবচেয়ে বেশি।"},{"key":"b","text":"ধ্বংসাত্মক ব্যতিচারে পথ পার্থক্য nλ।"},{"key":"c","text":"আলো একটি অনুদৈর্ঘ্য তরঙ্গ।"},{"key":"d","text":"গঠনমূলক ব্যতিচারে পথ পার্থক্য nλ।"}]$j$::jsonb, 'engine:HP1.9.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 2) and not exists (select 1 from questions x where x.body = $j$তরঙ্গ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.9.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: দশা মেলে।

অন্যগুলো কেন নয়:
- **ক:** False: শূন্যে শব্দ চলে না।
- **খ:** False: সেটা গঠনমূলক।
- **গ:** False: আলো আড় তরঙ্গ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ধ্বংসাত্মক ব্যতিচারে পথ পার্থক্য nλ।"},{"key":"b","text":"তরঙ্গ শক্তি বহন করে, পদার্থ নয়।"},{"key":"c","text":"শব্দের বেগ শূন্য মাধ্যমে সবচেয়ে বেশি।"},{"key":"d","text":"আলো একটি অনুদৈর্ঘ্য তরঙ্গ।"}]$j$::jsonb, 'engine:HP1.9.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 2) and not exists (select 1 from questions x where x.body = $j$তরঙ্গ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.9.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: কণা নিজ অবস্থানে কাঁপে।

অন্যগুলো কেন নয়:
- **ক:** False: সেটা গঠনমূলক।
- **গ:** False: শূন্যে শব্দ চলে না।
- **ঘ:** False: আলো আড় তরঙ্গ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ধ্বংসাত্মক ব্যতিচারে পথ পার্থক্য nλ।"},{"key":"b","text":"ধ্বংসাত্মক ব্যতিচারে পথ পার্থক্য (2n+1)λ/2।"},{"key":"c","text":"আলো একটি অনুদৈর্ঘ্য তরঙ্গ।"},{"key":"d","text":"তরঙ্গের সাথে মাধ্যমের কণা সামনে এগিয়ে যায়।"}]$j$::jsonb, 'engine:HP1.9.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 2) and not exists (select 1 from questions x where x.body = $j$তরঙ্গ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.9.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: দশা উল্টো।

অন্যগুলো কেন নয়:
- **ক:** False: সেটা গঠনমূলক।
- **গ:** False: আলো আড় তরঙ্গ।
- **ঘ:** False: কণা শুধু কাঁপে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"শব্দ শূন্য মাধ্যমে চলতে পারে না।"},{"key":"b","text":"শব্দ বায়ুতে অনুদৈর্ঘ্য তরঙ্গ।"},{"key":"c","text":"ধ্বংসাত্মক ব্যতিচারে পথ পার্থক্য nλ।"},{"key":"d","text":"ধ্বংসাত্মক ব্যতিচারে পথ পার্থক্য (2n+1)λ/2।"}]$j$::jsonb, 'engine:HP1.9.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 2) and not exists (select 1 from questions x where x.body = $j$তরঙ্গ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.9.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: সেটা গঠনমূলক।

অন্যগুলো কেন নয়:
- **ক:** True: মাধ্যম লাগে।
- **খ:** True: সংকোচন-প্রসারণ।
- **ঘ:** True: দশা উল্টো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"শব্দের বেগ শূন্য মাধ্যমে সবচেয়ে বেশি।"},{"key":"b","text":"ধ্বংসাত্মক ব্যতিচারে পথ পার্থক্য nλ।"},{"key":"c","text":"তরঙ্গ শক্তি বহন করে, পদার্থ নয়।"},{"key":"d","text":"তরঙ্গের সাথে মাধ্যমের কণা সামনে এগিয়ে যায়।"}]$j$::jsonb, 'engine:HP1.9.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 2) and not exists (select 1 from questions x where x.body = $j$তরঙ্গ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.9.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: কণা নিজ অবস্থানে কাঁপে।

অন্যগুলো কেন নয়:
- **ক:** False: শূন্যে শব্দ চলে না।
- **খ:** False: সেটা গঠনমূলক।
- **ঘ:** False: কণা শুধু কাঁপে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"শব্দ বায়ুতে অনুদৈর্ঘ্য তরঙ্গ।"},{"key":"b","text":"ধ্বংসাত্মক ব্যতিচারে পথ পার্থক্য (2n+1)λ/2।"},{"key":"c","text":"আলো একটি অনুদৈর্ঘ্য তরঙ্গ।"},{"key":"d","text":"তরঙ্গ শক্তি বহন করে, পদার্থ নয়।"}]$j$::jsonb, 'engine:HP1.9.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 2) and not exists (select 1 from questions x where x.body = $j$তরঙ্গ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.9.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: আলো আড় তরঙ্গ।

অন্যগুলো কেন নয়:
- **ক:** True: সংকোচন-প্রসারণ।
- **খ:** True: দশা উল্টো।
- **ঘ:** True: কণা নিজ অবস্থানে কাঁপে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ধ্বংসাত্মক ব্যতিচারে পথ পার্থক্য (2n+1)λ/2।"},{"key":"b","text":"আলো একটি অনুদৈর্ঘ্য তরঙ্গ।"},{"key":"c","text":"শব্দ শূন্য মাধ্যমে চলতে পারে না।"},{"key":"d","text":"শব্দ বায়ুতে অনুদৈর্ঘ্য তরঙ্গ।"}]$j$::jsonb, 'engine:HP1.9.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 2) and not exists (select 1 from questions x where x.body = $j$তরঙ্গ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.9.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: আলো আড় তরঙ্গ।

অন্যগুলো কেন নয়:
- **ক:** True: দশা উল্টো।
- **গ:** True: মাধ্যম লাগে।
- **ঘ:** True: সংকোচন-প্রসারণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"শব্দের বেগ শূন্য মাধ্যমে সবচেয়ে বেশি।"},{"key":"b","text":"ধ্বংসাত্মক ব্যতিচারে পথ পার্থক্য nλ।"},{"key":"c","text":"গঠনমূলক ব্যতিচারে পথ পার্থক্য nλ।"},{"key":"d","text":"তরঙ্গের সাথে মাধ্যমের কণা সামনে এগিয়ে যায়।"}]$j$::jsonb, 'engine:HP1.9.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 2) and not exists (select 1 from questions x where x.body = $j$তরঙ্গ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.9.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: দশা মেলে।

অন্যগুলো কেন নয়:
- **ক:** False: শূন্যে শব্দ চলে না।
- **খ:** False: সেটা গঠনমূলক।
- **ঘ:** False: কণা শুধু কাঁপে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"শব্দের বেগ শূন্য মাধ্যমে সবচেয়ে বেশি।"},{"key":"b","text":"শব্দ শূন্য মাধ্যমে চলতে পারে না।"},{"key":"c","text":"তরঙ্গ শক্তি বহন করে, পদার্থ নয়।"},{"key":"d","text":"গঠনমূলক ব্যতিচারে পথ পার্থক্য nλ।"}]$j$::jsonb, 'engine:HP1.9.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 2) and not exists (select 1 from questions x where x.body = $j$তরঙ্গ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.9.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: শূন্যে শব্দ চলে না।

অন্যগুলো কেন নয়:
- **খ:** True: মাধ্যম লাগে।
- **গ:** True: কণা নিজ অবস্থানে কাঁপে।
- **ঘ:** True: দশা মেলে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.9.3.t001', pg_temp.tid('phy1', 9, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.9.3.t001","topic":3,"level":2,"vars":{"l":{"set":[0.2,0.4,0.5,1]}},"variants":[{"stems":["একটি স্থির তরঙ্গের তরঙ্গদৈর্ঘ্য {l} m। পরপর দুটি নিস্পন্দ বিন্দুর দূরত্ব কত?"],"answer":"l/2","unit":"m","format":"auto","distractors":[{"expr":"l","why":"পরপর দুটি নিস্পন্দ বিন্দু λ/2 দূরে।"},{"expr":"l/4","why":"সেটা নিস্পন্দ থেকে সুস্পন্দ বিন্দু।"},{"expr":"2*l","why":"λ/2।"}],"solution":["নিস্পন্দ–নিস্পন্দ = λ/2 = {=l/2} m।"]},{"stems":["একটি স্থির তরঙ্গের তরঙ্গদৈর্ঘ্য {l} m। একটি নিস্পন্দ বিন্দু থেকে পাশের সুস্পন্দ বিন্দুর দূরত্ব কত?"],"answer":"l/4","unit":"m","format":"auto","distractors":[{"expr":"l/2","why":"সেটা দুটি নিস্পন্দের মাঝে।"},{"expr":"l","why":"λ/4।"},{"expr":"l/8","why":"λ/4।"}],"solution":["নিস্পন্দ–সুস্পন্দ = λ/4 = {=l/4} m।"]}],"concept":["N–N = A–A = λ/2; N–A = λ/4।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্থির তরঙ্গের তরঙ্গদৈর্ঘ্য 0.5 m। পরপর দুটি নিস্পন্দ বিন্দুর দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 m"},{"key":"b","text":"0.25 m"},{"key":"c","text":"0.5 m"},{"key":"d","text":"$\\frac{1}{8}$ m"}]$j$::jsonb, 'engine:HP1.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি স্থির তরঙ্গের তরঙ্গদৈর্ঘ্য 0.5 m। পরপর দুটি নিস্পন্দ বিন্দুর দূরত্ব কত?$j$ and x.source_note = 'engine:HP1.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$নিস্পন্দ–নিস্পন্দ = λ/2 = 0.25 m।

অন্যগুলো কেন নয়:
- **ক:** λ/2।
- **গ:** পরপর দুটি নিস্পন্দ বিন্দু λ/2 দূরে।
- **ঘ:** সেটা নিস্পন্দ থেকে সুস্পন্দ বিন্দু।

> N–N = A–A = λ/2; N–A = λ/4।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্থির তরঙ্গের তরঙ্গদৈর্ঘ্য 0.5 m। একটি নিস্পন্দ বিন্দু থেকে পাশের সুস্পন্দ বিন্দুর দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{8}$ m"},{"key":"b","text":"0.5 m"},{"key":"c","text":"$\\frac{9}{8}$ m"},{"key":"d","text":"0.25 m"}]$j$::jsonb, 'engine:HP1.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি স্থির তরঙ্গের তরঙ্গদৈর্ঘ্য 0.5 m। একটি নিস্পন্দ বিন্দু থেকে পাশের সুস্পন্দ বিন্দুর দূরত্ব কত?$j$ and x.source_note = 'engine:HP1.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$নিস্পন্দ–সুস্পন্দ = λ/4 = $\frac{1}{8}$ m।

অন্যগুলো কেন নয়:
- **খ:** λ/4।
- **গ:** A common slip value — recheck each step.
- **ঘ:** সেটা দুটি নিস্পন্দের মাঝে।

> N–N = A–A = λ/2; N–A = λ/4।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্থির তরঙ্গের তরঙ্গদৈর্ঘ্য 1 m। একটি নিস্পন্দ বিন্দু থেকে পাশের সুস্পন্দ বিন্দুর দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.25 m"},{"key":"b","text":"$\\frac{1}{8}$ m"},{"key":"c","text":"0.5 m"},{"key":"d","text":"1 m"}]$j$::jsonb, 'engine:HP1.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি স্থির তরঙ্গের তরঙ্গদৈর্ঘ্য 1 m। একটি নিস্পন্দ বিন্দু থেকে পাশের সুস্পন্দ বিন্দুর দূরত্ব কত?$j$ and x.source_note = 'engine:HP1.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$নিস্পন্দ–সুস্পন্দ = λ/4 = 0.25 m।

অন্যগুলো কেন নয়:
- **খ:** λ/4।
- **গ:** সেটা দুটি নিস্পন্দের মাঝে।
- **ঘ:** λ/4।

> N–N = A–A = λ/2; N–A = λ/4।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্থির তরঙ্গের তরঙ্গদৈর্ঘ্য 0.2 m। একটি নিস্পন্দ বিন্দু থেকে পাশের সুস্পন্দ বিন্দুর দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.05 m"},{"key":"b","text":"$2.5\\times10^{-2}$ m"},{"key":"c","text":"0.1 m"},{"key":"d","text":"0.2 m"}]$j$::jsonb, 'engine:HP1.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি স্থির তরঙ্গের তরঙ্গদৈর্ঘ্য 0.2 m। একটি নিস্পন্দ বিন্দু থেকে পাশের সুস্পন্দ বিন্দুর দূরত্ব কত?$j$ and x.source_note = 'engine:HP1.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$নিস্পন্দ–সুস্পন্দ = λ/4 = 0.05 m।

অন্যগুলো কেন নয়:
- **খ:** λ/4।
- **গ:** সেটা দুটি নিস্পন্দের মাঝে।
- **ঘ:** λ/4।

> N–N = A–A = λ/2; N–A = λ/4।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্থির তরঙ্গের তরঙ্গদৈর্ঘ্য 0.4 m। পরপর দুটি নিস্পন্দ বিন্দুর দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.2 m"},{"key":"b","text":"0.1 m"},{"key":"c","text":"0.8 m"},{"key":"d","text":"0.4 m"}]$j$::jsonb, 'engine:HP1.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি স্থির তরঙ্গের তরঙ্গদৈর্ঘ্য 0.4 m। পরপর দুটি নিস্পন্দ বিন্দুর দূরত্ব কত?$j$ and x.source_note = 'engine:HP1.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$নিস্পন্দ–নিস্পন্দ = λ/2 = 0.2 m।

অন্যগুলো কেন নয়:
- **খ:** সেটা নিস্পন্দ থেকে সুস্পন্দ বিন্দু।
- **গ:** λ/2।
- **ঘ:** পরপর দুটি নিস্পন্দ বিন্দু λ/2 দূরে।

> N–N = A–A = λ/2; N–A = λ/4।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্থির তরঙ্গের তরঙ্গদৈর্ঘ্য 0.4 m। একটি নিস্পন্দ বিন্দু থেকে পাশের সুস্পন্দ বিন্দুর দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.1 m"},{"key":"b","text":"0.05 m"},{"key":"c","text":"0.4 m"},{"key":"d","text":"0.2 m"}]$j$::jsonb, 'engine:HP1.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি স্থির তরঙ্গের তরঙ্গদৈর্ঘ্য 0.4 m। একটি নিস্পন্দ বিন্দু থেকে পাশের সুস্পন্দ বিন্দুর দূরত্ব কত?$j$ and x.source_note = 'engine:HP1.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$নিস্পন্দ–সুস্পন্দ = λ/4 = 0.1 m।

অন্যগুলো কেন নয়:
- **খ:** λ/4।
- **গ:** λ/4।
- **ঘ:** সেটা দুটি নিস্পন্দের মাঝে।

> N–N = A–A = λ/2; N–A = λ/4।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্থির তরঙ্গের তরঙ্গদৈর্ঘ্য 0.4 m। একটি নিস্পন্দ বিন্দু থেকে পাশের সুস্পন্দ বিন্দুর দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.1 m"},{"key":"b","text":"0.4 m"},{"key":"c","text":"0.2 m"},{"key":"d","text":"0.05 m"}]$j$::jsonb, 'engine:HP1.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি স্থির তরঙ্গের তরঙ্গদৈর্ঘ্য 0.4 m। একটি নিস্পন্দ বিন্দু থেকে পাশের সুস্পন্দ বিন্দুর দূরত্ব কত?$j$ and x.source_note = 'engine:HP1.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$নিস্পন্দ–সুস্পন্দ = λ/4 = 0.1 m।

অন্যগুলো কেন নয়:
- **খ:** λ/4।
- **গ:** সেটা দুটি নিস্পন্দের মাঝে।
- **ঘ:** λ/4।

> N–N = A–A = λ/2; N–A = λ/4।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্থির তরঙ্গের তরঙ্গদৈর্ঘ্য 0.4 m। পরপর দুটি নিস্পন্দ বিন্দুর দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.8 m"},{"key":"b","text":"0.4 m"},{"key":"c","text":"0.1 m"},{"key":"d","text":"0.2 m"}]$j$::jsonb, 'engine:HP1.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি স্থির তরঙ্গের তরঙ্গদৈর্ঘ্য 0.4 m। পরপর দুটি নিস্পন্দ বিন্দুর দূরত্ব কত?$j$ and x.source_note = 'engine:HP1.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$নিস্পন্দ–নিস্পন্দ = λ/2 = 0.2 m।

অন্যগুলো কেন নয়:
- **ক:** λ/2।
- **খ:** পরপর দুটি নিস্পন্দ বিন্দু λ/2 দূরে।
- **গ:** সেটা নিস্পন্দ থেকে সুস্পন্দ বিন্দু।

> N–N = A–A = λ/2; N–A = λ/4।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্থির তরঙ্গের তরঙ্গদৈর্ঘ্য 1 m। একটি নিস্পন্দ বিন্দু থেকে পাশের সুস্পন্দ বিন্দুর দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.5 m"},{"key":"b","text":"1 m"},{"key":"c","text":"0.25 m"},{"key":"d","text":"$\\frac{1}{8}$ m"}]$j$::jsonb, 'engine:HP1.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি স্থির তরঙ্গের তরঙ্গদৈর্ঘ্য 1 m। একটি নিস্পন্দ বিন্দু থেকে পাশের সুস্পন্দ বিন্দুর দূরত্ব কত?$j$ and x.source_note = 'engine:HP1.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$নিস্পন্দ–সুস্পন্দ = λ/4 = 0.25 m।

অন্যগুলো কেন নয়:
- **ক:** সেটা দুটি নিস্পন্দের মাঝে।
- **খ:** λ/4।
- **ঘ:** λ/4।

> N–N = A–A = λ/2; N–A = λ/4।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্থির তরঙ্গের তরঙ্গদৈর্ঘ্য 0.2 m। একটি নিস্পন্দ বিন্দু থেকে পাশের সুস্পন্দ বিন্দুর দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.1 m"},{"key":"b","text":"0.2 m"},{"key":"c","text":"$2.5\\times10^{-2}$ m"},{"key":"d","text":"0.05 m"}]$j$::jsonb, 'engine:HP1.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি স্থির তরঙ্গের তরঙ্গদৈর্ঘ্য 0.2 m। একটি নিস্পন্দ বিন্দু থেকে পাশের সুস্পন্দ বিন্দুর দূরত্ব কত?$j$ and x.source_note = 'engine:HP1.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$নিস্পন্দ–সুস্পন্দ = λ/4 = 0.05 m।

অন্যগুলো কেন নয়:
- **ক:** সেটা দুটি নিস্পন্দের মাঝে।
- **খ:** λ/4।
- **গ:** λ/4।

> N–N = A–A = λ/2; N–A = λ/4।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্থির তরঙ্গের তরঙ্গদৈর্ঘ্য 0.4 m। একটি নিস্পন্দ বিন্দু থেকে পাশের সুস্পন্দ বিন্দুর দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.4 m"},{"key":"b","text":"0.1 m"},{"key":"c","text":"0.05 m"},{"key":"d","text":"0.2 m"}]$j$::jsonb, 'engine:HP1.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি স্থির তরঙ্গের তরঙ্গদৈর্ঘ্য 0.4 m। একটি নিস্পন্দ বিন্দু থেকে পাশের সুস্পন্দ বিন্দুর দূরত্ব কত?$j$ and x.source_note = 'engine:HP1.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$নিস্পন্দ–সুস্পন্দ = λ/4 = 0.1 m।

অন্যগুলো কেন নয়:
- **ক:** λ/4।
- **গ:** λ/4।
- **ঘ:** সেটা দুটি নিস্পন্দের মাঝে।

> N–N = A–A = λ/2; N–A = λ/4।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্থির তরঙ্গের তরঙ্গদৈর্ঘ্য 0.4 m। পরপর দুটি নিস্পন্দ বিন্দুর দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.4 m"},{"key":"b","text":"0.2 m"},{"key":"c","text":"0.8 m"},{"key":"d","text":"0.1 m"}]$j$::jsonb, 'engine:HP1.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি স্থির তরঙ্গের তরঙ্গদৈর্ঘ্য 0.4 m। পরপর দুটি নিস্পন্দ বিন্দুর দূরত্ব কত?$j$ and x.source_note = 'engine:HP1.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$নিস্পন্দ–নিস্পন্দ = λ/2 = 0.2 m।

অন্যগুলো কেন নয়:
- **ক:** পরপর দুটি নিস্পন্দ বিন্দু λ/2 দূরে।
- **গ:** λ/2।
- **ঘ:** সেটা নিস্পন্দ থেকে সুস্পন্দ বিন্দু।

> N–N = A–A = λ/2; N–A = λ/4।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্থির তরঙ্গের তরঙ্গদৈর্ঘ্য 0.5 m। পরপর দুটি নিস্পন্দ বিন্দুর দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{8}$ m"},{"key":"b","text":"1 m"},{"key":"c","text":"0.5 m"},{"key":"d","text":"0.25 m"}]$j$::jsonb, 'engine:HP1.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি স্থির তরঙ্গের তরঙ্গদৈর্ঘ্য 0.5 m। পরপর দুটি নিস্পন্দ বিন্দুর দূরত্ব কত?$j$ and x.source_note = 'engine:HP1.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$নিস্পন্দ–নিস্পন্দ = λ/2 = 0.25 m।

অন্যগুলো কেন নয়:
- **ক:** সেটা নিস্পন্দ থেকে সুস্পন্দ বিন্দু।
- **খ:** λ/2।
- **গ:** পরপর দুটি নিস্পন্দ বিন্দু λ/2 দূরে।

> N–N = A–A = λ/2; N–A = λ/4।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্থির তরঙ্গের তরঙ্গদৈর্ঘ্য 0.5 m। পরপর দুটি নিস্পন্দ বিন্দুর দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.25 m"},{"key":"b","text":"0.5 m"},{"key":"c","text":"$\\frac{1}{8}$ m"},{"key":"d","text":"1 m"}]$j$::jsonb, 'engine:HP1.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি স্থির তরঙ্গের তরঙ্গদৈর্ঘ্য 0.5 m। পরপর দুটি নিস্পন্দ বিন্দুর দূরত্ব কত?$j$ and x.source_note = 'engine:HP1.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$নিস্পন্দ–নিস্পন্দ = λ/2 = 0.25 m।

অন্যগুলো কেন নয়:
- **খ:** পরপর দুটি নিস্পন্দ বিন্দু λ/2 দূরে।
- **গ:** সেটা নিস্পন্দ থেকে সুস্পন্দ বিন্দু।
- **ঘ:** λ/2।

> N–N = A–A = λ/2; N–A = λ/4।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্থির তরঙ্গের তরঙ্গদৈর্ঘ্য 0.4 m। পরপর দুটি নিস্পন্দ বিন্দুর দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.1 m"},{"key":"b","text":"0.8 m"},{"key":"c","text":"0.4 m"},{"key":"d","text":"0.2 m"}]$j$::jsonb, 'engine:HP1.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি স্থির তরঙ্গের তরঙ্গদৈর্ঘ্য 0.4 m। পরপর দুটি নিস্পন্দ বিন্দুর দূরত্ব কত?$j$ and x.source_note = 'engine:HP1.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$নিস্পন্দ–নিস্পন্দ = λ/2 = 0.2 m।

অন্যগুলো কেন নয়:
- **ক:** সেটা নিস্পন্দ থেকে সুস্পন্দ বিন্দু।
- **খ:** λ/2।
- **গ:** পরপর দুটি নিস্পন্দ বিন্দু λ/2 দূরে।

> N–N = A–A = λ/2; N–A = λ/4।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্থির তরঙ্গের তরঙ্গদৈর্ঘ্য 0.4 m। একটি নিস্পন্দ বিন্দু থেকে পাশের সুস্পন্দ বিন্দুর দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.1 m"},{"key":"b","text":"0.2 m"},{"key":"c","text":"0.05 m"},{"key":"d","text":"0.4 m"}]$j$::jsonb, 'engine:HP1.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি স্থির তরঙ্গের তরঙ্গদৈর্ঘ্য 0.4 m। একটি নিস্পন্দ বিন্দু থেকে পাশের সুস্পন্দ বিন্দুর দূরত্ব কত?$j$ and x.source_note = 'engine:HP1.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$নিস্পন্দ–সুস্পন্দ = λ/4 = 0.1 m।

অন্যগুলো কেন নয়:
- **খ:** সেটা দুটি নিস্পন্দের মাঝে।
- **গ:** λ/4।
- **ঘ:** λ/4।

> N–N = A–A = λ/2; N–A = λ/4।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্থির তরঙ্গের তরঙ্গদৈর্ঘ্য 1 m। একটি নিস্পন্দ বিন্দু থেকে পাশের সুস্পন্দ বিন্দুর দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 m"},{"key":"b","text":"$\\frac{1}{8}$ m"},{"key":"c","text":"0.5 m"},{"key":"d","text":"0.25 m"}]$j$::jsonb, 'engine:HP1.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি স্থির তরঙ্গের তরঙ্গদৈর্ঘ্য 1 m। একটি নিস্পন্দ বিন্দু থেকে পাশের সুস্পন্দ বিন্দুর দূরত্ব কত?$j$ and x.source_note = 'engine:HP1.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$নিস্পন্দ–সুস্পন্দ = λ/4 = 0.25 m।

অন্যগুলো কেন নয়:
- **ক:** λ/4।
- **খ:** λ/4।
- **গ:** সেটা দুটি নিস্পন্দের মাঝে।

> N–N = A–A = λ/2; N–A = λ/4।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্থির তরঙ্গের তরঙ্গদৈর্ঘ্য 0.2 m। একটি নিস্পন্দ বিন্দু থেকে পাশের সুস্পন্দ বিন্দুর দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.2 m"},{"key":"b","text":"$2.5\\times10^{-2}$ m"},{"key":"c","text":"0.05 m"},{"key":"d","text":"0.1 m"}]$j$::jsonb, 'engine:HP1.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি স্থির তরঙ্গের তরঙ্গদৈর্ঘ্য 0.2 m। একটি নিস্পন্দ বিন্দু থেকে পাশের সুস্পন্দ বিন্দুর দূরত্ব কত?$j$ and x.source_note = 'engine:HP1.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$নিস্পন্দ–সুস্পন্দ = λ/4 = 0.05 m।

অন্যগুলো কেন নয়:
- **ক:** λ/4।
- **খ:** λ/4।
- **ঘ:** সেটা দুটি নিস্পন্দের মাঝে।

> N–N = A–A = λ/2; N–A = λ/4।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্থির তরঙ্গের তরঙ্গদৈর্ঘ্য 0.5 m। একটি নিস্পন্দ বিন্দু থেকে পাশের সুস্পন্দ বিন্দুর দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{8}$ m"},{"key":"b","text":"0.25 m"},{"key":"c","text":"0.5 m"},{"key":"d","text":"$\\frac{9}{8}$ m"}]$j$::jsonb, 'engine:HP1.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি স্থির তরঙ্গের তরঙ্গদৈর্ঘ্য 0.5 m। একটি নিস্পন্দ বিন্দু থেকে পাশের সুস্পন্দ বিন্দুর দূরত্ব কত?$j$ and x.source_note = 'engine:HP1.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$নিস্পন্দ–সুস্পন্দ = λ/4 = $\frac{1}{8}$ m।

অন্যগুলো কেন নয়:
- **খ:** সেটা দুটি নিস্পন্দের মাঝে।
- **গ:** λ/4।
- **ঘ:** A common slip value — recheck each step.

> N–N = A–A = λ/2; N–A = λ/4।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্থির তরঙ্গের তরঙ্গদৈর্ঘ্য 0.2 m। একটি নিস্পন্দ বিন্দু থেকে পাশের সুস্পন্দ বিন্দুর দূরত্ব কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.1 m"},{"key":"b","text":"$2.5\\times10^{-2}$ m"},{"key":"c","text":"0.2 m"},{"key":"d","text":"0.05 m"}]$j$::jsonb, 'engine:HP1.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি স্থির তরঙ্গের তরঙ্গদৈর্ঘ্য 0.2 m। একটি নিস্পন্দ বিন্দু থেকে পাশের সুস্পন্দ বিন্দুর দূরত্ব কত?$j$ and x.source_note = 'engine:HP1.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$নিস্পন্দ–সুস্পন্দ = λ/4 = 0.05 m।

অন্যগুলো কেন নয়:
- **ক:** সেটা দুটি নিস্পন্দের মাঝে।
- **খ:** λ/4।
- **গ:** λ/4।

> N–N = A–A = λ/2; N–A = λ/4।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.9.4.t001', pg_temp.tid('phy1', 9, 4), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HP1.9.4.t001","topic":4,"level":1,"vars":{"f":{"set":[256,320,384,512]},"b":{"set":[2,3,4,5,6]}},"variants":[{"stems":["{f} Hz ও {=f+b} Hz কম্পাঙ্কের দুটি সুরশলাকা একসাথে বাজালে প্রতি সেকেন্ডে কতটি বীট শোনা যাবে?"],"answer":"b","format":"int","distractors":[{"expr":"2*b","why":"বীট সংখ্যা = |f₁ − f₂|।"},{"expr":"2*f+b","why":"যোগফল নয়, পার্থক্য।"},{"expr":"b/2","why":"বীট = |f₁ − f₂|।"}],"solution":["বীট = |{=f+b} − {f}| = {b} প্রতি সেকেন্ডে।"]},{"stems":["একটি অজানা সুরশলাকা {f} Hz এর সাথে {b} টি বীট দেয়। অজানা শলাকায় একটু মোম লাগালে বীট সংখ্যা বেড়ে যায়। অজানা শলাকার কম্পাঙ্ক কত?"],"answer":"f-b","unit":"Hz","format":"int","distractors":[{"expr":"f+b","why":"মোম লাগালে কম্পাঙ্ক কমে; বীট বাড়লে মূল কম্পাঙ্ক কম ছিল।"},{"expr":"f","why":"বীট আছে, তাই সমান নয়।"},{"expr":"f-2*b","why":"পার্থক্য {b}।"}],"solution":["সম্ভাব্য {=f-b} বা {=f+b} Hz।","মোমে কম্পাঙ্ক কমে → বীট বাড়ে শুধু {=f-b} হলে।"]}],"concept":["বীট সংখ্যা = |f₁ − f₂|; মোম লাগালে কম্পাঙ্ক কমে, ঘষলে বাড়ে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অজানা সুরশলাকা 320 Hz এর সাথে 3 টি বীট দেয়। অজানা শলাকায় একটু মোম লাগালে বীট সংখ্যা বেড়ে যায়। অজানা শলাকার কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"323 Hz"},{"key":"b","text":"317 Hz"},{"key":"c","text":"314 Hz"},{"key":"d","text":"320 Hz"}]$j$::jsonb, 'engine:HP1.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি অজানা সুরশলাকা 320 Hz এর সাথে 3 টি বীট দেয়। অজানা শলাকায় একটু মোম লাগালে বীট সংখ্যা বেড়ে যায়। অজানা শলাকার কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সম্ভাব্য 317 বা 323 Hz।
মোমে কম্পাঙ্ক কমে → বীট বাড়ে শুধু 317 হলে।

অন্যগুলো কেন নয়:
- **ক:** মোম লাগালে কম্পাঙ্ক কমে; বীট বাড়লে মূল কম্পাঙ্ক কম ছিল।
- **গ:** পার্থক্য 3।
- **ঘ:** বীট আছে, তাই সমান নয়।

> বীট সংখ্যা = |f₁ − f₂|; মোম লাগালে কম্পাঙ্ক কমে, ঘষলে বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$384 Hz ও 386 Hz কম্পাঙ্কের দুটি সুরশলাকা একসাথে বাজালে প্রতি সেকেন্ডে কতটি বীট শোনা যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"2"},{"key":"b","text":"1"},{"key":"c","text":"770"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HP1.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 4) and not exists (select 1 from questions x where x.body = $j$384 Hz ও 386 Hz কম্পাঙ্কের দুটি সুরশলাকা একসাথে বাজালে প্রতি সেকেন্ডে কতটি বীট শোনা যাবে?$j$ and x.source_note = 'engine:HP1.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$বীট = |386 − 384| = 2 প্রতি সেকেন্ডে।

অন্যগুলো কেন নয়:
- **খ:** বীট = |f₁ − f₂|।
- **গ:** যোগফল নয়, পার্থক্য।
- **ঘ:** বীট সংখ্যা = |f₁ − f₂|।

> বীট সংখ্যা = |f₁ − f₂|; মোম লাগালে কম্পাঙ্ক কমে, ঘষলে বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অজানা সুরশলাকা 512 Hz এর সাথে 5 টি বীট দেয়। অজানা শলাকায় একটু মোম লাগালে বীট সংখ্যা বেড়ে যায়। অজানা শলাকার কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"507 Hz"},{"key":"b","text":"512 Hz"},{"key":"c","text":"502 Hz"},{"key":"d","text":"517 Hz"}]$j$::jsonb, 'engine:HP1.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি অজানা সুরশলাকা 512 Hz এর সাথে 5 টি বীট দেয়। অজানা শলাকায় একটু মোম লাগালে বীট সংখ্যা বেড়ে যায়। অজানা শলাকার কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সম্ভাব্য 507 বা 517 Hz।
মোমে কম্পাঙ্ক কমে → বীট বাড়ে শুধু 507 হলে।

অন্যগুলো কেন নয়:
- **খ:** বীট আছে, তাই সমান নয়।
- **গ:** পার্থক্য 5।
- **ঘ:** মোম লাগালে কম্পাঙ্ক কমে; বীট বাড়লে মূল কম্পাঙ্ক কম ছিল।

> বীট সংখ্যা = |f₁ − f₂|; মোম লাগালে কম্পাঙ্ক কমে, ঘষলে বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$320 Hz ও 326 Hz কম্পাঙ্কের দুটি সুরশলাকা একসাথে বাজালে প্রতি সেকেন্ডে কতটি বীট শোনা যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"6"},{"key":"b","text":"646"},{"key":"c","text":"12"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HP1.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 4) and not exists (select 1 from questions x where x.body = $j$320 Hz ও 326 Hz কম্পাঙ্কের দুটি সুরশলাকা একসাথে বাজালে প্রতি সেকেন্ডে কতটি বীট শোনা যাবে?$j$ and x.source_note = 'engine:HP1.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$বীট = |326 − 320| = 6 প্রতি সেকেন্ডে।

অন্যগুলো কেন নয়:
- **খ:** যোগফল নয়, পার্থক্য।
- **গ:** বীট সংখ্যা = |f₁ − f₂|।
- **ঘ:** বীট = |f₁ − f₂|।

> বীট সংখ্যা = |f₁ − f₂|; মোম লাগালে কম্পাঙ্ক কমে, ঘষলে বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অজানা সুরশলাকা 384 Hz এর সাথে 2 টি বীট দেয়। অজানা শলাকায় একটু মোম লাগালে বীট সংখ্যা বেড়ে যায়। অজানা শলাকার কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"384 Hz"},{"key":"b","text":"382 Hz"},{"key":"c","text":"380 Hz"},{"key":"d","text":"386 Hz"}]$j$::jsonb, 'engine:HP1.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি অজানা সুরশলাকা 384 Hz এর সাথে 2 টি বীট দেয়। অজানা শলাকায় একটু মোম লাগালে বীট সংখ্যা বেড়ে যায়। অজানা শলাকার কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সম্ভাব্য 382 বা 386 Hz।
মোমে কম্পাঙ্ক কমে → বীট বাড়ে শুধু 382 হলে।

অন্যগুলো কেন নয়:
- **ক:** বীট আছে, তাই সমান নয়।
- **গ:** পার্থক্য 2।
- **ঘ:** মোম লাগালে কম্পাঙ্ক কমে; বীট বাড়লে মূল কম্পাঙ্ক কম ছিল।

> বীট সংখ্যা = |f₁ − f₂|; মোম লাগালে কম্পাঙ্ক কমে, ঘষলে বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$384 Hz ও 387 Hz কম্পাঙ্কের দুটি সুরশলাকা একসাথে বাজালে প্রতি সেকেন্ডে কতটি বীট শোনা যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"3"},{"key":"b","text":"6"},{"key":"c","text":"771"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HP1.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 4) and not exists (select 1 from questions x where x.body = $j$384 Hz ও 387 Hz কম্পাঙ্কের দুটি সুরশলাকা একসাথে বাজালে প্রতি সেকেন্ডে কতটি বীট শোনা যাবে?$j$ and x.source_note = 'engine:HP1.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$বীট = |387 − 384| = 3 প্রতি সেকেন্ডে।

অন্যগুলো কেন নয়:
- **খ:** বীট সংখ্যা = |f₁ − f₂|।
- **গ:** যোগফল নয়, পার্থক্য।
- **ঘ:** A common slip value — recheck each step.

> বীট সংখ্যা = |f₁ − f₂|; মোম লাগালে কম্পাঙ্ক কমে, ঘষলে বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অজানা সুরশলাকা 512 Hz এর সাথে 5 টি বীট দেয়। অজানা শলাকায় একটু মোম লাগালে বীট সংখ্যা বেড়ে যায়। অজানা শলাকার কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"502 Hz"},{"key":"b","text":"517 Hz"},{"key":"c","text":"512 Hz"},{"key":"d","text":"507 Hz"}]$j$::jsonb, 'engine:HP1.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি অজানা সুরশলাকা 512 Hz এর সাথে 5 টি বীট দেয়। অজানা শলাকায় একটু মোম লাগালে বীট সংখ্যা বেড়ে যায়। অজানা শলাকার কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সম্ভাব্য 507 বা 517 Hz।
মোমে কম্পাঙ্ক কমে → বীট বাড়ে শুধু 507 হলে।

অন্যগুলো কেন নয়:
- **ক:** পার্থক্য 5।
- **খ:** মোম লাগালে কম্পাঙ্ক কমে; বীট বাড়লে মূল কম্পাঙ্ক কম ছিল।
- **গ:** বীট আছে, তাই সমান নয়।

> বীট সংখ্যা = |f₁ − f₂|; মোম লাগালে কম্পাঙ্ক কমে, ঘষলে বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অজানা সুরশলাকা 512 Hz এর সাথে 4 টি বীট দেয়। অজানা শলাকায় একটু মোম লাগালে বীট সংখ্যা বেড়ে যায়। অজানা শলাকার কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"508 Hz"},{"key":"b","text":"504 Hz"},{"key":"c","text":"512 Hz"},{"key":"d","text":"516 Hz"}]$j$::jsonb, 'engine:HP1.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি অজানা সুরশলাকা 512 Hz এর সাথে 4 টি বীট দেয়। অজানা শলাকায় একটু মোম লাগালে বীট সংখ্যা বেড়ে যায়। অজানা শলাকার কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সম্ভাব্য 508 বা 516 Hz।
মোমে কম্পাঙ্ক কমে → বীট বাড়ে শুধু 508 হলে।

অন্যগুলো কেন নয়:
- **খ:** পার্থক্য 4।
- **গ:** বীট আছে, তাই সমান নয়।
- **ঘ:** মোম লাগালে কম্পাঙ্ক কমে; বীট বাড়লে মূল কম্পাঙ্ক কম ছিল।

> বীট সংখ্যা = |f₁ − f₂|; মোম লাগালে কম্পাঙ্ক কমে, ঘষলে বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$384 Hz ও 390 Hz কম্পাঙ্কের দুটি সুরশলাকা একসাথে বাজালে প্রতি সেকেন্ডে কতটি বীট শোনা যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"6"},{"key":"b","text":"3"},{"key":"c","text":"774"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:HP1.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 4) and not exists (select 1 from questions x where x.body = $j$384 Hz ও 390 Hz কম্পাঙ্কের দুটি সুরশলাকা একসাথে বাজালে প্রতি সেকেন্ডে কতটি বীট শোনা যাবে?$j$ and x.source_note = 'engine:HP1.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$বীট = |390 − 384| = 6 প্রতি সেকেন্ডে।

অন্যগুলো কেন নয়:
- **খ:** বীট = |f₁ − f₂|।
- **গ:** যোগফল নয়, পার্থক্য।
- **ঘ:** বীট সংখ্যা = |f₁ − f₂|।

> বীট সংখ্যা = |f₁ − f₂|; মোম লাগালে কম্পাঙ্ক কমে, ঘষলে বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অজানা সুরশলাকা 256 Hz এর সাথে 6 টি বীট দেয়। অজানা শলাকায় একটু মোম লাগালে বীট সংখ্যা বেড়ে যায়। অজানা শলাকার কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"256 Hz"},{"key":"b","text":"262 Hz"},{"key":"c","text":"250 Hz"},{"key":"d","text":"244 Hz"}]$j$::jsonb, 'engine:HP1.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি অজানা সুরশলাকা 256 Hz এর সাথে 6 টি বীট দেয়। অজানা শলাকায় একটু মোম লাগালে বীট সংখ্যা বেড়ে যায়। অজানা শলাকার কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সম্ভাব্য 250 বা 262 Hz।
মোমে কম্পাঙ্ক কমে → বীট বাড়ে শুধু 250 হলে।

অন্যগুলো কেন নয়:
- **ক:** বীট আছে, তাই সমান নয়।
- **খ:** মোম লাগালে কম্পাঙ্ক কমে; বীট বাড়লে মূল কম্পাঙ্ক কম ছিল।
- **ঘ:** পার্থক্য 6।

> বীট সংখ্যা = |f₁ − f₂|; মোম লাগালে কম্পাঙ্ক কমে, ঘষলে বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অজানা সুরশলাকা 384 Hz এর সাথে 4 টি বীট দেয়। অজানা শলাকায় একটু মোম লাগালে বীট সংখ্যা বেড়ে যায়। অজানা শলাকার কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"384 Hz"},{"key":"b","text":"376 Hz"},{"key":"c","text":"388 Hz"},{"key":"d","text":"380 Hz"}]$j$::jsonb, 'engine:HP1.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি অজানা সুরশলাকা 384 Hz এর সাথে 4 টি বীট দেয়। অজানা শলাকায় একটু মোম লাগালে বীট সংখ্যা বেড়ে যায়। অজানা শলাকার কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সম্ভাব্য 380 বা 388 Hz।
মোমে কম্পাঙ্ক কমে → বীট বাড়ে শুধু 380 হলে।

অন্যগুলো কেন নয়:
- **ক:** বীট আছে, তাই সমান নয়।
- **খ:** পার্থক্য 4।
- **গ:** মোম লাগালে কম্পাঙ্ক কমে; বীট বাড়লে মূল কম্পাঙ্ক কম ছিল।

> বীট সংখ্যা = |f₁ − f₂|; মোম লাগালে কম্পাঙ্ক কমে, ঘষলে বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অজানা সুরশলাকা 384 Hz এর সাথে 4 টি বীট দেয়। অজানা শলাকায় একটু মোম লাগালে বীট সংখ্যা বেড়ে যায়। অজানা শলাকার কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"388 Hz"},{"key":"b","text":"376 Hz"},{"key":"c","text":"384 Hz"},{"key":"d","text":"380 Hz"}]$j$::jsonb, 'engine:HP1.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি অজানা সুরশলাকা 384 Hz এর সাথে 4 টি বীট দেয়। অজানা শলাকায় একটু মোম লাগালে বীট সংখ্যা বেড়ে যায়। অজানা শলাকার কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সম্ভাব্য 380 বা 388 Hz।
মোমে কম্পাঙ্ক কমে → বীট বাড়ে শুধু 380 হলে।

অন্যগুলো কেন নয়:
- **ক:** মোম লাগালে কম্পাঙ্ক কমে; বীট বাড়লে মূল কম্পাঙ্ক কম ছিল।
- **খ:** পার্থক্য 4।
- **গ:** বীট আছে, তাই সমান নয়।

> বীট সংখ্যা = |f₁ − f₂|; মোম লাগালে কম্পাঙ্ক কমে, ঘষলে বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$384 Hz ও 390 Hz কম্পাঙ্কের দুটি সুরশলাকা একসাথে বাজালে প্রতি সেকেন্ডে কতটি বীট শোনা যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"774"},{"key":"b","text":"12"},{"key":"c","text":"3"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HP1.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 4) and not exists (select 1 from questions x where x.body = $j$384 Hz ও 390 Hz কম্পাঙ্কের দুটি সুরশলাকা একসাথে বাজালে প্রতি সেকেন্ডে কতটি বীট শোনা যাবে?$j$ and x.source_note = 'engine:HP1.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$বীট = |390 − 384| = 6 প্রতি সেকেন্ডে।

অন্যগুলো কেন নয়:
- **ক:** যোগফল নয়, পার্থক্য।
- **খ:** বীট সংখ্যা = |f₁ − f₂|।
- **গ:** বীট = |f₁ − f₂|।

> বীট সংখ্যা = |f₁ − f₂|; মোম লাগালে কম্পাঙ্ক কমে, ঘষলে বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অজানা সুরশলাকা 384 Hz এর সাথে 3 টি বীট দেয়। অজানা শলাকায় একটু মোম লাগালে বীট সংখ্যা বেড়ে যায়। অজানা শলাকার কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"381 Hz"},{"key":"b","text":"387 Hz"},{"key":"c","text":"384 Hz"},{"key":"d","text":"378 Hz"}]$j$::jsonb, 'engine:HP1.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি অজানা সুরশলাকা 384 Hz এর সাথে 3 টি বীট দেয়। অজানা শলাকায় একটু মোম লাগালে বীট সংখ্যা বেড়ে যায়। অজানা শলাকার কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সম্ভাব্য 381 বা 387 Hz।
মোমে কম্পাঙ্ক কমে → বীট বাড়ে শুধু 381 হলে।

অন্যগুলো কেন নয়:
- **খ:** মোম লাগালে কম্পাঙ্ক কমে; বীট বাড়লে মূল কম্পাঙ্ক কম ছিল।
- **গ:** বীট আছে, তাই সমান নয়।
- **ঘ:** পার্থক্য 3।

> বীট সংখ্যা = |f₁ − f₂|; মোম লাগালে কম্পাঙ্ক কমে, ঘষলে বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অজানা সুরশলাকা 512 Hz এর সাথে 5 টি বীট দেয়। অজানা শলাকায় একটু মোম লাগালে বীট সংখ্যা বেড়ে যায়। অজানা শলাকার কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"507 Hz"},{"key":"b","text":"517 Hz"},{"key":"c","text":"512 Hz"},{"key":"d","text":"502 Hz"}]$j$::jsonb, 'engine:HP1.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি অজানা সুরশলাকা 512 Hz এর সাথে 5 টি বীট দেয়। অজানা শলাকায় একটু মোম লাগালে বীট সংখ্যা বেড়ে যায়। অজানা শলাকার কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সম্ভাব্য 507 বা 517 Hz।
মোমে কম্পাঙ্ক কমে → বীট বাড়ে শুধু 507 হলে।

অন্যগুলো কেন নয়:
- **খ:** মোম লাগালে কম্পাঙ্ক কমে; বীট বাড়লে মূল কম্পাঙ্ক কম ছিল।
- **গ:** বীট আছে, তাই সমান নয়।
- **ঘ:** পার্থক্য 5।

> বীট সংখ্যা = |f₁ − f₂|; মোম লাগালে কম্পাঙ্ক কমে, ঘষলে বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$320 Hz ও 323 Hz কম্পাঙ্কের দুটি সুরশলাকা একসাথে বাজালে প্রতি সেকেন্ডে কতটি বীট শোনা যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"4"},{"key":"b","text":"6"},{"key":"c","text":"643"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HP1.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 4) and not exists (select 1 from questions x where x.body = $j$320 Hz ও 323 Hz কম্পাঙ্কের দুটি সুরশলাকা একসাথে বাজালে প্রতি সেকেন্ডে কতটি বীট শোনা যাবে?$j$ and x.source_note = 'engine:HP1.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$বীট = |323 − 320| = 3 প্রতি সেকেন্ডে।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** বীট সংখ্যা = |f₁ − f₂|।
- **গ:** যোগফল নয়, পার্থক্য।

> বীট সংখ্যা = |f₁ − f₂|; মোম লাগালে কম্পাঙ্ক কমে, ঘষলে বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অজানা সুরশলাকা 320 Hz এর সাথে 5 টি বীট দেয়। অজানা শলাকায় একটু মোম লাগালে বীট সংখ্যা বেড়ে যায়। অজানা শলাকার কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"310 Hz"},{"key":"b","text":"315 Hz"},{"key":"c","text":"320 Hz"},{"key":"d","text":"325 Hz"}]$j$::jsonb, 'engine:HP1.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি অজানা সুরশলাকা 320 Hz এর সাথে 5 টি বীট দেয়। অজানা শলাকায় একটু মোম লাগালে বীট সংখ্যা বেড়ে যায়। অজানা শলাকার কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সম্ভাব্য 315 বা 325 Hz।
মোমে কম্পাঙ্ক কমে → বীট বাড়ে শুধু 315 হলে।

অন্যগুলো কেন নয়:
- **ক:** পার্থক্য 5।
- **গ:** বীট আছে, তাই সমান নয়।
- **ঘ:** মোম লাগালে কম্পাঙ্ক কমে; বীট বাড়লে মূল কম্পাঙ্ক কম ছিল।

> বীট সংখ্যা = |f₁ − f₂|; মোম লাগালে কম্পাঙ্ক কমে, ঘষলে বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$256 Hz ও 261 Hz কম্পাঙ্কের দুটি সুরশলাকা একসাথে বাজালে প্রতি সেকেন্ডে কতটি বীট শোনা যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"6"},{"key":"b","text":"5"},{"key":"c","text":"517"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:HP1.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 4) and not exists (select 1 from questions x where x.body = $j$256 Hz ও 261 Hz কম্পাঙ্কের দুটি সুরশলাকা একসাথে বাজালে প্রতি সেকেন্ডে কতটি বীট শোনা যাবে?$j$ and x.source_note = 'engine:HP1.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$বীট = |261 − 256| = 5 প্রতি সেকেন্ডে।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** যোগফল নয়, পার্থক্য।
- **ঘ:** বীট সংখ্যা = |f₁ − f₂|।

> বীট সংখ্যা = |f₁ − f₂|; মোম লাগালে কম্পাঙ্ক কমে, ঘষলে বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অজানা সুরশলাকা 256 Hz এর সাথে 5 টি বীট দেয়। অজানা শলাকায় একটু মোম লাগালে বীট সংখ্যা বেড়ে যায়। অজানা শলাকার কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"251 Hz"},{"key":"b","text":"246 Hz"},{"key":"c","text":"256 Hz"},{"key":"d","text":"261 Hz"}]$j$::jsonb, 'engine:HP1.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি অজানা সুরশলাকা 256 Hz এর সাথে 5 টি বীট দেয়। অজানা শলাকায় একটু মোম লাগালে বীট সংখ্যা বেড়ে যায়। অজানা শলাকার কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সম্ভাব্য 251 বা 261 Hz।
মোমে কম্পাঙ্ক কমে → বীট বাড়ে শুধু 251 হলে।

অন্যগুলো কেন নয়:
- **খ:** পার্থক্য 5।
- **গ:** বীট আছে, তাই সমান নয়।
- **ঘ:** মোম লাগালে কম্পাঙ্ক কমে; বীট বাড়লে মূল কম্পাঙ্ক কম ছিল।

> বীট সংখ্যা = |f₁ − f₂|; মোম লাগালে কম্পাঙ্ক কমে, ঘষলে বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অজানা সুরশলাকা 384 Hz এর সাথে 5 টি বীট দেয়। অজানা শলাকায় একটু মোম লাগালে বীট সংখ্যা বেড়ে যায়। অজানা শলাকার কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"384 Hz"},{"key":"b","text":"389 Hz"},{"key":"c","text":"379 Hz"},{"key":"d","text":"374 Hz"}]$j$::jsonb, 'engine:HP1.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি অজানা সুরশলাকা 384 Hz এর সাথে 5 টি বীট দেয়। অজানা শলাকায় একটু মোম লাগালে বীট সংখ্যা বেড়ে যায়। অজানা শলাকার কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সম্ভাব্য 379 বা 389 Hz।
মোমে কম্পাঙ্ক কমে → বীট বাড়ে শুধু 379 হলে।

অন্যগুলো কেন নয়:
- **ক:** বীট আছে, তাই সমান নয়।
- **খ:** মোম লাগালে কম্পাঙ্ক কমে; বীট বাড়লে মূল কম্পাঙ্ক কম ছিল।
- **ঘ:** পার্থক্য 5।

> বীট সংখ্যা = |f₁ − f₂|; মোম লাগালে কম্পাঙ্ক কমে, ঘষলে বাড়ে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.9.5.t001', pg_temp.tid('phy1', 9, 5), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.9.5.t001","topic":5,"level":2,"vars":{"L":{"set":[0.5,1,2]},"v":{"set":[100,200,400]}},"variants":[{"stems":["{L} m লম্বা দুই প্রান্তে আটকানো টানা তারে তরঙ্গবেগ {v} m/s। মূল সুরের কম্পাঙ্ক কত?"],"answer":"v/(2*L)","unit":"Hz","format":"auto","distractors":[{"expr":"v/L","why":"মূল সুরে L = λ/2 → f = v/2L।"},{"expr":"v/(4*L)","why":"সেটা এক মুখ বন্ধ নলের।"},{"expr":"2*L*v","why":"f = v/2L।"}],"solution":["মূল সুরে L = λ/2।","f = v/(2L) = {=v/(2*L)} Hz।"]},{"stems":["একটি টানা তারে টান 4 গুণ করলে মূল সুরের কম্পাঙ্ক কত গুণ হবে?"],"answer":"2","format":"int","distractors":[{"expr":"4","why":"f ∝ √T।"},{"expr":"16","why":"f ∝ √T।"},{"expr":"0.5","why":"টান বাড়লে f বাড়ে।"}],"solution":["f = (1/2L)√(T/μ) ∝ √T → 2 গুণ।"]}],"concept":["টানা তার: f = (n/2L)√(T/μ)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি টানা তারে টান 4 গুণ করলে মূল সুরের কম্পাঙ্ক কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"1"},{"key":"c","text":"2"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:HP1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 5) and not exists (select 1 from questions x where x.body = $j$একটি টানা তারে টান 4 গুণ করলে মূল সুরের কম্পাঙ্ক কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$f = (1/2L)√(T/μ) ∝ √T → 2 গুণ।

অন্যগুলো কেন নয়:
- **ক:** f ∝ √T।
- **খ:** A common slip value — recheck each step.
- **ঘ:** f ∝ √T।

> টানা তার: f = (n/2L)√(T/μ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 m লম্বা দুই প্রান্তে আটকানো টানা তারে তরঙ্গবেগ 200 m/s। মূল সুরের কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"201 Hz"},{"key":"b","text":"200 Hz"},{"key":"c","text":"400 Hz"},{"key":"d","text":"100 Hz"}]$j$::jsonb, 'engine:HP1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 5) and not exists (select 1 from questions x where x.body = $j$0.5 m লম্বা দুই প্রান্তে আটকানো টানা তারে তরঙ্গবেগ 200 m/s। মূল সুরের কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$মূল সুরে L = λ/2।
f = v/(2L) = 200 Hz।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** মূল সুরে L = λ/2 → f = v/2L।
- **ঘ:** সেটা এক মুখ বন্ধ নলের।

> টানা তার: f = (n/2L)√(T/μ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি টানা তারে টান 4 গুণ করলে মূল সুরের কম্পাঙ্ক কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"1"},{"key":"c","text":"16"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HP1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 5) and not exists (select 1 from questions x where x.body = $j$একটি টানা তারে টান 4 গুণ করলে মূল সুরের কম্পাঙ্ক কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f = (1/2L)√(T/μ) ∝ √T → 2 গুণ।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** f ∝ √T।
- **ঘ:** f ∝ √T।

> টানা তার: f = (n/2L)√(T/μ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 m লম্বা দুই প্রান্তে আটকানো টানা তারে তরঙ্গবেগ 200 m/s। মূল সুরের কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50 Hz"},{"key":"b","text":"25 Hz"},{"key":"c","text":"100 Hz"},{"key":"d","text":"800 Hz"}]$j$::jsonb, 'engine:HP1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 5) and not exists (select 1 from questions x where x.body = $j$2 m লম্বা দুই প্রান্তে আটকানো টানা তারে তরঙ্গবেগ 200 m/s। মূল সুরের কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$মূল সুরে L = λ/2।
f = v/(2L) = 50 Hz।

অন্যগুলো কেন নয়:
- **খ:** সেটা এক মুখ বন্ধ নলের।
- **গ:** মূল সুরে L = λ/2 → f = v/2L।
- **ঘ:** f = v/2L।

> টানা তার: f = (n/2L)√(T/μ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি টানা তারে টান 4 গুণ করলে মূল সুরের কম্পাঙ্ক কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"2"},{"key":"c","text":"4"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HP1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 5) and not exists (select 1 from questions x where x.body = $j$একটি টানা তারে টান 4 গুণ করলে মূল সুরের কম্পাঙ্ক কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$f = (1/2L)√(T/μ) ∝ √T → 2 গুণ।

অন্যগুলো কেন নয়:
- **ক:** f ∝ √T।
- **গ:** f ∝ √T।
- **ঘ:** A common slip value — recheck each step.

> টানা তার: f = (n/2L)√(T/μ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 m লম্বা দুই প্রান্তে আটকানো টানা তারে তরঙ্গবেগ 200 m/s। মূল সুরের কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50 Hz"},{"key":"b","text":"400 Hz"},{"key":"c","text":"100 Hz"},{"key":"d","text":"200 Hz"}]$j$::jsonb, 'engine:HP1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 5) and not exists (select 1 from questions x where x.body = $j$1 m লম্বা দুই প্রান্তে আটকানো টানা তারে তরঙ্গবেগ 200 m/s। মূল সুরের কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$মূল সুরে L = λ/2।
f = v/(2L) = 100 Hz।

অন্যগুলো কেন নয়:
- **ক:** সেটা এক মুখ বন্ধ নলের।
- **খ:** f = v/2L।
- **ঘ:** মূল সুরে L = λ/2 → f = v/2L।

> টানা তার: f = (n/2L)√(T/μ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি টানা তারে টান 4 গুণ করলে মূল সুরের কম্পাঙ্ক কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"1"},{"key":"c","text":"2"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HP1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 5) and not exists (select 1 from questions x where x.body = $j$একটি টানা তারে টান 4 গুণ করলে মূল সুরের কম্পাঙ্ক কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$f = (1/2L)√(T/μ) ∝ √T → 2 গুণ।

অন্যগুলো কেন নয়:
- **ক:** f ∝ √T।
- **খ:** A common slip value — recheck each step.
- **ঘ:** f ∝ √T।

> টানা তার: f = (n/2L)√(T/μ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 m লম্বা দুই প্রান্তে আটকানো টানা তারে তরঙ্গবেগ 100 m/s। মূল সুরের কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12.5 Hz"},{"key":"b","text":"50 Hz"},{"key":"c","text":"25 Hz"},{"key":"d","text":"400 Hz"}]$j$::jsonb, 'engine:HP1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 5) and not exists (select 1 from questions x where x.body = $j$2 m লম্বা দুই প্রান্তে আটকানো টানা তারে তরঙ্গবেগ 100 m/s। মূল সুরের কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$মূল সুরে L = λ/2।
f = v/(2L) = 25 Hz।

অন্যগুলো কেন নয়:
- **ক:** সেটা এক মুখ বন্ধ নলের।
- **খ:** মূল সুরে L = λ/2 → f = v/2L।
- **ঘ:** f = v/2L।

> টানা তার: f = (n/2L)√(T/μ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 m লম্বা দুই প্রান্তে আটকানো টানা তারে তরঙ্গবেগ 400 m/s। মূল সুরের কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"200 Hz"},{"key":"b","text":"100 Hz"},{"key":"c","text":"800 Hz"},{"key":"d","text":"400 Hz"}]$j$::jsonb, 'engine:HP1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 5) and not exists (select 1 from questions x where x.body = $j$1 m লম্বা দুই প্রান্তে আটকানো টানা তারে তরঙ্গবেগ 400 m/s। মূল সুরের কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$মূল সুরে L = λ/2।
f = v/(2L) = 200 Hz।

অন্যগুলো কেন নয়:
- **খ:** সেটা এক মুখ বন্ধ নলের।
- **গ:** f = v/2L।
- **ঘ:** মূল সুরে L = λ/2 → f = v/2L।

> টানা তার: f = (n/2L)√(T/μ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি টানা তারে টান 4 গুণ করলে মূল সুরের কম্পাঙ্ক কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"4"},{"key":"c","text":"2"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HP1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 5) and not exists (select 1 from questions x where x.body = $j$একটি টানা তারে টান 4 গুণ করলে মূল সুরের কম্পাঙ্ক কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$f = (1/2L)√(T/μ) ∝ √T → 2 গুণ।

অন্যগুলো কেন নয়:
- **ক:** f ∝ √T।
- **খ:** f ∝ √T।
- **ঘ:** A common slip value — recheck each step.

> টানা তার: f = (n/2L)√(T/μ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 m লম্বা দুই প্রান্তে আটকানো টানা তারে তরঙ্গবেগ 200 m/s। মূল সুরের কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"400 Hz"},{"key":"b","text":"201 Hz"},{"key":"c","text":"100 Hz"},{"key":"d","text":"200 Hz"}]$j$::jsonb, 'engine:HP1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 5) and not exists (select 1 from questions x where x.body = $j$0.5 m লম্বা দুই প্রান্তে আটকানো টানা তারে তরঙ্গবেগ 200 m/s। মূল সুরের কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$মূল সুরে L = λ/2।
f = v/(2L) = 200 Hz।

অন্যগুলো কেন নয়:
- **ক:** মূল সুরে L = λ/2 → f = v/2L।
- **খ:** A common slip value — recheck each step.
- **গ:** সেটা এক মুখ বন্ধ নলের।

> টানা তার: f = (n/2L)√(T/μ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি টানা তারে টান 4 গুণ করলে মূল সুরের কম্পাঙ্ক কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"2"},{"key":"c","text":"16"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HP1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 5) and not exists (select 1 from questions x where x.body = $j$একটি টানা তারে টান 4 গুণ করলে মূল সুরের কম্পাঙ্ক কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$f = (1/2L)√(T/μ) ∝ √T → 2 গুণ।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** f ∝ √T।
- **ঘ:** f ∝ √T।

> টানা তার: f = (n/2L)√(T/μ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 m লম্বা দুই প্রান্তে আটকানো টানা তারে তরঙ্গবেগ 200 m/s। মূল সুরের কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"800 Hz"},{"key":"b","text":"25 Hz"},{"key":"c","text":"50 Hz"},{"key":"d","text":"100 Hz"}]$j$::jsonb, 'engine:HP1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 5) and not exists (select 1 from questions x where x.body = $j$2 m লম্বা দুই প্রান্তে আটকানো টানা তারে তরঙ্গবেগ 200 m/s। মূল সুরের কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$মূল সুরে L = λ/2।
f = v/(2L) = 50 Hz।

অন্যগুলো কেন নয়:
- **ক:** f = v/2L।
- **খ:** সেটা এক মুখ বন্ধ নলের।
- **ঘ:** মূল সুরে L = λ/2 → f = v/2L।

> টানা তার: f = (n/2L)√(T/μ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 m লম্বা দুই প্রান্তে আটকানো টানা তারে তরঙ্গবেগ 400 m/s। মূল সুরের কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50 Hz"},{"key":"b","text":"100 Hz"},{"key":"c","text":"200 Hz"},{"key":"d","text":"1600 Hz"}]$j$::jsonb, 'engine:HP1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 5) and not exists (select 1 from questions x where x.body = $j$2 m লম্বা দুই প্রান্তে আটকানো টানা তারে তরঙ্গবেগ 400 m/s। মূল সুরের কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$মূল সুরে L = λ/2।
f = v/(2L) = 100 Hz।

অন্যগুলো কেন নয়:
- **ক:** সেটা এক মুখ বন্ধ নলের।
- **গ:** মূল সুরে L = λ/2 → f = v/2L।
- **ঘ:** f = v/2L।

> টানা তার: f = (n/2L)√(T/μ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি টানা তারে টান 4 গুণ করলে মূল সুরের কম্পাঙ্ক কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"4"},{"key":"c","text":"1"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:HP1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 5) and not exists (select 1 from questions x where x.body = $j$একটি টানা তারে টান 4 গুণ করলে মূল সুরের কম্পাঙ্ক কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f = (1/2L)√(T/μ) ∝ √T → 2 গুণ।

অন্যগুলো কেন নয়:
- **খ:** f ∝ √T।
- **গ:** A common slip value — recheck each step.
- **ঘ:** f ∝ √T।

> টানা তার: f = (n/2L)√(T/μ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 m লম্বা দুই প্রান্তে আটকানো টানা তারে তরঙ্গবেগ 400 m/s। মূল সুরের কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"400 Hz"},{"key":"b","text":"800 Hz"},{"key":"c","text":"200 Hz"},{"key":"d","text":"401 Hz"}]$j$::jsonb, 'engine:HP1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 5) and not exists (select 1 from questions x where x.body = $j$0.5 m লম্বা দুই প্রান্তে আটকানো টানা তারে তরঙ্গবেগ 400 m/s। মূল সুরের কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$মূল সুরে L = λ/2।
f = v/(2L) = 400 Hz।

অন্যগুলো কেন নয়:
- **খ:** মূল সুরে L = λ/2 → f = v/2L।
- **গ:** সেটা এক মুখ বন্ধ নলের।
- **ঘ:** A common slip value — recheck each step.

> টানা তার: f = (n/2L)√(T/μ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 m লম্বা দুই প্রান্তে আটকানো টানা তারে তরঙ্গবেগ 400 m/s। মূল সুরের কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50 Hz"},{"key":"b","text":"1600 Hz"},{"key":"c","text":"100 Hz"},{"key":"d","text":"200 Hz"}]$j$::jsonb, 'engine:HP1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 5) and not exists (select 1 from questions x where x.body = $j$2 m লম্বা দুই প্রান্তে আটকানো টানা তারে তরঙ্গবেগ 400 m/s। মূল সুরের কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$মূল সুরে L = λ/2।
f = v/(2L) = 100 Hz।

অন্যগুলো কেন নয়:
- **ক:** সেটা এক মুখ বন্ধ নলের।
- **খ:** f = v/2L।
- **ঘ:** মূল সুরে L = λ/2 → f = v/2L।

> টানা তার: f = (n/2L)√(T/μ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 m লম্বা দুই প্রান্তে আটকানো টানা তারে তরঙ্গবেগ 100 m/s। মূল সুরের কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50 Hz"},{"key":"b","text":"25 Hz"},{"key":"c","text":"12.5 Hz"},{"key":"d","text":"400 Hz"}]$j$::jsonb, 'engine:HP1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 5) and not exists (select 1 from questions x where x.body = $j$2 m লম্বা দুই প্রান্তে আটকানো টানা তারে তরঙ্গবেগ 100 m/s। মূল সুরের কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$মূল সুরে L = λ/2।
f = v/(2L) = 25 Hz।

অন্যগুলো কেন নয়:
- **ক:** মূল সুরে L = λ/2 → f = v/2L।
- **গ:** সেটা এক মুখ বন্ধ নলের।
- **ঘ:** f = v/2L।

> টানা তার: f = (n/2L)√(T/μ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 m লম্বা দুই প্রান্তে আটকানো টানা তারে তরঙ্গবেগ 400 m/s। মূল সুরের কম্পাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"200 Hz"},{"key":"b","text":"50 Hz"},{"key":"c","text":"1600 Hz"},{"key":"d","text":"100 Hz"}]$j$::jsonb, 'engine:HP1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 5) and not exists (select 1 from questions x where x.body = $j$2 m লম্বা দুই প্রান্তে আটকানো টানা তারে তরঙ্গবেগ 400 m/s। মূল সুরের কম্পাঙ্ক কত?$j$ and x.source_note = 'engine:HP1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$মূল সুরে L = λ/2।
f = v/(2L) = 100 Hz।

অন্যগুলো কেন নয়:
- **ক:** মূল সুরে L = λ/2 → f = v/2L।
- **খ:** সেটা এক মুখ বন্ধ নলের।
- **গ:** f = v/2L।

> টানা তার: f = (n/2L)√(T/μ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি টানা তারে টান 4 গুণ করলে মূল সুরের কম্পাঙ্ক কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"16"},{"key":"c","text":"1"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HP1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 5) and not exists (select 1 from questions x where x.body = $j$একটি টানা তারে টান 4 গুণ করলে মূল সুরের কম্পাঙ্ক কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f = (1/2L)√(T/μ) ∝ √T → 2 গুণ।

অন্যগুলো কেন নয়:
- **খ:** f ∝ √T।
- **গ:** A common slip value — recheck each step.
- **ঘ:** f ∝ √T।

> টানা তার: f = (n/2L)√(T/μ)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.9.6.t001', pg_temp.tid('phy1', 9, 6), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.9.6.t001","topic":6,"level":2,"vars":{"n":{"int":[2,9]}},"variants":[{"stems":["একটি শব্দের তীব্রতা $10^{-{n}}$ W/m²। তীব্রতা লেভেল কত? (I₀ = 10⁻¹² W/m²)"],"answer":"10*(12-n)","unit":"dB","format":"int","distractors":[{"expr":"12-n","why":"dB তে × 10: β = 10 lg(I/I₀)।"},{"expr":"10*n","why":"lg(10^(−{n})/10^(−12)) = 12 − {n}।"},{"expr":"10*(12+n)","why":"সূচক বিয়োগ হয়।"}],"solution":["β = 10 lg(I/I₀) = 10 × (12 − {n})।","= {=10*(12-n)} dB।"]},{"stems":["শব্দের তীব্রতা 100 গুণ করলে তীব্রতা লেভেল কত বাড়ে?"],"answer":"20","unit":"dB","format":"int","distractors":[{"expr":"100","why":"β = 10 lg(I/I₀): lg 100 = 2।"},{"expr":"2","why":"× 10 dB।"},{"expr":"10","why":"10 গুণে 10 dB, 100 গুণে 20 dB।"}],"solution":["Δβ = 10 lg 100 = 20 dB।"]}],"concept":["β = 10 lg(I/I₀) dB।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$শব্দের তীব্রতা 100 গুণ করলে তীব্রতা লেভেল কত বাড়ে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 dB"},{"key":"b","text":"100 dB"},{"key":"c","text":"10 dB"},{"key":"d","text":"20 dB"}]$j$::jsonb, 'engine:HP1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 6) and not exists (select 1 from questions x where x.body = $j$শব্দের তীব্রতা 100 গুণ করলে তীব্রতা লেভেল কত বাড়ে?$j$ and x.source_note = 'engine:HP1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Δβ = 10 lg 100 = 20 dB।

অন্যগুলো কেন নয়:
- **ক:** × 10 dB।
- **খ:** β = 10 lg(I/I₀): lg 100 = 2।
- **গ:** 10 গুণে 10 dB, 100 গুণে 20 dB।

> β = 10 lg(I/I₀) dB।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি শব্দের তীব্রতা $10^{-8}$ W/m²। তীব্রতা লেভেল কত? (I₀ = 10⁻¹² W/m²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"40 dB"},{"key":"b","text":"80 dB"},{"key":"c","text":"200 dB"},{"key":"d","text":"4 dB"}]$j$::jsonb, 'engine:HP1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 6) and not exists (select 1 from questions x where x.body = $j$একটি শব্দের তীব্রতা $10^{-8}$ W/m²। তীব্রতা লেভেল কত? (I₀ = 10⁻¹² W/m²)$j$ and x.source_note = 'engine:HP1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$β = 10 lg(I/I₀) = 10 × (12 − 8)।
= 40 dB।

অন্যগুলো কেন নয়:
- **খ:** lg(10^(−8)/10^(−12)) = 12 − 8।
- **গ:** সূচক বিয়োগ হয়।
- **ঘ:** dB তে × 10: β = 10 lg(I/I₀)।

> β = 10 lg(I/I₀) dB।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$শব্দের তীব্রতা 100 গুণ করলে তীব্রতা লেভেল কত বাড়ে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 dB"},{"key":"b","text":"20 dB"},{"key":"c","text":"10 dB"},{"key":"d","text":"100 dB"}]$j$::jsonb, 'engine:HP1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 6) and not exists (select 1 from questions x where x.body = $j$শব্দের তীব্রতা 100 গুণ করলে তীব্রতা লেভেল কত বাড়ে?$j$ and x.source_note = 'engine:HP1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Δβ = 10 lg 100 = 20 dB।

অন্যগুলো কেন নয়:
- **ক:** × 10 dB।
- **গ:** 10 গুণে 10 dB, 100 গুণে 20 dB।
- **ঘ:** β = 10 lg(I/I₀): lg 100 = 2।

> β = 10 lg(I/I₀) dB।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$শব্দের তীব্রতা 100 গুণ করলে তীব্রতা লেভেল কত বাড়ে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 dB"},{"key":"b","text":"20 dB"},{"key":"c","text":"100 dB"},{"key":"d","text":"10 dB"}]$j$::jsonb, 'engine:HP1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 6) and not exists (select 1 from questions x where x.body = $j$শব্দের তীব্রতা 100 গুণ করলে তীব্রতা লেভেল কত বাড়ে?$j$ and x.source_note = 'engine:HP1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Δβ = 10 lg 100 = 20 dB।

অন্যগুলো কেন নয়:
- **ক:** × 10 dB।
- **গ:** β = 10 lg(I/I₀): lg 100 = 2।
- **ঘ:** 10 গুণে 10 dB, 100 গুণে 20 dB।

> β = 10 lg(I/I₀) dB।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$শব্দের তীব্রতা 100 গুণ করলে তীব্রতা লেভেল কত বাড়ে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 dB"},{"key":"b","text":"10 dB"},{"key":"c","text":"100 dB"},{"key":"d","text":"20 dB"}]$j$::jsonb, 'engine:HP1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 6) and not exists (select 1 from questions x where x.body = $j$শব্দের তীব্রতা 100 গুণ করলে তীব্রতা লেভেল কত বাড়ে?$j$ and x.source_note = 'engine:HP1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Δβ = 10 lg 100 = 20 dB।

অন্যগুলো কেন নয়:
- **ক:** × 10 dB।
- **খ:** 10 গুণে 10 dB, 100 গুণে 20 dB।
- **গ:** β = 10 lg(I/I₀): lg 100 = 2।

> β = 10 lg(I/I₀) dB।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$শব্দের তীব্রতা 100 গুণ করলে তীব্রতা লেভেল কত বাড়ে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100 dB"},{"key":"b","text":"2 dB"},{"key":"c","text":"20 dB"},{"key":"d","text":"10 dB"}]$j$::jsonb, 'engine:HP1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 6) and not exists (select 1 from questions x where x.body = $j$শব্দের তীব্রতা 100 গুণ করলে তীব্রতা লেভেল কত বাড়ে?$j$ and x.source_note = 'engine:HP1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Δβ = 10 lg 100 = 20 dB।

অন্যগুলো কেন নয়:
- **ক:** β = 10 lg(I/I₀): lg 100 = 2।
- **খ:** × 10 dB।
- **ঘ:** 10 গুণে 10 dB, 100 গুণে 20 dB।

> β = 10 lg(I/I₀) dB।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$শব্দের তীব্রতা 100 গুণ করলে তীব্রতা লেভেল কত বাড়ে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 dB"},{"key":"b","text":"100 dB"},{"key":"c","text":"2 dB"},{"key":"d","text":"20 dB"}]$j$::jsonb, 'engine:HP1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 6) and not exists (select 1 from questions x where x.body = $j$শব্দের তীব্রতা 100 গুণ করলে তীব্রতা লেভেল কত বাড়ে?$j$ and x.source_note = 'engine:HP1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Δβ = 10 lg 100 = 20 dB।

অন্যগুলো কেন নয়:
- **ক:** 10 গুণে 10 dB, 100 গুণে 20 dB।
- **খ:** β = 10 lg(I/I₀): lg 100 = 2।
- **গ:** × 10 dB।

> β = 10 lg(I/I₀) dB।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$শব্দের তীব্রতা 100 গুণ করলে তীব্রতা লেভেল কত বাড়ে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20 dB"},{"key":"b","text":"10 dB"},{"key":"c","text":"100 dB"},{"key":"d","text":"2 dB"}]$j$::jsonb, 'engine:HP1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 6) and not exists (select 1 from questions x where x.body = $j$শব্দের তীব্রতা 100 গুণ করলে তীব্রতা লেভেল কত বাড়ে?$j$ and x.source_note = 'engine:HP1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Δβ = 10 lg 100 = 20 dB।

অন্যগুলো কেন নয়:
- **খ:** 10 গুণে 10 dB, 100 গুণে 20 dB।
- **গ:** β = 10 lg(I/I₀): lg 100 = 2।
- **ঘ:** × 10 dB।

> β = 10 lg(I/I₀) dB।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$শব্দের তীব্রতা 100 গুণ করলে তীব্রতা লেভেল কত বাড়ে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20 dB"},{"key":"b","text":"2 dB"},{"key":"c","text":"10 dB"},{"key":"d","text":"100 dB"}]$j$::jsonb, 'engine:HP1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 6) and not exists (select 1 from questions x where x.body = $j$শব্দের তীব্রতা 100 গুণ করলে তীব্রতা লেভেল কত বাড়ে?$j$ and x.source_note = 'engine:HP1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Δβ = 10 lg 100 = 20 dB।

অন্যগুলো কেন নয়:
- **খ:** × 10 dB।
- **গ:** 10 গুণে 10 dB, 100 গুণে 20 dB।
- **ঘ:** β = 10 lg(I/I₀): lg 100 = 2।

> β = 10 lg(I/I₀) dB।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$শব্দের তীব্রতা 100 গুণ করলে তীব্রতা লেভেল কত বাড়ে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100 dB"},{"key":"b","text":"20 dB"},{"key":"c","text":"10 dB"},{"key":"d","text":"2 dB"}]$j$::jsonb, 'engine:HP1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 6) and not exists (select 1 from questions x where x.body = $j$শব্দের তীব্রতা 100 গুণ করলে তীব্রতা লেভেল কত বাড়ে?$j$ and x.source_note = 'engine:HP1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Δβ = 10 lg 100 = 20 dB।

অন্যগুলো কেন নয়:
- **ক:** β = 10 lg(I/I₀): lg 100 = 2।
- **গ:** 10 গুণে 10 dB, 100 গুণে 20 dB।
- **ঘ:** × 10 dB।

> β = 10 lg(I/I₀) dB।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি শব্দের তীব্রতা $10^{-9}$ W/m²। তীব্রতা লেভেল কত? (I₀ = 10⁻¹² W/m²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"30 dB"},{"key":"b","text":"210 dB"},{"key":"c","text":"90 dB"},{"key":"d","text":"3 dB"}]$j$::jsonb, 'engine:HP1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 6) and not exists (select 1 from questions x where x.body = $j$একটি শব্দের তীব্রতা $10^{-9}$ W/m²। তীব্রতা লেভেল কত? (I₀ = 10⁻¹² W/m²)$j$ and x.source_note = 'engine:HP1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$β = 10 lg(I/I₀) = 10 × (12 − 9)।
= 30 dB।

অন্যগুলো কেন নয়:
- **খ:** সূচক বিয়োগ হয়।
- **গ:** lg(10^(−9)/10^(−12)) = 12 − 9।
- **ঘ:** dB তে × 10: β = 10 lg(I/I₀)।

> β = 10 lg(I/I₀) dB।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$শব্দের তীব্রতা 100 গুণ করলে তীব্রতা লেভেল কত বাড়ে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100 dB"},{"key":"b","text":"20 dB"},{"key":"c","text":"2 dB"},{"key":"d","text":"10 dB"}]$j$::jsonb, 'engine:HP1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 6) and not exists (select 1 from questions x where x.body = $j$শব্দের তীব্রতা 100 গুণ করলে তীব্রতা লেভেল কত বাড়ে?$j$ and x.source_note = 'engine:HP1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Δβ = 10 lg 100 = 20 dB।

অন্যগুলো কেন নয়:
- **ক:** β = 10 lg(I/I₀): lg 100 = 2।
- **গ:** × 10 dB।
- **ঘ:** 10 গুণে 10 dB, 100 গুণে 20 dB।

> β = 10 lg(I/I₀) dB।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$শব্দের তীব্রতা 100 গুণ করলে তীব্রতা লেভেল কত বাড়ে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20 dB"},{"key":"b","text":"100 dB"},{"key":"c","text":"10 dB"},{"key":"d","text":"2 dB"}]$j$::jsonb, 'engine:HP1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 6) and not exists (select 1 from questions x where x.body = $j$শব্দের তীব্রতা 100 গুণ করলে তীব্রতা লেভেল কত বাড়ে?$j$ and x.source_note = 'engine:HP1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Δβ = 10 lg 100 = 20 dB।

অন্যগুলো কেন নয়:
- **খ:** β = 10 lg(I/I₀): lg 100 = 2।
- **গ:** 10 গুণে 10 dB, 100 গুণে 20 dB।
- **ঘ:** × 10 dB।

> β = 10 lg(I/I₀) dB।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি শব্দের তীব্রতা $10^{-3}$ W/m²। তীব্রতা লেভেল কত? (I₀ = 10⁻¹² W/m²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"150 dB"},{"key":"b","text":"30 dB"},{"key":"c","text":"90 dB"},{"key":"d","text":"9 dB"}]$j$::jsonb, 'engine:HP1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 6) and not exists (select 1 from questions x where x.body = $j$একটি শব্দের তীব্রতা $10^{-3}$ W/m²। তীব্রতা লেভেল কত? (I₀ = 10⁻¹² W/m²)$j$ and x.source_note = 'engine:HP1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$β = 10 lg(I/I₀) = 10 × (12 − 3)।
= 90 dB।

অন্যগুলো কেন নয়:
- **ক:** সূচক বিয়োগ হয়।
- **খ:** lg(10^(−3)/10^(−12)) = 12 − 3।
- **ঘ:** dB তে × 10: β = 10 lg(I/I₀)।

> β = 10 lg(I/I₀) dB।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$শব্দের তীব্রতা 100 গুণ করলে তীব্রতা লেভেল কত বাড়ে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20 dB"},{"key":"b","text":"100 dB"},{"key":"c","text":"2 dB"},{"key":"d","text":"10 dB"}]$j$::jsonb, 'engine:HP1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 6) and not exists (select 1 from questions x where x.body = $j$শব্দের তীব্রতা 100 গুণ করলে তীব্রতা লেভেল কত বাড়ে?$j$ and x.source_note = 'engine:HP1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Δβ = 10 lg 100 = 20 dB।

অন্যগুলো কেন নয়:
- **খ:** β = 10 lg(I/I₀): lg 100 = 2।
- **গ:** × 10 dB।
- **ঘ:** 10 গুণে 10 dB, 100 গুণে 20 dB।

> β = 10 lg(I/I₀) dB।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$শব্দের তীব্রতা 100 গুণ করলে তীব্রতা লেভেল কত বাড়ে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 dB"},{"key":"b","text":"20 dB"},{"key":"c","text":"2 dB"},{"key":"d","text":"100 dB"}]$j$::jsonb, 'engine:HP1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 6) and not exists (select 1 from questions x where x.body = $j$শব্দের তীব্রতা 100 গুণ করলে তীব্রতা লেভেল কত বাড়ে?$j$ and x.source_note = 'engine:HP1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Δβ = 10 lg 100 = 20 dB।

অন্যগুলো কেন নয়:
- **ক:** 10 গুণে 10 dB, 100 গুণে 20 dB।
- **গ:** × 10 dB।
- **ঘ:** β = 10 lg(I/I₀): lg 100 = 2।

> β = 10 lg(I/I₀) dB।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$শব্দের তীব্রতা 100 গুণ করলে তীব্রতা লেভেল কত বাড়ে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 dB"},{"key":"b","text":"100 dB"},{"key":"c","text":"20 dB"},{"key":"d","text":"10 dB"}]$j$::jsonb, 'engine:HP1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 6) and not exists (select 1 from questions x where x.body = $j$শব্দের তীব্রতা 100 গুণ করলে তীব্রতা লেভেল কত বাড়ে?$j$ and x.source_note = 'engine:HP1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Δβ = 10 lg 100 = 20 dB।

অন্যগুলো কেন নয়:
- **ক:** × 10 dB।
- **খ:** β = 10 lg(I/I₀): lg 100 = 2।
- **ঘ:** 10 গুণে 10 dB, 100 গুণে 20 dB।

> β = 10 lg(I/I₀) dB।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি শব্দের তীব্রতা $10^{-9}$ W/m²। তীব্রতা লেভেল কত? (I₀ = 10⁻¹² W/m²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"210 dB"},{"key":"b","text":"3 dB"},{"key":"c","text":"90 dB"},{"key":"d","text":"30 dB"}]$j$::jsonb, 'engine:HP1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 6) and not exists (select 1 from questions x where x.body = $j$একটি শব্দের তীব্রতা $10^{-9}$ W/m²। তীব্রতা লেভেল কত? (I₀ = 10⁻¹² W/m²)$j$ and x.source_note = 'engine:HP1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$β = 10 lg(I/I₀) = 10 × (12 − 9)।
= 30 dB।

অন্যগুলো কেন নয়:
- **ক:** সূচক বিয়োগ হয়।
- **খ:** dB তে × 10: β = 10 lg(I/I₀)।
- **গ:** lg(10^(−9)/10^(−12)) = 12 − 9।

> β = 10 lg(I/I₀) dB।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি শব্দের তীব্রতা $10^{-4}$ W/m²। তীব্রতা লেভেল কত? (I₀ = 10⁻¹² W/m²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"80 dB"},{"key":"b","text":"40 dB"},{"key":"c","text":"160 dB"},{"key":"d","text":"8 dB"}]$j$::jsonb, 'engine:HP1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 6) and not exists (select 1 from questions x where x.body = $j$একটি শব্দের তীব্রতা $10^{-4}$ W/m²। তীব্রতা লেভেল কত? (I₀ = 10⁻¹² W/m²)$j$ and x.source_note = 'engine:HP1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$β = 10 lg(I/I₀) = 10 × (12 − 4)।
= 80 dB।

অন্যগুলো কেন নয়:
- **খ:** lg(10^(−4)/10^(−12)) = 12 − 4।
- **গ:** সূচক বিয়োগ হয়।
- **ঘ:** dB তে × 10: β = 10 lg(I/I₀)।

> β = 10 lg(I/I₀) dB।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি শব্দের তীব্রতা $10^{-6}$ W/m²। তীব্রতা লেভেল কত? (I₀ = 10⁻¹² W/m²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"60 dB"},{"key":"b","text":"180 dB"},{"key":"c","text":"6 dB"},{"key":"d","text":"120 dB"}]$j$::jsonb, 'engine:HP1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 6) and not exists (select 1 from questions x where x.body = $j$একটি শব্দের তীব্রতা $10^{-6}$ W/m²। তীব্রতা লেভেল কত? (I₀ = 10⁻¹² W/m²)$j$ and x.source_note = 'engine:HP1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$β = 10 lg(I/I₀) = 10 × (12 − 6)।
= 60 dB।

অন্যগুলো কেন নয়:
- **খ:** সূচক বিয়োগ হয়।
- **গ:** dB তে × 10: β = 10 lg(I/I₀)।
- **ঘ:** A common slip value — recheck each step.

> β = 10 lg(I/I₀) dB।$j$ from q;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy1', 9, 1); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি অগ্রগামী তরঙ্গের সমীকরণ y = 0.04 sin(400πt − 2πx), যেখানে সব রাশি SI এককে।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি অগ্রগামী তরঙ্গের সমীকরণ y = 0.04 sin(400πt − 2πx), যেখানে সব রাশি SI এককে।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy1', 9, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$তরঙ্গদৈর্ঘ্য কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$তরঙ্গের একই দশার পরপর দুটি কণার মধ্যবর্তী দূরত্ব, বা এক পর্যায়কালে তরঙ্গ যতটা এগোয়।$s$::text), null);
  tid := pg_temp.tid('phy1', 9, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$তরঙ্গ শক্তি বহন করে কিন্তু পদার্থ বহন করে না — ব্যাখ্যা করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$মাধ্যমের কণা শুধু সাম্যাবস্থানের দুপাশে কাঁপে; কম্পন একের পর এক কণায় সঞ্চারিত হয়ে শক্তি এগোয়।$s$::text), null);
  tid := pg_temp.tid('phy1', 9, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$তরঙ্গের কম্পাঙ্ক, তরঙ্গদৈর্ঘ্য ও বেগ নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ω = 400π → f = 200 Hz; k = 2π → λ = 1 m; v = fλ = 200 m/s।$s$::text), null);
  tid := pg_temp.tid('phy1', 9, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$x = 0.25 m ও x = 0.75 m এ অবস্থিত দুটি কণা একই দশায় না বিপরীত দশায় কাঁপবে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$Δx = 0.5 m = λ/2 → দশা পার্থক্য = (2π/λ)Δx = π → বিপরীত দশায়।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy1', 9, 4); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি অজানা কম্পাঙ্কের সুরশলাকা B কে 256 Hz কম্পাঙ্কের সুরশলাকা A এর সাথে একসাথে বাজালে প্রতি সেকেন্ডে 4টি বীট শোনা যায়। B তে সামান্য মোম লাগালে বীট সংখ্যা কমে 2 হয়।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি অজানা কম্পাঙ্কের সুরশলাকা B কে 256 Hz কম্পাঙ্কের সুরশলাকা A এর সাথে একসাথে বাজালে প্রতি সেকেন্ডে 4টি বীট শোনা যায়। B তে সামান্য মোম লাগালে বীট সংখ্যা কমে 2 হয়।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy1', 9, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$বীট কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$সামান্য ভিন্ন কম্পাঙ্কের দুটি শব্দের উপরিপাতনে শব্দের তীব্রতার পর্যায়ক্রমিক হ্রাস-বৃদ্ধি।$s$::text), null);
  tid := pg_temp.tid('phy1', 9, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$বীট শোনার জন্য কম্পাঙ্কের পার্থক্য 10 এর কম হতে হয় কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$মানুষের কানে শব্দের রেশ ~0.1 s থাকে; প্রতি সেকেন্ডে 10টির বেশি হলে আলাদা করে বোঝা যায় না।$s$::text), null);
  tid := pg_temp.tid('phy1', 9, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$B এর আসল কম্পাঙ্ক নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$সম্ভাব্য 252 বা 260 Hz; মোমে কম্পাঙ্ক কমে বীট কমেছে → B এর কম্পাঙ্ক বেশি ছিল: 260 Hz।$s$::text), null);
  tid := pg_temp.tid('phy1', 9, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$মোম লাগানোর পর B এর কম্পাঙ্ক কত এবং মোমের বদলে B কে ঘষে ক্ষয় করলে বীট সংখ্যার কী পরিবর্তন হতো — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$মোমের পর f_B = 258 Hz (বীট 2)। ঘষলে কম্পাঙ্ক বাড়ে (260 এর বেশি) → পার্থক্য বাড়ে → বীট 4 এর বেশি হতো।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy1', 9, 6); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি কারখানার মেশিন থেকে 10 m দূরে শব্দের তীব্রতা 10⁻⁶ W/m²। (শ্রাব্যতার সীমা I₀ = 10⁻¹² W/m²)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি কারখানার মেশিন থেকে 10 m দূরে শব্দের তীব্রতা 10⁻⁶ W/m²। (শ্রাব্যতার সীমা I₀ = 10⁻¹² W/m²)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy1', 9, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$শব্দের তীব্রতা কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$শব্দ বিস্তারের দিকে লম্বভাবে রাখা একক ক্ষেত্রফল দিয়ে একক সময়ে প্রবাহিত শক্তি (W/m²)।$s$::text), null);
  tid := pg_temp.tid('phy1', 9, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$তীব্রতা লেভেল প্রকাশে লগারিদমিক স্কেল ব্যবহার করা হয় কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$কানের সংবেদন তীব্রতার লগারিদমের সমানুপাতিক এবং তীব্রতার পরিসর খুব বড় (10⁻¹² থেকে ~1 W/m²)।$s$::text), null);
  tid := pg_temp.tid('phy1', 9, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$ওই স্থানে তীব্রতা লেভেল নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$β = 10 lg(10⁻⁶/10⁻¹²) = 60 dB।$s$::text), null);
  tid := pg_temp.tid('phy1', 9, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$একই রকম আরেকটি মেশিন চালু করলে তীব্রতা লেভেল দ্বিগুণ হবে কি না — গাণিতিকভাবে যাচাই করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$তীব্রতা দ্বিগুণ: β = 10 lg(2×10⁶) = 63 dB ≈ 63 dB — মাত্র ~3 dB বাড়ে, দ্বিগুণ (120 dB) নয়।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy1', 9, 5); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$1 m লম্বা একটি টানা তারের ভর 0.01 kg এবং টান 400 N। তারটির দুই প্রান্ত আটকানো।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$1 m লম্বা একটি টানা তারের ভর 0.01 kg এবং টান 400 N। তারটির দুই প্রান্ত আটকানো।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy1', 9, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$অনুনাদ কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$কোনো বস্তুর স্বাভাবিক কম্পাঙ্কের সমান কম্পাঙ্কের পর্যাবৃত্ত বল প্রয়োগে বিস্তার সর্বোচ্চ হওয়া।$s$::text), null);
  tid := pg_temp.tid('phy1', 9, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$সেতারের তারের টান বাড়ালে সুর চড়া হয় কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$f ∝ √T — টান বাড়লে কম্পাঙ্ক বাড়ে, তাই তীক্ষ্ণতা বাড়ে।$s$::text), null);
  tid := pg_temp.tid('phy1', 9, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$তারে তরঙ্গবেগ ও মূল সুরের কম্পাঙ্ক নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$μ = 0.01 kg/m; v = √(T/μ) = √40000 = 200 m/s; f₁ = v/2L = 100 Hz।$s$::text), null);
  tid := pg_temp.tid('phy1', 9, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$তারটিকে 300 Hz এর সুরশলাকার সাথে অনুনাদে আনতে টান না বদলে কী করা যায় — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$300 Hz = 3 × 100 Hz → তৃতীয় সমমেল (তিনটি লুপ) তৈরি করলে, অথবা দৈর্ঘ্য 1/3 m করলে মূল সুরই 300 Hz হয়।$s$::text), null);
end $do$;
