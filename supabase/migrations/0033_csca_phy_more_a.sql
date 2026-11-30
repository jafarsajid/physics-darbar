-- CSCA Physics batch 2: engine items + bank snapshots (part A).
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.P2.1.t010', pg_temp.tid('csca_phy', 2, 1), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"PD.P2.1.t010","topic":"P2.1","level":2,"vars":{"F":{"set":[4,8,9,12,16,36]}},"variants":[{"stems":["Two identical small metal spheres carry charges +3q and −q, a distance r apart, and attract with force {F} N. They touch and are put back at distance r. What is the new force?"],"answer":"F/3","unit":"N","format":"auto","distractors":[{"expr":"F","why":"After touching each has (3q − q)/2 = q."},{"expr":"F*4/3","why":"Total charge 2q shared: q each, so F ∝ q·q."},{"expr":"F/9","why":"Before: 3q·q; after: q·q → F/3."}],"solution":["Before: F ∝ 3q × q = 3q².","After touching: each (3q − q)/2 = q → F ∝ q².","New force = {F}/3 = {=F/3} N (now repulsive)."]},{"stems":["Two identical small metal spheres carry +5q and +q, a distance r apart, with force {F} N. They touch and are put back. What is the new force?"],"answer":"F*9/5","unit":"N","format":"auto","distractors":[{"expr":"F","why":"Each now has 3q: 3q × 3q = 9q² vs 5q² before."},{"expr":"F*6/5","why":"Multiply the charges: 9q²/5q²."},{"expr":"F*5/9","why":"Upside down: the force grows."}],"solution":["Before: 5q × q = 5q².","After: each (5q + q)/2 = 3q → 9q².","F′ = {F} × 9/5 = {=F*9/5} N."]}],"concept":["Identical spheres share the total charge equally on contact."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two identical small metal spheres carry charges +3q and −q, a distance r apart, and attract with force 8 N. They touch and are put back at distance r. What is the new force?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\frac{32}{3}$ N"},{"key":"b","text":"$\\frac{8}{3}$ N"},{"key":"c","text":"8 N"},{"key":"d","text":"$\\frac{8}{9}$ N"}]$j$::jsonb, 'engine:PD.P2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Two identical small metal spheres carry charges +3q and −q, a distance r apart, and attract with force 8 N. They touch and are put back at distance r. What is the new force?$j$ and x.options = $j$[{"key":"a","text":"$\\frac{32}{3}$ N"},{"key":"b","text":"$\\frac{8}{3}$ N"},{"key":"c","text":"8 N"},{"key":"d","text":"$\\frac{8}{9}$ N"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Before: F ∝ 3q × q = 3q².
After touching: each (3q − q)/2 = q → F ∝ q².
New force = 8/3 = $\frac{8}{3}$ N (now repulsive).

Why not the others:
- **A:** Total charge 2q shared: q each, so F ∝ q·q.
- **C:** After touching each has (3q − q)/2 = q.
- **D:** Before: 3q·q; after: q·q → F/3.

> Identical spheres share the total charge equally on contact.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two identical small metal spheres carry charges +3q and −q, a distance r apart, and attract with force 16 N. They touch and are put back at distance r. What is the new force?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\frac{64}{3}$ N"},{"key":"b","text":"$\\frac{16}{3}$ N"},{"key":"c","text":"$\\frac{16}{9}$ N"},{"key":"d","text":"16 N"}]$j$::jsonb, 'engine:PD.P2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Two identical small metal spheres carry charges +3q and −q, a distance r apart, and attract with force 16 N. They touch and are put back at distance r. What is the new force?$j$ and x.options = $j$[{"key":"a","text":"$\\frac{64}{3}$ N"},{"key":"b","text":"$\\frac{16}{3}$ N"},{"key":"c","text":"$\\frac{16}{9}$ N"},{"key":"d","text":"16 N"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Before: F ∝ 3q × q = 3q².
After touching: each (3q − q)/2 = q → F ∝ q².
New force = 16/3 = $\frac{16}{3}$ N (now repulsive).

Why not the others:
- **A:** Total charge 2q shared: q each, so F ∝ q·q.
- **C:** Before: 3q·q; after: q·q → F/3.
- **D:** After touching each has (3q − q)/2 = q.

> Identical spheres share the total charge equally on contact.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two identical small metal spheres carry charges +3q and −q, a distance r apart, and attract with force 36 N. They touch and are put back at distance r. What is the new force?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"4 N"},{"key":"b","text":"48 N"},{"key":"c","text":"12 N"},{"key":"d","text":"36 N"}]$j$::jsonb, 'engine:PD.P2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Two identical small metal spheres carry charges +3q and −q, a distance r apart, and attract with force 36 N. They touch and are put back at distance r. What is the new force?$j$ and x.options = $j$[{"key":"a","text":"4 N"},{"key":"b","text":"48 N"},{"key":"c","text":"12 N"},{"key":"d","text":"36 N"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Before: F ∝ 3q × q = 3q².
After touching: each (3q − q)/2 = q → F ∝ q².
New force = 36/3 = 12 N (now repulsive).

Why not the others:
- **A:** Before: 3q·q; after: q·q → F/3.
- **B:** Total charge 2q shared: q each, so F ∝ q·q.
- **D:** After touching each has (3q − q)/2 = q.

> Identical spheres share the total charge equally on contact.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two identical small metal spheres carry +5q and +q, a distance r apart, with force 8 N. They touch and are put back. What is the new force?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"14.4 N"},{"key":"b","text":"8 N"},{"key":"c","text":"$\\frac{40}{9}$ N"},{"key":"d","text":"9.6 N"}]$j$::jsonb, 'engine:PD.P2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Two identical small metal spheres carry +5q and +q, a distance r apart, with force 8 N. They touch and are put back. What is the new force?$j$ and x.options = $j$[{"key":"a","text":"14.4 N"},{"key":"b","text":"8 N"},{"key":"c","text":"$\\frac{40}{9}$ N"},{"key":"d","text":"9.6 N"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Before: 5q × q = 5q².
After: each (5q + q)/2 = 3q → 9q².
F′ = 8 × 9/5 = 14.4 N.

Why not the others:
- **B:** Each now has 3q: 3q × 3q = 9q² vs 5q² before.
- **C:** Upside down: the force grows.
- **D:** Multiply the charges: 9q²/5q².

> Identical spheres share the total charge equally on contact.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two identical small metal spheres carry charges +3q and −q, a distance r apart, and attract with force 12 N. They touch and are put back at distance r. What is the new force?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"4 N"},{"key":"b","text":"12 N"},{"key":"c","text":"$\\frac{4}{3}$ N"},{"key":"d","text":"16 N"}]$j$::jsonb, 'engine:PD.P2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Two identical small metal spheres carry charges +3q and −q, a distance r apart, and attract with force 12 N. They touch and are put back at distance r. What is the new force?$j$ and x.options = $j$[{"key":"a","text":"4 N"},{"key":"b","text":"12 N"},{"key":"c","text":"$\\frac{4}{3}$ N"},{"key":"d","text":"16 N"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Before: F ∝ 3q × q = 3q².
After touching: each (3q − q)/2 = q → F ∝ q².
New force = 12/3 = 4 N (now repulsive).

Why not the others:
- **B:** After touching each has (3q − q)/2 = q.
- **C:** Before: 3q·q; after: q·q → F/3.
- **D:** Total charge 2q shared: q each, so F ∝ q·q.

> Identical spheres share the total charge equally on contact.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two identical small metal spheres carry +5q and +q, a distance r apart, with force 36 N. They touch and are put back. What is the new force?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"43.2 N"},{"key":"b","text":"64.8 N"},{"key":"c","text":"20 N"},{"key":"d","text":"36 N"}]$j$::jsonb, 'engine:PD.P2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Two identical small metal spheres carry +5q and +q, a distance r apart, with force 36 N. They touch and are put back. What is the new force?$j$ and x.options = $j$[{"key":"a","text":"43.2 N"},{"key":"b","text":"64.8 N"},{"key":"c","text":"20 N"},{"key":"d","text":"36 N"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Before: 5q × q = 5q².
After: each (5q + q)/2 = 3q → 9q².
F′ = 36 × 9/5 = 64.8 N.

Why not the others:
- **A:** Multiply the charges: 9q²/5q².
- **C:** Upside down: the force grows.
- **D:** Each now has 3q: 3q × 3q = 9q² vs 5q² before.

> Identical spheres share the total charge equally on contact.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two identical small metal spheres carry charges +3q and −q, a distance r apart, and attract with force 9 N. They touch and are put back at distance r. What is the new force?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"9 N"},{"key":"b","text":"1 N"},{"key":"c","text":"3 N"},{"key":"d","text":"12 N"}]$j$::jsonb, 'engine:PD.P2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Two identical small metal spheres carry charges +3q and −q, a distance r apart, and attract with force 9 N. They touch and are put back at distance r. What is the new force?$j$ and x.options = $j$[{"key":"a","text":"9 N"},{"key":"b","text":"1 N"},{"key":"c","text":"3 N"},{"key":"d","text":"12 N"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Before: F ∝ 3q × q = 3q².
After touching: each (3q − q)/2 = q → F ∝ q².
New force = 9/3 = 3 N (now repulsive).

Why not the others:
- **A:** After touching each has (3q − q)/2 = q.
- **B:** Before: 3q·q; after: q·q → F/3.
- **D:** Total charge 2q shared: q each, so F ∝ q·q.

> Identical spheres share the total charge equally on contact.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two identical small metal spheres carry +5q and +q, a distance r apart, with force 4 N. They touch and are put back. What is the new force?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\frac{20}{9}$ N"},{"key":"b","text":"4 N"},{"key":"c","text":"4.8 N"},{"key":"d","text":"7.2 N"}]$j$::jsonb, 'engine:PD.P2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Two identical small metal spheres carry +5q and +q, a distance r apart, with force 4 N. They touch and are put back. What is the new force?$j$ and x.options = $j$[{"key":"a","text":"$\\frac{20}{9}$ N"},{"key":"b","text":"4 N"},{"key":"c","text":"4.8 N"},{"key":"d","text":"7.2 N"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Before: 5q × q = 5q².
After: each (5q + q)/2 = 3q → 9q².
F′ = 4 × 9/5 = 7.2 N.

Why not the others:
- **A:** Upside down: the force grows.
- **B:** Each now has 3q: 3q × 3q = 9q² vs 5q² before.
- **C:** Multiply the charges: 9q²/5q².

> Identical spheres share the total charge equally on contact.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two identical small metal spheres carry +5q and +q, a distance r apart, with force 16 N. They touch and are put back. What is the new force?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\frac{80}{9}$ N"},{"key":"b","text":"28.8 N"},{"key":"c","text":"19.2 N"},{"key":"d","text":"16 N"}]$j$::jsonb, 'engine:PD.P2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Two identical small metal spheres carry +5q and +q, a distance r apart, with force 16 N. They touch and are put back. What is the new force?$j$ and x.options = $j$[{"key":"a","text":"$\\frac{80}{9}$ N"},{"key":"b","text":"28.8 N"},{"key":"c","text":"19.2 N"},{"key":"d","text":"16 N"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Before: 5q × q = 5q².
After: each (5q + q)/2 = 3q → 9q².
F′ = 16 × 9/5 = 28.8 N.

Why not the others:
- **A:** Upside down: the force grows.
- **C:** Multiply the charges: 9q²/5q².
- **D:** Each now has 3q: 3q × 3q = 9q² vs 5q² before.

> Identical spheres share the total charge equally on contact.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two identical small metal spheres carry +5q and +q, a distance r apart, with force 12 N. They touch and are put back. What is the new force?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"14.4 N"},{"key":"b","text":"21.6 N"},{"key":"c","text":"12 N"},{"key":"d","text":"$\\frac{20}{3}$ N"}]$j$::jsonb, 'engine:PD.P2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Two identical small metal spheres carry +5q and +q, a distance r apart, with force 12 N. They touch and are put back. What is the new force?$j$ and x.options = $j$[{"key":"a","text":"14.4 N"},{"key":"b","text":"21.6 N"},{"key":"c","text":"12 N"},{"key":"d","text":"$\\frac{20}{3}$ N"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Before: 5q × q = 5q².
After: each (5q + q)/2 = 3q → 9q².
F′ = 12 × 9/5 = 21.6 N.

Why not the others:
- **A:** Multiply the charges: 9q²/5q².
- **C:** Each now has 3q: 3q × 3q = 9q² vs 5q² before.
- **D:** Upside down: the force grows.

> Identical spheres share the total charge equally on contact.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two identical small metal spheres carry charges +3q and −q, a distance r apart, and attract with force 4 N. They touch and are put back at distance r. What is the new force?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"4 N"},{"key":"b","text":"$\\frac{4}{9}$ N"},{"key":"c","text":"$\\frac{16}{3}$ N"},{"key":"d","text":"$\\frac{4}{3}$ N"}]$j$::jsonb, 'engine:PD.P2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Two identical small metal spheres carry charges +3q and −q, a distance r apart, and attract with force 4 N. They touch and are put back at distance r. What is the new force?$j$ and x.options = $j$[{"key":"a","text":"4 N"},{"key":"b","text":"$\\frac{4}{9}$ N"},{"key":"c","text":"$\\frac{16}{3}$ N"},{"key":"d","text":"$\\frac{4}{3}$ N"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Before: F ∝ 3q × q = 3q².
After touching: each (3q − q)/2 = q → F ∝ q².
New force = 4/3 = $\frac{4}{3}$ N (now repulsive).

Why not the others:
- **A:** After touching each has (3q − q)/2 = q.
- **B:** Before: 3q·q; after: q·q → F/3.
- **C:** Total charge 2q shared: q each, so F ∝ q·q.

> Identical spheres share the total charge equally on contact.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two identical small metal spheres carry +5q and +q, a distance r apart, with force 9 N. They touch and are put back. What is the new force?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"10.8 N"},{"key":"b","text":"5 N"},{"key":"c","text":"9 N"},{"key":"d","text":"16.2 N"}]$j$::jsonb, 'engine:PD.P2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Two identical small metal spheres carry +5q and +q, a distance r apart, with force 9 N. They touch and are put back. What is the new force?$j$ and x.options = $j$[{"key":"a","text":"10.8 N"},{"key":"b","text":"5 N"},{"key":"c","text":"9 N"},{"key":"d","text":"16.2 N"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Before: 5q × q = 5q².
After: each (5q + q)/2 = 3q → 9q².
F′ = 9 × 9/5 = 16.2 N.

Why not the others:
- **A:** Multiply the charges: 9q²/5q².
- **B:** Upside down: the force grows.
- **C:** Each now has 3q: 3q × 3q = 9q² vs 5q² before.

> Identical spheres share the total charge equally on contact.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.P2.1.q010', pg_temp.tid('csca_phy', 2, 1), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"PD.P2.1.q010","topic":"P2.1","level":2,"stems":["A, B, C are three charged balls. A attracts B, and B repels C. If C is positive, A is:"],"options":["negative or uncharged","positive","certainly negative","certainly uncharged"],"answer":0,"why_wrong":{"1":"A attracts B (positive): A could be negative OR neutral (induction).","2":"A neutral object is also attracted.","3":"A negative one also attracts."},"explanation":["B repels C → B positive. A attracts B → A is negative, or neutral (induced attraction)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.P2.2.t010', pg_temp.tid('csca_phy', 2, 2), 'template', 1, 'csca', 'en', $j${"kind":"template","id":"PD.P2.2.t010","topic":"P2.2","level":1,"vars":{"E":{"set":[100,200,400,500,1000]},"q":{"set":[2,3,4,5]}},"variants":[{"stems":["A charge of {q}×10⁻⁶ C feels a force of {=E*q}×10⁻⁶ N in an electric field. What is the field strength?"],"answer":"E","unit":"N/C","format":"int","distractors":[{"expr":"E*q*q","why":"E = F/q: divide."},{"expr":"E/q","why":"The 10⁻⁶ factors cancel: E = {=E*q}/{q}."},{"expr":"E*q","why":"Divide by the charge."}],"solution":["E = F/q = {=E*q}×10⁻⁶ / {q}×10⁻⁶.","= {E} N/C."]},{"stems":["The field at a point is {E} N/C. The test charge there is doubled. What is the field now?"],"answer":"E","unit":"N/C","format":"int","distractors":[{"expr":"2*E","why":"E is set by the source charge, not the test charge (F doubles, E doesn't)."},{"expr":"E/2","why":"E = F/q: F and q both double."},{"expr":"4*E","why":"No change."}],"solution":["The force doubles, but E = F/q stays {E} N/C."]}],"concept":["E = F/q is a property of the field, independent of the test charge."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The field at a point is 500 N/C. The test charge there is doubled. What is the field now?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1000 N/C"},{"key":"b","text":"500 N/C"},{"key":"c","text":"250 N/C"},{"key":"d","text":"2000 N/C"}]$j$::jsonb, 'engine:PD.P2.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The field at a point is 500 N/C. The test charge there is doubled. What is the field now?$j$ and x.options = $j$[{"key":"a","text":"1000 N/C"},{"key":"b","text":"500 N/C"},{"key":"c","text":"250 N/C"},{"key":"d","text":"2000 N/C"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$The force doubles, but E = F/q stays 500 N/C.

Why not the others:
- **A:** E is set by the source charge, not the test charge (F doubles, E doesn't).
- **C:** E = F/q: F and q both double.
- **D:** No change.

> E = F/q is a property of the field, independent of the test charge.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charge of 3×10⁻⁶ C feels a force of 1200×10⁻⁶ N in an electric field. What is the field strength?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"400 N/C"},{"key":"b","text":"1200 N/C"},{"key":"c","text":"800 N/C"},{"key":"d","text":"3600 N/C"}]$j$::jsonb, 'engine:PD.P2.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charge of 3×10⁻⁶ C feels a force of 1200×10⁻⁶ N in an electric field. What is the field strength?$j$ and x.options = $j$[{"key":"a","text":"400 N/C"},{"key":"b","text":"1200 N/C"},{"key":"c","text":"800 N/C"},{"key":"d","text":"3600 N/C"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E = F/q = 1200×10⁻⁶ / 3×10⁻⁶.
= 400 N/C.

Why not the others:
- **B:** Divide by the charge.
- **C:** A common slip value — recheck each step.
- **D:** E = F/q: divide.

> E = F/q is a property of the field, independent of the test charge.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charge of 4×10⁻⁶ C feels a force of 4000×10⁻⁶ N in an electric field. What is the field strength?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"4000 N/C"},{"key":"b","text":"1000 N/C"},{"key":"c","text":"250 N/C"},{"key":"d","text":"2000 N/C"}]$j$::jsonb, 'engine:PD.P2.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charge of 4×10⁻⁶ C feels a force of 4000×10⁻⁶ N in an electric field. What is the field strength?$j$ and x.options = $j$[{"key":"a","text":"4000 N/C"},{"key":"b","text":"1000 N/C"},{"key":"c","text":"250 N/C"},{"key":"d","text":"2000 N/C"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E = F/q = 4000×10⁻⁶ / 4×10⁻⁶.
= 1000 N/C.

Why not the others:
- **A:** Divide by the charge.
- **C:** The 10⁻⁶ factors cancel: E = 4000/4.
- **D:** A common slip value — recheck each step.

> E = F/q is a property of the field, independent of the test charge.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charge of 4×10⁻⁶ C feels a force of 1600×10⁻⁶ N in an electric field. What is the field strength?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"6400 N/C"},{"key":"b","text":"100 N/C"},{"key":"c","text":"400 N/C"},{"key":"d","text":"1600 N/C"}]$j$::jsonb, 'engine:PD.P2.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charge of 4×10⁻⁶ C feels a force of 1600×10⁻⁶ N in an electric field. What is the field strength?$j$ and x.options = $j$[{"key":"a","text":"6400 N/C"},{"key":"b","text":"100 N/C"},{"key":"c","text":"400 N/C"},{"key":"d","text":"1600 N/C"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E = F/q = 1600×10⁻⁶ / 4×10⁻⁶.
= 400 N/C.

Why not the others:
- **A:** E = F/q: divide.
- **B:** The 10⁻⁶ factors cancel: E = 1600/4.
- **D:** Divide by the charge.

> E = F/q is a property of the field, independent of the test charge.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charge of 5×10⁻⁶ C feels a force of 500×10⁻⁶ N in an electric field. What is the field strength?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"100 N/C"},{"key":"b","text":"20 N/C"},{"key":"c","text":"2500 N/C"},{"key":"d","text":"500 N/C"}]$j$::jsonb, 'engine:PD.P2.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charge of 5×10⁻⁶ C feels a force of 500×10⁻⁶ N in an electric field. What is the field strength?$j$ and x.options = $j$[{"key":"a","text":"100 N/C"},{"key":"b","text":"20 N/C"},{"key":"c","text":"2500 N/C"},{"key":"d","text":"500 N/C"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E = F/q = 500×10⁻⁶ / 5×10⁻⁶.
= 100 N/C.

Why not the others:
- **B:** The 10⁻⁶ factors cancel: E = 500/5.
- **C:** E = F/q: divide.
- **D:** Divide by the charge.

> E = F/q is a property of the field, independent of the test charge.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The field at a point is 1000 N/C. The test charge there is doubled. What is the field now?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"500 N/C"},{"key":"b","text":"2000 N/C"},{"key":"c","text":"1000 N/C"},{"key":"d","text":"4000 N/C"}]$j$::jsonb, 'engine:PD.P2.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The field at a point is 1000 N/C. The test charge there is doubled. What is the field now?$j$ and x.options = $j$[{"key":"a","text":"500 N/C"},{"key":"b","text":"2000 N/C"},{"key":"c","text":"1000 N/C"},{"key":"d","text":"4000 N/C"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$The force doubles, but E = F/q stays 1000 N/C.

Why not the others:
- **A:** E = F/q: F and q both double.
- **B:** E is set by the source charge, not the test charge (F doubles, E doesn't).
- **D:** No change.

> E = F/q is a property of the field, independent of the test charge.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charge of 5×10⁻⁶ C feels a force of 1000×10⁻⁶ N in an electric field. What is the field strength?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"40 N/C"},{"key":"b","text":"200 N/C"},{"key":"c","text":"1000 N/C"},{"key":"d","text":"5000 N/C"}]$j$::jsonb, 'engine:PD.P2.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charge of 5×10⁻⁶ C feels a force of 1000×10⁻⁶ N in an electric field. What is the field strength?$j$ and x.options = $j$[{"key":"a","text":"40 N/C"},{"key":"b","text":"200 N/C"},{"key":"c","text":"1000 N/C"},{"key":"d","text":"5000 N/C"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E = F/q = 1000×10⁻⁶ / 5×10⁻⁶.
= 200 N/C.

Why not the others:
- **A:** The 10⁻⁶ factors cancel: E = 1000/5.
- **C:** Divide by the charge.
- **D:** E = F/q: divide.

> E = F/q is a property of the field, independent of the test charge.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The field at a point is 200 N/C. The test charge there is doubled. What is the field now?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"200 N/C"},{"key":"b","text":"800 N/C"},{"key":"c","text":"100 N/C"},{"key":"d","text":"400 N/C"}]$j$::jsonb, 'engine:PD.P2.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The field at a point is 200 N/C. The test charge there is doubled. What is the field now?$j$ and x.options = $j$[{"key":"a","text":"200 N/C"},{"key":"b","text":"800 N/C"},{"key":"c","text":"100 N/C"},{"key":"d","text":"400 N/C"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$The force doubles, but E = F/q stays 200 N/C.

Why not the others:
- **B:** No change.
- **C:** E = F/q: F and q both double.
- **D:** E is set by the source charge, not the test charge (F doubles, E doesn't).

> E = F/q is a property of the field, independent of the test charge.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charge of 2×10⁻⁶ C feels a force of 2000×10⁻⁶ N in an electric field. What is the field strength?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"4000 N/C"},{"key":"b","text":"1000 N/C"},{"key":"c","text":"500 N/C"},{"key":"d","text":"2000 N/C"}]$j$::jsonb, 'engine:PD.P2.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charge of 2×10⁻⁶ C feels a force of 2000×10⁻⁶ N in an electric field. What is the field strength?$j$ and x.options = $j$[{"key":"a","text":"4000 N/C"},{"key":"b","text":"1000 N/C"},{"key":"c","text":"500 N/C"},{"key":"d","text":"2000 N/C"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E = F/q = 2000×10⁻⁶ / 2×10⁻⁶.
= 1000 N/C.

Why not the others:
- **A:** E = F/q: divide.
- **C:** The 10⁻⁶ factors cancel: E = 2000/2.
- **D:** Divide by the charge.

> E = F/q is a property of the field, independent of the test charge.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charge of 3×10⁻⁶ C feels a force of 3000×10⁻⁶ N in an electric field. What is the field strength?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2000 N/C"},{"key":"b","text":"1000 N/C"},{"key":"c","text":"9000 N/C"},{"key":"d","text":"3000 N/C"}]$j$::jsonb, 'engine:PD.P2.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charge of 3×10⁻⁶ C feels a force of 3000×10⁻⁶ N in an electric field. What is the field strength?$j$ and x.options = $j$[{"key":"a","text":"2000 N/C"},{"key":"b","text":"1000 N/C"},{"key":"c","text":"9000 N/C"},{"key":"d","text":"3000 N/C"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E = F/q = 3000×10⁻⁶ / 3×10⁻⁶.
= 1000 N/C.

Why not the others:
- **A:** A common slip value — recheck each step.
- **C:** E = F/q: divide.
- **D:** Divide by the charge.

> E = F/q is a property of the field, independent of the test charge.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charge of 2×10⁻⁶ C feels a force of 400×10⁻⁶ N in an electric field. What is the field strength?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"200 N/C"},{"key":"b","text":"100 N/C"},{"key":"c","text":"800 N/C"},{"key":"d","text":"400 N/C"}]$j$::jsonb, 'engine:PD.P2.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charge of 2×10⁻⁶ C feels a force of 400×10⁻⁶ N in an electric field. What is the field strength?$j$ and x.options = $j$[{"key":"a","text":"200 N/C"},{"key":"b","text":"100 N/C"},{"key":"c","text":"800 N/C"},{"key":"d","text":"400 N/C"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E = F/q = 400×10⁻⁶ / 2×10⁻⁶.
= 200 N/C.

Why not the others:
- **B:** The 10⁻⁶ factors cancel: E = 400/2.
- **C:** E = F/q: divide.
- **D:** Divide by the charge.

> E = F/q is a property of the field, independent of the test charge.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charge of 4×10⁻⁶ C feels a force of 2000×10⁻⁶ N in an electric field. What is the field strength?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"8000 N/C"},{"key":"b","text":"2000 N/C"},{"key":"c","text":"125 N/C"},{"key":"d","text":"500 N/C"}]$j$::jsonb, 'engine:PD.P2.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charge of 4×10⁻⁶ C feels a force of 2000×10⁻⁶ N in an electric field. What is the field strength?$j$ and x.options = $j$[{"key":"a","text":"8000 N/C"},{"key":"b","text":"2000 N/C"},{"key":"c","text":"125 N/C"},{"key":"d","text":"500 N/C"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E = F/q = 2000×10⁻⁶ / 4×10⁻⁶.
= 500 N/C.

Why not the others:
- **A:** E = F/q: divide.
- **B:** Divide by the charge.
- **C:** The 10⁻⁶ factors cancel: E = 2000/4.

> E = F/q is a property of the field, independent of the test charge.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The field at a point is 100 N/C. The test charge there is doubled. What is the field now?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"50 N/C"},{"key":"b","text":"200 N/C"},{"key":"c","text":"100 N/C"},{"key":"d","text":"400 N/C"}]$j$::jsonb, 'engine:PD.P2.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The field at a point is 100 N/C. The test charge there is doubled. What is the field now?$j$ and x.options = $j$[{"key":"a","text":"50 N/C"},{"key":"b","text":"200 N/C"},{"key":"c","text":"100 N/C"},{"key":"d","text":"400 N/C"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$The force doubles, but E = F/q stays 100 N/C.

Why not the others:
- **A:** E = F/q: F and q both double.
- **B:** E is set by the source charge, not the test charge (F doubles, E doesn't).
- **D:** No change.

> E = F/q is a property of the field, independent of the test charge.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charge of 2×10⁻⁶ C feels a force of 200×10⁻⁶ N in an electric field. What is the field strength?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"100 N/C"},{"key":"b","text":"200 N/C"},{"key":"c","text":"400 N/C"},{"key":"d","text":"50 N/C"}]$j$::jsonb, 'engine:PD.P2.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charge of 2×10⁻⁶ C feels a force of 200×10⁻⁶ N in an electric field. What is the field strength?$j$ and x.options = $j$[{"key":"a","text":"100 N/C"},{"key":"b","text":"200 N/C"},{"key":"c","text":"400 N/C"},{"key":"d","text":"50 N/C"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E = F/q = 200×10⁻⁶ / 2×10⁻⁶.
= 100 N/C.

Why not the others:
- **B:** Divide by the charge.
- **C:** E = F/q: divide.
- **D:** The 10⁻⁶ factors cancel: E = 200/2.

> E = F/q is a property of the field, independent of the test charge.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charge of 2×10⁻⁶ C feels a force of 800×10⁻⁶ N in an electric field. What is the field strength?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"800 N/C"},{"key":"b","text":"1600 N/C"},{"key":"c","text":"400 N/C"},{"key":"d","text":"200 N/C"}]$j$::jsonb, 'engine:PD.P2.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charge of 2×10⁻⁶ C feels a force of 800×10⁻⁶ N in an electric field. What is the field strength?$j$ and x.options = $j$[{"key":"a","text":"800 N/C"},{"key":"b","text":"1600 N/C"},{"key":"c","text":"400 N/C"},{"key":"d","text":"200 N/C"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E = F/q = 800×10⁻⁶ / 2×10⁻⁶.
= 400 N/C.

Why not the others:
- **A:** Divide by the charge.
- **B:** E = F/q: divide.
- **D:** The 10⁻⁶ factors cancel: E = 800/2.

> E = F/q is a property of the field, independent of the test charge.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charge of 5×10⁻⁶ C feels a force of 5000×10⁻⁶ N in an electric field. What is the field strength?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"5000 N/C"},{"key":"b","text":"200 N/C"},{"key":"c","text":"1000 N/C"},{"key":"d","text":"2000 N/C"}]$j$::jsonb, 'engine:PD.P2.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charge of 5×10⁻⁶ C feels a force of 5000×10⁻⁶ N in an electric field. What is the field strength?$j$ and x.options = $j$[{"key":"a","text":"5000 N/C"},{"key":"b","text":"200 N/C"},{"key":"c","text":"1000 N/C"},{"key":"d","text":"2000 N/C"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E = F/q = 5000×10⁻⁶ / 5×10⁻⁶.
= 1000 N/C.

Why not the others:
- **A:** Divide by the charge.
- **B:** The 10⁻⁶ factors cancel: E = 5000/5.
- **D:** A common slip value — recheck each step.

> E = F/q is a property of the field, independent of the test charge.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charge of 5×10⁻⁶ C feels a force of 2500×10⁻⁶ N in an electric field. What is the field strength?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"100 N/C"},{"key":"b","text":"1000 N/C"},{"key":"c","text":"500 N/C"},{"key":"d","text":"2500 N/C"}]$j$::jsonb, 'engine:PD.P2.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charge of 5×10⁻⁶ C feels a force of 2500×10⁻⁶ N in an electric field. What is the field strength?$j$ and x.options = $j$[{"key":"a","text":"100 N/C"},{"key":"b","text":"1000 N/C"},{"key":"c","text":"500 N/C"},{"key":"d","text":"2500 N/C"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E = F/q = 2500×10⁻⁶ / 5×10⁻⁶.
= 500 N/C.

Why not the others:
- **A:** The 10⁻⁶ factors cancel: E = 2500/5.
- **B:** A common slip value — recheck each step.
- **D:** Divide by the charge.

> E = F/q is a property of the field, independent of the test charge.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charge of 5×10⁻⁶ C feels a force of 2000×10⁻⁶ N in an electric field. What is the field strength?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"10000 N/C"},{"key":"b","text":"400 N/C"},{"key":"c","text":"2000 N/C"},{"key":"d","text":"80 N/C"}]$j$::jsonb, 'engine:PD.P2.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charge of 5×10⁻⁶ C feels a force of 2000×10⁻⁶ N in an electric field. What is the field strength?$j$ and x.options = $j$[{"key":"a","text":"10000 N/C"},{"key":"b","text":"400 N/C"},{"key":"c","text":"2000 N/C"},{"key":"d","text":"80 N/C"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E = F/q = 2000×10⁻⁶ / 5×10⁻⁶.
= 400 N/C.

Why not the others:
- **A:** E = F/q: divide.
- **C:** Divide by the charge.
- **D:** The 10⁻⁶ factors cancel: E = 2000/5.

> E = F/q is a property of the field, independent of the test charge.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charge of 3×10⁻⁶ C feels a force of 1500×10⁻⁶ N in an electric field. What is the field strength?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1000 N/C"},{"key":"b","text":"1500 N/C"},{"key":"c","text":"500 N/C"},{"key":"d","text":"4500 N/C"}]$j$::jsonb, 'engine:PD.P2.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charge of 3×10⁻⁶ C feels a force of 1500×10⁻⁶ N in an electric field. What is the field strength?$j$ and x.options = $j$[{"key":"a","text":"1000 N/C"},{"key":"b","text":"1500 N/C"},{"key":"c","text":"500 N/C"},{"key":"d","text":"4500 N/C"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E = F/q = 1500×10⁻⁶ / 3×10⁻⁶.
= 500 N/C.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** Divide by the charge.
- **D:** E = F/q: divide.

> E = F/q is a property of the field, independent of the test charge.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charge of 2×10⁻⁶ C feels a force of 1000×10⁻⁶ N in an electric field. What is the field strength?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1000 N/C"},{"key":"b","text":"500 N/C"},{"key":"c","text":"2000 N/C"},{"key":"d","text":"250 N/C"}]$j$::jsonb, 'engine:PD.P2.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charge of 2×10⁻⁶ C feels a force of 1000×10⁻⁶ N in an electric field. What is the field strength?$j$ and x.options = $j$[{"key":"a","text":"1000 N/C"},{"key":"b","text":"500 N/C"},{"key":"c","text":"2000 N/C"},{"key":"d","text":"250 N/C"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E = F/q = 1000×10⁻⁶ / 2×10⁻⁶.
= 500 N/C.

Why not the others:
- **A:** Divide by the charge.
- **C:** E = F/q: divide.
- **D:** The 10⁻⁶ factors cancel: E = 1000/2.

> E = F/q is a property of the field, independent of the test charge.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The field at a point is 400 N/C. The test charge there is doubled. What is the field now?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"400 N/C"},{"key":"b","text":"200 N/C"},{"key":"c","text":"800 N/C"},{"key":"d","text":"1600 N/C"}]$j$::jsonb, 'engine:PD.P2.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The field at a point is 400 N/C. The test charge there is doubled. What is the field now?$j$ and x.options = $j$[{"key":"a","text":"400 N/C"},{"key":"b","text":"200 N/C"},{"key":"c","text":"800 N/C"},{"key":"d","text":"1600 N/C"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$The force doubles, but E = F/q stays 400 N/C.

Why not the others:
- **B:** E = F/q: F and q both double.
- **C:** E is set by the source charge, not the test charge (F doubles, E doesn't).
- **D:** No change.

> E = F/q is a property of the field, independent of the test charge.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charge of 3×10⁻⁶ C feels a force of 600×10⁻⁶ N in an electric field. What is the field strength?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"400 N/C"},{"key":"b","text":"1800 N/C"},{"key":"c","text":"200 N/C"},{"key":"d","text":"600 N/C"}]$j$::jsonb, 'engine:PD.P2.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charge of 3×10⁻⁶ C feels a force of 600×10⁻⁶ N in an electric field. What is the field strength?$j$ and x.options = $j$[{"key":"a","text":"400 N/C"},{"key":"b","text":"1800 N/C"},{"key":"c","text":"200 N/C"},{"key":"d","text":"600 N/C"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E = F/q = 600×10⁻⁶ / 3×10⁻⁶.
= 200 N/C.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** E = F/q: divide.
- **D:** Divide by the charge.

> E = F/q is a property of the field, independent of the test charge.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charge of 4×10⁻⁶ C feels a force of 400×10⁻⁶ N in an electric field. What is the field strength?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1600 N/C"},{"key":"b","text":"100 N/C"},{"key":"c","text":"25 N/C"},{"key":"d","text":"400 N/C"}]$j$::jsonb, 'engine:PD.P2.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charge of 4×10⁻⁶ C feels a force of 400×10⁻⁶ N in an electric field. What is the field strength?$j$ and x.options = $j$[{"key":"a","text":"1600 N/C"},{"key":"b","text":"100 N/C"},{"key":"c","text":"25 N/C"},{"key":"d","text":"400 N/C"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E = F/q = 400×10⁻⁶ / 4×10⁻⁶.
= 100 N/C.

Why not the others:
- **A:** E = F/q: divide.
- **C:** The 10⁻⁶ factors cancel: E = 400/4.
- **D:** Divide by the charge.

> E = F/q is a property of the field, independent of the test charge.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charge of 3×10⁻⁶ C feels a force of 300×10⁻⁶ N in an electric field. What is the field strength?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"200 N/C"},{"key":"b","text":"300 N/C"},{"key":"c","text":"900 N/C"},{"key":"d","text":"100 N/C"}]$j$::jsonb, 'engine:PD.P2.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charge of 3×10⁻⁶ C feels a force of 300×10⁻⁶ N in an electric field. What is the field strength?$j$ and x.options = $j$[{"key":"a","text":"200 N/C"},{"key":"b","text":"300 N/C"},{"key":"c","text":"900 N/C"},{"key":"d","text":"100 N/C"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E = F/q = 300×10⁻⁶ / 3×10⁻⁶.
= 100 N/C.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** Divide by the charge.
- **C:** E = F/q: divide.

> E = F/q is a property of the field, independent of the test charge.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.P2.2.t011', pg_temp.tid('csca_phy', 2, 2), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"PD.P2.2.t011","topic":"P2.2","level":2,"vars":{"k":{"set":[2,3,4]},"E":{"set":[36,72,144]}},"variants":[{"stems":["The field of a point charge is {E} N/C at distance r. What is it at distance {k}r?"],"answer":"E/k^2","unit":"N/C","format":"auto","distractors":[{"expr":"E/k","why":"E = kQ/r²: inverse SQUARE."},{"expr":"E*k^2","why":"Farther away → weaker."},{"expr":"E","why":"E falls with distance."}],"solution":["E ∝ 1/r².","E′ = {E}/{=k^2} = {=E/k^2} N/C."]}],"concept":["Point charge: E = kQ/r²."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.P2.2.p010', pg_temp.tid('csca_phy', 2, 2), 'statement_pool', 2, 'csca', 'en', $j${"kind":"statement_pool","id":"PD.P2.2.p010","topic":"P2.2","level":2,"stems":{"pick_true":["Which statement about electric field lines is correct?"],"pick_false":["Which statement about electric field lines is NOT correct?"]},"true":[{"text":"Field lines start on positive charges and end on negative charges.","why":"Direction of force on +q."},{"text":"Field lines never cross.","why":"One direction at each point."},{"text":"Denser field lines mean a stronger field.","why":"Line density ∝ E."},{"text":"The field between two parallel charged plates is uniform.","why":"Equally spaced parallel lines."}],"false":[{"text":"Field lines are the paths that charges always follow.","why":"Only true for straight lines and starting from rest."},{"text":"Field lines can cross where two fields meet.","why":"The fields add to one resultant."},{"text":"Field lines form closed loops around a point charge.","why":"Electrostatic lines are not closed."},{"text":"A negative charge moves along the field lines.","why":"Its force is opposite to E."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about electric field lines is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Field lines can cross where two fields meet."},{"key":"b","text":"Field lines never cross."},{"key":"c","text":"Field lines form closed loops around a point charge."},{"key":"d","text":"Field lines are the paths that charges always follow."}]$j$::jsonb, 'engine:PD.P2.2.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about electric field lines is correct?$j$ and x.options = $j$[{"key":"a","text":"Field lines can cross where two fields meet."},{"key":"b","text":"Field lines never cross."},{"key":"c","text":"Field lines form closed loops around a point charge."},{"key":"d","text":"Field lines are the paths that charges always follow."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: One direction at each point.

Why not the others:
- **A:** False: The fields add to one resultant.
- **C:** False: Electrostatic lines are not closed.
- **D:** False: Only true for straight lines and starting from rest.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about electric field lines is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Field lines never cross."},{"key":"b","text":"Denser field lines mean a stronger field."},{"key":"c","text":"Field lines can cross where two fields meet."},{"key":"d","text":"The field between two parallel charged plates is uniform."}]$j$::jsonb, 'engine:PD.P2.2.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about electric field lines is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Field lines never cross."},{"key":"b","text":"Denser field lines mean a stronger field."},{"key":"c","text":"Field lines can cross where two fields meet."},{"key":"d","text":"The field between two parallel charged plates is uniform."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: The fields add to one resultant.

Why not the others:
- **A:** True: One direction at each point.
- **B:** True: Line density ∝ E.
- **D:** True: Equally spaced parallel lines.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about electric field lines is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A negative charge moves along the field lines."},{"key":"b","text":"Field lines are the paths that charges always follow."},{"key":"c","text":"Field lines start on positive charges and end on negative charges."},{"key":"d","text":"Field lines form closed loops around a point charge."}]$j$::jsonb, 'engine:PD.P2.2.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about electric field lines is correct?$j$ and x.options = $j$[{"key":"a","text":"A negative charge moves along the field lines."},{"key":"b","text":"Field lines are the paths that charges always follow."},{"key":"c","text":"Field lines start on positive charges and end on negative charges."},{"key":"d","text":"Field lines form closed loops around a point charge."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Direction of force on +q.

Why not the others:
- **A:** False: Its force is opposite to E.
- **B:** False: Only true for straight lines and starting from rest.
- **D:** False: Electrostatic lines are not closed.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about electric field lines is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"The field between two parallel charged plates is uniform."},{"key":"b","text":"Field lines can cross where two fields meet."},{"key":"c","text":"Denser field lines mean a stronger field."},{"key":"d","text":"Field lines start on positive charges and end on negative charges."}]$j$::jsonb, 'engine:PD.P2.2.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about electric field lines is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"The field between two parallel charged plates is uniform."},{"key":"b","text":"Field lines can cross where two fields meet."},{"key":"c","text":"Denser field lines mean a stronger field."},{"key":"d","text":"Field lines start on positive charges and end on negative charges."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: The fields add to one resultant.

Why not the others:
- **A:** True: Equally spaced parallel lines.
- **C:** True: Line density ∝ E.
- **D:** True: Direction of force on +q.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about electric field lines is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A negative charge moves along the field lines."},{"key":"b","text":"Field lines are the paths that charges always follow."},{"key":"c","text":"Field lines can cross where two fields meet."},{"key":"d","text":"The field between two parallel charged plates is uniform."}]$j$::jsonb, 'engine:PD.P2.2.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about electric field lines is correct?$j$ and x.options = $j$[{"key":"a","text":"A negative charge moves along the field lines."},{"key":"b","text":"Field lines are the paths that charges always follow."},{"key":"c","text":"Field lines can cross where two fields meet."},{"key":"d","text":"The field between two parallel charged plates is uniform."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Equally spaced parallel lines.

Why not the others:
- **A:** False: Its force is opposite to E.
- **B:** False: Only true for straight lines and starting from rest.
- **C:** False: The fields add to one resultant.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about electric field lines is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Field lines can cross where two fields meet."},{"key":"b","text":"Denser field lines mean a stronger field."},{"key":"c","text":"Field lines form closed loops around a point charge."},{"key":"d","text":"Field lines are the paths that charges always follow."}]$j$::jsonb, 'engine:PD.P2.2.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about electric field lines is correct?$j$ and x.options = $j$[{"key":"a","text":"Field lines can cross where two fields meet."},{"key":"b","text":"Denser field lines mean a stronger field."},{"key":"c","text":"Field lines form closed loops around a point charge."},{"key":"d","text":"Field lines are the paths that charges always follow."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Line density ∝ E.

Why not the others:
- **A:** False: The fields add to one resultant.
- **C:** False: Electrostatic lines are not closed.
- **D:** False: Only true for straight lines and starting from rest.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about electric field lines is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Field lines never cross."},{"key":"b","text":"The field between two parallel charged plates is uniform."},{"key":"c","text":"Field lines are the paths that charges always follow."},{"key":"d","text":"Field lines start on positive charges and end on negative charges."}]$j$::jsonb, 'engine:PD.P2.2.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about electric field lines is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Field lines never cross."},{"key":"b","text":"The field between two parallel charged plates is uniform."},{"key":"c","text":"Field lines are the paths that charges always follow."},{"key":"d","text":"Field lines start on positive charges and end on negative charges."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Only true for straight lines and starting from rest.

Why not the others:
- **A:** True: One direction at each point.
- **B:** True: Equally spaced parallel lines.
- **D:** True: Direction of force on +q.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about electric field lines is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Field lines are the paths that charges always follow."},{"key":"b","text":"Field lines form closed loops around a point charge."},{"key":"c","text":"Field lines can cross where two fields meet."},{"key":"d","text":"The field between two parallel charged plates is uniform."}]$j$::jsonb, 'engine:PD.P2.2.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about electric field lines is correct?$j$ and x.options = $j$[{"key":"a","text":"Field lines are the paths that charges always follow."},{"key":"b","text":"Field lines form closed loops around a point charge."},{"key":"c","text":"Field lines can cross where two fields meet."},{"key":"d","text":"The field between two parallel charged plates is uniform."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Equally spaced parallel lines.

Why not the others:
- **A:** False: Only true for straight lines and starting from rest.
- **B:** False: Electrostatic lines are not closed.
- **C:** False: The fields add to one resultant.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about electric field lines is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Field lines form closed loops around a point charge."},{"key":"b","text":"A negative charge moves along the field lines."},{"key":"c","text":"Field lines are the paths that charges always follow."},{"key":"d","text":"Field lines never cross."}]$j$::jsonb, 'engine:PD.P2.2.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about electric field lines is correct?$j$ and x.options = $j$[{"key":"a","text":"Field lines form closed loops around a point charge."},{"key":"b","text":"A negative charge moves along the field lines."},{"key":"c","text":"Field lines are the paths that charges always follow."},{"key":"d","text":"Field lines never cross."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: One direction at each point.

Why not the others:
- **A:** False: Electrostatic lines are not closed.
- **B:** False: Its force is opposite to E.
- **C:** False: Only true for straight lines and starting from rest.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about electric field lines is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Field lines start on positive charges and end on negative charges."},{"key":"b","text":"Field lines never cross."},{"key":"c","text":"Denser field lines mean a stronger field."},{"key":"d","text":"Field lines can cross where two fields meet."}]$j$::jsonb, 'engine:PD.P2.2.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about electric field lines is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Field lines start on positive charges and end on negative charges."},{"key":"b","text":"Field lines never cross."},{"key":"c","text":"Denser field lines mean a stronger field."},{"key":"d","text":"Field lines can cross where two fields meet."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: The fields add to one resultant.

Why not the others:
- **A:** True: Direction of force on +q.
- **B:** True: One direction at each point.
- **C:** True: Line density ∝ E.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about electric field lines is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"The field between two parallel charged plates is uniform."},{"key":"b","text":"Denser field lines mean a stronger field."},{"key":"c","text":"Field lines are the paths that charges always follow."},{"key":"d","text":"Field lines start on positive charges and end on negative charges."}]$j$::jsonb, 'engine:PD.P2.2.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about electric field lines is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"The field between two parallel charged plates is uniform."},{"key":"b","text":"Denser field lines mean a stronger field."},{"key":"c","text":"Field lines are the paths that charges always follow."},{"key":"d","text":"Field lines start on positive charges and end on negative charges."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Only true for straight lines and starting from rest.

Why not the others:
- **A:** True: Equally spaced parallel lines.
- **B:** True: Line density ∝ E.
- **D:** True: Direction of force on +q.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about electric field lines is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Field lines form closed loops around a point charge."},{"key":"b","text":"Denser field lines mean a stronger field."},{"key":"c","text":"Field lines start on positive charges and end on negative charges."},{"key":"d","text":"Field lines never cross."}]$j$::jsonb, 'engine:PD.P2.2.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about electric field lines is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Field lines form closed loops around a point charge."},{"key":"b","text":"Denser field lines mean a stronger field."},{"key":"c","text":"Field lines start on positive charges and end on negative charges."},{"key":"d","text":"Field lines never cross."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Electrostatic lines are not closed.

Why not the others:
- **B:** True: Line density ∝ E.
- **C:** True: Direction of force on +q.
- **D:** True: One direction at each point.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about electric field lines is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Field lines start on positive charges and end on negative charges."},{"key":"b","text":"Field lines can cross where two fields meet."},{"key":"c","text":"A negative charge moves along the field lines."},{"key":"d","text":"Field lines are the paths that charges always follow."}]$j$::jsonb, 'engine:PD.P2.2.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about electric field lines is correct?$j$ and x.options = $j$[{"key":"a","text":"Field lines start on positive charges and end on negative charges."},{"key":"b","text":"Field lines can cross where two fields meet."},{"key":"c","text":"A negative charge moves along the field lines."},{"key":"d","text":"Field lines are the paths that charges always follow."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Direction of force on +q.

Why not the others:
- **B:** False: The fields add to one resultant.
- **C:** False: Its force is opposite to E.
- **D:** False: Only true for straight lines and starting from rest.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about electric field lines is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Field lines never cross."},{"key":"b","text":"Field lines can cross where two fields meet."},{"key":"c","text":"A negative charge moves along the field lines."},{"key":"d","text":"Field lines are the paths that charges always follow."}]$j$::jsonb, 'engine:PD.P2.2.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about electric field lines is correct?$j$ and x.options = $j$[{"key":"a","text":"Field lines never cross."},{"key":"b","text":"Field lines can cross where two fields meet."},{"key":"c","text":"A negative charge moves along the field lines."},{"key":"d","text":"Field lines are the paths that charges always follow."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: One direction at each point.

Why not the others:
- **B:** False: The fields add to one resultant.
- **C:** False: Its force is opposite to E.
- **D:** False: Only true for straight lines and starting from rest.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about electric field lines is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Field lines can cross where two fields meet."},{"key":"b","text":"Field lines are the paths that charges always follow."},{"key":"c","text":"A negative charge moves along the field lines."},{"key":"d","text":"Denser field lines mean a stronger field."}]$j$::jsonb, 'engine:PD.P2.2.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about electric field lines is correct?$j$ and x.options = $j$[{"key":"a","text":"Field lines can cross where two fields meet."},{"key":"b","text":"Field lines are the paths that charges always follow."},{"key":"c","text":"A negative charge moves along the field lines."},{"key":"d","text":"Denser field lines mean a stronger field."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Line density ∝ E.

Why not the others:
- **A:** False: The fields add to one resultant.
- **B:** False: Only true for straight lines and starting from rest.
- **C:** False: Its force is opposite to E.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about electric field lines is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A negative charge moves along the field lines."},{"key":"b","text":"Denser field lines mean a stronger field."},{"key":"c","text":"The field between two parallel charged plates is uniform."},{"key":"d","text":"Field lines never cross."}]$j$::jsonb, 'engine:PD.P2.2.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about electric field lines is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"A negative charge moves along the field lines."},{"key":"b","text":"Denser field lines mean a stronger field."},{"key":"c","text":"The field between two parallel charged plates is uniform."},{"key":"d","text":"Field lines never cross."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Its force is opposite to E.

Why not the others:
- **B:** True: Line density ∝ E.
- **C:** True: Equally spaced parallel lines.
- **D:** True: One direction at each point.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about electric field lines is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Field lines can cross where two fields meet."},{"key":"b","text":"The field between two parallel charged plates is uniform."},{"key":"c","text":"A negative charge moves along the field lines."},{"key":"d","text":"Field lines form closed loops around a point charge."}]$j$::jsonb, 'engine:PD.P2.2.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about electric field lines is correct?$j$ and x.options = $j$[{"key":"a","text":"Field lines can cross where two fields meet."},{"key":"b","text":"The field between two parallel charged plates is uniform."},{"key":"c","text":"A negative charge moves along the field lines."},{"key":"d","text":"Field lines form closed loops around a point charge."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Equally spaced parallel lines.

Why not the others:
- **A:** False: The fields add to one resultant.
- **C:** False: Its force is opposite to E.
- **D:** False: Electrostatic lines are not closed.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about electric field lines is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"The field between two parallel charged plates is uniform."},{"key":"b","text":"Denser field lines mean a stronger field."},{"key":"c","text":"Field lines are the paths that charges always follow."},{"key":"d","text":"Field lines never cross."}]$j$::jsonb, 'engine:PD.P2.2.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about electric field lines is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"The field between two parallel charged plates is uniform."},{"key":"b","text":"Denser field lines mean a stronger field."},{"key":"c","text":"Field lines are the paths that charges always follow."},{"key":"d","text":"Field lines never cross."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Only true for straight lines and starting from rest.

Why not the others:
- **A:** True: Equally spaced parallel lines.
- **B:** True: Line density ∝ E.
- **D:** True: One direction at each point.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about electric field lines is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Field lines form closed loops around a point charge."},{"key":"b","text":"The field between two parallel charged plates is uniform."},{"key":"c","text":"Field lines are the paths that charges always follow."},{"key":"d","text":"A negative charge moves along the field lines."}]$j$::jsonb, 'engine:PD.P2.2.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about electric field lines is correct?$j$ and x.options = $j$[{"key":"a","text":"Field lines form closed loops around a point charge."},{"key":"b","text":"The field between two parallel charged plates is uniform."},{"key":"c","text":"Field lines are the paths that charges always follow."},{"key":"d","text":"A negative charge moves along the field lines."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Equally spaced parallel lines.

Why not the others:
- **A:** False: Electrostatic lines are not closed.
- **C:** False: Only true for straight lines and starting from rest.
- **D:** False: Its force is opposite to E.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about electric field lines is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Field lines form closed loops around a point charge."},{"key":"b","text":"A negative charge moves along the field lines."},{"key":"c","text":"Field lines are the paths that charges always follow."},{"key":"d","text":"Denser field lines mean a stronger field."}]$j$::jsonb, 'engine:PD.P2.2.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about electric field lines is correct?$j$ and x.options = $j$[{"key":"a","text":"Field lines form closed loops around a point charge."},{"key":"b","text":"A negative charge moves along the field lines."},{"key":"c","text":"Field lines are the paths that charges always follow."},{"key":"d","text":"Denser field lines mean a stronger field."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Line density ∝ E.

Why not the others:
- **A:** False: Electrostatic lines are not closed.
- **B:** False: Its force is opposite to E.
- **C:** False: Only true for straight lines and starting from rest.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about electric field lines is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Denser field lines mean a stronger field."},{"key":"b","text":"A negative charge moves along the field lines."},{"key":"c","text":"Field lines start on positive charges and end on negative charges."},{"key":"d","text":"The field between two parallel charged plates is uniform."}]$j$::jsonb, 'engine:PD.P2.2.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about electric field lines is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Denser field lines mean a stronger field."},{"key":"b","text":"A negative charge moves along the field lines."},{"key":"c","text":"Field lines start on positive charges and end on negative charges."},{"key":"d","text":"The field between two parallel charged plates is uniform."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Its force is opposite to E.

Why not the others:
- **A:** True: Line density ∝ E.
- **C:** True: Direction of force on +q.
- **D:** True: Equally spaced parallel lines.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about electric field lines is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Field lines can cross where two fields meet."},{"key":"b","text":"Field lines form closed loops around a point charge."},{"key":"c","text":"Field lines start on positive charges and end on negative charges."},{"key":"d","text":"A negative charge moves along the field lines."}]$j$::jsonb, 'engine:PD.P2.2.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about electric field lines is correct?$j$ and x.options = $j$[{"key":"a","text":"Field lines can cross where two fields meet."},{"key":"b","text":"Field lines form closed loops around a point charge."},{"key":"c","text":"Field lines start on positive charges and end on negative charges."},{"key":"d","text":"A negative charge moves along the field lines."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Direction of force on +q.

Why not the others:
- **A:** False: The fields add to one resultant.
- **B:** False: Electrostatic lines are not closed.
- **D:** False: Its force is opposite to E.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about electric field lines is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Field lines start on positive charges and end on negative charges."},{"key":"b","text":"Field lines can cross where two fields meet."},{"key":"c","text":"Field lines never cross."},{"key":"d","text":"The field between two parallel charged plates is uniform."}]$j$::jsonb, 'engine:PD.P2.2.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about electric field lines is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Field lines start on positive charges and end on negative charges."},{"key":"b","text":"Field lines can cross where two fields meet."},{"key":"c","text":"Field lines never cross."},{"key":"d","text":"The field between two parallel charged plates is uniform."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: The fields add to one resultant.

Why not the others:
- **A:** True: Direction of force on +q.
- **C:** True: One direction at each point.
- **D:** True: Equally spaced parallel lines.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about electric field lines is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A negative charge moves along the field lines."},{"key":"b","text":"Field lines can cross where two fields meet."},{"key":"c","text":"Denser field lines mean a stronger field."},{"key":"d","text":"Field lines form closed loops around a point charge."}]$j$::jsonb, 'engine:PD.P2.2.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about electric field lines is correct?$j$ and x.options = $j$[{"key":"a","text":"A negative charge moves along the field lines."},{"key":"b","text":"Field lines can cross where two fields meet."},{"key":"c","text":"Denser field lines mean a stronger field."},{"key":"d","text":"Field lines form closed loops around a point charge."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Line density ∝ E.

Why not the others:
- **A:** False: Its force is opposite to E.
- **B:** False: The fields add to one resultant.
- **D:** False: Electrostatic lines are not closed.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about electric field lines is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Field lines can cross where two fields meet."},{"key":"b","text":"A negative charge moves along the field lines."},{"key":"c","text":"Field lines form closed loops around a point charge."},{"key":"d","text":"Field lines never cross."}]$j$::jsonb, 'engine:PD.P2.2.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about electric field lines is correct?$j$ and x.options = $j$[{"key":"a","text":"Field lines can cross where two fields meet."},{"key":"b","text":"A negative charge moves along the field lines."},{"key":"c","text":"Field lines form closed loops around a point charge."},{"key":"d","text":"Field lines never cross."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: One direction at each point.

Why not the others:
- **A:** False: The fields add to one resultant.
- **B:** False: Its force is opposite to E.
- **C:** False: Electrostatic lines are not closed.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about electric field lines is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"The field between two parallel charged plates is uniform."},{"key":"b","text":"Field lines never cross."},{"key":"c","text":"Denser field lines mean a stronger field."},{"key":"d","text":"Field lines form closed loops around a point charge."}]$j$::jsonb, 'engine:PD.P2.2.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about electric field lines is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"The field between two parallel charged plates is uniform."},{"key":"b","text":"Field lines never cross."},{"key":"c","text":"Denser field lines mean a stronger field."},{"key":"d","text":"Field lines form closed loops around a point charge."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Electrostatic lines are not closed.

Why not the others:
- **A:** True: Equally spaced parallel lines.
- **B:** True: One direction at each point.
- **C:** True: Line density ∝ E.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about electric field lines is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Field lines never cross."},{"key":"b","text":"Field lines start on positive charges and end on negative charges."},{"key":"c","text":"Field lines are the paths that charges always follow."},{"key":"d","text":"Denser field lines mean a stronger field."}]$j$::jsonb, 'engine:PD.P2.2.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about electric field lines is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Field lines never cross."},{"key":"b","text":"Field lines start on positive charges and end on negative charges."},{"key":"c","text":"Field lines are the paths that charges always follow."},{"key":"d","text":"Denser field lines mean a stronger field."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Only true for straight lines and starting from rest.

Why not the others:
- **A:** True: One direction at each point.
- **B:** True: Direction of force on +q.
- **D:** True: Line density ∝ E.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about electric field lines is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Field lines start on positive charges and end on negative charges."},{"key":"b","text":"Field lines form closed loops around a point charge."},{"key":"c","text":"Field lines never cross."},{"key":"d","text":"The field between two parallel charged plates is uniform."}]$j$::jsonb, 'engine:PD.P2.2.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about electric field lines is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Field lines start on positive charges and end on negative charges."},{"key":"b","text":"Field lines form closed loops around a point charge."},{"key":"c","text":"Field lines never cross."},{"key":"d","text":"The field between two parallel charged plates is uniform."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Electrostatic lines are not closed.

Why not the others:
- **A:** True: Direction of force on +q.
- **C:** True: One direction at each point.
- **D:** True: Equally spaced parallel lines.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about electric field lines is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"The field between two parallel charged plates is uniform."},{"key":"b","text":"Field lines never cross."},{"key":"c","text":"A negative charge moves along the field lines."},{"key":"d","text":"Field lines start on positive charges and end on negative charges."}]$j$::jsonb, 'engine:PD.P2.2.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about electric field lines is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"The field between two parallel charged plates is uniform."},{"key":"b","text":"Field lines never cross."},{"key":"c","text":"A negative charge moves along the field lines."},{"key":"d","text":"Field lines start on positive charges and end on negative charges."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Its force is opposite to E.

Why not the others:
- **A:** True: Equally spaced parallel lines.
- **B:** True: One direction at each point.
- **D:** True: Direction of force on +q.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about electric field lines is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Field lines start on positive charges and end on negative charges."},{"key":"b","text":"Field lines are the paths that charges always follow."},{"key":"c","text":"Field lines form closed loops around a point charge."},{"key":"d","text":"Field lines can cross where two fields meet."}]$j$::jsonb, 'engine:PD.P2.2.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about electric field lines is correct?$j$ and x.options = $j$[{"key":"a","text":"Field lines start on positive charges and end on negative charges."},{"key":"b","text":"Field lines are the paths that charges always follow."},{"key":"c","text":"Field lines form closed loops around a point charge."},{"key":"d","text":"Field lines can cross where two fields meet."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Direction of force on +q.

Why not the others:
- **B:** False: Only true for straight lines and starting from rest.
- **C:** False: Electrostatic lines are not closed.
- **D:** False: The fields add to one resultant.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.P2.3.t010', pg_temp.tid('csca_phy', 2, 3), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"PD.P2.3.t010","topic":"P2.3","level":2,"vars":{"U":{"set":[10,20,50,100,200]},"q":{"set":[1,2,3,5]}},"variants":[{"stems":["A charge of +{q}×10⁻³ C moves from A to B, where $U_{AB}$ = {U} V. How much work does the electric field do?"],"answer":"q*U/1000","unit":"J","format":"auto","distractors":[{"expr":"q*U","why":"q = {q}×10⁻³ C."},{"expr":"-q*U/1000","why":"Positive charge, positive U_AB: W = qU > 0."},{"expr":"U/(q/1000)","why":"W = qU, multiply."}],"solution":["W = qU_AB = {q}×10⁻³ × {U}.","= {=q*U/1000} J (potential energy falls by this much)."]},{"stems":["An electron (e = 1.6×10⁻¹⁹ C) is accelerated from rest through {U} V. What kinetic energy does it gain, in eV?"],"answer":"U","unit":"eV","format":"int","distractors":[{"expr":"U*1.6","why":"In eV the energy equals the voltage for a charge e."},{"expr":"U/2","why":"E_k = eU, no ½."},{"expr":"2*U","why":"eU = {U} eV."}],"solution":["E_k = eU.","= {U} eV (= {U} × 1.6×10⁻¹⁹ J)."]}],"concept":["W_AB = qU_AB; 1 eV = 1.6×10⁻¹⁹ J."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.P2.3.t011', pg_temp.tid('csca_phy', 2, 3), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"PD.P2.3.t011","topic":"P2.3","level":2,"vars":{"U":{"set":[100,200,300,600]},"d":{"set":[1,2,3,5]}},"derived":{"E":"U/(d/100)"},"variants":[{"stems":["Two parallel plates {d} cm apart have a potential difference of {U} V. What is the field between them?"],"answer":"E","unit":"V/m","format":"auto","distractors":[{"expr":"U/d","why":"Change cm to m."},{"expr":"U*d/100","why":"E = U/d."},{"expr":"U","why":"Divide by the separation."}],"solution":["E = U/d = {U}/{=d/100}.","= {E} V/m."]}],"concept":["Uniform field: E = U/d."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two parallel plates 1 cm apart have a potential difference of 100 V. What is the field between them?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1 V/m"},{"key":"b","text":"10000 V/m"},{"key":"c","text":"$2\\times10^{4}$ V/m"},{"key":"d","text":"100 V/m"}]$j$::jsonb, 'engine:PD.P2.3.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Two parallel plates 1 cm apart have a potential difference of 100 V. What is the field between them?$j$ and x.options = $j$[{"key":"a","text":"1 V/m"},{"key":"b","text":"10000 V/m"},{"key":"c","text":"$2\\times10^{4}$ V/m"},{"key":"d","text":"100 V/m"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E = U/d = 100/0.01.
= 10000 V/m.

Why not the others:
- **A:** E = U/d.
- **C:** A common slip value — recheck each step.
- **D:** Change cm to m.

> Uniform field: E = U/d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two parallel plates 2 cm apart have a potential difference of 600 V. What is the field between them?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"300 V/m"},{"key":"b","text":"12 V/m"},{"key":"c","text":"$3\\times10^{4}$ V/m"},{"key":"d","text":"600 V/m"}]$j$::jsonb, 'engine:PD.P2.3.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Two parallel plates 2 cm apart have a potential difference of 600 V. What is the field between them?$j$ and x.options = $j$[{"key":"a","text":"300 V/m"},{"key":"b","text":"12 V/m"},{"key":"c","text":"$3\\times10^{4}$ V/m"},{"key":"d","text":"600 V/m"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E = U/d = 600/0.02.
= $3\times10^{4}$ V/m.

Why not the others:
- **A:** Change cm to m.
- **B:** E = U/d.
- **D:** Divide by the separation.

> Uniform field: E = U/d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two parallel plates 3 cm apart have a potential difference of 600 V. What is the field between them?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"200 V/m"},{"key":"b","text":"18 V/m"},{"key":"c","text":"600 V/m"},{"key":"d","text":"$2\\times10^{4}$ V/m"}]$j$::jsonb, 'engine:PD.P2.3.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Two parallel plates 3 cm apart have a potential difference of 600 V. What is the field between them?$j$ and x.options = $j$[{"key":"a","text":"200 V/m"},{"key":"b","text":"18 V/m"},{"key":"c","text":"600 V/m"},{"key":"d","text":"$2\\times10^{4}$ V/m"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E = U/d = 600/0.03.
= $2\times10^{4}$ V/m.

Why not the others:
- **A:** Change cm to m.
- **B:** E = U/d.
- **C:** Divide by the separation.

> Uniform field: E = U/d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two parallel plates 2 cm apart have a potential difference of 200 V. What is the field between them?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"10000 V/m"},{"key":"b","text":"200 V/m"},{"key":"c","text":"4 V/m"},{"key":"d","text":"100 V/m"}]$j$::jsonb, 'engine:PD.P2.3.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Two parallel plates 2 cm apart have a potential difference of 200 V. What is the field between them?$j$ and x.options = $j$[{"key":"a","text":"10000 V/m"},{"key":"b","text":"200 V/m"},{"key":"c","text":"4 V/m"},{"key":"d","text":"100 V/m"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E = U/d = 200/0.02.
= 10000 V/m.

Why not the others:
- **B:** Divide by the separation.
- **C:** E = U/d.
- **D:** Change cm to m.

> Uniform field: E = U/d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two parallel plates 2 cm apart have a potential difference of 300 V. What is the field between them?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6 V/m"},{"key":"b","text":"150 V/m"},{"key":"c","text":"$1.5\\times10^{4}$ V/m"},{"key":"d","text":"300 V/m"}]$j$::jsonb, 'engine:PD.P2.3.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Two parallel plates 2 cm apart have a potential difference of 300 V. What is the field between them?$j$ and x.options = $j$[{"key":"a","text":"6 V/m"},{"key":"b","text":"150 V/m"},{"key":"c","text":"$1.5\\times10^{4}$ V/m"},{"key":"d","text":"300 V/m"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E = U/d = 300/0.02.
= $1.5\times10^{4}$ V/m.

Why not the others:
- **A:** E = U/d.
- **B:** Change cm to m.
- **D:** Divide by the separation.

> Uniform field: E = U/d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two parallel plates 5 cm apart have a potential difference of 100 V. What is the field between them?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"100 V/m"},{"key":"b","text":"20 V/m"},{"key":"c","text":"2000 V/m"},{"key":"d","text":"5 V/m"}]$j$::jsonb, 'engine:PD.P2.3.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Two parallel plates 5 cm apart have a potential difference of 100 V. What is the field between them?$j$ and x.options = $j$[{"key":"a","text":"100 V/m"},{"key":"b","text":"20 V/m"},{"key":"c","text":"2000 V/m"},{"key":"d","text":"5 V/m"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E = U/d = 100/0.05.
= 2000 V/m.

Why not the others:
- **A:** Divide by the separation.
- **B:** Change cm to m.
- **D:** E = U/d.

> Uniform field: E = U/d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two parallel plates 1 cm apart have a potential difference of 600 V. What is the field between them?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$6\\times10^{4}$ V/m"},{"key":"b","text":"$1.2\\times10^{5}$ V/m"},{"key":"c","text":"6 V/m"},{"key":"d","text":"600 V/m"}]$j$::jsonb, 'engine:PD.P2.3.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Two parallel plates 1 cm apart have a potential difference of 600 V. What is the field between them?$j$ and x.options = $j$[{"key":"a","text":"$6\\times10^{4}$ V/m"},{"key":"b","text":"$1.2\\times10^{5}$ V/m"},{"key":"c","text":"6 V/m"},{"key":"d","text":"600 V/m"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E = U/d = 600/0.01.
= $6\times10^{4}$ V/m.

Why not the others:
- **B:** A common slip value — recheck each step.
- **C:** E = U/d.
- **D:** Change cm to m.

> Uniform field: E = U/d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two parallel plates 5 cm apart have a potential difference of 200 V. What is the field between them?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"4000 V/m"},{"key":"b","text":"200 V/m"},{"key":"c","text":"40 V/m"},{"key":"d","text":"10 V/m"}]$j$::jsonb, 'engine:PD.P2.3.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Two parallel plates 5 cm apart have a potential difference of 200 V. What is the field between them?$j$ and x.options = $j$[{"key":"a","text":"4000 V/m"},{"key":"b","text":"200 V/m"},{"key":"c","text":"40 V/m"},{"key":"d","text":"10 V/m"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E = U/d = 200/0.05.
= 4000 V/m.

Why not the others:
- **B:** Divide by the separation.
- **C:** Change cm to m.
- **D:** E = U/d.

> Uniform field: E = U/d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two parallel plates 1 cm apart have a potential difference of 300 V. What is the field between them?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$6\\times10^{4}$ V/m"},{"key":"b","text":"300 V/m"},{"key":"c","text":"3 V/m"},{"key":"d","text":"$3\\times10^{4}$ V/m"}]$j$::jsonb, 'engine:PD.P2.3.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Two parallel plates 1 cm apart have a potential difference of 300 V. What is the field between them?$j$ and x.options = $j$[{"key":"a","text":"$6\\times10^{4}$ V/m"},{"key":"b","text":"300 V/m"},{"key":"c","text":"3 V/m"},{"key":"d","text":"$3\\times10^{4}$ V/m"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E = U/d = 300/0.01.
= $3\times10^{4}$ V/m.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** Change cm to m.
- **C:** E = U/d.

> Uniform field: E = U/d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two parallel plates 1 cm apart have a potential difference of 200 V. What is the field between them?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"200 V/m"},{"key":"b","text":"$4\\times10^{4}$ V/m"},{"key":"c","text":"2 V/m"},{"key":"d","text":"$2\\times10^{4}$ V/m"}]$j$::jsonb, 'engine:PD.P2.3.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Two parallel plates 1 cm apart have a potential difference of 200 V. What is the field between them?$j$ and x.options = $j$[{"key":"a","text":"200 V/m"},{"key":"b","text":"$4\\times10^{4}$ V/m"},{"key":"c","text":"2 V/m"},{"key":"d","text":"$2\\times10^{4}$ V/m"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E = U/d = 200/0.01.
= $2\times10^{4}$ V/m.

Why not the others:
- **A:** Change cm to m.
- **B:** A common slip value — recheck each step.
- **C:** E = U/d.

> Uniform field: E = U/d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two parallel plates 3 cm apart have a potential difference of 300 V. What is the field between them?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"10000 V/m"},{"key":"b","text":"100 V/m"},{"key":"c","text":"9 V/m"},{"key":"d","text":"300 V/m"}]$j$::jsonb, 'engine:PD.P2.3.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Two parallel plates 3 cm apart have a potential difference of 300 V. What is the field between them?$j$ and x.options = $j$[{"key":"a","text":"10000 V/m"},{"key":"b","text":"100 V/m"},{"key":"c","text":"9 V/m"},{"key":"d","text":"300 V/m"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E = U/d = 300/0.03.
= 10000 V/m.

Why not the others:
- **B:** Change cm to m.
- **C:** E = U/d.
- **D:** Divide by the separation.

> Uniform field: E = U/d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two parallel plates 5 cm apart have a potential difference of 300 V. What is the field between them?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"15 V/m"},{"key":"b","text":"300 V/m"},{"key":"c","text":"6000 V/m"},{"key":"d","text":"60 V/m"}]$j$::jsonb, 'engine:PD.P2.3.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Two parallel plates 5 cm apart have a potential difference of 300 V. What is the field between them?$j$ and x.options = $j$[{"key":"a","text":"15 V/m"},{"key":"b","text":"300 V/m"},{"key":"c","text":"6000 V/m"},{"key":"d","text":"60 V/m"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E = U/d = 300/0.05.
= 6000 V/m.

Why not the others:
- **A:** E = U/d.
- **B:** Divide by the separation.
- **D:** Change cm to m.

> Uniform field: E = U/d.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.P2.5.t010', pg_temp.tid('csca_phy', 2, 5), 'template', 1, 'csca', 'en', $j${"kind":"template","id":"PD.P2.5.t010","topic":"P2.5","level":1,"vars":{"a":{"set":[2,3,4,6,12]},"b":{"set":[3,4,6,12]}},"derived":{"p":"a*b/(a+b)"},"constraints":["nice(p, 'dec1')"],"variants":[{"stems":["Resistors of {a} Ω and {b} Ω are connected in parallel. What is the total resistance?"],"answer":"p","unit":"Ω","format":"auto","distractors":[{"expr":"a+b","why":"That is series."},{"expr":"(a+b)/2","why":"Parallel: R = R₁R₂/(R₁ + R₂)."},{"expr":"a*b","why":"Divide by (R₁ + R₂)."}],"solution":["R = R₁R₂/(R₁ + R₂) = {=a*b}/{=a+b}.","= {p} Ω (smaller than either)."]},{"stems":["Resistors of {a} Ω and {b} Ω are in parallel across 12 V. What is the total current?"],"answer":"12/p","unit":"A","format":"auto","distractors":[{"expr":"12/(a+b)","why":"Parallel, not series."},{"expr":"12/a","why":"That is only the current in {a} Ω."},{"expr":"12*p","why":"I = U/R."}],"solution":["R = {p} Ω.","I = 12/{p} = {=12/p} A."]}],"concept":["Parallel: 1/R = 1/R₁ + 1/R₂; same voltage across each branch."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.P2.5.t011', pg_temp.tid('csca_phy', 2, 5), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"PD.P2.5.t011","topic":"P2.5","level":2,"vars":{"a":{"set":[2,3,4,5,6]},"b":{"set":[2,4,6,8,10]},"U":{"set":[12,24,36,60]}},"derived":{"I":"U/(a+b)"},"constraints":["nice(I, 'dec2')","a != b"],"variants":[{"stems":["Resistors {a} Ω and {b} Ω are in series across {U} V. What is the voltage across the {a} Ω resistor?"],"answer":"I*a","unit":"V","format":"auto","distractors":[{"expr":"I*b","why":"That is the voltage across {b} Ω."},{"expr":"U","why":"In series the voltage is shared."},{"expr":"U/2","why":"Share in the ratio of resistances {a} : {b}."}],"solution":["I = {U}/({a} + {b}) = {I} A.","U₁ = IR₁ = {I} × {a} = {=I*a} V."]}],"concept":["Series: same current; voltages share in proportion to R."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Resistors 2 Ω and 6 Ω are in series across 36 V. What is the voltage across the 2 Ω resistor?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"27 V"},{"key":"b","text":"9 V"},{"key":"c","text":"36 V"},{"key":"d","text":"18 V"}]$j$::jsonb, 'engine:PD.P2.5.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Resistors 2 Ω and 6 Ω are in series across 36 V. What is the voltage across the 2 Ω resistor?$j$ and x.options = $j$[{"key":"a","text":"27 V"},{"key":"b","text":"9 V"},{"key":"c","text":"36 V"},{"key":"d","text":"18 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$I = 36/(2 + 6) = 4.5 A.
U₁ = IR₁ = 4.5 × 2 = 9 V.

Why not the others:
- **A:** That is the voltage across 6 Ω.
- **C:** In series the voltage is shared.
- **D:** Share in the ratio of resistances 2 : 6.

> Series: same current; voltages share in proportion to R.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Resistors 6 Ω and 4 Ω are in series across 24 V. What is the voltage across the 6 Ω resistor?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"9.6 V"},{"key":"b","text":"14.4 V"},{"key":"c","text":"24 V"},{"key":"d","text":"12 V"}]$j$::jsonb, 'engine:PD.P2.5.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Resistors 6 Ω and 4 Ω are in series across 24 V. What is the voltage across the 6 Ω resistor?$j$ and x.options = $j$[{"key":"a","text":"9.6 V"},{"key":"b","text":"14.4 V"},{"key":"c","text":"24 V"},{"key":"d","text":"12 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$I = 24/(6 + 4) = 2.4 A.
U₁ = IR₁ = 2.4 × 6 = 14.4 V.

Why not the others:
- **A:** That is the voltage across 4 Ω.
- **C:** In series the voltage is shared.
- **D:** Share in the ratio of resistances 6 : 4.

> Series: same current; voltages share in proportion to R.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Resistors 6 Ω and 2 Ω are in series across 60 V. What is the voltage across the 6 Ω resistor?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"15 V"},{"key":"b","text":"60 V"},{"key":"c","text":"45 V"},{"key":"d","text":"30 V"}]$j$::jsonb, 'engine:PD.P2.5.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Resistors 6 Ω and 2 Ω are in series across 60 V. What is the voltage across the 6 Ω resistor?$j$ and x.options = $j$[{"key":"a","text":"15 V"},{"key":"b","text":"60 V"},{"key":"c","text":"45 V"},{"key":"d","text":"30 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$I = 60/(6 + 2) = 7.5 A.
U₁ = IR₁ = 7.5 × 6 = 45 V.

Why not the others:
- **A:** That is the voltage across 2 Ω.
- **B:** In series the voltage is shared.
- **D:** Share in the ratio of resistances 6 : 2.

> Series: same current; voltages share in proportion to R.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Resistors 4 Ω and 8 Ω are in series across 12 V. What is the voltage across the 4 Ω resistor?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"12 V"},{"key":"b","text":"4 V"},{"key":"c","text":"6 V"},{"key":"d","text":"8 V"}]$j$::jsonb, 'engine:PD.P2.5.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Resistors 4 Ω and 8 Ω are in series across 12 V. What is the voltage across the 4 Ω resistor?$j$ and x.options = $j$[{"key":"a","text":"12 V"},{"key":"b","text":"4 V"},{"key":"c","text":"6 V"},{"key":"d","text":"8 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$I = 12/(4 + 8) = 1 A.
U₁ = IR₁ = 1 × 4 = 4 V.

Why not the others:
- **A:** In series the voltage is shared.
- **C:** Share in the ratio of resistances 4 : 8.
- **D:** That is the voltage across 8 Ω.

> Series: same current; voltages share in proportion to R.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Resistors 2 Ω and 8 Ω are in series across 60 V. What is the voltage across the 2 Ω resistor?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"60 V"},{"key":"b","text":"30 V"},{"key":"c","text":"48 V"},{"key":"d","text":"12 V"}]$j$::jsonb, 'engine:PD.P2.5.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Resistors 2 Ω and 8 Ω are in series across 60 V. What is the voltage across the 2 Ω resistor?$j$ and x.options = $j$[{"key":"a","text":"60 V"},{"key":"b","text":"30 V"},{"key":"c","text":"48 V"},{"key":"d","text":"12 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$I = 60/(2 + 8) = 6 A.
U₁ = IR₁ = 6 × 2 = 12 V.

Why not the others:
- **A:** In series the voltage is shared.
- **B:** Share in the ratio of resistances 2 : 8.
- **C:** That is the voltage across 8 Ω.

> Series: same current; voltages share in proportion to R.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Resistors 2 Ω and 8 Ω are in series across 24 V. What is the voltage across the 2 Ω resistor?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"19.2 V"},{"key":"b","text":"12 V"},{"key":"c","text":"4.8 V"},{"key":"d","text":"24 V"}]$j$::jsonb, 'engine:PD.P2.5.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Resistors 2 Ω and 8 Ω are in series across 24 V. What is the voltage across the 2 Ω resistor?$j$ and x.options = $j$[{"key":"a","text":"19.2 V"},{"key":"b","text":"12 V"},{"key":"c","text":"4.8 V"},{"key":"d","text":"24 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$I = 24/(2 + 8) = 2.4 A.
U₁ = IR₁ = 2.4 × 2 = 4.8 V.

Why not the others:
- **A:** That is the voltage across 8 Ω.
- **B:** Share in the ratio of resistances 2 : 8.
- **D:** In series the voltage is shared.

> Series: same current; voltages share in proportion to R.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Resistors 6 Ω and 2 Ω are in series across 24 V. What is the voltage across the 6 Ω resistor?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"24 V"},{"key":"b","text":"18 V"},{"key":"c","text":"6 V"},{"key":"d","text":"12 V"}]$j$::jsonb, 'engine:PD.P2.5.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Resistors 6 Ω and 2 Ω are in series across 24 V. What is the voltage across the 6 Ω resistor?$j$ and x.options = $j$[{"key":"a","text":"24 V"},{"key":"b","text":"18 V"},{"key":"c","text":"6 V"},{"key":"d","text":"12 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$I = 24/(6 + 2) = 3 A.
U₁ = IR₁ = 3 × 6 = 18 V.

Why not the others:
- **A:** In series the voltage is shared.
- **C:** That is the voltage across 2 Ω.
- **D:** Share in the ratio of resistances 6 : 2.

> Series: same current; voltages share in proportion to R.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Resistors 2 Ω and 6 Ω are in series across 12 V. What is the voltage across the 2 Ω resistor?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"12 V"},{"key":"b","text":"3 V"},{"key":"c","text":"9 V"},{"key":"d","text":"6 V"}]$j$::jsonb, 'engine:PD.P2.5.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Resistors 2 Ω and 6 Ω are in series across 12 V. What is the voltage across the 2 Ω resistor?$j$ and x.options = $j$[{"key":"a","text":"12 V"},{"key":"b","text":"3 V"},{"key":"c","text":"9 V"},{"key":"d","text":"6 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$I = 12/(2 + 6) = 1.5 A.
U₁ = IR₁ = 1.5 × 2 = 3 V.

Why not the others:
- **A:** In series the voltage is shared.
- **C:** That is the voltage across 6 Ω.
- **D:** Share in the ratio of resistances 2 : 6.

> Series: same current; voltages share in proportion to R.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Resistors 6 Ω and 10 Ω are in series across 60 V. What is the voltage across the 6 Ω resistor?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"22.5 V"},{"key":"b","text":"37.5 V"},{"key":"c","text":"30 V"},{"key":"d","text":"60 V"}]$j$::jsonb, 'engine:PD.P2.5.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Resistors 6 Ω and 10 Ω are in series across 60 V. What is the voltage across the 6 Ω resistor?$j$ and x.options = $j$[{"key":"a","text":"22.5 V"},{"key":"b","text":"37.5 V"},{"key":"c","text":"30 V"},{"key":"d","text":"60 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$I = 60/(6 + 10) = 3.75 A.
U₁ = IR₁ = 3.75 × 6 = 22.5 V.

Why not the others:
- **B:** That is the voltage across 10 Ω.
- **C:** Share in the ratio of resistances 6 : 10.
- **D:** In series the voltage is shared.

> Series: same current; voltages share in proportion to R.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Resistors 6 Ω and 2 Ω are in series across 12 V. What is the voltage across the 6 Ω resistor?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"12 V"},{"key":"b","text":"9 V"},{"key":"c","text":"6 V"},{"key":"d","text":"3 V"}]$j$::jsonb, 'engine:PD.P2.5.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Resistors 6 Ω and 2 Ω are in series across 12 V. What is the voltage across the 6 Ω resistor?$j$ and x.options = $j$[{"key":"a","text":"12 V"},{"key":"b","text":"9 V"},{"key":"c","text":"6 V"},{"key":"d","text":"3 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$I = 12/(6 + 2) = 1.5 A.
U₁ = IR₁ = 1.5 × 6 = 9 V.

Why not the others:
- **A:** In series the voltage is shared.
- **C:** Share in the ratio of resistances 6 : 2.
- **D:** That is the voltage across 2 Ω.

> Series: same current; voltages share in proportion to R.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Resistors 4 Ω and 6 Ω are in series across 60 V. What is the voltage across the 4 Ω resistor?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"60 V"},{"key":"b","text":"36 V"},{"key":"c","text":"24 V"},{"key":"d","text":"30 V"}]$j$::jsonb, 'engine:PD.P2.5.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Resistors 4 Ω and 6 Ω are in series across 60 V. What is the voltage across the 4 Ω resistor?$j$ and x.options = $j$[{"key":"a","text":"60 V"},{"key":"b","text":"36 V"},{"key":"c","text":"24 V"},{"key":"d","text":"30 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$I = 60/(4 + 6) = 6 A.
U₁ = IR₁ = 6 × 4 = 24 V.

Why not the others:
- **A:** In series the voltage is shared.
- **B:** That is the voltage across 6 Ω.
- **D:** Share in the ratio of resistances 4 : 6.

> Series: same current; voltages share in proportion to R.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Resistors 3 Ω and 2 Ω are in series across 60 V. What is the voltage across the 3 Ω resistor?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"24 V"},{"key":"b","text":"30 V"},{"key":"c","text":"36 V"},{"key":"d","text":"60 V"}]$j$::jsonb, 'engine:PD.P2.5.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Resistors 3 Ω and 2 Ω are in series across 60 V. What is the voltage across the 3 Ω resistor?$j$ and x.options = $j$[{"key":"a","text":"24 V"},{"key":"b","text":"30 V"},{"key":"c","text":"36 V"},{"key":"d","text":"60 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$I = 60/(3 + 2) = 12 A.
U₁ = IR₁ = 12 × 3 = 36 V.

Why not the others:
- **A:** That is the voltage across 2 Ω.
- **B:** Share in the ratio of resistances 3 : 2.
- **D:** In series the voltage is shared.

> Series: same current; voltages share in proportion to R.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.P2.6.t010', pg_temp.tid('csca_phy', 2, 6), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"PD.P2.6.t010","topic":"P2.6","level":2,"vars":{"E":{"set":[3,6,9,12]},"r":{"set":[0.5,1,2]},"R":{"set":[1,2,4,5,10]}},"derived":{"I":"E/(R+r)"},"constraints":["nice(I, 'dec2')"],"variants":[{"stems":["A battery (EMF {E} V, internal resistance {r} Ω) drives a {R} Ω resistor. What is the current?"],"answer":"I","unit":"A","format":"auto","distractors":[{"expr":"E/R","why":"Include the internal resistance: I = E/(R + r)."},{"expr":"E/r","why":"That is the short-circuit current."},{"expr":"E*(R+r)","why":"Divide."}],"solution":["I = E/(R + r) = {E}/({R} + {r}).","= {I} A."]},{"stems":["A battery (EMF {E} V, internal resistance {r} Ω) drives a {R} Ω resistor. What is the terminal voltage?"],"answer":"I*R","unit":"V","format":"auto","distractors":[{"expr":"E","why":"Some voltage is lost inside: U = E − Ir."},{"expr":"I*r","why":"That is the lost voltage."},{"expr":"E+I*r","why":"U = E − Ir."}],"solution":["I = {I} A.","U = IR = {=I*R} V (= E − Ir)."]}],"concept":["Closed circuit: I = E/(R + r); terminal voltage U = E − Ir."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.P2.4.t010', pg_temp.tid('csca_phy', 2, 4), 'template', 1, 'csca', 'en', $j${"kind":"template","id":"PD.P2.4.t010","topic":"P2.4","level":1,"vars":{"k":{"set":[2,3,4]},"R":{"set":[4,8,9,16]}},"variants":[{"stems":["A wire of resistance {R} Ω is stretched uniformly to {k} times its length. What is its new resistance?"],"answer":"R*k^2","unit":"Ω","format":"int","distractors":[{"expr":"R*k","why":"Length × {k} AND area ÷ {k} (volume fixed): × {=k^2}."},{"expr":"R/k","why":"Longer and thinner → more resistance."},{"expr":"R","why":"R = ρL/S changes."}],"solution":["Volume fixed: L × {k}, S ÷ {k}.","R = ρL/S → × {=k^2}: {=R*k^2} Ω."]},{"stems":["A wire of resistance {R} Ω is cut into {k} equal pieces which are then joined in parallel. What is the resistance?"],"answer":"R/k^2","unit":"Ω","format":"auto","distractors":[{"expr":"R/k","why":"Each piece is R/{k}; {k} in parallel divides again by {k}."},{"expr":"R","why":"Parallel lowers the resistance."},{"expr":"R*k","why":"Pieces are shorter, then in parallel."}],"solution":["Each piece: {R}/{k} Ω.","{k} equal in parallel: ({R}/{k})/{k} = {=R/k^2} Ω."]}],"concept":["R = ρL/S."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire of resistance 9 Ω is stretched uniformly to 4 times its length. What is its new resistance?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"9 Ω"},{"key":"b","text":"144 Ω"},{"key":"c","text":"288 Ω"},{"key":"d","text":"36 Ω"}]$j$::jsonb, 'engine:PD.P2.4.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire of resistance 9 Ω is stretched uniformly to 4 times its length. What is its new resistance?$j$ and x.options = $j$[{"key":"a","text":"9 Ω"},{"key":"b","text":"144 Ω"},{"key":"c","text":"288 Ω"},{"key":"d","text":"36 Ω"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Volume fixed: L × 4, S ÷ 4.
R = ρL/S → × 16: 144 Ω.

Why not the others:
- **A:** R = ρL/S changes.
- **C:** A common slip value — recheck each step.
- **D:** Length × 4 AND area ÷ 4 (volume fixed): × 16.

> R = ρL/S.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire of resistance 9 Ω is stretched uniformly to 3 times its length. What is its new resistance?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"81 Ω"},{"key":"b","text":"9 Ω"},{"key":"c","text":"3 Ω"},{"key":"d","text":"27 Ω"}]$j$::jsonb, 'engine:PD.P2.4.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire of resistance 9 Ω is stretched uniformly to 3 times its length. What is its new resistance?$j$ and x.options = $j$[{"key":"a","text":"81 Ω"},{"key":"b","text":"9 Ω"},{"key":"c","text":"3 Ω"},{"key":"d","text":"27 Ω"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Volume fixed: L × 3, S ÷ 3.
R = ρL/S → × 9: 81 Ω.

Why not the others:
- **B:** R = ρL/S changes.
- **C:** Longer and thinner → more resistance.
- **D:** Length × 3 AND area ÷ 3 (volume fixed): × 9.

> R = ρL/S.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire of resistance 4 Ω is cut into 4 equal pieces which are then joined in parallel. What is the resistance?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0.25 Ω"},{"key":"b","text":"4 Ω"},{"key":"c","text":"1 Ω"},{"key":"d","text":"16 Ω"}]$j$::jsonb, 'engine:PD.P2.4.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire of resistance 4 Ω is cut into 4 equal pieces which are then joined in parallel. What is the resistance?$j$ and x.options = $j$[{"key":"a","text":"0.25 Ω"},{"key":"b","text":"4 Ω"},{"key":"c","text":"1 Ω"},{"key":"d","text":"16 Ω"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Each piece: 4/4 Ω.
4 equal in parallel: (4/4)/4 = 0.25 Ω.

Why not the others:
- **B:** Parallel lowers the resistance.
- **C:** Each piece is R/4; 4 in parallel divides again by 4.
- **D:** Pieces are shorter, then in parallel.

> R = ρL/S.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire of resistance 16 Ω is cut into 2 equal pieces which are then joined in parallel. What is the resistance?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"16 Ω"},{"key":"b","text":"4 Ω"},{"key":"c","text":"32 Ω"},{"key":"d","text":"8 Ω"}]$j$::jsonb, 'engine:PD.P2.4.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire of resistance 16 Ω is cut into 2 equal pieces which are then joined in parallel. What is the resistance?$j$ and x.options = $j$[{"key":"a","text":"16 Ω"},{"key":"b","text":"4 Ω"},{"key":"c","text":"32 Ω"},{"key":"d","text":"8 Ω"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Each piece: 16/2 Ω.
2 equal in parallel: (16/2)/2 = 4 Ω.

Why not the others:
- **A:** Parallel lowers the resistance.
- **C:** Pieces are shorter, then in parallel.
- **D:** Each piece is R/2; 2 in parallel divides again by 2.

> R = ρL/S.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire of resistance 16 Ω is stretched uniformly to 4 times its length. What is its new resistance?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"16 Ω"},{"key":"b","text":"64 Ω"},{"key":"c","text":"256 Ω"},{"key":"d","text":"4 Ω"}]$j$::jsonb, 'engine:PD.P2.4.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire of resistance 16 Ω is stretched uniformly to 4 times its length. What is its new resistance?$j$ and x.options = $j$[{"key":"a","text":"16 Ω"},{"key":"b","text":"64 Ω"},{"key":"c","text":"256 Ω"},{"key":"d","text":"4 Ω"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Volume fixed: L × 4, S ÷ 4.
R = ρL/S → × 16: 256 Ω.

Why not the others:
- **A:** R = ρL/S changes.
- **B:** Length × 4 AND area ÷ 4 (volume fixed): × 16.
- **D:** Longer and thinner → more resistance.

> R = ρL/S.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire of resistance 8 Ω is stretched uniformly to 3 times its length. What is its new resistance?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"24 Ω"},{"key":"b","text":"144 Ω"},{"key":"c","text":"72 Ω"},{"key":"d","text":"8 Ω"}]$j$::jsonb, 'engine:PD.P2.4.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire of resistance 8 Ω is stretched uniformly to 3 times its length. What is its new resistance?$j$ and x.options = $j$[{"key":"a","text":"24 Ω"},{"key":"b","text":"144 Ω"},{"key":"c","text":"72 Ω"},{"key":"d","text":"8 Ω"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Volume fixed: L × 3, S ÷ 3.
R = ρL/S → × 9: 72 Ω.

Why not the others:
- **A:** Length × 3 AND area ÷ 3 (volume fixed): × 9.
- **B:** A common slip value — recheck each step.
- **D:** R = ρL/S changes.

> R = ρL/S.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire of resistance 8 Ω is cut into 3 equal pieces which are then joined in parallel. What is the resistance?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"8 Ω"},{"key":"b","text":"$\\frac{8}{3}$ Ω"},{"key":"c","text":"$\\frac{8}{9}$ Ω"},{"key":"d","text":"24 Ω"}]$j$::jsonb, 'engine:PD.P2.4.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire of resistance 8 Ω is cut into 3 equal pieces which are then joined in parallel. What is the resistance?$j$ and x.options = $j$[{"key":"a","text":"8 Ω"},{"key":"b","text":"$\\frac{8}{3}$ Ω"},{"key":"c","text":"$\\frac{8}{9}$ Ω"},{"key":"d","text":"24 Ω"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Each piece: 8/3 Ω.
3 equal in parallel: (8/3)/3 = $\frac{8}{9}$ Ω.

Why not the others:
- **A:** Parallel lowers the resistance.
- **B:** Each piece is R/3; 3 in parallel divides again by 3.
- **D:** Pieces are shorter, then in parallel.

> R = ρL/S.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire of resistance 8 Ω is stretched uniformly to 4 times its length. What is its new resistance?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"128 Ω"},{"key":"b","text":"32 Ω"},{"key":"c","text":"8 Ω"},{"key":"d","text":"2 Ω"}]$j$::jsonb, 'engine:PD.P2.4.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire of resistance 8 Ω is stretched uniformly to 4 times its length. What is its new resistance?$j$ and x.options = $j$[{"key":"a","text":"128 Ω"},{"key":"b","text":"32 Ω"},{"key":"c","text":"8 Ω"},{"key":"d","text":"2 Ω"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Volume fixed: L × 4, S ÷ 4.
R = ρL/S → × 16: 128 Ω.

Why not the others:
- **B:** Length × 4 AND area ÷ 4 (volume fixed): × 16.
- **C:** R = ρL/S changes.
- **D:** Longer and thinner → more resistance.

> R = ρL/S.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire of resistance 16 Ω is stretched uniformly to 3 times its length. What is its new resistance?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"288 Ω"},{"key":"b","text":"144 Ω"},{"key":"c","text":"48 Ω"},{"key":"d","text":"16 Ω"}]$j$::jsonb, 'engine:PD.P2.4.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire of resistance 16 Ω is stretched uniformly to 3 times its length. What is its new resistance?$j$ and x.options = $j$[{"key":"a","text":"288 Ω"},{"key":"b","text":"144 Ω"},{"key":"c","text":"48 Ω"},{"key":"d","text":"16 Ω"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Volume fixed: L × 3, S ÷ 3.
R = ρL/S → × 9: 144 Ω.

Why not the others:
- **A:** A common slip value — recheck each step.
- **C:** Length × 3 AND area ÷ 3 (volume fixed): × 9.
- **D:** R = ρL/S changes.

> R = ρL/S.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire of resistance 4 Ω is cut into 3 equal pieces which are then joined in parallel. What is the resistance?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$\\frac{4}{3}$ Ω"},{"key":"b","text":"12 Ω"},{"key":"c","text":"4 Ω"},{"key":"d","text":"$\\frac{4}{9}$ Ω"}]$j$::jsonb, 'engine:PD.P2.4.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire of resistance 4 Ω is cut into 3 equal pieces which are then joined in parallel. What is the resistance?$j$ and x.options = $j$[{"key":"a","text":"$\\frac{4}{3}$ Ω"},{"key":"b","text":"12 Ω"},{"key":"c","text":"4 Ω"},{"key":"d","text":"$\\frac{4}{9}$ Ω"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Each piece: 4/3 Ω.
3 equal in parallel: (4/3)/3 = $\frac{4}{9}$ Ω.

Why not the others:
- **A:** Each piece is R/3; 3 in parallel divides again by 3.
- **B:** Pieces are shorter, then in parallel.
- **C:** Parallel lowers the resistance.

> R = ρL/S.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire of resistance 4 Ω is cut into 2 equal pieces which are then joined in parallel. What is the resistance?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1 Ω"},{"key":"b","text":"4 Ω"},{"key":"c","text":"2 Ω"},{"key":"d","text":"8 Ω"}]$j$::jsonb, 'engine:PD.P2.4.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire of resistance 4 Ω is cut into 2 equal pieces which are then joined in parallel. What is the resistance?$j$ and x.options = $j$[{"key":"a","text":"1 Ω"},{"key":"b","text":"4 Ω"},{"key":"c","text":"2 Ω"},{"key":"d","text":"8 Ω"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Each piece: 4/2 Ω.
2 equal in parallel: (4/2)/2 = 1 Ω.

Why not the others:
- **B:** Parallel lowers the resistance.
- **C:** Each piece is R/2; 2 in parallel divides again by 2.
- **D:** Pieces are shorter, then in parallel.

> R = ρL/S.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire of resistance 4 Ω is stretched uniformly to 2 times its length. What is its new resistance?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"8 Ω"},{"key":"b","text":"2 Ω"},{"key":"c","text":"16 Ω"},{"key":"d","text":"4 Ω"}]$j$::jsonb, 'engine:PD.P2.4.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire of resistance 4 Ω is stretched uniformly to 2 times its length. What is its new resistance?$j$ and x.options = $j$[{"key":"a","text":"8 Ω"},{"key":"b","text":"2 Ω"},{"key":"c","text":"16 Ω"},{"key":"d","text":"4 Ω"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Volume fixed: L × 2, S ÷ 2.
R = ρL/S → × 4: 16 Ω.

Why not the others:
- **A:** Length × 2 AND area ÷ 2 (volume fixed): × 4.
- **B:** Longer and thinner → more resistance.
- **D:** R = ρL/S changes.

> R = ρL/S.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire of resistance 9 Ω is stretched uniformly to 2 times its length. What is its new resistance?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"72 Ω"},{"key":"b","text":"9 Ω"},{"key":"c","text":"36 Ω"},{"key":"d","text":"18 Ω"}]$j$::jsonb, 'engine:PD.P2.4.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire of resistance 9 Ω is stretched uniformly to 2 times its length. What is its new resistance?$j$ and x.options = $j$[{"key":"a","text":"72 Ω"},{"key":"b","text":"9 Ω"},{"key":"c","text":"36 Ω"},{"key":"d","text":"18 Ω"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Volume fixed: L × 2, S ÷ 2.
R = ρL/S → × 4: 36 Ω.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** R = ρL/S changes.
- **D:** Length × 2 AND area ÷ 2 (volume fixed): × 4.

> R = ρL/S.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire of resistance 4 Ω is stretched uniformly to 3 times its length. What is its new resistance?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"12 Ω"},{"key":"b","text":"72 Ω"},{"key":"c","text":"36 Ω"},{"key":"d","text":"4 Ω"}]$j$::jsonb, 'engine:PD.P2.4.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire of resistance 4 Ω is stretched uniformly to 3 times its length. What is its new resistance?$j$ and x.options = $j$[{"key":"a","text":"12 Ω"},{"key":"b","text":"72 Ω"},{"key":"c","text":"36 Ω"},{"key":"d","text":"4 Ω"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Volume fixed: L × 3, S ÷ 3.
R = ρL/S → × 9: 36 Ω.

Why not the others:
- **A:** Length × 3 AND area ÷ 3 (volume fixed): × 9.
- **B:** A common slip value — recheck each step.
- **D:** R = ρL/S changes.

> R = ρL/S.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire of resistance 16 Ω is cut into 3 equal pieces which are then joined in parallel. What is the resistance?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$\\frac{16}{3}$ Ω"},{"key":"b","text":"16 Ω"},{"key":"c","text":"$\\frac{16}{9}$ Ω"},{"key":"d","text":"48 Ω"}]$j$::jsonb, 'engine:PD.P2.4.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire of resistance 16 Ω is cut into 3 equal pieces which are then joined in parallel. What is the resistance?$j$ and x.options = $j$[{"key":"a","text":"$\\frac{16}{3}$ Ω"},{"key":"b","text":"16 Ω"},{"key":"c","text":"$\\frac{16}{9}$ Ω"},{"key":"d","text":"48 Ω"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Each piece: 16/3 Ω.
3 equal in parallel: (16/3)/3 = $\frac{16}{9}$ Ω.

Why not the others:
- **A:** Each piece is R/3; 3 in parallel divides again by 3.
- **B:** Parallel lowers the resistance.
- **D:** Pieces are shorter, then in parallel.

> R = ρL/S.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire of resistance 4 Ω is stretched uniformly to 4 times its length. What is its new resistance?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"4 Ω"},{"key":"b","text":"16 Ω"},{"key":"c","text":"64 Ω"},{"key":"d","text":"1 Ω"}]$j$::jsonb, 'engine:PD.P2.4.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire of resistance 4 Ω is stretched uniformly to 4 times its length. What is its new resistance?$j$ and x.options = $j$[{"key":"a","text":"4 Ω"},{"key":"b","text":"16 Ω"},{"key":"c","text":"64 Ω"},{"key":"d","text":"1 Ω"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Volume fixed: L × 4, S ÷ 4.
R = ρL/S → × 16: 64 Ω.

Why not the others:
- **A:** R = ρL/S changes.
- **B:** Length × 4 AND area ÷ 4 (volume fixed): × 16.
- **D:** Longer and thinner → more resistance.

> R = ρL/S.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire of resistance 9 Ω is cut into 3 equal pieces which are then joined in parallel. What is the resistance?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"3 Ω"},{"key":"b","text":"27 Ω"},{"key":"c","text":"9 Ω"},{"key":"d","text":"1 Ω"}]$j$::jsonb, 'engine:PD.P2.4.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire of resistance 9 Ω is cut into 3 equal pieces which are then joined in parallel. What is the resistance?$j$ and x.options = $j$[{"key":"a","text":"3 Ω"},{"key":"b","text":"27 Ω"},{"key":"c","text":"9 Ω"},{"key":"d","text":"1 Ω"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Each piece: 9/3 Ω.
3 equal in parallel: (9/3)/3 = 1 Ω.

Why not the others:
- **A:** Each piece is R/3; 3 in parallel divides again by 3.
- **B:** Pieces are shorter, then in parallel.
- **C:** Parallel lowers the resistance.

> R = ρL/S.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire of resistance 16 Ω is cut into 4 equal pieces which are then joined in parallel. What is the resistance?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1 Ω"},{"key":"b","text":"16 Ω"},{"key":"c","text":"64 Ω"},{"key":"d","text":"4 Ω"}]$j$::jsonb, 'engine:PD.P2.4.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire of resistance 16 Ω is cut into 4 equal pieces which are then joined in parallel. What is the resistance?$j$ and x.options = $j$[{"key":"a","text":"1 Ω"},{"key":"b","text":"16 Ω"},{"key":"c","text":"64 Ω"},{"key":"d","text":"4 Ω"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Each piece: 16/4 Ω.
4 equal in parallel: (16/4)/4 = 1 Ω.

Why not the others:
- **B:** Parallel lowers the resistance.
- **C:** Pieces are shorter, then in parallel.
- **D:** Each piece is R/4; 4 in parallel divides again by 4.

> R = ρL/S.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire of resistance 8 Ω is cut into 4 equal pieces which are then joined in parallel. What is the resistance?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2 Ω"},{"key":"b","text":"8 Ω"},{"key":"c","text":"0.5 Ω"},{"key":"d","text":"32 Ω"}]$j$::jsonb, 'engine:PD.P2.4.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire of resistance 8 Ω is cut into 4 equal pieces which are then joined in parallel. What is the resistance?$j$ and x.options = $j$[{"key":"a","text":"2 Ω"},{"key":"b","text":"8 Ω"},{"key":"c","text":"0.5 Ω"},{"key":"d","text":"32 Ω"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Each piece: 8/4 Ω.
4 equal in parallel: (8/4)/4 = 0.5 Ω.

Why not the others:
- **A:** Each piece is R/4; 4 in parallel divides again by 4.
- **B:** Parallel lowers the resistance.
- **D:** Pieces are shorter, then in parallel.

> R = ρL/S.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire of resistance 8 Ω is cut into 2 equal pieces which are then joined in parallel. What is the resistance?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"16 Ω"},{"key":"b","text":"4 Ω"},{"key":"c","text":"2 Ω"},{"key":"d","text":"8 Ω"}]$j$::jsonb, 'engine:PD.P2.4.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire of resistance 8 Ω is cut into 2 equal pieces which are then joined in parallel. What is the resistance?$j$ and x.options = $j$[{"key":"a","text":"16 Ω"},{"key":"b","text":"4 Ω"},{"key":"c","text":"2 Ω"},{"key":"d","text":"8 Ω"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Each piece: 8/2 Ω.
2 equal in parallel: (8/2)/2 = 2 Ω.

Why not the others:
- **A:** Pieces are shorter, then in parallel.
- **B:** Each piece is R/2; 2 in parallel divides again by 2.
- **D:** Parallel lowers the resistance.

> R = ρL/S.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire of resistance 9 Ω is cut into 2 equal pieces which are then joined in parallel. What is the resistance?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2.25 Ω"},{"key":"b","text":"9 Ω"},{"key":"c","text":"18 Ω"},{"key":"d","text":"4.5 Ω"}]$j$::jsonb, 'engine:PD.P2.4.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire of resistance 9 Ω is cut into 2 equal pieces which are then joined in parallel. What is the resistance?$j$ and x.options = $j$[{"key":"a","text":"2.25 Ω"},{"key":"b","text":"9 Ω"},{"key":"c","text":"18 Ω"},{"key":"d","text":"4.5 Ω"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Each piece: 9/2 Ω.
2 equal in parallel: (9/2)/2 = 2.25 Ω.

Why not the others:
- **B:** Parallel lowers the resistance.
- **C:** Pieces are shorter, then in parallel.
- **D:** Each piece is R/2; 2 in parallel divides again by 2.

> R = ρL/S.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire of resistance 8 Ω is stretched uniformly to 2 times its length. What is its new resistance?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"16 Ω"},{"key":"b","text":"8 Ω"},{"key":"c","text":"4 Ω"},{"key":"d","text":"32 Ω"}]$j$::jsonb, 'engine:PD.P2.4.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire of resistance 8 Ω is stretched uniformly to 2 times its length. What is its new resistance?$j$ and x.options = $j$[{"key":"a","text":"16 Ω"},{"key":"b","text":"8 Ω"},{"key":"c","text":"4 Ω"},{"key":"d","text":"32 Ω"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Volume fixed: L × 2, S ÷ 2.
R = ρL/S → × 4: 32 Ω.

Why not the others:
- **A:** Length × 2 AND area ÷ 2 (volume fixed): × 4.
- **B:** R = ρL/S changes.
- **C:** Longer and thinner → more resistance.

> R = ρL/S.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire of resistance 16 Ω is stretched uniformly to 2 times its length. What is its new resistance?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"64 Ω"},{"key":"b","text":"8 Ω"},{"key":"c","text":"16 Ω"},{"key":"d","text":"32 Ω"}]$j$::jsonb, 'engine:PD.P2.4.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire of resistance 16 Ω is stretched uniformly to 2 times its length. What is its new resistance?$j$ and x.options = $j$[{"key":"a","text":"64 Ω"},{"key":"b","text":"8 Ω"},{"key":"c","text":"16 Ω"},{"key":"d","text":"32 Ω"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Volume fixed: L × 2, S ÷ 2.
R = ρL/S → × 4: 64 Ω.

Why not the others:
- **B:** Longer and thinner → more resistance.
- **C:** R = ρL/S changes.
- **D:** Length × 2 AND area ÷ 2 (volume fixed): × 4.

> R = ρL/S.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.P2.8.t010', pg_temp.tid('csca_phy', 2, 8), 'template', 1, 'csca', 'en', $j${"kind":"template","id":"PD.P2.8.t010","topic":"P2.8","level":1,"vars":{"B":{"set":[0.1,0.2,0.5]},"I":{"set":[2,4,5,10]},"L":{"set":[10,20,50]}},"derived":{"F":"B*I*L/100"},"variants":[{"stems":["A wire {L} cm long carries {I} A perpendicular to a {B} T field. What force acts on it?"],"answer":"F","unit":"N","format":"auto","distractors":[{"expr":"B*I*L","why":"Change cm to m."},{"expr":"B*I","why":"F = BIL: include L."},{"expr":"0","why":"The wire is perpendicular: maximum force."}],"solution":["F = BIL = {B} × {I} × {=L/100}.","= {F} N."]},{"stems":["A wire {L} cm long carries {I} A PARALLEL to a {B} T field. What force acts on it?"],"answer":"0","unit":"N","format":"auto","distractors":[{"expr":"F","why":"Parallel to B: sin 0° = 0."},{"expr":"F/2","why":"F = BIL sin θ, θ = 0°."},{"expr":"B*I*L","why":"No force when I ∥ B."}],"solution":["F = BIL sin θ with θ = 0°.","F = 0."]}],"concept":["Ampère force F = BIL sin θ; direction by the left-hand rule."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.P2.9.t010', pg_temp.tid('csca_phy', 2, 9), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"PD.P2.9.t010","topic":"P2.9","level":2,"vars":{"k":{"set":[2,3,4]}},"variants":[{"stems":["A charged particle moves in a circle in a uniform magnetic field. Its speed is multiplied by {k}. Its radius becomes:"],"answer_text":"{k} times as large","distractors":[{"text":"unchanged","why":"r = mv/(qB) ∝ v."},{"text":"{=k^2} times as large","why":"r ∝ v, not v²."},{"text":"1/{k} as large","why":"Faster particles curve less."}],"solution":["qvB = mv²/r → r = mv/(qB).","r ∝ v → × {k}."]},{"stems":["A charged particle moves in a circle in a uniform magnetic field. Its speed is multiplied by {k}. Its period becomes:"],"answer_text":"unchanged","distractors":[{"text":"{k} times as large","why":"T = 2πm/(qB): no v."},{"text":"1/{k} as large","why":"r and v grow together."},{"text":"{=k^2} times as large","why":"T doesn't depend on v."}],"solution":["T = 2πr/v = 2πm/(qB).","Independent of v: unchanged."]}],"concept":["r = mv/(qB); T = 2πm/(qB)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charged particle moves in a circle in a uniform magnetic field. Its speed is multiplied by 4. Its radius becomes:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1/4 as large"},{"key":"b","text":"16 times as large"},{"key":"c","text":"unchanged"},{"key":"d","text":"4 times as large"}]$j$::jsonb, 'engine:PD.P2.9.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 9) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charged particle moves in a circle in a uniform magnetic field. Its speed is multiplied by 4. Its radius becomes:$j$ and x.options = $j$[{"key":"a","text":"1/4 as large"},{"key":"b","text":"16 times as large"},{"key":"c","text":"unchanged"},{"key":"d","text":"4 times as large"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$qvB = mv²/r → r = mv/(qB).
r ∝ v → × 4.

Why not the others:
- **A:** Faster particles curve less.
- **B:** r ∝ v, not v².
- **C:** r = mv/(qB) ∝ v.

> r = mv/(qB); T = 2πm/(qB).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charged particle moves in a circle in a uniform magnetic field. Its speed is multiplied by 2. Its radius becomes:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"4 times as large"},{"key":"b","text":"2 times as large"},{"key":"c","text":"1/2 as large"},{"key":"d","text":"unchanged"}]$j$::jsonb, 'engine:PD.P2.9.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 9) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charged particle moves in a circle in a uniform magnetic field. Its speed is multiplied by 2. Its radius becomes:$j$ and x.options = $j$[{"key":"a","text":"4 times as large"},{"key":"b","text":"2 times as large"},{"key":"c","text":"1/2 as large"},{"key":"d","text":"unchanged"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$qvB = mv²/r → r = mv/(qB).
r ∝ v → × 2.

Why not the others:
- **A:** r ∝ v, not v².
- **C:** Faster particles curve less.
- **D:** r = mv/(qB) ∝ v.

> r = mv/(qB); T = 2πm/(qB).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charged particle moves in a circle in a uniform magnetic field. Its speed is multiplied by 2. Its period becomes:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"4 times as large"},{"key":"b","text":"1/2 as large"},{"key":"c","text":"unchanged"},{"key":"d","text":"2 times as large"}]$j$::jsonb, 'engine:PD.P2.9.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 9) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charged particle moves in a circle in a uniform magnetic field. Its speed is multiplied by 2. Its period becomes:$j$ and x.options = $j$[{"key":"a","text":"4 times as large"},{"key":"b","text":"1/2 as large"},{"key":"c","text":"unchanged"},{"key":"d","text":"2 times as large"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T = 2πr/v = 2πm/(qB).
Independent of v: unchanged.

Why not the others:
- **A:** T doesn't depend on v.
- **B:** r and v grow together.
- **D:** T = 2πm/(qB): no v.

> r = mv/(qB); T = 2πm/(qB).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charged particle moves in a circle in a uniform magnetic field. Its speed is multiplied by 3. Its period becomes:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1/3 as large"},{"key":"b","text":"9 times as large"},{"key":"c","text":"unchanged"},{"key":"d","text":"3 times as large"}]$j$::jsonb, 'engine:PD.P2.9.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 9) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charged particle moves in a circle in a uniform magnetic field. Its speed is multiplied by 3. Its period becomes:$j$ and x.options = $j$[{"key":"a","text":"1/3 as large"},{"key":"b","text":"9 times as large"},{"key":"c","text":"unchanged"},{"key":"d","text":"3 times as large"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T = 2πr/v = 2πm/(qB).
Independent of v: unchanged.

Why not the others:
- **A:** r and v grow together.
- **B:** T doesn't depend on v.
- **D:** T = 2πm/(qB): no v.

> r = mv/(qB); T = 2πm/(qB).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charged particle moves in a circle in a uniform magnetic field. Its speed is multiplied by 4. Its period becomes:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"unchanged"},{"key":"b","text":"1/4 as large"},{"key":"c","text":"16 times as large"},{"key":"d","text":"4 times as large"}]$j$::jsonb, 'engine:PD.P2.9.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 9) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charged particle moves in a circle in a uniform magnetic field. Its speed is multiplied by 4. Its period becomes:$j$ and x.options = $j$[{"key":"a","text":"unchanged"},{"key":"b","text":"1/4 as large"},{"key":"c","text":"16 times as large"},{"key":"d","text":"4 times as large"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T = 2πr/v = 2πm/(qB).
Independent of v: unchanged.

Why not the others:
- **B:** r and v grow together.
- **C:** T doesn't depend on v.
- **D:** T = 2πm/(qB): no v.

> r = mv/(qB); T = 2πm/(qB).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charged particle moves in a circle in a uniform magnetic field. Its speed is multiplied by 3. Its radius becomes:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"3 times as large"},{"key":"b","text":"1/3 as large"},{"key":"c","text":"9 times as large"},{"key":"d","text":"unchanged"}]$j$::jsonb, 'engine:PD.P2.9.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 9) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charged particle moves in a circle in a uniform magnetic field. Its speed is multiplied by 3. Its radius becomes:$j$ and x.options = $j$[{"key":"a","text":"3 times as large"},{"key":"b","text":"1/3 as large"},{"key":"c","text":"9 times as large"},{"key":"d","text":"unchanged"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$qvB = mv²/r → r = mv/(qB).
r ∝ v → × 3.

Why not the others:
- **B:** Faster particles curve less.
- **C:** r ∝ v, not v².
- **D:** r = mv/(qB) ∝ v.

> r = mv/(qB); T = 2πm/(qB).$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.P2.7.p010', pg_temp.tid('csca_phy', 2, 7), 'statement_pool', 2, 'csca', 'en', $j${"kind":"statement_pool","id":"PD.P2.7.p010","topic":"P2.7","level":2,"stems":{"pick_true":["Which statement about magnetic fields is correct?"],"pick_false":["Which statement about magnetic fields is NOT correct?"]},"true":[{"text":"Magnetic field lines are closed loops.","why":"No magnetic monopoles."},{"text":"A current-carrying wire produces a magnetic field around it.","why":"Oersted."},{"text":"Outside a magnet, field lines go from N to S.","why":"Inside, S to N."},{"text":"The Lorentz force does no work on a moving charge.","why":"F ⊥ v."}],"false":[{"text":"A magnetic field exerts a force on a stationary charge.","why":"Only on moving charges."},{"text":"Magnetic field lines start at N and end at S.","why":"They are closed loops."},{"text":"The Lorentz force changes a particle's speed.","why":"It only changes direction."},{"text":"A current parallel to B feels the maximum force.","why":"Parallel: zero force."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.P2.10.t010', pg_temp.tid('csca_phy', 2, 10), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"PD.P2.10.t010","topic":"P2.10","level":2,"vars":{"n":{"set":[10,50,100,200]},"d":{"set":[0.02,0.04,0.1,0.2]},"t":{"set":[0.1,0.2,0.5]}},"derived":{"E":"n*d/t"},"constraints":["nice(E, 'dec1')"],"variants":[{"stems":["The flux through a {n}-turn coil changes by {d} Wb in {t} s. What is the average induced EMF?"],"answer":"E","unit":"V","format":"auto","distractors":[{"expr":"d/t","why":"Multiply by the number of turns."},{"expr":"n*d*t","why":"E = nΔΦ/Δt: divide by time."},{"expr":"n*d","why":"Divide by Δt = {t} s."}],"solution":["E = nΔΦ/Δt = {n} × {d}/{t}.","= {E} V."]}],"concept":["Faraday: E = nΔΦ/Δt."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The flux through a 100-turn coil changes by 0.04 Wb in 0.5 s. What is the average induced EMF?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2 V"},{"key":"b","text":"8 V"},{"key":"c","text":"4 V"},{"key":"d","text":"0.08 V"}]$j$::jsonb, 'engine:PD.P2.10.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The flux through a 100-turn coil changes by 0.04 Wb in 0.5 s. What is the average induced EMF?$j$ and x.options = $j$[{"key":"a","text":"2 V"},{"key":"b","text":"8 V"},{"key":"c","text":"4 V"},{"key":"d","text":"0.08 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E = nΔΦ/Δt = 100 × 0.04/0.5.
= 8 V.

Why not the others:
- **A:** E = nΔΦ/Δt: divide by time.
- **C:** Divide by Δt = 0.5 s.
- **D:** Multiply by the number of turns.

> Faraday: E = nΔΦ/Δt.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The flux through a 50-turn coil changes by 0.02 Wb in 0.5 s. What is the average induced EMF?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2 V"},{"key":"b","text":"1 V"},{"key":"c","text":"0.5 V"},{"key":"d","text":"0.04 V"}]$j$::jsonb, 'engine:PD.P2.10.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The flux through a 50-turn coil changes by 0.02 Wb in 0.5 s. What is the average induced EMF?$j$ and x.options = $j$[{"key":"a","text":"2 V"},{"key":"b","text":"1 V"},{"key":"c","text":"0.5 V"},{"key":"d","text":"0.04 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E = nΔΦ/Δt = 50 × 0.02/0.5.
= 2 V.

Why not the others:
- **B:** Divide by Δt = 0.5 s.
- **C:** E = nΔΦ/Δt: divide by time.
- **D:** Multiply by the number of turns.

> Faraday: E = nΔΦ/Δt.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The flux through a 50-turn coil changes by 0.2 Wb in 0.5 s. What is the average induced EMF?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"10 V"},{"key":"b","text":"5 V"},{"key":"c","text":"0.4 V"},{"key":"d","text":"20 V"}]$j$::jsonb, 'engine:PD.P2.10.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The flux through a 50-turn coil changes by 0.2 Wb in 0.5 s. What is the average induced EMF?$j$ and x.options = $j$[{"key":"a","text":"10 V"},{"key":"b","text":"5 V"},{"key":"c","text":"0.4 V"},{"key":"d","text":"20 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E = nΔΦ/Δt = 50 × 0.2/0.5.
= 20 V.

Why not the others:
- **A:** Divide by Δt = 0.5 s.
- **B:** E = nΔΦ/Δt: divide by time.
- **C:** Multiply by the number of turns.

> Faraday: E = nΔΦ/Δt.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The flux through a 10-turn coil changes by 0.2 Wb in 0.1 s. What is the average induced EMF?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2 V"},{"key":"b","text":"40 V"},{"key":"c","text":"20 V"},{"key":"d","text":"0.2 V"}]$j$::jsonb, 'engine:PD.P2.10.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The flux through a 10-turn coil changes by 0.2 Wb in 0.1 s. What is the average induced EMF?$j$ and x.options = $j$[{"key":"a","text":"2 V"},{"key":"b","text":"40 V"},{"key":"c","text":"20 V"},{"key":"d","text":"0.2 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E = nΔΦ/Δt = 10 × 0.2/0.1.
= 20 V.

Why not the others:
- **A:** Multiply by the number of turns.
- **B:** A common slip value — recheck each step.
- **D:** E = nΔΦ/Δt: divide by time.

> Faraday: E = nΔΦ/Δt.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The flux through a 200-turn coil changes by 0.02 Wb in 0.2 s. What is the average induced EMF?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.1 V"},{"key":"b","text":"0.8 V"},{"key":"c","text":"20 V"},{"key":"d","text":"4 V"}]$j$::jsonb, 'engine:PD.P2.10.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The flux through a 200-turn coil changes by 0.02 Wb in 0.2 s. What is the average induced EMF?$j$ and x.options = $j$[{"key":"a","text":"0.1 V"},{"key":"b","text":"0.8 V"},{"key":"c","text":"20 V"},{"key":"d","text":"4 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E = nΔΦ/Δt = 200 × 0.02/0.2.
= 20 V.

Why not the others:
- **A:** Multiply by the number of turns.
- **B:** E = nΔΦ/Δt: divide by time.
- **D:** Divide by Δt = 0.2 s.

> Faraday: E = nΔΦ/Δt.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The flux through a 50-turn coil changes by 0.04 Wb in 0.2 s. What is the average induced EMF?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.2 V"},{"key":"b","text":"0.4 V"},{"key":"c","text":"2 V"},{"key":"d","text":"10 V"}]$j$::jsonb, 'engine:PD.P2.10.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The flux through a 50-turn coil changes by 0.04 Wb in 0.2 s. What is the average induced EMF?$j$ and x.options = $j$[{"key":"a","text":"0.2 V"},{"key":"b","text":"0.4 V"},{"key":"c","text":"2 V"},{"key":"d","text":"10 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E = nΔΦ/Δt = 50 × 0.04/0.2.
= 10 V.

Why not the others:
- **A:** Multiply by the number of turns.
- **B:** E = nΔΦ/Δt: divide by time.
- **C:** Divide by Δt = 0.2 s.

> Faraday: E = nΔΦ/Δt.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The flux through a 200-turn coil changes by 0.02 Wb in 0.1 s. What is the average induced EMF?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.4 V"},{"key":"b","text":"40 V"},{"key":"c","text":"0.2 V"},{"key":"d","text":"4 V"}]$j$::jsonb, 'engine:PD.P2.10.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The flux through a 200-turn coil changes by 0.02 Wb in 0.1 s. What is the average induced EMF?$j$ and x.options = $j$[{"key":"a","text":"0.4 V"},{"key":"b","text":"40 V"},{"key":"c","text":"0.2 V"},{"key":"d","text":"4 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E = nΔΦ/Δt = 200 × 0.02/0.1.
= 40 V.

Why not the others:
- **A:** E = nΔΦ/Δt: divide by time.
- **C:** Multiply by the number of turns.
- **D:** Divide by Δt = 0.1 s.

> Faraday: E = nΔΦ/Δt.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The flux through a 50-turn coil changes by 0.1 Wb in 0.2 s. What is the average induced EMF?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.5 V"},{"key":"b","text":"5 V"},{"key":"c","text":"25 V"},{"key":"d","text":"1 V"}]$j$::jsonb, 'engine:PD.P2.10.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The flux through a 50-turn coil changes by 0.1 Wb in 0.2 s. What is the average induced EMF?$j$ and x.options = $j$[{"key":"a","text":"0.5 V"},{"key":"b","text":"5 V"},{"key":"c","text":"25 V"},{"key":"d","text":"1 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E = nΔΦ/Δt = 50 × 0.1/0.2.
= 25 V.

Why not the others:
- **A:** Multiply by the number of turns.
- **B:** Divide by Δt = 0.2 s.
- **D:** E = nΔΦ/Δt: divide by time.

> Faraday: E = nΔΦ/Δt.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The flux through a 10-turn coil changes by 0.04 Wb in 0.1 s. What is the average induced EMF?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.04 V"},{"key":"b","text":"4 V"},{"key":"c","text":"0.4 V"},{"key":"d","text":"8 V"}]$j$::jsonb, 'engine:PD.P2.10.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The flux through a 10-turn coil changes by 0.04 Wb in 0.1 s. What is the average induced EMF?$j$ and x.options = $j$[{"key":"a","text":"0.04 V"},{"key":"b","text":"4 V"},{"key":"c","text":"0.4 V"},{"key":"d","text":"8 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E = nΔΦ/Δt = 10 × 0.04/0.1.
= 4 V.

Why not the others:
- **A:** E = nΔΦ/Δt: divide by time.
- **C:** Multiply by the number of turns.
- **D:** A common slip value — recheck each step.

> Faraday: E = nΔΦ/Δt.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The flux through a 50-turn coil changes by 0.02 Wb in 0.1 s. What is the average induced EMF?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1 V"},{"key":"b","text":"0.1 V"},{"key":"c","text":"10 V"},{"key":"d","text":"0.2 V"}]$j$::jsonb, 'engine:PD.P2.10.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The flux through a 50-turn coil changes by 0.02 Wb in 0.1 s. What is the average induced EMF?$j$ and x.options = $j$[{"key":"a","text":"1 V"},{"key":"b","text":"0.1 V"},{"key":"c","text":"10 V"},{"key":"d","text":"0.2 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E = nΔΦ/Δt = 50 × 0.02/0.1.
= 10 V.

Why not the others:
- **A:** Divide by Δt = 0.1 s.
- **B:** E = nΔΦ/Δt: divide by time.
- **D:** Multiply by the number of turns.

> Faraday: E = nΔΦ/Δt.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The flux through a 50-turn coil changes by 0.02 Wb in 0.2 s. What is the average induced EMF?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1 V"},{"key":"b","text":"0.2 V"},{"key":"c","text":"0.1 V"},{"key":"d","text":"5 V"}]$j$::jsonb, 'engine:PD.P2.10.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The flux through a 50-turn coil changes by 0.02 Wb in 0.2 s. What is the average induced EMF?$j$ and x.options = $j$[{"key":"a","text":"1 V"},{"key":"b","text":"0.2 V"},{"key":"c","text":"0.1 V"},{"key":"d","text":"5 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E = nΔΦ/Δt = 50 × 0.02/0.2.
= 5 V.

Why not the others:
- **A:** Divide by Δt = 0.2 s.
- **B:** E = nΔΦ/Δt: divide by time.
- **C:** Multiply by the number of turns.

> Faraday: E = nΔΦ/Δt.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The flux through a 200-turn coil changes by 0.2 Wb in 0.2 s. What is the average induced EMF?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"40 V"},{"key":"b","text":"8 V"},{"key":"c","text":"1 V"},{"key":"d","text":"200 V"}]$j$::jsonb, 'engine:PD.P2.10.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The flux through a 200-turn coil changes by 0.2 Wb in 0.2 s. What is the average induced EMF?$j$ and x.options = $j$[{"key":"a","text":"40 V"},{"key":"b","text":"8 V"},{"key":"c","text":"1 V"},{"key":"d","text":"200 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E = nΔΦ/Δt = 200 × 0.2/0.2.
= 200 V.

Why not the others:
- **A:** Divide by Δt = 0.2 s.
- **B:** E = nΔΦ/Δt: divide by time.
- **C:** Multiply by the number of turns.

> Faraday: E = nΔΦ/Δt.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.P2.10.t011', pg_temp.tid('csca_phy', 2, 10), 'template', 1, 'csca', 'en', $j${"kind":"template","id":"PD.P2.10.t011","topic":"P2.10","level":1,"vars":{"B":{"set":[0.2,0.5,1]},"L":{"set":[0.2,0.4,0.5]},"v":{"set":[2,4,5,10]}},"derived":{"E":"B*L*v"},"variants":[{"stems":["A rod {L} m long moves at {v} m/s perpendicular to a {B} T field. What EMF is induced across it?"],"answer":"E","unit":"V","format":"auto","distractors":[{"expr":"B*v","why":"E = BLv: include L."},{"expr":"B*L/v","why":"Multiply by v."},{"expr":"B*L*v*v/2","why":"E = BLv."}],"solution":["E = BLv = {B} × {L} × {v}.","= {E} V."]}],"concept":["Moving conductor: E = BLv."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.P2.11.q010', pg_temp.tid('csca_phy', 2, 11), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"PD.P2.11.q010","topic":"P2.11","level":2,"stems":["A bar magnet's N pole is pushed into a coil. Seen from the magnet side, the induced current in the coil flows:"],"options":["anticlockwise (the coil's near face becomes N)","clockwise (the coil's near face becomes S)","no current flows","it alternates"],"answer":0,"why_wrong":{"1":"That would attract the magnet (no opposition).","2":"The flux is changing.","3":"Flux increases steadily."},"explanation":["Lenz: the coil opposes the approach → near face N → anticlockwise seen from that side."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A bar magnet's N pole is pushed into a coil. Seen from the magnet side, the induced current in the coil flows:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"clockwise (the coil's near face becomes S)"},{"key":"b","text":"no current flows"},{"key":"c","text":"anticlockwise (the coil's near face becomes N)"},{"key":"d","text":"it alternates"}]$j$::jsonb, 'engine:PD.P2.11.q010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 11) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A bar magnet's N pole is pushed into a coil. Seen from the magnet side, the induced current in the coil flows:$j$ and x.options = $j$[{"key":"a","text":"clockwise (the coil's near face becomes S)"},{"key":"b","text":"no current flows"},{"key":"c","text":"anticlockwise (the coil's near face becomes N)"},{"key":"d","text":"it alternates"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Lenz: the coil opposes the approach → near face N → anticlockwise seen from that side.

Why not the others:
- **A:** That would attract the magnet (no opposition).
- **B:** The flux is changing.
- **D:** Flux increases steadily.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.P3.2.t010', pg_temp.tid('csca_phy', 3, 2), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"PD.P3.2.t010","topic":"P3.2","level":2,"vars":{"t1":{"set":[27,127,227]},"k":{"set":[2,3]}},"derived":{"T1":"t1+273","T2":"(t1+273)*k","t2":"(t1+273)*k-273"},"variants":[{"stems":["A sealed rigid container of gas is at {t1} °C. To what temperature (°C) must it be heated to make the pressure {k} times as large?"],"answer":"t2","unit":"°C","format":"int","distractors":[{"expr":"t1*k","why":"Use kelvin: T = t + 273."},{"expr":"T2","why":"That is in K; convert back to °C."},{"expr":"t1+273*k","why":"T₂ = {k} × {T1} K."}],"solution":["P ∝ T (kelvin): T₂ = {k} × {T1} = {T2} K.","t₂ = {T2} − 273 = {t2} °C."]}],"concept":["Gas laws use kelvin."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.P3.3.t010', pg_temp.tid('csca_phy', 3, 3), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"PD.P3.3.t010","topic":"P3.3","level":2,"vars":{"Q":{"set":[200,300,500,800]},"W":{"set":[100,150,200,300]}},"constraints":["Q != W"],"variants":[{"stems":["A gas absorbs {Q} J of heat and does {W} J of work on its surroundings. What is the change in its internal energy?"],"answer":"Q-W","unit":"J","format":"int","distractors":[{"expr":"Q+W","why":"Work done BY the gas is energy out: ΔU = Q − W."},{"expr":"W-Q","why":"Heat in adds, work out subtracts."},{"expr":"Q","why":"Subtract the work done by the gas."}],"solution":["ΔU = Q − W_by gas.","= {Q} − {W} = {=Q-W} J."]},{"stems":["{W} J of work is done ON a gas while it releases {Q} J of heat. What is the change in its internal energy?"],"answer":"W-Q","unit":"J","format":"int","distractors":[{"expr":"W+Q","why":"Heat released is energy OUT."},{"expr":"Q-W","why":"Work on the gas adds; heat out subtracts."},{"expr":"-W-Q","why":"Work done ON the gas is positive."}],"solution":["ΔU = W_on + Q_in = {W} + (−{Q}).","= {=W-Q} J."]}],"concept":["ΔU = Q + W (W done on the gas)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$150 J of work is done ON a gas while it releases 800 J of heat. What is the change in its internal energy?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"950 J"},{"key":"b","text":"650 J"},{"key":"c","text":"−650 J"},{"key":"d","text":"−950 J"}]$j$::jsonb, 'engine:PD.P3.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$150 J of work is done ON a gas while it releases 800 J of heat. What is the change in its internal energy?$j$ and x.options = $j$[{"key":"a","text":"950 J"},{"key":"b","text":"650 J"},{"key":"c","text":"−650 J"},{"key":"d","text":"−950 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ΔU = W_on + Q_in = 150 + (−800).
= −650 J.

Why not the others:
- **A:** Heat released is energy OUT.
- **B:** Work on the gas adds; heat out subtracts.
- **D:** Work done ON the gas is positive.

> ΔU = Q + W (W done on the gas).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$300 J of work is done ON a gas while it releases 200 J of heat. What is the change in its internal energy?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−500 J"},{"key":"b","text":"−100 J"},{"key":"c","text":"500 J"},{"key":"d","text":"100 J"}]$j$::jsonb, 'engine:PD.P3.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$300 J of work is done ON a gas while it releases 200 J of heat. What is the change in its internal energy?$j$ and x.options = $j$[{"key":"a","text":"−500 J"},{"key":"b","text":"−100 J"},{"key":"c","text":"500 J"},{"key":"d","text":"100 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ΔU = W_on + Q_in = 300 + (−200).
= 100 J.

Why not the others:
- **A:** Work done ON the gas is positive.
- **B:** Work on the gas adds; heat out subtracts.
- **C:** Heat released is energy OUT.

> ΔU = Q + W (W done on the gas).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A gas absorbs 200 J of heat and does 300 J of work on its surroundings. What is the change in its internal energy?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"500 J"},{"key":"b","text":"−100 J"},{"key":"c","text":"200 J"},{"key":"d","text":"100 J"}]$j$::jsonb, 'engine:PD.P3.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A gas absorbs 200 J of heat and does 300 J of work on its surroundings. What is the change in its internal energy?$j$ and x.options = $j$[{"key":"a","text":"500 J"},{"key":"b","text":"−100 J"},{"key":"c","text":"200 J"},{"key":"d","text":"100 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ΔU = Q − W_by gas.
= 200 − 300 = −100 J.

Why not the others:
- **A:** Work done BY the gas is energy out: ΔU = Q − W.
- **C:** Subtract the work done by the gas.
- **D:** Heat in adds, work out subtracts.

> ΔU = Q + W (W done on the gas).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A gas absorbs 200 J of heat and does 150 J of work on its surroundings. What is the change in its internal energy?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"50 J"},{"key":"b","text":"350 J"},{"key":"c","text":"200 J"},{"key":"d","text":"−50 J"}]$j$::jsonb, 'engine:PD.P3.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A gas absorbs 200 J of heat and does 150 J of work on its surroundings. What is the change in its internal energy?$j$ and x.options = $j$[{"key":"a","text":"50 J"},{"key":"b","text":"350 J"},{"key":"c","text":"200 J"},{"key":"d","text":"−50 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ΔU = Q − W_by gas.
= 200 − 150 = 50 J.

Why not the others:
- **B:** Work done BY the gas is energy out: ΔU = Q − W.
- **C:** Subtract the work done by the gas.
- **D:** Heat in adds, work out subtracts.

> ΔU = Q + W (W done on the gas).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A gas absorbs 500 J of heat and does 150 J of work on its surroundings. What is the change in its internal energy?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"650 J"},{"key":"b","text":"500 J"},{"key":"c","text":"350 J"},{"key":"d","text":"−350 J"}]$j$::jsonb, 'engine:PD.P3.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A gas absorbs 500 J of heat and does 150 J of work on its surroundings. What is the change in its internal energy?$j$ and x.options = $j$[{"key":"a","text":"650 J"},{"key":"b","text":"500 J"},{"key":"c","text":"350 J"},{"key":"d","text":"−350 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ΔU = Q − W_by gas.
= 500 − 150 = 350 J.

Why not the others:
- **A:** Work done BY the gas is energy out: ΔU = Q − W.
- **B:** Subtract the work done by the gas.
- **D:** Heat in adds, work out subtracts.

> ΔU = Q + W (W done on the gas).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 J of work is done ON a gas while it releases 800 J of heat. What is the change in its internal energy?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−1000 J"},{"key":"b","text":"1000 J"},{"key":"c","text":"600 J"},{"key":"d","text":"−600 J"}]$j$::jsonb, 'engine:PD.P3.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$200 J of work is done ON a gas while it releases 800 J of heat. What is the change in its internal energy?$j$ and x.options = $j$[{"key":"a","text":"−1000 J"},{"key":"b","text":"1000 J"},{"key":"c","text":"600 J"},{"key":"d","text":"−600 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ΔU = W_on + Q_in = 200 + (−800).
= −600 J.

Why not the others:
- **A:** Work done ON the gas is positive.
- **B:** Heat released is energy OUT.
- **C:** Work on the gas adds; heat out subtracts.

> ΔU = Q + W (W done on the gas).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A gas absorbs 800 J of heat and does 150 J of work on its surroundings. What is the change in its internal energy?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"800 J"},{"key":"b","text":"−650 J"},{"key":"c","text":"650 J"},{"key":"d","text":"950 J"}]$j$::jsonb, 'engine:PD.P3.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A gas absorbs 800 J of heat and does 150 J of work on its surroundings. What is the change in its internal energy?$j$ and x.options = $j$[{"key":"a","text":"800 J"},{"key":"b","text":"−650 J"},{"key":"c","text":"650 J"},{"key":"d","text":"950 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ΔU = Q − W_by gas.
= 800 − 150 = 650 J.

Why not the others:
- **A:** Subtract the work done by the gas.
- **B:** Heat in adds, work out subtracts.
- **D:** Work done BY the gas is energy out: ΔU = Q − W.

> ΔU = Q + W (W done on the gas).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 J of work is done ON a gas while it releases 200 J of heat. What is the change in its internal energy?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"100 J"},{"key":"b","text":"300 J"},{"key":"c","text":"−100 J"},{"key":"d","text":"−300 J"}]$j$::jsonb, 'engine:PD.P3.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$100 J of work is done ON a gas while it releases 200 J of heat. What is the change in its internal energy?$j$ and x.options = $j$[{"key":"a","text":"100 J"},{"key":"b","text":"300 J"},{"key":"c","text":"−100 J"},{"key":"d","text":"−300 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ΔU = W_on + Q_in = 100 + (−200).
= −100 J.

Why not the others:
- **A:** Work on the gas adds; heat out subtracts.
- **B:** Heat released is energy OUT.
- **D:** Work done ON the gas is positive.

> ΔU = Q + W (W done on the gas).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A gas absorbs 500 J of heat and does 300 J of work on its surroundings. What is the change in its internal energy?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−200 J"},{"key":"b","text":"500 J"},{"key":"c","text":"200 J"},{"key":"d","text":"800 J"}]$j$::jsonb, 'engine:PD.P3.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A gas absorbs 500 J of heat and does 300 J of work on its surroundings. What is the change in its internal energy?$j$ and x.options = $j$[{"key":"a","text":"−200 J"},{"key":"b","text":"500 J"},{"key":"c","text":"200 J"},{"key":"d","text":"800 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ΔU = Q − W_by gas.
= 500 − 300 = 200 J.

Why not the others:
- **A:** Heat in adds, work out subtracts.
- **B:** Subtract the work done by the gas.
- **D:** Work done BY the gas is energy out: ΔU = Q − W.

> ΔU = Q + W (W done on the gas).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A gas absorbs 500 J of heat and does 200 J of work on its surroundings. What is the change in its internal energy?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"700 J"},{"key":"b","text":"300 J"},{"key":"c","text":"−300 J"},{"key":"d","text":"500 J"}]$j$::jsonb, 'engine:PD.P3.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A gas absorbs 500 J of heat and does 200 J of work on its surroundings. What is the change in its internal energy?$j$ and x.options = $j$[{"key":"a","text":"700 J"},{"key":"b","text":"300 J"},{"key":"c","text":"−300 J"},{"key":"d","text":"500 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ΔU = Q − W_by gas.
= 500 − 200 = 300 J.

Why not the others:
- **A:** Work done BY the gas is energy out: ΔU = Q − W.
- **C:** Heat in adds, work out subtracts.
- **D:** Subtract the work done by the gas.

> ΔU = Q + W (W done on the gas).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$150 J of work is done ON a gas while it releases 300 J of heat. What is the change in its internal energy?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"450 J"},{"key":"b","text":"−150 J"},{"key":"c","text":"−450 J"},{"key":"d","text":"150 J"}]$j$::jsonb, 'engine:PD.P3.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$150 J of work is done ON a gas while it releases 300 J of heat. What is the change in its internal energy?$j$ and x.options = $j$[{"key":"a","text":"450 J"},{"key":"b","text":"−150 J"},{"key":"c","text":"−450 J"},{"key":"d","text":"150 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ΔU = W_on + Q_in = 150 + (−300).
= −150 J.

Why not the others:
- **A:** Heat released is energy OUT.
- **C:** Work done ON the gas is positive.
- **D:** Work on the gas adds; heat out subtracts.

> ΔU = Q + W (W done on the gas).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A gas absorbs 300 J of heat and does 150 J of work on its surroundings. What is the change in its internal energy?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"150 J"},{"key":"b","text":"−150 J"},{"key":"c","text":"300 J"},{"key":"d","text":"450 J"}]$j$::jsonb, 'engine:PD.P3.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A gas absorbs 300 J of heat and does 150 J of work on its surroundings. What is the change in its internal energy?$j$ and x.options = $j$[{"key":"a","text":"150 J"},{"key":"b","text":"−150 J"},{"key":"c","text":"300 J"},{"key":"d","text":"450 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ΔU = Q − W_by gas.
= 300 − 150 = 150 J.

Why not the others:
- **B:** Heat in adds, work out subtracts.
- **C:** Subtract the work done by the gas.
- **D:** Work done BY the gas is energy out: ΔU = Q − W.

> ΔU = Q + W (W done on the gas).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 J of work is done ON a gas while it releases 800 J of heat. What is the change in its internal energy?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−900 J"},{"key":"b","text":"700 J"},{"key":"c","text":"900 J"},{"key":"d","text":"−700 J"}]$j$::jsonb, 'engine:PD.P3.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$100 J of work is done ON a gas while it releases 800 J of heat. What is the change in its internal energy?$j$ and x.options = $j$[{"key":"a","text":"−900 J"},{"key":"b","text":"700 J"},{"key":"c","text":"900 J"},{"key":"d","text":"−700 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ΔU = W_on + Q_in = 100 + (−800).
= −700 J.

Why not the others:
- **A:** Work done ON the gas is positive.
- **B:** Work on the gas adds; heat out subtracts.
- **C:** Heat released is energy OUT.

> ΔU = Q + W (W done on the gas).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 J of work is done ON a gas while it releases 500 J of heat. What is the change in its internal energy?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−600 J"},{"key":"b","text":"−400 J"},{"key":"c","text":"400 J"},{"key":"d","text":"600 J"}]$j$::jsonb, 'engine:PD.P3.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$100 J of work is done ON a gas while it releases 500 J of heat. What is the change in its internal energy?$j$ and x.options = $j$[{"key":"a","text":"−600 J"},{"key":"b","text":"−400 J"},{"key":"c","text":"400 J"},{"key":"d","text":"600 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ΔU = W_on + Q_in = 100 + (−500).
= −400 J.

Why not the others:
- **A:** Work done ON the gas is positive.
- **C:** Work on the gas adds; heat out subtracts.
- **D:** Heat released is energy OUT.

> ΔU = Q + W (W done on the gas).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A gas absorbs 800 J of heat and does 300 J of work on its surroundings. What is the change in its internal energy?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−500 J"},{"key":"b","text":"1100 J"},{"key":"c","text":"800 J"},{"key":"d","text":"500 J"}]$j$::jsonb, 'engine:PD.P3.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A gas absorbs 800 J of heat and does 300 J of work on its surroundings. What is the change in its internal energy?$j$ and x.options = $j$[{"key":"a","text":"−500 J"},{"key":"b","text":"1100 J"},{"key":"c","text":"800 J"},{"key":"d","text":"500 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ΔU = Q − W_by gas.
= 800 − 300 = 500 J.

Why not the others:
- **A:** Heat in adds, work out subtracts.
- **B:** Work done BY the gas is energy out: ΔU = Q − W.
- **C:** Subtract the work done by the gas.

> ΔU = Q + W (W done on the gas).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A gas absorbs 800 J of heat and does 100 J of work on its surroundings. What is the change in its internal energy?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−700 J"},{"key":"b","text":"800 J"},{"key":"c","text":"900 J"},{"key":"d","text":"700 J"}]$j$::jsonb, 'engine:PD.P3.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A gas absorbs 800 J of heat and does 100 J of work on its surroundings. What is the change in its internal energy?$j$ and x.options = $j$[{"key":"a","text":"−700 J"},{"key":"b","text":"800 J"},{"key":"c","text":"900 J"},{"key":"d","text":"700 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ΔU = Q − W_by gas.
= 800 − 100 = 700 J.

Why not the others:
- **A:** Heat in adds, work out subtracts.
- **B:** Subtract the work done by the gas.
- **C:** Work done BY the gas is energy out: ΔU = Q − W.

> ΔU = Q + W (W done on the gas).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$300 J of work is done ON a gas while it releases 500 J of heat. What is the change in its internal energy?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−200 J"},{"key":"b","text":"−800 J"},{"key":"c","text":"200 J"},{"key":"d","text":"800 J"}]$j$::jsonb, 'engine:PD.P3.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$300 J of work is done ON a gas while it releases 500 J of heat. What is the change in its internal energy?$j$ and x.options = $j$[{"key":"a","text":"−200 J"},{"key":"b","text":"−800 J"},{"key":"c","text":"200 J"},{"key":"d","text":"800 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ΔU = W_on + Q_in = 300 + (−500).
= −200 J.

Why not the others:
- **B:** Work done ON the gas is positive.
- **C:** Work on the gas adds; heat out subtracts.
- **D:** Heat released is energy OUT.

> ΔU = Q + W (W done on the gas).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 J of work is done ON a gas while it releases 300 J of heat. What is the change in its internal energy?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"500 J"},{"key":"b","text":"100 J"},{"key":"c","text":"−500 J"},{"key":"d","text":"−100 J"}]$j$::jsonb, 'engine:PD.P3.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$200 J of work is done ON a gas while it releases 300 J of heat. What is the change in its internal energy?$j$ and x.options = $j$[{"key":"a","text":"500 J"},{"key":"b","text":"100 J"},{"key":"c","text":"−500 J"},{"key":"d","text":"−100 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ΔU = W_on + Q_in = 200 + (−300).
= −100 J.

Why not the others:
- **A:** Heat released is energy OUT.
- **B:** Work on the gas adds; heat out subtracts.
- **C:** Work done ON the gas is positive.

> ΔU = Q + W (W done on the gas).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A gas absorbs 200 J of heat and does 100 J of work on its surroundings. What is the change in its internal energy?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"300 J"},{"key":"b","text":"−100 J"},{"key":"c","text":"200 J"},{"key":"d","text":"100 J"}]$j$::jsonb, 'engine:PD.P3.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A gas absorbs 200 J of heat and does 100 J of work on its surroundings. What is the change in its internal energy?$j$ and x.options = $j$[{"key":"a","text":"300 J"},{"key":"b","text":"−100 J"},{"key":"c","text":"200 J"},{"key":"d","text":"100 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ΔU = Q − W_by gas.
= 200 − 100 = 100 J.

Why not the others:
- **A:** Work done BY the gas is energy out: ΔU = Q − W.
- **B:** Heat in adds, work out subtracts.
- **C:** Subtract the work done by the gas.

> ΔU = Q + W (W done on the gas).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 J of work is done ON a gas while it releases 300 J of heat. What is the change in its internal energy?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−200 J"},{"key":"b","text":"400 J"},{"key":"c","text":"−400 J"},{"key":"d","text":"200 J"}]$j$::jsonb, 'engine:PD.P3.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$100 J of work is done ON a gas while it releases 300 J of heat. What is the change in its internal energy?$j$ and x.options = $j$[{"key":"a","text":"−200 J"},{"key":"b","text":"400 J"},{"key":"c","text":"−400 J"},{"key":"d","text":"200 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ΔU = W_on + Q_in = 100 + (−300).
= −200 J.

Why not the others:
- **B:** Heat released is energy OUT.
- **C:** Work done ON the gas is positive.
- **D:** Work on the gas adds; heat out subtracts.

> ΔU = Q + W (W done on the gas).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A gas absorbs 300 J of heat and does 100 J of work on its surroundings. What is the change in its internal energy?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"400 J"},{"key":"b","text":"−200 J"},{"key":"c","text":"200 J"},{"key":"d","text":"300 J"}]$j$::jsonb, 'engine:PD.P3.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A gas absorbs 300 J of heat and does 100 J of work on its surroundings. What is the change in its internal energy?$j$ and x.options = $j$[{"key":"a","text":"400 J"},{"key":"b","text":"−200 J"},{"key":"c","text":"200 J"},{"key":"d","text":"300 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ΔU = Q − W_by gas.
= 300 − 100 = 200 J.

Why not the others:
- **A:** Work done BY the gas is energy out: ΔU = Q − W.
- **B:** Heat in adds, work out subtracts.
- **D:** Subtract the work done by the gas.

> ΔU = Q + W (W done on the gas).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$150 J of work is done ON a gas while it releases 200 J of heat. What is the change in its internal energy?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−350 J"},{"key":"b","text":"50 J"},{"key":"c","text":"350 J"},{"key":"d","text":"−50 J"}]$j$::jsonb, 'engine:PD.P3.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$150 J of work is done ON a gas while it releases 200 J of heat. What is the change in its internal energy?$j$ and x.options = $j$[{"key":"a","text":"−350 J"},{"key":"b","text":"50 J"},{"key":"c","text":"350 J"},{"key":"d","text":"−50 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ΔU = W_on + Q_in = 150 + (−200).
= −50 J.

Why not the others:
- **A:** Work done ON the gas is positive.
- **B:** Work on the gas adds; heat out subtracts.
- **C:** Heat released is energy OUT.

> ΔU = Q + W (W done on the gas).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 J of work is done ON a gas while it releases 500 J of heat. What is the change in its internal energy?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"700 J"},{"key":"b","text":"−300 J"},{"key":"c","text":"−700 J"},{"key":"d","text":"300 J"}]$j$::jsonb, 'engine:PD.P3.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$200 J of work is done ON a gas while it releases 500 J of heat. What is the change in its internal energy?$j$ and x.options = $j$[{"key":"a","text":"700 J"},{"key":"b","text":"−300 J"},{"key":"c","text":"−700 J"},{"key":"d","text":"300 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ΔU = W_on + Q_in = 200 + (−500).
= −300 J.

Why not the others:
- **A:** Heat released is energy OUT.
- **C:** Work done ON the gas is positive.
- **D:** Work on the gas adds; heat out subtracts.

> ΔU = Q + W (W done on the gas).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$150 J of work is done ON a gas while it releases 500 J of heat. What is the change in its internal energy?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−650 J"},{"key":"b","text":"350 J"},{"key":"c","text":"650 J"},{"key":"d","text":"−350 J"}]$j$::jsonb, 'engine:PD.P3.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$150 J of work is done ON a gas while it releases 500 J of heat. What is the change in its internal energy?$j$ and x.options = $j$[{"key":"a","text":"−650 J"},{"key":"b","text":"350 J"},{"key":"c","text":"650 J"},{"key":"d","text":"−350 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ΔU = W_on + Q_in = 150 + (−500).
= −350 J.

Why not the others:
- **A:** Work done ON the gas is positive.
- **B:** Work on the gas adds; heat out subtracts.
- **C:** Heat released is energy OUT.

> ΔU = Q + W (W done on the gas).$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.P4.2.t010', pg_temp.tid('csca_phy', 4, 2), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"PD.P4.2.t010","topic":"P4.2","level":2,"contexts":[{"i":60,"r":30,"n":"\\sqrt{3}","inv":"\\dfrac{\\sqrt{3}}{3}","w":"\\dfrac{\\sqrt{3}}{2}"},{"i":45,"r":30,"n":"\\sqrt{2}","inv":"\\dfrac{\\sqrt{2}}{2}","w":"\\dfrac{1}{2}"},{"i":60,"r":45,"n":"\\dfrac{\\sqrt{6}}{2}","inv":"\\dfrac{\\sqrt{6}}{3}","w":"\\dfrac{\\sqrt{3}}{2}"},{"i":90,"r":45,"n":"\\sqrt{2}","inv":"\\dfrac{\\sqrt{2}}{2}","w":"1"},{"i":90,"r":30,"n":"2","inv":"\\dfrac{1}{2}","w":"1"}],"variants":[{"stems":["Light goes from air into glass with angle of incidence {i}° and angle of refraction {r}°. The refractive index of the glass is:"],"answer_text":"${n}$","distractors":[{"text":"$\\dfrac{{i}}{{r}}$","why":"Use sines, not angles: n = sin i / sin r."},{"text":"${inv}$","why":"Air → glass: n = sin i / sin r > 1."},{"text":"${w}$","why":"Divide two sines: n = sin i / sin r."}],"solution":["n = sin {i}° / sin {r}°.","= ${n}$."]}],"concept":["Snell: n = sin i / sin r (from air)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.P4.3.t010', pg_temp.tid('csca_phy', 4, 3), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"PD.P4.3.t010","topic":"P4.3","level":2,"contexts":[{"n":"2","C":"30°","d1":"60°","d2":"45°","d3":"90°"},{"n":"\\sqrt{2}","C":"45°","d1":"30°","d2":"60°","d3":"90°"},{"n":"\\dfrac{2\\sqrt{3}}{3}","C":"60°","d1":"30°","d2":"45°","d3":"90°"}],"variants":[{"stems":["A medium has refractive index ${n}$. What is its critical angle?"],"answer_text":"{C}","distractors":[{"text":"{d1}","why":"sin C = 1/n — check which angle has that sine."},{"text":"{d2}","why":"sin 30° = 1/2, sin 45° = √2/2, sin 60° = √3/2."},{"text":"{d3}","why":"C < 90° for any n > 1."}],"solution":["sin C = 1/n = 1/${n}$.","C = {C}."]}],"concept":["sin C = 1/n; TIR needs dense → less dense and i ≥ C."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A medium has refractive index $\dfrac{2\sqrt{3}}{3}$. What is its critical angle?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"90°"},{"key":"b","text":"30°"},{"key":"c","text":"60°"},{"key":"d","text":"45°"}]$j$::jsonb, 'engine:PD.P4.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A medium has refractive index $\dfrac{2\sqrt{3}}{3}$. What is its critical angle?$j$ and x.options = $j$[{"key":"a","text":"90°"},{"key":"b","text":"30°"},{"key":"c","text":"60°"},{"key":"d","text":"45°"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sin C = 1/n = 1/$\dfrac{2\sqrt{3}}{3}$.
C = 60°.

Why not the others:
- **A:** C < 90° for any n > 1.
- **B:** sin C = 1/n — check which angle has that sine.
- **D:** sin 30° = 1/2, sin 45° = √2/2, sin 60° = √3/2.

> sin C = 1/n; TIR needs dense → less dense and i ≥ C.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A medium has refractive index $2$. What is its critical angle?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"60°"},{"key":"b","text":"30°"},{"key":"c","text":"45°"},{"key":"d","text":"90°"}]$j$::jsonb, 'engine:PD.P4.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A medium has refractive index $2$. What is its critical angle?$j$ and x.options = $j$[{"key":"a","text":"60°"},{"key":"b","text":"30°"},{"key":"c","text":"45°"},{"key":"d","text":"90°"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$sin C = 1/n = 1/$2$.
C = 30°.

Why not the others:
- **A:** sin C = 1/n — check which angle has that sine.
- **C:** sin 30° = 1/2, sin 45° = √2/2, sin 60° = √3/2.
- **D:** C < 90° for any n > 1.

> sin C = 1/n; TIR needs dense → less dense and i ≥ C.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A medium has refractive index $\sqrt{2}$. What is its critical angle?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"45°"},{"key":"b","text":"30°"},{"key":"c","text":"60°"},{"key":"d","text":"90°"}]$j$::jsonb, 'engine:PD.P4.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A medium has refractive index $\sqrt{2}$. What is its critical angle?$j$ and x.options = $j$[{"key":"a","text":"45°"},{"key":"b","text":"30°"},{"key":"c","text":"60°"},{"key":"d","text":"90°"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$sin C = 1/n = 1/$\sqrt{2}$.
C = 45°.

Why not the others:
- **B:** sin C = 1/n — check which angle has that sine.
- **C:** sin 30° = 1/2, sin 45° = √2/2, sin 60° = √3/2.
- **D:** C < 90° for any n > 1.

> sin C = 1/n; TIR needs dense → less dense and i ≥ C.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.P4.1.p010', pg_temp.tid('csca_phy', 4, 1), 'statement_pool', 1, 'csca', 'en', $j${"kind":"statement_pool","id":"PD.P4.1.p010","topic":"P4.1","level":1,"stems":{"pick_true":["Which statement about light is correct?"],"pick_false":["Which statement about light is NOT correct?"]},"true":[{"text":"The angle of reflection equals the angle of incidence.","why":"Law of reflection."},{"text":"A plane mirror forms a virtual image the same size as the object.","why":"Image behind the mirror."},{"text":"Light slows down when it enters glass from air.","why":"v = c/n."},{"text":"Optical fibres work by total internal reflection.","why":"Core denser than cladding."},{"text":"A rainbow is caused by dispersion.","why":"Different colours refract differently."}],"false":[{"text":"A plane mirror image is real.","why":"It cannot be formed on a screen."},{"text":"Total internal reflection happens when light goes from air into water.","why":"Needs dense → less dense."},{"text":"Light speeds up when it enters glass.","why":"It slows down."},{"text":"Red light bends more than violet in a prism.","why":"Violet bends most."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.P5.1.t010', pg_temp.tid('csca_phy', 5, 1), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"PD.P5.1.t010","topic":"P5.1","level":2,"vars":{"hv":{"set":[4,5,6,8,10]},"W":{"set":[2,3,4]}},"constraints":["hv > W"],"variants":[{"stems":["Light of photon energy {hv} eV falls on a metal of work function {W} eV. What is the maximum kinetic energy of the photoelectrons?"],"answer":"hv-W","unit":"eV","format":"int","distractors":[{"expr":"hv+W","why":"The work function is used up: E_k = hν − W."},{"expr":"hv","why":"Subtract the work function."},{"expr":"W","why":"E_k = hν − W₀."}],"solution":["E_k = hν − W₀ = {hv} − {W}.","= {=hv-W} eV."]},{"stems":["Light of photon energy {hv} eV falls on a metal of work function {W} eV. What is the stopping voltage?"],"answer":"hv-W","unit":"V","format":"int","distractors":[{"expr":"hv","why":"eU_c = hν − W₀."},{"expr":"hv+W","why":"Subtract W₀."},{"expr":"W","why":"U_c = (hν − W₀)/e."}],"solution":["eU_c = E_k = {=hv-W} eV.","U_c = {=hv-W} V."]}],"concept":["Einstein: E_k = hν − W₀; eU_c = E_k."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Light of photon energy 5 eV falls on a metal of work function 2 eV. What is the stopping voltage?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"3 V"},{"key":"b","text":"2 V"},{"key":"c","text":"5 V"},{"key":"d","text":"7 V"}]$j$::jsonb, 'engine:PD.P5.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Light of photon energy 5 eV falls on a metal of work function 2 eV. What is the stopping voltage?$j$ and x.options = $j$[{"key":"a","text":"3 V"},{"key":"b","text":"2 V"},{"key":"c","text":"5 V"},{"key":"d","text":"7 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$eU_c = E_k = 3 eV.
U_c = 3 V.

Why not the others:
- **B:** U_c = (hν − W₀)/e.
- **C:** eU_c = hν − W₀.
- **D:** Subtract W₀.

> Einstein: E_k = hν − W₀; eU_c = E_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Light of photon energy 10 eV falls on a metal of work function 3 eV. What is the stopping voltage?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"13 V"},{"key":"b","text":"7 V"},{"key":"c","text":"10 V"},{"key":"d","text":"3 V"}]$j$::jsonb, 'engine:PD.P5.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Light of photon energy 10 eV falls on a metal of work function 3 eV. What is the stopping voltage?$j$ and x.options = $j$[{"key":"a","text":"13 V"},{"key":"b","text":"7 V"},{"key":"c","text":"10 V"},{"key":"d","text":"3 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$eU_c = E_k = 7 eV.
U_c = 7 V.

Why not the others:
- **A:** Subtract W₀.
- **C:** eU_c = hν − W₀.
- **D:** U_c = (hν − W₀)/e.

> Einstein: E_k = hν − W₀; eU_c = E_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Light of photon energy 5 eV falls on a metal of work function 3 eV. What is the stopping voltage?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"5 V"},{"key":"b","text":"3 V"},{"key":"c","text":"2 V"},{"key":"d","text":"8 V"}]$j$::jsonb, 'engine:PD.P5.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Light of photon energy 5 eV falls on a metal of work function 3 eV. What is the stopping voltage?$j$ and x.options = $j$[{"key":"a","text":"5 V"},{"key":"b","text":"3 V"},{"key":"c","text":"2 V"},{"key":"d","text":"8 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$eU_c = E_k = 2 eV.
U_c = 2 V.

Why not the others:
- **A:** eU_c = hν − W₀.
- **B:** U_c = (hν − W₀)/e.
- **D:** Subtract W₀.

> Einstein: E_k = hν − W₀; eU_c = E_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Light of photon energy 6 eV falls on a metal of work function 3 eV. What is the stopping voltage?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6 V"},{"key":"b","text":"4 V"},{"key":"c","text":"9 V"},{"key":"d","text":"3 V"}]$j$::jsonb, 'engine:PD.P5.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Light of photon energy 6 eV falls on a metal of work function 3 eV. What is the stopping voltage?$j$ and x.options = $j$[{"key":"a","text":"6 V"},{"key":"b","text":"4 V"},{"key":"c","text":"9 V"},{"key":"d","text":"3 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$eU_c = E_k = 3 eV.
U_c = 3 V.

Why not the others:
- **A:** eU_c = hν − W₀.
- **B:** A common slip value — recheck each step.
- **C:** Subtract W₀.

> Einstein: E_k = hν − W₀; eU_c = E_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Light of photon energy 5 eV falls on a metal of work function 2 eV. What is the maximum kinetic energy of the photoelectrons?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2 eV"},{"key":"b","text":"3 eV"},{"key":"c","text":"5 eV"},{"key":"d","text":"7 eV"}]$j$::jsonb, 'engine:PD.P5.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Light of photon energy 5 eV falls on a metal of work function 2 eV. What is the maximum kinetic energy of the photoelectrons?$j$ and x.options = $j$[{"key":"a","text":"2 eV"},{"key":"b","text":"3 eV"},{"key":"c","text":"5 eV"},{"key":"d","text":"7 eV"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E_k = hν − W₀ = 5 − 2.
= 3 eV.

Why not the others:
- **A:** E_k = hν − W₀.
- **C:** Subtract the work function.
- **D:** The work function is used up: E_k = hν − W.

> Einstein: E_k = hν − W₀; eU_c = E_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Light of photon energy 6 eV falls on a metal of work function 4 eV. What is the stopping voltage?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6 V"},{"key":"b","text":"2 V"},{"key":"c","text":"10 V"},{"key":"d","text":"4 V"}]$j$::jsonb, 'engine:PD.P5.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Light of photon energy 6 eV falls on a metal of work function 4 eV. What is the stopping voltage?$j$ and x.options = $j$[{"key":"a","text":"6 V"},{"key":"b","text":"2 V"},{"key":"c","text":"10 V"},{"key":"d","text":"4 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$eU_c = E_k = 2 eV.
U_c = 2 V.

Why not the others:
- **A:** eU_c = hν − W₀.
- **C:** Subtract W₀.
- **D:** U_c = (hν − W₀)/e.

> Einstein: E_k = hν − W₀; eU_c = E_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Light of photon energy 5 eV falls on a metal of work function 4 eV. What is the maximum kinetic energy of the photoelectrons?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"5 eV"},{"key":"b","text":"1 eV"},{"key":"c","text":"9 eV"},{"key":"d","text":"4 eV"}]$j$::jsonb, 'engine:PD.P5.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Light of photon energy 5 eV falls on a metal of work function 4 eV. What is the maximum kinetic energy of the photoelectrons?$j$ and x.options = $j$[{"key":"a","text":"5 eV"},{"key":"b","text":"1 eV"},{"key":"c","text":"9 eV"},{"key":"d","text":"4 eV"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E_k = hν − W₀ = 5 − 4.
= 1 eV.

Why not the others:
- **A:** Subtract the work function.
- **C:** The work function is used up: E_k = hν − W.
- **D:** E_k = hν − W₀.

> Einstein: E_k = hν − W₀; eU_c = E_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Light of photon energy 5 eV falls on a metal of work function 3 eV. What is the maximum kinetic energy of the photoelectrons?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"8 eV"},{"key":"b","text":"2 eV"},{"key":"c","text":"5 eV"},{"key":"d","text":"3 eV"}]$j$::jsonb, 'engine:PD.P5.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Light of photon energy 5 eV falls on a metal of work function 3 eV. What is the maximum kinetic energy of the photoelectrons?$j$ and x.options = $j$[{"key":"a","text":"8 eV"},{"key":"b","text":"2 eV"},{"key":"c","text":"5 eV"},{"key":"d","text":"3 eV"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E_k = hν − W₀ = 5 − 3.
= 2 eV.

Why not the others:
- **A:** The work function is used up: E_k = hν − W.
- **C:** Subtract the work function.
- **D:** E_k = hν − W₀.

> Einstein: E_k = hν − W₀; eU_c = E_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Light of photon energy 8 eV falls on a metal of work function 4 eV. What is the maximum kinetic energy of the photoelectrons?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"12 eV"},{"key":"b","text":"2 eV"},{"key":"c","text":"8 eV"},{"key":"d","text":"4 eV"}]$j$::jsonb, 'engine:PD.P5.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Light of photon energy 8 eV falls on a metal of work function 4 eV. What is the maximum kinetic energy of the photoelectrons?$j$ and x.options = $j$[{"key":"a","text":"12 eV"},{"key":"b","text":"2 eV"},{"key":"c","text":"8 eV"},{"key":"d","text":"4 eV"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E_k = hν − W₀ = 8 − 4.
= 4 eV.

Why not the others:
- **A:** The work function is used up: E_k = hν − W.
- **B:** A common slip value — recheck each step.
- **C:** Subtract the work function.

> Einstein: E_k = hν − W₀; eU_c = E_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Light of photon energy 10 eV falls on a metal of work function 4 eV. What is the maximum kinetic energy of the photoelectrons?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"10 eV"},{"key":"b","text":"6 eV"},{"key":"c","text":"4 eV"},{"key":"d","text":"14 eV"}]$j$::jsonb, 'engine:PD.P5.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Light of photon energy 10 eV falls on a metal of work function 4 eV. What is the maximum kinetic energy of the photoelectrons?$j$ and x.options = $j$[{"key":"a","text":"10 eV"},{"key":"b","text":"6 eV"},{"key":"c","text":"4 eV"},{"key":"d","text":"14 eV"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E_k = hν − W₀ = 10 − 4.
= 6 eV.

Why not the others:
- **A:** Subtract the work function.
- **C:** E_k = hν − W₀.
- **D:** The work function is used up: E_k = hν − W.

> Einstein: E_k = hν − W₀; eU_c = E_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Light of photon energy 8 eV falls on a metal of work function 3 eV. What is the stopping voltage?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"8 V"},{"key":"b","text":"5 V"},{"key":"c","text":"3 V"},{"key":"d","text":"11 V"}]$j$::jsonb, 'engine:PD.P5.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Light of photon energy 8 eV falls on a metal of work function 3 eV. What is the stopping voltage?$j$ and x.options = $j$[{"key":"a","text":"8 V"},{"key":"b","text":"5 V"},{"key":"c","text":"3 V"},{"key":"d","text":"11 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$eU_c = E_k = 5 eV.
U_c = 5 V.

Why not the others:
- **A:** eU_c = hν − W₀.
- **C:** U_c = (hν − W₀)/e.
- **D:** Subtract W₀.

> Einstein: E_k = hν − W₀; eU_c = E_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Light of photon energy 6 eV falls on a metal of work function 4 eV. What is the maximum kinetic energy of the photoelectrons?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6 eV"},{"key":"b","text":"4 eV"},{"key":"c","text":"10 eV"},{"key":"d","text":"2 eV"}]$j$::jsonb, 'engine:PD.P5.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Light of photon energy 6 eV falls on a metal of work function 4 eV. What is the maximum kinetic energy of the photoelectrons?$j$ and x.options = $j$[{"key":"a","text":"6 eV"},{"key":"b","text":"4 eV"},{"key":"c","text":"10 eV"},{"key":"d","text":"2 eV"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E_k = hν − W₀ = 6 − 4.
= 2 eV.

Why not the others:
- **A:** Subtract the work function.
- **B:** E_k = hν − W₀.
- **C:** The work function is used up: E_k = hν − W.

> Einstein: E_k = hν − W₀; eU_c = E_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Light of photon energy 10 eV falls on a metal of work function 2 eV. What is the maximum kinetic energy of the photoelectrons?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"10 eV"},{"key":"b","text":"8 eV"},{"key":"c","text":"12 eV"},{"key":"d","text":"2 eV"}]$j$::jsonb, 'engine:PD.P5.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Light of photon energy 10 eV falls on a metal of work function 2 eV. What is the maximum kinetic energy of the photoelectrons?$j$ and x.options = $j$[{"key":"a","text":"10 eV"},{"key":"b","text":"8 eV"},{"key":"c","text":"12 eV"},{"key":"d","text":"2 eV"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E_k = hν − W₀ = 10 − 2.
= 8 eV.

Why not the others:
- **A:** Subtract the work function.
- **C:** The work function is used up: E_k = hν − W.
- **D:** E_k = hν − W₀.

> Einstein: E_k = hν − W₀; eU_c = E_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Light of photon energy 4 eV falls on a metal of work function 2 eV. What is the maximum kinetic energy of the photoelectrons?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1 eV"},{"key":"b","text":"2 eV"},{"key":"c","text":"4 eV"},{"key":"d","text":"6 eV"}]$j$::jsonb, 'engine:PD.P5.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Light of photon energy 4 eV falls on a metal of work function 2 eV. What is the maximum kinetic energy of the photoelectrons?$j$ and x.options = $j$[{"key":"a","text":"1 eV"},{"key":"b","text":"2 eV"},{"key":"c","text":"4 eV"},{"key":"d","text":"6 eV"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E_k = hν − W₀ = 4 − 2.
= 2 eV.

Why not the others:
- **A:** A common slip value — recheck each step.
- **C:** Subtract the work function.
- **D:** The work function is used up: E_k = hν − W.

> Einstein: E_k = hν − W₀; eU_c = E_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Light of photon energy 4 eV falls on a metal of work function 2 eV. What is the stopping voltage?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1 V"},{"key":"b","text":"6 V"},{"key":"c","text":"4 V"},{"key":"d","text":"2 V"}]$j$::jsonb, 'engine:PD.P5.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Light of photon energy 4 eV falls on a metal of work function 2 eV. What is the stopping voltage?$j$ and x.options = $j$[{"key":"a","text":"1 V"},{"key":"b","text":"6 V"},{"key":"c","text":"4 V"},{"key":"d","text":"2 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$eU_c = E_k = 2 eV.
U_c = 2 V.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** Subtract W₀.
- **C:** eU_c = hν − W₀.

> Einstein: E_k = hν − W₀; eU_c = E_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Light of photon energy 8 eV falls on a metal of work function 2 eV. What is the stopping voltage?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"10 V"},{"key":"b","text":"2 V"},{"key":"c","text":"8 V"},{"key":"d","text":"6 V"}]$j$::jsonb, 'engine:PD.P5.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Light of photon energy 8 eV falls on a metal of work function 2 eV. What is the stopping voltage?$j$ and x.options = $j$[{"key":"a","text":"10 V"},{"key":"b","text":"2 V"},{"key":"c","text":"8 V"},{"key":"d","text":"6 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$eU_c = E_k = 6 eV.
U_c = 6 V.

Why not the others:
- **A:** Subtract W₀.
- **B:** U_c = (hν − W₀)/e.
- **C:** eU_c = hν − W₀.

> Einstein: E_k = hν − W₀; eU_c = E_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Light of photon energy 6 eV falls on a metal of work function 2 eV. What is the stopping voltage?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"8 V"},{"key":"b","text":"6 V"},{"key":"c","text":"4 V"},{"key":"d","text":"2 V"}]$j$::jsonb, 'engine:PD.P5.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Light of photon energy 6 eV falls on a metal of work function 2 eV. What is the stopping voltage?$j$ and x.options = $j$[{"key":"a","text":"8 V"},{"key":"b","text":"6 V"},{"key":"c","text":"4 V"},{"key":"d","text":"2 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$eU_c = E_k = 4 eV.
U_c = 4 V.

Why not the others:
- **A:** Subtract W₀.
- **B:** eU_c = hν − W₀.
- **D:** U_c = (hν − W₀)/e.

> Einstein: E_k = hν − W₀; eU_c = E_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Light of photon energy 6 eV falls on a metal of work function 3 eV. What is the maximum kinetic energy of the photoelectrons?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6 eV"},{"key":"b","text":"4 eV"},{"key":"c","text":"9 eV"},{"key":"d","text":"3 eV"}]$j$::jsonb, 'engine:PD.P5.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Light of photon energy 6 eV falls on a metal of work function 3 eV. What is the maximum kinetic energy of the photoelectrons?$j$ and x.options = $j$[{"key":"a","text":"6 eV"},{"key":"b","text":"4 eV"},{"key":"c","text":"9 eV"},{"key":"d","text":"3 eV"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E_k = hν − W₀ = 6 − 3.
= 3 eV.

Why not the others:
- **A:** Subtract the work function.
- **B:** A common slip value — recheck each step.
- **C:** The work function is used up: E_k = hν − W.

> Einstein: E_k = hν − W₀; eU_c = E_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Light of photon energy 10 eV falls on a metal of work function 3 eV. What is the maximum kinetic energy of the photoelectrons?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"10 eV"},{"key":"b","text":"3 eV"},{"key":"c","text":"13 eV"},{"key":"d","text":"7 eV"}]$j$::jsonb, 'engine:PD.P5.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Light of photon energy 10 eV falls on a metal of work function 3 eV. What is the maximum kinetic energy of the photoelectrons?$j$ and x.options = $j$[{"key":"a","text":"10 eV"},{"key":"b","text":"3 eV"},{"key":"c","text":"13 eV"},{"key":"d","text":"7 eV"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E_k = hν − W₀ = 10 − 3.
= 7 eV.

Why not the others:
- **A:** Subtract the work function.
- **B:** E_k = hν − W₀.
- **C:** The work function is used up: E_k = hν − W.

> Einstein: E_k = hν − W₀; eU_c = E_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Light of photon energy 8 eV falls on a metal of work function 3 eV. What is the maximum kinetic energy of the photoelectrons?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"5 eV"},{"key":"b","text":"8 eV"},{"key":"c","text":"3 eV"},{"key":"d","text":"11 eV"}]$j$::jsonb, 'engine:PD.P5.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Light of photon energy 8 eV falls on a metal of work function 3 eV. What is the maximum kinetic energy of the photoelectrons?$j$ and x.options = $j$[{"key":"a","text":"5 eV"},{"key":"b","text":"8 eV"},{"key":"c","text":"3 eV"},{"key":"d","text":"11 eV"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E_k = hν − W₀ = 8 − 3.
= 5 eV.

Why not the others:
- **B:** Subtract the work function.
- **C:** E_k = hν − W₀.
- **D:** The work function is used up: E_k = hν − W.

> Einstein: E_k = hν − W₀; eU_c = E_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Light of photon energy 10 eV falls on a metal of work function 2 eV. What is the stopping voltage?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2 V"},{"key":"b","text":"12 V"},{"key":"c","text":"10 V"},{"key":"d","text":"8 V"}]$j$::jsonb, 'engine:PD.P5.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Light of photon energy 10 eV falls on a metal of work function 2 eV. What is the stopping voltage?$j$ and x.options = $j$[{"key":"a","text":"2 V"},{"key":"b","text":"12 V"},{"key":"c","text":"10 V"},{"key":"d","text":"8 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$eU_c = E_k = 8 eV.
U_c = 8 V.

Why not the others:
- **A:** U_c = (hν − W₀)/e.
- **B:** Subtract W₀.
- **C:** eU_c = hν − W₀.

> Einstein: E_k = hν − W₀; eU_c = E_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Light of photon energy 4 eV falls on a metal of work function 3 eV. What is the maximum kinetic energy of the photoelectrons?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1 eV"},{"key":"b","text":"7 eV"},{"key":"c","text":"4 eV"},{"key":"d","text":"3 eV"}]$j$::jsonb, 'engine:PD.P5.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Light of photon energy 4 eV falls on a metal of work function 3 eV. What is the maximum kinetic energy of the photoelectrons?$j$ and x.options = $j$[{"key":"a","text":"1 eV"},{"key":"b","text":"7 eV"},{"key":"c","text":"4 eV"},{"key":"d","text":"3 eV"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E_k = hν − W₀ = 4 − 3.
= 1 eV.

Why not the others:
- **B:** The work function is used up: E_k = hν − W.
- **C:** Subtract the work function.
- **D:** E_k = hν − W₀.

> Einstein: E_k = hν − W₀; eU_c = E_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Light of photon energy 8 eV falls on a metal of work function 2 eV. What is the maximum kinetic energy of the photoelectrons?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6 eV"},{"key":"b","text":"8 eV"},{"key":"c","text":"2 eV"},{"key":"d","text":"10 eV"}]$j$::jsonb, 'engine:PD.P5.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Light of photon energy 8 eV falls on a metal of work function 2 eV. What is the maximum kinetic energy of the photoelectrons?$j$ and x.options = $j$[{"key":"a","text":"6 eV"},{"key":"b","text":"8 eV"},{"key":"c","text":"2 eV"},{"key":"d","text":"10 eV"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E_k = hν − W₀ = 8 − 2.
= 6 eV.

Why not the others:
- **B:** Subtract the work function.
- **C:** E_k = hν − W₀.
- **D:** The work function is used up: E_k = hν − W.

> Einstein: E_k = hν − W₀; eU_c = E_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Light of photon energy 5 eV falls on a metal of work function 4 eV. What is the stopping voltage?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1 V"},{"key":"b","text":"9 V"},{"key":"c","text":"4 V"},{"key":"d","text":"5 V"}]$j$::jsonb, 'engine:PD.P5.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Light of photon energy 5 eV falls on a metal of work function 4 eV. What is the stopping voltage?$j$ and x.options = $j$[{"key":"a","text":"1 V"},{"key":"b","text":"9 V"},{"key":"c","text":"4 V"},{"key":"d","text":"5 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$eU_c = E_k = 1 eV.
U_c = 1 V.

Why not the others:
- **B:** Subtract W₀.
- **C:** U_c = (hν − W₀)/e.
- **D:** eU_c = hν − W₀.

> Einstein: E_k = hν − W₀; eU_c = E_k.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.P5.3.t010', pg_temp.tid('csca_phy', 5, 3), 'template', 1, 'csca', 'en', $j${"kind":"template","id":"PD.P5.3.t010","topic":"P5.3","level":1,"vars":{"N":{"set":[64,128,256,1024]},"n":{"int":[2,4]},"T":{"set":[2,5,8,10]}},"variants":[{"stems":["A radioactive sample has {N} g of the isotope; its half-life is {T} days. How much is left after {=n*T} days?"],"answer":"N/2^n","unit":"g","format":"auto","distractors":[{"expr":"N/2^(n-1)","why":"{=n*T} days is {n} half-lives: halve {n} times."},{"expr":"N-N/2^n","why":"That is the amount DECAYED."},{"expr":"N/2^(n+1)","why":"{=n*T} days = {n} half-lives."}],"solution":["{=n*T}/{T} = {n} half-lives.","m = {N} ÷ {=2^n} = {=N/2^n} g."]}],"concept":["m = m₀(½)^(t/T)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.P5.3.t011', pg_temp.tid('csca_phy', 5, 3), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"PD.P5.3.t011","topic":"P5.3","level":2,"contexts":[{"p":"^{238}_{92}\\text{U}","d":"^{206}_{82}\\text{Pb}","a":8,"b":6},{"p":"^{232}_{90}\\text{Th}","d":"^{208}_{82}\\text{Pb}","a":6,"b":4},{"p":"^{235}_{92}\\text{U}","d":"^{207}_{82}\\text{Pb}","a":7,"b":4}],"variants":[{"stems":["${p}$ decays to ${d}$. How many α decays occur?"],"answer":"a","format":"int","distractors":[{"expr":"b","why":"That is the number of β decays."},{"expr":"a+b","why":"Mass number falls only by α: ΔA/4."},{"expr":"2*a","why":"Each α lowers A by 4."}],"solution":["Only α changes A: ΔA/4 = {a}.","β count from Z: {b}."]},{"stems":["${p}$ decays to ${d}$. How many β decays occur?"],"answer":"b","format":"int","distractors":[{"expr":"a","why":"That is α."},{"expr":"2*a-b","why":"Z: −2 per α, +1 per β."},{"expr":"a+b","why":"Count β only."}],"solution":["α decays = {a} (from mass number).","Z: 2 × {a} − (number of β) = drop in Z → β = {b}."]}],"concept":["α: A −4, Z −2; β⁻: A same, Z +1."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$^{235}_{92}\text{U}$ decays to $^{207}_{82}\text{Pb}$. How many α decays occur?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"11"},{"key":"b","text":"4"},{"key":"c","text":"7"},{"key":"d","text":"14"}]$j$::jsonb, 'engine:PD.P5.3.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$^{235}_{92}\text{U}$ decays to $^{207}_{82}\text{Pb}$. How many α decays occur?$j$ and x.options = $j$[{"key":"a","text":"11"},{"key":"b","text":"4"},{"key":"c","text":"7"},{"key":"d","text":"14"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Only α changes A: ΔA/4 = 7.
β count from Z: 4.

Why not the others:
- **A:** Mass number falls only by α: ΔA/4.
- **B:** That is the number of β decays.
- **D:** Each α lowers A by 4.

> α: A −4, Z −2; β⁻: A same, Z +1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$^{235}_{92}\text{U}$ decays to $^{207}_{82}\text{Pb}$. How many β decays occur?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"7"},{"key":"c","text":"11"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:PD.P5.3.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$^{235}_{92}\text{U}$ decays to $^{207}_{82}\text{Pb}$. How many β decays occur?$j$ and x.options = $j$[{"key":"a","text":"4"},{"key":"b","text":"7"},{"key":"c","text":"11"},{"key":"d","text":"10"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$α decays = 7 (from mass number).
Z: 2 × 7 − (number of β) = drop in Z → β = 4.

Why not the others:
- **B:** That is α.
- **C:** Count β only.
- **D:** Z: −2 per α, +1 per β.

> α: A −4, Z −2; β⁻: A same, Z +1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$^{238}_{92}\text{U}$ decays to $^{206}_{82}\text{Pb}$. How many β decays occur?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"14"},{"key":"b","text":"6"},{"key":"c","text":"10"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:PD.P5.3.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$^{238}_{92}\text{U}$ decays to $^{206}_{82}\text{Pb}$. How many β decays occur?$j$ and x.options = $j$[{"key":"a","text":"14"},{"key":"b","text":"6"},{"key":"c","text":"10"},{"key":"d","text":"8"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$α decays = 8 (from mass number).
Z: 2 × 8 − (number of β) = drop in Z → β = 6.

Why not the others:
- **A:** Count β only.
- **C:** Z: −2 per α, +1 per β.
- **D:** That is α.

> α: A −4, Z −2; β⁻: A same, Z +1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$^{238}_{92}\text{U}$ decays to $^{206}_{82}\text{Pb}$. How many α decays occur?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"14"},{"key":"b","text":"16"},{"key":"c","text":"6"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:PD.P5.3.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$^{238}_{92}\text{U}$ decays to $^{206}_{82}\text{Pb}$. How many α decays occur?$j$ and x.options = $j$[{"key":"a","text":"14"},{"key":"b","text":"16"},{"key":"c","text":"6"},{"key":"d","text":"8"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Only α changes A: ΔA/4 = 8.
β count from Z: 6.

Why not the others:
- **A:** Mass number falls only by α: ΔA/4.
- **B:** Each α lowers A by 4.
- **C:** That is the number of β decays.

> α: A −4, Z −2; β⁻: A same, Z +1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$^{232}_{90}\text{Th}$ decays to $^{208}_{82}\text{Pb}$. How many α decays occur?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"12"},{"key":"b","text":"4"},{"key":"c","text":"10"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:PD.P5.3.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$^{232}_{90}\text{Th}$ decays to $^{208}_{82}\text{Pb}$. How many α decays occur?$j$ and x.options = $j$[{"key":"a","text":"12"},{"key":"b","text":"4"},{"key":"c","text":"10"},{"key":"d","text":"6"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Only α changes A: ΔA/4 = 6.
β count from Z: 4.

Why not the others:
- **A:** Each α lowers A by 4.
- **B:** That is the number of β decays.
- **C:** Mass number falls only by α: ΔA/4.

> α: A −4, Z −2; β⁻: A same, Z +1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$^{232}_{90}\text{Th}$ decays to $^{208}_{82}\text{Pb}$. How many β decays occur?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"4"},{"key":"c","text":"10"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:PD.P5.3.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$^{232}_{90}\text{Th}$ decays to $^{208}_{82}\text{Pb}$. How many β decays occur?$j$ and x.options = $j$[{"key":"a","text":"8"},{"key":"b","text":"4"},{"key":"c","text":"10"},{"key":"d","text":"6"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$α decays = 6 (from mass number).
Z: 2 × 6 − (number of β) = drop in Z → β = 4.

Why not the others:
- **A:** Z: −2 per α, +1 per β.
- **C:** Count β only.
- **D:** That is α.

> α: A −4, Z −2; β⁻: A same, Z +1.$j$ from q;
