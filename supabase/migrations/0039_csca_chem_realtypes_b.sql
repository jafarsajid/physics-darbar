-- CSCA Chemistry batch 4-5 (real-exam question types): bank snapshots (part B).
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$K has valence 1 and the group O has valence 2. The correct formula of the compound is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"KO₂"},{"key":"b","text":"K₂O"},{"key":"c","text":"K₃O"},{"key":"d","text":"KO"}]$j$::jsonb, 'engine:C1.2.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$K has valence 1 and the group O has valence 2. The correct formula of the compound is:$j$ and x.options = $j$[{"key":"a","text":"KO₂"},{"key":"b","text":"K₂O"},{"key":"c","text":"K₃O"},{"key":"d","text":"KO"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Positive total = negative total.
Cross-multiply valences and simplify → K₂O.

Why not the others:
- **A:** Cross over the valences: K × 2, O × 1, then simplify.
- **C:** The charges do not balance.
- **D:** Total positive valence must equal total negative valence.

> Sum of valences in a compound is zero (cross-over rule).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Fe(II) has valence 2 and the group OH has valence 1. The correct formula of the compound is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Fe₂OH"},{"key":"b","text":"FeOH"},{"key":"c","text":"Fe(OH)₃"},{"key":"d","text":"Fe(OH)₂"}]$j$::jsonb, 'engine:C1.2.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Fe(II) has valence 2 and the group OH has valence 1. The correct formula of the compound is:$j$ and x.options = $j$[{"key":"a","text":"Fe₂OH"},{"key":"b","text":"FeOH"},{"key":"c","text":"Fe(OH)₃"},{"key":"d","text":"Fe(OH)₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Positive total = negative total.
Cross-multiply valences and simplify → Fe(OH)₂.

Why not the others:
- **A:** The charges do not balance.
- **B:** Total positive valence must equal total negative valence.
- **C:** Cross over the valences: Fe(II) × 1, OH × 2, then simplify.

> Sum of valences in a compound is zero (cross-over rule).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Ca has valence 2 and the group PO₄ has valence 3. The correct formula of the compound is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Ca₃PO₄"},{"key":"b","text":"Ca₂(PO₄)₃"},{"key":"c","text":"Ca₃(PO₄)₂"},{"key":"d","text":"CaPO₄"}]$j$::jsonb, 'engine:C1.2.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Ca has valence 2 and the group PO₄ has valence 3. The correct formula of the compound is:$j$ and x.options = $j$[{"key":"a","text":"Ca₃PO₄"},{"key":"b","text":"Ca₂(PO₄)₃"},{"key":"c","text":"Ca₃(PO₄)₂"},{"key":"d","text":"CaPO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Positive total = negative total.
Cross-multiply valences and simplify → Ca₃(PO₄)₂.

Why not the others:
- **A:** The charges do not balance.
- **B:** Cross over the valences: Ca × 3, PO₄ × 2, then simplify.
- **D:** Total positive valence must equal total negative valence.

> Sum of valences in a compound is zero (cross-over rule).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Mg has valence 2 and the group Cl has valence 1. The correct formula of the compound is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"MgCl"},{"key":"b","text":"MgCl₃"},{"key":"c","text":"Mg₂Cl"},{"key":"d","text":"MgCl₂"}]$j$::jsonb, 'engine:C1.2.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Mg has valence 2 and the group Cl has valence 1. The correct formula of the compound is:$j$ and x.options = $j$[{"key":"a","text":"MgCl"},{"key":"b","text":"MgCl₃"},{"key":"c","text":"Mg₂Cl"},{"key":"d","text":"MgCl₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Positive total = negative total.
Cross-multiply valences and simplify → MgCl₂.

Why not the others:
- **A:** Total positive valence must equal total negative valence.
- **B:** The charges do not balance.
- **C:** Cross over the valences: Mg × 1, Cl × 2, then simplify.

> Sum of valences in a compound is zero (cross-over rule).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Al has valence 3 and the group O has valence 2. The correct formula of the compound is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Al₂O₃"},{"key":"b","text":"AlO₃"},{"key":"c","text":"Al₃O₂"},{"key":"d","text":"AlO"}]$j$::jsonb, 'engine:C1.2.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Al has valence 3 and the group O has valence 2. The correct formula of the compound is:$j$ and x.options = $j$[{"key":"a","text":"Al₂O₃"},{"key":"b","text":"AlO₃"},{"key":"c","text":"Al₃O₂"},{"key":"d","text":"AlO"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Positive total = negative total.
Cross-multiply valences and simplify → Al₂O₃.

Why not the others:
- **B:** Cross over the valences: Al × 2, O × 3, then simplify.
- **C:** The charges do not balance.
- **D:** Total positive valence must equal total negative valence.

> Sum of valences in a compound is zero (cross-over rule).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$NH₄ has valence 1 and the group CO₃ has valence 2. The correct formula of the compound is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"(NH₄)₂CO₃"},{"key":"b","text":"NH₄CO₃"},{"key":"c","text":"NH₄(CO₃)₂"},{"key":"d","text":"(NH₄)₃CO₃"}]$j$::jsonb, 'engine:C1.2.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$NH₄ has valence 1 and the group CO₃ has valence 2. The correct formula of the compound is:$j$ and x.options = $j$[{"key":"a","text":"(NH₄)₂CO₃"},{"key":"b","text":"NH₄CO₃"},{"key":"c","text":"NH₄(CO₃)₂"},{"key":"d","text":"(NH₄)₃CO₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Positive total = negative total.
Cross-multiply valences and simplify → (NH₄)₂CO₃.

Why not the others:
- **B:** Total positive valence must equal total negative valence.
- **C:** Cross over the valences: NH₄ × 2, CO₃ × 1, then simplify.
- **D:** The charges do not balance.

> Sum of valences in a compound is zero (cross-over rule).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Fe(III) has valence 3 and the group SO₄ has valence 2. The correct formula of the compound is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Fe₂(SO₄)₃"},{"key":"b","text":"Fe(SO₄)₃"},{"key":"c","text":"Fe₃(SO₄)₂"},{"key":"d","text":"FeSO₄"}]$j$::jsonb, 'engine:C1.2.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Fe(III) has valence 3 and the group SO₄ has valence 2. The correct formula of the compound is:$j$ and x.options = $j$[{"key":"a","text":"Fe₂(SO₄)₃"},{"key":"b","text":"Fe(SO₄)₃"},{"key":"c","text":"Fe₃(SO₄)₂"},{"key":"d","text":"FeSO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Positive total = negative total.
Cross-multiply valences and simplify → Fe₂(SO₄)₃.

Why not the others:
- **B:** The charges do not balance.
- **C:** Cross over the valences: Fe(III) × 2, SO₄ × 3, then simplify.
- **D:** Total positive valence must equal total negative valence.

> Sum of valences in a compound is zero (cross-over rule).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Na has valence 1 and the group SO₄ has valence 2. The correct formula of the compound is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Na₂SO₄"},{"key":"b","text":"Na₃SO₄"},{"key":"c","text":"NaSO₄"},{"key":"d","text":"Na(SO₄)₂"}]$j$::jsonb, 'engine:C1.2.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Na has valence 1 and the group SO₄ has valence 2. The correct formula of the compound is:$j$ and x.options = $j$[{"key":"a","text":"Na₂SO₄"},{"key":"b","text":"Na₃SO₄"},{"key":"c","text":"NaSO₄"},{"key":"d","text":"Na(SO₄)₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Positive total = negative total.
Cross-multiply valences and simplify → Na₂SO₄.

Why not the others:
- **B:** The charges do not balance.
- **C:** Total positive valence must equal total negative valence.
- **D:** Cross over the valences: Na × 2, SO₄ × 1, then simplify.

> Sum of valences in a compound is zero (cross-over rule).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are allotropes?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"diamond and graphite"},{"key":"b","text":"CO and CO₂"},{"key":"c","text":"H₂O and H₂O₂"},{"key":"d","text":"Na and Na⁺"}]$j$::jsonb, 'engine:C1.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are allotropes?$j$ and x.options = $j$[{"key":"a","text":"diamond and graphite"},{"key":"b","text":"CO and CO₂"},{"key":"c","text":"H₂O and H₂O₂"},{"key":"d","text":"Na and Na⁺"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Two forms of carbon.

Why not the others:
- **B:** False: Different compounds.
- **C:** False: Compounds, not element forms.
- **D:** False: Atom and ion.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are NOT allotropes?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"O₂ and O₃"},{"key":"b","text":"¹²C and ¹⁴C"},{"key":"c","text":"red phosphorus and white phosphorus"},{"key":"d","text":"C₆₀ and graphite"}]$j$::jsonb, 'engine:C1.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are NOT allotropes?$j$ and x.options = $j$[{"key":"a","text":"O₂ and O₃"},{"key":"b","text":"¹²C and ¹⁴C"},{"key":"c","text":"red phosphorus and white phosphorus"},{"key":"d","text":"C₆₀ and graphite"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Those are isotopes.

Why not the others:
- **A:** True: Two forms of oxygen.
- **C:** True: Two forms of P.
- **D:** True: Both pure carbon.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are allotropes?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"¹²C and ¹⁴C"},{"key":"b","text":"diamond and graphite"},{"key":"c","text":"Na and Na⁺"},{"key":"d","text":"CO and CO₂"}]$j$::jsonb, 'engine:C1.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are allotropes?$j$ and x.options = $j$[{"key":"a","text":"¹²C and ¹⁴C"},{"key":"b","text":"diamond and graphite"},{"key":"c","text":"Na and Na⁺"},{"key":"d","text":"CO and CO₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Two forms of carbon.

Why not the others:
- **A:** False: Those are isotopes.
- **C:** False: Atom and ion.
- **D:** False: Different compounds.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are allotropes?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Na and Na⁺"},{"key":"b","text":"C₆₀ and graphite"},{"key":"c","text":"¹²C and ¹⁴C"},{"key":"d","text":"CO and CO₂"}]$j$::jsonb, 'engine:C1.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are allotropes?$j$ and x.options = $j$[{"key":"a","text":"Na and Na⁺"},{"key":"b","text":"C₆₀ and graphite"},{"key":"c","text":"¹²C and ¹⁴C"},{"key":"d","text":"CO and CO₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Both pure carbon.

Why not the others:
- **A:** False: Atom and ion.
- **C:** False: Those are isotopes.
- **D:** False: Different compounds.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are NOT allotropes?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"C₆₀ and graphite"},{"key":"b","text":"O₂ and O₃"},{"key":"c","text":"diamond and graphite"},{"key":"d","text":"Na and Na⁺"}]$j$::jsonb, 'engine:C1.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are NOT allotropes?$j$ and x.options = $j$[{"key":"a","text":"C₆₀ and graphite"},{"key":"b","text":"O₂ and O₃"},{"key":"c","text":"diamond and graphite"},{"key":"d","text":"Na and Na⁺"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Atom and ion.

Why not the others:
- **A:** True: Both pure carbon.
- **B:** True: Two forms of oxygen.
- **C:** True: Two forms of carbon.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are NOT allotropes?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"O₂ and O₃"},{"key":"b","text":"CO and CO₂"},{"key":"c","text":"C₆₀ and graphite"},{"key":"d","text":"diamond and graphite"}]$j$::jsonb, 'engine:C1.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are NOT allotropes?$j$ and x.options = $j$[{"key":"a","text":"O₂ and O₃"},{"key":"b","text":"CO and CO₂"},{"key":"c","text":"C₆₀ and graphite"},{"key":"d","text":"diamond and graphite"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Different compounds.

Why not the others:
- **A:** True: Two forms of oxygen.
- **C:** True: Both pure carbon.
- **D:** True: Two forms of carbon.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are allotropes?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"¹²C and ¹⁴C"},{"key":"b","text":"H₂O and H₂O₂"},{"key":"c","text":"diamond and graphite"},{"key":"d","text":"Na and Na⁺"}]$j$::jsonb, 'engine:C1.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are allotropes?$j$ and x.options = $j$[{"key":"a","text":"¹²C and ¹⁴C"},{"key":"b","text":"H₂O and H₂O₂"},{"key":"c","text":"diamond and graphite"},{"key":"d","text":"Na and Na⁺"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Two forms of carbon.

Why not the others:
- **A:** False: Those are isotopes.
- **B:** False: Compounds, not element forms.
- **D:** False: Atom and ion.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are allotropes?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"O₂ and O₃"},{"key":"b","text":"¹²C and ¹⁴C"},{"key":"c","text":"Na and Na⁺"},{"key":"d","text":"H₂O and H₂O₂"}]$j$::jsonb, 'engine:C1.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are allotropes?$j$ and x.options = $j$[{"key":"a","text":"O₂ and O₃"},{"key":"b","text":"¹²C and ¹⁴C"},{"key":"c","text":"Na and Na⁺"},{"key":"d","text":"H₂O and H₂O₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Two forms of oxygen.

Why not the others:
- **B:** False: Those are isotopes.
- **C:** False: Atom and ion.
- **D:** False: Compounds, not element forms.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are NOT allotropes?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"diamond and graphite"},{"key":"b","text":"CO and CO₂"},{"key":"c","text":"C₆₀ and graphite"},{"key":"d","text":"red phosphorus and white phosphorus"}]$j$::jsonb, 'engine:C1.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are NOT allotropes?$j$ and x.options = $j$[{"key":"a","text":"diamond and graphite"},{"key":"b","text":"CO and CO₂"},{"key":"c","text":"C₆₀ and graphite"},{"key":"d","text":"red phosphorus and white phosphorus"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Different compounds.

Why not the others:
- **A:** True: Two forms of carbon.
- **C:** True: Both pure carbon.
- **D:** True: Two forms of P.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are allotropes?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"CO and CO₂"},{"key":"b","text":"¹²C and ¹⁴C"},{"key":"c","text":"red phosphorus and white phosphorus"},{"key":"d","text":"Na and Na⁺"}]$j$::jsonb, 'engine:C1.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are allotropes?$j$ and x.options = $j$[{"key":"a","text":"CO and CO₂"},{"key":"b","text":"¹²C and ¹⁴C"},{"key":"c","text":"red phosphorus and white phosphorus"},{"key":"d","text":"Na and Na⁺"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Two forms of P.

Why not the others:
- **A:** False: Different compounds.
- **B:** False: Those are isotopes.
- **D:** False: Atom and ion.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are NOT allotropes?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"C₆₀ and graphite"},{"key":"b","text":"red phosphorus and white phosphorus"},{"key":"c","text":"diamond and graphite"},{"key":"d","text":"Na and Na⁺"}]$j$::jsonb, 'engine:C1.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are NOT allotropes?$j$ and x.options = $j$[{"key":"a","text":"C₆₀ and graphite"},{"key":"b","text":"red phosphorus and white phosphorus"},{"key":"c","text":"diamond and graphite"},{"key":"d","text":"Na and Na⁺"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Atom and ion.

Why not the others:
- **A:** True: Both pure carbon.
- **B:** True: Two forms of P.
- **C:** True: Two forms of carbon.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are allotropes?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"red phosphorus and white phosphorus"},{"key":"b","text":"H₂O and H₂O₂"},{"key":"c","text":"¹²C and ¹⁴C"},{"key":"d","text":"CO and CO₂"}]$j$::jsonb, 'engine:C1.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are allotropes?$j$ and x.options = $j$[{"key":"a","text":"red phosphorus and white phosphorus"},{"key":"b","text":"H₂O and H₂O₂"},{"key":"c","text":"¹²C and ¹⁴C"},{"key":"d","text":"CO and CO₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Two forms of P.

Why not the others:
- **B:** False: Compounds, not element forms.
- **C:** False: Those are isotopes.
- **D:** False: Different compounds.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are allotropes?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"¹²C and ¹⁴C"},{"key":"b","text":"Na and Na⁺"},{"key":"c","text":"H₂O and H₂O₂"},{"key":"d","text":"C₆₀ and graphite"}]$j$::jsonb, 'engine:C1.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are allotropes?$j$ and x.options = $j$[{"key":"a","text":"¹²C and ¹⁴C"},{"key":"b","text":"Na and Na⁺"},{"key":"c","text":"H₂O and H₂O₂"},{"key":"d","text":"C₆₀ and graphite"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Both pure carbon.

Why not the others:
- **A:** False: Those are isotopes.
- **B:** False: Atom and ion.
- **C:** False: Compounds, not element forms.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are allotropes?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"H₂O and H₂O₂"},{"key":"b","text":"CO and CO₂"},{"key":"c","text":"red phosphorus and white phosphorus"},{"key":"d","text":"Na and Na⁺"}]$j$::jsonb, 'engine:C1.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are allotropes?$j$ and x.options = $j$[{"key":"a","text":"H₂O and H₂O₂"},{"key":"b","text":"CO and CO₂"},{"key":"c","text":"red phosphorus and white phosphorus"},{"key":"d","text":"Na and Na⁺"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Two forms of P.

Why not the others:
- **A:** False: Compounds, not element forms.
- **B:** False: Different compounds.
- **D:** False: Atom and ion.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are allotropes?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"C₆₀ and graphite"},{"key":"b","text":"CO and CO₂"},{"key":"c","text":"¹²C and ¹⁴C"},{"key":"d","text":"H₂O and H₂O₂"}]$j$::jsonb, 'engine:C1.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are allotropes?$j$ and x.options = $j$[{"key":"a","text":"C₆₀ and graphite"},{"key":"b","text":"CO and CO₂"},{"key":"c","text":"¹²C and ¹⁴C"},{"key":"d","text":"H₂O and H₂O₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Both pure carbon.

Why not the others:
- **B:** False: Different compounds.
- **C:** False: Those are isotopes.
- **D:** False: Compounds, not element forms.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are allotropes?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"C₆₀ and graphite"},{"key":"b","text":"Na and Na⁺"},{"key":"c","text":"CO and CO₂"},{"key":"d","text":"H₂O and H₂O₂"}]$j$::jsonb, 'engine:C1.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are allotropes?$j$ and x.options = $j$[{"key":"a","text":"C₆₀ and graphite"},{"key":"b","text":"Na and Na⁺"},{"key":"c","text":"CO and CO₂"},{"key":"d","text":"H₂O and H₂O₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Both pure carbon.

Why not the others:
- **B:** False: Atom and ion.
- **C:** False: Different compounds.
- **D:** False: Compounds, not element forms.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are allotropes?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Na and Na⁺"},{"key":"b","text":"red phosphorus and white phosphorus"},{"key":"c","text":"H₂O and H₂O₂"},{"key":"d","text":"¹²C and ¹⁴C"}]$j$::jsonb, 'engine:C1.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are allotropes?$j$ and x.options = $j$[{"key":"a","text":"Na and Na⁺"},{"key":"b","text":"red phosphorus and white phosphorus"},{"key":"c","text":"H₂O and H₂O₂"},{"key":"d","text":"¹²C and ¹⁴C"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Two forms of P.

Why not the others:
- **A:** False: Atom and ion.
- **C:** False: Compounds, not element forms.
- **D:** False: Those are isotopes.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are allotropes?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"CO and CO₂"},{"key":"b","text":"O₂ and O₃"},{"key":"c","text":"H₂O and H₂O₂"},{"key":"d","text":"¹²C and ¹⁴C"}]$j$::jsonb, 'engine:C1.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are allotropes?$j$ and x.options = $j$[{"key":"a","text":"CO and CO₂"},{"key":"b","text":"O₂ and O₃"},{"key":"c","text":"H₂O and H₂O₂"},{"key":"d","text":"¹²C and ¹⁴C"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Two forms of oxygen.

Why not the others:
- **A:** False: Different compounds.
- **C:** False: Compounds, not element forms.
- **D:** False: Those are isotopes.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are allotropes?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Na and Na⁺"},{"key":"b","text":"CO and CO₂"},{"key":"c","text":"¹²C and ¹⁴C"},{"key":"d","text":"O₂ and O₃"}]$j$::jsonb, 'engine:C1.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are allotropes?$j$ and x.options = $j$[{"key":"a","text":"Na and Na⁺"},{"key":"b","text":"CO and CO₂"},{"key":"c","text":"¹²C and ¹⁴C"},{"key":"d","text":"O₂ and O₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Two forms of oxygen.

Why not the others:
- **A:** False: Atom and ion.
- **B:** False: Different compounds.
- **C:** False: Those are isotopes.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are allotropes?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"CO and CO₂"},{"key":"b","text":"Na and Na⁺"},{"key":"c","text":"H₂O and H₂O₂"},{"key":"d","text":"O₂ and O₃"}]$j$::jsonb, 'engine:C1.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are allotropes?$j$ and x.options = $j$[{"key":"a","text":"CO and CO₂"},{"key":"b","text":"Na and Na⁺"},{"key":"c","text":"H₂O and H₂O₂"},{"key":"d","text":"O₂ and O₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Two forms of oxygen.

Why not the others:
- **A:** False: Different compounds.
- **B:** False: Atom and ion.
- **C:** False: Compounds, not element forms.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are NOT allotropes?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"O₂ and O₃"},{"key":"b","text":"C₆₀ and graphite"},{"key":"c","text":"H₂O and H₂O₂"},{"key":"d","text":"red phosphorus and white phosphorus"}]$j$::jsonb, 'engine:C1.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are NOT allotropes?$j$ and x.options = $j$[{"key":"a","text":"O₂ and O₃"},{"key":"b","text":"C₆₀ and graphite"},{"key":"c","text":"H₂O and H₂O₂"},{"key":"d","text":"red phosphorus and white phosphorus"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Compounds, not element forms.

Why not the others:
- **A:** True: Two forms of oxygen.
- **B:** True: Both pure carbon.
- **D:** True: Two forms of P.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are NOT allotropes?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"red phosphorus and white phosphorus"},{"key":"b","text":"O₂ and O₃"},{"key":"c","text":"C₆₀ and graphite"},{"key":"d","text":"CO and CO₂"}]$j$::jsonb, 'engine:C1.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are NOT allotropes?$j$ and x.options = $j$[{"key":"a","text":"red phosphorus and white phosphorus"},{"key":"b","text":"O₂ and O₃"},{"key":"c","text":"C₆₀ and graphite"},{"key":"d","text":"CO and CO₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Different compounds.

Why not the others:
- **A:** True: Two forms of P.
- **B:** True: Two forms of oxygen.
- **C:** True: Both pure carbon.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are NOT allotropes?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"¹²C and ¹⁴C"},{"key":"b","text":"diamond and graphite"},{"key":"c","text":"C₆₀ and graphite"},{"key":"d","text":"red phosphorus and white phosphorus"}]$j$::jsonb, 'engine:C1.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are NOT allotropes?$j$ and x.options = $j$[{"key":"a","text":"¹²C and ¹⁴C"},{"key":"b","text":"diamond and graphite"},{"key":"c","text":"C₆₀ and graphite"},{"key":"d","text":"red phosphorus and white phosphorus"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Those are isotopes.

Why not the others:
- **B:** True: Two forms of carbon.
- **C:** True: Both pure carbon.
- **D:** True: Two forms of P.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are NOT allotropes?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"H₂O and H₂O₂"},{"key":"b","text":"O₂ and O₃"},{"key":"c","text":"red phosphorus and white phosphorus"},{"key":"d","text":"diamond and graphite"}]$j$::jsonb, 'engine:C1.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are NOT allotropes?$j$ and x.options = $j$[{"key":"a","text":"H₂O and H₂O₂"},{"key":"b","text":"O₂ and O₃"},{"key":"c","text":"red phosphorus and white phosphorus"},{"key":"d","text":"diamond and graphite"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Compounds, not element forms.

Why not the others:
- **B:** True: Two forms of oxygen.
- **C:** True: Two forms of P.
- **D:** True: Two forms of carbon.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are NOT allotropes?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"C₆₀ and graphite"},{"key":"b","text":"Na and Na⁺"},{"key":"c","text":"O₂ and O₃"},{"key":"d","text":"red phosphorus and white phosphorus"}]$j$::jsonb, 'engine:C1.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are NOT allotropes?$j$ and x.options = $j$[{"key":"a","text":"C₆₀ and graphite"},{"key":"b","text":"Na and Na⁺"},{"key":"c","text":"O₂ and O₃"},{"key":"d","text":"red phosphorus and white phosphorus"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Atom and ion.

Why not the others:
- **A:** True: Both pure carbon.
- **C:** True: Two forms of oxygen.
- **D:** True: Two forms of P.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are NOT allotropes?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"red phosphorus and white phosphorus"},{"key":"b","text":"O₂ and O₃"},{"key":"c","text":"Na and Na⁺"},{"key":"d","text":"diamond and graphite"}]$j$::jsonb, 'engine:C1.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are NOT allotropes?$j$ and x.options = $j$[{"key":"a","text":"red phosphorus and white phosphorus"},{"key":"b","text":"O₂ and O₃"},{"key":"c","text":"Na and Na⁺"},{"key":"d","text":"diamond and graphite"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Atom and ion.

Why not the others:
- **A:** True: Two forms of P.
- **B:** True: Two forms of oxygen.
- **D:** True: Two forms of carbon.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are NOT allotropes?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"O₂ and O₃"},{"key":"b","text":"¹²C and ¹⁴C"},{"key":"c","text":"diamond and graphite"},{"key":"d","text":"C₆₀ and graphite"}]$j$::jsonb, 'engine:C1.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are NOT allotropes?$j$ and x.options = $j$[{"key":"a","text":"O₂ and O₃"},{"key":"b","text":"¹²C and ¹⁴C"},{"key":"c","text":"diamond and graphite"},{"key":"d","text":"C₆₀ and graphite"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Those are isotopes.

Why not the others:
- **A:** True: Two forms of oxygen.
- **C:** True: Two forms of carbon.
- **D:** True: Both pure carbon.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are NOT allotropes?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"¹²C and ¹⁴C"},{"key":"b","text":"diamond and graphite"},{"key":"c","text":"red phosphorus and white phosphorus"},{"key":"d","text":"O₂ and O₃"}]$j$::jsonb, 'engine:C1.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are NOT allotropes?$j$ and x.options = $j$[{"key":"a","text":"¹²C and ¹⁴C"},{"key":"b","text":"diamond and graphite"},{"key":"c","text":"red phosphorus and white phosphorus"},{"key":"d","text":"O₂ and O₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Those are isotopes.

Why not the others:
- **B:** True: Two forms of carbon.
- **C:** True: Two forms of P.
- **D:** True: Two forms of oxygen.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are allotropes?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"¹²C and ¹⁴C"},{"key":"b","text":"diamond and graphite"},{"key":"c","text":"H₂O and H₂O₂"},{"key":"d","text":"CO and CO₂"}]$j$::jsonb, 'engine:C1.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are allotropes?$j$ and x.options = $j$[{"key":"a","text":"¹²C and ¹⁴C"},{"key":"b","text":"diamond and graphite"},{"key":"c","text":"H₂O and H₂O₂"},{"key":"d","text":"CO and CO₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Two forms of carbon.

Why not the others:
- **A:** False: Those are isotopes.
- **C:** False: Compounds, not element forms.
- **D:** False: Different compounds.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are NOT allotropes?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"red phosphorus and white phosphorus"},{"key":"b","text":"CO and CO₂"},{"key":"c","text":"diamond and graphite"},{"key":"d","text":"O₂ and O₃"}]$j$::jsonb, 'engine:C1.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are NOT allotropes?$j$ and x.options = $j$[{"key":"a","text":"red phosphorus and white phosphorus"},{"key":"b","text":"CO and CO₂"},{"key":"c","text":"diamond and graphite"},{"key":"d","text":"O₂ and O₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Different compounds.

Why not the others:
- **A:** True: Two forms of P.
- **C:** True: Two forms of carbon.
- **D:** True: Two forms of oxygen.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The yellow flame seen when table salt is sprinkled into a fire is due to:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"the flame test of sodium (physical change)"},{"key":"b","text":"a chemical reaction making Na₂O"},{"key":"c","text":"burning of chlorine"},{"key":"d","text":"decomposition of NaCl"}]$j$::jsonb, 'engine:C1.1.q005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The yellow flame seen when table salt is sprinkled into a fire is due to:$j$ and x.options = $j$[{"key":"a","text":"the flame test of sodium (physical change)"},{"key":"b","text":"a chemical reaction making Na₂O"},{"key":"c","text":"burning of chlorine"},{"key":"d","text":"decomposition of NaCl"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Flame tests: Na yellow, K violet, Ca brick-red, Cu green — a physical change.

Why not the others:
- **B:** Flame colour is an atomic emission, a physical process.
- **C:** Chlorine gives no colour.
- **D:** NaCl does not decompose in a flame.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which reaction type is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"HCl + NaOH → NaCl + H₂O — neutralisation (double displacement)"},{"key":"b","text":"2KMnO₄ → K₂MnO₄ + MnO₂ + O₂ — combination"},{"key":"c","text":"BaCl₂ + Na₂SO₄ → BaSO₄↓ + 2NaCl — double displacement"},{"key":"d","text":"Zn + CuSO₄ → ZnSO₄ + Cu — displacement"}]$j$::jsonb, 'engine:C2.1.p007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which reaction type is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"HCl + NaOH → NaCl + H₂O — neutralisation (double displacement)"},{"key":"b","text":"2KMnO₄ → K₂MnO₄ + MnO₂ + O₂ — combination"},{"key":"c","text":"BaCl₂ + Na₂SO₄ → BaSO₄↓ + 2NaCl — double displacement"},{"key":"d","text":"Zn + CuSO₄ → ZnSO₄ + Cu — displacement"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Decomposition.

Why not the others:
- **A:** True: Acid + base.
- **C:** True: Partners swap.
- **D:** True: Element replaces element.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which reaction type is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2H₂ + O₂ → 2H₂O — combination"},{"key":"b","text":"Zn + CuSO₄ → ZnSO₄ + Cu — displacement"},{"key":"c","text":"HCl + NaOH → NaCl + H₂O — displacement"},{"key":"d","text":"CaCO₃ → CaO + CO₂ — decomposition"}]$j$::jsonb, 'engine:C2.1.p007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which reaction type is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"2H₂ + O₂ → 2H₂O — combination"},{"key":"b","text":"Zn + CuSO₄ → ZnSO₄ + Cu — displacement"},{"key":"c","text":"HCl + NaOH → NaCl + H₂O — displacement"},{"key":"d","text":"CaCO₃ → CaO + CO₂ — decomposition"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: No element replaces another.

Why not the others:
- **A:** True: Several → one.
- **B:** True: Element replaces element.
- **D:** True: One → several.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which reaction type is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Fe + 2HCl → FeCl₂ + H₂ — double displacement"},{"key":"b","text":"CO + CuO → Cu + CO₂ — displacement"},{"key":"c","text":"CaCO₃ → CaO + CO₂ — decomposition"},{"key":"d","text":"2KMnO₄ → K₂MnO₄ + MnO₂ + O₂ — combination"}]$j$::jsonb, 'engine:C2.1.p007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which reaction type is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Fe + 2HCl → FeCl₂ + H₂ — double displacement"},{"key":"b","text":"CO + CuO → Cu + CO₂ — displacement"},{"key":"c","text":"CaCO₃ → CaO + CO₂ — decomposition"},{"key":"d","text":"2KMnO₄ → K₂MnO₄ + MnO₂ + O₂ — combination"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: One → several.

Why not the others:
- **A:** False: Element Fe replaces H: displacement.
- **B:** False: No element reactant: not displacement (it is redox).
- **D:** False: Decomposition.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which reaction type is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"CO + CuO → Cu + CO₂ — displacement"},{"key":"b","text":"CaCO₃ → CaO + CO₂ — decomposition"},{"key":"c","text":"2KMnO₄ → K₂MnO₄ + MnO₂ + O₂ — combination"},{"key":"d","text":"HCl + NaOH → NaCl + H₂O — displacement"}]$j$::jsonb, 'engine:C2.1.p007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which reaction type is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"CO + CuO → Cu + CO₂ — displacement"},{"key":"b","text":"CaCO₃ → CaO + CO₂ — decomposition"},{"key":"c","text":"2KMnO₄ → K₂MnO₄ + MnO₂ + O₂ — combination"},{"key":"d","text":"HCl + NaOH → NaCl + H₂O — displacement"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: One → several.

Why not the others:
- **A:** False: No element reactant: not displacement (it is redox).
- **C:** False: Decomposition.
- **D:** False: No element replaces another.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which reaction type is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"CaO + H₂O → Ca(OH)₂ — decomposition"},{"key":"b","text":"CO + CuO → Cu + CO₂ — displacement"},{"key":"c","text":"HCl + NaOH → NaCl + H₂O — displacement"},{"key":"d","text":"BaCl₂ + Na₂SO₄ → BaSO₄↓ + 2NaCl — double displacement"}]$j$::jsonb, 'engine:C2.1.p007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which reaction type is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"CaO + H₂O → Ca(OH)₂ — decomposition"},{"key":"b","text":"CO + CuO → Cu + CO₂ — displacement"},{"key":"c","text":"HCl + NaOH → NaCl + H₂O — displacement"},{"key":"d","text":"BaCl₂ + Na₂SO₄ → BaSO₄↓ + 2NaCl — double displacement"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Partners swap.

Why not the others:
- **A:** False: It is combination.
- **B:** False: No element reactant: not displacement (it is redox).
- **C:** False: No element replaces another.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which reaction type is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"HCl + NaOH → NaCl + H₂O — neutralisation (double displacement)"},{"key":"b","text":"Fe + 2HCl → FeCl₂ + H₂ — double displacement"},{"key":"c","text":"Zn + CuSO₄ → ZnSO₄ + Cu — displacement"},{"key":"d","text":"CaCO₃ → CaO + CO₂ — decomposition"}]$j$::jsonb, 'engine:C2.1.p007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which reaction type is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"HCl + NaOH → NaCl + H₂O — neutralisation (double displacement)"},{"key":"b","text":"Fe + 2HCl → FeCl₂ + H₂ — double displacement"},{"key":"c","text":"Zn + CuSO₄ → ZnSO₄ + Cu — displacement"},{"key":"d","text":"CaCO₃ → CaO + CO₂ — decomposition"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Element Fe replaces H: displacement.

Why not the others:
- **A:** True: Acid + base.
- **C:** True: Element replaces element.
- **D:** True: One → several.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which reaction type is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Zn + CuSO₄ → ZnSO₄ + Cu — displacement"},{"key":"b","text":"BaCl₂ + Na₂SO₄ → BaSO₄↓ + 2NaCl — double displacement"},{"key":"c","text":"CaCO₃ → CaO + CO₂ — decomposition"},{"key":"d","text":"CaO + H₂O → Ca(OH)₂ — decomposition"}]$j$::jsonb, 'engine:C2.1.p007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which reaction type is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Zn + CuSO₄ → ZnSO₄ + Cu — displacement"},{"key":"b","text":"BaCl₂ + Na₂SO₄ → BaSO₄↓ + 2NaCl — double displacement"},{"key":"c","text":"CaCO₃ → CaO + CO₂ — decomposition"},{"key":"d","text":"CaO + H₂O → Ca(OH)₂ — decomposition"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: It is combination.

Why not the others:
- **A:** True: Element replaces element.
- **B:** True: Partners swap.
- **C:** True: One → several.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which reaction type is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Zn + CuSO₄ → ZnSO₄ + Cu — displacement"},{"key":"b","text":"HCl + NaOH → NaCl + H₂O — displacement"},{"key":"c","text":"HCl + NaOH → NaCl + H₂O — neutralisation (double displacement)"},{"key":"d","text":"BaCl₂ + Na₂SO₄ → BaSO₄↓ + 2NaCl — double displacement"}]$j$::jsonb, 'engine:C2.1.p007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which reaction type is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Zn + CuSO₄ → ZnSO₄ + Cu — displacement"},{"key":"b","text":"HCl + NaOH → NaCl + H₂O — displacement"},{"key":"c","text":"HCl + NaOH → NaCl + H₂O — neutralisation (double displacement)"},{"key":"d","text":"BaCl₂ + Na₂SO₄ → BaSO₄↓ + 2NaCl — double displacement"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: No element replaces another.

Why not the others:
- **A:** True: Element replaces element.
- **C:** True: Acid + base.
- **D:** True: Partners swap.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which reaction type is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"CaO + H₂O → Ca(OH)₂ — decomposition"},{"key":"b","text":"Zn + CuSO₄ → ZnSO₄ + Cu — displacement"},{"key":"c","text":"CO + CuO → Cu + CO₂ — displacement"},{"key":"d","text":"2KMnO₄ → K₂MnO₄ + MnO₂ + O₂ — combination"}]$j$::jsonb, 'engine:C2.1.p007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which reaction type is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"CaO + H₂O → Ca(OH)₂ — decomposition"},{"key":"b","text":"Zn + CuSO₄ → ZnSO₄ + Cu — displacement"},{"key":"c","text":"CO + CuO → Cu + CO₂ — displacement"},{"key":"d","text":"2KMnO₄ → K₂MnO₄ + MnO₂ + O₂ — combination"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Element replaces element.

Why not the others:
- **A:** False: It is combination.
- **C:** False: No element reactant: not displacement (it is redox).
- **D:** False: Decomposition.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which reaction type is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2H₂ + O₂ → 2H₂O — combination"},{"key":"b","text":"HCl + NaOH → NaCl + H₂O — displacement"},{"key":"c","text":"CaCO₃ → CaO + CO₂ — decomposition"},{"key":"d","text":"BaCl₂ + Na₂SO₄ → BaSO₄↓ + 2NaCl — double displacement"}]$j$::jsonb, 'engine:C2.1.p007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which reaction type is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"2H₂ + O₂ → 2H₂O — combination"},{"key":"b","text":"HCl + NaOH → NaCl + H₂O — displacement"},{"key":"c","text":"CaCO₃ → CaO + CO₂ — decomposition"},{"key":"d","text":"BaCl₂ + Na₂SO₄ → BaSO₄↓ + 2NaCl — double displacement"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: No element replaces another.

Why not the others:
- **A:** True: Several → one.
- **C:** True: One → several.
- **D:** True: Partners swap.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which reaction type is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2KMnO₄ → K₂MnO₄ + MnO₂ + O₂ — combination"},{"key":"b","text":"CaO + H₂O → Ca(OH)₂ — decomposition"},{"key":"c","text":"HCl + NaOH → NaCl + H₂O — neutralisation (double displacement)"},{"key":"d","text":"Fe + 2HCl → FeCl₂ + H₂ — double displacement"}]$j$::jsonb, 'engine:C2.1.p007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which reaction type is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"2KMnO₄ → K₂MnO₄ + MnO₂ + O₂ — combination"},{"key":"b","text":"CaO + H₂O → Ca(OH)₂ — decomposition"},{"key":"c","text":"HCl + NaOH → NaCl + H₂O — neutralisation (double displacement)"},{"key":"d","text":"Fe + 2HCl → FeCl₂ + H₂ — double displacement"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Acid + base.

Why not the others:
- **A:** False: Decomposition.
- **B:** False: It is combination.
- **D:** False: Element Fe replaces H: displacement.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which reaction type is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"CaCO₃ → CaO + CO₂ — decomposition"},{"key":"b","text":"HCl + NaOH → NaCl + H₂O — neutralisation (double displacement)"},{"key":"c","text":"Fe + 2HCl → FeCl₂ + H₂ — double displacement"},{"key":"d","text":"2H₂ + O₂ → 2H₂O — combination"}]$j$::jsonb, 'engine:C2.1.p007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which reaction type is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"CaCO₃ → CaO + CO₂ — decomposition"},{"key":"b","text":"HCl + NaOH → NaCl + H₂O — neutralisation (double displacement)"},{"key":"c","text":"Fe + 2HCl → FeCl₂ + H₂ — double displacement"},{"key":"d","text":"2H₂ + O₂ → 2H₂O — combination"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Element Fe replaces H: displacement.

Why not the others:
- **A:** True: One → several.
- **B:** True: Acid + base.
- **D:** True: Several → one.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which reaction type is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"CO + CuO → Cu + CO₂ — displacement"},{"key":"b","text":"CaO + H₂O → Ca(OH)₂ — decomposition"},{"key":"c","text":"2KMnO₄ → K₂MnO₄ + MnO₂ + O₂ — combination"},{"key":"d","text":"CaCO₃ → CaO + CO₂ — decomposition"}]$j$::jsonb, 'engine:C2.1.p007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which reaction type is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"CO + CuO → Cu + CO₂ — displacement"},{"key":"b","text":"CaO + H₂O → Ca(OH)₂ — decomposition"},{"key":"c","text":"2KMnO₄ → K₂MnO₄ + MnO₂ + O₂ — combination"},{"key":"d","text":"CaCO₃ → CaO + CO₂ — decomposition"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: One → several.

Why not the others:
- **A:** False: No element reactant: not displacement (it is redox).
- **B:** False: It is combination.
- **C:** False: Decomposition.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which reaction type is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2KMnO₄ → K₂MnO₄ + MnO₂ + O₂ — combination"},{"key":"b","text":"Fe + 2HCl → FeCl₂ + H₂ — double displacement"},{"key":"c","text":"CaO + H₂O → Ca(OH)₂ — decomposition"},{"key":"d","text":"Zn + CuSO₄ → ZnSO₄ + Cu — displacement"}]$j$::jsonb, 'engine:C2.1.p007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which reaction type is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"2KMnO₄ → K₂MnO₄ + MnO₂ + O₂ — combination"},{"key":"b","text":"Fe + 2HCl → FeCl₂ + H₂ — double displacement"},{"key":"c","text":"CaO + H₂O → Ca(OH)₂ — decomposition"},{"key":"d","text":"Zn + CuSO₄ → ZnSO₄ + Cu — displacement"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Element replaces element.

Why not the others:
- **A:** False: Decomposition.
- **B:** False: Element Fe replaces H: displacement.
- **C:** False: It is combination.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which reaction type is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Fe + 2HCl → FeCl₂ + H₂ — double displacement"},{"key":"b","text":"CaO + H₂O → Ca(OH)₂ — decomposition"},{"key":"c","text":"CO + CuO → Cu + CO₂ — displacement"},{"key":"d","text":"CaCO₃ → CaO + CO₂ — decomposition"}]$j$::jsonb, 'engine:C2.1.p007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which reaction type is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Fe + 2HCl → FeCl₂ + H₂ — double displacement"},{"key":"b","text":"CaO + H₂O → Ca(OH)₂ — decomposition"},{"key":"c","text":"CO + CuO → Cu + CO₂ — displacement"},{"key":"d","text":"CaCO₃ → CaO + CO₂ — decomposition"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: One → several.

Why not the others:
- **A:** False: Element Fe replaces H: displacement.
- **B:** False: It is combination.
- **C:** False: No element reactant: not displacement (it is redox).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which reaction type is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"BaCl₂ + Na₂SO₄ → BaSO₄↓ + 2NaCl — double displacement"},{"key":"b","text":"2KMnO₄ → K₂MnO₄ + MnO₂ + O₂ — combination"},{"key":"c","text":"CaCO₃ → CaO + CO₂ — decomposition"},{"key":"d","text":"Zn + CuSO₄ → ZnSO₄ + Cu — displacement"}]$j$::jsonb, 'engine:C2.1.p007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which reaction type is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"BaCl₂ + Na₂SO₄ → BaSO₄↓ + 2NaCl — double displacement"},{"key":"b","text":"2KMnO₄ → K₂MnO₄ + MnO₂ + O₂ — combination"},{"key":"c","text":"CaCO₃ → CaO + CO₂ — decomposition"},{"key":"d","text":"Zn + CuSO₄ → ZnSO₄ + Cu — displacement"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Decomposition.

Why not the others:
- **A:** True: Partners swap.
- **C:** True: One → several.
- **D:** True: Element replaces element.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which reaction type is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"HCl + NaOH → NaCl + H₂O — displacement"},{"key":"b","text":"HCl + NaOH → NaCl + H₂O — neutralisation (double displacement)"},{"key":"c","text":"BaCl₂ + Na₂SO₄ → BaSO₄↓ + 2NaCl — double displacement"},{"key":"d","text":"2H₂ + O₂ → 2H₂O — combination"}]$j$::jsonb, 'engine:C2.1.p007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which reaction type is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"HCl + NaOH → NaCl + H₂O — displacement"},{"key":"b","text":"HCl + NaOH → NaCl + H₂O — neutralisation (double displacement)"},{"key":"c","text":"BaCl₂ + Na₂SO₄ → BaSO₄↓ + 2NaCl — double displacement"},{"key":"d","text":"2H₂ + O₂ → 2H₂O — combination"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: No element replaces another.

Why not the others:
- **B:** True: Acid + base.
- **C:** True: Partners swap.
- **D:** True: Several → one.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which reaction type is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2KMnO₄ → K₂MnO₄ + MnO₂ + O₂ — combination"},{"key":"b","text":"HCl + NaOH → NaCl + H₂O — neutralisation (double displacement)"},{"key":"c","text":"CaCO₃ → CaO + CO₂ — decomposition"},{"key":"d","text":"BaCl₂ + Na₂SO₄ → BaSO₄↓ + 2NaCl — double displacement"}]$j$::jsonb, 'engine:C2.1.p007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which reaction type is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"2KMnO₄ → K₂MnO₄ + MnO₂ + O₂ — combination"},{"key":"b","text":"HCl + NaOH → NaCl + H₂O — neutralisation (double displacement)"},{"key":"c","text":"CaCO₃ → CaO + CO₂ — decomposition"},{"key":"d","text":"BaCl₂ + Na₂SO₄ → BaSO₄↓ + 2NaCl — double displacement"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Decomposition.

Why not the others:
- **B:** True: Acid + base.
- **C:** True: One → several.
- **D:** True: Partners swap.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which reaction type is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Fe + 2HCl → FeCl₂ + H₂ — double displacement"},{"key":"b","text":"CO + CuO → Cu + CO₂ — displacement"},{"key":"c","text":"HCl + NaOH → NaCl + H₂O — neutralisation (double displacement)"},{"key":"d","text":"CaO + H₂O → Ca(OH)₂ — decomposition"}]$j$::jsonb, 'engine:C2.1.p007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which reaction type is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Fe + 2HCl → FeCl₂ + H₂ — double displacement"},{"key":"b","text":"CO + CuO → Cu + CO₂ — displacement"},{"key":"c","text":"HCl + NaOH → NaCl + H₂O — neutralisation (double displacement)"},{"key":"d","text":"CaO + H₂O → Ca(OH)₂ — decomposition"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Acid + base.

Why not the others:
- **A:** False: Element Fe replaces H: displacement.
- **B:** False: No element reactant: not displacement (it is redox).
- **D:** False: It is combination.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which reaction type is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2H₂ + O₂ → 2H₂O — combination"},{"key":"b","text":"HCl + NaOH → NaCl + H₂O — displacement"},{"key":"c","text":"Fe + 2HCl → FeCl₂ + H₂ — double displacement"},{"key":"d","text":"CO + CuO → Cu + CO₂ — displacement"}]$j$::jsonb, 'engine:C2.1.p007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which reaction type is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"2H₂ + O₂ → 2H₂O — combination"},{"key":"b","text":"HCl + NaOH → NaCl + H₂O — displacement"},{"key":"c","text":"Fe + 2HCl → FeCl₂ + H₂ — double displacement"},{"key":"d","text":"CO + CuO → Cu + CO₂ — displacement"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Several → one.

Why not the others:
- **B:** False: No element replaces another.
- **C:** False: Element Fe replaces H: displacement.
- **D:** False: No element reactant: not displacement (it is redox).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which reaction type is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2H₂ + O₂ → 2H₂O — combination"},{"key":"b","text":"BaCl₂ + Na₂SO₄ → BaSO₄↓ + 2NaCl — double displacement"},{"key":"c","text":"CO + CuO → Cu + CO₂ — displacement"},{"key":"d","text":"CaCO₃ → CaO + CO₂ — decomposition"}]$j$::jsonb, 'engine:C2.1.p007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which reaction type is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"2H₂ + O₂ → 2H₂O — combination"},{"key":"b","text":"BaCl₂ + Na₂SO₄ → BaSO₄↓ + 2NaCl — double displacement"},{"key":"c","text":"CO + CuO → Cu + CO₂ — displacement"},{"key":"d","text":"CaCO₃ → CaO + CO₂ — decomposition"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: No element reactant: not displacement (it is redox).

Why not the others:
- **A:** True: Several → one.
- **B:** True: Partners swap.
- **D:** True: One → several.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which reaction type is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"HCl + NaOH → NaCl + H₂O — displacement"},{"key":"b","text":"CO + CuO → Cu + CO₂ — displacement"},{"key":"c","text":"CaO + H₂O → Ca(OH)₂ — decomposition"},{"key":"d","text":"Zn + CuSO₄ → ZnSO₄ + Cu — displacement"}]$j$::jsonb, 'engine:C2.1.p007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which reaction type is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"HCl + NaOH → NaCl + H₂O — displacement"},{"key":"b","text":"CO + CuO → Cu + CO₂ — displacement"},{"key":"c","text":"CaO + H₂O → Ca(OH)₂ — decomposition"},{"key":"d","text":"Zn + CuSO₄ → ZnSO₄ + Cu — displacement"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Element replaces element.

Why not the others:
- **A:** False: No element replaces another.
- **B:** False: No element reactant: not displacement (it is redox).
- **C:** False: It is combination.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which reaction type is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Zn + CuSO₄ → ZnSO₄ + Cu — displacement"},{"key":"b","text":"CO + CuO → Cu + CO₂ — displacement"},{"key":"c","text":"Fe + 2HCl → FeCl₂ + H₂ — double displacement"},{"key":"d","text":"HCl + NaOH → NaCl + H₂O — displacement"}]$j$::jsonb, 'engine:C2.1.p007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which reaction type is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Zn + CuSO₄ → ZnSO₄ + Cu — displacement"},{"key":"b","text":"CO + CuO → Cu + CO₂ — displacement"},{"key":"c","text":"Fe + 2HCl → FeCl₂ + H₂ — double displacement"},{"key":"d","text":"HCl + NaOH → NaCl + H₂O — displacement"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Element replaces element.

Why not the others:
- **B:** False: No element reactant: not displacement (it is redox).
- **C:** False: Element Fe replaces H: displacement.
- **D:** False: No element replaces another.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which reaction type is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Fe + 2HCl → FeCl₂ + H₂ — double displacement"},{"key":"b","text":"CaO + H₂O → Ca(OH)₂ — decomposition"},{"key":"c","text":"2KMnO₄ → K₂MnO₄ + MnO₂ + O₂ — combination"},{"key":"d","text":"2H₂ + O₂ → 2H₂O — combination"}]$j$::jsonb, 'engine:C2.1.p007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which reaction type is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Fe + 2HCl → FeCl₂ + H₂ — double displacement"},{"key":"b","text":"CaO + H₂O → Ca(OH)₂ — decomposition"},{"key":"c","text":"2KMnO₄ → K₂MnO₄ + MnO₂ + O₂ — combination"},{"key":"d","text":"2H₂ + O₂ → 2H₂O — combination"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Several → one.

Why not the others:
- **A:** False: Element Fe replaces H: displacement.
- **B:** False: It is combination.
- **C:** False: Decomposition.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which reaction type is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"HCl + NaOH → NaCl + H₂O — displacement"},{"key":"b","text":"CaO + H₂O → Ca(OH)₂ — decomposition"},{"key":"c","text":"2KMnO₄ → K₂MnO₄ + MnO₂ + O₂ — combination"},{"key":"d","text":"HCl + NaOH → NaCl + H₂O — neutralisation (double displacement)"}]$j$::jsonb, 'engine:C2.1.p007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which reaction type is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"HCl + NaOH → NaCl + H₂O — displacement"},{"key":"b","text":"CaO + H₂O → Ca(OH)₂ — decomposition"},{"key":"c","text":"2KMnO₄ → K₂MnO₄ + MnO₂ + O₂ — combination"},{"key":"d","text":"HCl + NaOH → NaCl + H₂O — neutralisation (double displacement)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Acid + base.

Why not the others:
- **A:** False: No element replaces another.
- **B:** False: It is combination.
- **C:** False: Decomposition.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which reaction type is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Fe + 2HCl → FeCl₂ + H₂ — double displacement"},{"key":"b","text":"CaO + H₂O → Ca(OH)₂ — decomposition"},{"key":"c","text":"CaCO₃ → CaO + CO₂ — decomposition"},{"key":"d","text":"HCl + NaOH → NaCl + H₂O — displacement"}]$j$::jsonb, 'engine:C2.1.p007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which reaction type is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Fe + 2HCl → FeCl₂ + H₂ — double displacement"},{"key":"b","text":"CaO + H₂O → Ca(OH)₂ — decomposition"},{"key":"c","text":"CaCO₃ → CaO + CO₂ — decomposition"},{"key":"d","text":"HCl + NaOH → NaCl + H₂O — displacement"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: One → several.

Why not the others:
- **A:** False: Element Fe replaces H: displacement.
- **B:** False: It is combination.
- **D:** False: No element replaces another.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which reaction type is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2H₂ + O₂ → 2H₂O — combination"},{"key":"b","text":"CaO + H₂O → Ca(OH)₂ — decomposition"},{"key":"c","text":"CO + CuO → Cu + CO₂ — displacement"},{"key":"d","text":"HCl + NaOH → NaCl + H₂O — displacement"}]$j$::jsonb, 'engine:C2.1.p007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which reaction type is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"2H₂ + O₂ → 2H₂O — combination"},{"key":"b","text":"CaO + H₂O → Ca(OH)₂ — decomposition"},{"key":"c","text":"CO + CuO → Cu + CO₂ — displacement"},{"key":"d","text":"HCl + NaOH → NaCl + H₂O — displacement"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Several → one.

Why not the others:
- **B:** False: It is combination.
- **C:** False: No element reactant: not displacement (it is redox).
- **D:** False: No element replaces another.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which reaction type is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"BaCl₂ + Na₂SO₄ → BaSO₄↓ + 2NaCl — double displacement"},{"key":"b","text":"CaCO₃ → CaO + CO₂ — decomposition"},{"key":"c","text":"Zn + CuSO₄ → ZnSO₄ + Cu — displacement"},{"key":"d","text":"HCl + NaOH → NaCl + H₂O — displacement"}]$j$::jsonb, 'engine:C2.1.p007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which reaction type is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"BaCl₂ + Na₂SO₄ → BaSO₄↓ + 2NaCl — double displacement"},{"key":"b","text":"CaCO₃ → CaO + CO₂ — decomposition"},{"key":"c","text":"Zn + CuSO₄ → ZnSO₄ + Cu — displacement"},{"key":"d","text":"HCl + NaOH → NaCl + H₂O — displacement"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: No element replaces another.

Why not the others:
- **A:** True: Partners swap.
- **B:** True: One → several.
- **C:** True: Element replaces element.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which reaction type is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"HCl + NaOH → NaCl + H₂O — displacement"},{"key":"b","text":"2KMnO₄ → K₂MnO₄ + MnO₂ + O₂ — combination"},{"key":"c","text":"Fe + 2HCl → FeCl₂ + H₂ — double displacement"},{"key":"d","text":"HCl + NaOH → NaCl + H₂O — neutralisation (double displacement)"}]$j$::jsonb, 'engine:C2.1.p007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which reaction type is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"HCl + NaOH → NaCl + H₂O — displacement"},{"key":"b","text":"2KMnO₄ → K₂MnO₄ + MnO₂ + O₂ — combination"},{"key":"c","text":"Fe + 2HCl → FeCl₂ + H₂ — double displacement"},{"key":"d","text":"HCl + NaOH → NaCl + H₂O — neutralisation (double displacement)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Acid + base.

Why not the others:
- **A:** False: No element replaces another.
- **B:** False: Decomposition.
- **C:** False: Element Fe replaces H: displacement.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which reaction type is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Zn + CuSO₄ → ZnSO₄ + Cu — displacement"},{"key":"b","text":"HCl + NaOH → NaCl + H₂O — neutralisation (double displacement)"},{"key":"c","text":"CaCO₃ → CaO + CO₂ — decomposition"},{"key":"d","text":"HCl + NaOH → NaCl + H₂O — displacement"}]$j$::jsonb, 'engine:C2.1.p007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which reaction type is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Zn + CuSO₄ → ZnSO₄ + Cu — displacement"},{"key":"b","text":"HCl + NaOH → NaCl + H₂O — neutralisation (double displacement)"},{"key":"c","text":"CaCO₃ → CaO + CO₂ — decomposition"},{"key":"d","text":"HCl + NaOH → NaCl + H₂O — displacement"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: No element replaces another.

Why not the others:
- **A:** True: Element replaces element.
- **B:** True: Acid + base.
- **C:** True: One → several.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are NOT homologues?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"HCOOH and CH₃COOH"},{"key":"b","text":"O₂ and O₃"},{"key":"c","text":"CH₃OH and C₂H₅OH"},{"key":"d","text":"C₂H₄ and C₃H₆ (propene)"}]$j$::jsonb, 'engine:C2.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are NOT homologues?$j$ and x.options = $j$[{"key":"a","text":"HCOOH and CH₃COOH"},{"key":"b","text":"O₂ and O₃"},{"key":"c","text":"CH₃OH and C₂H₅OH"},{"key":"d","text":"C₂H₄ and C₃H₆ (propene)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Allotropes.

Why not the others:
- **A:** True: Both carboxylic acids.
- **C:** True: Both alcohols.
- **D:** True: Both alkenes, differ by CH₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are homologues?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"C₂H₅OH and CH₃COOH"},{"key":"b","text":"CH₃CH₂OH and CH₃OCH₃"},{"key":"c","text":"C₂H₄ and C₃H₆ (propene)"},{"key":"d","text":"C₂H₄ and C₂H₆"}]$j$::jsonb, 'engine:C2.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are homologues?$j$ and x.options = $j$[{"key":"a","text":"C₂H₅OH and CH₃COOH"},{"key":"b","text":"CH₃CH₂OH and CH₃OCH₃"},{"key":"c","text":"C₂H₄ and C₃H₆ (propene)"},{"key":"d","text":"C₂H₄ and C₂H₆"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Both alkenes, differ by CH₂.

Why not the others:
- **A:** False: Different functional groups.
- **B:** False: Isomers, not homologues.
- **D:** False: Different classes (alkene vs alkane), same C.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are homologues?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CH₃OH and C₂H₅OH"},{"key":"b","text":"O₂ and O₃"},{"key":"c","text":"CH₃CH₂OH and CH₃OCH₃"},{"key":"d","text":"C₂H₅OH and CH₃COOH"}]$j$::jsonb, 'engine:C2.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are homologues?$j$ and x.options = $j$[{"key":"a","text":"CH₃OH and C₂H₅OH"},{"key":"b","text":"O₂ and O₃"},{"key":"c","text":"CH₃CH₂OH and CH₃OCH₃"},{"key":"d","text":"C₂H₅OH and CH₃COOH"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Both alcohols.

Why not the others:
- **B:** False: Allotropes.
- **C:** False: Isomers, not homologues.
- **D:** False: Different functional groups.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are homologues?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"C₂H₄ and C₂H₆"},{"key":"b","text":"O₂ and O₃"},{"key":"c","text":"CH₃CH₂OH and CH₃OCH₃"},{"key":"d","text":"HCOOH and CH₃COOH"}]$j$::jsonb, 'engine:C2.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are homologues?$j$ and x.options = $j$[{"key":"a","text":"C₂H₄ and C₂H₆"},{"key":"b","text":"O₂ and O₃"},{"key":"c","text":"CH₃CH₂OH and CH₃OCH₃"},{"key":"d","text":"HCOOH and CH₃COOH"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Both carboxylic acids.

Why not the others:
- **A:** False: Different classes (alkene vs alkane), same C.
- **B:** False: Allotropes.
- **C:** False: Isomers, not homologues.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are homologues?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CH₃CH₂OH and CH₃OCH₃"},{"key":"b","text":"C₂H₅OH and CH₃COOH"},{"key":"c","text":"C₂H₄ and C₂H₆"},{"key":"d","text":"CH₃OH and C₂H₅OH"}]$j$::jsonb, 'engine:C2.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are homologues?$j$ and x.options = $j$[{"key":"a","text":"CH₃CH₂OH and CH₃OCH₃"},{"key":"b","text":"C₂H₅OH and CH₃COOH"},{"key":"c","text":"C₂H₄ and C₂H₆"},{"key":"d","text":"CH₃OH and C₂H₅OH"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Both alcohols.

Why not the others:
- **A:** False: Isomers, not homologues.
- **B:** False: Different functional groups.
- **C:** False: Different classes (alkene vs alkane), same C.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are homologues?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CH₄ and C₃H₈"},{"key":"b","text":"C₂H₅OH and CH₃COOH"},{"key":"c","text":"C₂H₄ and C₂H₆"},{"key":"d","text":"O₂ and O₃"}]$j$::jsonb, 'engine:C2.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are homologues?$j$ and x.options = $j$[{"key":"a","text":"CH₄ and C₃H₈"},{"key":"b","text":"C₂H₅OH and CH₃COOH"},{"key":"c","text":"C₂H₄ and C₂H₆"},{"key":"d","text":"O₂ and O₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Both alkanes, differ by 2 CH₂.

Why not the others:
- **B:** False: Different functional groups.
- **C:** False: Different classes (alkene vs alkane), same C.
- **D:** False: Allotropes.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are homologues?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CH₃CH₂OH and CH₃OCH₃"},{"key":"b","text":"CH₄ and C₃H₈"},{"key":"c","text":"O₂ and O₃"},{"key":"d","text":"C₂H₄ and C₂H₆"}]$j$::jsonb, 'engine:C2.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are homologues?$j$ and x.options = $j$[{"key":"a","text":"CH₃CH₂OH and CH₃OCH₃"},{"key":"b","text":"CH₄ and C₃H₈"},{"key":"c","text":"O₂ and O₃"},{"key":"d","text":"C₂H₄ and C₂H₆"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Both alkanes, differ by 2 CH₂.

Why not the others:
- **A:** False: Isomers, not homologues.
- **C:** False: Allotropes.
- **D:** False: Different classes (alkene vs alkane), same C.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are NOT homologues?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"C₂H₅OH and CH₃COOH"},{"key":"b","text":"CH₄ and C₃H₈"},{"key":"c","text":"CH₃OH and C₂H₅OH"},{"key":"d","text":"HCOOH and CH₃COOH"}]$j$::jsonb, 'engine:C2.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are NOT homologues?$j$ and x.options = $j$[{"key":"a","text":"C₂H₅OH and CH₃COOH"},{"key":"b","text":"CH₄ and C₃H₈"},{"key":"c","text":"CH₃OH and C₂H₅OH"},{"key":"d","text":"HCOOH and CH₃COOH"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Different functional groups.

Why not the others:
- **B:** True: Both alkanes, differ by 2 CH₂.
- **C:** True: Both alcohols.
- **D:** True: Both carboxylic acids.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are NOT homologues?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CH₃CH₂OH and CH₃OCH₃"},{"key":"b","text":"CH₄ and C₃H₈"},{"key":"c","text":"C₂H₄ and C₃H₆ (propene)"},{"key":"d","text":"HCOOH and CH₃COOH"}]$j$::jsonb, 'engine:C2.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are NOT homologues?$j$ and x.options = $j$[{"key":"a","text":"CH₃CH₂OH and CH₃OCH₃"},{"key":"b","text":"CH₄ and C₃H₈"},{"key":"c","text":"C₂H₄ and C₃H₆ (propene)"},{"key":"d","text":"HCOOH and CH₃COOH"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Isomers, not homologues.

Why not the others:
- **B:** True: Both alkanes, differ by 2 CH₂.
- **C:** True: Both alkenes, differ by CH₂.
- **D:** True: Both carboxylic acids.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are homologues?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"HCOOH and CH₃COOH"},{"key":"b","text":"C₂H₅OH and CH₃COOH"},{"key":"c","text":"CH₃CH₂OH and CH₃OCH₃"},{"key":"d","text":"C₂H₄ and C₂H₆"}]$j$::jsonb, 'engine:C2.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are homologues?$j$ and x.options = $j$[{"key":"a","text":"HCOOH and CH₃COOH"},{"key":"b","text":"C₂H₅OH and CH₃COOH"},{"key":"c","text":"CH₃CH₂OH and CH₃OCH₃"},{"key":"d","text":"C₂H₄ and C₂H₆"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Both carboxylic acids.

Why not the others:
- **B:** False: Different functional groups.
- **C:** False: Isomers, not homologues.
- **D:** False: Different classes (alkene vs alkane), same C.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are homologues?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CH₃CH₂OH and CH₃OCH₃"},{"key":"b","text":"C₂H₄ and C₃H₆ (propene)"},{"key":"c","text":"O₂ and O₃"},{"key":"d","text":"C₂H₅OH and CH₃COOH"}]$j$::jsonb, 'engine:C2.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are homologues?$j$ and x.options = $j$[{"key":"a","text":"CH₃CH₂OH and CH₃OCH₃"},{"key":"b","text":"C₂H₄ and C₃H₆ (propene)"},{"key":"c","text":"O₂ and O₃"},{"key":"d","text":"C₂H₅OH and CH₃COOH"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Both alkenes, differ by CH₂.

Why not the others:
- **A:** False: Isomers, not homologues.
- **C:** False: Allotropes.
- **D:** False: Different functional groups.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are homologues?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CH₃CH₂OH and CH₃OCH₃"},{"key":"b","text":"CH₄ and C₃H₈"},{"key":"c","text":"C₂H₅OH and CH₃COOH"},{"key":"d","text":"C₂H₄ and C₂H₆"}]$j$::jsonb, 'engine:C2.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are homologues?$j$ and x.options = $j$[{"key":"a","text":"CH₃CH₂OH and CH₃OCH₃"},{"key":"b","text":"CH₄ and C₃H₈"},{"key":"c","text":"C₂H₅OH and CH₃COOH"},{"key":"d","text":"C₂H₄ and C₂H₆"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Both alkanes, differ by 2 CH₂.

Why not the others:
- **A:** False: Isomers, not homologues.
- **C:** False: Different functional groups.
- **D:** False: Different classes (alkene vs alkane), same C.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are NOT homologues?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CH₃OH and C₂H₅OH"},{"key":"b","text":"HCOOH and CH₃COOH"},{"key":"c","text":"C₂H₄ and C₃H₆ (propene)"},{"key":"d","text":"C₂H₅OH and CH₃COOH"}]$j$::jsonb, 'engine:C2.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are NOT homologues?$j$ and x.options = $j$[{"key":"a","text":"CH₃OH and C₂H₅OH"},{"key":"b","text":"HCOOH and CH₃COOH"},{"key":"c","text":"C₂H₄ and C₃H₆ (propene)"},{"key":"d","text":"C₂H₅OH and CH₃COOH"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Different functional groups.

Why not the others:
- **A:** True: Both alcohols.
- **B:** True: Both carboxylic acids.
- **C:** True: Both alkenes, differ by CH₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are homologues?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"C₂H₄ and C₂H₆"},{"key":"b","text":"O₂ and O₃"},{"key":"c","text":"C₂H₄ and C₃H₆ (propene)"},{"key":"d","text":"CH₃CH₂OH and CH₃OCH₃"}]$j$::jsonb, 'engine:C2.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are homologues?$j$ and x.options = $j$[{"key":"a","text":"C₂H₄ and C₂H₆"},{"key":"b","text":"O₂ and O₃"},{"key":"c","text":"C₂H₄ and C₃H₆ (propene)"},{"key":"d","text":"CH₃CH₂OH and CH₃OCH₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Both alkenes, differ by CH₂.

Why not the others:
- **A:** False: Different classes (alkene vs alkane), same C.
- **B:** False: Allotropes.
- **D:** False: Isomers, not homologues.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are NOT homologues?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CH₃OH and C₂H₅OH"},{"key":"b","text":"CH₄ and C₃H₈"},{"key":"c","text":"C₂H₄ and C₃H₆ (propene)"},{"key":"d","text":"C₂H₅OH and CH₃COOH"}]$j$::jsonb, 'engine:C2.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are NOT homologues?$j$ and x.options = $j$[{"key":"a","text":"CH₃OH and C₂H₅OH"},{"key":"b","text":"CH₄ and C₃H₈"},{"key":"c","text":"C₂H₄ and C₃H₆ (propene)"},{"key":"d","text":"C₂H₅OH and CH₃COOH"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Different functional groups.

Why not the others:
- **A:** True: Both alcohols.
- **B:** True: Both alkanes, differ by 2 CH₂.
- **C:** True: Both alkenes, differ by CH₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are NOT homologues?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CH₄ and C₃H₈"},{"key":"b","text":"C₂H₄ and C₃H₆ (propene)"},{"key":"c","text":"HCOOH and CH₃COOH"},{"key":"d","text":"C₂H₅OH and CH₃COOH"}]$j$::jsonb, 'engine:C2.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are NOT homologues?$j$ and x.options = $j$[{"key":"a","text":"CH₄ and C₃H₈"},{"key":"b","text":"C₂H₄ and C₃H₆ (propene)"},{"key":"c","text":"HCOOH and CH₃COOH"},{"key":"d","text":"C₂H₅OH and CH₃COOH"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Different functional groups.

Why not the others:
- **A:** True: Both alkanes, differ by 2 CH₂.
- **B:** True: Both alkenes, differ by CH₂.
- **C:** True: Both carboxylic acids.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are homologues?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CH₃CH₂OH and CH₃OCH₃"},{"key":"b","text":"O₂ and O₃"},{"key":"c","text":"C₂H₅OH and CH₃COOH"},{"key":"d","text":"CH₄ and C₃H₈"}]$j$::jsonb, 'engine:C2.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are homologues?$j$ and x.options = $j$[{"key":"a","text":"CH₃CH₂OH and CH₃OCH₃"},{"key":"b","text":"O₂ and O₃"},{"key":"c","text":"C₂H₅OH and CH₃COOH"},{"key":"d","text":"CH₄ and C₃H₈"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Both alkanes, differ by 2 CH₂.

Why not the others:
- **A:** False: Isomers, not homologues.
- **B:** False: Allotropes.
- **C:** False: Different functional groups.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are NOT homologues?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"HCOOH and CH₃COOH"},{"key":"b","text":"CH₄ and C₃H₈"},{"key":"c","text":"CH₃CH₂OH and CH₃OCH₃"},{"key":"d","text":"CH₃OH and C₂H₅OH"}]$j$::jsonb, 'engine:C2.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are NOT homologues?$j$ and x.options = $j$[{"key":"a","text":"HCOOH and CH₃COOH"},{"key":"b","text":"CH₄ and C₃H₈"},{"key":"c","text":"CH₃CH₂OH and CH₃OCH₃"},{"key":"d","text":"CH₃OH and C₂H₅OH"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Isomers, not homologues.

Why not the others:
- **A:** True: Both carboxylic acids.
- **B:** True: Both alkanes, differ by 2 CH₂.
- **D:** True: Both alcohols.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are homologues?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"HCOOH and CH₃COOH"},{"key":"b","text":"CH₃CH₂OH and CH₃OCH₃"},{"key":"c","text":"O₂ and O₃"},{"key":"d","text":"C₂H₅OH and CH₃COOH"}]$j$::jsonb, 'engine:C2.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are homologues?$j$ and x.options = $j$[{"key":"a","text":"HCOOH and CH₃COOH"},{"key":"b","text":"CH₃CH₂OH and CH₃OCH₃"},{"key":"c","text":"O₂ and O₃"},{"key":"d","text":"C₂H₅OH and CH₃COOH"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Both carboxylic acids.

Why not the others:
- **B:** False: Isomers, not homologues.
- **C:** False: Allotropes.
- **D:** False: Different functional groups.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are NOT homologues?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"HCOOH and CH₃COOH"},{"key":"b","text":"CH₄ and C₃H₈"},{"key":"c","text":"C₂H₄ and C₂H₆"},{"key":"d","text":"CH₃OH and C₂H₅OH"}]$j$::jsonb, 'engine:C2.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are NOT homologues?$j$ and x.options = $j$[{"key":"a","text":"HCOOH and CH₃COOH"},{"key":"b","text":"CH₄ and C₃H₈"},{"key":"c","text":"C₂H₄ and C₂H₆"},{"key":"d","text":"CH₃OH and C₂H₅OH"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Different classes (alkene vs alkane), same C.

Why not the others:
- **A:** True: Both carboxylic acids.
- **B:** True: Both alkanes, differ by 2 CH₂.
- **D:** True: Both alcohols.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are NOT homologues?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CH₃OH and C₂H₅OH"},{"key":"b","text":"CH₄ and C₃H₈"},{"key":"c","text":"CH₃CH₂OH and CH₃OCH₃"},{"key":"d","text":"C₂H₄ and C₃H₆ (propene)"}]$j$::jsonb, 'engine:C2.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are NOT homologues?$j$ and x.options = $j$[{"key":"a","text":"CH₃OH and C₂H₅OH"},{"key":"b","text":"CH₄ and C₃H₈"},{"key":"c","text":"CH₃CH₂OH and CH₃OCH₃"},{"key":"d","text":"C₂H₄ and C₃H₆ (propene)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Isomers, not homologues.

Why not the others:
- **A:** True: Both alcohols.
- **B:** True: Both alkanes, differ by 2 CH₂.
- **D:** True: Both alkenes, differ by CH₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are NOT homologues?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CH₄ and C₃H₈"},{"key":"b","text":"O₂ and O₃"},{"key":"c","text":"CH₃OH and C₂H₅OH"},{"key":"d","text":"HCOOH and CH₃COOH"}]$j$::jsonb, 'engine:C2.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are NOT homologues?$j$ and x.options = $j$[{"key":"a","text":"CH₄ and C₃H₈"},{"key":"b","text":"O₂ and O₃"},{"key":"c","text":"CH₃OH and C₂H₅OH"},{"key":"d","text":"HCOOH and CH₃COOH"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Allotropes.

Why not the others:
- **A:** True: Both alkanes, differ by 2 CH₂.
- **C:** True: Both alcohols.
- **D:** True: Both carboxylic acids.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are NOT homologues?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"HCOOH and CH₃COOH"},{"key":"b","text":"C₂H₄ and C₂H₆"},{"key":"c","text":"C₂H₄ and C₃H₆ (propene)"},{"key":"d","text":"CH₃OH and C₂H₅OH"}]$j$::jsonb, 'engine:C2.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are NOT homologues?$j$ and x.options = $j$[{"key":"a","text":"HCOOH and CH₃COOH"},{"key":"b","text":"C₂H₄ and C₂H₆"},{"key":"c","text":"C₂H₄ and C₃H₆ (propene)"},{"key":"d","text":"CH₃OH and C₂H₅OH"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Different classes (alkene vs alkane), same C.

Why not the others:
- **A:** True: Both carboxylic acids.
- **C:** True: Both alkenes, differ by CH₂.
- **D:** True: Both alcohols.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are NOT homologues?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CH₃CH₂OH and CH₃OCH₃"},{"key":"b","text":"CH₃OH and C₂H₅OH"},{"key":"c","text":"C₂H₄ and C₃H₆ (propene)"},{"key":"d","text":"HCOOH and CH₃COOH"}]$j$::jsonb, 'engine:C2.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are NOT homologues?$j$ and x.options = $j$[{"key":"a","text":"CH₃CH₂OH and CH₃OCH₃"},{"key":"b","text":"CH₃OH and C₂H₅OH"},{"key":"c","text":"C₂H₄ and C₃H₆ (propene)"},{"key":"d","text":"HCOOH and CH₃COOH"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Isomers, not homologues.

Why not the others:
- **B:** True: Both alcohols.
- **C:** True: Both alkenes, differ by CH₂.
- **D:** True: Both carboxylic acids.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are NOT homologues?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CH₃OH and C₂H₅OH"},{"key":"b","text":"O₂ and O₃"},{"key":"c","text":"CH₄ and C₃H₈"},{"key":"d","text":"C₂H₄ and C₃H₆ (propene)"}]$j$::jsonb, 'engine:C2.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are NOT homologues?$j$ and x.options = $j$[{"key":"a","text":"CH₃OH and C₂H₅OH"},{"key":"b","text":"O₂ and O₃"},{"key":"c","text":"CH₄ and C₃H₈"},{"key":"d","text":"C₂H₄ and C₃H₆ (propene)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Allotropes.

Why not the others:
- **A:** True: Both alcohols.
- **C:** True: Both alkanes, differ by 2 CH₂.
- **D:** True: Both alkenes, differ by CH₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are NOT homologues?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"C₂H₄ and C₃H₆ (propene)"},{"key":"b","text":"C₂H₄ and C₂H₆"},{"key":"c","text":"CH₃OH and C₂H₅OH"},{"key":"d","text":"CH₄ and C₃H₈"}]$j$::jsonb, 'engine:C2.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are NOT homologues?$j$ and x.options = $j$[{"key":"a","text":"C₂H₄ and C₃H₆ (propene)"},{"key":"b","text":"C₂H₄ and C₂H₆"},{"key":"c","text":"CH₃OH and C₂H₅OH"},{"key":"d","text":"CH₄ and C₃H₈"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Different classes (alkene vs alkane), same C.

Why not the others:
- **A:** True: Both alkenes, differ by CH₂.
- **C:** True: Both alcohols.
- **D:** True: Both alkanes, differ by 2 CH₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are homologues?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"C₂H₄ and C₂H₆"},{"key":"b","text":"CH₃OH and C₂H₅OH"},{"key":"c","text":"O₂ and O₃"},{"key":"d","text":"C₂H₅OH and CH₃COOH"}]$j$::jsonb, 'engine:C2.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are homologues?$j$ and x.options = $j$[{"key":"a","text":"C₂H₄ and C₂H₆"},{"key":"b","text":"CH₃OH and C₂H₅OH"},{"key":"c","text":"O₂ and O₃"},{"key":"d","text":"C₂H₅OH and CH₃COOH"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Both alcohols.

Why not the others:
- **A:** False: Different classes (alkene vs alkane), same C.
- **C:** False: Allotropes.
- **D:** False: Different functional groups.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are NOT homologues?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"C₂H₄ and C₃H₆ (propene)"},{"key":"b","text":"O₂ and O₃"},{"key":"c","text":"HCOOH and CH₃COOH"},{"key":"d","text":"CH₄ and C₃H₈"}]$j$::jsonb, 'engine:C2.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are NOT homologues?$j$ and x.options = $j$[{"key":"a","text":"C₂H₄ and C₃H₆ (propene)"},{"key":"b","text":"O₂ and O₃"},{"key":"c","text":"HCOOH and CH₃COOH"},{"key":"d","text":"CH₄ and C₃H₈"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Allotropes.

Why not the others:
- **A:** True: Both alkenes, differ by CH₂.
- **C:** True: Both carboxylic acids.
- **D:** True: Both alkanes, differ by 2 CH₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are homologues?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"O₂ and O₃"},{"key":"b","text":"CH₃CH₂OH and CH₃OCH₃"},{"key":"c","text":"CH₃OH and C₂H₅OH"},{"key":"d","text":"C₂H₄ and C₂H₆"}]$j$::jsonb, 'engine:C2.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are homologues?$j$ and x.options = $j$[{"key":"a","text":"O₂ and O₃"},{"key":"b","text":"CH₃CH₂OH and CH₃OCH₃"},{"key":"c","text":"CH₃OH and C₂H₅OH"},{"key":"d","text":"C₂H₄ and C₂H₆"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Both alcohols.

Why not the others:
- **A:** False: Allotropes.
- **B:** False: Isomers, not homologues.
- **D:** False: Different classes (alkene vs alkane), same C.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are homologues?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"C₂H₄ and C₂H₆"},{"key":"b","text":"C₂H₅OH and CH₃COOH"},{"key":"c","text":"C₂H₄ and C₃H₆ (propene)"},{"key":"d","text":"O₂ and O₃"}]$j$::jsonb, 'engine:C2.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are homologues?$j$ and x.options = $j$[{"key":"a","text":"C₂H₄ and C₂H₆"},{"key":"b","text":"C₂H₅OH and CH₃COOH"},{"key":"c","text":"C₂H₄ and C₃H₆ (propene)"},{"key":"d","text":"O₂ and O₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Both alkenes, differ by CH₂.

Why not the others:
- **A:** False: Different classes (alkene vs alkane), same C.
- **B:** False: Different functional groups.
- **D:** False: Allotropes.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which is the electron arrangement of O²⁻?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2, 4"},{"key":"b","text":"2, 6"},{"key":"c","text":"2, 8"},{"key":"d","text":"2, 8, 2"}]$j$::jsonb, 'engine:C3.1.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which is the electron arrangement of O²⁻?$j$ and x.options = $j$[{"key":"a","text":"2, 4"},{"key":"b","text":"2, 6"},{"key":"c","text":"2, 8"},{"key":"d","text":"2, 8, 2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Electrons = Z − charge.
O²⁻: 2, 8 (noble-gas arrangement).

Why not the others:
- **A:** Shells fill 2, 8, 8 for these elements.
- **B:** That is the neutral atom; the ion has gained/lost electrons.
- **D:** Count the electrons: Z − charge.

> Main-group ions reach the nearest noble-gas arrangement.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which is the electron arrangement of Al³⁺?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2, 5"},{"key":"b","text":"2, 8"},{"key":"c","text":"2, 8, 6"},{"key":"d","text":"2, 8, 3"}]$j$::jsonb, 'engine:C3.1.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which is the electron arrangement of Al³⁺?$j$ and x.options = $j$[{"key":"a","text":"2, 5"},{"key":"b","text":"2, 8"},{"key":"c","text":"2, 8, 6"},{"key":"d","text":"2, 8, 3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Electrons = Z − charge.
Al³⁺: 2, 8 (noble-gas arrangement).

Why not the others:
- **A:** Shells fill 2, 8, 8 for these elements.
- **C:** Count the electrons: Z − charge.
- **D:** That is the neutral atom; the ion has gained/lost electrons.

> Main-group ions reach the nearest noble-gas arrangement.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which is the electron arrangement of S²⁻?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2, 8, 8"},{"key":"b","text":"2, 8, 7"},{"key":"c","text":"2, 6, 8"},{"key":"d","text":"2, 8, 6"}]$j$::jsonb, 'engine:C3.1.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which is the electron arrangement of S²⁻?$j$ and x.options = $j$[{"key":"a","text":"2, 8, 8"},{"key":"b","text":"2, 8, 7"},{"key":"c","text":"2, 6, 8"},{"key":"d","text":"2, 8, 6"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Electrons = Z − charge.
S²⁻: 2, 8, 8 (noble-gas arrangement).

Why not the others:
- **B:** Shells fill 2, 8, 8 for these elements.
- **C:** Count the electrons: Z − charge.
- **D:** That is the neutral atom; the ion has gained/lost electrons.

> Main-group ions reach the nearest noble-gas arrangement.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which is the electron arrangement of Cl⁻?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2, 8, 7"},{"key":"b","text":"2, 8, 6"},{"key":"c","text":"2, 8, 8"},{"key":"d","text":"2, 7, 8"}]$j$::jsonb, 'engine:C3.1.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which is the electron arrangement of Cl⁻?$j$ and x.options = $j$[{"key":"a","text":"2, 8, 7"},{"key":"b","text":"2, 8, 6"},{"key":"c","text":"2, 8, 8"},{"key":"d","text":"2, 7, 8"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Electrons = Z − charge.
Cl⁻: 2, 8, 8 (noble-gas arrangement).

Why not the others:
- **A:** That is the neutral atom; the ion has gained/lost electrons.
- **B:** Shells fill 2, 8, 8 for these elements.
- **D:** Count the electrons: Z − charge.

> Main-group ions reach the nearest noble-gas arrangement.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which is the electron arrangement of K⁺?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2, 8, 8, 1"},{"key":"b","text":"2, 8, 9"},{"key":"c","text":"2, 8, 8"},{"key":"d","text":"2, 8, 7"}]$j$::jsonb, 'engine:C3.1.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which is the electron arrangement of K⁺?$j$ and x.options = $j$[{"key":"a","text":"2, 8, 8, 1"},{"key":"b","text":"2, 8, 9"},{"key":"c","text":"2, 8, 8"},{"key":"d","text":"2, 8, 7"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Electrons = Z − charge.
K⁺: 2, 8, 8 (noble-gas arrangement).

Why not the others:
- **A:** That is the neutral atom; the ion has gained/lost electrons.
- **B:** Shells fill 2, 8, 8 for these elements.
- **D:** Count the electrons: Z − charge.

> Main-group ions reach the nearest noble-gas arrangement.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which is the electron arrangement of Ca²⁺?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2, 8, 10"},{"key":"b","text":"2, 8, 6"},{"key":"c","text":"2, 8, 8, 2"},{"key":"d","text":"2, 8, 8"}]$j$::jsonb, 'engine:C3.1.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which is the electron arrangement of Ca²⁺?$j$ and x.options = $j$[{"key":"a","text":"2, 8, 10"},{"key":"b","text":"2, 8, 6"},{"key":"c","text":"2, 8, 8, 2"},{"key":"d","text":"2, 8, 8"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Electrons = Z − charge.
Ca²⁺: 2, 8, 8 (noble-gas arrangement).

Why not the others:
- **A:** Shells fill 2, 8, 8 for these elements.
- **B:** Count the electrons: Z − charge.
- **C:** That is the neutral atom; the ion has gained/lost electrons.

> Main-group ions reach the nearest noble-gas arrangement.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which is the electron arrangement of Mg²⁺?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2, 8, 4"},{"key":"b","text":"2, 8, 2"},{"key":"c","text":"2, 8"},{"key":"d","text":"2, 6"}]$j$::jsonb, 'engine:C3.1.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which is the electron arrangement of Mg²⁺?$j$ and x.options = $j$[{"key":"a","text":"2, 8, 4"},{"key":"b","text":"2, 8, 2"},{"key":"c","text":"2, 8"},{"key":"d","text":"2, 6"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Electrons = Z − charge.
Mg²⁺: 2, 8 (noble-gas arrangement).

Why not the others:
- **A:** Count the electrons: Z − charge.
- **B:** That is the neutral atom; the ion has gained/lost electrons.
- **D:** Shells fill 2, 8, 8 for these elements.

> Main-group ions reach the nearest noble-gas arrangement.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which is the electron arrangement of Na⁺?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2, 7"},{"key":"b","text":"2, 8, 1"},{"key":"c","text":"2, 9"},{"key":"d","text":"2, 8"}]$j$::jsonb, 'engine:C3.1.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which is the electron arrangement of Na⁺?$j$ and x.options = $j$[{"key":"a","text":"2, 7"},{"key":"b","text":"2, 8, 1"},{"key":"c","text":"2, 9"},{"key":"d","text":"2, 8"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Electrons = Z − charge.
Na⁺: 2, 8 (noble-gas arrangement).

Why not the others:
- **A:** Count the electrons: Z − charge.
- **B:** That is the neutral atom; the ion has gained/lost electrons.
- **C:** Shells fill 2, 8, 8 for these elements.

> Main-group ions reach the nearest noble-gas arrangement.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$At constant temperature, some water is evaporated from a SATURATED KNO₃ solution (crystals appear). The mass fraction of KNO₃ in the remaining solution:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"becomes 100%"},{"key":"b","text":"decreases"},{"key":"c","text":"stays the same"},{"key":"d","text":"increases"}]$j$::jsonb, 'engine:C1.3.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$At constant temperature, some water is evaporated from a SATURATED KNO₃ solution (crystals appear). The mass fraction of KNO₃ in the remaining solution:$j$ and x.options = $j$[{"key":"a","text":"becomes 100%"},{"key":"b","text":"decreases"},{"key":"c","text":"stays the same"},{"key":"d","text":"increases"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$A saturated solution at a given temperature always has the same concentration.

Why not the others:
- **A:** Solution remains.
- **B:** Solute crystallises out with the lost water.
- **D:** Still saturated at the same T: same fraction.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"The copper plate dissolves."},{"key":"b","text":"The zinc plate gets lighter."},{"key":"c","text":"Electrons flow through the solution."},{"key":"d","text":"Electrical energy is converted into chemical energy."}]$j$::jsonb, 'engine:C2.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"The copper plate dissolves."},{"key":"b","text":"The zinc plate gets lighter."},{"key":"c","text":"Electrons flow through the solution."},{"key":"d","text":"Electrical energy is converted into chemical energy."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Zn dissolves.

Why not the others:
- **A:** False: Cu does not react; H₂ forms on it.
- **C:** False: Ions move in the solution; electrons in the wire.
- **D:** False: That is electrolysis.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Chemical energy is converted into electrical energy."},{"key":"b","text":"Electrons flow from Zn to Cu through the wire."},{"key":"c","text":"Electrons flow through the solution."},{"key":"d","text":"Bubbles of H₂ appear on the copper plate."}]$j$::jsonb, 'engine:C2.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Chemical energy is converted into electrical energy."},{"key":"b","text":"Electrons flow from Zn to Cu through the wire."},{"key":"c","text":"Electrons flow through the solution."},{"key":"d","text":"Bubbles of H₂ appear on the copper plate."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Ions move in the solution; electrons in the wire.

Why not the others:
- **A:** True: That is what a galvanic cell does.
- **B:** True: From the negative to the positive electrode.
- **D:** True: 2H⁺ + 2e⁻ → H₂ at Cu.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Electrons flow from Zn to Cu through the wire."},{"key":"b","text":"Zn is the negative electrode and is oxidised."},{"key":"c","text":"The zinc plate gets lighter."},{"key":"d","text":"Electrons flow through the solution."}]$j$::jsonb, 'engine:C2.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Electrons flow from Zn to Cu through the wire."},{"key":"b","text":"Zn is the negative electrode and is oxidised."},{"key":"c","text":"The zinc plate gets lighter."},{"key":"d","text":"Electrons flow through the solution."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Ions move in the solution; electrons in the wire.

Why not the others:
- **A:** True: From the negative to the positive electrode.
- **B:** True: Zn → Zn²⁺ + 2e⁻.
- **C:** True: Zn dissolves.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"The copper plate dissolves."},{"key":"b","text":"Bubbles of H₂ appear on the copper plate."},{"key":"c","text":"Cu is the negative electrode."},{"key":"d","text":"Electrons flow through the solution."}]$j$::jsonb, 'engine:C2.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"The copper plate dissolves."},{"key":"b","text":"Bubbles of H₂ appear on the copper plate."},{"key":"c","text":"Cu is the negative electrode."},{"key":"d","text":"Electrons flow through the solution."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: 2H⁺ + 2e⁻ → H₂ at Cu.

Why not the others:
- **A:** False: Cu does not react; H₂ forms on it.
- **C:** False: The more active metal (Zn) is negative.
- **D:** False: Ions move in the solution; electrons in the wire.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cu is the negative electrode."},{"key":"b","text":"H⁺ moves towards the zinc plate."},{"key":"c","text":"Chemical energy is converted into electrical energy."},{"key":"d","text":"Electrons flow through the solution."}]$j$::jsonb, 'engine:C2.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"Cu is the negative electrode."},{"key":"b","text":"H⁺ moves towards the zinc plate."},{"key":"c","text":"Chemical energy is converted into electrical energy."},{"key":"d","text":"Electrons flow through the solution."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: That is what a galvanic cell does.

Why not the others:
- **A:** False: The more active metal (Zn) is negative.
- **B:** False: Cations move to the positive electrode (Cu).
- **D:** False: Ions move in the solution; electrons in the wire.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Chemical energy is converted into electrical energy."},{"key":"b","text":"Electrical energy is converted into chemical energy."},{"key":"c","text":"H⁺ moves towards the zinc plate."},{"key":"d","text":"Cu is the negative electrode."}]$j$::jsonb, 'engine:C2.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"Chemical energy is converted into electrical energy."},{"key":"b","text":"Electrical energy is converted into chemical energy."},{"key":"c","text":"H⁺ moves towards the zinc plate."},{"key":"d","text":"Cu is the negative electrode."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: That is what a galvanic cell does.

Why not the others:
- **B:** False: That is electrolysis.
- **C:** False: Cations move to the positive electrode (Cu).
- **D:** False: The more active metal (Zn) is negative.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Electrons flow from Zn to Cu through the wire."},{"key":"b","text":"H⁺ moves towards the zinc plate."},{"key":"c","text":"Chemical energy is converted into electrical energy."},{"key":"d","text":"The zinc plate gets lighter."}]$j$::jsonb, 'engine:C2.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Electrons flow from Zn to Cu through the wire."},{"key":"b","text":"H⁺ moves towards the zinc plate."},{"key":"c","text":"Chemical energy is converted into electrical energy."},{"key":"d","text":"The zinc plate gets lighter."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Cations move to the positive electrode (Cu).

Why not the others:
- **A:** True: From the negative to the positive electrode.
- **C:** True: That is what a galvanic cell does.
- **D:** True: Zn dissolves.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Electrical energy is converted into chemical energy."},{"key":"b","text":"H⁺ moves towards the zinc plate."},{"key":"c","text":"Electrons flow through the solution."},{"key":"d","text":"Electrons flow from Zn to Cu through the wire."}]$j$::jsonb, 'engine:C2.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"Electrical energy is converted into chemical energy."},{"key":"b","text":"H⁺ moves towards the zinc plate."},{"key":"c","text":"Electrons flow through the solution."},{"key":"d","text":"Electrons flow from Zn to Cu through the wire."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: From the negative to the positive electrode.

Why not the others:
- **A:** False: That is electrolysis.
- **B:** False: Cations move to the positive electrode (Cu).
- **C:** False: Ions move in the solution; electrons in the wire.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"The copper plate dissolves."},{"key":"b","text":"Electrical energy is converted into chemical energy."},{"key":"c","text":"Cu is the negative electrode."},{"key":"d","text":"Electrons flow from Zn to Cu through the wire."}]$j$::jsonb, 'engine:C2.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"The copper plate dissolves."},{"key":"b","text":"Electrical energy is converted into chemical energy."},{"key":"c","text":"Cu is the negative electrode."},{"key":"d","text":"Electrons flow from Zn to Cu through the wire."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: From the negative to the positive electrode.

Why not the others:
- **A:** False: Cu does not react; H₂ forms on it.
- **B:** False: That is electrolysis.
- **C:** False: The more active metal (Zn) is negative.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Electrons flow through the solution."},{"key":"b","text":"Electrical energy is converted into chemical energy."},{"key":"c","text":"H⁺ moves towards the zinc plate."},{"key":"d","text":"Bubbles of H₂ appear on the copper plate."}]$j$::jsonb, 'engine:C2.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"Electrons flow through the solution."},{"key":"b","text":"Electrical energy is converted into chemical energy."},{"key":"c","text":"H⁺ moves towards the zinc plate."},{"key":"d","text":"Bubbles of H₂ appear on the copper plate."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: 2H⁺ + 2e⁻ → H₂ at Cu.

Why not the others:
- **A:** False: Ions move in the solution; electrons in the wire.
- **B:** False: That is electrolysis.
- **C:** False: Cations move to the positive electrode (Cu).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cu is the negative electrode."},{"key":"b","text":"Bubbles of H₂ appear on the copper plate."},{"key":"c","text":"Electrons flow from Zn to Cu through the wire."},{"key":"d","text":"Zn is the negative electrode and is oxidised."}]$j$::jsonb, 'engine:C2.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Cu is the negative electrode."},{"key":"b","text":"Bubbles of H₂ appear on the copper plate."},{"key":"c","text":"Electrons flow from Zn to Cu through the wire."},{"key":"d","text":"Zn is the negative electrode and is oxidised."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: The more active metal (Zn) is negative.

Why not the others:
- **B:** True: 2H⁺ + 2e⁻ → H₂ at Cu.
- **C:** True: From the negative to the positive electrode.
- **D:** True: Zn → Zn²⁺ + 2e⁻.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"H⁺ moves towards the zinc plate."},{"key":"b","text":"Chemical energy is converted into electrical energy."},{"key":"c","text":"Cu is the negative electrode."},{"key":"d","text":"The copper plate dissolves."}]$j$::jsonb, 'engine:C2.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"H⁺ moves towards the zinc plate."},{"key":"b","text":"Chemical energy is converted into electrical energy."},{"key":"c","text":"Cu is the negative electrode."},{"key":"d","text":"The copper plate dissolves."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: That is what a galvanic cell does.

Why not the others:
- **A:** False: Cations move to the positive electrode (Cu).
- **C:** False: The more active metal (Zn) is negative.
- **D:** False: Cu does not react; H₂ forms on it.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"The zinc plate gets lighter."},{"key":"b","text":"Cu is the negative electrode."},{"key":"c","text":"H⁺ moves towards the zinc plate."},{"key":"d","text":"Electrical energy is converted into chemical energy."}]$j$::jsonb, 'engine:C2.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"The zinc plate gets lighter."},{"key":"b","text":"Cu is the negative electrode."},{"key":"c","text":"H⁺ moves towards the zinc plate."},{"key":"d","text":"Electrical energy is converted into chemical energy."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Zn dissolves.

Why not the others:
- **B:** False: The more active metal (Zn) is negative.
- **C:** False: Cations move to the positive electrode (Cu).
- **D:** False: That is electrolysis.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Zn is the negative electrode and is oxidised."},{"key":"b","text":"Cu is the negative electrode."},{"key":"c","text":"Electrical energy is converted into chemical energy."},{"key":"d","text":"Electrons flow through the solution."}]$j$::jsonb, 'engine:C2.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"Zn is the negative electrode and is oxidised."},{"key":"b","text":"Cu is the negative electrode."},{"key":"c","text":"Electrical energy is converted into chemical energy."},{"key":"d","text":"Electrons flow through the solution."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Zn → Zn²⁺ + 2e⁻.

Why not the others:
- **B:** False: The more active metal (Zn) is negative.
- **C:** False: That is electrolysis.
- **D:** False: Ions move in the solution; electrons in the wire.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Electrons flow from Zn to Cu through the wire."},{"key":"b","text":"Chemical energy is converted into electrical energy."},{"key":"c","text":"The zinc plate gets lighter."},{"key":"d","text":"Electrons flow through the solution."}]$j$::jsonb, 'engine:C2.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Electrons flow from Zn to Cu through the wire."},{"key":"b","text":"Chemical energy is converted into electrical energy."},{"key":"c","text":"The zinc plate gets lighter."},{"key":"d","text":"Electrons flow through the solution."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Ions move in the solution; electrons in the wire.

Why not the others:
- **A:** True: From the negative to the positive electrode.
- **B:** True: That is what a galvanic cell does.
- **C:** True: Zn dissolves.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"The copper plate dissolves."},{"key":"b","text":"Electrons flow through the solution."},{"key":"c","text":"The zinc plate gets lighter."},{"key":"d","text":"Cu is the negative electrode."}]$j$::jsonb, 'engine:C2.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"The copper plate dissolves."},{"key":"b","text":"Electrons flow through the solution."},{"key":"c","text":"The zinc plate gets lighter."},{"key":"d","text":"Cu is the negative electrode."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Zn dissolves.

Why not the others:
- **A:** False: Cu does not react; H₂ forms on it.
- **B:** False: Ions move in the solution; electrons in the wire.
- **D:** False: The more active metal (Zn) is negative.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Electrons flow through the solution."},{"key":"b","text":"Electrical energy is converted into chemical energy."},{"key":"c","text":"The zinc plate gets lighter."},{"key":"d","text":"H⁺ moves towards the zinc plate."}]$j$::jsonb, 'engine:C2.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"Electrons flow through the solution."},{"key":"b","text":"Electrical energy is converted into chemical energy."},{"key":"c","text":"The zinc plate gets lighter."},{"key":"d","text":"H⁺ moves towards the zinc plate."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Zn dissolves.

Why not the others:
- **A:** False: Ions move in the solution; electrons in the wire.
- **B:** False: That is electrolysis.
- **D:** False: Cations move to the positive electrode (Cu).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Electrons flow from Zn to Cu through the wire."},{"key":"b","text":"Cu is the negative electrode."},{"key":"c","text":"The zinc plate gets lighter."},{"key":"d","text":"Chemical energy is converted into electrical energy."}]$j$::jsonb, 'engine:C2.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Electrons flow from Zn to Cu through the wire."},{"key":"b","text":"Cu is the negative electrode."},{"key":"c","text":"The zinc plate gets lighter."},{"key":"d","text":"Chemical energy is converted into electrical energy."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: The more active metal (Zn) is negative.

Why not the others:
- **A:** True: From the negative to the positive electrode.
- **C:** True: Zn dissolves.
- **D:** True: That is what a galvanic cell does.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Zn is the negative electrode and is oxidised."},{"key":"b","text":"Electrons flow through the solution."},{"key":"c","text":"The copper plate dissolves."},{"key":"d","text":"H⁺ moves towards the zinc plate."}]$j$::jsonb, 'engine:C2.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"Zn is the negative electrode and is oxidised."},{"key":"b","text":"Electrons flow through the solution."},{"key":"c","text":"The copper plate dissolves."},{"key":"d","text":"H⁺ moves towards the zinc plate."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Zn → Zn²⁺ + 2e⁻.

Why not the others:
- **B:** False: Ions move in the solution; electrons in the wire.
- **C:** False: Cu does not react; H₂ forms on it.
- **D:** False: Cations move to the positive electrode (Cu).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Electrical energy is converted into chemical energy."},{"key":"b","text":"Bubbles of H₂ appear on the copper plate."},{"key":"c","text":"Zn is the negative electrode and is oxidised."},{"key":"d","text":"The zinc plate gets lighter."}]$j$::jsonb, 'engine:C2.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Electrical energy is converted into chemical energy."},{"key":"b","text":"Bubbles of H₂ appear on the copper plate."},{"key":"c","text":"Zn is the negative electrode and is oxidised."},{"key":"d","text":"The zinc plate gets lighter."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: That is electrolysis.

Why not the others:
- **B:** True: 2H⁺ + 2e⁻ → H₂ at Cu.
- **C:** True: Zn → Zn²⁺ + 2e⁻.
- **D:** True: Zn dissolves.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"The copper plate dissolves."},{"key":"b","text":"Cu is the negative electrode."},{"key":"c","text":"Zn is the negative electrode and is oxidised."},{"key":"d","text":"Electrons flow through the solution."}]$j$::jsonb, 'engine:C2.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"The copper plate dissolves."},{"key":"b","text":"Cu is the negative electrode."},{"key":"c","text":"Zn is the negative electrode and is oxidised."},{"key":"d","text":"Electrons flow through the solution."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Zn → Zn²⁺ + 2e⁻.

Why not the others:
- **A:** False: Cu does not react; H₂ forms on it.
- **B:** False: The more active metal (Zn) is negative.
- **D:** False: Ions move in the solution; electrons in the wire.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Electrons flow through the solution."},{"key":"b","text":"Electrical energy is converted into chemical energy."},{"key":"c","text":"Bubbles of H₂ appear on the copper plate."},{"key":"d","text":"The copper plate dissolves."}]$j$::jsonb, 'engine:C2.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"Electrons flow through the solution."},{"key":"b","text":"Electrical energy is converted into chemical energy."},{"key":"c","text":"Bubbles of H₂ appear on the copper plate."},{"key":"d","text":"The copper plate dissolves."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: 2H⁺ + 2e⁻ → H₂ at Cu.

Why not the others:
- **A:** False: Ions move in the solution; electrons in the wire.
- **B:** False: That is electrolysis.
- **D:** False: Cu does not react; H₂ forms on it.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Bubbles of H₂ appear on the copper plate."},{"key":"b","text":"The zinc plate gets lighter."},{"key":"c","text":"Electrons flow through the solution."},{"key":"d","text":"Chemical energy is converted into electrical energy."}]$j$::jsonb, 'engine:C2.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Bubbles of H₂ appear on the copper plate."},{"key":"b","text":"The zinc plate gets lighter."},{"key":"c","text":"Electrons flow through the solution."},{"key":"d","text":"Chemical energy is converted into electrical energy."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Ions move in the solution; electrons in the wire.

Why not the others:
- **A:** True: 2H⁺ + 2e⁻ → H₂ at Cu.
- **B:** True: Zn dissolves.
- **D:** True: That is what a galvanic cell does.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Bubbles of H₂ appear on the copper plate."},{"key":"b","text":"Chemical energy is converted into electrical energy."},{"key":"c","text":"Zn is the negative electrode and is oxidised."},{"key":"d","text":"Electrons flow through the solution."}]$j$::jsonb, 'engine:C2.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Bubbles of H₂ appear on the copper plate."},{"key":"b","text":"Chemical energy is converted into electrical energy."},{"key":"c","text":"Zn is the negative electrode and is oxidised."},{"key":"d","text":"Electrons flow through the solution."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Ions move in the solution; electrons in the wire.

Why not the others:
- **A:** True: 2H⁺ + 2e⁻ → H₂ at Cu.
- **B:** True: That is what a galvanic cell does.
- **C:** True: Zn → Zn²⁺ + 2e⁻.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Electrons flow through the solution."},{"key":"b","text":"H⁺ moves towards the zinc plate."},{"key":"c","text":"The copper plate dissolves."},{"key":"d","text":"Chemical energy is converted into electrical energy."}]$j$::jsonb, 'engine:C2.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"Electrons flow through the solution."},{"key":"b","text":"H⁺ moves towards the zinc plate."},{"key":"c","text":"The copper plate dissolves."},{"key":"d","text":"Chemical energy is converted into electrical energy."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: That is what a galvanic cell does.

Why not the others:
- **A:** False: Ions move in the solution; electrons in the wire.
- **B:** False: Cations move to the positive electrode (Cu).
- **C:** False: Cu does not react; H₂ forms on it.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Electrons flow through the solution."},{"key":"b","text":"Electrical energy is converted into chemical energy."},{"key":"c","text":"Chemical energy is converted into electrical energy."},{"key":"d","text":"The copper plate dissolves."}]$j$::jsonb, 'engine:C2.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"Electrons flow through the solution."},{"key":"b","text":"Electrical energy is converted into chemical energy."},{"key":"c","text":"Chemical energy is converted into electrical energy."},{"key":"d","text":"The copper plate dissolves."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: That is what a galvanic cell does.

Why not the others:
- **A:** False: Ions move in the solution; electrons in the wire.
- **B:** False: That is electrolysis.
- **D:** False: Cu does not react; H₂ forms on it.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Zn is the negative electrode and is oxidised."},{"key":"b","text":"Cu is the negative electrode."},{"key":"c","text":"Chemical energy is converted into electrical energy."},{"key":"d","text":"The zinc plate gets lighter."}]$j$::jsonb, 'engine:C2.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Zn is the negative electrode and is oxidised."},{"key":"b","text":"Cu is the negative electrode."},{"key":"c","text":"Chemical energy is converted into electrical energy."},{"key":"d","text":"The zinc plate gets lighter."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: The more active metal (Zn) is negative.

Why not the others:
- **A:** True: Zn → Zn²⁺ + 2e⁻.
- **C:** True: That is what a galvanic cell does.
- **D:** True: Zn dissolves.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Electrons flow through the solution."},{"key":"b","text":"The zinc plate gets lighter."},{"key":"c","text":"The copper plate dissolves."},{"key":"d","text":"H⁺ moves towards the zinc plate."}]$j$::jsonb, 'engine:C2.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"Electrons flow through the solution."},{"key":"b","text":"The zinc plate gets lighter."},{"key":"c","text":"The copper plate dissolves."},{"key":"d","text":"H⁺ moves towards the zinc plate."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Zn dissolves.

Why not the others:
- **A:** False: Ions move in the solution; electrons in the wire.
- **C:** False: Cu does not react; H₂ forms on it.
- **D:** False: Cations move to the positive electrode (Cu).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"The zinc plate gets lighter."},{"key":"b","text":"Electrons flow from Zn to Cu through the wire."},{"key":"c","text":"H⁺ moves towards the zinc plate."},{"key":"d","text":"Zn is the negative electrode and is oxidised."}]$j$::jsonb, 'engine:C2.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"The zinc plate gets lighter."},{"key":"b","text":"Electrons flow from Zn to Cu through the wire."},{"key":"c","text":"H⁺ moves towards the zinc plate."},{"key":"d","text":"Zn is the negative electrode and is oxidised."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Cations move to the positive electrode (Cu).

Why not the others:
- **A:** True: Zn dissolves.
- **B:** True: From the negative to the positive electrode.
- **D:** True: Zn → Zn²⁺ + 2e⁻.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Bubbles of H₂ appear on the copper plate."},{"key":"b","text":"Zn is the negative electrode and is oxidised."},{"key":"c","text":"The zinc plate gets lighter."},{"key":"d","text":"Cu is the negative electrode."}]$j$::jsonb, 'engine:C2.3.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Bubbles of H₂ appear on the copper plate."},{"key":"b","text":"Zn is the negative electrode and is oxidised."},{"key":"c","text":"The zinc plate gets lighter."},{"key":"d","text":"Cu is the negative electrode."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: The more active metal (Zn) is negative.

Why not the others:
- **A:** True: 2H⁺ + 2e⁻ → H₂ at Cu.
- **B:** True: Zn → Zn²⁺ + 2e⁻.
- **C:** True: Zn dissolves.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical notation is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"5 sodium ions: 5Na"},{"key":"b","text":"4 water molecules: 4H₂O₂"},{"key":"c","text":"3 oxygen atoms: 3O"},{"key":"d","text":"2 hydrogen molecules: 2H"}]$j$::jsonb, 'engine:C1.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical notation is written correctly?$j$ and x.options = $j$[{"key":"a","text":"5 sodium ions: 5Na"},{"key":"b","text":"4 water molecules: 4H₂O₂"},{"key":"c","text":"3 oxygen atoms: 3O"},{"key":"d","text":"2 hydrogen molecules: 2H"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Number before the symbol counts atoms.

Why not the others:
- **A:** False: Ions need the charge: 5Na⁺.
- **B:** False: H₂O₂ is hydrogen peroxide.
- **D:** False: 2H = 2 hydrogen ATOMS; molecules are 2H₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical notation is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2 hydrogen molecules: 2H₂"},{"key":"b","text":"4 water molecules: 4H₂O₂"},{"key":"c","text":"2 magnesium ions: 2Mg⁺²"},{"key":"d","text":"3 oxygen atoms: O₃"}]$j$::jsonb, 'engine:C1.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical notation is written correctly?$j$ and x.options = $j$[{"key":"a","text":"2 hydrogen molecules: 2H₂"},{"key":"b","text":"4 water molecules: 4H₂O₂"},{"key":"c","text":"2 magnesium ions: 2Mg⁺²"},{"key":"d","text":"3 oxygen atoms: O₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Molecule formula H₂, two of them.

Why not the others:
- **B:** False: H₂O₂ is hydrogen peroxide.
- **C:** False: Write the number before the sign: Mg²⁺.
- **D:** False: O₃ is one ozone molecule.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical notation is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"3 oxygen atoms: O₃"},{"key":"b","text":"5 sodium ions: 5Na"},{"key":"c","text":"4 water molecules: 4H₂O₂"},{"key":"d","text":"1 nitrogen molecule: N₂"}]$j$::jsonb, 'engine:C1.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical notation is written correctly?$j$ and x.options = $j$[{"key":"a","text":"3 oxygen atoms: O₃"},{"key":"b","text":"5 sodium ions: 5Na"},{"key":"c","text":"4 water molecules: 4H₂O₂"},{"key":"d","text":"1 nitrogen molecule: N₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Diatomic.

Why not the others:
- **A:** False: O₃ is one ozone molecule.
- **B:** False: Ions need the charge: 5Na⁺.
- **C:** False: H₂O₂ is hydrogen peroxide.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical notation is NOT written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2 sulfate ions: 2SO₄²⁻"},{"key":"b","text":"4 water molecules: 4H₂O"},{"key":"c","text":"1 nitrogen molecule: N₂"},{"key":"d","text":"4 water molecules: 4H₂O₂"}]$j$::jsonb, 'engine:C1.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical notation is NOT written correctly?$j$ and x.options = $j$[{"key":"a","text":"2 sulfate ions: 2SO₄²⁻"},{"key":"b","text":"4 water molecules: 4H₂O"},{"key":"c","text":"1 nitrogen molecule: N₂"},{"key":"d","text":"4 water molecules: 4H₂O₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: H₂O₂ is hydrogen peroxide.

Why not the others:
- **A:** True: Charge 2−.
- **B:** True: Coefficient × formula.
- **C:** True: Diatomic.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical notation is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"3 oxygen atoms: O₃"},{"key":"b","text":"5 sodium ions: 5Na⁺"},{"key":"c","text":"5 sodium ions: 5Na"},{"key":"d","text":"2 magnesium ions: 2Mg⁺²"}]$j$::jsonb, 'engine:C1.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical notation is written correctly?$j$ and x.options = $j$[{"key":"a","text":"3 oxygen atoms: O₃"},{"key":"b","text":"5 sodium ions: 5Na⁺"},{"key":"c","text":"5 sodium ions: 5Na"},{"key":"d","text":"2 magnesium ions: 2Mg⁺²"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Charge on the ion.

Why not the others:
- **A:** False: O₃ is one ozone molecule.
- **C:** False: Ions need the charge: 5Na⁺.
- **D:** False: Write the number before the sign: Mg²⁺.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical notation is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"5 sodium ions: 5Na⁺"},{"key":"b","text":"3 oxygen atoms: O₃"},{"key":"c","text":"2 magnesium ions: 2Mg⁺²"},{"key":"d","text":"4 water molecules: 4H₂O₂"}]$j$::jsonb, 'engine:C1.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical notation is written correctly?$j$ and x.options = $j$[{"key":"a","text":"5 sodium ions: 5Na⁺"},{"key":"b","text":"3 oxygen atoms: O₃"},{"key":"c","text":"2 magnesium ions: 2Mg⁺²"},{"key":"d","text":"4 water molecules: 4H₂O₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Charge on the ion.

Why not the others:
- **B:** False: O₃ is one ozone molecule.
- **C:** False: Write the number before the sign: Mg²⁺.
- **D:** False: H₂O₂ is hydrogen peroxide.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical notation is NOT written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"3 oxygen atoms: 3O"},{"key":"b","text":"2 hydrogen molecules: 2H₂"},{"key":"c","text":"4 water molecules: 4H₂O"},{"key":"d","text":"5 sodium ions: 5Na"}]$j$::jsonb, 'engine:C1.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical notation is NOT written correctly?$j$ and x.options = $j$[{"key":"a","text":"3 oxygen atoms: 3O"},{"key":"b","text":"2 hydrogen molecules: 2H₂"},{"key":"c","text":"4 water molecules: 4H₂O"},{"key":"d","text":"5 sodium ions: 5Na"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Ions need the charge: 5Na⁺.

Why not the others:
- **A:** True: Number before the symbol counts atoms.
- **B:** True: Molecule formula H₂, two of them.
- **C:** True: Coefficient × formula.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical notation is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"4 water molecules: 4H₂O"},{"key":"b","text":"3 oxygen atoms: O₃"},{"key":"c","text":"2 hydrogen molecules: 2H"},{"key":"d","text":"5 sodium ions: 5Na"}]$j$::jsonb, 'engine:C1.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical notation is written correctly?$j$ and x.options = $j$[{"key":"a","text":"4 water molecules: 4H₂O"},{"key":"b","text":"3 oxygen atoms: O₃"},{"key":"c","text":"2 hydrogen molecules: 2H"},{"key":"d","text":"5 sodium ions: 5Na"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Coefficient × formula.

Why not the others:
- **B:** False: O₃ is one ozone molecule.
- **C:** False: 2H = 2 hydrogen ATOMS; molecules are 2H₂.
- **D:** False: Ions need the charge: 5Na⁺.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical notation is NOT written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"3 oxygen atoms: O₃"},{"key":"b","text":"3 oxygen atoms: 3O"},{"key":"c","text":"2 hydrogen molecules: 2H₂"},{"key":"d","text":"1 nitrogen molecule: N₂"}]$j$::jsonb, 'engine:C1.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical notation is NOT written correctly?$j$ and x.options = $j$[{"key":"a","text":"3 oxygen atoms: O₃"},{"key":"b","text":"3 oxygen atoms: 3O"},{"key":"c","text":"2 hydrogen molecules: 2H₂"},{"key":"d","text":"1 nitrogen molecule: N₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: O₃ is one ozone molecule.

Why not the others:
- **B:** True: Number before the symbol counts atoms.
- **C:** True: Molecule formula H₂, two of them.
- **D:** True: Diatomic.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical notation is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2 sulfate ions: 2SO₄²⁻"},{"key":"b","text":"4 water molecules: 4H₂O₂"},{"key":"c","text":"5 sodium ions: 5Na"},{"key":"d","text":"2 hydrogen molecules: 2H"}]$j$::jsonb, 'engine:C1.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical notation is written correctly?$j$ and x.options = $j$[{"key":"a","text":"2 sulfate ions: 2SO₄²⁻"},{"key":"b","text":"4 water molecules: 4H₂O₂"},{"key":"c","text":"5 sodium ions: 5Na"},{"key":"d","text":"2 hydrogen molecules: 2H"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Charge 2−.

Why not the others:
- **B:** False: H₂O₂ is hydrogen peroxide.
- **C:** False: Ions need the charge: 5Na⁺.
- **D:** False: 2H = 2 hydrogen ATOMS; molecules are 2H₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical notation is NOT written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"4 water molecules: 4H₂O"},{"key":"b","text":"4 water molecules: 4H₂O₂"},{"key":"c","text":"2 hydrogen molecules: 2H₂"},{"key":"d","text":"2 sulfate ions: 2SO₄²⁻"}]$j$::jsonb, 'engine:C1.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical notation is NOT written correctly?$j$ and x.options = $j$[{"key":"a","text":"4 water molecules: 4H₂O"},{"key":"b","text":"4 water molecules: 4H₂O₂"},{"key":"c","text":"2 hydrogen molecules: 2H₂"},{"key":"d","text":"2 sulfate ions: 2SO₄²⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: H₂O₂ is hydrogen peroxide.

Why not the others:
- **A:** True: Coefficient × formula.
- **C:** True: Molecule formula H₂, two of them.
- **D:** True: Charge 2−.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical notation is NOT written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"3 oxygen atoms: 3O"},{"key":"b","text":"2 hydrogen molecules: 2H₂"},{"key":"c","text":"2 magnesium ions: 2Mg⁺²"},{"key":"d","text":"2 sulfate ions: 2SO₄²⁻"}]$j$::jsonb, 'engine:C1.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical notation is NOT written correctly?$j$ and x.options = $j$[{"key":"a","text":"3 oxygen atoms: 3O"},{"key":"b","text":"2 hydrogen molecules: 2H₂"},{"key":"c","text":"2 magnesium ions: 2Mg⁺²"},{"key":"d","text":"2 sulfate ions: 2SO₄²⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Write the number before the sign: Mg²⁺.

Why not the others:
- **A:** True: Number before the symbol counts atoms.
- **B:** True: Molecule formula H₂, two of them.
- **D:** True: Charge 2−.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical notation is NOT written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"3 oxygen atoms: 3O"},{"key":"b","text":"1 nitrogen molecule: N₂"},{"key":"c","text":"5 sodium ions: 5Na⁺"},{"key":"d","text":"2 hydrogen molecules: 2H"}]$j$::jsonb, 'engine:C1.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical notation is NOT written correctly?$j$ and x.options = $j$[{"key":"a","text":"3 oxygen atoms: 3O"},{"key":"b","text":"1 nitrogen molecule: N₂"},{"key":"c","text":"5 sodium ions: 5Na⁺"},{"key":"d","text":"2 hydrogen molecules: 2H"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: 2H = 2 hydrogen ATOMS; molecules are 2H₂.

Why not the others:
- **A:** True: Number before the symbol counts atoms.
- **B:** True: Diatomic.
- **C:** True: Charge on the ion.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical notation is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"4 water molecules: 4H₂O₂"},{"key":"b","text":"3 oxygen atoms: 3O"},{"key":"c","text":"3 oxygen atoms: O₃"},{"key":"d","text":"5 sodium ions: 5Na"}]$j$::jsonb, 'engine:C1.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical notation is written correctly?$j$ and x.options = $j$[{"key":"a","text":"4 water molecules: 4H₂O₂"},{"key":"b","text":"3 oxygen atoms: 3O"},{"key":"c","text":"3 oxygen atoms: O₃"},{"key":"d","text":"5 sodium ions: 5Na"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Number before the symbol counts atoms.

Why not the others:
- **A:** False: H₂O₂ is hydrogen peroxide.
- **C:** False: O₃ is one ozone molecule.
- **D:** False: Ions need the charge: 5Na⁺.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical notation is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2 hydrogen molecules: 2H"},{"key":"b","text":"2 magnesium ions: 2Mg⁺²"},{"key":"c","text":"5 sodium ions: 5Na⁺"},{"key":"d","text":"5 sodium ions: 5Na"}]$j$::jsonb, 'engine:C1.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical notation is written correctly?$j$ and x.options = $j$[{"key":"a","text":"2 hydrogen molecules: 2H"},{"key":"b","text":"2 magnesium ions: 2Mg⁺²"},{"key":"c","text":"5 sodium ions: 5Na⁺"},{"key":"d","text":"5 sodium ions: 5Na"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Charge on the ion.

Why not the others:
- **A:** False: 2H = 2 hydrogen ATOMS; molecules are 2H₂.
- **B:** False: Write the number before the sign: Mg²⁺.
- **D:** False: Ions need the charge: 5Na⁺.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical notation is NOT written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2 sulfate ions: 2SO₄²⁻"},{"key":"b","text":"2 hydrogen molecules: 2H"},{"key":"c","text":"1 nitrogen molecule: N₂"},{"key":"d","text":"3 oxygen atoms: 3O"}]$j$::jsonb, 'engine:C1.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical notation is NOT written correctly?$j$ and x.options = $j$[{"key":"a","text":"2 sulfate ions: 2SO₄²⁻"},{"key":"b","text":"2 hydrogen molecules: 2H"},{"key":"c","text":"1 nitrogen molecule: N₂"},{"key":"d","text":"3 oxygen atoms: 3O"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: 2H = 2 hydrogen ATOMS; molecules are 2H₂.

Why not the others:
- **A:** True: Charge 2−.
- **C:** True: Diatomic.
- **D:** True: Number before the symbol counts atoms.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical notation is NOT written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"3 oxygen atoms: 3O"},{"key":"b","text":"5 sodium ions: 5Na⁺"},{"key":"c","text":"2 hydrogen molecules: 2H₂"},{"key":"d","text":"4 water molecules: 4H₂O₂"}]$j$::jsonb, 'engine:C1.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical notation is NOT written correctly?$j$ and x.options = $j$[{"key":"a","text":"3 oxygen atoms: 3O"},{"key":"b","text":"5 sodium ions: 5Na⁺"},{"key":"c","text":"2 hydrogen molecules: 2H₂"},{"key":"d","text":"4 water molecules: 4H₂O₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: H₂O₂ is hydrogen peroxide.

Why not the others:
- **A:** True: Number before the symbol counts atoms.
- **B:** True: Charge on the ion.
- **C:** True: Molecule formula H₂, two of them.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical notation is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2 magnesium ions: 2Mg⁺²"},{"key":"b","text":"5 sodium ions: 5Na"},{"key":"c","text":"3 oxygen atoms: O₃"},{"key":"d","text":"3 oxygen atoms: 3O"}]$j$::jsonb, 'engine:C1.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical notation is written correctly?$j$ and x.options = $j$[{"key":"a","text":"2 magnesium ions: 2Mg⁺²"},{"key":"b","text":"5 sodium ions: 5Na"},{"key":"c","text":"3 oxygen atoms: O₃"},{"key":"d","text":"3 oxygen atoms: 3O"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Number before the symbol counts atoms.

Why not the others:
- **A:** False: Write the number before the sign: Mg²⁺.
- **B:** False: Ions need the charge: 5Na⁺.
- **C:** False: O₃ is one ozone molecule.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical notation is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2 magnesium ions: 2Mg⁺²"},{"key":"b","text":"4 water molecules: 4H₂O₂"},{"key":"c","text":"4 water molecules: 4H₂O"},{"key":"d","text":"3 oxygen atoms: O₃"}]$j$::jsonb, 'engine:C1.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical notation is written correctly?$j$ and x.options = $j$[{"key":"a","text":"2 magnesium ions: 2Mg⁺²"},{"key":"b","text":"4 water molecules: 4H₂O₂"},{"key":"c","text":"4 water molecules: 4H₂O"},{"key":"d","text":"3 oxygen atoms: O₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Coefficient × formula.

Why not the others:
- **A:** False: Write the number before the sign: Mg²⁺.
- **B:** False: H₂O₂ is hydrogen peroxide.
- **D:** False: O₃ is one ozone molecule.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical notation is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2 magnesium ions: 2Mg⁺²"},{"key":"b","text":"2 hydrogen molecules: 2H"},{"key":"c","text":"4 water molecules: 4H₂O"},{"key":"d","text":"4 water molecules: 4H₂O₂"}]$j$::jsonb, 'engine:C1.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical notation is written correctly?$j$ and x.options = $j$[{"key":"a","text":"2 magnesium ions: 2Mg⁺²"},{"key":"b","text":"2 hydrogen molecules: 2H"},{"key":"c","text":"4 water molecules: 4H₂O"},{"key":"d","text":"4 water molecules: 4H₂O₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Coefficient × formula.

Why not the others:
- **A:** False: Write the number before the sign: Mg²⁺.
- **B:** False: 2H = 2 hydrogen ATOMS; molecules are 2H₂.
- **D:** False: H₂O₂ is hydrogen peroxide.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical notation is NOT written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2 hydrogen molecules: 2H₂"},{"key":"b","text":"3 oxygen atoms: 3O"},{"key":"c","text":"3 oxygen atoms: O₃"},{"key":"d","text":"5 sodium ions: 5Na⁺"}]$j$::jsonb, 'engine:C1.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical notation is NOT written correctly?$j$ and x.options = $j$[{"key":"a","text":"2 hydrogen molecules: 2H₂"},{"key":"b","text":"3 oxygen atoms: 3O"},{"key":"c","text":"3 oxygen atoms: O₃"},{"key":"d","text":"5 sodium ions: 5Na⁺"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: O₃ is one ozone molecule.

Why not the others:
- **A:** True: Molecule formula H₂, two of them.
- **B:** True: Number before the symbol counts atoms.
- **D:** True: Charge on the ion.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical notation is NOT written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2 hydrogen molecules: 2H₂"},{"key":"b","text":"2 magnesium ions: 2Mg⁺²"},{"key":"c","text":"1 nitrogen molecule: N₂"},{"key":"d","text":"4 water molecules: 4H₂O"}]$j$::jsonb, 'engine:C1.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical notation is NOT written correctly?$j$ and x.options = $j$[{"key":"a","text":"2 hydrogen molecules: 2H₂"},{"key":"b","text":"2 magnesium ions: 2Mg⁺²"},{"key":"c","text":"1 nitrogen molecule: N₂"},{"key":"d","text":"4 water molecules: 4H₂O"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Write the number before the sign: Mg²⁺.

Why not the others:
- **A:** True: Molecule formula H₂, two of them.
- **C:** True: Diatomic.
- **D:** True: Coefficient × formula.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical notation is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2 hydrogen molecules: 2H"},{"key":"b","text":"3 oxygen atoms: 3O"},{"key":"c","text":"2 magnesium ions: 2Mg⁺²"},{"key":"d","text":"4 water molecules: 4H₂O₂"}]$j$::jsonb, 'engine:C1.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical notation is written correctly?$j$ and x.options = $j$[{"key":"a","text":"2 hydrogen molecules: 2H"},{"key":"b","text":"3 oxygen atoms: 3O"},{"key":"c","text":"2 magnesium ions: 2Mg⁺²"},{"key":"d","text":"4 water molecules: 4H₂O₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Number before the symbol counts atoms.

Why not the others:
- **A:** False: 2H = 2 hydrogen ATOMS; molecules are 2H₂.
- **C:** False: Write the number before the sign: Mg²⁺.
- **D:** False: H₂O₂ is hydrogen peroxide.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical notation is NOT written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"3 oxygen atoms: 3O"},{"key":"b","text":"2 sulfate ions: 2SO₄²⁻"},{"key":"c","text":"2 hydrogen molecules: 2H₂"},{"key":"d","text":"4 water molecules: 4H₂O₂"}]$j$::jsonb, 'engine:C1.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical notation is NOT written correctly?$j$ and x.options = $j$[{"key":"a","text":"3 oxygen atoms: 3O"},{"key":"b","text":"2 sulfate ions: 2SO₄²⁻"},{"key":"c","text":"2 hydrogen molecules: 2H₂"},{"key":"d","text":"4 water molecules: 4H₂O₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: H₂O₂ is hydrogen peroxide.

Why not the others:
- **A:** True: Number before the symbol counts atoms.
- **B:** True: Charge 2−.
- **C:** True: Molecule formula H₂, two of them.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical notation is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"3 oxygen atoms: 3O"},{"key":"b","text":"2 hydrogen molecules: 2H"},{"key":"c","text":"3 oxygen atoms: O₃"},{"key":"d","text":"4 water molecules: 4H₂O₂"}]$j$::jsonb, 'engine:C1.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical notation is written correctly?$j$ and x.options = $j$[{"key":"a","text":"3 oxygen atoms: 3O"},{"key":"b","text":"2 hydrogen molecules: 2H"},{"key":"c","text":"3 oxygen atoms: O₃"},{"key":"d","text":"4 water molecules: 4H₂O₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Number before the symbol counts atoms.

Why not the others:
- **B:** False: 2H = 2 hydrogen ATOMS; molecules are 2H₂.
- **C:** False: O₃ is one ozone molecule.
- **D:** False: H₂O₂ is hydrogen peroxide.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical notation is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"4 water molecules: 4H₂O₂"},{"key":"b","text":"4 water molecules: 4H₂O"},{"key":"c","text":"5 sodium ions: 5Na"},{"key":"d","text":"3 oxygen atoms: O₃"}]$j$::jsonb, 'engine:C1.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical notation is written correctly?$j$ and x.options = $j$[{"key":"a","text":"4 water molecules: 4H₂O₂"},{"key":"b","text":"4 water molecules: 4H₂O"},{"key":"c","text":"5 sodium ions: 5Na"},{"key":"d","text":"3 oxygen atoms: O₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Coefficient × formula.

Why not the others:
- **A:** False: H₂O₂ is hydrogen peroxide.
- **C:** False: Ions need the charge: 5Na⁺.
- **D:** False: O₃ is one ozone molecule.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical notation is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2 magnesium ions: 2Mg⁺²"},{"key":"b","text":"4 water molecules: 4H₂O₂"},{"key":"c","text":"2 hydrogen molecules: 2H"},{"key":"d","text":"2 sulfate ions: 2SO₄²⁻"}]$j$::jsonb, 'engine:C1.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical notation is written correctly?$j$ and x.options = $j$[{"key":"a","text":"2 magnesium ions: 2Mg⁺²"},{"key":"b","text":"4 water molecules: 4H₂O₂"},{"key":"c","text":"2 hydrogen molecules: 2H"},{"key":"d","text":"2 sulfate ions: 2SO₄²⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Charge 2−.

Why not the others:
- **A:** False: Write the number before the sign: Mg²⁺.
- **B:** False: H₂O₂ is hydrogen peroxide.
- **C:** False: 2H = 2 hydrogen ATOMS; molecules are 2H₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical notation is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"3 oxygen atoms: O₃"},{"key":"b","text":"4 water molecules: 4H₂O₂"},{"key":"c","text":"2 hydrogen molecules: 2H"},{"key":"d","text":"4 water molecules: 4H₂O"}]$j$::jsonb, 'engine:C1.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical notation is written correctly?$j$ and x.options = $j$[{"key":"a","text":"3 oxygen atoms: O₃"},{"key":"b","text":"4 water molecules: 4H₂O₂"},{"key":"c","text":"2 hydrogen molecules: 2H"},{"key":"d","text":"4 water molecules: 4H₂O"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Coefficient × formula.

Why not the others:
- **A:** False: O₃ is one ozone molecule.
- **B:** False: H₂O₂ is hydrogen peroxide.
- **C:** False: 2H = 2 hydrogen ATOMS; molecules are 2H₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical notation is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2 magnesium ions: 2Mg⁺²"},{"key":"b","text":"4 water molecules: 4H₂O₂"},{"key":"c","text":"2 sulfate ions: 2SO₄²⁻"},{"key":"d","text":"5 sodium ions: 5Na"}]$j$::jsonb, 'engine:C1.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical notation is written correctly?$j$ and x.options = $j$[{"key":"a","text":"2 magnesium ions: 2Mg⁺²"},{"key":"b","text":"4 water molecules: 4H₂O₂"},{"key":"c","text":"2 sulfate ions: 2SO₄²⁻"},{"key":"d","text":"5 sodium ions: 5Na"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Charge 2−.

Why not the others:
- **A:** False: Write the number before the sign: Mg²⁺.
- **B:** False: H₂O₂ is hydrogen peroxide.
- **D:** False: Ions need the charge: 5Na⁺.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which chemical notation is NOT written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"4 water molecules: 4H₂O"},{"key":"b","text":"5 sodium ions: 5Na⁺"},{"key":"c","text":"1 nitrogen molecule: N₂"},{"key":"d","text":"2 hydrogen molecules: 2H"}]$j$::jsonb, 'engine:C1.2.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which chemical notation is NOT written correctly?$j$ and x.options = $j$[{"key":"a","text":"4 water molecules: 4H₂O"},{"key":"b","text":"5 sodium ions: 5Na⁺"},{"key":"c","text":"1 nitrogen molecule: N₂"},{"key":"d","text":"2 hydrogen molecules: 2H"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: 2H = 2 hydrogen ATOMS; molecules are 2H₂.

Why not the others:
- **A:** True: Coefficient × formula.
- **B:** True: Charge on the ion.
- **C:** True: Diatomic.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is NOT a solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"vinegar"},{"key":"b","text":"iodine tincture (I₂ in ethanol)"},{"key":"c","text":"brine (salt water)"},{"key":"d","text":"muddy water"}]$j$::jsonb, 'engine:C1.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is NOT a solution?$j$ and x.options = $j$[{"key":"a","text":"vinegar"},{"key":"b","text":"iodine tincture (I₂ in ethanol)"},{"key":"c","text":"brine (salt water)"},{"key":"d","text":"muddy water"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Suspension.

Why not the others:
- **A:** True: Acetic acid in water.
- **B:** True: Uniform mixture.
- **C:** True: Uniform, stable.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is a solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"distilled water"},{"key":"b","text":"milk"},{"key":"c","text":"CuSO₄ solution"},{"key":"d","text":"Fe(OH)₃ colloid"}]$j$::jsonb, 'engine:C1.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is a solution?$j$ and x.options = $j$[{"key":"a","text":"distilled water"},{"key":"b","text":"milk"},{"key":"c","text":"CuSO₄ solution"},{"key":"d","text":"Fe(OH)₃ colloid"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Clear blue.

Why not the others:
- **A:** False: Pure substance.
- **B:** False: Emulsion/colloid.
- **D:** False: Colloid, Tyndall effect.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is a solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"vinegar"},{"key":"b","text":"oil shaken with water"},{"key":"c","text":"milk"},{"key":"d","text":"muddy water"}]$j$::jsonb, 'engine:C1.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is a solution?$j$ and x.options = $j$[{"key":"a","text":"vinegar"},{"key":"b","text":"oil shaken with water"},{"key":"c","text":"milk"},{"key":"d","text":"muddy water"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Acetic acid in water.

Why not the others:
- **B:** False: Emulsion; separates.
- **C:** False: Emulsion/colloid.
- **D:** False: Suspension.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is NOT a solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"iodine tincture (I₂ in ethanol)"},{"key":"b","text":"brine (salt water)"},{"key":"c","text":"vinegar"},{"key":"d","text":"Fe(OH)₃ colloid"}]$j$::jsonb, 'engine:C1.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is NOT a solution?$j$ and x.options = $j$[{"key":"a","text":"iodine tincture (I₂ in ethanol)"},{"key":"b","text":"brine (salt water)"},{"key":"c","text":"vinegar"},{"key":"d","text":"Fe(OH)₃ colloid"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Colloid, Tyndall effect.

Why not the others:
- **A:** True: Uniform mixture.
- **B:** True: Uniform, stable.
- **C:** True: Acetic acid in water.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is NOT a solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"muddy water"},{"key":"b","text":"soda water"},{"key":"c","text":"brine (salt water)"},{"key":"d","text":"vinegar"}]$j$::jsonb, 'engine:C1.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is NOT a solution?$j$ and x.options = $j$[{"key":"a","text":"muddy water"},{"key":"b","text":"soda water"},{"key":"c","text":"brine (salt water)"},{"key":"d","text":"vinegar"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Suspension.

Why not the others:
- **B:** True: CO₂ dissolved in water.
- **C:** True: Uniform, stable.
- **D:** True: Acetic acid in water.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is a solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"soda water"},{"key":"b","text":"oil shaken with water"},{"key":"c","text":"distilled water"},{"key":"d","text":"muddy water"}]$j$::jsonb, 'engine:C1.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is a solution?$j$ and x.options = $j$[{"key":"a","text":"soda water"},{"key":"b","text":"oil shaken with water"},{"key":"c","text":"distilled water"},{"key":"d","text":"muddy water"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: CO₂ dissolved in water.

Why not the others:
- **B:** False: Emulsion; separates.
- **C:** False: Pure substance.
- **D:** False: Suspension.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is a solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"muddy water"},{"key":"b","text":"brine (salt water)"},{"key":"c","text":"Fe(OH)₃ colloid"},{"key":"d","text":"oil shaken with water"}]$j$::jsonb, 'engine:C1.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is a solution?$j$ and x.options = $j$[{"key":"a","text":"muddy water"},{"key":"b","text":"brine (salt water)"},{"key":"c","text":"Fe(OH)₃ colloid"},{"key":"d","text":"oil shaken with water"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Uniform, stable.

Why not the others:
- **A:** False: Suspension.
- **C:** False: Colloid, Tyndall effect.
- **D:** False: Emulsion; separates.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is a solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"muddy water"},{"key":"b","text":"Fe(OH)₃ colloid"},{"key":"c","text":"distilled water"},{"key":"d","text":"soda water"}]$j$::jsonb, 'engine:C1.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is a solution?$j$ and x.options = $j$[{"key":"a","text":"muddy water"},{"key":"b","text":"Fe(OH)₃ colloid"},{"key":"c","text":"distilled water"},{"key":"d","text":"soda water"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: CO₂ dissolved in water.

Why not the others:
- **A:** False: Suspension.
- **B:** False: Colloid, Tyndall effect.
- **C:** False: Pure substance.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is NOT a solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Fe(OH)₃ colloid"},{"key":"b","text":"CuSO₄ solution"},{"key":"c","text":"soda water"},{"key":"d","text":"vinegar"}]$j$::jsonb, 'engine:C1.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is NOT a solution?$j$ and x.options = $j$[{"key":"a","text":"Fe(OH)₃ colloid"},{"key":"b","text":"CuSO₄ solution"},{"key":"c","text":"soda water"},{"key":"d","text":"vinegar"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Colloid, Tyndall effect.

Why not the others:
- **B:** True: Clear blue.
- **C:** True: CO₂ dissolved in water.
- **D:** True: Acetic acid in water.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is NOT a solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"CuSO₄ solution"},{"key":"b","text":"milk"},{"key":"c","text":"brine (salt water)"},{"key":"d","text":"vinegar"}]$j$::jsonb, 'engine:C1.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is NOT a solution?$j$ and x.options = $j$[{"key":"a","text":"CuSO₄ solution"},{"key":"b","text":"milk"},{"key":"c","text":"brine (salt water)"},{"key":"d","text":"vinegar"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Emulsion/colloid.

Why not the others:
- **A:** True: Clear blue.
- **C:** True: Uniform, stable.
- **D:** True: Acetic acid in water.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is a solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"distilled water"},{"key":"b","text":"brine (salt water)"},{"key":"c","text":"milk"},{"key":"d","text":"muddy water"}]$j$::jsonb, 'engine:C1.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is a solution?$j$ and x.options = $j$[{"key":"a","text":"distilled water"},{"key":"b","text":"brine (salt water)"},{"key":"c","text":"milk"},{"key":"d","text":"muddy water"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Uniform, stable.

Why not the others:
- **A:** False: Pure substance.
- **C:** False: Emulsion/colloid.
- **D:** False: Suspension.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is NOT a solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"iodine tincture (I₂ in ethanol)"},{"key":"b","text":"distilled water"},{"key":"c","text":"soda water"},{"key":"d","text":"brine (salt water)"}]$j$::jsonb, 'engine:C1.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is NOT a solution?$j$ and x.options = $j$[{"key":"a","text":"iodine tincture (I₂ in ethanol)"},{"key":"b","text":"distilled water"},{"key":"c","text":"soda water"},{"key":"d","text":"brine (salt water)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Pure substance.

Why not the others:
- **A:** True: Uniform mixture.
- **C:** True: CO₂ dissolved in water.
- **D:** True: Uniform, stable.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is a solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Fe(OH)₃ colloid"},{"key":"b","text":"muddy water"},{"key":"c","text":"brine (salt water)"},{"key":"d","text":"distilled water"}]$j$::jsonb, 'engine:C1.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is a solution?$j$ and x.options = $j$[{"key":"a","text":"Fe(OH)₃ colloid"},{"key":"b","text":"muddy water"},{"key":"c","text":"brine (salt water)"},{"key":"d","text":"distilled water"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Uniform, stable.

Why not the others:
- **A:** False: Colloid, Tyndall effect.
- **B:** False: Suspension.
- **D:** False: Pure substance.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is a solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"milk"},{"key":"b","text":"distilled water"},{"key":"c","text":"soda water"},{"key":"d","text":"muddy water"}]$j$::jsonb, 'engine:C1.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is a solution?$j$ and x.options = $j$[{"key":"a","text":"milk"},{"key":"b","text":"distilled water"},{"key":"c","text":"soda water"},{"key":"d","text":"muddy water"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: CO₂ dissolved in water.

Why not the others:
- **A:** False: Emulsion/colloid.
- **B:** False: Pure substance.
- **D:** False: Suspension.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is a solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Fe(OH)₃ colloid"},{"key":"b","text":"milk"},{"key":"c","text":"vinegar"},{"key":"d","text":"oil shaken with water"}]$j$::jsonb, 'engine:C1.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is a solution?$j$ and x.options = $j$[{"key":"a","text":"Fe(OH)₃ colloid"},{"key":"b","text":"milk"},{"key":"c","text":"vinegar"},{"key":"d","text":"oil shaken with water"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Acetic acid in water.

Why not the others:
- **A:** False: Colloid, Tyndall effect.
- **B:** False: Emulsion/colloid.
- **D:** False: Emulsion; separates.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is NOT a solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"iodine tincture (I₂ in ethanol)"},{"key":"b","text":"soda water"},{"key":"c","text":"oil shaken with water"},{"key":"d","text":"vinegar"}]$j$::jsonb, 'engine:C1.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is NOT a solution?$j$ and x.options = $j$[{"key":"a","text":"iodine tincture (I₂ in ethanol)"},{"key":"b","text":"soda water"},{"key":"c","text":"oil shaken with water"},{"key":"d","text":"vinegar"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Emulsion; separates.

Why not the others:
- **A:** True: Uniform mixture.
- **B:** True: CO₂ dissolved in water.
- **D:** True: Acetic acid in water.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is NOT a solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Fe(OH)₃ colloid"},{"key":"b","text":"soda water"},{"key":"c","text":"iodine tincture (I₂ in ethanol)"},{"key":"d","text":"brine (salt water)"}]$j$::jsonb, 'engine:C1.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is NOT a solution?$j$ and x.options = $j$[{"key":"a","text":"Fe(OH)₃ colloid"},{"key":"b","text":"soda water"},{"key":"c","text":"iodine tincture (I₂ in ethanol)"},{"key":"d","text":"brine (salt water)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Colloid, Tyndall effect.

Why not the others:
- **B:** True: CO₂ dissolved in water.
- **C:** True: Uniform mixture.
- **D:** True: Uniform, stable.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is a solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"milk"},{"key":"b","text":"distilled water"},{"key":"c","text":"vinegar"},{"key":"d","text":"Fe(OH)₃ colloid"}]$j$::jsonb, 'engine:C1.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is a solution?$j$ and x.options = $j$[{"key":"a","text":"milk"},{"key":"b","text":"distilled water"},{"key":"c","text":"vinegar"},{"key":"d","text":"Fe(OH)₃ colloid"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Acetic acid in water.

Why not the others:
- **A:** False: Emulsion/colloid.
- **B:** False: Pure substance.
- **D:** False: Colloid, Tyndall effect.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is a solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"vinegar"},{"key":"b","text":"oil shaken with water"},{"key":"c","text":"Fe(OH)₃ colloid"},{"key":"d","text":"distilled water"}]$j$::jsonb, 'engine:C1.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is a solution?$j$ and x.options = $j$[{"key":"a","text":"vinegar"},{"key":"b","text":"oil shaken with water"},{"key":"c","text":"Fe(OH)₃ colloid"},{"key":"d","text":"distilled water"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Acetic acid in water.

Why not the others:
- **B:** False: Emulsion; separates.
- **C:** False: Colloid, Tyndall effect.
- **D:** False: Pure substance.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is NOT a solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Fe(OH)₃ colloid"},{"key":"b","text":"CuSO₄ solution"},{"key":"c","text":"brine (salt water)"},{"key":"d","text":"soda water"}]$j$::jsonb, 'engine:C1.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is NOT a solution?$j$ and x.options = $j$[{"key":"a","text":"Fe(OH)₃ colloid"},{"key":"b","text":"CuSO₄ solution"},{"key":"c","text":"brine (salt water)"},{"key":"d","text":"soda water"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Colloid, Tyndall effect.

Why not the others:
- **B:** True: Clear blue.
- **C:** True: Uniform, stable.
- **D:** True: CO₂ dissolved in water.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is a solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"milk"},{"key":"b","text":"distilled water"},{"key":"c","text":"soda water"},{"key":"d","text":"oil shaken with water"}]$j$::jsonb, 'engine:C1.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is a solution?$j$ and x.options = $j$[{"key":"a","text":"milk"},{"key":"b","text":"distilled water"},{"key":"c","text":"soda water"},{"key":"d","text":"oil shaken with water"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: CO₂ dissolved in water.

Why not the others:
- **A:** False: Emulsion/colloid.
- **B:** False: Pure substance.
- **D:** False: Emulsion; separates.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is NOT a solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"CuSO₄ solution"},{"key":"b","text":"soda water"},{"key":"c","text":"brine (salt water)"},{"key":"d","text":"oil shaken with water"}]$j$::jsonb, 'engine:C1.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is NOT a solution?$j$ and x.options = $j$[{"key":"a","text":"CuSO₄ solution"},{"key":"b","text":"soda water"},{"key":"c","text":"brine (salt water)"},{"key":"d","text":"oil shaken with water"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Emulsion; separates.

Why not the others:
- **A:** True: Clear blue.
- **B:** True: CO₂ dissolved in water.
- **C:** True: Uniform, stable.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is NOT a solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"muddy water"},{"key":"b","text":"CuSO₄ solution"},{"key":"c","text":"vinegar"},{"key":"d","text":"brine (salt water)"}]$j$::jsonb, 'engine:C1.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is NOT a solution?$j$ and x.options = $j$[{"key":"a","text":"muddy water"},{"key":"b","text":"CuSO₄ solution"},{"key":"c","text":"vinegar"},{"key":"d","text":"brine (salt water)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Suspension.

Why not the others:
- **B:** True: Clear blue.
- **C:** True: Acetic acid in water.
- **D:** True: Uniform, stable.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is a solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Fe(OH)₃ colloid"},{"key":"b","text":"milk"},{"key":"c","text":"brine (salt water)"},{"key":"d","text":"oil shaken with water"}]$j$::jsonb, 'engine:C1.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is a solution?$j$ and x.options = $j$[{"key":"a","text":"Fe(OH)₃ colloid"},{"key":"b","text":"milk"},{"key":"c","text":"brine (salt water)"},{"key":"d","text":"oil shaken with water"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Uniform, stable.

Why not the others:
- **A:** False: Colloid, Tyndall effect.
- **B:** False: Emulsion/colloid.
- **D:** False: Emulsion; separates.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is a solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"muddy water"},{"key":"b","text":"brine (salt water)"},{"key":"c","text":"Fe(OH)₃ colloid"},{"key":"d","text":"milk"}]$j$::jsonb, 'engine:C1.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is a solution?$j$ and x.options = $j$[{"key":"a","text":"muddy water"},{"key":"b","text":"brine (salt water)"},{"key":"c","text":"Fe(OH)₃ colloid"},{"key":"d","text":"milk"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Uniform, stable.

Why not the others:
- **A:** False: Suspension.
- **C:** False: Colloid, Tyndall effect.
- **D:** False: Emulsion/colloid.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is a solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"CuSO₄ solution"},{"key":"b","text":"distilled water"},{"key":"c","text":"oil shaken with water"},{"key":"d","text":"muddy water"}]$j$::jsonb, 'engine:C1.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is a solution?$j$ and x.options = $j$[{"key":"a","text":"CuSO₄ solution"},{"key":"b","text":"distilled water"},{"key":"c","text":"oil shaken with water"},{"key":"d","text":"muddy water"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Clear blue.

Why not the others:
- **B:** False: Pure substance.
- **C:** False: Emulsion; separates.
- **D:** False: Suspension.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is NOT a solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"vinegar"},{"key":"b","text":"soda water"},{"key":"c","text":"muddy water"},{"key":"d","text":"CuSO₄ solution"}]$j$::jsonb, 'engine:C1.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is NOT a solution?$j$ and x.options = $j$[{"key":"a","text":"vinegar"},{"key":"b","text":"soda water"},{"key":"c","text":"muddy water"},{"key":"d","text":"CuSO₄ solution"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Suspension.

Why not the others:
- **A:** True: Acetic acid in water.
- **B:** True: CO₂ dissolved in water.
- **D:** True: Clear blue.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is a solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"muddy water"},{"key":"b","text":"milk"},{"key":"c","text":"Fe(OH)₃ colloid"},{"key":"d","text":"soda water"}]$j$::jsonb, 'engine:C1.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is a solution?$j$ and x.options = $j$[{"key":"a","text":"muddy water"},{"key":"b","text":"milk"},{"key":"c","text":"Fe(OH)₃ colloid"},{"key":"d","text":"soda water"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: CO₂ dissolved in water.

Why not the others:
- **A:** False: Suspension.
- **B:** False: Emulsion/colloid.
- **C:** False: Colloid, Tyndall effect.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is a solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"brine (salt water)"},{"key":"b","text":"muddy water"},{"key":"c","text":"oil shaken with water"},{"key":"d","text":"distilled water"}]$j$::jsonb, 'engine:C1.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is a solution?$j$ and x.options = $j$[{"key":"a","text":"brine (salt water)"},{"key":"b","text":"muddy water"},{"key":"c","text":"oil shaken with water"},{"key":"d","text":"distilled water"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Uniform, stable.

Why not the others:
- **B:** False: Suspension.
- **C:** False: Emulsion; separates.
- **D:** False: Pure substance.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is a solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"milk"},{"key":"b","text":"iodine tincture (I₂ in ethanol)"},{"key":"c","text":"oil shaken with water"},{"key":"d","text":"muddy water"}]$j$::jsonb, 'engine:C1.1.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is a solution?$j$ and x.options = $j$[{"key":"a","text":"milk"},{"key":"b","text":"iodine tincture (I₂ in ethanol)"},{"key":"c","text":"oil shaken with water"},{"key":"d","text":"muddy water"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Uniform mixture.

Why not the others:
- **A:** False: Emulsion/colloid.
- **C:** False: Emulsion; separates.
- **D:** False: Suspension.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$From 2 L of 2 mol/L KNO₃ solution, 50 mL is poured out. What is the molar concentration of the 50 mL portion?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1 mol/L"},{"key":"b","text":"2 mol/L"},{"key":"c","text":"0.05 mol/L"},{"key":"d","text":"0.1 mol/L"}]$j$::jsonb, 'engine:C1.3.t007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$From 2 L of 2 mol/L KNO₃ solution, 50 mL is poured out. What is the molar concentration of the 50 mL portion?$j$ and x.options = $j$[{"key":"a","text":"1 mol/L"},{"key":"b","text":"2 mol/L"},{"key":"c","text":"0.05 mol/L"},{"key":"d","text":"0.1 mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$A solution is uniform: every part has the same concentration.
c = 2 mol/L (only the amount, n = cV, is smaller).

Why not the others:
- **A:** Concentration does not change when you pour some out.
- **C:** A sample of a uniform solution has the SAME concentration.
- **D:** That is the number of moles in the sample.

> Taking out part of a solution changes n, not c.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$From 2 L of 0.1 mol/L NaOH solution, 10 mL is poured out. What is the molar concentration of the 10 mL portion?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$1\\times10^{-3}$ mol/L"},{"key":"b","text":"0.05 mol/L"},{"key":"c","text":"0.1 mol/L"},{"key":"d","text":"$5\\times10^{-4}$ mol/L"}]$j$::jsonb, 'engine:C1.3.t007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$From 2 L of 0.1 mol/L NaOH solution, 10 mL is poured out. What is the molar concentration of the 10 mL portion?$j$ and x.options = $j$[{"key":"a","text":"$1\\times10^{-3}$ mol/L"},{"key":"b","text":"0.05 mol/L"},{"key":"c","text":"0.1 mol/L"},{"key":"d","text":"$5\\times10^{-4}$ mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$A solution is uniform: every part has the same concentration.
c = 0.1 mol/L (only the amount, n = cV, is smaller).

Why not the others:
- **A:** That is the number of moles in the sample.
- **B:** Concentration does not change when you pour some out.
- **D:** A sample of a uniform solution has the SAME concentration.

> Taking out part of a solution changes n, not c.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$From 2 L of 2 mol/L NaCl solution, 100 mL is poured out. What is the molar concentration of the 100 mL portion?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0.2 mol/L"},{"key":"b","text":"2 mol/L"},{"key":"c","text":"1 mol/L"},{"key":"d","text":"0.1 mol/L"}]$j$::jsonb, 'engine:C1.3.t007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$From 2 L of 2 mol/L NaCl solution, 100 mL is poured out. What is the molar concentration of the 100 mL portion?$j$ and x.options = $j$[{"key":"a","text":"0.2 mol/L"},{"key":"b","text":"2 mol/L"},{"key":"c","text":"1 mol/L"},{"key":"d","text":"0.1 mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$A solution is uniform: every part has the same concentration.
c = 2 mol/L (only the amount, n = cV, is smaller).

Why not the others:
- **A:** That is the number of moles in the sample.
- **C:** Concentration does not change when you pour some out.
- **D:** A sample of a uniform solution has the SAME concentration.

> Taking out part of a solution changes n, not c.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$From 2 L of 2 mol/L KNO₃ solution, 10 mL is poured out. What is the molar concentration of the 10 mL portion?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2 mol/L"},{"key":"b","text":"0.01 mol/L"},{"key":"c","text":"1 mol/L"},{"key":"d","text":"0.02 mol/L"}]$j$::jsonb, 'engine:C1.3.t007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$From 2 L of 2 mol/L KNO₃ solution, 10 mL is poured out. What is the molar concentration of the 10 mL portion?$j$ and x.options = $j$[{"key":"a","text":"2 mol/L"},{"key":"b","text":"0.01 mol/L"},{"key":"c","text":"1 mol/L"},{"key":"d","text":"0.02 mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$A solution is uniform: every part has the same concentration.
c = 2 mol/L (only the amount, n = cV, is smaller).

Why not the others:
- **B:** A sample of a uniform solution has the SAME concentration.
- **C:** Concentration does not change when you pour some out.
- **D:** That is the number of moles in the sample.

> Taking out part of a solution changes n, not c.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$From 2 L of 1 mol/L NaOH solution, 10 mL is poured out. What is the molar concentration of the 10 mL portion?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1 mol/L"},{"key":"b","text":"0.5 mol/L"},{"key":"c","text":"$5\\times10^{-3}$ mol/L"},{"key":"d","text":"0.01 mol/L"}]$j$::jsonb, 'engine:C1.3.t007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$From 2 L of 1 mol/L NaOH solution, 10 mL is poured out. What is the molar concentration of the 10 mL portion?$j$ and x.options = $j$[{"key":"a","text":"1 mol/L"},{"key":"b","text":"0.5 mol/L"},{"key":"c","text":"$5\\times10^{-3}$ mol/L"},{"key":"d","text":"0.01 mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$A solution is uniform: every part has the same concentration.
c = 1 mol/L (only the amount, n = cV, is smaller).

Why not the others:
- **B:** Concentration does not change when you pour some out.
- **C:** A sample of a uniform solution has the SAME concentration.
- **D:** That is the number of moles in the sample.

> Taking out part of a solution changes n, not c.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$From 1 L of 0.5 mol/L NaCl solution, 100 mL is poured out. What is the molar concentration of the 100 mL portion?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0.25 mol/L"},{"key":"b","text":"0.05 mol/L"},{"key":"c","text":"0.5 mol/L"},{"key":"d","text":"1 mol/L"}]$j$::jsonb, 'engine:C1.3.t007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$From 1 L of 0.5 mol/L NaCl solution, 100 mL is poured out. What is the molar concentration of the 100 mL portion?$j$ and x.options = $j$[{"key":"a","text":"0.25 mol/L"},{"key":"b","text":"0.05 mol/L"},{"key":"c","text":"0.5 mol/L"},{"key":"d","text":"1 mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$A solution is uniform: every part has the same concentration.
c = 0.5 mol/L (only the amount, n = cV, is smaller).

Why not the others:
- **A:** Concentration does not change when you pour some out.
- **B:** A sample of a uniform solution has the SAME concentration.
- **D:** A common slip value — recheck each step.

> Taking out part of a solution changes n, not c.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$From 2 L of 2 mol/L NaCl solution, 25 mL is poured out. What is the molar concentration of the 25 mL portion?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0.05 mol/L"},{"key":"b","text":"$2.5\\times10^{-2}$ mol/L"},{"key":"c","text":"1 mol/L"},{"key":"d","text":"2 mol/L"}]$j$::jsonb, 'engine:C1.3.t007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$From 2 L of 2 mol/L NaCl solution, 25 mL is poured out. What is the molar concentration of the 25 mL portion?$j$ and x.options = $j$[{"key":"a","text":"0.05 mol/L"},{"key":"b","text":"$2.5\\times10^{-2}$ mol/L"},{"key":"c","text":"1 mol/L"},{"key":"d","text":"2 mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$A solution is uniform: every part has the same concentration.
c = 2 mol/L (only the amount, n = cV, is smaller).

Why not the others:
- **A:** That is the number of moles in the sample.
- **B:** A sample of a uniform solution has the SAME concentration.
- **C:** Concentration does not change when you pour some out.

> Taking out part of a solution changes n, not c.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$From 2 L of 0.1 mol/L HCl solution, 10 mL is poured out. What is the molar concentration of the 10 mL portion?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$5\\times10^{-4}$ mol/L"},{"key":"b","text":"0.05 mol/L"},{"key":"c","text":"$1\\times10^{-3}$ mol/L"},{"key":"d","text":"0.1 mol/L"}]$j$::jsonb, 'engine:C1.3.t007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$From 2 L of 0.1 mol/L HCl solution, 10 mL is poured out. What is the molar concentration of the 10 mL portion?$j$ and x.options = $j$[{"key":"a","text":"$5\\times10^{-4}$ mol/L"},{"key":"b","text":"0.05 mol/L"},{"key":"c","text":"$1\\times10^{-3}$ mol/L"},{"key":"d","text":"0.1 mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$A solution is uniform: every part has the same concentration.
c = 0.1 mol/L (only the amount, n = cV, is smaller).

Why not the others:
- **A:** A sample of a uniform solution has the SAME concentration.
- **B:** Concentration does not change when you pour some out.
- **C:** That is the number of moles in the sample.

> Taking out part of a solution changes n, not c.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$From 1 L of 1 mol/L NaOH solution, 50 mL is poured out. What is the molar concentration of the 50 mL portion?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2 mol/L"},{"key":"b","text":"1 mol/L"},{"key":"c","text":"0.5 mol/L"},{"key":"d","text":"0.05 mol/L"}]$j$::jsonb, 'engine:C1.3.t007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$From 1 L of 1 mol/L NaOH solution, 50 mL is poured out. What is the molar concentration of the 50 mL portion?$j$ and x.options = $j$[{"key":"a","text":"2 mol/L"},{"key":"b","text":"1 mol/L"},{"key":"c","text":"0.5 mol/L"},{"key":"d","text":"0.05 mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$A solution is uniform: every part has the same concentration.
c = 1 mol/L (only the amount, n = cV, is smaller).

Why not the others:
- **A:** A common slip value — recheck each step.
- **C:** Concentration does not change when you pour some out.
- **D:** A sample of a uniform solution has the SAME concentration.

> Taking out part of a solution changes n, not c.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$From 2 L of 0.5 mol/L KNO₃ solution, 25 mL is poured out. What is the molar concentration of the 25 mL portion?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1.5 mol/L"},{"key":"b","text":"0.5 mol/L"},{"key":"c","text":"1 mol/L"},{"key":"d","text":"0.25 mol/L"}]$j$::jsonb, 'engine:C1.3.t007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$From 2 L of 0.5 mol/L KNO₃ solution, 25 mL is poured out. What is the molar concentration of the 25 mL portion?$j$ and x.options = $j$[{"key":"a","text":"1.5 mol/L"},{"key":"b","text":"0.5 mol/L"},{"key":"c","text":"1 mol/L"},{"key":"d","text":"0.25 mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$A solution is uniform: every part has the same concentration.
c = 0.5 mol/L (only the amount, n = cV, is smaller).

Why not the others:
- **A:** A common slip value — recheck each step.
- **C:** A common slip value — recheck each step.
- **D:** Concentration does not change when you pour some out.

> Taking out part of a solution changes n, not c.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$From 1 L of 2 mol/L NaCl solution, 10 mL is poured out. What is the molar concentration of the 10 mL portion?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0.02 mol/L"},{"key":"b","text":"2 mol/L"},{"key":"c","text":"1 mol/L"},{"key":"d","text":"4 mol/L"}]$j$::jsonb, 'engine:C1.3.t007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$From 1 L of 2 mol/L NaCl solution, 10 mL is poured out. What is the molar concentration of the 10 mL portion?$j$ and x.options = $j$[{"key":"a","text":"0.02 mol/L"},{"key":"b","text":"2 mol/L"},{"key":"c","text":"1 mol/L"},{"key":"d","text":"4 mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$A solution is uniform: every part has the same concentration.
c = 2 mol/L (only the amount, n = cV, is smaller).

Why not the others:
- **A:** A sample of a uniform solution has the SAME concentration.
- **C:** Concentration does not change when you pour some out.
- **D:** A common slip value — recheck each step.

> Taking out part of a solution changes n, not c.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$From 1 L of 0.5 mol/L KNO₃ solution, 100 mL is poured out. What is the molar concentration of the 100 mL portion?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0.25 mol/L"},{"key":"b","text":"1 mol/L"},{"key":"c","text":"0.5 mol/L"},{"key":"d","text":"0.05 mol/L"}]$j$::jsonb, 'engine:C1.3.t007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$From 1 L of 0.5 mol/L KNO₃ solution, 100 mL is poured out. What is the molar concentration of the 100 mL portion?$j$ and x.options = $j$[{"key":"a","text":"0.25 mol/L"},{"key":"b","text":"1 mol/L"},{"key":"c","text":"0.5 mol/L"},{"key":"d","text":"0.05 mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$A solution is uniform: every part has the same concentration.
c = 0.5 mol/L (only the amount, n = cV, is smaller).

Why not the others:
- **A:** Concentration does not change when you pour some out.
- **B:** A common slip value — recheck each step.
- **D:** A sample of a uniform solution has the SAME concentration.

> Taking out part of a solution changes n, not c.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the uses of substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Formaldehyde solution is used to preserve food."},{"key":"b","text":"NaOH is used to treat stomach acid."},{"key":"c","text":"BaCO₃ is used as a 'barium meal' for X-rays."},{"key":"d","text":"Na₂O₂ supplies oxygen in submarines."}]$j$::jsonb, 'engine:C2.1.p009', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the uses of substances is correct?$j$ and x.options = $j$[{"key":"a","text":"Formaldehyde solution is used to preserve food."},{"key":"b","text":"NaOH is used to treat stomach acid."},{"key":"c","text":"BaCO₃ is used as a 'barium meal' for X-rays."},{"key":"d","text":"Na₂O₂ supplies oxygen in submarines."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Reacts with CO₂ → O₂.

Why not the others:
- **A:** False: Toxic.
- **B:** False: Strongly corrosive.
- **C:** False: Dissolves in stomach acid (toxic Ba²⁺); BaSO₄ is used.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the uses of substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"BaCO₃ is used as a 'barium meal' for X-rays."},{"key":"b","text":"Concentrated H₂SO₄ is used to dry NH₃."},{"key":"c","text":"Si is used to make optical fibres."},{"key":"d","text":"NaHCO₃ is used in baking powder."}]$j$::jsonb, 'engine:C2.1.p009', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the uses of substances is correct?$j$ and x.options = $j$[{"key":"a","text":"BaCO₃ is used as a 'barium meal' for X-rays."},{"key":"b","text":"Concentrated H₂SO₄ is used to dry NH₃."},{"key":"c","text":"Si is used to make optical fibres."},{"key":"d","text":"NaHCO₃ is used in baking powder."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Gives CO₂ on heating/with acid.

Why not the others:
- **A:** False: Dissolves in stomach acid (toxic Ba²⁺); BaSO₄ is used.
- **B:** False: Reacts with NH₃.
- **C:** False: SiO₂ is; Si is for chips.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the uses of substances is INCORRECT?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Si is used to make optical fibres."},{"key":"b","text":"Al(OH)₃ is used to treat excess stomach acid."},{"key":"c","text":"Na₂O₂ supplies oxygen in submarines."},{"key":"d","text":"SiO₂ is used to make optical fibres."}]$j$::jsonb, 'engine:C2.1.p009', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the uses of substances is INCORRECT?$j$ and x.options = $j$[{"key":"a","text":"Si is used to make optical fibres."},{"key":"b","text":"Al(OH)₃ is used to treat excess stomach acid."},{"key":"c","text":"Na₂O₂ supplies oxygen in submarines."},{"key":"d","text":"SiO₂ is used to make optical fibres."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: SiO₂ is; Si is for chips.

Why not the others:
- **B:** True: Weak base.
- **C:** True: Reacts with CO₂ → O₂.
- **D:** True: Transparent.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the uses of substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Concentrated H₂SO₄ is used to dry NH₃."},{"key":"b","text":"NaOH is used to treat stomach acid."},{"key":"c","text":"BaCO₃ is used as a 'barium meal' for X-rays."},{"key":"d","text":"Na₂O₂ supplies oxygen in submarines."}]$j$::jsonb, 'engine:C2.1.p009', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the uses of substances is correct?$j$ and x.options = $j$[{"key":"a","text":"Concentrated H₂SO₄ is used to dry NH₃."},{"key":"b","text":"NaOH is used to treat stomach acid."},{"key":"c","text":"BaCO₃ is used as a 'barium meal' for X-rays."},{"key":"d","text":"Na₂O₂ supplies oxygen in submarines."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Reacts with CO₂ → O₂.

Why not the others:
- **A:** False: Reacts with NH₃.
- **B:** False: Strongly corrosive.
- **C:** False: Dissolves in stomach acid (toxic Ba²⁺); BaSO₄ is used.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the uses of substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"BaCO₃ is used as a 'barium meal' for X-rays."},{"key":"b","text":"Concentrated H₂SO₄ is used to dry NH₃."},{"key":"c","text":"SiO₂ is used to make optical fibres."},{"key":"d","text":"Formaldehyde solution is used to preserve food."}]$j$::jsonb, 'engine:C2.1.p009', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the uses of substances is correct?$j$ and x.options = $j$[{"key":"a","text":"BaCO₃ is used as a 'barium meal' for X-rays."},{"key":"b","text":"Concentrated H₂SO₄ is used to dry NH₃."},{"key":"c","text":"SiO₂ is used to make optical fibres."},{"key":"d","text":"Formaldehyde solution is used to preserve food."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Transparent.

Why not the others:
- **A:** False: Dissolves in stomach acid (toxic Ba²⁺); BaSO₄ is used.
- **B:** False: Reacts with NH₃.
- **D:** False: Toxic.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the uses of substances is INCORRECT?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Si is used to make optical fibres."},{"key":"b","text":"NaHCO₃ is used in baking powder."},{"key":"c","text":"Dry ice is used for artificial rain."},{"key":"d","text":"Al(OH)₃ is used to treat excess stomach acid."}]$j$::jsonb, 'engine:C2.1.p009', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the uses of substances is INCORRECT?$j$ and x.options = $j$[{"key":"a","text":"Si is used to make optical fibres."},{"key":"b","text":"NaHCO₃ is used in baking powder."},{"key":"c","text":"Dry ice is used for artificial rain."},{"key":"d","text":"Al(OH)₃ is used to treat excess stomach acid."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: SiO₂ is; Si is for chips.

Why not the others:
- **B:** True: Gives CO₂ on heating/with acid.
- **C:** True: Sublimation absorbs heat.
- **D:** True: Weak base.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the uses of substances is INCORRECT?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"NaHCO₃ is used in baking powder."},{"key":"b","text":"Na₂O₂ supplies oxygen in submarines."},{"key":"c","text":"BaCO₃ is used as a 'barium meal' for X-rays."},{"key":"d","text":"Al(OH)₃ is used to treat excess stomach acid."}]$j$::jsonb, 'engine:C2.1.p009', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the uses of substances is INCORRECT?$j$ and x.options = $j$[{"key":"a","text":"NaHCO₃ is used in baking powder."},{"key":"b","text":"Na₂O₂ supplies oxygen in submarines."},{"key":"c","text":"BaCO₃ is used as a 'barium meal' for X-rays."},{"key":"d","text":"Al(OH)₃ is used to treat excess stomach acid."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Dissolves in stomach acid (toxic Ba²⁺); BaSO₄ is used.

Why not the others:
- **A:** True: Gives CO₂ on heating/with acid.
- **B:** True: Reacts with CO₂ → O₂.
- **D:** True: Weak base.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the uses of substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"BaCO₃ is used as a 'barium meal' for X-rays."},{"key":"b","text":"Na₂O₂ supplies oxygen in submarines."},{"key":"c","text":"Formaldehyde solution is used to preserve food."},{"key":"d","text":"Concentrated H₂SO₄ is used to dry NH₃."}]$j$::jsonb, 'engine:C2.1.p009', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the uses of substances is correct?$j$ and x.options = $j$[{"key":"a","text":"BaCO₃ is used as a 'barium meal' for X-rays."},{"key":"b","text":"Na₂O₂ supplies oxygen in submarines."},{"key":"c","text":"Formaldehyde solution is used to preserve food."},{"key":"d","text":"Concentrated H₂SO₄ is used to dry NH₃."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Reacts with CO₂ → O₂.

Why not the others:
- **A:** False: Dissolves in stomach acid (toxic Ba²⁺); BaSO₄ is used.
- **C:** False: Toxic.
- **D:** False: Reacts with NH₃.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the uses of substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Al(OH)₃ is used to treat excess stomach acid."},{"key":"b","text":"Formaldehyde solution is used to preserve food."},{"key":"c","text":"BaCO₃ is used as a 'barium meal' for X-rays."},{"key":"d","text":"Concentrated H₂SO₄ is used to dry NH₃."}]$j$::jsonb, 'engine:C2.1.p009', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the uses of substances is correct?$j$ and x.options = $j$[{"key":"a","text":"Al(OH)₃ is used to treat excess stomach acid."},{"key":"b","text":"Formaldehyde solution is used to preserve food."},{"key":"c","text":"BaCO₃ is used as a 'barium meal' for X-rays."},{"key":"d","text":"Concentrated H₂SO₄ is used to dry NH₃."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Weak base.

Why not the others:
- **B:** False: Toxic.
- **C:** False: Dissolves in stomach acid (toxic Ba²⁺); BaSO₄ is used.
- **D:** False: Reacts with NH₃.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the uses of substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Dry ice is used for artificial rain."},{"key":"b","text":"Concentrated H₂SO₄ is used to dry NH₃."},{"key":"c","text":"NaOH is used to treat stomach acid."},{"key":"d","text":"Formaldehyde solution is used to preserve food."}]$j$::jsonb, 'engine:C2.1.p009', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the uses of substances is correct?$j$ and x.options = $j$[{"key":"a","text":"Dry ice is used for artificial rain."},{"key":"b","text":"Concentrated H₂SO₄ is used to dry NH₃."},{"key":"c","text":"NaOH is used to treat stomach acid."},{"key":"d","text":"Formaldehyde solution is used to preserve food."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Sublimation absorbs heat.

Why not the others:
- **B:** False: Reacts with NH₃.
- **C:** False: Strongly corrosive.
- **D:** False: Toxic.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the uses of substances is INCORRECT?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Concentrated H₂SO₄ is used to dry NH₃."},{"key":"b","text":"Na₂O₂ supplies oxygen in submarines."},{"key":"c","text":"NaHCO₃ is used in baking powder."},{"key":"d","text":"Al(OH)₃ is used to treat excess stomach acid."}]$j$::jsonb, 'engine:C2.1.p009', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the uses of substances is INCORRECT?$j$ and x.options = $j$[{"key":"a","text":"Concentrated H₂SO₄ is used to dry NH₃."},{"key":"b","text":"Na₂O₂ supplies oxygen in submarines."},{"key":"c","text":"NaHCO₃ is used in baking powder."},{"key":"d","text":"Al(OH)₃ is used to treat excess stomach acid."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Reacts with NH₃.

Why not the others:
- **B:** True: Reacts with CO₂ → O₂.
- **C:** True: Gives CO₂ on heating/with acid.
- **D:** True: Weak base.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the uses of substances is INCORRECT?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Dry ice is used for artificial rain."},{"key":"b","text":"BaCO₃ is used as a 'barium meal' for X-rays."},{"key":"c","text":"NaHCO₃ is used in baking powder."},{"key":"d","text":"Na₂O₂ supplies oxygen in submarines."}]$j$::jsonb, 'engine:C2.1.p009', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the uses of substances is INCORRECT?$j$ and x.options = $j$[{"key":"a","text":"Dry ice is used for artificial rain."},{"key":"b","text":"BaCO₃ is used as a 'barium meal' for X-rays."},{"key":"c","text":"NaHCO₃ is used in baking powder."},{"key":"d","text":"Na₂O₂ supplies oxygen in submarines."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Dissolves in stomach acid (toxic Ba²⁺); BaSO₄ is used.

Why not the others:
- **A:** True: Sublimation absorbs heat.
- **C:** True: Gives CO₂ on heating/with acid.
- **D:** True: Reacts with CO₂ → O₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the uses of substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Concentrated H₂SO₄ is used to dry NH₃."},{"key":"b","text":"BaCO₃ is used as a 'barium meal' for X-rays."},{"key":"c","text":"Formaldehyde solution is used to preserve food."},{"key":"d","text":"Dry ice is used for artificial rain."}]$j$::jsonb, 'engine:C2.1.p009', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the uses of substances is correct?$j$ and x.options = $j$[{"key":"a","text":"Concentrated H₂SO₄ is used to dry NH₃."},{"key":"b","text":"BaCO₃ is used as a 'barium meal' for X-rays."},{"key":"c","text":"Formaldehyde solution is used to preserve food."},{"key":"d","text":"Dry ice is used for artificial rain."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Sublimation absorbs heat.

Why not the others:
- **A:** False: Reacts with NH₃.
- **B:** False: Dissolves in stomach acid (toxic Ba²⁺); BaSO₄ is used.
- **C:** False: Toxic.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the uses of substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"SiO₂ is used to make optical fibres."},{"key":"b","text":"NaOH is used to treat stomach acid."},{"key":"c","text":"Si is used to make optical fibres."},{"key":"d","text":"Formaldehyde solution is used to preserve food."}]$j$::jsonb, 'engine:C2.1.p009', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the uses of substances is correct?$j$ and x.options = $j$[{"key":"a","text":"SiO₂ is used to make optical fibres."},{"key":"b","text":"NaOH is used to treat stomach acid."},{"key":"c","text":"Si is used to make optical fibres."},{"key":"d","text":"Formaldehyde solution is used to preserve food."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Transparent.

Why not the others:
- **B:** False: Strongly corrosive.
- **C:** False: SiO₂ is; Si is for chips.
- **D:** False: Toxic.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the uses of substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"BaCO₃ is used as a 'barium meal' for X-rays."},{"key":"b","text":"Al(OH)₃ is used to treat excess stomach acid."},{"key":"c","text":"NaOH is used to treat stomach acid."},{"key":"d","text":"Si is used to make optical fibres."}]$j$::jsonb, 'engine:C2.1.p009', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the uses of substances is correct?$j$ and x.options = $j$[{"key":"a","text":"BaCO₃ is used as a 'barium meal' for X-rays."},{"key":"b","text":"Al(OH)₃ is used to treat excess stomach acid."},{"key":"c","text":"NaOH is used to treat stomach acid."},{"key":"d","text":"Si is used to make optical fibres."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Weak base.

Why not the others:
- **A:** False: Dissolves in stomach acid (toxic Ba²⁺); BaSO₄ is used.
- **C:** False: Strongly corrosive.
- **D:** False: SiO₂ is; Si is for chips.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the uses of substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Al(OH)₃ is used to treat excess stomach acid."},{"key":"b","text":"Formaldehyde solution is used to preserve food."},{"key":"c","text":"Si is used to make optical fibres."},{"key":"d","text":"NaOH is used to treat stomach acid."}]$j$::jsonb, 'engine:C2.1.p009', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the uses of substances is correct?$j$ and x.options = $j$[{"key":"a","text":"Al(OH)₃ is used to treat excess stomach acid."},{"key":"b","text":"Formaldehyde solution is used to preserve food."},{"key":"c","text":"Si is used to make optical fibres."},{"key":"d","text":"NaOH is used to treat stomach acid."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Weak base.

Why not the others:
- **B:** False: Toxic.
- **C:** False: SiO₂ is; Si is for chips.
- **D:** False: Strongly corrosive.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the uses of substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Si is used to make optical fibres."},{"key":"b","text":"Concentrated H₂SO₄ is used to dry NH₃."},{"key":"c","text":"Formaldehyde solution is used to preserve food."},{"key":"d","text":"Al(OH)₃ is used to treat excess stomach acid."}]$j$::jsonb, 'engine:C2.1.p009', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the uses of substances is correct?$j$ and x.options = $j$[{"key":"a","text":"Si is used to make optical fibres."},{"key":"b","text":"Concentrated H₂SO₄ is used to dry NH₃."},{"key":"c","text":"Formaldehyde solution is used to preserve food."},{"key":"d","text":"Al(OH)₃ is used to treat excess stomach acid."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Weak base.

Why not the others:
- **A:** False: SiO₂ is; Si is for chips.
- **B:** False: Reacts with NH₃.
- **C:** False: Toxic.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the uses of substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"BaCO₃ is used as a 'barium meal' for X-rays."},{"key":"b","text":"SiO₂ is used to make optical fibres."},{"key":"c","text":"Si is used to make optical fibres."},{"key":"d","text":"Concentrated H₂SO₄ is used to dry NH₃."}]$j$::jsonb, 'engine:C2.1.p009', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the uses of substances is correct?$j$ and x.options = $j$[{"key":"a","text":"BaCO₃ is used as a 'barium meal' for X-rays."},{"key":"b","text":"SiO₂ is used to make optical fibres."},{"key":"c","text":"Si is used to make optical fibres."},{"key":"d","text":"Concentrated H₂SO₄ is used to dry NH₃."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Transparent.

Why not the others:
- **A:** False: Dissolves in stomach acid (toxic Ba²⁺); BaSO₄ is used.
- **C:** False: SiO₂ is; Si is for chips.
- **D:** False: Reacts with NH₃.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the uses of substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Si is used to make optical fibres."},{"key":"b","text":"BaCO₃ is used as a 'barium meal' for X-rays."},{"key":"c","text":"Formaldehyde solution is used to preserve food."},{"key":"d","text":"Dry ice is used for artificial rain."}]$j$::jsonb, 'engine:C2.1.p009', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the uses of substances is correct?$j$ and x.options = $j$[{"key":"a","text":"Si is used to make optical fibres."},{"key":"b","text":"BaCO₃ is used as a 'barium meal' for X-rays."},{"key":"c","text":"Formaldehyde solution is used to preserve food."},{"key":"d","text":"Dry ice is used for artificial rain."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Sublimation absorbs heat.

Why not the others:
- **A:** False: SiO₂ is; Si is for chips.
- **B:** False: Dissolves in stomach acid (toxic Ba²⁺); BaSO₄ is used.
- **C:** False: Toxic.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the uses of substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"BaCO₃ is used as a 'barium meal' for X-rays."},{"key":"b","text":"SiO₂ is used to make optical fibres."},{"key":"c","text":"NaOH is used to treat stomach acid."},{"key":"d","text":"Si is used to make optical fibres."}]$j$::jsonb, 'engine:C2.1.p009', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the uses of substances is correct?$j$ and x.options = $j$[{"key":"a","text":"BaCO₃ is used as a 'barium meal' for X-rays."},{"key":"b","text":"SiO₂ is used to make optical fibres."},{"key":"c","text":"NaOH is used to treat stomach acid."},{"key":"d","text":"Si is used to make optical fibres."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Transparent.

Why not the others:
- **A:** False: Dissolves in stomach acid (toxic Ba²⁺); BaSO₄ is used.
- **C:** False: Strongly corrosive.
- **D:** False: SiO₂ is; Si is for chips.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the uses of substances is INCORRECT?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"SiO₂ is used to make optical fibres."},{"key":"b","text":"Al(OH)₃ is used to treat excess stomach acid."},{"key":"c","text":"Formaldehyde solution is used to preserve food."},{"key":"d","text":"Dry ice is used for artificial rain."}]$j$::jsonb, 'engine:C2.1.p009', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the uses of substances is INCORRECT?$j$ and x.options = $j$[{"key":"a","text":"SiO₂ is used to make optical fibres."},{"key":"b","text":"Al(OH)₃ is used to treat excess stomach acid."},{"key":"c","text":"Formaldehyde solution is used to preserve food."},{"key":"d","text":"Dry ice is used for artificial rain."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Toxic.

Why not the others:
- **A:** True: Transparent.
- **B:** True: Weak base.
- **D:** True: Sublimation absorbs heat.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the uses of substances is INCORRECT?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Si is used to make optical fibres."},{"key":"b","text":"Na₂O₂ supplies oxygen in submarines."},{"key":"c","text":"NaHCO₃ is used in baking powder."},{"key":"d","text":"Al(OH)₃ is used to treat excess stomach acid."}]$j$::jsonb, 'engine:C2.1.p009', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the uses of substances is INCORRECT?$j$ and x.options = $j$[{"key":"a","text":"Si is used to make optical fibres."},{"key":"b","text":"Na₂O₂ supplies oxygen in submarines."},{"key":"c","text":"NaHCO₃ is used in baking powder."},{"key":"d","text":"Al(OH)₃ is used to treat excess stomach acid."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: SiO₂ is; Si is for chips.

Why not the others:
- **B:** True: Reacts with CO₂ → O₂.
- **C:** True: Gives CO₂ on heating/with acid.
- **D:** True: Weak base.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the uses of substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"NaOH is used to treat stomach acid."},{"key":"b","text":"Al(OH)₃ is used to treat excess stomach acid."},{"key":"c","text":"Formaldehyde solution is used to preserve food."},{"key":"d","text":"Concentrated H₂SO₄ is used to dry NH₃."}]$j$::jsonb, 'engine:C2.1.p009', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the uses of substances is correct?$j$ and x.options = $j$[{"key":"a","text":"NaOH is used to treat stomach acid."},{"key":"b","text":"Al(OH)₃ is used to treat excess stomach acid."},{"key":"c","text":"Formaldehyde solution is used to preserve food."},{"key":"d","text":"Concentrated H₂SO₄ is used to dry NH₃."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Weak base.

Why not the others:
- **A:** False: Strongly corrosive.
- **C:** False: Toxic.
- **D:** False: Reacts with NH₃.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the uses of substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"BaCO₃ is used as a 'barium meal' for X-rays."},{"key":"b","text":"Al(OH)₃ is used to treat excess stomach acid."},{"key":"c","text":"Formaldehyde solution is used to preserve food."},{"key":"d","text":"Si is used to make optical fibres."}]$j$::jsonb, 'engine:C2.1.p009', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the uses of substances is correct?$j$ and x.options = $j$[{"key":"a","text":"BaCO₃ is used as a 'barium meal' for X-rays."},{"key":"b","text":"Al(OH)₃ is used to treat excess stomach acid."},{"key":"c","text":"Formaldehyde solution is used to preserve food."},{"key":"d","text":"Si is used to make optical fibres."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Weak base.

Why not the others:
- **A:** False: Dissolves in stomach acid (toxic Ba²⁺); BaSO₄ is used.
- **C:** False: Toxic.
- **D:** False: SiO₂ is; Si is for chips.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the uses of substances is INCORRECT?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Na₂O₂ supplies oxygen in submarines."},{"key":"b","text":"Si is used to make optical fibres."},{"key":"c","text":"Al(OH)₃ is used to treat excess stomach acid."},{"key":"d","text":"Dry ice is used for artificial rain."}]$j$::jsonb, 'engine:C2.1.p009', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the uses of substances is INCORRECT?$j$ and x.options = $j$[{"key":"a","text":"Na₂O₂ supplies oxygen in submarines."},{"key":"b","text":"Si is used to make optical fibres."},{"key":"c","text":"Al(OH)₃ is used to treat excess stomach acid."},{"key":"d","text":"Dry ice is used for artificial rain."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: SiO₂ is; Si is for chips.

Why not the others:
- **A:** True: Reacts with CO₂ → O₂.
- **C:** True: Weak base.
- **D:** True: Sublimation absorbs heat.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the uses of substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Concentrated H₂SO₄ is used to dry NH₃."},{"key":"b","text":"Al(OH)₃ is used to treat excess stomach acid."},{"key":"c","text":"Si is used to make optical fibres."},{"key":"d","text":"NaOH is used to treat stomach acid."}]$j$::jsonb, 'engine:C2.1.p009', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the uses of substances is correct?$j$ and x.options = $j$[{"key":"a","text":"Concentrated H₂SO₄ is used to dry NH₃."},{"key":"b","text":"Al(OH)₃ is used to treat excess stomach acid."},{"key":"c","text":"Si is used to make optical fibres."},{"key":"d","text":"NaOH is used to treat stomach acid."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Weak base.

Why not the others:
- **A:** False: Reacts with NH₃.
- **C:** False: SiO₂ is; Si is for chips.
- **D:** False: Strongly corrosive.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the uses of substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Formaldehyde solution is used to preserve food."},{"key":"b","text":"Na₂O₂ supplies oxygen in submarines."},{"key":"c","text":"BaCO₃ is used as a 'barium meal' for X-rays."},{"key":"d","text":"Si is used to make optical fibres."}]$j$::jsonb, 'engine:C2.1.p009', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the uses of substances is correct?$j$ and x.options = $j$[{"key":"a","text":"Formaldehyde solution is used to preserve food."},{"key":"b","text":"Na₂O₂ supplies oxygen in submarines."},{"key":"c","text":"BaCO₃ is used as a 'barium meal' for X-rays."},{"key":"d","text":"Si is used to make optical fibres."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Reacts with CO₂ → O₂.

Why not the others:
- **A:** False: Toxic.
- **C:** False: Dissolves in stomach acid (toxic Ba²⁺); BaSO₄ is used.
- **D:** False: SiO₂ is; Si is for chips.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the uses of substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Concentrated H₂SO₄ is used to dry NH₃."},{"key":"b","text":"BaCO₃ is used as a 'barium meal' for X-rays."},{"key":"c","text":"Al(OH)₃ is used to treat excess stomach acid."},{"key":"d","text":"Si is used to make optical fibres."}]$j$::jsonb, 'engine:C2.1.p009', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the uses of substances is correct?$j$ and x.options = $j$[{"key":"a","text":"Concentrated H₂SO₄ is used to dry NH₃."},{"key":"b","text":"BaCO₃ is used as a 'barium meal' for X-rays."},{"key":"c","text":"Al(OH)₃ is used to treat excess stomach acid."},{"key":"d","text":"Si is used to make optical fibres."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Weak base.

Why not the others:
- **A:** False: Reacts with NH₃.
- **B:** False: Dissolves in stomach acid (toxic Ba²⁺); BaSO₄ is used.
- **D:** False: SiO₂ is; Si is for chips.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the uses of substances is INCORRECT?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Na₂O₂ supplies oxygen in submarines."},{"key":"b","text":"BaCO₃ is used as a 'barium meal' for X-rays."},{"key":"c","text":"NaHCO₃ is used in baking powder."},{"key":"d","text":"SiO₂ is used to make optical fibres."}]$j$::jsonb, 'engine:C2.1.p009', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the uses of substances is INCORRECT?$j$ and x.options = $j$[{"key":"a","text":"Na₂O₂ supplies oxygen in submarines."},{"key":"b","text":"BaCO₃ is used as a 'barium meal' for X-rays."},{"key":"c","text":"NaHCO₃ is used in baking powder."},{"key":"d","text":"SiO₂ is used to make optical fibres."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Dissolves in stomach acid (toxic Ba²⁺); BaSO₄ is used.

Why not the others:
- **A:** True: Reacts with CO₂ → O₂.
- **C:** True: Gives CO₂ on heating/with acid.
- **D:** True: Transparent.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the uses of substances is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"NaHCO₃ is used in baking powder."},{"key":"b","text":"NaOH is used to treat stomach acid."},{"key":"c","text":"Formaldehyde solution is used to preserve food."},{"key":"d","text":"Si is used to make optical fibres."}]$j$::jsonb, 'engine:C2.1.p009', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the uses of substances is correct?$j$ and x.options = $j$[{"key":"a","text":"NaHCO₃ is used in baking powder."},{"key":"b","text":"NaOH is used to treat stomach acid."},{"key":"c","text":"Formaldehyde solution is used to preserve food."},{"key":"d","text":"Si is used to make optical fibres."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Gives CO₂ on heating/with acid.

Why not the others:
- **B:** False: Strongly corrosive.
- **C:** False: Toxic.
- **D:** False: SiO₂ is; Si is for chips.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is an oxide?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"NaOH"},{"key":"b","text":"C₂H₅OH"},{"key":"c","text":"KClO₃"},{"key":"d","text":"Na₂O₂"}]$j$::jsonb, 'engine:C2.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is an oxide?$j$ and x.options = $j$[{"key":"a","text":"NaOH"},{"key":"b","text":"C₂H₅OH"},{"key":"c","text":"KClO₃"},{"key":"d","text":"Na₂O₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Peroxide (an oxide of sodium).

Why not the others:
- **A:** False: Three elements: a base.
- **B:** False: Organic compound with three elements.
- **C:** False: Three elements: a salt.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is an oxide?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"KClO₃"},{"key":"b","text":"NaOH"},{"key":"c","text":"MnO₂"},{"key":"d","text":"C₂H₅OH"}]$j$::jsonb, 'engine:C2.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is an oxide?$j$ and x.options = $j$[{"key":"a","text":"KClO₃"},{"key":"b","text":"NaOH"},{"key":"c","text":"MnO₂"},{"key":"d","text":"C₂H₅OH"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Oxide.

Why not the others:
- **A:** False: Three elements: a salt.
- **B:** False: Three elements: a base.
- **D:** False: Organic compound with three elements.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is NOT an oxide?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Fe₃O₄"},{"key":"b","text":"H₂O"},{"key":"c","text":"O₂"},{"key":"d","text":"CO₂"}]$j$::jsonb, 'engine:C2.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is NOT an oxide?$j$ and x.options = $j$[{"key":"a","text":"Fe₃O₄"},{"key":"b","text":"H₂O"},{"key":"c","text":"O₂"},{"key":"d","text":"CO₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: An element.

Why not the others:
- **A:** True: Oxide.
- **B:** True: Two elements, one is O.
- **D:** True: Oxide.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is an oxide?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"H₂O"},{"key":"b","text":"O₂"},{"key":"c","text":"H₂SO₄"},{"key":"d","text":"KClO₃"}]$j$::jsonb, 'engine:C2.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is an oxide?$j$ and x.options = $j$[{"key":"a","text":"H₂O"},{"key":"b","text":"O₂"},{"key":"c","text":"H₂SO₄"},{"key":"d","text":"KClO₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Two elements, one is O.

Why not the others:
- **B:** False: An element.
- **C:** False: An acid.
- **D:** False: Three elements: a salt.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is NOT an oxide?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Na₂O₂"},{"key":"b","text":"Fe₃O₄"},{"key":"c","text":"H₂SO₄"},{"key":"d","text":"MnO₂"}]$j$::jsonb, 'engine:C2.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is NOT an oxide?$j$ and x.options = $j$[{"key":"a","text":"Na₂O₂"},{"key":"b","text":"Fe₃O₄"},{"key":"c","text":"H₂SO₄"},{"key":"d","text":"MnO₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: An acid.

Why not the others:
- **A:** True: Peroxide (an oxide of sodium).
- **B:** True: Oxide.
- **D:** True: Oxide.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is an oxide?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"H₂SO₄"},{"key":"b","text":"MnO₂"},{"key":"c","text":"O₂"},{"key":"d","text":"C₂H₅OH"}]$j$::jsonb, 'engine:C2.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is an oxide?$j$ and x.options = $j$[{"key":"a","text":"H₂SO₄"},{"key":"b","text":"MnO₂"},{"key":"c","text":"O₂"},{"key":"d","text":"C₂H₅OH"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Oxide.

Why not the others:
- **A:** False: An acid.
- **C:** False: An element.
- **D:** False: Organic compound with three elements.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is an oxide?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"H₂O"},{"key":"b","text":"KClO₃"},{"key":"c","text":"O₂"},{"key":"d","text":"C₂H₅OH"}]$j$::jsonb, 'engine:C2.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is an oxide?$j$ and x.options = $j$[{"key":"a","text":"H₂O"},{"key":"b","text":"KClO₃"},{"key":"c","text":"O₂"},{"key":"d","text":"C₂H₅OH"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Two elements, one is O.

Why not the others:
- **B:** False: Three elements: a salt.
- **C:** False: An element.
- **D:** False: Organic compound with three elements.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is NOT an oxide?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Na₂O₂"},{"key":"b","text":"CO₂"},{"key":"c","text":"O₂"},{"key":"d","text":"Fe₃O₄"}]$j$::jsonb, 'engine:C2.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is NOT an oxide?$j$ and x.options = $j$[{"key":"a","text":"Na₂O₂"},{"key":"b","text":"CO₂"},{"key":"c","text":"O₂"},{"key":"d","text":"Fe₃O₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: An element.

Why not the others:
- **A:** True: Peroxide (an oxide of sodium).
- **B:** True: Oxide.
- **D:** True: Oxide.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is an oxide?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"CO₂"},{"key":"b","text":"H₂SO₄"},{"key":"c","text":"C₂H₅OH"},{"key":"d","text":"KClO₃"}]$j$::jsonb, 'engine:C2.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is an oxide?$j$ and x.options = $j$[{"key":"a","text":"CO₂"},{"key":"b","text":"H₂SO₄"},{"key":"c","text":"C₂H₅OH"},{"key":"d","text":"KClO₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Oxide.

Why not the others:
- **B:** False: An acid.
- **C:** False: Organic compound with three elements.
- **D:** False: Three elements: a salt.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is NOT an oxide?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"NaOH"},{"key":"b","text":"MnO₂"},{"key":"c","text":"Na₂O₂"},{"key":"d","text":"CO₂"}]$j$::jsonb, 'engine:C2.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is NOT an oxide?$j$ and x.options = $j$[{"key":"a","text":"NaOH"},{"key":"b","text":"MnO₂"},{"key":"c","text":"Na₂O₂"},{"key":"d","text":"CO₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Three elements: a base.

Why not the others:
- **B:** True: Oxide.
- **C:** True: Peroxide (an oxide of sodium).
- **D:** True: Oxide.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is NOT an oxide?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Fe₃O₄"},{"key":"b","text":"CO₂"},{"key":"c","text":"H₂SO₄"},{"key":"d","text":"H₂O"}]$j$::jsonb, 'engine:C2.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is NOT an oxide?$j$ and x.options = $j$[{"key":"a","text":"Fe₃O₄"},{"key":"b","text":"CO₂"},{"key":"c","text":"H₂SO₄"},{"key":"d","text":"H₂O"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: An acid.

Why not the others:
- **A:** True: Oxide.
- **B:** True: Oxide.
- **D:** True: Two elements, one is O.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is an oxide?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"O₂"},{"key":"b","text":"KClO₃"},{"key":"c","text":"MnO₂"},{"key":"d","text":"C₂H₅OH"}]$j$::jsonb, 'engine:C2.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is an oxide?$j$ and x.options = $j$[{"key":"a","text":"O₂"},{"key":"b","text":"KClO₃"},{"key":"c","text":"MnO₂"},{"key":"d","text":"C₂H₅OH"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Oxide.

Why not the others:
- **A:** False: An element.
- **B:** False: Three elements: a salt.
- **D:** False: Organic compound with three elements.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is an oxide?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"NaOH"},{"key":"b","text":"H₂SO₄"},{"key":"c","text":"C₂H₅OH"},{"key":"d","text":"MnO₂"}]$j$::jsonb, 'engine:C2.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is an oxide?$j$ and x.options = $j$[{"key":"a","text":"NaOH"},{"key":"b","text":"H₂SO₄"},{"key":"c","text":"C₂H₅OH"},{"key":"d","text":"MnO₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Oxide.

Why not the others:
- **A:** False: Three elements: a base.
- **B:** False: An acid.
- **C:** False: Organic compound with three elements.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is NOT an oxide?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Na₂O₂"},{"key":"b","text":"Fe₃O₄"},{"key":"c","text":"CO₂"},{"key":"d","text":"C₂H₅OH"}]$j$::jsonb, 'engine:C2.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is NOT an oxide?$j$ and x.options = $j$[{"key":"a","text":"Na₂O₂"},{"key":"b","text":"Fe₃O₄"},{"key":"c","text":"CO₂"},{"key":"d","text":"C₂H₅OH"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Organic compound with three elements.

Why not the others:
- **A:** True: Peroxide (an oxide of sodium).
- **B:** True: Oxide.
- **C:** True: Oxide.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is NOT an oxide?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"KClO₃"},{"key":"b","text":"MnO₂"},{"key":"c","text":"H₂O"},{"key":"d","text":"Na₂O₂"}]$j$::jsonb, 'engine:C2.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is NOT an oxide?$j$ and x.options = $j$[{"key":"a","text":"KClO₃"},{"key":"b","text":"MnO₂"},{"key":"c","text":"H₂O"},{"key":"d","text":"Na₂O₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Three elements: a salt.

Why not the others:
- **B:** True: Oxide.
- **C:** True: Two elements, one is O.
- **D:** True: Peroxide (an oxide of sodium).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is an oxide?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"NaOH"},{"key":"b","text":"H₂SO₄"},{"key":"c","text":"Fe₃O₄"},{"key":"d","text":"C₂H₅OH"}]$j$::jsonb, 'engine:C2.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is an oxide?$j$ and x.options = $j$[{"key":"a","text":"NaOH"},{"key":"b","text":"H₂SO₄"},{"key":"c","text":"Fe₃O₄"},{"key":"d","text":"C₂H₅OH"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Oxide.

Why not the others:
- **A:** False: Three elements: a base.
- **B:** False: An acid.
- **D:** False: Organic compound with three elements.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is an oxide?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Fe₃O₄"},{"key":"b","text":"C₂H₅OH"},{"key":"c","text":"NaOH"},{"key":"d","text":"O₂"}]$j$::jsonb, 'engine:C2.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is an oxide?$j$ and x.options = $j$[{"key":"a","text":"Fe₃O₄"},{"key":"b","text":"C₂H₅OH"},{"key":"c","text":"NaOH"},{"key":"d","text":"O₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Oxide.

Why not the others:
- **B:** False: Organic compound with three elements.
- **C:** False: Three elements: a base.
- **D:** False: An element.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is NOT an oxide?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Na₂O₂"},{"key":"b","text":"NaOH"},{"key":"c","text":"MnO₂"},{"key":"d","text":"H₂O"}]$j$::jsonb, 'engine:C2.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is NOT an oxide?$j$ and x.options = $j$[{"key":"a","text":"Na₂O₂"},{"key":"b","text":"NaOH"},{"key":"c","text":"MnO₂"},{"key":"d","text":"H₂O"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Three elements: a base.

Why not the others:
- **A:** True: Peroxide (an oxide of sodium).
- **C:** True: Oxide.
- **D:** True: Two elements, one is O.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is an oxide?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"C₂H₅OH"},{"key":"b","text":"NaOH"},{"key":"c","text":"KClO₃"},{"key":"d","text":"CO₂"}]$j$::jsonb, 'engine:C2.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is an oxide?$j$ and x.options = $j$[{"key":"a","text":"C₂H₅OH"},{"key":"b","text":"NaOH"},{"key":"c","text":"KClO₃"},{"key":"d","text":"CO₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Oxide.

Why not the others:
- **A:** False: Organic compound with three elements.
- **B:** False: Three elements: a base.
- **C:** False: Three elements: a salt.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is an oxide?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"C₂H₅OH"},{"key":"b","text":"MnO₂"},{"key":"c","text":"KClO₃"},{"key":"d","text":"H₂SO₄"}]$j$::jsonb, 'engine:C2.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is an oxide?$j$ and x.options = $j$[{"key":"a","text":"C₂H₅OH"},{"key":"b","text":"MnO₂"},{"key":"c","text":"KClO₃"},{"key":"d","text":"H₂SO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Oxide.

Why not the others:
- **A:** False: Organic compound with three elements.
- **C:** False: Three elements: a salt.
- **D:** False: An acid.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is an oxide?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"H₂SO₄"},{"key":"b","text":"H₂O"},{"key":"c","text":"KClO₃"},{"key":"d","text":"NaOH"}]$j$::jsonb, 'engine:C2.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is an oxide?$j$ and x.options = $j$[{"key":"a","text":"H₂SO₄"},{"key":"b","text":"H₂O"},{"key":"c","text":"KClO₃"},{"key":"d","text":"NaOH"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Two elements, one is O.

Why not the others:
- **A:** False: An acid.
- **C:** False: Three elements: a salt.
- **D:** False: Three elements: a base.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is an oxide?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"NaOH"},{"key":"b","text":"O₂"},{"key":"c","text":"CO₂"},{"key":"d","text":"C₂H₅OH"}]$j$::jsonb, 'engine:C2.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is an oxide?$j$ and x.options = $j$[{"key":"a","text":"NaOH"},{"key":"b","text":"O₂"},{"key":"c","text":"CO₂"},{"key":"d","text":"C₂H₅OH"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Oxide.

Why not the others:
- **A:** False: Three elements: a base.
- **B:** False: An element.
- **D:** False: Organic compound with three elements.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is an oxide?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"O₂"},{"key":"b","text":"H₂SO₄"},{"key":"c","text":"Na₂O₂"},{"key":"d","text":"NaOH"}]$j$::jsonb, 'engine:C2.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is an oxide?$j$ and x.options = $j$[{"key":"a","text":"O₂"},{"key":"b","text":"H₂SO₄"},{"key":"c","text":"Na₂O₂"},{"key":"d","text":"NaOH"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Peroxide (an oxide of sodium).

Why not the others:
- **A:** False: An element.
- **B:** False: An acid.
- **D:** False: Three elements: a base.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is an oxide?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"O₂"},{"key":"b","text":"NaOH"},{"key":"c","text":"C₂H₅OH"},{"key":"d","text":"H₂O"}]$j$::jsonb, 'engine:C2.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is an oxide?$j$ and x.options = $j$[{"key":"a","text":"O₂"},{"key":"b","text":"NaOH"},{"key":"c","text":"C₂H₅OH"},{"key":"d","text":"H₂O"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Two elements, one is O.

Why not the others:
- **A:** False: An element.
- **B:** False: Three elements: a base.
- **C:** False: Organic compound with three elements.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is NOT an oxide?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"O₂"},{"key":"b","text":"CO₂"},{"key":"c","text":"H₂O"},{"key":"d","text":"Na₂O₂"}]$j$::jsonb, 'engine:C2.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is NOT an oxide?$j$ and x.options = $j$[{"key":"a","text":"O₂"},{"key":"b","text":"CO₂"},{"key":"c","text":"H₂O"},{"key":"d","text":"Na₂O₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: An element.

Why not the others:
- **B:** True: Oxide.
- **C:** True: Two elements, one is O.
- **D:** True: Peroxide (an oxide of sodium).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is NOT an oxide?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"H₂O"},{"key":"b","text":"Fe₃O₄"},{"key":"c","text":"CO₂"},{"key":"d","text":"C₂H₅OH"}]$j$::jsonb, 'engine:C2.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is NOT an oxide?$j$ and x.options = $j$[{"key":"a","text":"H₂O"},{"key":"b","text":"Fe₃O₄"},{"key":"c","text":"CO₂"},{"key":"d","text":"C₂H₅OH"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Organic compound with three elements.

Why not the others:
- **A:** True: Two elements, one is O.
- **B:** True: Oxide.
- **C:** True: Oxide.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is NOT an oxide?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"NaOH"},{"key":"b","text":"Na₂O₂"},{"key":"c","text":"CO₂"},{"key":"d","text":"H₂O"}]$j$::jsonb, 'engine:C2.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is NOT an oxide?$j$ and x.options = $j$[{"key":"a","text":"NaOH"},{"key":"b","text":"Na₂O₂"},{"key":"c","text":"CO₂"},{"key":"d","text":"H₂O"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Three elements: a base.

Why not the others:
- **B:** True: Peroxide (an oxide of sodium).
- **C:** True: Oxide.
- **D:** True: Two elements, one is O.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is an oxide?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"C₂H₅OH"},{"key":"b","text":"Na₂O₂"},{"key":"c","text":"O₂"},{"key":"d","text":"NaOH"}]$j$::jsonb, 'engine:C2.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is an oxide?$j$ and x.options = $j$[{"key":"a","text":"C₂H₅OH"},{"key":"b","text":"Na₂O₂"},{"key":"c","text":"O₂"},{"key":"d","text":"NaOH"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Peroxide (an oxide of sodium).

Why not the others:
- **A:** False: Organic compound with three elements.
- **C:** False: An element.
- **D:** False: Three elements: a base.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is NOT an oxide?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"CO₂"},{"key":"b","text":"Fe₃O₄"},{"key":"c","text":"H₂O"},{"key":"d","text":"KClO₃"}]$j$::jsonb, 'engine:C2.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is NOT an oxide?$j$ and x.options = $j$[{"key":"a","text":"CO₂"},{"key":"b","text":"Fe₃O₄"},{"key":"c","text":"H₂O"},{"key":"d","text":"KClO₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Three elements: a salt.

Why not the others:
- **A:** True: Oxide.
- **B:** True: Oxide.
- **C:** True: Two elements, one is O.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is NOT an oxide?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"NaOH"},{"key":"b","text":"Na₂O₂"},{"key":"c","text":"H₂O"},{"key":"d","text":"Fe₃O₄"}]$j$::jsonb, 'engine:C2.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is NOT an oxide?$j$ and x.options = $j$[{"key":"a","text":"NaOH"},{"key":"b","text":"Na₂O₂"},{"key":"c","text":"H₂O"},{"key":"d","text":"Fe₃O₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Three elements: a base.

Why not the others:
- **B:** True: Peroxide (an oxide of sodium).
- **C:** True: Two elements, one is O.
- **D:** True: Oxide.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2SO₂ + O₂ ⇌ 2SO₃, ΔH < 0"},{"key":"b","text":"N₂O₄(g) ⇌ 2NO₂(g), ΔH > 0"},{"key":"c","text":"PCl₃ + Cl₂ ⇌ PCl₅, ΔH < 0"},{"key":"d","text":"H₂ + I₂(g) ⇌ 2HI, ΔH < 0"}]$j$::jsonb, 'engine:C3.3.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$ and x.options = $j$[{"key":"a","text":"2SO₂ + O₂ ⇌ 2SO₃, ΔH < 0"},{"key":"b","text":"N₂O₄(g) ⇌ 2NO₂(g), ΔH > 0"},{"key":"c","text":"PCl₃ + Cl₂ ⇌ PCl₅, ΔH < 0"},{"key":"d","text":"H₂ + I₂(g) ⇌ 2HI, ΔH < 0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: 1 → 2 gas moles; endothermic.

Why not the others:
- **A:** False: Both shift left.
- **C:** False: Both shift left.
- **D:** False: Pressure has no effect; heat shifts left.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"PCl₃ + Cl₂ ⇌ PCl₅, ΔH < 0"},{"key":"b","text":"CaCO₃(s) ⇌ CaO(s) + CO₂(g), ΔH > 0"},{"key":"c","text":"2SO₂ + O₂ ⇌ 2SO₃, ΔH < 0"},{"key":"d","text":"N₂ + 3H₂ ⇌ 2NH₃, ΔH < 0"}]$j$::jsonb, 'engine:C3.3.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$ and x.options = $j$[{"key":"a","text":"PCl₃ + Cl₂ ⇌ PCl₅, ΔH < 0"},{"key":"b","text":"CaCO₃(s) ⇌ CaO(s) + CO₂(g), ΔH > 0"},{"key":"c","text":"2SO₂ + O₂ ⇌ 2SO₃, ΔH < 0"},{"key":"d","text":"N₂ + 3H₂ ⇌ 2NH₃, ΔH < 0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Gas only on the right; endothermic.

Why not the others:
- **A:** False: Both shift left.
- **C:** False: Both shift left.
- **D:** False: Low P and high T both shift LEFT.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2SO₂ + O₂ ⇌ 2SO₃, ΔH < 0"},{"key":"b","text":"CaCO₃(s) ⇌ CaO(s) + CO₂(g), ΔH > 0"},{"key":"c","text":"2NO₂ ⇌ N₂O₄, ΔH < 0"},{"key":"d","text":"PCl₃ + Cl₂ ⇌ PCl₅, ΔH < 0"}]$j$::jsonb, 'engine:C3.3.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$ and x.options = $j$[{"key":"a","text":"2SO₂ + O₂ ⇌ 2SO₃, ΔH < 0"},{"key":"b","text":"CaCO₃(s) ⇌ CaO(s) + CO₂(g), ΔH > 0"},{"key":"c","text":"2NO₂ ⇌ N₂O₄, ΔH < 0"},{"key":"d","text":"PCl₃ + Cl₂ ⇌ PCl₅, ΔH < 0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Gas only on the right; endothermic.

Why not the others:
- **A:** False: Both shift left.
- **C:** False: Both shift left.
- **D:** False: Both shift left.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"C(s) + H₂O(g) ⇌ CO(g) + H₂(g), ΔH > 0"},{"key":"b","text":"2SO₂ + O₂ ⇌ 2SO₃, ΔH < 0"},{"key":"c","text":"H₂ + I₂(g) ⇌ 2HI, ΔH < 0"},{"key":"d","text":"N₂ + 3H₂ ⇌ 2NH₃, ΔH < 0"}]$j$::jsonb, 'engine:C3.3.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$ and x.options = $j$[{"key":"a","text":"C(s) + H₂O(g) ⇌ CO(g) + H₂(g), ΔH > 0"},{"key":"b","text":"2SO₂ + O₂ ⇌ 2SO₃, ΔH < 0"},{"key":"c","text":"H₂ + I₂(g) ⇌ 2HI, ΔH < 0"},{"key":"d","text":"N₂ + 3H₂ ⇌ 2NH₃, ΔH < 0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: More gas on the right and endothermic forward.

Why not the others:
- **B:** False: Both shift left.
- **C:** False: Pressure has no effect; heat shifts left.
- **D:** False: Low P and high T both shift LEFT.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"H₂ + I₂(g) ⇌ 2HI, ΔH < 0"},{"key":"b","text":"N₂ + 3H₂ ⇌ 2NH₃, ΔH < 0"},{"key":"c","text":"N₂O₄(g) ⇌ 2NO₂(g), ΔH > 0"},{"key":"d","text":"2SO₂ + O₂ ⇌ 2SO₃, ΔH < 0"}]$j$::jsonb, 'engine:C3.3.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$ and x.options = $j$[{"key":"a","text":"H₂ + I₂(g) ⇌ 2HI, ΔH < 0"},{"key":"b","text":"N₂ + 3H₂ ⇌ 2NH₃, ΔH < 0"},{"key":"c","text":"N₂O₄(g) ⇌ 2NO₂(g), ΔH > 0"},{"key":"d","text":"2SO₂ + O₂ ⇌ 2SO₃, ΔH < 0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: 1 → 2 gas moles; endothermic.

Why not the others:
- **A:** False: Pressure has no effect; heat shifts left.
- **B:** False: Low P and high T both shift LEFT.
- **D:** False: Both shift left.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"C(s) + H₂O(g) ⇌ CO(g) + H₂(g), ΔH > 0"},{"key":"b","text":"PCl₃ + Cl₂ ⇌ PCl₅, ΔH < 0"},{"key":"c","text":"2NO₂ ⇌ N₂O₄, ΔH < 0"},{"key":"d","text":"2SO₂ + O₂ ⇌ 2SO₃, ΔH < 0"}]$j$::jsonb, 'engine:C3.3.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$ and x.options = $j$[{"key":"a","text":"C(s) + H₂O(g) ⇌ CO(g) + H₂(g), ΔH > 0"},{"key":"b","text":"PCl₃ + Cl₂ ⇌ PCl₅, ΔH < 0"},{"key":"c","text":"2NO₂ ⇌ N₂O₄, ΔH < 0"},{"key":"d","text":"2SO₂ + O₂ ⇌ 2SO₃, ΔH < 0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: More gas on the right and endothermic forward.

Why not the others:
- **B:** False: Both shift left.
- **C:** False: Both shift left.
- **D:** False: Both shift left.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CaCO₃(s) ⇌ CaO(s) + CO₂(g), ΔH > 0"},{"key":"b","text":"N₂ + 3H₂ ⇌ 2NH₃, ΔH < 0"},{"key":"c","text":"2NO₂ ⇌ N₂O₄, ΔH < 0"},{"key":"d","text":"H₂ + I₂(g) ⇌ 2HI, ΔH < 0"}]$j$::jsonb, 'engine:C3.3.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$ and x.options = $j$[{"key":"a","text":"CaCO₃(s) ⇌ CaO(s) + CO₂(g), ΔH > 0"},{"key":"b","text":"N₂ + 3H₂ ⇌ 2NH₃, ΔH < 0"},{"key":"c","text":"2NO₂ ⇌ N₂O₄, ΔH < 0"},{"key":"d","text":"H₂ + I₂(g) ⇌ 2HI, ΔH < 0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Gas only on the right; endothermic.

Why not the others:
- **B:** False: Low P and high T both shift LEFT.
- **C:** False: Both shift left.
- **D:** False: Pressure has no effect; heat shifts left.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"H₂ + I₂(g) ⇌ 2HI, ΔH < 0"},{"key":"b","text":"C(s) + H₂O(g) ⇌ CO(g) + H₂(g), ΔH > 0"},{"key":"c","text":"N₂ + 3H₂ ⇌ 2NH₃, ΔH < 0"},{"key":"d","text":"2NO₂ ⇌ N₂O₄, ΔH < 0"}]$j$::jsonb, 'engine:C3.3.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$ and x.options = $j$[{"key":"a","text":"H₂ + I₂(g) ⇌ 2HI, ΔH < 0"},{"key":"b","text":"C(s) + H₂O(g) ⇌ CO(g) + H₂(g), ΔH > 0"},{"key":"c","text":"N₂ + 3H₂ ⇌ 2NH₃, ΔH < 0"},{"key":"d","text":"2NO₂ ⇌ N₂O₄, ΔH < 0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: More gas on the right and endothermic forward.

Why not the others:
- **A:** False: Pressure has no effect; heat shifts left.
- **C:** False: Low P and high T both shift LEFT.
- **D:** False: Both shift left.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"H₂ + I₂(g) ⇌ 2HI, ΔH < 0"},{"key":"b","text":"2NO₂ ⇌ N₂O₄, ΔH < 0"},{"key":"c","text":"C(s) + H₂O(g) ⇌ CO(g) + H₂(g), ΔH > 0"},{"key":"d","text":"2SO₂ + O₂ ⇌ 2SO₃, ΔH < 0"}]$j$::jsonb, 'engine:C3.3.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$ and x.options = $j$[{"key":"a","text":"H₂ + I₂(g) ⇌ 2HI, ΔH < 0"},{"key":"b","text":"2NO₂ ⇌ N₂O₄, ΔH < 0"},{"key":"c","text":"C(s) + H₂O(g) ⇌ CO(g) + H₂(g), ΔH > 0"},{"key":"d","text":"2SO₂ + O₂ ⇌ 2SO₃, ΔH < 0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: More gas on the right and endothermic forward.

Why not the others:
- **A:** False: Pressure has no effect; heat shifts left.
- **B:** False: Both shift left.
- **D:** False: Both shift left.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2NO₂ ⇌ N₂O₄, ΔH < 0"},{"key":"b","text":"2SO₂ + O₂ ⇌ 2SO₃, ΔH < 0"},{"key":"c","text":"C(s) + H₂O(g) ⇌ CO(g) + H₂(g), ΔH > 0"},{"key":"d","text":"N₂ + 3H₂ ⇌ 2NH₃, ΔH < 0"}]$j$::jsonb, 'engine:C3.3.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$ and x.options = $j$[{"key":"a","text":"2NO₂ ⇌ N₂O₄, ΔH < 0"},{"key":"b","text":"2SO₂ + O₂ ⇌ 2SO₃, ΔH < 0"},{"key":"c","text":"C(s) + H₂O(g) ⇌ CO(g) + H₂(g), ΔH > 0"},{"key":"d","text":"N₂ + 3H₂ ⇌ 2NH₃, ΔH < 0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: More gas on the right and endothermic forward.

Why not the others:
- **A:** False: Both shift left.
- **B:** False: Both shift left.
- **D:** False: Low P and high T both shift LEFT.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2SO₂ + O₂ ⇌ 2SO₃, ΔH < 0"},{"key":"b","text":"H₂ + I₂(g) ⇌ 2HI, ΔH < 0"},{"key":"c","text":"CaCO₃(s) ⇌ CaO(s) + CO₂(g), ΔH > 0"},{"key":"d","text":"PCl₃ + Cl₂ ⇌ PCl₅, ΔH < 0"}]$j$::jsonb, 'engine:C3.3.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$ and x.options = $j$[{"key":"a","text":"2SO₂ + O₂ ⇌ 2SO₃, ΔH < 0"},{"key":"b","text":"H₂ + I₂(g) ⇌ 2HI, ΔH < 0"},{"key":"c","text":"CaCO₃(s) ⇌ CaO(s) + CO₂(g), ΔH > 0"},{"key":"d","text":"PCl₃ + Cl₂ ⇌ PCl₅, ΔH < 0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Gas only on the right; endothermic.

Why not the others:
- **A:** False: Both shift left.
- **B:** False: Pressure has no effect; heat shifts left.
- **D:** False: Both shift left.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CaCO₃(s) ⇌ CaO(s) + CO₂(g), ΔH > 0"},{"key":"b","text":"PCl₃ + Cl₂ ⇌ PCl₅, ΔH < 0"},{"key":"c","text":"H₂ + I₂(g) ⇌ 2HI, ΔH < 0"},{"key":"d","text":"N₂ + 3H₂ ⇌ 2NH₃, ΔH < 0"}]$j$::jsonb, 'engine:C3.3.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$ and x.options = $j$[{"key":"a","text":"CaCO₃(s) ⇌ CaO(s) + CO₂(g), ΔH > 0"},{"key":"b","text":"PCl₃ + Cl₂ ⇌ PCl₅, ΔH < 0"},{"key":"c","text":"H₂ + I₂(g) ⇌ 2HI, ΔH < 0"},{"key":"d","text":"N₂ + 3H₂ ⇌ 2NH₃, ΔH < 0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Gas only on the right; endothermic.

Why not the others:
- **B:** False: Both shift left.
- **C:** False: Pressure has no effect; heat shifts left.
- **D:** False: Low P and high T both shift LEFT.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"PCl₃ + Cl₂ ⇌ PCl₅, ΔH < 0"},{"key":"b","text":"N₂ + 3H₂ ⇌ 2NH₃, ΔH < 0"},{"key":"c","text":"N₂O₄(g) ⇌ 2NO₂(g), ΔH > 0"},{"key":"d","text":"2NO₂ ⇌ N₂O₄, ΔH < 0"}]$j$::jsonb, 'engine:C3.3.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$ and x.options = $j$[{"key":"a","text":"PCl₃ + Cl₂ ⇌ PCl₅, ΔH < 0"},{"key":"b","text":"N₂ + 3H₂ ⇌ 2NH₃, ΔH < 0"},{"key":"c","text":"N₂O₄(g) ⇌ 2NO₂(g), ΔH > 0"},{"key":"d","text":"2NO₂ ⇌ N₂O₄, ΔH < 0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: 1 → 2 gas moles; endothermic.

Why not the others:
- **A:** False: Both shift left.
- **B:** False: Low P and high T both shift LEFT.
- **D:** False: Both shift left.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CaCO₃(s) ⇌ CaO(s) + CO₂(g), ΔH > 0"},{"key":"b","text":"2SO₂ + O₂ ⇌ 2SO₃, ΔH < 0"},{"key":"c","text":"H₂ + I₂(g) ⇌ 2HI, ΔH < 0"},{"key":"d","text":"2NO₂ ⇌ N₂O₄, ΔH < 0"}]$j$::jsonb, 'engine:C3.3.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$ and x.options = $j$[{"key":"a","text":"CaCO₃(s) ⇌ CaO(s) + CO₂(g), ΔH > 0"},{"key":"b","text":"2SO₂ + O₂ ⇌ 2SO₃, ΔH < 0"},{"key":"c","text":"H₂ + I₂(g) ⇌ 2HI, ΔH < 0"},{"key":"d","text":"2NO₂ ⇌ N₂O₄, ΔH < 0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Gas only on the right; endothermic.

Why not the others:
- **B:** False: Both shift left.
- **C:** False: Pressure has no effect; heat shifts left.
- **D:** False: Both shift left.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"N₂O₄(g) ⇌ 2NO₂(g), ΔH > 0"},{"key":"b","text":"2NO₂ ⇌ N₂O₄, ΔH < 0"},{"key":"c","text":"N₂ + 3H₂ ⇌ 2NH₃, ΔH < 0"},{"key":"d","text":"H₂ + I₂(g) ⇌ 2HI, ΔH < 0"}]$j$::jsonb, 'engine:C3.3.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$ and x.options = $j$[{"key":"a","text":"N₂O₄(g) ⇌ 2NO₂(g), ΔH > 0"},{"key":"b","text":"2NO₂ ⇌ N₂O₄, ΔH < 0"},{"key":"c","text":"N₂ + 3H₂ ⇌ 2NH₃, ΔH < 0"},{"key":"d","text":"H₂ + I₂(g) ⇌ 2HI, ΔH < 0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: 1 → 2 gas moles; endothermic.

Why not the others:
- **B:** False: Both shift left.
- **C:** False: Low P and high T both shift LEFT.
- **D:** False: Pressure has no effect; heat shifts left.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2SO₂ + O₂ ⇌ 2SO₃, ΔH < 0"},{"key":"b","text":"C(s) + H₂O(g) ⇌ CO(g) + H₂(g), ΔH > 0"},{"key":"c","text":"PCl₃ + Cl₂ ⇌ PCl₅, ΔH < 0"},{"key":"d","text":"N₂ + 3H₂ ⇌ 2NH₃, ΔH < 0"}]$j$::jsonb, 'engine:C3.3.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$ and x.options = $j$[{"key":"a","text":"2SO₂ + O₂ ⇌ 2SO₃, ΔH < 0"},{"key":"b","text":"C(s) + H₂O(g) ⇌ CO(g) + H₂(g), ΔH > 0"},{"key":"c","text":"PCl₃ + Cl₂ ⇌ PCl₅, ΔH < 0"},{"key":"d","text":"N₂ + 3H₂ ⇌ 2NH₃, ΔH < 0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: More gas on the right and endothermic forward.

Why not the others:
- **A:** False: Both shift left.
- **C:** False: Both shift left.
- **D:** False: Low P and high T both shift LEFT.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"N₂O₄(g) ⇌ 2NO₂(g), ΔH > 0"},{"key":"b","text":"2SO₂ + O₂ ⇌ 2SO₃, ΔH < 0"},{"key":"c","text":"2NO₂ ⇌ N₂O₄, ΔH < 0"},{"key":"d","text":"H₂ + I₂(g) ⇌ 2HI, ΔH < 0"}]$j$::jsonb, 'engine:C3.3.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$ and x.options = $j$[{"key":"a","text":"N₂O₄(g) ⇌ 2NO₂(g), ΔH > 0"},{"key":"b","text":"2SO₂ + O₂ ⇌ 2SO₃, ΔH < 0"},{"key":"c","text":"2NO₂ ⇌ N₂O₄, ΔH < 0"},{"key":"d","text":"H₂ + I₂(g) ⇌ 2HI, ΔH < 0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: 1 → 2 gas moles; endothermic.

Why not the others:
- **B:** False: Both shift left.
- **C:** False: Both shift left.
- **D:** False: Pressure has no effect; heat shifts left.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2SO₂ + O₂ ⇌ 2SO₃, ΔH < 0"},{"key":"b","text":"N₂O₄(g) ⇌ 2NO₂(g), ΔH > 0"},{"key":"c","text":"PCl₃ + Cl₂ ⇌ PCl₅, ΔH < 0"},{"key":"d","text":"N₂ + 3H₂ ⇌ 2NH₃, ΔH < 0"}]$j$::jsonb, 'engine:C3.3.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$ and x.options = $j$[{"key":"a","text":"2SO₂ + O₂ ⇌ 2SO₃, ΔH < 0"},{"key":"b","text":"N₂O₄(g) ⇌ 2NO₂(g), ΔH > 0"},{"key":"c","text":"PCl₃ + Cl₂ ⇌ PCl₅, ΔH < 0"},{"key":"d","text":"N₂ + 3H₂ ⇌ 2NH₃, ΔH < 0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: 1 → 2 gas moles; endothermic.

Why not the others:
- **A:** False: Both shift left.
- **C:** False: Both shift left.
- **D:** False: Low P and high T both shift LEFT.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"N₂ + 3H₂ ⇌ 2NH₃, ΔH < 0"},{"key":"b","text":"PCl₃ + Cl₂ ⇌ PCl₅, ΔH < 0"},{"key":"c","text":"CaCO₃(s) ⇌ CaO(s) + CO₂(g), ΔH > 0"},{"key":"d","text":"2NO₂ ⇌ N₂O₄, ΔH < 0"}]$j$::jsonb, 'engine:C3.3.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$ and x.options = $j$[{"key":"a","text":"N₂ + 3H₂ ⇌ 2NH₃, ΔH < 0"},{"key":"b","text":"PCl₃ + Cl₂ ⇌ PCl₅, ΔH < 0"},{"key":"c","text":"CaCO₃(s) ⇌ CaO(s) + CO₂(g), ΔH > 0"},{"key":"d","text":"2NO₂ ⇌ N₂O₄, ΔH < 0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Gas only on the right; endothermic.

Why not the others:
- **A:** False: Low P and high T both shift LEFT.
- **B:** False: Both shift left.
- **D:** False: Both shift left.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"N₂O₄(g) ⇌ 2NO₂(g), ΔH > 0"},{"key":"b","text":"H₂ + I₂(g) ⇌ 2HI, ΔH < 0"},{"key":"c","text":"N₂ + 3H₂ ⇌ 2NH₃, ΔH < 0"},{"key":"d","text":"PCl₃ + Cl₂ ⇌ PCl₅, ΔH < 0"}]$j$::jsonb, 'engine:C3.3.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$ and x.options = $j$[{"key":"a","text":"N₂O₄(g) ⇌ 2NO₂(g), ΔH > 0"},{"key":"b","text":"H₂ + I₂(g) ⇌ 2HI, ΔH < 0"},{"key":"c","text":"N₂ + 3H₂ ⇌ 2NH₃, ΔH < 0"},{"key":"d","text":"PCl₃ + Cl₂ ⇌ PCl₅, ΔH < 0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: 1 → 2 gas moles; endothermic.

Why not the others:
- **B:** False: Pressure has no effect; heat shifts left.
- **C:** False: Low P and high T both shift LEFT.
- **D:** False: Both shift left.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2SO₂ + O₂ ⇌ 2SO₃, ΔH < 0"},{"key":"b","text":"N₂ + 3H₂ ⇌ 2NH₃, ΔH < 0"},{"key":"c","text":"H₂ + I₂(g) ⇌ 2HI, ΔH < 0"},{"key":"d","text":"CaCO₃(s) ⇌ CaO(s) + CO₂(g), ΔH > 0"}]$j$::jsonb, 'engine:C3.3.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$ and x.options = $j$[{"key":"a","text":"2SO₂ + O₂ ⇌ 2SO₃, ΔH < 0"},{"key":"b","text":"N₂ + 3H₂ ⇌ 2NH₃, ΔH < 0"},{"key":"c","text":"H₂ + I₂(g) ⇌ 2HI, ΔH < 0"},{"key":"d","text":"CaCO₃(s) ⇌ CaO(s) + CO₂(g), ΔH > 0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Gas only on the right; endothermic.

Why not the others:
- **A:** False: Both shift left.
- **B:** False: Low P and high T both shift LEFT.
- **C:** False: Pressure has no effect; heat shifts left.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"N₂ + 3H₂ ⇌ 2NH₃, ΔH < 0"},{"key":"b","text":"PCl₃ + Cl₂ ⇌ PCl₅, ΔH < 0"},{"key":"c","text":"2NO₂ ⇌ N₂O₄, ΔH < 0"},{"key":"d","text":"C(s) + H₂O(g) ⇌ CO(g) + H₂(g), ΔH > 0"}]$j$::jsonb, 'engine:C3.3.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$ and x.options = $j$[{"key":"a","text":"N₂ + 3H₂ ⇌ 2NH₃, ΔH < 0"},{"key":"b","text":"PCl₃ + Cl₂ ⇌ PCl₅, ΔH < 0"},{"key":"c","text":"2NO₂ ⇌ N₂O₄, ΔH < 0"},{"key":"d","text":"C(s) + H₂O(g) ⇌ CO(g) + H₂(g), ΔH > 0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: More gas on the right and endothermic forward.

Why not the others:
- **A:** False: Low P and high T both shift LEFT.
- **B:** False: Both shift left.
- **C:** False: Both shift left.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"PCl₃ + Cl₂ ⇌ PCl₅, ΔH < 0"},{"key":"b","text":"N₂O₄(g) ⇌ 2NO₂(g), ΔH > 0"},{"key":"c","text":"2NO₂ ⇌ N₂O₄, ΔH < 0"},{"key":"d","text":"2SO₂ + O₂ ⇌ 2SO₃, ΔH < 0"}]$j$::jsonb, 'engine:C3.3.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$ and x.options = $j$[{"key":"a","text":"PCl₃ + Cl₂ ⇌ PCl₅, ΔH < 0"},{"key":"b","text":"N₂O₄(g) ⇌ 2NO₂(g), ΔH > 0"},{"key":"c","text":"2NO₂ ⇌ N₂O₄, ΔH < 0"},{"key":"d","text":"2SO₂ + O₂ ⇌ 2SO₃, ΔH < 0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: 1 → 2 gas moles; endothermic.

Why not the others:
- **A:** False: Both shift left.
- **C:** False: Both shift left.
- **D:** False: Both shift left.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"H₂ + I₂(g) ⇌ 2HI, ΔH < 0"},{"key":"b","text":"2NO₂ ⇌ N₂O₄, ΔH < 0"},{"key":"c","text":"C(s) + H₂O(g) ⇌ CO(g) + H₂(g), ΔH > 0"},{"key":"d","text":"PCl₃ + Cl₂ ⇌ PCl₅, ΔH < 0"}]$j$::jsonb, 'engine:C3.3.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$ and x.options = $j$[{"key":"a","text":"H₂ + I₂(g) ⇌ 2HI, ΔH < 0"},{"key":"b","text":"2NO₂ ⇌ N₂O₄, ΔH < 0"},{"key":"c","text":"C(s) + H₂O(g) ⇌ CO(g) + H₂(g), ΔH > 0"},{"key":"d","text":"PCl₃ + Cl₂ ⇌ PCl₅, ΔH < 0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: More gas on the right and endothermic forward.

Why not the others:
- **A:** False: Pressure has no effect; heat shifts left.
- **B:** False: Both shift left.
- **D:** False: Both shift left.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2SO₂ + O₂ ⇌ 2SO₃, ΔH < 0"},{"key":"b","text":"H₂ + I₂(g) ⇌ 2HI, ΔH < 0"},{"key":"c","text":"PCl₃ + Cl₂ ⇌ PCl₅, ΔH < 0"},{"key":"d","text":"C(s) + H₂O(g) ⇌ CO(g) + H₂(g), ΔH > 0"}]$j$::jsonb, 'engine:C3.3.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$ and x.options = $j$[{"key":"a","text":"2SO₂ + O₂ ⇌ 2SO₃, ΔH < 0"},{"key":"b","text":"H₂ + I₂(g) ⇌ 2HI, ΔH < 0"},{"key":"c","text":"PCl₃ + Cl₂ ⇌ PCl₅, ΔH < 0"},{"key":"d","text":"C(s) + H₂O(g) ⇌ CO(g) + H₂(g), ΔH > 0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: More gas on the right and endothermic forward.

Why not the others:
- **A:** False: Both shift left.
- **B:** False: Pressure has no effect; heat shifts left.
- **C:** False: Both shift left.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"PCl₃ + Cl₂ ⇌ PCl₅, ΔH < 0"},{"key":"b","text":"C(s) + H₂O(g) ⇌ CO(g) + H₂(g), ΔH > 0"},{"key":"c","text":"H₂ + I₂(g) ⇌ 2HI, ΔH < 0"},{"key":"d","text":"N₂ + 3H₂ ⇌ 2NH₃, ΔH < 0"}]$j$::jsonb, 'engine:C3.3.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$ and x.options = $j$[{"key":"a","text":"PCl₃ + Cl₂ ⇌ PCl₅, ΔH < 0"},{"key":"b","text":"C(s) + H₂O(g) ⇌ CO(g) + H₂(g), ΔH > 0"},{"key":"c","text":"H₂ + I₂(g) ⇌ 2HI, ΔH < 0"},{"key":"d","text":"N₂ + 3H₂ ⇌ 2NH₃, ΔH < 0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: More gas on the right and endothermic forward.

Why not the others:
- **A:** False: Both shift left.
- **C:** False: Pressure has no effect; heat shifts left.
- **D:** False: Low P and high T both shift LEFT.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"PCl₃ + Cl₂ ⇌ PCl₅, ΔH < 0"},{"key":"b","text":"H₂ + I₂(g) ⇌ 2HI, ΔH < 0"},{"key":"c","text":"CaCO₃(s) ⇌ CaO(s) + CO₂(g), ΔH > 0"},{"key":"d","text":"2NO₂ ⇌ N₂O₄, ΔH < 0"}]$j$::jsonb, 'engine:C3.3.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$ and x.options = $j$[{"key":"a","text":"PCl₃ + Cl₂ ⇌ PCl₅, ΔH < 0"},{"key":"b","text":"H₂ + I₂(g) ⇌ 2HI, ΔH < 0"},{"key":"c","text":"CaCO₃(s) ⇌ CaO(s) + CO₂(g), ΔH > 0"},{"key":"d","text":"2NO₂ ⇌ N₂O₄, ΔH < 0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Gas only on the right; endothermic.

Why not the others:
- **A:** False: Both shift left.
- **B:** False: Pressure has no effect; heat shifts left.
- **D:** False: Both shift left.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"PCl₃ + Cl₂ ⇌ PCl₅, ΔH < 0"},{"key":"b","text":"N₂O₄(g) ⇌ 2NO₂(g), ΔH > 0"},{"key":"c","text":"H₂ + I₂(g) ⇌ 2HI, ΔH < 0"},{"key":"d","text":"2NO₂ ⇌ N₂O₄, ΔH < 0"}]$j$::jsonb, 'engine:C3.3.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$ and x.options = $j$[{"key":"a","text":"PCl₃ + Cl₂ ⇌ PCl₅, ΔH < 0"},{"key":"b","text":"N₂O₄(g) ⇌ 2NO₂(g), ΔH > 0"},{"key":"c","text":"H₂ + I₂(g) ⇌ 2HI, ΔH < 0"},{"key":"d","text":"2NO₂ ⇌ N₂O₄, ΔH < 0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: 1 → 2 gas moles; endothermic.

Why not the others:
- **A:** False: Both shift left.
- **C:** False: Pressure has no effect; heat shifts left.
- **D:** False: Both shift left.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2SO₂ + O₂ ⇌ 2SO₃, ΔH < 0"},{"key":"b","text":"N₂ + 3H₂ ⇌ 2NH₃, ΔH < 0"},{"key":"c","text":"2NO₂ ⇌ N₂O₄, ΔH < 0"},{"key":"d","text":"N₂O₄(g) ⇌ 2NO₂(g), ΔH > 0"}]$j$::jsonb, 'engine:C3.3.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$ and x.options = $j$[{"key":"a","text":"2SO₂ + O₂ ⇌ 2SO₃, ΔH < 0"},{"key":"b","text":"N₂ + 3H₂ ⇌ 2NH₃, ΔH < 0"},{"key":"c","text":"2NO₂ ⇌ N₂O₄, ΔH < 0"},{"key":"d","text":"N₂O₄(g) ⇌ 2NO₂(g), ΔH > 0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: 1 → 2 gas moles; endothermic.

Why not the others:
- **A:** False: Both shift left.
- **B:** False: Low P and high T both shift LEFT.
- **C:** False: Both shift left.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"N₂ + 3H₂ ⇌ 2NH₃, ΔH < 0"},{"key":"b","text":"2SO₂ + O₂ ⇌ 2SO₃, ΔH < 0"},{"key":"c","text":"CaCO₃(s) ⇌ CaO(s) + CO₂(g), ΔH > 0"},{"key":"d","text":"2NO₂ ⇌ N₂O₄, ΔH < 0"}]$j$::jsonb, 'engine:C3.3.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?$j$ and x.options = $j$[{"key":"a","text":"N₂ + 3H₂ ⇌ 2NH₃, ΔH < 0"},{"key":"b","text":"2SO₂ + O₂ ⇌ 2SO₃, ΔH < 0"},{"key":"c","text":"CaCO₃(s) ⇌ CaO(s) + CO₂(g), ΔH > 0"},{"key":"d","text":"2NO₂ ⇌ N₂O₄, ΔH < 0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Gas only on the right; endothermic.

Why not the others:
- **A:** False: Low P and high T both shift LEFT.
- **B:** False: Both shift left.
- **D:** False: Both shift left.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$CO reduces a mixture of CuO and Cu powder. 19.2 g of the mixture reacts completely and leaves 16 g of copper. What mass of CuO was in the mixture?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"3.2 g"},{"key":"b","text":"12.8 g"},{"key":"c","text":"16 g"},{"key":"d","text":"32 g"}]$j$::jsonb, 'engine:C1.4.t009', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$CO reduces a mixture of CuO and Cu powder. 19.2 g of the mixture reacts completely and leaves 16 g of copper. What mass of CuO was in the mixture?$j$ and x.options = $j$[{"key":"a","text":"3.2 g"},{"key":"b","text":"12.8 g"},{"key":"c","text":"16 g"},{"key":"d","text":"32 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Mass lost = O removed = 19.2 − 16 = 3.2 g = 0.2 mol O.
n(CuO) = 0.2 mol → m = 0.2 × 80 = 16 g.

Why not the others:
- **A:** That is the mass of O removed; CuO = O lost × 80/16.
- **B:** That is the Cu formed from CuO.
- **D:** A common slip value — recheck each step.

> Difference method: mass lost = oxygen removed from CuO.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$CO reduces a mixture of CuO and Cu powder. 14.4 g of the mixture reacts completely and leaves 12.8 g of copper. What mass of CuO was in the mixture?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"6.4 g"},{"key":"b","text":"8 g"},{"key":"c","text":"1.6 g"},{"key":"d","text":"12.8 g"}]$j$::jsonb, 'engine:C1.4.t009', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$CO reduces a mixture of CuO and Cu powder. 14.4 g of the mixture reacts completely and leaves 12.8 g of copper. What mass of CuO was in the mixture?$j$ and x.options = $j$[{"key":"a","text":"6.4 g"},{"key":"b","text":"8 g"},{"key":"c","text":"1.6 g"},{"key":"d","text":"12.8 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Mass lost = O removed = 14.4 − 12.8 = 1.6 g = 0.1 mol O.
n(CuO) = 0.1 mol → m = 0.1 × 80 = 8 g.

Why not the others:
- **A:** That is the Cu formed from CuO.
- **C:** That is the mass of O removed; CuO = O lost × 80/16.
- **D:** That is all the copper at the end.

> Difference method: mass lost = oxygen removed from CuO.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$CO reduces a mixture of CuO and Cu powder. 11.2 g of the mixture reacts completely and leaves 9.6 g of copper. What mass of CuO was in the mixture?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"9.6 g"},{"key":"b","text":"1.6 g"},{"key":"c","text":"6.4 g"},{"key":"d","text":"8 g"}]$j$::jsonb, 'engine:C1.4.t009', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$CO reduces a mixture of CuO and Cu powder. 11.2 g of the mixture reacts completely and leaves 9.6 g of copper. What mass of CuO was in the mixture?$j$ and x.options = $j$[{"key":"a","text":"9.6 g"},{"key":"b","text":"1.6 g"},{"key":"c","text":"6.4 g"},{"key":"d","text":"8 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Mass lost = O removed = 11.2 − 9.6 = 1.6 g = 0.1 mol O.
n(CuO) = 0.1 mol → m = 0.1 × 80 = 8 g.

Why not the others:
- **A:** That is all the copper at the end.
- **B:** That is the mass of O removed; CuO = O lost × 80/16.
- **C:** That is the Cu formed from CuO.

> Difference method: mass lost = oxygen removed from CuO.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$CO reduces a mixture of CuO and Cu powder. 23.2 g of the mixture reacts completely and leaves 19.2 g of copper. What mass of CuO was in the mixture?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"16 g"},{"key":"b","text":"19.2 g"},{"key":"c","text":"4 g"},{"key":"d","text":"20 g"}]$j$::jsonb, 'engine:C1.4.t009', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$CO reduces a mixture of CuO and Cu powder. 23.2 g of the mixture reacts completely and leaves 19.2 g of copper. What mass of CuO was in the mixture?$j$ and x.options = $j$[{"key":"a","text":"16 g"},{"key":"b","text":"19.2 g"},{"key":"c","text":"4 g"},{"key":"d","text":"20 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Mass lost = O removed = 23.2 − 19.2 = 4 g = 0.25 mol O.
n(CuO) = 0.25 mol → m = 0.25 × 80 = 20 g.

Why not the others:
- **A:** That is the Cu formed from CuO.
- **B:** That is all the copper at the end.
- **C:** That is the mass of O removed; CuO = O lost × 80/16.

> Difference method: mass lost = oxygen removed from CuO.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$CO reduces a mixture of CuO and Cu powder. 30.4 g of the mixture reacts completely and leaves 25.6 g of copper. What mass of CuO was in the mixture?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"25.6 g"},{"key":"b","text":"19.2 g"},{"key":"c","text":"4.8 g"},{"key":"d","text":"24 g"}]$j$::jsonb, 'engine:C1.4.t009', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$CO reduces a mixture of CuO and Cu powder. 30.4 g of the mixture reacts completely and leaves 25.6 g of copper. What mass of CuO was in the mixture?$j$ and x.options = $j$[{"key":"a","text":"25.6 g"},{"key":"b","text":"19.2 g"},{"key":"c","text":"4.8 g"},{"key":"d","text":"24 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Mass lost = O removed = 30.4 − 25.6 = 4.8 g = 0.3 mol O.
n(CuO) = 0.3 mol → m = 0.3 × 80 = 24 g.

Why not the others:
- **A:** That is all the copper at the end.
- **B:** That is the Cu formed from CuO.
- **C:** That is the mass of O removed; CuO = O lost × 80/16.

> Difference method: mass lost = oxygen removed from CuO.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$CO reduces a mixture of CuO and Cu powder. 25.6 g of the mixture reacts completely and leaves 20.8 g of copper. What mass of CuO was in the mixture?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"20.8 g"},{"key":"b","text":"19.2 g"},{"key":"c","text":"24 g"},{"key":"d","text":"4.8 g"}]$j$::jsonb, 'engine:C1.4.t009', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$CO reduces a mixture of CuO and Cu powder. 25.6 g of the mixture reacts completely and leaves 20.8 g of copper. What mass of CuO was in the mixture?$j$ and x.options = $j$[{"key":"a","text":"20.8 g"},{"key":"b","text":"19.2 g"},{"key":"c","text":"24 g"},{"key":"d","text":"4.8 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Mass lost = O removed = 25.6 − 20.8 = 4.8 g = 0.3 mol O.
n(CuO) = 0.3 mol → m = 0.3 × 80 = 24 g.

Why not the others:
- **A:** That is all the copper at the end.
- **B:** That is the Cu formed from CuO.
- **D:** That is the mass of O removed; CuO = O lost × 80/16.

> Difference method: mass lost = oxygen removed from CuO.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$CO reduces a mixture of CuO and Cu powder. 17.6 g of the mixture reacts completely and leaves 14.4 g of copper. What mass of CuO was in the mixture?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"12.8 g"},{"key":"b","text":"3.2 g"},{"key":"c","text":"14.4 g"},{"key":"d","text":"16 g"}]$j$::jsonb, 'engine:C1.4.t009', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$CO reduces a mixture of CuO and Cu powder. 17.6 g of the mixture reacts completely and leaves 14.4 g of copper. What mass of CuO was in the mixture?$j$ and x.options = $j$[{"key":"a","text":"12.8 g"},{"key":"b","text":"3.2 g"},{"key":"c","text":"14.4 g"},{"key":"d","text":"16 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Mass lost = O removed = 17.6 − 14.4 = 3.2 g = 0.2 mol O.
n(CuO) = 0.2 mol → m = 0.2 × 80 = 16 g.

Why not the others:
- **A:** That is the Cu formed from CuO.
- **B:** That is the mass of O removed; CuO = O lost × 80/16.
- **C:** That is all the copper at the end.

> Difference method: mass lost = oxygen removed from CuO.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$CO reduces a mixture of CuO and Cu powder. 26.4 g of the mixture reacts completely and leaves 22.4 g of copper. What mass of CuO was in the mixture?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"16 g"},{"key":"b","text":"4 g"},{"key":"c","text":"20 g"},{"key":"d","text":"22.4 g"}]$j$::jsonb, 'engine:C1.4.t009', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$CO reduces a mixture of CuO and Cu powder. 26.4 g of the mixture reacts completely and leaves 22.4 g of copper. What mass of CuO was in the mixture?$j$ and x.options = $j$[{"key":"a","text":"16 g"},{"key":"b","text":"4 g"},{"key":"c","text":"20 g"},{"key":"d","text":"22.4 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Mass lost = O removed = 26.4 − 22.4 = 4 g = 0.25 mol O.
n(CuO) = 0.25 mol → m = 0.25 × 80 = 20 g.

Why not the others:
- **A:** That is the Cu formed from CuO.
- **B:** That is the mass of O removed; CuO = O lost × 80/16.
- **D:** That is all the copper at the end.

> Difference method: mass lost = oxygen removed from CuO.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$CO reduces a mixture of CuO and Cu powder. 27.2 g of the mixture reacts completely and leaves 22.4 g of copper. What mass of CuO was in the mixture?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"24 g"},{"key":"b","text":"19.2 g"},{"key":"c","text":"22.4 g"},{"key":"d","text":"4.8 g"}]$j$::jsonb, 'engine:C1.4.t009', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$CO reduces a mixture of CuO and Cu powder. 27.2 g of the mixture reacts completely and leaves 22.4 g of copper. What mass of CuO was in the mixture?$j$ and x.options = $j$[{"key":"a","text":"24 g"},{"key":"b","text":"19.2 g"},{"key":"c","text":"22.4 g"},{"key":"d","text":"4.8 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Mass lost = O removed = 27.2 − 22.4 = 4.8 g = 0.3 mol O.
n(CuO) = 0.3 mol → m = 0.3 × 80 = 24 g.

Why not the others:
- **B:** That is the Cu formed from CuO.
- **C:** That is all the copper at the end.
- **D:** That is the mass of O removed; CuO = O lost × 80/16.

> Difference method: mass lost = oxygen removed from CuO.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$CO reduces a mixture of CuO and Cu powder. 22.4 g of the mixture reacts completely and leaves 19.2 g of copper. What mass of CuO was in the mixture?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"19.2 g"},{"key":"b","text":"16 g"},{"key":"c","text":"3.2 g"},{"key":"d","text":"12.8 g"}]$j$::jsonb, 'engine:C1.4.t009', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$CO reduces a mixture of CuO and Cu powder. 22.4 g of the mixture reacts completely and leaves 19.2 g of copper. What mass of CuO was in the mixture?$j$ and x.options = $j$[{"key":"a","text":"19.2 g"},{"key":"b","text":"16 g"},{"key":"c","text":"3.2 g"},{"key":"d","text":"12.8 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Mass lost = O removed = 22.4 − 19.2 = 3.2 g = 0.2 mol O.
n(CuO) = 0.2 mol → m = 0.2 × 80 = 16 g.

Why not the others:
- **A:** That is all the copper at the end.
- **C:** That is the mass of O removed; CuO = O lost × 80/16.
- **D:** That is the Cu formed from CuO.

> Difference method: mass lost = oxygen removed from CuO.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$CO reduces a mixture of CuO and Cu powder. 21.6 g of the mixture reacts completely and leaves 17.6 g of copper. What mass of CuO was in the mixture?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"20 g"},{"key":"b","text":"17.6 g"},{"key":"c","text":"4 g"},{"key":"d","text":"16 g"}]$j$::jsonb, 'engine:C1.4.t009', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$CO reduces a mixture of CuO and Cu powder. 21.6 g of the mixture reacts completely and leaves 17.6 g of copper. What mass of CuO was in the mixture?$j$ and x.options = $j$[{"key":"a","text":"20 g"},{"key":"b","text":"17.6 g"},{"key":"c","text":"4 g"},{"key":"d","text":"16 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Mass lost = O removed = 21.6 − 17.6 = 4 g = 0.25 mol O.
n(CuO) = 0.25 mol → m = 0.25 × 80 = 20 g.

Why not the others:
- **B:** That is all the copper at the end.
- **C:** That is the mass of O removed; CuO = O lost × 80/16.
- **D:** That is the Cu formed from CuO.

> Difference method: mass lost = oxygen removed from CuO.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$CO reduces a mixture of CuO and Cu powder. 9.6 g of the mixture reacts completely and leaves 8 g of copper. What mass of CuO was in the mixture?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"6.4 g"},{"key":"b","text":"16 g"},{"key":"c","text":"8 g"},{"key":"d","text":"1.6 g"}]$j$::jsonb, 'engine:C1.4.t009', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$CO reduces a mixture of CuO and Cu powder. 9.6 g of the mixture reacts completely and leaves 8 g of copper. What mass of CuO was in the mixture?$j$ and x.options = $j$[{"key":"a","text":"6.4 g"},{"key":"b","text":"16 g"},{"key":"c","text":"8 g"},{"key":"d","text":"1.6 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Mass lost = O removed = 9.6 − 8 = 1.6 g = 0.1 mol O.
n(CuO) = 0.1 mol → m = 0.1 × 80 = 8 g.

Why not the others:
- **A:** That is the Cu formed from CuO.
- **B:** A common slip value — recheck each step.
- **D:** That is the mass of O removed; CuO = O lost × 80/16.

> Difference method: mass lost = oxygen removed from CuO.$j$ from q;
