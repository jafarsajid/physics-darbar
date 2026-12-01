-- HSC Higher Math 1st paper ch8 (functions), ch9 (differentiation), ch10 (integration): engine items, snapshots, board CQs
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.8.3.t001', pg_temp.tid('hmath1', 8, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.8.3.t001","topic":3,"level":2,"vars":{"a":{"set":[2,3]},"b":{"set":[1,-1,2]},"p":{"set":[1,2,3]},"x":{"set":[1,2,-1]}},"variants":[{"stems":["f(x) = {a}x {signed(b)} এবং g(x) = x² {signed(p)} হলে (f∘g)({x}) এর মান কত?"],"answer":"a*(x*x+p)+b","format":"int","positive":false,"distractors":[{"expr":"(a*x+b)^2+p","why":"এটা (g∘f)(x)।"},{"expr":"a*x+b+x*x+p","why":"যোগ নয়, সংযোজন।"},{"expr":"a*(x*x+p)","why":"b যোগ করো।"}],"solution":["g({x}) = {=x*x+p}।","f({=x*x+p}) = {a} × {=x*x+p} {signed(b)} = {=a*(x*x+p)+b}।"]}],"concept":["(f∘g)(x) = f(g(x)); সাধারণত f∘g ≠ g∘f।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = 3x $- 1$ এবং g(x) = x² $+ 1$ হলে (f∘g)(−1) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"17"},{"key":"b","text":"5"},{"key":"c","text":"−2"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 3) and not exists (select 1 from questions x where x.body = $j$f(x) = 3x $- 1$ এবং g(x) = x² $+ 1$ হলে (f∘g)(−1) এর মান কত?$j$ and x.source_note = 'engine:HM1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$g(−1) = 2।
f(2) = 3 × 2 $- 1$ = 5।

অন্যগুলো কেন নয়:
- **ক:** এটা (g∘f)(x)।
- **গ:** যোগ নয়, সংযোজন।
- **ঘ:** b যোগ করো।

> (f∘g)(x) = f(g(x)); সাধারণত f∘g ≠ g∘f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = 3x $+ 2$ এবং g(x) = x² $+ 3$ হলে (f∘g)(2) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"15"},{"key":"b","text":"21"},{"key":"c","text":"23"},{"key":"d","text":"67"}]$j$::jsonb, 'engine:HM1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 3) and not exists (select 1 from questions x where x.body = $j$f(x) = 3x $+ 2$ এবং g(x) = x² $+ 3$ হলে (f∘g)(2) এর মান কত?$j$ and x.source_note = 'engine:HM1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$g(2) = 7।
f(7) = 3 × 7 $+ 2$ = 23।

অন্যগুলো কেন নয়:
- **ক:** যোগ নয়, সংযোজন।
- **খ:** b যোগ করো।
- **ঘ:** এটা (g∘f)(x)।

> (f∘g)(x) = f(g(x)); সাধারণত f∘g ≠ g∘f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = 3x $- 1$ এবং g(x) = x² $+ 3$ হলে (f∘g)(1) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"12"},{"key":"c","text":"7"},{"key":"d","text":"11"}]$j$::jsonb, 'engine:HM1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 3) and not exists (select 1 from questions x where x.body = $j$f(x) = 3x $- 1$ এবং g(x) = x² $+ 3$ হলে (f∘g)(1) এর মান কত?$j$ and x.source_note = 'engine:HM1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$g(1) = 4।
f(4) = 3 × 4 $- 1$ = 11।

অন্যগুলো কেন নয়:
- **ক:** যোগ নয়, সংযোজন।
- **খ:** b যোগ করো।
- **গ:** এটা (g∘f)(x)।

> (f∘g)(x) = f(g(x)); সাধারণত f∘g ≠ g∘f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = 2x $+ 2$ এবং g(x) = x² $+ 3$ হলে (f∘g)(−1) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"3"},{"key":"c","text":"8"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 3) and not exists (select 1 from questions x where x.body = $j$f(x) = 2x $+ 2$ এবং g(x) = x² $+ 3$ হলে (f∘g)(−1) এর মান কত?$j$ and x.source_note = 'engine:HM1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$g(−1) = 4।
f(4) = 2 × 4 $+ 2$ = 10।

অন্যগুলো কেন নয়:
- **খ:** এটা (g∘f)(x)।
- **গ:** b যোগ করো।
- **ঘ:** যোগ নয়, সংযোজন।

> (f∘g)(x) = f(g(x)); সাধারণত f∘g ≠ g∘f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = 3x $+ 1$ এবং g(x) = x² $+ 2$ হলে (f∘g)(−1) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"6"},{"key":"c","text":"9"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:HM1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 3) and not exists (select 1 from questions x where x.body = $j$f(x) = 3x $+ 1$ এবং g(x) = x² $+ 2$ হলে (f∘g)(−1) এর মান কত?$j$ and x.source_note = 'engine:HM1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$g(−1) = 3।
f(3) = 3 × 3 $+ 1$ = 10।

অন্যগুলো কেন নয়:
- **ক:** যোগ নয়, সংযোজন।
- **খ:** এটা (g∘f)(x)।
- **গ:** b যোগ করো।

> (f∘g)(x) = f(g(x)); সাধারণত f∘g ≠ g∘f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = 3x $+ 2$ এবং g(x) = x² $+ 3$ হলে (f∘g)(2) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"15"},{"key":"b","text":"67"},{"key":"c","text":"21"},{"key":"d","text":"23"}]$j$::jsonb, 'engine:HM1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 3) and not exists (select 1 from questions x where x.body = $j$f(x) = 3x $+ 2$ এবং g(x) = x² $+ 3$ হলে (f∘g)(2) এর মান কত?$j$ and x.source_note = 'engine:HM1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$g(2) = 7।
f(7) = 3 × 7 $+ 2$ = 23।

অন্যগুলো কেন নয়:
- **ক:** যোগ নয়, সংযোজন।
- **খ:** এটা (g∘f)(x)।
- **গ:** b যোগ করো।

> (f∘g)(x) = f(g(x)); সাধারণত f∘g ≠ g∘f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = 2x $+ 1$ এবং g(x) = x² $+ 3$ হলে (f∘g)(2) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"15"},{"key":"b","text":"12"},{"key":"c","text":"14"},{"key":"d","text":"28"}]$j$::jsonb, 'engine:HM1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 3) and not exists (select 1 from questions x where x.body = $j$f(x) = 2x $+ 1$ এবং g(x) = x² $+ 3$ হলে (f∘g)(2) এর মান কত?$j$ and x.source_note = 'engine:HM1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$g(2) = 7।
f(7) = 2 × 7 $+ 1$ = 15।

অন্যগুলো কেন নয়:
- **খ:** যোগ নয়, সংযোজন।
- **গ:** b যোগ করো।
- **ঘ:** এটা (g∘f)(x)।

> (f∘g)(x) = f(g(x)); সাধারণত f∘g ≠ g∘f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = 2x $+ 1$ এবং g(x) = x² $+ 2$ হলে (f∘g)(−1) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"7"},{"key":"c","text":"6"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 3) and not exists (select 1 from questions x where x.body = $j$f(x) = 2x $+ 1$ এবং g(x) = x² $+ 2$ হলে (f∘g)(−1) এর মান কত?$j$ and x.source_note = 'engine:HM1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$g(−1) = 3।
f(3) = 2 × 3 $+ 1$ = 7।

অন্যগুলো কেন নয়:
- **ক:** যোগ নয়, সংযোজন।
- **গ:** b যোগ করো।
- **ঘ:** এটা (g∘f)(x)।

> (f∘g)(x) = f(g(x)); সাধারণত f∘g ≠ g∘f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = 2x $- 1$ এবং g(x) = x² $+ 1$ হলে (f∘g)(−1) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"10"},{"key":"c","text":"−1"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 3) and not exists (select 1 from questions x where x.body = $j$f(x) = 2x $- 1$ এবং g(x) = x² $+ 1$ হলে (f∘g)(−1) এর মান কত?$j$ and x.source_note = 'engine:HM1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$g(−1) = 2।
f(2) = 2 × 2 $- 1$ = 3।

অন্যগুলো কেন নয়:
- **ক:** b যোগ করো।
- **খ:** এটা (g∘f)(x)।
- **গ:** যোগ নয়, সংযোজন।

> (f∘g)(x) = f(g(x)); সাধারণত f∘g ≠ g∘f।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = 2x $+ 1$ এবং g(x) = x² $+ 1$ হলে (f∘g)(2) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"26"},{"key":"c","text":"11"},{"key":"d","text":"22"}]$j$::jsonb, 'engine:HM1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 3) and not exists (select 1 from questions x where x.body = $j$f(x) = 2x $+ 1$ এবং g(x) = x² $+ 1$ হলে (f∘g)(2) এর মান কত?$j$ and x.source_note = 'engine:HM1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$g(2) = 5।
f(5) = 2 × 5 $+ 1$ = 11।

অন্যগুলো কেন নয়:
- **ক:** যোগ নয়, সংযোজন।
- **খ:** এটা (g∘f)(x)।
- **ঘ:** A common slip value — recheck each step.

> (f∘g)(x) = f(g(x)); সাধারণত f∘g ≠ g∘f।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.8.2.t001', pg_temp.tid('hmath1', 8, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.8.2.t001","topic":2,"level":2,"vars":{"a":{"set":[2,3,5]},"b":{"set":[1,3,4,-2]}},"variants":[{"stems":["f(x) = {a}x {signed(b)} এর বিপরীত ফাংশন $f^{-1}(x)$ এ x = 7 বসালে মান কত?"],"answer":"(7-b)/a","format":"frac","positive":false,"distractors":[{"expr":"(7+b)/a","why":"y = ax + b → x = (y − b)/a।"},{"expr":"a*7+b","why":"এটা f(7)।"},{"expr":"7/a-b","why":"b আগে বিয়োগ, তারপর ভাগ।"}],"solution":["$f^{-1}(x) = \\frac{x - b}{a}$।","f⁻¹(7) = (7 {signed(-b)})/{a} = {=(7-b)/a|frac}।"]}],"concept":["f(f⁻¹(x)) = x।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = 2x $+ 3$ এর বিপরীত ফাংশন $f^{-1}(x)$ এ x = 7 বসালে মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"5"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"17"}]$j$::jsonb, 'engine:HM1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$f(x) = 2x $+ 3$ এর বিপরীত ফাংশন $f^{-1}(x)$ এ x = 7 বসালে মান কত?$j$ and x.source_note = 'engine:HM1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$$f^{-1}(x) = \frac{x - b}{a}$।
f⁻¹(7) = (7 $- 3$)/2 = 2।

অন্যগুলো কেন নয়:
- **খ:** y = ax + b → x = (y − b)/a।
- **গ:** b আগে বিয়োগ, তারপর ভাগ।
- **ঘ:** এটা f(7)।

> f(f⁻¹(x)) = x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = 2x $+ 4$ এর বিপরীত ফাংশন $f^{-1}(x)$ এ x = 7 বসালে মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{11}{2}$"},{"key":"b","text":"18"},{"key":"c","text":"$-\\frac{1}{2}$"},{"key":"d","text":"$\\frac{3}{2}$"}]$j$::jsonb, 'engine:HM1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$f(x) = 2x $+ 4$ এর বিপরীত ফাংশন $f^{-1}(x)$ এ x = 7 বসালে মান কত?$j$ and x.source_note = 'engine:HM1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$$f^{-1}(x) = \frac{x - b}{a}$।
f⁻¹(7) = (7 $- 4$)/2 = $\frac{3}{2}$।

অন্যগুলো কেন নয়:
- **ক:** y = ax + b → x = (y − b)/a।
- **খ:** এটা f(7)।
- **গ:** b আগে বিয়োগ, তারপর ভাগ।

> f(f⁻¹(x)) = x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = 2x $- 2$ এর বিপরীত ফাংশন $f^{-1}(x)$ এ x = 7 বসালে মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{11}{2}$"},{"key":"b","text":"12"},{"key":"c","text":"$\\frac{9}{2}$"},{"key":"d","text":"$\\frac{5}{2}$"}]$j$::jsonb, 'engine:HM1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$f(x) = 2x $- 2$ এর বিপরীত ফাংশন $f^{-1}(x)$ এ x = 7 বসালে মান কত?$j$ and x.source_note = 'engine:HM1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$f^{-1}(x) = \frac{x - b}{a}$।
f⁻¹(7) = (7 $+ 2$)/2 = $\frac{9}{2}$।

অন্যগুলো কেন নয়:
- **ক:** b আগে বিয়োগ, তারপর ভাগ।
- **খ:** এটা f(7)।
- **ঘ:** y = ax + b → x = (y − b)/a।

> f(f⁻¹(x)) = x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = 2x $+ 4$ এর বিপরীত ফাংশন $f^{-1}(x)$ এ x = 7 বসালে মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"18"},{"key":"b","text":"$\\frac{3}{2}$"},{"key":"c","text":"$-\\frac{1}{2}$"},{"key":"d","text":"$\\frac{11}{2}$"}]$j$::jsonb, 'engine:HM1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$f(x) = 2x $+ 4$ এর বিপরীত ফাংশন $f^{-1}(x)$ এ x = 7 বসালে মান কত?$j$ and x.source_note = 'engine:HM1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$f^{-1}(x) = \frac{x - b}{a}$।
f⁻¹(7) = (7 $- 4$)/2 = $\frac{3}{2}$।

অন্যগুলো কেন নয়:
- **ক:** এটা f(7)।
- **গ:** b আগে বিয়োগ, তারপর ভাগ।
- **ঘ:** y = ax + b → x = (y − b)/a।

> f(f⁻¹(x)) = x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = 5x $+ 1$ এর বিপরীত ফাংশন $f^{-1}(x)$ এ x = 7 বসালে মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{2}{5}$"},{"key":"b","text":"$\\frac{8}{5}$"},{"key":"c","text":"36"},{"key":"d","text":"$\\frac{6}{5}$"}]$j$::jsonb, 'engine:HM1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$f(x) = 5x $+ 1$ এর বিপরীত ফাংশন $f^{-1}(x)$ এ x = 7 বসালে মান কত?$j$ and x.source_note = 'engine:HM1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$$f^{-1}(x) = \frac{x - b}{a}$।
f⁻¹(7) = (7 $- 1$)/5 = $\frac{6}{5}$।

অন্যগুলো কেন নয়:
- **ক:** b আগে বিয়োগ, তারপর ভাগ।
- **খ:** y = ax + b → x = (y − b)/a।
- **গ:** এটা f(7)।

> f(f⁻¹(x)) = x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = 3x $+ 3$ এর বিপরীত ফাংশন $f^{-1}(x)$ এ x = 7 বসালে মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{2}{3}$"},{"key":"b","text":"24"},{"key":"c","text":"$\\frac{4}{3}$"},{"key":"d","text":"$\\frac{10}{3}$"}]$j$::jsonb, 'engine:HM1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$f(x) = 3x $+ 3$ এর বিপরীত ফাংশন $f^{-1}(x)$ এ x = 7 বসালে মান কত?$j$ and x.source_note = 'engine:HM1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$f^{-1}(x) = \frac{x - b}{a}$।
f⁻¹(7) = (7 $- 3$)/3 = $\frac{4}{3}$।

অন্যগুলো কেন নয়:
- **ক:** b আগে বিয়োগ, তারপর ভাগ।
- **খ:** এটা f(7)।
- **ঘ:** y = ax + b → x = (y − b)/a।

> f(f⁻¹(x)) = x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = 2x $+ 1$ এর বিপরীত ফাংশন $f^{-1}(x)$ এ x = 7 বসালে মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"3"},{"key":"c","text":"$\\frac{5}{2}$"},{"key":"d","text":"15"}]$j$::jsonb, 'engine:HM1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$f(x) = 2x $+ 1$ এর বিপরীত ফাংশন $f^{-1}(x)$ এ x = 7 বসালে মান কত?$j$ and x.source_note = 'engine:HM1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$f^{-1}(x) = \frac{x - b}{a}$।
f⁻¹(7) = (7 $- 1$)/2 = 3।

অন্যগুলো কেন নয়:
- **ক:** y = ax + b → x = (y − b)/a।
- **গ:** b আগে বিয়োগ, তারপর ভাগ।
- **ঘ:** এটা f(7)।

> f(f⁻¹(x)) = x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = 5x $- 2$ এর বিপরীত ফাংশন $f^{-1}(x)$ এ x = 7 বসালে মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"$\\frac{9}{5}$"},{"key":"c","text":"33"},{"key":"d","text":"$\\frac{17}{5}$"}]$j$::jsonb, 'engine:HM1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$f(x) = 5x $- 2$ এর বিপরীত ফাংশন $f^{-1}(x)$ এ x = 7 বসালে মান কত?$j$ and x.source_note = 'engine:HM1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$f^{-1}(x) = \frac{x - b}{a}$।
f⁻¹(7) = (7 $+ 2$)/5 = $\frac{9}{5}$।

অন্যগুলো কেন নয়:
- **ক:** y = ax + b → x = (y − b)/a।
- **গ:** এটা f(7)।
- **ঘ:** b আগে বিয়োগ, তারপর ভাগ।

> f(f⁻¹(x)) = x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = 2x $- 2$ এর বিপরীত ফাংশন $f^{-1}(x)$ এ x = 7 বসালে মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12"},{"key":"b","text":"$\\frac{5}{2}$"},{"key":"c","text":"$\\frac{9}{2}$"},{"key":"d","text":"$\\frac{11}{2}$"}]$j$::jsonb, 'engine:HM1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$f(x) = 2x $- 2$ এর বিপরীত ফাংশন $f^{-1}(x)$ এ x = 7 বসালে মান কত?$j$ and x.source_note = 'engine:HM1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$f^{-1}(x) = \frac{x - b}{a}$।
f⁻¹(7) = (7 $+ 2$)/2 = $\frac{9}{2}$।

অন্যগুলো কেন নয়:
- **ক:** এটা f(7)।
- **খ:** y = ax + b → x = (y − b)/a।
- **ঘ:** b আগে বিয়োগ, তারপর ভাগ।

> f(f⁻¹(x)) = x।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = 5x $+ 4$ এর বিপরীত ফাংশন $f^{-1}(x)$ এ x = 7 বসালে মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{11}{5}$"},{"key":"b","text":"39"},{"key":"c","text":"$\\frac{3}{5}$"},{"key":"d","text":"$-\\frac{13}{5}$"}]$j$::jsonb, 'engine:HM1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 2) and not exists (select 1 from questions x where x.body = $j$f(x) = 5x $+ 4$ এর বিপরীত ফাংশন $f^{-1}(x)$ এ x = 7 বসালে মান কত?$j$ and x.source_note = 'engine:HM1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$f^{-1}(x) = \frac{x - b}{a}$।
f⁻¹(7) = (7 $- 4$)/5 = $\frac{3}{5}$।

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
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.8.4.t001', pg_temp.tid('hmath1', 8, 4), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HM1.8.4.t001","topic":4,"level":1,"vars":{"a":{"set":[-5,-3,2,4,-7]},"b":{"set":[1,3,-2]}},"variants":[{"stems":["f(x) = |x {signed(b)}| হলে f({a}) এর মান কত?"],"answer":"abs(a+b)","format":"int","positive":false,"distractors":[{"expr":"a+b","why":"পরম মান অঋণাত্মক।"},{"expr":"abs(a)+abs(b)","why":"আগে যোগ, তারপর পরম মান।"},{"expr":"-(a+b)","why":"পরম মান দেখো।"}],"solution":["f({a}) = |{a} {signed(b)}| = |{=a+b}|।","= {=abs(a+b)}।"]}],"concept":["|x| = x যদি x ≥ 0, −x যদি x < 0।"],"constraints":["a+b != 0"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = |x $- 2$| হলে f(−3) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"5"},{"key":"b","text":"−5"},{"key":"c","text":"10"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 4) and not exists (select 1 from questions x where x.body = $j$f(x) = |x $- 2$| হলে f(−3) এর মান কত?$j$ and x.source_note = 'engine:HM1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f(−3) = |−3 $- 2$| = |−5|।
= 5।

অন্যগুলো কেন নয়:
- **খ:** পরম মান অঋণাত্মক।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> |x| = x যদি x ≥ 0, −x যদি x < 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = |x $- 2$| হলে f(−3) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"5"},{"key":"b","text":"10"},{"key":"c","text":"−5"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 4) and not exists (select 1 from questions x where x.body = $j$f(x) = |x $- 2$| হলে f(−3) এর মান কত?$j$ and x.source_note = 'engine:HM1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f(−3) = |−3 $- 2$| = |−5|।
= 5।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** পরম মান অঋণাত্মক।
- **ঘ:** A common slip value — recheck each step.

> |x| = x যদি x ≥ 0, −x যদি x < 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = |x $+ 1$| হলে f(−7) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"−6"},{"key":"b","text":"12"},{"key":"c","text":"8"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 4) and not exists (select 1 from questions x where x.body = $j$f(x) = |x $+ 1$| হলে f(−7) এর মান কত?$j$ and x.source_note = 'engine:HM1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$f(−7) = |−7 $+ 1$| = |−6|।
= 6।

অন্যগুলো কেন নয়:
- **ক:** পরম মান অঋণাত্মক।
- **খ:** A common slip value — recheck each step.
- **গ:** আগে যোগ, তারপর পরম মান।

> |x| = x যদি x ≥ 0, −x যদি x < 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = |x $+ 3$| হলে f(4) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"−7"},{"key":"b","text":"8"},{"key":"c","text":"14"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:HM1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 4) and not exists (select 1 from questions x where x.body = $j$f(x) = |x $+ 3$| হলে f(4) এর মান কত?$j$ and x.source_note = 'engine:HM1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$f(4) = |4 $+ 3$| = |7|।
= 7।

অন্যগুলো কেন নয়:
- **ক:** পরম মান দেখো।
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> |x| = x যদি x ≥ 0, −x যদি x < 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = |x $+ 1$| হলে f(−5) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"−4"},{"key":"b","text":"4"},{"key":"c","text":"8"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 4) and not exists (select 1 from questions x where x.body = $j$f(x) = |x $+ 1$| হলে f(−5) এর মান কত?$j$ and x.source_note = 'engine:HM1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$f(−5) = |−5 $+ 1$| = |−4|।
= 4।

অন্যগুলো কেন নয়:
- **ক:** পরম মান অঋণাত্মক।
- **গ:** A common slip value — recheck each step.
- **ঘ:** আগে যোগ, তারপর পরম মান।

> |x| = x যদি x ≥ 0, −x যদি x < 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = |x $+ 3$| হলে f(−7) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"4"},{"key":"b","text":"−4"},{"key":"c","text":"8"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:HM1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 4) and not exists (select 1 from questions x where x.body = $j$f(x) = |x $+ 3$| হলে f(−7) এর মান কত?$j$ and x.source_note = 'engine:HM1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f(−7) = |−7 $+ 3$| = |−4|।
= 4।

অন্যগুলো কেন নয়:
- **খ:** পরম মান অঋণাত্মক।
- **গ:** A common slip value — recheck each step.
- **ঘ:** আগে যোগ, তারপর পরম মান।

> |x| = x যদি x ≥ 0, −x যদি x < 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = |x $+ 1$| হলে f(−7) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"8"},{"key":"b","text":"12"},{"key":"c","text":"−6"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 4) and not exists (select 1 from questions x where x.body = $j$f(x) = |x $+ 1$| হলে f(−7) এর মান কত?$j$ and x.source_note = 'engine:HM1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$f(−7) = |−7 $+ 1$| = |−6|।
= 6।

অন্যগুলো কেন নয়:
- **ক:** আগে যোগ, তারপর পরম মান।
- **খ:** A common slip value — recheck each step.
- **গ:** পরম মান অঋণাত্মক।

> |x| = x যদি x ≥ 0, −x যদি x < 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = |x $+ 1$| হলে f(−5) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"8"},{"key":"b","text":"−4"},{"key":"c","text":"6"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 4) and not exists (select 1 from questions x where x.body = $j$f(x) = |x $+ 1$| হলে f(−5) এর মান কত?$j$ and x.source_note = 'engine:HM1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$f(−5) = |−5 $+ 1$| = |−4|।
= 4।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** পরম মান অঋণাত্মক।
- **গ:** আগে যোগ, তারপর পরম মান।

> |x| = x যদি x ≥ 0, −x যদি x < 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = |x $+ 3$| হলে f(2) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"10"},{"key":"b","text":"6"},{"key":"c","text":"−5"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 4) and not exists (select 1 from questions x where x.body = $j$f(x) = |x $+ 3$| হলে f(2) এর মান কত?$j$ and x.source_note = 'engine:HM1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$f(2) = |2 $+ 3$| = |5|।
= 5।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **গ:** পরম মান দেখো।

> |x| = x যদি x ≥ 0, −x যদি x < 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = |x $+ 1$| হলে f(2) এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"4"},{"key":"b","text":"3"},{"key":"c","text":"6"},{"key":"d","text":"−3"}]$j$::jsonb, 'engine:HM1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 8, 4) and not exists (select 1 from questions x where x.body = $j$f(x) = |x $+ 1$| হলে f(2) এর মান কত?$j$ and x.source_note = 'engine:HM1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$f(2) = |2 $+ 1$| = |3|।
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
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.9.6.t001', pg_temp.tid('hmath1', 9, 6), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.9.6.t001","topic":6,"level":2,"vars":{"a":{"set":[1,2,3]},"b":{"set":[-1,-2,1,3]},"x":{"set":[1,2,-1]}},"variants":[{"stems":["y = {a}x³ {signed(b)}x² বক্ররেখার x = {x} বিন্দুতে স্পর্শকের ঢাল কত?"],"answer":"3*a*x*x + 2*b*x","format":"int","positive":false,"distractors":[{"expr":"a*x*x*x + b*x*x","why":"এটা y এর মান; dy/dx নাও।"},{"expr":"3*a*x + 2*b","why":"ঘাত কমাও কিন্তু x বসাও সঠিকভাবে।"},{"expr":"3*a*x*x + b*x","why":"x² এর অন্তরজ 2x।"}],"solution":["dy/dx = {=3*a}x² {signed(2*b)}x।","x = {x} এ = {=3*a*x*x + 2*b*x}।"]}],"concept":["স্পর্শকের ঢাল = dy/dx; অভিলম্বের ঢাল = −1/(dy/dx)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = 2x³ $- 1$x² বক্ররেখার x = 2 বিন্দুতে স্পর্শকের ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"22"},{"key":"c","text":"12"},{"key":"d","text":"20"}]$j$::jsonb, 'engine:HM1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$y = 2x³ $- 1$x² বক্ররেখার x = 2 বিন্দুতে স্পর্শকের ঢাল কত?$j$ and x.source_note = 'engine:HM1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$dy/dx = 6x² $- 2$x।
x = 2 এ = 20।

অন্যগুলো কেন নয়:
- **ক:** ঘাত কমাও কিন্তু x বসাও সঠিকভাবে।
- **খ:** x² এর অন্তরজ 2x।
- **গ:** এটা y এর মান; dy/dx নাও।

> স্পর্শকের ঢাল = dy/dx; অভিলম্বের ঢাল = −1/(dy/dx)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = 3x³ $+ 1$x² বক্ররেখার x = 1 বিন্দুতে স্পর্শকের ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"11"},{"key":"c","text":"4"},{"key":"d","text":"22"}]$j$::jsonb, 'engine:HM1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$y = 3x³ $+ 1$x² বক্ররেখার x = 1 বিন্দুতে স্পর্শকের ঢাল কত?$j$ and x.source_note = 'engine:HM1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$dy/dx = 9x² $+ 2$x।
x = 1 এ = 11।

অন্যগুলো কেন নয়:
- **ক:** x² এর অন্তরজ 2x।
- **গ:** এটা y এর মান; dy/dx নাও।
- **ঘ:** A common slip value — recheck each step.

> স্পর্শকের ঢাল = dy/dx; অভিলম্বের ঢাল = −1/(dy/dx)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = 3x³ $- 2$x² বক্ররেখার x = 1 বিন্দুতে স্পর্শকের ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7"},{"key":"b","text":"10"},{"key":"c","text":"1"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$y = 3x³ $- 2$x² বক্ররেখার x = 1 বিন্দুতে স্পর্শকের ঢাল কত?$j$ and x.source_note = 'engine:HM1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$dy/dx = 9x² $- 4$x।
x = 1 এ = 5।

অন্যগুলো কেন নয়:
- **ক:** x² এর অন্তরজ 2x।
- **খ:** A common slip value — recheck each step.
- **গ:** এটা y এর মান; dy/dx নাও।

> স্পর্শকের ঢাল = dy/dx; অভিলম্বের ঢাল = −1/(dy/dx)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = 3x³ $+ 3$x² বক্ররেখার x = 1 বিন্দুতে স্পর্শকের ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"30"},{"key":"b","text":"6"},{"key":"c","text":"15"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:HM1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$y = 3x³ $+ 3$x² বক্ররেখার x = 1 বিন্দুতে স্পর্শকের ঢাল কত?$j$ and x.source_note = 'engine:HM1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$dy/dx = 9x² $+ 6$x।
x = 1 এ = 15।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** এটা y এর মান; dy/dx নাও।
- **ঘ:** x² এর অন্তরজ 2x।

> স্পর্শকের ঢাল = dy/dx; অভিলম্বের ঢাল = −1/(dy/dx)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = 1x³ $- 1$x² বক্ররেখার x = 1 বিন্দুতে স্পর্শকের ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"0"},{"key":"c","text":"1"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$y = 1x³ $- 1$x² বক্ররেখার x = 1 বিন্দুতে স্পর্শকের ঢাল কত?$j$ and x.source_note = 'engine:HM1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$dy/dx = 3x² $- 2$x।
x = 1 এ = 1।

অন্যগুলো কেন নয়:
- **ক:** x² এর অন্তরজ 2x।
- **খ:** এটা y এর মান; dy/dx নাও।
- **ঘ:** A common slip value — recheck each step.

> স্পর্শকের ঢাল = dy/dx; অভিলম্বের ঢাল = −1/(dy/dx)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = 3x³ $+ 3$x² বক্ররেখার x = 1 বিন্দুতে স্পর্শকের ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"15"},{"key":"b","text":"30"},{"key":"c","text":"12"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$y = 3x³ $+ 3$x² বক্ররেখার x = 1 বিন্দুতে স্পর্শকের ঢাল কত?$j$ and x.source_note = 'engine:HM1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$dy/dx = 9x² $+ 6$x।
x = 1 এ = 15।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** x² এর অন্তরজ 2x।
- **ঘ:** এটা y এর মান; dy/dx নাও।

> স্পর্শকের ঢাল = dy/dx; অভিলম্বের ঢাল = −1/(dy/dx)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = 2x³ $+ 1$x² বক্ররেখার x = −1 বিন্দুতে স্পর্শকের ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−4"},{"key":"b","text":"4"},{"key":"c","text":"−1"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$y = 2x³ $+ 1$x² বক্ররেখার x = −1 বিন্দুতে স্পর্শকের ঢাল কত?$j$ and x.source_note = 'engine:HM1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$dy/dx = 6x² $+ 2$x।
x = −1 এ = 4।

অন্যগুলো কেন নয়:
- **ক:** ঘাত কমাও কিন্তু x বসাও সঠিকভাবে।
- **গ:** এটা y এর মান; dy/dx নাও।
- **ঘ:** x² এর অন্তরজ 2x।

> স্পর্শকের ঢাল = dy/dx; অভিলম্বের ঢাল = −1/(dy/dx)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = 1x³ $- 1$x² বক্ররেখার x = 2 বিন্দুতে স্পর্শকের ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"8"},{"key":"c","text":"4"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:HM1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$y = 1x³ $- 1$x² বক্ররেখার x = 2 বিন্দুতে স্পর্শকের ঢাল কত?$j$ and x.source_note = 'engine:HM1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$dy/dx = 3x² $- 2$x।
x = 2 এ = 8।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** এটা y এর মান; dy/dx নাও।
- **ঘ:** x² এর অন্তরজ 2x।

> স্পর্শকের ঢাল = dy/dx; অভিলম্বের ঢাল = −1/(dy/dx)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = 2x³ $- 2$x² বক্ররেখার x = −1 বিন্দুতে স্পর্শকের ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−4"},{"key":"b","text":"10"},{"key":"c","text":"−10"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HM1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$y = 2x³ $- 2$x² বক্ররেখার x = −1 বিন্দুতে স্পর্শকের ঢাল কত?$j$ and x.source_note = 'engine:HM1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$dy/dx = 6x² $- 4$x।
x = −1 এ = 10।

অন্যগুলো কেন নয়:
- **ক:** এটা y এর মান; dy/dx নাও।
- **গ:** ঘাত কমাও কিন্তু x বসাও সঠিকভাবে।
- **ঘ:** x² এর অন্তরজ 2x।

> স্পর্শকের ঢাল = dy/dx; অভিলম্বের ঢাল = −1/(dy/dx)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = 2x³ $- 2$x² বক্ররেখার x = 2 বিন্দুতে স্পর্শকের ঢাল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"32"},{"key":"b","text":"8"},{"key":"c","text":"20"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:HM1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$y = 2x³ $- 2$x² বক্ররেখার x = 2 বিন্দুতে স্পর্শকের ঢাল কত?$j$ and x.source_note = 'engine:HM1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$dy/dx = 6x² $- 4$x।
x = 2 এ = 16।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** এটা y এর মান; dy/dx নাও।
- **গ:** x² এর অন্তরজ 2x।

> স্পর্শকের ঢাল = dy/dx; অভিলম্বের ঢাল = −1/(dy/dx)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.9.6.t002', pg_temp.tid('hmath1', 9, 6), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.9.6.t002","topic":6,"level":2,"vars":{"a":{"set":[2,4,6,8]},"b":{"set":[3,5,7]}},"variants":[{"stems":["f(x) = x² − {a}x {signed(b)} এর লঘুমান কত?"],"answer":"b - a*a/4","format":"frac","positive":false,"distractors":[{"expr":"b","why":"x = a/2 এ মান বসাও।"},{"expr":"a/2","why":"এটা লঘুমানের x-বিন্দু।"},{"expr":"b + a*a/4","why":"চিহ্ন।"}],"solution":["f′(x) = 2x − {a} = 0 → x = {=a/2}; f″ = 2 > 0 → লঘু।","লঘুমান = {=(a/2)^2} − {=a*a/2} {signed(b)} = {=b-a*a/4|frac}।"]}],"concept":["f′ = 0 ও f″ > 0 → লঘুমান; f″ < 0 → গুরুমান।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = x² − 6x $+ 3$ এর লঘুমান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−6"},{"key":"b","text":"−12"},{"key":"c","text":"3"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:HM1.9.6.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$f(x) = x² − 6x $+ 3$ এর লঘুমান কত?$j$ and x.source_note = 'engine:HM1.9.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f′(x) = 2x − 6 = 0 → x = 3; f″ = 2 > 0 → লঘু।
লঘুমান = 9 − 18 $+ 3$ = −6।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** x = a/2 এ মান বসাও।
- **ঘ:** চিহ্ন।

> f′ = 0 ও f″ > 0 → লঘুমান; f″ < 0 → গুরুমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = x² − 8x $+ 3$ এর লঘুমান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"19"},{"key":"c","text":"−13"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM1.9.6.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$f(x) = x² − 8x $+ 3$ এর লঘুমান কত?$j$ and x.source_note = 'engine:HM1.9.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$f′(x) = 2x − 8 = 0 → x = 4; f″ = 2 > 0 → লঘু।
লঘুমান = 16 − 32 $+ 3$ = −13।

অন্যগুলো কেন নয়:
- **ক:** এটা লঘুমানের x-বিন্দু।
- **খ:** চিহ্ন।
- **ঘ:** x = a/2 এ মান বসাও।

> f′ = 0 ও f″ > 0 → লঘুমান; f″ < 0 → গুরুমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = x² − 2x $+ 7$ এর লঘুমান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"6"},{"key":"c","text":"7"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM1.9.6.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$f(x) = x² − 2x $+ 7$ এর লঘুমান কত?$j$ and x.source_note = 'engine:HM1.9.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$f′(x) = 2x − 2 = 0 → x = 1; f″ = 2 > 0 → লঘু।
লঘুমান = 1 − 2 $+ 7$ = 6।

অন্যগুলো কেন নয়:
- **ক:** চিহ্ন।
- **গ:** x = a/2 এ মান বসাও।
- **ঘ:** এটা লঘুমানের x-বিন্দু।

> f′ = 0 ও f″ > 0 → লঘুমান; f″ < 0 → গুরুমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = x² − 6x $+ 7$ এর লঘুমান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7"},{"key":"b","text":"16"},{"key":"c","text":"3"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:HM1.9.6.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$f(x) = x² − 6x $+ 7$ এর লঘুমান কত?$j$ and x.source_note = 'engine:HM1.9.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$f′(x) = 2x − 6 = 0 → x = 3; f″ = 2 > 0 → লঘু।
লঘুমান = 9 − 18 $+ 7$ = −2।

অন্যগুলো কেন নয়:
- **ক:** x = a/2 এ মান বসাও।
- **খ:** চিহ্ন।
- **গ:** এটা লঘুমানের x-বিন্দু।

> f′ = 0 ও f″ > 0 → লঘুমান; f″ < 0 → গুরুমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = x² − 8x $+ 5$ এর লঘুমান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"4"},{"key":"c","text":"21"},{"key":"d","text":"−11"}]$j$::jsonb, 'engine:HM1.9.6.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$f(x) = x² − 8x $+ 5$ এর লঘুমান কত?$j$ and x.source_note = 'engine:HM1.9.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$f′(x) = 2x − 8 = 0 → x = 4; f″ = 2 > 0 → লঘু।
লঘুমান = 16 − 32 $+ 5$ = −11।

অন্যগুলো কেন নয়:
- **ক:** x = a/2 এ মান বসাও।
- **খ:** এটা লঘুমানের x-বিন্দু।
- **গ:** চিহ্ন।

> f′ = 0 ও f″ > 0 → লঘুমান; f″ < 0 → গুরুমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = x² − 4x $+ 7$ এর লঘুমান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"11"},{"key":"c","text":"7"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM1.9.6.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$f(x) = x² − 4x $+ 7$ এর লঘুমান কত?$j$ and x.source_note = 'engine:HM1.9.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$f′(x) = 2x − 4 = 0 → x = 2; f″ = 2 > 0 → লঘু।
লঘুমান = 4 − 8 $+ 7$ = 3।

অন্যগুলো কেন নয়:
- **ক:** এটা লঘুমানের x-বিন্দু।
- **খ:** চিহ্ন।
- **গ:** x = a/2 এ মান বসাও।

> f′ = 0 ও f″ > 0 → লঘুমান; f″ < 0 → গুরুমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = x² − 4x $+ 7$ এর লঘুমান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"2"},{"key":"c","text":"7"},{"key":"d","text":"11"}]$j$::jsonb, 'engine:HM1.9.6.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$f(x) = x² − 4x $+ 7$ এর লঘুমান কত?$j$ and x.source_note = 'engine:HM1.9.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f′(x) = 2x − 4 = 0 → x = 2; f″ = 2 > 0 → লঘু।
লঘুমান = 4 − 8 $+ 7$ = 3।

অন্যগুলো কেন নয়:
- **খ:** এটা লঘুমানের x-বিন্দু।
- **গ:** x = a/2 এ মান বসাও।
- **ঘ:** চিহ্ন।

> f′ = 0 ও f″ > 0 → লঘুমান; f″ < 0 → গুরুমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = x² − 4x $+ 3$ এর লঘুমান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−1"},{"key":"b","text":"2"},{"key":"c","text":"7"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM1.9.6.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$f(x) = x² − 4x $+ 3$ এর লঘুমান কত?$j$ and x.source_note = 'engine:HM1.9.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f′(x) = 2x − 4 = 0 → x = 2; f″ = 2 > 0 → লঘু।
লঘুমান = 4 − 8 $+ 3$ = −1।

অন্যগুলো কেন নয়:
- **খ:** এটা লঘুমানের x-বিন্দু।
- **গ:** চিহ্ন।
- **ঘ:** x = a/2 এ মান বসাও।

> f′ = 0 ও f″ > 0 → লঘুমান; f″ < 0 → গুরুমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = x² − 2x $+ 3$ এর লঘুমান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"4"},{"key":"c","text":"3"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM1.9.6.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$f(x) = x² − 2x $+ 3$ এর লঘুমান কত?$j$ and x.source_note = 'engine:HM1.9.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f′(x) = 2x − 2 = 0 → x = 1; f″ = 2 > 0 → লঘু।
লঘুমান = 1 − 2 $+ 3$ = 2।

অন্যগুলো কেন নয়:
- **খ:** চিহ্ন।
- **গ:** x = a/2 এ মান বসাও।
- **ঘ:** এটা লঘুমানের x-বিন্দু।

> f′ = 0 ও f″ > 0 → লঘুমান; f″ < 0 → গুরুমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = x² − 2x $+ 3$ এর লঘুমান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"2"},{"key":"c","text":"4"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM1.9.6.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 9, 6) and not exists (select 1 from questions x where x.body = $j$f(x) = x² − 2x $+ 3$ এর লঘুমান কত?$j$ and x.source_note = 'engine:HM1.9.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$f′(x) = 2x − 2 = 0 → x = 1; f″ = 2 > 0 → লঘু।
লঘুমান = 1 − 2 $+ 3$ = 2।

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
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.10.1.t001', pg_temp.tid('hmath1', 10, 1), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HM1.10.1.t001","topic":1,"level":1,"vars":{"z":{"set":[1]}},"contexts":[{"f":"x^4","d":"\\frac{x^5}{5} + c","w1":"4x^3 + c","w2":"\\frac{x^4}{4} + c","w3":"x^5 + c"},{"f":"\\cos 2x","d":"\\frac{1}{2}\\sin 2x + c","w1":"2\\sin 2x + c","w2":"-\\frac{1}{2}\\sin 2x + c","w3":"\\sin 2x + c"},{"f":"e^{3x}","d":"\\frac{1}{3}e^{3x} + c","w1":"3e^{3x} + c","w2":"e^{3x} + c","w3":"\\frac{e^{3x + 1}}{3x + 1} + c"},{"f":"\\frac{1}{x}","d":"\\ln|x| + c","w1":"-\\frac{1}{x^2} + c","w2":"x + c","w3":"\\frac{x^0}{0} + c"},{"f":"\\sec^2 x","d":"\\tan x + c","w1":"\\sec x + c","w2":"2\\sec x + c","w3":"\\cot x + c"},{"f":"\\frac{1}{1 + x^2}","d":"\\tan^{-1} x + c","w1":"\\ln(1 + x^2) + c","w2":"\\sin^{-1} x + c","w3":"\\frac{1}{x + x^3/3} + c"},{"f":"\\frac{1}{\\sqrt{1 - x^2}}","d":"\\sin^{-1} x + c","w1":"\\cos^{-1} x + c","w2":"\\tan^{-1} x + c","w3":"\\sqrt{1 - x^2} + c"},{"f":"\\sin x","d":"-\\cos x + c","w1":"\\cos x + c","w2":"-\\sin x + c","w3":"\\sin^2 x/2 + c"}],"variants":[{"stems":["$\\int {f}\\, dx$ = কত?"],"answer_text":"${d}$","distractors":[{"text":"${w1}$","why":"অন্তরীকরণ করে মিলিয়ে দেখো।"},{"text":"${w2}$","why":"চিহ্ন ও সহগ দেখো।"},{"text":"${w3}$","why":"প্রমিত সূত্র মিলাও।"}],"solution":["প্রমিত সূত্র প্রয়োগ।","= ${d}$।"]}],"concept":["যোগজ = অন্তরজের বিপরীত প্রক্রিয়া; উত্তর অন্তরীকরণ করে যাচাই করা যায়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int \sec^2 x\, dx$ = কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\sec x + c$"},{"key":"b","text":"$2\\sec x + c$"},{"key":"c","text":"$\\cot x + c$"},{"key":"d","text":"$\\tan x + c$"}]$j$::jsonb, 'engine:HM1.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 1) and not exists (select 1 from questions x where x.body = $j$$\int \sec^2 x\, dx$ = কত?$j$ and x.source_note = 'engine:HM1.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$প্রমিত সূত্র প্রয়োগ।
= $\tan x + c$।

অন্যগুলো কেন নয়:
- **ক:** অন্তরীকরণ করে মিলিয়ে দেখো।
- **খ:** চিহ্ন ও সহগ দেখো।
- **গ:** প্রমিত সূত্র মিলাও।

> যোগজ = অন্তরজের বিপরীত প্রক্রিয়া; উত্তর অন্তরীকরণ করে যাচাই করা যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int \sin x\, dx$ = কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$-\\sin x + c$"},{"key":"b","text":"$\\cos x + c$"},{"key":"c","text":"$\\sin^2 x/2 + c$"},{"key":"d","text":"$-\\cos x + c$"}]$j$::jsonb, 'engine:HM1.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 1) and not exists (select 1 from questions x where x.body = $j$$\int \sin x\, dx$ = কত?$j$ and x.source_note = 'engine:HM1.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$প্রমিত সূত্র প্রয়োগ।
= $-\cos x + c$।

অন্যগুলো কেন নয়:
- **ক:** চিহ্ন ও সহগ দেখো।
- **খ:** অন্তরীকরণ করে মিলিয়ে দেখো।
- **গ:** প্রমিত সূত্র মিলাও।

> যোগজ = অন্তরজের বিপরীত প্রক্রিয়া; উত্তর অন্তরীকরণ করে যাচাই করা যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int \frac{1}{x}\, dx$ = কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$x + c$"},{"key":"b","text":"$\\ln|x| + c$"},{"key":"c","text":"$-\\frac{1}{x^2} + c$"},{"key":"d","text":"$\\frac{x^0}{0} + c$"}]$j$::jsonb, 'engine:HM1.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 1) and not exists (select 1 from questions x where x.body = $j$$\int \frac{1}{x}\, dx$ = কত?$j$ and x.source_note = 'engine:HM1.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$প্রমিত সূত্র প্রয়োগ।
= $\ln|x| + c$।

অন্যগুলো কেন নয়:
- **ক:** চিহ্ন ও সহগ দেখো।
- **গ:** অন্তরীকরণ করে মিলিয়ে দেখো।
- **ঘ:** প্রমিত সূত্র মিলাও।

> যোগজ = অন্তরজের বিপরীত প্রক্রিয়া; উত্তর অন্তরীকরণ করে যাচাই করা যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int e^{3x}\, dx$ = কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{1}{3}e^{3x} + c$"},{"key":"b","text":"$3e^{3x} + c$"},{"key":"c","text":"$e^{3x} + c$"},{"key":"d","text":"$\\frac{e^{3x + 1}}{3x + 1} + c$"}]$j$::jsonb, 'engine:HM1.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 1) and not exists (select 1 from questions x where x.body = $j$$\int e^{3x}\, dx$ = কত?$j$ and x.source_note = 'engine:HM1.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$প্রমিত সূত্র প্রয়োগ।
= $\frac{1}{3}e^{3x} + c$।

অন্যগুলো কেন নয়:
- **খ:** অন্তরীকরণ করে মিলিয়ে দেখো।
- **গ:** চিহ্ন ও সহগ দেখো।
- **ঘ:** প্রমিত সূত্র মিলাও।

> যোগজ = অন্তরজের বিপরীত প্রক্রিয়া; উত্তর অন্তরীকরণ করে যাচাই করা যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int \frac{1}{1 + x^2}\, dx$ = কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\ln(1 + x^2) + c$"},{"key":"b","text":"$\\frac{1}{x + x^3/3} + c$"},{"key":"c","text":"$\\tan^{-1} x + c$"},{"key":"d","text":"$\\sin^{-1} x + c$"}]$j$::jsonb, 'engine:HM1.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 1) and not exists (select 1 from questions x where x.body = $j$$\int \frac{1}{1 + x^2}\, dx$ = কত?$j$ and x.source_note = 'engine:HM1.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্রমিত সূত্র প্রয়োগ।
= $\tan^{-1} x + c$।

অন্যগুলো কেন নয়:
- **ক:** অন্তরীকরণ করে মিলিয়ে দেখো।
- **খ:** প্রমিত সূত্র মিলাও।
- **ঘ:** চিহ্ন ও সহগ দেখো।

> যোগজ = অন্তরজের বিপরীত প্রক্রিয়া; উত্তর অন্তরীকরণ করে যাচাই করা যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int \sec^2 x\, dx$ = কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\sec x + c$"},{"key":"b","text":"$\\tan x + c$"},{"key":"c","text":"$2\\sec x + c$"},{"key":"d","text":"$\\cot x + c$"}]$j$::jsonb, 'engine:HM1.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 1) and not exists (select 1 from questions x where x.body = $j$$\int \sec^2 x\, dx$ = কত?$j$ and x.source_note = 'engine:HM1.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$প্রমিত সূত্র প্রয়োগ।
= $\tan x + c$।

অন্যগুলো কেন নয়:
- **ক:** অন্তরীকরণ করে মিলিয়ে দেখো।
- **গ:** চিহ্ন ও সহগ দেখো।
- **ঘ:** প্রমিত সূত্র মিলাও।

> যোগজ = অন্তরজের বিপরীত প্রক্রিয়া; উত্তর অন্তরীকরণ করে যাচাই করা যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int \frac{1}{1 + x^2}\, dx$ = কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\sin^{-1} x + c$"},{"key":"b","text":"$\\frac{1}{x + x^3/3} + c$"},{"key":"c","text":"$\\ln(1 + x^2) + c$"},{"key":"d","text":"$\\tan^{-1} x + c$"}]$j$::jsonb, 'engine:HM1.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 1) and not exists (select 1 from questions x where x.body = $j$$\int \frac{1}{1 + x^2}\, dx$ = কত?$j$ and x.source_note = 'engine:HM1.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$প্রমিত সূত্র প্রয়োগ।
= $\tan^{-1} x + c$।

অন্যগুলো কেন নয়:
- **ক:** চিহ্ন ও সহগ দেখো।
- **খ:** প্রমিত সূত্র মিলাও।
- **গ:** অন্তরীকরণ করে মিলিয়ে দেখো।

> যোগজ = অন্তরজের বিপরীত প্রক্রিয়া; উত্তর অন্তরীকরণ করে যাচাই করা যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int \frac{1}{1 + x^2}\, dx$ = কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\sin^{-1} x + c$"},{"key":"b","text":"$\\tan^{-1} x + c$"},{"key":"c","text":"$\\ln(1 + x^2) + c$"},{"key":"d","text":"$\\frac{1}{x + x^3/3} + c$"}]$j$::jsonb, 'engine:HM1.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 1) and not exists (select 1 from questions x where x.body = $j$$\int \frac{1}{1 + x^2}\, dx$ = কত?$j$ and x.source_note = 'engine:HM1.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$প্রমিত সূত্র প্রয়োগ।
= $\tan^{-1} x + c$।

অন্যগুলো কেন নয়:
- **ক:** চিহ্ন ও সহগ দেখো।
- **গ:** অন্তরীকরণ করে মিলিয়ে দেখো।
- **ঘ:** প্রমিত সূত্র মিলাও।

> যোগজ = অন্তরজের বিপরীত প্রক্রিয়া; উত্তর অন্তরীকরণ করে যাচাই করা যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int \sec^2 x\, dx$ = কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$2\\sec x + c$"},{"key":"b","text":"$\\tan x + c$"},{"key":"c","text":"$\\cot x + c$"},{"key":"d","text":"$\\sec x + c$"}]$j$::jsonb, 'engine:HM1.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 1) and not exists (select 1 from questions x where x.body = $j$$\int \sec^2 x\, dx$ = কত?$j$ and x.source_note = 'engine:HM1.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$প্রমিত সূত্র প্রয়োগ।
= $\tan x + c$।

অন্যগুলো কেন নয়:
- **ক:** চিহ্ন ও সহগ দেখো।
- **গ:** প্রমিত সূত্র মিলাও।
- **ঘ:** অন্তরীকরণ করে মিলিয়ে দেখো।

> যোগজ = অন্তরজের বিপরীত প্রক্রিয়া; উত্তর অন্তরীকরণ করে যাচাই করা যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int \frac{1}{\sqrt{1 - x^2}}\, dx$ = কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\sqrt{1 - x^2} + c$"},{"key":"b","text":"$\\tan^{-1} x + c$"},{"key":"c","text":"$\\sin^{-1} x + c$"},{"key":"d","text":"$\\cos^{-1} x + c$"}]$j$::jsonb, 'engine:HM1.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 1) and not exists (select 1 from questions x where x.body = $j$$\int \frac{1}{\sqrt{1 - x^2}}\, dx$ = কত?$j$ and x.source_note = 'engine:HM1.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্রমিত সূত্র প্রয়োগ।
= $\sin^{-1} x + c$।

অন্যগুলো কেন নয়:
- **ক:** প্রমিত সূত্র মিলাও।
- **খ:** চিহ্ন ও সহগ দেখো।
- **ঘ:** অন্তরীকরণ করে মিলিয়ে দেখো।

> যোগজ = অন্তরজের বিপরীত প্রক্রিয়া; উত্তর অন্তরীকরণ করে যাচাই করা যায়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.10.5.t001', pg_temp.tid('hmath1', 10, 5), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.10.5.t001","topic":5,"level":2,"vars":{"a":{"set":[1,2,3]},"b":{"set":[2,3,4]}},"variants":[{"stems":["$\\int_{0}^{b} {a}x^2\\, dx$ এর মান কত? (b = {b})"],"answer":"a*b^3/3","format":"frac","positive":true,"distractors":[{"expr":"a*b^2/2","why":"x² এর যোগজ x³/3।"},{"expr":"2*a*b","why":"এটা অন্তরজ।"},{"expr":"a*b^3","why":"3 দিয়ে ভাগ।"}],"solution":["∫{a}x² dx = {a}x³/3।","0 থেকে {b}: {a} × {=b^3}/3 = {=a*b^3/3|frac}।"]}],"concept":["নির্দিষ্ট যোগজে c থাকে না।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_{0}^{b} 1x^2\, dx$ এর মান কত? (b = 4)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{64}{3}$"},{"key":"b","text":"$\\frac{128}{3}$"},{"key":"c","text":"64"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HM1.10.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$$\int_{0}^{b} 1x^2\, dx$ এর মান কত? (b = 4)$j$ and x.source_note = 'engine:HM1.10.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$∫1x² dx = 1x³/3।
0 থেকে 4: 1 × 64/3 = $\frac{64}{3}$।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** 3 দিয়ে ভাগ।
- **ঘ:** x² এর যোগজ x³/3।

> নির্দিষ্ট যোগজে c থাকে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_{0}^{b} 2x^2\, dx$ এর মান কত? (b = 3)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9"},{"key":"b","text":"18"},{"key":"c","text":"54"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:HM1.10.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$$\int_{0}^{b} 2x^2\, dx$ এর মান কত? (b = 3)$j$ and x.source_note = 'engine:HM1.10.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$∫2x² dx = 2x³/3।
0 থেকে 3: 2 × 27/3 = 18।

অন্যগুলো কেন নয়:
- **ক:** x² এর যোগজ x³/3।
- **গ:** 3 দিয়ে ভাগ।
- **ঘ:** এটা অন্তরজ।

> নির্দিষ্ট যোগজে c থাকে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_{0}^{b} 1x^2\, dx$ এর মান কত? (b = 3)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"27"},{"key":"b","text":"9"},{"key":"c","text":"$\\frac{9}{2}$"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM1.10.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$$\int_{0}^{b} 1x^2\, dx$ এর মান কত? (b = 3)$j$ and x.source_note = 'engine:HM1.10.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$∫1x² dx = 1x³/3।
0 থেকে 3: 1 × 27/3 = 9।

অন্যগুলো কেন নয়:
- **ক:** 3 দিয়ে ভাগ।
- **গ:** x² এর যোগজ x³/3।
- **ঘ:** এটা অন্তরজ।

> নির্দিষ্ট যোগজে c থাকে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_{0}^{b} 3x^2\, dx$ এর মান কত? (b = 4)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"64"},{"key":"b","text":"192"},{"key":"c","text":"128"},{"key":"d","text":"24"}]$j$::jsonb, 'engine:HM1.10.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$$\int_{0}^{b} 3x^2\, dx$ এর মান কত? (b = 4)$j$ and x.source_note = 'engine:HM1.10.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$∫3x² dx = 3x³/3।
0 থেকে 4: 3 × 64/3 = 64।

অন্যগুলো কেন নয়:
- **খ:** 3 দিয়ে ভাগ।
- **গ:** A common slip value — recheck each step.
- **ঘ:** x² এর যোগজ x³/3।

> নির্দিষ্ট যোগজে c থাকে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_{0}^{b} 2x^2\, dx$ এর মান কত? (b = 3)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12"},{"key":"b","text":"54"},{"key":"c","text":"9"},{"key":"d","text":"18"}]$j$::jsonb, 'engine:HM1.10.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$$\int_{0}^{b} 2x^2\, dx$ এর মান কত? (b = 3)$j$ and x.source_note = 'engine:HM1.10.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$∫2x² dx = 2x³/3।
0 থেকে 3: 2 × 27/3 = 18।

অন্যগুলো কেন নয়:
- **ক:** এটা অন্তরজ।
- **খ:** 3 দিয়ে ভাগ।
- **গ:** x² এর যোগজ x³/3।

> নির্দিষ্ট যোগজে c থাকে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_{0}^{b} 3x^2\, dx$ এর মান কত? (b = 3)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"27"},{"key":"b","text":"81"},{"key":"c","text":"18"},{"key":"d","text":"$\\frac{27}{2}$"}]$j$::jsonb, 'engine:HM1.10.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$$\int_{0}^{b} 3x^2\, dx$ এর মান কত? (b = 3)$j$ and x.source_note = 'engine:HM1.10.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$∫3x² dx = 3x³/3।
0 থেকে 3: 3 × 27/3 = 27।

অন্যগুলো কেন নয়:
- **খ:** 3 দিয়ে ভাগ।
- **গ:** এটা অন্তরজ।
- **ঘ:** x² এর যোগজ x³/3।

> নির্দিষ্ট যোগজে c থাকে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_{0}^{b} 2x^2\, dx$ এর মান কত? (b = 2)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{16}{3}$"},{"key":"b","text":"4"},{"key":"c","text":"16"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HM1.10.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$$\int_{0}^{b} 2x^2\, dx$ এর মান কত? (b = 2)$j$ and x.source_note = 'engine:HM1.10.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$∫2x² dx = 2x³/3।
0 থেকে 2: 2 × 8/3 = $\frac{16}{3}$।

অন্যগুলো কেন নয়:
- **খ:** x² এর যোগজ x³/3।
- **গ:** 3 দিয়ে ভাগ।
- **ঘ:** এটা অন্তরজ।

> নির্দিষ্ট যোগজে c থাকে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_{0}^{b} 2x^2\, dx$ এর মান কত? (b = 3)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9"},{"key":"b","text":"54"},{"key":"c","text":"12"},{"key":"d","text":"18"}]$j$::jsonb, 'engine:HM1.10.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$$\int_{0}^{b} 2x^2\, dx$ এর মান কত? (b = 3)$j$ and x.source_note = 'engine:HM1.10.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$∫2x² dx = 2x³/3।
0 থেকে 3: 2 × 27/3 = 18।

অন্যগুলো কেন নয়:
- **ক:** x² এর যোগজ x³/3।
- **খ:** 3 দিয়ে ভাগ।
- **গ:** এটা অন্তরজ।

> নির্দিষ্ট যোগজে c থাকে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_{0}^{b} 3x^2\, dx$ এর মান কত? (b = 2)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12"},{"key":"b","text":"8"},{"key":"c","text":"24"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM1.10.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$$\int_{0}^{b} 3x^2\, dx$ এর মান কত? (b = 2)$j$ and x.source_note = 'engine:HM1.10.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$∫3x² dx = 3x³/3।
0 থেকে 2: 3 × 8/3 = 8।

অন্যগুলো কেন নয়:
- **ক:** এটা অন্তরজ।
- **গ:** 3 দিয়ে ভাগ।
- **ঘ:** x² এর যোগজ x³/3।

> নির্দিষ্ট যোগজে c থাকে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_{0}^{b} 3x^2\, dx$ এর মান কত? (b = 3)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{27}{2}$"},{"key":"b","text":"18"},{"key":"c","text":"81"},{"key":"d","text":"27"}]$j$::jsonb, 'engine:HM1.10.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$$\int_{0}^{b} 3x^2\, dx$ এর মান কত? (b = 3)$j$ and x.source_note = 'engine:HM1.10.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$∫3x² dx = 3x³/3।
0 থেকে 3: 3 × 27/3 = 27।

অন্যগুলো কেন নয়:
- **ক:** x² এর যোগজ x³/3।
- **খ:** এটা অন্তরজ।
- **গ:** 3 দিয়ে ভাগ।

> নির্দিষ্ট যোগজে c থাকে না।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.10.5.t002', pg_temp.tid('hmath1', 10, 5), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.10.5.t002","topic":5,"level":2,"vars":{"k":{"set":[1,2,3]}},"variants":[{"stems":["$\\int_{0}^{\\pi/2} {k}\\sin x\\, dx$ এর মান কত?"],"answer":"k","format":"int","positive":true,"distractors":[{"expr":"0","why":"[−cos x] 0 থেকে π/2 = 1।"},{"expr":"-k","why":"চিহ্ন।"},{"expr":"2*k","why":"একবার।"}],"solution":["[−{k} cos x] = −{k}(0 − 1)।","= {k}।"]}],"concept":["∫₀^{π/2} sin x dx = ∫₀^{π/2} cos x dx = 1।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_{0}^{\pi/2} 1\sin x\, dx$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"2"},{"key":"c","text":"3"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:HM1.10.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$$\int_{0}^{\pi/2} 1\sin x\, dx$ এর মান কত?$j$ and x.source_note = 'engine:HM1.10.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$[−1 cos x] = −1(0 − 1)।
= 1।

অন্যগুলো কেন নয়:
- **খ:** একবার।
- **গ:** A common slip value — recheck each step.
- **ঘ:** [−cos x] 0 থেকে π/2 = 1।

> ∫₀^{π/2} sin x dx = ∫₀^{π/2} cos x dx = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_{0}^{\pi/2} 1\sin x\, dx$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"1"},{"key":"c","text":"0"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM1.10.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$$\int_{0}^{\pi/2} 1\sin x\, dx$ এর মান কত?$j$ and x.source_note = 'engine:HM1.10.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$[−1 cos x] = −1(0 − 1)।
= 1।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** [−cos x] 0 থেকে π/2 = 1।
- **ঘ:** একবার।

> ∫₀^{π/2} sin x dx = ∫₀^{π/2} cos x dx = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_{0}^{\pi/2} 2\sin x\, dx$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"0"},{"key":"c","text":"2"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM1.10.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$$\int_{0}^{\pi/2} 2\sin x\, dx$ এর মান কত?$j$ and x.source_note = 'engine:HM1.10.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$[−2 cos x] = −2(0 − 1)।
= 2।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** [−cos x] 0 থেকে π/2 = 1।
- **ঘ:** একবার।

> ∫₀^{π/2} sin x dx = ∫₀^{π/2} cos x dx = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_{0}^{\pi/2} 3\sin x\, dx$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"0"},{"key":"c","text":"6"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM1.10.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$$\int_{0}^{\pi/2} 3\sin x\, dx$ এর মান কত?$j$ and x.source_note = 'engine:HM1.10.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$[−3 cos x] = −3(0 − 1)।
= 3।

অন্যগুলো কেন নয়:
- **খ:** [−cos x] 0 থেকে π/2 = 1।
- **গ:** একবার।
- **ঘ:** A common slip value — recheck each step.

> ∫₀^{π/2} sin x dx = ∫₀^{π/2} cos x dx = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_{0}^{\pi/2} 3\sin x\, dx$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"6"},{"key":"c","text":"0"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM1.10.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$$\int_{0}^{\pi/2} 3\sin x\, dx$ এর মান কত?$j$ and x.source_note = 'engine:HM1.10.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$[−3 cos x] = −3(0 − 1)।
= 3।

অন্যগুলো কেন নয়:
- **খ:** একবার।
- **গ:** [−cos x] 0 থেকে π/2 = 1।
- **ঘ:** A common slip value — recheck each step.

> ∫₀^{π/2} sin x dx = ∫₀^{π/2} cos x dx = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_{0}^{\pi/2} 3\sin x\, dx$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"0"},{"key":"c","text":"3"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM1.10.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$$\int_{0}^{\pi/2} 3\sin x\, dx$ এর মান কত?$j$ and x.source_note = 'engine:HM1.10.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$[−3 cos x] = −3(0 − 1)।
= 3।

অন্যগুলো কেন নয়:
- **ক:** একবার।
- **খ:** [−cos x] 0 থেকে π/2 = 1।
- **ঘ:** A common slip value — recheck each step.

> ∫₀^{π/2} sin x dx = ∫₀^{π/2} cos x dx = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_{0}^{\pi/2} 1\sin x\, dx$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"2"},{"key":"c","text":"1"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:HM1.10.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$$\int_{0}^{\pi/2} 1\sin x\, dx$ এর মান কত?$j$ and x.source_note = 'engine:HM1.10.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$[−1 cos x] = −1(0 − 1)।
= 1।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** একবার।
- **ঘ:** [−cos x] 0 থেকে π/2 = 1।

> ∫₀^{π/2} sin x dx = ∫₀^{π/2} cos x dx = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_{0}^{\pi/2} 3\sin x\, dx$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0"},{"key":"b","text":"6"},{"key":"c","text":"4"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM1.10.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$$\int_{0}^{\pi/2} 3\sin x\, dx$ এর মান কত?$j$ and x.source_note = 'engine:HM1.10.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$[−3 cos x] = −3(0 − 1)।
= 3।

অন্যগুলো কেন নয়:
- **ক:** [−cos x] 0 থেকে π/2 = 1।
- **খ:** একবার।
- **গ:** A common slip value — recheck each step.

> ∫₀^{π/2} sin x dx = ∫₀^{π/2} cos x dx = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_{0}^{\pi/2} 3\sin x\, dx$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"3"},{"key":"c","text":"4"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:HM1.10.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$$\int_{0}^{\pi/2} 3\sin x\, dx$ এর মান কত?$j$ and x.source_note = 'engine:HM1.10.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$[−3 cos x] = −3(0 − 1)।
= 3।

অন্যগুলো কেন নয়:
- **ক:** একবার।
- **গ:** A common slip value — recheck each step.
- **ঘ:** [−cos x] 0 থেকে π/2 = 1।

> ∫₀^{π/2} sin x dx = ∫₀^{π/2} cos x dx = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_{0}^{\pi/2} 1\sin x\, dx$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"1"},{"key":"c","text":"2"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:HM1.10.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$$\int_{0}^{\pi/2} 1\sin x\, dx$ এর মান কত?$j$ and x.source_note = 'engine:HM1.10.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$[−1 cos x] = −1(0 − 1)।
= 1।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** একবার।
- **ঘ:** [−cos x] 0 থেকে π/2 = 1।

> ∫₀^{π/2} sin x dx = ∫₀^{π/2} cos x dx = 1।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.10.6.t001', pg_temp.tid('hmath1', 10, 6), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.10.6.t001","topic":6,"level":2,"vars":{"a":{"set":[2,3,4]}},"variants":[{"stems":["y = x² বক্ররেখা, x-অক্ষ এবং x = {a} রেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক? (x ≥ 0)"],"answer":"a^3/3","format":"frac","positive":true,"distractors":[{"expr":"a^2","why":"∫x² dx = x³/3।"},{"expr":"a^3","why":"3 দিয়ে ভাগ।"},{"expr":"a^2/2","why":"x³/3।"}],"solution":["A = ∫ x² dx (0 থেকে {a}) = [x³/3]।","= {=a^3}/3 = {=a^3/3|frac}।"]}],"concept":["ক্ষেত্রফল = ∫|y| dx।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = x² বক্ররেখা, x-অক্ষ এবং x = 2 রেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক? (x ≥ 0)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{8}{3}$"},{"key":"b","text":"2"},{"key":"c","text":"4"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HM1.10.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 6) and not exists (select 1 from questions x where x.body = $j$y = x² বক্ররেখা, x-অক্ষ এবং x = 2 রেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক? (x ≥ 0)$j$ and x.source_note = 'engine:HM1.10.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$A = ∫ x² dx (0 থেকে 2) = [x³/3]।
= 8/3 = $\frac{8}{3}$।

অন্যগুলো কেন নয়:
- **খ:** x³/3।
- **গ:** ∫x² dx = x³/3।
- **ঘ:** 3 দিয়ে ভাগ।

> ক্ষেত্রফল = ∫|y| dx।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = x² বক্ররেখা, x-অক্ষ এবং x = 3 রেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক? (x ≥ 0)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"18"},{"key":"b","text":"9"},{"key":"c","text":"$\\frac{9}{2}$"},{"key":"d","text":"27"}]$j$::jsonb, 'engine:HM1.10.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 6) and not exists (select 1 from questions x where x.body = $j$y = x² বক্ররেখা, x-অক্ষ এবং x = 3 রেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক? (x ≥ 0)$j$ and x.source_note = 'engine:HM1.10.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$A = ∫ x² dx (0 থেকে 3) = [x³/3]।
= 27/3 = 9।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** x³/3।
- **ঘ:** 3 দিয়ে ভাগ।

> ক্ষেত্রফল = ∫|y| dx।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = x² বক্ররেখা, x-অক্ষ এবং x = 2 রেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক? (x ≥ 0)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"4"},{"key":"c","text":"8"},{"key":"d","text":"$\\frac{8}{3}$"}]$j$::jsonb, 'engine:HM1.10.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 6) and not exists (select 1 from questions x where x.body = $j$y = x² বক্ররেখা, x-অক্ষ এবং x = 2 রেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক? (x ≥ 0)$j$ and x.source_note = 'engine:HM1.10.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$A = ∫ x² dx (0 থেকে 2) = [x³/3]।
= 8/3 = $\frac{8}{3}$।

অন্যগুলো কেন নয়:
- **ক:** x³/3।
- **খ:** ∫x² dx = x³/3।
- **গ:** 3 দিয়ে ভাগ।

> ক্ষেত্রফল = ∫|y| dx।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = x² বক্ররেখা, x-অক্ষ এবং x = 4 রেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক? (x ≥ 0)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"64"},{"key":"b","text":"8"},{"key":"c","text":"16"},{"key":"d","text":"$\\frac{64}{3}$"}]$j$::jsonb, 'engine:HM1.10.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 6) and not exists (select 1 from questions x where x.body = $j$y = x² বক্ররেখা, x-অক্ষ এবং x = 4 রেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক? (x ≥ 0)$j$ and x.source_note = 'engine:HM1.10.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$A = ∫ x² dx (0 থেকে 4) = [x³/3]।
= 64/3 = $\frac{64}{3}$।

অন্যগুলো কেন নয়:
- **ক:** 3 দিয়ে ভাগ।
- **খ:** x³/3।
- **গ:** ∫x² dx = x³/3।

> ক্ষেত্রফল = ∫|y| dx।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = x² বক্ররেখা, x-অক্ষ এবং x = 4 রেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক? (x ≥ 0)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"$\\frac{64}{3}$"},{"key":"c","text":"64"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HM1.10.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 6) and not exists (select 1 from questions x where x.body = $j$y = x² বক্ররেখা, x-অক্ষ এবং x = 4 রেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক? (x ≥ 0)$j$ and x.source_note = 'engine:HM1.10.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$A = ∫ x² dx (0 থেকে 4) = [x³/3]।
= 64/3 = $\frac{64}{3}$।

অন্যগুলো কেন নয়:
- **ক:** ∫x² dx = x³/3।
- **গ:** 3 দিয়ে ভাগ।
- **ঘ:** x³/3।

> ক্ষেত্রফল = ∫|y| dx।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = x² বক্ররেখা, x-অক্ষ এবং x = 4 রেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক? (x ≥ 0)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"16"},{"key":"c","text":"64"},{"key":"d","text":"$\\frac{64}{3}$"}]$j$::jsonb, 'engine:HM1.10.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 6) and not exists (select 1 from questions x where x.body = $j$y = x² বক্ররেখা, x-অক্ষ এবং x = 4 রেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক? (x ≥ 0)$j$ and x.source_note = 'engine:HM1.10.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$A = ∫ x² dx (0 থেকে 4) = [x³/3]।
= 64/3 = $\frac{64}{3}$।

অন্যগুলো কেন নয়:
- **ক:** x³/3।
- **খ:** ∫x² dx = x³/3।
- **গ:** 3 দিয়ে ভাগ।

> ক্ষেত্রফল = ∫|y| dx।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = x² বক্ররেখা, x-অক্ষ এবং x = 2 রেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক? (x ≥ 0)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{8}{3}$"},{"key":"b","text":"8"},{"key":"c","text":"2"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM1.10.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 6) and not exists (select 1 from questions x where x.body = $j$y = x² বক্ররেখা, x-অক্ষ এবং x = 2 রেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক? (x ≥ 0)$j$ and x.source_note = 'engine:HM1.10.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$A = ∫ x² dx (0 থেকে 2) = [x³/3]।
= 8/3 = $\frac{8}{3}$।

অন্যগুলো কেন নয়:
- **খ:** 3 দিয়ে ভাগ।
- **গ:** x³/3।
- **ঘ:** ∫x² dx = x³/3।

> ক্ষেত্রফল = ∫|y| dx।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = x² বক্ররেখা, x-অক্ষ এবং x = 3 রেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক? (x ≥ 0)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"27"},{"key":"b","text":"18"},{"key":"c","text":"9"},{"key":"d","text":"$\\frac{9}{2}$"}]$j$::jsonb, 'engine:HM1.10.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 6) and not exists (select 1 from questions x where x.body = $j$y = x² বক্ররেখা, x-অক্ষ এবং x = 3 রেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক? (x ≥ 0)$j$ and x.source_note = 'engine:HM1.10.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$A = ∫ x² dx (0 থেকে 3) = [x³/3]।
= 27/3 = 9।

অন্যগুলো কেন নয়:
- **ক:** 3 দিয়ে ভাগ।
- **খ:** A common slip value — recheck each step.
- **ঘ:** x³/3।

> ক্ষেত্রফল = ∫|y| dx।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = x² বক্ররেখা, x-অক্ষ এবং x = 2 রেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক? (x ≥ 0)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"8"},{"key":"c","text":"2"},{"key":"d","text":"$\\frac{8}{3}$"}]$j$::jsonb, 'engine:HM1.10.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 6) and not exists (select 1 from questions x where x.body = $j$y = x² বক্ররেখা, x-অক্ষ এবং x = 2 রেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক? (x ≥ 0)$j$ and x.source_note = 'engine:HM1.10.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$A = ∫ x² dx (0 থেকে 2) = [x³/3]।
= 8/3 = $\frac{8}{3}$।

অন্যগুলো কেন নয়:
- **ক:** ∫x² dx = x³/3।
- **খ:** 3 দিয়ে ভাগ।
- **গ:** x³/3।

> ক্ষেত্রফল = ∫|y| dx।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = x² বক্ররেখা, x-অক্ষ এবং x = 2 রেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক? (x ≥ 0)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"$\\frac{8}{3}$"},{"key":"c","text":"4"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HM1.10.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 6) and not exists (select 1 from questions x where x.body = $j$y = x² বক্ররেখা, x-অক্ষ এবং x = 2 রেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক? (x ≥ 0)$j$ and x.source_note = 'engine:HM1.10.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$A = ∫ x² dx (0 থেকে 2) = [x³/3]।
= 8/3 = $\frac{8}{3}$।

অন্যগুলো কেন নয়:
- **ক:** x³/3।
- **গ:** ∫x² dx = x³/3।
- **ঘ:** 3 দিয়ে ভাগ।

> ক্ষেত্রফল = ∫|y| dx।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.10.6.t002', pg_temp.tid('hmath1', 10, 6), 'template', 3, 'board', 'bn', $j${"kind":"template","id":"HM1.10.6.t002","topic":6,"level":3,"vars":{"a":{"set":[1,2,3,4]}},"variants":[{"stems":["y = x² ও y = {a}x দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক?"],"answer":"a^3/6","format":"frac","positive":true,"distractors":[{"expr":"a^3/3","why":"দুই ক্ষেত্রফলের পার্থক্য: a³/2 − a³/3।"},{"expr":"a^3/2","why":"পরাবৃত্তের নিচের অংশ বাদ দাও।"},{"expr":"a^2/6","why":"সীমা 0 থেকে a।"}],"solution":["ছেদবিন্দু x = 0, {a}।","A = ∫ ({a}x − x²) dx (0 থেকে {a}) = {=a^3}/2 − {=a^3}/3 = {=a^3/6|frac}।"]}],"concept":["দুই বক্ররেখার মধ্যবর্তী ক্ষেত্রফল = ∫(উপরেরটি − নিচেরটি) dx।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = x² ও y = 4x দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$\\frac{32}{3}$"},{"key":"b","text":"$\\frac{8}{3}$"},{"key":"c","text":"$\\frac{64}{3}$"},{"key":"d","text":"32"}]$j$::jsonb, 'engine:HM1.10.6.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 6) and not exists (select 1 from questions x where x.body = $j$y = x² ও y = 4x দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:HM1.10.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ছেদবিন্দু x = 0, 4।
A = ∫ (4x − x²) dx (0 থেকে 4) = 64/2 − 64/3 = $\frac{32}{3}$।

অন্যগুলো কেন নয়:
- **খ:** সীমা 0 থেকে a।
- **গ:** দুই ক্ষেত্রফলের পার্থক্য: a³/2 − a³/3।
- **ঘ:** পরাবৃত্তের নিচের অংশ বাদ দাও।

> দুই বক্ররেখার মধ্যবর্তী ক্ষেত্রফল = ∫(উপরেরটি − নিচেরটি) dx।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = x² ও y = 4x দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$\\frac{64}{3}$"},{"key":"b","text":"32"},{"key":"c","text":"$\\frac{8}{3}$"},{"key":"d","text":"$\\frac{32}{3}$"}]$j$::jsonb, 'engine:HM1.10.6.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 6) and not exists (select 1 from questions x where x.body = $j$y = x² ও y = 4x দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:HM1.10.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ছেদবিন্দু x = 0, 4।
A = ∫ (4x − x²) dx (0 থেকে 4) = 64/2 − 64/3 = $\frac{32}{3}$।

অন্যগুলো কেন নয়:
- **ক:** দুই ক্ষেত্রফলের পার্থক্য: a³/2 − a³/3।
- **খ:** পরাবৃত্তের নিচের অংশ বাদ দাও।
- **গ:** সীমা 0 থেকে a।

> দুই বক্ররেখার মধ্যবর্তী ক্ষেত্রফল = ∫(উপরেরটি − নিচেরটি) dx।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = x² ও y = 4x দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"32"},{"key":"b","text":"$\\frac{64}{3}$"},{"key":"c","text":"$\\frac{32}{3}$"},{"key":"d","text":"$\\frac{8}{3}$"}]$j$::jsonb, 'engine:HM1.10.6.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 6) and not exists (select 1 from questions x where x.body = $j$y = x² ও y = 4x দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:HM1.10.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ছেদবিন্দু x = 0, 4।
A = ∫ (4x − x²) dx (0 থেকে 4) = 64/2 − 64/3 = $\frac{32}{3}$।

অন্যগুলো কেন নয়:
- **ক:** পরাবৃত্তের নিচের অংশ বাদ দাও।
- **খ:** দুই ক্ষেত্রফলের পার্থক্য: a³/2 − a³/3।
- **ঘ:** সীমা 0 থেকে a।

> দুই বক্ররেখার মধ্যবর্তী ক্ষেত্রফল = ∫(উপরেরটি − নিচেরটি) dx।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = x² ও y = 4x দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$\\frac{32}{3}$"},{"key":"b","text":"$\\frac{64}{3}$"},{"key":"c","text":"$\\frac{8}{3}$"},{"key":"d","text":"32"}]$j$::jsonb, 'engine:HM1.10.6.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 6) and not exists (select 1 from questions x where x.body = $j$y = x² ও y = 4x দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:HM1.10.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ছেদবিন্দু x = 0, 4।
A = ∫ (4x − x²) dx (0 থেকে 4) = 64/2 − 64/3 = $\frac{32}{3}$।

অন্যগুলো কেন নয়:
- **খ:** দুই ক্ষেত্রফলের পার্থক্য: a³/2 − a³/3।
- **গ:** সীমা 0 থেকে a।
- **ঘ:** পরাবৃত্তের নিচের অংশ বাদ দাও।

> দুই বক্ররেখার মধ্যবর্তী ক্ষেত্রফল = ∫(উপরেরটি − নিচেরটি) dx।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = x² ও y = 1x দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$\\frac{1}{3}$"},{"key":"b","text":"$\\frac{1}{12}$"},{"key":"c","text":"$\\frac{1}{6}$"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb, 'engine:HM1.10.6.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 6) and not exists (select 1 from questions x where x.body = $j$y = x² ও y = 1x দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:HM1.10.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ছেদবিন্দু x = 0, 1।
A = ∫ (1x − x²) dx (0 থেকে 1) = 1/2 − 1/3 = $\frac{1}{6}$।

অন্যগুলো কেন নয়:
- **ক:** দুই ক্ষেত্রফলের পার্থক্য: a³/2 − a³/3।
- **খ:** A common slip value — recheck each step.
- **ঘ:** পরাবৃত্তের নিচের অংশ বাদ দাও।

> দুই বক্ররেখার মধ্যবর্তী ক্ষেত্রফল = ∫(উপরেরটি − নিচেরটি) dx।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = x² ও y = 3x দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$\\frac{9}{2}$"},{"key":"b","text":"$\\frac{27}{2}$"},{"key":"c","text":"9"},{"key":"d","text":"$\\frac{3}{2}$"}]$j$::jsonb, 'engine:HM1.10.6.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 6) and not exists (select 1 from questions x where x.body = $j$y = x² ও y = 3x দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:HM1.10.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ছেদবিন্দু x = 0, 3।
A = ∫ (3x − x²) dx (0 থেকে 3) = 27/2 − 27/3 = $\frac{9}{2}$।

অন্যগুলো কেন নয়:
- **খ:** পরাবৃত্তের নিচের অংশ বাদ দাও।
- **গ:** দুই ক্ষেত্রফলের পার্থক্য: a³/2 − a³/3।
- **ঘ:** সীমা 0 থেকে a।

> দুই বক্ররেখার মধ্যবর্তী ক্ষেত্রফল = ∫(উপরেরটি − নিচেরটি) dx।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = x² ও y = 3x দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$\\frac{3}{2}$"},{"key":"b","text":"$\\frac{9}{2}$"},{"key":"c","text":"9"},{"key":"d","text":"$\\frac{27}{2}$"}]$j$::jsonb, 'engine:HM1.10.6.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 6) and not exists (select 1 from questions x where x.body = $j$y = x² ও y = 3x দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:HM1.10.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ছেদবিন্দু x = 0, 3।
A = ∫ (3x − x²) dx (0 থেকে 3) = 27/2 − 27/3 = $\frac{9}{2}$।

অন্যগুলো কেন নয়:
- **ক:** সীমা 0 থেকে a।
- **গ:** দুই ক্ষেত্রফলের পার্থক্য: a³/2 − a³/3।
- **ঘ:** পরাবৃত্তের নিচের অংশ বাদ দাও।

> দুই বক্ররেখার মধ্যবর্তী ক্ষেত্রফল = ∫(উপরেরটি − নিচেরটি) dx।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = x² ও y = 4x দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$\\frac{8}{3}$"},{"key":"b","text":"$\\frac{64}{3}$"},{"key":"c","text":"32"},{"key":"d","text":"$\\frac{32}{3}$"}]$j$::jsonb, 'engine:HM1.10.6.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 6) and not exists (select 1 from questions x where x.body = $j$y = x² ও y = 4x দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:HM1.10.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ছেদবিন্দু x = 0, 4।
A = ∫ (4x − x²) dx (0 থেকে 4) = 64/2 − 64/3 = $\frac{32}{3}$।

অন্যগুলো কেন নয়:
- **ক:** সীমা 0 থেকে a।
- **খ:** দুই ক্ষেত্রফলের পার্থক্য: a³/2 − a³/3।
- **গ:** পরাবৃত্তের নিচের অংশ বাদ দাও।

> দুই বক্ররেখার মধ্যবর্তী ক্ষেত্রফল = ∫(উপরেরটি − নিচেরটি) dx।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = x² ও y = 4x দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"32"},{"key":"b","text":"$\\frac{32}{3}$"},{"key":"c","text":"$\\frac{64}{3}$"},{"key":"d","text":"$\\frac{8}{3}$"}]$j$::jsonb, 'engine:HM1.10.6.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 6) and not exists (select 1 from questions x where x.body = $j$y = x² ও y = 4x দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:HM1.10.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ছেদবিন্দু x = 0, 4।
A = ∫ (4x − x²) dx (0 থেকে 4) = 64/2 − 64/3 = $\frac{32}{3}$।

অন্যগুলো কেন নয়:
- **ক:** পরাবৃত্তের নিচের অংশ বাদ দাও।
- **গ:** দুই ক্ষেত্রফলের পার্থক্য: a³/2 − a³/3।
- **ঘ:** সীমা 0 থেকে a।

> দুই বক্ররেখার মধ্যবর্তী ক্ষেত্রফল = ∫(উপরেরটি − নিচেরটি) dx।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$y = x² ও y = 2x দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"4"},{"key":"b","text":"$\\frac{4}{3}$"},{"key":"c","text":"$\\frac{2}{3}$"},{"key":"d","text":"$\\frac{8}{3}$"}]$j$::jsonb, 'engine:HM1.10.6.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 6) and not exists (select 1 from questions x where x.body = $j$y = x² ও y = 2x দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল কত বর্গ একক?$j$ and x.source_note = 'engine:HM1.10.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ছেদবিন্দু x = 0, 2।
A = ∫ (2x − x²) dx (0 থেকে 2) = 8/2 − 8/3 = $\frac{4}{3}$।

অন্যগুলো কেন নয়:
- **ক:** পরাবৃত্তের নিচের অংশ বাদ দাও।
- **গ:** সীমা 0 থেকে a।
- **ঘ:** দুই ক্ষেত্রফলের পার্থক্য: a³/2 − a³/3।

> দুই বক্ররেখার মধ্যবর্তী ক্ষেত্রফল = ∫(উপরেরটি − নিচেরটি) dx।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.10.2.t001', pg_temp.tid('hmath1', 10, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.10.2.t001","topic":2,"level":2,"vars":{"a":{"set":[2,3,4]},"n":{"set":[2,3,4]}},"variants":[{"stems":["$\\int_{0}^{1} {a}x(x^2 + 1)^{n}\\, dx$ এর মান কত? (n = {n})"],"answer":"a*(2^(n+1) - 1)/(2*(n+1))","format":"frac","positive":true,"distractors":[{"expr":"a*(2^(n+1))/(2*(n+1))","why":"নিম্নসীমায় 1 এর ঘাত বাদ দাও।"},{"expr":"a*(2^n - 1)/n","why":"u = x² + 1, du = 2x dx।"},{"expr":"a*(2^(n+1) - 1)/(n+1)","why":"½ গুণ বাকি।"}],"solution":["u = x² + 1 ধরে: (a/2)∫₁² uⁿ du = (a/2)[uⁿ⁺¹/(n + 1)]।","= {a}(2 এর ঘাত {=n+1} − 1)/(2 × {=n+1}) = {=a*(2^(n+1)-1)/(2*(n+1))|frac}।"]}],"concept":["প্রতিস্থাপনে সীমাও বদলাতে হয়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_{0}^{1} 3x(x^2 + 1)^{n}\, dx$ এর মান কত? (n = 2)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"$\\frac{7}{2}$"},{"key":"c","text":"7"},{"key":"d","text":"$\\frac{9}{2}$"}]$j$::jsonb, 'engine:HM1.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 2) and not exists (select 1 from questions x where x.body = $j$$\int_{0}^{1} 3x(x^2 + 1)^{n}\, dx$ এর মান কত? (n = 2)$j$ and x.source_note = 'engine:HM1.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$u = x² + 1 ধরে: (a/2)∫₁² uⁿ du = (a/2)[uⁿ⁺¹/(n + 1)]।
= 3(2 এর ঘাত 3 − 1)/(2 × 3) = $\frac{7}{2}$।

অন্যগুলো কেন নয়:
- **ক:** নিম্নসীমায় 1 এর ঘাত বাদ দাও।
- **গ:** ½ গুণ বাকি।
- **ঘ:** u = x² + 1, du = 2x dx।

> প্রতিস্থাপনে সীমাও বদলাতে হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_{0}^{1} 4x(x^2 + 1)^{n}\, dx$ এর মান কত? (n = 2)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{14}{3}$"},{"key":"b","text":"$\\frac{16}{3}$"},{"key":"c","text":"$\\frac{28}{3}$"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM1.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 2) and not exists (select 1 from questions x where x.body = $j$$\int_{0}^{1} 4x(x^2 + 1)^{n}\, dx$ এর মান কত? (n = 2)$j$ and x.source_note = 'engine:HM1.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$u = x² + 1 ধরে: (a/2)∫₁² uⁿ du = (a/2)[uⁿ⁺¹/(n + 1)]।
= 4(2 এর ঘাত 3 − 1)/(2 × 3) = $\frac{14}{3}$।

অন্যগুলো কেন নয়:
- **খ:** নিম্নসীমায় 1 এর ঘাত বাদ দাও।
- **গ:** ½ গুণ বাকি।
- **ঘ:** u = x² + 1, du = 2x dx।

> প্রতিস্থাপনে সীমাও বদলাতে হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_{0}^{1} 3x(x^2 + 1)^{n}\, dx$ এর মান কত? (n = 4)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{48}{5}$"},{"key":"b","text":"$\\frac{93}{5}$"},{"key":"c","text":"$\\frac{45}{4}$"},{"key":"d","text":"$\\frac{93}{10}$"}]$j$::jsonb, 'engine:HM1.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 2) and not exists (select 1 from questions x where x.body = $j$$\int_{0}^{1} 3x(x^2 + 1)^{n}\, dx$ এর মান কত? (n = 4)$j$ and x.source_note = 'engine:HM1.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$u = x² + 1 ধরে: (a/2)∫₁² uⁿ du = (a/2)[uⁿ⁺¹/(n + 1)]।
= 3(2 এর ঘাত 5 − 1)/(2 × 5) = $\frac{93}{10}$।

অন্যগুলো কেন নয়:
- **ক:** নিম্নসীমায় 1 এর ঘাত বাদ দাও।
- **খ:** ½ গুণ বাকি।
- **গ:** u = x² + 1, du = 2x dx।

> প্রতিস্থাপনে সীমাও বদলাতে হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_{0}^{1} 4x(x^2 + 1)^{n}\, dx$ এর মান কত? (n = 3)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{15}{2}$"},{"key":"b","text":"8"},{"key":"c","text":"$\\frac{28}{3}$"},{"key":"d","text":"15"}]$j$::jsonb, 'engine:HM1.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 2) and not exists (select 1 from questions x where x.body = $j$$\int_{0}^{1} 4x(x^2 + 1)^{n}\, dx$ এর মান কত? (n = 3)$j$ and x.source_note = 'engine:HM1.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$u = x² + 1 ধরে: (a/2)∫₁² uⁿ du = (a/2)[uⁿ⁺¹/(n + 1)]।
= 4(2 এর ঘাত 4 − 1)/(2 × 4) = $\frac{15}{2}$।

অন্যগুলো কেন নয়:
- **খ:** নিম্নসীমায় 1 এর ঘাত বাদ দাও।
- **গ:** u = x² + 1, du = 2x dx।
- **ঘ:** ½ গুণ বাকি।

> প্রতিস্থাপনে সীমাও বদলাতে হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_{0}^{1} 3x(x^2 + 1)^{n}\, dx$ এর মান কত? (n = 3)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{45}{4}$"},{"key":"b","text":"7"},{"key":"c","text":"6"},{"key":"d","text":"$\\frac{45}{8}$"}]$j$::jsonb, 'engine:HM1.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 2) and not exists (select 1 from questions x where x.body = $j$$\int_{0}^{1} 3x(x^2 + 1)^{n}\, dx$ এর মান কত? (n = 3)$j$ and x.source_note = 'engine:HM1.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$u = x² + 1 ধরে: (a/2)∫₁² uⁿ du = (a/2)[uⁿ⁺¹/(n + 1)]।
= 3(2 এর ঘাত 4 − 1)/(2 × 4) = $\frac{45}{8}$।

অন্যগুলো কেন নয়:
- **ক:** ½ গুণ বাকি।
- **খ:** u = x² + 1, du = 2x dx।
- **গ:** নিম্নসীমায় 1 এর ঘাত বাদ দাও।

> প্রতিস্থাপনে সীমাও বদলাতে হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_{0}^{1} 2x(x^2 + 1)^{n}\, dx$ এর মান কত? (n = 2)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{8}{3}$"},{"key":"b","text":"$\\frac{7}{3}$"},{"key":"c","text":"$\\frac{14}{3}$"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM1.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 2) and not exists (select 1 from questions x where x.body = $j$$\int_{0}^{1} 2x(x^2 + 1)^{n}\, dx$ এর মান কত? (n = 2)$j$ and x.source_note = 'engine:HM1.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$u = x² + 1 ধরে: (a/2)∫₁² uⁿ du = (a/2)[uⁿ⁺¹/(n + 1)]।
= 2(2 এর ঘাত 3 − 1)/(2 × 3) = $\frac{7}{3}$।

অন্যগুলো কেন নয়:
- **ক:** নিম্নসীমায় 1 এর ঘাত বাদ দাও।
- **গ:** ½ গুণ বাকি।
- **ঘ:** u = x² + 1, du = 2x dx।

> প্রতিস্থাপনে সীমাও বদলাতে হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_{0}^{1} 4x(x^2 + 1)^{n}\, dx$ এর মান কত? (n = 4)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{64}{5}$"},{"key":"b","text":"15"},{"key":"c","text":"$\\frac{124}{5}$"},{"key":"d","text":"$\\frac{62}{5}$"}]$j$::jsonb, 'engine:HM1.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 2) and not exists (select 1 from questions x where x.body = $j$$\int_{0}^{1} 4x(x^2 + 1)^{n}\, dx$ এর মান কত? (n = 4)$j$ and x.source_note = 'engine:HM1.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$u = x² + 1 ধরে: (a/2)∫₁² uⁿ du = (a/2)[uⁿ⁺¹/(n + 1)]।
= 4(2 এর ঘাত 5 − 1)/(2 × 5) = $\frac{62}{5}$।

অন্যগুলো কেন নয়:
- **ক:** নিম্নসীমায় 1 এর ঘাত বাদ দাও।
- **খ:** u = x² + 1, du = 2x dx।
- **গ:** ½ গুণ বাকি।

> প্রতিস্থাপনে সীমাও বদলাতে হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_{0}^{1} 3x(x^2 + 1)^{n}\, dx$ এর মান কত? (n = 4)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{93}{10}$"},{"key":"b","text":"$\\frac{48}{5}$"},{"key":"c","text":"$\\frac{45}{4}$"},{"key":"d","text":"$\\frac{93}{5}$"}]$j$::jsonb, 'engine:HM1.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 2) and not exists (select 1 from questions x where x.body = $j$$\int_{0}^{1} 3x(x^2 + 1)^{n}\, dx$ এর মান কত? (n = 4)$j$ and x.source_note = 'engine:HM1.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$u = x² + 1 ধরে: (a/2)∫₁² uⁿ du = (a/2)[uⁿ⁺¹/(n + 1)]।
= 3(2 এর ঘাত 5 − 1)/(2 × 5) = $\frac{93}{10}$।

অন্যগুলো কেন নয়:
- **খ:** নিম্নসীমায় 1 এর ঘাত বাদ দাও।
- **গ:** u = x² + 1, du = 2x dx।
- **ঘ:** ½ গুণ বাকি।

> প্রতিস্থাপনে সীমাও বদলাতে হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_{0}^{1} 3x(x^2 + 1)^{n}\, dx$ এর মান কত? (n = 3)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"$\\frac{45}{8}$"},{"key":"c","text":"7"},{"key":"d","text":"$\\frac{45}{4}$"}]$j$::jsonb, 'engine:HM1.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 2) and not exists (select 1 from questions x where x.body = $j$$\int_{0}^{1} 3x(x^2 + 1)^{n}\, dx$ এর মান কত? (n = 3)$j$ and x.source_note = 'engine:HM1.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$u = x² + 1 ধরে: (a/2)∫₁² uⁿ du = (a/2)[uⁿ⁺¹/(n + 1)]।
= 3(2 এর ঘাত 4 − 1)/(2 × 4) = $\frac{45}{8}$।

অন্যগুলো কেন নয়:
- **ক:** নিম্নসীমায় 1 এর ঘাত বাদ দাও।
- **গ:** u = x² + 1, du = 2x dx।
- **ঘ:** ½ গুণ বাকি।

> প্রতিস্থাপনে সীমাও বদলাতে হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\int_{0}^{1} 2x(x^2 + 1)^{n}\, dx$ এর মান কত? (n = 3)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"$\\frac{15}{2}$"},{"key":"c","text":"$\\frac{15}{4}$"},{"key":"d","text":"$\\frac{14}{3}$"}]$j$::jsonb, 'engine:HM1.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 2) and not exists (select 1 from questions x where x.body = $j$$\int_{0}^{1} 2x(x^2 + 1)^{n}\, dx$ এর মান কত? (n = 3)$j$ and x.source_note = 'engine:HM1.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$u = x² + 1 ধরে: (a/2)∫₁² uⁿ du = (a/2)[uⁿ⁺¹/(n + 1)]।
= 2(2 এর ঘাত 4 − 1)/(2 × 4) = $\frac{15}{4}$।

অন্যগুলো কেন নয়:
- **ক:** নিম্নসীমায় 1 এর ঘাত বাদ দাও।
- **খ:** ½ গুণ বাকি।
- **ঘ:** u = x² + 1, du = 2x dx।

> প্রতিস্থাপনে সীমাও বদলাতে হয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.10.5.p001', pg_temp.tid('hmath1', 10, 5), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HM1.10.5.p001","topic":5,"level":2,"stems":{"pick_true":["নির্দিষ্ট যোগজ সম্পর্কে কোনটি সঠিক?"],"pick_false":["নির্দিষ্ট যোগজ সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"$\\int_a^b f(x)dx = -\\int_b^a f(x)dx$","why":"সীমা উল্টালে চিহ্ন বদলায়।"},{"text":"$\\int_{-a}^{a} f(x)dx = 0$ যদি f বিজোড় ফাংশন হয়।","why":"প্রতিসাম্য।"},{"text":"$\\int_a^a f(x)dx = 0$","why":"সীমা সমান।"},{"text":"$\\int_0^a f(x)dx = \\int_0^a f(a - x)dx$","why":"ধর্ম।"}],"false":[{"text":"$\\int_{-a}^{a} f(x)dx = 0$ যদি f জোড় ফাংশন হয়।","why":"জোড়ে 2∫₀ᵃ।"},{"text":"নির্দিষ্ট যোগজে যোগজীকরণ ধ্রুবক c থাকে।","why":"থাকে না।"},{"text":"$\\int_a^b f(x)dx = \\int_b^a f(x)dx$","why":"চিহ্ন বদলায়।"},{"text":"ক্ষেত্রফল সর্বদা ঋণাত্মক হতে পারে।","why":"ক্ষেত্রফল অঋণাত্মক।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নির্দিষ্ট যোগজ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\int_{-a}^{a} f(x)dx = 0$ যদি f জোড় ফাংশন হয়।"},{"key":"b","text":"$\\int_a^b f(x)dx = \\int_b^a f(x)dx$"},{"key":"c","text":"$\\int_0^a f(x)dx = \\int_0^a f(a - x)dx$"},{"key":"d","text":"নির্দিষ্ট যোগজে যোগজীকরণ ধ্রুবক c থাকে।"}]$j$::jsonb, 'engine:HM1.10.5.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$নির্দিষ্ট যোগজ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.10.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: ধর্ম।

অন্যগুলো কেন নয়:
- **ক:** False: জোড়ে 2∫₀ᵃ।
- **খ:** False: চিহ্ন বদলায়।
- **ঘ:** False: থাকে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নির্দিষ্ট যোগজ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\int_a^b f(x)dx = \\int_b^a f(x)dx$"},{"key":"b","text":"$\\int_{-a}^{a} f(x)dx = 0$ যদি f জোড় ফাংশন হয়।"},{"key":"c","text":"ক্ষেত্রফল সর্বদা ঋণাত্মক হতে পারে।"},{"key":"d","text":"$\\int_a^b f(x)dx = -\\int_b^a f(x)dx$"}]$j$::jsonb, 'engine:HM1.10.5.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$নির্দিষ্ট যোগজ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.10.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: সীমা উল্টালে চিহ্ন বদলায়।

অন্যগুলো কেন নয়:
- **ক:** False: চিহ্ন বদলায়।
- **খ:** False: জোড়ে 2∫₀ᵃ।
- **গ:** False: ক্ষেত্রফল অঋণাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নির্দিষ্ট যোগজ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\int_{-a}^{a} f(x)dx = 0$ যদি f জোড় ফাংশন হয়।"},{"key":"b","text":"ক্ষেত্রফল সর্বদা ঋণাত্মক হতে পারে।"},{"key":"c","text":"$\\int_a^a f(x)dx = 0$"},{"key":"d","text":"নির্দিষ্ট যোগজে যোগজীকরণ ধ্রুবক c থাকে।"}]$j$::jsonb, 'engine:HM1.10.5.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$নির্দিষ্ট যোগজ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.10.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: সীমা সমান।

অন্যগুলো কেন নয়:
- **ক:** False: জোড়ে 2∫₀ᵃ।
- **খ:** False: ক্ষেত্রফল অঋণাত্মক।
- **ঘ:** False: থাকে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নির্দিষ্ট যোগজ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\int_{-a}^{a} f(x)dx = 0$ যদি f বিজোড় ফাংশন হয়।"},{"key":"b","text":"ক্ষেত্রফল সর্বদা ঋণাত্মক হতে পারে।"},{"key":"c","text":"$\\int_0^a f(x)dx = \\int_0^a f(a - x)dx$"},{"key":"d","text":"$\\int_a^b f(x)dx = -\\int_b^a f(x)dx$"}]$j$::jsonb, 'engine:HM1.10.5.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$নির্দিষ্ট যোগজ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.10.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: ক্ষেত্রফল অঋণাত্মক।

অন্যগুলো কেন নয়:
- **ক:** True: প্রতিসাম্য।
- **গ:** True: ধর্ম।
- **ঘ:** True: সীমা উল্টালে চিহ্ন বদলায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নির্দিষ্ট যোগজ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"নির্দিষ্ট যোগজে যোগজীকরণ ধ্রুবক c থাকে।"},{"key":"b","text":"ক্ষেত্রফল সর্বদা ঋণাত্মক হতে পারে।"},{"key":"c","text":"$\\int_a^b f(x)dx = \\int_b^a f(x)dx$"},{"key":"d","text":"$\\int_a^b f(x)dx = -\\int_b^a f(x)dx$"}]$j$::jsonb, 'engine:HM1.10.5.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$নির্দিষ্ট যোগজ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.10.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: সীমা উল্টালে চিহ্ন বদলায়।

অন্যগুলো কেন নয়:
- **ক:** False: থাকে না।
- **খ:** False: ক্ষেত্রফল অঋণাত্মক।
- **গ:** False: চিহ্ন বদলায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নির্দিষ্ট যোগজ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\int_0^a f(x)dx = \\int_0^a f(a - x)dx$"},{"key":"b","text":"নির্দিষ্ট যোগজে যোগজীকরণ ধ্রুবক c থাকে।"},{"key":"c","text":"$\\int_a^b f(x)dx = \\int_b^a f(x)dx$"},{"key":"d","text":"$\\int_{-a}^{a} f(x)dx = 0$ যদি f জোড় ফাংশন হয়।"}]$j$::jsonb, 'engine:HM1.10.5.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$নির্দিষ্ট যোগজ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.10.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: ধর্ম।

অন্যগুলো কেন নয়:
- **খ:** False: থাকে না।
- **গ:** False: চিহ্ন বদলায়।
- **ঘ:** False: জোড়ে 2∫₀ᵃ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নির্দিষ্ট যোগজ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\int_a^b f(x)dx = \\int_b^a f(x)dx$"},{"key":"b","text":"ক্ষেত্রফল সর্বদা ঋণাত্মক হতে পারে।"},{"key":"c","text":"$\\int_a^a f(x)dx = 0$"},{"key":"d","text":"নির্দিষ্ট যোগজে যোগজীকরণ ধ্রুবক c থাকে।"}]$j$::jsonb, 'engine:HM1.10.5.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$নির্দিষ্ট যোগজ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.10.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: সীমা সমান।

অন্যগুলো কেন নয়:
- **ক:** False: চিহ্ন বদলায়।
- **খ:** False: ক্ষেত্রফল অঋণাত্মক।
- **ঘ:** False: থাকে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নির্দিষ্ট যোগজ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\int_a^b f(x)dx = \\int_b^a f(x)dx$"},{"key":"b","text":"ক্ষেত্রফল সর্বদা ঋণাত্মক হতে পারে।"},{"key":"c","text":"$\\int_a^b f(x)dx = -\\int_b^a f(x)dx$"},{"key":"d","text":"$\\int_{-a}^{a} f(x)dx = 0$ যদি f জোড় ফাংশন হয়।"}]$j$::jsonb, 'engine:HM1.10.5.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$নির্দিষ্ট যোগজ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.10.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: সীমা উল্টালে চিহ্ন বদলায়।

অন্যগুলো কেন নয়:
- **ক:** False: চিহ্ন বদলায়।
- **খ:** False: ক্ষেত্রফল অঋণাত্মক।
- **ঘ:** False: জোড়ে 2∫₀ᵃ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নির্দিষ্ট যোগজ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\int_a^b f(x)dx = \\int_b^a f(x)dx$"},{"key":"b","text":"নির্দিষ্ট যোগজে যোগজীকরণ ধ্রুবক c থাকে।"},{"key":"c","text":"$\\int_{-a}^{a} f(x)dx = 0$ যদি f বিজোড় ফাংশন হয়।"},{"key":"d","text":"$\\int_{-a}^{a} f(x)dx = 0$ যদি f জোড় ফাংশন হয়।"}]$j$::jsonb, 'engine:HM1.10.5.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$নির্দিষ্ট যোগজ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.10.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: প্রতিসাম্য।

অন্যগুলো কেন নয়:
- **ক:** False: চিহ্ন বদলায়।
- **খ:** False: থাকে না।
- **ঘ:** False: জোড়ে 2∫₀ᵃ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নির্দিষ্ট যোগজ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ক্ষেত্রফল সর্বদা ঋণাত্মক হতে পারে।"},{"key":"b","text":"$\\int_0^a f(x)dx = \\int_0^a f(a - x)dx$"},{"key":"c","text":"$\\int_{-a}^{a} f(x)dx = 0$ যদি f বিজোড় ফাংশন হয়।"},{"key":"d","text":"$\\int_a^a f(x)dx = 0$"}]$j$::jsonb, 'engine:HM1.10.5.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$নির্দিষ্ট যোগজ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.10.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: ক্ষেত্রফল অঋণাত্মক।

অন্যগুলো কেন নয়:
- **খ:** True: ধর্ম।
- **গ:** True: প্রতিসাম্য।
- **ঘ:** True: সীমা সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নির্দিষ্ট যোগজ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\int_{-a}^{a} f(x)dx = 0$ যদি f বিজোড় ফাংশন হয়।"},{"key":"b","text":"$\\int_a^a f(x)dx = 0$"},{"key":"c","text":"$\\int_a^b f(x)dx = \\int_b^a f(x)dx$"},{"key":"d","text":"$\\int_a^b f(x)dx = -\\int_b^a f(x)dx$"}]$j$::jsonb, 'engine:HM1.10.5.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$নির্দিষ্ট যোগজ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.10.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: চিহ্ন বদলায়।

অন্যগুলো কেন নয়:
- **ক:** True: প্রতিসাম্য।
- **খ:** True: সীমা সমান।
- **ঘ:** True: সীমা উল্টালে চিহ্ন বদলায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নির্দিষ্ট যোগজ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\int_a^b f(x)dx = -\\int_b^a f(x)dx$"},{"key":"b","text":"$\\int_{-a}^{a} f(x)dx = 0$ যদি f বিজোড় ফাংশন হয়।"},{"key":"c","text":"ক্ষেত্রফল সর্বদা ঋণাত্মক হতে পারে।"},{"key":"d","text":"$\\int_0^a f(x)dx = \\int_0^a f(a - x)dx$"}]$j$::jsonb, 'engine:HM1.10.5.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$নির্দিষ্ট যোগজ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.10.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: ক্ষেত্রফল অঋণাত্মক।

অন্যগুলো কেন নয়:
- **ক:** True: সীমা উল্টালে চিহ্ন বদলায়।
- **খ:** True: প্রতিসাম্য।
- **ঘ:** True: ধর্ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নির্দিষ্ট যোগজ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\int_{-a}^{a} f(x)dx = 0$ যদি f জোড় ফাংশন হয়।"},{"key":"b","text":"$\\int_0^a f(x)dx = \\int_0^a f(a - x)dx$"},{"key":"c","text":"$\\int_a^b f(x)dx = \\int_b^a f(x)dx$"},{"key":"d","text":"ক্ষেত্রফল সর্বদা ঋণাত্মক হতে পারে।"}]$j$::jsonb, 'engine:HM1.10.5.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$নির্দিষ্ট যোগজ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.10.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: ধর্ম।

অন্যগুলো কেন নয়:
- **ক:** False: জোড়ে 2∫₀ᵃ।
- **গ:** False: চিহ্ন বদলায়।
- **ঘ:** False: ক্ষেত্রফল অঋণাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নির্দিষ্ট যোগজ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\int_0^a f(x)dx = \\int_0^a f(a - x)dx$"},{"key":"b","text":"$\\int_a^a f(x)dx = 0$"},{"key":"c","text":"$\\int_{-a}^{a} f(x)dx = 0$ যদি f বিজোড় ফাংশন হয়।"},{"key":"d","text":"$\\int_a^b f(x)dx = \\int_b^a f(x)dx$"}]$j$::jsonb, 'engine:HM1.10.5.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$নির্দিষ্ট যোগজ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.10.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: চিহ্ন বদলায়।

অন্যগুলো কেন নয়:
- **ক:** True: ধর্ম।
- **খ:** True: সীমা সমান।
- **গ:** True: প্রতিসাম্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নির্দিষ্ট যোগজ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\int_a^b f(x)dx = \\int_b^a f(x)dx$"},{"key":"b","text":"$\\int_{-a}^{a} f(x)dx = 0$ যদি f জোড় ফাংশন হয়।"},{"key":"c","text":"$\\int_a^b f(x)dx = -\\int_b^a f(x)dx$"},{"key":"d","text":"নির্দিষ্ট যোগজে যোগজীকরণ ধ্রুবক c থাকে।"}]$j$::jsonb, 'engine:HM1.10.5.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$নির্দিষ্ট যোগজ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.10.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: সীমা উল্টালে চিহ্ন বদলায়।

অন্যগুলো কেন নয়:
- **ক:** False: চিহ্ন বদলায়।
- **খ:** False: জোড়ে 2∫₀ᵃ।
- **ঘ:** False: থাকে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নির্দিষ্ট যোগজ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\int_{-a}^{a} f(x)dx = 0$ যদি f জোড় ফাংশন হয়।"},{"key":"b","text":"$\\int_a^a f(x)dx = 0$"},{"key":"c","text":"$\\int_0^a f(x)dx = \\int_0^a f(a - x)dx$"},{"key":"d","text":"$\\int_{-a}^{a} f(x)dx = 0$ যদি f বিজোড় ফাংশন হয়।"}]$j$::jsonb, 'engine:HM1.10.5.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$নির্দিষ্ট যোগজ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.10.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: জোড়ে 2∫₀ᵃ।

অন্যগুলো কেন নয়:
- **খ:** True: সীমা সমান।
- **গ:** True: ধর্ম।
- **ঘ:** True: প্রতিসাম্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নির্দিষ্ট যোগজ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\int_a^a f(x)dx = 0$"},{"key":"b","text":"$\\int_a^b f(x)dx = -\\int_b^a f(x)dx$"},{"key":"c","text":"$\\int_a^b f(x)dx = \\int_b^a f(x)dx$"},{"key":"d","text":"$\\int_0^a f(x)dx = \\int_0^a f(a - x)dx$"}]$j$::jsonb, 'engine:HM1.10.5.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$নির্দিষ্ট যোগজ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM1.10.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: চিহ্ন বদলায়।

অন্যগুলো কেন নয়:
- **ক:** True: সীমা সমান।
- **খ:** True: সীমা উল্টালে চিহ্ন বদলায়।
- **ঘ:** True: ধর্ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নির্দিষ্ট যোগজ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\int_{-a}^{a} f(x)dx = 0$ যদি f জোড় ফাংশন হয়।"},{"key":"b","text":"নির্দিষ্ট যোগজে যোগজীকরণ ধ্রুবক c থাকে।"},{"key":"c","text":"$\\int_{-a}^{a} f(x)dx = 0$ যদি f বিজোড় ফাংশন হয়।"},{"key":"d","text":"ক্ষেত্রফল সর্বদা ঋণাত্মক হতে পারে।"}]$j$::jsonb, 'engine:HM1.10.5.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$নির্দিষ্ট যোগজ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.10.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: প্রতিসাম্য।

অন্যগুলো কেন নয়:
- **ক:** False: জোড়ে 2∫₀ᵃ।
- **খ:** False: থাকে না।
- **ঘ:** False: ক্ষেত্রফল অঋণাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নির্দিষ্ট যোগজ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\int_a^b f(x)dx = \\int_b^a f(x)dx$"},{"key":"b","text":"ক্ষেত্রফল সর্বদা ঋণাত্মক হতে পারে।"},{"key":"c","text":"$\\int_{-a}^{a} f(x)dx = 0$ যদি f বিজোড় ফাংশন হয়।"},{"key":"d","text":"$\\int_{-a}^{a} f(x)dx = 0$ যদি f জোড় ফাংশন হয়।"}]$j$::jsonb, 'engine:HM1.10.5.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$নির্দিষ্ট যোগজ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.10.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: প্রতিসাম্য।

অন্যগুলো কেন নয়:
- **ক:** False: চিহ্ন বদলায়।
- **খ:** False: ক্ষেত্রফল অঋণাত্মক।
- **ঘ:** False: জোড়ে 2∫₀ᵃ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নির্দিষ্ট যোগজ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\int_{-a}^{a} f(x)dx = 0$ যদি f জোড় ফাংশন হয়।"},{"key":"b","text":"$\\int_{-a}^{a} f(x)dx = 0$ যদি f বিজোড় ফাংশন হয়।"},{"key":"c","text":"ক্ষেত্রফল সর্বদা ঋণাত্মক হতে পারে।"},{"key":"d","text":"$\\int_a^b f(x)dx = \\int_b^a f(x)dx$"}]$j$::jsonb, 'engine:HM1.10.5.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 10, 5) and not exists (select 1 from questions x where x.body = $j$নির্দিষ্ট যোগজ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM1.10.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: প্রতিসাম্য।

অন্যগুলো কেন নয়:
- **ক:** False: জোড়ে 2∫₀ᵃ।
- **গ:** False: ক্ষেত্রফল অঋণাত্মক।
- **ঘ:** False: চিহ্ন বদলায়।$j$ from q;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 10, 6); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$y = x² − 4x + 3 একটি পরাবৃত্ত এবং y = x − 1 একটি সরলরেখা।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$y = x² − 4x + 3 একটি পরাবৃত্ত এবং y = x − 1 একটি সরলরেখা।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 10, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$নির্দিষ্ট যোগজের জ্যামিতিক অর্থ কী?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$বক্ররেখা, x-অক্ষ ও দুটি কোটি রেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল (চিহ্নসহ)।$s$::text), null);
  tid := pg_temp.tid('hmath1', 10, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$পরাবৃত্তটি x-অক্ষকে কোথায় ছেদ করে?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$x² − 4x + 3 = 0 → x = 1, 3।$s$::text), null);
  tid := pg_temp.tid('hmath1', 10, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$পরাবৃত্ত ও x-অক্ষ দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$∫₁³ (x² − 4x + 3) dx = [x³/3 − 2x² + 3x]₁³ = 0 − 4/3 = −4/3; ক্ষেত্রফল = 4/3 বর্গ একক।$s$::text), null);
  tid := pg_temp.tid('hmath1', 10, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$পরাবৃত্ত ও সরলরেখা দ্বারা আবদ্ধ ক্ষেত্রের ক্ষেত্রফল নির্ণয় করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$x² − 4x + 3 = x − 1 → x² − 5x + 4 = 0 → x = 1, 4। ক্ষেত্রফল = ∫₁⁴ [(x − 1) − (x² − 4x + 3)] dx = ∫₁⁴ (−x² + 5x − 4) dx = [−x³/3 + 5x²/2 − 4x]₁⁴ = 8/3 − (−11/6) = 9/2 বর্গ একক।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 10, 3); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$I₁ = ∫ x eˣ dx এবং I₂ = ∫ x² ln x dx।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$I₁ = ∫ x eˣ dx এবং I₂ = ∫ x² ln x dx।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 10, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$অংশায়ন সূত্রটি লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$∫u v dx = u∫v dx − ∫(u′ ∫v dx) dx।$s$::text), null);
  tid := pg_temp.tid('hmath1', 10, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$I₁ নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$I₁ = x eˣ − ∫eˣ dx = eˣ(x − 1) + c।$s$::text), null);
  tid := pg_temp.tid('hmath1', 10, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$I₂ নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$u = ln x, v = x²: I₂ = (x³/3) ln x − ∫(1/x)(x³/3) dx = (x³/3) ln x − x³/9 + c।$s$::text), null);
  tid := pg_temp.tid('hmath1', 10, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$$\int_0^1 x e^x\, dx$ এর মান নির্ণয় করো এবং অন্তরীকরণ করে I₂ এর ফল যাচাই করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$[eˣ(x − 1)]₀¹ = 0 − (−1) = 1। d/dx[(x³/3)ln x − x³/9] = x² ln x + x²/3 − x²/3 = x² ln x ✓।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 10, 4); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$$\int \frac{1}{x^2 - 5x + 6}\, dx$ এবং $\int \frac{dx}{x^2 + 4}$ দুটি যোগজ।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$$\int \frac{1}{x^2 - 5x + 6}\, dx$ এবং $\int \frac{dx}{x^2 + 4}$ দুটি যোগজ।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 10, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$আংশিক ভগ্নাংশ কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$একটি প্রকৃত মূলদ ভগ্নাংশকে কয়েকটি সরলতর ভগ্নাংশের যোগফল হিসেবে প্রকাশ।$s$::text), null);
  tid := pg_temp.tid('hmath1', 10, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$$\frac{1}{x^2 - 5x + 6}$ কে আংশিক ভগ্নাংশে প্রকাশ করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$1/((x − 2)(x − 3)) = 1/(x − 3) − 1/(x − 2)।$s$::text), null);
  tid := pg_temp.tid('hmath1', 10, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$প্রথম যোগজটি নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ln|x − 3| − ln|x − 2| + c = ln|(x − 3)/(x − 2)| + c।$s$::text), null);
  tid := pg_temp.tid('hmath1', 10, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$দ্বিতীয় যোগজটি নির্ণয় করো এবং $\int_0^2 \frac{dx}{x^2 + 4}$ এর মান বের করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$∫dx/(x² + 2²) = (1/2)tan⁻¹(x/2) + c। 0 থেকে 2: (1/2)(π/4 − 0) = π/8।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 10, 2); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$$I = \int \frac{2x + 3}{x^2 + 3x + 5}\, dx$ এবং $J = \int \sin^3 x \cos x\, dx$।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$$I = \int \frac{2x + 3}{x^2 + 3x + 5}\, dx$ এবং $J = \int \sin^3 x \cos x\, dx$।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 10, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$প্রতিস্থাপন পদ্ধতির মূল ধারণা লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$নতুন চলক u = g(x) ধরে dx কে du তে রূপান্তর করে যোগজকে সরল প্রমিত আকারে আনা।$s$::text), null);
  tid := pg_temp.tid('hmath1', 10, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$I নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$u = x² + 3x + 5, du = (2x + 3) dx → I = ln|x² + 3x + 5| + c।$s$::text), null);
  tid := pg_temp.tid('hmath1', 10, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$J নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$u = sin x → J = ∫u³ du = sin⁴x/4 + c।$s$::text), null);
  tid := pg_temp.tid('hmath1', 10, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$$\int_0^{\pi/2} \sin^3 x \cos x\, dx$ এর মান নির্ণয় করো এবং প্রতিস্থাপনে সীমা বদলানোর প্রয়োজনীয়তা ব্যাখ্যা করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$[sin⁴x/4] 0 থেকে π/2 = 1/4। u = sin x এ সীমা 0 → 0, π/2 → 1; ∫₀¹ u³ du = 1/4 — একই ফল। সীমা না বদলালে আবার x এ ফিরতে হয়।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 10, 5); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$f(x) = x³ − 3x একটি বিজোড় ফাংশন এবং g(x) = x² একটি জোড় ফাংশন।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$f(x) = x³ − 3x একটি বিজোড় ফাংশন এবং g(x) = x² একটি জোড় ফাংশন।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath1', 10, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$জোড় ফাংশন কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$যে ফাংশনে f(−x) = f(x)।$s$::text), null);
  tid := pg_temp.tid('hmath1', 10, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$দেখাও যে f বিজোড় ফাংশন।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$f(−x) = −x³ + 3x = −(x³ − 3x) = −f(x)।$s$::text), null);
  tid := pg_temp.tid('hmath1', 10, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$$\int_{-2}^{2} f(x)\, dx$ এর মান নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$বিজোড় ফাংশনের প্রতিসম সীমায় যোগজ 0।$s$::text), null);
  tid := pg_temp.tid('hmath1', 10, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$$\int_{-2}^{2} g(x)\, dx$ নির্ণয় করো এবং f(x) ও x-অক্ষ দ্বারা 0 থেকে √3 পর্যন্ত আবদ্ধ ক্ষেত্রফল নির্ণয় করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$2∫₀² x² dx = 2 × 8/3 = 16/3। 0 থেকে √3 এ f ≤ 0: ক্ষেত্রফল = |[x⁴/4 − 3x²/2]₀^√3| = |9/4 − 9/2| = 9/4 বর্গ একক।$s$::text), null);
end $do$;
