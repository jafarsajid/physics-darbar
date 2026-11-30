-- CSCA Maths batch 2: engine items + bank snapshots (part A).
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M3.1.t003', pg_temp.tid('csca_math', 3, 1), 'template', 1, 'csca', 'en', $j${"kind":"template","id":"PD.M3.1.t003","topic":"M3.1","level":1,"vars":{"x1":{"int":[-5,5]},"y1":{"int":[-5,5]},"dx":{"set":[1,2,3,4]},"dy":{"int":[-8,8]}},"derived":{"k":"dy/dx"},"constraints":["dy != 0","isInt(k) || isInt(2*k)"],"variants":[{"stems":["Find the slope of the line through A({x1}, {y1}) and B({=x1+dx}, {=y1+dy})."],"answer":"k","format":"frac","distractors":[{"expr":"dx/dy","why":"Slope = Δy/Δx (rise over run), not Δx/Δy."},{"expr":"-k","why":"Δy = {dy}, Δx = {dx}: keep the signs."},{"expr":"-1/k","why":"That is the perpendicular slope."}],"solution":["k = (y₂ − y₁)/(x₂ − x₁) = {dy}/{dx}.","= {=k|frac}."]}],"concept":["k = (y₂ − y₁)/(x₂ − x₁) = tan α."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the slope of the line through A(−4, 0) and B(0, 4).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1"},{"key":"b","text":"2"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"−1"}]$j$::jsonb, 'engine:PD.M3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the slope of the line through A(−4, 0) and B(0, 4).$j$ and x.options = $j$[{"key":"a","text":"1"},{"key":"b","text":"2"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"−1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$k = (y₂ − y₁)/(x₂ − x₁) = 4/4.
= 1.

Why not the others:
- **B:** A common slip value — recheck each step.
- **C:** A common slip value — recheck each step.
- **D:** Δy = 4, Δx = 4: keep the signs.

> k = (y₂ − y₁)/(x₂ − x₁) = tan α.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the slope of the line through A(−3, −3) and B(−2, 4).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"7"},{"key":"b","text":"$-\\frac{1}{7}$"},{"key":"c","text":"$\\frac{1}{7}$"},{"key":"d","text":"−7"}]$j$::jsonb, 'engine:PD.M3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the slope of the line through A(−3, −3) and B(−2, 4).$j$ and x.options = $j$[{"key":"a","text":"7"},{"key":"b","text":"$-\\frac{1}{7}$"},{"key":"c","text":"$\\frac{1}{7}$"},{"key":"d","text":"−7"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$k = (y₂ − y₁)/(x₂ − x₁) = 7/1.
= 7.

Why not the others:
- **B:** That is the perpendicular slope.
- **C:** Slope = Δy/Δx (rise over run), not Δx/Δy.
- **D:** Δy = 7, Δx = 1: keep the signs.

> k = (y₂ − y₁)/(x₂ − x₁) = tan α.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the slope of the line through A(−3, −4) and B(−2, −7).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−3"},{"key":"b","text":"$-\\frac{1}{3}$"},{"key":"c","text":"$\\frac{1}{3}$"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:PD.M3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the slope of the line through A(−3, −4) and B(−2, −7).$j$ and x.options = $j$[{"key":"a","text":"−3"},{"key":"b","text":"$-\\frac{1}{3}$"},{"key":"c","text":"$\\frac{1}{3}$"},{"key":"d","text":"3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$k = (y₂ − y₁)/(x₂ − x₁) = −3/1.
= −3.

Why not the others:
- **B:** Slope = Δy/Δx (rise over run), not Δx/Δy.
- **C:** That is the perpendicular slope.
- **D:** Δy = −3, Δx = 1: keep the signs.

> k = (y₂ − y₁)/(x₂ − x₁) = tan α.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the slope of the line through A(3, 0) and B(7, 8).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−2"},{"key":"b","text":"2"},{"key":"c","text":"$-\\frac{1}{2}$"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb, 'engine:PD.M3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the slope of the line through A(3, 0) and B(7, 8).$j$ and x.options = $j$[{"key":"a","text":"−2"},{"key":"b","text":"2"},{"key":"c","text":"$-\\frac{1}{2}$"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$k = (y₂ − y₁)/(x₂ − x₁) = 8/4.
= 2.

Why not the others:
- **A:** Δy = 8, Δx = 4: keep the signs.
- **C:** That is the perpendicular slope.
- **D:** Slope = Δy/Δx (rise over run), not Δx/Δy.

> k = (y₂ − y₁)/(x₂ − x₁) = tan α.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the slope of the line through A(0, −5) and B(2, −3).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1"},{"key":"b","text":"2"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"−1"}]$j$::jsonb, 'engine:PD.M3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the slope of the line through A(0, −5) and B(2, −3).$j$ and x.options = $j$[{"key":"a","text":"1"},{"key":"b","text":"2"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"−1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$k = (y₂ − y₁)/(x₂ − x₁) = 2/2.
= 1.

Why not the others:
- **B:** A common slip value — recheck each step.
- **C:** A common slip value — recheck each step.
- **D:** Δy = 2, Δx = 2: keep the signs.

> k = (y₂ − y₁)/(x₂ − x₁) = tan α.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the slope of the line through A(−1, −4) and B(1, −1).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$\\frac{3}{2}$"},{"key":"b","text":"$-\\frac{3}{2}$"},{"key":"c","text":"$\\frac{2}{3}$"},{"key":"d","text":"$-\\frac{2}{3}$"}]$j$::jsonb, 'engine:PD.M3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the slope of the line through A(−1, −4) and B(1, −1).$j$ and x.options = $j$[{"key":"a","text":"$\\frac{3}{2}$"},{"key":"b","text":"$-\\frac{3}{2}$"},{"key":"c","text":"$\\frac{2}{3}$"},{"key":"d","text":"$-\\frac{2}{3}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$k = (y₂ − y₁)/(x₂ − x₁) = 3/2.
= $\frac{3}{2}$.

Why not the others:
- **B:** Δy = 3, Δx = 2: keep the signs.
- **C:** Slope = Δy/Δx (rise over run), not Δx/Δy.
- **D:** That is the perpendicular slope.

> k = (y₂ − y₁)/(x₂ − x₁) = tan α.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the slope of the line through A(1, 2) and B(3, −4).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$-\\frac{1}{3}$"},{"key":"b","text":"$\\frac{1}{3}$"},{"key":"c","text":"3"},{"key":"d","text":"−3"}]$j$::jsonb, 'engine:PD.M3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the slope of the line through A(1, 2) and B(3, −4).$j$ and x.options = $j$[{"key":"a","text":"$-\\frac{1}{3}$"},{"key":"b","text":"$\\frac{1}{3}$"},{"key":"c","text":"3"},{"key":"d","text":"−3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$k = (y₂ − y₁)/(x₂ − x₁) = −6/2.
= −3.

Why not the others:
- **A:** Slope = Δy/Δx (rise over run), not Δx/Δy.
- **B:** That is the perpendicular slope.
- **C:** Δy = −6, Δx = 2: keep the signs.

> k = (y₂ − y₁)/(x₂ − x₁) = tan α.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the slope of the line through A(−1, 5) and B(1, 6).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−2"},{"key":"b","text":"2"},{"key":"c","text":"$-\\frac{1}{2}$"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb, 'engine:PD.M3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the slope of the line through A(−1, 5) and B(1, 6).$j$ and x.options = $j$[{"key":"a","text":"−2"},{"key":"b","text":"2"},{"key":"c","text":"$-\\frac{1}{2}$"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$k = (y₂ − y₁)/(x₂ − x₁) = 1/2.
= $\frac{1}{2}$.

Why not the others:
- **A:** That is the perpendicular slope.
- **B:** Slope = Δy/Δx (rise over run), not Δx/Δy.
- **C:** Δy = 1, Δx = 2: keep the signs.

> k = (y₂ − y₁)/(x₂ − x₁) = tan α.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the slope of the line through A(2, 1) and B(3, 2).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1"},{"key":"b","text":"−1"},{"key":"c","text":"2"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb, 'engine:PD.M3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the slope of the line through A(2, 1) and B(3, 2).$j$ and x.options = $j$[{"key":"a","text":"1"},{"key":"b","text":"−1"},{"key":"c","text":"2"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$k = (y₂ − y₁)/(x₂ − x₁) = 1/1.
= 1.

Why not the others:
- **B:** Δy = 1, Δx = 1: keep the signs.
- **C:** A common slip value — recheck each step.
- **D:** A common slip value — recheck each step.

> k = (y₂ − y₁)/(x₂ − x₁) = tan α.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the slope of the line through A(−3, −1) and B(−1, 2).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$-\\frac{3}{2}$"},{"key":"b","text":"$\\frac{2}{3}$"},{"key":"c","text":"$\\frac{3}{2}$"},{"key":"d","text":"$-\\frac{2}{3}$"}]$j$::jsonb, 'engine:PD.M3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the slope of the line through A(−3, −1) and B(−1, 2).$j$ and x.options = $j$[{"key":"a","text":"$-\\frac{3}{2}$"},{"key":"b","text":"$\\frac{2}{3}$"},{"key":"c","text":"$\\frac{3}{2}$"},{"key":"d","text":"$-\\frac{2}{3}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$k = (y₂ − y₁)/(x₂ − x₁) = 3/2.
= $\frac{3}{2}$.

Why not the others:
- **A:** Δy = 3, Δx = 2: keep the signs.
- **B:** Slope = Δy/Δx (rise over run), not Δx/Δy.
- **D:** That is the perpendicular slope.

> k = (y₂ − y₁)/(x₂ − x₁) = tan α.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the slope of the line through A(2, −3) and B(4, 0).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$\\frac{2}{3}$"},{"key":"b","text":"$\\frac{3}{2}$"},{"key":"c","text":"$-\\frac{2}{3}$"},{"key":"d","text":"$-\\frac{3}{2}$"}]$j$::jsonb, 'engine:PD.M3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the slope of the line through A(2, −3) and B(4, 0).$j$ and x.options = $j$[{"key":"a","text":"$\\frac{2}{3}$"},{"key":"b","text":"$\\frac{3}{2}$"},{"key":"c","text":"$-\\frac{2}{3}$"},{"key":"d","text":"$-\\frac{3}{2}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$k = (y₂ − y₁)/(x₂ − x₁) = 3/2.
= $\frac{3}{2}$.

Why not the others:
- **A:** Slope = Δy/Δx (rise over run), not Δx/Δy.
- **C:** That is the perpendicular slope.
- **D:** Δy = 3, Δx = 2: keep the signs.

> k = (y₂ − y₁)/(x₂ − x₁) = tan α.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the slope of the line through A(−3, 4) and B(−2, 10).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"6"},{"key":"b","text":"$-\\frac{1}{6}$"},{"key":"c","text":"−6"},{"key":"d","text":"$\\frac{1}{6}$"}]$j$::jsonb, 'engine:PD.M3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the slope of the line through A(−3, 4) and B(−2, 10).$j$ and x.options = $j$[{"key":"a","text":"6"},{"key":"b","text":"$-\\frac{1}{6}$"},{"key":"c","text":"−6"},{"key":"d","text":"$\\frac{1}{6}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$k = (y₂ − y₁)/(x₂ − x₁) = 6/1.
= 6.

Why not the others:
- **B:** That is the perpendicular slope.
- **C:** Δy = 6, Δx = 1: keep the signs.
- **D:** Slope = Δy/Δx (rise over run), not Δx/Δy.

> k = (y₂ − y₁)/(x₂ − x₁) = tan α.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M3.1.t004', pg_temp.tid('csca_math', 3, 1), 'template', 1, 'csca', 'en', $j${"kind":"template","id":"PD.M3.1.t004","topic":"M3.1","level":1,"vars":{"k":{"int":[-4,4]},"x0":{"int":[-4,4]},"y0":{"int":[-5,5]}},"derived":{"b":"y0-k*x0"},"constraints":["k != 0","b != 0"],"variants":[{"stems":["The line through ({x0}, {y0}) with slope {k} is:"],"answer_text":"$y = {poly(k, b)}$","distractors":[{"text":"$y = {poly(k, y0+k*x0)}$","why":"y − y₀ = k(x − x₀): the x₀ term is SUBTRACTED."},{"text":"$y = {poly(-k, b)}$","why":"The slope is {k}."},{"text":"$y = {poly(k, y0)}$","why":"{y0} is not the y-intercept unless x₀ = 0."}],"solution":["$y - ({y0}) = {k}(x - ({x0}))$.","$y = {poly(k, b)}$."]},{"stems":["What is the y-intercept of the line through ({x0}, {y0}) with slope {k}?"],"answer":"b","format":"int","distractors":[{"expr":"y0+k*x0","why":"b = y₀ − k·x₀."},{"expr":"y0","why":"That is the y-value at x = {x0}, not at x = 0."},{"expr":"-b","why":"Check the sign: b = {y0} − ({k})({x0})."}],"solution":["b = y₀ − kx₀ = {y0} − ({k})({x0}) = {b}."]}],"concept":["Point–slope form: y − y₀ = k(x − x₀)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M3.1.t005', pg_temp.tid('csca_math', 3, 1), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"PD.M3.1.t005","topic":"M3.1","level":2,"vars":{"a":{"int":[1,4]},"b":{"int":[-4,4]},"c":{"int":[-6,6]},"m":{"int":[-5,5]}},"constraints":["b != 0","m != 0","a != abs(b)","a*c != -1"],"variants":[{"stems":["The lines ${a}x {signed(b)}y {signed(c)} = 0$ and $mx + {=a*b}y - 1 = 0$ are parallel. Find m."],"answer":"a*a","format":"int","distractors":[{"expr":"-a*a","why":"Parallel: A₁B₂ = A₂B₁, so m · {b} = {a} · {=a*b}."},{"expr":"b*b","why":"Set the slopes equal: −{a}/{b} = −m/{=a*b}."},{"expr":"a","why":"m = {a} × {=a*b}/{b}."}],"solution":["Parallel: slopes equal → −{a}/{b} = −m/{=a*b}.","m = {=a*a}."]},{"stems":["The lines ${a}x {signed(b)}y {signed(c)} = 0$ and ${b}x + my + 3 = 0$ are perpendicular. Find m."],"answer":"-b","format":"int","distractors":[{"expr":"b","why":"Perpendicular: A₁A₂ + B₁B₂ = 0 → {a}·{b} + {b}·m = 0."},{"expr":"-a","why":"Solve {=a*b} + {b}m = 0 for m."},{"expr":"a","why":"Use A₁A₂ + B₁B₂ = 0."}],"solution":["A₁A₂ + B₁B₂ = 0: {a}·{b} + ({b})·m = 0.","m = {=-a}."]}],"concept":["A₁x+B₁y+C₁=0 ∥ A₂x+B₂y+C₂=0 ⇔ A₁B₂ = A₂B₁; ⊥ ⇔ A₁A₂ + B₁B₂ = 0."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The lines $2x + 1y + 2 = 0$ and $mx + 2y - 1 = 0$ are parallel. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"4"},{"key":"c","text":"−4"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:PD.M3.1.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The lines $2x + 1y + 2 = 0$ and $mx + 2y - 1 = 0$ are parallel. Find m.$j$ and x.options = $j$[{"key":"a","text":"2"},{"key":"b","text":"4"},{"key":"c","text":"−4"},{"key":"d","text":"1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Parallel: slopes equal → −2/1 = −m/2.
m = 4.

Why not the others:
- **A:** m = 2 × 2/1.
- **C:** Parallel: A₁B₂ = A₂B₁, so m · 1 = 2 · 2.
- **D:** Set the slopes equal: −2/1 = −m/2.

> A₁x+B₁y+C₁=0 ∥ A₂x+B₂y+C₂=0 ⇔ A₁B₂ = A₂B₁; ⊥ ⇔ A₁A₂ + B₁B₂ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The lines $3x + 1y - 4 = 0$ and $mx + 3y - 1 = 0$ are parallel. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"1"},{"key":"c","text":"9"},{"key":"d","text":"−9"}]$j$::jsonb, 'engine:PD.M3.1.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The lines $3x + 1y - 4 = 0$ and $mx + 3y - 1 = 0$ are parallel. Find m.$j$ and x.options = $j$[{"key":"a","text":"3"},{"key":"b","text":"1"},{"key":"c","text":"9"},{"key":"d","text":"−9"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Parallel: slopes equal → −3/1 = −m/3.
m = 9.

Why not the others:
- **A:** m = 3 × 3/1.
- **B:** Set the slopes equal: −3/1 = −m/3.
- **D:** Parallel: A₁B₂ = A₂B₁, so m · 1 = 3 · 3.

> A₁x+B₁y+C₁=0 ∥ A₂x+B₂y+C₂=0 ⇔ A₁B₂ = A₂B₁; ⊥ ⇔ A₁A₂ + B₁B₂ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The lines $3x + 1y + 3 = 0$ and $1x + my + 3 = 0$ are perpendicular. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−3"},{"key":"b","text":"−1"},{"key":"c","text":"1"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:PD.M3.1.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The lines $3x + 1y + 3 = 0$ and $1x + my + 3 = 0$ are perpendicular. Find m.$j$ and x.options = $j$[{"key":"a","text":"−3"},{"key":"b","text":"−1"},{"key":"c","text":"1"},{"key":"d","text":"3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$A₁A₂ + B₁B₂ = 0: 3·1 + (1)·m = 0.
m = −3.

Why not the others:
- **A:** Solve 3 + 1m = 0 for m.
- **C:** Perpendicular: A₁A₂ + B₁B₂ = 0 → 3·1 + 1·m = 0.
- **D:** Use A₁A₂ + B₁B₂ = 0.

> A₁x+B₁y+C₁=0 ∥ A₂x+B₂y+C₂=0 ⇔ A₁B₂ = A₂B₁; ⊥ ⇔ A₁A₂ + B₁B₂ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The lines $4x - 2y + 3 = 0$ and $-2x + my + 3 = 0$ are perpendicular. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"−4"},{"key":"c","text":"2"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:PD.M3.1.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The lines $4x - 2y + 3 = 0$ and $-2x + my + 3 = 0$ are perpendicular. Find m.$j$ and x.options = $j$[{"key":"a","text":"4"},{"key":"b","text":"−4"},{"key":"c","text":"2"},{"key":"d","text":"−2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$A₁A₂ + B₁B₂ = 0: 4·−2 + (−2)·m = 0.
m = −4.

Why not the others:
- **A:** Use A₁A₂ + B₁B₂ = 0.
- **B:** Solve −8 + −2m = 0 for m.
- **D:** Perpendicular: A₁A₂ + B₁B₂ = 0 → 4·−2 + −2·m = 0.

> A₁x+B₁y+C₁=0 ∥ A₂x+B₂y+C₂=0 ⇔ A₁B₂ = A₂B₁; ⊥ ⇔ A₁A₂ + B₁B₂ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The lines $3x - 1y - 4 = 0$ and $-1x + my + 3 = 0$ are perpendicular. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"1"},{"key":"c","text":"−3"},{"key":"d","text":"−1"}]$j$::jsonb, 'engine:PD.M3.1.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The lines $3x - 1y - 4 = 0$ and $-1x + my + 3 = 0$ are perpendicular. Find m.$j$ and x.options = $j$[{"key":"a","text":"3"},{"key":"b","text":"1"},{"key":"c","text":"−3"},{"key":"d","text":"−1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$A₁A₂ + B₁B₂ = 0: 3·−1 + (−1)·m = 0.
m = −3.

Why not the others:
- **A:** Use A₁A₂ + B₁B₂ = 0.
- **C:** Solve −3 + −1m = 0 for m.
- **D:** Perpendicular: A₁A₂ + B₁B₂ = 0 → 3·−1 + −1·m = 0.

> A₁x+B₁y+C₁=0 ∥ A₂x+B₂y+C₂=0 ⇔ A₁B₂ = A₂B₁; ⊥ ⇔ A₁A₂ + B₁B₂ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The lines $3x + 1y - 6 = 0$ and $1x + my + 3 = 0$ are perpendicular. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"−1"},{"key":"c","text":"−3"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:PD.M3.1.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The lines $3x + 1y - 6 = 0$ and $1x + my + 3 = 0$ are perpendicular. Find m.$j$ and x.options = $j$[{"key":"a","text":"3"},{"key":"b","text":"−1"},{"key":"c","text":"−3"},{"key":"d","text":"1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$A₁A₂ + B₁B₂ = 0: 3·1 + (1)·m = 0.
m = −3.

Why not the others:
- **A:** Use A₁A₂ + B₁B₂ = 0.
- **C:** Solve 3 + 1m = 0 for m.
- **D:** Perpendicular: A₁A₂ + B₁B₂ = 0 → 3·1 + 1·m = 0.

> A₁x+B₁y+C₁=0 ∥ A₂x+B₂y+C₂=0 ⇔ A₁B₂ = A₂B₁; ⊥ ⇔ A₁A₂ + B₁B₂ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The lines $3x - 4y + 5 = 0$ and $-4x + my + 3 = 0$ are perpendicular. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"−4"},{"key":"c","text":"−3"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:PD.M3.1.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The lines $3x - 4y + 5 = 0$ and $-4x + my + 3 = 0$ are perpendicular. Find m.$j$ and x.options = $j$[{"key":"a","text":"3"},{"key":"b","text":"−4"},{"key":"c","text":"−3"},{"key":"d","text":"4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$A₁A₂ + B₁B₂ = 0: 3·−4 + (−4)·m = 0.
m = −3.

Why not the others:
- **A:** Use A₁A₂ + B₁B₂ = 0.
- **B:** Perpendicular: A₁A₂ + B₁B₂ = 0 → 3·−4 + −4·m = 0.
- **C:** Solve −12 + −4m = 0 for m.

> A₁x+B₁y+C₁=0 ∥ A₂x+B₂y+C₂=0 ⇔ A₁B₂ = A₂B₁; ⊥ ⇔ A₁A₂ + B₁B₂ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The lines $3x + 2y + 6 = 0$ and $mx + 6y - 1 = 0$ are parallel. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−9"},{"key":"b","text":"3"},{"key":"c","text":"4"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:PD.M3.1.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The lines $3x + 2y + 6 = 0$ and $mx + 6y - 1 = 0$ are parallel. Find m.$j$ and x.options = $j$[{"key":"a","text":"−9"},{"key":"b","text":"3"},{"key":"c","text":"4"},{"key":"d","text":"9"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Parallel: slopes equal → −3/2 = −m/6.
m = 9.

Why not the others:
- **A:** Parallel: A₁B₂ = A₂B₁, so m · 2 = 3 · 6.
- **B:** m = 3 × 6/2.
- **C:** Set the slopes equal: −3/2 = −m/6.

> A₁x+B₁y+C₁=0 ∥ A₂x+B₂y+C₂=0 ⇔ A₁B₂ = A₂B₁; ⊥ ⇔ A₁A₂ + B₁B₂ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The lines $4x - 2y + 1 = 0$ and $mx + -8y - 1 = 0$ are parallel. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"32"},{"key":"c","text":"16"},{"key":"d","text":"−16"}]$j$::jsonb, 'engine:PD.M3.1.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The lines $4x - 2y + 1 = 0$ and $mx + -8y - 1 = 0$ are parallel. Find m.$j$ and x.options = $j$[{"key":"a","text":"4"},{"key":"b","text":"32"},{"key":"c","text":"16"},{"key":"d","text":"−16"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Parallel: slopes equal → −4/−2 = −m/−8.
m = 16.

Why not the others:
- **A:** Set the slopes equal: −4/−2 = −m/−8.
- **B:** A common slip value — recheck each step.
- **D:** Parallel: A₁B₂ = A₂B₁, so m · −2 = 4 · −8.

> A₁x+B₁y+C₁=0 ∥ A₂x+B₂y+C₂=0 ⇔ A₁B₂ = A₂B₁; ⊥ ⇔ A₁A₂ + B₁B₂ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The lines $1x - 2y - 4 = 0$ and $-2x + my + 3 = 0$ are perpendicular. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"−2"},{"key":"c","text":"2"},{"key":"d","text":"−1"}]$j$::jsonb, 'engine:PD.M3.1.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The lines $1x - 2y - 4 = 0$ and $-2x + my + 3 = 0$ are perpendicular. Find m.$j$ and x.options = $j$[{"key":"a","text":"1"},{"key":"b","text":"−2"},{"key":"c","text":"2"},{"key":"d","text":"−1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$A₁A₂ + B₁B₂ = 0: 1·−2 + (−2)·m = 0.
m = −1.

Why not the others:
- **A:** Use A₁A₂ + B₁B₂ = 0.
- **B:** Perpendicular: A₁A₂ + B₁B₂ = 0 → 1·−2 + −2·m = 0.
- **D:** Solve −2 + −2m = 0 for m.

> A₁x+B₁y+C₁=0 ∥ A₂x+B₂y+C₂=0 ⇔ A₁B₂ = A₂B₁; ⊥ ⇔ A₁A₂ + B₁B₂ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The lines $1x + 4y - 6 = 0$ and $4x + my + 3 = 0$ are perpendicular. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"4"},{"key":"c","text":"−4"},{"key":"d","text":"−1"}]$j$::jsonb, 'engine:PD.M3.1.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The lines $1x + 4y - 6 = 0$ and $4x + my + 3 = 0$ are perpendicular. Find m.$j$ and x.options = $j$[{"key":"a","text":"1"},{"key":"b","text":"4"},{"key":"c","text":"−4"},{"key":"d","text":"−1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$A₁A₂ + B₁B₂ = 0: 1·4 + (4)·m = 0.
m = −1.

Why not the others:
- **A:** Use A₁A₂ + B₁B₂ = 0.
- **B:** Perpendicular: A₁A₂ + B₁B₂ = 0 → 1·4 + 4·m = 0.
- **D:** Solve 4 + 4m = 0 for m.

> A₁x+B₁y+C₁=0 ∥ A₂x+B₂y+C₂=0 ⇔ A₁B₂ = A₂B₁; ⊥ ⇔ A₁A₂ + B₁B₂ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The lines $3x + 2y + 5 = 0$ and $2x + my + 3 = 0$ are perpendicular. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"−2"},{"key":"c","text":"−3"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:PD.M3.1.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The lines $3x + 2y + 5 = 0$ and $2x + my + 3 = 0$ are perpendicular. Find m.$j$ and x.options = $j$[{"key":"a","text":"3"},{"key":"b","text":"−2"},{"key":"c","text":"−3"},{"key":"d","text":"2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$A₁A₂ + B₁B₂ = 0: 3·2 + (2)·m = 0.
m = −3.

Why not the others:
- **A:** Use A₁A₂ + B₁B₂ = 0.
- **C:** Solve 6 + 2m = 0 for m.
- **D:** Perpendicular: A₁A₂ + B₁B₂ = 0 → 3·2 + 2·m = 0.

> A₁x+B₁y+C₁=0 ∥ A₂x+B₂y+C₂=0 ⇔ A₁B₂ = A₂B₁; ⊥ ⇔ A₁A₂ + B₁B₂ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The lines $1x + 3y - 4 = 0$ and $mx + 3y - 1 = 0$ are parallel. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"9"},{"key":"c","text":"2"},{"key":"d","text":"−1"}]$j$::jsonb, 'engine:PD.M3.1.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The lines $1x + 3y - 4 = 0$ and $mx + 3y - 1 = 0$ are parallel. Find m.$j$ and x.options = $j$[{"key":"a","text":"1"},{"key":"b","text":"9"},{"key":"c","text":"2"},{"key":"d","text":"−1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Parallel: slopes equal → −1/3 = −m/3.
m = 1.

Why not the others:
- **B:** Set the slopes equal: −1/3 = −m/3.
- **C:** A common slip value — recheck each step.
- **D:** Parallel: A₁B₂ = A₂B₁, so m · 3 = 1 · 3.

> A₁x+B₁y+C₁=0 ∥ A₂x+B₂y+C₂=0 ⇔ A₁B₂ = A₂B₁; ⊥ ⇔ A₁A₂ + B₁B₂ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The lines $1x + 2y - 6 = 0$ and $2x + my + 3 = 0$ are perpendicular. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"2"},{"key":"c","text":"−1"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:PD.M3.1.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The lines $1x + 2y - 6 = 0$ and $2x + my + 3 = 0$ are perpendicular. Find m.$j$ and x.options = $j$[{"key":"a","text":"1"},{"key":"b","text":"2"},{"key":"c","text":"−1"},{"key":"d","text":"−2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$A₁A₂ + B₁B₂ = 0: 1·2 + (2)·m = 0.
m = −1.

Why not the others:
- **A:** Use A₁A₂ + B₁B₂ = 0.
- **B:** Perpendicular: A₁A₂ + B₁B₂ = 0 → 1·2 + 2·m = 0.
- **C:** Solve 2 + 2m = 0 for m.

> A₁x+B₁y+C₁=0 ∥ A₂x+B₂y+C₂=0 ⇔ A₁B₂ = A₂B₁; ⊥ ⇔ A₁A₂ + B₁B₂ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The lines $3x - 4y + 2 = 0$ and $-4x + my + 3 = 0$ are perpendicular. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−3"},{"key":"b","text":"3"},{"key":"c","text":"−4"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:PD.M3.1.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The lines $3x - 4y + 2 = 0$ and $-4x + my + 3 = 0$ are perpendicular. Find m.$j$ and x.options = $j$[{"key":"a","text":"−3"},{"key":"b","text":"3"},{"key":"c","text":"−4"},{"key":"d","text":"4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$A₁A₂ + B₁B₂ = 0: 3·−4 + (−4)·m = 0.
m = −3.

Why not the others:
- **A:** Solve −12 + −4m = 0 for m.
- **B:** Use A₁A₂ + B₁B₂ = 0.
- **C:** Perpendicular: A₁A₂ + B₁B₂ = 0 → 3·−4 + −4·m = 0.

> A₁x+B₁y+C₁=0 ∥ A₂x+B₂y+C₂=0 ⇔ A₁B₂ = A₂B₁; ⊥ ⇔ A₁A₂ + B₁B₂ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The lines $1x - 3y + 5 = 0$ and $-3x + my + 3 = 0$ are perpendicular. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"−3"},{"key":"c","text":"−1"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:PD.M3.1.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The lines $1x - 3y + 5 = 0$ and $-3x + my + 3 = 0$ are perpendicular. Find m.$j$ and x.options = $j$[{"key":"a","text":"1"},{"key":"b","text":"−3"},{"key":"c","text":"−1"},{"key":"d","text":"3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$A₁A₂ + B₁B₂ = 0: 1·−3 + (−3)·m = 0.
m = −1.

Why not the others:
- **A:** Use A₁A₂ + B₁B₂ = 0.
- **B:** Perpendicular: A₁A₂ + B₁B₂ = 0 → 1·−3 + −3·m = 0.
- **C:** Solve −3 + −3m = 0 for m.

> A₁x+B₁y+C₁=0 ∥ A₂x+B₂y+C₂=0 ⇔ A₁B₂ = A₂B₁; ⊥ ⇔ A₁A₂ + B₁B₂ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The lines $3x + 1y - 5 = 0$ and $1x + my + 3 = 0$ are perpendicular. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"−3"},{"key":"c","text":"−1"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:PD.M3.1.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The lines $3x + 1y - 5 = 0$ and $1x + my + 3 = 0$ are perpendicular. Find m.$j$ and x.options = $j$[{"key":"a","text":"3"},{"key":"b","text":"−3"},{"key":"c","text":"−1"},{"key":"d","text":"1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$A₁A₂ + B₁B₂ = 0: 3·1 + (1)·m = 0.
m = −3.

Why not the others:
- **A:** Use A₁A₂ + B₁B₂ = 0.
- **B:** Solve 3 + 1m = 0 for m.
- **D:** Perpendicular: A₁A₂ + B₁B₂ = 0 → 3·1 + 1·m = 0.

> A₁x+B₁y+C₁=0 ∥ A₂x+B₂y+C₂=0 ⇔ A₁B₂ = A₂B₁; ⊥ ⇔ A₁A₂ + B₁B₂ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The lines $3x + 4y + 2 = 0$ and $mx + 12y - 1 = 0$ are parallel. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"9"},{"key":"b","text":"16"},{"key":"c","text":"3"},{"key":"d","text":"−9"}]$j$::jsonb, 'engine:PD.M3.1.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The lines $3x + 4y + 2 = 0$ and $mx + 12y - 1 = 0$ are parallel. Find m.$j$ and x.options = $j$[{"key":"a","text":"9"},{"key":"b","text":"16"},{"key":"c","text":"3"},{"key":"d","text":"−9"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Parallel: slopes equal → −3/4 = −m/12.
m = 9.

Why not the others:
- **B:** Set the slopes equal: −3/4 = −m/12.
- **C:** m = 3 × 12/4.
- **D:** Parallel: A₁B₂ = A₂B₁, so m · 4 = 3 · 12.

> A₁x+B₁y+C₁=0 ∥ A₂x+B₂y+C₂=0 ⇔ A₁B₂ = A₂B₁; ⊥ ⇔ A₁A₂ + B₁B₂ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The lines $3x + 4y - 5 = 0$ and $mx + 12y - 1 = 0$ are parallel. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"9"},{"key":"c","text":"3"},{"key":"d","text":"−9"}]$j$::jsonb, 'engine:PD.M3.1.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The lines $3x + 4y - 5 = 0$ and $mx + 12y - 1 = 0$ are parallel. Find m.$j$ and x.options = $j$[{"key":"a","text":"16"},{"key":"b","text":"9"},{"key":"c","text":"3"},{"key":"d","text":"−9"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Parallel: slopes equal → −3/4 = −m/12.
m = 9.

Why not the others:
- **A:** Set the slopes equal: −3/4 = −m/12.
- **C:** m = 3 × 12/4.
- **D:** Parallel: A₁B₂ = A₂B₁, so m · 4 = 3 · 12.

> A₁x+B₁y+C₁=0 ∥ A₂x+B₂y+C₂=0 ⇔ A₁B₂ = A₂B₁; ⊥ ⇔ A₁A₂ + B₁B₂ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The lines $1x - 4y - 6 = 0$ and $mx + -4y - 1 = 0$ are parallel. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"−1"},{"key":"c","text":"1"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:PD.M3.1.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The lines $1x - 4y - 6 = 0$ and $mx + -4y - 1 = 0$ are parallel. Find m.$j$ and x.options = $j$[{"key":"a","text":"16"},{"key":"b","text":"−1"},{"key":"c","text":"1"},{"key":"d","text":"2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Parallel: slopes equal → −1/−4 = −m/−4.
m = 1.

Why not the others:
- **A:** Set the slopes equal: −1/−4 = −m/−4.
- **B:** Parallel: A₁B₂ = A₂B₁, so m · −4 = 1 · −4.
- **D:** A common slip value — recheck each step.

> A₁x+B₁y+C₁=0 ∥ A₂x+B₂y+C₂=0 ⇔ A₁B₂ = A₂B₁; ⊥ ⇔ A₁A₂ + B₁B₂ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The lines $1x + 4y + 3 = 0$ and $mx + 4y - 1 = 0$ are parallel. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"1"},{"key":"c","text":"2"},{"key":"d","text":"−1"}]$j$::jsonb, 'engine:PD.M3.1.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The lines $1x + 4y + 3 = 0$ and $mx + 4y - 1 = 0$ are parallel. Find m.$j$ and x.options = $j$[{"key":"a","text":"16"},{"key":"b","text":"1"},{"key":"c","text":"2"},{"key":"d","text":"−1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Parallel: slopes equal → −1/4 = −m/4.
m = 1.

Why not the others:
- **A:** Set the slopes equal: −1/4 = −m/4.
- **C:** A common slip value — recheck each step.
- **D:** Parallel: A₁B₂ = A₂B₁, so m · 4 = 1 · 4.

> A₁x+B₁y+C₁=0 ∥ A₂x+B₂y+C₂=0 ⇔ A₁B₂ = A₂B₁; ⊥ ⇔ A₁A₂ + B₁B₂ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The lines $2x + 4y + 3 = 0$ and $mx + 8y - 1 = 0$ are parallel. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"16"},{"key":"c","text":"2"},{"key":"d","text":"−4"}]$j$::jsonb, 'engine:PD.M3.1.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The lines $2x + 4y + 3 = 0$ and $mx + 8y - 1 = 0$ are parallel. Find m.$j$ and x.options = $j$[{"key":"a","text":"4"},{"key":"b","text":"16"},{"key":"c","text":"2"},{"key":"d","text":"−4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Parallel: slopes equal → −2/4 = −m/8.
m = 4.

Why not the others:
- **B:** Set the slopes equal: −2/4 = −m/8.
- **C:** m = 2 × 8/4.
- **D:** Parallel: A₁B₂ = A₂B₁, so m · 4 = 2 · 8.

> A₁x+B₁y+C₁=0 ∥ A₂x+B₂y+C₂=0 ⇔ A₁B₂ = A₂B₁; ⊥ ⇔ A₁A₂ + B₁B₂ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The lines $1x + 3y + 5 = 0$ and $mx + 3y - 1 = 0$ are parallel. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"2"},{"key":"c","text":"−1"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:PD.M3.1.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The lines $1x + 3y + 5 = 0$ and $mx + 3y - 1 = 0$ are parallel. Find m.$j$ and x.options = $j$[{"key":"a","text":"1"},{"key":"b","text":"2"},{"key":"c","text":"−1"},{"key":"d","text":"9"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Parallel: slopes equal → −1/3 = −m/3.
m = 1.

Why not the others:
- **B:** A common slip value — recheck each step.
- **C:** Parallel: A₁B₂ = A₂B₁, so m · 3 = 1 · 3.
- **D:** Set the slopes equal: −1/3 = −m/3.

> A₁x+B₁y+C₁=0 ∥ A₂x+B₂y+C₂=0 ⇔ A₁B₂ = A₂B₁; ⊥ ⇔ A₁A₂ + B₁B₂ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The lines $3x - 4y + 5 = 0$ and $mx + -12y - 1 = 0$ are parallel. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"9"},{"key":"b","text":"3"},{"key":"c","text":"−9"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:PD.M3.1.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The lines $3x - 4y + 5 = 0$ and $mx + -12y - 1 = 0$ are parallel. Find m.$j$ and x.options = $j$[{"key":"a","text":"9"},{"key":"b","text":"3"},{"key":"c","text":"−9"},{"key":"d","text":"16"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Parallel: slopes equal → −3/−4 = −m/−12.
m = 9.

Why not the others:
- **B:** m = 3 × −12/−4.
- **C:** Parallel: A₁B₂ = A₂B₁, so m · −4 = 3 · −12.
- **D:** Set the slopes equal: −3/−4 = −m/−12.

> A₁x+B₁y+C₁=0 ∥ A₂x+B₂y+C₂=0 ⇔ A₁B₂ = A₂B₁; ⊥ ⇔ A₁A₂ + B₁B₂ = 0.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M3.1.t006', pg_temp.tid('csca_math', 3, 1), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"PD.M3.1.t006","topic":"M3.1","level":2,"vars":{"x":{"int":[-4,4]},"y":{"int":[-4,4]},"p":{"int":[1,3]},"q":{"int":[-3,3]}},"constraints":["q != 0"],"derived":{"c1":"-(p*x+y)","c2":"-(x+q*y)"},"variants":[{"stems":["Find the intersection point of ${p}x + y {signed(c1)} = 0$ and $x {signed(q)}y {signed(c2)} = 0$."],"answer_text":"({x}, {y})","distractors":[{"text":"({y}, {x})","why":"Check: substitute back into both equations."},{"text":"({=-x}, {=-y})","why":"Watch the signs of the constants."},{"text":"({x}, {=-y})","why":"Solve the system carefully: y = {y}."}],"solution":["Solve the two equations together.","x = {x}, y = {y} satisfies both."]}],"concept":["Intersection = solution of the simultaneous equations."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M3.1.t007', pg_temp.tid('csca_math', 3, 1), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"PD.M3.1.t007","topic":"M3.1","level":2,"vars":{"c1":{"int":[-12,12]},"d":{"set":[1,2,3]}},"derived":{"c2":"c1+5*d"},"variants":[{"stems":["Find the distance between the parallel lines $3x + 4y {signed(c1)} = 0$ and $3x + 4y {signed(c2)} = 0$."],"answer":"d","format":"int","distractors":[{"expr":"5*d","why":"Divide |C₁ − C₂| by √(A² + B²) = 5."},{"expr":"5*d/7","why":"√(3² + 4²) = 5, not 3 + 4."},{"expr":"d*2","why":"|{c1} − ({c2})| / 5 = {d}."}],"solution":["d = |C₁ − C₂| / √(A² + B²).","= |{c1} − ({c2})| / 5 = {d}."]},{"stems":["Find the distance between the parallel lines $6x + 8y {signed(2*c1)} = 0$ and $3x + 4y {signed(c2)} = 0$."],"answer":"d","format":"int","distractors":[{"expr":"2*d+c1/5","why":"First make the x, y coefficients identical: divide the first by 2."},{"expr":"5*d","why":"Divide by 5."},{"expr":"d/2","why":"After dividing by 2 the formula gives {d}."}],"solution":["Rewrite the first as 3x + 4y {signed(c1)} = 0.","d = |{c1} − ({c2})|/5 = {d}."]}],"concept":["Parallel lines: same A, B first, then d = |C₁ − C₂|/√(A²+B²)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between the parallel lines $3x + 4y + 4 = 0$ and $3x + 4y + 14 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"10"},{"key":"c","text":"4"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:PD.M3.1.t007', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between the parallel lines $3x + 4y + 4 = 0$ and $3x + 4y + 14 = 0$.$j$ and x.options = $j$[{"key":"a","text":"2"},{"key":"b","text":"10"},{"key":"c","text":"4"},{"key":"d","text":"1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$d = |C₁ − C₂| / √(A² + B²).
= |4 − (14)| / 5 = 2.

Why not the others:
- **B:** Divide |C₁ − C₂| by √(A² + B²) = 5.
- **C:** |4 − (14)| / 5 = 2.
- **D:** A common slip value — recheck each step.

> Parallel lines: same A, B first, then d = |C₁ − C₂|/√(A²+B²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between the parallel lines $3x + 4y + 6 = 0$ and $3x + 4y + 21 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"15"},{"key":"c","text":"3"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:PD.M3.1.t007', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between the parallel lines $3x + 4y + 6 = 0$ and $3x + 4y + 21 = 0$.$j$ and x.options = $j$[{"key":"a","text":"6"},{"key":"b","text":"15"},{"key":"c","text":"3"},{"key":"d","text":"4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$d = |C₁ − C₂| / √(A² + B²).
= |6 − (21)| / 5 = 3.

Why not the others:
- **A:** |6 − (21)| / 5 = 3.
- **B:** Divide |C₁ − C₂| by √(A² + B²) = 5.
- **D:** A common slip value — recheck each step.

> Parallel lines: same A, B first, then d = |C₁ − C₂|/√(A²+B²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between the parallel lines $6x + 8y - 22 = 0$ and $3x + 4y - 1 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"2"},{"key":"c","text":"10"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:PD.M3.1.t007', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between the parallel lines $6x + 8y - 22 = 0$ and $3x + 4y - 1 = 0$.$j$ and x.options = $j$[{"key":"a","text":"4"},{"key":"b","text":"2"},{"key":"c","text":"10"},{"key":"d","text":"1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Rewrite the first as 3x + 4y $- 11$ = 0.
d = |−11 − (−1)|/5 = 2.

Why not the others:
- **A:** A common slip value — recheck each step.
- **C:** Divide by 5.
- **D:** After dividing by 2 the formula gives 2.

> Parallel lines: same A, B first, then d = |C₁ − C₂|/√(A²+B²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between the parallel lines $3x + 4y - 6 = 0$ and $3x + 4y + 9 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"3"},{"key":"c","text":"4"},{"key":"d","text":"15"}]$j$::jsonb, 'engine:PD.M3.1.t007', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between the parallel lines $3x + 4y - 6 = 0$ and $3x + 4y + 9 = 0$.$j$ and x.options = $j$[{"key":"a","text":"6"},{"key":"b","text":"3"},{"key":"c","text":"4"},{"key":"d","text":"15"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$d = |C₁ − C₂| / √(A² + B²).
= |−6 − (9)| / 5 = 3.

Why not the others:
- **A:** |−6 − (9)| / 5 = 3.
- **C:** A common slip value — recheck each step.
- **D:** Divide |C₁ − C₂| by √(A² + B²) = 5.

> Parallel lines: same A, B first, then d = |C₁ − C₂|/√(A²+B²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between the parallel lines $3x + 4y + 11 = 0$ and $3x + 4y + 26 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"4"},{"key":"c","text":"3"},{"key":"d","text":"15"}]$j$::jsonb, 'engine:PD.M3.1.t007', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between the parallel lines $3x + 4y + 11 = 0$ and $3x + 4y + 26 = 0$.$j$ and x.options = $j$[{"key":"a","text":"6"},{"key":"b","text":"4"},{"key":"c","text":"3"},{"key":"d","text":"15"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$d = |C₁ − C₂| / √(A² + B²).
= |11 − (26)| / 5 = 3.

Why not the others:
- **A:** |11 − (26)| / 5 = 3.
- **B:** A common slip value — recheck each step.
- **D:** Divide |C₁ − C₂| by √(A² + B²) = 5.

> Parallel lines: same A, B first, then d = |C₁ − C₂|/√(A²+B²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between the parallel lines $6x + 8y + 16 = 0$ and $3x + 4y + 13 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"0"},{"key":"c","text":"5"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:PD.M3.1.t007', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between the parallel lines $6x + 8y + 16 = 0$ and $3x + 4y + 13 = 0$.$j$ and x.options = $j$[{"key":"a","text":"2"},{"key":"b","text":"0"},{"key":"c","text":"5"},{"key":"d","text":"1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Rewrite the first as 3x + 4y $+ 8$ = 0.
d = |8 − (13)|/5 = 1.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** A common slip value — recheck each step.
- **C:** Divide by 5.

> Parallel lines: same A, B first, then d = |C₁ − C₂|/√(A²+B²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between the parallel lines $3x + 4y - 5 = 0$ and $3x + 4y + 0 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0"},{"key":"b","text":"2"},{"key":"c","text":"5"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:PD.M3.1.t007', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between the parallel lines $3x + 4y - 5 = 0$ and $3x + 4y + 0 = 0$.$j$ and x.options = $j$[{"key":"a","text":"0"},{"key":"b","text":"2"},{"key":"c","text":"5"},{"key":"d","text":"1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$d = |C₁ − C₂| / √(A² + B²).
= |−5 − (0)| / 5 = 1.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** |−5 − (0)| / 5 = 1.
- **C:** Divide |C₁ − C₂| by √(A² + B²) = 5.

> Parallel lines: same A, B first, then d = |C₁ − C₂|/√(A²+B²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between the parallel lines $6x + 8y + 0 = 0$ and $3x + 4y + 10 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"4"},{"key":"c","text":"2"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:PD.M3.1.t007', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between the parallel lines $6x + 8y + 0 = 0$ and $3x + 4y + 10 = 0$.$j$ and x.options = $j$[{"key":"a","text":"1"},{"key":"b","text":"4"},{"key":"c","text":"2"},{"key":"d","text":"10"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Rewrite the first as 3x + 4y $+ 0$ = 0.
d = |0 − (10)|/5 = 2.

Why not the others:
- **A:** After dividing by 2 the formula gives 2.
- **B:** First make the x, y coefficients identical: divide the first by 2.
- **D:** Divide by 5.

> Parallel lines: same A, B first, then d = |C₁ − C₂|/√(A²+B²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between the parallel lines $6x + 8y + 22 = 0$ and $3x + 4y + 16 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0"},{"key":"b","text":"5"},{"key":"c","text":"2"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:PD.M3.1.t007', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between the parallel lines $6x + 8y + 22 = 0$ and $3x + 4y + 16 = 0$.$j$ and x.options = $j$[{"key":"a","text":"0"},{"key":"b","text":"5"},{"key":"c","text":"2"},{"key":"d","text":"1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Rewrite the first as 3x + 4y $+ 11$ = 0.
d = |11 − (16)|/5 = 1.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** Divide by 5.
- **C:** A common slip value — recheck each step.

> Parallel lines: same A, B first, then d = |C₁ − C₂|/√(A²+B²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between the parallel lines $6x + 8y - 14 = 0$ and $3x + 4y + 8 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"3"},{"key":"c","text":"4"},{"key":"d","text":"15"}]$j$::jsonb, 'engine:PD.M3.1.t007', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between the parallel lines $6x + 8y - 14 = 0$ and $3x + 4y + 8 = 0$.$j$ and x.options = $j$[{"key":"a","text":"6"},{"key":"b","text":"3"},{"key":"c","text":"4"},{"key":"d","text":"15"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Rewrite the first as 3x + 4y $- 7$ = 0.
d = |−7 − (8)|/5 = 3.

Why not the others:
- **A:** A common slip value — recheck each step.
- **C:** A common slip value — recheck each step.
- **D:** Divide by 5.

> Parallel lines: same A, B first, then d = |C₁ − C₂|/√(A²+B²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between the parallel lines $6x + 8y - 20 = 0$ and $3x + 4y + 0 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"10"},{"key":"c","text":"2"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:PD.M3.1.t007', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between the parallel lines $6x + 8y - 20 = 0$ and $3x + 4y + 0 = 0$.$j$ and x.options = $j$[{"key":"a","text":"1"},{"key":"b","text":"10"},{"key":"c","text":"2"},{"key":"d","text":"4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Rewrite the first as 3x + 4y $- 10$ = 0.
d = |−10 − (0)|/5 = 2.

Why not the others:
- **A:** After dividing by 2 the formula gives 2.
- **B:** Divide by 5.
- **D:** A common slip value — recheck each step.

> Parallel lines: same A, B first, then d = |C₁ − C₂|/√(A²+B²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between the parallel lines $3x + 4y + 4 = 0$ and $3x + 4y + 9 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"0"},{"key":"c","text":"5"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:PD.M3.1.t007', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between the parallel lines $3x + 4y + 4 = 0$ and $3x + 4y + 9 = 0$.$j$ and x.options = $j$[{"key":"a","text":"1"},{"key":"b","text":"0"},{"key":"c","text":"5"},{"key":"d","text":"2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$d = |C₁ − C₂| / √(A² + B²).
= |4 − (9)| / 5 = 1.

Why not the others:
- **B:** A common slip value — recheck each step.
- **C:** Divide |C₁ − C₂| by √(A² + B²) = 5.
- **D:** |4 − (9)| / 5 = 1.

> Parallel lines: same A, B first, then d = |C₁ − C₂|/√(A²+B²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between the parallel lines $6x + 8y - 10 = 0$ and $3x + 4y + 5 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"2"},{"key":"c","text":"3"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:PD.M3.1.t007', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between the parallel lines $6x + 8y - 10 = 0$ and $3x + 4y + 5 = 0$.$j$ and x.options = $j$[{"key":"a","text":"1"},{"key":"b","text":"2"},{"key":"c","text":"3"},{"key":"d","text":"10"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Rewrite the first as 3x + 4y $- 5$ = 0.
d = |−5 − (5)|/5 = 2.

Why not the others:
- **A:** After dividing by 2 the formula gives 2.
- **C:** First make the x, y coefficients identical: divide the first by 2.
- **D:** Divide by 5.

> Parallel lines: same A, B first, then d = |C₁ − C₂|/√(A²+B²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between the parallel lines $3x + 4y - 11 = 0$ and $3x + 4y + 4 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"6"},{"key":"c","text":"15"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:PD.M3.1.t007', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between the parallel lines $3x + 4y - 11 = 0$ and $3x + 4y + 4 = 0$.$j$ and x.options = $j$[{"key":"a","text":"3"},{"key":"b","text":"6"},{"key":"c","text":"15"},{"key":"d","text":"4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$d = |C₁ − C₂| / √(A² + B²).
= |−11 − (4)| / 5 = 3.

Why not the others:
- **B:** |−11 − (4)| / 5 = 3.
- **C:** Divide |C₁ − C₂| by √(A² + B²) = 5.
- **D:** A common slip value — recheck each step.

> Parallel lines: same A, B first, then d = |C₁ − C₂|/√(A²+B²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between the parallel lines $6x + 8y + 20 = 0$ and $3x + 4y + 25 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"8"},{"key":"c","text":"15"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:PD.M3.1.t007', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between the parallel lines $6x + 8y + 20 = 0$ and $3x + 4y + 25 = 0$.$j$ and x.options = $j$[{"key":"a","text":"6"},{"key":"b","text":"8"},{"key":"c","text":"15"},{"key":"d","text":"3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Rewrite the first as 3x + 4y $+ 10$ = 0.
d = |10 − (25)|/5 = 3.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** First make the x, y coefficients identical: divide the first by 2.
- **C:** Divide by 5.

> Parallel lines: same A, B first, then d = |C₁ − C₂|/√(A²+B²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between the parallel lines $6x + 8y + 10 = 0$ and $3x + 4y + 10 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"2"},{"key":"c","text":"1"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:PD.M3.1.t007', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between the parallel lines $6x + 8y + 10 = 0$ and $3x + 4y + 10 = 0$.$j$ and x.options = $j$[{"key":"a","text":"3"},{"key":"b","text":"2"},{"key":"c","text":"1"},{"key":"d","text":"5"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Rewrite the first as 3x + 4y $+ 5$ = 0.
d = |5 − (10)|/5 = 1.

Why not the others:
- **A:** First make the x, y coefficients identical: divide the first by 2.
- **B:** A common slip value — recheck each step.
- **D:** Divide by 5.

> Parallel lines: same A, B first, then d = |C₁ − C₂|/√(A²+B²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between the parallel lines $6x + 8y - 4 = 0$ and $3x + 4y + 8 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"4"},{"key":"c","text":"2"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:PD.M3.1.t007', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between the parallel lines $6x + 8y - 4 = 0$ and $3x + 4y + 8 = 0$.$j$ and x.options = $j$[{"key":"a","text":"10"},{"key":"b","text":"4"},{"key":"c","text":"2"},{"key":"d","text":"1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Rewrite the first as 3x + 4y $- 2$ = 0.
d = |−2 − (8)|/5 = 2.

Why not the others:
- **A:** Divide by 5.
- **B:** A common slip value — recheck each step.
- **D:** After dividing by 2 the formula gives 2.

> Parallel lines: same A, B first, then d = |C₁ − C₂|/√(A²+B²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between the parallel lines $6x + 8y - 16 = 0$ and $3x + 4y + 2 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"4"},{"key":"c","text":"2"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:PD.M3.1.t007', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between the parallel lines $6x + 8y - 16 = 0$ and $3x + 4y + 2 = 0$.$j$ and x.options = $j$[{"key":"a","text":"10"},{"key":"b","text":"4"},{"key":"c","text":"2"},{"key":"d","text":"1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Rewrite the first as 3x + 4y $- 8$ = 0.
d = |−8 − (2)|/5 = 2.

Why not the others:
- **A:** Divide by 5.
- **B:** A common slip value — recheck each step.
- **D:** After dividing by 2 the formula gives 2.

> Parallel lines: same A, B first, then d = |C₁ − C₂|/√(A²+B²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between the parallel lines $6x + 8y - 6 = 0$ and $3x + 4y + 2 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"0"},{"key":"c","text":"5"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:PD.M3.1.t007', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between the parallel lines $6x + 8y - 6 = 0$ and $3x + 4y + 2 = 0$.$j$ and x.options = $j$[{"key":"a","text":"1"},{"key":"b","text":"0"},{"key":"c","text":"5"},{"key":"d","text":"2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Rewrite the first as 3x + 4y $- 3$ = 0.
d = |−3 − (2)|/5 = 1.

Why not the others:
- **B:** A common slip value — recheck each step.
- **C:** Divide by 5.
- **D:** A common slip value — recheck each step.

> Parallel lines: same A, B first, then d = |C₁ − C₂|/√(A²+B²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between the parallel lines $6x + 8y + 8 = 0$ and $3x + 4y + 14 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"4"},{"key":"c","text":"2"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:PD.M3.1.t007', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between the parallel lines $6x + 8y + 8 = 0$ and $3x + 4y + 14 = 0$.$j$ and x.options = $j$[{"key":"a","text":"10"},{"key":"b","text":"4"},{"key":"c","text":"2"},{"key":"d","text":"1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Rewrite the first as 3x + 4y $+ 4$ = 0.
d = |4 − (14)|/5 = 2.

Why not the others:
- **A:** Divide by 5.
- **B:** A common slip value — recheck each step.
- **D:** After dividing by 2 the formula gives 2.

> Parallel lines: same A, B first, then d = |C₁ − C₂|/√(A²+B²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between the parallel lines $3x + 4y - 3 = 0$ and $3x + 4y + 7 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"2"},{"key":"c","text":"1"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:PD.M3.1.t007', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between the parallel lines $3x + 4y - 3 = 0$ and $3x + 4y + 7 = 0$.$j$ and x.options = $j$[{"key":"a","text":"10"},{"key":"b","text":"2"},{"key":"c","text":"1"},{"key":"d","text":"4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$d = |C₁ − C₂| / √(A² + B²).
= |−3 − (7)| / 5 = 2.

Why not the others:
- **A:** Divide |C₁ − C₂| by √(A² + B²) = 5.
- **C:** A common slip value — recheck each step.
- **D:** |−3 − (7)| / 5 = 2.

> Parallel lines: same A, B first, then d = |C₁ − C₂|/√(A²+B²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between the parallel lines $6x + 8y - 8 = 0$ and $3x + 4y + 6 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"1"},{"key":"c","text":"4"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:PD.M3.1.t007', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between the parallel lines $6x + 8y - 8 = 0$ and $3x + 4y + 6 = 0$.$j$ and x.options = $j$[{"key":"a","text":"10"},{"key":"b","text":"1"},{"key":"c","text":"4"},{"key":"d","text":"2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Rewrite the first as 3x + 4y $- 4$ = 0.
d = |−4 − (6)|/5 = 2.

Why not the others:
- **A:** Divide by 5.
- **B:** After dividing by 2 the formula gives 2.
- **C:** A common slip value — recheck each step.

> Parallel lines: same A, B first, then d = |C₁ − C₂|/√(A²+B²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between the parallel lines $6x + 8y - 24 = 0$ and $3x + 4y - 7 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"0"},{"key":"c","text":"5"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:PD.M3.1.t007', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between the parallel lines $6x + 8y - 24 = 0$ and $3x + 4y - 7 = 0$.$j$ and x.options = $j$[{"key":"a","text":"2"},{"key":"b","text":"0"},{"key":"c","text":"5"},{"key":"d","text":"1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Rewrite the first as 3x + 4y $- 12$ = 0.
d = |−12 − (−7)|/5 = 1.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** A common slip value — recheck each step.
- **C:** Divide by 5.

> Parallel lines: same A, B first, then d = |C₁ − C₂|/√(A²+B²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between the parallel lines $6x + 8y - 2 = 0$ and $3x + 4y + 4 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"2"},{"key":"c","text":"5"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:PD.M3.1.t007', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between the parallel lines $6x + 8y - 2 = 0$ and $3x + 4y + 4 = 0$.$j$ and x.options = $j$[{"key":"a","text":"1"},{"key":"b","text":"2"},{"key":"c","text":"5"},{"key":"d","text":"0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Rewrite the first as 3x + 4y $- 1$ = 0.
d = |−1 − (4)|/5 = 1.

Why not the others:
- **B:** A common slip value — recheck each step.
- **C:** Divide by 5.
- **D:** A common slip value — recheck each step.

> Parallel lines: same A, B first, then d = |C₁ − C₂|/√(A²+B²).$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M3.1.t008', pg_temp.tid('csca_math', 3, 1), 'template', 1, 'csca', 'en', $j${"kind":"template","id":"PD.M3.1.t008","topic":"M3.1","level":1,"contexts":[{"eq":"y = x + 3","ang":45},{"eq":"y = -x + 2","ang":135},{"eq":"y = \\sqrt{3}x - 1","ang":60},{"eq":"y = -\\sqrt{3}x + 5","ang":120},{"eq":"y = \\frac{\\sqrt{3}}{3}x + 1","ang":30},{"eq":"y = -\\frac{\\sqrt{3}}{3}x + 4","ang":150}],"variants":[{"stems":["What is the angle of inclination (in degrees) of the line ${eq}$?"],"answer":"ang","format":"int","distractors":[{"expr":"180-ang","why":"tan α equals the slope; check its sign."},{"expr":"90","why":"Only vertical lines have α = 90°."},{"expr":"ang+15","why":"Use tan 30° = √3/3, tan 45° = 1, tan 60° = √3."}],"solution":["tan α = slope, 0° ≤ α < 180°.","α = {ang}°."]}],"concept":["Slope k = tan α, 0° ≤ α < 180°."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M3.1.q002', pg_temp.tid('csca_math', 3, 1), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"PD.M3.1.q002","topic":"M3.1","level":2,"stems":["The line $\\sqrt{3}x - y + 1 = 0$ has angle of inclination:"],"options":["60°","30°","120°","150°"],"answer":0,"why_wrong":{"1":"tan 30° = √3/3.","2":"tan 120° = −√3.","3":"tan 150° = −√3/3."},"explanation":["Slope √3 → tan α = √3 → α = 60°."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The line $\sqrt{3}x - y + 1 = 0$ has angle of inclination:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"30°"},{"key":"b","text":"150°"},{"key":"c","text":"60°"},{"key":"d","text":"120°"}]$j$::jsonb, 'engine:PD.M3.1.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The line $\sqrt{3}x - y + 1 = 0$ has angle of inclination:$j$ and x.options = $j$[{"key":"a","text":"30°"},{"key":"b","text":"150°"},{"key":"c","text":"60°"},{"key":"d","text":"120°"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Slope √3 → tan α = √3 → α = 60°.

Why not the others:
- **A:** tan 30° = √3/3.
- **B:** tan 150° = −√3/3.
- **D:** tan 120° = −√3.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M3.1.q003', pg_temp.tid('csca_math', 3, 1), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"PD.M3.1.q003","topic":"M3.1","level":2,"stems":["For every real m, the line $(m+2)x + my - 1 = 0$ passes through the fixed point:"],"options":["$(\\frac12, -\\frac12)$","$(1, -1)$","$(0, 0)$","$(-\\frac12, \\frac12)$"],"answer":0,"why_wrong":{"1":"(m+2) − m − 1 = 1 ≠ 0.","2":"0 − 1 ≠ 0.","3":"−(m+2)/2 + m/2 − 1 = −2 ≠ 0."},"explanation":["Group by m: m(x + y) + (2x − 1) = 0 for all m.","So x + y = 0 and 2x − 1 = 0 → (1/2, −1/2)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M3.1.p001', pg_temp.tid('csca_math', 3, 1), 'statement_pool', 2, 'csca', 'en', $j${"kind":"statement_pool","id":"PD.M3.1.p001","topic":"M3.1","level":2,"stems":{"pick_true":["Which statement about straight lines is correct?"],"pick_false":["Which statement about straight lines is NOT correct?"]},"true":[{"text":"Every line has an angle of inclination.","why":"Defined for all lines (0° ≤ α < 180°)."},{"text":"A vertical line has no slope.","why":"tan 90° is undefined."},{"text":"y = kx + b passes through (0, b).","why":"Put x = 0."},{"text":"The lines x + 2y = 0 and 2x − y = 0 are perpendicular.","why":"1·2 + 2·(−1) = 0."},{"text":"The midpoint of (1, 3) and (5, −1) is (3, 1).","why":"Average the coordinates."}],"false":[{"text":"Every line has a slope.","why":"Vertical lines have none."},{"text":"y = kx + b passes through (b, 0).","why":"It passes through (0, b)."},{"text":"Lines with slopes 2 and 1/2 are perpendicular.","why":"Product must be −1."},{"text":"The x-intercept of 2x + y − 4 = 0 is 4.","why":"Put y = 0: x = 2."},{"text":"The distance from (0, 0) to 3x + 4y − 10 = 0 is 10.","why":"|−10|/5 = 2."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about straight lines is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Lines with slopes 2 and 1/2 are perpendicular."},{"key":"b","text":"Every line has an angle of inclination."},{"key":"c","text":"y = kx + b passes through (b, 0)."},{"key":"d","text":"The x-intercept of 2x + y − 4 = 0 is 4."}]$j$::jsonb, 'engine:PD.M3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about straight lines is correct?$j$ and x.options = $j$[{"key":"a","text":"Lines with slopes 2 and 1/2 are perpendicular."},{"key":"b","text":"Every line has an angle of inclination."},{"key":"c","text":"y = kx + b passes through (b, 0)."},{"key":"d","text":"The x-intercept of 2x + y − 4 = 0 is 4."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Defined for all lines (0° ≤ α < 180°).

Why not the others:
- **A:** False: Product must be −1.
- **C:** False: It passes through (0, b).
- **D:** False: Put y = 0: x = 2.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about straight lines is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"The lines x + 2y = 0 and 2x − y = 0 are perpendicular."},{"key":"b","text":"A vertical line has no slope."},{"key":"c","text":"y = kx + b passes through (b, 0)."},{"key":"d","text":"The midpoint of (1, 3) and (5, −1) is (3, 1)."}]$j$::jsonb, 'engine:PD.M3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about straight lines is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"The lines x + 2y = 0 and 2x − y = 0 are perpendicular."},{"key":"b","text":"A vertical line has no slope."},{"key":"c","text":"y = kx + b passes through (b, 0)."},{"key":"d","text":"The midpoint of (1, 3) and (5, −1) is (3, 1)."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: It passes through (0, b).

Why not the others:
- **A:** True: 1·2 + 2·(−1) = 0.
- **B:** True: tan 90° is undefined.
- **D:** True: Average the coordinates.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about straight lines is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"The x-intercept of 2x + y − 4 = 0 is 4."},{"key":"b","text":"The lines x + 2y = 0 and 2x − y = 0 are perpendicular."},{"key":"c","text":"y = kx + b passes through (0, b)."},{"key":"d","text":"Every line has an angle of inclination."}]$j$::jsonb, 'engine:PD.M3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about straight lines is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"The x-intercept of 2x + y − 4 = 0 is 4."},{"key":"b","text":"The lines x + 2y = 0 and 2x − y = 0 are perpendicular."},{"key":"c","text":"y = kx + b passes through (0, b)."},{"key":"d","text":"Every line has an angle of inclination."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Put y = 0: x = 2.

Why not the others:
- **B:** True: 1·2 + 2·(−1) = 0.
- **C:** True: Put x = 0.
- **D:** True: Defined for all lines (0° ≤ α < 180°).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about straight lines is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"y = kx + b passes through (b, 0)."},{"key":"b","text":"The x-intercept of 2x + y − 4 = 0 is 4."},{"key":"c","text":"The distance from (0, 0) to 3x + 4y − 10 = 0 is 10."},{"key":"d","text":"The midpoint of (1, 3) and (5, −1) is (3, 1)."}]$j$::jsonb, 'engine:PD.M3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about straight lines is correct?$j$ and x.options = $j$[{"key":"a","text":"y = kx + b passes through (b, 0)."},{"key":"b","text":"The x-intercept of 2x + y − 4 = 0 is 4."},{"key":"c","text":"The distance from (0, 0) to 3x + 4y − 10 = 0 is 10."},{"key":"d","text":"The midpoint of (1, 3) and (5, −1) is (3, 1)."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Average the coordinates.

Why not the others:
- **A:** False: It passes through (0, b).
- **B:** False: Put y = 0: x = 2.
- **C:** False: |−10|/5 = 2.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about straight lines is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A vertical line has no slope."},{"key":"b","text":"The midpoint of (1, 3) and (5, −1) is (3, 1)."},{"key":"c","text":"Every line has a slope."},{"key":"d","text":"y = kx + b passes through (0, b)."}]$j$::jsonb, 'engine:PD.M3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about straight lines is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"A vertical line has no slope."},{"key":"b","text":"The midpoint of (1, 3) and (5, −1) is (3, 1)."},{"key":"c","text":"Every line has a slope."},{"key":"d","text":"y = kx + b passes through (0, b)."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Vertical lines have none.

Why not the others:
- **A:** True: tan 90° is undefined.
- **B:** True: Average the coordinates.
- **D:** True: Put x = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about straight lines is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Lines with slopes 2 and 1/2 are perpendicular."},{"key":"b","text":"Every line has a slope."},{"key":"c","text":"The lines x + 2y = 0 and 2x − y = 0 are perpendicular."},{"key":"d","text":"The distance from (0, 0) to 3x + 4y − 10 = 0 is 10."}]$j$::jsonb, 'engine:PD.M3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about straight lines is correct?$j$ and x.options = $j$[{"key":"a","text":"Lines with slopes 2 and 1/2 are perpendicular."},{"key":"b","text":"Every line has a slope."},{"key":"c","text":"The lines x + 2y = 0 and 2x − y = 0 are perpendicular."},{"key":"d","text":"The distance from (0, 0) to 3x + 4y − 10 = 0 is 10."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: 1·2 + 2·(−1) = 0.

Why not the others:
- **A:** False: Product must be −1.
- **B:** False: Vertical lines have none.
- **D:** False: |−10|/5 = 2.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about straight lines is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Every line has a slope."},{"key":"b","text":"The x-intercept of 2x + y − 4 = 0 is 4."},{"key":"c","text":"The midpoint of (1, 3) and (5, −1) is (3, 1)."},{"key":"d","text":"Lines with slopes 2 and 1/2 are perpendicular."}]$j$::jsonb, 'engine:PD.M3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about straight lines is correct?$j$ and x.options = $j$[{"key":"a","text":"Every line has a slope."},{"key":"b","text":"The x-intercept of 2x + y − 4 = 0 is 4."},{"key":"c","text":"The midpoint of (1, 3) and (5, −1) is (3, 1)."},{"key":"d","text":"Lines with slopes 2 and 1/2 are perpendicular."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Average the coordinates.

Why not the others:
- **A:** False: Vertical lines have none.
- **B:** False: Put y = 0: x = 2.
- **D:** False: Product must be −1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about straight lines is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"The midpoint of (1, 3) and (5, −1) is (3, 1)."},{"key":"b","text":"Every line has an angle of inclination."},{"key":"c","text":"y = kx + b passes through (b, 0)."},{"key":"d","text":"y = kx + b passes through (0, b)."}]$j$::jsonb, 'engine:PD.M3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about straight lines is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"The midpoint of (1, 3) and (5, −1) is (3, 1)."},{"key":"b","text":"Every line has an angle of inclination."},{"key":"c","text":"y = kx + b passes through (b, 0)."},{"key":"d","text":"y = kx + b passes through (0, b)."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: It passes through (0, b).

Why not the others:
- **A:** True: Average the coordinates.
- **B:** True: Defined for all lines (0° ≤ α < 180°).
- **D:** True: Put x = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about straight lines is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Lines with slopes 2 and 1/2 are perpendicular."},{"key":"b","text":"Every line has a slope."},{"key":"c","text":"Every line has an angle of inclination."},{"key":"d","text":"The x-intercept of 2x + y − 4 = 0 is 4."}]$j$::jsonb, 'engine:PD.M3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about straight lines is correct?$j$ and x.options = $j$[{"key":"a","text":"Lines with slopes 2 and 1/2 are perpendicular."},{"key":"b","text":"Every line has a slope."},{"key":"c","text":"Every line has an angle of inclination."},{"key":"d","text":"The x-intercept of 2x + y − 4 = 0 is 4."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Defined for all lines (0° ≤ α < 180°).

Why not the others:
- **A:** False: Product must be −1.
- **B:** False: Vertical lines have none.
- **D:** False: Put y = 0: x = 2.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about straight lines is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A vertical line has no slope."},{"key":"b","text":"The distance from (0, 0) to 3x + 4y − 10 = 0 is 10."},{"key":"c","text":"y = kx + b passes through (b, 0)."},{"key":"d","text":"Lines with slopes 2 and 1/2 are perpendicular."}]$j$::jsonb, 'engine:PD.M3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about straight lines is correct?$j$ and x.options = $j$[{"key":"a","text":"A vertical line has no slope."},{"key":"b","text":"The distance from (0, 0) to 3x + 4y − 10 = 0 is 10."},{"key":"c","text":"y = kx + b passes through (b, 0)."},{"key":"d","text":"Lines with slopes 2 and 1/2 are perpendicular."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: tan 90° is undefined.

Why not the others:
- **B:** False: |−10|/5 = 2.
- **C:** False: It passes through (0, b).
- **D:** False: Product must be −1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about straight lines is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"The midpoint of (1, 3) and (5, −1) is (3, 1)."},{"key":"b","text":"y = kx + b passes through (0, b)."},{"key":"c","text":"The distance from (0, 0) to 3x + 4y − 10 = 0 is 10."},{"key":"d","text":"Every line has an angle of inclination."}]$j$::jsonb, 'engine:PD.M3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about straight lines is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"The midpoint of (1, 3) and (5, −1) is (3, 1)."},{"key":"b","text":"y = kx + b passes through (0, b)."},{"key":"c","text":"The distance from (0, 0) to 3x + 4y − 10 = 0 is 10."},{"key":"d","text":"Every line has an angle of inclination."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: |−10|/5 = 2.

Why not the others:
- **A:** True: Average the coordinates.
- **B:** True: Put x = 0.
- **D:** True: Defined for all lines (0° ≤ α < 180°).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about straight lines is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"The x-intercept of 2x + y − 4 = 0 is 4."},{"key":"b","text":"A vertical line has no slope."},{"key":"c","text":"The midpoint of (1, 3) and (5, −1) is (3, 1)."},{"key":"d","text":"The lines x + 2y = 0 and 2x − y = 0 are perpendicular."}]$j$::jsonb, 'engine:PD.M3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about straight lines is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"The x-intercept of 2x + y − 4 = 0 is 4."},{"key":"b","text":"A vertical line has no slope."},{"key":"c","text":"The midpoint of (1, 3) and (5, −1) is (3, 1)."},{"key":"d","text":"The lines x + 2y = 0 and 2x − y = 0 are perpendicular."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Put y = 0: x = 2.

Why not the others:
- **B:** True: tan 90° is undefined.
- **C:** True: Average the coordinates.
- **D:** True: 1·2 + 2·(−1) = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about straight lines is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"y = kx + b passes through (0, b)."},{"key":"b","text":"Every line has an angle of inclination."},{"key":"c","text":"A vertical line has no slope."},{"key":"d","text":"The distance from (0, 0) to 3x + 4y − 10 = 0 is 10."}]$j$::jsonb, 'engine:PD.M3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about straight lines is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"y = kx + b passes through (0, b)."},{"key":"b","text":"Every line has an angle of inclination."},{"key":"c","text":"A vertical line has no slope."},{"key":"d","text":"The distance from (0, 0) to 3x + 4y − 10 = 0 is 10."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: |−10|/5 = 2.

Why not the others:
- **A:** True: Put x = 0.
- **B:** True: Defined for all lines (0° ≤ α < 180°).
- **C:** True: tan 90° is undefined.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about straight lines is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"The midpoint of (1, 3) and (5, −1) is (3, 1)."},{"key":"b","text":"The lines x + 2y = 0 and 2x − y = 0 are perpendicular."},{"key":"c","text":"The distance from (0, 0) to 3x + 4y − 10 = 0 is 10."},{"key":"d","text":"y = kx + b passes through (0, b)."}]$j$::jsonb, 'engine:PD.M3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about straight lines is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"The midpoint of (1, 3) and (5, −1) is (3, 1)."},{"key":"b","text":"The lines x + 2y = 0 and 2x − y = 0 are perpendicular."},{"key":"c","text":"The distance from (0, 0) to 3x + 4y − 10 = 0 is 10."},{"key":"d","text":"y = kx + b passes through (0, b)."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: |−10|/5 = 2.

Why not the others:
- **A:** True: Average the coordinates.
- **B:** True: 1·2 + 2·(−1) = 0.
- **D:** True: Put x = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about straight lines is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"y = kx + b passes through (0, b)."},{"key":"b","text":"The lines x + 2y = 0 and 2x − y = 0 are perpendicular."},{"key":"c","text":"A vertical line has no slope."},{"key":"d","text":"Every line has a slope."}]$j$::jsonb, 'engine:PD.M3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about straight lines is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"y = kx + b passes through (0, b)."},{"key":"b","text":"The lines x + 2y = 0 and 2x − y = 0 are perpendicular."},{"key":"c","text":"A vertical line has no slope."},{"key":"d","text":"Every line has a slope."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Vertical lines have none.

Why not the others:
- **A:** True: Put x = 0.
- **B:** True: 1·2 + 2·(−1) = 0.
- **C:** True: tan 90° is undefined.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about straight lines is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"The x-intercept of 2x + y − 4 = 0 is 4."},{"key":"b","text":"The midpoint of (1, 3) and (5, −1) is (3, 1)."},{"key":"c","text":"Lines with slopes 2 and 1/2 are perpendicular."},{"key":"d","text":"y = kx + b passes through (b, 0)."}]$j$::jsonb, 'engine:PD.M3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about straight lines is correct?$j$ and x.options = $j$[{"key":"a","text":"The x-intercept of 2x + y − 4 = 0 is 4."},{"key":"b","text":"The midpoint of (1, 3) and (5, −1) is (3, 1)."},{"key":"c","text":"Lines with slopes 2 and 1/2 are perpendicular."},{"key":"d","text":"y = kx + b passes through (b, 0)."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Average the coordinates.

Why not the others:
- **A:** False: Put y = 0: x = 2.
- **C:** False: Product must be −1.
- **D:** False: It passes through (0, b).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about straight lines is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Every line has an angle of inclination."},{"key":"b","text":"Every line has a slope."},{"key":"c","text":"The x-intercept of 2x + y − 4 = 0 is 4."},{"key":"d","text":"y = kx + b passes through (b, 0)."}]$j$::jsonb, 'engine:PD.M3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about straight lines is correct?$j$ and x.options = $j$[{"key":"a","text":"Every line has an angle of inclination."},{"key":"b","text":"Every line has a slope."},{"key":"c","text":"The x-intercept of 2x + y − 4 = 0 is 4."},{"key":"d","text":"y = kx + b passes through (b, 0)."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Defined for all lines (0° ≤ α < 180°).

Why not the others:
- **B:** False: Vertical lines have none.
- **C:** False: Put y = 0: x = 2.
- **D:** False: It passes through (0, b).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about straight lines is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"The x-intercept of 2x + y − 4 = 0 is 4."},{"key":"b","text":"y = kx + b passes through (0, b)."},{"key":"c","text":"Every line has an angle of inclination."},{"key":"d","text":"A vertical line has no slope."}]$j$::jsonb, 'engine:PD.M3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about straight lines is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"The x-intercept of 2x + y − 4 = 0 is 4."},{"key":"b","text":"y = kx + b passes through (0, b)."},{"key":"c","text":"Every line has an angle of inclination."},{"key":"d","text":"A vertical line has no slope."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Put y = 0: x = 2.

Why not the others:
- **B:** True: Put x = 0.
- **C:** True: Defined for all lines (0° ≤ α < 180°).
- **D:** True: tan 90° is undefined.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about straight lines is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"The distance from (0, 0) to 3x + 4y − 10 = 0 is 10."},{"key":"b","text":"Every line has a slope."},{"key":"c","text":"The x-intercept of 2x + y − 4 = 0 is 4."},{"key":"d","text":"y = kx + b passes through (0, b)."}]$j$::jsonb, 'engine:PD.M3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about straight lines is correct?$j$ and x.options = $j$[{"key":"a","text":"The distance from (0, 0) to 3x + 4y − 10 = 0 is 10."},{"key":"b","text":"Every line has a slope."},{"key":"c","text":"The x-intercept of 2x + y − 4 = 0 is 4."},{"key":"d","text":"y = kx + b passes through (0, b)."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Put x = 0.

Why not the others:
- **A:** False: |−10|/5 = 2.
- **B:** False: Vertical lines have none.
- **C:** False: Put y = 0: x = 2.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about straight lines is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"y = kx + b passes through (0, b)."},{"key":"b","text":"The midpoint of (1, 3) and (5, −1) is (3, 1)."},{"key":"c","text":"Lines with slopes 2 and 1/2 are perpendicular."},{"key":"d","text":"Every line has an angle of inclination."}]$j$::jsonb, 'engine:PD.M3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about straight lines is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"y = kx + b passes through (0, b)."},{"key":"b","text":"The midpoint of (1, 3) and (5, −1) is (3, 1)."},{"key":"c","text":"Lines with slopes 2 and 1/2 are perpendicular."},{"key":"d","text":"Every line has an angle of inclination."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Product must be −1.

Why not the others:
- **A:** True: Put x = 0.
- **B:** True: Average the coordinates.
- **D:** True: Defined for all lines (0° ≤ α < 180°).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about straight lines is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A vertical line has no slope."},{"key":"b","text":"The distance from (0, 0) to 3x + 4y − 10 = 0 is 10."},{"key":"c","text":"Lines with slopes 2 and 1/2 are perpendicular."},{"key":"d","text":"The x-intercept of 2x + y − 4 = 0 is 4."}]$j$::jsonb, 'engine:PD.M3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about straight lines is correct?$j$ and x.options = $j$[{"key":"a","text":"A vertical line has no slope."},{"key":"b","text":"The distance from (0, 0) to 3x + 4y − 10 = 0 is 10."},{"key":"c","text":"Lines with slopes 2 and 1/2 are perpendicular."},{"key":"d","text":"The x-intercept of 2x + y − 4 = 0 is 4."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: tan 90° is undefined.

Why not the others:
- **B:** False: |−10|/5 = 2.
- **C:** False: Product must be −1.
- **D:** False: Put y = 0: x = 2.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about straight lines is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"y = kx + b passes through (b, 0)."},{"key":"b","text":"Every line has a slope."},{"key":"c","text":"The midpoint of (1, 3) and (5, −1) is (3, 1)."},{"key":"d","text":"Lines with slopes 2 and 1/2 are perpendicular."}]$j$::jsonb, 'engine:PD.M3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about straight lines is correct?$j$ and x.options = $j$[{"key":"a","text":"y = kx + b passes through (b, 0)."},{"key":"b","text":"Every line has a slope."},{"key":"c","text":"The midpoint of (1, 3) and (5, −1) is (3, 1)."},{"key":"d","text":"Lines with slopes 2 and 1/2 are perpendicular."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Average the coordinates.

Why not the others:
- **A:** False: It passes through (0, b).
- **B:** False: Vertical lines have none.
- **D:** False: Product must be −1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about straight lines is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Lines with slopes 2 and 1/2 are perpendicular."},{"key":"b","text":"The x-intercept of 2x + y − 4 = 0 is 4."},{"key":"c","text":"A vertical line has no slope."},{"key":"d","text":"y = kx + b passes through (b, 0)."}]$j$::jsonb, 'engine:PD.M3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about straight lines is correct?$j$ and x.options = $j$[{"key":"a","text":"Lines with slopes 2 and 1/2 are perpendicular."},{"key":"b","text":"The x-intercept of 2x + y − 4 = 0 is 4."},{"key":"c","text":"A vertical line has no slope."},{"key":"d","text":"y = kx + b passes through (b, 0)."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: tan 90° is undefined.

Why not the others:
- **A:** False: Product must be −1.
- **B:** False: Put y = 0: x = 2.
- **D:** False: It passes through (0, b).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about straight lines is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A vertical line has no slope."},{"key":"b","text":"The distance from (0, 0) to 3x + 4y − 10 = 0 is 10."},{"key":"c","text":"Every line has an angle of inclination."},{"key":"d","text":"The midpoint of (1, 3) and (5, −1) is (3, 1)."}]$j$::jsonb, 'engine:PD.M3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about straight lines is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"A vertical line has no slope."},{"key":"b","text":"The distance from (0, 0) to 3x + 4y − 10 = 0 is 10."},{"key":"c","text":"Every line has an angle of inclination."},{"key":"d","text":"The midpoint of (1, 3) and (5, −1) is (3, 1)."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: |−10|/5 = 2.

Why not the others:
- **A:** True: tan 90° is undefined.
- **C:** True: Defined for all lines (0° ≤ α < 180°).
- **D:** True: Average the coordinates.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about straight lines is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Every line has a slope."},{"key":"b","text":"Lines with slopes 2 and 1/2 are perpendicular."},{"key":"c","text":"The lines x + 2y = 0 and 2x − y = 0 are perpendicular."},{"key":"d","text":"y = kx + b passes through (b, 0)."}]$j$::jsonb, 'engine:PD.M3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about straight lines is correct?$j$ and x.options = $j$[{"key":"a","text":"Every line has a slope."},{"key":"b","text":"Lines with slopes 2 and 1/2 are perpendicular."},{"key":"c","text":"The lines x + 2y = 0 and 2x − y = 0 are perpendicular."},{"key":"d","text":"y = kx + b passes through (b, 0)."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: 1·2 + 2·(−1) = 0.

Why not the others:
- **A:** False: Vertical lines have none.
- **B:** False: Product must be −1.
- **D:** False: It passes through (0, b).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about straight lines is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Every line has a slope."},{"key":"b","text":"The x-intercept of 2x + y − 4 = 0 is 4."},{"key":"c","text":"The lines x + 2y = 0 and 2x − y = 0 are perpendicular."},{"key":"d","text":"The distance from (0, 0) to 3x + 4y − 10 = 0 is 10."}]$j$::jsonb, 'engine:PD.M3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about straight lines is correct?$j$ and x.options = $j$[{"key":"a","text":"Every line has a slope."},{"key":"b","text":"The x-intercept of 2x + y − 4 = 0 is 4."},{"key":"c","text":"The lines x + 2y = 0 and 2x − y = 0 are perpendicular."},{"key":"d","text":"The distance from (0, 0) to 3x + 4y − 10 = 0 is 10."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: 1·2 + 2·(−1) = 0.

Why not the others:
- **A:** False: Vertical lines have none.
- **B:** False: Put y = 0: x = 2.
- **D:** False: |−10|/5 = 2.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about straight lines is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Lines with slopes 2 and 1/2 are perpendicular."},{"key":"b","text":"Every line has a slope."},{"key":"c","text":"y = kx + b passes through (b, 0)."},{"key":"d","text":"y = kx + b passes through (0, b)."}]$j$::jsonb, 'engine:PD.M3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about straight lines is correct?$j$ and x.options = $j$[{"key":"a","text":"Lines with slopes 2 and 1/2 are perpendicular."},{"key":"b","text":"Every line has a slope."},{"key":"c","text":"y = kx + b passes through (b, 0)."},{"key":"d","text":"y = kx + b passes through (0, b)."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Put x = 0.

Why not the others:
- **A:** False: Product must be −1.
- **B:** False: Vertical lines have none.
- **C:** False: It passes through (0, b).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about straight lines is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"y = kx + b passes through (b, 0)."},{"key":"b","text":"The midpoint of (1, 3) and (5, −1) is (3, 1)."},{"key":"c","text":"Every line has an angle of inclination."},{"key":"d","text":"A vertical line has no slope."}]$j$::jsonb, 'engine:PD.M3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about straight lines is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"y = kx + b passes through (b, 0)."},{"key":"b","text":"The midpoint of (1, 3) and (5, −1) is (3, 1)."},{"key":"c","text":"Every line has an angle of inclination."},{"key":"d","text":"A vertical line has no slope."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: It passes through (0, b).

Why not the others:
- **B:** True: Average the coordinates.
- **C:** True: Defined for all lines (0° ≤ α < 180°).
- **D:** True: tan 90° is undefined.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about straight lines is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"y = kx + b passes through (0, b)."},{"key":"b","text":"The x-intercept of 2x + y − 4 = 0 is 4."},{"key":"c","text":"Every line has an angle of inclination."},{"key":"d","text":"The midpoint of (1, 3) and (5, −1) is (3, 1)."}]$j$::jsonb, 'engine:PD.M3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about straight lines is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"y = kx + b passes through (0, b)."},{"key":"b","text":"The x-intercept of 2x + y − 4 = 0 is 4."},{"key":"c","text":"Every line has an angle of inclination."},{"key":"d","text":"The midpoint of (1, 3) and (5, −1) is (3, 1)."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Put y = 0: x = 2.

Why not the others:
- **A:** True: Put x = 0.
- **C:** True: Defined for all lines (0° ≤ α < 180°).
- **D:** True: Average the coordinates.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about straight lines is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Lines with slopes 2 and 1/2 are perpendicular."},{"key":"b","text":"Every line has an angle of inclination."},{"key":"c","text":"The distance from (0, 0) to 3x + 4y − 10 = 0 is 10."},{"key":"d","text":"The x-intercept of 2x + y − 4 = 0 is 4."}]$j$::jsonb, 'engine:PD.M3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about straight lines is correct?$j$ and x.options = $j$[{"key":"a","text":"Lines with slopes 2 and 1/2 are perpendicular."},{"key":"b","text":"Every line has an angle of inclination."},{"key":"c","text":"The distance from (0, 0) to 3x + 4y − 10 = 0 is 10."},{"key":"d","text":"The x-intercept of 2x + y − 4 = 0 is 4."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Defined for all lines (0° ≤ α < 180°).

Why not the others:
- **A:** False: Product must be −1.
- **C:** False: |−10|/5 = 2.
- **D:** False: Put y = 0: x = 2.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M3.1.t009', pg_temp.tid('csca_math', 3, 1), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"PD.M3.1.t009","topic":"M3.1","level":2,"vars":{"a":{"int":[1,6]},"b":{"int":[1,6]}},"constraints":["a != b"],"variants":[{"stems":["A line has x-intercept {a} and y-intercept {b}. Its equation is:"],"answer_text":"$\\dfrac{x}{{a}} + \\dfrac{y}{{b}} = 1$","distractors":[{"text":"$\\dfrac{x}{{b}} + \\dfrac{y}{{a}} = 1$","why":"x is divided by the x-intercept."},{"text":"${a}x + {b}y = 1$","why":"Intercept form: x/a + y/b = 1."},{"text":"$\\dfrac{x}{{a}} - \\dfrac{y}{{b}} = 1$","why":"Both intercepts are positive."}],"solution":["Intercept form: x/a + y/b = 1.","Here a = {a}, b = {b}."]},{"stems":["The line through (0, {b}) and ({a}, 0) makes a triangle with the axes. What is its area?"],"answer":"a*b/2","format":"auto","distractors":[{"expr":"a*b","why":"Triangle area = ½ × base × height."},{"expr":"(a+b)/2","why":"Multiply the legs."},{"expr":"sqrt(a*a+b*b)","why":"That is the hypotenuse length."}],"solution":["Legs {a} and {b}.","Area = ½ × {a} × {b} = {=a*b/2}."]}],"concept":["Intercept form x/a + y/b = 1."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M2.10.t003', pg_temp.tid('csca_math', 2, 10), 'template', 1, 'csca', 'en', $j${"kind":"template","id":"PD.M2.10.t003","topic":"M2.10","level":1,"vars":{"a":{"int":[-5,9]},"d":{"int":[-4,5]},"n":{"int":[6,20]}},"constraints":["d != 0"],"variants":[{"stems":["In an arithmetic sequence $a_1 = {a}$ and $d = {d}$. Find $a_{{n}}$."],"answer":"a+(n-1)*d","format":"int","distractors":[{"expr":"a+n*d","why":"aₙ = a₁ + (n − 1)d."},{"expr":"n*d","why":"Start from a₁ = {a}."},{"expr":"a+(n-2)*d","why":"From a₁ to aₙ there are n − 1 steps."}],"solution":["aₙ = a₁ + (n − 1)d = {a} + {=n-1} × ({d}).","= {=a+(n-1)*d}."]},{"stems":["In an arithmetic sequence $a_1 = {a}$ and $d = {d}$. Find $S_{{n}}$."],"answer":"n*a+n*(n-1)/2*d","format":"int","distractors":[{"expr":"n*a+n*n/2*d","why":"Sₙ = na₁ + n(n − 1)d/2."},{"expr":"n*(a+(n-1)*d)","why":"That is n × aₙ; average the first and last terms."},{"expr":"n*a+(n-1)*d","why":"The d-part is n(n − 1)/2 × d."}],"solution":["Sₙ = na₁ + n(n − 1)d/2.","= {=n*a} + {=n*(n-1)/2} × ({d}) = {=n*a+n*(n-1)/2*d}."]}],"concept":["aₙ = a₁ + (n−1)d; Sₙ = n(a₁ + aₙ)/2."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_1 = 8$ and $d = 5$. Find $S_{13}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"494"},{"key":"b","text":"164"},{"key":"c","text":"884"},{"key":"d","text":"988"}]$j$::jsonb, 'engine:PD.M2.10.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_1 = 8$ and $d = 5$. Find $S_{13}$.$j$ and x.options = $j$[{"key":"a","text":"494"},{"key":"b","text":"164"},{"key":"c","text":"884"},{"key":"d","text":"988"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Sₙ = na₁ + n(n − 1)d/2.
= 104 + 78 × (5) = 494.

Why not the others:
- **B:** The d-part is n(n − 1)/2 × d.
- **C:** That is n × aₙ; average the first and last terms.
- **D:** A common slip value — recheck each step.

> aₙ = a₁ + (n−1)d; Sₙ = n(a₁ + aₙ)/2.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_1 = 9$ and $d = 2$. Find $S_{19}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"207"},{"key":"b","text":"855"},{"key":"c","text":"513"},{"key":"d","text":"532"}]$j$::jsonb, 'engine:PD.M2.10.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_1 = 9$ and $d = 2$. Find $S_{19}$.$j$ and x.options = $j$[{"key":"a","text":"207"},{"key":"b","text":"855"},{"key":"c","text":"513"},{"key":"d","text":"532"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Sₙ = na₁ + n(n − 1)d/2.
= 171 + 171 × (2) = 513.

Why not the others:
- **A:** The d-part is n(n − 1)/2 × d.
- **B:** That is n × aₙ; average the first and last terms.
- **D:** Sₙ = na₁ + n(n − 1)d/2.

> aₙ = a₁ + (n−1)d; Sₙ = n(a₁ + aₙ)/2.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_1 = 1$ and $d = -4$. Find $S_{10}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−350"},{"key":"b","text":"−170"},{"key":"c","text":"−190"},{"key":"d","text":"−26"}]$j$::jsonb, 'engine:PD.M2.10.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_1 = 1$ and $d = -4$. Find $S_{10}$.$j$ and x.options = $j$[{"key":"a","text":"−350"},{"key":"b","text":"−170"},{"key":"c","text":"−190"},{"key":"d","text":"−26"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Sₙ = na₁ + n(n − 1)d/2.
= 10 + 45 × (−4) = −170.

Why not the others:
- **A:** That is n × aₙ; average the first and last terms.
- **C:** Sₙ = na₁ + n(n − 1)d/2.
- **D:** The d-part is n(n − 1)/2 × d.

> aₙ = a₁ + (n−1)d; Sₙ = n(a₁ + aₙ)/2.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_1 = -4$ and $d = 3$. Find $a_{19}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"57"},{"key":"b","text":"50"},{"key":"c","text":"47"},{"key":"d","text":"53"}]$j$::jsonb, 'engine:PD.M2.10.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_1 = -4$ and $d = 3$. Find $a_{19}$.$j$ and x.options = $j$[{"key":"a","text":"57"},{"key":"b","text":"50"},{"key":"c","text":"47"},{"key":"d","text":"53"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$aₙ = a₁ + (n − 1)d = −4 + 18 × (3).
= 50.

Why not the others:
- **A:** Start from a₁ = −4.
- **C:** From a₁ to aₙ there are n − 1 steps.
- **D:** aₙ = a₁ + (n − 1)d.

> aₙ = a₁ + (n−1)d; Sₙ = n(a₁ + aₙ)/2.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_1 = -4$ and $d = -4$. Find $S_{20}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−156"},{"key":"b","text":"−840"},{"key":"c","text":"−1600"},{"key":"d","text":"−880"}]$j$::jsonb, 'engine:PD.M2.10.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_1 = -4$ and $d = -4$. Find $S_{20}$.$j$ and x.options = $j$[{"key":"a","text":"−156"},{"key":"b","text":"−840"},{"key":"c","text":"−1600"},{"key":"d","text":"−880"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Sₙ = na₁ + n(n − 1)d/2.
= −80 + 190 × (−4) = −840.

Why not the others:
- **A:** The d-part is n(n − 1)/2 × d.
- **C:** That is n × aₙ; average the first and last terms.
- **D:** Sₙ = na₁ + n(n − 1)d/2.

> aₙ = a₁ + (n−1)d; Sₙ = n(a₁ + aₙ)/2.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_1 = 0$ and $d = 4$. Find $S_{8}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"28"},{"key":"b","text":"112"},{"key":"c","text":"224"},{"key":"d","text":"128"}]$j$::jsonb, 'engine:PD.M2.10.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_1 = 0$ and $d = 4$. Find $S_{8}$.$j$ and x.options = $j$[{"key":"a","text":"28"},{"key":"b","text":"112"},{"key":"c","text":"224"},{"key":"d","text":"128"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Sₙ = na₁ + n(n − 1)d/2.
= 0 + 28 × (4) = 112.

Why not the others:
- **A:** The d-part is n(n − 1)/2 × d.
- **C:** That is n × aₙ; average the first and last terms.
- **D:** Sₙ = na₁ + n(n − 1)d/2.

> aₙ = a₁ + (n−1)d; Sₙ = n(a₁ + aₙ)/2.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_1 = 6$ and $d = 3$. Find $S_{17}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1020"},{"key":"b","text":"918"},{"key":"c","text":"510"},{"key":"d","text":"150"}]$j$::jsonb, 'engine:PD.M2.10.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_1 = 6$ and $d = 3$. Find $S_{17}$.$j$ and x.options = $j$[{"key":"a","text":"1020"},{"key":"b","text":"918"},{"key":"c","text":"510"},{"key":"d","text":"150"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Sₙ = na₁ + n(n − 1)d/2.
= 102 + 136 × (3) = 510.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** That is n × aₙ; average the first and last terms.
- **D:** The d-part is n(n − 1)/2 × d.

> aₙ = a₁ + (n−1)d; Sₙ = n(a₁ + aₙ)/2.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_1 = -4$ and $d = 3$. Find $a_{8}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"17"},{"key":"b","text":"24"},{"key":"c","text":"20"},{"key":"d","text":"14"}]$j$::jsonb, 'engine:PD.M2.10.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_1 = -4$ and $d = 3$. Find $a_{8}$.$j$ and x.options = $j$[{"key":"a","text":"17"},{"key":"b","text":"24"},{"key":"c","text":"20"},{"key":"d","text":"14"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$aₙ = a₁ + (n − 1)d = −4 + 7 × (3).
= 17.

Why not the others:
- **B:** Start from a₁ = −4.
- **C:** aₙ = a₁ + (n − 1)d.
- **D:** From a₁ to aₙ there are n − 1 steps.

> aₙ = a₁ + (n−1)d; Sₙ = n(a₁ + aₙ)/2.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_1 = 4$ and $d = 2$. Find $S_{12}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"180"},{"key":"b","text":"312"},{"key":"c","text":"192"},{"key":"d","text":"70"}]$j$::jsonb, 'engine:PD.M2.10.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_1 = 4$ and $d = 2$. Find $S_{12}$.$j$ and x.options = $j$[{"key":"a","text":"180"},{"key":"b","text":"312"},{"key":"c","text":"192"},{"key":"d","text":"70"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Sₙ = na₁ + n(n − 1)d/2.
= 48 + 66 × (2) = 180.

Why not the others:
- **B:** That is n × aₙ; average the first and last terms.
- **C:** Sₙ = na₁ + n(n − 1)d/2.
- **D:** The d-part is n(n − 1)/2 × d.

> aₙ = a₁ + (n−1)d; Sₙ = n(a₁ + aₙ)/2.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_1 = -2$ and $d = 3$. Find $S_{7}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"112"},{"key":"b","text":"4"},{"key":"c","text":"49"},{"key":"d","text":"98"}]$j$::jsonb, 'engine:PD.M2.10.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_1 = -2$ and $d = 3$. Find $S_{7}$.$j$ and x.options = $j$[{"key":"a","text":"112"},{"key":"b","text":"4"},{"key":"c","text":"49"},{"key":"d","text":"98"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Sₙ = na₁ + n(n − 1)d/2.
= −14 + 21 × (3) = 49.

Why not the others:
- **A:** That is n × aₙ; average the first and last terms.
- **B:** The d-part is n(n − 1)/2 × d.
- **D:** A common slip value — recheck each step.

> aₙ = a₁ + (n−1)d; Sₙ = n(a₁ + aₙ)/2.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_1 = 2$ and $d = 1$. Find $a_{15}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"15"},{"key":"b","text":"16"},{"key":"c","text":"32"},{"key":"d","text":"17"}]$j$::jsonb, 'engine:PD.M2.10.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_1 = 2$ and $d = 1$. Find $a_{15}$.$j$ and x.options = $j$[{"key":"a","text":"15"},{"key":"b","text":"16"},{"key":"c","text":"32"},{"key":"d","text":"17"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$aₙ = a₁ + (n − 1)d = 2 + 14 × (1).
= 16.

Why not the others:
- **A:** Start from a₁ = 2.
- **C:** A common slip value — recheck each step.
- **D:** aₙ = a₁ + (n − 1)d.

> aₙ = a₁ + (n−1)d; Sₙ = n(a₁ + aₙ)/2.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_1 = 8$ and $d = -1$. Find $a_{19}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−10"},{"key":"b","text":"−9"},{"key":"c","text":"−11"},{"key":"d","text":"−19"}]$j$::jsonb, 'engine:PD.M2.10.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_1 = 8$ and $d = -1$. Find $a_{19}$.$j$ and x.options = $j$[{"key":"a","text":"−10"},{"key":"b","text":"−9"},{"key":"c","text":"−11"},{"key":"d","text":"−19"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$aₙ = a₁ + (n − 1)d = 8 + 18 × (−1).
= −10.

Why not the others:
- **B:** From a₁ to aₙ there are n − 1 steps.
- **C:** aₙ = a₁ + (n − 1)d.
- **D:** Start from a₁ = 8.

> aₙ = a₁ + (n−1)d; Sₙ = n(a₁ + aₙ)/2.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_1 = 7$ and $d = -4$. Find $S_{19}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"61"},{"key":"b","text":"−589"},{"key":"c","text":"−551"},{"key":"d","text":"−1235"}]$j$::jsonb, 'engine:PD.M2.10.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_1 = 7$ and $d = -4$. Find $S_{19}$.$j$ and x.options = $j$[{"key":"a","text":"61"},{"key":"b","text":"−589"},{"key":"c","text":"−551"},{"key":"d","text":"−1235"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Sₙ = na₁ + n(n − 1)d/2.
= 133 + 171 × (−4) = −551.

Why not the others:
- **A:** The d-part is n(n − 1)/2 × d.
- **B:** Sₙ = na₁ + n(n − 1)d/2.
- **D:** That is n × aₙ; average the first and last terms.

> aₙ = a₁ + (n−1)d; Sₙ = n(a₁ + aₙ)/2.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_1 = -4$ and $d = -2$. Find $S_{6}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−60"},{"key":"b","text":"−84"},{"key":"c","text":"−34"},{"key":"d","text":"−54"}]$j$::jsonb, 'engine:PD.M2.10.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_1 = -4$ and $d = -2$. Find $S_{6}$.$j$ and x.options = $j$[{"key":"a","text":"−60"},{"key":"b","text":"−84"},{"key":"c","text":"−34"},{"key":"d","text":"−54"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Sₙ = na₁ + n(n − 1)d/2.
= −24 + 15 × (−2) = −54.

Why not the others:
- **A:** Sₙ = na₁ + n(n − 1)d/2.
- **B:** That is n × aₙ; average the first and last terms.
- **C:** The d-part is n(n − 1)/2 × d.

> aₙ = a₁ + (n−1)d; Sₙ = n(a₁ + aₙ)/2.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_1 = 4$ and $d = -3$. Find $S_{8}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"11"},{"key":"b","text":"−136"},{"key":"c","text":"−64"},{"key":"d","text":"−52"}]$j$::jsonb, 'engine:PD.M2.10.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_1 = 4$ and $d = -3$. Find $S_{8}$.$j$ and x.options = $j$[{"key":"a","text":"11"},{"key":"b","text":"−136"},{"key":"c","text":"−64"},{"key":"d","text":"−52"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Sₙ = na₁ + n(n − 1)d/2.
= 32 + 28 × (−3) = −52.

Why not the others:
- **A:** The d-part is n(n − 1)/2 × d.
- **B:** That is n × aₙ; average the first and last terms.
- **C:** Sₙ = na₁ + n(n − 1)d/2.

> aₙ = a₁ + (n−1)d; Sₙ = n(a₁ + aₙ)/2.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_1 = 2$ and $d = 1$. Find $a_{9}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"9"},{"key":"b","text":"20"},{"key":"c","text":"10"},{"key":"d","text":"11"}]$j$::jsonb, 'engine:PD.M2.10.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_1 = 2$ and $d = 1$. Find $a_{9}$.$j$ and x.options = $j$[{"key":"a","text":"9"},{"key":"b","text":"20"},{"key":"c","text":"10"},{"key":"d","text":"11"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$aₙ = a₁ + (n − 1)d = 2 + 8 × (1).
= 10.

Why not the others:
- **A:** Start from a₁ = 2.
- **B:** A common slip value — recheck each step.
- **D:** aₙ = a₁ + (n − 1)d.

> aₙ = a₁ + (n−1)d; Sₙ = n(a₁ + aₙ)/2.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_1 = 1$ and $d = 2$. Find $a_{8}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"15"},{"key":"b","text":"16"},{"key":"c","text":"17"},{"key":"d","text":"13"}]$j$::jsonb, 'engine:PD.M2.10.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_1 = 1$ and $d = 2$. Find $a_{8}$.$j$ and x.options = $j$[{"key":"a","text":"15"},{"key":"b","text":"16"},{"key":"c","text":"17"},{"key":"d","text":"13"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$aₙ = a₁ + (n − 1)d = 1 + 7 × (2).
= 15.

Why not the others:
- **B:** Start from a₁ = 1.
- **C:** aₙ = a₁ + (n − 1)d.
- **D:** From a₁ to aₙ there are n − 1 steps.

> aₙ = a₁ + (n−1)d; Sₙ = n(a₁ + aₙ)/2.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_1 = 2$ and $d = -1$. Find $S_{14}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−63"},{"key":"b","text":"−154"},{"key":"c","text":"−70"},{"key":"d","text":"15"}]$j$::jsonb, 'engine:PD.M2.10.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_1 = 2$ and $d = -1$. Find $S_{14}$.$j$ and x.options = $j$[{"key":"a","text":"−63"},{"key":"b","text":"−154"},{"key":"c","text":"−70"},{"key":"d","text":"15"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Sₙ = na₁ + n(n − 1)d/2.
= 28 + 91 × (−1) = −63.

Why not the others:
- **B:** That is n × aₙ; average the first and last terms.
- **C:** Sₙ = na₁ + n(n − 1)d/2.
- **D:** The d-part is n(n − 1)/2 × d.

> aₙ = a₁ + (n−1)d; Sₙ = n(a₁ + aₙ)/2.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_1 = 8$ and $d = 5$. Find $S_{16}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"728"},{"key":"b","text":"1328"},{"key":"c","text":"203"},{"key":"d","text":"768"}]$j$::jsonb, 'engine:PD.M2.10.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_1 = 8$ and $d = 5$. Find $S_{16}$.$j$ and x.options = $j$[{"key":"a","text":"728"},{"key":"b","text":"1328"},{"key":"c","text":"203"},{"key":"d","text":"768"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Sₙ = na₁ + n(n − 1)d/2.
= 128 + 120 × (5) = 728.

Why not the others:
- **B:** That is n × aₙ; average the first and last terms.
- **C:** The d-part is n(n − 1)/2 × d.
- **D:** Sₙ = na₁ + n(n − 1)d/2.

> aₙ = a₁ + (n−1)d; Sₙ = n(a₁ + aₙ)/2.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_1 = 5$ and $d = 1$. Find $a_{7}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"12"},{"key":"b","text":"11"},{"key":"c","text":"7"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:PD.M2.10.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_1 = 5$ and $d = 1$. Find $a_{7}$.$j$ and x.options = $j$[{"key":"a","text":"12"},{"key":"b","text":"11"},{"key":"c","text":"7"},{"key":"d","text":"10"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$aₙ = a₁ + (n − 1)d = 5 + 6 × (1).
= 11.

Why not the others:
- **A:** aₙ = a₁ + (n − 1)d.
- **C:** Start from a₁ = 5.
- **D:** From a₁ to aₙ there are n − 1 steps.

> aₙ = a₁ + (n−1)d; Sₙ = n(a₁ + aₙ)/2.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_1 = 1$ and $d = 4$. Find $a_{20}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"77"},{"key":"b","text":"81"},{"key":"c","text":"80"},{"key":"d","text":"73"}]$j$::jsonb, 'engine:PD.M2.10.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_1 = 1$ and $d = 4$. Find $a_{20}$.$j$ and x.options = $j$[{"key":"a","text":"77"},{"key":"b","text":"81"},{"key":"c","text":"80"},{"key":"d","text":"73"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$aₙ = a₁ + (n − 1)d = 1 + 19 × (4).
= 77.

Why not the others:
- **B:** aₙ = a₁ + (n − 1)d.
- **C:** Start from a₁ = 1.
- **D:** From a₁ to aₙ there are n − 1 steps.

> aₙ = a₁ + (n−1)d; Sₙ = n(a₁ + aₙ)/2.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_1 = -3$ and $d = 4$. Find $a_{20}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"77"},{"key":"b","text":"69"},{"key":"c","text":"73"},{"key":"d","text":"80"}]$j$::jsonb, 'engine:PD.M2.10.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_1 = -3$ and $d = 4$. Find $a_{20}$.$j$ and x.options = $j$[{"key":"a","text":"77"},{"key":"b","text":"69"},{"key":"c","text":"73"},{"key":"d","text":"80"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$aₙ = a₁ + (n − 1)d = −3 + 19 × (4).
= 73.

Why not the others:
- **A:** aₙ = a₁ + (n − 1)d.
- **B:** From a₁ to aₙ there are n − 1 steps.
- **D:** Start from a₁ = −3.

> aₙ = a₁ + (n−1)d; Sₙ = n(a₁ + aₙ)/2.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_1 = -4$ and $d = -3$. Find $a_{16}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−46"},{"key":"b","text":"−49"},{"key":"c","text":"−52"},{"key":"d","text":"−48"}]$j$::jsonb, 'engine:PD.M2.10.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_1 = -4$ and $d = -3$. Find $a_{16}$.$j$ and x.options = $j$[{"key":"a","text":"−46"},{"key":"b","text":"−49"},{"key":"c","text":"−52"},{"key":"d","text":"−48"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$aₙ = a₁ + (n − 1)d = −4 + 15 × (−3).
= −49.

Why not the others:
- **A:** From a₁ to aₙ there are n − 1 steps.
- **C:** aₙ = a₁ + (n − 1)d.
- **D:** Start from a₁ = −4.

> aₙ = a₁ + (n−1)d; Sₙ = n(a₁ + aₙ)/2.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_1 = 0$ and $d = -3$. Find $S_{17}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−48"},{"key":"b","text":"−204"},{"key":"c","text":"−816"},{"key":"d","text":"−408"}]$j$::jsonb, 'engine:PD.M2.10.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_1 = 0$ and $d = -3$. Find $S_{17}$.$j$ and x.options = $j$[{"key":"a","text":"−48"},{"key":"b","text":"−204"},{"key":"c","text":"−816"},{"key":"d","text":"−408"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Sₙ = na₁ + n(n − 1)d/2.
= 0 + 136 × (−3) = −408.

Why not the others:
- **A:** The d-part is n(n − 1)/2 × d.
- **B:** A common slip value — recheck each step.
- **C:** That is n × aₙ; average the first and last terms.

> aₙ = a₁ + (n−1)d; Sₙ = n(a₁ + aₙ)/2.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M2.10.t004', pg_temp.tid('csca_math', 2, 10), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"PD.M2.10.t004","topic":"M2.10","level":2,"vars":{"a":{"int":[-6,8]},"d":{"int":[-3,4]},"p":{"int":[2,5]},"q":{"int":[6,10]}},"constraints":["d != 0"],"variants":[{"stems":["In an arithmetic sequence $a_{{p}} = {=a+(p-1)*d}$ and $a_{{q}} = {=a+(q-1)*d}$. Find the common difference d."],"answer":"d","format":"int","distractors":[{"expr":"d*(q-p)","why":"Divide the difference by q − p = {=q-p}."},{"expr":"-d","why":"d = (a_q − a_p)/(q − p): keep the order."},{"expr":"d+1","why":"({=(q-p)*d})/{=q-p} = {d}."}],"solution":["$a_{{q}} - a_{{p}} = ({q} - {p})d$.","d = {=(q-p)*d}/{=q-p} = {d}."]},{"stems":["In an arithmetic sequence $a_{{p}} = {=a+(p-1)*d}$ and $a_{{q}} = {=a+(q-1)*d}$. Find $a_1$."],"answer":"a","format":"int","distractors":[{"expr":"a+d","why":"That is a₂."},{"expr":"a-d","why":"a₁ = a_p − (p − 1)d."},{"expr":"a+(p-1)*d","why":"That is a_p itself."}],"solution":["d = {d} (from the two terms).","$a_1 = a_{{p}} - {=p-1}d$ = {a}."]}],"concept":["a_m − a_n = (m − n)d."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M2.10.t005', pg_temp.tid('csca_math', 2, 10), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"PD.M2.10.t005","topic":"M2.10","level":2,"vars":{"m":{"int":[2,9]},"s":{"int":[3,9]}},"variants":[{"stems":["In an arithmetic sequence $a_{{m}} + a_{{=20-m}} = {=2*s}$. Find $a_{10}$."],"answer":"s","format":"int","distractors":[{"expr":"2*s","why":"a_m + a_n = 2a₁₀ when m + n = 20."},{"expr":"s/2","why":"Half of {=2*s} is {s}."},{"expr":"s+m","why":"Use the symmetry property."}],"solution":["{m} + {=20-m} = 10 + 10, so the two terms add to 2a₁₀.","a₁₀ = {s}."]},{"stems":["In an arithmetic sequence $a_{{m}} + a_{{=20-m}} = {=2*s}$. Find $S_{19}$."],"answer":"19*s","format":"int","distractors":[{"expr":"38*s","why":"S₁₉ = 19(a₁ + a₁₉)/2 = 19a₁₀."},{"expr":"19*s/2","why":"a₁ + a₁₉ = 2a₁₀ = {=2*s}; then ÷2 gives 19 × {s}."},{"expr":"20*s","why":"19 terms."}],"solution":["a₁ + a₁₉ = 2a₁₀ = {=2*s}.","S₁₉ = 19 × {=2*s}/2 = {=19*s}."]}],"concept":["m + n = p + q ⇒ a_m + a_n = a_p + a_q; S_{2k−1} = (2k−1)a_k."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{9} + a_{11} = 12$. Find $a_{10}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"15"},{"key":"c","text":"12"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:PD.M2.10.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{9} + a_{11} = 12$. Find $a_{10}$.$j$ and x.options = $j$[{"key":"a","text":"6"},{"key":"b","text":"15"},{"key":"c","text":"12"},{"key":"d","text":"3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$9 + 11 = 10 + 10, so the two terms add to 2a₁₀.
a₁₀ = 6.

Why not the others:
- **B:** Use the symmetry property.
- **C:** a_m + a_n = 2a₁₀ when m + n = 20.
- **D:** Half of 12 is 6.

> m + n = p + q ⇒ a_m + a_n = a_p + a_q; S_{2k−1} = (2k−1)a_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{8} + a_{12} = 18$. Find $S_{19}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"172"},{"key":"b","text":"342"},{"key":"c","text":"180"},{"key":"d","text":"171"}]$j$::jsonb, 'engine:PD.M2.10.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{8} + a_{12} = 18$. Find $S_{19}$.$j$ and x.options = $j$[{"key":"a","text":"172"},{"key":"b","text":"342"},{"key":"c","text":"180"},{"key":"d","text":"171"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a₁ + a₁₉ = 2a₁₀ = 18.
S₁₉ = 19 × 18/2 = 171.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** S₁₉ = 19(a₁ + a₁₉)/2 = 19a₁₀.
- **C:** 19 terms.

> m + n = p + q ⇒ a_m + a_n = a_p + a_q; S_{2k−1} = (2k−1)a_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{8} + a_{12} = 14$. Find $a_{10}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"14"},{"key":"c","text":"15"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:PD.M2.10.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{8} + a_{12} = 14$. Find $a_{10}$.$j$ and x.options = $j$[{"key":"a","text":"8"},{"key":"b","text":"14"},{"key":"c","text":"15"},{"key":"d","text":"7"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$8 + 12 = 10 + 10, so the two terms add to 2a₁₀.
a₁₀ = 7.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** a_m + a_n = 2a₁₀ when m + n = 20.
- **C:** Use the symmetry property.

> m + n = p + q ⇒ a_m + a_n = a_p + a_q; S_{2k−1} = (2k−1)a_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{3} + a_{17} = 8$. Find $S_{19}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"38"},{"key":"b","text":"76"},{"key":"c","text":"152"},{"key":"d","text":"80"}]$j$::jsonb, 'engine:PD.M2.10.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{3} + a_{17} = 8$. Find $S_{19}$.$j$ and x.options = $j$[{"key":"a","text":"38"},{"key":"b","text":"76"},{"key":"c","text":"152"},{"key":"d","text":"80"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a₁ + a₁₉ = 2a₁₀ = 8.
S₁₉ = 19 × 8/2 = 76.

Why not the others:
- **A:** a₁ + a₁₉ = 2a₁₀ = 8; then ÷2 gives 19 × 4.
- **C:** S₁₉ = 19(a₁ + a₁₉)/2 = 19a₁₀.
- **D:** 19 terms.

> m + n = p + q ⇒ a_m + a_n = a_p + a_q; S_{2k−1} = (2k−1)a_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{7} + a_{13} = 18$. Find $S_{19}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"180"},{"key":"b","text":"342"},{"key":"c","text":"172"},{"key":"d","text":"171"}]$j$::jsonb, 'engine:PD.M2.10.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{7} + a_{13} = 18$. Find $S_{19}$.$j$ and x.options = $j$[{"key":"a","text":"180"},{"key":"b","text":"342"},{"key":"c","text":"172"},{"key":"d","text":"171"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a₁ + a₁₉ = 2a₁₀ = 18.
S₁₉ = 19 × 18/2 = 171.

Why not the others:
- **A:** 19 terms.
- **B:** S₁₉ = 19(a₁ + a₁₉)/2 = 19a₁₀.
- **C:** A common slip value — recheck each step.

> m + n = p + q ⇒ a_m + a_n = a_p + a_q; S_{2k−1} = (2k−1)a_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{3} + a_{17} = 18$. Find $a_{10}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"9"},{"key":"b","text":"18"},{"key":"c","text":"12"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:PD.M2.10.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{3} + a_{17} = 18$. Find $a_{10}$.$j$ and x.options = $j$[{"key":"a","text":"9"},{"key":"b","text":"18"},{"key":"c","text":"12"},{"key":"d","text":"10"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$3 + 17 = 10 + 10, so the two terms add to 2a₁₀.
a₁₀ = 9.

Why not the others:
- **B:** a_m + a_n = 2a₁₀ when m + n = 20.
- **C:** Use the symmetry property.
- **D:** A common slip value — recheck each step.

> m + n = p + q ⇒ a_m + a_n = a_p + a_q; S_{2k−1} = (2k−1)a_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{7} + a_{13} = 6$. Find $S_{19}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"58"},{"key":"b","text":"60"},{"key":"c","text":"114"},{"key":"d","text":"57"}]$j$::jsonb, 'engine:PD.M2.10.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{7} + a_{13} = 6$. Find $S_{19}$.$j$ and x.options = $j$[{"key":"a","text":"58"},{"key":"b","text":"60"},{"key":"c","text":"114"},{"key":"d","text":"57"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a₁ + a₁₉ = 2a₁₀ = 6.
S₁₉ = 19 × 6/2 = 57.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** 19 terms.
- **C:** S₁₉ = 19(a₁ + a₁₉)/2 = 19a₁₀.

> m + n = p + q ⇒ a_m + a_n = a_p + a_q; S_{2k−1} = (2k−1)a_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{8} + a_{12} = 14$. Find $S_{19}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"133"},{"key":"b","text":"140"},{"key":"c","text":"134"},{"key":"d","text":"266"}]$j$::jsonb, 'engine:PD.M2.10.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{8} + a_{12} = 14$. Find $S_{19}$.$j$ and x.options = $j$[{"key":"a","text":"133"},{"key":"b","text":"140"},{"key":"c","text":"134"},{"key":"d","text":"266"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a₁ + a₁₉ = 2a₁₀ = 14.
S₁₉ = 19 × 14/2 = 133.

Why not the others:
- **B:** 19 terms.
- **C:** A common slip value — recheck each step.
- **D:** S₁₉ = 19(a₁ + a₁₉)/2 = 19a₁₀.

> m + n = p + q ⇒ a_m + a_n = a_p + a_q; S_{2k−1} = (2k−1)a_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{5} + a_{15} = 12$. Find $a_{10}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"12"},{"key":"c","text":"11"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:PD.M2.10.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{5} + a_{15} = 12$. Find $a_{10}$.$j$ and x.options = $j$[{"key":"a","text":"6"},{"key":"b","text":"12"},{"key":"c","text":"11"},{"key":"d","text":"3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$5 + 15 = 10 + 10, so the two terms add to 2a₁₀.
a₁₀ = 6.

Why not the others:
- **B:** a_m + a_n = 2a₁₀ when m + n = 20.
- **C:** Use the symmetry property.
- **D:** Half of 12 is 6.

> m + n = p + q ⇒ a_m + a_n = a_p + a_q; S_{2k−1} = (2k−1)a_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{2} + a_{18} = 10$. Find $S_{19}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"190"},{"key":"b","text":"100"},{"key":"c","text":"95"},{"key":"d","text":"96"}]$j$::jsonb, 'engine:PD.M2.10.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{2} + a_{18} = 10$. Find $S_{19}$.$j$ and x.options = $j$[{"key":"a","text":"190"},{"key":"b","text":"100"},{"key":"c","text":"95"},{"key":"d","text":"96"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$a₁ + a₁₉ = 2a₁₀ = 10.
S₁₉ = 19 × 10/2 = 95.

Why not the others:
- **A:** S₁₉ = 19(a₁ + a₁₉)/2 = 19a₁₀.
- **B:** 19 terms.
- **D:** A common slip value — recheck each step.

> m + n = p + q ⇒ a_m + a_n = a_p + a_q; S_{2k−1} = (2k−1)a_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{2} + a_{18} = 18$. Find $S_{19}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"342"},{"key":"b","text":"172"},{"key":"c","text":"180"},{"key":"d","text":"171"}]$j$::jsonb, 'engine:PD.M2.10.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{2} + a_{18} = 18$. Find $S_{19}$.$j$ and x.options = $j$[{"key":"a","text":"342"},{"key":"b","text":"172"},{"key":"c","text":"180"},{"key":"d","text":"171"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a₁ + a₁₉ = 2a₁₀ = 18.
S₁₉ = 19 × 18/2 = 171.

Why not the others:
- **A:** S₁₉ = 19(a₁ + a₁₉)/2 = 19a₁₀.
- **B:** A common slip value — recheck each step.
- **C:** 19 terms.

> m + n = p + q ⇒ a_m + a_n = a_p + a_q; S_{2k−1} = (2k−1)a_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{9} + a_{11} = 18$. Find $a_{10}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"8"},{"key":"c","text":"18"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:PD.M2.10.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{9} + a_{11} = 18$. Find $a_{10}$.$j$ and x.options = $j$[{"key":"a","text":"10"},{"key":"b","text":"8"},{"key":"c","text":"18"},{"key":"d","text":"9"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$9 + 11 = 10 + 10, so the two terms add to 2a₁₀.
a₁₀ = 9.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** A common slip value — recheck each step.
- **C:** a_m + a_n = 2a₁₀ when m + n = 20.

> m + n = p + q ⇒ a_m + a_n = a_p + a_q; S_{2k−1} = (2k−1)a_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{7} + a_{13} = 10$. Find $a_{10}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"12"},{"key":"c","text":"5"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:PD.M2.10.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{7} + a_{13} = 10$. Find $a_{10}$.$j$ and x.options = $j$[{"key":"a","text":"6"},{"key":"b","text":"12"},{"key":"c","text":"5"},{"key":"d","text":"10"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$7 + 13 = 10 + 10, so the two terms add to 2a₁₀.
a₁₀ = 5.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** Use the symmetry property.
- **D:** a_m + a_n = 2a₁₀ when m + n = 20.

> m + n = p + q ⇒ a_m + a_n = a_p + a_q; S_{2k−1} = (2k−1)a_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{6} + a_{14} = 8$. Find $S_{19}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"80"},{"key":"b","text":"76"},{"key":"c","text":"152"},{"key":"d","text":"38"}]$j$::jsonb, 'engine:PD.M2.10.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{6} + a_{14} = 8$. Find $S_{19}$.$j$ and x.options = $j$[{"key":"a","text":"80"},{"key":"b","text":"76"},{"key":"c","text":"152"},{"key":"d","text":"38"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a₁ + a₁₉ = 2a₁₀ = 8.
S₁₉ = 19 × 8/2 = 76.

Why not the others:
- **A:** 19 terms.
- **C:** S₁₉ = 19(a₁ + a₁₉)/2 = 19a₁₀.
- **D:** a₁ + a₁₉ = 2a₁₀ = 8; then ÷2 gives 19 × 4.

> m + n = p + q ⇒ a_m + a_n = a_p + a_q; S_{2k−1} = (2k−1)a_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{6} + a_{14} = 8$. Find $a_{10}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"4"},{"key":"c","text":"8"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:PD.M2.10.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{6} + a_{14} = 8$. Find $a_{10}$.$j$ and x.options = $j$[{"key":"a","text":"10"},{"key":"b","text":"4"},{"key":"c","text":"8"},{"key":"d","text":"2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$6 + 14 = 10 + 10, so the two terms add to 2a₁₀.
a₁₀ = 4.

Why not the others:
- **A:** Use the symmetry property.
- **C:** a_m + a_n = 2a₁₀ when m + n = 20.
- **D:** Half of 8 is 4.

> m + n = p + q ⇒ a_m + a_n = a_p + a_q; S_{2k−1} = (2k−1)a_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{4} + a_{16} = 6$. Find $a_{10}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"7"},{"key":"b","text":"3"},{"key":"c","text":"6"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:PD.M2.10.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{4} + a_{16} = 6$. Find $a_{10}$.$j$ and x.options = $j$[{"key":"a","text":"7"},{"key":"b","text":"3"},{"key":"c","text":"6"},{"key":"d","text":"4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$4 + 16 = 10 + 10, so the two terms add to 2a₁₀.
a₁₀ = 3.

Why not the others:
- **A:** Use the symmetry property.
- **C:** a_m + a_n = 2a₁₀ when m + n = 20.
- **D:** A common slip value — recheck each step.

> m + n = p + q ⇒ a_m + a_n = a_p + a_q; S_{2k−1} = (2k−1)a_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{6} + a_{14} = 10$. Find $a_{10}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"11"},{"key":"c","text":"6"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:PD.M2.10.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{6} + a_{14} = 10$. Find $a_{10}$.$j$ and x.options = $j$[{"key":"a","text":"5"},{"key":"b","text":"11"},{"key":"c","text":"6"},{"key":"d","text":"10"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$6 + 14 = 10 + 10, so the two terms add to 2a₁₀.
a₁₀ = 5.

Why not the others:
- **B:** Use the symmetry property.
- **C:** A common slip value — recheck each step.
- **D:** a_m + a_n = 2a₁₀ when m + n = 20.

> m + n = p + q ⇒ a_m + a_n = a_p + a_q; S_{2k−1} = (2k−1)a_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{9} + a_{11} = 12$. Find $S_{19}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"120"},{"key":"b","text":"228"},{"key":"c","text":"57"},{"key":"d","text":"114"}]$j$::jsonb, 'engine:PD.M2.10.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{9} + a_{11} = 12$. Find $S_{19}$.$j$ and x.options = $j$[{"key":"a","text":"120"},{"key":"b","text":"228"},{"key":"c","text":"57"},{"key":"d","text":"114"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a₁ + a₁₉ = 2a₁₀ = 12.
S₁₉ = 19 × 12/2 = 114.

Why not the others:
- **A:** 19 terms.
- **B:** S₁₉ = 19(a₁ + a₁₉)/2 = 19a₁₀.
- **C:** a₁ + a₁₉ = 2a₁₀ = 12; then ÷2 gives 19 × 6.

> m + n = p + q ⇒ a_m + a_n = a_p + a_q; S_{2k−1} = (2k−1)a_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{9} + a_{11} = 18$. Find $S_{19}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"180"},{"key":"b","text":"342"},{"key":"c","text":"171"},{"key":"d","text":"172"}]$j$::jsonb, 'engine:PD.M2.10.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{9} + a_{11} = 18$. Find $S_{19}$.$j$ and x.options = $j$[{"key":"a","text":"180"},{"key":"b","text":"342"},{"key":"c","text":"171"},{"key":"d","text":"172"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$a₁ + a₁₉ = 2a₁₀ = 18.
S₁₉ = 19 × 18/2 = 171.

Why not the others:
- **A:** 19 terms.
- **B:** S₁₉ = 19(a₁ + a₁₉)/2 = 19a₁₀.
- **D:** A common slip value — recheck each step.

> m + n = p + q ⇒ a_m + a_n = a_p + a_q; S_{2k−1} = (2k−1)a_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{6} + a_{14} = 14$. Find $S_{19}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"134"},{"key":"b","text":"133"},{"key":"c","text":"140"},{"key":"d","text":"266"}]$j$::jsonb, 'engine:PD.M2.10.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{6} + a_{14} = 14$. Find $S_{19}$.$j$ and x.options = $j$[{"key":"a","text":"134"},{"key":"b","text":"133"},{"key":"c","text":"140"},{"key":"d","text":"266"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a₁ + a₁₉ = 2a₁₀ = 14.
S₁₉ = 19 × 14/2 = 133.

Why not the others:
- **A:** A common slip value — recheck each step.
- **C:** 19 terms.
- **D:** S₁₉ = 19(a₁ + a₁₉)/2 = 19a₁₀.

> m + n = p + q ⇒ a_m + a_n = a_p + a_q; S_{2k−1} = (2k−1)a_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{3} + a_{17} = 6$. Find $S_{19}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"114"},{"key":"b","text":"57"},{"key":"c","text":"60"},{"key":"d","text":"58"}]$j$::jsonb, 'engine:PD.M2.10.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{3} + a_{17} = 6$. Find $S_{19}$.$j$ and x.options = $j$[{"key":"a","text":"114"},{"key":"b","text":"57"},{"key":"c","text":"60"},{"key":"d","text":"58"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a₁ + a₁₉ = 2a₁₀ = 6.
S₁₉ = 19 × 6/2 = 57.

Why not the others:
- **A:** S₁₉ = 19(a₁ + a₁₉)/2 = 19a₁₀.
- **C:** 19 terms.
- **D:** A common slip value — recheck each step.

> m + n = p + q ⇒ a_m + a_n = a_p + a_q; S_{2k−1} = (2k−1)a_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{8} + a_{12} = 10$. Find $S_{19}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"100"},{"key":"b","text":"95"},{"key":"c","text":"96"},{"key":"d","text":"190"}]$j$::jsonb, 'engine:PD.M2.10.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{8} + a_{12} = 10$. Find $S_{19}$.$j$ and x.options = $j$[{"key":"a","text":"100"},{"key":"b","text":"95"},{"key":"c","text":"96"},{"key":"d","text":"190"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a₁ + a₁₉ = 2a₁₀ = 10.
S₁₉ = 19 × 10/2 = 95.

Why not the others:
- **A:** 19 terms.
- **C:** A common slip value — recheck each step.
- **D:** S₁₉ = 19(a₁ + a₁₉)/2 = 19a₁₀.

> m + n = p + q ⇒ a_m + a_n = a_p + a_q; S_{2k−1} = (2k−1)a_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{6} + a_{14} = 12$. Find $S_{19}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"114"},{"key":"b","text":"57"},{"key":"c","text":"120"},{"key":"d","text":"228"}]$j$::jsonb, 'engine:PD.M2.10.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{6} + a_{14} = 12$. Find $S_{19}$.$j$ and x.options = $j$[{"key":"a","text":"114"},{"key":"b","text":"57"},{"key":"c","text":"120"},{"key":"d","text":"228"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a₁ + a₁₉ = 2a₁₀ = 12.
S₁₉ = 19 × 12/2 = 114.

Why not the others:
- **B:** a₁ + a₁₉ = 2a₁₀ = 12; then ÷2 gives 19 × 6.
- **C:** 19 terms.
- **D:** S₁₉ = 19(a₁ + a₁₉)/2 = 19a₁₀.

> m + n = p + q ⇒ a_m + a_n = a_p + a_q; S_{2k−1} = (2k−1)a_k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{4} + a_{16} = 18$. Find $S_{19}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"180"},{"key":"b","text":"171"},{"key":"c","text":"342"},{"key":"d","text":"172"}]$j$::jsonb, 'engine:PD.M2.10.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{4} + a_{16} = 18$. Find $S_{19}$.$j$ and x.options = $j$[{"key":"a","text":"180"},{"key":"b","text":"171"},{"key":"c","text":"342"},{"key":"d","text":"172"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a₁ + a₁₉ = 2a₁₀ = 18.
S₁₉ = 19 × 18/2 = 171.

Why not the others:
- **A:** 19 terms.
- **C:** S₁₉ = 19(a₁ + a₁₉)/2 = 19a₁₀.
- **D:** A common slip value — recheck each step.

> m + n = p + q ⇒ a_m + a_n = a_p + a_q; S_{2k−1} = (2k−1)a_k.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M2.10.t006', pg_temp.tid('csca_math', 2, 10), 'template', 3, 'csca', 'en', $j${"kind":"template","id":"PD.M2.10.t006","topic":"M2.10","level":3,"contexts":[{"a":15,"d":-2,"n":8},{"a":19,"d":-2,"n":10},{"a":21,"d":-4,"n":6},{"a":23,"d":-3,"n":8},{"a":25,"d":-4,"n":7},{"a":27,"d":-5,"n":6},{"a":20,"d":-3,"n":7}],"variants":[{"stems":["An arithmetic sequence has $a_1 = {a}$, $d = {d}$. For which n is $S_n$ largest?"],"answer":"n","format":"int","distractors":[{"expr":"n+1","why":"The next term is negative: adding it makes S smaller."},{"expr":"n-1","why":"The n-th term is still positive: include it."},{"expr":"2*n","why":"Sₙ is largest at the last POSITIVE term."}],"solution":["aₙ = {a} + (n − 1)({d}); it is positive up to n = {n} and negative after.","Last positive term is term {n} → Sₙ is largest at n = {n}."]}],"concept":["d < 0: Sₙ is largest when you stop at the last positive term."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M2.10.p001', pg_temp.tid('csca_math', 2, 10), 'statement_pool', 2, 'csca', 'en', $j${"kind":"statement_pool","id":"PD.M2.10.p001","topic":"M2.10","level":2,"stems":{"pick_true":["For an arithmetic sequence (aₙ) with common difference d, which statement is correct?"],"pick_false":["Which statement is NOT correct?"]},"true":[{"text":"a₃ + a₇ = a₄ + a₆","why":"3 + 7 = 4 + 6."},{"text":"2a₅ = a₂ + a₈","why":"5 is the middle of 2 and 8."},{"text":"S₉ = 9a₅","why":"Middle-term rule."},{"text":"aₙ − aₘ = (n − m)d","why":"Each step adds d."},{"text":"If d > 0 the sequence is increasing.","why":"Each term is bigger by d."}],"false":[{"text":"a₃ + a₇ = a₁₀","why":"Index sums must match: a₃ + a₇ = a₁ + a₉."},{"text":"S₁₀ = 10a₅","why":"S₁₀ = 5(a₅ + a₆)."},{"text":"aₙ = a₁ + nd","why":"aₙ = a₁ + (n − 1)d."},{"text":"If a₁ > 0 the sequence is increasing.","why":"It depends on d."},{"text":"2a₅ = a₁ + a₁₀","why":"1 + 10 ≠ 10; it should be a₁ + a₉."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2a₅ = a₁ + a₁₀"},{"key":"b","text":"If d > 0 the sequence is increasing."},{"key":"c","text":"a₃ + a₇ = a₄ + a₆"},{"key":"d","text":"2a₅ = a₂ + a₈"}]$j$::jsonb, 'engine:PD.M2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"2a₅ = a₁ + a₁₀"},{"key":"b","text":"If d > 0 the sequence is increasing."},{"key":"c","text":"a₃ + a₇ = a₄ + a₆"},{"key":"d","text":"2a₅ = a₂ + a₈"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: 1 + 10 ≠ 10; it should be a₁ + a₉.

Why not the others:
- **B:** True: Each term is bigger by d.
- **C:** True: 3 + 7 = 4 + 6.
- **D:** True: 5 is the middle of 2 and 8.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For an arithmetic sequence (aₙ) with common difference d, which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"aₙ = a₁ + nd"},{"key":"b","text":"S₁₀ = 10a₅"},{"key":"c","text":"2a₅ = a₁ + a₁₀"},{"key":"d","text":"S₉ = 9a₅"}]$j$::jsonb, 'engine:PD.M2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For an arithmetic sequence (aₙ) with common difference d, which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"aₙ = a₁ + nd"},{"key":"b","text":"S₁₀ = 10a₅"},{"key":"c","text":"2a₅ = a₁ + a₁₀"},{"key":"d","text":"S₉ = 9a₅"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Middle-term rule.

Why not the others:
- **A:** False: aₙ = a₁ + (n − 1)d.
- **B:** False: S₁₀ = 5(a₅ + a₆).
- **C:** False: 1 + 10 ≠ 10; it should be a₁ + a₉.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For an arithmetic sequence (aₙ) with common difference d, which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2a₅ = a₁ + a₁₀"},{"key":"b","text":"a₃ + a₇ = a₁₀"},{"key":"c","text":"If a₁ > 0 the sequence is increasing."},{"key":"d","text":"If d > 0 the sequence is increasing."}]$j$::jsonb, 'engine:PD.M2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For an arithmetic sequence (aₙ) with common difference d, which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"2a₅ = a₁ + a₁₀"},{"key":"b","text":"a₃ + a₇ = a₁₀"},{"key":"c","text":"If a₁ > 0 the sequence is increasing."},{"key":"d","text":"If d > 0 the sequence is increasing."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Each term is bigger by d.

Why not the others:
- **A:** False: 1 + 10 ≠ 10; it should be a₁ + a₉.
- **B:** False: Index sums must match: a₃ + a₇ = a₁ + a₉.
- **C:** False: It depends on d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"a₃ + a₇ = a₄ + a₆"},{"key":"b","text":"aₙ − aₘ = (n − m)d"},{"key":"c","text":"If d > 0 the sequence is increasing."},{"key":"d","text":"aₙ = a₁ + nd"}]$j$::jsonb, 'engine:PD.M2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"a₃ + a₇ = a₄ + a₆"},{"key":"b","text":"aₙ − aₘ = (n − m)d"},{"key":"c","text":"If d > 0 the sequence is increasing."},{"key":"d","text":"aₙ = a₁ + nd"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: aₙ = a₁ + (n − 1)d.

Why not the others:
- **A:** True: 3 + 7 = 4 + 6.
- **B:** True: Each step adds d.
- **C:** True: Each term is bigger by d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For an arithmetic sequence (aₙ) with common difference d, which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"a₃ + a₇ = a₁₀"},{"key":"b","text":"If a₁ > 0 the sequence is increasing."},{"key":"c","text":"2a₅ = a₁ + a₁₀"},{"key":"d","text":"2a₅ = a₂ + a₈"}]$j$::jsonb, 'engine:PD.M2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For an arithmetic sequence (aₙ) with common difference d, which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"a₃ + a₇ = a₁₀"},{"key":"b","text":"If a₁ > 0 the sequence is increasing."},{"key":"c","text":"2a₅ = a₁ + a₁₀"},{"key":"d","text":"2a₅ = a₂ + a₈"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: 5 is the middle of 2 and 8.

Why not the others:
- **A:** False: Index sums must match: a₃ + a₇ = a₁ + a₉.
- **B:** False: It depends on d.
- **C:** False: 1 + 10 ≠ 10; it should be a₁ + a₉.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"aₙ − aₘ = (n − m)d"},{"key":"b","text":"If d > 0 the sequence is increasing."},{"key":"c","text":"a₃ + a₇ = a₁₀"},{"key":"d","text":"2a₅ = a₂ + a₈"}]$j$::jsonb, 'engine:PD.M2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"aₙ − aₘ = (n − m)d"},{"key":"b","text":"If d > 0 the sequence is increasing."},{"key":"c","text":"a₃ + a₇ = a₁₀"},{"key":"d","text":"2a₅ = a₂ + a₈"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Index sums must match: a₃ + a₇ = a₁ + a₉.

Why not the others:
- **A:** True: Each step adds d.
- **B:** True: Each term is bigger by d.
- **D:** True: 5 is the middle of 2 and 8.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For an arithmetic sequence (aₙ) with common difference d, which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"aₙ = a₁ + nd"},{"key":"b","text":"a₃ + a₇ = a₄ + a₆"},{"key":"c","text":"If a₁ > 0 the sequence is increasing."},{"key":"d","text":"a₃ + a₇ = a₁₀"}]$j$::jsonb, 'engine:PD.M2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For an arithmetic sequence (aₙ) with common difference d, which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"aₙ = a₁ + nd"},{"key":"b","text":"a₃ + a₇ = a₄ + a₆"},{"key":"c","text":"If a₁ > 0 the sequence is increasing."},{"key":"d","text":"a₃ + a₇ = a₁₀"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: 3 + 7 = 4 + 6.

Why not the others:
- **A:** False: aₙ = a₁ + (n − 1)d.
- **C:** False: It depends on d.
- **D:** False: Index sums must match: a₃ + a₇ = a₁ + a₉.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2a₅ = a₂ + a₈"},{"key":"b","text":"If a₁ > 0 the sequence is increasing."},{"key":"c","text":"If d > 0 the sequence is increasing."},{"key":"d","text":"a₃ + a₇ = a₄ + a₆"}]$j$::jsonb, 'engine:PD.M2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"2a₅ = a₂ + a₈"},{"key":"b","text":"If a₁ > 0 the sequence is increasing."},{"key":"c","text":"If d > 0 the sequence is increasing."},{"key":"d","text":"a₃ + a₇ = a₄ + a₆"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: It depends on d.

Why not the others:
- **A:** True: 5 is the middle of 2 and 8.
- **C:** True: Each term is bigger by d.
- **D:** True: 3 + 7 = 4 + 6.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For an arithmetic sequence (aₙ) with common difference d, which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"a₃ + a₇ = a₄ + a₆"},{"key":"b","text":"2a₅ = a₁ + a₁₀"},{"key":"c","text":"S₁₀ = 10a₅"},{"key":"d","text":"If a₁ > 0 the sequence is increasing."}]$j$::jsonb, 'engine:PD.M2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For an arithmetic sequence (aₙ) with common difference d, which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"a₃ + a₇ = a₄ + a₆"},{"key":"b","text":"2a₅ = a₁ + a₁₀"},{"key":"c","text":"S₁₀ = 10a₅"},{"key":"d","text":"If a₁ > 0 the sequence is increasing."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: 3 + 7 = 4 + 6.

Why not the others:
- **B:** False: 1 + 10 ≠ 10; it should be a₁ + a₉.
- **C:** False: S₁₀ = 5(a₅ + a₆).
- **D:** False: It depends on d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2a₅ = a₂ + a₈"},{"key":"b","text":"S₁₀ = 10a₅"},{"key":"c","text":"aₙ − aₘ = (n − m)d"},{"key":"d","text":"If d > 0 the sequence is increasing."}]$j$::jsonb, 'engine:PD.M2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"2a₅ = a₂ + a₈"},{"key":"b","text":"S₁₀ = 10a₅"},{"key":"c","text":"aₙ − aₘ = (n − m)d"},{"key":"d","text":"If d > 0 the sequence is increasing."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: S₁₀ = 5(a₅ + a₆).

Why not the others:
- **A:** True: 5 is the middle of 2 and 8.
- **C:** True: Each step adds d.
- **D:** True: Each term is bigger by d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For an arithmetic sequence (aₙ) with common difference d, which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"If d > 0 the sequence is increasing."},{"key":"b","text":"aₙ = a₁ + nd"},{"key":"c","text":"a₃ + a₇ = a₁₀"},{"key":"d","text":"S₁₀ = 10a₅"}]$j$::jsonb, 'engine:PD.M2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For an arithmetic sequence (aₙ) with common difference d, which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"If d > 0 the sequence is increasing."},{"key":"b","text":"aₙ = a₁ + nd"},{"key":"c","text":"a₃ + a₇ = a₁₀"},{"key":"d","text":"S₁₀ = 10a₅"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Each term is bigger by d.

Why not the others:
- **B:** False: aₙ = a₁ + (n − 1)d.
- **C:** False: Index sums must match: a₃ + a₇ = a₁ + a₉.
- **D:** False: S₁₀ = 5(a₅ + a₆).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For an arithmetic sequence (aₙ) with common difference d, which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"aₙ = a₁ + nd"},{"key":"b","text":"2a₅ = a₁ + a₁₀"},{"key":"c","text":"2a₅ = a₂ + a₈"},{"key":"d","text":"a₃ + a₇ = a₁₀"}]$j$::jsonb, 'engine:PD.M2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For an arithmetic sequence (aₙ) with common difference d, which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"aₙ = a₁ + nd"},{"key":"b","text":"2a₅ = a₁ + a₁₀"},{"key":"c","text":"2a₅ = a₂ + a₈"},{"key":"d","text":"a₃ + a₇ = a₁₀"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: 5 is the middle of 2 and 8.

Why not the others:
- **A:** False: aₙ = a₁ + (n − 1)d.
- **B:** False: 1 + 10 ≠ 10; it should be a₁ + a₉.
- **D:** False: Index sums must match: a₃ + a₇ = a₁ + a₉.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For an arithmetic sequence (aₙ) with common difference d, which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"a₃ + a₇ = a₁₀"},{"key":"b","text":"aₙ = a₁ + nd"},{"key":"c","text":"a₃ + a₇ = a₄ + a₆"},{"key":"d","text":"2a₅ = a₁ + a₁₀"}]$j$::jsonb, 'engine:PD.M2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For an arithmetic sequence (aₙ) with common difference d, which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"a₃ + a₇ = a₁₀"},{"key":"b","text":"aₙ = a₁ + nd"},{"key":"c","text":"a₃ + a₇ = a₄ + a₆"},{"key":"d","text":"2a₅ = a₁ + a₁₀"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: 3 + 7 = 4 + 6.

Why not the others:
- **A:** False: Index sums must match: a₃ + a₇ = a₁ + a₉.
- **B:** False: aₙ = a₁ + (n − 1)d.
- **D:** False: 1 + 10 ≠ 10; it should be a₁ + a₉.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For an arithmetic sequence (aₙ) with common difference d, which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"S₉ = 9a₅"},{"key":"b","text":"aₙ = a₁ + nd"},{"key":"c","text":"2a₅ = a₁ + a₁₀"},{"key":"d","text":"If a₁ > 0 the sequence is increasing."}]$j$::jsonb, 'engine:PD.M2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For an arithmetic sequence (aₙ) with common difference d, which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"S₉ = 9a₅"},{"key":"b","text":"aₙ = a₁ + nd"},{"key":"c","text":"2a₅ = a₁ + a₁₀"},{"key":"d","text":"If a₁ > 0 the sequence is increasing."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Middle-term rule.

Why not the others:
- **B:** False: aₙ = a₁ + (n − 1)d.
- **C:** False: 1 + 10 ≠ 10; it should be a₁ + a₉.
- **D:** False: It depends on d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"aₙ − aₘ = (n − m)d"},{"key":"b","text":"a₃ + a₇ = a₄ + a₆"},{"key":"c","text":"a₃ + a₇ = a₁₀"},{"key":"d","text":"If d > 0 the sequence is increasing."}]$j$::jsonb, 'engine:PD.M2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"aₙ − aₘ = (n − m)d"},{"key":"b","text":"a₃ + a₇ = a₄ + a₆"},{"key":"c","text":"a₃ + a₇ = a₁₀"},{"key":"d","text":"If d > 0 the sequence is increasing."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Index sums must match: a₃ + a₇ = a₁ + a₉.

Why not the others:
- **A:** True: Each step adds d.
- **B:** True: 3 + 7 = 4 + 6.
- **D:** True: Each term is bigger by d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"S₁₀ = 10a₅"},{"key":"b","text":"If d > 0 the sequence is increasing."},{"key":"c","text":"2a₅ = a₂ + a₈"},{"key":"d","text":"a₃ + a₇ = a₄ + a₆"}]$j$::jsonb, 'engine:PD.M2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"S₁₀ = 10a₅"},{"key":"b","text":"If d > 0 the sequence is increasing."},{"key":"c","text":"2a₅ = a₂ + a₈"},{"key":"d","text":"a₃ + a₇ = a₄ + a₆"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: S₁₀ = 5(a₅ + a₆).

Why not the others:
- **B:** True: Each term is bigger by d.
- **C:** True: 5 is the middle of 2 and 8.
- **D:** True: 3 + 7 = 4 + 6.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"S₉ = 9a₅"},{"key":"b","text":"a₃ + a₇ = a₁₀"},{"key":"c","text":"If d > 0 the sequence is increasing."},{"key":"d","text":"aₙ − aₘ = (n − m)d"}]$j$::jsonb, 'engine:PD.M2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"S₉ = 9a₅"},{"key":"b","text":"a₃ + a₇ = a₁₀"},{"key":"c","text":"If d > 0 the sequence is increasing."},{"key":"d","text":"aₙ − aₘ = (n − m)d"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Index sums must match: a₃ + a₇ = a₁ + a₉.

Why not the others:
- **A:** True: Middle-term rule.
- **C:** True: Each term is bigger by d.
- **D:** True: Each step adds d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"S₉ = 9a₅"},{"key":"b","text":"a₃ + a₇ = a₁₀"},{"key":"c","text":"2a₅ = a₂ + a₈"},{"key":"d","text":"aₙ − aₘ = (n − m)d"}]$j$::jsonb, 'engine:PD.M2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"S₉ = 9a₅"},{"key":"b","text":"a₃ + a₇ = a₁₀"},{"key":"c","text":"2a₅ = a₂ + a₈"},{"key":"d","text":"aₙ − aₘ = (n − m)d"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Index sums must match: a₃ + a₇ = a₁ + a₉.

Why not the others:
- **A:** True: Middle-term rule.
- **C:** True: 5 is the middle of 2 and 8.
- **D:** True: Each step adds d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For an arithmetic sequence (aₙ) with common difference d, which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"If d > 0 the sequence is increasing."},{"key":"b","text":"2a₅ = a₁ + a₁₀"},{"key":"c","text":"S₁₀ = 10a₅"},{"key":"d","text":"a₃ + a₇ = a₁₀"}]$j$::jsonb, 'engine:PD.M2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For an arithmetic sequence (aₙ) with common difference d, which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"If d > 0 the sequence is increasing."},{"key":"b","text":"2a₅ = a₁ + a₁₀"},{"key":"c","text":"S₁₀ = 10a₅"},{"key":"d","text":"a₃ + a₇ = a₁₀"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Each term is bigger by d.

Why not the others:
- **B:** False: 1 + 10 ≠ 10; it should be a₁ + a₉.
- **C:** False: S₁₀ = 5(a₅ + a₆).
- **D:** False: Index sums must match: a₃ + a₇ = a₁ + a₉.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"S₉ = 9a₅"},{"key":"b","text":"a₃ + a₇ = a₁₀"},{"key":"c","text":"If d > 0 the sequence is increasing."},{"key":"d","text":"a₃ + a₇ = a₄ + a₆"}]$j$::jsonb, 'engine:PD.M2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"S₉ = 9a₅"},{"key":"b","text":"a₃ + a₇ = a₁₀"},{"key":"c","text":"If d > 0 the sequence is increasing."},{"key":"d","text":"a₃ + a₇ = a₄ + a₆"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Index sums must match: a₃ + a₇ = a₁ + a₉.

Why not the others:
- **A:** True: Middle-term rule.
- **C:** True: Each term is bigger by d.
- **D:** True: 3 + 7 = 4 + 6.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"aₙ − aₘ = (n − m)d"},{"key":"b","text":"2a₅ = a₂ + a₈"},{"key":"c","text":"S₉ = 9a₅"},{"key":"d","text":"If a₁ > 0 the sequence is increasing."}]$j$::jsonb, 'engine:PD.M2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"aₙ − aₘ = (n − m)d"},{"key":"b","text":"2a₅ = a₂ + a₈"},{"key":"c","text":"S₉ = 9a₅"},{"key":"d","text":"If a₁ > 0 the sequence is increasing."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: It depends on d.

Why not the others:
- **A:** True: Each step adds d.
- **B:** True: 5 is the middle of 2 and 8.
- **C:** True: Middle-term rule.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For an arithmetic sequence (aₙ) with common difference d, which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"aₙ = a₁ + nd"},{"key":"b","text":"a₃ + a₇ = a₁₀"},{"key":"c","text":"2a₅ = a₂ + a₈"},{"key":"d","text":"S₁₀ = 10a₅"}]$j$::jsonb, 'engine:PD.M2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For an arithmetic sequence (aₙ) with common difference d, which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"aₙ = a₁ + nd"},{"key":"b","text":"a₃ + a₇ = a₁₀"},{"key":"c","text":"2a₅ = a₂ + a₈"},{"key":"d","text":"S₁₀ = 10a₅"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: 5 is the middle of 2 and 8.

Why not the others:
- **A:** False: aₙ = a₁ + (n − 1)d.
- **B:** False: Index sums must match: a₃ + a₇ = a₁ + a₉.
- **D:** False: S₁₀ = 5(a₅ + a₆).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"aₙ − aₘ = (n − m)d"},{"key":"b","text":"If d > 0 the sequence is increasing."},{"key":"c","text":"a₃ + a₇ = a₄ + a₆"},{"key":"d","text":"If a₁ > 0 the sequence is increasing."}]$j$::jsonb, 'engine:PD.M2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"aₙ − aₘ = (n − m)d"},{"key":"b","text":"If d > 0 the sequence is increasing."},{"key":"c","text":"a₃ + a₇ = a₄ + a₆"},{"key":"d","text":"If a₁ > 0 the sequence is increasing."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: It depends on d.

Why not the others:
- **A:** True: Each step adds d.
- **B:** True: Each term is bigger by d.
- **C:** True: 3 + 7 = 4 + 6.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For an arithmetic sequence (aₙ) with common difference d, which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"a₃ + a₇ = a₄ + a₆"},{"key":"b","text":"2a₅ = a₁ + a₁₀"},{"key":"c","text":"If a₁ > 0 the sequence is increasing."},{"key":"d","text":"aₙ = a₁ + nd"}]$j$::jsonb, 'engine:PD.M2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For an arithmetic sequence (aₙ) with common difference d, which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"a₃ + a₇ = a₄ + a₆"},{"key":"b","text":"2a₅ = a₁ + a₁₀"},{"key":"c","text":"If a₁ > 0 the sequence is increasing."},{"key":"d","text":"aₙ = a₁ + nd"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: 3 + 7 = 4 + 6.

Why not the others:
- **B:** False: 1 + 10 ≠ 10; it should be a₁ + a₉.
- **C:** False: It depends on d.
- **D:** False: aₙ = a₁ + (n − 1)d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For an arithmetic sequence (aₙ) with common difference d, which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2a₅ = a₂ + a₈"},{"key":"b","text":"2a₅ = a₁ + a₁₀"},{"key":"c","text":"S₁₀ = 10a₅"},{"key":"d","text":"aₙ = a₁ + nd"}]$j$::jsonb, 'engine:PD.M2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For an arithmetic sequence (aₙ) with common difference d, which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"2a₅ = a₂ + a₈"},{"key":"b","text":"2a₅ = a₁ + a₁₀"},{"key":"c","text":"S₁₀ = 10a₅"},{"key":"d","text":"aₙ = a₁ + nd"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: 5 is the middle of 2 and 8.

Why not the others:
- **B:** False: 1 + 10 ≠ 10; it should be a₁ + a₉.
- **C:** False: S₁₀ = 5(a₅ + a₆).
- **D:** False: aₙ = a₁ + (n − 1)d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"S₉ = 9a₅"},{"key":"b","text":"aₙ = a₁ + nd"},{"key":"c","text":"a₃ + a₇ = a₄ + a₆"},{"key":"d","text":"2a₅ = a₂ + a₈"}]$j$::jsonb, 'engine:PD.M2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"S₉ = 9a₅"},{"key":"b","text":"aₙ = a₁ + nd"},{"key":"c","text":"a₃ + a₇ = a₄ + a₆"},{"key":"d","text":"2a₅ = a₂ + a₈"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: aₙ = a₁ + (n − 1)d.

Why not the others:
- **A:** True: Middle-term rule.
- **C:** True: 3 + 7 = 4 + 6.
- **D:** True: 5 is the middle of 2 and 8.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For an arithmetic sequence (aₙ) with common difference d, which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"S₁₀ = 10a₅"},{"key":"b","text":"2a₅ = a₁ + a₁₀"},{"key":"c","text":"a₃ + a₇ = a₁₀"},{"key":"d","text":"aₙ − aₘ = (n − m)d"}]$j$::jsonb, 'engine:PD.M2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For an arithmetic sequence (aₙ) with common difference d, which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"S₁₀ = 10a₅"},{"key":"b","text":"2a₅ = a₁ + a₁₀"},{"key":"c","text":"a₃ + a₇ = a₁₀"},{"key":"d","text":"aₙ − aₘ = (n − m)d"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Each step adds d.

Why not the others:
- **A:** False: S₁₀ = 5(a₅ + a₆).
- **B:** False: 1 + 10 ≠ 10; it should be a₁ + a₉.
- **C:** False: Index sums must match: a₃ + a₇ = a₁ + a₉.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"S₉ = 9a₅"},{"key":"b","text":"2a₅ = a₂ + a₈"},{"key":"c","text":"If d > 0 the sequence is increasing."},{"key":"d","text":"2a₅ = a₁ + a₁₀"}]$j$::jsonb, 'engine:PD.M2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"S₉ = 9a₅"},{"key":"b","text":"2a₅ = a₂ + a₈"},{"key":"c","text":"If d > 0 the sequence is increasing."},{"key":"d","text":"2a₅ = a₁ + a₁₀"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: 1 + 10 ≠ 10; it should be a₁ + a₉.

Why not the others:
- **A:** True: Middle-term rule.
- **B:** True: 5 is the middle of 2 and 8.
- **C:** True: Each term is bigger by d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For an arithmetic sequence (aₙ) with common difference d, which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"If d > 0 the sequence is increasing."},{"key":"b","text":"S₁₀ = 10a₅"},{"key":"c","text":"If a₁ > 0 the sequence is increasing."},{"key":"d","text":"a₃ + a₇ = a₁₀"}]$j$::jsonb, 'engine:PD.M2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For an arithmetic sequence (aₙ) with common difference d, which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"If d > 0 the sequence is increasing."},{"key":"b","text":"S₁₀ = 10a₅"},{"key":"c","text":"If a₁ > 0 the sequence is increasing."},{"key":"d","text":"a₃ + a₇ = a₁₀"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Each term is bigger by d.

Why not the others:
- **B:** False: S₁₀ = 5(a₅ + a₆).
- **C:** False: It depends on d.
- **D:** False: Index sums must match: a₃ + a₇ = a₁ + a₉.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"If d > 0 the sequence is increasing."},{"key":"b","text":"a₃ + a₇ = a₄ + a₆"},{"key":"c","text":"aₙ = a₁ + nd"},{"key":"d","text":"S₉ = 9a₅"}]$j$::jsonb, 'engine:PD.M2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"If d > 0 the sequence is increasing."},{"key":"b","text":"a₃ + a₇ = a₄ + a₆"},{"key":"c","text":"aₙ = a₁ + nd"},{"key":"d","text":"S₉ = 9a₅"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: aₙ = a₁ + (n − 1)d.

Why not the others:
- **A:** True: Each term is bigger by d.
- **B:** True: 3 + 7 = 4 + 6.
- **D:** True: Middle-term rule.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M2.11.t002', pg_temp.tid('csca_math', 2, 11), 'template', 1, 'csca', 'en', $j${"kind":"template","id":"PD.M2.11.t002","topic":"M2.11","level":1,"vars":{"a":{"set":[1,2,3,-1,-2]},"q":{"set":[2,3,-2]},"n":{"int":[3,6]}},"variants":[{"stems":["In a geometric sequence $a_1 = {a}$ and $q = {q}$. Find $a_{{n}}$."],"answer":"a*q^(n-1)","format":"int","distractors":[{"expr":"a*q^n","why":"aₙ = a₁qⁿ⁻¹."},{"expr":"a+(n-1)*q","why":"That is arithmetic; multiply for geometric."},{"expr":"(a*q)^(n-1)","why":"Only q is raised to the power."}],"solution":["aₙ = a₁qⁿ⁻¹ = {a} × ({q}) to the power {=n-1}.","= {=a*q^(n-1)}."]},{"stems":["In a geometric sequence $a_1 = {a}$ and $q = {q}$. Find $S_{{n}}$."],"answer":"a*(1-q^n)/(1-q)","format":"int","distractors":[{"expr":"a*(1-q^(n-1))/(1-q)","why":"Sₙ uses qⁿ."},{"expr":"a*q^(n-1)","why":"That is aₙ, not the sum."},{"expr":"n*a","why":"Only when q = 1."}],"solution":["Sₙ = a₁(1 − qⁿ)/(1 − q).","= {a}(1 − ({q}) to the power {n})/(1 − ({q})) = {=a*(1-q^n)/(1-q)}."]}],"concept":["aₙ = a₁qⁿ⁻¹; Sₙ = a₁(1−qⁿ)/(1−q), q ≠ 1."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M2.11.t003', pg_temp.tid('csca_math', 2, 11), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"PD.M2.11.t003","topic":"M2.11","level":2,"vars":{"q":{"set":[2,3]},"a":{"set":[1,2,3]}},"variants":[{"stems":["In a positive geometric sequence $a_2 = {=a*q}$ and $a_4 = {=a*q^3}$. Find $a_6$."],"answer":"a*q^5","format":"int","distractors":[{"expr":"a*q^4","why":"a₆ = a₄ × q² ."},{"expr":"2*a*q^3-a*q","why":"That is the arithmetic pattern."},{"expr":"a*q^6","why":"a₂, a₄, a₆ are themselves geometric with ratio q²."}],"solution":["q² = a₄/a₂ = {=q^2}.","a₆ = a₄q² = {=a*q^5}."]},{"stems":["In a positive geometric sequence $a_3 a_7 = {=(a*q^4)^2}$. Find $a_5$."],"answer":"a*q^4","format":"int","distractors":[{"expr":"(a*q^4)^2/2","why":"a₃a₇ = a₅², so take the square root."},{"expr":"(a*q^4)^2","why":"That is a₅²."},{"expr":"-a*q^4","why":"All terms are positive."}],"solution":["3 + 7 = 5 + 5 → a₃a₇ = a₅².","a₅ = √{=(a*q^4)^2} = {=a*q^4}."]}],"concept":["m + n = p + q ⇒ a_m a_n = a_p a_q."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a positive geometric sequence $a_3 a_7 = 2304$. Find $a_5$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2304"},{"key":"b","text":"48"},{"key":"c","text":"−48"},{"key":"d","text":"1152"}]$j$::jsonb, 'engine:PD.M2.11.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 11) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a positive geometric sequence $a_3 a_7 = 2304$. Find $a_5$.$j$ and x.options = $j$[{"key":"a","text":"2304"},{"key":"b","text":"48"},{"key":"c","text":"−48"},{"key":"d","text":"1152"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$3 + 7 = 5 + 5 → a₃a₇ = a₅².
a₅ = √2304 = 48.

Why not the others:
- **A:** That is a₅².
- **C:** All terms are positive.
- **D:** a₃a₇ = a₅², so take the square root.

> m + n = p + q ⇒ a_m a_n = a_p a_q.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a positive geometric sequence $a_3 a_7 = 1024$. Find $a_5$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"32"},{"key":"b","text":"1024"},{"key":"c","text":"−32"},{"key":"d","text":"512"}]$j$::jsonb, 'engine:PD.M2.11.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 11) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a positive geometric sequence $a_3 a_7 = 1024$. Find $a_5$.$j$ and x.options = $j$[{"key":"a","text":"32"},{"key":"b","text":"1024"},{"key":"c","text":"−32"},{"key":"d","text":"512"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$3 + 7 = 5 + 5 → a₃a₇ = a₅².
a₅ = √1024 = 32.

Why not the others:
- **B:** That is a₅².
- **C:** All terms are positive.
- **D:** a₃a₇ = a₅², so take the square root.

> m + n = p + q ⇒ a_m a_n = a_p a_q.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a positive geometric sequence $a_3 a_7 = 256$. Find $a_5$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"128"},{"key":"c","text":"256"},{"key":"d","text":"−16"}]$j$::jsonb, 'engine:PD.M2.11.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 11) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a positive geometric sequence $a_3 a_7 = 256$. Find $a_5$.$j$ and x.options = $j$[{"key":"a","text":"16"},{"key":"b","text":"128"},{"key":"c","text":"256"},{"key":"d","text":"−16"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$3 + 7 = 5 + 5 → a₃a₇ = a₅².
a₅ = √256 = 16.

Why not the others:
- **B:** a₃a₇ = a₅², so take the square root.
- **C:** That is a₅².
- **D:** All terms are positive.

> m + n = p + q ⇒ a_m a_n = a_p a_q.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a positive geometric sequence $a_2 = 9$ and $a_4 = 81$. Find $a_6$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"153"},{"key":"b","text":"2187"},{"key":"c","text":"243"},{"key":"d","text":"729"}]$j$::jsonb, 'engine:PD.M2.11.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 11) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a positive geometric sequence $a_2 = 9$ and $a_4 = 81$. Find $a_6$.$j$ and x.options = $j$[{"key":"a","text":"153"},{"key":"b","text":"2187"},{"key":"c","text":"243"},{"key":"d","text":"729"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$q² = a₄/a₂ = 9.
a₆ = a₄q² = 729.

Why not the others:
- **A:** That is the arithmetic pattern.
- **B:** a₂, a₄, a₆ are themselves geometric with ratio q².
- **C:** a₆ = a₄ × q² .

> m + n = p + q ⇒ a_m a_n = a_p a_q.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a positive geometric sequence $a_3 a_7 = 6561$. Find $a_5$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6561"},{"key":"b","text":"162"},{"key":"c","text":"81"},{"key":"d","text":"−81"}]$j$::jsonb, 'engine:PD.M2.11.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 11) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a positive geometric sequence $a_3 a_7 = 6561$. Find $a_5$.$j$ and x.options = $j$[{"key":"a","text":"6561"},{"key":"b","text":"162"},{"key":"c","text":"81"},{"key":"d","text":"−81"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$3 + 7 = 5 + 5 → a₃a₇ = a₅².
a₅ = √6561 = 81.

Why not the others:
- **A:** That is a₅².
- **B:** A common slip value — recheck each step.
- **D:** All terms are positive.

> m + n = p + q ⇒ a_m a_n = a_p a_q.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a positive geometric sequence $a_2 = 3$ and $a_4 = 27$. Find $a_6$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"51"},{"key":"b","text":"729"},{"key":"c","text":"81"},{"key":"d","text":"243"}]$j$::jsonb, 'engine:PD.M2.11.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 11) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a positive geometric sequence $a_2 = 3$ and $a_4 = 27$. Find $a_6$.$j$ and x.options = $j$[{"key":"a","text":"51"},{"key":"b","text":"729"},{"key":"c","text":"81"},{"key":"d","text":"243"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$q² = a₄/a₂ = 9.
a₆ = a₄q² = 243.

Why not the others:
- **A:** That is the arithmetic pattern.
- **B:** a₂, a₄, a₆ are themselves geometric with ratio q².
- **C:** a₆ = a₄ × q² .

> m + n = p + q ⇒ a_m a_n = a_p a_q.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a positive geometric sequence $a_2 = 6$ and $a_4 = 54$. Find $a_6$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1458"},{"key":"b","text":"102"},{"key":"c","text":"162"},{"key":"d","text":"486"}]$j$::jsonb, 'engine:PD.M2.11.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 11) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a positive geometric sequence $a_2 = 6$ and $a_4 = 54$. Find $a_6$.$j$ and x.options = $j$[{"key":"a","text":"1458"},{"key":"b","text":"102"},{"key":"c","text":"162"},{"key":"d","text":"486"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$q² = a₄/a₂ = 9.
a₆ = a₄q² = 486.

Why not the others:
- **A:** a₂, a₄, a₆ are themselves geometric with ratio q².
- **B:** That is the arithmetic pattern.
- **C:** a₆ = a₄ × q² .

> m + n = p + q ⇒ a_m a_n = a_p a_q.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a positive geometric sequence $a_2 = 2$ and $a_4 = 8$. Find $a_6$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"64"},{"key":"b","text":"16"},{"key":"c","text":"32"},{"key":"d","text":"14"}]$j$::jsonb, 'engine:PD.M2.11.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 11) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a positive geometric sequence $a_2 = 2$ and $a_4 = 8$. Find $a_6$.$j$ and x.options = $j$[{"key":"a","text":"64"},{"key":"b","text":"16"},{"key":"c","text":"32"},{"key":"d","text":"14"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$q² = a₄/a₂ = 4.
a₆ = a₄q² = 32.

Why not the others:
- **A:** a₂, a₄, a₆ are themselves geometric with ratio q².
- **B:** a₆ = a₄ × q² .
- **D:** That is the arithmetic pattern.

> m + n = p + q ⇒ a_m a_n = a_p a_q.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a positive geometric sequence $a_2 = 4$ and $a_4 = 16$. Find $a_6$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"28"},{"key":"b","text":"128"},{"key":"c","text":"32"},{"key":"d","text":"64"}]$j$::jsonb, 'engine:PD.M2.11.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 11) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a positive geometric sequence $a_2 = 4$ and $a_4 = 16$. Find $a_6$.$j$ and x.options = $j$[{"key":"a","text":"28"},{"key":"b","text":"128"},{"key":"c","text":"32"},{"key":"d","text":"64"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$q² = a₄/a₂ = 4.
a₆ = a₄q² = 64.

Why not the others:
- **A:** That is the arithmetic pattern.
- **B:** a₂, a₄, a₆ are themselves geometric with ratio q².
- **C:** a₆ = a₄ × q² .

> m + n = p + q ⇒ a_m a_n = a_p a_q.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a positive geometric sequence $a_2 = 6$ and $a_4 = 24$. Find $a_6$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"192"},{"key":"b","text":"96"},{"key":"c","text":"48"},{"key":"d","text":"42"}]$j$::jsonb, 'engine:PD.M2.11.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 11) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a positive geometric sequence $a_2 = 6$ and $a_4 = 24$. Find $a_6$.$j$ and x.options = $j$[{"key":"a","text":"192"},{"key":"b","text":"96"},{"key":"c","text":"48"},{"key":"d","text":"42"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$q² = a₄/a₂ = 4.
a₆ = a₄q² = 96.

Why not the others:
- **A:** a₂, a₄, a₆ are themselves geometric with ratio q².
- **C:** a₆ = a₄ × q² .
- **D:** That is the arithmetic pattern.

> m + n = p + q ⇒ a_m a_n = a_p a_q.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M2.11.q002', pg_temp.tid('csca_math', 2, 11), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"PD.M2.11.q002","topic":"M2.11","level":2,"stems":["The sum to infinity of $1 + \\frac12 + \\frac14 + \\frac18 + \\cdots$ is:"],"options":["2","1","∞","3/2"],"answer":0,"why_wrong":{"1":"S = a₁/(1 − q) = 1/(1/2) = 2.","2":"|q| < 1, so the sum is finite.","3":"Add more terms: it passes 3/2."},"explanation":["S∞ = a₁/(1 − q) for |q| < 1."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M3.2.t003', pg_temp.tid('csca_math', 3, 2), 'template', 1, 'csca', 'en', $j${"kind":"template","id":"PD.M3.2.t003","topic":"M3.2","level":1,"vars":{"a":{"int":[-5,5]},"b":{"int":[-5,5]},"r":{"int":[1,6]}},"constraints":["a != 0","b != 0"],"derived":{"D":"-2*a","E":"-2*b","F":"a*a+b*b-r*r"},"variants":[{"stems":["Find the centre and radius of $x^2 + y^2 {signed(D)}x {signed(E)}y {signed(F)} = 0$."],"answer_text":"centre ({a}, {b}), r = {r}","distractors":[{"text":"centre ({=-a}, {=-b}), r = {r}","why":"Centre = (−D/2, −E/2)."},{"text":"centre ({a}, {b}), r = {=r*r}","why":"{=r*r} is r²."},{"text":"centre ({D}, {E}), r = {r}","why":"Halve and change the sign."}],"solution":["Complete the squares: (x {signed(-a)})² + (y {signed(-b)})² = {=r*r}.","Centre ({a}, {b}), r = {r}."]}],"concept":["x²+y²+Dx+Ey+F=0: centre (−D/2, −E/2), r² = (D²+E²)/4 − F."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the centre and radius of $x^2 + y^2 + 10x - 10y + 14 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"centre (−5, 5), r = 36"},{"key":"b","text":"centre (10, −10), r = 6"},{"key":"c","text":"centre (−5, 5), r = 6"},{"key":"d","text":"centre (5, −5), r = 6"}]$j$::jsonb, 'engine:PD.M3.2.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the centre and radius of $x^2 + y^2 + 10x - 10y + 14 = 0$.$j$ and x.options = $j$[{"key":"a","text":"centre (−5, 5), r = 36"},{"key":"b","text":"centre (10, −10), r = 6"},{"key":"c","text":"centre (−5, 5), r = 6"},{"key":"d","text":"centre (5, −5), r = 6"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Complete the squares: (x $+ 5$)² + (y $- 5$)² = 36.
Centre (−5, 5), r = 6.

Why not the others:
- **A:** 36 is r².
- **B:** Halve and change the sign.
- **D:** Centre = (−D/2, −E/2).

> x²+y²+Dx+Ey+F=0: centre (−D/2, −E/2), r² = (D²+E²)/4 − F.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the centre and radius of $x^2 + y^2 - 8x - 2y + 13 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"centre (−8, −2), r = 2"},{"key":"b","text":"centre (4, 1), r = 4"},{"key":"c","text":"centre (4, 1), r = 2"},{"key":"d","text":"centre (−4, −1), r = 2"}]$j$::jsonb, 'engine:PD.M3.2.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the centre and radius of $x^2 + y^2 - 8x - 2y + 13 = 0$.$j$ and x.options = $j$[{"key":"a","text":"centre (−8, −2), r = 2"},{"key":"b","text":"centre (4, 1), r = 4"},{"key":"c","text":"centre (4, 1), r = 2"},{"key":"d","text":"centre (−4, −1), r = 2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Complete the squares: (x $- 4$)² + (y $- 1$)² = 4.
Centre (4, 1), r = 2.

Why not the others:
- **A:** Halve and change the sign.
- **B:** 4 is r².
- **D:** Centre = (−D/2, −E/2).

> x²+y²+Dx+Ey+F=0: centre (−D/2, −E/2), r² = (D²+E²)/4 − F.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the centre and radius of $x^2 + y^2 + 2x - 6y - 6 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"centre (2, −6), r = 4"},{"key":"b","text":"centre (−1, 3), r = 4"},{"key":"c","text":"centre (1, −3), r = 4"},{"key":"d","text":"centre (−1, 3), r = 16"}]$j$::jsonb, 'engine:PD.M3.2.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the centre and radius of $x^2 + y^2 + 2x - 6y - 6 = 0$.$j$ and x.options = $j$[{"key":"a","text":"centre (2, −6), r = 4"},{"key":"b","text":"centre (−1, 3), r = 4"},{"key":"c","text":"centre (1, −3), r = 4"},{"key":"d","text":"centre (−1, 3), r = 16"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Complete the squares: (x $+ 1$)² + (y $- 3$)² = 16.
Centre (−1, 3), r = 4.

Why not the others:
- **A:** Halve and change the sign.
- **C:** Centre = (−D/2, −E/2).
- **D:** 16 is r².

> x²+y²+Dx+Ey+F=0: centre (−D/2, −E/2), r² = (D²+E²)/4 − F.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the centre and radius of $x^2 + y^2 - 10x + 6y + 30 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"centre (−5, 3), r = 2"},{"key":"b","text":"centre (−10, 6), r = 2"},{"key":"c","text":"centre (5, −3), r = 4"},{"key":"d","text":"centre (5, −3), r = 2"}]$j$::jsonb, 'engine:PD.M3.2.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the centre and radius of $x^2 + y^2 - 10x + 6y + 30 = 0$.$j$ and x.options = $j$[{"key":"a","text":"centre (−5, 3), r = 2"},{"key":"b","text":"centre (−10, 6), r = 2"},{"key":"c","text":"centre (5, −3), r = 4"},{"key":"d","text":"centre (5, −3), r = 2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Complete the squares: (x $- 5$)² + (y $+ 3$)² = 4.
Centre (5, −3), r = 2.

Why not the others:
- **A:** Centre = (−D/2, −E/2).
- **B:** Halve and change the sign.
- **C:** 4 is r².

> x²+y²+Dx+Ey+F=0: centre (−D/2, −E/2), r² = (D²+E²)/4 − F.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the centre and radius of $x^2 + y^2 + 10x + 6y - 2 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"centre (−5, −3), r = 36"},{"key":"b","text":"centre (5, 3), r = 6"},{"key":"c","text":"centre (10, 6), r = 6"},{"key":"d","text":"centre (−5, −3), r = 6"}]$j$::jsonb, 'engine:PD.M3.2.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the centre and radius of $x^2 + y^2 + 10x + 6y - 2 = 0$.$j$ and x.options = $j$[{"key":"a","text":"centre (−5, −3), r = 36"},{"key":"b","text":"centre (5, 3), r = 6"},{"key":"c","text":"centre (10, 6), r = 6"},{"key":"d","text":"centre (−5, −3), r = 6"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Complete the squares: (x $+ 5$)² + (y $+ 3$)² = 36.
Centre (−5, −3), r = 6.

Why not the others:
- **A:** 36 is r².
- **B:** Centre = (−D/2, −E/2).
- **C:** Halve and change the sign.

> x²+y²+Dx+Ey+F=0: centre (−D/2, −E/2), r² = (D²+E²)/4 − F.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the centre and radius of $x^2 + y^2 - 2x - 10y + 10 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"centre (1, 5), r = 16"},{"key":"b","text":"centre (1, 5), r = 4"},{"key":"c","text":"centre (−2, −10), r = 4"},{"key":"d","text":"centre (−1, −5), r = 4"}]$j$::jsonb, 'engine:PD.M3.2.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the centre and radius of $x^2 + y^2 - 2x - 10y + 10 = 0$.$j$ and x.options = $j$[{"key":"a","text":"centre (1, 5), r = 16"},{"key":"b","text":"centre (1, 5), r = 4"},{"key":"c","text":"centre (−2, −10), r = 4"},{"key":"d","text":"centre (−1, −5), r = 4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Complete the squares: (x $- 1$)² + (y $- 5$)² = 16.
Centre (1, 5), r = 4.

Why not the others:
- **A:** 16 is r².
- **C:** Halve and change the sign.
- **D:** Centre = (−D/2, −E/2).

> x²+y²+Dx+Ey+F=0: centre (−D/2, −E/2), r² = (D²+E²)/4 − F.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the centre and radius of $x^2 + y^2 - 6x - 2y + 6 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"centre (−6, −2), r = 2"},{"key":"b","text":"centre (3, 1), r = 2"},{"key":"c","text":"centre (3, 1), r = 4"},{"key":"d","text":"centre (−3, −1), r = 2"}]$j$::jsonb, 'engine:PD.M3.2.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the centre and radius of $x^2 + y^2 - 6x - 2y + 6 = 0$.$j$ and x.options = $j$[{"key":"a","text":"centre (−6, −2), r = 2"},{"key":"b","text":"centre (3, 1), r = 2"},{"key":"c","text":"centre (3, 1), r = 4"},{"key":"d","text":"centre (−3, −1), r = 2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Complete the squares: (x $- 3$)² + (y $- 1$)² = 4.
Centre (3, 1), r = 2.

Why not the others:
- **A:** Halve and change the sign.
- **C:** 4 is r².
- **D:** Centre = (−D/2, −E/2).

> x²+y²+Dx+Ey+F=0: centre (−D/2, −E/2), r² = (D²+E²)/4 − F.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the centre and radius of $x^2 + y^2 - 4x - 6y - 12 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"centre (2, 3), r = 25"},{"key":"b","text":"centre (2, 3), r = 5"},{"key":"c","text":"centre (−2, −3), r = 5"},{"key":"d","text":"centre (−4, −6), r = 5"}]$j$::jsonb, 'engine:PD.M3.2.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the centre and radius of $x^2 + y^2 - 4x - 6y - 12 = 0$.$j$ and x.options = $j$[{"key":"a","text":"centre (2, 3), r = 25"},{"key":"b","text":"centre (2, 3), r = 5"},{"key":"c","text":"centre (−2, −3), r = 5"},{"key":"d","text":"centre (−4, −6), r = 5"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Complete the squares: (x $- 2$)² + (y $- 3$)² = 25.
Centre (2, 3), r = 5.

Why not the others:
- **A:** 25 is r².
- **C:** Centre = (−D/2, −E/2).
- **D:** Halve and change the sign.

> x²+y²+Dx+Ey+F=0: centre (−D/2, −E/2), r² = (D²+E²)/4 − F.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the centre and radius of $x^2 + y^2 - 4x + 10y - 7 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"centre (−4, 10), r = 6"},{"key":"b","text":"centre (2, −5), r = 36"},{"key":"c","text":"centre (2, −5), r = 6"},{"key":"d","text":"centre (−2, 5), r = 6"}]$j$::jsonb, 'engine:PD.M3.2.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the centre and radius of $x^2 + y^2 - 4x + 10y - 7 = 0$.$j$ and x.options = $j$[{"key":"a","text":"centre (−4, 10), r = 6"},{"key":"b","text":"centre (2, −5), r = 36"},{"key":"c","text":"centre (2, −5), r = 6"},{"key":"d","text":"centre (−2, 5), r = 6"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Complete the squares: (x $- 2$)² + (y $+ 5$)² = 36.
Centre (2, −5), r = 6.

Why not the others:
- **A:** Halve and change the sign.
- **B:** 36 is r².
- **D:** Centre = (−D/2, −E/2).

> x²+y²+Dx+Ey+F=0: centre (−D/2, −E/2), r² = (D²+E²)/4 − F.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the centre and radius of $x^2 + y^2 + 4x + 2y - 20 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"centre (4, 2), r = 5"},{"key":"b","text":"centre (−2, −1), r = 5"},{"key":"c","text":"centre (−2, −1), r = 25"},{"key":"d","text":"centre (2, 1), r = 5"}]$j$::jsonb, 'engine:PD.M3.2.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the centre and radius of $x^2 + y^2 + 4x + 2y - 20 = 0$.$j$ and x.options = $j$[{"key":"a","text":"centre (4, 2), r = 5"},{"key":"b","text":"centre (−2, −1), r = 5"},{"key":"c","text":"centre (−2, −1), r = 25"},{"key":"d","text":"centre (2, 1), r = 5"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Complete the squares: (x $+ 2$)² + (y $+ 1$)² = 25.
Centre (−2, −1), r = 5.

Why not the others:
- **A:** Halve and change the sign.
- **C:** 25 is r².
- **D:** Centre = (−D/2, −E/2).

> x²+y²+Dx+Ey+F=0: centre (−D/2, −E/2), r² = (D²+E²)/4 − F.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the centre and radius of $x^2 + y^2 + 2x - 10y + 22 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"centre (2, −10), r = 2"},{"key":"b","text":"centre (−1, 5), r = 2"},{"key":"c","text":"centre (−1, 5), r = 4"},{"key":"d","text":"centre (1, −5), r = 2"}]$j$::jsonb, 'engine:PD.M3.2.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the centre and radius of $x^2 + y^2 + 2x - 10y + 22 = 0$.$j$ and x.options = $j$[{"key":"a","text":"centre (2, −10), r = 2"},{"key":"b","text":"centre (−1, 5), r = 2"},{"key":"c","text":"centre (−1, 5), r = 4"},{"key":"d","text":"centre (1, −5), r = 2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Complete the squares: (x $+ 1$)² + (y $- 5$)² = 4.
Centre (−1, 5), r = 2.

Why not the others:
- **A:** Halve and change the sign.
- **C:** 4 is r².
- **D:** Centre = (−D/2, −E/2).

> x²+y²+Dx+Ey+F=0: centre (−D/2, −E/2), r² = (D²+E²)/4 − F.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the centre and radius of $x^2 + y^2 - 4x + 10y + 4 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"centre (2, −5), r = 25"},{"key":"b","text":"centre (−2, 5), r = 5"},{"key":"c","text":"centre (2, −5), r = 5"},{"key":"d","text":"centre (−4, 10), r = 5"}]$j$::jsonb, 'engine:PD.M3.2.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the centre and radius of $x^2 + y^2 - 4x + 10y + 4 = 0$.$j$ and x.options = $j$[{"key":"a","text":"centre (2, −5), r = 25"},{"key":"b","text":"centre (−2, 5), r = 5"},{"key":"c","text":"centre (2, −5), r = 5"},{"key":"d","text":"centre (−4, 10), r = 5"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Complete the squares: (x $- 2$)² + (y $+ 5$)² = 25.
Centre (2, −5), r = 5.

Why not the others:
- **A:** 25 is r².
- **B:** Centre = (−D/2, −E/2).
- **D:** Halve and change the sign.

> x²+y²+Dx+Ey+F=0: centre (−D/2, −E/2), r² = (D²+E²)/4 − F.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M3.2.t005', pg_temp.tid('csca_math', 3, 2), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"PD.M3.2.t005","topic":"M3.2","level":2,"vars":{"a":{"int":[-4,4]},"b":{"int":[-4,4]},"s":{"set":[1,2]}},"constraints":["a != 0","b != 0"],"derived":{"px":"a+s*3","py":"b+s*4"},"variants":[{"stems":["A circle has centre ({a}, {b}) and passes through ({px}, {py}). Its equation is:"],"answer_text":"$(x {signed(-a)})^2 + (y {signed(-b)})^2 = {=25*s*s}$","distractors":[{"text":"$(x {signed(a)})^2 + (y {signed(b)})^2 = {=25*s*s}$","why":"Centre (a, b) gives (x − a)² + (y − b)²."},{"text":"$(x {signed(-a)})^2 + (y {signed(-b)})^2 = {=5*s}$","why":"The right side is r², not r."},{"text":"$(x {signed(-a)})^2 + (y {signed(-b)})^2 = {=7*s}$","why":"r = √(Δx² + Δy²) = {=5*s}."}],"solution":["r = √({=3*s}² + {=4*s}²) = {=5*s}.","$(x {signed(-a)})^2 + (y {signed(-b)})^2 = {=25*s*s}$."]}],"concept":["Standard form (x − a)² + (y − b)² = r²."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M3.2.t006', pg_temp.tid('csca_math', 3, 2), 'template', 3, 'csca', 'en', $j${"kind":"template","id":"PD.M3.2.t006","topic":"M3.2","level":3,"vars":{"r":{"set":[5,10]},"d":{"set":[3,4,6,8]}},"derived":{"h":"sqrt(r*r-d*d)"},"constraints":["d < r","isInt(h)"],"variants":[{"stems":["A circle of radius {r} is cut by a line whose distance from the centre is {d}. Find the length of the chord."],"answer":"2*h","format":"int","distractors":[{"expr":"h","why":"That is half the chord."},{"expr":"2*(r-d)","why":"Use Pythagoras: half-chord = √(r² − d²)."},{"expr":"r+d","why":"Chord = 2√(r² − d²)."}],"solution":["Half-chord = √({r}² − {d}²) = {h}.","Chord = {=2*h}."]}],"concept":["Chord length = 2√(r² − d²)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A circle of radius 5 is cut by a line whose distance from the centre is 4. Find the length of the chord.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"9"},{"key":"b","text":"6"},{"key":"c","text":"3"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:PD.M3.2.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A circle of radius 5 is cut by a line whose distance from the centre is 4. Find the length of the chord.$j$ and x.options = $j$[{"key":"a","text":"9"},{"key":"b","text":"6"},{"key":"c","text":"3"},{"key":"d","text":"2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Half-chord = √(5² − 4²) = 3.
Chord = 6.

Why not the others:
- **A:** Chord = 2√(r² − d²).
- **C:** That is half the chord.
- **D:** Use Pythagoras: half-chord = √(r² − d²).

> Chord length = 2√(r² − d²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A circle of radius 5 is cut by a line whose distance from the centre is 3. Find the length of the chord.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"8"},{"key":"b","text":"4"},{"key":"c","text":"9"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:PD.M3.2.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A circle of radius 5 is cut by a line whose distance from the centre is 3. Find the length of the chord.$j$ and x.options = $j$[{"key":"a","text":"8"},{"key":"b","text":"4"},{"key":"c","text":"9"},{"key":"d","text":"16"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Half-chord = √(5² − 3²) = 4.
Chord = 8.

Why not the others:
- **B:** That is half the chord.
- **C:** A common slip value — recheck each step.
- **D:** A common slip value — recheck each step.

> Chord length = 2√(r² − d²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A circle of radius 10 is cut by a line whose distance from the centre is 8. Find the length of the chord.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"4"},{"key":"b","text":"6"},{"key":"c","text":"18"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:PD.M3.2.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A circle of radius 10 is cut by a line whose distance from the centre is 8. Find the length of the chord.$j$ and x.options = $j$[{"key":"a","text":"4"},{"key":"b","text":"6"},{"key":"c","text":"18"},{"key":"d","text":"12"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Half-chord = √(10² − 8²) = 6.
Chord = 12.

Why not the others:
- **A:** Use Pythagoras: half-chord = √(r² − d²).
- **B:** That is half the chord.
- **C:** Chord = 2√(r² − d²).

> Chord length = 2√(r² − d²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A circle of radius 10 is cut by a line whose distance from the centre is 6. Find the length of the chord.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"17"},{"key":"b","text":"16"},{"key":"c","text":"8"},{"key":"d","text":"32"}]$j$::jsonb, 'engine:PD.M3.2.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A circle of radius 10 is cut by a line whose distance from the centre is 6. Find the length of the chord.$j$ and x.options = $j$[{"key":"a","text":"17"},{"key":"b","text":"16"},{"key":"c","text":"8"},{"key":"d","text":"32"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Half-chord = √(10² − 6²) = 8.
Chord = 16.

Why not the others:
- **A:** A common slip value — recheck each step.
- **C:** That is half the chord.
- **D:** A common slip value — recheck each step.

> Chord length = 2√(r² − d²).$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M3.2.p001', pg_temp.tid('csca_math', 3, 2), 'statement_pool', 2, 'csca', 'en', $j${"kind":"statement_pool","id":"PD.M3.2.p001","topic":"M3.2","level":2,"stems":{"pick_true":["Which statement about circles is correct?"],"pick_false":["Which statement about circles is NOT correct?"]},"true":[{"text":"x² + y² − 4x = 0 has centre (2, 0) and radius 2.","why":"(x − 2)² + y² = 4."},{"text":"A line is tangent to a circle when d = r.","why":"d = distance from centre to line."},{"text":"Two circles with d = r₁ + r₂ touch externally.","why":"Exactly one common point."},{"text":"The tangent at a point is perpendicular to the radius there.","why":"Key property."}],"false":[{"text":"x² + y² + 2x + 2y + 3 = 0 is a circle.","why":"D² + E² − 4F = 4 + 4 − 12 < 0: not a circle."},{"text":"x² + 2y² = 4 is a circle.","why":"Different x², y² coefficients: ellipse."},{"text":"A line cuts a circle when d > r.","why":"d < r means it cuts."},{"text":"(x − 1)² + (y + 2)² = 9 has centre (−1, 2).","why":"Centre (1, −2)."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M3.5.t002', pg_temp.tid('csca_math', 3, 5), 'template', 1, 'csca', 'en', $j${"kind":"template","id":"PD.M3.5.t002","topic":"M3.5","level":1,"vars":{"p":{"set":[1,2,3,4,6,8]},"o":{"set":[0,1,2,3]}},"variants":[{"stems":["Find the focus of the parabola $y^2 = {=4*p}x$."],"answer_text":"({p}, 0)","distractors":[{"text":"({=4*p}, 0)","why":"y² = 4ax has focus (a, 0)."},{"text":"(0, {p})","why":"y² = … opens right: focus on the x-axis."},{"text":"({=2*p}, 0)","why":"4a = {=4*p} → a = {p}."}],"solution":["y² = 4ax with 4a = {=4*p} → a = {p}.","Focus ({p}, 0), directrix x = −{p}."]},{"stems":["Find the directrix of the parabola $x^2 = {=4*p}y$."],"answer_text":"y = −{p}","distractors":[{"text":"y = {p}","why":"The directrix is on the opposite side of the focus (0, {p})."},{"text":"x = −{p}","why":"x² = … opens upward: horizontal directrix."},{"text":"y = −{=4*p}","why":"4a = {=4*p} → a = {p}."}],"solution":["x² = 4ay with a = {p}: focus (0, {p}).","Directrix y = −{p}."]},{"stems":["A point P on $y^2 = {=4*p}x$ has x-coordinate {=o+p}. How far is P from the focus?"],"answer":"o+2*p","format":"int","distractors":[{"expr":"o+p","why":"Distance to focus = x + a (definition)."},{"expr":"o","why":"Add a = {p} to x."},{"expr":"o+4*p","why":"PF = x₀ + a, with a = {p}."}],"solution":["PF = distance to directrix x = −{p}.","= {=o+p} + {p} = {=o+2*p}."]}],"concept":["y² = 4ax: focus (a, 0), directrix x = −a; PF = x + a."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the directrix of the parabola $x^2 = 32y$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"y = −32"},{"key":"b","text":"y = −8"},{"key":"c","text":"x = −8"},{"key":"d","text":"y = 8"}]$j$::jsonb, 'engine:PD.M3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the directrix of the parabola $x^2 = 32y$.$j$ and x.options = $j$[{"key":"a","text":"y = −32"},{"key":"b","text":"y = −8"},{"key":"c","text":"x = −8"},{"key":"d","text":"y = 8"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$x² = 4ay with a = 8: focus (0, 8).
Directrix y = −8.

Why not the others:
- **A:** 4a = 32 → a = 8.
- **C:** x² = … opens upward: horizontal directrix.
- **D:** The directrix is on the opposite side of the focus (0, 8).

> y² = 4ax: focus (a, 0), directrix x = −a; PF = x + a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A point P on $y^2 = 24x$ has x-coordinate 8. How far is P from the focus?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"14"},{"key":"b","text":"8"},{"key":"c","text":"2"},{"key":"d","text":"26"}]$j$::jsonb, 'engine:PD.M3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A point P on $y^2 = 24x$ has x-coordinate 8. How far is P from the focus?$j$ and x.options = $j$[{"key":"a","text":"14"},{"key":"b","text":"8"},{"key":"c","text":"2"},{"key":"d","text":"26"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$PF = distance to directrix x = −6.
= 8 + 6 = 14.

Why not the others:
- **B:** Distance to focus = x + a (definition).
- **C:** Add a = 6 to x.
- **D:** PF = x₀ + a, with a = 6.

> y² = 4ax: focus (a, 0), directrix x = −a; PF = x + a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A point P on $y^2 = 12x$ has x-coordinate 4. How far is P from the focus?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"7"},{"key":"b","text":"4"},{"key":"c","text":"1"},{"key":"d","text":"13"}]$j$::jsonb, 'engine:PD.M3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A point P on $y^2 = 12x$ has x-coordinate 4. How far is P from the focus?$j$ and x.options = $j$[{"key":"a","text":"7"},{"key":"b","text":"4"},{"key":"c","text":"1"},{"key":"d","text":"13"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$PF = distance to directrix x = −3.
= 4 + 3 = 7.

Why not the others:
- **B:** Distance to focus = x + a (definition).
- **C:** Add a = 3 to x.
- **D:** PF = x₀ + a, with a = 3.

> y² = 4ax: focus (a, 0), directrix x = −a; PF = x + a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A point P on $y^2 = 8x$ has x-coordinate 2. How far is P from the focus?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"4"},{"key":"b","text":"2"},{"key":"c","text":"0"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:PD.M3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A point P on $y^2 = 8x$ has x-coordinate 2. How far is P from the focus?$j$ and x.options = $j$[{"key":"a","text":"4"},{"key":"b","text":"2"},{"key":"c","text":"0"},{"key":"d","text":"8"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$PF = distance to directrix x = −2.
= 2 + 2 = 4.

Why not the others:
- **B:** Distance to focus = x + a (definition).
- **C:** Add a = 2 to x.
- **D:** PF = x₀ + a, with a = 2.

> y² = 4ax: focus (a, 0), directrix x = −a; PF = x + a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A point P on $y^2 = 16x$ has x-coordinate 6. How far is P from the focus?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"18"},{"key":"b","text":"10"},{"key":"c","text":"2"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:PD.M3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A point P on $y^2 = 16x$ has x-coordinate 6. How far is P from the focus?$j$ and x.options = $j$[{"key":"a","text":"18"},{"key":"b","text":"10"},{"key":"c","text":"2"},{"key":"d","text":"6"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$PF = distance to directrix x = −4.
= 6 + 4 = 10.

Why not the others:
- **A:** PF = x₀ + a, with a = 4.
- **C:** Add a = 4 to x.
- **D:** Distance to focus = x + a (definition).

> y² = 4ax: focus (a, 0), directrix x = −a; PF = x + a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the directrix of the parabola $x^2 = 24y$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"y = −6"},{"key":"b","text":"y = −24"},{"key":"c","text":"x = −6"},{"key":"d","text":"y = 6"}]$j$::jsonb, 'engine:PD.M3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the directrix of the parabola $x^2 = 24y$.$j$ and x.options = $j$[{"key":"a","text":"y = −6"},{"key":"b","text":"y = −24"},{"key":"c","text":"x = −6"},{"key":"d","text":"y = 6"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$x² = 4ay with a = 6: focus (0, 6).
Directrix y = −6.

Why not the others:
- **B:** 4a = 24 → a = 6.
- **C:** x² = … opens upward: horizontal directrix.
- **D:** The directrix is on the opposite side of the focus (0, 6).

> y² = 4ax: focus (a, 0), directrix x = −a; PF = x + a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the focus of the parabola $y^2 = 16x$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"(0, 4)"},{"key":"b","text":"(8, 0)"},{"key":"c","text":"(4, 0)"},{"key":"d","text":"(16, 0)"}]$j$::jsonb, 'engine:PD.M3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the focus of the parabola $y^2 = 16x$.$j$ and x.options = $j$[{"key":"a","text":"(0, 4)"},{"key":"b","text":"(8, 0)"},{"key":"c","text":"(4, 0)"},{"key":"d","text":"(16, 0)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$y² = 4ax with 4a = 16 → a = 4.
Focus (4, 0), directrix x = −4.

Why not the others:
- **A:** y² = … opens right: focus on the x-axis.
- **B:** 4a = 16 → a = 4.
- **D:** y² = 4ax has focus (a, 0).

> y² = 4ax: focus (a, 0), directrix x = −a; PF = x + a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the focus of the parabola $y^2 = 32x$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"(32, 0)"},{"key":"b","text":"(0, 8)"},{"key":"c","text":"(8, 0)"},{"key":"d","text":"(16, 0)"}]$j$::jsonb, 'engine:PD.M3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the focus of the parabola $y^2 = 32x$.$j$ and x.options = $j$[{"key":"a","text":"(32, 0)"},{"key":"b","text":"(0, 8)"},{"key":"c","text":"(8, 0)"},{"key":"d","text":"(16, 0)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$y² = 4ax with 4a = 32 → a = 8.
Focus (8, 0), directrix x = −8.

Why not the others:
- **A:** y² = 4ax has focus (a, 0).
- **B:** y² = … opens right: focus on the x-axis.
- **D:** 4a = 32 → a = 8.

> y² = 4ax: focus (a, 0), directrix x = −a; PF = x + a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A point P on $y^2 = 4x$ has x-coordinate 1. How far is P from the focus?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0"},{"key":"b","text":"4"},{"key":"c","text":"2"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:PD.M3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A point P on $y^2 = 4x$ has x-coordinate 1. How far is P from the focus?$j$ and x.options = $j$[{"key":"a","text":"0"},{"key":"b","text":"4"},{"key":"c","text":"2"},{"key":"d","text":"1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$PF = distance to directrix x = −1.
= 1 + 1 = 2.

Why not the others:
- **A:** Add a = 1 to x.
- **B:** PF = x₀ + a, with a = 1.
- **D:** Distance to focus = x + a (definition).

> y² = 4ax: focus (a, 0), directrix x = −a; PF = x + a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A point P on $y^2 = 8x$ has x-coordinate 3. How far is P from the focus?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"5"},{"key":"b","text":"9"},{"key":"c","text":"1"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:PD.M3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A point P on $y^2 = 8x$ has x-coordinate 3. How far is P from the focus?$j$ and x.options = $j$[{"key":"a","text":"5"},{"key":"b","text":"9"},{"key":"c","text":"1"},{"key":"d","text":"3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$PF = distance to directrix x = −2.
= 3 + 2 = 5.

Why not the others:
- **B:** PF = x₀ + a, with a = 2.
- **C:** Add a = 2 to x.
- **D:** Distance to focus = x + a (definition).

> y² = 4ax: focus (a, 0), directrix x = −a; PF = x + a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the focus of the parabola $y^2 = 4x$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"(4, 0)"},{"key":"b","text":"(1, 0)"},{"key":"c","text":"(0, 1)"},{"key":"d","text":"(2, 0)"}]$j$::jsonb, 'engine:PD.M3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the focus of the parabola $y^2 = 4x$.$j$ and x.options = $j$[{"key":"a","text":"(4, 0)"},{"key":"b","text":"(1, 0)"},{"key":"c","text":"(0, 1)"},{"key":"d","text":"(2, 0)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$y² = 4ax with 4a = 4 → a = 1.
Focus (1, 0), directrix x = −1.

Why not the others:
- **A:** y² = 4ax has focus (a, 0).
- **C:** y² = … opens right: focus on the x-axis.
- **D:** 4a = 4 → a = 1.

> y² = 4ax: focus (a, 0), directrix x = −a; PF = x + a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the focus of the parabola $y^2 = 8x$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"(2, 0)"},{"key":"b","text":"(8, 0)"},{"key":"c","text":"(4, 0)"},{"key":"d","text":"(0, 2)"}]$j$::jsonb, 'engine:PD.M3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the focus of the parabola $y^2 = 8x$.$j$ and x.options = $j$[{"key":"a","text":"(2, 0)"},{"key":"b","text":"(8, 0)"},{"key":"c","text":"(4, 0)"},{"key":"d","text":"(0, 2)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$y² = 4ax with 4a = 8 → a = 2.
Focus (2, 0), directrix x = −2.

Why not the others:
- **B:** y² = 4ax has focus (a, 0).
- **C:** 4a = 8 → a = 2.
- **D:** y² = … opens right: focus on the x-axis.

> y² = 4ax: focus (a, 0), directrix x = −a; PF = x + a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A point P on $y^2 = 32x$ has x-coordinate 10. How far is P from the focus?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"10"},{"key":"b","text":"2"},{"key":"c","text":"34"},{"key":"d","text":"18"}]$j$::jsonb, 'engine:PD.M3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A point P on $y^2 = 32x$ has x-coordinate 10. How far is P from the focus?$j$ and x.options = $j$[{"key":"a","text":"10"},{"key":"b","text":"2"},{"key":"c","text":"34"},{"key":"d","text":"18"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$PF = distance to directrix x = −8.
= 10 + 8 = 18.

Why not the others:
- **A:** Distance to focus = x + a (definition).
- **B:** Add a = 8 to x.
- **C:** PF = x₀ + a, with a = 8.

> y² = 4ax: focus (a, 0), directrix x = −a; PF = x + a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the directrix of the parabola $x^2 = 4y$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"y = 1"},{"key":"b","text":"y = −1"},{"key":"c","text":"x = −1"},{"key":"d","text":"y = −4"}]$j$::jsonb, 'engine:PD.M3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the directrix of the parabola $x^2 = 4y$.$j$ and x.options = $j$[{"key":"a","text":"y = 1"},{"key":"b","text":"y = −1"},{"key":"c","text":"x = −1"},{"key":"d","text":"y = −4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$x² = 4ay with a = 1: focus (0, 1).
Directrix y = −1.

Why not the others:
- **A:** The directrix is on the opposite side of the focus (0, 1).
- **C:** x² = … opens upward: horizontal directrix.
- **D:** 4a = 4 → a = 1.

> y² = 4ax: focus (a, 0), directrix x = −a; PF = x + a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the focus of the parabola $y^2 = 24x$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"(12, 0)"},{"key":"b","text":"(0, 6)"},{"key":"c","text":"(6, 0)"},{"key":"d","text":"(24, 0)"}]$j$::jsonb, 'engine:PD.M3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the focus of the parabola $y^2 = 24x$.$j$ and x.options = $j$[{"key":"a","text":"(12, 0)"},{"key":"b","text":"(0, 6)"},{"key":"c","text":"(6, 0)"},{"key":"d","text":"(24, 0)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$y² = 4ax with 4a = 24 → a = 6.
Focus (6, 0), directrix x = −6.

Why not the others:
- **A:** 4a = 24 → a = 6.
- **B:** y² = … opens right: focus on the x-axis.
- **D:** y² = 4ax has focus (a, 0).

> y² = 4ax: focus (a, 0), directrix x = −a; PF = x + a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the directrix of the parabola $x^2 = 12y$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"y = 3"},{"key":"b","text":"x = −3"},{"key":"c","text":"y = −3"},{"key":"d","text":"y = −12"}]$j$::jsonb, 'engine:PD.M3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the directrix of the parabola $x^2 = 12y$.$j$ and x.options = $j$[{"key":"a","text":"y = 3"},{"key":"b","text":"x = −3"},{"key":"c","text":"y = −3"},{"key":"d","text":"y = −12"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$x² = 4ay with a = 3: focus (0, 3).
Directrix y = −3.

Why not the others:
- **A:** The directrix is on the opposite side of the focus (0, 3).
- **B:** x² = … opens upward: horizontal directrix.
- **D:** 4a = 12 → a = 3.

> y² = 4ax: focus (a, 0), directrix x = −a; PF = x + a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A point P on $y^2 = 4x$ has x-coordinate 4. How far is P from the focus?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"3"},{"key":"b","text":"5"},{"key":"c","text":"7"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:PD.M3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A point P on $y^2 = 4x$ has x-coordinate 4. How far is P from the focus?$j$ and x.options = $j$[{"key":"a","text":"3"},{"key":"b","text":"5"},{"key":"c","text":"7"},{"key":"d","text":"4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$PF = distance to directrix x = −1.
= 4 + 1 = 5.

Why not the others:
- **A:** Add a = 1 to x.
- **C:** PF = x₀ + a, with a = 1.
- **D:** Distance to focus = x + a (definition).

> y² = 4ax: focus (a, 0), directrix x = −a; PF = x + a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A point P on $y^2 = 32x$ has x-coordinate 8. How far is P from the focus?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0"},{"key":"b","text":"16"},{"key":"c","text":"8"},{"key":"d","text":"32"}]$j$::jsonb, 'engine:PD.M3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A point P on $y^2 = 32x$ has x-coordinate 8. How far is P from the focus?$j$ and x.options = $j$[{"key":"a","text":"0"},{"key":"b","text":"16"},{"key":"c","text":"8"},{"key":"d","text":"32"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$PF = distance to directrix x = −8.
= 8 + 8 = 16.

Why not the others:
- **A:** Add a = 8 to x.
- **C:** Distance to focus = x + a (definition).
- **D:** PF = x₀ + a, with a = 8.

> y² = 4ax: focus (a, 0), directrix x = −a; PF = x + a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A point P on $y^2 = 4x$ has x-coordinate 2. How far is P from the focus?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"5"},{"key":"b","text":"1"},{"key":"c","text":"2"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:PD.M3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A point P on $y^2 = 4x$ has x-coordinate 2. How far is P from the focus?$j$ and x.options = $j$[{"key":"a","text":"5"},{"key":"b","text":"1"},{"key":"c","text":"2"},{"key":"d","text":"3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$PF = distance to directrix x = −1.
= 2 + 1 = 3.

Why not the others:
- **A:** PF = x₀ + a, with a = 1.
- **B:** Add a = 1 to x.
- **C:** Distance to focus = x + a (definition).

> y² = 4ax: focus (a, 0), directrix x = −a; PF = x + a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the directrix of the parabola $x^2 = 16y$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"y = −4"},{"key":"b","text":"y = −16"},{"key":"c","text":"x = −4"},{"key":"d","text":"y = 4"}]$j$::jsonb, 'engine:PD.M3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the directrix of the parabola $x^2 = 16y$.$j$ and x.options = $j$[{"key":"a","text":"y = −4"},{"key":"b","text":"y = −16"},{"key":"c","text":"x = −4"},{"key":"d","text":"y = 4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$x² = 4ay with a = 4: focus (0, 4).
Directrix y = −4.

Why not the others:
- **B:** 4a = 16 → a = 4.
- **C:** x² = … opens upward: horizontal directrix.
- **D:** The directrix is on the opposite side of the focus (0, 4).

> y² = 4ax: focus (a, 0), directrix x = −a; PF = x + a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A point P on $y^2 = 12x$ has x-coordinate 3. How far is P from the focus?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0"},{"key":"b","text":"12"},{"key":"c","text":"3"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:PD.M3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A point P on $y^2 = 12x$ has x-coordinate 3. How far is P from the focus?$j$ and x.options = $j$[{"key":"a","text":"0"},{"key":"b","text":"12"},{"key":"c","text":"3"},{"key":"d","text":"6"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$PF = distance to directrix x = −3.
= 3 + 3 = 6.

Why not the others:
- **A:** Add a = 3 to x.
- **B:** PF = x₀ + a, with a = 3.
- **C:** Distance to focus = x + a (definition).

> y² = 4ax: focus (a, 0), directrix x = −a; PF = x + a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the focus of the parabola $y^2 = 12x$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"(3, 0)"},{"key":"b","text":"(0, 3)"},{"key":"c","text":"(6, 0)"},{"key":"d","text":"(12, 0)"}]$j$::jsonb, 'engine:PD.M3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the focus of the parabola $y^2 = 12x$.$j$ and x.options = $j$[{"key":"a","text":"(3, 0)"},{"key":"b","text":"(0, 3)"},{"key":"c","text":"(6, 0)"},{"key":"d","text":"(12, 0)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$y² = 4ax with 4a = 12 → a = 3.
Focus (3, 0), directrix x = −3.

Why not the others:
- **B:** y² = … opens right: focus on the x-axis.
- **C:** 4a = 12 → a = 3.
- **D:** y² = 4ax has focus (a, 0).

> y² = 4ax: focus (a, 0), directrix x = −a; PF = x + a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A point P on $y^2 = 8x$ has x-coordinate 4. How far is P from the focus?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2"},{"key":"b","text":"6"},{"key":"c","text":"10"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:PD.M3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A point P on $y^2 = 8x$ has x-coordinate 4. How far is P from the focus?$j$ and x.options = $j$[{"key":"a","text":"2"},{"key":"b","text":"6"},{"key":"c","text":"10"},{"key":"d","text":"4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$PF = distance to directrix x = −2.
= 4 + 2 = 6.

Why not the others:
- **A:** Add a = 2 to x.
- **C:** PF = x₀ + a, with a = 2.
- **D:** Distance to focus = x + a (definition).

> y² = 4ax: focus (a, 0), directrix x = −a; PF = x + a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A point P on $y^2 = 32x$ has x-coordinate 9. How far is P from the focus?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"9"},{"key":"b","text":"17"},{"key":"c","text":"33"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:PD.M3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A point P on $y^2 = 32x$ has x-coordinate 9. How far is P from the focus?$j$ and x.options = $j$[{"key":"a","text":"9"},{"key":"b","text":"17"},{"key":"c","text":"33"},{"key":"d","text":"1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$PF = distance to directrix x = −8.
= 9 + 8 = 17.

Why not the others:
- **A:** Distance to focus = x + a (definition).
- **C:** PF = x₀ + a, with a = 8.
- **D:** Add a = 8 to x.

> y² = 4ax: focus (a, 0), directrix x = −a; PF = x + a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the directrix of the parabola $x^2 = 8y$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"y = −2"},{"key":"b","text":"y = −8"},{"key":"c","text":"x = −2"},{"key":"d","text":"y = 2"}]$j$::jsonb, 'engine:PD.M3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the directrix of the parabola $x^2 = 8y$.$j$ and x.options = $j$[{"key":"a","text":"y = −2"},{"key":"b","text":"y = −8"},{"key":"c","text":"x = −2"},{"key":"d","text":"y = 2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$x² = 4ay with a = 2: focus (0, 2).
Directrix y = −2.

Why not the others:
- **B:** 4a = 8 → a = 2.
- **C:** x² = … opens upward: horizontal directrix.
- **D:** The directrix is on the opposite side of the focus (0, 2).

> y² = 4ax: focus (a, 0), directrix x = −a; PF = x + a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A point P on $y^2 = 12x$ has x-coordinate 5. How far is P from the focus?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"14"},{"key":"b","text":"5"},{"key":"c","text":"8"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:PD.M3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A point P on $y^2 = 12x$ has x-coordinate 5. How far is P from the focus?$j$ and x.options = $j$[{"key":"a","text":"14"},{"key":"b","text":"5"},{"key":"c","text":"8"},{"key":"d","text":"2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$PF = distance to directrix x = −3.
= 5 + 3 = 8.

Why not the others:
- **A:** PF = x₀ + a, with a = 3.
- **B:** Distance to focus = x + a (definition).
- **D:** Add a = 3 to x.

> y² = 4ax: focus (a, 0), directrix x = −a; PF = x + a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A point P on $y^2 = 4x$ has x-coordinate 3. How far is P from the focus?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"3"},{"key":"b","text":"6"},{"key":"c","text":"2"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:PD.M3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A point P on $y^2 = 4x$ has x-coordinate 3. How far is P from the focus?$j$ and x.options = $j$[{"key":"a","text":"3"},{"key":"b","text":"6"},{"key":"c","text":"2"},{"key":"d","text":"4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$PF = distance to directrix x = −1.
= 3 + 1 = 4.

Why not the others:
- **A:** Distance to focus = x + a (definition).
- **B:** PF = x₀ + a, with a = 1.
- **C:** Add a = 1 to x.

> y² = 4ax: focus (a, 0), directrix x = −a; PF = x + a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A point P on $y^2 = 24x$ has x-coordinate 6. How far is P from the focus?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"6"},{"key":"b","text":"12"},{"key":"c","text":"24"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:PD.M3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A point P on $y^2 = 24x$ has x-coordinate 6. How far is P from the focus?$j$ and x.options = $j$[{"key":"a","text":"6"},{"key":"b","text":"12"},{"key":"c","text":"24"},{"key":"d","text":"0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$PF = distance to directrix x = −6.
= 6 + 6 = 12.

Why not the others:
- **A:** Distance to focus = x + a (definition).
- **C:** PF = x₀ + a, with a = 6.
- **D:** Add a = 6 to x.

> y² = 4ax: focus (a, 0), directrix x = −a; PF = x + a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A point P on $y^2 = 24x$ has x-coordinate 9. How far is P from the focus?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"15"},{"key":"b","text":"27"},{"key":"c","text":"3"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:PD.M3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A point P on $y^2 = 24x$ has x-coordinate 9. How far is P from the focus?$j$ and x.options = $j$[{"key":"a","text":"15"},{"key":"b","text":"27"},{"key":"c","text":"3"},{"key":"d","text":"9"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$PF = distance to directrix x = −6.
= 9 + 6 = 15.

Why not the others:
- **B:** PF = x₀ + a, with a = 6.
- **C:** Add a = 6 to x.
- **D:** Distance to focus = x + a (definition).

> y² = 4ax: focus (a, 0), directrix x = −a; PF = x + a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A point P on $y^2 = 16x$ has x-coordinate 4. How far is P from the focus?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"8"},{"key":"b","text":"4"},{"key":"c","text":"0"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:PD.M3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A point P on $y^2 = 16x$ has x-coordinate 4. How far is P from the focus?$j$ and x.options = $j$[{"key":"a","text":"8"},{"key":"b","text":"4"},{"key":"c","text":"0"},{"key":"d","text":"16"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$PF = distance to directrix x = −4.
= 4 + 4 = 8.

Why not the others:
- **B:** Distance to focus = x + a (definition).
- **C:** Add a = 4 to x.
- **D:** PF = x₀ + a, with a = 4.

> y² = 4ax: focus (a, 0), directrix x = −a; PF = x + a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A point P on $y^2 = 24x$ has x-coordinate 7. How far is P from the focus?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"13"},{"key":"b","text":"1"},{"key":"c","text":"7"},{"key":"d","text":"25"}]$j$::jsonb, 'engine:PD.M3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A point P on $y^2 = 24x$ has x-coordinate 7. How far is P from the focus?$j$ and x.options = $j$[{"key":"a","text":"13"},{"key":"b","text":"1"},{"key":"c","text":"7"},{"key":"d","text":"25"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$PF = distance to directrix x = −6.
= 7 + 6 = 13.

Why not the others:
- **B:** Add a = 6 to x.
- **C:** Distance to focus = x + a (definition).
- **D:** PF = x₀ + a, with a = 6.

> y² = 4ax: focus (a, 0), directrix x = −a; PF = x + a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A point P on $y^2 = 32x$ has x-coordinate 11. How far is P from the focus?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"35"},{"key":"b","text":"19"},{"key":"c","text":"3"},{"key":"d","text":"11"}]$j$::jsonb, 'engine:PD.M3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A point P on $y^2 = 32x$ has x-coordinate 11. How far is P from the focus?$j$ and x.options = $j$[{"key":"a","text":"35"},{"key":"b","text":"19"},{"key":"c","text":"3"},{"key":"d","text":"11"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$PF = distance to directrix x = −8.
= 11 + 8 = 19.

Why not the others:
- **A:** PF = x₀ + a, with a = 8.
- **C:** Add a = 8 to x.
- **D:** Distance to focus = x + a (definition).

> y² = 4ax: focus (a, 0), directrix x = −a; PF = x + a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A point P on $y^2 = 12x$ has x-coordinate 6. How far is P from the focus?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"15"},{"key":"b","text":"9"},{"key":"c","text":"6"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:PD.M3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A point P on $y^2 = 12x$ has x-coordinate 6. How far is P from the focus?$j$ and x.options = $j$[{"key":"a","text":"15"},{"key":"b","text":"9"},{"key":"c","text":"6"},{"key":"d","text":"3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$PF = distance to directrix x = −3.
= 6 + 3 = 9.

Why not the others:
- **A:** PF = x₀ + a, with a = 3.
- **C:** Distance to focus = x + a (definition).
- **D:** Add a = 3 to x.

> y² = 4ax: focus (a, 0), directrix x = −a; PF = x + a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A point P on $y^2 = 16x$ has x-coordinate 7. How far is P from the focus?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"11"},{"key":"b","text":"3"},{"key":"c","text":"19"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:PD.M3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A point P on $y^2 = 16x$ has x-coordinate 7. How far is P from the focus?$j$ and x.options = $j$[{"key":"a","text":"11"},{"key":"b","text":"3"},{"key":"c","text":"19"},{"key":"d","text":"7"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$PF = distance to directrix x = −4.
= 7 + 4 = 11.

Why not the others:
- **B:** Add a = 4 to x.
- **C:** PF = x₀ + a, with a = 4.
- **D:** Distance to focus = x + a (definition).

> y² = 4ax: focus (a, 0), directrix x = −a; PF = x + a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A point P on $y^2 = 8x$ has x-coordinate 5. How far is P from the focus?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"5"},{"key":"b","text":"3"},{"key":"c","text":"7"},{"key":"d","text":"11"}]$j$::jsonb, 'engine:PD.M3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A point P on $y^2 = 8x$ has x-coordinate 5. How far is P from the focus?$j$ and x.options = $j$[{"key":"a","text":"5"},{"key":"b","text":"3"},{"key":"c","text":"7"},{"key":"d","text":"11"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$PF = distance to directrix x = −2.
= 5 + 2 = 7.

Why not the others:
- **A:** Distance to focus = x + a (definition).
- **B:** Add a = 2 to x.
- **D:** PF = x₀ + a, with a = 2.

> y² = 4ax: focus (a, 0), directrix x = −a; PF = x + a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A point P on $y^2 = 16x$ has x-coordinate 5. How far is P from the focus?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"9"},{"key":"b","text":"1"},{"key":"c","text":"17"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:PD.M3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A point P on $y^2 = 16x$ has x-coordinate 5. How far is P from the focus?$j$ and x.options = $j$[{"key":"a","text":"9"},{"key":"b","text":"1"},{"key":"c","text":"17"},{"key":"d","text":"5"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$PF = distance to directrix x = −4.
= 5 + 4 = 9.

Why not the others:
- **B:** Add a = 4 to x.
- **C:** PF = x₀ + a, with a = 4.
- **D:** Distance to focus = x + a (definition).

> y² = 4ax: focus (a, 0), directrix x = −a; PF = x + a.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M3.5.q002', pg_temp.tid('csca_math', 3, 5), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"PD.M3.5.q002","topic":"M3.5","level":2,"stems":["The parabola $y = \\frac14 x^2$ has focus:"],"options":["(0, 1)","(0, 1/16)","(1, 0)","(0, 1/4)"],"answer":0,"why_wrong":{"1":"Rewrite as x² = 4y: a = 1.","2":"y² form would give (a, 0).","3":"x² = 4ay → 4a = 4."},"explanation":["x² = 4y → focus (0, 1)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M2.6.t003', pg_temp.tid('csca_math', 2, 6), 'template', 1, 'csca', 'en', $j${"kind":"template","id":"PD.M2.6.t003","topic":"M2.6","level":1,"vars":{"b":{"set":[2,3,5]},"m":{"int":[1,4]},"n":{"int":[1,3]}},"constraints":["b^(m+n) <= 625"],"variants":[{"stems":["Evaluate $\\log_{{b}} {=b^(m+n)} - \\log_{{b}} {=b^n}$."],"answer":"m","format":"int","distractors":[{"expr":"m+n","why":"Subtracting logs divides the numbers."},{"expr":"(m+n)/n","why":"log a − log b = log(a/b), not log a / log b."},{"expr":"b^m","why":"The answer is the exponent."}],"solution":["$= \\log_{{b}} \\dfrac{{=b^(m+n)}}{{=b^n}} = \\log_{{b}} {=b^m}$.","= {m}."]},{"stems":["Evaluate ${b}^{\\log_{{b}} {=b^m+1}}$."],"answer":"b^m+1","format":"int","distractors":[{"expr":"m","why":"a^(log_a N) = N."},{"expr":"b^m","why":"N = {=b^m+1}."},{"expr":"b","why":"a^(log_a N) = N."}],"solution":["a^(log_a N) = N.","= {=b^m+1}."]}],"concept":["log_a M − log_a N = log_a(M/N); a^(log_a N) = N."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Evaluate $\log_{3} 243 - \log_{3} 3$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"4"},{"key":"b","text":"5"},{"key":"c","text":"8"},{"key":"d","text":"81"}]$j$::jsonb, 'engine:PD.M2.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Evaluate $\log_{3} 243 - \log_{3} 3$.$j$ and x.options = $j$[{"key":"a","text":"4"},{"key":"b","text":"5"},{"key":"c","text":"8"},{"key":"d","text":"81"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$$= \log_{3} \dfrac{243}{3} = \log_{3} 81$.
= 4.

Why not the others:
- **B:** Subtracting logs divides the numbers.
- **C:** A common slip value — recheck each step.
- **D:** The answer is the exponent.

> log_a M − log_a N = log_a(M/N); a^(log_a N) = N.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Evaluate $\log_{3} 243 - \log_{3} 9$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"27"},{"key":"b","text":"5"},{"key":"c","text":"3"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:PD.M2.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Evaluate $\log_{3} 243 - \log_{3} 9$.$j$ and x.options = $j$[{"key":"a","text":"27"},{"key":"b","text":"5"},{"key":"c","text":"3"},{"key":"d","text":"6"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$= \log_{3} \dfrac{243}{9} = \log_{3} 27$.
= 3.

Why not the others:
- **A:** The answer is the exponent.
- **B:** Subtracting logs divides the numbers.
- **D:** A common slip value — recheck each step.

> log_a M − log_a N = log_a(M/N); a^(log_a N) = N.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Evaluate $5^{\log_{5} 126}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"126"},{"key":"b","text":"125"},{"key":"c","text":"5"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:PD.M2.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Evaluate $5^{\log_{5} 126}$.$j$ and x.options = $j$[{"key":"a","text":"126"},{"key":"b","text":"125"},{"key":"c","text":"5"},{"key":"d","text":"3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a^(log_a N) = N.
= 126.

Why not the others:
- **B:** N = 126.
- **C:** a^(log_a N) = N.
- **D:** a^(log_a N) = N.

> log_a M − log_a N = log_a(M/N); a^(log_a N) = N.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Evaluate $\log_{2} 32 - \log_{2} 2$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"5"},{"key":"b","text":"8"},{"key":"c","text":"16"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:PD.M2.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Evaluate $\log_{2} 32 - \log_{2} 2$.$j$ and x.options = $j$[{"key":"a","text":"5"},{"key":"b","text":"8"},{"key":"c","text":"16"},{"key":"d","text":"4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$$= \log_{2} \dfrac{32}{2} = \log_{2} 16$.
= 4.

Why not the others:
- **A:** Subtracting logs divides the numbers.
- **B:** A common slip value — recheck each step.
- **C:** The answer is the exponent.

> log_a M − log_a N = log_a(M/N); a^(log_a N) = N.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Evaluate $2^{\log_{2} 17}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2"},{"key":"b","text":"17"},{"key":"c","text":"4"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:PD.M2.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Evaluate $2^{\log_{2} 17}$.$j$ and x.options = $j$[{"key":"a","text":"2"},{"key":"b","text":"17"},{"key":"c","text":"4"},{"key":"d","text":"16"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a^(log_a N) = N.
= 17.

Why not the others:
- **A:** a^(log_a N) = N.
- **C:** a^(log_a N) = N.
- **D:** N = 17.

> log_a M − log_a N = log_a(M/N); a^(log_a N) = N.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Evaluate $3^{\log_{3} 10}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"10"},{"key":"b","text":"3"},{"key":"c","text":"2"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:PD.M2.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Evaluate $3^{\log_{3} 10}$.$j$ and x.options = $j$[{"key":"a","text":"10"},{"key":"b","text":"3"},{"key":"c","text":"2"},{"key":"d","text":"9"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a^(log_a N) = N.
= 10.

Why not the others:
- **B:** a^(log_a N) = N.
- **C:** a^(log_a N) = N.
- **D:** N = 10.

> log_a M − log_a N = log_a(M/N); a^(log_a N) = N.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Evaluate $5^{\log_{5} 6}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"6"},{"key":"b","text":"12"},{"key":"c","text":"5"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:PD.M2.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Evaluate $5^{\log_{5} 6}$.$j$ and x.options = $j$[{"key":"a","text":"6"},{"key":"b","text":"12"},{"key":"c","text":"5"},{"key":"d","text":"1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a^(log_a N) = N.
= 6.

Why not the others:
- **B:** A common slip value — recheck each step.
- **C:** N = 6.
- **D:** a^(log_a N) = N.

> log_a M − log_a N = log_a(M/N); a^(log_a N) = N.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Evaluate $3^{\log_{3} 28}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"27"},{"key":"b","text":"56"},{"key":"c","text":"3"},{"key":"d","text":"28"}]$j$::jsonb, 'engine:PD.M2.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Evaluate $3^{\log_{3} 28}$.$j$ and x.options = $j$[{"key":"a","text":"27"},{"key":"b","text":"56"},{"key":"c","text":"3"},{"key":"d","text":"28"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a^(log_a N) = N.
= 28.

Why not the others:
- **A:** N = 28.
- **B:** A common slip value — recheck each step.
- **C:** a^(log_a N) = N.

> log_a M − log_a N = log_a(M/N); a^(log_a N) = N.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Evaluate $\log_{2} 16 - \log_{2} 8$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"4"},{"key":"b","text":"2"},{"key":"c","text":"1"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:PD.M2.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Evaluate $\log_{2} 16 - \log_{2} 8$.$j$ and x.options = $j$[{"key":"a","text":"4"},{"key":"b","text":"2"},{"key":"c","text":"1"},{"key":"d","text":"0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$= \log_{2} \dfrac{16}{8} = \log_{2} 2$.
= 1.

Why not the others:
- **A:** Subtracting logs divides the numbers.
- **B:** The answer is the exponent.
- **D:** A common slip value — recheck each step.

> log_a M − log_a N = log_a(M/N); a^(log_a N) = N.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Evaluate $2^{\log_{2} 5}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"5"},{"key":"b","text":"2"},{"key":"c","text":"4"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:PD.M2.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Evaluate $2^{\log_{2} 5}$.$j$ and x.options = $j$[{"key":"a","text":"5"},{"key":"b","text":"2"},{"key":"c","text":"4"},{"key":"d","text":"10"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a^(log_a N) = N.
= 5.

Why not the others:
- **B:** a^(log_a N) = N.
- **C:** N = 5.
- **D:** A common slip value — recheck each step.

> log_a M − log_a N = log_a(M/N); a^(log_a N) = N.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Evaluate $\log_{5} 625 - \log_{5} 25$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2"},{"key":"b","text":"4"},{"key":"c","text":"25"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:PD.M2.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Evaluate $\log_{5} 625 - \log_{5} 25$.$j$ and x.options = $j$[{"key":"a","text":"2"},{"key":"b","text":"4"},{"key":"c","text":"25"},{"key":"d","text":"1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$$= \log_{5} \dfrac{625}{25} = \log_{5} 25$.
= 2.

Why not the others:
- **B:** Subtracting logs divides the numbers.
- **C:** The answer is the exponent.
- **D:** A common slip value — recheck each step.

> log_a M − log_a N = log_a(M/N); a^(log_a N) = N.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Evaluate $\log_{5} 125 - \log_{5} 5$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"4"},{"key":"b","text":"25"},{"key":"c","text":"2"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:PD.M2.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Evaluate $\log_{5} 125 - \log_{5} 5$.$j$ and x.options = $j$[{"key":"a","text":"4"},{"key":"b","text":"25"},{"key":"c","text":"2"},{"key":"d","text":"3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$= \log_{5} \dfrac{125}{5} = \log_{5} 25$.
= 2.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** The answer is the exponent.
- **D:** Subtracting logs divides the numbers.

> log_a M − log_a N = log_a(M/N); a^(log_a N) = N.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Evaluate $5^{\log_{5} 26}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"25"},{"key":"b","text":"5"},{"key":"c","text":"2"},{"key":"d","text":"26"}]$j$::jsonb, 'engine:PD.M2.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Evaluate $5^{\log_{5} 26}$.$j$ and x.options = $j$[{"key":"a","text":"25"},{"key":"b","text":"5"},{"key":"c","text":"2"},{"key":"d","text":"26"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a^(log_a N) = N.
= 26.

Why not the others:
- **A:** N = 26.
- **B:** a^(log_a N) = N.
- **C:** a^(log_a N) = N.

> log_a M − log_a N = log_a(M/N); a^(log_a N) = N.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Evaluate $\log_{2} 4 - \log_{2} 2$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0"},{"key":"b","text":"3"},{"key":"c","text":"2"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:PD.M2.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Evaluate $\log_{2} 4 - \log_{2} 2$.$j$ and x.options = $j$[{"key":"a","text":"0"},{"key":"b","text":"3"},{"key":"c","text":"2"},{"key":"d","text":"1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$$= \log_{2} \dfrac{4}{2} = \log_{2} 2$.
= 1.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** A common slip value — recheck each step.
- **C:** Subtracting logs divides the numbers.

> log_a M − log_a N = log_a(M/N); a^(log_a N) = N.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Evaluate $\log_{3} 81 - \log_{3} 3$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"4"},{"key":"b","text":"6"},{"key":"c","text":"3"},{"key":"d","text":"27"}]$j$::jsonb, 'engine:PD.M2.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Evaluate $\log_{3} 81 - \log_{3} 3$.$j$ and x.options = $j$[{"key":"a","text":"4"},{"key":"b","text":"6"},{"key":"c","text":"3"},{"key":"d","text":"27"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$= \log_{3} \dfrac{81}{3} = \log_{3} 27$.
= 3.

Why not the others:
- **A:** Subtracting logs divides the numbers.
- **B:** A common slip value — recheck each step.
- **D:** The answer is the exponent.

> log_a M − log_a N = log_a(M/N); a^(log_a N) = N.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Evaluate $\log_{5} 625 - \log_{5} 5$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"125"},{"key":"b","text":"4"},{"key":"c","text":"3"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:PD.M2.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Evaluate $\log_{5} 625 - \log_{5} 5$.$j$ and x.options = $j$[{"key":"a","text":"125"},{"key":"b","text":"4"},{"key":"c","text":"3"},{"key":"d","text":"6"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$= \log_{5} \dfrac{625}{5} = \log_{5} 125$.
= 3.

Why not the others:
- **A:** The answer is the exponent.
- **B:** Subtracting logs divides the numbers.
- **D:** A common slip value — recheck each step.

> log_a M − log_a N = log_a(M/N); a^(log_a N) = N.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Evaluate $3^{\log_{3} 4}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"4"},{"key":"b","text":"1"},{"key":"c","text":"8"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:PD.M2.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Evaluate $3^{\log_{3} 4}$.$j$ and x.options = $j$[{"key":"a","text":"4"},{"key":"b","text":"1"},{"key":"c","text":"8"},{"key":"d","text":"3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a^(log_a N) = N.
= 4.

Why not the others:
- **B:** a^(log_a N) = N.
- **C:** A common slip value — recheck each step.
- **D:** N = 4.

> log_a M − log_a N = log_a(M/N); a^(log_a N) = N.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Evaluate $\log_{5} 625 - \log_{5} 125$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1"},{"key":"b","text":"2"},{"key":"c","text":"4"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:PD.M2.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Evaluate $\log_{5} 625 - \log_{5} 125$.$j$ and x.options = $j$[{"key":"a","text":"1"},{"key":"b","text":"2"},{"key":"c","text":"4"},{"key":"d","text":"5"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$$= \log_{5} \dfrac{625}{125} = \log_{5} 5$.
= 1.

Why not the others:
- **B:** A common slip value — recheck each step.
- **C:** Subtracting logs divides the numbers.
- **D:** The answer is the exponent.

> log_a M − log_a N = log_a(M/N); a^(log_a N) = N.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Evaluate $\log_{3} 27 - \log_{3} 3$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"3"},{"key":"b","text":"9"},{"key":"c","text":"4"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:PD.M2.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Evaluate $\log_{3} 27 - \log_{3} 3$.$j$ and x.options = $j$[{"key":"a","text":"3"},{"key":"b","text":"9"},{"key":"c","text":"4"},{"key":"d","text":"2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$$= \log_{3} \dfrac{27}{3} = \log_{3} 9$.
= 2.

Why not the others:
- **A:** Subtracting logs divides the numbers.
- **B:** The answer is the exponent.
- **C:** A common slip value — recheck each step.

> log_a M − log_a N = log_a(M/N); a^(log_a N) = N.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Evaluate $3^{\log_{3} 82}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"82"},{"key":"b","text":"4"},{"key":"c","text":"81"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:PD.M2.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Evaluate $3^{\log_{3} 82}$.$j$ and x.options = $j$[{"key":"a","text":"82"},{"key":"b","text":"4"},{"key":"c","text":"81"},{"key":"d","text":"3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a^(log_a N) = N.
= 82.

Why not the others:
- **B:** a^(log_a N) = N.
- **C:** N = 82.
- **D:** a^(log_a N) = N.

> log_a M − log_a N = log_a(M/N); a^(log_a N) = N.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Evaluate $\log_{3} 81 - \log_{3} 27$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"3"},{"key":"b","text":"2"},{"key":"c","text":"4"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:PD.M2.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Evaluate $\log_{3} 81 - \log_{3} 27$.$j$ and x.options = $j$[{"key":"a","text":"3"},{"key":"b","text":"2"},{"key":"c","text":"4"},{"key":"d","text":"1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$$= \log_{3} \dfrac{81}{27} = \log_{3} 3$.
= 1.

Why not the others:
- **A:** The answer is the exponent.
- **B:** A common slip value — recheck each step.
- **C:** Subtracting logs divides the numbers.

> log_a M − log_a N = log_a(M/N); a^(log_a N) = N.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Evaluate $\log_{2} 16 - \log_{2} 2$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"8"},{"key":"b","text":"6"},{"key":"c","text":"4"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:PD.M2.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Evaluate $\log_{2} 16 - \log_{2} 2$.$j$ and x.options = $j$[{"key":"a","text":"8"},{"key":"b","text":"6"},{"key":"c","text":"4"},{"key":"d","text":"3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$$= \log_{2} \dfrac{16}{2} = \log_{2} 8$.
= 3.

Why not the others:
- **A:** The answer is the exponent.
- **B:** A common slip value — recheck each step.
- **C:** Subtracting logs divides the numbers.

> log_a M − log_a N = log_a(M/N); a^(log_a N) = N.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Evaluate $\log_{2} 32 - \log_{2} 8$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"5"},{"key":"b","text":"1"},{"key":"c","text":"2"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:PD.M2.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Evaluate $\log_{2} 32 - \log_{2} 8$.$j$ and x.options = $j$[{"key":"a","text":"5"},{"key":"b","text":"1"},{"key":"c","text":"2"},{"key":"d","text":"4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$= \log_{2} \dfrac{32}{8} = \log_{2} 4$.
= 2.

Why not the others:
- **A:** Subtracting logs divides the numbers.
- **B:** A common slip value — recheck each step.
- **D:** The answer is the exponent.

> log_a M − log_a N = log_a(M/N); a^(log_a N) = N.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Evaluate $\log_{2} 64 - \log_{2} 8$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"6"},{"key":"b","text":"2"},{"key":"c","text":"3"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:PD.M2.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Evaluate $\log_{2} 64 - \log_{2} 8$.$j$ and x.options = $j$[{"key":"a","text":"6"},{"key":"b","text":"2"},{"key":"c","text":"3"},{"key":"d","text":"8"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$= \log_{2} \dfrac{64}{8} = \log_{2} 8$.
= 3.

Why not the others:
- **A:** Subtracting logs divides the numbers.
- **B:** log a − log b = log(a/b), not log a / log b.
- **D:** The answer is the exponent.

> log_a M − log_a N = log_a(M/N); a^(log_a N) = N.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M2.6.t004', pg_temp.tid('csca_math', 2, 6), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"PD.M2.6.t004","topic":"M2.6","level":2,"vars":{"a":{"int":[1,5]}},"variants":[{"stems":["Find the domain of $f(x) = \\log_2(x - {a})$."],"answer_text":"$({a}, +\\infty)$","distractors":[{"text":"$[{a}, +\\infty)$","why":"log needs x − {a} > 0 (strictly)."},{"text":"$(-\\infty, {a})$","why":"x − {a} > 0 → x > {a}."},{"text":"$({=a+1}, +\\infty)$","why":"log₂(x−{a}) is defined for x > {a}."}],"solution":["Need x − {a} > 0.","Domain ({a}, +∞)."]},{"stems":["Solve $\\log_2(x - {a}) = 3$."],"answer":"a+8","format":"int","distractors":[{"expr":"a+6","why":"2³ = 8, not 6."},{"expr":"a+9","why":"x − {a} = 2³ = 8."},{"expr":"8","why":"Then add {a}."}],"solution":["x − {a} = 2³ = 8.","x = {=a+8}."]}],"concept":["log_a N defined only for N > 0."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M2.6.p001', pg_temp.tid('csca_math', 2, 6), 'statement_pool', 2, 'csca', 'en', $j${"kind":"statement_pool","id":"PD.M2.6.p001","topic":"M2.6","level":2,"stems":{"pick_true":["Which statement is correct?"],"pick_false":["Which statement is NOT correct?"]},"true":[{"text":"$\\lg 2 + \\lg 5 = 1$","why":"lg 10 = 1."},{"text":"$\\log_2 8 = 3$","why":"2³ = 8."},{"text":"$\\log_3 1 = 0$","why":"3⁰ = 1."},{"text":"y = log₀.₅ x is decreasing on (0, +∞).","why":"Base between 0 and 1."},{"text":"$\\log_4 2 = \\frac12$","why":"4^(1/2) = 2."}],"false":[{"text":"$\\lg(2 + 5) = \\lg 2 + \\lg 5$","why":"Logs turn products into sums, not sums."},{"text":"$\\log_2 0 = 1$","why":"log of 0 is undefined."},{"text":"y = ln x is decreasing.","why":"Base e > 1: increasing."},{"text":"$\\log_2 (-4)$ = −2","why":"Negative numbers have no real log."},{"text":"$\\frac{\\lg 8}{\\lg 2} = \\lg 4$","why":"It equals log₂8 = 3."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\log_2 (-4)$ = −2"},{"key":"b","text":"y = ln x is decreasing."},{"key":"c","text":"$\\frac{\\lg 8}{\\lg 2} = \\lg 4$"},{"key":"d","text":"$\\lg 2 + \\lg 5 = 1$"}]$j$::jsonb, 'engine:PD.M2.6.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"$\\log_2 (-4)$ = −2"},{"key":"b","text":"y = ln x is decreasing."},{"key":"c","text":"$\\frac{\\lg 8}{\\lg 2} = \\lg 4$"},{"key":"d","text":"$\\lg 2 + \\lg 5 = 1$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: lg 10 = 1.

Why not the others:
- **A:** False: Negative numbers have no real log.
- **B:** False: Base e > 1: increasing.
- **C:** False: It equals log₂8 = 3.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\lg 2 + \\lg 5 = 1$"},{"key":"b","text":"$\\log_2 0 = 1$"},{"key":"c","text":"y = log₀.₅ x is decreasing on (0, +∞)."},{"key":"d","text":"$\\log_3 1 = 0$"}]$j$::jsonb, 'engine:PD.M2.6.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"$\\lg 2 + \\lg 5 = 1$"},{"key":"b","text":"$\\log_2 0 = 1$"},{"key":"c","text":"y = log₀.₅ x is decreasing on (0, +∞)."},{"key":"d","text":"$\\log_3 1 = 0$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: log of 0 is undefined.

Why not the others:
- **A:** True: lg 10 = 1.
- **C:** True: Base between 0 and 1.
- **D:** True: 3⁰ = 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"y = log₀.₅ x is decreasing on (0, +∞)."},{"key":"b","text":"$\\log_2 8 = 3$"},{"key":"c","text":"$\\lg 2 + \\lg 5 = 1$"},{"key":"d","text":"$\\log_2 0 = 1$"}]$j$::jsonb, 'engine:PD.M2.6.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"y = log₀.₅ x is decreasing on (0, +∞)."},{"key":"b","text":"$\\log_2 8 = 3$"},{"key":"c","text":"$\\lg 2 + \\lg 5 = 1$"},{"key":"d","text":"$\\log_2 0 = 1$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: log of 0 is undefined.

Why not the others:
- **A:** True: Base between 0 and 1.
- **B:** True: 2³ = 8.
- **C:** True: lg 10 = 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\log_4 2 = \\frac12$"},{"key":"b","text":"$\\log_2 8 = 3$"},{"key":"c","text":"$\\log_2 (-4)$ = −2"},{"key":"d","text":"$\\log_3 1 = 0$"}]$j$::jsonb, 'engine:PD.M2.6.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"$\\log_4 2 = \\frac12$"},{"key":"b","text":"$\\log_2 8 = 3$"},{"key":"c","text":"$\\log_2 (-4)$ = −2"},{"key":"d","text":"$\\log_3 1 = 0$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Negative numbers have no real log.

Why not the others:
- **A:** True: 4^(1/2) = 2.
- **B:** True: 2³ = 8.
- **D:** True: 3⁰ = 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"y = ln x is decreasing."},{"key":"b","text":"$\\log_2 8 = 3$"},{"key":"c","text":"$\\lg 2 + \\lg 5 = 1$"},{"key":"d","text":"$\\log_4 2 = \\frac12$"}]$j$::jsonb, 'engine:PD.M2.6.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"y = ln x is decreasing."},{"key":"b","text":"$\\log_2 8 = 3$"},{"key":"c","text":"$\\lg 2 + \\lg 5 = 1$"},{"key":"d","text":"$\\log_4 2 = \\frac12$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Base e > 1: increasing.

Why not the others:
- **B:** True: 2³ = 8.
- **C:** True: lg 10 = 1.
- **D:** True: 4^(1/2) = 2.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\log_2 (-4)$ = −2"},{"key":"b","text":"$\\log_2 0 = 1$"},{"key":"c","text":"$\\log_2 8 = 3$"},{"key":"d","text":"$\\lg(2 + 5) = \\lg 2 + \\lg 5$"}]$j$::jsonb, 'engine:PD.M2.6.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"$\\log_2 (-4)$ = −2"},{"key":"b","text":"$\\log_2 0 = 1$"},{"key":"c","text":"$\\log_2 8 = 3$"},{"key":"d","text":"$\\lg(2 + 5) = \\lg 2 + \\lg 5$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: 2³ = 8.

Why not the others:
- **A:** False: Negative numbers have no real log.
- **B:** False: log of 0 is undefined.
- **D:** False: Logs turn products into sums, not sums.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"y = log₀.₅ x is decreasing on (0, +∞)."},{"key":"b","text":"$\\log_4 2 = \\frac12$"},{"key":"c","text":"$\\log_3 1 = 0$"},{"key":"d","text":"$\\log_2 0 = 1$"}]$j$::jsonb, 'engine:PD.M2.6.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"y = log₀.₅ x is decreasing on (0, +∞)."},{"key":"b","text":"$\\log_4 2 = \\frac12$"},{"key":"c","text":"$\\log_3 1 = 0$"},{"key":"d","text":"$\\log_2 0 = 1$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: log of 0 is undefined.

Why not the others:
- **A:** True: Base between 0 and 1.
- **B:** True: 4^(1/2) = 2.
- **C:** True: 3⁰ = 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\lg(2 + 5) = \\lg 2 + \\lg 5$"},{"key":"b","text":"$\\lg 2 + \\lg 5 = 1$"},{"key":"c","text":"$\\log_2 (-4)$ = −2"},{"key":"d","text":"$\\log_2 0 = 1$"}]$j$::jsonb, 'engine:PD.M2.6.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"$\\lg(2 + 5) = \\lg 2 + \\lg 5$"},{"key":"b","text":"$\\lg 2 + \\lg 5 = 1$"},{"key":"c","text":"$\\log_2 (-4)$ = −2"},{"key":"d","text":"$\\log_2 0 = 1$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: lg 10 = 1.

Why not the others:
- **A:** False: Logs turn products into sums, not sums.
- **C:** False: Negative numbers have no real log.
- **D:** False: log of 0 is undefined.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\log_2 0 = 1$"},{"key":"b","text":"y = log₀.₅ x is decreasing on (0, +∞)."},{"key":"c","text":"$\\log_4 2 = \\frac12$"},{"key":"d","text":"$\\log_2 8 = 3$"}]$j$::jsonb, 'engine:PD.M2.6.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"$\\log_2 0 = 1$"},{"key":"b","text":"y = log₀.₅ x is decreasing on (0, +∞)."},{"key":"c","text":"$\\log_4 2 = \\frac12$"},{"key":"d","text":"$\\log_2 8 = 3$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: log of 0 is undefined.

Why not the others:
- **B:** True: Base between 0 and 1.
- **C:** True: 4^(1/2) = 2.
- **D:** True: 2³ = 8.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\lg(2 + 5) = \\lg 2 + \\lg 5$"},{"key":"b","text":"$\\log_2 0 = 1$"},{"key":"c","text":"y = log₀.₅ x is decreasing on (0, +∞)."},{"key":"d","text":"$\\frac{\\lg 8}{\\lg 2} = \\lg 4$"}]$j$::jsonb, 'engine:PD.M2.6.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"$\\lg(2 + 5) = \\lg 2 + \\lg 5$"},{"key":"b","text":"$\\log_2 0 = 1$"},{"key":"c","text":"y = log₀.₅ x is decreasing on (0, +∞)."},{"key":"d","text":"$\\frac{\\lg 8}{\\lg 2} = \\lg 4$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Base between 0 and 1.

Why not the others:
- **A:** False: Logs turn products into sums, not sums.
- **B:** False: log of 0 is undefined.
- **D:** False: It equals log₂8 = 3.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\log_2 0 = 1$"},{"key":"b","text":"y = ln x is decreasing."},{"key":"c","text":"$\\frac{\\lg 8}{\\lg 2} = \\lg 4$"},{"key":"d","text":"$\\log_4 2 = \\frac12$"}]$j$::jsonb, 'engine:PD.M2.6.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"$\\log_2 0 = 1$"},{"key":"b","text":"y = ln x is decreasing."},{"key":"c","text":"$\\frac{\\lg 8}{\\lg 2} = \\lg 4$"},{"key":"d","text":"$\\log_4 2 = \\frac12$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: 4^(1/2) = 2.

Why not the others:
- **A:** False: log of 0 is undefined.
- **B:** False: Base e > 1: increasing.
- **C:** False: It equals log₂8 = 3.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\lg 2 + \\lg 5 = 1$"},{"key":"b","text":"$\\lg(2 + 5) = \\lg 2 + \\lg 5$"},{"key":"c","text":"$\\log_2 0 = 1$"},{"key":"d","text":"y = ln x is decreasing."}]$j$::jsonb, 'engine:PD.M2.6.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"$\\lg 2 + \\lg 5 = 1$"},{"key":"b","text":"$\\lg(2 + 5) = \\lg 2 + \\lg 5$"},{"key":"c","text":"$\\log_2 0 = 1$"},{"key":"d","text":"y = ln x is decreasing."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: lg 10 = 1.

Why not the others:
- **B:** False: Logs turn products into sums, not sums.
- **C:** False: log of 0 is undefined.
- **D:** False: Base e > 1: increasing.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\log_2 (-4)$ = −2"},{"key":"b","text":"$\\log_2 8 = 3$"},{"key":"c","text":"y = ln x is decreasing."},{"key":"d","text":"$\\log_2 0 = 1$"}]$j$::jsonb, 'engine:PD.M2.6.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"$\\log_2 (-4)$ = −2"},{"key":"b","text":"$\\log_2 8 = 3$"},{"key":"c","text":"y = ln x is decreasing."},{"key":"d","text":"$\\log_2 0 = 1$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: 2³ = 8.

Why not the others:
- **A:** False: Negative numbers have no real log.
- **C:** False: Base e > 1: increasing.
- **D:** False: log of 0 is undefined.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\log_2 (-4)$ = −2"},{"key":"b","text":"y = ln x is decreasing."},{"key":"c","text":"$\\lg 2 + \\lg 5 = 1$"},{"key":"d","text":"$\\lg(2 + 5) = \\lg 2 + \\lg 5$"}]$j$::jsonb, 'engine:PD.M2.6.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"$\\log_2 (-4)$ = −2"},{"key":"b","text":"y = ln x is decreasing."},{"key":"c","text":"$\\lg 2 + \\lg 5 = 1$"},{"key":"d","text":"$\\lg(2 + 5) = \\lg 2 + \\lg 5$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: lg 10 = 1.

Why not the others:
- **A:** False: Negative numbers have no real log.
- **B:** False: Base e > 1: increasing.
- **D:** False: Logs turn products into sums, not sums.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\lg(2 + 5) = \\lg 2 + \\lg 5$"},{"key":"b","text":"y = ln x is decreasing."},{"key":"c","text":"$\\log_4 2 = \\frac12$"},{"key":"d","text":"$\\log_2 0 = 1$"}]$j$::jsonb, 'engine:PD.M2.6.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"$\\lg(2 + 5) = \\lg 2 + \\lg 5$"},{"key":"b","text":"y = ln x is decreasing."},{"key":"c","text":"$\\log_4 2 = \\frac12$"},{"key":"d","text":"$\\log_2 0 = 1$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: 4^(1/2) = 2.

Why not the others:
- **A:** False: Logs turn products into sums, not sums.
- **B:** False: Base e > 1: increasing.
- **D:** False: log of 0 is undefined.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\lg 2 + \\lg 5 = 1$"},{"key":"b","text":"y = ln x is decreasing."},{"key":"c","text":"y = log₀.₅ x is decreasing on (0, +∞)."},{"key":"d","text":"$\\log_3 1 = 0$"}]$j$::jsonb, 'engine:PD.M2.6.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"$\\lg 2 + \\lg 5 = 1$"},{"key":"b","text":"y = ln x is decreasing."},{"key":"c","text":"y = log₀.₅ x is decreasing on (0, +∞)."},{"key":"d","text":"$\\log_3 1 = 0$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Base e > 1: increasing.

Why not the others:
- **A:** True: lg 10 = 1.
- **C:** True: Base between 0 and 1.
- **D:** True: 3⁰ = 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\log_2 (-4)$ = −2"},{"key":"b","text":"$\\log_3 1 = 0$"},{"key":"c","text":"y = ln x is decreasing."},{"key":"d","text":"$\\frac{\\lg 8}{\\lg 2} = \\lg 4$"}]$j$::jsonb, 'engine:PD.M2.6.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"$\\log_2 (-4)$ = −2"},{"key":"b","text":"$\\log_3 1 = 0$"},{"key":"c","text":"y = ln x is decreasing."},{"key":"d","text":"$\\frac{\\lg 8}{\\lg 2} = \\lg 4$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: 3⁰ = 1.

Why not the others:
- **A:** False: Negative numbers have no real log.
- **C:** False: Base e > 1: increasing.
- **D:** False: It equals log₂8 = 3.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\log_3 1 = 0$"},{"key":"b","text":"$\\log_2 0 = 1$"},{"key":"c","text":"y = ln x is decreasing."},{"key":"d","text":"$\\lg(2 + 5) = \\lg 2 + \\lg 5$"}]$j$::jsonb, 'engine:PD.M2.6.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"$\\log_3 1 = 0$"},{"key":"b","text":"$\\log_2 0 = 1$"},{"key":"c","text":"y = ln x is decreasing."},{"key":"d","text":"$\\lg(2 + 5) = \\lg 2 + \\lg 5$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: 3⁰ = 1.

Why not the others:
- **B:** False: log of 0 is undefined.
- **C:** False: Base e > 1: increasing.
- **D:** False: Logs turn products into sums, not sums.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\lg 2 + \\lg 5 = 1$"},{"key":"b","text":"y = ln x is decreasing."},{"key":"c","text":"y = log₀.₅ x is decreasing on (0, +∞)."},{"key":"d","text":"$\\log_4 2 = \\frac12$"}]$j$::jsonb, 'engine:PD.M2.6.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"$\\lg 2 + \\lg 5 = 1$"},{"key":"b","text":"y = ln x is decreasing."},{"key":"c","text":"y = log₀.₅ x is decreasing on (0, +∞)."},{"key":"d","text":"$\\log_4 2 = \\frac12$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Base e > 1: increasing.

Why not the others:
- **A:** True: lg 10 = 1.
- **C:** True: Base between 0 and 1.
- **D:** True: 4^(1/2) = 2.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\log_2 8 = 3$"},{"key":"b","text":"$\\frac{\\lg 8}{\\lg 2} = \\lg 4$"},{"key":"c","text":"$\\lg(2 + 5) = \\lg 2 + \\lg 5$"},{"key":"d","text":"y = ln x is decreasing."}]$j$::jsonb, 'engine:PD.M2.6.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"$\\log_2 8 = 3$"},{"key":"b","text":"$\\frac{\\lg 8}{\\lg 2} = \\lg 4$"},{"key":"c","text":"$\\lg(2 + 5) = \\lg 2 + \\lg 5$"},{"key":"d","text":"y = ln x is decreasing."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: 2³ = 8.

Why not the others:
- **B:** False: It equals log₂8 = 3.
- **C:** False: Logs turn products into sums, not sums.
- **D:** False: Base e > 1: increasing.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"y = log₀.₅ x is decreasing on (0, +∞)."},{"key":"b","text":"$\\lg(2 + 5) = \\lg 2 + \\lg 5$"},{"key":"c","text":"$\\log_2 0 = 1$"},{"key":"d","text":"$\\log_2 (-4)$ = −2"}]$j$::jsonb, 'engine:PD.M2.6.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"y = log₀.₅ x is decreasing on (0, +∞)."},{"key":"b","text":"$\\lg(2 + 5) = \\lg 2 + \\lg 5$"},{"key":"c","text":"$\\log_2 0 = 1$"},{"key":"d","text":"$\\log_2 (-4)$ = −2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Base between 0 and 1.

Why not the others:
- **B:** False: Logs turn products into sums, not sums.
- **C:** False: log of 0 is undefined.
- **D:** False: Negative numbers have no real log.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\lg 2 + \\lg 5 = 1$"},{"key":"b","text":"$\\log_3 1 = 0$"},{"key":"c","text":"$\\log_4 2 = \\frac12$"},{"key":"d","text":"$\\lg(2 + 5) = \\lg 2 + \\lg 5$"}]$j$::jsonb, 'engine:PD.M2.6.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"$\\lg 2 + \\lg 5 = 1$"},{"key":"b","text":"$\\log_3 1 = 0$"},{"key":"c","text":"$\\log_4 2 = \\frac12$"},{"key":"d","text":"$\\lg(2 + 5) = \\lg 2 + \\lg 5$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Logs turn products into sums, not sums.

Why not the others:
- **A:** True: lg 10 = 1.
- **B:** True: 3⁰ = 1.
- **C:** True: 4^(1/2) = 2.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\log_4 2 = \\frac12$"},{"key":"b","text":"y = log₀.₅ x is decreasing on (0, +∞)."},{"key":"c","text":"$\\lg 2 + \\lg 5 = 1$"},{"key":"d","text":"$\\frac{\\lg 8}{\\lg 2} = \\lg 4$"}]$j$::jsonb, 'engine:PD.M2.6.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"$\\log_4 2 = \\frac12$"},{"key":"b","text":"y = log₀.₅ x is decreasing on (0, +∞)."},{"key":"c","text":"$\\lg 2 + \\lg 5 = 1$"},{"key":"d","text":"$\\frac{\\lg 8}{\\lg 2} = \\lg 4$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: It equals log₂8 = 3.

Why not the others:
- **A:** True: 4^(1/2) = 2.
- **B:** True: Base between 0 and 1.
- **C:** True: lg 10 = 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"y = log₀.₅ x is decreasing on (0, +∞)."},{"key":"b","text":"$\\log_2 8 = 3$"},{"key":"c","text":"$\\lg(2 + 5) = \\lg 2 + \\lg 5$"},{"key":"d","text":"$\\log_4 2 = \\frac12$"}]$j$::jsonb, 'engine:PD.M2.6.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"y = log₀.₅ x is decreasing on (0, +∞)."},{"key":"b","text":"$\\log_2 8 = 3$"},{"key":"c","text":"$\\lg(2 + 5) = \\lg 2 + \\lg 5$"},{"key":"d","text":"$\\log_4 2 = \\frac12$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Logs turn products into sums, not sums.

Why not the others:
- **A:** True: Base between 0 and 1.
- **B:** True: 2³ = 8.
- **D:** True: 4^(1/2) = 2.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\lg 2 + \\lg 5 = 1$"},{"key":"b","text":"$\\log_2 0 = 1$"},{"key":"c","text":"$\\log_2 (-4)$ = −2"},{"key":"d","text":"$\\frac{\\lg 8}{\\lg 2} = \\lg 4$"}]$j$::jsonb, 'engine:PD.M2.6.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"$\\lg 2 + \\lg 5 = 1$"},{"key":"b","text":"$\\log_2 0 = 1$"},{"key":"c","text":"$\\log_2 (-4)$ = −2"},{"key":"d","text":"$\\frac{\\lg 8}{\\lg 2} = \\lg 4$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: lg 10 = 1.

Why not the others:
- **B:** False: log of 0 is undefined.
- **C:** False: Negative numbers have no real log.
- **D:** False: It equals log₂8 = 3.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\frac{\\lg 8}{\\lg 2} = \\lg 4$"},{"key":"b","text":"$\\lg(2 + 5) = \\lg 2 + \\lg 5$"},{"key":"c","text":"$\\lg 2 + \\lg 5 = 1$"},{"key":"d","text":"y = ln x is decreasing."}]$j$::jsonb, 'engine:PD.M2.6.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"$\\frac{\\lg 8}{\\lg 2} = \\lg 4$"},{"key":"b","text":"$\\lg(2 + 5) = \\lg 2 + \\lg 5$"},{"key":"c","text":"$\\lg 2 + \\lg 5 = 1$"},{"key":"d","text":"y = ln x is decreasing."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: lg 10 = 1.

Why not the others:
- **A:** False: It equals log₂8 = 3.
- **B:** False: Logs turn products into sums, not sums.
- **D:** False: Base e > 1: increasing.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\log_2 0 = 1$"},{"key":"b","text":"$\\log_2 (-4)$ = −2"},{"key":"c","text":"y = ln x is decreasing."},{"key":"d","text":"y = log₀.₅ x is decreasing on (0, +∞)."}]$j$::jsonb, 'engine:PD.M2.6.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"$\\log_2 0 = 1$"},{"key":"b","text":"$\\log_2 (-4)$ = −2"},{"key":"c","text":"y = ln x is decreasing."},{"key":"d","text":"y = log₀.₅ x is decreasing on (0, +∞)."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Base between 0 and 1.

Why not the others:
- **A:** False: log of 0 is undefined.
- **B:** False: Negative numbers have no real log.
- **C:** False: Base e > 1: increasing.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"y = ln x is decreasing."},{"key":"b","text":"$\\lg 2 + \\lg 5 = 1$"},{"key":"c","text":"$\\log_3 1 = 0$"},{"key":"d","text":"$\\log_4 2 = \\frac12$"}]$j$::jsonb, 'engine:PD.M2.6.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"y = ln x is decreasing."},{"key":"b","text":"$\\lg 2 + \\lg 5 = 1$"},{"key":"c","text":"$\\log_3 1 = 0$"},{"key":"d","text":"$\\log_4 2 = \\frac12$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Base e > 1: increasing.

Why not the others:
- **B:** True: lg 10 = 1.
- **C:** True: 3⁰ = 1.
- **D:** True: 4^(1/2) = 2.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\log_2 8 = 3$"},{"key":"b","text":"$\\log_2 0 = 1$"},{"key":"c","text":"$\\log_4 2 = \\frac12$"},{"key":"d","text":"$\\log_3 1 = 0$"}]$j$::jsonb, 'engine:PD.M2.6.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"$\\log_2 8 = 3$"},{"key":"b","text":"$\\log_2 0 = 1$"},{"key":"c","text":"$\\log_4 2 = \\frac12$"},{"key":"d","text":"$\\log_3 1 = 0$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: log of 0 is undefined.

Why not the others:
- **A:** True: 2³ = 8.
- **C:** True: 4^(1/2) = 2.
- **D:** True: 3⁰ = 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\frac{\\lg 8}{\\lg 2} = \\lg 4$"},{"key":"b","text":"$\\log_2 (-4)$ = −2"},{"key":"c","text":"y = log₀.₅ x is decreasing on (0, +∞)."},{"key":"d","text":"y = ln x is decreasing."}]$j$::jsonb, 'engine:PD.M2.6.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"$\\frac{\\lg 8}{\\lg 2} = \\lg 4$"},{"key":"b","text":"$\\log_2 (-4)$ = −2"},{"key":"c","text":"y = log₀.₅ x is decreasing on (0, +∞)."},{"key":"d","text":"y = ln x is decreasing."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Base between 0 and 1.

Why not the others:
- **A:** False: It equals log₂8 = 3.
- **B:** False: Negative numbers have no real log.
- **D:** False: Base e > 1: increasing.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M2.5.t003', pg_temp.tid('csca_math', 2, 5), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"PD.M2.5.t003","topic":"M2.5","level":2,"vars":{"b":{"set":[2,3]},"k":{"int":[1,3]},"m":{"int":[-2,3]}},"constraints":["m != 0"],"variants":[{"stems":["Solve ${b}^{x {signed(m)}} = {=b^k}$."],"answer":"k-m","format":"int","distractors":[{"expr":"k+m","why":"x + ({m}) = {k} → x = {k} − ({m})."},{"expr":"k","why":"Subtract {m}."},{"expr":"b^k-m","why":"Compare exponents, not values."}],"solution":["${=b^k} = {b}^{{k}}$, so x {signed(m)} = {k}.","x = {=k-m}."]},{"stems":["The graph of $y = {b}^{x {signed(m)}} + 1$ always passes through the point:"],"answer_text":"({=-m}, 2)","distractors":[{"text":"(0, 2)","why":"Make the exponent zero: x = {=-m}."},{"text":"({m}, 2)","why":"x {signed(m)} = 0 → x = {=-m}."},{"text":"({=-m}, 1)","why":"a⁰ = 1, plus 1 = 2."}],"solution":["a⁰ = 1 for any base: set x {signed(m)} = 0.","x = {=-m}, y = 1 + 1 = 2."]}],"concept":["aˣ passes through (0, 1); shift accordingly."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M3.3.t002', pg_temp.tid('csca_math', 3, 3), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"PD.M3.3.t002","topic":"M3.3","level":2,"contexts":[{"a":5,"b":4,"c":3},{"a":5,"b":3,"c":4},{"a":15,"b":12,"c":9},{"a":15,"b":9,"c":12},{"a":10,"b":8,"c":6},{"a":10,"b":6,"c":8}],"variants":[{"stems":["For the ellipse $\\dfrac{x^2}{{=a*a}} + \\dfrac{y^2}{{=b*b}} = 1$, find the focal distance 2c."],"answer":"2*c","format":"int","distractors":[{"expr":"2*a","why":"2a is the major axis."},{"expr":"c","why":"The question asks for 2c."},{"expr":"2*(a+b)","why":"Ellipse: c² = a² − b²."}],"solution":["c² = a² − b² = {=a*a} − {=b*b} = {=c*c}.","c = {c}, 2c = {=2*c}."]},{"stems":["Find the eccentricity of the ellipse $\\dfrac{x^2}{{=a*a}} + \\dfrac{y^2}{{=b*b}} = 1$."],"answer":"c/a","format":"frac","distractors":[{"expr":"b/a","why":"e = c/a."},{"expr":"a/c","why":"e < 1 for an ellipse."},{"expr":"c/b","why":"Divide by a, the semi-major axis."}],"solution":["c = √({=a*a} − {=b*b}) = {c}.","e = c/a = {=c/a|frac}."]},{"stems":["P is on the ellipse $\\dfrac{x^2}{{=a*a}} + \\dfrac{y^2}{{=b*b}} = 1$ with foci F₁, F₂. Find the perimeter of triangle PF₁F₂."],"answer":"2*a+2*c","format":"int","distractors":[{"expr":"2*a","why":"Add F₁F₂ = 2c too."},{"expr":"4*a","why":"PF₁ + PF₂ = 2a, plus F₁F₂ = 2c."},{"expr":"2*a+c","why":"F₁F₂ = 2c = {=2*c}."}],"solution":["PF₁ + PF₂ = 2a = {=2*a}; F₁F₂ = 2c = {=2*c}.","Perimeter = {=2*a+2*c}."]}],"concept":["Ellipse: c² = a² − b², e = c/a, PF₁ + PF₂ = 2a."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the eccentricity of the ellipse $\dfrac{x^2}{225} + \dfrac{y^2}{81} = 1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\frac{5}{4}$"},{"key":"b","text":"$\\frac{4}{5}$"},{"key":"c","text":"$\\frac{4}{3}$"},{"key":"d","text":"$\\frac{3}{5}$"}]$j$::jsonb, 'engine:PD.M3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the eccentricity of the ellipse $\dfrac{x^2}{225} + \dfrac{y^2}{81} = 1$.$j$ and x.options = $j$[{"key":"a","text":"$\\frac{5}{4}$"},{"key":"b","text":"$\\frac{4}{5}$"},{"key":"c","text":"$\\frac{4}{3}$"},{"key":"d","text":"$\\frac{3}{5}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$c = √(225 − 81) = 12.
e = c/a = $\frac{4}{5}$.

Why not the others:
- **A:** e < 1 for an ellipse.
- **C:** Divide by a, the semi-major axis.
- **D:** e = c/a.

> Ellipse: c² = a² − b², e = c/a, PF₁ + PF₂ = 2a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P is on the ellipse $\dfrac{x^2}{100} + \dfrac{y^2}{64} = 1$ with foci F₁, F₂. Find the perimeter of triangle PF₁F₂.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"26"},{"key":"b","text":"32"},{"key":"c","text":"40"},{"key":"d","text":"20"}]$j$::jsonb, 'engine:PD.M3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$P is on the ellipse $\dfrac{x^2}{100} + \dfrac{y^2}{64} = 1$ with foci F₁, F₂. Find the perimeter of triangle PF₁F₂.$j$ and x.options = $j$[{"key":"a","text":"26"},{"key":"b","text":"32"},{"key":"c","text":"40"},{"key":"d","text":"20"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$PF₁ + PF₂ = 2a = 20; F₁F₂ = 2c = 12.
Perimeter = 32.

Why not the others:
- **A:** F₁F₂ = 2c = 12.
- **C:** PF₁ + PF₂ = 2a, plus F₁F₂ = 2c.
- **D:** Add F₁F₂ = 2c too.

> Ellipse: c² = a² − b², e = c/a, PF₁ + PF₂ = 2a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For the ellipse $\dfrac{x^2}{100} + \dfrac{y^2}{64} = 1$, find the focal distance 2c.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"20"},{"key":"c","text":"12"},{"key":"d","text":"36"}]$j$::jsonb, 'engine:PD.M3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For the ellipse $\dfrac{x^2}{100} + \dfrac{y^2}{64} = 1$, find the focal distance 2c.$j$ and x.options = $j$[{"key":"a","text":"6"},{"key":"b","text":"20"},{"key":"c","text":"12"},{"key":"d","text":"36"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$c² = a² − b² = 100 − 64 = 36.
c = 6, 2c = 12.

Why not the others:
- **A:** The question asks for 2c.
- **B:** 2a is the major axis.
- **D:** Ellipse: c² = a² − b².

> Ellipse: c² = a² − b², e = c/a, PF₁ + PF₂ = 2a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the eccentricity of the ellipse $\dfrac{x^2}{25} + \dfrac{y^2}{9} = 1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\frac{4}{3}$"},{"key":"b","text":"$\\frac{5}{4}$"},{"key":"c","text":"$\\frac{3}{5}$"},{"key":"d","text":"$\\frac{4}{5}$"}]$j$::jsonb, 'engine:PD.M3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the eccentricity of the ellipse $\dfrac{x^2}{25} + \dfrac{y^2}{9} = 1$.$j$ and x.options = $j$[{"key":"a","text":"$\\frac{4}{3}$"},{"key":"b","text":"$\\frac{5}{4}$"},{"key":"c","text":"$\\frac{3}{5}$"},{"key":"d","text":"$\\frac{4}{5}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$c = √(25 − 9) = 4.
e = c/a = $\frac{4}{5}$.

Why not the others:
- **A:** Divide by a, the semi-major axis.
- **B:** e < 1 for an ellipse.
- **C:** e = c/a.

> Ellipse: c² = a² − b², e = c/a, PF₁ + PF₂ = 2a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the eccentricity of the ellipse $\dfrac{x^2}{225} + \dfrac{y^2}{144} = 1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\frac{3}{5}$"},{"key":"b","text":"$\\frac{5}{3}$"},{"key":"c","text":"$\\frac{3}{4}$"},{"key":"d","text":"$\\frac{4}{5}$"}]$j$::jsonb, 'engine:PD.M3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the eccentricity of the ellipse $\dfrac{x^2}{225} + \dfrac{y^2}{144} = 1$.$j$ and x.options = $j$[{"key":"a","text":"$\\frac{3}{5}$"},{"key":"b","text":"$\\frac{5}{3}$"},{"key":"c","text":"$\\frac{3}{4}$"},{"key":"d","text":"$\\frac{4}{5}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$c = √(225 − 144) = 9.
e = c/a = $\frac{3}{5}$.

Why not the others:
- **B:** e < 1 for an ellipse.
- **C:** Divide by a, the semi-major axis.
- **D:** e = c/a.

> Ellipse: c² = a² − b², e = c/a, PF₁ + PF₂ = 2a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the eccentricity of the ellipse $\dfrac{x^2}{100} + \dfrac{y^2}{36} = 1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\frac{4}{3}$"},{"key":"b","text":"$\\frac{4}{5}$"},{"key":"c","text":"$\\frac{5}{4}$"},{"key":"d","text":"$\\frac{3}{5}$"}]$j$::jsonb, 'engine:PD.M3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the eccentricity of the ellipse $\dfrac{x^2}{100} + \dfrac{y^2}{36} = 1$.$j$ and x.options = $j$[{"key":"a","text":"$\\frac{4}{3}$"},{"key":"b","text":"$\\frac{4}{5}$"},{"key":"c","text":"$\\frac{5}{4}$"},{"key":"d","text":"$\\frac{3}{5}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$c = √(100 − 36) = 8.
e = c/a = $\frac{4}{5}$.

Why not the others:
- **A:** Divide by a, the semi-major axis.
- **C:** e < 1 for an ellipse.
- **D:** e = c/a.

> Ellipse: c² = a² − b², e = c/a, PF₁ + PF₂ = 2a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P is on the ellipse $\dfrac{x^2}{225} + \dfrac{y^2}{144} = 1$ with foci F₁, F₂. Find the perimeter of triangle PF₁F₂.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"60"},{"key":"b","text":"30"},{"key":"c","text":"48"},{"key":"d","text":"39"}]$j$::jsonb, 'engine:PD.M3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$P is on the ellipse $\dfrac{x^2}{225} + \dfrac{y^2}{144} = 1$ with foci F₁, F₂. Find the perimeter of triangle PF₁F₂.$j$ and x.options = $j$[{"key":"a","text":"60"},{"key":"b","text":"30"},{"key":"c","text":"48"},{"key":"d","text":"39"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$PF₁ + PF₂ = 2a = 30; F₁F₂ = 2c = 18.
Perimeter = 48.

Why not the others:
- **A:** PF₁ + PF₂ = 2a, plus F₁F₂ = 2c.
- **B:** Add F₁F₂ = 2c too.
- **D:** F₁F₂ = 2c = 18.

> Ellipse: c² = a² − b², e = c/a, PF₁ + PF₂ = 2a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For the ellipse $\dfrac{x^2}{225} + \dfrac{y^2}{81} = 1$, find the focal distance 2c.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"48"},{"key":"b","text":"24"},{"key":"c","text":"12"},{"key":"d","text":"30"}]$j$::jsonb, 'engine:PD.M3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For the ellipse $\dfrac{x^2}{225} + \dfrac{y^2}{81} = 1$, find the focal distance 2c.$j$ and x.options = $j$[{"key":"a","text":"48"},{"key":"b","text":"24"},{"key":"c","text":"12"},{"key":"d","text":"30"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$c² = a² − b² = 225 − 81 = 144.
c = 12, 2c = 24.

Why not the others:
- **A:** Ellipse: c² = a² − b².
- **C:** The question asks for 2c.
- **D:** 2a is the major axis.

> Ellipse: c² = a² − b², e = c/a, PF₁ + PF₂ = 2a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For the ellipse $\dfrac{x^2}{100} + \dfrac{y^2}{36} = 1$, find the focal distance 2c.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"32"},{"key":"b","text":"8"},{"key":"c","text":"16"},{"key":"d","text":"20"}]$j$::jsonb, 'engine:PD.M3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For the ellipse $\dfrac{x^2}{100} + \dfrac{y^2}{36} = 1$, find the focal distance 2c.$j$ and x.options = $j$[{"key":"a","text":"32"},{"key":"b","text":"8"},{"key":"c","text":"16"},{"key":"d","text":"20"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$c² = a² − b² = 100 − 36 = 64.
c = 8, 2c = 16.

Why not the others:
- **A:** Ellipse: c² = a² − b².
- **B:** The question asks for 2c.
- **D:** 2a is the major axis.

> Ellipse: c² = a² − b², e = c/a, PF₁ + PF₂ = 2a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the eccentricity of the ellipse $\dfrac{x^2}{100} + \dfrac{y^2}{64} = 1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\frac{4}{5}$"},{"key":"b","text":"$\\frac{5}{3}$"},{"key":"c","text":"$\\frac{3}{5}$"},{"key":"d","text":"$\\frac{3}{4}$"}]$j$::jsonb, 'engine:PD.M3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the eccentricity of the ellipse $\dfrac{x^2}{100} + \dfrac{y^2}{64} = 1$.$j$ and x.options = $j$[{"key":"a","text":"$\\frac{4}{5}$"},{"key":"b","text":"$\\frac{5}{3}$"},{"key":"c","text":"$\\frac{3}{5}$"},{"key":"d","text":"$\\frac{3}{4}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$c = √(100 − 64) = 6.
e = c/a = $\frac{3}{5}$.

Why not the others:
- **A:** e = c/a.
- **B:** e < 1 for an ellipse.
- **D:** Divide by a, the semi-major axis.

> Ellipse: c² = a² − b², e = c/a, PF₁ + PF₂ = 2a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For the ellipse $\dfrac{x^2}{25} + \dfrac{y^2}{9} = 1$, find the focal distance 2c.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"8"},{"key":"c","text":"10"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:PD.M3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For the ellipse $\dfrac{x^2}{25} + \dfrac{y^2}{9} = 1$, find the focal distance 2c.$j$ and x.options = $j$[{"key":"a","text":"4"},{"key":"b","text":"8"},{"key":"c","text":"10"},{"key":"d","text":"16"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$c² = a² − b² = 25 − 9 = 16.
c = 4, 2c = 8.

Why not the others:
- **A:** The question asks for 2c.
- **C:** 2a is the major axis.
- **D:** Ellipse: c² = a² − b².

> Ellipse: c² = a² − b², e = c/a, PF₁ + PF₂ = 2a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P is on the ellipse $\dfrac{x^2}{225} + \dfrac{y^2}{81} = 1$ with foci F₁, F₂. Find the perimeter of triangle PF₁F₂.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"60"},{"key":"b","text":"42"},{"key":"c","text":"54"},{"key":"d","text":"30"}]$j$::jsonb, 'engine:PD.M3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$P is on the ellipse $\dfrac{x^2}{225} + \dfrac{y^2}{81} = 1$ with foci F₁, F₂. Find the perimeter of triangle PF₁F₂.$j$ and x.options = $j$[{"key":"a","text":"60"},{"key":"b","text":"42"},{"key":"c","text":"54"},{"key":"d","text":"30"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$PF₁ + PF₂ = 2a = 30; F₁F₂ = 2c = 24.
Perimeter = 54.

Why not the others:
- **A:** PF₁ + PF₂ = 2a, plus F₁F₂ = 2c.
- **B:** F₁F₂ = 2c = 24.
- **D:** Add F₁F₂ = 2c too.

> Ellipse: c² = a² − b², e = c/a, PF₁ + PF₂ = 2a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the eccentricity of the ellipse $\dfrac{x^2}{25} + \dfrac{y^2}{16} = 1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\frac{4}{5}$"},{"key":"b","text":"$\\frac{3}{4}$"},{"key":"c","text":"$\\frac{3}{5}$"},{"key":"d","text":"$\\frac{5}{3}$"}]$j$::jsonb, 'engine:PD.M3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the eccentricity of the ellipse $\dfrac{x^2}{25} + \dfrac{y^2}{16} = 1$.$j$ and x.options = $j$[{"key":"a","text":"$\\frac{4}{5}$"},{"key":"b","text":"$\\frac{3}{4}$"},{"key":"c","text":"$\\frac{3}{5}$"},{"key":"d","text":"$\\frac{5}{3}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$c = √(25 − 16) = 3.
e = c/a = $\frac{3}{5}$.

Why not the others:
- **A:** e = c/a.
- **B:** Divide by a, the semi-major axis.
- **D:** e < 1 for an ellipse.

> Ellipse: c² = a² − b², e = c/a, PF₁ + PF₂ = 2a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P is on the ellipse $\dfrac{x^2}{25} + \dfrac{y^2}{16} = 1$ with foci F₁, F₂. Find the perimeter of triangle PF₁F₂.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"13"},{"key":"b","text":"10"},{"key":"c","text":"20"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:PD.M3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$P is on the ellipse $\dfrac{x^2}{25} + \dfrac{y^2}{16} = 1$ with foci F₁, F₂. Find the perimeter of triangle PF₁F₂.$j$ and x.options = $j$[{"key":"a","text":"13"},{"key":"b","text":"10"},{"key":"c","text":"20"},{"key":"d","text":"16"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$PF₁ + PF₂ = 2a = 10; F₁F₂ = 2c = 6.
Perimeter = 16.

Why not the others:
- **A:** F₁F₂ = 2c = 6.
- **B:** Add F₁F₂ = 2c too.
- **C:** PF₁ + PF₂ = 2a, plus F₁F₂ = 2c.

> Ellipse: c² = a² − b², e = c/a, PF₁ + PF₂ = 2a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P is on the ellipse $\dfrac{x^2}{25} + \dfrac{y^2}{9} = 1$ with foci F₁, F₂. Find the perimeter of triangle PF₁F₂.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"18"},{"key":"b","text":"14"},{"key":"c","text":"10"},{"key":"d","text":"20"}]$j$::jsonb, 'engine:PD.M3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$P is on the ellipse $\dfrac{x^2}{25} + \dfrac{y^2}{9} = 1$ with foci F₁, F₂. Find the perimeter of triangle PF₁F₂.$j$ and x.options = $j$[{"key":"a","text":"18"},{"key":"b","text":"14"},{"key":"c","text":"10"},{"key":"d","text":"20"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$PF₁ + PF₂ = 2a = 10; F₁F₂ = 2c = 8.
Perimeter = 18.

Why not the others:
- **B:** F₁F₂ = 2c = 8.
- **C:** Add F₁F₂ = 2c too.
- **D:** PF₁ + PF₂ = 2a, plus F₁F₂ = 2c.

> Ellipse: c² = a² − b², e = c/a, PF₁ + PF₂ = 2a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P is on the ellipse $\dfrac{x^2}{100} + \dfrac{y^2}{36} = 1$ with foci F₁, F₂. Find the perimeter of triangle PF₁F₂.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"40"},{"key":"b","text":"20"},{"key":"c","text":"36"},{"key":"d","text":"28"}]$j$::jsonb, 'engine:PD.M3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$P is on the ellipse $\dfrac{x^2}{100} + \dfrac{y^2}{36} = 1$ with foci F₁, F₂. Find the perimeter of triangle PF₁F₂.$j$ and x.options = $j$[{"key":"a","text":"40"},{"key":"b","text":"20"},{"key":"c","text":"36"},{"key":"d","text":"28"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$PF₁ + PF₂ = 2a = 20; F₁F₂ = 2c = 16.
Perimeter = 36.

Why not the others:
- **A:** PF₁ + PF₂ = 2a, plus F₁F₂ = 2c.
- **B:** Add F₁F₂ = 2c too.
- **D:** F₁F₂ = 2c = 16.

> Ellipse: c² = a² − b², e = c/a, PF₁ + PF₂ = 2a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For the ellipse $\dfrac{x^2}{225} + \dfrac{y^2}{144} = 1$, find the focal distance 2c.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"18"},{"key":"b","text":"9"},{"key":"c","text":"30"},{"key":"d","text":"54"}]$j$::jsonb, 'engine:PD.M3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For the ellipse $\dfrac{x^2}{225} + \dfrac{y^2}{144} = 1$, find the focal distance 2c.$j$ and x.options = $j$[{"key":"a","text":"18"},{"key":"b","text":"9"},{"key":"c","text":"30"},{"key":"d","text":"54"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$c² = a² − b² = 225 − 144 = 81.
c = 9, 2c = 18.

Why not the others:
- **B:** The question asks for 2c.
- **C:** 2a is the major axis.
- **D:** Ellipse: c² = a² − b².

> Ellipse: c² = a² − b², e = c/a, PF₁ + PF₂ = 2a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For the ellipse $\dfrac{x^2}{25} + \dfrac{y^2}{16} = 1$, find the focal distance 2c.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"18"},{"key":"c","text":"6"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:PD.M3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For the ellipse $\dfrac{x^2}{25} + \dfrac{y^2}{16} = 1$, find the focal distance 2c.$j$ and x.options = $j$[{"key":"a","text":"3"},{"key":"b","text":"18"},{"key":"c","text":"6"},{"key":"d","text":"10"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$c² = a² − b² = 25 − 16 = 9.
c = 3, 2c = 6.

Why not the others:
- **A:** The question asks for 2c.
- **B:** Ellipse: c² = a² − b².
- **D:** 2a is the major axis.

> Ellipse: c² = a² − b², e = c/a, PF₁ + PF₂ = 2a.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M3.4.t002', pg_temp.tid('csca_math', 3, 4), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"PD.M3.4.t002","topic":"M3.4","level":2,"contexts":[{"a":3,"b":4,"c":5},{"a":4,"b":3,"c":5},{"a":5,"b":12,"c":13},{"a":12,"b":5,"c":13},{"a":6,"b":8,"c":10},{"a":8,"b":6,"c":10}],"variants":[{"stems":["Find the asymptotes of the hyperbola $\\dfrac{x^2}{{=a*a}} - \\dfrac{y^2}{{=b*b}} = 1$."],"answer_text":"$y = \\pm\\dfrac{{b}}{{a}}x$","distractors":[{"text":"$y = \\pm\\dfrac{{a}}{{b}}x$","why":"x²/a² − y²/b² = 1 → y = ±(b/a)x."},{"text":"$y = \\pm\\dfrac{{c}}{{a}}x$","why":"Asymptote slope is b/a, not c/a."},{"text":"$y = \\pm\\dfrac{{=b*b}}{{=a*a}}x$","why":"Take square roots."}],"solution":["Set the right side to 0: x²/{=a*a} = y²/{=b*b}.","y = ±({b}/{a})x."]},{"stems":["Find the eccentricity of the hyperbola $\\dfrac{x^2}{{=a*a}} - \\dfrac{y^2}{{=b*b}} = 1$."],"answer":"c/a","format":"frac","distractors":[{"expr":"a/c","why":"Hyperbola e > 1."},{"expr":"b/c","why":"e = c/a, with c² = a² + b²."},{"expr":"b/a","why":"e = c/a with c² = a² + b²."}],"solution":["c² = a² + b² = {=c*c} → c = {c}.","e = {=c/a|frac}."]}],"concept":["Hyperbola: c² = a² + b², e = c/a > 1, asymptotes y = ±(b/a)x."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M3.6.t002', pg_temp.tid('csca_math', 3, 6), 'template', 1, 'csca', 'en', $j${"kind":"template","id":"PD.M3.6.t002","topic":"M3.6","level":1,"vars":{"a1":{"int":[-4,4]},"a2":{"int":[-4,4]},"b1":{"int":[-4,4]},"b2":{"int":[-4,4]}},"constraints":["a1*b1+a2*b2 != 0","a1 != 0 || a2 != 0","b1 != 0 || b2 != 0"],"variants":[{"stems":["Given $\\vec a = ({a1}, {a2})$, $\\vec b = ({b1}, {b2})$, find $\\vec a \\cdot \\vec b$."],"answer":"a1*b1+a2*b2","format":"int","distractors":[{"expr":"a1*b2+a2*b1","why":"Multiply matching components: x·x + y·y."},{"expr":"a1*b1-a2*b2","why":"Both products are ADDED."},{"expr":"(a1+b1)*(a2+b2)","why":"a·b = x₁x₂ + y₁y₂."}],"solution":["a·b = x₁x₂ + y₁y₂.","= ({a1})({b1}) + ({a2})({b2}) = {=a1*b1+a2*b2}."]},{"stems":["Given $\\vec a = ({a1}, {a2})$, $\\vec b = ({b1}, {b2})$, find $2\\vec a - \\vec b$."],"answer_text":"({=2*a1-b1}, {=2*a2-b2})","distractors":[{"text":"({=2*a1+b1}, {=2*a2+b2})","why":"Subtract b."},{"text":"({=a1-b1}, {=a2-b2})","why":"Double a first."},{"text":"({=2*a1-2*b1}, {=2*a2-2*b2})","why":"Only a is doubled."}],"solution":["2a = ({=2*a1}, {=2*a2}).","2a − b = ({=2*a1-b1}, {=2*a2-b2})."]}],"concept":["Component-wise arithmetic; a·b = x₁x₂ + y₁y₂."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Given $\vec a = (-1, -1)$, $\vec b = (-1, 3)$, find $\vec a \cdot \vec b$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−2"},{"key":"b","text":"−4"},{"key":"c","text":"4"},{"key":"d","text":"−1"}]$j$::jsonb, 'engine:PD.M3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Given $\vec a = (-1, -1)$, $\vec b = (-1, 3)$, find $\vec a \cdot \vec b$.$j$ and x.options = $j$[{"key":"a","text":"−2"},{"key":"b","text":"−4"},{"key":"c","text":"4"},{"key":"d","text":"−1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a·b = x₁x₂ + y₁y₂.
= (−1)(−1) + (−1)(3) = −2.

Why not the others:
- **B:** a·b = x₁x₂ + y₁y₂.
- **C:** Both products are ADDED.
- **D:** A common slip value — recheck each step.

> Component-wise arithmetic; a·b = x₁x₂ + y₁y₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Given $\vec a = (-1, -3)$, $\vec b = (-1, 4)$, find $\vec a \cdot \vec b$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−11"},{"key":"b","text":"13"},{"key":"c","text":"−1"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:PD.M3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Given $\vec a = (-1, -3)$, $\vec b = (-1, 4)$, find $\vec a \cdot \vec b$.$j$ and x.options = $j$[{"key":"a","text":"−11"},{"key":"b","text":"13"},{"key":"c","text":"−1"},{"key":"d","text":"−2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a·b = x₁x₂ + y₁y₂.
= (−1)(−1) + (−3)(4) = −11.

Why not the others:
- **B:** Both products are ADDED.
- **C:** Multiply matching components: x·x + y·y.
- **D:** a·b = x₁x₂ + y₁y₂.

> Component-wise arithmetic; a·b = x₁x₂ + y₁y₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Given $\vec a = (-4, -2)$, $\vec b = (0, 1)$, find $\vec a \cdot \vec b$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−4"},{"key":"b","text":"2"},{"key":"c","text":"4"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:PD.M3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Given $\vec a = (-4, -2)$, $\vec b = (0, 1)$, find $\vec a \cdot \vec b$.$j$ and x.options = $j$[{"key":"a","text":"−4"},{"key":"b","text":"2"},{"key":"c","text":"4"},{"key":"d","text":"−2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a·b = x₁x₂ + y₁y₂.
= (−4)(0) + (−2)(1) = −2.

Why not the others:
- **A:** Multiply matching components: x·x + y·y.
- **B:** Both products are ADDED.
- **C:** a·b = x₁x₂ + y₁y₂.

> Component-wise arithmetic; a·b = x₁x₂ + y₁y₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Given $\vec a = (-2, 0)$, $\vec b = (-3, 1)$, find $2\vec a - \vec b$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"(1, −1)"},{"key":"b","text":"(−1, −1)"},{"key":"c","text":"(−7, 1)"},{"key":"d","text":"(2, −2)"}]$j$::jsonb, 'engine:PD.M3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Given $\vec a = (-2, 0)$, $\vec b = (-3, 1)$, find $2\vec a - \vec b$.$j$ and x.options = $j$[{"key":"a","text":"(1, −1)"},{"key":"b","text":"(−1, −1)"},{"key":"c","text":"(−7, 1)"},{"key":"d","text":"(2, −2)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$2a = (−4, 0).
2a − b = (−1, −1).

Why not the others:
- **A:** Double a first.
- **C:** Subtract b.
- **D:** Only a is doubled.

> Component-wise arithmetic; a·b = x₁x₂ + y₁y₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Given $\vec a = (2, -1)$, $\vec b = (2, -3)$, find $\vec a \cdot \vec b$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"7"},{"key":"b","text":"1"},{"key":"c","text":"−16"},{"key":"d","text":"−8"}]$j$::jsonb, 'engine:PD.M3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Given $\vec a = (2, -1)$, $\vec b = (2, -3)$, find $\vec a \cdot \vec b$.$j$ and x.options = $j$[{"key":"a","text":"7"},{"key":"b","text":"1"},{"key":"c","text":"−16"},{"key":"d","text":"−8"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a·b = x₁x₂ + y₁y₂.
= (2)(2) + (−1)(−3) = 7.

Why not the others:
- **B:** Both products are ADDED.
- **C:** a·b = x₁x₂ + y₁y₂.
- **D:** Multiply matching components: x·x + y·y.

> Component-wise arithmetic; a·b = x₁x₂ + y₁y₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Given $\vec a = (4, 3)$, $\vec b = (0, -4)$, find $2\vec a - \vec b$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"(8, 14)"},{"key":"b","text":"(8, 10)"},{"key":"c","text":"(4, 7)"},{"key":"d","text":"(8, 2)"}]$j$::jsonb, 'engine:PD.M3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Given $\vec a = (4, 3)$, $\vec b = (0, -4)$, find $2\vec a - \vec b$.$j$ and x.options = $j$[{"key":"a","text":"(8, 14)"},{"key":"b","text":"(8, 10)"},{"key":"c","text":"(4, 7)"},{"key":"d","text":"(8, 2)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$2a = (8, 6).
2a − b = (8, 10).

Why not the others:
- **A:** Only a is doubled.
- **C:** Double a first.
- **D:** Subtract b.

> Component-wise arithmetic; a·b = x₁x₂ + y₁y₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Given $\vec a = (1, 4)$, $\vec b = (0, 1)$, find $2\vec a - \vec b$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"(2, 9)"},{"key":"b","text":"(2, 7)"},{"key":"c","text":"(2, 6)"},{"key":"d","text":"(1, 3)"}]$j$::jsonb, 'engine:PD.M3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Given $\vec a = (1, 4)$, $\vec b = (0, 1)$, find $2\vec a - \vec b$.$j$ and x.options = $j$[{"key":"a","text":"(2, 9)"},{"key":"b","text":"(2, 7)"},{"key":"c","text":"(2, 6)"},{"key":"d","text":"(1, 3)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$2a = (2, 8).
2a − b = (2, 7).

Why not the others:
- **A:** Subtract b.
- **C:** Only a is doubled.
- **D:** Double a first.

> Component-wise arithmetic; a·b = x₁x₂ + y₁y₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Given $\vec a = (4, 3)$, $\vec b = (3, 1)$, find $\vec a \cdot \vec b$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"13"},{"key":"b","text":"9"},{"key":"c","text":"15"},{"key":"d","text":"28"}]$j$::jsonb, 'engine:PD.M3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Given $\vec a = (4, 3)$, $\vec b = (3, 1)$, find $\vec a \cdot \vec b$.$j$ and x.options = $j$[{"key":"a","text":"13"},{"key":"b","text":"9"},{"key":"c","text":"15"},{"key":"d","text":"28"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$a·b = x₁x₂ + y₁y₂.
= (4)(3) + (3)(1) = 15.

Why not the others:
- **A:** Multiply matching components: x·x + y·y.
- **B:** Both products are ADDED.
- **D:** a·b = x₁x₂ + y₁y₂.

> Component-wise arithmetic; a·b = x₁x₂ + y₁y₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Given $\vec a = (1, -3)$, $\vec b = (3, 3)$, find $2\vec a - \vec b$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"(−2, −6)"},{"key":"b","text":"(−4, −12)"},{"key":"c","text":"(5, −3)"},{"key":"d","text":"(−1, −9)"}]$j$::jsonb, 'engine:PD.M3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Given $\vec a = (1, -3)$, $\vec b = (3, 3)$, find $2\vec a - \vec b$.$j$ and x.options = $j$[{"key":"a","text":"(−2, −6)"},{"key":"b","text":"(−4, −12)"},{"key":"c","text":"(5, −3)"},{"key":"d","text":"(−1, −9)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$2a = (2, −6).
2a − b = (−1, −9).

Why not the others:
- **A:** Double a first.
- **B:** Only a is doubled.
- **C:** Subtract b.

> Component-wise arithmetic; a·b = x₁x₂ + y₁y₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Given $\vec a = (3, 4)$, $\vec b = (4, 0)$, find $\vec a \cdot \vec b$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"12"},{"key":"b","text":"28"},{"key":"c","text":"16"},{"key":"d","text":"24"}]$j$::jsonb, 'engine:PD.M3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Given $\vec a = (3, 4)$, $\vec b = (4, 0)$, find $\vec a \cdot \vec b$.$j$ and x.options = $j$[{"key":"a","text":"12"},{"key":"b","text":"28"},{"key":"c","text":"16"},{"key":"d","text":"24"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a·b = x₁x₂ + y₁y₂.
= (3)(4) + (4)(0) = 12.

Why not the others:
- **B:** a·b = x₁x₂ + y₁y₂.
- **C:** Multiply matching components: x·x + y·y.
- **D:** A common slip value — recheck each step.

> Component-wise arithmetic; a·b = x₁x₂ + y₁y₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Given $\vec a = (1, -2)$, $\vec b = (2, 3)$, find $2\vec a - \vec b$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"(−1, −5)"},{"key":"b","text":"(4, −1)"},{"key":"c","text":"(−2, −10)"},{"key":"d","text":"(0, −7)"}]$j$::jsonb, 'engine:PD.M3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Given $\vec a = (1, -2)$, $\vec b = (2, 3)$, find $2\vec a - \vec b$.$j$ and x.options = $j$[{"key":"a","text":"(−1, −5)"},{"key":"b","text":"(4, −1)"},{"key":"c","text":"(−2, −10)"},{"key":"d","text":"(0, −7)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$2a = (2, −4).
2a − b = (0, −7).

Why not the others:
- **A:** Double a first.
- **B:** Subtract b.
- **C:** Only a is doubled.

> Component-wise arithmetic; a·b = x₁x₂ + y₁y₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Given $\vec a = (3, 2)$, $\vec b = (-4, 0)$, find $2\vec a - \vec b$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"(7, 2)"},{"key":"b","text":"(10, 4)"},{"key":"c","text":"(2, 4)"},{"key":"d","text":"(14, 4)"}]$j$::jsonb, 'engine:PD.M3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Given $\vec a = (3, 2)$, $\vec b = (-4, 0)$, find $2\vec a - \vec b$.$j$ and x.options = $j$[{"key":"a","text":"(7, 2)"},{"key":"b","text":"(10, 4)"},{"key":"c","text":"(2, 4)"},{"key":"d","text":"(14, 4)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$2a = (6, 4).
2a − b = (10, 4).

Why not the others:
- **A:** Double a first.
- **C:** Subtract b.
- **D:** Only a is doubled.

> Component-wise arithmetic; a·b = x₁x₂ + y₁y₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Given $\vec a = (0, -3)$, $\vec b = (-2, 1)$, find $2\vec a - \vec b$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"(2, −7)"},{"key":"b","text":"(2, −4)"},{"key":"c","text":"(4, −8)"},{"key":"d","text":"(−2, −5)"}]$j$::jsonb, 'engine:PD.M3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Given $\vec a = (0, -3)$, $\vec b = (-2, 1)$, find $2\vec a - \vec b$.$j$ and x.options = $j$[{"key":"a","text":"(2, −7)"},{"key":"b","text":"(2, −4)"},{"key":"c","text":"(4, −8)"},{"key":"d","text":"(−2, −5)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$2a = (0, −6).
2a − b = (2, −7).

Why not the others:
- **B:** Double a first.
- **C:** Only a is doubled.
- **D:** Subtract b.

> Component-wise arithmetic; a·b = x₁x₂ + y₁y₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Given $\vec a = (-3, 3)$, $\vec b = (-2, 4)$, find $2\vec a - \vec b$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"(−4, 2)"},{"key":"b","text":"(−8, 10)"},{"key":"c","text":"(−1, −1)"},{"key":"d","text":"(−2, −2)"}]$j$::jsonb, 'engine:PD.M3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Given $\vec a = (-3, 3)$, $\vec b = (-2, 4)$, find $2\vec a - \vec b$.$j$ and x.options = $j$[{"key":"a","text":"(−4, 2)"},{"key":"b","text":"(−8, 10)"},{"key":"c","text":"(−1, −1)"},{"key":"d","text":"(−2, −2)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$2a = (−6, 6).
2a − b = (−4, 2).

Why not the others:
- **B:** Subtract b.
- **C:** Double a first.
- **D:** Only a is doubled.

> Component-wise arithmetic; a·b = x₁x₂ + y₁y₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Given $\vec a = (2, 0)$, $\vec b = (3, -2)$, find $\vec a \cdot \vec b$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"6"},{"key":"b","text":"12"},{"key":"c","text":"−10"},{"key":"d","text":"−4"}]$j$::jsonb, 'engine:PD.M3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Given $\vec a = (2, 0)$, $\vec b = (3, -2)$, find $\vec a \cdot \vec b$.$j$ and x.options = $j$[{"key":"a","text":"6"},{"key":"b","text":"12"},{"key":"c","text":"−10"},{"key":"d","text":"−4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a·b = x₁x₂ + y₁y₂.
= (2)(3) + (0)(−2) = 6.

Why not the others:
- **B:** A common slip value — recheck each step.
- **C:** a·b = x₁x₂ + y₁y₂.
- **D:** Multiply matching components: x·x + y·y.

> Component-wise arithmetic; a·b = x₁x₂ + y₁y₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Given $\vec a = (0, -2)$, $\vec b = (1, -4)$, find $\vec a \cdot \vec b$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"8"},{"key":"b","text":"−8"},{"key":"c","text":"−6"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:PD.M3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Given $\vec a = (0, -2)$, $\vec b = (1, -4)$, find $\vec a \cdot \vec b$.$j$ and x.options = $j$[{"key":"a","text":"8"},{"key":"b","text":"−8"},{"key":"c","text":"−6"},{"key":"d","text":"−2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a·b = x₁x₂ + y₁y₂.
= (0)(1) + (−2)(−4) = 8.

Why not the others:
- **B:** Both products are ADDED.
- **C:** a·b = x₁x₂ + y₁y₂.
- **D:** Multiply matching components: x·x + y·y.

> Component-wise arithmetic; a·b = x₁x₂ + y₁y₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Given $\vec a = (1, 1)$, $\vec b = (0, -2)$, find $2\vec a - \vec b$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"(1, 3)"},{"key":"b","text":"(2, 4)"},{"key":"c","text":"(2, 0)"},{"key":"d","text":"(2, 6)"}]$j$::jsonb, 'engine:PD.M3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Given $\vec a = (1, 1)$, $\vec b = (0, -2)$, find $2\vec a - \vec b$.$j$ and x.options = $j$[{"key":"a","text":"(1, 3)"},{"key":"b","text":"(2, 4)"},{"key":"c","text":"(2, 0)"},{"key":"d","text":"(2, 6)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$2a = (2, 2).
2a − b = (2, 4).

Why not the others:
- **A:** Double a first.
- **C:** Subtract b.
- **D:** Only a is doubled.

> Component-wise arithmetic; a·b = x₁x₂ + y₁y₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Given $\vec a = (4, 2)$, $\vec b = (0, 2)$, find $\vec a \cdot \vec b$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−4"},{"key":"b","text":"16"},{"key":"c","text":"4"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:PD.M3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Given $\vec a = (4, 2)$, $\vec b = (0, 2)$, find $\vec a \cdot \vec b$.$j$ and x.options = $j$[{"key":"a","text":"−4"},{"key":"b","text":"16"},{"key":"c","text":"4"},{"key":"d","text":"8"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$a·b = x₁x₂ + y₁y₂.
= (4)(0) + (2)(2) = 4.

Why not the others:
- **A:** Both products are ADDED.
- **B:** a·b = x₁x₂ + y₁y₂.
- **D:** Multiply matching components: x·x + y·y.

> Component-wise arithmetic; a·b = x₁x₂ + y₁y₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Given $\vec a = (-1, 4)$, $\vec b = (2, -3)$, find $2\vec a - \vec b$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"(−3, 7)"},{"key":"b","text":"(0, 5)"},{"key":"c","text":"(−6, 14)"},{"key":"d","text":"(−4, 11)"}]$j$::jsonb, 'engine:PD.M3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Given $\vec a = (-1, 4)$, $\vec b = (2, -3)$, find $2\vec a - \vec b$.$j$ and x.options = $j$[{"key":"a","text":"(−3, 7)"},{"key":"b","text":"(0, 5)"},{"key":"c","text":"(−6, 14)"},{"key":"d","text":"(−4, 11)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$2a = (−2, 8).
2a − b = (−4, 11).

Why not the others:
- **A:** Double a first.
- **B:** Subtract b.
- **C:** Only a is doubled.

> Component-wise arithmetic; a·b = x₁x₂ + y₁y₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Given $\vec a = (-3, -4)$, $\vec b = (-2, -3)$, find $\vec a \cdot \vec b$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"17"},{"key":"b","text":"18"},{"key":"c","text":"−6"},{"key":"d","text":"35"}]$j$::jsonb, 'engine:PD.M3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Given $\vec a = (-3, -4)$, $\vec b = (-2, -3)$, find $\vec a \cdot \vec b$.$j$ and x.options = $j$[{"key":"a","text":"17"},{"key":"b","text":"18"},{"key":"c","text":"−6"},{"key":"d","text":"35"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a·b = x₁x₂ + y₁y₂.
= (−3)(−2) + (−4)(−3) = 18.

Why not the others:
- **A:** Multiply matching components: x·x + y·y.
- **C:** Both products are ADDED.
- **D:** a·b = x₁x₂ + y₁y₂.

> Component-wise arithmetic; a·b = x₁x₂ + y₁y₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Given $\vec a = (0, 2)$, $\vec b = (0, -3)$, find $\vec a \cdot \vec b$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"6"},{"key":"b","text":"−6"},{"key":"c","text":"−12"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:PD.M3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Given $\vec a = (0, 2)$, $\vec b = (0, -3)$, find $\vec a \cdot \vec b$.$j$ and x.options = $j$[{"key":"a","text":"6"},{"key":"b","text":"−6"},{"key":"c","text":"−12"},{"key":"d","text":"0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a·b = x₁x₂ + y₁y₂.
= (0)(0) + (2)(−3) = −6.

Why not the others:
- **A:** Both products are ADDED.
- **C:** A common slip value — recheck each step.
- **D:** Multiply matching components: x·x + y·y.

> Component-wise arithmetic; a·b = x₁x₂ + y₁y₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Given $\vec a = (-1, -2)$, $\vec b = (-4, -2)$, find $\vec a \cdot \vec b$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"8"},{"key":"b","text":"0"},{"key":"c","text":"20"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:PD.M3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Given $\vec a = (-1, -2)$, $\vec b = (-4, -2)$, find $\vec a \cdot \vec b$.$j$ and x.options = $j$[{"key":"a","text":"8"},{"key":"b","text":"0"},{"key":"c","text":"20"},{"key":"d","text":"10"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a·b = x₁x₂ + y₁y₂.
= (−1)(−4) + (−2)(−2) = 8.

Why not the others:
- **B:** Both products are ADDED.
- **C:** a·b = x₁x₂ + y₁y₂.
- **D:** Multiply matching components: x·x + y·y.

> Component-wise arithmetic; a·b = x₁x₂ + y₁y₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Given $\vec a = (-3, -1)$, $\vec b = (-1, -3)$, find $\vec a \cdot \vec b$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"10"},{"key":"b","text":"6"},{"key":"c","text":"0"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:PD.M3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Given $\vec a = (-3, -1)$, $\vec b = (-1, -3)$, find $\vec a \cdot \vec b$.$j$ and x.options = $j$[{"key":"a","text":"10"},{"key":"b","text":"6"},{"key":"c","text":"0"},{"key":"d","text":"16"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a·b = x₁x₂ + y₁y₂.
= (−3)(−1) + (−1)(−3) = 6.

Why not the others:
- **A:** Multiply matching components: x·x + y·y.
- **C:** Both products are ADDED.
- **D:** a·b = x₁x₂ + y₁y₂.

> Component-wise arithmetic; a·b = x₁x₂ + y₁y₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Given $\vec a = (3, -2)$, $\vec b = (-1, 1)$, find $2\vec a - \vec b$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"(7, −5)"},{"key":"b","text":"(4, −3)"},{"key":"c","text":"(8, −6)"},{"key":"d","text":"(5, −3)"}]$j$::jsonb, 'engine:PD.M3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Given $\vec a = (3, -2)$, $\vec b = (-1, 1)$, find $2\vec a - \vec b$.$j$ and x.options = $j$[{"key":"a","text":"(7, −5)"},{"key":"b","text":"(4, −3)"},{"key":"c","text":"(8, −6)"},{"key":"d","text":"(5, −3)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$2a = (6, −4).
2a − b = (7, −5).

Why not the others:
- **B:** Double a first.
- **C:** Only a is doubled.
- **D:** Subtract b.

> Component-wise arithmetic; a·b = x₁x₂ + y₁y₂.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M3.6.t003', pg_temp.tid('csca_math', 3, 6), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"PD.M3.6.t003","topic":"M3.6","level":2,"vars":{"a1":{"int":[1,4]},"a2":{"int":[-4,4]},"b1":{"int":[-4,4]}},"constraints":["a2 != 0","b1 != 0"],"variants":[{"stems":["$\\vec a = ({a1}, {a2})$ and $\\vec b = ({b1}, m)$ are perpendicular. Find m."],"answer":"-a1*b1/a2","format":"frac","distractors":[{"expr":"a1*b1/a2","why":"a·b = 0 → {a1}·{b1} + {a2}m = 0."},{"expr":"a2*b1/a1","why":"That is the parallel condition."},{"expr":"-a2*b1/a1","why":"Solve {=a1*b1} + {a2}m = 0."}],"solution":["⊥ ⇔ a·b = 0: {=a1*b1} + {a2}m = 0.","m = {=-a1*b1/a2|frac}."]},{"stems":["$\\vec a = ({a1}, {a2})$ and $\\vec b = ({b1}, m)$ are parallel. Find m."],"answer":"a2*b1/a1","format":"frac","distractors":[{"expr":"-a1*b1/a2","why":"That is the perpendicular condition."},{"expr":"-a2*b1/a1","why":"x₁y₂ − x₂y₁ = 0 → {a1}m − {a2}·{b1} = 0."},{"expr":"a1*b1/a2","why":"Cross-multiply: {a1}m = {=a2*b1}."}],"solution":["∥ ⇔ x₁y₂ = x₂y₁: {a1}m = {a2}·{b1}.","m = {=a2*b1/a1|frac}."]}],"concept":["⊥: x₁x₂ + y₁y₂ = 0; ∥: x₁y₂ − x₂y₁ = 0."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M3.7.t002', pg_temp.tid('csca_math', 3, 7), 'template', 1, 'csca', 'en', $j${"kind":"template","id":"PD.M3.7.t002","topic":"M3.7","level":1,"vars":{"a":{"int":[-4,4]},"b":{"int":[-4,4]},"c":{"int":[-3,3]},"d":{"int":[-3,3]}},"constraints":["b != 0","d != 0","a != 0","abs(b) != 1","abs(d) != 1","abs(a*d+b*c) > 1","c != 0","a*c != b*d"],"variants":[{"stems":["Compute $({a} {signed(b)}i)({c} {signed(d)}i)$."],"answer_text":"${=a*c-b*d} {signed(a*d+b*c)}i$","distractors":[{"text":"${=a*c+b*d} {signed(a*d+b*c)}i$","why":"i² = −1: the bd term is SUBTRACTED."},{"text":"${=a*c} {signed(b*d)}i$","why":"Expand all four products."},{"text":"${=a*c-b*d} {signed(a*d-b*c)}i$","why":"The imaginary part is ad + bc."}],"solution":["(a + bi)(c + di) = (ac − bd) + (ad + bc)i.","= {=a*c-b*d} {signed(a*d+b*c)}i."]},{"stems":["Find $|{=3*c} {signed(4*c)}i|$."],"answer":"5*abs(c)","format":"int","distractors":[{"expr":"7*abs(c)","why":"|a + bi| = √(a² + b²)."},{"expr":"25*c*c","why":"Take the square root."},{"expr":"abs(c)","why":"√(9c² + 16c²) = 5|c|."}],"solution":["|z| = √({=3*c}² + {=4*c}²).","= {=5*abs(c)}."]}],"concept":["i² = −1; |a + bi| = √(a² + b²)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find $|-9 - 12i|$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"225"},{"key":"b","text":"21"},{"key":"c","text":"15"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:PD.M3.7.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find $|-9 - 12i|$.$j$ and x.options = $j$[{"key":"a","text":"225"},{"key":"b","text":"21"},{"key":"c","text":"15"},{"key":"d","text":"3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$|z| = √(−9² + −12²).
= 15.

Why not the others:
- **A:** Take the square root.
- **B:** |a + bi| = √(a² + b²).
- **D:** √(9c² + 16c²) = 5|c|.

> i² = −1; |a + bi| = √(a² + b²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Compute $(-2 + 4i)(3 - 3i)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$6 + 18i$"},{"key":"b","text":"$-18 + 18i$"},{"key":"c","text":"$-6 - 12i$"},{"key":"d","text":"$6 - 6i$"}]$j$::jsonb, 'engine:PD.M3.7.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Compute $(-2 + 4i)(3 - 3i)$.$j$ and x.options = $j$[{"key":"a","text":"$6 + 18i$"},{"key":"b","text":"$-18 + 18i$"},{"key":"c","text":"$-6 - 12i$"},{"key":"d","text":"$6 - 6i$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$(a + bi)(c + di) = (ac − bd) + (ad + bc)i.
= 6 $+ 18$i.

Why not the others:
- **B:** i² = −1: the bd term is SUBTRACTED.
- **C:** Expand all four products.
- **D:** The imaginary part is ad + bc.

> i² = −1; |a + bi| = √(a² + b²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Compute $(-1 - 4i)(-3 - 3i)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$3 + 12i$"},{"key":"b","text":"$15 + 15i$"},{"key":"c","text":"$-9 + 15i$"},{"key":"d","text":"$-9 - 9i$"}]$j$::jsonb, 'engine:PD.M3.7.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Compute $(-1 - 4i)(-3 - 3i)$.$j$ and x.options = $j$[{"key":"a","text":"$3 + 12i$"},{"key":"b","text":"$15 + 15i$"},{"key":"c","text":"$-9 + 15i$"},{"key":"d","text":"$-9 - 9i$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$(a + bi)(c + di) = (ac − bd) + (ad + bc)i.
= −9 $+ 15$i.

Why not the others:
- **A:** Expand all four products.
- **B:** i² = −1: the bd term is SUBTRACTED.
- **D:** The imaginary part is ad + bc.

> i² = −1; |a + bi| = √(a² + b²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find $|9 + 12i|$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"21"},{"key":"b","text":"225"},{"key":"c","text":"3"},{"key":"d","text":"15"}]$j$::jsonb, 'engine:PD.M3.7.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find $|9 + 12i|$.$j$ and x.options = $j$[{"key":"a","text":"21"},{"key":"b","text":"225"},{"key":"c","text":"3"},{"key":"d","text":"15"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$|z| = √(9² + 12²).
= 15.

Why not the others:
- **A:** |a + bi| = √(a² + b²).
- **B:** Take the square root.
- **C:** √(9c² + 16c²) = 5|c|.

> i² = −1; |a + bi| = √(a² + b²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Compute $(1 + 4i)(-2 - 3i)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$-14 - 11i$"},{"key":"b","text":"$-2 - 12i$"},{"key":"c","text":"$10 + 5i$"},{"key":"d","text":"$10 - 11i$"}]$j$::jsonb, 'engine:PD.M3.7.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Compute $(1 + 4i)(-2 - 3i)$.$j$ and x.options = $j$[{"key":"a","text":"$-14 - 11i$"},{"key":"b","text":"$-2 - 12i$"},{"key":"c","text":"$10 + 5i$"},{"key":"d","text":"$10 - 11i$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$(a + bi)(c + di) = (ac − bd) + (ad + bc)i.
= 10 $- 11$i.

Why not the others:
- **A:** i² = −1: the bd term is SUBTRACTED.
- **B:** Expand all four products.
- **C:** The imaginary part is ad + bc.

> i² = −1; |a + bi| = √(a² + b²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Compute $(4 - 2i)(-1 + 3i)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$-4 - 6i$"},{"key":"b","text":"$2 + 10i$"},{"key":"c","text":"$-10 + 14i$"},{"key":"d","text":"$2 + 14i$"}]$j$::jsonb, 'engine:PD.M3.7.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Compute $(4 - 2i)(-1 + 3i)$.$j$ and x.options = $j$[{"key":"a","text":"$-4 - 6i$"},{"key":"b","text":"$2 + 10i$"},{"key":"c","text":"$-10 + 14i$"},{"key":"d","text":"$2 + 14i$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$(a + bi)(c + di) = (ac − bd) + (ad + bc)i.
= 2 $+ 14$i.

Why not the others:
- **A:** Expand all four products.
- **B:** The imaginary part is ad + bc.
- **C:** i² = −1: the bd term is SUBTRACTED.

> i² = −1; |a + bi| = √(a² + b²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Compute $(1 - 4i)(-3 - 3i)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$-15 + 9i$"},{"key":"b","text":"$-3 + 12i$"},{"key":"c","text":"$-15 - 15i$"},{"key":"d","text":"$9 + 9i$"}]$j$::jsonb, 'engine:PD.M3.7.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Compute $(1 - 4i)(-3 - 3i)$.$j$ and x.options = $j$[{"key":"a","text":"$-15 + 9i$"},{"key":"b","text":"$-3 + 12i$"},{"key":"c","text":"$-15 - 15i$"},{"key":"d","text":"$9 + 9i$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$(a + bi)(c + di) = (ac − bd) + (ad + bc)i.
= −15 $+ 9$i.

Why not the others:
- **B:** Expand all four products.
- **C:** The imaginary part is ad + bc.
- **D:** i² = −1: the bd term is SUBTRACTED.

> i² = −1; |a + bi| = √(a² + b²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Compute $(-3 - 3i)(-3 - 2i)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$15 + 15i$"},{"key":"b","text":"$3 - 3i$"},{"key":"c","text":"$3 + 15i$"},{"key":"d","text":"$9 + 6i$"}]$j$::jsonb, 'engine:PD.M3.7.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Compute $(-3 - 3i)(-3 - 2i)$.$j$ and x.options = $j$[{"key":"a","text":"$15 + 15i$"},{"key":"b","text":"$3 - 3i$"},{"key":"c","text":"$3 + 15i$"},{"key":"d","text":"$9 + 6i$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$(a + bi)(c + di) = (ac − bd) + (ad + bc)i.
= 3 $+ 15$i.

Why not the others:
- **A:** i² = −1: the bd term is SUBTRACTED.
- **B:** The imaginary part is ad + bc.
- **D:** Expand all four products.

> i² = −1; |a + bi| = √(a² + b²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find $|-3 - 4i|$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"5"},{"key":"b","text":"1"},{"key":"c","text":"25"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:PD.M3.7.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find $|-3 - 4i|$.$j$ and x.options = $j$[{"key":"a","text":"5"},{"key":"b","text":"1"},{"key":"c","text":"25"},{"key":"d","text":"7"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$|z| = √(−3² + −4²).
= 5.

Why not the others:
- **B:** √(9c² + 16c²) = 5|c|.
- **C:** Take the square root.
- **D:** |a + bi| = √(a² + b²).

> i² = −1; |a + bi| = √(a² + b²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Compute $(1 + 4i)(-1 - 3i)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$11 + 1i$"},{"key":"b","text":"$11 - 7i$"},{"key":"c","text":"$-13 - 7i$"},{"key":"d","text":"$-1 - 12i$"}]$j$::jsonb, 'engine:PD.M3.7.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Compute $(1 + 4i)(-1 - 3i)$.$j$ and x.options = $j$[{"key":"a","text":"$11 + 1i$"},{"key":"b","text":"$11 - 7i$"},{"key":"c","text":"$-13 - 7i$"},{"key":"d","text":"$-1 - 12i$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$(a + bi)(c + di) = (ac − bd) + (ad + bc)i.
= 11 $- 7$i.

Why not the others:
- **A:** The imaginary part is ad + bc.
- **C:** i² = −1: the bd term is SUBTRACTED.
- **D:** Expand all four products.

> i² = −1; |a + bi| = √(a² + b²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find $|6 + 8i|$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"14"},{"key":"b","text":"100"},{"key":"c","text":"10"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:PD.M3.7.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find $|6 + 8i|$.$j$ and x.options = $j$[{"key":"a","text":"14"},{"key":"b","text":"100"},{"key":"c","text":"10"},{"key":"d","text":"2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$|z| = √(6² + 8²).
= 10.

Why not the others:
- **A:** |a + bi| = √(a² + b²).
- **B:** Take the square root.
- **D:** √(9c² + 16c²) = 5|c|.

> i² = −1; |a + bi| = √(a² + b²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find $|-6 - 8i|$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"10"},{"key":"b","text":"100"},{"key":"c","text":"14"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:PD.M3.7.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find $|-6 - 8i|$.$j$ and x.options = $j$[{"key":"a","text":"10"},{"key":"b","text":"100"},{"key":"c","text":"14"},{"key":"d","text":"2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$|z| = √(−6² + −8²).
= 10.

Why not the others:
- **B:** Take the square root.
- **C:** |a + bi| = √(a² + b²).
- **D:** √(9c² + 16c²) = 5|c|.

> i² = −1; |a + bi| = √(a² + b²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Compute $(2 - 3i)(2 - 3i)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$13 - 12i$"},{"key":"b","text":"$4 + 9i$"},{"key":"c","text":"$-5 + 0i$"},{"key":"d","text":"$-5 - 12i$"}]$j$::jsonb, 'engine:PD.M3.7.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Compute $(2 - 3i)(2 - 3i)$.$j$ and x.options = $j$[{"key":"a","text":"$13 - 12i$"},{"key":"b","text":"$4 + 9i$"},{"key":"c","text":"$-5 + 0i$"},{"key":"d","text":"$-5 - 12i$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$(a + bi)(c + di) = (ac − bd) + (ad + bc)i.
= −5 $- 12$i.

Why not the others:
- **A:** i² = −1: the bd term is SUBTRACTED.
- **B:** Expand all four products.
- **C:** The imaginary part is ad + bc.

> i² = −1; |a + bi| = √(a² + b²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Compute $(-3 + 4i)(1 + 2i)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$-3 + 8i$"},{"key":"b","text":"$-11 - 10i$"},{"key":"c","text":"$5 - 2i$"},{"key":"d","text":"$-11 - 2i$"}]$j$::jsonb, 'engine:PD.M3.7.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Compute $(-3 + 4i)(1 + 2i)$.$j$ and x.options = $j$[{"key":"a","text":"$-3 + 8i$"},{"key":"b","text":"$-11 - 10i$"},{"key":"c","text":"$5 - 2i$"},{"key":"d","text":"$-11 - 2i$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$(a + bi)(c + di) = (ac − bd) + (ad + bc)i.
= −11 $- 2$i.

Why not the others:
- **A:** Expand all four products.
- **B:** The imaginary part is ad + bc.
- **C:** i² = −1: the bd term is SUBTRACTED.

> i² = −1; |a + bi| = √(a² + b²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find $|3 + 4i|$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"25"},{"key":"b","text":"1"},{"key":"c","text":"5"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:PD.M3.7.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find $|3 + 4i|$.$j$ and x.options = $j$[{"key":"a","text":"25"},{"key":"b","text":"1"},{"key":"c","text":"5"},{"key":"d","text":"7"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$|z| = √(3² + 4²).
= 5.

Why not the others:
- **A:** Take the square root.
- **B:** √(9c² + 16c²) = 5|c|.
- **D:** |a + bi| = √(a² + b²).

> i² = −1; |a + bi| = √(a² + b²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Compute $(4 + 4i)(-2 - 3i)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$-8 - 12i$"},{"key":"b","text":"$4 - 4i$"},{"key":"c","text":"$4 - 20i$"},{"key":"d","text":"$-20 - 20i$"}]$j$::jsonb, 'engine:PD.M3.7.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Compute $(4 + 4i)(-2 - 3i)$.$j$ and x.options = $j$[{"key":"a","text":"$-8 - 12i$"},{"key":"b","text":"$4 - 4i$"},{"key":"c","text":"$4 - 20i$"},{"key":"d","text":"$-20 - 20i$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$(a + bi)(c + di) = (ac − bd) + (ad + bc)i.
= 4 $- 20$i.

Why not the others:
- **A:** Expand all four products.
- **B:** The imaginary part is ad + bc.
- **D:** i² = −1: the bd term is SUBTRACTED.

> i² = −1; |a + bi| = √(a² + b²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Compute $(1 + 2i)(-3 + 3i)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$-9 - 3i$"},{"key":"b","text":"$-9 + 9i$"},{"key":"c","text":"$3 - 3i$"},{"key":"d","text":"$-3 + 6i$"}]$j$::jsonb, 'engine:PD.M3.7.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Compute $(1 + 2i)(-3 + 3i)$.$j$ and x.options = $j$[{"key":"a","text":"$-9 - 3i$"},{"key":"b","text":"$-9 + 9i$"},{"key":"c","text":"$3 - 3i$"},{"key":"d","text":"$-3 + 6i$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$(a + bi)(c + di) = (ac − bd) + (ad + bc)i.
= −9 $- 3$i.

Why not the others:
- **B:** The imaginary part is ad + bc.
- **C:** i² = −1: the bd term is SUBTRACTED.
- **D:** Expand all four products.

> i² = −1; |a + bi| = √(a² + b²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Compute $(3 + 3i)(-1 - 2i)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$-9 - 9i$"},{"key":"b","text":"$-3 - 6i$"},{"key":"c","text":"$3 - 9i$"},{"key":"d","text":"$3 - 3i$"}]$j$::jsonb, 'engine:PD.M3.7.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Compute $(3 + 3i)(-1 - 2i)$.$j$ and x.options = $j$[{"key":"a","text":"$-9 - 9i$"},{"key":"b","text":"$-3 - 6i$"},{"key":"c","text":"$3 - 9i$"},{"key":"d","text":"$3 - 3i$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$(a + bi)(c + di) = (ac − bd) + (ad + bc)i.
= 3 $- 9$i.

Why not the others:
- **A:** i² = −1: the bd term is SUBTRACTED.
- **B:** Expand all four products.
- **D:** The imaginary part is ad + bc.

> i² = −1; |a + bi| = √(a² + b²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Compute $(-3 + 2i)(-2 - 3i)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$0 + 5i$"},{"key":"b","text":"$6 - 6i$"},{"key":"c","text":"$12 + 13i$"},{"key":"d","text":"$12 + 5i$"}]$j$::jsonb, 'engine:PD.M3.7.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Compute $(-3 + 2i)(-2 - 3i)$.$j$ and x.options = $j$[{"key":"a","text":"$0 + 5i$"},{"key":"b","text":"$6 - 6i$"},{"key":"c","text":"$12 + 13i$"},{"key":"d","text":"$12 + 5i$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$(a + bi)(c + di) = (ac − bd) + (ad + bc)i.
= 12 $+ 5$i.

Why not the others:
- **A:** i² = −1: the bd term is SUBTRACTED.
- **B:** Expand all four products.
- **C:** The imaginary part is ad + bc.

> i² = −1; |a + bi| = √(a² + b²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Compute $(1 + 3i)(2 - 3i)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$11 + 3i$"},{"key":"b","text":"$11 - 9i$"},{"key":"c","text":"$-7 + 3i$"},{"key":"d","text":"$2 - 9i$"}]$j$::jsonb, 'engine:PD.M3.7.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Compute $(1 + 3i)(2 - 3i)$.$j$ and x.options = $j$[{"key":"a","text":"$11 + 3i$"},{"key":"b","text":"$11 - 9i$"},{"key":"c","text":"$-7 + 3i$"},{"key":"d","text":"$2 - 9i$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$(a + bi)(c + di) = (ac − bd) + (ad + bc)i.
= 11 $+ 3$i.

Why not the others:
- **B:** The imaginary part is ad + bc.
- **C:** i² = −1: the bd term is SUBTRACTED.
- **D:** Expand all four products.

> i² = −1; |a + bi| = √(a² + b²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Compute $(-3 + 4i)(-1 - 3i)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$-9 + 5i$"},{"key":"b","text":"$15 + 13i$"},{"key":"c","text":"$15 + 5i$"},{"key":"d","text":"$3 - 12i$"}]$j$::jsonb, 'engine:PD.M3.7.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Compute $(-3 + 4i)(-1 - 3i)$.$j$ and x.options = $j$[{"key":"a","text":"$-9 + 5i$"},{"key":"b","text":"$15 + 13i$"},{"key":"c","text":"$15 + 5i$"},{"key":"d","text":"$3 - 12i$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$(a + bi)(c + di) = (ac − bd) + (ad + bc)i.
= 15 $+ 5$i.

Why not the others:
- **A:** i² = −1: the bd term is SUBTRACTED.
- **B:** The imaginary part is ad + bc.
- **D:** Expand all four products.

> i² = −1; |a + bi| = √(a² + b²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Compute $(-4 + 4i)(1 - 2i)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$-4 - 8i$"},{"key":"b","text":"$-12 + 12i$"},{"key":"c","text":"$4 + 4i$"},{"key":"d","text":"$4 + 12i$"}]$j$::jsonb, 'engine:PD.M3.7.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Compute $(-4 + 4i)(1 - 2i)$.$j$ and x.options = $j$[{"key":"a","text":"$-4 - 8i$"},{"key":"b","text":"$-12 + 12i$"},{"key":"c","text":"$4 + 4i$"},{"key":"d","text":"$4 + 12i$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$(a + bi)(c + di) = (ac − bd) + (ad + bc)i.
= 4 $+ 12$i.

Why not the others:
- **A:** Expand all four products.
- **B:** i² = −1: the bd term is SUBTRACTED.
- **C:** The imaginary part is ad + bc.

> i² = −1; |a + bi| = √(a² + b²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Compute $(-1 + 3i)(-2 - 2i)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$8 - 4i$"},{"key":"b","text":"$2 - 6i$"},{"key":"c","text":"$8 + 8i$"},{"key":"d","text":"$-4 - 4i$"}]$j$::jsonb, 'engine:PD.M3.7.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Compute $(-1 + 3i)(-2 - 2i)$.$j$ and x.options = $j$[{"key":"a","text":"$8 - 4i$"},{"key":"b","text":"$2 - 6i$"},{"key":"c","text":"$8 + 8i$"},{"key":"d","text":"$-4 - 4i$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$(a + bi)(c + di) = (ac − bd) + (ad + bc)i.
= 8 $- 4$i.

Why not the others:
- **B:** Expand all four products.
- **C:** The imaginary part is ad + bc.
- **D:** i² = −1: the bd term is SUBTRACTED.

> i² = −1; |a + bi| = √(a² + b²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Compute $(-2 + 3i)(-3 + 3i)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$-3 - 15i$"},{"key":"b","text":"$15 - 15i$"},{"key":"c","text":"$-3 + 3i$"},{"key":"d","text":"$6 + 9i$"}]$j$::jsonb, 'engine:PD.M3.7.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Compute $(-2 + 3i)(-3 + 3i)$.$j$ and x.options = $j$[{"key":"a","text":"$-3 - 15i$"},{"key":"b","text":"$15 - 15i$"},{"key":"c","text":"$-3 + 3i$"},{"key":"d","text":"$6 + 9i$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$(a + bi)(c + di) = (ac − bd) + (ad + bc)i.
= −3 $- 15$i.

Why not the others:
- **B:** i² = −1: the bd term is SUBTRACTED.
- **C:** The imaginary part is ad + bc.
- **D:** Expand all four products.

> i² = −1; |a + bi| = √(a² + b²).$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M3.7.q002', pg_temp.tid('csca_math', 3, 7), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"PD.M3.7.q002","topic":"M3.7","level":2,"stems":["In the complex plane, $z = \\dfrac{2}{1+i}$ is in which quadrant?"],"options":["fourth","first","second","third"],"answer":0,"why_wrong":{"1":"z = 1 − i: imaginary part negative.","2":"Real part is positive.","3":"Real part 1 > 0."},"explanation":["Multiply by (1 − i)/(1 − i): z = 2(1 − i)/2 = 1 − i."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M4.2.t002', pg_temp.tid('csca_math', 4, 2), 'template', 1, 'csca', 'en', $j${"kind":"template","id":"PD.M4.2.t002","topic":"M4.2","level":1,"vars":{"r":{"int":[2,5]},"w":{"int":[1,4]}},"variants":[{"stems":["A bag has {r} red and {w} white balls. Two balls are drawn at random. What is the probability both are red?"],"answer":"r*(r-1)/((r+w)*(r+w-1))","format":"frac","distractors":[{"expr":"(r/(r+w))^2","why":"Without replacement: the second draw has one red fewer."},{"expr":"r/(r+w)","why":"That is one draw."},{"expr":"2*r/(r+w)","why":"Use C({r},2)/C({=r+w},2)."}],"solution":["P = C({r}, 2)/C({=r+w}, 2).","= {=r*(r-1)/2}/{=(r+w)*(r+w-1)/2} = {=r*(r-1)/((r+w)*(r+w-1))|frac}."]}],"concept":["P = favourable / total (equally likely)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A bag has 4 red and 2 white balls. Two balls are drawn at random. What is the probability both are red?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$\\frac{4}{9}$"},{"key":"b","text":"$\\frac{2}{3}$"},{"key":"c","text":"$\\frac{4}{3}$"},{"key":"d","text":"$\\frac{2}{5}$"}]$j$::jsonb, 'engine:PD.M4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A bag has 4 red and 2 white balls. Two balls are drawn at random. What is the probability both are red?$j$ and x.options = $j$[{"key":"a","text":"$\\frac{4}{9}$"},{"key":"b","text":"$\\frac{2}{3}$"},{"key":"c","text":"$\\frac{4}{3}$"},{"key":"d","text":"$\\frac{2}{5}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P = C(4, 2)/C(6, 2).
= 6/15 = $\frac{2}{5}$.

Why not the others:
- **A:** Without replacement: the second draw has one red fewer.
- **B:** That is one draw.
- **C:** Use C(4,2)/C(6,2).

> P = favourable / total (equally likely).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A bag has 5 red and 1 white balls. Two balls are drawn at random. What is the probability both are red?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$\\frac{4}{3}$"},{"key":"b","text":"$\\frac{5}{3}$"},{"key":"c","text":"$\\frac{2}{3}$"},{"key":"d","text":"$\\frac{5}{6}$"}]$j$::jsonb, 'engine:PD.M4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A bag has 5 red and 1 white balls. Two balls are drawn at random. What is the probability both are red?$j$ and x.options = $j$[{"key":"a","text":"$\\frac{4}{3}$"},{"key":"b","text":"$\\frac{5}{3}$"},{"key":"c","text":"$\\frac{2}{3}$"},{"key":"d","text":"$\\frac{5}{6}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P = C(5, 2)/C(6, 2).
= 10/15 = $\frac{2}{3}$.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** Use C(5,2)/C(6,2).
- **D:** That is one draw.

> P = favourable / total (equally likely).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A bag has 3 red and 4 white balls. Two balls are drawn at random. What is the probability both are red?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$\\frac{3}{7}$"},{"key":"b","text":"$\\frac{6}{7}$"},{"key":"c","text":"$\\frac{2}{7}$"},{"key":"d","text":"$\\frac{1}{7}$"}]$j$::jsonb, 'engine:PD.M4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A bag has 3 red and 4 white balls. Two balls are drawn at random. What is the probability both are red?$j$ and x.options = $j$[{"key":"a","text":"$\\frac{3}{7}$"},{"key":"b","text":"$\\frac{6}{7}$"},{"key":"c","text":"$\\frac{2}{7}$"},{"key":"d","text":"$\\frac{1}{7}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P = C(3, 2)/C(7, 2).
= 3/21 = $\frac{1}{7}$.

Why not the others:
- **A:** That is one draw.
- **B:** Use C(3,2)/C(7,2).
- **C:** A common slip value — recheck each step.

> P = favourable / total (equally likely).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A bag has 3 red and 2 white balls. Two balls are drawn at random. What is the probability both are red?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$\\frac{3}{10}$"},{"key":"b","text":"$\\frac{3}{5}$"},{"key":"c","text":"$\\frac{6}{5}$"},{"key":"d","text":"$\\frac{13}{10}$"}]$j$::jsonb, 'engine:PD.M4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A bag has 3 red and 2 white balls. Two balls are drawn at random. What is the probability both are red?$j$ and x.options = $j$[{"key":"a","text":"$\\frac{3}{10}$"},{"key":"b","text":"$\\frac{3}{5}$"},{"key":"c","text":"$\\frac{6}{5}$"},{"key":"d","text":"$\\frac{13}{10}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P = C(3, 2)/C(5, 2).
= 3/10 = $\frac{3}{10}$.

Why not the others:
- **B:** That is one draw.
- **C:** Use C(3,2)/C(5,2).
- **D:** A common slip value — recheck each step.

> P = favourable / total (equally likely).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A bag has 2 red and 1 white balls. Two balls are drawn at random. What is the probability both are red?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$\\frac{4}{3}$"},{"key":"b","text":"$\\frac{2}{3}$"},{"key":"c","text":"$\\frac{1}{3}$"},{"key":"d","text":"$\\frac{4}{9}$"}]$j$::jsonb, 'engine:PD.M4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A bag has 2 red and 1 white balls. Two balls are drawn at random. What is the probability both are red?$j$ and x.options = $j$[{"key":"a","text":"$\\frac{4}{3}$"},{"key":"b","text":"$\\frac{2}{3}$"},{"key":"c","text":"$\\frac{1}{3}$"},{"key":"d","text":"$\\frac{4}{9}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P = C(2, 2)/C(3, 2).
= 1/3 = $\frac{1}{3}$.

Why not the others:
- **A:** Use C(2,2)/C(3,2).
- **B:** That is one draw.
- **D:** Without replacement: the second draw has one red fewer.

> P = favourable / total (equally likely).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A bag has 3 red and 1 white balls. Two balls are drawn at random. What is the probability both are red?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$\\frac{1}{2}$"},{"key":"b","text":"$\\frac{3}{2}$"},{"key":"c","text":"$\\frac{3}{4}$"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:PD.M4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A bag has 3 red and 1 white balls. Two balls are drawn at random. What is the probability both are red?$j$ and x.options = $j$[{"key":"a","text":"$\\frac{1}{2}$"},{"key":"b","text":"$\\frac{3}{2}$"},{"key":"c","text":"$\\frac{3}{4}$"},{"key":"d","text":"1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P = C(3, 2)/C(4, 2).
= 3/6 = $\frac{1}{2}$.

Why not the others:
- **B:** Use C(3,2)/C(4,2).
- **C:** That is one draw.
- **D:** A common slip value — recheck each step.

> P = favourable / total (equally likely).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A bag has 4 red and 1 white balls. Two balls are drawn at random. What is the probability both are red?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$\\frac{6}{5}$"},{"key":"b","text":"$\\frac{4}{5}$"},{"key":"c","text":"$\\frac{3}{5}$"},{"key":"d","text":"$\\frac{8}{5}$"}]$j$::jsonb, 'engine:PD.M4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A bag has 4 red and 1 white balls. Two balls are drawn at random. What is the probability both are red?$j$ and x.options = $j$[{"key":"a","text":"$\\frac{6}{5}$"},{"key":"b","text":"$\\frac{4}{5}$"},{"key":"c","text":"$\\frac{3}{5}$"},{"key":"d","text":"$\\frac{8}{5}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P = C(4, 2)/C(5, 2).
= 6/10 = $\frac{3}{5}$.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** That is one draw.
- **D:** Use C(4,2)/C(5,2).

> P = favourable / total (equally likely).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A bag has 2 red and 3 white balls. Two balls are drawn at random. What is the probability both are red?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$\\frac{2}{5}$"},{"key":"b","text":"$\\frac{4}{5}$"},{"key":"c","text":"$\\frac{1}{10}$"},{"key":"d","text":"$\\frac{1}{5}$"}]$j$::jsonb, 'engine:PD.M4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A bag has 2 red and 3 white balls. Two balls are drawn at random. What is the probability both are red?$j$ and x.options = $j$[{"key":"a","text":"$\\frac{2}{5}$"},{"key":"b","text":"$\\frac{4}{5}$"},{"key":"c","text":"$\\frac{1}{10}$"},{"key":"d","text":"$\\frac{1}{5}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P = C(2, 2)/C(5, 2).
= 1/10 = $\frac{1}{10}$.

Why not the others:
- **A:** That is one draw.
- **B:** Use C(2,2)/C(5,2).
- **D:** A common slip value — recheck each step.

> P = favourable / total (equally likely).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A bag has 2 red and 2 white balls. Two balls are drawn at random. What is the probability both are red?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$\\frac{1}{6}$"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"1"},{"key":"d","text":"$\\frac{1}{4}$"}]$j$::jsonb, 'engine:PD.M4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A bag has 2 red and 2 white balls. Two balls are drawn at random. What is the probability both are red?$j$ and x.options = $j$[{"key":"a","text":"$\\frac{1}{6}$"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"1"},{"key":"d","text":"$\\frac{1}{4}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P = C(2, 2)/C(4, 2).
= 1/6 = $\frac{1}{6}$.

Why not the others:
- **B:** That is one draw.
- **C:** Use C(2,2)/C(4,2).
- **D:** Without replacement: the second draw has one red fewer.

> P = favourable / total (equally likely).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A bag has 4 red and 3 white balls. Two balls are drawn at random. What is the probability both are red?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$\\frac{2}{7}$"},{"key":"b","text":"$\\frac{4}{7}$"},{"key":"c","text":"$\\frac{8}{7}$"},{"key":"d","text":"$\\frac{1}{7}$"}]$j$::jsonb, 'engine:PD.M4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A bag has 4 red and 3 white balls. Two balls are drawn at random. What is the probability both are red?$j$ and x.options = $j$[{"key":"a","text":"$\\frac{2}{7}$"},{"key":"b","text":"$\\frac{4}{7}$"},{"key":"c","text":"$\\frac{8}{7}$"},{"key":"d","text":"$\\frac{1}{7}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P = C(4, 2)/C(7, 2).
= 6/21 = $\frac{2}{7}$.

Why not the others:
- **B:** That is one draw.
- **C:** Use C(4,2)/C(7,2).
- **D:** A common slip value — recheck each step.

> P = favourable / total (equally likely).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A bag has 3 red and 3 white balls. Two balls are drawn at random. What is the probability both are red?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$\\frac{1}{4}$"},{"key":"b","text":"$\\frac{1}{5}$"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:PD.M4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A bag has 3 red and 3 white balls. Two balls are drawn at random. What is the probability both are red?$j$ and x.options = $j$[{"key":"a","text":"$\\frac{1}{4}$"},{"key":"b","text":"$\\frac{1}{5}$"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P = C(3, 2)/C(6, 2).
= 3/15 = $\frac{1}{5}$.

Why not the others:
- **A:** Without replacement: the second draw has one red fewer.
- **C:** That is one draw.
- **D:** Use C(3,2)/C(6,2).

> P = favourable / total (equally likely).$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M4.2.t003', pg_temp.tid('csca_math', 4, 2), 'template', 1, 'csca', 'en', $j${"kind":"template","id":"PD.M4.2.t003","topic":"M4.2","level":1,"contexts":[{"s":7,"n":6,"p":"$\\frac{1}{6}$","d1":"$\\frac{1}{2}$","d2":"$\\frac{7}{36}$"},{"s":6,"n":5,"p":"$\\frac{5}{36}$","d1":"$\\frac{5}{12}$","d2":"$\\frac{1}{6}$"},{"s":8,"n":5,"p":"$\\frac{5}{36}$","d1":"$\\frac{5}{12}$","d2":"$\\frac{1}{6}$"},{"s":5,"n":4,"p":"$\\frac{1}{9}$","d1":"$\\frac{1}{3}$","d2":"$\\frac{5}{36}$"},{"s":9,"n":4,"p":"$\\frac{1}{9}$","d1":"$\\frac{1}{3}$","d2":"$\\frac{5}{36}$"},{"s":4,"n":3,"p":"$\\frac{1}{12}$","d1":"$\\frac{1}{4}$","d2":"$\\frac{1}{9}$"},{"s":10,"n":3,"p":"$\\frac{1}{12}$","d1":"$\\frac{1}{4}$","d2":"$\\frac{1}{9}$"},{"s":2,"n":1,"p":"$\\frac{1}{36}$","d1":"$\\frac{1}{12}$","d2":"$\\frac{1}{18}$"},{"s":11,"n":2,"p":"$\\frac{1}{18}$","d1":"$\\frac{1}{6}$","d2":"$\\frac{1}{12}$"},{"s":3,"n":2,"p":"$\\frac{1}{18}$","d1":"$\\frac{1}{6}$","d2":"$\\frac{1}{12}$"},{"s":12,"n":1,"p":"$\\frac{1}{36}$","d1":"$\\frac{1}{12}$","d2":"$\\frac{1}{18}$"}],"variants":[{"stems":["Two fair dice are thrown. What is the probability that the sum is {s}?"],"answer_text":"{p}","distractors":[{"text":"$\\frac{1}{11}$","why":"Sums 2–12 are not equally likely; count the 36 outcomes."},{"text":"{d1}","why":"There are 6 × 6 = 36 outcomes."},{"text":"{d2}","why":"List the pairs: there are {n}."}],"solution":["{n} ordered pairs give sum {s}.","P = {n}/36 = {p}."]}],"concept":["Two dice: 36 equally likely ordered outcomes."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M1.2.t002', pg_temp.tid('csca_math', 1, 2), 'template', 1, 'csca', 'en', $j${"kind":"template","id":"PD.M1.2.t002","topic":"M1.2","level":1,"vars":{"a":{"int":[-3,1]},"b":{"int":[2,5]},"c":{"int":[0,3]},"d":{"int":[4,8]}},"constraints":["c < b","c > a"],"variants":[{"stems":["A = ({a}, {b}) and B = [{c}, {d}]. Find A ∩ B."],"answer_text":"[{c}, {b})","distractors":[{"text":"({a}, {d}]","why":"That is A ∪ B."},{"text":"({c}, {b})","why":"{c} is in both A and B: include it."},{"text":"[{c}, {b}]","why":"{b} is not in A."}],"solution":["Overlap on the number line: from {c} (included) to {b} (excluded)."]},{"stems":["A = ({a}, {b}) and B = [{c}, {d}]. Find A ∪ B."],"answer_text":"({a}, {d}]","distractors":[{"text":"[{c}, {b})","why":"That is A ∩ B."},{"text":"[{a}, {d}]","why":"{a} is in neither set."},{"text":"({a}, {d})","why":"{d} is in B."}],"solution":["Union covers both: from {a} (excluded) to {d} (included)."]}],"concept":["Draw intervals on a number line; watch the endpoints."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = (−1, 3) and B = [2, 8]. Find A ∪ B.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"(−1, 8]"},{"key":"b","text":"[−1, 8]"},{"key":"c","text":"[2, 3)"},{"key":"d","text":"(−1, 8)"}]$j$::jsonb, 'engine:PD.M1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A = (−1, 3) and B = [2, 8]. Find A ∪ B.$j$ and x.options = $j$[{"key":"a","text":"(−1, 8]"},{"key":"b","text":"[−1, 8]"},{"key":"c","text":"[2, 3)"},{"key":"d","text":"(−1, 8)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Union covers both: from −1 (excluded) to 8 (included).

Why not the others:
- **B:** −1 is in neither set.
- **C:** That is A ∩ B.
- **D:** 8 is in B.

> Draw intervals on a number line; watch the endpoints.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = (−3, 5) and B = [0, 4]. Find A ∪ B.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"(−3, 4]"},{"key":"b","text":"(−3, 4)"},{"key":"c","text":"[−3, 4]"},{"key":"d","text":"[0, 5)"}]$j$::jsonb, 'engine:PD.M1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A = (−3, 5) and B = [0, 4]. Find A ∪ B.$j$ and x.options = $j$[{"key":"a","text":"(−3, 4]"},{"key":"b","text":"(−3, 4)"},{"key":"c","text":"[−3, 4]"},{"key":"d","text":"[0, 5)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Union covers both: from −3 (excluded) to 4 (included).

Why not the others:
- **B:** 4 is in B.
- **C:** −3 is in neither set.
- **D:** That is A ∩ B.

> Draw intervals on a number line; watch the endpoints.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = (−1, 5) and B = [2, 6]. Find A ∩ B.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"(2, 5)"},{"key":"b","text":"(−1, 6]"},{"key":"c","text":"[2, 5)"},{"key":"d","text":"[2, 5]"}]$j$::jsonb, 'engine:PD.M1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A = (−1, 5) and B = [2, 6]. Find A ∩ B.$j$ and x.options = $j$[{"key":"a","text":"(2, 5)"},{"key":"b","text":"(−1, 6]"},{"key":"c","text":"[2, 5)"},{"key":"d","text":"[2, 5]"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Overlap on the number line: from 2 (included) to 5 (excluded).

Why not the others:
- **A:** 2 is in both A and B: include it.
- **B:** That is A ∪ B.
- **D:** 5 is not in A.

> Draw intervals on a number line; watch the endpoints.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = (−2, 5) and B = [1, 5]. Find A ∩ B.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"(−2, 5]"},{"key":"b","text":"[1, 5]"},{"key":"c","text":"(1, 5)"},{"key":"d","text":"[1, 5)"}]$j$::jsonb, 'engine:PD.M1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A = (−2, 5) and B = [1, 5]. Find A ∩ B.$j$ and x.options = $j$[{"key":"a","text":"(−2, 5]"},{"key":"b","text":"[1, 5]"},{"key":"c","text":"(1, 5)"},{"key":"d","text":"[1, 5)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Overlap on the number line: from 1 (included) to 5 (excluded).

Why not the others:
- **A:** That is A ∪ B.
- **B:** 5 is not in A.
- **C:** 1 is in both A and B: include it.

> Draw intervals on a number line; watch the endpoints.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = (1, 5) and B = [2, 8]. Find A ∩ B.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"(1, 8]"},{"key":"b","text":"[2, 5]"},{"key":"c","text":"[2, 5)"},{"key":"d","text":"(2, 5)"}]$j$::jsonb, 'engine:PD.M1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A = (1, 5) and B = [2, 8]. Find A ∩ B.$j$ and x.options = $j$[{"key":"a","text":"(1, 8]"},{"key":"b","text":"[2, 5]"},{"key":"c","text":"[2, 5)"},{"key":"d","text":"(2, 5)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Overlap on the number line: from 2 (included) to 5 (excluded).

Why not the others:
- **A:** That is A ∪ B.
- **B:** 5 is not in A.
- **D:** 2 is in both A and B: include it.

> Draw intervals on a number line; watch the endpoints.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = (−2, 2) and B = [0, 8]. Find A ∪ B.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"[0, 2)"},{"key":"b","text":"(−2, 8)"},{"key":"c","text":"(−2, 8]"},{"key":"d","text":"[−2, 8]"}]$j$::jsonb, 'engine:PD.M1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A = (−2, 2) and B = [0, 8]. Find A ∪ B.$j$ and x.options = $j$[{"key":"a","text":"[0, 2)"},{"key":"b","text":"(−2, 8)"},{"key":"c","text":"(−2, 8]"},{"key":"d","text":"[−2, 8]"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Union covers both: from −2 (excluded) to 8 (included).

Why not the others:
- **A:** That is A ∩ B.
- **B:** 8 is in B.
- **D:** −2 is in neither set.

> Draw intervals on a number line; watch the endpoints.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = (−2, 5) and B = [2, 8]. Find A ∩ B.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"(−2, 8]"},{"key":"b","text":"[2, 5)"},{"key":"c","text":"(2, 5)"},{"key":"d","text":"[2, 5]"}]$j$::jsonb, 'engine:PD.M1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A = (−2, 5) and B = [2, 8]. Find A ∩ B.$j$ and x.options = $j$[{"key":"a","text":"(−2, 8]"},{"key":"b","text":"[2, 5)"},{"key":"c","text":"(2, 5)"},{"key":"d","text":"[2, 5]"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Overlap on the number line: from 2 (included) to 5 (excluded).

Why not the others:
- **A:** That is A ∪ B.
- **C:** 2 is in both A and B: include it.
- **D:** 5 is not in A.

> Draw intervals on a number line; watch the endpoints.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = (0, 5) and B = [1, 7]. Find A ∩ B.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"[1, 5]"},{"key":"b","text":"(0, 7]"},{"key":"c","text":"(1, 5)"},{"key":"d","text":"[1, 5)"}]$j$::jsonb, 'engine:PD.M1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A = (0, 5) and B = [1, 7]. Find A ∩ B.$j$ and x.options = $j$[{"key":"a","text":"[1, 5]"},{"key":"b","text":"(0, 7]"},{"key":"c","text":"(1, 5)"},{"key":"d","text":"[1, 5)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Overlap on the number line: from 1 (included) to 5 (excluded).

Why not the others:
- **A:** 5 is not in A.
- **B:** That is A ∪ B.
- **C:** 1 is in both A and B: include it.

> Draw intervals on a number line; watch the endpoints.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = (1, 5) and B = [2, 7]. Find A ∪ B.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"[1, 7]"},{"key":"b","text":"(1, 7]"},{"key":"c","text":"[2, 5)"},{"key":"d","text":"(1, 7)"}]$j$::jsonb, 'engine:PD.M1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A = (1, 5) and B = [2, 7]. Find A ∪ B.$j$ and x.options = $j$[{"key":"a","text":"[1, 7]"},{"key":"b","text":"(1, 7]"},{"key":"c","text":"[2, 5)"},{"key":"d","text":"(1, 7)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Union covers both: from 1 (excluded) to 7 (included).

Why not the others:
- **A:** 1 is in neither set.
- **C:** That is A ∩ B.
- **D:** 7 is in B.

> Draw intervals on a number line; watch the endpoints.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = (1, 5) and B = [3, 5]. Find A ∪ B.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"[3, 5)"},{"key":"b","text":"(1, 5)"},{"key":"c","text":"[1, 5]"},{"key":"d","text":"(1, 5]"}]$j$::jsonb, 'engine:PD.M1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A = (1, 5) and B = [3, 5]. Find A ∪ B.$j$ and x.options = $j$[{"key":"a","text":"[3, 5)"},{"key":"b","text":"(1, 5)"},{"key":"c","text":"[1, 5]"},{"key":"d","text":"(1, 5]"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Union covers both: from 1 (excluded) to 5 (included).

Why not the others:
- **A:** That is A ∩ B.
- **B:** 5 is in B.
- **C:** 1 is in neither set.

> Draw intervals on a number line; watch the endpoints.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = (0, 4) and B = [1, 8]. Find A ∪ B.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"[1, 4)"},{"key":"b","text":"(0, 8)"},{"key":"c","text":"[0, 8]"},{"key":"d","text":"(0, 8]"}]$j$::jsonb, 'engine:PD.M1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A = (0, 4) and B = [1, 8]. Find A ∪ B.$j$ and x.options = $j$[{"key":"a","text":"[1, 4)"},{"key":"b","text":"(0, 8)"},{"key":"c","text":"[0, 8]"},{"key":"d","text":"(0, 8]"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Union covers both: from 0 (excluded) to 8 (included).

Why not the others:
- **A:** That is A ∩ B.
- **B:** 8 is in B.
- **C:** 0 is in neither set.

> Draw intervals on a number line; watch the endpoints.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = (1, 4) and B = [2, 8]. Find A ∩ B.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"(1, 8]"},{"key":"b","text":"[2, 4]"},{"key":"c","text":"(2, 4)"},{"key":"d","text":"[2, 4)"}]$j$::jsonb, 'engine:PD.M1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A = (1, 4) and B = [2, 8]. Find A ∩ B.$j$ and x.options = $j$[{"key":"a","text":"(1, 8]"},{"key":"b","text":"[2, 4]"},{"key":"c","text":"(2, 4)"},{"key":"d","text":"[2, 4)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Overlap on the number line: from 2 (included) to 4 (excluded).

Why not the others:
- **A:** That is A ∪ B.
- **B:** 4 is not in A.
- **C:** 2 is in both A and B: include it.

> Draw intervals on a number line; watch the endpoints.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = (−1, 5) and B = [0, 8]. Find A ∪ B.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"(−1, 8)"},{"key":"b","text":"(−1, 8]"},{"key":"c","text":"[0, 5)"},{"key":"d","text":"[−1, 8]"}]$j$::jsonb, 'engine:PD.M1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A = (−1, 5) and B = [0, 8]. Find A ∪ B.$j$ and x.options = $j$[{"key":"a","text":"(−1, 8)"},{"key":"b","text":"(−1, 8]"},{"key":"c","text":"[0, 5)"},{"key":"d","text":"[−1, 8]"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Union covers both: from −1 (excluded) to 8 (included).

Why not the others:
- **A:** 8 is in B.
- **C:** That is A ∩ B.
- **D:** −1 is in neither set.

> Draw intervals on a number line; watch the endpoints.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = (1, 4) and B = [3, 6]. Find A ∪ B.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"[1, 6]"},{"key":"b","text":"(1, 6)"},{"key":"c","text":"(1, 6]"},{"key":"d","text":"[3, 4)"}]$j$::jsonb, 'engine:PD.M1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A = (1, 4) and B = [3, 6]. Find A ∪ B.$j$ and x.options = $j$[{"key":"a","text":"[1, 6]"},{"key":"b","text":"(1, 6)"},{"key":"c","text":"(1, 6]"},{"key":"d","text":"[3, 4)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Union covers both: from 1 (excluded) to 6 (included).

Why not the others:
- **A:** 1 is in neither set.
- **B:** 6 is in B.
- **D:** That is A ∩ B.

> Draw intervals on a number line; watch the endpoints.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = (−2, 5) and B = [0, 7]. Find A ∩ B.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"[0, 5)"},{"key":"b","text":"(0, 5)"},{"key":"c","text":"(−2, 7]"},{"key":"d","text":"[0, 5]"}]$j$::jsonb, 'engine:PD.M1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A = (−2, 5) and B = [0, 7]. Find A ∩ B.$j$ and x.options = $j$[{"key":"a","text":"[0, 5)"},{"key":"b","text":"(0, 5)"},{"key":"c","text":"(−2, 7]"},{"key":"d","text":"[0, 5]"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Overlap on the number line: from 0 (included) to 5 (excluded).

Why not the others:
- **B:** 0 is in both A and B: include it.
- **C:** That is A ∪ B.
- **D:** 5 is not in A.

> Draw intervals on a number line; watch the endpoints.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = (0, 5) and B = [1, 8]. Find A ∪ B.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"(0, 8]"},{"key":"b","text":"[1, 5)"},{"key":"c","text":"[0, 8]"},{"key":"d","text":"(0, 8)"}]$j$::jsonb, 'engine:PD.M1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A = (0, 5) and B = [1, 8]. Find A ∪ B.$j$ and x.options = $j$[{"key":"a","text":"(0, 8]"},{"key":"b","text":"[1, 5)"},{"key":"c","text":"[0, 8]"},{"key":"d","text":"(0, 8)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Union covers both: from 0 (excluded) to 8 (included).

Why not the others:
- **B:** That is A ∩ B.
- **C:** 0 is in neither set.
- **D:** 8 is in B.

> Draw intervals on a number line; watch the endpoints.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = (−1, 5) and B = [2, 8]. Find A ∪ B.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"(−1, 8)"},{"key":"b","text":"(−1, 8]"},{"key":"c","text":"[2, 5)"},{"key":"d","text":"[−1, 8]"}]$j$::jsonb, 'engine:PD.M1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A = (−1, 5) and B = [2, 8]. Find A ∪ B.$j$ and x.options = $j$[{"key":"a","text":"(−1, 8)"},{"key":"b","text":"(−1, 8]"},{"key":"c","text":"[2, 5)"},{"key":"d","text":"[−1, 8]"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Union covers both: from −1 (excluded) to 8 (included).

Why not the others:
- **A:** 8 is in B.
- **C:** That is A ∩ B.
- **D:** −1 is in neither set.

> Draw intervals on a number line; watch the endpoints.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = (−3, 3) and B = [0, 5]. Find A ∩ B.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"[0, 3)"},{"key":"b","text":"(0, 3)"},{"key":"c","text":"(−3, 5]"},{"key":"d","text":"[0, 3]"}]$j$::jsonb, 'engine:PD.M1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A = (−3, 3) and B = [0, 5]. Find A ∩ B.$j$ and x.options = $j$[{"key":"a","text":"[0, 3)"},{"key":"b","text":"(0, 3)"},{"key":"c","text":"(−3, 5]"},{"key":"d","text":"[0, 3]"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Overlap on the number line: from 0 (included) to 3 (excluded).

Why not the others:
- **B:** 0 is in both A and B: include it.
- **C:** That is A ∪ B.
- **D:** 3 is not in A.

> Draw intervals on a number line; watch the endpoints.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = (1, 3) and B = [2, 7]. Find A ∩ B.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"(1, 7]"},{"key":"b","text":"[2, 3]"},{"key":"c","text":"[2, 3)"},{"key":"d","text":"(2, 3)"}]$j$::jsonb, 'engine:PD.M1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A = (1, 3) and B = [2, 7]. Find A ∩ B.$j$ and x.options = $j$[{"key":"a","text":"(1, 7]"},{"key":"b","text":"[2, 3]"},{"key":"c","text":"[2, 3)"},{"key":"d","text":"(2, 3)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Overlap on the number line: from 2 (included) to 3 (excluded).

Why not the others:
- **A:** That is A ∪ B.
- **B:** 3 is not in A.
- **D:** 2 is in both A and B: include it.

> Draw intervals on a number line; watch the endpoints.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = (1, 5) and B = [2, 5]. Find A ∪ B.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"(1, 5]"},{"key":"b","text":"[1, 5]"},{"key":"c","text":"(1, 5)"},{"key":"d","text":"[2, 5)"}]$j$::jsonb, 'engine:PD.M1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A = (1, 5) and B = [2, 5]. Find A ∪ B.$j$ and x.options = $j$[{"key":"a","text":"(1, 5]"},{"key":"b","text":"[1, 5]"},{"key":"c","text":"(1, 5)"},{"key":"d","text":"[2, 5)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Union covers both: from 1 (excluded) to 5 (included).

Why not the others:
- **B:** 1 is in neither set.
- **C:** 5 is in B.
- **D:** That is A ∩ B.

> Draw intervals on a number line; watch the endpoints.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = (−1, 5) and B = [1, 4]. Find A ∩ B.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"[1, 5)"},{"key":"b","text":"(1, 5)"},{"key":"c","text":"[1, 5]"},{"key":"d","text":"(−1, 4]"}]$j$::jsonb, 'engine:PD.M1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A = (−1, 5) and B = [1, 4]. Find A ∩ B.$j$ and x.options = $j$[{"key":"a","text":"[1, 5)"},{"key":"b","text":"(1, 5)"},{"key":"c","text":"[1, 5]"},{"key":"d","text":"(−1, 4]"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Overlap on the number line: from 1 (included) to 5 (excluded).

Why not the others:
- **B:** 1 is in both A and B: include it.
- **C:** 5 is not in A.
- **D:** That is A ∪ B.

> Draw intervals on a number line; watch the endpoints.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = (−3, 5) and B = [1, 6]. Find A ∪ B.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"(−3, 6]"},{"key":"b","text":"(−3, 6)"},{"key":"c","text":"[1, 5)"},{"key":"d","text":"[−3, 6]"}]$j$::jsonb, 'engine:PD.M1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A = (−3, 5) and B = [1, 6]. Find A ∪ B.$j$ and x.options = $j$[{"key":"a","text":"(−3, 6]"},{"key":"b","text":"(−3, 6)"},{"key":"c","text":"[1, 5)"},{"key":"d","text":"[−3, 6]"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Union covers both: from −3 (excluded) to 6 (included).

Why not the others:
- **B:** 6 is in B.
- **C:** That is A ∩ B.
- **D:** −3 is in neither set.

> Draw intervals on a number line; watch the endpoints.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = (−3, 5) and B = [2, 6]. Find A ∪ B.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"[−3, 6]"},{"key":"b","text":"(−3, 6)"},{"key":"c","text":"(−3, 6]"},{"key":"d","text":"[2, 5)"}]$j$::jsonb, 'engine:PD.M1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A = (−3, 5) and B = [2, 6]. Find A ∪ B.$j$ and x.options = $j$[{"key":"a","text":"[−3, 6]"},{"key":"b","text":"(−3, 6)"},{"key":"c","text":"(−3, 6]"},{"key":"d","text":"[2, 5)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Union covers both: from −3 (excluded) to 6 (included).

Why not the others:
- **A:** −3 is in neither set.
- **B:** 6 is in B.
- **D:** That is A ∩ B.

> Draw intervals on a number line; watch the endpoints.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = (−2, 5) and B = [1, 7]. Find A ∩ B.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"(1, 5)"},{"key":"b","text":"[1, 5]"},{"key":"c","text":"(−2, 7]"},{"key":"d","text":"[1, 5)"}]$j$::jsonb, 'engine:PD.M1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A = (−2, 5) and B = [1, 7]. Find A ∩ B.$j$ and x.options = $j$[{"key":"a","text":"(1, 5)"},{"key":"b","text":"[1, 5]"},{"key":"c","text":"(−2, 7]"},{"key":"d","text":"[1, 5)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Overlap on the number line: from 1 (included) to 5 (excluded).

Why not the others:
- **A:** 1 is in both A and B: include it.
- **B:** 5 is not in A.
- **C:** That is A ∪ B.

> Draw intervals on a number line; watch the endpoints.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M1.1.q002', pg_temp.tid('csca_math', 1, 1), 'theory', 1, 'csca', 'en', $j${"kind":"theory","id":"PD.M1.1.q002","topic":"M1.1","level":1,"stems":["How many subsets does the set {1, 2, 3} have?"],"options":["8","7","6","3"],"answer":0,"why_wrong":{"1":"That is the number of NON-EMPTY subsets (or proper subsets).","2":"Count ∅ and the set itself too.","3":"That is the number of elements."},"explanation":["A set with n elements has 2ⁿ subsets: 2³ = 8."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
