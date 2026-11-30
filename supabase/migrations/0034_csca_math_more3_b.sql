-- CSCA Maths batch 3: bank snapshots (part B).
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"∅ ∈ {0}"},{"key":"b","text":"π ∈ ℚ"},{"key":"c","text":"√2 ∉ ℚ"},{"key":"d","text":"−1 ∈ ℕ"}]$j$::jsonb, 'engine:PD.M1.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"∅ ∈ {0}"},{"key":"b","text":"π ∈ ℚ"},{"key":"c","text":"√2 ∉ ℚ"},{"key":"d","text":"−1 ∈ ℕ"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: √2 is irrational.

Why not the others:
- **A:** False: {0} has one element, 0; ∅ is not it.
- **B:** False: π is irrational.
- **D:** False: Natural numbers are ≥ 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"{0} = ∅"},{"key":"b","text":"0 ∈ ℕ (natural numbers include 0 in the Chinese syllabus)."},{"key":"c","text":"∅ ⊆ A for every set A."},{"key":"d","text":"{1, 2} = {2, 1}"}]$j$::jsonb, 'engine:PD.M1.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"{0} = ∅"},{"key":"b","text":"0 ∈ ℕ (natural numbers include 0 in the Chinese syllabus)."},{"key":"c","text":"∅ ⊆ A for every set A."},{"key":"d","text":"{1, 2} = {2, 1}"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: {0} has one element.

Why not the others:
- **B:** True: ℕ = {0, 1, 2, …}.
- **C:** True: The empty set is a subset of every set.
- **D:** True: Order does not matter.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"∅ ⊆ A for every set A."},{"key":"b","text":"√2 ∉ ℚ"},{"key":"c","text":"∅ ∈ {0}"},{"key":"d","text":"0 ∈ ℕ (natural numbers include 0 in the Chinese syllabus)."}]$j$::jsonb, 'engine:PD.M1.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"∅ ⊆ A for every set A."},{"key":"b","text":"√2 ∉ ℚ"},{"key":"c","text":"∅ ∈ {0}"},{"key":"d","text":"0 ∈ ℕ (natural numbers include 0 in the Chinese syllabus)."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: {0} has one element, 0; ∅ is not it.

Why not the others:
- **A:** True: The empty set is a subset of every set.
- **B:** True: √2 is irrational.
- **D:** True: ℕ = {0, 1, 2, …}.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"{0} = ∅"},{"key":"b","text":"−1 ∈ ℕ"},{"key":"c","text":"√2 ∉ ℚ"},{"key":"d","text":"π ∈ ℚ"}]$j$::jsonb, 'engine:PD.M1.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"{0} = ∅"},{"key":"b","text":"−1 ∈ ℕ"},{"key":"c","text":"√2 ∉ ℚ"},{"key":"d","text":"π ∈ ℚ"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: √2 is irrational.

Why not the others:
- **A:** False: {0} has one element.
- **B:** False: Natural numbers are ≥ 0.
- **D:** False: π is irrational.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"∅ ∈ {0}"},{"key":"b","text":"0 ∈ ℕ (natural numbers include 0 in the Chinese syllabus)."},{"key":"c","text":"{1, 2} = {2, 1}"},{"key":"d","text":"√2 ∉ ℚ"}]$j$::jsonb, 'engine:PD.M1.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"∅ ∈ {0}"},{"key":"b","text":"0 ∈ ℕ (natural numbers include 0 in the Chinese syllabus)."},{"key":"c","text":"{1, 2} = {2, 1}"},{"key":"d","text":"√2 ∉ ℚ"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: {0} has one element, 0; ∅ is not it.

Why not the others:
- **B:** True: ℕ = {0, 1, 2, …}.
- **C:** True: Order does not matter.
- **D:** True: √2 is irrational.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"{0} = ∅"},{"key":"b","text":"0 ∈ ℕ (natural numbers include 0 in the Chinese syllabus)."},{"key":"c","text":"π ∈ ℚ"},{"key":"d","text":"−1 ∈ ℕ"}]$j$::jsonb, 'engine:PD.M1.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"{0} = ∅"},{"key":"b","text":"0 ∈ ℕ (natural numbers include 0 in the Chinese syllabus)."},{"key":"c","text":"π ∈ ℚ"},{"key":"d","text":"−1 ∈ ℕ"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: ℕ = {0, 1, 2, …}.

Why not the others:
- **A:** False: {0} has one element.
- **C:** False: π is irrational.
- **D:** False: Natural numbers are ≥ 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"√2 ∉ ℚ"},{"key":"b","text":"0 ∈ ℕ (natural numbers include 0 in the Chinese syllabus)."},{"key":"c","text":"{0} = ∅"},{"key":"d","text":"{1, 2} = {2, 1}"}]$j$::jsonb, 'engine:PD.M1.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"√2 ∉ ℚ"},{"key":"b","text":"0 ∈ ℕ (natural numbers include 0 in the Chinese syllabus)."},{"key":"c","text":"{0} = ∅"},{"key":"d","text":"{1, 2} = {2, 1}"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: {0} has one element.

Why not the others:
- **A:** True: √2 is irrational.
- **B:** True: ℕ = {0, 1, 2, …}.
- **D:** True: Order does not matter.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−1 ∈ ℕ"},{"key":"b","text":"∅ ⊆ A for every set A."},{"key":"c","text":"π ∈ ℚ"},{"key":"d","text":"{0} = ∅"}]$j$::jsonb, 'engine:PD.M1.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"−1 ∈ ℕ"},{"key":"b","text":"∅ ⊆ A for every set A."},{"key":"c","text":"π ∈ ℚ"},{"key":"d","text":"{0} = ∅"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: The empty set is a subset of every set.

Why not the others:
- **A:** False: Natural numbers are ≥ 0.
- **C:** False: π is irrational.
- **D:** False: {0} has one element.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0 ∈ ℕ (natural numbers include 0 in the Chinese syllabus)."},{"key":"b","text":"−1 ∈ ℕ"},{"key":"c","text":"∅ ⊆ A for every set A."},{"key":"d","text":"√2 ∉ ℚ"}]$j$::jsonb, 'engine:PD.M1.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"0 ∈ ℕ (natural numbers include 0 in the Chinese syllabus)."},{"key":"b","text":"−1 ∈ ℕ"},{"key":"c","text":"∅ ⊆ A for every set A."},{"key":"d","text":"√2 ∉ ℚ"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Natural numbers are ≥ 0.

Why not the others:
- **A:** True: ℕ = {0, 1, 2, …}.
- **C:** True: The empty set is a subset of every set.
- **D:** True: √2 is irrational.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−1 ∈ ℕ"},{"key":"b","text":"π ∈ ℚ"},{"key":"c","text":"{1, 2} = {2, 1}"},{"key":"d","text":"{0} = ∅"}]$j$::jsonb, 'engine:PD.M1.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"−1 ∈ ℕ"},{"key":"b","text":"π ∈ ℚ"},{"key":"c","text":"{1, 2} = {2, 1}"},{"key":"d","text":"{0} = ∅"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Order does not matter.

Why not the others:
- **A:** False: Natural numbers are ≥ 0.
- **B:** False: π is irrational.
- **D:** False: {0} has one element.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"π ∈ ℚ"},{"key":"b","text":"−1 ∈ ℕ"},{"key":"c","text":"∅ ⊆ A for every set A."},{"key":"d","text":"∅ ∈ {0}"}]$j$::jsonb, 'engine:PD.M1.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"π ∈ ℚ"},{"key":"b","text":"−1 ∈ ℕ"},{"key":"c","text":"∅ ⊆ A for every set A."},{"key":"d","text":"∅ ∈ {0}"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: The empty set is a subset of every set.

Why not the others:
- **A:** False: π is irrational.
- **B:** False: Natural numbers are ≥ 0.
- **D:** False: {0} has one element, 0; ∅ is not it.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"∅ ∈ {0}"},{"key":"b","text":"0 ∈ ℕ (natural numbers include 0 in the Chinese syllabus)."},{"key":"c","text":"−1 ∈ ℕ"},{"key":"d","text":"π ∈ ℚ"}]$j$::jsonb, 'engine:PD.M1.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"∅ ∈ {0}"},{"key":"b","text":"0 ∈ ℕ (natural numbers include 0 in the Chinese syllabus)."},{"key":"c","text":"−1 ∈ ℕ"},{"key":"d","text":"π ∈ ℚ"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: ℕ = {0, 1, 2, …}.

Why not the others:
- **A:** False: {0} has one element, 0; ∅ is not it.
- **C:** False: Natural numbers are ≥ 0.
- **D:** False: π is irrational.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"π ∈ ℚ"},{"key":"b","text":"{0} = ∅"},{"key":"c","text":"∅ ∈ {0}"},{"key":"d","text":"√2 ∉ ℚ"}]$j$::jsonb, 'engine:PD.M1.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"π ∈ ℚ"},{"key":"b","text":"{0} = ∅"},{"key":"c","text":"∅ ∈ {0}"},{"key":"d","text":"√2 ∉ ℚ"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: √2 is irrational.

Why not the others:
- **A:** False: π is irrational.
- **B:** False: {0} has one element.
- **C:** False: {0} has one element, 0; ∅ is not it.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"∅ ⊆ A for every set A."},{"key":"b","text":"0 ∈ ℕ (natural numbers include 0 in the Chinese syllabus)."},{"key":"c","text":"−1 ∈ ℕ"},{"key":"d","text":"{1, 2} = {2, 1}"}]$j$::jsonb, 'engine:PD.M1.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"∅ ⊆ A for every set A."},{"key":"b","text":"0 ∈ ℕ (natural numbers include 0 in the Chinese syllabus)."},{"key":"c","text":"−1 ∈ ℕ"},{"key":"d","text":"{1, 2} = {2, 1}"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Natural numbers are ≥ 0.

Why not the others:
- **A:** True: The empty set is a subset of every set.
- **B:** True: ℕ = {0, 1, 2, …}.
- **D:** True: Order does not matter.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−1 ∈ ℕ"},{"key":"b","text":"{0} = ∅"},{"key":"c","text":"0 ∈ ℕ (natural numbers include 0 in the Chinese syllabus)."},{"key":"d","text":"∅ ∈ {0}"}]$j$::jsonb, 'engine:PD.M1.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"−1 ∈ ℕ"},{"key":"b","text":"{0} = ∅"},{"key":"c","text":"0 ∈ ℕ (natural numbers include 0 in the Chinese syllabus)."},{"key":"d","text":"∅ ∈ {0}"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: ℕ = {0, 1, 2, …}.

Why not the others:
- **A:** False: Natural numbers are ≥ 0.
- **B:** False: {0} has one element.
- **D:** False: {0} has one element, 0; ∅ is not it.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"π ∈ ℚ"},{"key":"b","text":"{1, 2} = {2, 1}"},{"key":"c","text":"0 ∈ ℕ (natural numbers include 0 in the Chinese syllabus)."},{"key":"d","text":"∅ ⊆ A for every set A."}]$j$::jsonb, 'engine:PD.M1.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"π ∈ ℚ"},{"key":"b","text":"{1, 2} = {2, 1}"},{"key":"c","text":"0 ∈ ℕ (natural numbers include 0 in the Chinese syllabus)."},{"key":"d","text":"∅ ⊆ A for every set A."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: π is irrational.

Why not the others:
- **B:** True: Order does not matter.
- **C:** True: ℕ = {0, 1, 2, …}.
- **D:** True: The empty set is a subset of every set.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"π ∈ ℚ"},{"key":"b","text":"{1, 2} = {2, 1}"},{"key":"c","text":"∅ ∈ {0}"},{"key":"d","text":"−1 ∈ ℕ"}]$j$::jsonb, 'engine:PD.M1.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"π ∈ ℚ"},{"key":"b","text":"{1, 2} = {2, 1}"},{"key":"c","text":"∅ ∈ {0}"},{"key":"d","text":"−1 ∈ ℕ"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Order does not matter.

Why not the others:
- **A:** False: π is irrational.
- **C:** False: {0} has one element, 0; ∅ is not it.
- **D:** False: Natural numbers are ≥ 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"{0} = ∅"},{"key":"b","text":"∅ ∈ {0}"},{"key":"c","text":"−1 ∈ ℕ"},{"key":"d","text":"∅ ⊆ A for every set A."}]$j$::jsonb, 'engine:PD.M1.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"{0} = ∅"},{"key":"b","text":"∅ ∈ {0}"},{"key":"c","text":"−1 ∈ ℕ"},{"key":"d","text":"∅ ⊆ A for every set A."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: The empty set is a subset of every set.

Why not the others:
- **A:** False: {0} has one element.
- **B:** False: {0} has one element, 0; ∅ is not it.
- **C:** False: Natural numbers are ≥ 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"√2 ∉ ℚ"},{"key":"b","text":"{1, 2} = {2, 1}"},{"key":"c","text":"∅ ⊆ A for every set A."},{"key":"d","text":"π ∈ ℚ"}]$j$::jsonb, 'engine:PD.M1.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"√2 ∉ ℚ"},{"key":"b","text":"{1, 2} = {2, 1}"},{"key":"c","text":"∅ ⊆ A for every set A."},{"key":"d","text":"π ∈ ℚ"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: π is irrational.

Why not the others:
- **A:** True: √2 is irrational.
- **B:** True: Order does not matter.
- **C:** True: The empty set is a subset of every set.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"{0} = ∅"},{"key":"b","text":"0 ∈ ℕ (natural numbers include 0 in the Chinese syllabus)."},{"key":"c","text":"π ∈ ℚ"},{"key":"d","text":"∅ ∈ {0}"}]$j$::jsonb, 'engine:PD.M1.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"{0} = ∅"},{"key":"b","text":"0 ∈ ℕ (natural numbers include 0 in the Chinese syllabus)."},{"key":"c","text":"π ∈ ℚ"},{"key":"d","text":"∅ ∈ {0}"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: ℕ = {0, 1, 2, …}.

Why not the others:
- **A:** False: {0} has one element.
- **C:** False: π is irrational.
- **D:** False: {0} has one element, 0; ∅ is not it.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"√2 ∉ ℚ"},{"key":"b","text":"∅ ∈ {0}"},{"key":"c","text":"{0} = ∅"},{"key":"d","text":"−1 ∈ ℕ"}]$j$::jsonb, 'engine:PD.M1.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"√2 ∉ ℚ"},{"key":"b","text":"∅ ∈ {0}"},{"key":"c","text":"{0} = ∅"},{"key":"d","text":"−1 ∈ ℕ"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: √2 is irrational.

Why not the others:
- **B:** False: {0} has one element, 0; ∅ is not it.
- **C:** False: {0} has one element.
- **D:** False: Natural numbers are ≥ 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"{1, 2} = {2, 1}"},{"key":"b","text":"{0} = ∅"},{"key":"c","text":"∅ ∈ {0}"},{"key":"d","text":"−1 ∈ ℕ"}]$j$::jsonb, 'engine:PD.M1.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"{1, 2} = {2, 1}"},{"key":"b","text":"{0} = ∅"},{"key":"c","text":"∅ ∈ {0}"},{"key":"d","text":"−1 ∈ ℕ"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Order does not matter.

Why not the others:
- **B:** False: {0} has one element.
- **C:** False: {0} has one element, 0; ∅ is not it.
- **D:** False: Natural numbers are ≥ 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"{1, 2} = {2, 1}"},{"key":"b","text":"{0} = ∅"},{"key":"c","text":"∅ ∈ {0}"},{"key":"d","text":"π ∈ ℚ"}]$j$::jsonb, 'engine:PD.M1.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"{1, 2} = {2, 1}"},{"key":"b","text":"{0} = ∅"},{"key":"c","text":"∅ ∈ {0}"},{"key":"d","text":"π ∈ ℚ"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Order does not matter.

Why not the others:
- **B:** False: {0} has one element.
- **C:** False: {0} has one element, 0; ∅ is not it.
- **D:** False: π is irrational.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"√2 ∉ ℚ"},{"key":"b","text":"0 ∈ ℕ (natural numbers include 0 in the Chinese syllabus)."},{"key":"c","text":"{1, 2} = {2, 1}"},{"key":"d","text":"−1 ∈ ℕ"}]$j$::jsonb, 'engine:PD.M1.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"√2 ∉ ℚ"},{"key":"b","text":"0 ∈ ℕ (natural numbers include 0 in the Chinese syllabus)."},{"key":"c","text":"{1, 2} = {2, 1}"},{"key":"d","text":"−1 ∈ ℕ"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Natural numbers are ≥ 0.

Why not the others:
- **A:** True: √2 is irrational.
- **B:** True: ℕ = {0, 1, 2, …}.
- **C:** True: Order does not matter.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0 ∈ ℕ (natural numbers include 0 in the Chinese syllabus)."},{"key":"b","text":"∅ ⊆ A for every set A."},{"key":"c","text":"{1, 2} = {2, 1}"},{"key":"d","text":"∅ ∈ {0}"}]$j$::jsonb, 'engine:PD.M1.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"0 ∈ ℕ (natural numbers include 0 in the Chinese syllabus)."},{"key":"b","text":"∅ ⊆ A for every set A."},{"key":"c","text":"{1, 2} = {2, 1}"},{"key":"d","text":"∅ ∈ {0}"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: {0} has one element, 0; ∅ is not it.

Why not the others:
- **A:** True: ℕ = {0, 1, 2, …}.
- **B:** True: The empty set is a subset of every set.
- **C:** True: Order does not matter.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"∅ ⊆ A for every set A."},{"key":"b","text":"0 ∈ ℕ (natural numbers include 0 in the Chinese syllabus)."},{"key":"c","text":"√2 ∉ ℚ"},{"key":"d","text":"{0} = ∅"}]$j$::jsonb, 'engine:PD.M1.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"∅ ⊆ A for every set A."},{"key":"b","text":"0 ∈ ℕ (natural numbers include 0 in the Chinese syllabus)."},{"key":"c","text":"√2 ∉ ℚ"},{"key":"d","text":"{0} = ∅"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: {0} has one element.

Why not the others:
- **A:** True: The empty set is a subset of every set.
- **B:** True: ℕ = {0, 1, 2, …}.
- **C:** True: √2 is irrational.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"∅ ⊆ A for every set A."},{"key":"b","text":"0 ∈ ℕ (natural numbers include 0 in the Chinese syllabus)."},{"key":"c","text":"π ∈ ℚ"},{"key":"d","text":"√2 ∉ ℚ"}]$j$::jsonb, 'engine:PD.M1.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"∅ ⊆ A for every set A."},{"key":"b","text":"0 ∈ ℕ (natural numbers include 0 in the Chinese syllabus)."},{"key":"c","text":"π ∈ ℚ"},{"key":"d","text":"√2 ∉ ℚ"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: π is irrational.

Why not the others:
- **A:** True: The empty set is a subset of every set.
- **B:** True: ℕ = {0, 1, 2, …}.
- **D:** True: √2 is irrational.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"{0} = ∅"},{"key":"b","text":"{1, 2} = {2, 1}"},{"key":"c","text":"∅ ⊆ A for every set A."},{"key":"d","text":"√2 ∉ ℚ"}]$j$::jsonb, 'engine:PD.M1.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"{0} = ∅"},{"key":"b","text":"{1, 2} = {2, 1}"},{"key":"c","text":"∅ ⊆ A for every set A."},{"key":"d","text":"√2 ∉ ℚ"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: {0} has one element.

Why not the others:
- **B:** True: Order does not matter.
- **C:** True: The empty set is a subset of every set.
- **D:** True: √2 is irrational.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−1 ∈ ℕ"},{"key":"b","text":"√2 ∉ ℚ"},{"key":"c","text":"∅ ⊆ A for every set A."},{"key":"d","text":"{1, 2} = {2, 1}"}]$j$::jsonb, 'engine:PD.M1.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"−1 ∈ ℕ"},{"key":"b","text":"√2 ∉ ℚ"},{"key":"c","text":"∅ ⊆ A for every set A."},{"key":"d","text":"{1, 2} = {2, 1}"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Natural numbers are ≥ 0.

Why not the others:
- **B:** True: √2 is irrational.
- **C:** True: The empty set is a subset of every set.
- **D:** True: Order does not matter.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"π ∈ ℚ"},{"key":"b","text":"0 ∈ ℕ (natural numbers include 0 in the Chinese syllabus)."},{"key":"c","text":"{1, 2} = {2, 1}"},{"key":"d","text":"√2 ∉ ℚ"}]$j$::jsonb, 'engine:PD.M1.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"π ∈ ℚ"},{"key":"b","text":"0 ∈ ℕ (natural numbers include 0 in the Chinese syllabus)."},{"key":"c","text":"{1, 2} = {2, 1}"},{"key":"d","text":"√2 ∉ ℚ"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: π is irrational.

Why not the others:
- **B:** True: ℕ = {0, 1, 2, …}.
- **C:** True: Order does not matter.
- **D:** True: √2 is irrational.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $\dfrac{x - 2}{x - 4} > 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$x < 2$ or $x > 4$"},{"key":"b","text":"$2 < x < 4$"},{"key":"c","text":"$x > 4$"},{"key":"d","text":"$x \\le 2$ or $x > 4$"}]$j$::jsonb, 'engine:PD.M1.5.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $\dfrac{x - 2}{x - 4} > 0$.$j$ and x.options = $j$[{"key":"a","text":"$x < 2$ or $x > 4$"},{"key":"b","text":"$2 < x < 4$"},{"key":"c","text":"$x > 4$"},{"key":"d","text":"$x \\le 2$ or $x > 4$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Same sign as (x $- 2$)(x $- 4$) > 0.
Outside the roots: x < 2 or x > 4.

Why not the others:
- **B:** That is where the quotient is NEGATIVE.
- **C:** Both factors negative also gives a positive quotient.
- **D:** > 0 is strict: x = 2 gives 0.

> p/q > 0 ⇔ pq > 0 (q ≠ 0).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $\dfrac{x + 3}{x - 6} > 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$-3 < x < 6$"},{"key":"b","text":"$x > 6$"},{"key":"c","text":"$x \\le -3$ or $x > 6$"},{"key":"d","text":"$x < -3$ or $x > 6$"}]$j$::jsonb, 'engine:PD.M1.5.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $\dfrac{x + 3}{x - 6} > 0$.$j$ and x.options = $j$[{"key":"a","text":"$-3 < x < 6$"},{"key":"b","text":"$x > 6$"},{"key":"c","text":"$x \\le -3$ or $x > 6$"},{"key":"d","text":"$x < -3$ or $x > 6$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Same sign as (x $+ 3$)(x $- 6$) > 0.
Outside the roots: x < −3 or x > 6.

Why not the others:
- **A:** That is where the quotient is NEGATIVE.
- **B:** Both factors negative also gives a positive quotient.
- **C:** > 0 is strict: x = −3 gives 0.

> p/q > 0 ⇔ pq > 0 (q ≠ 0).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $\dfrac{x - 2}{x - 5} > 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$x > 5$"},{"key":"b","text":"$x < 2$ or $x > 5$"},{"key":"c","text":"$x \\le 2$ or $x > 5$"},{"key":"d","text":"$2 < x < 5$"}]$j$::jsonb, 'engine:PD.M1.5.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $\dfrac{x - 2}{x - 5} > 0$.$j$ and x.options = $j$[{"key":"a","text":"$x > 5$"},{"key":"b","text":"$x < 2$ or $x > 5$"},{"key":"c","text":"$x \\le 2$ or $x > 5$"},{"key":"d","text":"$2 < x < 5$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Same sign as (x $- 2$)(x $- 5$) > 0.
Outside the roots: x < 2 or x > 5.

Why not the others:
- **A:** Both factors negative also gives a positive quotient.
- **C:** > 0 is strict: x = 2 gives 0.
- **D:** That is where the quotient is NEGATIVE.

> p/q > 0 ⇔ pq > 0 (q ≠ 0).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $\dfrac{x + 2}{x - 7} > 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$x > 7$"},{"key":"b","text":"$x < -2$ or $x > 7$"},{"key":"c","text":"$x \\le -2$ or $x > 7$"},{"key":"d","text":"$-2 < x < 7$"}]$j$::jsonb, 'engine:PD.M1.5.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $\dfrac{x + 2}{x - 7} > 0$.$j$ and x.options = $j$[{"key":"a","text":"$x > 7$"},{"key":"b","text":"$x < -2$ or $x > 7$"},{"key":"c","text":"$x \\le -2$ or $x > 7$"},{"key":"d","text":"$-2 < x < 7$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Same sign as (x $+ 2$)(x $- 7$) > 0.
Outside the roots: x < −2 or x > 7.

Why not the others:
- **A:** Both factors negative also gives a positive quotient.
- **C:** > 0 is strict: x = −2 gives 0.
- **D:** That is where the quotient is NEGATIVE.

> p/q > 0 ⇔ pq > 0 (q ≠ 0).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $\dfrac{x + 4}{x - 3} > 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$x > 3$"},{"key":"b","text":"$x < -4$ or $x > 3$"},{"key":"c","text":"$x \\le -4$ or $x > 3$"},{"key":"d","text":"$-4 < x < 3$"}]$j$::jsonb, 'engine:PD.M1.5.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $\dfrac{x + 4}{x - 3} > 0$.$j$ and x.options = $j$[{"key":"a","text":"$x > 3$"},{"key":"b","text":"$x < -4$ or $x > 3$"},{"key":"c","text":"$x \\le -4$ or $x > 3$"},{"key":"d","text":"$-4 < x < 3$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Same sign as (x $+ 4$)(x $- 3$) > 0.
Outside the roots: x < −4 or x > 3.

Why not the others:
- **A:** Both factors negative also gives a positive quotient.
- **C:** > 0 is strict: x = −4 gives 0.
- **D:** That is where the quotient is NEGATIVE.

> p/q > 0 ⇔ pq > 0 (q ≠ 0).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $\dfrac{x + 0}{x - 3} > 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$x \\le 0$ or $x > 3$"},{"key":"b","text":"$x < 0$ or $x > 3$"},{"key":"c","text":"$x > 3$"},{"key":"d","text":"$0 < x < 3$"}]$j$::jsonb, 'engine:PD.M1.5.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $\dfrac{x + 0}{x - 3} > 0$.$j$ and x.options = $j$[{"key":"a","text":"$x \\le 0$ or $x > 3$"},{"key":"b","text":"$x < 0$ or $x > 3$"},{"key":"c","text":"$x > 3$"},{"key":"d","text":"$0 < x < 3$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Same sign as (x $+ 0$)(x $- 3$) > 0.
Outside the roots: x < 0 or x > 3.

Why not the others:
- **A:** > 0 is strict: x = 0 gives 0.
- **C:** Both factors negative also gives a positive quotient.
- **D:** That is where the quotient is NEGATIVE.

> p/q > 0 ⇔ pq > 0 (q ≠ 0).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $\dfrac{x - 1}{x - 7} > 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$1 < x < 7$"},{"key":"b","text":"$x \\le 1$ or $x > 7$"},{"key":"c","text":"$x < 1$ or $x > 7$"},{"key":"d","text":"$x > 7$"}]$j$::jsonb, 'engine:PD.M1.5.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $\dfrac{x - 1}{x - 7} > 0$.$j$ and x.options = $j$[{"key":"a","text":"$1 < x < 7$"},{"key":"b","text":"$x \\le 1$ or $x > 7$"},{"key":"c","text":"$x < 1$ or $x > 7$"},{"key":"d","text":"$x > 7$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Same sign as (x $- 1$)(x $- 7$) > 0.
Outside the roots: x < 1 or x > 7.

Why not the others:
- **A:** That is where the quotient is NEGATIVE.
- **B:** > 0 is strict: x = 1 gives 0.
- **D:** Both factors negative also gives a positive quotient.

> p/q > 0 ⇔ pq > 0 (q ≠ 0).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $\dfrac{x + 3}{x - 7} > 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$x \\le -3$ or $x > 7$"},{"key":"b","text":"$-3 < x < 7$"},{"key":"c","text":"$x < -3$ or $x > 7$"},{"key":"d","text":"$x > 7$"}]$j$::jsonb, 'engine:PD.M1.5.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $\dfrac{x + 3}{x - 7} > 0$.$j$ and x.options = $j$[{"key":"a","text":"$x \\le -3$ or $x > 7$"},{"key":"b","text":"$-3 < x < 7$"},{"key":"c","text":"$x < -3$ or $x > 7$"},{"key":"d","text":"$x > 7$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Same sign as (x $+ 3$)(x $- 7$) > 0.
Outside the roots: x < −3 or x > 7.

Why not the others:
- **A:** > 0 is strict: x = −3 gives 0.
- **B:** That is where the quotient is NEGATIVE.
- **D:** Both factors negative also gives a positive quotient.

> p/q > 0 ⇔ pq > 0 (q ≠ 0).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $\dfrac{x - 1}{x - 6} > 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$x > 6$"},{"key":"b","text":"$1 < x < 6$"},{"key":"c","text":"$x \\le 1$ or $x > 6$"},{"key":"d","text":"$x < 1$ or $x > 6$"}]$j$::jsonb, 'engine:PD.M1.5.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $\dfrac{x - 1}{x - 6} > 0$.$j$ and x.options = $j$[{"key":"a","text":"$x > 6$"},{"key":"b","text":"$1 < x < 6$"},{"key":"c","text":"$x \\le 1$ or $x > 6$"},{"key":"d","text":"$x < 1$ or $x > 6$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Same sign as (x $- 1$)(x $- 6$) > 0.
Outside the roots: x < 1 or x > 6.

Why not the others:
- **A:** Both factors negative also gives a positive quotient.
- **B:** That is where the quotient is NEGATIVE.
- **C:** > 0 is strict: x = 1 gives 0.

> p/q > 0 ⇔ pq > 0 (q ≠ 0).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $\dfrac{x - 1}{x - 4} > 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$1 < x < 4$"},{"key":"b","text":"$x \\le 1$ or $x > 4$"},{"key":"c","text":"$x < 1$ or $x > 4$"},{"key":"d","text":"$x > 4$"}]$j$::jsonb, 'engine:PD.M1.5.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $\dfrac{x - 1}{x - 4} > 0$.$j$ and x.options = $j$[{"key":"a","text":"$1 < x < 4$"},{"key":"b","text":"$x \\le 1$ or $x > 4$"},{"key":"c","text":"$x < 1$ or $x > 4$"},{"key":"d","text":"$x > 4$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Same sign as (x $- 1$)(x $- 4$) > 0.
Outside the roots: x < 1 or x > 4.

Why not the others:
- **A:** That is where the quotient is NEGATIVE.
- **B:** > 0 is strict: x = 1 gives 0.
- **D:** Both factors negative also gives a positive quotient.

> p/q > 0 ⇔ pq > 0 (q ≠ 0).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $\dfrac{x - 1}{x - 3} > 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$1 < x < 3$"},{"key":"b","text":"$x > 3$"},{"key":"c","text":"$x \\le 1$ or $x > 3$"},{"key":"d","text":"$x < 1$ or $x > 3$"}]$j$::jsonb, 'engine:PD.M1.5.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $\dfrac{x - 1}{x - 3} > 0$.$j$ and x.options = $j$[{"key":"a","text":"$1 < x < 3$"},{"key":"b","text":"$x > 3$"},{"key":"c","text":"$x \\le 1$ or $x > 3$"},{"key":"d","text":"$x < 1$ or $x > 3$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Same sign as (x $- 1$)(x $- 3$) > 0.
Outside the roots: x < 1 or x > 3.

Why not the others:
- **A:** That is where the quotient is NEGATIVE.
- **B:** Both factors negative also gives a positive quotient.
- **C:** > 0 is strict: x = 1 gives 0.

> p/q > 0 ⇔ pq > 0 (q ≠ 0).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $\dfrac{x + 1}{x - 5} > 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$x < -1$ or $x > 5$"},{"key":"b","text":"$x > 5$"},{"key":"c","text":"$-1 < x < 5$"},{"key":"d","text":"$x \\le -1$ or $x > 5$"}]$j$::jsonb, 'engine:PD.M1.5.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Solve $\dfrac{x + 1}{x - 5} > 0$.$j$ and x.options = $j$[{"key":"a","text":"$x < -1$ or $x > 5$"},{"key":"b","text":"$x > 5$"},{"key":"c","text":"$-1 < x < 5$"},{"key":"d","text":"$x \\le -1$ or $x > 5$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Same sign as (x $+ 1$)(x $- 5$) > 0.
Outside the roots: x < −1 or x > 5.

Why not the others:
- **B:** Both factors negative also gives a positive quotient.
- **C:** That is where the quotient is NEGATIVE.
- **D:** > 0 is strict: x = −1 gives 0.

> p/q > 0 ⇔ pq > 0 (q ≠ 0).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$“x > 2” is what kind of condition for “x > 1”?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"neither"},{"key":"b","text":"necessary and sufficient"},{"key":"c","text":"sufficient but not necessary"},{"key":"d","text":"necessary but not sufficient"}]$j$::jsonb, 'engine:PD.M1.6.q010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$“x > 2” is what kind of condition for “x > 1”?$j$ and x.options = $j$[{"key":"a","text":"neither"},{"key":"b","text":"necessary and sufficient"},{"key":"c","text":"sufficient but not necessary"},{"key":"d","text":"necessary but not sufficient"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$x > 2 ⇒ x > 1, but not conversely.

Why not the others:
- **A:** x > 2 ⇒ x > 1 holds.
- **B:** One direction fails.
- **D:** x > 1 does not force x > 2 (e.g. 1.5).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the domain of $y = \sqrt{x - 2} + \dfrac{1}{x - 3}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$[2, +\\infty)$"},{"key":"b","text":"$(2, 3) \\cup (3, +\\infty)$"},{"key":"c","text":"$[2, 3) \\cup (3, +\\infty)$"},{"key":"d","text":"$(-\\infty, 2]$"}]$j$::jsonb, 'engine:PD.M2.1.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the domain of $y = \sqrt{x - 2} + \dfrac{1}{x - 3}$.$j$ and x.options = $j$[{"key":"a","text":"$[2, +\\infty)$"},{"key":"b","text":"$(2, 3) \\cup (3, +\\infty)$"},{"key":"c","text":"$[2, 3) \\cup (3, +\\infty)$"},{"key":"d","text":"$(-\\infty, 2]$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$x − 2 ≥ 0 and x ≠ 3.
[2, 3) ∪ (3, +∞).

Why not the others:
- **A:** x = 3 makes the denominator 0.
- **B:** √0 is fine: x = 2 is allowed.
- **D:** Need x − 2 ≥ 0.

> √: inside ≥ 0; fraction: denominator ≠ 0; log: inside > 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the domain of $y = \sqrt{x - 3} + \dfrac{1}{x - 6}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$[3, 6) \\cup (6, +\\infty)$"},{"key":"b","text":"$[3, +\\infty)$"},{"key":"c","text":"$(-\\infty, 3]$"},{"key":"d","text":"$(3, 6) \\cup (6, +\\infty)$"}]$j$::jsonb, 'engine:PD.M2.1.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the domain of $y = \sqrt{x - 3} + \dfrac{1}{x - 6}$.$j$ and x.options = $j$[{"key":"a","text":"$[3, 6) \\cup (6, +\\infty)$"},{"key":"b","text":"$[3, +\\infty)$"},{"key":"c","text":"$(-\\infty, 3]$"},{"key":"d","text":"$(3, 6) \\cup (6, +\\infty)$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$x − 3 ≥ 0 and x ≠ 6.
[3, 6) ∪ (6, +∞).

Why not the others:
- **B:** x = 6 makes the denominator 0.
- **C:** Need x − 3 ≥ 0.
- **D:** √0 is fine: x = 3 is allowed.

> √: inside ≥ 0; fraction: denominator ≠ 0; log: inside > 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the domain of $y = \sqrt{x - 1} + \dfrac{1}{x - 5}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$(-\\infty, 1]$"},{"key":"b","text":"$(1, 5) \\cup (5, +\\infty)$"},{"key":"c","text":"$[1, 5) \\cup (5, +\\infty)$"},{"key":"d","text":"$[1, +\\infty)$"}]$j$::jsonb, 'engine:PD.M2.1.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the domain of $y = \sqrt{x - 1} + \dfrac{1}{x - 5}$.$j$ and x.options = $j$[{"key":"a","text":"$(-\\infty, 1]$"},{"key":"b","text":"$(1, 5) \\cup (5, +\\infty)$"},{"key":"c","text":"$[1, 5) \\cup (5, +\\infty)$"},{"key":"d","text":"$[1, +\\infty)$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$x − 1 ≥ 0 and x ≠ 5.
[1, 5) ∪ (5, +∞).

Why not the others:
- **A:** Need x − 1 ≥ 0.
- **B:** √0 is fine: x = 1 is allowed.
- **D:** x = 5 makes the denominator 0.

> √: inside ≥ 0; fraction: denominator ≠ 0; log: inside > 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the domain of $y = \sqrt{x - 4} + \dfrac{1}{x - 6}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$[4, +\\infty)$"},{"key":"b","text":"$(4, 6) \\cup (6, +\\infty)$"},{"key":"c","text":"$[4, 6) \\cup (6, +\\infty)$"},{"key":"d","text":"$(-\\infty, 4]$"}]$j$::jsonb, 'engine:PD.M2.1.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the domain of $y = \sqrt{x - 4} + \dfrac{1}{x - 6}$.$j$ and x.options = $j$[{"key":"a","text":"$[4, +\\infty)$"},{"key":"b","text":"$(4, 6) \\cup (6, +\\infty)$"},{"key":"c","text":"$[4, 6) \\cup (6, +\\infty)$"},{"key":"d","text":"$(-\\infty, 4]$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$x − 4 ≥ 0 and x ≠ 6.
[4, 6) ∪ (6, +∞).

Why not the others:
- **A:** x = 6 makes the denominator 0.
- **B:** √0 is fine: x = 4 is allowed.
- **D:** Need x − 4 ≥ 0.

> √: inside ≥ 0; fraction: denominator ≠ 0; log: inside > 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the domain of $y = \sqrt{x - 1} + \dfrac{1}{x - 3}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$(-\\infty, 1]$"},{"key":"b","text":"$(1, 3) \\cup (3, +\\infty)$"},{"key":"c","text":"$[1, 3) \\cup (3, +\\infty)$"},{"key":"d","text":"$[1, +\\infty)$"}]$j$::jsonb, 'engine:PD.M2.1.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the domain of $y = \sqrt{x - 1} + \dfrac{1}{x - 3}$.$j$ and x.options = $j$[{"key":"a","text":"$(-\\infty, 1]$"},{"key":"b","text":"$(1, 3) \\cup (3, +\\infty)$"},{"key":"c","text":"$[1, 3) \\cup (3, +\\infty)$"},{"key":"d","text":"$[1, +\\infty)$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$x − 1 ≥ 0 and x ≠ 3.
[1, 3) ∪ (3, +∞).

Why not the others:
- **A:** Need x − 1 ≥ 0.
- **B:** √0 is fine: x = 1 is allowed.
- **D:** x = 3 makes the denominator 0.

> √: inside ≥ 0; fraction: denominator ≠ 0; log: inside > 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the domain of $y = \sqrt{x - 4} + \dfrac{1}{x - 5}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$(4, 5) \\cup (5, +\\infty)$"},{"key":"b","text":"$[4, 5) \\cup (5, +\\infty)$"},{"key":"c","text":"$(-\\infty, 4]$"},{"key":"d","text":"$[4, +\\infty)$"}]$j$::jsonb, 'engine:PD.M2.1.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the domain of $y = \sqrt{x - 4} + \dfrac{1}{x - 5}$.$j$ and x.options = $j$[{"key":"a","text":"$(4, 5) \\cup (5, +\\infty)$"},{"key":"b","text":"$[4, 5) \\cup (5, +\\infty)$"},{"key":"c","text":"$(-\\infty, 4]$"},{"key":"d","text":"$[4, +\\infty)$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$x − 4 ≥ 0 and x ≠ 5.
[4, 5) ∪ (5, +∞).

Why not the others:
- **A:** √0 is fine: x = 4 is allowed.
- **C:** Need x − 4 ≥ 0.
- **D:** x = 5 makes the denominator 0.

> √: inside ≥ 0; fraction: denominator ≠ 0; log: inside > 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the domain of $y = \sqrt{x - 1} + \dfrac{1}{x - 6}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$[1, +\\infty)$"},{"key":"b","text":"$(-\\infty, 1]$"},{"key":"c","text":"$(1, 6) \\cup (6, +\\infty)$"},{"key":"d","text":"$[1, 6) \\cup (6, +\\infty)$"}]$j$::jsonb, 'engine:PD.M2.1.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the domain of $y = \sqrt{x - 1} + \dfrac{1}{x - 6}$.$j$ and x.options = $j$[{"key":"a","text":"$[1, +\\infty)$"},{"key":"b","text":"$(-\\infty, 1]$"},{"key":"c","text":"$(1, 6) \\cup (6, +\\infty)$"},{"key":"d","text":"$[1, 6) \\cup (6, +\\infty)$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$x − 1 ≥ 0 and x ≠ 6.
[1, 6) ∪ (6, +∞).

Why not the others:
- **A:** x = 6 makes the denominator 0.
- **B:** Need x − 1 ≥ 0.
- **C:** √0 is fine: x = 1 is allowed.

> √: inside ≥ 0; fraction: denominator ≠ 0; log: inside > 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the domain of $y = \sqrt{x - 2} + \dfrac{1}{x - 6}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$(2, 6) \\cup (6, +\\infty)$"},{"key":"b","text":"$[2, +\\infty)$"},{"key":"c","text":"$(-\\infty, 2]$"},{"key":"d","text":"$[2, 6) \\cup (6, +\\infty)$"}]$j$::jsonb, 'engine:PD.M2.1.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the domain of $y = \sqrt{x - 2} + \dfrac{1}{x - 6}$.$j$ and x.options = $j$[{"key":"a","text":"$(2, 6) \\cup (6, +\\infty)$"},{"key":"b","text":"$[2, +\\infty)$"},{"key":"c","text":"$(-\\infty, 2]$"},{"key":"d","text":"$[2, 6) \\cup (6, +\\infty)$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$x − 2 ≥ 0 and x ≠ 6.
[2, 6) ∪ (6, +∞).

Why not the others:
- **A:** √0 is fine: x = 2 is allowed.
- **B:** x = 6 makes the denominator 0.
- **C:** Need x − 2 ≥ 0.

> √: inside ≥ 0; fraction: denominator ≠ 0; log: inside > 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the domain of $y = \sqrt{x - 1} + \dfrac{1}{x - 4}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$[1, +\\infty)$"},{"key":"b","text":"$[1, 4) \\cup (4, +\\infty)$"},{"key":"c","text":"$(1, 4) \\cup (4, +\\infty)$"},{"key":"d","text":"$(-\\infty, 1]$"}]$j$::jsonb, 'engine:PD.M2.1.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the domain of $y = \sqrt{x - 1} + \dfrac{1}{x - 4}$.$j$ and x.options = $j$[{"key":"a","text":"$[1, +\\infty)$"},{"key":"b","text":"$[1, 4) \\cup (4, +\\infty)$"},{"key":"c","text":"$(1, 4) \\cup (4, +\\infty)$"},{"key":"d","text":"$(-\\infty, 1]$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$x − 1 ≥ 0 and x ≠ 4.
[1, 4) ∪ (4, +∞).

Why not the others:
- **A:** x = 4 makes the denominator 0.
- **C:** √0 is fine: x = 1 is allowed.
- **D:** Need x − 1 ≥ 0.

> √: inside ≥ 0; fraction: denominator ≠ 0; log: inside > 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the domain of $y = \sqrt{x - 3} + \dfrac{1}{x - 4}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$[3, +\\infty)$"},{"key":"b","text":"$(-\\infty, 3]$"},{"key":"c","text":"$(3, 4) \\cup (4, +\\infty)$"},{"key":"d","text":"$[3, 4) \\cup (4, +\\infty)$"}]$j$::jsonb, 'engine:PD.M2.1.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the domain of $y = \sqrt{x - 3} + \dfrac{1}{x - 4}$.$j$ and x.options = $j$[{"key":"a","text":"$[3, +\\infty)$"},{"key":"b","text":"$(-\\infty, 3]$"},{"key":"c","text":"$(3, 4) \\cup (4, +\\infty)$"},{"key":"d","text":"$[3, 4) \\cup (4, +\\infty)$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$x − 3 ≥ 0 and x ≠ 4.
[3, 4) ∪ (4, +∞).

Why not the others:
- **A:** x = 4 makes the denominator 0.
- **B:** Need x − 3 ≥ 0.
- **C:** √0 is fine: x = 3 is allowed.

> √: inside ≥ 0; fraction: denominator ≠ 0; log: inside > 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the domain of $y = \sqrt{x - 2} + \dfrac{1}{x - 5}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$[2, +\\infty)$"},{"key":"b","text":"$(-\\infty, 2]$"},{"key":"c","text":"$[2, 5) \\cup (5, +\\infty)$"},{"key":"d","text":"$(2, 5) \\cup (5, +\\infty)$"}]$j$::jsonb, 'engine:PD.M2.1.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the domain of $y = \sqrt{x - 2} + \dfrac{1}{x - 5}$.$j$ and x.options = $j$[{"key":"a","text":"$[2, +\\infty)$"},{"key":"b","text":"$(-\\infty, 2]$"},{"key":"c","text":"$[2, 5) \\cup (5, +\\infty)$"},{"key":"d","text":"$(2, 5) \\cup (5, +\\infty)$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$x − 2 ≥ 0 and x ≠ 5.
[2, 5) ∪ (5, +∞).

Why not the others:
- **A:** x = 5 makes the denominator 0.
- **B:** Need x − 2 ≥ 0.
- **D:** √0 is fine: x = 2 is allowed.

> √: inside ≥ 0; fraction: denominator ≠ 0; log: inside > 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the domain of $y = \sqrt{x - 3} + \dfrac{1}{x - 5}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$[3, 5) \\cup (5, +\\infty)$"},{"key":"b","text":"$(-\\infty, 3]$"},{"key":"c","text":"$[3, +\\infty)$"},{"key":"d","text":"$(3, 5) \\cup (5, +\\infty)$"}]$j$::jsonb, 'engine:PD.M2.1.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the domain of $y = \sqrt{x - 3} + \dfrac{1}{x - 5}$.$j$ and x.options = $j$[{"key":"a","text":"$[3, 5) \\cup (5, +\\infty)$"},{"key":"b","text":"$(-\\infty, 3]$"},{"key":"c","text":"$[3, +\\infty)$"},{"key":"d","text":"$(3, 5) \\cup (5, +\\infty)$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$x − 3 ≥ 0 and x ≠ 5.
[3, 5) ∪ (5, +∞).

Why not the others:
- **B:** Need x − 3 ≥ 0.
- **C:** x = 5 makes the denominator 0.
- **D:** √0 is fine: x = 3 is allowed.

> √: inside ≥ 0; fraction: denominator ≠ 0; log: inside > 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which function is EVEN?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"y = x³"},{"key":"b","text":"y = 1/x"},{"key":"c","text":"y = x²"},{"key":"d","text":"y = x³ − x"}]$j$::jsonb, 'engine:PD.M2.3.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which function is EVEN?$j$ and x.options = $j$[{"key":"a","text":"y = x³"},{"key":"b","text":"y = 1/x"},{"key":"c","text":"y = x²"},{"key":"d","text":"y = x³ − x"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Even: (−x)² = x².

Why not the others:
- **A:** True: (−x)³ = −x³.
- **B:** True: 1/(−x) = −1/x.
- **D:** True: Each term odd.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which function is EVEN?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"y = x³"},{"key":"b","text":"y = |x|"},{"key":"c","text":"y = 1/x"},{"key":"d","text":"y = x³ − x"}]$j$::jsonb, 'engine:PD.M2.3.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which function is EVEN?$j$ and x.options = $j$[{"key":"a","text":"y = x³"},{"key":"b","text":"y = |x|"},{"key":"c","text":"y = 1/x"},{"key":"d","text":"y = x³ − x"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Even.

Why not the others:
- **A:** True: (−x)³ = −x³.
- **C:** True: 1/(−x) = −1/x.
- **D:** True: Each term odd.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which function is ODD?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"y = 1/x"},{"key":"b","text":"y = x²"},{"key":"c","text":"y = x⁴ + 1"},{"key":"d","text":"y = cos x"}]$j$::jsonb, 'engine:PD.M2.3.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which function is ODD?$j$ and x.options = $j$[{"key":"a","text":"y = 1/x"},{"key":"b","text":"y = x²"},{"key":"c","text":"y = x⁴ + 1"},{"key":"d","text":"y = cos x"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: 1/(−x) = −1/x.

Why not the others:
- **B:** False: Even: (−x)² = x².
- **C:** False: Even.
- **D:** False: Even.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which function is ODD?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"y = x⁴ + 1"},{"key":"b","text":"y = x²"},{"key":"c","text":"y = |x|"},{"key":"d","text":"y = sin x"}]$j$::jsonb, 'engine:PD.M2.3.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which function is ODD?$j$ and x.options = $j$[{"key":"a","text":"y = x⁴ + 1"},{"key":"b","text":"y = x²"},{"key":"c","text":"y = |x|"},{"key":"d","text":"y = sin x"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: sin(−x) = −sin x.

Why not the others:
- **A:** False: Even.
- **B:** False: Even: (−x)² = x².
- **C:** False: Even.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which function is ODD?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"y = x²"},{"key":"b","text":"y = |x|"},{"key":"c","text":"y = 1/x"},{"key":"d","text":"y = cos x"}]$j$::jsonb, 'engine:PD.M2.3.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which function is ODD?$j$ and x.options = $j$[{"key":"a","text":"y = x²"},{"key":"b","text":"y = |x|"},{"key":"c","text":"y = 1/x"},{"key":"d","text":"y = cos x"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: 1/(−x) = −1/x.

Why not the others:
- **A:** False: Even: (−x)² = x².
- **B:** False: Even.
- **D:** False: Even.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which function is ODD?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"y = x⁴ + 1"},{"key":"b","text":"y = 1/x"},{"key":"c","text":"y = |x|"},{"key":"d","text":"y = cos x"}]$j$::jsonb, 'engine:PD.M2.3.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which function is ODD?$j$ and x.options = $j$[{"key":"a","text":"y = x⁴ + 1"},{"key":"b","text":"y = 1/x"},{"key":"c","text":"y = |x|"},{"key":"d","text":"y = cos x"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: 1/(−x) = −1/x.

Why not the others:
- **A:** False: Even.
- **C:** False: Even.
- **D:** False: Even.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which function is ODD?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"y = sin x"},{"key":"b","text":"y = x²"},{"key":"c","text":"y = cos x"},{"key":"d","text":"y = |x|"}]$j$::jsonb, 'engine:PD.M2.3.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which function is ODD?$j$ and x.options = $j$[{"key":"a","text":"y = sin x"},{"key":"b","text":"y = x²"},{"key":"c","text":"y = cos x"},{"key":"d","text":"y = |x|"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: sin(−x) = −sin x.

Why not the others:
- **B:** False: Even: (−x)² = x².
- **C:** False: Even.
- **D:** False: Even.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which function is EVEN?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"y = x³"},{"key":"b","text":"y = cos x"},{"key":"c","text":"y = sin x"},{"key":"d","text":"y = x³ − x"}]$j$::jsonb, 'engine:PD.M2.3.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which function is EVEN?$j$ and x.options = $j$[{"key":"a","text":"y = x³"},{"key":"b","text":"y = cos x"},{"key":"c","text":"y = sin x"},{"key":"d","text":"y = x³ − x"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Even.

Why not the others:
- **A:** True: (−x)³ = −x³.
- **C:** True: sin(−x) = −sin x.
- **D:** True: Each term odd.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which function is ODD?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"y = x³ − x"},{"key":"b","text":"y = x²"},{"key":"c","text":"y = |x|"},{"key":"d","text":"y = x⁴ + 1"}]$j$::jsonb, 'engine:PD.M2.3.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which function is ODD?$j$ and x.options = $j$[{"key":"a","text":"y = x³ − x"},{"key":"b","text":"y = x²"},{"key":"c","text":"y = |x|"},{"key":"d","text":"y = x⁴ + 1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Each term odd.

Why not the others:
- **B:** False: Even: (−x)² = x².
- **C:** False: Even.
- **D:** False: Even.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which function is ODD?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"y = x⁴ + 1"},{"key":"b","text":"y = x²"},{"key":"c","text":"y = cos x"},{"key":"d","text":"y = sin x"}]$j$::jsonb, 'engine:PD.M2.3.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which function is ODD?$j$ and x.options = $j$[{"key":"a","text":"y = x⁴ + 1"},{"key":"b","text":"y = x²"},{"key":"c","text":"y = cos x"},{"key":"d","text":"y = sin x"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: sin(−x) = −sin x.

Why not the others:
- **A:** False: Even.
- **B:** False: Even: (−x)² = x².
- **C:** False: Even.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which function is ODD?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"y = x²"},{"key":"b","text":"y = cos x"},{"key":"c","text":"y = x³"},{"key":"d","text":"y = x⁴ + 1"}]$j$::jsonb, 'engine:PD.M2.3.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which function is ODD?$j$ and x.options = $j$[{"key":"a","text":"y = x²"},{"key":"b","text":"y = cos x"},{"key":"c","text":"y = x³"},{"key":"d","text":"y = x⁴ + 1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: (−x)³ = −x³.

Why not the others:
- **A:** False: Even: (−x)² = x².
- **B:** False: Even.
- **D:** False: Even.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which function is EVEN?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"y = x³ − x"},{"key":"b","text":"y = sin x"},{"key":"c","text":"y = 1/x"},{"key":"d","text":"y = x⁴ + 1"}]$j$::jsonb, 'engine:PD.M2.3.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which function is EVEN?$j$ and x.options = $j$[{"key":"a","text":"y = x³ − x"},{"key":"b","text":"y = sin x"},{"key":"c","text":"y = 1/x"},{"key":"d","text":"y = x⁴ + 1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Even.

Why not the others:
- **A:** True: Each term odd.
- **B:** True: sin(−x) = −sin x.
- **C:** True: 1/(−x) = −1/x.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which function is ODD?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"y = |x|"},{"key":"b","text":"y = cos x"},{"key":"c","text":"y = x³ − x"},{"key":"d","text":"y = x⁴ + 1"}]$j$::jsonb, 'engine:PD.M2.3.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which function is ODD?$j$ and x.options = $j$[{"key":"a","text":"y = |x|"},{"key":"b","text":"y = cos x"},{"key":"c","text":"y = x³ − x"},{"key":"d","text":"y = x⁴ + 1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Each term odd.

Why not the others:
- **A:** False: Even.
- **B:** False: Even.
- **D:** False: Even.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which function is EVEN?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"y = |x|"},{"key":"b","text":"y = x³ − x"},{"key":"c","text":"y = x³"},{"key":"d","text":"y = sin x"}]$j$::jsonb, 'engine:PD.M2.3.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which function is EVEN?$j$ and x.options = $j$[{"key":"a","text":"y = |x|"},{"key":"b","text":"y = x³ − x"},{"key":"c","text":"y = x³"},{"key":"d","text":"y = sin x"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Even.

Why not the others:
- **B:** True: Each term odd.
- **C:** True: (−x)³ = −x³.
- **D:** True: sin(−x) = −sin x.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which function is EVEN?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"y = 1/x"},{"key":"b","text":"y = sin x"},{"key":"c","text":"y = cos x"},{"key":"d","text":"y = x³ − x"}]$j$::jsonb, 'engine:PD.M2.3.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which function is EVEN?$j$ and x.options = $j$[{"key":"a","text":"y = 1/x"},{"key":"b","text":"y = sin x"},{"key":"c","text":"y = cos x"},{"key":"d","text":"y = x³ − x"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Even.

Why not the others:
- **A:** True: 1/(−x) = −1/x.
- **B:** True: sin(−x) = −sin x.
- **D:** True: Each term odd.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which function is ODD?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"y = x²"},{"key":"b","text":"y = cos x"},{"key":"c","text":"y = x⁴ + 1"},{"key":"d","text":"y = x³ − x"}]$j$::jsonb, 'engine:PD.M2.3.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which function is ODD?$j$ and x.options = $j$[{"key":"a","text":"y = x²"},{"key":"b","text":"y = cos x"},{"key":"c","text":"y = x⁴ + 1"},{"key":"d","text":"y = x³ − x"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Each term odd.

Why not the others:
- **A:** False: Even: (−x)² = x².
- **B:** False: Even.
- **C:** False: Even.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which function is EVEN?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"y = x⁴ + 1"},{"key":"b","text":"y = sin x"},{"key":"c","text":"y = x³"},{"key":"d","text":"y = x³ − x"}]$j$::jsonb, 'engine:PD.M2.3.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which function is EVEN?$j$ and x.options = $j$[{"key":"a","text":"y = x⁴ + 1"},{"key":"b","text":"y = sin x"},{"key":"c","text":"y = x³"},{"key":"d","text":"y = x³ − x"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Even.

Why not the others:
- **B:** True: sin(−x) = −sin x.
- **C:** True: (−x)³ = −x³.
- **D:** True: Each term odd.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which function is EVEN?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"y = x²"},{"key":"b","text":"y = x³"},{"key":"c","text":"y = x³ − x"},{"key":"d","text":"y = sin x"}]$j$::jsonb, 'engine:PD.M2.3.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which function is EVEN?$j$ and x.options = $j$[{"key":"a","text":"y = x²"},{"key":"b","text":"y = x³"},{"key":"c","text":"y = x³ − x"},{"key":"d","text":"y = sin x"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Even: (−x)² = x².

Why not the others:
- **B:** True: (−x)³ = −x³.
- **C:** True: Each term odd.
- **D:** True: sin(−x) = −sin x.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which function is EVEN?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"y = sin x"},{"key":"b","text":"y = 1/x"},{"key":"c","text":"y = x³ − x"},{"key":"d","text":"y = |x|"}]$j$::jsonb, 'engine:PD.M2.3.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which function is EVEN?$j$ and x.options = $j$[{"key":"a","text":"y = sin x"},{"key":"b","text":"y = 1/x"},{"key":"c","text":"y = x³ − x"},{"key":"d","text":"y = |x|"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Even.

Why not the others:
- **A:** True: sin(−x) = −sin x.
- **B:** True: 1/(−x) = −1/x.
- **C:** True: Each term odd.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which function is ODD?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"y = x³"},{"key":"b","text":"y = x⁴ + 1"},{"key":"c","text":"y = |x|"},{"key":"d","text":"y = x²"}]$j$::jsonb, 'engine:PD.M2.3.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which function is ODD?$j$ and x.options = $j$[{"key":"a","text":"y = x³"},{"key":"b","text":"y = x⁴ + 1"},{"key":"c","text":"y = |x|"},{"key":"d","text":"y = x²"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: (−x)³ = −x³.

Why not the others:
- **B:** False: Even.
- **C:** False: Even.
- **D:** False: Even: (−x)² = x².$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which function is ODD?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"y = sin x"},{"key":"b","text":"y = cos x"},{"key":"c","text":"y = x⁴ + 1"},{"key":"d","text":"y = |x|"}]$j$::jsonb, 'engine:PD.M2.3.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which function is ODD?$j$ and x.options = $j$[{"key":"a","text":"y = sin x"},{"key":"b","text":"y = cos x"},{"key":"c","text":"y = x⁴ + 1"},{"key":"d","text":"y = |x|"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: sin(−x) = −sin x.

Why not the others:
- **B:** False: Even.
- **C:** False: Even.
- **D:** False: Even.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which function is EVEN?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"y = x³"},{"key":"b","text":"y = x⁴ + 1"},{"key":"c","text":"y = x³ − x"},{"key":"d","text":"y = 1/x"}]$j$::jsonb, 'engine:PD.M2.3.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which function is EVEN?$j$ and x.options = $j$[{"key":"a","text":"y = x³"},{"key":"b","text":"y = x⁴ + 1"},{"key":"c","text":"y = x³ − x"},{"key":"d","text":"y = 1/x"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Even.

Why not the others:
- **A:** True: (−x)³ = −x³.
- **C:** True: Each term odd.
- **D:** True: 1/(−x) = −1/x.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which function is ODD?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"y = x²"},{"key":"b","text":"y = x⁴ + 1"},{"key":"c","text":"y = 1/x"},{"key":"d","text":"y = |x|"}]$j$::jsonb, 'engine:PD.M2.3.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which function is ODD?$j$ and x.options = $j$[{"key":"a","text":"y = x²"},{"key":"b","text":"y = x⁴ + 1"},{"key":"c","text":"y = 1/x"},{"key":"d","text":"y = |x|"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: 1/(−x) = −1/x.

Why not the others:
- **A:** False: Even: (−x)² = x².
- **B:** False: Even.
- **D:** False: Even.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which function is EVEN?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"y = sin x"},{"key":"b","text":"y = 1/x"},{"key":"c","text":"y = cos x"},{"key":"d","text":"y = x³"}]$j$::jsonb, 'engine:PD.M2.3.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which function is EVEN?$j$ and x.options = $j$[{"key":"a","text":"y = sin x"},{"key":"b","text":"y = 1/x"},{"key":"c","text":"y = cos x"},{"key":"d","text":"y = x³"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Even.

Why not the others:
- **A:** True: sin(−x) = −sin x.
- **B:** True: 1/(−x) = −1/x.
- **D:** True: (−x)³ = −x³.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which function is ODD?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"y = x³ − x"},{"key":"b","text":"y = x²"},{"key":"c","text":"y = |x|"},{"key":"d","text":"y = cos x"}]$j$::jsonb, 'engine:PD.M2.3.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which function is ODD?$j$ and x.options = $j$[{"key":"a","text":"y = x³ − x"},{"key":"b","text":"y = x²"},{"key":"c","text":"y = |x|"},{"key":"d","text":"y = cos x"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Each term odd.

Why not the others:
- **B:** False: Even: (−x)² = x².
- **C:** False: Even.
- **D:** False: Even.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which function is EVEN?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"y = 1/x"},{"key":"b","text":"y = cos x"},{"key":"c","text":"y = x³"},{"key":"d","text":"y = x³ − x"}]$j$::jsonb, 'engine:PD.M2.3.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which function is EVEN?$j$ and x.options = $j$[{"key":"a","text":"y = 1/x"},{"key":"b","text":"y = cos x"},{"key":"c","text":"y = x³"},{"key":"d","text":"y = x³ − x"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Even.

Why not the others:
- **A:** True: 1/(−x) = −1/x.
- **C:** True: (−x)³ = −x³.
- **D:** True: Each term odd.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which function is ODD?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"y = x²"},{"key":"b","text":"y = cos x"},{"key":"c","text":"y = |x|"},{"key":"d","text":"y = x³"}]$j$::jsonb, 'engine:PD.M2.3.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which function is ODD?$j$ and x.options = $j$[{"key":"a","text":"y = x²"},{"key":"b","text":"y = cos x"},{"key":"c","text":"y = |x|"},{"key":"d","text":"y = x³"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: (−x)³ = −x³.

Why not the others:
- **A:** False: Even: (−x)² = x².
- **B:** False: Even.
- **C:** False: Even.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which function is ODD?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"y = x⁴ + 1"},{"key":"b","text":"y = x³"},{"key":"c","text":"y = |x|"},{"key":"d","text":"y = cos x"}]$j$::jsonb, 'engine:PD.M2.3.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which function is ODD?$j$ and x.options = $j$[{"key":"a","text":"y = x⁴ + 1"},{"key":"b","text":"y = x³"},{"key":"c","text":"y = |x|"},{"key":"d","text":"y = cos x"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: (−x)³ = −x³.

Why not the others:
- **A:** False: Even.
- **C:** False: Even.
- **D:** False: Even.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which function is EVEN?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"y = 1/x"},{"key":"b","text":"y = sin x"},{"key":"c","text":"y = |x|"},{"key":"d","text":"y = x³"}]$j$::jsonb, 'engine:PD.M2.3.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which function is EVEN?$j$ and x.options = $j$[{"key":"a","text":"y = 1/x"},{"key":"b","text":"y = sin x"},{"key":"c","text":"y = |x|"},{"key":"d","text":"y = x³"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Even.

Why not the others:
- **A:** True: 1/(−x) = −1/x.
- **B:** True: sin(−x) = −sin x.
- **D:** True: (−x)³ = −x³.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which function is EVEN?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"y = x⁴ + 1"},{"key":"b","text":"y = x³"},{"key":"c","text":"y = sin x"},{"key":"d","text":"y = 1/x"}]$j$::jsonb, 'engine:PD.M2.3.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which function is EVEN?$j$ and x.options = $j$[{"key":"a","text":"y = x⁴ + 1"},{"key":"b","text":"y = x³"},{"key":"c","text":"y = sin x"},{"key":"d","text":"y = 1/x"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Even.

Why not the others:
- **B:** True: (−x)³ = −x³.
- **C:** True: sin(−x) = −sin x.
- **D:** True: 1/(−x) = −1/x.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The power function $y = x^{\alpha}$ passes through $(4, 2)$. Then $\alpha$ =$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−1/2"},{"key":"b","text":"1/4"},{"key":"c","text":"1/2"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:PD.M2.4.q010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The power function $y = x^{\alpha}$ passes through $(4, 2)$. Then $\alpha$ =$j$ and x.options = $j$[{"key":"a","text":"−1/2"},{"key":"b","text":"1/4"},{"key":"c","text":"1/2"},{"key":"d","text":"2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$4^α = 2 → α = 1/2.

Why not the others:
- **A:** 4^(−1/2) = 1/2.
- **B:** 4^(1/4) = √2.
- **D:** 4² = 16.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$If $s(t) = 3t^2$ (metres), the instantaneous velocity at t = 2 s is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"6 m/s"},{"key":"b","text":"12 m"},{"key":"c","text":"3 m/s"},{"key":"d","text":"12 m/s"}]$j$::jsonb, 'engine:PD.M2.12.q010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 12) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$If $s(t) = 3t^2$ (metres), the instantaneous velocity at t = 2 s is:$j$ and x.options = $j$[{"key":"a","text":"6 m/s"},{"key":"b","text":"12 m"},{"key":"c","text":"3 m/s"},{"key":"d","text":"12 m/s"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = s′(t) = 6t → 12 m/s.

Why not the others:
- **A:** v = s′ = 6t, at t = 2: 12.
- **B:** That is s(2), not velocity units.
- **C:** Differentiate.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The inverse function of $y = 2^x$ is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$y = 2^{-x}$"},{"key":"b","text":"$y = \\sqrt{x}$"},{"key":"c","text":"$y = \\log_2 x$"},{"key":"d","text":"$y = x^2$"}]$j$::jsonb, 'engine:PD.M2.14.q010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 14) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The inverse function of $y = 2^x$ is:$j$ and x.options = $j$[{"key":"a","text":"$y = 2^{-x}$"},{"key":"b","text":"$y = \\sqrt{x}$"},{"key":"c","text":"$y = \\log_2 x$"},{"key":"d","text":"$y = x^2$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Exponential and log with the same base are inverses.

Why not the others:
- **A:** That is a reflection in the y-axis.
- **B:** Not the inverse.
- **D:** Squares undo square roots, not exponentials.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A cone has radius 3 and height 7. Find its volume.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$7\\pi$"},{"key":"b","text":"$63\\pi$"},{"key":"c","text":"$42\\pi$"},{"key":"d","text":"$21\\pi$"}]$j$::jsonb, 'engine:PD.M3.9.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 9) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A cone has radius 3 and height 7. Find its volume.$j$ and x.options = $j$[{"key":"a","text":"$7\\pi$"},{"key":"b","text":"$63\\pi$"},{"key":"c","text":"$42\\pi$"},{"key":"d","text":"$21\\pi$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$V = ⅓πr²h = ⅓ × 9 × 7 π.
= 21π.

Why not the others:
- **A:** Square r.
- **B:** Cone = ⅓ × cylinder.
- **C:** ⅓, not ⅔.

> Cylinder πr²h; cone ⅓πr²h; sphere 4/3πr³.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A cylinder has radius 5 and height 7. Find its volume.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$70\\pi$"},{"key":"b","text":"$35\\pi$"},{"key":"c","text":"$\\frac{175}{3}\\pi$"},{"key":"d","text":"$175\\pi$"}]$j$::jsonb, 'engine:PD.M3.9.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 9) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A cylinder has radius 5 and height 7. Find its volume.$j$ and x.options = $j$[{"key":"a","text":"$70\\pi$"},{"key":"b","text":"$35\\pi$"},{"key":"c","text":"$\\frac{175}{3}\\pi$"},{"key":"d","text":"$175\\pi$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$V = πr²h = π × 25 × 7 = 175π.

Why not the others:
- **A:** That is the curved surface area.
- **B:** V = πr²h: square r.
- **C:** That is a cone.

> Cylinder πr²h; cone ⅓πr²h; sphere 4/3πr³.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A cone has radius 4 and height 7. Find its volume.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$\\frac{28}{3}\\pi$"},{"key":"b","text":"$112\\pi$"},{"key":"c","text":"$\\frac{112}{3}\\pi$"},{"key":"d","text":"$\\frac{224}{3}\\pi$"}]$j$::jsonb, 'engine:PD.M3.9.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 9) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A cone has radius 4 and height 7. Find its volume.$j$ and x.options = $j$[{"key":"a","text":"$\\frac{28}{3}\\pi$"},{"key":"b","text":"$112\\pi$"},{"key":"c","text":"$\\frac{112}{3}\\pi$"},{"key":"d","text":"$\\frac{224}{3}\\pi$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$V = ⅓πr²h = ⅓ × 16 × 7 π.
= $\frac{112}{3}$π.

Why not the others:
- **A:** Square r.
- **B:** Cone = ⅓ × cylinder.
- **D:** ⅓, not ⅔.

> Cylinder πr²h; cone ⅓πr²h; sphere 4/3πr³.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A cylinder has radius 4 and height 3. Find its volume.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$12\\pi$"},{"key":"b","text":"$24\\pi$"},{"key":"c","text":"$16\\pi$"},{"key":"d","text":"$48\\pi$"}]$j$::jsonb, 'engine:PD.M3.9.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 9) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A cylinder has radius 4 and height 3. Find its volume.$j$ and x.options = $j$[{"key":"a","text":"$12\\pi$"},{"key":"b","text":"$24\\pi$"},{"key":"c","text":"$16\\pi$"},{"key":"d","text":"$48\\pi$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$V = πr²h = π × 16 × 3 = 48π.

Why not the others:
- **A:** V = πr²h: square r.
- **B:** That is the curved surface area.
- **C:** That is a cone.

> Cylinder πr²h; cone ⅓πr²h; sphere 4/3πr³.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A cylinder has radius 5 and height 4. Find its volume.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$\\frac{100}{3}\\pi$"},{"key":"b","text":"$20\\pi$"},{"key":"c","text":"$100\\pi$"},{"key":"d","text":"$40\\pi$"}]$j$::jsonb, 'engine:PD.M3.9.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 9) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A cylinder has radius 5 and height 4. Find its volume.$j$ and x.options = $j$[{"key":"a","text":"$\\frac{100}{3}\\pi$"},{"key":"b","text":"$20\\pi$"},{"key":"c","text":"$100\\pi$"},{"key":"d","text":"$40\\pi$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$V = πr²h = π × 25 × 4 = 100π.

Why not the others:
- **A:** That is a cone.
- **B:** V = πr²h: square r.
- **D:** That is the curved surface area.

> Cylinder πr²h; cone ⅓πr²h; sphere 4/3πr³.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A cylinder has radius 4 and height 8. Find its volume.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$64\\pi$"},{"key":"b","text":"$128\\pi$"},{"key":"c","text":"$\\frac{128}{3}\\pi$"},{"key":"d","text":"$32\\pi$"}]$j$::jsonb, 'engine:PD.M3.9.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 9) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A cylinder has radius 4 and height 8. Find its volume.$j$ and x.options = $j$[{"key":"a","text":"$64\\pi$"},{"key":"b","text":"$128\\pi$"},{"key":"c","text":"$\\frac{128}{3}\\pi$"},{"key":"d","text":"$32\\pi$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$V = πr²h = π × 16 × 8 = 128π.

Why not the others:
- **A:** That is the curved surface area.
- **C:** That is a cone.
- **D:** V = πr²h: square r.

> Cylinder πr²h; cone ⅓πr²h; sphere 4/3πr³.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A cylinder has radius 4 and height 7. Find its volume.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$56\\pi$"},{"key":"b","text":"$112\\pi$"},{"key":"c","text":"$28\\pi$"},{"key":"d","text":"$\\frac{112}{3}\\pi$"}]$j$::jsonb, 'engine:PD.M3.9.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 9) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A cylinder has radius 4 and height 7. Find its volume.$j$ and x.options = $j$[{"key":"a","text":"$56\\pi$"},{"key":"b","text":"$112\\pi$"},{"key":"c","text":"$28\\pi$"},{"key":"d","text":"$\\frac{112}{3}\\pi$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$V = πr²h = π × 16 × 7 = 112π.

Why not the others:
- **A:** That is the curved surface area.
- **C:** V = πr²h: square r.
- **D:** That is a cone.

> Cylinder πr²h; cone ⅓πr²h; sphere 4/3πr³.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A cylinder has radius 5 and height 9. Find its volume.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$90\\pi$"},{"key":"b","text":"$75\\pi$"},{"key":"c","text":"$225\\pi$"},{"key":"d","text":"$45\\pi$"}]$j$::jsonb, 'engine:PD.M3.9.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 9) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A cylinder has radius 5 and height 9. Find its volume.$j$ and x.options = $j$[{"key":"a","text":"$90\\pi$"},{"key":"b","text":"$75\\pi$"},{"key":"c","text":"$225\\pi$"},{"key":"d","text":"$45\\pi$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$V = πr²h = π × 25 × 9 = 225π.

Why not the others:
- **A:** That is the curved surface area.
- **B:** That is a cone.
- **D:** V = πr²h: square r.

> Cylinder πr²h; cone ⅓πr²h; sphere 4/3πr³.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A cylinder has radius 5 and height 6. Find its volume.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$150\\pi$"},{"key":"b","text":"$50\\pi$"},{"key":"c","text":"$30\\pi$"},{"key":"d","text":"$60\\pi$"}]$j$::jsonb, 'engine:PD.M3.9.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 9) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A cylinder has radius 5 and height 6. Find its volume.$j$ and x.options = $j$[{"key":"a","text":"$150\\pi$"},{"key":"b","text":"$50\\pi$"},{"key":"c","text":"$30\\pi$"},{"key":"d","text":"$60\\pi$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$V = πr²h = π × 25 × 6 = 150π.

Why not the others:
- **B:** That is a cone.
- **C:** V = πr²h: square r.
- **D:** That is the curved surface area.

> Cylinder πr²h; cone ⅓πr²h; sphere 4/3πr³.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A cone has radius 5 and height 2. Find its volume.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$\\frac{100}{3}\\pi$"},{"key":"b","text":"$50\\pi$"},{"key":"c","text":"$\\frac{50}{3}\\pi$"},{"key":"d","text":"$\\frac{10}{3}\\pi$"}]$j$::jsonb, 'engine:PD.M3.9.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 9) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A cone has radius 5 and height 2. Find its volume.$j$ and x.options = $j$[{"key":"a","text":"$\\frac{100}{3}\\pi$"},{"key":"b","text":"$50\\pi$"},{"key":"c","text":"$\\frac{50}{3}\\pi$"},{"key":"d","text":"$\\frac{10}{3}\\pi$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$V = ⅓πr²h = ⅓ × 25 × 2 π.
= $\frac{50}{3}$π.

Why not the others:
- **A:** ⅓, not ⅔.
- **B:** Cone = ⅓ × cylinder.
- **D:** Square r.

> Cylinder πr²h; cone ⅓πr²h; sphere 4/3πr³.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A cone has radius 4 and height 6. Find its volume.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$96\\pi$"},{"key":"b","text":"$32\\pi$"},{"key":"c","text":"$8\\pi$"},{"key":"d","text":"$64\\pi$"}]$j$::jsonb, 'engine:PD.M3.9.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 9) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A cone has radius 4 and height 6. Find its volume.$j$ and x.options = $j$[{"key":"a","text":"$96\\pi$"},{"key":"b","text":"$32\\pi$"},{"key":"c","text":"$8\\pi$"},{"key":"d","text":"$64\\pi$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$V = ⅓πr²h = ⅓ × 16 × 6 π.
= 32π.

Why not the others:
- **A:** Cone = ⅓ × cylinder.
- **C:** Square r.
- **D:** ⅓, not ⅔.

> Cylinder πr²h; cone ⅓πr²h; sphere 4/3πr³.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A cone has radius 5 and height 8. Find its volume.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$\\frac{200}{3}\\pi$"},{"key":"b","text":"$200\\pi$"},{"key":"c","text":"$\\frac{400}{3}\\pi$"},{"key":"d","text":"$\\frac{40}{3}\\pi$"}]$j$::jsonb, 'engine:PD.M3.9.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 9) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A cone has radius 5 and height 8. Find its volume.$j$ and x.options = $j$[{"key":"a","text":"$\\frac{200}{3}\\pi$"},{"key":"b","text":"$200\\pi$"},{"key":"c","text":"$\\frac{400}{3}\\pi$"},{"key":"d","text":"$\\frac{40}{3}\\pi$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$V = ⅓πr²h = ⅓ × 25 × 8 π.
= $\frac{200}{3}$π.

Why not the others:
- **B:** Cone = ⅓ × cylinder.
- **C:** ⅓, not ⅔.
- **D:** Square r.

> Cylinder πr²h; cone ⅓πr²h; sphere 4/3πr³.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A cylinder has radius 5 and height 5. Find its volume.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$125\\pi$"},{"key":"b","text":"$50\\pi$"},{"key":"c","text":"$25\\pi$"},{"key":"d","text":"$\\frac{125}{3}\\pi$"}]$j$::jsonb, 'engine:PD.M3.9.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 9) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A cylinder has radius 5 and height 5. Find its volume.$j$ and x.options = $j$[{"key":"a","text":"$125\\pi$"},{"key":"b","text":"$50\\pi$"},{"key":"c","text":"$25\\pi$"},{"key":"d","text":"$\\frac{125}{3}\\pi$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$V = πr²h = π × 25 × 5 = 125π.

Why not the others:
- **B:** That is the curved surface area.
- **C:** V = πr²h: square r.
- **D:** That is a cone.

> Cylinder πr²h; cone ⅓πr²h; sphere 4/3πr³.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A cone has radius 2 and height 3. Find its volume.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$8\\pi$"},{"key":"b","text":"$2\\pi$"},{"key":"c","text":"$12\\pi$"},{"key":"d","text":"$4\\pi$"}]$j$::jsonb, 'engine:PD.M3.9.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 9) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A cone has radius 2 and height 3. Find its volume.$j$ and x.options = $j$[{"key":"a","text":"$8\\pi$"},{"key":"b","text":"$2\\pi$"},{"key":"c","text":"$12\\pi$"},{"key":"d","text":"$4\\pi$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$V = ⅓πr²h = ⅓ × 4 × 3 π.
= 4π.

Why not the others:
- **A:** ⅓, not ⅔.
- **B:** Square r.
- **C:** Cone = ⅓ × cylinder.

> Cylinder πr²h; cone ⅓πr²h; sphere 4/3πr³.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A cone has radius 5 and height 4. Find its volume.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$\\frac{20}{3}\\pi$"},{"key":"b","text":"$\\frac{200}{3}\\pi$"},{"key":"c","text":"$100\\pi$"},{"key":"d","text":"$\\frac{100}{3}\\pi$"}]$j$::jsonb, 'engine:PD.M3.9.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 9) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A cone has radius 5 and height 4. Find its volume.$j$ and x.options = $j$[{"key":"a","text":"$\\frac{20}{3}\\pi$"},{"key":"b","text":"$\\frac{200}{3}\\pi$"},{"key":"c","text":"$100\\pi$"},{"key":"d","text":"$\\frac{100}{3}\\pi$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$V = ⅓πr²h = ⅓ × 25 × 4 π.
= $\frac{100}{3}$π.

Why not the others:
- **A:** Square r.
- **B:** ⅓, not ⅔.
- **C:** Cone = ⅓ × cylinder.

> Cylinder πr²h; cone ⅓πr²h; sphere 4/3πr³.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A cone has radius 3 and height 8. Find its volume.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$8\\pi$"},{"key":"b","text":"$48\\pi$"},{"key":"c","text":"$72\\pi$"},{"key":"d","text":"$24\\pi$"}]$j$::jsonb, 'engine:PD.M3.9.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 9) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A cone has radius 3 and height 8. Find its volume.$j$ and x.options = $j$[{"key":"a","text":"$8\\pi$"},{"key":"b","text":"$48\\pi$"},{"key":"c","text":"$72\\pi$"},{"key":"d","text":"$24\\pi$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$V = ⅓πr²h = ⅓ × 9 × 8 π.
= 24π.

Why not the others:
- **A:** Square r.
- **B:** ⅓, not ⅔.
- **C:** Cone = ⅓ × cylinder.

> Cylinder πr²h; cone ⅓πr²h; sphere 4/3πr³.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A cylinder has radius 5 and height 2. Find its volume.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$50\\pi$"},{"key":"b","text":"$20\\pi$"},{"key":"c","text":"$\\frac{50}{3}\\pi$"},{"key":"d","text":"$10\\pi$"}]$j$::jsonb, 'engine:PD.M3.9.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 9) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A cylinder has radius 5 and height 2. Find its volume.$j$ and x.options = $j$[{"key":"a","text":"$50\\pi$"},{"key":"b","text":"$20\\pi$"},{"key":"c","text":"$\\frac{50}{3}\\pi$"},{"key":"d","text":"$10\\pi$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$V = πr²h = π × 25 × 2 = 50π.

Why not the others:
- **B:** That is the curved surface area.
- **C:** That is a cone.
- **D:** V = πr²h: square r.

> Cylinder πr²h; cone ⅓πr²h; sphere 4/3πr³.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A cone has radius 3 and height 3. Find its volume.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$27\\pi$"},{"key":"b","text":"$9\\pi$"},{"key":"c","text":"$18\\pi$"},{"key":"d","text":"$3\\pi$"}]$j$::jsonb, 'engine:PD.M3.9.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 9) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A cone has radius 3 and height 3. Find its volume.$j$ and x.options = $j$[{"key":"a","text":"$27\\pi$"},{"key":"b","text":"$9\\pi$"},{"key":"c","text":"$18\\pi$"},{"key":"d","text":"$3\\pi$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$V = ⅓πr²h = ⅓ × 9 × 3 π.
= 9π.

Why not the others:
- **A:** Cone = ⅓ × cylinder.
- **C:** ⅓, not ⅔.
- **D:** Square r.

> Cylinder πr²h; cone ⅓πr²h; sphere 4/3πr³.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A cone has radius 4 and height 9. Find its volume.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$12\\pi$"},{"key":"b","text":"$144\\pi$"},{"key":"c","text":"$48\\pi$"},{"key":"d","text":"$96\\pi$"}]$j$::jsonb, 'engine:PD.M3.9.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 9) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A cone has radius 4 and height 9. Find its volume.$j$ and x.options = $j$[{"key":"a","text":"$12\\pi$"},{"key":"b","text":"$144\\pi$"},{"key":"c","text":"$48\\pi$"},{"key":"d","text":"$96\\pi$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$V = ⅓πr²h = ⅓ × 16 × 9 π.
= 48π.

Why not the others:
- **A:** Square r.
- **B:** Cone = ⅓ × cylinder.
- **D:** ⅓, not ⅔.

> Cylinder πr²h; cone ⅓πr²h; sphere 4/3πr³.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A cylinder has radius 4 and height 5. Find its volume.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$40\\pi$"},{"key":"b","text":"$80\\pi$"},{"key":"c","text":"$20\\pi$"},{"key":"d","text":"$\\frac{80}{3}\\pi$"}]$j$::jsonb, 'engine:PD.M3.9.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 9) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A cylinder has radius 4 and height 5. Find its volume.$j$ and x.options = $j$[{"key":"a","text":"$40\\pi$"},{"key":"b","text":"$80\\pi$"},{"key":"c","text":"$20\\pi$"},{"key":"d","text":"$\\frac{80}{3}\\pi$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$V = πr²h = π × 16 × 5 = 80π.

Why not the others:
- **A:** That is the curved surface area.
- **C:** V = πr²h: square r.
- **D:** That is a cone.

> Cylinder πr²h; cone ⅓πr²h; sphere 4/3πr³.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A cone has radius 5 and height 5. Find its volume.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$125\\pi$"},{"key":"b","text":"$\\frac{25}{3}\\pi$"},{"key":"c","text":"$\\frac{250}{3}\\pi$"},{"key":"d","text":"$\\frac{125}{3}\\pi$"}]$j$::jsonb, 'engine:PD.M3.9.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 9) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A cone has radius 5 and height 5. Find its volume.$j$ and x.options = $j$[{"key":"a","text":"$125\\pi$"},{"key":"b","text":"$\\frac{25}{3}\\pi$"},{"key":"c","text":"$\\frac{250}{3}\\pi$"},{"key":"d","text":"$\\frac{125}{3}\\pi$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$V = ⅓πr²h = ⅓ × 25 × 5 π.
= $\frac{125}{3}$π.

Why not the others:
- **A:** Cone = ⅓ × cylinder.
- **B:** Square r.
- **C:** ⅓, not ⅔.

> Cylinder πr²h; cone ⅓πr²h; sphere 4/3πr³.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A cone has radius 5 and height 7. Find its volume.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$\\frac{35}{3}\\pi$"},{"key":"b","text":"$\\frac{175}{3}\\pi$"},{"key":"c","text":"$175\\pi$"},{"key":"d","text":"$\\frac{350}{3}\\pi$"}]$j$::jsonb, 'engine:PD.M3.9.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 9) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A cone has radius 5 and height 7. Find its volume.$j$ and x.options = $j$[{"key":"a","text":"$\\frac{35}{3}\\pi$"},{"key":"b","text":"$\\frac{175}{3}\\pi$"},{"key":"c","text":"$175\\pi$"},{"key":"d","text":"$\\frac{350}{3}\\pi$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$V = ⅓πr²h = ⅓ × 25 × 7 π.
= $\frac{175}{3}$π.

Why not the others:
- **A:** Square r.
- **C:** Cone = ⅓ × cylinder.
- **D:** ⅓, not ⅔.

> Cylinder πr²h; cone ⅓πr²h; sphere 4/3πr³.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A cone has radius 4 and height 3. Find its volume.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$4\\pi$"},{"key":"b","text":"$32\\pi$"},{"key":"c","text":"$16\\pi$"},{"key":"d","text":"$48\\pi$"}]$j$::jsonb, 'engine:PD.M3.9.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 9) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A cone has radius 4 and height 3. Find its volume.$j$ and x.options = $j$[{"key":"a","text":"$4\\pi$"},{"key":"b","text":"$32\\pi$"},{"key":"c","text":"$16\\pi$"},{"key":"d","text":"$48\\pi$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$V = ⅓πr²h = ⅓ × 16 × 3 π.
= 16π.

Why not the others:
- **A:** Square r.
- **B:** ⅓, not ⅔.
- **D:** Cone = ⅓ × cylinder.

> Cylinder πr²h; cone ⅓πr²h; sphere 4/3πr³.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A cone has radius 2 and height 2. Find its volume.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$\\frac{16}{3}\\pi$"},{"key":"b","text":"$\\frac{4}{3}\\pi$"},{"key":"c","text":"$8\\pi$"},{"key":"d","text":"$\\frac{8}{3}\\pi$"}]$j$::jsonb, 'engine:PD.M3.9.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 9) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A cone has radius 2 and height 2. Find its volume.$j$ and x.options = $j$[{"key":"a","text":"$\\frac{16}{3}\\pi$"},{"key":"b","text":"$\\frac{4}{3}\\pi$"},{"key":"c","text":"$8\\pi$"},{"key":"d","text":"$\\frac{8}{3}\\pi$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$V = ⅓πr²h = ⅓ × 4 × 2 π.
= $\frac{8}{3}$π.

Why not the others:
- **A:** ⅓, not ⅔.
- **B:** Square r.
- **C:** Cone = ⅓ × cylinder.

> Cylinder πr²h; cone ⅓πr²h; sphere 4/3πr³.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the median of the data 3, 3, 6, 8, 10.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"6"},{"key":"b","text":"5"},{"key":"c","text":"7"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:PD.M4.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the median of the data 3, 3, 6, 8, 10.$j$ and x.options = $j$[{"key":"a","text":"6"},{"key":"b","text":"5"},{"key":"c","text":"7"},{"key":"d","text":"9"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Sorted: 3, 3, 6, 8, 10.
Middle value: 6.

Why not the others:
- **B:** Read the 3rd value.
- **C:** Middle (3rd) value of 5 sorted values.
- **D:** Median is the middle value.

> Mean = Σx/n; median = middle value; mode = most frequent.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the median of the data 5, 6, 7, 7, 10.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"10"},{"key":"b","text":"7"},{"key":"c","text":"8"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:PD.M4.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the median of the data 5, 6, 7, 7, 10.$j$ and x.options = $j$[{"key":"a","text":"10"},{"key":"b","text":"7"},{"key":"c","text":"8"},{"key":"d","text":"6"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Sorted: 5, 6, 7, 7, 10.
Middle value: 7.

Why not the others:
- **A:** Median is the middle value.
- **C:** Middle (3rd) value of 5 sorted values.
- **D:** Read the 3rd value.

> Mean = Σx/n; median = middle value; mode = most frequent.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the mean of the data 3, 3, 6, 8, 10.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"7"},{"key":"b","text":"30"},{"key":"c","text":"8"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:PD.M4.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the mean of the data 3, 3, 6, 8, 10.$j$ and x.options = $j$[{"key":"a","text":"7"},{"key":"b","text":"30"},{"key":"c","text":"8"},{"key":"d","text":"6"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Sum = 30.
Mean = 30/5 = 6.

Why not the others:
- **A:** Mean = sum ÷ count.
- **B:** That is the sum.
- **C:** Sum = 30, ÷ 5.

> Mean = Σx/n; median = middle value; mode = most frequent.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the median of the data 1, 2, 2, 7, 8.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1"},{"key":"b","text":"5"},{"key":"c","text":"2"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:PD.M4.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the median of the data 1, 2, 2, 7, 8.$j$ and x.options = $j$[{"key":"a","text":"1"},{"key":"b","text":"5"},{"key":"c","text":"2"},{"key":"d","text":"3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Sorted: 1, 2, 2, 7, 8.
Middle value: 2.

Why not the others:
- **A:** Read the 3rd value.
- **B:** Median is the middle value.
- **D:** Middle (3rd) value of 5 sorted values.

> Mean = Σx/n; median = middle value; mode = most frequent.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the median of the data 2, 4, 4, 5, 10.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"5"},{"key":"b","text":"7"},{"key":"c","text":"3"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:PD.M4.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the median of the data 2, 4, 4, 5, 10.$j$ and x.options = $j$[{"key":"a","text":"5"},{"key":"b","text":"7"},{"key":"c","text":"3"},{"key":"d","text":"4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Sorted: 2, 4, 4, 5, 10.
Middle value: 4.

Why not the others:
- **A:** Middle (3rd) value of 5 sorted values.
- **B:** Median is the middle value.
- **C:** Read the 3rd value.

> Mean = Σx/n; median = middle value; mode = most frequent.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the mean of the data 1, 2, 2, 7, 8.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"3"},{"key":"b","text":"4"},{"key":"c","text":"20"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:PD.M4.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the mean of the data 1, 2, 2, 7, 8.$j$ and x.options = $j$[{"key":"a","text":"3"},{"key":"b","text":"4"},{"key":"c","text":"20"},{"key":"d","text":"6"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Sum = 20.
Mean = 20/5 = 4.

Why not the others:
- **A:** Mean = sum ÷ count.
- **C:** That is the sum.
- **D:** Sum = 20, ÷ 5.

> Mean = Σx/n; median = middle value; mode = most frequent.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the mean of the data 2, 4, 4, 5, 10.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"5"},{"key":"b","text":"7"},{"key":"c","text":"10"},{"key":"d","text":"25"}]$j$::jsonb, 'engine:PD.M4.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the mean of the data 2, 4, 4, 5, 10.$j$ and x.options = $j$[{"key":"a","text":"5"},{"key":"b","text":"7"},{"key":"c","text":"10"},{"key":"d","text":"25"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Sum = 25.
Mean = 25/5 = 5.

Why not the others:
- **B:** Sum = 25, ÷ 5.
- **C:** A common slip value — recheck each step.
- **D:** That is the sum.

> Mean = Σx/n; median = middle value; mode = most frequent.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the mean of the data 5, 6, 7, 7, 10.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"7"},{"key":"b","text":"9"},{"key":"c","text":"8"},{"key":"d","text":"35"}]$j$::jsonb, 'engine:PD.M4.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Find the mean of the data 5, 6, 7, 7, 10.$j$ and x.options = $j$[{"key":"a","text":"7"},{"key":"b","text":"9"},{"key":"c","text":"8"},{"key":"d","text":"35"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Sum = 35.
Mean = 35/5 = 7.

Why not the others:
- **B:** Sum = 35, ÷ 5.
- **C:** Mean = sum ÷ count.
- **D:** That is the sum.

> Mean = Σx/n; median = middle value; mode = most frequent.$j$ from q;
