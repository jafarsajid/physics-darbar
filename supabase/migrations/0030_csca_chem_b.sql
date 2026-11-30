-- CSCA Chemistry: bank snapshots (part B).
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which change is a chemical change?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"iron rusting"},{"key":"b","text":"iodine subliming"},{"key":"c","text":"ice melting"},{"key":"d","text":"alcohol evaporating"}]$j$::jsonb, 'engine:C1.1.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which change is a chemical change?$j$ and x.options = $j$[{"key":"a","text":"iron rusting"},{"key":"b","text":"iodine subliming"},{"key":"c","text":"ice melting"},{"key":"d","text":"alcohol evaporating"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$A chemical change makes new substances (rust = iron oxide).

Why not the others:
- **B:** Sublimation (solid → gas) is a change of state.
- **C:** Melting only changes the state.
- **D:** Evaporation is a change of state.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which equation is correctly balanced?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"H₂ + O₂ → H₂O"},{"key":"b","text":"2H₂ + O₂ → H₂O"},{"key":"c","text":"H₂ + 2O₂ → 2H₂O"},{"key":"d","text":"2H₂ + O₂ → 2H₂O"}]$j$::jsonb, 'engine:C1.2.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which equation is correctly balanced?$j$ and x.options = $j$[{"key":"a","text":"H₂ + O₂ → H₂O"},{"key":"b","text":"2H₂ + O₂ → H₂O"},{"key":"c","text":"H₂ + 2O₂ → 2H₂O"},{"key":"d","text":"2H₂ + O₂ → 2H₂O"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Count each kind of atom on both sides: H 4 = 4, O 2 = 2.

Why not the others:
- **A:** O is not balanced: 2 on the left, 1 on the right.
- **B:** H: 4 on the left, 2 on the right.
- **C:** O: 4 on the left, 2 on the right.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the oxidation number of S in H₂SO₄?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"+4"},{"key":"b","text":"−2"},{"key":"c","text":"+6"},{"key":"d","text":"+2"}]$j$::jsonb, 'engine:C1.2.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the oxidation number of S in H₂SO₄?$j$ and x.options = $j$[{"key":"a","text":"+4"},{"key":"b","text":"−2"},{"key":"c","text":"+6"},{"key":"d","text":"+2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$H +1, O −2: 2 + x − 8 = 0 → x = +6.

Why not the others:
- **A:** +4 is S in SO₂ / H₂SO₃.
- **B:** −2 is S in H₂S.
- **D:** 2(+1) + x + 4(−2) = 0 → x = +6.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A strong-acid solution has pH = 4. It is diluted 10 times with water. What is the new pH?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"40"},{"key":"c","text":"5"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:C1.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A strong-acid solution has pH = 4. It is diluted 10 times with water. What is the new pH?$j$ and x.options = $j$[{"key":"a","text":"3"},{"key":"b","text":"40"},{"key":"c","text":"5"},{"key":"d","text":"4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$[H⁺] becomes 1/10 of before.
pH rises by lg 10 = 1 → 5.

Why not the others:
- **A:** Diluting an acid makes it LESS acidic: pH goes up.
- **B:** Each ×10 dilution raises the pH by 1 (not multiplies it).
- **D:** [H⁺] falls when the solution is diluted.

> Dilute a strong acid ×10 → pH + 1 (never past 7).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A strong-acid solution has pH = 4. It is diluted 100 times with water. What is the new pH?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"400"},{"key":"c","text":"4"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:C1.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A strong-acid solution has pH = 4. It is diluted 100 times with water. What is the new pH?$j$ and x.options = $j$[{"key":"a","text":"6"},{"key":"b","text":"400"},{"key":"c","text":"4"},{"key":"d","text":"2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$[H⁺] becomes 1/100 of before.
pH rises by lg 100 = 2 → 6.

Why not the others:
- **B:** Each ×10 dilution raises the pH by 1 (not multiplies it).
- **C:** [H⁺] falls when the solution is diluted.
- **D:** Diluting an acid makes it LESS acidic: pH goes up.

> Dilute a strong acid ×10 → pH + 1 (never past 7).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A strong-acid solution has pH = 1. It is diluted 100 times with water. What is the new pH?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"100"},{"key":"c","text":"−1"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:C1.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A strong-acid solution has pH = 1. It is diluted 100 times with water. What is the new pH?$j$ and x.options = $j$[{"key":"a","text":"1"},{"key":"b","text":"100"},{"key":"c","text":"−1"},{"key":"d","text":"3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$[H⁺] becomes 1/100 of before.
pH rises by lg 100 = 2 → 3.

Why not the others:
- **A:** [H⁺] falls when the solution is diluted.
- **B:** Each ×10 dilution raises the pH by 1 (not multiplies it).
- **C:** Diluting an acid makes it LESS acidic: pH goes up.

> Dilute a strong acid ×10 → pH + 1 (never past 7).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A strong-acid solution has pH = 2. It is diluted 10 times with water. What is the new pH?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"20"},{"key":"c","text":"3"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:C1.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A strong-acid solution has pH = 2. It is diluted 10 times with water. What is the new pH?$j$ and x.options = $j$[{"key":"a","text":"2"},{"key":"b","text":"20"},{"key":"c","text":"3"},{"key":"d","text":"1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$[H⁺] becomes 1/10 of before.
pH rises by lg 10 = 1 → 3.

Why not the others:
- **A:** [H⁺] falls when the solution is diluted.
- **B:** Each ×10 dilution raises the pH by 1 (not multiplies it).
- **D:** Diluting an acid makes it LESS acidic: pH goes up.

> Dilute a strong acid ×10 → pH + 1 (never past 7).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A strong-acid solution has pH = 2. It is diluted 100 times with water. What is the new pH?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"200"},{"key":"b","text":"4"},{"key":"c","text":"0"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:C1.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A strong-acid solution has pH = 2. It is diluted 100 times with water. What is the new pH?$j$ and x.options = $j$[{"key":"a","text":"200"},{"key":"b","text":"4"},{"key":"c","text":"0"},{"key":"d","text":"2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$[H⁺] becomes 1/100 of before.
pH rises by lg 100 = 2 → 4.

Why not the others:
- **A:** Each ×10 dilution raises the pH by 1 (not multiplies it).
- **C:** Diluting an acid makes it LESS acidic: pH goes up.
- **D:** [H⁺] falls when the solution is diluted.

> Dilute a strong acid ×10 → pH + 1 (never past 7).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A strong-acid solution has pH = 1. It is diluted 10 times with water. What is the new pH?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"0"},{"key":"c","text":"10"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:C1.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A strong-acid solution has pH = 1. It is diluted 10 times with water. What is the new pH?$j$ and x.options = $j$[{"key":"a","text":"2"},{"key":"b","text":"0"},{"key":"c","text":"10"},{"key":"d","text":"1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$[H⁺] becomes 1/10 of before.
pH rises by lg 10 = 1 → 2.

Why not the others:
- **B:** Diluting an acid makes it LESS acidic: pH goes up.
- **C:** Each ×10 dilution raises the pH by 1 (not multiplies it).
- **D:** [H⁺] falls when the solution is diluted.

> Dilute a strong acid ×10 → pH + 1 (never past 7).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A strong-acid solution has pH = 3. It is diluted 10 times with water. What is the new pH?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"4"},{"key":"c","text":"30"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:C1.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A strong-acid solution has pH = 3. It is diluted 10 times with water. What is the new pH?$j$ and x.options = $j$[{"key":"a","text":"3"},{"key":"b","text":"4"},{"key":"c","text":"30"},{"key":"d","text":"2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$[H⁺] becomes 1/10 of before.
pH rises by lg 10 = 1 → 4.

Why not the others:
- **A:** [H⁺] falls when the solution is diluted.
- **C:** Each ×10 dilution raises the pH by 1 (not multiplies it).
- **D:** Diluting an acid makes it LESS acidic: pH goes up.

> Dilute a strong acid ×10 → pH + 1 (never past 7).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A strong-acid solution has pH = 3. It is diluted 100 times with water. What is the new pH?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"300"},{"key":"c","text":"1"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:C1.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A strong-acid solution has pH = 3. It is diluted 100 times with water. What is the new pH?$j$ and x.options = $j$[{"key":"a","text":"5"},{"key":"b","text":"300"},{"key":"c","text":"1"},{"key":"d","text":"3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$[H⁺] becomes 1/100 of before.
pH rises by lg 100 = 2 → 5.

Why not the others:
- **B:** Each ×10 dilution raises the pH by 1 (not multiplies it).
- **C:** Diluting an acid makes it LESS acidic: pH goes up.
- **D:** [H⁺] falls when the solution is diluted.

> Dilute a strong acid ×10 → pH + 1 (never past 7).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the mass of 0.25 mol of CaCO₃?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"50 g"},{"key":"b","text":"100 g"},{"key":"c","text":"25 g"},{"key":"d","text":"12.5 g"}]$j$::jsonb, 'engine:C1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the mass of 0.25 mol of CaCO₃?$j$ and x.options = $j$[{"key":"a","text":"50 g"},{"key":"b","text":"100 g"},{"key":"c","text":"25 g"},{"key":"d","text":"12.5 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$m = nM = 0.25 × 100 = 25 g.

Why not the others:
- **A:** Use M(CaCO₃) = 100 g/mol.
- **B:** That is the mass of 1 mol.
- **D:** A common slip value — recheck each step.

> n = m/M; molar mass in g/mol = relative formula mass.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the mass of 1 mol of NaCl?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"117 g"},{"key":"b","text":"58.6 g"},{"key":"c","text":"58.4 g"},{"key":"d","text":"58.5 g"}]$j$::jsonb, 'engine:C1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the mass of 1 mol of NaCl?$j$ and x.options = $j$[{"key":"a","text":"117 g"},{"key":"b","text":"58.6 g"},{"key":"c","text":"58.4 g"},{"key":"d","text":"58.5 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$m = nM = 1 × 58.5 = 58.5 g.

Why not the others:
- **A:** Use M(NaCl) = 58.5 g/mol.
- **B:** A common slip value — recheck each step.
- **C:** A common slip value — recheck each step.

> n = m/M; molar mass in g/mol = relative formula mass.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the mass of 1 mol of CaCO₃?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"100.1 g"},{"key":"b","text":"200 g"},{"key":"c","text":"100 g"},{"key":"d","text":"50 g"}]$j$::jsonb, 'engine:C1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the mass of 1 mol of CaCO₃?$j$ and x.options = $j$[{"key":"a","text":"100.1 g"},{"key":"b","text":"200 g"},{"key":"c","text":"100 g"},{"key":"d","text":"50 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$m = nM = 1 × 100 = 100 g.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** Use M(CaCO₃) = 100 g/mol.
- **D:** A common slip value — recheck each step.

> n = m/M; molar mass in g/mol = relative formula mass.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many moles are in 4 g of NaOH?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0.1 mol"},{"key":"b","text":"10 mol"},{"key":"c","text":"0.2 mol"},{"key":"d","text":"160 mol"}]$j$::jsonb, 'engine:C1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many moles are in 4 g of NaOH?$j$ and x.options = $j$[{"key":"a","text":"0.1 mol"},{"key":"b","text":"10 mol"},{"key":"c","text":"0.2 mol"},{"key":"d","text":"160 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$M(NaOH) = 40 g/mol.
n = m/M = 4/40 = 0.1 mol.

Why not the others:
- **B:** n = m ÷ M, not M ÷ m.
- **C:** M of NaOH = 40 g/mol.
- **D:** n = m/M: divide by the molar mass.

> n = m/M; molar mass in g/mol = relative formula mass.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many moles are in 58.5 g of NaCl?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0.5 mol"},{"key":"b","text":"2 mol"},{"key":"c","text":"3422.25 mol"},{"key":"d","text":"1 mol"}]$j$::jsonb, 'engine:C1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many moles are in 58.5 g of NaCl?$j$ and x.options = $j$[{"key":"a","text":"0.5 mol"},{"key":"b","text":"2 mol"},{"key":"c","text":"3422.25 mol"},{"key":"d","text":"1 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$M(NaCl) = 58.5 g/mol.
n = m/M = 58.5/58.5 = 1 mol.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** M of NaCl = 58.5 g/mol.
- **C:** n = m/M: divide by the molar mass.

> n = m/M; molar mass in g/mol = relative formula mass.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the mass of 2 mol of CH₄?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"16 g"},{"key":"b","text":"32.1 g"},{"key":"c","text":"64 g"},{"key":"d","text":"32 g"}]$j$::jsonb, 'engine:C1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the mass of 2 mol of CH₄?$j$ and x.options = $j$[{"key":"a","text":"16 g"},{"key":"b","text":"32.1 g"},{"key":"c","text":"64 g"},{"key":"d","text":"32 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$m = nM = 2 × 16 = 32 g.

Why not the others:
- **A:** That is the mass of 1 mol.
- **B:** A common slip value — recheck each step.
- **C:** Use M(CH₄) = 16 g/mol.

> n = m/M; molar mass in g/mol = relative formula mass.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many moles are in 22 g of CO₂?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2 mol"},{"key":"b","text":"968 mol"},{"key":"c","text":"1 mol"},{"key":"d","text":"0.5 mol"}]$j$::jsonb, 'engine:C1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many moles are in 22 g of CO₂?$j$ and x.options = $j$[{"key":"a","text":"2 mol"},{"key":"b","text":"968 mol"},{"key":"c","text":"1 mol"},{"key":"d","text":"0.5 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$M(CO₂) = 44 g/mol.
n = m/M = 22/44 = 0.5 mol.

Why not the others:
- **A:** n = m ÷ M, not M ÷ m.
- **B:** n = m/M: divide by the molar mass.
- **C:** M of CO₂ = 44 g/mol.

> n = m/M; molar mass in g/mol = relative formula mass.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many moles are in 1.6 g of CH₄?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"25.6 mol"},{"key":"b","text":"0.1 mol"},{"key":"c","text":"0.2 mol"},{"key":"d","text":"10 mol"}]$j$::jsonb, 'engine:C1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many moles are in 1.6 g of CH₄?$j$ and x.options = $j$[{"key":"a","text":"25.6 mol"},{"key":"b","text":"0.1 mol"},{"key":"c","text":"0.2 mol"},{"key":"d","text":"10 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$M(CH₄) = 16 g/mol.
n = m/M = 1.6/16 = 0.1 mol.

Why not the others:
- **A:** n = m/M: divide by the molar mass.
- **C:** M of CH₄ = 16 g/mol.
- **D:** n = m ÷ M, not M ÷ m.

> n = m/M; molar mass in g/mol = relative formula mass.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many moles are in 8.5 g of NH₃?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2 mol"},{"key":"b","text":"144.5 mol"},{"key":"c","text":"0.5 mol"},{"key":"d","text":"1 mol"}]$j$::jsonb, 'engine:C1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many moles are in 8.5 g of NH₃?$j$ and x.options = $j$[{"key":"a","text":"2 mol"},{"key":"b","text":"144.5 mol"},{"key":"c","text":"0.5 mol"},{"key":"d","text":"1 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$M(NH₃) = 17 g/mol.
n = m/M = 8.5/17 = 0.5 mol.

Why not the others:
- **A:** n = m ÷ M, not M ÷ m.
- **B:** n = m/M: divide by the molar mass.
- **D:** M of NH₃ = 17 g/mol.

> n = m/M; molar mass in g/mol = relative formula mass.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the mass of 1 mol of H₂O?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"9 g"},{"key":"b","text":"18.1 g"},{"key":"c","text":"36 g"},{"key":"d","text":"18 g"}]$j$::jsonb, 'engine:C1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the mass of 1 mol of H₂O?$j$ and x.options = $j$[{"key":"a","text":"9 g"},{"key":"b","text":"18.1 g"},{"key":"c","text":"36 g"},{"key":"d","text":"18 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$m = nM = 1 × 18 = 18 g.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** A common slip value — recheck each step.
- **C:** Use M(H₂O) = 18 g/mol.

> n = m/M; molar mass in g/mol = relative formula mass.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the mass of 2 mol of CaCO₃?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"400 g"},{"key":"b","text":"100 g"},{"key":"c","text":"200 g"},{"key":"d","text":"200.1 g"}]$j$::jsonb, 'engine:C1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the mass of 2 mol of CaCO₃?$j$ and x.options = $j$[{"key":"a","text":"400 g"},{"key":"b","text":"100 g"},{"key":"c","text":"200 g"},{"key":"d","text":"200.1 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$m = nM = 2 × 100 = 200 g.

Why not the others:
- **A:** Use M(CaCO₃) = 100 g/mol.
- **B:** That is the mass of 1 mol.
- **D:** A common slip value — recheck each step.

> n = m/M; molar mass in g/mol = relative formula mass.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the mass of 2 mol of NaCl?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"117 g"},{"key":"b","text":"234 g"},{"key":"c","text":"58.5 g"},{"key":"d","text":"117.1 g"}]$j$::jsonb, 'engine:C1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the mass of 2 mol of NaCl?$j$ and x.options = $j$[{"key":"a","text":"117 g"},{"key":"b","text":"234 g"},{"key":"c","text":"58.5 g"},{"key":"d","text":"117.1 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$m = nM = 2 × 58.5 = 117 g.

Why not the others:
- **B:** Use M(NaCl) = 58.5 g/mol.
- **C:** That is the mass of 1 mol.
- **D:** A common slip value — recheck each step.

> n = m/M; molar mass in g/mol = relative formula mass.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the mass of 0.1 mol of O₂?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"32 g"},{"key":"b","text":"3.2 g"},{"key":"c","text":"6.4 g"},{"key":"d","text":"1.6 g"}]$j$::jsonb, 'engine:C1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the mass of 0.1 mol of O₂?$j$ and x.options = $j$[{"key":"a","text":"32 g"},{"key":"b","text":"3.2 g"},{"key":"c","text":"6.4 g"},{"key":"d","text":"1.6 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$m = nM = 0.1 × 32 = 3.2 g.

Why not the others:
- **A:** That is the mass of 1 mol.
- **C:** Use M(O₂) = 32 g/mol.
- **D:** A common slip value — recheck each step.

> n = m/M; molar mass in g/mol = relative formula mass.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the mass of 0.5 mol of CaCO₃?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"100 g"},{"key":"b","text":"50 g"},{"key":"c","text":"50.1 g"},{"key":"d","text":"25 g"}]$j$::jsonb, 'engine:C1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the mass of 0.5 mol of CaCO₃?$j$ and x.options = $j$[{"key":"a","text":"100 g"},{"key":"b","text":"50 g"},{"key":"c","text":"50.1 g"},{"key":"d","text":"25 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$m = nM = 0.5 × 100 = 50 g.

Why not the others:
- **A:** That is the mass of 1 mol.
- **C:** A common slip value — recheck each step.
- **D:** A common slip value — recheck each step.

> n = m/M; molar mass in g/mol = relative formula mass.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the mass of 3 mol of CH₄?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"48 g"},{"key":"b","text":"24 g"},{"key":"c","text":"16 g"},{"key":"d","text":"96 g"}]$j$::jsonb, 'engine:C1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the mass of 3 mol of CH₄?$j$ and x.options = $j$[{"key":"a","text":"48 g"},{"key":"b","text":"24 g"},{"key":"c","text":"16 g"},{"key":"d","text":"96 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$m = nM = 3 × 16 = 48 g.

Why not the others:
- **B:** A common slip value — recheck each step.
- **C:** That is the mass of 1 mol.
- **D:** Use M(CH₄) = 16 g/mol.

> n = m/M; molar mass in g/mol = relative formula mass.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the mass of 3 mol of CaCO₃?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"600 g"},{"key":"b","text":"100 g"},{"key":"c","text":"150 g"},{"key":"d","text":"300 g"}]$j$::jsonb, 'engine:C1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the mass of 3 mol of CaCO₃?$j$ and x.options = $j$[{"key":"a","text":"600 g"},{"key":"b","text":"100 g"},{"key":"c","text":"150 g"},{"key":"d","text":"300 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$m = nM = 3 × 100 = 300 g.

Why not the others:
- **A:** Use M(CaCO₃) = 100 g/mol.
- **B:** That is the mass of 1 mol.
- **C:** A common slip value — recheck each step.

> n = m/M; molar mass in g/mol = relative formula mass.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many moles are in 64 g of O₂?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0.5 mol"},{"key":"b","text":"2 mol"},{"key":"c","text":"4 mol"},{"key":"d","text":"2048 mol"}]$j$::jsonb, 'engine:C1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many moles are in 64 g of O₂?$j$ and x.options = $j$[{"key":"a","text":"0.5 mol"},{"key":"b","text":"2 mol"},{"key":"c","text":"4 mol"},{"key":"d","text":"2048 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$M(O₂) = 32 g/mol.
n = m/M = 64/32 = 2 mol.

Why not the others:
- **A:** n = m ÷ M, not M ÷ m.
- **C:** M of O₂ = 32 g/mol.
- **D:** n = m/M: divide by the molar mass.

> n = m/M; molar mass in g/mol = relative formula mass.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many moles are in 73 g of HCl?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2 mol"},{"key":"b","text":"4 mol"},{"key":"c","text":"0.5 mol"},{"key":"d","text":"2664.5 mol"}]$j$::jsonb, 'engine:C1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many moles are in 73 g of HCl?$j$ and x.options = $j$[{"key":"a","text":"2 mol"},{"key":"b","text":"4 mol"},{"key":"c","text":"0.5 mol"},{"key":"d","text":"2664.5 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$M(HCl) = 36.5 g/mol.
n = m/M = 73/36.5 = 2 mol.

Why not the others:
- **B:** M of HCl = 36.5 g/mol.
- **C:** n = m ÷ M, not M ÷ m.
- **D:** n = m/M: divide by the molar mass.

> n = m/M; molar mass in g/mol = relative formula mass.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many moles are in 3.2 g of O₂?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"10 mol"},{"key":"b","text":"102.4 mol"},{"key":"c","text":"0.1 mol"},{"key":"d","text":"0.2 mol"}]$j$::jsonb, 'engine:C1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many moles are in 3.2 g of O₂?$j$ and x.options = $j$[{"key":"a","text":"10 mol"},{"key":"b","text":"102.4 mol"},{"key":"c","text":"0.1 mol"},{"key":"d","text":"0.2 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$M(O₂) = 32 g/mol.
n = m/M = 3.2/32 = 0.1 mol.

Why not the others:
- **A:** n = m ÷ M, not M ÷ m.
- **B:** n = m/M: divide by the molar mass.
- **D:** M of O₂ = 32 g/mol.

> n = m/M; molar mass in g/mol = relative formula mass.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the mass of 0.5 mol of O₂?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"16.1 g"},{"key":"b","text":"8 g"},{"key":"c","text":"32 g"},{"key":"d","text":"16 g"}]$j$::jsonb, 'engine:C1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the mass of 0.5 mol of O₂?$j$ and x.options = $j$[{"key":"a","text":"16.1 g"},{"key":"b","text":"8 g"},{"key":"c","text":"32 g"},{"key":"d","text":"16 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$m = nM = 0.5 × 32 = 16 g.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** A common slip value — recheck each step.
- **C:** That is the mass of 1 mol.

> n = m/M; molar mass in g/mol = relative formula mass.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many moles are in 196 g of H₂SO₄?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"4 mol"},{"key":"b","text":"0.5 mol"},{"key":"c","text":"2 mol"},{"key":"d","text":"1 mol"}]$j$::jsonb, 'engine:C1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many moles are in 196 g of H₂SO₄?$j$ and x.options = $j$[{"key":"a","text":"4 mol"},{"key":"b","text":"0.5 mol"},{"key":"c","text":"2 mol"},{"key":"d","text":"1 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$M(H₂SO₄) = 98 g/mol.
n = m/M = 196/98 = 2 mol.

Why not the others:
- **A:** M of H₂SO₄ = 98 g/mol.
- **B:** n = m ÷ M, not M ÷ m.
- **D:** A common slip value — recheck each step.

> n = m/M; molar mass in g/mol = relative formula mass.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the mass of 0.2 mol of CH₄?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"16 g"},{"key":"b","text":"3.2 g"},{"key":"c","text":"6.4 g"},{"key":"d","text":"1.6 g"}]$j$::jsonb, 'engine:C1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the mass of 0.2 mol of CH₄?$j$ and x.options = $j$[{"key":"a","text":"16 g"},{"key":"b","text":"3.2 g"},{"key":"c","text":"6.4 g"},{"key":"d","text":"1.6 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$m = nM = 0.2 × 16 = 3.2 g.

Why not the others:
- **A:** That is the mass of 1 mol.
- **C:** Use M(CH₄) = 16 g/mol.
- **D:** A common slip value — recheck each step.

> n = m/M; molar mass in g/mol = relative formula mass.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the mass of 0.1 mol of H₂SO₄?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"19.6 g"},{"key":"b","text":"4.9 g"},{"key":"c","text":"9.8 g"},{"key":"d","text":"98 g"}]$j$::jsonb, 'engine:C1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the mass of 0.1 mol of H₂SO₄?$j$ and x.options = $j$[{"key":"a","text":"19.6 g"},{"key":"b","text":"4.9 g"},{"key":"c","text":"9.8 g"},{"key":"d","text":"98 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$m = nM = 0.1 × 98 = 9.8 g.

Why not the others:
- **A:** Use M(H₂SO₄) = 98 g/mol.
- **B:** A common slip value — recheck each step.
- **D:** That is the mass of 1 mol.

> n = m/M; molar mass in g/mol = relative formula mass.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the mass of 0.5 mol of CO₂?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"44 g"},{"key":"b","text":"22.1 g"},{"key":"c","text":"11 g"},{"key":"d","text":"22 g"}]$j$::jsonb, 'engine:C1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the mass of 0.5 mol of CO₂?$j$ and x.options = $j$[{"key":"a","text":"44 g"},{"key":"b","text":"22.1 g"},{"key":"c","text":"11 g"},{"key":"d","text":"22 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$m = nM = 0.5 × 44 = 22 g.

Why not the others:
- **A:** That is the mass of 1 mol.
- **B:** A common slip value — recheck each step.
- **C:** A common slip value — recheck each step.

> n = m/M; molar mass in g/mol = relative formula mass.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"22.4 L of H₂O at STP contains N_A molecules."},{"key":"b","text":"22.4 L of any gas contains N_A molecules."},{"key":"c","text":"1 mol Cl₂ reacting with NaOH transfers 2N_A electrons."},{"key":"d","text":"18 g of H₂O contains N_A water molecules."}]$j$::jsonb, 'engine:C1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"22.4 L of H₂O at STP contains N_A molecules."},{"key":"b","text":"22.4 L of any gas contains N_A molecules."},{"key":"c","text":"1 mol Cl₂ reacting with NaOH transfers 2N_A electrons."},{"key":"d","text":"18 g of H₂O contains N_A water molecules."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: 18 g = 1 mol.

Why not the others:
- **A:** False: Water is not a gas at STP.
- **B:** False: Only at STP.
- **C:** False: Cl₂ + 2NaOH → NaCl + NaClO + H₂O transfers only N_A.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"22.4 L of any gas contains N_A molecules."},{"key":"b","text":"1 mol Cl₂ reacting with NaOH transfers 2N_A electrons."},{"key":"c","text":"1 mol/L NaCl solution contains N_A Na⁺."},{"key":"d","text":"1 mol of He contains N_A atoms."}]$j$::jsonb, 'engine:C1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"22.4 L of any gas contains N_A molecules."},{"key":"b","text":"1 mol Cl₂ reacting with NaOH transfers 2N_A electrons."},{"key":"c","text":"1 mol/L NaCl solution contains N_A Na⁺."},{"key":"d","text":"1 mol of He contains N_A atoms."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Helium is monatomic.

Why not the others:
- **A:** False: Only at STP.
- **B:** False: Cl₂ + 2NaOH → NaCl + NaClO + H₂O transfers only N_A.
- **C:** False: No volume given, so the amount is unknown.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"32 g of O₂ and O₃ mixture contains 2N_A oxygen atoms."},{"key":"b","text":"23 g of Na loses N_A electrons when it reacts completely to form Na⁺."},{"key":"c","text":"22.4 L of H₂O at STP contains N_A molecules."},{"key":"d","text":"18 g of H₂O contains N_A water molecules."}]$j$::jsonb, 'engine:C1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"32 g of O₂ and O₃ mixture contains 2N_A oxygen atoms."},{"key":"b","text":"23 g of Na loses N_A electrons when it reacts completely to form Na⁺."},{"key":"c","text":"22.4 L of H₂O at STP contains N_A molecules."},{"key":"d","text":"18 g of H₂O contains N_A water molecules."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Water is not a gas at STP.

Why not the others:
- **A:** True: 32 g of O atoms = 2 mol, whatever the mix.
- **B:** True: 1 mol Na → 1 mol Na⁺ + 1 mol e⁻.
- **D:** True: 18 g = 1 mol.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"32 g of O₂ and O₃ mixture contains 2N_A oxygen atoms."},{"key":"b","text":"23 g of Na loses N_A electrons when it reacts completely to form Na⁺."},{"key":"c","text":"22.4 L of any gas contains N_A molecules."},{"key":"d","text":"18 g of H₂O contains N_A water molecules."}]$j$::jsonb, 'engine:C1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"32 g of O₂ and O₃ mixture contains 2N_A oxygen atoms."},{"key":"b","text":"23 g of Na loses N_A electrons when it reacts completely to form Na⁺."},{"key":"c","text":"22.4 L of any gas contains N_A molecules."},{"key":"d","text":"18 g of H₂O contains N_A water molecules."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Only at STP.

Why not the others:
- **A:** True: 32 g of O atoms = 2 mol, whatever the mix.
- **B:** True: 1 mol Na → 1 mol Na⁺ + 1 mol e⁻.
- **D:** True: 18 g = 1 mol.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"22.4 L of any gas contains N_A molecules."},{"key":"b","text":"32 g of O₂ and O₃ mixture contains 2N_A oxygen atoms."},{"key":"c","text":"1 mol of He contains N_A atoms."},{"key":"d","text":"18 g of H₂O contains N_A water molecules."}]$j$::jsonb, 'engine:C1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"22.4 L of any gas contains N_A molecules."},{"key":"b","text":"32 g of O₂ and O₃ mixture contains 2N_A oxygen atoms."},{"key":"c","text":"1 mol of He contains N_A atoms."},{"key":"d","text":"18 g of H₂O contains N_A water molecules."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Only at STP.

Why not the others:
- **B:** True: 32 g of O atoms = 2 mol, whatever the mix.
- **C:** True: Helium is monatomic.
- **D:** True: 18 g = 1 mol.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"32 g of O₂ and O₃ mixture contains 2N_A oxygen atoms."},{"key":"b","text":"23 g of Na loses N_A electrons when it reacts completely to form Na⁺."},{"key":"c","text":"1 mol Cl₂ reacting with NaOH transfers 2N_A electrons."},{"key":"d","text":"18 g of H₂O contains N_A water molecules."}]$j$::jsonb, 'engine:C1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"32 g of O₂ and O₃ mixture contains 2N_A oxygen atoms."},{"key":"b","text":"23 g of Na loses N_A electrons when it reacts completely to form Na⁺."},{"key":"c","text":"1 mol Cl₂ reacting with NaOH transfers 2N_A electrons."},{"key":"d","text":"18 g of H₂O contains N_A water molecules."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Cl₂ + 2NaOH → NaCl + NaClO + H₂O transfers only N_A.

Why not the others:
- **A:** True: 32 g of O atoms = 2 mol, whatever the mix.
- **B:** True: 1 mol Na → 1 mol Na⁺ + 1 mol e⁻.
- **D:** True: 18 g = 1 mol.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"18 g of H₂O contains N_A water molecules."},{"key":"b","text":"23 g of Na loses N_A electrons when it reacts completely to form Na⁺."},{"key":"c","text":"1 mol/L NaCl solution contains N_A Na⁺."},{"key":"d","text":"1 mol of He contains N_A atoms."}]$j$::jsonb, 'engine:C1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"18 g of H₂O contains N_A water molecules."},{"key":"b","text":"23 g of Na loses N_A electrons when it reacts completely to form Na⁺."},{"key":"c","text":"1 mol/L NaCl solution contains N_A Na⁺."},{"key":"d","text":"1 mol of He contains N_A atoms."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: No volume given, so the amount is unknown.

Why not the others:
- **A:** True: 18 g = 1 mol.
- **B:** True: 1 mol Na → 1 mol Na⁺ + 1 mol e⁻.
- **D:** True: Helium is monatomic.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"22.4 L of H₂O at STP contains N_A molecules."},{"key":"b","text":"18 g of H₂O contains N_A water molecules."},{"key":"c","text":"22.4 L of any gas contains N_A molecules."},{"key":"d","text":"1 mol/L NaCl solution contains N_A Na⁺."}]$j$::jsonb, 'engine:C1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"22.4 L of H₂O at STP contains N_A molecules."},{"key":"b","text":"18 g of H₂O contains N_A water molecules."},{"key":"c","text":"22.4 L of any gas contains N_A molecules."},{"key":"d","text":"1 mol/L NaCl solution contains N_A Na⁺."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: 18 g = 1 mol.

Why not the others:
- **A:** False: Water is not a gas at STP.
- **C:** False: Only at STP.
- **D:** False: No volume given, so the amount is unknown.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"1 mol/L NaCl solution contains N_A Na⁺."},{"key":"b","text":"22.4 L of any gas contains N_A molecules."},{"key":"c","text":"23 g of Na loses N_A electrons when it reacts completely to form Na⁺."},{"key":"d","text":"22.4 L of H₂O at STP contains N_A molecules."}]$j$::jsonb, 'engine:C1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"1 mol/L NaCl solution contains N_A Na⁺."},{"key":"b","text":"22.4 L of any gas contains N_A molecules."},{"key":"c","text":"23 g of Na loses N_A electrons when it reacts completely to form Na⁺."},{"key":"d","text":"22.4 L of H₂O at STP contains N_A molecules."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: 1 mol Na → 1 mol Na⁺ + 1 mol e⁻.

Why not the others:
- **A:** False: No volume given, so the amount is unknown.
- **B:** False: Only at STP.
- **D:** False: Water is not a gas at STP.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"32 g of O₂ and O₃ mixture contains 2N_A oxygen atoms."},{"key":"b","text":"1 mol/L NaCl solution contains N_A Na⁺."},{"key":"c","text":"22.4 L of H₂O at STP contains N_A molecules."},{"key":"d","text":"1 mol Cl₂ reacting with NaOH transfers 2N_A electrons."}]$j$::jsonb, 'engine:C1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"32 g of O₂ and O₃ mixture contains 2N_A oxygen atoms."},{"key":"b","text":"1 mol/L NaCl solution contains N_A Na⁺."},{"key":"c","text":"22.4 L of H₂O at STP contains N_A molecules."},{"key":"d","text":"1 mol Cl₂ reacting with NaOH transfers 2N_A electrons."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: 32 g of O atoms = 2 mol, whatever the mix.

Why not the others:
- **B:** False: No volume given, so the amount is unknown.
- **C:** False: Water is not a gas at STP.
- **D:** False: Cl₂ + 2NaOH → NaCl + NaClO + H₂O transfers only N_A.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"22.4 L of H₂O at STP contains N_A molecules."},{"key":"b","text":"32 g of O₂ and O₃ mixture contains 2N_A oxygen atoms."},{"key":"c","text":"1 mol of He contains N_A atoms."},{"key":"d","text":"18 g of H₂O contains N_A water molecules."}]$j$::jsonb, 'engine:C1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"22.4 L of H₂O at STP contains N_A molecules."},{"key":"b","text":"32 g of O₂ and O₃ mixture contains 2N_A oxygen atoms."},{"key":"c","text":"1 mol of He contains N_A atoms."},{"key":"d","text":"18 g of H₂O contains N_A water molecules."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Water is not a gas at STP.

Why not the others:
- **B:** True: 32 g of O atoms = 2 mol, whatever the mix.
- **C:** True: Helium is monatomic.
- **D:** True: 18 g = 1 mol.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"1 mol/L NaCl solution contains N_A Na⁺."},{"key":"b","text":"22.4 L of any gas contains N_A molecules."},{"key":"c","text":"1 mol Cl₂ reacting with NaOH transfers 2N_A electrons."},{"key":"d","text":"32 g of O₂ and O₃ mixture contains 2N_A oxygen atoms."}]$j$::jsonb, 'engine:C1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"1 mol/L NaCl solution contains N_A Na⁺."},{"key":"b","text":"22.4 L of any gas contains N_A molecules."},{"key":"c","text":"1 mol Cl₂ reacting with NaOH transfers 2N_A electrons."},{"key":"d","text":"32 g of O₂ and O₃ mixture contains 2N_A oxygen atoms."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: 32 g of O atoms = 2 mol, whatever the mix.

Why not the others:
- **A:** False: No volume given, so the amount is unknown.
- **B:** False: Only at STP.
- **C:** False: Cl₂ + 2NaOH → NaCl + NaClO + H₂O transfers only N_A.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"22.4 L of any gas contains N_A molecules."},{"key":"b","text":"18 g of H₂O contains N_A water molecules."},{"key":"c","text":"1 mol Cl₂ reacting with NaOH transfers 2N_A electrons."},{"key":"d","text":"1 mol/L NaCl solution contains N_A Na⁺."}]$j$::jsonb, 'engine:C1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"22.4 L of any gas contains N_A molecules."},{"key":"b","text":"18 g of H₂O contains N_A water molecules."},{"key":"c","text":"1 mol Cl₂ reacting with NaOH transfers 2N_A electrons."},{"key":"d","text":"1 mol/L NaCl solution contains N_A Na⁺."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: 18 g = 1 mol.

Why not the others:
- **A:** False: Only at STP.
- **C:** False: Cl₂ + 2NaOH → NaCl + NaClO + H₂O transfers only N_A.
- **D:** False: No volume given, so the amount is unknown.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"22.4 L of H₂O at STP contains N_A molecules."},{"key":"b","text":"32 g of O₂ and O₃ mixture contains 2N_A oxygen atoms."},{"key":"c","text":"1 mol of He contains N_A atoms."},{"key":"d","text":"23 g of Na loses N_A electrons when it reacts completely to form Na⁺."}]$j$::jsonb, 'engine:C1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"22.4 L of H₂O at STP contains N_A molecules."},{"key":"b","text":"32 g of O₂ and O₃ mixture contains 2N_A oxygen atoms."},{"key":"c","text":"1 mol of He contains N_A atoms."},{"key":"d","text":"23 g of Na loses N_A electrons when it reacts completely to form Na⁺."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Water is not a gas at STP.

Why not the others:
- **B:** True: 32 g of O atoms = 2 mol, whatever the mix.
- **C:** True: Helium is monatomic.
- **D:** True: 1 mol Na → 1 mol Na⁺ + 1 mol e⁻.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"1 mol of He contains N_A atoms."},{"key":"b","text":"22.4 L of any gas contains N_A molecules."},{"key":"c","text":"22.4 L of H₂O at STP contains N_A molecules."},{"key":"d","text":"1 mol Cl₂ reacting with NaOH transfers 2N_A electrons."}]$j$::jsonb, 'engine:C1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"1 mol of He contains N_A atoms."},{"key":"b","text":"22.4 L of any gas contains N_A molecules."},{"key":"c","text":"22.4 L of H₂O at STP contains N_A molecules."},{"key":"d","text":"1 mol Cl₂ reacting with NaOH transfers 2N_A electrons."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Helium is monatomic.

Why not the others:
- **B:** False: Only at STP.
- **C:** False: Water is not a gas at STP.
- **D:** False: Cl₂ + 2NaOH → NaCl + NaClO + H₂O transfers only N_A.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"18 g of H₂O contains N_A water molecules."},{"key":"b","text":"32 g of O₂ and O₃ mixture contains 2N_A oxygen atoms."},{"key":"c","text":"1 mol Cl₂ reacting with NaOH transfers 2N_A electrons."},{"key":"d","text":"1 mol of He contains N_A atoms."}]$j$::jsonb, 'engine:C1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"18 g of H₂O contains N_A water molecules."},{"key":"b","text":"32 g of O₂ and O₃ mixture contains 2N_A oxygen atoms."},{"key":"c","text":"1 mol Cl₂ reacting with NaOH transfers 2N_A electrons."},{"key":"d","text":"1 mol of He contains N_A atoms."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Cl₂ + 2NaOH → NaCl + NaClO + H₂O transfers only N_A.

Why not the others:
- **A:** True: 18 g = 1 mol.
- **B:** True: 32 g of O atoms = 2 mol, whatever the mix.
- **D:** True: Helium is monatomic.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"22.4 L of any gas contains N_A molecules."},{"key":"b","text":"23 g of Na loses N_A electrons when it reacts completely to form Na⁺."},{"key":"c","text":"1 mol Cl₂ reacting with NaOH transfers 2N_A electrons."},{"key":"d","text":"1 mol/L NaCl solution contains N_A Na⁺."}]$j$::jsonb, 'engine:C1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"22.4 L of any gas contains N_A molecules."},{"key":"b","text":"23 g of Na loses N_A electrons when it reacts completely to form Na⁺."},{"key":"c","text":"1 mol Cl₂ reacting with NaOH transfers 2N_A electrons."},{"key":"d","text":"1 mol/L NaCl solution contains N_A Na⁺."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: 1 mol Na → 1 mol Na⁺ + 1 mol e⁻.

Why not the others:
- **A:** False: Only at STP.
- **C:** False: Cl₂ + 2NaOH → NaCl + NaClO + H₂O transfers only N_A.
- **D:** False: No volume given, so the amount is unknown.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"1 mol/L NaCl solution contains N_A Na⁺."},{"key":"b","text":"22.4 L of H₂O at STP contains N_A molecules."},{"key":"c","text":"23 g of Na loses N_A electrons when it reacts completely to form Na⁺."},{"key":"d","text":"1 mol Cl₂ reacting with NaOH transfers 2N_A electrons."}]$j$::jsonb, 'engine:C1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"1 mol/L NaCl solution contains N_A Na⁺."},{"key":"b","text":"22.4 L of H₂O at STP contains N_A molecules."},{"key":"c","text":"23 g of Na loses N_A electrons when it reacts completely to form Na⁺."},{"key":"d","text":"1 mol Cl₂ reacting with NaOH transfers 2N_A electrons."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: 1 mol Na → 1 mol Na⁺ + 1 mol e⁻.

Why not the others:
- **A:** False: No volume given, so the amount is unknown.
- **B:** False: Water is not a gas at STP.
- **D:** False: Cl₂ + 2NaOH → NaCl + NaClO + H₂O transfers only N_A.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"1 mol of He contains N_A atoms."},{"key":"b","text":"22.4 L of H₂O at STP contains N_A molecules."},{"key":"c","text":"1 mol/L NaCl solution contains N_A Na⁺."},{"key":"d","text":"1 mol Cl₂ reacting with NaOH transfers 2N_A electrons."}]$j$::jsonb, 'engine:C1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"1 mol of He contains N_A atoms."},{"key":"b","text":"22.4 L of H₂O at STP contains N_A molecules."},{"key":"c","text":"1 mol/L NaCl solution contains N_A Na⁺."},{"key":"d","text":"1 mol Cl₂ reacting with NaOH transfers 2N_A electrons."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Helium is monatomic.

Why not the others:
- **B:** False: Water is not a gas at STP.
- **C:** False: No volume given, so the amount is unknown.
- **D:** False: Cl₂ + 2NaOH → NaCl + NaClO + H₂O transfers only N_A.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"1 mol/L NaCl solution contains N_A Na⁺."},{"key":"b","text":"18 g of H₂O contains N_A water molecules."},{"key":"c","text":"1 mol Cl₂ reacting with NaOH transfers 2N_A electrons."},{"key":"d","text":"22.4 L of H₂O at STP contains N_A molecules."}]$j$::jsonb, 'engine:C1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"1 mol/L NaCl solution contains N_A Na⁺."},{"key":"b","text":"18 g of H₂O contains N_A water molecules."},{"key":"c","text":"1 mol Cl₂ reacting with NaOH transfers 2N_A electrons."},{"key":"d","text":"22.4 L of H₂O at STP contains N_A molecules."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: 18 g = 1 mol.

Why not the others:
- **A:** False: No volume given, so the amount is unknown.
- **C:** False: Cl₂ + 2NaOH → NaCl + NaClO + H₂O transfers only N_A.
- **D:** False: Water is not a gas at STP.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"32 g of O₂ and O₃ mixture contains 2N_A oxygen atoms."},{"key":"b","text":"22.4 L of any gas contains N_A molecules."},{"key":"c","text":"23 g of Na loses N_A electrons when it reacts completely to form Na⁺."},{"key":"d","text":"1 mol of He contains N_A atoms."}]$j$::jsonb, 'engine:C1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"32 g of O₂ and O₃ mixture contains 2N_A oxygen atoms."},{"key":"b","text":"22.4 L of any gas contains N_A molecules."},{"key":"c","text":"23 g of Na loses N_A electrons when it reacts completely to form Na⁺."},{"key":"d","text":"1 mol of He contains N_A atoms."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Only at STP.

Why not the others:
- **A:** True: 32 g of O atoms = 2 mol, whatever the mix.
- **C:** True: 1 mol Na → 1 mol Na⁺ + 1 mol e⁻.
- **D:** True: Helium is monatomic.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"18 g of H₂O contains N_A water molecules."},{"key":"b","text":"23 g of Na loses N_A electrons when it reacts completely to form Na⁺."},{"key":"c","text":"1 mol of He contains N_A atoms."},{"key":"d","text":"1 mol Cl₂ reacting with NaOH transfers 2N_A electrons."}]$j$::jsonb, 'engine:C1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"18 g of H₂O contains N_A water molecules."},{"key":"b","text":"23 g of Na loses N_A electrons when it reacts completely to form Na⁺."},{"key":"c","text":"1 mol of He contains N_A atoms."},{"key":"d","text":"1 mol Cl₂ reacting with NaOH transfers 2N_A electrons."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Cl₂ + 2NaOH → NaCl + NaClO + H₂O transfers only N_A.

Why not the others:
- **A:** True: 18 g = 1 mol.
- **B:** True: 1 mol Na → 1 mol Na⁺ + 1 mol e⁻.
- **C:** True: Helium is monatomic.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"32 g of O₂ and O₃ mixture contains 2N_A oxygen atoms."},{"key":"b","text":"23 g of Na loses N_A electrons when it reacts completely to form Na⁺."},{"key":"c","text":"1 mol Cl₂ reacting with NaOH transfers 2N_A electrons."},{"key":"d","text":"1 mol of He contains N_A atoms."}]$j$::jsonb, 'engine:C1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"32 g of O₂ and O₃ mixture contains 2N_A oxygen atoms."},{"key":"b","text":"23 g of Na loses N_A electrons when it reacts completely to form Na⁺."},{"key":"c","text":"1 mol Cl₂ reacting with NaOH transfers 2N_A electrons."},{"key":"d","text":"1 mol of He contains N_A atoms."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Cl₂ + 2NaOH → NaCl + NaClO + H₂O transfers only N_A.

Why not the others:
- **A:** True: 32 g of O atoms = 2 mol, whatever the mix.
- **B:** True: 1 mol Na → 1 mol Na⁺ + 1 mol e⁻.
- **D:** True: Helium is monatomic.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"22.4 L of H₂O at STP contains N_A molecules."},{"key":"b","text":"1 mol of He contains N_A atoms."},{"key":"c","text":"22.4 L of any gas contains N_A molecules."},{"key":"d","text":"1 mol/L NaCl solution contains N_A Na⁺."}]$j$::jsonb, 'engine:C1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"22.4 L of H₂O at STP contains N_A molecules."},{"key":"b","text":"1 mol of He contains N_A atoms."},{"key":"c","text":"22.4 L of any gas contains N_A molecules."},{"key":"d","text":"1 mol/L NaCl solution contains N_A Na⁺."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Helium is monatomic.

Why not the others:
- **A:** False: Water is not a gas at STP.
- **C:** False: Only at STP.
- **D:** False: No volume given, so the amount is unknown.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"1 mol Cl₂ reacting with NaOH transfers 2N_A electrons."},{"key":"b","text":"22.4 L of H₂O at STP contains N_A molecules."},{"key":"c","text":"32 g of O₂ and O₃ mixture contains 2N_A oxygen atoms."},{"key":"d","text":"22.4 L of any gas contains N_A molecules."}]$j$::jsonb, 'engine:C1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"1 mol Cl₂ reacting with NaOH transfers 2N_A electrons."},{"key":"b","text":"22.4 L of H₂O at STP contains N_A molecules."},{"key":"c","text":"32 g of O₂ and O₃ mixture contains 2N_A oxygen atoms."},{"key":"d","text":"22.4 L of any gas contains N_A molecules."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: 32 g of O atoms = 2 mol, whatever the mix.

Why not the others:
- **A:** False: Cl₂ + 2NaOH → NaCl + NaClO + H₂O transfers only N_A.
- **B:** False: Water is not a gas at STP.
- **D:** False: Only at STP.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"1 mol of He contains N_A atoms."},{"key":"b","text":"23 g of Na loses N_A electrons when it reacts completely to form Na⁺."},{"key":"c","text":"32 g of O₂ and O₃ mixture contains 2N_A oxygen atoms."},{"key":"d","text":"1 mol/L NaCl solution contains N_A Na⁺."}]$j$::jsonb, 'engine:C1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"1 mol of He contains N_A atoms."},{"key":"b","text":"23 g of Na loses N_A electrons when it reacts completely to form Na⁺."},{"key":"c","text":"32 g of O₂ and O₃ mixture contains 2N_A oxygen atoms."},{"key":"d","text":"1 mol/L NaCl solution contains N_A Na⁺."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: No volume given, so the amount is unknown.

Why not the others:
- **A:** True: Helium is monatomic.
- **B:** True: 1 mol Na → 1 mol Na⁺ + 1 mol e⁻.
- **C:** True: 32 g of O atoms = 2 mol, whatever the mix.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"22.4 L of any gas contains N_A molecules."},{"key":"b","text":"22.4 L of H₂O at STP contains N_A molecules."},{"key":"c","text":"1 mol/L NaCl solution contains N_A Na⁺."},{"key":"d","text":"32 g of O₂ and O₃ mixture contains 2N_A oxygen atoms."}]$j$::jsonb, 'engine:C1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"22.4 L of any gas contains N_A molecules."},{"key":"b","text":"22.4 L of H₂O at STP contains N_A molecules."},{"key":"c","text":"1 mol/L NaCl solution contains N_A Na⁺."},{"key":"d","text":"32 g of O₂ and O₃ mixture contains 2N_A oxygen atoms."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: 32 g of O atoms = 2 mol, whatever the mix.

Why not the others:
- **A:** False: Only at STP.
- **B:** False: Water is not a gas at STP.
- **C:** False: No volume given, so the amount is unknown.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"22.4 L of any gas contains N_A molecules."},{"key":"b","text":"22.4 L of H₂O at STP contains N_A molecules."},{"key":"c","text":"1 mol Cl₂ reacting with NaOH transfers 2N_A electrons."},{"key":"d","text":"23 g of Na loses N_A electrons when it reacts completely to form Na⁺."}]$j$::jsonb, 'engine:C1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"22.4 L of any gas contains N_A molecules."},{"key":"b","text":"22.4 L of H₂O at STP contains N_A molecules."},{"key":"c","text":"1 mol Cl₂ reacting with NaOH transfers 2N_A electrons."},{"key":"d","text":"23 g of Na loses N_A electrons when it reacts completely to form Na⁺."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: 1 mol Na → 1 mol Na⁺ + 1 mol e⁻.

Why not the others:
- **A:** False: Only at STP.
- **B:** False: Water is not a gas at STP.
- **C:** False: Cl₂ + 2NaOH → NaCl + NaClO + H₂O transfers only N_A.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"32 g of O₂ and O₃ mixture contains 2N_A oxygen atoms."},{"key":"b","text":"18 g of H₂O contains N_A water molecules."},{"key":"c","text":"1 mol/L NaCl solution contains N_A Na⁺."},{"key":"d","text":"1 mol of He contains N_A atoms."}]$j$::jsonb, 'engine:C1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"32 g of O₂ and O₃ mixture contains 2N_A oxygen atoms."},{"key":"b","text":"18 g of H₂O contains N_A water molecules."},{"key":"c","text":"1 mol/L NaCl solution contains N_A Na⁺."},{"key":"d","text":"1 mol of He contains N_A atoms."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: No volume given, so the amount is unknown.

Why not the others:
- **A:** True: 32 g of O atoms = 2 mol, whatever the mix.
- **B:** True: 18 g = 1 mol.
- **D:** True: Helium is monatomic.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"22.4 L of H₂O at STP contains N_A molecules."},{"key":"b","text":"1 mol of He contains N_A atoms."},{"key":"c","text":"23 g of Na loses N_A electrons when it reacts completely to form Na⁺."},{"key":"d","text":"18 g of H₂O contains N_A water molecules."}]$j$::jsonb, 'engine:C1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"22.4 L of H₂O at STP contains N_A molecules."},{"key":"b","text":"1 mol of He contains N_A atoms."},{"key":"c","text":"23 g of Na loses N_A electrons when it reacts completely to form Na⁺."},{"key":"d","text":"18 g of H₂O contains N_A water molecules."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Water is not a gas at STP.

Why not the others:
- **B:** True: Helium is monatomic.
- **C:** True: 1 mol Na → 1 mol Na⁺ + 1 mol e⁻.
- **D:** True: 18 g = 1 mol.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$At the same temperature and pressure, what is the density of NH₃ relative to H₂?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"4.25"},{"key":"b","text":"9.5"},{"key":"c","text":"17"},{"key":"d","text":"8.5"}]$j$::jsonb, 'engine:C1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$At the same temperature and pressure, what is the density of NH₃ relative to H₂?$j$ and x.options = $j$[{"key":"a","text":"4.25"},{"key":"b","text":"9.5"},{"key":"c","text":"17"},{"key":"d","text":"8.5"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Same T and P: ρ ∝ M.
ρ(NH₃)/ρ(H₂) = 17/2 = 8.5.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** A common slip value — recheck each step.
- **C:** Relative density = M(NH₃) / M(H₂) = 17/2.

> Same T, P: equal volumes hold equal moles (Avogadro), so density ∝ molar mass.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$At the same temperature and pressure, what is the density of N₂ relative to H₂?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"15"},{"key":"b","text":"28"},{"key":"c","text":"14"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:C1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$At the same temperature and pressure, what is the density of N₂ relative to H₂?$j$ and x.options = $j$[{"key":"a","text":"15"},{"key":"b","text":"28"},{"key":"c","text":"14"},{"key":"d","text":"7"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Same T and P: ρ ∝ M.
ρ(N₂)/ρ(H₂) = 28/2 = 14.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** Relative density = M(N₂) / M(H₂) = 28/2.
- **D:** A common slip value — recheck each step.

> Same T, P: equal volumes hold equal moles (Avogadro), so density ∝ molar mass.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$At the same temperature and pressure, what is the density of SO₂ relative to H₂?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"16"},{"key":"b","text":"64"},{"key":"c","text":"33"},{"key":"d","text":"32"}]$j$::jsonb, 'engine:C1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$At the same temperature and pressure, what is the density of SO₂ relative to H₂?$j$ and x.options = $j$[{"key":"a","text":"16"},{"key":"b","text":"64"},{"key":"c","text":"33"},{"key":"d","text":"32"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Same T and P: ρ ∝ M.
ρ(SO₂)/ρ(H₂) = 64/2 = 32.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** Relative density = M(SO₂) / M(H₂) = 64/2.
- **C:** A common slip value — recheck each step.

> Same T, P: equal volumes hold equal moles (Avogadro), so density ∝ molar mass.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$At the same temperature and pressure, what is the density of CH₄ relative to H₂?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"$\\frac{1}{8}$"},{"key":"b","text":"16"},{"key":"c","text":"4"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:C1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$At the same temperature and pressure, what is the density of CH₄ relative to H₂?$j$ and x.options = $j$[{"key":"a","text":"$\\frac{1}{8}$"},{"key":"b","text":"16"},{"key":"c","text":"4"},{"key":"d","text":"8"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Same T and P: ρ ∝ M.
ρ(CH₄)/ρ(H₂) = 16/2 = 8.

Why not the others:
- **A:** Upside down: ρ ∝ M.
- **B:** Relative density = M(CH₄) / M(H₂) = 16/2.
- **C:** A common slip value — recheck each step.

> Same T, P: equal volumes hold equal moles (Avogadro), so density ∝ molar mass.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$At the same temperature and pressure, what is the density of O₂ relative to H₂?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"16"},{"key":"b","text":"17"},{"key":"c","text":"8"},{"key":"d","text":"32"}]$j$::jsonb, 'engine:C1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$At the same temperature and pressure, what is the density of O₂ relative to H₂?$j$ and x.options = $j$[{"key":"a","text":"16"},{"key":"b","text":"17"},{"key":"c","text":"8"},{"key":"d","text":"32"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Same T and P: ρ ∝ M.
ρ(O₂)/ρ(H₂) = 32/2 = 16.

Why not the others:
- **B:** A common slip value — recheck each step.
- **C:** A common slip value — recheck each step.
- **D:** Relative density = M(O₂) / M(H₂) = 32/2.

> Same T, P: equal volumes hold equal moles (Avogadro), so density ∝ molar mass.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$At the same temperature and pressure, what is the density of CO₂ relative to H₂?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"11"},{"key":"b","text":"44"},{"key":"c","text":"22"},{"key":"d","text":"23"}]$j$::jsonb, 'engine:C1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$At the same temperature and pressure, what is the density of CO₂ relative to H₂?$j$ and x.options = $j$[{"key":"a","text":"11"},{"key":"b","text":"44"},{"key":"c","text":"22"},{"key":"d","text":"23"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Same T and P: ρ ∝ M.
ρ(CO₂)/ρ(H₂) = 44/2 = 22.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** Relative density = M(CO₂) / M(H₂) = 44/2.
- **D:** A common slip value — recheck each step.

> Same T, P: equal volumes hold equal moles (Avogadro), so density ∝ molar mass.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about common substances is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cu reacts with dilute H₂SO₄ to give H₂."},{"key":"b","text":"Al reacts with both HCl and NaOH solution."},{"key":"c","text":"Concentrated H₂SO₄ can dry Cl₂ gas."},{"key":"d","text":"Na₂O₂ can supply O₂ in breathing masks."}]$j$::jsonb, 'engine:C2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about common substances is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Cu reacts with dilute H₂SO₄ to give H₂."},{"key":"b","text":"Al reacts with both HCl and NaOH solution."},{"key":"c","text":"Concentrated H₂SO₄ can dry Cl₂ gas."},{"key":"d","text":"Na₂O₂ can supply O₂ in breathing masks."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Cu is below H in the activity series.

Why not the others:
- **B:** True: Al is amphoteric in behaviour.
- **C:** True: It is a drying agent and does not react with Cl₂.
- **D:** True: 2Na₂O₂ + 2CO₂ → 2Na₂CO₃ + O₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about common substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Al reacts with both HCl and NaOH solution."},{"key":"b","text":"Na₂CO₃ decomposes easily on heating."},{"key":"c","text":"Iron does not react with dilute hydrochloric acid."},{"key":"d","text":"Cu reacts with dilute H₂SO₄ to give H₂."}]$j$::jsonb, 'engine:C2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about common substances is correct?$j$ and x.options = $j$[{"key":"a","text":"Al reacts with both HCl and NaOH solution."},{"key":"b","text":"Na₂CO₃ decomposes easily on heating."},{"key":"c","text":"Iron does not react with dilute hydrochloric acid."},{"key":"d","text":"Cu reacts with dilute H₂SO₄ to give H₂."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Al is amphoteric in behaviour.

Why not the others:
- **B:** False: Na₂CO₃ is stable; NaHCO₃ decomposes.
- **C:** False: Fe + 2HCl → FeCl₂ + H₂.
- **D:** False: Cu is below H in the activity series.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about common substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cu reacts with dilute H₂SO₄ to give H₂."},{"key":"b","text":"Al reacts with both HCl and NaOH solution."},{"key":"c","text":"Na₂CO₃ decomposes easily on heating."},{"key":"d","text":"Concentrated H₂SO₄ can dry NH₃ gas."}]$j$::jsonb, 'engine:C2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about common substances is correct?$j$ and x.options = $j$[{"key":"a","text":"Cu reacts with dilute H₂SO₄ to give H₂."},{"key":"b","text":"Al reacts with both HCl and NaOH solution."},{"key":"c","text":"Na₂CO₃ decomposes easily on heating."},{"key":"d","text":"Concentrated H₂SO₄ can dry NH₃ gas."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Al is amphoteric in behaviour.

Why not the others:
- **A:** False: Cu is below H in the activity series.
- **C:** False: Na₂CO₃ is stable; NaHCO₃ decomposes.
- **D:** False: NH₃ is basic and reacts with H₂SO₄.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about common substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Concentrated H₂SO₄ can dry NH₃ gas."},{"key":"b","text":"Fe³⁺ turns KSCN solution blood-red."},{"key":"c","text":"Na₂CO₃ decomposes easily on heating."},{"key":"d","text":"Cu reacts with dilute H₂SO₄ to give H₂."}]$j$::jsonb, 'engine:C2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about common substances is correct?$j$ and x.options = $j$[{"key":"a","text":"Concentrated H₂SO₄ can dry NH₃ gas."},{"key":"b","text":"Fe³⁺ turns KSCN solution blood-red."},{"key":"c","text":"Na₂CO₃ decomposes easily on heating."},{"key":"d","text":"Cu reacts with dilute H₂SO₄ to give H₂."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Classic test for Fe³⁺.

Why not the others:
- **A:** False: NH₃ is basic and reacts with H₂SO₄.
- **C:** False: Na₂CO₃ is stable; NaHCO₃ decomposes.
- **D:** False: Cu is below H in the activity series.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about common substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Iron does not react with dilute hydrochloric acid."},{"key":"b","text":"Na₂O₂ can supply O₂ in breathing masks."},{"key":"c","text":"Concentrated H₂SO₄ can dry NH₃ gas."},{"key":"d","text":"Cu reacts with dilute H₂SO₄ to give H₂."}]$j$::jsonb, 'engine:C2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about common substances is correct?$j$ and x.options = $j$[{"key":"a","text":"Iron does not react with dilute hydrochloric acid."},{"key":"b","text":"Na₂O₂ can supply O₂ in breathing masks."},{"key":"c","text":"Concentrated H₂SO₄ can dry NH₃ gas."},{"key":"d","text":"Cu reacts with dilute H₂SO₄ to give H₂."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: 2Na₂O₂ + 2CO₂ → 2Na₂CO₃ + O₂.

Why not the others:
- **A:** False: Fe + 2HCl → FeCl₂ + H₂.
- **C:** False: NH₃ is basic and reacts with H₂SO₄.
- **D:** False: Cu is below H in the activity series.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about common substances is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Fe³⁺ turns KSCN solution blood-red."},{"key":"b","text":"Na₂O₂ can supply O₂ in breathing masks."},{"key":"c","text":"Iron does not react with dilute hydrochloric acid."},{"key":"d","text":"Concentrated H₂SO₄ can dry Cl₂ gas."}]$j$::jsonb, 'engine:C2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about common substances is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Fe³⁺ turns KSCN solution blood-red."},{"key":"b","text":"Na₂O₂ can supply O₂ in breathing masks."},{"key":"c","text":"Iron does not react with dilute hydrochloric acid."},{"key":"d","text":"Concentrated H₂SO₄ can dry Cl₂ gas."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Fe + 2HCl → FeCl₂ + H₂.

Why not the others:
- **A:** True: Classic test for Fe³⁺.
- **B:** True: 2Na₂O₂ + 2CO₂ → 2Na₂CO₃ + O₂.
- **D:** True: It is a drying agent and does not react with Cl₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about common substances is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Iron does not react with dilute hydrochloric acid."},{"key":"b","text":"Al reacts with both HCl and NaOH solution."},{"key":"c","text":"Na₂O₂ can supply O₂ in breathing masks."},{"key":"d","text":"Concentrated H₂SO₄ can dry Cl₂ gas."}]$j$::jsonb, 'engine:C2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about common substances is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Iron does not react with dilute hydrochloric acid."},{"key":"b","text":"Al reacts with both HCl and NaOH solution."},{"key":"c","text":"Na₂O₂ can supply O₂ in breathing masks."},{"key":"d","text":"Concentrated H₂SO₄ can dry Cl₂ gas."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Fe + 2HCl → FeCl₂ + H₂.

Why not the others:
- **B:** True: Al is amphoteric in behaviour.
- **C:** True: 2Na₂O₂ + 2CO₂ → 2Na₂CO₃ + O₂.
- **D:** True: It is a drying agent and does not react with Cl₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about common substances is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Iron does not react with dilute hydrochloric acid."},{"key":"b","text":"Concentrated H₂SO₄ can dry Cl₂ gas."},{"key":"c","text":"Fe³⁺ turns KSCN solution blood-red."},{"key":"d","text":"NaHCO₃ decomposes on heating to give CO₂."}]$j$::jsonb, 'engine:C2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about common substances is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Iron does not react with dilute hydrochloric acid."},{"key":"b","text":"Concentrated H₂SO₄ can dry Cl₂ gas."},{"key":"c","text":"Fe³⁺ turns KSCN solution blood-red."},{"key":"d","text":"NaHCO₃ decomposes on heating to give CO₂."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Fe + 2HCl → FeCl₂ + H₂.

Why not the others:
- **B:** True: It is a drying agent and does not react with Cl₂.
- **C:** True: Classic test for Fe³⁺.
- **D:** True: 2NaHCO₃ → Na₂CO₃ + H₂O + CO₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about common substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Na₂CO₃ decomposes easily on heating."},{"key":"b","text":"Iron does not react with dilute hydrochloric acid."},{"key":"c","text":"Concentrated H₂SO₄ can dry Cl₂ gas."},{"key":"d","text":"Concentrated H₂SO₄ can dry NH₃ gas."}]$j$::jsonb, 'engine:C2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about common substances is correct?$j$ and x.options = $j$[{"key":"a","text":"Na₂CO₃ decomposes easily on heating."},{"key":"b","text":"Iron does not react with dilute hydrochloric acid."},{"key":"c","text":"Concentrated H₂SO₄ can dry Cl₂ gas."},{"key":"d","text":"Concentrated H₂SO₄ can dry NH₃ gas."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: It is a drying agent and does not react with Cl₂.

Why not the others:
- **A:** False: Na₂CO₃ is stable; NaHCO₃ decomposes.
- **B:** False: Fe + 2HCl → FeCl₂ + H₂.
- **D:** False: NH₃ is basic and reacts with H₂SO₄.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about common substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cu reacts with dilute H₂SO₄ to give H₂."},{"key":"b","text":"Na₂CO₃ decomposes easily on heating."},{"key":"c","text":"Concentrated H₂SO₄ can dry Cl₂ gas."},{"key":"d","text":"Iron does not react with dilute hydrochloric acid."}]$j$::jsonb, 'engine:C2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about common substances is correct?$j$ and x.options = $j$[{"key":"a","text":"Cu reacts with dilute H₂SO₄ to give H₂."},{"key":"b","text":"Na₂CO₃ decomposes easily on heating."},{"key":"c","text":"Concentrated H₂SO₄ can dry Cl₂ gas."},{"key":"d","text":"Iron does not react with dilute hydrochloric acid."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: It is a drying agent and does not react with Cl₂.

Why not the others:
- **A:** False: Cu is below H in the activity series.
- **B:** False: Na₂CO₃ is stable; NaHCO₃ decomposes.
- **D:** False: Fe + 2HCl → FeCl₂ + H₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about common substances is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NaHCO₃ decomposes on heating to give CO₂."},{"key":"b","text":"Cu reacts with dilute H₂SO₄ to give H₂."},{"key":"c","text":"Al reacts with both HCl and NaOH solution."},{"key":"d","text":"Concentrated H₂SO₄ can dry Cl₂ gas."}]$j$::jsonb, 'engine:C2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about common substances is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"NaHCO₃ decomposes on heating to give CO₂."},{"key":"b","text":"Cu reacts with dilute H₂SO₄ to give H₂."},{"key":"c","text":"Al reacts with both HCl and NaOH solution."},{"key":"d","text":"Concentrated H₂SO₄ can dry Cl₂ gas."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Cu is below H in the activity series.

Why not the others:
- **A:** True: 2NaHCO₃ → Na₂CO₃ + H₂O + CO₂.
- **C:** True: Al is amphoteric in behaviour.
- **D:** True: It is a drying agent and does not react with Cl₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about common substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Na₂CO₃ decomposes easily on heating."},{"key":"b","text":"Cu reacts with dilute H₂SO₄ to give H₂."},{"key":"c","text":"Na₂O₂ can supply O₂ in breathing masks."},{"key":"d","text":"Concentrated H₂SO₄ can dry NH₃ gas."}]$j$::jsonb, 'engine:C2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about common substances is correct?$j$ and x.options = $j$[{"key":"a","text":"Na₂CO₃ decomposes easily on heating."},{"key":"b","text":"Cu reacts with dilute H₂SO₄ to give H₂."},{"key":"c","text":"Na₂O₂ can supply O₂ in breathing masks."},{"key":"d","text":"Concentrated H₂SO₄ can dry NH₃ gas."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: 2Na₂O₂ + 2CO₂ → 2Na₂CO₃ + O₂.

Why not the others:
- **A:** False: Na₂CO₃ is stable; NaHCO₃ decomposes.
- **B:** False: Cu is below H in the activity series.
- **D:** False: NH₃ is basic and reacts with H₂SO₄.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about common substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Concentrated H₂SO₄ can dry NH₃ gas."},{"key":"b","text":"Cu reacts with dilute H₂SO₄ to give H₂."},{"key":"c","text":"Iron does not react with dilute hydrochloric acid."},{"key":"d","text":"NaHCO₃ decomposes on heating to give CO₂."}]$j$::jsonb, 'engine:C2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about common substances is correct?$j$ and x.options = $j$[{"key":"a","text":"Concentrated H₂SO₄ can dry NH₃ gas."},{"key":"b","text":"Cu reacts with dilute H₂SO₄ to give H₂."},{"key":"c","text":"Iron does not react with dilute hydrochloric acid."},{"key":"d","text":"NaHCO₃ decomposes on heating to give CO₂."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: 2NaHCO₃ → Na₂CO₃ + H₂O + CO₂.

Why not the others:
- **A:** False: NH₃ is basic and reacts with H₂SO₄.
- **B:** False: Cu is below H in the activity series.
- **C:** False: Fe + 2HCl → FeCl₂ + H₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about common substances is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Iron does not react with dilute hydrochloric acid."},{"key":"b","text":"Concentrated H₂SO₄ can dry Cl₂ gas."},{"key":"c","text":"NaHCO₃ decomposes on heating to give CO₂."},{"key":"d","text":"Na₂O₂ can supply O₂ in breathing masks."}]$j$::jsonb, 'engine:C2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about common substances is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Iron does not react with dilute hydrochloric acid."},{"key":"b","text":"Concentrated H₂SO₄ can dry Cl₂ gas."},{"key":"c","text":"NaHCO₃ decomposes on heating to give CO₂."},{"key":"d","text":"Na₂O₂ can supply O₂ in breathing masks."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Fe + 2HCl → FeCl₂ + H₂.

Why not the others:
- **B:** True: It is a drying agent and does not react with Cl₂.
- **C:** True: 2NaHCO₃ → Na₂CO₃ + H₂O + CO₂.
- **D:** True: 2Na₂O₂ + 2CO₂ → 2Na₂CO₃ + O₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about common substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Concentrated H₂SO₄ can dry NH₃ gas."},{"key":"b","text":"Iron does not react with dilute hydrochloric acid."},{"key":"c","text":"Cu reacts with dilute H₂SO₄ to give H₂."},{"key":"d","text":"Concentrated H₂SO₄ can dry Cl₂ gas."}]$j$::jsonb, 'engine:C2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about common substances is correct?$j$ and x.options = $j$[{"key":"a","text":"Concentrated H₂SO₄ can dry NH₃ gas."},{"key":"b","text":"Iron does not react with dilute hydrochloric acid."},{"key":"c","text":"Cu reacts with dilute H₂SO₄ to give H₂."},{"key":"d","text":"Concentrated H₂SO₄ can dry Cl₂ gas."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: It is a drying agent and does not react with Cl₂.

Why not the others:
- **A:** False: NH₃ is basic and reacts with H₂SO₄.
- **B:** False: Fe + 2HCl → FeCl₂ + H₂.
- **C:** False: Cu is below H in the activity series.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about common substances is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Iron does not react with dilute hydrochloric acid."},{"key":"b","text":"Na₂O₂ can supply O₂ in breathing masks."},{"key":"c","text":"Fe³⁺ turns KSCN solution blood-red."},{"key":"d","text":"Al reacts with both HCl and NaOH solution."}]$j$::jsonb, 'engine:C2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about common substances is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Iron does not react with dilute hydrochloric acid."},{"key":"b","text":"Na₂O₂ can supply O₂ in breathing masks."},{"key":"c","text":"Fe³⁺ turns KSCN solution blood-red."},{"key":"d","text":"Al reacts with both HCl and NaOH solution."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Fe + 2HCl → FeCl₂ + H₂.

Why not the others:
- **B:** True: 2Na₂O₂ + 2CO₂ → 2Na₂CO₃ + O₂.
- **C:** True: Classic test for Fe³⁺.
- **D:** True: Al is amphoteric in behaviour.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about common substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Fe³⁺ turns KSCN solution blood-red."},{"key":"b","text":"Na₂CO₃ decomposes easily on heating."},{"key":"c","text":"Concentrated H₂SO₄ can dry NH₃ gas."},{"key":"d","text":"Iron does not react with dilute hydrochloric acid."}]$j$::jsonb, 'engine:C2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about common substances is correct?$j$ and x.options = $j$[{"key":"a","text":"Fe³⁺ turns KSCN solution blood-red."},{"key":"b","text":"Na₂CO₃ decomposes easily on heating."},{"key":"c","text":"Concentrated H₂SO₄ can dry NH₃ gas."},{"key":"d","text":"Iron does not react with dilute hydrochloric acid."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Classic test for Fe³⁺.

Why not the others:
- **B:** False: Na₂CO₃ is stable; NaHCO₃ decomposes.
- **C:** False: NH₃ is basic and reacts with H₂SO₄.
- **D:** False: Fe + 2HCl → FeCl₂ + H₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about common substances is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Fe³⁺ turns KSCN solution blood-red."},{"key":"b","text":"Na₂O₂ can supply O₂ in breathing masks."},{"key":"c","text":"Concentrated H₂SO₄ can dry NH₃ gas."},{"key":"d","text":"NaHCO₃ decomposes on heating to give CO₂."}]$j$::jsonb, 'engine:C2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about common substances is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Fe³⁺ turns KSCN solution blood-red."},{"key":"b","text":"Na₂O₂ can supply O₂ in breathing masks."},{"key":"c","text":"Concentrated H₂SO₄ can dry NH₃ gas."},{"key":"d","text":"NaHCO₃ decomposes on heating to give CO₂."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: NH₃ is basic and reacts with H₂SO₄.

Why not the others:
- **A:** True: Classic test for Fe³⁺.
- **B:** True: 2Na₂O₂ + 2CO₂ → 2Na₂CO₃ + O₂.
- **D:** True: 2NaHCO₃ → Na₂CO₃ + H₂O + CO₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about common substances is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NaHCO₃ decomposes on heating to give CO₂."},{"key":"b","text":"Na₂O₂ can supply O₂ in breathing masks."},{"key":"c","text":"Cu reacts with dilute H₂SO₄ to give H₂."},{"key":"d","text":"Fe³⁺ turns KSCN solution blood-red."}]$j$::jsonb, 'engine:C2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about common substances is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"NaHCO₃ decomposes on heating to give CO₂."},{"key":"b","text":"Na₂O₂ can supply O₂ in breathing masks."},{"key":"c","text":"Cu reacts with dilute H₂SO₄ to give H₂."},{"key":"d","text":"Fe³⁺ turns KSCN solution blood-red."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Cu is below H in the activity series.

Why not the others:
- **A:** True: 2NaHCO₃ → Na₂CO₃ + H₂O + CO₂.
- **B:** True: 2Na₂O₂ + 2CO₂ → 2Na₂CO₃ + O₂.
- **D:** True: Classic test for Fe³⁺.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about common substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Concentrated H₂SO₄ can dry NH₃ gas."},{"key":"b","text":"Al reacts with both HCl and NaOH solution."},{"key":"c","text":"Na₂CO₃ decomposes easily on heating."},{"key":"d","text":"Iron does not react with dilute hydrochloric acid."}]$j$::jsonb, 'engine:C2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about common substances is correct?$j$ and x.options = $j$[{"key":"a","text":"Concentrated H₂SO₄ can dry NH₃ gas."},{"key":"b","text":"Al reacts with both HCl and NaOH solution."},{"key":"c","text":"Na₂CO₃ decomposes easily on heating."},{"key":"d","text":"Iron does not react with dilute hydrochloric acid."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Al is amphoteric in behaviour.

Why not the others:
- **A:** False: NH₃ is basic and reacts with H₂SO₄.
- **C:** False: Na₂CO₃ is stable; NaHCO₃ decomposes.
- **D:** False: Fe + 2HCl → FeCl₂ + H₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about common substances is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Iron does not react with dilute hydrochloric acid."},{"key":"b","text":"Al reacts with both HCl and NaOH solution."},{"key":"c","text":"Fe³⁺ turns KSCN solution blood-red."},{"key":"d","text":"Concentrated H₂SO₄ can dry Cl₂ gas."}]$j$::jsonb, 'engine:C2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about common substances is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Iron does not react with dilute hydrochloric acid."},{"key":"b","text":"Al reacts with both HCl and NaOH solution."},{"key":"c","text":"Fe³⁺ turns KSCN solution blood-red."},{"key":"d","text":"Concentrated H₂SO₄ can dry Cl₂ gas."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Fe + 2HCl → FeCl₂ + H₂.

Why not the others:
- **B:** True: Al is amphoteric in behaviour.
- **C:** True: Classic test for Fe³⁺.
- **D:** True: It is a drying agent and does not react with Cl₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about common substances is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NaHCO₃ decomposes on heating to give CO₂."},{"key":"b","text":"Fe³⁺ turns KSCN solution blood-red."},{"key":"c","text":"Na₂O₂ can supply O₂ in breathing masks."},{"key":"d","text":"Iron does not react with dilute hydrochloric acid."}]$j$::jsonb, 'engine:C2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about common substances is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"NaHCO₃ decomposes on heating to give CO₂."},{"key":"b","text":"Fe³⁺ turns KSCN solution blood-red."},{"key":"c","text":"Na₂O₂ can supply O₂ in breathing masks."},{"key":"d","text":"Iron does not react with dilute hydrochloric acid."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Fe + 2HCl → FeCl₂ + H₂.

Why not the others:
- **A:** True: 2NaHCO₃ → Na₂CO₃ + H₂O + CO₂.
- **B:** True: Classic test for Fe³⁺.
- **C:** True: 2Na₂O₂ + 2CO₂ → 2Na₂CO₃ + O₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about common substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cu reacts with dilute H₂SO₄ to give H₂."},{"key":"b","text":"Na₂CO₃ decomposes easily on heating."},{"key":"c","text":"Concentrated H₂SO₄ can dry NH₃ gas."},{"key":"d","text":"NaHCO₃ decomposes on heating to give CO₂."}]$j$::jsonb, 'engine:C2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about common substances is correct?$j$ and x.options = $j$[{"key":"a","text":"Cu reacts with dilute H₂SO₄ to give H₂."},{"key":"b","text":"Na₂CO₃ decomposes easily on heating."},{"key":"c","text":"Concentrated H₂SO₄ can dry NH₃ gas."},{"key":"d","text":"NaHCO₃ decomposes on heating to give CO₂."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: 2NaHCO₃ → Na₂CO₃ + H₂O + CO₂.

Why not the others:
- **A:** False: Cu is below H in the activity series.
- **B:** False: Na₂CO₃ is stable; NaHCO₃ decomposes.
- **C:** False: NH₃ is basic and reacts with H₂SO₄.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about common substances is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Na₂CO₃ decomposes easily on heating."},{"key":"b","text":"Na₂O₂ can supply O₂ in breathing masks."},{"key":"c","text":"Concentrated H₂SO₄ can dry Cl₂ gas."},{"key":"d","text":"NaHCO₃ decomposes on heating to give CO₂."}]$j$::jsonb, 'engine:C2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about common substances is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Na₂CO₃ decomposes easily on heating."},{"key":"b","text":"Na₂O₂ can supply O₂ in breathing masks."},{"key":"c","text":"Concentrated H₂SO₄ can dry Cl₂ gas."},{"key":"d","text":"NaHCO₃ decomposes on heating to give CO₂."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Na₂CO₃ is stable; NaHCO₃ decomposes.

Why not the others:
- **B:** True: 2Na₂O₂ + 2CO₂ → 2Na₂CO₃ + O₂.
- **C:** True: It is a drying agent and does not react with Cl₂.
- **D:** True: 2NaHCO₃ → Na₂CO₃ + H₂O + CO₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about common substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Na₂CO₃ decomposes easily on heating."},{"key":"b","text":"Iron does not react with dilute hydrochloric acid."},{"key":"c","text":"NaHCO₃ decomposes on heating to give CO₂."},{"key":"d","text":"Cu reacts with dilute H₂SO₄ to give H₂."}]$j$::jsonb, 'engine:C2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about common substances is correct?$j$ and x.options = $j$[{"key":"a","text":"Na₂CO₃ decomposes easily on heating."},{"key":"b","text":"Iron does not react with dilute hydrochloric acid."},{"key":"c","text":"NaHCO₃ decomposes on heating to give CO₂."},{"key":"d","text":"Cu reacts with dilute H₂SO₄ to give H₂."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: 2NaHCO₃ → Na₂CO₃ + H₂O + CO₂.

Why not the others:
- **A:** False: Na₂CO₃ is stable; NaHCO₃ decomposes.
- **B:** False: Fe + 2HCl → FeCl₂ + H₂.
- **D:** False: Cu is below H in the activity series.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about common substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Iron does not react with dilute hydrochloric acid."},{"key":"b","text":"Al reacts with both HCl and NaOH solution."},{"key":"c","text":"Cu reacts with dilute H₂SO₄ to give H₂."},{"key":"d","text":"Concentrated H₂SO₄ can dry NH₃ gas."}]$j$::jsonb, 'engine:C2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about common substances is correct?$j$ and x.options = $j$[{"key":"a","text":"Iron does not react with dilute hydrochloric acid."},{"key":"b","text":"Al reacts with both HCl and NaOH solution."},{"key":"c","text":"Cu reacts with dilute H₂SO₄ to give H₂."},{"key":"d","text":"Concentrated H₂SO₄ can dry NH₃ gas."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Al is amphoteric in behaviour.

Why not the others:
- **A:** False: Fe + 2HCl → FeCl₂ + H₂.
- **C:** False: Cu is below H in the activity series.
- **D:** False: NH₃ is basic and reacts with H₂SO₄.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about common substances is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NaHCO₃ decomposes on heating to give CO₂."},{"key":"b","text":"Al reacts with both HCl and NaOH solution."},{"key":"c","text":"Concentrated H₂SO₄ can dry Cl₂ gas."},{"key":"d","text":"Concentrated H₂SO₄ can dry NH₃ gas."}]$j$::jsonb, 'engine:C2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about common substances is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"NaHCO₃ decomposes on heating to give CO₂."},{"key":"b","text":"Al reacts with both HCl and NaOH solution."},{"key":"c","text":"Concentrated H₂SO₄ can dry Cl₂ gas."},{"key":"d","text":"Concentrated H₂SO₄ can dry NH₃ gas."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: NH₃ is basic and reacts with H₂SO₄.

Why not the others:
- **A:** True: 2NaHCO₃ → Na₂CO₃ + H₂O + CO₂.
- **B:** True: Al is amphoteric in behaviour.
- **C:** True: It is a drying agent and does not react with Cl₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about common substances is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Fe³⁺ turns KSCN solution blood-red."},{"key":"b","text":"Na₂O₂ can supply O₂ in breathing masks."},{"key":"c","text":"NaHCO₃ decomposes on heating to give CO₂."},{"key":"d","text":"Na₂CO₃ decomposes easily on heating."}]$j$::jsonb, 'engine:C2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about common substances is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Fe³⁺ turns KSCN solution blood-red."},{"key":"b","text":"Na₂O₂ can supply O₂ in breathing masks."},{"key":"c","text":"NaHCO₃ decomposes on heating to give CO₂."},{"key":"d","text":"Na₂CO₃ decomposes easily on heating."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Na₂CO₃ is stable; NaHCO₃ decomposes.

Why not the others:
- **A:** True: Classic test for Fe³⁺.
- **B:** True: 2Na₂O₂ + 2CO₂ → 2Na₂CO₃ + O₂.
- **C:** True: 2NaHCO₃ → Na₂CO₃ + H₂O + CO₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about common substances is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Na₂CO₃ decomposes easily on heating."},{"key":"b","text":"Al reacts with both HCl and NaOH solution."},{"key":"c","text":"NaHCO₃ decomposes on heating to give CO₂."},{"key":"d","text":"Concentrated H₂SO₄ can dry Cl₂ gas."}]$j$::jsonb, 'engine:C2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about common substances is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Na₂CO₃ decomposes easily on heating."},{"key":"b","text":"Al reacts with both HCl and NaOH solution."},{"key":"c","text":"NaHCO₃ decomposes on heating to give CO₂."},{"key":"d","text":"Concentrated H₂SO₄ can dry Cl₂ gas."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Na₂CO₃ is stable; NaHCO₃ decomposes.

Why not the others:
- **B:** True: Al is amphoteric in behaviour.
- **C:** True: 2NaHCO₃ → Na₂CO₃ + H₂O + CO₂.
- **D:** True: It is a drying agent and does not react with Cl₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about common substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Na₂CO₃ decomposes easily on heating."},{"key":"b","text":"Na₂O₂ can supply O₂ in breathing masks."},{"key":"c","text":"Iron does not react with dilute hydrochloric acid."},{"key":"d","text":"Concentrated H₂SO₄ can dry NH₃ gas."}]$j$::jsonb, 'engine:C2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about common substances is correct?$j$ and x.options = $j$[{"key":"a","text":"Na₂CO₃ decomposes easily on heating."},{"key":"b","text":"Na₂O₂ can supply O₂ in breathing masks."},{"key":"c","text":"Iron does not react with dilute hydrochloric acid."},{"key":"d","text":"Concentrated H₂SO₄ can dry NH₃ gas."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: 2Na₂O₂ + 2CO₂ → 2Na₂CO₃ + O₂.

Why not the others:
- **A:** False: Na₂CO₃ is stable; NaHCO₃ decomposes.
- **C:** False: Fe + 2HCl → FeCl₂ + H₂.
- **D:** False: NH₃ is basic and reacts with H₂SO₄.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Iron burns in chlorine. The product is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"FeO"},{"key":"b","text":"FeCl₃"},{"key":"c","text":"Fe₃O₄"},{"key":"d","text":"FeCl₂"}]$j$::jsonb, 'engine:C2.1.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Iron burns in chlorine. The product is:$j$ and x.options = $j$[{"key":"a","text":"FeO"},{"key":"b","text":"FeCl₃"},{"key":"c","text":"Fe₃O₄"},{"key":"d","text":"FeCl₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$2Fe + 3Cl₂ → 2FeCl₃ (Fe + 2HCl gives FeCl₂).

Why not the others:
- **A:** No oxygen involved.
- **C:** That is iron burning in O₂.
- **D:** Cl₂ is a strong oxidant: Fe goes to +3.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many structural isomers does C₄H₁₀ have?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"2"},{"key":"c","text":"1"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:C2.2.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many structural isomers does C₄H₁₀ have?$j$ and x.options = $j$[{"key":"a","text":"3"},{"key":"b","text":"2"},{"key":"c","text":"1"},{"key":"d","text":"4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$n-butane and isobutane (2-methylpropane).

Why not the others:
- **A:** Only two chains are possible for 4 C.
- **C:** Butane AND 2-methylpropane.
- **D:** C₅H₁₂ has 3.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In 2Na + Cl₂ → 2NaCl, the oxidising agent is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"none (not redox)"},{"key":"b","text":"Na"},{"key":"c","text":"NaCl"},{"key":"d","text":"Cl₂"}]$j$::jsonb, 'engine:C2.3.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In 2Na + Cl₂ → 2NaCl, the oxidising agent is:$j$ and x.options = $j$[{"key":"a","text":"none (not redox)"},{"key":"b","text":"Na"},{"key":"c","text":"NaCl"},{"key":"d","text":"Cl₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Cl goes 0 → −1 (gains e⁻): Cl₂ is reduced, so it is the oxidising agent.

Why not the others:
- **A:** Oxidation numbers change: it is redox.
- **B:** Na loses electrons: it is the reducing agent.
- **C:** NaCl is the product.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which reaction is NOT a redox reaction?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Zn + H₂SO₄ → ZnSO₄ + H₂"},{"key":"b","text":"CaCO₃ → CaO + CO₂"},{"key":"c","text":"2H₂O₂ → 2H₂O + O₂"},{"key":"d","text":"Cl₂ + H₂O → HCl + HClO"}]$j$::jsonb, 'engine:C2.3.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which reaction is NOT a redox reaction?$j$ and x.options = $j$[{"key":"a","text":"Zn + H₂SO₄ → ZnSO₄ + H₂"},{"key":"b","text":"CaCO₃ → CaO + CO₂"},{"key":"c","text":"2H₂O₂ → 2H₂O + O₂"},{"key":"d","text":"Cl₂ + H₂O → HCl + HClO"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$No oxidation number changes in CaCO₃ decomposition.

Why not the others:
- **A:** Zn 0 → +2, H +1 → 0.
- **C:** O −1 → −2 and 0.
- **D:** Cl 0 → −1 and +1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which ionic equation is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Cu + 2H⁺ → Cu²⁺ + H₂"},{"key":"b","text":"CaCO₃ + 2H⁺ → Ca²⁺ + H₂CO₃"},{"key":"c","text":"H⁺ + OH⁻ → H₂O (HCl + NaOH)"},{"key":"d","text":"Fe + 2H⁺ → Fe³⁺ + H₂"}]$j$::jsonb, 'engine:C2.4.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which ionic equation is correct?$j$ and x.options = $j$[{"key":"a","text":"Cu + 2H⁺ → Cu²⁺ + H₂"},{"key":"b","text":"CaCO₃ + 2H⁺ → Ca²⁺ + H₂CO₃"},{"key":"c","text":"H⁺ + OH⁻ → H₂O (HCl + NaOH)"},{"key":"d","text":"Fe + 2H⁺ → Fe³⁺ + H₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Strong acid + strong base → H⁺ + OH⁻ → H₂O.

Why not the others:
- **A:** Cu does not react with dilute non-oxidising acids.
- **B:** H₂CO₃ breaks into CO₂ + H₂O.
- **D:** Fe with dilute acid gives Fe²⁺.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many neutrons are in an atom of $^{32}_{16}$S?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"16"},{"key":"b","text":"32"},{"key":"c","text":"48"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:C3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many neutrons are in an atom of $^{32}_{16}$S?$j$ and x.options = $j$[{"key":"a","text":"16"},{"key":"b","text":"32"},{"key":"c","text":"48"},{"key":"d","text":"8"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$N = A − Z = 32 − 16 = 16.

Why not the others:
- **B:** A is protons + neutrons.
- **C:** N = A − Z.
- **D:** A common slip value — recheck each step.

> Mass number A = protons + neutrons; atomic number Z = protons = electrons (neutral atom).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many neutrons are in an atom of $^{16}_{8}$O?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"4"},{"key":"b","text":"8"},{"key":"c","text":"16"},{"key":"d","text":"24"}]$j$::jsonb, 'engine:C3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many neutrons are in an atom of $^{16}_{8}$O?$j$ and x.options = $j$[{"key":"a","text":"4"},{"key":"b","text":"8"},{"key":"c","text":"16"},{"key":"d","text":"24"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$N = A − Z = 16 − 8 = 8.

Why not the others:
- **A:** A common slip value — recheck each step.
- **C:** A is protons + neutrons.
- **D:** N = A − Z.

> Mass number A = protons + neutrons; atomic number Z = protons = electrons (neutral atom).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many neutrons are in an atom of $^{35}_{17}$Cl?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"18"},{"key":"b","text":"35"},{"key":"c","text":"17"},{"key":"d","text":"52"}]$j$::jsonb, 'engine:C3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many neutrons are in an atom of $^{35}_{17}$Cl?$j$ and x.options = $j$[{"key":"a","text":"18"},{"key":"b","text":"35"},{"key":"c","text":"17"},{"key":"d","text":"52"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$N = A − Z = 35 − 17 = 18.

Why not the others:
- **B:** A is protons + neutrons.
- **C:** Z is the number of protons.
- **D:** N = A − Z.

> Mass number A = protons + neutrons; atomic number Z = protons = electrons (neutral atom).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many neutrons are in an atom of $^{27}_{13}$Al?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"13"},{"key":"b","text":"27"},{"key":"c","text":"14"},{"key":"d","text":"40"}]$j$::jsonb, 'engine:C3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many neutrons are in an atom of $^{27}_{13}$Al?$j$ and x.options = $j$[{"key":"a","text":"13"},{"key":"b","text":"27"},{"key":"c","text":"14"},{"key":"d","text":"40"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$N = A − Z = 27 − 13 = 14.

Why not the others:
- **A:** Z is the number of protons.
- **B:** A is protons + neutrons.
- **D:** N = A − Z.

> Mass number A = protons + neutrons; atomic number Z = protons = electrons (neutral atom).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many neutrons are in an atom of $^{24}_{12}$Mg?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"12"},{"key":"b","text":"6"},{"key":"c","text":"36"},{"key":"d","text":"24"}]$j$::jsonb, 'engine:C3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many neutrons are in an atom of $^{24}_{12}$Mg?$j$ and x.options = $j$[{"key":"a","text":"12"},{"key":"b","text":"6"},{"key":"c","text":"36"},{"key":"d","text":"24"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$N = A − Z = 24 − 12 = 12.

Why not the others:
- **B:** A common slip value — recheck each step.
- **C:** N = A − Z.
- **D:** A is protons + neutrons.

> Mass number A = protons + neutrons; atomic number Z = protons = electrons (neutral atom).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many neutrons are in an atom of $^{39}_{19}$K?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"19"},{"key":"b","text":"58"},{"key":"c","text":"39"},{"key":"d","text":"20"}]$j$::jsonb, 'engine:C3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many neutrons are in an atom of $^{39}_{19}$K?$j$ and x.options = $j$[{"key":"a","text":"19"},{"key":"b","text":"58"},{"key":"c","text":"39"},{"key":"d","text":"20"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$N = A − Z = 39 − 19 = 20.

Why not the others:
- **A:** Z is the number of protons.
- **B:** N = A − Z.
- **C:** A is protons + neutrons.

> Mass number A = protons + neutrons; atomic number Z = protons = electrons (neutral atom).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many neutrons are in an atom of $^{23}_{11}$Na?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"12"},{"key":"b","text":"11"},{"key":"c","text":"23"},{"key":"d","text":"34"}]$j$::jsonb, 'engine:C3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many neutrons are in an atom of $^{23}_{11}$Na?$j$ and x.options = $j$[{"key":"a","text":"12"},{"key":"b","text":"11"},{"key":"c","text":"23"},{"key":"d","text":"34"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$N = A − Z = 23 − 11 = 12.

Why not the others:
- **B:** Z is the number of protons.
- **C:** A is protons + neutrons.
- **D:** N = A − Z.

> Mass number A = protons + neutrons; atomic number Z = protons = electrons (neutral atom).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which substance contains only covalent bonds?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"NaCl"},{"key":"b","text":"HCl"},{"key":"c","text":"MgO"},{"key":"d","text":"NaOH"}]$j$::jsonb, 'engine:C3.2.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which substance contains only covalent bonds?$j$ and x.options = $j$[{"key":"a","text":"NaCl"},{"key":"b","text":"HCl"},{"key":"c","text":"MgO"},{"key":"d","text":"NaOH"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Non-metal + non-metal → covalent.

Why not the others:
- **A:** NaCl is ionic.
- **C:** MgO is ionic.
- **D:** NaOH has ionic (Na⁺–OH⁻) AND covalent (O–H) bonds.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Diamond is a covalent network solid."},{"key":"b","text":"NH₃ is a polar molecule."},{"key":"c","text":"All substances with covalent bonds have low melting points."},{"key":"d","text":"CO₂ is a linear, non-polar molecule."}]$j$::jsonb, 'engine:C3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Diamond is a covalent network solid."},{"key":"b","text":"NH₃ is a polar molecule."},{"key":"c","text":"All substances with covalent bonds have low melting points."},{"key":"d","text":"CO₂ is a linear, non-polar molecule."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Diamond and SiO₂ are very high.

Why not the others:
- **A:** True: Very high melting point.
- **B:** True: Pyramidal shape.
- **D:** True: The two C=O dipoles cancel.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Solid NaCl conducts electricity."},{"key":"b","text":"H₂O is a linear molecule."},{"key":"c","text":"NH₃ is a polar molecule."},{"key":"d","text":"All substances with covalent bonds have low melting points."}]$j$::jsonb, 'engine:C3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"Solid NaCl conducts electricity."},{"key":"b","text":"H₂O is a linear molecule."},{"key":"c","text":"NH₃ is a polar molecule."},{"key":"d","text":"All substances with covalent bonds have low melting points."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Pyramidal shape.

Why not the others:
- **A:** False: Ions are fixed in the solid.
- **B:** False: It is bent (≈104.5°).
- **D:** False: Diamond and SiO₂ are very high.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"H₂O is a linear molecule."},{"key":"b","text":"CH₄ molecules are held together by hydrogen bonds."},{"key":"c","text":"Solid NaCl conducts electricity."},{"key":"d","text":"CO₂ is a linear, non-polar molecule."}]$j$::jsonb, 'engine:C3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"H₂O is a linear molecule."},{"key":"b","text":"CH₄ molecules are held together by hydrogen bonds."},{"key":"c","text":"Solid NaCl conducts electricity."},{"key":"d","text":"CO₂ is a linear, non-polar molecule."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: The two C=O dipoles cancel.

Why not the others:
- **A:** False: It is bent (≈104.5°).
- **B:** False: C–H does not hydrogen-bond.
- **C:** False: Ions are fixed in the solid.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Diamond is a covalent network solid."},{"key":"b","text":"NH₃ is a polar molecule."},{"key":"c","text":"All substances with covalent bonds have low melting points."},{"key":"d","text":"NaCl conducts electricity when molten."}]$j$::jsonb, 'engine:C3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Diamond is a covalent network solid."},{"key":"b","text":"NH₃ is a polar molecule."},{"key":"c","text":"All substances with covalent bonds have low melting points."},{"key":"d","text":"NaCl conducts electricity when molten."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Diamond and SiO₂ are very high.

Why not the others:
- **A:** True: Very high melting point.
- **B:** True: Pyramidal shape.
- **D:** True: Free-moving ions.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CO₂ is a linear, non-polar molecule."},{"key":"b","text":"Diamond is a covalent network solid."},{"key":"c","text":"NH₃ is a polar molecule."},{"key":"d","text":"Solid NaCl conducts electricity."}]$j$::jsonb, 'engine:C3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"CO₂ is a linear, non-polar molecule."},{"key":"b","text":"Diamond is a covalent network solid."},{"key":"c","text":"NH₃ is a polar molecule."},{"key":"d","text":"Solid NaCl conducts electricity."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Ions are fixed in the solid.

Why not the others:
- **A:** True: The two C=O dipoles cancel.
- **B:** True: Very high melting point.
- **C:** True: Pyramidal shape.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Solid NaCl conducts electricity."},{"key":"b","text":"All substances with covalent bonds have low melting points."},{"key":"c","text":"NH₃ is a polar molecule."},{"key":"d","text":"CH₄ molecules are held together by hydrogen bonds."}]$j$::jsonb, 'engine:C3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"Solid NaCl conducts electricity."},{"key":"b","text":"All substances with covalent bonds have low melting points."},{"key":"c","text":"NH₃ is a polar molecule."},{"key":"d","text":"CH₄ molecules are held together by hydrogen bonds."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Pyramidal shape.

Why not the others:
- **A:** False: Ions are fixed in the solid.
- **B:** False: Diamond and SiO₂ are very high.
- **D:** False: C–H does not hydrogen-bond.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CH₄ molecules are held together by hydrogen bonds."},{"key":"b","text":"Diamond is a covalent network solid."},{"key":"c","text":"Solid NaCl conducts electricity."},{"key":"d","text":"All substances with covalent bonds have low melting points."}]$j$::jsonb, 'engine:C3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"CH₄ molecules are held together by hydrogen bonds."},{"key":"b","text":"Diamond is a covalent network solid."},{"key":"c","text":"Solid NaCl conducts electricity."},{"key":"d","text":"All substances with covalent bonds have low melting points."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Very high melting point.

Why not the others:
- **A:** False: C–H does not hydrogen-bond.
- **C:** False: Ions are fixed in the solid.
- **D:** False: Diamond and SiO₂ are very high.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"H₂O is a linear molecule."},{"key":"b","text":"NaCl conducts electricity when molten."},{"key":"c","text":"CO₂ is a linear, non-polar molecule."},{"key":"d","text":"NH₃ is a polar molecule."}]$j$::jsonb, 'engine:C3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"H₂O is a linear molecule."},{"key":"b","text":"NaCl conducts electricity when molten."},{"key":"c","text":"CO₂ is a linear, non-polar molecule."},{"key":"d","text":"NH₃ is a polar molecule."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: It is bent (≈104.5°).

Why not the others:
- **B:** True: Free-moving ions.
- **C:** True: The two C=O dipoles cancel.
- **D:** True: Pyramidal shape.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CO₂ is a linear, non-polar molecule."},{"key":"b","text":"Diamond is a covalent network solid."},{"key":"c","text":"Solid NaCl conducts electricity."},{"key":"d","text":"NaCl conducts electricity when molten."}]$j$::jsonb, 'engine:C3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"CO₂ is a linear, non-polar molecule."},{"key":"b","text":"Diamond is a covalent network solid."},{"key":"c","text":"Solid NaCl conducts electricity."},{"key":"d","text":"NaCl conducts electricity when molten."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Ions are fixed in the solid.

Why not the others:
- **A:** True: The two C=O dipoles cancel.
- **B:** True: Very high melting point.
- **D:** True: Free-moving ions.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NaCl conducts electricity when molten."},{"key":"b","text":"All substances with covalent bonds have low melting points."},{"key":"c","text":"H₂O is a linear molecule."},{"key":"d","text":"Solid NaCl conducts electricity."}]$j$::jsonb, 'engine:C3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"NaCl conducts electricity when molten."},{"key":"b","text":"All substances with covalent bonds have low melting points."},{"key":"c","text":"H₂O is a linear molecule."},{"key":"d","text":"Solid NaCl conducts electricity."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Free-moving ions.

Why not the others:
- **B:** False: Diamond and SiO₂ are very high.
- **C:** False: It is bent (≈104.5°).
- **D:** False: Ions are fixed in the solid.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CH₄ molecules are held together by hydrogen bonds."},{"key":"b","text":"NH₃ is a polar molecule."},{"key":"c","text":"CO₂ is a linear, non-polar molecule."},{"key":"d","text":"Diamond is a covalent network solid."}]$j$::jsonb, 'engine:C3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"CH₄ molecules are held together by hydrogen bonds."},{"key":"b","text":"NH₃ is a polar molecule."},{"key":"c","text":"CO₂ is a linear, non-polar molecule."},{"key":"d","text":"Diamond is a covalent network solid."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: C–H does not hydrogen-bond.

Why not the others:
- **B:** True: Pyramidal shape.
- **C:** True: The two C=O dipoles cancel.
- **D:** True: Very high melting point.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CO₂ is a linear, non-polar molecule."},{"key":"b","text":"Solid NaCl conducts electricity."},{"key":"c","text":"CH₄ molecules are held together by hydrogen bonds."},{"key":"d","text":"All substances with covalent bonds have low melting points."}]$j$::jsonb, 'engine:C3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"CO₂ is a linear, non-polar molecule."},{"key":"b","text":"Solid NaCl conducts electricity."},{"key":"c","text":"CH₄ molecules are held together by hydrogen bonds."},{"key":"d","text":"All substances with covalent bonds have low melting points."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: The two C=O dipoles cancel.

Why not the others:
- **B:** False: Ions are fixed in the solid.
- **C:** False: C–H does not hydrogen-bond.
- **D:** False: Diamond and SiO₂ are very high.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NaCl conducts electricity when molten."},{"key":"b","text":"CH₄ molecules are held together by hydrogen bonds."},{"key":"c","text":"Solid NaCl conducts electricity."},{"key":"d","text":"H₂O is a linear molecule."}]$j$::jsonb, 'engine:C3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"NaCl conducts electricity when molten."},{"key":"b","text":"CH₄ molecules are held together by hydrogen bonds."},{"key":"c","text":"Solid NaCl conducts electricity."},{"key":"d","text":"H₂O is a linear molecule."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Free-moving ions.

Why not the others:
- **B:** False: C–H does not hydrogen-bond.
- **C:** False: Ions are fixed in the solid.
- **D:** False: It is bent (≈104.5°).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NH₃ is a polar molecule."},{"key":"b","text":"CH₄ molecules are held together by hydrogen bonds."},{"key":"c","text":"All substances with covalent bonds have low melting points."},{"key":"d","text":"H₂O is a linear molecule."}]$j$::jsonb, 'engine:C3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"NH₃ is a polar molecule."},{"key":"b","text":"CH₄ molecules are held together by hydrogen bonds."},{"key":"c","text":"All substances with covalent bonds have low melting points."},{"key":"d","text":"H₂O is a linear molecule."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Pyramidal shape.

Why not the others:
- **B:** False: C–H does not hydrogen-bond.
- **C:** False: Diamond and SiO₂ are very high.
- **D:** False: It is bent (≈104.5°).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CH₄ molecules are held together by hydrogen bonds."},{"key":"b","text":"Diamond is a covalent network solid."},{"key":"c","text":"NH₃ is a polar molecule."},{"key":"d","text":"NaCl conducts electricity when molten."}]$j$::jsonb, 'engine:C3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"CH₄ molecules are held together by hydrogen bonds."},{"key":"b","text":"Diamond is a covalent network solid."},{"key":"c","text":"NH₃ is a polar molecule."},{"key":"d","text":"NaCl conducts electricity when molten."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: C–H does not hydrogen-bond.

Why not the others:
- **B:** True: Very high melting point.
- **C:** True: Pyramidal shape.
- **D:** True: Free-moving ions.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NH₃ is a polar molecule."},{"key":"b","text":"NaCl conducts electricity when molten."},{"key":"c","text":"CH₄ molecules are held together by hydrogen bonds."},{"key":"d","text":"CO₂ is a linear, non-polar molecule."}]$j$::jsonb, 'engine:C3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"NH₃ is a polar molecule."},{"key":"b","text":"NaCl conducts electricity when molten."},{"key":"c","text":"CH₄ molecules are held together by hydrogen bonds."},{"key":"d","text":"CO₂ is a linear, non-polar molecule."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: C–H does not hydrogen-bond.

Why not the others:
- **A:** True: Pyramidal shape.
- **B:** True: Free-moving ions.
- **D:** True: The two C=O dipoles cancel.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CH₄ molecules are held together by hydrogen bonds."},{"key":"b","text":"Diamond is a covalent network solid."},{"key":"c","text":"CO₂ is a linear, non-polar molecule."},{"key":"d","text":"NaCl conducts electricity when molten."}]$j$::jsonb, 'engine:C3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"CH₄ molecules are held together by hydrogen bonds."},{"key":"b","text":"Diamond is a covalent network solid."},{"key":"c","text":"CO₂ is a linear, non-polar molecule."},{"key":"d","text":"NaCl conducts electricity when molten."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: C–H does not hydrogen-bond.

Why not the others:
- **B:** True: Very high melting point.
- **C:** True: The two C=O dipoles cancel.
- **D:** True: Free-moving ions.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"H₂O is a linear molecule."},{"key":"b","text":"All substances with covalent bonds have low melting points."},{"key":"c","text":"CO₂ is a linear, non-polar molecule."},{"key":"d","text":"CH₄ molecules are held together by hydrogen bonds."}]$j$::jsonb, 'engine:C3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"H₂O is a linear molecule."},{"key":"b","text":"All substances with covalent bonds have low melting points."},{"key":"c","text":"CO₂ is a linear, non-polar molecule."},{"key":"d","text":"CH₄ molecules are held together by hydrogen bonds."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: The two C=O dipoles cancel.

Why not the others:
- **A:** False: It is bent (≈104.5°).
- **B:** False: Diamond and SiO₂ are very high.
- **D:** False: C–H does not hydrogen-bond.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"All substances with covalent bonds have low melting points."},{"key":"b","text":"NH₃ is a polar molecule."},{"key":"c","text":"CO₂ is a linear, non-polar molecule."},{"key":"d","text":"NaCl conducts electricity when molten."}]$j$::jsonb, 'engine:C3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"All substances with covalent bonds have low melting points."},{"key":"b","text":"NH₃ is a polar molecule."},{"key":"c","text":"CO₂ is a linear, non-polar molecule."},{"key":"d","text":"NaCl conducts electricity when molten."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Diamond and SiO₂ are very high.

Why not the others:
- **B:** True: Pyramidal shape.
- **C:** True: The two C=O dipoles cancel.
- **D:** True: Free-moving ions.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CH₄ molecules are held together by hydrogen bonds."},{"key":"b","text":"NaCl conducts electricity when molten."},{"key":"c","text":"All substances with covalent bonds have low melting points."},{"key":"d","text":"H₂O is a linear molecule."}]$j$::jsonb, 'engine:C3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"CH₄ molecules are held together by hydrogen bonds."},{"key":"b","text":"NaCl conducts electricity when molten."},{"key":"c","text":"All substances with covalent bonds have low melting points."},{"key":"d","text":"H₂O is a linear molecule."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Free-moving ions.

Why not the others:
- **A:** False: C–H does not hydrogen-bond.
- **C:** False: Diamond and SiO₂ are very high.
- **D:** False: It is bent (≈104.5°).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CO₂ is a linear, non-polar molecule."},{"key":"b","text":"NaCl conducts electricity when molten."},{"key":"c","text":"H₂O is a linear molecule."},{"key":"d","text":"Diamond is a covalent network solid."}]$j$::jsonb, 'engine:C3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"CO₂ is a linear, non-polar molecule."},{"key":"b","text":"NaCl conducts electricity when molten."},{"key":"c","text":"H₂O is a linear molecule."},{"key":"d","text":"Diamond is a covalent network solid."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: It is bent (≈104.5°).

Why not the others:
- **A:** True: The two C=O dipoles cancel.
- **B:** True: Free-moving ions.
- **D:** True: Very high melting point.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Solid NaCl conducts electricity."},{"key":"b","text":"CH₄ molecules are held together by hydrogen bonds."},{"key":"c","text":"H₂O is a linear molecule."},{"key":"d","text":"NH₃ is a polar molecule."}]$j$::jsonb, 'engine:C3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"Solid NaCl conducts electricity."},{"key":"b","text":"CH₄ molecules are held together by hydrogen bonds."},{"key":"c","text":"H₂O is a linear molecule."},{"key":"d","text":"NH₃ is a polar molecule."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Pyramidal shape.

Why not the others:
- **A:** False: Ions are fixed in the solid.
- **B:** False: C–H does not hydrogen-bond.
- **C:** False: It is bent (≈104.5°).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NaCl conducts electricity when molten."},{"key":"b","text":"CH₄ molecules are held together by hydrogen bonds."},{"key":"c","text":"Solid NaCl conducts electricity."},{"key":"d","text":"All substances with covalent bonds have low melting points."}]$j$::jsonb, 'engine:C3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"NaCl conducts electricity when molten."},{"key":"b","text":"CH₄ molecules are held together by hydrogen bonds."},{"key":"c","text":"Solid NaCl conducts electricity."},{"key":"d","text":"All substances with covalent bonds have low melting points."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Free-moving ions.

Why not the others:
- **B:** False: C–H does not hydrogen-bond.
- **C:** False: Ions are fixed in the solid.
- **D:** False: Diamond and SiO₂ are very high.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NH₃ is a polar molecule."},{"key":"b","text":"NaCl conducts electricity when molten."},{"key":"c","text":"H₂O is a linear molecule."},{"key":"d","text":"Diamond is a covalent network solid."}]$j$::jsonb, 'engine:C3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"NH₃ is a polar molecule."},{"key":"b","text":"NaCl conducts electricity when molten."},{"key":"c","text":"H₂O is a linear molecule."},{"key":"d","text":"Diamond is a covalent network solid."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: It is bent (≈104.5°).

Why not the others:
- **A:** True: Pyramidal shape.
- **B:** True: Free-moving ions.
- **D:** True: Very high melting point.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"H₂O is a linear molecule."},{"key":"b","text":"CO₂ is a linear, non-polar molecule."},{"key":"c","text":"NH₃ is a polar molecule."},{"key":"d","text":"Diamond is a covalent network solid."}]$j$::jsonb, 'engine:C3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"H₂O is a linear molecule."},{"key":"b","text":"CO₂ is a linear, non-polar molecule."},{"key":"c","text":"NH₃ is a polar molecule."},{"key":"d","text":"Diamond is a covalent network solid."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: It is bent (≈104.5°).

Why not the others:
- **B:** True: The two C=O dipoles cancel.
- **C:** True: Pyramidal shape.
- **D:** True: Very high melting point.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NaCl conducts electricity when molten."},{"key":"b","text":"Solid NaCl conducts electricity."},{"key":"c","text":"Diamond is a covalent network solid."},{"key":"d","text":"NH₃ is a polar molecule."}]$j$::jsonb, 'engine:C3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"NaCl conducts electricity when molten."},{"key":"b","text":"Solid NaCl conducts electricity."},{"key":"c","text":"Diamond is a covalent network solid."},{"key":"d","text":"NH₃ is a polar molecule."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Ions are fixed in the solid.

Why not the others:
- **A:** True: Free-moving ions.
- **C:** True: Very high melting point.
- **D:** True: Pyramidal shape.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CH₄ molecules are held together by hydrogen bonds."},{"key":"b","text":"All substances with covalent bonds have low melting points."},{"key":"c","text":"Diamond is a covalent network solid."},{"key":"d","text":"H₂O is a linear molecule."}]$j$::jsonb, 'engine:C3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"CH₄ molecules are held together by hydrogen bonds."},{"key":"b","text":"All substances with covalent bonds have low melting points."},{"key":"c","text":"Diamond is a covalent network solid."},{"key":"d","text":"H₂O is a linear molecule."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Very high melting point.

Why not the others:
- **A:** False: C–H does not hydrogen-bond.
- **B:** False: Diamond and SiO₂ are very high.
- **D:** False: It is bent (≈104.5°).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Solid NaCl conducts electricity."},{"key":"b","text":"All substances with covalent bonds have low melting points."},{"key":"c","text":"Diamond is a covalent network solid."},{"key":"d","text":"H₂O is a linear molecule."}]$j$::jsonb, 'engine:C3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"Solid NaCl conducts electricity."},{"key":"b","text":"All substances with covalent bonds have low melting points."},{"key":"c","text":"Diamond is a covalent network solid."},{"key":"d","text":"H₂O is a linear molecule."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Very high melting point.

Why not the others:
- **A:** False: Ions are fixed in the solid.
- **B:** False: Diamond and SiO₂ are very high.
- **D:** False: It is bent (≈104.5°).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Solid NaCl conducts electricity."},{"key":"b","text":"H₂O is a linear molecule."},{"key":"c","text":"All substances with covalent bonds have low melting points."},{"key":"d","text":"CO₂ is a linear, non-polar molecule."}]$j$::jsonb, 'engine:C3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"Solid NaCl conducts electricity."},{"key":"b","text":"H₂O is a linear molecule."},{"key":"c","text":"All substances with covalent bonds have low melting points."},{"key":"d","text":"CO₂ is a linear, non-polar molecule."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: The two C=O dipoles cancel.

Why not the others:
- **A:** False: Ions are fixed in the solid.
- **B:** False: It is bent (≈104.5°).
- **C:** False: Diamond and SiO₂ are very high.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NH₃ is a polar molecule."},{"key":"b","text":"Solid NaCl conducts electricity."},{"key":"c","text":"CO₂ is a linear, non-polar molecule."},{"key":"d","text":"NaCl conducts electricity when molten."}]$j$::jsonb, 'engine:C3.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"NH₃ is a polar molecule."},{"key":"b","text":"Solid NaCl conducts electricity."},{"key":"c","text":"CO₂ is a linear, non-polar molecule."},{"key":"d","text":"NaCl conducts electricity when molten."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Ions are fixed in the solid.

Why not the others:
- **A:** True: Pyramidal shape.
- **C:** True: The two C=O dipoles cancel.
- **D:** True: Free-moving ions.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For N₂(g) + 3H₂(g) ⇌ 2NH₃(g), ΔH < 0, which change shifts the equilibrium to the right?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"increasing the pressure"},{"key":"b","text":"removing some N₂"},{"key":"c","text":"adding a catalyst"},{"key":"d","text":"raising the temperature"}]$j$::jsonb, 'engine:C3.3.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For N₂(g) + 3H₂(g) ⇌ 2NH₃(g), ΔH < 0, which change shifts the equilibrium to the right?$j$ and x.options = $j$[{"key":"a","text":"increasing the pressure"},{"key":"b","text":"removing some N₂"},{"key":"c","text":"adding a catalyst"},{"key":"d","text":"raising the temperature"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$4 mol gas → 2 mol gas: higher pressure favours fewer gas moles.

Why not the others:
- **B:** Removing a reactant shifts left.
- **C:** A catalyst speeds both directions; no shift.
- **D:** Exothermic forward: heating shifts LEFT.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which is a weak electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"NaCl"},{"key":"b","text":"CH₃COOH"},{"key":"c","text":"HCl"},{"key":"d","text":"NaOH"}]$j$::jsonb, 'engine:C3.4.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which is a weak electrolyte?$j$ and x.options = $j$[{"key":"a","text":"NaCl"},{"key":"b","text":"CH₃COOH"},{"key":"c","text":"HCl"},{"key":"d","text":"NaOH"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Acetic acid ionises only partly.

Why not the others:
- **A:** Salts like NaCl are strong electrolytes.
- **C:** HCl ionises completely.
- **D:** NaOH is a strong base.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Diluting CH₃COOH increases its degree of ionisation."},{"key":"b","text":"NH₄Cl solution has pH < 7."},{"key":"c","text":"0.1 mol/L CH₃COOH has pH = 1."},{"key":"d","text":"In pure water [H⁺][OH⁻] = 1 × 10⁻¹⁴."}]$j$::jsonb, 'engine:C3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Diluting CH₃COOH increases its degree of ionisation."},{"key":"b","text":"NH₄Cl solution has pH < 7."},{"key":"c","text":"0.1 mol/L CH₃COOH has pH = 1."},{"key":"d","text":"In pure water [H⁺][OH⁻] = 1 × 10⁻¹⁴."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: It is weak: pH > 1.

Why not the others:
- **A:** True: Le Chatelier: more ions form.
- **B:** True: NH₄⁺ hydrolysis gives H⁺.
- **D:** True: Kw at 25 °C.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"In pure water [H⁺][OH⁻] = 1 × 10⁻¹⁴."},{"key":"b","text":"A neutral solution always has pH 7."},{"key":"c","text":"In 0.1 mol/L HCl, [OH⁻] = 1 × 10⁻¹³ mol/L."},{"key":"d","text":"Diluting CH₃COOH increases its degree of ionisation."}]$j$::jsonb, 'engine:C3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"In pure water [H⁺][OH⁻] = 1 × 10⁻¹⁴."},{"key":"b","text":"A neutral solution always has pH 7."},{"key":"c","text":"In 0.1 mol/L HCl, [OH⁻] = 1 × 10⁻¹³ mol/L."},{"key":"d","text":"Diluting CH₃COOH increases its degree of ionisation."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Only at 25 °C.

Why not the others:
- **A:** True: Kw at 25 °C.
- **C:** True: Kw/[H⁺].
- **D:** True: Le Chatelier: more ions form.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about aqueous solutions (25 °C) is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"A neutral solution always has pH 7."},{"key":"b","text":"0.1 mol/L CH₃COOH has pH = 1."},{"key":"c","text":"Diluting CH₃COOH increases its degree of ionisation."},{"key":"d","text":"BaSO₄ is a weak electrolyte because it is insoluble."}]$j$::jsonb, 'engine:C3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about aqueous solutions (25 °C) is correct?$j$ and x.options = $j$[{"key":"a","text":"A neutral solution always has pH 7."},{"key":"b","text":"0.1 mol/L CH₃COOH has pH = 1."},{"key":"c","text":"Diluting CH₃COOH increases its degree of ionisation."},{"key":"d","text":"BaSO₄ is a weak electrolyte because it is insoluble."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Le Chatelier: more ions form.

Why not the others:
- **A:** False: Only at 25 °C.
- **B:** False: It is weak: pH > 1.
- **D:** False: What dissolves ionises fully: strong electrolyte.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"NH₄Cl solution has pH < 7."},{"key":"b","text":"In 0.1 mol/L HCl, [OH⁻] = 1 × 10⁻¹³ mol/L."},{"key":"c","text":"BaSO₄ is a weak electrolyte because it is insoluble."},{"key":"d","text":"In pure water [H⁺][OH⁻] = 1 × 10⁻¹⁴."}]$j$::jsonb, 'engine:C3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"NH₄Cl solution has pH < 7."},{"key":"b","text":"In 0.1 mol/L HCl, [OH⁻] = 1 × 10⁻¹³ mol/L."},{"key":"c","text":"BaSO₄ is a weak electrolyte because it is insoluble."},{"key":"d","text":"In pure water [H⁺][OH⁻] = 1 × 10⁻¹⁴."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: What dissolves ionises fully: strong electrolyte.

Why not the others:
- **A:** True: NH₄⁺ hydrolysis gives H⁺.
- **B:** True: Kw/[H⁺].
- **D:** True: Kw at 25 °C.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about aqueous solutions (25 °C) is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"In 0.1 mol/L HCl, [OH⁻] = 1 × 10⁻¹³ mol/L."},{"key":"b","text":"BaSO₄ is a weak electrolyte because it is insoluble."},{"key":"c","text":"0.1 mol/L CH₃COOH has pH = 1."},{"key":"d","text":"A neutral solution always has pH 7."}]$j$::jsonb, 'engine:C3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about aqueous solutions (25 °C) is correct?$j$ and x.options = $j$[{"key":"a","text":"In 0.1 mol/L HCl, [OH⁻] = 1 × 10⁻¹³ mol/L."},{"key":"b","text":"BaSO₄ is a weak electrolyte because it is insoluble."},{"key":"c","text":"0.1 mol/L CH₃COOH has pH = 1."},{"key":"d","text":"A neutral solution always has pH 7."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Kw/[H⁺].

Why not the others:
- **B:** False: What dissolves ionises fully: strong electrolyte.
- **C:** False: It is weak: pH > 1.
- **D:** False: Only at 25 °C.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about aqueous solutions (25 °C) is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Adding acid increases Kw."},{"key":"b","text":"A neutral solution always has pH 7."},{"key":"c","text":"BaSO₄ is a weak electrolyte because it is insoluble."},{"key":"d","text":"Diluting CH₃COOH increases its degree of ionisation."}]$j$::jsonb, 'engine:C3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about aqueous solutions (25 °C) is correct?$j$ and x.options = $j$[{"key":"a","text":"Adding acid increases Kw."},{"key":"b","text":"A neutral solution always has pH 7."},{"key":"c","text":"BaSO₄ is a weak electrolyte because it is insoluble."},{"key":"d","text":"Diluting CH₃COOH increases its degree of ionisation."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Le Chatelier: more ions form.

Why not the others:
- **A:** False: Kw depends only on temperature.
- **B:** False: Only at 25 °C.
- **C:** False: What dissolves ionises fully: strong electrolyte.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about aqueous solutions (25 °C) is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"0.1 mol/L CH₃COOH has pH = 1."},{"key":"b","text":"A neutral solution always has pH 7."},{"key":"c","text":"Adding acid increases Kw."},{"key":"d","text":"In pure water [H⁺][OH⁻] = 1 × 10⁻¹⁴."}]$j$::jsonb, 'engine:C3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about aqueous solutions (25 °C) is correct?$j$ and x.options = $j$[{"key":"a","text":"0.1 mol/L CH₃COOH has pH = 1."},{"key":"b","text":"A neutral solution always has pH 7."},{"key":"c","text":"Adding acid increases Kw."},{"key":"d","text":"In pure water [H⁺][OH⁻] = 1 × 10⁻¹⁴."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Kw at 25 °C.

Why not the others:
- **A:** False: It is weak: pH > 1.
- **B:** False: Only at 25 °C.
- **C:** False: Kw depends only on temperature.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about aqueous solutions (25 °C) is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"In 0.1 mol/L HCl, [OH⁻] = 1 × 10⁻¹³ mol/L."},{"key":"b","text":"A neutral solution always has pH 7."},{"key":"c","text":"0.1 mol/L CH₃COOH has pH = 1."},{"key":"d","text":"Adding acid increases Kw."}]$j$::jsonb, 'engine:C3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about aqueous solutions (25 °C) is correct?$j$ and x.options = $j$[{"key":"a","text":"In 0.1 mol/L HCl, [OH⁻] = 1 × 10⁻¹³ mol/L."},{"key":"b","text":"A neutral solution always has pH 7."},{"key":"c","text":"0.1 mol/L CH₃COOH has pH = 1."},{"key":"d","text":"Adding acid increases Kw."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Kw/[H⁺].

Why not the others:
- **B:** False: Only at 25 °C.
- **C:** False: It is weak: pH > 1.
- **D:** False: Kw depends only on temperature.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"0.1 mol/L CH₃COOH has pH = 1."},{"key":"b","text":"In 0.1 mol/L HCl, [OH⁻] = 1 × 10⁻¹³ mol/L."},{"key":"c","text":"Diluting CH₃COOH increases its degree of ionisation."},{"key":"d","text":"NH₄Cl solution has pH < 7."}]$j$::jsonb, 'engine:C3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"0.1 mol/L CH₃COOH has pH = 1."},{"key":"b","text":"In 0.1 mol/L HCl, [OH⁻] = 1 × 10⁻¹³ mol/L."},{"key":"c","text":"Diluting CH₃COOH increases its degree of ionisation."},{"key":"d","text":"NH₄Cl solution has pH < 7."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: It is weak: pH > 1.

Why not the others:
- **B:** True: Kw/[H⁺].
- **C:** True: Le Chatelier: more ions form.
- **D:** True: NH₄⁺ hydrolysis gives H⁺.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"In 0.1 mol/L HCl, [OH⁻] = 1 × 10⁻¹³ mol/L."},{"key":"b","text":"In pure water [H⁺][OH⁻] = 1 × 10⁻¹⁴."},{"key":"c","text":"Diluting CH₃COOH increases its degree of ionisation."},{"key":"d","text":"BaSO₄ is a weak electrolyte because it is insoluble."}]$j$::jsonb, 'engine:C3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"In 0.1 mol/L HCl, [OH⁻] = 1 × 10⁻¹³ mol/L."},{"key":"b","text":"In pure water [H⁺][OH⁻] = 1 × 10⁻¹⁴."},{"key":"c","text":"Diluting CH₃COOH increases its degree of ionisation."},{"key":"d","text":"BaSO₄ is a weak electrolyte because it is insoluble."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: What dissolves ionises fully: strong electrolyte.

Why not the others:
- **A:** True: Kw/[H⁺].
- **B:** True: Kw at 25 °C.
- **C:** True: Le Chatelier: more ions form.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about aqueous solutions (25 °C) is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"0.1 mol/L CH₃COOH has pH = 1."},{"key":"b","text":"BaSO₄ is a weak electrolyte because it is insoluble."},{"key":"c","text":"In pure water [H⁺][OH⁻] = 1 × 10⁻¹⁴."},{"key":"d","text":"A neutral solution always has pH 7."}]$j$::jsonb, 'engine:C3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about aqueous solutions (25 °C) is correct?$j$ and x.options = $j$[{"key":"a","text":"0.1 mol/L CH₃COOH has pH = 1."},{"key":"b","text":"BaSO₄ is a weak electrolyte because it is insoluble."},{"key":"c","text":"In pure water [H⁺][OH⁻] = 1 × 10⁻¹⁴."},{"key":"d","text":"A neutral solution always has pH 7."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Kw at 25 °C.

Why not the others:
- **A:** False: It is weak: pH > 1.
- **B:** False: What dissolves ionises fully: strong electrolyte.
- **D:** False: Only at 25 °C.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about aqueous solutions (25 °C) is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Adding acid increases Kw."},{"key":"b","text":"BaSO₄ is a weak electrolyte because it is insoluble."},{"key":"c","text":"0.1 mol/L CH₃COOH has pH = 1."},{"key":"d","text":"NH₄Cl solution has pH < 7."}]$j$::jsonb, 'engine:C3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about aqueous solutions (25 °C) is correct?$j$ and x.options = $j$[{"key":"a","text":"Adding acid increases Kw."},{"key":"b","text":"BaSO₄ is a weak electrolyte because it is insoluble."},{"key":"c","text":"0.1 mol/L CH₃COOH has pH = 1."},{"key":"d","text":"NH₄Cl solution has pH < 7."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: NH₄⁺ hydrolysis gives H⁺.

Why not the others:
- **A:** False: Kw depends only on temperature.
- **B:** False: What dissolves ionises fully: strong electrolyte.
- **C:** False: It is weak: pH > 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Diluting CH₃COOH increases its degree of ionisation."},{"key":"b","text":"NH₄Cl solution has pH < 7."},{"key":"c","text":"BaSO₄ is a weak electrolyte because it is insoluble."},{"key":"d","text":"In pure water [H⁺][OH⁻] = 1 × 10⁻¹⁴."}]$j$::jsonb, 'engine:C3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Diluting CH₃COOH increases its degree of ionisation."},{"key":"b","text":"NH₄Cl solution has pH < 7."},{"key":"c","text":"BaSO₄ is a weak electrolyte because it is insoluble."},{"key":"d","text":"In pure water [H⁺][OH⁻] = 1 × 10⁻¹⁴."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: What dissolves ionises fully: strong electrolyte.

Why not the others:
- **A:** True: Le Chatelier: more ions form.
- **B:** True: NH₄⁺ hydrolysis gives H⁺.
- **D:** True: Kw at 25 °C.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"In pure water [H⁺][OH⁻] = 1 × 10⁻¹⁴."},{"key":"b","text":"NH₄Cl solution has pH < 7."},{"key":"c","text":"A neutral solution always has pH 7."},{"key":"d","text":"In 0.1 mol/L HCl, [OH⁻] = 1 × 10⁻¹³ mol/L."}]$j$::jsonb, 'engine:C3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"In pure water [H⁺][OH⁻] = 1 × 10⁻¹⁴."},{"key":"b","text":"NH₄Cl solution has pH < 7."},{"key":"c","text":"A neutral solution always has pH 7."},{"key":"d","text":"In 0.1 mol/L HCl, [OH⁻] = 1 × 10⁻¹³ mol/L."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Only at 25 °C.

Why not the others:
- **A:** True: Kw at 25 °C.
- **B:** True: NH₄⁺ hydrolysis gives H⁺.
- **D:** True: Kw/[H⁺].$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about aqueous solutions (25 °C) is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"BaSO₄ is a weak electrolyte because it is insoluble."},{"key":"b","text":"In pure water [H⁺][OH⁻] = 1 × 10⁻¹⁴."},{"key":"c","text":"Adding acid increases Kw."},{"key":"d","text":"0.1 mol/L CH₃COOH has pH = 1."}]$j$::jsonb, 'engine:C3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about aqueous solutions (25 °C) is correct?$j$ and x.options = $j$[{"key":"a","text":"BaSO₄ is a weak electrolyte because it is insoluble."},{"key":"b","text":"In pure water [H⁺][OH⁻] = 1 × 10⁻¹⁴."},{"key":"c","text":"Adding acid increases Kw."},{"key":"d","text":"0.1 mol/L CH₃COOH has pH = 1."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Kw at 25 °C.

Why not the others:
- **A:** False: What dissolves ionises fully: strong electrolyte.
- **C:** False: Kw depends only on temperature.
- **D:** False: It is weak: pH > 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"In 0.1 mol/L HCl, [OH⁻] = 1 × 10⁻¹³ mol/L."},{"key":"b","text":"0.1 mol/L CH₃COOH has pH = 1."},{"key":"c","text":"Diluting CH₃COOH increases its degree of ionisation."},{"key":"d","text":"In pure water [H⁺][OH⁻] = 1 × 10⁻¹⁴."}]$j$::jsonb, 'engine:C3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"In 0.1 mol/L HCl, [OH⁻] = 1 × 10⁻¹³ mol/L."},{"key":"b","text":"0.1 mol/L CH₃COOH has pH = 1."},{"key":"c","text":"Diluting CH₃COOH increases its degree of ionisation."},{"key":"d","text":"In pure water [H⁺][OH⁻] = 1 × 10⁻¹⁴."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: It is weak: pH > 1.

Why not the others:
- **A:** True: Kw/[H⁺].
- **C:** True: Le Chatelier: more ions form.
- **D:** True: Kw at 25 °C.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"A neutral solution always has pH 7."},{"key":"b","text":"Diluting CH₃COOH increases its degree of ionisation."},{"key":"c","text":"NH₄Cl solution has pH < 7."},{"key":"d","text":"In pure water [H⁺][OH⁻] = 1 × 10⁻¹⁴."}]$j$::jsonb, 'engine:C3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"A neutral solution always has pH 7."},{"key":"b","text":"Diluting CH₃COOH increases its degree of ionisation."},{"key":"c","text":"NH₄Cl solution has pH < 7."},{"key":"d","text":"In pure water [H⁺][OH⁻] = 1 × 10⁻¹⁴."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Only at 25 °C.

Why not the others:
- **B:** True: Le Chatelier: more ions form.
- **C:** True: NH₄⁺ hydrolysis gives H⁺.
- **D:** True: Kw at 25 °C.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about aqueous solutions (25 °C) is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Adding acid increases Kw."},{"key":"b","text":"In 0.1 mol/L HCl, [OH⁻] = 1 × 10⁻¹³ mol/L."},{"key":"c","text":"0.1 mol/L CH₃COOH has pH = 1."},{"key":"d","text":"BaSO₄ is a weak electrolyte because it is insoluble."}]$j$::jsonb, 'engine:C3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about aqueous solutions (25 °C) is correct?$j$ and x.options = $j$[{"key":"a","text":"Adding acid increases Kw."},{"key":"b","text":"In 0.1 mol/L HCl, [OH⁻] = 1 × 10⁻¹³ mol/L."},{"key":"c","text":"0.1 mol/L CH₃COOH has pH = 1."},{"key":"d","text":"BaSO₄ is a weak electrolyte because it is insoluble."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Kw/[H⁺].

Why not the others:
- **A:** False: Kw depends only on temperature.
- **C:** False: It is weak: pH > 1.
- **D:** False: What dissolves ionises fully: strong electrolyte.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about aqueous solutions (25 °C) is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Adding acid increases Kw."},{"key":"b","text":"A neutral solution always has pH 7."},{"key":"c","text":"In pure water [H⁺][OH⁻] = 1 × 10⁻¹⁴."},{"key":"d","text":"BaSO₄ is a weak electrolyte because it is insoluble."}]$j$::jsonb, 'engine:C3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about aqueous solutions (25 °C) is correct?$j$ and x.options = $j$[{"key":"a","text":"Adding acid increases Kw."},{"key":"b","text":"A neutral solution always has pH 7."},{"key":"c","text":"In pure water [H⁺][OH⁻] = 1 × 10⁻¹⁴."},{"key":"d","text":"BaSO₄ is a weak electrolyte because it is insoluble."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Kw at 25 °C.

Why not the others:
- **A:** False: Kw depends only on temperature.
- **B:** False: Only at 25 °C.
- **D:** False: What dissolves ionises fully: strong electrolyte.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"NH₄Cl solution has pH < 7."},{"key":"b","text":"In 0.1 mol/L HCl, [OH⁻] = 1 × 10⁻¹³ mol/L."},{"key":"c","text":"Diluting CH₃COOH increases its degree of ionisation."},{"key":"d","text":"Adding acid increases Kw."}]$j$::jsonb, 'engine:C3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"NH₄Cl solution has pH < 7."},{"key":"b","text":"In 0.1 mol/L HCl, [OH⁻] = 1 × 10⁻¹³ mol/L."},{"key":"c","text":"Diluting CH₃COOH increases its degree of ionisation."},{"key":"d","text":"Adding acid increases Kw."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Kw depends only on temperature.

Why not the others:
- **A:** True: NH₄⁺ hydrolysis gives H⁺.
- **B:** True: Kw/[H⁺].
- **C:** True: Le Chatelier: more ions form.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about aqueous solutions (25 °C) is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"NH₄Cl solution has pH < 7."},{"key":"b","text":"0.1 mol/L CH₃COOH has pH = 1."},{"key":"c","text":"A neutral solution always has pH 7."},{"key":"d","text":"BaSO₄ is a weak electrolyte because it is insoluble."}]$j$::jsonb, 'engine:C3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about aqueous solutions (25 °C) is correct?$j$ and x.options = $j$[{"key":"a","text":"NH₄Cl solution has pH < 7."},{"key":"b","text":"0.1 mol/L CH₃COOH has pH = 1."},{"key":"c","text":"A neutral solution always has pH 7."},{"key":"d","text":"BaSO₄ is a weak electrolyte because it is insoluble."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: NH₄⁺ hydrolysis gives H⁺.

Why not the others:
- **B:** False: It is weak: pH > 1.
- **C:** False: Only at 25 °C.
- **D:** False: What dissolves ionises fully: strong electrolyte.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"In 0.1 mol/L HCl, [OH⁻] = 1 × 10⁻¹³ mol/L."},{"key":"b","text":"NH₄Cl solution has pH < 7."},{"key":"c","text":"Diluting CH₃COOH increases its degree of ionisation."},{"key":"d","text":"A neutral solution always has pH 7."}]$j$::jsonb, 'engine:C3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"In 0.1 mol/L HCl, [OH⁻] = 1 × 10⁻¹³ mol/L."},{"key":"b","text":"NH₄Cl solution has pH < 7."},{"key":"c","text":"Diluting CH₃COOH increases its degree of ionisation."},{"key":"d","text":"A neutral solution always has pH 7."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Only at 25 °C.

Why not the others:
- **A:** True: Kw/[H⁺].
- **B:** True: NH₄⁺ hydrolysis gives H⁺.
- **C:** True: Le Chatelier: more ions form.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about aqueous solutions (25 °C) is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"A neutral solution always has pH 7."},{"key":"b","text":"0.1 mol/L CH₃COOH has pH = 1."},{"key":"c","text":"Adding acid increases Kw."},{"key":"d","text":"Diluting CH₃COOH increases its degree of ionisation."}]$j$::jsonb, 'engine:C3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about aqueous solutions (25 °C) is correct?$j$ and x.options = $j$[{"key":"a","text":"A neutral solution always has pH 7."},{"key":"b","text":"0.1 mol/L CH₃COOH has pH = 1."},{"key":"c","text":"Adding acid increases Kw."},{"key":"d","text":"Diluting CH₃COOH increases its degree of ionisation."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Le Chatelier: more ions form.

Why not the others:
- **A:** False: Only at 25 °C.
- **B:** False: It is weak: pH > 1.
- **C:** False: Kw depends only on temperature.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about aqueous solutions (25 °C) is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Adding acid increases Kw."},{"key":"b","text":"BaSO₄ is a weak electrolyte because it is insoluble."},{"key":"c","text":"A neutral solution always has pH 7."},{"key":"d","text":"NH₄Cl solution has pH < 7."}]$j$::jsonb, 'engine:C3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about aqueous solutions (25 °C) is correct?$j$ and x.options = $j$[{"key":"a","text":"Adding acid increases Kw."},{"key":"b","text":"BaSO₄ is a weak electrolyte because it is insoluble."},{"key":"c","text":"A neutral solution always has pH 7."},{"key":"d","text":"NH₄Cl solution has pH < 7."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: NH₄⁺ hydrolysis gives H⁺.

Why not the others:
- **A:** False: Kw depends only on temperature.
- **B:** False: What dissolves ionises fully: strong electrolyte.
- **C:** False: Only at 25 °C.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about aqueous solutions (25 °C) is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Diluting CH₃COOH increases its degree of ionisation."},{"key":"b","text":"Adding acid increases Kw."},{"key":"c","text":"0.1 mol/L CH₃COOH has pH = 1."},{"key":"d","text":"BaSO₄ is a weak electrolyte because it is insoluble."}]$j$::jsonb, 'engine:C3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about aqueous solutions (25 °C) is correct?$j$ and x.options = $j$[{"key":"a","text":"Diluting CH₃COOH increases its degree of ionisation."},{"key":"b","text":"Adding acid increases Kw."},{"key":"c","text":"0.1 mol/L CH₃COOH has pH = 1."},{"key":"d","text":"BaSO₄ is a weak electrolyte because it is insoluble."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Le Chatelier: more ions form.

Why not the others:
- **B:** False: Kw depends only on temperature.
- **C:** False: It is weak: pH > 1.
- **D:** False: What dissolves ionises fully: strong electrolyte.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about aqueous solutions (25 °C) is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"BaSO₄ is a weak electrolyte because it is insoluble."},{"key":"b","text":"In 0.1 mol/L HCl, [OH⁻] = 1 × 10⁻¹³ mol/L."},{"key":"c","text":"A neutral solution always has pH 7."},{"key":"d","text":"Adding acid increases Kw."}]$j$::jsonb, 'engine:C3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about aqueous solutions (25 °C) is correct?$j$ and x.options = $j$[{"key":"a","text":"BaSO₄ is a weak electrolyte because it is insoluble."},{"key":"b","text":"In 0.1 mol/L HCl, [OH⁻] = 1 × 10⁻¹³ mol/L."},{"key":"c","text":"A neutral solution always has pH 7."},{"key":"d","text":"Adding acid increases Kw."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Kw/[H⁺].

Why not the others:
- **A:** False: What dissolves ionises fully: strong electrolyte.
- **C:** False: Only at 25 °C.
- **D:** False: Kw depends only on temperature.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"In 0.1 mol/L HCl, [OH⁻] = 1 × 10⁻¹³ mol/L."},{"key":"b","text":"Adding acid increases Kw."},{"key":"c","text":"In pure water [H⁺][OH⁻] = 1 × 10⁻¹⁴."},{"key":"d","text":"Diluting CH₃COOH increases its degree of ionisation."}]$j$::jsonb, 'engine:C3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"In 0.1 mol/L HCl, [OH⁻] = 1 × 10⁻¹³ mol/L."},{"key":"b","text":"Adding acid increases Kw."},{"key":"c","text":"In pure water [H⁺][OH⁻] = 1 × 10⁻¹⁴."},{"key":"d","text":"Diluting CH₃COOH increases its degree of ionisation."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Kw depends only on temperature.

Why not the others:
- **A:** True: Kw/[H⁺].
- **C:** True: Kw at 25 °C.
- **D:** True: Le Chatelier: more ions form.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"NH₄Cl solution has pH < 7."},{"key":"b","text":"In pure water [H⁺][OH⁻] = 1 × 10⁻¹⁴."},{"key":"c","text":"In 0.1 mol/L HCl, [OH⁻] = 1 × 10⁻¹³ mol/L."},{"key":"d","text":"Adding acid increases Kw."}]$j$::jsonb, 'engine:C3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"NH₄Cl solution has pH < 7."},{"key":"b","text":"In pure water [H⁺][OH⁻] = 1 × 10⁻¹⁴."},{"key":"c","text":"In 0.1 mol/L HCl, [OH⁻] = 1 × 10⁻¹³ mol/L."},{"key":"d","text":"Adding acid increases Kw."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Kw depends only on temperature.

Why not the others:
- **A:** True: NH₄⁺ hydrolysis gives H⁺.
- **B:** True: Kw at 25 °C.
- **C:** True: Kw/[H⁺].$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"NH₄Cl solution has pH < 7."},{"key":"b","text":"Adding acid increases Kw."},{"key":"c","text":"Diluting CH₃COOH increases its degree of ionisation."},{"key":"d","text":"In pure water [H⁺][OH⁻] = 1 × 10⁻¹⁴."}]$j$::jsonb, 'engine:C3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"NH₄Cl solution has pH < 7."},{"key":"b","text":"Adding acid increases Kw."},{"key":"c","text":"Diluting CH₃COOH increases its degree of ionisation."},{"key":"d","text":"In pure water [H⁺][OH⁻] = 1 × 10⁻¹⁴."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Kw depends only on temperature.

Why not the others:
- **A:** True: NH₄⁺ hydrolysis gives H⁺.
- **C:** True: Le Chatelier: more ions form.
- **D:** True: Kw at 25 °C.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Diluting CH₃COOH increases its degree of ionisation."},{"key":"b","text":"In 0.1 mol/L HCl, [OH⁻] = 1 × 10⁻¹³ mol/L."},{"key":"c","text":"BaSO₄ is a weak electrolyte because it is insoluble."},{"key":"d","text":"NH₄Cl solution has pH < 7."}]$j$::jsonb, 'engine:C3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Diluting CH₃COOH increases its degree of ionisation."},{"key":"b","text":"In 0.1 mol/L HCl, [OH⁻] = 1 × 10⁻¹³ mol/L."},{"key":"c","text":"BaSO₄ is a weak electrolyte because it is insoluble."},{"key":"d","text":"NH₄Cl solution has pH < 7."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: What dissolves ionises fully: strong electrolyte.

Why not the others:
- **A:** True: Le Chatelier: more ions form.
- **B:** True: Kw/[H⁺].
- **D:** True: NH₄⁺ hydrolysis gives H⁺.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$To prepare 100 mL of 0.1 mol/L NaCl solution accurately, the essential glassware is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"a 100 mL measuring cylinder"},{"key":"b","text":"a 100 mL beaker"},{"key":"c","text":"a conical flask"},{"key":"d","text":"a 100 mL volumetric flask"}]$j$::jsonb, 'engine:C4.1.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$To prepare 100 mL of 0.1 mol/L NaCl solution accurately, the essential glassware is:$j$ and x.options = $j$[{"key":"a","text":"a 100 mL measuring cylinder"},{"key":"b","text":"a 100 mL beaker"},{"key":"c","text":"a conical flask"},{"key":"d","text":"a 100 mL volumetric flask"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Volumetric flasks hold an exact volume at the mark.

Why not the others:
- **A:** Measuring cylinders are not accurate enough.
- **B:** Beakers are only rough.
- **C:** Not calibrated.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which test identifies NH₃?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"pops with a lighted splint"},{"key":"b","text":"turns limewater milky"},{"key":"c","text":"relights a glowing splint"},{"key":"d","text":"turns moist red litmus paper blue"}]$j$::jsonb, 'engine:C4.2.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which test identifies NH₃?$j$ and x.options = $j$[{"key":"a","text":"pops with a lighted splint"},{"key":"b","text":"turns limewater milky"},{"key":"c","text":"relights a glowing splint"},{"key":"d","text":"turns moist red litmus paper blue"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$NH₃ is the only common basic gas.

Why not the others:
- **A:** That is H₂.
- **B:** That is CO₂.
- **C:** That is O₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method separates sand from salt water?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"distillation"},{"key":"b","text":"extraction"},{"key":"c","text":"evaporation only"},{"key":"d","text":"filtration"}]$j$::jsonb, 'engine:C4.3.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method separates sand from salt water?$j$ and x.options = $j$[{"key":"a","text":"distillation"},{"key":"b","text":"extraction"},{"key":"c","text":"evaporation only"},{"key":"d","text":"filtration"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Filtration removes an insoluble solid from a liquid.

Why not the others:
- **A:** Distillation separates liquids by boiling point.
- **B:** Extraction uses a second solvent.
- **C:** Evaporation leaves sand AND salt together.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In the Haber process (N₂ + 3H₂ ⇌ 2NH₃, exothermic), why is a moderate temperature (~400–500 °C) used?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"the catalyst does not work at all below 500 °C"},{"key":"b","text":"a high temperature gives the highest yield"},{"key":"c","text":"it balances a reasonable rate with an acceptable yield"},{"key":"d","text":"NH₃ decomposes completely at low temperature"}]$j$::jsonb, 'engine:C4.4.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In the Haber process (N₂ + 3H₂ ⇌ 2NH₃, exothermic), why is a moderate temperature (~400–500 °C) used?$j$ and x.options = $j$[{"key":"a","text":"the catalyst does not work at all below 500 °C"},{"key":"b","text":"a high temperature gives the highest yield"},{"key":"c","text":"it balances a reasonable rate with an acceptable yield"},{"key":"d","text":"NH₃ decomposes completely at low temperature"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Low T: better yield but too slow. Compromise temperature + iron catalyst + high pressure.

Why not the others:
- **A:** The catalyst works better when warm, but that is about rate.
- **B:** Higher T LOWERS the yield (exothermic).
- **D:** Low T favours NH₃.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of these is a colloid?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"salt water"},{"key":"b","text":"muddy water"},{"key":"c","text":"fog"},{"key":"d","text":"copper sulfate solution"}]$j$::jsonb, 'engine:C1.1.q003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of these is a colloid?$j$ and x.options = $j$[{"key":"a","text":"salt water"},{"key":"b","text":"muddy water"},{"key":"c","text":"fog"},{"key":"d","text":"copper sulfate solution"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Fog (water droplets in air) is a colloid: it shows the Tyndall effect.

Why not the others:
- **A:** A solution: particles < 1 nm.
- **B:** A suspension: particles > 100 nm settle.
- **D:** A solution.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which process involves only a physical change?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Dry ice subliming"},{"key":"b","text":"Burning coal"},{"key":"c","text":"Iron rusting"},{"key":"d","text":"Fermenting grain to make alcohol"}]$j$::jsonb, 'engine:C1.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which process involves only a physical change?$j$ and x.options = $j$[{"key":"a","text":"Dry ice subliming"},{"key":"b","text":"Burning coal"},{"key":"c","text":"Iron rusting"},{"key":"d","text":"Fermenting grain to make alcohol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Change of state only.

Why not the others:
- **B:** True: New substances CO₂ and H₂O form.
- **C:** True: Iron oxide forms.
- **D:** True: Ethanol forms.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which process involves only a physical change?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Fermenting grain to make alcohol"},{"key":"b","text":"Dry ice subliming"},{"key":"c","text":"Burning coal"},{"key":"d","text":"Photosynthesis"}]$j$::jsonb, 'engine:C1.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which process involves only a physical change?$j$ and x.options = $j$[{"key":"a","text":"Fermenting grain to make alcohol"},{"key":"b","text":"Dry ice subliming"},{"key":"c","text":"Burning coal"},{"key":"d","text":"Photosynthesis"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Change of state only.

Why not the others:
- **A:** True: Ethanol forms.
- **C:** True: New substances CO₂ and H₂O form.
- **D:** True: CO₂ + H₂O → glucose + O₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which process involves a chemical change?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Iron rusting"},{"key":"b","text":"Cutting a copper wire"},{"key":"c","text":"Dissolving sugar in water"},{"key":"d","text":"Dry ice subliming"}]$j$::jsonb, 'engine:C1.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which process involves a chemical change?$j$ and x.options = $j$[{"key":"a","text":"Iron rusting"},{"key":"b","text":"Cutting a copper wire"},{"key":"c","text":"Dissolving sugar in water"},{"key":"d","text":"Dry ice subliming"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Iron oxide forms.

Why not the others:
- **B:** False: Shape change only.
- **C:** False: No new substance.
- **D:** False: Change of state only.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which process involves a chemical change?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Distilling sea water"},{"key":"b","text":"Milk turning sour"},{"key":"c","text":"Dissolving sugar in water"},{"key":"d","text":"Dry ice subliming"}]$j$::jsonb, 'engine:C1.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which process involves a chemical change?$j$ and x.options = $j$[{"key":"a","text":"Distilling sea water"},{"key":"b","text":"Milk turning sour"},{"key":"c","text":"Dissolving sugar in water"},{"key":"d","text":"Dry ice subliming"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Lactic acid forms.

Why not the others:
- **A:** False: Water just evaporates and condenses.
- **C:** False: No new substance.
- **D:** False: Change of state only.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which process involves a chemical change?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Iron rusting"},{"key":"b","text":"Distilling sea water"},{"key":"c","text":"Liquefying air"},{"key":"d","text":"Cutting a copper wire"}]$j$::jsonb, 'engine:C1.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which process involves a chemical change?$j$ and x.options = $j$[{"key":"a","text":"Iron rusting"},{"key":"b","text":"Distilling sea water"},{"key":"c","text":"Liquefying air"},{"key":"d","text":"Cutting a copper wire"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Iron oxide forms.

Why not the others:
- **B:** False: Water just evaporates and condenses.
- **C:** False: State change only.
- **D:** False: Shape change only.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which process involves a chemical change?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Dry ice subliming"},{"key":"b","text":"Distilling sea water"},{"key":"c","text":"Iron rusting"},{"key":"d","text":"Dissolving sugar in water"}]$j$::jsonb, 'engine:C1.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which process involves a chemical change?$j$ and x.options = $j$[{"key":"a","text":"Dry ice subliming"},{"key":"b","text":"Distilling sea water"},{"key":"c","text":"Iron rusting"},{"key":"d","text":"Dissolving sugar in water"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Iron oxide forms.

Why not the others:
- **A:** False: Change of state only.
- **B:** False: Water just evaporates and condenses.
- **D:** False: No new substance.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which process involves only a physical change?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Liquefying air"},{"key":"b","text":"Burning coal"},{"key":"c","text":"Iron rusting"},{"key":"d","text":"Photosynthesis"}]$j$::jsonb, 'engine:C1.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which process involves only a physical change?$j$ and x.options = $j$[{"key":"a","text":"Liquefying air"},{"key":"b","text":"Burning coal"},{"key":"c","text":"Iron rusting"},{"key":"d","text":"Photosynthesis"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: State change only.

Why not the others:
- **B:** True: New substances CO₂ and H₂O form.
- **C:** True: Iron oxide forms.
- **D:** True: CO₂ + H₂O → glucose + O₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which process involves a chemical change?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Dissolving sugar in water"},{"key":"b","text":"Burning coal"},{"key":"c","text":"Cutting a copper wire"},{"key":"d","text":"Liquefying air"}]$j$::jsonb, 'engine:C1.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which process involves a chemical change?$j$ and x.options = $j$[{"key":"a","text":"Dissolving sugar in water"},{"key":"b","text":"Burning coal"},{"key":"c","text":"Cutting a copper wire"},{"key":"d","text":"Liquefying air"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: New substances CO₂ and H₂O form.

Why not the others:
- **A:** False: No new substance.
- **C:** False: Shape change only.
- **D:** False: State change only.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which process involves only a physical change?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Dissolving sugar in water"},{"key":"b","text":"Milk turning sour"},{"key":"c","text":"Fermenting grain to make alcohol"},{"key":"d","text":"Burning coal"}]$j$::jsonb, 'engine:C1.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which process involves only a physical change?$j$ and x.options = $j$[{"key":"a","text":"Dissolving sugar in water"},{"key":"b","text":"Milk turning sour"},{"key":"c","text":"Fermenting grain to make alcohol"},{"key":"d","text":"Burning coal"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: No new substance.

Why not the others:
- **B:** True: Lactic acid forms.
- **C:** True: Ethanol forms.
- **D:** True: New substances CO₂ and H₂O form.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which process involves only a physical change?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Fermenting grain to make alcohol"},{"key":"b","text":"Photosynthesis"},{"key":"c","text":"Milk turning sour"},{"key":"d","text":"Cutting a copper wire"}]$j$::jsonb, 'engine:C1.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which process involves only a physical change?$j$ and x.options = $j$[{"key":"a","text":"Fermenting grain to make alcohol"},{"key":"b","text":"Photosynthesis"},{"key":"c","text":"Milk turning sour"},{"key":"d","text":"Cutting a copper wire"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Shape change only.

Why not the others:
- **A:** True: Ethanol forms.
- **B:** True: CO₂ + H₂O → glucose + O₂.
- **C:** True: Lactic acid forms.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which process involves only a physical change?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Distilling sea water"},{"key":"b","text":"Photosynthesis"},{"key":"c","text":"Milk turning sour"},{"key":"d","text":"Fermenting grain to make alcohol"}]$j$::jsonb, 'engine:C1.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which process involves only a physical change?$j$ and x.options = $j$[{"key":"a","text":"Distilling sea water"},{"key":"b","text":"Photosynthesis"},{"key":"c","text":"Milk turning sour"},{"key":"d","text":"Fermenting grain to make alcohol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Water just evaporates and condenses.

Why not the others:
- **B:** True: CO₂ + H₂O → glucose + O₂.
- **C:** True: Lactic acid forms.
- **D:** True: Ethanol forms.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which process involves only a physical change?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Fermenting grain to make alcohol"},{"key":"b","text":"Cutting a copper wire"},{"key":"c","text":"Milk turning sour"},{"key":"d","text":"Iron rusting"}]$j$::jsonb, 'engine:C1.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which process involves only a physical change?$j$ and x.options = $j$[{"key":"a","text":"Fermenting grain to make alcohol"},{"key":"b","text":"Cutting a copper wire"},{"key":"c","text":"Milk turning sour"},{"key":"d","text":"Iron rusting"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Shape change only.

Why not the others:
- **A:** True: Ethanol forms.
- **C:** True: Lactic acid forms.
- **D:** True: Iron oxide forms.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which process involves only a physical change?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Milk turning sour"},{"key":"b","text":"Burning coal"},{"key":"c","text":"Dry ice subliming"},{"key":"d","text":"Iron rusting"}]$j$::jsonb, 'engine:C1.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which process involves only a physical change?$j$ and x.options = $j$[{"key":"a","text":"Milk turning sour"},{"key":"b","text":"Burning coal"},{"key":"c","text":"Dry ice subliming"},{"key":"d","text":"Iron rusting"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Change of state only.

Why not the others:
- **A:** True: Lactic acid forms.
- **B:** True: New substances CO₂ and H₂O form.
- **D:** True: Iron oxide forms.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which process involves a chemical change?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Cutting a copper wire"},{"key":"b","text":"Distilling sea water"},{"key":"c","text":"Burning coal"},{"key":"d","text":"Dissolving sugar in water"}]$j$::jsonb, 'engine:C1.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which process involves a chemical change?$j$ and x.options = $j$[{"key":"a","text":"Cutting a copper wire"},{"key":"b","text":"Distilling sea water"},{"key":"c","text":"Burning coal"},{"key":"d","text":"Dissolving sugar in water"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: New substances CO₂ and H₂O form.

Why not the others:
- **A:** False: Shape change only.
- **B:** False: Water just evaporates and condenses.
- **D:** False: No new substance.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which process involves only a physical change?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Iron rusting"},{"key":"b","text":"Milk turning sour"},{"key":"c","text":"Photosynthesis"},{"key":"d","text":"Dry ice subliming"}]$j$::jsonb, 'engine:C1.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which process involves only a physical change?$j$ and x.options = $j$[{"key":"a","text":"Iron rusting"},{"key":"b","text":"Milk turning sour"},{"key":"c","text":"Photosynthesis"},{"key":"d","text":"Dry ice subliming"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Change of state only.

Why not the others:
- **A:** True: Iron oxide forms.
- **B:** True: Lactic acid forms.
- **C:** True: CO₂ + H₂O → glucose + O₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which process involves a chemical change?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Dissolving sugar in water"},{"key":"b","text":"Burning coal"},{"key":"c","text":"Dry ice subliming"},{"key":"d","text":"Cutting a copper wire"}]$j$::jsonb, 'engine:C1.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which process involves a chemical change?$j$ and x.options = $j$[{"key":"a","text":"Dissolving sugar in water"},{"key":"b","text":"Burning coal"},{"key":"c","text":"Dry ice subliming"},{"key":"d","text":"Cutting a copper wire"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: New substances CO₂ and H₂O form.

Why not the others:
- **A:** False: No new substance.
- **C:** False: Change of state only.
- **D:** False: Shape change only.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which process involves only a physical change?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Iron rusting"},{"key":"b","text":"Photosynthesis"},{"key":"c","text":"Milk turning sour"},{"key":"d","text":"Cutting a copper wire"}]$j$::jsonb, 'engine:C1.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which process involves only a physical change?$j$ and x.options = $j$[{"key":"a","text":"Iron rusting"},{"key":"b","text":"Photosynthesis"},{"key":"c","text":"Milk turning sour"},{"key":"d","text":"Cutting a copper wire"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Shape change only.

Why not the others:
- **A:** True: Iron oxide forms.
- **B:** True: CO₂ + H₂O → glucose + O₂.
- **C:** True: Lactic acid forms.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which process involves a chemical change?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Liquefying air"},{"key":"b","text":"Distilling sea water"},{"key":"c","text":"Fermenting grain to make alcohol"},{"key":"d","text":"Dry ice subliming"}]$j$::jsonb, 'engine:C1.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which process involves a chemical change?$j$ and x.options = $j$[{"key":"a","text":"Liquefying air"},{"key":"b","text":"Distilling sea water"},{"key":"c","text":"Fermenting grain to make alcohol"},{"key":"d","text":"Dry ice subliming"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Ethanol forms.

Why not the others:
- **A:** False: State change only.
- **B:** False: Water just evaporates and condenses.
- **D:** False: Change of state only.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which process involves a chemical change?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Photosynthesis"},{"key":"b","text":"Liquefying air"},{"key":"c","text":"Cutting a copper wire"},{"key":"d","text":"Dissolving sugar in water"}]$j$::jsonb, 'engine:C1.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which process involves a chemical change?$j$ and x.options = $j$[{"key":"a","text":"Photosynthesis"},{"key":"b","text":"Liquefying air"},{"key":"c","text":"Cutting a copper wire"},{"key":"d","text":"Dissolving sugar in water"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: CO₂ + H₂O → glucose + O₂.

Why not the others:
- **B:** False: State change only.
- **C:** False: Shape change only.
- **D:** False: No new substance.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which process involves a chemical change?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Dry ice subliming"},{"key":"b","text":"Liquefying air"},{"key":"c","text":"Milk turning sour"},{"key":"d","text":"Dissolving sugar in water"}]$j$::jsonb, 'engine:C1.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which process involves a chemical change?$j$ and x.options = $j$[{"key":"a","text":"Dry ice subliming"},{"key":"b","text":"Liquefying air"},{"key":"c","text":"Milk turning sour"},{"key":"d","text":"Dissolving sugar in water"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Lactic acid forms.

Why not the others:
- **A:** False: Change of state only.
- **B:** False: State change only.
- **D:** False: No new substance.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which process involves only a physical change?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Fermenting grain to make alcohol"},{"key":"b","text":"Iron rusting"},{"key":"c","text":"Distilling sea water"},{"key":"d","text":"Photosynthesis"}]$j$::jsonb, 'engine:C1.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which process involves only a physical change?$j$ and x.options = $j$[{"key":"a","text":"Fermenting grain to make alcohol"},{"key":"b","text":"Iron rusting"},{"key":"c","text":"Distilling sea water"},{"key":"d","text":"Photosynthesis"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Water just evaporates and condenses.

Why not the others:
- **A:** True: Ethanol forms.
- **B:** True: Iron oxide forms.
- **D:** True: CO₂ + H₂O → glucose + O₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which process involves a chemical change?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Iron rusting"},{"key":"b","text":"Distilling sea water"},{"key":"c","text":"Cutting a copper wire"},{"key":"d","text":"Dry ice subliming"}]$j$::jsonb, 'engine:C1.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which process involves a chemical change?$j$ and x.options = $j$[{"key":"a","text":"Iron rusting"},{"key":"b","text":"Distilling sea water"},{"key":"c","text":"Cutting a copper wire"},{"key":"d","text":"Dry ice subliming"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Iron oxide forms.

Why not the others:
- **B:** False: Water just evaporates and condenses.
- **C:** False: Shape change only.
- **D:** False: Change of state only.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which process involves a chemical change?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Liquefying air"},{"key":"b","text":"Distilling sea water"},{"key":"c","text":"Iron rusting"},{"key":"d","text":"Dry ice subliming"}]$j$::jsonb, 'engine:C1.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which process involves a chemical change?$j$ and x.options = $j$[{"key":"a","text":"Liquefying air"},{"key":"b","text":"Distilling sea water"},{"key":"c","text":"Iron rusting"},{"key":"d","text":"Dry ice subliming"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Iron oxide forms.

Why not the others:
- **A:** False: State change only.
- **B:** False: Water just evaporates and condenses.
- **D:** False: Change of state only.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which process involves a chemical change?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Dry ice subliming"},{"key":"b","text":"Distilling sea water"},{"key":"c","text":"Liquefying air"},{"key":"d","text":"Photosynthesis"}]$j$::jsonb, 'engine:C1.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which process involves a chemical change?$j$ and x.options = $j$[{"key":"a","text":"Dry ice subliming"},{"key":"b","text":"Distilling sea water"},{"key":"c","text":"Liquefying air"},{"key":"d","text":"Photosynthesis"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: CO₂ + H₂O → glucose + O₂.

Why not the others:
- **A:** False: Change of state only.
- **B:** False: Water just evaporates and condenses.
- **C:** False: State change only.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which process involves a chemical change?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Burning coal"},{"key":"b","text":"Dissolving sugar in water"},{"key":"c","text":"Liquefying air"},{"key":"d","text":"Distilling sea water"}]$j$::jsonb, 'engine:C1.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which process involves a chemical change?$j$ and x.options = $j$[{"key":"a","text":"Burning coal"},{"key":"b","text":"Dissolving sugar in water"},{"key":"c","text":"Liquefying air"},{"key":"d","text":"Distilling sea water"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: New substances CO₂ and H₂O form.

Why not the others:
- **B:** False: No new substance.
- **C:** False: State change only.
- **D:** False: Water just evaporates and condenses.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which process involves a chemical change?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Liquefying air"},{"key":"b","text":"Dry ice subliming"},{"key":"c","text":"Cutting a copper wire"},{"key":"d","text":"Milk turning sour"}]$j$::jsonb, 'engine:C1.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which process involves a chemical change?$j$ and x.options = $j$[{"key":"a","text":"Liquefying air"},{"key":"b","text":"Dry ice subliming"},{"key":"c","text":"Cutting a copper wire"},{"key":"d","text":"Milk turning sour"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Lactic acid forms.

Why not the others:
- **A:** False: State change only.
- **B:** False: Change of state only.
- **C:** False: Shape change only.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which process involves a chemical change?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Photosynthesis"},{"key":"b","text":"Dry ice subliming"},{"key":"c","text":"Dissolving sugar in water"},{"key":"d","text":"Liquefying air"}]$j$::jsonb, 'engine:C1.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which process involves a chemical change?$j$ and x.options = $j$[{"key":"a","text":"Photosynthesis"},{"key":"b","text":"Dry ice subliming"},{"key":"c","text":"Dissolving sugar in water"},{"key":"d","text":"Liquefying air"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: CO₂ + H₂O → glucose + O₂.

Why not the others:
- **B:** False: Change of state only.
- **C:** False: No new substance.
- **D:** False: State change only.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which process involves only a physical change?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Milk turning sour"},{"key":"b","text":"Dry ice subliming"},{"key":"c","text":"Fermenting grain to make alcohol"},{"key":"d","text":"Iron rusting"}]$j$::jsonb, 'engine:C1.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which process involves only a physical change?$j$ and x.options = $j$[{"key":"a","text":"Milk turning sour"},{"key":"b","text":"Dry ice subliming"},{"key":"c","text":"Fermenting grain to make alcohol"},{"key":"d","text":"Iron rusting"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Change of state only.

Why not the others:
- **A:** True: Lactic acid forms.
- **C:** True: Ethanol forms.
- **D:** True: Iron oxide forms.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which process involves a chemical change?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Dissolving sugar in water"},{"key":"b","text":"Iron rusting"},{"key":"c","text":"Distilling sea water"},{"key":"d","text":"Liquefying air"}]$j$::jsonb, 'engine:C1.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which process involves a chemical change?$j$ and x.options = $j$[{"key":"a","text":"Dissolving sugar in water"},{"key":"b","text":"Iron rusting"},{"key":"c","text":"Distilling sea water"},{"key":"d","text":"Liquefying air"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Iron oxide forms.

Why not the others:
- **A:** False: No new substance.
- **C:** False: Water just evaporates and condenses.
- **D:** False: State change only.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which process involves a chemical change?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Dissolving sugar in water"},{"key":"b","text":"Liquefying air"},{"key":"c","text":"Fermenting grain to make alcohol"},{"key":"d","text":"Distilling sea water"}]$j$::jsonb, 'engine:C1.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which process involves a chemical change?$j$ and x.options = $j$[{"key":"a","text":"Dissolving sugar in water"},{"key":"b","text":"Liquefying air"},{"key":"c","text":"Fermenting grain to make alcohol"},{"key":"d","text":"Distilling sea water"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Ethanol forms.

Why not the others:
- **A:** False: No new substance.
- **B:** False: State change only.
- **D:** False: Water just evaporates and condenses.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the oxidation number of O in H₂O₂?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−1"},{"key":"b","text":"1"},{"key":"c","text":"2"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:C1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the oxidation number of O in H₂O₂?$j$ and x.options = $j$[{"key":"a","text":"−1"},{"key":"b","text":"1"},{"key":"c","text":"2"},{"key":"d","text":"0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Known: Na/K/H +1, O −2 (peroxide O −1, metal hydride H −1).
Sum of oxidation numbers = 0 → O = −1.

Why not the others:
- **B:** Check the sign: K, Na, H are +1 and O is −2 (except in peroxides).
- **C:** Every O counts −2 (−1 in peroxides); count them all.
- **D:** Add up all the other atoms carefully, then make the total equal the charge.

> Sum of oxidation numbers = overall charge.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the oxidation number of Mn in KMnO₄?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−7"},{"key":"b","text":"8"},{"key":"c","text":"10"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:C1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the oxidation number of Mn in KMnO₄?$j$ and x.options = $j$[{"key":"a","text":"−7"},{"key":"b","text":"8"},{"key":"c","text":"10"},{"key":"d","text":"7"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Known: Na/K/H +1, O −2 (peroxide O −1, metal hydride H −1).
Sum of oxidation numbers = 0 → Mn = 7.

Why not the others:
- **A:** Check the sign: K, Na, H are +1 and O is −2 (except in peroxides).
- **B:** Add up all the other atoms carefully, then make the total equal the charge.
- **C:** Every O counts −2 (−1 in peroxides); count them all.

> Sum of oxidation numbers = overall charge.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the oxidation number of S in Na₂S₂O₃?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"3"},{"key":"c","text":"2"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:C1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the oxidation number of S in Na₂S₂O₃?$j$ and x.options = $j$[{"key":"a","text":"5"},{"key":"b","text":"3"},{"key":"c","text":"2"},{"key":"d","text":"−2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Known: Na/K/H +1, O −2 (peroxide O −1, metal hydride H −1).
Sum of oxidation numbers = 0 → S = 2.

Why not the others:
- **A:** Every O counts −2 (−1 in peroxides); count them all.
- **B:** Add up all the other atoms carefully, then make the total equal the charge.
- **D:** Check the sign: K, Na, H are +1 and O is −2 (except in peroxides).

> Sum of oxidation numbers = overall charge.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the oxidation number of Cl in KClO₃?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"−5"},{"key":"c","text":"5"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:C1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the oxidation number of Cl in KClO₃?$j$ and x.options = $j$[{"key":"a","text":"8"},{"key":"b","text":"−5"},{"key":"c","text":"5"},{"key":"d","text":"6"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Known: Na/K/H +1, O −2 (peroxide O −1, metal hydride H −1).
Sum of oxidation numbers = 0 → Cl = 5.

Why not the others:
- **A:** Every O counts −2 (−1 in peroxides); count them all.
- **B:** Check the sign: K, Na, H are +1 and O is −2 (except in peroxides).
- **D:** Add up all the other atoms carefully, then make the total equal the charge.

> Sum of oxidation numbers = overall charge.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the oxidation number of H in NaH?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−1"},{"key":"b","text":"0"},{"key":"c","text":"2"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:C1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the oxidation number of H in NaH?$j$ and x.options = $j$[{"key":"a","text":"−1"},{"key":"b","text":"0"},{"key":"c","text":"2"},{"key":"d","text":"1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Known: Na/K/H +1, O −2 (peroxide O −1, metal hydride H −1).
Sum of oxidation numbers = 0 → H = −1.

Why not the others:
- **B:** Add up all the other atoms carefully, then make the total equal the charge.
- **C:** Every O counts −2 (−1 in peroxides); count them all.
- **D:** Check the sign: K, Na, H are +1 and O is −2 (except in peroxides).

> Sum of oxidation numbers = overall charge.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the oxidation number of S in Na₂SO₃?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−4"},{"key":"b","text":"5"},{"key":"c","text":"7"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:C1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the oxidation number of S in Na₂SO₃?$j$ and x.options = $j$[{"key":"a","text":"−4"},{"key":"b","text":"5"},{"key":"c","text":"7"},{"key":"d","text":"4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Known: Na/K/H +1, O −2 (peroxide O −1, metal hydride H −1).
Sum of oxidation numbers = 0 → S = 4.

Why not the others:
- **A:** Check the sign: K, Na, H are +1 and O is −2 (except in peroxides).
- **B:** Add up all the other atoms carefully, then make the total equal the charge.
- **C:** Every O counts −2 (−1 in peroxides); count them all.

> Sum of oxidation numbers = overall charge.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the oxidation number of Cl in NaClO?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"1"},{"key":"c","text":"−1"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:C1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the oxidation number of Cl in NaClO?$j$ and x.options = $j$[{"key":"a","text":"2"},{"key":"b","text":"1"},{"key":"c","text":"−1"},{"key":"d","text":"4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Known: Na/K/H +1, O −2 (peroxide O −1, metal hydride H −1).
Sum of oxidation numbers = 0 → Cl = 1.

Why not the others:
- **A:** Add up all the other atoms carefully, then make the total equal the charge.
- **C:** Check the sign: K, Na, H are +1 and O is −2 (except in peroxides).
- **D:** Every O counts −2 (−1 in peroxides); count them all.

> Sum of oxidation numbers = overall charge.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the oxidation number of N in HNO₂?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−3"},{"key":"b","text":"4"},{"key":"c","text":"3"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:C1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the oxidation number of N in HNO₂?$j$ and x.options = $j$[{"key":"a","text":"−3"},{"key":"b","text":"4"},{"key":"c","text":"3"},{"key":"d","text":"6"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Known: Na/K/H +1, O −2 (peroxide O −1, metal hydride H −1).
Sum of oxidation numbers = 0 → N = 3.

Why not the others:
- **A:** Check the sign: K, Na, H are +1 and O is −2 (except in peroxides).
- **B:** Add up all the other atoms carefully, then make the total equal the charge.
- **D:** Every O counts −2 (−1 in peroxides); count them all.

> Sum of oxidation numbers = overall charge.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the oxidation number of Cr in K₂Cr₂O₇?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−6"},{"key":"b","text":"6"},{"key":"c","text":"7"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:C1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the oxidation number of Cr in K₂Cr₂O₇?$j$ and x.options = $j$[{"key":"a","text":"−6"},{"key":"b","text":"6"},{"key":"c","text":"7"},{"key":"d","text":"9"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Known: Na/K/H +1, O −2 (peroxide O −1, metal hydride H −1).
Sum of oxidation numbers = 0 → Cr = 6.

Why not the others:
- **A:** Check the sign: K, Na, H are +1 and O is −2 (except in peroxides).
- **C:** Add up all the other atoms carefully, then make the total equal the charge.
- **D:** Every O counts −2 (−1 in peroxides); count them all.

> Sum of oxidation numbers = overall charge.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 mL of 6 mol/L H₂SO₄ is diluted with water to 200 mL. What is the new concentration?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"3 mol/L"},{"key":"b","text":"24 mol/L"},{"key":"c","text":"1.2 mol/L"},{"key":"d","text":"1.5 mol/L"}]$j$::jsonb, 'engine:C1.3.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$50 mL of 6 mol/L H₂SO₄ is diluted with water to 200 mL. What is the new concentration?$j$ and x.options = $j$[{"key":"a","text":"3 mol/L"},{"key":"b","text":"24 mol/L"},{"key":"c","text":"1.2 mol/L"},{"key":"d","text":"1.5 mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Moles do not change: c₁V₁ = c₂V₂.
c₂ = 6 × 50/200 = 1.5 mol/L.

Why not the others:
- **A:** This asks for c(H₂SO₄), not c(H⁺).
- **B:** Dilution makes it weaker: c₂ = c₁V₁/V₂.
- **C:** The FINAL volume is 200 mL (not 50 + 200).

> Dilution: c₁V₁ = c₂V₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$25 mL of 10 mol/L H₂SO₄ is diluted with water to 500 mL. What is the new concentration?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"200 mol/L"},{"key":"b","text":"0.25 mol/L"},{"key":"c","text":"0.5 mol/L"},{"key":"d","text":"1 mol/L"}]$j$::jsonb, 'engine:C1.3.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$25 mL of 10 mol/L H₂SO₄ is diluted with water to 500 mL. What is the new concentration?$j$ and x.options = $j$[{"key":"a","text":"200 mol/L"},{"key":"b","text":"0.25 mol/L"},{"key":"c","text":"0.5 mol/L"},{"key":"d","text":"1 mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Moles do not change: c₁V₁ = c₂V₂.
c₂ = 10 × 25/500 = 0.5 mol/L.

Why not the others:
- **A:** Dilution makes it weaker: c₂ = c₁V₁/V₂.
- **B:** A common slip value — recheck each step.
- **D:** This asks for c(H₂SO₄), not c(H⁺).

> Dilution: c₁V₁ = c₂V₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 mL of 4 mol/L H₂SO₄ is diluted with water to 200 mL. What is the new concentration?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"16 mol/L"},{"key":"b","text":"2 mol/L"},{"key":"c","text":"0.8 mol/L"},{"key":"d","text":"1 mol/L"}]$j$::jsonb, 'engine:C1.3.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$50 mL of 4 mol/L H₂SO₄ is diluted with water to 200 mL. What is the new concentration?$j$ and x.options = $j$[{"key":"a","text":"16 mol/L"},{"key":"b","text":"2 mol/L"},{"key":"c","text":"0.8 mol/L"},{"key":"d","text":"1 mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Moles do not change: c₁V₁ = c₂V₂.
c₂ = 4 × 50/200 = 1 mol/L.

Why not the others:
- **A:** Dilution makes it weaker: c₂ = c₁V₁/V₂.
- **B:** This asks for c(H₂SO₄), not c(H⁺).
- **C:** The FINAL volume is 200 mL (not 50 + 200).

> Dilution: c₁V₁ = c₂V₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 mL of 5 mol/L H₂SO₄ is diluted with water to 500 mL. What is the new concentration?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.5 mol/L"},{"key":"b","text":"50 mol/L"},{"key":"c","text":"1 mol/L"},{"key":"d","text":"0.25 mol/L"}]$j$::jsonb, 'engine:C1.3.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$50 mL of 5 mol/L H₂SO₄ is diluted with water to 500 mL. What is the new concentration?$j$ and x.options = $j$[{"key":"a","text":"0.5 mol/L"},{"key":"b","text":"50 mol/L"},{"key":"c","text":"1 mol/L"},{"key":"d","text":"0.25 mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Moles do not change: c₁V₁ = c₂V₂.
c₂ = 5 × 50/500 = 0.5 mol/L.

Why not the others:
- **B:** Dilution makes it weaker: c₂ = c₁V₁/V₂.
- **C:** This asks for c(H₂SO₄), not c(H⁺).
- **D:** A common slip value — recheck each step.

> Dilution: c₁V₁ = c₂V₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 mL of 12 mol/L H₂SO₄ is diluted with water to 250 mL. What is the new concentration?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"4.8 mol/L"},{"key":"b","text":"2 mol/L"},{"key":"c","text":"60 mol/L"},{"key":"d","text":"2.4 mol/L"}]$j$::jsonb, 'engine:C1.3.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$50 mL of 12 mol/L H₂SO₄ is diluted with water to 250 mL. What is the new concentration?$j$ and x.options = $j$[{"key":"a","text":"4.8 mol/L"},{"key":"b","text":"2 mol/L"},{"key":"c","text":"60 mol/L"},{"key":"d","text":"2.4 mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Moles do not change: c₁V₁ = c₂V₂.
c₂ = 12 × 50/250 = 2.4 mol/L.

Why not the others:
- **A:** This asks for c(H₂SO₄), not c(H⁺).
- **B:** The FINAL volume is 250 mL (not 50 + 250).
- **C:** Dilution makes it weaker: c₂ = c₁V₁/V₂.

> Dilution: c₁V₁ = c₂V₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$25 mL of 4 mol/L H₂SO₄ is diluted with water to 250 mL. What is the new concentration?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.2 mol/L"},{"key":"b","text":"0.8 mol/L"},{"key":"c","text":"0.4 mol/L"},{"key":"d","text":"40 mol/L"}]$j$::jsonb, 'engine:C1.3.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$25 mL of 4 mol/L H₂SO₄ is diluted with water to 250 mL. What is the new concentration?$j$ and x.options = $j$[{"key":"a","text":"0.2 mol/L"},{"key":"b","text":"0.8 mol/L"},{"key":"c","text":"0.4 mol/L"},{"key":"d","text":"40 mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Moles do not change: c₁V₁ = c₂V₂.
c₂ = 4 × 25/250 = 0.4 mol/L.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** This asks for c(H₂SO₄), not c(H⁺).
- **D:** Dilution makes it weaker: c₂ = c₁V₁/V₂.

> Dilution: c₁V₁ = c₂V₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 mL of 18 mol/L H₂SO₄ is diluted with water to 500 mL. What is the new concentration?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"3.6 mol/L"},{"key":"b","text":"1.8 mol/L"},{"key":"c","text":"180 mol/L"},{"key":"d","text":"0.9 mol/L"}]$j$::jsonb, 'engine:C1.3.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$50 mL of 18 mol/L H₂SO₄ is diluted with water to 500 mL. What is the new concentration?$j$ and x.options = $j$[{"key":"a","text":"3.6 mol/L"},{"key":"b","text":"1.8 mol/L"},{"key":"c","text":"180 mol/L"},{"key":"d","text":"0.9 mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Moles do not change: c₁V₁ = c₂V₂.
c₂ = 18 × 50/500 = 1.8 mol/L.

Why not the others:
- **A:** This asks for c(H₂SO₄), not c(H⁺).
- **C:** Dilution makes it weaker: c₂ = c₁V₁/V₂.
- **D:** A common slip value — recheck each step.

> Dilution: c₁V₁ = c₂V₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 mL of 6 mol/L H₂SO₄ is diluted with water to 500 mL. What is the new concentration?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.06 mol/L"},{"key":"b","text":"0.12 mol/L"},{"key":"c","text":"300 mol/L"},{"key":"d","text":"0.24 mol/L"}]$j$::jsonb, 'engine:C1.3.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$10 mL of 6 mol/L H₂SO₄ is diluted with water to 500 mL. What is the new concentration?$j$ and x.options = $j$[{"key":"a","text":"0.06 mol/L"},{"key":"b","text":"0.12 mol/L"},{"key":"c","text":"300 mol/L"},{"key":"d","text":"0.24 mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Moles do not change: c₁V₁ = c₂V₂.
c₂ = 6 × 10/500 = 0.12 mol/L.

Why not the others:
- **A:** A common slip value — recheck each step.
- **C:** Dilution makes it weaker: c₂ = c₁V₁/V₂.
- **D:** This asks for c(H₂SO₄), not c(H⁺).

> Dilution: c₁V₁ = c₂V₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 mL of 5 mol/L H₂SO₄ is diluted with water to 100 mL. What is the new concentration?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.5 mol/L"},{"key":"b","text":"50 mol/L"},{"key":"c","text":"1 mol/L"},{"key":"d","text":"0.25 mol/L"}]$j$::jsonb, 'engine:C1.3.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$10 mL of 5 mol/L H₂SO₄ is diluted with water to 100 mL. What is the new concentration?$j$ and x.options = $j$[{"key":"a","text":"0.5 mol/L"},{"key":"b","text":"50 mol/L"},{"key":"c","text":"1 mol/L"},{"key":"d","text":"0.25 mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Moles do not change: c₁V₁ = c₂V₂.
c₂ = 5 × 10/100 = 0.5 mol/L.

Why not the others:
- **B:** Dilution makes it weaker: c₂ = c₁V₁/V₂.
- **C:** This asks for c(H₂SO₄), not c(H⁺).
- **D:** A common slip value — recheck each step.

> Dilution: c₁V₁ = c₂V₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 mL of 18 mol/L H₂SO₄ is diluted with water to 250 mL. What is the new concentration?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2.88 mol/L"},{"key":"b","text":"1.44 mol/L"},{"key":"c","text":"0.72 mol/L"},{"key":"d","text":"225 mol/L"}]$j$::jsonb, 'engine:C1.3.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$20 mL of 18 mol/L H₂SO₄ is diluted with water to 250 mL. What is the new concentration?$j$ and x.options = $j$[{"key":"a","text":"2.88 mol/L"},{"key":"b","text":"1.44 mol/L"},{"key":"c","text":"0.72 mol/L"},{"key":"d","text":"225 mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Moles do not change: c₁V₁ = c₂V₂.
c₂ = 18 × 20/250 = 1.44 mol/L.

Why not the others:
- **A:** This asks for c(H₂SO₄), not c(H⁺).
- **C:** A common slip value — recheck each step.
- **D:** Dilution makes it weaker: c₂ = c₁V₁/V₂.

> Dilution: c₁V₁ = c₂V₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 mL of 6 mol/L H₂SO₄ is diluted with water to 200 mL. What is the new concentration?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.6 mol/L"},{"key":"b","text":"120 mol/L"},{"key":"c","text":"0.15 mol/L"},{"key":"d","text":"0.3 mol/L"}]$j$::jsonb, 'engine:C1.3.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$10 mL of 6 mol/L H₂SO₄ is diluted with water to 200 mL. What is the new concentration?$j$ and x.options = $j$[{"key":"a","text":"0.6 mol/L"},{"key":"b","text":"120 mol/L"},{"key":"c","text":"0.15 mol/L"},{"key":"d","text":"0.3 mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Moles do not change: c₁V₁ = c₂V₂.
c₂ = 6 × 10/200 = 0.3 mol/L.

Why not the others:
- **A:** This asks for c(H₂SO₄), not c(H⁺).
- **B:** Dilution makes it weaker: c₂ = c₁V₁/V₂.
- **C:** A common slip value — recheck each step.

> Dilution: c₁V₁ = c₂V₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 mL of 6 mol/L H₂SO₄ is diluted with water to 500 mL. What is the new concentration?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.3 mol/L"},{"key":"b","text":"60 mol/L"},{"key":"c","text":"1.2 mol/L"},{"key":"d","text":"0.6 mol/L"}]$j$::jsonb, 'engine:C1.3.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$50 mL of 6 mol/L H₂SO₄ is diluted with water to 500 mL. What is the new concentration?$j$ and x.options = $j$[{"key":"a","text":"0.3 mol/L"},{"key":"b","text":"60 mol/L"},{"key":"c","text":"1.2 mol/L"},{"key":"d","text":"0.6 mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Moles do not change: c₁V₁ = c₂V₂.
c₂ = 6 × 50/500 = 0.6 mol/L.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** Dilution makes it weaker: c₂ = c₁V₁/V₂.
- **C:** This asks for c(H₂SO₄), not c(H⁺).

> Dilution: c₁V₁ = c₂V₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which solution has the highest [H⁺]?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.01 mol/L HCl"},{"key":"b","text":"pH = 3"},{"key":"c","text":"0.1 mol/L CH₃COOH"},{"key":"d","text":"pH = 1"}]$j$::jsonb, 'engine:C1.3.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which solution has the highest [H⁺]?$j$ and x.options = $j$[{"key":"a","text":"0.01 mol/L HCl"},{"key":"b","text":"pH = 3"},{"key":"c","text":"0.1 mol/L CH₃COOH"},{"key":"d","text":"pH = 1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$pH 1 → [H⁺] = 0.1 mol/L, the largest.

Why not the others:
- **A:** pH 2.
- **B:** Lower [H⁺].
- **C:** Acetic acid is weak: pH > 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What mass of CuSO₄ is needed to make 100 mL of 0.1 mol/L solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"16 g"},{"key":"b","text":"1.6 g"},{"key":"c","text":"1600 g"},{"key":"d","text":"0.01 g"}]$j$::jsonb, 'engine:C1.4.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What mass of CuSO₄ is needed to make 100 mL of 0.1 mol/L solution?$j$ and x.options = $j$[{"key":"a","text":"16 g"},{"key":"b","text":"1.6 g"},{"key":"c","text":"1600 g"},{"key":"d","text":"0.01 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$n = cV = 0.1 × 0.1 = 0.01 mol.
m = nM = 0.01 × 160 = 1.6 g.

Why not the others:
- **A:** That is for 1 L; here V = 100 mL.
- **C:** Change mL to L first.
- **D:** That is moles; multiply by M = 160.

> m = cVM.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What mass of Na₂CO₃ is needed to make 500 mL of 0.1 mol/L solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.05 g"},{"key":"b","text":"10.6 g"},{"key":"c","text":"5.3 g"},{"key":"d","text":"5300 g"}]$j$::jsonb, 'engine:C1.4.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What mass of Na₂CO₃ is needed to make 500 mL of 0.1 mol/L solution?$j$ and x.options = $j$[{"key":"a","text":"0.05 g"},{"key":"b","text":"10.6 g"},{"key":"c","text":"5.3 g"},{"key":"d","text":"5300 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$n = cV = 0.1 × 0.5 = 0.05 mol.
m = nM = 0.05 × 106 = 5.3 g.

Why not the others:
- **A:** That is moles; multiply by M = 106.
- **B:** That is for 1 L; here V = 500 mL.
- **D:** Change mL to L first.

> m = cVM.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What mass of MgSO₄ is needed to make 1000 mL of 0.1 mol/L solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"12 g"},{"key":"b","text":"$1.2\\times10^{4}$ g"},{"key":"c","text":"24 g"},{"key":"d","text":"0.1 g"}]$j$::jsonb, 'engine:C1.4.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What mass of MgSO₄ is needed to make 1000 mL of 0.1 mol/L solution?$j$ and x.options = $j$[{"key":"a","text":"12 g"},{"key":"b","text":"$1.2\\times10^{4}$ g"},{"key":"c","text":"24 g"},{"key":"d","text":"0.1 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$n = cV = 0.1 × 1 = 0.1 mol.
m = nM = 0.1 × 120 = 12 g.

Why not the others:
- **B:** Change mL to L first.
- **C:** A common slip value — recheck each step.
- **D:** That is moles; multiply by M = 120.

> m = cVM.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What mass of CuSO₄ is needed to make 250 mL of 0.2 mol/L solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.05 g"},{"key":"b","text":"8 g"},{"key":"c","text":"8000 g"},{"key":"d","text":"32 g"}]$j$::jsonb, 'engine:C1.4.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What mass of CuSO₄ is needed to make 250 mL of 0.2 mol/L solution?$j$ and x.options = $j$[{"key":"a","text":"0.05 g"},{"key":"b","text":"8 g"},{"key":"c","text":"8000 g"},{"key":"d","text":"32 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$n = cV = 0.2 × 0.25 = 0.05 mol.
m = nM = 0.05 × 160 = 8 g.

Why not the others:
- **A:** That is moles; multiply by M = 160.
- **C:** Change mL to L first.
- **D:** That is for 1 L; here V = 250 mL.

> m = cVM.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What mass of Na₂CO₃ is needed to make 1000 mL of 0.2 mol/L solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.2 g"},{"key":"b","text":"42.4 g"},{"key":"c","text":"10.6 g"},{"key":"d","text":"21.2 g"}]$j$::jsonb, 'engine:C1.4.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What mass of Na₂CO₃ is needed to make 1000 mL of 0.2 mol/L solution?$j$ and x.options = $j$[{"key":"a","text":"0.2 g"},{"key":"b","text":"42.4 g"},{"key":"c","text":"10.6 g"},{"key":"d","text":"21.2 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$n = cV = 0.2 × 1 = 0.2 mol.
m = nM = 0.2 × 106 = 21.2 g.

Why not the others:
- **A:** That is moles; multiply by M = 106.
- **B:** A common slip value — recheck each step.
- **C:** A common slip value — recheck each step.

> m = cVM.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What mass of MgSO₄ is needed to make 500 mL of 0.1 mol/L solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6000 g"},{"key":"b","text":"12 g"},{"key":"c","text":"0.05 g"},{"key":"d","text":"6 g"}]$j$::jsonb, 'engine:C1.4.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What mass of MgSO₄ is needed to make 500 mL of 0.1 mol/L solution?$j$ and x.options = $j$[{"key":"a","text":"6000 g"},{"key":"b","text":"12 g"},{"key":"c","text":"0.05 g"},{"key":"d","text":"6 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$n = cV = 0.1 × 0.5 = 0.05 mol.
m = nM = 0.05 × 120 = 6 g.

Why not the others:
- **A:** Change mL to L first.
- **B:** That is for 1 L; here V = 500 mL.
- **C:** That is moles; multiply by M = 120.

> m = cVM.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What mass of Na₂CO₃ is needed to make 250 mL of 0.1 mol/L solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"10.6 g"},{"key":"b","text":"2.65 g"},{"key":"c","text":"2650 g"},{"key":"d","text":"$2.5\\times10^{-2}$ g"}]$j$::jsonb, 'engine:C1.4.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What mass of Na₂CO₃ is needed to make 250 mL of 0.1 mol/L solution?$j$ and x.options = $j$[{"key":"a","text":"10.6 g"},{"key":"b","text":"2.65 g"},{"key":"c","text":"2650 g"},{"key":"d","text":"$2.5\\times10^{-2}$ g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$n = cV = 0.1 × 0.25 = $2.5\times10^{-2}$ mol.
m = nM = $2.5\times10^{-2}$ × 106 = 2.65 g.

Why not the others:
- **A:** That is for 1 L; here V = 250 mL.
- **C:** Change mL to L first.
- **D:** That is moles; multiply by M = 106.

> m = cVM.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What mass of NaOH is needed to make 500 mL of 0.5 mol/L solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"20 g"},{"key":"b","text":"10 g"},{"key":"c","text":"0.25 g"},{"key":"d","text":"10000 g"}]$j$::jsonb, 'engine:C1.4.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What mass of NaOH is needed to make 500 mL of 0.5 mol/L solution?$j$ and x.options = $j$[{"key":"a","text":"20 g"},{"key":"b","text":"10 g"},{"key":"c","text":"0.25 g"},{"key":"d","text":"10000 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$n = cV = 0.5 × 0.5 = 0.25 mol.
m = nM = 0.25 × 40 = 10 g.

Why not the others:
- **A:** That is for 1 L; here V = 500 mL.
- **C:** That is moles; multiply by M = 40.
- **D:** Change mL to L first.

> m = cVM.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What mass of KCl is needed to make 500 mL of 0.2 mol/L solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"7450 g"},{"key":"b","text":"7.45 g"},{"key":"c","text":"14.9 g"},{"key":"d","text":"0.1 g"}]$j$::jsonb, 'engine:C1.4.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What mass of KCl is needed to make 500 mL of 0.2 mol/L solution?$j$ and x.options = $j$[{"key":"a","text":"7450 g"},{"key":"b","text":"7.45 g"},{"key":"c","text":"14.9 g"},{"key":"d","text":"0.1 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$n = cV = 0.2 × 0.5 = 0.1 mol.
m = nM = 0.1 × 74.5 = 7.45 g.

Why not the others:
- **A:** Change mL to L first.
- **C:** That is for 1 L; here V = 500 mL.
- **D:** That is moles; multiply by M = 74.5.

> m = cVM.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What mass of NaOH is needed to make 1000 mL of 0.5 mol/L solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.5 g"},{"key":"b","text":"20 g"},{"key":"c","text":"$2\\times10^{4}$ g"},{"key":"d","text":"40 g"}]$j$::jsonb, 'engine:C1.4.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What mass of NaOH is needed to make 1000 mL of 0.5 mol/L solution?$j$ and x.options = $j$[{"key":"a","text":"0.5 g"},{"key":"b","text":"20 g"},{"key":"c","text":"$2\\times10^{4}$ g"},{"key":"d","text":"40 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$n = cV = 0.5 × 1 = 0.5 mol.
m = nM = 0.5 × 40 = 20 g.

Why not the others:
- **A:** That is moles; multiply by M = 40.
- **C:** Change mL to L first.
- **D:** A common slip value — recheck each step.

> m = cVM.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What mass of CaCl₂ is needed to make 100 mL of 0.5 mol/L solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.05 g"},{"key":"b","text":"5.55 g"},{"key":"c","text":"5550 g"},{"key":"d","text":"55.5 g"}]$j$::jsonb, 'engine:C1.4.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What mass of CaCl₂ is needed to make 100 mL of 0.5 mol/L solution?$j$ and x.options = $j$[{"key":"a","text":"0.05 g"},{"key":"b","text":"5.55 g"},{"key":"c","text":"5550 g"},{"key":"d","text":"55.5 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$n = cV = 0.5 × 0.1 = 0.05 mol.
m = nM = 0.05 × 111 = 5.55 g.

Why not the others:
- **A:** That is moles; multiply by M = 111.
- **C:** Change mL to L first.
- **D:** That is for 1 L; here V = 100 mL.

> m = cVM.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What mass of CaCl₂ is needed to make 500 mL of 0.5 mol/L solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\frac{111}{8}$ g"},{"key":"b","text":"55.5 g"},{"key":"c","text":"27.75 g"},{"key":"d","text":"0.25 g"}]$j$::jsonb, 'engine:C1.4.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What mass of CaCl₂ is needed to make 500 mL of 0.5 mol/L solution?$j$ and x.options = $j$[{"key":"a","text":"$\\frac{111}{8}$ g"},{"key":"b","text":"55.5 g"},{"key":"c","text":"27.75 g"},{"key":"d","text":"0.25 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$n = cV = 0.5 × 0.5 = 0.25 mol.
m = nM = 0.25 × 111 = 27.75 g.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** That is for 1 L; here V = 500 mL.
- **D:** That is moles; multiply by M = 111.

> m = cVM.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"1 mol Na₂O₂ contains 4N_A ions."},{"key":"b","text":"2.24 L of O₂ at STP contains 0.2N_A oxygen atoms."},{"key":"c","text":"11.2 L of CCl₄ at STP contains 0.5N_A molecules."},{"key":"d","text":"1 L of 0.1 mol/L CH₃COOH contains 0.1N_A H⁺."}]$j$::jsonb, 'engine:C1.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"1 mol Na₂O₂ contains 4N_A ions."},{"key":"b","text":"2.24 L of O₂ at STP contains 0.2N_A oxygen atoms."},{"key":"c","text":"11.2 L of CCl₄ at STP contains 0.5N_A molecules."},{"key":"d","text":"1 L of 0.1 mol/L CH₃COOH contains 0.1N_A H⁺."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: 0.1 mol O₂ × 2.

Why not the others:
- **A:** False: Peroxide is ONE ion, O₂²⁻: 3 ions.
- **C:** False: CCl₄ is a liquid at STP.
- **D:** False: Weak acid: far fewer H⁺.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"28 g of N₂ and CO mixture contains N_A molecules."},{"key":"b","text":"2.24 L of O₂ at STP contains 0.2N_A oxygen atoms."},{"key":"c","text":"1 mol Na₂O₂ contains 3N_A ions."},{"key":"d","text":"11.2 L of CCl₄ at STP contains 0.5N_A molecules."}]$j$::jsonb, 'engine:C1.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"28 g of N₂ and CO mixture contains N_A molecules."},{"key":"b","text":"2.24 L of O₂ at STP contains 0.2N_A oxygen atoms."},{"key":"c","text":"1 mol Na₂O₂ contains 3N_A ions."},{"key":"d","text":"11.2 L of CCl₄ at STP contains 0.5N_A molecules."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: CCl₄ is a liquid at STP.

Why not the others:
- **A:** True: Both have M = 28.
- **B:** True: 0.1 mol O₂ × 2.
- **C:** True: 2Na⁺ + O₂²⁻.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"1 mol Na₂O₂ contains 4N_A ions."},{"key":"b","text":"11.2 L of CCl₄ at STP contains 0.5N_A molecules."},{"key":"c","text":"1.7 g of NH₃ contains 0.1N_A molecules."},{"key":"d","text":"1 L of 0.1 mol/L CH₃COOH contains 0.1N_A H⁺."}]$j$::jsonb, 'engine:C1.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"1 mol Na₂O₂ contains 4N_A ions."},{"key":"b","text":"11.2 L of CCl₄ at STP contains 0.5N_A molecules."},{"key":"c","text":"1.7 g of NH₃ contains 0.1N_A molecules."},{"key":"d","text":"1 L of 0.1 mol/L CH₃COOH contains 0.1N_A H⁺."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: 1.7/17 = 0.1 mol.

Why not the others:
- **A:** False: Peroxide is ONE ion, O₂²⁻: 3 ions.
- **B:** False: CCl₄ is a liquid at STP.
- **D:** False: Weak acid: far fewer H⁺.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"1 mol of CH₄ contains 10N_A electrons."},{"key":"b","text":"1 mol Na₂O₂ contains 3N_A ions."},{"key":"c","text":"1 L of 0.1 mol/L CH₃COOH contains 0.1N_A H⁺."},{"key":"d","text":"28 g of N₂ and CO mixture contains N_A molecules."}]$j$::jsonb, 'engine:C1.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"1 mol of CH₄ contains 10N_A electrons."},{"key":"b","text":"1 mol Na₂O₂ contains 3N_A ions."},{"key":"c","text":"1 L of 0.1 mol/L CH₃COOH contains 0.1N_A H⁺."},{"key":"d","text":"28 g of N₂ and CO mixture contains N_A molecules."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Weak acid: far fewer H⁺.

Why not the others:
- **A:** True: 6 + 4 = 10 electrons per molecule.
- **B:** True: 2Na⁺ + O₂²⁻.
- **D:** True: Both have M = 28.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"1.7 g of NH₃ contains 0.1N_A molecules."},{"key":"b","text":"28 g of N₂ and CO mixture contains N_A molecules."},{"key":"c","text":"1 mol Na₂O₂ contains 3N_A ions."},{"key":"d","text":"0.1 mol/L Na₂CO₃ solution contains 0.2N_A Na⁺."}]$j$::jsonb, 'engine:C1.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"1.7 g of NH₃ contains 0.1N_A molecules."},{"key":"b","text":"28 g of N₂ and CO mixture contains N_A molecules."},{"key":"c","text":"1 mol Na₂O₂ contains 3N_A ions."},{"key":"d","text":"0.1 mol/L Na₂CO₃ solution contains 0.2N_A Na⁺."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: No volume given.

Why not the others:
- **A:** True: 1.7/17 = 0.1 mol.
- **B:** True: Both have M = 28.
- **C:** True: 2Na⁺ + O₂²⁻.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"2.24 L of O₂ at STP contains 0.2N_A oxygen atoms."},{"key":"b","text":"1 mol Na₂O₂ contains 4N_A ions."},{"key":"c","text":"1 L of 0.1 mol/L CH₃COOH contains 0.1N_A H⁺."},{"key":"d","text":"1 mol Fe reacting with excess Cl₂ loses 2N_A electrons."}]$j$::jsonb, 'engine:C1.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"2.24 L of O₂ at STP contains 0.2N_A oxygen atoms."},{"key":"b","text":"1 mol Na₂O₂ contains 4N_A ions."},{"key":"c","text":"1 L of 0.1 mol/L CH₃COOH contains 0.1N_A H⁺."},{"key":"d","text":"1 mol Fe reacting with excess Cl₂ loses 2N_A electrons."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: 0.1 mol O₂ × 2.

Why not the others:
- **B:** False: Peroxide is ONE ion, O₂²⁻: 3 ions.
- **C:** False: Weak acid: far fewer H⁺.
- **D:** False: Fe → Fe³⁺: 3N_A.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"0.1 mol/L Na₂CO₃ solution contains 0.2N_A Na⁺."},{"key":"b","text":"1 L of 0.1 mol/L CH₃COOH contains 0.1N_A H⁺."},{"key":"c","text":"1.7 g of NH₃ contains 0.1N_A molecules."},{"key":"d","text":"11.2 L of CCl₄ at STP contains 0.5N_A molecules."}]$j$::jsonb, 'engine:C1.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"0.1 mol/L Na₂CO₃ solution contains 0.2N_A Na⁺."},{"key":"b","text":"1 L of 0.1 mol/L CH₃COOH contains 0.1N_A H⁺."},{"key":"c","text":"1.7 g of NH₃ contains 0.1N_A molecules."},{"key":"d","text":"11.2 L of CCl₄ at STP contains 0.5N_A molecules."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: 1.7/17 = 0.1 mol.

Why not the others:
- **A:** False: No volume given.
- **B:** False: Weak acid: far fewer H⁺.
- **D:** False: CCl₄ is a liquid at STP.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"1 mol Fe reacting with excess Cl₂ loses 2N_A electrons."},{"key":"b","text":"1 L of 0.1 mol/L CH₃COOH contains 0.1N_A H⁺."},{"key":"c","text":"11.2 L of CCl₄ at STP contains 0.5N_A molecules."},{"key":"d","text":"1 mol Na₂O₂ contains 3N_A ions."}]$j$::jsonb, 'engine:C1.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"1 mol Fe reacting with excess Cl₂ loses 2N_A electrons."},{"key":"b","text":"1 L of 0.1 mol/L CH₃COOH contains 0.1N_A H⁺."},{"key":"c","text":"11.2 L of CCl₄ at STP contains 0.5N_A molecules."},{"key":"d","text":"1 mol Na₂O₂ contains 3N_A ions."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: 2Na⁺ + O₂²⁻.

Why not the others:
- **A:** False: Fe → Fe³⁺: 3N_A.
- **B:** False: Weak acid: far fewer H⁺.
- **C:** False: CCl₄ is a liquid at STP.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"0.1 mol/L Na₂CO₃ solution contains 0.2N_A Na⁺."},{"key":"b","text":"1 mol of CH₄ contains 10N_A electrons."},{"key":"c","text":"1.7 g of NH₃ contains 0.1N_A molecules."},{"key":"d","text":"28 g of N₂ and CO mixture contains N_A molecules."}]$j$::jsonb, 'engine:C1.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"0.1 mol/L Na₂CO₃ solution contains 0.2N_A Na⁺."},{"key":"b","text":"1 mol of CH₄ contains 10N_A electrons."},{"key":"c","text":"1.7 g of NH₃ contains 0.1N_A molecules."},{"key":"d","text":"28 g of N₂ and CO mixture contains N_A molecules."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: No volume given.

Why not the others:
- **B:** True: 6 + 4 = 10 electrons per molecule.
- **C:** True: 1.7/17 = 0.1 mol.
- **D:** True: Both have M = 28.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"1.7 g of NH₃ contains 0.1N_A molecules."},{"key":"b","text":"2.24 L of O₂ at STP contains 0.2N_A oxygen atoms."},{"key":"c","text":"1 L of 0.1 mol/L CH₃COOH contains 0.1N_A H⁺."},{"key":"d","text":"28 g of N₂ and CO mixture contains N_A molecules."}]$j$::jsonb, 'engine:C1.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"1.7 g of NH₃ contains 0.1N_A molecules."},{"key":"b","text":"2.24 L of O₂ at STP contains 0.2N_A oxygen atoms."},{"key":"c","text":"1 L of 0.1 mol/L CH₃COOH contains 0.1N_A H⁺."},{"key":"d","text":"28 g of N₂ and CO mixture contains N_A molecules."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Weak acid: far fewer H⁺.

Why not the others:
- **A:** True: 1.7/17 = 0.1 mol.
- **B:** True: 0.1 mol O₂ × 2.
- **D:** True: Both have M = 28.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"0.1 mol/L Na₂CO₃ solution contains 0.2N_A Na⁺."},{"key":"b","text":"1 mol Na₂O₂ contains 3N_A ions."},{"key":"c","text":"2.24 L of O₂ at STP contains 0.2N_A oxygen atoms."},{"key":"d","text":"1 mol of CH₄ contains 10N_A electrons."}]$j$::jsonb, 'engine:C1.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"0.1 mol/L Na₂CO₃ solution contains 0.2N_A Na⁺."},{"key":"b","text":"1 mol Na₂O₂ contains 3N_A ions."},{"key":"c","text":"2.24 L of O₂ at STP contains 0.2N_A oxygen atoms."},{"key":"d","text":"1 mol of CH₄ contains 10N_A electrons."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: No volume given.

Why not the others:
- **B:** True: 2Na⁺ + O₂²⁻.
- **C:** True: 0.1 mol O₂ × 2.
- **D:** True: 6 + 4 = 10 electrons per molecule.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"0.1 mol/L Na₂CO₃ solution contains 0.2N_A Na⁺."},{"key":"b","text":"1 L of 0.1 mol/L CH₃COOH contains 0.1N_A H⁺."},{"key":"c","text":"1 mol Na₂O₂ contains 3N_A ions."},{"key":"d","text":"1 mol Na₂O₂ contains 4N_A ions."}]$j$::jsonb, 'engine:C1.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"0.1 mol/L Na₂CO₃ solution contains 0.2N_A Na⁺."},{"key":"b","text":"1 L of 0.1 mol/L CH₃COOH contains 0.1N_A H⁺."},{"key":"c","text":"1 mol Na₂O₂ contains 3N_A ions."},{"key":"d","text":"1 mol Na₂O₂ contains 4N_A ions."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: 2Na⁺ + O₂²⁻.

Why not the others:
- **A:** False: No volume given.
- **B:** False: Weak acid: far fewer H⁺.
- **D:** False: Peroxide is ONE ion, O₂²⁻: 3 ions.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"0.1 mol/L Na₂CO₃ solution contains 0.2N_A Na⁺."},{"key":"b","text":"28 g of N₂ and CO mixture contains N_A molecules."},{"key":"c","text":"1 mol Fe reacting with excess Cl₂ loses 2N_A electrons."},{"key":"d","text":"11.2 L of CCl₄ at STP contains 0.5N_A molecules."}]$j$::jsonb, 'engine:C1.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"0.1 mol/L Na₂CO₃ solution contains 0.2N_A Na⁺."},{"key":"b","text":"28 g of N₂ and CO mixture contains N_A molecules."},{"key":"c","text":"1 mol Fe reacting with excess Cl₂ loses 2N_A electrons."},{"key":"d","text":"11.2 L of CCl₄ at STP contains 0.5N_A molecules."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Both have M = 28.

Why not the others:
- **A:** False: No volume given.
- **C:** False: Fe → Fe³⁺: 3N_A.
- **D:** False: CCl₄ is a liquid at STP.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"1 mol Na₂O₂ contains 3N_A ions."},{"key":"b","text":"1 L of 0.1 mol/L CH₃COOH contains 0.1N_A H⁺."},{"key":"c","text":"1 mol Na₂O₂ contains 4N_A ions."},{"key":"d","text":"11.2 L of CCl₄ at STP contains 0.5N_A molecules."}]$j$::jsonb, 'engine:C1.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"1 mol Na₂O₂ contains 3N_A ions."},{"key":"b","text":"1 L of 0.1 mol/L CH₃COOH contains 0.1N_A H⁺."},{"key":"c","text":"1 mol Na₂O₂ contains 4N_A ions."},{"key":"d","text":"11.2 L of CCl₄ at STP contains 0.5N_A molecules."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: 2Na⁺ + O₂²⁻.

Why not the others:
- **B:** False: Weak acid: far fewer H⁺.
- **C:** False: Peroxide is ONE ion, O₂²⁻: 3 ions.
- **D:** False: CCl₄ is a liquid at STP.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"1 L of 0.1 mol/L CH₃COOH contains 0.1N_A H⁺."},{"key":"b","text":"1 mol of CH₄ contains 10N_A electrons."},{"key":"c","text":"1 mol Na₂O₂ contains 4N_A ions."},{"key":"d","text":"0.1 mol/L Na₂CO₃ solution contains 0.2N_A Na⁺."}]$j$::jsonb, 'engine:C1.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"1 L of 0.1 mol/L CH₃COOH contains 0.1N_A H⁺."},{"key":"b","text":"1 mol of CH₄ contains 10N_A electrons."},{"key":"c","text":"1 mol Na₂O₂ contains 4N_A ions."},{"key":"d","text":"0.1 mol/L Na₂CO₃ solution contains 0.2N_A Na⁺."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: 6 + 4 = 10 electrons per molecule.

Why not the others:
- **A:** False: Weak acid: far fewer H⁺.
- **C:** False: Peroxide is ONE ion, O₂²⁻: 3 ions.
- **D:** False: No volume given.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"1.7 g of NH₃ contains 0.1N_A molecules."},{"key":"b","text":"1 mol Fe reacting with excess Cl₂ loses 2N_A electrons."},{"key":"c","text":"28 g of N₂ and CO mixture contains N_A molecules."},{"key":"d","text":"2.24 L of O₂ at STP contains 0.2N_A oxygen atoms."}]$j$::jsonb, 'engine:C1.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"1.7 g of NH₃ contains 0.1N_A molecules."},{"key":"b","text":"1 mol Fe reacting with excess Cl₂ loses 2N_A electrons."},{"key":"c","text":"28 g of N₂ and CO mixture contains N_A molecules."},{"key":"d","text":"2.24 L of O₂ at STP contains 0.2N_A oxygen atoms."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Fe → Fe³⁺: 3N_A.

Why not the others:
- **A:** True: 1.7/17 = 0.1 mol.
- **C:** True: Both have M = 28.
- **D:** True: 0.1 mol O₂ × 2.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"1 mol Na₂O₂ contains 3N_A ions."},{"key":"b","text":"11.2 L of CCl₄ at STP contains 0.5N_A molecules."},{"key":"c","text":"1.7 g of NH₃ contains 0.1N_A molecules."},{"key":"d","text":"2.24 L of O₂ at STP contains 0.2N_A oxygen atoms."}]$j$::jsonb, 'engine:C1.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"1 mol Na₂O₂ contains 3N_A ions."},{"key":"b","text":"11.2 L of CCl₄ at STP contains 0.5N_A molecules."},{"key":"c","text":"1.7 g of NH₃ contains 0.1N_A molecules."},{"key":"d","text":"2.24 L of O₂ at STP contains 0.2N_A oxygen atoms."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: CCl₄ is a liquid at STP.

Why not the others:
- **A:** True: 2Na⁺ + O₂²⁻.
- **C:** True: 1.7/17 = 0.1 mol.
- **D:** True: 0.1 mol O₂ × 2.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"1 L of 0.1 mol/L CH₃COOH contains 0.1N_A H⁺."},{"key":"b","text":"1 mol of CH₄ contains 10N_A electrons."},{"key":"c","text":"0.1 mol/L Na₂CO₃ solution contains 0.2N_A Na⁺."},{"key":"d","text":"11.2 L of CCl₄ at STP contains 0.5N_A molecules."}]$j$::jsonb, 'engine:C1.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"1 L of 0.1 mol/L CH₃COOH contains 0.1N_A H⁺."},{"key":"b","text":"1 mol of CH₄ contains 10N_A electrons."},{"key":"c","text":"0.1 mol/L Na₂CO₃ solution contains 0.2N_A Na⁺."},{"key":"d","text":"11.2 L of CCl₄ at STP contains 0.5N_A molecules."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: 6 + 4 = 10 electrons per molecule.

Why not the others:
- **A:** False: Weak acid: far fewer H⁺.
- **C:** False: No volume given.
- **D:** False: CCl₄ is a liquid at STP.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"2.24 L of O₂ at STP contains 0.2N_A oxygen atoms."},{"key":"b","text":"1 mol Na₂O₂ contains 3N_A ions."},{"key":"c","text":"0.1 mol/L Na₂CO₃ solution contains 0.2N_A Na⁺."},{"key":"d","text":"1.7 g of NH₃ contains 0.1N_A molecules."}]$j$::jsonb, 'engine:C1.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"2.24 L of O₂ at STP contains 0.2N_A oxygen atoms."},{"key":"b","text":"1 mol Na₂O₂ contains 3N_A ions."},{"key":"c","text":"0.1 mol/L Na₂CO₃ solution contains 0.2N_A Na⁺."},{"key":"d","text":"1.7 g of NH₃ contains 0.1N_A molecules."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: No volume given.

Why not the others:
- **A:** True: 0.1 mol O₂ × 2.
- **B:** True: 2Na⁺ + O₂²⁻.
- **D:** True: 1.7/17 = 0.1 mol.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"2.24 L of O₂ at STP contains 0.2N_A oxygen atoms."},{"key":"b","text":"0.1 mol/L Na₂CO₃ solution contains 0.2N_A Na⁺."},{"key":"c","text":"11.2 L of CCl₄ at STP contains 0.5N_A molecules."},{"key":"d","text":"1 mol Fe reacting with excess Cl₂ loses 2N_A electrons."}]$j$::jsonb, 'engine:C1.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"2.24 L of O₂ at STP contains 0.2N_A oxygen atoms."},{"key":"b","text":"0.1 mol/L Na₂CO₃ solution contains 0.2N_A Na⁺."},{"key":"c","text":"11.2 L of CCl₄ at STP contains 0.5N_A molecules."},{"key":"d","text":"1 mol Fe reacting with excess Cl₂ loses 2N_A electrons."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: 0.1 mol O₂ × 2.

Why not the others:
- **B:** False: No volume given.
- **C:** False: CCl₄ is a liquid at STP.
- **D:** False: Fe → Fe³⁺: 3N_A.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"11.2 L of CCl₄ at STP contains 0.5N_A molecules."},{"key":"b","text":"1 mol Na₂O₂ contains 3N_A ions."},{"key":"c","text":"1 mol Na₂O₂ contains 4N_A ions."},{"key":"d","text":"0.1 mol/L Na₂CO₃ solution contains 0.2N_A Na⁺."}]$j$::jsonb, 'engine:C1.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"11.2 L of CCl₄ at STP contains 0.5N_A molecules."},{"key":"b","text":"1 mol Na₂O₂ contains 3N_A ions."},{"key":"c","text":"1 mol Na₂O₂ contains 4N_A ions."},{"key":"d","text":"0.1 mol/L Na₂CO₃ solution contains 0.2N_A Na⁺."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: 2Na⁺ + O₂²⁻.

Why not the others:
- **A:** False: CCl₄ is a liquid at STP.
- **C:** False: Peroxide is ONE ion, O₂²⁻: 3 ions.
- **D:** False: No volume given.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"1 mol Na₂O₂ contains 4N_A ions."},{"key":"b","text":"1 mol Fe reacting with excess Cl₂ loses 2N_A electrons."},{"key":"c","text":"11.2 L of CCl₄ at STP contains 0.5N_A molecules."},{"key":"d","text":"1 mol of CH₄ contains 10N_A electrons."}]$j$::jsonb, 'engine:C1.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"1 mol Na₂O₂ contains 4N_A ions."},{"key":"b","text":"1 mol Fe reacting with excess Cl₂ loses 2N_A electrons."},{"key":"c","text":"11.2 L of CCl₄ at STP contains 0.5N_A molecules."},{"key":"d","text":"1 mol of CH₄ contains 10N_A electrons."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: 6 + 4 = 10 electrons per molecule.

Why not the others:
- **A:** False: Peroxide is ONE ion, O₂²⁻: 3 ions.
- **B:** False: Fe → Fe³⁺: 3N_A.
- **C:** False: CCl₄ is a liquid at STP.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"1 mol Na₂O₂ contains 3N_A ions."},{"key":"b","text":"0.1 mol/L Na₂CO₃ solution contains 0.2N_A Na⁺."},{"key":"c","text":"1 mol Fe reacting with excess Cl₂ loses 2N_A electrons."},{"key":"d","text":"11.2 L of CCl₄ at STP contains 0.5N_A molecules."}]$j$::jsonb, 'engine:C1.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"1 mol Na₂O₂ contains 3N_A ions."},{"key":"b","text":"0.1 mol/L Na₂CO₃ solution contains 0.2N_A Na⁺."},{"key":"c","text":"1 mol Fe reacting with excess Cl₂ loses 2N_A electrons."},{"key":"d","text":"11.2 L of CCl₄ at STP contains 0.5N_A molecules."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: 2Na⁺ + O₂²⁻.

Why not the others:
- **B:** False: No volume given.
- **C:** False: Fe → Fe³⁺: 3N_A.
- **D:** False: CCl₄ is a liquid at STP.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"1 mol Na₂O₂ contains 4N_A ions."},{"key":"b","text":"2.24 L of O₂ at STP contains 0.2N_A oxygen atoms."},{"key":"c","text":"1.7 g of NH₃ contains 0.1N_A molecules."},{"key":"d","text":"1 mol of CH₄ contains 10N_A electrons."}]$j$::jsonb, 'engine:C1.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"1 mol Na₂O₂ contains 4N_A ions."},{"key":"b","text":"2.24 L of O₂ at STP contains 0.2N_A oxygen atoms."},{"key":"c","text":"1.7 g of NH₃ contains 0.1N_A molecules."},{"key":"d","text":"1 mol of CH₄ contains 10N_A electrons."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Peroxide is ONE ion, O₂²⁻: 3 ions.

Why not the others:
- **B:** True: 0.1 mol O₂ × 2.
- **C:** True: 1.7/17 = 0.1 mol.
- **D:** True: 6 + 4 = 10 electrons per molecule.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"0.1 mol/L Na₂CO₃ solution contains 0.2N_A Na⁺."},{"key":"b","text":"1 mol Na₂O₂ contains 4N_A ions."},{"key":"c","text":"11.2 L of CCl₄ at STP contains 0.5N_A molecules."},{"key":"d","text":"1.7 g of NH₃ contains 0.1N_A molecules."}]$j$::jsonb, 'engine:C1.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"0.1 mol/L Na₂CO₃ solution contains 0.2N_A Na⁺."},{"key":"b","text":"1 mol Na₂O₂ contains 4N_A ions."},{"key":"c","text":"11.2 L of CCl₄ at STP contains 0.5N_A molecules."},{"key":"d","text":"1.7 g of NH₃ contains 0.1N_A molecules."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: 1.7/17 = 0.1 mol.

Why not the others:
- **A:** False: No volume given.
- **B:** False: Peroxide is ONE ion, O₂²⁻: 3 ions.
- **C:** False: CCl₄ is a liquid at STP.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"28 g of N₂ and CO mixture contains N_A molecules."},{"key":"b","text":"1 mol Na₂O₂ contains 3N_A ions."},{"key":"c","text":"1 mol of CH₄ contains 10N_A electrons."},{"key":"d","text":"1 mol Fe reacting with excess Cl₂ loses 2N_A electrons."}]$j$::jsonb, 'engine:C1.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"28 g of N₂ and CO mixture contains N_A molecules."},{"key":"b","text":"1 mol Na₂O₂ contains 3N_A ions."},{"key":"c","text":"1 mol of CH₄ contains 10N_A electrons."},{"key":"d","text":"1 mol Fe reacting with excess Cl₂ loses 2N_A electrons."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Fe → Fe³⁺: 3N_A.

Why not the others:
- **A:** True: Both have M = 28.
- **B:** True: 2Na⁺ + O₂²⁻.
- **C:** True: 6 + 4 = 10 electrons per molecule.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"0.1 mol/L Na₂CO₃ solution contains 0.2N_A Na⁺."},{"key":"b","text":"1 mol of CH₄ contains 10N_A electrons."},{"key":"c","text":"1 mol Na₂O₂ contains 3N_A ions."},{"key":"d","text":"1.7 g of NH₃ contains 0.1N_A molecules."}]$j$::jsonb, 'engine:C1.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"0.1 mol/L Na₂CO₃ solution contains 0.2N_A Na⁺."},{"key":"b","text":"1 mol of CH₄ contains 10N_A electrons."},{"key":"c","text":"1 mol Na₂O₂ contains 3N_A ions."},{"key":"d","text":"1.7 g of NH₃ contains 0.1N_A molecules."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: No volume given.

Why not the others:
- **B:** True: 6 + 4 = 10 electrons per molecule.
- **C:** True: 2Na⁺ + O₂²⁻.
- **D:** True: 1.7/17 = 0.1 mol.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"28 g of N₂ and CO mixture contains N_A molecules."},{"key":"b","text":"1 L of 0.1 mol/L CH₃COOH contains 0.1N_A H⁺."},{"key":"c","text":"11.2 L of CCl₄ at STP contains 0.5N_A molecules."},{"key":"d","text":"1 mol Na₂O₂ contains 4N_A ions."}]$j$::jsonb, 'engine:C1.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"28 g of N₂ and CO mixture contains N_A molecules."},{"key":"b","text":"1 L of 0.1 mol/L CH₃COOH contains 0.1N_A H⁺."},{"key":"c","text":"11.2 L of CCl₄ at STP contains 0.5N_A molecules."},{"key":"d","text":"1 mol Na₂O₂ contains 4N_A ions."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Both have M = 28.

Why not the others:
- **B:** False: Weak acid: far fewer H⁺.
- **C:** False: CCl₄ is a liquid at STP.
- **D:** False: Peroxide is ONE ion, O₂²⁻: 3 ions.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"1 L of 0.1 mol/L CH₃COOH contains 0.1N_A H⁺."},{"key":"b","text":"1.7 g of NH₃ contains 0.1N_A molecules."},{"key":"c","text":"1 mol Fe reacting with excess Cl₂ loses 2N_A electrons."},{"key":"d","text":"0.1 mol/L Na₂CO₃ solution contains 0.2N_A Na⁺."}]$j$::jsonb, 'engine:C1.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"1 L of 0.1 mol/L CH₃COOH contains 0.1N_A H⁺."},{"key":"b","text":"1.7 g of NH₃ contains 0.1N_A molecules."},{"key":"c","text":"1 mol Fe reacting with excess Cl₂ loses 2N_A electrons."},{"key":"d","text":"0.1 mol/L Na₂CO₃ solution contains 0.2N_A Na⁺."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: 1.7/17 = 0.1 mol.

Why not the others:
- **A:** False: Weak acid: far fewer H⁺.
- **C:** False: Fe → Fe³⁺: 3N_A.
- **D:** False: No volume given.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"28 g of N₂ and CO mixture contains N_A molecules."},{"key":"b","text":"1 mol Fe reacting with excess Cl₂ loses 2N_A electrons."},{"key":"c","text":"1 mol Na₂O₂ contains 3N_A ions."},{"key":"d","text":"2.24 L of O₂ at STP contains 0.2N_A oxygen atoms."}]$j$::jsonb, 'engine:C1.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Let N_A be the Avogadro constant. Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"28 g of N₂ and CO mixture contains N_A molecules."},{"key":"b","text":"1 mol Fe reacting with excess Cl₂ loses 2N_A electrons."},{"key":"c","text":"1 mol Na₂O₂ contains 3N_A ions."},{"key":"d","text":"2.24 L of O₂ at STP contains 0.2N_A oxygen atoms."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Fe → Fe³⁺: 3N_A.

Why not the others:
- **A:** True: Both have M = 28.
- **C:** True: 2Na⁺ + O₂²⁻.
- **D:** True: 0.1 mol O₂ × 2.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Equal MASSES of CO₂ and O₂ are at the same temperature and pressure. What is the ratio V(CO₂) : V(O₂)?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"8 : 11"},{"key":"b","text":"11 : 8"},{"key":"c","text":"1 : 1"},{"key":"d","text":"64 : 121"}]$j$::jsonb, 'engine:C1.5.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Equal MASSES of CO₂ and O₂ are at the same temperature and pressure. What is the ratio V(CO₂) : V(O₂)?$j$ and x.options = $j$[{"key":"a","text":"8 : 11"},{"key":"b","text":"11 : 8"},{"key":"c","text":"1 : 1"},{"key":"d","text":"64 : 121"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Same T, P: V ∝ n.
Same m: n ∝ 1/M → V(CO₂) : V(O₂) = 32 : 44 = 8 : 11.

Why not the others:
- **B:** Same mass → n ∝ 1/M, and V ∝ n: the heavier gas has the smaller volume.
- **C:** Equal masses are not equal moles.
- **D:** V ∝ n = m/M — no squares.

> Same T, P: V ∝ n; same mass: n ∝ 1/M.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Equal MASSES of SO₂ and O₂ are at the same temperature and pressure. What is the ratio V(SO₂) : V(O₂)?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"1 : 2"},{"key":"b","text":"1 : 1"},{"key":"c","text":"2 : 1"},{"key":"d","text":"1 : 4"}]$j$::jsonb, 'engine:C1.5.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Equal MASSES of SO₂ and O₂ are at the same temperature and pressure. What is the ratio V(SO₂) : V(O₂)?$j$ and x.options = $j$[{"key":"a","text":"1 : 2"},{"key":"b","text":"1 : 1"},{"key":"c","text":"2 : 1"},{"key":"d","text":"1 : 4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Same T, P: V ∝ n.
Same m: n ∝ 1/M → V(SO₂) : V(O₂) = 32 : 64 = 1 : 2.

Why not the others:
- **B:** Equal masses are not equal moles.
- **C:** Same mass → n ∝ 1/M, and V ∝ n: the heavier gas has the smaller volume.
- **D:** V ∝ n = m/M — no squares.

> Same T, P: V ∝ n; same mass: n ∝ 1/M.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Equal MASSES of SO₂ and CH₄ are at the same temperature and pressure. What is the ratio V(SO₂) : V(CH₄)?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"1 : 1"},{"key":"b","text":"1 : 4"},{"key":"c","text":"4 : 1"},{"key":"d","text":"1 : 16"}]$j$::jsonb, 'engine:C1.5.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Equal MASSES of SO₂ and CH₄ are at the same temperature and pressure. What is the ratio V(SO₂) : V(CH₄)?$j$ and x.options = $j$[{"key":"a","text":"1 : 1"},{"key":"b","text":"1 : 4"},{"key":"c","text":"4 : 1"},{"key":"d","text":"1 : 16"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Same T, P: V ∝ n.
Same m: n ∝ 1/M → V(SO₂) : V(CH₄) = 16 : 64 = 1 : 4.

Why not the others:
- **A:** Equal masses are not equal moles.
- **C:** Same mass → n ∝ 1/M, and V ∝ n: the heavier gas has the smaller volume.
- **D:** V ∝ n = m/M — no squares.

> Same T, P: V ∝ n; same mass: n ∝ 1/M.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Equal MASSES of N₂ and H₂ are at the same temperature and pressure. What is the ratio V(N₂) : V(H₂)?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"14 : 1"},{"key":"b","text":"1 : 1"},{"key":"c","text":"1 : 196"},{"key":"d","text":"1 : 14"}]$j$::jsonb, 'engine:C1.5.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Equal MASSES of N₂ and H₂ are at the same temperature and pressure. What is the ratio V(N₂) : V(H₂)?$j$ and x.options = $j$[{"key":"a","text":"14 : 1"},{"key":"b","text":"1 : 1"},{"key":"c","text":"1 : 196"},{"key":"d","text":"1 : 14"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Same T, P: V ∝ n.
Same m: n ∝ 1/M → V(N₂) : V(H₂) = 2 : 28 = 1 : 14.

Why not the others:
- **A:** Same mass → n ∝ 1/M, and V ∝ n: the heavier gas has the smaller volume.
- **B:** Equal masses are not equal moles.
- **C:** V ∝ n = m/M — no squares.

> Same T, P: V ∝ n; same mass: n ∝ 1/M.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Equal MASSES of O₂ and CH₄ are at the same temperature and pressure. What is the ratio V(O₂) : V(CH₄)?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"1 : 1"},{"key":"b","text":"2 : 1"},{"key":"c","text":"1 : 4"},{"key":"d","text":"1 : 2"}]$j$::jsonb, 'engine:C1.5.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Equal MASSES of O₂ and CH₄ are at the same temperature and pressure. What is the ratio V(O₂) : V(CH₄)?$j$ and x.options = $j$[{"key":"a","text":"1 : 1"},{"key":"b","text":"2 : 1"},{"key":"c","text":"1 : 4"},{"key":"d","text":"1 : 2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Same T, P: V ∝ n.
Same m: n ∝ 1/M → V(O₂) : V(CH₄) = 16 : 32 = 1 : 2.

Why not the others:
- **A:** Equal masses are not equal moles.
- **B:** Same mass → n ∝ 1/M, and V ∝ n: the heavier gas has the smaller volume.
- **C:** V ∝ n = m/M — no squares.

> Same T, P: V ∝ n; same mass: n ∝ 1/M.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Equal MASSES of CO₂ and CH₄ are at the same temperature and pressure. What is the ratio V(CO₂) : V(CH₄)?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"1 : 1"},{"key":"b","text":"16 : 121"},{"key":"c","text":"4 : 11"},{"key":"d","text":"11 : 4"}]$j$::jsonb, 'engine:C1.5.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Equal MASSES of CO₂ and CH₄ are at the same temperature and pressure. What is the ratio V(CO₂) : V(CH₄)?$j$ and x.options = $j$[{"key":"a","text":"1 : 1"},{"key":"b","text":"16 : 121"},{"key":"c","text":"4 : 11"},{"key":"d","text":"11 : 4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Same T, P: V ∝ n.
Same m: n ∝ 1/M → V(CO₂) : V(CH₄) = 16 : 44 = 4 : 11.

Why not the others:
- **A:** Equal masses are not equal moles.
- **B:** V ∝ n = m/M — no squares.
- **D:** Same mass → n ∝ 1/M, and V ∝ n: the heavier gas has the smaller volume.

> Same T, P: V ∝ n; same mass: n ∝ 1/M.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about sulfur and nitrogen compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cu reacts with concentrated H₂SO₄ when heated, giving SO₂."},{"key":"b","text":"NO is stable in air."},{"key":"c","text":"Concentrated H₂SO₄ turns sugar black (dehydration)."},{"key":"d","text":"SO₂ makes magenta (fuchsine) solution colourless; heating brings the colour back."}]$j$::jsonb, 'engine:C2.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about sulfur and nitrogen compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Cu reacts with concentrated H₂SO₄ when heated, giving SO₂."},{"key":"b","text":"NO is stable in air."},{"key":"c","text":"Concentrated H₂SO₄ turns sugar black (dehydration)."},{"key":"d","text":"SO₂ makes magenta (fuchsine) solution colourless; heating brings the colour back."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: 2NO + O₂ → 2NO₂ at once.

Why not the others:
- **A:** True: Cu + 2H₂SO₄ → CuSO₄ + SO₂ + 2H₂O.
- **C:** True: Removes H and O as water.
- **D:** True: SO₂ bleaching is reversible.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about sulfur and nitrogen compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Concentrated H₂SO₄ can dry H₂S."},{"key":"b","text":"NO is stable in air."},{"key":"c","text":"Cold concentrated HNO₃ passivates iron and aluminium."},{"key":"d","text":"Cu reacts with dilute HNO₃ to give H₂."}]$j$::jsonb, 'engine:C2.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about sulfur and nitrogen compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Concentrated H₂SO₄ can dry H₂S."},{"key":"b","text":"NO is stable in air."},{"key":"c","text":"Cold concentrated HNO₃ passivates iron and aluminium."},{"key":"d","text":"Cu reacts with dilute HNO₃ to give H₂."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: A thin oxide layer forms.

Why not the others:
- **A:** False: It oxidises H₂S.
- **B:** False: 2NO + O₂ → 2NO₂ at once.
- **D:** False: It gives NO, not H₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about sulfur and nitrogen compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Concentrated H₂SO₄ turns sugar black (dehydration)."},{"key":"b","text":"SO₂ bleaching is permanent, like HClO."},{"key":"c","text":"Concentrated H₂SO₄ can dry H₂S."},{"key":"d","text":"NO is stable in air."}]$j$::jsonb, 'engine:C2.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about sulfur and nitrogen compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Concentrated H₂SO₄ turns sugar black (dehydration)."},{"key":"b","text":"SO₂ bleaching is permanent, like HClO."},{"key":"c","text":"Concentrated H₂SO₄ can dry H₂S."},{"key":"d","text":"NO is stable in air."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Removes H and O as water.

Why not the others:
- **B:** False: SO₂ bleaching reverses on heating.
- **C:** False: It oxidises H₂S.
- **D:** False: 2NO + O₂ → 2NO₂ at once.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about sulfur and nitrogen compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"SO₂ bleaching is permanent, like HClO."},{"key":"b","text":"Concentrated H₂SO₄ turns sugar black (dehydration)."},{"key":"c","text":"SO₂ makes magenta (fuchsine) solution colourless; heating brings the colour back."},{"key":"d","text":"Cu reacts with concentrated H₂SO₄ when heated, giving SO₂."}]$j$::jsonb, 'engine:C2.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about sulfur and nitrogen compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"SO₂ bleaching is permanent, like HClO."},{"key":"b","text":"Concentrated H₂SO₄ turns sugar black (dehydration)."},{"key":"c","text":"SO₂ makes magenta (fuchsine) solution colourless; heating brings the colour back."},{"key":"d","text":"Cu reacts with concentrated H₂SO₄ when heated, giving SO₂."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: SO₂ bleaching reverses on heating.

Why not the others:
- **B:** True: Removes H and O as water.
- **C:** True: SO₂ bleaching is reversible.
- **D:** True: Cu + 2H₂SO₄ → CuSO₄ + SO₂ + 2H₂O.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about sulfur and nitrogen compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"SO₂ makes magenta (fuchsine) solution colourless; heating brings the colour back."},{"key":"b","text":"Cu reacts with dilute HNO₃ to give H₂."},{"key":"c","text":"Cu reacts with concentrated H₂SO₄ when heated, giving SO₂."},{"key":"d","text":"NO₂ is a red-brown gas; NO is colourless."}]$j$::jsonb, 'engine:C2.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about sulfur and nitrogen compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"SO₂ makes magenta (fuchsine) solution colourless; heating brings the colour back."},{"key":"b","text":"Cu reacts with dilute HNO₃ to give H₂."},{"key":"c","text":"Cu reacts with concentrated H₂SO₄ when heated, giving SO₂."},{"key":"d","text":"NO₂ is a red-brown gas; NO is colourless."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: It gives NO, not H₂.

Why not the others:
- **A:** True: SO₂ bleaching is reversible.
- **C:** True: Cu + 2H₂SO₄ → CuSO₄ + SO₂ + 2H₂O.
- **D:** True: Physical properties.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about sulfur and nitrogen compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cu reacts with concentrated H₂SO₄ when heated, giving SO₂."},{"key":"b","text":"Cu reacts with dilute HNO₃ to give H₂."},{"key":"c","text":"Concentrated H₂SO₄ can dry H₂S."},{"key":"d","text":"SO₂ bleaching is permanent, like HClO."}]$j$::jsonb, 'engine:C2.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about sulfur and nitrogen compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Cu reacts with concentrated H₂SO₄ when heated, giving SO₂."},{"key":"b","text":"Cu reacts with dilute HNO₃ to give H₂."},{"key":"c","text":"Concentrated H₂SO₄ can dry H₂S."},{"key":"d","text":"SO₂ bleaching is permanent, like HClO."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Cu + 2H₂SO₄ → CuSO₄ + SO₂ + 2H₂O.

Why not the others:
- **B:** False: It gives NO, not H₂.
- **C:** False: It oxidises H₂S.
- **D:** False: SO₂ bleaching reverses on heating.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about sulfur and nitrogen compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cu reacts with concentrated H₂SO₄ when heated, giving SO₂."},{"key":"b","text":"Cold concentrated HNO₃ passivates iron and aluminium."},{"key":"c","text":"SO₂ makes magenta (fuchsine) solution colourless; heating brings the colour back."},{"key":"d","text":"SO₂ bleaching is permanent, like HClO."}]$j$::jsonb, 'engine:C2.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about sulfur and nitrogen compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Cu reacts with concentrated H₂SO₄ when heated, giving SO₂."},{"key":"b","text":"Cold concentrated HNO₃ passivates iron and aluminium."},{"key":"c","text":"SO₂ makes magenta (fuchsine) solution colourless; heating brings the colour back."},{"key":"d","text":"SO₂ bleaching is permanent, like HClO."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: SO₂ bleaching reverses on heating.

Why not the others:
- **A:** True: Cu + 2H₂SO₄ → CuSO₄ + SO₂ + 2H₂O.
- **B:** True: A thin oxide layer forms.
- **C:** True: SO₂ bleaching is reversible.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about sulfur and nitrogen compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"SO₂ makes magenta (fuchsine) solution colourless; heating brings the colour back."},{"key":"b","text":"NO₂ is a red-brown gas; NO is colourless."},{"key":"c","text":"Cu reacts with concentrated H₂SO₄ when heated, giving SO₂."},{"key":"d","text":"SO₂ bleaching is permanent, like HClO."}]$j$::jsonb, 'engine:C2.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about sulfur and nitrogen compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"SO₂ makes magenta (fuchsine) solution colourless; heating brings the colour back."},{"key":"b","text":"NO₂ is a red-brown gas; NO is colourless."},{"key":"c","text":"Cu reacts with concentrated H₂SO₄ when heated, giving SO₂."},{"key":"d","text":"SO₂ bleaching is permanent, like HClO."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: SO₂ bleaching reverses on heating.

Why not the others:
- **A:** True: SO₂ bleaching is reversible.
- **B:** True: Physical properties.
- **C:** True: Cu + 2H₂SO₄ → CuSO₄ + SO₂ + 2H₂O.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about sulfur and nitrogen compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Concentrated H₂SO₄ turns sugar black (dehydration)."},{"key":"b","text":"Cold concentrated HNO₃ passivates iron and aluminium."},{"key":"c","text":"NO is stable in air."},{"key":"d","text":"SO₂ makes magenta (fuchsine) solution colourless; heating brings the colour back."}]$j$::jsonb, 'engine:C2.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about sulfur and nitrogen compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Concentrated H₂SO₄ turns sugar black (dehydration)."},{"key":"b","text":"Cold concentrated HNO₃ passivates iron and aluminium."},{"key":"c","text":"NO is stable in air."},{"key":"d","text":"SO₂ makes magenta (fuchsine) solution colourless; heating brings the colour back."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: 2NO + O₂ → 2NO₂ at once.

Why not the others:
- **A:** True: Removes H and O as water.
- **B:** True: A thin oxide layer forms.
- **D:** True: SO₂ bleaching is reversible.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about sulfur and nitrogen compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"SO₂ makes magenta (fuchsine) solution colourless; heating brings the colour back."},{"key":"b","text":"Cu reacts with concentrated H₂SO₄ when heated, giving SO₂."},{"key":"c","text":"Cold concentrated HNO₃ passivates iron and aluminium."},{"key":"d","text":"Concentrated H₂SO₄ can dry H₂S."}]$j$::jsonb, 'engine:C2.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about sulfur and nitrogen compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"SO₂ makes magenta (fuchsine) solution colourless; heating brings the colour back."},{"key":"b","text":"Cu reacts with concentrated H₂SO₄ when heated, giving SO₂."},{"key":"c","text":"Cold concentrated HNO₃ passivates iron and aluminium."},{"key":"d","text":"Concentrated H₂SO₄ can dry H₂S."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: It oxidises H₂S.

Why not the others:
- **A:** True: SO₂ bleaching is reversible.
- **B:** True: Cu + 2H₂SO₄ → CuSO₄ + SO₂ + 2H₂O.
- **C:** True: A thin oxide layer forms.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about sulfur and nitrogen compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"SO₂ makes magenta (fuchsine) solution colourless; heating brings the colour back."},{"key":"b","text":"NO is stable in air."},{"key":"c","text":"Cu reacts with concentrated H₂SO₄ when heated, giving SO₂."},{"key":"d","text":"Cold concentrated HNO₃ passivates iron and aluminium."}]$j$::jsonb, 'engine:C2.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about sulfur and nitrogen compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"SO₂ makes magenta (fuchsine) solution colourless; heating brings the colour back."},{"key":"b","text":"NO is stable in air."},{"key":"c","text":"Cu reacts with concentrated H₂SO₄ when heated, giving SO₂."},{"key":"d","text":"Cold concentrated HNO₃ passivates iron and aluminium."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: 2NO + O₂ → 2NO₂ at once.

Why not the others:
- **A:** True: SO₂ bleaching is reversible.
- **C:** True: Cu + 2H₂SO₄ → CuSO₄ + SO₂ + 2H₂O.
- **D:** True: A thin oxide layer forms.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about sulfur and nitrogen compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cold concentrated HNO₃ passivates iron and aluminium."},{"key":"b","text":"Cu reacts with dilute HNO₃ to give H₂."},{"key":"c","text":"NO₂ is a red-brown gas; NO is colourless."},{"key":"d","text":"Concentrated H₂SO₄ turns sugar black (dehydration)."}]$j$::jsonb, 'engine:C2.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about sulfur and nitrogen compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Cold concentrated HNO₃ passivates iron and aluminium."},{"key":"b","text":"Cu reacts with dilute HNO₃ to give H₂."},{"key":"c","text":"NO₂ is a red-brown gas; NO is colourless."},{"key":"d","text":"Concentrated H₂SO₄ turns sugar black (dehydration)."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: It gives NO, not H₂.

Why not the others:
- **A:** True: A thin oxide layer forms.
- **C:** True: Physical properties.
- **D:** True: Removes H and O as water.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about sulfur and nitrogen compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"SO₂ bleaching is permanent, like HClO."},{"key":"b","text":"Cu reacts with concentrated H₂SO₄ when heated, giving SO₂."},{"key":"c","text":"NO is stable in air."},{"key":"d","text":"Cu reacts with dilute HNO₃ to give H₂."}]$j$::jsonb, 'engine:C2.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about sulfur and nitrogen compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"SO₂ bleaching is permanent, like HClO."},{"key":"b","text":"Cu reacts with concentrated H₂SO₄ when heated, giving SO₂."},{"key":"c","text":"NO is stable in air."},{"key":"d","text":"Cu reacts with dilute HNO₃ to give H₂."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Cu + 2H₂SO₄ → CuSO₄ + SO₂ + 2H₂O.

Why not the others:
- **A:** False: SO₂ bleaching reverses on heating.
- **C:** False: 2NO + O₂ → 2NO₂ at once.
- **D:** False: It gives NO, not H₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about sulfur and nitrogen compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cu reacts with concentrated H₂SO₄ when heated, giving SO₂."},{"key":"b","text":"NO is stable in air."},{"key":"c","text":"Concentrated H₂SO₄ can dry H₂S."},{"key":"d","text":"SO₂ bleaching is permanent, like HClO."}]$j$::jsonb, 'engine:C2.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about sulfur and nitrogen compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Cu reacts with concentrated H₂SO₄ when heated, giving SO₂."},{"key":"b","text":"NO is stable in air."},{"key":"c","text":"Concentrated H₂SO₄ can dry H₂S."},{"key":"d","text":"SO₂ bleaching is permanent, like HClO."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Cu + 2H₂SO₄ → CuSO₄ + SO₂ + 2H₂O.

Why not the others:
- **B:** False: 2NO + O₂ → 2NO₂ at once.
- **C:** False: It oxidises H₂S.
- **D:** False: SO₂ bleaching reverses on heating.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about sulfur and nitrogen compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NO₂ is a red-brown gas; NO is colourless."},{"key":"b","text":"Cu reacts with dilute HNO₃ to give H₂."},{"key":"c","text":"Concentrated H₂SO₄ can dry H₂S."},{"key":"d","text":"SO₂ bleaching is permanent, like HClO."}]$j$::jsonb, 'engine:C2.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about sulfur and nitrogen compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"NO₂ is a red-brown gas; NO is colourless."},{"key":"b","text":"Cu reacts with dilute HNO₃ to give H₂."},{"key":"c","text":"Concentrated H₂SO₄ can dry H₂S."},{"key":"d","text":"SO₂ bleaching is permanent, like HClO."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Physical properties.

Why not the others:
- **B:** False: It gives NO, not H₂.
- **C:** False: It oxidises H₂S.
- **D:** False: SO₂ bleaching reverses on heating.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about sulfur and nitrogen compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cold concentrated HNO₃ passivates iron and aluminium."},{"key":"b","text":"Concentrated H₂SO₄ turns sugar black (dehydration)."},{"key":"c","text":"SO₂ bleaching is permanent, like HClO."},{"key":"d","text":"Cu reacts with concentrated H₂SO₄ when heated, giving SO₂."}]$j$::jsonb, 'engine:C2.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about sulfur and nitrogen compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Cold concentrated HNO₃ passivates iron and aluminium."},{"key":"b","text":"Concentrated H₂SO₄ turns sugar black (dehydration)."},{"key":"c","text":"SO₂ bleaching is permanent, like HClO."},{"key":"d","text":"Cu reacts with concentrated H₂SO₄ when heated, giving SO₂."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: SO₂ bleaching reverses on heating.

Why not the others:
- **A:** True: A thin oxide layer forms.
- **B:** True: Removes H and O as water.
- **D:** True: Cu + 2H₂SO₄ → CuSO₄ + SO₂ + 2H₂O.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about sulfur and nitrogen compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"SO₂ bleaching is permanent, like HClO."},{"key":"b","text":"Cold concentrated HNO₃ passivates iron and aluminium."},{"key":"c","text":"NO is stable in air."},{"key":"d","text":"Concentrated H₂SO₄ can dry H₂S."}]$j$::jsonb, 'engine:C2.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about sulfur and nitrogen compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"SO₂ bleaching is permanent, like HClO."},{"key":"b","text":"Cold concentrated HNO₃ passivates iron and aluminium."},{"key":"c","text":"NO is stable in air."},{"key":"d","text":"Concentrated H₂SO₄ can dry H₂S."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: A thin oxide layer forms.

Why not the others:
- **A:** False: SO₂ bleaching reverses on heating.
- **C:** False: 2NO + O₂ → 2NO₂ at once.
- **D:** False: It oxidises H₂S.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about sulfur and nitrogen compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Concentrated H₂SO₄ turns sugar black (dehydration)."},{"key":"b","text":"Cu reacts with concentrated H₂SO₄ when heated, giving SO₂."},{"key":"c","text":"NO₂ is a red-brown gas; NO is colourless."},{"key":"d","text":"Concentrated H₂SO₄ can dry H₂S."}]$j$::jsonb, 'engine:C2.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about sulfur and nitrogen compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Concentrated H₂SO₄ turns sugar black (dehydration)."},{"key":"b","text":"Cu reacts with concentrated H₂SO₄ when heated, giving SO₂."},{"key":"c","text":"NO₂ is a red-brown gas; NO is colourless."},{"key":"d","text":"Concentrated H₂SO₄ can dry H₂S."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: It oxidises H₂S.

Why not the others:
- **A:** True: Removes H and O as water.
- **B:** True: Cu + 2H₂SO₄ → CuSO₄ + SO₂ + 2H₂O.
- **C:** True: Physical properties.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about sulfur and nitrogen compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Concentrated H₂SO₄ turns sugar black (dehydration)."},{"key":"b","text":"SO₂ bleaching is permanent, like HClO."},{"key":"c","text":"Cu reacts with dilute HNO₃ to give H₂."},{"key":"d","text":"NO is stable in air."}]$j$::jsonb, 'engine:C2.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about sulfur and nitrogen compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Concentrated H₂SO₄ turns sugar black (dehydration)."},{"key":"b","text":"SO₂ bleaching is permanent, like HClO."},{"key":"c","text":"Cu reacts with dilute HNO₃ to give H₂."},{"key":"d","text":"NO is stable in air."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Removes H and O as water.

Why not the others:
- **B:** False: SO₂ bleaching reverses on heating.
- **C:** False: It gives NO, not H₂.
- **D:** False: 2NO + O₂ → 2NO₂ at once.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about sulfur and nitrogen compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cu reacts with concentrated H₂SO₄ when heated, giving SO₂."},{"key":"b","text":"Concentrated H₂SO₄ can dry H₂S."},{"key":"c","text":"SO₂ makes magenta (fuchsine) solution colourless; heating brings the colour back."},{"key":"d","text":"NO₂ is a red-brown gas; NO is colourless."}]$j$::jsonb, 'engine:C2.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about sulfur and nitrogen compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Cu reacts with concentrated H₂SO₄ when heated, giving SO₂."},{"key":"b","text":"Concentrated H₂SO₄ can dry H₂S."},{"key":"c","text":"SO₂ makes magenta (fuchsine) solution colourless; heating brings the colour back."},{"key":"d","text":"NO₂ is a red-brown gas; NO is colourless."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: It oxidises H₂S.

Why not the others:
- **A:** True: Cu + 2H₂SO₄ → CuSO₄ + SO₂ + 2H₂O.
- **C:** True: SO₂ bleaching is reversible.
- **D:** True: Physical properties.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about sulfur and nitrogen compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"SO₂ bleaching is permanent, like HClO."},{"key":"b","text":"Cu reacts with dilute HNO₃ to give H₂."},{"key":"c","text":"Concentrated H₂SO₄ can dry H₂S."},{"key":"d","text":"Concentrated H₂SO₄ turns sugar black (dehydration)."}]$j$::jsonb, 'engine:C2.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about sulfur and nitrogen compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"SO₂ bleaching is permanent, like HClO."},{"key":"b","text":"Cu reacts with dilute HNO₃ to give H₂."},{"key":"c","text":"Concentrated H₂SO₄ can dry H₂S."},{"key":"d","text":"Concentrated H₂SO₄ turns sugar black (dehydration)."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Removes H and O as water.

Why not the others:
- **A:** False: SO₂ bleaching reverses on heating.
- **B:** False: It gives NO, not H₂.
- **C:** False: It oxidises H₂S.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about sulfur and nitrogen compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"SO₂ bleaching is permanent, like HClO."},{"key":"b","text":"Cold concentrated HNO₃ passivates iron and aluminium."},{"key":"c","text":"Cu reacts with dilute HNO₃ to give H₂."},{"key":"d","text":"Concentrated H₂SO₄ can dry H₂S."}]$j$::jsonb, 'engine:C2.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about sulfur and nitrogen compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"SO₂ bleaching is permanent, like HClO."},{"key":"b","text":"Cold concentrated HNO₃ passivates iron and aluminium."},{"key":"c","text":"Cu reacts with dilute HNO₃ to give H₂."},{"key":"d","text":"Concentrated H₂SO₄ can dry H₂S."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: A thin oxide layer forms.

Why not the others:
- **A:** False: SO₂ bleaching reverses on heating.
- **C:** False: It gives NO, not H₂.
- **D:** False: It oxidises H₂S.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about sulfur and nitrogen compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NO₂ is a red-brown gas; NO is colourless."},{"key":"b","text":"Cu reacts with dilute HNO₃ to give H₂."},{"key":"c","text":"Concentrated H₂SO₄ can dry H₂S."},{"key":"d","text":"NO is stable in air."}]$j$::jsonb, 'engine:C2.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about sulfur and nitrogen compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"NO₂ is a red-brown gas; NO is colourless."},{"key":"b","text":"Cu reacts with dilute HNO₃ to give H₂."},{"key":"c","text":"Concentrated H₂SO₄ can dry H₂S."},{"key":"d","text":"NO is stable in air."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Physical properties.

Why not the others:
- **B:** False: It gives NO, not H₂.
- **C:** False: It oxidises H₂S.
- **D:** False: 2NO + O₂ → 2NO₂ at once.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about sulfur and nitrogen compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cu reacts with concentrated H₂SO₄ when heated, giving SO₂."},{"key":"b","text":"Cu reacts with dilute HNO₃ to give H₂."},{"key":"c","text":"Cold concentrated HNO₃ passivates iron and aluminium."},{"key":"d","text":"SO₂ makes magenta (fuchsine) solution colourless; heating brings the colour back."}]$j$::jsonb, 'engine:C2.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about sulfur and nitrogen compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Cu reacts with concentrated H₂SO₄ when heated, giving SO₂."},{"key":"b","text":"Cu reacts with dilute HNO₃ to give H₂."},{"key":"c","text":"Cold concentrated HNO₃ passivates iron and aluminium."},{"key":"d","text":"SO₂ makes magenta (fuchsine) solution colourless; heating brings the colour back."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: It gives NO, not H₂.

Why not the others:
- **A:** True: Cu + 2H₂SO₄ → CuSO₄ + SO₂ + 2H₂O.
- **C:** True: A thin oxide layer forms.
- **D:** True: SO₂ bleaching is reversible.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about sulfur and nitrogen compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NO is stable in air."},{"key":"b","text":"SO₂ bleaching is permanent, like HClO."},{"key":"c","text":"NO₂ is a red-brown gas; NO is colourless."},{"key":"d","text":"Cu reacts with dilute HNO₃ to give H₂."}]$j$::jsonb, 'engine:C2.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about sulfur and nitrogen compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"NO is stable in air."},{"key":"b","text":"SO₂ bleaching is permanent, like HClO."},{"key":"c","text":"NO₂ is a red-brown gas; NO is colourless."},{"key":"d","text":"Cu reacts with dilute HNO₃ to give H₂."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Physical properties.

Why not the others:
- **A:** False: 2NO + O₂ → 2NO₂ at once.
- **B:** False: SO₂ bleaching reverses on heating.
- **D:** False: It gives NO, not H₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about sulfur and nitrogen compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NO is stable in air."},{"key":"b","text":"Concentrated H₂SO₄ can dry H₂S."},{"key":"c","text":"Cu reacts with dilute HNO₃ to give H₂."},{"key":"d","text":"SO₂ makes magenta (fuchsine) solution colourless; heating brings the colour back."}]$j$::jsonb, 'engine:C2.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about sulfur and nitrogen compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"NO is stable in air."},{"key":"b","text":"Concentrated H₂SO₄ can dry H₂S."},{"key":"c","text":"Cu reacts with dilute HNO₃ to give H₂."},{"key":"d","text":"SO₂ makes magenta (fuchsine) solution colourless; heating brings the colour back."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: SO₂ bleaching is reversible.

Why not the others:
- **A:** False: 2NO + O₂ → 2NO₂ at once.
- **B:** False: It oxidises H₂S.
- **C:** False: It gives NO, not H₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about sulfur and nitrogen compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"SO₂ bleaching is permanent, like HClO."},{"key":"b","text":"NO₂ is a red-brown gas; NO is colourless."},{"key":"c","text":"SO₂ makes magenta (fuchsine) solution colourless; heating brings the colour back."},{"key":"d","text":"Cold concentrated HNO₃ passivates iron and aluminium."}]$j$::jsonb, 'engine:C2.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about sulfur and nitrogen compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"SO₂ bleaching is permanent, like HClO."},{"key":"b","text":"NO₂ is a red-brown gas; NO is colourless."},{"key":"c","text":"SO₂ makes magenta (fuchsine) solution colourless; heating brings the colour back."},{"key":"d","text":"Cold concentrated HNO₃ passivates iron and aluminium."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: SO₂ bleaching reverses on heating.

Why not the others:
- **B:** True: Physical properties.
- **C:** True: SO₂ bleaching is reversible.
- **D:** True: A thin oxide layer forms.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about sulfur and nitrogen compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cu reacts with dilute HNO₃ to give H₂."},{"key":"b","text":"Cu reacts with concentrated H₂SO₄ when heated, giving SO₂."},{"key":"c","text":"NO is stable in air."},{"key":"d","text":"Concentrated H₂SO₄ can dry H₂S."}]$j$::jsonb, 'engine:C2.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about sulfur and nitrogen compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Cu reacts with dilute HNO₃ to give H₂."},{"key":"b","text":"Cu reacts with concentrated H₂SO₄ when heated, giving SO₂."},{"key":"c","text":"NO is stable in air."},{"key":"d","text":"Concentrated H₂SO₄ can dry H₂S."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Cu + 2H₂SO₄ → CuSO₄ + SO₂ + 2H₂O.

Why not the others:
- **A:** False: It gives NO, not H₂.
- **C:** False: 2NO + O₂ → 2NO₂ at once.
- **D:** False: It oxidises H₂S.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about sulfur and nitrogen compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NO₂ is a red-brown gas; NO is colourless."},{"key":"b","text":"Concentrated H₂SO₄ turns sugar black (dehydration)."},{"key":"c","text":"Cold concentrated HNO₃ passivates iron and aluminium."},{"key":"d","text":"NO is stable in air."}]$j$::jsonb, 'engine:C2.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about sulfur and nitrogen compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"NO₂ is a red-brown gas; NO is colourless."},{"key":"b","text":"Concentrated H₂SO₄ turns sugar black (dehydration)."},{"key":"c","text":"Cold concentrated HNO₃ passivates iron and aluminium."},{"key":"d","text":"NO is stable in air."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: 2NO + O₂ → 2NO₂ at once.

Why not the others:
- **A:** True: Physical properties.
- **B:** True: Removes H and O as water.
- **C:** True: A thin oxide layer forms.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about sulfur and nitrogen compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NO₂ is a red-brown gas; NO is colourless."},{"key":"b","text":"Cu reacts with concentrated H₂SO₄ when heated, giving SO₂."},{"key":"c","text":"SO₂ makes magenta (fuchsine) solution colourless; heating brings the colour back."},{"key":"d","text":"NO is stable in air."}]$j$::jsonb, 'engine:C2.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about sulfur and nitrogen compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"NO₂ is a red-brown gas; NO is colourless."},{"key":"b","text":"Cu reacts with concentrated H₂SO₄ when heated, giving SO₂."},{"key":"c","text":"SO₂ makes magenta (fuchsine) solution colourless; heating brings the colour back."},{"key":"d","text":"NO is stable in air."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: 2NO + O₂ → 2NO₂ at once.

Why not the others:
- **A:** True: Physical properties.
- **B:** True: Cu + 2H₂SO₄ → CuSO₄ + SO₂ + 2H₂O.
- **C:** True: SO₂ bleaching is reversible.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which reagent distinguishes Na₂CO₃ solution from NaHCO₃ solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Ca(OH)₂ solution"},{"key":"b","text":"phenolphthalein, by whether it turns pink"},{"key":"c","text":"dilute HCl, by whether gas forms"},{"key":"d","text":"CaCl₂ solution"}]$j$::jsonb, 'engine:C2.1.q003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which reagent distinguishes Na₂CO₃ solution from NaHCO₃ solution?$j$ and x.options = $j$[{"key":"a","text":"Ca(OH)₂ solution"},{"key":"b","text":"phenolphthalein, by whether it turns pink"},{"key":"c","text":"dilute HCl, by whether gas forms"},{"key":"d","text":"CaCl₂ solution"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$CaCl₂ gives CaCO₃ ↓ with Na₂CO₃ only (Ca(HCO₃)₂ is soluble).

Why not the others:
- **A:** Limewater precipitates CaCO₃ with BOTH.
- **B:** Both solutions are basic.
- **C:** Both give CO₂ with HCl.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many structural isomers does C₅H₁₂ have?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"2"},{"key":"c","text":"3"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:C2.2.q004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many structural isomers does C₅H₁₂ have?$j$ and x.options = $j$[{"key":"a","text":"4"},{"key":"b","text":"2"},{"key":"c","text":"3"},{"key":"d","text":"5"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$n-pentane, isopentane, neopentane.

Why not the others:
- **A:** Only pentane, 2-methylbutane, 2,2-dimethylpropane.
- **B:** That is C₄H₁₀.
- **D:** C₆H₁₄ has 5.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Remove acetic acid from ethyl acetate with saturated Na₂CO₃ solution, then separate."},{"key":"b","text":"Separate ethanol from water with a separating funnel."},{"key":"c","text":"Tell glucose using fresh Cu(OH)₂, heated (brick-red precipitate)."},{"key":"d","text":"Tell methane from ethene with bromine water."}]$j$::jsonb, 'engine:C2.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Remove acetic acid from ethyl acetate with saturated Na₂CO₃ solution, then separate."},{"key":"b","text":"Separate ethanol from water with a separating funnel."},{"key":"c","text":"Tell glucose using fresh Cu(OH)₂, heated (brick-red precipitate)."},{"key":"d","text":"Tell methane from ethene with bromine water."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: They mix completely; distil.

Why not the others:
- **A:** True: Acid reacts; ester floats as a separate layer.
- **C:** True: Aldehyde group reduces Cu(II).
- **D:** True: Only ethene decolourises it.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method separates or identifies the organic substances correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Remove acetic acid from ethyl acetate with NaOH solution."},{"key":"b","text":"Separate ethanol from water with a separating funnel."},{"key":"c","text":"Tell glucose using fresh Cu(OH)₂, heated (brick-red precipitate)."},{"key":"d","text":"Tell benzene from hexane with bromine water by addition."}]$j$::jsonb, 'engine:C2.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method separates or identifies the organic substances correctly?$j$ and x.options = $j$[{"key":"a","text":"Remove acetic acid from ethyl acetate with NaOH solution."},{"key":"b","text":"Separate ethanol from water with a separating funnel."},{"key":"c","text":"Tell glucose using fresh Cu(OH)₂, heated (brick-red precipitate)."},{"key":"d","text":"Tell benzene from hexane with bromine water by addition."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Aldehyde group reduces Cu(II).

Why not the others:
- **A:** False: NaOH hydrolyses the ester too.
- **B:** False: They mix completely; distil.
- **D:** False: Neither adds Br₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method separates or identifies the organic substances correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Tell ethanol from acetic acid with Na₂CO₃ solution."},{"key":"b","text":"Separate ethanol from water with a separating funnel."},{"key":"c","text":"Remove acetic acid from ethyl acetate with NaOH solution."},{"key":"d","text":"Tell benzene from hexane with bromine water by addition."}]$j$::jsonb, 'engine:C2.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method separates or identifies the organic substances correctly?$j$ and x.options = $j$[{"key":"a","text":"Tell ethanol from acetic acid with Na₂CO₃ solution."},{"key":"b","text":"Separate ethanol from water with a separating funnel."},{"key":"c","text":"Remove acetic acid from ethyl acetate with NaOH solution."},{"key":"d","text":"Tell benzene from hexane with bromine water by addition."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Only the acid gives CO₂.

Why not the others:
- **B:** False: They mix completely; distil.
- **C:** False: NaOH hydrolyses the ester too.
- **D:** False: Neither adds Br₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method separates or identifies the organic substances correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Remove ethene from methane with acidic KMnO₄ solution."},{"key":"b","text":"Separate ethanol from water with a separating funnel."},{"key":"c","text":"Remove acetic acid from ethyl acetate with NaOH solution."},{"key":"d","text":"Tell methane from ethene with bromine water."}]$j$::jsonb, 'engine:C2.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method separates or identifies the organic substances correctly?$j$ and x.options = $j$[{"key":"a","text":"Remove ethene from methane with acidic KMnO₄ solution."},{"key":"b","text":"Separate ethanol from water with a separating funnel."},{"key":"c","text":"Remove acetic acid from ethyl acetate with NaOH solution."},{"key":"d","text":"Tell methane from ethene with bromine water."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Only ethene decolourises it.

Why not the others:
- **A:** False: Ethene becomes CO₂, a new impurity.
- **B:** False: They mix completely; distil.
- **C:** False: NaOH hydrolyses the ester too.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method separates or identifies the organic substances correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Tell benzene from hexane with bromine water by addition."},{"key":"b","text":"Tell glucose using fresh Cu(OH)₂, heated (brick-red precipitate)."},{"key":"c","text":"Remove acetic acid from ethyl acetate with NaOH solution."},{"key":"d","text":"Remove ethene from methane with acidic KMnO₄ solution."}]$j$::jsonb, 'engine:C2.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method separates or identifies the organic substances correctly?$j$ and x.options = $j$[{"key":"a","text":"Tell benzene from hexane with bromine water by addition."},{"key":"b","text":"Tell glucose using fresh Cu(OH)₂, heated (brick-red precipitate)."},{"key":"c","text":"Remove acetic acid from ethyl acetate with NaOH solution."},{"key":"d","text":"Remove ethene from methane with acidic KMnO₄ solution."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Aldehyde group reduces Cu(II).

Why not the others:
- **A:** False: Neither adds Br₂.
- **C:** False: NaOH hydrolyses the ester too.
- **D:** False: Ethene becomes CO₂, a new impurity.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Tell methane from ethene with bromine water."},{"key":"b","text":"Remove acetic acid from ethyl acetate with saturated Na₂CO₃ solution, then separate."},{"key":"c","text":"Remove ethene from methane with acidic KMnO₄ solution."},{"key":"d","text":"Tell ethanol from acetic acid with Na₂CO₃ solution."}]$j$::jsonb, 'engine:C2.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Tell methane from ethene with bromine water."},{"key":"b","text":"Remove acetic acid from ethyl acetate with saturated Na₂CO₃ solution, then separate."},{"key":"c","text":"Remove ethene from methane with acidic KMnO₄ solution."},{"key":"d","text":"Tell ethanol from acetic acid with Na₂CO₃ solution."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Ethene becomes CO₂, a new impurity.

Why not the others:
- **A:** True: Only ethene decolourises it.
- **B:** True: Acid reacts; ester floats as a separate layer.
- **D:** True: Only the acid gives CO₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method separates or identifies the organic substances correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Separate ethanol from water with a separating funnel."},{"key":"b","text":"Remove ethene from methane with acidic KMnO₄ solution."},{"key":"c","text":"Tell methane from ethene with bromine water."},{"key":"d","text":"Tell benzene from hexane with bromine water by addition."}]$j$::jsonb, 'engine:C2.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method separates or identifies the organic substances correctly?$j$ and x.options = $j$[{"key":"a","text":"Separate ethanol from water with a separating funnel."},{"key":"b","text":"Remove ethene from methane with acidic KMnO₄ solution."},{"key":"c","text":"Tell methane from ethene with bromine water."},{"key":"d","text":"Tell benzene from hexane with bromine water by addition."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Only ethene decolourises it.

Why not the others:
- **A:** False: They mix completely; distil.
- **B:** False: Ethene becomes CO₂, a new impurity.
- **D:** False: Neither adds Br₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method separates or identifies the organic substances correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Remove acetic acid from ethyl acetate with NaOH solution."},{"key":"b","text":"Remove ethene from methane with acidic KMnO₄ solution."},{"key":"c","text":"Tell benzene from hexane with bromine water by addition."},{"key":"d","text":"Tell methane from ethene with bromine water."}]$j$::jsonb, 'engine:C2.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method separates or identifies the organic substances correctly?$j$ and x.options = $j$[{"key":"a","text":"Remove acetic acid from ethyl acetate with NaOH solution."},{"key":"b","text":"Remove ethene from methane with acidic KMnO₄ solution."},{"key":"c","text":"Tell benzene from hexane with bromine water by addition."},{"key":"d","text":"Tell methane from ethene with bromine water."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Only ethene decolourises it.

Why not the others:
- **A:** False: NaOH hydrolyses the ester too.
- **B:** False: Ethene becomes CO₂, a new impurity.
- **C:** False: Neither adds Br₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Remove acetic acid from ethyl acetate with saturated Na₂CO₃ solution, then separate."},{"key":"b","text":"Tell glucose using fresh Cu(OH)₂, heated (brick-red precipitate)."},{"key":"c","text":"Separate ethanol from water with a separating funnel."},{"key":"d","text":"Tell ethanol from acetic acid with Na₂CO₃ solution."}]$j$::jsonb, 'engine:C2.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Remove acetic acid from ethyl acetate with saturated Na₂CO₃ solution, then separate."},{"key":"b","text":"Tell glucose using fresh Cu(OH)₂, heated (brick-red precipitate)."},{"key":"c","text":"Separate ethanol from water with a separating funnel."},{"key":"d","text":"Tell ethanol from acetic acid with Na₂CO₃ solution."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: They mix completely; distil.

Why not the others:
- **A:** True: Acid reacts; ester floats as a separate layer.
- **B:** True: Aldehyde group reduces Cu(II).
- **D:** True: Only the acid gives CO₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Tell glucose using fresh Cu(OH)₂, heated (brick-red precipitate)."},{"key":"b","text":"Remove acetic acid from ethyl acetate with NaOH solution."},{"key":"c","text":"Tell methane from ethene with bromine water."},{"key":"d","text":"Remove acetic acid from ethyl acetate with saturated Na₂CO₃ solution, then separate."}]$j$::jsonb, 'engine:C2.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Tell glucose using fresh Cu(OH)₂, heated (brick-red precipitate)."},{"key":"b","text":"Remove acetic acid from ethyl acetate with NaOH solution."},{"key":"c","text":"Tell methane from ethene with bromine water."},{"key":"d","text":"Remove acetic acid from ethyl acetate with saturated Na₂CO₃ solution, then separate."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: NaOH hydrolyses the ester too.

Why not the others:
- **A:** True: Aldehyde group reduces Cu(II).
- **C:** True: Only ethene decolourises it.
- **D:** True: Acid reacts; ester floats as a separate layer.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Tell glucose using fresh Cu(OH)₂, heated (brick-red precipitate)."},{"key":"b","text":"Tell ethanol from acetic acid with Na₂CO₃ solution."},{"key":"c","text":"Tell benzene from hexane with bromine water by addition."},{"key":"d","text":"Remove acetic acid from ethyl acetate with saturated Na₂CO₃ solution, then separate."}]$j$::jsonb, 'engine:C2.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Tell glucose using fresh Cu(OH)₂, heated (brick-red precipitate)."},{"key":"b","text":"Tell ethanol from acetic acid with Na₂CO₃ solution."},{"key":"c","text":"Tell benzene from hexane with bromine water by addition."},{"key":"d","text":"Remove acetic acid from ethyl acetate with saturated Na₂CO₃ solution, then separate."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Neither adds Br₂.

Why not the others:
- **A:** True: Aldehyde group reduces Cu(II).
- **B:** True: Only the acid gives CO₂.
- **D:** True: Acid reacts; ester floats as a separate layer.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method separates or identifies the organic substances correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Separate ethanol from water with a separating funnel."},{"key":"b","text":"Remove acetic acid from ethyl acetate with NaOH solution."},{"key":"c","text":"Remove ethene from methane with acidic KMnO₄ solution."},{"key":"d","text":"Remove acetic acid from ethyl acetate with saturated Na₂CO₃ solution, then separate."}]$j$::jsonb, 'engine:C2.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method separates or identifies the organic substances correctly?$j$ and x.options = $j$[{"key":"a","text":"Separate ethanol from water with a separating funnel."},{"key":"b","text":"Remove acetic acid from ethyl acetate with NaOH solution."},{"key":"c","text":"Remove ethene from methane with acidic KMnO₄ solution."},{"key":"d","text":"Remove acetic acid from ethyl acetate with saturated Na₂CO₃ solution, then separate."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Acid reacts; ester floats as a separate layer.

Why not the others:
- **A:** False: They mix completely; distil.
- **B:** False: NaOH hydrolyses the ester too.
- **C:** False: Ethene becomes CO₂, a new impurity.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method separates or identifies the organic substances correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Remove acetic acid from ethyl acetate with NaOH solution."},{"key":"b","text":"Tell benzene from hexane with bromine water by addition."},{"key":"c","text":"Remove ethene from methane with acidic KMnO₄ solution."},{"key":"d","text":"Remove acetic acid from ethyl acetate with saturated Na₂CO₃ solution, then separate."}]$j$::jsonb, 'engine:C2.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method separates or identifies the organic substances correctly?$j$ and x.options = $j$[{"key":"a","text":"Remove acetic acid from ethyl acetate with NaOH solution."},{"key":"b","text":"Tell benzene from hexane with bromine water by addition."},{"key":"c","text":"Remove ethene from methane with acidic KMnO₄ solution."},{"key":"d","text":"Remove acetic acid from ethyl acetate with saturated Na₂CO₃ solution, then separate."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Acid reacts; ester floats as a separate layer.

Why not the others:
- **A:** False: NaOH hydrolyses the ester too.
- **B:** False: Neither adds Br₂.
- **C:** False: Ethene becomes CO₂, a new impurity.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method separates or identifies the organic substances correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Remove acetic acid from ethyl acetate with NaOH solution."},{"key":"b","text":"Remove acetic acid from ethyl acetate with saturated Na₂CO₃ solution, then separate."},{"key":"c","text":"Tell benzene from hexane with bromine water by addition."},{"key":"d","text":"Separate ethanol from water with a separating funnel."}]$j$::jsonb, 'engine:C2.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method separates or identifies the organic substances correctly?$j$ and x.options = $j$[{"key":"a","text":"Remove acetic acid from ethyl acetate with NaOH solution."},{"key":"b","text":"Remove acetic acid from ethyl acetate with saturated Na₂CO₃ solution, then separate."},{"key":"c","text":"Tell benzene from hexane with bromine water by addition."},{"key":"d","text":"Separate ethanol from water with a separating funnel."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Acid reacts; ester floats as a separate layer.

Why not the others:
- **A:** False: NaOH hydrolyses the ester too.
- **C:** False: Neither adds Br₂.
- **D:** False: They mix completely; distil.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Tell ethanol from acetic acid with Na₂CO₃ solution."},{"key":"b","text":"Remove acetic acid from ethyl acetate with NaOH solution."},{"key":"c","text":"Remove acetic acid from ethyl acetate with saturated Na₂CO₃ solution, then separate."},{"key":"d","text":"Tell glucose using fresh Cu(OH)₂, heated (brick-red precipitate)."}]$j$::jsonb, 'engine:C2.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Tell ethanol from acetic acid with Na₂CO₃ solution."},{"key":"b","text":"Remove acetic acid from ethyl acetate with NaOH solution."},{"key":"c","text":"Remove acetic acid from ethyl acetate with saturated Na₂CO₃ solution, then separate."},{"key":"d","text":"Tell glucose using fresh Cu(OH)₂, heated (brick-red precipitate)."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: NaOH hydrolyses the ester too.

Why not the others:
- **A:** True: Only the acid gives CO₂.
- **C:** True: Acid reacts; ester floats as a separate layer.
- **D:** True: Aldehyde group reduces Cu(II).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Remove acetic acid from ethyl acetate with saturated Na₂CO₃ solution, then separate."},{"key":"b","text":"Tell benzene from hexane with bromine water by addition."},{"key":"c","text":"Tell ethanol from acetic acid with Na₂CO₃ solution."},{"key":"d","text":"Tell methane from ethene with bromine water."}]$j$::jsonb, 'engine:C2.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Remove acetic acid from ethyl acetate with saturated Na₂CO₃ solution, then separate."},{"key":"b","text":"Tell benzene from hexane with bromine water by addition."},{"key":"c","text":"Tell ethanol from acetic acid with Na₂CO₃ solution."},{"key":"d","text":"Tell methane from ethene with bromine water."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Neither adds Br₂.

Why not the others:
- **A:** True: Acid reacts; ester floats as a separate layer.
- **C:** True: Only the acid gives CO₂.
- **D:** True: Only ethene decolourises it.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method separates or identifies the organic substances correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Remove ethene from methane with acidic KMnO₄ solution."},{"key":"b","text":"Remove acetic acid from ethyl acetate with NaOH solution."},{"key":"c","text":"Separate ethanol from water with a separating funnel."},{"key":"d","text":"Tell glucose using fresh Cu(OH)₂, heated (brick-red precipitate)."}]$j$::jsonb, 'engine:C2.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method separates or identifies the organic substances correctly?$j$ and x.options = $j$[{"key":"a","text":"Remove ethene from methane with acidic KMnO₄ solution."},{"key":"b","text":"Remove acetic acid from ethyl acetate with NaOH solution."},{"key":"c","text":"Separate ethanol from water with a separating funnel."},{"key":"d","text":"Tell glucose using fresh Cu(OH)₂, heated (brick-red precipitate)."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Aldehyde group reduces Cu(II).

Why not the others:
- **A:** False: Ethene becomes CO₂, a new impurity.
- **B:** False: NaOH hydrolyses the ester too.
- **C:** False: They mix completely; distil.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method separates or identifies the organic substances correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Remove acetic acid from ethyl acetate with NaOH solution."},{"key":"b","text":"Tell methane from ethene with bromine water."},{"key":"c","text":"Separate ethanol from water with a separating funnel."},{"key":"d","text":"Tell benzene from hexane with bromine water by addition."}]$j$::jsonb, 'engine:C2.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method separates or identifies the organic substances correctly?$j$ and x.options = $j$[{"key":"a","text":"Remove acetic acid from ethyl acetate with NaOH solution."},{"key":"b","text":"Tell methane from ethene with bromine water."},{"key":"c","text":"Separate ethanol from water with a separating funnel."},{"key":"d","text":"Tell benzene from hexane with bromine water by addition."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Only ethene decolourises it.

Why not the others:
- **A:** False: NaOH hydrolyses the ester too.
- **C:** False: They mix completely; distil.
- **D:** False: Neither adds Br₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method separates or identifies the organic substances correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Separate ethanol from water with a separating funnel."},{"key":"b","text":"Remove acetic acid from ethyl acetate with saturated Na₂CO₃ solution, then separate."},{"key":"c","text":"Tell benzene from hexane with bromine water by addition."},{"key":"d","text":"Remove ethene from methane with acidic KMnO₄ solution."}]$j$::jsonb, 'engine:C2.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method separates or identifies the organic substances correctly?$j$ and x.options = $j$[{"key":"a","text":"Separate ethanol from water with a separating funnel."},{"key":"b","text":"Remove acetic acid from ethyl acetate with saturated Na₂CO₃ solution, then separate."},{"key":"c","text":"Tell benzene from hexane with bromine water by addition."},{"key":"d","text":"Remove ethene from methane with acidic KMnO₄ solution."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Acid reacts; ester floats as a separate layer.

Why not the others:
- **A:** False: They mix completely; distil.
- **C:** False: Neither adds Br₂.
- **D:** False: Ethene becomes CO₂, a new impurity.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Tell glucose using fresh Cu(OH)₂, heated (brick-red precipitate)."},{"key":"b","text":"Tell ethanol from acetic acid with Na₂CO₃ solution."},{"key":"c","text":"Separate ethanol from water with a separating funnel."},{"key":"d","text":"Tell methane from ethene with bromine water."}]$j$::jsonb, 'engine:C2.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Tell glucose using fresh Cu(OH)₂, heated (brick-red precipitate)."},{"key":"b","text":"Tell ethanol from acetic acid with Na₂CO₃ solution."},{"key":"c","text":"Separate ethanol from water with a separating funnel."},{"key":"d","text":"Tell methane from ethene with bromine water."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: They mix completely; distil.

Why not the others:
- **A:** True: Aldehyde group reduces Cu(II).
- **B:** True: Only the acid gives CO₂.
- **D:** True: Only ethene decolourises it.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method separates or identifies the organic substances correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Tell ethanol from acetic acid with Na₂CO₃ solution."},{"key":"b","text":"Separate ethanol from water with a separating funnel."},{"key":"c","text":"Tell benzene from hexane with bromine water by addition."},{"key":"d","text":"Remove ethene from methane with acidic KMnO₄ solution."}]$j$::jsonb, 'engine:C2.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method separates or identifies the organic substances correctly?$j$ and x.options = $j$[{"key":"a","text":"Tell ethanol from acetic acid with Na₂CO₃ solution."},{"key":"b","text":"Separate ethanol from water with a separating funnel."},{"key":"c","text":"Tell benzene from hexane with bromine water by addition."},{"key":"d","text":"Remove ethene from methane with acidic KMnO₄ solution."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Only the acid gives CO₂.

Why not the others:
- **B:** False: They mix completely; distil.
- **C:** False: Neither adds Br₂.
- **D:** False: Ethene becomes CO₂, a new impurity.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method separates or identifies the organic substances correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Tell glucose using fresh Cu(OH)₂, heated (brick-red precipitate)."},{"key":"b","text":"Remove ethene from methane with acidic KMnO₄ solution."},{"key":"c","text":"Tell benzene from hexane with bromine water by addition."},{"key":"d","text":"Separate ethanol from water with a separating funnel."}]$j$::jsonb, 'engine:C2.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method separates or identifies the organic substances correctly?$j$ and x.options = $j$[{"key":"a","text":"Tell glucose using fresh Cu(OH)₂, heated (brick-red precipitate)."},{"key":"b","text":"Remove ethene from methane with acidic KMnO₄ solution."},{"key":"c","text":"Tell benzene from hexane with bromine water by addition."},{"key":"d","text":"Separate ethanol from water with a separating funnel."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Aldehyde group reduces Cu(II).

Why not the others:
- **B:** False: Ethene becomes CO₂, a new impurity.
- **C:** False: Neither adds Br₂.
- **D:** False: They mix completely; distil.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method separates or identifies the organic substances correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Remove acetic acid from ethyl acetate with NaOH solution."},{"key":"b","text":"Tell ethanol from acetic acid with Na₂CO₃ solution."},{"key":"c","text":"Separate ethanol from water with a separating funnel."},{"key":"d","text":"Remove ethene from methane with acidic KMnO₄ solution."}]$j$::jsonb, 'engine:C2.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method separates or identifies the organic substances correctly?$j$ and x.options = $j$[{"key":"a","text":"Remove acetic acid from ethyl acetate with NaOH solution."},{"key":"b","text":"Tell ethanol from acetic acid with Na₂CO₃ solution."},{"key":"c","text":"Separate ethanol from water with a separating funnel."},{"key":"d","text":"Remove ethene from methane with acidic KMnO₄ solution."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Only the acid gives CO₂.

Why not the others:
- **A:** False: NaOH hydrolyses the ester too.
- **C:** False: They mix completely; distil.
- **D:** False: Ethene becomes CO₂, a new impurity.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Tell ethanol from acetic acid with Na₂CO₃ solution."},{"key":"b","text":"Tell glucose using fresh Cu(OH)₂, heated (brick-red precipitate)."},{"key":"c","text":"Remove ethene from methane with acidic KMnO₄ solution."},{"key":"d","text":"Remove acetic acid from ethyl acetate with saturated Na₂CO₃ solution, then separate."}]$j$::jsonb, 'engine:C2.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Tell ethanol from acetic acid with Na₂CO₃ solution."},{"key":"b","text":"Tell glucose using fresh Cu(OH)₂, heated (brick-red precipitate)."},{"key":"c","text":"Remove ethene from methane with acidic KMnO₄ solution."},{"key":"d","text":"Remove acetic acid from ethyl acetate with saturated Na₂CO₃ solution, then separate."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Ethene becomes CO₂, a new impurity.

Why not the others:
- **A:** True: Only the acid gives CO₂.
- **B:** True: Aldehyde group reduces Cu(II).
- **D:** True: Acid reacts; ester floats as a separate layer.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method separates or identifies the organic substances correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Remove acetic acid from ethyl acetate with NaOH solution."},{"key":"b","text":"Tell ethanol from acetic acid with Na₂CO₃ solution."},{"key":"c","text":"Tell benzene from hexane with bromine water by addition."},{"key":"d","text":"Remove ethene from methane with acidic KMnO₄ solution."}]$j$::jsonb, 'engine:C2.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method separates or identifies the organic substances correctly?$j$ and x.options = $j$[{"key":"a","text":"Remove acetic acid from ethyl acetate with NaOH solution."},{"key":"b","text":"Tell ethanol from acetic acid with Na₂CO₃ solution."},{"key":"c","text":"Tell benzene from hexane with bromine water by addition."},{"key":"d","text":"Remove ethene from methane with acidic KMnO₄ solution."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Only the acid gives CO₂.

Why not the others:
- **A:** False: NaOH hydrolyses the ester too.
- **C:** False: Neither adds Br₂.
- **D:** False: Ethene becomes CO₂, a new impurity.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Tell ethanol from acetic acid with Na₂CO₃ solution."},{"key":"b","text":"Tell glucose using fresh Cu(OH)₂, heated (brick-red precipitate)."},{"key":"c","text":"Tell methane from ethene with bromine water."},{"key":"d","text":"Remove acetic acid from ethyl acetate with NaOH solution."}]$j$::jsonb, 'engine:C2.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Tell ethanol from acetic acid with Na₂CO₃ solution."},{"key":"b","text":"Tell glucose using fresh Cu(OH)₂, heated (brick-red precipitate)."},{"key":"c","text":"Tell methane from ethene with bromine water."},{"key":"d","text":"Remove acetic acid from ethyl acetate with NaOH solution."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: NaOH hydrolyses the ester too.

Why not the others:
- **A:** True: Only the acid gives CO₂.
- **B:** True: Aldehyde group reduces Cu(II).
- **C:** True: Only ethene decolourises it.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Tell glucose using fresh Cu(OH)₂, heated (brick-red precipitate)."},{"key":"b","text":"Tell ethanol from acetic acid with Na₂CO₃ solution."},{"key":"c","text":"Tell methane from ethene with bromine water."},{"key":"d","text":"Remove ethene from methane with acidic KMnO₄ solution."}]$j$::jsonb, 'engine:C2.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Tell glucose using fresh Cu(OH)₂, heated (brick-red precipitate)."},{"key":"b","text":"Tell ethanol from acetic acid with Na₂CO₃ solution."},{"key":"c","text":"Tell methane from ethene with bromine water."},{"key":"d","text":"Remove ethene from methane with acidic KMnO₄ solution."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Ethene becomes CO₂, a new impurity.

Why not the others:
- **A:** True: Aldehyde group reduces Cu(II).
- **B:** True: Only the acid gives CO₂.
- **C:** True: Only ethene decolourises it.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Remove acetic acid from ethyl acetate with saturated Na₂CO₃ solution, then separate."},{"key":"b","text":"Remove acetic acid from ethyl acetate with NaOH solution."},{"key":"c","text":"Tell methane from ethene with bromine water."},{"key":"d","text":"Tell ethanol from acetic acid with Na₂CO₃ solution."}]$j$::jsonb, 'engine:C2.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Remove acetic acid from ethyl acetate with saturated Na₂CO₃ solution, then separate."},{"key":"b","text":"Remove acetic acid from ethyl acetate with NaOH solution."},{"key":"c","text":"Tell methane from ethene with bromine water."},{"key":"d","text":"Tell ethanol from acetic acid with Na₂CO₃ solution."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: NaOH hydrolyses the ester too.

Why not the others:
- **A:** True: Acid reacts; ester floats as a separate layer.
- **C:** True: Only ethene decolourises it.
- **D:** True: Only the acid gives CO₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Remove acetic acid from ethyl acetate with saturated Na₂CO₃ solution, then separate."},{"key":"b","text":"Tell glucose using fresh Cu(OH)₂, heated (brick-red precipitate)."},{"key":"c","text":"Tell benzene from hexane with bromine water by addition."},{"key":"d","text":"Tell methane from ethene with bromine water."}]$j$::jsonb, 'engine:C2.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Remove acetic acid from ethyl acetate with saturated Na₂CO₃ solution, then separate."},{"key":"b","text":"Tell glucose using fresh Cu(OH)₂, heated (brick-red precipitate)."},{"key":"c","text":"Tell benzene from hexane with bromine water by addition."},{"key":"d","text":"Tell methane from ethene with bromine water."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Neither adds Br₂.

Why not the others:
- **A:** True: Acid reacts; ester floats as a separate layer.
- **B:** True: Aldehyde group reduces Cu(II).
- **D:** True: Only ethene decolourises it.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Tell methane from ethene with bromine water."},{"key":"b","text":"Tell glucose using fresh Cu(OH)₂, heated (brick-red precipitate)."},{"key":"c","text":"Remove ethene from methane with acidic KMnO₄ solution."},{"key":"d","text":"Remove acetic acid from ethyl acetate with saturated Na₂CO₃ solution, then separate."}]$j$::jsonb, 'engine:C2.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Tell methane from ethene with bromine water."},{"key":"b","text":"Tell glucose using fresh Cu(OH)₂, heated (brick-red precipitate)."},{"key":"c","text":"Remove ethene from methane with acidic KMnO₄ solution."},{"key":"d","text":"Remove acetic acid from ethyl acetate with saturated Na₂CO₃ solution, then separate."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Ethene becomes CO₂, a new impurity.

Why not the others:
- **A:** True: Only ethene decolourises it.
- **B:** True: Aldehyde group reduces Cu(II).
- **D:** True: Acid reacts; ester floats as a separate layer.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In 3Cu + 8HNO₃(dil) → 3Cu(NO₃)₂ + 2NO↑ + 4H₂O, how many moles of HNO₃ act as the oxidising agent when 0.6 mol of Cu reacts?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"1.6 mol"},{"key":"b","text":"1.2 mol"},{"key":"c","text":"0.4 mol"},{"key":"d","text":"0.6 mol"}]$j$::jsonb, 'engine:C2.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In 3Cu + 8HNO₃(dil) → 3Cu(NO₃)₂ + 2NO↑ + 4H₂O, how many moles of HNO₃ act as the oxidising agent when 0.6 mol of Cu reacts?$j$ and x.options = $j$[{"key":"a","text":"1.6 mol"},{"key":"b","text":"1.2 mol"},{"key":"c","text":"0.4 mol"},{"key":"d","text":"0.6 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Cu: 2 e⁻ each; N +5 → +2: 3 e⁻ each.
0.6 mol Cu → 1.2 mol e⁻ → 0.4 mol HNO₃ reduced.

Why not the others:
- **A:** Only the HNO₃ that becomes NO is reduced.
- **B:** 3 Cu : 2 NO.
- **D:** Each Cu gives 2 e⁻; each N gains 3 e⁻.

> Only the part whose oxidation number changes counts as oxidised/reduced.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In 3Cu + 8HNO₃(dil) → 3Cu(NO₃)₂ + 2NO↑ + 4H₂O, how many moles of HNO₃ act as the oxidising agent when 1.5 mol of Cu reacts?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"3 mol"},{"key":"b","text":"1.5 mol"},{"key":"c","text":"1 mol"},{"key":"d","text":"4 mol"}]$j$::jsonb, 'engine:C2.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In 3Cu + 8HNO₃(dil) → 3Cu(NO₃)₂ + 2NO↑ + 4H₂O, how many moles of HNO₃ act as the oxidising agent when 1.5 mol of Cu reacts?$j$ and x.options = $j$[{"key":"a","text":"3 mol"},{"key":"b","text":"1.5 mol"},{"key":"c","text":"1 mol"},{"key":"d","text":"4 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Cu: 2 e⁻ each; N +5 → +2: 3 e⁻ each.
1.5 mol Cu → 3 mol e⁻ → 1 mol HNO₃ reduced.

Why not the others:
- **A:** 3 Cu : 2 NO.
- **B:** Each Cu gives 2 e⁻; each N gains 3 e⁻.
- **D:** Only the HNO₃ that becomes NO is reduced.

> Only the part whose oxidation number changes counts as oxidised/reduced.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In 2KMnO₄ + 16HCl(conc) → 2KCl + 2MnCl₂ + 5Cl₂↑ + 8H₂O, how many moles of HCl are OXIDISED when 1 mol of KMnO₄ reacts?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"5 mol"},{"key":"b","text":"2.5 mol"},{"key":"c","text":"8 mol"},{"key":"d","text":"1 mol"}]$j$::jsonb, 'engine:C2.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In 2KMnO₄ + 16HCl(conc) → 2KCl + 2MnCl₂ + 5Cl₂↑ + 8H₂O, how many moles of HCl are OXIDISED when 1 mol of KMnO₄ reacts?$j$ and x.options = $j$[{"key":"a","text":"5 mol"},{"key":"b","text":"2.5 mol"},{"key":"c","text":"8 mol"},{"key":"d","text":"1 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Mn: +7 → +2, gains 5 e⁻ per KMnO₄.
Each oxidised HCl gives 1 e⁻ → 5 mol HCl oxidised.

Why not the others:
- **B:** That is moles of Cl₂; each Cl₂ needs 2 HCl.
- **C:** Only the HCl that becomes Cl₂ is oxidised (10 of 16).
- **D:** Mn +7 → +2 takes 5 e⁻ per KMnO₄.

> Only the part whose oxidation number changes counts as oxidised/reduced.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In 2KMnO₄ + 16HCl(conc) → 2KCl + 2MnCl₂ + 5Cl₂↑ + 8H₂O, how many moles of HCl are OXIDISED when 0.1 mol of KMnO₄ reacts?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"0.1 mol"},{"key":"b","text":"0.5 mol"},{"key":"c","text":"0.25 mol"},{"key":"d","text":"0.8 mol"}]$j$::jsonb, 'engine:C2.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In 2KMnO₄ + 16HCl(conc) → 2KCl + 2MnCl₂ + 5Cl₂↑ + 8H₂O, how many moles of HCl are OXIDISED when 0.1 mol of KMnO₄ reacts?$j$ and x.options = $j$[{"key":"a","text":"0.1 mol"},{"key":"b","text":"0.5 mol"},{"key":"c","text":"0.25 mol"},{"key":"d","text":"0.8 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Mn: +7 → +2, gains 5 e⁻ per KMnO₄.
Each oxidised HCl gives 1 e⁻ → 0.5 mol HCl oxidised.

Why not the others:
- **A:** Mn +7 → +2 takes 5 e⁻ per KMnO₄.
- **C:** That is moles of Cl₂; each Cl₂ needs 2 HCl.
- **D:** Only the HCl that becomes Cl₂ is oxidised (10 of 16).

> Only the part whose oxidation number changes counts as oxidised/reduced.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In 3Cu + 8HNO₃(dil) → 3Cu(NO₃)₂ + 2NO↑ + 4H₂O, how many moles of HNO₃ act as the oxidising agent when 0.3 mol of Cu reacts?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"0.6 mol"},{"key":"b","text":"0.2 mol"},{"key":"c","text":"0.3 mol"},{"key":"d","text":"0.8 mol"}]$j$::jsonb, 'engine:C2.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In 3Cu + 8HNO₃(dil) → 3Cu(NO₃)₂ + 2NO↑ + 4H₂O, how many moles of HNO₃ act as the oxidising agent when 0.3 mol of Cu reacts?$j$ and x.options = $j$[{"key":"a","text":"0.6 mol"},{"key":"b","text":"0.2 mol"},{"key":"c","text":"0.3 mol"},{"key":"d","text":"0.8 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Cu: 2 e⁻ each; N +5 → +2: 3 e⁻ each.
0.3 mol Cu → 0.6 mol e⁻ → 0.2 mol HNO₃ reduced.

Why not the others:
- **A:** 3 Cu : 2 NO.
- **C:** Each Cu gives 2 e⁻; each N gains 3 e⁻.
- **D:** Only the HNO₃ that becomes NO is reduced.

> Only the part whose oxidation number changes counts as oxidised/reduced.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In 2KMnO₄ + 16HCl(conc) → 2KCl + 2MnCl₂ + 5Cl₂↑ + 8H₂O, how many moles of HCl are OXIDISED when 0.2 mol of KMnO₄ reacts?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"1.6 mol"},{"key":"b","text":"0.2 mol"},{"key":"c","text":"0.5 mol"},{"key":"d","text":"1 mol"}]$j$::jsonb, 'engine:C2.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In 2KMnO₄ + 16HCl(conc) → 2KCl + 2MnCl₂ + 5Cl₂↑ + 8H₂O, how many moles of HCl are OXIDISED when 0.2 mol of KMnO₄ reacts?$j$ and x.options = $j$[{"key":"a","text":"1.6 mol"},{"key":"b","text":"0.2 mol"},{"key":"c","text":"0.5 mol"},{"key":"d","text":"1 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Mn: +7 → +2, gains 5 e⁻ per KMnO₄.
Each oxidised HCl gives 1 e⁻ → 1 mol HCl oxidised.

Why not the others:
- **A:** Only the HCl that becomes Cl₂ is oxidised (10 of 16).
- **B:** Mn +7 → +2 takes 5 e⁻ per KMnO₄.
- **C:** That is moles of Cl₂; each Cl₂ needs 2 HCl.

> Only the part whose oxidation number changes counts as oxidised/reduced.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In 2KMnO₄ + 16HCl(conc) → 2KCl + 2MnCl₂ + 5Cl₂↑ + 8H₂O, how many moles of HCl are OXIDISED when 0.5 mol of KMnO₄ reacts?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"4 mol"},{"key":"b","text":"2.5 mol"},{"key":"c","text":"0.5 mol"},{"key":"d","text":"1.25 mol"}]$j$::jsonb, 'engine:C2.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In 2KMnO₄ + 16HCl(conc) → 2KCl + 2MnCl₂ + 5Cl₂↑ + 8H₂O, how many moles of HCl are OXIDISED when 0.5 mol of KMnO₄ reacts?$j$ and x.options = $j$[{"key":"a","text":"4 mol"},{"key":"b","text":"2.5 mol"},{"key":"c","text":"0.5 mol"},{"key":"d","text":"1.25 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Mn: +7 → +2, gains 5 e⁻ per KMnO₄.
Each oxidised HCl gives 1 e⁻ → 2.5 mol HCl oxidised.

Why not the others:
- **A:** Only the HCl that becomes Cl₂ is oxidised (10 of 16).
- **C:** Mn +7 → +2 takes 5 e⁻ per KMnO₄.
- **D:** That is moles of Cl₂; each Cl₂ needs 2 HCl.

> Only the part whose oxidation number changes counts as oxidised/reduced.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In 3Cu + 8HNO₃(dil) → 3Cu(NO₃)₂ + 2NO↑ + 4H₂O, how many moles of HNO₃ act as the oxidising agent when 3 mol of Cu reacts?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"3 mol"},{"key":"b","text":"8 mol"},{"key":"c","text":"6 mol"},{"key":"d","text":"2 mol"}]$j$::jsonb, 'engine:C2.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In 3Cu + 8HNO₃(dil) → 3Cu(NO₃)₂ + 2NO↑ + 4H₂O, how many moles of HNO₃ act as the oxidising agent when 3 mol of Cu reacts?$j$ and x.options = $j$[{"key":"a","text":"3 mol"},{"key":"b","text":"8 mol"},{"key":"c","text":"6 mol"},{"key":"d","text":"2 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Cu: 2 e⁻ each; N +5 → +2: 3 e⁻ each.
3 mol Cu → 6 mol e⁻ → 2 mol HNO₃ reduced.

Why not the others:
- **A:** Each Cu gives 2 e⁻; each N gains 3 e⁻.
- **B:** Only the HNO₃ that becomes NO is reduced.
- **C:** 3 Cu : 2 NO.

> Only the part whose oxidation number changes counts as oxidised/reduced.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which ionic equation is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Fe³⁺ + Cu → Fe²⁺ + Cu²⁺"},{"key":"b","text":"Na + H₂O → Na⁺ + OH⁻ + H₂↑"},{"key":"c","text":"Ba²⁺ + SO₄²⁻ → BaSO₄↓"},{"key":"d","text":"Cu + 2H⁺ → Cu²⁺ + H₂↑"}]$j$::jsonb, 'engine:C2.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which ionic equation is correct?$j$ and x.options = $j$[{"key":"a","text":"Fe³⁺ + Cu → Fe²⁺ + Cu²⁺"},{"key":"b","text":"Na + H₂O → Na⁺ + OH⁻ + H₂↑"},{"key":"c","text":"Ba²⁺ + SO₄²⁻ → BaSO₄↓"},{"key":"d","text":"Cu + 2H⁺ → Cu²⁺ + H₂↑"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Precipitate.

Why not the others:
- **A:** False: Charge does not balance (3+ vs 4+).
- **B:** False: H not balanced: 2Na + 2H₂O → 2Na⁺ + 2OH⁻ + H₂.
- **D:** False: Cu does not react with dilute non-oxidising acid.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which ionic equation is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cu + 2H⁺ → Cu²⁺ + H₂↑"},{"key":"b","text":"CH₃COOH + OH⁻ → ... written as H⁺ + OH⁻ → H₂O"},{"key":"c","text":"Fe³⁺ + Cu → Fe²⁺ + Cu²⁺"},{"key":"d","text":"Cl₂ + 2OH⁻ → Cl⁻ + ClO⁻ + H₂O"}]$j$::jsonb, 'engine:C2.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which ionic equation is correct?$j$ and x.options = $j$[{"key":"a","text":"Cu + 2H⁺ → Cu²⁺ + H₂↑"},{"key":"b","text":"CH₃COOH + OH⁻ → ... written as H⁺ + OH⁻ → H₂O"},{"key":"c","text":"Fe³⁺ + Cu → Fe²⁺ + Cu²⁺"},{"key":"d","text":"Cl₂ + 2OH⁻ → Cl⁻ + ClO⁻ + H₂O"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Bleach formation.

Why not the others:
- **A:** False: Cu does not react with dilute non-oxidising acid.
- **B:** False: Acetic acid is weak: keep CH₃COOH.
- **C:** False: Charge does not balance (3+ vs 4+).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which ionic equation is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Na + H₂O → Na⁺ + OH⁻ + H₂↑"},{"key":"b","text":"Fe³⁺ + Cu → Fe²⁺ + Cu²⁺"},{"key":"c","text":"Cl₂ + 2OH⁻ → Cl⁻ + ClO⁻ + H₂O"},{"key":"d","text":"CH₃COOH + OH⁻ → ... written as H⁺ + OH⁻ → H₂O"}]$j$::jsonb, 'engine:C2.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which ionic equation is correct?$j$ and x.options = $j$[{"key":"a","text":"Na + H₂O → Na⁺ + OH⁻ + H₂↑"},{"key":"b","text":"Fe³⁺ + Cu → Fe²⁺ + Cu²⁺"},{"key":"c","text":"Cl₂ + 2OH⁻ → Cl⁻ + ClO⁻ + H₂O"},{"key":"d","text":"CH₃COOH + OH⁻ → ... written as H⁺ + OH⁻ → H₂O"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Bleach formation.

Why not the others:
- **A:** False: H not balanced: 2Na + 2H₂O → 2Na⁺ + 2OH⁻ + H₂.
- **B:** False: Charge does not balance (3+ vs 4+).
- **D:** False: Acetic acid is weak: keep CH₃COOH.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which ionic equation is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Fe³⁺ + Cu → Fe²⁺ + Cu²⁺"},{"key":"b","text":"Fe + Cu²⁺ → Fe²⁺ + Cu"},{"key":"c","text":"CH₃COOH + OH⁻ → ... written as H⁺ + OH⁻ → H₂O"},{"key":"d","text":"Na + H₂O → Na⁺ + OH⁻ + H₂↑"}]$j$::jsonb, 'engine:C2.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which ionic equation is correct?$j$ and x.options = $j$[{"key":"a","text":"Fe³⁺ + Cu → Fe²⁺ + Cu²⁺"},{"key":"b","text":"Fe + Cu²⁺ → Fe²⁺ + Cu"},{"key":"c","text":"CH₃COOH + OH⁻ → ... written as H⁺ + OH⁻ → H₂O"},{"key":"d","text":"Na + H₂O → Na⁺ + OH⁻ + H₂↑"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Displacement; Fe gives Fe²⁺.

Why not the others:
- **A:** False: Charge does not balance (3+ vs 4+).
- **C:** False: Acetic acid is weak: keep CH₃COOH.
- **D:** False: H not balanced: 2Na + 2H₂O → 2Na⁺ + 2OH⁻ + H₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which ionic equation is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cu + 2H⁺ → Cu²⁺ + H₂↑"},{"key":"b","text":"Fe + Cu²⁺ → Fe²⁺ + Cu"},{"key":"c","text":"Al₂O₃ + 2OH⁻ → 2AlO₂⁻ + H₂O"},{"key":"d","text":"Ba²⁺ + SO₄²⁻ → BaSO₄↓"}]$j$::jsonb, 'engine:C2.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which ionic equation is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Cu + 2H⁺ → Cu²⁺ + H₂↑"},{"key":"b","text":"Fe + Cu²⁺ → Fe²⁺ + Cu"},{"key":"c","text":"Al₂O₃ + 2OH⁻ → 2AlO₂⁻ + H₂O"},{"key":"d","text":"Ba²⁺ + SO₄²⁻ → BaSO₄↓"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Cu does not react with dilute non-oxidising acid.

Why not the others:
- **B:** True: Displacement; Fe gives Fe²⁺.
- **C:** True: Amphoteric oxide in base.
- **D:** True: Precipitate.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which ionic equation is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2Fe³⁺ + Cu → 2Fe²⁺ + Cu²⁺"},{"key":"b","text":"CH₃COOH + OH⁻ → ... written as H⁺ + OH⁻ → H₂O"},{"key":"c","text":"Cu + 2H⁺ → Cu²⁺ + H₂↑"},{"key":"d","text":"Fe³⁺ + Cu → Fe²⁺ + Cu²⁺"}]$j$::jsonb, 'engine:C2.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which ionic equation is correct?$j$ and x.options = $j$[{"key":"a","text":"2Fe³⁺ + Cu → 2Fe²⁺ + Cu²⁺"},{"key":"b","text":"CH₃COOH + OH⁻ → ... written as H⁺ + OH⁻ → H₂O"},{"key":"c","text":"Cu + 2H⁺ → Cu²⁺ + H₂↑"},{"key":"d","text":"Fe³⁺ + Cu → Fe²⁺ + Cu²⁺"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Charge 6+ = 6+.

Why not the others:
- **B:** False: Acetic acid is weak: keep CH₃COOH.
- **C:** False: Cu does not react with dilute non-oxidising acid.
- **D:** False: Charge does not balance (3+ vs 4+).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which ionic equation is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2Fe³⁺ + Cu → 2Fe²⁺ + Cu²⁺"},{"key":"b","text":"Al₂O₃ + 2OH⁻ → 2AlO₂⁻ + H₂O"},{"key":"c","text":"Ba²⁺ + SO₄²⁻ → BaSO₄↓"},{"key":"d","text":"CH₃COOH + OH⁻ → ... written as H⁺ + OH⁻ → H₂O"}]$j$::jsonb, 'engine:C2.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which ionic equation is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"2Fe³⁺ + Cu → 2Fe²⁺ + Cu²⁺"},{"key":"b","text":"Al₂O₃ + 2OH⁻ → 2AlO₂⁻ + H₂O"},{"key":"c","text":"Ba²⁺ + SO₄²⁻ → BaSO₄↓"},{"key":"d","text":"CH₃COOH + OH⁻ → ... written as H⁺ + OH⁻ → H₂O"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Acetic acid is weak: keep CH₃COOH.

Why not the others:
- **A:** True: Charge 6+ = 6+.
- **B:** True: Amphoteric oxide in base.
- **C:** True: Precipitate.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which ionic equation is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Ba²⁺ + SO₄²⁻ → BaSO₄↓"},{"key":"b","text":"Fe³⁺ + Cu → Fe²⁺ + Cu²⁺"},{"key":"c","text":"Al₂O₃ + 2OH⁻ → 2AlO₂⁻ + H₂O"},{"key":"d","text":"Cl₂ + 2OH⁻ → Cl⁻ + ClO⁻ + H₂O"}]$j$::jsonb, 'engine:C2.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which ionic equation is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Ba²⁺ + SO₄²⁻ → BaSO₄↓"},{"key":"b","text":"Fe³⁺ + Cu → Fe²⁺ + Cu²⁺"},{"key":"c","text":"Al₂O₃ + 2OH⁻ → 2AlO₂⁻ + H₂O"},{"key":"d","text":"Cl₂ + 2OH⁻ → Cl⁻ + ClO⁻ + H₂O"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Charge does not balance (3+ vs 4+).

Why not the others:
- **A:** True: Precipitate.
- **C:** True: Amphoteric oxide in base.
- **D:** True: Bleach formation.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which ionic equation is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cl₂ + 2OH⁻ → Cl⁻ + ClO⁻ + H₂O"},{"key":"b","text":"Al₂O₃ + 2OH⁻ → 2AlO₂⁻ + H₂O"},{"key":"c","text":"2Fe³⁺ + Cu → 2Fe²⁺ + Cu²⁺"},{"key":"d","text":"CH₃COOH + OH⁻ → ... written as H⁺ + OH⁻ → H₂O"}]$j$::jsonb, 'engine:C2.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which ionic equation is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Cl₂ + 2OH⁻ → Cl⁻ + ClO⁻ + H₂O"},{"key":"b","text":"Al₂O₃ + 2OH⁻ → 2AlO₂⁻ + H₂O"},{"key":"c","text":"2Fe³⁺ + Cu → 2Fe²⁺ + Cu²⁺"},{"key":"d","text":"CH₃COOH + OH⁻ → ... written as H⁺ + OH⁻ → H₂O"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Acetic acid is weak: keep CH₃COOH.

Why not the others:
- **A:** True: Bleach formation.
- **B:** True: Amphoteric oxide in base.
- **C:** True: Charge 6+ = 6+.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which ionic equation is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Na + H₂O → Na⁺ + OH⁻ + H₂↑"},{"key":"b","text":"Fe³⁺ + Cu → Fe²⁺ + Cu²⁺"},{"key":"c","text":"CH₃COOH + OH⁻ → ... written as H⁺ + OH⁻ → H₂O"},{"key":"d","text":"Ba²⁺ + SO₄²⁻ → BaSO₄↓"}]$j$::jsonb, 'engine:C2.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which ionic equation is correct?$j$ and x.options = $j$[{"key":"a","text":"Na + H₂O → Na⁺ + OH⁻ + H₂↑"},{"key":"b","text":"Fe³⁺ + Cu → Fe²⁺ + Cu²⁺"},{"key":"c","text":"CH₃COOH + OH⁻ → ... written as H⁺ + OH⁻ → H₂O"},{"key":"d","text":"Ba²⁺ + SO₄²⁻ → BaSO₄↓"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Precipitate.

Why not the others:
- **A:** False: H not balanced: 2Na + 2H₂O → 2Na⁺ + 2OH⁻ + H₂.
- **B:** False: Charge does not balance (3+ vs 4+).
- **C:** False: Acetic acid is weak: keep CH₃COOH.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which ionic equation is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Fe³⁺ + Cu → Fe²⁺ + Cu²⁺"},{"key":"b","text":"Na + H₂O → Na⁺ + OH⁻ + H₂↑"},{"key":"c","text":"2Fe³⁺ + Cu → 2Fe²⁺ + Cu²⁺"},{"key":"d","text":"Cu + 2H⁺ → Cu²⁺ + H₂↑"}]$j$::jsonb, 'engine:C2.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which ionic equation is correct?$j$ and x.options = $j$[{"key":"a","text":"Fe³⁺ + Cu → Fe²⁺ + Cu²⁺"},{"key":"b","text":"Na + H₂O → Na⁺ + OH⁻ + H₂↑"},{"key":"c","text":"2Fe³⁺ + Cu → 2Fe²⁺ + Cu²⁺"},{"key":"d","text":"Cu + 2H⁺ → Cu²⁺ + H₂↑"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Charge 6+ = 6+.

Why not the others:
- **A:** False: Charge does not balance (3+ vs 4+).
- **B:** False: H not balanced: 2Na + 2H₂O → 2Na⁺ + 2OH⁻ + H₂.
- **D:** False: Cu does not react with dilute non-oxidising acid.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which ionic equation is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Al₂O₃ + 2OH⁻ → 2AlO₂⁻ + H₂O"},{"key":"b","text":"CH₃COOH + OH⁻ → ... written as H⁺ + OH⁻ → H₂O"},{"key":"c","text":"Ba²⁺ + SO₄²⁻ → BaSO₄↓"},{"key":"d","text":"Cl₂ + 2OH⁻ → Cl⁻ + ClO⁻ + H₂O"}]$j$::jsonb, 'engine:C2.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which ionic equation is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Al₂O₃ + 2OH⁻ → 2AlO₂⁻ + H₂O"},{"key":"b","text":"CH₃COOH + OH⁻ → ... written as H⁺ + OH⁻ → H₂O"},{"key":"c","text":"Ba²⁺ + SO₄²⁻ → BaSO₄↓"},{"key":"d","text":"Cl₂ + 2OH⁻ → Cl⁻ + ClO⁻ + H₂O"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Acetic acid is weak: keep CH₃COOH.

Why not the others:
- **A:** True: Amphoteric oxide in base.
- **C:** True: Precipitate.
- **D:** True: Bleach formation.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which ionic equation is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cu + 2H⁺ → Cu²⁺ + H₂↑"},{"key":"b","text":"Fe³⁺ + Cu → Fe²⁺ + Cu²⁺"},{"key":"c","text":"CH₃COOH + OH⁻ → ... written as H⁺ + OH⁻ → H₂O"},{"key":"d","text":"Ba²⁺ + SO₄²⁻ → BaSO₄↓"}]$j$::jsonb, 'engine:C2.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which ionic equation is correct?$j$ and x.options = $j$[{"key":"a","text":"Cu + 2H⁺ → Cu²⁺ + H₂↑"},{"key":"b","text":"Fe³⁺ + Cu → Fe²⁺ + Cu²⁺"},{"key":"c","text":"CH₃COOH + OH⁻ → ... written as H⁺ + OH⁻ → H₂O"},{"key":"d","text":"Ba²⁺ + SO₄²⁻ → BaSO₄↓"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Precipitate.

Why not the others:
- **A:** False: Cu does not react with dilute non-oxidising acid.
- **B:** False: Charge does not balance (3+ vs 4+).
- **C:** False: Acetic acid is weak: keep CH₃COOH.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which ionic equation is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cl₂ + 2OH⁻ → Cl⁻ + ClO⁻ + H₂O"},{"key":"b","text":"2Fe³⁺ + Cu → 2Fe²⁺ + Cu²⁺"},{"key":"c","text":"Al₂O₃ + 2OH⁻ → 2AlO₂⁻ + H₂O"},{"key":"d","text":"Cu + 2H⁺ → Cu²⁺ + H₂↑"}]$j$::jsonb, 'engine:C2.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which ionic equation is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Cl₂ + 2OH⁻ → Cl⁻ + ClO⁻ + H₂O"},{"key":"b","text":"2Fe³⁺ + Cu → 2Fe²⁺ + Cu²⁺"},{"key":"c","text":"Al₂O₃ + 2OH⁻ → 2AlO₂⁻ + H₂O"},{"key":"d","text":"Cu + 2H⁺ → Cu²⁺ + H₂↑"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Cu does not react with dilute non-oxidising acid.

Why not the others:
- **A:** True: Bleach formation.
- **B:** True: Charge 6+ = 6+.
- **C:** True: Amphoteric oxide in base.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which ionic equation is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2Fe³⁺ + Cu → 2Fe²⁺ + Cu²⁺"},{"key":"b","text":"Al₂O₃ + 2OH⁻ → 2AlO₂⁻ + H₂O"},{"key":"c","text":"CH₃COOH + OH⁻ → ... written as H⁺ + OH⁻ → H₂O"},{"key":"d","text":"Fe + Cu²⁺ → Fe²⁺ + Cu"}]$j$::jsonb, 'engine:C2.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which ionic equation is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"2Fe³⁺ + Cu → 2Fe²⁺ + Cu²⁺"},{"key":"b","text":"Al₂O₃ + 2OH⁻ → 2AlO₂⁻ + H₂O"},{"key":"c","text":"CH₃COOH + OH⁻ → ... written as H⁺ + OH⁻ → H₂O"},{"key":"d","text":"Fe + Cu²⁺ → Fe²⁺ + Cu"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Acetic acid is weak: keep CH₃COOH.

Why not the others:
- **A:** True: Charge 6+ = 6+.
- **B:** True: Amphoteric oxide in base.
- **D:** True: Displacement; Fe gives Fe²⁺.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which ionic equation is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Na + H₂O → Na⁺ + OH⁻ + H₂↑"},{"key":"b","text":"Fe³⁺ + Cu → Fe²⁺ + Cu²⁺"},{"key":"c","text":"Cl₂ + 2OH⁻ → Cl⁻ + ClO⁻ + H₂O"},{"key":"d","text":"Cu + 2H⁺ → Cu²⁺ + H₂↑"}]$j$::jsonb, 'engine:C2.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which ionic equation is correct?$j$ and x.options = $j$[{"key":"a","text":"Na + H₂O → Na⁺ + OH⁻ + H₂↑"},{"key":"b","text":"Fe³⁺ + Cu → Fe²⁺ + Cu²⁺"},{"key":"c","text":"Cl₂ + 2OH⁻ → Cl⁻ + ClO⁻ + H₂O"},{"key":"d","text":"Cu + 2H⁺ → Cu²⁺ + H₂↑"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Bleach formation.

Why not the others:
- **A:** False: H not balanced: 2Na + 2H₂O → 2Na⁺ + 2OH⁻ + H₂.
- **B:** False: Charge does not balance (3+ vs 4+).
- **D:** False: Cu does not react with dilute non-oxidising acid.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which ionic equation is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Al₂O₃ + 2OH⁻ → 2AlO₂⁻ + H₂O"},{"key":"b","text":"Fe³⁺ + Cu → Fe²⁺ + Cu²⁺"},{"key":"c","text":"Cu + 2H⁺ → Cu²⁺ + H₂↑"},{"key":"d","text":"CH₃COOH + OH⁻ → ... written as H⁺ + OH⁻ → H₂O"}]$j$::jsonb, 'engine:C2.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which ionic equation is correct?$j$ and x.options = $j$[{"key":"a","text":"Al₂O₃ + 2OH⁻ → 2AlO₂⁻ + H₂O"},{"key":"b","text":"Fe³⁺ + Cu → Fe²⁺ + Cu²⁺"},{"key":"c","text":"Cu + 2H⁺ → Cu²⁺ + H₂↑"},{"key":"d","text":"CH₃COOH + OH⁻ → ... written as H⁺ + OH⁻ → H₂O"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Amphoteric oxide in base.

Why not the others:
- **B:** False: Charge does not balance (3+ vs 4+).
- **C:** False: Cu does not react with dilute non-oxidising acid.
- **D:** False: Acetic acid is weak: keep CH₃COOH.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which ionic equation is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2Fe³⁺ + Cu → 2Fe²⁺ + Cu²⁺"},{"key":"b","text":"Fe + Cu²⁺ → Fe²⁺ + Cu"},{"key":"c","text":"Cu + 2H⁺ → Cu²⁺ + H₂↑"},{"key":"d","text":"Cl₂ + 2OH⁻ → Cl⁻ + ClO⁻ + H₂O"}]$j$::jsonb, 'engine:C2.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which ionic equation is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"2Fe³⁺ + Cu → 2Fe²⁺ + Cu²⁺"},{"key":"b","text":"Fe + Cu²⁺ → Fe²⁺ + Cu"},{"key":"c","text":"Cu + 2H⁺ → Cu²⁺ + H₂↑"},{"key":"d","text":"Cl₂ + 2OH⁻ → Cl⁻ + ClO⁻ + H₂O"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Cu does not react with dilute non-oxidising acid.

Why not the others:
- **A:** True: Charge 6+ = 6+.
- **B:** True: Displacement; Fe gives Fe²⁺.
- **D:** True: Bleach formation.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which ionic equation is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Al₂O₃ + 2OH⁻ → 2AlO₂⁻ + H₂O"},{"key":"b","text":"Na + H₂O → Na⁺ + OH⁻ + H₂↑"},{"key":"c","text":"Fe + Cu²⁺ → Fe²⁺ + Cu"},{"key":"d","text":"Ba²⁺ + SO₄²⁻ → BaSO₄↓"}]$j$::jsonb, 'engine:C2.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which ionic equation is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Al₂O₃ + 2OH⁻ → 2AlO₂⁻ + H₂O"},{"key":"b","text":"Na + H₂O → Na⁺ + OH⁻ + H₂↑"},{"key":"c","text":"Fe + Cu²⁺ → Fe²⁺ + Cu"},{"key":"d","text":"Ba²⁺ + SO₄²⁻ → BaSO₄↓"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: H not balanced: 2Na + 2H₂O → 2Na⁺ + 2OH⁻ + H₂.

Why not the others:
- **A:** True: Amphoteric oxide in base.
- **C:** True: Displacement; Fe gives Fe²⁺.
- **D:** True: Precipitate.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which ionic equation is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cu + 2H⁺ → Cu²⁺ + H₂↑"},{"key":"b","text":"Fe³⁺ + Cu → Fe²⁺ + Cu²⁺"},{"key":"c","text":"Fe + Cu²⁺ → Fe²⁺ + Cu"},{"key":"d","text":"CH₃COOH + OH⁻ → ... written as H⁺ + OH⁻ → H₂O"}]$j$::jsonb, 'engine:C2.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which ionic equation is correct?$j$ and x.options = $j$[{"key":"a","text":"Cu + 2H⁺ → Cu²⁺ + H₂↑"},{"key":"b","text":"Fe³⁺ + Cu → Fe²⁺ + Cu²⁺"},{"key":"c","text":"Fe + Cu²⁺ → Fe²⁺ + Cu"},{"key":"d","text":"CH₃COOH + OH⁻ → ... written as H⁺ + OH⁻ → H₂O"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Displacement; Fe gives Fe²⁺.

Why not the others:
- **A:** False: Cu does not react with dilute non-oxidising acid.
- **B:** False: Charge does not balance (3+ vs 4+).
- **D:** False: Acetic acid is weak: keep CH₃COOH.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which ionic equation is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cl₂ + 2OH⁻ → Cl⁻ + ClO⁻ + H₂O"},{"key":"b","text":"Cu + 2H⁺ → Cu²⁺ + H₂↑"},{"key":"c","text":"Na + H₂O → Na⁺ + OH⁻ + H₂↑"},{"key":"d","text":"CH₃COOH + OH⁻ → ... written as H⁺ + OH⁻ → H₂O"}]$j$::jsonb, 'engine:C2.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which ionic equation is correct?$j$ and x.options = $j$[{"key":"a","text":"Cl₂ + 2OH⁻ → Cl⁻ + ClO⁻ + H₂O"},{"key":"b","text":"Cu + 2H⁺ → Cu²⁺ + H₂↑"},{"key":"c","text":"Na + H₂O → Na⁺ + OH⁻ + H₂↑"},{"key":"d","text":"CH₃COOH + OH⁻ → ... written as H⁺ + OH⁻ → H₂O"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Bleach formation.

Why not the others:
- **B:** False: Cu does not react with dilute non-oxidising acid.
- **C:** False: H not balanced: 2Na + 2H₂O → 2Na⁺ + 2OH⁻ + H₂.
- **D:** False: Acetic acid is weak: keep CH₃COOH.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which ionic equation is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Na + H₂O → Na⁺ + OH⁻ + H₂↑"},{"key":"b","text":"Al₂O₃ + 2OH⁻ → 2AlO₂⁻ + H₂O"},{"key":"c","text":"CH₃COOH + OH⁻ → ... written as H⁺ + OH⁻ → H₂O"},{"key":"d","text":"Cu + 2H⁺ → Cu²⁺ + H₂↑"}]$j$::jsonb, 'engine:C2.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which ionic equation is correct?$j$ and x.options = $j$[{"key":"a","text":"Na + H₂O → Na⁺ + OH⁻ + H₂↑"},{"key":"b","text":"Al₂O₃ + 2OH⁻ → 2AlO₂⁻ + H₂O"},{"key":"c","text":"CH₃COOH + OH⁻ → ... written as H⁺ + OH⁻ → H₂O"},{"key":"d","text":"Cu + 2H⁺ → Cu²⁺ + H₂↑"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Amphoteric oxide in base.

Why not the others:
- **A:** False: H not balanced: 2Na + 2H₂O → 2Na⁺ + 2OH⁻ + H₂.
- **C:** False: Acetic acid is weak: keep CH₃COOH.
- **D:** False: Cu does not react with dilute non-oxidising acid.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which ionic equation is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Na + H₂O → Na⁺ + OH⁻ + H₂↑"},{"key":"b","text":"Fe³⁺ + Cu → Fe²⁺ + Cu²⁺"},{"key":"c","text":"Fe + Cu²⁺ → Fe²⁺ + Cu"},{"key":"d","text":"Cu + 2H⁺ → Cu²⁺ + H₂↑"}]$j$::jsonb, 'engine:C2.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which ionic equation is correct?$j$ and x.options = $j$[{"key":"a","text":"Na + H₂O → Na⁺ + OH⁻ + H₂↑"},{"key":"b","text":"Fe³⁺ + Cu → Fe²⁺ + Cu²⁺"},{"key":"c","text":"Fe + Cu²⁺ → Fe²⁺ + Cu"},{"key":"d","text":"Cu + 2H⁺ → Cu²⁺ + H₂↑"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Displacement; Fe gives Fe²⁺.

Why not the others:
- **A:** False: H not balanced: 2Na + 2H₂O → 2Na⁺ + 2OH⁻ + H₂.
- **B:** False: Charge does not balance (3+ vs 4+).
- **D:** False: Cu does not react with dilute non-oxidising acid.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which ionic equation is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Fe³⁺ + Cu → Fe²⁺ + Cu²⁺"},{"key":"b","text":"Ba²⁺ + SO₄²⁻ → BaSO₄↓"},{"key":"c","text":"Cl₂ + 2OH⁻ → Cl⁻ + ClO⁻ + H₂O"},{"key":"d","text":"2Fe³⁺ + Cu → 2Fe²⁺ + Cu²⁺"}]$j$::jsonb, 'engine:C2.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which ionic equation is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Fe³⁺ + Cu → Fe²⁺ + Cu²⁺"},{"key":"b","text":"Ba²⁺ + SO₄²⁻ → BaSO₄↓"},{"key":"c","text":"Cl₂ + 2OH⁻ → Cl⁻ + ClO⁻ + H₂O"},{"key":"d","text":"2Fe³⁺ + Cu → 2Fe²⁺ + Cu²⁺"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Charge does not balance (3+ vs 4+).

Why not the others:
- **B:** True: Precipitate.
- **C:** True: Bleach formation.
- **D:** True: Charge 6+ = 6+.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which ionic equation is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cl₂ + 2OH⁻ → Cl⁻ + ClO⁻ + H₂O"},{"key":"b","text":"Fe³⁺ + Cu → Fe²⁺ + Cu²⁺"},{"key":"c","text":"Fe + Cu²⁺ → Fe²⁺ + Cu"},{"key":"d","text":"Ba²⁺ + SO₄²⁻ → BaSO₄↓"}]$j$::jsonb, 'engine:C2.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which ionic equation is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Cl₂ + 2OH⁻ → Cl⁻ + ClO⁻ + H₂O"},{"key":"b","text":"Fe³⁺ + Cu → Fe²⁺ + Cu²⁺"},{"key":"c","text":"Fe + Cu²⁺ → Fe²⁺ + Cu"},{"key":"d","text":"Ba²⁺ + SO₄²⁻ → BaSO₄↓"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Charge does not balance (3+ vs 4+).

Why not the others:
- **A:** True: Bleach formation.
- **C:** True: Displacement; Fe gives Fe²⁺.
- **D:** True: Precipitate.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which ionic equation is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Ba²⁺ + SO₄²⁻ → BaSO₄↓"},{"key":"b","text":"2Fe³⁺ + Cu → 2Fe²⁺ + Cu²⁺"},{"key":"c","text":"Cl₂ + 2OH⁻ → Cl⁻ + ClO⁻ + H₂O"},{"key":"d","text":"Cu + 2H⁺ → Cu²⁺ + H₂↑"}]$j$::jsonb, 'engine:C2.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which ionic equation is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Ba²⁺ + SO₄²⁻ → BaSO₄↓"},{"key":"b","text":"2Fe³⁺ + Cu → 2Fe²⁺ + Cu²⁺"},{"key":"c","text":"Cl₂ + 2OH⁻ → Cl⁻ + ClO⁻ + H₂O"},{"key":"d","text":"Cu + 2H⁺ → Cu²⁺ + H₂↑"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Cu does not react with dilute non-oxidising acid.

Why not the others:
- **A:** True: Precipitate.
- **B:** True: Charge 6+ = 6+.
- **C:** True: Bleach formation.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which ionic equation is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Fe³⁺ + Cu → Fe²⁺ + Cu²⁺"},{"key":"b","text":"Na + H₂O → Na⁺ + OH⁻ + H₂↑"},{"key":"c","text":"Cu + 2H⁺ → Cu²⁺ + H₂↑"},{"key":"d","text":"Al₂O₃ + 2OH⁻ → 2AlO₂⁻ + H₂O"}]$j$::jsonb, 'engine:C2.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which ionic equation is correct?$j$ and x.options = $j$[{"key":"a","text":"Fe³⁺ + Cu → Fe²⁺ + Cu²⁺"},{"key":"b","text":"Na + H₂O → Na⁺ + OH⁻ + H₂↑"},{"key":"c","text":"Cu + 2H⁺ → Cu²⁺ + H₂↑"},{"key":"d","text":"Al₂O₃ + 2OH⁻ → 2AlO₂⁻ + H₂O"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Amphoteric oxide in base.

Why not the others:
- **A:** False: Charge does not balance (3+ vs 4+).
- **B:** False: H not balanced: 2Na + 2H₂O → 2Na⁺ + 2OH⁻ + H₂.
- **C:** False: Cu does not react with dilute non-oxidising acid.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which ionic equation is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Fe + Cu²⁺ → Fe²⁺ + Cu"},{"key":"b","text":"Al₂O₃ + 2OH⁻ → 2AlO₂⁻ + H₂O"},{"key":"c","text":"Cl₂ + 2OH⁻ → Cl⁻ + ClO⁻ + H₂O"},{"key":"d","text":"Cu + 2H⁺ → Cu²⁺ + H₂↑"}]$j$::jsonb, 'engine:C2.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which ionic equation is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Fe + Cu²⁺ → Fe²⁺ + Cu"},{"key":"b","text":"Al₂O₃ + 2OH⁻ → 2AlO₂⁻ + H₂O"},{"key":"c","text":"Cl₂ + 2OH⁻ → Cl⁻ + ClO⁻ + H₂O"},{"key":"d","text":"Cu + 2H⁺ → Cu²⁺ + H₂↑"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Cu does not react with dilute non-oxidising acid.

Why not the others:
- **A:** True: Displacement; Fe gives Fe²⁺.
- **B:** True: Amphoteric oxide in base.
- **C:** True: Bleach formation.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which ionic equation is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Fe + Cu²⁺ → Fe²⁺ + Cu"},{"key":"b","text":"Cl₂ + 2OH⁻ → Cl⁻ + ClO⁻ + H₂O"},{"key":"c","text":"Ba²⁺ + SO₄²⁻ → BaSO₄↓"},{"key":"d","text":"Cu + 2H⁺ → Cu²⁺ + H₂↑"}]$j$::jsonb, 'engine:C2.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which ionic equation is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Fe + Cu²⁺ → Fe²⁺ + Cu"},{"key":"b","text":"Cl₂ + 2OH⁻ → Cl⁻ + ClO⁻ + H₂O"},{"key":"c","text":"Ba²⁺ + SO₄²⁻ → BaSO₄↓"},{"key":"d","text":"Cu + 2H⁺ → Cu²⁺ + H₂↑"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Cu does not react with dilute non-oxidising acid.

Why not the others:
- **A:** True: Displacement; Fe gives Fe²⁺.
- **B:** True: Bleach formation.
- **C:** True: Precipitate.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which ionic equation is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cu + 2H⁺ → Cu²⁺ + H₂↑"},{"key":"b","text":"Na + H₂O → Na⁺ + OH⁻ + H₂↑"},{"key":"c","text":"2Fe³⁺ + Cu → 2Fe²⁺ + Cu²⁺"},{"key":"d","text":"CH₃COOH + OH⁻ → ... written as H⁺ + OH⁻ → H₂O"}]$j$::jsonb, 'engine:C2.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which ionic equation is correct?$j$ and x.options = $j$[{"key":"a","text":"Cu + 2H⁺ → Cu²⁺ + H₂↑"},{"key":"b","text":"Na + H₂O → Na⁺ + OH⁻ + H₂↑"},{"key":"c","text":"2Fe³⁺ + Cu → 2Fe²⁺ + Cu²⁺"},{"key":"d","text":"CH₃COOH + OH⁻ → ... written as H⁺ + OH⁻ → H₂O"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Charge 6+ = 6+.

Why not the others:
- **A:** False: Cu does not react with dilute non-oxidising acid.
- **B:** False: H not balanced: 2Na + 2H₂O → 2Na⁺ + 2OH⁻ + H₂.
- **D:** False: Acetic acid is weak: keep CH₃COOH.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many electrons does the ion O²⁻ have?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"12"},{"key":"c","text":"6"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:C3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many electrons does the ion O²⁻ have?$j$ and x.options = $j$[{"key":"a","text":"10"},{"key":"b","text":"12"},{"key":"c","text":"6"},{"key":"d","text":"8"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Electrons = Z − charge = 8 − (−2) = 10.

Why not the others:
- **B:** Charge −2 means −2 electrons lost (negative: gained).
- **C:** A positive ion has LOST electrons.
- **D:** That is the atom; the ion has gained/lost electrons.

> Cation: fewer electrons than protons; anion: more.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many electrons does the ion K⁺ have?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"18"},{"key":"b","text":"17"},{"key":"c","text":"20"},{"key":"d","text":"19"}]$j$::jsonb, 'engine:C3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many electrons does the ion K⁺ have?$j$ and x.options = $j$[{"key":"a","text":"18"},{"key":"b","text":"17"},{"key":"c","text":"20"},{"key":"d","text":"19"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Electrons = Z − charge = 19 − (1) = 18.

Why not the others:
- **B:** Charge 1 means 1 electrons lost (negative: gained).
- **C:** A positive ion has LOST electrons.
- **D:** That is the atom; the ion has gained/lost electrons.

> Cation: fewer electrons than protons; anion: more.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many electrons does the ion Mg²⁺ have?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"8"},{"key":"c","text":"12"},{"key":"d","text":"14"}]$j$::jsonb, 'engine:C3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many electrons does the ion Mg²⁺ have?$j$ and x.options = $j$[{"key":"a","text":"10"},{"key":"b","text":"8"},{"key":"c","text":"12"},{"key":"d","text":"14"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Electrons = Z − charge = 12 − (2) = 10.

Why not the others:
- **B:** Charge 2 means 2 electrons lost (negative: gained).
- **C:** That is the atom; the ion has gained/lost electrons.
- **D:** A positive ion has LOST electrons.

> Cation: fewer electrons than protons; anion: more.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many electrons does the ion Na⁺ have?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"12"},{"key":"b","text":"10"},{"key":"c","text":"9"},{"key":"d","text":"11"}]$j$::jsonb, 'engine:C3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many electrons does the ion Na⁺ have?$j$ and x.options = $j$[{"key":"a","text":"12"},{"key":"b","text":"10"},{"key":"c","text":"9"},{"key":"d","text":"11"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Electrons = Z − charge = 11 − (1) = 10.

Why not the others:
- **A:** A positive ion has LOST electrons.
- **C:** Charge 1 means 1 electrons lost (negative: gained).
- **D:** That is the atom; the ion has gained/lost electrons.

> Cation: fewer electrons than protons; anion: more.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many electrons does the ion Ca²⁺ have?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"18"},{"key":"b","text":"22"},{"key":"c","text":"16"},{"key":"d","text":"20"}]$j$::jsonb, 'engine:C3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many electrons does the ion Ca²⁺ have?$j$ and x.options = $j$[{"key":"a","text":"18"},{"key":"b","text":"22"},{"key":"c","text":"16"},{"key":"d","text":"20"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Electrons = Z − charge = 20 − (2) = 18.

Why not the others:
- **B:** A positive ion has LOST electrons.
- **C:** Charge 2 means 2 electrons lost (negative: gained).
- **D:** That is the atom; the ion has gained/lost electrons.

> Cation: fewer electrons than protons; anion: more.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many electrons does the ion Cl⁻ have?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"17"},{"key":"c","text":"19"},{"key":"d","text":"18"}]$j$::jsonb, 'engine:C3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many electrons does the ion Cl⁻ have?$j$ and x.options = $j$[{"key":"a","text":"16"},{"key":"b","text":"17"},{"key":"c","text":"19"},{"key":"d","text":"18"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Electrons = Z − charge = 17 − (−1) = 18.

Why not the others:
- **A:** A positive ion has LOST electrons.
- **B:** That is the atom; the ion has gained/lost electrons.
- **C:** Charge −1 means −1 electrons lost (negative: gained).

> Cation: fewer electrons than protons; anion: more.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many electrons does the ion F⁻ have?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"11"},{"key":"b","text":"10"},{"key":"c","text":"8"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:C3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many electrons does the ion F⁻ have?$j$ and x.options = $j$[{"key":"a","text":"11"},{"key":"b","text":"10"},{"key":"c","text":"8"},{"key":"d","text":"9"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Electrons = Z − charge = 9 − (−1) = 10.

Why not the others:
- **A:** Charge −1 means −1 electrons lost (negative: gained).
- **C:** A positive ion has LOST electrons.
- **D:** That is the atom; the ion has gained/lost electrons.

> Cation: fewer electrons than protons; anion: more.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many electrons does the ion Al³⁺ have?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"13"},{"key":"c","text":"7"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:C3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many electrons does the ion Al³⁺ have?$j$ and x.options = $j$[{"key":"a","text":"16"},{"key":"b","text":"13"},{"key":"c","text":"7"},{"key":"d","text":"10"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Electrons = Z − charge = 13 − (3) = 10.

Why not the others:
- **A:** A positive ion has LOST electrons.
- **B:** That is the atom; the ion has gained/lost electrons.
- **C:** Charge 3 means 3 electrons lost (negative: gained).

> Cation: fewer electrons than protons; anion: more.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many electrons does the ion S²⁻ have?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"20"},{"key":"b","text":"18"},{"key":"c","text":"14"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:C3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many electrons does the ion S²⁻ have?$j$ and x.options = $j$[{"key":"a","text":"20"},{"key":"b","text":"18"},{"key":"c","text":"14"},{"key":"d","text":"16"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Electrons = Z − charge = 16 − (−2) = 18.

Why not the others:
- **A:** Charge −2 means −2 electrons lost (negative: gained).
- **C:** A positive ion has LOST electrons.
- **D:** That is the atom; the ion has gained/lost electrons.

> Cation: fewer electrons than protons; anion: more.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For the short-period elements below, which comparison is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Atomic radius: Cl > S > P"},{"key":"b","text":"Ion radius: Na⁺ > F⁻"},{"key":"c","text":"Acidity: H₃PO₄ > H₂SO₄"},{"key":"d","text":"Ion radius: O²⁻ > F⁻ > Na⁺ > Mg²⁺"}]$j$::jsonb, 'engine:C3.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For the short-period elements below, which comparison is correct?$j$ and x.options = $j$[{"key":"a","text":"Atomic radius: Cl > S > P"},{"key":"b","text":"Ion radius: Na⁺ > F⁻"},{"key":"c","text":"Acidity: H₃PO₄ > H₂SO₄"},{"key":"d","text":"Ion radius: O²⁻ > F⁻ > Na⁺ > Mg²⁺"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Isoelectronic: more protons, smaller.

Why not the others:
- **A:** False: Radius falls left → right: P > S > Cl.
- **B:** False: Isoelectronic: F⁻ (9 p) larger.
- **C:** False: S is more non-metallic.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Basicity: NaOH > Mg(OH)₂ > Al(OH)₃"},{"key":"b","text":"Atomic radius: Na > Mg > Al"},{"key":"c","text":"Stability: HF > HCl > HBr"},{"key":"d","text":"Acidity: H₃PO₄ > H₂SO₄"}]$j$::jsonb, 'engine:C3.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Basicity: NaOH > Mg(OH)₂ > Al(OH)₃"},{"key":"b","text":"Atomic radius: Na > Mg > Al"},{"key":"c","text":"Stability: HF > HCl > HBr"},{"key":"d","text":"Acidity: H₃PO₄ > H₂SO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: S is more non-metallic.

Why not the others:
- **A:** True: Metallic Na > Mg > Al.
- **B:** True: Same period, radius falls.
- **C:** True: Non-metallic F > Cl > Br.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For the short-period elements below, which comparison is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Ion radius: Na⁺ > F⁻"},{"key":"b","text":"Atomic radius: Cl > S > P"},{"key":"c","text":"Atomic radius: Na > Mg > Al"},{"key":"d","text":"Acidity: H₃PO₄ > H₂SO₄"}]$j$::jsonb, 'engine:C3.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For the short-period elements below, which comparison is correct?$j$ and x.options = $j$[{"key":"a","text":"Ion radius: Na⁺ > F⁻"},{"key":"b","text":"Atomic radius: Cl > S > P"},{"key":"c","text":"Atomic radius: Na > Mg > Al"},{"key":"d","text":"Acidity: H₃PO₄ > H₂SO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Same period, radius falls.

Why not the others:
- **A:** False: Isoelectronic: F⁻ (9 p) larger.
- **B:** False: Radius falls left → right: P > S > Cl.
- **D:** False: S is more non-metallic.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Stability: HF > HCl > HBr"},{"key":"b","text":"Acidity: H₃PO₄ > H₂SO₄"},{"key":"c","text":"Ion radius: O²⁻ > F⁻ > Na⁺ > Mg²⁺"},{"key":"d","text":"Acidity: HClO₄ > H₂SO₄ > H₃PO₄"}]$j$::jsonb, 'engine:C3.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Stability: HF > HCl > HBr"},{"key":"b","text":"Acidity: H₃PO₄ > H₂SO₄"},{"key":"c","text":"Ion radius: O²⁻ > F⁻ > Na⁺ > Mg²⁺"},{"key":"d","text":"Acidity: HClO₄ > H₂SO₄ > H₃PO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: S is more non-metallic.

Why not the others:
- **A:** True: Non-metallic F > Cl > Br.
- **C:** True: Isoelectronic: more protons, smaller.
- **D:** True: Non-metallic character Cl > S > P.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For the short-period elements below, which comparison is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Ion radius: Na⁺ > F⁻"},{"key":"b","text":"Atomic radius: Cl > S > P"},{"key":"c","text":"Acidity: H₃PO₄ > H₂SO₄"},{"key":"d","text":"Basicity: NaOH > Mg(OH)₂ > Al(OH)₃"}]$j$::jsonb, 'engine:C3.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For the short-period elements below, which comparison is correct?$j$ and x.options = $j$[{"key":"a","text":"Ion radius: Na⁺ > F⁻"},{"key":"b","text":"Atomic radius: Cl > S > P"},{"key":"c","text":"Acidity: H₃PO₄ > H₂SO₄"},{"key":"d","text":"Basicity: NaOH > Mg(OH)₂ > Al(OH)₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Metallic Na > Mg > Al.

Why not the others:
- **A:** False: Isoelectronic: F⁻ (9 p) larger.
- **B:** False: Radius falls left → right: P > S > Cl.
- **C:** False: S is more non-metallic.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For the short-period elements below, which comparison is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Acidity: H₃PO₄ > H₂SO₄"},{"key":"b","text":"Metallic character: Al > Mg"},{"key":"c","text":"Stability: HF > HCl > HBr"},{"key":"d","text":"Atomic radius: Cl > S > P"}]$j$::jsonb, 'engine:C3.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For the short-period elements below, which comparison is correct?$j$ and x.options = $j$[{"key":"a","text":"Acidity: H₃PO₄ > H₂SO₄"},{"key":"b","text":"Metallic character: Al > Mg"},{"key":"c","text":"Stability: HF > HCl > HBr"},{"key":"d","text":"Atomic radius: Cl > S > P"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Non-metallic F > Cl > Br.

Why not the others:
- **A:** False: S is more non-metallic.
- **B:** False: Mg is more metallic.
- **D:** False: Radius falls left → right: P > S > Cl.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For the short-period elements below, which comparison is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Metallic character: Al > Mg"},{"key":"b","text":"Atomic radius: Cl > S > P"},{"key":"c","text":"Acidity: HClO₄ > H₂SO₄ > H₃PO₄"},{"key":"d","text":"Acidity: H₃PO₄ > H₂SO₄"}]$j$::jsonb, 'engine:C3.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For the short-period elements below, which comparison is correct?$j$ and x.options = $j$[{"key":"a","text":"Metallic character: Al > Mg"},{"key":"b","text":"Atomic radius: Cl > S > P"},{"key":"c","text":"Acidity: HClO₄ > H₂SO₄ > H₃PO₄"},{"key":"d","text":"Acidity: H₃PO₄ > H₂SO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Non-metallic character Cl > S > P.

Why not the others:
- **A:** False: Mg is more metallic.
- **B:** False: Radius falls left → right: P > S > Cl.
- **D:** False: S is more non-metallic.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For the short-period elements below, which comparison is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Metallic character: Al > Mg"},{"key":"b","text":"Ion radius: Na⁺ > F⁻"},{"key":"c","text":"Atomic radius: Cl > S > P"},{"key":"d","text":"Stability: HF > HCl > HBr"}]$j$::jsonb, 'engine:C3.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For the short-period elements below, which comparison is correct?$j$ and x.options = $j$[{"key":"a","text":"Metallic character: Al > Mg"},{"key":"b","text":"Ion radius: Na⁺ > F⁻"},{"key":"c","text":"Atomic radius: Cl > S > P"},{"key":"d","text":"Stability: HF > HCl > HBr"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Non-metallic F > Cl > Br.

Why not the others:
- **A:** False: Mg is more metallic.
- **B:** False: Isoelectronic: F⁻ (9 p) larger.
- **C:** False: Radius falls left → right: P > S > Cl.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Basicity: NaOH > Mg(OH)₂ > Al(OH)₃"},{"key":"b","text":"Stability: HF > HCl > HBr"},{"key":"c","text":"Ion radius: O²⁻ > F⁻ > Na⁺ > Mg²⁺"},{"key":"d","text":"Atomic radius: Cl > S > P"}]$j$::jsonb, 'engine:C3.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Basicity: NaOH > Mg(OH)₂ > Al(OH)₃"},{"key":"b","text":"Stability: HF > HCl > HBr"},{"key":"c","text":"Ion radius: O²⁻ > F⁻ > Na⁺ > Mg²⁺"},{"key":"d","text":"Atomic radius: Cl > S > P"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Radius falls left → right: P > S > Cl.

Why not the others:
- **A:** True: Metallic Na > Mg > Al.
- **B:** True: Non-metallic F > Cl > Br.
- **C:** True: Isoelectronic: more protons, smaller.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Basicity: NaOH > Mg(OH)₂ > Al(OH)₃"},{"key":"b","text":"Acidity: HClO₄ > H₂SO₄ > H₃PO₄"},{"key":"c","text":"Metallic character: Al > Mg"},{"key":"d","text":"Atomic radius: Na > Mg > Al"}]$j$::jsonb, 'engine:C3.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Basicity: NaOH > Mg(OH)₂ > Al(OH)₃"},{"key":"b","text":"Acidity: HClO₄ > H₂SO₄ > H₃PO₄"},{"key":"c","text":"Metallic character: Al > Mg"},{"key":"d","text":"Atomic radius: Na > Mg > Al"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Mg is more metallic.

Why not the others:
- **A:** True: Metallic Na > Mg > Al.
- **B:** True: Non-metallic character Cl > S > P.
- **D:** True: Same period, radius falls.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For the short-period elements below, which comparison is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Metallic character: Al > Mg"},{"key":"b","text":"Atomic radius: Cl > S > P"},{"key":"c","text":"Ion radius: Na⁺ > F⁻"},{"key":"d","text":"Acidity: HClO₄ > H₂SO₄ > H₃PO₄"}]$j$::jsonb, 'engine:C3.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For the short-period elements below, which comparison is correct?$j$ and x.options = $j$[{"key":"a","text":"Metallic character: Al > Mg"},{"key":"b","text":"Atomic radius: Cl > S > P"},{"key":"c","text":"Ion radius: Na⁺ > F⁻"},{"key":"d","text":"Acidity: HClO₄ > H₂SO₄ > H₃PO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Non-metallic character Cl > S > P.

Why not the others:
- **A:** False: Mg is more metallic.
- **B:** False: Radius falls left → right: P > S > Cl.
- **C:** False: Isoelectronic: F⁻ (9 p) larger.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For the short-period elements below, which comparison is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Atomic radius: Cl > S > P"},{"key":"b","text":"Ion radius: Na⁺ > F⁻"},{"key":"c","text":"Metallic character: Al > Mg"},{"key":"d","text":"Ion radius: O²⁻ > F⁻ > Na⁺ > Mg²⁺"}]$j$::jsonb, 'engine:C3.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For the short-period elements below, which comparison is correct?$j$ and x.options = $j$[{"key":"a","text":"Atomic radius: Cl > S > P"},{"key":"b","text":"Ion radius: Na⁺ > F⁻"},{"key":"c","text":"Metallic character: Al > Mg"},{"key":"d","text":"Ion radius: O²⁻ > F⁻ > Na⁺ > Mg²⁺"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Isoelectronic: more protons, smaller.

Why not the others:
- **A:** False: Radius falls left → right: P > S > Cl.
- **B:** False: Isoelectronic: F⁻ (9 p) larger.
- **C:** False: Mg is more metallic.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Ion radius: Na⁺ > F⁻"},{"key":"b","text":"Acidity: HClO₄ > H₂SO₄ > H₃PO₄"},{"key":"c","text":"Atomic radius: Na > Mg > Al"},{"key":"d","text":"Ion radius: O²⁻ > F⁻ > Na⁺ > Mg²⁺"}]$j$::jsonb, 'engine:C3.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Ion radius: Na⁺ > F⁻"},{"key":"b","text":"Acidity: HClO₄ > H₂SO₄ > H₃PO₄"},{"key":"c","text":"Atomic radius: Na > Mg > Al"},{"key":"d","text":"Ion radius: O²⁻ > F⁻ > Na⁺ > Mg²⁺"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Isoelectronic: F⁻ (9 p) larger.

Why not the others:
- **B:** True: Non-metallic character Cl > S > P.
- **C:** True: Same period, radius falls.
- **D:** True: Isoelectronic: more protons, smaller.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Atomic radius: Na > Mg > Al"},{"key":"b","text":"Acidity: H₃PO₄ > H₂SO₄"},{"key":"c","text":"Basicity: NaOH > Mg(OH)₂ > Al(OH)₃"},{"key":"d","text":"Ion radius: O²⁻ > F⁻ > Na⁺ > Mg²⁺"}]$j$::jsonb, 'engine:C3.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Atomic radius: Na > Mg > Al"},{"key":"b","text":"Acidity: H₃PO₄ > H₂SO₄"},{"key":"c","text":"Basicity: NaOH > Mg(OH)₂ > Al(OH)₃"},{"key":"d","text":"Ion radius: O²⁻ > F⁻ > Na⁺ > Mg²⁺"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: S is more non-metallic.

Why not the others:
- **A:** True: Same period, radius falls.
- **C:** True: Metallic Na > Mg > Al.
- **D:** True: Isoelectronic: more protons, smaller.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Atomic radius: Cl > S > P"},{"key":"b","text":"Stability: HF > HCl > HBr"},{"key":"c","text":"Acidity: HClO₄ > H₂SO₄ > H₃PO₄"},{"key":"d","text":"Basicity: NaOH > Mg(OH)₂ > Al(OH)₃"}]$j$::jsonb, 'engine:C3.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Atomic radius: Cl > S > P"},{"key":"b","text":"Stability: HF > HCl > HBr"},{"key":"c","text":"Acidity: HClO₄ > H₂SO₄ > H₃PO₄"},{"key":"d","text":"Basicity: NaOH > Mg(OH)₂ > Al(OH)₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Radius falls left → right: P > S > Cl.

Why not the others:
- **B:** True: Non-metallic F > Cl > Br.
- **C:** True: Non-metallic character Cl > S > P.
- **D:** True: Metallic Na > Mg > Al.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Atomic radius: Na > Mg > Al"},{"key":"b","text":"Basicity: NaOH > Mg(OH)₂ > Al(OH)₃"},{"key":"c","text":"Ion radius: O²⁻ > F⁻ > Na⁺ > Mg²⁺"},{"key":"d","text":"Ion radius: Na⁺ > F⁻"}]$j$::jsonb, 'engine:C3.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Atomic radius: Na > Mg > Al"},{"key":"b","text":"Basicity: NaOH > Mg(OH)₂ > Al(OH)₃"},{"key":"c","text":"Ion radius: O²⁻ > F⁻ > Na⁺ > Mg²⁺"},{"key":"d","text":"Ion radius: Na⁺ > F⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Isoelectronic: F⁻ (9 p) larger.

Why not the others:
- **A:** True: Same period, radius falls.
- **B:** True: Metallic Na > Mg > Al.
- **C:** True: Isoelectronic: more protons, smaller.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For the short-period elements below, which comparison is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Acidity: H₃PO₄ > H₂SO₄"},{"key":"b","text":"Atomic radius: Cl > S > P"},{"key":"c","text":"Metallic character: Al > Mg"},{"key":"d","text":"Ion radius: O²⁻ > F⁻ > Na⁺ > Mg²⁺"}]$j$::jsonb, 'engine:C3.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For the short-period elements below, which comparison is correct?$j$ and x.options = $j$[{"key":"a","text":"Acidity: H₃PO₄ > H₂SO₄"},{"key":"b","text":"Atomic radius: Cl > S > P"},{"key":"c","text":"Metallic character: Al > Mg"},{"key":"d","text":"Ion radius: O²⁻ > F⁻ > Na⁺ > Mg²⁺"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Isoelectronic: more protons, smaller.

Why not the others:
- **A:** False: S is more non-metallic.
- **B:** False: Radius falls left → right: P > S > Cl.
- **C:** False: Mg is more metallic.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Atomic radius: Na > Mg > Al"},{"key":"b","text":"Ion radius: O²⁻ > F⁻ > Na⁺ > Mg²⁺"},{"key":"c","text":"Stability: HF > HCl > HBr"},{"key":"d","text":"Metallic character: Al > Mg"}]$j$::jsonb, 'engine:C3.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Atomic radius: Na > Mg > Al"},{"key":"b","text":"Ion radius: O²⁻ > F⁻ > Na⁺ > Mg²⁺"},{"key":"c","text":"Stability: HF > HCl > HBr"},{"key":"d","text":"Metallic character: Al > Mg"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Mg is more metallic.

Why not the others:
- **A:** True: Same period, radius falls.
- **B:** True: Isoelectronic: more protons, smaller.
- **C:** True: Non-metallic F > Cl > Br.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For the short-period elements below, which comparison is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Metallic character: Al > Mg"},{"key":"b","text":"Ion radius: Na⁺ > F⁻"},{"key":"c","text":"Acidity: HClO₄ > H₂SO₄ > H₃PO₄"},{"key":"d","text":"Acidity: H₃PO₄ > H₂SO₄"}]$j$::jsonb, 'engine:C3.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For the short-period elements below, which comparison is correct?$j$ and x.options = $j$[{"key":"a","text":"Metallic character: Al > Mg"},{"key":"b","text":"Ion radius: Na⁺ > F⁻"},{"key":"c","text":"Acidity: HClO₄ > H₂SO₄ > H₃PO₄"},{"key":"d","text":"Acidity: H₃PO₄ > H₂SO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Non-metallic character Cl > S > P.

Why not the others:
- **A:** False: Mg is more metallic.
- **B:** False: Isoelectronic: F⁻ (9 p) larger.
- **D:** False: S is more non-metallic.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For the short-period elements below, which comparison is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Atomic radius: Cl > S > P"},{"key":"b","text":"Ion radius: Na⁺ > F⁻"},{"key":"c","text":"Acidity: H₃PO₄ > H₂SO₄"},{"key":"d","text":"Stability: HF > HCl > HBr"}]$j$::jsonb, 'engine:C3.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For the short-period elements below, which comparison is correct?$j$ and x.options = $j$[{"key":"a","text":"Atomic radius: Cl > S > P"},{"key":"b","text":"Ion radius: Na⁺ > F⁻"},{"key":"c","text":"Acidity: H₃PO₄ > H₂SO₄"},{"key":"d","text":"Stability: HF > HCl > HBr"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Non-metallic F > Cl > Br.

Why not the others:
- **A:** False: Radius falls left → right: P > S > Cl.
- **B:** False: Isoelectronic: F⁻ (9 p) larger.
- **C:** False: S is more non-metallic.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For the short-period elements below, which comparison is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Metallic character: Al > Mg"},{"key":"b","text":"Basicity: NaOH > Mg(OH)₂ > Al(OH)₃"},{"key":"c","text":"Acidity: H₃PO₄ > H₂SO₄"},{"key":"d","text":"Atomic radius: Cl > S > P"}]$j$::jsonb, 'engine:C3.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For the short-period elements below, which comparison is correct?$j$ and x.options = $j$[{"key":"a","text":"Metallic character: Al > Mg"},{"key":"b","text":"Basicity: NaOH > Mg(OH)₂ > Al(OH)₃"},{"key":"c","text":"Acidity: H₃PO₄ > H₂SO₄"},{"key":"d","text":"Atomic radius: Cl > S > P"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Metallic Na > Mg > Al.

Why not the others:
- **A:** False: Mg is more metallic.
- **C:** False: S is more non-metallic.
- **D:** False: Radius falls left → right: P > S > Cl.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Atomic radius: Na > Mg > Al"},{"key":"b","text":"Ion radius: O²⁻ > F⁻ > Na⁺ > Mg²⁺"},{"key":"c","text":"Stability: HF > HCl > HBr"},{"key":"d","text":"Ion radius: Na⁺ > F⁻"}]$j$::jsonb, 'engine:C3.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Atomic radius: Na > Mg > Al"},{"key":"b","text":"Ion radius: O²⁻ > F⁻ > Na⁺ > Mg²⁺"},{"key":"c","text":"Stability: HF > HCl > HBr"},{"key":"d","text":"Ion radius: Na⁺ > F⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Isoelectronic: F⁻ (9 p) larger.

Why not the others:
- **A:** True: Same period, radius falls.
- **B:** True: Isoelectronic: more protons, smaller.
- **C:** True: Non-metallic F > Cl > Br.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For the short-period elements below, which comparison is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Atomic radius: Na > Mg > Al"},{"key":"b","text":"Atomic radius: Cl > S > P"},{"key":"c","text":"Ion radius: Na⁺ > F⁻"},{"key":"d","text":"Metallic character: Al > Mg"}]$j$::jsonb, 'engine:C3.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For the short-period elements below, which comparison is correct?$j$ and x.options = $j$[{"key":"a","text":"Atomic radius: Na > Mg > Al"},{"key":"b","text":"Atomic radius: Cl > S > P"},{"key":"c","text":"Ion radius: Na⁺ > F⁻"},{"key":"d","text":"Metallic character: Al > Mg"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Same period, radius falls.

Why not the others:
- **B:** False: Radius falls left → right: P > S > Cl.
- **C:** False: Isoelectronic: F⁻ (9 p) larger.
- **D:** False: Mg is more metallic.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For the short-period elements below, which comparison is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Acidity: H₃PO₄ > H₂SO₄"},{"key":"b","text":"Metallic character: Al > Mg"},{"key":"c","text":"Atomic radius: Na > Mg > Al"},{"key":"d","text":"Ion radius: Na⁺ > F⁻"}]$j$::jsonb, 'engine:C3.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For the short-period elements below, which comparison is correct?$j$ and x.options = $j$[{"key":"a","text":"Acidity: H₃PO₄ > H₂SO₄"},{"key":"b","text":"Metallic character: Al > Mg"},{"key":"c","text":"Atomic radius: Na > Mg > Al"},{"key":"d","text":"Ion radius: Na⁺ > F⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Same period, radius falls.

Why not the others:
- **A:** False: S is more non-metallic.
- **B:** False: Mg is more metallic.
- **D:** False: Isoelectronic: F⁻ (9 p) larger.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Stability: HF > HCl > HBr"},{"key":"b","text":"Acidity: H₃PO₄ > H₂SO₄"},{"key":"c","text":"Ion radius: O²⁻ > F⁻ > Na⁺ > Mg²⁺"},{"key":"d","text":"Basicity: NaOH > Mg(OH)₂ > Al(OH)₃"}]$j$::jsonb, 'engine:C3.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Stability: HF > HCl > HBr"},{"key":"b","text":"Acidity: H₃PO₄ > H₂SO₄"},{"key":"c","text":"Ion radius: O²⁻ > F⁻ > Na⁺ > Mg²⁺"},{"key":"d","text":"Basicity: NaOH > Mg(OH)₂ > Al(OH)₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: S is more non-metallic.

Why not the others:
- **A:** True: Non-metallic F > Cl > Br.
- **C:** True: Isoelectronic: more protons, smaller.
- **D:** True: Metallic Na > Mg > Al.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For the short-period elements below, which comparison is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Ion radius: Na⁺ > F⁻"},{"key":"b","text":"Metallic character: Al > Mg"},{"key":"c","text":"Ion radius: O²⁻ > F⁻ > Na⁺ > Mg²⁺"},{"key":"d","text":"Acidity: H₃PO₄ > H₂SO₄"}]$j$::jsonb, 'engine:C3.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For the short-period elements below, which comparison is correct?$j$ and x.options = $j$[{"key":"a","text":"Ion radius: Na⁺ > F⁻"},{"key":"b","text":"Metallic character: Al > Mg"},{"key":"c","text":"Ion radius: O²⁻ > F⁻ > Na⁺ > Mg²⁺"},{"key":"d","text":"Acidity: H₃PO₄ > H₂SO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Isoelectronic: more protons, smaller.

Why not the others:
- **A:** False: Isoelectronic: F⁻ (9 p) larger.
- **B:** False: Mg is more metallic.
- **D:** False: S is more non-metallic.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Ion radius: O²⁻ > F⁻ > Na⁺ > Mg²⁺"},{"key":"b","text":"Stability: HF > HCl > HBr"},{"key":"c","text":"Metallic character: Al > Mg"},{"key":"d","text":"Basicity: NaOH > Mg(OH)₂ > Al(OH)₃"}]$j$::jsonb, 'engine:C3.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Ion radius: O²⁻ > F⁻ > Na⁺ > Mg²⁺"},{"key":"b","text":"Stability: HF > HCl > HBr"},{"key":"c","text":"Metallic character: Al > Mg"},{"key":"d","text":"Basicity: NaOH > Mg(OH)₂ > Al(OH)₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Mg is more metallic.

Why not the others:
- **A:** True: Isoelectronic: more protons, smaller.
- **B:** True: Non-metallic F > Cl > Br.
- **D:** True: Metallic Na > Mg > Al.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Atomic radius: Na > Mg > Al"},{"key":"b","text":"Ion radius: O²⁻ > F⁻ > Na⁺ > Mg²⁺"},{"key":"c","text":"Metallic character: Al > Mg"},{"key":"d","text":"Acidity: HClO₄ > H₂SO₄ > H₃PO₄"}]$j$::jsonb, 'engine:C3.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Atomic radius: Na > Mg > Al"},{"key":"b","text":"Ion radius: O²⁻ > F⁻ > Na⁺ > Mg²⁺"},{"key":"c","text":"Metallic character: Al > Mg"},{"key":"d","text":"Acidity: HClO₄ > H₂SO₄ > H₃PO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Mg is more metallic.

Why not the others:
- **A:** True: Same period, radius falls.
- **B:** True: Isoelectronic: more protons, smaller.
- **D:** True: Non-metallic character Cl > S > P.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For the short-period elements below, which comparison is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Atomic radius: Cl > S > P"},{"key":"b","text":"Metallic character: Al > Mg"},{"key":"c","text":"Basicity: NaOH > Mg(OH)₂ > Al(OH)₃"},{"key":"d","text":"Ion radius: Na⁺ > F⁻"}]$j$::jsonb, 'engine:C3.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For the short-period elements below, which comparison is correct?$j$ and x.options = $j$[{"key":"a","text":"Atomic radius: Cl > S > P"},{"key":"b","text":"Metallic character: Al > Mg"},{"key":"c","text":"Basicity: NaOH > Mg(OH)₂ > Al(OH)₃"},{"key":"d","text":"Ion radius: Na⁺ > F⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Metallic Na > Mg > Al.

Why not the others:
- **A:** False: Radius falls left → right: P > S > Cl.
- **B:** False: Mg is more metallic.
- **D:** False: Isoelectronic: F⁻ (9 p) larger.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Acidity: HClO₄ > H₂SO₄ > H₃PO₄"},{"key":"b","text":"Atomic radius: Na > Mg > Al"},{"key":"c","text":"Stability: HF > HCl > HBr"},{"key":"d","text":"Metallic character: Al > Mg"}]$j$::jsonb, 'engine:C3.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Acidity: HClO₄ > H₂SO₄ > H₃PO₄"},{"key":"b","text":"Atomic radius: Na > Mg > Al"},{"key":"c","text":"Stability: HF > HCl > HBr"},{"key":"d","text":"Metallic character: Al > Mg"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Mg is more metallic.

Why not the others:
- **A:** True: Non-metallic character Cl > S > P.
- **B:** True: Same period, radius falls.
- **C:** True: Non-metallic F > Cl > Br.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which molecule is non-polar but contains polar bonds?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"N₂"},{"key":"b","text":"H₂O"},{"key":"c","text":"CO₂"},{"key":"d","text":"NH₃"}]$j$::jsonb, 'engine:C3.2.q004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which molecule is non-polar but contains polar bonds?$j$ and x.options = $j$[{"key":"a","text":"N₂"},{"key":"b","text":"H₂O"},{"key":"c","text":"CO₂"},{"key":"d","text":"NH₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Linear CO₂: the two C=O dipoles cancel.

Why not the others:
- **A:** N≡N is a non-polar bond.
- **B:** Bent: polar.
- **D:** Pyramidal: polar.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For 2SO₂ + O₂ ⇌ 2SO₃, v(SO₂) = 0.6 mol/(L·s). What is v(O₂)?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.15 mol/(L·s)"},{"key":"b","text":"1.2 mol/(L·s)"},{"key":"c","text":"0.6 mol/(L·s)"},{"key":"d","text":"0.3 mol/(L·s)"}]$j$::jsonb, 'engine:C3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For 2SO₂ + O₂ ⇌ 2SO₃, v(SO₂) = 0.6 mol/(L·s). What is v(O₂)?$j$ and x.options = $j$[{"key":"a","text":"0.15 mol/(L·s)"},{"key":"b","text":"1.2 mol/(L·s)"},{"key":"c","text":"0.6 mol/(L·s)"},{"key":"d","text":"0.3 mol/(L·s)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v(SO₂) : v(O₂) = 2 : 1.
v(O₂) = 0.3 mol/(L·s).

Why not the others:
- **A:** SO₂ : O₂ = 2 : 1 — halve once.
- **B:** O₂ has the SMALLER coefficient.
- **C:** Ratio 2 : 1.

> Rate ratio = coefficient ratio.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For 2SO₂ + O₂ ⇌ 2SO₃, v(SO₂) = 0.4 mol/(L·s). What is v(O₂)?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.4 mol/(L·s)"},{"key":"b","text":"0.2 mol/(L·s)"},{"key":"c","text":"0.1 mol/(L·s)"},{"key":"d","text":"0.8 mol/(L·s)"}]$j$::jsonb, 'engine:C3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For 2SO₂ + O₂ ⇌ 2SO₃, v(SO₂) = 0.4 mol/(L·s). What is v(O₂)?$j$ and x.options = $j$[{"key":"a","text":"0.4 mol/(L·s)"},{"key":"b","text":"0.2 mol/(L·s)"},{"key":"c","text":"0.1 mol/(L·s)"},{"key":"d","text":"0.8 mol/(L·s)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v(SO₂) : v(O₂) = 2 : 1.
v(O₂) = 0.2 mol/(L·s).

Why not the others:
- **A:** Ratio 2 : 1.
- **C:** SO₂ : O₂ = 2 : 1 — halve once.
- **D:** O₂ has the SMALLER coefficient.

> Rate ratio = coefficient ratio.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For N₂ + 3H₂ ⇌ 2NH₃, v(N₂) = 0.8 mol/(L·min). What is v(NH₃)?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.8 mol/(L·min)"},{"key":"b","text":"0.4 mol/(L·min)"},{"key":"c","text":"1.6 mol/(L·min)"},{"key":"d","text":"2.4 mol/(L·min)"}]$j$::jsonb, 'engine:C3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For N₂ + 3H₂ ⇌ 2NH₃, v(N₂) = 0.8 mol/(L·min). What is v(NH₃)?$j$ and x.options = $j$[{"key":"a","text":"0.8 mol/(L·min)"},{"key":"b","text":"0.4 mol/(L·min)"},{"key":"c","text":"1.6 mol/(L·min)"},{"key":"d","text":"2.4 mol/(L·min)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v(N₂) : v(NH₃) = 1 : 2.
v(NH₃) = 1.6 mol/(L·min).

Why not the others:
- **A:** Rates are in the ratio 1 : 3 : 2.
- **B:** NH₃ coefficient 2 is BIGGER than N₂'s 1.
- **D:** That is v(H₂).

> Rate ratio = coefficient ratio.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For 2SO₂ + O₂ ⇌ 2SO₃, v(SO₂) = 0.2 mol/(L·s). What is v(O₂)?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.1 mol/(L·s)"},{"key":"b","text":"0.2 mol/(L·s)"},{"key":"c","text":"0.4 mol/(L·s)"},{"key":"d","text":"0.05 mol/(L·s)"}]$j$::jsonb, 'engine:C3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For 2SO₂ + O₂ ⇌ 2SO₃, v(SO₂) = 0.2 mol/(L·s). What is v(O₂)?$j$ and x.options = $j$[{"key":"a","text":"0.1 mol/(L·s)"},{"key":"b","text":"0.2 mol/(L·s)"},{"key":"c","text":"0.4 mol/(L·s)"},{"key":"d","text":"0.05 mol/(L·s)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v(SO₂) : v(O₂) = 2 : 1.
v(O₂) = 0.1 mol/(L·s).

Why not the others:
- **B:** Ratio 2 : 1.
- **C:** O₂ has the SMALLER coefficient.
- **D:** SO₂ : O₂ = 2 : 1 — halve once.

> Rate ratio = coefficient ratio.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For 2SO₂ + O₂ ⇌ 2SO₃, v(SO₂) = 0.8 mol/(L·s). What is v(O₂)?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.8 mol/(L·s)"},{"key":"b","text":"0.4 mol/(L·s)"},{"key":"c","text":"0.2 mol/(L·s)"},{"key":"d","text":"1.6 mol/(L·s)"}]$j$::jsonb, 'engine:C3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For 2SO₂ + O₂ ⇌ 2SO₃, v(SO₂) = 0.8 mol/(L·s). What is v(O₂)?$j$ and x.options = $j$[{"key":"a","text":"0.8 mol/(L·s)"},{"key":"b","text":"0.4 mol/(L·s)"},{"key":"c","text":"0.2 mol/(L·s)"},{"key":"d","text":"1.6 mol/(L·s)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v(SO₂) : v(O₂) = 2 : 1.
v(O₂) = 0.4 mol/(L·s).

Why not the others:
- **A:** Ratio 2 : 1.
- **C:** SO₂ : O₂ = 2 : 1 — halve once.
- **D:** O₂ has the SMALLER coefficient.

> Rate ratio = coefficient ratio.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For N₂ + 3H₂ ⇌ 2NH₃, v(N₂) = 0.6 mol/(L·min). What is v(NH₃)?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1.8 mol/(L·min)"},{"key":"b","text":"0.6 mol/(L·min)"},{"key":"c","text":"0.3 mol/(L·min)"},{"key":"d","text":"1.2 mol/(L·min)"}]$j$::jsonb, 'engine:C3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For N₂ + 3H₂ ⇌ 2NH₃, v(N₂) = 0.6 mol/(L·min). What is v(NH₃)?$j$ and x.options = $j$[{"key":"a","text":"1.8 mol/(L·min)"},{"key":"b","text":"0.6 mol/(L·min)"},{"key":"c","text":"0.3 mol/(L·min)"},{"key":"d","text":"1.2 mol/(L·min)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v(N₂) : v(NH₃) = 1 : 2.
v(NH₃) = 1.2 mol/(L·min).

Why not the others:
- **A:** That is v(H₂).
- **B:** Rates are in the ratio 1 : 3 : 2.
- **C:** NH₃ coefficient 2 is BIGGER than N₂'s 1.

> Rate ratio = coefficient ratio.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For N₂ + 3H₂ ⇌ 2NH₃, v(N₂) = 0.2 mol/(L·min). What is v(NH₃)?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.6 mol/(L·min)"},{"key":"b","text":"0.2 mol/(L·min)"},{"key":"c","text":"0.4 mol/(L·min)"},{"key":"d","text":"0.1 mol/(L·min)"}]$j$::jsonb, 'engine:C3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For N₂ + 3H₂ ⇌ 2NH₃, v(N₂) = 0.2 mol/(L·min). What is v(NH₃)?$j$ and x.options = $j$[{"key":"a","text":"0.6 mol/(L·min)"},{"key":"b","text":"0.2 mol/(L·min)"},{"key":"c","text":"0.4 mol/(L·min)"},{"key":"d","text":"0.1 mol/(L·min)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v(N₂) : v(NH₃) = 1 : 2.
v(NH₃) = 0.4 mol/(L·min).

Why not the others:
- **A:** That is v(H₂).
- **B:** Rates are in the ratio 1 : 3 : 2.
- **D:** NH₃ coefficient 2 is BIGGER than N₂'s 1.

> Rate ratio = coefficient ratio.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For N₂ + 3H₂ ⇌ 2NH₃, v(N₂) = 0.4 mol/(L·min). What is v(NH₃)?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.2 mol/(L·min)"},{"key":"b","text":"0.8 mol/(L·min)"},{"key":"c","text":"0.4 mol/(L·min)"},{"key":"d","text":"1.2 mol/(L·min)"}]$j$::jsonb, 'engine:C3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For N₂ + 3H₂ ⇌ 2NH₃, v(N₂) = 0.4 mol/(L·min). What is v(NH₃)?$j$ and x.options = $j$[{"key":"a","text":"0.2 mol/(L·min)"},{"key":"b","text":"0.8 mol/(L·min)"},{"key":"c","text":"0.4 mol/(L·min)"},{"key":"d","text":"1.2 mol/(L·min)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v(N₂) : v(NH₃) = 1 : 2.
v(NH₃) = 0.8 mol/(L·min).

Why not the others:
- **A:** NH₃ coefficient 2 is BIGGER than N₂'s 1.
- **C:** Rates are in the ratio 1 : 3 : 2.
- **D:** That is v(H₂).

> Rate ratio = coefficient ratio.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which shows that 2NO₂(g, brown) ⇌ N₂O₄(g, colourless) has reached equilibrium in a closed container of fixed volume?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"The total pressure stays constant."},{"key":"b","text":"[NO₂] : [N₂O₄] = 2 : 1."},{"key":"c","text":"The density of the gas stays constant."},{"key":"d","text":"NO₂ and N₂O₄ are both present."}]$j$::jsonb, 'engine:C3.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which shows that 2NO₂(g, brown) ⇌ N₂O₄(g, colourless) has reached equilibrium in a closed container of fixed volume?$j$ and x.options = $j$[{"key":"a","text":"The total pressure stays constant."},{"key":"b","text":"[NO₂] : [N₂O₄] = 2 : 1."},{"key":"c","text":"The density of the gas stays constant."},{"key":"d","text":"NO₂ and N₂O₄ are both present."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Gas moles change in the reaction, so constant P means equilibrium.

Why not the others:
- **B:** False: A ratio at one moment is not a sign of equilibrium.
- **C:** False: Mass and volume are fixed: density is ALWAYS constant.
- **D:** False: True from the start.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which shows that 2NO₂(g, brown) ⇌ N₂O₄(g, colourless) has reached equilibrium in a closed container of fixed volume?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"[NO₂] : [N₂O₄] = 2 : 1."},{"key":"b","text":"NO₂ and N₂O₄ are both present."},{"key":"c","text":"The average molar mass of the gas stays constant."},{"key":"d","text":"v(NO₂ used) = 2v(N₂O₄ formed)."}]$j$::jsonb, 'engine:C3.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which shows that 2NO₂(g, brown) ⇌ N₂O₄(g, colourless) has reached equilibrium in a closed container of fixed volume?$j$ and x.options = $j$[{"key":"a","text":"[NO₂] : [N₂O₄] = 2 : 1."},{"key":"b","text":"NO₂ and N₂O₄ are both present."},{"key":"c","text":"The average molar mass of the gas stays constant."},{"key":"d","text":"v(NO₂ used) = 2v(N₂O₄ formed)."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: n total changes until equilibrium.

Why not the others:
- **A:** False: A ratio at one moment is not a sign of equilibrium.
- **B:** False: True from the start.
- **D:** False: Both are forward rates — always true.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which shows that 2NO₂(g, brown) ⇌ N₂O₄(g, colourless) has reached equilibrium in a closed container of fixed volume?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"NO₂ and N₂O₄ are both present."},{"key":"b","text":"The average molar mass of the gas stays constant."},{"key":"c","text":"The density of the gas stays constant."},{"key":"d","text":"v(NO₂ used) = 2v(N₂O₄ formed)."}]$j$::jsonb, 'engine:C3.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which shows that 2NO₂(g, brown) ⇌ N₂O₄(g, colourless) has reached equilibrium in a closed container of fixed volume?$j$ and x.options = $j$[{"key":"a","text":"NO₂ and N₂O₄ are both present."},{"key":"b","text":"The average molar mass of the gas stays constant."},{"key":"c","text":"The density of the gas stays constant."},{"key":"d","text":"v(NO₂ used) = 2v(N₂O₄ formed)."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: n total changes until equilibrium.

Why not the others:
- **A:** False: True from the start.
- **C:** False: Mass and volume are fixed: density is ALWAYS constant.
- **D:** False: Both are forward rates — always true.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which shows that 2NO₂(g, brown) ⇌ N₂O₄(g, colourless) has reached equilibrium in a closed container of fixed volume?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"[NO₂] : [N₂O₄] = 2 : 1."},{"key":"b","text":"The colour stops changing."},{"key":"c","text":"The density of the gas stays constant."},{"key":"d","text":"v(NO₂ used) = 2v(N₂O₄ formed)."}]$j$::jsonb, 'engine:C3.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which shows that 2NO₂(g, brown) ⇌ N₂O₄(g, colourless) has reached equilibrium in a closed container of fixed volume?$j$ and x.options = $j$[{"key":"a","text":"[NO₂] : [N₂O₄] = 2 : 1."},{"key":"b","text":"The colour stops changing."},{"key":"c","text":"The density of the gas stays constant."},{"key":"d","text":"v(NO₂ used) = 2v(N₂O₄ formed)."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: [NO₂] is constant.

Why not the others:
- **A:** False: A ratio at one moment is not a sign of equilibrium.
- **C:** False: Mass and volume are fixed: density is ALWAYS constant.
- **D:** False: Both are forward rates — always true.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which shows that 2NO₂(g, brown) ⇌ N₂O₄(g, colourless) has reached equilibrium in a closed container of fixed volume?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"The density of the gas stays constant."},{"key":"b","text":"The total pressure stays constant."},{"key":"c","text":"[NO₂] : [N₂O₄] = 2 : 1."},{"key":"d","text":"v(NO₂ used) = 2v(N₂O₄ formed)."}]$j$::jsonb, 'engine:C3.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which shows that 2NO₂(g, brown) ⇌ N₂O₄(g, colourless) has reached equilibrium in a closed container of fixed volume?$j$ and x.options = $j$[{"key":"a","text":"The density of the gas stays constant."},{"key":"b","text":"The total pressure stays constant."},{"key":"c","text":"[NO₂] : [N₂O₄] = 2 : 1."},{"key":"d","text":"v(NO₂ used) = 2v(N₂O₄ formed)."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Gas moles change in the reaction, so constant P means equilibrium.

Why not the others:
- **A:** False: Mass and volume are fixed: density is ALWAYS constant.
- **C:** False: A ratio at one moment is not a sign of equilibrium.
- **D:** False: Both are forward rates — always true.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which shows that 2NO₂(g, brown) ⇌ N₂O₄(g, colourless) has reached equilibrium in a closed container of fixed volume?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"v(NO₂ used) = 2v(N₂O₄ formed)."},{"key":"b","text":"NO₂ and N₂O₄ are both present."},{"key":"c","text":"The total pressure stays constant."},{"key":"d","text":"The density of the gas stays constant."}]$j$::jsonb, 'engine:C3.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which shows that 2NO₂(g, brown) ⇌ N₂O₄(g, colourless) has reached equilibrium in a closed container of fixed volume?$j$ and x.options = $j$[{"key":"a","text":"v(NO₂ used) = 2v(N₂O₄ formed)."},{"key":"b","text":"NO₂ and N₂O₄ are both present."},{"key":"c","text":"The total pressure stays constant."},{"key":"d","text":"The density of the gas stays constant."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Gas moles change in the reaction, so constant P means equilibrium.

Why not the others:
- **A:** False: Both are forward rates — always true.
- **B:** False: True from the start.
- **D:** False: Mass and volume are fixed: density is ALWAYS constant.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which shows that 2NO₂(g, brown) ⇌ N₂O₄(g, colourless) has reached equilibrium in a closed container of fixed volume?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"[NO₂] : [N₂O₄] = 2 : 1."},{"key":"b","text":"v(NO₂ used) = 2v(N₂O₄ formed)."},{"key":"c","text":"The colour stops changing."},{"key":"d","text":"NO₂ and N₂O₄ are both present."}]$j$::jsonb, 'engine:C3.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which shows that 2NO₂(g, brown) ⇌ N₂O₄(g, colourless) has reached equilibrium in a closed container of fixed volume?$j$ and x.options = $j$[{"key":"a","text":"[NO₂] : [N₂O₄] = 2 : 1."},{"key":"b","text":"v(NO₂ used) = 2v(N₂O₄ formed)."},{"key":"c","text":"The colour stops changing."},{"key":"d","text":"NO₂ and N₂O₄ are both present."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: [NO₂] is constant.

Why not the others:
- **A:** False: A ratio at one moment is not a sign of equilibrium.
- **B:** False: Both are forward rates — always true.
- **D:** False: True from the start.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which shows that 2NO₂(g, brown) ⇌ N₂O₄(g, colourless) has reached equilibrium in a closed container of fixed volume?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"v(NO₂ used) = 2v(N₂O₄ formed)."},{"key":"b","text":"The density of the gas stays constant."},{"key":"c","text":"The colour stops changing."},{"key":"d","text":"NO₂ and N₂O₄ are both present."}]$j$::jsonb, 'engine:C3.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which shows that 2NO₂(g, brown) ⇌ N₂O₄(g, colourless) has reached equilibrium in a closed container of fixed volume?$j$ and x.options = $j$[{"key":"a","text":"v(NO₂ used) = 2v(N₂O₄ formed)."},{"key":"b","text":"The density of the gas stays constant."},{"key":"c","text":"The colour stops changing."},{"key":"d","text":"NO₂ and N₂O₄ are both present."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: [NO₂] is constant.

Why not the others:
- **A:** False: Both are forward rates — always true.
- **B:** False: Mass and volume are fixed: density is ALWAYS constant.
- **D:** False: True from the start.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which shows that 2NO₂(g, brown) ⇌ N₂O₄(g, colourless) has reached equilibrium in a closed container of fixed volume?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"[NO₂] : [N₂O₄] = 2 : 1."},{"key":"b","text":"v(NO₂ used) = 2v(N₂O₄ formed)."},{"key":"c","text":"The total pressure stays constant."},{"key":"d","text":"NO₂ and N₂O₄ are both present."}]$j$::jsonb, 'engine:C3.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which shows that 2NO₂(g, brown) ⇌ N₂O₄(g, colourless) has reached equilibrium in a closed container of fixed volume?$j$ and x.options = $j$[{"key":"a","text":"[NO₂] : [N₂O₄] = 2 : 1."},{"key":"b","text":"v(NO₂ used) = 2v(N₂O₄ formed)."},{"key":"c","text":"The total pressure stays constant."},{"key":"d","text":"NO₂ and N₂O₄ are both present."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Gas moles change in the reaction, so constant P means equilibrium.

Why not the others:
- **A:** False: A ratio at one moment is not a sign of equilibrium.
- **B:** False: Both are forward rates — always true.
- **D:** False: True from the start.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which shows that 2NO₂(g, brown) ⇌ N₂O₄(g, colourless) has reached equilibrium in a closed container of fixed volume?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"The average molar mass of the gas stays constant."},{"key":"b","text":"v(NO₂ used) = 2v(N₂O₄ formed)."},{"key":"c","text":"[NO₂] : [N₂O₄] = 2 : 1."},{"key":"d","text":"The density of the gas stays constant."}]$j$::jsonb, 'engine:C3.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which shows that 2NO₂(g, brown) ⇌ N₂O₄(g, colourless) has reached equilibrium in a closed container of fixed volume?$j$ and x.options = $j$[{"key":"a","text":"The average molar mass of the gas stays constant."},{"key":"b","text":"v(NO₂ used) = 2v(N₂O₄ formed)."},{"key":"c","text":"[NO₂] : [N₂O₄] = 2 : 1."},{"key":"d","text":"The density of the gas stays constant."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: n total changes until equilibrium.

Why not the others:
- **B:** False: Both are forward rates — always true.
- **C:** False: A ratio at one moment is not a sign of equilibrium.
- **D:** False: Mass and volume are fixed: density is ALWAYS constant.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which shows that 2NO₂(g, brown) ⇌ N₂O₄(g, colourless) has reached equilibrium in a closed container of fixed volume?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"The density of the gas stays constant."},{"key":"b","text":"NO₂ and N₂O₄ are both present."},{"key":"c","text":"[NO₂] : [N₂O₄] = 2 : 1."},{"key":"d","text":"The average molar mass of the gas stays constant."}]$j$::jsonb, 'engine:C3.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which shows that 2NO₂(g, brown) ⇌ N₂O₄(g, colourless) has reached equilibrium in a closed container of fixed volume?$j$ and x.options = $j$[{"key":"a","text":"The density of the gas stays constant."},{"key":"b","text":"NO₂ and N₂O₄ are both present."},{"key":"c","text":"[NO₂] : [N₂O₄] = 2 : 1."},{"key":"d","text":"The average molar mass of the gas stays constant."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: n total changes until equilibrium.

Why not the others:
- **A:** False: Mass and volume are fixed: density is ALWAYS constant.
- **B:** False: True from the start.
- **C:** False: A ratio at one moment is not a sign of equilibrium.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which shows that 2NO₂(g, brown) ⇌ N₂O₄(g, colourless) has reached equilibrium in a closed container of fixed volume?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"The colour stops changing."},{"key":"b","text":"The density of the gas stays constant."},{"key":"c","text":"NO₂ and N₂O₄ are both present."},{"key":"d","text":"[NO₂] : [N₂O₄] = 2 : 1."}]$j$::jsonb, 'engine:C3.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which shows that 2NO₂(g, brown) ⇌ N₂O₄(g, colourless) has reached equilibrium in a closed container of fixed volume?$j$ and x.options = $j$[{"key":"a","text":"The colour stops changing."},{"key":"b","text":"The density of the gas stays constant."},{"key":"c","text":"NO₂ and N₂O₄ are both present."},{"key":"d","text":"[NO₂] : [N₂O₄] = 2 : 1."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: [NO₂] is constant.

Why not the others:
- **B:** False: Mass and volume are fixed: density is ALWAYS constant.
- **C:** False: True from the start.
- **D:** False: A ratio at one moment is not a sign of equilibrium.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Arrange 0.1 mol/L solutions: which pH order is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Na₂CO₃ > NaOH > NaCl > HCl > NH₄Cl"},{"key":"b","text":"NaOH > Na₂CO₃ > NaCl > NH₄Cl > HCl"},{"key":"c","text":"NaOH > NaCl > Na₂CO₃ > NH₄Cl > HCl"},{"key":"d","text":"NaOH > Na₂CO₃ > NH₄Cl > NaCl > HCl"}]$j$::jsonb, 'engine:C3.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Arrange 0.1 mol/L solutions: which pH order is correct?$j$ and x.options = $j$[{"key":"a","text":"Na₂CO₃ > NaOH > NaCl > HCl > NH₄Cl"},{"key":"b","text":"NaOH > Na₂CO₃ > NaCl > NH₄Cl > HCl"},{"key":"c","text":"NaOH > NaCl > Na₂CO₃ > NH₄Cl > HCl"},{"key":"d","text":"NaOH > Na₂CO₃ > NH₄Cl > NaCl > HCl"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Strong base > hydrolysing basic salt > neutral > hydrolysing acidic salt > strong acid.

Why not the others:
- **A:** False: NaOH is the most basic; HCl the most acidic.
- **C:** False: Na₂CO₃ is basic (pH > 7).
- **D:** False: NH₄Cl is acidic (pH < 7).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Arrange 0.1 mol/L solutions: which pH order is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"NaOH > Na₂CO₃ > NaCl > NH₄Cl > HCl"},{"key":"b","text":"NaOH > Na₂CO₃ > NH₄Cl > NaCl > HCl"},{"key":"c","text":"NaOH > NaCl > Na₂CO₃ > NH₄Cl > HCl"},{"key":"d","text":"HCl > NH₄Cl > NaCl > Na₂CO₃ > NaOH"}]$j$::jsonb, 'engine:C3.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Arrange 0.1 mol/L solutions: which pH order is correct?$j$ and x.options = $j$[{"key":"a","text":"NaOH > Na₂CO₃ > NaCl > NH₄Cl > HCl"},{"key":"b","text":"NaOH > Na₂CO₃ > NH₄Cl > NaCl > HCl"},{"key":"c","text":"NaOH > NaCl > Na₂CO₃ > NH₄Cl > HCl"},{"key":"d","text":"HCl > NH₄Cl > NaCl > Na₂CO₃ > NaOH"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Strong base > hydrolysing basic salt > neutral > hydrolysing acidic salt > strong acid.

Why not the others:
- **B:** False: NH₄Cl is acidic (pH < 7).
- **C:** False: Na₂CO₃ is basic (pH > 7).
- **D:** False: This is [H⁺] order, the reverse of pH.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Arrange 0.1 mol/L solutions: which pH order is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"NaOH > Na₂CO₃ > NaCl > NH₄Cl > HCl"},{"key":"b","text":"HCl > NH₄Cl > NaCl > Na₂CO₃ > NaOH"},{"key":"c","text":"NaOH > NaCl > Na₂CO₃ > NH₄Cl > HCl"},{"key":"d","text":"Na₂CO₃ > NaOH > NaCl > HCl > NH₄Cl"}]$j$::jsonb, 'engine:C3.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Arrange 0.1 mol/L solutions: which pH order is correct?$j$ and x.options = $j$[{"key":"a","text":"NaOH > Na₂CO₃ > NaCl > NH₄Cl > HCl"},{"key":"b","text":"HCl > NH₄Cl > NaCl > Na₂CO₃ > NaOH"},{"key":"c","text":"NaOH > NaCl > Na₂CO₃ > NH₄Cl > HCl"},{"key":"d","text":"Na₂CO₃ > NaOH > NaCl > HCl > NH₄Cl"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Strong base > hydrolysing basic salt > neutral > hydrolysing acidic salt > strong acid.

Why not the others:
- **B:** False: This is [H⁺] order, the reverse of pH.
- **C:** False: Na₂CO₃ is basic (pH > 7).
- **D:** False: NaOH is the most basic; HCl the most acidic.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Arrange 0.1 mol/L solutions: which pH order is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"NaOH > Na₂CO₃ > NH₄Cl > NaCl > HCl"},{"key":"b","text":"HCl > NH₄Cl > NaCl > Na₂CO₃ > NaOH"},{"key":"c","text":"NaOH > Na₂CO₃ > NaCl > NH₄Cl > HCl"},{"key":"d","text":"Na₂CO₃ > NaOH > NaCl > HCl > NH₄Cl"}]$j$::jsonb, 'engine:C3.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Arrange 0.1 mol/L solutions: which pH order is correct?$j$ and x.options = $j$[{"key":"a","text":"NaOH > Na₂CO₃ > NH₄Cl > NaCl > HCl"},{"key":"b","text":"HCl > NH₄Cl > NaCl > Na₂CO₃ > NaOH"},{"key":"c","text":"NaOH > Na₂CO₃ > NaCl > NH₄Cl > HCl"},{"key":"d","text":"Na₂CO₃ > NaOH > NaCl > HCl > NH₄Cl"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Strong base > hydrolysing basic salt > neutral > hydrolysing acidic salt > strong acid.

Why not the others:
- **A:** False: NH₄Cl is acidic (pH < 7).
- **B:** False: This is [H⁺] order, the reverse of pH.
- **D:** False: NaOH is the most basic; HCl the most acidic.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which apparatus can be heated DIRECTLY?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"beaker"},{"key":"b","text":"test tube"},{"key":"c","text":"conical flask"},{"key":"d","text":"volumetric flask"}]$j$::jsonb, 'engine:C4.1.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which apparatus can be heated DIRECTLY?$j$ and x.options = $j$[{"key":"a","text":"beaker"},{"key":"b","text":"test tube"},{"key":"c","text":"conical flask"},{"key":"d","text":"volumetric flask"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Test tubes, crucibles, evaporating dishes can be heated directly.

Why not the others:
- **A:** Beakers need a gauze.
- **C:** Needs a gauze.
- **D:** Never heated.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$CH₄ (M = 16) is collected by displacing air. Which way should the collecting container face?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"mouth down (gas is lighter than air)"},{"key":"b","text":"either way, it does not matter"},{"key":"c","text":"mouth up (gas is heavier than air)"},{"key":"d","text":"only over water, never by air displacement"}]$j$::jsonb, 'engine:C4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$CH₄ (M = 16) is collected by displacing air. Which way should the collecting container face?$j$ and x.options = $j$[{"key":"a","text":"mouth down (gas is lighter than air)"},{"key":"b","text":"either way, it does not matter"},{"key":"c","text":"mouth up (gas is heavier than air)"},{"key":"d","text":"only over water, never by air displacement"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Air ≈ 29 g/mol; CH₄ = 16.
Heavier gases sink: mouth up. Lighter gases rise: mouth down.

Why not the others:
- **B:** A gas lighter than air escapes from an upright container; a heavier one from an upside-down one.
- **C:** Compare M with air (≈ 29).
- **D:** Air displacement works when M differs clearly from 29.

> M > 29 → mouth up; M < 29 → mouth down.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Cl₂ (M = 71) is collected by displacing air. Which way should the collecting container face?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"mouth up (gas is heavier than air)"},{"key":"b","text":"only over water, never by air displacement"},{"key":"c","text":"mouth down (gas is lighter than air)"},{"key":"d","text":"either way, it does not matter"}]$j$::jsonb, 'engine:C4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Cl₂ (M = 71) is collected by displacing air. Which way should the collecting container face?$j$ and x.options = $j$[{"key":"a","text":"mouth up (gas is heavier than air)"},{"key":"b","text":"only over water, never by air displacement"},{"key":"c","text":"mouth down (gas is lighter than air)"},{"key":"d","text":"either way, it does not matter"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Air ≈ 29 g/mol; Cl₂ = 71.
Heavier gases sink: mouth up. Lighter gases rise: mouth down.

Why not the others:
- **B:** Air displacement works when M differs clearly from 29.
- **C:** Compare M with air (≈ 29).
- **D:** A gas lighter than air escapes from an upright container; a heavier one from an upside-down one.

> M > 29 → mouth up; M < 29 → mouth down.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$O₂ (M = 32) is collected by displacing air. Which way should the collecting container face?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"mouth up (gas is heavier than air)"},{"key":"b","text":"only over water, never by air displacement"},{"key":"c","text":"mouth down (gas is lighter than air)"},{"key":"d","text":"either way, it does not matter"}]$j$::jsonb, 'engine:C4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$O₂ (M = 32) is collected by displacing air. Which way should the collecting container face?$j$ and x.options = $j$[{"key":"a","text":"mouth up (gas is heavier than air)"},{"key":"b","text":"only over water, never by air displacement"},{"key":"c","text":"mouth down (gas is lighter than air)"},{"key":"d","text":"either way, it does not matter"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Air ≈ 29 g/mol; O₂ = 32.
Heavier gases sink: mouth up. Lighter gases rise: mouth down.

Why not the others:
- **B:** Air displacement works when M differs clearly from 29.
- **C:** Compare M with air (≈ 29).
- **D:** A gas lighter than air escapes from an upright container; a heavier one from an upside-down one.

> M > 29 → mouth up; M < 29 → mouth down.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$HCl (M = 36.5) is collected by displacing air. Which way should the collecting container face?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"mouth up (gas is heavier than air)"},{"key":"b","text":"either way, it does not matter"},{"key":"c","text":"mouth down (gas is lighter than air)"},{"key":"d","text":"only over water, never by air displacement"}]$j$::jsonb, 'engine:C4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$HCl (M = 36.5) is collected by displacing air. Which way should the collecting container face?$j$ and x.options = $j$[{"key":"a","text":"mouth up (gas is heavier than air)"},{"key":"b","text":"either way, it does not matter"},{"key":"c","text":"mouth down (gas is lighter than air)"},{"key":"d","text":"only over water, never by air displacement"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Air ≈ 29 g/mol; HCl = 36.5.
Heavier gases sink: mouth up. Lighter gases rise: mouth down.

Why not the others:
- **B:** A gas lighter than air escapes from an upright container; a heavier one from an upside-down one.
- **C:** Compare M with air (≈ 29).
- **D:** Air displacement works when M differs clearly from 29.

> M > 29 → mouth up; M < 29 → mouth down.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$CO₂ (M = 44) is collected by displacing air. Which way should the collecting container face?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"only over water, never by air displacement"},{"key":"b","text":"either way, it does not matter"},{"key":"c","text":"mouth down (gas is lighter than air)"},{"key":"d","text":"mouth up (gas is heavier than air)"}]$j$::jsonb, 'engine:C4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$CO₂ (M = 44) is collected by displacing air. Which way should the collecting container face?$j$ and x.options = $j$[{"key":"a","text":"only over water, never by air displacement"},{"key":"b","text":"either way, it does not matter"},{"key":"c","text":"mouth down (gas is lighter than air)"},{"key":"d","text":"mouth up (gas is heavier than air)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Air ≈ 29 g/mol; CO₂ = 44.
Heavier gases sink: mouth up. Lighter gases rise: mouth down.

Why not the others:
- **A:** Air displacement works when M differs clearly from 29.
- **B:** A gas lighter than air escapes from an upright container; a heavier one from an upside-down one.
- **C:** Compare M with air (≈ 29).

> M > 29 → mouth up; M < 29 → mouth down.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$H₂ (M = 2) is collected by displacing air. Which way should the collecting container face?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"mouth up (gas is heavier than air)"},{"key":"b","text":"mouth down (gas is lighter than air)"},{"key":"c","text":"only over water, never by air displacement"},{"key":"d","text":"either way, it does not matter"}]$j$::jsonb, 'engine:C4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$H₂ (M = 2) is collected by displacing air. Which way should the collecting container face?$j$ and x.options = $j$[{"key":"a","text":"mouth up (gas is heavier than air)"},{"key":"b","text":"mouth down (gas is lighter than air)"},{"key":"c","text":"only over water, never by air displacement"},{"key":"d","text":"either way, it does not matter"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Air ≈ 29 g/mol; H₂ = 2.
Heavier gases sink: mouth up. Lighter gases rise: mouth down.

Why not the others:
- **A:** Compare M with air (≈ 29).
- **C:** Air displacement works when M differs clearly from 29.
- **D:** A gas lighter than air escapes from an upright container; a heavier one from an upside-down one.

> M > 29 → mouth up; M < 29 → mouth down.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$NH₃ (M = 17) is collected by displacing air. Which way should the collecting container face?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"mouth up (gas is heavier than air)"},{"key":"b","text":"only over water, never by air displacement"},{"key":"c","text":"mouth down (gas is lighter than air)"},{"key":"d","text":"either way, it does not matter"}]$j$::jsonb, 'engine:C4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$NH₃ (M = 17) is collected by displacing air. Which way should the collecting container face?$j$ and x.options = $j$[{"key":"a","text":"mouth up (gas is heavier than air)"},{"key":"b","text":"only over water, never by air displacement"},{"key":"c","text":"mouth down (gas is lighter than air)"},{"key":"d","text":"either way, it does not matter"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Air ≈ 29 g/mol; NH₃ = 17.
Heavier gases sink: mouth up. Lighter gases rise: mouth down.

Why not the others:
- **A:** Compare M with air (≈ 29).
- **B:** Air displacement works when M differs clearly from 29.
- **D:** A gas lighter than air escapes from an upright container; a heavier one from an upside-down one.

> M > 29 → mouth up; M < 29 → mouth down.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$SO₂ (M = 64) is collected by displacing air. Which way should the collecting container face?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"mouth down (gas is lighter than air)"},{"key":"b","text":"either way, it does not matter"},{"key":"c","text":"only over water, never by air displacement"},{"key":"d","text":"mouth up (gas is heavier than air)"}]$j$::jsonb, 'engine:C4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$SO₂ (M = 64) is collected by displacing air. Which way should the collecting container face?$j$ and x.options = $j$[{"key":"a","text":"mouth down (gas is lighter than air)"},{"key":"b","text":"either way, it does not matter"},{"key":"c","text":"only over water, never by air displacement"},{"key":"d","text":"mouth up (gas is heavier than air)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Air ≈ 29 g/mol; SO₂ = 64.
Heavier gases sink: mouth up. Lighter gases rise: mouth down.

Why not the others:
- **A:** Compare M with air (≈ 29).
- **B:** A gas lighter than air escapes from an upright container; a heavier one from an upside-down one.
- **C:** Air displacement works when M differs clearly from 29.

> M > 29 → mouth up; M < 29 → mouth down.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which gas turns moist starch–KI paper blue?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"H₂"},{"key":"b","text":"NH₃"},{"key":"c","text":"CO₂"},{"key":"d","text":"Cl₂"}]$j$::jsonb, 'engine:C4.2.q004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which gas turns moist starch–KI paper blue?$j$ and x.options = $j$[{"key":"a","text":"H₂"},{"key":"b","text":"NH₃"},{"key":"c","text":"CO₂"},{"key":"d","text":"Cl₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Cl₂ + 2I⁻ → 2Cl⁻ + I₂; I₂ turns starch blue.

Why not the others:
- **A:** Pops.
- **B:** Turns red litmus blue.
- **C:** Turns limewater milky.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method removes the impurity (in brackets) correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NaCl (Na₂CO₃): add dilute H₂SO₄"},{"key":"b","text":"N₂ (O₂): pass over hot copper"},{"key":"c","text":"CO₂ (CO): burn it in the air"},{"key":"d","text":"CO₂ (HCl): pass through NaOH solution"}]$j$::jsonb, 'engine:C4.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method removes the impurity (in brackets) correctly?$j$ and x.options = $j$[{"key":"a","text":"NaCl (Na₂CO₃): add dilute H₂SO₄"},{"key":"b","text":"N₂ (O₂): pass over hot copper"},{"key":"c","text":"CO₂ (CO): burn it in the air"},{"key":"d","text":"CO₂ (HCl): pass through NaOH solution"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: 2Cu + O₂ → 2CuO.

Why not the others:
- **A:** False: Adds a new impurity, Na₂SO₄.
- **C:** False: CO cannot burn in mostly CO₂; use hot CuO.
- **D:** False: NaOH absorbs CO₂ too.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method removes the impurity (in brackets) correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NaCl (Na₂CO₃): add dilute H₂SO₄"},{"key":"b","text":"FeCl₃ (FeCl₂): add Fe powder"},{"key":"c","text":"FeCl₂ solution (FeCl₃): add excess Fe powder, filter"},{"key":"d","text":"CO₂ (CO): burn it in the air"}]$j$::jsonb, 'engine:C4.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method removes the impurity (in brackets) correctly?$j$ and x.options = $j$[{"key":"a","text":"NaCl (Na₂CO₃): add dilute H₂SO₄"},{"key":"b","text":"FeCl₃ (FeCl₂): add Fe powder"},{"key":"c","text":"FeCl₂ solution (FeCl₃): add excess Fe powder, filter"},{"key":"d","text":"CO₂ (CO): burn it in the air"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: 2Fe³⁺ + Fe → 3Fe²⁺.

Why not the others:
- **A:** False: Adds a new impurity, Na₂SO₄.
- **B:** False: Turns FeCl₃ into FeCl₂ — the wrong way.
- **D:** False: CO cannot burn in mostly CO₂; use hot CuO.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method removes the impurity (in brackets) correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CO₂ (HCl): pass through NaOH solution"},{"key":"b","text":"Cu powder (Fe powder): add dilute HCl, filter"},{"key":"c","text":"NaCl (Na₂CO₃): add dilute H₂SO₄"},{"key":"d","text":"CO₂ (CO): burn it in the air"}]$j$::jsonb, 'engine:C4.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method removes the impurity (in brackets) correctly?$j$ and x.options = $j$[{"key":"a","text":"CO₂ (HCl): pass through NaOH solution"},{"key":"b","text":"Cu powder (Fe powder): add dilute HCl, filter"},{"key":"c","text":"NaCl (Na₂CO₃): add dilute H₂SO₄"},{"key":"d","text":"CO₂ (CO): burn it in the air"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Fe dissolves.

Why not the others:
- **A:** False: NaOH absorbs CO₂ too.
- **C:** False: Adds a new impurity, Na₂SO₄.
- **D:** False: CO cannot burn in mostly CO₂; use hot CuO.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method removes the impurity (in brackets) correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NaCl (Na₂CO₃): add dilute H₂SO₄"},{"key":"b","text":"CO₂ (CO): burn it in the air"},{"key":"c","text":"CO₂ (HCl): pass through NaOH solution"},{"key":"d","text":"CO₂ (HCl): pass through saturated NaHCO₃ solution"}]$j$::jsonb, 'engine:C4.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method removes the impurity (in brackets) correctly?$j$ and x.options = $j$[{"key":"a","text":"NaCl (Na₂CO₃): add dilute H₂SO₄"},{"key":"b","text":"CO₂ (CO): burn it in the air"},{"key":"c","text":"CO₂ (HCl): pass through NaOH solution"},{"key":"d","text":"CO₂ (HCl): pass through saturated NaHCO₃ solution"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: HCl reacts; CO₂ does not.

Why not the others:
- **A:** False: Adds a new impurity, Na₂SO₄.
- **B:** False: CO cannot burn in mostly CO₂; use hot CuO.
- **C:** False: NaOH absorbs CO₂ too.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"FeCl₃ (FeCl₂): add Fe powder"},{"key":"b","text":"NaCl solution (Na₂CO₃): add dilute HCl until no more gas"},{"key":"c","text":"N₂ (O₂): pass over hot copper"},{"key":"d","text":"Cu powder (Fe powder): add dilute HCl, filter"}]$j$::jsonb, 'engine:C4.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"FeCl₃ (FeCl₂): add Fe powder"},{"key":"b","text":"NaCl solution (Na₂CO₃): add dilute HCl until no more gas"},{"key":"c","text":"N₂ (O₂): pass over hot copper"},{"key":"d","text":"Cu powder (Fe powder): add dilute HCl, filter"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Turns FeCl₃ into FeCl₂ — the wrong way.

Why not the others:
- **B:** True: Changes impurity into NaCl.
- **C:** True: 2Cu + O₂ → 2CuO.
- **D:** True: Fe dissolves.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method removes the impurity (in brackets) correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CO₂ (HCl): pass through NaOH solution"},{"key":"b","text":"FeCl₃ (FeCl₂): add Fe powder"},{"key":"c","text":"Cu powder (Fe powder): add dilute HCl, filter"},{"key":"d","text":"NaCl (Na₂CO₃): add dilute H₂SO₄"}]$j$::jsonb, 'engine:C4.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method removes the impurity (in brackets) correctly?$j$ and x.options = $j$[{"key":"a","text":"CO₂ (HCl): pass through NaOH solution"},{"key":"b","text":"FeCl₃ (FeCl₂): add Fe powder"},{"key":"c","text":"Cu powder (Fe powder): add dilute HCl, filter"},{"key":"d","text":"NaCl (Na₂CO₃): add dilute H₂SO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Fe dissolves.

Why not the others:
- **A:** False: NaOH absorbs CO₂ too.
- **B:** False: Turns FeCl₃ into FeCl₂ — the wrong way.
- **D:** False: Adds a new impurity, Na₂SO₄.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method removes the impurity (in brackets) correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"FeCl₃ (FeCl₂): add Fe powder"},{"key":"b","text":"CO₂ (HCl): pass through NaOH solution"},{"key":"c","text":"CO₂ (HCl): pass through saturated NaHCO₃ solution"},{"key":"d","text":"CO₂ (CO): burn it in the air"}]$j$::jsonb, 'engine:C4.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method removes the impurity (in brackets) correctly?$j$ and x.options = $j$[{"key":"a","text":"FeCl₃ (FeCl₂): add Fe powder"},{"key":"b","text":"CO₂ (HCl): pass through NaOH solution"},{"key":"c","text":"CO₂ (HCl): pass through saturated NaHCO₃ solution"},{"key":"d","text":"CO₂ (CO): burn it in the air"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: HCl reacts; CO₂ does not.

Why not the others:
- **A:** False: Turns FeCl₃ into FeCl₂ — the wrong way.
- **B:** False: NaOH absorbs CO₂ too.
- **D:** False: CO cannot burn in mostly CO₂; use hot CuO.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method removes the impurity (in brackets) correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CO₂ (CO): burn it in the air"},{"key":"b","text":"FeCl₂ solution (FeCl₃): add excess Fe powder, filter"},{"key":"c","text":"NaCl (Na₂CO₃): add dilute H₂SO₄"},{"key":"d","text":"CO₂ (HCl): pass through NaOH solution"}]$j$::jsonb, 'engine:C4.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method removes the impurity (in brackets) correctly?$j$ and x.options = $j$[{"key":"a","text":"CO₂ (CO): burn it in the air"},{"key":"b","text":"FeCl₂ solution (FeCl₃): add excess Fe powder, filter"},{"key":"c","text":"NaCl (Na₂CO₃): add dilute H₂SO₄"},{"key":"d","text":"CO₂ (HCl): pass through NaOH solution"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: 2Fe³⁺ + Fe → 3Fe²⁺.

Why not the others:
- **A:** False: CO cannot burn in mostly CO₂; use hot CuO.
- **C:** False: Adds a new impurity, Na₂SO₄.
- **D:** False: NaOH absorbs CO₂ too.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method removes the impurity (in brackets) correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CO₂ (HCl): pass through NaOH solution"},{"key":"b","text":"NaCl solution (Na₂CO₃): add dilute HCl until no more gas"},{"key":"c","text":"FeCl₃ (FeCl₂): add Fe powder"},{"key":"d","text":"NaCl (Na₂CO₃): add dilute H₂SO₄"}]$j$::jsonb, 'engine:C4.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method removes the impurity (in brackets) correctly?$j$ and x.options = $j$[{"key":"a","text":"CO₂ (HCl): pass through NaOH solution"},{"key":"b","text":"NaCl solution (Na₂CO₃): add dilute HCl until no more gas"},{"key":"c","text":"FeCl₃ (FeCl₂): add Fe powder"},{"key":"d","text":"NaCl (Na₂CO₃): add dilute H₂SO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Changes impurity into NaCl.

Why not the others:
- **A:** False: NaOH absorbs CO₂ too.
- **C:** False: Turns FeCl₃ into FeCl₂ — the wrong way.
- **D:** False: Adds a new impurity, Na₂SO₄.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method removes the impurity (in brackets) correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"FeCl₃ (FeCl₂): add Fe powder"},{"key":"b","text":"CO₂ (HCl): pass through NaOH solution"},{"key":"c","text":"FeCl₂ solution (FeCl₃): add excess Fe powder, filter"},{"key":"d","text":"NaCl (Na₂CO₃): add dilute H₂SO₄"}]$j$::jsonb, 'engine:C4.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method removes the impurity (in brackets) correctly?$j$ and x.options = $j$[{"key":"a","text":"FeCl₃ (FeCl₂): add Fe powder"},{"key":"b","text":"CO₂ (HCl): pass through NaOH solution"},{"key":"c","text":"FeCl₂ solution (FeCl₃): add excess Fe powder, filter"},{"key":"d","text":"NaCl (Na₂CO₃): add dilute H₂SO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: 2Fe³⁺ + Fe → 3Fe²⁺.

Why not the others:
- **A:** False: Turns FeCl₃ into FeCl₂ — the wrong way.
- **B:** False: NaOH absorbs CO₂ too.
- **D:** False: Adds a new impurity, Na₂SO₄.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method removes the impurity (in brackets) correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"FeCl₃ (FeCl₂): add Fe powder"},{"key":"b","text":"NaCl (Na₂CO₃): add dilute H₂SO₄"},{"key":"c","text":"CO₂ (HCl): pass through NaOH solution"},{"key":"d","text":"N₂ (O₂): pass over hot copper"}]$j$::jsonb, 'engine:C4.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method removes the impurity (in brackets) correctly?$j$ and x.options = $j$[{"key":"a","text":"FeCl₃ (FeCl₂): add Fe powder"},{"key":"b","text":"NaCl (Na₂CO₃): add dilute H₂SO₄"},{"key":"c","text":"CO₂ (HCl): pass through NaOH solution"},{"key":"d","text":"N₂ (O₂): pass over hot copper"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: 2Cu + O₂ → 2CuO.

Why not the others:
- **A:** False: Turns FeCl₃ into FeCl₂ — the wrong way.
- **B:** False: Adds a new impurity, Na₂SO₄.
- **C:** False: NaOH absorbs CO₂ too.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CO₂ (CO): burn it in the air"},{"key":"b","text":"Cu powder (Fe powder): add dilute HCl, filter"},{"key":"c","text":"N₂ (O₂): pass over hot copper"},{"key":"d","text":"FeCl₂ solution (FeCl₃): add excess Fe powder, filter"}]$j$::jsonb, 'engine:C4.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"CO₂ (CO): burn it in the air"},{"key":"b","text":"Cu powder (Fe powder): add dilute HCl, filter"},{"key":"c","text":"N₂ (O₂): pass over hot copper"},{"key":"d","text":"FeCl₂ solution (FeCl₃): add excess Fe powder, filter"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: CO cannot burn in mostly CO₂; use hot CuO.

Why not the others:
- **B:** True: Fe dissolves.
- **C:** True: 2Cu + O₂ → 2CuO.
- **D:** True: 2Fe³⁺ + Fe → 3Fe²⁺.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"FeCl₂ solution (FeCl₃): add excess Fe powder, filter"},{"key":"b","text":"CO₂ (HCl): pass through saturated NaHCO₃ solution"},{"key":"c","text":"NaCl (Na₂CO₃): add dilute H₂SO₄"},{"key":"d","text":"Cu powder (Fe powder): add dilute HCl, filter"}]$j$::jsonb, 'engine:C4.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"FeCl₂ solution (FeCl₃): add excess Fe powder, filter"},{"key":"b","text":"CO₂ (HCl): pass through saturated NaHCO₃ solution"},{"key":"c","text":"NaCl (Na₂CO₃): add dilute H₂SO₄"},{"key":"d","text":"Cu powder (Fe powder): add dilute HCl, filter"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Adds a new impurity, Na₂SO₄.

Why not the others:
- **A:** True: 2Fe³⁺ + Fe → 3Fe²⁺.
- **B:** True: HCl reacts; CO₂ does not.
- **D:** True: Fe dissolves.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"FeCl₃ (FeCl₂): add Fe powder"},{"key":"b","text":"CO₂ (HCl): pass through saturated NaHCO₃ solution"},{"key":"c","text":"NaCl solution (Na₂CO₃): add dilute HCl until no more gas"},{"key":"d","text":"N₂ (O₂): pass over hot copper"}]$j$::jsonb, 'engine:C4.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"FeCl₃ (FeCl₂): add Fe powder"},{"key":"b","text":"CO₂ (HCl): pass through saturated NaHCO₃ solution"},{"key":"c","text":"NaCl solution (Na₂CO₃): add dilute HCl until no more gas"},{"key":"d","text":"N₂ (O₂): pass over hot copper"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Turns FeCl₃ into FeCl₂ — the wrong way.

Why not the others:
- **B:** True: HCl reacts; CO₂ does not.
- **C:** True: Changes impurity into NaCl.
- **D:** True: 2Cu + O₂ → 2CuO.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method removes the impurity (in brackets) correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NaCl solution (Na₂CO₃): add dilute HCl until no more gas"},{"key":"b","text":"FeCl₃ (FeCl₂): add Fe powder"},{"key":"c","text":"NaCl (Na₂CO₃): add dilute H₂SO₄"},{"key":"d","text":"CO₂ (CO): burn it in the air"}]$j$::jsonb, 'engine:C4.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method removes the impurity (in brackets) correctly?$j$ and x.options = $j$[{"key":"a","text":"NaCl solution (Na₂CO₃): add dilute HCl until no more gas"},{"key":"b","text":"FeCl₃ (FeCl₂): add Fe powder"},{"key":"c","text":"NaCl (Na₂CO₃): add dilute H₂SO₄"},{"key":"d","text":"CO₂ (CO): burn it in the air"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Changes impurity into NaCl.

Why not the others:
- **B:** False: Turns FeCl₃ into FeCl₂ — the wrong way.
- **C:** False: Adds a new impurity, Na₂SO₄.
- **D:** False: CO cannot burn in mostly CO₂; use hot CuO.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method removes the impurity (in brackets) correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CO₂ (HCl): pass through saturated NaHCO₃ solution"},{"key":"b","text":"FeCl₃ (FeCl₂): add Fe powder"},{"key":"c","text":"CO₂ (CO): burn it in the air"},{"key":"d","text":"NaCl (Na₂CO₃): add dilute H₂SO₄"}]$j$::jsonb, 'engine:C4.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method removes the impurity (in brackets) correctly?$j$ and x.options = $j$[{"key":"a","text":"CO₂ (HCl): pass through saturated NaHCO₃ solution"},{"key":"b","text":"FeCl₃ (FeCl₂): add Fe powder"},{"key":"c","text":"CO₂ (CO): burn it in the air"},{"key":"d","text":"NaCl (Na₂CO₃): add dilute H₂SO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: HCl reacts; CO₂ does not.

Why not the others:
- **B:** False: Turns FeCl₃ into FeCl₂ — the wrong way.
- **C:** False: CO cannot burn in mostly CO₂; use hot CuO.
- **D:** False: Adds a new impurity, Na₂SO₄.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"FeCl₂ solution (FeCl₃): add excess Fe powder, filter"},{"key":"b","text":"NaCl solution (Na₂CO₃): add dilute HCl until no more gas"},{"key":"c","text":"N₂ (O₂): pass over hot copper"},{"key":"d","text":"CO₂ (HCl): pass through NaOH solution"}]$j$::jsonb, 'engine:C4.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"FeCl₂ solution (FeCl₃): add excess Fe powder, filter"},{"key":"b","text":"NaCl solution (Na₂CO₃): add dilute HCl until no more gas"},{"key":"c","text":"N₂ (O₂): pass over hot copper"},{"key":"d","text":"CO₂ (HCl): pass through NaOH solution"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: NaOH absorbs CO₂ too.

Why not the others:
- **A:** True: 2Fe³⁺ + Fe → 3Fe²⁺.
- **B:** True: Changes impurity into NaCl.
- **C:** True: 2Cu + O₂ → 2CuO.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CO₂ (CO): burn it in the air"},{"key":"b","text":"FeCl₂ solution (FeCl₃): add excess Fe powder, filter"},{"key":"c","text":"CO₂ (HCl): pass through saturated NaHCO₃ solution"},{"key":"d","text":"N₂ (O₂): pass over hot copper"}]$j$::jsonb, 'engine:C4.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"CO₂ (CO): burn it in the air"},{"key":"b","text":"FeCl₂ solution (FeCl₃): add excess Fe powder, filter"},{"key":"c","text":"CO₂ (HCl): pass through saturated NaHCO₃ solution"},{"key":"d","text":"N₂ (O₂): pass over hot copper"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: CO cannot burn in mostly CO₂; use hot CuO.

Why not the others:
- **B:** True: 2Fe³⁺ + Fe → 3Fe²⁺.
- **C:** True: HCl reacts; CO₂ does not.
- **D:** True: 2Cu + O₂ → 2CuO.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cu powder (Fe powder): add dilute HCl, filter"},{"key":"b","text":"CO₂ (HCl): pass through saturated NaHCO₃ solution"},{"key":"c","text":"NaCl solution (Na₂CO₃): add dilute HCl until no more gas"},{"key":"d","text":"CO₂ (HCl): pass through NaOH solution"}]$j$::jsonb, 'engine:C4.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Cu powder (Fe powder): add dilute HCl, filter"},{"key":"b","text":"CO₂ (HCl): pass through saturated NaHCO₃ solution"},{"key":"c","text":"NaCl solution (Na₂CO₃): add dilute HCl until no more gas"},{"key":"d","text":"CO₂ (HCl): pass through NaOH solution"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: NaOH absorbs CO₂ too.

Why not the others:
- **A:** True: Fe dissolves.
- **B:** True: HCl reacts; CO₂ does not.
- **C:** True: Changes impurity into NaCl.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method removes the impurity (in brackets) correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CO₂ (HCl): pass through NaOH solution"},{"key":"b","text":"NaCl (Na₂CO₃): add dilute H₂SO₄"},{"key":"c","text":"FeCl₃ (FeCl₂): add Fe powder"},{"key":"d","text":"CO₂ (HCl): pass through saturated NaHCO₃ solution"}]$j$::jsonb, 'engine:C4.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method removes the impurity (in brackets) correctly?$j$ and x.options = $j$[{"key":"a","text":"CO₂ (HCl): pass through NaOH solution"},{"key":"b","text":"NaCl (Na₂CO₃): add dilute H₂SO₄"},{"key":"c","text":"FeCl₃ (FeCl₂): add Fe powder"},{"key":"d","text":"CO₂ (HCl): pass through saturated NaHCO₃ solution"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: HCl reacts; CO₂ does not.

Why not the others:
- **A:** False: NaOH absorbs CO₂ too.
- **B:** False: Adds a new impurity, Na₂SO₄.
- **C:** False: Turns FeCl₃ into FeCl₂ — the wrong way.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method removes the impurity (in brackets) correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CO₂ (HCl): pass through NaOH solution"},{"key":"b","text":"NaCl solution (Na₂CO₃): add dilute HCl until no more gas"},{"key":"c","text":"CO₂ (CO): burn it in the air"},{"key":"d","text":"NaCl (Na₂CO₃): add dilute H₂SO₄"}]$j$::jsonb, 'engine:C4.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method removes the impurity (in brackets) correctly?$j$ and x.options = $j$[{"key":"a","text":"CO₂ (HCl): pass through NaOH solution"},{"key":"b","text":"NaCl solution (Na₂CO₃): add dilute HCl until no more gas"},{"key":"c","text":"CO₂ (CO): burn it in the air"},{"key":"d","text":"NaCl (Na₂CO₃): add dilute H₂SO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Changes impurity into NaCl.

Why not the others:
- **A:** False: NaOH absorbs CO₂ too.
- **C:** False: CO cannot burn in mostly CO₂; use hot CuO.
- **D:** False: Adds a new impurity, Na₂SO₄.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method removes the impurity (in brackets) correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NaCl (Na₂CO₃): add dilute H₂SO₄"},{"key":"b","text":"FeCl₃ (FeCl₂): add Fe powder"},{"key":"c","text":"N₂ (O₂): pass over hot copper"},{"key":"d","text":"CO₂ (CO): burn it in the air"}]$j$::jsonb, 'engine:C4.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method removes the impurity (in brackets) correctly?$j$ and x.options = $j$[{"key":"a","text":"NaCl (Na₂CO₃): add dilute H₂SO₄"},{"key":"b","text":"FeCl₃ (FeCl₂): add Fe powder"},{"key":"c","text":"N₂ (O₂): pass over hot copper"},{"key":"d","text":"CO₂ (CO): burn it in the air"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: 2Cu + O₂ → 2CuO.

Why not the others:
- **A:** False: Adds a new impurity, Na₂SO₄.
- **B:** False: Turns FeCl₃ into FeCl₂ — the wrong way.
- **D:** False: CO cannot burn in mostly CO₂; use hot CuO.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method removes the impurity (in brackets) correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cu powder (Fe powder): add dilute HCl, filter"},{"key":"b","text":"FeCl₃ (FeCl₂): add Fe powder"},{"key":"c","text":"CO₂ (CO): burn it in the air"},{"key":"d","text":"CO₂ (HCl): pass through NaOH solution"}]$j$::jsonb, 'engine:C4.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method removes the impurity (in brackets) correctly?$j$ and x.options = $j$[{"key":"a","text":"Cu powder (Fe powder): add dilute HCl, filter"},{"key":"b","text":"FeCl₃ (FeCl₂): add Fe powder"},{"key":"c","text":"CO₂ (CO): burn it in the air"},{"key":"d","text":"CO₂ (HCl): pass through NaOH solution"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Fe dissolves.

Why not the others:
- **B:** False: Turns FeCl₃ into FeCl₂ — the wrong way.
- **C:** False: CO cannot burn in mostly CO₂; use hot CuO.
- **D:** False: NaOH absorbs CO₂ too.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method removes the impurity (in brackets) correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NaCl solution (Na₂CO₃): add dilute HCl until no more gas"},{"key":"b","text":"CO₂ (HCl): pass through NaOH solution"},{"key":"c","text":"FeCl₃ (FeCl₂): add Fe powder"},{"key":"d","text":"CO₂ (CO): burn it in the air"}]$j$::jsonb, 'engine:C4.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method removes the impurity (in brackets) correctly?$j$ and x.options = $j$[{"key":"a","text":"NaCl solution (Na₂CO₃): add dilute HCl until no more gas"},{"key":"b","text":"CO₂ (HCl): pass through NaOH solution"},{"key":"c","text":"FeCl₃ (FeCl₂): add Fe powder"},{"key":"d","text":"CO₂ (CO): burn it in the air"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Changes impurity into NaCl.

Why not the others:
- **B:** False: NaOH absorbs CO₂ too.
- **C:** False: Turns FeCl₃ into FeCl₂ — the wrong way.
- **D:** False: CO cannot burn in mostly CO₂; use hot CuO.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method removes the impurity (in brackets) correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CO₂ (CO): burn it in the air"},{"key":"b","text":"FeCl₃ (FeCl₂): add Fe powder"},{"key":"c","text":"CO₂ (HCl): pass through NaOH solution"},{"key":"d","text":"N₂ (O₂): pass over hot copper"}]$j$::jsonb, 'engine:C4.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method removes the impurity (in brackets) correctly?$j$ and x.options = $j$[{"key":"a","text":"CO₂ (CO): burn it in the air"},{"key":"b","text":"FeCl₃ (FeCl₂): add Fe powder"},{"key":"c","text":"CO₂ (HCl): pass through NaOH solution"},{"key":"d","text":"N₂ (O₂): pass over hot copper"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: 2Cu + O₂ → 2CuO.

Why not the others:
- **A:** False: CO cannot burn in mostly CO₂; use hot CuO.
- **B:** False: Turns FeCl₃ into FeCl₂ — the wrong way.
- **C:** False: NaOH absorbs CO₂ too.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cu powder (Fe powder): add dilute HCl, filter"},{"key":"b","text":"FeCl₂ solution (FeCl₃): add excess Fe powder, filter"},{"key":"c","text":"NaCl solution (Na₂CO₃): add dilute HCl until no more gas"},{"key":"d","text":"CO₂ (CO): burn it in the air"}]$j$::jsonb, 'engine:C4.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Cu powder (Fe powder): add dilute HCl, filter"},{"key":"b","text":"FeCl₂ solution (FeCl₃): add excess Fe powder, filter"},{"key":"c","text":"NaCl solution (Na₂CO₃): add dilute HCl until no more gas"},{"key":"d","text":"CO₂ (CO): burn it in the air"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: CO cannot burn in mostly CO₂; use hot CuO.

Why not the others:
- **A:** True: Fe dissolves.
- **B:** True: 2Fe³⁺ + Fe → 3Fe²⁺.
- **C:** True: Changes impurity into NaCl.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"FeCl₂ solution (FeCl₃): add excess Fe powder, filter"},{"key":"b","text":"NaCl solution (Na₂CO₃): add dilute HCl until no more gas"},{"key":"c","text":"FeCl₃ (FeCl₂): add Fe powder"},{"key":"d","text":"N₂ (O₂): pass over hot copper"}]$j$::jsonb, 'engine:C4.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"FeCl₂ solution (FeCl₃): add excess Fe powder, filter"},{"key":"b","text":"NaCl solution (Na₂CO₃): add dilute HCl until no more gas"},{"key":"c","text":"FeCl₃ (FeCl₂): add Fe powder"},{"key":"d","text":"N₂ (O₂): pass over hot copper"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Turns FeCl₃ into FeCl₂ — the wrong way.

Why not the others:
- **A:** True: 2Fe³⁺ + Fe → 3Fe²⁺.
- **B:** True: Changes impurity into NaCl.
- **D:** True: 2Cu + O₂ → 2CuO.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CO₂ (HCl): pass through saturated NaHCO₃ solution"},{"key":"b","text":"FeCl₂ solution (FeCl₃): add excess Fe powder, filter"},{"key":"c","text":"FeCl₃ (FeCl₂): add Fe powder"},{"key":"d","text":"NaCl solution (Na₂CO₃): add dilute HCl until no more gas"}]$j$::jsonb, 'engine:C4.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"CO₂ (HCl): pass through saturated NaHCO₃ solution"},{"key":"b","text":"FeCl₂ solution (FeCl₃): add excess Fe powder, filter"},{"key":"c","text":"FeCl₃ (FeCl₂): add Fe powder"},{"key":"d","text":"NaCl solution (Na₂CO₃): add dilute HCl until no more gas"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Turns FeCl₃ into FeCl₂ — the wrong way.

Why not the others:
- **A:** True: HCl reacts; CO₂ does not.
- **B:** True: 2Fe³⁺ + Fe → 3Fe²⁺.
- **D:** True: Changes impurity into NaCl.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"FeCl₂ solution (FeCl₃): add excess Fe powder, filter"},{"key":"b","text":"Cu powder (Fe powder): add dilute HCl, filter"},{"key":"c","text":"CO₂ (HCl): pass through NaOH solution"},{"key":"d","text":"NaCl solution (Na₂CO₃): add dilute HCl until no more gas"}]$j$::jsonb, 'engine:C4.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"FeCl₂ solution (FeCl₃): add excess Fe powder, filter"},{"key":"b","text":"Cu powder (Fe powder): add dilute HCl, filter"},{"key":"c","text":"CO₂ (HCl): pass through NaOH solution"},{"key":"d","text":"NaCl solution (Na₂CO₃): add dilute HCl until no more gas"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: NaOH absorbs CO₂ too.

Why not the others:
- **A:** True: 2Fe³⁺ + Fe → 3Fe²⁺.
- **B:** True: Fe dissolves.
- **D:** True: Changes impurity into NaCl.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which method is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CO₂ (HCl): pass through saturated NaHCO₃ solution"},{"key":"b","text":"Cu powder (Fe powder): add dilute HCl, filter"},{"key":"c","text":"CO₂ (HCl): pass through NaOH solution"},{"key":"d","text":"FeCl₂ solution (FeCl₃): add excess Fe powder, filter"}]$j$::jsonb, 'engine:C4.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which method is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"CO₂ (HCl): pass through saturated NaHCO₃ solution"},{"key":"b","text":"Cu powder (Fe powder): add dilute HCl, filter"},{"key":"c","text":"CO₂ (HCl): pass through NaOH solution"},{"key":"d","text":"FeCl₂ solution (FeCl₃): add excess Fe powder, filter"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: NaOH absorbs CO₂ too.

Why not the others:
- **A:** True: HCl reacts; CO₂ does not.
- **B:** True: Fe dissolves.
- **D:** True: 2Fe³⁺ + Fe → 3Fe²⁺.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For 2SO₂ + O₂ ⇌ 2SO₃ (exothermic), industry uses normal pressure rather than high pressure mainly because:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"high pressure makes the reaction slower"},{"key":"b","text":"the catalyst only works at normal pressure"},{"key":"c","text":"high pressure lowers the yield"},{"key":"d","text":"the conversion is already high at normal pressure, so high pressure is not worth the cost"}]$j$::jsonb, 'engine:C4.4.q003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For 2SO₂ + O₂ ⇌ 2SO₃ (exothermic), industry uses normal pressure rather than high pressure mainly because:$j$ and x.options = $j$[{"key":"a","text":"high pressure makes the reaction slower"},{"key":"b","text":"the catalyst only works at normal pressure"},{"key":"c","text":"high pressure lowers the yield"},{"key":"d","text":"the conversion is already high at normal pressure, so high pressure is not worth the cost"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$~90%+ conversion at 1 atm; extra equipment cost isn't worth it.

Why not the others:
- **A:** Higher pressure speeds it up.
- **B:** V₂O₅ works at any pressure.
- **C:** Higher pressure would RAISE the yield (3 → 2 moles).$j$ from q;
