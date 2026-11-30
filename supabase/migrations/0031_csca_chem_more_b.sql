-- CSCA Chemistry: bank snapshots (part B).
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical formula or equation is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2Fe + 6HCl → 2FeCl₃ + 3H₂↑"},{"key":"b","text":"Sodium sulfate: NaSO₄"},{"key":"c","text":"Cu + H₂SO₄(dil) → CuSO₄ + H₂↑"},{"key":"d","text":"3Fe + 2O₂ →(ignite) Fe₃O₄"}]$j$::jsonb, 'engine:C1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical formula or equation is written correctly?$j$ and x.options = $j$[{"key":"a","text":"2Fe + 6HCl → 2FeCl₃ + 3H₂↑"},{"key":"b","text":"Sodium sulfate: NaSO₄"},{"key":"c","text":"Cu + H₂SO₄(dil) → CuSO₄ + H₂↑"},{"key":"d","text":"3Fe + 2O₂ →(ignite) Fe₃O₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Iron burns in O₂ to Fe₃O₄.

Why not the others:
- **A:** False: Fe + HCl gives FeCl₂.
- **B:** False: Na₂SO₄.
- **C:** False: No reaction.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical formula or equation is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cu + H₂SO₄(dil) → CuSO₄ + H₂↑"},{"key":"b","text":"Sodium sulfate: NaSO₄"},{"key":"c","text":"Magnesium nitrate: MgNO₃"},{"key":"d","text":"3Fe + 2O₂ →(ignite) Fe₃O₄"}]$j$::jsonb, 'engine:C1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical formula or equation is written correctly?$j$ and x.options = $j$[{"key":"a","text":"Cu + H₂SO₄(dil) → CuSO₄ + H₂↑"},{"key":"b","text":"Sodium sulfate: NaSO₄"},{"key":"c","text":"Magnesium nitrate: MgNO₃"},{"key":"d","text":"3Fe + 2O₂ →(ignite) Fe₃O₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Iron burns in O₂ to Fe₃O₄.

Why not the others:
- **A:** False: No reaction.
- **B:** False: Na₂SO₄.
- **C:** False: Mg(NO₃)₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical formula or equation is NOT written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Fe + CuSO₄ → FeSO₄ + Cu"},{"key":"b","text":"Calcium hydroxide: Ca(OH)₂"},{"key":"c","text":"Sodium sulfate: NaSO₄"},{"key":"d","text":"Ammonium sulfate: (NH₄)₂SO₄"}]$j$::jsonb, 'engine:C1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical formula or equation is NOT written correctly?$j$ and x.options = $j$[{"key":"a","text":"Fe + CuSO₄ → FeSO₄ + Cu"},{"key":"b","text":"Calcium hydroxide: Ca(OH)₂"},{"key":"c","text":"Sodium sulfate: NaSO₄"},{"key":"d","text":"Ammonium sulfate: (NH₄)₂SO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Na₂SO₄.

Why not the others:
- **A:** True: Fe gives Fe²⁺.
- **B:** True: Ca²⁺ needs two OH⁻.
- **D:** True: NH₄⁺ ×2 balances SO₄²⁻.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical formula or equation is NOT written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"3Fe + 2O₂ →(ignite) Fe₃O₄"},{"key":"b","text":"Magnesium nitrate: MgNO₃"},{"key":"c","text":"Aluminium oxide: Al₂O₃"},{"key":"d","text":"Fe + CuSO₄ → FeSO₄ + Cu"}]$j$::jsonb, 'engine:C1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical formula or equation is NOT written correctly?$j$ and x.options = $j$[{"key":"a","text":"3Fe + 2O₂ →(ignite) Fe₃O₄"},{"key":"b","text":"Magnesium nitrate: MgNO₃"},{"key":"c","text":"Aluminium oxide: Al₂O₃"},{"key":"d","text":"Fe + CuSO₄ → FeSO₄ + Cu"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Mg(NO₃)₂.

Why not the others:
- **A:** True: Iron burns in O₂ to Fe₃O₄.
- **C:** True: Al³⁺ and O²⁻ → 2 : 3.
- **D:** True: Fe gives Fe²⁺.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical formula or equation is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Aluminium chloride: AlCl₂"},{"key":"b","text":"Sodium sulfate: NaSO₄"},{"key":"c","text":"Cu + H₂SO₄(dil) → CuSO₄ + H₂↑"},{"key":"d","text":"Calcium hydroxide: Ca(OH)₂"}]$j$::jsonb, 'engine:C1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical formula or equation is written correctly?$j$ and x.options = $j$[{"key":"a","text":"Aluminium chloride: AlCl₂"},{"key":"b","text":"Sodium sulfate: NaSO₄"},{"key":"c","text":"Cu + H₂SO₄(dil) → CuSO₄ + H₂↑"},{"key":"d","text":"Calcium hydroxide: Ca(OH)₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Ca²⁺ needs two OH⁻.

Why not the others:
- **A:** False: Al is +3: AlCl₃.
- **B:** False: Na₂SO₄.
- **C:** False: No reaction.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical formula or equation is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cu + H₂SO₄(dil) → CuSO₄ + H₂↑"},{"key":"b","text":"Aluminium chloride: AlCl₂"},{"key":"c","text":"2Fe + 6HCl → 2FeCl₃ + 3H₂↑"},{"key":"d","text":"Ammonium sulfate: (NH₄)₂SO₄"}]$j$::jsonb, 'engine:C1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical formula or equation is written correctly?$j$ and x.options = $j$[{"key":"a","text":"Cu + H₂SO₄(dil) → CuSO₄ + H₂↑"},{"key":"b","text":"Aluminium chloride: AlCl₂"},{"key":"c","text":"2Fe + 6HCl → 2FeCl₃ + 3H₂↑"},{"key":"d","text":"Ammonium sulfate: (NH₄)₂SO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: NH₄⁺ ×2 balances SO₄²⁻.

Why not the others:
- **A:** False: No reaction.
- **B:** False: Al is +3: AlCl₃.
- **C:** False: Fe + HCl gives FeCl₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical formula or equation is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Aluminium oxide: Al₂O₃"},{"key":"b","text":"2Fe + 6HCl → 2FeCl₃ + 3H₂↑"},{"key":"c","text":"Magnesium nitrate: MgNO₃"},{"key":"d","text":"Sodium sulfate: NaSO₄"}]$j$::jsonb, 'engine:C1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical formula or equation is written correctly?$j$ and x.options = $j$[{"key":"a","text":"Aluminium oxide: Al₂O₃"},{"key":"b","text":"2Fe + 6HCl → 2FeCl₃ + 3H₂↑"},{"key":"c","text":"Magnesium nitrate: MgNO₃"},{"key":"d","text":"Sodium sulfate: NaSO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Al³⁺ and O²⁻ → 2 : 3.

Why not the others:
- **B:** False: Fe + HCl gives FeCl₂.
- **C:** False: Mg(NO₃)₂.
- **D:** False: Na₂SO₄.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical formula or equation is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"4Fe + 3O₂ →(ignite) 2Fe₂O₃"},{"key":"b","text":"Magnesium nitrate: MgNO₃"},{"key":"c","text":"2NaHCO₃ →(Δ) Na₂CO₃ + H₂O + CO₂↑"},{"key":"d","text":"Aluminium chloride: AlCl₂"}]$j$::jsonb, 'engine:C1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical formula or equation is written correctly?$j$ and x.options = $j$[{"key":"a","text":"4Fe + 3O₂ →(ignite) 2Fe₂O₃"},{"key":"b","text":"Magnesium nitrate: MgNO₃"},{"key":"c","text":"2NaHCO₃ →(Δ) Na₂CO₃ + H₂O + CO₂↑"},{"key":"d","text":"Aluminium chloride: AlCl₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Balanced, with conditions.

Why not the others:
- **A:** False: Burning in O₂ gives Fe₃O₄.
- **B:** False: Mg(NO₃)₂.
- **D:** False: Al is +3: AlCl₃.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical formula or equation is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Aluminium chloride: AlCl₂"},{"key":"b","text":"2Fe + 6HCl → 2FeCl₃ + 3H₂↑"},{"key":"c","text":"3Fe + 2O₂ →(ignite) Fe₃O₄"},{"key":"d","text":"Cu + H₂SO₄(dil) → CuSO₄ + H₂↑"}]$j$::jsonb, 'engine:C1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical formula or equation is written correctly?$j$ and x.options = $j$[{"key":"a","text":"Aluminium chloride: AlCl₂"},{"key":"b","text":"2Fe + 6HCl → 2FeCl₃ + 3H₂↑"},{"key":"c","text":"3Fe + 2O₂ →(ignite) Fe₃O₄"},{"key":"d","text":"Cu + H₂SO₄(dil) → CuSO₄ + H₂↑"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Iron burns in O₂ to Fe₃O₄.

Why not the others:
- **A:** False: Al is +3: AlCl₃.
- **B:** False: Fe + HCl gives FeCl₂.
- **D:** False: No reaction.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical formula or equation is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cu + H₂SO₄(dil) → CuSO₄ + H₂↑"},{"key":"b","text":"4Fe + 3O₂ →(ignite) 2Fe₂O₃"},{"key":"c","text":"Magnesium nitrate: MgNO₃"},{"key":"d","text":"2NaHCO₃ →(Δ) Na₂CO₃ + H₂O + CO₂↑"}]$j$::jsonb, 'engine:C1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical formula or equation is written correctly?$j$ and x.options = $j$[{"key":"a","text":"Cu + H₂SO₄(dil) → CuSO₄ + H₂↑"},{"key":"b","text":"4Fe + 3O₂ →(ignite) 2Fe₂O₃"},{"key":"c","text":"Magnesium nitrate: MgNO₃"},{"key":"d","text":"2NaHCO₃ →(Δ) Na₂CO₃ + H₂O + CO₂↑"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Balanced, with conditions.

Why not the others:
- **A:** False: No reaction.
- **B:** False: Burning in O₂ gives Fe₃O₄.
- **C:** False: Mg(NO₃)₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical formula or equation is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"4Fe + 3O₂ →(ignite) 2Fe₂O₃"},{"key":"b","text":"Cu + H₂SO₄(dil) → CuSO₄ + H₂↑"},{"key":"c","text":"Aluminium oxide: Al₂O₃"},{"key":"d","text":"2Fe + 6HCl → 2FeCl₃ + 3H₂↑"}]$j$::jsonb, 'engine:C1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical formula or equation is written correctly?$j$ and x.options = $j$[{"key":"a","text":"4Fe + 3O₂ →(ignite) 2Fe₂O₃"},{"key":"b","text":"Cu + H₂SO₄(dil) → CuSO₄ + H₂↑"},{"key":"c","text":"Aluminium oxide: Al₂O₃"},{"key":"d","text":"2Fe + 6HCl → 2FeCl₃ + 3H₂↑"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Al³⁺ and O²⁻ → 2 : 3.

Why not the others:
- **A:** False: Burning in O₂ gives Fe₃O₄.
- **B:** False: No reaction.
- **D:** False: Fe + HCl gives FeCl₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical formula or equation is NOT written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Sodium sulfate: NaSO₄"},{"key":"b","text":"Fe + CuSO₄ → FeSO₄ + Cu"},{"key":"c","text":"Aluminium oxide: Al₂O₃"},{"key":"d","text":"Ammonium sulfate: (NH₄)₂SO₄"}]$j$::jsonb, 'engine:C1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical formula or equation is NOT written correctly?$j$ and x.options = $j$[{"key":"a","text":"Sodium sulfate: NaSO₄"},{"key":"b","text":"Fe + CuSO₄ → FeSO₄ + Cu"},{"key":"c","text":"Aluminium oxide: Al₂O₃"},{"key":"d","text":"Ammonium sulfate: (NH₄)₂SO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Na₂SO₄.

Why not the others:
- **B:** True: Fe gives Fe²⁺.
- **C:** True: Al³⁺ and O²⁻ → 2 : 3.
- **D:** True: NH₄⁺ ×2 balances SO₄²⁻.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical formula or equation is NOT written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2NaHCO₃ →(Δ) Na₂CO₃ + H₂O + CO₂↑"},{"key":"b","text":"Sodium sulfate: NaSO₄"},{"key":"c","text":"Calcium hydroxide: Ca(OH)₂"},{"key":"d","text":"Aluminium oxide: Al₂O₃"}]$j$::jsonb, 'engine:C1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical formula or equation is NOT written correctly?$j$ and x.options = $j$[{"key":"a","text":"2NaHCO₃ →(Δ) Na₂CO₃ + H₂O + CO₂↑"},{"key":"b","text":"Sodium sulfate: NaSO₄"},{"key":"c","text":"Calcium hydroxide: Ca(OH)₂"},{"key":"d","text":"Aluminium oxide: Al₂O₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Na₂SO₄.

Why not the others:
- **A:** True: Balanced, with conditions.
- **C:** True: Ca²⁺ needs two OH⁻.
- **D:** True: Al³⁺ and O²⁻ → 2 : 3.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical formula or equation is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Sodium sulfate: NaSO₄"},{"key":"b","text":"Magnesium nitrate: MgNO₃"},{"key":"c","text":"Aluminium chloride: AlCl₂"},{"key":"d","text":"3Fe + 2O₂ →(ignite) Fe₃O₄"}]$j$::jsonb, 'engine:C1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical formula or equation is written correctly?$j$ and x.options = $j$[{"key":"a","text":"Sodium sulfate: NaSO₄"},{"key":"b","text":"Magnesium nitrate: MgNO₃"},{"key":"c","text":"Aluminium chloride: AlCl₂"},{"key":"d","text":"3Fe + 2O₂ →(ignite) Fe₃O₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Iron burns in O₂ to Fe₃O₄.

Why not the others:
- **A:** False: Na₂SO₄.
- **B:** False: Mg(NO₃)₂.
- **C:** False: Al is +3: AlCl₃.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical formula or equation is NOT written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cu + H₂SO₄(dil) → CuSO₄ + H₂↑"},{"key":"b","text":"Ammonium sulfate: (NH₄)₂SO₄"},{"key":"c","text":"2NaHCO₃ →(Δ) Na₂CO₃ + H₂O + CO₂↑"},{"key":"d","text":"3Fe + 2O₂ →(ignite) Fe₃O₄"}]$j$::jsonb, 'engine:C1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical formula or equation is NOT written correctly?$j$ and x.options = $j$[{"key":"a","text":"Cu + H₂SO₄(dil) → CuSO₄ + H₂↑"},{"key":"b","text":"Ammonium sulfate: (NH₄)₂SO₄"},{"key":"c","text":"2NaHCO₃ →(Δ) Na₂CO₃ + H₂O + CO₂↑"},{"key":"d","text":"3Fe + 2O₂ →(ignite) Fe₃O₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: No reaction.

Why not the others:
- **B:** True: NH₄⁺ ×2 balances SO₄²⁻.
- **C:** True: Balanced, with conditions.
- **D:** True: Iron burns in O₂ to Fe₃O₄.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical formula or equation is NOT written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Fe + CuSO₄ → FeSO₄ + Cu"},{"key":"b","text":"3Fe + 2O₂ →(ignite) Fe₃O₄"},{"key":"c","text":"2NaHCO₃ →(Δ) Na₂CO₃ + H₂O + CO₂↑"},{"key":"d","text":"Aluminium chloride: AlCl₂"}]$j$::jsonb, 'engine:C1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical formula or equation is NOT written correctly?$j$ and x.options = $j$[{"key":"a","text":"Fe + CuSO₄ → FeSO₄ + Cu"},{"key":"b","text":"3Fe + 2O₂ →(ignite) Fe₃O₄"},{"key":"c","text":"2NaHCO₃ →(Δ) Na₂CO₃ + H₂O + CO₂↑"},{"key":"d","text":"Aluminium chloride: AlCl₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Al is +3: AlCl₃.

Why not the others:
- **A:** True: Fe gives Fe²⁺.
- **B:** True: Iron burns in O₂ to Fe₃O₄.
- **C:** True: Balanced, with conditions.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical formula or equation is NOT written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Ammonium sulfate: (NH₄)₂SO₄"},{"key":"b","text":"Aluminium chloride: AlCl₂"},{"key":"c","text":"Fe + CuSO₄ → FeSO₄ + Cu"},{"key":"d","text":"3Fe + 2O₂ →(ignite) Fe₃O₄"}]$j$::jsonb, 'engine:C1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical formula or equation is NOT written correctly?$j$ and x.options = $j$[{"key":"a","text":"Ammonium sulfate: (NH₄)₂SO₄"},{"key":"b","text":"Aluminium chloride: AlCl₂"},{"key":"c","text":"Fe + CuSO₄ → FeSO₄ + Cu"},{"key":"d","text":"3Fe + 2O₂ →(ignite) Fe₃O₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Al is +3: AlCl₃.

Why not the others:
- **A:** True: NH₄⁺ ×2 balances SO₄²⁻.
- **C:** True: Fe gives Fe²⁺.
- **D:** True: Iron burns in O₂ to Fe₃O₄.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical formula or equation is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Aluminium chloride: AlCl₂"},{"key":"b","text":"Cu + H₂SO₄(dil) → CuSO₄ + H₂↑"},{"key":"c","text":"Aluminium oxide: Al₂O₃"},{"key":"d","text":"2Fe + 6HCl → 2FeCl₃ + 3H₂↑"}]$j$::jsonb, 'engine:C1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical formula or equation is written correctly?$j$ and x.options = $j$[{"key":"a","text":"Aluminium chloride: AlCl₂"},{"key":"b","text":"Cu + H₂SO₄(dil) → CuSO₄ + H₂↑"},{"key":"c","text":"Aluminium oxide: Al₂O₃"},{"key":"d","text":"2Fe + 6HCl → 2FeCl₃ + 3H₂↑"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Al³⁺ and O²⁻ → 2 : 3.

Why not the others:
- **A:** False: Al is +3: AlCl₃.
- **B:** False: No reaction.
- **D:** False: Fe + HCl gives FeCl₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical formula or equation is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cu + H₂SO₄(dil) → CuSO₄ + H₂↑"},{"key":"b","text":"4Fe + 3O₂ →(ignite) 2Fe₂O₃"},{"key":"c","text":"2Fe + 6HCl → 2FeCl₃ + 3H₂↑"},{"key":"d","text":"3Fe + 2O₂ →(ignite) Fe₃O₄"}]$j$::jsonb, 'engine:C1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical formula or equation is written correctly?$j$ and x.options = $j$[{"key":"a","text":"Cu + H₂SO₄(dil) → CuSO₄ + H₂↑"},{"key":"b","text":"4Fe + 3O₂ →(ignite) 2Fe₂O₃"},{"key":"c","text":"2Fe + 6HCl → 2FeCl₃ + 3H₂↑"},{"key":"d","text":"3Fe + 2O₂ →(ignite) Fe₃O₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Iron burns in O₂ to Fe₃O₄.

Why not the others:
- **A:** False: No reaction.
- **B:** False: Burning in O₂ gives Fe₃O₄.
- **C:** False: Fe + HCl gives FeCl₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical formula or equation is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Magnesium nitrate: MgNO₃"},{"key":"b","text":"Aluminium chloride: AlCl₂"},{"key":"c","text":"4Fe + 3O₂ →(ignite) 2Fe₂O₃"},{"key":"d","text":"Aluminium oxide: Al₂O₃"}]$j$::jsonb, 'engine:C1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical formula or equation is written correctly?$j$ and x.options = $j$[{"key":"a","text":"Magnesium nitrate: MgNO₃"},{"key":"b","text":"Aluminium chloride: AlCl₂"},{"key":"c","text":"4Fe + 3O₂ →(ignite) 2Fe₂O₃"},{"key":"d","text":"Aluminium oxide: Al₂O₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Al³⁺ and O²⁻ → 2 : 3.

Why not the others:
- **A:** False: Mg(NO₃)₂.
- **B:** False: Al is +3: AlCl₃.
- **C:** False: Burning in O₂ gives Fe₃O₄.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical formula or equation is NOT written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2NaHCO₃ →(Δ) Na₂CO₃ + H₂O + CO₂↑"},{"key":"b","text":"Ammonium sulfate: (NH₄)₂SO₄"},{"key":"c","text":"3Fe + 2O₂ →(ignite) Fe₃O₄"},{"key":"d","text":"4Fe + 3O₂ →(ignite) 2Fe₂O₃"}]$j$::jsonb, 'engine:C1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical formula or equation is NOT written correctly?$j$ and x.options = $j$[{"key":"a","text":"2NaHCO₃ →(Δ) Na₂CO₃ + H₂O + CO₂↑"},{"key":"b","text":"Ammonium sulfate: (NH₄)₂SO₄"},{"key":"c","text":"3Fe + 2O₂ →(ignite) Fe₃O₄"},{"key":"d","text":"4Fe + 3O₂ →(ignite) 2Fe₂O₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Burning in O₂ gives Fe₃O₄.

Why not the others:
- **A:** True: Balanced, with conditions.
- **B:** True: NH₄⁺ ×2 balances SO₄²⁻.
- **C:** True: Iron burns in O₂ to Fe₃O₄.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical formula or equation is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Aluminium chloride: AlCl₂"},{"key":"b","text":"Sodium sulfate: NaSO₄"},{"key":"c","text":"2NaHCO₃ →(Δ) Na₂CO₃ + H₂O + CO₂↑"},{"key":"d","text":"2Fe + 6HCl → 2FeCl₃ + 3H₂↑"}]$j$::jsonb, 'engine:C1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical formula or equation is written correctly?$j$ and x.options = $j$[{"key":"a","text":"Aluminium chloride: AlCl₂"},{"key":"b","text":"Sodium sulfate: NaSO₄"},{"key":"c","text":"2NaHCO₃ →(Δ) Na₂CO₃ + H₂O + CO₂↑"},{"key":"d","text":"2Fe + 6HCl → 2FeCl₃ + 3H₂↑"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Balanced, with conditions.

Why not the others:
- **A:** False: Al is +3: AlCl₃.
- **B:** False: Na₂SO₄.
- **D:** False: Fe + HCl gives FeCl₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical formula or equation is NOT written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Calcium hydroxide: Ca(OH)₂"},{"key":"b","text":"Ammonium sulfate: (NH₄)₂SO₄"},{"key":"c","text":"Magnesium nitrate: MgNO₃"},{"key":"d","text":"3Fe + 2O₂ →(ignite) Fe₃O₄"}]$j$::jsonb, 'engine:C1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical formula or equation is NOT written correctly?$j$ and x.options = $j$[{"key":"a","text":"Calcium hydroxide: Ca(OH)₂"},{"key":"b","text":"Ammonium sulfate: (NH₄)₂SO₄"},{"key":"c","text":"Magnesium nitrate: MgNO₃"},{"key":"d","text":"3Fe + 2O₂ →(ignite) Fe₃O₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Mg(NO₃)₂.

Why not the others:
- **A:** True: Ca²⁺ needs two OH⁻.
- **B:** True: NH₄⁺ ×2 balances SO₄²⁻.
- **D:** True: Iron burns in O₂ to Fe₃O₄.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical formula or equation is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"4Fe + 3O₂ →(ignite) 2Fe₂O₃"},{"key":"b","text":"Calcium hydroxide: Ca(OH)₂"},{"key":"c","text":"Magnesium nitrate: MgNO₃"},{"key":"d","text":"Aluminium chloride: AlCl₂"}]$j$::jsonb, 'engine:C1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical formula or equation is written correctly?$j$ and x.options = $j$[{"key":"a","text":"4Fe + 3O₂ →(ignite) 2Fe₂O₃"},{"key":"b","text":"Calcium hydroxide: Ca(OH)₂"},{"key":"c","text":"Magnesium nitrate: MgNO₃"},{"key":"d","text":"Aluminium chloride: AlCl₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Ca²⁺ needs two OH⁻.

Why not the others:
- **A:** False: Burning in O₂ gives Fe₃O₄.
- **C:** False: Mg(NO₃)₂.
- **D:** False: Al is +3: AlCl₃.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical formula or equation is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cu + H₂SO₄(dil) → CuSO₄ + H₂↑"},{"key":"b","text":"Magnesium nitrate: MgNO₃"},{"key":"c","text":"2Fe + 6HCl → 2FeCl₃ + 3H₂↑"},{"key":"d","text":"3Fe + 2O₂ →(ignite) Fe₃O₄"}]$j$::jsonb, 'engine:C1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical formula or equation is written correctly?$j$ and x.options = $j$[{"key":"a","text":"Cu + H₂SO₄(dil) → CuSO₄ + H₂↑"},{"key":"b","text":"Magnesium nitrate: MgNO₃"},{"key":"c","text":"2Fe + 6HCl → 2FeCl₃ + 3H₂↑"},{"key":"d","text":"3Fe + 2O₂ →(ignite) Fe₃O₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Iron burns in O₂ to Fe₃O₄.

Why not the others:
- **A:** False: No reaction.
- **B:** False: Mg(NO₃)₂.
- **C:** False: Fe + HCl gives FeCl₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical formula or equation is NOT written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2Fe + 6HCl → 2FeCl₃ + 3H₂↑"},{"key":"b","text":"2NaHCO₃ →(Δ) Na₂CO₃ + H₂O + CO₂↑"},{"key":"c","text":"Ammonium sulfate: (NH₄)₂SO₄"},{"key":"d","text":"Fe + CuSO₄ → FeSO₄ + Cu"}]$j$::jsonb, 'engine:C1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical formula or equation is NOT written correctly?$j$ and x.options = $j$[{"key":"a","text":"2Fe + 6HCl → 2FeCl₃ + 3H₂↑"},{"key":"b","text":"2NaHCO₃ →(Δ) Na₂CO₃ + H₂O + CO₂↑"},{"key":"c","text":"Ammonium sulfate: (NH₄)₂SO₄"},{"key":"d","text":"Fe + CuSO₄ → FeSO₄ + Cu"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Fe + HCl gives FeCl₂.

Why not the others:
- **B:** True: Balanced, with conditions.
- **C:** True: NH₄⁺ ×2 balances SO₄²⁻.
- **D:** True: Fe gives Fe²⁺.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical formula or equation is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Calcium hydroxide: Ca(OH)₂"},{"key":"b","text":"Sodium sulfate: NaSO₄"},{"key":"c","text":"Magnesium nitrate: MgNO₃"},{"key":"d","text":"4Fe + 3O₂ →(ignite) 2Fe₂O₃"}]$j$::jsonb, 'engine:C1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical formula or equation is written correctly?$j$ and x.options = $j$[{"key":"a","text":"Calcium hydroxide: Ca(OH)₂"},{"key":"b","text":"Sodium sulfate: NaSO₄"},{"key":"c","text":"Magnesium nitrate: MgNO₃"},{"key":"d","text":"4Fe + 3O₂ →(ignite) 2Fe₂O₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Ca²⁺ needs two OH⁻.

Why not the others:
- **B:** False: Na₂SO₄.
- **C:** False: Mg(NO₃)₂.
- **D:** False: Burning in O₂ gives Fe₃O₄.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical formula or equation is NOT written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Fe + CuSO₄ → FeSO₄ + Cu"},{"key":"b","text":"Aluminium oxide: Al₂O₃"},{"key":"c","text":"Calcium hydroxide: Ca(OH)₂"},{"key":"d","text":"2Fe + 6HCl → 2FeCl₃ + 3H₂↑"}]$j$::jsonb, 'engine:C1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical formula or equation is NOT written correctly?$j$ and x.options = $j$[{"key":"a","text":"Fe + CuSO₄ → FeSO₄ + Cu"},{"key":"b","text":"Aluminium oxide: Al₂O₃"},{"key":"c","text":"Calcium hydroxide: Ca(OH)₂"},{"key":"d","text":"2Fe + 6HCl → 2FeCl₃ + 3H₂↑"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Fe + HCl gives FeCl₂.

Why not the others:
- **A:** True: Fe gives Fe²⁺.
- **B:** True: Al³⁺ and O²⁻ → 2 : 3.
- **C:** True: Ca²⁺ needs two OH⁻.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical formula or equation is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Aluminium chloride: AlCl₂"},{"key":"b","text":"4Fe + 3O₂ →(ignite) 2Fe₂O₃"},{"key":"c","text":"2NaHCO₃ →(Δ) Na₂CO₃ + H₂O + CO₂↑"},{"key":"d","text":"Cu + H₂SO₄(dil) → CuSO₄ + H₂↑"}]$j$::jsonb, 'engine:C1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical formula or equation is written correctly?$j$ and x.options = $j$[{"key":"a","text":"Aluminium chloride: AlCl₂"},{"key":"b","text":"4Fe + 3O₂ →(ignite) 2Fe₂O₃"},{"key":"c","text":"2NaHCO₃ →(Δ) Na₂CO₃ + H₂O + CO₂↑"},{"key":"d","text":"Cu + H₂SO₄(dil) → CuSO₄ + H₂↑"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Balanced, with conditions.

Why not the others:
- **A:** False: Al is +3: AlCl₃.
- **B:** False: Burning in O₂ gives Fe₃O₄.
- **D:** False: No reaction.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical formula or equation is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"4Fe + 3O₂ →(ignite) 2Fe₂O₃"},{"key":"b","text":"2Fe + 6HCl → 2FeCl₃ + 3H₂↑"},{"key":"c","text":"Magnesium nitrate: MgNO₃"},{"key":"d","text":"Fe + CuSO₄ → FeSO₄ + Cu"}]$j$::jsonb, 'engine:C1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical formula or equation is written correctly?$j$ and x.options = $j$[{"key":"a","text":"4Fe + 3O₂ →(ignite) 2Fe₂O₃"},{"key":"b","text":"2Fe + 6HCl → 2FeCl₃ + 3H₂↑"},{"key":"c","text":"Magnesium nitrate: MgNO₃"},{"key":"d","text":"Fe + CuSO₄ → FeSO₄ + Cu"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Fe gives Fe²⁺.

Why not the others:
- **A:** False: Burning in O₂ gives Fe₃O₄.
- **B:** False: Fe + HCl gives FeCl₂.
- **C:** False: Mg(NO₃)₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which is the correct ionisation equation?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"NaHCO₃ → Na⁺ + HCO₃⁻"},{"key":"b","text":"H₂SO₄ → H₂⁺ + SO₄²⁻"},{"key":"c","text":"NaHCO₃ → Na⁺ + H⁺ + CO₃²⁻"},{"key":"d","text":"CH₃COOH → CH₃COO⁻ + H⁺ (complete)"}]$j$::jsonb, 'engine:C1.2.q006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which is the correct ionisation equation?$j$ and x.options = $j$[{"key":"a","text":"NaHCO₃ → Na⁺ + HCO₃⁻"},{"key":"b","text":"H₂SO₄ → H₂⁺ + SO₄²⁻"},{"key":"c","text":"NaHCO₃ → Na⁺ + H⁺ + CO₃²⁻"},{"key":"d","text":"CH₃COOH → CH₃COO⁻ + H⁺ (complete)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Sodium hydrogencarbonate gives Na⁺ and HCO₃⁻.

Why not the others:
- **B:** Two separate H⁺: 2H⁺.
- **C:** HCO₃⁻ stays together (weak acid ion).
- **D:** Weak acid: use ⇌.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about carbon, silicon and their compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"SiO₂ dissolves in water to form H₂SiO₃."},{"key":"b","text":"Silicon is used in solar cells and chips."},{"key":"c","text":"SiO₂ reacts with hydrochloric acid."},{"key":"d","text":"Silicon is the main material of optical fibres."}]$j$::jsonb, 'engine:C2.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about carbon, silicon and their compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"SiO₂ dissolves in water to form H₂SiO₃."},{"key":"b","text":"Silicon is used in solar cells and chips."},{"key":"c","text":"SiO₂ reacts with hydrochloric acid."},{"key":"d","text":"Silicon is the main material of optical fibres."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Semiconductor.

Why not the others:
- **A:** False: SiO₂ is insoluble in water.
- **C:** False: Only HF reacts.
- **D:** False: Fibres are SiO₂; chips are Si.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Silicon is used in solar cells and chips."},{"key":"b","text":"SiO₂ is used to make optical fibres."},{"key":"c","text":"SiO₂ dissolves in water to form H₂SiO₃."},{"key":"d","text":"SiO₂ reacts with HF."}]$j$::jsonb, 'engine:C2.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Silicon is used in solar cells and chips."},{"key":"b","text":"SiO₂ is used to make optical fibres."},{"key":"c","text":"SiO₂ dissolves in water to form H₂SiO₃."},{"key":"d","text":"SiO₂ reacts with HF."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: SiO₂ is insoluble in water.

Why not the others:
- **A:** True: Semiconductor.
- **B:** True: High transparency.
- **D:** True: That is how glass is etched.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about carbon, silicon and their compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"SiO₂ dissolves in water to form H₂SiO₃."},{"key":"b","text":"Glass bottles are suitable for storing NaOH with a glass stopper."},{"key":"c","text":"CO is poisonous because it binds haemoglobin."},{"key":"d","text":"SiO₂ reacts with hydrochloric acid."}]$j$::jsonb, 'engine:C2.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about carbon, silicon and their compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"SiO₂ dissolves in water to form H₂SiO₃."},{"key":"b","text":"Glass bottles are suitable for storing NaOH with a glass stopper."},{"key":"c","text":"CO is poisonous because it binds haemoglobin."},{"key":"d","text":"SiO₂ reacts with hydrochloric acid."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Blocks O₂ transport.

Why not the others:
- **A:** False: SiO₂ is insoluble in water.
- **B:** False: NaOH + SiO₂ glues the stopper; use rubber.
- **D:** False: Only HF reacts.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Na₂SiO₃ solution can be used as a fire-proofing agent."},{"key":"b","text":"SiO₂ reacts with HF."},{"key":"c","text":"SiO₂ reacts with hydrochloric acid."},{"key":"d","text":"SiO₂ is used to make optical fibres."}]$j$::jsonb, 'engine:C2.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Na₂SiO₃ solution can be used as a fire-proofing agent."},{"key":"b","text":"SiO₂ reacts with HF."},{"key":"c","text":"SiO₂ reacts with hydrochloric acid."},{"key":"d","text":"SiO₂ is used to make optical fibres."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Only HF reacts.

Why not the others:
- **A:** True: Water glass.
- **B:** True: That is how glass is etched.
- **D:** True: High transparency.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"SiO₂ reacts with HF."},{"key":"b","text":"SiO₂ is used to make optical fibres."},{"key":"c","text":"Silicon is used in solar cells and chips."},{"key":"d","text":"Silicon is the main material of optical fibres."}]$j$::jsonb, 'engine:C2.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"SiO₂ reacts with HF."},{"key":"b","text":"SiO₂ is used to make optical fibres."},{"key":"c","text":"Silicon is used in solar cells and chips."},{"key":"d","text":"Silicon is the main material of optical fibres."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Fibres are SiO₂; chips are Si.

Why not the others:
- **A:** True: That is how glass is etched.
- **B:** True: High transparency.
- **C:** True: Semiconductor.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about carbon, silicon and their compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Silicon is the main material of optical fibres."},{"key":"b","text":"Glass bottles are suitable for storing NaOH with a glass stopper."},{"key":"c","text":"SiO₂ reacts with hydrochloric acid."},{"key":"d","text":"CO is poisonous because it binds haemoglobin."}]$j$::jsonb, 'engine:C2.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about carbon, silicon and their compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Silicon is the main material of optical fibres."},{"key":"b","text":"Glass bottles are suitable for storing NaOH with a glass stopper."},{"key":"c","text":"SiO₂ reacts with hydrochloric acid."},{"key":"d","text":"CO is poisonous because it binds haemoglobin."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Blocks O₂ transport.

Why not the others:
- **A:** False: Fibres are SiO₂; chips are Si.
- **B:** False: NaOH + SiO₂ glues the stopper; use rubber.
- **C:** False: Only HF reacts.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about carbon, silicon and their compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"SiO₂ dissolves in water to form H₂SiO₃."},{"key":"b","text":"CO is poisonous because it binds haemoglobin."},{"key":"c","text":"Silicon is the main material of optical fibres."},{"key":"d","text":"SiO₂ reacts with hydrochloric acid."}]$j$::jsonb, 'engine:C2.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about carbon, silicon and their compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"SiO₂ dissolves in water to form H₂SiO₃."},{"key":"b","text":"CO is poisonous because it binds haemoglobin."},{"key":"c","text":"Silicon is the main material of optical fibres."},{"key":"d","text":"SiO₂ reacts with hydrochloric acid."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Blocks O₂ transport.

Why not the others:
- **A:** False: SiO₂ is insoluble in water.
- **C:** False: Fibres are SiO₂; chips are Si.
- **D:** False: Only HF reacts.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CO is poisonous because it binds haemoglobin."},{"key":"b","text":"Na₂SiO₃ solution can be used as a fire-proofing agent."},{"key":"c","text":"Silicon is the main material of optical fibres."},{"key":"d","text":"SiO₂ reacts with HF."}]$j$::jsonb, 'engine:C2.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"CO is poisonous because it binds haemoglobin."},{"key":"b","text":"Na₂SiO₃ solution can be used as a fire-proofing agent."},{"key":"c","text":"Silicon is the main material of optical fibres."},{"key":"d","text":"SiO₂ reacts with HF."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Fibres are SiO₂; chips are Si.

Why not the others:
- **A:** True: Blocks O₂ transport.
- **B:** True: Water glass.
- **D:** True: That is how glass is etched.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Silicon is used in solar cells and chips."},{"key":"b","text":"SiO₂ dissolves in water to form H₂SiO₃."},{"key":"c","text":"Na₂SiO₃ solution can be used as a fire-proofing agent."},{"key":"d","text":"SiO₂ is used to make optical fibres."}]$j$::jsonb, 'engine:C2.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Silicon is used in solar cells and chips."},{"key":"b","text":"SiO₂ dissolves in water to form H₂SiO₃."},{"key":"c","text":"Na₂SiO₃ solution can be used as a fire-proofing agent."},{"key":"d","text":"SiO₂ is used to make optical fibres."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: SiO₂ is insoluble in water.

Why not the others:
- **A:** True: Semiconductor.
- **C:** True: Water glass.
- **D:** True: High transparency.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about carbon, silicon and their compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Glass bottles are suitable for storing NaOH with a glass stopper."},{"key":"b","text":"SiO₂ reacts with hydrochloric acid."},{"key":"c","text":"SiO₂ is used to make optical fibres."},{"key":"d","text":"SiO₂ dissolves in water to form H₂SiO₃."}]$j$::jsonb, 'engine:C2.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about carbon, silicon and their compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Glass bottles are suitable for storing NaOH with a glass stopper."},{"key":"b","text":"SiO₂ reacts with hydrochloric acid."},{"key":"c","text":"SiO₂ is used to make optical fibres."},{"key":"d","text":"SiO₂ dissolves in water to form H₂SiO₃."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: High transparency.

Why not the others:
- **A:** False: NaOH + SiO₂ glues the stopper; use rubber.
- **B:** False: Only HF reacts.
- **D:** False: SiO₂ is insoluble in water.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about carbon, silicon and their compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Silicon is the main material of optical fibres."},{"key":"b","text":"Glass bottles are suitable for storing NaOH with a glass stopper."},{"key":"c","text":"SiO₂ reacts with hydrochloric acid."},{"key":"d","text":"SiO₂ is used to make optical fibres."}]$j$::jsonb, 'engine:C2.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about carbon, silicon and their compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Silicon is the main material of optical fibres."},{"key":"b","text":"Glass bottles are suitable for storing NaOH with a glass stopper."},{"key":"c","text":"SiO₂ reacts with hydrochloric acid."},{"key":"d","text":"SiO₂ is used to make optical fibres."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: High transparency.

Why not the others:
- **A:** False: Fibres are SiO₂; chips are Si.
- **B:** False: NaOH + SiO₂ glues the stopper; use rubber.
- **C:** False: Only HF reacts.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about carbon, silicon and their compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Silicon is the main material of optical fibres."},{"key":"b","text":"SiO₂ reacts with hydrochloric acid."},{"key":"c","text":"SiO₂ dissolves in water to form H₂SiO₃."},{"key":"d","text":"Na₂SiO₃ solution can be used as a fire-proofing agent."}]$j$::jsonb, 'engine:C2.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about carbon, silicon and their compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Silicon is the main material of optical fibres."},{"key":"b","text":"SiO₂ reacts with hydrochloric acid."},{"key":"c","text":"SiO₂ dissolves in water to form H₂SiO₃."},{"key":"d","text":"Na₂SiO₃ solution can be used as a fire-proofing agent."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Water glass.

Why not the others:
- **A:** False: Fibres are SiO₂; chips are Si.
- **B:** False: Only HF reacts.
- **C:** False: SiO₂ is insoluble in water.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about carbon, silicon and their compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"SiO₂ dissolves in water to form H₂SiO₃."},{"key":"b","text":"SiO₂ reacts with hydrochloric acid."},{"key":"c","text":"Na₂SiO₃ solution can be used as a fire-proofing agent."},{"key":"d","text":"Glass bottles are suitable for storing NaOH with a glass stopper."}]$j$::jsonb, 'engine:C2.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about carbon, silicon and their compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"SiO₂ dissolves in water to form H₂SiO₃."},{"key":"b","text":"SiO₂ reacts with hydrochloric acid."},{"key":"c","text":"Na₂SiO₃ solution can be used as a fire-proofing agent."},{"key":"d","text":"Glass bottles are suitable for storing NaOH with a glass stopper."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Water glass.

Why not the others:
- **A:** False: SiO₂ is insoluble in water.
- **B:** False: Only HF reacts.
- **D:** False: NaOH + SiO₂ glues the stopper; use rubber.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about carbon, silicon and their compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Silicon is the main material of optical fibres."},{"key":"b","text":"Glass bottles are suitable for storing NaOH with a glass stopper."},{"key":"c","text":"SiO₂ reacts with HF."},{"key":"d","text":"SiO₂ reacts with hydrochloric acid."}]$j$::jsonb, 'engine:C2.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about carbon, silicon and their compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Silicon is the main material of optical fibres."},{"key":"b","text":"Glass bottles are suitable for storing NaOH with a glass stopper."},{"key":"c","text":"SiO₂ reacts with HF."},{"key":"d","text":"SiO₂ reacts with hydrochloric acid."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: That is how glass is etched.

Why not the others:
- **A:** False: Fibres are SiO₂; chips are Si.
- **B:** False: NaOH + SiO₂ glues the stopper; use rubber.
- **D:** False: Only HF reacts.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Silicon is used in solar cells and chips."},{"key":"b","text":"Silicon is the main material of optical fibres."},{"key":"c","text":"SiO₂ is used to make optical fibres."},{"key":"d","text":"CO is poisonous because it binds haemoglobin."}]$j$::jsonb, 'engine:C2.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Silicon is used in solar cells and chips."},{"key":"b","text":"Silicon is the main material of optical fibres."},{"key":"c","text":"SiO₂ is used to make optical fibres."},{"key":"d","text":"CO is poisonous because it binds haemoglobin."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Fibres are SiO₂; chips are Si.

Why not the others:
- **A:** True: Semiconductor.
- **C:** True: High transparency.
- **D:** True: Blocks O₂ transport.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Silicon is used in solar cells and chips."},{"key":"b","text":"Na₂SiO₃ solution can be used as a fire-proofing agent."},{"key":"c","text":"SiO₂ reacts with HF."},{"key":"d","text":"SiO₂ dissolves in water to form H₂SiO₃."}]$j$::jsonb, 'engine:C2.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Silicon is used in solar cells and chips."},{"key":"b","text":"Na₂SiO₃ solution can be used as a fire-proofing agent."},{"key":"c","text":"SiO₂ reacts with HF."},{"key":"d","text":"SiO₂ dissolves in water to form H₂SiO₃."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: SiO₂ is insoluble in water.

Why not the others:
- **A:** True: Semiconductor.
- **B:** True: Water glass.
- **C:** True: That is how glass is etched.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"SiO₂ reacts with HF."},{"key":"b","text":"Silicon is used in solar cells and chips."},{"key":"c","text":"Silicon is the main material of optical fibres."},{"key":"d","text":"CO is poisonous because it binds haemoglobin."}]$j$::jsonb, 'engine:C2.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"SiO₂ reacts with HF."},{"key":"b","text":"Silicon is used in solar cells and chips."},{"key":"c","text":"Silicon is the main material of optical fibres."},{"key":"d","text":"CO is poisonous because it binds haemoglobin."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Fibres are SiO₂; chips are Si.

Why not the others:
- **A:** True: That is how glass is etched.
- **B:** True: Semiconductor.
- **D:** True: Blocks O₂ transport.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about carbon, silicon and their compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Silicon is used in solar cells and chips."},{"key":"b","text":"Glass bottles are suitable for storing NaOH with a glass stopper."},{"key":"c","text":"SiO₂ dissolves in water to form H₂SiO₃."},{"key":"d","text":"SiO₂ reacts with hydrochloric acid."}]$j$::jsonb, 'engine:C2.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about carbon, silicon and their compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Silicon is used in solar cells and chips."},{"key":"b","text":"Glass bottles are suitable for storing NaOH with a glass stopper."},{"key":"c","text":"SiO₂ dissolves in water to form H₂SiO₃."},{"key":"d","text":"SiO₂ reacts with hydrochloric acid."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Semiconductor.

Why not the others:
- **B:** False: NaOH + SiO₂ glues the stopper; use rubber.
- **C:** False: SiO₂ is insoluble in water.
- **D:** False: Only HF reacts.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about carbon, silicon and their compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"SiO₂ dissolves in water to form H₂SiO₃."},{"key":"b","text":"SiO₂ reacts with HF."},{"key":"c","text":"Glass bottles are suitable for storing NaOH with a glass stopper."},{"key":"d","text":"SiO₂ reacts with hydrochloric acid."}]$j$::jsonb, 'engine:C2.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about carbon, silicon and their compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"SiO₂ dissolves in water to form H₂SiO₃."},{"key":"b","text":"SiO₂ reacts with HF."},{"key":"c","text":"Glass bottles are suitable for storing NaOH with a glass stopper."},{"key":"d","text":"SiO₂ reacts with hydrochloric acid."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: That is how glass is etched.

Why not the others:
- **A:** False: SiO₂ is insoluble in water.
- **C:** False: NaOH + SiO₂ glues the stopper; use rubber.
- **D:** False: Only HF reacts.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about carbon, silicon and their compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Silicon is the main material of optical fibres."},{"key":"b","text":"Glass bottles are suitable for storing NaOH with a glass stopper."},{"key":"c","text":"SiO₂ reacts with HF."},{"key":"d","text":"SiO₂ dissolves in water to form H₂SiO₃."}]$j$::jsonb, 'engine:C2.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about carbon, silicon and their compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Silicon is the main material of optical fibres."},{"key":"b","text":"Glass bottles are suitable for storing NaOH with a glass stopper."},{"key":"c","text":"SiO₂ reacts with HF."},{"key":"d","text":"SiO₂ dissolves in water to form H₂SiO₃."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: That is how glass is etched.

Why not the others:
- **A:** False: Fibres are SiO₂; chips are Si.
- **B:** False: NaOH + SiO₂ glues the stopper; use rubber.
- **D:** False: SiO₂ is insoluble in water.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about carbon, silicon and their compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Na₂SiO₃ solution can be used as a fire-proofing agent."},{"key":"b","text":"Glass bottles are suitable for storing NaOH with a glass stopper."},{"key":"c","text":"SiO₂ reacts with hydrochloric acid."},{"key":"d","text":"Silicon is the main material of optical fibres."}]$j$::jsonb, 'engine:C2.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about carbon, silicon and their compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Na₂SiO₃ solution can be used as a fire-proofing agent."},{"key":"b","text":"Glass bottles are suitable for storing NaOH with a glass stopper."},{"key":"c","text":"SiO₂ reacts with hydrochloric acid."},{"key":"d","text":"Silicon is the main material of optical fibres."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Water glass.

Why not the others:
- **B:** False: NaOH + SiO₂ glues the stopper; use rubber.
- **C:** False: Only HF reacts.
- **D:** False: Fibres are SiO₂; chips are Si.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"SiO₂ dissolves in water to form H₂SiO₃."},{"key":"b","text":"SiO₂ reacts with HF."},{"key":"c","text":"Silicon is used in solar cells and chips."},{"key":"d","text":"CO is poisonous because it binds haemoglobin."}]$j$::jsonb, 'engine:C2.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"SiO₂ dissolves in water to form H₂SiO₃."},{"key":"b","text":"SiO₂ reacts with HF."},{"key":"c","text":"Silicon is used in solar cells and chips."},{"key":"d","text":"CO is poisonous because it binds haemoglobin."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: SiO₂ is insoluble in water.

Why not the others:
- **B:** True: That is how glass is etched.
- **C:** True: Semiconductor.
- **D:** True: Blocks O₂ transport.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Na₂SiO₃ solution can be used as a fire-proofing agent."},{"key":"b","text":"SiO₂ reacts with HF."},{"key":"c","text":"CO is poisonous because it binds haemoglobin."},{"key":"d","text":"SiO₂ reacts with hydrochloric acid."}]$j$::jsonb, 'engine:C2.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Na₂SiO₃ solution can be used as a fire-proofing agent."},{"key":"b","text":"SiO₂ reacts with HF."},{"key":"c","text":"CO is poisonous because it binds haemoglobin."},{"key":"d","text":"SiO₂ reacts with hydrochloric acid."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Only HF reacts.

Why not the others:
- **A:** True: Water glass.
- **B:** True: That is how glass is etched.
- **C:** True: Blocks O₂ transport.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about carbon, silicon and their compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Na₂SiO₃ solution can be used as a fire-proofing agent."},{"key":"b","text":"Silicon is the main material of optical fibres."},{"key":"c","text":"Glass bottles are suitable for storing NaOH with a glass stopper."},{"key":"d","text":"SiO₂ dissolves in water to form H₂SiO₃."}]$j$::jsonb, 'engine:C2.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about carbon, silicon and their compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Na₂SiO₃ solution can be used as a fire-proofing agent."},{"key":"b","text":"Silicon is the main material of optical fibres."},{"key":"c","text":"Glass bottles are suitable for storing NaOH with a glass stopper."},{"key":"d","text":"SiO₂ dissolves in water to form H₂SiO₃."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Water glass.

Why not the others:
- **B:** False: Fibres are SiO₂; chips are Si.
- **C:** False: NaOH + SiO₂ glues the stopper; use rubber.
- **D:** False: SiO₂ is insoluble in water.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about carbon, silicon and their compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"SiO₂ dissolves in water to form H₂SiO₃."},{"key":"b","text":"Silicon is the main material of optical fibres."},{"key":"c","text":"Glass bottles are suitable for storing NaOH with a glass stopper."},{"key":"d","text":"SiO₂ is used to make optical fibres."}]$j$::jsonb, 'engine:C2.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about carbon, silicon and their compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"SiO₂ dissolves in water to form H₂SiO₃."},{"key":"b","text":"Silicon is the main material of optical fibres."},{"key":"c","text":"Glass bottles are suitable for storing NaOH with a glass stopper."},{"key":"d","text":"SiO₂ is used to make optical fibres."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: High transparency.

Why not the others:
- **A:** False: SiO₂ is insoluble in water.
- **B:** False: Fibres are SiO₂; chips are Si.
- **C:** False: NaOH + SiO₂ glues the stopper; use rubber.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"SiO₂ reacts with hydrochloric acid."},{"key":"b","text":"Silicon is used in solar cells and chips."},{"key":"c","text":"SiO₂ reacts with HF."},{"key":"d","text":"Na₂SiO₃ solution can be used as a fire-proofing agent."}]$j$::jsonb, 'engine:C2.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"SiO₂ reacts with hydrochloric acid."},{"key":"b","text":"Silicon is used in solar cells and chips."},{"key":"c","text":"SiO₂ reacts with HF."},{"key":"d","text":"Na₂SiO₃ solution can be used as a fire-proofing agent."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Only HF reacts.

Why not the others:
- **B:** True: Semiconductor.
- **C:** True: That is how glass is etched.
- **D:** True: Water glass.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"SiO₂ dissolves in water to form H₂SiO₃."},{"key":"b","text":"SiO₂ is used to make optical fibres."},{"key":"c","text":"Na₂SiO₃ solution can be used as a fire-proofing agent."},{"key":"d","text":"CO is poisonous because it binds haemoglobin."}]$j$::jsonb, 'engine:C2.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"SiO₂ dissolves in water to form H₂SiO₃."},{"key":"b","text":"SiO₂ is used to make optical fibres."},{"key":"c","text":"Na₂SiO₃ solution can be used as a fire-proofing agent."},{"key":"d","text":"CO is poisonous because it binds haemoglobin."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: SiO₂ is insoluble in water.

Why not the others:
- **B:** True: High transparency.
- **C:** True: Water glass.
- **D:** True: Blocks O₂ transport.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"SiO₂ reacts with HF."},{"key":"b","text":"Silicon is used in solar cells and chips."},{"key":"c","text":"CO is poisonous because it binds haemoglobin."},{"key":"d","text":"Glass bottles are suitable for storing NaOH with a glass stopper."}]$j$::jsonb, 'engine:C2.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"SiO₂ reacts with HF."},{"key":"b","text":"Silicon is used in solar cells and chips."},{"key":"c","text":"CO is poisonous because it binds haemoglobin."},{"key":"d","text":"Glass bottles are suitable for storing NaOH with a glass stopper."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: NaOH + SiO₂ glues the stopper; use rubber.

Why not the others:
- **A:** True: That is how glass is etched.
- **B:** True: Semiconductor.
- **C:** True: Blocks O₂ transport.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about carbon, silicon and their compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CO is poisonous because it binds haemoglobin."},{"key":"b","text":"Glass bottles are suitable for storing NaOH with a glass stopper."},{"key":"c","text":"Silicon is the main material of optical fibres."},{"key":"d","text":"SiO₂ dissolves in water to form H₂SiO₃."}]$j$::jsonb, 'engine:C2.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about carbon, silicon and their compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"CO is poisonous because it binds haemoglobin."},{"key":"b","text":"Glass bottles are suitable for storing NaOH with a glass stopper."},{"key":"c","text":"Silicon is the main material of optical fibres."},{"key":"d","text":"SiO₂ dissolves in water to form H₂SiO₃."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Blocks O₂ transport.

Why not the others:
- **B:** False: NaOH + SiO₂ glues the stopper; use rubber.
- **C:** False: Fibres are SiO₂; chips are Si.
- **D:** False: SiO₂ is insoluble in water.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"SiO₂ is used to make optical fibres."},{"key":"b","text":"Silicon is used in solar cells and chips."},{"key":"c","text":"SiO₂ reacts with hydrochloric acid."},{"key":"d","text":"CO is poisonous because it binds haemoglobin."}]$j$::jsonb, 'engine:C2.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"SiO₂ is used to make optical fibres."},{"key":"b","text":"Silicon is used in solar cells and chips."},{"key":"c","text":"SiO₂ reacts with hydrochloric acid."},{"key":"d","text":"CO is poisonous because it binds haemoglobin."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Only HF reacts.

Why not the others:
- **A:** True: High transparency.
- **B:** True: Semiconductor.
- **D:** True: Blocks O₂ transport.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many moles of O₂ are needed to burn 2 mol of CH₄ completely?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"8 mol"},{"key":"b","text":"6 mol"},{"key":"c","text":"4 mol"},{"key":"d","text":"2 mol"}]$j$::jsonb, 'engine:C2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many moles of O₂ are needed to burn 2 mol of CH₄ completely?$j$ and x.options = $j$[{"key":"a","text":"8 mol"},{"key":"b","text":"6 mol"},{"key":"c","text":"4 mol"},{"key":"d","text":"2 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$CₓHᵧ + (x + y/4) O₂ → x CO₂ + y/2 H₂O.
x = 1, y = 4: 2 mol O₂ per mol → 4 mol.

Why not the others:
- **A:** That counts O ATOMS; divide by 2 for O₂.
- **B:** Each H₂O uses ½ O₂: y H atoms need y/4 O₂.
- **D:** H also burns: + y/4.

> CₓHᵧ needs x + y/4 mol O₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 mol of C₃H₆ burns completely. What volume of CO₂ forms at STP?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"144 L"},{"key":"b","text":"268.8 L"},{"key":"c","text":"134.4 L"},{"key":"d","text":"44.8 L"}]$j$::jsonb, 'engine:C2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$2 mol of C₃H₆ burns completely. What volume of CO₂ forms at STP?$j$ and x.options = $j$[{"key":"a","text":"144 L"},{"key":"b","text":"268.8 L"},{"key":"c","text":"134.4 L"},{"key":"d","text":"44.8 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$C atoms are conserved: 2 × 3 = 6 mol CO₂.
V = 6 × 22.4 = 134.4 L.

Why not the others:
- **A:** Vm at STP = 22.4 L/mol.
- **B:** A common slip value — recheck each step.
- **D:** Each molecule has 3 C atoms → 3 CO₂.

> CₓHᵧ needs x + y/4 mol O₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 mol of C₃H₈ burns completely. What volume of CO₂ forms at STP?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"22.4 L"},{"key":"b","text":"89.6 L"},{"key":"c","text":"67.2 L"},{"key":"d","text":"72 L"}]$j$::jsonb, 'engine:C2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$1 mol of C₃H₈ burns completely. What volume of CO₂ forms at STP?$j$ and x.options = $j$[{"key":"a","text":"22.4 L"},{"key":"b","text":"89.6 L"},{"key":"c","text":"67.2 L"},{"key":"d","text":"72 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$C atoms are conserved: 1 × 3 = 3 mol CO₂.
V = 3 × 22.4 = 67.2 L.

Why not the others:
- **A:** Each molecule has 3 C atoms → 3 CO₂.
- **B:** That is the water (as if a gas).
- **D:** Vm at STP = 22.4 L/mol.

> CₓHᵧ needs x + y/4 mol O₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many moles of O₂ are needed to burn 1 mol of C₃H₈ completely?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"5 mol"},{"key":"b","text":"7 mol"},{"key":"c","text":"3 mol"},{"key":"d","text":"10 mol"}]$j$::jsonb, 'engine:C2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many moles of O₂ are needed to burn 1 mol of C₃H₈ completely?$j$ and x.options = $j$[{"key":"a","text":"5 mol"},{"key":"b","text":"7 mol"},{"key":"c","text":"3 mol"},{"key":"d","text":"10 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$CₓHᵧ + (x + y/4) O₂ → x CO₂ + y/2 H₂O.
x = 3, y = 8: 5 mol O₂ per mol → 5 mol.

Why not the others:
- **B:** Each H₂O uses ½ O₂: y H atoms need y/4 O₂.
- **C:** H also burns: + y/4.
- **D:** That counts O ATOMS; divide by 2 for O₂.

> CₓHᵧ needs x + y/4 mol O₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many moles of O₂ are needed to burn 2 mol of C₃H₈ completely?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6 mol"},{"key":"b","text":"20 mol"},{"key":"c","text":"10 mol"},{"key":"d","text":"14 mol"}]$j$::jsonb, 'engine:C2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many moles of O₂ are needed to burn 2 mol of C₃H₈ completely?$j$ and x.options = $j$[{"key":"a","text":"6 mol"},{"key":"b","text":"20 mol"},{"key":"c","text":"10 mol"},{"key":"d","text":"14 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$CₓHᵧ + (x + y/4) O₂ → x CO₂ + y/2 H₂O.
x = 3, y = 8: 5 mol O₂ per mol → 10 mol.

Why not the others:
- **A:** H also burns: + y/4.
- **B:** That counts O ATOMS; divide by 2 for O₂.
- **D:** Each H₂O uses ½ O₂: y H atoms need y/4 O₂.

> CₓHᵧ needs x + y/4 mol O₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many moles of O₂ are needed to burn 1 mol of C₂H₄ completely?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6 mol"},{"key":"b","text":"2 mol"},{"key":"c","text":"3 mol"},{"key":"d","text":"4 mol"}]$j$::jsonb, 'engine:C2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many moles of O₂ are needed to burn 1 mol of C₂H₄ completely?$j$ and x.options = $j$[{"key":"a","text":"6 mol"},{"key":"b","text":"2 mol"},{"key":"c","text":"3 mol"},{"key":"d","text":"4 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$CₓHᵧ + (x + y/4) O₂ → x CO₂ + y/2 H₂O.
x = 2, y = 4: 3 mol O₂ per mol → 3 mol.

Why not the others:
- **A:** That counts O ATOMS; divide by 2 for O₂.
- **B:** H also burns: + y/4.
- **D:** Each H₂O uses ½ O₂: y H atoms need y/4 O₂.

> CₓHᵧ needs x + y/4 mol O₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many moles of O₂ are needed to burn 2 mol of C₃H₆ completely?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"9 mol"},{"key":"b","text":"12 mol"},{"key":"c","text":"6 mol"},{"key":"d","text":"18 mol"}]$j$::jsonb, 'engine:C2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many moles of O₂ are needed to burn 2 mol of C₃H₆ completely?$j$ and x.options = $j$[{"key":"a","text":"9 mol"},{"key":"b","text":"12 mol"},{"key":"c","text":"6 mol"},{"key":"d","text":"18 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$CₓHᵧ + (x + y/4) O₂ → x CO₂ + y/2 H₂O.
x = 3, y = 6: 4.5 mol O₂ per mol → 9 mol.

Why not the others:
- **B:** Each H₂O uses ½ O₂: y H atoms need y/4 O₂.
- **C:** H also burns: + y/4.
- **D:** That counts O ATOMS; divide by 2 for O₂.

> CₓHᵧ needs x + y/4 mol O₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 mol of C₂H₆ burns completely. What volume of CO₂ forms at STP?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"134.4 L"},{"key":"b","text":"44.8 L"},{"key":"c","text":"96 L"},{"key":"d","text":"89.6 L"}]$j$::jsonb, 'engine:C2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$2 mol of C₂H₆ burns completely. What volume of CO₂ forms at STP?$j$ and x.options = $j$[{"key":"a","text":"134.4 L"},{"key":"b","text":"44.8 L"},{"key":"c","text":"96 L"},{"key":"d","text":"89.6 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$C atoms are conserved: 2 × 2 = 4 mol CO₂.
V = 4 × 22.4 = 89.6 L.

Why not the others:
- **A:** That is the water (as if a gas).
- **B:** Each molecule has 2 C atoms → 2 CO₂.
- **C:** Vm at STP = 22.4 L/mol.

> CₓHᵧ needs x + y/4 mol O₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 mol of C₂H₂ burns completely. What volume of CO₂ forms at STP?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"96 L"},{"key":"b","text":"44.8 L"},{"key":"c","text":"179.2 L"},{"key":"d","text":"89.6 L"}]$j$::jsonb, 'engine:C2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$2 mol of C₂H₂ burns completely. What volume of CO₂ forms at STP?$j$ and x.options = $j$[{"key":"a","text":"96 L"},{"key":"b","text":"44.8 L"},{"key":"c","text":"179.2 L"},{"key":"d","text":"89.6 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$C atoms are conserved: 2 × 2 = 4 mol CO₂.
V = 4 × 22.4 = 89.6 L.

Why not the others:
- **A:** Vm at STP = 22.4 L/mol.
- **B:** Each molecule has 2 C atoms → 2 CO₂.
- **C:** A common slip value — recheck each step.

> CₓHᵧ needs x + y/4 mol O₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 mol of C₂H₂ burns completely. What volume of CO₂ forms at STP?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"48 L"},{"key":"b","text":"44.8 L"},{"key":"c","text":"22.4 L"},{"key":"d","text":"89.6 L"}]$j$::jsonb, 'engine:C2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$1 mol of C₂H₂ burns completely. What volume of CO₂ forms at STP?$j$ and x.options = $j$[{"key":"a","text":"48 L"},{"key":"b","text":"44.8 L"},{"key":"c","text":"22.4 L"},{"key":"d","text":"89.6 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$C atoms are conserved: 1 × 2 = 2 mol CO₂.
V = 2 × 22.4 = 44.8 L.

Why not the others:
- **A:** Vm at STP = 22.4 L/mol.
- **C:** Each molecule has 2 C atoms → 2 CO₂.
- **D:** A common slip value — recheck each step.

> CₓHᵧ needs x + y/4 mol O₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 mol of C₂H₄ burns completely. What volume of CO₂ forms at STP?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"44.8 L"},{"key":"b","text":"22.4 L"},{"key":"c","text":"89.6 L"},{"key":"d","text":"48 L"}]$j$::jsonb, 'engine:C2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$1 mol of C₂H₄ burns completely. What volume of CO₂ forms at STP?$j$ and x.options = $j$[{"key":"a","text":"44.8 L"},{"key":"b","text":"22.4 L"},{"key":"c","text":"89.6 L"},{"key":"d","text":"48 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$C atoms are conserved: 1 × 2 = 2 mol CO₂.
V = 2 × 22.4 = 44.8 L.

Why not the others:
- **B:** Each molecule has 2 C atoms → 2 CO₂.
- **C:** A common slip value — recheck each step.
- **D:** Vm at STP = 22.4 L/mol.

> CₓHᵧ needs x + y/4 mol O₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many moles of O₂ are needed to burn 2 mol of C₂H₂ completely?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6 mol"},{"key":"b","text":"4 mol"},{"key":"c","text":"10 mol"},{"key":"d","text":"5 mol"}]$j$::jsonb, 'engine:C2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many moles of O₂ are needed to burn 2 mol of C₂H₂ completely?$j$ and x.options = $j$[{"key":"a","text":"6 mol"},{"key":"b","text":"4 mol"},{"key":"c","text":"10 mol"},{"key":"d","text":"5 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$CₓHᵧ + (x + y/4) O₂ → x CO₂ + y/2 H₂O.
x = 2, y = 2: 2.5 mol O₂ per mol → 5 mol.

Why not the others:
- **A:** Each H₂O uses ½ O₂: y H atoms need y/4 O₂.
- **B:** H also burns: + y/4.
- **C:** That counts O ATOMS; divide by 2 for O₂.

> CₓHᵧ needs x + y/4 mol O₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 mol of CH₄ burns completely. What volume of CO₂ forms at STP?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"48 L"},{"key":"b","text":"44.8 L"},{"key":"c","text":"89.6 L"},{"key":"d","text":"22.4 L"}]$j$::jsonb, 'engine:C2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$2 mol of CH₄ burns completely. What volume of CO₂ forms at STP?$j$ and x.options = $j$[{"key":"a","text":"48 L"},{"key":"b","text":"44.8 L"},{"key":"c","text":"89.6 L"},{"key":"d","text":"22.4 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$C atoms are conserved: 2 × 1 = 2 mol CO₂.
V = 2 × 22.4 = 44.8 L.

Why not the others:
- **A:** Vm at STP = 22.4 L/mol.
- **C:** That is the water (as if a gas).
- **D:** A common slip value — recheck each step.

> CₓHᵧ needs x + y/4 mol O₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many moles of O₂ are needed to burn 2 mol of C₂H₆ completely?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"14 mol"},{"key":"b","text":"4 mol"},{"key":"c","text":"10 mol"},{"key":"d","text":"7 mol"}]$j$::jsonb, 'engine:C2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many moles of O₂ are needed to burn 2 mol of C₂H₆ completely?$j$ and x.options = $j$[{"key":"a","text":"14 mol"},{"key":"b","text":"4 mol"},{"key":"c","text":"10 mol"},{"key":"d","text":"7 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$CₓHᵧ + (x + y/4) O₂ → x CO₂ + y/2 H₂O.
x = 2, y = 6: 3.5 mol O₂ per mol → 7 mol.

Why not the others:
- **A:** That counts O ATOMS; divide by 2 for O₂.
- **B:** H also burns: + y/4.
- **C:** Each H₂O uses ½ O₂: y H atoms need y/4 O₂.

> CₓHᵧ needs x + y/4 mol O₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many moles of O₂ are needed to burn 1 mol of CH₄ completely?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1 mol"},{"key":"b","text":"2 mol"},{"key":"c","text":"4 mol"},{"key":"d","text":"3 mol"}]$j$::jsonb, 'engine:C2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many moles of O₂ are needed to burn 1 mol of CH₄ completely?$j$ and x.options = $j$[{"key":"a","text":"1 mol"},{"key":"b","text":"2 mol"},{"key":"c","text":"4 mol"},{"key":"d","text":"3 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$CₓHᵧ + (x + y/4) O₂ → x CO₂ + y/2 H₂O.
x = 1, y = 4: 2 mol O₂ per mol → 2 mol.

Why not the others:
- **A:** H also burns: + y/4.
- **C:** That counts O ATOMS; divide by 2 for O₂.
- **D:** Each H₂O uses ½ O₂: y H atoms need y/4 O₂.

> CₓHᵧ needs x + y/4 mol O₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 mol of C₃H₆ burns completely. What volume of CO₂ forms at STP?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"134.4 L"},{"key":"b","text":"72 L"},{"key":"c","text":"67.2 L"},{"key":"d","text":"22.4 L"}]$j$::jsonb, 'engine:C2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$1 mol of C₃H₆ burns completely. What volume of CO₂ forms at STP?$j$ and x.options = $j$[{"key":"a","text":"134.4 L"},{"key":"b","text":"72 L"},{"key":"c","text":"67.2 L"},{"key":"d","text":"22.4 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$C atoms are conserved: 1 × 3 = 3 mol CO₂.
V = 3 × 22.4 = 67.2 L.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** Vm at STP = 22.4 L/mol.
- **D:** Each molecule has 3 C atoms → 3 CO₂.

> CₓHᵧ needs x + y/4 mol O₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 mol of C₄H₁₀ burns completely. What volume of CO₂ forms at STP?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"224 L"},{"key":"b","text":"44.8 L"},{"key":"c","text":"192 L"},{"key":"d","text":"179.2 L"}]$j$::jsonb, 'engine:C2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$2 mol of C₄H₁₀ burns completely. What volume of CO₂ forms at STP?$j$ and x.options = $j$[{"key":"a","text":"224 L"},{"key":"b","text":"44.8 L"},{"key":"c","text":"192 L"},{"key":"d","text":"179.2 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$C atoms are conserved: 2 × 4 = 8 mol CO₂.
V = 8 × 22.4 = 179.2 L.

Why not the others:
- **A:** That is the water (as if a gas).
- **B:** Each molecule has 4 C atoms → 4 CO₂.
- **C:** Vm at STP = 22.4 L/mol.

> CₓHᵧ needs x + y/4 mol O₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many moles of O₂ are needed to burn 1 mol of C₂H₆ completely?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2 mol"},{"key":"b","text":"5 mol"},{"key":"c","text":"3.5 mol"},{"key":"d","text":"7 mol"}]$j$::jsonb, 'engine:C2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many moles of O₂ are needed to burn 1 mol of C₂H₆ completely?$j$ and x.options = $j$[{"key":"a","text":"2 mol"},{"key":"b","text":"5 mol"},{"key":"c","text":"3.5 mol"},{"key":"d","text":"7 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$CₓHᵧ + (x + y/4) O₂ → x CO₂ + y/2 H₂O.
x = 2, y = 6: 3.5 mol O₂ per mol → 3.5 mol.

Why not the others:
- **A:** H also burns: + y/4.
- **B:** Each H₂O uses ½ O₂: y H atoms need y/4 O₂.
- **D:** That counts O ATOMS; divide by 2 for O₂.

> CₓHᵧ needs x + y/4 mol O₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 mol of C₂H₄ burns completely. What volume of CO₂ forms at STP?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"96 L"},{"key":"b","text":"44.8 L"},{"key":"c","text":"179.2 L"},{"key":"d","text":"89.6 L"}]$j$::jsonb, 'engine:C2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$2 mol of C₂H₄ burns completely. What volume of CO₂ forms at STP?$j$ and x.options = $j$[{"key":"a","text":"96 L"},{"key":"b","text":"44.8 L"},{"key":"c","text":"179.2 L"},{"key":"d","text":"89.6 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$C atoms are conserved: 2 × 2 = 4 mol CO₂.
V = 4 × 22.4 = 89.6 L.

Why not the others:
- **A:** Vm at STP = 22.4 L/mol.
- **B:** Each molecule has 2 C atoms → 2 CO₂.
- **C:** A common slip value — recheck each step.

> CₓHᵧ needs x + y/4 mol O₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 mol of C₄H₁₀ burns completely. What volume of CO₂ forms at STP?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"22.4 L"},{"key":"b","text":"112 L"},{"key":"c","text":"96 L"},{"key":"d","text":"89.6 L"}]$j$::jsonb, 'engine:C2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$1 mol of C₄H₁₀ burns completely. What volume of CO₂ forms at STP?$j$ and x.options = $j$[{"key":"a","text":"22.4 L"},{"key":"b","text":"112 L"},{"key":"c","text":"96 L"},{"key":"d","text":"89.6 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$C atoms are conserved: 1 × 4 = 4 mol CO₂.
V = 4 × 22.4 = 89.6 L.

Why not the others:
- **A:** Each molecule has 4 C atoms → 4 CO₂.
- **B:** That is the water (as if a gas).
- **C:** Vm at STP = 22.4 L/mol.

> CₓHᵧ needs x + y/4 mol O₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many moles of O₂ are needed to burn 1 mol of C₄H₁₀ completely?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"13 mol"},{"key":"b","text":"4 mol"},{"key":"c","text":"6.5 mol"},{"key":"d","text":"9 mol"}]$j$::jsonb, 'engine:C2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many moles of O₂ are needed to burn 1 mol of C₄H₁₀ completely?$j$ and x.options = $j$[{"key":"a","text":"13 mol"},{"key":"b","text":"4 mol"},{"key":"c","text":"6.5 mol"},{"key":"d","text":"9 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$CₓHᵧ + (x + y/4) O₂ → x CO₂ + y/2 H₂O.
x = 4, y = 10: 6.5 mol O₂ per mol → 6.5 mol.

Why not the others:
- **A:** That counts O ATOMS; divide by 2 for O₂.
- **B:** H also burns: + y/4.
- **D:** Each H₂O uses ½ O₂: y H atoms need y/4 O₂.

> CₓHᵧ needs x + y/4 mol O₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many moles of O₂ are needed to burn 2 mol of C₄H₁₀ completely?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"13 mol"},{"key":"b","text":"18 mol"},{"key":"c","text":"8 mol"},{"key":"d","text":"26 mol"}]$j$::jsonb, 'engine:C2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many moles of O₂ are needed to burn 2 mol of C₄H₁₀ completely?$j$ and x.options = $j$[{"key":"a","text":"13 mol"},{"key":"b","text":"18 mol"},{"key":"c","text":"8 mol"},{"key":"d","text":"26 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$CₓHᵧ + (x + y/4) O₂ → x CO₂ + y/2 H₂O.
x = 4, y = 10: 6.5 mol O₂ per mol → 13 mol.

Why not the others:
- **B:** Each H₂O uses ½ O₂: y H atoms need y/4 O₂.
- **C:** H also burns: + y/4.
- **D:** That counts O ATOMS; divide by 2 for O₂.

> CₓHᵧ needs x + y/4 mol O₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many moles of O₂ are needed to burn 1 mol of C₃H₆ completely?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"9 mol"},{"key":"b","text":"4.5 mol"},{"key":"c","text":"3 mol"},{"key":"d","text":"6 mol"}]$j$::jsonb, 'engine:C2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many moles of O₂ are needed to burn 1 mol of C₃H₆ completely?$j$ and x.options = $j$[{"key":"a","text":"9 mol"},{"key":"b","text":"4.5 mol"},{"key":"c","text":"3 mol"},{"key":"d","text":"6 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$CₓHᵧ + (x + y/4) O₂ → x CO₂ + y/2 H₂O.
x = 3, y = 6: 4.5 mol O₂ per mol → 4.5 mol.

Why not the others:
- **A:** That counts O ATOMS; divide by 2 for O₂.
- **C:** H also burns: + y/4.
- **D:** Each H₂O uses ½ O₂: y H atoms need y/4 O₂.

> CₓHᵧ needs x + y/4 mol O₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many moles of O₂ are needed to burn 2 mol of C₂H₄ completely?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"8 mol"},{"key":"b","text":"4 mol"},{"key":"c","text":"12 mol"},{"key":"d","text":"6 mol"}]$j$::jsonb, 'engine:C2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many moles of O₂ are needed to burn 2 mol of C₂H₄ completely?$j$ and x.options = $j$[{"key":"a","text":"8 mol"},{"key":"b","text":"4 mol"},{"key":"c","text":"12 mol"},{"key":"d","text":"6 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$CₓHᵧ + (x + y/4) O₂ → x CO₂ + y/2 H₂O.
x = 2, y = 4: 3 mol O₂ per mol → 6 mol.

Why not the others:
- **A:** Each H₂O uses ½ O₂: y H atoms need y/4 O₂.
- **B:** H also burns: + y/4.
- **C:** That counts O ATOMS; divide by 2 for O₂.

> CₓHᵧ needs x + y/4 mol O₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about everyday organic substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Glucose can be hydrolysed."},{"key":"b","text":"Proteins contain only C, H and O."},{"key":"c","text":"Fats are polymers."},{"key":"d","text":"75% ethanol is used to disinfect."}]$j$::jsonb, 'engine:C2.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about everyday organic substances is correct?$j$ and x.options = $j$[{"key":"a","text":"Glucose can be hydrolysed."},{"key":"b","text":"Proteins contain only C, H and O."},{"key":"c","text":"Fats are polymers."},{"key":"d","text":"75% ethanol is used to disinfect."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Denatures proteins of microbes.

Why not the others:
- **A:** False: It is a monosaccharide.
- **B:** False: Also N (and S…).
- **C:** False: Fats are not polymers (small molecules).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about everyday organic substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Fats are polymers."},{"key":"b","text":"PVC and polyethylene are made by addition polymerisation."},{"key":"c","text":"Starch and cellulose are isomers."},{"key":"d","text":"Glucose can be hydrolysed."}]$j$::jsonb, 'engine:C2.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about everyday organic substances is correct?$j$ and x.options = $j$[{"key":"a","text":"Fats are polymers."},{"key":"b","text":"PVC and polyethylene are made by addition polymerisation."},{"key":"c","text":"Starch and cellulose are isomers."},{"key":"d","text":"Glucose can be hydrolysed."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: From C=C monomers.

Why not the others:
- **A:** False: Fats are not polymers (small molecules).
- **C:** False: n differs: not the same formula.
- **D:** False: It is a monosaccharide.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Oils and fats are hydrolysed in NaOH to make soap."},{"key":"b","text":"Fats are polymers."},{"key":"c","text":"75% ethanol is used to disinfect."},{"key":"d","text":"PVC and polyethylene are made by addition polymerisation."}]$j$::jsonb, 'engine:C2.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Oils and fats are hydrolysed in NaOH to make soap."},{"key":"b","text":"Fats are polymers."},{"key":"c","text":"75% ethanol is used to disinfect."},{"key":"d","text":"PVC and polyethylene are made by addition polymerisation."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Fats are not polymers (small molecules).

Why not the others:
- **A:** True: Saponification.
- **C:** True: Denatures proteins of microbes.
- **D:** True: From C=C monomers.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about everyday organic substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Glucose can be hydrolysed."},{"key":"b","text":"Fats are polymers."},{"key":"c","text":"PVC and polyethylene are made by addition polymerisation."},{"key":"d","text":"Proteins contain only C, H and O."}]$j$::jsonb, 'engine:C2.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about everyday organic substances is correct?$j$ and x.options = $j$[{"key":"a","text":"Glucose can be hydrolysed."},{"key":"b","text":"Fats are polymers."},{"key":"c","text":"PVC and polyethylene are made by addition polymerisation."},{"key":"d","text":"Proteins contain only C, H and O."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: From C=C monomers.

Why not the others:
- **A:** False: It is a monosaccharide.
- **B:** False: Fats are not polymers (small molecules).
- **D:** False: Also N (and S…).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"PVC and polyethylene are made by addition polymerisation."},{"key":"b","text":"Starch and cellulose are isomers."},{"key":"c","text":"Starch turns iodine solution blue."},{"key":"d","text":"Oils and fats are hydrolysed in NaOH to make soap."}]$j$::jsonb, 'engine:C2.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"PVC and polyethylene are made by addition polymerisation."},{"key":"b","text":"Starch and cellulose are isomers."},{"key":"c","text":"Starch turns iodine solution blue."},{"key":"d","text":"Oils and fats are hydrolysed in NaOH to make soap."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: n differs: not the same formula.

Why not the others:
- **A:** True: From C=C monomers.
- **C:** True: Starch test.
- **D:** True: Saponification.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about everyday organic substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Fats are polymers."},{"key":"b","text":"Glucose can be hydrolysed."},{"key":"c","text":"Proteins coagulate when heated or in heavy-metal salts."},{"key":"d","text":"Proteins contain only C, H and O."}]$j$::jsonb, 'engine:C2.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about everyday organic substances is correct?$j$ and x.options = $j$[{"key":"a","text":"Fats are polymers."},{"key":"b","text":"Glucose can be hydrolysed."},{"key":"c","text":"Proteins coagulate when heated or in heavy-metal salts."},{"key":"d","text":"Proteins contain only C, H and O."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Denaturation.

Why not the others:
- **A:** False: Fats are not polymers (small molecules).
- **B:** False: It is a monosaccharide.
- **D:** False: Also N (and S…).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about everyday organic substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Oils and fats are hydrolysed in NaOH to make soap."},{"key":"b","text":"Proteins contain only C, H and O."},{"key":"c","text":"Fats are polymers."},{"key":"d","text":"Glucose can be hydrolysed."}]$j$::jsonb, 'engine:C2.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about everyday organic substances is correct?$j$ and x.options = $j$[{"key":"a","text":"Oils and fats are hydrolysed in NaOH to make soap."},{"key":"b","text":"Proteins contain only C, H and O."},{"key":"c","text":"Fats are polymers."},{"key":"d","text":"Glucose can be hydrolysed."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Saponification.

Why not the others:
- **B:** False: Also N (and S…).
- **C:** False: Fats are not polymers (small molecules).
- **D:** False: It is a monosaccharide.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"75% ethanol is used to disinfect."},{"key":"b","text":"PVC and polyethylene are made by addition polymerisation."},{"key":"c","text":"Fats are polymers."},{"key":"d","text":"Starch turns iodine solution blue."}]$j$::jsonb, 'engine:C2.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"75% ethanol is used to disinfect."},{"key":"b","text":"PVC and polyethylene are made by addition polymerisation."},{"key":"c","text":"Fats are polymers."},{"key":"d","text":"Starch turns iodine solution blue."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Fats are not polymers (small molecules).

Why not the others:
- **A:** True: Denatures proteins of microbes.
- **B:** True: From C=C monomers.
- **D:** True: Starch test.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about everyday organic substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Fats are polymers."},{"key":"b","text":"Starch turns iodine solution blue."},{"key":"c","text":"Glucose can be hydrolysed."},{"key":"d","text":"Starch and cellulose are isomers."}]$j$::jsonb, 'engine:C2.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about everyday organic substances is correct?$j$ and x.options = $j$[{"key":"a","text":"Fats are polymers."},{"key":"b","text":"Starch turns iodine solution blue."},{"key":"c","text":"Glucose can be hydrolysed."},{"key":"d","text":"Starch and cellulose are isomers."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Starch test.

Why not the others:
- **A:** False: Fats are not polymers (small molecules).
- **C:** False: It is a monosaccharide.
- **D:** False: n differs: not the same formula.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about everyday organic substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Glucose can be hydrolysed."},{"key":"b","text":"Fats are polymers."},{"key":"c","text":"Oils and fats are hydrolysed in NaOH to make soap."},{"key":"d","text":"Starch and cellulose are isomers."}]$j$::jsonb, 'engine:C2.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about everyday organic substances is correct?$j$ and x.options = $j$[{"key":"a","text":"Glucose can be hydrolysed."},{"key":"b","text":"Fats are polymers."},{"key":"c","text":"Oils and fats are hydrolysed in NaOH to make soap."},{"key":"d","text":"Starch and cellulose are isomers."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Saponification.

Why not the others:
- **A:** False: It is a monosaccharide.
- **B:** False: Fats are not polymers (small molecules).
- **D:** False: n differs: not the same formula.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Proteins coagulate when heated or in heavy-metal salts."},{"key":"b","text":"Fats are polymers."},{"key":"c","text":"Starch turns iodine solution blue."},{"key":"d","text":"75% ethanol is used to disinfect."}]$j$::jsonb, 'engine:C2.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Proteins coagulate when heated or in heavy-metal salts."},{"key":"b","text":"Fats are polymers."},{"key":"c","text":"Starch turns iodine solution blue."},{"key":"d","text":"75% ethanol is used to disinfect."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Fats are not polymers (small molecules).

Why not the others:
- **A:** True: Denaturation.
- **C:** True: Starch test.
- **D:** True: Denatures proteins of microbes.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Glucose can be hydrolysed."},{"key":"b","text":"PVC and polyethylene are made by addition polymerisation."},{"key":"c","text":"Oils and fats are hydrolysed in NaOH to make soap."},{"key":"d","text":"Starch turns iodine solution blue."}]$j$::jsonb, 'engine:C2.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Glucose can be hydrolysed."},{"key":"b","text":"PVC and polyethylene are made by addition polymerisation."},{"key":"c","text":"Oils and fats are hydrolysed in NaOH to make soap."},{"key":"d","text":"Starch turns iodine solution blue."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: It is a monosaccharide.

Why not the others:
- **B:** True: From C=C monomers.
- **C:** True: Saponification.
- **D:** True: Starch test.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Proteins contain only C, H and O."},{"key":"b","text":"Oils and fats are hydrolysed in NaOH to make soap."},{"key":"c","text":"PVC and polyethylene are made by addition polymerisation."},{"key":"d","text":"Starch turns iodine solution blue."}]$j$::jsonb, 'engine:C2.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Proteins contain only C, H and O."},{"key":"b","text":"Oils and fats are hydrolysed in NaOH to make soap."},{"key":"c","text":"PVC and polyethylene are made by addition polymerisation."},{"key":"d","text":"Starch turns iodine solution blue."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Also N (and S…).

Why not the others:
- **B:** True: Saponification.
- **C:** True: From C=C monomers.
- **D:** True: Starch test.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about everyday organic substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Fats are polymers."},{"key":"b","text":"Proteins contain only C, H and O."},{"key":"c","text":"Starch and cellulose are isomers."},{"key":"d","text":"Starch turns iodine solution blue."}]$j$::jsonb, 'engine:C2.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about everyday organic substances is correct?$j$ and x.options = $j$[{"key":"a","text":"Fats are polymers."},{"key":"b","text":"Proteins contain only C, H and O."},{"key":"c","text":"Starch and cellulose are isomers."},{"key":"d","text":"Starch turns iodine solution blue."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Starch test.

Why not the others:
- **A:** False: Fats are not polymers (small molecules).
- **B:** False: Also N (and S…).
- **C:** False: n differs: not the same formula.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"PVC and polyethylene are made by addition polymerisation."},{"key":"b","text":"Proteins coagulate when heated or in heavy-metal salts."},{"key":"c","text":"Starch and cellulose are isomers."},{"key":"d","text":"Oils and fats are hydrolysed in NaOH to make soap."}]$j$::jsonb, 'engine:C2.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"PVC and polyethylene are made by addition polymerisation."},{"key":"b","text":"Proteins coagulate when heated or in heavy-metal salts."},{"key":"c","text":"Starch and cellulose are isomers."},{"key":"d","text":"Oils and fats are hydrolysed in NaOH to make soap."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: n differs: not the same formula.

Why not the others:
- **A:** True: From C=C monomers.
- **B:** True: Denaturation.
- **D:** True: Saponification.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Proteins contain only C, H and O."},{"key":"b","text":"75% ethanol is used to disinfect."},{"key":"c","text":"Proteins coagulate when heated or in heavy-metal salts."},{"key":"d","text":"PVC and polyethylene are made by addition polymerisation."}]$j$::jsonb, 'engine:C2.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Proteins contain only C, H and O."},{"key":"b","text":"75% ethanol is used to disinfect."},{"key":"c","text":"Proteins coagulate when heated or in heavy-metal salts."},{"key":"d","text":"PVC and polyethylene are made by addition polymerisation."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Also N (and S…).

Why not the others:
- **B:** True: Denatures proteins of microbes.
- **C:** True: Denaturation.
- **D:** True: From C=C monomers.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Starch and cellulose are isomers."},{"key":"b","text":"75% ethanol is used to disinfect."},{"key":"c","text":"Proteins coagulate when heated or in heavy-metal salts."},{"key":"d","text":"Oils and fats are hydrolysed in NaOH to make soap."}]$j$::jsonb, 'engine:C2.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Starch and cellulose are isomers."},{"key":"b","text":"75% ethanol is used to disinfect."},{"key":"c","text":"Proteins coagulate when heated or in heavy-metal salts."},{"key":"d","text":"Oils and fats are hydrolysed in NaOH to make soap."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: n differs: not the same formula.

Why not the others:
- **B:** True: Denatures proteins of microbes.
- **C:** True: Denaturation.
- **D:** True: Saponification.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about everyday organic substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Oils and fats are hydrolysed in NaOH to make soap."},{"key":"b","text":"Proteins contain only C, H and O."},{"key":"c","text":"Fats are polymers."},{"key":"d","text":"Starch and cellulose are isomers."}]$j$::jsonb, 'engine:C2.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about everyday organic substances is correct?$j$ and x.options = $j$[{"key":"a","text":"Oils and fats are hydrolysed in NaOH to make soap."},{"key":"b","text":"Proteins contain only C, H and O."},{"key":"c","text":"Fats are polymers."},{"key":"d","text":"Starch and cellulose are isomers."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Saponification.

Why not the others:
- **B:** False: Also N (and S…).
- **C:** False: Fats are not polymers (small molecules).
- **D:** False: n differs: not the same formula.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about everyday organic substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Starch and cellulose are isomers."},{"key":"b","text":"Glucose can be hydrolysed."},{"key":"c","text":"Proteins coagulate when heated or in heavy-metal salts."},{"key":"d","text":"Proteins contain only C, H and O."}]$j$::jsonb, 'engine:C2.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about everyday organic substances is correct?$j$ and x.options = $j$[{"key":"a","text":"Starch and cellulose are isomers."},{"key":"b","text":"Glucose can be hydrolysed."},{"key":"c","text":"Proteins coagulate when heated or in heavy-metal salts."},{"key":"d","text":"Proteins contain only C, H and O."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Denaturation.

Why not the others:
- **A:** False: n differs: not the same formula.
- **B:** False: It is a monosaccharide.
- **D:** False: Also N (and S…).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Starch turns iodine solution blue."},{"key":"b","text":"75% ethanol is used to disinfect."},{"key":"c","text":"Glucose can be hydrolysed."},{"key":"d","text":"Proteins coagulate when heated or in heavy-metal salts."}]$j$::jsonb, 'engine:C2.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Starch turns iodine solution blue."},{"key":"b","text":"75% ethanol is used to disinfect."},{"key":"c","text":"Glucose can be hydrolysed."},{"key":"d","text":"Proteins coagulate when heated or in heavy-metal salts."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: It is a monosaccharide.

Why not the others:
- **A:** True: Starch test.
- **B:** True: Denatures proteins of microbes.
- **D:** True: Denaturation.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about everyday organic substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Starch turns iodine solution blue."},{"key":"b","text":"Proteins contain only C, H and O."},{"key":"c","text":"Glucose can be hydrolysed."},{"key":"d","text":"Fats are polymers."}]$j$::jsonb, 'engine:C2.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about everyday organic substances is correct?$j$ and x.options = $j$[{"key":"a","text":"Starch turns iodine solution blue."},{"key":"b","text":"Proteins contain only C, H and O."},{"key":"c","text":"Glucose can be hydrolysed."},{"key":"d","text":"Fats are polymers."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Starch test.

Why not the others:
- **B:** False: Also N (and S…).
- **C:** False: It is a monosaccharide.
- **D:** False: Fats are not polymers (small molecules).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about everyday organic substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Starch and cellulose are isomers."},{"key":"b","text":"Glucose can be hydrolysed."},{"key":"c","text":"Proteins contain only C, H and O."},{"key":"d","text":"Oils and fats are hydrolysed in NaOH to make soap."}]$j$::jsonb, 'engine:C2.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about everyday organic substances is correct?$j$ and x.options = $j$[{"key":"a","text":"Starch and cellulose are isomers."},{"key":"b","text":"Glucose can be hydrolysed."},{"key":"c","text":"Proteins contain only C, H and O."},{"key":"d","text":"Oils and fats are hydrolysed in NaOH to make soap."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Saponification.

Why not the others:
- **A:** False: n differs: not the same formula.
- **B:** False: It is a monosaccharide.
- **C:** False: Also N (and S…).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about everyday organic substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Fats are polymers."},{"key":"b","text":"75% ethanol is used to disinfect."},{"key":"c","text":"Starch and cellulose are isomers."},{"key":"d","text":"Proteins contain only C, H and O."}]$j$::jsonb, 'engine:C2.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about everyday organic substances is correct?$j$ and x.options = $j$[{"key":"a","text":"Fats are polymers."},{"key":"b","text":"75% ethanol is used to disinfect."},{"key":"c","text":"Starch and cellulose are isomers."},{"key":"d","text":"Proteins contain only C, H and O."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Denatures proteins of microbes.

Why not the others:
- **A:** False: Fats are not polymers (small molecules).
- **C:** False: n differs: not the same formula.
- **D:** False: Also N (and S…).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about everyday organic substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Proteins contain only C, H and O."},{"key":"b","text":"Starch turns iodine solution blue."},{"key":"c","text":"Starch and cellulose are isomers."},{"key":"d","text":"Glucose can be hydrolysed."}]$j$::jsonb, 'engine:C2.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about everyday organic substances is correct?$j$ and x.options = $j$[{"key":"a","text":"Proteins contain only C, H and O."},{"key":"b","text":"Starch turns iodine solution blue."},{"key":"c","text":"Starch and cellulose are isomers."},{"key":"d","text":"Glucose can be hydrolysed."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Starch test.

Why not the others:
- **A:** False: Also N (and S…).
- **C:** False: n differs: not the same formula.
- **D:** False: It is a monosaccharide.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"75% ethanol is used to disinfect."},{"key":"b","text":"Proteins coagulate when heated or in heavy-metal salts."},{"key":"c","text":"Fats are polymers."},{"key":"d","text":"PVC and polyethylene are made by addition polymerisation."}]$j$::jsonb, 'engine:C2.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"75% ethanol is used to disinfect."},{"key":"b","text":"Proteins coagulate when heated or in heavy-metal salts."},{"key":"c","text":"Fats are polymers."},{"key":"d","text":"PVC and polyethylene are made by addition polymerisation."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Fats are not polymers (small molecules).

Why not the others:
- **A:** True: Denatures proteins of microbes.
- **B:** True: Denaturation.
- **D:** True: From C=C monomers.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about everyday organic substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Proteins coagulate when heated or in heavy-metal salts."},{"key":"b","text":"Fats are polymers."},{"key":"c","text":"Glucose can be hydrolysed."},{"key":"d","text":"Starch and cellulose are isomers."}]$j$::jsonb, 'engine:C2.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about everyday organic substances is correct?$j$ and x.options = $j$[{"key":"a","text":"Proteins coagulate when heated or in heavy-metal salts."},{"key":"b","text":"Fats are polymers."},{"key":"c","text":"Glucose can be hydrolysed."},{"key":"d","text":"Starch and cellulose are isomers."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Denaturation.

Why not the others:
- **B:** False: Fats are not polymers (small molecules).
- **C:** False: It is a monosaccharide.
- **D:** False: n differs: not the same formula.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Proteins coagulate when heated or in heavy-metal salts."},{"key":"b","text":"Fats are polymers."},{"key":"c","text":"Oils and fats are hydrolysed in NaOH to make soap."},{"key":"d","text":"PVC and polyethylene are made by addition polymerisation."}]$j$::jsonb, 'engine:C2.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Proteins coagulate when heated or in heavy-metal salts."},{"key":"b","text":"Fats are polymers."},{"key":"c","text":"Oils and fats are hydrolysed in NaOH to make soap."},{"key":"d","text":"PVC and polyethylene are made by addition polymerisation."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Fats are not polymers (small molecules).

Why not the others:
- **A:** True: Denaturation.
- **C:** True: Saponification.
- **D:** True: From C=C monomers.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"PVC and polyethylene are made by addition polymerisation."},{"key":"b","text":"75% ethanol is used to disinfect."},{"key":"c","text":"Starch and cellulose are isomers."},{"key":"d","text":"Proteins coagulate when heated or in heavy-metal salts."}]$j$::jsonb, 'engine:C2.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"PVC and polyethylene are made by addition polymerisation."},{"key":"b","text":"75% ethanol is used to disinfect."},{"key":"c","text":"Starch and cellulose are isomers."},{"key":"d","text":"Proteins coagulate when heated or in heavy-metal salts."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: n differs: not the same formula.

Why not the others:
- **A:** True: From C=C monomers.
- **B:** True: Denatures proteins of microbes.
- **D:** True: Denaturation.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Proteins coagulate when heated or in heavy-metal salts."},{"key":"b","text":"Glucose can be hydrolysed."},{"key":"c","text":"PVC and polyethylene are made by addition polymerisation."},{"key":"d","text":"Oils and fats are hydrolysed in NaOH to make soap."}]$j$::jsonb, 'engine:C2.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Proteins coagulate when heated or in heavy-metal salts."},{"key":"b","text":"Glucose can be hydrolysed."},{"key":"c","text":"PVC and polyethylene are made by addition polymerisation."},{"key":"d","text":"Oils and fats are hydrolysed in NaOH to make soap."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: It is a monosaccharide.

Why not the others:
- **A:** True: Denaturation.
- **C:** True: From C=C monomers.
- **D:** True: Saponification.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about everyday organic substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"PVC and polyethylene are made by addition polymerisation."},{"key":"b","text":"Proteins contain only C, H and O."},{"key":"c","text":"Starch and cellulose are isomers."},{"key":"d","text":"Fats are polymers."}]$j$::jsonb, 'engine:C2.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about everyday organic substances is correct?$j$ and x.options = $j$[{"key":"a","text":"PVC and polyethylene are made by addition polymerisation."},{"key":"b","text":"Proteins contain only C, H and O."},{"key":"c","text":"Starch and cellulose are isomers."},{"key":"d","text":"Fats are polymers."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: From C=C monomers.

Why not the others:
- **B:** False: Also N (and S…).
- **C:** False: n differs: not the same formula.
- **D:** False: Fats are not polymers (small molecules).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair has the SAME type of bonding and the same type of solid?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CO₂ and H₂O"},{"key":"b","text":"Diamond and C₆₀"},{"key":"c","text":"NaOH and H₂O"},{"key":"d","text":"SiO₂ and CO₂"}]$j$::jsonb, 'engine:C3.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair has the SAME type of bonding and the same type of solid?$j$ and x.options = $j$[{"key":"a","text":"CO₂ and H₂O"},{"key":"b","text":"Diamond and C₆₀"},{"key":"c","text":"NaOH and H₂O"},{"key":"d","text":"SiO₂ and CO₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Both covalent, molecular solids.

Why not the others:
- **B:** False: Network vs molecular.
- **C:** False: NaOH has ionic bonds.
- **D:** False: SiO₂ is a network solid; CO₂ molecular.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair has the SAME type of bonding and the same type of solid?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Diamond and C₆₀"},{"key":"b","text":"CO₂ and H₂O"},{"key":"c","text":"MgO and CO"},{"key":"d","text":"NaOH and H₂O"}]$j$::jsonb, 'engine:C3.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair has the SAME type of bonding and the same type of solid?$j$ and x.options = $j$[{"key":"a","text":"Diamond and C₆₀"},{"key":"b","text":"CO₂ and H₂O"},{"key":"c","text":"MgO and CO"},{"key":"d","text":"NaOH and H₂O"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Both covalent, molecular solids.

Why not the others:
- **A:** False: Network vs molecular.
- **C:** False: Ionic vs covalent.
- **D:** False: NaOH has ionic bonds.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair has the SAME type of bonding and the same type of solid?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NaCl and HCl"},{"key":"b","text":"SiO₂ and CO₂"},{"key":"c","text":"Diamond and C₆₀"},{"key":"d","text":"NaCl and KBr"}]$j$::jsonb, 'engine:C3.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair has the SAME type of bonding and the same type of solid?$j$ and x.options = $j$[{"key":"a","text":"NaCl and HCl"},{"key":"b","text":"SiO₂ and CO₂"},{"key":"c","text":"Diamond and C₆₀"},{"key":"d","text":"NaCl and KBr"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Both ionic.

Why not the others:
- **A:** False: Ionic vs covalent.
- **B:** False: SiO₂ is a network solid; CO₂ molecular.
- **C:** False: Network vs molecular.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair has the SAME type of bonding and the same type of solid?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NaOH and H₂O"},{"key":"b","text":"SiO₂ and CO₂"},{"key":"c","text":"MgO and CO"},{"key":"d","text":"NaCl and KBr"}]$j$::jsonb, 'engine:C3.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair has the SAME type of bonding and the same type of solid?$j$ and x.options = $j$[{"key":"a","text":"NaOH and H₂O"},{"key":"b","text":"SiO₂ and CO₂"},{"key":"c","text":"MgO and CO"},{"key":"d","text":"NaCl and KBr"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Both ionic.

Why not the others:
- **A:** False: NaOH has ionic bonds.
- **B:** False: SiO₂ is a network solid; CO₂ molecular.
- **C:** False: Ionic vs covalent.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair has the SAME type of bonding and the same type of solid?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NaCl and HCl"},{"key":"b","text":"Diamond and C₆₀"},{"key":"c","text":"MgO and CO"},{"key":"d","text":"CO₂ and H₂O"}]$j$::jsonb, 'engine:C3.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair has the SAME type of bonding and the same type of solid?$j$ and x.options = $j$[{"key":"a","text":"NaCl and HCl"},{"key":"b","text":"Diamond and C₆₀"},{"key":"c","text":"MgO and CO"},{"key":"d","text":"CO₂ and H₂O"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Both covalent, molecular solids.

Why not the others:
- **A:** False: Ionic vs covalent.
- **B:** False: Network vs molecular.
- **C:** False: Ionic vs covalent.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair has the SAME type of bonding and the same type of solid?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NaCl and KBr"},{"key":"b","text":"NaCl and HCl"},{"key":"c","text":"MgO and CO"},{"key":"d","text":"NaOH and H₂O"}]$j$::jsonb, 'engine:C3.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair has the SAME type of bonding and the same type of solid?$j$ and x.options = $j$[{"key":"a","text":"NaCl and KBr"},{"key":"b","text":"NaCl and HCl"},{"key":"c","text":"MgO and CO"},{"key":"d","text":"NaOH and H₂O"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Both ionic.

Why not the others:
- **B:** False: Ionic vs covalent.
- **C:** False: Ionic vs covalent.
- **D:** False: NaOH has ionic bonds.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair has the SAME type of bonding and the same type of solid?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CO₂ and H₂O"},{"key":"b","text":"NaCl and HCl"},{"key":"c","text":"NaOH and H₂O"},{"key":"d","text":"MgO and CO"}]$j$::jsonb, 'engine:C3.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair has the SAME type of bonding and the same type of solid?$j$ and x.options = $j$[{"key":"a","text":"CO₂ and H₂O"},{"key":"b","text":"NaCl and HCl"},{"key":"c","text":"NaOH and H₂O"},{"key":"d","text":"MgO and CO"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Both covalent, molecular solids.

Why not the others:
- **B:** False: Ionic vs covalent.
- **C:** False: NaOH has ionic bonds.
- **D:** False: Ionic vs covalent.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair has the SAME type of bonding and the same type of solid?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NaCl and HCl"},{"key":"b","text":"SiO₂ and CO₂"},{"key":"c","text":"NaCl and KBr"},{"key":"d","text":"NaOH and H₂O"}]$j$::jsonb, 'engine:C3.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair has the SAME type of bonding and the same type of solid?$j$ and x.options = $j$[{"key":"a","text":"NaCl and HCl"},{"key":"b","text":"SiO₂ and CO₂"},{"key":"c","text":"NaCl and KBr"},{"key":"d","text":"NaOH and H₂O"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Both ionic.

Why not the others:
- **A:** False: Ionic vs covalent.
- **B:** False: SiO₂ is a network solid; CO₂ molecular.
- **D:** False: NaOH has ionic bonds.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair has the SAME type of bonding and the same type of solid?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NaOH and H₂O"},{"key":"b","text":"NaCl and KBr"},{"key":"c","text":"Diamond and C₆₀"},{"key":"d","text":"MgO and CO"}]$j$::jsonb, 'engine:C3.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair has the SAME type of bonding and the same type of solid?$j$ and x.options = $j$[{"key":"a","text":"NaOH and H₂O"},{"key":"b","text":"NaCl and KBr"},{"key":"c","text":"Diamond and C₆₀"},{"key":"d","text":"MgO and CO"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Both ionic.

Why not the others:
- **A:** False: NaOH has ionic bonds.
- **C:** False: Network vs molecular.
- **D:** False: Ionic vs covalent.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair has the SAME type of bonding and the same type of solid?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"SiO₂ and CO₂"},{"key":"b","text":"NaCl and HCl"},{"key":"c","text":"CO₂ and H₂O"},{"key":"d","text":"MgO and CO"}]$j$::jsonb, 'engine:C3.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair has the SAME type of bonding and the same type of solid?$j$ and x.options = $j$[{"key":"a","text":"SiO₂ and CO₂"},{"key":"b","text":"NaCl and HCl"},{"key":"c","text":"CO₂ and H₂O"},{"key":"d","text":"MgO and CO"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Both covalent, molecular solids.

Why not the others:
- **A:** False: SiO₂ is a network solid; CO₂ molecular.
- **B:** False: Ionic vs covalent.
- **D:** False: Ionic vs covalent.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair has the SAME type of bonding and the same type of solid?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"SiO₂ and CO₂"},{"key":"b","text":"Diamond and C₆₀"},{"key":"c","text":"MgO and CO"},{"key":"d","text":"NaCl and KBr"}]$j$::jsonb, 'engine:C3.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair has the SAME type of bonding and the same type of solid?$j$ and x.options = $j$[{"key":"a","text":"SiO₂ and CO₂"},{"key":"b","text":"Diamond and C₆₀"},{"key":"c","text":"MgO and CO"},{"key":"d","text":"NaCl and KBr"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Both ionic.

Why not the others:
- **A:** False: SiO₂ is a network solid; CO₂ molecular.
- **B:** False: Network vs molecular.
- **C:** False: Ionic vs covalent.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair has the SAME type of bonding and the same type of solid?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NaCl and HCl"},{"key":"b","text":"NaCl and KBr"},{"key":"c","text":"MgO and CO"},{"key":"d","text":"Diamond and C₆₀"}]$j$::jsonb, 'engine:C3.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair has the SAME type of bonding and the same type of solid?$j$ and x.options = $j$[{"key":"a","text":"NaCl and HCl"},{"key":"b","text":"NaCl and KBr"},{"key":"c","text":"MgO and CO"},{"key":"d","text":"Diamond and C₆₀"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Both ionic.

Why not the others:
- **A:** False: Ionic vs covalent.
- **C:** False: Ionic vs covalent.
- **D:** False: Network vs molecular.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair has the SAME type of bonding and the same type of solid?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NaCl and HCl"},{"key":"b","text":"Diamond and C₆₀"},{"key":"c","text":"CO₂ and H₂O"},{"key":"d","text":"SiO₂ and CO₂"}]$j$::jsonb, 'engine:C3.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair has the SAME type of bonding and the same type of solid?$j$ and x.options = $j$[{"key":"a","text":"NaCl and HCl"},{"key":"b","text":"Diamond and C₆₀"},{"key":"c","text":"CO₂ and H₂O"},{"key":"d","text":"SiO₂ and CO₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Both covalent, molecular solids.

Why not the others:
- **A:** False: Ionic vs covalent.
- **B:** False: Network vs molecular.
- **D:** False: SiO₂ is a network solid; CO₂ molecular.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair has the SAME type of bonding and the same type of solid?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"SiO₂ and CO₂"},{"key":"b","text":"NaOH and H₂O"},{"key":"c","text":"Diamond and C₆₀"},{"key":"d","text":"NaCl and KBr"}]$j$::jsonb, 'engine:C3.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair has the SAME type of bonding and the same type of solid?$j$ and x.options = $j$[{"key":"a","text":"SiO₂ and CO₂"},{"key":"b","text":"NaOH and H₂O"},{"key":"c","text":"Diamond and C₆₀"},{"key":"d","text":"NaCl and KBr"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Both ionic.

Why not the others:
- **A:** False: SiO₂ is a network solid; CO₂ molecular.
- **B:** False: NaOH has ionic bonds.
- **C:** False: Network vs molecular.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair has the SAME type of bonding and the same type of solid?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"MgO and CO"},{"key":"b","text":"CO₂ and H₂O"},{"key":"c","text":"SiO₂ and CO₂"},{"key":"d","text":"Diamond and C₆₀"}]$j$::jsonb, 'engine:C3.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair has the SAME type of bonding and the same type of solid?$j$ and x.options = $j$[{"key":"a","text":"MgO and CO"},{"key":"b","text":"CO₂ and H₂O"},{"key":"c","text":"SiO₂ and CO₂"},{"key":"d","text":"Diamond and C₆₀"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Both covalent, molecular solids.

Why not the others:
- **A:** False: Ionic vs covalent.
- **C:** False: SiO₂ is a network solid; CO₂ molecular.
- **D:** False: Network vs molecular.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair has the SAME type of bonding and the same type of solid?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Diamond and C₆₀"},{"key":"b","text":"NaCl and KBr"},{"key":"c","text":"NaOH and H₂O"},{"key":"d","text":"NaCl and HCl"}]$j$::jsonb, 'engine:C3.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair has the SAME type of bonding and the same type of solid?$j$ and x.options = $j$[{"key":"a","text":"Diamond and C₆₀"},{"key":"b","text":"NaCl and KBr"},{"key":"c","text":"NaOH and H₂O"},{"key":"d","text":"NaCl and HCl"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Both ionic.

Why not the others:
- **A:** False: Network vs molecular.
- **C:** False: NaOH has ionic bonds.
- **D:** False: Ionic vs covalent.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair has the SAME type of bonding and the same type of solid?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NaCl and HCl"},{"key":"b","text":"SiO₂ and CO₂"},{"key":"c","text":"CO₂ and H₂O"},{"key":"d","text":"NaOH and H₂O"}]$j$::jsonb, 'engine:C3.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair has the SAME type of bonding and the same type of solid?$j$ and x.options = $j$[{"key":"a","text":"NaCl and HCl"},{"key":"b","text":"SiO₂ and CO₂"},{"key":"c","text":"CO₂ and H₂O"},{"key":"d","text":"NaOH and H₂O"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Both covalent, molecular solids.

Why not the others:
- **A:** False: Ionic vs covalent.
- **B:** False: SiO₂ is a network solid; CO₂ molecular.
- **D:** False: NaOH has ionic bonds.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair has the SAME type of bonding and the same type of solid?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"MgO and CO"},{"key":"b","text":"SiO₂ and CO₂"},{"key":"c","text":"NaOH and H₂O"},{"key":"d","text":"CO₂ and H₂O"}]$j$::jsonb, 'engine:C3.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair has the SAME type of bonding and the same type of solid?$j$ and x.options = $j$[{"key":"a","text":"MgO and CO"},{"key":"b","text":"SiO₂ and CO₂"},{"key":"c","text":"NaOH and H₂O"},{"key":"d","text":"CO₂ and H₂O"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Both covalent, molecular solids.

Why not the others:
- **A:** False: Ionic vs covalent.
- **B:** False: SiO₂ is a network solid; CO₂ molecular.
- **C:** False: NaOH has ionic bonds.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair has the SAME type of bonding and the same type of solid?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NaOH and H₂O"},{"key":"b","text":"Diamond and C₆₀"},{"key":"c","text":"CO₂ and H₂O"},{"key":"d","text":"NaCl and HCl"}]$j$::jsonb, 'engine:C3.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair has the SAME type of bonding and the same type of solid?$j$ and x.options = $j$[{"key":"a","text":"NaOH and H₂O"},{"key":"b","text":"Diamond and C₆₀"},{"key":"c","text":"CO₂ and H₂O"},{"key":"d","text":"NaCl and HCl"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Both covalent, molecular solids.

Why not the others:
- **A:** False: NaOH has ionic bonds.
- **B:** False: Network vs molecular.
- **D:** False: Ionic vs covalent.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair has the SAME type of bonding and the same type of solid?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"MgO and CO"},{"key":"b","text":"SiO₂ and CO₂"},{"key":"c","text":"NaCl and HCl"},{"key":"d","text":"NaCl and KBr"}]$j$::jsonb, 'engine:C3.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair has the SAME type of bonding and the same type of solid?$j$ and x.options = $j$[{"key":"a","text":"MgO and CO"},{"key":"b","text":"SiO₂ and CO₂"},{"key":"c","text":"NaCl and HCl"},{"key":"d","text":"NaCl and KBr"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Both ionic.

Why not the others:
- **A:** False: Ionic vs covalent.
- **B:** False: SiO₂ is a network solid; CO₂ molecular.
- **C:** False: Ionic vs covalent.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many shared electron PAIRS (covalent bonds, counting a double bond as 2) are in one C₂H₂ molecule?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"6"},{"key":"c","text":"5"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:C3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many shared electron PAIRS (covalent bonds, counting a double bond as 2) are in one C₂H₂ molecule?$j$ and x.options = $j$[{"key":"a","text":"10"},{"key":"b","text":"6"},{"key":"c","text":"5"},{"key":"d","text":"7"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Draw the structural formula of C₂H₂ and count the lines (= 5).

Why not the others:
- **A:** That counts electrons, not pairs.
- **B:** Draw the structure: count each bond line.
- **D:** Lone pairs are not shared pairs.

> One shared pair = one single bond; double = 2 pairs; triple = 3.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many shared electron PAIRS (covalent bonds, counting a double bond as 2) are in one CH₄ molecule?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"5"},{"key":"c","text":"8"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:C3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many shared electron PAIRS (covalent bonds, counting a double bond as 2) are in one CH₄ molecule?$j$ and x.options = $j$[{"key":"a","text":"4"},{"key":"b","text":"5"},{"key":"c","text":"8"},{"key":"d","text":"6"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Draw the structural formula of CH₄ and count the lines (= 4).

Why not the others:
- **B:** Draw the structure: count each bond line.
- **C:** That counts electrons, not pairs.
- **D:** Lone pairs are not shared pairs.

> One shared pair = one single bond; double = 2 pairs; triple = 3.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many shared electron PAIRS (covalent bonds, counting a double bond as 2) are in one O₂ molecule?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"1"},{"key":"c","text":"2"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:C3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many shared electron PAIRS (covalent bonds, counting a double bond as 2) are in one O₂ molecule?$j$ and x.options = $j$[{"key":"a","text":"4"},{"key":"b","text":"1"},{"key":"c","text":"2"},{"key":"d","text":"3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Draw the structural formula of O₂ and count the lines (= 2).

Why not the others:
- **A:** That counts electrons, not pairs.
- **B:** A common slip value — recheck each step.
- **D:** Draw the structure: count each bond line.

> One shared pair = one single bond; double = 2 pairs; triple = 3.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many shared electron PAIRS (covalent bonds, counting a double bond as 2) are in one C₂H₄ molecule?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"8"},{"key":"c","text":"7"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:C3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many shared electron PAIRS (covalent bonds, counting a double bond as 2) are in one C₂H₄ molecule?$j$ and x.options = $j$[{"key":"a","text":"6"},{"key":"b","text":"8"},{"key":"c","text":"7"},{"key":"d","text":"12"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Draw the structural formula of C₂H₄ and count the lines (= 6).

Why not the others:
- **B:** Lone pairs are not shared pairs.
- **C:** Draw the structure: count each bond line.
- **D:** That counts electrons, not pairs.

> One shared pair = one single bond; double = 2 pairs; triple = 3.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many shared electron PAIRS (covalent bonds, counting a double bond as 2) are in one HCl molecule?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0"},{"key":"b","text":"2"},{"key":"c","text":"3"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:C3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many shared electron PAIRS (covalent bonds, counting a double bond as 2) are in one HCl molecule?$j$ and x.options = $j$[{"key":"a","text":"0"},{"key":"b","text":"2"},{"key":"c","text":"3"},{"key":"d","text":"1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Draw the structural formula of HCl and count the lines (= 1).

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** That counts electrons, not pairs.
- **C:** Lone pairs are not shared pairs.

> One shared pair = one single bond; double = 2 pairs; triple = 3.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many shared electron PAIRS (covalent bonds, counting a double bond as 2) are in one N₂ molecule?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"3"},{"key":"c","text":"6"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:C3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many shared electron PAIRS (covalent bonds, counting a double bond as 2) are in one N₂ molecule?$j$ and x.options = $j$[{"key":"a","text":"5"},{"key":"b","text":"3"},{"key":"c","text":"6"},{"key":"d","text":"4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Draw the structural formula of N₂ and count the lines (= 3).

Why not the others:
- **A:** Lone pairs are not shared pairs.
- **C:** That counts electrons, not pairs.
- **D:** Draw the structure: count each bond line.

> One shared pair = one single bond; double = 2 pairs; triple = 3.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many shared electron PAIRS (covalent bonds, counting a double bond as 2) are in one H₂O molecule?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"4"},{"key":"c","text":"1"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:C3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many shared electron PAIRS (covalent bonds, counting a double bond as 2) are in one H₂O molecule?$j$ and x.options = $j$[{"key":"a","text":"2"},{"key":"b","text":"4"},{"key":"c","text":"1"},{"key":"d","text":"3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Draw the structural formula of H₂O and count the lines (= 2).

Why not the others:
- **B:** That counts electrons, not pairs.
- **C:** A common slip value — recheck each step.
- **D:** Draw the structure: count each bond line.

> One shared pair = one single bond; double = 2 pairs; triple = 3.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many shared electron PAIRS (covalent bonds, counting a double bond as 2) are in one CO₂ molecule?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"5"},{"key":"c","text":"4"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:C3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many shared electron PAIRS (covalent bonds, counting a double bond as 2) are in one CO₂ molecule?$j$ and x.options = $j$[{"key":"a","text":"8"},{"key":"b","text":"5"},{"key":"c","text":"4"},{"key":"d","text":"6"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Draw the structural formula of CO₂ and count the lines (= 4).

Why not the others:
- **A:** That counts electrons, not pairs.
- **B:** Draw the structure: count each bond line.
- **D:** Lone pairs are not shared pairs.

> One shared pair = one single bond; double = 2 pairs; triple = 3.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many shared electron PAIRS (covalent bonds, counting a double bond as 2) are in one NH₃ molecule?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"3"},{"key":"c","text":"4"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:C3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many shared electron PAIRS (covalent bonds, counting a double bond as 2) are in one NH₃ molecule?$j$ and x.options = $j$[{"key":"a","text":"6"},{"key":"b","text":"3"},{"key":"c","text":"4"},{"key":"d","text":"5"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Draw the structural formula of NH₃ and count the lines (= 3).

Why not the others:
- **A:** That counts electrons, not pairs.
- **C:** Draw the structure: count each bond line.
- **D:** Lone pairs are not shared pairs.

> One shared pair = one single bond; double = 2 pairs; triple = 3.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For H₂(g) + I₂(g) ⇌ 2HI(g), the volume is halved at constant temperature. Which is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"the equilibrium shifts right"},{"key":"b","text":"K doubles"},{"key":"c","text":"the equilibrium shifts left"},{"key":"d","text":"the colour darkens but the equilibrium does not shift"}]$j$::jsonb, 'engine:C3.3.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For H₂(g) + I₂(g) ⇌ 2HI(g), the volume is halved at constant temperature. Which is correct?$j$ and x.options = $j$[{"key":"a","text":"the equilibrium shifts right"},{"key":"b","text":"K doubles"},{"key":"c","text":"the equilibrium shifts left"},{"key":"d","text":"the colour darkens but the equilibrium does not shift"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$[I₂] doubles (darker) but the position stays.

Why not the others:
- **A:** 2 mol gas on each side: pressure has no effect on position.
- **B:** K depends only on T.
- **C:** No shift.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which is a weak electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"HF"},{"key":"b","text":"BaSO₄"},{"key":"c","text":"CH₃COONa"},{"key":"d","text":"HNO₃"}]$j$::jsonb, 'engine:C3.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which is a weak electrolyte?$j$ and x.options = $j$[{"key":"a","text":"HF"},{"key":"b","text":"BaSO₄"},{"key":"c","text":"CH₃COONa"},{"key":"d","text":"HNO₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Weak acid.

Why not the others:
- **B:** True: Insoluble but fully ionised.
- **C:** True: Salt.
- **D:** True: Strong acid.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which is a weak electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"BaSO₄"},{"key":"b","text":"HNO₃"},{"key":"c","text":"NH₃·H₂O"},{"key":"d","text":"CH₃COONa"}]$j$::jsonb, 'engine:C3.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which is a weak electrolyte?$j$ and x.options = $j$[{"key":"a","text":"BaSO₄"},{"key":"b","text":"HNO₃"},{"key":"c","text":"NH₃·H₂O"},{"key":"d","text":"CH₃COONa"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Weak base.

Why not the others:
- **A:** True: Insoluble but fully ionised.
- **B:** True: Strong acid.
- **D:** True: Salt.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which is a strong electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"H₂CO₃"},{"key":"b","text":"H₂O"},{"key":"c","text":"NH₃·H₂O"},{"key":"d","text":"HNO₃"}]$j$::jsonb, 'engine:C3.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which is a strong electrolyte?$j$ and x.options = $j$[{"key":"a","text":"H₂CO₃"},{"key":"b","text":"H₂O"},{"key":"c","text":"NH₃·H₂O"},{"key":"d","text":"HNO₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Strong acid.

Why not the others:
- **A:** False: Weak acid.
- **B:** False: Very slightly ionised.
- **C:** False: Weak base.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which is a strong electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NaHCO₃"},{"key":"b","text":"H₂O"},{"key":"c","text":"HF"},{"key":"d","text":"HClO"}]$j$::jsonb, 'engine:C3.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which is a strong electrolyte?$j$ and x.options = $j$[{"key":"a","text":"NaHCO₃"},{"key":"b","text":"H₂O"},{"key":"c","text":"HF"},{"key":"d","text":"HClO"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Salt.

Why not the others:
- **B:** False: Very slightly ionised.
- **C:** False: Weak acid.
- **D:** False: Weak acid.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which is a strong electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"HF"},{"key":"b","text":"H₂CO₃"},{"key":"c","text":"NaHCO₃"},{"key":"d","text":"NH₃·H₂O"}]$j$::jsonb, 'engine:C3.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which is a strong electrolyte?$j$ and x.options = $j$[{"key":"a","text":"HF"},{"key":"b","text":"H₂CO₃"},{"key":"c","text":"NaHCO₃"},{"key":"d","text":"NH₃·H₂O"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Salt.

Why not the others:
- **A:** False: Weak acid.
- **B:** False: Weak acid.
- **D:** False: Weak base.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which is a weak electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"HNO₃"},{"key":"b","text":"H₂CO₃"},{"key":"c","text":"NaHCO₃"},{"key":"d","text":"CH₃COONa"}]$j$::jsonb, 'engine:C3.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which is a weak electrolyte?$j$ and x.options = $j$[{"key":"a","text":"HNO₃"},{"key":"b","text":"H₂CO₃"},{"key":"c","text":"NaHCO₃"},{"key":"d","text":"CH₃COONa"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Weak acid.

Why not the others:
- **A:** True: Strong acid.
- **C:** True: Salt.
- **D:** True: Salt.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which is a weak electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"KOH"},{"key":"b","text":"HNO₃"},{"key":"c","text":"CH₃COONa"},{"key":"d","text":"HClO"}]$j$::jsonb, 'engine:C3.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which is a weak electrolyte?$j$ and x.options = $j$[{"key":"a","text":"KOH"},{"key":"b","text":"HNO₃"},{"key":"c","text":"CH₃COONa"},{"key":"d","text":"HClO"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Weak acid.

Why not the others:
- **A:** True: Strong base.
- **B:** True: Strong acid.
- **C:** True: Salt.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which is a strong electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"KOH"},{"key":"b","text":"H₂CO₃"},{"key":"c","text":"NH₃·H₂O"},{"key":"d","text":"H₂O"}]$j$::jsonb, 'engine:C3.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which is a strong electrolyte?$j$ and x.options = $j$[{"key":"a","text":"KOH"},{"key":"b","text":"H₂CO₃"},{"key":"c","text":"NH₃·H₂O"},{"key":"d","text":"H₂O"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Strong base.

Why not the others:
- **B:** False: Weak acid.
- **C:** False: Weak base.
- **D:** False: Very slightly ionised.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which is a weak electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"HNO₃"},{"key":"b","text":"NaHCO₃"},{"key":"c","text":"HClO"},{"key":"d","text":"CH₃COONa"}]$j$::jsonb, 'engine:C3.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which is a weak electrolyte?$j$ and x.options = $j$[{"key":"a","text":"HNO₃"},{"key":"b","text":"NaHCO₃"},{"key":"c","text":"HClO"},{"key":"d","text":"CH₃COONa"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Weak acid.

Why not the others:
- **A:** True: Strong acid.
- **B:** True: Salt.
- **D:** True: Salt.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which is a weak electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CH₃COONa"},{"key":"b","text":"HF"},{"key":"c","text":"HNO₃"},{"key":"d","text":"KOH"}]$j$::jsonb, 'engine:C3.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which is a weak electrolyte?$j$ and x.options = $j$[{"key":"a","text":"CH₃COONa"},{"key":"b","text":"HF"},{"key":"c","text":"HNO₃"},{"key":"d","text":"KOH"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Weak acid.

Why not the others:
- **A:** True: Salt.
- **C:** True: Strong acid.
- **D:** True: Strong base.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which is a weak electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NH₃·H₂O"},{"key":"b","text":"BaSO₄"},{"key":"c","text":"KOH"},{"key":"d","text":"CH₃COONa"}]$j$::jsonb, 'engine:C3.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which is a weak electrolyte?$j$ and x.options = $j$[{"key":"a","text":"NH₃·H₂O"},{"key":"b","text":"BaSO₄"},{"key":"c","text":"KOH"},{"key":"d","text":"CH₃COONa"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Weak base.

Why not the others:
- **B:** True: Insoluble but fully ionised.
- **C:** True: Strong base.
- **D:** True: Salt.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which is a strong electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"HF"},{"key":"b","text":"NH₃·H₂O"},{"key":"c","text":"KOH"},{"key":"d","text":"H₂CO₃"}]$j$::jsonb, 'engine:C3.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which is a strong electrolyte?$j$ and x.options = $j$[{"key":"a","text":"HF"},{"key":"b","text":"NH₃·H₂O"},{"key":"c","text":"KOH"},{"key":"d","text":"H₂CO₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Strong base.

Why not the others:
- **A:** False: Weak acid.
- **B:** False: Weak base.
- **D:** False: Weak acid.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which is a strong electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"H₂O"},{"key":"b","text":"NH₃·H₂O"},{"key":"c","text":"H₂CO₃"},{"key":"d","text":"CH₃COONa"}]$j$::jsonb, 'engine:C3.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which is a strong electrolyte?$j$ and x.options = $j$[{"key":"a","text":"H₂O"},{"key":"b","text":"NH₃·H₂O"},{"key":"c","text":"H₂CO₃"},{"key":"d","text":"CH₃COONa"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Salt.

Why not the others:
- **A:** False: Very slightly ionised.
- **B:** False: Weak base.
- **C:** False: Weak acid.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which is a weak electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"BaSO₄"},{"key":"b","text":"CH₃COONa"},{"key":"c","text":"NaHCO₃"},{"key":"d","text":"NH₃·H₂O"}]$j$::jsonb, 'engine:C3.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which is a weak electrolyte?$j$ and x.options = $j$[{"key":"a","text":"BaSO₄"},{"key":"b","text":"CH₃COONa"},{"key":"c","text":"NaHCO₃"},{"key":"d","text":"NH₃·H₂O"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Weak base.

Why not the others:
- **A:** True: Insoluble but fully ionised.
- **B:** True: Salt.
- **C:** True: Salt.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which is a strong electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"BaSO₄"},{"key":"b","text":"H₂CO₃"},{"key":"c","text":"HF"},{"key":"d","text":"NH₃·H₂O"}]$j$::jsonb, 'engine:C3.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which is a strong electrolyte?$j$ and x.options = $j$[{"key":"a","text":"BaSO₄"},{"key":"b","text":"H₂CO₃"},{"key":"c","text":"HF"},{"key":"d","text":"NH₃·H₂O"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Insoluble but fully ionised.

Why not the others:
- **B:** False: Weak acid.
- **C:** False: Weak acid.
- **D:** False: Weak base.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which is a strong electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"H₂CO₃"},{"key":"b","text":"KOH"},{"key":"c","text":"HF"},{"key":"d","text":"HClO"}]$j$::jsonb, 'engine:C3.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which is a strong electrolyte?$j$ and x.options = $j$[{"key":"a","text":"H₂CO₃"},{"key":"b","text":"KOH"},{"key":"c","text":"HF"},{"key":"d","text":"HClO"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Strong base.

Why not the others:
- **A:** False: Weak acid.
- **C:** False: Weak acid.
- **D:** False: Weak acid.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which is a weak electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"KOH"},{"key":"b","text":"H₂CO₃"},{"key":"c","text":"NaHCO₃"},{"key":"d","text":"BaSO₄"}]$j$::jsonb, 'engine:C3.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which is a weak electrolyte?$j$ and x.options = $j$[{"key":"a","text":"KOH"},{"key":"b","text":"H₂CO₃"},{"key":"c","text":"NaHCO₃"},{"key":"d","text":"BaSO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Weak acid.

Why not the others:
- **A:** True: Strong base.
- **C:** True: Salt.
- **D:** True: Insoluble but fully ionised.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which is a weak electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"HNO₃"},{"key":"b","text":"BaSO₄"},{"key":"c","text":"KOH"},{"key":"d","text":"NH₃·H₂O"}]$j$::jsonb, 'engine:C3.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which is a weak electrolyte?$j$ and x.options = $j$[{"key":"a","text":"HNO₃"},{"key":"b","text":"BaSO₄"},{"key":"c","text":"KOH"},{"key":"d","text":"NH₃·H₂O"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Weak base.

Why not the others:
- **A:** True: Strong acid.
- **B:** True: Insoluble but fully ionised.
- **C:** True: Strong base.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which is a strong electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"H₂O"},{"key":"b","text":"HClO"},{"key":"c","text":"NH₃·H₂O"},{"key":"d","text":"BaSO₄"}]$j$::jsonb, 'engine:C3.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which is a strong electrolyte?$j$ and x.options = $j$[{"key":"a","text":"H₂O"},{"key":"b","text":"HClO"},{"key":"c","text":"NH₃·H₂O"},{"key":"d","text":"BaSO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Insoluble but fully ionised.

Why not the others:
- **A:** False: Very slightly ionised.
- **B:** False: Weak acid.
- **C:** False: Weak base.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which is a weak electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"HNO₃"},{"key":"b","text":"CH₃COONa"},{"key":"c","text":"KOH"},{"key":"d","text":"H₂CO₃"}]$j$::jsonb, 'engine:C3.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which is a weak electrolyte?$j$ and x.options = $j$[{"key":"a","text":"HNO₃"},{"key":"b","text":"CH₃COONa"},{"key":"c","text":"KOH"},{"key":"d","text":"H₂CO₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Weak acid.

Why not the others:
- **A:** True: Strong acid.
- **B:** True: Salt.
- **C:** True: Strong base.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which is a strong electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NH₃·H₂O"},{"key":"b","text":"CH₃COONa"},{"key":"c","text":"HF"},{"key":"d","text":"HClO"}]$j$::jsonb, 'engine:C3.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which is a strong electrolyte?$j$ and x.options = $j$[{"key":"a","text":"NH₃·H₂O"},{"key":"b","text":"CH₃COONa"},{"key":"c","text":"HF"},{"key":"d","text":"HClO"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Salt.

Why not the others:
- **A:** False: Weak base.
- **C:** False: Weak acid.
- **D:** False: Weak acid.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which is a strong electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NH₃·H₂O"},{"key":"b","text":"HF"},{"key":"c","text":"H₂O"},{"key":"d","text":"CH₃COONa"}]$j$::jsonb, 'engine:C3.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which is a strong electrolyte?$j$ and x.options = $j$[{"key":"a","text":"NH₃·H₂O"},{"key":"b","text":"HF"},{"key":"c","text":"H₂O"},{"key":"d","text":"CH₃COONa"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Salt.

Why not the others:
- **A:** False: Weak base.
- **B:** False: Weak acid.
- **C:** False: Very slightly ionised.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which is a weak electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"H₂O"},{"key":"b","text":"KOH"},{"key":"c","text":"CH₃COONa"},{"key":"d","text":"BaSO₄"}]$j$::jsonb, 'engine:C3.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which is a weak electrolyte?$j$ and x.options = $j$[{"key":"a","text":"H₂O"},{"key":"b","text":"KOH"},{"key":"c","text":"CH₃COONa"},{"key":"d","text":"BaSO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Very slightly ionised.

Why not the others:
- **B:** True: Strong base.
- **C:** True: Salt.
- **D:** True: Insoluble but fully ionised.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which is a strong electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NH₃·H₂O"},{"key":"b","text":"HF"},{"key":"c","text":"BaSO₄"},{"key":"d","text":"H₂O"}]$j$::jsonb, 'engine:C3.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which is a strong electrolyte?$j$ and x.options = $j$[{"key":"a","text":"NH₃·H₂O"},{"key":"b","text":"HF"},{"key":"c","text":"BaSO₄"},{"key":"d","text":"H₂O"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Insoluble but fully ionised.

Why not the others:
- **A:** False: Weak base.
- **B:** False: Weak acid.
- **D:** False: Very slightly ionised.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which is a strong electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"HClO"},{"key":"b","text":"H₂O"},{"key":"c","text":"CH₃COONa"},{"key":"d","text":"H₂CO₃"}]$j$::jsonb, 'engine:C3.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which is a strong electrolyte?$j$ and x.options = $j$[{"key":"a","text":"HClO"},{"key":"b","text":"H₂O"},{"key":"c","text":"CH₃COONa"},{"key":"d","text":"H₂CO₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Salt.

Why not the others:
- **A:** False: Weak acid.
- **B:** False: Very slightly ionised.
- **D:** False: Weak acid.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which is a weak electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"HNO₃"},{"key":"b","text":"BaSO₄"},{"key":"c","text":"HClO"},{"key":"d","text":"CH₃COONa"}]$j$::jsonb, 'engine:C3.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which is a weak electrolyte?$j$ and x.options = $j$[{"key":"a","text":"HNO₃"},{"key":"b","text":"BaSO₄"},{"key":"c","text":"HClO"},{"key":"d","text":"CH₃COONa"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Weak acid.

Why not the others:
- **A:** True: Strong acid.
- **B:** True: Insoluble but fully ionised.
- **D:** True: Salt.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which is a weak electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"BaSO₄"},{"key":"b","text":"KOH"},{"key":"c","text":"CH₃COONa"},{"key":"d","text":"H₂CO₃"}]$j$::jsonb, 'engine:C3.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which is a weak electrolyte?$j$ and x.options = $j$[{"key":"a","text":"BaSO₄"},{"key":"b","text":"KOH"},{"key":"c","text":"CH₃COONa"},{"key":"d","text":"H₂CO₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Weak acid.

Why not the others:
- **A:** True: Insoluble but fully ionised.
- **B:** True: Strong base.
- **C:** True: Salt.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which is a strong electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"H₂CO₃"},{"key":"b","text":"HClO"},{"key":"c","text":"HNO₃"},{"key":"d","text":"NH₃·H₂O"}]$j$::jsonb, 'engine:C3.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which is a strong electrolyte?$j$ and x.options = $j$[{"key":"a","text":"H₂CO₃"},{"key":"b","text":"HClO"},{"key":"c","text":"HNO₃"},{"key":"d","text":"NH₃·H₂O"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Strong acid.

Why not the others:
- **A:** False: Weak acid.
- **B:** False: Weak acid.
- **D:** False: Weak base.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which is a strong electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"H₂O"},{"key":"b","text":"NH₃·H₂O"},{"key":"c","text":"NaHCO₃"},{"key":"d","text":"H₂CO₃"}]$j$::jsonb, 'engine:C3.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which is a strong electrolyte?$j$ and x.options = $j$[{"key":"a","text":"H₂O"},{"key":"b","text":"NH₃·H₂O"},{"key":"c","text":"NaHCO₃"},{"key":"d","text":"H₂CO₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Salt.

Why not the others:
- **A:** False: Very slightly ionised.
- **B:** False: Weak base.
- **D:** False: Weak acid.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which is a strong electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"KOH"},{"key":"b","text":"H₂O"},{"key":"c","text":"HClO"},{"key":"d","text":"H₂CO₃"}]$j$::jsonb, 'engine:C3.4.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which is a strong electrolyte?$j$ and x.options = $j$[{"key":"a","text":"KOH"},{"key":"b","text":"H₂O"},{"key":"c","text":"HClO"},{"key":"d","text":"H₂CO₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Strong base.

Why not the others:
- **B:** False: Very slightly ionised.
- **C:** False: Weak acid.
- **D:** False: Weak acid.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which gas and drying agent are matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cl₂ — soda lime"},{"key":"b","text":"H₂ — soda lime or conc. H₂SO₄"},{"key":"c","text":"H₂S — concentrated H₂SO₄"},{"key":"d","text":"NH₃ — concentrated H₂SO₄"}]$j$::jsonb, 'engine:C4.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which gas and drying agent are matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Cl₂ — soda lime"},{"key":"b","text":"H₂ — soda lime or conc. H₂SO₄"},{"key":"c","text":"H₂S — concentrated H₂SO₄"},{"key":"d","text":"NH₃ — concentrated H₂SO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Neutral gas.

Why not the others:
- **A:** False: Absorbs Cl₂.
- **C:** False: Oxidised.
- **D:** False: Forms (NH₄)₂SO₄.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which gas and drying agent are matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cl₂ — soda lime"},{"key":"b","text":"CO₂ — concentrated H₂SO₄"},{"key":"c","text":"H₂S — concentrated H₂SO₄"},{"key":"d","text":"NH₃ — concentrated H₂SO₄"}]$j$::jsonb, 'engine:C4.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which gas and drying agent are matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Cl₂ — soda lime"},{"key":"b","text":"CO₂ — concentrated H₂SO₄"},{"key":"c","text":"H₂S — concentrated H₂SO₄"},{"key":"d","text":"NH₃ — concentrated H₂SO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: No reaction.

Why not the others:
- **A:** False: Absorbs Cl₂.
- **C:** False: Oxidised.
- **D:** False: Forms (NH₄)₂SO₄.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which gas and drying agent are matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cl₂ — soda lime"},{"key":"b","text":"NH₃ — anhydrous CaCl₂"},{"key":"c","text":"CO₂ — soda lime"},{"key":"d","text":"H₂ — soda lime or conc. H₂SO₄"}]$j$::jsonb, 'engine:C4.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which gas and drying agent are matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Cl₂ — soda lime"},{"key":"b","text":"NH₃ — anhydrous CaCl₂"},{"key":"c","text":"CO₂ — soda lime"},{"key":"d","text":"H₂ — soda lime or conc. H₂SO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Neutral gas.

Why not the others:
- **A:** False: Absorbs Cl₂.
- **B:** False: Forms CaCl₂·8NH₃.
- **C:** False: Absorbs CO₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which gas and drying agent are matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NH₃ — concentrated H₂SO₄"},{"key":"b","text":"Cl₂ — soda lime"},{"key":"c","text":"O₂ — concentrated H₂SO₄"},{"key":"d","text":"NH₃ — anhydrous CaCl₂"}]$j$::jsonb, 'engine:C4.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which gas and drying agent are matched correctly?$j$ and x.options = $j$[{"key":"a","text":"NH₃ — concentrated H₂SO₄"},{"key":"b","text":"Cl₂ — soda lime"},{"key":"c","text":"O₂ — concentrated H₂SO₄"},{"key":"d","text":"NH₃ — anhydrous CaCl₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: No reaction.

Why not the others:
- **A:** False: Forms (NH₄)₂SO₄.
- **B:** False: Absorbs Cl₂.
- **D:** False: Forms CaCl₂·8NH₃.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which gas and drying agent are matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cl₂ — soda lime"},{"key":"b","text":"O₂ — concentrated H₂SO₄"},{"key":"c","text":"H₂S — concentrated H₂SO₄"},{"key":"d","text":"NH₃ — concentrated H₂SO₄"}]$j$::jsonb, 'engine:C4.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which gas and drying agent are matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Cl₂ — soda lime"},{"key":"b","text":"O₂ — concentrated H₂SO₄"},{"key":"c","text":"H₂S — concentrated H₂SO₄"},{"key":"d","text":"NH₃ — concentrated H₂SO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: No reaction.

Why not the others:
- **A:** False: Absorbs Cl₂.
- **C:** False: Oxidised.
- **D:** False: Forms (NH₄)₂SO₄.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which gas and drying agent are matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NH₃ — anhydrous CaCl₂"},{"key":"b","text":"H₂S — concentrated H₂SO₄"},{"key":"c","text":"O₂ — concentrated H₂SO₄"},{"key":"d","text":"NH₃ — concentrated H₂SO₄"}]$j$::jsonb, 'engine:C4.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which gas and drying agent are matched correctly?$j$ and x.options = $j$[{"key":"a","text":"NH₃ — anhydrous CaCl₂"},{"key":"b","text":"H₂S — concentrated H₂SO₄"},{"key":"c","text":"O₂ — concentrated H₂SO₄"},{"key":"d","text":"NH₃ — concentrated H₂SO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: No reaction.

Why not the others:
- **A:** False: Forms CaCl₂·8NH₃.
- **B:** False: Oxidised.
- **D:** False: Forms (NH₄)₂SO₄.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which gas and drying agent are matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CO₂ — concentrated H₂SO₄"},{"key":"b","text":"H₂S — concentrated H₂SO₄"},{"key":"c","text":"NH₃ — concentrated H₂SO₄"},{"key":"d","text":"CO₂ — soda lime"}]$j$::jsonb, 'engine:C4.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which gas and drying agent are matched correctly?$j$ and x.options = $j$[{"key":"a","text":"CO₂ — concentrated H₂SO₄"},{"key":"b","text":"H₂S — concentrated H₂SO₄"},{"key":"c","text":"NH₃ — concentrated H₂SO₄"},{"key":"d","text":"CO₂ — soda lime"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: No reaction.

Why not the others:
- **B:** False: Oxidised.
- **C:** False: Forms (NH₄)₂SO₄.
- **D:** False: Absorbs CO₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which gas and drying agent are NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"H₂ — soda lime or conc. H₂SO₄"},{"key":"b","text":"NH₃ — concentrated H₂SO₄"},{"key":"c","text":"Cl₂ — concentrated H₂SO₄"},{"key":"d","text":"CO₂ — concentrated H₂SO₄"}]$j$::jsonb, 'engine:C4.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which gas and drying agent are NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"H₂ — soda lime or conc. H₂SO₄"},{"key":"b","text":"NH₃ — concentrated H₂SO₄"},{"key":"c","text":"Cl₂ — concentrated H₂SO₄"},{"key":"d","text":"CO₂ — concentrated H₂SO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Forms (NH₄)₂SO₄.

Why not the others:
- **A:** True: Neutral gas.
- **C:** True: Acidic gas, acidic drier.
- **D:** True: No reaction.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which gas and drying agent are matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cl₂ — soda lime"},{"key":"b","text":"NH₃ — anhydrous CaCl₂"},{"key":"c","text":"CO₂ — soda lime"},{"key":"d","text":"NH₃ — soda lime"}]$j$::jsonb, 'engine:C4.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which gas and drying agent are matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Cl₂ — soda lime"},{"key":"b","text":"NH₃ — anhydrous CaCl₂"},{"key":"c","text":"CO₂ — soda lime"},{"key":"d","text":"NH₃ — soda lime"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Basic gas, basic drier.

Why not the others:
- **A:** False: Absorbs Cl₂.
- **B:** False: Forms CaCl₂·8NH₃.
- **C:** False: Absorbs CO₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which gas and drying agent are NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CO₂ — soda lime"},{"key":"b","text":"CO₂ — concentrated H₂SO₄"},{"key":"c","text":"Cl₂ — concentrated H₂SO₄"},{"key":"d","text":"O₂ — concentrated H₂SO₄"}]$j$::jsonb, 'engine:C4.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which gas and drying agent are NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"CO₂ — soda lime"},{"key":"b","text":"CO₂ — concentrated H₂SO₄"},{"key":"c","text":"Cl₂ — concentrated H₂SO₄"},{"key":"d","text":"O₂ — concentrated H₂SO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Absorbs CO₂.

Why not the others:
- **B:** True: No reaction.
- **C:** True: Acidic gas, acidic drier.
- **D:** True: No reaction.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which gas and drying agent are NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cl₂ — concentrated H₂SO₄"},{"key":"b","text":"NH₃ — soda lime"},{"key":"c","text":"NH₃ — anhydrous CaCl₂"},{"key":"d","text":"CO₂ — concentrated H₂SO₄"}]$j$::jsonb, 'engine:C4.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which gas and drying agent are NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Cl₂ — concentrated H₂SO₄"},{"key":"b","text":"NH₃ — soda lime"},{"key":"c","text":"NH₃ — anhydrous CaCl₂"},{"key":"d","text":"CO₂ — concentrated H₂SO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Forms CaCl₂·8NH₃.

Why not the others:
- **A:** True: Acidic gas, acidic drier.
- **B:** True: Basic gas, basic drier.
- **D:** True: No reaction.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which gas and drying agent are NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CO₂ — concentrated H₂SO₄"},{"key":"b","text":"Cl₂ — concentrated H₂SO₄"},{"key":"c","text":"NH₃ — anhydrous CaCl₂"},{"key":"d","text":"O₂ — concentrated H₂SO₄"}]$j$::jsonb, 'engine:C4.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which gas and drying agent are NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"CO₂ — concentrated H₂SO₄"},{"key":"b","text":"Cl₂ — concentrated H₂SO₄"},{"key":"c","text":"NH₃ — anhydrous CaCl₂"},{"key":"d","text":"O₂ — concentrated H₂SO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Forms CaCl₂·8NH₃.

Why not the others:
- **A:** True: No reaction.
- **B:** True: Acidic gas, acidic drier.
- **D:** True: No reaction.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which gas and drying agent are NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"H₂ — soda lime or conc. H₂SO₄"},{"key":"b","text":"CO₂ — soda lime"},{"key":"c","text":"CO₂ — concentrated H₂SO₄"},{"key":"d","text":"Cl₂ — concentrated H₂SO₄"}]$j$::jsonb, 'engine:C4.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which gas and drying agent are NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"H₂ — soda lime or conc. H₂SO₄"},{"key":"b","text":"CO₂ — soda lime"},{"key":"c","text":"CO₂ — concentrated H₂SO₄"},{"key":"d","text":"Cl₂ — concentrated H₂SO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Absorbs CO₂.

Why not the others:
- **A:** True: Neutral gas.
- **C:** True: No reaction.
- **D:** True: Acidic gas, acidic drier.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which gas and drying agent are matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CO₂ — soda lime"},{"key":"b","text":"NH₃ — soda lime"},{"key":"c","text":"H₂S — concentrated H₂SO₄"},{"key":"d","text":"Cl₂ — soda lime"}]$j$::jsonb, 'engine:C4.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which gas and drying agent are matched correctly?$j$ and x.options = $j$[{"key":"a","text":"CO₂ — soda lime"},{"key":"b","text":"NH₃ — soda lime"},{"key":"c","text":"H₂S — concentrated H₂SO₄"},{"key":"d","text":"Cl₂ — soda lime"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Basic gas, basic drier.

Why not the others:
- **A:** False: Absorbs CO₂.
- **C:** False: Oxidised.
- **D:** False: Absorbs Cl₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which gas and drying agent are NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"O₂ — concentrated H₂SO₄"},{"key":"b","text":"NH₃ — soda lime"},{"key":"c","text":"H₂ — soda lime or conc. H₂SO₄"},{"key":"d","text":"CO₂ — soda lime"}]$j$::jsonb, 'engine:C4.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which gas and drying agent are NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"O₂ — concentrated H₂SO₄"},{"key":"b","text":"NH₃ — soda lime"},{"key":"c","text":"H₂ — soda lime or conc. H₂SO₄"},{"key":"d","text":"CO₂ — soda lime"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Absorbs CO₂.

Why not the others:
- **A:** True: No reaction.
- **B:** True: Basic gas, basic drier.
- **C:** True: Neutral gas.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which gas and drying agent are matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"H₂S — concentrated H₂SO₄"},{"key":"b","text":"Cl₂ — concentrated H₂SO₄"},{"key":"c","text":"NH₃ — anhydrous CaCl₂"},{"key":"d","text":"CO₂ — soda lime"}]$j$::jsonb, 'engine:C4.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which gas and drying agent are matched correctly?$j$ and x.options = $j$[{"key":"a","text":"H₂S — concentrated H₂SO₄"},{"key":"b","text":"Cl₂ — concentrated H₂SO₄"},{"key":"c","text":"NH₃ — anhydrous CaCl₂"},{"key":"d","text":"CO₂ — soda lime"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Acidic gas, acidic drier.

Why not the others:
- **A:** False: Oxidised.
- **C:** False: Forms CaCl₂·8NH₃.
- **D:** False: Absorbs CO₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which gas and drying agent are NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"H₂ — soda lime or conc. H₂SO₄"},{"key":"b","text":"H₂S — concentrated H₂SO₄"},{"key":"c","text":"CO₂ — concentrated H₂SO₄"},{"key":"d","text":"NH₃ — soda lime"}]$j$::jsonb, 'engine:C4.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which gas and drying agent are NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"H₂ — soda lime or conc. H₂SO₄"},{"key":"b","text":"H₂S — concentrated H₂SO₄"},{"key":"c","text":"CO₂ — concentrated H₂SO₄"},{"key":"d","text":"NH₃ — soda lime"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Oxidised.

Why not the others:
- **A:** True: Neutral gas.
- **C:** True: No reaction.
- **D:** True: Basic gas, basic drier.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which gas and drying agent are NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"H₂ — soda lime or conc. H₂SO₄"},{"key":"b","text":"NH₃ — soda lime"},{"key":"c","text":"Cl₂ — concentrated H₂SO₄"},{"key":"d","text":"H₂S — concentrated H₂SO₄"}]$j$::jsonb, 'engine:C4.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which gas and drying agent are NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"H₂ — soda lime or conc. H₂SO₄"},{"key":"b","text":"NH₃ — soda lime"},{"key":"c","text":"Cl₂ — concentrated H₂SO₄"},{"key":"d","text":"H₂S — concentrated H₂SO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Oxidised.

Why not the others:
- **A:** True: Neutral gas.
- **B:** True: Basic gas, basic drier.
- **C:** True: Acidic gas, acidic drier.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which gas and drying agent are NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NH₃ — soda lime"},{"key":"b","text":"CO₂ — concentrated H₂SO₄"},{"key":"c","text":"H₂S — concentrated H₂SO₄"},{"key":"d","text":"O₂ — concentrated H₂SO₄"}]$j$::jsonb, 'engine:C4.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which gas and drying agent are NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"NH₃ — soda lime"},{"key":"b","text":"CO₂ — concentrated H₂SO₄"},{"key":"c","text":"H₂S — concentrated H₂SO₄"},{"key":"d","text":"O₂ — concentrated H₂SO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Oxidised.

Why not the others:
- **A:** True: Basic gas, basic drier.
- **B:** True: No reaction.
- **D:** True: No reaction.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which gas and drying agent are matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NH₃ — anhydrous CaCl₂"},{"key":"b","text":"Cl₂ — concentrated H₂SO₄"},{"key":"c","text":"H₂S — concentrated H₂SO₄"},{"key":"d","text":"Cl₂ — soda lime"}]$j$::jsonb, 'engine:C4.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which gas and drying agent are matched correctly?$j$ and x.options = $j$[{"key":"a","text":"NH₃ — anhydrous CaCl₂"},{"key":"b","text":"Cl₂ — concentrated H₂SO₄"},{"key":"c","text":"H₂S — concentrated H₂SO₄"},{"key":"d","text":"Cl₂ — soda lime"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Acidic gas, acidic drier.

Why not the others:
- **A:** False: Forms CaCl₂·8NH₃.
- **C:** False: Oxidised.
- **D:** False: Absorbs Cl₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which gas and drying agent are NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"O₂ — concentrated H₂SO₄"},{"key":"b","text":"CO₂ — concentrated H₂SO₄"},{"key":"c","text":"NH₃ — soda lime"},{"key":"d","text":"CO₂ — soda lime"}]$j$::jsonb, 'engine:C4.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which gas and drying agent are NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"O₂ — concentrated H₂SO₄"},{"key":"b","text":"CO₂ — concentrated H₂SO₄"},{"key":"c","text":"NH₃ — soda lime"},{"key":"d","text":"CO₂ — soda lime"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Absorbs CO₂.

Why not the others:
- **A:** True: No reaction.
- **B:** True: No reaction.
- **C:** True: Basic gas, basic drier.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which gas and drying agent are matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CO₂ — soda lime"},{"key":"b","text":"NH₃ — concentrated H₂SO₄"},{"key":"c","text":"H₂S — concentrated H₂SO₄"},{"key":"d","text":"Cl₂ — concentrated H₂SO₄"}]$j$::jsonb, 'engine:C4.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which gas and drying agent are matched correctly?$j$ and x.options = $j$[{"key":"a","text":"CO₂ — soda lime"},{"key":"b","text":"NH₃ — concentrated H₂SO₄"},{"key":"c","text":"H₂S — concentrated H₂SO₄"},{"key":"d","text":"Cl₂ — concentrated H₂SO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Acidic gas, acidic drier.

Why not the others:
- **A:** False: Absorbs CO₂.
- **B:** False: Forms (NH₄)₂SO₄.
- **C:** False: Oxidised.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which gas and drying agent are NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NH₃ — soda lime"},{"key":"b","text":"NH₃ — anhydrous CaCl₂"},{"key":"c","text":"H₂ — soda lime or conc. H₂SO₄"},{"key":"d","text":"O₂ — concentrated H₂SO₄"}]$j$::jsonb, 'engine:C4.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which gas and drying agent are NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"NH₃ — soda lime"},{"key":"b","text":"NH₃ — anhydrous CaCl₂"},{"key":"c","text":"H₂ — soda lime or conc. H₂SO₄"},{"key":"d","text":"O₂ — concentrated H₂SO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Forms CaCl₂·8NH₃.

Why not the others:
- **A:** True: Basic gas, basic drier.
- **C:** True: Neutral gas.
- **D:** True: No reaction.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which gas and drying agent are NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NH₃ — concentrated H₂SO₄"},{"key":"b","text":"NH₃ — soda lime"},{"key":"c","text":"H₂ — soda lime or conc. H₂SO₄"},{"key":"d","text":"O₂ — concentrated H₂SO₄"}]$j$::jsonb, 'engine:C4.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which gas and drying agent are NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"NH₃ — concentrated H₂SO₄"},{"key":"b","text":"NH₃ — soda lime"},{"key":"c","text":"H₂ — soda lime or conc. H₂SO₄"},{"key":"d","text":"O₂ — concentrated H₂SO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Forms (NH₄)₂SO₄.

Why not the others:
- **B:** True: Basic gas, basic drier.
- **C:** True: Neutral gas.
- **D:** True: No reaction.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which gas and drying agent are NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cl₂ — concentrated H₂SO₄"},{"key":"b","text":"NH₃ — soda lime"},{"key":"c","text":"CO₂ — concentrated H₂SO₄"},{"key":"d","text":"H₂S — concentrated H₂SO₄"}]$j$::jsonb, 'engine:C4.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which gas and drying agent are NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Cl₂ — concentrated H₂SO₄"},{"key":"b","text":"NH₃ — soda lime"},{"key":"c","text":"CO₂ — concentrated H₂SO₄"},{"key":"d","text":"H₂S — concentrated H₂SO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Oxidised.

Why not the others:
- **A:** True: Acidic gas, acidic drier.
- **B:** True: Basic gas, basic drier.
- **C:** True: No reaction.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which gas and drying agent are NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NH₃ — concentrated H₂SO₄"},{"key":"b","text":"H₂ — soda lime or conc. H₂SO₄"},{"key":"c","text":"Cl₂ — concentrated H₂SO₄"},{"key":"d","text":"NH₃ — soda lime"}]$j$::jsonb, 'engine:C4.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which gas and drying agent are NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"NH₃ — concentrated H₂SO₄"},{"key":"b","text":"H₂ — soda lime or conc. H₂SO₄"},{"key":"c","text":"Cl₂ — concentrated H₂SO₄"},{"key":"d","text":"NH₃ — soda lime"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Forms (NH₄)₂SO₄.

Why not the others:
- **B:** True: Neutral gas.
- **C:** True: Acidic gas, acidic drier.
- **D:** True: Basic gas, basic drier.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which gas and drying agent are NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"H₂ — soda lime or conc. H₂SO₄"},{"key":"b","text":"O₂ — concentrated H₂SO₄"},{"key":"c","text":"H₂S — concentrated H₂SO₄"},{"key":"d","text":"CO₂ — concentrated H₂SO₄"}]$j$::jsonb, 'engine:C4.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which gas and drying agent are NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"H₂ — soda lime or conc. H₂SO₄"},{"key":"b","text":"O₂ — concentrated H₂SO₄"},{"key":"c","text":"H₂S — concentrated H₂SO₄"},{"key":"d","text":"CO₂ — concentrated H₂SO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Oxidised.

Why not the others:
- **A:** True: Neutral gas.
- **B:** True: No reaction.
- **D:** True: No reaction.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which gas and drying agent are matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NH₃ — anhydrous CaCl₂"},{"key":"b","text":"NH₃ — soda lime"},{"key":"c","text":"H₂S — concentrated H₂SO₄"},{"key":"d","text":"CO₂ — soda lime"}]$j$::jsonb, 'engine:C4.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which gas and drying agent are matched correctly?$j$ and x.options = $j$[{"key":"a","text":"NH₃ — anhydrous CaCl₂"},{"key":"b","text":"NH₃ — soda lime"},{"key":"c","text":"H₂S — concentrated H₂SO₄"},{"key":"d","text":"CO₂ — soda lime"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Basic gas, basic drier.

Why not the others:
- **A:** False: Forms CaCl₂·8NH₃.
- **C:** False: Oxidised.
- **D:** False: Absorbs CO₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which gas and drying agent are matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cl₂ — soda lime"},{"key":"b","text":"NH₃ — concentrated H₂SO₄"},{"key":"c","text":"H₂ — soda lime or conc. H₂SO₄"},{"key":"d","text":"CO₂ — soda lime"}]$j$::jsonb, 'engine:C4.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which gas and drying agent are matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Cl₂ — soda lime"},{"key":"b","text":"NH₃ — concentrated H₂SO₄"},{"key":"c","text":"H₂ — soda lime or conc. H₂SO₄"},{"key":"d","text":"CO₂ — soda lime"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Neutral gas.

Why not the others:
- **A:** False: Absorbs Cl₂.
- **B:** False: Forms (NH₄)₂SO₄.
- **D:** False: Absorbs CO₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which gas and drying agent are matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NH₃ — concentrated H₂SO₄"},{"key":"b","text":"H₂S — concentrated H₂SO₄"},{"key":"c","text":"NH₃ — soda lime"},{"key":"d","text":"CO₂ — soda lime"}]$j$::jsonb, 'engine:C4.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which gas and drying agent are matched correctly?$j$ and x.options = $j$[{"key":"a","text":"NH₃ — concentrated H₂SO₄"},{"key":"b","text":"H₂S — concentrated H₂SO₄"},{"key":"c","text":"NH₃ — soda lime"},{"key":"d","text":"CO₂ — soda lime"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Basic gas, basic drier.

Why not the others:
- **A:** False: Forms (NH₄)₂SO₄.
- **B:** False: Oxidised.
- **D:** False: Absorbs CO₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$When using a separating funnel to separate CCl₄ (containing I₂) from water:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"run the lower (purple) CCl₄ layer out of the bottom tap"},{"key":"b","text":"the CCl₄ layer is on top"},{"key":"c","text":"the iodine stays in the water layer"},{"key":"d","text":"pour both layers out of the top"}]$j$::jsonb, 'engine:C4.3.q003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$When using a separating funnel to separate CCl₄ (containing I₂) from water:$j$ and x.options = $j$[{"key":"a","text":"run the lower (purple) CCl₄ layer out of the bottom tap"},{"key":"b","text":"the CCl₄ layer is on top"},{"key":"c","text":"the iodine stays in the water layer"},{"key":"d","text":"pour both layers out of the top"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$CCl₄ (ρ > 1) is the lower layer.

Why not the others:
- **B:** CCl₄ is denser than water: bottom.
- **C:** I₂ moves into CCl₄.
- **D:** Upper layer leaves from the top, lower from the tap.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In the chlor-alkali process (electrolysis of saturated brine), the cathode products are:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"O₂"},{"key":"b","text":"Na metal"},{"key":"c","text":"Cl₂"},{"key":"d","text":"H₂ and NaOH"}]$j$::jsonb, 'engine:C4.4.q004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In the chlor-alkali process (electrolysis of saturated brine), the cathode products are:$j$ and x.options = $j$[{"key":"a","text":"O₂"},{"key":"b","text":"Na metal"},{"key":"c","text":"Cl₂"},{"key":"d","text":"H₂ and NaOH"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$2H₂O + 2e⁻ → H₂ + 2OH⁻ at the cathode.

Why not the others:
- **A:** Cl⁻ is oxidised before water at the anode.
- **B:** Na forms only from molten NaCl.
- **C:** Cl₂ forms at the anode.$j$ from q;
