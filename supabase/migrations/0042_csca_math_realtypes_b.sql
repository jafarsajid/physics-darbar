-- CSCA Maths batch 4 (real-exam types): bank snapshots (part B).
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between A(3, 3) and B(8, −9).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"17"},{"key":"b","text":"169"},{"key":"c","text":"13"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:PD.M3.1.t021', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between A(3, 3) and B(8, −9).$j$ and x.options = $j$[{"key":"a","text":"17"},{"key":"b","text":"169"},{"key":"c","text":"13"},{"key":"d","text":"7"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Δx = 5, Δy = −12.
d = √(5² + 12²) = 13.

Why not the others:
- **A:** Distance = √(Δx² + Δy²), not Δx + Δy.
- **B:** Take the square root.
- **D:** Use Pythagoras.

> |AB| = √((x₂−x₁)² + (y₂−y₁)²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between A(4, −1) and B(10, −9).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"14"},{"key":"b","text":"10"},{"key":"c","text":"2"},{"key":"d","text":"100"}]$j$::jsonb, 'engine:PD.M3.1.t021', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between A(4, −1) and B(10, −9).$j$ and x.options = $j$[{"key":"a","text":"14"},{"key":"b","text":"10"},{"key":"c","text":"2"},{"key":"d","text":"100"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Δx = 6, Δy = −8.
d = √(6² + 8²) = 10.

Why not the others:
- **A:** Distance = √(Δx² + Δy²), not Δx + Δy.
- **C:** Use Pythagoras.
- **D:** Take the square root.

> |AB| = √((x₂−x₁)² + (y₂−y₁)²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between A(−1, −2) and B(4, −14).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"7"},{"key":"b","text":"169"},{"key":"c","text":"17"},{"key":"d","text":"13"}]$j$::jsonb, 'engine:PD.M3.1.t021', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between A(−1, −2) and B(4, −14).$j$ and x.options = $j$[{"key":"a","text":"7"},{"key":"b","text":"169"},{"key":"c","text":"17"},{"key":"d","text":"13"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Δx = 5, Δy = −12.
d = √(5² + 12²) = 13.

Why not the others:
- **A:** Use Pythagoras.
- **B:** Take the square root.
- **C:** Distance = √(Δx² + Δy²), not Δx + Δy.

> |AB| = √((x₂−x₁)² + (y₂−y₁)²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between A(−1, 0) and B(2, −4).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1"},{"key":"b","text":"25"},{"key":"c","text":"5"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:PD.M3.1.t021', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between A(−1, 0) and B(2, −4).$j$ and x.options = $j$[{"key":"a","text":"1"},{"key":"b","text":"25"},{"key":"c","text":"5"},{"key":"d","text":"7"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Δx = 3, Δy = −4.
d = √(3² + 4²) = 5.

Why not the others:
- **A:** Use Pythagoras.
- **B:** Take the square root.
- **D:** Distance = √(Δx² + Δy²), not Δx + Δy.

> |AB| = √((x₂−x₁)² + (y₂−y₁)²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between A(2, −3) and B(7, −15).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"7"},{"key":"b","text":"13"},{"key":"c","text":"169"},{"key":"d","text":"17"}]$j$::jsonb, 'engine:PD.M3.1.t021', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between A(2, −3) and B(7, −15).$j$ and x.options = $j$[{"key":"a","text":"7"},{"key":"b","text":"13"},{"key":"c","text":"169"},{"key":"d","text":"17"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Δx = 5, Δy = −12.
d = √(5² + 12²) = 13.

Why not the others:
- **A:** Use Pythagoras.
- **C:** Take the square root.
- **D:** Distance = √(Δx² + Δy²), not Δx + Δy.

> |AB| = √((x₂−x₁)² + (y₂−y₁)²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between A(0, 0) and B(10, −24).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"676"},{"key":"b","text":"26"},{"key":"c","text":"14"},{"key":"d","text":"34"}]$j$::jsonb, 'engine:PD.M3.1.t021', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between A(0, 0) and B(10, −24).$j$ and x.options = $j$[{"key":"a","text":"676"},{"key":"b","text":"26"},{"key":"c","text":"14"},{"key":"d","text":"34"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Δx = 10, Δy = −24.
d = √(10² + 24²) = 26.

Why not the others:
- **A:** Take the square root.
- **C:** Use Pythagoras.
- **D:** Distance = √(Δx² + Δy²), not Δx + Δy.

> |AB| = √((x₂−x₁)² + (y₂−y₁)²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between A(−1, −4) and B(5, −12).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"100"},{"key":"b","text":"14"},{"key":"c","text":"10"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:PD.M3.1.t021', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between A(−1, −4) and B(5, −12).$j$ and x.options = $j$[{"key":"a","text":"100"},{"key":"b","text":"14"},{"key":"c","text":"10"},{"key":"d","text":"2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Δx = 6, Δy = −8.
d = √(6² + 8²) = 10.

Why not the others:
- **A:** Take the square root.
- **B:** Distance = √(Δx² + Δy²), not Δx + Δy.
- **D:** Use Pythagoras.

> |AB| = √((x₂−x₁)² + (y₂−y₁)²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between A(−3, 4) and B(3, −4).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2"},{"key":"b","text":"100"},{"key":"c","text":"10"},{"key":"d","text":"14"}]$j$::jsonb, 'engine:PD.M3.1.t021', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between A(−3, 4) and B(3, −4).$j$ and x.options = $j$[{"key":"a","text":"2"},{"key":"b","text":"100"},{"key":"c","text":"10"},{"key":"d","text":"14"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Δx = 6, Δy = −8.
d = √(6² + 8²) = 10.

Why not the others:
- **A:** Use Pythagoras.
- **B:** Take the square root.
- **D:** Distance = √(Δx² + Δy²), not Δx + Δy.

> |AB| = √((x₂−x₁)² + (y₂−y₁)²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between A(−3, 2) and B(0, −2).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"7"},{"key":"b","text":"5"},{"key":"c","text":"1"},{"key":"d","text":"25"}]$j$::jsonb, 'engine:PD.M3.1.t021', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between A(−3, 2) and B(0, −2).$j$ and x.options = $j$[{"key":"a","text":"7"},{"key":"b","text":"5"},{"key":"c","text":"1"},{"key":"d","text":"25"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Δx = 3, Δy = −4.
d = √(3² + 4²) = 5.

Why not the others:
- **A:** Distance = √(Δx² + Δy²), not Δx + Δy.
- **C:** Use Pythagoras.
- **D:** Take the square root.

> |AB| = √((x₂−x₁)² + (y₂−y₁)²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between A(4, 1) and B(10, −7).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"100"},{"key":"b","text":"2"},{"key":"c","text":"14"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:PD.M3.1.t021', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between A(4, 1) and B(10, −7).$j$ and x.options = $j$[{"key":"a","text":"100"},{"key":"b","text":"2"},{"key":"c","text":"14"},{"key":"d","text":"10"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Δx = 6, Δy = −8.
d = √(6² + 8²) = 10.

Why not the others:
- **A:** Take the square root.
- **B:** Use Pythagoras.
- **C:** Distance = √(Δx² + Δy²), not Δx + Δy.

> |AB| = √((x₂−x₁)² + (y₂−y₁)²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between A(3, 0) and B(6, −4).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"7"},{"key":"b","text":"5"},{"key":"c","text":"1"},{"key":"d","text":"25"}]$j$::jsonb, 'engine:PD.M3.1.t021', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between A(3, 0) and B(6, −4).$j$ and x.options = $j$[{"key":"a","text":"7"},{"key":"b","text":"5"},{"key":"c","text":"1"},{"key":"d","text":"25"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Δx = 3, Δy = −4.
d = √(3² + 4²) = 5.

Why not the others:
- **A:** Distance = √(Δx² + Δy²), not Δx + Δy.
- **C:** Use Pythagoras.
- **D:** Take the square root.

> |AB| = √((x₂−x₁)² + (y₂−y₁)²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between A(−1, 2) and B(2, −2).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"25"},{"key":"b","text":"7"},{"key":"c","text":"5"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:PD.M3.1.t021', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the distance between A(−1, 2) and B(2, −2).$j$ and x.options = $j$[{"key":"a","text":"25"},{"key":"b","text":"7"},{"key":"c","text":"5"},{"key":"d","text":"1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Δx = 3, Δy = −4.
d = √(3² + 4²) = 5.

Why not the others:
- **A:** Take the square root.
- **B:** Distance = √(Δx² + Δy²), not Δx + Δy.
- **D:** Use Pythagoras.

> |AB| = √((x₂−x₁)² + (y₂−y₁)²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Compare: $1.7^{2.5}$ __ $1.7^{3}$$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$1.7^{2.5} < 1.7^{3}$"},{"key":"b","text":"$1.7^{2.5} = 1.7^{3}$"},{"key":"c","text":"cannot be determined"},{"key":"d","text":"$1.7^{3} < 1.7^{2.5}$"}]$j$::jsonb, 'engine:PD.M2.5.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Compare: $1.7^{2.5}$ __ $1.7^{3}$$j$ and x.options = $j$[{"key":"a","text":"$1.7^{2.5} < 1.7^{3}$"},{"key":"b","text":"$1.7^{2.5} = 1.7^{3}$"},{"key":"c","text":"cannot be determined"},{"key":"d","text":"$1.7^{3} < 1.7^{2.5}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$y = 1.7ˣ is increasing and 2.5 < 3.

Why not the others:
- **B:** y = 1.7ˣ is increasing and 2.5 < 3.
- **C:** y = 1.7ˣ is increasing and 2.5 < 3.
- **D:** y = 1.7ˣ is increasing and 2.5 < 3.

> aˣ increases if a > 1, decreases if 0 < a < 1; compare with 1 when bases differ.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Compare: $0.8^{-0.1}$ __ $0.8^{-0.2}$$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$0.8^{-0.1} < 0.8^{-0.2}$"},{"key":"b","text":"$0.8^{-0.1} = 0.8^{-0.2}$"},{"key":"c","text":"cannot be determined"},{"key":"d","text":"$0.8^{-0.2} < 0.8^{-0.1}$"}]$j$::jsonb, 'engine:PD.M2.5.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Compare: $0.8^{-0.1}$ __ $0.8^{-0.2}$$j$ and x.options = $j$[{"key":"a","text":"$0.8^{-0.1} < 0.8^{-0.2}$"},{"key":"b","text":"$0.8^{-0.1} = 0.8^{-0.2}$"},{"key":"c","text":"cannot be determined"},{"key":"d","text":"$0.8^{-0.2} < 0.8^{-0.1}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$y = 0.8ˣ is decreasing and −0.1 > −0.2.

Why not the others:
- **B:** y = 0.8ˣ is decreasing and −0.1 > −0.2.
- **C:** y = 0.8ˣ is decreasing and −0.1 > −0.2.
- **D:** y = 0.8ˣ is decreasing and −0.1 > −0.2.

> aˣ increases if a > 1, decreases if 0 < a < 1; compare with 1 when bases differ.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Compare: $3^{0.5}$ __ $3^{-0.5}$$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$3^{0.5} > 3^{-0.5}$"},{"key":"b","text":"cannot be determined"},{"key":"c","text":"$3^{0.5} = 3^{-0.5}$"},{"key":"d","text":"$3^{-0.5} > 3^{0.5}$"}]$j$::jsonb, 'engine:PD.M2.5.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Compare: $3^{0.5}$ __ $3^{-0.5}$$j$ and x.options = $j$[{"key":"a","text":"$3^{0.5} > 3^{-0.5}$"},{"key":"b","text":"cannot be determined"},{"key":"c","text":"$3^{0.5} = 3^{-0.5}$"},{"key":"d","text":"$3^{-0.5} > 3^{0.5}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$y = 3ˣ is increasing.

Why not the others:
- **B:** y = 3ˣ is increasing.
- **C:** y = 3ˣ is increasing.
- **D:** y = 3ˣ is increasing.

> aˣ increases if a > 1, decreases if 0 < a < 1; compare with 1 when bases differ.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Compare: $\left(\frac{1}{2}\right)^{3}$ __ $\left(\frac{1}{2}\right)^{2}$$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"cannot be determined"},{"key":"b","text":"$\\left(\\frac{1}{2}\\right)^{3} < \\left(\\frac{1}{2}\\right)^{2}$"},{"key":"c","text":"$\\left(\\frac{1}{2}\\right)^{2} < \\left(\\frac{1}{2}\\right)^{3}$"},{"key":"d","text":"$\\left(\\frac{1}{2}\\right)^{3} = \\left(\\frac{1}{2}\\right)^{2}$"}]$j$::jsonb, 'engine:PD.M2.5.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Compare: $\left(\frac{1}{2}\right)^{3}$ __ $\left(\frac{1}{2}\right)^{2}$$j$ and x.options = $j$[{"key":"a","text":"cannot be determined"},{"key":"b","text":"$\\left(\\frac{1}{2}\\right)^{3} < \\left(\\frac{1}{2}\\right)^{2}$"},{"key":"c","text":"$\\left(\\frac{1}{2}\\right)^{2} < \\left(\\frac{1}{2}\\right)^{3}$"},{"key":"d","text":"$\\left(\\frac{1}{2}\\right)^{3} = \\left(\\frac{1}{2}\\right)^{2}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Base below 1: larger exponent, smaller value.

Why not the others:
- **A:** Base below 1: larger exponent, smaller value.
- **C:** Base below 1: larger exponent, smaller value.
- **D:** Base below 1: larger exponent, smaller value.

> aˣ increases if a > 1, decreases if 0 < a < 1; compare with 1 when bases differ.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Compare: $2^{0.3}$ __ $0.3^{2}$$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"cannot be determined"},{"key":"b","text":"$2^{0.3} > 0.3^{2}$"},{"key":"c","text":"$2^{0.3} = 0.3^{2}$"},{"key":"d","text":"$0.3^{2} > 2^{0.3}$"}]$j$::jsonb, 'engine:PD.M2.5.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Compare: $2^{0.3}$ __ $0.3^{2}$$j$ and x.options = $j$[{"key":"a","text":"cannot be determined"},{"key":"b","text":"$2^{0.3} > 0.3^{2}$"},{"key":"c","text":"$2^{0.3} = 0.3^{2}$"},{"key":"d","text":"$0.3^{2} > 2^{0.3}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$2^0.3 > 1 while 0.3² = 0.09 < 1.

Why not the others:
- **A:** 2^0.3 > 1 while 0.3² = 0.09 < 1.
- **C:** 2^0.3 > 1 while 0.3² = 0.09 < 1.
- **D:** 2^0.3 > 1 while 0.3² = 0.09 < 1.

> aˣ increases if a > 1, decreases if 0 < a < 1; compare with 1 when bases differ.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Compare: $0.9^{0}$ __ $0.9^{1.5}$$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"cannot be determined"},{"key":"b","text":"$0.9^{0} = 0.9^{1.5}$"},{"key":"c","text":"$0.9^{0} > 0.9^{1.5}$"},{"key":"d","text":"$0.9^{1.5} > 0.9^{0}$"}]$j$::jsonb, 'engine:PD.M2.5.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Compare: $0.9^{0}$ __ $0.9^{1.5}$$j$ and x.options = $j$[{"key":"a","text":"cannot be determined"},{"key":"b","text":"$0.9^{0} = 0.9^{1.5}$"},{"key":"c","text":"$0.9^{0} > 0.9^{1.5}$"},{"key":"d","text":"$0.9^{1.5} > 0.9^{0}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$0.9⁰ = 1 and 0.9^1.5 < 1.

Why not the others:
- **A:** 0.9⁰ = 1 and 0.9^1.5 < 1.
- **B:** 0.9⁰ = 1 and 0.9^1.5 < 1.
- **D:** 0.9⁰ = 1 and 0.9^1.5 < 1.

> aˣ increases if a > 1, decreases if 0 < a < 1; compare with 1 when bases differ.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Compute $i^{2026}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$i$"},{"key":"b","text":"$-1$"},{"key":"c","text":"$1$"},{"key":"d","text":"$-i$"}]$j$::jsonb, 'engine:PD.M3.7.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Compute $i^{2026}$.$j$ and x.options = $j$[{"key":"a","text":"$i$"},{"key":"b","text":"$-1$"},{"key":"c","text":"$1$"},{"key":"d","text":"$-i$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Use i² = −1 (and the 4-cycle of iⁿ, or the conjugate).
= $-1$.

Why not the others:
- **A:** Expand carefully: (a+b)² = a² + 2ab + b².
- **C:** i² = −1; powers of i repeat every 4: i, −1, −i, 1.
- **D:** Multiply top and bottom by the conjugate.

> iⁿ cycles i, −1, −i, 1; divide by multiplying by the conjugate.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Compute $(1-i)^2$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$2i$"},{"key":"b","text":"$-2i$"},{"key":"c","text":"$-2$"},{"key":"d","text":"$2-2i$"}]$j$::jsonb, 'engine:PD.M3.7.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Compute $(1-i)^2$.$j$ and x.options = $j$[{"key":"a","text":"$2i$"},{"key":"b","text":"$-2i$"},{"key":"c","text":"$-2$"},{"key":"d","text":"$2-2i$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Use i² = −1 (and the 4-cycle of iⁿ, or the conjugate).
= $-2i$.

Why not the others:
- **A:** i² = −1; powers of i repeat every 4: i, −1, −i, 1.
- **C:** Expand carefully: (a+b)² = a² + 2ab + b².
- **D:** Multiply top and bottom by the conjugate.

> iⁿ cycles i, −1, −i, 1; divide by multiplying by the conjugate.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Compute $(1+i)^4$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$-4$"},{"key":"b","text":"$4i$"},{"key":"c","text":"$4$"},{"key":"d","text":"$-4i$"}]$j$::jsonb, 'engine:PD.M3.7.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Compute $(1+i)^4$.$j$ and x.options = $j$[{"key":"a","text":"$-4$"},{"key":"b","text":"$4i$"},{"key":"c","text":"$4$"},{"key":"d","text":"$-4i$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Use i² = −1 (and the 4-cycle of iⁿ, or the conjugate).
= $-4$.

Why not the others:
- **B:** Expand carefully: (a+b)² = a² + 2ab + b².
- **C:** i² = −1; powers of i repeat every 4: i, −1, −i, 1.
- **D:** Multiply top and bottom by the conjugate.

> iⁿ cycles i, −1, −i, 1; divide by multiplying by the conjugate.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Compute $\dfrac{2}{1-i}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$1-i$"},{"key":"b","text":"$-1+i$"},{"key":"c","text":"$1+i$"},{"key":"d","text":"$2+2i$"}]$j$::jsonb, 'engine:PD.M3.7.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Compute $\dfrac{2}{1-i}$.$j$ and x.options = $j$[{"key":"a","text":"$1-i$"},{"key":"b","text":"$-1+i$"},{"key":"c","text":"$1+i$"},{"key":"d","text":"$2+2i$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Use i² = −1 (and the 4-cycle of iⁿ, or the conjugate).
= $1+i$.

Why not the others:
- **A:** i² = −1; powers of i repeat every 4: i, −1, −i, 1.
- **B:** Multiply top and bottom by the conjugate.
- **D:** Expand carefully: (a+b)² = a² + 2ab + b².

> iⁿ cycles i, −1, −i, 1; divide by multiplying by the conjugate.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Compute $i^{7}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$i$"},{"key":"b","text":"$1$"},{"key":"c","text":"$-i$"},{"key":"d","text":"$-1$"}]$j$::jsonb, 'engine:PD.M3.7.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Compute $i^{7}$.$j$ and x.options = $j$[{"key":"a","text":"$i$"},{"key":"b","text":"$1$"},{"key":"c","text":"$-i$"},{"key":"d","text":"$-1$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Use i² = −1 (and the 4-cycle of iⁿ, or the conjugate).
= $-i$.

Why not the others:
- **A:** i² = −1; powers of i repeat every 4: i, −1, −i, 1.
- **B:** Expand carefully: (a+b)² = a² + 2ab + b².
- **D:** Multiply top and bottom by the conjugate.

> iⁿ cycles i, −1, −i, 1; divide by multiplying by the conjugate.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Compute $(1+i)^2$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$2i$"},{"key":"b","text":"$2$"},{"key":"c","text":"$2+2i$"},{"key":"d","text":"$-2i$"}]$j$::jsonb, 'engine:PD.M3.7.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Compute $(1+i)^2$.$j$ and x.options = $j$[{"key":"a","text":"$2i$"},{"key":"b","text":"$2$"},{"key":"c","text":"$2+2i$"},{"key":"d","text":"$-2i$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Use i² = −1 (and the 4-cycle of iⁿ, or the conjugate).
= $2i$.

Why not the others:
- **B:** i² = −1; powers of i repeat every 4: i, −1, −i, 1.
- **C:** Multiply top and bottom by the conjugate.
- **D:** Expand carefully: (a+b)² = a² + 2ab + b².

> iⁿ cycles i, −1, −i, 1; divide by multiplying by the conjugate.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Each of 3 people independently picks one of 4 different doors at random. What is the probability that they all pick DIFFERENT ones?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\frac{3}{4}$"},{"key":"b","text":"$\\frac{1}{16}$"},{"key":"c","text":"$\\frac{3}{8}$"},{"key":"d","text":"$\\frac{5}{8}$"}]$j$::jsonb, 'engine:PD.M4.2.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Each of 3 people independently picks one of 4 different doors at random. What is the probability that they all pick DIFFERENT ones?$j$ and x.options = $j$[{"key":"a","text":"$\\frac{3}{4}$"},{"key":"b","text":"$\\frac{1}{16}$"},{"key":"c","text":"$\\frac{3}{8}$"},{"key":"d","text":"$\\frac{5}{8}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Total = 4 to the power 3 ordered outcomes; all different: 4×3×… (3 factors).
P = $\frac{3}{8}$.

Why not the others:
- **A:** Multiply for every person: n(n−1)…/nᵏ.
- **B:** That is the probability that they all pick the SAME one.
- **D:** That is 'at least two the same'.

> Ordered outcomes: total nᵏ, all different n(n−1)…(n−k+1).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Each of 3 people independently picks one of the digits 0–9 at random. What is the probability that they all pick DIFFERENT ones?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\frac{7}{25}$"},{"key":"b","text":"$\\frac{1}{100}$"},{"key":"c","text":"$\\frac{9}{10}$"},{"key":"d","text":"$\\frac{18}{25}$"}]$j$::jsonb, 'engine:PD.M4.2.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Each of 3 people independently picks one of the digits 0–9 at random. What is the probability that they all pick DIFFERENT ones?$j$ and x.options = $j$[{"key":"a","text":"$\\frac{7}{25}$"},{"key":"b","text":"$\\frac{1}{100}$"},{"key":"c","text":"$\\frac{9}{10}$"},{"key":"d","text":"$\\frac{18}{25}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Total = 10 to the power 3 ordered outcomes; all different: 10×9×… (3 factors).
P = $\frac{18}{25}$.

Why not the others:
- **A:** That is 'at least two the same'.
- **B:** That is the probability that they all pick the SAME one.
- **C:** Multiply for every person: n(n−1)…/nᵏ.

> Ordered outcomes: total nᵏ, all different n(n−1)…(n−k+1).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Each of 3 people independently picks one of the 6 faces of a die at random. What is the probability that they all pick DIFFERENT ones?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\frac{5}{6}$"},{"key":"b","text":"$\\frac{1}{36}$"},{"key":"c","text":"$\\frac{4}{9}$"},{"key":"d","text":"$\\frac{5}{9}$"}]$j$::jsonb, 'engine:PD.M4.2.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Each of 3 people independently picks one of the 6 faces of a die at random. What is the probability that they all pick DIFFERENT ones?$j$ and x.options = $j$[{"key":"a","text":"$\\frac{5}{6}$"},{"key":"b","text":"$\\frac{1}{36}$"},{"key":"c","text":"$\\frac{4}{9}$"},{"key":"d","text":"$\\frac{5}{9}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Total = 6 to the power 3 ordered outcomes; all different: 6×5×… (3 factors).
P = $\frac{5}{9}$.

Why not the others:
- **A:** Multiply for every person: n(n−1)…/nᵏ.
- **B:** That is the probability that they all pick the SAME one.
- **C:** That is 'at least two the same'.

> Ordered outcomes: total nᵏ, all different n(n−1)…(n−k+1).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Each of 3 people independently picks one of the Chinese zodiac's 12 animals at random. What is the probability that they all pick DIFFERENT ones?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\frac{17}{72}$"},{"key":"b","text":"$\\frac{55}{72}$"},{"key":"c","text":"$\\frac{11}{12}$"},{"key":"d","text":"$\\frac{1}{144}$"}]$j$::jsonb, 'engine:PD.M4.2.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Each of 3 people independently picks one of the Chinese zodiac's 12 animals at random. What is the probability that they all pick DIFFERENT ones?$j$ and x.options = $j$[{"key":"a","text":"$\\frac{17}{72}$"},{"key":"b","text":"$\\frac{55}{72}$"},{"key":"c","text":"$\\frac{11}{12}$"},{"key":"d","text":"$\\frac{1}{144}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Total = 12 to the power 3 ordered outcomes; all different: 12×11×… (3 factors).
P = $\frac{55}{72}$.

Why not the others:
- **A:** That is 'at least two the same'.
- **C:** Multiply for every person: n(n−1)…/nᵏ.
- **D:** That is the probability that they all pick the SAME one.

> Ordered outcomes: total nᵏ, all different n(n−1)…(n−k+1).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Each of 3 people independently picks one of 5 different colours at random. What is the probability that they all pick DIFFERENT ones?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\frac{13}{25}$"},{"key":"b","text":"$\\frac{1}{25}$"},{"key":"c","text":"$\\frac{4}{5}$"},{"key":"d","text":"$\\frac{12}{25}$"}]$j$::jsonb, 'engine:PD.M4.2.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Each of 3 people independently picks one of 5 different colours at random. What is the probability that they all pick DIFFERENT ones?$j$ and x.options = $j$[{"key":"a","text":"$\\frac{13}{25}$"},{"key":"b","text":"$\\frac{1}{25}$"},{"key":"c","text":"$\\frac{4}{5}$"},{"key":"d","text":"$\\frac{12}{25}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Total = 5 to the power 3 ordered outcomes; all different: 5×4×… (3 factors).
P = $\frac{12}{25}$.

Why not the others:
- **A:** That is 'at least two the same'.
- **B:** That is the probability that they all pick the SAME one.
- **C:** Multiply for every person: n(n−1)…/nᵏ.

> Ordered outcomes: total nᵏ, all different n(n−1)…(n−k+1).$j$ from q;
