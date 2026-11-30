-- CSCA Maths batch 2: bank snapshots (part B).
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The line through (−2, −5) with slope −3 is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$y = -3x-5$"},{"key":"b","text":"$y = -3x-11$"},{"key":"c","text":"$y = 3x-11$"},{"key":"d","text":"$y = -3x+1$"}]$j$::jsonb, 'engine:PD.M3.1.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The line through (−2, −5) with slope −3 is:$j$ and x.options = $j$[{"key":"a","text":"$y = -3x-5$"},{"key":"b","text":"$y = -3x-11$"},{"key":"c","text":"$y = 3x-11$"},{"key":"d","text":"$y = -3x+1$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$y - (-5) = -3(x - (-2))$.
$y = -3x-11$.

Why not the others:
- **A:** −5 is not the y-intercept unless x₀ = 0.
- **C:** The slope is −3.
- **D:** y − y₀ = k(x − x₀): the x₀ term is SUBTRACTED.

> Point–slope form: y − y₀ = k(x − x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the y-intercept of the line through (2, −1) with slope 3?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"7"},{"key":"b","text":"−7"},{"key":"c","text":"5"},{"key":"d","text":"−1"}]$j$::jsonb, 'engine:PD.M3.1.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the y-intercept of the line through (2, −1) with slope 3?$j$ and x.options = $j$[{"key":"a","text":"7"},{"key":"b","text":"−7"},{"key":"c","text":"5"},{"key":"d","text":"−1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$b = y₀ − kx₀ = −1 − (3)(2) = −7.

Why not the others:
- **A:** Check the sign: b = −1 − (3)(2).
- **C:** b = y₀ − k·x₀.
- **D:** That is the y-value at x = 2, not at x = 0.

> Point–slope form: y − y₀ = k(x − x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The line through (1, 1) with slope 4 is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$y = 4x+1$"},{"key":"b","text":"$y = 4x-3$"},{"key":"c","text":"$y = 4x+5$"},{"key":"d","text":"$y = -4x-3$"}]$j$::jsonb, 'engine:PD.M3.1.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The line through (1, 1) with slope 4 is:$j$ and x.options = $j$[{"key":"a","text":"$y = 4x+1$"},{"key":"b","text":"$y = 4x-3$"},{"key":"c","text":"$y = 4x+5$"},{"key":"d","text":"$y = -4x-3$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$y - (1) = 4(x - (1))$.
$y = 4x-3$.

Why not the others:
- **A:** 1 is not the y-intercept unless x₀ = 0.
- **C:** y − y₀ = k(x − x₀): the x₀ term is SUBTRACTED.
- **D:** The slope is 4.

> Point–slope form: y − y₀ = k(x − x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The line through (−2, 5) with slope 1 is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$y = x+7$"},{"key":"b","text":"$y = x+3$"},{"key":"c","text":"$y = x+5$"},{"key":"d","text":"$y = -x+7$"}]$j$::jsonb, 'engine:PD.M3.1.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The line through (−2, 5) with slope 1 is:$j$ and x.options = $j$[{"key":"a","text":"$y = x+7$"},{"key":"b","text":"$y = x+3$"},{"key":"c","text":"$y = x+5$"},{"key":"d","text":"$y = -x+7$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$$y - (5) = 1(x - (-2))$.
$y = x+7$.

Why not the others:
- **B:** y − y₀ = k(x − x₀): the x₀ term is SUBTRACTED.
- **C:** 5 is not the y-intercept unless x₀ = 0.
- **D:** The slope is 1.

> Point–slope form: y − y₀ = k(x − x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The line through (−1, 0) with slope −1 is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$y = -x$"},{"key":"b","text":"$y = -x+1$"},{"key":"c","text":"$y = x-1$"},{"key":"d","text":"$y = -x-1$"}]$j$::jsonb, 'engine:PD.M3.1.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The line through (−1, 0) with slope −1 is:$j$ and x.options = $j$[{"key":"a","text":"$y = -x$"},{"key":"b","text":"$y = -x+1$"},{"key":"c","text":"$y = x-1$"},{"key":"d","text":"$y = -x-1$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$$y - (0) = -1(x - (-1))$.
$y = -x-1$.

Why not the others:
- **A:** 0 is not the y-intercept unless x₀ = 0.
- **B:** y − y₀ = k(x − x₀): the x₀ term is SUBTRACTED.
- **C:** The slope is −1.

> Point–slope form: y − y₀ = k(x − x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The line through (−2, 0) with slope 4 is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$y = 4x+8$"},{"key":"b","text":"$y = 4x$"},{"key":"c","text":"$y = -4x+8$"},{"key":"d","text":"$y = 4x-8$"}]$j$::jsonb, 'engine:PD.M3.1.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The line through (−2, 0) with slope 4 is:$j$ and x.options = $j$[{"key":"a","text":"$y = 4x+8$"},{"key":"b","text":"$y = 4x$"},{"key":"c","text":"$y = -4x+8$"},{"key":"d","text":"$y = 4x-8$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$$y - (0) = 4(x - (-2))$.
$y = 4x+8$.

Why not the others:
- **B:** 0 is not the y-intercept unless x₀ = 0.
- **C:** The slope is 4.
- **D:** y − y₀ = k(x − x₀): the x₀ term is SUBTRACTED.

> Point–slope form: y − y₀ = k(x − x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the y-intercept of the line through (1, 5) with slope −1?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"5"},{"key":"b","text":"4"},{"key":"c","text":"6"},{"key":"d","text":"−6"}]$j$::jsonb, 'engine:PD.M3.1.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the y-intercept of the line through (1, 5) with slope −1?$j$ and x.options = $j$[{"key":"a","text":"5"},{"key":"b","text":"4"},{"key":"c","text":"6"},{"key":"d","text":"−6"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$b = y₀ − kx₀ = 5 − (−1)(1) = 6.

Why not the others:
- **A:** That is the y-value at x = 1, not at x = 0.
- **B:** b = y₀ − k·x₀.
- **D:** Check the sign: b = 5 − (−1)(1).

> Point–slope form: y − y₀ = k(x − x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The line through (−4, 4) with slope 2 is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$y = 2x+4$"},{"key":"b","text":"$y = 2x-4$"},{"key":"c","text":"$y = -2x+12$"},{"key":"d","text":"$y = 2x+12$"}]$j$::jsonb, 'engine:PD.M3.1.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The line through (−4, 4) with slope 2 is:$j$ and x.options = $j$[{"key":"a","text":"$y = 2x+4$"},{"key":"b","text":"$y = 2x-4$"},{"key":"c","text":"$y = -2x+12$"},{"key":"d","text":"$y = 2x+12$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$$y - (4) = 2(x - (-4))$.
$y = 2x+12$.

Why not the others:
- **A:** 4 is not the y-intercept unless x₀ = 0.
- **B:** y − y₀ = k(x − x₀): the x₀ term is SUBTRACTED.
- **C:** The slope is 2.

> Point–slope form: y − y₀ = k(x − x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the y-intercept of the line through (−1, 2) with slope −1?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"3"},{"key":"b","text":"1"},{"key":"c","text":"−1"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:PD.M3.1.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the y-intercept of the line through (−1, 2) with slope −1?$j$ and x.options = $j$[{"key":"a","text":"3"},{"key":"b","text":"1"},{"key":"c","text":"−1"},{"key":"d","text":"2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$b = y₀ − kx₀ = 2 − (−1)(−1) = 1.

Why not the others:
- **A:** b = y₀ − k·x₀.
- **C:** Check the sign: b = 2 − (−1)(−1).
- **D:** That is the y-value at x = −1, not at x = 0.

> Point–slope form: y − y₀ = k(x − x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the y-intercept of the line through (−1, 0) with slope −1?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−1"},{"key":"b","text":"−2"},{"key":"c","text":"0"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:PD.M3.1.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the y-intercept of the line through (−1, 0) with slope −1?$j$ and x.options = $j$[{"key":"a","text":"−1"},{"key":"b","text":"−2"},{"key":"c","text":"0"},{"key":"d","text":"1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$b = y₀ − kx₀ = 0 − (−1)(−1) = −1.

Why not the others:
- **B:** A common slip value — recheck each step.
- **C:** That is the y-value at x = −1, not at x = 0.
- **D:** b = y₀ − k·x₀.

> Point–slope form: y − y₀ = k(x − x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the y-intercept of the line through (−3, −2) with slope 2?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−8"},{"key":"b","text":"−2"},{"key":"c","text":"−4"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:PD.M3.1.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the y-intercept of the line through (−3, −2) with slope 2?$j$ and x.options = $j$[{"key":"a","text":"−8"},{"key":"b","text":"−2"},{"key":"c","text":"−4"},{"key":"d","text":"4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$b = y₀ − kx₀ = −2 − (2)(−3) = 4.

Why not the others:
- **A:** b = y₀ − k·x₀.
- **B:** That is the y-value at x = −3, not at x = 0.
- **C:** Check the sign: b = −2 − (2)(−3).

> Point–slope form: y − y₀ = k(x − x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the y-intercept of the line through (−3, −3) with slope −1?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"6"},{"key":"b","text":"−6"},{"key":"c","text":"−3"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:PD.M3.1.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the y-intercept of the line through (−3, −3) with slope −1?$j$ and x.options = $j$[{"key":"a","text":"6"},{"key":"b","text":"−6"},{"key":"c","text":"−3"},{"key":"d","text":"0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$b = y₀ − kx₀ = −3 − (−1)(−3) = −6.

Why not the others:
- **A:** Check the sign: b = −3 − (−1)(−3).
- **C:** That is the y-value at x = −3, not at x = 0.
- **D:** b = y₀ − k·x₀.

> Point–slope form: y − y₀ = k(x − x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The line through (−4, 1) with slope 3 is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$y = -3x+13$"},{"key":"b","text":"$y = 3x-11$"},{"key":"c","text":"$y = 3x+1$"},{"key":"d","text":"$y = 3x+13$"}]$j$::jsonb, 'engine:PD.M3.1.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The line through (−4, 1) with slope 3 is:$j$ and x.options = $j$[{"key":"a","text":"$y = -3x+13$"},{"key":"b","text":"$y = 3x-11$"},{"key":"c","text":"$y = 3x+1$"},{"key":"d","text":"$y = 3x+13$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$$y - (1) = 3(x - (-4))$.
$y = 3x+13$.

Why not the others:
- **A:** The slope is 3.
- **B:** y − y₀ = k(x − x₀): the x₀ term is SUBTRACTED.
- **C:** 1 is not the y-intercept unless x₀ = 0.

> Point–slope form: y − y₀ = k(x − x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the y-intercept of the line through (−3, −1) with slope 4?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−13"},{"key":"b","text":"−11"},{"key":"c","text":"−1"},{"key":"d","text":"11"}]$j$::jsonb, 'engine:PD.M3.1.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the y-intercept of the line through (−3, −1) with slope 4?$j$ and x.options = $j$[{"key":"a","text":"−13"},{"key":"b","text":"−11"},{"key":"c","text":"−1"},{"key":"d","text":"11"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$b = y₀ − kx₀ = −1 − (4)(−3) = 11.

Why not the others:
- **A:** b = y₀ − k·x₀.
- **B:** Check the sign: b = −1 − (4)(−3).
- **C:** That is the y-value at x = −3, not at x = 0.

> Point–slope form: y − y₀ = k(x − x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the y-intercept of the line through (−4, −3) with slope 4?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"13"},{"key":"b","text":"−13"},{"key":"c","text":"−3"},{"key":"d","text":"−19"}]$j$::jsonb, 'engine:PD.M3.1.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the y-intercept of the line through (−4, −3) with slope 4?$j$ and x.options = $j$[{"key":"a","text":"13"},{"key":"b","text":"−13"},{"key":"c","text":"−3"},{"key":"d","text":"−19"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$b = y₀ − kx₀ = −3 − (4)(−4) = 13.

Why not the others:
- **B:** Check the sign: b = −3 − (4)(−4).
- **C:** That is the y-value at x = −4, not at x = 0.
- **D:** b = y₀ − k·x₀.

> Point–slope form: y − y₀ = k(x − x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the y-intercept of the line through (1, 1) with slope 3?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−2"},{"key":"b","text":"4"},{"key":"c","text":"1"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:PD.M3.1.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the y-intercept of the line through (1, 1) with slope 3?$j$ and x.options = $j$[{"key":"a","text":"−2"},{"key":"b","text":"4"},{"key":"c","text":"1"},{"key":"d","text":"2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$b = y₀ − kx₀ = 1 − (3)(1) = −2.

Why not the others:
- **B:** b = y₀ − k·x₀.
- **C:** That is the y-value at x = 1, not at x = 0.
- **D:** Check the sign: b = 1 − (3)(1).

> Point–slope form: y − y₀ = k(x − x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The line through (4, 0) with slope 3 is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$y = 3x-12$"},{"key":"b","text":"$y = 3x+12$"},{"key":"c","text":"$y = 3x$"},{"key":"d","text":"$y = -3x-12$"}]$j$::jsonb, 'engine:PD.M3.1.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The line through (4, 0) with slope 3 is:$j$ and x.options = $j$[{"key":"a","text":"$y = 3x-12$"},{"key":"b","text":"$y = 3x+12$"},{"key":"c","text":"$y = 3x$"},{"key":"d","text":"$y = -3x-12$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$$y - (0) = 3(x - (4))$.
$y = 3x-12$.

Why not the others:
- **B:** y − y₀ = k(x − x₀): the x₀ term is SUBTRACTED.
- **C:** 0 is not the y-intercept unless x₀ = 0.
- **D:** The slope is 3.

> Point–slope form: y − y₀ = k(x − x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the y-intercept of the line through (3, −2) with slope −1?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−5"},{"key":"b","text":"−1"},{"key":"c","text":"−2"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:PD.M3.1.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the y-intercept of the line through (3, −2) with slope −1?$j$ and x.options = $j$[{"key":"a","text":"−5"},{"key":"b","text":"−1"},{"key":"c","text":"−2"},{"key":"d","text":"1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$b = y₀ − kx₀ = −2 − (−1)(3) = 1.

Why not the others:
- **A:** b = y₀ − k·x₀.
- **B:** Check the sign: b = −2 − (−1)(3).
- **C:** That is the y-value at x = 3, not at x = 0.

> Point–slope form: y − y₀ = k(x − x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The line through (4, 2) with slope −3 is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$y = -3x-10$"},{"key":"b","text":"$y = -3x+14$"},{"key":"c","text":"$y = 3x+14$"},{"key":"d","text":"$y = -3x+2$"}]$j$::jsonb, 'engine:PD.M3.1.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The line through (4, 2) with slope −3 is:$j$ and x.options = $j$[{"key":"a","text":"$y = -3x-10$"},{"key":"b","text":"$y = -3x+14$"},{"key":"c","text":"$y = 3x+14$"},{"key":"d","text":"$y = -3x+2$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$y - (2) = -3(x - (4))$.
$y = -3x+14$.

Why not the others:
- **A:** y − y₀ = k(x − x₀): the x₀ term is SUBTRACTED.
- **C:** The slope is −3.
- **D:** 2 is not the y-intercept unless x₀ = 0.

> Point–slope form: y − y₀ = k(x − x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The line through (−2, 3) with slope 1 is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$y = -x+5$"},{"key":"b","text":"$y = x+3$"},{"key":"c","text":"$y = x+5$"},{"key":"d","text":"$y = x+1$"}]$j$::jsonb, 'engine:PD.M3.1.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The line through (−2, 3) with slope 1 is:$j$ and x.options = $j$[{"key":"a","text":"$y = -x+5$"},{"key":"b","text":"$y = x+3$"},{"key":"c","text":"$y = x+5$"},{"key":"d","text":"$y = x+1$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$y - (3) = 1(x - (-2))$.
$y = x+5$.

Why not the others:
- **A:** The slope is 1.
- **B:** 3 is not the y-intercept unless x₀ = 0.
- **D:** y − y₀ = k(x − x₀): the x₀ term is SUBTRACTED.

> Point–slope form: y − y₀ = k(x − x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The line through (3, −2) with slope −2 is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$y = -2x-8$"},{"key":"b","text":"$y = -2x+4$"},{"key":"c","text":"$y = -2x-2$"},{"key":"d","text":"$y = 2x+4$"}]$j$::jsonb, 'engine:PD.M3.1.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The line through (3, −2) with slope −2 is:$j$ and x.options = $j$[{"key":"a","text":"$y = -2x-8$"},{"key":"b","text":"$y = -2x+4$"},{"key":"c","text":"$y = -2x-2$"},{"key":"d","text":"$y = 2x+4$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$y - (-2) = -2(x - (3))$.
$y = -2x+4$.

Why not the others:
- **A:** y − y₀ = k(x − x₀): the x₀ term is SUBTRACTED.
- **C:** −2 is not the y-intercept unless x₀ = 0.
- **D:** The slope is −2.

> Point–slope form: y − y₀ = k(x − x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the y-intercept of the line through (4, −2) with slope −1?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"4"},{"key":"b","text":"−2"},{"key":"c","text":"−6"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:PD.M3.1.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the y-intercept of the line through (4, −2) with slope −1?$j$ and x.options = $j$[{"key":"a","text":"4"},{"key":"b","text":"−2"},{"key":"c","text":"−6"},{"key":"d","text":"2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$b = y₀ − kx₀ = −2 − (−1)(4) = 2.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** That is the y-value at x = 4, not at x = 0.
- **C:** b = y₀ − k·x₀.

> Point–slope form: y − y₀ = k(x − x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the y-intercept of the line through (−2, 1) with slope −3?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1"},{"key":"b","text":"7"},{"key":"c","text":"−5"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:PD.M3.1.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the y-intercept of the line through (−2, 1) with slope −3?$j$ and x.options = $j$[{"key":"a","text":"1"},{"key":"b","text":"7"},{"key":"c","text":"−5"},{"key":"d","text":"5"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$b = y₀ − kx₀ = 1 − (−3)(−2) = −5.

Why not the others:
- **A:** That is the y-value at x = −2, not at x = 0.
- **B:** b = y₀ − k·x₀.
- **D:** Check the sign: b = 1 − (−3)(−2).

> Point–slope form: y − y₀ = k(x − x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The line through (4, −4) with slope −4 is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$y = -4x+12$"},{"key":"b","text":"$y = -4x-20$"},{"key":"c","text":"$y = -4x-4$"},{"key":"d","text":"$y = 4x+12$"}]$j$::jsonb, 'engine:PD.M3.1.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The line through (4, −4) with slope −4 is:$j$ and x.options = $j$[{"key":"a","text":"$y = -4x+12$"},{"key":"b","text":"$y = -4x-20$"},{"key":"c","text":"$y = -4x-4$"},{"key":"d","text":"$y = 4x+12$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$$y - (-4) = -4(x - (4))$.
$y = -4x+12$.

Why not the others:
- **B:** y − y₀ = k(x − x₀): the x₀ term is SUBTRACTED.
- **C:** −4 is not the y-intercept unless x₀ = 0.
- **D:** The slope is −4.

> Point–slope form: y − y₀ = k(x − x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the intersection point of $3x + y + 10 = 0$ and $x - 1y - 2 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"(−2, 4)"},{"key":"b","text":"(−4, −2)"},{"key":"c","text":"(−2, −4)"},{"key":"d","text":"(2, 4)"}]$j$::jsonb, 'engine:PD.M3.1.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the intersection point of $3x + y + 10 = 0$ and $x - 1y - 2 = 0$.$j$ and x.options = $j$[{"key":"a","text":"(−2, 4)"},{"key":"b","text":"(−4, −2)"},{"key":"c","text":"(−2, −4)"},{"key":"d","text":"(2, 4)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Solve the two equations together.
x = −2, y = −4 satisfies both.

Why not the others:
- **A:** Solve the system carefully: y = −4.
- **B:** Check: substitute back into both equations.
- **D:** Watch the signs of the constants.

> Intersection = solution of the simultaneous equations.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the intersection point of $1x + y + 3 = 0$ and $x - 2y - 9 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"(−1, 4)"},{"key":"b","text":"(−4, 1)"},{"key":"c","text":"(1, −4)"},{"key":"d","text":"(1, 4)"}]$j$::jsonb, 'engine:PD.M3.1.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the intersection point of $1x + y + 3 = 0$ and $x - 2y - 9 = 0$.$j$ and x.options = $j$[{"key":"a","text":"(−1, 4)"},{"key":"b","text":"(−4, 1)"},{"key":"c","text":"(1, −4)"},{"key":"d","text":"(1, 4)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Solve the two equations together.
x = 1, y = −4 satisfies both.

Why not the others:
- **A:** Watch the signs of the constants.
- **B:** Check: substitute back into both equations.
- **D:** Solve the system carefully: y = −4.

> Intersection = solution of the simultaneous equations.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the intersection point of $1x + y - 1 = 0$ and $x - 3y - 9 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"(−3, 2)"},{"key":"b","text":"(−2, 3)"},{"key":"c","text":"(3, 2)"},{"key":"d","text":"(3, −2)"}]$j$::jsonb, 'engine:PD.M3.1.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the intersection point of $1x + y - 1 = 0$ and $x - 3y - 9 = 0$.$j$ and x.options = $j$[{"key":"a","text":"(−3, 2)"},{"key":"b","text":"(−2, 3)"},{"key":"c","text":"(3, 2)"},{"key":"d","text":"(3, −2)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Solve the two equations together.
x = 3, y = −2 satisfies both.

Why not the others:
- **A:** Watch the signs of the constants.
- **B:** Check: substitute back into both equations.
- **C:** Solve the system carefully: y = −2.

> Intersection = solution of the simultaneous equations.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the intersection point of $3x + y - 5 = 0$ and $x + 2y - 5 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"(−1, −2)"},{"key":"b","text":"(1, 2)"},{"key":"c","text":"(1, −2)"},{"key":"d","text":"(2, 1)"}]$j$::jsonb, 'engine:PD.M3.1.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the intersection point of $3x + y - 5 = 0$ and $x + 2y - 5 = 0$.$j$ and x.options = $j$[{"key":"a","text":"(−1, −2)"},{"key":"b","text":"(1, 2)"},{"key":"c","text":"(1, −2)"},{"key":"d","text":"(2, 1)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Solve the two equations together.
x = 1, y = 2 satisfies both.

Why not the others:
- **A:** Watch the signs of the constants.
- **C:** Solve the system carefully: y = 2.
- **D:** Check: substitute back into both equations.

> Intersection = solution of the simultaneous equations.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the intersection point of $1x + y - 2 = 0$ and $x + 1y - 2 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"(3, −1)"},{"key":"b","text":"(−3, 1)"},{"key":"c","text":"(3, 1)"},{"key":"d","text":"(−1, 3)"}]$j$::jsonb, 'engine:PD.M3.1.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the intersection point of $1x + y - 2 = 0$ and $x + 1y - 2 = 0$.$j$ and x.options = $j$[{"key":"a","text":"(3, −1)"},{"key":"b","text":"(−3, 1)"},{"key":"c","text":"(3, 1)"},{"key":"d","text":"(−1, 3)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Solve the two equations together.
x = 3, y = −1 satisfies both.

Why not the others:
- **B:** Watch the signs of the constants.
- **C:** Solve the system carefully: y = −1.
- **D:** Check: substitute back into both equations.

> Intersection = solution of the simultaneous equations.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the intersection point of $3x + y + 7 = 0$ and $x + 3y + 5 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"(−1, −2)"},{"key":"b","text":"(−2, 1)"},{"key":"c","text":"(−2, −1)"},{"key":"d","text":"(2, 1)"}]$j$::jsonb, 'engine:PD.M3.1.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the intersection point of $3x + y + 7 = 0$ and $x + 3y + 5 = 0$.$j$ and x.options = $j$[{"key":"a","text":"(−1, −2)"},{"key":"b","text":"(−2, 1)"},{"key":"c","text":"(−2, −1)"},{"key":"d","text":"(2, 1)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Solve the two equations together.
x = −2, y = −1 satisfies both.

Why not the others:
- **A:** Check: substitute back into both equations.
- **B:** Solve the system carefully: y = −1.
- **D:** Watch the signs of the constants.

> Intersection = solution of the simultaneous equations.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the intersection point of $1x + y + 1 = 0$ and $x + 3y + 5 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"(−2, 1)"},{"key":"b","text":"(1, 2)"},{"key":"c","text":"(1, −2)"},{"key":"d","text":"(−1, 2)"}]$j$::jsonb, 'engine:PD.M3.1.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the intersection point of $1x + y + 1 = 0$ and $x + 3y + 5 = 0$.$j$ and x.options = $j$[{"key":"a","text":"(−2, 1)"},{"key":"b","text":"(1, 2)"},{"key":"c","text":"(1, −2)"},{"key":"d","text":"(−1, 2)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Solve the two equations together.
x = 1, y = −2 satisfies both.

Why not the others:
- **A:** Check: substitute back into both equations.
- **B:** Solve the system carefully: y = −2.
- **D:** Watch the signs of the constants.

> Intersection = solution of the simultaneous equations.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the intersection point of $2x + y + 1 = 0$ and $x - 1y - 4 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"(−1, 3)"},{"key":"b","text":"(1, 3)"},{"key":"c","text":"(1, −3)"},{"key":"d","text":"(−3, 1)"}]$j$::jsonb, 'engine:PD.M3.1.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the intersection point of $2x + y + 1 = 0$ and $x - 1y - 4 = 0$.$j$ and x.options = $j$[{"key":"a","text":"(−1, 3)"},{"key":"b","text":"(1, 3)"},{"key":"c","text":"(1, −3)"},{"key":"d","text":"(−3, 1)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Solve the two equations together.
x = 1, y = −3 satisfies both.

Why not the others:
- **A:** Watch the signs of the constants.
- **B:** Solve the system carefully: y = −3.
- **D:** Check: substitute back into both equations.

> Intersection = solution of the simultaneous equations.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the intersection point of $2x + y + 5 = 0$ and $x + 1y + 4 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"(−1, 3)"},{"key":"b","text":"(−1, −3)"},{"key":"c","text":"(−3, −1)"},{"key":"d","text":"(1, 3)"}]$j$::jsonb, 'engine:PD.M3.1.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the intersection point of $2x + y + 5 = 0$ and $x + 1y + 4 = 0$.$j$ and x.options = $j$[{"key":"a","text":"(−1, 3)"},{"key":"b","text":"(−1, −3)"},{"key":"c","text":"(−3, −1)"},{"key":"d","text":"(1, 3)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Solve the two equations together.
x = −1, y = −3 satisfies both.

Why not the others:
- **A:** Solve the system carefully: y = −3.
- **C:** Check: substitute back into both equations.
- **D:** Watch the signs of the constants.

> Intersection = solution of the simultaneous equations.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the intersection point of $1x + y - 3 = 0$ and $x + 3y - 7 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"(2, 1)"},{"key":"b","text":"(1, −2)"},{"key":"c","text":"(1, 2)"},{"key":"d","text":"(−1, −2)"}]$j$::jsonb, 'engine:PD.M3.1.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the intersection point of $1x + y - 3 = 0$ and $x + 3y - 7 = 0$.$j$ and x.options = $j$[{"key":"a","text":"(2, 1)"},{"key":"b","text":"(1, −2)"},{"key":"c","text":"(1, 2)"},{"key":"d","text":"(−1, −2)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Solve the two equations together.
x = 1, y = 2 satisfies both.

Why not the others:
- **A:** Check: substitute back into both equations.
- **B:** Solve the system carefully: y = 2.
- **D:** Watch the signs of the constants.

> Intersection = solution of the simultaneous equations.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the intersection point of $3x + y + 5 = 0$ and $x + 2y + 5 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"(−2, −1)"},{"key":"b","text":"(1, 2)"},{"key":"c","text":"(−1, −2)"},{"key":"d","text":"(−1, 2)"}]$j$::jsonb, 'engine:PD.M3.1.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the intersection point of $3x + y + 5 = 0$ and $x + 2y + 5 = 0$.$j$ and x.options = $j$[{"key":"a","text":"(−2, −1)"},{"key":"b","text":"(1, 2)"},{"key":"c","text":"(−1, −2)"},{"key":"d","text":"(−1, 2)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Solve the two equations together.
x = −1, y = −2 satisfies both.

Why not the others:
- **A:** Check: substitute back into both equations.
- **B:** Watch the signs of the constants.
- **D:** Solve the system carefully: y = −2.

> Intersection = solution of the simultaneous equations.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the intersection point of $1x + y + 1 = 0$ and $x - 3y - 11 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"(−2, 3)"},{"key":"b","text":"(2, 3)"},{"key":"c","text":"(−3, 2)"},{"key":"d","text":"(2, −3)"}]$j$::jsonb, 'engine:PD.M3.1.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the intersection point of $1x + y + 1 = 0$ and $x - 3y - 11 = 0$.$j$ and x.options = $j$[{"key":"a","text":"(−2, 3)"},{"key":"b","text":"(2, 3)"},{"key":"c","text":"(−3, 2)"},{"key":"d","text":"(2, −3)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Solve the two equations together.
x = 2, y = −3 satisfies both.

Why not the others:
- **A:** Watch the signs of the constants.
- **B:** Solve the system carefully: y = −3.
- **C:** Check: substitute back into both equations.

> Intersection = solution of the simultaneous equations.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the angle of inclination (in degrees) of the line $y = \frac{\sqrt{3}}{3}x + 1$?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"30"},{"key":"b","text":"150"},{"key":"c","text":"45"},{"key":"d","text":"90"}]$j$::jsonb, 'engine:PD.M3.1.t008', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the angle of inclination (in degrees) of the line $y = \frac{\sqrt{3}}{3}x + 1$?$j$ and x.options = $j$[{"key":"a","text":"30"},{"key":"b","text":"150"},{"key":"c","text":"45"},{"key":"d","text":"90"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$tan α = slope, 0° ≤ α < 180°.
α = 30°.

Why not the others:
- **B:** tan α equals the slope; check its sign.
- **C:** Use tan 30° = √3/3, tan 45° = 1, tan 60° = √3.
- **D:** Only vertical lines have α = 90°.

> Slope k = tan α, 0° ≤ α < 180°.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the angle of inclination (in degrees) of the line $y = x + 3$?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"60"},{"key":"b","text":"45"},{"key":"c","text":"135"},{"key":"d","text":"90"}]$j$::jsonb, 'engine:PD.M3.1.t008', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the angle of inclination (in degrees) of the line $y = x + 3$?$j$ and x.options = $j$[{"key":"a","text":"60"},{"key":"b","text":"45"},{"key":"c","text":"135"},{"key":"d","text":"90"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$tan α = slope, 0° ≤ α < 180°.
α = 45°.

Why not the others:
- **A:** Use tan 30° = √3/3, tan 45° = 1, tan 60° = √3.
- **C:** tan α equals the slope; check its sign.
- **D:** Only vertical lines have α = 90°.

> Slope k = tan α, 0° ≤ α < 180°.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the angle of inclination (in degrees) of the line $y = -x + 2$?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"150"},{"key":"b","text":"135"},{"key":"c","text":"45"},{"key":"d","text":"90"}]$j$::jsonb, 'engine:PD.M3.1.t008', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the angle of inclination (in degrees) of the line $y = -x + 2$?$j$ and x.options = $j$[{"key":"a","text":"150"},{"key":"b","text":"135"},{"key":"c","text":"45"},{"key":"d","text":"90"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$tan α = slope, 0° ≤ α < 180°.
α = 135°.

Why not the others:
- **A:** Use tan 30° = √3/3, tan 45° = 1, tan 60° = √3.
- **C:** tan α equals the slope; check its sign.
- **D:** Only vertical lines have α = 90°.

> Slope k = tan α, 0° ≤ α < 180°.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the angle of inclination (in degrees) of the line $y = -\frac{\sqrt{3}}{3}x + 4$?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"30"},{"key":"b","text":"90"},{"key":"c","text":"150"},{"key":"d","text":"165"}]$j$::jsonb, 'engine:PD.M3.1.t008', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the angle of inclination (in degrees) of the line $y = -\frac{\sqrt{3}}{3}x + 4$?$j$ and x.options = $j$[{"key":"a","text":"30"},{"key":"b","text":"90"},{"key":"c","text":"150"},{"key":"d","text":"165"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$tan α = slope, 0° ≤ α < 180°.
α = 150°.

Why not the others:
- **A:** tan α equals the slope; check its sign.
- **B:** Only vertical lines have α = 90°.
- **D:** Use tan 30° = √3/3, tan 45° = 1, tan 60° = √3.

> Slope k = tan α, 0° ≤ α < 180°.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the angle of inclination (in degrees) of the line $y = -\sqrt{3}x + 5$?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"60"},{"key":"b","text":"90"},{"key":"c","text":"135"},{"key":"d","text":"120"}]$j$::jsonb, 'engine:PD.M3.1.t008', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the angle of inclination (in degrees) of the line $y = -\sqrt{3}x + 5$?$j$ and x.options = $j$[{"key":"a","text":"60"},{"key":"b","text":"90"},{"key":"c","text":"135"},{"key":"d","text":"120"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$tan α = slope, 0° ≤ α < 180°.
α = 120°.

Why not the others:
- **A:** tan α equals the slope; check its sign.
- **B:** Only vertical lines have α = 90°.
- **C:** Use tan 30° = √3/3, tan 45° = 1, tan 60° = √3.

> Slope k = tan α, 0° ≤ α < 180°.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the angle of inclination (in degrees) of the line $y = \sqrt{3}x - 1$?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"60"},{"key":"b","text":"90"},{"key":"c","text":"120"},{"key":"d","text":"75"}]$j$::jsonb, 'engine:PD.M3.1.t008', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the angle of inclination (in degrees) of the line $y = \sqrt{3}x - 1$?$j$ and x.options = $j$[{"key":"a","text":"60"},{"key":"b","text":"90"},{"key":"c","text":"120"},{"key":"d","text":"75"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$tan α = slope, 0° ≤ α < 180°.
α = 60°.

Why not the others:
- **B:** Only vertical lines have α = 90°.
- **C:** tan α equals the slope; check its sign.
- **D:** Use tan 30° = √3/3, tan 45° = 1, tan 60° = √3.

> Slope k = tan α, 0° ≤ α < 180°.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For every real m, the line $(m+2)x + my - 1 = 0$ passes through the fixed point:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$(0, 0)$"},{"key":"b","text":"$(1, -1)$"},{"key":"c","text":"$(-\\frac12, \\frac12)$"},{"key":"d","text":"$(\\frac12, -\\frac12)$"}]$j$::jsonb, 'engine:PD.M3.1.q003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For every real m, the line $(m+2)x + my - 1 = 0$ passes through the fixed point:$j$ and x.options = $j$[{"key":"a","text":"$(0, 0)$"},{"key":"b","text":"$(1, -1)$"},{"key":"c","text":"$(-\\frac12, \\frac12)$"},{"key":"d","text":"$(\\frac12, -\\frac12)$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Group by m: m(x + y) + (2x − 1) = 0 for all m.
So x + y = 0 and 2x − 1 = 0 → (1/2, −1/2).

Why not the others:
- **A:** 0 − 1 ≠ 0.
- **B:** (m+2) − m − 1 = 1 ≠ 0.
- **C:** −(m+2)/2 + m/2 − 1 = −2 ≠ 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The line through (0, 5) and (6, 0) makes a triangle with the axes. What is its area?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"5.5"},{"key":"b","text":"30"},{"key":"c","text":"7.5"},{"key":"d","text":"15"}]$j$::jsonb, 'engine:PD.M3.1.t009', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The line through (0, 5) and (6, 0) makes a triangle with the axes. What is its area?$j$ and x.options = $j$[{"key":"a","text":"5.5"},{"key":"b","text":"30"},{"key":"c","text":"7.5"},{"key":"d","text":"15"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Legs 6 and 5.
Area = ½ × 6 × 5 = 15.

Why not the others:
- **A:** Multiply the legs.
- **B:** Triangle area = ½ × base × height.
- **C:** A common slip value — recheck each step.

> Intercept form x/a + y/b = 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A line has x-intercept 2 and y-intercept 4. Its equation is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$2x + 4y = 1$"},{"key":"b","text":"$\\dfrac{x}{2} + \\dfrac{y}{4} = 1$"},{"key":"c","text":"$\\dfrac{x}{2} - \\dfrac{y}{4} = 1$"},{"key":"d","text":"$\\dfrac{x}{4} + \\dfrac{y}{2} = 1$"}]$j$::jsonb, 'engine:PD.M3.1.t009', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A line has x-intercept 2 and y-intercept 4. Its equation is:$j$ and x.options = $j$[{"key":"a","text":"$2x + 4y = 1$"},{"key":"b","text":"$\\dfrac{x}{2} + \\dfrac{y}{4} = 1$"},{"key":"c","text":"$\\dfrac{x}{2} - \\dfrac{y}{4} = 1$"},{"key":"d","text":"$\\dfrac{x}{4} + \\dfrac{y}{2} = 1$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Intercept form: x/a + y/b = 1.
Here a = 2, b = 4.

Why not the others:
- **A:** Intercept form: x/a + y/b = 1.
- **C:** Both intercepts are positive.
- **D:** x is divided by the x-intercept.

> Intercept form x/a + y/b = 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The line through (0, 1) and (6, 0) makes a triangle with the axes. What is its area?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"1.5"},{"key":"c","text":"3.5"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:PD.M3.1.t009', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The line through (0, 1) and (6, 0) makes a triangle with the axes. What is its area?$j$ and x.options = $j$[{"key":"a","text":"6"},{"key":"b","text":"1.5"},{"key":"c","text":"3.5"},{"key":"d","text":"3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Legs 6 and 1.
Area = ½ × 6 × 1 = 3.

Why not the others:
- **A:** Triangle area = ½ × base × height.
- **B:** A common slip value — recheck each step.
- **C:** Multiply the legs.

> Intercept form x/a + y/b = 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The line through (0, 2) and (1, 0) makes a triangle with the axes. What is its area?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"1"},{"key":"c","text":"1.5"},{"key":"d","text":"$\\sqrt{5}$"}]$j$::jsonb, 'engine:PD.M3.1.t009', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The line through (0, 2) and (1, 0) makes a triangle with the axes. What is its area?$j$ and x.options = $j$[{"key":"a","text":"2"},{"key":"b","text":"1"},{"key":"c","text":"1.5"},{"key":"d","text":"$\\sqrt{5}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Legs 1 and 2.
Area = ½ × 1 × 2 = 1.

Why not the others:
- **A:** Triangle area = ½ × base × height.
- **C:** Multiply the legs.
- **D:** That is the hypotenuse length.

> Intercept form x/a + y/b = 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A line has x-intercept 3 and y-intercept 5. Its equation is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\dfrac{x}{5} + \\dfrac{y}{3} = 1$"},{"key":"b","text":"$3x + 5y = 1$"},{"key":"c","text":"$\\dfrac{x}{3} - \\dfrac{y}{5} = 1$"},{"key":"d","text":"$\\dfrac{x}{3} + \\dfrac{y}{5} = 1$"}]$j$::jsonb, 'engine:PD.M3.1.t009', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A line has x-intercept 3 and y-intercept 5. Its equation is:$j$ and x.options = $j$[{"key":"a","text":"$\\dfrac{x}{5} + \\dfrac{y}{3} = 1$"},{"key":"b","text":"$3x + 5y = 1$"},{"key":"c","text":"$\\dfrac{x}{3} - \\dfrac{y}{5} = 1$"},{"key":"d","text":"$\\dfrac{x}{3} + \\dfrac{y}{5} = 1$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Intercept form: x/a + y/b = 1.
Here a = 3, b = 5.

Why not the others:
- **A:** x is divided by the x-intercept.
- **B:** Intercept form: x/a + y/b = 1.
- **C:** Both intercepts are positive.

> Intercept form x/a + y/b = 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The line through (0, 2) and (4, 0) makes a triangle with the axes. What is its area?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$2\\sqrt{5}$"},{"key":"b","text":"4"},{"key":"c","text":"8"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:PD.M3.1.t009', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The line through (0, 2) and (4, 0) makes a triangle with the axes. What is its area?$j$ and x.options = $j$[{"key":"a","text":"$2\\sqrt{5}$"},{"key":"b","text":"4"},{"key":"c","text":"8"},{"key":"d","text":"3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Legs 4 and 2.
Area = ½ × 4 × 2 = 4.

Why not the others:
- **A:** That is the hypotenuse length.
- **C:** Triangle area = ½ × base × height.
- **D:** Multiply the legs.

> Intercept form x/a + y/b = 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A line has x-intercept 4 and y-intercept 6. Its equation is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$4x + 6y = 1$"},{"key":"b","text":"$\\dfrac{x}{6} + \\dfrac{y}{4} = 1$"},{"key":"c","text":"$\\dfrac{x}{4} + \\dfrac{y}{6} = 1$"},{"key":"d","text":"$\\dfrac{x}{4} - \\dfrac{y}{6} = 1$"}]$j$::jsonb, 'engine:PD.M3.1.t009', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A line has x-intercept 4 and y-intercept 6. Its equation is:$j$ and x.options = $j$[{"key":"a","text":"$4x + 6y = 1$"},{"key":"b","text":"$\\dfrac{x}{6} + \\dfrac{y}{4} = 1$"},{"key":"c","text":"$\\dfrac{x}{4} + \\dfrac{y}{6} = 1$"},{"key":"d","text":"$\\dfrac{x}{4} - \\dfrac{y}{6} = 1$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Intercept form: x/a + y/b = 1.
Here a = 4, b = 6.

Why not the others:
- **A:** Intercept form: x/a + y/b = 1.
- **B:** x is divided by the x-intercept.
- **D:** Both intercepts are positive.

> Intercept form x/a + y/b = 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The line through (0, 5) and (3, 0) makes a triangle with the axes. What is its area?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"7.5"},{"key":"b","text":"3.75"},{"key":"c","text":"4"},{"key":"d","text":"15"}]$j$::jsonb, 'engine:PD.M3.1.t009', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The line through (0, 5) and (3, 0) makes a triangle with the axes. What is its area?$j$ and x.options = $j$[{"key":"a","text":"7.5"},{"key":"b","text":"3.75"},{"key":"c","text":"4"},{"key":"d","text":"15"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Legs 3 and 5.
Area = ½ × 3 × 5 = 7.5.

Why not the others:
- **B:** A common slip value — recheck each step.
- **C:** Multiply the legs.
- **D:** Triangle area = ½ × base × height.

> Intercept form x/a + y/b = 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The line through (0, 2) and (3, 0) makes a triangle with the axes. What is its area?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1.5"},{"key":"b","text":"6"},{"key":"c","text":"3"},{"key":"d","text":"2.5"}]$j$::jsonb, 'engine:PD.M3.1.t009', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The line through (0, 2) and (3, 0) makes a triangle with the axes. What is its area?$j$ and x.options = $j$[{"key":"a","text":"1.5"},{"key":"b","text":"6"},{"key":"c","text":"3"},{"key":"d","text":"2.5"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Legs 3 and 2.
Area = ½ × 3 × 2 = 3.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** Triangle area = ½ × base × height.
- **D:** Multiply the legs.

> Intercept form x/a + y/b = 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A line has x-intercept 6 and y-intercept 3. Its equation is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\dfrac{x}{3} + \\dfrac{y}{6} = 1$"},{"key":"b","text":"$\\dfrac{x}{6} - \\dfrac{y}{3} = 1$"},{"key":"c","text":"$6x + 3y = 1$"},{"key":"d","text":"$\\dfrac{x}{6} + \\dfrac{y}{3} = 1$"}]$j$::jsonb, 'engine:PD.M3.1.t009', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A line has x-intercept 6 and y-intercept 3. Its equation is:$j$ and x.options = $j$[{"key":"a","text":"$\\dfrac{x}{3} + \\dfrac{y}{6} = 1$"},{"key":"b","text":"$\\dfrac{x}{6} - \\dfrac{y}{3} = 1$"},{"key":"c","text":"$6x + 3y = 1$"},{"key":"d","text":"$\\dfrac{x}{6} + \\dfrac{y}{3} = 1$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Intercept form: x/a + y/b = 1.
Here a = 6, b = 3.

Why not the others:
- **A:** x is divided by the x-intercept.
- **B:** Both intercepts are positive.
- **C:** Intercept form: x/a + y/b = 1.

> Intercept form x/a + y/b = 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The line through (0, 3) and (6, 0) makes a triangle with the axes. What is its area?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$3\\sqrt{5}$"},{"key":"b","text":"18"},{"key":"c","text":"9"},{"key":"d","text":"4.5"}]$j$::jsonb, 'engine:PD.M3.1.t009', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The line through (0, 3) and (6, 0) makes a triangle with the axes. What is its area?$j$ and x.options = $j$[{"key":"a","text":"$3\\sqrt{5}$"},{"key":"b","text":"18"},{"key":"c","text":"9"},{"key":"d","text":"4.5"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Legs 6 and 3.
Area = ½ × 6 × 3 = 9.

Why not the others:
- **A:** That is the hypotenuse length.
- **B:** Triangle area = ½ × base × height.
- **D:** Multiply the legs.

> Intercept form x/a + y/b = 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The line through (0, 1) and (4, 0) makes a triangle with the axes. What is its area?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2.5"},{"key":"b","text":"4"},{"key":"c","text":"2"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:PD.M3.1.t009', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The line through (0, 1) and (4, 0) makes a triangle with the axes. What is its area?$j$ and x.options = $j$[{"key":"a","text":"2.5"},{"key":"b","text":"4"},{"key":"c","text":"2"},{"key":"d","text":"1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Legs 4 and 1.
Area = ½ × 4 × 1 = 2.

Why not the others:
- **A:** Multiply the legs.
- **B:** Triangle area = ½ × base × height.
- **D:** A common slip value — recheck each step.

> Intercept form x/a + y/b = 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A line has x-intercept 3 and y-intercept 4. Its equation is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\dfrac{x}{4} + \\dfrac{y}{3} = 1$"},{"key":"b","text":"$\\dfrac{x}{3} + \\dfrac{y}{4} = 1$"},{"key":"c","text":"$\\dfrac{x}{3} - \\dfrac{y}{4} = 1$"},{"key":"d","text":"$3x + 4y = 1$"}]$j$::jsonb, 'engine:PD.M3.1.t009', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A line has x-intercept 3 and y-intercept 4. Its equation is:$j$ and x.options = $j$[{"key":"a","text":"$\\dfrac{x}{4} + \\dfrac{y}{3} = 1$"},{"key":"b","text":"$\\dfrac{x}{3} + \\dfrac{y}{4} = 1$"},{"key":"c","text":"$\\dfrac{x}{3} - \\dfrac{y}{4} = 1$"},{"key":"d","text":"$3x + 4y = 1$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Intercept form: x/a + y/b = 1.
Here a = 3, b = 4.

Why not the others:
- **A:** x is divided by the x-intercept.
- **C:** Both intercepts are positive.
- **D:** Intercept form: x/a + y/b = 1.

> Intercept form x/a + y/b = 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A line has x-intercept 3 and y-intercept 2. Its equation is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\dfrac{x}{3} - \\dfrac{y}{2} = 1$"},{"key":"b","text":"$\\dfrac{x}{3} + \\dfrac{y}{2} = 1$"},{"key":"c","text":"$\\dfrac{x}{2} + \\dfrac{y}{3} = 1$"},{"key":"d","text":"$3x + 2y = 1$"}]$j$::jsonb, 'engine:PD.M3.1.t009', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A line has x-intercept 3 and y-intercept 2. Its equation is:$j$ and x.options = $j$[{"key":"a","text":"$\\dfrac{x}{3} - \\dfrac{y}{2} = 1$"},{"key":"b","text":"$\\dfrac{x}{3} + \\dfrac{y}{2} = 1$"},{"key":"c","text":"$\\dfrac{x}{2} + \\dfrac{y}{3} = 1$"},{"key":"d","text":"$3x + 2y = 1$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Intercept form: x/a + y/b = 1.
Here a = 3, b = 2.

Why not the others:
- **A:** Both intercepts are positive.
- **C:** x is divided by the x-intercept.
- **D:** Intercept form: x/a + y/b = 1.

> Intercept form x/a + y/b = 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A line has x-intercept 5 and y-intercept 4. Its equation is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\dfrac{x}{5} - \\dfrac{y}{4} = 1$"},{"key":"b","text":"$\\dfrac{x}{4} + \\dfrac{y}{5} = 1$"},{"key":"c","text":"$5x + 4y = 1$"},{"key":"d","text":"$\\dfrac{x}{5} + \\dfrac{y}{4} = 1$"}]$j$::jsonb, 'engine:PD.M3.1.t009', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A line has x-intercept 5 and y-intercept 4. Its equation is:$j$ and x.options = $j$[{"key":"a","text":"$\\dfrac{x}{5} - \\dfrac{y}{4} = 1$"},{"key":"b","text":"$\\dfrac{x}{4} + \\dfrac{y}{5} = 1$"},{"key":"c","text":"$5x + 4y = 1$"},{"key":"d","text":"$\\dfrac{x}{5} + \\dfrac{y}{4} = 1$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Intercept form: x/a + y/b = 1.
Here a = 5, b = 4.

Why not the others:
- **A:** Both intercepts are positive.
- **B:** x is divided by the x-intercept.
- **C:** Intercept form: x/a + y/b = 1.

> Intercept form x/a + y/b = 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The line through (0, 3) and (2, 0) makes a triangle with the axes. What is its area?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"2.5"},{"key":"c","text":"1.5"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:PD.M3.1.t009', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The line through (0, 3) and (2, 0) makes a triangle with the axes. What is its area?$j$ and x.options = $j$[{"key":"a","text":"3"},{"key":"b","text":"2.5"},{"key":"c","text":"1.5"},{"key":"d","text":"6"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Legs 2 and 3.
Area = ½ × 2 × 3 = 3.

Why not the others:
- **B:** Multiply the legs.
- **C:** A common slip value — recheck each step.
- **D:** Triangle area = ½ × base × height.

> Intercept form x/a + y/b = 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The line through (0, 1) and (2, 0) makes a triangle with the axes. What is its area?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\sqrt{5}$"},{"key":"b","text":"1.5"},{"key":"c","text":"2"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:PD.M3.1.t009', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The line through (0, 1) and (2, 0) makes a triangle with the axes. What is its area?$j$ and x.options = $j$[{"key":"a","text":"$\\sqrt{5}$"},{"key":"b","text":"1.5"},{"key":"c","text":"2"},{"key":"d","text":"1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Legs 2 and 1.
Area = ½ × 2 × 1 = 1.

Why not the others:
- **A:** That is the hypotenuse length.
- **B:** Multiply the legs.
- **C:** Triangle area = ½ × base × height.

> Intercept form x/a + y/b = 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The line through (0, 4) and (3, 0) makes a triangle with the axes. What is its area?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"12"},{"key":"c","text":"3.5"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:PD.M3.1.t009', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The line through (0, 4) and (3, 0) makes a triangle with the axes. What is its area?$j$ and x.options = $j$[{"key":"a","text":"5"},{"key":"b","text":"12"},{"key":"c","text":"3.5"},{"key":"d","text":"6"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Legs 3 and 4.
Area = ½ × 3 × 4 = 6.

Why not the others:
- **A:** That is the hypotenuse length.
- **B:** Triangle area = ½ × base × height.
- **C:** Multiply the legs.

> Intercept form x/a + y/b = 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A line has x-intercept 5 and y-intercept 1. Its equation is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\dfrac{x}{5} + \\dfrac{y}{1} = 1$"},{"key":"b","text":"$\\dfrac{x}{5} - \\dfrac{y}{1} = 1$"},{"key":"c","text":"$5x + 1y = 1$"},{"key":"d","text":"$\\dfrac{x}{1} + \\dfrac{y}{5} = 1$"}]$j$::jsonb, 'engine:PD.M3.1.t009', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A line has x-intercept 5 and y-intercept 1. Its equation is:$j$ and x.options = $j$[{"key":"a","text":"$\\dfrac{x}{5} + \\dfrac{y}{1} = 1$"},{"key":"b","text":"$\\dfrac{x}{5} - \\dfrac{y}{1} = 1$"},{"key":"c","text":"$5x + 1y = 1$"},{"key":"d","text":"$\\dfrac{x}{1} + \\dfrac{y}{5} = 1$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Intercept form: x/a + y/b = 1.
Here a = 5, b = 1.

Why not the others:
- **B:** Both intercepts are positive.
- **C:** Intercept form: x/a + y/b = 1.
- **D:** x is divided by the x-intercept.

> Intercept form x/a + y/b = 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A line has x-intercept 2 and y-intercept 3. Its equation is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\dfrac{x}{2} + \\dfrac{y}{3} = 1$"},{"key":"b","text":"$\\dfrac{x}{2} - \\dfrac{y}{3} = 1$"},{"key":"c","text":"$\\dfrac{x}{3} + \\dfrac{y}{2} = 1$"},{"key":"d","text":"$2x + 3y = 1$"}]$j$::jsonb, 'engine:PD.M3.1.t009', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A line has x-intercept 2 and y-intercept 3. Its equation is:$j$ and x.options = $j$[{"key":"a","text":"$\\dfrac{x}{2} + \\dfrac{y}{3} = 1$"},{"key":"b","text":"$\\dfrac{x}{2} - \\dfrac{y}{3} = 1$"},{"key":"c","text":"$\\dfrac{x}{3} + \\dfrac{y}{2} = 1$"},{"key":"d","text":"$2x + 3y = 1$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Intercept form: x/a + y/b = 1.
Here a = 2, b = 3.

Why not the others:
- **B:** Both intercepts are positive.
- **C:** x is divided by the x-intercept.
- **D:** Intercept form: x/a + y/b = 1.

> Intercept form x/a + y/b = 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A line has x-intercept 6 and y-intercept 2. Its equation is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\dfrac{x}{6} + \\dfrac{y}{2} = 1$"},{"key":"b","text":"$\\dfrac{x}{6} - \\dfrac{y}{2} = 1$"},{"key":"c","text":"$6x + 2y = 1$"},{"key":"d","text":"$\\dfrac{x}{2} + \\dfrac{y}{6} = 1$"}]$j$::jsonb, 'engine:PD.M3.1.t009', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A line has x-intercept 6 and y-intercept 2. Its equation is:$j$ and x.options = $j$[{"key":"a","text":"$\\dfrac{x}{6} + \\dfrac{y}{2} = 1$"},{"key":"b","text":"$\\dfrac{x}{6} - \\dfrac{y}{2} = 1$"},{"key":"c","text":"$6x + 2y = 1$"},{"key":"d","text":"$\\dfrac{x}{2} + \\dfrac{y}{6} = 1$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Intercept form: x/a + y/b = 1.
Here a = 6, b = 2.

Why not the others:
- **B:** Both intercepts are positive.
- **C:** Intercept form: x/a + y/b = 1.
- **D:** x is divided by the x-intercept.

> Intercept form x/a + y/b = 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The line through (0, 4) and (5, 0) makes a triangle with the axes. What is its area?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"5"},{"key":"c","text":"20"},{"key":"d","text":"4.5"}]$j$::jsonb, 'engine:PD.M3.1.t009', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The line through (0, 4) and (5, 0) makes a triangle with the axes. What is its area?$j$ and x.options = $j$[{"key":"a","text":"10"},{"key":"b","text":"5"},{"key":"c","text":"20"},{"key":"d","text":"4.5"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Legs 5 and 4.
Area = ½ × 5 × 4 = 10.

Why not the others:
- **B:** A common slip value — recheck each step.
- **C:** Triangle area = ½ × base × height.
- **D:** Multiply the legs.

> Intercept form x/a + y/b = 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A line has x-intercept 4 and y-intercept 5. Its equation is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\dfrac{x}{4} + \\dfrac{y}{5} = 1$"},{"key":"b","text":"$\\dfrac{x}{4} - \\dfrac{y}{5} = 1$"},{"key":"c","text":"$\\dfrac{x}{5} + \\dfrac{y}{4} = 1$"},{"key":"d","text":"$4x + 5y = 1$"}]$j$::jsonb, 'engine:PD.M3.1.t009', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A line has x-intercept 4 and y-intercept 5. Its equation is:$j$ and x.options = $j$[{"key":"a","text":"$\\dfrac{x}{4} + \\dfrac{y}{5} = 1$"},{"key":"b","text":"$\\dfrac{x}{4} - \\dfrac{y}{5} = 1$"},{"key":"c","text":"$\\dfrac{x}{5} + \\dfrac{y}{4} = 1$"},{"key":"d","text":"$4x + 5y = 1$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Intercept form: x/a + y/b = 1.
Here a = 4, b = 5.

Why not the others:
- **B:** Both intercepts are positive.
- **C:** x is divided by the x-intercept.
- **D:** Intercept form: x/a + y/b = 1.

> Intercept form x/a + y/b = 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The line through (0, 4) and (2, 0) makes a triangle with the axes. What is its area?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"3"},{"key":"c","text":"$2\\sqrt{5}$"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:PD.M3.1.t009', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The line through (0, 4) and (2, 0) makes a triangle with the axes. What is its area?$j$ and x.options = $j$[{"key":"a","text":"8"},{"key":"b","text":"3"},{"key":"c","text":"$2\\sqrt{5}$"},{"key":"d","text":"4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Legs 2 and 4.
Area = ½ × 2 × 4 = 4.

Why not the others:
- **A:** Triangle area = ½ × base × height.
- **B:** Multiply the legs.
- **C:** That is the hypotenuse length.

> Intercept form x/a + y/b = 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{2} = -1$ and $a_{10} = 7$. Find $a_1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−1"},{"key":"b","text":"−2"},{"key":"c","text":"−4"},{"key":"d","text":"−3"}]$j$::jsonb, 'engine:PD.M2.10.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{2} = -1$ and $a_{10} = 7$. Find $a_1$.$j$ and x.options = $j$[{"key":"a","text":"−1"},{"key":"b","text":"−2"},{"key":"c","text":"−4"},{"key":"d","text":"−3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$d = 1 (from the two terms).
$a_1 = a_{2} - 1d$ = −2.

Why not the others:
- **A:** That is a₂.
- **C:** A common slip value — recheck each step.
- **D:** a₁ = a_p − (p − 1)d.

> a_m − a_n = (m − n)d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{3} = 3$ and $a_{7} = -5$. Find $a_1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"9"},{"key":"c","text":"5"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:PD.M2.10.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{3} = 3$ and $a_{7} = -5$. Find $a_1$.$j$ and x.options = $j$[{"key":"a","text":"3"},{"key":"b","text":"9"},{"key":"c","text":"5"},{"key":"d","text":"7"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$d = −2 (from the two terms).
$a_1 = a_{3} - 2d$ = 7.

Why not the others:
- **A:** That is a_p itself.
- **B:** a₁ = a_p − (p − 1)d.
- **C:** That is a₂.

> a_m − a_n = (m − n)d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{4} = 13$ and $a_{7} = 19$. Find the common difference d.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"−2"},{"key":"c","text":"3"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:PD.M2.10.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{4} = 13$ and $a_{7} = 19$. Find the common difference d.$j$ and x.options = $j$[{"key":"a","text":"2"},{"key":"b","text":"−2"},{"key":"c","text":"3"},{"key":"d","text":"6"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$$a_{7} - a_{4} = (7 - 4)d$.
d = 6/3 = 2.

Why not the others:
- **B:** d = (a_q − a_p)/(q − p): keep the order.
- **C:** (6)/3 = 2.
- **D:** Divide the difference by q − p = 3.

> a_m − a_n = (m − n)d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{5} = 1$ and $a_{9} = -3$. Find the common difference d.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−4"},{"key":"b","text":"1"},{"key":"c","text":"−1"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:PD.M2.10.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{5} = 1$ and $a_{9} = -3$. Find the common difference d.$j$ and x.options = $j$[{"key":"a","text":"−4"},{"key":"b","text":"1"},{"key":"c","text":"−1"},{"key":"d","text":"0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$a_{9} - a_{5} = (9 - 5)d$.
d = −4/4 = −1.

Why not the others:
- **A:** Divide the difference by q − p = 4.
- **B:** d = (a_q − a_p)/(q − p): keep the order.
- **D:** (−4)/4 = −1.

> a_m − a_n = (m − n)d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{2} = 9$ and $a_{10} = 25$. Find $a_1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"14"},{"key":"b","text":"7"},{"key":"c","text":"5"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:PD.M2.10.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{2} = 9$ and $a_{10} = 25$. Find $a_1$.$j$ and x.options = $j$[{"key":"a","text":"14"},{"key":"b","text":"7"},{"key":"c","text":"5"},{"key":"d","text":"9"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$d = 2 (from the two terms).
$a_1 = a_{2} - 1d$ = 7.

Why not the others:
- **A:** A common slip value — recheck each step.
- **C:** a₁ = a_p − (p − 1)d.
- **D:** That is a₂.

> a_m − a_n = (m − n)d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{5} = 1$ and $a_{10} = -4$. Find $a_1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"1"},{"key":"c","text":"4"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:PD.M2.10.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{5} = 1$ and $a_{10} = -4$. Find $a_1$.$j$ and x.options = $j$[{"key":"a","text":"6"},{"key":"b","text":"1"},{"key":"c","text":"4"},{"key":"d","text":"5"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$d = −1 (from the two terms).
$a_1 = a_{5} - 4d$ = 5.

Why not the others:
- **A:** a₁ = a_p − (p − 1)d.
- **B:** That is a_p itself.
- **C:** That is a₂.

> a_m − a_n = (m − n)d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{3} = 5$ and $a_{6} = 8$. Find the common difference d.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"−1"},{"key":"c","text":"3"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:PD.M2.10.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{3} = 5$ and $a_{6} = 8$. Find the common difference d.$j$ and x.options = $j$[{"key":"a","text":"1"},{"key":"b","text":"−1"},{"key":"c","text":"3"},{"key":"d","text":"2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$$a_{6} - a_{3} = (6 - 3)d$.
d = 3/3 = 1.

Why not the others:
- **B:** d = (a_q − a_p)/(q − p): keep the order.
- **C:** Divide the difference by q − p = 3.
- **D:** (3)/3 = 1.

> a_m − a_n = (m − n)d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{4} = 10$ and $a_{8} = 14$. Find $a_1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"7"},{"key":"c","text":"10"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:PD.M2.10.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{4} = 10$ and $a_{8} = 14$. Find $a_1$.$j$ and x.options = $j$[{"key":"a","text":"6"},{"key":"b","text":"7"},{"key":"c","text":"10"},{"key":"d","text":"8"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$d = 1 (from the two terms).
$a_1 = a_{4} - 3d$ = 7.

Why not the others:
- **A:** a₁ = a_p − (p − 1)d.
- **C:** That is a_p itself.
- **D:** That is a₂.

> a_m − a_n = (m − n)d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{2} = -2$ and $a_{9} = 12$. Find the common difference d.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"−2"},{"key":"c","text":"14"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:PD.M2.10.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{2} = -2$ and $a_{9} = 12$. Find the common difference d.$j$ and x.options = $j$[{"key":"a","text":"3"},{"key":"b","text":"−2"},{"key":"c","text":"14"},{"key":"d","text":"2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$$a_{9} - a_{2} = (9 - 2)d$.
d = 14/7 = 2.

Why not the others:
- **A:** (14)/7 = 2.
- **B:** d = (a_q − a_p)/(q − p): keep the order.
- **C:** Divide the difference by q − p = 7.

> a_m − a_n = (m − n)d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{3} = 5$ and $a_{9} = 17$. Find the common difference d.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"12"},{"key":"b","text":"2"},{"key":"c","text":"−2"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:PD.M2.10.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{3} = 5$ and $a_{9} = 17$. Find the common difference d.$j$ and x.options = $j$[{"key":"a","text":"12"},{"key":"b","text":"2"},{"key":"c","text":"−2"},{"key":"d","text":"3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$a_{9} - a_{3} = (9 - 3)d$.
d = 12/6 = 2.

Why not the others:
- **A:** Divide the difference by q − p = 6.
- **C:** d = (a_q − a_p)/(q − p): keep the order.
- **D:** (12)/6 = 2.

> a_m − a_n = (m − n)d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{4} = -8$ and $a_{6} = -14$. Find the common difference d.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−6"},{"key":"b","text":"−2"},{"key":"c","text":"−3"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:PD.M2.10.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{4} = -8$ and $a_{6} = -14$. Find the common difference d.$j$ and x.options = $j$[{"key":"a","text":"−6"},{"key":"b","text":"−2"},{"key":"c","text":"−3"},{"key":"d","text":"3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$a_{6} - a_{4} = (6 - 4)d$.
d = −6/2 = −3.

Why not the others:
- **A:** Divide the difference by q − p = 2.
- **B:** (−6)/2 = −3.
- **D:** d = (a_q − a_p)/(q − p): keep the order.

> a_m − a_n = (m − n)d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{3} = 7$ and $a_{6} = 13$. Find $a_1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"7"},{"key":"c","text":"3"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:PD.M2.10.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{3} = 7$ and $a_{6} = 13$. Find $a_1$.$j$ and x.options = $j$[{"key":"a","text":"5"},{"key":"b","text":"7"},{"key":"c","text":"3"},{"key":"d","text":"1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$d = 2 (from the two terms).
$a_1 = a_{3} - 2d$ = 3.

Why not the others:
- **A:** That is a₂.
- **B:** That is a_p itself.
- **D:** a₁ = a_p − (p − 1)d.

> a_m − a_n = (m − n)d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{4} = 19$ and $a_{9} = 39$. Find $a_1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"11"},{"key":"b","text":"7"},{"key":"c","text":"19"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:PD.M2.10.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{4} = 19$ and $a_{9} = 39$. Find $a_1$.$j$ and x.options = $j$[{"key":"a","text":"11"},{"key":"b","text":"7"},{"key":"c","text":"19"},{"key":"d","text":"3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$d = 4 (from the two terms).
$a_1 = a_{4} - 3d$ = 7.

Why not the others:
- **A:** That is a₂.
- **C:** That is a_p itself.
- **D:** a₁ = a_p − (p − 1)d.

> a_m − a_n = (m − n)d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{5} = 11$ and $a_{6} = 12$. Find $a_1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"6"},{"key":"c","text":"11"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:PD.M2.10.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{5} = 11$ and $a_{6} = 12$. Find $a_1$.$j$ and x.options = $j$[{"key":"a","text":"8"},{"key":"b","text":"6"},{"key":"c","text":"11"},{"key":"d","text":"7"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$d = 1 (from the two terms).
$a_1 = a_{5} - 4d$ = 7.

Why not the others:
- **A:** That is a₂.
- **B:** a₁ = a_p − (p − 1)d.
- **C:** That is a_p itself.

> a_m − a_n = (m − n)d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{2} = 2$ and $a_{9} = 16$. Find $a_1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−2"},{"key":"b","text":"2"},{"key":"c","text":"0"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:PD.M2.10.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{2} = 2$ and $a_{9} = 16$. Find $a_1$.$j$ and x.options = $j$[{"key":"a","text":"−2"},{"key":"b","text":"2"},{"key":"c","text":"0"},{"key":"d","text":"1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$d = 2 (from the two terms).
$a_1 = a_{2} - 1d$ = 0.

Why not the others:
- **A:** a₁ = a_p − (p − 1)d.
- **B:** That is a₂.
- **D:** A common slip value — recheck each step.

> a_m − a_n = (m − n)d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{2} = 1$ and $a_{10} = -7$. Find $a_1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"1"},{"key":"c","text":"2"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:PD.M2.10.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{2} = 1$ and $a_{10} = -7$. Find $a_1$.$j$ and x.options = $j$[{"key":"a","text":"3"},{"key":"b","text":"1"},{"key":"c","text":"2"},{"key":"d","text":"4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$d = −1 (from the two terms).
$a_1 = a_{2} - 1d$ = 2.

Why not the others:
- **A:** a₁ = a_p − (p − 1)d.
- **B:** That is a₂.
- **D:** A common slip value — recheck each step.

> a_m − a_n = (m − n)d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{5} = 14$ and $a_{6} = 17$. Find $a_1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"14"},{"key":"c","text":"2"},{"key":"d","text":"−1"}]$j$::jsonb, 'engine:PD.M2.10.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{5} = 14$ and $a_{6} = 17$. Find $a_1$.$j$ and x.options = $j$[{"key":"a","text":"5"},{"key":"b","text":"14"},{"key":"c","text":"2"},{"key":"d","text":"−1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$d = 3 (from the two terms).
$a_1 = a_{5} - 4d$ = 2.

Why not the others:
- **A:** That is a₂.
- **B:** That is a_p itself.
- **D:** a₁ = a_p − (p − 1)d.

> a_m − a_n = (m − n)d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{3} = 13$ and $a_{8} = 33$. Find the common difference d.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"20"},{"key":"c","text":"−4"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:PD.M2.10.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{3} = 13$ and $a_{8} = 33$. Find the common difference d.$j$ and x.options = $j$[{"key":"a","text":"5"},{"key":"b","text":"20"},{"key":"c","text":"−4"},{"key":"d","text":"4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$$a_{8} - a_{3} = (8 - 3)d$.
d = 20/5 = 4.

Why not the others:
- **A:** (20)/5 = 4.
- **B:** Divide the difference by q − p = 5.
- **C:** d = (a_q − a_p)/(q − p): keep the order.

> a_m − a_n = (m − n)d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{5} = -6$ and $a_{6} = -8$. Find the common difference d.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"−4"},{"key":"c","text":"−2"},{"key":"d","text":"−1"}]$j$::jsonb, 'engine:PD.M2.10.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{5} = -6$ and $a_{6} = -8$. Find the common difference d.$j$ and x.options = $j$[{"key":"a","text":"2"},{"key":"b","text":"−4"},{"key":"c","text":"−2"},{"key":"d","text":"−1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$a_{6} - a_{5} = (6 - 5)d$.
d = −2/1 = −2.

Why not the others:
- **A:** d = (a_q − a_p)/(q − p): keep the order.
- **B:** A common slip value — recheck each step.
- **D:** (−2)/1 = −2.

> a_m − a_n = (m − n)d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{5} = -2$ and $a_{9} = -10$. Find $a_1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"−2"},{"key":"c","text":"4"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:PD.M2.10.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{5} = -2$ and $a_{9} = -10$. Find $a_1$.$j$ and x.options = $j$[{"key":"a","text":"8"},{"key":"b","text":"−2"},{"key":"c","text":"4"},{"key":"d","text":"6"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$d = −2 (from the two terms).
$a_1 = a_{5} - 4d$ = 6.

Why not the others:
- **A:** a₁ = a_p − (p − 1)d.
- **B:** That is a_p itself.
- **C:** That is a₂.

> a_m − a_n = (m − n)d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{5} = -12$ and $a_{6} = -15$. Find $a_1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0"},{"key":"b","text":"−3"},{"key":"c","text":"3"},{"key":"d","text":"−12"}]$j$::jsonb, 'engine:PD.M2.10.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{5} = -12$ and $a_{6} = -15$. Find $a_1$.$j$ and x.options = $j$[{"key":"a","text":"0"},{"key":"b","text":"−3"},{"key":"c","text":"3"},{"key":"d","text":"−12"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$d = −3 (from the two terms).
$a_1 = a_{5} - 4d$ = 0.

Why not the others:
- **B:** That is a₂.
- **C:** a₁ = a_p − (p − 1)d.
- **D:** That is a_p itself.

> a_m − a_n = (m − n)d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{5} = 2$ and $a_{6} = 1$. Find $a_1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"7"},{"key":"c","text":"2"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:PD.M2.10.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{5} = 2$ and $a_{6} = 1$. Find $a_1$.$j$ and x.options = $j$[{"key":"a","text":"6"},{"key":"b","text":"7"},{"key":"c","text":"2"},{"key":"d","text":"5"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$d = −1 (from the two terms).
$a_1 = a_{5} - 4d$ = 6.

Why not the others:
- **B:** a₁ = a_p − (p − 1)d.
- **C:** That is a_p itself.
- **D:** That is a₂.

> a_m − a_n = (m − n)d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{3} = 3$ and $a_{9} = 9$. Find the common difference d.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−1"},{"key":"b","text":"1"},{"key":"c","text":"2"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:PD.M2.10.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{3} = 3$ and $a_{9} = 9$. Find the common difference d.$j$ and x.options = $j$[{"key":"a","text":"−1"},{"key":"b","text":"1"},{"key":"c","text":"2"},{"key":"d","text":"6"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$a_{9} - a_{3} = (9 - 3)d$.
d = 6/6 = 1.

Why not the others:
- **A:** d = (a_q − a_p)/(q − p): keep the order.
- **C:** (6)/6 = 1.
- **D:** Divide the difference by q − p = 6.

> a_m − a_n = (m − n)d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence $a_{4} = 6$ and $a_{9} = 16$. Find $a_1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0"},{"key":"b","text":"6"},{"key":"c","text":"−2"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:PD.M2.10.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In an arithmetic sequence $a_{4} = 6$ and $a_{9} = 16$. Find $a_1$.$j$ and x.options = $j$[{"key":"a","text":"0"},{"key":"b","text":"6"},{"key":"c","text":"−2"},{"key":"d","text":"2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$d = 2 (from the two terms).
$a_1 = a_{4} - 3d$ = 0.

Why not the others:
- **B:** That is a_p itself.
- **C:** a₁ = a_p − (p − 1)d.
- **D:** That is a₂.

> a_m − a_n = (m − n)d.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$An arithmetic sequence has $a_1 = 19$, $d = -2$. For which n is $S_n$ largest?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"20"},{"key":"b","text":"9"},{"key":"c","text":"11"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:PD.M2.10.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$An arithmetic sequence has $a_1 = 19$, $d = -2$. For which n is $S_n$ largest?$j$ and x.options = $j$[{"key":"a","text":"20"},{"key":"b","text":"9"},{"key":"c","text":"11"},{"key":"d","text":"10"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$aₙ = 19 + (n − 1)(−2); it is positive up to n = 10 and negative after.
Last positive term is term 10 → Sₙ is largest at n = 10.

Why not the others:
- **A:** Sₙ is largest at the last POSITIVE term.
- **B:** The n-th term is still positive: include it.
- **C:** The next term is negative: adding it makes S smaller.

> d < 0: Sₙ is largest when you stop at the last positive term.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$An arithmetic sequence has $a_1 = 15$, $d = -2$. For which n is $S_n$ largest?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"7"},{"key":"b","text":"8"},{"key":"c","text":"9"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:PD.M2.10.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$An arithmetic sequence has $a_1 = 15$, $d = -2$. For which n is $S_n$ largest?$j$ and x.options = $j$[{"key":"a","text":"7"},{"key":"b","text":"8"},{"key":"c","text":"9"},{"key":"d","text":"16"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$aₙ = 15 + (n − 1)(−2); it is positive up to n = 8 and negative after.
Last positive term is term 8 → Sₙ is largest at n = 8.

Why not the others:
- **A:** The n-th term is still positive: include it.
- **C:** The next term is negative: adding it makes S smaller.
- **D:** Sₙ is largest at the last POSITIVE term.

> d < 0: Sₙ is largest when you stop at the last positive term.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$An arithmetic sequence has $a_1 = 21$, $d = -4$. For which n is $S_n$ largest?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"5"},{"key":"b","text":"12"},{"key":"c","text":"7"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:PD.M2.10.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$An arithmetic sequence has $a_1 = 21$, $d = -4$. For which n is $S_n$ largest?$j$ and x.options = $j$[{"key":"a","text":"5"},{"key":"b","text":"12"},{"key":"c","text":"7"},{"key":"d","text":"6"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$aₙ = 21 + (n − 1)(−4); it is positive up to n = 6 and negative after.
Last positive term is term 6 → Sₙ is largest at n = 6.

Why not the others:
- **A:** The n-th term is still positive: include it.
- **B:** Sₙ is largest at the last POSITIVE term.
- **C:** The next term is negative: adding it makes S smaller.

> d < 0: Sₙ is largest when you stop at the last positive term.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$An arithmetic sequence has $a_1 = 20$, $d = -3$. For which n is $S_n$ largest?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"8"},{"key":"b","text":"7"},{"key":"c","text":"14"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:PD.M2.10.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$An arithmetic sequence has $a_1 = 20$, $d = -3$. For which n is $S_n$ largest?$j$ and x.options = $j$[{"key":"a","text":"8"},{"key":"b","text":"7"},{"key":"c","text":"14"},{"key":"d","text":"6"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$aₙ = 20 + (n − 1)(−3); it is positive up to n = 7 and negative after.
Last positive term is term 7 → Sₙ is largest at n = 7.

Why not the others:
- **A:** The next term is negative: adding it makes S smaller.
- **C:** Sₙ is largest at the last POSITIVE term.
- **D:** The n-th term is still positive: include it.

> d < 0: Sₙ is largest when you stop at the last positive term.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$An arithmetic sequence has $a_1 = 23$, $d = -3$. For which n is $S_n$ largest?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"7"},{"key":"b","text":"16"},{"key":"c","text":"8"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:PD.M2.10.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$An arithmetic sequence has $a_1 = 23$, $d = -3$. For which n is $S_n$ largest?$j$ and x.options = $j$[{"key":"a","text":"7"},{"key":"b","text":"16"},{"key":"c","text":"8"},{"key":"d","text":"9"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$aₙ = 23 + (n − 1)(−3); it is positive up to n = 8 and negative after.
Last positive term is term 8 → Sₙ is largest at n = 8.

Why not the others:
- **A:** The n-th term is still positive: include it.
- **B:** Sₙ is largest at the last POSITIVE term.
- **D:** The next term is negative: adding it makes S smaller.

> d < 0: Sₙ is largest when you stop at the last positive term.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$An arithmetic sequence has $a_1 = 25$, $d = -4$. For which n is $S_n$ largest?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"14"},{"key":"b","text":"8"},{"key":"c","text":"7"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:PD.M2.10.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$An arithmetic sequence has $a_1 = 25$, $d = -4$. For which n is $S_n$ largest?$j$ and x.options = $j$[{"key":"a","text":"14"},{"key":"b","text":"8"},{"key":"c","text":"7"},{"key":"d","text":"6"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$aₙ = 25 + (n − 1)(−4); it is positive up to n = 7 and negative after.
Last positive term is term 7 → Sₙ is largest at n = 7.

Why not the others:
- **A:** Sₙ is largest at the last POSITIVE term.
- **B:** The next term is negative: adding it makes S smaller.
- **D:** The n-th term is still positive: include it.

> d < 0: Sₙ is largest when you stop at the last positive term.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$An arithmetic sequence has $a_1 = 27$, $d = -5$. For which n is $S_n$ largest?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"12"},{"key":"b","text":"6"},{"key":"c","text":"7"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:PD.M2.10.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$An arithmetic sequence has $a_1 = 27$, $d = -5$. For which n is $S_n$ largest?$j$ and x.options = $j$[{"key":"a","text":"12"},{"key":"b","text":"6"},{"key":"c","text":"7"},{"key":"d","text":"5"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$aₙ = 27 + (n − 1)(−5); it is positive up to n = 6 and negative after.
Last positive term is term 6 → Sₙ is largest at n = 6.

Why not the others:
- **A:** Sₙ is largest at the last POSITIVE term.
- **C:** The next term is negative: adding it makes S smaller.
- **D:** The n-th term is still positive: include it.

> d < 0: Sₙ is largest when you stop at the last positive term.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a geometric sequence $a_1 = 2$ and $q = -2$. Find $a_{4}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−4"},{"key":"b","text":"−16"},{"key":"c","text":"32"},{"key":"d","text":"−64"}]$j$::jsonb, 'engine:PD.M2.11.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 11) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a geometric sequence $a_1 = 2$ and $q = -2$. Find $a_{4}$.$j$ and x.options = $j$[{"key":"a","text":"−4"},{"key":"b","text":"−16"},{"key":"c","text":"32"},{"key":"d","text":"−64"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$aₙ = a₁qⁿ⁻¹ = 2 × (−2) to the power 3.
= −16.

Why not the others:
- **A:** That is arithmetic; multiply for geometric.
- **C:** aₙ = a₁qⁿ⁻¹.
- **D:** Only q is raised to the power.

> aₙ = a₁qⁿ⁻¹; Sₙ = a₁(1−qⁿ)/(1−q), q ≠ 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a geometric sequence $a_1 = -2$ and $q = 3$. Find $a_{5}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1296"},{"key":"b","text":"−486"},{"key":"c","text":"10"},{"key":"d","text":"−162"}]$j$::jsonb, 'engine:PD.M2.11.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 11) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a geometric sequence $a_1 = -2$ and $q = 3$. Find $a_{5}$.$j$ and x.options = $j$[{"key":"a","text":"1296"},{"key":"b","text":"−486"},{"key":"c","text":"10"},{"key":"d","text":"−162"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$aₙ = a₁qⁿ⁻¹ = −2 × (3) to the power 4.
= −162.

Why not the others:
- **A:** Only q is raised to the power.
- **B:** aₙ = a₁qⁿ⁻¹.
- **C:** That is arithmetic; multiply for geometric.

> aₙ = a₁qⁿ⁻¹; Sₙ = a₁(1−qⁿ)/(1−q), q ≠ 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a geometric sequence $a_1 = 2$ and $q = -2$. Find $S_{5}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−10"},{"key":"b","text":"10"},{"key":"c","text":"22"},{"key":"d","text":"32"}]$j$::jsonb, 'engine:PD.M2.11.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 11) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a geometric sequence $a_1 = 2$ and $q = -2$. Find $S_{5}$.$j$ and x.options = $j$[{"key":"a","text":"−10"},{"key":"b","text":"10"},{"key":"c","text":"22"},{"key":"d","text":"32"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Sₙ = a₁(1 − qⁿ)/(1 − q).
= 2(1 − (−2) to the power 5)/(1 − (−2)) = 22.

Why not the others:
- **A:** Sₙ uses qⁿ.
- **B:** Only when q = 1.
- **D:** That is aₙ, not the sum.

> aₙ = a₁qⁿ⁻¹; Sₙ = a₁(1−qⁿ)/(1−q), q ≠ 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a geometric sequence $a_1 = -2$ and $q = 2$. Find $S_{5}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−10"},{"key":"b","text":"−32"},{"key":"c","text":"−62"},{"key":"d","text":"−30"}]$j$::jsonb, 'engine:PD.M2.11.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 11) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a geometric sequence $a_1 = -2$ and $q = 2$. Find $S_{5}$.$j$ and x.options = $j$[{"key":"a","text":"−10"},{"key":"b","text":"−32"},{"key":"c","text":"−62"},{"key":"d","text":"−30"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Sₙ = a₁(1 − qⁿ)/(1 − q).
= −2(1 − (2) to the power 5)/(1 − (2)) = −62.

Why not the others:
- **A:** Only when q = 1.
- **B:** That is aₙ, not the sum.
- **D:** Sₙ uses qⁿ.

> aₙ = a₁qⁿ⁻¹; Sₙ = a₁(1−qⁿ)/(1−q), q ≠ 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a geometric sequence $a_1 = -1$ and $q = 2$. Find $a_{5}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−32"},{"key":"b","text":"16"},{"key":"c","text":"−16"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:PD.M2.11.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 11) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a geometric sequence $a_1 = -1$ and $q = 2$. Find $a_{5}$.$j$ and x.options = $j$[{"key":"a","text":"−32"},{"key":"b","text":"16"},{"key":"c","text":"−16"},{"key":"d","text":"7"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$aₙ = a₁qⁿ⁻¹ = −1 × (2) to the power 4.
= −16.

Why not the others:
- **A:** aₙ = a₁qⁿ⁻¹.
- **B:** Only q is raised to the power.
- **D:** That is arithmetic; multiply for geometric.

> aₙ = a₁qⁿ⁻¹; Sₙ = a₁(1−qⁿ)/(1−q), q ≠ 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a geometric sequence $a_1 = 2$ and $q = -2$. Find $a_{5}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"32"},{"key":"b","text":"−6"},{"key":"c","text":"−64"},{"key":"d","text":"256"}]$j$::jsonb, 'engine:PD.M2.11.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 11) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a geometric sequence $a_1 = 2$ and $q = -2$. Find $a_{5}$.$j$ and x.options = $j$[{"key":"a","text":"32"},{"key":"b","text":"−6"},{"key":"c","text":"−64"},{"key":"d","text":"256"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$aₙ = a₁qⁿ⁻¹ = 2 × (−2) to the power 4.
= 32.

Why not the others:
- **B:** That is arithmetic; multiply for geometric.
- **C:** aₙ = a₁qⁿ⁻¹.
- **D:** Only q is raised to the power.

> aₙ = a₁qⁿ⁻¹; Sₙ = a₁(1−qⁿ)/(1−q), q ≠ 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a geometric sequence $a_1 = 2$ and $q = 3$. Find $S_{4}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"8"},{"key":"b","text":"80"},{"key":"c","text":"54"},{"key":"d","text":"26"}]$j$::jsonb, 'engine:PD.M2.11.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 11) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a geometric sequence $a_1 = 2$ and $q = 3$. Find $S_{4}$.$j$ and x.options = $j$[{"key":"a","text":"8"},{"key":"b","text":"80"},{"key":"c","text":"54"},{"key":"d","text":"26"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Sₙ = a₁(1 − qⁿ)/(1 − q).
= 2(1 − (3) to the power 4)/(1 − (3)) = 80.

Why not the others:
- **A:** Only when q = 1.
- **C:** That is aₙ, not the sum.
- **D:** Sₙ uses qⁿ.

> aₙ = a₁qⁿ⁻¹; Sₙ = a₁(1−qⁿ)/(1−q), q ≠ 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a geometric sequence $a_1 = 2$ and $q = 3$. Find $a_{4}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"162"},{"key":"b","text":"216"},{"key":"c","text":"54"},{"key":"d","text":"11"}]$j$::jsonb, 'engine:PD.M2.11.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 11) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a geometric sequence $a_1 = 2$ and $q = 3$. Find $a_{4}$.$j$ and x.options = $j$[{"key":"a","text":"162"},{"key":"b","text":"216"},{"key":"c","text":"54"},{"key":"d","text":"11"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$aₙ = a₁qⁿ⁻¹ = 2 × (3) to the power 3.
= 54.

Why not the others:
- **A:** aₙ = a₁qⁿ⁻¹.
- **B:** Only q is raised to the power.
- **D:** That is arithmetic; multiply for geometric.

> aₙ = a₁qⁿ⁻¹; Sₙ = a₁(1−qⁿ)/(1−q), q ≠ 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a geometric sequence $a_1 = 1$ and $q = 3$. Find $S_{4}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"13"},{"key":"b","text":"4"},{"key":"c","text":"40"},{"key":"d","text":"27"}]$j$::jsonb, 'engine:PD.M2.11.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 11) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a geometric sequence $a_1 = 1$ and $q = 3$. Find $S_{4}$.$j$ and x.options = $j$[{"key":"a","text":"13"},{"key":"b","text":"4"},{"key":"c","text":"40"},{"key":"d","text":"27"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Sₙ = a₁(1 − qⁿ)/(1 − q).
= 1(1 − (3) to the power 4)/(1 − (3)) = 40.

Why not the others:
- **A:** Sₙ uses qⁿ.
- **B:** Only when q = 1.
- **D:** That is aₙ, not the sum.

> aₙ = a₁qⁿ⁻¹; Sₙ = a₁(1−qⁿ)/(1−q), q ≠ 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a geometric sequence $a_1 = -2$ and $q = 2$. Find $a_{3}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"16"},{"key":"b","text":"−16"},{"key":"c","text":"2"},{"key":"d","text":"−8"}]$j$::jsonb, 'engine:PD.M2.11.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 11) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a geometric sequence $a_1 = -2$ and $q = 2$. Find $a_{3}$.$j$ and x.options = $j$[{"key":"a","text":"16"},{"key":"b","text":"−16"},{"key":"c","text":"2"},{"key":"d","text":"−8"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$aₙ = a₁qⁿ⁻¹ = −2 × (2) to the power 2.
= −8.

Why not the others:
- **A:** Only q is raised to the power.
- **B:** aₙ = a₁qⁿ⁻¹.
- **C:** That is arithmetic; multiply for geometric.

> aₙ = a₁qⁿ⁻¹; Sₙ = a₁(1−qⁿ)/(1−q), q ≠ 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a geometric sequence $a_1 = -1$ and $q = -2$. Find $a_{4}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"8"},{"key":"b","text":"16"},{"key":"c","text":"−7"},{"key":"d","text":"−16"}]$j$::jsonb, 'engine:PD.M2.11.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 11) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a geometric sequence $a_1 = -1$ and $q = -2$. Find $a_{4}$.$j$ and x.options = $j$[{"key":"a","text":"8"},{"key":"b","text":"16"},{"key":"c","text":"−7"},{"key":"d","text":"−16"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$aₙ = a₁qⁿ⁻¹ = −1 × (−2) to the power 3.
= 8.

Why not the others:
- **B:** A common slip value — recheck each step.
- **C:** That is arithmetic; multiply for geometric.
- **D:** aₙ = a₁qⁿ⁻¹.

> aₙ = a₁qⁿ⁻¹; Sₙ = a₁(1−qⁿ)/(1−q), q ≠ 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a geometric sequence $a_1 = -1$ and $q = -2$. Find $a_{3}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−5"},{"key":"b","text":"4"},{"key":"c","text":"−4"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:PD.M2.11.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 11) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a geometric sequence $a_1 = -1$ and $q = -2$. Find $a_{3}$.$j$ and x.options = $j$[{"key":"a","text":"−5"},{"key":"b","text":"4"},{"key":"c","text":"−4"},{"key":"d","text":"8"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$aₙ = a₁qⁿ⁻¹ = −1 × (−2) to the power 2.
= −4.

Why not the others:
- **A:** That is arithmetic; multiply for geometric.
- **B:** Only q is raised to the power.
- **D:** aₙ = a₁qⁿ⁻¹.

> aₙ = a₁qⁿ⁻¹; Sₙ = a₁(1−qⁿ)/(1−q), q ≠ 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a geometric sequence $a_1 = 3$ and $q = 2$. Find $S_{5}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"93"},{"key":"b","text":"48"},{"key":"c","text":"15"},{"key":"d","text":"45"}]$j$::jsonb, 'engine:PD.M2.11.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 11) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a geometric sequence $a_1 = 3$ and $q = 2$. Find $S_{5}$.$j$ and x.options = $j$[{"key":"a","text":"93"},{"key":"b","text":"48"},{"key":"c","text":"15"},{"key":"d","text":"45"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Sₙ = a₁(1 − qⁿ)/(1 − q).
= 3(1 − (2) to the power 5)/(1 − (2)) = 93.

Why not the others:
- **B:** That is aₙ, not the sum.
- **C:** Only when q = 1.
- **D:** Sₙ uses qⁿ.

> aₙ = a₁qⁿ⁻¹; Sₙ = a₁(1−qⁿ)/(1−q), q ≠ 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a geometric sequence $a_1 = 3$ and $q = -2$. Find $a_{3}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−1"},{"key":"b","text":"12"},{"key":"c","text":"−24"},{"key":"d","text":"36"}]$j$::jsonb, 'engine:PD.M2.11.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 11) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a geometric sequence $a_1 = 3$ and $q = -2$. Find $a_{3}$.$j$ and x.options = $j$[{"key":"a","text":"−1"},{"key":"b","text":"12"},{"key":"c","text":"−24"},{"key":"d","text":"36"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$aₙ = a₁qⁿ⁻¹ = 3 × (−2) to the power 2.
= 12.

Why not the others:
- **A:** That is arithmetic; multiply for geometric.
- **C:** aₙ = a₁qⁿ⁻¹.
- **D:** Only q is raised to the power.

> aₙ = a₁qⁿ⁻¹; Sₙ = a₁(1−qⁿ)/(1−q), q ≠ 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a geometric sequence $a_1 = 1$ and $q = 3$. Find $S_{6}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"364"},{"key":"b","text":"6"},{"key":"c","text":"121"},{"key":"d","text":"243"}]$j$::jsonb, 'engine:PD.M2.11.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 11) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a geometric sequence $a_1 = 1$ and $q = 3$. Find $S_{6}$.$j$ and x.options = $j$[{"key":"a","text":"364"},{"key":"b","text":"6"},{"key":"c","text":"121"},{"key":"d","text":"243"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Sₙ = a₁(1 − qⁿ)/(1 − q).
= 1(1 − (3) to the power 6)/(1 − (3)) = 364.

Why not the others:
- **B:** Only when q = 1.
- **C:** Sₙ uses qⁿ.
- **D:** That is aₙ, not the sum.

> aₙ = a₁qⁿ⁻¹; Sₙ = a₁(1−qⁿ)/(1−q), q ≠ 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a geometric sequence $a_1 = 1$ and $q = 3$. Find $S_{3}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"9"},{"key":"b","text":"3"},{"key":"c","text":"13"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:PD.M2.11.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 11) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a geometric sequence $a_1 = 1$ and $q = 3$. Find $S_{3}$.$j$ and x.options = $j$[{"key":"a","text":"9"},{"key":"b","text":"3"},{"key":"c","text":"13"},{"key":"d","text":"4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Sₙ = a₁(1 − qⁿ)/(1 − q).
= 1(1 − (3) to the power 3)/(1 − (3)) = 13.

Why not the others:
- **A:** That is aₙ, not the sum.
- **B:** Only when q = 1.
- **D:** Sₙ uses qⁿ.

> aₙ = a₁qⁿ⁻¹; Sₙ = a₁(1−qⁿ)/(1−q), q ≠ 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a geometric sequence $a_1 = 1$ and $q = 2$. Find $a_{4}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"4"},{"key":"b","text":"8"},{"key":"c","text":"16"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:PD.M2.11.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 11) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a geometric sequence $a_1 = 1$ and $q = 2$. Find $a_{4}$.$j$ and x.options = $j$[{"key":"a","text":"4"},{"key":"b","text":"8"},{"key":"c","text":"16"},{"key":"d","text":"7"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$aₙ = a₁qⁿ⁻¹ = 1 × (2) to the power 3.
= 8.

Why not the others:
- **A:** A common slip value — recheck each step.
- **C:** aₙ = a₁qⁿ⁻¹.
- **D:** That is arithmetic; multiply for geometric.

> aₙ = a₁qⁿ⁻¹; Sₙ = a₁(1−qⁿ)/(1−q), q ≠ 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a geometric sequence $a_1 = -2$ and $q = -2$. Find $a_{5}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−10"},{"key":"b","text":"256"},{"key":"c","text":"−32"},{"key":"d","text":"64"}]$j$::jsonb, 'engine:PD.M2.11.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 11) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a geometric sequence $a_1 = -2$ and $q = -2$. Find $a_{5}$.$j$ and x.options = $j$[{"key":"a","text":"−10"},{"key":"b","text":"256"},{"key":"c","text":"−32"},{"key":"d","text":"64"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$aₙ = a₁qⁿ⁻¹ = −2 × (−2) to the power 4.
= −32.

Why not the others:
- **A:** That is arithmetic; multiply for geometric.
- **B:** Only q is raised to the power.
- **D:** aₙ = a₁qⁿ⁻¹.

> aₙ = a₁qⁿ⁻¹; Sₙ = a₁(1−qⁿ)/(1−q), q ≠ 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a geometric sequence $a_1 = 1$ and $q = -2$. Find $S_{6}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−32"},{"key":"b","text":"11"},{"key":"c","text":"−21"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:PD.M2.11.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 11) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a geometric sequence $a_1 = 1$ and $q = -2$. Find $S_{6}$.$j$ and x.options = $j$[{"key":"a","text":"−32"},{"key":"b","text":"11"},{"key":"c","text":"−21"},{"key":"d","text":"6"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Sₙ = a₁(1 − qⁿ)/(1 − q).
= 1(1 − (−2) to the power 6)/(1 − (−2)) = −21.

Why not the others:
- **A:** That is aₙ, not the sum.
- **B:** Sₙ uses qⁿ.
- **D:** Only when q = 1.

> aₙ = a₁qⁿ⁻¹; Sₙ = a₁(1−qⁿ)/(1−q), q ≠ 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a geometric sequence $a_1 = 1$ and $q = 2$. Find $S_{5}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"31"},{"key":"b","text":"16"},{"key":"c","text":"5"},{"key":"d","text":"15"}]$j$::jsonb, 'engine:PD.M2.11.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 11) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a geometric sequence $a_1 = 1$ and $q = 2$. Find $S_{5}$.$j$ and x.options = $j$[{"key":"a","text":"31"},{"key":"b","text":"16"},{"key":"c","text":"5"},{"key":"d","text":"15"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Sₙ = a₁(1 − qⁿ)/(1 − q).
= 1(1 − (2) to the power 5)/(1 − (2)) = 31.

Why not the others:
- **B:** That is aₙ, not the sum.
- **C:** Only when q = 1.
- **D:** Sₙ uses qⁿ.

> aₙ = a₁qⁿ⁻¹; Sₙ = a₁(1−qⁿ)/(1−q), q ≠ 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a geometric sequence $a_1 = 3$ and $q = 3$. Find $a_{3}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"9"},{"key":"b","text":"54"},{"key":"c","text":"81"},{"key":"d","text":"27"}]$j$::jsonb, 'engine:PD.M2.11.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 11) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a geometric sequence $a_1 = 3$ and $q = 3$. Find $a_{3}$.$j$ and x.options = $j$[{"key":"a","text":"9"},{"key":"b","text":"54"},{"key":"c","text":"81"},{"key":"d","text":"27"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$aₙ = a₁qⁿ⁻¹ = 3 × (3) to the power 2.
= 27.

Why not the others:
- **A:** That is arithmetic; multiply for geometric.
- **B:** A common slip value — recheck each step.
- **C:** aₙ = a₁qⁿ⁻¹.

> aₙ = a₁qⁿ⁻¹; Sₙ = a₁(1−qⁿ)/(1−q), q ≠ 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a geometric sequence $a_1 = 2$ and $q = -2$. Find $S_{3}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"6"},{"key":"b","text":"−2"},{"key":"c","text":"12"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:PD.M2.11.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 11) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a geometric sequence $a_1 = 2$ and $q = -2$. Find $S_{3}$.$j$ and x.options = $j$[{"key":"a","text":"6"},{"key":"b","text":"−2"},{"key":"c","text":"12"},{"key":"d","text":"8"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Sₙ = a₁(1 − qⁿ)/(1 − q).
= 2(1 − (−2) to the power 3)/(1 − (−2)) = 6.

Why not the others:
- **B:** Sₙ uses qⁿ.
- **C:** A common slip value — recheck each step.
- **D:** That is aₙ, not the sum.

> aₙ = a₁qⁿ⁻¹; Sₙ = a₁(1−qⁿ)/(1−q), q ≠ 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a geometric sequence $a_1 = 1$ and $q = 3$. Find $a_{5}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"81"},{"key":"b","text":"13"},{"key":"c","text":"162"},{"key":"d","text":"243"}]$j$::jsonb, 'engine:PD.M2.11.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 11) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a geometric sequence $a_1 = 1$ and $q = 3$. Find $a_{5}$.$j$ and x.options = $j$[{"key":"a","text":"81"},{"key":"b","text":"13"},{"key":"c","text":"162"},{"key":"d","text":"243"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$aₙ = a₁qⁿ⁻¹ = 1 × (3) to the power 4.
= 81.

Why not the others:
- **B:** That is arithmetic; multiply for geometric.
- **C:** A common slip value — recheck each step.
- **D:** aₙ = a₁qⁿ⁻¹.

> aₙ = a₁qⁿ⁻¹; Sₙ = a₁(1−qⁿ)/(1−q), q ≠ 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a geometric sequence $a_1 = -1$ and $q = -2$. Find $S_{5}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"5"},{"key":"b","text":"−5"},{"key":"c","text":"−16"},{"key":"d","text":"−11"}]$j$::jsonb, 'engine:PD.M2.11.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 11) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a geometric sequence $a_1 = -1$ and $q = -2$. Find $S_{5}$.$j$ and x.options = $j$[{"key":"a","text":"5"},{"key":"b","text":"−5"},{"key":"c","text":"−16"},{"key":"d","text":"−11"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Sₙ = a₁(1 − qⁿ)/(1 − q).
= −1(1 − (−2) to the power 5)/(1 − (−2)) = −11.

Why not the others:
- **A:** Sₙ uses qⁿ.
- **B:** Only when q = 1.
- **C:** That is aₙ, not the sum.

> aₙ = a₁qⁿ⁻¹; Sₙ = a₁(1−qⁿ)/(1−q), q ≠ 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The sum to infinity of $1 + \frac12 + \frac14 + \frac18 + \cdots$ is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"∞"},{"key":"b","text":"3/2"},{"key":"c","text":"2"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:PD.M2.11.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 11) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The sum to infinity of $1 + \frac12 + \frac14 + \frac18 + \cdots$ is:$j$ and x.options = $j$[{"key":"a","text":"∞"},{"key":"b","text":"3/2"},{"key":"c","text":"2"},{"key":"d","text":"1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$S∞ = a₁/(1 − q) for |q| < 1.

Why not the others:
- **A:** |q| < 1, so the sum is finite.
- **B:** Add more terms: it passes 3/2.
- **D:** S = a₁/(1 − q) = 1/(1/2) = 2.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A circle has centre (−1, 2) and passes through (5, 10). Its equation is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$(x + 1)^2 + (y - 2)^2 = 14$"},{"key":"b","text":"$(x + 1)^2 + (y - 2)^2 = 100$"},{"key":"c","text":"$(x - 1)^2 + (y + 2)^2 = 100$"},{"key":"d","text":"$(x + 1)^2 + (y - 2)^2 = 10$"}]$j$::jsonb, 'engine:PD.M3.2.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A circle has centre (−1, 2) and passes through (5, 10). Its equation is:$j$ and x.options = $j$[{"key":"a","text":"$(x + 1)^2 + (y - 2)^2 = 14$"},{"key":"b","text":"$(x + 1)^2 + (y - 2)^2 = 100$"},{"key":"c","text":"$(x - 1)^2 + (y + 2)^2 = 100$"},{"key":"d","text":"$(x + 1)^2 + (y - 2)^2 = 10$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$r = √(6² + 8²) = 10.
$(x + 1)^2 + (y - 2)^2 = 100$.

Why not the others:
- **A:** r = √(Δx² + Δy²) = 10.
- **C:** Centre (a, b) gives (x − a)² + (y − b)².
- **D:** The right side is r², not r.

> Standard form (x − a)² + (y − b)² = r².$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A circle has centre (−4, 1) and passes through (2, 9). Its equation is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$(x + 4)^2 + (y - 1)^2 = 10$"},{"key":"b","text":"$(x - 4)^2 + (y + 1)^2 = 100$"},{"key":"c","text":"$(x + 4)^2 + (y - 1)^2 = 100$"},{"key":"d","text":"$(x + 4)^2 + (y - 1)^2 = 14$"}]$j$::jsonb, 'engine:PD.M3.2.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A circle has centre (−4, 1) and passes through (2, 9). Its equation is:$j$ and x.options = $j$[{"key":"a","text":"$(x + 4)^2 + (y - 1)^2 = 10$"},{"key":"b","text":"$(x - 4)^2 + (y + 1)^2 = 100$"},{"key":"c","text":"$(x + 4)^2 + (y - 1)^2 = 100$"},{"key":"d","text":"$(x + 4)^2 + (y - 1)^2 = 14$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$r = √(6² + 8²) = 10.
$(x + 4)^2 + (y - 1)^2 = 100$.

Why not the others:
- **A:** The right side is r², not r.
- **B:** Centre (a, b) gives (x − a)² + (y − b)².
- **D:** r = √(Δx² + Δy²) = 10.

> Standard form (x − a)² + (y − b)² = r².$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A circle has centre (2, 1) and passes through (5, 5). Its equation is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$(x - 2)^2 + (y - 1)^2 = 7$"},{"key":"b","text":"$(x + 2)^2 + (y + 1)^2 = 25$"},{"key":"c","text":"$(x - 2)^2 + (y - 1)^2 = 25$"},{"key":"d","text":"$(x - 2)^2 + (y - 1)^2 = 5$"}]$j$::jsonb, 'engine:PD.M3.2.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A circle has centre (2, 1) and passes through (5, 5). Its equation is:$j$ and x.options = $j$[{"key":"a","text":"$(x - 2)^2 + (y - 1)^2 = 7$"},{"key":"b","text":"$(x + 2)^2 + (y + 1)^2 = 25$"},{"key":"c","text":"$(x - 2)^2 + (y - 1)^2 = 25$"},{"key":"d","text":"$(x - 2)^2 + (y - 1)^2 = 5$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$r = √(3² + 4²) = 5.
$(x - 2)^2 + (y - 1)^2 = 25$.

Why not the others:
- **A:** r = √(Δx² + Δy²) = 5.
- **B:** Centre (a, b) gives (x − a)² + (y − b)².
- **D:** The right side is r², not r.

> Standard form (x − a)² + (y − b)² = r².$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A circle has centre (−4, −2) and passes through (−1, 2). Its equation is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$(x + 4)^2 + (y + 2)^2 = 5$"},{"key":"b","text":"$(x - 4)^2 + (y - 2)^2 = 25$"},{"key":"c","text":"$(x + 4)^2 + (y + 2)^2 = 7$"},{"key":"d","text":"$(x + 4)^2 + (y + 2)^2 = 25$"}]$j$::jsonb, 'engine:PD.M3.2.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A circle has centre (−4, −2) and passes through (−1, 2). Its equation is:$j$ and x.options = $j$[{"key":"a","text":"$(x + 4)^2 + (y + 2)^2 = 5$"},{"key":"b","text":"$(x - 4)^2 + (y - 2)^2 = 25$"},{"key":"c","text":"$(x + 4)^2 + (y + 2)^2 = 7$"},{"key":"d","text":"$(x + 4)^2 + (y + 2)^2 = 25$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$r = √(3² + 4²) = 5.
$(x + 4)^2 + (y + 2)^2 = 25$.

Why not the others:
- **A:** The right side is r², not r.
- **B:** Centre (a, b) gives (x − a)² + (y − b)².
- **C:** r = √(Δx² + Δy²) = 5.

> Standard form (x − a)² + (y − b)² = r².$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A circle has centre (−2, −2) and passes through (4, 6). Its equation is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$(x + 2)^2 + (y + 2)^2 = 14$"},{"key":"b","text":"$(x + 2)^2 + (y + 2)^2 = 10$"},{"key":"c","text":"$(x - 2)^2 + (y - 2)^2 = 100$"},{"key":"d","text":"$(x + 2)^2 + (y + 2)^2 = 100$"}]$j$::jsonb, 'engine:PD.M3.2.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A circle has centre (−2, −2) and passes through (4, 6). Its equation is:$j$ and x.options = $j$[{"key":"a","text":"$(x + 2)^2 + (y + 2)^2 = 14$"},{"key":"b","text":"$(x + 2)^2 + (y + 2)^2 = 10$"},{"key":"c","text":"$(x - 2)^2 + (y - 2)^2 = 100$"},{"key":"d","text":"$(x + 2)^2 + (y + 2)^2 = 100$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$r = √(6² + 8²) = 10.
$(x + 2)^2 + (y + 2)^2 = 100$.

Why not the others:
- **A:** r = √(Δx² + Δy²) = 10.
- **B:** The right side is r², not r.
- **C:** Centre (a, b) gives (x − a)² + (y − b)².

> Standard form (x − a)² + (y − b)² = r².$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A circle has centre (−2, −4) and passes through (4, 4). Its equation is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$(x - 2)^2 + (y - 4)^2 = 100$"},{"key":"b","text":"$(x + 2)^2 + (y + 4)^2 = 14$"},{"key":"c","text":"$(x + 2)^2 + (y + 4)^2 = 100$"},{"key":"d","text":"$(x + 2)^2 + (y + 4)^2 = 10$"}]$j$::jsonb, 'engine:PD.M3.2.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A circle has centre (−2, −4) and passes through (4, 4). Its equation is:$j$ and x.options = $j$[{"key":"a","text":"$(x - 2)^2 + (y - 4)^2 = 100$"},{"key":"b","text":"$(x + 2)^2 + (y + 4)^2 = 14$"},{"key":"c","text":"$(x + 2)^2 + (y + 4)^2 = 100$"},{"key":"d","text":"$(x + 2)^2 + (y + 4)^2 = 10$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$r = √(6² + 8²) = 10.
$(x + 2)^2 + (y + 4)^2 = 100$.

Why not the others:
- **A:** Centre (a, b) gives (x − a)² + (y − b)².
- **B:** r = √(Δx² + Δy²) = 10.
- **D:** The right side is r², not r.

> Standard form (x − a)² + (y − b)² = r².$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A circle has centre (−4, −1) and passes through (−1, 3). Its equation is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$(x + 4)^2 + (y + 1)^2 = 7$"},{"key":"b","text":"$(x - 4)^2 + (y - 1)^2 = 25$"},{"key":"c","text":"$(x + 4)^2 + (y + 1)^2 = 25$"},{"key":"d","text":"$(x + 4)^2 + (y + 1)^2 = 5$"}]$j$::jsonb, 'engine:PD.M3.2.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A circle has centre (−4, −1) and passes through (−1, 3). Its equation is:$j$ and x.options = $j$[{"key":"a","text":"$(x + 4)^2 + (y + 1)^2 = 7$"},{"key":"b","text":"$(x - 4)^2 + (y - 1)^2 = 25$"},{"key":"c","text":"$(x + 4)^2 + (y + 1)^2 = 25$"},{"key":"d","text":"$(x + 4)^2 + (y + 1)^2 = 5$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$r = √(3² + 4²) = 5.
$(x + 4)^2 + (y + 1)^2 = 25$.

Why not the others:
- **A:** r = √(Δx² + Δy²) = 5.
- **B:** Centre (a, b) gives (x − a)² + (y − b)².
- **D:** The right side is r², not r.

> Standard form (x − a)² + (y − b)² = r².$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A circle has centre (1, 4) and passes through (7, 12). Its equation is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$(x - 1)^2 + (y - 4)^2 = 100$"},{"key":"b","text":"$(x - 1)^2 + (y - 4)^2 = 14$"},{"key":"c","text":"$(x - 1)^2 + (y - 4)^2 = 10$"},{"key":"d","text":"$(x + 1)^2 + (y + 4)^2 = 100$"}]$j$::jsonb, 'engine:PD.M3.2.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A circle has centre (1, 4) and passes through (7, 12). Its equation is:$j$ and x.options = $j$[{"key":"a","text":"$(x - 1)^2 + (y - 4)^2 = 100$"},{"key":"b","text":"$(x - 1)^2 + (y - 4)^2 = 14$"},{"key":"c","text":"$(x - 1)^2 + (y - 4)^2 = 10$"},{"key":"d","text":"$(x + 1)^2 + (y + 4)^2 = 100$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$r = √(6² + 8²) = 10.
$(x - 1)^2 + (y - 4)^2 = 100$.

Why not the others:
- **B:** r = √(Δx² + Δy²) = 10.
- **C:** The right side is r², not r.
- **D:** Centre (a, b) gives (x − a)² + (y − b)².

> Standard form (x − a)² + (y − b)² = r².$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A circle has centre (−4, 2) and passes through (2, 10). Its equation is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$(x + 4)^2 + (y - 2)^2 = 10$"},{"key":"b","text":"$(x - 4)^2 + (y + 2)^2 = 100$"},{"key":"c","text":"$(x + 4)^2 + (y - 2)^2 = 100$"},{"key":"d","text":"$(x + 4)^2 + (y - 2)^2 = 14$"}]$j$::jsonb, 'engine:PD.M3.2.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A circle has centre (−4, 2) and passes through (2, 10). Its equation is:$j$ and x.options = $j$[{"key":"a","text":"$(x + 4)^2 + (y - 2)^2 = 10$"},{"key":"b","text":"$(x - 4)^2 + (y + 2)^2 = 100$"},{"key":"c","text":"$(x + 4)^2 + (y - 2)^2 = 100$"},{"key":"d","text":"$(x + 4)^2 + (y - 2)^2 = 14$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$r = √(6² + 8²) = 10.
$(x + 4)^2 + (y - 2)^2 = 100$.

Why not the others:
- **A:** The right side is r², not r.
- **B:** Centre (a, b) gives (x − a)² + (y − b)².
- **D:** r = √(Δx² + Δy²) = 10.

> Standard form (x − a)² + (y − b)² = r².$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A circle has centre (2, −3) and passes through (8, 5). Its equation is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$(x - 2)^2 + (y + 3)^2 = 10$"},{"key":"b","text":"$(x + 2)^2 + (y - 3)^2 = 100$"},{"key":"c","text":"$(x - 2)^2 + (y + 3)^2 = 14$"},{"key":"d","text":"$(x - 2)^2 + (y + 3)^2 = 100$"}]$j$::jsonb, 'engine:PD.M3.2.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A circle has centre (2, −3) and passes through (8, 5). Its equation is:$j$ and x.options = $j$[{"key":"a","text":"$(x - 2)^2 + (y + 3)^2 = 10$"},{"key":"b","text":"$(x + 2)^2 + (y - 3)^2 = 100$"},{"key":"c","text":"$(x - 2)^2 + (y + 3)^2 = 14$"},{"key":"d","text":"$(x - 2)^2 + (y + 3)^2 = 100$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$r = √(6² + 8²) = 10.
$(x - 2)^2 + (y + 3)^2 = 100$.

Why not the others:
- **A:** The right side is r², not r.
- **B:** Centre (a, b) gives (x − a)² + (y − b)².
- **C:** r = √(Δx² + Δy²) = 10.

> Standard form (x − a)² + (y − b)² = r².$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A circle has centre (4, 3) and passes through (7, 7). Its equation is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$(x - 4)^2 + (y - 3)^2 = 7$"},{"key":"b","text":"$(x - 4)^2 + (y - 3)^2 = 5$"},{"key":"c","text":"$(x + 4)^2 + (y + 3)^2 = 25$"},{"key":"d","text":"$(x - 4)^2 + (y - 3)^2 = 25$"}]$j$::jsonb, 'engine:PD.M3.2.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A circle has centre (4, 3) and passes through (7, 7). Its equation is:$j$ and x.options = $j$[{"key":"a","text":"$(x - 4)^2 + (y - 3)^2 = 7$"},{"key":"b","text":"$(x - 4)^2 + (y - 3)^2 = 5$"},{"key":"c","text":"$(x + 4)^2 + (y + 3)^2 = 25$"},{"key":"d","text":"$(x - 4)^2 + (y - 3)^2 = 25$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$r = √(3² + 4²) = 5.
$(x - 4)^2 + (y - 3)^2 = 25$.

Why not the others:
- **A:** r = √(Δx² + Δy²) = 5.
- **B:** The right side is r², not r.
- **C:** Centre (a, b) gives (x − a)² + (y − b)².

> Standard form (x − a)² + (y − b)² = r².$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A circle has centre (4, 4) and passes through (7, 8). Its equation is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$(x - 4)^2 + (y - 4)^2 = 7$"},{"key":"b","text":"$(x - 4)^2 + (y - 4)^2 = 5$"},{"key":"c","text":"$(x + 4)^2 + (y + 4)^2 = 25$"},{"key":"d","text":"$(x - 4)^2 + (y - 4)^2 = 25$"}]$j$::jsonb, 'engine:PD.M3.2.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A circle has centre (4, 4) and passes through (7, 8). Its equation is:$j$ and x.options = $j$[{"key":"a","text":"$(x - 4)^2 + (y - 4)^2 = 7$"},{"key":"b","text":"$(x - 4)^2 + (y - 4)^2 = 5$"},{"key":"c","text":"$(x + 4)^2 + (y + 4)^2 = 25$"},{"key":"d","text":"$(x - 4)^2 + (y - 4)^2 = 25$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$r = √(3² + 4²) = 5.
$(x - 4)^2 + (y - 4)^2 = 25$.

Why not the others:
- **A:** r = √(Δx² + Δy²) = 5.
- **B:** The right side is r², not r.
- **C:** Centre (a, b) gives (x − a)² + (y − b)².

> Standard form (x − a)² + (y − b)² = r².$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about circles is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"The tangent at a point is perpendicular to the radius there."},{"key":"b","text":"(x − 1)² + (y + 2)² = 9 has centre (−1, 2)."},{"key":"c","text":"A line is tangent to a circle when d = r."},{"key":"d","text":"Two circles with d = r₁ + r₂ touch externally."}]$j$::jsonb, 'engine:PD.M3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about circles is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"The tangent at a point is perpendicular to the radius there."},{"key":"b","text":"(x − 1)² + (y + 2)² = 9 has centre (−1, 2)."},{"key":"c","text":"A line is tangent to a circle when d = r."},{"key":"d","text":"Two circles with d = r₁ + r₂ touch externally."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Centre (1, −2).

Why not the others:
- **A:** True: Key property.
- **C:** True: d = distance from centre to line.
- **D:** True: Exactly one common point.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about circles is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"x² + y² − 4x = 0 has centre (2, 0) and radius 2."},{"key":"b","text":"x² + 2y² = 4 is a circle."},{"key":"c","text":"A line cuts a circle when d > r."},{"key":"d","text":"(x − 1)² + (y + 2)² = 9 has centre (−1, 2)."}]$j$::jsonb, 'engine:PD.M3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about circles is correct?$j$ and x.options = $j$[{"key":"a","text":"x² + y² − 4x = 0 has centre (2, 0) and radius 2."},{"key":"b","text":"x² + 2y² = 4 is a circle."},{"key":"c","text":"A line cuts a circle when d > r."},{"key":"d","text":"(x − 1)² + (y + 2)² = 9 has centre (−1, 2)."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: (x − 2)² + y² = 4.

Why not the others:
- **B:** False: Different x², y² coefficients: ellipse.
- **C:** False: d < r means it cuts.
- **D:** False: Centre (1, −2).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about circles is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"x² + y² + 2x + 2y + 3 = 0 is a circle."},{"key":"b","text":"x² + 2y² = 4 is a circle."},{"key":"c","text":"(x − 1)² + (y + 2)² = 9 has centre (−1, 2)."},{"key":"d","text":"A line is tangent to a circle when d = r."}]$j$::jsonb, 'engine:PD.M3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about circles is correct?$j$ and x.options = $j$[{"key":"a","text":"x² + y² + 2x + 2y + 3 = 0 is a circle."},{"key":"b","text":"x² + 2y² = 4 is a circle."},{"key":"c","text":"(x − 1)² + (y + 2)² = 9 has centre (−1, 2)."},{"key":"d","text":"A line is tangent to a circle when d = r."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: d = distance from centre to line.

Why not the others:
- **A:** False: D² + E² − 4F = 4 + 4 − 12 < 0: not a circle.
- **B:** False: Different x², y² coefficients: ellipse.
- **C:** False: Centre (1, −2).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about circles is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Two circles with d = r₁ + r₂ touch externally."},{"key":"b","text":"x² + y² + 2x + 2y + 3 = 0 is a circle."},{"key":"c","text":"A line cuts a circle when d > r."},{"key":"d","text":"(x − 1)² + (y + 2)² = 9 has centre (−1, 2)."}]$j$::jsonb, 'engine:PD.M3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about circles is correct?$j$ and x.options = $j$[{"key":"a","text":"Two circles with d = r₁ + r₂ touch externally."},{"key":"b","text":"x² + y² + 2x + 2y + 3 = 0 is a circle."},{"key":"c","text":"A line cuts a circle when d > r."},{"key":"d","text":"(x − 1)² + (y + 2)² = 9 has centre (−1, 2)."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Exactly one common point.

Why not the others:
- **B:** False: D² + E² − 4F = 4 + 4 − 12 < 0: not a circle.
- **C:** False: d < r means it cuts.
- **D:** False: Centre (1, −2).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about circles is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"x² + y² + 2x + 2y + 3 = 0 is a circle."},{"key":"b","text":"x² + 2y² = 4 is a circle."},{"key":"c","text":"x² + y² − 4x = 0 has centre (2, 0) and radius 2."},{"key":"d","text":"(x − 1)² + (y + 2)² = 9 has centre (−1, 2)."}]$j$::jsonb, 'engine:PD.M3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about circles is correct?$j$ and x.options = $j$[{"key":"a","text":"x² + y² + 2x + 2y + 3 = 0 is a circle."},{"key":"b","text":"x² + 2y² = 4 is a circle."},{"key":"c","text":"x² + y² − 4x = 0 has centre (2, 0) and radius 2."},{"key":"d","text":"(x − 1)² + (y + 2)² = 9 has centre (−1, 2)."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: (x − 2)² + y² = 4.

Why not the others:
- **A:** False: D² + E² − 4F = 4 + 4 − 12 < 0: not a circle.
- **B:** False: Different x², y² coefficients: ellipse.
- **D:** False: Centre (1, −2).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about circles is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"x² + y² + 2x + 2y + 3 = 0 is a circle."},{"key":"b","text":"x² + y² − 4x = 0 has centre (2, 0) and radius 2."},{"key":"c","text":"A line is tangent to a circle when d = r."},{"key":"d","text":"The tangent at a point is perpendicular to the radius there."}]$j$::jsonb, 'engine:PD.M3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about circles is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"x² + y² + 2x + 2y + 3 = 0 is a circle."},{"key":"b","text":"x² + y² − 4x = 0 has centre (2, 0) and radius 2."},{"key":"c","text":"A line is tangent to a circle when d = r."},{"key":"d","text":"The tangent at a point is perpendicular to the radius there."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: D² + E² − 4F = 4 + 4 − 12 < 0: not a circle.

Why not the others:
- **B:** True: (x − 2)² + y² = 4.
- **C:** True: d = distance from centre to line.
- **D:** True: Key property.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about circles is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"(x − 1)² + (y + 2)² = 9 has centre (−1, 2)."},{"key":"b","text":"A line cuts a circle when d > r."},{"key":"c","text":"x² + y² + 2x + 2y + 3 = 0 is a circle."},{"key":"d","text":"A line is tangent to a circle when d = r."}]$j$::jsonb, 'engine:PD.M3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about circles is correct?$j$ and x.options = $j$[{"key":"a","text":"(x − 1)² + (y + 2)² = 9 has centre (−1, 2)."},{"key":"b","text":"A line cuts a circle when d > r."},{"key":"c","text":"x² + y² + 2x + 2y + 3 = 0 is a circle."},{"key":"d","text":"A line is tangent to a circle when d = r."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: d = distance from centre to line.

Why not the others:
- **A:** False: Centre (1, −2).
- **B:** False: d < r means it cuts.
- **C:** False: D² + E² − 4F = 4 + 4 − 12 < 0: not a circle.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about circles is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"x² + y² + 2x + 2y + 3 = 0 is a circle."},{"key":"b","text":"Two circles with d = r₁ + r₂ touch externally."},{"key":"c","text":"x² + 2y² = 4 is a circle."},{"key":"d","text":"A line cuts a circle when d > r."}]$j$::jsonb, 'engine:PD.M3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about circles is correct?$j$ and x.options = $j$[{"key":"a","text":"x² + y² + 2x + 2y + 3 = 0 is a circle."},{"key":"b","text":"Two circles with d = r₁ + r₂ touch externally."},{"key":"c","text":"x² + 2y² = 4 is a circle."},{"key":"d","text":"A line cuts a circle when d > r."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Exactly one common point.

Why not the others:
- **A:** False: D² + E² − 4F = 4 + 4 − 12 < 0: not a circle.
- **C:** False: Different x², y² coefficients: ellipse.
- **D:** False: d < r means it cuts.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about circles is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"(x − 1)² + (y + 2)² = 9 has centre (−1, 2)."},{"key":"b","text":"x² + y² + 2x + 2y + 3 = 0 is a circle."},{"key":"c","text":"The tangent at a point is perpendicular to the radius there."},{"key":"d","text":"A line cuts a circle when d > r."}]$j$::jsonb, 'engine:PD.M3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about circles is correct?$j$ and x.options = $j$[{"key":"a","text":"(x − 1)² + (y + 2)² = 9 has centre (−1, 2)."},{"key":"b","text":"x² + y² + 2x + 2y + 3 = 0 is a circle."},{"key":"c","text":"The tangent at a point is perpendicular to the radius there."},{"key":"d","text":"A line cuts a circle when d > r."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Key property.

Why not the others:
- **A:** False: Centre (1, −2).
- **B:** False: D² + E² − 4F = 4 + 4 − 12 < 0: not a circle.
- **D:** False: d < r means it cuts.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about circles is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"The tangent at a point is perpendicular to the radius there."},{"key":"b","text":"(x − 1)² + (y + 2)² = 9 has centre (−1, 2)."},{"key":"c","text":"x² + y² − 4x = 0 has centre (2, 0) and radius 2."},{"key":"d","text":"Two circles with d = r₁ + r₂ touch externally."}]$j$::jsonb, 'engine:PD.M3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about circles is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"The tangent at a point is perpendicular to the radius there."},{"key":"b","text":"(x − 1)² + (y + 2)² = 9 has centre (−1, 2)."},{"key":"c","text":"x² + y² − 4x = 0 has centre (2, 0) and radius 2."},{"key":"d","text":"Two circles with d = r₁ + r₂ touch externally."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Centre (1, −2).

Why not the others:
- **A:** True: Key property.
- **C:** True: (x − 2)² + y² = 4.
- **D:** True: Exactly one common point.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about circles is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"x² + 2y² = 4 is a circle."},{"key":"b","text":"A line cuts a circle when d > r."},{"key":"c","text":"(x − 1)² + (y + 2)² = 9 has centre (−1, 2)."},{"key":"d","text":"A line is tangent to a circle when d = r."}]$j$::jsonb, 'engine:PD.M3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about circles is correct?$j$ and x.options = $j$[{"key":"a","text":"x² + 2y² = 4 is a circle."},{"key":"b","text":"A line cuts a circle when d > r."},{"key":"c","text":"(x − 1)² + (y + 2)² = 9 has centre (−1, 2)."},{"key":"d","text":"A line is tangent to a circle when d = r."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: d = distance from centre to line.

Why not the others:
- **A:** False: Different x², y² coefficients: ellipse.
- **B:** False: d < r means it cuts.
- **C:** False: Centre (1, −2).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about circles is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"x² + 2y² = 4 is a circle."},{"key":"b","text":"x² + y² + 2x + 2y + 3 = 0 is a circle."},{"key":"c","text":"A line is tangent to a circle when d = r."},{"key":"d","text":"A line cuts a circle when d > r."}]$j$::jsonb, 'engine:PD.M3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about circles is correct?$j$ and x.options = $j$[{"key":"a","text":"x² + 2y² = 4 is a circle."},{"key":"b","text":"x² + y² + 2x + 2y + 3 = 0 is a circle."},{"key":"c","text":"A line is tangent to a circle when d = r."},{"key":"d","text":"A line cuts a circle when d > r."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: d = distance from centre to line.

Why not the others:
- **A:** False: Different x², y² coefficients: ellipse.
- **B:** False: D² + E² − 4F = 4 + 4 − 12 < 0: not a circle.
- **D:** False: d < r means it cuts.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about circles is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"(x − 1)² + (y + 2)² = 9 has centre (−1, 2)."},{"key":"b","text":"x² + y² − 4x = 0 has centre (2, 0) and radius 2."},{"key":"c","text":"Two circles with d = r₁ + r₂ touch externally."},{"key":"d","text":"A line is tangent to a circle when d = r."}]$j$::jsonb, 'engine:PD.M3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about circles is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"(x − 1)² + (y + 2)² = 9 has centre (−1, 2)."},{"key":"b","text":"x² + y² − 4x = 0 has centre (2, 0) and radius 2."},{"key":"c","text":"Two circles with d = r₁ + r₂ touch externally."},{"key":"d","text":"A line is tangent to a circle when d = r."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Centre (1, −2).

Why not the others:
- **B:** True: (x − 2)² + y² = 4.
- **C:** True: Exactly one common point.
- **D:** True: d = distance from centre to line.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about circles is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"The tangent at a point is perpendicular to the radius there."},{"key":"b","text":"x² + 2y² = 4 is a circle."},{"key":"c","text":"(x − 1)² + (y + 2)² = 9 has centre (−1, 2)."},{"key":"d","text":"A line cuts a circle when d > r."}]$j$::jsonb, 'engine:PD.M3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about circles is correct?$j$ and x.options = $j$[{"key":"a","text":"The tangent at a point is perpendicular to the radius there."},{"key":"b","text":"x² + 2y² = 4 is a circle."},{"key":"c","text":"(x − 1)² + (y + 2)² = 9 has centre (−1, 2)."},{"key":"d","text":"A line cuts a circle when d > r."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Key property.

Why not the others:
- **B:** False: Different x², y² coefficients: ellipse.
- **C:** False: Centre (1, −2).
- **D:** False: d < r means it cuts.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about circles is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Two circles with d = r₁ + r₂ touch externally."},{"key":"b","text":"x² + 2y² = 4 is a circle."},{"key":"c","text":"A line is tangent to a circle when d = r."},{"key":"d","text":"x² + y² − 4x = 0 has centre (2, 0) and radius 2."}]$j$::jsonb, 'engine:PD.M3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about circles is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Two circles with d = r₁ + r₂ touch externally."},{"key":"b","text":"x² + 2y² = 4 is a circle."},{"key":"c","text":"A line is tangent to a circle when d = r."},{"key":"d","text":"x² + y² − 4x = 0 has centre (2, 0) and radius 2."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Different x², y² coefficients: ellipse.

Why not the others:
- **A:** True: Exactly one common point.
- **C:** True: d = distance from centre to line.
- **D:** True: (x − 2)² + y² = 4.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about circles is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A line cuts a circle when d > r."},{"key":"b","text":"(x − 1)² + (y + 2)² = 9 has centre (−1, 2)."},{"key":"c","text":"Two circles with d = r₁ + r₂ touch externally."},{"key":"d","text":"x² + 2y² = 4 is a circle."}]$j$::jsonb, 'engine:PD.M3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about circles is correct?$j$ and x.options = $j$[{"key":"a","text":"A line cuts a circle when d > r."},{"key":"b","text":"(x − 1)² + (y + 2)² = 9 has centre (−1, 2)."},{"key":"c","text":"Two circles with d = r₁ + r₂ touch externally."},{"key":"d","text":"x² + 2y² = 4 is a circle."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Exactly one common point.

Why not the others:
- **A:** False: d < r means it cuts.
- **B:** False: Centre (1, −2).
- **D:** False: Different x², y² coefficients: ellipse.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about circles is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"x² + y² + 2x + 2y + 3 = 0 is a circle."},{"key":"b","text":"(x − 1)² + (y + 2)² = 9 has centre (−1, 2)."},{"key":"c","text":"x² + 2y² = 4 is a circle."},{"key":"d","text":"The tangent at a point is perpendicular to the radius there."}]$j$::jsonb, 'engine:PD.M3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about circles is correct?$j$ and x.options = $j$[{"key":"a","text":"x² + y² + 2x + 2y + 3 = 0 is a circle."},{"key":"b","text":"(x − 1)² + (y + 2)² = 9 has centre (−1, 2)."},{"key":"c","text":"x² + 2y² = 4 is a circle."},{"key":"d","text":"The tangent at a point is perpendicular to the radius there."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Key property.

Why not the others:
- **A:** False: D² + E² − 4F = 4 + 4 − 12 < 0: not a circle.
- **B:** False: Centre (1, −2).
- **C:** False: Different x², y² coefficients: ellipse.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about circles is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A line cuts a circle when d > r."},{"key":"b","text":"The tangent at a point is perpendicular to the radius there."},{"key":"c","text":"A line is tangent to a circle when d = r."},{"key":"d","text":"Two circles with d = r₁ + r₂ touch externally."}]$j$::jsonb, 'engine:PD.M3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about circles is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"A line cuts a circle when d > r."},{"key":"b","text":"The tangent at a point is perpendicular to the radius there."},{"key":"c","text":"A line is tangent to a circle when d = r."},{"key":"d","text":"Two circles with d = r₁ + r₂ touch externally."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: d < r means it cuts.

Why not the others:
- **B:** True: Key property.
- **C:** True: d = distance from centre to line.
- **D:** True: Exactly one common point.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about circles is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"x² + y² − 4x = 0 has centre (2, 0) and radius 2."},{"key":"b","text":"A line cuts a circle when d > r."},{"key":"c","text":"(x − 1)² + (y + 2)² = 9 has centre (−1, 2)."},{"key":"d","text":"x² + y² + 2x + 2y + 3 = 0 is a circle."}]$j$::jsonb, 'engine:PD.M3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about circles is correct?$j$ and x.options = $j$[{"key":"a","text":"x² + y² − 4x = 0 has centre (2, 0) and radius 2."},{"key":"b","text":"A line cuts a circle when d > r."},{"key":"c","text":"(x − 1)² + (y + 2)² = 9 has centre (−1, 2)."},{"key":"d","text":"x² + y² + 2x + 2y + 3 = 0 is a circle."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: (x − 2)² + y² = 4.

Why not the others:
- **B:** False: d < r means it cuts.
- **C:** False: Centre (1, −2).
- **D:** False: D² + E² − 4F = 4 + 4 − 12 < 0: not a circle.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about circles is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"x² + y² + 2x + 2y + 3 = 0 is a circle."},{"key":"b","text":"Two circles with d = r₁ + r₂ touch externally."},{"key":"c","text":"x² + y² − 4x = 0 has centre (2, 0) and radius 2."},{"key":"d","text":"The tangent at a point is perpendicular to the radius there."}]$j$::jsonb, 'engine:PD.M3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about circles is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"x² + y² + 2x + 2y + 3 = 0 is a circle."},{"key":"b","text":"Two circles with d = r₁ + r₂ touch externally."},{"key":"c","text":"x² + y² − 4x = 0 has centre (2, 0) and radius 2."},{"key":"d","text":"The tangent at a point is perpendicular to the radius there."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: D² + E² − 4F = 4 + 4 − 12 < 0: not a circle.

Why not the others:
- **B:** True: Exactly one common point.
- **C:** True: (x − 2)² + y² = 4.
- **D:** True: Key property.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about circles is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"x² + y² − 4x = 0 has centre (2, 0) and radius 2."},{"key":"b","text":"x² + y² + 2x + 2y + 3 = 0 is a circle."},{"key":"c","text":"A line cuts a circle when d > r."},{"key":"d","text":"x² + 2y² = 4 is a circle."}]$j$::jsonb, 'engine:PD.M3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about circles is correct?$j$ and x.options = $j$[{"key":"a","text":"x² + y² − 4x = 0 has centre (2, 0) and radius 2."},{"key":"b","text":"x² + y² + 2x + 2y + 3 = 0 is a circle."},{"key":"c","text":"A line cuts a circle when d > r."},{"key":"d","text":"x² + 2y² = 4 is a circle."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: (x − 2)² + y² = 4.

Why not the others:
- **B:** False: D² + E² − 4F = 4 + 4 − 12 < 0: not a circle.
- **C:** False: d < r means it cuts.
- **D:** False: Different x², y² coefficients: ellipse.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about circles is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"The tangent at a point is perpendicular to the radius there."},{"key":"b","text":"x² + y² + 2x + 2y + 3 = 0 is a circle."},{"key":"c","text":"x² + 2y² = 4 is a circle."},{"key":"d","text":"A line cuts a circle when d > r."}]$j$::jsonb, 'engine:PD.M3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about circles is correct?$j$ and x.options = $j$[{"key":"a","text":"The tangent at a point is perpendicular to the radius there."},{"key":"b","text":"x² + y² + 2x + 2y + 3 = 0 is a circle."},{"key":"c","text":"x² + 2y² = 4 is a circle."},{"key":"d","text":"A line cuts a circle when d > r."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Key property.

Why not the others:
- **B:** False: D² + E² − 4F = 4 + 4 − 12 < 0: not a circle.
- **C:** False: Different x², y² coefficients: ellipse.
- **D:** False: d < r means it cuts.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about circles is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A line is tangent to a circle when d = r."},{"key":"b","text":"x² + y² − 4x = 0 has centre (2, 0) and radius 2."},{"key":"c","text":"The tangent at a point is perpendicular to the radius there."},{"key":"d","text":"x² + 2y² = 4 is a circle."}]$j$::jsonb, 'engine:PD.M3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about circles is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"A line is tangent to a circle when d = r."},{"key":"b","text":"x² + y² − 4x = 0 has centre (2, 0) and radius 2."},{"key":"c","text":"The tangent at a point is perpendicular to the radius there."},{"key":"d","text":"x² + 2y² = 4 is a circle."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Different x², y² coefficients: ellipse.

Why not the others:
- **A:** True: d = distance from centre to line.
- **B:** True: (x − 2)² + y² = 4.
- **C:** True: Key property.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about circles is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"x² + y² − 4x = 0 has centre (2, 0) and radius 2."},{"key":"b","text":"(x − 1)² + (y + 2)² = 9 has centre (−1, 2)."},{"key":"c","text":"A line is tangent to a circle when d = r."},{"key":"d","text":"The tangent at a point is perpendicular to the radius there."}]$j$::jsonb, 'engine:PD.M3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about circles is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"x² + y² − 4x = 0 has centre (2, 0) and radius 2."},{"key":"b","text":"(x − 1)² + (y + 2)² = 9 has centre (−1, 2)."},{"key":"c","text":"A line is tangent to a circle when d = r."},{"key":"d","text":"The tangent at a point is perpendicular to the radius there."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Centre (1, −2).

Why not the others:
- **A:** True: (x − 2)² + y² = 4.
- **C:** True: d = distance from centre to line.
- **D:** True: Key property.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about circles is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A line is tangent to a circle when d = r."},{"key":"b","text":"x² + 2y² = 4 is a circle."},{"key":"c","text":"The tangent at a point is perpendicular to the radius there."},{"key":"d","text":"Two circles with d = r₁ + r₂ touch externally."}]$j$::jsonb, 'engine:PD.M3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about circles is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"A line is tangent to a circle when d = r."},{"key":"b","text":"x² + 2y² = 4 is a circle."},{"key":"c","text":"The tangent at a point is perpendicular to the radius there."},{"key":"d","text":"Two circles with d = r₁ + r₂ touch externally."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Different x², y² coefficients: ellipse.

Why not the others:
- **A:** True: d = distance from centre to line.
- **C:** True: Key property.
- **D:** True: Exactly one common point.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about circles is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A line cuts a circle when d > r."},{"key":"b","text":"A line is tangent to a circle when d = r."},{"key":"c","text":"Two circles with d = r₁ + r₂ touch externally."},{"key":"d","text":"x² + y² − 4x = 0 has centre (2, 0) and radius 2."}]$j$::jsonb, 'engine:PD.M3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about circles is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"A line cuts a circle when d > r."},{"key":"b","text":"A line is tangent to a circle when d = r."},{"key":"c","text":"Two circles with d = r₁ + r₂ touch externally."},{"key":"d","text":"x² + y² − 4x = 0 has centre (2, 0) and radius 2."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: d < r means it cuts.

Why not the others:
- **B:** True: d = distance from centre to line.
- **C:** True: Exactly one common point.
- **D:** True: (x − 2)² + y² = 4.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about circles is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"x² + y² − 4x = 0 has centre (2, 0) and radius 2."},{"key":"b","text":"Two circles with d = r₁ + r₂ touch externally."},{"key":"c","text":"The tangent at a point is perpendicular to the radius there."},{"key":"d","text":"A line cuts a circle when d > r."}]$j$::jsonb, 'engine:PD.M3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about circles is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"x² + y² − 4x = 0 has centre (2, 0) and radius 2."},{"key":"b","text":"Two circles with d = r₁ + r₂ touch externally."},{"key":"c","text":"The tangent at a point is perpendicular to the radius there."},{"key":"d","text":"A line cuts a circle when d > r."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: d < r means it cuts.

Why not the others:
- **A:** True: (x − 2)² + y² = 4.
- **B:** True: Exactly one common point.
- **C:** True: Key property.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about circles is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"x² + 2y² = 4 is a circle."},{"key":"b","text":"x² + y² + 2x + 2y + 3 = 0 is a circle."},{"key":"c","text":"Two circles with d = r₁ + r₂ touch externally."},{"key":"d","text":"(x − 1)² + (y + 2)² = 9 has centre (−1, 2)."}]$j$::jsonb, 'engine:PD.M3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about circles is correct?$j$ and x.options = $j$[{"key":"a","text":"x² + 2y² = 4 is a circle."},{"key":"b","text":"x² + y² + 2x + 2y + 3 = 0 is a circle."},{"key":"c","text":"Two circles with d = r₁ + r₂ touch externally."},{"key":"d","text":"(x − 1)² + (y + 2)² = 9 has centre (−1, 2)."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Exactly one common point.

Why not the others:
- **A:** False: Different x², y² coefficients: ellipse.
- **B:** False: D² + E² − 4F = 4 + 4 − 12 < 0: not a circle.
- **D:** False: Centre (1, −2).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about circles is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Two circles with d = r₁ + r₂ touch externally."},{"key":"b","text":"The tangent at a point is perpendicular to the radius there."},{"key":"c","text":"A line is tangent to a circle when d = r."},{"key":"d","text":"x² + y² + 2x + 2y + 3 = 0 is a circle."}]$j$::jsonb, 'engine:PD.M3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about circles is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Two circles with d = r₁ + r₂ touch externally."},{"key":"b","text":"The tangent at a point is perpendicular to the radius there."},{"key":"c","text":"A line is tangent to a circle when d = r."},{"key":"d","text":"x² + y² + 2x + 2y + 3 = 0 is a circle."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: D² + E² − 4F = 4 + 4 − 12 < 0: not a circle.

Why not the others:
- **A:** True: Exactly one common point.
- **B:** True: Key property.
- **C:** True: d = distance from centre to line.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about circles is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"x² + y² − 4x = 0 has centre (2, 0) and radius 2."},{"key":"b","text":"A line is tangent to a circle when d = r."},{"key":"c","text":"The tangent at a point is perpendicular to the radius there."},{"key":"d","text":"A line cuts a circle when d > r."}]$j$::jsonb, 'engine:PD.M3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about circles is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"x² + y² − 4x = 0 has centre (2, 0) and radius 2."},{"key":"b","text":"A line is tangent to a circle when d = r."},{"key":"c","text":"The tangent at a point is perpendicular to the radius there."},{"key":"d","text":"A line cuts a circle when d > r."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: d < r means it cuts.

Why not the others:
- **A:** True: (x − 2)² + y² = 4.
- **B:** True: d = distance from centre to line.
- **C:** True: Key property.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The parabola $y = \frac14 x^2$ has focus:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"(0, 1)"},{"key":"b","text":"(0, 1/4)"},{"key":"c","text":"(0, 1/16)"},{"key":"d","text":"(1, 0)"}]$j$::jsonb, 'engine:PD.M3.5.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The parabola $y = \frac14 x^2$ has focus:$j$ and x.options = $j$[{"key":"a","text":"(0, 1)"},{"key":"b","text":"(0, 1/4)"},{"key":"c","text":"(0, 1/16)"},{"key":"d","text":"(1, 0)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$x² = 4y → focus (0, 1).

Why not the others:
- **B:** x² = 4ay → 4a = 4.
- **C:** Rewrite as x² = 4y: a = 1.
- **D:** y² form would give (a, 0).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the domain of $f(x) = \log_2(x - 4)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$(-\\infty, 4)$"},{"key":"b","text":"$[4, +\\infty)$"},{"key":"c","text":"$(5, +\\infty)$"},{"key":"d","text":"$(4, +\\infty)$"}]$j$::jsonb, 'engine:PD.M2.6.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the domain of $f(x) = \log_2(x - 4)$.$j$ and x.options = $j$[{"key":"a","text":"$(-\\infty, 4)$"},{"key":"b","text":"$[4, +\\infty)$"},{"key":"c","text":"$(5, +\\infty)$"},{"key":"d","text":"$(4, +\\infty)$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Need x − 4 > 0.
Domain (4, +∞).

Why not the others:
- **A:** x − 4 > 0 → x > 4.
- **B:** log needs x − 4 > 0 (strictly).
- **C:** log₂(x−4) is defined for x > 4.

> log_a N defined only for N > 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $\log_2(x - 1) = 3$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"9"},{"key":"b","text":"7"},{"key":"c","text":"10"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:PD.M2.6.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $\log_2(x - 1) = 3$.$j$ and x.options = $j$[{"key":"a","text":"9"},{"key":"b","text":"7"},{"key":"c","text":"10"},{"key":"d","text":"8"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$x − 1 = 2³ = 8.
x = 9.

Why not the others:
- **B:** 2³ = 8, not 6.
- **C:** x − 1 = 2³ = 8.
- **D:** Then add 1.

> log_a N defined only for N > 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the domain of $f(x) = \log_2(x - 5)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$(6, +\\infty)$"},{"key":"b","text":"$(5, +\\infty)$"},{"key":"c","text":"$(-\\infty, 5)$"},{"key":"d","text":"$[5, +\\infty)$"}]$j$::jsonb, 'engine:PD.M2.6.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the domain of $f(x) = \log_2(x - 5)$.$j$ and x.options = $j$[{"key":"a","text":"$(6, +\\infty)$"},{"key":"b","text":"$(5, +\\infty)$"},{"key":"c","text":"$(-\\infty, 5)$"},{"key":"d","text":"$[5, +\\infty)$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Need x − 5 > 0.
Domain (5, +∞).

Why not the others:
- **A:** log₂(x−5) is defined for x > 5.
- **C:** x − 5 > 0 → x > 5.
- **D:** log needs x − 5 > 0 (strictly).

> log_a N defined only for N > 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $\log_2(x - 3) = 3$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"9"},{"key":"b","text":"11"},{"key":"c","text":"8"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:PD.M2.6.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $\log_2(x - 3) = 3$.$j$ and x.options = $j$[{"key":"a","text":"9"},{"key":"b","text":"11"},{"key":"c","text":"8"},{"key":"d","text":"12"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$x − 3 = 2³ = 8.
x = 11.

Why not the others:
- **A:** 2³ = 8, not 6.
- **C:** Then add 3.
- **D:** x − 3 = 2³ = 8.

> log_a N defined only for N > 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $\log_2(x - 4) = 3$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"13"},{"key":"b","text":"10"},{"key":"c","text":"8"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:PD.M2.6.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $\log_2(x - 4) = 3$.$j$ and x.options = $j$[{"key":"a","text":"13"},{"key":"b","text":"10"},{"key":"c","text":"8"},{"key":"d","text":"12"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$x − 4 = 2³ = 8.
x = 12.

Why not the others:
- **A:** x − 4 = 2³ = 8.
- **B:** 2³ = 8, not 6.
- **C:** Then add 4.

> log_a N defined only for N > 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $\log_2(x - 5) = 3$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"13"},{"key":"b","text":"8"},{"key":"c","text":"14"},{"key":"d","text":"11"}]$j$::jsonb, 'engine:PD.M2.6.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $\log_2(x - 5) = 3$.$j$ and x.options = $j$[{"key":"a","text":"13"},{"key":"b","text":"8"},{"key":"c","text":"14"},{"key":"d","text":"11"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$x − 5 = 2³ = 8.
x = 13.

Why not the others:
- **B:** Then add 5.
- **C:** x − 5 = 2³ = 8.
- **D:** 2³ = 8, not 6.

> log_a N defined only for N > 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the domain of $f(x) = \log_2(x - 3)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$(3, +\\infty)$"},{"key":"b","text":"$(4, +\\infty)$"},{"key":"c","text":"$[3, +\\infty)$"},{"key":"d","text":"$(-\\infty, 3)$"}]$j$::jsonb, 'engine:PD.M2.6.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the domain of $f(x) = \log_2(x - 3)$.$j$ and x.options = $j$[{"key":"a","text":"$(3, +\\infty)$"},{"key":"b","text":"$(4, +\\infty)$"},{"key":"c","text":"$[3, +\\infty)$"},{"key":"d","text":"$(-\\infty, 3)$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Need x − 3 > 0.
Domain (3, +∞).

Why not the others:
- **B:** log₂(x−3) is defined for x > 3.
- **C:** log needs x − 3 > 0 (strictly).
- **D:** x − 3 > 0 → x > 3.

> log_a N defined only for N > 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the domain of $f(x) = \log_2(x - 1)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$[1, +\\infty)$"},{"key":"b","text":"$(1, +\\infty)$"},{"key":"c","text":"$(-\\infty, 1)$"},{"key":"d","text":"$(2, +\\infty)$"}]$j$::jsonb, 'engine:PD.M2.6.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the domain of $f(x) = \log_2(x - 1)$.$j$ and x.options = $j$[{"key":"a","text":"$[1, +\\infty)$"},{"key":"b","text":"$(1, +\\infty)$"},{"key":"c","text":"$(-\\infty, 1)$"},{"key":"d","text":"$(2, +\\infty)$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Need x − 1 > 0.
Domain (1, +∞).

Why not the others:
- **A:** log needs x − 1 > 0 (strictly).
- **C:** x − 1 > 0 → x > 1.
- **D:** log₂(x−1) is defined for x > 1.

> log_a N defined only for N > 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $\log_2(x - 2) = 3$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"20"},{"key":"c","text":"10"},{"key":"d","text":"11"}]$j$::jsonb, 'engine:PD.M2.6.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $\log_2(x - 2) = 3$.$j$ and x.options = $j$[{"key":"a","text":"8"},{"key":"b","text":"20"},{"key":"c","text":"10"},{"key":"d","text":"11"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$x − 2 = 2³ = 8.
x = 10.

Why not the others:
- **A:** 2³ = 8, not 6.
- **B:** A common slip value — recheck each step.
- **D:** x − 2 = 2³ = 8.

> log_a N defined only for N > 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the domain of $f(x) = \log_2(x - 2)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$(2, +\\infty)$"},{"key":"b","text":"$(3, +\\infty)$"},{"key":"c","text":"$[2, +\\infty)$"},{"key":"d","text":"$(-\\infty, 2)$"}]$j$::jsonb, 'engine:PD.M2.6.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the domain of $f(x) = \log_2(x - 2)$.$j$ and x.options = $j$[{"key":"a","text":"$(2, +\\infty)$"},{"key":"b","text":"$(3, +\\infty)$"},{"key":"c","text":"$[2, +\\infty)$"},{"key":"d","text":"$(-\\infty, 2)$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Need x − 2 > 0.
Domain (2, +∞).

Why not the others:
- **B:** log₂(x−2) is defined for x > 2.
- **C:** log needs x − 2 > 0 (strictly).
- **D:** x − 2 > 0 → x > 2.

> log_a N defined only for N > 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $2^{x + 2} = 4$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"4"},{"key":"c","text":"0"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:PD.M2.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $2^{x + 2} = 4$.$j$ and x.options = $j$[{"key":"a","text":"2"},{"key":"b","text":"4"},{"key":"c","text":"0"},{"key":"d","text":"1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$4 = 2^{2}$, so x $+ 2$ = 2.
x = 0.

Why not the others:
- **A:** Subtract 2.
- **B:** x + (2) = 2 → x = 2 − (2).
- **D:** A common slip value — recheck each step.

> aˣ passes through (0, 1); shift accordingly.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The graph of $y = 3^{x - 1} + 1$ always passes through the point:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"(1, 2)"},{"key":"b","text":"(−1, 2)"},{"key":"c","text":"(1, 1)"},{"key":"d","text":"(0, 2)"}]$j$::jsonb, 'engine:PD.M2.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The graph of $y = 3^{x - 1} + 1$ always passes through the point:$j$ and x.options = $j$[{"key":"a","text":"(1, 2)"},{"key":"b","text":"(−1, 2)"},{"key":"c","text":"(1, 1)"},{"key":"d","text":"(0, 2)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a⁰ = 1 for any base: set x $- 1$ = 0.
x = 1, y = 1 + 1 = 2.

Why not the others:
- **B:** x $- 1$ = 0 → x = 1.
- **C:** a⁰ = 1, plus 1 = 2.
- **D:** Make the exponent zero: x = 1.

> aˣ passes through (0, 1); shift accordingly.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $3^{x - 2} = 27$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"29"},{"key":"b","text":"1"},{"key":"c","text":"5"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:PD.M2.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $3^{x - 2} = 27$.$j$ and x.options = $j$[{"key":"a","text":"29"},{"key":"b","text":"1"},{"key":"c","text":"5"},{"key":"d","text":"3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$27 = 3^{3}$, so x $- 2$ = 3.
x = 5.

Why not the others:
- **A:** Compare exponents, not values.
- **B:** x + (−2) = 3 → x = 3 − (−2).
- **D:** Subtract −2.

> aˣ passes through (0, 1); shift accordingly.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $2^{x + 1} = 8$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"7"},{"key":"b","text":"3"},{"key":"c","text":"2"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:PD.M2.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $2^{x + 1} = 8$.$j$ and x.options = $j$[{"key":"a","text":"7"},{"key":"b","text":"3"},{"key":"c","text":"2"},{"key":"d","text":"4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$8 = 2^{3}$, so x $+ 1$ = 3.
x = 2.

Why not the others:
- **A:** Compare exponents, not values.
- **B:** Subtract 1.
- **D:** x + (1) = 3 → x = 3 − (1).

> aˣ passes through (0, 1); shift accordingly.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The graph of $y = 3^{x + 2} + 1$ always passes through the point:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"(−2, 1)"},{"key":"b","text":"(−2, 2)"},{"key":"c","text":"(0, 2)"},{"key":"d","text":"(2, 2)"}]$j$::jsonb, 'engine:PD.M2.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The graph of $y = 3^{x + 2} + 1$ always passes through the point:$j$ and x.options = $j$[{"key":"a","text":"(−2, 1)"},{"key":"b","text":"(−2, 2)"},{"key":"c","text":"(0, 2)"},{"key":"d","text":"(2, 2)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a⁰ = 1 for any base: set x $+ 2$ = 0.
x = −2, y = 1 + 1 = 2.

Why not the others:
- **A:** a⁰ = 1, plus 1 = 2.
- **C:** Make the exponent zero: x = −2.
- **D:** x $+ 2$ = 0 → x = −2.

> aˣ passes through (0, 1); shift accordingly.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The graph of $y = 3^{x + 1} + 1$ always passes through the point:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"(0, 2)"},{"key":"b","text":"(−1, 2)"},{"key":"c","text":"(1, 2)"},{"key":"d","text":"(−1, 1)"}]$j$::jsonb, 'engine:PD.M2.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The graph of $y = 3^{x + 1} + 1$ always passes through the point:$j$ and x.options = $j$[{"key":"a","text":"(0, 2)"},{"key":"b","text":"(−1, 2)"},{"key":"c","text":"(1, 2)"},{"key":"d","text":"(−1, 1)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a⁰ = 1 for any base: set x $+ 1$ = 0.
x = −1, y = 1 + 1 = 2.

Why not the others:
- **A:** Make the exponent zero: x = −1.
- **C:** x $+ 1$ = 0 → x = −1.
- **D:** a⁰ = 1, plus 1 = 2.

> aˣ passes through (0, 1); shift accordingly.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The graph of $y = 3^{x - 2} + 1$ always passes through the point:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"(2, 2)"},{"key":"b","text":"(−2, 2)"},{"key":"c","text":"(2, 1)"},{"key":"d","text":"(0, 2)"}]$j$::jsonb, 'engine:PD.M2.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The graph of $y = 3^{x - 2} + 1$ always passes through the point:$j$ and x.options = $j$[{"key":"a","text":"(2, 2)"},{"key":"b","text":"(−2, 2)"},{"key":"c","text":"(2, 1)"},{"key":"d","text":"(0, 2)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a⁰ = 1 for any base: set x $- 2$ = 0.
x = 2, y = 1 + 1 = 2.

Why not the others:
- **B:** x $- 2$ = 0 → x = 2.
- **C:** a⁰ = 1, plus 1 = 2.
- **D:** Make the exponent zero: x = 2.

> aˣ passes through (0, 1); shift accordingly.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $3^{x - 2} = 9$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"0"},{"key":"c","text":"11"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:PD.M2.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $3^{x - 2} = 9$.$j$ and x.options = $j$[{"key":"a","text":"2"},{"key":"b","text":"0"},{"key":"c","text":"11"},{"key":"d","text":"4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$$9 = 3^{2}$, so x $- 2$ = 2.
x = 4.

Why not the others:
- **A:** Subtract −2.
- **B:** x + (−2) = 2 → x = 2 − (−2).
- **C:** Compare exponents, not values.

> aˣ passes through (0, 1); shift accordingly.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The graph of $y = 2^{x + 3} + 1$ always passes through the point:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"(0, 2)"},{"key":"b","text":"(−3, 2)"},{"key":"c","text":"(−3, 1)"},{"key":"d","text":"(3, 2)"}]$j$::jsonb, 'engine:PD.M2.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The graph of $y = 2^{x + 3} + 1$ always passes through the point:$j$ and x.options = $j$[{"key":"a","text":"(0, 2)"},{"key":"b","text":"(−3, 2)"},{"key":"c","text":"(−3, 1)"},{"key":"d","text":"(3, 2)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a⁰ = 1 for any base: set x $+ 3$ = 0.
x = −3, y = 1 + 1 = 2.

Why not the others:
- **A:** Make the exponent zero: x = −3.
- **C:** a⁰ = 1, plus 1 = 2.
- **D:** x $+ 3$ = 0 → x = −3.

> aˣ passes through (0, 1); shift accordingly.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $3^{x + 3} = 3$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−2"},{"key":"b","text":"0"},{"key":"c","text":"4"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:PD.M2.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $3^{x + 3} = 3$.$j$ and x.options = $j$[{"key":"a","text":"−2"},{"key":"b","text":"0"},{"key":"c","text":"4"},{"key":"d","text":"1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$$3 = 3^{1}$, so x $+ 3$ = 1.
x = −2.

Why not the others:
- **B:** Compare exponents, not values.
- **C:** x + (3) = 1 → x = 1 − (3).
- **D:** Subtract 3.

> aˣ passes through (0, 1); shift accordingly.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The graph of $y = 2^{x + 1} + 1$ always passes through the point:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"(1, 2)"},{"key":"b","text":"(−1, 1)"},{"key":"c","text":"(−1, 2)"},{"key":"d","text":"(0, 2)"}]$j$::jsonb, 'engine:PD.M2.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The graph of $y = 2^{x + 1} + 1$ always passes through the point:$j$ and x.options = $j$[{"key":"a","text":"(1, 2)"},{"key":"b","text":"(−1, 1)"},{"key":"c","text":"(−1, 2)"},{"key":"d","text":"(0, 2)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$a⁰ = 1 for any base: set x $+ 1$ = 0.
x = −1, y = 1 + 1 = 2.

Why not the others:
- **A:** x $+ 1$ = 0 → x = −1.
- **B:** a⁰ = 1, plus 1 = 2.
- **D:** Make the exponent zero: x = −1.

> aˣ passes through (0, 1); shift accordingly.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $2^{x - 2} = 2$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"3"},{"key":"c","text":"−1"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:PD.M2.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $2^{x - 2} = 2$.$j$ and x.options = $j$[{"key":"a","text":"1"},{"key":"b","text":"3"},{"key":"c","text":"−1"},{"key":"d","text":"4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$2 = 2^{1}$, so x $- 2$ = 1.
x = 3.

Why not the others:
- **A:** Subtract −2.
- **C:** x + (−2) = 1 → x = 1 − (−2).
- **D:** Compare exponents, not values.

> aˣ passes through (0, 1); shift accordingly.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $2^{x + 3} = 8$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"6"},{"key":"c","text":"0"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:PD.M2.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $2^{x + 3} = 8$.$j$ and x.options = $j$[{"key":"a","text":"5"},{"key":"b","text":"6"},{"key":"c","text":"0"},{"key":"d","text":"3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$8 = 2^{3}$, so x $+ 3$ = 3.
x = 0.

Why not the others:
- **A:** Compare exponents, not values.
- **B:** x + (3) = 3 → x = 3 − (3).
- **D:** Subtract 3.

> aˣ passes through (0, 1); shift accordingly.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $3^{x - 1} = 9$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"3"},{"key":"c","text":"2"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:PD.M2.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $3^{x - 1} = 9$.$j$ and x.options = $j$[{"key":"a","text":"1"},{"key":"b","text":"3"},{"key":"c","text":"2"},{"key":"d","text":"10"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$9 = 3^{2}$, so x $- 1$ = 2.
x = 3.

Why not the others:
- **A:** x + (−1) = 2 → x = 2 − (−1).
- **C:** Subtract −1.
- **D:** Compare exponents, not values.

> aˣ passes through (0, 1); shift accordingly.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The graph of $y = 2^{x - 1} + 1$ always passes through the point:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"(0, 2)"},{"key":"b","text":"(1, 1)"},{"key":"c","text":"(1, 2)"},{"key":"d","text":"(−1, 2)"}]$j$::jsonb, 'engine:PD.M2.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The graph of $y = 2^{x - 1} + 1$ always passes through the point:$j$ and x.options = $j$[{"key":"a","text":"(0, 2)"},{"key":"b","text":"(1, 1)"},{"key":"c","text":"(1, 2)"},{"key":"d","text":"(−1, 2)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$a⁰ = 1 for any base: set x $- 1$ = 0.
x = 1, y = 1 + 1 = 2.

Why not the others:
- **A:** Make the exponent zero: x = 1.
- **B:** a⁰ = 1, plus 1 = 2.
- **D:** x $- 1$ = 0 → x = 1.

> aˣ passes through (0, 1); shift accordingly.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $3^{x + 3} = 9$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"5"},{"key":"c","text":"−1"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:PD.M2.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $3^{x + 3} = 9$.$j$ and x.options = $j$[{"key":"a","text":"6"},{"key":"b","text":"5"},{"key":"c","text":"−1"},{"key":"d","text":"2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$9 = 3^{2}$, so x $+ 3$ = 2.
x = −1.

Why not the others:
- **A:** Compare exponents, not values.
- **B:** x + (3) = 2 → x = 2 − (3).
- **D:** Subtract 3.

> aˣ passes through (0, 1); shift accordingly.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $2^{x + 1} = 2$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"−1"},{"key":"c","text":"2"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:PD.M2.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $2^{x + 1} = 2$.$j$ and x.options = $j$[{"key":"a","text":"1"},{"key":"b","text":"−1"},{"key":"c","text":"2"},{"key":"d","text":"0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$$2 = 2^{1}$, so x $+ 1$ = 1.
x = 0.

Why not the others:
- **A:** Subtract 1.
- **B:** A common slip value — recheck each step.
- **C:** x + (1) = 1 → x = 1 − (1).

> aˣ passes through (0, 1); shift accordingly.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $2^{x - 1} = 8$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"3"},{"key":"c","text":"9"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:PD.M2.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $2^{x - 1} = 8$.$j$ and x.options = $j$[{"key":"a","text":"4"},{"key":"b","text":"3"},{"key":"c","text":"9"},{"key":"d","text":"2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$$8 = 2^{3}$, so x $- 1$ = 3.
x = 4.

Why not the others:
- **B:** Subtract −1.
- **C:** Compare exponents, not values.
- **D:** x + (−1) = 3 → x = 3 − (−1).

> aˣ passes through (0, 1); shift accordingly.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $3^{x + 2} = 9$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"7"},{"key":"b","text":"4"},{"key":"c","text":"0"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:PD.M2.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $3^{x + 2} = 9$.$j$ and x.options = $j$[{"key":"a","text":"7"},{"key":"b","text":"4"},{"key":"c","text":"0"},{"key":"d","text":"2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$9 = 3^{2}$, so x $+ 2$ = 2.
x = 0.

Why not the others:
- **A:** Compare exponents, not values.
- **B:** x + (2) = 2 → x = 2 − (2).
- **D:** Subtract 2.

> aˣ passes through (0, 1); shift accordingly.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $3^{x + 2} = 27$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"5"},{"key":"c","text":"3"},{"key":"d","text":"25"}]$j$::jsonb, 'engine:PD.M2.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $3^{x + 2} = 27$.$j$ and x.options = $j$[{"key":"a","text":"1"},{"key":"b","text":"5"},{"key":"c","text":"3"},{"key":"d","text":"25"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$$27 = 3^{3}$, so x $+ 2$ = 3.
x = 1.

Why not the others:
- **B:** x + (2) = 3 → x = 3 − (2).
- **C:** Subtract 2.
- **D:** Compare exponents, not values.

> aˣ passes through (0, 1); shift accordingly.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The graph of $y = 2^{x - 2} + 1$ always passes through the point:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"(2, 2)"},{"key":"b","text":"(−2, 2)"},{"key":"c","text":"(2, 1)"},{"key":"d","text":"(0, 2)"}]$j$::jsonb, 'engine:PD.M2.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The graph of $y = 2^{x - 2} + 1$ always passes through the point:$j$ and x.options = $j$[{"key":"a","text":"(2, 2)"},{"key":"b","text":"(−2, 2)"},{"key":"c","text":"(2, 1)"},{"key":"d","text":"(0, 2)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a⁰ = 1 for any base: set x $- 2$ = 0.
x = 2, y = 1 + 1 = 2.

Why not the others:
- **B:** x $- 2$ = 0 → x = 2.
- **C:** a⁰ = 1, plus 1 = 2.
- **D:** Make the exponent zero: x = 2.

> aˣ passes through (0, 1); shift accordingly.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The graph of $y = 2^{x + 2} + 1$ always passes through the point:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"(2, 2)"},{"key":"b","text":"(−2, 2)"},{"key":"c","text":"(0, 2)"},{"key":"d","text":"(−2, 1)"}]$j$::jsonb, 'engine:PD.M2.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The graph of $y = 2^{x + 2} + 1$ always passes through the point:$j$ and x.options = $j$[{"key":"a","text":"(2, 2)"},{"key":"b","text":"(−2, 2)"},{"key":"c","text":"(0, 2)"},{"key":"d","text":"(−2, 1)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a⁰ = 1 for any base: set x $+ 2$ = 0.
x = −2, y = 1 + 1 = 2.

Why not the others:
- **A:** x $+ 2$ = 0 → x = −2.
- **C:** Make the exponent zero: x = −2.
- **D:** a⁰ = 1, plus 1 = 2.

> aˣ passes through (0, 1); shift accordingly.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $3^{x + 1} = 27$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"3"},{"key":"c","text":"26"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:PD.M2.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $3^{x + 1} = 27$.$j$ and x.options = $j$[{"key":"a","text":"2"},{"key":"b","text":"3"},{"key":"c","text":"26"},{"key":"d","text":"4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$$27 = 3^{3}$, so x $+ 1$ = 3.
x = 2.

Why not the others:
- **B:** Subtract 1.
- **C:** Compare exponents, not values.
- **D:** x + (1) = 3 → x = 3 − (1).

> aˣ passes through (0, 1); shift accordingly.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $3^{x + 1} = 9$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"2"},{"key":"c","text":"1"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:PD.M2.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $3^{x + 1} = 9$.$j$ and x.options = $j$[{"key":"a","text":"3"},{"key":"b","text":"2"},{"key":"c","text":"1"},{"key":"d","text":"8"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$9 = 3^{2}$, so x $+ 1$ = 2.
x = 1.

Why not the others:
- **A:** x + (1) = 2 → x = 2 − (1).
- **B:** Subtract 1.
- **D:** Compare exponents, not values.

> aˣ passes through (0, 1); shift accordingly.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the eccentricity of the hyperbola $\dfrac{x^2}{25} - \dfrac{y^2}{144} = 1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\frac{26}{5}$"},{"key":"b","text":"$\\frac{12}{5}$"},{"key":"c","text":"$\\frac{13}{10}$"},{"key":"d","text":"$\\frac{13}{5}$"}]$j$::jsonb, 'engine:PD.M3.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the eccentricity of the hyperbola $\dfrac{x^2}{25} - \dfrac{y^2}{144} = 1$.$j$ and x.options = $j$[{"key":"a","text":"$\\frac{26}{5}$"},{"key":"b","text":"$\\frac{12}{5}$"},{"key":"c","text":"$\\frac{13}{10}$"},{"key":"d","text":"$\\frac{13}{5}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$c² = a² + b² = 169 → c = 13.
e = $\frac{13}{5}$.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** e = c/a with c² = a² + b².
- **C:** A common slip value — recheck each step.

> Hyperbola: c² = a² + b², e = c/a > 1, asymptotes y = ±(b/a)x.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the eccentricity of the hyperbola $\dfrac{x^2}{144} - \dfrac{y^2}{25} = 1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\frac{5}{12}$"},{"key":"b","text":"$\\frac{13}{12}$"},{"key":"c","text":"$\\frac{13}{6}$"},{"key":"d","text":"$\\frac{25}{12}$"}]$j$::jsonb, 'engine:PD.M3.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the eccentricity of the hyperbola $\dfrac{x^2}{144} - \dfrac{y^2}{25} = 1$.$j$ and x.options = $j$[{"key":"a","text":"$\\frac{5}{12}$"},{"key":"b","text":"$\\frac{13}{12}$"},{"key":"c","text":"$\\frac{13}{6}$"},{"key":"d","text":"$\\frac{25}{12}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$c² = a² + b² = 169 → c = 13.
e = $\frac{13}{12}$.

Why not the others:
- **A:** e = c/a with c² = a² + b².
- **C:** A common slip value — recheck each step.
- **D:** A common slip value — recheck each step.

> Hyperbola: c² = a² + b², e = c/a > 1, asymptotes y = ±(b/a)x.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the eccentricity of the hyperbola $\dfrac{x^2}{16} - \dfrac{y^2}{9} = 1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\frac{3}{4}$"},{"key":"b","text":"$\\frac{4}{5}$"},{"key":"c","text":"$\\frac{5}{4}$"},{"key":"d","text":"$\\frac{3}{5}$"}]$j$::jsonb, 'engine:PD.M3.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the eccentricity of the hyperbola $\dfrac{x^2}{16} - \dfrac{y^2}{9} = 1$.$j$ and x.options = $j$[{"key":"a","text":"$\\frac{3}{4}$"},{"key":"b","text":"$\\frac{4}{5}$"},{"key":"c","text":"$\\frac{5}{4}$"},{"key":"d","text":"$\\frac{3}{5}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$c² = a² + b² = 25 → c = 5.
e = $\frac{5}{4}$.

Why not the others:
- **A:** e = c/a with c² = a² + b².
- **B:** Hyperbola e > 1.
- **D:** e = c/a, with c² = a² + b².

> Hyperbola: c² = a² + b², e = c/a > 1, asymptotes y = ±(b/a)x.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the eccentricity of the hyperbola $\dfrac{x^2}{36} - \dfrac{y^2}{64} = 1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\frac{5}{3}$"},{"key":"b","text":"$\\frac{3}{5}$"},{"key":"c","text":"$\\frac{4}{3}$"},{"key":"d","text":"$\\frac{4}{5}$"}]$j$::jsonb, 'engine:PD.M3.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the eccentricity of the hyperbola $\dfrac{x^2}{36} - \dfrac{y^2}{64} = 1$.$j$ and x.options = $j$[{"key":"a","text":"$\\frac{5}{3}$"},{"key":"b","text":"$\\frac{3}{5}$"},{"key":"c","text":"$\\frac{4}{3}$"},{"key":"d","text":"$\\frac{4}{5}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$c² = a² + b² = 100 → c = 10.
e = $\frac{5}{3}$.

Why not the others:
- **B:** Hyperbola e > 1.
- **C:** e = c/a with c² = a² + b².
- **D:** e = c/a, with c² = a² + b².

> Hyperbola: c² = a² + b², e = c/a > 1, asymptotes y = ±(b/a)x.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the eccentricity of the hyperbola $\dfrac{x^2}{64} - \dfrac{y^2}{36} = 1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\frac{4}{5}$"},{"key":"b","text":"$\\frac{3}{5}$"},{"key":"c","text":"$\\frac{5}{4}$"},{"key":"d","text":"$\\frac{3}{4}$"}]$j$::jsonb, 'engine:PD.M3.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the eccentricity of the hyperbola $\dfrac{x^2}{64} - \dfrac{y^2}{36} = 1$.$j$ and x.options = $j$[{"key":"a","text":"$\\frac{4}{5}$"},{"key":"b","text":"$\\frac{3}{5}$"},{"key":"c","text":"$\\frac{5}{4}$"},{"key":"d","text":"$\\frac{3}{4}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$c² = a² + b² = 100 → c = 10.
e = $\frac{5}{4}$.

Why not the others:
- **A:** Hyperbola e > 1.
- **B:** e = c/a, with c² = a² + b².
- **D:** e = c/a with c² = a² + b².

> Hyperbola: c² = a² + b², e = c/a > 1, asymptotes y = ±(b/a)x.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the eccentricity of the hyperbola $\dfrac{x^2}{9} - \dfrac{y^2}{16} = 1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\frac{4}{3}$"},{"key":"b","text":"$\\frac{4}{5}$"},{"key":"c","text":"$\\frac{5}{3}$"},{"key":"d","text":"$\\frac{3}{5}$"}]$j$::jsonb, 'engine:PD.M3.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the eccentricity of the hyperbola $\dfrac{x^2}{9} - \dfrac{y^2}{16} = 1$.$j$ and x.options = $j$[{"key":"a","text":"$\\frac{4}{3}$"},{"key":"b","text":"$\\frac{4}{5}$"},{"key":"c","text":"$\\frac{5}{3}$"},{"key":"d","text":"$\\frac{3}{5}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$c² = a² + b² = 25 → c = 5.
e = $\frac{5}{3}$.

Why not the others:
- **A:** e = c/a with c² = a² + b².
- **B:** e = c/a, with c² = a² + b².
- **D:** Hyperbola e > 1.

> Hyperbola: c² = a² + b², e = c/a > 1, asymptotes y = ±(b/a)x.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the asymptotes of the hyperbola $\dfrac{x^2}{25} - \dfrac{y^2}{144} = 1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$y = \\pm\\dfrac{144}{25}x$"},{"key":"b","text":"$y = \\pm\\dfrac{13}{5}x$"},{"key":"c","text":"$y = \\pm\\dfrac{5}{12}x$"},{"key":"d","text":"$y = \\pm\\dfrac{12}{5}x$"}]$j$::jsonb, 'engine:PD.M3.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the asymptotes of the hyperbola $\dfrac{x^2}{25} - \dfrac{y^2}{144} = 1$.$j$ and x.options = $j$[{"key":"a","text":"$y = \\pm\\dfrac{144}{25}x$"},{"key":"b","text":"$y = \\pm\\dfrac{13}{5}x$"},{"key":"c","text":"$y = \\pm\\dfrac{5}{12}x$"},{"key":"d","text":"$y = \\pm\\dfrac{12}{5}x$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Set the right side to 0: x²/25 = y²/144.
y = ±(12/5)x.

Why not the others:
- **A:** Take square roots.
- **B:** Asymptote slope is b/a, not c/a.
- **C:** x²/a² − y²/b² = 1 → y = ±(b/a)x.

> Hyperbola: c² = a² + b², e = c/a > 1, asymptotes y = ±(b/a)x.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the asymptotes of the hyperbola $\dfrac{x^2}{9} - \dfrac{y^2}{16} = 1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$y = \\pm\\dfrac{5}{3}x$"},{"key":"b","text":"$y = \\pm\\dfrac{3}{4}x$"},{"key":"c","text":"$y = \\pm\\dfrac{16}{9}x$"},{"key":"d","text":"$y = \\pm\\dfrac{4}{3}x$"}]$j$::jsonb, 'engine:PD.M3.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the asymptotes of the hyperbola $\dfrac{x^2}{9} - \dfrac{y^2}{16} = 1$.$j$ and x.options = $j$[{"key":"a","text":"$y = \\pm\\dfrac{5}{3}x$"},{"key":"b","text":"$y = \\pm\\dfrac{3}{4}x$"},{"key":"c","text":"$y = \\pm\\dfrac{16}{9}x$"},{"key":"d","text":"$y = \\pm\\dfrac{4}{3}x$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Set the right side to 0: x²/9 = y²/16.
y = ±(4/3)x.

Why not the others:
- **A:** Asymptote slope is b/a, not c/a.
- **B:** x²/a² − y²/b² = 1 → y = ±(b/a)x.
- **C:** Take square roots.

> Hyperbola: c² = a² + b², e = c/a > 1, asymptotes y = ±(b/a)x.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the asymptotes of the hyperbola $\dfrac{x^2}{36} - \dfrac{y^2}{64} = 1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$y = \\pm\\dfrac{64}{36}x$"},{"key":"b","text":"$y = \\pm\\dfrac{8}{6}x$"},{"key":"c","text":"$y = \\pm\\dfrac{6}{8}x$"},{"key":"d","text":"$y = \\pm\\dfrac{10}{6}x$"}]$j$::jsonb, 'engine:PD.M3.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the asymptotes of the hyperbola $\dfrac{x^2}{36} - \dfrac{y^2}{64} = 1$.$j$ and x.options = $j$[{"key":"a","text":"$y = \\pm\\dfrac{64}{36}x$"},{"key":"b","text":"$y = \\pm\\dfrac{8}{6}x$"},{"key":"c","text":"$y = \\pm\\dfrac{6}{8}x$"},{"key":"d","text":"$y = \\pm\\dfrac{10}{6}x$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Set the right side to 0: x²/36 = y²/64.
y = ±(8/6)x.

Why not the others:
- **A:** Take square roots.
- **C:** x²/a² − y²/b² = 1 → y = ±(b/a)x.
- **D:** Asymptote slope is b/a, not c/a.

> Hyperbola: c² = a² + b², e = c/a > 1, asymptotes y = ±(b/a)x.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the asymptotes of the hyperbola $\dfrac{x^2}{64} - \dfrac{y^2}{36} = 1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$y = \\pm\\dfrac{10}{8}x$"},{"key":"b","text":"$y = \\pm\\dfrac{8}{6}x$"},{"key":"c","text":"$y = \\pm\\dfrac{6}{8}x$"},{"key":"d","text":"$y = \\pm\\dfrac{36}{64}x$"}]$j$::jsonb, 'engine:PD.M3.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the asymptotes of the hyperbola $\dfrac{x^2}{64} - \dfrac{y^2}{36} = 1$.$j$ and x.options = $j$[{"key":"a","text":"$y = \\pm\\dfrac{10}{8}x$"},{"key":"b","text":"$y = \\pm\\dfrac{8}{6}x$"},{"key":"c","text":"$y = \\pm\\dfrac{6}{8}x$"},{"key":"d","text":"$y = \\pm\\dfrac{36}{64}x$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Set the right side to 0: x²/64 = y²/36.
y = ±(6/8)x.

Why not the others:
- **A:** Asymptote slope is b/a, not c/a.
- **B:** x²/a² − y²/b² = 1 → y = ±(b/a)x.
- **D:** Take square roots.

> Hyperbola: c² = a² + b², e = c/a > 1, asymptotes y = ±(b/a)x.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the asymptotes of the hyperbola $\dfrac{x^2}{144} - \dfrac{y^2}{25} = 1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$y = \\pm\\dfrac{25}{144}x$"},{"key":"b","text":"$y = \\pm\\dfrac{13}{12}x$"},{"key":"c","text":"$y = \\pm\\dfrac{12}{5}x$"},{"key":"d","text":"$y = \\pm\\dfrac{5}{12}x$"}]$j$::jsonb, 'engine:PD.M3.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the asymptotes of the hyperbola $\dfrac{x^2}{144} - \dfrac{y^2}{25} = 1$.$j$ and x.options = $j$[{"key":"a","text":"$y = \\pm\\dfrac{25}{144}x$"},{"key":"b","text":"$y = \\pm\\dfrac{13}{12}x$"},{"key":"c","text":"$y = \\pm\\dfrac{12}{5}x$"},{"key":"d","text":"$y = \\pm\\dfrac{5}{12}x$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Set the right side to 0: x²/144 = y²/25.
y = ±(5/12)x.

Why not the others:
- **A:** Take square roots.
- **B:** Asymptote slope is b/a, not c/a.
- **C:** x²/a² − y²/b² = 1 → y = ±(b/a)x.

> Hyperbola: c² = a² + b², e = c/a > 1, asymptotes y = ±(b/a)x.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the asymptotes of the hyperbola $\dfrac{x^2}{16} - \dfrac{y^2}{9} = 1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$y = \\pm\\dfrac{3}{4}x$"},{"key":"b","text":"$y = \\pm\\dfrac{9}{16}x$"},{"key":"c","text":"$y = \\pm\\dfrac{4}{3}x$"},{"key":"d","text":"$y = \\pm\\dfrac{5}{4}x$"}]$j$::jsonb, 'engine:PD.M3.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the asymptotes of the hyperbola $\dfrac{x^2}{16} - \dfrac{y^2}{9} = 1$.$j$ and x.options = $j$[{"key":"a","text":"$y = \\pm\\dfrac{3}{4}x$"},{"key":"b","text":"$y = \\pm\\dfrac{9}{16}x$"},{"key":"c","text":"$y = \\pm\\dfrac{4}{3}x$"},{"key":"d","text":"$y = \\pm\\dfrac{5}{4}x$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Set the right side to 0: x²/16 = y²/9.
y = ±(3/4)x.

Why not the others:
- **B:** Take square roots.
- **C:** x²/a² − y²/b² = 1 → y = ±(b/a)x.
- **D:** Asymptote slope is b/a, not c/a.

> Hyperbola: c² = a² + b², e = c/a > 1, asymptotes y = ±(b/a)x.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = (4, -2)$ and $\vec b = (1, m)$ are parallel. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$-\\frac{1}{2}$"},{"key":"b","text":"−2"},{"key":"c","text":"2"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb, 'engine:PD.M3.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$\vec a = (4, -2)$ and $\vec b = (1, m)$ are parallel. Find m.$j$ and x.options = $j$[{"key":"a","text":"$-\\frac{1}{2}$"},{"key":"b","text":"−2"},{"key":"c","text":"2"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$∥ ⇔ x₁y₂ = x₂y₁: 4m = −2·1.
m = $-\frac{1}{2}$.

Why not the others:
- **B:** Cross-multiply: 4m = −2.
- **C:** That is the perpendicular condition.
- **D:** x₁y₂ − x₂y₁ = 0 → 4m − −2·1 = 0.

> ⊥: x₁x₂ + y₁y₂ = 0; ∥: x₁y₂ − x₂y₁ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = (2, -1)$ and $\vec b = (-3, m)$ are parallel. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\frac{3}{2}$"},{"key":"b","text":"$-\\frac{3}{2}$"},{"key":"c","text":"−6"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:PD.M3.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$\vec a = (2, -1)$ and $\vec b = (-3, m)$ are parallel. Find m.$j$ and x.options = $j$[{"key":"a","text":"$\\frac{3}{2}$"},{"key":"b","text":"$-\\frac{3}{2}$"},{"key":"c","text":"−6"},{"key":"d","text":"6"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$∥ ⇔ x₁y₂ = x₂y₁: 2m = −1·−3.
m = $\frac{3}{2}$.

Why not the others:
- **B:** x₁y₂ − x₂y₁ = 0 → 2m − −1·−3 = 0.
- **C:** That is the perpendicular condition.
- **D:** Cross-multiply: 2m = 3.

> ⊥: x₁x₂ + y₁y₂ = 0; ∥: x₁y₂ − x₂y₁ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = (4, -1)$ and $\vec b = (-3, m)$ are parallel. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−12"},{"key":"b","text":"$-\\frac{3}{4}$"},{"key":"c","text":"$\\frac{3}{4}$"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:PD.M3.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$\vec a = (4, -1)$ and $\vec b = (-3, m)$ are parallel. Find m.$j$ and x.options = $j$[{"key":"a","text":"−12"},{"key":"b","text":"$-\\frac{3}{4}$"},{"key":"c","text":"$\\frac{3}{4}$"},{"key":"d","text":"12"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$∥ ⇔ x₁y₂ = x₂y₁: 4m = −1·−3.
m = $\frac{3}{4}$.

Why not the others:
- **A:** That is the perpendicular condition.
- **B:** x₁y₂ − x₂y₁ = 0 → 4m − −1·−3 = 0.
- **D:** Cross-multiply: 4m = 3.

> ⊥: x₁x₂ + y₁y₂ = 0; ∥: x₁y₂ − x₂y₁ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = (3, -4)$ and $\vec b = (2, m)$ are parallel. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$-\\frac{3}{2}$"},{"key":"b","text":"$-\\frac{8}{3}$"},{"key":"c","text":"$\\frac{8}{3}$"},{"key":"d","text":"$\\frac{3}{2}$"}]$j$::jsonb, 'engine:PD.M3.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$\vec a = (3, -4)$ and $\vec b = (2, m)$ are parallel. Find m.$j$ and x.options = $j$[{"key":"a","text":"$-\\frac{3}{2}$"},{"key":"b","text":"$-\\frac{8}{3}$"},{"key":"c","text":"$\\frac{8}{3}$"},{"key":"d","text":"$\\frac{3}{2}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$∥ ⇔ x₁y₂ = x₂y₁: 3m = −4·2.
m = $-\frac{8}{3}$.

Why not the others:
- **A:** Cross-multiply: 3m = −8.
- **C:** x₁y₂ − x₂y₁ = 0 → 3m − −4·2 = 0.
- **D:** That is the perpendicular condition.

> ⊥: x₁x₂ + y₁y₂ = 0; ∥: x₁y₂ − x₂y₁ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = (4, -2)$ and $\vec b = (-1, m)$ are parallel. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"−2"},{"key":"c","text":"$-\\frac{1}{2}$"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb, 'engine:PD.M3.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$\vec a = (4, -2)$ and $\vec b = (-1, m)$ are parallel. Find m.$j$ and x.options = $j$[{"key":"a","text":"2"},{"key":"b","text":"−2"},{"key":"c","text":"$-\\frac{1}{2}$"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$∥ ⇔ x₁y₂ = x₂y₁: 4m = −2·−1.
m = $\frac{1}{2}$.

Why not the others:
- **A:** Cross-multiply: 4m = 2.
- **B:** That is the perpendicular condition.
- **C:** x₁y₂ − x₂y₁ = 0 → 4m − −2·−1 = 0.

> ⊥: x₁x₂ + y₁y₂ = 0; ∥: x₁y₂ − x₂y₁ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = (2, -3)$ and $\vec b = (-2, m)$ are parallel. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−3"},{"key":"b","text":"$\\frac{4}{3}$"},{"key":"c","text":"3"},{"key":"d","text":"$-\\frac{4}{3}$"}]$j$::jsonb, 'engine:PD.M3.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$\vec a = (2, -3)$ and $\vec b = (-2, m)$ are parallel. Find m.$j$ and x.options = $j$[{"key":"a","text":"−3"},{"key":"b","text":"$\\frac{4}{3}$"},{"key":"c","text":"3"},{"key":"d","text":"$-\\frac{4}{3}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$∥ ⇔ x₁y₂ = x₂y₁: 2m = −3·−2.
m = 3.

Why not the others:
- **A:** x₁y₂ − x₂y₁ = 0 → 2m − −3·−2 = 0.
- **B:** Cross-multiply: 2m = 6.
- **D:** That is the perpendicular condition.

> ⊥: x₁x₂ + y₁y₂ = 0; ∥: x₁y₂ − x₂y₁ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = (1, 1)$ and $\vec b = (-2, m)$ are perpendicular. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−2"},{"key":"b","text":"1"},{"key":"c","text":"4"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:PD.M3.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$\vec a = (1, 1)$ and $\vec b = (-2, m)$ are perpendicular. Find m.$j$ and x.options = $j$[{"key":"a","text":"−2"},{"key":"b","text":"1"},{"key":"c","text":"4"},{"key":"d","text":"2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$⊥ ⇔ a·b = 0: −2 + 1m = 0.
m = 2.

Why not the others:
- **A:** a·b = 0 → 1·−2 + 1m = 0.
- **B:** A common slip value — recheck each step.
- **C:** A common slip value — recheck each step.

> ⊥: x₁x₂ + y₁y₂ = 0; ∥: x₁y₂ − x₂y₁ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = (3, -4)$ and $\vec b = (4, m)$ are parallel. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"$-\\frac{16}{3}$"},{"key":"c","text":"−3"},{"key":"d","text":"$\\frac{16}{3}$"}]$j$::jsonb, 'engine:PD.M3.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$\vec a = (3, -4)$ and $\vec b = (4, m)$ are parallel. Find m.$j$ and x.options = $j$[{"key":"a","text":"3"},{"key":"b","text":"$-\\frac{16}{3}$"},{"key":"c","text":"−3"},{"key":"d","text":"$\\frac{16}{3}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$∥ ⇔ x₁y₂ = x₂y₁: 3m = −4·4.
m = $-\frac{16}{3}$.

Why not the others:
- **A:** That is the perpendicular condition.
- **C:** Cross-multiply: 3m = −16.
- **D:** x₁y₂ − x₂y₁ = 0 → 3m − −4·4 = 0.

> ⊥: x₁x₂ + y₁y₂ = 0; ∥: x₁y₂ − x₂y₁ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = (3, -4)$ and $\vec b = (1, m)$ are perpendicular. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$-\\frac{4}{3}$"},{"key":"b","text":"$\\frac{3}{4}$"},{"key":"c","text":"$-\\frac{3}{4}$"},{"key":"d","text":"$\\frac{4}{3}$"}]$j$::jsonb, 'engine:PD.M3.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$\vec a = (3, -4)$ and $\vec b = (1, m)$ are perpendicular. Find m.$j$ and x.options = $j$[{"key":"a","text":"$-\\frac{4}{3}$"},{"key":"b","text":"$\\frac{3}{4}$"},{"key":"c","text":"$-\\frac{3}{4}$"},{"key":"d","text":"$\\frac{4}{3}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$⊥ ⇔ a·b = 0: 3 + −4m = 0.
m = $\frac{3}{4}$.

Why not the others:
- **A:** That is the parallel condition.
- **C:** a·b = 0 → 3·1 + −4m = 0.
- **D:** Solve 3 + −4m = 0.

> ⊥: x₁x₂ + y₁y₂ = 0; ∥: x₁y₂ − x₂y₁ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = (4, 4)$ and $\vec b = (-4, m)$ are perpendicular. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"4"},{"key":"c","text":"8"},{"key":"d","text":"−4"}]$j$::jsonb, 'engine:PD.M3.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$\vec a = (4, 4)$ and $\vec b = (-4, m)$ are perpendicular. Find m.$j$ and x.options = $j$[{"key":"a","text":"2"},{"key":"b","text":"4"},{"key":"c","text":"8"},{"key":"d","text":"−4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$⊥ ⇔ a·b = 0: −16 + 4m = 0.
m = 4.

Why not the others:
- **A:** A common slip value — recheck each step.
- **C:** A common slip value — recheck each step.
- **D:** a·b = 0 → 4·−4 + 4m = 0.

> ⊥: x₁x₂ + y₁y₂ = 0; ∥: x₁y₂ − x₂y₁ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = (3, -3)$ and $\vec b = (-3, m)$ are parallel. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−3"},{"key":"b","text":"3"},{"key":"c","text":"6"},{"key":"d","text":"$\\frac{3}{2}$"}]$j$::jsonb, 'engine:PD.M3.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$\vec a = (3, -3)$ and $\vec b = (-3, m)$ are parallel. Find m.$j$ and x.options = $j$[{"key":"a","text":"−3"},{"key":"b","text":"3"},{"key":"c","text":"6"},{"key":"d","text":"$\\frac{3}{2}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$∥ ⇔ x₁y₂ = x₂y₁: 3m = −3·−3.
m = 3.

Why not the others:
- **A:** That is the perpendicular condition.
- **C:** A common slip value — recheck each step.
- **D:** A common slip value — recheck each step.

> ⊥: x₁x₂ + y₁y₂ = 0; ∥: x₁y₂ − x₂y₁ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = (2, -4)$ and $\vec b = (2, m)$ are parallel. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"−1"},{"key":"c","text":"4"},{"key":"d","text":"−4"}]$j$::jsonb, 'engine:PD.M3.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$\vec a = (2, -4)$ and $\vec b = (2, m)$ are parallel. Find m.$j$ and x.options = $j$[{"key":"a","text":"1"},{"key":"b","text":"−1"},{"key":"c","text":"4"},{"key":"d","text":"−4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$∥ ⇔ x₁y₂ = x₂y₁: 2m = −4·2.
m = −4.

Why not the others:
- **A:** That is the perpendicular condition.
- **B:** Cross-multiply: 2m = −8.
- **C:** x₁y₂ − x₂y₁ = 0 → 2m − −4·2 = 0.

> ⊥: x₁x₂ + y₁y₂ = 0; ∥: x₁y₂ − x₂y₁ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = (4, -4)$ and $\vec b = (3, m)$ are perpendicular. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"−3"},{"key":"c","text":"3"},{"key":"d","text":"$\\frac{3}{2}$"}]$j$::jsonb, 'engine:PD.M3.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$\vec a = (4, -4)$ and $\vec b = (3, m)$ are perpendicular. Find m.$j$ and x.options = $j$[{"key":"a","text":"6"},{"key":"b","text":"−3"},{"key":"c","text":"3"},{"key":"d","text":"$\\frac{3}{2}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$⊥ ⇔ a·b = 0: 12 + −4m = 0.
m = 3.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** a·b = 0 → 4·3 + −4m = 0.
- **D:** A common slip value — recheck each step.

> ⊥: x₁x₂ + y₁y₂ = 0; ∥: x₁y₂ − x₂y₁ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = (1, -1)$ and $\vec b = (-2, m)$ are perpendicular. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−4"},{"key":"b","text":"2"},{"key":"c","text":"−1"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:PD.M3.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$\vec a = (1, -1)$ and $\vec b = (-2, m)$ are perpendicular. Find m.$j$ and x.options = $j$[{"key":"a","text":"−4"},{"key":"b","text":"2"},{"key":"c","text":"−1"},{"key":"d","text":"−2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$⊥ ⇔ a·b = 0: −2 + −1m = 0.
m = −2.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** a·b = 0 → 1·−2 + −1m = 0.
- **C:** A common slip value — recheck each step.

> ⊥: x₁x₂ + y₁y₂ = 0; ∥: x₁y₂ − x₂y₁ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = (3, 1)$ and $\vec b = (-4, m)$ are parallel. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−12"},{"key":"b","text":"$-\\frac{4}{3}$"},{"key":"c","text":"12"},{"key":"d","text":"$\\frac{4}{3}$"}]$j$::jsonb, 'engine:PD.M3.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$\vec a = (3, 1)$ and $\vec b = (-4, m)$ are parallel. Find m.$j$ and x.options = $j$[{"key":"a","text":"−12"},{"key":"b","text":"$-\\frac{4}{3}$"},{"key":"c","text":"12"},{"key":"d","text":"$\\frac{4}{3}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$∥ ⇔ x₁y₂ = x₂y₁: 3m = 1·−4.
m = $-\frac{4}{3}$.

Why not the others:
- **A:** Cross-multiply: 3m = −4.
- **C:** That is the perpendicular condition.
- **D:** x₁y₂ − x₂y₁ = 0 → 3m − 1·−4 = 0.

> ⊥: x₁x₂ + y₁y₂ = 0; ∥: x₁y₂ − x₂y₁ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = (3, 1)$ and $\vec b = (2, m)$ are parallel. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"−6"},{"key":"c","text":"$-\\frac{2}{3}$"},{"key":"d","text":"$\\frac{2}{3}$"}]$j$::jsonb, 'engine:PD.M3.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$\vec a = (3, 1)$ and $\vec b = (2, m)$ are parallel. Find m.$j$ and x.options = $j$[{"key":"a","text":"6"},{"key":"b","text":"−6"},{"key":"c","text":"$-\\frac{2}{3}$"},{"key":"d","text":"$\\frac{2}{3}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$∥ ⇔ x₁y₂ = x₂y₁: 3m = 1·2.
m = $\frac{2}{3}$.

Why not the others:
- **A:** Cross-multiply: 3m = 2.
- **B:** That is the perpendicular condition.
- **C:** x₁y₂ − x₂y₁ = 0 → 3m − 1·2 = 0.

> ⊥: x₁x₂ + y₁y₂ = 0; ∥: x₁y₂ − x₂y₁ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = (3, 4)$ and $\vec b = (-3, m)$ are perpendicular. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"−4"},{"key":"c","text":"$-\\frac{9}{4}$"},{"key":"d","text":"$\\frac{9}{4}$"}]$j$::jsonb, 'engine:PD.M3.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$\vec a = (3, 4)$ and $\vec b = (-3, m)$ are perpendicular. Find m.$j$ and x.options = $j$[{"key":"a","text":"4"},{"key":"b","text":"−4"},{"key":"c","text":"$-\\frac{9}{4}$"},{"key":"d","text":"$\\frac{9}{4}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$⊥ ⇔ a·b = 0: −9 + 4m = 0.
m = $\frac{9}{4}$.

Why not the others:
- **A:** Solve −9 + 4m = 0.
- **B:** That is the parallel condition.
- **C:** a·b = 0 → 3·−3 + 4m = 0.

> ⊥: x₁x₂ + y₁y₂ = 0; ∥: x₁y₂ − x₂y₁ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = (4, -1)$ and $\vec b = (-3, m)$ are perpendicular. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−12"},{"key":"b","text":"12"},{"key":"c","text":"$\\frac{3}{4}$"},{"key":"d","text":"$-\\frac{3}{4}$"}]$j$::jsonb, 'engine:PD.M3.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$\vec a = (4, -1)$ and $\vec b = (-3, m)$ are perpendicular. Find m.$j$ and x.options = $j$[{"key":"a","text":"−12"},{"key":"b","text":"12"},{"key":"c","text":"$\\frac{3}{4}$"},{"key":"d","text":"$-\\frac{3}{4}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$⊥ ⇔ a·b = 0: −12 + −1m = 0.
m = −12.

Why not the others:
- **B:** a·b = 0 → 4·−3 + −1m = 0.
- **C:** That is the parallel condition.
- **D:** Solve −12 + −1m = 0.

> ⊥: x₁x₂ + y₁y₂ = 0; ∥: x₁y₂ − x₂y₁ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = (4, 3)$ and $\vec b = (4, m)$ are perpendicular. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"$\\frac{16}{3}$"},{"key":"c","text":"$-\\frac{16}{3}$"},{"key":"d","text":"−3"}]$j$::jsonb, 'engine:PD.M3.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$\vec a = (4, 3)$ and $\vec b = (4, m)$ are perpendicular. Find m.$j$ and x.options = $j$[{"key":"a","text":"3"},{"key":"b","text":"$\\frac{16}{3}$"},{"key":"c","text":"$-\\frac{16}{3}$"},{"key":"d","text":"−3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$⊥ ⇔ a·b = 0: 16 + 3m = 0.
m = $-\frac{16}{3}$.

Why not the others:
- **A:** That is the parallel condition.
- **B:** a·b = 0 → 4·4 + 3m = 0.
- **D:** Solve 16 + 3m = 0.

> ⊥: x₁x₂ + y₁y₂ = 0; ∥: x₁y₂ − x₂y₁ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = (1, 1)$ and $\vec b = (3, m)$ are parallel. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−3"},{"key":"b","text":"6"},{"key":"c","text":"3"},{"key":"d","text":"$\\frac{3}{2}$"}]$j$::jsonb, 'engine:PD.M3.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$\vec a = (1, 1)$ and $\vec b = (3, m)$ are parallel. Find m.$j$ and x.options = $j$[{"key":"a","text":"−3"},{"key":"b","text":"6"},{"key":"c","text":"3"},{"key":"d","text":"$\\frac{3}{2}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$∥ ⇔ x₁y₂ = x₂y₁: 1m = 1·3.
m = 3.

Why not the others:
- **A:** That is the perpendicular condition.
- **B:** A common slip value — recheck each step.
- **D:** A common slip value — recheck each step.

> ⊥: x₁x₂ + y₁y₂ = 0; ∥: x₁y₂ − x₂y₁ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = (1, -2)$ and $\vec b = (-2, m)$ are perpendicular. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−4"},{"key":"b","text":"−1"},{"key":"c","text":"1"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:PD.M3.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$\vec a = (1, -2)$ and $\vec b = (-2, m)$ are perpendicular. Find m.$j$ and x.options = $j$[{"key":"a","text":"−4"},{"key":"b","text":"−1"},{"key":"c","text":"1"},{"key":"d","text":"4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$⊥ ⇔ a·b = 0: −2 + −2m = 0.
m = −1.

Why not the others:
- **A:** Solve −2 + −2m = 0.
- **C:** a·b = 0 → 1·−2 + −2m = 0.
- **D:** That is the parallel condition.

> ⊥: x₁x₂ + y₁y₂ = 0; ∥: x₁y₂ − x₂y₁ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = (1, 1)$ and $\vec b = (3, m)$ are perpendicular. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−6"},{"key":"b","text":"3"},{"key":"c","text":"−3"},{"key":"d","text":"$-\\frac{3}{2}$"}]$j$::jsonb, 'engine:PD.M3.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$\vec a = (1, 1)$ and $\vec b = (3, m)$ are perpendicular. Find m.$j$ and x.options = $j$[{"key":"a","text":"−6"},{"key":"b","text":"3"},{"key":"c","text":"−3"},{"key":"d","text":"$-\\frac{3}{2}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$⊥ ⇔ a·b = 0: 3 + 1m = 0.
m = −3.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** a·b = 0 → 1·3 + 1m = 0.
- **D:** A common slip value — recheck each step.

> ⊥: x₁x₂ + y₁y₂ = 0; ∥: x₁y₂ − x₂y₁ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = (3, 1)$ and $\vec b = (-2, m)$ are perpendicular. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"−6"},{"key":"c","text":"$-\\frac{2}{3}$"},{"key":"d","text":"$\\frac{2}{3}$"}]$j$::jsonb, 'engine:PD.M3.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$\vec a = (3, 1)$ and $\vec b = (-2, m)$ are perpendicular. Find m.$j$ and x.options = $j$[{"key":"a","text":"6"},{"key":"b","text":"−6"},{"key":"c","text":"$-\\frac{2}{3}$"},{"key":"d","text":"$\\frac{2}{3}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$⊥ ⇔ a·b = 0: −6 + 1m = 0.
m = 6.

Why not the others:
- **B:** a·b = 0 → 3·−2 + 1m = 0.
- **C:** That is the parallel condition.
- **D:** Solve −6 + 1m = 0.

> ⊥: x₁x₂ + y₁y₂ = 0; ∥: x₁y₂ − x₂y₁ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = (2, -4)$ and $\vec b = (-1, m)$ are perpendicular. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−2"},{"key":"b","text":"$-\\frac{1}{2}$"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:PD.M3.6.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$\vec a = (2, -4)$ and $\vec b = (-1, m)$ are perpendicular. Find m.$j$ and x.options = $j$[{"key":"a","text":"−2"},{"key":"b","text":"$-\\frac{1}{2}$"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$⊥ ⇔ a·b = 0: −2 + −4m = 0.
m = $-\frac{1}{2}$.

Why not the others:
- **A:** Solve −2 + −4m = 0.
- **C:** a·b = 0 → 2·−1 + −4m = 0.
- **D:** That is the parallel condition.

> ⊥: x₁x₂ + y₁y₂ = 0; ∥: x₁y₂ − x₂y₁ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In the complex plane, $z = \dfrac{2}{1+i}$ is in which quadrant?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"fourth"},{"key":"b","text":"first"},{"key":"c","text":"third"},{"key":"d","text":"second"}]$j$::jsonb, 'engine:PD.M3.7.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In the complex plane, $z = \dfrac{2}{1+i}$ is in which quadrant?$j$ and x.options = $j$[{"key":"a","text":"fourth"},{"key":"b","text":"first"},{"key":"c","text":"third"},{"key":"d","text":"second"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Multiply by (1 − i)/(1 − i): z = 2(1 − i)/2 = 1 − i.

Why not the others:
- **B:** z = 1 − i: imaginary part negative.
- **C:** Real part 1 > 0.
- **D:** Real part is positive.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two fair dice are thrown. What is the probability that the sum is 9?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$\\frac{1}{11}$"},{"key":"b","text":"$\\frac{1}{3}$"},{"key":"c","text":"$\\frac{1}{9}$"},{"key":"d","text":"$\\frac{5}{36}$"}]$j$::jsonb, 'engine:PD.M4.2.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Two fair dice are thrown. What is the probability that the sum is 9?$j$ and x.options = $j$[{"key":"a","text":"$\\frac{1}{11}$"},{"key":"b","text":"$\\frac{1}{3}$"},{"key":"c","text":"$\\frac{1}{9}$"},{"key":"d","text":"$\\frac{5}{36}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$4 ordered pairs give sum 9.
P = 4/36 = $\frac{1}{9}$.

Why not the others:
- **A:** Sums 2–12 are not equally likely; count the 36 outcomes.
- **B:** There are 6 × 6 = 36 outcomes.
- **D:** List the pairs: there are 4.

> Two dice: 36 equally likely ordered outcomes.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two fair dice are thrown. What is the probability that the sum is 6?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$\\frac{5}{36}$"},{"key":"b","text":"$\\frac{5}{12}$"},{"key":"c","text":"$\\frac{1}{11}$"},{"key":"d","text":"$\\frac{1}{6}$"}]$j$::jsonb, 'engine:PD.M4.2.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Two fair dice are thrown. What is the probability that the sum is 6?$j$ and x.options = $j$[{"key":"a","text":"$\\frac{5}{36}$"},{"key":"b","text":"$\\frac{5}{12}$"},{"key":"c","text":"$\\frac{1}{11}$"},{"key":"d","text":"$\\frac{1}{6}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$5 ordered pairs give sum 6.
P = 5/36 = $\frac{5}{36}$.

Why not the others:
- **B:** There are 6 × 6 = 36 outcomes.
- **C:** Sums 2–12 are not equally likely; count the 36 outcomes.
- **D:** List the pairs: there are 5.

> Two dice: 36 equally likely ordered outcomes.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two fair dice are thrown. What is the probability that the sum is 4?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$\\frac{1}{4}$"},{"key":"b","text":"$\\frac{1}{12}$"},{"key":"c","text":"$\\frac{1}{9}$"},{"key":"d","text":"$\\frac{1}{11}$"}]$j$::jsonb, 'engine:PD.M4.2.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Two fair dice are thrown. What is the probability that the sum is 4?$j$ and x.options = $j$[{"key":"a","text":"$\\frac{1}{4}$"},{"key":"b","text":"$\\frac{1}{12}$"},{"key":"c","text":"$\\frac{1}{9}$"},{"key":"d","text":"$\\frac{1}{11}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$3 ordered pairs give sum 4.
P = 3/36 = $\frac{1}{12}$.

Why not the others:
- **A:** There are 6 × 6 = 36 outcomes.
- **C:** List the pairs: there are 3.
- **D:** Sums 2–12 are not equally likely; count the 36 outcomes.

> Two dice: 36 equally likely ordered outcomes.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two fair dice are thrown. What is the probability that the sum is 8?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$\\frac{1}{6}$"},{"key":"b","text":"$\\frac{5}{36}$"},{"key":"c","text":"$\\frac{5}{12}$"},{"key":"d","text":"$\\frac{1}{11}$"}]$j$::jsonb, 'engine:PD.M4.2.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Two fair dice are thrown. What is the probability that the sum is 8?$j$ and x.options = $j$[{"key":"a","text":"$\\frac{1}{6}$"},{"key":"b","text":"$\\frac{5}{36}$"},{"key":"c","text":"$\\frac{5}{12}$"},{"key":"d","text":"$\\frac{1}{11}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$5 ordered pairs give sum 8.
P = 5/36 = $\frac{5}{36}$.

Why not the others:
- **A:** List the pairs: there are 5.
- **C:** There are 6 × 6 = 36 outcomes.
- **D:** Sums 2–12 are not equally likely; count the 36 outcomes.

> Two dice: 36 equally likely ordered outcomes.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two fair dice are thrown. What is the probability that the sum is 2?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$\\frac{1}{11}$"},{"key":"b","text":"$\\frac{1}{36}$"},{"key":"c","text":"$\\frac{1}{18}$"},{"key":"d","text":"$\\frac{1}{12}$"}]$j$::jsonb, 'engine:PD.M4.2.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Two fair dice are thrown. What is the probability that the sum is 2?$j$ and x.options = $j$[{"key":"a","text":"$\\frac{1}{11}$"},{"key":"b","text":"$\\frac{1}{36}$"},{"key":"c","text":"$\\frac{1}{18}$"},{"key":"d","text":"$\\frac{1}{12}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$1 ordered pairs give sum 2.
P = 1/36 = $\frac{1}{36}$.

Why not the others:
- **A:** Sums 2–12 are not equally likely; count the 36 outcomes.
- **C:** List the pairs: there are 1.
- **D:** There are 6 × 6 = 36 outcomes.

> Two dice: 36 equally likely ordered outcomes.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two fair dice are thrown. What is the probability that the sum is 11?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$\\frac{1}{11}$"},{"key":"b","text":"$\\frac{1}{6}$"},{"key":"c","text":"$\\frac{1}{18}$"},{"key":"d","text":"$\\frac{1}{12}$"}]$j$::jsonb, 'engine:PD.M4.2.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Two fair dice are thrown. What is the probability that the sum is 11?$j$ and x.options = $j$[{"key":"a","text":"$\\frac{1}{11}$"},{"key":"b","text":"$\\frac{1}{6}$"},{"key":"c","text":"$\\frac{1}{18}$"},{"key":"d","text":"$\\frac{1}{12}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$2 ordered pairs give sum 11.
P = 2/36 = $\frac{1}{18}$.

Why not the others:
- **A:** Sums 2–12 are not equally likely; count the 36 outcomes.
- **B:** There are 6 × 6 = 36 outcomes.
- **D:** List the pairs: there are 2.

> Two dice: 36 equally likely ordered outcomes.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two fair dice are thrown. What is the probability that the sum is 12?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$\\frac{1}{36}$"},{"key":"b","text":"$\\frac{1}{18}$"},{"key":"c","text":"$\\frac{1}{12}$"},{"key":"d","text":"$\\frac{1}{11}$"}]$j$::jsonb, 'engine:PD.M4.2.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Two fair dice are thrown. What is the probability that the sum is 12?$j$ and x.options = $j$[{"key":"a","text":"$\\frac{1}{36}$"},{"key":"b","text":"$\\frac{1}{18}$"},{"key":"c","text":"$\\frac{1}{12}$"},{"key":"d","text":"$\\frac{1}{11}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$1 ordered pairs give sum 12.
P = 1/36 = $\frac{1}{36}$.

Why not the others:
- **B:** List the pairs: there are 1.
- **C:** There are 6 × 6 = 36 outcomes.
- **D:** Sums 2–12 are not equally likely; count the 36 outcomes.

> Two dice: 36 equally likely ordered outcomes.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two fair dice are thrown. What is the probability that the sum is 10?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$\\frac{1}{4}$"},{"key":"b","text":"$\\frac{1}{12}$"},{"key":"c","text":"$\\frac{1}{9}$"},{"key":"d","text":"$\\frac{1}{11}$"}]$j$::jsonb, 'engine:PD.M4.2.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Two fair dice are thrown. What is the probability that the sum is 10?$j$ and x.options = $j$[{"key":"a","text":"$\\frac{1}{4}$"},{"key":"b","text":"$\\frac{1}{12}$"},{"key":"c","text":"$\\frac{1}{9}$"},{"key":"d","text":"$\\frac{1}{11}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$3 ordered pairs give sum 10.
P = 3/36 = $\frac{1}{12}$.

Why not the others:
- **A:** There are 6 × 6 = 36 outcomes.
- **C:** List the pairs: there are 3.
- **D:** Sums 2–12 are not equally likely; count the 36 outcomes.

> Two dice: 36 equally likely ordered outcomes.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two fair dice are thrown. What is the probability that the sum is 3?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$\\frac{1}{18}$"},{"key":"b","text":"$\\frac{1}{6}$"},{"key":"c","text":"$\\frac{1}{12}$"},{"key":"d","text":"$\\frac{1}{11}$"}]$j$::jsonb, 'engine:PD.M4.2.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Two fair dice are thrown. What is the probability that the sum is 3?$j$ and x.options = $j$[{"key":"a","text":"$\\frac{1}{18}$"},{"key":"b","text":"$\\frac{1}{6}$"},{"key":"c","text":"$\\frac{1}{12}$"},{"key":"d","text":"$\\frac{1}{11}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$2 ordered pairs give sum 3.
P = 2/36 = $\frac{1}{18}$.

Why not the others:
- **B:** There are 6 × 6 = 36 outcomes.
- **C:** List the pairs: there are 2.
- **D:** Sums 2–12 are not equally likely; count the 36 outcomes.

> Two dice: 36 equally likely ordered outcomes.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two fair dice are thrown. What is the probability that the sum is 5?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$\\frac{1}{3}$"},{"key":"b","text":"$\\frac{1}{11}$"},{"key":"c","text":"$\\frac{1}{9}$"},{"key":"d","text":"$\\frac{5}{36}$"}]$j$::jsonb, 'engine:PD.M4.2.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Two fair dice are thrown. What is the probability that the sum is 5?$j$ and x.options = $j$[{"key":"a","text":"$\\frac{1}{3}$"},{"key":"b","text":"$\\frac{1}{11}$"},{"key":"c","text":"$\\frac{1}{9}$"},{"key":"d","text":"$\\frac{5}{36}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$4 ordered pairs give sum 5.
P = 4/36 = $\frac{1}{9}$.

Why not the others:
- **A:** There are 6 × 6 = 36 outcomes.
- **B:** Sums 2–12 are not equally likely; count the 36 outcomes.
- **D:** List the pairs: there are 4.

> Two dice: 36 equally likely ordered outcomes.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two fair dice are thrown. What is the probability that the sum is 7?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$\\frac{7}{36}$"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"$\\frac{1}{6}$"},{"key":"d","text":"$\\frac{1}{11}$"}]$j$::jsonb, 'engine:PD.M4.2.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Two fair dice are thrown. What is the probability that the sum is 7?$j$ and x.options = $j$[{"key":"a","text":"$\\frac{7}{36}$"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"$\\frac{1}{6}$"},{"key":"d","text":"$\\frac{1}{11}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$6 ordered pairs give sum 7.
P = 6/36 = $\frac{1}{6}$.

Why not the others:
- **A:** List the pairs: there are 6.
- **B:** There are 6 × 6 = 36 outcomes.
- **D:** Sums 2–12 are not equally likely; count the 36 outcomes.

> Two dice: 36 equally likely ordered outcomes.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many subsets does the set {1, 2, 3} have?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"3"},{"key":"b","text":"7"},{"key":"c","text":"6"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:PD.M1.1.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many subsets does the set {1, 2, 3} have?$j$ and x.options = $j$[{"key":"a","text":"3"},{"key":"b","text":"7"},{"key":"c","text":"6"},{"key":"d","text":"8"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$A set with n elements has 2ⁿ subsets: 2³ = 8.

Why not the others:
- **A:** That is the number of elements.
- **B:** That is the number of NON-EMPTY subsets (or proper subsets).
- **C:** Count ∅ and the set itself too.$j$ from q;
