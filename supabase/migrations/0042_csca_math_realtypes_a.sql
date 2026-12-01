-- CSCA Maths batch 4 (real-exam types): engine items + bank snapshots (part A).
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M3.1.t020', pg_temp.tid('csca_math', 3, 1), 'template', 1, 'csca', 'en', $j${"kind":"template","id":"PD.M3.1.t020","topic":"M3.1","level":1,"contexts":[{"p":"(-2, 3)","q":"Quadrant II","d1":"Quadrant I","d2":"Quadrant III","d3":"Quadrant IV"},{"p":"(3, -1)","q":"Quadrant IV","d1":"Quadrant I","d2":"Quadrant II","d3":"Quadrant III"},{"p":"(-1, -4)","q":"Quadrant III","d1":"Quadrant I","d2":"Quadrant II","d3":"Quadrant IV"},{"p":"(2, 5)","q":"Quadrant I","d1":"Quadrant II","d2":"Quadrant III","d3":"Quadrant IV"},{"p":"(-1, 3-\\pi)","q":"Quadrant III","d1":"Quadrant I","d2":"Quadrant II","d3":"Quadrant IV"},{"p":"(\\sqrt{2}-1, -2)","q":"Quadrant IV","d1":"Quadrant I","d2":"Quadrant II","d3":"Quadrant III"},{"p":"(1-\\sqrt{3}, 2)","q":"Quadrant II","d1":"Quadrant I","d2":"Quadrant III","d3":"Quadrant IV"},{"p":"(\\pi-3, \\sqrt{5})","q":"Quadrant I","d1":"Quadrant II","d2":"Quadrant III","d3":"Quadrant IV"},{"p":"(\\sin 200^\\circ, \\cos 200^\\circ)","q":"Quadrant III","d1":"Quadrant I","d2":"Quadrant II","d3":"Quadrant IV"},{"p":"(\\tan 120^\\circ, 2)","q":"Quadrant II","d1":"Quadrant I","d2":"Quadrant III","d3":"Quadrant IV"},{"p":"(\\log_2 3, -1)","q":"Quadrant IV","d1":"Quadrant I","d2":"Quadrant II","d3":"Quadrant III"},{"p":"(-2^{-1}, \\lg 0.1)","q":"Quadrant III","d1":"Quadrant I","d2":"Quadrant II","d3":"Quadrant IV"}],"variants":[{"stems":["The point ${p}$ lies in which quadrant?"],"answer_text":"{q}","distractors":[{"text":"{d1}","why":"Check the SIGN of each coordinate."},{"text":"{d2}","why":"I (+,+), II (−,+), III (−,−), IV (+,−)."},{"text":"{d3}","why":"Estimate: π ≈ 3.14, √2 ≈ 1.41, √3 ≈ 1.73."}],"solution":["Find the sign of x and of y.","Signs → {q}."]}],"concept":["Quadrants: I (+,+), II (−,+), III (−,−), IV (+,−)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The point $(\log_2 3, -1)$ lies in which quadrant?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Quadrant III"},{"key":"b","text":"Quadrant II"},{"key":"c","text":"Quadrant IV"},{"key":"d","text":"Quadrant I"}]$j$::jsonb, 'engine:PD.M3.1.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The point $(\log_2 3, -1)$ lies in which quadrant?$j$ and x.options = $j$[{"key":"a","text":"Quadrant III"},{"key":"b","text":"Quadrant II"},{"key":"c","text":"Quadrant IV"},{"key":"d","text":"Quadrant I"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Find the sign of x and of y.
Signs → Quadrant IV.

Why not the others:
- **A:** Estimate: π ≈ 3.14, √2 ≈ 1.41, √3 ≈ 1.73.
- **B:** I (+,+), II (−,+), III (−,−), IV (+,−).
- **D:** Check the SIGN of each coordinate.

> Quadrants: I (+,+), II (−,+), III (−,−), IV (+,−).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The point $(-1, 3-\pi)$ lies in which quadrant?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Quadrant III"},{"key":"b","text":"Quadrant I"},{"key":"c","text":"Quadrant II"},{"key":"d","text":"Quadrant IV"}]$j$::jsonb, 'engine:PD.M3.1.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The point $(-1, 3-\pi)$ lies in which quadrant?$j$ and x.options = $j$[{"key":"a","text":"Quadrant III"},{"key":"b","text":"Quadrant I"},{"key":"c","text":"Quadrant II"},{"key":"d","text":"Quadrant IV"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Find the sign of x and of y.
Signs → Quadrant III.

Why not the others:
- **B:** Check the SIGN of each coordinate.
- **C:** I (+,+), II (−,+), III (−,−), IV (+,−).
- **D:** Estimate: π ≈ 3.14, √2 ≈ 1.41, √3 ≈ 1.73.

> Quadrants: I (+,+), II (−,+), III (−,−), IV (+,−).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The point $(-2^{-1}, \lg 0.1)$ lies in which quadrant?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Quadrant III"},{"key":"b","text":"Quadrant IV"},{"key":"c","text":"Quadrant I"},{"key":"d","text":"Quadrant II"}]$j$::jsonb, 'engine:PD.M3.1.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The point $(-2^{-1}, \lg 0.1)$ lies in which quadrant?$j$ and x.options = $j$[{"key":"a","text":"Quadrant III"},{"key":"b","text":"Quadrant IV"},{"key":"c","text":"Quadrant I"},{"key":"d","text":"Quadrant II"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Find the sign of x and of y.
Signs → Quadrant III.

Why not the others:
- **B:** Estimate: π ≈ 3.14, √2 ≈ 1.41, √3 ≈ 1.73.
- **C:** Check the SIGN of each coordinate.
- **D:** I (+,+), II (−,+), III (−,−), IV (+,−).

> Quadrants: I (+,+), II (−,+), III (−,−), IV (+,−).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The point $(\sin 200^\circ, \cos 200^\circ)$ lies in which quadrant?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Quadrant I"},{"key":"b","text":"Quadrant IV"},{"key":"c","text":"Quadrant III"},{"key":"d","text":"Quadrant II"}]$j$::jsonb, 'engine:PD.M3.1.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The point $(\sin 200^\circ, \cos 200^\circ)$ lies in which quadrant?$j$ and x.options = $j$[{"key":"a","text":"Quadrant I"},{"key":"b","text":"Quadrant IV"},{"key":"c","text":"Quadrant III"},{"key":"d","text":"Quadrant II"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Find the sign of x and of y.
Signs → Quadrant III.

Why not the others:
- **A:** Check the SIGN of each coordinate.
- **B:** Estimate: π ≈ 3.14, √2 ≈ 1.41, √3 ≈ 1.73.
- **D:** I (+,+), II (−,+), III (−,−), IV (+,−).

> Quadrants: I (+,+), II (−,+), III (−,−), IV (+,−).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The point $(\tan 120^\circ, 2)$ lies in which quadrant?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Quadrant II"},{"key":"b","text":"Quadrant I"},{"key":"c","text":"Quadrant IV"},{"key":"d","text":"Quadrant III"}]$j$::jsonb, 'engine:PD.M3.1.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The point $(\tan 120^\circ, 2)$ lies in which quadrant?$j$ and x.options = $j$[{"key":"a","text":"Quadrant II"},{"key":"b","text":"Quadrant I"},{"key":"c","text":"Quadrant IV"},{"key":"d","text":"Quadrant III"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Find the sign of x and of y.
Signs → Quadrant II.

Why not the others:
- **B:** Check the SIGN of each coordinate.
- **C:** Estimate: π ≈ 3.14, √2 ≈ 1.41, √3 ≈ 1.73.
- **D:** I (+,+), II (−,+), III (−,−), IV (+,−).

> Quadrants: I (+,+), II (−,+), III (−,−), IV (+,−).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The point $(2, 5)$ lies in which quadrant?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Quadrant I"},{"key":"b","text":"Quadrant III"},{"key":"c","text":"Quadrant IV"},{"key":"d","text":"Quadrant II"}]$j$::jsonb, 'engine:PD.M3.1.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The point $(2, 5)$ lies in which quadrant?$j$ and x.options = $j$[{"key":"a","text":"Quadrant I"},{"key":"b","text":"Quadrant III"},{"key":"c","text":"Quadrant IV"},{"key":"d","text":"Quadrant II"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Find the sign of x and of y.
Signs → Quadrant I.

Why not the others:
- **B:** I (+,+), II (−,+), III (−,−), IV (+,−).
- **C:** Estimate: π ≈ 3.14, √2 ≈ 1.41, √3 ≈ 1.73.
- **D:** Check the SIGN of each coordinate.

> Quadrants: I (+,+), II (−,+), III (−,−), IV (+,−).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The point $(-1, -4)$ lies in which quadrant?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Quadrant II"},{"key":"b","text":"Quadrant I"},{"key":"c","text":"Quadrant III"},{"key":"d","text":"Quadrant IV"}]$j$::jsonb, 'engine:PD.M3.1.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The point $(-1, -4)$ lies in which quadrant?$j$ and x.options = $j$[{"key":"a","text":"Quadrant II"},{"key":"b","text":"Quadrant I"},{"key":"c","text":"Quadrant III"},{"key":"d","text":"Quadrant IV"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Find the sign of x and of y.
Signs → Quadrant III.

Why not the others:
- **A:** I (+,+), II (−,+), III (−,−), IV (+,−).
- **B:** Check the SIGN of each coordinate.
- **D:** Estimate: π ≈ 3.14, √2 ≈ 1.41, √3 ≈ 1.73.

> Quadrants: I (+,+), II (−,+), III (−,−), IV (+,−).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The point $(1-\sqrt{3}, 2)$ lies in which quadrant?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Quadrant III"},{"key":"b","text":"Quadrant IV"},{"key":"c","text":"Quadrant I"},{"key":"d","text":"Quadrant II"}]$j$::jsonb, 'engine:PD.M3.1.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The point $(1-\sqrt{3}, 2)$ lies in which quadrant?$j$ and x.options = $j$[{"key":"a","text":"Quadrant III"},{"key":"b","text":"Quadrant IV"},{"key":"c","text":"Quadrant I"},{"key":"d","text":"Quadrant II"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Find the sign of x and of y.
Signs → Quadrant II.

Why not the others:
- **A:** I (+,+), II (−,+), III (−,−), IV (+,−).
- **B:** Estimate: π ≈ 3.14, √2 ≈ 1.41, √3 ≈ 1.73.
- **C:** Check the SIGN of each coordinate.

> Quadrants: I (+,+), II (−,+), III (−,−), IV (+,−).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The point $(\sqrt{2}-1, -2)$ lies in which quadrant?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Quadrant II"},{"key":"b","text":"Quadrant I"},{"key":"c","text":"Quadrant III"},{"key":"d","text":"Quadrant IV"}]$j$::jsonb, 'engine:PD.M3.1.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The point $(\sqrt{2}-1, -2)$ lies in which quadrant?$j$ and x.options = $j$[{"key":"a","text":"Quadrant II"},{"key":"b","text":"Quadrant I"},{"key":"c","text":"Quadrant III"},{"key":"d","text":"Quadrant IV"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Find the sign of x and of y.
Signs → Quadrant IV.

Why not the others:
- **A:** I (+,+), II (−,+), III (−,−), IV (+,−).
- **B:** Check the SIGN of each coordinate.
- **C:** Estimate: π ≈ 3.14, √2 ≈ 1.41, √3 ≈ 1.73.

> Quadrants: I (+,+), II (−,+), III (−,−), IV (+,−).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The point $(-2, 3)$ lies in which quadrant?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Quadrant I"},{"key":"b","text":"Quadrant II"},{"key":"c","text":"Quadrant IV"},{"key":"d","text":"Quadrant III"}]$j$::jsonb, 'engine:PD.M3.1.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The point $(-2, 3)$ lies in which quadrant?$j$ and x.options = $j$[{"key":"a","text":"Quadrant I"},{"key":"b","text":"Quadrant II"},{"key":"c","text":"Quadrant IV"},{"key":"d","text":"Quadrant III"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Find the sign of x and of y.
Signs → Quadrant II.

Why not the others:
- **A:** Check the SIGN of each coordinate.
- **C:** Estimate: π ≈ 3.14, √2 ≈ 1.41, √3 ≈ 1.73.
- **D:** I (+,+), II (−,+), III (−,−), IV (+,−).

> Quadrants: I (+,+), II (−,+), III (−,−), IV (+,−).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The point $(3, -1)$ lies in which quadrant?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Quadrant III"},{"key":"b","text":"Quadrant IV"},{"key":"c","text":"Quadrant I"},{"key":"d","text":"Quadrant II"}]$j$::jsonb, 'engine:PD.M3.1.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The point $(3, -1)$ lies in which quadrant?$j$ and x.options = $j$[{"key":"a","text":"Quadrant III"},{"key":"b","text":"Quadrant IV"},{"key":"c","text":"Quadrant I"},{"key":"d","text":"Quadrant II"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Find the sign of x and of y.
Signs → Quadrant IV.

Why not the others:
- **A:** Estimate: π ≈ 3.14, √2 ≈ 1.41, √3 ≈ 1.73.
- **C:** Check the SIGN of each coordinate.
- **D:** I (+,+), II (−,+), III (−,−), IV (+,−).

> Quadrants: I (+,+), II (−,+), III (−,−), IV (+,−).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The point $(\pi-3, \sqrt{5})$ lies in which quadrant?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Quadrant I"},{"key":"b","text":"Quadrant III"},{"key":"c","text":"Quadrant II"},{"key":"d","text":"Quadrant IV"}]$j$::jsonb, 'engine:PD.M3.1.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The point $(\pi-3, \sqrt{5})$ lies in which quadrant?$j$ and x.options = $j$[{"key":"a","text":"Quadrant I"},{"key":"b","text":"Quadrant III"},{"key":"c","text":"Quadrant II"},{"key":"d","text":"Quadrant IV"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Find the sign of x and of y.
Signs → Quadrant I.

Why not the others:
- **B:** I (+,+), II (−,+), III (−,−), IV (+,−).
- **C:** Check the SIGN of each coordinate.
- **D:** Estimate: π ≈ 3.14, √2 ≈ 1.41, √3 ≈ 1.73.

> Quadrants: I (+,+), II (−,+), III (−,−), IV (+,−).$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M3.1.t021', pg_temp.tid('csca_math', 3, 1), 'template', 1, 'csca', 'en', $j${"kind":"template","id":"PD.M3.1.t021","topic":"M3.1","level":1,"vars":{"x":{"int":[-4,4]},"y":{"int":[-4,4]},"s":{"set":[1,2]},"k":{"set":[0,1,2]}},"derived":{"dx":"(k==0)*3*s+(k==1)*5*s+(k==2)*6*s","dy":"(k==0)*4*s+(k==1)*12*s+(k==2)*8*s","d":"(k==0)*5*s+(k==1)*13*s+(k==2)*10*s"},"variants":[{"stems":["Find the distance between A({x}, {y}) and B({=x+dx}, {=y-dy})."],"answer":"d","format":"int","distractors":[{"expr":"dx+dy","why":"Distance = √(Δx² + Δy²), not Δx + Δy."},{"expr":"d*d","why":"Take the square root."},{"expr":"dy-dx","why":"Use Pythagoras."}],"solution":["Δx = {dx}, Δy = {=-dy}.","d = √({dx}² + {dy}²) = {d}."]}],"concept":["|AB| = √((x₂−x₁)² + (y₂−y₁)²)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M2.1.p010', pg_temp.tid('csca_math', 2, 1), 'statement_pool', 2, 'csca', 'en', $j${"kind":"statement_pool","id":"PD.M2.1.p010","topic":"M2.1","level":2,"stems":{"pick_true":["Which function is identical to $y = x$?"],"pick_false":[]},"true":[{"text":"$y = \\sqrt[3]{x^3}$","why":"Same domain ℝ and same rule."},{"text":"$y = \\log_2 2^x$","why":"Domain ℝ, value x."}],"false":[{"text":"$y = \\sqrt{x^2}$","why":"That is |x|."},{"text":"$y = \\dfrac{x^2}{x}$","why":"Domain excludes 0."},{"text":"$y = (\\sqrt{x})^2$","why":"Domain x ≥ 0 only."},{"text":"$y = 2^{\\log_2 x}$","why":"Domain x > 0 only."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which function is identical to $y = x$?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$y = \\dfrac{x^2}{x}$"},{"key":"b","text":"$y = 2^{\\log_2 x}$"},{"key":"c","text":"$y = \\sqrt{x^2}$"},{"key":"d","text":"$y = \\log_2 2^x$"}]$j$::jsonb, 'engine:PD.M2.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which function is identical to $y = x$?$j$ and x.options = $j$[{"key":"a","text":"$y = \\dfrac{x^2}{x}$"},{"key":"b","text":"$y = 2^{\\log_2 x}$"},{"key":"c","text":"$y = \\sqrt{x^2}$"},{"key":"d","text":"$y = \\log_2 2^x$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Domain ℝ, value x.

Why not the others:
- **A:** False: Domain excludes 0.
- **B:** False: Domain x > 0 only.
- **C:** False: That is |x|.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which function is identical to $y = x$?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$y = \\log_2 2^x$"},{"key":"b","text":"$y = 2^{\\log_2 x}$"},{"key":"c","text":"$y = (\\sqrt{x})^2$"},{"key":"d","text":"$y = \\sqrt{x^2}$"}]$j$::jsonb, 'engine:PD.M2.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which function is identical to $y = x$?$j$ and x.options = $j$[{"key":"a","text":"$y = \\log_2 2^x$"},{"key":"b","text":"$y = 2^{\\log_2 x}$"},{"key":"c","text":"$y = (\\sqrt{x})^2$"},{"key":"d","text":"$y = \\sqrt{x^2}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Domain ℝ, value x.

Why not the others:
- **B:** False: Domain x > 0 only.
- **C:** False: Domain x ≥ 0 only.
- **D:** False: That is |x|.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which function is identical to $y = x$?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$y = \\dfrac{x^2}{x}$"},{"key":"b","text":"$y = \\log_2 2^x$"},{"key":"c","text":"$y = (\\sqrt{x})^2$"},{"key":"d","text":"$y = 2^{\\log_2 x}$"}]$j$::jsonb, 'engine:PD.M2.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which function is identical to $y = x$?$j$ and x.options = $j$[{"key":"a","text":"$y = \\dfrac{x^2}{x}$"},{"key":"b","text":"$y = \\log_2 2^x$"},{"key":"c","text":"$y = (\\sqrt{x})^2$"},{"key":"d","text":"$y = 2^{\\log_2 x}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Domain ℝ, value x.

Why not the others:
- **A:** False: Domain excludes 0.
- **C:** False: Domain x ≥ 0 only.
- **D:** False: Domain x > 0 only.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which function is identical to $y = x$?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$y = \\sqrt{x^2}$"},{"key":"b","text":"$y = \\dfrac{x^2}{x}$"},{"key":"c","text":"$y = (\\sqrt{x})^2$"},{"key":"d","text":"$y = \\log_2 2^x$"}]$j$::jsonb, 'engine:PD.M2.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which function is identical to $y = x$?$j$ and x.options = $j$[{"key":"a","text":"$y = \\sqrt{x^2}$"},{"key":"b","text":"$y = \\dfrac{x^2}{x}$"},{"key":"c","text":"$y = (\\sqrt{x})^2$"},{"key":"d","text":"$y = \\log_2 2^x$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Domain ℝ, value x.

Why not the others:
- **A:** False: That is |x|.
- **B:** False: Domain excludes 0.
- **C:** False: Domain x ≥ 0 only.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which function is identical to $y = x$?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$y = (\\sqrt{x})^2$"},{"key":"b","text":"$y = \\dfrac{x^2}{x}$"},{"key":"c","text":"$y = \\sqrt[3]{x^3}$"},{"key":"d","text":"$y = \\sqrt{x^2}$"}]$j$::jsonb, 'engine:PD.M2.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which function is identical to $y = x$?$j$ and x.options = $j$[{"key":"a","text":"$y = (\\sqrt{x})^2$"},{"key":"b","text":"$y = \\dfrac{x^2}{x}$"},{"key":"c","text":"$y = \\sqrt[3]{x^3}$"},{"key":"d","text":"$y = \\sqrt{x^2}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Same domain ℝ and same rule.

Why not the others:
- **A:** False: Domain x ≥ 0 only.
- **B:** False: Domain excludes 0.
- **D:** False: That is |x|.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which function is identical to $y = x$?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$y = 2^{\\log_2 x}$"},{"key":"b","text":"$y = \\sqrt{x^2}$"},{"key":"c","text":"$y = \\dfrac{x^2}{x}$"},{"key":"d","text":"$y = \\sqrt[3]{x^3}$"}]$j$::jsonb, 'engine:PD.M2.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which function is identical to $y = x$?$j$ and x.options = $j$[{"key":"a","text":"$y = 2^{\\log_2 x}$"},{"key":"b","text":"$y = \\sqrt{x^2}$"},{"key":"c","text":"$y = \\dfrac{x^2}{x}$"},{"key":"d","text":"$y = \\sqrt[3]{x^3}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Same domain ℝ and same rule.

Why not the others:
- **A:** False: Domain x > 0 only.
- **B:** False: That is |x|.
- **C:** False: Domain excludes 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which function is identical to $y = x$?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$y = (\\sqrt{x})^2$"},{"key":"b","text":"$y = \\sqrt[3]{x^3}$"},{"key":"c","text":"$y = 2^{\\log_2 x}$"},{"key":"d","text":"$y = \\sqrt{x^2}$"}]$j$::jsonb, 'engine:PD.M2.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which function is identical to $y = x$?$j$ and x.options = $j$[{"key":"a","text":"$y = (\\sqrt{x})^2$"},{"key":"b","text":"$y = \\sqrt[3]{x^3}$"},{"key":"c","text":"$y = 2^{\\log_2 x}$"},{"key":"d","text":"$y = \\sqrt{x^2}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Same domain ℝ and same rule.

Why not the others:
- **A:** False: Domain x ≥ 0 only.
- **C:** False: Domain x > 0 only.
- **D:** False: That is |x|.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which function is identical to $y = x$?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$y = (\\sqrt{x})^2$"},{"key":"b","text":"$y = 2^{\\log_2 x}$"},{"key":"c","text":"$y = \\sqrt[3]{x^3}$"},{"key":"d","text":"$y = \\dfrac{x^2}{x}$"}]$j$::jsonb, 'engine:PD.M2.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which function is identical to $y = x$?$j$ and x.options = $j$[{"key":"a","text":"$y = (\\sqrt{x})^2$"},{"key":"b","text":"$y = 2^{\\log_2 x}$"},{"key":"c","text":"$y = \\sqrt[3]{x^3}$"},{"key":"d","text":"$y = \\dfrac{x^2}{x}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Same domain ℝ and same rule.

Why not the others:
- **A:** False: Domain x ≥ 0 only.
- **B:** False: Domain x > 0 only.
- **D:** False: Domain excludes 0.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M2.5.t010', pg_temp.tid('csca_math', 2, 5), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"PD.M2.5.t010","topic":"M2.5","level":2,"contexts":[{"a":"1.7^{2.5}","b":"1.7^{3}","r":"<","why":"y = 1.7ˣ is increasing and 2.5 < 3."},{"a":"0.8^{-0.1}","b":"0.8^{-0.2}","r":"<","why":"y = 0.8ˣ is decreasing and −0.1 > −0.2."},{"a":"2^{0.3}","b":"0.3^{2}","r":">","why":"2^0.3 > 1 while 0.3² = 0.09 < 1."},{"a":"\\left(\\frac{1}{2}\\right)^{3}","b":"\\left(\\frac{1}{2}\\right)^{2}","r":"<","why":"Base below 1: larger exponent, smaller value."},{"a":"3^{0.5}","b":"3^{-0.5}","r":">","why":"y = 3ˣ is increasing."},{"a":"0.9^{0}","b":"0.9^{1.5}","r":">","why":"0.9⁰ = 1 and 0.9^1.5 < 1."}],"variants":[{"stems":["Compare: ${a}$ __ ${b}$"],"answer_text":"${a} {r} {b}$","distractors":[{"text":"${a} = {b}$","why":"{why}"},{"text":"${b} {r} {a}$","why":"{why}"},{"text":"cannot be determined","why":"{why}"}],"solution":["{why}"]}],"concept":["aˣ increases if a > 1, decreases if 0 < a < 1; compare with 1 when bases differ."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M2.8.t020', pg_temp.tid('csca_math', 2, 8), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"PD.M2.8.t020","topic":"M2.8","level":2,"contexts":[{"e":"\\cos 75^\\circ","v":"\\dfrac{\\sqrt{6}-\\sqrt{2}}{4}","w":"\\dfrac{\\sqrt{6}+\\sqrt{2}}{4}","x":"\\dfrac{\\sqrt{2}-\\sqrt{6}}{4}","y":"\\dfrac{\\sqrt{3}-1}{2}"},{"e":"\\cos 15^\\circ","v":"\\dfrac{\\sqrt{6}+\\sqrt{2}}{4}","w":"\\dfrac{\\sqrt{6}-\\sqrt{2}}{4}","x":"\\dfrac{\\sqrt{3}+1}{2}","y":"\\dfrac{\\sqrt{2}}{4}"},{"e":"\\sin 75^\\circ","v":"\\dfrac{\\sqrt{6}+\\sqrt{2}}{4}","w":"\\dfrac{\\sqrt{6}-\\sqrt{2}}{4}","x":"\\dfrac{\\sqrt{3}+1}{2}","y":"\\dfrac{\\sqrt{2}}{4}"},{"e":"\\sin 15^\\circ","v":"\\dfrac{\\sqrt{6}-\\sqrt{2}}{4}","w":"\\dfrac{\\sqrt{6}+\\sqrt{2}}{4}","x":"\\dfrac{\\sqrt{3}-1}{2}","y":"\\dfrac{\\sqrt{2}-\\sqrt{6}}{4}"},{"e":"\\cos 45^\\circ\\cos 15^\\circ - \\sin 45^\\circ\\sin 15^\\circ","v":"\\dfrac{1}{2}","w":"\\dfrac{\\sqrt{3}}{2}","x":"-\\dfrac{1}{2}","y":"\\dfrac{\\sqrt{2}}{2}"},{"e":"\\sin 20^\\circ\\cos 10^\\circ + \\cos 20^\\circ\\sin 10^\\circ","v":"\\dfrac{1}{2}","w":"\\dfrac{\\sqrt{3}}{2}","x":"\\dfrac{\\sqrt{2}}{2}","y":"-\\dfrac{1}{2}"}],"variants":[{"stems":["Find ${e}$ (no calculator)."],"answer_text":"${v}$","distractors":[{"text":"${w}$","why":"cos(A ± B) = cosA cosB ∓ sinA sinB — watch the sign."},{"text":"${x}$","why":"Use 45° ± 30° and the exact values."},{"text":"${y}$","why":"Expand with the sum/difference formula."}],"solution":["Write as a sum/difference of 30°, 45°, 60° and use cos(A±B) = cosAcosB ∓ sinAsinB, sin(A±B) = sinAcosB ± cosAsinB.","= ${v}$."]}],"concept":["Sum/difference formulas with special angles."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find $\cos 75^\circ$ (no calculator).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\dfrac{\\sqrt{2}-\\sqrt{6}}{4}$"},{"key":"b","text":"$\\dfrac{\\sqrt{6}-\\sqrt{2}}{4}$"},{"key":"c","text":"$\\dfrac{\\sqrt{3}-1}{2}$"},{"key":"d","text":"$\\dfrac{\\sqrt{6}+\\sqrt{2}}{4}$"}]$j$::jsonb, 'engine:PD.M2.8.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 8) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find $\cos 75^\circ$ (no calculator).$j$ and x.options = $j$[{"key":"a","text":"$\\dfrac{\\sqrt{2}-\\sqrt{6}}{4}$"},{"key":"b","text":"$\\dfrac{\\sqrt{6}-\\sqrt{2}}{4}$"},{"key":"c","text":"$\\dfrac{\\sqrt{3}-1}{2}$"},{"key":"d","text":"$\\dfrac{\\sqrt{6}+\\sqrt{2}}{4}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Write as a sum/difference of 30°, 45°, 60° and use cos(A±B) = cosAcosB ∓ sinAsinB, sin(A±B) = sinAcosB ± cosAsinB.
= $\dfrac{\sqrt{6}-\sqrt{2}}{4}$.

Why not the others:
- **A:** Use 45° ± 30° and the exact values.
- **C:** Expand with the sum/difference formula.
- **D:** cos(A ± B) = cosA cosB ∓ sinA sinB — watch the sign.

> Sum/difference formulas with special angles.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find $\sin 20^\circ\cos 10^\circ + \cos 20^\circ\sin 10^\circ$ (no calculator).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\dfrac{1}{2}$"},{"key":"b","text":"$-\\dfrac{1}{2}$"},{"key":"c","text":"$\\dfrac{\\sqrt{2}}{2}$"},{"key":"d","text":"$\\dfrac{\\sqrt{3}}{2}$"}]$j$::jsonb, 'engine:PD.M2.8.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 8) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find $\sin 20^\circ\cos 10^\circ + \cos 20^\circ\sin 10^\circ$ (no calculator).$j$ and x.options = $j$[{"key":"a","text":"$\\dfrac{1}{2}$"},{"key":"b","text":"$-\\dfrac{1}{2}$"},{"key":"c","text":"$\\dfrac{\\sqrt{2}}{2}$"},{"key":"d","text":"$\\dfrac{\\sqrt{3}}{2}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Write as a sum/difference of 30°, 45°, 60° and use cos(A±B) = cosAcosB ∓ sinAsinB, sin(A±B) = sinAcosB ± cosAsinB.
= $\dfrac{1}{2}$.

Why not the others:
- **B:** Expand with the sum/difference formula.
- **C:** Use 45° ± 30° and the exact values.
- **D:** cos(A ± B) = cosA cosB ∓ sinA sinB — watch the sign.

> Sum/difference formulas with special angles.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find $\sin 75^\circ$ (no calculator).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\dfrac{\\sqrt{2}}{4}$"},{"key":"b","text":"$\\dfrac{\\sqrt{3}+1}{2}$"},{"key":"c","text":"$\\dfrac{\\sqrt{6}-\\sqrt{2}}{4}$"},{"key":"d","text":"$\\dfrac{\\sqrt{6}+\\sqrt{2}}{4}$"}]$j$::jsonb, 'engine:PD.M2.8.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 8) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find $\sin 75^\circ$ (no calculator).$j$ and x.options = $j$[{"key":"a","text":"$\\dfrac{\\sqrt{2}}{4}$"},{"key":"b","text":"$\\dfrac{\\sqrt{3}+1}{2}$"},{"key":"c","text":"$\\dfrac{\\sqrt{6}-\\sqrt{2}}{4}$"},{"key":"d","text":"$\\dfrac{\\sqrt{6}+\\sqrt{2}}{4}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Write as a sum/difference of 30°, 45°, 60° and use cos(A±B) = cosAcosB ∓ sinAsinB, sin(A±B) = sinAcosB ± cosAsinB.
= $\dfrac{\sqrt{6}+\sqrt{2}}{4}$.

Why not the others:
- **A:** Expand with the sum/difference formula.
- **B:** Use 45° ± 30° and the exact values.
- **C:** cos(A ± B) = cosA cosB ∓ sinA sinB — watch the sign.

> Sum/difference formulas with special angles.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find $\sin 15^\circ$ (no calculator).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\dfrac{\\sqrt{3}-1}{2}$"},{"key":"b","text":"$\\dfrac{\\sqrt{6}+\\sqrt{2}}{4}$"},{"key":"c","text":"$\\dfrac{\\sqrt{6}-\\sqrt{2}}{4}$"},{"key":"d","text":"$\\dfrac{\\sqrt{2}-\\sqrt{6}}{4}$"}]$j$::jsonb, 'engine:PD.M2.8.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 8) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find $\sin 15^\circ$ (no calculator).$j$ and x.options = $j$[{"key":"a","text":"$\\dfrac{\\sqrt{3}-1}{2}$"},{"key":"b","text":"$\\dfrac{\\sqrt{6}+\\sqrt{2}}{4}$"},{"key":"c","text":"$\\dfrac{\\sqrt{6}-\\sqrt{2}}{4}$"},{"key":"d","text":"$\\dfrac{\\sqrt{2}-\\sqrt{6}}{4}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Write as a sum/difference of 30°, 45°, 60° and use cos(A±B) = cosAcosB ∓ sinAsinB, sin(A±B) = sinAcosB ± cosAsinB.
= $\dfrac{\sqrt{6}-\sqrt{2}}{4}$.

Why not the others:
- **A:** Use 45° ± 30° and the exact values.
- **B:** cos(A ± B) = cosA cosB ∓ sinA sinB — watch the sign.
- **D:** Expand with the sum/difference formula.

> Sum/difference formulas with special angles.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find $\cos 15^\circ$ (no calculator).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\dfrac{\\sqrt{2}}{4}$"},{"key":"b","text":"$\\dfrac{\\sqrt{6}+\\sqrt{2}}{4}$"},{"key":"c","text":"$\\dfrac{\\sqrt{6}-\\sqrt{2}}{4}$"},{"key":"d","text":"$\\dfrac{\\sqrt{3}+1}{2}$"}]$j$::jsonb, 'engine:PD.M2.8.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 8) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find $\cos 15^\circ$ (no calculator).$j$ and x.options = $j$[{"key":"a","text":"$\\dfrac{\\sqrt{2}}{4}$"},{"key":"b","text":"$\\dfrac{\\sqrt{6}+\\sqrt{2}}{4}$"},{"key":"c","text":"$\\dfrac{\\sqrt{6}-\\sqrt{2}}{4}$"},{"key":"d","text":"$\\dfrac{\\sqrt{3}+1}{2}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Write as a sum/difference of 30°, 45°, 60° and use cos(A±B) = cosAcosB ∓ sinAsinB, sin(A±B) = sinAcosB ± cosAsinB.
= $\dfrac{\sqrt{6}+\sqrt{2}}{4}$.

Why not the others:
- **A:** Expand with the sum/difference formula.
- **C:** cos(A ± B) = cosA cosB ∓ sinA sinB — watch the sign.
- **D:** Use 45° ± 30° and the exact values.

> Sum/difference formulas with special angles.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find $\cos 45^\circ\cos 15^\circ - \sin 45^\circ\sin 15^\circ$ (no calculator).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\dfrac{\\sqrt{3}}{2}$"},{"key":"b","text":"$-\\dfrac{1}{2}$"},{"key":"c","text":"$\\dfrac{\\sqrt{2}}{2}$"},{"key":"d","text":"$\\dfrac{1}{2}$"}]$j$::jsonb, 'engine:PD.M2.8.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 8) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find $\cos 45^\circ\cos 15^\circ - \sin 45^\circ\sin 15^\circ$ (no calculator).$j$ and x.options = $j$[{"key":"a","text":"$\\dfrac{\\sqrt{3}}{2}$"},{"key":"b","text":"$-\\dfrac{1}{2}$"},{"key":"c","text":"$\\dfrac{\\sqrt{2}}{2}$"},{"key":"d","text":"$\\dfrac{1}{2}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Write as a sum/difference of 30°, 45°, 60° and use cos(A±B) = cosAcosB ∓ sinAsinB, sin(A±B) = sinAcosB ± cosAsinB.
= $\dfrac{1}{2}$.

Why not the others:
- **A:** cos(A ± B) = cosA cosB ∓ sinA sinB — watch the sign.
- **B:** Use 45° ± 30° and the exact values.
- **C:** Expand with the sum/difference formula.

> Sum/difference formulas with special angles.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M3.7.t020', pg_temp.tid('csca_math', 3, 7), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"PD.M3.7.t020","topic":"M3.7","level":2,"contexts":[{"e":"(1+i)^2","v":"2i","a":"2","b":"-2i","c":"2+2i"},{"e":"(1-i)^2","v":"-2i","a":"2i","b":"-2","c":"2-2i"},{"e":"i^{2026}","v":"-1","a":"1","b":"i","c":"-i"},{"e":"i^{7}","v":"-i","a":"i","b":"1","c":"-1"},{"e":"(1+i)^4","v":"-4","a":"4","b":"4i","c":"-4i"},{"e":"\\dfrac{2}{1-i}","v":"1+i","a":"1-i","b":"2+2i","c":"-1+i"}],"variants":[{"stems":["Compute ${e}$."],"answer_text":"${v}$","distractors":[{"text":"${a}$","why":"i² = −1; powers of i repeat every 4: i, −1, −i, 1."},{"text":"${b}$","why":"Expand carefully: (a+b)² = a² + 2ab + b²."},{"text":"${c}$","why":"Multiply top and bottom by the conjugate."}],"solution":["Use i² = −1 (and the 4-cycle of iⁿ, or the conjugate).","= ${v}$."]}],"concept":["iⁿ cycles i, −1, −i, 1; divide by multiplying by the conjugate."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M3.6.t020', pg_temp.tid('csca_math', 3, 6), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"PD.M3.6.t020","topic":"M3.6","level":2,"vars":{"p1":{"int":[-3,3]},"p2":{"int":[-3,3]},"d1":{"int":[1,3]},"d2":{"int":[-3,3]}},"derived":{"a1":"p1-d1","a2":"p2-d2","b1":"p1+d1","b2":"p2+d2"},"variants":[{"stems":["O is the origin, A({a1}, {a2}), B({b1}, {b2}), and P is the midpoint of AB. Then $\\vec{OP}$ ="],"answer_text":"({p1}, {p2})","distractors":[{"text":"({=2*p1}, {=2*p2})","why":"OP = ½(OA + OB)."},{"text":"({d1}, {d2})","why":"That is ½AB, not OP."},{"text":"({=2*d1}, {=2*d2})","why":"That is AB."}],"solution":["$\\vec{OP} = \\frac{1}{2}(\\vec{OA} + \\vec{OB})$.","= ({p1}, {p2})."]}],"concept":["Midpoint: OP = ½(OA + OB)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$O is the origin, A(0, 4), B(2, 2), and P is the midpoint of AB. Then $\vec{OP}$ =$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"(2, −2)"},{"key":"b","text":"(1, 3)"},{"key":"c","text":"(2, 6)"},{"key":"d","text":"(1, −1)"}]$j$::jsonb, 'engine:PD.M3.6.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$O is the origin, A(0, 4), B(2, 2), and P is the midpoint of AB. Then $\vec{OP}$ =$j$ and x.options = $j$[{"key":"a","text":"(2, −2)"},{"key":"b","text":"(1, 3)"},{"key":"c","text":"(2, 6)"},{"key":"d","text":"(1, −1)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$\vec{OP} = \frac{1}{2}(\vec{OA} + \vec{OB})$.
= (1, 3).

Why not the others:
- **A:** That is AB.
- **C:** OP = ½(OA + OB).
- **D:** That is ½AB, not OP.

> Midpoint: OP = ½(OA + OB).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$O is the origin, A(−4, −1), B(0, −5), and P is the midpoint of AB. Then $\vec{OP}$ =$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"(−2, −3)"},{"key":"b","text":"(4, −4)"},{"key":"c","text":"(−4, −6)"},{"key":"d","text":"(2, −2)"}]$j$::jsonb, 'engine:PD.M3.6.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$O is the origin, A(−4, −1), B(0, −5), and P is the midpoint of AB. Then $\vec{OP}$ =$j$ and x.options = $j$[{"key":"a","text":"(−2, −3)"},{"key":"b","text":"(4, −4)"},{"key":"c","text":"(−4, −6)"},{"key":"d","text":"(2, −2)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$$\vec{OP} = \frac{1}{2}(\vec{OA} + \vec{OB})$.
= (−2, −3).

Why not the others:
- **B:** That is AB.
- **C:** OP = ½(OA + OB).
- **D:** That is ½AB, not OP.

> Midpoint: OP = ½(OA + OB).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$O is the origin, A(−2, 1), B(4, 1), and P is the midpoint of AB. Then $\vec{OP}$ =$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"(2, 2)"},{"key":"b","text":"(6, 0)"},{"key":"c","text":"(3, 0)"},{"key":"d","text":"(1, 1)"}]$j$::jsonb, 'engine:PD.M3.6.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$O is the origin, A(−2, 1), B(4, 1), and P is the midpoint of AB. Then $\vec{OP}$ =$j$ and x.options = $j$[{"key":"a","text":"(2, 2)"},{"key":"b","text":"(6, 0)"},{"key":"c","text":"(3, 0)"},{"key":"d","text":"(1, 1)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$$\vec{OP} = \frac{1}{2}(\vec{OA} + \vec{OB})$.
= (1, 1).

Why not the others:
- **A:** OP = ½(OA + OB).
- **B:** That is AB.
- **C:** That is ½AB, not OP.

> Midpoint: OP = ½(OA + OB).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$O is the origin, A(−4, 6), B(2, 0), and P is the midpoint of AB. Then $\vec{OP}$ =$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"(6, −6)"},{"key":"b","text":"(−2, 6)"},{"key":"c","text":"(−1, 3)"},{"key":"d","text":"(3, −3)"}]$j$::jsonb, 'engine:PD.M3.6.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$O is the origin, A(−4, 6), B(2, 0), and P is the midpoint of AB. Then $\vec{OP}$ =$j$ and x.options = $j$[{"key":"a","text":"(6, −6)"},{"key":"b","text":"(−2, 6)"},{"key":"c","text":"(−1, 3)"},{"key":"d","text":"(3, −3)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$\vec{OP} = \frac{1}{2}(\vec{OA} + \vec{OB})$.
= (−1, 3).

Why not the others:
- **A:** That is AB.
- **B:** OP = ½(OA + OB).
- **D:** That is ½AB, not OP.

> Midpoint: OP = ½(OA + OB).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$O is the origin, A(−4, 3), B(−2, −3), and P is the midpoint of AB. Then $\vec{OP}$ =$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"(2, −6)"},{"key":"b","text":"(−6, 0)"},{"key":"c","text":"(−3, 0)"},{"key":"d","text":"(1, −3)"}]$j$::jsonb, 'engine:PD.M3.6.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$O is the origin, A(−4, 3), B(−2, −3), and P is the midpoint of AB. Then $\vec{OP}$ =$j$ and x.options = $j$[{"key":"a","text":"(2, −6)"},{"key":"b","text":"(−6, 0)"},{"key":"c","text":"(−3, 0)"},{"key":"d","text":"(1, −3)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$\vec{OP} = \frac{1}{2}(\vec{OA} + \vec{OB})$.
= (−3, 0).

Why not the others:
- **A:** That is AB.
- **B:** OP = ½(OA + OB).
- **D:** That is ½AB, not OP.

> Midpoint: OP = ½(OA + OB).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$O is the origin, A(0, 3), B(2, −1), and P is the midpoint of AB. Then $\vec{OP}$ =$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"(2, −4)"},{"key":"b","text":"(2, 2)"},{"key":"c","text":"(1, −2)"},{"key":"d","text":"(1, 1)"}]$j$::jsonb, 'engine:PD.M3.6.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$O is the origin, A(0, 3), B(2, −1), and P is the midpoint of AB. Then $\vec{OP}$ =$j$ and x.options = $j$[{"key":"a","text":"(2, −4)"},{"key":"b","text":"(2, 2)"},{"key":"c","text":"(1, −2)"},{"key":"d","text":"(1, 1)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$$\vec{OP} = \frac{1}{2}(\vec{OA} + \vec{OB})$.
= (1, 1).

Why not the others:
- **A:** That is AB.
- **B:** OP = ½(OA + OB).
- **C:** That is ½AB, not OP.

> Midpoint: OP = ½(OA + OB).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$O is the origin, A(−3, 2), B(1, 0), and P is the midpoint of AB. Then $\vec{OP}$ =$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"(2, −1)"},{"key":"b","text":"(−1, 1)"},{"key":"c","text":"(−2, 2)"},{"key":"d","text":"(4, −2)"}]$j$::jsonb, 'engine:PD.M3.6.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$O is the origin, A(−3, 2), B(1, 0), and P is the midpoint of AB. Then $\vec{OP}$ =$j$ and x.options = $j$[{"key":"a","text":"(2, −1)"},{"key":"b","text":"(−1, 1)"},{"key":"c","text":"(−2, 2)"},{"key":"d","text":"(4, −2)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$\vec{OP} = \frac{1}{2}(\vec{OA} + \vec{OB})$.
= (−1, 1).

Why not the others:
- **A:** That is ½AB, not OP.
- **C:** OP = ½(OA + OB).
- **D:** That is AB.

> Midpoint: OP = ½(OA + OB).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$O is the origin, A(−1, 1), B(5, 5), and P is the midpoint of AB. Then $\vec{OP}$ =$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"(6, 4)"},{"key":"b","text":"(2, 3)"},{"key":"c","text":"(4, 6)"},{"key":"d","text":"(3, 2)"}]$j$::jsonb, 'engine:PD.M3.6.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$O is the origin, A(−1, 1), B(5, 5), and P is the midpoint of AB. Then $\vec{OP}$ =$j$ and x.options = $j$[{"key":"a","text":"(6, 4)"},{"key":"b","text":"(2, 3)"},{"key":"c","text":"(4, 6)"},{"key":"d","text":"(3, 2)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$\vec{OP} = \frac{1}{2}(\vec{OA} + \vec{OB})$.
= (2, 3).

Why not the others:
- **A:** That is AB.
- **C:** OP = ½(OA + OB).
- **D:** That is ½AB, not OP.

> Midpoint: OP = ½(OA + OB).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$O is the origin, A(−1, 2), B(5, 2), and P is the midpoint of AB. Then $\vec{OP}$ =$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"(6, 0)"},{"key":"b","text":"(2, 2)"},{"key":"c","text":"(4, 4)"},{"key":"d","text":"(3, 0)"}]$j$::jsonb, 'engine:PD.M3.6.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$O is the origin, A(−1, 2), B(5, 2), and P is the midpoint of AB. Then $\vec{OP}$ =$j$ and x.options = $j$[{"key":"a","text":"(6, 0)"},{"key":"b","text":"(2, 2)"},{"key":"c","text":"(4, 4)"},{"key":"d","text":"(3, 0)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$\vec{OP} = \frac{1}{2}(\vec{OA} + \vec{OB})$.
= (2, 2).

Why not the others:
- **A:** That is AB.
- **C:** OP = ½(OA + OB).
- **D:** That is ½AB, not OP.

> Midpoint: OP = ½(OA + OB).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$O is the origin, A(−5, −1), B(1, −1), and P is the midpoint of AB. Then $\vec{OP}$ =$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"(3, 0)"},{"key":"b","text":"(−4, −2)"},{"key":"c","text":"(6, 0)"},{"key":"d","text":"(−2, −1)"}]$j$::jsonb, 'engine:PD.M3.6.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$O is the origin, A(−5, −1), B(1, −1), and P is the midpoint of AB. Then $\vec{OP}$ =$j$ and x.options = $j$[{"key":"a","text":"(3, 0)"},{"key":"b","text":"(−4, −2)"},{"key":"c","text":"(6, 0)"},{"key":"d","text":"(−2, −1)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$$\vec{OP} = \frac{1}{2}(\vec{OA} + \vec{OB})$.
= (−2, −1).

Why not the others:
- **A:** That is ½AB, not OP.
- **B:** OP = ½(OA + OB).
- **C:** That is AB.

> Midpoint: OP = ½(OA + OB).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$O is the origin, A(−1, 1), B(5, −1), and P is the midpoint of AB. Then $\vec{OP}$ =$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"(2, 0)"},{"key":"b","text":"(4, 0)"},{"key":"c","text":"(3, −1)"},{"key":"d","text":"(6, −2)"}]$j$::jsonb, 'engine:PD.M3.6.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$O is the origin, A(−1, 1), B(5, −1), and P is the midpoint of AB. Then $\vec{OP}$ =$j$ and x.options = $j$[{"key":"a","text":"(2, 0)"},{"key":"b","text":"(4, 0)"},{"key":"c","text":"(3, −1)"},{"key":"d","text":"(6, −2)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$$\vec{OP} = \frac{1}{2}(\vec{OA} + \vec{OB})$.
= (2, 0).

Why not the others:
- **B:** OP = ½(OA + OB).
- **C:** That is ½AB, not OP.
- **D:** That is AB.

> Midpoint: OP = ½(OA + OB).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$O is the origin, A(0, −1), B(6, 5), and P is the midpoint of AB. Then $\vec{OP}$ =$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"(6, 6)"},{"key":"b","text":"(3, 2)"},{"key":"c","text":"(6, 4)"},{"key":"d","text":"(3, 3)"}]$j$::jsonb, 'engine:PD.M3.6.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$O is the origin, A(0, −1), B(6, 5), and P is the midpoint of AB. Then $\vec{OP}$ =$j$ and x.options = $j$[{"key":"a","text":"(6, 6)"},{"key":"b","text":"(3, 2)"},{"key":"c","text":"(6, 4)"},{"key":"d","text":"(3, 3)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$\vec{OP} = \frac{1}{2}(\vec{OA} + \vec{OB})$.
= (3, 2).

Why not the others:
- **A:** That is AB.
- **C:** OP = ½(OA + OB).
- **D:** That is ½AB, not OP.

> Midpoint: OP = ½(OA + OB).$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M4.2.t020', pg_temp.tid('csca_math', 4, 2), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"PD.M4.2.t020","topic":"M4.2","level":2,"contexts":[{"n":12,"k":3,"w":"the Chinese zodiac's 12 animals","a":"$\\frac{55}{72}$","b":"$\\frac{1}{144}$","c":"$\\frac{17}{72}$","d":"$\\frac{11}{12}$"},{"n":6,"k":3,"w":"the 6 faces of a die","a":"$\\frac{5}{9}$","b":"$\\frac{1}{36}$","c":"$\\frac{4}{9}$","d":"$\\frac{5}{6}$"},{"n":10,"k":3,"w":"the digits 0–9","a":"$\\frac{18}{25}$","b":"$\\frac{1}{100}$","c":"$\\frac{7}{25}$","d":"$\\frac{9}{10}$"},{"n":5,"k":3,"w":"5 different colours","a":"$\\frac{12}{25}$","b":"$\\frac{1}{25}$","c":"$\\frac{13}{25}$","d":"$\\frac{4}{5}$"},{"n":4,"k":3,"w":"4 different doors","a":"$\\frac{3}{8}$","b":"$\\frac{1}{16}$","c":"$\\frac{5}{8}$","d":"$\\frac{3}{4}$"}],"variants":[{"stems":["Each of {k} people independently picks one of {w} at random. What is the probability that they all pick DIFFERENT ones?"],"answer_text":"{a}","distractors":[{"text":"{b}","why":"That is the probability that they all pick the SAME one."},{"text":"{c}","why":"That is 'at least two the same'."},{"text":"{d}","why":"Multiply for every person: n(n−1)…/nᵏ."}],"solution":["Total = {n} to the power {k} ordered outcomes; all different: {n}×{=n-1}×… ({k} factors).","P = {a}."]}],"concept":["Ordered outcomes: total nᵏ, all different n(n−1)…(n−k+1)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
-- audit correction: these foundation items ARE real-exam types (special-angle values, exponent rules, quadratics, units, resultant range, graph meaning) → back in the bank
update questions set review_status='approved' where review_status='rejected' and (source_note similar to '(engine:|csca-prep · )(M0.7.t006|M0.7.t008|M0.7.t101|M0.7.sp001|PD.M0.2.t001|PD.M0.2.t002|PD.M0.5.t001|PD.P0.2.t001|PD.P0.2.t002|PD.P0.1.q001|PD.P0.1.q002|PD.P0.3.q001|PD.P0.3.q002)%');
