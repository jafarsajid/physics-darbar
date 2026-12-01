-- CSCA Physics real-exam types: bank snapshots (part B).
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A particle of charge 4×10⁻⁶ C and mass 2×10⁻³ kg starts from rest in a uniform electric field of 200 N/C (ignore gravity). What is its acceleration?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"400 m/s²"},{"key":"b","text":"0.1 m/s²"},{"key":"c","text":"0.4 m/s²"},{"key":"d","text":"$8\\times10^{-4}$ m/s²"}]$j$::jsonb, 'engine:PD.P2.2.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A particle of charge 4×10⁻⁶ C and mass 2×10⁻³ kg starts from rest in a uniform electric field of 200 N/C (ignore gravity). What is its acceleration?$j$ and x.options = $j$[{"key":"a","text":"400 m/s²"},{"key":"b","text":"0.1 m/s²"},{"key":"c","text":"0.4 m/s²"},{"key":"d","text":"$8\\times10^{-4}$ m/s²"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$F = qE = 4×10⁻⁶ × 200 N.
a = F/m = 0.4 m/s².

Why not the others:
- **A:** Watch the powers of ten: 10⁻⁶/10⁻³ = 10⁻³.
- **B:** a = qE/m.
- **D:** That is the force; divide by m.

> In a uniform field: F = qE, a = qE/m, W = qEd = qU.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A particle of charge 1×10⁻⁶ C and mass 1×10⁻³ kg starts from rest in a uniform electric field of 200 N/C (ignore gravity). What is its acceleration?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"200 m/s²"},{"key":"b","text":"0.2 m/s²"},{"key":"c","text":"$2\\times10^{-4}$ m/s²"},{"key":"d","text":"0.4 m/s²"}]$j$::jsonb, 'engine:PD.P2.2.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A particle of charge 1×10⁻⁶ C and mass 1×10⁻³ kg starts from rest in a uniform electric field of 200 N/C (ignore gravity). What is its acceleration?$j$ and x.options = $j$[{"key":"a","text":"200 m/s²"},{"key":"b","text":"0.2 m/s²"},{"key":"c","text":"$2\\times10^{-4}$ m/s²"},{"key":"d","text":"0.4 m/s²"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F = qE = 1×10⁻⁶ × 200 N.
a = F/m = 0.2 m/s².

Why not the others:
- **A:** Watch the powers of ten: 10⁻⁶/10⁻³ = 10⁻³.
- **C:** That is the force; divide by m.
- **D:** A common slip value — recheck each step.

> In a uniform field: F = qE, a = qE/m, W = qEd = qU.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A particle of charge 1×10⁻⁶ C and mass 1×10⁻³ kg starts from rest in a uniform electric field of 1000 N/C (ignore gravity). What is its acceleration?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1000 m/s²"},{"key":"b","text":"2 m/s²"},{"key":"c","text":"$1\\times10^{-3}$ m/s²"},{"key":"d","text":"1 m/s²"}]$j$::jsonb, 'engine:PD.P2.2.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A particle of charge 1×10⁻⁶ C and mass 1×10⁻³ kg starts from rest in a uniform electric field of 1000 N/C (ignore gravity). What is its acceleration?$j$ and x.options = $j$[{"key":"a","text":"1000 m/s²"},{"key":"b","text":"2 m/s²"},{"key":"c","text":"$1\\times10^{-3}$ m/s²"},{"key":"d","text":"1 m/s²"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F = qE = 1×10⁻⁶ × 1000 N.
a = F/m = 1 m/s².

Why not the others:
- **A:** Watch the powers of ten: 10⁻⁶/10⁻³ = 10⁻³.
- **B:** A common slip value — recheck each step.
- **C:** That is the force; divide by m.

> In a uniform field: F = qE, a = qE/m, W = qEd = qU.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A particle of charge 1×10⁻⁶ C starts from rest and moves 0.1 m along a uniform field of 100 N/C (ignore gravity). How much kinetic energy does it gain?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"10 J"},{"key":"b","text":"$1\\times10^{-5}$ J"},{"key":"c","text":"$1\\times10^{-4}$ J"},{"key":"d","text":"$5\\times10^{-6}$ J"}]$j$::jsonb, 'engine:PD.P2.2.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A particle of charge 1×10⁻⁶ C starts from rest and moves 0.1 m along a uniform field of 100 N/C (ignore gravity). How much kinetic energy does it gain?$j$ and x.options = $j$[{"key":"a","text":"10 J"},{"key":"b","text":"$1\\times10^{-5}$ J"},{"key":"c","text":"$1\\times10^{-4}$ J"},{"key":"d","text":"$5\\times10^{-6}$ J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$W = qEd = 1×10⁻⁶ × 100 × 0.1.
ΔE_k = W = $1\times10^{-5}$ J.

Why not the others:
- **A:** q = 1×10⁻⁶ C.
- **C:** That is the force; multiply by the distance.
- **D:** W = qEd, no ½.

> In a uniform field: F = qE, a = qE/m, W = qEd = qU.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A particle of charge 4×10⁻⁶ C and mass 4×10⁻³ kg starts from rest in a uniform electric field of 100 N/C (ignore gravity). What is its acceleration?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.2 m/s²"},{"key":"b","text":"100 m/s²"},{"key":"c","text":"$4\\times10^{-4}$ m/s²"},{"key":"d","text":"0.1 m/s²"}]$j$::jsonb, 'engine:PD.P2.2.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A particle of charge 4×10⁻⁶ C and mass 4×10⁻³ kg starts from rest in a uniform electric field of 100 N/C (ignore gravity). What is its acceleration?$j$ and x.options = $j$[{"key":"a","text":"0.2 m/s²"},{"key":"b","text":"100 m/s²"},{"key":"c","text":"$4\\times10^{-4}$ m/s²"},{"key":"d","text":"0.1 m/s²"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F = qE = 4×10⁻⁶ × 100 N.
a = F/m = 0.1 m/s².

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** Watch the powers of ten: 10⁻⁶/10⁻³ = 10⁻³.
- **C:** That is the force; divide by m.

> In a uniform field: F = qE, a = qE/m, W = qEd = qU.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A particle of charge 4×10⁻⁶ C and mass 4×10⁻³ kg starts from rest in a uniform electric field of 200 N/C (ignore gravity). What is its acceleration?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$8\\times10^{-4}$ m/s²"},{"key":"b","text":"200 m/s²"},{"key":"c","text":"0.2 m/s²"},{"key":"d","text":"0.4 m/s²"}]$j$::jsonb, 'engine:PD.P2.2.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A particle of charge 4×10⁻⁶ C and mass 4×10⁻³ kg starts from rest in a uniform electric field of 200 N/C (ignore gravity). What is its acceleration?$j$ and x.options = $j$[{"key":"a","text":"$8\\times10^{-4}$ m/s²"},{"key":"b","text":"200 m/s²"},{"key":"c","text":"0.2 m/s²"},{"key":"d","text":"0.4 m/s²"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$F = qE = 4×10⁻⁶ × 200 N.
a = F/m = 0.2 m/s².

Why not the others:
- **A:** That is the force; divide by m.
- **B:** Watch the powers of ten: 10⁻⁶/10⁻³ = 10⁻³.
- **D:** A common slip value — recheck each step.

> In a uniform field: F = qE, a = qE/m, W = qEd = qU.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A particle of charge 2×10⁻⁶ C starts from rest and moves 0.5 m along a uniform field of 100 N/C (ignore gravity). How much kinetic energy does it gain?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$1\\times10^{-4}$ J"},{"key":"b","text":"$5\\times10^{-5}$ J"},{"key":"c","text":"$2\\times10^{-4}$ J"},{"key":"d","text":"100 J"}]$j$::jsonb, 'engine:PD.P2.2.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A particle of charge 2×10⁻⁶ C starts from rest and moves 0.5 m along a uniform field of 100 N/C (ignore gravity). How much kinetic energy does it gain?$j$ and x.options = $j$[{"key":"a","text":"$1\\times10^{-4}$ J"},{"key":"b","text":"$5\\times10^{-5}$ J"},{"key":"c","text":"$2\\times10^{-4}$ J"},{"key":"d","text":"100 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$W = qEd = 2×10⁻⁶ × 100 × 0.5.
ΔE_k = W = $1\times10^{-4}$ J.

Why not the others:
- **B:** W = qEd, no ½.
- **C:** That is the force; multiply by the distance.
- **D:** q = 2×10⁻⁶ C.

> In a uniform field: F = qE, a = qE/m, W = qEd = qU.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A particle of charge 4×10⁻⁶ C and mass 1×10⁻³ kg starts from rest in a uniform electric field of 200 N/C (ignore gravity). What is its acceleration?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.8 m/s²"},{"key":"b","text":"800 m/s²"},{"key":"c","text":"0.05 m/s²"},{"key":"d","text":"$8\\times10^{-4}$ m/s²"}]$j$::jsonb, 'engine:PD.P2.2.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A particle of charge 4×10⁻⁶ C and mass 1×10⁻³ kg starts from rest in a uniform electric field of 200 N/C (ignore gravity). What is its acceleration?$j$ and x.options = $j$[{"key":"a","text":"0.8 m/s²"},{"key":"b","text":"800 m/s²"},{"key":"c","text":"0.05 m/s²"},{"key":"d","text":"$8\\times10^{-4}$ m/s²"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F = qE = 4×10⁻⁶ × 200 N.
a = F/m = 0.8 m/s².

Why not the others:
- **B:** Watch the powers of ten: 10⁻⁶/10⁻³ = 10⁻³.
- **C:** a = qE/m.
- **D:** That is the force; divide by m.

> In a uniform field: F = qE, a = qE/m, W = qEd = qU.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A particle of charge 4×10⁻⁶ C starts from rest and moves 0.2 m along a uniform field of 200 N/C (ignore gravity). How much kinetic energy does it gain?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$8\\times10^{-4}$ J"},{"key":"b","text":"$8\\times10^{-5}$ J"},{"key":"c","text":"$1.6\\times10^{-4}$ J"},{"key":"d","text":"160 J"}]$j$::jsonb, 'engine:PD.P2.2.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A particle of charge 4×10⁻⁶ C starts from rest and moves 0.2 m along a uniform field of 200 N/C (ignore gravity). How much kinetic energy does it gain?$j$ and x.options = $j$[{"key":"a","text":"$8\\times10^{-4}$ J"},{"key":"b","text":"$8\\times10^{-5}$ J"},{"key":"c","text":"$1.6\\times10^{-4}$ J"},{"key":"d","text":"160 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$W = qEd = 4×10⁻⁶ × 200 × 0.2.
ΔE_k = W = $1.6\times10^{-4}$ J.

Why not the others:
- **A:** That is the force; multiply by the distance.
- **B:** W = qEd, no ½.
- **D:** q = 4×10⁻⁶ C.

> In a uniform field: F = qE, a = qE/m, W = qEd = qU.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A particle of charge 2×10⁻⁶ C starts from rest and moves 0.1 m along a uniform field of 100 N/C (ignore gravity). How much kinetic energy does it gain?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$1\\times10^{-5}$ J"},{"key":"b","text":"$2\\times10^{-5}$ J"},{"key":"c","text":"$2\\times10^{-4}$ J"},{"key":"d","text":"20 J"}]$j$::jsonb, 'engine:PD.P2.2.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A particle of charge 2×10⁻⁶ C starts from rest and moves 0.1 m along a uniform field of 100 N/C (ignore gravity). How much kinetic energy does it gain?$j$ and x.options = $j$[{"key":"a","text":"$1\\times10^{-5}$ J"},{"key":"b","text":"$2\\times10^{-5}$ J"},{"key":"c","text":"$2\\times10^{-4}$ J"},{"key":"d","text":"20 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$W = qEd = 2×10⁻⁶ × 100 × 0.1.
ΔE_k = W = $2\times10^{-5}$ J.

Why not the others:
- **A:** W = qEd, no ½.
- **C:** That is the force; multiply by the distance.
- **D:** q = 2×10⁻⁶ C.

> In a uniform field: F = qE, a = qE/m, W = qEd = qU.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A particle of charge 4×10⁻⁶ C starts from rest and moves 0.1 m along a uniform field of 200 N/C (ignore gravity). How much kinetic energy does it gain?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$4\\times10^{-5}$ J"},{"key":"b","text":"$8\\times10^{-5}$ J"},{"key":"c","text":"$8\\times10^{-4}$ J"},{"key":"d","text":"80 J"}]$j$::jsonb, 'engine:PD.P2.2.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A particle of charge 4×10⁻⁶ C starts from rest and moves 0.1 m along a uniform field of 200 N/C (ignore gravity). How much kinetic energy does it gain?$j$ and x.options = $j$[{"key":"a","text":"$4\\times10^{-5}$ J"},{"key":"b","text":"$8\\times10^{-5}$ J"},{"key":"c","text":"$8\\times10^{-4}$ J"},{"key":"d","text":"80 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$W = qEd = 4×10⁻⁶ × 200 × 0.1.
ΔE_k = W = $8\times10^{-5}$ J.

Why not the others:
- **A:** W = qEd, no ½.
- **C:** That is the force; multiply by the distance.
- **D:** q = 4×10⁻⁶ C.

> In a uniform field: F = qE, a = qE/m, W = qEd = qU.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A particle of charge 1×10⁻⁶ C starts from rest and moves 0.5 m along a uniform field of 1000 N/C (ignore gravity). How much kinetic energy does it gain?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$5\\times10^{-4}$ J"},{"key":"b","text":"$1\\times10^{-3}$ J"},{"key":"c","text":"$2.5\\times10^{-4}$ J"},{"key":"d","text":"500 J"}]$j$::jsonb, 'engine:PD.P2.2.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A particle of charge 1×10⁻⁶ C starts from rest and moves 0.5 m along a uniform field of 1000 N/C (ignore gravity). How much kinetic energy does it gain?$j$ and x.options = $j$[{"key":"a","text":"$5\\times10^{-4}$ J"},{"key":"b","text":"$1\\times10^{-3}$ J"},{"key":"c","text":"$2.5\\times10^{-4}$ J"},{"key":"d","text":"500 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$W = qEd = 1×10⁻⁶ × 1000 × 0.5.
ΔE_k = W = $5\times10^{-4}$ J.

Why not the others:
- **B:** That is the force; multiply by the distance.
- **C:** W = qEd, no ½.
- **D:** q = 1×10⁻⁶ C.

> In a uniform field: F = qE, a = qE/m, W = qEd = qU.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A particle of charge 4×10⁻⁶ C and mass 1×10⁻³ kg starts from rest in a uniform electric field of 1000 N/C (ignore gravity). What is its acceleration?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"4000 m/s²"},{"key":"b","text":"$4\\times10^{-3}$ m/s²"},{"key":"c","text":"4 m/s²"},{"key":"d","text":"0.25 m/s²"}]$j$::jsonb, 'engine:PD.P2.2.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A particle of charge 4×10⁻⁶ C and mass 1×10⁻³ kg starts from rest in a uniform electric field of 1000 N/C (ignore gravity). What is its acceleration?$j$ and x.options = $j$[{"key":"a","text":"4000 m/s²"},{"key":"b","text":"$4\\times10^{-3}$ m/s²"},{"key":"c","text":"4 m/s²"},{"key":"d","text":"0.25 m/s²"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$F = qE = 4×10⁻⁶ × 1000 N.
a = F/m = 4 m/s².

Why not the others:
- **A:** Watch the powers of ten: 10⁻⁶/10⁻³ = 10⁻³.
- **B:** That is the force; divide by m.
- **D:** a = qE/m.

> In a uniform field: F = qE, a = qE/m, W = qEd = qU.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A particle of charge 4×10⁻⁶ C starts from rest and moves 0.1 m along a uniform field of 500 N/C (ignore gravity). How much kinetic energy does it gain?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$2\\times10^{-4}$ J"},{"key":"b","text":"$2\\times10^{-3}$ J"},{"key":"c","text":"200 J"},{"key":"d","text":"$1\\times10^{-4}$ J"}]$j$::jsonb, 'engine:PD.P2.2.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A particle of charge 4×10⁻⁶ C starts from rest and moves 0.1 m along a uniform field of 500 N/C (ignore gravity). How much kinetic energy does it gain?$j$ and x.options = $j$[{"key":"a","text":"$2\\times10^{-4}$ J"},{"key":"b","text":"$2\\times10^{-3}$ J"},{"key":"c","text":"200 J"},{"key":"d","text":"$1\\times10^{-4}$ J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$W = qEd = 4×10⁻⁶ × 500 × 0.1.
ΔE_k = W = $2\times10^{-4}$ J.

Why not the others:
- **B:** That is the force; multiply by the distance.
- **C:** q = 4×10⁻⁶ C.
- **D:** W = qEd, no ½.

> In a uniform field: F = qE, a = qE/m, W = qEd = qU.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A particle of charge 4×10⁻⁶ C and mass 4×10⁻³ kg starts from rest in a uniform electric field of 500 N/C (ignore gravity). What is its acceleration?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.5 m/s²"},{"key":"b","text":"500 m/s²"},{"key":"c","text":"$2\\times10^{-3}$ m/s²"},{"key":"d","text":"1 m/s²"}]$j$::jsonb, 'engine:PD.P2.2.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A particle of charge 4×10⁻⁶ C and mass 4×10⁻³ kg starts from rest in a uniform electric field of 500 N/C (ignore gravity). What is its acceleration?$j$ and x.options = $j$[{"key":"a","text":"0.5 m/s²"},{"key":"b","text":"500 m/s²"},{"key":"c","text":"$2\\times10^{-3}$ m/s²"},{"key":"d","text":"1 m/s²"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F = qE = 4×10⁻⁶ × 500 N.
a = F/m = 0.5 m/s².

Why not the others:
- **B:** Watch the powers of ten: 10⁻⁶/10⁻³ = 10⁻³.
- **C:** That is the force; divide by m.
- **D:** A common slip value — recheck each step.

> In a uniform field: F = qE, a = qE/m, W = qEd = qU.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A particle of charge 2×10⁻⁶ C starts from rest and moves 0.1 m along a uniform field of 200 N/C (ignore gravity). How much kinetic energy does it gain?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$2\\times10^{-5}$ J"},{"key":"b","text":"$4\\times10^{-4}$ J"},{"key":"c","text":"40 J"},{"key":"d","text":"$4\\times10^{-5}$ J"}]$j$::jsonb, 'engine:PD.P2.2.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A particle of charge 2×10⁻⁶ C starts from rest and moves 0.1 m along a uniform field of 200 N/C (ignore gravity). How much kinetic energy does it gain?$j$ and x.options = $j$[{"key":"a","text":"$2\\times10^{-5}$ J"},{"key":"b","text":"$4\\times10^{-4}$ J"},{"key":"c","text":"40 J"},{"key":"d","text":"$4\\times10^{-5}$ J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$W = qEd = 2×10⁻⁶ × 200 × 0.1.
ΔE_k = W = $4\times10^{-5}$ J.

Why not the others:
- **A:** W = qEd, no ½.
- **B:** That is the force; multiply by the distance.
- **C:** q = 2×10⁻⁶ C.

> In a uniform field: F = qE, a = qE/m, W = qEd = qU.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A particle of charge 1×10⁻⁶ C starts from rest and moves 0.5 m along a uniform field of 200 N/C (ignore gravity). How much kinetic energy does it gain?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$5\\times10^{-5}$ J"},{"key":"b","text":"$1\\times10^{-4}$ J"},{"key":"c","text":"$2\\times10^{-4}$ J"},{"key":"d","text":"100 J"}]$j$::jsonb, 'engine:PD.P2.2.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A particle of charge 1×10⁻⁶ C starts from rest and moves 0.5 m along a uniform field of 200 N/C (ignore gravity). How much kinetic energy does it gain?$j$ and x.options = $j$[{"key":"a","text":"$5\\times10^{-5}$ J"},{"key":"b","text":"$1\\times10^{-4}$ J"},{"key":"c","text":"$2\\times10^{-4}$ J"},{"key":"d","text":"100 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$W = qEd = 1×10⁻⁶ × 200 × 0.5.
ΔE_k = W = $1\times10^{-4}$ J.

Why not the others:
- **A:** W = qEd, no ½.
- **C:** That is the force; multiply by the distance.
- **D:** q = 1×10⁻⁶ C.

> In a uniform field: F = qE, a = qE/m, W = qEd = qU.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A particle of charge 1×10⁻⁶ C starts from rest and moves 0.1 m along a uniform field of 1000 N/C (ignore gravity). How much kinetic energy does it gain?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"100 J"},{"key":"b","text":"$1\\times10^{-3}$ J"},{"key":"c","text":"$1\\times10^{-4}$ J"},{"key":"d","text":"$5\\times10^{-5}$ J"}]$j$::jsonb, 'engine:PD.P2.2.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A particle of charge 1×10⁻⁶ C starts from rest and moves 0.1 m along a uniform field of 1000 N/C (ignore gravity). How much kinetic energy does it gain?$j$ and x.options = $j$[{"key":"a","text":"100 J"},{"key":"b","text":"$1\\times10^{-3}$ J"},{"key":"c","text":"$1\\times10^{-4}$ J"},{"key":"d","text":"$5\\times10^{-5}$ J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$W = qEd = 1×10⁻⁶ × 1000 × 0.1.
ΔE_k = W = $1\times10^{-4}$ J.

Why not the others:
- **A:** q = 1×10⁻⁶ C.
- **B:** That is the force; multiply by the distance.
- **D:** W = qEd, no ½.

> In a uniform field: F = qE, a = qE/m, W = qEd = qU.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A particle of charge 1×10⁻⁶ C starts from rest and moves 0.5 m along a uniform field of 500 N/C (ignore gravity). How much kinetic energy does it gain?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$2.5\\times10^{-3}$ J"},{"key":"b","text":"$2.5\\times10^{-4}$ J"},{"key":"c","text":"250 J"},{"key":"d","text":"$5\\times10^{-4}$ J"}]$j$::jsonb, 'engine:PD.P2.2.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A particle of charge 1×10⁻⁶ C starts from rest and moves 0.5 m along a uniform field of 500 N/C (ignore gravity). How much kinetic energy does it gain?$j$ and x.options = $j$[{"key":"a","text":"$2.5\\times10^{-3}$ J"},{"key":"b","text":"$2.5\\times10^{-4}$ J"},{"key":"c","text":"250 J"},{"key":"d","text":"$5\\times10^{-4}$ J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$W = qEd = 1×10⁻⁶ × 500 × 0.5.
ΔE_k = W = $2.5\times10^{-4}$ J.

Why not the others:
- **A:** A common slip value — recheck each step.
- **C:** q = 1×10⁻⁶ C.
- **D:** That is the force; multiply by the distance.

> In a uniform field: F = qE, a = qE/m, W = qEd = qU.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A particle of charge 1×10⁻⁶ C and mass 2×10⁻³ kg starts from rest in a uniform electric field of 200 N/C (ignore gravity). What is its acceleration?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.4 m/s²"},{"key":"b","text":"100 m/s²"},{"key":"c","text":"$2\\times10^{-4}$ m/s²"},{"key":"d","text":"0.1 m/s²"}]$j$::jsonb, 'engine:PD.P2.2.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A particle of charge 1×10⁻⁶ C and mass 2×10⁻³ kg starts from rest in a uniform electric field of 200 N/C (ignore gravity). What is its acceleration?$j$ and x.options = $j$[{"key":"a","text":"0.4 m/s²"},{"key":"b","text":"100 m/s²"},{"key":"c","text":"$2\\times10^{-4}$ m/s²"},{"key":"d","text":"0.1 m/s²"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F = qE = 1×10⁻⁶ × 200 N.
a = F/m = 0.1 m/s².

Why not the others:
- **A:** a = qE/m.
- **B:** Watch the powers of ten: 10⁻⁶/10⁻³ = 10⁻³.
- **C:** That is the force; divide by m.

> In a uniform field: F = qE, a = qE/m, W = qEd = qU.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A particle of charge 1×10⁻⁶ C and mass 4×10⁻³ kg starts from rest in a uniform electric field of 200 N/C (ignore gravity). What is its acceleration?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"50 m/s²"},{"key":"b","text":"0.05 m/s²"},{"key":"c","text":"0.8 m/s²"},{"key":"d","text":"$2\\times10^{-4}$ m/s²"}]$j$::jsonb, 'engine:PD.P2.2.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A particle of charge 1×10⁻⁶ C and mass 4×10⁻³ kg starts from rest in a uniform electric field of 200 N/C (ignore gravity). What is its acceleration?$j$ and x.options = $j$[{"key":"a","text":"50 m/s²"},{"key":"b","text":"0.05 m/s²"},{"key":"c","text":"0.8 m/s²"},{"key":"d","text":"$2\\times10^{-4}$ m/s²"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F = qE = 1×10⁻⁶ × 200 N.
a = F/m = 0.05 m/s².

Why not the others:
- **A:** Watch the powers of ten: 10⁻⁶/10⁻³ = 10⁻³.
- **C:** a = qE/m.
- **D:** That is the force; divide by m.

> In a uniform field: F = qE, a = qE/m, W = qEd = qU.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A particle of charge 1×10⁻⁶ C and mass 2×10⁻³ kg starts from rest in a uniform electric field of 500 N/C (ignore gravity). What is its acceleration?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"250 m/s²"},{"key":"b","text":"$5\\times10^{-4}$ m/s²"},{"key":"c","text":"0.25 m/s²"},{"key":"d","text":"1 m/s²"}]$j$::jsonb, 'engine:PD.P2.2.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A particle of charge 1×10⁻⁶ C and mass 2×10⁻³ kg starts from rest in a uniform electric field of 500 N/C (ignore gravity). What is its acceleration?$j$ and x.options = $j$[{"key":"a","text":"250 m/s²"},{"key":"b","text":"$5\\times10^{-4}$ m/s²"},{"key":"c","text":"0.25 m/s²"},{"key":"d","text":"1 m/s²"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$F = qE = 1×10⁻⁶ × 500 N.
a = F/m = 0.25 m/s².

Why not the others:
- **A:** Watch the powers of ten: 10⁻⁶/10⁻³ = 10⁻³.
- **B:** That is the force; divide by m.
- **D:** a = qE/m.

> In a uniform field: F = qE, a = qE/m, W = qEd = qU.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A particle of charge 4×10⁻⁶ C starts from rest and moves 0.5 m along a uniform field of 100 N/C (ignore gravity). How much kinetic energy does it gain?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$1\\times10^{-4}$ J"},{"key":"b","text":"$4\\times10^{-4}$ J"},{"key":"c","text":"200 J"},{"key":"d","text":"$2\\times10^{-4}$ J"}]$j$::jsonb, 'engine:PD.P2.2.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A particle of charge 4×10⁻⁶ C starts from rest and moves 0.5 m along a uniform field of 100 N/C (ignore gravity). How much kinetic energy does it gain?$j$ and x.options = $j$[{"key":"a","text":"$1\\times10^{-4}$ J"},{"key":"b","text":"$4\\times10^{-4}$ J"},{"key":"c","text":"200 J"},{"key":"d","text":"$2\\times10^{-4}$ J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$W = qEd = 4×10⁻⁶ × 100 × 0.5.
ΔE_k = W = $2\times10^{-4}$ J.

Why not the others:
- **A:** W = qEd, no ½.
- **B:** That is the force; multiply by the distance.
- **C:** q = 4×10⁻⁶ C.

> In a uniform field: F = qE, a = qE/m, W = qEd = qU.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A particle of charge 2×10⁻⁶ C and mass 1×10⁻³ kg starts from rest in a uniform electric field of 500 N/C (ignore gravity). What is its acceleration?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1 m/s²"},{"key":"b","text":"0.25 m/s²"},{"key":"c","text":"1000 m/s²"},{"key":"d","text":"$1\\times10^{-3}$ m/s²"}]$j$::jsonb, 'engine:PD.P2.2.t020', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A particle of charge 2×10⁻⁶ C and mass 1×10⁻³ kg starts from rest in a uniform electric field of 500 N/C (ignore gravity). What is its acceleration?$j$ and x.options = $j$[{"key":"a","text":"1 m/s²"},{"key":"b","text":"0.25 m/s²"},{"key":"c","text":"1000 m/s²"},{"key":"d","text":"$1\\times10^{-3}$ m/s²"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F = qE = 2×10⁻⁶ × 500 N.
a = F/m = 1 m/s².

Why not the others:
- **B:** a = qE/m.
- **C:** Watch the powers of ten: 10⁻⁶/10⁻³ = 10⁻³.
- **D:** That is the force; divide by m.

> In a uniform field: F = qE, a = qE/m, W = qEd = qU.$j$ from q;
