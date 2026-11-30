-- CSCA Maths batch 3: engine items + bank snapshots (part A).
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M1.1.t010', pg_temp.tid('csca_math', 1, 1), 'template', 1, 'csca', 'en', $j${"kind":"template","id":"PD.M1.1.t010","topic":"M1.1","level":1,"vars":{"n":{"int":[2,6]}},"variants":[{"stems":["A set has {n} elements. How many subsets does it have?"],"answer":"2^n","format":"int","distractors":[{"expr":"2^n-1","why":"That excludes ∅ (or the set itself)."},{"expr":"2*n","why":"Each element is in or out: 2 × 2 × … = 2ⁿ."},{"expr":"n^2","why":"Count is 2ⁿ."}],"solution":["Each element: in or out → 2ⁿ.","2 multiplied {n} times = {=2^n}."]},{"stems":["A set has {n} elements. How many proper subsets does it have?"],"answer":"2^n-1","format":"int","distractors":[{"expr":"2^n","why":"A proper subset excludes the set itself."},{"expr":"2^n-2","why":"∅ IS a proper subset; only the set itself is excluded."},{"expr":"n","why":"Count all 2ⁿ − 1."}],"solution":["All subsets: {=2^n}.","Remove the set itself: {=2^n-1}."]}],"concept":["n elements: 2ⁿ subsets, 2ⁿ − 1 proper subsets, 2ⁿ − 2 non-empty proper subsets."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A set has 2 elements. How many proper subsets does it have?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"4"},{"key":"b","text":"3"},{"key":"c","text":"6"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:PD.M1.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A set has 2 elements. How many proper subsets does it have?$j$ and x.options = $j$[{"key":"a","text":"4"},{"key":"b","text":"3"},{"key":"c","text":"6"},{"key":"d","text":"2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$All subsets: 4.
Remove the set itself: 3.

Why not the others:
- **A:** A proper subset excludes the set itself.
- **C:** A common slip value — recheck each step.
- **D:** ∅ IS a proper subset; only the set itself is excluded.

> n elements: 2ⁿ subsets, 2ⁿ − 1 proper subsets, 2ⁿ − 2 non-empty proper subsets.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A set has 5 elements. How many proper subsets does it have?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"31"},{"key":"b","text":"5"},{"key":"c","text":"30"},{"key":"d","text":"32"}]$j$::jsonb, 'engine:PD.M1.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A set has 5 elements. How many proper subsets does it have?$j$ and x.options = $j$[{"key":"a","text":"31"},{"key":"b","text":"5"},{"key":"c","text":"30"},{"key":"d","text":"32"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$All subsets: 32.
Remove the set itself: 31.

Why not the others:
- **B:** Count all 2ⁿ − 1.
- **C:** ∅ IS a proper subset; only the set itself is excluded.
- **D:** A proper subset excludes the set itself.

> n elements: 2ⁿ subsets, 2ⁿ − 1 proper subsets, 2ⁿ − 2 non-empty proper subsets.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A set has 5 elements. How many subsets does it have?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"25"},{"key":"b","text":"10"},{"key":"c","text":"31"},{"key":"d","text":"32"}]$j$::jsonb, 'engine:PD.M1.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A set has 5 elements. How many subsets does it have?$j$ and x.options = $j$[{"key":"a","text":"25"},{"key":"b","text":"10"},{"key":"c","text":"31"},{"key":"d","text":"32"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Each element: in or out → 2ⁿ.
2 multiplied 5 times = 32.

Why not the others:
- **A:** Count is 2ⁿ.
- **B:** Each element is in or out: 2 × 2 × … = 2ⁿ.
- **C:** That excludes ∅ (or the set itself).

> n elements: 2ⁿ subsets, 2ⁿ − 1 proper subsets, 2ⁿ − 2 non-empty proper subsets.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A set has 2 elements. How many subsets does it have?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"3"},{"key":"b","text":"4"},{"key":"c","text":"8"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:PD.M1.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A set has 2 elements. How many subsets does it have?$j$ and x.options = $j$[{"key":"a","text":"3"},{"key":"b","text":"4"},{"key":"c","text":"8"},{"key":"d","text":"2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Each element: in or out → 2ⁿ.
2 multiplied 2 times = 4.

Why not the others:
- **A:** That excludes ∅ (or the set itself).
- **C:** A common slip value — recheck each step.
- **D:** A common slip value — recheck each step.

> n elements: 2ⁿ subsets, 2ⁿ − 1 proper subsets, 2ⁿ − 2 non-empty proper subsets.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A set has 6 elements. How many subsets does it have?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"63"},{"key":"b","text":"12"},{"key":"c","text":"64"},{"key":"d","text":"36"}]$j$::jsonb, 'engine:PD.M1.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A set has 6 elements. How many subsets does it have?$j$ and x.options = $j$[{"key":"a","text":"63"},{"key":"b","text":"12"},{"key":"c","text":"64"},{"key":"d","text":"36"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Each element: in or out → 2ⁿ.
2 multiplied 6 times = 64.

Why not the others:
- **A:** That excludes ∅ (or the set itself).
- **B:** Each element is in or out: 2 × 2 × … = 2ⁿ.
- **D:** Count is 2ⁿ.

> n elements: 2ⁿ subsets, 2ⁿ − 1 proper subsets, 2ⁿ − 2 non-empty proper subsets.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A set has 4 elements. How many proper subsets does it have?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"16"},{"key":"b","text":"4"},{"key":"c","text":"15"},{"key":"d","text":"14"}]$j$::jsonb, 'engine:PD.M1.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A set has 4 elements. How many proper subsets does it have?$j$ and x.options = $j$[{"key":"a","text":"16"},{"key":"b","text":"4"},{"key":"c","text":"15"},{"key":"d","text":"14"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$All subsets: 16.
Remove the set itself: 15.

Why not the others:
- **A:** A proper subset excludes the set itself.
- **B:** Count all 2ⁿ − 1.
- **D:** ∅ IS a proper subset; only the set itself is excluded.

> n elements: 2ⁿ subsets, 2ⁿ − 1 proper subsets, 2ⁿ − 2 non-empty proper subsets.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A set has 3 elements. How many proper subsets does it have?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"7"},{"key":"b","text":"6"},{"key":"c","text":"3"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:PD.M1.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A set has 3 elements. How many proper subsets does it have?$j$ and x.options = $j$[{"key":"a","text":"7"},{"key":"b","text":"6"},{"key":"c","text":"3"},{"key":"d","text":"8"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$All subsets: 8.
Remove the set itself: 7.

Why not the others:
- **B:** ∅ IS a proper subset; only the set itself is excluded.
- **C:** Count all 2ⁿ − 1.
- **D:** A proper subset excludes the set itself.

> n elements: 2ⁿ subsets, 2ⁿ − 1 proper subsets, 2ⁿ − 2 non-empty proper subsets.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A set has 3 elements. How many subsets does it have?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"9"},{"key":"b","text":"8"},{"key":"c","text":"6"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:PD.M1.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A set has 3 elements. How many subsets does it have?$j$ and x.options = $j$[{"key":"a","text":"9"},{"key":"b","text":"8"},{"key":"c","text":"6"},{"key":"d","text":"7"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Each element: in or out → 2ⁿ.
2 multiplied 3 times = 8.

Why not the others:
- **A:** Count is 2ⁿ.
- **C:** Each element is in or out: 2 × 2 × … = 2ⁿ.
- **D:** That excludes ∅ (or the set itself).

> n elements: 2ⁿ subsets, 2ⁿ − 1 proper subsets, 2ⁿ − 2 non-empty proper subsets.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A set has 6 elements. How many proper subsets does it have?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"6"},{"key":"b","text":"64"},{"key":"c","text":"62"},{"key":"d","text":"63"}]$j$::jsonb, 'engine:PD.M1.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A set has 6 elements. How many proper subsets does it have?$j$ and x.options = $j$[{"key":"a","text":"6"},{"key":"b","text":"64"},{"key":"c","text":"62"},{"key":"d","text":"63"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$All subsets: 64.
Remove the set itself: 63.

Why not the others:
- **A:** Count all 2ⁿ − 1.
- **B:** A proper subset excludes the set itself.
- **C:** ∅ IS a proper subset; only the set itself is excluded.

> n elements: 2ⁿ subsets, 2ⁿ − 1 proper subsets, 2ⁿ − 2 non-empty proper subsets.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A set has 4 elements. How many subsets does it have?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"32"},{"key":"b","text":"16"},{"key":"c","text":"8"},{"key":"d","text":"15"}]$j$::jsonb, 'engine:PD.M1.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A set has 4 elements. How many subsets does it have?$j$ and x.options = $j$[{"key":"a","text":"32"},{"key":"b","text":"16"},{"key":"c","text":"8"},{"key":"d","text":"15"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Each element: in or out → 2ⁿ.
2 multiplied 4 times = 16.

Why not the others:
- **A:** A common slip value — recheck each step.
- **C:** Each element is in or out: 2 × 2 × … = 2ⁿ.
- **D:** That excludes ∅ (or the set itself).

> n elements: 2ⁿ subsets, 2ⁿ − 1 proper subsets, 2ⁿ − 2 non-empty proper subsets.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M1.1.p010', pg_temp.tid('csca_math', 1, 1), 'statement_pool', 1, 'csca', 'en', $j${"kind":"statement_pool","id":"PD.M1.1.p010","topic":"M1.1","level":1,"stems":{"pick_true":["Which statement is correct?"],"pick_false":["Which statement is NOT correct?"]},"true":[{"text":"∅ ⊆ A for every set A.","why":"The empty set is a subset of every set."},{"text":"0 ∈ ℕ (natural numbers include 0 in the Chinese syllabus).","why":"ℕ = {0, 1, 2, …}."},{"text":"√2 ∉ ℚ","why":"√2 is irrational."},{"text":"{1, 2} = {2, 1}","why":"Order does not matter."}],"false":[{"text":"∅ ∈ {0}","why":"{0} has one element, 0; ∅ is not it."},{"text":"{0} = ∅","why":"{0} has one element."},{"text":"−1 ∈ ℕ","why":"Natural numbers are ≥ 0."},{"text":"π ∈ ℚ","why":"π is irrational."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M1.3.t010', pg_temp.tid('csca_math', 1, 3), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"PD.M1.3.t010","topic":"M1.3","level":2,"vars":{"a":{"set":[1,4,9,16]}},"variants":[{"stems":["For x > 0, what is the minimum of $x + \\dfrac{{a}}{x}$?"],"answer":"2*sqrt(a)","format":"int","distractors":[{"expr":"sqrt(a)","why":"AM–GM: x + a/x ≥ 2√a."},{"expr":"a","why":"Equality at x = √{a} gives 2√{a}."},{"expr":"2*a","why":"x + a/x ≥ 2√(x · a/x) = 2√a."}],"solution":["AM–GM: x + {a}/x ≥ 2√{a}.","Minimum {=2*sqrt(a)} at x = {=sqrt(a)}."]}],"concept":["a, b > 0: a + b ≥ 2√(ab), equality when a = b."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For x > 0, what is the minimum of $x + \dfrac{9}{x}$?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"18"},{"key":"c","text":"9"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:PD.M1.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For x > 0, what is the minimum of $x + \dfrac{9}{x}$?$j$ and x.options = $j$[{"key":"a","text":"6"},{"key":"b","text":"18"},{"key":"c","text":"9"},{"key":"d","text":"3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$AM–GM: x + 9/x ≥ 2√9.
Minimum 6 at x = 3.

Why not the others:
- **B:** x + a/x ≥ 2√(x · a/x) = 2√a.
- **C:** Equality at x = √9 gives 2√9.
- **D:** AM–GM: x + a/x ≥ 2√a.

> a, b > 0: a + b ≥ 2√(ab), equality when a = b.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For x > 0, what is the minimum of $x + \dfrac{16}{x}$?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"32"},{"key":"b","text":"16"},{"key":"c","text":"4"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:PD.M1.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For x > 0, what is the minimum of $x + \dfrac{16}{x}$?$j$ and x.options = $j$[{"key":"a","text":"32"},{"key":"b","text":"16"},{"key":"c","text":"4"},{"key":"d","text":"8"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$AM–GM: x + 16/x ≥ 2√16.
Minimum 8 at x = 4.

Why not the others:
- **A:** x + a/x ≥ 2√(x · a/x) = 2√a.
- **B:** Equality at x = √16 gives 2√16.
- **C:** AM–GM: x + a/x ≥ 2√a.

> a, b > 0: a + b ≥ 2√(ab), equality when a = b.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For x > 0, what is the minimum of $x + \dfrac{1}{x}$?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"1"},{"key":"c","text":"4"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:PD.M1.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For x > 0, what is the minimum of $x + \dfrac{1}{x}$?$j$ and x.options = $j$[{"key":"a","text":"3"},{"key":"b","text":"1"},{"key":"c","text":"4"},{"key":"d","text":"2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$AM–GM: x + 1/x ≥ 2√1.
Minimum 2 at x = 1.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** AM–GM: x + a/x ≥ 2√a.
- **C:** A common slip value — recheck each step.

> a, b > 0: a + b ≥ 2√(ab), equality when a = b.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For x > 0, what is the minimum of $x + \dfrac{4}{x}$?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"5"},{"key":"c","text":"8"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:PD.M1.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For x > 0, what is the minimum of $x + \dfrac{4}{x}$?$j$ and x.options = $j$[{"key":"a","text":"2"},{"key":"b","text":"5"},{"key":"c","text":"8"},{"key":"d","text":"4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$AM–GM: x + 4/x ≥ 2√4.
Minimum 4 at x = 2.

Why not the others:
- **A:** AM–GM: x + a/x ≥ 2√a.
- **B:** A common slip value — recheck each step.
- **C:** x + a/x ≥ 2√(x · a/x) = 2√a.

> a, b > 0: a + b ≥ 2√(ab), equality when a = b.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M1.5.t010', pg_temp.tid('csca_math', 1, 5), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"PD.M1.5.t010","topic":"M1.5","level":2,"vars":{"a":{"int":[-4,2]},"b":{"int":[3,7]}},"variants":[{"stems":["Solve $\\dfrac{x {signed(-a)}}{x {signed(-b)}} > 0$."],"answer_text":"$x < {a}$ or $x > {b}$","distractors":[{"text":"${a} < x < {b}$","why":"That is where the quotient is NEGATIVE."},{"text":"$x \\le {a}$ or $x > {b}$","why":"> 0 is strict: x = {a} gives 0."},{"text":"$x > {b}$","why":"Both factors negative also gives a positive quotient."}],"solution":["Same sign as (x {signed(-a)})(x {signed(-b)}) > 0.","Outside the roots: x < {a} or x > {b}."]}],"concept":["p/q > 0 ⇔ pq > 0 (q ≠ 0)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M1.6.t010', pg_temp.tid('csca_math', 1, 6), 'template', 1, 'csca', 'en', $j${"kind":"template","id":"PD.M1.6.t010","topic":"M1.6","level":1,"vars":{"a":{"int":[-3,3]},"b":{"int":[1,4]}},"variants":[{"stems":["Solve $|x {signed(-a)}| \\ge {b}$."],"answer_text":"$x \\le {=a-b}$ or $x \\ge {=a+b}$","distractors":[{"text":"${=a-b} \\le x \\le {=a+b}$","why":"That is |x − a| ≤ b."},{"text":"$x \\ge {=a+b}$","why":"Both directions away from {a} work."},{"text":"$x \\le {=-a-b}$ or $x \\ge {=b-a}$","why":"Centre is {a}, not {=-a}."}],"solution":["Distance from {a} at least {b}.","x ≤ {=a-b} or x ≥ {=a+b}."]}],"concept":["|x − a| ≥ b ⇔ x ≤ a − b or x ≥ a + b."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $|x - 1| \ge 3$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$x \\le -2$ or $x \\ge 4$"},{"key":"b","text":"$-2 \\le x \\le 4$"},{"key":"c","text":"$x \\le -4$ or $x \\ge 2$"},{"key":"d","text":"$x \\ge 4$"}]$j$::jsonb, 'engine:PD.M1.6.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $|x - 1| \ge 3$.$j$ and x.options = $j$[{"key":"a","text":"$x \\le -2$ or $x \\ge 4$"},{"key":"b","text":"$-2 \\le x \\le 4$"},{"key":"c","text":"$x \\le -4$ or $x \\ge 2$"},{"key":"d","text":"$x \\ge 4$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Distance from 1 at least 3.
x ≤ −2 or x ≥ 4.

Why not the others:
- **B:** That is |x − a| ≤ b.
- **C:** Centre is 1, not −1.
- **D:** Both directions away from 1 work.

> |x − a| ≥ b ⇔ x ≤ a − b or x ≥ a + b.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $|x + 2| \ge 3$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$-5 \\le x \\le 1$"},{"key":"b","text":"$x \\le -1$ or $x \\ge 5$"},{"key":"c","text":"$x \\ge 1$"},{"key":"d","text":"$x \\le -5$ or $x \\ge 1$"}]$j$::jsonb, 'engine:PD.M1.6.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $|x + 2| \ge 3$.$j$ and x.options = $j$[{"key":"a","text":"$-5 \\le x \\le 1$"},{"key":"b","text":"$x \\le -1$ or $x \\ge 5$"},{"key":"c","text":"$x \\ge 1$"},{"key":"d","text":"$x \\le -5$ or $x \\ge 1$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Distance from −2 at least 3.
x ≤ −5 or x ≥ 1.

Why not the others:
- **A:** That is |x − a| ≤ b.
- **B:** Centre is −2, not 2.
- **C:** Both directions away from −2 work.

> |x − a| ≥ b ⇔ x ≤ a − b or x ≥ a + b.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $|x - 1| \ge 4$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$-3 \\le x \\le 5$"},{"key":"b","text":"$x \\le -3$ or $x \\ge 5$"},{"key":"c","text":"$x \\ge 5$"},{"key":"d","text":"$x \\le -5$ or $x \\ge 3$"}]$j$::jsonb, 'engine:PD.M1.6.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $|x - 1| \ge 4$.$j$ and x.options = $j$[{"key":"a","text":"$-3 \\le x \\le 5$"},{"key":"b","text":"$x \\le -3$ or $x \\ge 5$"},{"key":"c","text":"$x \\ge 5$"},{"key":"d","text":"$x \\le -5$ or $x \\ge 3$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Distance from 1 at least 4.
x ≤ −3 or x ≥ 5.

Why not the others:
- **A:** That is |x − a| ≤ b.
- **C:** Both directions away from 1 work.
- **D:** Centre is 1, not −1.

> |x − a| ≥ b ⇔ x ≤ a − b or x ≥ a + b.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $|x + 1| \ge 3$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$-4 \\le x \\le 2$"},{"key":"b","text":"$x \\le -4$ or $x \\ge 2$"},{"key":"c","text":"$x \\ge 2$"},{"key":"d","text":"$x \\le -2$ or $x \\ge 4$"}]$j$::jsonb, 'engine:PD.M1.6.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $|x + 1| \ge 3$.$j$ and x.options = $j$[{"key":"a","text":"$-4 \\le x \\le 2$"},{"key":"b","text":"$x \\le -4$ or $x \\ge 2$"},{"key":"c","text":"$x \\ge 2$"},{"key":"d","text":"$x \\le -2$ or $x \\ge 4$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Distance from −1 at least 3.
x ≤ −4 or x ≥ 2.

Why not the others:
- **A:** That is |x − a| ≤ b.
- **C:** Both directions away from −1 work.
- **D:** Centre is −1, not 1.

> |x − a| ≥ b ⇔ x ≤ a − b or x ≥ a + b.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $|x + 3| \ge 1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$x \\le -4$ or $x \\ge -2$"},{"key":"b","text":"$x \\le 2$ or $x \\ge 4$"},{"key":"c","text":"$-4 \\le x \\le -2$"},{"key":"d","text":"$x \\ge -2$"}]$j$::jsonb, 'engine:PD.M1.6.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $|x + 3| \ge 1$.$j$ and x.options = $j$[{"key":"a","text":"$x \\le -4$ or $x \\ge -2$"},{"key":"b","text":"$x \\le 2$ or $x \\ge 4$"},{"key":"c","text":"$-4 \\le x \\le -2$"},{"key":"d","text":"$x \\ge -2$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Distance from −3 at least 1.
x ≤ −4 or x ≥ −2.

Why not the others:
- **B:** Centre is −3, not 3.
- **C:** That is |x − a| ≤ b.
- **D:** Both directions away from −3 work.

> |x − a| ≥ b ⇔ x ≤ a − b or x ≥ a + b.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $|x + 1| \ge 4$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$x \\le -5$ or $x \\ge 3$"},{"key":"b","text":"$-5 \\le x \\le 3$"},{"key":"c","text":"$x \\ge 3$"},{"key":"d","text":"$x \\le -3$ or $x \\ge 5$"}]$j$::jsonb, 'engine:PD.M1.6.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $|x + 1| \ge 4$.$j$ and x.options = $j$[{"key":"a","text":"$x \\le -5$ or $x \\ge 3$"},{"key":"b","text":"$-5 \\le x \\le 3$"},{"key":"c","text":"$x \\ge 3$"},{"key":"d","text":"$x \\le -3$ or $x \\ge 5$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Distance from −1 at least 4.
x ≤ −5 or x ≥ 3.

Why not the others:
- **B:** That is |x − a| ≤ b.
- **C:** Both directions away from −1 work.
- **D:** Centre is −1, not 1.

> |x − a| ≥ b ⇔ x ≤ a − b or x ≥ a + b.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $|x + 2| \ge 4$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$x \\le -6$ or $x \\ge 2$"},{"key":"b","text":"$x \\le -2$ or $x \\ge 6$"},{"key":"c","text":"$x \\ge 2$"},{"key":"d","text":"$-6 \\le x \\le 2$"}]$j$::jsonb, 'engine:PD.M1.6.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $|x + 2| \ge 4$.$j$ and x.options = $j$[{"key":"a","text":"$x \\le -6$ or $x \\ge 2$"},{"key":"b","text":"$x \\le -2$ or $x \\ge 6$"},{"key":"c","text":"$x \\ge 2$"},{"key":"d","text":"$-6 \\le x \\le 2$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Distance from −2 at least 4.
x ≤ −6 or x ≥ 2.

Why not the others:
- **B:** Centre is −2, not 2.
- **C:** Both directions away from −2 work.
- **D:** That is |x − a| ≤ b.

> |x − a| ≥ b ⇔ x ≤ a − b or x ≥ a + b.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $|x - 2| \ge 2$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$0 \\le x \\le 4$"},{"key":"b","text":"$x \\ge 4$"},{"key":"c","text":"$x \\le -4$ or $x \\ge 0$"},{"key":"d","text":"$x \\le 0$ or $x \\ge 4$"}]$j$::jsonb, 'engine:PD.M1.6.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $|x - 2| \ge 2$.$j$ and x.options = $j$[{"key":"a","text":"$0 \\le x \\le 4$"},{"key":"b","text":"$x \\ge 4$"},{"key":"c","text":"$x \\le -4$ or $x \\ge 0$"},{"key":"d","text":"$x \\le 0$ or $x \\ge 4$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Distance from 2 at least 2.
x ≤ 0 or x ≥ 4.

Why not the others:
- **A:** That is |x − a| ≤ b.
- **B:** Both directions away from 2 work.
- **C:** Centre is 2, not −2.

> |x − a| ≥ b ⇔ x ≤ a − b or x ≥ a + b.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $|x - 2| \ge 1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$1 \\le x \\le 3$"},{"key":"b","text":"$x \\ge 3$"},{"key":"c","text":"$x \\le 1$ or $x \\ge 3$"},{"key":"d","text":"$x \\le -3$ or $x \\ge -1$"}]$j$::jsonb, 'engine:PD.M1.6.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $|x - 2| \ge 1$.$j$ and x.options = $j$[{"key":"a","text":"$1 \\le x \\le 3$"},{"key":"b","text":"$x \\ge 3$"},{"key":"c","text":"$x \\le 1$ or $x \\ge 3$"},{"key":"d","text":"$x \\le -3$ or $x \\ge -1$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Distance from 2 at least 1.
x ≤ 1 or x ≥ 3.

Why not the others:
- **A:** That is |x − a| ≤ b.
- **B:** Both directions away from 2 work.
- **D:** Centre is 2, not −2.

> |x − a| ≥ b ⇔ x ≤ a − b or x ≥ a + b.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $|x + 3| \ge 2$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$x \\le 1$ or $x \\ge 5$"},{"key":"b","text":"$x \\le -5$ or $x \\ge -1$"},{"key":"c","text":"$-5 \\le x \\le -1$"},{"key":"d","text":"$x \\ge -1$"}]$j$::jsonb, 'engine:PD.M1.6.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $|x + 3| \ge 2$.$j$ and x.options = $j$[{"key":"a","text":"$x \\le 1$ or $x \\ge 5$"},{"key":"b","text":"$x \\le -5$ or $x \\ge -1$"},{"key":"c","text":"$-5 \\le x \\le -1$"},{"key":"d","text":"$x \\ge -1$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Distance from −3 at least 2.
x ≤ −5 or x ≥ −1.

Why not the others:
- **A:** Centre is −3, not 3.
- **C:** That is |x − a| ≤ b.
- **D:** Both directions away from −3 work.

> |x − a| ≥ b ⇔ x ≤ a − b or x ≥ a + b.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $|x - 3| \ge 3$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$0 \\le x \\le 6$"},{"key":"b","text":"$x \\le -6$ or $x \\ge 0$"},{"key":"c","text":"$x \\ge 6$"},{"key":"d","text":"$x \\le 0$ or $x \\ge 6$"}]$j$::jsonb, 'engine:PD.M1.6.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $|x - 3| \ge 3$.$j$ and x.options = $j$[{"key":"a","text":"$0 \\le x \\le 6$"},{"key":"b","text":"$x \\le -6$ or $x \\ge 0$"},{"key":"c","text":"$x \\ge 6$"},{"key":"d","text":"$x \\le 0$ or $x \\ge 6$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Distance from 3 at least 3.
x ≤ 0 or x ≥ 6.

Why not the others:
- **A:** That is |x − a| ≤ b.
- **B:** Centre is 3, not −3.
- **C:** Both directions away from 3 work.

> |x − a| ≥ b ⇔ x ≤ a − b or x ≥ a + b.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $|x + 1| \ge 2$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$x \\le -1$ or $x \\ge 3$"},{"key":"b","text":"$x \\ge 1$"},{"key":"c","text":"$-3 \\le x \\le 1$"},{"key":"d","text":"$x \\le -3$ or $x \\ge 1$"}]$j$::jsonb, 'engine:PD.M1.6.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $|x + 1| \ge 2$.$j$ and x.options = $j$[{"key":"a","text":"$x \\le -1$ or $x \\ge 3$"},{"key":"b","text":"$x \\ge 1$"},{"key":"c","text":"$-3 \\le x \\le 1$"},{"key":"d","text":"$x \\le -3$ or $x \\ge 1$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Distance from −1 at least 2.
x ≤ −3 or x ≥ 1.

Why not the others:
- **A:** Centre is −1, not 1.
- **B:** Both directions away from −1 work.
- **C:** That is |x − a| ≤ b.

> |x − a| ≥ b ⇔ x ≤ a − b or x ≥ a + b.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M1.6.q010', pg_temp.tid('csca_math', 1, 6), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"PD.M1.6.q010","topic":"M1.6","level":2,"stems":["“x > 2” is what kind of condition for “x > 1”?"],"options":["sufficient but not necessary","necessary but not sufficient","necessary and sufficient","neither"],"answer":0,"why_wrong":{"1":"x > 1 does not force x > 2 (e.g. 1.5).","2":"One direction fails.","3":"x > 2 ⇒ x > 1 holds."},"explanation":["x > 2 ⇒ x > 1, but not conversely."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M2.1.t010', pg_temp.tid('csca_math', 2, 1), 'template', 1, 'csca', 'en', $j${"kind":"template","id":"PD.M2.1.t010","topic":"M2.1","level":1,"vars":{"a":{"int":[2,4]},"b":{"int":[-3,3]},"x":{"int":[-2,3]}},"constraints":["b != 0"],"variants":[{"stems":["$f(x) = {a}x^2 {signed(b)}$. Find $f({x})$."],"answer":"a*x*x+b","format":"int","distractors":[{"expr":"a*x+b","why":"Square x first."},{"expr":"(a*x)^2+b","why":"Only x is squared: {a}·({x})²."},{"expr":"a*x*x-b","why":"Keep the sign of {b}."}],"solution":["f({x}) = {a}·({x})² {signed(b)} = {=a*x*x+b}."]},{"stems":["$f(x) = {a}x {signed(b)}$. Find $f(f(1))$."],"answer":"a*(a+b)+b","format":"int","distractors":[{"expr":"a+b","why":"That is f(1); apply f again."},{"expr":"(a+b)^2","why":"Composition is not squaring."},{"expr":"a*a+b","why":"f(f(1)) = {a}·f(1) + ({b})."}],"solution":["f(1) = {=a+b}.","f({=a+b}) = {a}·{=a+b} {signed(b)} = {=a*(a+b)+b}."]}],"concept":["Substitute carefully; f(f(x)) means apply f twice."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 2x - 2$. Find $f(f(1))$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0"},{"key":"b","text":"−4"},{"key":"c","text":"2"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:PD.M2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$f(x) = 2x - 2$. Find $f(f(1))$.$j$ and x.options = $j$[{"key":"a","text":"0"},{"key":"b","text":"−4"},{"key":"c","text":"2"},{"key":"d","text":"−2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$f(1) = 0.
f(0) = 2·0 $- 2$ = −2.

Why not the others:
- **A:** That is f(1); apply f again.
- **B:** A common slip value — recheck each step.
- **C:** f(f(1)) = 2·f(1) + (−2).

> Substitute carefully; f(f(x)) means apply f twice.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 3x^2 + 2$. Find $f(0)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2"},{"key":"b","text":"1"},{"key":"c","text":"4"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:PD.M2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$f(x) = 3x^2 + 2$. Find $f(0)$.$j$ and x.options = $j$[{"key":"a","text":"2"},{"key":"b","text":"1"},{"key":"c","text":"4"},{"key":"d","text":"−2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f(0) = 3·(0)² $+ 2$ = 2.

Why not the others:
- **B:** A common slip value — recheck each step.
- **C:** A common slip value — recheck each step.
- **D:** Keep the sign of 2.

> Substitute carefully; f(f(x)) means apply f twice.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 4x^2 + 1$. Find $f(-2)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"17"},{"key":"b","text":"−7"},{"key":"c","text":"15"},{"key":"d","text":"65"}]$j$::jsonb, 'engine:PD.M2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$f(x) = 4x^2 + 1$. Find $f(-2)$.$j$ and x.options = $j$[{"key":"a","text":"17"},{"key":"b","text":"−7"},{"key":"c","text":"15"},{"key":"d","text":"65"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f(−2) = 4·(−2)² $+ 1$ = 17.

Why not the others:
- **B:** Square x first.
- **C:** Keep the sign of 1.
- **D:** Only x is squared: 4·(−2)².

> Substitute carefully; f(f(x)) means apply f twice.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 2x + 3$. Find $f(f(1))$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"13"},{"key":"b","text":"25"},{"key":"c","text":"5"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:PD.M2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$f(x) = 2x + 3$. Find $f(f(1))$.$j$ and x.options = $j$[{"key":"a","text":"13"},{"key":"b","text":"25"},{"key":"c","text":"5"},{"key":"d","text":"7"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f(1) = 5.
f(5) = 2·5 $+ 3$ = 13.

Why not the others:
- **B:** Composition is not squaring.
- **C:** That is f(1); apply f again.
- **D:** f(f(1)) = 2·f(1) + (3).

> Substitute carefully; f(f(x)) means apply f twice.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 2x^2 + 3$. Find $f(-1)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"5"},{"key":"b","text":"1"},{"key":"c","text":"−1"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:PD.M2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$f(x) = 2x^2 + 3$. Find $f(-1)$.$j$ and x.options = $j$[{"key":"a","text":"5"},{"key":"b","text":"1"},{"key":"c","text":"−1"},{"key":"d","text":"7"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f(−1) = 2·(−1)² $+ 3$ = 5.

Why not the others:
- **B:** Square x first.
- **C:** Keep the sign of 3.
- **D:** Only x is squared: 2·(−1)².

> Substitute carefully; f(f(x)) means apply f twice.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 3x + 2$. Find $f(f(1))$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"5"},{"key":"b","text":"25"},{"key":"c","text":"11"},{"key":"d","text":"17"}]$j$::jsonb, 'engine:PD.M2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$f(x) = 3x + 2$. Find $f(f(1))$.$j$ and x.options = $j$[{"key":"a","text":"5"},{"key":"b","text":"25"},{"key":"c","text":"11"},{"key":"d","text":"17"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$f(1) = 5.
f(5) = 3·5 $+ 2$ = 17.

Why not the others:
- **A:** That is f(1); apply f again.
- **B:** Composition is not squaring.
- **C:** f(f(1)) = 3·f(1) + (2).

> Substitute carefully; f(f(x)) means apply f twice.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 3x + 1$. Find $f(f(1))$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"10"},{"key":"b","text":"16"},{"key":"c","text":"4"},{"key":"d","text":"13"}]$j$::jsonb, 'engine:PD.M2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$f(x) = 3x + 1$. Find $f(f(1))$.$j$ and x.options = $j$[{"key":"a","text":"10"},{"key":"b","text":"16"},{"key":"c","text":"4"},{"key":"d","text":"13"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$f(1) = 4.
f(4) = 3·4 $+ 1$ = 13.

Why not the others:
- **A:** f(f(1)) = 3·f(1) + (1).
- **B:** Composition is not squaring.
- **C:** That is f(1); apply f again.

> Substitute carefully; f(f(x)) means apply f twice.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 3x^2 - 3$. Find $f(2)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"3"},{"key":"b","text":"15"},{"key":"c","text":"33"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:PD.M2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$f(x) = 3x^2 - 3$. Find $f(2)$.$j$ and x.options = $j$[{"key":"a","text":"3"},{"key":"b","text":"15"},{"key":"c","text":"33"},{"key":"d","text":"9"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$f(2) = 3·(2)² $- 3$ = 9.

Why not the others:
- **A:** Square x first.
- **B:** Keep the sign of −3.
- **C:** Only x is squared: 3·(2)².

> Substitute carefully; f(f(x)) means apply f twice.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 2x^2 - 3$. Find $f(3)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"3"},{"key":"b","text":"15"},{"key":"c","text":"33"},{"key":"d","text":"21"}]$j$::jsonb, 'engine:PD.M2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$f(x) = 2x^2 - 3$. Find $f(3)$.$j$ and x.options = $j$[{"key":"a","text":"3"},{"key":"b","text":"15"},{"key":"c","text":"33"},{"key":"d","text":"21"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$f(3) = 2·(3)² $- 3$ = 15.

Why not the others:
- **A:** Square x first.
- **C:** Only x is squared: 2·(3)².
- **D:** Keep the sign of −3.

> Substitute carefully; f(f(x)) means apply f twice.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 3x - 1$. Find $f(f(1))$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"8"},{"key":"b","text":"4"},{"key":"c","text":"2"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:PD.M2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$f(x) = 3x - 1$. Find $f(f(1))$.$j$ and x.options = $j$[{"key":"a","text":"8"},{"key":"b","text":"4"},{"key":"c","text":"2"},{"key":"d","text":"5"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$f(1) = 2.
f(2) = 3·2 $- 1$ = 5.

Why not the others:
- **A:** f(f(1)) = 3·f(1) + (−1).
- **B:** Composition is not squaring.
- **C:** That is f(1); apply f again.

> Substitute carefully; f(f(x)) means apply f twice.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 3x^2 - 3$. Find $f(3)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"6"},{"key":"b","text":"30"},{"key":"c","text":"78"},{"key":"d","text":"24"}]$j$::jsonb, 'engine:PD.M2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$f(x) = 3x^2 - 3$. Find $f(3)$.$j$ and x.options = $j$[{"key":"a","text":"6"},{"key":"b","text":"30"},{"key":"c","text":"78"},{"key":"d","text":"24"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$f(3) = 3·(3)² $- 3$ = 24.

Why not the others:
- **A:** Square x first.
- **B:** Keep the sign of −3.
- **C:** Only x is squared: 3·(3)².

> Substitute carefully; f(f(x)) means apply f twice.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 4x^2 - 1$. Find $f(0)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1"},{"key":"b","text":"−1"},{"key":"c","text":"−2"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:PD.M2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$f(x) = 4x^2 - 1$. Find $f(0)$.$j$ and x.options = $j$[{"key":"a","text":"1"},{"key":"b","text":"−1"},{"key":"c","text":"−2"},{"key":"d","text":"0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$f(0) = 4·(0)² $- 1$ = −1.

Why not the others:
- **A:** Keep the sign of −1.
- **C:** A common slip value — recheck each step.
- **D:** A common slip value — recheck each step.

> Substitute carefully; f(f(x)) means apply f twice.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 3x^2 - 1$. Find $f(-2)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"35"},{"key":"b","text":"13"},{"key":"c","text":"−7"},{"key":"d","text":"11"}]$j$::jsonb, 'engine:PD.M2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$f(x) = 3x^2 - 1$. Find $f(-2)$.$j$ and x.options = $j$[{"key":"a","text":"35"},{"key":"b","text":"13"},{"key":"c","text":"−7"},{"key":"d","text":"11"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$f(−2) = 3·(−2)² $- 1$ = 11.

Why not the others:
- **A:** Only x is squared: 3·(−2)².
- **B:** Keep the sign of −1.
- **C:** Square x first.

> Substitute carefully; f(f(x)) means apply f twice.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 4x^2 - 2$. Find $f(2)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"14"},{"key":"b","text":"6"},{"key":"c","text":"18"},{"key":"d","text":"62"}]$j$::jsonb, 'engine:PD.M2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$f(x) = 4x^2 - 2$. Find $f(2)$.$j$ and x.options = $j$[{"key":"a","text":"14"},{"key":"b","text":"6"},{"key":"c","text":"18"},{"key":"d","text":"62"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f(2) = 4·(2)² $- 2$ = 14.

Why not the others:
- **B:** Square x first.
- **C:** Keep the sign of −2.
- **D:** Only x is squared: 4·(2)².

> Substitute carefully; f(f(x)) means apply f twice.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 4x^2 - 1$. Find $f(-1)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"15"},{"key":"b","text":"5"},{"key":"c","text":"3"},{"key":"d","text":"−5"}]$j$::jsonb, 'engine:PD.M2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$f(x) = 4x^2 - 1$. Find $f(-1)$.$j$ and x.options = $j$[{"key":"a","text":"15"},{"key":"b","text":"5"},{"key":"c","text":"3"},{"key":"d","text":"−5"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$f(−1) = 4·(−1)² $- 1$ = 3.

Why not the others:
- **A:** Only x is squared: 4·(−1)².
- **B:** Keep the sign of −1.
- **D:** Square x first.

> Substitute carefully; f(f(x)) means apply f twice.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 2x^2 - 3$. Find $f(2)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1"},{"key":"b","text":"11"},{"key":"c","text":"13"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:PD.M2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$f(x) = 2x^2 - 3$. Find $f(2)$.$j$ and x.options = $j$[{"key":"a","text":"1"},{"key":"b","text":"11"},{"key":"c","text":"13"},{"key":"d","text":"5"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$f(2) = 2·(2)² $- 3$ = 5.

Why not the others:
- **A:** Square x first.
- **B:** Keep the sign of −3.
- **C:** Only x is squared: 2·(2)².

> Substitute carefully; f(f(x)) means apply f twice.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 3x^2 + 1$. Find $f(3)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"26"},{"key":"b","text":"28"},{"key":"c","text":"82"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:PD.M2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$f(x) = 3x^2 + 1$. Find $f(3)$.$j$ and x.options = $j$[{"key":"a","text":"26"},{"key":"b","text":"28"},{"key":"c","text":"82"},{"key":"d","text":"10"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$f(3) = 3·(3)² $+ 1$ = 28.

Why not the others:
- **A:** Keep the sign of 1.
- **C:** Only x is squared: 3·(3)².
- **D:** Square x first.

> Substitute carefully; f(f(x)) means apply f twice.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 4x + 3$. Find $f(f(1))$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"31"},{"key":"b","text":"7"},{"key":"c","text":"49"},{"key":"d","text":"19"}]$j$::jsonb, 'engine:PD.M2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$f(x) = 4x + 3$. Find $f(f(1))$.$j$ and x.options = $j$[{"key":"a","text":"31"},{"key":"b","text":"7"},{"key":"c","text":"49"},{"key":"d","text":"19"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f(1) = 7.
f(7) = 4·7 $+ 3$ = 31.

Why not the others:
- **B:** That is f(1); apply f again.
- **C:** Composition is not squaring.
- **D:** f(f(1)) = 4·f(1) + (3).

> Substitute carefully; f(f(x)) means apply f twice.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 2x^2 + 1$. Find $f(0)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2"},{"key":"b","text":"0"},{"key":"c","text":"−1"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:PD.M2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$f(x) = 2x^2 + 1$. Find $f(0)$.$j$ and x.options = $j$[{"key":"a","text":"2"},{"key":"b","text":"0"},{"key":"c","text":"−1"},{"key":"d","text":"1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$f(0) = 2·(0)² $+ 1$ = 1.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** A common slip value — recheck each step.
- **C:** Keep the sign of 1.

> Substitute carefully; f(f(x)) means apply f twice.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 4x^2 - 3$. Find $f(2)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"5"},{"key":"b","text":"19"},{"key":"c","text":"61"},{"key":"d","text":"13"}]$j$::jsonb, 'engine:PD.M2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$f(x) = 4x^2 - 3$. Find $f(2)$.$j$ and x.options = $j$[{"key":"a","text":"5"},{"key":"b","text":"19"},{"key":"c","text":"61"},{"key":"d","text":"13"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$f(2) = 4·(2)² $- 3$ = 13.

Why not the others:
- **A:** Square x first.
- **B:** Keep the sign of −3.
- **C:** Only x is squared: 4·(2)².

> Substitute carefully; f(f(x)) means apply f twice.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 3x + 3$. Find $f(f(1))$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"6"},{"key":"b","text":"36"},{"key":"c","text":"21"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:PD.M2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$f(x) = 3x + 3$. Find $f(f(1))$.$j$ and x.options = $j$[{"key":"a","text":"6"},{"key":"b","text":"36"},{"key":"c","text":"21"},{"key":"d","text":"12"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$f(1) = 6.
f(6) = 3·6 $+ 3$ = 21.

Why not the others:
- **A:** That is f(1); apply f again.
- **B:** Composition is not squaring.
- **D:** f(f(1)) = 3·f(1) + (3).

> Substitute carefully; f(f(x)) means apply f twice.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 4x - 3$. Find $f(f(1))$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2"},{"key":"b","text":"0"},{"key":"c","text":"13"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:PD.M2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$f(x) = 4x - 3$. Find $f(f(1))$.$j$ and x.options = $j$[{"key":"a","text":"2"},{"key":"b","text":"0"},{"key":"c","text":"13"},{"key":"d","text":"1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$f(1) = 1.
f(1) = 4·1 $- 3$ = 1.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** A common slip value — recheck each step.
- **C:** f(f(1)) = 4·f(1) + (−3).

> Substitute carefully; f(f(x)) means apply f twice.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 2x^2 + 1$. Find $f(-1)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"5"},{"key":"b","text":"−1"},{"key":"c","text":"3"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:PD.M2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$f(x) = 2x^2 + 1$. Find $f(-1)$.$j$ and x.options = $j$[{"key":"a","text":"5"},{"key":"b","text":"−1"},{"key":"c","text":"3"},{"key":"d","text":"1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$f(−1) = 2·(−1)² $+ 1$ = 3.

Why not the others:
- **A:** Only x is squared: 2·(−1)².
- **B:** Square x first.
- **D:** Keep the sign of 1.

> Substitute carefully; f(f(x)) means apply f twice.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 4x + 2$. Find $f(f(1))$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"26"},{"key":"b","text":"18"},{"key":"c","text":"36"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:PD.M2.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$f(x) = 4x + 2$. Find $f(f(1))$.$j$ and x.options = $j$[{"key":"a","text":"26"},{"key":"b","text":"18"},{"key":"c","text":"36"},{"key":"d","text":"6"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f(1) = 6.
f(6) = 4·6 $+ 2$ = 26.

Why not the others:
- **B:** f(f(1)) = 4·f(1) + (2).
- **C:** Composition is not squaring.
- **D:** That is f(1); apply f again.

> Substitute carefully; f(f(x)) means apply f twice.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M2.1.t011', pg_temp.tid('csca_math', 2, 1), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"PD.M2.1.t011","topic":"M2.1","level":2,"vars":{"a":{"int":[1,4]},"b":{"int":[2,6]}},"constraints":["a < b"],"variants":[{"stems":["Find the domain of $y = \\sqrt{x - {a}} + \\dfrac{1}{x - {b}}$."],"answer_text":"$[{a}, {b}) \\cup ({b}, +\\infty)$","distractors":[{"text":"$[{a}, +\\infty)$","why":"x = {b} makes the denominator 0."},{"text":"$({a}, {b}) \\cup ({b}, +\\infty)$","why":"√0 is fine: x = {a} is allowed."},{"text":"$(-\\infty, {a}]$","why":"Need x − {a} ≥ 0."}],"solution":["x − {a} ≥ 0 and x ≠ {b}.","[{a}, {b}) ∪ ({b}, +∞)."]}],"concept":["√: inside ≥ 0; fraction: denominator ≠ 0; log: inside > 0."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M2.2.t010', pg_temp.tid('csca_math', 2, 2), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"PD.M2.2.t010","topic":"M2.2","level":2,"vars":{"h":{"int":[-3,3]},"k":{"int":[-3,3]}},"variants":[{"stems":["On which interval is $f(x) = (x {signed(-h)})^2 {signed(k)}$ decreasing?"],"answer_text":"$(-\\infty, {h}]$","distractors":[{"text":"$[{h}, +\\infty)$","why":"An upward parabola increases to the right of its vertex."},{"text":"$(-\\infty, {=-h}]$","why":"Vertex is at x = {h}."},{"text":"$(-\\infty, {k}]$","why":"{k} is the minimum VALUE, not the x-coordinate."}],"solution":["Vertex ({h}, {k}), opens up.","Decreasing on (−∞, {h}]."]}],"concept":["y = a(x − h)² + k, a > 0: decreasing left of h, increasing right of h."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$On which interval is $f(x) = (x - 2)^2 + 0$ decreasing?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$(-\\infty, -2]$"},{"key":"b","text":"$(-\\infty, 0]$"},{"key":"c","text":"$[2, +\\infty)$"},{"key":"d","text":"$(-\\infty, 2]$"}]$j$::jsonb, 'engine:PD.M2.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$On which interval is $f(x) = (x - 2)^2 + 0$ decreasing?$j$ and x.options = $j$[{"key":"a","text":"$(-\\infty, -2]$"},{"key":"b","text":"$(-\\infty, 0]$"},{"key":"c","text":"$[2, +\\infty)$"},{"key":"d","text":"$(-\\infty, 2]$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Vertex (2, 0), opens up.
Decreasing on (−∞, 2].

Why not the others:
- **A:** Vertex is at x = 2.
- **B:** 0 is the minimum VALUE, not the x-coordinate.
- **C:** An upward parabola increases to the right of its vertex.

> y = a(x − h)² + k, a > 0: decreasing left of h, increasing right of h.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$On which interval is $f(x) = (x + 2)^2 + 1$ decreasing?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$[-2, +\\infty)$"},{"key":"b","text":"$(-\\infty, -2]$"},{"key":"c","text":"$(-\\infty, 1]$"},{"key":"d","text":"$(-\\infty, 2]$"}]$j$::jsonb, 'engine:PD.M2.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$On which interval is $f(x) = (x + 2)^2 + 1$ decreasing?$j$ and x.options = $j$[{"key":"a","text":"$[-2, +\\infty)$"},{"key":"b","text":"$(-\\infty, -2]$"},{"key":"c","text":"$(-\\infty, 1]$"},{"key":"d","text":"$(-\\infty, 2]$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Vertex (−2, 1), opens up.
Decreasing on (−∞, −2].

Why not the others:
- **A:** An upward parabola increases to the right of its vertex.
- **C:** 1 is the minimum VALUE, not the x-coordinate.
- **D:** Vertex is at x = −2.

> y = a(x − h)² + k, a > 0: decreasing left of h, increasing right of h.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$On which interval is $f(x) = (x - 2)^2 + 3$ decreasing?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$(-\\infty, -2]$"},{"key":"b","text":"$[2, +\\infty)$"},{"key":"c","text":"$(-\\infty, 2]$"},{"key":"d","text":"$(-\\infty, 3]$"}]$j$::jsonb, 'engine:PD.M2.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$On which interval is $f(x) = (x - 2)^2 + 3$ decreasing?$j$ and x.options = $j$[{"key":"a","text":"$(-\\infty, -2]$"},{"key":"b","text":"$[2, +\\infty)$"},{"key":"c","text":"$(-\\infty, 2]$"},{"key":"d","text":"$(-\\infty, 3]$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Vertex (2, 3), opens up.
Decreasing on (−∞, 2].

Why not the others:
- **A:** Vertex is at x = 2.
- **B:** An upward parabola increases to the right of its vertex.
- **D:** 3 is the minimum VALUE, not the x-coordinate.

> y = a(x − h)² + k, a > 0: decreasing left of h, increasing right of h.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$On which interval is $f(x) = (x - 1)^2 + 3$ decreasing?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$(-\\infty, 1]$"},{"key":"b","text":"$(-\\infty, 3]$"},{"key":"c","text":"$[1, +\\infty)$"},{"key":"d","text":"$(-\\infty, -1]$"}]$j$::jsonb, 'engine:PD.M2.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$On which interval is $f(x) = (x - 1)^2 + 3$ decreasing?$j$ and x.options = $j$[{"key":"a","text":"$(-\\infty, 1]$"},{"key":"b","text":"$(-\\infty, 3]$"},{"key":"c","text":"$[1, +\\infty)$"},{"key":"d","text":"$(-\\infty, -1]$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Vertex (1, 3), opens up.
Decreasing on (−∞, 1].

Why not the others:
- **B:** 3 is the minimum VALUE, not the x-coordinate.
- **C:** An upward parabola increases to the right of its vertex.
- **D:** Vertex is at x = 1.

> y = a(x − h)² + k, a > 0: decreasing left of h, increasing right of h.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$On which interval is $f(x) = (x - 1)^2 + 0$ decreasing?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$(-\\infty, 0]$"},{"key":"b","text":"$(-\\infty, -1]$"},{"key":"c","text":"$[1, +\\infty)$"},{"key":"d","text":"$(-\\infty, 1]$"}]$j$::jsonb, 'engine:PD.M2.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$On which interval is $f(x) = (x - 1)^2 + 0$ decreasing?$j$ and x.options = $j$[{"key":"a","text":"$(-\\infty, 0]$"},{"key":"b","text":"$(-\\infty, -1]$"},{"key":"c","text":"$[1, +\\infty)$"},{"key":"d","text":"$(-\\infty, 1]$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Vertex (1, 0), opens up.
Decreasing on (−∞, 1].

Why not the others:
- **A:** 0 is the minimum VALUE, not the x-coordinate.
- **B:** Vertex is at x = 1.
- **C:** An upward parabola increases to the right of its vertex.

> y = a(x − h)² + k, a > 0: decreasing left of h, increasing right of h.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$On which interval is $f(x) = (x + 2)^2 - 1$ decreasing?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$[-2, +\\infty)$"},{"key":"b","text":"$(-\\infty, -2]$"},{"key":"c","text":"$(-\\infty, 2]$"},{"key":"d","text":"$(-\\infty, -1]$"}]$j$::jsonb, 'engine:PD.M2.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$On which interval is $f(x) = (x + 2)^2 - 1$ decreasing?$j$ and x.options = $j$[{"key":"a","text":"$[-2, +\\infty)$"},{"key":"b","text":"$(-\\infty, -2]$"},{"key":"c","text":"$(-\\infty, 2]$"},{"key":"d","text":"$(-\\infty, -1]$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Vertex (−2, −1), opens up.
Decreasing on (−∞, −2].

Why not the others:
- **A:** An upward parabola increases to the right of its vertex.
- **C:** Vertex is at x = −2.
- **D:** −1 is the minimum VALUE, not the x-coordinate.

> y = a(x − h)² + k, a > 0: decreasing left of h, increasing right of h.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$On which interval is $f(x) = (x + 3)^2 + 2$ decreasing?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$(-\\infty, -3]$"},{"key":"b","text":"$[-3, +\\infty)$"},{"key":"c","text":"$(-\\infty, 3]$"},{"key":"d","text":"$(-\\infty, 2]$"}]$j$::jsonb, 'engine:PD.M2.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$On which interval is $f(x) = (x + 3)^2 + 2$ decreasing?$j$ and x.options = $j$[{"key":"a","text":"$(-\\infty, -3]$"},{"key":"b","text":"$[-3, +\\infty)$"},{"key":"c","text":"$(-\\infty, 3]$"},{"key":"d","text":"$(-\\infty, 2]$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Vertex (−3, 2), opens up.
Decreasing on (−∞, −3].

Why not the others:
- **B:** An upward parabola increases to the right of its vertex.
- **C:** Vertex is at x = −3.
- **D:** 2 is the minimum VALUE, not the x-coordinate.

> y = a(x − h)² + k, a > 0: decreasing left of h, increasing right of h.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$On which interval is $f(x) = (x - 3)^2 + 1$ decreasing?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$(-\\infty, 3]$"},{"key":"b","text":"$(-\\infty, -3]$"},{"key":"c","text":"$(-\\infty, 1]$"},{"key":"d","text":"$[3, +\\infty)$"}]$j$::jsonb, 'engine:PD.M2.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$On which interval is $f(x) = (x - 3)^2 + 1$ decreasing?$j$ and x.options = $j$[{"key":"a","text":"$(-\\infty, 3]$"},{"key":"b","text":"$(-\\infty, -3]$"},{"key":"c","text":"$(-\\infty, 1]$"},{"key":"d","text":"$[3, +\\infty)$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Vertex (3, 1), opens up.
Decreasing on (−∞, 3].

Why not the others:
- **B:** Vertex is at x = 3.
- **C:** 1 is the minimum VALUE, not the x-coordinate.
- **D:** An upward parabola increases to the right of its vertex.

> y = a(x − h)² + k, a > 0: decreasing left of h, increasing right of h.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$On which interval is $f(x) = (x - 1)^2 - 3$ decreasing?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$[1, +\\infty)$"},{"key":"b","text":"$(-\\infty, -3]$"},{"key":"c","text":"$(-\\infty, -1]$"},{"key":"d","text":"$(-\\infty, 1]$"}]$j$::jsonb, 'engine:PD.M2.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$On which interval is $f(x) = (x - 1)^2 - 3$ decreasing?$j$ and x.options = $j$[{"key":"a","text":"$[1, +\\infty)$"},{"key":"b","text":"$(-\\infty, -3]$"},{"key":"c","text":"$(-\\infty, -1]$"},{"key":"d","text":"$(-\\infty, 1]$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Vertex (1, −3), opens up.
Decreasing on (−∞, 1].

Why not the others:
- **A:** An upward parabola increases to the right of its vertex.
- **B:** −3 is the minimum VALUE, not the x-coordinate.
- **C:** Vertex is at x = 1.

> y = a(x − h)² + k, a > 0: decreasing left of h, increasing right of h.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$On which interval is $f(x) = (x + 3)^2 + 0$ decreasing?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$(-\\infty, 3]$"},{"key":"b","text":"$(-\\infty, -3]$"},{"key":"c","text":"$[-3, +\\infty)$"},{"key":"d","text":"$(-\\infty, 0]$"}]$j$::jsonb, 'engine:PD.M2.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$On which interval is $f(x) = (x + 3)^2 + 0$ decreasing?$j$ and x.options = $j$[{"key":"a","text":"$(-\\infty, 3]$"},{"key":"b","text":"$(-\\infty, -3]$"},{"key":"c","text":"$[-3, +\\infty)$"},{"key":"d","text":"$(-\\infty, 0]$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Vertex (−3, 0), opens up.
Decreasing on (−∞, −3].

Why not the others:
- **A:** Vertex is at x = −3.
- **C:** An upward parabola increases to the right of its vertex.
- **D:** 0 is the minimum VALUE, not the x-coordinate.

> y = a(x − h)² + k, a > 0: decreasing left of h, increasing right of h.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$On which interval is $f(x) = (x - 2)^2 - 3$ decreasing?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$(-\\infty, -2]$"},{"key":"b","text":"$(-\\infty, 2]$"},{"key":"c","text":"$[2, +\\infty)$"},{"key":"d","text":"$(-\\infty, -3]$"}]$j$::jsonb, 'engine:PD.M2.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$On which interval is $f(x) = (x - 2)^2 - 3$ decreasing?$j$ and x.options = $j$[{"key":"a","text":"$(-\\infty, -2]$"},{"key":"b","text":"$(-\\infty, 2]$"},{"key":"c","text":"$[2, +\\infty)$"},{"key":"d","text":"$(-\\infty, -3]$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Vertex (2, −3), opens up.
Decreasing on (−∞, 2].

Why not the others:
- **A:** Vertex is at x = 2.
- **C:** An upward parabola increases to the right of its vertex.
- **D:** −3 is the minimum VALUE, not the x-coordinate.

> y = a(x − h)² + k, a > 0: decreasing left of h, increasing right of h.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$On which interval is $f(x) = (x - 3)^2 - 2$ decreasing?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$[3, +\\infty)$"},{"key":"b","text":"$(-\\infty, -3]$"},{"key":"c","text":"$(-\\infty, 3]$"},{"key":"d","text":"$(-\\infty, -2]$"}]$j$::jsonb, 'engine:PD.M2.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$On which interval is $f(x) = (x - 3)^2 - 2$ decreasing?$j$ and x.options = $j$[{"key":"a","text":"$[3, +\\infty)$"},{"key":"b","text":"$(-\\infty, -3]$"},{"key":"c","text":"$(-\\infty, 3]$"},{"key":"d","text":"$(-\\infty, -2]$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Vertex (3, −2), opens up.
Decreasing on (−∞, 3].

Why not the others:
- **A:** An upward parabola increases to the right of its vertex.
- **B:** Vertex is at x = 3.
- **D:** −2 is the minimum VALUE, not the x-coordinate.

> y = a(x − h)² + k, a > 0: decreasing left of h, increasing right of h.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M2.3.p010', pg_temp.tid('csca_math', 2, 3), 'statement_pool', 2, 'csca', 'en', $j${"kind":"statement_pool","id":"PD.M2.3.p010","topic":"M2.3","level":2,"stems":{"pick_true":["Which function is ODD?"],"pick_false":["Which function is EVEN?"]},"true":[{"text":"y = x³","why":"(−x)³ = −x³."},{"text":"y = 1/x","why":"1/(−x) = −1/x."},{"text":"y = sin x","why":"sin(−x) = −sin x."},{"text":"y = x³ − x","why":"Each term odd."}],"false":[{"text":"y = x²","why":"Even: (−x)² = x²."},{"text":"y = |x|","why":"Even."},{"text":"y = cos x","why":"Even."},{"text":"y = x⁴ + 1","why":"Even."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M2.3.t010', pg_temp.tid('csca_math', 2, 3), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"PD.M2.3.t010","topic":"M2.3","level":2,"vars":{"a":{"int":[1,5]},"b":{"int":[-3,3]}},"variants":[{"stems":["f(x) is odd and f({a}) = {b}. Find f(−{a})."],"answer":"-b","format":"int","distractors":[{"expr":"b","why":"That is for an even function."},{"expr":"0","why":"Only f(0) = 0 is forced for odd f."},{"expr":"-a","why":"f(−x) = −f(x) = −{b}."}],"solution":["Odd: f(−x) = −f(x).","f(−{a}) = {=-b}."]}],"concept":["Odd: f(−x) = −f(x); even: f(−x) = f(x)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) is odd and f(4) = 1. Find f(−4).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"0"},{"key":"c","text":"−1"},{"key":"d","text":"−4"}]$j$::jsonb, 'engine:PD.M2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$f(x) is odd and f(4) = 1. Find f(−4).$j$ and x.options = $j$[{"key":"a","text":"1"},{"key":"b","text":"0"},{"key":"c","text":"−1"},{"key":"d","text":"−4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Odd: f(−x) = −f(x).
f(−4) = −1.

Why not the others:
- **A:** That is for an even function.
- **B:** Only f(0) = 0 is forced for odd f.
- **D:** f(−x) = −f(x) = −1.

> Odd: f(−x) = −f(x); even: f(−x) = f(x).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) is odd and f(4) = −2. Find f(−4).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0"},{"key":"b","text":"−4"},{"key":"c","text":"2"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:PD.M2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$f(x) is odd and f(4) = −2. Find f(−4).$j$ and x.options = $j$[{"key":"a","text":"0"},{"key":"b","text":"−4"},{"key":"c","text":"2"},{"key":"d","text":"−2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Odd: f(−x) = −f(x).
f(−4) = 2.

Why not the others:
- **A:** Only f(0) = 0 is forced for odd f.
- **B:** f(−x) = −f(x) = −−2.
- **D:** That is for an even function.

> Odd: f(−x) = −f(x); even: f(−x) = f(x).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) is odd and f(3) = 3. Find f(−3).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0"},{"key":"b","text":"−3"},{"key":"c","text":"−6"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:PD.M2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$f(x) is odd and f(3) = 3. Find f(−3).$j$ and x.options = $j$[{"key":"a","text":"0"},{"key":"b","text":"−3"},{"key":"c","text":"−6"},{"key":"d","text":"3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Odd: f(−x) = −f(x).
f(−3) = −3.

Why not the others:
- **A:** Only f(0) = 0 is forced for odd f.
- **C:** A common slip value — recheck each step.
- **D:** That is for an even function.

> Odd: f(−x) = −f(x); even: f(−x) = f(x).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) is odd and f(4) = −3. Find f(−4).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−3"},{"key":"b","text":"−4"},{"key":"c","text":"3"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:PD.M2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$f(x) is odd and f(4) = −3. Find f(−4).$j$ and x.options = $j$[{"key":"a","text":"−3"},{"key":"b","text":"−4"},{"key":"c","text":"3"},{"key":"d","text":"0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Odd: f(−x) = −f(x).
f(−4) = 3.

Why not the others:
- **A:** That is for an even function.
- **B:** f(−x) = −f(x) = −−3.
- **D:** Only f(0) = 0 is forced for odd f.

> Odd: f(−x) = −f(x); even: f(−x) = f(x).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) is odd and f(5) = 1. Find f(−5).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−1"},{"key":"b","text":"−5"},{"key":"c","text":"1"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:PD.M2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$f(x) is odd and f(5) = 1. Find f(−5).$j$ and x.options = $j$[{"key":"a","text":"−1"},{"key":"b","text":"−5"},{"key":"c","text":"1"},{"key":"d","text":"0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Odd: f(−x) = −f(x).
f(−5) = −1.

Why not the others:
- **B:** f(−x) = −f(x) = −1.
- **C:** That is for an even function.
- **D:** Only f(0) = 0 is forced for odd f.

> Odd: f(−x) = −f(x); even: f(−x) = f(x).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) is odd and f(2) = 0. Find f(−2).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0"},{"key":"b","text":"−1"},{"key":"c","text":"−2"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:PD.M2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$f(x) is odd and f(2) = 0. Find f(−2).$j$ and x.options = $j$[{"key":"a","text":"0"},{"key":"b","text":"−1"},{"key":"c","text":"−2"},{"key":"d","text":"1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Odd: f(−x) = −f(x).
f(−2) = 0.

Why not the others:
- **B:** A common slip value — recheck each step.
- **C:** f(−x) = −f(x) = −0.
- **D:** A common slip value — recheck each step.

> Odd: f(−x) = −f(x); even: f(−x) = f(x).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) is odd and f(4) = 2. Find f(−4).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−2"},{"key":"b","text":"0"},{"key":"c","text":"−4"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:PD.M2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$f(x) is odd and f(4) = 2. Find f(−4).$j$ and x.options = $j$[{"key":"a","text":"−2"},{"key":"b","text":"0"},{"key":"c","text":"−4"},{"key":"d","text":"2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Odd: f(−x) = −f(x).
f(−4) = −2.

Why not the others:
- **B:** Only f(0) = 0 is forced for odd f.
- **C:** f(−x) = −f(x) = −2.
- **D:** That is for an even function.

> Odd: f(−x) = −f(x); even: f(−x) = f(x).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) is odd and f(3) = −2. Find f(−3).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0"},{"key":"b","text":"−2"},{"key":"c","text":"2"},{"key":"d","text":"−3"}]$j$::jsonb, 'engine:PD.M2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$f(x) is odd and f(3) = −2. Find f(−3).$j$ and x.options = $j$[{"key":"a","text":"0"},{"key":"b","text":"−2"},{"key":"c","text":"2"},{"key":"d","text":"−3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Odd: f(−x) = −f(x).
f(−3) = 2.

Why not the others:
- **A:** Only f(0) = 0 is forced for odd f.
- **B:** That is for an even function.
- **D:** f(−x) = −f(x) = −−2.

> Odd: f(−x) = −f(x); even: f(−x) = f(x).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) is odd and f(5) = −1. Find f(−5).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−5"},{"key":"b","text":"−1"},{"key":"c","text":"1"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:PD.M2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$f(x) is odd and f(5) = −1. Find f(−5).$j$ and x.options = $j$[{"key":"a","text":"−5"},{"key":"b","text":"−1"},{"key":"c","text":"1"},{"key":"d","text":"0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Odd: f(−x) = −f(x).
f(−5) = 1.

Why not the others:
- **A:** f(−x) = −f(x) = −−1.
- **B:** That is for an even function.
- **D:** Only f(0) = 0 is forced for odd f.

> Odd: f(−x) = −f(x); even: f(−x) = f(x).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) is odd and f(1) = 3. Find f(−1).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−1"},{"key":"b","text":"−3"},{"key":"c","text":"0"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:PD.M2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$f(x) is odd and f(1) = 3. Find f(−1).$j$ and x.options = $j$[{"key":"a","text":"−1"},{"key":"b","text":"−3"},{"key":"c","text":"0"},{"key":"d","text":"3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Odd: f(−x) = −f(x).
f(−1) = −3.

Why not the others:
- **A:** f(−x) = −f(x) = −3.
- **C:** Only f(0) = 0 is forced for odd f.
- **D:** That is for an even function.

> Odd: f(−x) = −f(x); even: f(−x) = f(x).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) is odd and f(2) = 2. Find f(−2).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"−2"},{"key":"c","text":"0"},{"key":"d","text":"−4"}]$j$::jsonb, 'engine:PD.M2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$f(x) is odd and f(2) = 2. Find f(−2).$j$ and x.options = $j$[{"key":"a","text":"2"},{"key":"b","text":"−2"},{"key":"c","text":"0"},{"key":"d","text":"−4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Odd: f(−x) = −f(x).
f(−2) = −2.

Why not the others:
- **A:** That is for an even function.
- **C:** Only f(0) = 0 is forced for odd f.
- **D:** A common slip value — recheck each step.

> Odd: f(−x) = −f(x); even: f(−x) = f(x).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) is odd and f(4) = −1. Find f(−4).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−4"},{"key":"b","text":"−1"},{"key":"c","text":"0"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:PD.M2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$f(x) is odd and f(4) = −1. Find f(−4).$j$ and x.options = $j$[{"key":"a","text":"−4"},{"key":"b","text":"−1"},{"key":"c","text":"0"},{"key":"d","text":"1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Odd: f(−x) = −f(x).
f(−4) = 1.

Why not the others:
- **A:** f(−x) = −f(x) = −−1.
- **B:** That is for an even function.
- **C:** Only f(0) = 0 is forced for odd f.

> Odd: f(−x) = −f(x); even: f(−x) = f(x).$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M2.4.q010', pg_temp.tid('csca_math', 2, 4), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"PD.M2.4.q010","topic":"M2.4","level":2,"stems":["The power function $y = x^{\\alpha}$ passes through $(4, 2)$. Then $\\alpha$ ="],"options":["1/2","2","−1/2","1/4"],"answer":0,"why_wrong":{"1":"4² = 16.","2":"4^(−1/2) = 1/2.","3":"4^(1/4) = √2."},"explanation":["4^α = 2 → α = 1/2."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M2.13.t010', pg_temp.tid('csca_math', 2, 13), 'template', 1, 'csca', 'en', $j${"kind":"template","id":"PD.M2.13.t010","topic":"M2.13","level":1,"vars":{"a":{"int":[1,4]},"b":{"int":[-5,5]},"x":{"int":[-2,3]}},"constraints":["abs(b) > 1"],"variants":[{"stems":["$f(x) = {a}x^3 {signed(b)}x$. Find $f'({x})$."],"answer":"3*a*x*x+b","format":"int","distractors":[{"expr":"a*x^3+b*x","why":"That is f({x}), not f′."},{"expr":"3*a*x+b","why":"(x³)′ = 3x²."},{"expr":"3*a*x*x","why":"(bx)′ = b."}],"solution":["f′(x) = {=3*a}x² {signed(b)}.","f′({x}) = {=3*a*x*x+b}."]},{"stems":["Find the slope of the tangent to $y = {a}x^2 {signed(b)}x$ at $x = {x}$."],"answer":"2*a*x+b","format":"int","distractors":[{"expr":"a*x*x+b*x","why":"That is the y-value."},{"expr":"a*x+b","why":"(x²)′ = 2x."},{"expr":"2*a*x","why":"Include (bx)′ = b."}],"solution":["y′ = {=2*a}x {signed(b)}.","At x = {x}: {=2*a*x+b}."]}],"concept":["(xⁿ)′ = nxⁿ⁻¹; slope of tangent = f′(x₀)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 3x^3 - 3x$. Find $f'(1)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0"},{"key":"b","text":"12"},{"key":"c","text":"6"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:PD.M2.13.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 13) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$f(x) = 3x^3 - 3x$. Find $f'(1)$.$j$ and x.options = $j$[{"key":"a","text":"0"},{"key":"b","text":"12"},{"key":"c","text":"6"},{"key":"d","text":"9"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$f′(x) = 9x² $- 3$.
f′(1) = 6.

Why not the others:
- **A:** That is f(1), not f′.
- **B:** A common slip value — recheck each step.
- **D:** (bx)′ = b.

> (xⁿ)′ = nxⁿ⁻¹; slope of tangent = f′(x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 1x^3 - 5x$. Find $f'(0)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−10"},{"key":"b","text":"0"},{"key":"c","text":"−5"},{"key":"d","text":"−4"}]$j$::jsonb, 'engine:PD.M2.13.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 13) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$f(x) = 1x^3 - 5x$. Find $f'(0)$.$j$ and x.options = $j$[{"key":"a","text":"−10"},{"key":"b","text":"0"},{"key":"c","text":"−5"},{"key":"d","text":"−4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$f′(x) = 3x² $- 5$.
f′(0) = −5.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** That is f(0), not f′.
- **D:** A common slip value — recheck each step.

> (xⁿ)′ = nxⁿ⁻¹; slope of tangent = f′(x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 4x^3 - 5x$. Find $f'(-2)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−29"},{"key":"b","text":"43"},{"key":"c","text":"48"},{"key":"d","text":"−22"}]$j$::jsonb, 'engine:PD.M2.13.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 13) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$f(x) = 4x^3 - 5x$. Find $f'(-2)$.$j$ and x.options = $j$[{"key":"a","text":"−29"},{"key":"b","text":"43"},{"key":"c","text":"48"},{"key":"d","text":"−22"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$f′(x) = 12x² $- 5$.
f′(−2) = 43.

Why not the others:
- **A:** (x³)′ = 3x².
- **C:** (bx)′ = b.
- **D:** That is f(−2), not f′.

> (xⁿ)′ = nxⁿ⁻¹; slope of tangent = f′(x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the slope of the tangent to $y = 1x^2 - 2x$ at $x = -1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−4"},{"key":"b","text":"3"},{"key":"c","text":"−2"},{"key":"d","text":"−3"}]$j$::jsonb, 'engine:PD.M2.13.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 13) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the slope of the tangent to $y = 1x^2 - 2x$ at $x = -1$.$j$ and x.options = $j$[{"key":"a","text":"−4"},{"key":"b","text":"3"},{"key":"c","text":"−2"},{"key":"d","text":"−3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$y′ = 2x $- 2$.
At x = −1: −4.

Why not the others:
- **B:** That is the y-value.
- **C:** Include (bx)′ = b.
- **D:** (x²)′ = 2x.

> (xⁿ)′ = nxⁿ⁻¹; slope of tangent = f′(x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the slope of the tangent to $y = 3x^2 + 2x$ at $x = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1"},{"key":"b","text":"2"},{"key":"c","text":"4"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:PD.M2.13.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 13) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the slope of the tangent to $y = 3x^2 + 2x$ at $x = 0$.$j$ and x.options = $j$[{"key":"a","text":"1"},{"key":"b","text":"2"},{"key":"c","text":"4"},{"key":"d","text":"0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$y′ = 6x $+ 2$.
At x = 0: 2.

Why not the others:
- **A:** A common slip value — recheck each step.
- **C:** A common slip value — recheck each step.
- **D:** That is the y-value.

> (xⁿ)′ = nxⁿ⁻¹; slope of tangent = f′(x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 3x^3 - 4x$. Find $f'(3)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"23"},{"key":"b","text":"81"},{"key":"c","text":"77"},{"key":"d","text":"69"}]$j$::jsonb, 'engine:PD.M2.13.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 13) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$f(x) = 3x^3 - 4x$. Find $f'(3)$.$j$ and x.options = $j$[{"key":"a","text":"23"},{"key":"b","text":"81"},{"key":"c","text":"77"},{"key":"d","text":"69"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$f′(x) = 9x² $- 4$.
f′(3) = 77.

Why not the others:
- **A:** (x³)′ = 3x².
- **B:** (bx)′ = b.
- **D:** That is f(3), not f′.

> (xⁿ)′ = nxⁿ⁻¹; slope of tangent = f′(x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the slope of the tangent to $y = 4x^2 + 3x$ at $x = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"3"},{"key":"b","text":"0"},{"key":"c","text":"4"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:PD.M2.13.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 13) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the slope of the tangent to $y = 4x^2 + 3x$ at $x = 0$.$j$ and x.options = $j$[{"key":"a","text":"3"},{"key":"b","text":"0"},{"key":"c","text":"4"},{"key":"d","text":"6"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$y′ = 8x $+ 3$.
At x = 0: 3.

Why not the others:
- **B:** That is the y-value.
- **C:** A common slip value — recheck each step.
- **D:** A common slip value — recheck each step.

> (xⁿ)′ = nxⁿ⁻¹; slope of tangent = f′(x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the slope of the tangent to $y = 3x^2 + 4x$ at $x = -2$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−2"},{"key":"b","text":"4"},{"key":"c","text":"−8"},{"key":"d","text":"−12"}]$j$::jsonb, 'engine:PD.M2.13.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 13) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the slope of the tangent to $y = 3x^2 + 4x$ at $x = -2$.$j$ and x.options = $j$[{"key":"a","text":"−2"},{"key":"b","text":"4"},{"key":"c","text":"−8"},{"key":"d","text":"−12"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$y′ = 6x $+ 4$.
At x = −2: −8.

Why not the others:
- **A:** (x²)′ = 2x.
- **B:** That is the y-value.
- **D:** Include (bx)′ = b.

> (xⁿ)′ = nxⁿ⁻¹; slope of tangent = f′(x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the slope of the tangent to $y = 1x^2 - 4x$ at $x = -1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−2"},{"key":"b","text":"−6"},{"key":"c","text":"−5"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:PD.M2.13.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 13) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the slope of the tangent to $y = 1x^2 - 4x$ at $x = -1$.$j$ and x.options = $j$[{"key":"a","text":"−2"},{"key":"b","text":"−6"},{"key":"c","text":"−5"},{"key":"d","text":"5"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$y′ = 2x $- 4$.
At x = −1: −6.

Why not the others:
- **A:** Include (bx)′ = b.
- **C:** (x²)′ = 2x.
- **D:** That is the y-value.

> (xⁿ)′ = nxⁿ⁻¹; slope of tangent = f′(x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 4x^3 + 4x$. Find $f'(3)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"112"},{"key":"b","text":"40"},{"key":"c","text":"120"},{"key":"d","text":"108"}]$j$::jsonb, 'engine:PD.M2.13.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 13) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$f(x) = 4x^3 + 4x$. Find $f'(3)$.$j$ and x.options = $j$[{"key":"a","text":"112"},{"key":"b","text":"40"},{"key":"c","text":"120"},{"key":"d","text":"108"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f′(x) = 12x² $+ 4$.
f′(3) = 112.

Why not the others:
- **B:** (x³)′ = 3x².
- **C:** That is f(3), not f′.
- **D:** (bx)′ = b.

> (xⁿ)′ = nxⁿ⁻¹; slope of tangent = f′(x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the slope of the tangent to $y = 4x^2 - 3x$ at $x = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−3"},{"key":"b","text":"−2"},{"key":"c","text":"−6"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:PD.M2.13.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 13) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the slope of the tangent to $y = 4x^2 - 3x$ at $x = 0$.$j$ and x.options = $j$[{"key":"a","text":"−3"},{"key":"b","text":"−2"},{"key":"c","text":"−6"},{"key":"d","text":"0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$y′ = 8x $- 3$.
At x = 0: −3.

Why not the others:
- **B:** A common slip value — recheck each step.
- **C:** A common slip value — recheck each step.
- **D:** That is the y-value.

> (xⁿ)′ = nxⁿ⁻¹; slope of tangent = f′(x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 2x^3 + 3x$. Find $f'(2)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"24"},{"key":"b","text":"22"},{"key":"c","text":"27"},{"key":"d","text":"15"}]$j$::jsonb, 'engine:PD.M2.13.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 13) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$f(x) = 2x^3 + 3x$. Find $f'(2)$.$j$ and x.options = $j$[{"key":"a","text":"24"},{"key":"b","text":"22"},{"key":"c","text":"27"},{"key":"d","text":"15"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$f′(x) = 6x² $+ 3$.
f′(2) = 27.

Why not the others:
- **A:** (bx)′ = b.
- **B:** That is f(2), not f′.
- **D:** (x³)′ = 3x².

> (xⁿ)′ = nxⁿ⁻¹; slope of tangent = f′(x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 4x^3 + 4x$. Find $f'(2)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"52"},{"key":"b","text":"48"},{"key":"c","text":"28"},{"key":"d","text":"40"}]$j$::jsonb, 'engine:PD.M2.13.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 13) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$f(x) = 4x^3 + 4x$. Find $f'(2)$.$j$ and x.options = $j$[{"key":"a","text":"52"},{"key":"b","text":"48"},{"key":"c","text":"28"},{"key":"d","text":"40"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f′(x) = 12x² $+ 4$.
f′(2) = 52.

Why not the others:
- **B:** (bx)′ = b.
- **C:** (x³)′ = 3x².
- **D:** That is f(2), not f′.

> (xⁿ)′ = nxⁿ⁻¹; slope of tangent = f′(x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the slope of the tangent to $y = 4x^2 + 5x$ at $x = 3$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"17"},{"key":"b","text":"24"},{"key":"c","text":"51"},{"key":"d","text":"29"}]$j$::jsonb, 'engine:PD.M2.13.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 13) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the slope of the tangent to $y = 4x^2 + 5x$ at $x = 3$.$j$ and x.options = $j$[{"key":"a","text":"17"},{"key":"b","text":"24"},{"key":"c","text":"51"},{"key":"d","text":"29"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$y′ = 8x $+ 5$.
At x = 3: 29.

Why not the others:
- **A:** (x²)′ = 2x.
- **B:** Include (bx)′ = b.
- **C:** That is the y-value.

> (xⁿ)′ = nxⁿ⁻¹; slope of tangent = f′(x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 1x^3 + 4x$. Find $f'(3)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"31"},{"key":"b","text":"27"},{"key":"c","text":"39"},{"key":"d","text":"13"}]$j$::jsonb, 'engine:PD.M2.13.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 13) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$f(x) = 1x^3 + 4x$. Find $f'(3)$.$j$ and x.options = $j$[{"key":"a","text":"31"},{"key":"b","text":"27"},{"key":"c","text":"39"},{"key":"d","text":"13"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f′(x) = 3x² $+ 4$.
f′(3) = 31.

Why not the others:
- **B:** (bx)′ = b.
- **C:** That is f(3), not f′.
- **D:** (x³)′ = 3x².

> (xⁿ)′ = nxⁿ⁻¹; slope of tangent = f′(x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 1x^3 - 2x$. Find $f'(-1)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1"},{"key":"b","text":"3"},{"key":"c","text":"−5"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:PD.M2.13.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 13) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$f(x) = 1x^3 - 2x$. Find $f'(-1)$.$j$ and x.options = $j$[{"key":"a","text":"1"},{"key":"b","text":"3"},{"key":"c","text":"−5"},{"key":"d","text":"2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f′(x) = 3x² $- 2$.
f′(−1) = 1.

Why not the others:
- **B:** (bx)′ = b.
- **C:** (x³)′ = 3x².
- **D:** A common slip value — recheck each step.

> (xⁿ)′ = nxⁿ⁻¹; slope of tangent = f′(x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the slope of the tangent to $y = 2x^2 - 5x$ at $x = 3$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1"},{"key":"b","text":"12"},{"key":"c","text":"7"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:PD.M2.13.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 13) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the slope of the tangent to $y = 2x^2 - 5x$ at $x = 3$.$j$ and x.options = $j$[{"key":"a","text":"1"},{"key":"b","text":"12"},{"key":"c","text":"7"},{"key":"d","text":"3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$y′ = 4x $- 5$.
At x = 3: 7.

Why not the others:
- **A:** (x²)′ = 2x.
- **B:** Include (bx)′ = b.
- **D:** That is the y-value.

> (xⁿ)′ = nxⁿ⁻¹; slope of tangent = f′(x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the slope of the tangent to $y = 2x^2 - 3x$ at $x = 3$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"3"},{"key":"b","text":"18"},{"key":"c","text":"12"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:PD.M2.13.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 13) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the slope of the tangent to $y = 2x^2 - 3x$ at $x = 3$.$j$ and x.options = $j$[{"key":"a","text":"3"},{"key":"b","text":"18"},{"key":"c","text":"12"},{"key":"d","text":"9"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$y′ = 4x $- 3$.
At x = 3: 9.

Why not the others:
- **A:** (x²)′ = 2x.
- **B:** A common slip value — recheck each step.
- **C:** Include (bx)′ = b.

> (xⁿ)′ = nxⁿ⁻¹; slope of tangent = f′(x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the slope of the tangent to $y = 1x^2 + 2x$ at $x = -1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−2"},{"key":"b","text":"−1"},{"key":"c","text":"1"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:PD.M2.13.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 13) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the slope of the tangent to $y = 1x^2 + 2x$ at $x = -1$.$j$ and x.options = $j$[{"key":"a","text":"−2"},{"key":"b","text":"−1"},{"key":"c","text":"1"},{"key":"d","text":"0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$y′ = 2x $+ 2$.
At x = −1: 0.

Why not the others:
- **A:** Include (bx)′ = b.
- **B:** That is the y-value.
- **C:** (x²)′ = 2x.

> (xⁿ)′ = nxⁿ⁻¹; slope of tangent = f′(x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 2x^3 + 2x$. Find $f'(-1)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"6"},{"key":"b","text":"16"},{"key":"c","text":"8"},{"key":"d","text":"−4"}]$j$::jsonb, 'engine:PD.M2.13.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 13) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$f(x) = 2x^3 + 2x$. Find $f'(-1)$.$j$ and x.options = $j$[{"key":"a","text":"6"},{"key":"b","text":"16"},{"key":"c","text":"8"},{"key":"d","text":"−4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$f′(x) = 6x² $+ 2$.
f′(−1) = 8.

Why not the others:
- **A:** (bx)′ = b.
- **B:** A common slip value — recheck each step.
- **D:** That is f(−1), not f′.

> (xⁿ)′ = nxⁿ⁻¹; slope of tangent = f′(x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the slope of the tangent to $y = 4x^2 + 5x$ at $x = 1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"26"},{"key":"b","text":"9"},{"key":"c","text":"8"},{"key":"d","text":"13"}]$j$::jsonb, 'engine:PD.M2.13.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 13) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the slope of the tangent to $y = 4x^2 + 5x$ at $x = 1$.$j$ and x.options = $j$[{"key":"a","text":"26"},{"key":"b","text":"9"},{"key":"c","text":"8"},{"key":"d","text":"13"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$y′ = 8x $+ 5$.
At x = 1: 13.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** That is the y-value.
- **C:** Include (bx)′ = b.

> (xⁿ)′ = nxⁿ⁻¹; slope of tangent = f′(x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the slope of the tangent to $y = 3x^2 - 4x$ at $x = -2$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−16"},{"key":"b","text":"20"},{"key":"c","text":"−10"},{"key":"d","text":"−12"}]$j$::jsonb, 'engine:PD.M2.13.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 13) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the slope of the tangent to $y = 3x^2 - 4x$ at $x = -2$.$j$ and x.options = $j$[{"key":"a","text":"−16"},{"key":"b","text":"20"},{"key":"c","text":"−10"},{"key":"d","text":"−12"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$y′ = 6x $- 4$.
At x = −2: −16.

Why not the others:
- **B:** That is the y-value.
- **C:** (x²)′ = 2x.
- **D:** Include (bx)′ = b.

> (xⁿ)′ = nxⁿ⁻¹; slope of tangent = f′(x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 4x^3 + 5x$. Find $f'(1)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"9"},{"key":"b","text":"17"},{"key":"c","text":"12"},{"key":"d","text":"34"}]$j$::jsonb, 'engine:PD.M2.13.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 13) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$f(x) = 4x^3 + 5x$. Find $f'(1)$.$j$ and x.options = $j$[{"key":"a","text":"9"},{"key":"b","text":"17"},{"key":"c","text":"12"},{"key":"d","text":"34"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$f′(x) = 12x² $+ 5$.
f′(1) = 17.

Why not the others:
- **A:** That is f(1), not f′.
- **C:** (bx)′ = b.
- **D:** A common slip value — recheck each step.

> (xⁿ)′ = nxⁿ⁻¹; slope of tangent = f′(x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 1x^3 + 4x$. Find $f'(1)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"14"},{"key":"b","text":"3"},{"key":"c","text":"7"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:PD.M2.13.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 13) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$$f(x) = 1x^3 + 4x$. Find $f'(1)$.$j$ and x.options = $j$[{"key":"a","text":"14"},{"key":"b","text":"3"},{"key":"c","text":"7"},{"key":"d","text":"5"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$f′(x) = 3x² $+ 4$.
f′(1) = 7.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** (bx)′ = b.
- **D:** That is f(1), not f′.

> (xⁿ)′ = nxⁿ⁻¹; slope of tangent = f′(x₀).$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M2.12.q010', pg_temp.tid('csca_math', 2, 12), 'theory', 1, 'csca', 'en', $j${"kind":"theory","id":"PD.M2.12.q010","topic":"M2.12","level":1,"stems":["If $s(t) = 3t^2$ (metres), the instantaneous velocity at t = 2 s is:"],"options":["12 m/s","6 m/s","12 m","3 m/s"],"answer":0,"why_wrong":{"1":"v = s′ = 6t, at t = 2: 12.","2":"That is s(2), not velocity units.","3":"Differentiate."},"explanation":["v = s′(t) = 6t → 12 m/s."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M2.14.t010', pg_temp.tid('csca_math', 2, 14), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"PD.M2.14.t010","topic":"M2.14","level":2,"vars":{"a":{"set":[2,3,4,5]},"b":{"int":[-4,4]}},"constraints":["b != 0"],"variants":[{"stems":["Find the inverse of $f(x) = {a}x {signed(b)}$."],"answer_text":"$f^{-1}(x) = \\dfrac{x {signed(-b)}}{{a}}$","distractors":[{"text":"$f^{-1}(x) = \\dfrac{x {signed(b)}}{{a}}$","why":"Undo + b with − b."},{"text":"$f^{-1}(x) = \\dfrac{1}{{a}x {signed(b)}}$","why":"Inverse ≠ reciprocal."},{"text":"$f^{-1}(x) = {a}x {signed(-b)}$","why":"Undo × {a} by ÷ {a}."}],"solution":["y = {a}x {signed(b)} → x = (y {signed(-b)})/{a}.","Swap: f⁻¹(x) = (x {signed(-b)})/{a}."]}],"concept":["Solve for x, then swap x and y."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the inverse of $f(x) = 2x - 4$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$f^{-1}(x) = \\dfrac{x + 4}{2}$"},{"key":"b","text":"$f^{-1}(x) = 2x + 4$"},{"key":"c","text":"$f^{-1}(x) = \\dfrac{1}{2x - 4}$"},{"key":"d","text":"$f^{-1}(x) = \\dfrac{x - 4}{2}$"}]$j$::jsonb, 'engine:PD.M2.14.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 14) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the inverse of $f(x) = 2x - 4$.$j$ and x.options = $j$[{"key":"a","text":"$f^{-1}(x) = \\dfrac{x + 4}{2}$"},{"key":"b","text":"$f^{-1}(x) = 2x + 4$"},{"key":"c","text":"$f^{-1}(x) = \\dfrac{1}{2x - 4}$"},{"key":"d","text":"$f^{-1}(x) = \\dfrac{x - 4}{2}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$y = 2x $- 4$ → x = (y $+ 4$)/2.
Swap: f⁻¹(x) = (x $+ 4$)/2.

Why not the others:
- **B:** Undo × 2 by ÷ 2.
- **C:** Inverse ≠ reciprocal.
- **D:** Undo + b with − b.

> Solve for x, then swap x and y.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the inverse of $f(x) = 3x + 3$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$f^{-1}(x) = 3x - 3$"},{"key":"b","text":"$f^{-1}(x) = \\dfrac{1}{3x + 3}$"},{"key":"c","text":"$f^{-1}(x) = \\dfrac{x + 3}{3}$"},{"key":"d","text":"$f^{-1}(x) = \\dfrac{x - 3}{3}$"}]$j$::jsonb, 'engine:PD.M2.14.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 14) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the inverse of $f(x) = 3x + 3$.$j$ and x.options = $j$[{"key":"a","text":"$f^{-1}(x) = 3x - 3$"},{"key":"b","text":"$f^{-1}(x) = \\dfrac{1}{3x + 3}$"},{"key":"c","text":"$f^{-1}(x) = \\dfrac{x + 3}{3}$"},{"key":"d","text":"$f^{-1}(x) = \\dfrac{x - 3}{3}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$y = 3x $+ 3$ → x = (y $- 3$)/3.
Swap: f⁻¹(x) = (x $- 3$)/3.

Why not the others:
- **A:** Undo × 3 by ÷ 3.
- **B:** Inverse ≠ reciprocal.
- **C:** Undo + b with − b.

> Solve for x, then swap x and y.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the inverse of $f(x) = 4x + 3$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$f^{-1}(x) = \\dfrac{x + 3}{4}$"},{"key":"b","text":"$f^{-1}(x) = \\dfrac{x - 3}{4}$"},{"key":"c","text":"$f^{-1}(x) = 4x - 3$"},{"key":"d","text":"$f^{-1}(x) = \\dfrac{1}{4x + 3}$"}]$j$::jsonb, 'engine:PD.M2.14.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 14) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the inverse of $f(x) = 4x + 3$.$j$ and x.options = $j$[{"key":"a","text":"$f^{-1}(x) = \\dfrac{x + 3}{4}$"},{"key":"b","text":"$f^{-1}(x) = \\dfrac{x - 3}{4}$"},{"key":"c","text":"$f^{-1}(x) = 4x - 3$"},{"key":"d","text":"$f^{-1}(x) = \\dfrac{1}{4x + 3}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$y = 4x $+ 3$ → x = (y $- 3$)/4.
Swap: f⁻¹(x) = (x $- 3$)/4.

Why not the others:
- **A:** Undo + b with − b.
- **C:** Undo × 4 by ÷ 4.
- **D:** Inverse ≠ reciprocal.

> Solve for x, then swap x and y.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the inverse of $f(x) = 5x + 3$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$f^{-1}(x) = \\dfrac{x + 3}{5}$"},{"key":"b","text":"$f^{-1}(x) = \\dfrac{1}{5x + 3}$"},{"key":"c","text":"$f^{-1}(x) = 5x - 3$"},{"key":"d","text":"$f^{-1}(x) = \\dfrac{x - 3}{5}$"}]$j$::jsonb, 'engine:PD.M2.14.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 14) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the inverse of $f(x) = 5x + 3$.$j$ and x.options = $j$[{"key":"a","text":"$f^{-1}(x) = \\dfrac{x + 3}{5}$"},{"key":"b","text":"$f^{-1}(x) = \\dfrac{1}{5x + 3}$"},{"key":"c","text":"$f^{-1}(x) = 5x - 3$"},{"key":"d","text":"$f^{-1}(x) = \\dfrac{x - 3}{5}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$y = 5x $+ 3$ → x = (y $- 3$)/5.
Swap: f⁻¹(x) = (x $- 3$)/5.

Why not the others:
- **A:** Undo + b with − b.
- **B:** Inverse ≠ reciprocal.
- **C:** Undo × 5 by ÷ 5.

> Solve for x, then swap x and y.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the inverse of $f(x) = 4x - 1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$f^{-1}(x) = \\dfrac{1}{4x - 1}$"},{"key":"b","text":"$f^{-1}(x) = \\dfrac{x + 1}{4}$"},{"key":"c","text":"$f^{-1}(x) = \\dfrac{x - 1}{4}$"},{"key":"d","text":"$f^{-1}(x) = 4x + 1$"}]$j$::jsonb, 'engine:PD.M2.14.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 14) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the inverse of $f(x) = 4x - 1$.$j$ and x.options = $j$[{"key":"a","text":"$f^{-1}(x) = \\dfrac{1}{4x - 1}$"},{"key":"b","text":"$f^{-1}(x) = \\dfrac{x + 1}{4}$"},{"key":"c","text":"$f^{-1}(x) = \\dfrac{x - 1}{4}$"},{"key":"d","text":"$f^{-1}(x) = 4x + 1$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$y = 4x $- 1$ → x = (y $+ 1$)/4.
Swap: f⁻¹(x) = (x $+ 1$)/4.

Why not the others:
- **A:** Inverse ≠ reciprocal.
- **C:** Undo + b with − b.
- **D:** Undo × 4 by ÷ 4.

> Solve for x, then swap x and y.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the inverse of $f(x) = 3x - 3$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$f^{-1}(x) = \\dfrac{1}{3x - 3}$"},{"key":"b","text":"$f^{-1}(x) = 3x + 3$"},{"key":"c","text":"$f^{-1}(x) = \\dfrac{x + 3}{3}$"},{"key":"d","text":"$f^{-1}(x) = \\dfrac{x - 3}{3}$"}]$j$::jsonb, 'engine:PD.M2.14.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 14) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the inverse of $f(x) = 3x - 3$.$j$ and x.options = $j$[{"key":"a","text":"$f^{-1}(x) = \\dfrac{1}{3x - 3}$"},{"key":"b","text":"$f^{-1}(x) = 3x + 3$"},{"key":"c","text":"$f^{-1}(x) = \\dfrac{x + 3}{3}$"},{"key":"d","text":"$f^{-1}(x) = \\dfrac{x - 3}{3}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$y = 3x $- 3$ → x = (y $+ 3$)/3.
Swap: f⁻¹(x) = (x $+ 3$)/3.

Why not the others:
- **A:** Inverse ≠ reciprocal.
- **B:** Undo × 3 by ÷ 3.
- **D:** Undo + b with − b.

> Solve for x, then swap x and y.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the inverse of $f(x) = 4x + 4$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$f^{-1}(x) = 4x - 4$"},{"key":"b","text":"$f^{-1}(x) = \\dfrac{1}{4x + 4}$"},{"key":"c","text":"$f^{-1}(x) = \\dfrac{x + 4}{4}$"},{"key":"d","text":"$f^{-1}(x) = \\dfrac{x - 4}{4}$"}]$j$::jsonb, 'engine:PD.M2.14.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 14) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the inverse of $f(x) = 4x + 4$.$j$ and x.options = $j$[{"key":"a","text":"$f^{-1}(x) = 4x - 4$"},{"key":"b","text":"$f^{-1}(x) = \\dfrac{1}{4x + 4}$"},{"key":"c","text":"$f^{-1}(x) = \\dfrac{x + 4}{4}$"},{"key":"d","text":"$f^{-1}(x) = \\dfrac{x - 4}{4}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$y = 4x $+ 4$ → x = (y $- 4$)/4.
Swap: f⁻¹(x) = (x $- 4$)/4.

Why not the others:
- **A:** Undo × 4 by ÷ 4.
- **B:** Inverse ≠ reciprocal.
- **C:** Undo + b with − b.

> Solve for x, then swap x and y.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the inverse of $f(x) = 2x - 1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$f^{-1}(x) = \\dfrac{1}{2x - 1}$"},{"key":"b","text":"$f^{-1}(x) = \\dfrac{x - 1}{2}$"},{"key":"c","text":"$f^{-1}(x) = \\dfrac{x + 1}{2}$"},{"key":"d","text":"$f^{-1}(x) = 2x + 1$"}]$j$::jsonb, 'engine:PD.M2.14.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 14) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the inverse of $f(x) = 2x - 1$.$j$ and x.options = $j$[{"key":"a","text":"$f^{-1}(x) = \\dfrac{1}{2x - 1}$"},{"key":"b","text":"$f^{-1}(x) = \\dfrac{x - 1}{2}$"},{"key":"c","text":"$f^{-1}(x) = \\dfrac{x + 1}{2}$"},{"key":"d","text":"$f^{-1}(x) = 2x + 1$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$y = 2x $- 1$ → x = (y $+ 1$)/2.
Swap: f⁻¹(x) = (x $+ 1$)/2.

Why not the others:
- **A:** Inverse ≠ reciprocal.
- **B:** Undo + b with − b.
- **D:** Undo × 2 by ÷ 2.

> Solve for x, then swap x and y.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the inverse of $f(x) = 4x - 4$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$f^{-1}(x) = \\dfrac{1}{4x - 4}$"},{"key":"b","text":"$f^{-1}(x) = 4x + 4$"},{"key":"c","text":"$f^{-1}(x) = \\dfrac{x + 4}{4}$"},{"key":"d","text":"$f^{-1}(x) = \\dfrac{x - 4}{4}$"}]$j$::jsonb, 'engine:PD.M2.14.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 14) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the inverse of $f(x) = 4x - 4$.$j$ and x.options = $j$[{"key":"a","text":"$f^{-1}(x) = \\dfrac{1}{4x - 4}$"},{"key":"b","text":"$f^{-1}(x) = 4x + 4$"},{"key":"c","text":"$f^{-1}(x) = \\dfrac{x + 4}{4}$"},{"key":"d","text":"$f^{-1}(x) = \\dfrac{x - 4}{4}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$y = 4x $- 4$ → x = (y $+ 4$)/4.
Swap: f⁻¹(x) = (x $+ 4$)/4.

Why not the others:
- **A:** Inverse ≠ reciprocal.
- **B:** Undo × 4 by ÷ 4.
- **D:** Undo + b with − b.

> Solve for x, then swap x and y.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the inverse of $f(x) = 3x + 2$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$f^{-1}(x) = \\dfrac{x - 2}{3}$"},{"key":"b","text":"$f^{-1}(x) = \\dfrac{x + 2}{3}$"},{"key":"c","text":"$f^{-1}(x) = 3x - 2$"},{"key":"d","text":"$f^{-1}(x) = \\dfrac{1}{3x + 2}$"}]$j$::jsonb, 'engine:PD.M2.14.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 14) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the inverse of $f(x) = 3x + 2$.$j$ and x.options = $j$[{"key":"a","text":"$f^{-1}(x) = \\dfrac{x - 2}{3}$"},{"key":"b","text":"$f^{-1}(x) = \\dfrac{x + 2}{3}$"},{"key":"c","text":"$f^{-1}(x) = 3x - 2$"},{"key":"d","text":"$f^{-1}(x) = \\dfrac{1}{3x + 2}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$y = 3x $+ 2$ → x = (y $- 2$)/3.
Swap: f⁻¹(x) = (x $- 2$)/3.

Why not the others:
- **B:** Undo + b with − b.
- **C:** Undo × 3 by ÷ 3.
- **D:** Inverse ≠ reciprocal.

> Solve for x, then swap x and y.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the inverse of $f(x) = 3x + 1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$f^{-1}(x) = \\dfrac{x + 1}{3}$"},{"key":"b","text":"$f^{-1}(x) = 3x - 1$"},{"key":"c","text":"$f^{-1}(x) = \\dfrac{x - 1}{3}$"},{"key":"d","text":"$f^{-1}(x) = \\dfrac{1}{3x + 1}$"}]$j$::jsonb, 'engine:PD.M2.14.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 14) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the inverse of $f(x) = 3x + 1$.$j$ and x.options = $j$[{"key":"a","text":"$f^{-1}(x) = \\dfrac{x + 1}{3}$"},{"key":"b","text":"$f^{-1}(x) = 3x - 1$"},{"key":"c","text":"$f^{-1}(x) = \\dfrac{x - 1}{3}$"},{"key":"d","text":"$f^{-1}(x) = \\dfrac{1}{3x + 1}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$y = 3x $+ 1$ → x = (y $- 1$)/3.
Swap: f⁻¹(x) = (x $- 1$)/3.

Why not the others:
- **A:** Undo + b with − b.
- **B:** Undo × 3 by ÷ 3.
- **D:** Inverse ≠ reciprocal.

> Solve for x, then swap x and y.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the inverse of $f(x) = 4x - 2$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$f^{-1}(x) = \\dfrac{x - 2}{4}$"},{"key":"b","text":"$f^{-1}(x) = \\dfrac{x + 2}{4}$"},{"key":"c","text":"$f^{-1}(x) = \\dfrac{1}{4x - 2}$"},{"key":"d","text":"$f^{-1}(x) = 4x + 2$"}]$j$::jsonb, 'engine:PD.M2.14.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 14) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the inverse of $f(x) = 4x - 2$.$j$ and x.options = $j$[{"key":"a","text":"$f^{-1}(x) = \\dfrac{x - 2}{4}$"},{"key":"b","text":"$f^{-1}(x) = \\dfrac{x + 2}{4}$"},{"key":"c","text":"$f^{-1}(x) = \\dfrac{1}{4x - 2}$"},{"key":"d","text":"$f^{-1}(x) = 4x + 2$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$y = 4x $- 2$ → x = (y $+ 2$)/4.
Swap: f⁻¹(x) = (x $+ 2$)/4.

Why not the others:
- **A:** Undo + b with − b.
- **C:** Inverse ≠ reciprocal.
- **D:** Undo × 4 by ÷ 4.

> Solve for x, then swap x and y.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M2.14.q010', pg_temp.tid('csca_math', 2, 14), 'theory', 1, 'csca', 'en', $j${"kind":"theory","id":"PD.M2.14.q010","topic":"M2.14","level":1,"stems":["The inverse function of $y = 2^x$ is:"],"options":["$y = \\log_2 x$","$y = x^2$","$y = 2^{-x}$","$y = \\sqrt{x}$"],"answer":0,"why_wrong":{"1":"Squares undo square roots, not exponentials.","2":"That is a reflection in the y-axis.","3":"Not the inverse."},"explanation":["Exponential and log with the same base are inverses."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M3.8.t010', pg_temp.tid('csca_math', 3, 8), 'template', 1, 'csca', 'en', $j${"kind":"template","id":"PD.M3.8.t010","topic":"M3.8","level":1,"vars":{"a":{"int":[-3,3]},"b":{"int":[-3,3]},"c":{"int":[-3,3]},"s":{"set":[1,2]}},"variants":[{"stems":["Find the distance between A({a}, {b}, {c}) and B({=a+s}, {=b+2*s}, {=c+2*s})."],"answer":"3*s","format":"int","distractors":[{"expr":"5*s","why":"√(Δx² + Δy² + Δz²), not the sum."},{"expr":"9*s*s","why":"Take the square root."},{"expr":"sqrt(5)*s","why":"Include Δz too."}],"solution":["d = √({s}² + {=2*s}² + {=2*s}²) = √{=9*s*s}.","= {=3*s}."]}],"concept":["3D distance √(Δx² + Δy² + Δz²)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between A(0, −2, 1) and B(1, 0, 3).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"6"},{"key":"b","text":"5"},{"key":"c","text":"3"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:PD.M3.8.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 8) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between A(0, −2, 1) and B(1, 0, 3).$j$ and x.options = $j$[{"key":"a","text":"6"},{"key":"b","text":"5"},{"key":"c","text":"3"},{"key":"d","text":"9"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$d = √(1² + 2² + 2²) = √9.
= 3.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** √(Δx² + Δy² + Δz²), not the sum.
- **D:** Take the square root.

> 3D distance √(Δx² + Δy² + Δz²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between A(3, −1, −2) and B(4, 1, 0).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"9"},{"key":"b","text":"5"},{"key":"c","text":"6"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:PD.M3.8.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 8) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between A(3, −1, −2) and B(4, 1, 0).$j$ and x.options = $j$[{"key":"a","text":"9"},{"key":"b","text":"5"},{"key":"c","text":"6"},{"key":"d","text":"3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$d = √(1² + 2² + 2²) = √9.
= 3.

Why not the others:
- **A:** Take the square root.
- **B:** √(Δx² + Δy² + Δz²), not the sum.
- **C:** A common slip value — recheck each step.

> 3D distance √(Δx² + Δy² + Δz²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between A(0, −3, 3) and B(1, −1, 5).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"5"},{"key":"b","text":"9"},{"key":"c","text":"3"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:PD.M3.8.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 8) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between A(0, −3, 3) and B(1, −1, 5).$j$ and x.options = $j$[{"key":"a","text":"5"},{"key":"b","text":"9"},{"key":"c","text":"3"},{"key":"d","text":"6"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$d = √(1² + 2² + 2²) = √9.
= 3.

Why not the others:
- **A:** √(Δx² + Δy² + Δz²), not the sum.
- **B:** Take the square root.
- **D:** A common slip value — recheck each step.

> 3D distance √(Δx² + Δy² + Δz²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between A(−3, −1, −2) and B(−2, 1, 0).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"9"},{"key":"b","text":"5"},{"key":"c","text":"6"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:PD.M3.8.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 8) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between A(−3, −1, −2) and B(−2, 1, 0).$j$ and x.options = $j$[{"key":"a","text":"9"},{"key":"b","text":"5"},{"key":"c","text":"6"},{"key":"d","text":"3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$d = √(1² + 2² + 2²) = √9.
= 3.

Why not the others:
- **A:** Take the square root.
- **B:** √(Δx² + Δy² + Δz²), not the sum.
- **C:** A common slip value — recheck each step.

> 3D distance √(Δx² + Δy² + Δz²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between A(−2, 0, −2) and B(−1, 2, 0).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"5"},{"key":"b","text":"9"},{"key":"c","text":"3"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:PD.M3.8.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 8) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between A(−2, 0, −2) and B(−1, 2, 0).$j$ and x.options = $j$[{"key":"a","text":"5"},{"key":"b","text":"9"},{"key":"c","text":"3"},{"key":"d","text":"6"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$d = √(1² + 2² + 2²) = √9.
= 3.

Why not the others:
- **A:** √(Δx² + Δy² + Δz²), not the sum.
- **B:** Take the square root.
- **D:** A common slip value — recheck each step.

> 3D distance √(Δx² + Δy² + Δz²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between A(−2, 2, 2) and B(0, 6, 6).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"36"},{"key":"b","text":"10"},{"key":"c","text":"6"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:PD.M3.8.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 8) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between A(−2, 2, 2) and B(0, 6, 6).$j$ and x.options = $j$[{"key":"a","text":"36"},{"key":"b","text":"10"},{"key":"c","text":"6"},{"key":"d","text":"12"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$d = √(2² + 4² + 4²) = √36.
= 6.

Why not the others:
- **A:** Take the square root.
- **B:** √(Δx² + Δy² + Δz²), not the sum.
- **D:** A common slip value — recheck each step.

> 3D distance √(Δx² + Δy² + Δz²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between A(2, 3, 3) and B(3, 5, 5).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"5"},{"key":"b","text":"3"},{"key":"c","text":"6"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:PD.M3.8.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 8) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between A(2, 3, 3) and B(3, 5, 5).$j$ and x.options = $j$[{"key":"a","text":"5"},{"key":"b","text":"3"},{"key":"c","text":"6"},{"key":"d","text":"9"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$d = √(1² + 2² + 2²) = √9.
= 3.

Why not the others:
- **A:** √(Δx² + Δy² + Δz²), not the sum.
- **C:** A common slip value — recheck each step.
- **D:** Take the square root.

> 3D distance √(Δx² + Δy² + Δz²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between A(−3, 3, 0) and B(−1, 7, 4).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"6"},{"key":"b","text":"12"},{"key":"c","text":"36"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:PD.M3.8.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 8) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between A(−3, 3, 0) and B(−1, 7, 4).$j$ and x.options = $j$[{"key":"a","text":"6"},{"key":"b","text":"12"},{"key":"c","text":"36"},{"key":"d","text":"10"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$d = √(2² + 4² + 4²) = √36.
= 6.

Why not the others:
- **B:** A common slip value — recheck each step.
- **C:** Take the square root.
- **D:** √(Δx² + Δy² + Δz²), not the sum.

> 3D distance √(Δx² + Δy² + Δz²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between A(−2, −3, 1) and B(0, 1, 5).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"10"},{"key":"b","text":"12"},{"key":"c","text":"6"},{"key":"d","text":"36"}]$j$::jsonb, 'engine:PD.M3.8.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 8) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between A(−2, −3, 1) and B(0, 1, 5).$j$ and x.options = $j$[{"key":"a","text":"10"},{"key":"b","text":"12"},{"key":"c","text":"6"},{"key":"d","text":"36"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$d = √(2² + 4² + 4²) = √36.
= 6.

Why not the others:
- **A:** √(Δx² + Δy² + Δz²), not the sum.
- **B:** A common slip value — recheck each step.
- **D:** Take the square root.

> 3D distance √(Δx² + Δy² + Δz²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between A(2, −2, 2) and B(4, 2, 6).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"6"},{"key":"b","text":"10"},{"key":"c","text":"36"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:PD.M3.8.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 8) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between A(2, −2, 2) and B(4, 2, 6).$j$ and x.options = $j$[{"key":"a","text":"6"},{"key":"b","text":"10"},{"key":"c","text":"36"},{"key":"d","text":"12"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$d = √(2² + 4² + 4²) = √36.
= 6.

Why not the others:
- **B:** √(Δx² + Δy² + Δz²), not the sum.
- **C:** Take the square root.
- **D:** A common slip value — recheck each step.

> 3D distance √(Δx² + Δy² + Δz²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between A(1, −1, −3) and B(3, 3, 1).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"36"},{"key":"b","text":"6"},{"key":"c","text":"10"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:PD.M3.8.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 8) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between A(1, −1, −3) and B(3, 3, 1).$j$ and x.options = $j$[{"key":"a","text":"36"},{"key":"b","text":"6"},{"key":"c","text":"10"},{"key":"d","text":"12"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$d = √(2² + 4² + 4²) = √36.
= 6.

Why not the others:
- **A:** Take the square root.
- **C:** √(Δx² + Δy² + Δz²), not the sum.
- **D:** A common slip value — recheck each step.

> 3D distance √(Δx² + Δy² + Δz²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between A(−2, −1, −2) and B(0, 3, 2).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"6"},{"key":"b","text":"12"},{"key":"c","text":"36"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:PD.M3.8.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 8) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between A(−2, −1, −2) and B(0, 3, 2).$j$ and x.options = $j$[{"key":"a","text":"6"},{"key":"b","text":"12"},{"key":"c","text":"36"},{"key":"d","text":"10"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$d = √(2² + 4² + 4²) = √36.
= 6.

Why not the others:
- **B:** A common slip value — recheck each step.
- **C:** Take the square root.
- **D:** √(Δx² + Δy² + Δz²), not the sum.

> 3D distance √(Δx² + Δy² + Δz²).$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M3.9.t010', pg_temp.tid('csca_math', 3, 9), 'template', 1, 'csca', 'en', $j${"kind":"template","id":"PD.M3.9.t010","topic":"M3.9","level":1,"vars":{"r":{"int":[1,5]},"h":{"int":[2,9]}},"variants":[{"stems":["A cylinder has radius {r} and height {h}. Find its volume."],"answer_text":"${=r*r*h}\\pi$","distractors":[{"text":"${=2*r*h}\\pi$","why":"That is the curved surface area."},{"text":"${=r*h}\\pi$","why":"V = πr²h: square r."},{"text":"${=r*r*h/3|frac}\\pi$","why":"That is a cone."}],"solution":["V = πr²h = π × {=r*r} × {h} = {=r*r*h}π."]},{"stems":["A cone has radius {r} and height {h}. Find its volume."],"answer_text":"${=r*r*h/3|frac}\\pi$","distractors":[{"text":"${=r*r*h}\\pi$","why":"Cone = ⅓ × cylinder."},{"text":"${=r*h/3|frac}\\pi$","why":"Square r."},{"text":"${=2*r*r*h/3|frac}\\pi$","why":"⅓, not ⅔."}],"solution":["V = ⅓πr²h = ⅓ × {=r*r} × {h} π.","= {=r*r*h/3|frac}π."]}],"concept":["Cylinder πr²h; cone ⅓πr²h; sphere 4/3πr³."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M4.1.t010', pg_temp.tid('csca_math', 4, 1), 'template', 1, 'csca', 'en', $j${"kind":"template","id":"PD.M4.1.t010","topic":"M4.1","level":1,"vars":{"n":{"int":[4,7]},"k":{"set":[2,3]}},"variants":[{"stems":["In how many ways can {k} of {n} different books be arranged on a shelf?"],"answer":"fact(n)/fact(n-k)","format":"int","distractors":[{"expr":"fact(n)/(fact(k)*fact(n-k))","why":"Order matters on a shelf: use A, not C."},{"expr":"n^k","why":"Books can't repeat."},{"expr":"fact(n)","why":"Only {k} books are placed."}],"solution":["A({n}, {k}) = {n}!/({=n-k})!.","= {=fact(n)/fact(n-k)}."]},{"stems":["In how many ways can {k} people be chosen from {n} for a committee?"],"answer":"fact(n)/(fact(k)*fact(n-k))","format":"int","distractors":[{"expr":"fact(n)/fact(n-k)","why":"A committee has no order: divide by {k}!."},{"expr":"n*k","why":"Use C(n, k)."},{"expr":"fact(k)","why":"C({n}, {k})."}],"solution":["C({n}, {k}) = {n}!/({k}!·{=n-k}!).","= {=fact(n)/(fact(k)*fact(n-k))}."]}],"concept":["Order matters → A(n, k); order doesn't → C(n, k)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In how many ways can 2 of 5 different books be arranged on a shelf?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"20"},{"key":"b","text":"10"},{"key":"c","text":"25"},{"key":"d","text":"120"}]$j$::jsonb, 'engine:PD.M4.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In how many ways can 2 of 5 different books be arranged on a shelf?$j$ and x.options = $j$[{"key":"a","text":"20"},{"key":"b","text":"10"},{"key":"c","text":"25"},{"key":"d","text":"120"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$A(5, 2) = 5!/(3)!.
= 20.

Why not the others:
- **B:** Order matters on a shelf: use A, not C.
- **C:** Books can't repeat.
- **D:** Only 2 books are placed.

> Order matters → A(n, k); order doesn't → C(n, k).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In how many ways can 2 of 4 different books be arranged on a shelf?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"24"},{"key":"b","text":"12"},{"key":"c","text":"16"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:PD.M4.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In how many ways can 2 of 4 different books be arranged on a shelf?$j$ and x.options = $j$[{"key":"a","text":"24"},{"key":"b","text":"12"},{"key":"c","text":"16"},{"key":"d","text":"6"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$A(4, 2) = 4!/(2)!.
= 12.

Why not the others:
- **A:** Only 2 books are placed.
- **C:** Books can't repeat.
- **D:** Order matters on a shelf: use A, not C.

> Order matters → A(n, k); order doesn't → C(n, k).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In how many ways can 3 people be chosen from 7 for a committee?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"21"},{"key":"b","text":"35"},{"key":"c","text":"210"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:PD.M4.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In how many ways can 3 people be chosen from 7 for a committee?$j$ and x.options = $j$[{"key":"a","text":"21"},{"key":"b","text":"35"},{"key":"c","text":"210"},{"key":"d","text":"6"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$C(7, 3) = 7!/(3!·4!).
= 35.

Why not the others:
- **A:** Use C(n, k).
- **C:** A committee has no order: divide by 3!.
- **D:** C(7, 3).

> Order matters → A(n, k); order doesn't → C(n, k).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In how many ways can 3 of 4 different books be arranged on a shelf?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"48"},{"key":"b","text":"4"},{"key":"c","text":"64"},{"key":"d","text":"24"}]$j$::jsonb, 'engine:PD.M4.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In how many ways can 3 of 4 different books be arranged on a shelf?$j$ and x.options = $j$[{"key":"a","text":"48"},{"key":"b","text":"4"},{"key":"c","text":"64"},{"key":"d","text":"24"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$A(4, 3) = 4!/(1)!.
= 24.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** Order matters on a shelf: use A, not C.
- **C:** Books can't repeat.

> Order matters → A(n, k); order doesn't → C(n, k).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In how many ways can 2 people be chosen from 4 for a committee?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"8"},{"key":"b","text":"2"},{"key":"c","text":"12"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:PD.M4.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In how many ways can 2 people be chosen from 4 for a committee?$j$ and x.options = $j$[{"key":"a","text":"8"},{"key":"b","text":"2"},{"key":"c","text":"12"},{"key":"d","text":"6"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$C(4, 2) = 4!/(2!·2!).
= 6.

Why not the others:
- **A:** Use C(n, k).
- **B:** C(4, 2).
- **C:** A committee has no order: divide by 2!.

> Order matters → A(n, k); order doesn't → C(n, k).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In how many ways can 3 people be chosen from 5 for a committee?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"10"},{"key":"b","text":"60"},{"key":"c","text":"15"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:PD.M4.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In how many ways can 3 people be chosen from 5 for a committee?$j$ and x.options = $j$[{"key":"a","text":"10"},{"key":"b","text":"60"},{"key":"c","text":"15"},{"key":"d","text":"6"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$C(5, 3) = 5!/(3!·2!).
= 10.

Why not the others:
- **B:** A committee has no order: divide by 3!.
- **C:** Use C(n, k).
- **D:** C(5, 3).

> Order matters → A(n, k); order doesn't → C(n, k).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In how many ways can 3 of 6 different books be arranged on a shelf?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"20"},{"key":"b","text":"120"},{"key":"c","text":"216"},{"key":"d","text":"720"}]$j$::jsonb, 'engine:PD.M4.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In how many ways can 3 of 6 different books be arranged on a shelf?$j$ and x.options = $j$[{"key":"a","text":"20"},{"key":"b","text":"120"},{"key":"c","text":"216"},{"key":"d","text":"720"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$A(6, 3) = 6!/(3)!.
= 120.

Why not the others:
- **A:** Order matters on a shelf: use A, not C.
- **C:** Books can't repeat.
- **D:** Only 3 books are placed.

> Order matters → A(n, k); order doesn't → C(n, k).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In how many ways can 2 of 6 different books be arranged on a shelf?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"720"},{"key":"b","text":"15"},{"key":"c","text":"30"},{"key":"d","text":"36"}]$j$::jsonb, 'engine:PD.M4.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In how many ways can 2 of 6 different books be arranged on a shelf?$j$ and x.options = $j$[{"key":"a","text":"720"},{"key":"b","text":"15"},{"key":"c","text":"30"},{"key":"d","text":"36"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$A(6, 2) = 6!/(4)!.
= 30.

Why not the others:
- **A:** Only 2 books are placed.
- **B:** Order matters on a shelf: use A, not C.
- **D:** Books can't repeat.

> Order matters → A(n, k); order doesn't → C(n, k).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In how many ways can 3 people be chosen from 4 for a committee?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"24"},{"key":"b","text":"6"},{"key":"c","text":"12"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:PD.M4.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In how many ways can 3 people be chosen from 4 for a committee?$j$ and x.options = $j$[{"key":"a","text":"24"},{"key":"b","text":"6"},{"key":"c","text":"12"},{"key":"d","text":"4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$C(4, 3) = 4!/(3!·1!).
= 4.

Why not the others:
- **A:** A committee has no order: divide by 3!.
- **B:** C(4, 3).
- **C:** Use C(n, k).

> Order matters → A(n, k); order doesn't → C(n, k).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In how many ways can 2 of 7 different books be arranged on a shelf?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"42"},{"key":"b","text":"49"},{"key":"c","text":"21"},{"key":"d","text":"5040"}]$j$::jsonb, 'engine:PD.M4.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In how many ways can 2 of 7 different books be arranged on a shelf?$j$ and x.options = $j$[{"key":"a","text":"42"},{"key":"b","text":"49"},{"key":"c","text":"21"},{"key":"d","text":"5040"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$A(7, 2) = 7!/(5)!.
= 42.

Why not the others:
- **B:** Books can't repeat.
- **C:** Order matters on a shelf: use A, not C.
- **D:** Only 2 books are placed.

> Order matters → A(n, k); order doesn't → C(n, k).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In how many ways can 2 people be chosen from 7 for a committee?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"21"},{"key":"b","text":"42"},{"key":"c","text":"2"},{"key":"d","text":"14"}]$j$::jsonb, 'engine:PD.M4.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In how many ways can 2 people be chosen from 7 for a committee?$j$ and x.options = $j$[{"key":"a","text":"21"},{"key":"b","text":"42"},{"key":"c","text":"2"},{"key":"d","text":"14"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$C(7, 2) = 7!/(2!·5!).
= 21.

Why not the others:
- **B:** A committee has no order: divide by 2!.
- **C:** C(7, 2).
- **D:** Use C(n, k).

> Order matters → A(n, k); order doesn't → C(n, k).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In how many ways can 2 people be chosen from 6 for a committee?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"30"},{"key":"b","text":"12"},{"key":"c","text":"15"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:PD.M4.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In how many ways can 2 people be chosen from 6 for a committee?$j$ and x.options = $j$[{"key":"a","text":"30"},{"key":"b","text":"12"},{"key":"c","text":"15"},{"key":"d","text":"2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$C(6, 2) = 6!/(2!·4!).
= 15.

Why not the others:
- **A:** A committee has no order: divide by 2!.
- **B:** Use C(n, k).
- **D:** C(6, 2).

> Order matters → A(n, k); order doesn't → C(n, k).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In how many ways can 3 people be chosen from 6 for a committee?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"6"},{"key":"b","text":"20"},{"key":"c","text":"18"},{"key":"d","text":"120"}]$j$::jsonb, 'engine:PD.M4.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In how many ways can 3 people be chosen from 6 for a committee?$j$ and x.options = $j$[{"key":"a","text":"6"},{"key":"b","text":"20"},{"key":"c","text":"18"},{"key":"d","text":"120"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$C(6, 3) = 6!/(3!·3!).
= 20.

Why not the others:
- **A:** C(6, 3).
- **C:** Use C(n, k).
- **D:** A committee has no order: divide by 3!.

> Order matters → A(n, k); order doesn't → C(n, k).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In how many ways can 2 people be chosen from 5 for a committee?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"20"},{"key":"b","text":"2"},{"key":"c","text":"10"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:PD.M4.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In how many ways can 2 people be chosen from 5 for a committee?$j$ and x.options = $j$[{"key":"a","text":"20"},{"key":"b","text":"2"},{"key":"c","text":"10"},{"key":"d","text":"5"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$C(5, 2) = 5!/(2!·3!).
= 10.

Why not the others:
- **A:** A committee has no order: divide by 2!.
- **B:** C(5, 2).
- **D:** A common slip value — recheck each step.

> Order matters → A(n, k); order doesn't → C(n, k).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In how many ways can 3 of 7 different books be arranged on a shelf?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"343"},{"key":"b","text":"5040"},{"key":"c","text":"210"},{"key":"d","text":"35"}]$j$::jsonb, 'engine:PD.M4.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In how many ways can 3 of 7 different books be arranged on a shelf?$j$ and x.options = $j$[{"key":"a","text":"343"},{"key":"b","text":"5040"},{"key":"c","text":"210"},{"key":"d","text":"35"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$A(7, 3) = 7!/(4)!.
= 210.

Why not the others:
- **A:** Books can't repeat.
- **B:** Only 3 books are placed.
- **D:** Order matters on a shelf: use A, not C.

> Order matters → A(n, k); order doesn't → C(n, k).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In how many ways can 3 of 5 different books be arranged on a shelf?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"120"},{"key":"b","text":"125"},{"key":"c","text":"10"},{"key":"d","text":"60"}]$j$::jsonb, 'engine:PD.M4.1.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In how many ways can 3 of 5 different books be arranged on a shelf?$j$ and x.options = $j$[{"key":"a","text":"120"},{"key":"b","text":"125"},{"key":"c","text":"10"},{"key":"d","text":"60"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$A(5, 3) = 5!/(2)!.
= 60.

Why not the others:
- **A:** Only 3 books are placed.
- **B:** Books can't repeat.
- **C:** Order matters on a shelf: use A, not C.

> Order matters → A(n, k); order doesn't → C(n, k).$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M4.3.t010', pg_temp.tid('csca_math', 4, 3), 'template', 1, 'csca', 'en', $j${"kind":"template","id":"PD.M4.3.t010","topic":"M4.3","level":1,"contexts":[{"d":"2, 4, 4, 5, 10","m":5,"med":4,"mo":4},{"d":"3, 3, 6, 8, 10","m":6,"med":6,"mo":3},{"d":"1, 2, 2, 7, 8","m":4,"med":2,"mo":2},{"d":"5, 6, 7, 7, 10","m":7,"med":7,"mo":7}],"variants":[{"stems":["Find the mean of the data {d}."],"answer":"m","format":"int","distractors":[{"expr":"med+1","why":"Mean = sum ÷ count."},{"expr":"5*m","why":"That is the sum."},{"expr":"m+2","why":"Sum = {=5*m}, ÷ 5."}],"solution":["Sum = {=5*m}.","Mean = {=5*m}/5 = {m}."]},{"stems":["Find the median of the data {d}."],"answer":"med","format":"int","distractors":[{"expr":"med+1","why":"Middle (3rd) value of 5 sorted values."},{"expr":"med+3","why":"Median is the middle value."},{"expr":"med-1","why":"Read the 3rd value."}],"solution":["Sorted: {d}.","Middle value: {med}."]}],"concept":["Mean = Σx/n; median = middle value; mode = most frequent."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('PD.M4.4.p010', pg_temp.tid('csca_math', 4, 4), 'statement_pool', 2, 'csca', 'en', $j${"kind":"statement_pool","id":"PD.M4.4.p010","topic":"M4.4","level":2,"stems":{"pick_true":["For X ~ N(μ, σ²), which statement is correct?"],"pick_false":["For X ~ N(μ, σ²), which statement is NOT correct?"]},"true":[{"text":"The curve is symmetric about x = μ.","why":"Bell-shaped."},{"text":"P(X < μ) = 0.5.","why":"Symmetry."},{"text":"A larger σ gives a flatter, wider curve.","why":"More spread."},{"text":"About 68% of values lie within μ ± σ.","why":"Rule of thumb."}],"false":[{"text":"A larger σ gives a taller, narrower curve.","why":"Smaller σ does."},{"text":"P(X = μ) = 0.5.","why":"A single value has probability 0."},{"text":"The curve is symmetric about x = σ.","why":"About x = μ."},{"text":"About 95% lie within μ ± σ.","why":"That is μ ± 2σ."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For X ~ N(μ, σ²), which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A larger σ gives a taller, narrower curve."},{"key":"b","text":"The curve is symmetric about x = σ."},{"key":"c","text":"P(X = μ) = 0.5."},{"key":"d","text":"P(X < μ) = 0.5."}]$j$::jsonb, 'engine:PD.M4.4.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For X ~ N(μ, σ²), which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"A larger σ gives a taller, narrower curve."},{"key":"b","text":"The curve is symmetric about x = σ."},{"key":"c","text":"P(X = μ) = 0.5."},{"key":"d","text":"P(X < μ) = 0.5."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Symmetry.

Why not the others:
- **A:** False: Smaller σ does.
- **B:** False: About x = μ.
- **C:** False: A single value has probability 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For X ~ N(μ, σ²), which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A larger σ gives a flatter, wider curve."},{"key":"b","text":"The curve is symmetric about x = μ."},{"key":"c","text":"A larger σ gives a taller, narrower curve."},{"key":"d","text":"P(X < μ) = 0.5."}]$j$::jsonb, 'engine:PD.M4.4.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For X ~ N(μ, σ²), which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"A larger σ gives a flatter, wider curve."},{"key":"b","text":"The curve is symmetric about x = μ."},{"key":"c","text":"A larger σ gives a taller, narrower curve."},{"key":"d","text":"P(X < μ) = 0.5."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Smaller σ does.

Why not the others:
- **A:** True: More spread.
- **B:** True: Bell-shaped.
- **D:** True: Symmetry.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For X ~ N(μ, σ²), which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"P(X < μ) = 0.5."},{"key":"b","text":"The curve is symmetric about x = μ."},{"key":"c","text":"About 68% of values lie within μ ± σ."},{"key":"d","text":"P(X = μ) = 0.5."}]$j$::jsonb, 'engine:PD.M4.4.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For X ~ N(μ, σ²), which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"P(X < μ) = 0.5."},{"key":"b","text":"The curve is symmetric about x = μ."},{"key":"c","text":"About 68% of values lie within μ ± σ."},{"key":"d","text":"P(X = μ) = 0.5."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: A single value has probability 0.

Why not the others:
- **A:** True: Symmetry.
- **B:** True: Bell-shaped.
- **C:** True: Rule of thumb.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For X ~ N(μ, σ²), which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A larger σ gives a taller, narrower curve."},{"key":"b","text":"About 68% of values lie within μ ± σ."},{"key":"c","text":"The curve is symmetric about x = σ."},{"key":"d","text":"P(X = μ) = 0.5."}]$j$::jsonb, 'engine:PD.M4.4.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For X ~ N(μ, σ²), which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"A larger σ gives a taller, narrower curve."},{"key":"b","text":"About 68% of values lie within μ ± σ."},{"key":"c","text":"The curve is symmetric about x = σ."},{"key":"d","text":"P(X = μ) = 0.5."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Rule of thumb.

Why not the others:
- **A:** False: Smaller σ does.
- **C:** False: About x = μ.
- **D:** False: A single value has probability 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For X ~ N(μ, σ²), which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"About 68% of values lie within μ ± σ."},{"key":"b","text":"The curve is symmetric about x = σ."},{"key":"c","text":"A larger σ gives a taller, narrower curve."},{"key":"d","text":"About 95% lie within μ ± σ."}]$j$::jsonb, 'engine:PD.M4.4.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For X ~ N(μ, σ²), which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"About 68% of values lie within μ ± σ."},{"key":"b","text":"The curve is symmetric about x = σ."},{"key":"c","text":"A larger σ gives a taller, narrower curve."},{"key":"d","text":"About 95% lie within μ ± σ."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Rule of thumb.

Why not the others:
- **B:** False: About x = μ.
- **C:** False: Smaller σ does.
- **D:** False: That is μ ± 2σ.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For X ~ N(μ, σ²), which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"P(X = μ) = 0.5."},{"key":"b","text":"About 95% lie within μ ± σ."},{"key":"c","text":"P(X < μ) = 0.5."},{"key":"d","text":"The curve is symmetric about x = σ."}]$j$::jsonb, 'engine:PD.M4.4.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For X ~ N(μ, σ²), which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"P(X = μ) = 0.5."},{"key":"b","text":"About 95% lie within μ ± σ."},{"key":"c","text":"P(X < μ) = 0.5."},{"key":"d","text":"The curve is symmetric about x = σ."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Symmetry.

Why not the others:
- **A:** False: A single value has probability 0.
- **B:** False: That is μ ± 2σ.
- **D:** False: About x = μ.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For X ~ N(μ, σ²), which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"About 95% lie within μ ± σ."},{"key":"b","text":"A larger σ gives a flatter, wider curve."},{"key":"c","text":"The curve is symmetric about x = σ."},{"key":"d","text":"A larger σ gives a taller, narrower curve."}]$j$::jsonb, 'engine:PD.M4.4.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For X ~ N(μ, σ²), which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"About 95% lie within μ ± σ."},{"key":"b","text":"A larger σ gives a flatter, wider curve."},{"key":"c","text":"The curve is symmetric about x = σ."},{"key":"d","text":"A larger σ gives a taller, narrower curve."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: More spread.

Why not the others:
- **A:** False: That is μ ± 2σ.
- **C:** False: About x = μ.
- **D:** False: Smaller σ does.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For X ~ N(μ, σ²), which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"P(X < μ) = 0.5."},{"key":"b","text":"About 68% of values lie within μ ± σ."},{"key":"c","text":"A larger σ gives a flatter, wider curve."},{"key":"d","text":"P(X = μ) = 0.5."}]$j$::jsonb, 'engine:PD.M4.4.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For X ~ N(μ, σ²), which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"P(X < μ) = 0.5."},{"key":"b","text":"About 68% of values lie within μ ± σ."},{"key":"c","text":"A larger σ gives a flatter, wider curve."},{"key":"d","text":"P(X = μ) = 0.5."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: A single value has probability 0.

Why not the others:
- **A:** True: Symmetry.
- **B:** True: Rule of thumb.
- **C:** True: More spread.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For X ~ N(μ, σ²), which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"P(X < μ) = 0.5."},{"key":"b","text":"A larger σ gives a flatter, wider curve."},{"key":"c","text":"A larger σ gives a taller, narrower curve."},{"key":"d","text":"About 68% of values lie within μ ± σ."}]$j$::jsonb, 'engine:PD.M4.4.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For X ~ N(μ, σ²), which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"P(X < μ) = 0.5."},{"key":"b","text":"A larger σ gives a flatter, wider curve."},{"key":"c","text":"A larger σ gives a taller, narrower curve."},{"key":"d","text":"About 68% of values lie within μ ± σ."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Smaller σ does.

Why not the others:
- **A:** True: Symmetry.
- **B:** True: More spread.
- **D:** True: Rule of thumb.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For X ~ N(μ, σ²), which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"The curve is symmetric about x = μ."},{"key":"b","text":"A larger σ gives a flatter, wider curve."},{"key":"c","text":"The curve is symmetric about x = σ."},{"key":"d","text":"About 68% of values lie within μ ± σ."}]$j$::jsonb, 'engine:PD.M4.4.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For X ~ N(μ, σ²), which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"The curve is symmetric about x = μ."},{"key":"b","text":"A larger σ gives a flatter, wider curve."},{"key":"c","text":"The curve is symmetric about x = σ."},{"key":"d","text":"About 68% of values lie within μ ± σ."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: About x = μ.

Why not the others:
- **A:** True: Bell-shaped.
- **B:** True: More spread.
- **D:** True: Rule of thumb.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For X ~ N(μ, σ²), which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A larger σ gives a taller, narrower curve."},{"key":"b","text":"The curve is symmetric about x = σ."},{"key":"c","text":"A larger σ gives a flatter, wider curve."},{"key":"d","text":"P(X = μ) = 0.5."}]$j$::jsonb, 'engine:PD.M4.4.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For X ~ N(μ, σ²), which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"A larger σ gives a taller, narrower curve."},{"key":"b","text":"The curve is symmetric about x = σ."},{"key":"c","text":"A larger σ gives a flatter, wider curve."},{"key":"d","text":"P(X = μ) = 0.5."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: More spread.

Why not the others:
- **A:** False: Smaller σ does.
- **B:** False: About x = μ.
- **D:** False: A single value has probability 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For X ~ N(μ, σ²), which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"About 95% lie within μ ± σ."},{"key":"b","text":"The curve is symmetric about x = σ."},{"key":"c","text":"P(X = μ) = 0.5."},{"key":"d","text":"The curve is symmetric about x = μ."}]$j$::jsonb, 'engine:PD.M4.4.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For X ~ N(μ, σ²), which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"About 95% lie within μ ± σ."},{"key":"b","text":"The curve is symmetric about x = σ."},{"key":"c","text":"P(X = μ) = 0.5."},{"key":"d","text":"The curve is symmetric about x = μ."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Bell-shaped.

Why not the others:
- **A:** False: That is μ ± 2σ.
- **B:** False: About x = μ.
- **C:** False: A single value has probability 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For X ~ N(μ, σ²), which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A larger σ gives a taller, narrower curve."},{"key":"b","text":"P(X = μ) = 0.5."},{"key":"c","text":"About 95% lie within μ ± σ."},{"key":"d","text":"P(X < μ) = 0.5."}]$j$::jsonb, 'engine:PD.M4.4.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For X ~ N(μ, σ²), which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"A larger σ gives a taller, narrower curve."},{"key":"b","text":"P(X = μ) = 0.5."},{"key":"c","text":"About 95% lie within μ ± σ."},{"key":"d","text":"P(X < μ) = 0.5."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Symmetry.

Why not the others:
- **A:** False: Smaller σ does.
- **B:** False: A single value has probability 0.
- **C:** False: That is μ ± 2σ.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For X ~ N(μ, σ²), which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A larger σ gives a taller, narrower curve."},{"key":"b","text":"P(X < μ) = 0.5."},{"key":"c","text":"The curve is symmetric about x = σ."},{"key":"d","text":"About 95% lie within μ ± σ."}]$j$::jsonb, 'engine:PD.M4.4.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For X ~ N(μ, σ²), which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"A larger σ gives a taller, narrower curve."},{"key":"b","text":"P(X < μ) = 0.5."},{"key":"c","text":"The curve is symmetric about x = σ."},{"key":"d","text":"About 95% lie within μ ± σ."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Symmetry.

Why not the others:
- **A:** False: Smaller σ does.
- **C:** False: About x = μ.
- **D:** False: That is μ ± 2σ.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For X ~ N(μ, σ²), which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"The curve is symmetric about x = μ."},{"key":"b","text":"About 68% of values lie within μ ± σ."},{"key":"c","text":"P(X = μ) = 0.5."},{"key":"d","text":"A larger σ gives a flatter, wider curve."}]$j$::jsonb, 'engine:PD.M4.4.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For X ~ N(μ, σ²), which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"The curve is symmetric about x = μ."},{"key":"b","text":"About 68% of values lie within μ ± σ."},{"key":"c","text":"P(X = μ) = 0.5."},{"key":"d","text":"A larger σ gives a flatter, wider curve."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: A single value has probability 0.

Why not the others:
- **A:** True: Bell-shaped.
- **B:** True: Rule of thumb.
- **D:** True: More spread.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For X ~ N(μ, σ²), which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A larger σ gives a taller, narrower curve."},{"key":"b","text":"The curve is symmetric about x = μ."},{"key":"c","text":"About 68% of values lie within μ ± σ."},{"key":"d","text":"A larger σ gives a flatter, wider curve."}]$j$::jsonb, 'engine:PD.M4.4.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For X ~ N(μ, σ²), which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"A larger σ gives a taller, narrower curve."},{"key":"b","text":"The curve is symmetric about x = μ."},{"key":"c","text":"About 68% of values lie within μ ± σ."},{"key":"d","text":"A larger σ gives a flatter, wider curve."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Smaller σ does.

Why not the others:
- **B:** True: Bell-shaped.
- **C:** True: Rule of thumb.
- **D:** True: More spread.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For X ~ N(μ, σ²), which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A larger σ gives a taller, narrower curve."},{"key":"b","text":"The curve is symmetric about x = μ."},{"key":"c","text":"P(X < μ) = 0.5."},{"key":"d","text":"About 68% of values lie within μ ± σ."}]$j$::jsonb, 'engine:PD.M4.4.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For X ~ N(μ, σ²), which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"A larger σ gives a taller, narrower curve."},{"key":"b","text":"The curve is symmetric about x = μ."},{"key":"c","text":"P(X < μ) = 0.5."},{"key":"d","text":"About 68% of values lie within μ ± σ."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Smaller σ does.

Why not the others:
- **B:** True: Bell-shaped.
- **C:** True: Symmetry.
- **D:** True: Rule of thumb.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For X ~ N(μ, σ²), which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"About 95% lie within μ ± σ."},{"key":"b","text":"A larger σ gives a flatter, wider curve."},{"key":"c","text":"P(X = μ) = 0.5."},{"key":"d","text":"A larger σ gives a taller, narrower curve."}]$j$::jsonb, 'engine:PD.M4.4.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For X ~ N(μ, σ²), which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"About 95% lie within μ ± σ."},{"key":"b","text":"A larger σ gives a flatter, wider curve."},{"key":"c","text":"P(X = μ) = 0.5."},{"key":"d","text":"A larger σ gives a taller, narrower curve."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: More spread.

Why not the others:
- **A:** False: That is μ ± 2σ.
- **C:** False: A single value has probability 0.
- **D:** False: Smaller σ does.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For X ~ N(μ, σ²), which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A larger σ gives a flatter, wider curve."},{"key":"b","text":"P(X = μ) = 0.5."},{"key":"c","text":"The curve is symmetric about x = σ."},{"key":"d","text":"About 95% lie within μ ± σ."}]$j$::jsonb, 'engine:PD.M4.4.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For X ~ N(μ, σ²), which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"A larger σ gives a flatter, wider curve."},{"key":"b","text":"P(X = μ) = 0.5."},{"key":"c","text":"The curve is symmetric about x = σ."},{"key":"d","text":"About 95% lie within μ ± σ."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: More spread.

Why not the others:
- **B:** False: A single value has probability 0.
- **C:** False: About x = μ.
- **D:** False: That is μ ± 2σ.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For X ~ N(μ, σ²), which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"P(X < μ) = 0.5."},{"key":"b","text":"A larger σ gives a flatter, wider curve."},{"key":"c","text":"The curve is symmetric about x = μ."},{"key":"d","text":"The curve is symmetric about x = σ."}]$j$::jsonb, 'engine:PD.M4.4.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For X ~ N(μ, σ²), which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"P(X < μ) = 0.5."},{"key":"b","text":"A larger σ gives a flatter, wider curve."},{"key":"c","text":"The curve is symmetric about x = μ."},{"key":"d","text":"The curve is symmetric about x = σ."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: About x = μ.

Why not the others:
- **A:** True: Symmetry.
- **B:** True: More spread.
- **C:** True: Bell-shaped.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For X ~ N(μ, σ²), which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"About 68% of values lie within μ ± σ."},{"key":"b","text":"P(X < μ) = 0.5."},{"key":"c","text":"About 95% lie within μ ± σ."},{"key":"d","text":"A larger σ gives a flatter, wider curve."}]$j$::jsonb, 'engine:PD.M4.4.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For X ~ N(μ, σ²), which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"About 68% of values lie within μ ± σ."},{"key":"b","text":"P(X < μ) = 0.5."},{"key":"c","text":"About 95% lie within μ ± σ."},{"key":"d","text":"A larger σ gives a flatter, wider curve."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: That is μ ± 2σ.

Why not the others:
- **A:** True: Rule of thumb.
- **B:** True: Symmetry.
- **D:** True: More spread.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For X ~ N(μ, σ²), which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"The curve is symmetric about x = μ."},{"key":"b","text":"P(X < μ) = 0.5."},{"key":"c","text":"About 95% lie within μ ± σ."},{"key":"d","text":"About 68% of values lie within μ ± σ."}]$j$::jsonb, 'engine:PD.M4.4.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For X ~ N(μ, σ²), which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"The curve is symmetric about x = μ."},{"key":"b","text":"P(X < μ) = 0.5."},{"key":"c","text":"About 95% lie within μ ± σ."},{"key":"d","text":"About 68% of values lie within μ ± σ."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: That is μ ± 2σ.

Why not the others:
- **A:** True: Bell-shaped.
- **B:** True: Symmetry.
- **D:** True: Rule of thumb.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For X ~ N(μ, σ²), which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"About 95% lie within μ ± σ."},{"key":"b","text":"The curve is symmetric about x = μ."},{"key":"c","text":"A larger σ gives a flatter, wider curve."},{"key":"d","text":"About 68% of values lie within μ ± σ."}]$j$::jsonb, 'engine:PD.M4.4.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For X ~ N(μ, σ²), which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"About 95% lie within μ ± σ."},{"key":"b","text":"The curve is symmetric about x = μ."},{"key":"c","text":"A larger σ gives a flatter, wider curve."},{"key":"d","text":"About 68% of values lie within μ ± σ."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: That is μ ± 2σ.

Why not the others:
- **B:** True: Bell-shaped.
- **C:** True: More spread.
- **D:** True: Rule of thumb.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For X ~ N(μ, σ²), which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"P(X = μ) = 0.5."},{"key":"b","text":"About 68% of values lie within μ ± σ."},{"key":"c","text":"About 95% lie within μ ± σ."},{"key":"d","text":"The curve is symmetric about x = σ."}]$j$::jsonb, 'engine:PD.M4.4.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For X ~ N(μ, σ²), which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"P(X = μ) = 0.5."},{"key":"b","text":"About 68% of values lie within μ ± σ."},{"key":"c","text":"About 95% lie within μ ± σ."},{"key":"d","text":"The curve is symmetric about x = σ."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Rule of thumb.

Why not the others:
- **A:** False: A single value has probability 0.
- **C:** False: That is μ ± 2σ.
- **D:** False: About x = μ.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For X ~ N(μ, σ²), which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"The curve is symmetric about x = μ."},{"key":"b","text":"P(X = μ) = 0.5."},{"key":"c","text":"A larger σ gives a flatter, wider curve."},{"key":"d","text":"P(X < μ) = 0.5."}]$j$::jsonb, 'engine:PD.M4.4.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For X ~ N(μ, σ²), which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"The curve is symmetric about x = μ."},{"key":"b","text":"P(X = μ) = 0.5."},{"key":"c","text":"A larger σ gives a flatter, wider curve."},{"key":"d","text":"P(X < μ) = 0.5."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: A single value has probability 0.

Why not the others:
- **A:** True: Bell-shaped.
- **C:** True: More spread.
- **D:** True: Symmetry.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For X ~ N(μ, σ²), which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A larger σ gives a taller, narrower curve."},{"key":"b","text":"The curve is symmetric about x = μ."},{"key":"c","text":"P(X = μ) = 0.5."},{"key":"d","text":"The curve is symmetric about x = σ."}]$j$::jsonb, 'engine:PD.M4.4.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For X ~ N(μ, σ²), which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"A larger σ gives a taller, narrower curve."},{"key":"b","text":"The curve is symmetric about x = μ."},{"key":"c","text":"P(X = μ) = 0.5."},{"key":"d","text":"The curve is symmetric about x = σ."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Bell-shaped.

Why not the others:
- **A:** False: Smaller σ does.
- **C:** False: A single value has probability 0.
- **D:** False: About x = μ.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For X ~ N(μ, σ²), which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A larger σ gives a taller, narrower curve."},{"key":"b","text":"About 68% of values lie within μ ± σ."},{"key":"c","text":"About 95% lie within μ ± σ."},{"key":"d","text":"P(X = μ) = 0.5."}]$j$::jsonb, 'engine:PD.M4.4.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For X ~ N(μ, σ²), which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"A larger σ gives a taller, narrower curve."},{"key":"b","text":"About 68% of values lie within μ ± σ."},{"key":"c","text":"About 95% lie within μ ± σ."},{"key":"d","text":"P(X = μ) = 0.5."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Rule of thumb.

Why not the others:
- **A:** False: Smaller σ does.
- **C:** False: That is μ ± 2σ.
- **D:** False: A single value has probability 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For X ~ N(μ, σ²), which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A larger σ gives a taller, narrower curve."},{"key":"b","text":"About 95% lie within μ ± σ."},{"key":"c","text":"The curve is symmetric about x = μ."},{"key":"d","text":"P(X = μ) = 0.5."}]$j$::jsonb, 'engine:PD.M4.4.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For X ~ N(μ, σ²), which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"A larger σ gives a taller, narrower curve."},{"key":"b","text":"About 95% lie within μ ± σ."},{"key":"c","text":"The curve is symmetric about x = μ."},{"key":"d","text":"P(X = μ) = 0.5."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Bell-shaped.

Why not the others:
- **A:** False: Smaller σ does.
- **B:** False: That is μ ± 2σ.
- **D:** False: A single value has probability 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For X ~ N(μ, σ²), which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"The curve is symmetric about x = σ."},{"key":"b","text":"P(X < μ) = 0.5."},{"key":"c","text":"About 68% of values lie within μ ± σ."},{"key":"d","text":"A larger σ gives a flatter, wider curve."}]$j$::jsonb, 'engine:PD.M4.4.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For X ~ N(μ, σ²), which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"The curve is symmetric about x = σ."},{"key":"b","text":"P(X < μ) = 0.5."},{"key":"c","text":"About 68% of values lie within μ ± σ."},{"key":"d","text":"A larger σ gives a flatter, wider curve."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: About x = μ.

Why not the others:
- **B:** True: Symmetry.
- **C:** True: Rule of thumb.
- **D:** True: More spread.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For X ~ N(μ, σ²), which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A larger σ gives a taller, narrower curve."},{"key":"b","text":"About 95% lie within μ ± σ."},{"key":"c","text":"The curve is symmetric about x = μ."},{"key":"d","text":"The curve is symmetric about x = σ."}]$j$::jsonb, 'engine:PD.M4.4.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For X ~ N(μ, σ²), which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"A larger σ gives a taller, narrower curve."},{"key":"b","text":"About 95% lie within μ ± σ."},{"key":"c","text":"The curve is symmetric about x = μ."},{"key":"d","text":"The curve is symmetric about x = σ."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Bell-shaped.

Why not the others:
- **A:** False: Smaller σ does.
- **B:** False: That is μ ± 2σ.
- **D:** False: About x = μ.$j$ from q;
